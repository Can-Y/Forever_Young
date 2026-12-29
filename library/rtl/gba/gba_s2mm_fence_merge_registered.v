`timescale 1ns/1ps
// Registered control-clock source for the write-fence CDC. Reset defaults to
// frozen. The pending-arm round trip must be separately checked before stop.
module gba_s2mm_fence_merge_registered(input wire clk,reset,capture_freeze,stop_freeze,cart_fault,s2mm_fault,observer_fault,
 output reg freeze=1,output wire fault);
 always @(posedge clk)if(reset)freeze<=1;else freeze<=capture_freeze || stop_freeze;
 assign fault=cart_fault || s2mm_fault || observer_fault;
endmodule
