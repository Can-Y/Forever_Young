`timescale 1ns/1ps
// Informational status only: loss is delayed by synchronization and cannot
// substitute for an asynchronous output-reset or AXI quiescence proof.
module gba_hdmi_lock_status #(parameter integer STABLE_CYCLES=16)(
 input wire clk,reset,lock_async,output reg lock_stable,output wire lock_fault);
 assign lock_fault=!lock_stable;
 (* ASYNC_REG="TRUE" *) reg [1:0] lock_sync;
 reg [31:0] count;
 always @(posedge clk or posedge reset) begin
  if(reset)begin lock_sync<=0;count<=0;lock_stable<=0;end
  else begin
   lock_sync<={lock_sync[0],lock_async};
   if(!lock_sync[1])begin count<=0;lock_stable<=0;end
   else if(count < STABLE_CYCLES)begin count<=count+1'b1;lock_stable<=0;end
   else lock_stable<=1;
  end
 end
endmodule
