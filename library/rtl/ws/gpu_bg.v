// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_gpu_bg
  (input  ws_step,
   input  clk,
   input  ce,
   input  iscolor,
   input  startline,
   input  [7:0] liney,
   input  enable,
   input  depth2,
   input  ws_packed,
   input  tilemapsize,
   input  [3:0] screenbase,
   input  [7:0] scrollx,
   input  [7:0] scrolly,
   input  usewindow,
   input  windowoutside,
   input  [7:0] winx0,
   input  [7:0] winy0,
   input  [7:0] winx1,
   input  [7:0] winy1,
   output [15:0] ram_address,
   input  [15:0] ram_data,
   input  ram_valid,
   output tileactive,
   output [3:0] tilepalette,
   output [3:0] tilecolor);
  wire [1:0] fetchstate;
  wire [1:0] fetchwait;
  wire [7:0] pixelcount;
  wire [15:0] tilemapaddress;
  wire [15:0] coloraddress;
  wire [15:0] tilemapbuf;
  wire [15:0] tilemapbuf_1;
  wire [7:0] posx;
  wire [7:0] posy;
  wire [9:0] tileindex;
  wire [2:0] tilex_1;
  wire [2:0] tiley;
  wire [31:0] colorbuf;
  wire [31:0] colorbuf_1;
  wire [7:0] wx0;
  wire [7:0] wy0;
  wire [7:0] wx1;
  wire [7:0] wy1;
  wire windowallow;
  wire [7:0] wxcheck;
  wire [2:0] n30073;
  wire [4:0] n30075;
  wire [4:0] n30076;
  wire [9:0] n30077;
  wire [4:0] n30078;
  wire [14:0] n30079;
  wire [15:0] n30081;
  wire n30082;
  wire [15:0] n30083;
  wire [4:0] n30085;
  wire [4:0] n30086;
  wire [9:0] n30087;
  wire [4:0] n30088;
  wire [14:0] n30089;
  wire [15:0] n30091;
  wire [12:0] n30092;
  wire [13:0] n30094;
  wire [15:0] n30096;
  wire [15:0] n30097;
  wire n30098;
  wire n30099;
  wire [15:0] n30100;
  wire [12:0] n30101;
  wire [14:0] n30103;
  wire [15:0] n30105;
  wire [15:0] n30106;
  wire n30107;
  wire n30108;
  wire n30109;
  wire [15:0] n30110;
  wire [12:0] n30111;
  wire [13:0] n30113;
  wire [15:0] n30115;
  wire [15:0] n30116;
  wire n30117;
  wire [15:0] n30118;
  wire [12:0] n30119;
  wire [14:0] n30121;
  wire [15:0] n30123;
  wire [15:0] n30124;
  wire n30126;
  wire [15:0] n30127;
  wire [13:0] n30128;
  wire [15:0] n30130;
  wire n30132;
  wire [15:0] n30133;
  wire [13:0] n30134;
  wire [15:0] n30136;
  wire n30137;
  wire [8:0] n30138;
  wire [9:0] n30139;
  wire n30140;
  wire [9:0] n30141;
  wire [8:0] n30142;
  wire [9:0] n30144;
  wire [2:0] n30145;
  wire [2:0] n30147;
  wire n30148;
  wire [2:0] n30149;
  wire [2:0] n30150;
  wire [2:0] n30151;
  wire [2:0] n30153;
  wire n30154;
  wire [2:0] n30155;
  wire [2:0] n30156;
  wire [31:0] n30160;
  wire n30162;
  wire [31:0] n30163;
  wire [31:0] n30165;
  wire [1:0] n30166;
  wire [1:0] n30168;
  wire [15:0] n30169;
  wire [1:0] n30170;
  wire [1:0] n30171;
  wire [15:0] n30172;
  wire n30174;
  wire [1:0] n30176;
  wire [15:0] n30177;
  wire [15:0] n30178;
  wire n30180;
  wire [1:0] n30182;
  wire [15:0] n30183;
  wire [15:0] n30184;
  wire n30186;
  wire n30188;
  wire [3:0] n30189;
  reg [1:0] n30191;
  reg [1:0] n30193;
  reg [15:0] n30195;
  wire [15:0] n30196;
  reg [15:0] n30198;
  wire [15:0] n30199;
  reg [15:0] n30201;
  wire n30202;
  wire n30203;
  wire n30204;
  wire n30205;
  wire n30206;
  wire n30207;
  wire n30208;
  wire n30209;
  wire n30210;
  wire n30211;
  wire n30212;
  wire n30213;
  wire n30214;
  wire n30215;
  wire n30216;
  wire n30219;
  wire n30221;
  wire n30223;
  wire n30225;
  wire n30226;
  wire n30227;
  wire n30228;
  wire n30229;
  wire n30230;
  wire n30231;
  wire n30232;
  wire n30233;
  wire n30236;
  wire n30237;
  wire n30238;
  wire [7:0] n30240;
  wire [7:0] n30241;
  wire [31:0] n30242;
  wire n30244;
  wire [31:0] n30245;
  wire [31:0] n30247;
  wire [7:0] n30248;
  wire [7:0] n30250;
  wire [7:0] n30252;
  wire [2:0] n30253;
  wire n30255;
  wire n30256;
  wire n30257;
  wire [15:0] n30258;
  wire [31:0] n30260;
  wire [31:0] n30261;
  wire n30269;
  wire n30270;
  wire [1:0] n30271;
  wire n30272;
  wire [1:0] n30273;
  wire [7:0] n30274;
  wire n30275;
  wire [15:0] n30276;
  wire [7:0] n30277;
  wire n30278;
  wire [31:0] n30279;
  wire [7:0] n30280;
  wire n30282;
  wire [1:0] n30284;
  wire [1:0] n30285;
  wire [7:0] n30287;
  wire [15:0] n30288;
  wire [7:0] n30289;
  wire [31:0] n30291;
  wire [7:0] n30293;
  wire [3:0] n30294;
  wire n30295;
  wire [30:0] n30296;
  wire [31:0] n30297;
  wire [31:0] n30299;
  wire [4:0] n30300;
  wire [2:0] n30304;
  wire [30:0] n30305;
  wire [31:0] n30306;
  wire [31:0] n30308;
  wire [4:0] n30309;
  wire [3:0] n30312;
  wire [30:0] n30313;
  wire [31:0] n30314;
  wire [31:0] n30316;
  wire [4:0] n30317;
  wire [30:0] n30320;
  wire [31:0] n30321;
  wire [31:0] n30323;
  wire [4:0] n30324;
  wire [1:0] n30327;
  wire [30:0] n30328;
  wire [31:0] n30329;
  wire [31:0] n30331;
  wire [4:0] n30332;
  wire [2:0] n30335;
  wire [30:0] n30336;
  wire [31:0] n30337;
  wire [31:0] n30339;
  wire [4:0] n30340;
  wire [3:0] n30343;
  wire [3:0] n30344;
  wire [1:0] n30345;
  wire [3:0] n30347;
  wire n30349;
  wire [1:0] n30350;
  wire [3:0] n30352;
  wire n30354;
  wire [1:0] n30355;
  wire [3:0] n30357;
  wire n30359;
  wire [1:0] n30360;
  wire [3:0] n30362;
  wire n30364;
  wire [1:0] n30365;
  wire [3:0] n30367;
  wire n30369;
  wire [1:0] n30370;
  wire [3:0] n30372;
  wire n30374;
  wire [1:0] n30375;
  wire [3:0] n30377;
  wire n30379;
  wire [1:0] n30380;
  wire [3:0] n30382;
  wire n30384;
  wire [7:0] n30385;
  reg [3:0] n30386;
  wire [3:0] n30387;
  wire n30389;
  wire [3:0] n30390;
  wire n30392;
  wire [3:0] n30393;
  wire n30395;
  wire [3:0] n30396;
  wire n30398;
  wire [3:0] n30399;
  wire n30401;
  wire [3:0] n30402;
  wire n30404;
  wire [3:0] n30405;
  wire n30407;
  wire [3:0] n30408;
  wire n30410;
  wire [7:0] n30411;
  reg [3:0] n30412;
  wire [3:0] n30413;
  wire [3:0] n30414;
  wire [1:0] n30418;
  wire [1:0] n30419;
  wire n30423;
  wire n30432;
  wire n30434;
  wire n30436;
  wire n30440;
  wire n30443;
  wire n30445;
  wire n30447;
  wire [31:0] n30449;
  wire n30451;
  wire n30453;
  wire n30455;
  wire n30457;
  wire n30459;
  wire n30461;
  wire n30463;
  wire n30502;
  reg n30503;
  wire [3:0] n30504;
  reg [3:0] n30505;
  wire [3:0] n30506;
  reg [3:0] n30507;
  wire [1:0] n30508;
  reg [1:0] n30509;
  wire [1:0] n30510;
  reg [1:0] n30511;
  wire [7:0] n30512;
  reg [7:0] n30513;
  wire [15:0] n30514;
  reg [15:0] n30515;
  wire [15:0] n30516;
  reg [15:0] n30517;
  wire [7:0] n30518;
  reg [7:0] n30519;
  wire [7:0] n30520;
  reg [7:0] n30521;
  wire [31:0] n30522;
  reg [31:0] n30523;
  wire [31:0] n30524;
  reg [31:0] n30525;
  wire [7:0] n30526;
  reg [7:0] n30527;
  wire [7:0] n30528;
  reg [7:0] n30529;
  wire [7:0] n30530;
  reg [7:0] n30531;
  wire [7:0] n30532;
  reg [7:0] n30533;
  wire n30534;
  reg n30535;
  wire [7:0] n30536;
  reg [7:0] n30537;
  wire n30538;
  wire n30539;
  wire n30540;
  wire n30541;
  wire n30542;
  wire n30543;
  assign ram_address = n30127;
  assign tileactive = n30503;
  assign tilepalette = n30505;
  assign tilecolor = n30507;
  // K1 starts in FETCHTILE. The VHDL integer subranges for both counters
  // have lower bound zero. These values must be explicit in Verilog,
  // even when the guest never enables a background layer.
  initial begin
    n30509 = 2'd0;
    n30511 = 2'd0;
    n30513 = 8'd0;
  end
  assign fetchstate = n30509;
  assign fetchwait = n30511;
  assign pixelcount = n30513;
  assign tilemapaddress = n30083;
  assign coloraddress = n30100;
  assign tilemapbuf = n30515;
  assign tilemapbuf_1 = n30517;
  assign posx = n30519;
  assign posy = n30521;
  assign tileindex = n30141;
  assign tilex_1 = n30155;
  assign tiley = n30149;
  assign colorbuf = n30523;
  assign colorbuf_1 = n30525;
  assign wx0 = n30527;
  assign wy0 = n30529;
  assign wx1 = n30531;
  assign wy1 = n30533;
  assign windowallow = n30535;
  assign wxcheck = n30537;
  assign n30073 = screenbase[2:0];
  assign n30075 = {2'b00, n30073};
  assign n30076 = posy[7:3];
  assign n30077 = {n30075, n30076};
  assign n30078 = posx[7:3];
  assign n30079 = {n30077, n30078};
  assign n30081 = {n30079, 1'b0};
  assign n30082 = ~iscolor;
  assign n30083 = n30082 ? n30081 : n30091;
  assign n30085 = {1'b0, screenbase};
  assign n30086 = posy[7:3];
  assign n30087 = {n30085, n30086};
  assign n30088 = posx[7:3];
  assign n30089 = {n30087, n30088};
  assign n30091 = {n30089, 1'b0};
  assign n30092 = {tileindex, tiley};
  assign n30094 = {n30092, 1'b0};
  assign n30096 = {2'b0, n30094};  // uext
  assign n30097 = 16'b0010000000000000 + n30096;
  assign n30098 = ~ws_packed;
  assign n30099 = n30098 & depth2;
  assign n30100 = n30099 ? n30097 : n30110;
  assign n30101 = {tileindex, tiley};
  assign n30103 = {n30101, 2'b00};
  assign n30105 = {1'b0, n30103};  // uext
  assign n30106 = 16'b0100000000000000 + n30105;
  assign n30107 = ~depth2;
  assign n30108 = ~ws_packed;
  assign n30109 = n30108 & n30107;
  assign n30110 = n30109 ? n30106 : n30118;
  assign n30111 = {tileindex, tiley};
  assign n30113 = {n30111, 1'b0};
  assign n30115 = {2'b0, n30113};  // uext
  assign n30116 = 16'b0010000000000000 + n30115;
  assign n30117 = ws_packed & depth2;
  assign n30118 = n30117 ? n30116 : n30124;
  assign n30119 = {tileindex, tiley};
  assign n30121 = {n30119, 2'b00};
  assign n30123 = {1'b0, n30121};  // uext
  assign n30124 = 16'b0100000000000000 + n30123;
  assign n30126 = fetchstate == 2'b00;
  assign n30127 = n30126 ? tilemapaddress : n30133;
  assign n30128 = coloraddress[15:2];
  assign n30130 = {n30128, 2'b00};
  assign n30132 = fetchstate == 2'b01;
  assign n30133 = n30132 ? n30130 : n30136;
  assign n30134 = coloraddress[15:2];
  assign n30136 = {n30134, 2'b10};
  assign n30137 = tilemapbuf[13];
  assign n30138 = tilemapbuf[8:0];
  assign n30139 = {n30137, n30138};
  assign n30140 = iscolor & tilemapsize;
  assign n30141 = n30140 ? n30139 : n30144;
  assign n30142 = tilemapbuf[8:0];
  assign n30144 = {1'b0, n30142};
  assign n30145 = posy[2:0];
  assign n30147 = 3'b111 - n30145;
  assign n30148 = tilemapbuf[15];
  assign n30149 = n30148 ? n30147 : n30150;
  assign n30150 = posy[2:0];
  assign n30151 = posx[2:0];
  assign n30153 = 3'b111 - n30151;
  assign n30154 = tilemapbuf_1[14];
  assign n30155 = n30154 ? n30153 : n30156;
  assign n30156 = posx[2:0];
  assign n30160 = {30'b0, fetchwait};  // uext
  assign n30162 = $signed(n30160) > $signed(32'b00000000000000000000000000000000);
  assign n30163 = {30'b0, fetchwait};  // uext
  assign n30165 = n30163 - 32'b00000000000000000000000000000001;
  assign n30166 = n30165[1:0];  // trunc
  assign n30168 = ram_valid ? 2'b01 : fetchstate;
  assign n30169 = ram_valid ? ram_data : tilemapbuf;
  assign n30170 = n30162 ? fetchstate : n30168;
  assign n30171 = n30162 ? n30166 : fetchwait;
  assign n30172 = n30162 ? tilemapbuf : n30169;
  assign n30174 = fetchstate == 2'b00;
  assign n30176 = ram_valid ? 2'b10 : fetchstate;
  assign n30177 = colorbuf[15:0];
  assign n30178 = ram_valid ? ram_data : n30177;
  assign n30180 = fetchstate == 2'b01;
  assign n30182 = ram_valid ? 2'b11 : fetchstate;
  assign n30183 = colorbuf[31:16];
  assign n30184 = ram_valid ? ram_data : n30183;
  assign n30186 = fetchstate == 2'b10;
  assign n30188 = fetchstate == 2'b11;
  assign n30189 = {n30188, n30186, n30180, n30174};
  always @*
    case (n30189)
      4'b1000: n30191 = fetchstate;
      4'b0100: n30191 = n30182;
      4'b0010: n30191 = n30176;
      4'b0001: n30191 = n30170;
      default: n30191 = 2'bX;
    endcase
  always @*
    case (n30189)
      4'b1000: n30193 = fetchwait;
      4'b0100: n30193 = fetchwait;
      4'b0010: n30193 = fetchwait;
      4'b0001: n30193 = n30171;
      default: n30193 = 2'bX;
    endcase
  always @*
    case (n30189)
      4'b1000: n30195 = tilemapbuf;
      4'b0100: n30195 = tilemapbuf;
      4'b0010: n30195 = tilemapbuf;
      4'b0001: n30195 = n30172;
      default: n30195 = 16'bX;
    endcase
  assign n30196 = colorbuf[15:0];
  always @*
    case (n30189)
      4'b1000: n30198 = n30196;
      4'b0100: n30198 = n30196;
      4'b0010: n30198 = n30178;
      4'b0001: n30198 = n30196;
      default: n30198 = 16'bX;
    endcase
  assign n30199 = colorbuf[31:16];
  always @*
    case (n30189)
      4'b1000: n30201 = n30199;
      4'b0100: n30201 = n30184;
      4'b0010: n30201 = n30199;
      4'b0001: n30201 = n30199;
      default: n30201 = 16'bX;
    endcase
  assign n30202 = $unsigned(wxcheck) >= $unsigned(wx0);
  assign n30203 = $unsigned(wxcheck) <= $unsigned(wx1);
  assign n30204 = n30203 & n30202;
  assign n30205 = $unsigned(wxcheck) >= $unsigned(wx1);
  assign n30206 = $unsigned(wxcheck) <= $unsigned(wx0);
  assign n30207 = n30206 & n30205;
  assign n30208 = n30204 | n30207;
  assign n30209 = $unsigned(liney) >= $unsigned(wy0);
  assign n30210 = $unsigned(liney) <= $unsigned(wy1);
  assign n30211 = n30210 & n30209;
  assign n30212 = $unsigned(liney) >= $unsigned(wy1);
  assign n30213 = $unsigned(liney) <= $unsigned(wy0);
  assign n30214 = n30213 & n30212;
  assign n30215 = n30211 | n30214;
  assign n30216 = windowoutside & usewindow;
  assign n30219 = n30216 ? 1'b0 : 1'b1;
  assign n30221 = n30215 ? n30219 : 1'b1;
  assign n30223 = n30208 ? n30221 : 1'b1;
  assign n30225 = $unsigned(wxcheck) < $unsigned(wx0);
  assign n30226 = $unsigned(wxcheck) > $unsigned(wx1);
  assign n30227 = n30225 | n30226;
  assign n30228 = $unsigned(liney) < $unsigned(wy0);
  assign n30229 = n30227 | n30228;
  assign n30230 = $unsigned(liney) > $unsigned(wy1);
  assign n30231 = n30229 | n30230;
  assign n30232 = ~windowoutside;
  assign n30233 = n30232 & usewindow;
  assign n30236 = n30233 & n30231;
  assign n30237 = n30236 ? 1'b0 : n30223;
  assign n30238 = enable & startline;
  assign n30240 = scrollx - 8'b00001000;
  assign n30241 = liney + scrolly;
  assign n30242 = {24'b0, pixelcount};  // uext
  assign n30244 = $signed(n30242) < $signed(32'b00000000000000000000000011111010);
  assign n30245 = {24'b0, pixelcount};  // uext
  assign n30247 = n30245 + 32'b00000000000000000000000000000001;
  assign n30248 = n30247[7:0];  // trunc
  assign n30250 = posx + 8'b00000001;
  assign n30252 = wxcheck + 8'b00000001;
  assign n30253 = posx[2:0];
  assign n30255 = n30253 == 3'b111;
  assign n30256 = tiley[0];
  assign n30257 = n30256 & depth2;
  assign n30258 = colorbuf[31:16];
  assign n30260 = {16'b0000000000000000, n30258};
  assign n30261 = n30257 ? n30260 : colorbuf;
  assign n30269 = n30244 ? windowallow : 1'b0;
  assign n30270 = n30255 & n30244;
  assign n30271 = n30270 ? 2'b00 : n30191;
  assign n30272 = n30255 & n30244;
  assign n30273 = n30272 ? 2'b11 : n30193;
  assign n30274 = n30244 ? n30248 : pixelcount;
  assign n30275 = n30255 & n30244;
  assign n30276 = n30275 ? tilemapbuf : tilemapbuf_1;
  assign n30277 = n30244 ? n30250 : posx;
  assign n30278 = n30255 & n30244;
  assign n30279 = n30278 ? n30261 : colorbuf_1;
  assign n30280 = n30244 ? n30252 : wxcheck;
  assign n30282 = n30238 ? 1'b0 : n30269;
  assign n30284 = n30238 ? n30191 : n30271;
  assign n30285 = n30238 ? n30193 : n30273;
  assign n30287 = n30238 ? 8'b00000000 : n30274;
  assign n30288 = n30238 ? tilemapbuf_1 : n30276;
  assign n30289 = n30238 ? n30240 : n30277;
  assign n30291 = n30238 ? colorbuf_1 : n30279;
  assign n30293 = n30238 ? 8'b11110001 : n30280;
  assign n30294 = tilemapbuf_1[12:9];
  assign n30295 = ~ws_packed;
  assign n30296 = {28'b0, tilex_1};  // uext
  assign n30297 = {1'b0, n30296};  // uext
  assign n30299 = 32'b00000000000000000000000000001111 - n30297;
  assign n30300 = n30299[4:0];  // trunc
  assign n30304 = {2'b00, n30538};
  assign n30305 = {28'b0, tilex_1};  // uext
  assign n30306 = {1'b0, n30305};  // uext
  assign n30308 = 32'b00000000000000000000000000000111 - n30306;
  assign n30309 = n30308[4:0];  // trunc
  assign n30312 = {n30304, n30539};
  assign n30313 = {28'b0, tilex_1};  // uext
  assign n30314 = {1'b0, n30313};  // uext
  assign n30316 = 32'b00000000000000000000000000011111 - n30314;
  assign n30317 = n30316[4:0];  // trunc
  assign n30320 = {28'b0, tilex_1};  // uext
  assign n30321 = {1'b0, n30320};  // uext
  assign n30323 = 32'b00000000000000000000000000010111 - n30321;
  assign n30324 = n30323[4:0];  // trunc
  assign n30327 = {n30540, n30541};
  assign n30328 = {28'b0, tilex_1};  // uext
  assign n30329 = {1'b0, n30328};  // uext
  assign n30331 = 32'b00000000000000000000000000001111 - n30329;
  assign n30332 = n30331[4:0];  // trunc
  assign n30335 = {n30327, n30542};
  assign n30336 = {28'b0, tilex_1};  // uext
  assign n30337 = {1'b0, n30336};  // uext
  assign n30339 = 32'b00000000000000000000000000000111 - n30337;
  assign n30340 = n30339[4:0];  // trunc
  assign n30343 = {n30335, n30543};
  assign n30344 = depth2 ? n30312 : n30343;
  assign n30345 = colorbuf_1[7:6];
  assign n30347 = {2'b00, n30345};
  assign n30349 = tilex_1 == 3'b000;
  assign n30350 = colorbuf_1[5:4];
  assign n30352 = {2'b00, n30350};
  assign n30354 = tilex_1 == 3'b001;
  assign n30355 = colorbuf_1[3:2];
  assign n30357 = {2'b00, n30355};
  assign n30359 = tilex_1 == 3'b010;
  assign n30360 = colorbuf_1[1:0];
  assign n30362 = {2'b00, n30360};
  assign n30364 = tilex_1 == 3'b011;
  assign n30365 = colorbuf_1[15:14];
  assign n30367 = {2'b00, n30365};
  assign n30369 = tilex_1 == 3'b100;
  assign n30370 = colorbuf_1[13:12];
  assign n30372 = {2'b00, n30370};
  assign n30374 = tilex_1 == 3'b101;
  assign n30375 = colorbuf_1[11:10];
  assign n30377 = {2'b00, n30375};
  assign n30379 = tilex_1 == 3'b110;
  assign n30380 = colorbuf_1[9:8];
  assign n30382 = {2'b00, n30380};
  assign n30384 = tilex_1 == 3'b111;
  assign n30385 = {n30384, n30379, n30374, n30369, n30364, n30359, n30354, n30349};
  always @*
    case (n30385)
      8'b10000000: n30386 = n30382;
      8'b01000000: n30386 = n30377;
      8'b00100000: n30386 = n30372;
      8'b00010000: n30386 = n30367;
      8'b00001000: n30386 = n30362;
      8'b00000100: n30386 = n30357;
      8'b00000010: n30386 = n30352;
      8'b00000001: n30386 = n30347;
      default: n30386 = n30507;
    endcase
  assign n30387 = colorbuf_1[7:4];
  assign n30389 = tilex_1 == 3'b000;
  assign n30390 = colorbuf_1[3:0];
  assign n30392 = tilex_1 == 3'b001;
  assign n30393 = colorbuf_1[15:12];
  assign n30395 = tilex_1 == 3'b010;
  assign n30396 = colorbuf_1[11:8];
  assign n30398 = tilex_1 == 3'b011;
  assign n30399 = colorbuf_1[23:20];
  assign n30401 = tilex_1 == 3'b100;
  assign n30402 = colorbuf_1[19:16];
  assign n30404 = tilex_1 == 3'b101;
  assign n30405 = colorbuf_1[31:28];
  assign n30407 = tilex_1 == 3'b110;
  assign n30408 = colorbuf_1[27:24];
  assign n30410 = tilex_1 == 3'b111;
  assign n30411 = {n30410, n30407, n30404, n30401, n30398, n30395, n30392, n30389};
  always @*
    case (n30411)
      8'b10000000: n30412 = n30408;
      8'b01000000: n30412 = n30405;
      8'b00100000: n30412 = n30402;
      8'b00010000: n30412 = n30399;
      8'b00001000: n30412 = n30396;
      8'b00000100: n30412 = n30393;
      8'b00000010: n30412 = n30390;
      8'b00000001: n30412 = n30387;
      default: n30412 = n30507;
    endcase
  assign n30413 = depth2 ? n30386 : n30412;
  assign n30414 = n30295 ? n30344 : n30413;
  assign n30418 = ce ? n30284 : n30191;
  assign n30419 = ce ? n30285 : n30193;
  assign n30423 = n30238 & ce;
  assign n30432 = ce & ws_step;
  assign n30434 = ce & ws_step;
  assign n30436 = ce & ws_step;
  assign n30440 = ce & ws_step;
  assign n30443 = ce & ws_step;
  assign n30445 = ce & ws_step;
  assign n30447 = n30423 & ws_step;
  assign n30449 = {n30201, n30198};
  assign n30451 = ce & ws_step;
  assign n30453 = ce & ws_step;
  assign n30455 = ce & ws_step;
  assign n30457 = ce & ws_step;
  assign n30459 = ce & ws_step;
  assign n30461 = ce & ws_step;
  assign n30463 = ce & ws_step;
  assign n30502 = n30432 ? n30282 : n30503;
  always @(posedge clk)
    n30503 <= n30502;
  initial
    n30503 = 1'b0;
  assign n30504 = n30434 ? n30294 : n30505;
  always @(posedge clk)
    n30505 <= n30504;
  initial
    n30505 = 4'b0000;
  assign n30506 = n30436 ? n30414 : n30507;
  always @(posedge clk)
    n30507 <= n30506;
  initial
    n30507 = 4'b0000;
  assign n30508 = ws_step ? n30418 : fetchstate;
  always @(posedge clk)
    n30509 <= n30508;
  assign n30510 = ws_step ? n30419 : fetchwait;
  always @(posedge clk)
    n30511 <= n30510;
  assign n30512 = n30440 ? n30287 : pixelcount;
  always @(posedge clk)
    n30513 <= n30512;
  assign n30514 = ws_step ? n30195 : tilemapbuf;
  always @(posedge clk)
    n30515 <= n30514;
  initial
    n30515 = 16'b0000000000000000;
  assign n30516 = n30443 ? n30288 : tilemapbuf_1;
  always @(posedge clk)
    n30517 <= n30516;
  initial
    n30517 = 16'b0000000000000000;
  assign n30518 = n30445 ? n30289 : posx;
  always @(posedge clk)
    n30519 <= n30518;
  initial
    n30519 = 8'b00000000;
  assign n30520 = n30447 ? n30241 : posy;
  always @(posedge clk)
    n30521 <= n30520;
  initial
    n30521 = 8'b00000000;
  assign n30522 = ws_step ? n30449 : colorbuf;
  always @(posedge clk)
    n30523 <= n30522;
  initial
    n30523 = 32'b00000000000000000000000000000000;
  assign n30524 = n30451 ? n30291 : colorbuf_1;
  always @(posedge clk)
    n30525 <= n30524;
  initial
    n30525 = 32'b00000000000000000000000000000000;
  assign n30526 = n30453 ? winx0 : wx0;
  always @(posedge clk)
    n30527 <= n30526;
  initial
    n30527 = 8'b00000000;
  assign n30528 = n30455 ? winy0 : wy0;
  always @(posedge clk)
    n30529 <= n30528;
  initial
    n30529 = 8'b00000000;
  assign n30530 = n30457 ? winx1 : wx1;
  always @(posedge clk)
    n30531 <= n30530;
  initial
    n30531 = 8'b00000000;
  assign n30532 = n30459 ? winy1 : wy1;
  always @(posedge clk)
    n30533 <= n30532;
  initial
    n30533 = 8'b00000000;
  assign n30534 = n30461 ? n30237 : windowallow;
  always @(posedge clk)
    n30535 <= n30534;
  initial
    n30535 = 1'b0;
  assign n30536 = n30463 ? n30293 : wxcheck;
  always @(posedge clk)
    n30537 <= n30536;
  initial
    n30537 = 8'b00000000;
  assign n30538 = colorbuf_1[n30300 * 1 +: 1]; //(Bmux)
  assign n30539 = colorbuf_1[n30309 * 1 +: 1]; //(Bmux)
  assign n30540 = colorbuf_1[n30317 * 1 +: 1]; //(Bmux)
  assign n30541 = colorbuf_1[n30324 * 1 +: 1]; //(Bmux)
  assign n30542 = colorbuf_1[n30332 * 1 +: 1]; //(Bmux)
  assign n30543 = colorbuf_1[n30340 * 1 +: 1]; //(Bmux)
endmodule
