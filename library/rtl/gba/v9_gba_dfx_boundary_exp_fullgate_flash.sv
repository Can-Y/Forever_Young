`timescale 1ns/1ps
// Experimental draft boundary. Not compatible with any frozen DFX RP.
module v9_gba_dfx_boundary_exp_fullgate_flash #(parameter integer TIMEOUT_CYCLES=100000)(
 input wire ctrl_clk,ctrl_reset,axi_clk,axi_reset,
 input wire capture_request,output wire capture_busy,capture_fault,
 input wire control_hold,output wire control_idle,
 input wire cmd_valid,output wire cmd_ready,input wire [7:0] cmd_opcode,input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output wire rsp_valid,input wire rsp_ready,output wire [15:0] rsp_seq,output wire [7:0] rsp_code,output wire [31:0] rsp_data,
 output wire cmd_busy,cmd_timeout,cmd_fault,input wire timeout_clear,
 output wire local_quiesced,memory_fault,video_fault,video_abort_req,input wire video_abort_ack,
 output wire [31:0] araddr,awaddr,output wire [7:0] arlen,awlen,output wire [2:0] arsize,awsize,output wire [1:0] arburst,awburst,
 output wire arvalid,input wire arready,input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
 output wire awvalid,input wire awready,output wire [63:0] wdata,output wire [7:0] wstrb,output wire wlast,wvalid,input wire wready,
 input wire [1:0] bresp,input wire bvalid,output wire bready,
 output wire [23:0] tdata,output wire tvalid,input wire tready,output wire tuser,tlast,
 output wire video_commit_valid,input wire video_commit_ready,
 input wire quiesce_req,hold_game_reset,reset_safe,output wire core_idle,video_idle,game_reset_active,
 output wire [31:0] rp_core_id,rp_abi_id,
 input wire gb_clk,gb_reset,nes_gated_clk,fast_clk,fast_reset,core_clk,core_reset,core_stopped,
 input wire [15:0] buttons_p1,buttons_p2,
 output wire signed [15:0] audio_l,audio_r,output wire audio_valid,audio_idle,input wire audio_ready,audio_mute,
 input wire id_request,output wire id_ack,id_heartbeat,output wire [31:0] id_core,id_abi,
 output wire button_fault,clock_enable,rm_fault
);
 wire [23:0] raw_tdata;wire raw_tvalid,raw_tready,raw_tuser,raw_tlast;
 wire raw_video_fault,raw_abort_req,raw_video_idle,commit_fault;
 assign video_idle=raw_video_idle && !video_commit_valid && !tvalid;
 assign video_fault=raw_video_fault || commit_fault;
 assign video_abort_req=raw_abort_req || commit_fault;
 gba_frame_commit frame_commit(.clk(axi_clk),.reset(axi_reset),.abort_req(video_abort_req),
  .in_valid(raw_tvalid),.in_ready(raw_tready),.in_data(raw_tdata),.in_sof(raw_tuser),.in_last(raw_tlast),
  .out_valid(tvalid),.out_ready(tready),.out_data(tdata),.out_sof(tuser),.out_last(tlast),
  .commit_valid(video_commit_valid),.commit_ready(video_commit_ready),.fault(commit_fault));
 wire arbiter_idle;
 wire cv,cr,rv,rr;wire [7:0] op,rc;wire [31:0] ca,cd,rd;wire [3:0] st;wire [15:0] seq;
 assign control_idle=arbiter_idle && !cmd_busy && !rv;
 // This core does not use NES gating; rm_fault is AXI-domain only.
 assign clock_enable=1'b0;
 assign rm_fault=memory_fault || video_fault;
 // Reserved common interface: GBA audio and second player are not implemented.

 assign audio_valid=1'b0;assign audio_idle=1'b1;
 // Isolated identity sideband uses a stable request/ack snapshot and heartbeat.
 // The static side must validate configured image, epoch and isolation.
 dfx_identity_rm #(.CORE_ID(32'h47424120),.ABI_ID(32'h47420004),.HB_DIV(8)) identity(
  .clk(ctrl_clk),.reset(ctrl_reset),.request(id_request),.ack(id_ack),.core_id(id_core),.abi_id(id_abi),.heartbeat(id_heartbeat));
 gba_button_arbiter input_control(.clk(ctrl_clk),.reset(ctrl_reset),.control_hold(control_hold),.control_idle(arbiter_idle),.buttons_p1(buttons_p1),
  .host_valid(cmd_valid),.host_ready(cmd_ready),.host_opcode(cmd_opcode),.host_addr(cmd_addr),.host_data(cmd_data),.host_strb(cmd_strb),
  .host_rsp_valid(rsp_valid),.host_rsp_ready(rsp_ready),.host_rsp_seq(rsp_seq),.host_rsp_code(rsp_code),.host_rsp_data(rsp_data),
  .core_valid(cv),.core_ready(cr),.core_opcode(op),.core_addr(ca),.core_data(cd),.core_strb(st),
  .core_rsp_valid(rv),.core_rsp_ready(rr),.core_rsp_seq(seq),.core_rsp_code(rc),.core_rsp_data(rd),.button_fault(button_fault));
 v9_gba_dfx_candidate_fullgate_flash #(.TIMEOUT_CYCLES(TIMEOUT_CYCLES)) inner(.v9left(audio_l),.v9right(audio_r),
  .capture_request(capture_request),.capture_busy(capture_busy),.capture_fault(capture_fault),.commit_valid(video_commit_valid),.commit_ready(video_commit_ready),.frame_fault(commit_fault),
  .cmd_valid(cv),.cmd_ready(cr),.cmd_opcode(op),.cmd_addr(ca),.cmd_data(cd),.cmd_strb(st),
  .rsp_valid(rv),.rsp_ready(rr),.rsp_seq(seq),.rsp_code(rc),.rsp_data(rd),
  .rp_quiesce_req(quiesce_req),.rp_hold_game_reset(hold_game_reset),.rp_reset_safe(reset_safe),
  .tdata(raw_tdata),.tvalid(raw_tvalid),.tready(raw_tready),.tuser(raw_tuser),.tlast(raw_tlast),
  .video_fault(raw_video_fault),.video_abort_req(raw_abort_req),
  .rp_core_idle(core_idle),.rp_video_idle(raw_video_idle),.rp_reset_active(game_reset_active),.*);
endmodule
