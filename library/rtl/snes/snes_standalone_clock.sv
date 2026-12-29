`timescale 1ns/1ps
// Standalone clock candidate, not a complete reset/AXI isolation design.
// slow_raw and fast_clk must come from the same MMCM with a constrained 2:1
// relationship. enable_request launches in fast_clk domain. The negative-edge
// register gives BUFGCE CE half a fast cycle to settle; validate setup/hold at
// the integrated site. An independent reset/lock supervisor must contain AXI
// if this clock stops unexpectedly and must not reset with transactions live.
module snes_standalone_clock(
 input wire fast_clk,slow_raw,reset,clock_locked,enable_request,
 output wire core_clk,output reg stopped,output reg clock_fault,output wire fast_reset_shared
);
 reg gate_enable=1'b1;reg heartbeat=0;reg [4:0] no_edge=0;
 (* ASYNC_REG="TRUE" *) reg [1:0] hb_sync=0,lock_sync=0;
 (* ASYNC_REG="TRUE" *) reg [1:0] core_ready_sync=0;
 wire fast_reset,core_reset;
 assign fast_reset_shared=fast_reset;
 xpm_cdc_async_rst #(.DEST_SYNC_FF(2),.RST_ACTIVE_HIGH(1)) fast_reset_sync(.src_arst(reset),.dest_clk(fast_clk),.dest_arst(fast_reset));
 xpm_cdc_async_rst #(.DEST_SYNC_FF(2),.RST_ACTIVE_HIGH(1)) core_reset_sync(.src_arst(reset),.dest_clk(core_clk),.dest_arst(core_reset));
 always @(posedge fast_clk or posedge fast_reset)
  if(fast_reset)core_ready_sync<=0;else core_ready_sync<={core_ready_sync[0],!core_reset};
 reg hb_prev=0;
 // Reset keeps clocks running to initialize synchronous source-domain RAMs.
 always @(negedge fast_clk or posedge fast_reset)
  if(fast_reset)gate_enable<=1'b1;
  else if(!core_ready_sync[1])gate_enable<=1'b1;
  else gate_enable<=enable_request;
 BUFGCE #(.CE_TYPE("SYNC"),.SIM_DEVICE("7SERIES")) core_buffer(.I(slow_raw),.CE(gate_enable),.O(core_clk));
 always @(posedge core_clk or posedge core_reset)if(core_reset)heartbeat<=0;else heartbeat<=~heartbeat;
 always @(posedge fast_clk or posedge fast_reset)begin
  if(fast_reset)begin hb_sync<=0;lock_sync<=0;hb_prev<=0;no_edge<=0;stopped<=0;clock_fault<=0;end
  else begin
   hb_sync<={hb_sync[0],heartbeat};lock_sync<={lock_sync[0],clock_locked};hb_prev<=hb_sync[1];
   if(!lock_sync[1])begin stopped<=0;no_edge<=0;end
   else if(gate_enable || enable_request || hb_sync[1]!=hb_prev)begin stopped<=0;no_edge<=0;end
   else if(no_edge<5'd15)no_edge<=no_edge+1'b1;
   else stopped<=1;
   // A latched fault prevents software treating clock loss as a safe pause.
   if(!clock_locked && lock_sync[1])clock_fault<=1;
  end
 end
endmodule
