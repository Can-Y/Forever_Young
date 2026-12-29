`timescale 1ns/1ps
// Control-domain source register and conservative arm round-trip accounting.
// A request issued before stop remains pending until arm_seen has asserted
// and subsequently cleared with no active/pending capture. If a short pulse
// is never acknowledged, idle remains low and the caller must time out.
module gba_arm_stop_policy(input wire clk,reset,arm_req,stop_inhibit,freeze_req,fence_frozen,
 input wire frame_release,abort_release,fault,arm_seen,capture_active,frame_pending,abort_pending,
 output reg arm_allowed=0,output wire idle);
 reg pending=0,seen_high=0;
 wire permitted=arm_req && !stop_inhibit && !freeze_req && !fence_frozen && !frame_release && !abort_release && !fault;
 assign idle=!reset && !arm_allowed && !pending && !arm_seen && !capture_active && !frame_pending && !abort_pending;
 always @(posedge clk)begin
  if(reset)begin arm_allowed<=0;pending<=0;seen_high<=0;end
  else begin
   arm_allowed<=permitted && (pending || !arm_seen);
   if(permitted && !pending && !arm_seen)begin pending<=1;seen_high<=0;end
   if(pending && arm_seen)seen_high<=1;
   if(pending && seen_high && !arm_seen && !capture_active && !frame_pending && !abort_pending && !arm_allowed)begin pending<=0;seen_high<=0;end
  end
 end
endmodule
