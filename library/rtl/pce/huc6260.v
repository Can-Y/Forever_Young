// SPDX-License-Identifier: GPL-2.0-or-later
// HuCard port of MiSTer-devel/TurboGrafx16_MiSTer. See NOTICE.md.
// GHDL 6 one-time lowering, export baseline. No runtime HDL translator.
module huc6260
  (input  CLK,
   input  RESET_N,
   input  [2:0] A,
   input  CE_N,
   input  WR_N,
   input  RD_N,
   input  [7:0] DI,
   output [7:0] DO,
   input  [8:0] COLNO,
   output CLKEN,
   output CLKEN_F,
   output HSYNC_F,
   output HSYNC_R,
   output VSYNC_F,
   output VSYNC_R,
   output CLKEN_FS,
   input  RVBL,
   input  [1:0] GRID_EN,
   input  BORDER_EN,
   input  BORDER,
   input  [1:0] GRID,
   output [2:0] R,
   output [2:0] G,
   output [2:0] B,
   output BW,
   output VS_N,
   output HS_N,
   output HBL,
   output VBL);
  wire [2:0] prev_a;
  wire [1:0] ctrl;
  wire [7:0] cr;
  wire [1:0] dotclock;
  wire [8:0] ram_a;
  wire [8:0] ram_di;
  reg ram_we;
  wire [8:0] ram_do;
  wire [2:0] r_ff;
  wire [2:0] g_ff;
  wire [2:0] b_ff;
  reg ce_n_ff;
  reg [8:0] pal_clear;
  wire [8:0] pal_addr;
  wire [8:0] pal_data;
  wire [8:0] color;
  wire [31:0] top_bl_lines;
  wire [31:0] disp_lines;
  reg [31:0] end_line;
  wire [31:0] hsync_start_pos;
  wire [31:0] hsync_end_pos;
  wire [11:0] h_cnt;
  wire [9:0] v_cnt;
  wire hbl_ff;
  wire hbl_ff2;
  wire vbl_ff;
  wire vbl_ff2;
  wire [2:0] clken_cnt;
  wire [2:0] clken_fs_cnt;
  wire clken_ff;
  wire clken_ff_f;
  wire multires_ff;
  wire multires;
  wire [31:0] n21;
  wire [31:0] n24;
  wire [8:0] n28;
  wire [8:0] n30;
  wire [8:0] n31;
  wire [7:0] n33;
  wire n35;
  wire [8:0] n36;
  localparam n38 = 1'b1;
  wire n39;
  wire n40;
  localparam n42 = 1'b1;
  localparam [8:0] n43 = 9'b000000000;
  localparam n44 = 1'b1;
  localparam n45 = 1'b0;
  localparam n47 = 1'b1;
  wire n51;
  wire n52;
  wire n53;
  wire n54;
  wire n56;
  wire n58;
  wire n59;
  wire n61;
  wire n62;
  wire [8:0] n63;
  wire n65;
  wire n66;
  wire [7:0] n67;
  wire [8:0] n68;
  wire n70;
  wire [4:0] n71;
  reg [1:0] n74;
  reg [7:0] n76;
  wire [7:0] n77;
  reg [7:0] n78;
  wire n79;
  reg n80;
  reg [8:0] n81;
  reg n85;
  wire n86;
  wire n87;
  wire n88;
  wire [7:0] n89;
  wire n91;
  wire n92;
  wire [7:0] n94;
  wire n96;
  wire [1:0] n97;
  reg [7:0] n99;
  reg [1:0] n103;
  wire [7:0] n105;
  wire [2:0] n106;
  wire [1:0] n107;
  wire [7:0] n108;
  wire [2:0] n109;
  wire [1:0] n110;
  wire [7:0] n111;
  wire [8:0] n112;
  wire [8:0] n113;
  wire [8:0] n114;
  wire n116;
  wire n119;
  wire [8:0] n121;
  wire n123;
  wire n124;
  wire n125;
  wire n126;
  wire n127;
  wire n128;
  wire n129;
  wire n130;
  wire [1:0] n133;
  wire n136;
  wire [2:0] n137;
  reg [7:0] n138;
  reg [2:0] n139;
  reg [1:0] n141;
  reg [7:0] n142;
  reg [8:0] n143;
  reg [8:0] n144;
  reg n147;
  wire [7:0] n148;
  wire [2:0] n150;
  wire [1:0] n152;
  wire [7:0] n154;
  wire [8:0] n156;
  wire [8:0] n158;
  wire n160;
  wire n171;
  wire [11:0] n174;
  wire [2:0] n176;
  wire n178;
  wire n180;
  wire n181;
  wire n183;
  wire n184;
  wire n186;
  wire n188;
  wire n189;
  wire n190;
  wire n192;
  wire n193;
  wire n195;
  wire n196;
  wire [2:0] n198;
  wire n201;
  wire [2:0] n203;
  wire n205;
  wire [2:0] n207;
  wire n209;
  wire n212;
  wire n214;
  wire n215;
  wire n217;
  wire n219;
  wire n220;
  wire n221;
  wire n223;
  wire n224;
  wire n226;
  wire n228;
  wire n230;
  wire n232;
  wire [9:0] n234;
  wire [31:0] n236;
  wire [9:0] n237;
  wire n238;
  wire n239;
  wire [31:0] n242;
  wire [9:0] n245;
  wire n246;
  wire [1:0] n247;
  wire [9:0] n248;
  wire n249;
  wire [31:0] n250;
  wire [9:0] n251;
  wire n252;
  wire n253;
  wire [1:0] n254;
  wire n255;
  wire n256;
  wire n258;
  wire [31:0] n259;
  wire [9:0] n260;
  wire n261;
  wire n263;
  wire n267;
  wire [11:0] n269;
  wire [2:0] n272;
  wire n274;
  wire n276;
  wire n306;
  wire [31:0] n307;
  wire n310;
  wire [31:0] n311;
  wire n315;
  wire [31:0] n316;
  wire n319;
  wire [31:0] n320;
  wire [11:0] n325;
  wire n326;
  wire n329;
  wire [31:0] n332;
  wire [11:0] n333;
  wire n334;
  wire n336;
  wire n337;
  wire n339;
  wire [11:0] n340;
  wire n341;
  wire n344;
  wire [31:0] n347;
  wire [9:0] n348;
  wire n349;
  wire n351;
  wire n352;
  wire n355;
  wire n358;
  wire n360;
  wire n361;
  wire n364;
  wire n373;
  wire [2:0] n376;
  wire n377;
  wire n378;
  wire n380;
  wire n381;
  wire n383;
  wire n384;
  wire n386;
  wire n388;
  wire n389;
  wire n391;
  wire n392;
  wire n394;
  wire n396;
  wire n397;
  wire n400;
  wire [2:0] n402;
  wire n404;
  wire [2:0] n406;
  wire n408;
  wire [2:0] n411;
  wire n413;
  wire n415;
  wire [2:0] n417;
  wire n429;
  wire n431;
  wire n433;
  wire n435;
  wire n437;
  wire n439;
  wire n441;
  wire n443;
  wire n451;
  wire n453;
  wire n455;
  wire n457;
  wire [9:0] n458;
  wire n459;
  wire n461;
  wire [31:0] n462;
  wire [9:0] n463;
  wire n464;
  wire n466;
  wire n473;
  wire n474;
  wire n475;
  wire n476;
  wire n477;
  wire n478;
  wire n479;
  wire n480;
  wire n481;
  wire n482;
  wire n483;
  wire [2:0] n484;
  wire [2:0] n485;
  wire [2:0] n486;
  wire [2:0] n487;
  wire [2:0] n488;
  wire [2:0] n489;
  wire [2:0] n491;
  wire [2:0] n493;
  wire [2:0] n495;
  wire [2:0] n496;
  wire [2:0] n497;
  wire [2:0] n498;
  wire [2:0] n499;
  wire [2:0] n500;
  wire [2:0] n501;
  wire [2:0] n502;
  wire [2:0] n503;
  wire [2:0] n504;
  wire n506;
  wire [2:0] n507;
  wire [2:0] n508;
  wire [2:0] n509;
  wire [2:0] n510;
  wire [2:0] n511;
  wire [2:0] n512;
  wire n514;
  wire [2:0] n516;
  wire [2:0] n518;
  wire [2:0] n520;
  wire [2:0] n522;
  wire [2:0] n524;
  wire [2:0] n526;
  wire n528;
  reg [7:0] n552;
  reg n553;
  reg n554;
  reg n555;
  reg n556;
  reg n557;
  wire [2:0] n558;
  reg [2:0] n559;
  wire [2:0] n560;
  reg [2:0] n561;
  wire [2:0] n562;
  reg [2:0] n563;
  wire n564;
  reg n565;
  reg n566;
  reg n567;
  wire n568;
  reg n569;
  wire n570;
  reg n571;
  reg [2:0] n572;
  reg [1:0] n573;
  reg [7:0] n574;
  wire n575;
  wire n576;
  wire [1:0] n577;
  reg [1:0] n578;
  reg [8:0] n579;
  reg [8:0] n580;
  reg n581;
  wire [2:0] n582;
  reg [2:0] n583;
  wire [2:0] n584;
  reg [2:0] n585;
  wire [2:0] n586;
  reg [2:0] n587;
  wire n588;
  reg n589;
  reg [8:0] n590;
  wire n591;
  wire n592;
  wire [31:0] n593;
  reg [31:0] n594;
  reg [11:0] n595;
  wire [9:0] n596;
  reg [9:0] n597;
  reg n598;
  wire n599;
  reg n600;
  reg n601;
  wire n602;
  reg n603;
  reg [2:0] n604;
  reg [2:0] n605;
  reg n606;
  wire n607;
  wire n608;
  reg n609;
  wire n610;
  reg n611;
  wire n612;
  wire n613;
  wire n614;
  reg n615;
  assign DO = n552; //(module output)
  assign CLKEN = clken_ff; //(module output)
  assign CLKEN_F = clken_ff_f; //(module output)
  assign HSYNC_F = n553; //(module output)
  assign HSYNC_R = n554; //(module output)
  assign VSYNC_F = n555; //(module output)
  assign VSYNC_R = n556; //(module output)
  assign CLKEN_FS = n557; //(module output)
  assign R = n559; //(module output)
  assign G = n561; //(module output)
  assign B = n563; //(module output)
  assign BW = n565; //(module output)
  assign VS_N = n566; //(module output)
  assign HS_N = n567; //(module output)
  assign HBL = n569; //(module output)
  assign VBL = n571; //(module output)
  assign prev_a = n572; // (signal)
  assign ctrl = n573; // (signal)
  assign cr = n574; // (signal)
  assign dotclock = n578; // (signal)
  assign ram_a = n579; // (signal)
  assign ram_di = n580; // (signal)
  always @*
    ram_we = n581; // (isignal)
  initial
    ram_we = 1'b0;
  assign r_ff = n583; // (signal)
  assign g_ff = n585; // (signal)
  assign b_ff = n587; // (signal)
  always @*
    ce_n_ff = n589; // (isignal)
  initial
    ce_n_ff = 1'b1;
  always @*
    pal_clear = n590; // (isignal)
  initial
    pal_clear = 9'b000000000;
  assign pal_addr = n30; // (signal)
  assign pal_data = n31; // (signal)
  assign top_bl_lines = n21; // (signal)
  assign disp_lines = n24; // (signal)
  always @*
    end_line = n594; // (isignal)
  initial
    end_line = 32'b00000000000000000000000100000111;
  assign hsync_start_pos = n307; // (signal)
  assign hsync_end_pos = n316; // (signal)
  assign h_cnt = n595; // (signal)
  assign v_cnt = n597; // (signal)
  assign hbl_ff = n598; // (signal)
  assign hbl_ff2 = n600; // (signal)
  assign vbl_ff = n601; // (signal)
  assign vbl_ff2 = n603; // (signal)
  assign clken_cnt = n604; // (signal)
  assign clken_fs_cnt = n605; // (signal)
  assign clken_ff = n606; // (signal)
  assign clken_ff_f = n609; // (signal)
  assign multires_ff = n611; // (signal)
  assign multires = n615; // (signal)
  assign n21 = RVBL ? 32'b00000000000000000000000000010011 : 32'b00000000000000000000000000010111;
  assign n24 = RVBL ? 32'b00000000000000000000000011110010 : 32'b00000000000000000000000011100111;
  assign n28 = pal_clear + 9'b000000001;
  assign n30 = RESET_N ? ram_a : pal_clear;
  assign n31 = RESET_N ? ram_di : n36;
  assign n33 = pal_clear[7:0]; // extract
  assign n35 = n33 == 8'b11111111;
  assign n36 = n35 ? 9'b111111111 : 9'b000000000;
  pce_dpram #(.AW(9),.DW(9),.PALETTE(1)) ram (
    .clock(CLK),
    .address_a(pal_addr),
    .data_a(pal_data),
    .enable_a(1'b1),
    .wren_a(n40),
    .cs_a(1'b1),
    .address_b(COLNO),
    .data_b(9'b000000000),
    .enable_b(1'b1),
    .wren_b(1'b0),
    .cs_b(1'b1),
    .q_a(ram_do),
    .q_b(color));
  assign n39 = ~RESET_N;
  assign n40 = ram_we | n39;
  assign n51 = ~RESET_N;
  assign n52 = ~CE_N;
  assign n53 = ~WR_N;
  assign n54 = n53 & n52;
  assign n56 = A == 3'b000;
  assign n58 = A == 3'b010;
  assign n59 = DI[0]; // extract
  assign n61 = A == 3'b011;
  assign n62 = ram_do[8]; // extract
  assign n63 = {n62, DI};
  assign n65 = A == 3'b100;
  assign n66 = DI[0]; // extract
  assign n67 = ram_do[7:0]; // extract
  assign n68 = {n66, n67};
  assign n70 = A == 3'b101;
  assign n71 = {n70, n65, n61, n58, n56};
  always @*
    case (n71)
      5'b10000: n74 = 2'b10;
      5'b01000: n74 = 2'b01;
      5'b00100: n74 = 2'b01;
      5'b00010: n74 = 2'b01;
      5'b00001: n74 = 2'b01;
      default: n74 = 2'b01;
    endcase
  always @*
    case (n71)
      5'b10000: n76 = cr;
      5'b01000: n76 = cr;
      5'b00100: n76 = cr;
      5'b00010: n76 = cr;
      5'b00001: n76 = DI;
      default: n76 = cr;
    endcase
  assign n77 = ram_a[7:0]; // extract
  always @*
    case (n71)
      5'b10000: n78 = n77;
      5'b01000: n78 = n77;
      5'b00100: n78 = n77;
      5'b00010: n78 = DI;
      5'b00001: n78 = n77;
      default: n78 = n77;
    endcase
  assign n79 = ram_a[8]; // extract
  always @*
    case (n71)
      5'b10000: n80 = n79;
      5'b01000: n80 = n79;
      5'b00100: n80 = n59;
      5'b00010: n80 = n79;
      5'b00001: n80 = n79;
      default: n80 = n79;
    endcase
  always @*
    case (n71)
      5'b10000: n81 = n68;
      5'b01000: n81 = n63;
      5'b00100: n81 = ram_di;
      5'b00010: n81 = ram_di;
      5'b00001: n81 = ram_di;
      default: n81 = ram_di;
    endcase
  always @*
    case (n71)
      5'b10000: n85 = 1'b1;
      5'b01000: n85 = 1'b1;
      5'b00100: n85 = 1'b0;
      5'b00010: n85 = 1'b0;
      5'b00001: n85 = 1'b0;
      default: n85 = 1'b0;
    endcase
  assign n86 = ~CE_N;
  assign n87 = ~RD_N;
  assign n88 = n87 & n86;
  assign n89 = ram_do[7:0]; // extract
  assign n91 = A == 3'b100;
  assign n92 = ram_do[8]; // extract
  assign n94 = {7'b1111111, n92};
  assign n96 = A == 3'b101;
  assign n97 = {n96, n91};
  always @*
    case (n97)
      2'b10: n99 = n94;
      2'b01: n99 = n89;
      default: n99 = 8'b11111111;
    endcase
  always @*
    case (n97)
      2'b10: n103 = 2'b10;
      2'b01: n103 = 2'b01;
      default: n103 = 2'b01;
    endcase
  assign n105 = n88 ? n99 : n552;
  assign n106 = n88 ? A : prev_a;
  assign n107 = n88 ? n103 : ctrl;
  assign n108 = n54 ? n552 : n105;
  assign n109 = n54 ? A : n106;
  assign n110 = n54 ? n74 : n107;
  assign n111 = n54 ? n76 : cr;
  assign n112 = {n80, n78};
  assign n113 = n54 ? n112 : ram_a;
  assign n114 = n54 ? n81 : ram_di;
  assign n116 = n54 ? n85 : 1'b0;
  assign n119 = ctrl == 2'b00;
  assign n121 = ram_a + 9'b000000001;
  assign n123 = ctrl == 2'b10;
  assign n124 = ~CE_N;
  assign n125 = ~WR_N;
  assign n126 = ~RD_N;
  assign n127 = n125 | n126;
  assign n128 = n127 & n124;
  assign n129 = prev_a == A;
  assign n130 = n129 & n128;
  assign n133 = n130 ? 2'b01 : 2'b00;
  assign n136 = ctrl == 2'b01;
  assign n137 = {n136, n123, n119};
  always @*
    case (n137)
      3'b100: n138 = n552;
      3'b010: n138 = n552;
      3'b001: n138 = n108;
      default: n138 = n552;
    endcase
  always @*
    case (n137)
      3'b100: n139 = prev_a;
      3'b010: n139 = prev_a;
      3'b001: n139 = n109;
      default: n139 = prev_a;
    endcase
  always @*
    case (n137)
      3'b100: n141 = n133;
      3'b010: n141 = 2'b01;
      3'b001: n141 = n110;
      default: n141 = ctrl;
    endcase
  always @*
    case (n137)
      3'b100: n142 = cr;
      3'b010: n142 = cr;
      3'b001: n142 = n111;
      default: n142 = cr;
    endcase
  always @*
    case (n137)
      3'b100: n143 = ram_a;
      3'b010: n143 = n121;
      3'b001: n143 = n113;
      default: n143 = ram_a;
    endcase
  always @*
    case (n137)
      3'b100: n144 = ram_di;
      3'b010: n144 = ram_di;
      3'b001: n144 = n114;
      default: n144 = ram_di;
    endcase
  always @*
    case (n137)
      3'b100: n147 = 1'b0;
      3'b010: n147 = 1'b0;
      3'b001: n147 = n116;
      default: n147 = ram_we;
    endcase
  assign n148 = n51 ? n552 : n138;
  assign n150 = n51 ? 3'b000 : n139;
  assign n152 = n51 ? 2'b00 : n141;
  assign n154 = n51 ? 8'b00000000 : n142;
  assign n156 = n51 ? 9'b000000000 : n143;
  assign n158 = n51 ? 9'b000000000 : n144;
  assign n160 = n51 ? 1'b0 : n147;
  assign n171 = ~RESET_N;
  assign n174 = h_cnt + 12'b000000000001;
  assign n176 = clken_cnt + 3'b001;
  assign n178 = dotclock == 2'b00;
  assign n180 = clken_cnt == 3'b111;
  assign n181 = n180 & n178;
  assign n183 = $unsigned(h_cnt) < $unsigned(12'b101010100111);
  assign n184 = n183 & n181;
  assign n186 = dotclock == 2'b01;
  assign n188 = clken_cnt == 3'b101;
  assign n189 = n188 & n186;
  assign n190 = dotclock[1]; // extract
  assign n192 = clken_cnt == 3'b011;
  assign n193 = n192 & n190;
  assign n195 = $unsigned(h_cnt) < $unsigned(12'b101010100111);
  assign n196 = n195 & n193;
  assign n198 = n196 ? 3'b000 : n176;
  assign n201 = n196 ? 1'b1 : 1'b0;
  assign n203 = n189 ? 3'b000 : n198;
  assign n205 = n189 ? 1'b1 : n201;
  assign n207 = n184 ? 3'b000 : n203;
  assign n209 = n184 ? 1'b1 : n205;
  assign n212 = dotclock == 2'b00;
  assign n214 = clken_cnt == 3'b011;
  assign n215 = n214 & n212;
  assign n217 = dotclock == 2'b01;
  assign n219 = clken_cnt == 3'b010;
  assign n220 = n219 & n217;
  assign n221 = dotclock[1]; // extract
  assign n223 = clken_cnt == 3'b001;
  assign n224 = n223 & n221;
  assign n226 = n224 ? 1'b1 : clken_ff_f;
  assign n228 = n220 ? 1'b1 : n226;
  assign n230 = n215 ? 1'b1 : n228;
  assign n232 = h_cnt == 12'b101010101001;
  assign n234 = v_cnt + 10'b0000000001;
  assign n236 = end_line - 32'b00000000000000000000000000000001;
  assign n237 = n236[9:0];  // trunc
  assign n238 = $unsigned(v_cnt) >= $unsigned(n237);
  assign n239 = cr[2]; // extract
  assign n242 = n239 ? 32'b00000000000000000000000100000111 : 32'b00000000000000000000000100000110;
  assign n245 = n238 ? 10'b0000000000 : n234;
  assign n246 = cr[7]; // extract
  assign n247 = cr[1:0]; // extract
  assign n248 = top_bl_lines[9:0];  // trunc
  assign n249 = $unsigned(v_cnt) >= $unsigned(n248);
  assign n250 = top_bl_lines + disp_lines;
  assign n251 = n250[9:0];  // trunc
  assign n252 = $unsigned(v_cnt) < $unsigned(n251);
  assign n253 = n252 & n249;
  assign n254 = cr[1:0]; // extract
  assign n255 = dotclock != n254;
  assign n256 = n255 & n253;
  assign n258 = n256 ? 1'b1 : multires_ff;
  assign n259 = top_bl_lines + disp_lines;
  assign n260 = n259[9:0];  // trunc
  assign n261 = v_cnt == n260;
  assign n263 = n261 ? 1'b0 : n258;
  assign n267 = n238 & n232;
  assign n269 = n232 ? 12'b000000000000 : n174;
  assign n272 = n232 ? 3'b000 : n207;
  assign n274 = n232 ? 1'b1 : n209;
  assign n276 = n261 & n232;
  assign n306 = dotclock == 2'b00;
  assign n307 = n306 ? 32'b00000000000000000000000000000111 : n311;
  assign n310 = dotclock == 2'b01;
  assign n311 = n310 ? 32'b00000000000000000000101010100011 : 32'b00000000000000000000101010001111;
  assign n315 = dotclock == 2'b00;
  assign n316 = n315 ? 32'b00000000000000000000000111010111 : n320;
  assign n319 = dotclock == 2'b01;
  assign n320 = n319 ? 32'b00000000000000000000000111001101 : 32'b00000000000000000000000110111001;
  assign n325 = hsync_start_pos[11:0];  // trunc
  assign n326 = h_cnt == n325;
  assign n329 = n326 ? 1'b1 : 1'b0;
  assign n332 = hsync_start_pos + 32'b00000000000000000000000000000001;
  assign n333 = n332[11:0];  // trunc
  assign n334 = h_cnt == n333;
  assign n336 = dotclock == 2'b01;
  assign n337 = n336 & n334;
  assign n339 = n337 ? 1'b1 : n329;
  assign n340 = hsync_end_pos[11:0];  // trunc
  assign n341 = h_cnt == n340;
  assign n344 = n341 ? 1'b1 : 1'b0;
  assign n347 = end_line - 32'b00000000000000000000000000000001;
  assign n348 = n347[9:0];  // trunc
  assign n349 = v_cnt == n348;
  assign n351 = h_cnt == 12'b101010101001;
  assign n352 = n351 & n349;
  assign n355 = n352 ? 1'b1 : 1'b0;
  assign n358 = v_cnt == 10'b0000000010;
  assign n360 = h_cnt == 12'b101010101001;
  assign n361 = n360 & n358;
  assign n364 = n361 ? 1'b1 : 1'b0;
  assign n373 = ~RESET_N;
  assign n376 = clken_fs_cnt + 3'b001;
  assign n377 = dotclock[1]; // extract
  assign n378 = multires | n377;
  assign n380 = clken_fs_cnt == 3'b011;
  assign n381 = n380 & n378;
  assign n383 = $unsigned(h_cnt) < $unsigned(12'b101010100111);
  assign n384 = n383 & n381;
  assign n386 = dotclock == 2'b00;
  assign n388 = clken_fs_cnt == 3'b111;
  assign n389 = n388 & n386;
  assign n391 = $unsigned(h_cnt) < $unsigned(12'b101010100111);
  assign n392 = n391 & n389;
  assign n394 = dotclock == 2'b01;
  assign n396 = clken_fs_cnt == 3'b101;
  assign n397 = n396 & n394;
  assign n400 = n397 ? 1'b1 : 1'b0;
  assign n402 = n397 ? 3'b000 : n376;
  assign n404 = n392 ? 1'b1 : n400;
  assign n406 = n392 ? 3'b000 : n402;
  assign n408 = n384 ? 1'b1 : n404;
  assign n411 = n384 ? 3'b000 : n406;
  assign n413 = h_cnt == 12'b101010101001;
  assign n415 = n413 ? 1'b1 : n408;
  assign n417 = n413 ? 3'b000 : n411;
  assign n429 = h_cnt == 12'b000000101110;
  assign n431 = n429 ? 1'b0 : n567;
  assign n433 = h_cnt == 12'b000011101110;
  assign n435 = n433 ? 1'b1 : n431;
  assign n437 = v_cnt == 10'b0000000000;
  assign n439 = n437 ? 1'b0 : n566;
  assign n441 = v_cnt == 10'b0000000011;
  assign n443 = n441 ? 1'b1 : n439;
  assign n451 = h_cnt == 12'b000111001000;
  assign n453 = n451 ? 1'b0 : hbl_ff;
  assign n455 = h_cnt == 12'b101000111000;
  assign n457 = n455 ? 1'b1 : n453;
  assign n458 = top_bl_lines[9:0];  // trunc
  assign n459 = v_cnt == n458;
  assign n461 = n459 ? 1'b0 : vbl_ff;
  assign n462 = top_bl_lines + disp_lines;
  assign n463 = n462[9:0];  // trunc
  assign n464 = v_cnt == n463;
  assign n466 = n464 ? 1'b1 : n461;
  assign n473 = ~BORDER_EN;
  assign n474 = n473 & BORDER;
  assign n475 = ~CE_N;
  assign n476 = ~ce_n_ff;
  assign n477 = GRID[0]; // extract
  assign n478 = GRID_EN[0]; // extract
  assign n479 = n478 & n477;
  assign n480 = GRID[1]; // extract
  assign n481 = GRID_EN[1]; // extract
  assign n482 = n481 & n480;
  assign n483 = n479 | n482;
  assign n484 = color[8:6]; // extract
  assign n485 = color[5:3]; // extract
  assign n486 = color[2:0]; // extract
  assign n487 = color[8:6]; // extract
  assign n488 = color[5:3]; // extract
  assign n489 = color[2:0]; // extract
  assign n491 = n483 ? 3'b111 : n485;
  assign n493 = n483 ? 3'b111 : n484;
  assign n495 = n483 ? 3'b111 : n486;
  assign n496 = n483 ? r_ff : n488;
  assign n497 = n483 ? g_ff : n487;
  assign n498 = n483 ? b_ff : n489;
  assign n499 = n476 ? r_ff : n491;
  assign n500 = n476 ? g_ff : n493;
  assign n501 = n476 ? b_ff : n495;
  assign n502 = n476 ? r_ff : n496;
  assign n503 = n476 ? g_ff : n497;
  assign n504 = n476 ? b_ff : n498;
  assign n506 = n476 ? 1'b1 : ce_n_ff;
  assign n507 = n475 ? r_ff : n499;
  assign n508 = n475 ? g_ff : n500;
  assign n509 = n475 ? b_ff : n501;
  assign n510 = n475 ? r_ff : n502;
  assign n511 = n475 ? g_ff : n503;
  assign n512 = n475 ? b_ff : n504;
  assign n514 = n475 ? 1'b0 : n506;
  assign n516 = n474 ? 3'b000 : n507;
  assign n518 = n474 ? 3'b000 : n508;
  assign n520 = n474 ? 3'b000 : n509;
  assign n522 = n474 ? 3'b000 : n510;
  assign n524 = n474 ? 3'b000 : n511;
  assign n526 = n474 ? 3'b000 : n512;
  assign n528 = n474 ? 1'b1 : n514;
  always @(posedge CLK)
    n552 <= n148;
  always @(posedge CLK)
    n553 <= n339;
  always @(posedge CLK)
    n554 <= n344;
  always @(posedge CLK)
    n555 <= n355;
  always @(posedge CLK)
    n556 <= n364;
  always @(posedge CLK or posedge n373)
    if (n373)
      n557 <= 1'b0;
    else
      n557 <= n415;
  assign n558 = clken_ff ? n516 : n559;
  always @(posedge CLK)
    n559 <= n558;
  assign n560 = clken_ff ? n518 : n561;
  always @(posedge CLK)
    n561 <= n560;
  assign n562 = clken_ff ? n520 : n563;
  always @(posedge CLK)
    n563 <= n562;
  assign n564 = n232 ? n246 : n565;
  always @(posedge CLK or posedge n171)
    if (n171)
      n565 <= 1'b0;
    else
      n565 <= n564;
  always @(posedge CLK)
    n566 <= n443;
  always @(posedge CLK)
    n567 <= n435;
  assign n568 = clken_ff ? hbl_ff2 : n569;
  always @(posedge CLK)
    n569 <= n568;
  assign n570 = clken_ff ? vbl_ff2 : n571;
  always @(posedge CLK)
    n571 <= n570;
  always @(posedge CLK)
    n572 <= n150;
  always @(posedge CLK)
    n573 <= n152;
  always @(posedge CLK)
    n574 <= n154;
  assign n575 = ~n171;
  assign n576 = n232 & n575;
  assign n577 = n576 ? n247 : dotclock;
  always @(posedge CLK)
    n578 <= RESET_N ? n577 : 2'b00; // Known VCE timing from the first line.
  always @(posedge CLK)
    n579 <= n156;
  always @(posedge CLK)
    n580 <= n158;
  always @(posedge CLK)
    n581 <= n160;
  initial
    n581 = 1'b0;
  assign n582 = clken_ff ? n522 : r_ff;
  always @(posedge CLK)
    n583 <= n582;
  assign n584 = clken_ff ? n524 : g_ff;
  always @(posedge CLK)
    n585 <= n584;
  assign n586 = clken_ff ? n526 : b_ff;
  always @(posedge CLK)
    n587 <= n586;
  assign n588 = clken_ff ? n528 : ce_n_ff;
  always @(posedge CLK)
    n589 <= n588;
  initial
    n589 = 1'b1;
  always @(posedge CLK)
    n590 <= n28;
  initial
    n590 = 9'b000000000;
  assign n591 = ~n171;
  assign n592 = n267 & n591;
  assign n593 = n592 ? n242 : end_line;
  always @(posedge CLK)
    n594 <= n593;
  initial
    n594 = 32'b00000000000000000000000100000111;
  always @(posedge CLK or posedge n171)
    if (n171)
      n595 <= 12'b000000000000;
    else
      n595 <= n269;
  assign n596 = n232 ? n245 : v_cnt;
  always @(posedge CLK or posedge n171)
    if (n171)
      n597 <= 10'b0000000000;
    else
      n597 <= n596;
  always @(posedge CLK)
    n598 <= n457;
  assign n599 = clken_ff ? hbl_ff : hbl_ff2;
  always @(posedge CLK)
    n600 <= n599;
  always @(posedge CLK)
    n601 <= n466;
  assign n602 = clken_ff ? vbl_ff : vbl_ff2;
  always @(posedge CLK)
    n603 <= n602;
  always @(posedge CLK or posedge n171)
    if (n171)
      n604 <= 3'b000;
    else
      n604 <= n272;
  always @(posedge CLK or posedge n373)
    if (n373)
      n605 <= 3'b000;
    else
      n605 <= n417;
  always @(posedge CLK or posedge n171)
    if (n171)
      n606 <= 1'b0;
    else
      n606 <= n274;
  assign n607 = ~n171;
  assign n608 = n607 ? n230 : clken_ff_f;
  always @(posedge CLK)
    n609 <= RESET_N ? n608 : 1'b0; // Known VCE timing from the first line.
  assign n610 = n232 ? n263 : multires_ff;
  always @(posedge CLK or posedge n171)
    if (n171)
      n611 <= 1'b0;
    else
      n611 <= n610;
  assign n612 = ~n171;
  assign n613 = n276 & n612;
  assign n614 = n613 ? multires_ff : multires;
  always @(posedge CLK)
    n615 <= n614;
endmodule

