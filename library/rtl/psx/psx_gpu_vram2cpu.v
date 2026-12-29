// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_gpu_vram2cpu
  (input wire clk2x,
   input wire ce,
   input wire reset,
   input wire drawer_reset,
   input wire reproduciblegputiming,
   input wire proc_idle,
   input wire fifo_valid,
   input wire [31:0] fifo_data,
   output wire requestfifo,
   output wire done,
   output wire cmddone,
   input wire pipeline_busy,
   input wire fifoout_idle,
   output wire requestvramenable,
   output wire [9:0] requestvramxpos,
   output wire [8:0] requestvramypos,
   output wire [10:0] requestvramsize,
   input wire requestvramidle,
   input wire requestvramdone,
   output wire vramlineena,
   output wire [9:0] vramlineaddr,
   input wire [15:0] vramlinedata,
   output wire [31:0] fifo_dout,
   input wire fifo_rd,
   output wire fifo_empty,
   output wire fifo_ready);
  reg [3:0] state;
  wire [9:0] srcx;
  wire [8:0] srcy;
  wire [10:0] widt;
  wire [10:0] widtvram;
  wire [9:0] heig;
  wire [9:0] xsrc;
  wire [10:0] xcnt;
  wire [9:0] ycnt;
  wire [6:0] drawtiming;
  wire [31:0] fifo_din;
  wire fifo_wr;
  wire fifo_nearfull;
  wire fifo_reset;
  wire fifo_wordhalf;
  wire n18;
  wire n20;
  wire n21;
  wire n22;
  wire n26;
  wire n27;
  wire n28;
  wire n29;
  wire n30;
  wire n33;
  wire n34;
  wire [9:0] n35;
  wire n38;
  wire n39;
  wire [8:0] n40;
  wire n43;
  wire n44;
  wire [10:0] n45;
  wire n49;
  wire n51;
  wire n52;
  wire n54;
  wire n55;
  wire n56;
  wire n59;
  wire n61;
  wire n62;
  wire n64;
  wire n65;
  wire [9:0] n66;
  wire n69;
  wire n71;
  wire n72;
  wire n73;
  wire ififo_Full;
  wire [31:0] ififo_Dout;
  wire ififo_Empty;
  wire ififo_NearEmpty;
  wire n82;
  wire [9:0] n84;
  wire [3:0] n87;
  wire [9:0] n88;
  wire [3:0] n89;
  wire [9:0] n90;
  wire n91;
  wire n92;
  wire n94;
  wire [6:0] n96;
  wire [6:0] n97;
  wire n98;
  wire [2:0] n99;
  wire n101;
  wire n102;
  wire [3:0] n104;
  wire n106;
  wire [9:0] n107;
  wire [8:0] n108;
  wire [3:0] n110;
  wire [9:0] n111;
  wire [8:0] n112;
  wire n114;
  wire [9:0] n115;
  wire [10:0] n117;
  wire [9:0] n118;
  wire [10:0] n120;
  wire [8:0] n121;
  wire [9:0] n123;
  wire n124;
  wire [9:0] n125;
  wire [10:0] n126;
  wire [10:0] n128;
  wire [10:0] n129;
  wire [9:0] n130;
  wire n132;
  wire [10:0] n134;
  wire [10:0] n136;
  wire [8:0] n137;
  wire n139;
  wire [9:0] n141;
  wire n144;
  wire [3:0] n146;
  wire [10:0] n147;
  wire [10:0] n148;
  wire [9:0] n149;
  wire n151;
  wire n152;
  wire n153;
  wire [3:0] n155;
  wire n157;
  wire n158;
  wire n159;
  wire [3:0] n161;
  wire [6:0] n163;
  wire n165;
  wire n167;
  wire n169;
  wire [9:0] n171;
  wire [3:0] n173;
  wire [9:0] n174;
  wire n176;
  wire n177;
  wire [15:0] n178;
  wire [15:0] n179;
  wire [15:0] n180;
  wire [15:0] n181;
  wire n184;
  wire n187;
  wire [9:0] n189;
  wire [10:0] n191;
  wire [10:0] n193;
  wire n194;
  wire [8:0] n196;
  wire [9:0] n198;
  wire [9:0] n200;
  wire n201;
  wire [3:0] n204;
  wire [3:0] n205;
  wire [8:0] n206;
  wire [9:0] n207;
  wire n209;
  wire [15:0] n210;
  wire [15:0] n211;
  wire n214;
  wire n216;
  wire n218;
  wire n220;
  wire n222;
  wire [10:0] n223;
  reg n227;
  reg n231;
  reg [3:0] n237;
  reg [9:0] n239;
  reg [8:0] n241;
  reg [10:0] n243;
  reg [10:0] n245;
  reg [9:0] n247;
  reg [9:0] n249;
  reg [10:0] n252;
  reg [9:0] n255;
  reg [6:0] n257;
  wire [15:0] n258;
  reg [15:0] n260;
  wire [15:0] n261;
  reg [15:0] n263;
  reg n266;
  reg n270;
  reg n273;
  wire n275;
  wire n277;
  wire n278;
  wire [3:0] n280;
  wire n281;
  wire n282;
  wire [3:0] n283;
  wire [9:0] n284;
  wire [8:0] n285;
  wire [10:0] n286;
  wire [10:0] n287;
  wire [9:0] n288;
  wire [9:0] n289;
  wire [10:0] n290;
  wire [9:0] n291;
  wire [6:0] n292;
  wire [31:0] n293;
  wire [31:0] n294;
  wire n296;
  wire n298;
  wire n299;
  wire n300;
  wire n301;
  wire [3:0] n303;
  wire [9:0] n304;
  wire [8:0] n305;
  wire [10:0] n306;
  wire [10:0] n307;
  wire [9:0] n308;
  wire [9:0] n309;
  wire [10:0] n310;
  wire [9:0] n311;
  wire [6:0] n312;
  wire [31:0] n313;
  wire n315;
  wire n318;
  wire n320;
  reg n338;
  reg n339;
  reg [3:0] n340;
  reg [9:0] n341;
  reg [8:0] n342;
  reg [10:0] n343;
  reg [10:0] n344;
  reg [9:0] n345;
  reg [9:0] n346;
  reg [10:0] n347;
  reg [9:0] n348;
  reg [6:0] n349;
  reg [31:0] n350;
  reg n351;
  reg n352;
  reg n353;
  assign requestfifo = n22; //(module output)
  assign done = n338; //(module output)
  assign cmddone = n339; //(module output)
  assign requestvramenable = n30; //(module output)
  assign requestvramxpos = n35; //(module output)
  assign requestvramypos = n40; //(module output)
  assign requestvramsize = n45; //(module output)
  assign vramlineena = n56; //(module output)
  assign vramlineaddr = n66; //(module output)
  assign fifo_dout = ififo_Dout; //(module output)
  assign fifo_empty = ififo_Empty; //(module output)
  assign fifo_ready = n73; //(module output)
  always @*
    state = n340; // (isignal)
  initial
    state = 4'b0000;
  assign srcx = n341; // (signal)
  assign srcy = n342; // (signal)
  assign widt = n343; // (signal)
  assign widtvram = n344; // (signal)
  assign heig = n345; // (signal)
  assign xsrc = n346; // (signal)
  assign xcnt = n347; // (signal)
  assign ycnt = n348; // (signal)
  assign drawtiming = n349; // (signal)
  assign fifo_din = n350; // (signal)
  assign fifo_wr = n351; // (signal)
  assign fifo_reset = n352; // (signal)
  assign fifo_wordhalf = n353; // (signal)
  assign n18 = state == 4'b0001;
  assign n20 = state == 4'b0010;
  assign n21 = n18 | n20;
  assign n22 = n21 ? 1'b1 : 1'b0;
  assign n26 = state == 4'b0100;
  assign n27 = requestvramidle & n26;
  assign n28 = ~fifo_nearfull;
  assign n29 = n28 & n27;
  assign n30 = n29 ? 1'b1 : 1'b0;
  assign n33 = state == 4'b0100;
  assign n34 = requestvramidle & n33;
  assign n35 = n34 ? srcx : 10'b0000000000;
  assign n38 = state == 4'b0100;
  assign n39 = requestvramidle & n38;
  assign n40 = n39 ? srcy : 9'b000000000;
  assign n43 = state == 4'b0100;
  assign n44 = requestvramidle & n43;
  assign n45 = n44 ? widtvram : 11'b00000000000;
  assign n49 = state == 4'b0111;
  assign n51 = state == 4'b0101;
  assign n52 = n49 | n51;
  assign n54 = state == 4'b0110;
  assign n55 = n52 | n54;
  assign n56 = n55 ? 1'b1 : 1'b0;
  assign n59 = state == 4'b0111;
  assign n61 = state == 4'b0101;
  assign n62 = n59 | n61;
  assign n64 = state == 4'b0110;
  assign n65 = n62 | n64;
  assign n66 = n65 ? xsrc : 10'b0000000000;
  assign n69 = ~ififo_Empty;
  assign n71 = state == 4'b0000;
  assign n72 = n69 | n71;
  assign n73 = n72 ? 1'b1 : 1'b0;
  psx_syncfifofallthrough #(
    .size(1024),
    .datawidth(32),
    .nearfulldistance(500),
    .nearemptydistance(16))
    ififo (
    .clk(clk2x),
    .reset(fifo_reset),
    .din(fifo_din),
    .wr(fifo_wr),
    .rd(fifo_rd),
    .full(),
    .nearfull(fifo_nearfull),
    .dout(ififo_Dout),
    .empty(ififo_Empty),
    .nearempty());
  assign n82 = state == 4'b0101;
  assign n84 = xsrc + 10'b0000000001;
  assign n87 = reproduciblegputiming ? 4'b0110 : 4'b0111;
  assign n88 = reproduciblegputiming ? xsrc : n84;
  assign n89 = n91 ? n87 : state;
  assign n90 = n92 ? n88 : xsrc;
  assign n91 = requestvramdone & n82;
  assign n92 = requestvramdone & n82;
  assign n94 = state != 4'b0000;
  assign n96 = drawtiming + 7'b0000001;
  assign n97 = n94 ? n96 : drawtiming;
  assign n98 = fifo_valid & proc_idle;
  assign n99 = fifo_data[31:29]; // extract
  assign n101 = n99 == 3'b110;
  assign n102 = n101 & n98;
  assign n104 = n102 ? 4'b0001 : n89;
  assign n106 = state == 4'b0000;
  assign n107 = fifo_data[9:0]; // extract
  assign n108 = fifo_data[24:16]; // extract
  assign n110 = fifo_valid ? 4'b0010 : n89;
  assign n111 = fifo_valid ? n107 : srcx;
  assign n112 = fifo_valid ? n108 : srcy;
  assign n114 = state == 4'b0001;
  assign n115 = fifo_data[9:0]; // extract
  assign n117 = {1'b0, n115};
  assign n118 = fifo_data[9:0]; // extract
  assign n120 = {1'b0, n118};
  assign n121 = fifo_data[24:16]; // extract
  assign n123 = {1'b0, n121};
  assign n124 = fifo_data[0]; // extract
  assign n125 = fifo_data[9:0]; // extract
  assign n126 = {1'b0, n125};  // uext
  assign n128 = n126 + 11'b00000000001;
  assign n129 = n124 ? n128 : n120;
  assign n130 = fifo_data[9:0]; // extract
  assign n132 = n130 == 10'b0000000000;
  assign n134 = n132 ? 11'b10000000000 : n117;
  assign n136 = n132 ? 11'b10000000000 : n129;
  assign n137 = fifo_data[24:16]; // extract
  assign n139 = n137 == 9'b000000000;
  assign n141 = n139 ? 10'b1000000000 : n123;
  assign n144 = fifo_valid ? 1'b1 : 1'b0;
  assign n146 = fifo_valid ? 4'b0011 : n89;
  assign n147 = fifo_valid ? n134 : widt;
  assign n148 = fifo_valid ? n136 : widtvram;
  assign n149 = fifo_valid ? n141 : heig;
  assign n151 = state == 4'b0010;
  assign n152 = ~pipeline_busy;
  assign n153 = fifoout_idle & n152;
  assign n155 = n153 ? 4'b0100 : n89;
  assign n157 = state == 4'b0011;
  assign n158 = ~fifo_nearfull;
  assign n159 = n158 & requestvramidle;
  assign n161 = n159 ? 4'b0101 : n89;
  assign n163 = n159 ? 7'b0000000 : n97;
  assign n165 = state == 4'b0100;
  assign n167 = state == 4'b0101;
  assign n169 = $unsigned(drawtiming) >= $unsigned(7'b1010000);
  assign n171 = xsrc + 10'b0000000001;
  assign n173 = n169 ? 4'b0111 : n89;
  assign n174 = n169 ? n171 : n90;
  assign n176 = state == 4'b0110;
  assign n177 = ~fifo_wordhalf;
  assign n178 = fifo_din[15:0]; // extract
  assign n179 = n177 ? vramlinedata : n178;
  assign n180 = fifo_din[31:16]; // extract
  assign n181 = n177 ? n180 : vramlinedata;
  assign n184 = n177 ? 1'b0 : 1'b1;
  assign n187 = n177 ? 1'b1 : 1'b0;
  assign n189 = xsrc + 10'b0000000001;
  assign n191 = xcnt + 11'b00000000001;
  assign n193 = xcnt + 11'b00000000001;
  assign n194 = n193 == widt;
  assign n196 = srcy + 9'b000000001;
  assign n198 = ycnt + 10'b0000000001;
  assign n200 = ycnt + 10'b0000000001;
  assign n201 = n200 == heig;
  assign n204 = n201 ? 4'b1000 : 4'b0100;
  assign n205 = n194 ? n204 : n89;
  assign n206 = n194 ? n196 : srcy;
  assign n207 = n194 ? n198 : ycnt;
  assign n209 = state == 4'b0111;
  assign n210 = fifo_din[31:16]; // extract
  assign n211 = fifo_wordhalf ? vramlinedata : n210;
  assign n214 = fifo_wordhalf ? 1'b1 : 1'b0;
  assign n216 = fifo_wordhalf ? 1'b0 : fifo_wordhalf;
  assign n218 = state == 4'b1000;
  assign n220 = state == 4'b1001;
  assign n222 = state == 4'b1010;
  assign n223 = {n222, n220, n218, n209, n176, n167, n165, n157, n151, n114, n106};
  always @*
    case (n223)
      11'b10000000000: n227 = 1'b1;
      11'b01000000000: n227 = 1'b0;
      11'b00100000000: n227 = 1'b0;
      11'b00010000000: n227 = 1'b0;
      11'b00001000000: n227 = 1'b0;
      11'b00000100000: n227 = 1'b0;
      11'b00000010000: n227 = 1'b0;
      11'b00000001000: n227 = 1'b0;
      11'b00000000100: n227 = 1'b0;
      11'b00000000010: n227 = 1'b0;
      11'b00000000001: n227 = 1'b0;
      default: n227 = 1'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n231 = 1'b0;
      11'b01000000000: n231 = 1'b0;
      11'b00100000000: n231 = 1'b0;
      11'b00010000000: n231 = 1'b0;
      11'b00001000000: n231 = 1'b0;
      11'b00000100000: n231 = 1'b0;
      11'b00000010000: n231 = 1'b0;
      11'b00000001000: n231 = 1'b0;
      11'b00000000100: n231 = n144;
      11'b00000000010: n231 = 1'b0;
      11'b00000000001: n231 = 1'b0;
      default: n231 = 1'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n237 = 4'b0000;
      11'b01000000000: n237 = 4'b1010;
      11'b00100000000: n237 = 4'b1001;
      11'b00010000000: n237 = n205;
      11'b00001000000: n237 = n173;
      11'b00000100000: n237 = n89;
      11'b00000010000: n237 = n161;
      11'b00000001000: n237 = n155;
      11'b00000000100: n237 = n146;
      11'b00000000010: n237 = n110;
      11'b00000000001: n237 = n104;
      default: n237 = 4'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n239 = srcx;
      11'b01000000000: n239 = srcx;
      11'b00100000000: n239 = srcx;
      11'b00010000000: n239 = srcx;
      11'b00001000000: n239 = srcx;
      11'b00000100000: n239 = srcx;
      11'b00000010000: n239 = srcx;
      11'b00000001000: n239 = srcx;
      11'b00000000100: n239 = srcx;
      11'b00000000010: n239 = n111;
      11'b00000000001: n239 = srcx;
      default: n239 = 10'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n241 = srcy;
      11'b01000000000: n241 = srcy;
      11'b00100000000: n241 = srcy;
      11'b00010000000: n241 = n206;
      11'b00001000000: n241 = srcy;
      11'b00000100000: n241 = srcy;
      11'b00000010000: n241 = srcy;
      11'b00000001000: n241 = srcy;
      11'b00000000100: n241 = srcy;
      11'b00000000010: n241 = n112;
      11'b00000000001: n241 = srcy;
      default: n241 = 9'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n243 = widt;
      11'b01000000000: n243 = widt;
      11'b00100000000: n243 = widt;
      11'b00010000000: n243 = widt;
      11'b00001000000: n243 = widt;
      11'b00000100000: n243 = widt;
      11'b00000010000: n243 = widt;
      11'b00000001000: n243 = widt;
      11'b00000000100: n243 = n147;
      11'b00000000010: n243 = widt;
      11'b00000000001: n243 = widt;
      default: n243 = 11'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n245 = widtvram;
      11'b01000000000: n245 = widtvram;
      11'b00100000000: n245 = widtvram;
      11'b00010000000: n245 = widtvram;
      11'b00001000000: n245 = widtvram;
      11'b00000100000: n245 = widtvram;
      11'b00000010000: n245 = widtvram;
      11'b00000001000: n245 = widtvram;
      11'b00000000100: n245 = n148;
      11'b00000000010: n245 = widtvram;
      11'b00000000001: n245 = widtvram;
      default: n245 = 11'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n247 = heig;
      11'b01000000000: n247 = heig;
      11'b00100000000: n247 = heig;
      11'b00010000000: n247 = heig;
      11'b00001000000: n247 = heig;
      11'b00000100000: n247 = heig;
      11'b00000010000: n247 = heig;
      11'b00000001000: n247 = heig;
      11'b00000000100: n247 = n149;
      11'b00000000010: n247 = heig;
      11'b00000000001: n247 = heig;
      default: n247 = 10'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n249 = n90;
      11'b01000000000: n249 = n90;
      11'b00100000000: n249 = n90;
      11'b00010000000: n249 = n189;
      11'b00001000000: n249 = n174;
      11'b00000100000: n249 = n90;
      11'b00000010000: n249 = srcx;
      11'b00000001000: n249 = n90;
      11'b00000000100: n249 = n90;
      11'b00000000010: n249 = n90;
      11'b00000000001: n249 = n90;
      default: n249 = 10'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n252 = xcnt;
      11'b01000000000: n252 = xcnt;
      11'b00100000000: n252 = xcnt;
      11'b00010000000: n252 = n191;
      11'b00001000000: n252 = xcnt;
      11'b00000100000: n252 = xcnt;
      11'b00000010000: n252 = 11'b00000000000;
      11'b00000001000: n252 = xcnt;
      11'b00000000100: n252 = xcnt;
      11'b00000000010: n252 = xcnt;
      11'b00000000001: n252 = xcnt;
      default: n252 = 11'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n255 = ycnt;
      11'b01000000000: n255 = ycnt;
      11'b00100000000: n255 = ycnt;
      11'b00010000000: n255 = n207;
      11'b00001000000: n255 = ycnt;
      11'b00000100000: n255 = ycnt;
      11'b00000010000: n255 = ycnt;
      11'b00000001000: n255 = ycnt;
      11'b00000000100: n255 = ycnt;
      11'b00000000010: n255 = ycnt;
      11'b00000000001: n255 = 10'b0000000000;
      default: n255 = 10'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n257 = n97;
      11'b01000000000: n257 = n97;
      11'b00100000000: n257 = n97;
      11'b00010000000: n257 = n97;
      11'b00001000000: n257 = n97;
      11'b00000100000: n257 = n97;
      11'b00000010000: n257 = n163;
      11'b00000001000: n257 = n97;
      11'b00000000100: n257 = n97;
      11'b00000000010: n257 = n97;
      11'b00000000001: n257 = n97;
      default: n257 = 7'bX;
    endcase
  assign n258 = fifo_din[15:0]; // extract
  always @*
    case (n223)
      11'b10000000000: n260 = n258;
      11'b01000000000: n260 = n258;
      11'b00100000000: n260 = n258;
      11'b00010000000: n260 = n179;
      11'b00001000000: n260 = n258;
      11'b00000100000: n260 = n258;
      11'b00000010000: n260 = n258;
      11'b00000001000: n260 = n258;
      11'b00000000100: n260 = n258;
      11'b00000000010: n260 = n258;
      11'b00000000001: n260 = n258;
      default: n260 = 16'bX;
    endcase
  assign n261 = fifo_din[31:16]; // extract
  always @*
    case (n223)
      11'b10000000000: n263 = n261;
      11'b01000000000: n263 = n261;
      11'b00100000000: n263 = n211;
      11'b00010000000: n263 = n181;
      11'b00001000000: n263 = n261;
      11'b00000100000: n263 = n261;
      11'b00000010000: n263 = n261;
      11'b00000001000: n263 = n261;
      11'b00000000100: n263 = n261;
      11'b00000000010: n263 = n261;
      11'b00000000001: n263 = n261;
      default: n263 = 16'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n266 = 1'b0;
      11'b01000000000: n266 = 1'b0;
      11'b00100000000: n266 = n214;
      11'b00010000000: n266 = n184;
      11'b00001000000: n266 = 1'b0;
      11'b00000100000: n266 = 1'b0;
      11'b00000010000: n266 = 1'b0;
      11'b00000001000: n266 = 1'b0;
      11'b00000000100: n266 = 1'b0;
      11'b00000000010: n266 = 1'b0;
      11'b00000000001: n266 = 1'b0;
      default: n266 = 1'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n270 = 1'b0;
      11'b01000000000: n270 = 1'b0;
      11'b00100000000: n270 = 1'b0;
      11'b00010000000: n270 = 1'b0;
      11'b00001000000: n270 = 1'b0;
      11'b00000100000: n270 = 1'b0;
      11'b00000010000: n270 = 1'b0;
      11'b00000001000: n270 = 1'b0;
      11'b00000000100: n270 = 1'b0;
      11'b00000000010: n270 = 1'b1;
      11'b00000000001: n270 = 1'b0;
      default: n270 = 1'bX;
    endcase
  always @*
    case (n223)
      11'b10000000000: n273 = fifo_wordhalf;
      11'b01000000000: n273 = fifo_wordhalf;
      11'b00100000000: n273 = n216;
      11'b00010000000: n273 = n187;
      11'b00001000000: n273 = fifo_wordhalf;
      11'b00000100000: n273 = fifo_wordhalf;
      11'b00000010000: n273 = fifo_wordhalf;
      11'b00000001000: n273 = fifo_wordhalf;
      11'b00000000100: n273 = fifo_wordhalf;
      11'b00000000010: n273 = fifo_wordhalf;
      11'b00000000001: n273 = 1'b0;
      default: n273 = 1'bX;
    endcase
  assign n275 = state != 4'b0000;
  assign n277 = n278 ? 1'b1 : n227;
  assign n278 = n275 & drawer_reset;
  assign n280 = drawer_reset ? 4'b0000 : n237;
  assign n281 = ce ? n277 : n338;
  assign n282 = ce ? n231 : n339;
  assign n283 = ce ? n280 : n89;
  assign n284 = ce ? n239 : srcx;
  assign n285 = ce ? n241 : srcy;
  assign n286 = ce ? n243 : widt;
  assign n287 = ce ? n245 : widtvram;
  assign n288 = ce ? n247 : heig;
  assign n289 = ce ? n249 : n90;
  assign n290 = ce ? n252 : xcnt;
  assign n291 = ce ? n255 : ycnt;
  assign n292 = ce ? n257 : drawtiming;
  assign n293 = {n263, n260};
  assign n294 = ce ? n293 : fifo_din;
  assign n296 = ce ? n266 : 1'b0;
  assign n298 = ce ? n270 : 1'b0;
  assign n299 = ce ? n273 : fifo_wordhalf;
  assign n300 = reset ? n338 : n281;
  assign n301 = reset ? n339 : n282;
  assign n303 = reset ? 4'b0000 : n283;
  assign n304 = reset ? srcx : n284;
  assign n305 = reset ? srcy : n285;
  assign n306 = reset ? widt : n286;
  assign n307 = reset ? widtvram : n287;
  assign n308 = reset ? heig : n288;
  assign n309 = reset ? n90 : n289;
  assign n310 = reset ? xcnt : n290;
  assign n311 = reset ? ycnt : n291;
  assign n312 = reset ? drawtiming : n292;
  assign n313 = reset ? fifo_din : n294;
  assign n315 = reset ? 1'b0 : n296;
  assign n318 = reset ? 1'b1 : n298;
  assign n320 = reset ? fifo_wordhalf : n299;
  always @(posedge clk2x)
    n338 <= n300;
  initial
    n338 = 1'b0;
  always @(posedge clk2x)
    n339 <= n301;
  initial
    n339 = 1'b0;
  always @(posedge clk2x)
    n340 <= n303;
  initial
    n340 = 4'b0000;
  always @(posedge clk2x)
    n341 <= n304;
  always @(posedge clk2x)
    n342 <= n305;
  always @(posedge clk2x)
    n343 <= n306;
  always @(posedge clk2x)
    n344 <= n307;
  always @(posedge clk2x)
    n345 <= n308;
  always @(posedge clk2x)
    n346 <= n309;
  always @(posedge clk2x)
    n347 <= n310;
  always @(posedge clk2x)
    n348 <= n311;
  always @(posedge clk2x)
    n349 <= n312;
  always @(posedge clk2x)
    n350 <= n313;
  always @(posedge clk2x)
    n351 <= n315;
  always @(posedge clk2x)
    n352 <= n318;
  always @(posedge clk2x)
    n353 <= n320;
endmodule
`default_nettype wire
