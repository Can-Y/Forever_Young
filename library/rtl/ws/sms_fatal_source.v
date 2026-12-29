`timescale 1ns/1ps
// Candidate source register for the PS-to-core fatal level. Other consumers
// retain the original combinational fault path. This adds one PS cycle to
// core fatal assertion and must be checked against the isolation contract.
module sms_fatal_source(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET reset" *) input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire fault,output reg fault_out
);
 always @(posedge clk) begin
  if (reset) fault_out <= 1'b0;
  else fault_out <= fault;
 end
endmodule
