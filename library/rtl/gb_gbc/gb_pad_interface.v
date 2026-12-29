`timescale 1ns/1ps
// PS-clock domain: preserve the existing NES-level encoding; the core-side
// synchronizer and remapper convert it to Game Boy order. OK requests return.
module gb_pad_interface(input wire clk,reset,input wire [8:0] state,input wire return_ack,
 output wire [7:0] levels,output reg return_pending);
 reg ok_last;
 assign levels=state[7:0];
 always @(posedge clk)begin
  if(reset)begin ok_last<=0;return_pending<=0;end
  else begin
   ok_last<=state[8];
   if(state[8] && !ok_last)return_pending<=1;
   else if(return_ack)return_pending<=0;
  end
 end
endmodule
