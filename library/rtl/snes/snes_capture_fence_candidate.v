`timescale 1ns/1ps
module snes_capture_fence_candidate(
(* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI:M_AXI, ASSOCIATED_RESET reset" *) input wire clk,
(* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
input wire runtime_reset, freeze_req, source_stopped,
output wire frozen,
output wire idle,
output wire fault,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, DATA_WIDTH 64, ADDR_WIDTH 32, READ_WRITE_MODE WRITE_ONLY, MAX_BURST_LENGTH 8" *) input wire [31:0] s_axi_awaddr,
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
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, DATA_WIDTH 64, ADDR_WIDTH 32, READ_WRITE_MODE WRITE_ONLY, MAX_BURST_LENGTH 8" *) output wire [31:0] m_axi_awaddr,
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
// Local single-clock candidate. source_stopped must be synchronized and proved
// by its producer. Frozen only fences this interface; it is not a global DDR,
// clock-health, or reset-safety proof. Cold reset requires external isolation.
reg bad, frozen_state;
wire stage_idle, stage_fault, stage_awready, stage_wready;
wire [12:0] end_offset={1'b0,s_axi_awaddr[11:0]} + (({5'b0,s_axi_awlen}+13'd1)<<3);
wire valid_aw=(s_axi_awsize==3'd3)&&(s_axi_awburst==2'b01)&&
              (s_axi_awlen<=8'd7)&&(s_axi_awaddr[2:0]==0)&&(end_offset<=13'd4096);
wire admit=!frozen_state && !bad && !reset && !runtime_reset;
assign s_axi_awready=admit && valid_aw && stage_awready;
assign s_axi_wready=admit && stage_wready;
assign fault=bad || stage_fault;
assign frozen=frozen_state && !fault && freeze_req && source_stopped &&
              !s_axi_awvalid && !s_axi_wvalid;
assign idle=stage_idle && !fault && !s_axi_awvalid && !s_axi_wvalid;
always @(posedge clk) begin
 if(reset)begin bad<=0; frozen_state<=0; end
 else begin
  if(runtime_reset || (admit && s_axi_awvalid && !valid_aw) ||
     (frozen_state && freeze_req && (!source_stopped || s_axi_awvalid || s_axi_wvalid))) bad<=1;
  if(!freeze_req) frozen_state<=0;
  else if(!frozen_state && source_stopped && idle && !bad && !runtime_reset) frozen_state<=1;
 end
end
snes_burst_stage_exp stage(.clk(clk),.cold_reset(reset),.runtime_reset(runtime_reset),
 .s_awvalid(s_axi_awvalid && admit && valid_aw),.s_awready(stage_awready),.s_awaddr(s_axi_awaddr),.s_awlen(s_axi_awlen),.s_awsize(s_axi_awsize),.s_awburst(s_axi_awburst),.s_awcache(s_axi_awcache),.s_awprot(s_axi_awprot),
 .s_wvalid(s_axi_wvalid && admit),.s_wready(stage_wready),.s_wdata(s_axi_wdata),.s_wstrb(s_axi_wstrb),.s_wlast(s_axi_wlast),.s_bvalid(s_axi_bvalid),.s_bresp(s_axi_bresp),.s_bready(s_axi_bready),
 .m_awvalid(m_axi_awvalid),.m_awready(m_axi_awready),.m_awaddr(m_axi_awaddr),.m_awlen(m_axi_awlen),.m_awsize(m_axi_awsize),.m_awburst(m_axi_awburst),.m_awcache(m_axi_awcache),.m_awprot(m_axi_awprot),
 .m_wvalid(m_axi_wvalid),.m_wready(m_axi_wready),.m_wdata(m_axi_wdata),.m_wstrb(m_axi_wstrb),.m_wlast(m_axi_wlast),.m_bvalid(m_axi_bvalid),.m_bready(m_axi_bready),.m_bresp(m_axi_bresp),.idle(stage_idle),.fault(stage_fault));
endmodule
