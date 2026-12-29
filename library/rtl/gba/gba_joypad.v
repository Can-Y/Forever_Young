`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_joypad_Barch
  (input  clk100,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   output irp_joypad,
   input  keya,
   input  keyb,
   input  keyselect,
   input  keystart,
   input  keyright,
   input  keyleft,
   input  keyup,
   input  keydown,
   input  keyr,
   input  keyl,
   input  cpu_done);
  wire [101:0] esc_n1363_o ;
  wire [31:0] n1364;
  wire [31:0] n1365;
  wire [27:0] n1366;
  wire n1367;
  wire n1368;
  wire n1369;
  wire [1:0] n1370;
  wire [3:0] n1371;
  wire n1372;
  wire [15:0] reg_keyinput;
  wire [15:0] reg_keycnt;
  localparam [15:0] n1378 = 16'b0000000000000000;
  wire [15:0] keys;
  wire [15:0] keys_1;
  wire [15:0] reg_keycnt_1;
  wire [15:0] esc_ireg_keyinput_dout ;
  wire esc_ireg_keyinput_written ;
  wire [3:0] esc_ireg_keyinput_bena ;
  wire [101:0] n1381;
  wire [15:0] esc_ireg_keycnt_dout ;
  wire esc_ireg_keycnt_written ;
  wire [3:0] esc_ireg_keycnt_bena ;
  wire [101:0] n1383;
  wire n1389;
  wire n1390;
  wire n1391;
  wire n1392;
  wire n1393;
  wire n1394;
  wire n1395;
  wire n1396;
  wire n1397;
  wire n1398;
  wire n1399;
  wire n1400;
  wire n1401;
  wire n1402;
  wire n1403;
  wire [9:0] n1404;
  wire [9:0] n1405;
  wire [9:0] n1406;
  wire n1407;
  wire n1410;
  wire [9:0] n1411;
  wire [9:0] n1412;
  wire [9:0] n1413;
  wire [9:0] n1414;
  wire n1416;
  wire n1419;
  wire n1420;
  wire n1422;
  wire n1424;
  wire [9:0] n1427;
  wire [5:0] n1433;
  wire [15:0] n1434;
  wire [101:0] n1435;
  reg n1436;
  wire [9:0] n1437;
  reg [9:0] n1438;
  reg [15:0] n1439;
  reg [15:0] n1440;
  assign irp_joypad = n1436; //(module output)
  assign tx_gb_bus = n1435; // (inout - port)
  assign esc_n1363_o  = rx_gb_bus; // (inout - read)
  assign reg_keyinput = keys;
  assign reg_keycnt = esc_ireg_keycnt_dout;
  assign keys = n1434;
  assign keys_1 = n1439;
  assign reg_keycnt_1 = n1440;
  eprocreg_gba_Barch_0_99b76e715e144d4c873a689a1669efa2457ab806 ireg_keyinput (
    .clk(clk100),
    .din(reg_keyinput),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1381),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_00713705c01773c4123914b530f8f4c55ac8a80f ireg_keycnt (
    .clk(clk100),
    .din(reg_keycnt),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1383),
    .dout(esc_ireg_keycnt_dout ),
    .written(),
    .bena());
  assign n1389 = ~keya;
  assign n1390 = ~keyb;
  assign n1391 = ~keyselect;
  assign n1392 = ~keystart;
  assign n1393 = ~keyright;
  assign n1394 = ~keyleft;
  assign n1395 = ~keyup;
  assign n1396 = ~keydown;
  assign n1397 = ~keyr;
  assign n1398 = ~keyl;
  assign n1399 = keys_1 != keys;
  assign n1400 = reg_keycnt_1 != reg_keycnt;
  assign n1401 = n1399 | n1400;
  assign n1402 = reg_keycnt[14]; // extract
  assign n1403 = reg_keycnt[15]; // extract
  assign n1404 = keys[9:0]; // extract
  assign n1405 = ~n1404;
  assign n1406 = reg_keycnt[9:0]; // extract
  assign n1407 = n1405 == n1406;
  assign n1410 = n1407 ? 1'b1 : 1'b0;
  assign n1411 = keys[9:0]; // extract
  assign n1412 = ~n1411;
  assign n1413 = reg_keycnt[9:0]; // extract
  assign n1414 = n1412 & n1413;
  assign n1416 = n1414 != 10'b0000000000;
  assign n1419 = n1416 ? 1'b1 : 1'b0;
  assign n1420 = n1403 ? n1410 : n1419;
  assign n1422 = n1402 ? n1420 : 1'b0;
  assign n1424 = n1401 ? n1422 : 1'b0;
  assign n1427 = {n1398, n1397, n1396, n1395, n1394, n1393, n1392, n1391, n1390, n1389};
  assign n1433 = n1378[15:10]; // extract
  assign n1434 = {n1433, n1438};
  assign n1435 = n1381 | n1383;
  always @(posedge clk100)
    n1436 <= n1424;
  initial
    n1436 = 1'b0;
  assign n1437 = n1378[9:0]; // extract
  always @(posedge clk100)
    n1438 <= n1427;
  initial
    n1438 = n1378[9:0];
  always @(posedge clk100)
    n1439 <= keys;
  initial
    n1439 = 16'b0000000000000000;
  always @(posedge clk100)
    n1440 <= reg_keycnt;
  initial
    n1440 = 16'b0000000000000000;
endmodule
