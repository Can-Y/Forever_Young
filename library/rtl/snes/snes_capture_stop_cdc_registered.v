`timescale 1ns/1ps
// Experimental paired-reset handshake. Source-register the bundled status
// before crossing so the first synchronizer stage does not see an OR network.
// The independently supplied health signal must still gate reconfiguration.
module snes_capture_stop_cdc_registered(
 input wire ctrl_clk,ctrl_reset,mem_clk,mem_reset,
 input wire ctrl_req,ctrl_source_stopped,ctrl_clock_healthy,
 output wire mem_req,mem_source_stopped,
 input wire mem_frozen,mem_fault,
 output wire ctrl_frozen,ctrl_fault
);
 (* ASYNC_REG="TRUE" *) reg [1:0] req_sync=0,stop_sync=0;
 (* ASYNC_REG="TRUE" *) reg [1:0] frozen_sync=0,fault_sync=0;
 reg frozen_source=0,fault_source=0;
 always @(posedge mem_clk) begin
  if(mem_reset)begin req_sync<=0;stop_sync<=0;frozen_source<=0;fault_source<=0;end
  else begin
   req_sync<={req_sync[0],ctrl_req};stop_sync<={stop_sync[0],ctrl_source_stopped};
   if(mem_fault)fault_source<=1;
   frozen_source<=mem_frozen && !mem_fault && !fault_source;
  end
 end
 always @(posedge ctrl_clk) begin
  if(ctrl_reset)begin frozen_sync<=0;fault_sync<=0;end
  else begin frozen_sync<={frozen_sync[0],frozen_source};fault_sync<={fault_sync[0],fault_source};end
 end
 assign mem_req=req_sync[1];assign mem_source_stopped=stop_sync[1];
 assign ctrl_fault=fault_sync[1];
 assign ctrl_frozen=ctrl_req && ctrl_source_stopped && ctrl_clock_healthy &&
                    !ctrl_reset && !fault_sync[1] && frozen_sync[1];
endmodule
