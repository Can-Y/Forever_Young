`timescale 1ns/1ps
// Common assertion, independent clock-domain synchronized deassertion.
// Runtime assertion is legal only after VDMA and DDR writes have drained.
module snes_capture_reset_pair(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET ctrl_reset" *) input wire ctrl_clk,
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET cap_reset" *) input wire cap_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire async_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire ctrl_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire cap_reset
);
 (* ASYNC_REG="TRUE" *) reg [1:0] c=2'b11,d=2'b11;
 always @(posedge ctrl_clk or posedge async_reset) if(async_reset)c<=2'b11;else c<={c[0],1'b0};
 always @(posedge cap_clk or posedge async_reset) if(async_reset)d<=2'b11;else d<={d[0],1'b0};
 assign ctrl_reset=c[1];assign cap_reset=d[1];
endmodule
