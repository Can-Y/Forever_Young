`timescale 1ns/1ps
// Experimental GBA-specific control + payload bridge. Matches current GBA
// wrapper's 32-bit address, 64-bit data and no ID/user ports. Only aligned,
// single-beat INCR 64-bit accesses are admitted. Unsupported requests latch
// fault; no DECERR is fabricated and recovery must not reset in-flight traffic.
module gba_cart_axi_fence_payload_locked(
 input wire mem_clk,ctrl_clk,reset_async,freeze_req,output wire frozen,fault,
 input wire [31:0] s_araddr,input wire [7:0] s_arlen,input wire [2:0] s_arsize,input wire [1:0] s_arburst,input wire s_arvalid,output wire s_arready,
 output wire [63:0] s_rdata,output wire [1:0] s_rresp,output wire s_rlast,s_rvalid,input wire s_rready,
 input wire [31:0] s_awaddr,input wire [7:0] s_awlen,input wire [2:0] s_awsize,input wire [1:0] s_awburst,input wire s_awvalid,output wire s_awready,
 input wire [63:0] s_wdata,input wire [7:0] s_wstrb,input wire s_wlast,s_wvalid,output wire s_wready,
 output wire [1:0] s_bresp,output wire s_bvalid,input wire s_bready,
 output wire [31:0] m_araddr,output wire [7:0] m_arlen,output wire [2:0] m_arsize,output wire [1:0] m_arburst,output wire m_arvalid,input wire m_arready,
 input wire [63:0] m_rdata,input wire [1:0] m_rresp,input wire m_rlast,m_rvalid,output wire m_rready,
 output wire [31:0] m_awaddr,output wire [7:0] m_awlen,output wire [2:0] m_awsize,output wire [1:0] m_awburst,output wire m_awvalid,input wire m_awready,
 output wire [63:0] m_wdata,output wire [7:0] m_wstrb,output wire m_wlast,m_wvalid,input wire m_wready,
 input wire [1:0] m_bresp,input wire m_bvalid,output wire m_bready
);
 wire ar_ok=s_arlen==0 && s_arsize==3 && s_arburst==1 && s_araddr[2:0]==0;
 wire aw_ok=s_awlen==0 && s_awsize==3 && s_awburst==1 && s_awaddr[2:0]==0;
 wire arready_i,awready_i,internal_frozen,internal_fault;
 (* ASYNC_REG="TRUE" *) reg [1:0] mrst=2'b11,crst=2'b11,pfault_sync=0;
 reg protocol_fault=0;
 always @(posedge mem_clk or posedge reset_async)if(reset_async)mrst<=2'b11;else mrst<={mrst[0],1'b0};
 always @(posedge ctrl_clk or posedge reset_async)if(reset_async)crst<=2'b11;else crst<={crst[0],1'b0};
 always @(posedge ctrl_clk or posedge crst[1])if(crst[1])pfault_sync<=0;else pfault_sync<={pfault_sync[0],protocol_fault};
 always @(posedge mem_clk or posedge mrst[1])if(mrst[1])protocol_fault<=0;
  else if((s_arvalid && !ar_ok) || (s_awvalid && !aw_ok) || (s_wvalid && s_wready && !s_wlast))protocol_fault<=1;
 assign s_arready=ar_ok && arready_i;assign s_awready=aw_ok && awready_i;
 assign m_araddr=s_araddr;assign m_arlen=s_arlen;assign m_arsize=s_arsize;assign m_arburst=s_arburst;
 assign m_awaddr=s_awaddr;assign m_awlen=s_awlen;assign m_awsize=s_awsize;assign m_awburst=s_awburst;
 assign m_wdata=s_wdata;assign m_wstrb=s_wstrb;assign m_wlast=s_wlast;
 assign s_rdata=m_rdata;assign s_rresp=m_rresp;assign s_rlast=m_rlast;assign s_bresp=m_bresp;
 gba_cart_axi_fence_locked ctrl(.mem_clk(mem_clk),.ctrl_clk(ctrl_clk),.reset_async(reset_async),.freeze_req(freeze_req|pfault_sync[1]),
  .s_arvalid(s_arvalid && ar_ok),.s_arlen(s_arlen),.s_arready(arready_i),.m_arvalid(m_arvalid),.m_arready(m_arready),
  .m_rvalid(m_rvalid),.m_rlast(m_rlast),.m_rresp(m_rresp),.m_rready(m_rready),.s_rvalid(s_rvalid),.s_rready(s_rready),
  .s_awvalid(s_awvalid && aw_ok),.s_awready(awready_i),.m_awvalid(m_awvalid),.m_awready(m_awready),
  .s_wvalid(s_wvalid),.s_wready(s_wready),.s_wlast(s_wlast),.m_wvalid(m_wvalid),.m_wready(m_wready),
  .m_bvalid(m_bvalid),.m_bresp(m_bresp),.m_bready(m_bready),.s_bvalid(s_bvalid),.s_bready(s_bready),.frozen(internal_frozen),.fault(internal_fault));
 assign fault=internal_fault || pfault_sync[1];assign frozen=internal_frozen && !fault;
endmodule
