`timescale 1ns/1ps
// Passive observation of actual AXI-Lite S2MM_VDMASR (PG020 offset 0x34).
// No AXI activity is blocked. A fresh successful read after stop is required.
// Concurrent/multiple outstanding reads or writes outside the one-at-a-time
// assumption latch fault. This observes HALTED, not AXI memory retirement.
module gba_vdma_halted_observer(
 input wire clk,reset,stop,
 input wire arvalid,arready,input wire [8:0] araddr,
 input wire rvalid,rready,input wire [31:0] rdata,input wire [1:0] rresp,
 input wire awvalid,awready,wvalid,wready,bvalid,bready,
 output wire halted,output reg fault
);
 reg aw_seen=0,w_seen=0,read_pending=0,target=0,read_dirty=0,latched=0;
 wire aw=awvalid&&awready,w=wvalid&&wready,b=bvalid&&bready;
 wire ar=arvalid&&arready,r=rvalid&&rready;
 wire write_activity=awvalid || wvalid || bvalid || aw_seen || w_seen;
 assign halted=!reset && stop && latched && !fault && !write_activity;
 always @(posedge clk) begin
  if(reset)begin aw_seen<=0;w_seen<=0;read_pending<=0;target<=0;read_dirty<=0;latched<=0;fault<=0;end
  else begin
   if(!stop || write_activity)latched<=0;
   if(aw)begin if(aw_seen)fault<=1;aw_seen<=1;end
   if(w)begin if(w_seen)fault<=1;w_seen<=1;end
   if(b)begin
    if(!(aw_seen||aw) || !(w_seen||w))fault<=1;
    aw_seen<=0;w_seen<=0;
   end
   if(ar)begin
    if(read_pending)fault<=1;
    read_pending<=1;target<=araddr==9'h034;read_dirty<=write_activity || !stop;
   end
   if(read_pending && (write_activity || !stop))read_dirty<=1;
   if(r)begin
    if(!read_pending)fault<=1;
    if(read_pending && target && !read_dirty && stop && !write_activity && rresp==0)begin
     if((rdata & 32'h0000cff0)!=0)begin fault<=1;latched<=0;end
     else latched<=rdata[0];
    end
    read_pending<=0;target<=0;
   end
  end
 end
endmodule
