`timescale 1ns/1ps
// Register the PS-domain inhibit result before crossing into the capture clock.
module sms_capture_arm_source(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET reset" *) input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire arm_allowed,output reg arm_registered=0
);
 always @(posedge clk) if(reset)arm_registered<=0;else arm_registered<=arm_allowed;
endmodule
