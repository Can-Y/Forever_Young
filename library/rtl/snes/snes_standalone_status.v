`timescale 1ns/1ps
// Always-running PS clock domain. A synchronized lock-loss inhibits new
// commands; this does not drain or isolate DDR after an in-flight failure.
module snes_standalone_lock_monitor((* X_INTERFACE_PARAMETER="FREQ_HZ 100000000" *) input wire clk,
 input wire reset,locked,fault,output wire ready,hold);
 (* ASYNC_REG="TRUE" *) reg [1:0] locked_sync=0,fault_sync=0;
 always @(posedge clk or posedge reset)
  if(reset)begin locked_sync<=0;fault_sync<=0;end
  else begin locked_sync<={locked_sync[0],locked};fault_sync<={fault_sync[0],fault};end
 assign ready=locked_sync[1] && !fault_sync[1] && !reset;
 assign hold=!ready;
endmodule
