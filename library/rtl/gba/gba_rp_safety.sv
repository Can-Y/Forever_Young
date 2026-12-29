`timescale 1ns/1ps
// Inputs must already be synchronous to clk. Reset may only be asserted after
// the static shell has independently drained external AXI and video traffic.
module gba_rp_safety(
 input wire clk,reset,quiesce_req,hold_game_reset,command_on,command_pause,
 input wire pause_held,memory_idle,video_idle,fault,reset_safe,
 output wire core_on,pause,core_idle,output reg reset_active
);
 assign pause=command_pause || quiesce_req || hold_game_reset || reset_active;
 assign core_on=command_on && !reset_active;
 assign core_idle=!fault && memory_idle && video_idle && (!core_on || (pause && pause_held));
 always @(posedge clk) begin
  if(reset) reset_active<=0;
  else if(hold_game_reset && core_idle && reset_safe) reset_active<=1;
  else if(!hold_game_reset && !quiesce_req) reset_active<=0;
 end
endmodule
