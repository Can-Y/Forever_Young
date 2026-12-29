`timescale 1ns/1ps
module sms_axi_write_tap(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI:M_AXI, ASSOCIATED_RESET reset" *) input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire ctrl_clk,freeze_req,
 output wire idle,fault,frozen,fence_fault,
 output reg write_beat,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, READ_WRITE_MODE WRITE_ONLY, DATA_WIDTH 64, ADDR_WIDTH 32, MAX_BURST_LENGTH 8, NUM_WRITE_OUTSTANDING 2" *) input wire [31:0] s_awaddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, READ_WRITE_MODE WRITE_ONLY, DATA_WIDTH 64, ADDR_WIDTH 32, MAX_BURST_LENGTH 8, NUM_WRITE_OUTSTANDING 2" *) output wire [31:0] m_awaddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWLEN" *) input wire [7:0] s_awlen,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWLEN" *) output wire [7:0] m_awlen,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWSIZE" *) input wire [2:0] s_awsize,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWSIZE" *) output wire [2:0] m_awsize,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWBURST" *) input wire [1:0] s_awburst,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWBURST" *) output wire [1:0] m_awburst,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWCACHE" *) input wire [3:0] s_awcache,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWCACHE" *) output wire [3:0] m_awcache,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWPROT" *) input wire [2:0] s_awprot,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWPROT" *) output wire [2:0] m_awprot,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input wire s_awvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWVALID" *) output wire m_awvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output wire s_awready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWREADY" *) input wire m_awready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input wire [63:0] s_wdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI WDATA" *) output wire [63:0] m_wdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input wire [7:0] s_wstrb,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI WSTRB" *) output wire [7:0] m_wstrb,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WLAST" *) input wire s_wlast,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI WLAST" *) output wire m_wlast,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input wire s_wvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI WVALID" *) output wire m_wvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output wire s_wready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI WREADY" *) input wire m_wready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output wire [1:0] s_bresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI BRESP" *) input wire [1:0] m_bresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output wire s_bvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI BVALID" *) input wire m_bvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input wire s_bready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI BREADY" *) output wire m_bready
);
assign m_awaddr=s_awaddr;
assign m_awlen=s_awlen;
assign m_awsize=s_awsize;
assign m_awburst=s_awburst;
assign m_awcache=s_awcache;
assign m_awprot=s_awprot;
assign m_wdata=s_wdata;
assign m_wstrb=s_wstrb;
assign m_wlast=s_wlast;
assign s_bresp=m_bresp;
 gba_axi_write_fence fence(.mem_clk(clk),.ctrl_clk(ctrl_clk),.reset_async(reset),.freeze_req(freeze_req),
  .s_awvalid(s_awvalid),.s_awready(s_awready),.m_awvalid(m_awvalid),.m_awready(m_awready),
  .s_wvalid(s_wvalid),.s_wready(s_wready),.s_wlast(s_wlast),.m_wvalid(m_wvalid),.m_wready(m_wready),
  .m_bvalid(m_bvalid),.m_bresp(m_bresp),.m_bready(m_bready),.s_bvalid(s_bvalid),.s_bready(s_bready),.frozen(frozen),.fault(fence_fault));
 // This registered level is meaningful only after the owner has stopped
 // issuing writes; it adds one source clock to both assertion and release.
 wire monitor_idle;
 reg idle_registered;
 always @(posedge clk) if(reset) idle_registered<=0; else idle_registered<=monitor_idle;
 assign idle=idle_registered;
 always @(posedge clk)
   if(reset) write_beat<=0;
   else write_beat<=s_wvalid && s_wready && (&s_wstrb);
 sms_vdma_write_monitor monitor(.clk(clk),.reset(reset),.awvalid(s_awvalid),.awready(s_awready),.wvalid(s_wvalid),.wready(s_wready),.wlast(s_wlast),.bvalid(s_bvalid),.bready(s_bready),.bresp(s_bresp),.idle(monitor_idle),.fault(fault));
endmodule
