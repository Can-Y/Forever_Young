// Same-clock controlled pause. The requester must keep pause_request asserted
// until held and all separately monitored static transactions have drained.
// A pending cartridge cycle must finish before the emulated clock is stopped.
module sms_safe_pause(
 input wire clk, reset, pause_request, cartridge_busy, cartridge_request,
 input wire video_stalled, output wire hold, output reg held
);
 wire safe_edge = pause_request && !cartridge_busy && !cartridge_request && !video_stalled;
 // Gate the core before the edge that latches held, so that a new emulated
 // cycle cannot begin on the very edge on which the pause is acknowledged.
 assign hold = held || safe_edge;
 always @(posedge clk) begin
   if (reset) held <= 1'b0;
   else if (!pause_request) held <= 1'b0;
   else if (safe_edge) held <= 1'b1;
 end
endmodule
