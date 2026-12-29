`timescale 1ns/1ps
// EOS low or reset isolates immediately; assertion of configured requires two
// destination-clock edges. EOS only means end of configuration startup.
module gba_eos_guard(input wire clk,reset,eos,output wire configured);
 (* ASYNC_REG="TRUE" *) reg [1:0] eos_sync=0;
 always @(posedge clk or posedge reset or negedge eos)
  if(reset || !eos)eos_sync<=0;else eos_sync<={eos_sync[0],1'b1};
 assign configured=eos && !reset && eos_sync[1];
endmodule
