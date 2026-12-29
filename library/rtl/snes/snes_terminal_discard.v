`timescale 1ns/1ps
// One shot per bitstream. A terminal discard never authorizes channel reuse.
module snes_terminal_discard(
 input wire clk,reset,request,halted,frozen,idle,healthy,discarded,
 input wire release_req,abort_pending,arm_req,
 output reg release_ack,output reg locked,output reg fault
);
 wire valid=request && halted && frozen && idle && healthy && !arm_req;
 always @(posedge clk) begin
  if(reset)begin release_ack<=0;locked<=0;fault<=0;end
  else begin
   if(locked && !valid)fault<=1;
   if(!abort_pending || !valid || fault)release_ack<=0;
   else if(release_req && discarded && !locked)begin
    locked<=1;release_ack<=1;
   end
   if(release_req && !locked && !(valid && discarded && abort_pending))fault<=1;
  end
 end
endmodule
