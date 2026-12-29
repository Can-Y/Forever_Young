`timescale 1ns/1ps
// Experimental managed platform. PS command bus is synchronous to ps_clk;
// AXI-Lite registers and ROM AXI clock conversion are outside this wrapper.
module sms_managed_bd_v2(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET reset_async" *) input wire ps_clk,
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF M_AXI:M_SAVE, ASSOCIATED_RESET core_reset_out" *) input wire core_clk,
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF M_AXIS, ASSOCIATED_RESET video_reset_shared" *) input wire video_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset_async,input wire fatal_fault_async,
 input wire cmd_valid,output wire cmd_ready,input wire [7:0] cmd_opcode,
 input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output wire rsp_valid,input wire rsp_ready,output wire [15:0] rsp_seq,
 output wire [7:0] rsp_code,output wire [31:0] rsp_data,
 output wire cmd_timeout,cmd_busy,cmd_fault,input wire timeout_clear,
 input wire [15:0] buttons,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, READ_WRITE_MODE WRITE_ONLY, DATA_WIDTH 64, ADDR_WIDTH 32, MAX_BURST_LENGTH 1, NUM_WRITE_OUTSTANDING 1" *) output wire [31:0] awaddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE AWLEN" *) output wire [7:0] awlen,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE AWSIZE" *) output wire [2:0] awsize,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE AWBURST" *) output wire [1:0] awburst,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE AWVALID" *) output wire awvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE AWREADY" *) input wire awready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE WDATA" *) output wire [63:0] wdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE WSTRB" *) output wire [7:0] wstrb,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE WLAST" *) output wire wlast,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE WVALID" *) output wire wvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE WREADY" *) input wire wready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE BRESP" *) input wire [1:0] bresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE BVALID" *) input wire bvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_SAVE BREADY" *) output wire bready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, READ_WRITE_MODE READ_ONLY, DATA_WIDTH 64, ADDR_WIDTH 32, MAX_BURST_LENGTH 1, NUM_READ_OUTSTANDING 1" *) output wire [31:0] araddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARLEN" *) output wire [7:0] arlen,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARSIZE" *) output wire [2:0] arsize,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARBURST" *) output wire [1:0] arburst,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARVALID" *) output wire arvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARREADY" *) input wire arready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RDATA" *) input wire [63:0] rdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RRESP" *) input wire [1:0] rresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RLAST" *) input wire rlast,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RVALID" *) input wire rvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RREADY" *) output wire rready,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) output wire [23:0] video_data,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output wire video_valid,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TUSER" *) output wire video_sof,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TLAST" *) output wire video_eol,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input wire video_ready,
 output wire video_commit_valid,input wire video_commit_ready,
 output wire video_abort_req,input wire video_abort_ack,(* X_INTERFACE_IGNORE="true" *) output wire video_discard_reset, (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire video_reset_shared,
 output wire [15:0] audio_l,audio_r,
 input wire fifo_reset_authorized,output wire fifo_wr_busy,fifo_rd_busy,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire core_reset_out
);
 // Reset asserts asynchronously, releases only on each local clock. The
 // core-domain output is shared with the platform to avoid independent release.
 wire ps_reset_sync, core_reset_sync;
 assign core_reset_out=core_reset_sync;
 xpm_cdc_async_rst #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(0), .RST_ACTIVE_HIGH(1))
   ps_reset_synchronizer(.src_arst(reset_async), .dest_clk(ps_clk), .dest_arst(ps_reset_sync));
 xpm_cdc_async_rst #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(0), .RST_ACTIVE_HIGH(1))
   core_reset_synchronizer(.src_arst(reset_async), .dest_clk(core_clk), .dest_arst(core_reset_sync));
 // All six BD inputs to this fault aggregation are PS-clocked sticky/status
 // levels. Register the aggregate before the core-clock synchronizer to avoid
 // transferring combinational glitches; the other BD fault consumers retain
 // their original path. This adds one PS cycle to core fault observation.
 (* KEEP="TRUE" *) reg fatal_ps=0;
 always @(posedge ps_clk) if(ps_reset_sync) fatal_ps<=0; else fatal_ps<=fatal_fault_async;
 (* ASYNC_REG="TRUE" *) reg [1:0] fatal_sync=0;
 always @(posedge core_clk or posedge core_reset_sync)if(core_reset_sync)fatal_sync<=0;else fatal_sync<={fatal_sync[0],fatal_ps};
 assign arlen=0;assign arsize=3;assign arburst=1;
 wire cv,cr,rv,rr;wire [15:0] cs,rs;wire [7:0] co,rc;wire [31:0] ca,cd,rd;wire [3:0] cb;
 // A halt can wait for a frame boundary and VDMA drain; 100,000 PS cycles
 // would time out in 1 ms, before a normal 60 Hz frame completes. This is a
 // five-second quarantine threshold at the required 100 MHz PS clock.
 dfx_async_mailbox #(.TIMEOUT_CYCLES(500000000)) mailbox(.s_clk(ps_clk),.s_reset(ps_reset_sync),.s_cmd_valid(cmd_valid),.s_cmd_ready(cmd_ready),.s_cmd_opcode(cmd_opcode),.s_cmd_addr(cmd_addr),.s_cmd_data(cmd_data),.s_cmd_strb(cmd_strb),.s_rsp_valid(rsp_valid),.s_rsp_ready(rsp_ready),.s_rsp_seq(rsp_seq),.s_rsp_code(rsp_code),.s_rsp_data(rsp_data),.s_timeout(cmd_timeout),.s_timeout_clear(timeout_clear),.s_busy(cmd_busy),.s_fault(cmd_fault),.d_clk(core_clk),.d_reset(core_reset_sync),.d_cmd_valid(cv),.d_cmd_ready(cr),.d_cmd_seq(cs),.d_cmd_opcode(co),.d_cmd_addr(ca),.d_cmd_data(cd),.d_cmd_strb(cb),.d_rsp_valid(rv),.d_rsp_ready(rr),.d_rsp_seq(rs),.d_rsp_code(rc),.d_rsp_data(rd));
wire raw_valid,raw_sof,raw_eol,raw_ready,commit,commit_ready;
 wire token_valid,token_sof,token_eol,token_ready;
 wire [23:0] raw_data,token_data;
 wire halt_req,source_abort_ack,geometry_fault,video_fault,mem_fault,running;
 wire request_ready,reply_valid;
 reg stopping;
 always @(posedge core_clk)
   if(core_reset_sync) stopping<=0;
   else if(cv && cr) stopping<=co==2;
 assign halt_req=!running || video_fault || geometry_fault || mem_fault || fatal_sync[1];
 wire release_reply=!stopping || rc!=0 || (halt_req && source_abort_ack);
 wire allow_request=co!=5 || running || source_abort_ack;
 assign rv=reply_valid && release_reply;
 assign cr=request_ready && allow_request;
 reg reset_local=1, fatal_local=0;
 always @(posedge core_clk) begin
   reset_local<=core_reset_sync;
   fatal_local<=fatal_sync[1];
 end
 ngp_tv11 platform(
  .clk(core_clk),.reset(reset_local),.fatal_fault(fatal_local || geometry_fault),
  .cmd_valid(cv && allow_request),.cmd_ready(request_ready),.cmd_seq(cs),.cmd_opcode(co),
  .cmd_addr(ca),.cmd_data(cd),.cmd_strb(cb),.rsp_valid(reply_valid),.rsp_ready(rr && release_reply),
  .rsp_seq(rs),.rsp_code(rc),.rsp_data(rd),.running(running),.fault(mem_fault),.video_fault(video_fault),
  .araddr(araddr),.arvalid(arvalid),.arready(arready),.m_rdata(rdata),.rresp(rresp),
  .rlast(rlast),.rvalid(rvalid),.rready(rready),.awaddr(awaddr),.awvalid(awvalid),.awready(awready),
  .m_wdata(wdata),.m_wstrb(wstrb),.wvalid(wvalid),.wready(wready),.bresp(bresp),.bready(bready),.bvalid(bvalid),
  .awlen(awlen),.awsize(awsize),.awburst(awburst),.wlast(wlast),
  .video_data(raw_data),.video_valid(raw_valid),.video_sof(raw_sof),.video_eol(raw_eol),
  .video_ready(raw_ready),.audio_l(audio_l),.audio_r(audio_r));

 sms_frame_token #(.WIDTH(640),.HEIGHT(480)) token(.clk(core_clk),.reset(core_reset_sync),.abort_req(halt_req),
  .in_data(raw_data),.in_valid(raw_valid),.in_sof(raw_sof),.in_eol(raw_eol),.in_ready(raw_ready),
  .out_data(token_data),.out_valid(token_valid),.out_sof(token_sof),.out_eol(token_eol),.out_ready(token_ready),
  .commit_valid(commit),.commit_ready(commit_ready),.geometry_fault(geometry_fault));
 sms_video_cdc_xpm #(.SHARED_SOURCE_RESET(1)) video_fifo(.shared_source_reset(core_reset_sync),.reset_async(reset_async),.s_clk(core_clk),.m_clk(video_clk),.fifo_reset_authorized(fifo_reset_authorized),.fifo_wr_busy(fifo_wr_busy),.fifo_rd_busy(fifo_rd_busy),
  .s_data(token_data),.s_sof(token_sof),.s_eol(token_eol),.s_valid(token_valid),.s_ready(token_ready),
  .s_commit_valid(commit),.s_commit_ready(commit_ready),.s_abort_req(halt_req),.s_abort_ack(source_abort_ack),
  .m_data(video_data),.m_sof(video_sof),.m_eol(video_eol),.m_valid(video_valid),.m_ready(video_ready),
  .m_commit_valid(video_commit_valid),.m_commit_ready(video_commit_ready),
  .m_abort_req(video_abort_req),.m_abort_ack(video_abort_ack),.m_discard_reset(video_discard_reset),.m_reset_sync(video_reset_shared));
endmodule
