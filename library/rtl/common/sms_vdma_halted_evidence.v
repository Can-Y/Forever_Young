`timescale 1ns/1ps
// Passive AXI-Lite observation experiment. This is *not* an access fence.
// Supports one outstanding write and one outstanding read. Ambiguous traffic
// latches fault rather than issuing proof. Never reset it with traffic in flight.
module sms_vdma_halted_evidence #(parameter STATUS=9'h034)(
 input wire clk,reset,awvalid,awready,wvalid,wready,bvalid,bready,
 input wire arvalid,arready,rvalid,rready,input wire [8:0] araddr,
 input wire [31:0] rdata,input wire [1:0] rresp,
 output wire halted,output reg fault=0
);
 reg aw_seen=0,w_seen=0,rd_pending=0,rd_status=0,rd_dirty=0,proof=0;
 wire aw=awvalid&&awready, w=wvalid&&wready, b=bvalid&&bready;
 wire ar=arvalid&&arready, r=rvalid&&rready;
 wire write_present=awvalid||wvalid||bvalid||aw_seen||w_seen;
 assign halted=proof&&!fault&&!reset&&!write_present;
 always @(posedge clk) begin
  if(reset)begin aw_seen<=0;w_seen<=0;rd_pending<=0;rd_status<=0;rd_dirty<=0;proof<=0;fault<=0;end
  else begin
   if(awvalid||wvalid)begin proof<=0;if(rd_pending)rd_dirty<=1;end
   if(aw)begin if(aw_seen)fault<=1;aw_seen<=1;end
   if(w)begin if(w_seen)fault<=1;w_seen<=1;end
   if(b)begin
    if(!(aw_seen||aw)||!(w_seen||w))fault<=1;
    aw_seen<=0;w_seen<=0;
   end
   if(ar)begin
    if(rd_pending)fault<=1;
    rd_pending<=1;rd_status<=araddr==STATUS;rd_dirty<=write_present;
    if(araddr==STATUS)proof<=0;
   end
   if(r)begin
    if(!rd_pending)fault<=1;
    else if(rd_status)proof<=!rd_dirty&&!write_present&&rresp==0&&rdata[0];
    rd_pending<=0;
   end
  end
 end
endmodule
