`timescale 1ns/1ps
// Experimental producer-to-display bridge; not a DFX ABI implementation.
// s_clk runs continuously; advance identifies each real PPU clock edge. The
// sink owns an unpublished framebuffer, discards on abort/reset and publishes
// only on COMMIT. Clocks/reset integration and quiesce remain external.
module snes_video_cdc_bridge_reset_v2(
 input wire mask_prev_vde,reset_async,s_clk,m_clk,advance,dot,hde,vde,input wire [23:0] ppu_bgr,
 input wire pal,high_res,interlace,v224,force_abort,inhibit,
 output wire [23:0] m_data,output wire m_valid,m_sof,m_eol,input wire m_ready,
 output wire m_commit_valid,input wire m_commit_ready,
 output wire m_abort_req,input wire m_abort_ack,output wire m_discard_reset,
 output wire mode_rejected,output wire source_abort,output wire source_abort_ack,output reg commit_pending
);
 (* ASYNC_REG="TRUE" *) reg [1:0] src_reset_pipe=2'b11;
 always @(posedge s_clk or posedge reset_async)
  if(reset_async)src_reset_pipe<=2'b11;else src_reset_pipe<={src_reset_pipe[0],1'b0};
 wire src_reset=src_reset_pipe[1];
 wire px,sof,eol,sampler_abort,sampler_commit;wire [23:0] rgb;
 wire [23:0] axis_data;wire axis_valid,axis_sof,axis_eol,axis_ready,cdc_ready,abort_ack,dropping,commit_ready;
 wire hold_next=commit_pending && axis_valid && axis_sof && !source_abort;
 assign source_abort_ack=abort_ack;
 wire commit_valid=commit_pending && (!axis_valid || axis_sof) && !source_abort && !sampler_abort && !force_abort && !inhibit;
 snes_ppu_sampler_commit sampler(.mask_prev_vde(mask_prev_vde),.clk(s_clk),.reset(src_reset),.advance(advance),.dot(dot),.hde(hde),.vde(vde),.ppu_bgr(ppu_bgr),.pal(pal),.high_res(high_res),.interlace(interlace),.v224(v224),.pixel_valid(px),.pixel_rgb(rgb),.pixel_sof(sof),.pixel_eol(eol),.frame_abort(sampler_abort),.frame_commit(sampler_commit),.mode_rejected(mode_rejected));
 snes_video_axis axis(.clk(s_clk),.reset(src_reset),.pixel_valid(px && !inhibit),.pixel_rgb(rgb),.pixel_sof(sof),.pixel_eol(eol),.frame_abort(sampler_abort || force_abort),.m_data(axis_data),.m_valid(axis_valid),.m_sof(axis_sof),.m_eol(axis_eol),.m_ready(axis_ready),.abort_req(source_abort),.abort_ack(abort_ack),.dropping(dropping));
 assign axis_ready=cdc_ready && !hold_next;
 snes_video_cdc_xpm cdc(.reset_async(reset_async),.s_clk(s_clk),.m_clk(m_clk),.s_data(axis_data),.s_sof(axis_sof),.s_eol(axis_eol),.s_valid(axis_valid && !hold_next),.s_ready(cdc_ready),.s_commit_valid(commit_valid),.s_commit_ready(commit_ready),.s_abort_req(source_abort),.s_abort_ack(abort_ack),.m_data(m_data),.m_valid(m_valid),.m_sof(m_sof),.m_eol(m_eol),.m_ready(m_ready),.m_commit_valid(m_commit_valid),.m_commit_ready(m_commit_ready),.m_abort_req(m_abort_req),.m_abort_ack(m_abort_ack),.m_discard_reset(m_discard_reset));
 always @(posedge s_clk)begin
  if(src_reset)commit_pending<=0;
  else if(source_abort || sampler_abort || force_abort || inhibit)commit_pending<=0;
  else if(sampler_commit && !dropping)commit_pending<=1;
  else if(commit_valid && commit_ready)commit_pending<=0;
 end
endmodule
