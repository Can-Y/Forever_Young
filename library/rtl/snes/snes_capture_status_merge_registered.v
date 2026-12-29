`timescale 1ns/1ps
// Both observers are in clk. Register the combined state before it enters
// another clock domain. The fault is sticky until the paired platform reset.
// Idle is not a system-wide DDR isolation or stopped-clock proof.
module snes_capture_status_merge_registered(
 input wire clk,reset,fence_idle,monitor_idle,fence_fault,monitor_fault,
 output reg idle,fault
);
 always @(posedge clk) begin
  if(reset) begin idle<=0;fault<=0;end
  else begin
   if(fence_fault || monitor_fault)fault<=1;
   idle<=fence_idle && monitor_idle && !fence_fault && !monitor_fault && !fault;
  end
 end
endmodule
