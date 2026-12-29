`timescale 1ns/1ps
// PS-owned attestation is combined with independently monitored write idle.
// The PS must not assert attestations before VDMA actually halts/resets.
module gb_capture_status_ps(input wire clk,reset,input wire arm_seen,abort_pending,
 input wire reset_done,stopped,discarded,capture_fault,monitor_idle_async,
 output wire ready,retired);
 (* ASYNC_REG="TRUE" *) reg [1:0] idle=0;
 always @(posedge clk)if(reset)idle<=0;else idle<={idle[0],monitor_idle_async};
 assign ready=arm_seen&&!capture_fault;
 assign retired=abort_pending&&reset_done&&stopped&&discarded&&idle[1]&&!capture_fault;
endmodule
