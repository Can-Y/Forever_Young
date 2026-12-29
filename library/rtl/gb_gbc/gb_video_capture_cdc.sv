`timescale 1ns/1ps
// GB 160x144 frame checker and ordered video CDC; buffer publication belongs
// to the downstream VDMA transaction controller, never to this module.
module gb_video_capture_cdc(
 input wire reset_async,src_clk,dst_clk,abort_req,
 input wire [23:0] in_data,input wire in_valid,in_sof,in_eol,output wire in_ready,
 output wire [23:0] out_data,output wire out_valid,out_sof,out_eol,input wire out_ready,
 output wire commit_valid,input wire commit_ready,
 output wire dst_abort_req,input wire dst_abort_ack,output wire abort_ack,
 output wire discard_reset,geometry_fault
);
 (* ASYNC_REG="TRUE" *) reg [1:0] src_reset_pipe;
 always @(posedge src_clk or posedge reset_async)
  if (reset_async) src_reset_pipe <= 2'b11;
  else src_reset_pipe <= {src_reset_pipe[0],1'b0};
 wire [23:0] data;wire valid,sof,eol,ready,commit,commit_r;
 sms_frame_token #(.WIDTH(160),.HEIGHT(144)) frame_check_inst(
 .clk(src_clk),.reset(src_reset_pipe[1]),.abort_req(abort_req),
 .in_data(in_data),.in_valid(in_valid),.in_sof(in_sof),.in_eol(in_eol),.in_ready(in_ready),
 .out_data(data),.out_valid(valid),.out_sof(sof),.out_eol(eol),.out_ready(ready),
 .commit_valid(commit),.commit_ready(commit_r),.geometry_fault(geometry_fault));
 sms_video_cdc_xpm #(.ADDR_BITS(9)) fifo(
 .reset_async(reset_async),.s_clk(src_clk),.m_clk(dst_clk),
 .s_data(data),.s_sof(sof),.s_eol(eol),.s_valid(valid),.s_ready(ready),
 .s_commit_valid(commit),.s_commit_ready(commit_r),.s_abort_req(abort_req),.s_abort_ack(abort_ack),
 .m_data(out_data),.m_sof(out_sof),.m_eol(out_eol),.m_valid(out_valid),.m_ready(out_ready),
 .m_commit_valid(commit_valid),.m_commit_ready(commit_ready),.m_abort_req(dst_abort_req),
 .m_abort_ack(dst_abort_ack),.m_discard_reset(discard_reset));
endmodule
