`timescale 1ns/1ps
module snes_capture_axi_monitor_bd(
(* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI:M_AXI, ASSOCIATED_RESET reset" *) input wire clk,
(* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
output reg idle,
output reg fault,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, DATA_WIDTH 64, ADDR_WIDTH 32, READ_WRITE_MODE WRITE_ONLY, MAX_BURST_LENGTH 256" *) input wire [31:0] s_axi_awaddr,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWLEN" *) input wire [7:0] s_axi_awlen,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWSIZE" *) input wire [2:0] s_axi_awsize,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWBURST" *) input wire [1:0] s_axi_awburst,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWCACHE" *) input wire [3:0] s_axi_awcache,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWPROT" *) input wire [2:0] s_axi_awprot,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input wire s_axi_awvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output wire s_axi_awready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input wire [63:0] s_axi_wdata,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input wire [7:0] s_axi_wstrb,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WLAST" *) input wire s_axi_wlast,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input wire s_axi_wvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output wire s_axi_wready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output wire [1:0] s_axi_bresp,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output wire s_axi_bvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input wire s_axi_bready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, DATA_WIDTH 64, ADDR_WIDTH 32, READ_WRITE_MODE WRITE_ONLY, MAX_BURST_LENGTH 256" *) output wire [31:0] m_axi_awaddr,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWLEN" *) output wire [7:0] m_axi_awlen,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWSIZE" *) output wire [2:0] m_axi_awsize,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWBURST" *) output wire [1:0] m_axi_awburst,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWCACHE" *) output wire [3:0] m_axi_awcache,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWPROT" *) output wire [2:0] m_axi_awprot,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWVALID" *) output wire m_axi_awvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWREADY" *) input wire m_axi_awready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI WDATA" *) output wire [63:0] m_axi_wdata,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI WSTRB" *) output wire [7:0] m_axi_wstrb,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI WLAST" *) output wire m_axi_wlast,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI WVALID" *) output wire m_axi_wvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI WREADY" *) input wire m_axi_wready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI BRESP" *) input wire [1:0] m_axi_bresp,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI BVALID" *) input wire m_axi_bvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI BREADY" *) output wire m_axi_bready
);
assign m_axi_awaddr=s_axi_awaddr;
assign m_axi_awlen=s_axi_awlen;
assign m_axi_awsize=s_axi_awsize;
assign m_axi_awburst=s_axi_awburst;
assign m_axi_awcache=s_axi_awcache;
assign m_axi_awprot=s_axi_awprot;
assign m_axi_awvalid=s_axi_awvalid;
assign s_axi_awready=m_axi_awready;
assign m_axi_wdata=s_axi_wdata;
assign m_axi_wstrb=s_axi_wstrb;
assign m_axi_wlast=s_axi_wlast;
assign m_axi_wvalid=s_axi_wvalid;
assign s_axi_wready=m_axi_wready;
assign s_axi_bresp=m_axi_bresp;
assign s_axi_bvalid=m_axi_bvalid;
assign m_axi_bready=s_axi_bready;
wire drain_fault,drain_idle;reg resp_fault;
dfx_write_drain d(.clk(clk),.reset(reset),.awvalid(s_axi_awvalid),.awready(s_axi_awready),.wvalid(s_axi_wvalid),.wready(s_axi_wready),.wlast(s_axi_wlast),.bvalid(s_axi_bvalid),.bready(s_axi_bready),.idle(drain_idle),.fault(drain_fault));
always @(posedge clk) if(reset) resp_fault<=0; else if(s_axi_bvalid && s_axi_bready && s_axi_bresp!=0) resp_fault<=1;
// Register status in the AXI clock domain before the receiving synchronizers.
// This adds one source cycle to retirement proof; users must stop the producer
// and allow that cycle and the destination CDC latency before trusting idle.
always @(posedge clk) begin
 if(reset)begin idle<=0;fault<=0;end
 else begin idle<=drain_idle && !resp_fault;fault<=drain_fault|resp_fault;end
end
endmodule
