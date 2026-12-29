`timescale 1ns/1ps
// Experimental single-core full-bit subsystem, not a board design. All DDR
// accesses still require an external AXI bounds/response guard. External video
// drained/capture-ready signals must be synchronized into core_clk and reflect
// VDMA and DDR response retirement. Reset only after all AXI traffic drains.
module gb_full_system_candidate(
 input wire ps_clk,ps_reset,core_clk,core_sys_reset,video_clk,
 input wire [7:0] joystick_async,
 input wire cmd_valid,output wire cmd_ready,input wire [7:0] cmd_opcode,
 input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output wire rsp_valid,input wire rsp_ready,output wire [15:0] rsp_seq,
 output wire [7:0] rsp_code,output wire [31:0] rsp_data,
 output wire mail_timeout,mail_busy,mail_fault,mail_dst_up,core_fault,video_geometry_fault,
 output wire video_commit,input wire video_commit_ready,
 output wire video_abort_to_dma,input wire video_abort_dma_ack,
 input wire video_retired,video_capture_ready,external_fault,output wire video_discard_reset,
 output wire  cart_ready,
 output wire  cart_wait,
 output wire  cart_commit,
 output wire  has_save,
 output wire [7:0] ram_size,
 output wire rom_cfg_valid,output wire [24:0] rom_cfg_size,output wire rom_core_held,
 input wire rom_cfg_ready,rom_cfg_ok,
 output wire [23:0] m_data,
 output wire  m_valid,
 input wire  m_ready,
 output wire  m_user,
 output wire  m_last,
 output wire [31:0] awaddr,
 output wire [7:0] awlen,
 output wire [2:0] awsize,
 output wire [1:0] awburst,
 output wire  awvalid,
 input wire  awready,
 output wire [63:0] wdata,
 output wire [7:0] wstrb,
 output wire  wlast,
 output wire  wvalid,
 input wire  wready,
 input wire [1:0] bresp,
 input wire  bvalid,
 output wire  bready,
 output wire [31:0] araddr,
 output wire [7:0] arlen,
 output wire [2:0] arsize,
 output wire [1:0] arburst,
 output wire  arvalid,
 input wire  arready,
 input wire [63:0] rdata,
 input wire [1:0] rresp,
 input wire  rlast,
 input wire  rvalid,
 output wire  rready);
 wire game_reset,quiesce,core_quiesce,download,boot_wr,cart_wr,core_idle,cart_fault,loader_fault;
 wire [24:0] download_addr;wire [15:0] download_data;
 wire [23:0] src_data;wire src_valid,src_ready,src_sof,src_eol,abort_ack;
 // NES-level input bits 0..7 = Y,B,A,X,up,down,left,right.
 wire [7:0] joy_gb={joystick_async[3],joystick_async[2],joystick_async[1],joystick_async[0],
                    joystick_async[4],joystick_async[5],joystick_async[6],joystick_async[7]};
 (* ASYNC_REG="TRUE" *) reg [7:0] joy_meta,joy_sync;
 wire mail_failure;
 gb_mail_failure_cdc fail_cdc(.ps_clk(ps_clk),.ps_reset(ps_reset),.core_clk(core_clk),.core_reset(core_sys_reset),
  .timeout(mail_timeout),.fault(mail_fault),.failure(mail_failure));
 always @(posedge core_clk)if(core_sys_reset)begin joy_meta<=0;joy_sync<=0;end
 else begin joy_meta<=joy_gb;joy_sync<=joy_meta;end
 assign rom_core_held=game_reset;
 assign core_fault=cart_fault | loader_fault | video_geometry_fault | external_fault;
 assign core_quiesce=quiesce | core_fault | mail_failure;
 gb_rm_candidate core(
  .clk(core_clk),
  .reset(game_reset),
  .quiesce_req(core_quiesce),
  .joystick(joy_sync),
  .boot_wr(boot_wr),
  .cart_download(download),
  .cart_wr(cart_wr),
  .download_addr(download_addr),
  .download_data(download_data),
  .rom_base(32'h08000000),
  .ram_base(32'h0a000000),
  .cart_ready(cart_ready),
  .cart_wait(cart_wait),
  .cart_commit(cart_commit),
  .has_save(has_save),
  .ram_size(ram_size),
  .idle(core_idle),
  .error_sticky(cart_fault),
  .m_data(src_data),
  .m_valid(src_valid),
  .m_ready(src_ready),
  .m_user(src_sof),
  .m_last(src_eol),
  .awaddr(awaddr),
  .awlen(awlen),
  .awsize(awsize),
  .awburst(awburst),
  .awvalid(awvalid),
  .awready(awready),
  .wdata(wdata),
  .wstrb(wstrb),
  .wlast(wlast),
  .wvalid(wvalid),
  .wready(wready),
  .bresp(bresp),
  .bvalid(bvalid),
  .bready(bready),
  .araddr(araddr),
  .arlen(arlen),
  .arsize(arsize),
  .arburst(arburst),
  .arvalid(arvalid),
  .arready(arready),
  .rdata(rdata),
  .rresp(rresp),
  .rlast(rlast),
  .rvalid(rvalid),
  .rready(rready));
 gb_mailbox_control_bridge mailbox(.ps_clk(ps_clk),.ps_reset(ps_reset),.core_clk(core_clk),.core_sys_reset(core_sys_reset),
 .cmd_valid(cmd_valid),.cmd_ready(cmd_ready),.cmd_opcode(cmd_opcode),.cmd_addr(cmd_addr),.cmd_data(cmd_data),.cmd_strb(cmd_strb),
 .rsp_valid(rsp_valid),.rsp_ready(rsp_ready),.rsp_seq(rsp_seq),.rsp_code(rsp_code),.rsp_data(rsp_data),
 .timeout(mail_timeout),.busy(mail_busy),.mail_fault(mail_fault),.mail_dst_up(mail_dst_up),.core_reset(game_reset),.quiesce(quiesce),
 .download(download),.boot_wr(boot_wr),.cart_wr(cart_wr),.download_addr(download_addr),.download_data(download_data),
 .cart_commit(cart_commit),.cart_wait(cart_wait),.cart_ready(cart_ready),.core_idle(core_idle),
 .video_drained(video_retired && abort_ack),.capture_ready(video_capture_ready && !core_fault),.core_fault(loader_fault),
 .rom_cfg_valid(rom_cfg_valid),.rom_cfg_size(rom_cfg_size),.rom_cfg_ready(rom_cfg_ready),.rom_cfg_ok(rom_cfg_ok));
 gb_video_capture_cdc video(.reset_async(ps_reset | core_sys_reset),.src_clk(core_clk),.dst_clk(video_clk),
 .abort_req(core_quiesce),.in_data(src_data),.in_valid(src_valid),.in_sof(src_sof),.in_eol(src_eol),.in_ready(src_ready),
 .out_data(m_data),.out_valid(m_valid),.out_sof(m_user),.out_eol(m_last),.out_ready(m_ready),
 .commit_valid(video_commit),.commit_ready(video_commit_ready),.dst_abort_req(video_abort_to_dma),
 .dst_abort_ack(video_abort_dma_ack),.abort_ack(abort_ack),.discard_reset(video_discard_reset),.geometry_fault(video_geometry_fault));
endmodule

// The mailbox outputs are sticky PS-clock-domain levels; combine them only
// before a source register, then synchronize that registered level to core.
module gb_mail_failure_cdc(input wire ps_clk,ps_reset,core_clk,core_reset,timeout,fault,
 output wire failure);
 reg source=0;
 (* ASYNC_REG="TRUE" *) reg [1:0] sync=0;
 always @(posedge ps_clk)if(ps_reset)source<=0;else source<=timeout|fault;
 always @(posedge core_clk)if(core_reset)sync<=0;else sync<={sync[0],source};
 assign failure=sync[1];
endmodule
