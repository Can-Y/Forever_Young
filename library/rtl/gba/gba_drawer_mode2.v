`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_drawer_mode2_Barch_17_30_480_1f439c52ef75412e39d0c71b3f972a9ded87ec48
  (input  clk100,
   input  line_trigger,
   input  drawline,
   output busy,
   input  [4:0] mapbase,
   input  [1:0] tilebase,
   input  [1:0] screensize,
   input  wrapping,
   input  mosaic,
   input  [3:0] mosaic_h_size,
   input  [28:0] refx,
   input  [28:0] refy,
   input  [27:0] refx_mosaic,
   input  [27:0] refy_mosaic,
   input  [16:0] dx,
   input  [16:0] dy,
   output pixel_we,
   output [15:0] pixeldata,
   output [8:0] pixel_x,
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
  wire [14:0] vram_lasttile_addr;
  wire [31:0] vram_lasttile_data;
  wire vram_lasttile_valid;
  wire [8:0] palette_byteaddr;
  wire [1:0] palette_readwait;
  wire [31:0] mapbaseaddr;
  wire [31:0] tilebaseaddr;
  wire [29:0] realx;
  wire [29:0] realy;
  wire [19:0] xxx;
  wire [19:0] yyy;
  wire [19:0] xxx_pre;
  wire [19:0] yyy_pre;
  wire [8:0] x_cnt;
  wire [10:0] scroll_mod;
  wire [7:0] tileinfo;
  wire [7:0] colordata;
  wire [14:0] vram_lastcolor_addr;
  wire [31:0] vram_lastcolor_data;
  wire vram_lastcolor_valid;
  wire [3:0] mosaik_cnt;
  wire [30:0] n147343;
  wire [31:0] n147344;
  wire [31:0] n147346;
  wire [30:0] n147347;
  wire [31:0] n147348;
  wire [31:0] n147350;
  wire [13:0] n147351;
  wire [6:0] n147353;
  wire [19:0] n147355;
  wire [19:0] n147356;
  wire [13:0] n147357_tileindex_var;
  wire n147363;
  wire n147364;
  wire n147365;
  wire n147367;
  wire [27:0] n147368;
  wire [27:0] n147369;
  localparam [29:0] n147370 = 30'b000000000000000000000000000000;
  wire n147372;
  wire n147373;
  wire n147375;
  wire [27:0] n147376;
  wire [27:0] n147377;
  localparam [29:0] n147378 = 30'b000000000000000000000000000000;
  wire n147380;
  wire [30:0] n147381;
  wire n147383;
  wire n147385;
  wire n147387;
  wire n147389;
  wire [3:0] n147390;
  reg [10:0] n147395;
  wire n147397;
  wire n147399;
  wire n147401;
  wire [2:0] n147403;
  wire n147405;
  wire [8:0] n147407;
  wire [10:0] n147408;
  wire n147410;
  wire n147411;
  wire [2:0] n147412;
  wire n147413;
  wire [29:0] n147414;
  wire [29:0] n147415;
  wire [29:0] n147416;
  wire [29:0] n147417;
  wire [8:0] n147418;
  wire [10:0] n147419;
  wire n147420;
  wire n147422;
  wire [30:0] n147423;
  wire [31:0] n147424;
  wire [31:0] n147426;
  wire [19:0] n147427;
  wire [31:0] n147428;
  wire [31:0] n147430;
  wire [19:0] n147431;
  wire n147433;
  wire [31:0] n147434;
  wire [31:0] n147436;
  wire [19:0] n147437;
  wire [31:0] n147438;
  wire [31:0] n147440;
  wire [19:0] n147441;
  wire n147443;
  wire [31:0] n147444;
  wire [31:0] n147446;
  wire [19:0] n147447;
  wire [31:0] n147448;
  wire [31:0] n147450;
  wire [19:0] n147451;
  wire n147453;
  wire [31:0] n147454;
  wire [31:0] n147456;
  wire [19:0] n147457;
  wire [31:0] n147458;
  wire [31:0] n147460;
  wire [19:0] n147461;
  wire n147463;
  wire [3:0] n147464;
  reg [19:0] n147465;
  reg [19:0] n147466;
  wire n147468;
  wire n147470;
  wire n147471;
  wire [19:0] n147473;
  wire n147474;
  wire n147475;
  wire [19:0] n147477;
  wire n147478;
  wire n147479;
  wire [31:0] n147480;
  wire n147482;
  wire [31:0] n147483;
  wire [31:0] n147485;
  wire [8:0] n147486;
  wire [2:0] n147489;
  wire [8:0] n147490;
  wire [2:0] n147492;
  wire n147493;
  wire [2:0] n147495;
  wire [19:0] n147497;
  wire [19:0] n147498;
  wire [8:0] n147499;
  wire [29:0] n147500;
  wire [29:0] n147501;
  wire [29:0] n147502;
  wire [29:0] n147503;
  wire n147505;
  wire [30:0] n147506;
  wire [31:0] n147507;
  wire [31:0] n147509;
  wire [19:0] n147510;
  wire [31:0] n147511;
  wire [31:0] n147513;
  wire [19:0] n147514;
  wire [39:0] n147515;
  wire [39:0] n147517;
  wire [39:0] n147518;
  wire [39:0] n147519;
  wire [31:0] n147520;
  wire [13:0] n147521;
  wire n147523;
  wire [31:0] n147524;
  wire [31:0] n147526;
  wire [19:0] n147527;
  wire [31:0] n147528;
  wire [31:0] n147530;
  wire [19:0] n147531;
  wire [39:0] n147532;
  wire [39:0] n147534;
  wire [39:0] n147535;
  wire [39:0] n147536;
  wire [31:0] n147537;
  wire [13:0] n147538;
  wire n147540;
  wire [31:0] n147541;
  wire [31:0] n147543;
  wire [19:0] n147544;
  wire [31:0] n147545;
  wire [31:0] n147547;
  wire [19:0] n147548;
  wire [39:0] n147549;
  wire [39:0] n147551;
  wire [39:0] n147552;
  wire [39:0] n147553;
  wire [31:0] n147554;
  wire [13:0] n147555;
  wire n147557;
  wire [31:0] n147558;
  wire [31:0] n147560;
  wire [19:0] n147561;
  wire [31:0] n147562;
  wire [31:0] n147564;
  wire [19:0] n147565;
  wire [39:0] n147566;
  wire [39:0] n147568;
  wire [39:0] n147569;
  wire [39:0] n147570;
  wire [31:0] n147571;
  wire [13:0] n147572;
  wire n147574;
  wire [3:0] n147575;
  reg [13:0] n147576;
  wire [31:0] n147577;
  wire [31:0] n147578;
  wire [30:0] n147579;
  wire [16:0] n147580;
  wire n147582;
  wire [14:0] n147583;
  wire n147584;
  wire n147585;
  wire [1:0] n147586;
  wire [30:0] n147587;
  wire [7:0] n147588;
  wire n147590;
  wire [7:0] n147591;
  wire n147593;
  wire [7:0] n147594;
  wire n147596;
  wire [7:0] n147597;
  wire n147599;
  wire [3:0] n147600;
  reg [7:0] n147601;
  wire [31:0] n147602;
  wire n147604;
  wire [31:0] n147605;
  wire [31:0] n147607;
  wire [1:0] n147608;
  wire [14:0] n147609;
  wire [1:0] n147610;
  wire [30:0] n147611;
  wire [7:0] n147612;
  wire n147614;
  wire [7:0] n147615;
  wire n147617;
  wire [7:0] n147618;
  wire n147620;
  wire [7:0] n147621;
  wire n147623;
  wire [3:0] n147624;
  reg [7:0] n147625;
  wire [2:0] n147627;
  wire [14:0] n147628;
  wire [31:0] n147629;
  wire n147631;
  wire [7:0] n147632;
  wire [2:0] n147633;
  wire [1:0] n147634;
  wire [14:0] n147635;
  wire [31:0] n147636;
  wire n147637;
  wire [7:0] n147638;
  wire [2:0] n147640;
  wire [1:0] n147641;
  wire [14:0] n147642;
  wire [31:0] n147643;
  wire n147644;
  wire [7:0] n147645;
  wire n147647;
  wire [2:0] n147648;
  wire [10:0] n147649;
  wire [2:0] n147650;
  wire [13:0] n147651;
  wire [30:0] n147652;
  wire [31:0] n147653;
  wire [31:0] n147654;
  wire [18:0] n147655;
  wire [16:0] n147657;
  wire n147659;
  wire [14:0] n147660;
  wire n147661;
  wire n147662;
  wire [1:0] n147663;
  wire [7:0] n147664;
  wire n147666;
  wire [7:0] n147667;
  wire n147669;
  wire [7:0] n147670;
  wire n147672;
  wire [7:0] n147673;
  wire n147675;
  wire [3:0] n147676;
  reg [7:0] n147677;
  wire [31:0] n147678;
  wire n147680;
  wire [31:0] n147681;
  wire [31:0] n147683;
  wire [1:0] n147684;
  wire [14:0] n147685;
  wire [1:0] n147686;
  wire [7:0] n147687;
  wire n147689;
  wire [7:0] n147690;
  wire n147692;
  wire [7:0] n147693;
  wire n147695;
  wire [7:0] n147696;
  wire n147698;
  wire [3:0] n147699;
  reg [7:0] n147700;
  wire [2:0] n147702;
  wire [7:0] n147703;
  wire [14:0] n147704;
  wire [31:0] n147705;
  wire n147707;
  wire [2:0] n147708;
  wire [1:0] n147709;
  wire [7:0] n147710;
  wire [14:0] n147711;
  wire [31:0] n147712;
  wire n147713;
  wire [2:0] n147715;
  wire [1:0] n147716;
  wire [7:0] n147717;
  wire [14:0] n147718;
  wire [31:0] n147719;
  wire n147720;
  wire n147722;
  wire n147724;
  wire [31:0] n147725;
  wire n147727;
  wire [31:0] n147728;
  wire [31:0] n147730;
  wire [8:0] n147731;
  wire [2:0] n147734;
  wire [8:0] n147735;
  wire [2:0] n147736;
  wire n147737;
  wire n147739;
  wire [6:0] n147740;
  reg n147742;
  reg [2:0] n147746;
  reg [16:0] n147748;
  reg [1:0] n147752;
  reg [14:0] n147754;
  reg [31:0] n147756;
  reg n147758;
  reg [29:0] n147760;
  reg [29:0] n147762;
  reg [19:0] n147764;
  reg [19:0] n147766;
  reg [8:0] n147768;
  reg [10:0] n147770;
  reg [7:0] n147772;
  reg [7:0] n147774;
  reg [14:0] n147776;
  reg [31:0] n147778;
  reg n147780;
  reg [13:0] n147782;
  wire n147810;
  wire n147811;
  wire [3:0] n147813;
  wire n147815;
  wire n147817;
  wire n147818;
  wire [31:0] n147819;
  wire [31:0] n147821;
  wire [3:0] n147822;
  wire n147823;
  wire n147824;
  wire [8:0] n147826;
  wire n147828;
  wire n147830;
  wire [1:0] n147833;
  wire n147836;
  wire n147837;
  wire [1:0] n147838;
  wire [8:0] n147839;
  wire [3:0] n147841;
  wire n147843;
  wire n147844;
  wire [8:0] n147845;
  wire [1:0] n147846;
  wire [8:0] n147847;
  wire [3:0] n147848;
  wire n147850;
  wire n147852;
  wire [31:0] n147853;
  wire n147855;
  wire [31:0] n147856;
  wire [31:0] n147858;
  wire [1:0] n147859;
  wire n147860;
  wire [14:0] n147861;
  wire [15:0] n147863;
  wire [14:0] n147864;
  wire [15:0] n147866;
  wire [15:0] n147867;
  wire n147870;
  wire [14:0] n147871;
  wire [15:0] n147872;
  wire [15:0] n147873;
  wire [1:0] n147875;
  wire n147877;
  wire [14:0] n147878;
  wire [15:0] n147879;
  wire [15:0] n147880;
  wire [1:0] n147881;
  wire [1:0] n147882;
  wire n147884;
  wire [2:0] n147885;
  reg n147888;
  wire [14:0] n147890;
  wire [14:0] n147891;
  reg [14:0] n147893;
  wire n147894;
  reg n147896;
  reg [8:0] n147898;
  reg [1:0] n147901;
  reg [8:0] n147903;
  reg [1:0] n147906;
  reg [3:0] n147908;
  wire [15:0] n147910;
  reg n147918;
  reg n147919;
  reg [15:0] n147920;
  reg [8:0] n147921;
  reg [2:0] n147922;
  reg [1:0] n147923;
  reg [16:0] n147924;
  reg [1:0] n147925;
  reg [14:0] n147926;
  reg [31:0] n147927;
  reg n147928;
  reg [8:0] n147929;
  reg [1:0] n147930;
  reg [29:0] n147931;
  reg [29:0] n147932;
  reg [19:0] n147933;
  reg [19:0] n147934;
  reg [8:0] n147935;
  reg [10:0] n147936;
  reg [7:0] n147937;
  reg [7:0] n147938;
  reg [14:0] n147939;
  reg [31:0] n147940;
  reg n147941;
  reg [3:0] n147942;
  reg [13:0] n147943;
  assign busy = n147918; //(module output)
  assign pixel_we = n147919; //(module output)
  assign pixeldata = n147920; //(module output)
  assign pixel_x = n147921; //(module output)
  assign palette_drawer_addr = n147353; //(module output)
  assign vram_drawer_addr = n147351; //(module output)
  assign vramfetch = n147922;
  assign palettefetch = n147923;
  assign vram_byteaddr = n147924;
  assign vram_readwait = n147925; // (signal)
  assign vram_lasttile_addr = n147926;
  assign vram_lasttile_data = n147927;
  assign vram_lasttile_valid = n147928;
  assign palette_byteaddr = n147929;
  assign palette_readwait = n147930; // (signal)
  assign mapbaseaddr = n147346; // (signal)
  assign tilebaseaddr = n147350; // (signal)
  assign realx = n147931; // (signal)
  assign realy = n147932; // (signal)
  assign xxx = n147933; // (signal)
  assign yyy = n147934; // (signal)
  assign xxx_pre = n147355; // (signal)
  assign yyy_pre = n147356; // (signal)
  assign x_cnt = n147935; // (signal)
  assign scroll_mod = n147936; // (signal)
  assign tileinfo = n147937;
  assign colordata = n147938;
  assign vram_lastcolor_addr = n147939;
  assign vram_lastcolor_data = n147940;
  assign vram_lastcolor_valid = n147941;
  assign mosaik_cnt = n147942;
  assign n147343 = {26'b0, mapbase};  // uext
  assign n147344 = {1'b0, n147343};  // uext
  assign n147346 = $signed(n147344) * $signed(32'b00000000000000000000100000000000); // smul
  assign n147347 = {29'b0, tilebase};  // uext
  assign n147348 = {1'b0, n147347};  // uext
  assign n147350 = $signed(n147348) * $signed(32'b00000000000000000100000000000000); // smul
  assign n147351 = vram_byteaddr[15:2]; // extract
  assign n147353 = palette_byteaddr[8:2]; // extract
  assign n147355 = realx[29:10]; // extract
  assign n147356 = realy[29:10]; // extract
  assign n147357_tileindex_var = n147943;
  assign n147363 = $unsigned(mosaic_h_size) > $unsigned(4'b0000);
  assign n147364 = n147363 & mosaic;
  assign n147365 = refx[0]; // extract
  assign n147367 = n147364 ? 1'b0 : n147365;
  assign n147368 = refx[28:1]; // extract
  assign n147369 = n147364 ? refx_mosaic : n147368;
  assign n147372 = n147370[0]; // extract
  assign n147373 = refy[0]; // extract
  assign n147375 = n147364 ? 1'b0 : n147373;
  assign n147376 = refy[28:1]; // extract
  assign n147377 = n147364 ? refy_mosaic : n147376;
  assign n147380 = n147378[0]; // extract
  assign n147381 = {29'b0, screensize};  // uext
  assign n147383 = n147381 == 31'b0000000000000000000000000000000;
  assign n147385 = n147381 == 31'b0000000000000000000000000000001;
  assign n147387 = n147381 == 31'b0000000000000000000000000000010;
  assign n147389 = n147381 == 31'b0000000000000000000000000000011;
  assign n147390 = {n147389, n147387, n147385, n147383};
  always @*
    case (n147390)
      4'b1000: n147395 = 11'b10000000000;
      4'b0100: n147395 = 11'b01000000000;
      4'b0010: n147395 = 11'b00100000000;
      4'b0001: n147395 = 11'b00010000000;
      default: n147395 = scroll_mod;
    endcase
  assign n147397 = palettefetch == 2'b00;
  assign n147399 = n147397 ? 1'b0 : n147918;
  assign n147401 = drawline ? 1'b1 : n147399;
  assign n147403 = drawline ? 3'b001 : vramfetch;
  assign n147405 = drawline ? 1'b0 : vram_lasttile_valid;
  assign n147407 = drawline ? 9'b000000000 : x_cnt;
  assign n147408 = drawline ? n147395 : scroll_mod;
  assign n147410 = drawline ? 1'b0 : vram_lastcolor_valid;
  assign n147411 = line_trigger ? n147918 : n147401;
  assign n147412 = line_trigger ? vramfetch : n147403;
  assign n147413 = line_trigger ? vram_lasttile_valid : n147405;
  assign n147414 = {n147369, n147367, n147372};
  assign n147415 = line_trigger ? n147414 : realx;
  assign n147416 = {n147377, n147375, n147380};
  assign n147417 = line_trigger ? n147416 : realy;
  assign n147418 = line_trigger ? x_cnt : n147407;
  assign n147419 = line_trigger ? scroll_mod : n147408;
  assign n147420 = line_trigger ? vram_lastcolor_valid : n147410;
  assign n147422 = vramfetch == 3'b000;
  assign n147423 = {29'b0, screensize};  // uext
  assign n147424 = {{12{xxx_pre[19]}}, xxx_pre}; // sext
  assign n147426 = n147424 % 32'b00000000000000000000000010000000; // smod
  assign n147427 = n147426[19:0];  // trunc
  assign n147428 = {{12{yyy_pre[19]}}, yyy_pre}; // sext
  assign n147430 = n147428 % 32'b00000000000000000000000010000000; // smod
  assign n147431 = n147430[19:0];  // trunc
  assign n147433 = n147423 == 31'b0000000000000000000000000000000;
  assign n147434 = {{12{xxx_pre[19]}}, xxx_pre}; // sext
  assign n147436 = n147434 % 32'b00000000000000000000000100000000; // smod
  assign n147437 = n147436[19:0];  // trunc
  assign n147438 = {{12{yyy_pre[19]}}, yyy_pre}; // sext
  assign n147440 = n147438 % 32'b00000000000000000000000100000000; // smod
  assign n147441 = n147440[19:0];  // trunc
  assign n147443 = n147423 == 31'b0000000000000000000000000000001;
  assign n147444 = {{12{xxx_pre[19]}}, xxx_pre}; // sext
  assign n147446 = n147444 % 32'b00000000000000000000001000000000; // smod
  assign n147447 = n147446[19:0];  // trunc
  assign n147448 = {{12{yyy_pre[19]}}, yyy_pre}; // sext
  assign n147450 = n147448 % 32'b00000000000000000000001000000000; // smod
  assign n147451 = n147450[19:0];  // trunc
  assign n147453 = n147423 == 31'b0000000000000000000000000000010;
  assign n147454 = {{12{xxx_pre[19]}}, xxx_pre}; // sext
  assign n147456 = n147454 % 32'b00000000000000000000010000000000; // smod
  assign n147457 = n147456[19:0];  // trunc
  assign n147458 = {{12{yyy_pre[19]}}, yyy_pre}; // sext
  assign n147460 = n147458 % 32'b00000000000000000000010000000000; // smod
  assign n147461 = n147460[19:0];  // trunc
  assign n147463 = n147423 == 31'b0000000000000000000000000000011;
  assign n147464 = {n147463, n147453, n147443, n147433};
  always @*
    case (n147464)
      4'b1000: n147465 = n147457;
      4'b0100: n147465 = n147447;
      4'b0010: n147465 = n147437;
      4'b0001: n147465 = n147427;
      default: n147465 = xxx;
    endcase
  always @*
    case (n147464)
      4'b1000: n147466 = n147461;
      4'b0100: n147466 = n147451;
      4'b0010: n147466 = n147441;
      4'b0001: n147466 = n147431;
      default: n147466 = yyy;
    endcase
  assign n147468 = $signed(xxx_pre) < $signed(20'b00000000000000000000);
  assign n147470 = $signed(yyy_pre) < $signed(20'b00000000000000000000);
  assign n147471 = n147468 | n147470;
  assign n147473 = {9'b0, scroll_mod};  // uext
  assign n147474 = $signed(xxx_pre) >= $signed(n147473);
  assign n147475 = n147471 | n147474;
  assign n147477 = {9'b0, scroll_mod};  // uext
  assign n147478 = $signed(yyy_pre) >= $signed(n147477);
  assign n147479 = n147475 | n147478;
  assign n147480 = {23'b0, x_cnt};  // uext
  assign n147482 = $signed(n147480) < $signed(32'b00000000000000000000000111011111);
  assign n147483 = {23'b0, x_cnt};  // uext
  assign n147485 = n147483 + 32'b00000000000000000000000000000001;
  assign n147486 = n147485[8:0];  // trunc
  assign n147489 = n147482 ? 3'b001 : 3'b000;
  assign n147490 = n147493 ? n147486 : x_cnt;
  assign n147492 = n147479 ? n147489 : 3'b010;
  assign n147493 = n147482 & n147479;
  assign n147495 = wrapping ? 3'b010 : n147492;
  assign n147497 = wrapping ? n147465 : xxx_pre;
  assign n147498 = wrapping ? n147466 : yyy_pre;
  assign n147499 = wrapping ? x_cnt : n147490;
  assign n147500 = {{13{dx[16]}}, dx}; // sext
  assign n147501 = realx + n147500;
  assign n147502 = {{13{dy[16]}}, dy}; // sext
  assign n147503 = realy + n147502;
  assign n147505 = vramfetch == 3'b001;
  assign n147506 = {29'b0, screensize};  // uext
  assign n147507 = {{12{xxx[19]}}, xxx}; // sext
  assign n147509 = $signed(n147507) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n147510 = n147509[19:0];  // trunc
  assign n147511 = {{12{yyy[19]}}, yyy}; // sext
  assign n147513 = $signed(n147511) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n147514 = n147513[19:0];  // trunc
  assign n147515 = {{20{n147514[19]}}, n147514}; // sext
  assign n147517 = $signed(n147515) * $signed(40'b0000000000000000000000000000000000010000); // smul
  assign n147518 = {{20{n147510[19]}}, n147510}; // sext
  assign n147519 = n147518 + n147517;
  assign n147520 = n147519[31:0];  // trunc
  assign n147521 = n147520[13:0];  // trunc
  assign n147523 = n147506 == 31'b0000000000000000000000000000000;
  assign n147524 = {{12{xxx[19]}}, xxx}; // sext
  assign n147526 = $signed(n147524) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n147527 = n147526[19:0];  // trunc
  assign n147528 = {{12{yyy[19]}}, yyy}; // sext
  assign n147530 = $signed(n147528) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n147531 = n147530[19:0];  // trunc
  assign n147532 = {{20{n147531[19]}}, n147531}; // sext
  assign n147534 = $signed(n147532) * $signed(40'b0000000000000000000000000000000000100000); // smul
  assign n147535 = {{20{n147527[19]}}, n147527}; // sext
  assign n147536 = n147535 + n147534;
  assign n147537 = n147536[31:0];  // trunc
  assign n147538 = n147537[13:0];  // trunc
  assign n147540 = n147506 == 31'b0000000000000000000000000000001;
  assign n147541 = {{12{xxx[19]}}, xxx}; // sext
  assign n147543 = $signed(n147541) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n147544 = n147543[19:0];  // trunc
  assign n147545 = {{12{yyy[19]}}, yyy}; // sext
  assign n147547 = $signed(n147545) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n147548 = n147547[19:0];  // trunc
  assign n147549 = {{20{n147548[19]}}, n147548}; // sext
  assign n147551 = $signed(n147549) * $signed(40'b0000000000000000000000000000000001000000); // smul
  assign n147552 = {{20{n147544[19]}}, n147544}; // sext
  assign n147553 = n147552 + n147551;
  assign n147554 = n147553[31:0];  // trunc
  assign n147555 = n147554[13:0];  // trunc
  assign n147557 = n147506 == 31'b0000000000000000000000000000010;
  assign n147558 = {{12{xxx[19]}}, xxx}; // sext
  assign n147560 = $signed(n147558) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n147561 = n147560[19:0];  // trunc
  assign n147562 = {{12{yyy[19]}}, yyy}; // sext
  assign n147564 = $signed(n147562) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n147565 = n147564[19:0];  // trunc
  assign n147566 = {{20{n147565[19]}}, n147565}; // sext
  assign n147568 = $signed(n147566) * $signed(40'b0000000000000000000000000000000010000000); // smul
  assign n147569 = {{20{n147561[19]}}, n147561}; // sext
  assign n147570 = n147569 + n147568;
  assign n147571 = n147570[31:0];  // trunc
  assign n147572 = n147571[13:0];  // trunc
  assign n147574 = n147506 == 31'b0000000000000000000000000000011;
  assign n147575 = {n147574, n147557, n147540, n147523};
  always @*
    case (n147575)
      4'b1000: n147576 = n147572;
      4'b0100: n147576 = n147555;
      4'b0010: n147576 = n147538;
      4'b0001: n147576 = n147521;
      default: n147576 = n147357_tileindex_var;
    endcase
  assign n147577 = {18'b0, n147576};  // uext
  assign n147578 = mapbaseaddr + n147577;
  assign n147579 = n147578[30:0];  // trunc
  assign n147580 = n147579[16:0];  // trunc
  assign n147582 = vramfetch == 3'b010;
  assign n147583 = vram_byteaddr[16:2]; // extract
  assign n147584 = vram_lasttile_addr == n147583;
  assign n147585 = n147584 & vram_lasttile_valid;
  assign n147586 = vram_byteaddr[1:0]; // extract
  assign n147587 = {29'b0, n147586};  // uext
  assign n147588 = vram_lasttile_data[7:0]; // extract
  assign n147590 = n147587 == 31'b0000000000000000000000000000000;
  assign n147591 = vram_lasttile_data[15:8]; // extract
  assign n147593 = n147587 == 31'b0000000000000000000000000000001;
  assign n147594 = vram_lasttile_data[23:16]; // extract
  assign n147596 = n147587 == 31'b0000000000000000000000000000010;
  assign n147597 = vram_lasttile_data[31:24]; // extract
  assign n147599 = n147587 == 31'b0000000000000000000000000000011;
  assign n147600 = {n147599, n147596, n147593, n147590};
  always @*
    case (n147600)
      4'b1000: n147601 = n147597;
      4'b0100: n147601 = n147594;
      4'b0010: n147601 = n147591;
      4'b0001: n147601 = n147588;
      default: n147601 = tileinfo;
    endcase
  assign n147602 = {30'b0, vram_readwait};  // uext
  assign n147604 = $signed(n147602) > $signed(32'b00000000000000000000000000000000);
  assign n147605 = {30'b0, vram_readwait};  // uext
  assign n147607 = n147605 - 32'b00000000000000000000000000000001;
  assign n147608 = n147607[1:0];  // trunc
  assign n147609 = vram_byteaddr[16:2]; // extract
  assign n147610 = vram_byteaddr[1:0]; // extract
  assign n147611 = {29'b0, n147610};  // uext
  assign n147612 = vram_drawer_data[7:0]; // extract
  assign n147614 = n147611 == 31'b0000000000000000000000000000000;
  assign n147615 = vram_drawer_data[15:8]; // extract
  assign n147617 = n147611 == 31'b0000000000000000000000000000001;
  assign n147618 = vram_drawer_data[23:16]; // extract
  assign n147620 = n147611 == 31'b0000000000000000000000000000010;
  assign n147621 = vram_drawer_data[31:24]; // extract
  assign n147623 = n147611 == 31'b0000000000000000000000000000011;
  assign n147624 = {n147623, n147620, n147617, n147614};
  always @*
    case (n147624)
      4'b1000: n147625 = n147621;
      4'b0100: n147625 = n147618;
      4'b0010: n147625 = n147615;
      4'b0001: n147625 = n147612;
      default: n147625 = tileinfo;
    endcase
  assign n147627 = vram_drawer_valid ? 3'b100 : vramfetch;
  assign n147628 = vram_drawer_valid ? n147609 : vram_lasttile_addr;
  assign n147629 = vram_drawer_valid ? vram_drawer_data : vram_lasttile_data;
  assign n147631 = vram_drawer_valid ? 1'b1 : vram_lasttile_valid;
  assign n147632 = vram_drawer_valid ? n147625 : tileinfo;
  assign n147633 = n147604 ? vramfetch : n147627;
  assign n147634 = n147604 ? n147608 : vram_readwait;
  assign n147635 = n147604 ? vram_lasttile_addr : n147628;
  assign n147636 = n147604 ? vram_lasttile_data : n147629;
  assign n147637 = n147604 ? vram_lasttile_valid : n147631;
  assign n147638 = n147604 ? tileinfo : n147632;
  assign n147640 = n147585 ? 3'b100 : n147633;
  assign n147641 = n147585 ? vram_readwait : n147634;
  assign n147642 = n147585 ? vram_lasttile_addr : n147635;
  assign n147643 = n147585 ? vram_lasttile_data : n147636;
  assign n147644 = n147585 ? vram_lasttile_valid : n147637;
  assign n147645 = n147585 ? n147601 : n147638;
  assign n147647 = vramfetch == 3'b011;
  assign n147648 = yyy[2:0]; // extract
  assign n147649 = {tileinfo, n147648};
  assign n147650 = xxx[2:0]; // extract
  assign n147651 = {n147649, n147650};
  assign n147652 = {17'b0, n147651};  // uext
  assign n147653 = {1'b0, n147652};  // uext
  assign n147654 = tilebaseaddr + n147653;
  assign n147655 = n147654[18:0];  // trunc
  assign n147657 = n147655[16:0];  // trunc
  assign n147659 = vramfetch == 3'b100;
  assign n147660 = vram_byteaddr[16:2]; // extract
  assign n147661 = vram_lastcolor_addr == n147660;
  assign n147662 = n147661 & vram_lastcolor_valid;
  assign n147663 = vram_byteaddr[1:0]; // extract
  assign n147664 = vram_lastcolor_data[7:0]; // extract
  assign n147666 = n147663 == 2'b00;
  assign n147667 = vram_lastcolor_data[15:8]; // extract
  assign n147669 = n147663 == 2'b01;
  assign n147670 = vram_lastcolor_data[23:16]; // extract
  assign n147672 = n147663 == 2'b10;
  assign n147673 = vram_lastcolor_data[31:24]; // extract
  assign n147675 = n147663 == 2'b11;
  assign n147676 = {n147675, n147672, n147669, n147666};
  always @*
    case (n147676)
      4'b1000: n147677 = n147673;
      4'b0100: n147677 = n147670;
      4'b0010: n147677 = n147667;
      4'b0001: n147677 = n147664;
      default: n147677 = colordata;
    endcase
  assign n147678 = {30'b0, vram_readwait};  // uext
  assign n147680 = $signed(n147678) > $signed(32'b00000000000000000000000000000000);
  assign n147681 = {30'b0, vram_readwait};  // uext
  assign n147683 = n147681 - 32'b00000000000000000000000000000001;
  assign n147684 = n147683[1:0];  // trunc
  assign n147685 = vram_byteaddr[16:2]; // extract
  assign n147686 = vram_byteaddr[1:0]; // extract
  assign n147687 = vram_drawer_data[7:0]; // extract
  assign n147689 = n147686 == 2'b00;
  assign n147690 = vram_drawer_data[15:8]; // extract
  assign n147692 = n147686 == 2'b01;
  assign n147693 = vram_drawer_data[23:16]; // extract
  assign n147695 = n147686 == 2'b10;
  assign n147696 = vram_drawer_data[31:24]; // extract
  assign n147698 = n147686 == 2'b11;
  assign n147699 = {n147698, n147695, n147692, n147689};
  always @*
    case (n147699)
      4'b1000: n147700 = n147696;
      4'b0100: n147700 = n147693;
      4'b0010: n147700 = n147690;
      4'b0001: n147700 = n147687;
      default: n147700 = colordata;
    endcase
  assign n147702 = vram_drawer_valid ? 3'b110 : vramfetch;
  assign n147703 = vram_drawer_valid ? n147700 : colordata;
  assign n147704 = vram_drawer_valid ? n147685 : vram_lastcolor_addr;
  assign n147705 = vram_drawer_valid ? vram_drawer_data : vram_lastcolor_data;
  assign n147707 = vram_drawer_valid ? 1'b1 : vram_lastcolor_valid;
  assign n147708 = n147680 ? vramfetch : n147702;
  assign n147709 = n147680 ? n147684 : vram_readwait;
  assign n147710 = n147680 ? colordata : n147703;
  assign n147711 = n147680 ? vram_lastcolor_addr : n147704;
  assign n147712 = n147680 ? vram_lastcolor_data : n147705;
  assign n147713 = n147680 ? vram_lastcolor_valid : n147707;
  assign n147715 = n147662 ? 3'b110 : n147708;
  assign n147716 = n147662 ? vram_readwait : n147709;
  assign n147717 = n147662 ? n147677 : n147710;
  assign n147718 = n147662 ? vram_lastcolor_addr : n147711;
  assign n147719 = n147662 ? vram_lastcolor_data : n147712;
  assign n147720 = n147662 ? vram_lastcolor_valid : n147713;
  assign n147722 = vramfetch == 3'b101;
  assign n147724 = palettefetch == 2'b00;
  assign n147725 = {23'b0, x_cnt};  // uext
  assign n147727 = $signed(n147725) < $signed(32'b00000000000000000000000111011111);
  assign n147728 = {23'b0, x_cnt};  // uext
  assign n147730 = n147728 + 32'b00000000000000000000000000000001;
  assign n147731 = n147730[8:0];  // trunc
  assign n147734 = n147727 ? 3'b001 : 3'b000;
  assign n147735 = n147737 ? n147731 : x_cnt;
  assign n147736 = n147724 ? n147734 : vramfetch;
  assign n147737 = n147727 & n147724;
  assign n147739 = vramfetch == 3'b110;
  assign n147740 = {n147739, n147722, n147659, n147647, n147582, n147505, n147422};
  always @*
    case (n147740)
      7'b1000000: n147742 = n147918;
      7'b0100000: n147742 = n147918;
      7'b0010000: n147742 = n147918;
      7'b0001000: n147742 = n147918;
      7'b0000100: n147742 = n147918;
      7'b0000010: n147742 = n147918;
      7'b0000001: n147742 = n147411;
      default: n147742 = 1'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147746 = n147736;
      7'b0100000: n147746 = n147715;
      7'b0010000: n147746 = 3'b101;
      7'b0001000: n147746 = n147640;
      7'b0000100: n147746 = 3'b011;
      7'b0000010: n147746 = n147495;
      7'b0000001: n147746 = n147412;
      default: n147746 = 3'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147748 = vram_byteaddr;
      7'b0100000: n147748 = vram_byteaddr;
      7'b0010000: n147748 = n147657;
      7'b0001000: n147748 = vram_byteaddr;
      7'b0000100: n147748 = n147580;
      7'b0000010: n147748 = vram_byteaddr;
      7'b0000001: n147748 = vram_byteaddr;
      default: n147748 = 17'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147752 = vram_readwait;
      7'b0100000: n147752 = n147716;
      7'b0010000: n147752 = 2'b10;
      7'b0001000: n147752 = n147641;
      7'b0000100: n147752 = 2'b10;
      7'b0000010: n147752 = vram_readwait;
      7'b0000001: n147752 = vram_readwait;
      default: n147752 = 2'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147754 = vram_lasttile_addr;
      7'b0100000: n147754 = vram_lasttile_addr;
      7'b0010000: n147754 = vram_lasttile_addr;
      7'b0001000: n147754 = n147642;
      7'b0000100: n147754 = vram_lasttile_addr;
      7'b0000010: n147754 = vram_lasttile_addr;
      7'b0000001: n147754 = vram_lasttile_addr;
      default: n147754 = 15'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147756 = vram_lasttile_data;
      7'b0100000: n147756 = vram_lasttile_data;
      7'b0010000: n147756 = vram_lasttile_data;
      7'b0001000: n147756 = n147643;
      7'b0000100: n147756 = vram_lasttile_data;
      7'b0000010: n147756 = vram_lasttile_data;
      7'b0000001: n147756 = vram_lasttile_data;
      default: n147756 = 32'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147758 = vram_lasttile_valid;
      7'b0100000: n147758 = vram_lasttile_valid;
      7'b0010000: n147758 = vram_lasttile_valid;
      7'b0001000: n147758 = n147644;
      7'b0000100: n147758 = vram_lasttile_valid;
      7'b0000010: n147758 = vram_lasttile_valid;
      7'b0000001: n147758 = n147413;
      default: n147758 = 1'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147760 = realx;
      7'b0100000: n147760 = realx;
      7'b0010000: n147760 = realx;
      7'b0001000: n147760 = realx;
      7'b0000100: n147760 = realx;
      7'b0000010: n147760 = n147501;
      7'b0000001: n147760 = n147415;
      default: n147760 = 30'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147762 = realy;
      7'b0100000: n147762 = realy;
      7'b0010000: n147762 = realy;
      7'b0001000: n147762 = realy;
      7'b0000100: n147762 = realy;
      7'b0000010: n147762 = n147503;
      7'b0000001: n147762 = n147417;
      default: n147762 = 30'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147764 = xxx;
      7'b0100000: n147764 = xxx;
      7'b0010000: n147764 = xxx;
      7'b0001000: n147764 = xxx;
      7'b0000100: n147764 = xxx;
      7'b0000010: n147764 = n147497;
      7'b0000001: n147764 = xxx;
      default: n147764 = 20'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147766 = yyy;
      7'b0100000: n147766 = yyy;
      7'b0010000: n147766 = yyy;
      7'b0001000: n147766 = yyy;
      7'b0000100: n147766 = yyy;
      7'b0000010: n147766 = n147498;
      7'b0000001: n147766 = yyy;
      default: n147766 = 20'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147768 = n147735;
      7'b0100000: n147768 = x_cnt;
      7'b0010000: n147768 = x_cnt;
      7'b0001000: n147768 = x_cnt;
      7'b0000100: n147768 = x_cnt;
      7'b0000010: n147768 = n147499;
      7'b0000001: n147768 = n147418;
      default: n147768 = 9'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147770 = scroll_mod;
      7'b0100000: n147770 = scroll_mod;
      7'b0010000: n147770 = scroll_mod;
      7'b0001000: n147770 = scroll_mod;
      7'b0000100: n147770 = scroll_mod;
      7'b0000010: n147770 = scroll_mod;
      7'b0000001: n147770 = n147419;
      default: n147770 = 11'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147772 = tileinfo;
      7'b0100000: n147772 = tileinfo;
      7'b0010000: n147772 = tileinfo;
      7'b0001000: n147772 = n147645;
      7'b0000100: n147772 = tileinfo;
      7'b0000010: n147772 = tileinfo;
      7'b0000001: n147772 = tileinfo;
      default: n147772 = 8'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147774 = colordata;
      7'b0100000: n147774 = n147717;
      7'b0010000: n147774 = colordata;
      7'b0001000: n147774 = colordata;
      7'b0000100: n147774 = colordata;
      7'b0000010: n147774 = colordata;
      7'b0000001: n147774 = colordata;
      default: n147774 = 8'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147776 = vram_lastcolor_addr;
      7'b0100000: n147776 = n147718;
      7'b0010000: n147776 = vram_lastcolor_addr;
      7'b0001000: n147776 = vram_lastcolor_addr;
      7'b0000100: n147776 = vram_lastcolor_addr;
      7'b0000010: n147776 = vram_lastcolor_addr;
      7'b0000001: n147776 = vram_lastcolor_addr;
      default: n147776 = 15'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147778 = vram_lastcolor_data;
      7'b0100000: n147778 = n147719;
      7'b0010000: n147778 = vram_lastcolor_data;
      7'b0001000: n147778 = vram_lastcolor_data;
      7'b0000100: n147778 = vram_lastcolor_data;
      7'b0000010: n147778 = vram_lastcolor_data;
      7'b0000001: n147778 = vram_lastcolor_data;
      default: n147778 = 32'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147780 = vram_lastcolor_valid;
      7'b0100000: n147780 = n147720;
      7'b0010000: n147780 = vram_lastcolor_valid;
      7'b0001000: n147780 = vram_lastcolor_valid;
      7'b0000100: n147780 = vram_lastcolor_valid;
      7'b0000010: n147780 = vram_lastcolor_valid;
      7'b0000001: n147780 = n147420;
      default: n147780 = 1'bX;
    endcase
  always @*
    case (n147740)
      7'b1000000: n147782 = n147357_tileindex_var;
      7'b0100000: n147782 = n147357_tileindex_var;
      7'b0010000: n147782 = n147357_tileindex_var;
      7'b0001000: n147782 = n147357_tileindex_var;
      7'b0000100: n147782 = n147576;
      7'b0000010: n147782 = n147357_tileindex_var;
      7'b0000001: n147782 = n147357_tileindex_var;
      default: n147782 = 14'bX;
    endcase
  assign n147810 = n147920[15]; // extract
  assign n147811 = drawline ? 1'b1 : n147810;
  assign n147813 = drawline ? 4'b1111 : mosaik_cnt;
  assign n147815 = vramfetch == 3'b110;
  assign n147817 = $unsigned(mosaik_cnt) < $unsigned(mosaic_h_size);
  assign n147818 = mosaic & n147817;
  assign n147819 = {28'b0, mosaik_cnt};  // uext
  assign n147821 = n147819 + 32'b00000000000000000000000000000001;
  assign n147822 = n147821[3:0];  // trunc
  assign n147823 = n147920[15]; // extract
  assign n147824 = ~n147823;
  assign n147826 = {colordata, 1'b0};
  assign n147828 = colordata == 8'b00000000;
  assign n147830 = n147828 ? 1'b1 : n147811;
  assign n147833 = n147828 ? 2'b00 : 2'b01;
  assign n147836 = n147818 ? n147824 : 1'b0;
  assign n147837 = n147818 ? n147811 : n147830;
  assign n147838 = n147818 ? palettefetch : n147833;
  assign n147839 = n147818 ? palette_byteaddr : n147826;
  assign n147841 = n147818 ? n147822 : 4'b0000;
  assign n147843 = n147815 ? n147836 : 1'b0;
  assign n147844 = n147815 ? n147837 : n147811;
  assign n147845 = n147815 ? x_cnt : n147921;
  assign n147846 = n147815 ? n147838 : palettefetch;
  assign n147847 = n147815 ? n147839 : palette_byteaddr;
  assign n147848 = n147815 ? n147841 : n147813;
  assign n147850 = palettefetch == 2'b00;
  assign n147852 = palettefetch == 2'b01;
  assign n147853 = {30'b0, palette_readwait};  // uext
  assign n147855 = $signed(n147853) > $signed(32'b00000000000000000000000000000000);
  assign n147856 = {30'b0, palette_readwait};  // uext
  assign n147858 = n147856 - 32'b00000000000000000000000000000001;
  assign n147859 = n147858[1:0];  // trunc
  assign n147860 = palette_byteaddr[1]; // extract
  assign n147861 = palette_drawer_data[30:16]; // extract
  assign n147863 = {1'b0, n147861};
  assign n147864 = palette_drawer_data[14:0]; // extract
  assign n147866 = {1'b0, n147864};
  assign n147867 = n147860 ? n147863 : n147866;
  assign n147870 = palette_drawer_valid ? 1'b1 : 1'b0;
  assign n147871 = n147920[14:0]; // extract
  assign n147872 = {n147811, n147871};
  assign n147873 = palette_drawer_valid ? n147867 : n147872;
  assign n147875 = palette_drawer_valid ? 2'b00 : palettefetch;
  assign n147877 = n147855 ? 1'b0 : n147870;
  assign n147878 = n147920[14:0]; // extract
  assign n147879 = {n147811, n147878};
  assign n147880 = n147855 ? n147879 : n147873;
  assign n147881 = n147855 ? palettefetch : n147875;
  assign n147882 = n147855 ? n147859 : palette_readwait;
  assign n147884 = palettefetch == 2'b10;
  assign n147885 = {n147884, n147852, n147850};
  always @*
    case (n147885)
      3'b100: n147888 = n147877;
      3'b010: n147888 = 1'b0;
      3'b001: n147888 = n147843;
      default: n147888 = 1'bX;
    endcase
  assign n147890 = n147880[14:0]; // extract
  assign n147891 = n147920[14:0]; // extract
  always @*
    case (n147885)
      3'b100: n147893 = n147890;
      3'b010: n147893 = n147891;
      3'b001: n147893 = n147891;
      default: n147893 = 15'bX;
    endcase
  assign n147894 = n147880[15]; // extract
  always @*
    case (n147885)
      3'b100: n147896 = n147894;
      3'b010: n147896 = n147811;
      3'b001: n147896 = n147844;
      default: n147896 = 1'bX;
    endcase
  always @*
    case (n147885)
      3'b100: n147898 = n147921;
      3'b010: n147898 = n147921;
      3'b001: n147898 = n147845;
      default: n147898 = 9'bX;
    endcase
  always @*
    case (n147885)
      3'b100: n147901 = n147881;
      3'b010: n147901 = 2'b10;
      3'b001: n147901 = n147846;
      default: n147901 = 2'bX;
    endcase
  always @*
    case (n147885)
      3'b100: n147903 = palette_byteaddr;
      3'b010: n147903 = palette_byteaddr;
      3'b001: n147903 = n147847;
      default: n147903 = 9'bX;
    endcase
  always @*
    case (n147885)
      3'b100: n147906 = n147882;
      3'b010: n147906 = 2'b10;
      3'b001: n147906 = palette_readwait;
      default: n147906 = 2'bX;
    endcase
  always @*
    case (n147885)
      3'b100: n147908 = n147813;
      3'b010: n147908 = n147813;
      3'b001: n147908 = n147848;
      default: n147908 = 4'bX;
    endcase
  assign n147910 = {n147896, n147893};
  always @(posedge clk100)
    n147918 <= n147742;
  initial
    n147918 = 1'b0;
  always @(posedge clk100)
    n147919 <= n147888;
  initial
    n147919 = 1'b0;
  always @(posedge clk100)
    n147920 <= n147910;
  initial
    n147920 = 16'b0000000000000000;
  always @(posedge clk100)
    n147921 <= n147898;
  always @(posedge clk100)
    n147922 <= n147746;
  initial
    n147922 = 3'b000;
  always @(posedge clk100)
    n147923 <= n147901;
  initial
    n147923 = 2'b00;
  always @(posedge clk100)
    n147924 <= n147748;
  initial
    n147924 = 17'b00000000000000000;
  always @(posedge clk100)
    n147925 <= n147752;
  always @(posedge clk100)
    n147926 <= n147754;
  initial
    n147926 = 15'b000000000000000;
  always @(posedge clk100)
    n147927 <= n147756;
  initial
    n147927 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n147928 <= n147758;
  initial
    n147928 = 1'b0;
  always @(posedge clk100)
    n147929 <= n147903;
  initial
    n147929 = 9'b000000000;
  always @(posedge clk100)
    n147930 <= n147906;
  always @(posedge clk100)
    n147931 <= n147760;
  always @(posedge clk100)
    n147932 <= n147762;
  always @(posedge clk100)
    n147933 <= n147764;
  always @(posedge clk100)
    n147934 <= n147766;
  always @(posedge clk100)
    n147935 <= n147768;
  always @(posedge clk100)
    n147936 <= n147770;
  always @(posedge clk100)
    n147937 <= n147772;
  initial
    n147937 = 8'b00000000;
  always @(posedge clk100)
    n147938 <= n147774;
  initial
    n147938 = 8'b00000000;
  always @(posedge clk100)
    n147939 <= n147776;
  initial
    n147939 = 15'b000000000000000;
  always @(posedge clk100)
    n147940 <= n147778;
  initial
    n147940 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n147941 <= n147780;
  initial
    n147941 = 1'b0;
  always @(posedge clk100)
    n147942 <= n147908;
  initial
    n147942 = 4'b0000;
  always @(posedge clk100)
    n147943 <= n147782;
  initial
    n147943 = 14'b00000000000000;
  initial n147921 = 0;
  initial n147925 = 0;
  initial n147930 = 0;
  initial n147931 = 0;
  initial n147932 = 0;
  initial n147933 = 0;
  initial n147934 = 0;
  initial n147935 = 0;
  initial n147936 = 0;
endmodule

module gba_drawer_mode2_Barch_16_28_240_364923c46c3cd7024bceb3629c8735b66f2421ec
  (input  clk100,
   input  line_trigger,
   input  drawline,
   output busy,
   input  [4:0] mapbase,
   input  [1:0] tilebase,
   input  [1:0] screensize,
   input  wrapping,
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
   output [13:0] vram_drawer_addr,
   input  [31:0] vram_drawer_data,
   input  vram_drawer_valid);
  wire [2:0] vramfetch;
  wire [1:0] palettefetch;
  wire [16:0] vram_byteaddr;
  wire [1:0] vram_readwait;
  wire [14:0] vram_lasttile_addr;
  wire [31:0] vram_lasttile_data;
  wire vram_lasttile_valid;
  wire [8:0] palette_byteaddr;
  wire [1:0] palette_readwait;
  wire [31:0] mapbaseaddr;
  wire [31:0] tilebaseaddr;
  wire [27:0] realx;
  wire [27:0] realy;
  wire [19:0] xxx;
  wire [19:0] yyy;
  wire [19:0] xxx_pre;
  wire [19:0] yyy_pre;
  wire [7:0] x_cnt;
  wire [10:0] scroll_mod;
  wire [7:0] tileinfo;
  wire [7:0] colordata;
  wire [14:0] vram_lastcolor_addr;
  wire [31:0] vram_lastcolor_data;
  wire vram_lastcolor_valid;
  wire [3:0] mosaik_cnt;
  wire [30:0] n146734;
  wire [31:0] n146735;
  wire [31:0] n146737;
  wire [30:0] n146738;
  wire [31:0] n146739;
  wire [31:0] n146741;
  wire [13:0] n146742;
  wire [6:0] n146744;
  wire [19:0] n146746;
  wire [19:0] n146747;
  wire [13:0] n146748_tileindex_var;
  wire n146754;
  wire n146755;
  wire [27:0] n146756;
  wire [27:0] n146758;
  wire [30:0] n146760;
  wire n146762;
  wire n146764;
  wire n146766;
  wire n146768;
  wire [3:0] n146769;
  reg [10:0] n146774;
  wire n146776;
  wire n146778;
  wire n146780;
  wire [2:0] n146782;
  wire n146784;
  wire [7:0] n146786;
  wire [10:0] n146787;
  wire n146789;
  wire n146790;
  wire [2:0] n146791;
  wire n146792;
  wire [27:0] n146793;
  wire [27:0] n146794;
  wire [7:0] n146795;
  wire [10:0] n146796;
  wire n146797;
  wire n146799;
  wire [30:0] n146800;
  wire [31:0] n146801;
  wire [31:0] n146803;
  wire [19:0] n146804;
  wire [31:0] n146805;
  wire [31:0] n146807;
  wire [19:0] n146808;
  wire n146810;
  wire [31:0] n146811;
  wire [31:0] n146813;
  wire [19:0] n146814;
  wire [31:0] n146815;
  wire [31:0] n146817;
  wire [19:0] n146818;
  wire n146820;
  wire [31:0] n146821;
  wire [31:0] n146823;
  wire [19:0] n146824;
  wire [31:0] n146825;
  wire [31:0] n146827;
  wire [19:0] n146828;
  wire n146830;
  wire [31:0] n146831;
  wire [31:0] n146833;
  wire [19:0] n146834;
  wire [31:0] n146835;
  wire [31:0] n146837;
  wire [19:0] n146838;
  wire n146840;
  wire [3:0] n146841;
  reg [19:0] n146842;
  reg [19:0] n146843;
  wire n146845;
  wire n146847;
  wire n146848;
  wire [19:0] n146850;
  wire n146851;
  wire n146852;
  wire [19:0] n146854;
  wire n146855;
  wire n146856;
  wire [31:0] n146857;
  wire n146859;
  wire [31:0] n146860;
  wire [31:0] n146862;
  wire [7:0] n146863;
  wire [2:0] n146866;
  wire [7:0] n146867;
  wire [2:0] n146869;
  wire n146870;
  wire [2:0] n146872;
  wire [19:0] n146874;
  wire [19:0] n146875;
  wire [7:0] n146876;
  wire [27:0] n146877;
  wire [27:0] n146878;
  wire [27:0] n146879;
  wire [27:0] n146880;
  wire n146882;
  wire [30:0] n146883;
  wire [31:0] n146884;
  wire [31:0] n146886;
  wire [19:0] n146887;
  wire [31:0] n146888;
  wire [31:0] n146890;
  wire [19:0] n146891;
  wire [39:0] n146892;
  wire [39:0] n146894;
  wire [39:0] n146895;
  wire [39:0] n146896;
  wire [31:0] n146897;
  wire [13:0] n146898;
  wire n146900;
  wire [31:0] n146901;
  wire [31:0] n146903;
  wire [19:0] n146904;
  wire [31:0] n146905;
  wire [31:0] n146907;
  wire [19:0] n146908;
  wire [39:0] n146909;
  wire [39:0] n146911;
  wire [39:0] n146912;
  wire [39:0] n146913;
  wire [31:0] n146914;
  wire [13:0] n146915;
  wire n146917;
  wire [31:0] n146918;
  wire [31:0] n146920;
  wire [19:0] n146921;
  wire [31:0] n146922;
  wire [31:0] n146924;
  wire [19:0] n146925;
  wire [39:0] n146926;
  wire [39:0] n146928;
  wire [39:0] n146929;
  wire [39:0] n146930;
  wire [31:0] n146931;
  wire [13:0] n146932;
  wire n146934;
  wire [31:0] n146935;
  wire [31:0] n146937;
  wire [19:0] n146938;
  wire [31:0] n146939;
  wire [31:0] n146941;
  wire [19:0] n146942;
  wire [39:0] n146943;
  wire [39:0] n146945;
  wire [39:0] n146946;
  wire [39:0] n146947;
  wire [31:0] n146948;
  wire [13:0] n146949;
  wire n146951;
  wire [3:0] n146952;
  reg [13:0] n146953;
  wire [31:0] n146954;
  wire [31:0] n146955;
  wire [30:0] n146956;
  wire [16:0] n146957;
  wire n146959;
  wire [14:0] n146960;
  wire n146961;
  wire n146962;
  wire [1:0] n146963;
  wire [30:0] n146964;
  wire [7:0] n146965;
  wire n146967;
  wire [7:0] n146968;
  wire n146970;
  wire [7:0] n146971;
  wire n146973;
  wire [7:0] n146974;
  wire n146976;
  wire [3:0] n146977;
  reg [7:0] n146978;
  wire [31:0] n146979;
  wire n146981;
  wire [31:0] n146982;
  wire [31:0] n146984;
  wire [1:0] n146985;
  wire [14:0] n146986;
  wire [1:0] n146987;
  wire [30:0] n146988;
  wire [7:0] n146989;
  wire n146991;
  wire [7:0] n146992;
  wire n146994;
  wire [7:0] n146995;
  wire n146997;
  wire [7:0] n146998;
  wire n147000;
  wire [3:0] n147001;
  reg [7:0] n147002;
  wire [2:0] n147004;
  wire [14:0] n147005;
  wire [31:0] n147006;
  wire n147008;
  wire [7:0] n147009;
  wire [2:0] n147010;
  wire [1:0] n147011;
  wire [14:0] n147012;
  wire [31:0] n147013;
  wire n147014;
  wire [7:0] n147015;
  wire [2:0] n147017;
  wire [1:0] n147018;
  wire [14:0] n147019;
  wire [31:0] n147020;
  wire n147021;
  wire [7:0] n147022;
  wire n147024;
  wire [2:0] n147025;
  wire [10:0] n147026;
  wire [2:0] n147027;
  wire [13:0] n147028;
  wire [30:0] n147029;
  wire [31:0] n147030;
  wire [31:0] n147031;
  wire [18:0] n147032;
  wire [16:0] n147034;
  wire n147036;
  wire [14:0] n147037;
  wire n147038;
  wire n147039;
  wire [1:0] n147040;
  wire [7:0] n147041;
  wire n147043;
  wire [7:0] n147044;
  wire n147046;
  wire [7:0] n147047;
  wire n147049;
  wire [7:0] n147050;
  wire n147052;
  wire [3:0] n147053;
  reg [7:0] n147054;
  wire [31:0] n147055;
  wire n147057;
  wire [31:0] n147058;
  wire [31:0] n147060;
  wire [1:0] n147061;
  wire [14:0] n147062;
  wire [1:0] n147063;
  wire [7:0] n147064;
  wire n147066;
  wire [7:0] n147067;
  wire n147069;
  wire [7:0] n147070;
  wire n147072;
  wire [7:0] n147073;
  wire n147075;
  wire [3:0] n147076;
  reg [7:0] n147077;
  wire [2:0] n147079;
  wire [7:0] n147080;
  wire [14:0] n147081;
  wire [31:0] n147082;
  wire n147084;
  wire [2:0] n147085;
  wire [1:0] n147086;
  wire [7:0] n147087;
  wire [14:0] n147088;
  wire [31:0] n147089;
  wire n147090;
  wire [2:0] n147092;
  wire [1:0] n147093;
  wire [7:0] n147094;
  wire [14:0] n147095;
  wire [31:0] n147096;
  wire n147097;
  wire n147099;
  wire n147101;
  wire [31:0] n147102;
  wire n147104;
  wire [31:0] n147105;
  wire [31:0] n147107;
  wire [7:0] n147108;
  wire [2:0] n147111;
  wire [7:0] n147112;
  wire [2:0] n147113;
  wire n147114;
  wire n147116;
  wire [6:0] n147117;
  reg n147119;
  reg [2:0] n147123;
  reg [16:0] n147125;
  reg [1:0] n147129;
  reg [14:0] n147131;
  reg [31:0] n147133;
  reg n147135;
  reg [27:0] n147137;
  reg [27:0] n147139;
  reg [19:0] n147141;
  reg [19:0] n147143;
  reg [7:0] n147145;
  reg [10:0] n147147;
  reg [7:0] n147149;
  reg [7:0] n147151;
  reg [14:0] n147153;
  reg [31:0] n147155;
  reg n147157;
  reg [13:0] n147159;
  wire n147187;
  wire n147188;
  wire [3:0] n147190;
  wire n147192;
  wire n147194;
  wire n147195;
  wire [31:0] n147196;
  wire [31:0] n147198;
  wire [3:0] n147199;
  wire n147200;
  wire n147201;
  wire [8:0] n147203;
  wire n147205;
  wire n147207;
  wire [1:0] n147210;
  wire n147213;
  wire n147214;
  wire [1:0] n147215;
  wire [8:0] n147216;
  wire [3:0] n147218;
  wire n147220;
  wire n147221;
  wire [7:0] n147222;
  wire [1:0] n147223;
  wire [8:0] n147224;
  wire [3:0] n147225;
  wire n147227;
  wire n147229;
  wire [31:0] n147230;
  wire n147232;
  wire [31:0] n147233;
  wire [31:0] n147235;
  wire [1:0] n147236;
  wire n147237;
  wire [14:0] n147238;
  wire [15:0] n147240;
  wire [14:0] n147241;
  wire [15:0] n147243;
  wire [15:0] n147244;
  wire n147247;
  wire [14:0] n147248;
  wire [15:0] n147249;
  wire [15:0] n147250;
  wire [1:0] n147252;
  wire n147254;
  wire [14:0] n147255;
  wire [15:0] n147256;
  wire [15:0] n147257;
  wire [1:0] n147258;
  wire [1:0] n147259;
  wire n147261;
  wire [2:0] n147262;
  reg n147265;
  wire [14:0] n147267;
  wire [14:0] n147268;
  reg [14:0] n147270;
  wire n147271;
  reg n147273;
  reg [7:0] n147275;
  reg [1:0] n147278;
  reg [8:0] n147280;
  reg [1:0] n147283;
  reg [3:0] n147285;
  wire [15:0] n147287;
  reg n147295;
  reg n147296;
  reg [15:0] n147297;
  reg [7:0] n147298;
  reg [2:0] n147299;
  reg [1:0] n147300;
  reg [16:0] n147301;
  reg [1:0] n147302;
  reg [14:0] n147303;
  reg [31:0] n147304;
  reg n147305;
  reg [8:0] n147306;
  reg [1:0] n147307;
  reg [27:0] n147308;
  reg [27:0] n147309;
  reg [19:0] n147310;
  reg [19:0] n147311;
  reg [7:0] n147312;
  reg [10:0] n147313;
  reg [7:0] n147314;
  reg [7:0] n147315;
  reg [14:0] n147316;
  reg [31:0] n147317;
  reg n147318;
  reg [3:0] n147319;
  reg [13:0] n147320;
  assign busy = n147295; //(module output)
  assign pixel_we = n147296; //(module output)
  assign pixeldata = n147297; //(module output)
  assign pixel_x = n147298; //(module output)
  assign palette_drawer_addr = n146744; //(module output)
  assign vram_drawer_addr = n146742; //(module output)
  assign vramfetch = n147299;
  assign palettefetch = n147300;
  assign vram_byteaddr = n147301;
  assign vram_readwait = n147302; // (signal)
  assign vram_lasttile_addr = n147303;
  assign vram_lasttile_data = n147304;
  assign vram_lasttile_valid = n147305;
  assign palette_byteaddr = n147306;
  assign palette_readwait = n147307; // (signal)
  assign mapbaseaddr = n146737; // (signal)
  assign tilebaseaddr = n146741; // (signal)
  assign realx = n147308; // (signal)
  assign realy = n147309; // (signal)
  assign xxx = n147310; // (signal)
  assign yyy = n147311; // (signal)
  assign xxx_pre = n146746; // (signal)
  assign yyy_pre = n146747; // (signal)
  assign x_cnt = n147312; // (signal)
  assign scroll_mod = n147313; // (signal)
  assign tileinfo = n147314;
  assign colordata = n147315;
  assign vram_lastcolor_addr = n147316;
  assign vram_lastcolor_data = n147317;
  assign vram_lastcolor_valid = n147318;
  assign mosaik_cnt = n147319;
  assign n146734 = {26'b0, mapbase};  // uext
  assign n146735 = {1'b0, n146734};  // uext
  assign n146737 = $signed(n146735) * $signed(32'b00000000000000000000100000000000); // smul
  assign n146738 = {29'b0, tilebase};  // uext
  assign n146739 = {1'b0, n146738};  // uext
  assign n146741 = $signed(n146739) * $signed(32'b00000000000000000100000000000000); // smul
  assign n146742 = vram_byteaddr[15:2]; // extract
  assign n146744 = palette_byteaddr[8:2]; // extract
  assign n146746 = realx[27:8]; // extract
  assign n146747 = realy[27:8]; // extract
  assign n146748_tileindex_var = n147320;
  assign n146754 = $unsigned(mosaic_h_size) > $unsigned(4'b0000);
  assign n146755 = n146754 & mosaic;
  assign n146756 = n146755 ? refx_mosaic : refx;
  assign n146758 = n146755 ? refy_mosaic : refy;
  assign n146760 = {29'b0, screensize};  // uext
  assign n146762 = n146760 == 31'b0000000000000000000000000000000;
  assign n146764 = n146760 == 31'b0000000000000000000000000000001;
  assign n146766 = n146760 == 31'b0000000000000000000000000000010;
  assign n146768 = n146760 == 31'b0000000000000000000000000000011;
  assign n146769 = {n146768, n146766, n146764, n146762};
  always @*
    case (n146769)
      4'b1000: n146774 = 11'b10000000000;
      4'b0100: n146774 = 11'b01000000000;
      4'b0010: n146774 = 11'b00100000000;
      4'b0001: n146774 = 11'b00010000000;
      default: n146774 = scroll_mod;
    endcase
  assign n146776 = palettefetch == 2'b00;
  assign n146778 = n146776 ? 1'b0 : n147295;
  assign n146780 = drawline ? 1'b1 : n146778;
  assign n146782 = drawline ? 3'b001 : vramfetch;
  assign n146784 = drawline ? 1'b0 : vram_lasttile_valid;
  assign n146786 = drawline ? 8'b00000000 : x_cnt;
  assign n146787 = drawline ? n146774 : scroll_mod;
  assign n146789 = drawline ? 1'b0 : vram_lastcolor_valid;
  assign n146790 = line_trigger ? n147295 : n146780;
  assign n146791 = line_trigger ? vramfetch : n146782;
  assign n146792 = line_trigger ? vram_lasttile_valid : n146784;
  assign n146793 = line_trigger ? n146756 : realx;
  assign n146794 = line_trigger ? n146758 : realy;
  assign n146795 = line_trigger ? x_cnt : n146786;
  assign n146796 = line_trigger ? scroll_mod : n146787;
  assign n146797 = line_trigger ? vram_lastcolor_valid : n146789;
  assign n146799 = vramfetch == 3'b000;
  assign n146800 = {29'b0, screensize};  // uext
  assign n146801 = {{12{xxx_pre[19]}}, xxx_pre}; // sext
  assign n146803 = n146801 % 32'b00000000000000000000000010000000; // smod
  assign n146804 = n146803[19:0];  // trunc
  assign n146805 = {{12{yyy_pre[19]}}, yyy_pre}; // sext
  assign n146807 = n146805 % 32'b00000000000000000000000010000000; // smod
  assign n146808 = n146807[19:0];  // trunc
  assign n146810 = n146800 == 31'b0000000000000000000000000000000;
  assign n146811 = {{12{xxx_pre[19]}}, xxx_pre}; // sext
  assign n146813 = n146811 % 32'b00000000000000000000000100000000; // smod
  assign n146814 = n146813[19:0];  // trunc
  assign n146815 = {{12{yyy_pre[19]}}, yyy_pre}; // sext
  assign n146817 = n146815 % 32'b00000000000000000000000100000000; // smod
  assign n146818 = n146817[19:0];  // trunc
  assign n146820 = n146800 == 31'b0000000000000000000000000000001;
  assign n146821 = {{12{xxx_pre[19]}}, xxx_pre}; // sext
  assign n146823 = n146821 % 32'b00000000000000000000001000000000; // smod
  assign n146824 = n146823[19:0];  // trunc
  assign n146825 = {{12{yyy_pre[19]}}, yyy_pre}; // sext
  assign n146827 = n146825 % 32'b00000000000000000000001000000000; // smod
  assign n146828 = n146827[19:0];  // trunc
  assign n146830 = n146800 == 31'b0000000000000000000000000000010;
  assign n146831 = {{12{xxx_pre[19]}}, xxx_pre}; // sext
  assign n146833 = n146831 % 32'b00000000000000000000010000000000; // smod
  assign n146834 = n146833[19:0];  // trunc
  assign n146835 = {{12{yyy_pre[19]}}, yyy_pre}; // sext
  assign n146837 = n146835 % 32'b00000000000000000000010000000000; // smod
  assign n146838 = n146837[19:0];  // trunc
  assign n146840 = n146800 == 31'b0000000000000000000000000000011;
  assign n146841 = {n146840, n146830, n146820, n146810};
  always @*
    case (n146841)
      4'b1000: n146842 = n146834;
      4'b0100: n146842 = n146824;
      4'b0010: n146842 = n146814;
      4'b0001: n146842 = n146804;
      default: n146842 = xxx;
    endcase
  always @*
    case (n146841)
      4'b1000: n146843 = n146838;
      4'b0100: n146843 = n146828;
      4'b0010: n146843 = n146818;
      4'b0001: n146843 = n146808;
      default: n146843 = yyy;
    endcase
  assign n146845 = $signed(xxx_pre) < $signed(20'b00000000000000000000);
  assign n146847 = $signed(yyy_pre) < $signed(20'b00000000000000000000);
  assign n146848 = n146845 | n146847;
  assign n146850 = {9'b0, scroll_mod};  // uext
  assign n146851 = $signed(xxx_pre) >= $signed(n146850);
  assign n146852 = n146848 | n146851;
  assign n146854 = {9'b0, scroll_mod};  // uext
  assign n146855 = $signed(yyy_pre) >= $signed(n146854);
  assign n146856 = n146852 | n146855;
  assign n146857 = {24'b0, x_cnt};  // uext
  assign n146859 = $signed(n146857) < $signed(32'b00000000000000000000000011101111);
  assign n146860 = {24'b0, x_cnt};  // uext
  assign n146862 = n146860 + 32'b00000000000000000000000000000001;
  assign n146863 = n146862[7:0];  // trunc
  assign n146866 = n146859 ? 3'b001 : 3'b000;
  assign n146867 = n146870 ? n146863 : x_cnt;
  assign n146869 = n146856 ? n146866 : 3'b010;
  assign n146870 = n146859 & n146856;
  assign n146872 = wrapping ? 3'b010 : n146869;
  assign n146874 = wrapping ? n146842 : xxx_pre;
  assign n146875 = wrapping ? n146843 : yyy_pre;
  assign n146876 = wrapping ? x_cnt : n146867;
  assign n146877 = {{12{dx[15]}}, dx}; // sext
  assign n146878 = realx + n146877;
  assign n146879 = {{12{dy[15]}}, dy}; // sext
  assign n146880 = realy + n146879;
  assign n146882 = vramfetch == 3'b001;
  assign n146883 = {29'b0, screensize};  // uext
  assign n146884 = {{12{xxx[19]}}, xxx}; // sext
  assign n146886 = $signed(n146884) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n146887 = n146886[19:0];  // trunc
  assign n146888 = {{12{yyy[19]}}, yyy}; // sext
  assign n146890 = $signed(n146888) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n146891 = n146890[19:0];  // trunc
  assign n146892 = {{20{n146891[19]}}, n146891}; // sext
  assign n146894 = $signed(n146892) * $signed(40'b0000000000000000000000000000000000010000); // smul
  assign n146895 = {{20{n146887[19]}}, n146887}; // sext
  assign n146896 = n146895 + n146894;
  assign n146897 = n146896[31:0];  // trunc
  assign n146898 = n146897[13:0];  // trunc
  assign n146900 = n146883 == 31'b0000000000000000000000000000000;
  assign n146901 = {{12{xxx[19]}}, xxx}; // sext
  assign n146903 = $signed(n146901) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n146904 = n146903[19:0];  // trunc
  assign n146905 = {{12{yyy[19]}}, yyy}; // sext
  assign n146907 = $signed(n146905) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n146908 = n146907[19:0];  // trunc
  assign n146909 = {{20{n146908[19]}}, n146908}; // sext
  assign n146911 = $signed(n146909) * $signed(40'b0000000000000000000000000000000000100000); // smul
  assign n146912 = {{20{n146904[19]}}, n146904}; // sext
  assign n146913 = n146912 + n146911;
  assign n146914 = n146913[31:0];  // trunc
  assign n146915 = n146914[13:0];  // trunc
  assign n146917 = n146883 == 31'b0000000000000000000000000000001;
  assign n146918 = {{12{xxx[19]}}, xxx}; // sext
  assign n146920 = $signed(n146918) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n146921 = n146920[19:0];  // trunc
  assign n146922 = {{12{yyy[19]}}, yyy}; // sext
  assign n146924 = $signed(n146922) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n146925 = n146924[19:0];  // trunc
  assign n146926 = {{20{n146925[19]}}, n146925}; // sext
  assign n146928 = $signed(n146926) * $signed(40'b0000000000000000000000000000000001000000); // smul
  assign n146929 = {{20{n146921[19]}}, n146921}; // sext
  assign n146930 = n146929 + n146928;
  assign n146931 = n146930[31:0];  // trunc
  assign n146932 = n146931[13:0];  // trunc
  assign n146934 = n146883 == 31'b0000000000000000000000000000010;
  assign n146935 = {{12{xxx[19]}}, xxx}; // sext
  assign n146937 = $signed(n146935) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n146938 = n146937[19:0];  // trunc
  assign n146939 = {{12{yyy[19]}}, yyy}; // sext
  assign n146941 = $signed(n146939) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n146942 = n146941[19:0];  // trunc
  assign n146943 = {{20{n146942[19]}}, n146942}; // sext
  assign n146945 = $signed(n146943) * $signed(40'b0000000000000000000000000000000010000000); // smul
  assign n146946 = {{20{n146938[19]}}, n146938}; // sext
  assign n146947 = n146946 + n146945;
  assign n146948 = n146947[31:0];  // trunc
  assign n146949 = n146948[13:0];  // trunc
  assign n146951 = n146883 == 31'b0000000000000000000000000000011;
  assign n146952 = {n146951, n146934, n146917, n146900};
  always @*
    case (n146952)
      4'b1000: n146953 = n146949;
      4'b0100: n146953 = n146932;
      4'b0010: n146953 = n146915;
      4'b0001: n146953 = n146898;
      default: n146953 = n146748_tileindex_var;
    endcase
  assign n146954 = {18'b0, n146953};  // uext
  assign n146955 = mapbaseaddr + n146954;
  assign n146956 = n146955[30:0];  // trunc
  assign n146957 = n146956[16:0];  // trunc
  assign n146959 = vramfetch == 3'b010;
  assign n146960 = vram_byteaddr[16:2]; // extract
  assign n146961 = vram_lasttile_addr == n146960;
  assign n146962 = n146961 & vram_lasttile_valid;
  assign n146963 = vram_byteaddr[1:0]; // extract
  assign n146964 = {29'b0, n146963};  // uext
  assign n146965 = vram_lasttile_data[7:0]; // extract
  assign n146967 = n146964 == 31'b0000000000000000000000000000000;
  assign n146968 = vram_lasttile_data[15:8]; // extract
  assign n146970 = n146964 == 31'b0000000000000000000000000000001;
  assign n146971 = vram_lasttile_data[23:16]; // extract
  assign n146973 = n146964 == 31'b0000000000000000000000000000010;
  assign n146974 = vram_lasttile_data[31:24]; // extract
  assign n146976 = n146964 == 31'b0000000000000000000000000000011;
  assign n146977 = {n146976, n146973, n146970, n146967};
  always @*
    case (n146977)
      4'b1000: n146978 = n146974;
      4'b0100: n146978 = n146971;
      4'b0010: n146978 = n146968;
      4'b0001: n146978 = n146965;
      default: n146978 = tileinfo;
    endcase
  assign n146979 = {30'b0, vram_readwait};  // uext
  assign n146981 = $signed(n146979) > $signed(32'b00000000000000000000000000000000);
  assign n146982 = {30'b0, vram_readwait};  // uext
  assign n146984 = n146982 - 32'b00000000000000000000000000000001;
  assign n146985 = n146984[1:0];  // trunc
  assign n146986 = vram_byteaddr[16:2]; // extract
  assign n146987 = vram_byteaddr[1:0]; // extract
  assign n146988 = {29'b0, n146987};  // uext
  assign n146989 = vram_drawer_data[7:0]; // extract
  assign n146991 = n146988 == 31'b0000000000000000000000000000000;
  assign n146992 = vram_drawer_data[15:8]; // extract
  assign n146994 = n146988 == 31'b0000000000000000000000000000001;
  assign n146995 = vram_drawer_data[23:16]; // extract
  assign n146997 = n146988 == 31'b0000000000000000000000000000010;
  assign n146998 = vram_drawer_data[31:24]; // extract
  assign n147000 = n146988 == 31'b0000000000000000000000000000011;
  assign n147001 = {n147000, n146997, n146994, n146991};
  always @*
    case (n147001)
      4'b1000: n147002 = n146998;
      4'b0100: n147002 = n146995;
      4'b0010: n147002 = n146992;
      4'b0001: n147002 = n146989;
      default: n147002 = tileinfo;
    endcase
  assign n147004 = vram_drawer_valid ? 3'b100 : vramfetch;
  assign n147005 = vram_drawer_valid ? n146986 : vram_lasttile_addr;
  assign n147006 = vram_drawer_valid ? vram_drawer_data : vram_lasttile_data;
  assign n147008 = vram_drawer_valid ? 1'b1 : vram_lasttile_valid;
  assign n147009 = vram_drawer_valid ? n147002 : tileinfo;
  assign n147010 = n146981 ? vramfetch : n147004;
  assign n147011 = n146981 ? n146985 : vram_readwait;
  assign n147012 = n146981 ? vram_lasttile_addr : n147005;
  assign n147013 = n146981 ? vram_lasttile_data : n147006;
  assign n147014 = n146981 ? vram_lasttile_valid : n147008;
  assign n147015 = n146981 ? tileinfo : n147009;
  assign n147017 = n146962 ? 3'b100 : n147010;
  assign n147018 = n146962 ? vram_readwait : n147011;
  assign n147019 = n146962 ? vram_lasttile_addr : n147012;
  assign n147020 = n146962 ? vram_lasttile_data : n147013;
  assign n147021 = n146962 ? vram_lasttile_valid : n147014;
  assign n147022 = n146962 ? n146978 : n147015;
  assign n147024 = vramfetch == 3'b011;
  assign n147025 = yyy[2:0]; // extract
  assign n147026 = {tileinfo, n147025};
  assign n147027 = xxx[2:0]; // extract
  assign n147028 = {n147026, n147027};
  assign n147029 = {17'b0, n147028};  // uext
  assign n147030 = {1'b0, n147029};  // uext
  assign n147031 = tilebaseaddr + n147030;
  assign n147032 = n147031[18:0];  // trunc
  assign n147034 = n147032[16:0];  // trunc
  assign n147036 = vramfetch == 3'b100;
  assign n147037 = vram_byteaddr[16:2]; // extract
  assign n147038 = vram_lastcolor_addr == n147037;
  assign n147039 = n147038 & vram_lastcolor_valid;
  assign n147040 = vram_byteaddr[1:0]; // extract
  assign n147041 = vram_lastcolor_data[7:0]; // extract
  assign n147043 = n147040 == 2'b00;
  assign n147044 = vram_lastcolor_data[15:8]; // extract
  assign n147046 = n147040 == 2'b01;
  assign n147047 = vram_lastcolor_data[23:16]; // extract
  assign n147049 = n147040 == 2'b10;
  assign n147050 = vram_lastcolor_data[31:24]; // extract
  assign n147052 = n147040 == 2'b11;
  assign n147053 = {n147052, n147049, n147046, n147043};
  always @*
    case (n147053)
      4'b1000: n147054 = n147050;
      4'b0100: n147054 = n147047;
      4'b0010: n147054 = n147044;
      4'b0001: n147054 = n147041;
      default: n147054 = colordata;
    endcase
  assign n147055 = {30'b0, vram_readwait};  // uext
  assign n147057 = $signed(n147055) > $signed(32'b00000000000000000000000000000000);
  assign n147058 = {30'b0, vram_readwait};  // uext
  assign n147060 = n147058 - 32'b00000000000000000000000000000001;
  assign n147061 = n147060[1:0];  // trunc
  assign n147062 = vram_byteaddr[16:2]; // extract
  assign n147063 = vram_byteaddr[1:0]; // extract
  assign n147064 = vram_drawer_data[7:0]; // extract
  assign n147066 = n147063 == 2'b00;
  assign n147067 = vram_drawer_data[15:8]; // extract
  assign n147069 = n147063 == 2'b01;
  assign n147070 = vram_drawer_data[23:16]; // extract
  assign n147072 = n147063 == 2'b10;
  assign n147073 = vram_drawer_data[31:24]; // extract
  assign n147075 = n147063 == 2'b11;
  assign n147076 = {n147075, n147072, n147069, n147066};
  always @*
    case (n147076)
      4'b1000: n147077 = n147073;
      4'b0100: n147077 = n147070;
      4'b0010: n147077 = n147067;
      4'b0001: n147077 = n147064;
      default: n147077 = colordata;
    endcase
  assign n147079 = vram_drawer_valid ? 3'b110 : vramfetch;
  assign n147080 = vram_drawer_valid ? n147077 : colordata;
  assign n147081 = vram_drawer_valid ? n147062 : vram_lastcolor_addr;
  assign n147082 = vram_drawer_valid ? vram_drawer_data : vram_lastcolor_data;
  assign n147084 = vram_drawer_valid ? 1'b1 : vram_lastcolor_valid;
  assign n147085 = n147057 ? vramfetch : n147079;
  assign n147086 = n147057 ? n147061 : vram_readwait;
  assign n147087 = n147057 ? colordata : n147080;
  assign n147088 = n147057 ? vram_lastcolor_addr : n147081;
  assign n147089 = n147057 ? vram_lastcolor_data : n147082;
  assign n147090 = n147057 ? vram_lastcolor_valid : n147084;
  assign n147092 = n147039 ? 3'b110 : n147085;
  assign n147093 = n147039 ? vram_readwait : n147086;
  assign n147094 = n147039 ? n147054 : n147087;
  assign n147095 = n147039 ? vram_lastcolor_addr : n147088;
  assign n147096 = n147039 ? vram_lastcolor_data : n147089;
  assign n147097 = n147039 ? vram_lastcolor_valid : n147090;
  assign n147099 = vramfetch == 3'b101;
  assign n147101 = palettefetch == 2'b00;
  assign n147102 = {24'b0, x_cnt};  // uext
  assign n147104 = $signed(n147102) < $signed(32'b00000000000000000000000011101111);
  assign n147105 = {24'b0, x_cnt};  // uext
  assign n147107 = n147105 + 32'b00000000000000000000000000000001;
  assign n147108 = n147107[7:0];  // trunc
  assign n147111 = n147104 ? 3'b001 : 3'b000;
  assign n147112 = n147114 ? n147108 : x_cnt;
  assign n147113 = n147101 ? n147111 : vramfetch;
  assign n147114 = n147104 & n147101;
  assign n147116 = vramfetch == 3'b110;
  assign n147117 = {n147116, n147099, n147036, n147024, n146959, n146882, n146799};
  always @*
    case (n147117)
      7'b1000000: n147119 = n147295;
      7'b0100000: n147119 = n147295;
      7'b0010000: n147119 = n147295;
      7'b0001000: n147119 = n147295;
      7'b0000100: n147119 = n147295;
      7'b0000010: n147119 = n147295;
      7'b0000001: n147119 = n146790;
      default: n147119 = 1'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147123 = n147113;
      7'b0100000: n147123 = n147092;
      7'b0010000: n147123 = 3'b101;
      7'b0001000: n147123 = n147017;
      7'b0000100: n147123 = 3'b011;
      7'b0000010: n147123 = n146872;
      7'b0000001: n147123 = n146791;
      default: n147123 = 3'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147125 = vram_byteaddr;
      7'b0100000: n147125 = vram_byteaddr;
      7'b0010000: n147125 = n147034;
      7'b0001000: n147125 = vram_byteaddr;
      7'b0000100: n147125 = n146957;
      7'b0000010: n147125 = vram_byteaddr;
      7'b0000001: n147125 = vram_byteaddr;
      default: n147125 = 17'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147129 = vram_readwait;
      7'b0100000: n147129 = n147093;
      7'b0010000: n147129 = 2'b10;
      7'b0001000: n147129 = n147018;
      7'b0000100: n147129 = 2'b10;
      7'b0000010: n147129 = vram_readwait;
      7'b0000001: n147129 = vram_readwait;
      default: n147129 = 2'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147131 = vram_lasttile_addr;
      7'b0100000: n147131 = vram_lasttile_addr;
      7'b0010000: n147131 = vram_lasttile_addr;
      7'b0001000: n147131 = n147019;
      7'b0000100: n147131 = vram_lasttile_addr;
      7'b0000010: n147131 = vram_lasttile_addr;
      7'b0000001: n147131 = vram_lasttile_addr;
      default: n147131 = 15'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147133 = vram_lasttile_data;
      7'b0100000: n147133 = vram_lasttile_data;
      7'b0010000: n147133 = vram_lasttile_data;
      7'b0001000: n147133 = n147020;
      7'b0000100: n147133 = vram_lasttile_data;
      7'b0000010: n147133 = vram_lasttile_data;
      7'b0000001: n147133 = vram_lasttile_data;
      default: n147133 = 32'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147135 = vram_lasttile_valid;
      7'b0100000: n147135 = vram_lasttile_valid;
      7'b0010000: n147135 = vram_lasttile_valid;
      7'b0001000: n147135 = n147021;
      7'b0000100: n147135 = vram_lasttile_valid;
      7'b0000010: n147135 = vram_lasttile_valid;
      7'b0000001: n147135 = n146792;
      default: n147135 = 1'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147137 = realx;
      7'b0100000: n147137 = realx;
      7'b0010000: n147137 = realx;
      7'b0001000: n147137 = realx;
      7'b0000100: n147137 = realx;
      7'b0000010: n147137 = n146878;
      7'b0000001: n147137 = n146793;
      default: n147137 = 28'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147139 = realy;
      7'b0100000: n147139 = realy;
      7'b0010000: n147139 = realy;
      7'b0001000: n147139 = realy;
      7'b0000100: n147139 = realy;
      7'b0000010: n147139 = n146880;
      7'b0000001: n147139 = n146794;
      default: n147139 = 28'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147141 = xxx;
      7'b0100000: n147141 = xxx;
      7'b0010000: n147141 = xxx;
      7'b0001000: n147141 = xxx;
      7'b0000100: n147141 = xxx;
      7'b0000010: n147141 = n146874;
      7'b0000001: n147141 = xxx;
      default: n147141 = 20'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147143 = yyy;
      7'b0100000: n147143 = yyy;
      7'b0010000: n147143 = yyy;
      7'b0001000: n147143 = yyy;
      7'b0000100: n147143 = yyy;
      7'b0000010: n147143 = n146875;
      7'b0000001: n147143 = yyy;
      default: n147143 = 20'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147145 = n147112;
      7'b0100000: n147145 = x_cnt;
      7'b0010000: n147145 = x_cnt;
      7'b0001000: n147145 = x_cnt;
      7'b0000100: n147145 = x_cnt;
      7'b0000010: n147145 = n146876;
      7'b0000001: n147145 = n146795;
      default: n147145 = 8'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147147 = scroll_mod;
      7'b0100000: n147147 = scroll_mod;
      7'b0010000: n147147 = scroll_mod;
      7'b0001000: n147147 = scroll_mod;
      7'b0000100: n147147 = scroll_mod;
      7'b0000010: n147147 = scroll_mod;
      7'b0000001: n147147 = n146796;
      default: n147147 = 11'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147149 = tileinfo;
      7'b0100000: n147149 = tileinfo;
      7'b0010000: n147149 = tileinfo;
      7'b0001000: n147149 = n147022;
      7'b0000100: n147149 = tileinfo;
      7'b0000010: n147149 = tileinfo;
      7'b0000001: n147149 = tileinfo;
      default: n147149 = 8'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147151 = colordata;
      7'b0100000: n147151 = n147094;
      7'b0010000: n147151 = colordata;
      7'b0001000: n147151 = colordata;
      7'b0000100: n147151 = colordata;
      7'b0000010: n147151 = colordata;
      7'b0000001: n147151 = colordata;
      default: n147151 = 8'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147153 = vram_lastcolor_addr;
      7'b0100000: n147153 = n147095;
      7'b0010000: n147153 = vram_lastcolor_addr;
      7'b0001000: n147153 = vram_lastcolor_addr;
      7'b0000100: n147153 = vram_lastcolor_addr;
      7'b0000010: n147153 = vram_lastcolor_addr;
      7'b0000001: n147153 = vram_lastcolor_addr;
      default: n147153 = 15'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147155 = vram_lastcolor_data;
      7'b0100000: n147155 = n147096;
      7'b0010000: n147155 = vram_lastcolor_data;
      7'b0001000: n147155 = vram_lastcolor_data;
      7'b0000100: n147155 = vram_lastcolor_data;
      7'b0000010: n147155 = vram_lastcolor_data;
      7'b0000001: n147155 = vram_lastcolor_data;
      default: n147155 = 32'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147157 = vram_lastcolor_valid;
      7'b0100000: n147157 = n147097;
      7'b0010000: n147157 = vram_lastcolor_valid;
      7'b0001000: n147157 = vram_lastcolor_valid;
      7'b0000100: n147157 = vram_lastcolor_valid;
      7'b0000010: n147157 = vram_lastcolor_valid;
      7'b0000001: n147157 = n146797;
      default: n147157 = 1'bX;
    endcase
  always @*
    case (n147117)
      7'b1000000: n147159 = n146748_tileindex_var;
      7'b0100000: n147159 = n146748_tileindex_var;
      7'b0010000: n147159 = n146748_tileindex_var;
      7'b0001000: n147159 = n146748_tileindex_var;
      7'b0000100: n147159 = n146953;
      7'b0000010: n147159 = n146748_tileindex_var;
      7'b0000001: n147159 = n146748_tileindex_var;
      default: n147159 = 14'bX;
    endcase
  assign n147187 = n147297[15]; // extract
  assign n147188 = drawline ? 1'b1 : n147187;
  assign n147190 = drawline ? 4'b1111 : mosaik_cnt;
  assign n147192 = vramfetch == 3'b110;
  assign n147194 = $unsigned(mosaik_cnt) < $unsigned(mosaic_h_size);
  assign n147195 = mosaic & n147194;
  assign n147196 = {28'b0, mosaik_cnt};  // uext
  assign n147198 = n147196 + 32'b00000000000000000000000000000001;
  assign n147199 = n147198[3:0];  // trunc
  assign n147200 = n147297[15]; // extract
  assign n147201 = ~n147200;
  assign n147203 = {colordata, 1'b0};
  assign n147205 = colordata == 8'b00000000;
  assign n147207 = n147205 ? 1'b1 : n147188;
  assign n147210 = n147205 ? 2'b00 : 2'b01;
  assign n147213 = n147195 ? n147201 : 1'b0;
  assign n147214 = n147195 ? n147188 : n147207;
  assign n147215 = n147195 ? palettefetch : n147210;
  assign n147216 = n147195 ? palette_byteaddr : n147203;
  assign n147218 = n147195 ? n147199 : 4'b0000;
  assign n147220 = n147192 ? n147213 : 1'b0;
  assign n147221 = n147192 ? n147214 : n147188;
  assign n147222 = n147192 ? x_cnt : n147298;
  assign n147223 = n147192 ? n147215 : palettefetch;
  assign n147224 = n147192 ? n147216 : palette_byteaddr;
  assign n147225 = n147192 ? n147218 : n147190;
  assign n147227 = palettefetch == 2'b00;
  assign n147229 = palettefetch == 2'b01;
  assign n147230 = {30'b0, palette_readwait};  // uext
  assign n147232 = $signed(n147230) > $signed(32'b00000000000000000000000000000000);
  assign n147233 = {30'b0, palette_readwait};  // uext
  assign n147235 = n147233 - 32'b00000000000000000000000000000001;
  assign n147236 = n147235[1:0];  // trunc
  assign n147237 = palette_byteaddr[1]; // extract
  assign n147238 = palette_drawer_data[30:16]; // extract
  assign n147240 = {1'b0, n147238};
  assign n147241 = palette_drawer_data[14:0]; // extract
  assign n147243 = {1'b0, n147241};
  assign n147244 = n147237 ? n147240 : n147243;
  assign n147247 = palette_drawer_valid ? 1'b1 : 1'b0;
  assign n147248 = n147297[14:0]; // extract
  assign n147249 = {n147188, n147248};
  assign n147250 = palette_drawer_valid ? n147244 : n147249;
  assign n147252 = palette_drawer_valid ? 2'b00 : palettefetch;
  assign n147254 = n147232 ? 1'b0 : n147247;
  assign n147255 = n147297[14:0]; // extract
  assign n147256 = {n147188, n147255};
  assign n147257 = n147232 ? n147256 : n147250;
  assign n147258 = n147232 ? palettefetch : n147252;
  assign n147259 = n147232 ? n147236 : palette_readwait;
  assign n147261 = palettefetch == 2'b10;
  assign n147262 = {n147261, n147229, n147227};
  always @*
    case (n147262)
      3'b100: n147265 = n147254;
      3'b010: n147265 = 1'b0;
      3'b001: n147265 = n147220;
      default: n147265 = 1'bX;
    endcase
  assign n147267 = n147257[14:0]; // extract
  assign n147268 = n147297[14:0]; // extract
  always @*
    case (n147262)
      3'b100: n147270 = n147267;
      3'b010: n147270 = n147268;
      3'b001: n147270 = n147268;
      default: n147270 = 15'bX;
    endcase
  assign n147271 = n147257[15]; // extract
  always @*
    case (n147262)
      3'b100: n147273 = n147271;
      3'b010: n147273 = n147188;
      3'b001: n147273 = n147221;
      default: n147273 = 1'bX;
    endcase
  always @*
    case (n147262)
      3'b100: n147275 = n147298;
      3'b010: n147275 = n147298;
      3'b001: n147275 = n147222;
      default: n147275 = 8'bX;
    endcase
  always @*
    case (n147262)
      3'b100: n147278 = n147258;
      3'b010: n147278 = 2'b10;
      3'b001: n147278 = n147223;
      default: n147278 = 2'bX;
    endcase
  always @*
    case (n147262)
      3'b100: n147280 = palette_byteaddr;
      3'b010: n147280 = palette_byteaddr;
      3'b001: n147280 = n147224;
      default: n147280 = 9'bX;
    endcase
  always @*
    case (n147262)
      3'b100: n147283 = n147259;
      3'b010: n147283 = 2'b10;
      3'b001: n147283 = palette_readwait;
      default: n147283 = 2'bX;
    endcase
  always @*
    case (n147262)
      3'b100: n147285 = n147190;
      3'b010: n147285 = n147190;
      3'b001: n147285 = n147225;
      default: n147285 = 4'bX;
    endcase
  assign n147287 = {n147273, n147270};
  always @(posedge clk100)
    n147295 <= n147119;
  initial
    n147295 = 1'b0;
  always @(posedge clk100)
    n147296 <= n147265;
  initial
    n147296 = 1'b0;
  always @(posedge clk100)
    n147297 <= n147287;
  initial
    n147297 = 16'b0000000000000000;
  always @(posedge clk100)
    n147298 <= n147275;
  always @(posedge clk100)
    n147299 <= n147123;
  initial
    n147299 = 3'b000;
  always @(posedge clk100)
    n147300 <= n147278;
  initial
    n147300 = 2'b00;
  always @(posedge clk100)
    n147301 <= n147125;
  initial
    n147301 = 17'b00000000000000000;
  always @(posedge clk100)
    n147302 <= n147129;
  always @(posedge clk100)
    n147303 <= n147131;
  initial
    n147303 = 15'b000000000000000;
  always @(posedge clk100)
    n147304 <= n147133;
  initial
    n147304 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n147305 <= n147135;
  initial
    n147305 = 1'b0;
  always @(posedge clk100)
    n147306 <= n147280;
  initial
    n147306 = 9'b000000000;
  always @(posedge clk100)
    n147307 <= n147283;
  always @(posedge clk100)
    n147308 <= n147137;
  always @(posedge clk100)
    n147309 <= n147139;
  always @(posedge clk100)
    n147310 <= n147141;
  always @(posedge clk100)
    n147311 <= n147143;
  always @(posedge clk100)
    n147312 <= n147145;
  always @(posedge clk100)
    n147313 <= n147147;
  always @(posedge clk100)
    n147314 <= n147149;
  initial
    n147314 = 8'b00000000;
  always @(posedge clk100)
    n147315 <= n147151;
  initial
    n147315 = 8'b00000000;
  always @(posedge clk100)
    n147316 <= n147153;
  initial
    n147316 = 15'b000000000000000;
  always @(posedge clk100)
    n147317 <= n147155;
  initial
    n147317 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n147318 <= n147157;
  initial
    n147318 = 1'b0;
  always @(posedge clk100)
    n147319 <= n147285;
  initial
    n147319 = 4'b0000;
  always @(posedge clk100)
    n147320 <= n147159;
  initial
    n147320 = 14'b00000000000000;
  initial n147298 = 0;
  initial n147302 = 0;
  initial n147307 = 0;
  initial n147308 = 0;
  initial n147309 = 0;
  initial n147310 = 0;
  initial n147311 = 0;
  initial n147312 = 0;
  initial n147313 = 0;
endmodule
