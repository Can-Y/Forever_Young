`timescale 1ns/1ps
// All inputs are in the PS clock domain. The evidence is only valid while
// both access fences remain asserted and all observed transactions retired.
module sms_capture_stop_proof(
 input wire halted,freeze_writes,isolate_reads,lite_idle,write_frozen,
 input wire observe_fault,lite_fault,write_fault,
 output wire safe
);
 assign safe=halted && freeze_writes && isolate_reads && lite_idle && write_frozen &&
             !observe_fault && !lite_fault && !write_fault;
endmodule
