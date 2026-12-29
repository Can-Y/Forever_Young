`timescale 1ns/1ps
// All inputs synchronous to clk. safe must be a sustained static-domain
// grant, not a pulse; dropping it while held is a fault, keeps reset asserted.
// This does not guard asynchronous core_reset or FIFO/interface resets.
module snes_game_reset_guard_candidate(input wire clk,reset,hold,safe,output reg active,output reg fault);
 always @(posedge clk)begin
  if(reset)begin active<=0;fault<=0;end
  else if(active)begin
   if(!safe)fault<=1;
   else if(!hold && !fault)active<=0;
  end else if(hold && safe && !fault)active<=1;
 end
endmodule
