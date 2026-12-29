`timescale 1ns/1ps
// TV11-compatible managed wrapper for MiSTer-devel/PSX_MiSTer on AX7020.
// Replaces sms_managed_0 in design_1.bd:
//   - M_AXI_RAM  (clk3x = 101.620 MHz, AXI3 64-bit RW) -> PS7 S_AXI_HP1 (Main RAM + BIOS)
//   - M_AXI_VRAM (clk2x =  67.747 MHz, AXI3 64-bit RW) -> PS7 S_AXI_HP2 (VRAM + SPU + MC)
//   - M_AXIS     (video_clk = FCLK_CLK1 142 MHz)       -> sms_capture_transaction_0 (640x480)
//   - audio_l/r  (clk1x =  33.873 MHz)                 -> v9_pcm_axi (AU9 UDP 4258)
module psx_managed_bd(
   (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 ps_clk CLK", X_INTERFACE_PARAMETER="ASSOCIATED_RESET reset_async" *) input wire ps_clk,
   (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 core_clk CLK", X_INTERFACE_PARAMETER="FREQ_HZ 33873457, ASSOCIATED_RESET core_reset_out" *) input wire core_clk,
   (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 clk2x CLK", X_INTERFACE_PARAMETER="FREQ_HZ 67746914, ASSOCIATED_BUSIF M_AXI_VRAM, ASSOCIATED_RESET clk2x_reset_out" *) input wire clk2x,
   (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 clk3x CLK", X_INTERFACE_PARAMETER="FREQ_HZ 101620370, ASSOCIATED_BUSIF M_AXI_RAM, ASSOCIATED_RESET clk3x_reset_out" *) input wire clk3x,
   (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 clkvid CLK", X_INTERFACE_PARAMETER="FREQ_HZ 53693182" *) input wire clkvid,
   (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 video_clk CLK", X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF M_AXIS, ASSOCIATED_RESET video_reset_shared" *) input wire video_clk,
   (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset_async,
   input wire fatal_fault_async,

   // Mailbox front-end (ps_clk domain)
   input  wire        cmd_valid,
   output wire        cmd_ready,
   input  wire [7:0]  cmd_opcode,
   input  wire [31:0] cmd_addr,
   input  wire [31:0] cmd_data,
   input  wire [3:0]  cmd_strb,
   output wire        rsp_valid,
   input  wire        rsp_ready,
   output wire [15:0] rsp_seq,
   output wire [7:0]  rsp_code,
   output wire [31:0] rsp_data,
   output wire        cmd_timeout,
   output wire        cmd_busy,
   output wire        cmd_fault,
   input  wire        timeout_clear,

   // Full 17-bit ABI32 + physical fallback buttons (ps_clk domain)
   input  wire [16:0] buttons,

   // M_AXI_RAM: AXI3 64-bit RW master -> PS7 S_AXI_HP1 (clk3x)
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI3, READ_WRITE_MODE READ_WRITE, DATA_WIDTH 64, ADDR_WIDTH 32, MAX_BURST_LENGTH 16, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, FREQ_HZ 101620370" *) output wire [31:0] ram_awaddr,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM AWLEN" *)   output wire [3:0]  ram_awlen,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM AWSIZE" *)  output wire [2:0]  ram_awsize,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM AWBURST" *) output wire [1:0]  ram_awburst,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM AWPROT" *)  output wire [2:0]  ram_awprot,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM AWCACHE" *) output wire [3:0]  ram_awcache,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM AWVALID" *) output wire        ram_awvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM AWREADY" *) input  wire        ram_awready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM WDATA" *)   output wire [63:0] ram_wdata,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM WSTRB" *)   output wire [7:0]  ram_wstrb,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM WLAST" *)   output wire        ram_wlast,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM WVALID" *)  output wire        ram_wvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM WREADY" *)  input  wire        ram_wready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM BRESP" *)   input  wire [1:0]  ram_bresp,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM BVALID" *)  input  wire        ram_bvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM BREADY" *)  output wire        ram_bready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM ARADDR" *)  output wire [31:0] ram_araddr,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM ARLEN" *)   output wire [3:0]  ram_arlen,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM ARSIZE" *)  output wire [2:0]  ram_arsize,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM ARBURST" *) output wire [1:0]  ram_arburst,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM ARPROT" *)  output wire [2:0]  ram_arprot,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM ARCACHE" *) output wire [3:0]  ram_arcache,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM ARVALID" *) output wire        ram_arvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM ARREADY" *) input  wire        ram_arready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM RDATA" *)   input  wire [63:0] ram_rdata,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM RRESP" *)   input  wire [1:0]  ram_rresp,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM RLAST" *)   input  wire        ram_rlast,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM RVALID" *)  input  wire        ram_rvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_RAM RREADY" *)  output wire        ram_rready,

   // M_AXI_VRAM: AXI3 64-bit RW master -> PS7 S_AXI_HP2 (clk2x)
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI3, READ_WRITE_MODE READ_WRITE, DATA_WIDTH 64, ADDR_WIDTH 32, MAX_BURST_LENGTH 16, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, FREQ_HZ 67746914" *) output wire [31:0] vram_awaddr,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM AWLEN" *)   output wire [3:0]  vram_awlen,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM AWSIZE" *)  output wire [2:0]  vram_awsize,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM AWBURST" *) output wire [1:0]  vram_awburst,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM AWPROT" *)  output wire [2:0]  vram_awprot,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM AWCACHE" *) output wire [3:0]  vram_awcache,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM AWVALID" *) output wire        vram_awvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM AWREADY" *) input  wire        vram_awready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM WDATA" *)   output wire [63:0] vram_wdata,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM WSTRB" *)   output wire [7:0]  vram_wstrb,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM WLAST" *)   output wire        vram_wlast,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM WVALID" *)  output wire        vram_wvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM WREADY" *)  input  wire        vram_wready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM BRESP" *)   input  wire [1:0]  vram_bresp,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM BVALID" *)  input  wire        vram_bvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM BREADY" *)  output wire        vram_bready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM ARADDR" *)  output wire [31:0] vram_araddr,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM ARLEN" *)   output wire [3:0]  vram_arlen,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM ARSIZE" *)  output wire [2:0]  vram_arsize,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM ARBURST" *) output wire [1:0]  vram_arburst,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM ARPROT" *)  output wire [2:0]  vram_arprot,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM ARCACHE" *) output wire [3:0]  vram_arcache,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM ARVALID" *) output wire        vram_arvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM ARREADY" *) input  wire        vram_arready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM RDATA" *)   input  wire [63:0] vram_rdata,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM RRESP" *)   input  wire [1:0]  vram_rresp,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM RLAST" *)   input  wire        vram_rlast,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM RVALID" *)  input  wire        vram_rvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI_VRAM RREADY" *)  output wire        vram_rready,

   // M_AXIS 640x480 video stream -> sms_capture_transaction_0 (video_clk)
   (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TDATA" *)  output wire [23:0] video_data,
   (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output wire        video_valid,
   (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TUSER" *)  output wire        video_sof,
   (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TLAST" *)  output wire        video_eol,
   (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input  wire        video_ready,
   output wire video_commit_valid,
   input  wire video_commit_ready,
   output wire video_abort_req,
   input  wire video_abort_ack,
   (* X_INTERFACE_IGNORE="true" *) output wire video_discard_reset,
   (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire video_reset_shared,

   // AU9 stereo audio (clk1x = 33.873 MHz)
   output wire [15:0] audio_l,
   output wire [15:0] audio_r,

   // Status & synchronized resets for TV11 supervisors
   output wire ram_drained_ps,
   output wire ram_fault_ps,
   output wire vram_drained_ps,
   output wire vram_fault_ps,
   input  wire fifo_reset_authorized,
   output wire fifo_wr_busy,
   output wire fifo_rd_busy,
   (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire core_reset_out,
   (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire clk2x_reset_out,
   (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire clk3x_reset_out
);
   wire ps_reset_sync, core_reset_sync, clk2x_reset_sync, clk3x_reset_sync, vid_reset_sync;
   assign core_reset_out  = core_reset_sync;
   assign clk2x_reset_out = clk2x_reset_sync;
   assign clk3x_reset_out = clk3x_reset_sync;

   xpm_cdc_async_rst #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(0), .RST_ACTIVE_HIGH(1))
      u_rst_ps    (.src_arst(reset_async), .dest_clk(ps_clk),   .dest_arst(ps_reset_sync));
   xpm_cdc_async_rst #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(0), .RST_ACTIVE_HIGH(1))
      u_rst_1x    (.src_arst(reset_async), .dest_clk(core_clk), .dest_arst(core_reset_sync));
   xpm_cdc_async_rst #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(0), .RST_ACTIVE_HIGH(1))
      u_rst_2x    (.src_arst(reset_async), .dest_clk(clk2x),    .dest_arst(clk2x_reset_sync));
   xpm_cdc_async_rst #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(0), .RST_ACTIVE_HIGH(1))
      u_rst_3x    (.src_arst(reset_async), .dest_clk(clk3x),    .dest_arst(clk3x_reset_sync));
   xpm_cdc_async_rst #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(0), .RST_ACTIVE_HIGH(1))
      u_rst_vid   (.src_arst(reset_async), .dest_clk(clkvid),   .dest_arst(vid_reset_sync));

   (* KEEP="TRUE" *) reg fatal_ps = 1'b0;
   always @(posedge ps_clk) if (ps_reset_sync) fatal_ps <= 1'b0; else fatal_ps <= fatal_fault_async;
   (* ASYNC_REG="TRUE" *) reg [1:0] fatal_sync = 2'b00;
   always @(posedge core_clk or posedge core_reset_sync)
      if (core_reset_sync) fatal_sync <= 2'b00; else fatal_sync <= {fatal_sync[0], fatal_ps};

   // Button CDC from ps_clk -> core_clk
   (* ASYNC_REG="TRUE" *) reg [16:0] btn_meta = 17'd0, btn_sync = 17'd0;
   always @(posedge core_clk) begin btn_meta <= buttons; btn_sync <= btn_meta; end

   // Async mailbox crossing (5s quarantine timeout @ 100 MHz)
   wire        cv, cr, rv, rr;
   wire [15:0] cs, rs;
   wire [7:0]  co, rc;
   wire [31:0] ca, cd, rd;
   wire [3:0]  cb;
   dfx_async_mailbox #(.TIMEOUT_CYCLES(500000000)) mailbox (
      .s_clk(ps_clk), .s_reset(ps_reset_sync),
      .s_cmd_valid(cmd_valid), .s_cmd_ready(cmd_ready),
      .s_cmd_opcode(cmd_opcode), .s_cmd_addr(cmd_addr), .s_cmd_data(cmd_data), .s_cmd_strb(cmd_strb),
      .s_rsp_valid(rsp_valid), .s_rsp_ready(rsp_ready),
      .s_rsp_seq(rsp_seq), .s_rsp_code(rsp_code), .s_rsp_data(rsp_data),
      .s_timeout(cmd_timeout), .s_timeout_clear(timeout_clear),
      .s_busy(cmd_busy), .s_fault(cmd_fault),
      .d_clk(core_clk), .d_reset(core_reset_sync),
      .d_cmd_valid(cv), .d_cmd_ready(cr), .d_cmd_seq(cs),
      .d_cmd_opcode(co), .d_cmd_addr(ca), .d_cmd_data(cd), .d_cmd_strb(cb),
      .d_rsp_valid(rv), .d_rsp_ready(rr), .d_rsp_seq(rs), .d_rsp_code(rc), .d_rsp_data(rd)
   );

   // Core-domain control endpoint
   wire         halt, soft_rst, has_cd, fastboot, spu_on, is_pal, load_exe, pad_ds1;
   wire [1:0]   bios_region;
   wire [127:0] pads;
   wire         ram_drained_3x, ram_fault_3x, vram_drained_2x, vram_fault_2x;
   wire [3:0]   ram_fcode_3x, vram_fcode_2x;
   wire         video_fault, source_abort_ack;
   wire         psx_is_paused;

   (* ASYNC_REG="TRUE" *) reg [1:0] rdrn_1x, rflt_1x, vdrn_1x, vflt_1x;
   always @(posedge core_clk or posedge core_reset_sync) begin
      if (core_reset_sync) begin
         rdrn_1x <= 2'b00; rflt_1x <= 2'b00; vdrn_1x <= 2'b00; vflt_1x <= 2'b00;
      end else begin
         rdrn_1x <= {rdrn_1x[0], ram_drained_3x};
         rflt_1x <= {rflt_1x[0], ram_fault_3x};
         vdrn_1x <= {vdrn_1x[0], vram_drained_2x};
         vflt_1x <= {vflt_1x[0], vram_fault_2x};
      end
   end

   // Export synchronized drain/fault status to PS domain supervisors
   (* ASYNC_REG="TRUE" *) reg [1:0] rdrn_ps, rflt_ps, vdrn_ps, vflt_ps;
   always @(posedge ps_clk or posedge ps_reset_sync) begin
      if (ps_reset_sync) begin
         rdrn_ps <= 2'b00; rflt_ps <= 2'b00; vdrn_ps <= 2'b00; vflt_ps <= 2'b00;
      end else begin
         rdrn_ps <= {rdrn_ps[0], ram_drained_3x};
         rflt_ps <= {rflt_ps[0], ram_fault_3x};
         vdrn_ps <= {vdrn_ps[0], vram_drained_2x};
         vflt_ps <= {vflt_ps[0], vram_fault_2x};
      end
   end
   assign ram_drained_ps  = rdrn_ps[1];
   assign ram_fault_ps    = rflt_ps[1];
   assign vram_drained_ps = vdrn_ps[1];
   assign vram_fault_ps   = vflt_ps[1];

   // Allow the two quiesce synchronizers and registered drain feedback to settle.
   reg [7:0] halt_history;
   always @(posedge core_clk)
      if (core_reset_sync || !halt) halt_history <= 0;
      else halt_history <= {halt_history[6:0],1'b1};
   wire halted = halt && halt_history[7] && rdrn_1x[1] && vdrn_1x[1] && source_abort_ack;
   wire cd_req, cd_ack, cd_write, toc_write, card_dirty, pause_req;
   wire [31:0] cd_lba, toc_data;
   wire [8:0] toc_addr;
   wire [15:0] cd_data;
   wire [1:0] cards;
   wire [31:0] video_counts, video_size, video_health, captured_size;
   wire psx_running = !halt && !psx_is_paused;

   psx_mailbox #(
      .BIOS_BASE_ADDR(32'h0860_0000),
      .BIOS_BYTES(32'h0008_0000),
      .BIOS_SLOTS(4)
   ) control (
      .clk(core_clk), .reset(core_reset_sync),
      .cmd_valid(cv), .cmd_ready(cr), .cmd_seq(cs), .cmd_opcode(co),
      .cmd_addr(ca), .cmd_data(cd), .cmd_strb(cb),
      .rsp_valid(rv), .rsp_ready(rr), .rsp_seq(rs), .rsp_code(rc), .rsp_data(rd),
      .halted(halted), .running(psx_running),
      .video_counts(video_counts), .video_size(video_size), .captured_size(captured_size), .video_health(video_health),
      .cd_req(cd_req), .cd_ack(cd_ack), .cd_write(cd_write), .cd_data(cd_data),
      .cd_lba(cd_lba), .toc_write(toc_write), .toc_addr(toc_addr), .toc_data(toc_data),
      .cards(cards), .card_dirty(card_dirty), .pause_req(pause_req),
      .ram_fault(rflt_1x[1]), .vram_fault(vflt_1x[1]),
      .video_fault(video_fault), .fatal_fault(fatal_sync[1]),
      .ram_drained(rdrn_1x[1]), .vram_drained(vdrn_1x[1]),
      .ram_fcode(ram_fcode_3x), .vram_fcode(vram_fcode_2x),
      .halt(halt), .soft_reset_pulse(soft_rst),
      .bios_region(bios_region), .has_cd(has_cd), .fastboot(fastboot),
      .spu_on(spu_on), .is_pal(is_pal), .load_exe(load_exe), .pad_ds1(pad_ds1),
      .pads(pads)
   );

   // Hold PSX core in reset while halted or during soft reset pulse; keep AXI
   // bridges out of reset during halt so quiesce/drain completes cleanly.
   wire psx_reset = core_reset_sync || halt || soft_rst;

   // HP0/HP1/HP2 bridge wires
   wire        ddram_busy, ddram_dout_ready, ddram_rd, ddram_we;
   wire [7:0]  ddram_burstcnt, ddram_be;
   wire [28:0] ddram_addr;
   wire [63:0] ddram_dout, ddram_din;

   wire        ram_refresh, ram_rnw, ram_ena, ram_dma, ram_cache, ram_done;
   wire [31:0] ram_data_write, ram_data_read32, ram_dmafifo_data, cache_data, dma_data;
   wire [24:0] ram_adr;
   wire [1:0]  ram_cnt_dma;
   wire [3:0]  ram_be, cache_wr;
   wire [22:0] ram_dmafifo_adr;
   wire        ram_dmafifo_empty, ram_dmafifo_read, dma_wr, dma_reqprocessed;
   wire [7:0]  cache_addr;

   (* ASYNC_REG="TRUE" *) reg [1:0] halt_2x, halt_3x;
   always @(posedge clk2x or posedge clk2x_reset_sync)
      if (clk2x_reset_sync) halt_2x <= 2'b11; else halt_2x <= {halt_2x[0], halt};
   always @(posedge clk3x or posedge clk3x_reset_sync)
      if (clk3x_reset_sync) halt_3x <= 2'b11; else halt_3x <= {halt_3x[0], halt};

   // Bridge 1: VRAM / Memcard1 / Memcard2 / SPU RAM (4 MiB @ 0x0800_0000) -> S_AXI_HP2 (clk2x)
   psx_ddr3_axi_bridge #(
      .AXI_BASE_ADDR(32'h0800_0000),
      .MAX_BURST(16)
   ) u_vram_bridge (
      .clk(clk2x), .reset(clk2x_reset_sync), .quiesce(halt_2x[1]),
      .drained(vram_drained_2x), .fault(vram_fault_2x), .fault_code(vram_fcode_2x),
      .ddram_busy(ddram_busy), .ddram_burstcnt(ddram_burstcnt), .ddram_addr(ddram_addr),
      .ddram_dout(ddram_dout), .ddram_dout_ready(ddram_dout_ready), .ddram_rd(ddram_rd),
      .ddram_din(ddram_din), .ddram_be(ddram_be), .ddram_we(ddram_we),
      .m_axi_awaddr(vram_awaddr), .m_axi_awlen(vram_awlen), .m_axi_awsize(vram_awsize),
      .m_axi_awburst(vram_awburst), .m_axi_awprot(vram_awprot), .m_axi_awcache(vram_awcache),
      .m_axi_awvalid(vram_awvalid), .m_axi_awready(vram_awready),
      .m_axi_wdata(vram_wdata), .m_axi_wstrb(vram_wstrb), .m_axi_wlast(vram_wlast),
      .m_axi_wvalid(vram_wvalid), .m_axi_wready(vram_wready),
      .m_axi_bresp(vram_bresp), .m_axi_bvalid(vram_bvalid), .m_axi_bready(vram_bready),
      .m_axi_araddr(vram_araddr), .m_axi_arlen(vram_arlen), .m_axi_arsize(vram_arsize),
      .m_axi_arburst(vram_arburst), .m_axi_arprot(vram_arprot), .m_axi_arcache(vram_arcache),
      .m_axi_arvalid(vram_arvalid), .m_axi_arready(vram_arready),
      .m_axi_rdata(vram_rdata), .m_axi_rresp(vram_rresp), .m_axi_rlast(vram_rlast),
      .m_axi_rvalid(vram_rvalid), .m_axi_rready(vram_rready)
   );

   // Bridge 2: Main RAM (2 MiB @ 0x0840_0000) + BIOS (4x512 KiB @ 0x0860_0000) -> S_AXI_HP1 (clk3x)
   psx_ram_axi_bridge #(
      .RAM_BASE_ADDR(32'h0840_0000),
      .BIOS_BASE_ADDR(32'h0860_0000),
      .BIOS_SLOTS(4)
   ) u_ram_bridge (
      .clk1x(core_clk), .clk3x(clk3x), .reset(clk3x_reset_sync), .quiesce(halt_3x[1]),
      .drained(ram_drained_3x), .fault(ram_fault_3x), .fault_code(ram_fcode_3x),
      .ram_data_write(ram_data_write), .ram_data_read32(ram_data_read32),
      .ram_adr(ram_adr), .ram_cnt_dma(ram_cnt_dma), .ram_be(ram_be),
      .ram_rnw(ram_rnw), .ram_ena(ram_ena), .ram_dma(ram_dma),
      .ram_cache(ram_cache), .ram_done(ram_done),
      .ram_dmafifo_adr(ram_dmafifo_adr), .ram_dmafifo_data(ram_dmafifo_data),
      .ram_dmafifo_empty(ram_dmafifo_empty), .ram_dmafifo_read(ram_dmafifo_read),
      .cache_wr(cache_wr), .cache_data(cache_data), .cache_addr(cache_addr),
      .dma_wr(dma_wr), .dma_reqprocessed(dma_reqprocessed), .dma_data(dma_data),
      .m_axi_awaddr(ram_awaddr), .m_axi_awlen(ram_awlen), .m_axi_awsize(ram_awsize),
      .m_axi_awburst(ram_awburst), .m_axi_awprot(ram_awprot), .m_axi_awcache(ram_awcache),
      .m_axi_awvalid(ram_awvalid), .m_axi_awready(ram_awready),
      .m_axi_wdata(ram_wdata), .m_axi_wstrb(ram_wstrb), .m_axi_wlast(ram_wlast),
      .m_axi_wvalid(ram_wvalid), .m_axi_wready(ram_wready),
      .m_axi_bresp(ram_bresp), .m_axi_bvalid(ram_bvalid), .m_axi_bready(ram_bready),
      .m_axi_araddr(ram_araddr), .m_axi_arlen(ram_arlen), .m_axi_arsize(ram_arsize),
      .m_axi_arburst(ram_arburst), .m_axi_arprot(ram_arprot), .m_axi_arcache(ram_arcache),
      .m_axi_arvalid(ram_arvalid), .m_axi_arready(ram_arready),
      .m_axi_rdata(ram_rdata), .m_axi_rresp(ram_rresp), .m_axi_rlast(ram_rlast),
      .m_axi_rvalid(ram_rvalid), .m_axi_rready(ram_rready)
   );

   // Real PSX_MiSTer core (is_simu='0' -> full reset-only RAM/VRAM/SPU clear on release)
   wire        hsync_v, vsync_v, hblank_v, vblank_v, video_ce_v, video_interlace_v;
   wire [7:0]  vid_r, vid_g, vid_b;
   wire [10:0] disp_w;
   wire [9:0]  disp_h;
   wire [15:0] snd_l, snd_r;
   assign audio_l = halt ? 16'd0 : snd_l;
   assign audio_r = halt ? 16'd0 : snd_r;

   psx_mister_ax7020_wrap core (
      .clk1x(core_clk), .clk2x(clk2x), .clk3x(clk3x), .clkvid(clkvid),
      .reset(psx_reset), .isPaused(psx_is_paused), .pause(pause_req),
      .cd_hps_req(cd_req), .cd_hps_ack(cd_ack), .cd_hps_write(cd_write),
      .cd_hps_lba(cd_lba), .cd_hps_data(cd_data), .trackinfo_write(toc_write),
      .trackinfo_addr(toc_addr), .trackinfo_data(toc_data),
      .cards(cards), .card_dirty(card_dirty),
      .loadExe(load_exe), .fastboot(fastboot), .SPUon(spu_on),
      .biosregion(bios_region), .hasCD(has_cd), .isPal(is_pal),
      .padDS1(pad_ds1), .resetFromCD(),
      .ram_refresh(ram_refresh), .ram_dataWrite(ram_data_write), .ram_dataRead32(ram_data_read32),
      .ram_Adr(ram_adr), .ram_cntDMA(ram_cnt_dma), .ram_be(ram_be), .ram_rnw(ram_rnw),
      .ram_ena(ram_ena), .ram_dma(ram_dma), .ram_cache(ram_cache), .ram_done(ram_done),
      .ram_dmafifo_adr(ram_dmafifo_adr), .ram_dmafifo_data(ram_dmafifo_data),
      .ram_dmafifo_empty(ram_dmafifo_empty), .ram_dmafifo_read(ram_dmafifo_read),
      .cache_wr(cache_wr), .cache_data(cache_data), .cache_addr(cache_addr),
      .dma_wr(dma_wr), .dma_reqprocessed(dma_reqprocessed), .dma_data(dma_data),
      .DDRAM_BUSY(ddram_busy), .DDRAM_BURSTCNT(ddram_burstcnt), .DDRAM_ADDR(ddram_addr),
      .DDRAM_DOUT(ddram_dout), .DDRAM_DOUT_READY(ddram_dout_ready), .DDRAM_RD(ddram_rd),
      .DDRAM_DIN(ddram_din), .DDRAM_BE(ddram_be), .DDRAM_WE(ddram_we),
      .pad1_btns(btn_sync | pads[16:0]),
      .pad2_btns(pads[80:64]),
      .pad1_analog(pads[63:32]),
      .sound_out_left(snd_l), .sound_out_right(snd_r),
      .hsync(hsync_v), .vsync(vsync_v), .hblank(hblank_v), .vblank(vblank_v),
      .DisplayWidth(disp_w), .DisplayHeight(disp_h),
      .video_ce(video_ce_v), .video_interlace(video_interlace_v),
      .video_r(vid_r), .video_g(vid_g), .video_b(vid_b)
   );

   // Video adapter (dynamic PSX clkvid -> strict 640x480 AXIS on core_clk)
   wire [23:0] raw_data, token_data;
   wire        raw_valid, raw_sof, raw_eol, raw_ready;
   wire        token_valid, token_sof, token_eol, token_ready, commit, commit_ready;

   psx_video_axis_640x480 u_video_pack (
      .clkvid(clkvid), .clk1x(core_clk),
      .reset_vid(vid_reset_sync), .reset_1x(core_reset_sync), .abort_req(halt),
      .video_ce(video_ce_v), .hblank(hblank_v), .vblank(vblank_v),
      .video_r(vid_r), .video_g(vid_g), .video_b(vid_b),
      .disp_w(disp_w), .disp_h(disp_h), .odd_v(video_interlace_v),
      .video_counts(video_counts), .video_size(video_size), .video_health(video_health),
      .m_data(raw_data), .m_valid(raw_valid), .m_sof(raw_sof), .m_eol(raw_eol), .m_ready(raw_ready)
   );

   sms_frame_token #(.WIDTH(640), .HEIGHT(480)) token (
      .clk(core_clk), .reset(core_reset_sync), .abort_req(halt),
      .in_data(raw_data), .in_valid(raw_valid), .in_sof(raw_sof), .in_eol(raw_eol), .in_ready(raw_ready),
      .out_data(token_data), .out_valid(token_valid), .out_sof(token_sof), .out_eol(token_eol), .out_ready(token_ready),
      .commit_valid(commit), .commit_ready(commit_ready), .geometry_fault(video_fault)
   );

   sms_video_cdc_xpm #(.SHARED_SOURCE_RESET(1)) video_fifo (
      .shared_source_reset(core_reset_sync), .reset_async(reset_async),
      .s_clk(core_clk), .m_clk(video_clk),
      .fifo_reset_authorized(fifo_reset_authorized),
      .fifo_wr_busy(fifo_wr_busy), .fifo_rd_busy(fifo_rd_busy),
      .s_data(token_data), .s_sof(token_sof), .s_eol(token_eol), .s_valid(token_valid), .s_ready(token_ready),
      .s_commit_valid(commit), .s_commit_ready(commit_ready),
      .s_abort_req(halt), .s_abort_ack(source_abort_ack),
      .m_data(video_data), .m_sof(video_sof), .m_eol(video_eol), .m_valid(video_valid), .m_ready(video_ready),
      .m_commit_valid(video_commit_valid), .m_commit_ready(video_commit_ready),
      .m_abort_req(video_abort_req), .m_abort_ack(video_abort_ack),
      .m_discard_reset(video_discard_reset), .m_reset_sync(video_reset_shared)
   );
   // Metadata for the committed capture. Preserve all existing bus widths.
   psx_capture_size capture_size (
      .core_clk(core_clk), .core_reset(core_reset_sync), .halt(halt),
      .video_size(video_size), .commit_push(commit && commit_ready),
      .video_clk(video_clk), .video_reset(video_reset_shared),
      .video_abort(video_abort_req), .data_valid(video_valid),
      .data_sof(video_sof), .data_ready(video_ready),
      .commit_valid(video_commit_valid), .commit_ready(video_commit_ready),
      .captured_size(captured_size)
   );
endmodule
