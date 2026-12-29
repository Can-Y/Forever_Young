`timescale 1ns/1ps
// Inputs a and b are sticky startup reset levels generated in this clock
// domain. Only coordinated reset can reassert them after startup.
module sms_boot_reset_source(input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire a,b,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output reg y=1'b1);
 always @(posedge clk or posedge reset)
  if(reset)y<=1'b1; else y<=a|b;
endmodule
