`timescale 1ns/1ps
// Static experimental 100 MHz source -> capture clock CDC. Shared async reset
// must be coordinated with both FIFO clocks and capture-buffer invalidation.
// If COMMIT and ABORT overlap, preserve the already offered COMMIT token first.
// Receiver must process tokens in order and only acknowledge ABORT after VDMA
// stopped, FIFO drained, DDR responses completed and partial frame discarded.
module gba_video_cdc_bridge_split_reset #(parameter ADDR_BITS=4)(
 input wire s_reset,m_reset,s_clk,m_clk,
 input wire [23:0] s_data,input wire s_sof,s_eol,s_valid,output wire s_ready,
 input wire s_commit_valid,output wire s_commit_ready,input wire s_abort_req,output wire s_abort_ack,
 output wire [23:0] m_data,output wire m_sof,m_eol,m_valid,input wire m_ready,
 output wire m_commit_valid,input wire m_commit_ready,output wire m_abort_req,input wire m_abort_ack,output wire m_discard_reset
);
 wire cdc_ready;
 assign s_ready=cdc_ready && !s_commit_valid;
 gba_video_cdc_xpm_split_reset #(.ADDR_BITS(ADDR_BITS)) token_fifo(
  .s_reset(s_reset),.m_reset(m_reset),.s_clk(s_clk),.m_clk(m_clk),.s_data(s_data),.s_sof(s_sof),.s_eol(s_eol),.s_valid(s_valid && !s_commit_valid),.s_ready(cdc_ready),
  .s_commit_valid(s_commit_valid),.s_commit_ready(s_commit_ready),.s_abort_req(s_abort_req && !s_commit_valid),.s_abort_ack(s_abort_ack),
  .m_data(m_data),.m_sof(m_sof),.m_eol(m_eol),.m_valid(m_valid),.m_ready(m_ready),.m_commit_valid(m_commit_valid),.m_commit_ready(m_commit_ready),.m_abort_req(m_abort_req),.m_abort_ack(m_abort_ack),.m_discard_reset(m_discard_reset));
endmodule
