// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_gpu_vram2vram
  (input wire clk2x,
   input wire clk2xindex,
   input wire ce,
   input wire reset,
   input wire drawpixelsmask,
   input wire setmask,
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
   input wire pixelempty,
   input wire pixelstall,
   output wire [15:0] pixelcolor,
   output wire [19:0] pixeladdr,
   output wire pixelwrite);
  reg [3:0] state;
  wire [9:0] srcx;
  wire [8:0] srcy;
  wire [9:0] dstx;
  wire [8:0] dsty;
  wire [10:0] widt;
  wire [9:0] heig;
  wire dir;
  wire [9:0] xsrc;
  wire [9:0] xdst;
  wire [10:0] xcnt;
  wire [9:0] ycnt;
  wire [6:0] drawtiming;
  wire n18;
  wire n20;
  wire n21;
  wire n23;
  wire n24;
  wire n25;
  wire n29;
  wire n30;
  wire n31;
  wire n34;
  wire n35;
  wire [9:0] n36;
  wire n39;
  wire n40;
  wire [8:0] n41;
  wire n44;
  wire n45;
  wire [10:0] n46;
  wire n50;
  wire n52;
  wire n53;
  wire n54;
  wire n57;
  wire n59;
  wire n60;
  wire [9:0] n61;
  wire n69;
  wire [3:0] n72;
  wire [3:0] n73;
  wire n74;
  wire n76;
  wire [6:0] n78;
  wire [6:0] n79;
  wire n80;
  wire [2:0] n81;
  wire n83;
  wire n84;
  wire [3:0] n86;
  wire n88;
  wire [9:0] n89;
  wire [8:0] n90;
  wire [3:0] n92;
  wire [9:0] n93;
  wire [8:0] n94;
  wire n96;
  wire [9:0] n97;
  wire [8:0] n98;
  wire [3:0] n100;
  wire [9:0] n101;
  wire [8:0] n102;
  wire n104;
  wire [9:0] n105;
  wire [9:0] n106;
  wire [9:0] n108;
  wire [9:0] n109;
  wire [9:0] n110;
  wire [9:0] n112;
  wire n113;
  wire n114;
  wire n115;
  wire n118;
  wire [9:0] n120;
  wire [10:0] n122;
  wire [8:0] n123;
  wire [9:0] n125;
  wire [9:0] n126;
  wire n128;
  wire [10:0] n130;
  wire [8:0] n131;
  wire n133;
  wire [9:0] n135;
  wire n138;
  wire [3:0] n140;
  wire [10:0] n141;
  wire [9:0] n142;
  wire n144;
  wire n145;
  wire n146;
  wire [3:0] n148;
  wire n150;
  wire [10:0] n151;
  wire [10:0] n152;
  wire [10:0] n154;
  wire [9:0] n155;
  wire [10:0] n156;
  wire [10:0] n157;
  wire [10:0] n159;
  wire [9:0] n160;
  wire [9:0] n161;
  wire [9:0] n162;
  wire [3:0] n164;
  wire [6:0] n166;
  wire n168;
  wire n170;
  wire n172;
  wire [3:0] n174;
  wire n176;
  wire [9:0] n178;
  wire [9:0] n180;
  wire [9:0] n181;
  wire [3:0] n183;
  wire [9:0] n184;
  wire n186;
  wire n187;
  wire n188;
  wire n189;
  wire n190;
  wire n193;
  wire [18:0] n194;
  wire [19:0] n196;
  wire n198;
  wire n199;
  wire [14:0] n200;
  wire [9:0] n202;
  wire [9:0] n204;
  wire [9:0] n206;
  wire [9:0] n208;
  wire [9:0] n209;
  wire [9:0] n210;
  wire [10:0] n212;
  wire [10:0] n214;
  wire n215;
  wire [8:0] n217;
  wire [8:0] n219;
  wire [9:0] n221;
  wire [9:0] n223;
  wire n224;
  wire n227;
  wire [3:0] n230;
  wire n232;
  wire [3:0] n233;
  wire [8:0] n234;
  wire [8:0] n235;
  wire [9:0] n236;
  wire n238;
  wire [9:0] n239;
  reg n242;
  reg n246;
  reg [14:0] n250;
  reg n253;
  reg [19:0] n258;
  reg n262;
  reg [3:0] n265;
  reg [9:0] n267;
  reg [8:0] n269;
  reg [9:0] n271;
  reg [8:0] n273;
  reg [10:0] n275;
  reg [9:0] n277;
  reg n279;
  reg [9:0] n281;
  reg [9:0] n283;
  reg [10:0] n286;
  reg [9:0] n289;
  reg [6:0] n291;
  wire n296;
  wire n297;
  wire [15:0] n298;
  wire [15:0] n299;
  wire [19:0] n300;
  wire n301;
  wire [3:0] n302;
  wire [9:0] n303;
  wire [8:0] n304;
  wire [9:0] n305;
  wire [8:0] n306;
  wire [10:0] n307;
  wire [9:0] n308;
  wire n309;
  wire [9:0] n310;
  wire [9:0] n311;
  wire [10:0] n312;
  wire [9:0] n313;
  wire [6:0] n314;
  wire n317;
  wire n318;
  wire [15:0] n319;
  wire [19:0] n320;
  wire n321;
  wire [3:0] n323;
  wire [9:0] n324;
  wire [8:0] n325;
  wire [9:0] n326;
  wire [8:0] n327;
  wire [10:0] n328;
  wire [9:0] n329;
  wire n330;
  wire [9:0] n331;
  wire [9:0] n332;
  wire [10:0] n333;
  wire [9:0] n334;
  wire [6:0] n335;
  reg n359;
  reg n360;
  reg [15:0] n361;
  reg [19:0] n362;
  reg n363;
  reg [3:0] n364;
  reg [9:0] n365;
  reg [8:0] n366;
  reg [9:0] n367;
  reg [8:0] n368;
  reg [10:0] n369;
  reg [9:0] n370;
  reg n371;
  reg [9:0] n372;
  reg [9:0] n373;
  reg [10:0] n374;
  reg [9:0] n375;
  reg [6:0] n376;
  assign requestfifo = n25; //(module output)
  assign done = n359; //(module output)
  assign cmddone = n360; //(module output)
  assign requestvramenable = n31; //(module output)
  assign requestvramxpos = n36; //(module output)
  assign requestvramypos = n41; //(module output)
  assign requestvramsize = n46; //(module output)
  assign vramlineena = n54; //(module output)
  assign vramlineaddr = n61; //(module output)
  assign pixelcolor = n361; //(module output)
  assign pixeladdr = n362; //(module output)
  assign pixelwrite = n363; //(module output)
  always @*
    state = n364; // (isignal)
  initial
    state = 4'b0000;
  assign srcx = n365; // (signal)
  assign srcy = n366; // (signal)
  assign dstx = n367; // (signal)
  assign dsty = n368; // (signal)
  assign widt = n369; // (signal)
  assign heig = n370; // (signal)
  assign dir = n371; // (signal)
  assign xsrc = n372; // (signal)
  assign xdst = n373; // (signal)
  assign xcnt = n374; // (signal)
  assign ycnt = n375; // (signal)
  assign drawtiming = n376; // (signal)
  assign n18 = state == 4'b0001;
  assign n20 = state == 4'b0010;
  assign n21 = n18 | n20;
  assign n23 = state == 4'b0011;
  assign n24 = n21 | n23;
  assign n25 = n24 ? 1'b1 : 1'b0;
  assign n29 = state == 4'b0101;
  assign n30 = requestvramidle & n29;
  assign n31 = n30 ? 1'b1 : 1'b0;
  assign n34 = state == 4'b0101;
  assign n35 = requestvramidle & n34;
  assign n36 = n35 ? srcx : 10'b0000000000;
  assign n39 = state == 4'b0101;
  assign n40 = requestvramidle & n39;
  assign n41 = n40 ? srcy : 9'b000000000;
  assign n44 = state == 4'b0101;
  assign n45 = requestvramidle & n44;
  assign n46 = n45 ? widt : 11'b00000000000;
  assign n50 = state == 4'b1001;
  assign n52 = state == 4'b1000;
  assign n53 = n50 | n52;
  assign n54 = n53 ? 1'b1 : 1'b0;
  assign n57 = state == 4'b1001;
  assign n59 = state == 4'b1000;
  assign n60 = n57 | n59;
  assign n61 = n60 ? xsrc : 10'b0000000000;
  assign n69 = state == 4'b0110;
  assign n72 = reproduciblegputiming ? 4'b0111 : 4'b1000;
  assign n73 = n74 ? n72 : state;
  assign n74 = requestvramdone & n69;
  assign n76 = state != 4'b0000;
  assign n78 = drawtiming + 7'b0000001;
  assign n79 = n76 ? n78 : drawtiming;
  assign n80 = fifo_valid & proc_idle;
  assign n81 = fifo_data[31:29]; // extract
  assign n83 = n81 == 3'b100;
  assign n84 = n83 & n80;
  assign n86 = n84 ? 4'b0001 : n73;
  assign n88 = state == 4'b0000;
  assign n89 = fifo_data[9:0]; // extract
  assign n90 = fifo_data[24:16]; // extract
  assign n92 = fifo_valid ? 4'b0010 : n73;
  assign n93 = fifo_valid ? n89 : srcx;
  assign n94 = fifo_valid ? n90 : srcy;
  assign n96 = state == 4'b0001;
  assign n97 = fifo_data[9:0]; // extract
  assign n98 = fifo_data[24:16]; // extract
  assign n100 = fifo_valid ? 4'b0011 : n73;
  assign n101 = fifo_valid ? n97 : dstx;
  assign n102 = fifo_valid ? n98 : dsty;
  assign n104 = state == 4'b0010;
  assign n105 = fifo_data[9:0]; // extract
  assign n106 = srcx + n105;
  assign n108 = n106 - 10'b0000000001;
  assign n109 = fifo_data[9:0]; // extract
  assign n110 = dstx + n109;
  assign n112 = n110 - 10'b0000000001;
  assign n113 = $unsigned(srcx) < $unsigned(dstx);
  assign n114 = $unsigned(n108) < $unsigned(n112);
  assign n115 = n113 | n114;
  assign n118 = n115 ? 1'b1 : 1'b0;
  assign n120 = fifo_data[9:0]; // extract
  assign n122 = {1'b0, n120};
  assign n123 = fifo_data[24:16]; // extract
  assign n125 = {1'b0, n123};
  assign n126 = fifo_data[9:0]; // extract
  assign n128 = n126 == 10'b0000000000;
  assign n130 = n128 ? 11'b10000000000 : n122;
  assign n131 = fifo_data[24:16]; // extract
  assign n133 = n131 == 9'b000000000;
  assign n135 = n133 ? 10'b1000000000 : n125;
  assign n138 = fifo_valid ? 1'b1 : 1'b0;
  assign n140 = fifo_valid ? 4'b0100 : n73;
  assign n141 = fifo_valid ? n130 : widt;
  assign n142 = fifo_valid ? n135 : heig;
  assign n144 = state == 4'b0011;
  assign n145 = ~pipeline_busy;
  assign n146 = fifoout_idle & n145;
  assign n148 = n146 ? 4'b0101 : n73;
  assign n150 = state == 4'b0100;
  assign n151 = {1'b0, srcx};  // uext
  assign n152 = n151 + widt;
  assign n154 = n152 - 11'b00000000001;
  assign n155 = n154[9:0];  // trunc
  assign n156 = {1'b0, dstx};  // uext
  assign n157 = n156 + widt;
  assign n159 = n157 - 11'b00000000001;
  assign n160 = n159[9:0];  // trunc
  assign n161 = dir ? n155 : srcx;
  assign n162 = dir ? n160 : dstx;
  assign n164 = requestvramidle ? 4'b0110 : n73;
  assign n166 = requestvramidle ? 7'b0000000 : n79;
  assign n168 = state == 4'b0101;
  assign n170 = state == 4'b0110;
  assign n172 = $unsigned(drawtiming) >= $unsigned(7'b1010000);
  assign n174 = n172 ? 4'b1000 : n73;
  assign n176 = state == 4'b0111;
  assign n178 = xsrc - 10'b0000000001;
  assign n180 = xsrc + 10'b0000000001;
  assign n181 = dir ? n178 : n180;
  assign n183 = pixelempty ? 4'b1001 : n73;
  assign n184 = pixelempty ? n181 : xsrc;
  assign n186 = state == 4'b1000;
  assign n187 = ~drawpixelsmask;
  assign n188 = vramlinedata[15]; // extract
  assign n189 = ~n188;
  assign n190 = n187 | n189;
  assign n193 = n190 ? 1'b1 : 1'b0;
  assign n194 = {dsty, xdst};
  assign n196 = {n194, 1'b0};
  assign n198 = vramlinedata[15]; // extract
  assign n199 = setmask ? 1'b1 : n198;
  assign n200 = vramlinedata[14:0]; // extract
  assign n202 = xsrc - 10'b0000000001;
  assign n204 = xdst - 10'b0000000001;
  assign n206 = xsrc + 10'b0000000001;
  assign n208 = xdst + 10'b0000000001;
  assign n209 = dir ? n202 : n206;
  assign n210 = dir ? n204 : n208;
  assign n212 = xcnt + 11'b00000000001;
  assign n214 = xcnt + 11'b00000000001;
  assign n215 = n214 == widt;
  assign n217 = srcy + 9'b000000001;
  assign n219 = dsty + 9'b000000001;
  assign n221 = ycnt + 10'b0000000001;
  assign n223 = ycnt + 10'b0000000001;
  assign n224 = n223 == heig;
  assign n227 = n224 ? 1'b1 : 1'b0;
  assign n230 = n224 ? 4'b0000 : 4'b0101;
  assign n232 = n215 ? n227 : 1'b0;
  assign n233 = n215 ? n230 : n73;
  assign n234 = n215 ? n217 : srcy;
  assign n235 = n215 ? n219 : dsty;
  assign n236 = n215 ? n221 : ycnt;
  assign n238 = state == 4'b1001;
  assign n239 = {n238, n186, n176, n170, n168, n150, n144, n104, n96, n88};
  always @*
    case (n239)
      10'b1000000000: n242 = n232;
      10'b0100000000: n242 = 1'b0;
      10'b0010000000: n242 = 1'b0;
      10'b0001000000: n242 = 1'b0;
      10'b0000100000: n242 = 1'b0;
      10'b0000010000: n242 = 1'b0;
      10'b0000001000: n242 = 1'b0;
      10'b0000000100: n242 = 1'b0;
      10'b0000000010: n242 = 1'b0;
      10'b0000000001: n242 = 1'b0;
      default: n242 = 1'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n246 = 1'b0;
      10'b0100000000: n246 = 1'b0;
      10'b0010000000: n246 = 1'b0;
      10'b0001000000: n246 = 1'b0;
      10'b0000100000: n246 = 1'b0;
      10'b0000010000: n246 = 1'b0;
      10'b0000001000: n246 = n138;
      10'b0000000100: n246 = 1'b0;
      10'b0000000010: n246 = 1'b0;
      10'b0000000001: n246 = 1'b0;
      default: n246 = 1'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n250 = n200;
      10'b0100000000: n250 = 15'b000000000000000;
      10'b0010000000: n250 = 15'b000000000000000;
      10'b0001000000: n250 = 15'b000000000000000;
      10'b0000100000: n250 = 15'b000000000000000;
      10'b0000010000: n250 = 15'b000000000000000;
      10'b0000001000: n250 = 15'b000000000000000;
      10'b0000000100: n250 = 15'b000000000000000;
      10'b0000000010: n250 = 15'b000000000000000;
      10'b0000000001: n250 = 15'b000000000000000;
      default: n250 = 15'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n253 = n199;
      10'b0100000000: n253 = 1'b0;
      10'b0010000000: n253 = 1'b0;
      10'b0001000000: n253 = 1'b0;
      10'b0000100000: n253 = 1'b0;
      10'b0000010000: n253 = 1'b0;
      10'b0000001000: n253 = 1'b0;
      10'b0000000100: n253 = 1'b0;
      10'b0000000010: n253 = 1'b0;
      10'b0000000001: n253 = 1'b0;
      default: n253 = 1'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n258 = n196;
      10'b0100000000: n258 = 20'b00000000000000000000;
      10'b0010000000: n258 = 20'b00000000000000000000;
      10'b0001000000: n258 = 20'b00000000000000000000;
      10'b0000100000: n258 = 20'b00000000000000000000;
      10'b0000010000: n258 = 20'b00000000000000000000;
      10'b0000001000: n258 = 20'b00000000000000000000;
      10'b0000000100: n258 = 20'b00000000000000000000;
      10'b0000000010: n258 = 20'b00000000000000000000;
      10'b0000000001: n258 = 20'b00000000000000000000;
      default: n258 = 20'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n262 = n193;
      10'b0100000000: n262 = 1'b0;
      10'b0010000000: n262 = 1'b0;
      10'b0001000000: n262 = 1'b0;
      10'b0000100000: n262 = 1'b0;
      10'b0000010000: n262 = 1'b0;
      10'b0000001000: n262 = 1'b0;
      10'b0000000100: n262 = 1'b0;
      10'b0000000010: n262 = 1'b0;
      10'b0000000001: n262 = 1'b0;
      default: n262 = 1'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n265 = n233;
      10'b0100000000: n265 = n183;
      10'b0010000000: n265 = n174;
      10'b0001000000: n265 = n73;
      10'b0000100000: n265 = n164;
      10'b0000010000: n265 = n148;
      10'b0000001000: n265 = n140;
      10'b0000000100: n265 = n100;
      10'b0000000010: n265 = n92;
      10'b0000000001: n265 = n86;
      default: n265 = 4'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n267 = srcx;
      10'b0100000000: n267 = srcx;
      10'b0010000000: n267 = srcx;
      10'b0001000000: n267 = srcx;
      10'b0000100000: n267 = srcx;
      10'b0000010000: n267 = srcx;
      10'b0000001000: n267 = srcx;
      10'b0000000100: n267 = srcx;
      10'b0000000010: n267 = n93;
      10'b0000000001: n267 = srcx;
      default: n267 = 10'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n269 = n234;
      10'b0100000000: n269 = srcy;
      10'b0010000000: n269 = srcy;
      10'b0001000000: n269 = srcy;
      10'b0000100000: n269 = srcy;
      10'b0000010000: n269 = srcy;
      10'b0000001000: n269 = srcy;
      10'b0000000100: n269 = srcy;
      10'b0000000010: n269 = n94;
      10'b0000000001: n269 = srcy;
      default: n269 = 9'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n271 = dstx;
      10'b0100000000: n271 = dstx;
      10'b0010000000: n271 = dstx;
      10'b0001000000: n271 = dstx;
      10'b0000100000: n271 = dstx;
      10'b0000010000: n271 = dstx;
      10'b0000001000: n271 = dstx;
      10'b0000000100: n271 = n101;
      10'b0000000010: n271 = dstx;
      10'b0000000001: n271 = dstx;
      default: n271 = 10'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n273 = n235;
      10'b0100000000: n273 = dsty;
      10'b0010000000: n273 = dsty;
      10'b0001000000: n273 = dsty;
      10'b0000100000: n273 = dsty;
      10'b0000010000: n273 = dsty;
      10'b0000001000: n273 = dsty;
      10'b0000000100: n273 = n102;
      10'b0000000010: n273 = dsty;
      10'b0000000001: n273 = dsty;
      default: n273 = 9'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n275 = widt;
      10'b0100000000: n275 = widt;
      10'b0010000000: n275 = widt;
      10'b0001000000: n275 = widt;
      10'b0000100000: n275 = widt;
      10'b0000010000: n275 = widt;
      10'b0000001000: n275 = n141;
      10'b0000000100: n275 = widt;
      10'b0000000010: n275 = widt;
      10'b0000000001: n275 = widt;
      default: n275 = 11'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n277 = heig;
      10'b0100000000: n277 = heig;
      10'b0010000000: n277 = heig;
      10'b0001000000: n277 = heig;
      10'b0000100000: n277 = heig;
      10'b0000010000: n277 = heig;
      10'b0000001000: n277 = n142;
      10'b0000000100: n277 = heig;
      10'b0000000010: n277 = heig;
      10'b0000000001: n277 = heig;
      default: n277 = 10'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n279 = dir;
      10'b0100000000: n279 = dir;
      10'b0010000000: n279 = dir;
      10'b0001000000: n279 = dir;
      10'b0000100000: n279 = dir;
      10'b0000010000: n279 = dir;
      10'b0000001000: n279 = n118;
      10'b0000000100: n279 = dir;
      10'b0000000010: n279 = dir;
      10'b0000000001: n279 = dir;
      default: n279 = 1'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n281 = n209;
      10'b0100000000: n281 = n184;
      10'b0010000000: n281 = xsrc;
      10'b0001000000: n281 = xsrc;
      10'b0000100000: n281 = n161;
      10'b0000010000: n281 = xsrc;
      10'b0000001000: n281 = xsrc;
      10'b0000000100: n281 = xsrc;
      10'b0000000010: n281 = xsrc;
      10'b0000000001: n281 = xsrc;
      default: n281 = 10'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n283 = n210;
      10'b0100000000: n283 = xdst;
      10'b0010000000: n283 = xdst;
      10'b0001000000: n283 = xdst;
      10'b0000100000: n283 = n162;
      10'b0000010000: n283 = xdst;
      10'b0000001000: n283 = xdst;
      10'b0000000100: n283 = xdst;
      10'b0000000010: n283 = xdst;
      10'b0000000001: n283 = xdst;
      default: n283 = 10'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n286 = n212;
      10'b0100000000: n286 = xcnt;
      10'b0010000000: n286 = xcnt;
      10'b0001000000: n286 = xcnt;
      10'b0000100000: n286 = 11'b00000000000;
      10'b0000010000: n286 = xcnt;
      10'b0000001000: n286 = xcnt;
      10'b0000000100: n286 = xcnt;
      10'b0000000010: n286 = xcnt;
      10'b0000000001: n286 = xcnt;
      default: n286 = 11'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n289 = n236;
      10'b0100000000: n289 = ycnt;
      10'b0010000000: n289 = ycnt;
      10'b0001000000: n289 = ycnt;
      10'b0000100000: n289 = ycnt;
      10'b0000010000: n289 = ycnt;
      10'b0000001000: n289 = ycnt;
      10'b0000000100: n289 = ycnt;
      10'b0000000010: n289 = ycnt;
      10'b0000000001: n289 = 10'b0000000000;
      default: n289 = 10'bX;
    endcase
  always @*
    case (n239)
      10'b1000000000: n291 = n79;
      10'b0100000000: n291 = n79;
      10'b0010000000: n291 = n79;
      10'b0001000000: n291 = n79;
      10'b0000100000: n291 = n166;
      10'b0000010000: n291 = n79;
      10'b0000001000: n291 = n79;
      10'b0000000100: n291 = n79;
      10'b0000000010: n291 = n79;
      10'b0000000001: n291 = n79;
      default: n291 = 7'bX;
    endcase
  assign n296 = ce ? n242 : n359;
  assign n297 = ce ? n246 : n360;
  assign n298 = {n253, n250};
  assign n299 = ce ? n298 : n361;
  assign n300 = ce ? n258 : n362;
  assign n301 = ce ? n262 : n363;
  assign n302 = ce ? n265 : n73;
  assign n303 = ce ? n267 : srcx;
  assign n304 = ce ? n269 : srcy;
  assign n305 = ce ? n271 : dstx;
  assign n306 = ce ? n273 : dsty;
  assign n307 = ce ? n275 : widt;
  assign n308 = ce ? n277 : heig;
  assign n309 = ce ? n279 : dir;
  assign n310 = ce ? n281 : xsrc;
  assign n311 = ce ? n283 : xdst;
  assign n312 = ce ? n286 : xcnt;
  assign n313 = ce ? n289 : ycnt;
  assign n314 = ce ? n291 : drawtiming;
  assign n317 = reset ? n359 : n296;
  assign n318 = reset ? n360 : n297;
  assign n319 = reset ? n361 : n299;
  assign n320 = reset ? n362 : n300;
  assign n321 = reset ? n363 : n301;
  assign n323 = reset ? 4'b0000 : n302;
  assign n324 = reset ? srcx : n303;
  assign n325 = reset ? srcy : n304;
  assign n326 = reset ? dstx : n305;
  assign n327 = reset ? dsty : n306;
  assign n328 = reset ? widt : n307;
  assign n329 = reset ? heig : n308;
  assign n330 = reset ? dir : n309;
  assign n331 = reset ? xsrc : n310;
  assign n332 = reset ? xdst : n311;
  assign n333 = reset ? xcnt : n312;
  assign n334 = reset ? ycnt : n313;
  assign n335 = reset ? drawtiming : n314;
  always @(posedge clk2x)
    n359 <= n317;
  initial
    n359 = 1'b0;
  always @(posedge clk2x)
    n360 <= n318;
  initial
    n360 = 1'b0;
  always @(posedge clk2x)
    n361 <= n319;
  always @(posedge clk2x)
    n362 <= n320;
  always @(posedge clk2x)
    n363 <= n321;
  always @(posedge clk2x)
    n364 <= n323;
  initial
    n364 = 4'b0000;
  always @(posedge clk2x)
    n365 <= n324;
  always @(posedge clk2x)
    n366 <= n325;
  always @(posedge clk2x)
    n367 <= n326;
  always @(posedge clk2x)
    n368 <= n327;
  always @(posedge clk2x)
    n369 <= n328;
  always @(posedge clk2x)
    n370 <= n329;
  always @(posedge clk2x)
    n371 <= n330;
  always @(posedge clk2x)
    n372 <= n331;
  always @(posedge clk2x)
    n373 <= n332;
  always @(posedge clk2x)
    n374 <= n333;
  always @(posedge clk2x)
    n375 <= n334;
  always @(posedge clk2x)
    n376 <= n335;
endmodule
`default_nettype wire
