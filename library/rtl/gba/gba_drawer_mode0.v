`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_drawer_mode0_Barch
  (input  clk100,
   input  drawline,
   output busy,
   input  lockspeed,
   input  [8:0] pixelpos,
   input  [7:0] ypos,
   input  [7:0] ypos_mosaic,
   input  [4:0] mapbase,
   input  [1:0] tilebase,
   input  hicolor,
   input  mosaic,
   input  [3:0] mosaic_h_size,
   input  [1:0] screensize,
   input  [8:0] scrollx,
   input  [8:0] scrolly,
   output pixel_we,
   output [15:0] pixeldata,
   output [7:0] pixel_x,
   output [6:0] palette_drawer_addr,
   input  [31:0] palette_drawer_data,
   input  palette_drawer_valid,
   output [13:0] vram_drawer_addr,
   input  [31:0] vram_drawer_data,
   input  vram_drawer_valid);
  wire [2:0] vramfetch;
  wire [1:0] palettefetch;
  wire [16:0] vram_byteaddr;
  wire [1:0] vram_readwait;
  wire [8:0] palette_byteaddr;
  wire [1:0] palette_readwait;
  wire [31:0] mapbaseaddr;
  wire [31:0] tilebaseaddr;
  wire [7:0] x_cnt;
  wire [9:0] y_scrolled;
  wire [9:0] offset_y;
  wire [9:0] scroll_x_mod;
  wire [9:0] scroll_y_mod;
  wire [2:0] x_flip_offset;
  wire [1:0] x_div;
  wire [9:0] x_scrolled;
  wire [15:0] tileinfo;
  wire [18:0] pixeladdr_base;
  wire [7:0] colordata;
  wire [14:0] vram_lastcolor_addr;
  wire [31:0] vram_lastcolor_data;
  wire vram_lastcolor_valid;
  wire [3:0] mosaik_cnt;
  wire [30:0] n146068;
  wire [31:0] n146069;
  wire [31:0] n146071;
  wire [30:0] n146072;
  wire [31:0] n146073;
  wire [31:0] n146075;
  wire [13:0] n146076;
  wire [6:0] n146078;
  wire [31:0] n146086;
  wire [30:0] n146087;
  wire [31:0] n146088;
  wire [31:0] n146089;
  wire [9:0] n146090;
  wire [31:0] n146091;
  wire [30:0] n146092;
  wire [31:0] n146093;
  wire [31:0] n146094;
  wire [9:0] n146095;
  wire [9:0] n146096;
  wire [30:0] n146097;
  wire n146099;
  wire n146101;
  wire n146103;
  wire [2:0] n146104;
  reg [9:0] n146108;
  reg [9:0] n146113;
  wire n146116;
  wire n146118;
  wire n146120;
  wire [2:0] n146122;
  wire [7:0] n146124;
  wire [9:0] n146125;
  wire [9:0] n146127;
  wire [9:0] n146128;
  wire [9:0] n146129;
  wire n146131;
  wire n146133;
  wire [31:0] n146136;
  wire n146138;
  wire [8:0] n146145;
  wire [30:0] n146146;
  wire [7:0] n146147;
  wire [30:0] n146148;
  wire [30:0] n146149;
  wire [9:0] n146150;
  wire [31:0] n146151;
  wire [7:0] n146152;
  wire [31:0] n146153;
  wire [31:0] n146155;
  wire [31:0] n146157;
  wire [9:0] n146158;
  wire n146159;
  wire [2:0] n146162;
  wire [1:0] n146165;
  wire n146167;
  wire [31:0] n146168;
  wire [31:0] n146169;
  wire n146170;
  wire n146171;
  wire n146172;
  wire [31:0] n146174;
  wire [30:0] n146175;
  wire [31:0] n146176;
  wire [31:0] n146177;
  wire [30:0] n146178;
  wire [31:0] n146179;
  wire n146181;
  wire [9:0] n146187;
  wire [8:0] n146189;
  wire [30:0] n146190;
  wire [7:0] n146191;
  wire [30:0] n146192;
  wire [30:0] n146193;
  wire [9:0] n146194;
  wire [2:0] n146196;
  wire [9:0] n146197;
  wire n146199;
  wire [31:0] n146200;
  wire n146202;
  wire [31:0] n146203;
  wire n146205;
  wire [30:0] n146206;
  wire [31:0] n146207;
  wire n146209;
  wire n146210;
  wire n146211;
  wire [31:0] n146212;
  wire [7:0] n146213;
  wire [9:0] n146215;
  wire [31:0] n146216;
  wire [7:0] n146217;
  wire [9:0] n146219;
  wire [9:0] n146220;
  wire [11:0] n146223;
  wire [9:0] n146225;
  wire [31:0] n146226;
  wire n146228;
  wire [30:0] n146229;
  wire [31:0] n146230;
  wire n146232;
  wire n146233;
  wire [31:0] n146234;
  wire [31:0] n146236;
  wire [11:0] n146237;
  wire [11:0] n146238;
  wire [31:0] n146239;
  wire [31:0] n146240;
  wire [31:0] n146241;
  wire [31:0] n146242;
  wire [31:0] n146244;
  wire [31:0] n146245;
  wire [11:0] n146246;
  wire [31:0] n146247;
  wire [31:0] n146249;
  wire [31:0] n146250;
  wire [30:0] n146251;
  wire [16:0] n146252;
  wire n146254;
  wire [31:0] n146255;
  wire n146257;
  wire [31:0] n146258;
  wire [31:0] n146260;
  wire [1:0] n146261;
  wire n146262;
  wire [15:0] n146263;
  wire n146264;
  wire [9:0] n146265;
  wire [30:0] n146266;
  wire [31:0] n146267;
  wire [31:0] n146269;
  wire [31:0] n146270;
  wire [18:0] n146271;
  wire [9:0] n146272;
  wire [30:0] n146273;
  wire [31:0] n146274;
  wire [31:0] n146276;
  wire [31:0] n146277;
  wire [18:0] n146278;
  wire [18:0] n146279;
  wire [15:0] n146280;
  wire n146281;
  wire [9:0] n146282;
  wire [30:0] n146283;
  wire [31:0] n146284;
  wire [31:0] n146286;
  wire [31:0] n146287;
  wire [18:0] n146288;
  wire [9:0] n146289;
  wire [30:0] n146290;
  wire [31:0] n146291;
  wire [31:0] n146293;
  wire [31:0] n146294;
  wire [18:0] n146295;
  wire [18:0] n146296;
  wire [15:0] n146297;
  wire [18:0] n146298;
  wire [2:0] n146300;
  wire [15:0] n146301;
  wire [18:0] n146302;
  wire [2:0] n146303;
  wire [1:0] n146304;
  wire [15:0] n146305;
  wire [18:0] n146306;
  wire n146308;
  wire n146309;
  wire [31:0] n146310;
  wire [31:0] n146311;
  wire [31:0] n146312;
  wire [2:0] n146313;
  wire [31:0] n146314;
  wire [31:0] n146315;
  wire [31:0] n146316;
  wire [31:0] n146317;
  wire [31:0] n146318;
  wire [18:0] n146319;
  wire [31:0] n146320;
  wire [31:0] n146321;
  wire [2:0] n146322;
  wire [31:0] n146323;
  wire [31:0] n146324;
  wire [31:0] n146325;
  wire [31:0] n146326;
  wire [18:0] n146327;
  wire [18:0] n146328;
  wire n146329;
  wire n146330;
  wire [31:0] n146331;
  wire [31:0] n146332;
  wire [2:0] n146333;
  wire [31:0] n146334;
  wire [31:0] n146336;
  wire [31:0] n146338;
  wire [31:0] n146339;
  wire [18:0] n146340;
  wire [31:0] n146341;
  wire [31:0] n146342;
  wire [2:0] n146343;
  wire [31:0] n146344;
  wire [31:0] n146346;
  wire [31:0] n146348;
  wire [31:0] n146349;
  wire [18:0] n146350;
  wire [18:0] n146351;
  wire n146352;
  wire [31:0] n146353;
  wire [31:0] n146354;
  wire [2:0] n146355;
  wire [31:0] n146356;
  wire [31:0] n146358;
  wire [31:0] n146359;
  wire [18:0] n146360;
  wire [31:0] n146361;
  wire [31:0] n146362;
  wire [2:0] n146363;
  wire [31:0] n146364;
  wire [31:0] n146366;
  wire [31:0] n146367;
  wire [18:0] n146368;
  wire [18:0] n146369;
  wire [18:0] n146370;
  wire [16:0] n146372;
  wire n146374;
  wire [14:0] n146375;
  wire n146376;
  wire n146377;
  wire [1:0] n146378;
  wire [7:0] n146379;
  wire n146381;
  wire [7:0] n146382;
  wire n146384;
  wire [7:0] n146385;
  wire n146387;
  wire [7:0] n146388;
  wire n146390;
  wire [3:0] n146391;
  reg [7:0] n146392;
  wire [31:0] n146393;
  wire n146395;
  wire [31:0] n146396;
  wire [31:0] n146398;
  wire [1:0] n146399;
  wire [14:0] n146400;
  wire [1:0] n146401;
  wire [7:0] n146402;
  wire n146404;
  wire [7:0] n146405;
  wire n146407;
  wire [7:0] n146408;
  wire n146410;
  wire [7:0] n146411;
  wire n146413;
  wire [3:0] n146414;
  reg [7:0] n146415;
  wire [2:0] n146417;
  wire [7:0] n146418;
  wire [14:0] n146419;
  wire [31:0] n146420;
  wire n146422;
  wire [2:0] n146423;
  wire [1:0] n146424;
  wire [7:0] n146425;
  wire [14:0] n146426;
  wire [31:0] n146427;
  wire n146428;
  wire [2:0] n146430;
  wire [1:0] n146431;
  wire [7:0] n146432;
  wire [14:0] n146433;
  wire [31:0] n146434;
  wire n146435;
  wire n146437;
  wire n146439;
  wire [31:0] n146440;
  wire n146442;
  wire [31:0] n146443;
  wire [31:0] n146445;
  wire [7:0] n146446;
  wire [2:0] n146449;
  wire [7:0] n146450;
  wire [2:0] n146451;
  wire n146452;
  wire n146454;
  wire [7:0] n146455;
  reg n146457;
  reg [2:0] n146462;
  reg [16:0] n146464;
  reg [1:0] n146468;
  reg [7:0] n146470;
  reg [9:0] n146472;
  reg [9:0] n146474;
  reg [9:0] n146476;
  reg [9:0] n146478;
  reg [2:0] n146480;
  reg [1:0] n146482;
  reg [9:0] n146484;
  reg [15:0] n146486;
  reg [18:0] n146488;
  reg [7:0] n146490;
  reg [14:0] n146492;
  reg [31:0] n146494;
  reg n146496;
  wire n146529;
  wire n146530;
  wire [3:0] n146532;
  wire n146534;
  wire n146536;
  wire n146537;
  wire [31:0] n146538;
  wire [31:0] n146540;
  wire [3:0] n146541;
  wire n146542;
  wire n146543;
  wire n146544;
  wire n146545;
  wire [31:0] n146546;
  wire n146547;
  wire [31:0] n146548;
  wire n146550;
  wire n146551;
  wire n146552;
  wire n146553;
  wire [31:0] n146554;
  wire n146555;
  wire [31:0] n146556;
  wire n146558;
  wire n146559;
  wire n146560;
  wire [3:0] n146561;
  wire [3:0] n146562;
  wire [7:0] n146563;
  wire [8:0] n146565;
  wire [3:0] n146566;
  wire n146568;
  wire n146570;
  wire [1:0] n146573;
  wire [3:0] n146574;
  wire [3:0] n146575;
  wire [7:0] n146576;
  wire [8:0] n146578;
  wire [3:0] n146579;
  wire n146581;
  wire n146583;
  wire [1:0] n146586;
  wire n146587;
  wire [1:0] n146588;
  wire [8:0] n146589;
  wire [8:0] n146591;
  wire n146593;
  wire n146595;
  wire [1:0] n146598;
  wire n146599;
  wire [1:0] n146600;
  wire [8:0] n146602;
  wire n146604;
  wire n146605;
  wire [1:0] n146606;
  wire [8:0] n146607;
  wire [3:0] n146609;
  wire n146611;
  wire n146612;
  wire [7:0] n146613;
  wire [1:0] n146614;
  wire [8:0] n146615;
  wire [3:0] n146616;
  wire n146618;
  wire n146620;
  wire [31:0] n146621;
  wire n146623;
  wire [31:0] n146624;
  wire [31:0] n146626;
  wire [1:0] n146627;
  wire n146628;
  wire [14:0] n146629;
  wire [15:0] n146631;
  wire [14:0] n146632;
  wire [15:0] n146634;
  wire [15:0] n146635;
  wire n146638;
  wire [14:0] n146639;
  wire [15:0] n146640;
  wire [15:0] n146641;
  wire [1:0] n146643;
  wire n146645;
  wire [14:0] n146646;
  wire [15:0] n146647;
  wire [15:0] n146648;
  wire [1:0] n146649;
  wire [1:0] n146650;
  wire n146652;
  wire [2:0] n146653;
  reg n146656;
  wire [14:0] n146658;
  wire [14:0] n146659;
  reg [14:0] n146661;
  wire n146662;
  reg n146664;
  reg [7:0] n146666;
  reg [1:0] n146669;
  reg [8:0] n146671;
  reg [1:0] n146674;
  reg [3:0] n146676;
  wire [15:0] n146678;
  reg n146687;
  reg n146688;
  reg [15:0] n146689;
  reg [7:0] n146690;
  reg [2:0] n146691;
  reg [1:0] n146692;
  reg [16:0] n146693;
  reg [1:0] n146694;
  reg [8:0] n146695;
  reg [1:0] n146696;
  reg [7:0] n146697;
  reg [9:0] n146698;
  reg [9:0] n146699;
  reg [9:0] n146700;
  reg [9:0] n146701;
  reg [2:0] n146702;
  reg [1:0] n146703;
  reg [9:0] n146704;
  reg [15:0] n146705;
  reg [18:0] n146706;
  reg [7:0] n146707;
  reg [14:0] n146708;
  reg [31:0] n146709;
  reg n146710;
  reg [3:0] n146711;
  assign busy = n146687; //(module output)
  assign pixel_we = n146688; //(module output)
  assign pixeldata = n146689; //(module output)
  assign pixel_x = n146690; //(module output)
  assign palette_drawer_addr = n146078; //(module output)
  assign vram_drawer_addr = n146076; //(module output)
  assign vramfetch = n146691;
  assign palettefetch = n146692;
  assign vram_byteaddr = n146693;
  assign vram_readwait = n146694; // (signal)
  assign palette_byteaddr = n146695;
  assign palette_readwait = n146696; // (signal)
  assign mapbaseaddr = n146071; // (signal)
  assign tilebaseaddr = n146075; // (signal)
  assign x_cnt = n146697; // (signal)
  assign y_scrolled = n146698; // (signal)
  assign offset_y = n146699; // (signal)
  assign scroll_x_mod = n146700; // (signal)
  assign scroll_y_mod = n146701; // (signal)
  assign x_flip_offset = n146702; // (signal)
  assign x_div = n146703; // (signal)
  assign x_scrolled = n146704; // (signal)
  assign tileinfo = n146705;
  assign pixeladdr_base = n146706; // (signal)
  assign colordata = n146707;
  assign vram_lastcolor_addr = n146708;
  assign vram_lastcolor_data = n146709;
  assign vram_lastcolor_valid = n146710;
  assign mosaik_cnt = n146711;
  assign n146068 = {26'b0, mapbase};  // uext
  assign n146069 = {1'b0, n146068};  // uext
  assign n146071 = $signed(n146069) * $signed(32'b00000000000000000000100000000000); // smul
  assign n146072 = {29'b0, tilebase};  // uext
  assign n146073 = {1'b0, n146072};  // uext
  assign n146075 = $signed(n146073) * $signed(32'b00000000000000000100000000000000); // smul
  assign n146076 = vram_byteaddr[15:2]; // extract
  assign n146078 = palette_byteaddr[8:2]; // extract
  assign n146086 = {24'b0, ypos_mosaic};  // uext
  assign n146087 = {22'b0, scrolly};  // uext
  assign n146088 = {1'b0, n146087};  // uext
  assign n146089 = n146086 + n146088;
  assign n146090 = n146089[9:0];  // trunc
  assign n146091 = {24'b0, ypos};  // uext
  assign n146092 = {22'b0, scrolly};  // uext
  assign n146093 = {1'b0, n146092};  // uext
  assign n146094 = n146091 + n146093;
  assign n146095 = n146094[9:0];  // trunc
  assign n146096 = mosaic ? n146090 : n146095;
  assign n146097 = {29'b0, screensize};  // uext
  assign n146099 = n146097 == 31'b0000000000000000000000000000001;
  assign n146101 = n146097 == 31'b0000000000000000000000000000010;
  assign n146103 = n146097 == 31'b0000000000000000000000000000011;
  assign n146104 = {n146103, n146101, n146099};
  always @*
    case (n146104)
      3'b100: n146108 = 10'b1000000000;
      3'b010: n146108 = 10'b0100000000;
      3'b001: n146108 = 10'b1000000000;
      default: n146108 = 10'b0100000000;
    endcase
  always @*
    case (n146104)
      3'b100: n146113 = 10'b1000000000;
      3'b010: n146113 = 10'b1000000000;
      3'b001: n146113 = 10'b0100000000;
      default: n146113 = 10'b0100000000;
    endcase
  assign n146116 = palettefetch == 2'b00;
  assign n146118 = n146116 ? 1'b0 : n146687;
  assign n146120 = drawline ? 1'b1 : n146118;
  assign n146122 = drawline ? 3'b001 : vramfetch;
  assign n146124 = drawline ? 8'b00000000 : x_cnt;
  assign n146125 = drawline ? n146096 : y_scrolled;
  assign n146127 = drawline ? 10'b0000100000 : offset_y;
  assign n146128 = drawline ? n146108 : scroll_x_mod;
  assign n146129 = drawline ? n146113 : scroll_y_mod;
  assign n146131 = drawline ? 1'b0 : vram_lastcolor_valid;
  assign n146133 = vramfetch == 3'b000;
  assign n146136 = {22'b0, scroll_y_mod};  // uext
  assign n146138 = n146136 == 32'b00000000000000000000001000000000;
  assign n146145 = y_scrolled[8:0]; // extract
  assign n146146 = {22'b0, n146145};  // uext
  assign n146147 = y_scrolled[7:0]; // extract
  assign n146148 = {23'b0, n146147};  // uext
  assign n146149 = n146138 ? n146146 : n146148;
  assign n146150 = n146149[9:0];  // trunc
  assign n146151 = {22'b0, y_scrolled};  // uext
  assign n146152 = n146151[7:0]; // extract
  assign n146153 = {24'b0, n146152};  // uext
  assign n146155 = $signed(n146153) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n146157 = $signed(n146155) * $signed(32'b00000000000000000000000000100000); // smul
  assign n146158 = n146157[9:0];  // trunc
  assign n146159 = ~hicolor;
  assign n146162 = n146159 ? 3'b011 : 3'b111;
  assign n146165 = n146159 ? 2'b10 : 2'b01;
  assign n146167 = vramfetch == 3'b001;
  assign n146168 = {23'b0, pixelpos};  // uext
  assign n146169 = {24'b0, x_cnt};  // uext
  assign n146170 = $signed(n146168) >= $signed(n146169);
  assign n146171 = ~lockspeed;
  assign n146172 = n146170 | n146171;
  assign n146174 = {24'b0, x_cnt};  // uext
  assign n146175 = {22'b0, scrollx};  // uext
  assign n146176 = {1'b0, n146175};  // uext
  assign n146177 = n146174 + n146176;
  assign n146178 = n146177[30:0];  // trunc
  assign n146179 = {22'b0, scroll_x_mod};  // uext
  assign n146181 = n146179 == 32'b00000000000000000000001000000000;
  assign n146187 = n146178[9:0];  // trunc
  assign n146189 = n146187[8:0]; // extract
  assign n146190 = {22'b0, n146189};  // uext
  assign n146191 = n146187[7:0]; // extract
  assign n146192 = {23'b0, n146191};  // uext
  assign n146193 = n146181 ? n146190 : n146192;
  assign n146194 = n146193[9:0];  // trunc
  assign n146196 = n146172 ? 3'b011 : vramfetch;
  assign n146197 = n146172 ? n146194 : x_scrolled;
  assign n146199 = vramfetch == 3'b010;
  assign n146200 = {22'b0, x_scrolled};  // uext
  assign n146202 = $signed(n146200) >= $signed(32'b00000000000000000000000100000000);
  assign n146203 = {22'b0, y_scrolled};  // uext
  assign n146205 = $signed(n146203) >= $signed(32'b00000000000000000000000100000000);
  assign n146206 = {29'b0, screensize};  // uext
  assign n146207 = {1'b0, n146206};  // uext
  assign n146209 = n146207 == 32'b00000000000000000000000000000010;
  assign n146210 = n146209 & n146205;
  assign n146211 = n146202 | n146210;
  assign n146212 = {22'b0, x_scrolled};  // uext
  assign n146213 = n146212[7:0]; // extract
  assign n146215 = {2'b0, n146213};  // uext
  assign n146216 = {22'b0, x_scrolled};  // uext
  assign n146217 = n146216[7:0]; // extract
  assign n146219 = {2'b0, n146217};  // uext
  assign n146220 = n146211 ? n146219 : x_scrolled;
  assign n146223 = n146211 ? 12'b010000000000 : 12'b000000000000;
  assign n146225 = n146211 ? n146215 : x_scrolled;
  assign n146226 = {22'b0, y_scrolled};  // uext
  assign n146228 = $signed(n146226) >= $signed(32'b00000000000000000000000100000000);
  assign n146229 = {29'b0, screensize};  // uext
  assign n146230 = {1'b0, n146229};  // uext
  assign n146232 = n146230 == 32'b00000000000000000000000000000011;
  assign n146233 = n146232 & n146228;
  assign n146234 = {20'b0, n146223};  // uext
  assign n146236 = n146234 + 32'b00000000000000000000100000000000;
  assign n146237 = n146236[11:0];  // trunc
  assign n146238 = n146233 ? n146237 : n146223;
  assign n146239 = {20'b0, n146238};  // uext
  assign n146240 = {22'b0, offset_y};  // uext
  assign n146241 = n146239 + n146240;
  assign n146242 = {22'b0, n146225};  // uext
  assign n146244 = $signed(n146242) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n146245 = n146241 + n146244;
  assign n146246 = n146245[11:0];  // trunc
  assign n146247 = {20'b0, n146246};  // uext
  assign n146249 = $signed(n146247) * $signed(32'b00000000000000000000000000000010); // smul
  assign n146250 = mapbaseaddr + n146249;
  assign n146251 = n146250[30:0];  // trunc
  assign n146252 = n146251[16:0];  // trunc
  assign n146254 = vramfetch == 3'b011;
  assign n146255 = {30'b0, vram_readwait};  // uext
  assign n146257 = $signed(n146255) > $signed(32'b00000000000000000000000000000000);
  assign n146258 = {30'b0, vram_readwait};  // uext
  assign n146260 = n146258 - 32'b00000000000000000000000000000001;
  assign n146261 = n146260[1:0];  // trunc
  assign n146262 = vram_byteaddr[1]; // extract
  assign n146263 = vram_drawer_data[31:16]; // extract
  assign n146264 = ~hicolor;
  assign n146265 = vram_drawer_data[25:16]; // extract
  assign n146266 = {21'b0, n146265};  // uext
  assign n146267 = {1'b0, n146266};  // uext
  assign n146269 = $signed(n146267) * $signed(32'b00000000000000000000000000100000); // smul
  assign n146270 = tilebaseaddr + n146269;
  assign n146271 = n146270[18:0];  // trunc
  assign n146272 = vram_drawer_data[25:16]; // extract
  assign n146273 = {21'b0, n146272};  // uext
  assign n146274 = {1'b0, n146273};  // uext
  assign n146276 = $signed(n146274) * $signed(32'b00000000000000000000000001000000); // smul
  assign n146277 = tilebaseaddr + n146276;
  assign n146278 = n146277[18:0];  // trunc
  assign n146279 = n146264 ? n146271 : n146278;
  assign n146280 = vram_drawer_data[15:0]; // extract
  assign n146281 = ~hicolor;
  assign n146282 = vram_drawer_data[9:0]; // extract
  assign n146283 = {21'b0, n146282};  // uext
  assign n146284 = {1'b0, n146283};  // uext
  assign n146286 = $signed(n146284) * $signed(32'b00000000000000000000000000100000); // smul
  assign n146287 = tilebaseaddr + n146286;
  assign n146288 = n146287[18:0];  // trunc
  assign n146289 = vram_drawer_data[9:0]; // extract
  assign n146290 = {21'b0, n146289};  // uext
  assign n146291 = {1'b0, n146290};  // uext
  assign n146293 = $signed(n146291) * $signed(32'b00000000000000000000000001000000); // smul
  assign n146294 = tilebaseaddr + n146293;
  assign n146295 = n146294[18:0];  // trunc
  assign n146296 = n146281 ? n146288 : n146295;
  assign n146297 = n146262 ? n146263 : n146280;
  assign n146298 = n146262 ? n146279 : n146296;
  assign n146300 = vram_drawer_valid ? 3'b101 : vramfetch;
  assign n146301 = vram_drawer_valid ? n146297 : tileinfo;
  assign n146302 = vram_drawer_valid ? n146298 : pixeladdr_base;
  assign n146303 = n146257 ? vramfetch : n146300;
  assign n146304 = n146257 ? n146261 : vram_readwait;
  assign n146305 = n146257 ? tileinfo : n146301;
  assign n146306 = n146257 ? pixeladdr_base : n146302;
  assign n146308 = vramfetch == 3'b100;
  assign n146309 = tileinfo[10]; // extract
  assign n146310 = {13'b0, pixeladdr_base};  // uext
  assign n146311 = {29'b0, x_flip_offset};  // uext
  assign n146312 = {22'b0, x_scrolled};  // uext
  assign n146313 = n146312[2:0]; // extract
  assign n146314 = {29'b0, n146313};  // uext
  assign n146315 = {30'b0, x_div};  // uext
  assign n146316 = $signed(n146314) / $signed(n146315); // sdiv
  assign n146317 = n146311 - n146316;
  assign n146318 = n146310 + n146317;
  assign n146319 = n146318[18:0];  // trunc
  assign n146320 = {13'b0, pixeladdr_base};  // uext
  assign n146321 = {22'b0, x_scrolled};  // uext
  assign n146322 = n146321[2:0]; // extract
  assign n146323 = {29'b0, n146322};  // uext
  assign n146324 = {30'b0, x_div};  // uext
  assign n146325 = $signed(n146323) / $signed(n146324); // sdiv
  assign n146326 = n146320 + n146325;
  assign n146327 = n146326[18:0];  // trunc
  assign n146328 = n146309 ? n146319 : n146327;
  assign n146329 = tileinfo[11]; // extract
  assign n146330 = ~hicolor;
  assign n146331 = {13'b0, n146328};  // uext
  assign n146332 = {22'b0, y_scrolled};  // uext
  assign n146333 = n146332[2:0]; // extract
  assign n146334 = {29'b0, n146333};  // uext
  assign n146336 = 32'b00000000000000000000000000000111 - n146334;
  assign n146338 = $signed(n146336) * $signed(32'b00000000000000000000000000000100); // smul
  assign n146339 = n146331 + n146338;
  assign n146340 = n146339[18:0];  // trunc
  assign n146341 = {13'b0, n146328};  // uext
  assign n146342 = {22'b0, y_scrolled};  // uext
  assign n146343 = n146342[2:0]; // extract
  assign n146344 = {29'b0, n146343};  // uext
  assign n146346 = 32'b00000000000000000000000000000111 - n146344;
  assign n146348 = $signed(n146346) * $signed(32'b00000000000000000000000000001000); // smul
  assign n146349 = n146341 + n146348;
  assign n146350 = n146349[18:0];  // trunc
  assign n146351 = n146330 ? n146340 : n146350;
  assign n146352 = ~hicolor;
  assign n146353 = {13'b0, n146328};  // uext
  assign n146354 = {22'b0, y_scrolled};  // uext
  assign n146355 = n146354[2:0]; // extract
  assign n146356 = {29'b0, n146355};  // uext
  assign n146358 = $signed(n146356) * $signed(32'b00000000000000000000000000000100); // smul
  assign n146359 = n146353 + n146358;
  assign n146360 = n146359[18:0];  // trunc
  assign n146361 = {13'b0, n146328};  // uext
  assign n146362 = {22'b0, y_scrolled};  // uext
  assign n146363 = n146362[2:0]; // extract
  assign n146364 = {29'b0, n146363};  // uext
  assign n146366 = $signed(n146364) * $signed(32'b00000000000000000000000000001000); // smul
  assign n146367 = n146361 + n146366;
  assign n146368 = n146367[18:0];  // trunc
  assign n146369 = n146352 ? n146360 : n146368;
  assign n146370 = n146329 ? n146351 : n146369;
  assign n146372 = n146370[16:0];  // trunc
  assign n146374 = vramfetch == 3'b101;
  assign n146375 = vram_byteaddr[16:2]; // extract
  assign n146376 = vram_lastcolor_addr == n146375;
  assign n146377 = n146376 & vram_lastcolor_valid;
  assign n146378 = vram_byteaddr[1:0]; // extract
  assign n146379 = vram_lastcolor_data[7:0]; // extract
  assign n146381 = n146378 == 2'b00;
  assign n146382 = vram_lastcolor_data[15:8]; // extract
  assign n146384 = n146378 == 2'b01;
  assign n146385 = vram_lastcolor_data[23:16]; // extract
  assign n146387 = n146378 == 2'b10;
  assign n146388 = vram_lastcolor_data[31:24]; // extract
  assign n146390 = n146378 == 2'b11;
  assign n146391 = {n146390, n146387, n146384, n146381};
  always @*
    case (n146391)
      4'b1000: n146392 = n146388;
      4'b0100: n146392 = n146385;
      4'b0010: n146392 = n146382;
      4'b0001: n146392 = n146379;
      default: n146392 = colordata;
    endcase
  assign n146393 = {30'b0, vram_readwait};  // uext
  assign n146395 = $signed(n146393) > $signed(32'b00000000000000000000000000000000);
  assign n146396 = {30'b0, vram_readwait};  // uext
  assign n146398 = n146396 - 32'b00000000000000000000000000000001;
  assign n146399 = n146398[1:0];  // trunc
  assign n146400 = vram_byteaddr[16:2]; // extract
  assign n146401 = vram_byteaddr[1:0]; // extract
  assign n146402 = vram_drawer_data[7:0]; // extract
  assign n146404 = n146401 == 2'b00;
  assign n146405 = vram_drawer_data[15:8]; // extract
  assign n146407 = n146401 == 2'b01;
  assign n146408 = vram_drawer_data[23:16]; // extract
  assign n146410 = n146401 == 2'b10;
  assign n146411 = vram_drawer_data[31:24]; // extract
  assign n146413 = n146401 == 2'b11;
  assign n146414 = {n146413, n146410, n146407, n146404};
  always @*
    case (n146414)
      4'b1000: n146415 = n146411;
      4'b0100: n146415 = n146408;
      4'b0010: n146415 = n146405;
      4'b0001: n146415 = n146402;
      default: n146415 = colordata;
    endcase
  assign n146417 = vram_drawer_valid ? 3'b111 : vramfetch;
  assign n146418 = vram_drawer_valid ? n146415 : colordata;
  assign n146419 = vram_drawer_valid ? n146400 : vram_lastcolor_addr;
  assign n146420 = vram_drawer_valid ? vram_drawer_data : vram_lastcolor_data;
  assign n146422 = vram_drawer_valid ? 1'b1 : vram_lastcolor_valid;
  assign n146423 = n146395 ? vramfetch : n146417;
  assign n146424 = n146395 ? n146399 : vram_readwait;
  assign n146425 = n146395 ? colordata : n146418;
  assign n146426 = n146395 ? vram_lastcolor_addr : n146419;
  assign n146427 = n146395 ? vram_lastcolor_data : n146420;
  assign n146428 = n146395 ? vram_lastcolor_valid : n146422;
  assign n146430 = n146377 ? 3'b111 : n146423;
  assign n146431 = n146377 ? vram_readwait : n146424;
  assign n146432 = n146377 ? n146392 : n146425;
  assign n146433 = n146377 ? vram_lastcolor_addr : n146426;
  assign n146434 = n146377 ? vram_lastcolor_data : n146427;
  assign n146435 = n146377 ? vram_lastcolor_valid : n146428;
  assign n146437 = vramfetch == 3'b110;
  assign n146439 = palettefetch == 2'b00;
  assign n146440 = {24'b0, x_cnt};  // uext
  assign n146442 = $signed(n146440) < $signed(32'b00000000000000000000000011101111);
  assign n146443 = {24'b0, x_cnt};  // uext
  assign n146445 = n146443 + 32'b00000000000000000000000000000001;
  assign n146446 = n146445[7:0];  // trunc
  assign n146449 = n146442 ? 3'b010 : 3'b000;
  assign n146450 = n146452 ? n146446 : x_cnt;
  assign n146451 = n146439 ? n146449 : vramfetch;
  assign n146452 = n146442 & n146439;
  assign n146454 = vramfetch == 3'b111;
  assign n146455 = {n146454, n146437, n146374, n146308, n146254, n146199, n146167, n146133};
  always @*
    case (n146455)
      8'b10000000: n146457 = n146687;
      8'b01000000: n146457 = n146687;
      8'b00100000: n146457 = n146687;
      8'b00010000: n146457 = n146687;
      8'b00001000: n146457 = n146687;
      8'b00000100: n146457 = n146687;
      8'b00000010: n146457 = n146687;
      8'b00000001: n146457 = n146120;
      default: n146457 = 1'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146462 = n146451;
      8'b01000000: n146462 = n146430;
      8'b00100000: n146462 = 3'b110;
      8'b00010000: n146462 = n146303;
      8'b00001000: n146462 = 3'b100;
      8'b00000100: n146462 = n146196;
      8'b00000010: n146462 = 3'b010;
      8'b00000001: n146462 = n146122;
      default: n146462 = 3'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146464 = vram_byteaddr;
      8'b01000000: n146464 = vram_byteaddr;
      8'b00100000: n146464 = n146372;
      8'b00010000: n146464 = vram_byteaddr;
      8'b00001000: n146464 = n146252;
      8'b00000100: n146464 = vram_byteaddr;
      8'b00000010: n146464 = vram_byteaddr;
      8'b00000001: n146464 = vram_byteaddr;
      default: n146464 = 17'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146468 = vram_readwait;
      8'b01000000: n146468 = n146431;
      8'b00100000: n146468 = 2'b10;
      8'b00010000: n146468 = n146304;
      8'b00001000: n146468 = 2'b10;
      8'b00000100: n146468 = vram_readwait;
      8'b00000010: n146468 = vram_readwait;
      8'b00000001: n146468 = vram_readwait;
      default: n146468 = 2'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146470 = n146450;
      8'b01000000: n146470 = x_cnt;
      8'b00100000: n146470 = x_cnt;
      8'b00010000: n146470 = x_cnt;
      8'b00001000: n146470 = x_cnt;
      8'b00000100: n146470 = x_cnt;
      8'b00000010: n146470 = x_cnt;
      8'b00000001: n146470 = n146124;
      default: n146470 = 8'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146472 = y_scrolled;
      8'b01000000: n146472 = y_scrolled;
      8'b00100000: n146472 = y_scrolled;
      8'b00010000: n146472 = y_scrolled;
      8'b00001000: n146472 = y_scrolled;
      8'b00000100: n146472 = y_scrolled;
      8'b00000010: n146472 = n146150;
      8'b00000001: n146472 = n146125;
      default: n146472 = 10'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146474 = offset_y;
      8'b01000000: n146474 = offset_y;
      8'b00100000: n146474 = offset_y;
      8'b00010000: n146474 = offset_y;
      8'b00001000: n146474 = offset_y;
      8'b00000100: n146474 = offset_y;
      8'b00000010: n146474 = n146158;
      8'b00000001: n146474 = n146127;
      default: n146474 = 10'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146476 = scroll_x_mod;
      8'b01000000: n146476 = scroll_x_mod;
      8'b00100000: n146476 = scroll_x_mod;
      8'b00010000: n146476 = scroll_x_mod;
      8'b00001000: n146476 = scroll_x_mod;
      8'b00000100: n146476 = scroll_x_mod;
      8'b00000010: n146476 = scroll_x_mod;
      8'b00000001: n146476 = n146128;
      default: n146476 = 10'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146478 = scroll_y_mod;
      8'b01000000: n146478 = scroll_y_mod;
      8'b00100000: n146478 = scroll_y_mod;
      8'b00010000: n146478 = scroll_y_mod;
      8'b00001000: n146478 = scroll_y_mod;
      8'b00000100: n146478 = scroll_y_mod;
      8'b00000010: n146478 = scroll_y_mod;
      8'b00000001: n146478 = n146129;
      default: n146478 = 10'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146480 = x_flip_offset;
      8'b01000000: n146480 = x_flip_offset;
      8'b00100000: n146480 = x_flip_offset;
      8'b00010000: n146480 = x_flip_offset;
      8'b00001000: n146480 = x_flip_offset;
      8'b00000100: n146480 = x_flip_offset;
      8'b00000010: n146480 = n146162;
      8'b00000001: n146480 = x_flip_offset;
      default: n146480 = 3'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146482 = x_div;
      8'b01000000: n146482 = x_div;
      8'b00100000: n146482 = x_div;
      8'b00010000: n146482 = x_div;
      8'b00001000: n146482 = x_div;
      8'b00000100: n146482 = x_div;
      8'b00000010: n146482 = n146165;
      8'b00000001: n146482 = x_div;
      default: n146482 = 2'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146484 = x_scrolled;
      8'b01000000: n146484 = x_scrolled;
      8'b00100000: n146484 = x_scrolled;
      8'b00010000: n146484 = x_scrolled;
      8'b00001000: n146484 = n146220;
      8'b00000100: n146484 = n146197;
      8'b00000010: n146484 = x_scrolled;
      8'b00000001: n146484 = x_scrolled;
      default: n146484 = 10'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146486 = tileinfo;
      8'b01000000: n146486 = tileinfo;
      8'b00100000: n146486 = tileinfo;
      8'b00010000: n146486 = n146305;
      8'b00001000: n146486 = tileinfo;
      8'b00000100: n146486 = tileinfo;
      8'b00000010: n146486 = tileinfo;
      8'b00000001: n146486 = tileinfo;
      default: n146486 = 16'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146488 = pixeladdr_base;
      8'b01000000: n146488 = pixeladdr_base;
      8'b00100000: n146488 = pixeladdr_base;
      8'b00010000: n146488 = n146306;
      8'b00001000: n146488 = pixeladdr_base;
      8'b00000100: n146488 = pixeladdr_base;
      8'b00000010: n146488 = pixeladdr_base;
      8'b00000001: n146488 = pixeladdr_base;
      default: n146488 = 19'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146490 = colordata;
      8'b01000000: n146490 = n146432;
      8'b00100000: n146490 = colordata;
      8'b00010000: n146490 = colordata;
      8'b00001000: n146490 = colordata;
      8'b00000100: n146490 = colordata;
      8'b00000010: n146490 = colordata;
      8'b00000001: n146490 = colordata;
      default: n146490 = 8'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146492 = vram_lastcolor_addr;
      8'b01000000: n146492 = n146433;
      8'b00100000: n146492 = vram_lastcolor_addr;
      8'b00010000: n146492 = vram_lastcolor_addr;
      8'b00001000: n146492 = vram_lastcolor_addr;
      8'b00000100: n146492 = vram_lastcolor_addr;
      8'b00000010: n146492 = vram_lastcolor_addr;
      8'b00000001: n146492 = vram_lastcolor_addr;
      default: n146492 = 15'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146494 = vram_lastcolor_data;
      8'b01000000: n146494 = n146434;
      8'b00100000: n146494 = vram_lastcolor_data;
      8'b00010000: n146494 = vram_lastcolor_data;
      8'b00001000: n146494 = vram_lastcolor_data;
      8'b00000100: n146494 = vram_lastcolor_data;
      8'b00000010: n146494 = vram_lastcolor_data;
      8'b00000001: n146494 = vram_lastcolor_data;
      default: n146494 = 32'bX;
    endcase
  always @*
    case (n146455)
      8'b10000000: n146496 = vram_lastcolor_valid;
      8'b01000000: n146496 = n146435;
      8'b00100000: n146496 = vram_lastcolor_valid;
      8'b00010000: n146496 = vram_lastcolor_valid;
      8'b00001000: n146496 = vram_lastcolor_valid;
      8'b00000100: n146496 = vram_lastcolor_valid;
      8'b00000010: n146496 = vram_lastcolor_valid;
      8'b00000001: n146496 = n146131;
      default: n146496 = 1'bX;
    endcase
  assign n146529 = n146689[15]; // extract
  assign n146530 = drawline ? 1'b1 : n146529;
  assign n146532 = drawline ? 4'b1111 : mosaik_cnt;
  assign n146534 = vramfetch == 3'b111;
  assign n146536 = $unsigned(mosaik_cnt) < $unsigned(mosaic_h_size);
  assign n146537 = mosaic & n146536;
  assign n146538 = {28'b0, mosaik_cnt};  // uext
  assign n146540 = n146538 + 32'b00000000000000000000000000000001;
  assign n146541 = n146540[3:0];  // trunc
  assign n146542 = n146689[15]; // extract
  assign n146543 = ~n146542;
  assign n146544 = ~hicolor;
  assign n146545 = tileinfo[10]; // extract
  assign n146546 = {22'b0, x_scrolled};  // uext
  assign n146547 = n146546[0]; // extract
  assign n146548 = {31'b0, n146547};  // uext
  assign n146550 = n146548 == 32'b00000000000000000000000000000000;
  assign n146551 = n146550 & n146545;
  assign n146552 = tileinfo[10]; // extract
  assign n146553 = ~n146552;
  assign n146554 = {22'b0, x_scrolled};  // uext
  assign n146555 = n146554[0]; // extract
  assign n146556 = {31'b0, n146555};  // uext
  assign n146558 = n146556 == 32'b00000000000000000000000000000001;
  assign n146559 = n146558 & n146553;
  assign n146560 = n146551 | n146559;
  assign n146561 = tileinfo[15:12]; // extract
  assign n146562 = colordata[7:4]; // extract
  assign n146563 = {n146561, n146562};
  assign n146565 = {n146563, 1'b0};
  assign n146566 = colordata[7:4]; // extract
  assign n146568 = n146566 == 4'b0000;
  assign n146570 = n146568 ? 1'b1 : n146530;
  assign n146573 = n146568 ? 2'b00 : 2'b01;
  assign n146574 = tileinfo[15:12]; // extract
  assign n146575 = colordata[3:0]; // extract
  assign n146576 = {n146574, n146575};
  assign n146578 = {n146576, 1'b0};
  assign n146579 = colordata[3:0]; // extract
  assign n146581 = n146579 == 4'b0000;
  assign n146583 = n146581 ? 1'b1 : n146530;
  assign n146586 = n146581 ? 2'b00 : 2'b01;
  assign n146587 = n146560 ? n146570 : n146583;
  assign n146588 = n146560 ? n146573 : n146586;
  assign n146589 = n146560 ? n146565 : n146578;
  assign n146591 = {colordata, 1'b0};
  assign n146593 = colordata == 8'b00000000;
  assign n146595 = n146593 ? 1'b1 : n146530;
  assign n146598 = n146593 ? 2'b00 : 2'b01;
  assign n146599 = n146544 ? n146587 : n146595;
  assign n146600 = n146544 ? n146588 : n146598;
  assign n146602 = n146544 ? n146589 : n146591;
  assign n146604 = n146537 ? n146543 : 1'b0;
  assign n146605 = n146537 ? n146530 : n146599;
  assign n146606 = n146537 ? palettefetch : n146600;
  assign n146607 = n146537 ? palette_byteaddr : n146602;
  assign n146609 = n146537 ? n146541 : 4'b0000;
  assign n146611 = n146534 ? n146604 : 1'b0;
  assign n146612 = n146534 ? n146605 : n146530;
  assign n146613 = n146534 ? x_cnt : n146690;
  assign n146614 = n146534 ? n146606 : palettefetch;
  assign n146615 = n146534 ? n146607 : palette_byteaddr;
  assign n146616 = n146534 ? n146609 : n146532;
  assign n146618 = palettefetch == 2'b00;
  assign n146620 = palettefetch == 2'b01;
  assign n146621 = {30'b0, palette_readwait};  // uext
  assign n146623 = $signed(n146621) > $signed(32'b00000000000000000000000000000000);
  assign n146624 = {30'b0, palette_readwait};  // uext
  assign n146626 = n146624 - 32'b00000000000000000000000000000001;
  assign n146627 = n146626[1:0];  // trunc
  assign n146628 = palette_byteaddr[1]; // extract
  assign n146629 = palette_drawer_data[30:16]; // extract
  assign n146631 = {1'b0, n146629};
  assign n146632 = palette_drawer_data[14:0]; // extract
  assign n146634 = {1'b0, n146632};
  assign n146635 = n146628 ? n146631 : n146634;
  assign n146638 = palette_drawer_valid ? 1'b1 : 1'b0;
  assign n146639 = n146689[14:0]; // extract
  assign n146640 = {n146530, n146639};
  assign n146641 = palette_drawer_valid ? n146635 : n146640;
  assign n146643 = palette_drawer_valid ? 2'b00 : palettefetch;
  assign n146645 = n146623 ? 1'b0 : n146638;
  assign n146646 = n146689[14:0]; // extract
  assign n146647 = {n146530, n146646};
  assign n146648 = n146623 ? n146647 : n146641;
  assign n146649 = n146623 ? palettefetch : n146643;
  assign n146650 = n146623 ? n146627 : palette_readwait;
  assign n146652 = palettefetch == 2'b10;
  assign n146653 = {n146652, n146620, n146618};
  always @*
    case (n146653)
      3'b100: n146656 = n146645;
      3'b010: n146656 = 1'b0;
      3'b001: n146656 = n146611;
      default: n146656 = 1'bX;
    endcase
  assign n146658 = n146648[14:0]; // extract
  assign n146659 = n146689[14:0]; // extract
  always @*
    case (n146653)
      3'b100: n146661 = n146658;
      3'b010: n146661 = n146659;
      3'b001: n146661 = n146659;
      default: n146661 = 15'bX;
    endcase
  assign n146662 = n146648[15]; // extract
  always @*
    case (n146653)
      3'b100: n146664 = n146662;
      3'b010: n146664 = n146530;
      3'b001: n146664 = n146612;
      default: n146664 = 1'bX;
    endcase
  always @*
    case (n146653)
      3'b100: n146666 = n146690;
      3'b010: n146666 = n146690;
      3'b001: n146666 = n146613;
      default: n146666 = 8'bX;
    endcase
  always @*
    case (n146653)
      3'b100: n146669 = n146649;
      3'b010: n146669 = 2'b10;
      3'b001: n146669 = n146614;
      default: n146669 = 2'bX;
    endcase
  always @*
    case (n146653)
      3'b100: n146671 = palette_byteaddr;
      3'b010: n146671 = palette_byteaddr;
      3'b001: n146671 = n146615;
      default: n146671 = 9'bX;
    endcase
  always @*
    case (n146653)
      3'b100: n146674 = n146650;
      3'b010: n146674 = 2'b10;
      3'b001: n146674 = palette_readwait;
      default: n146674 = 2'bX;
    endcase
  always @*
    case (n146653)
      3'b100: n146676 = n146532;
      3'b010: n146676 = n146532;
      3'b001: n146676 = n146616;
      default: n146676 = 4'bX;
    endcase
  assign n146678 = {n146664, n146661};
  always @(posedge clk100)
    n146687 <= n146457;
  initial
    n146687 = 1'b0;
  always @(posedge clk100)
    n146688 <= n146656;
  initial
    n146688 = 1'b0;
  always @(posedge clk100)
    n146689 <= n146678;
  initial
    n146689 = 16'b0000000000000000;
  always @(posedge clk100)
    n146690 <= n146666;
  always @(posedge clk100)
    n146691 <= n146462;
  initial
    n146691 = 3'b000;
  always @(posedge clk100)
    n146692 <= n146669;
  initial
    n146692 = 2'b00;
  always @(posedge clk100)
    n146693 <= n146464;
  initial
    n146693 = 17'b00000000000000000;
  always @(posedge clk100)
    n146694 <= n146468;
  always @(posedge clk100)
    n146695 <= n146671;
  initial
    n146695 = 9'b000000000;
  always @(posedge clk100)
    n146696 <= n146674;
  always @(posedge clk100)
    n146697 <= n146470;
  always @(posedge clk100)
    n146698 <= n146472;
  always @(posedge clk100)
    n146699 <= n146474;
  always @(posedge clk100)
    n146700 <= n146476;
  always @(posedge clk100)
    n146701 <= n146478;
  always @(posedge clk100)
    n146702 <= n146480;
  always @(posedge clk100)
    n146703 <= n146482;
  always @(posedge clk100)
    n146704 <= n146484;
  always @(posedge clk100)
    n146705 <= n146486;
  initial
    n146705 = 16'b0000000000000000;
  always @(posedge clk100)
    n146706 <= n146488;
  always @(posedge clk100)
    n146707 <= n146490;
  initial
    n146707 = 8'b00000000;
  always @(posedge clk100)
    n146708 <= n146492;
  initial
    n146708 = 15'b000000000000000;
  always @(posedge clk100)
    n146709 <= n146494;
  initial
    n146709 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n146710 <= n146496;
  initial
    n146710 = 1'b0;
  always @(posedge clk100)
    n146711 <= n146676;
  initial
    n146711 = 4'b0000;
  initial n146690 = 0;
  initial n146694 = 0;
  initial n146696 = 0;
  initial n146697 = 0;
  initial n146698 = 0;
  initial n146699 = 0;
  initial n146700 = 0;
  initial n146701 = 0;
  initial n146702 = 0;
  initial n146703 = 0;
  initial n146704 = 0;
  initial n146706 = 0;
endmodule
