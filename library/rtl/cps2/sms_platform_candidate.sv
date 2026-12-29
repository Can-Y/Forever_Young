`timescale 1ns/1ps
// Experimental SMS platform boundary. All controls except video handshakes
// belong to core_clk; the integration must provide acknowledged CDC for PS.
// video_abort_ack must mean the sink discarded the partial frame and retired
// its writes; video_commit_ready must only publish a fully retired frame.
module sms_platform_candidate(
 output wire [31:0] fw_crc,qs_counts, input wire nv_we, input wire [6:0] nv_addr, input wire [7:0] nv_data,
 input wire cpu_clk,core_clk,video_clk,reset_async,halt_req,input wire [23:0] words,input wire [31:0] dips,input wire [127:0] pads,
 input wire core_reset_shared,
 input wire fifo_reset_authorized,output wire fifo_wr_busy,fifo_rd_busy,
 input wire [15:0] buttons,
 output wire halted,wram_ready,cache_fault,video_fault,
 output wire [31:0] araddr,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
 output wire [23:0] video_data,output wire video_valid,video_sof,video_eol,input wire video_ready,
 output wire video_commit_valid,input wire video_commit_ready,
 output wire video_abort_req,input wire video_abort_ack,output wire video_discard_reset,video_reset_shared,
 output wire [15:0] audio_l,audio_r
);
 wire core_idle,source_abort_ack,raw_valid,raw_sof,raw_eol,raw_ready;
 wire [23:0] raw_data,token_data;wire token_valid,token_sof,token_eol,token_ready,commit,commit_ready;
 wire core_reset=core_reset_shared;
 assign halted=halt_req && core_idle && source_abort_ack;
// The CPU clock is synchronous to the main core clock.
 wire [2:0] faults;
 wire token_fault;
 wire [15:0] l,r;
 assign audio_l=wram_ready ? l : 16'd0;
 assign audio_r=wram_ready ? r : 16'd0;
 assign cache_fault=|faults[1:0];
 assign video_fault=faults[2] || token_fault;
 cps_top core(.fw_crc(fw_crc),.qs_counts(qs_counts),.nv_we(nv_we),.nv_addr(nv_addr),.nv_data(nv_data),.clk96(core_clk),.clk48(cpu_clk),.reset(core_reset),.enable(!halt_req),
    .rom_base(32'h30000000),.rom_size({5'd0,words,3'd0}),.dips(dips),
    .pad1(pads[31:0] | {23'd0,buttons[8:0]}),.pad2(pads[63:32]),
    .pad3(pads[95:64]),.pad4(pads[127:96]),
    .pause(1'b0),.test_mode(1'b0),.service(1'b0),
    .araddr(araddr),.arvalid(arvalid),.arready(arready),.rdata(rdata),
    .rvalid(rvalid),.rlast(rlast),.rresp(rresp),.rready(rready),
    .video_data(raw_data),.video_valid(raw_valid),.video_ready(raw_ready),
    .video_sof(raw_sof),.video_last(raw_eol),.left(l),.right(r),
    .running(wram_ready),.read_idle(core_idle),.fault(faults));

 sms_frame_token #(.WIDTH(640),.HEIGHT(480)) token(.clk(core_clk),.reset(core_reset),.abort_req(halt_req),
  .in_data(raw_data),.in_valid(raw_valid),.in_sof(raw_sof),.in_eol(raw_eol),.in_ready(raw_ready),
  .out_data(token_data),.out_valid(token_valid),.out_sof(token_sof),.out_eol(token_eol),.out_ready(token_ready),
  .commit_valid(commit),.commit_ready(commit_ready),.geometry_fault(token_fault));
 sms_video_cdc_xpm #(.SHARED_SOURCE_RESET(1)) video_fifo(.shared_source_reset(core_reset_shared),.reset_async(reset_async),.s_clk(core_clk),.m_clk(video_clk),.fifo_reset_authorized(fifo_reset_authorized),.fifo_wr_busy(fifo_wr_busy),.fifo_rd_busy(fifo_rd_busy),
  .s_data(token_data),.s_sof(token_sof),.s_eol(token_eol),.s_valid(token_valid),.s_ready(token_ready),
  .s_commit_valid(commit),.s_commit_ready(commit_ready),.s_abort_req(halt_req),.s_abort_ack(source_abort_ack),
  .m_data(video_data),.m_sof(video_sof),.m_eol(video_eol),.m_valid(video_valid),.m_ready(video_ready),
  .m_commit_valid(video_commit_valid),.m_commit_ready(video_commit_ready),
  .m_abort_req(video_abort_req),.m_abort_ack(video_abort_ack),.m_discard_reset(video_discard_reset),.m_reset_sync(video_reset_shared));
endmodule
