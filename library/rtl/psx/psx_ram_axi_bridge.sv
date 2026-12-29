`timescale 1ns/1ps
// Replaces external SDR SDRAM (sdram.sv) for PSX_MiSTer Main RAM (2 MiB) and
// BIOS ROM (512 KiB x BIOS_SLOTS) using a Zynq-7000 AXI3 HP 64-bit port.
//
// Clocking:
//   - Core bus runs on clk3x (101.6 MHz), synchronous 3:1 with clk1x (33.9 MHz).
//   - DMA write FIFO (DMAfifoOut) is clocked on clk3x (zero CDC).
//   - CPU I-cache fill port (cache_wr/cache_addr/cache_data) is clocked on clk3x (zero CDC).
//   - ram_done, dma_reqprocessed, dma_wr/dma_data are emitted as clean 1-cycle
//     clk1x pulses using clk3x->clk1x toggle handshakes.
//
// Address mapping (ram_Adr[24:0] byte address from psx_top):
//   ram_Adr[24:23] == 2'b00 -> Main RAM (2 MiB): RAM_BASE_ADDR + ram_Adr[20:0]
//   ram_Adr[24:23] == 2'b01 -> BIOS ROM:
//     BIOS_SLOTS == 1: BIOS_BASE_ADDR + ram_Adr[18:0] (single 512 KiB slot)
//     BIOS_SLOTS == 4: BIOS_BASE_ADDR + ram_Adr[20:0] (region[1:0] * 512 KiB)
//   ram_dmafifo_adr[22:0]   -> Main RAM (2 MiB): RAM_BASE_ADDR + ram_dmafifo_adr[20:0]
module psx_ram_axi_bridge #(
   parameter logic [31:0] RAM_BASE_ADDR  = 32'h0840_0000,
   parameter logic [31:0] BIOS_BASE_ADDR = 32'h0860_0000,
   parameter int          BIOS_SLOTS     = 1
) (
   input  logic        clk1x,
   input  logic        clk3x,
   input  logic        reset,
   input  logic        quiesce,
   output logic        drained,
   output logic        fault,
   output logic [3:0]  fault_code,

   // PSX_MiSTer RAM/BIOS/DMA interface
   input  logic [31:0] ram_data_write,
   output logic [31:0] ram_data_read32,
   input  logic [24:0] ram_adr,
   input  logic [1:0]  ram_cnt_dma,
   input  logic [3:0]  ram_be,
   input  logic        ram_rnw,
   input  logic        ram_ena,
   input  logic        ram_dma,
   input  logic        ram_cache,
   output logic        ram_done,

   // DMA write FIFO (clk3x)
   input  logic [22:0] ram_dmafifo_adr,
   input  logic [31:0] ram_dmafifo_data,
   input  logic        ram_dmafifo_empty,
   output logic        ram_dmafifo_read,

   // CPU I-cache fill (clk3x)
   output logic [3:0]  cache_wr,
   output logic [31:0] cache_data,
   output logic [7:0]  cache_addr,

   // DMA read return (clk1x)
   output logic        dma_wr,
   output logic        dma_reqprocessed,
   output logic [31:0] dma_data,

   // AXI3 64-bit Master (PS7 S_AXI_HP1, clk3x)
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

   localparam logic [3:0] FAULT_NONE     = 4'd0;
   localparam logic [3:0] FAULT_BAD_ADDR = 4'd1;
   localparam logic [3:0] FAULT_RRESP    = 4'd2;
   localparam logic [3:0] FAULT_RLAST    = 4'd3;
   localparam logic [3:0] FAULT_BRESP    = 4'd4;
   localparam logic [3:0] FAULT_BAD_REQ  = 4'd5;

   // Capture clk1x ram_ena pulse via toggle so clk3x never misses or double-samples it.
   logic        req_tog_1x;
   logic [24:0] req_adr_1x;
   logic [31:0] req_wdata_1x;
   logic [3:0]  req_be_1x;
   logic        req_rnw_1x;
   logic        req_dma_1x;
   logic        req_cache_1x;
   logic [1:0]  req_cnt_dma_1x;

   // Response toggles from clk3x back to clk1x.
   logic        ram_done_tog_3x, ram_done_tog_1x;
   logic [31:0] ram_rdata_3x;
   logic        dma_ack_tog_3x, dma_ack_tog_1x;
   logic        dma_send_tog_3x, dma_send_tog_1x;
   logic [31:0] dma_words_3x [0:3];
   logic [1:0]  dma_len_3x;
   logic        dma_active_1x;
   logic [1:0]  dma_idx_1x;
   logic [1:0]  dma_cnt_1x;

   // Reset synchronized pulse generation in clk1x.
   always_ff @(posedge clk1x) begin
      if (reset) begin
         req_tog_1x       <= 1'b0;
         req_adr_1x       <= 25'd0;
         req_wdata_1x     <= 32'd0;
         req_be_1x        <= 4'd0;
         req_rnw_1x       <= 1'b1;
         req_dma_1x       <= 1'b0;
         req_cache_1x     <= 1'b0;
         req_cnt_dma_1x   <= 2'd0;
         ram_done_tog_1x  <= 1'b0;
         ram_done         <= 1'b0;
         ram_data_read32  <= 32'd0;
         dma_ack_tog_1x   <= 1'b0;
         dma_reqprocessed <= 1'b0;
         dma_send_tog_1x  <= 1'b0;
         dma_active_1x    <= 1'b0;
         dma_idx_1x       <= 2'd0;
         dma_cnt_1x       <= 2'd0;
         dma_wr           <= 1'b0;
         dma_data         <= 32'd0;
      end else begin
         ram_done         <= 1'b0;
         dma_reqprocessed <= 1'b0;
         dma_wr           <= 1'b0;

         if (ram_ena && !quiesce) begin
            req_tog_1x     <= ~req_tog_1x;
            req_adr_1x     <= ram_adr;
            req_wdata_1x   <= ram_data_write;
            req_be_1x      <= ram_be;
            req_rnw_1x     <= ram_rnw;
            req_dma_1x     <= ram_dma;
            req_cache_1x   <= ram_cache;
            req_cnt_dma_1x <= ram_cnt_dma;
         end

         if (ram_done_tog_3x != ram_done_tog_1x) begin
            ram_done_tog_1x <= ram_done_tog_3x;
            ram_data_read32 <= ram_rdata_3x;
            ram_done        <= 1'b1;
         end

         if (dma_ack_tog_3x != dma_ack_tog_1x) begin
            dma_ack_tog_1x   <= dma_ack_tog_3x;
            dma_reqprocessed <= 1'b1;
         end

         if (dma_active_1x) begin
            dma_wr   <= 1'b1;
            dma_data <= dma_words_3x[dma_idx_1x];
            if (dma_idx_1x == dma_cnt_1x) begin
               dma_active_1x <= 1'b0;
            end else begin
               dma_idx_1x <= dma_idx_1x + 2'd1;
            end
         end else if (dma_send_tog_3x != dma_send_tog_1x) begin
            dma_send_tog_1x <= dma_send_tog_3x;
            dma_wr          <= 1'b1;
            dma_data        <= dma_words_3x[0];
            dma_cnt_1x      <= dma_len_3x;
            if (dma_len_3x == 2'd0) begin
               dma_active_1x <= 1'b0;
            end else begin
               dma_idx_1x    <= 2'd1;
               dma_active_1x <= 1'b1;
            end
         end
      end
   end

   typedef enum logic [2:0] {
      S_IDLE,
      S_RD_AR,
      S_RD_DATA,
      S_CACHE_FILL,
      S_WR_SEND,
      S_WR_RESP,
      S_FAULT
   } state_t;

   state_t      state;
   logic        req_tog_seen;
   logic        cur_is_cache;
   logic        cur_is_dma;
   logic        cur_is_dmafifo;
   logic [1:0]  cur_dma_cnt;
   logic [1:0]  cur_word_off;
   logic        cur_addr_bit2;
   logic [7:0]  cur_cache_addr;
   logic [1:0]  fill_idx;
   logic [63:0] rd_qwords [0:2];
   logic [1:0]  rd_total_beats;
   logic [1:0]  rd_beat_idx;
   logic [1:0]  cur_sub_beats;
   logic [31:0] rd_next_addr;
   logic [1:0]  rd_rem_beats;
   logic        aw_sent, w_sent;

   // Constant AXI3 attributes (64-bit INCR, Normal Non-cacheable).
   assign m_axi_awsize  = 3'b011;
   assign m_axi_awburst = 2'b01;
   assign m_axi_awprot  = 3'b000;
   assign m_axi_awcache = 4'b0011;
   assign m_axi_awlen   = 4'd0;
   assign m_axi_wlast   = 1'b1;
   assign m_axi_arsize  = 3'b011;
   assign m_axi_arburst = 2'b01;
   assign m_axi_arprot  = 3'b000;
   assign m_axi_arcache = 4'b0011;

   assign m_axi_awvalid = (state == S_WR_SEND) && !aw_sent;
   assign m_axi_wvalid  = (state == S_WR_SEND) && !w_sent;
   assign m_axi_bready  = (state == S_WR_RESP);
   assign m_axi_arvalid = (state == S_RD_AR);
   assign m_axi_rready  = (state == S_RD_DATA);

   function automatic logic map_req_addr(
      input  logic [24:0] adr,
      input  logic        rnw,
      output logic [31:0] phys
   );
      if (adr[24:23] == 2'b00) begin
         phys = RAM_BASE_ADDR + {11'd0, adr[20:0]};
         return 1'b1;
      end else if (adr[24:23] == 2'b01 && rnw) begin
         if (BIOS_SLOTS == 1)
            phys = BIOS_BASE_ADDR + {13'd0, adr[18:0]};
         else
            phys = BIOS_BASE_ADDR + {11'd0, adr[20:0]};
         return 1'b1;
      end
      phys = 32'd0;
      return 1'b0;
   endfunction

   function automatic logic [1:0] pick_sub_beats(input logic [31:0] addr, input logic [1:0] rem);
      logic [9:0] to_4k;
      to_4k = 10'd512 - {1'b0, addr[11:3]};
      if (to_4k < {8'd0, rem})
         return to_4k[1:0];
      return rem;
   endfunction

   function automatic logic [31:0] pick_word_from_buf(input logic [63:0] q0, input logic [63:0] q1, input logic [63:0] q2, input logic start_hi, input logic [1:0] widx);
      logic [2:0] slot;
      slot = {2'b00, start_hi} + {1'b0, widx};
      case (slot)
         3'd0: return q0[31:0];
         3'd1: return q0[63:32];
         3'd2: return q1[31:0];
         3'd3: return q1[63:32];
         3'd4: return q2[31:0];
         3'd5: return q2[63:32];
         default: return 32'd0;
      endcase
   endfunction

   always_ff @(posedge clk3x) begin
      ram_dmafifo_read <= 1'b0;
      cache_wr         <= 4'b0000;

      if (reset) begin
         state           <= S_IDLE;
         req_tog_seen    <= 1'b0;
         ram_done_tog_3x <= 1'b0;
         ram_rdata_3x    <= 32'd0;
         dma_ack_tog_3x  <= 1'b0;
         dma_send_tog_3x <= 1'b0;
         dma_len_3x      <= 2'd0;
         cache_data      <= 32'd0;
         cache_addr      <= 8'd0;
         cur_is_cache    <= 1'b0;
         cur_is_dma      <= 1'b0;
         cur_is_dmafifo  <= 1'b0;
         cur_dma_cnt     <= 2'd0;
         cur_word_off    <= 2'd0;
         cur_addr_bit2   <= 1'b0;
         cur_cache_addr  <= 8'd0;
         fill_idx        <= 2'd0;
         rd_total_beats  <= 2'd0;
         rd_beat_idx     <= 2'd0;
         cur_sub_beats   <= 2'd0;
         rd_next_addr    <= 32'd0;
         rd_rem_beats    <= 2'd0;
         aw_sent         <= 1'b0;
         w_sent          <= 1'b0;
         m_axi_awaddr    <= 32'd0;
         m_axi_wdata     <= 64'd0;
         m_axi_wstrb     <= 8'd0;
         m_axi_araddr    <= 32'd0;
         m_axi_arlen     <= 4'd0;
         drained         <= 1'b1;
         fault           <= 1'b0;
         fault_code      <= FAULT_NONE;
      end else begin
         // Register drained to prevent CDC-10 combinational glitches into PS/clk1x syncs.
         // With admission closed, only accepted AXI transactions must retire.
         drained <= (state == S_IDLE) && (quiesce || (
                    (req_tog_1x == req_tog_seen) &&
                    (ram_done_tog_3x == ram_done_tog_1x) &&
                    (dma_ack_tog_3x == dma_ack_tog_1x) &&
                    (dma_send_tog_3x == dma_send_tog_1x) &&
                    !dma_active_1x &&
                    ram_dmafifo_empty));
         case (state)
            S_IDLE: begin
               if (!quiesce && !fault) begin
                  // Priority 1: drain DMA write FIFO before any CPU/DMA read (RAW safety).
                  if (!ram_dmafifo_empty) begin
                     logic [31:0] faddr;
                     faddr          = RAM_BASE_ADDR + {11'd0, ram_dmafifo_adr[20:0]};
                     cur_is_dmafifo <= 1'b1;
                     m_axi_awaddr   <= {faddr[31:3], 3'b000};
                     m_axi_wdata    <= ram_dmafifo_adr[2] ? {ram_dmafifo_data, 32'd0} : {32'd0, ram_dmafifo_data};
                     m_axi_wstrb    <= ram_dmafifo_adr[2] ? 8'hF0 : 8'h0F;
                     aw_sent        <= 1'b0;
                     w_sent         <= 1'b0;
                     ram_dmafifo_read <= 1'b1;
                     state          <= S_WR_SEND;
                  end else if (req_tog_1x != req_tog_seen &&
                               (ram_done_tog_3x == ram_done_tog_1x) &&
                               !(req_dma_1x && (dma_active_1x || (dma_send_tog_3x != dma_send_tog_1x) || (dma_ack_tog_3x != dma_ack_tog_1x)))) begin
                     logic [31:0] paddr;
                     logic        ok;
                     req_tog_seen   <= req_tog_1x;
                     cur_is_dmafifo <= 1'b0;
                     cur_is_cache   <= req_cache_1x;
                     cur_is_dma     <= req_dma_1x;
                     cur_dma_cnt    <= req_cnt_dma_1x;
                     cur_word_off   <= req_adr_1x[3:2];
                     cur_addr_bit2  <= req_adr_1x[2];
                     cur_cache_addr <= req_adr_1x[11:4];

                     ok = map_req_addr(req_adr_1x, req_rnw_1x, paddr);
                     if (!ok) begin
                        fault      <= 1'b1;
                        fault_code <= FAULT_BAD_ADDR;
                        state      <= S_FAULT;
                     end else if (req_dma_1x && (!req_rnw_1x || req_cache_1x)) begin
                        fault      <= 1'b1;
                        fault_code <= FAULT_BAD_REQ;
                        state      <= S_FAULT;
                     end else if (req_rnw_1x) begin
                        logic [31:0] base_qaddr;
                        logic [1:0]  nbeats;
                        logic [1:0]  slen;
                        if (req_cache_1x) begin
                           // Aligned 16-byte line = 2 x 64-bit beats (never crosses 4 KiB).
                           base_qaddr = {paddr[31:4], 4'b0000};
                           nbeats     = 2'd2;
                        end else if (req_dma_1x) begin
                           // Up to 4 x 32-bit words; if starting at odd word, may span 3 QWords.
                           logic [2:0] total_w;
                           base_qaddr = {paddr[31:3], 3'b000};
                           total_w    = {2'b00, req_adr_1x[2]} + {1'b0, req_cnt_dma_1x} + 3'd1;
                           nbeats     = (total_w <= 3'd2) ? 2'd1 : ((total_w <= 3'd4) ? 2'd2 : 2'd3);
                           dma_ack_tog_3x <= ~dma_ack_tog_3x;
                        end else begin
                           base_qaddr = {paddr[31:3], 3'b000};
                           nbeats     = 2'd1;
                        end
                        slen           = pick_sub_beats(base_qaddr, nbeats);
                        rd_total_beats <= 2'd0;
                        rd_beat_idx    <= 2'd0;
                        rd_rem_beats   <= nbeats;
                        cur_sub_beats  <= slen;
                        rd_next_addr   <= base_qaddr;
                        m_axi_araddr   <= base_qaddr;
                        m_axi_arlen    <= {2'b00, slen - 2'd1};
                        state          <= S_RD_AR;
                     end else begin
                        m_axi_awaddr <= {paddr[31:3], 3'b000};
                        m_axi_wdata  <= req_adr_1x[2] ? {req_wdata_1x, 32'd0} : {32'd0, req_wdata_1x};
                        m_axi_wstrb  <= req_adr_1x[2] ? {req_be_1x, 4'b0000} : {4'b0000, req_be_1x};
                        aw_sent      <= 1'b0;
                        w_sent       <= 1'b0;
                        state        <= S_WR_SEND;
                     end
                  end
               end
            end

            S_RD_AR: begin
               if (m_axi_arready) begin
                  rd_beat_idx <= 2'd0;
                  state       <= S_RD_DATA;
               end
            end

            S_RD_DATA: begin
               if (m_axi_rvalid) begin
                  if (m_axi_rresp != 2'b00) begin
                     fault      <= 1'b1;
                     fault_code <= FAULT_RRESP;
                     state      <= S_FAULT;
                  end else if (m_axi_rlast != (rd_beat_idx == (cur_sub_beats - 2'd1))) begin
                     fault      <= 1'b1;
                     fault_code <= FAULT_RLAST;
                     state      <= S_FAULT;
                  end else begin
                     rd_qwords[rd_total_beats] <= m_axi_rdata;
                     rd_total_beats            <= rd_total_beats + 2'd1;
                     if (m_axi_rlast) begin
                        logic [1:0]  next_rem;
                        logic [31:0] next_addr;
                        next_rem  = rd_rem_beats - cur_sub_beats;
                        next_addr = rd_next_addr + {27'd0, cur_sub_beats, 3'b000};
                        if (next_rem != 2'd0) begin
                           logic [1:0] slen;
                           slen          = pick_sub_beats(next_addr, next_rem);
                           rd_rem_beats  <= next_rem;
                           cur_sub_beats <= slen;
                           rd_next_addr  <= next_addr;
                           m_axi_araddr  <= next_addr;
                           m_axi_arlen   <= {2'b00, slen - 2'd1};
                           state         <= S_RD_AR;
                        end else if (cur_is_cache) begin
                           cache_addr <= cur_cache_addr;
                           fill_idx   <= cur_word_off;
                           state      <= S_CACHE_FILL;
                        end else if (cur_is_dma) begin
                           logic [63:0] q0, q1, q2;
                           q0 = rd_qwords[0];
                           q1 = (rd_total_beats == 2'd1) ? m_axi_rdata : rd_qwords[1];
                           q2 = (rd_total_beats == 2'd2) ? m_axi_rdata : rd_qwords[2];
                           if (rd_total_beats == 2'd0) q0 = m_axi_rdata;
                           dma_words_3x[0] <= pick_word_from_buf(q0, q1, q2, cur_addr_bit2, 2'd0);
                           dma_words_3x[1] <= pick_word_from_buf(q0, q1, q2, cur_addr_bit2, 2'd1);
                           dma_words_3x[2] <= pick_word_from_buf(q0, q1, q2, cur_addr_bit2, 2'd2);
                           dma_words_3x[3] <= pick_word_from_buf(q0, q1, q2, cur_addr_bit2, 2'd3);
                           dma_len_3x      <= cur_dma_cnt;
                           dma_send_tog_3x <= ~dma_send_tog_3x;
                           state           <= S_IDLE;
                        end else begin
                           ram_rdata_3x    <= cur_addr_bit2 ? m_axi_rdata[63:32] : m_axi_rdata[31:0];
                           ram_done_tog_3x <= ~ram_done_tog_3x;
                           state           <= S_IDLE;
                        end
                     end else begin
                        rd_beat_idx <= rd_beat_idx + 2'd1;
                     end
                  end
               end
            end

            S_CACHE_FILL: begin
               cache_addr <= cur_cache_addr;
               cache_wr   <= (4'b0001 << fill_idx);
               case (fill_idx)
                  2'd0: cache_data <= rd_qwords[0][31:0];
                  2'd1: cache_data <= rd_qwords[0][63:32];
                  2'd2: cache_data <= rd_qwords[1][31:0];
                  2'd3: cache_data <= rd_qwords[1][63:32];
               endcase
               if (fill_idx == 2'd3) begin
                  case (cur_word_off)
                     2'd0: ram_rdata_3x <= rd_qwords[0][31:0];
                     2'd1: ram_rdata_3x <= rd_qwords[0][63:32];
                     2'd2: ram_rdata_3x <= rd_qwords[1][31:0];
                     2'd3: ram_rdata_3x <= rd_qwords[1][63:32];
                  endcase
                  ram_done_tog_3x <= ~ram_done_tog_3x;
                  state           <= S_IDLE;
               end else begin
                  fill_idx <= fill_idx + 2'd1;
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
                     if (!cur_is_dmafifo) begin
                        ram_done_tog_3x <= ~ram_done_tog_3x;
                     end
                     state <= S_IDLE;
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
