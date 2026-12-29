`timescale 1ns/1ps
// Startup reset overlap for the AXI-Lite tap and both converter interfaces.
// access_ready must fall only when upstream transactions are coordinated.
module sms_vdma_converter_reset(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET s_resetn:tap_reset" *) input wire ps_clk,
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET m_resetn" *) input wire mem_clk,
 input wire access_ready,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_LOW" *) output wire s_resetn,m_resetn,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire tap_reset);
 sms_vdma_resetn_sync s(.clk(ps_clk),.resetn_async(access_ready),.resetn_sync(s_resetn));
 sms_vdma_resetn_sync m(.clk(mem_clk),.resetn_async(access_ready),.resetn_sync(m_resetn));
 assign tap_reset=!s_resetn;
endmodule
