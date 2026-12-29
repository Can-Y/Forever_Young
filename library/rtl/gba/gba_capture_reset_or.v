`timescale 1ns/1ps
// Candidate only: both source and receiver resets must still be sequenced after
// stream and DDR writes are drained. This is not a safe runtime reset guard.
module gba_capture_reset_or(
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire s_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire m_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire reset_async
);
 assign reset_async=s_reset | m_reset;
endmodule
