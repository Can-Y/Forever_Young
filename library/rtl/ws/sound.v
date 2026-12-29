// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_sound
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   output [15:0] ram_addr,
   input  [15:0] ram_dataread,
   input  ram_valid,
   input  [7:0] sounddmavalue,
   input  sounddmach2,
   input  sounddmach5,
   output [15:0] audio_l,
   output [15:0] audio_r,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [63:0] reg_wired_or;
  wire [7:0] snd_wave_base;
  wire [7:0] snd_ctrl;
  wire [7:0] snd_output;
  wire [7:0] snd_output_back;
  wire [19:0] samplepos;
  wire [15:0] channeldata;
  wire [1:0] channelrrb;
  wire [1:0] channelrrb_last;
  wire [3:0] samplerequest;
  wire [3:0] sampleread;
  wire [3:0] channelvalid;
  wire [35:0] soundoutl;
  wire [35:0] soundoutr;
  wire soundenable5;
  wire [12:0] soundoutl5;
  wire [12:0] soundoutr5;
  wire [127:0] ss_wired_or;
  wire [7:0] gh_isnd_wave_base__bus_dout ;
  wire [7:0] gh_isnd_wave_base__dout ;
  wire gh_isnd_wave_base__written ;
  wire [7:0] gh_isnd_ctrl__bus_dout ;
  wire [7:0] gh_isnd_ctrl__dout ;
  wire gh_isnd_ctrl__written ;
  wire [7:0] gh_isnd_output__bus_dout ;
  wire [7:0] gh_isnd_output__dout ;
  wire gh_isnd_output__written ;
  wire [3:0] n16979;
  wire [7:0] n16981;
  wire [7:0] n16985;
  wire [7:0] n16986;
  wire [7:0] n16987;
  wire [7:0] n16988;
  wire [7:0] n16989;
  wire [7:0] n16990;
  wire [7:0] n16991;
  wire [7:0] n16992;
  wire [7:0] n16993;
  wire [7:0] n16994;
  wire [7:0] n16995;
  wire [7:0] n16996;
  wire [7:0] n16997;
  wire [7:0] n16998;
  wire [7:0] n16999;
  wire [63:0] n17004;
  wire [63:0] n17005;
  wire [63:0] n17006;
  wire n17011;
  wire n17012;
  wire n17015;
  wire n17016;
  wire n17017;
  wire n17018;
  wire n17019;
  wire n17020;
  wire n17023;
  wire n17024;
  wire n17025;
  wire n17026;
  wire n17027;
  wire n17028;
  wire n17031;
  wire n17032;
  wire n17033;
  wire n17034;
  wire n17035;
  wire n17036;
  wire n17039;
  wire n17040;
  wire n17041;
  wire n17042;
  wire [1:0] n17044;
  wire [1:0] n17047;
  wire [1:0] n17052;
  wire [3:0] n17054;
  wire n17057;
  wire [1:0] n17060;
  wire [3:0] n17062;
  wire n17065;
  wire [1:0] n17068;
  wire [3:0] n17070;
  wire n17073;
  wire [1:0] n17076;
  wire [3:0] n17078;
  wire n17081;
  wire [3:0] n17082;
  reg [15:0] n17083;
  wire [1:0] n17086;
  wire [1:0] n17091;
  wire [3:0] n17093;
  wire [3:0] n17096;
  wire [3:0] n17097;
  wire [9:0] n17099;
  wire [11:0] n17100;
  wire [1:0] n17103;
  wire [3:0] n17107;
  wire [15:0] n17108;
  wire [1:0] n17111;
  wire [1:0] n17115;
  wire [3:0] n17118;
  wire [3:0] n17124;
  wire [3:0] n17125;
  wire [3:0] n17126;
  wire [3:0] n17127;
  wire n17128;
  wire n17130;
  wire n17132;
  wire n17134;
  wire [7:0] gh_isound_module1__regbus_dout ;
  wire gh_isound_module1__samplerequest ;
  wire [4:0] gh_isound_module1__sampleposreq ;
  wire [8:0] gh_isound_module1__soundoutl ;
  wire [8:0] gh_isound_module1__soundoutr ;
  wire [3:0] n17154;
  wire n17155;
  wire [7:0] gh_isound_module2__regbus_dout ;
  wire gh_isound_module2__samplerequest ;
  wire [4:0] gh_isound_module2__sampleposreq ;
  wire [8:0] gh_isound_module2__soundoutl ;
  wire [8:0] gh_isound_module2__soundoutr ;
  wire n17158;
  wire [3:0] n17162;
  wire n17163;
  wire [7:0] gh_isound_module3__regbus_dout ;
  wire gh_isound_module3__samplerequest ;
  wire [4:0] gh_isound_module3__sampleposreq ;
  wire [8:0] gh_isound_module3__soundoutl ;
  wire [8:0] gh_isound_module3__soundoutr ;
  wire [63:0] gh_isound_module3__ssbus_dout ;
  wire n17166;
  wire [3:0] n17170;
  wire n17171;
  wire [7:0] gh_isound_module4__regbus_dout ;
  wire gh_isound_module4__samplerequest ;
  wire [4:0] gh_isound_module4__sampleposreq ;
  wire [8:0] gh_isound_module4__soundoutl ;
  wire [8:0] gh_isound_module4__soundoutr ;
  wire [63:0] gh_isound_module4__ssbus_dout ;
  wire n17175;
  wire [3:0] n17179;
  wire n17180;
  wire [7:0] gh_isound_module5__regbus_dout ;
  wire n17193;
  wire [8:0] n17194;
  wire [31:0] n17195;
  wire [31:0] n17197;
  wire [15:0] n17198;
  wire [8:0] n17199;
  wire [31:0] n17200;
  wire [31:0] n17202;
  wire [15:0] n17203;
  wire [15:0] n17205;
  wire [15:0] n17208;
  wire n17210;
  wire [31:0] n17211;
  wire [8:0] n17212;
  wire [31:0] n17213;
  wire [31:0] n17214;
  wire [15:0] n17215;
  wire [31:0] n17216;
  wire [8:0] n17217;
  wire [31:0] n17218;
  wire [31:0] n17219;
  wire [15:0] n17220;
  wire [15:0] n17221;
  wire [15:0] n17222;
  wire n17223;
  wire [31:0] n17224;
  wire [8:0] n17225;
  wire [31:0] n17226;
  wire [31:0] n17227;
  wire [15:0] n17228;
  wire [31:0] n17229;
  wire [8:0] n17230;
  wire [31:0] n17231;
  wire [31:0] n17232;
  wire [15:0] n17233;
  wire [15:0] n17234;
  wire [15:0] n17235;
  wire n17236;
  wire [31:0] n17237;
  wire [8:0] n17238;
  wire [31:0] n17239;
  wire [31:0] n17240;
  wire [15:0] n17241;
  wire [31:0] n17242;
  wire [8:0] n17243;
  wire [31:0] n17244;
  wire [31:0] n17245;
  wire [15:0] n17246;
  wire [15:0] n17247;
  wire [15:0] n17248;
  wire [31:0] n17249;
  wire [31:0] n17250;
  wire [31:0] n17251;
  wire [15:0] n17252;
  wire [31:0] n17253;
  wire [31:0] n17254;
  wire [31:0] n17255;
  wire [15:0] n17256;
  wire [15:0] n17257;
  wire [15:0] n17258;
  wire n17259;
  wire [31:0] n17260;
  wire [31:0] n17262;
  wire [15:0] n17263;
  wire [31:0] n17264;
  wire [31:0] n17266;
  wire [15:0] n17267;
  wire n17268;
  wire [31:0] n17269;
  wire [31:0] n17270;
  wire [31:0] n17271;
  wire [15:0] n17272;
  wire [1:0] n17273;
  wire [31:0] n17274;
  wire [31:0] n17276;
  wire [15:0] n17277;
  wire [31:0] n17278;
  wire [31:0] n17280;
  wire [15:0] n17281;
  wire n17283;
  wire [31:0] n17284;
  wire [31:0] n17286;
  wire [15:0] n17287;
  wire [31:0] n17288;
  wire [31:0] n17290;
  wire [15:0] n17291;
  wire n17293;
  wire [31:0] n17294;
  wire [31:0] n17296;
  wire [15:0] n17297;
  wire [31:0] n17298;
  wire [31:0] n17300;
  wire [15:0] n17301;
  wire n17303;
  wire [31:0] n17304;
  wire [31:0] n17306;
  wire [15:0] n17307;
  wire [31:0] n17308;
  wire [31:0] n17310;
  wire [15:0] n17311;
  wire n17313;
  wire [3:0] n17314;
  reg [15:0] n17315;
  reg [15:0] n17316;
  wire [15:0] n17317;
  wire [15:0] n17318;
  wire [15:0] n17320;
  wire [15:0] n17321;
  wire [15:0] n17323;
  wire [15:0] n17324;
  wire [15:0] n17328;
  wire [15:0] n17330;
  wire [63:0] n17346;
  wire [19:0] n17347;
  wire [3:0] n17348;
  wire [35:0] n17349;
  wire [35:0] n17350;
  wire [127:0] n17351;
  wire [15:0] n17352;
  reg [15:0] n17353;
  wire [15:0] n17354;
  reg [15:0] n17355;
  wire [15:0] n17356;
  reg [15:0] n17357;
  wire [15:0] n17358;
  reg [15:0] n17359;
  wire [1:0] n17360;
  reg [1:0] n17361;
  wire [1:0] n17362;
  reg [1:0] n17363;
  wire [3:0] n17364;
  reg [3:0] n17365;
  wire [3:0] n17366;
  reg [3:0] n17367;
  wire [4:0] n17368;
  wire [1:0] n17369;
  wire n17370;
  wire n17371;
  wire n17372;
  wire n17373;
  wire n17374;
  wire n17375;
  wire n17376;
  wire n17377;
  wire [3:0] n17378;
  wire [3:0] n17379;
  wire [3:0] n17380;
  wire [3:0] n17381;
  wire [3:0] n17382;
  wire [3:0] n17383;
  wire [3:0] n17384;
  wire [3:0] n17385;
  wire [15:0] n17386;
  wire n17387;
  wire n17388;
  wire n17389;
  wire n17390;
  wire n17391;
  wire n17392;
  wire n17393;
  wire n17394;
  wire [3:0] n17395;
  wire [3:0] n17396;
  wire [3:0] n17397;
  wire [3:0] n17398;
  wire [3:0] n17399;
  wire [3:0] n17400;
  wire [3:0] n17401;
  wire [3:0] n17402;
  wire [15:0] n17403;
  wire n17404;
  wire n17405;
  wire n17406;
  wire n17407;
  wire n17408;
  wire n17409;
  wire n17410;
  wire n17411;
  wire [3:0] n17412;
  wire [3:0] n17413;
  wire [3:0] n17414;
  wire [3:0] n17415;
  wire [3:0] n17416;
  wire [3:0] n17417;
  wire [3:0] n17418;
  wire [3:0] n17419;
  wire [15:0] n17420;
  wire n17421;
  wire n17422;
  wire n17423;
  wire n17424;
  wire n17425;
  wire n17426;
  wire n17427;
  wire n17428;
  wire [3:0] n17429;
  wire [3:0] n17430;
  wire [3:0] n17431;
  wire [3:0] n17432;
  wire [3:0] n17433;
  wire [3:0] n17434;
  wire [3:0] n17435;
  wire [3:0] n17436;
  wire [15:0] n17437;
  wire n17438;
  wire n17439;
  wire n17440;
  wire n17441;
  wire n17442;
  wire n17443;
  wire n17444;
  wire n17445;
  wire n17446;
  wire n17447;
  wire n17448;
  wire n17449;
  wire n17450;
  wire n17451;
  wire n17452;
  wire n17453;
  wire n17454;
  wire [3:0] n17455;
  wire [17:0] n17456;
  wire [19:0] n17458;
  wire [4:0] n17459;
  wire [2:0] n17460;
  wire n17461;
  wire n17462;
  wire n17463;
  wire n17464;
  wire n17465;
  wire n17466;
  wire n17467;
  wire n17468;
  wire n17469;
  wire n17470;
  wire n17471;
  wire n17472;
  wire n17473;
  wire n17474;
  wire n17475;
  wire n17476;
  wire n17477;
  wire [3:0] n17478;
  assign regbus_dout = n16999;
  assign ram_addr = n17353;
  assign audio_l = n17355;
  assign audio_r = n17357;
  assign ssbus_dout = n17006;
  assign reg_wired_or = n17346;
  assign snd_wave_base = gh_isnd_wave_base__dout ;
  assign snd_ctrl = gh_isnd_ctrl__dout ;
  assign snd_output = gh_isnd_output__dout ;
  assign snd_output_back = n16981;
  assign samplepos = n17347;
  assign channeldata = n17359;
  assign channelrrb = n17361;
  assign channelrrb_last = n17363;
  assign samplerequest = n17348;
  assign sampleread = n17365;
  assign channelvalid = n17367;
  assign soundoutl = n17349;
  assign soundoutr = n17350;
  assign ss_wired_or = n17351;
  wsu_ereg_36 isnd_wave_base (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_wave_base),
    .bus_dout(gh_isnd_wave_base__bus_dout ),
    .dout(gh_isnd_wave_base__dout ),
    .written());
  wsu_ereg_35 isnd_ctrl (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_ctrl),
    .bus_dout(gh_isnd_ctrl__bus_dout ),
    .dout(gh_isnd_ctrl__dout ),
    .written());
  wsu_ereg_34 isnd_output (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_output_back),
    .bus_dout(gh_isnd_output__bus_dout ),
    .dout(gh_isnd_output__dout ),
    .written());
  assign n16979 = snd_output[3:0];
  assign n16981 = {4'b1000, n16979};
  assign n16985 = reg_wired_or[63:56];
  assign n16986 = reg_wired_or[55:48];
  assign n16987 = n16985 | n16986;
  assign n16988 = reg_wired_or[47:40];
  assign n16989 = n16987 | n16988;
  assign n16990 = reg_wired_or[39:32];
  assign n16991 = n16989 | n16990;
  assign n16992 = reg_wired_or[31:24];
  assign n16993 = n16991 | n16992;
  assign n16994 = reg_wired_or[23:16];
  assign n16995 = n16993 | n16994;
  assign n16996 = reg_wired_or[15:8];
  assign n16997 = n16995 | n16996;
  assign n16998 = reg_wired_or[7:0];
  assign n16999 = n16997 | n16998;
  assign n17004 = ss_wired_or[127:64];
  assign n17005 = ss_wired_or[63:0];
  assign n17006 = n17004 | n17005;
  assign n17011 = samplerequest[3];
  assign n17012 = ~n17011;
  assign n17015 = sampleread[3];
  assign n17016 = n17012 ? 1'b0 : n17015;
  assign n17017 = channelvalid[3];
  assign n17018 = n17012 ? 1'b0 : n17017;
  assign n17019 = samplerequest[2];
  assign n17020 = ~n17019;
  assign n17023 = sampleread[2];
  assign n17024 = n17020 ? 1'b0 : n17023;
  assign n17025 = channelvalid[2];
  assign n17026 = n17020 ? 1'b0 : n17025;
  assign n17027 = samplerequest[1];
  assign n17028 = ~n17027;
  assign n17031 = sampleread[1];
  assign n17032 = n17028 ? 1'b0 : n17031;
  assign n17033 = channelvalid[1];
  assign n17034 = n17028 ? 1'b0 : n17033;
  assign n17035 = samplerequest[0];
  assign n17036 = ~n17035;
  assign n17039 = sampleread[0];
  assign n17040 = n17036 ? 1'b0 : n17039;
  assign n17041 = channelvalid[0];
  assign n17042 = n17036 ? 1'b0 : n17041;
  assign n17044 = channelrrb + 2'b01;
  assign n17047 = 2'b11 - channelrrb_last;
  assign n17052 = 2'b11 - channelrrb_last;
  assign n17054 = ram_dataread[3:0];
  assign n17057 = n17369 == 2'b00;
  assign n17060 = 2'b11 - channelrrb_last;
  assign n17062 = ram_dataread[7:4];
  assign n17065 = n17369 == 2'b01;
  assign n17068 = 2'b11 - channelrrb_last;
  assign n17070 = ram_dataread[11:8];
  assign n17073 = n17369 == 2'b10;
  assign n17076 = 2'b11 - channelrrb_last;
  assign n17078 = ram_dataread[15:12];
  assign n17081 = n17369 == 2'b11;
  assign n17082 = {n17081, n17073, n17065, n17057};
  always @*
    case (n17082)
      4'b1000: n17083 = n17437;
      4'b0100: n17083 = n17420;
      4'b0010: n17083 = n17403;
      4'b0001: n17083 = n17386;
      default: n17083 = channeldata;
    endcase
  assign n17086 = 2'b11 - channelrrb_last;
  assign n17091 = 2'b11 - channelrrb_last;
  assign n17093 = {n17018, n17026, n17034, n17042};
  assign n17096 = {n17018, n17026, n17034, n17042};
  assign n17097 = n17438 ? n17455 : n17096;
  assign n17099 = {2'b00, snd_wave_base};
  assign n17100 = {n17099, channelrrb};
  assign n17103 = 2'b11 - channelrrb;
  assign n17107 = {n17460, 1'b0};
  assign n17108 = {n17100, n17107};
  assign n17111 = 2'b11 - channelrrb;
  assign n17115 = 2'b11 - channelrrb;
  assign n17118 = {n17016, n17024, n17032, n17040};
  assign n17124 = {n17016, n17024, n17032, n17040};
  assign n17125 = ram_valid ? n17478 : n17124;
  assign n17126 = {n17018, n17026, n17034, n17042};
  assign n17127 = ram_valid ? n17097 : n17126;
  assign n17128 = ram_valid & ws_step;
  assign n17130 = ram_valid & ws_step;
  assign n17132 = ram_valid & ws_step;
  assign n17134 = ram_valid & ws_step;
  wsu_sound_module1 isound_module1 (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .channeldata(n17154),
    .channelvalid(n17155),
    .regbus_dout(gh_isound_module1__regbus_dout ),
    .samplerequest(gh_isound_module1__samplerequest ),
    .sampleposreq(gh_isound_module1__sampleposreq ),
    .soundoutl(gh_isound_module1__soundoutl ),
    .soundoutr(gh_isound_module1__soundoutr ));
  assign n17154 = channeldata[15:12];
  assign n17155 = channelvalid[3];
  wsu_sound_module2 isound_module2 (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .usevoice(n17158),
    .sounddmavalue(sounddmavalue),
    .sounddmavalid(sounddmach2),
    .ssbus_rst(ssbus_rst),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .channeldata(n17162),
    .channelvalid(n17163),
    .regbus_dout(gh_isound_module2__regbus_dout ),
    .samplerequest(gh_isound_module2__samplerequest ),
    .sampleposreq(gh_isound_module2__sampleposreq ),
    .soundoutl(gh_isound_module2__soundoutl ),
    .soundoutr(gh_isound_module2__soundoutr ));
  assign n17158 = snd_ctrl[5];
  assign n17162 = channeldata[11:8];
  assign n17163 = channelvalid[2];
  wsu_sound_module3 isound_module3 (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .usesweep(n17166),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .channeldata(n17170),
    .channelvalid(n17171),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(gh_isound_module3__regbus_dout ),
    .samplerequest(gh_isound_module3__samplerequest ),
    .sampleposreq(gh_isound_module3__sampleposreq ),
    .soundoutl(gh_isound_module3__soundoutl ),
    .soundoutr(gh_isound_module3__soundoutr ),
    .ssbus_dout(gh_isound_module3__ssbus_dout ));
  assign n17166 = snd_ctrl[6];
  assign n17170 = channeldata[7:4];
  assign n17171 = channelvalid[1];
  wsu_sound_module4 isound_module4 (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .usenoise(n17175),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .channeldata(n17179),
    .channelvalid(n17180),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(gh_isound_module4__regbus_dout ),
    .samplerequest(gh_isound_module4__samplerequest ),
    .sampleposreq(gh_isound_module4__sampleposreq ),
    .soundoutl(gh_isound_module4__soundoutl ),
    .soundoutr(gh_isound_module4__soundoutr ),
    .ssbus_dout(gh_isound_module4__ssbus_dout ));
  assign n17175 = snd_ctrl[7];
  assign n17179 = channeldata[3:0];
  assign n17180 = channelvalid[0];
  wsu_sound_module5 isound_module5 (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .sounddmavalue(sounddmavalue),
    .sounddmavalid(sounddmach5),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .regbus_dout(gh_isound_module5__regbus_dout ),
    .soundenable(soundenable5),
    .soundoutl(soundoutl5),
    .soundoutr(soundoutr5));
  assign n17193 = snd_ctrl[0];
  assign n17194 = soundoutl[35:27];
  assign n17195 = {{23{n17194[8]}}, n17194}; // sext
  assign n17197 = 32'b00000000000000000000000000000000 + n17195;
  assign n17198 = n17197[15:0];  // trunc
  assign n17199 = soundoutr[35:27];
  assign n17200 = {{23{n17199[8]}}, n17199}; // sext
  assign n17202 = 32'b00000000000000000000000000000000 + n17200;
  assign n17203 = n17202[15:0];  // trunc
  assign n17205 = n17193 ? n17198 : 16'b0000000000000000;
  assign n17208 = n17193 ? n17203 : 16'b0000000000000000;
  assign n17210 = snd_ctrl[1];
  assign n17211 = {{16{n17205[15]}}, n17205}; // sext
  assign n17212 = soundoutl[26:18];
  assign n17213 = {{23{n17212[8]}}, n17212}; // sext
  assign n17214 = n17211 + n17213;
  assign n17215 = n17214[15:0];  // trunc
  assign n17216 = {{16{n17208[15]}}, n17208}; // sext
  assign n17217 = soundoutr[26:18];
  assign n17218 = {{23{n17217[8]}}, n17217}; // sext
  assign n17219 = n17216 + n17218;
  assign n17220 = n17219[15:0];  // trunc
  assign n17221 = n17210 ? n17215 : n17205;
  assign n17222 = n17210 ? n17220 : n17208;
  assign n17223 = snd_ctrl[2];
  assign n17224 = {{16{n17221[15]}}, n17221}; // sext
  assign n17225 = soundoutl[17:9];
  assign n17226 = {{23{n17225[8]}}, n17225}; // sext
  assign n17227 = n17224 + n17226;
  assign n17228 = n17227[15:0];  // trunc
  assign n17229 = {{16{n17222[15]}}, n17222}; // sext
  assign n17230 = soundoutr[17:9];
  assign n17231 = {{23{n17230[8]}}, n17230}; // sext
  assign n17232 = n17229 + n17231;
  assign n17233 = n17232[15:0];  // trunc
  assign n17234 = n17223 ? n17228 : n17221;
  assign n17235 = n17223 ? n17233 : n17222;
  assign n17236 = snd_ctrl[3];
  assign n17237 = {{16{n17234[15]}}, n17234}; // sext
  assign n17238 = soundoutl[8:0];
  assign n17239 = {{23{n17238[8]}}, n17238}; // sext
  assign n17240 = n17237 + n17239;
  assign n17241 = n17240[15:0];  // trunc
  assign n17242 = {{16{n17235[15]}}, n17235}; // sext
  assign n17243 = soundoutr[8:0];
  assign n17244 = {{23{n17243[8]}}, n17243}; // sext
  assign n17245 = n17242 + n17244;
  assign n17246 = n17245[15:0];  // trunc
  assign n17247 = n17236 ? n17241 : n17234;
  assign n17248 = n17236 ? n17246 : n17235;
  assign n17249 = {{16{n17247[15]}}, n17247}; // sext
  assign n17250 = {{19{soundoutl5[12]}}, soundoutl5}; // sext
  assign n17251 = n17249 + n17250;
  assign n17252 = n17251[15:0];  // trunc
  assign n17253 = {{16{n17248[15]}}, n17248}; // sext
  assign n17254 = {{19{soundoutr5[12]}}, soundoutr5}; // sext
  assign n17255 = n17253 + n17254;
  assign n17256 = n17255[15:0];  // trunc
  assign n17257 = soundenable5 ? n17252 : n17247;
  assign n17258 = soundenable5 ? n17256 : n17248;
  assign n17259 = snd_output[3];
  assign n17260 = {{16{n17257[15]}}, n17257}; // sext
  assign n17262 = $signed(n17260) * $signed(32'b00000000000000000000000000010000); // smul
  assign n17263 = n17262[15:0];  // trunc
  assign n17264 = {{16{n17258[15]}}, n17258}; // sext
  assign n17266 = $signed(n17264) * $signed(32'b00000000000000000000000000010000); // smul
  assign n17267 = n17266[15:0];  // trunc
  assign n17268 = snd_output[0];
  assign n17269 = {{16{n17257[15]}}, n17257}; // sext
  assign n17270 = {{16{n17258[15]}}, n17258}; // sext
  assign n17271 = n17269 + n17270;
  assign n17272 = n17271[15:0];  // trunc
  assign n17273 = snd_output[2:1];
  assign n17274 = {{16{n17272[15]}}, n17272}; // sext
  assign n17276 = $signed(n17274) * $signed(32'b00000000000000000000000000000001); // smul
  assign n17277 = n17276[15:0];  // trunc
  assign n17278 = {{16{n17272[15]}}, n17272}; // sext
  assign n17280 = $signed(n17278) * $signed(32'b00000000000000000000000000000001); // smul
  assign n17281 = n17280[15:0];  // trunc
  assign n17283 = n17273 == 2'b00;
  assign n17284 = {{16{n17272[15]}}, n17272}; // sext
  assign n17286 = $signed(n17284) * $signed(32'b00000000000000000000000000000010); // smul
  assign n17287 = n17286[15:0];  // trunc
  assign n17288 = {{16{n17272[15]}}, n17272}; // sext
  assign n17290 = $signed(n17288) * $signed(32'b00000000000000000000000000000010); // smul
  assign n17291 = n17290[15:0];  // trunc
  assign n17293 = n17273 == 2'b01;
  assign n17294 = {{16{n17272[15]}}, n17272}; // sext
  assign n17296 = $signed(n17294) * $signed(32'b00000000000000000000000000000100); // smul
  assign n17297 = n17296[15:0];  // trunc
  assign n17298 = {{16{n17272[15]}}, n17272}; // sext
  assign n17300 = $signed(n17298) * $signed(32'b00000000000000000000000000000100); // smul
  assign n17301 = n17300[15:0];  // trunc
  assign n17303 = n17273 == 2'b10;
  assign n17304 = {{16{n17272[15]}}, n17272}; // sext
  assign n17306 = $signed(n17304) * $signed(32'b00000000000000000000000000001000); // smul
  assign n17307 = n17306[15:0];  // trunc
  assign n17308 = {{16{n17272[15]}}, n17272}; // sext
  assign n17310 = $signed(n17308) * $signed(32'b00000000000000000000000000001000); // smul
  assign n17311 = n17310[15:0];  // trunc
  assign n17313 = n17273 == 2'b11;
  assign n17314 = {n17313, n17303, n17293, n17283};
  always @*
    case (n17314)
      4'b1000: n17315 = n17307;
      4'b0100: n17315 = n17297;
      4'b0010: n17315 = n17287;
      4'b0001: n17315 = n17277;
      default: n17315 = n17355;
    endcase
  always @*
    case (n17314)
      4'b1000: n17316 = n17311;
      4'b0100: n17316 = n17301;
      4'b0010: n17316 = n17291;
      4'b0001: n17316 = n17281;
      default: n17316 = n17357;
    endcase
  assign n17317 = n17268 ? n17315 : n17355;
  assign n17318 = n17268 ? n17316 : n17357;
  assign n17320 = n17259 ? n17263 : n17317;
  assign n17321 = n17259 ? n17267 : n17318;
  assign n17323 = ce ? n17320 : n17355;
  assign n17324 = ce ? n17321 : n17357;
  assign n17328 = reset ? 16'b0000000000000000 : n17323;
  assign n17330 = reset ? 16'b0000000000000000 : n17324;
  assign n17346 = {gh_isnd_wave_base__bus_dout , gh_isnd_ctrl__bus_dout , gh_isnd_output__bus_dout , gh_isound_module1__regbus_dout , gh_isound_module2__regbus_dout , gh_isound_module3__regbus_dout , gh_isound_module4__regbus_dout , gh_isound_module5__regbus_dout };
  assign n17347 = {gh_isound_module1__sampleposreq , gh_isound_module2__sampleposreq , gh_isound_module3__sampleposreq , gh_isound_module4__sampleposreq };
  assign n17348 = {gh_isound_module1__samplerequest , gh_isound_module2__samplerequest , gh_isound_module3__samplerequest , gh_isound_module4__samplerequest };
  assign n17349 = {gh_isound_module1__soundoutl , gh_isound_module2__soundoutl , gh_isound_module3__soundoutl , gh_isound_module4__soundoutl };
  assign n17350 = {gh_isound_module1__soundoutr , gh_isound_module2__soundoutr , gh_isound_module3__soundoutr , gh_isound_module4__soundoutr };
  assign n17351 = {gh_isound_module3__ssbus_dout , gh_isound_module4__ssbus_dout };
  assign n17352 = n17128 ? n17108 : n17353;
  always @(posedge clk)
    n17353 <= n17352;
  initial
    n17353 = 16'b0000000000000000;
  assign n17354 = ws_step ? n17328 : n17355;
  always @(posedge clk)
    n17355 <= n17354;
  assign n17356 = ws_step ? n17330 : n17357;
  always @(posedge clk)
    n17357 <= n17356;
  assign n17358 = n17130 ? n17083 : channeldata;
  always @(posedge clk)
    n17359 <= n17358;
  assign n17360 = n17132 ? n17044 : channelrrb;
  always @(posedge clk)
    n17361 <= n17360;
  initial
    n17361 = 2'b00;
  assign n17362 = n17134 ? channelrrb : channelrrb_last;
  always @(posedge clk)
    n17363 <= n17362;
  initial
    n17363 = 2'b00;
  assign n17364 = ws_step ? n17125 : sampleread;
  always @(posedge clk)
    n17365 <= n17364;
  initial
    n17365 = 4'b0000;
  assign n17366 = ws_step ? n17127 : channelvalid;
  always @(posedge clk)
    n17367 <= n17366;
  initial
    n17367 = 4'b0000;
  assign n17368 = samplepos[n17047 * 5 +: 5]; //(Bmux)
  assign n17369 = n17368[1:0];
  assign n17370 = n17052[1];
  assign n17371 = ~n17370;
  assign n17372 = n17052[0];
  assign n17373 = ~n17372;
  assign n17374 = n17371 & n17373;
  assign n17375 = n17371 & n17372;
  assign n17376 = n17370 & n17373;
  assign n17377 = n17370 & n17372;
  assign n17378 = channeldata[3:0];
  assign n17379 = n17374 ? n17054 : n17378;
  assign n17380 = channeldata[7:4];
  assign n17381 = n17375 ? n17054 : n17380;
  assign n17382 = channeldata[11:8];
  assign n17383 = n17376 ? n17054 : n17382;
  assign n17384 = channeldata[15:12];
  assign n17385 = n17377 ? n17054 : n17384;
  assign n17386 = {n17385, n17383, n17381, n17379};
  assign n17387 = n17060[1];
  assign n17388 = ~n17387;
  assign n17389 = n17060[0];
  assign n17390 = ~n17389;
  assign n17391 = n17388 & n17390;
  assign n17392 = n17388 & n17389;
  assign n17393 = n17387 & n17390;
  assign n17394 = n17387 & n17389;
  assign n17395 = channeldata[3:0];
  assign n17396 = n17391 ? n17062 : n17395;
  assign n17397 = channeldata[7:4];
  assign n17398 = n17392 ? n17062 : n17397;
  assign n17399 = channeldata[11:8];
  assign n17400 = n17393 ? n17062 : n17399;
  assign n17401 = channeldata[15:12];
  assign n17402 = n17394 ? n17062 : n17401;
  assign n17403 = {n17402, n17400, n17398, n17396};
  assign n17404 = n17068[1];
  assign n17405 = ~n17404;
  assign n17406 = n17068[0];
  assign n17407 = ~n17406;
  assign n17408 = n17405 & n17407;
  assign n17409 = n17405 & n17406;
  assign n17410 = n17404 & n17407;
  assign n17411 = n17404 & n17406;
  assign n17412 = channeldata[3:0];
  assign n17413 = n17408 ? n17070 : n17412;
  assign n17414 = channeldata[7:4];
  assign n17415 = n17409 ? n17070 : n17414;
  assign n17416 = channeldata[11:8];
  assign n17417 = n17410 ? n17070 : n17416;
  assign n17418 = channeldata[15:12];
  assign n17419 = n17411 ? n17070 : n17418;
  assign n17420 = {n17419, n17417, n17415, n17413};
  assign n17421 = n17076[1];
  assign n17422 = ~n17421;
  assign n17423 = n17076[0];
  assign n17424 = ~n17423;
  assign n17425 = n17422 & n17424;
  assign n17426 = n17422 & n17423;
  assign n17427 = n17421 & n17424;
  assign n17428 = n17421 & n17423;
  assign n17429 = channeldata[3:0];
  assign n17430 = n17425 ? n17078 : n17429;
  assign n17431 = channeldata[7:4];
  assign n17432 = n17426 ? n17078 : n17431;
  assign n17433 = channeldata[11:8];
  assign n17434 = n17427 ? n17078 : n17433;
  assign n17435 = channeldata[15:12];
  assign n17436 = n17428 ? n17078 : n17435;
  assign n17437 = {n17436, n17434, n17432, n17430};
  assign n17438 = sampleread[n17086 * 1 +: 1]; //(Bmux)
  assign n17439 = n17091[1];
  assign n17440 = ~n17439;
  assign n17441 = n17091[0];
  assign n17442 = ~n17441;
  assign n17443 = n17440 & n17442;
  assign n17444 = n17440 & n17441;
  assign n17445 = n17439 & n17442;
  assign n17446 = n17439 & n17441;
  assign n17447 = n17093[0];
  assign n17448 = n17443 ? 1'b1 : n17447;
  assign n17449 = n17093[1];
  assign n17450 = n17444 ? 1'b1 : n17449;
  assign n17451 = n17093[2];
  assign n17452 = n17445 ? 1'b1 : n17451;
  assign n17453 = n17093[3];
  assign n17454 = n17446 ? 1'b1 : n17453;
  assign n17455 = {n17454, n17452, n17450, n17448};
  assign n17456 = samplepos[19:2];
  assign n17458 = {2'bX, n17456};
  assign n17459 = n17458[n17103 * 5 +: 5]; //(Bmux)
  assign n17460 = n17459[2:0];
  assign n17461 = samplerequest[n17115 * 1 +: 1]; //(Bmux)
  assign n17462 = n17111[1];
  assign n17463 = ~n17462;
  assign n17464 = n17111[0];
  assign n17465 = ~n17464;
  assign n17466 = n17463 & n17465;
  assign n17467 = n17463 & n17464;
  assign n17468 = n17462 & n17465;
  assign n17469 = n17462 & n17464;
  assign n17470 = n17118[0];
  assign n17471 = n17466 ? n17461 : n17470;
  assign n17472 = n17118[1];
  assign n17473 = n17467 ? n17461 : n17472;
  assign n17474 = n17118[2];
  assign n17475 = n17468 ? n17461 : n17474;
  assign n17476 = n17118[3];
  assign n17477 = n17469 ? n17461 : n17476;
  assign n17478 = {n17477, n17475, n17473, n17471};
endmodule
