`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_line_epoch_guard_Brtl
  (input  clk,
   input  vblank,
   input  drawer_idle,
   output clear_lines,
   output hold_new_line);
  wire pending;
  wire n164926;
  wire n164927;
  wire n164928;
  wire n164934;
  wire n164935;
  wire n164937;
  wire n164938;
  reg n164941;
  assign clear_lines = n164928; //(module output)
  assign hold_new_line = n164926; //(module output)
  assign pending = n164941;
  assign n164926 = pending | vblank;
  assign n164927 = pending | vblank;
  assign n164928 = drawer_idle & n164927;
  assign n164934 = drawer_idle ? 1'b0 : 1'b1;
  assign n164935 = drawer_idle & pending;
  assign n164937 = n164935 ? 1'b0 : pending;
  assign n164938 = vblank ? n164934 : n164937;
  always @(posedge clk)
    n164941 <= n164938;
  initial
    n164941 = 1'b0;
endmodule
