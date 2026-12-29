`timescale 1ns/1ps
// Async fault assertion; sticky until a coordinated reset is sampled by clk.
// This only blocks new work; it does not prove an AXI transaction has retired.
module gb_fault_sync(input wire clk,reset,fault_async,output reg fault=0);
 (* ASYNC_REG="TRUE" *) reg [1:0] reset_sync=0;
 (* ASYNC_REG="TRUE" *) reg [1:0] fault_release=0;
 // Assert immediately even with clk stopped; release the asynchronous PRE
 // only after two clk edges. Coordinated reset clearing occurs afterwards.
 always @(posedge clk or posedge fault_async)begin
  if(fault_async)fault_release<=2'b11;
  else fault_release<={fault_release[0],1'b0};
 end
 always @(posedge clk or posedge fault_release[1])begin
  if(fault_release[1])reset_sync<=0;
  else reset_sync<={reset_sync[0],reset};
 end
 always @(posedge clk or posedge fault_release[1])begin
  if(fault_release[1])fault<=1;
  else if(reset_sync[1])fault<=0;
 end
endmodule
