`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_timer_Barch_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e
  (input  clk100,
   input  gb_on,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   output [3:0] irp_timer,
   output timer0_tick,
   output timer1_tick,
   output [31:0] debugout0,
   output [31:0] debugout1,
   output [31:0] debugout2,
   output [31:0] debugout3);
  wire [101:0] esc_n8485_o ;
  wire [31:0] n8486;
  wire [31:0] n8487;
  wire [27:0] n8488;
  wire n8489;
  wire n8490;
  wire n8491;
  wire [1:0] n8492;
  wire [3:0] n8493;
  wire n8494;
  wire [101:0] esc_n8496_o ;
  wire [31:0] n8497;
  wire [31:0] n8498;
  wire [27:0] n8499;
  wire n8500;
  wire n8501;
  wire n8502;
  wire [1:0] n8503;
  wire [3:0] n8504;
  wire n8505;
  wire [3:0] timerticks;
  wire n8513;
  wire n8514;
  wire esc_igba_timer_module0_tick ;
  wire esc_igba_timer_module0_irp_timer ;
  wire [31:0] esc_igba_timer_module0_debugout ;
  wire [101:0] n8515;
  wire [101:0] n8517;
  localparam n8519 = 1'b0;
  wire esc_igba_timer_module1_tick ;
  wire esc_igba_timer_module1_irp_timer ;
  wire [31:0] esc_igba_timer_module1_debugout ;
  wire [101:0] n8523;
  wire [101:0] n8525;
  wire n8527;
  wire esc_igba_timer_module2_tick ;
  wire esc_igba_timer_module2_irp_timer ;
  wire [31:0] esc_igba_timer_module2_debugout ;
  wire [101:0] n8531;
  wire [101:0] n8533;
  wire n8535;
  wire esc_igba_timer_module3_tick ;
  wire esc_igba_timer_module3_irp_timer ;
  wire [31:0] esc_igba_timer_module3_debugout ;
  wire [101:0] n8539;
  wire [101:0] n8541;
  wire n8543;
  wire [3:0] n8547;
  wire [101:0] n8548;
  wire [101:0] n8549;
  wire [101:0] n8550;
  wire [101:0] n8551;
  wire [101:0] n8552;
  wire [101:0] n8553;
  wire [3:0] n8554;
  assign irp_timer = n8554; //(module output)
  assign timer0_tick = n8513; //(module output)
  assign timer1_tick = n8514; //(module output)
  assign debugout0 = esc_igba_timer_module0_debugout ; //(module output)
  assign debugout1 = esc_igba_timer_module1_debugout ; //(module output)
  assign debugout2 = esc_igba_timer_module2_debugout ; //(module output)
  assign debugout3 = esc_igba_timer_module3_debugout ; //(module output)
  assign tx_savestate_bus = n8550; // (inout - port)
  assign esc_n8485_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n8553; // (inout - port)
  assign esc_n8496_o  = rx_gb_bus; // (inout - read)
  assign timerticks = n8547; // (signal)
  assign n8513 = timerticks[0]; // extract
  assign n8514 = timerticks[1]; // extract
  gba_timer_module_Barch_0_a173deadc89fdd711d161ceba0444879cb14263c igba_timer_module0 (
    .clk100(clk100),
    .gb_on(gb_on),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .countup_in(1'b0),
    .rx_savestate_bus(rx_savestate_bus), .tx_savestate_bus(n8515),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8517),
    .tick(esc_igba_timer_module0_tick ),
    .irp_timer(esc_igba_timer_module0_irp_timer ),
    .debugout(esc_igba_timer_module0_debugout ));
  gba_timer_module_Barch_1_130eaae4791456fefc8c27be76d3b1b97c3df27f igba_timer_module1 (
    .clk100(clk100),
    .gb_on(gb_on),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .countup_in(n8527),
    .rx_savestate_bus(rx_savestate_bus), .tx_savestate_bus(n8523),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8525),
    .tick(esc_igba_timer_module1_tick ),
    .irp_timer(esc_igba_timer_module1_irp_timer ),
    .debugout(esc_igba_timer_module1_debugout ));
  assign n8527 = timerticks[0]; // extract
  gba_timer_module_Barch_2_bc0be92c88213800b1a95cc51a2ee690a99fb8b3 igba_timer_module2 (
    .clk100(clk100),
    .gb_on(gb_on),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .countup_in(n8535),
    .rx_savestate_bus(rx_savestate_bus), .tx_savestate_bus(n8531),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8533),
    .tick(esc_igba_timer_module2_tick ),
    .irp_timer(esc_igba_timer_module2_irp_timer ),
    .debugout(esc_igba_timer_module2_debugout ));
  assign n8535 = timerticks[1]; // extract
  gba_timer_module_Barch_3_9b8fbb93391cf7b47c2608a39771a6bb61e9cdc5 igba_timer_module3 (
    .clk100(clk100),
    .gb_on(gb_on),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .countup_in(n8543),
    .rx_savestate_bus(rx_savestate_bus), .tx_savestate_bus(n8539),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8541),
    .tick(esc_igba_timer_module3_tick ),
    .irp_timer(esc_igba_timer_module3_irp_timer ),
    .debugout(esc_igba_timer_module3_debugout ));
  assign n8543 = timerticks[2]; // extract
  assign n8547 = {esc_igba_timer_module3_tick , esc_igba_timer_module2_tick , esc_igba_timer_module1_tick , esc_igba_timer_module0_tick };
  assign n8548 = n8515 | n8523;
  assign n8549 = n8548 | n8531;
  assign n8550 = n8549 | n8539;
  assign n8551 = n8517 | n8525;
  assign n8552 = n8551 | n8533;
  assign n8553 = n8552 | n8541;
  assign n8554 = {esc_igba_timer_module3_irp_timer , esc_igba_timer_module2_irp_timer , esc_igba_timer_module1_irp_timer , esc_igba_timer_module0_irp_timer };
endmodule
