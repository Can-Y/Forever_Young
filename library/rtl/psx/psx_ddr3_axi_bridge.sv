`timescale 1ns/1ps
// Bridges PSX_MiSTer's 64-bit Avalon-MM DDRAM_* port (GPU VRAM, Memcard1/2,
// and DDR3-backed SPU RAM) directly to a Zynq-7000 AXI3 HP 64-bit port.
//
// Upstream address map (DDRAM_ADDR[28:0] is a 64-bit QWord address):
//   DDRAM_ADDR[28:25] must be 4'b0011 (upstream 0x30000000 base)
//   DDRAM_ADDR[24:17] = region:
//     0x00 -> GPU VRAM   (1 MiB) -> AXI_BASE + 0x000000
//     0x01 -> Memcard 1  (1 MiB) -> AXI_BASE + 0x100000 (128 KiB used)
//     0x02 -> Memcard 2  (1 MiB) -> AXI_BASE + 0x200000 (128 KiB used)
//     0x03 -> SPU RAM    (1 MiB) -> AXI_BASE + 0x300000 (512 KiB used)
//   Total contiguous PS DDR window: 4 MiB.
//
// Splits arbitrary read bursts (1..255 QWords) into AXI3 bursts of <= 16 beats
// without crossing 4 KiB boundaries. Single-beat writes wait for BVALID so
// `drained` reflects real AXI retirement.
module psx_ddr3_axi_bridge #(
   parameter logic [31:0] AXI_BASE_ADDR = 32'h0800_0000,
   parameter int          MAX_BURST     = 16
) (
   input  logic        clk,
   input  logic        reset,
   input  logic        quiesce,
   output logic        drained,
   output logic        fault,
   output logic [3:0]  fault_code,

   // PSX_MiSTer DDRAM interface (clk2x domain)
   output logic        ddram_busy,
   input  logic [7:0]  ddram_burstcnt,
   input  logic [28:0] ddram_addr,
   output logic [63:0] ddram_dout,
   output logic        ddram_dout_ready,
   input  logic        ddram_rd,
   input  logic [63:0] ddram_din,
   input  logic [7:0]  ddram_be,
   input  logic        ddram_we,

   // AXI3 64-bit Master (PS7 S_AXI_HP0)
   output logic [31:0] m_axi_awaddr,
   output logic [3:0]  m_axi_awlen,
   output logic [2:0]  m_axi_awsize,
   output logic [1:0]  m_axi_awburst,
   output logic [2:0]  m_axi_awprot,
   output logic [3:0]  m_axi_awcache,
   output logic        m_axi_awvalid,
   input  logic        m_axi_awready,

   output logic [63:0] m_axi_wdata,
   output logic [7:0]  m_axi_wstrb,
   output logic        m_axi_wlast,
   output logic        m_axi_wvalid,
   input  logic        m_axi_wready,

   input  logic [1:0]  m_axi_bresp,
   input  logic        m_axi_bvalid,
   output logic        m_axi_bready,

   output logic [31:0] m_axi_araddr,
   output logic [3:0]  m_axi_arlen,
   output logic [2:0]  m_axi_arsize,
   output logic [1:0]  m_axi_arburst,
   output logic [2:0]  m_axi_arprot,
   output logic [3:0]  m_axi_arcache,
   output logic        m_axi_arvalid,
   input  logic        m_axi_arready,

   input  logic [63:0] m_axi_rdata,
   input  logic [1:0]  m_axi_rresp,
   input  logic        m_axi_rlast,
   input  logic        m_axi_rvalid,
   output logic        m_axi_rready
);

   localparam logic [3:0] FAULT_NONE      = 4'd0;
   localparam logic [3:0] FAULT_BAD_REQ   = 4'd1;
   localparam logic [3:0] FAULT_BAD_ADDR  = 4'd2;
   localparam logic [3:0] FAULT_BAD_BURST = 4'd3;
   localparam logic [3:0] FAULT_RRESP     = 4'd4;
   localparam logic [3:0] FAULT_RLAST     = 4'd5;
   localparam logic [3:0] FAULT_BRESP     = 4'd6;

   typedef enum logic [2:0] {
      S_IDLE,
      S_RD_AR,
      S_RD_DATA,
      S_WR_SEND,
      S_WR_RESP,
      S_FAULT
   } state_t;

   (* MAX_FANOUT = 16 *) logic busy_state;
   state_t      state;
   logic [31:0] cur_addr;
   logic [8:0]  rem_beats;
   logic [4:0]  sub_len;
   logic [4:0]  beat_idx;
   logic        aw_sent;
   logic        w_sent;

   // Constant AXI3 attributes (64-bit INCR, Normal Non-cacheable).
   assign m_axi_awsize  = 3'b011;
   assign m_axi_awburst = 2'b01;
   assign m_axi_awprot  = 3'b000;
   assign m_axi_awcache = 4'b0011;
   assign m_axi_arsize  = 3'b011;
   assign m_axi_arburst = 2'b01;
   assign m_axi_arprot  = 3'b000;
   assign m_axi_arcache = 4'b0011;
   assign m_axi_awlen   = 4'd0;
   assign m_axi_wlast   = 1'b1;

   assign m_axi_awvalid = (state == S_WR_SEND) && !aw_sent;
   assign m_axi_wvalid  = (state == S_WR_SEND) && !w_sent;
   assign m_axi_bready  = (state == S_WR_RESP);
   assign m_axi_arvalid = (state == S_RD_AR);
   assign m_axi_rready  = (state == S_RD_DATA);

   assign ddram_busy = busy_state || quiesce;

   function automatic logic [4:0] calc_sub_len(input logic [31:0] addr, input logic [8:0] rem);
      logic [9:0] to_4k;
      logic [9:0] lim;
      to_4k = 10'd512 - {1'b0, addr[11:3]};
      lim   = (rem < MAX_BURST[8:0]) ? {1'b0, rem} : MAX_BURST[9:0];
      if (to_4k < lim)
         return to_4k[4:0];
      return lim[4:0];
   endfunction

   logic [31:0] mapped_addr;
   logic        addr_ok;
   always_comb begin
      addr_ok     = (ddram_addr[28:25] == 4'b0011) && (ddram_addr[24:19] == 6'd0);
      mapped_addr = AXI_BASE_ADDR + {10'd0, ddram_addr[18:17], ddram_addr[16:0], 3'b000};
   end

   always_ff @(posedge clk) begin
      ddram_dout_ready <= 1'b0;

      if (reset) begin
         state        <= S_IDLE;
         busy_state   <= 1'b0;
         cur_addr     <= 32'd0;
         rem_beats    <= 9'd0;
         sub_len      <= 5'd0;
         beat_idx     <= 5'd0;
         aw_sent      <= 1'b0;
         w_sent       <= 1'b0;
         m_axi_awaddr <= 32'd0;
         m_axi_wdata  <= 64'd0;
         m_axi_wstrb  <= 8'd0;
         m_axi_araddr <= 32'd0;
         m_axi_arlen  <= 4'd0;
         ddram_dout   <= 64'd0;
         drained      <= 1'b1;
         fault        <= 1'b0;
         fault_code   <= FAULT_NONE;
      end else begin
         // Register drained to prevent CDC-10 combinational glitches into PS/clk1x syncs.
         drained <= (state == S_IDLE) && !m_axi_awvalid && !m_axi_wvalid && !m_axi_arvalid && (quiesce || !(ddram_rd || ddram_we));
         case (state)
            S_IDLE: begin
               if (!quiesce && !fault) begin
                  if (ddram_rd && ddram_we) begin
                     fault      <= 1'b1;
                     fault_code <= FAULT_BAD_REQ;
                     busy_state <= 1'b1;
                     state      <= S_FAULT;
                  end else if (ddram_rd || ddram_we) begin
                     if (!addr_ok) begin
                        fault      <= 1'b1;
                        fault_code <= FAULT_BAD_ADDR;
                        busy_state <= 1'b1;
                        state      <= S_FAULT;
                     end else if (ddram_burstcnt == 8'd0 || (ddram_we && ddram_burstcnt != 8'd1)) begin
                        fault      <= 1'b1;
                        fault_code <= FAULT_BAD_BURST;
                        busy_state <= 1'b1;
                        state      <= S_FAULT;
                     end else if (ddram_rd) begin
                        logic [4:0] first_len;
                        logic [4:0] first_len_m1;
                        first_len    = calc_sub_len(mapped_addr, {1'b0, ddram_burstcnt});
                        first_len_m1 = first_len - 5'd1;
                        cur_addr     <= mapped_addr;
                        rem_beats    <= {1'b0, ddram_burstcnt};
                        sub_len      <= first_len;
                        beat_idx     <= 5'd0;
                        m_axi_araddr <= mapped_addr;
                        m_axi_arlen  <= first_len_m1[3:0];
                        busy_state   <= 1'b1;
                        state        <= S_RD_AR;
                     end else begin
                        m_axi_awaddr <= mapped_addr;
                        m_axi_wdata  <= ddram_din;
                        m_axi_wstrb  <= ddram_be;
                        aw_sent      <= 1'b0;
                        w_sent       <= 1'b0;
                        busy_state   <= 1'b1;
                        state        <= S_WR_SEND;
                     end
                  end
               end
            end

            S_RD_AR: begin
               if (m_axi_arready) begin
                  beat_idx <= 5'd0;
                  state    <= S_RD_DATA;
               end
            end

            S_RD_DATA: begin
               if (m_axi_rvalid) begin
                  if (m_axi_rresp != 2'b00) begin
                     fault      <= 1'b1;
                     fault_code <= FAULT_RRESP;
                     state      <= S_FAULT;
                  end else if (m_axi_rlast != (beat_idx == (sub_len - 5'd1))) begin
                     fault      <= 1'b1;
                     fault_code <= FAULT_RLAST;
                     state      <= S_FAULT;
                  end else begin
                     ddram_dout       <= m_axi_rdata;
                     ddram_dout_ready <= 1'b1;
                     if (m_axi_rlast) begin
                        logic [8:0]  next_rem;
                        logic [31:0] next_addr;
                        next_rem  = rem_beats - {4'd0, sub_len};
                        next_addr = cur_addr + {24'd0, sub_len, 3'b000};
                        if (next_rem == 9'd0) begin
                           busy_state <= 1'b0;
                           state      <= S_IDLE;
                        end else begin
                           logic [4:0] nlen;
                           logic [4:0] nlen_m1;
                           nlen         = calc_sub_len(next_addr, next_rem);
                           nlen_m1      = nlen - 5'd1;
                           cur_addr     <= next_addr;
                           rem_beats    <= next_rem;
                           sub_len      <= nlen;
                           m_axi_araddr <= next_addr;
                           m_axi_arlen  <= nlen_m1[3:0];
                           state        <= S_RD_AR;
                        end
                     end else begin
                        beat_idx <= beat_idx + 5'd1;
                     end
                  end
               end
            end

            S_WR_SEND: begin
               if (m_axi_awvalid && m_axi_awready) aw_sent <= 1'b1;
               if (m_axi_wvalid  && m_axi_wready)  w_sent  <= 1'b1;
               if ((aw_sent || (m_axi_awvalid && m_axi_awready)) &&
                   (w_sent  || (m_axi_wvalid  && m_axi_wready))) begin
                  state <= S_WR_RESP;
               end
            end

            S_WR_RESP: begin
               if (m_axi_bvalid) begin
                  if (m_axi_bresp != 2'b00) begin
                     fault      <= 1'b1;
                     fault_code <= FAULT_BRESP;
                     state      <= S_FAULT;
                  end else begin
                     busy_state <= 1'b0;
                     state      <= S_IDLE;
                  end
               end
            end

            S_FAULT: begin
               // Sticky fault until reset.
            end

            default: begin
               fault      <= 1'b1;
               fault_code <= FAULT_BAD_REQ;
               state      <= S_FAULT;
            end
         endcase
      end
   end
endmodule
