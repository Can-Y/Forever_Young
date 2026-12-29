`timescale 1ns/1ps
// Experimental 32-bit address / 64-bit data AXI4 crossing. No IDs, only the
// five carried channels; INCR/burst limits come from the upstream bridge.
// Both clocks must remain running until every response and FIFO is drained.
// Channel live signals are startup status, NOT idle/drain acknowledgments.
// Static-side AXI transaction monitoring and the producer's real idle evidence
// are BOTH mandatory before isolation/reconfiguration. A common reset may be
// asserted only when those external checks are satisfied. No unilateral reset.
module snes_axi_cdc_ordered_repeat_v2(
 input wire reset_async,s_clk,m_clk,stop_request,output wire stop_ack,stop_fault,
 input wire [31:0] s_awaddr,input wire [7:0] s_awlen,input wire [2:0] s_awsize,input wire [1:0] s_awburst,input wire s_awvalid,output wire s_awready,
 input wire [63:0] s_wdata,input wire [7:0] s_wstrb,input wire s_wlast,s_wvalid,output wire s_wready,
 output wire [1:0] s_bresp,output wire s_bvalid,input wire s_bready,
 input wire [31:0] s_araddr,input wire [7:0] s_arlen,input wire [2:0] s_arsize,input wire [1:0] s_arburst,input wire s_arvalid,output wire s_arready,
 output wire [63:0] s_rdata,output wire [1:0] s_rresp,output wire s_rlast,s_rvalid,input wire s_rready,
 output wire [31:0] m_awaddr,output wire [7:0] m_awlen,output wire [2:0] m_awsize,output wire [1:0] m_awburst,output wire m_awvalid,input wire m_awready,
 output wire [63:0] m_wdata,output wire [7:0] m_wstrb,output wire m_wlast,m_wvalid,input wire m_wready,
 input wire [1:0] m_bresp,input wire m_bvalid,output wire m_bready,
 output wire [31:0] m_araddr,output wire [7:0] m_arlen,output wire [2:0] m_arsize,output wire [1:0] m_arburst,output wire m_arvalid,input wire m_arready,
 input wire [63:0] m_rdata,input wire [1:0] m_rresp,input wire m_rlast,m_rvalid,output wire m_rready,
 output wire s_channels_live,m_channels_live
);
 wire [4:0] sl,ml;wire ackaw,ackw,ackar,faw,fw,far;
 // Informational only; do not use as drain or reset authorization.
 assign s_channels_live=ml[2] && ml[4];assign m_channels_live=sl[2] && sl[4];
 assign stop_ack=ackaw&&ackw&&ackar&&!stop_fault;assign stop_fault=faw||fw||far;
 snes_ordered_stop_wide_repeat_v2 #(.DATA_WIDTH(45)) aw(.reset_async(reset_async),.s_clk(s_clk),.m_clk(m_clk),.stop_request(stop_request),.s_data({s_awaddr,s_awlen,s_awsize,s_awburst}),.s_valid(s_awvalid),.s_ready(s_awready),.m_data({m_awaddr,m_awlen,m_awsize,m_awburst}),.m_valid(m_awvalid),.m_ready(m_awready),.stop_ack(ackaw),.fault(faw));
 snes_ordered_stop_wide_repeat_v2 #(.DATA_WIDTH(73)) w(.reset_async(reset_async),.s_clk(s_clk),.m_clk(m_clk),.stop_request(stop_request),.s_data({s_wdata,s_wstrb,s_wlast}),.s_valid(s_wvalid),.s_ready(s_wready),.m_data({m_wdata,m_wstrb,m_wlast}),.m_valid(m_wvalid),.m_ready(m_wready),.stop_ack(ackw),.fault(fw));
 snes_async_channel #(.WIDTH(2)) b(reset_async,m_clk,m_bresp,m_bvalid,m_bready,s_clk,s_bresp,s_bvalid,s_bready,sl[2],ml[2]);
 snes_ordered_stop_wide_repeat_v2 #(.DATA_WIDTH(45)) ar(.reset_async(reset_async),.s_clk(s_clk),.m_clk(m_clk),.stop_request(stop_request),.s_data({s_araddr,s_arlen,s_arsize,s_arburst}),.s_valid(s_arvalid),.s_ready(s_arready),.m_data({m_araddr,m_arlen,m_arsize,m_arburst}),.m_valid(m_arvalid),.m_ready(m_arready),.stop_ack(ackar),.fault(far));
 snes_async_channel #(.WIDTH(67)) r(reset_async,m_clk,{m_rdata,m_rresp,m_rlast},m_rvalid,m_rready,s_clk,{s_rdata,s_rresp,s_rlast},s_rvalid,s_rready,sl[4],ml[4]);
endmodule
