`timescale 1ns/1ps
// Tap the VDMA slave pins in its AXI-Lite clock domain. The trusted PS
// serializes accesses. No outstanding read/write overlap is supported.
// Only proves stopped control state; the downstream B/R fences remain required.
module ps_vdma_observer #(
 parameter [8:0] CONTROL=9'h030
)(
 input wire clk,reset,request,healthy,claim,
 input wire [8:0] awaddr,araddr,
 input wire [31:0] wdata,rdata,
 input wire [1:0] bresp,rresp,
 input wire awvalid,awready,wvalid,wready,bvalid,bready,
 input wire arvalid,arready,rvalid,rready,
 output wire stopped,output reg fault
);
 reg have_aw,have_w,have_ar,stop_addr,stop_data;
 reg [8:0] read_addr;
 reg stop_written,halt_seen,rs_clear,held;
 wire aw=awvalid&&awready,w=wvalid&&wready,b=bvalid&&bready;
 wire ar=arvalid&&arready,r=rvalid&&rready;
 wire writing=awvalid||wvalid||bvalid||have_aw||have_w;
 wire proof=request&&healthy&&!fault&&!reset&&stop_written&&halt_seen&&rs_clear;
 assign stopped=proof&&claim&&!writing;
 always @(posedge clk) begin
  if(reset||!request) begin
   have_aw<=0;have_w<=0;have_ar<=0;stop_written<=0;halt_seen<=0;rs_clear<=0;held<=0;
   if(reset)fault<=0;
   else if(held)fault<=1;
  end else begin
   if(!healthy || (held&&(!claim||writing||!proof)))fault<=1;
   if(stopped)held<=1;
   if((aw&&have_aw)||(w&&have_w)||(ar&&have_ar)||
      (writing&&(have_ar||arvalid||rvalid)))fault<=1;
   if(aw)begin have_aw<=1;stop_addr<=awaddr==CONTROL;end
   if(w)begin have_w<=1;stop_data<=!(wdata&32'h5);end
   if(aw||w)begin stop_written<=0;halt_seen<=0;rs_clear<=0;end
   if(b)begin
    if(!have_aw||!have_w||bresp!=0)fault<=1;
    stop_written<=have_aw&&have_w&&stop_addr&&stop_data&&bresp==0;
    have_aw<=0;have_w<=0;
   end
   if(ar)begin have_ar<=1;read_addr<=araddr;end
   if(r)begin
    have_ar<=0;
    if(!have_ar||rresp!=0)fault<=1;
    else if(read_addr==CONTROL+9'd4)begin
     if(rdata&32'hff0)fault<=1;
     halt_seen<=stop_written&&rdata[0];
     if(!rdata[0])rs_clear<=0;
    end else if(read_addr==CONTROL)begin
     rs_clear<=stop_written&&!(rdata&32'h5);
     if(rdata&32'h5)halt_seen<=0;
    end
   end
  end
 end
endmodule
