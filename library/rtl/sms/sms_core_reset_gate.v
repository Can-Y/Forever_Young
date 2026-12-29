`timescale 1ns/1ps
// The shared core reset asserts asynchronously. WRAM and ROM readiness are
// core-clock signals; register their conjunction before driving reset pins.
module sms_core_reset_gate(input wire clk,reset,wram_ready,rom_loaded,output reg reset_n=0);
 always @(posedge clk or posedge reset)
  if(reset)reset_n<=0;
  else reset_n<=wram_ready && rom_loaded;
endmodule
