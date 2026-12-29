`timescale 1ns/1ps
// Local destination-domain acknowledgement. The ordered marker covers the
// forward CDC queues only; local_idle must also include accepted R/B traffic.
// The clock-health input is supplied by an independent supervisor. A stopped
// destination clock cannot itself withdraw a stale output; external reset and
// PCAP logic must remain interlocked by an independently clocked supervisor.
module sn24_hp1_status(
 output reg [2:0] first_cause,
 (* X_INTERFACE_PARAMETER="FREQ_HZ 100000000" *) input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire request,local_idle,source_ack_async,source_retired_async,source_fault_async,source_retire_fault_async,
 (* X_INTERFACE_IGNORE="true" *) input wire clock_healthy,
 output wire drained,output reg fault
);
 (* ASYNC_REG="TRUE" *) reg [1:0] ack_sync, retire_sync, fault_sync, retire_fault_sync;
 reg rearmed;
 // Only observe flags after the two existing synchronizer stages.
 always @(posedge clk or posedge reset)
  if(reset) first_cause<=0;
  else if(!fault) first_cause<={request && !clock_healthy,retire_fault_sync[1],fault_sync[1]};
 always @(posedge clk or posedge reset) begin
  if(reset) begin ack_sync<=0;retire_sync<=0;fault_sync<=0;retire_fault_sync<=0;fault<=0;rearmed<=0;end
  else begin
   ack_sync<={ack_sync[0],source_ack_async};
   retire_sync<={retire_sync[0],source_retired_async};
   fault_sync<={fault_sync[0],source_fault_async};
   retire_fault_sync<={retire_fault_sync[0],source_retire_fault_async};
   // Do not reuse synchronized acknowledgements from a previous stop.
   if(!request)rearmed<=!ack_sync[1] && !retire_sync[1];
   if(fault_sync[1] || retire_fault_sync[1] || (request && !clock_healthy))fault<=1;
  end
 end
 assign drained=request && rearmed && local_idle && ack_sync[1] && retire_sync[1] && clock_healthy && !fault && !fault_sync[1] && !retire_fault_sync[1] && !reset;
endmodule
