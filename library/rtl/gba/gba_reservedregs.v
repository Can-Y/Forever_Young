`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_reservedregs_Barch
  (input  clk100,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus);
  wire [101:0] esc_n1148_o ;
  wire [31:0] n1149;
  wire [31:0] n1150;
  wire [27:0] n1151;
  wire n1152;
  wire n1153;
  wire n1154;
  wire [1:0] n1155;
  wire [3:0] n1156;
  wire n1157;
  wire [27:0] addr;
  wire [27:0] n1158;
  wire n1161;
  wire n1162;
  wire n1165;
  wire n1166;
  wire n1169;
  wire n1170;
  wire n1173;
  wire n1174;
  wire n1177;
  wire n1178;
  wire n1181;
  wire n1183;
  wire n1184;
  wire n1185;
  wire [101:0] n1189;
  assign tx_gb_bus = n1189; // (inout - port)
  assign esc_n1148_o  = rx_gb_bus; // (inout - read)
  assign addr = n1158; // (signal)
  assign n1158 = esc_n1148_o [91:64]; // extract
  assign n1161 = addr == 28'b0000000000000000000001011000;
  assign n1162 = n1161 ? 1'b0 : n1166;
  assign n1165 = addr == 28'b0000000000000000000001011100;
  assign n1166 = n1165 ? 1'b0 : n1170;
  assign n1169 = addr == 28'b0000000000000000000010001100;
  assign n1170 = n1169 ? 1'b0 : n1174;
  assign n1173 = addr == 28'b0000000000000000000010101000;
  assign n1174 = n1173 ? 1'b0 : n1178;
  assign n1177 = addr == 28'b0000000000000000000010101100;
  assign n1178 = n1177 ? 1'b0 : n1185;
  assign n1181 = $unsigned(addr) >= $unsigned(28'b0000000000000000000011100000);
  assign n1183 = $unsigned(addr) <= $unsigned(28'b0000000000000000000011111100);
  assign n1184 = n1183 & n1181;
  assign n1185 = n1184 ? 1'b0 : 1'b0;
  assign n1189 = {7'b0, n1162, 94'b0};
endmodule
