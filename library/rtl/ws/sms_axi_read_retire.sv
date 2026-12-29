`timescale 1ns/1ps
// Passive monitor in the AXI master's clock domain. Requires ordered responses
// for a single AXI ID, up to 16 outstanding bursts; it never gates traffic.
// idle is useful only after the owner stopped generating new requests, and
// only while the monitoring clock/reset and status CDC are trustworthy.
module sms_axi_read_retire(
 input wire clk,reset,input wire [7:0] arlen,input wire arvalid,arready,
 input wire rvalid,rready,rlast,input wire [1:0] rresp,
 output wire idle,output reg fault
);
 reg [4:0] pending;reg [3:0] head,tail;reg [8:0] beats[0:15];
 wire push=arvalid&&arready,pop=rvalid&&rready&&rlast;
 assign idle=!fault && pending==0 && !arvalid && !rvalid;
 always @(posedge clk)begin
  if(reset)begin pending<=0;head<=0;tail<=0;fault<=0;end
  else if(!fault)begin
   if((rvalid&&rready&&(pending==0||rresp!=0||rlast!=(beats[head]==1))) || (push&&pending==16&&!pop))fault<=1;
   else begin
    if(push)begin beats[tail]<={1'b0,arlen}+1'b1;tail<=tail+1'b1;end
    if(rvalid&&rready&&!rlast)beats[head]<=beats[head]-1'b1;
    if(pop)head<=head+1'b1;
    case({push,pop}) 2'b10:pending<=pending+1'b1;2'b01:pending<=pending-1'b1;default:pending<=pending;endcase
   end
  end
 end
endmodule
