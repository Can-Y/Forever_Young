`timescale 1ns/1ps
// Experimental BD wrapper; reset and abort/commit must be sequenced externally.
module snes_capture_cdc_bd_v2(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXIS, ASSOCIATED_RESET src_reset, FREQ_HZ 100000000" *) input wire s_clk,
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF M_AXIS, ASSOCIATED_RESET dst_reset, FREQ_HZ 21477273" *) input wire m_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire src_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire dst_reset,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TDATA" *) input wire [23:0] s_data,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TUSER" *) input wire s_sof,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TLAST" *) input wire s_eol,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TVALID" *) input wire s_valid,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TREADY" *) output wire s_ready,
 input wire s_commit_valid,output wire s_commit_ready,input wire s_abort_req,output wire s_abort_ack,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) output wire [23:0] m_data,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TUSER" *) output wire m_sof,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TLAST" *) output wire m_eol,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output wire m_valid,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input wire m_ready,
 output wire m_commit_valid,input wire m_commit_ready,output wire m_abort_req,input wire m_abort_ack,(* X_INTERFACE_IGNORE = "true" *) output wire m_discard_reset
);
 wire reset_async=src_reset | dst_reset;
 gba_video_cdc_bridge #(.ADDR_BITS(9)) bridge(.reset_async(reset_async),.s_clk(s_clk),.m_clk(m_clk),.s_data(s_data),.s_sof(s_sof),.s_eol(s_eol),.s_valid(s_valid),.s_ready(s_ready),.s_commit_valid(s_commit_valid),.s_commit_ready(s_commit_ready),.s_abort_req(s_abort_req),.s_abort_ack(s_abort_ack),.m_data(m_data),.m_sof(m_sof),.m_eol(m_eol),.m_valid(m_valid),.m_ready(m_ready),.m_commit_valid(m_commit_valid),.m_commit_ready(m_commit_ready),.m_abort_req(m_abort_req),.m_abort_ack(m_abort_ack),.m_discard_reset(m_discard_reset));
endmodule
