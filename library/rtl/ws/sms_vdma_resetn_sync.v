`timescale 1ns/1ps
module sms_vdma_resetn_sync(
 input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_LOW" *) input wire resetn_async,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_LOW" *) output wire resetn_sync
);
 (* ASYNC_REG="TRUE" *) reg [2:0] pipe=0;
 always @(posedge clk) pipe<={pipe[1:0],resetn_async};
 assign resetn_sync=pipe[2];
endmodule
