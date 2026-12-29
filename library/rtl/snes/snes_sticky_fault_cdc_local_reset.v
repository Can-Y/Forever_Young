`timescale 1ns/1ps
// Candidate only: both domains asynchronously assert and synchronously
// release their reset. Source fault remains sticky until system reset.
// The source must remain quiescent through src_rst release or hold any fault
// until then; pulses during that interval are not captured by this module.
module snes_sticky_fault_cdc #(parameter integer SHARED_SRC_RESET=0)(input wire src_clk,dst_clk,reset_async,src_fault,
 (* X_INTERFACE_IGNORE="true" *) input wire source_reset_shared,output wire dst_fault);
 (* ASYNC_REG="TRUE" *) reg [1:0] dst_rst,fault_sync;
 wire source_reset;
 reg fault_latched;
 generate if(SHARED_SRC_RESET != 0) begin : shared_src_reset
  assign source_reset=source_reset_shared;
 end else begin : local_src_reset
  (* ASYNC_REG="TRUE" *) reg [1:0] src_rst;
  always @(posedge src_clk or posedge reset_async)
   if(reset_async)src_rst<=2'b11;else src_rst<={src_rst[0],1'b0};
  assign source_reset=src_rst[1];
 end endgenerate
 always @(posedge dst_clk or posedge reset_async)
  if(reset_async)dst_rst<=2'b11;else dst_rst<={dst_rst[0],1'b0};
 always @(posedge src_clk or posedge source_reset)
  if(source_reset)fault_latched<=0;else if(src_fault)fault_latched<=1;
 always @(posedge dst_clk or posedge dst_rst[1])
  if(dst_rst[1])fault_sync<=0;else fault_sync<={fault_sync[0],fault_latched};
 assign dst_fault=fault_sync[1];
endmodule
