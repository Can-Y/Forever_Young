`timescale 1ns/1ps
// Experimental SMS platform boundary. All controls except video handshakes
// belong to core_clk; the integration must provide acknowledged CDC for PS.
// video_abort_ack must mean the sink discarded the partial frame and retired
// its writes; video_commit_ready must only publish a fully retired frame.
module sms_platform_candidate(
 input wire core_clk,video_clk,reset_async,halt_req,rom_loaded,capture_enable,invalidate,
 input wire core_reset_shared,
 input wire fifo_reset_authorized,output wire fifo_wr_busy,fifo_rd_busy,
 input wire [31:0] rom_base,input wire [23:0] rom_mask,input wire [1:0] cart_mode,input wire [15:0] buttons,
 output wire halted,wram_ready,cache_fault,invalidate_ready,video_fault,
 output wire [31:0] araddr,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
 output wire [23:0] video_data,output wire video_valid,video_sof,video_eol,input wire video_ready,
 output wire video_commit_valid,input wire video_commit_ready,
 output wire video_abort_req,input wire video_abort_ack,output wire video_discard_reset,video_reset_shared,
 input wire nv_req_valid,nv_req_write,nv_resp_ready,nv_save_committed,
 input wire [14:0] nv_req_addr,input wire [7:0] nv_req_data,
 output wire nv_req_ready,nv_resp_valid,nv_dirty,output wire [7:0] nv_resp_data,
 output wire [15:0] audio_l,audio_r
);
 wire core_idle,source_abort_ack,raw_valid,raw_sof,raw_eol,raw_ready;
 wire [23:0] raw_data,token_data;wire token_valid,token_sof,token_eol,token_ready,commit,commit_ready;
 wire core_reset=core_reset_shared;
 assign halted=halt_req && core_idle && source_abort_ack;
 md_core core(.clk(core_clk),.reset(core_reset),.host_hold(halt_req),
  .rom_loaded(rom_loaded),.capture_enable(capture_enable),.invalidate(invalidate),
  .rom_base(rom_base),.rom_mask(rom_mask),.cart_mode(cart_mode),.buttons(buttons),.wram_ready(wram_ready),
  .cache_idle(core_idle),.cache_fault(cache_fault),.invalidate_ready(invalidate_ready),
  .araddr(araddr),.arvalid(arvalid),.arready(arready),.rdata(rdata),.rresp(rresp),.rlast(rlast),.rvalid(rvalid),.rready(rready),
  .axis_data(raw_data),.axis_valid(raw_valid),.axis_user(raw_sof),.axis_last(raw_eol),.axis_ready(raw_ready),
  .nv_quiescent(halted),.nv_req_valid(nv_req_valid),.nv_req_write(nv_req_write),.nv_resp_ready(nv_resp_ready),
  .nv_save_committed(nv_save_committed),.nv_req_addr(nv_req_addr),.nv_req_data(nv_req_data),
  .nv_req_ready(nv_req_ready),.nv_resp_valid(nv_resp_valid),.nv_dirty(nv_dirty),.nv_resp_data(nv_resp_data),
  .audio_l(audio_l),.audio_r(audio_r));
 sms_frame_token #(.WIDTH(320),.HEIGHT(224)) token(.clk(core_clk),.reset(core_reset),.abort_req(halt_req),
  .in_data(raw_data),.in_valid(raw_valid),.in_sof(raw_sof),.in_eol(raw_eol),.in_ready(raw_ready),
  .out_data(token_data),.out_valid(token_valid),.out_sof(token_sof),.out_eol(token_eol),.out_ready(token_ready),
  .commit_valid(commit),.commit_ready(commit_ready),.geometry_fault(video_fault));
 sms_video_cdc_xpm #(.SHARED_SOURCE_RESET(1)) video_fifo(.shared_source_reset(core_reset_shared),.reset_async(reset_async),.s_clk(core_clk),.m_clk(video_clk),.fifo_reset_authorized(fifo_reset_authorized),.fifo_wr_busy(fifo_wr_busy),.fifo_rd_busy(fifo_rd_busy),
  .s_data(token_data),.s_sof(token_sof),.s_eol(token_eol),.s_valid(token_valid),.s_ready(token_ready),
  .s_commit_valid(commit),.s_commit_ready(commit_ready),.s_abort_req(halt_req),.s_abort_ack(source_abort_ack),
  .m_data(video_data),.m_sof(video_sof),.m_eol(video_eol),.m_valid(video_valid),.m_ready(video_ready),
  .m_commit_valid(video_commit_valid),.m_commit_ready(video_commit_ready),
  .m_abort_req(video_abort_req),.m_abort_ack(video_abort_ack),.m_discard_reset(video_discard_reset),.m_reset_sync(video_reset_shared));
endmodule
