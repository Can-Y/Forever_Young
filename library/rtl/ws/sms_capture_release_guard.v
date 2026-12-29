`timescale 1ns/1ps
// All inputs must already be synchronous to clk. Status must describe the
// actual VDMA and its monitored AXI writes, not merely an empty video FIFO.
// Requests are levels held until their corresponding pending drops.
module sms_capture_release_guard(
 input wire clk, reset,
 input wire frame_pending, abort_pending,
 input wire frame_release_req, abort_release_req,
 input wire vdma_frame_done, vdma_reset_done, vdma_stopped,
 input wire write_idle, write_fault, vdma_fault, discarded,
 output reg frame_ack, abort_done, output reg fault
);
 always @(posedge clk) begin
  if(reset) begin frame_ack<=0;abort_done<=0;fault<=0;end
  else begin
   if(write_fault || vdma_fault) fault<=1;
   if(!frame_pending || fault || write_fault || vdma_fault || abort_pending) frame_ack<=0;
   else if(!fault && !write_fault && !vdma_fault && !abort_pending &&
           frame_release_req && vdma_frame_done && write_idle) frame_ack<=1;
   if(!abort_pending || fault || write_fault || vdma_fault) abort_done<=0;
   else if(!fault && !write_fault && !vdma_fault && abort_release_req &&
           vdma_reset_done && vdma_stopped && write_idle && discarded) abort_done<=1;
  end
 end
endmodule
