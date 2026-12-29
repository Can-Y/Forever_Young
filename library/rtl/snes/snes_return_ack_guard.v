`timescale 1ns/1ps
// All inputs are already synchronized to clk and must remain stable throughout
// the external global freeze. A rejected pulse latches fault until PS reset.
// Synchronizer delay means this is not an atomic cross-domain fault barrier.
module snes_return_ack_guard(
 input wire clk,reset,ack_in,request,core_idle,video_idle,control_idle,cart_drained,
 input wire cap_active,cap_abort,cap_frame,cap_seen,cap_fault,platform_fault,display_safe,
 output wire ack_out,output reg rejected
);
 wire safe=request && core_idle && video_idle && control_idle && cart_drained &&
  !cap_active && !cap_abort && !cap_frame && !cap_seen && !cap_fault && !platform_fault && display_safe && !rejected;
 assign ack_out=ack_in && safe;
 always @(posedge clk)if(reset)rejected<=0;else if(ack_in && !safe)rejected<=1;
endmodule
