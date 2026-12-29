`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_drawer_mode345_Barch
  (input  clk100,
   input  [2:0] bg_mode,
   input  line_trigger,
   input  drawline,
   output busy,
   input  second_frame,
   input  mosaic,
   input  [3:0] mosaic_h_size,
   input  [27:0] refx,
   input  [27:0] refy,
   input  [27:0] refx_mosaic,
   input  [27:0] refy_mosaic,
   input  [15:0] dx,
   input  [15:0] dy,
   output pixel_we,
   output [15:0] pixeldata,
   output [7:0] pixel_x,
   output [6:0] palette_drawer_addr,
   input  [31:0] palette_drawer_data,
   input  palette_drawer_valid,
   output [13:0] vram_drawer_addr_lo,
   output [12:0] vram_drawer_addr_hi,
   input  [31:0] vram_drawer_data_lo,
   input  [31:0] vram_drawer_data_hi,
   input  vram_drawer_valid_lo,
   input  vram_drawer_valid_hi);
  wire [1:0] vramfetch;
  wire drawstate;
  wire [7:0] x_cnt;
  wire [27:0] realx;
  wire [27:0] realy;
  wire [19:0] xxx;
  wire [19:0] yyy;
  wire [16:0] vram_byteaddr;
  wire [1:0] vram_readwait;
  wire [15:0] vram_data;
  wire [14:0] vram_last_addr;
  wire [31:0] vram_last_data;
  wire vram_last_valid;
  wire [8:0] palette_byteaddr;
  wire [1:0] palette_readwait;
  wire [3:0] mosaik_cnt;
  wire skip_data;
  wire [13:0] n147961;
  wire [12:0] n147963;
  wire [6:0] n147965;
  wire [19:0] n147967;
  wire [19:0] n147968;
  wire [27:0] n147973;
  wire [27:0] n147974;
  wire n147976;
  wire n147978;
  wire n147980;
  wire [1:0] n147982;
  wire [7:0] n147984;
  wire n147986;
  wire n147987;
  wire [1:0] n147988;
  wire [7:0] n147989;
  wire [27:0] n147990;
  wire [27:0] n147991;
  wire n147992;
  wire n147994;
  wire n147996;
  wire [39:0] n147997;
  wire [39:0] n147999;
  wire [39:0] n148000;
  wire [39:0] n148002;
  wire [39:0] n148003;
  wire [30:0] n148004;
  wire [31:0] n148005;
  wire n148007;
  wire [39:0] n148008;
  wire [39:0] n148010;
  wire [39:0] n148011;
  wire [39:0] n148012;
  wire [30:0] n148013;
  wire [31:0] n148014;
  wire [39:0] n148015;
  wire [39:0] n148017;
  wire [39:0] n148018;
  wire [39:0] n148020;
  wire [39:0] n148021;
  wire [30:0] n148022;
  wire [31:0] n148023;
  wire [31:0] n148024;
  wire [31:0] n148025;
  wire n148027;
  wire n148028;
  wire [31:0] n148030;
  wire [31:0] n148031;
  wire [30:0] n148032;
  wire [16:0] n148033;
  wire n148035;
  wire n148037;
  wire n148039;
  wire n148040;
  wire n148042;
  wire n148043;
  wire n148045;
  wire n148046;
  wire n148047;
  wire n148049;
  wire n148051;
  wire n148053;
  wire n148054;
  wire n148056;
  wire n148057;
  wire n148059;
  wire n148060;
  wire n148061;
  wire n148062;
  wire [31:0] n148063;
  wire n148065;
  wire [31:0] n148066;
  wire [31:0] n148068;
  wire [7:0] n148069;
  wire [1:0] n148071;
  wire [7:0] n148072;
  wire n148075;
  wire [27:0] n148076;
  wire [27:0] n148077;
  wire [27:0] n148078;
  wire [27:0] n148079;
  wire [1:0] n148081;
  wire [7:0] n148082;
  wire [27:0] n148083;
  wire [27:0] n148084;
  wire [1:0] n148086;
  wire n148088;
  wire n148090;
  wire [14:0] n148091;
  wire n148092;
  wire n148093;
  wire n148094;
  wire [15:0] n148095;
  wire [15:0] n148096;
  wire [15:0] n148097;
  wire [31:0] n148098;
  wire n148100;
  wire [31:0] n148101;
  wire [31:0] n148103;
  wire [1:0] n148104;
  wire n148105;
  wire n148106;
  wire [14:0] n148107;
  wire n148108;
  wire [15:0] n148109;
  wire [15:0] n148110;
  wire [15:0] n148111;
  wire n148112;
  wire n148113;
  wire n148114;
  wire [14:0] n148115;
  wire n148116;
  wire [15:0] n148117;
  wire [15:0] n148118;
  wire [15:0] n148119;
  wire [1:0] n148121;
  wire [15:0] n148122;
  wire [14:0] n148123;
  wire [31:0] n148124;
  wire n148126;
  wire [1:0] n148128;
  wire [15:0] n148129;
  wire [14:0] n148130;
  wire [31:0] n148131;
  wire n148133;
  wire [1:0] n148134;
  wire [1:0] n148135;
  wire [15:0] n148136;
  wire [14:0] n148137;
  wire [31:0] n148138;
  wire n148139;
  wire [1:0] n148141;
  wire [1:0] n148142;
  wire [15:0] n148143;
  wire [14:0] n148144;
  wire [31:0] n148145;
  wire n148146;
  wire n148148;
  wire n148150;
  wire [31:0] n148151;
  wire n148153;
  wire [31:0] n148154;
  wire [31:0] n148156;
  wire [7:0] n148157;
  wire [1:0] n148160;
  wire [7:0] n148161;
  wire [27:0] n148162;
  wire [27:0] n148163;
  wire [27:0] n148164;
  wire [27:0] n148165;
  wire [1:0] n148166;
  wire n148167;
  wire [27:0] n148168;
  wire [27:0] n148169;
  wire n148171;
  wire [3:0] n148172;
  reg n148174;
  reg [1:0] n148176;
  reg [7:0] n148178;
  reg [27:0] n148180;
  reg [27:0] n148182;
  reg [16:0] n148184;
  reg [1:0] n148186;
  reg [15:0] n148188;
  reg [14:0] n148190;
  reg [31:0] n148192;
  reg n148194;
  reg n148197;
  wire n148220;
  wire n148222;
  wire n148223;
  wire n148224;
  wire n148226;
  wire n148227;
  wire [31:0] n148228;
  wire [31:0] n148230;
  wire [3:0] n148231;
  wire n148233;
  wire n148234;
  wire n148235;
  wire n148236;
  wire [3:0] n148238;
  wire n148239;
  wire n148240;
  wire [3:0] n148241;
  wire n148242;
  wire [3:0] n148244;
  wire n148246;
  wire n148248;
  wire n148249;
  wire n148250;
  wire n148251;
  wire n148253;
  wire n148254;
  wire [7:0] n148255;
  wire [8:0] n148257;
  wire [7:0] n148258;
  wire [8:0] n148260;
  wire [8:0] n148261;
  wire [14:0] n148262;
  wire [15:0] n148264;
  wire n148267;
  wire [14:0] n148268;
  wire [15:0] n148269;
  wire [15:0] n148270;
  wire n148272;
  wire [8:0] n148273;
  wire [1:0] n148275;
  wire n148276;
  wire [14:0] n148277;
  wire [15:0] n148278;
  wire [15:0] n148279;
  wire n148280;
  wire [8:0] n148281;
  wire [1:0] n148282;
  wire n148284;
  wire [14:0] n148285;
  wire [15:0] n148286;
  wire [15:0] n148287;
  wire [7:0] n148288;
  wire n148289;
  wire [8:0] n148290;
  wire [1:0] n148291;
  wire n148293;
  wire [31:0] n148294;
  wire n148296;
  wire [31:0] n148297;
  wire [31:0] n148299;
  wire [1:0] n148300;
  wire n148301;
  wire [14:0] n148302;
  wire [15:0] n148304;
  wire [14:0] n148305;
  wire [15:0] n148307;
  wire [15:0] n148308;
  wire n148310;
  wire n148312;
  wire n148313;
  wire [14:0] n148314;
  wire n148317;
  wire [15:0] n148318;
  wire [14:0] n148319;
  wire [15:0] n148320;
  wire [15:0] n148321;
  wire n148323;
  wire n148325;
  wire [14:0] n148326;
  wire [15:0] n148327;
  wire [15:0] n148328;
  wire n148329;
  wire [1:0] n148330;
  wire n148332;
  wire [1:0] n148333;
  reg n148335;
  reg [15:0] n148338;
  reg [7:0] n148340;
  reg n148342;
  reg [8:0] n148344;
  reg [1:0] n148346;
  reg n148355;
  reg n148356;
  reg [15:0] n148357;
  reg [7:0] n148358;
  reg [1:0] n148359;
  reg n148360;
  reg [7:0] n148361;
  reg [27:0] n148362;
  reg [27:0] n148363;
  reg [16:0] n148364;
  reg [1:0] n148365;
  reg [15:0] n148366;
  reg [14:0] n148367;
  reg [31:0] n148368;
  reg n148369;
  reg [8:0] n148370;
  reg [1:0] n148371;
  reg [3:0] n148372;
  reg n148373;
  assign busy = n148355; //(module output)
  assign pixel_we = n148356; //(module output)
  assign pixeldata = n148357; //(module output)
  assign pixel_x = n148358; //(module output)
  assign palette_drawer_addr = n147965; //(module output)
  assign vram_drawer_addr_lo = n147961; //(module output)
  assign vram_drawer_addr_hi = n147963; //(module output)
  assign vramfetch = n148359;
  assign drawstate = n148360;
  assign x_cnt = n148361; // (signal)
  assign realx = n148362; // (signal)
  assign realy = n148363; // (signal)
  assign xxx = n147967; // (signal)
  assign yyy = n147968; // (signal)
  assign vram_byteaddr = n148364; // (signal)
  assign vram_readwait = n148365; // (signal)
  assign vram_data = n148366; // (signal)
  assign vram_last_addr = n148367;
  assign vram_last_data = n148368;
  assign vram_last_valid = n148369;
  assign palette_byteaddr = n148370; // (signal)
  assign palette_readwait = n148371; // (signal)
  assign mosaik_cnt = n148372;
  assign skip_data = n148373;
  assign n147961 = vram_byteaddr[15:2]; // extract
  assign n147963 = vram_byteaddr[14:2]; // extract
  assign n147965 = palette_byteaddr[8:2]; // extract
  assign n147967 = realx[27:8]; // extract
  assign n147968 = realy[27:8]; // extract
  assign n147973 = mosaic ? refx_mosaic : refx;
  assign n147974 = mosaic ? refy_mosaic : refy;
  assign n147976 = drawstate == 1'b0;
  assign n147978 = n147976 ? 1'b0 : n148355;
  assign n147980 = drawline ? 1'b1 : n147978;
  assign n147982 = drawline ? 2'b01 : vramfetch;
  assign n147984 = drawline ? 8'b00000000 : x_cnt;
  assign n147986 = drawline ? 1'b0 : vram_last_valid;
  assign n147987 = line_trigger ? n148355 : n147980;
  assign n147988 = line_trigger ? vramfetch : n147982;
  assign n147989 = line_trigger ? x_cnt : n147984;
  assign n147990 = line_trigger ? n147973 : realx;
  assign n147991 = line_trigger ? n147974 : realy;
  assign n147992 = line_trigger ? vram_last_valid : n147986;
  assign n147994 = vramfetch == 2'b00;
  assign n147996 = bg_mode == 3'b011;
  assign n147997 = {{20{yyy[19]}}, yyy}; // sext
  assign n147999 = $signed(n147997) * $signed(40'b0000000000000000000000000000000111100000); // smul
  assign n148000 = {{20{xxx[19]}}, xxx}; // sext
  assign n148002 = $signed(n148000) * $signed(40'b0000000000000000000000000000000000000010); // smul
  assign n148003 = n147999 + n148002;
  assign n148004 = n148003[30:0];  // trunc
  assign n148005 = {1'b0, n148004};  // uext
  assign n148007 = bg_mode == 3'b100;
  assign n148008 = {{20{yyy[19]}}, yyy}; // sext
  assign n148010 = $signed(n148008) * $signed(40'b0000000000000000000000000000000011110000); // smul
  assign n148011 = {{20{xxx[19]}}, xxx}; // sext
  assign n148012 = n148010 + n148011;
  assign n148013 = n148012[30:0];  // trunc
  assign n148014 = {1'b0, n148013};  // uext
  assign n148015 = {{20{yyy[19]}}, yyy}; // sext
  assign n148017 = $signed(n148015) * $signed(40'b0000000000000000000000000000000101000000); // smul
  assign n148018 = {{20{xxx[19]}}, xxx}; // sext
  assign n148020 = $signed(n148018) * $signed(40'b0000000000000000000000000000000000000010); // smul
  assign n148021 = n148017 + n148020;
  assign n148022 = n148021[30:0];  // trunc
  assign n148023 = {1'b0, n148022};  // uext
  assign n148024 = n148007 ? n148014 : n148023;
  assign n148025 = n147996 ? n148005 : n148024;
  assign n148027 = bg_mode != 3'b011;
  assign n148028 = n148027 & second_frame;
  assign n148030 = n148025 + 32'b00000000000000001010000000000000;
  assign n148031 = n148028 ? n148030 : n148025;
  assign n148032 = n148031[30:0];  // trunc
  assign n148033 = n148032[16:0];  // trunc
  assign n148035 = bg_mode == 3'b101;
  assign n148037 = $signed(xxx) >= $signed(20'b00000000000000000000);
  assign n148039 = $signed(yyy) >= $signed(20'b00000000000000000000);
  assign n148040 = n148039 & n148037;
  assign n148042 = $signed(xxx) < $signed(20'b00000000000010100000);
  assign n148043 = n148042 & n148040;
  assign n148045 = $signed(yyy) < $signed(20'b00000000000010000000);
  assign n148046 = n148045 & n148043;
  assign n148047 = n148046 & n148035;
  assign n148049 = bg_mode != 3'b101;
  assign n148051 = $signed(xxx) >= $signed(20'b00000000000000000000);
  assign n148053 = $signed(yyy) >= $signed(20'b00000000000000000000);
  assign n148054 = n148053 & n148051;
  assign n148056 = $signed(xxx) < $signed(20'b00000000000011110000);
  assign n148057 = n148056 & n148054;
  assign n148059 = $signed(yyy) < $signed(20'b00000000000010100000);
  assign n148060 = n148059 & n148057;
  assign n148061 = n148060 & n148049;
  assign n148062 = n148047 | n148061;
  assign n148063 = {24'b0, x_cnt};  // uext
  assign n148065 = $signed(n148063) < $signed(32'b00000000000000000000000011101111);
  assign n148066 = {24'b0, x_cnt};  // uext
  assign n148068 = n148066 + 32'b00000000000000000000000000000001;
  assign n148069 = n148068[7:0];  // trunc
  assign n148071 = n148065 ? vramfetch : 2'b00;
  assign n148072 = n148065 ? n148069 : x_cnt;
  assign n148075 = n148065 ? 1'b1 : 1'b0;
  assign n148076 = {{12{dx[15]}}, dx}; // sext
  assign n148077 = realx + n148076;
  assign n148078 = {{12{dy[15]}}, dy}; // sext
  assign n148079 = realy + n148078;
  assign n148081 = n148062 ? 2'b10 : n148071;
  assign n148082 = n148062 ? x_cnt : n148072;
  assign n148083 = n148062 ? realx : n148077;
  assign n148084 = n148062 ? realy : n148079;
  assign n148086 = n148062 ? 2'b10 : vram_readwait;
  assign n148088 = n148062 ? 1'b0 : n148075;
  assign n148090 = vramfetch == 2'b01;
  assign n148091 = vram_byteaddr[16:2]; // extract
  assign n148092 = vram_last_addr == n148091;
  assign n148093 = n148092 & vram_last_valid;
  assign n148094 = vram_byteaddr[1]; // extract
  assign n148095 = vram_last_data[31:16]; // extract
  assign n148096 = vram_last_data[15:0]; // extract
  assign n148097 = n148094 ? n148095 : n148096;
  assign n148098 = {30'b0, vram_readwait};  // uext
  assign n148100 = $signed(n148098) > $signed(32'b00000000000000000000000000000000);
  assign n148101 = {30'b0, vram_readwait};  // uext
  assign n148103 = n148101 - 32'b00000000000000000000000000000001;
  assign n148104 = n148103[1:0];  // trunc
  assign n148105 = vram_byteaddr[16]; // extract
  assign n148106 = vram_drawer_valid_hi & n148105;
  assign n148107 = vram_byteaddr[16:2]; // extract
  assign n148108 = vram_byteaddr[1]; // extract
  assign n148109 = vram_drawer_data_hi[31:16]; // extract
  assign n148110 = vram_drawer_data_hi[15:0]; // extract
  assign n148111 = n148108 ? n148109 : n148110;
  assign n148112 = vram_byteaddr[16]; // extract
  assign n148113 = ~n148112;
  assign n148114 = vram_drawer_valid_lo & n148113;
  assign n148115 = vram_byteaddr[16:2]; // extract
  assign n148116 = vram_byteaddr[1]; // extract
  assign n148117 = vram_drawer_data_lo[31:16]; // extract
  assign n148118 = vram_drawer_data_lo[15:0]; // extract
  assign n148119 = n148116 ? n148117 : n148118;
  assign n148121 = n148114 ? 2'b11 : vramfetch;
  assign n148122 = n148114 ? n148119 : vram_data;
  assign n148123 = n148114 ? n148115 : vram_last_addr;
  assign n148124 = n148114 ? vram_drawer_data_lo : vram_last_data;
  assign n148126 = n148114 ? 1'b1 : vram_last_valid;
  assign n148128 = n148106 ? 2'b11 : n148121;
  assign n148129 = n148106 ? n148111 : n148122;
  assign n148130 = n148106 ? n148107 : n148123;
  assign n148131 = n148106 ? vram_drawer_data_hi : n148124;
  assign n148133 = n148106 ? 1'b1 : n148126;
  assign n148134 = n148100 ? vramfetch : n148128;
  assign n148135 = n148100 ? n148104 : vram_readwait;
  assign n148136 = n148100 ? vram_data : n148129;
  assign n148137 = n148100 ? vram_last_addr : n148130;
  assign n148138 = n148100 ? vram_last_data : n148131;
  assign n148139 = n148100 ? vram_last_valid : n148133;
  assign n148141 = n148093 ? 2'b11 : n148134;
  assign n148142 = n148093 ? vram_readwait : n148135;
  assign n148143 = n148093 ? n148097 : n148136;
  assign n148144 = n148093 ? vram_last_addr : n148137;
  assign n148145 = n148093 ? vram_last_data : n148138;
  assign n148146 = n148093 ? vram_last_valid : n148139;
  assign n148148 = vramfetch == 2'b10;
  assign n148150 = drawstate == 1'b0;
  assign n148151 = {24'b0, x_cnt};  // uext
  assign n148153 = $signed(n148151) < $signed(32'b00000000000000000000000011101111);
  assign n148154 = {24'b0, x_cnt};  // uext
  assign n148156 = n148154 + 32'b00000000000000000000000000000001;
  assign n148157 = n148156[7:0];  // trunc
  assign n148160 = n148153 ? 2'b01 : 2'b00;
  assign n148161 = n148167 ? n148157 : x_cnt;
  assign n148162 = {{12{dx[15]}}, dx}; // sext
  assign n148163 = realx + n148162;
  assign n148164 = {{12{dy[15]}}, dy}; // sext
  assign n148165 = realy + n148164;
  assign n148166 = n148150 ? n148160 : vramfetch;
  assign n148167 = n148153 & n148150;
  assign n148168 = n148150 ? n148163 : realx;
  assign n148169 = n148150 ? n148165 : realy;
  assign n148171 = vramfetch == 2'b11;
  assign n148172 = {n148171, n148148, n148090, n147994};
  always @*
    case (n148172)
      4'b1000: n148174 = n148355;
      4'b0100: n148174 = n148355;
      4'b0010: n148174 = n148355;
      4'b0001: n148174 = n147987;
      default: n148174 = 1'bX;
    endcase
  always @*
    case (n148172)
      4'b1000: n148176 = n148166;
      4'b0100: n148176 = n148141;
      4'b0010: n148176 = n148081;
      4'b0001: n148176 = n147988;
      default: n148176 = 2'bX;
    endcase
  always @*
    case (n148172)
      4'b1000: n148178 = n148161;
      4'b0100: n148178 = x_cnt;
      4'b0010: n148178 = n148082;
      4'b0001: n148178 = n147989;
      default: n148178 = 8'bX;
    endcase
  always @*
    case (n148172)
      4'b1000: n148180 = n148168;
      4'b0100: n148180 = realx;
      4'b0010: n148180 = n148083;
      4'b0001: n148180 = n147990;
      default: n148180 = 28'bX;
    endcase
  always @*
    case (n148172)
      4'b1000: n148182 = n148169;
      4'b0100: n148182 = realy;
      4'b0010: n148182 = n148084;
      4'b0001: n148182 = n147991;
      default: n148182 = 28'bX;
    endcase
  always @*
    case (n148172)
      4'b1000: n148184 = vram_byteaddr;
      4'b0100: n148184 = vram_byteaddr;
      4'b0010: n148184 = n148033;
      4'b0001: n148184 = vram_byteaddr;
      default: n148184 = 17'bX;
    endcase
  always @*
    case (n148172)
      4'b1000: n148186 = vram_readwait;
      4'b0100: n148186 = n148142;
      4'b0010: n148186 = n148086;
      4'b0001: n148186 = vram_readwait;
      default: n148186 = 2'bX;
    endcase
  always @*
    case (n148172)
      4'b1000: n148188 = vram_data;
      4'b0100: n148188 = n148143;
      4'b0010: n148188 = vram_data;
      4'b0001: n148188 = vram_data;
      default: n148188 = 16'bX;
    endcase
  always @*
    case (n148172)
      4'b1000: n148190 = vram_last_addr;
      4'b0100: n148190 = n148144;
      4'b0010: n148190 = vram_last_addr;
      4'b0001: n148190 = vram_last_addr;
      default: n148190 = 15'bX;
    endcase
  always @*
    case (n148172)
      4'b1000: n148192 = vram_last_data;
      4'b0100: n148192 = n148145;
      4'b0010: n148192 = vram_last_data;
      4'b0001: n148192 = vram_last_data;
      default: n148192 = 32'bX;
    endcase
  always @*
    case (n148172)
      4'b1000: n148194 = vram_last_valid;
      4'b0100: n148194 = n148146;
      4'b0010: n148194 = vram_last_valid;
      4'b0001: n148194 = n147992;
      default: n148194 = 1'bX;
    endcase
  always @*
    case (n148172)
      4'b1000: n148197 = 1'b0;
      4'b0100: n148197 = 1'b0;
      4'b0010: n148197 = n148088;
      4'b0001: n148197 = 1'b0;
      default: n148197 = 1'bX;
    endcase
  assign n148220 = drawstate == 1'b0;
  assign n148222 = vramfetch == 2'b11;
  assign n148223 = n148222 & n148220;
  assign n148224 = skip_data | n148223;
  assign n148226 = $unsigned(mosaik_cnt) < $unsigned(mosaic_h_size);
  assign n148227 = mosaic & n148226;
  assign n148228 = {28'b0, mosaik_cnt};  // uext
  assign n148230 = n148228 + 32'b00000000000000000000000000000001;
  assign n148231 = n148230[3:0];  // trunc
  assign n148233 = n148357[15]; // extract
  assign n148234 = skip_data ? 1'b1 : n148233;
  assign n148235 = n148357[15]; // extract
  assign n148236 = n148227 ? n148235 : n148234;
  assign n148238 = n148227 ? n148231 : 4'b0000;
  assign n148239 = n148357[15]; // extract
  assign n148240 = n148224 ? n148236 : n148239;
  assign n148241 = n148224 ? n148238 : mosaik_cnt;
  assign n148242 = drawline ? 1'b1 : n148240;
  assign n148244 = drawline ? 4'b1111 : n148241;
  assign n148246 = vramfetch == 2'b11;
  assign n148248 = $unsigned(mosaik_cnt) < $unsigned(mosaic_h_size);
  assign n148249 = mosaic & n148248;
  assign n148250 = n148357[15]; // extract
  assign n148251 = ~n148250;
  assign n148253 = bg_mode == 3'b100;
  assign n148254 = vram_byteaddr[0]; // extract
  assign n148255 = vram_data[15:8]; // extract
  assign n148257 = {n148255, 1'b0};
  assign n148258 = vram_data[7:0]; // extract
  assign n148260 = {n148258, 1'b0};
  assign n148261 = n148254 ? n148257 : n148260;
  assign n148262 = vram_data[14:0]; // extract
  assign n148264 = {1'b0, n148262};
  assign n148267 = n148253 ? 1'b0 : 1'b1;
  assign n148268 = n148357[14:0]; // extract
  assign n148269 = {n148242, n148268};
  assign n148270 = n148253 ? n148269 : n148264;
  assign n148272 = n148253 ? 1'b1 : drawstate;
  assign n148273 = n148253 ? n148261 : palette_byteaddr;
  assign n148275 = n148253 ? 2'b10 : palette_readwait;
  assign n148276 = n148249 ? n148251 : n148267;
  assign n148277 = n148357[14:0]; // extract
  assign n148278 = {n148242, n148277};
  assign n148279 = n148249 ? n148278 : n148270;
  assign n148280 = n148249 ? drawstate : n148272;
  assign n148281 = n148249 ? palette_byteaddr : n148273;
  assign n148282 = n148249 ? palette_readwait : n148275;
  assign n148284 = n148246 ? n148276 : 1'b0;
  assign n148285 = n148357[14:0]; // extract
  assign n148286 = {n148242, n148285};
  assign n148287 = n148246 ? n148279 : n148286;
  assign n148288 = n148246 ? x_cnt : n148358;
  assign n148289 = n148246 ? n148280 : drawstate;
  assign n148290 = n148246 ? n148281 : palette_byteaddr;
  assign n148291 = n148246 ? n148282 : palette_readwait;
  assign n148293 = drawstate == 1'b0;
  assign n148294 = {30'b0, palette_readwait};  // uext
  assign n148296 = $signed(n148294) > $signed(32'b00000000000000000000000000000000);
  assign n148297 = {30'b0, palette_readwait};  // uext
  assign n148299 = n148297 - 32'b00000000000000000000000000000001;
  assign n148300 = n148299[1:0];  // trunc
  assign n148301 = palette_byteaddr[1]; // extract
  assign n148302 = palette_drawer_data[30:16]; // extract
  assign n148304 = {1'b0, n148302};
  assign n148305 = palette_drawer_data[14:0]; // extract
  assign n148307 = {1'b0, n148305};
  assign n148308 = n148301 ? n148304 : n148307;
  assign n148310 = palette_byteaddr == 9'b000000000;
  assign n148312 = n148308[15]; // extract
  assign n148313 = n148310 ? 1'b1 : n148312;
  assign n148314 = n148308[14:0]; // extract
  assign n148317 = palette_drawer_valid ? 1'b1 : 1'b0;
  assign n148318 = {n148313, n148314};
  assign n148319 = n148357[14:0]; // extract
  assign n148320 = {n148242, n148319};
  assign n148321 = palette_drawer_valid ? n148318 : n148320;
  assign n148323 = palette_drawer_valid ? 1'b0 : drawstate;
  assign n148325 = n148296 ? 1'b0 : n148317;
  assign n148326 = n148357[14:0]; // extract
  assign n148327 = {n148242, n148326};
  assign n148328 = n148296 ? n148327 : n148321;
  assign n148329 = n148296 ? drawstate : n148323;
  assign n148330 = n148296 ? n148300 : palette_readwait;
  assign n148332 = drawstate == 1'b1;
  assign n148333 = {n148332, n148293};
  always @*
    case (n148333)
      2'b10: n148335 = n148325;
      2'b01: n148335 = n148284;
      default: n148335 = 1'bX;
    endcase
  always @*
    case (n148333)
      2'b10: n148338 = n148328;
      2'b01: n148338 = n148287;
      default: n148338 = 16'bX;
    endcase
  always @*
    case (n148333)
      2'b10: n148340 = n148358;
      2'b01: n148340 = n148288;
      default: n148340 = 8'bX;
    endcase
  always @*
    case (n148333)
      2'b10: n148342 = n148329;
      2'b01: n148342 = n148289;
      default: n148342 = 1'bX;
    endcase
  always @*
    case (n148333)
      2'b10: n148344 = palette_byteaddr;
      2'b01: n148344 = n148290;
      default: n148344 = 9'bX;
    endcase
  always @*
    case (n148333)
      2'b10: n148346 = n148330;
      2'b01: n148346 = n148291;
      default: n148346 = 2'bX;
    endcase
  always @(posedge clk100)
    n148355 <= n148174;
  initial
    n148355 = 1'b0;
  always @(posedge clk100)
    n148356 <= n148335;
  initial
    n148356 = 1'b0;
  always @(posedge clk100)
    n148357 <= n148338;
  initial
    n148357 = 16'b0000000000000000;
  always @(posedge clk100)
    n148358 <= n148340;
  always @(posedge clk100)
    n148359 <= n148176;
  initial
    n148359 = 2'b00;
  always @(posedge clk100)
    n148360 <= n148342;
  initial
    n148360 = 1'b0;
  always @(posedge clk100)
    n148361 <= n148178;
  always @(posedge clk100)
    n148362 <= n148180;
  always @(posedge clk100)
    n148363 <= n148182;
  always @(posedge clk100)
    n148364 <= n148184;
  always @(posedge clk100)
    n148365 <= n148186;
  always @(posedge clk100)
    n148366 <= n148188;
  always @(posedge clk100)
    n148367 <= n148190;
  initial
    n148367 = 15'b000000000000000;
  always @(posedge clk100)
    n148368 <= n148192;
  initial
    n148368 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n148369 <= n148194;
  initial
    n148369 = 1'b0;
  always @(posedge clk100)
    n148370 <= n148344;
  always @(posedge clk100)
    n148371 <= n148346;
  always @(posedge clk100)
    n148372 <= n148244;
  initial
    n148372 = 4'b0000;
  always @(posedge clk100)
    n148373 <= n148197;
  initial
    n148373 = 1'b0;
  initial n148358 = 0;
  initial n148361 = 0;
  initial n148362 = 0;
  initial n148363 = 0;
  initial n148364 = 0;
  initial n148365 = 0;
  initial n148366 = 0;
  initial n148370 = 0;
  initial n148371 = 0;
endmodule
