`timescale 1ns/1ps
// Control-domain level request. Once requested, maintain isolation through
// transaction completion, even if software releases its request early.
// Any fault keeps isolation asserted until coordinated system reset.
module gba_fence_request(
 input wire clk,reset,frame_release_req,abort_release_req,
 input wire frame_pending,abort_pending,fence_frozen,fault,
 output reg freeze_req=0
);
 always @(posedge clk) begin
  if(reset)freeze_req<=0;
  else if(frame_release_req || abort_release_req || fault)freeze_req<=1;
  else if(freeze_req && fence_frozen && !frame_pending && !abort_pending)freeze_req<=0;
 end
endmodule
