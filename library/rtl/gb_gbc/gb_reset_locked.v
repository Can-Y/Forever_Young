`timescale 1ns/1ps
// Capture reset already asserts asynchronously and releases in the capture
// clock domain. Register the active-high lock there, preserving immediate loss
// and requiring one live capture clock edge before announcing recovery.
module gb_reset_locked(input wire clk,reset_active,output reg locked=1'b0);
 always @(posedge clk or posedge reset_active)
  if(reset_active)locked<=1'b0;else locked<=1'b1;
endmodule
