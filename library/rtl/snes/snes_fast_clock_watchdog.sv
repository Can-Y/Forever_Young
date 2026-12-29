`timescale 1ns/1ps
// Candidate observer: detects missing source heartbeat with bounded latency.
// A healthy result is not instantaneous or atomic clock-isolation evidence.
// Both the timeout bound and CDC timing must be validated on the real design.
module snes_fast_clock_watchdog #(
 parameter integer DIV_BITS=4,
 parameter integer TIMEOUT_CYCLES=256,
 parameter integer SHARED_SRC_RESET=0
)(
 input wire reset_async,source_clk,monitor_clk,pll_locked,source_reset_shared,
 output wire healthy,output reg fault
);
 (* ASYNC_REG="TRUE" *) reg [1:0] mon_rst=2'b11,lock_sync=0,hb_sync=0;
 wire source_reset;
 reg [DIV_BITS-1:0] divider=0;reg heartbeat=0;
 generate if(SHARED_SRC_RESET != 0) begin : shared_src_reset
  assign source_reset=source_reset_shared;
 end else begin : local_src_reset
  (* ASYNC_REG="TRUE" *) reg [1:0] src_rst=2'b11;
  always @(posedge source_clk or posedge reset_async)
   if(reset_async)src_rst<=2'b11;else src_rst<={src_rst[0],1'b0};
  assign source_reset=src_rst[1];
 end endgenerate
 always @(posedge monitor_clk or posedge reset_async)
  if(reset_async)mon_rst<=2'b11;else mon_rst<={mon_rst[0],1'b0};
 always @(posedge source_clk)begin
  if(source_reset)begin divider<=0;heartbeat<=0;end
  else begin divider<=divider+1'b1;if(&divider)heartbeat<=~heartbeat;end
 end
 reg hb_seen=0,started=0;integer elapsed=0;reg [1:0] edges=0;
 always @(posedge monitor_clk)begin
  if(mon_rst[1])begin lock_sync<=0;hb_sync<=0;hb_seen<=0;started<=0;elapsed<=0;edges<=0;fault<=0;end
  else begin
   lock_sync<={lock_sync[0],pll_locked};hb_sync<={hb_sync[0],heartbeat};
   if(!lock_sync[1])begin elapsed<=0;edges<=0;hb_seen<=hb_sync[1];if(started)fault<=1;end
   else if(hb_sync[1]!=hb_seen)begin
    hb_seen<=hb_sync[1];elapsed<=0;if(edges<2)edges<=edges+1'b1;
    if(edges>=1)started<=1;
   end else if(elapsed<TIMEOUT_CYCLES)elapsed<=elapsed+1;
   else fault<=1;
  end
 end
 assign healthy=!mon_rst[1] && lock_sync[1] && started && !fault;
endmodule
