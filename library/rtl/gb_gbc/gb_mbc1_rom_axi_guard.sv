`timescale 1ns/1ps
// Candidate read-only MBC1 aperture. Caller must hold the core and drain all
// AXI/HP traffic before reconfiguration or reset; this unit cannot prove HP
// retirement. Buffered ARVALID remains asserted even if kill/hold is asserted;
// reset still requires external proof of all buffered and HP activity drained.
// config_ready is local, and config_valid uses a normal held handshake.
module gb_mbc1_rom_axi_guard(
 input wire clk,reset,hold_core,kill,input wire config_valid,input wire [24:0] config_size,
 output wire config_ready,output reg configured,fault,output wire drained,
 input wire [31:0] s_araddr,input wire [7:0] s_arlen,input wire [2:0] s_arsize,input wire [1:0] s_arburst,input wire s_arvalid,output wire s_arready,
 output wire [63:0] s_rdata,output wire [1:0] s_rresp,output wire s_rlast,s_rvalid,input wire s_rready,
 input wire s_awvalid,s_wvalid,output wire s_awready,s_wready,output wire [1:0] s_bresp,output wire s_bvalid,input wire s_bready,
 output wire [31:0] m_araddr,output wire [7:0] m_arlen,output wire [2:0] m_arsize,output wire [1:0] m_arburst,output wire m_arvalid,input wire m_arready,
 input wire [63:0] m_rdata,input wire [1:0] m_rresp,input wire m_rlast,m_rvalid,output wire m_rready
);
 reg pending,queued;reg [24:0] size_latched;reg [31:0] araddr_latched;
 wire size_valid=config_size>=25'd32768 && config_size<=25'd2097152 && (config_size & (config_size-1'b1))==0;
 wire allowed=configured && s_araddr>=32'h08000000 && s_araddr<=32'h08000000+size_latched-8 &&
  s_araddr[2:0]==0 && s_arlen==0 && s_arsize==3 && s_arburst==1;
 wire launch_ok=!fault && !kill && !hold_core && !s_awvalid && !s_wvalid && !pending && !queued && allowed;
 assign drained=!pending && !queued && !m_rvalid && !s_arvalid && !s_awvalid && !s_wvalid;
 assign config_ready=hold_core && drained && !fault && !kill;
 assign m_araddr=araddr_latched;assign m_arlen=0;assign m_arsize=3;assign m_arburst=1;
 assign m_arvalid=queued;assign s_arready=launch_ok;
 assign s_rdata=m_rdata;assign s_rresp=m_rresp;assign s_rlast=m_rlast;assign s_rvalid=m_rvalid && pending;assign m_rready=s_rready && pending;
 assign s_awready=0;assign s_wready=0;assign s_bresp=2'b10;assign s_bvalid=0;
 always @(posedge clk)begin
  if(reset)begin pending<=0;queued<=0;araddr_latched<=0;fault<=0;configured<=0;size_latched<=0;end
  else begin
   if(config_valid && config_ready)begin
    if(size_valid)begin size_latched<=config_size;configured<=1;end
    else begin configured<=0;fault<=1;end
   end
   if(kill || s_awvalid || s_wvalid || (s_arvalid && !hold_core && !allowed) || (m_rvalid && !pending))fault<=1;
   if(s_arvalid && s_arready)begin queued<=1;araddr_latched<=s_araddr;end
   if(m_arvalid && m_arready)begin queued<=0;pending<=1;end
   if(m_rvalid && m_rready)begin if(m_rlast)pending<=0;if(m_rresp!=0 || !m_rlast)fault<=1;end
  end
 end
endmodule
