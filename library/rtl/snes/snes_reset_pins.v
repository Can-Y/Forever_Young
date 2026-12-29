`timescale 1ns/1ps
// SNES-specific adapter for proc_sys_reset with both inputs active low.
// Only attach to snes_fast_reset. Other reset domains are unchanged.
module snes_reset_pins(input boot_reset, output aux_reset_n, ext_reset_n);
 assign aux_reset_n = 1'b1;
 assign ext_reset_n = ~boot_reset;
endmodule

