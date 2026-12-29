// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_savestates
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset_in,
   output reset_out,
   output regbus_rst,
   input  [7:0] ramtype,
   output load_done,
   input  increasessheadercount,
   input  save,
   input  load,
   input  [31:0] savestate_address,
   output savestate_busy,
   input  system_idle,
   output savestate_slow,
   output [63:0] bus_din,
   output [6:0] bus_adr,
   output bus_wren,
   output bus_rst,
   input  [63:0] bus_dout,
   output loading_savestate,
   output saving_savestate,
   output sleep_savestate,
   input  save_busy,
   output [18:0] save_ramaddr,
   output [2:0] save_ramrden,
   output [2:0] save_ramwren,
   output [15:0] save_ramwritedata,
   input  [7:0] save_ramreaddata_reg,
   input  [15:0] save_ramreaddata_ram,
   input  [15:0] save_ramreaddata_sram,
   output [63:0] bus_out_din,
   input  [63:0] bus_out_dout,
   output [25:0] bus_out_adr,
   output bus_out_rnw,
   output bus_out_ena,
   output [7:0] bus_out_be,
   input  bus_out_done);
  wire [1:0] savetype_counter;
  localparam [95:0] n18319 = 96'b000000000000000000000001000000000000000000000001000000000000000000000000000000000000000000000000;
  wire [95:0] savetypes;
  wire [4:0] state;
  wire [19:0] count;
  wire [19:0] maxcount;
  wire [6:0] settle;
  wire [2:0] bytecounter;
  wire [15:0] save_ramreaddata;
  wire [18:0] ramaddrnext;
  wire [1:0] slowcounter;
  wire [31:0] header_amount;
  wire n18329;
  wire n18330;
  wire [15:0] n18333;
  wire [31:0] n18334;
  wire n18336;
  wire [15:0] n18337;
  wire [31:0] n18338;
  wire n18340;
  wire [15:0] n18341;
  wire n18347;
  wire n18350;
  wire n18353;
  wire n18356;
  wire n18359;
  wire [4:0] n18361;
  reg [31:0] n18362;
  wire [31:0] n18364;
  wire n18366;
  wire [4:0] n18368;
  wire [6:0] n18370;
  wire n18373;
  wire n18374;
  wire [4:0] n18376;
  wire [6:0] n18377;
  wire [31:0] n18378;
  wire n18381;
  wire n18384;
  wire n18386;
  wire n18390;
  wire n18391;
  wire [4:0] n18392;
  wire [6:0] n18393;
  wire [31:0] n18394;
  wire n18396;
  wire n18397;
  wire n18398;
  wire n18400;
  wire [4:0] n18402;
  wire [6:0] n18404;
  wire n18406;
  wire [31:0] n18407;
  wire n18409;
  wire [31:0] n18410;
  wire [31:0] n18412;
  wire [6:0] n18413;
  wire [31:0] n18415;
  wire [30:0] n18416;
  wire [25:0] n18417;
  wire [6:0] n18419;
  wire n18421;
  wire [25:0] n18422;
  wire n18424;
  wire [4:0] n18426;
  wire [19:0] n18428;
  wire [6:0] n18429;
  wire n18431;
  wire n18433;
  wire [25:0] n18435;
  wire [31:0] n18436;
  wire n18438;
  wire [31:0] n18439;
  wire [31:0] n18441;
  wire [19:0] n18442;
  wire [6:0] n18444;
  wire [4:0] n18448;
  wire [19:0] n18450;
  wire n18451;
  wire [6:0] n18452;
  wire [25:0] n18453;
  wire [4:0] n18454;
  wire [19:0] n18455;
  wire n18457;
  wire [31:0] n18458;
  wire n18460;
  wire [1:0] n18462;
  wire [19:0] n18465;
  wire [30:0] n18466;
  wire [25:0] n18467;
  wire [63:0] n18469;
  wire n18470;
  wire [7:0] n18473;
  wire [18:0] n18475;
  wire [63:0] n18476;
  wire [25:0] n18477;
  wire n18480;
  wire [7:0] n18482;
  wire [4:0] n18485;
  wire [19:0] n18487;
  wire [19:0] n18488;
  wire [2:0] n18490;
  wire n18492;
  wire n18493;
  localparam [2:0] n18495 = 3'b000;
  wire [2:0] n18499;
  wire [4:0] n18501;
  wire [1:0] n18503;
  wire n18505;
  wire [31:0] n18506;
  wire n18508;
  wire [31:0] n18509;
  wire n18511;
  wire n18512;
  wire [31:0] n18513;
  wire [31:0] n18515;
  wire [1:0] n18516;
  wire [4:0] n18518;
  wire [1:0] n18519;
  wire n18521;
  wire [31:0] n18522;
  wire n18524;
  wire [7:0] n18534;
  wire [63:0] n18546;
  wire [31:0] n18547;
  wire n18549;
  wire [18:0] n18551;
  wire [18:0] n18553;
  wire [18:0] n18554;
  wire [31:0] n18555;
  wire n18557;
  wire [31:0] n18558;
  wire n18560;
  wire n18561;
  wire [31:0] n18562;
  wire n18564;
  wire [31:0] n18565;
  wire n18567;
  wire n18568;
  wire n18569;
  localparam [2:0] n18571 = 3'b000;
  wire [31:0] n18574;
  wire n18576;
  wire [31:0] n18577;
  wire [31:0] n18579;
  wire [2:0] n18580;
  wire [31:0] n18581;
  wire [31:0] n18583;
  wire [2:0] n18584;
  wire [2:0] n18585;
  wire [2:0] n18587;
  wire n18590;
  wire [4:0] n18593;
  wire [2:0] n18594;
  wire [1:0] n18596;
  wire n18598;
  wire [25:0] n18600;
  wire [31:0] n18601;
  wire [31:0] n18602;
  wire n18603;
  wire [31:0] n18604;
  wire [31:0] n18606;
  wire [19:0] n18607;
  wire [31:0] n18608;
  wire [31:0] n18610;
  wire [1:0] n18611;
  wire [1:0] n18612;
  wire [4:0] n18615;
  wire [25:0] n18619;
  wire [1:0] n18620;
  wire [4:0] n18621;
  wire n18622;
  wire [19:0] n18623;
  wire n18624;
  wire [2:0] n18625;
  wire n18627;
  wire n18629;
  wire n18631;
  wire [4:0] n18633;
  wire n18635;
  wire [31:0] n18636;
  wire n18638;
  wire [31:0] n18639;
  wire [31:0] n18641;
  wire [6:0] n18642;
  wire [30:0] n18643;
  wire [25:0] n18644;
  wire [25:0] n18645;
  wire n18647;
  wire n18650;
  wire [4:0] n18652;
  wire [6:0] n18653;
  wire n18655;
  wire [31:0] n18656;
  wire n18658;
  wire [31:0] n18659;
  wire [31:0] n18661;
  wire [30:0] n18662;
  wire [25:0] n18663;
  wire n18666;
  wire n18669;
  wire n18675;
  wire n18679;
  wire [4:0] n18682;
  wire n18687;
  wire n18689;
  wire n18690;
  wire [6:0] n18691;
  wire n18692;
  wire n18693;
  wire n18694;
  wire n18695;
  wire [25:0] n18696;
  wire n18698;
  wire [4:0] n18699;
  wire n18700;
  wire [19:0] n18701;
  wire n18702;
  wire [31:0] n18703;
  wire n18705;
  wire [63:0] n18706;
  wire n18709;
  wire [4:0] n18711;
  wire n18713;
  wire [25:0] n18715;
  wire [31:0] n18716;
  wire n18718;
  wire [31:0] n18719;
  wire [31:0] n18721;
  wire [19:0] n18722;
  wire [6:0] n18724;
  wire [6:0] n18725;
  wire n18728;
  wire [4:0] n18731;
  wire [19:0] n18733;
  wire n18735;
  wire [31:0] n18736;
  wire n18738;
  wire [1:0] n18740;
  wire [19:0] n18743;
  wire n18746;
  wire n18749;
  wire n18751;
  wire n18753;
  wire [18:0] n18755;
  wire n18758;
  wire [4:0] n18761;
  wire [19:0] n18763;
  wire [19:0] n18764;
  wire [2:0] n18766;
  wire [18:0] n18768;
  wire n18770;
  wire [4:0] n18772;
  wire n18774;
  wire n18775;
  wire [4:0] n18777;
  wire n18779;
  wire [31:0] n18780;
  wire n18782;
  wire [18:0] n18784;
  wire [15:0] n18796;
  wire [18:0] n18798;
  wire [15:0] n18808;
  wire [15:0] n18809;
  wire [18:0] n18810;
  localparam [2:0] n18812 = 3'b000;
  wire [31:0] n18815;
  wire n18817;
  wire [4:0] n18820;
  wire n18822;
  wire n18824;
  wire [31:0] n18825;
  wire n18827;
  wire [31:0] n18828;
  wire n18830;
  wire n18831;
  wire [31:0] n18832;
  wire [31:0] n18834;
  wire [2:0] n18835;
  wire [31:0] n18836;
  wire n18838;
  wire [31:0] n18839;
  wire n18841;
  wire n18842;
  wire [31:0] n18843;
  wire [31:0] n18845;
  wire [2:0] n18846;
  wire [25:0] n18848;
  wire [31:0] n18849;
  wire [31:0] n18850;
  wire n18851;
  wire [31:0] n18852;
  wire [31:0] n18854;
  wire [19:0] n18855;
  wire [31:0] n18856;
  wire [31:0] n18858;
  wire [1:0] n18859;
  wire n18862;
  wire [1:0] n18863;
  wire [4:0] n18866;
  wire [19:0] n18867;
  wire [2:0] n18869;
  wire [25:0] n18870;
  wire n18872;
  wire [1:0] n18873;
  wire [4:0] n18875;
  wire [19:0] n18876;
  wire [2:0] n18877;
  wire [25:0] n18878;
  wire n18880;
  wire [1:0] n18881;
  wire [4:0] n18883;
  wire [19:0] n18885;
  wire [2:0] n18886;
  wire n18888;
  wire [20:0] n18889;
  reg n18892;
  reg n18896;
  reg n18900;
  reg n18903;
  reg [63:0] n18905;
  reg [6:0] n18907;
  reg n18910;
  reg n18914;
  reg n18917;
  reg n18919;
  reg n18921;
  reg [18:0] n18923;
  reg [2:0] n18926;
  reg [2:0] n18930;
  reg [15:0] n18933;
  reg [63:0] n18935;
  reg [25:0] n18937;
  reg n18939;
  reg n18943;
  reg [7:0] n18947;
  reg [1:0] n18951;
  reg [4:0] n18955;
  reg [19:0] n18957;
  reg [19:0] n18959;
  reg [6:0] n18961;
  reg [2:0] n18963;
  reg [18:0] n18965;
  reg [1:0] n18967;
  reg [31:0] n18969;
  wire [4:0] n18971;
  wire [63:0] n19065;
  wire [95:0] n19066;
  wire n19067;
  reg n19068;
  wire n19069;
  reg n19070;
  wire n19071;
  reg n19072;
  wire n19073;
  reg n19074;
  wire [63:0] n19075;
  reg [63:0] n19076;
  wire [6:0] n19077;
  reg [6:0] n19078;
  wire n19079;
  reg n19080;
  wire n19081;
  reg n19082;
  wire n19083;
  reg n19084;
  wire n19085;
  reg n19086;
  wire n19087;
  reg n19088;
  wire [18:0] n19089;
  reg [18:0] n19090;
  wire [2:0] n19091;
  reg [2:0] n19092;
  wire [2:0] n19093;
  reg [2:0] n19094;
  wire [15:0] n19095;
  reg [15:0] n19096;
  wire [63:0] n19097;
  reg [63:0] n19098;
  wire [25:0] n19099;
  reg [25:0] n19100;
  wire n19101;
  reg n19102;
  wire n19103;
  reg n19104;
  wire [7:0] n19105;
  reg [7:0] n19106;
  wire [1:0] n19107;
  reg [1:0] n19108;
  wire [31:0] n19109;
  wire [31:0] n19110;
  wire [31:0] n19111;
  reg [31:0] n19112;
  wire [4:0] n19113;
  reg [4:0] n19114;
  wire [19:0] n19115;
  reg [19:0] n19116;
  wire [19:0] n19117;
  reg [19:0] n19118;
  wire [6:0] n19119;
  reg [6:0] n19120;
  wire [2:0] n19121;
  reg [2:0] n19122;
  wire [18:0] n19123;
  reg [18:0] n19124;
  wire [1:0] n19125;
  reg [1:0] n19126;
  wire [31:0] n19127;
  reg [31:0] n19128;
  wire [127:0] n19130;
  wire [31:0] n19131;
  wire n19132;
  wire n19133;
  wire n19134;
  wire n19135;
  wire n19136;
  wire n19137;
  wire n19138;
  wire n19139;
  wire n19140;
  wire n19141;
  wire n19142;
  wire n19143;
  wire n19144;
  wire [2:0] n19145;
  wire n19146;
  wire n19147;
  wire n19148;
  wire n19149;
  wire n19150;
  wire n19151;
  wire n19152;
  wire n19153;
  wire n19154;
  wire n19155;
  wire n19156;
  wire n19157;
  wire n19158;
  wire n19159;
  wire n19160;
  wire n19161;
  wire n19162;
  wire n19163;
  wire [7:0] n19164;
  wire [7:0] n19165;
  wire [7:0] n19166;
  wire [7:0] n19167;
  wire [7:0] n19168;
  wire [7:0] n19169;
  wire [7:0] n19170;
  wire [7:0] n19171;
  wire [7:0] n19172;
  wire [7:0] n19173;
  wire [7:0] n19174;
  wire [7:0] n19175;
  wire [7:0] n19176;
  wire [7:0] n19177;
  wire [7:0] n19178;
  wire [7:0] n19179;
  wire [63:0] n19180;
  wire n19181;
  wire n19182;
  wire n19183;
  wire n19184;
  wire n19185;
  wire n19186;
  wire n19187;
  wire n19188;
  wire n19189;
  wire n19190;
  wire n19191;
  wire n19192;
  wire n19193;
  wire n19194;
  wire n19195;
  wire n19196;
  wire n19197;
  wire [15:0] n19198;
  wire [15:0] n19199;
  wire [7:0] n19200;
  wire [7:0] n19201;
  wire [7:0] n19202;
  wire [15:0] n19203;
  wire [15:0] n19204;
  wire [7:0] n19205;
  wire [7:0] n19206;
  wire [7:0] n19207;
  wire [15:0] n19208;
  wire [15:0] n19209;
  wire [7:0] n19210;
  wire [7:0] n19211;
  wire [7:0] n19212;
  wire [15:0] n19213;
  wire [15:0] n19214;
  wire [7:0] n19215;
  wire [7:0] n19216;
  wire [7:0] n19217;
  wire [15:0] n19218;
  wire [15:0] n19219;
  wire [7:0] n19220;
  wire [7:0] n19221;
  wire [7:0] n19222;
  wire [15:0] n19223;
  wire [15:0] n19224;
  wire [7:0] n19225;
  wire [7:0] n19226;
  wire [7:0] n19227;
  wire [15:0] n19228;
  wire [15:0] n19229;
  wire [63:0] n19230;
  wire n19231;
  wire n19232;
  wire n19233;
  wire n19234;
  wire n19235;
  wire n19236;
  wire n19237;
  wire n19238;
  wire n19239;
  wire n19240;
  wire n19241;
  wire n19242;
  wire n19243;
  wire [2:0] n19244;
  wire [127:0] n19246;
  wire [31:0] n19247;
  wire [7:0] n19248;
  wire [5:0] n19250;
  wire n19251;
  wire n19252;
  wire n19253;
  wire n19254;
  wire n19255;
  wire n19256;
  wire n19257;
  wire n19258;
  wire n19259;
  wire n19260;
  wire n19261;
  wire n19262;
  wire n19263;
  wire [2:0] n19264;
  assign reset_out = n19068;
  assign regbus_rst = n19070;
  assign load_done = n19072;
  assign savestate_busy = n18330;
  assign savestate_slow = n19074;
  assign bus_din = n19076;
  assign bus_adr = n19078;
  assign bus_wren = n19080;
  assign bus_rst = n19082;
  assign loading_savestate = n19084;
  assign saving_savestate = n19086;
  assign sleep_savestate = n19088;
  assign save_ramaddr = n19090;
  assign save_ramrden = n19092;
  assign save_ramwren = n19094;
  assign save_ramwritedata = n19096;
  assign bus_out_din = n19098;
  assign bus_out_adr = n19100;
  assign bus_out_rnw = n19102;
  assign bus_out_ena = n19104;
  assign bus_out_be = n19106;
  assign savetype_counter = n19108;
  assign savetypes = n19066;
  assign state = n19114;
  assign count = n19116;
  assign maxcount = n19118;
  assign settle = n19120;
  assign bytecounter = n19122;
  assign save_ramreaddata = n18337;
  assign ramaddrnext = n19124;
  assign slowcounter = n19126;
  assign header_amount = n19128;
  assign n18329 = state == 5'b00000;
  assign n18330 = n18329 ? 1'b0 : 1'b1;
  assign n18333 = {8'b00000000, save_ramreaddata_reg};
  assign n18334 = {30'b0, savetype_counter};  // uext
  assign n18336 = n18334 == 32'b00000000000000000000000000000000;
  assign n18337 = n18336 ? n18333 : n18341;
  assign n18338 = {30'b0, savetype_counter};  // uext
  assign n18340 = n18338 == 32'b00000000000000000000000000000001;
  assign n18341 = n18340 ? save_ramreaddata_ram : save_ramreaddata_sram;
  assign n18347 = ramtype == 8'b00000001;
  assign n18350 = ramtype == 8'b00000010;
  assign n18353 = ramtype == 8'b00000011;
  assign n18356 = ramtype == 8'b00000100;
  assign n18359 = ramtype == 8'b00000101;
  assign n18361 = {n18359, n18356, n18353, n18350, n18347};
  always @*
    case (n18361)
      5'b10000: n18362 = 32'b00000000000010000000000000000000;
      5'b01000: n18362 = 32'b00000000000001000000000000000000;
      5'b00100: n18362 = 32'b00000000000000100000000000000000;
      5'b00010: n18362 = 32'b00000000000000001000000000000000;
      5'b00001: n18362 = 32'b00000000000000000010000000000000;
      default: n18362 = 32'b00000000000000000000000000000000;
    endcase
  assign n18364 = header_amount + 32'b00000000000000000000000000000001;
  assign n18366 = load ? 1'b1 : n19088;
  assign n18368 = load ? 5'b01011 : state;
  assign n18370 = load ? 7'b0000000 : settle;
  assign n18373 = save ? 1'b1 : 1'b0;
  assign n18374 = save ? n19088 : n18366;
  assign n18376 = save ? 5'b00001 : n18368;
  assign n18377 = save ? settle : n18370;
  assign n18378 = save ? n18364 : header_amount;
  assign n18381 = reset_in ? 1'b1 : 1'b0;
  assign n18384 = reset_in ? 1'b1 : 1'b0;
  assign n18386 = reset_in ? 1'b0 : n18373;
  assign n18390 = reset_in ? 1'b1 : 1'b0;
  assign n18391 = reset_in ? n19088 : n18374;
  assign n18392 = reset_in ? state : n18376;
  assign n18393 = reset_in ? settle : n18377;
  assign n18394 = reset_in ? header_amount : n18378;
  assign n18396 = state == 5'b00000;
  assign n18397 = ~ce;
  assign n18398 = n18397 & system_idle;
  assign n18400 = n18398 ? 1'b1 : n19088;
  assign n18402 = n18398 ? 5'b00010 : state;
  assign n18404 = n18398 ? 7'b0000000 : settle;
  assign n18406 = state == 5'b00001;
  assign n18407 = {25'b0, settle};  // uext
  assign n18409 = $signed(n18407) < $signed(32'b00000000000000000000000001100100);
  assign n18410 = {25'b0, settle};  // uext
  assign n18412 = n18410 + 32'b00000000000000000000000000000001;
  assign n18413 = n18412[6:0];  // trunc
  assign n18415 = savestate_address + 32'b00000000000000000000000000000010;
  assign n18416 = n18415[30:0];  // trunc
  assign n18417 = n18416[25:0];  // trunc
  assign n18419 = n18409 ? n19078 : 7'b0000000;
  assign n18421 = n18409 ? n19086 : 1'b1;
  assign n18422 = n18409 ? n19100 : n18417;
  assign n18424 = n18409 ? n19102 : 1'b0;
  assign n18426 = n18409 ? state : 5'b00011;
  assign n18428 = n18409 ? count : 20'b00000000000000000001;
  assign n18429 = n18409 ? n18413 : settle;
  assign n18431 = state == 5'b00010;
  assign n18433 = state == 5'b00011;
  assign n18435 = n19100 + 26'b00000000000000000000000010;
  assign n18436 = {12'b0, count};  // uext
  assign n18438 = $signed(n18436) < $signed(32'b00000000000000000000000000111111);
  assign n18439 = {12'b0, count};  // uext
  assign n18441 = n18439 + 32'b00000000000000000000000000000001;
  assign n18442 = n18441[19:0];  // trunc
  assign n18444 = n19078 + 7'b0000001;
  assign n18448 = n18438 ? 5'b00011 : 5'b00101;
  assign n18450 = n18438 ? n18442 : 20'b00000000000000001000;
  assign n18451 = n18438 & bus_out_done;
  assign n18452 = n18451 ? n18444 : n19078;
  assign n18453 = bus_out_done ? n18435 : n19100;
  assign n18454 = bus_out_done ? n18448 : state;
  assign n18455 = bus_out_done ? n18450 : count;
  assign n18457 = state == 5'b00100;
  assign n18458 = {30'b0, savetype_counter};  // uext
  assign n18460 = $signed(n18458) < $signed(32'b00000000000000000000000000000011);
  assign n18462 = 2'b10 - savetype_counter;
  assign n18465 = n19131[19:0];  // trunc
  assign n18466 = savestate_address[30:0];  // trunc
  assign n18467 = n18466[25:0];  // trunc
  assign n18469 = {32'b00000000000000100100100111110000, header_amount};
  assign n18470 = ~increasessheadercount;
  assign n18473 = n18470 ? 8'b11110000 : 8'b11111111;
  assign n18475 = n18460 ? 19'b0000000000000000000 : n19090;
  assign n18476 = n18460 ? n19098 : n18469;
  assign n18477 = n18460 ? n19100 : n18467;
  assign n18480 = n18460 ? 1'b0 : 1'b1;
  assign n18482 = n18460 ? 8'b11111111 : n18473;
  assign n18485 = n18460 ? 5'b00110 : 5'b01010;
  assign n18487 = n18460 ? 20'b00000000000000001000 : count;
  assign n18488 = n18460 ? n18465 : maxcount;
  assign n18490 = n18460 ? 3'b000 : bytecounter;
  assign n18492 = state == 5'b00101;
  assign n18493 = ~save_busy;
  assign n18499 = n18493 ? n19145 : 3'b000;
  assign n18501 = n18493 ? 5'b00111 : state;
  assign n18503 = n18493 ? 2'b00 : slowcounter;
  assign n18505 = state == 5'b00110;
  assign n18506 = {30'b0, savetype_counter};  // uext
  assign n18508 = n18506 == 32'b00000000000000000000000000000010;
  assign n18509 = {30'b0, slowcounter};  // uext
  assign n18511 = $signed(n18509) < $signed(32'b00000000000000000000000000000010);
  assign n18512 = n18511 & n18508;
  assign n18513 = {30'b0, slowcounter};  // uext
  assign n18515 = n18513 + 32'b00000000000000000000000000000001;
  assign n18516 = n18515[1:0];  // trunc
  assign n18518 = n18512 ? state : 5'b01000;
  assign n18519 = n18512 ? n18516 : slowcounter;
  assign n18521 = state == 5'b00111;
  assign n18522 = {30'b0, savetype_counter};  // uext
  assign n18524 = n18522 == 32'b00000000000000000000000000000000;
  assign n18534 = save_ramreaddata[7:0];
  assign n18546 = n18524 ? n19180 : n19230;
  assign n18547 = {30'b0, savetype_counter};  // uext
  assign n18549 = n18547 == 32'b00000000000000000000000000000000;
  assign n18551 = n19090 + 19'b0000000000000000001;
  assign n18553 = n19090 + 19'b0000000000000000010;
  assign n18554 = n18549 ? n18551 : n18553;
  assign n18555 = {30'b0, savetype_counter};  // uext
  assign n18557 = n18555 == 32'b00000000000000000000000000000000;
  assign n18558 = {29'b0, bytecounter};  // uext
  assign n18560 = $signed(n18558) < $signed(32'b00000000000000000000000000000111);
  assign n18561 = n18560 & n18557;
  assign n18562 = {30'b0, savetype_counter};  // uext
  assign n18564 = $signed(n18562) > $signed(32'b00000000000000000000000000000000);
  assign n18565 = {29'b0, bytecounter};  // uext
  assign n18567 = $signed(n18565) < $signed(32'b00000000000000000000000000000110);
  assign n18568 = n18567 & n18564;
  assign n18569 = n18561 | n18568;
  assign n18574 = {30'b0, savetype_counter};  // uext
  assign n18576 = n18574 == 32'b00000000000000000000000000000000;
  assign n18577 = {29'b0, bytecounter};  // uext
  assign n18579 = n18577 + 32'b00000000000000000000000000000001;
  assign n18580 = n18579[2:0];  // trunc
  assign n18581 = {29'b0, bytecounter};  // uext
  assign n18583 = n18581 + 32'b00000000000000000000000000000010;
  assign n18584 = n18583[2:0];  // trunc
  assign n18585 = n18576 ? n18580 : n18584;
  assign n18587 = n18569 ? n19244 : 3'b000;
  assign n18590 = n18569 ? 1'b0 : 1'b1;
  assign n18593 = n18569 ? 5'b00111 : 5'b01001;
  assign n18594 = n18569 ? n18585 : bytecounter;
  assign n18596 = n18569 ? 2'b00 : slowcounter;
  assign n18598 = state == 5'b01000;
  assign n18600 = n19100 + 26'b00000000000000000000000010;
  assign n18601 = {12'b0, count};  // uext
  assign n18602 = {12'b0, maxcount};  // uext
  assign n18603 = $signed(n18601) < $signed(n18602);
  assign n18604 = {12'b0, count};  // uext
  assign n18606 = n18604 + 32'b00000000000000000000000000001000;
  assign n18607 = n18606[19:0];  // trunc
  assign n18608 = {30'b0, savetype_counter};  // uext
  assign n18610 = n18608 + 32'b00000000000000000000000000000001;
  assign n18611 = n18610[1:0];  // trunc
  assign n18612 = n18603 ? savetype_counter : n18611;
  assign n18615 = n18603 ? 5'b00110 : 5'b00101;
  assign n18619 = bus_out_done ? n18600 : n19100;
  assign n18620 = bus_out_done ? n18612 : savetype_counter;
  assign n18621 = bus_out_done ? n18615 : state;
  assign n18622 = n18603 & bus_out_done;
  assign n18623 = n18622 ? n18607 : count;
  assign n18624 = n18603 & bus_out_done;
  assign n18625 = n18624 ? 3'b000 : bytecounter;
  assign n18627 = state == 5'b01001;
  assign n18629 = bus_out_done ? 1'b0 : n19086;
  assign n18631 = bus_out_done ? 1'b0 : n19088;
  assign n18633 = bus_out_done ? 5'b00000 : state;
  assign n18635 = state == 5'b01010;
  assign n18636 = {25'b0, settle};  // uext
  assign n18638 = $signed(n18636) < $signed(32'b00000000000000000000000001100100);
  assign n18639 = {25'b0, settle};  // uext
  assign n18641 = n18639 + 32'b00000000000000000000000000000001;
  assign n18642 = n18641[6:0];  // trunc
  assign n18643 = savestate_address[30:0];  // trunc
  assign n18644 = n18643[25:0];  // trunc
  assign n18645 = n18638 ? n19100 : n18644;
  assign n18647 = n18638 ? n19102 : 1'b1;
  assign n18650 = n18638 ? 1'b0 : 1'b1;
  assign n18652 = n18638 ? state : 5'b01100;
  assign n18653 = n18638 ? n18642 : settle;
  assign n18655 = state == 5'b01011;
  assign n18656 = bus_out_dout[63:32];
  assign n18658 = n18656 == 32'b00000000000000100100100111110000;
  assign n18659 = bus_out_dout[31:0];
  assign n18661 = savestate_address + 32'b00000000000000000000000000000010;
  assign n18662 = n18661[30:0];  // trunc
  assign n18663 = n18662[25:0];  // trunc
  assign n18666 = n18658 ? 1'b1 : 1'b0;
  assign n18669 = n18658 ? 1'b1 : 1'b0;
  assign n18675 = n18658 ? n19088 : 1'b0;
  assign n18679 = n18658 ? 1'b1 : 1'b0;
  assign n18682 = n18658 ? 5'b01101 : 5'b00000;
  assign n18687 = bus_out_done ? n18666 : 1'b0;
  assign n18689 = bus_out_done ? n18669 : 1'b0;
  assign n18690 = n18658 & bus_out_done;
  assign n18691 = n18690 ? 7'b0000000 : n19078;
  assign n18692 = n18658 & bus_out_done;
  assign n18693 = n18692 ? 1'b1 : n19084;
  assign n18694 = bus_out_done ? n18675 : n19088;
  assign n18695 = n18658 & bus_out_done;
  assign n18696 = n18695 ? n18663 : n19100;
  assign n18698 = bus_out_done ? n18679 : 1'b0;
  assign n18699 = bus_out_done ? n18682 : state;
  assign n18700 = n18658 & bus_out_done;
  assign n18701 = n18700 ? 20'b00000000000000000001 : count;
  assign n18702 = n18658 & bus_out_done;
  assign n18703 = n18702 ? n18659 : header_amount;
  assign n18705 = state == 5'b01100;
  assign n18706 = bus_out_done ? bus_out_dout : n19076;
  assign n18709 = bus_out_done ? 1'b1 : 1'b0;
  assign n18711 = bus_out_done ? 5'b01110 : state;
  assign n18713 = state == 5'b01101;
  assign n18715 = n19100 + 26'b00000000000000000000000010;
  assign n18716 = {12'b0, count};  // uext
  assign n18718 = $signed(n18716) < $signed(32'b00000000000000000000000000111111);
  assign n18719 = {12'b0, count};  // uext
  assign n18721 = n18719 + 32'b00000000000000000000000000000001;
  assign n18722 = n18721[19:0];  // trunc
  assign n18724 = n19078 + 7'b0000001;
  assign n18725 = n18718 ? n18724 : n19078;
  assign n18728 = n18718 ? 1'b1 : 1'b0;
  assign n18731 = n18718 ? 5'b01101 : 5'b01111;
  assign n18733 = n18718 ? n18722 : 20'b00000000000000001000;
  assign n18735 = state == 5'b01110;
  assign n18736 = {30'b0, savetype_counter};  // uext
  assign n18738 = $signed(n18736) < $signed(32'b00000000000000000000000000000011);
  assign n18740 = 2'b10 - savetype_counter;
  assign n18743 = n19247[19:0];  // trunc
  assign n18746 = n18738 ? 1'b0 : 1'b1;
  assign n18749 = n18738 ? 1'b0 : 1'b1;
  assign n18751 = n18738 ? n19084 : 1'b0;
  assign n18753 = n18738 ? n19088 : 1'b0;
  assign n18755 = n18738 ? 19'b0000000000000000000 : n19090;
  assign n18758 = n18738 ? 1'b1 : 1'b0;
  assign n18761 = n18738 ? 5'b10000 : 5'b00000;
  assign n18763 = n18738 ? 20'b00000000000000001000 : count;
  assign n18764 = n18738 ? n18743 : maxcount;
  assign n18766 = n18738 ? 3'b000 : bytecounter;
  assign n18768 = n18738 ? 19'b0000000000000000000 : ramaddrnext;
  assign n18770 = state == 5'b01111;
  assign n18772 = bus_out_done ? 5'b10001 : state;
  assign n18774 = state == 5'b10000;
  assign n18775 = ~save_busy;
  assign n18777 = n18775 ? 5'b10010 : state;
  assign n18779 = state == 5'b10001;
  assign n18780 = {30'b0, savetype_counter};  // uext
  assign n18782 = n18780 == 32'b00000000000000000000000000000000;
  assign n18784 = ramaddrnext + 19'b0000000000000000001;
  assign n18796 = {8'b00000000, n19248};
  assign n18798 = ramaddrnext + 19'b0000000000000000010;
  assign n18808 = bus_out_dout[n19250 + 0 +: 16]; // dyn_extract
  assign n18809 = n18782 ? n18796 : n18808;
  assign n18810 = n18782 ? n18784 : n18798;
  assign n18815 = {30'b0, savetype_counter};  // uext
  assign n18817 = n18815 == 32'b00000000000000000000000000000010;
  assign n18820 = n18817 ? 5'b10011 : 5'b10100;
  assign n18822 = state == 5'b10010;
  assign n18824 = state == 5'b10011;
  assign n18825 = {29'b0, bytecounter};  // uext
  assign n18827 = $signed(n18825) < $signed(32'b00000000000000000000000000000111);
  assign n18828 = {30'b0, savetype_counter};  // uext
  assign n18830 = n18828 == 32'b00000000000000000000000000000000;
  assign n18831 = n18830 & n18827;
  assign n18832 = {29'b0, bytecounter};  // uext
  assign n18834 = n18832 + 32'b00000000000000000000000000000001;
  assign n18835 = n18834[2:0];  // trunc
  assign n18836 = {29'b0, bytecounter};  // uext
  assign n18838 = $signed(n18836) < $signed(32'b00000000000000000000000000000110);
  assign n18839 = {30'b0, savetype_counter};  // uext
  assign n18841 = $signed(n18839) > $signed(32'b00000000000000000000000000000000);
  assign n18842 = n18841 & n18838;
  assign n18843 = {29'b0, bytecounter};  // uext
  assign n18845 = n18843 + 32'b00000000000000000000000000000010;
  assign n18846 = n18845[2:0];  // trunc
  assign n18848 = n19100 + 26'b00000000000000000000000010;
  assign n18849 = {12'b0, count};  // uext
  assign n18850 = {12'b0, maxcount};  // uext
  assign n18851 = $signed(n18849) < $signed(n18850);
  assign n18852 = {12'b0, count};  // uext
  assign n18854 = n18852 + 32'b00000000000000000000000000001000;
  assign n18855 = n18854[19:0];  // trunc
  assign n18856 = {30'b0, savetype_counter};  // uext
  assign n18858 = n18856 + 32'b00000000000000000000000000000001;
  assign n18859 = n18858[1:0];  // trunc
  assign n18862 = n18851 ? 1'b1 : 1'b0;
  assign n18863 = n18851 ? savetype_counter : n18859;
  assign n18866 = n18851 ? 5'b10000 : 5'b01111;
  assign n18867 = n18851 ? n18855 : count;
  assign n18869 = n18851 ? 3'b000 : bytecounter;
  assign n18870 = n18842 ? n19100 : n18848;
  assign n18872 = n18842 ? 1'b0 : n18862;
  assign n18873 = n18842 ? savetype_counter : n18863;
  assign n18875 = n18842 ? 5'b10010 : n18866;
  assign n18876 = n18842 ? count : n18867;
  assign n18877 = n18842 ? n18846 : n18869;
  assign n18878 = n18831 ? n19100 : n18870;
  assign n18880 = n18831 ? 1'b0 : n18872;
  assign n18881 = n18831 ? savetype_counter : n18873;
  assign n18883 = n18831 ? 5'b10010 : n18875;
  assign n18885 = n18831 ? count : n18876;
  assign n18886 = n18831 ? n18835 : n18877;
  assign n18888 = state == 5'b10100;
  assign n18889 = {n18888, n18824, n18822, n18779, n18774, n18770, n18735, n18713, n18705, n18655, n18635, n18627, n18598, n18521, n18505, n18492, n18457, n18433, n18431, n18406, n18396};
  always @*
    case (n18889)
      21'b100000000000000000000: n18892 = 1'b0;
      21'b010000000000000000000: n18892 = 1'b0;
      21'b001000000000000000000: n18892 = 1'b0;
      21'b000100000000000000000: n18892 = 1'b0;
      21'b000010000000000000000: n18892 = 1'b0;
      21'b000001000000000000000: n18892 = n18746;
      21'b000000100000000000000: n18892 = 1'b0;
      21'b000000010000000000000: n18892 = 1'b0;
      21'b000000001000000000000: n18892 = n18687;
      21'b000000000100000000000: n18892 = 1'b0;
      21'b000000000010000000000: n18892 = 1'b0;
      21'b000000000001000000000: n18892 = 1'b0;
      21'b000000000000100000000: n18892 = 1'b0;
      21'b000000000000010000000: n18892 = 1'b0;
      21'b000000000000001000000: n18892 = 1'b0;
      21'b000000000000000100000: n18892 = 1'b0;
      21'b000000000000000010000: n18892 = 1'b0;
      21'b000000000000000001000: n18892 = 1'b0;
      21'b000000000000000000100: n18892 = 1'b0;
      21'b000000000000000000010: n18892 = 1'b0;
      21'b000000000000000000001: n18892 = n18381;
      default: n18892 = 1'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18896 = 1'b0;
      21'b010000000000000000000: n18896 = 1'b0;
      21'b001000000000000000000: n18896 = 1'b0;
      21'b000100000000000000000: n18896 = 1'b0;
      21'b000010000000000000000: n18896 = 1'b0;
      21'b000001000000000000000: n18896 = 1'b0;
      21'b000000100000000000000: n18896 = 1'b0;
      21'b000000010000000000000: n18896 = 1'b0;
      21'b000000001000000000000: n18896 = n18689;
      21'b000000000100000000000: n18896 = 1'b0;
      21'b000000000010000000000: n18896 = 1'b0;
      21'b000000000001000000000: n18896 = 1'b0;
      21'b000000000000100000000: n18896 = 1'b0;
      21'b000000000000010000000: n18896 = 1'b0;
      21'b000000000000001000000: n18896 = 1'b0;
      21'b000000000000000100000: n18896 = 1'b0;
      21'b000000000000000010000: n18896 = 1'b0;
      21'b000000000000000001000: n18896 = 1'b0;
      21'b000000000000000000100: n18896 = 1'b0;
      21'b000000000000000000010: n18896 = 1'b0;
      21'b000000000000000000001: n18896 = n18384;
      default: n18896 = 1'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18900 = 1'b0;
      21'b010000000000000000000: n18900 = 1'b0;
      21'b001000000000000000000: n18900 = 1'b0;
      21'b000100000000000000000: n18900 = 1'b0;
      21'b000010000000000000000: n18900 = 1'b0;
      21'b000001000000000000000: n18900 = n18749;
      21'b000000100000000000000: n18900 = 1'b0;
      21'b000000010000000000000: n18900 = 1'b0;
      21'b000000001000000000000: n18900 = 1'b0;
      21'b000000000100000000000: n18900 = 1'b0;
      21'b000000000010000000000: n18900 = 1'b0;
      21'b000000000001000000000: n18900 = 1'b0;
      21'b000000000000100000000: n18900 = 1'b0;
      21'b000000000000010000000: n18900 = 1'b0;
      21'b000000000000001000000: n18900 = 1'b0;
      21'b000000000000000100000: n18900 = 1'b0;
      21'b000000000000000010000: n18900 = 1'b0;
      21'b000000000000000001000: n18900 = 1'b0;
      21'b000000000000000000100: n18900 = 1'b0;
      21'b000000000000000000010: n18900 = 1'b0;
      21'b000000000000000000001: n18900 = 1'b0;
      default: n18900 = 1'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18903 = n19074;
      21'b010000000000000000000: n18903 = n19074;
      21'b001000000000000000000: n18903 = n19074;
      21'b000100000000000000000: n18903 = n19074;
      21'b000010000000000000000: n18903 = n19074;
      21'b000001000000000000000: n18903 = n19074;
      21'b000000100000000000000: n18903 = n19074;
      21'b000000010000000000000: n18903 = n19074;
      21'b000000001000000000000: n18903 = n19074;
      21'b000000000100000000000: n18903 = n19074;
      21'b000000000010000000000: n18903 = n19074;
      21'b000000000001000000000: n18903 = n19074;
      21'b000000000000100000000: n18903 = n19074;
      21'b000000000000010000000: n18903 = n19074;
      21'b000000000000001000000: n18903 = n19074;
      21'b000000000000000100000: n18903 = n19074;
      21'b000000000000000010000: n18903 = n19074;
      21'b000000000000000001000: n18903 = n19074;
      21'b000000000000000000100: n18903 = n19074;
      21'b000000000000000000010: n18903 = n19074;
      21'b000000000000000000001: n18903 = n18386;
      default: n18903 = 1'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18905 = n19076;
      21'b010000000000000000000: n18905 = n19076;
      21'b001000000000000000000: n18905 = n19076;
      21'b000100000000000000000: n18905 = n19076;
      21'b000010000000000000000: n18905 = n19076;
      21'b000001000000000000000: n18905 = n19076;
      21'b000000100000000000000: n18905 = n19076;
      21'b000000010000000000000: n18905 = n18706;
      21'b000000001000000000000: n18905 = n19076;
      21'b000000000100000000000: n18905 = n19076;
      21'b000000000010000000000: n18905 = n19076;
      21'b000000000001000000000: n18905 = n19076;
      21'b000000000000100000000: n18905 = n19076;
      21'b000000000000010000000: n18905 = n19076;
      21'b000000000000001000000: n18905 = n19076;
      21'b000000000000000100000: n18905 = n19076;
      21'b000000000000000010000: n18905 = n19076;
      21'b000000000000000001000: n18905 = n19076;
      21'b000000000000000000100: n18905 = n19076;
      21'b000000000000000000010: n18905 = n19076;
      21'b000000000000000000001: n18905 = n19076;
      default: n18905 = 64'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18907 = n19078;
      21'b010000000000000000000: n18907 = n19078;
      21'b001000000000000000000: n18907 = n19078;
      21'b000100000000000000000: n18907 = n19078;
      21'b000010000000000000000: n18907 = n19078;
      21'b000001000000000000000: n18907 = n19078;
      21'b000000100000000000000: n18907 = n18725;
      21'b000000010000000000000: n18907 = n19078;
      21'b000000001000000000000: n18907 = n18691;
      21'b000000000100000000000: n18907 = n19078;
      21'b000000000010000000000: n18907 = n19078;
      21'b000000000001000000000: n18907 = n19078;
      21'b000000000000100000000: n18907 = n19078;
      21'b000000000000010000000: n18907 = n19078;
      21'b000000000000001000000: n18907 = n19078;
      21'b000000000000000100000: n18907 = n19078;
      21'b000000000000000010000: n18907 = n18452;
      21'b000000000000000001000: n18907 = n19078;
      21'b000000000000000000100: n18907 = n18419;
      21'b000000000000000000010: n18907 = n19078;
      21'b000000000000000000001: n18907 = n19078;
      default: n18907 = 7'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18910 = 1'b0;
      21'b010000000000000000000: n18910 = 1'b0;
      21'b001000000000000000000: n18910 = 1'b0;
      21'b000100000000000000000: n18910 = 1'b0;
      21'b000010000000000000000: n18910 = 1'b0;
      21'b000001000000000000000: n18910 = 1'b0;
      21'b000000100000000000000: n18910 = 1'b0;
      21'b000000010000000000000: n18910 = n18709;
      21'b000000001000000000000: n18910 = 1'b0;
      21'b000000000100000000000: n18910 = 1'b0;
      21'b000000000010000000000: n18910 = 1'b0;
      21'b000000000001000000000: n18910 = 1'b0;
      21'b000000000000100000000: n18910 = 1'b0;
      21'b000000000000010000000: n18910 = 1'b0;
      21'b000000000000001000000: n18910 = 1'b0;
      21'b000000000000000100000: n18910 = 1'b0;
      21'b000000000000000010000: n18910 = 1'b0;
      21'b000000000000000001000: n18910 = 1'b0;
      21'b000000000000000000100: n18910 = 1'b0;
      21'b000000000000000000010: n18910 = 1'b0;
      21'b000000000000000000001: n18910 = 1'b0;
      default: n18910 = 1'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18914 = 1'b0;
      21'b010000000000000000000: n18914 = 1'b0;
      21'b001000000000000000000: n18914 = 1'b0;
      21'b000100000000000000000: n18914 = 1'b0;
      21'b000010000000000000000: n18914 = 1'b0;
      21'b000001000000000000000: n18914 = 1'b0;
      21'b000000100000000000000: n18914 = 1'b0;
      21'b000000010000000000000: n18914 = 1'b0;
      21'b000000001000000000000: n18914 = 1'b0;
      21'b000000000100000000000: n18914 = 1'b0;
      21'b000000000010000000000: n18914 = 1'b0;
      21'b000000000001000000000: n18914 = 1'b0;
      21'b000000000000100000000: n18914 = 1'b0;
      21'b000000000000010000000: n18914 = 1'b0;
      21'b000000000000001000000: n18914 = 1'b0;
      21'b000000000000000100000: n18914 = 1'b0;
      21'b000000000000000010000: n18914 = 1'b0;
      21'b000000000000000001000: n18914 = 1'b0;
      21'b000000000000000000100: n18914 = 1'b0;
      21'b000000000000000000010: n18914 = 1'b0;
      21'b000000000000000000001: n18914 = n18390;
      default: n18914 = 1'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18917 = n19084;
      21'b010000000000000000000: n18917 = n19084;
      21'b001000000000000000000: n18917 = n19084;
      21'b000100000000000000000: n18917 = n19084;
      21'b000010000000000000000: n18917 = n19084;
      21'b000001000000000000000: n18917 = n18751;
      21'b000000100000000000000: n18917 = n19084;
      21'b000000010000000000000: n18917 = n19084;
      21'b000000001000000000000: n18917 = n18693;
      21'b000000000100000000000: n18917 = n19084;
      21'b000000000010000000000: n18917 = n19084;
      21'b000000000001000000000: n18917 = n19084;
      21'b000000000000100000000: n18917 = n19084;
      21'b000000000000010000000: n18917 = n19084;
      21'b000000000000001000000: n18917 = n19084;
      21'b000000000000000100000: n18917 = n19084;
      21'b000000000000000010000: n18917 = n19084;
      21'b000000000000000001000: n18917 = n19084;
      21'b000000000000000000100: n18917 = n19084;
      21'b000000000000000000010: n18917 = n19084;
      21'b000000000000000000001: n18917 = n19084;
      default: n18917 = 1'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18919 = n19086;
      21'b010000000000000000000: n18919 = n19086;
      21'b001000000000000000000: n18919 = n19086;
      21'b000100000000000000000: n18919 = n19086;
      21'b000010000000000000000: n18919 = n19086;
      21'b000001000000000000000: n18919 = n19086;
      21'b000000100000000000000: n18919 = n19086;
      21'b000000010000000000000: n18919 = n19086;
      21'b000000001000000000000: n18919 = n19086;
      21'b000000000100000000000: n18919 = n19086;
      21'b000000000010000000000: n18919 = n18629;
      21'b000000000001000000000: n18919 = n19086;
      21'b000000000000100000000: n18919 = n19086;
      21'b000000000000010000000: n18919 = n19086;
      21'b000000000000001000000: n18919 = n19086;
      21'b000000000000000100000: n18919 = n19086;
      21'b000000000000000010000: n18919 = n19086;
      21'b000000000000000001000: n18919 = n19086;
      21'b000000000000000000100: n18919 = n18421;
      21'b000000000000000000010: n18919 = n19086;
      21'b000000000000000000001: n18919 = n19086;
      default: n18919 = 1'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18921 = n19088;
      21'b010000000000000000000: n18921 = n19088;
      21'b001000000000000000000: n18921 = n19088;
      21'b000100000000000000000: n18921 = n19088;
      21'b000010000000000000000: n18921 = n19088;
      21'b000001000000000000000: n18921 = n18753;
      21'b000000100000000000000: n18921 = n19088;
      21'b000000010000000000000: n18921 = n19088;
      21'b000000001000000000000: n18921 = n18694;
      21'b000000000100000000000: n18921 = n19088;
      21'b000000000010000000000: n18921 = n18631;
      21'b000000000001000000000: n18921 = n19088;
      21'b000000000000100000000: n18921 = n19088;
      21'b000000000000010000000: n18921 = n19088;
      21'b000000000000001000000: n18921 = n19088;
      21'b000000000000000100000: n18921 = n19088;
      21'b000000000000000010000: n18921 = n19088;
      21'b000000000000000001000: n18921 = n19088;
      21'b000000000000000000100: n18921 = n19088;
      21'b000000000000000000010: n18921 = n18400;
      21'b000000000000000000001: n18921 = n18391;
      default: n18921 = 1'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18923 = n19090;
      21'b010000000000000000000: n18923 = n19090;
      21'b001000000000000000000: n18923 = ramaddrnext;
      21'b000100000000000000000: n18923 = n19090;
      21'b000010000000000000000: n18923 = n19090;
      21'b000001000000000000000: n18923 = n18755;
      21'b000000100000000000000: n18923 = n19090;
      21'b000000010000000000000: n18923 = n19090;
      21'b000000001000000000000: n18923 = n19090;
      21'b000000000100000000000: n18923 = n19090;
      21'b000000000010000000000: n18923 = n19090;
      21'b000000000001000000000: n18923 = n19090;
      21'b000000000000100000000: n18923 = n18554;
      21'b000000000000010000000: n18923 = n19090;
      21'b000000000000001000000: n18923 = n19090;
      21'b000000000000000100000: n18923 = n18475;
      21'b000000000000000010000: n18923 = n19090;
      21'b000000000000000001000: n18923 = n19090;
      21'b000000000000000000100: n18923 = n19090;
      21'b000000000000000000010: n18923 = n19090;
      21'b000000000000000000001: n18923 = n19090;
      default: n18923 = 19'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18926 = 3'b000;
      21'b010000000000000000000: n18926 = 3'b000;
      21'b001000000000000000000: n18926 = 3'b000;
      21'b000100000000000000000: n18926 = 3'b000;
      21'b000010000000000000000: n18926 = 3'b000;
      21'b000001000000000000000: n18926 = 3'b000;
      21'b000000100000000000000: n18926 = 3'b000;
      21'b000000010000000000000: n18926 = 3'b000;
      21'b000000001000000000000: n18926 = 3'b000;
      21'b000000000100000000000: n18926 = 3'b000;
      21'b000000000010000000000: n18926 = 3'b000;
      21'b000000000001000000000: n18926 = 3'b000;
      21'b000000000000100000000: n18926 = n18587;
      21'b000000000000010000000: n18926 = 3'b000;
      21'b000000000000001000000: n18926 = n18499;
      21'b000000000000000100000: n18926 = 3'b000;
      21'b000000000000000010000: n18926 = 3'b000;
      21'b000000000000000001000: n18926 = 3'b000;
      21'b000000000000000000100: n18926 = 3'b000;
      21'b000000000000000000010: n18926 = 3'b000;
      21'b000000000000000000001: n18926 = 3'b000;
      default: n18926 = 3'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18930 = 3'b000;
      21'b010000000000000000000: n18930 = 3'b000;
      21'b001000000000000000000: n18930 = n19264;
      21'b000100000000000000000: n18930 = 3'b000;
      21'b000010000000000000000: n18930 = 3'b000;
      21'b000001000000000000000: n18930 = 3'b000;
      21'b000000100000000000000: n18930 = 3'b000;
      21'b000000010000000000000: n18930 = 3'b000;
      21'b000000001000000000000: n18930 = 3'b000;
      21'b000000000100000000000: n18930 = 3'b000;
      21'b000000000010000000000: n18930 = 3'b000;
      21'b000000000001000000000: n18930 = 3'b000;
      21'b000000000000100000000: n18930 = 3'b000;
      21'b000000000000010000000: n18930 = 3'b000;
      21'b000000000000001000000: n18930 = 3'b000;
      21'b000000000000000100000: n18930 = 3'b000;
      21'b000000000000000010000: n18930 = 3'b000;
      21'b000000000000000001000: n18930 = 3'b000;
      21'b000000000000000000100: n18930 = 3'b000;
      21'b000000000000000000010: n18930 = 3'b000;
      21'b000000000000000000001: n18930 = 3'b000;
      default: n18930 = 3'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18933 = n19096;
      21'b010000000000000000000: n18933 = n19096;
      21'b001000000000000000000: n18933 = n18809;
      21'b000100000000000000000: n18933 = n19096;
      21'b000010000000000000000: n18933 = n19096;
      21'b000001000000000000000: n18933 = n19096;
      21'b000000100000000000000: n18933 = n19096;
      21'b000000010000000000000: n18933 = n19096;
      21'b000000001000000000000: n18933 = n19096;
      21'b000000000100000000000: n18933 = n19096;
      21'b000000000010000000000: n18933 = n19096;
      21'b000000000001000000000: n18933 = n19096;
      21'b000000000000100000000: n18933 = n19096;
      21'b000000000000010000000: n18933 = n19096;
      21'b000000000000001000000: n18933 = n19096;
      21'b000000000000000100000: n18933 = n19096;
      21'b000000000000000010000: n18933 = n19096;
      21'b000000000000000001000: n18933 = n19096;
      21'b000000000000000000100: n18933 = n19096;
      21'b000000000000000000010: n18933 = n19096;
      21'b000000000000000000001: n18933 = n19096;
      default: n18933 = 16'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18935 = n19098;
      21'b010000000000000000000: n18935 = n19098;
      21'b001000000000000000000: n18935 = n19098;
      21'b000100000000000000000: n18935 = n19098;
      21'b000010000000000000000: n18935 = n19098;
      21'b000001000000000000000: n18935 = n19098;
      21'b000000100000000000000: n18935 = n19098;
      21'b000000010000000000000: n18935 = n19098;
      21'b000000001000000000000: n18935 = n19098;
      21'b000000000100000000000: n18935 = n19098;
      21'b000000000010000000000: n18935 = n19098;
      21'b000000000001000000000: n18935 = n19098;
      21'b000000000000100000000: n18935 = n18546;
      21'b000000000000010000000: n18935 = n19098;
      21'b000000000000001000000: n18935 = n19098;
      21'b000000000000000100000: n18935 = n18476;
      21'b000000000000000010000: n18935 = n19098;
      21'b000000000000000001000: n18935 = bus_dout;
      21'b000000000000000000100: n18935 = n19098;
      21'b000000000000000000010: n18935 = n19098;
      21'b000000000000000000001: n18935 = n19098;
      default: n18935 = 64'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18937 = n18878;
      21'b010000000000000000000: n18937 = n19100;
      21'b001000000000000000000: n18937 = n19100;
      21'b000100000000000000000: n18937 = n19100;
      21'b000010000000000000000: n18937 = n19100;
      21'b000001000000000000000: n18937 = n19100;
      21'b000000100000000000000: n18937 = n18715;
      21'b000000010000000000000: n18937 = n19100;
      21'b000000001000000000000: n18937 = n18696;
      21'b000000000100000000000: n18937 = n18645;
      21'b000000000010000000000: n18937 = n19100;
      21'b000000000001000000000: n18937 = n18619;
      21'b000000000000100000000: n18937 = n19100;
      21'b000000000000010000000: n18937 = n19100;
      21'b000000000000001000000: n18937 = n19100;
      21'b000000000000000100000: n18937 = n18477;
      21'b000000000000000010000: n18937 = n18453;
      21'b000000000000000001000: n18937 = n19100;
      21'b000000000000000000100: n18937 = n18422;
      21'b000000000000000000010: n18937 = n19100;
      21'b000000000000000000001: n18937 = n19100;
      default: n18937 = 26'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18939 = n19102;
      21'b010000000000000000000: n18939 = n19102;
      21'b001000000000000000000: n18939 = n19102;
      21'b000100000000000000000: n18939 = n19102;
      21'b000010000000000000000: n18939 = n19102;
      21'b000001000000000000000: n18939 = n19102;
      21'b000000100000000000000: n18939 = n19102;
      21'b000000010000000000000: n18939 = n19102;
      21'b000000001000000000000: n18939 = n19102;
      21'b000000000100000000000: n18939 = n18647;
      21'b000000000010000000000: n18939 = n19102;
      21'b000000000001000000000: n18939 = n19102;
      21'b000000000000100000000: n18939 = n19102;
      21'b000000000000010000000: n18939 = n19102;
      21'b000000000000001000000: n18939 = n19102;
      21'b000000000000000100000: n18939 = n19102;
      21'b000000000000000010000: n18939 = n19102;
      21'b000000000000000001000: n18939 = n19102;
      21'b000000000000000000100: n18939 = n18424;
      21'b000000000000000000010: n18939 = n19102;
      21'b000000000000000000001: n18939 = n19102;
      default: n18939 = 1'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18943 = n18880;
      21'b010000000000000000000: n18943 = 1'b0;
      21'b001000000000000000000: n18943 = 1'b0;
      21'b000100000000000000000: n18943 = 1'b0;
      21'b000010000000000000000: n18943 = 1'b0;
      21'b000001000000000000000: n18943 = n18758;
      21'b000000100000000000000: n18943 = n18728;
      21'b000000010000000000000: n18943 = 1'b0;
      21'b000000001000000000000: n18943 = n18698;
      21'b000000000100000000000: n18943 = n18650;
      21'b000000000010000000000: n18943 = 1'b0;
      21'b000000000001000000000: n18943 = 1'b0;
      21'b000000000000100000000: n18943 = n18590;
      21'b000000000000010000000: n18943 = 1'b0;
      21'b000000000000001000000: n18943 = 1'b0;
      21'b000000000000000100000: n18943 = n18480;
      21'b000000000000000010000: n18943 = 1'b0;
      21'b000000000000000001000: n18943 = 1'b1;
      21'b000000000000000000100: n18943 = 1'b0;
      21'b000000000000000000010: n18943 = 1'b0;
      21'b000000000000000000001: n18943 = 1'b0;
      default: n18943 = 1'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18947 = 8'b11111111;
      21'b010000000000000000000: n18947 = 8'b11111111;
      21'b001000000000000000000: n18947 = 8'b11111111;
      21'b000100000000000000000: n18947 = 8'b11111111;
      21'b000010000000000000000: n18947 = 8'b11111111;
      21'b000001000000000000000: n18947 = 8'b11111111;
      21'b000000100000000000000: n18947 = 8'b11111111;
      21'b000000010000000000000: n18947 = 8'b11111111;
      21'b000000001000000000000: n18947 = 8'b11111111;
      21'b000000000100000000000: n18947 = 8'b11111111;
      21'b000000000010000000000: n18947 = 8'b11111111;
      21'b000000000001000000000: n18947 = 8'b11111111;
      21'b000000000000100000000: n18947 = 8'b11111111;
      21'b000000000000010000000: n18947 = 8'b11111111;
      21'b000000000000001000000: n18947 = 8'b11111111;
      21'b000000000000000100000: n18947 = n18482;
      21'b000000000000000010000: n18947 = 8'b11111111;
      21'b000000000000000001000: n18947 = 8'b11111111;
      21'b000000000000000000100: n18947 = 8'b11111111;
      21'b000000000000000000010: n18947 = 8'b11111111;
      21'b000000000000000000001: n18947 = 8'b11111111;
      default: n18947 = 8'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18951 = n18881;
      21'b010000000000000000000: n18951 = savetype_counter;
      21'b001000000000000000000: n18951 = savetype_counter;
      21'b000100000000000000000: n18951 = savetype_counter;
      21'b000010000000000000000: n18951 = savetype_counter;
      21'b000001000000000000000: n18951 = savetype_counter;
      21'b000000100000000000000: n18951 = savetype_counter;
      21'b000000010000000000000: n18951 = savetype_counter;
      21'b000000001000000000000: n18951 = savetype_counter;
      21'b000000000100000000000: n18951 = savetype_counter;
      21'b000000000010000000000: n18951 = savetype_counter;
      21'b000000000001000000000: n18951 = n18620;
      21'b000000000000100000000: n18951 = savetype_counter;
      21'b000000000000010000000: n18951 = savetype_counter;
      21'b000000000000001000000: n18951 = savetype_counter;
      21'b000000000000000100000: n18951 = savetype_counter;
      21'b000000000000000010000: n18951 = savetype_counter;
      21'b000000000000000001000: n18951 = savetype_counter;
      21'b000000000000000000100: n18951 = savetype_counter;
      21'b000000000000000000010: n18951 = savetype_counter;
      21'b000000000000000000001: n18951 = 2'b00;
      default: n18951 = 2'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18955 = n18883;
      21'b010000000000000000000: n18955 = 5'b10100;
      21'b001000000000000000000: n18955 = n18820;
      21'b000100000000000000000: n18955 = n18777;
      21'b000010000000000000000: n18955 = n18772;
      21'b000001000000000000000: n18955 = n18761;
      21'b000000100000000000000: n18955 = n18731;
      21'b000000010000000000000: n18955 = n18711;
      21'b000000001000000000000: n18955 = n18699;
      21'b000000000100000000000: n18955 = n18652;
      21'b000000000010000000000: n18955 = n18633;
      21'b000000000001000000000: n18955 = n18621;
      21'b000000000000100000000: n18955 = n18593;
      21'b000000000000010000000: n18955 = n18518;
      21'b000000000000001000000: n18955 = n18501;
      21'b000000000000000100000: n18955 = n18485;
      21'b000000000000000010000: n18955 = n18454;
      21'b000000000000000001000: n18955 = 5'b00100;
      21'b000000000000000000100: n18955 = n18426;
      21'b000000000000000000010: n18955 = n18402;
      21'b000000000000000000001: n18955 = n18392;
      default: n18955 = 5'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18957 = n18885;
      21'b010000000000000000000: n18957 = count;
      21'b001000000000000000000: n18957 = count;
      21'b000100000000000000000: n18957 = count;
      21'b000010000000000000000: n18957 = count;
      21'b000001000000000000000: n18957 = n18763;
      21'b000000100000000000000: n18957 = n18733;
      21'b000000010000000000000: n18957 = count;
      21'b000000001000000000000: n18957 = n18701;
      21'b000000000100000000000: n18957 = count;
      21'b000000000010000000000: n18957 = count;
      21'b000000000001000000000: n18957 = n18623;
      21'b000000000000100000000: n18957 = count;
      21'b000000000000010000000: n18957 = count;
      21'b000000000000001000000: n18957 = count;
      21'b000000000000000100000: n18957 = n18487;
      21'b000000000000000010000: n18957 = n18455;
      21'b000000000000000001000: n18957 = count;
      21'b000000000000000000100: n18957 = n18428;
      21'b000000000000000000010: n18957 = count;
      21'b000000000000000000001: n18957 = count;
      default: n18957 = 20'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18959 = maxcount;
      21'b010000000000000000000: n18959 = maxcount;
      21'b001000000000000000000: n18959 = maxcount;
      21'b000100000000000000000: n18959 = maxcount;
      21'b000010000000000000000: n18959 = maxcount;
      21'b000001000000000000000: n18959 = n18764;
      21'b000000100000000000000: n18959 = maxcount;
      21'b000000010000000000000: n18959 = maxcount;
      21'b000000001000000000000: n18959 = maxcount;
      21'b000000000100000000000: n18959 = maxcount;
      21'b000000000010000000000: n18959 = maxcount;
      21'b000000000001000000000: n18959 = maxcount;
      21'b000000000000100000000: n18959 = maxcount;
      21'b000000000000010000000: n18959 = maxcount;
      21'b000000000000001000000: n18959 = maxcount;
      21'b000000000000000100000: n18959 = n18488;
      21'b000000000000000010000: n18959 = maxcount;
      21'b000000000000000001000: n18959 = maxcount;
      21'b000000000000000000100: n18959 = maxcount;
      21'b000000000000000000010: n18959 = maxcount;
      21'b000000000000000000001: n18959 = maxcount;
      default: n18959 = 20'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18961 = settle;
      21'b010000000000000000000: n18961 = settle;
      21'b001000000000000000000: n18961 = settle;
      21'b000100000000000000000: n18961 = settle;
      21'b000010000000000000000: n18961 = settle;
      21'b000001000000000000000: n18961 = settle;
      21'b000000100000000000000: n18961 = settle;
      21'b000000010000000000000: n18961 = settle;
      21'b000000001000000000000: n18961 = settle;
      21'b000000000100000000000: n18961 = n18653;
      21'b000000000010000000000: n18961 = settle;
      21'b000000000001000000000: n18961 = settle;
      21'b000000000000100000000: n18961 = settle;
      21'b000000000000010000000: n18961 = settle;
      21'b000000000000001000000: n18961 = settle;
      21'b000000000000000100000: n18961 = settle;
      21'b000000000000000010000: n18961 = settle;
      21'b000000000000000001000: n18961 = settle;
      21'b000000000000000000100: n18961 = n18429;
      21'b000000000000000000010: n18961 = n18404;
      21'b000000000000000000001: n18961 = n18393;
      default: n18961 = 7'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18963 = n18886;
      21'b010000000000000000000: n18963 = bytecounter;
      21'b001000000000000000000: n18963 = bytecounter;
      21'b000100000000000000000: n18963 = bytecounter;
      21'b000010000000000000000: n18963 = bytecounter;
      21'b000001000000000000000: n18963 = n18766;
      21'b000000100000000000000: n18963 = bytecounter;
      21'b000000010000000000000: n18963 = bytecounter;
      21'b000000001000000000000: n18963 = bytecounter;
      21'b000000000100000000000: n18963 = bytecounter;
      21'b000000000010000000000: n18963 = bytecounter;
      21'b000000000001000000000: n18963 = n18625;
      21'b000000000000100000000: n18963 = n18594;
      21'b000000000000010000000: n18963 = bytecounter;
      21'b000000000000001000000: n18963 = bytecounter;
      21'b000000000000000100000: n18963 = n18490;
      21'b000000000000000010000: n18963 = bytecounter;
      21'b000000000000000001000: n18963 = bytecounter;
      21'b000000000000000000100: n18963 = bytecounter;
      21'b000000000000000000010: n18963 = bytecounter;
      21'b000000000000000000001: n18963 = bytecounter;
      default: n18963 = 3'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18965 = ramaddrnext;
      21'b010000000000000000000: n18965 = ramaddrnext;
      21'b001000000000000000000: n18965 = n18810;
      21'b000100000000000000000: n18965 = ramaddrnext;
      21'b000010000000000000000: n18965 = ramaddrnext;
      21'b000001000000000000000: n18965 = n18768;
      21'b000000100000000000000: n18965 = ramaddrnext;
      21'b000000010000000000000: n18965 = ramaddrnext;
      21'b000000001000000000000: n18965 = ramaddrnext;
      21'b000000000100000000000: n18965 = ramaddrnext;
      21'b000000000010000000000: n18965 = ramaddrnext;
      21'b000000000001000000000: n18965 = ramaddrnext;
      21'b000000000000100000000: n18965 = ramaddrnext;
      21'b000000000000010000000: n18965 = ramaddrnext;
      21'b000000000000001000000: n18965 = ramaddrnext;
      21'b000000000000000100000: n18965 = ramaddrnext;
      21'b000000000000000010000: n18965 = ramaddrnext;
      21'b000000000000000001000: n18965 = ramaddrnext;
      21'b000000000000000000100: n18965 = ramaddrnext;
      21'b000000000000000000010: n18965 = ramaddrnext;
      21'b000000000000000000001: n18965 = ramaddrnext;
      default: n18965 = 19'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18967 = slowcounter;
      21'b010000000000000000000: n18967 = slowcounter;
      21'b001000000000000000000: n18967 = slowcounter;
      21'b000100000000000000000: n18967 = slowcounter;
      21'b000010000000000000000: n18967 = slowcounter;
      21'b000001000000000000000: n18967 = slowcounter;
      21'b000000100000000000000: n18967 = slowcounter;
      21'b000000010000000000000: n18967 = slowcounter;
      21'b000000001000000000000: n18967 = slowcounter;
      21'b000000000100000000000: n18967 = slowcounter;
      21'b000000000010000000000: n18967 = slowcounter;
      21'b000000000001000000000: n18967 = slowcounter;
      21'b000000000000100000000: n18967 = n18596;
      21'b000000000000010000000: n18967 = n18519;
      21'b000000000000001000000: n18967 = n18503;
      21'b000000000000000100000: n18967 = slowcounter;
      21'b000000000000000010000: n18967 = slowcounter;
      21'b000000000000000001000: n18967 = slowcounter;
      21'b000000000000000000100: n18967 = slowcounter;
      21'b000000000000000000010: n18967 = slowcounter;
      21'b000000000000000000001: n18967 = slowcounter;
      default: n18967 = 2'bX;
    endcase
  always @*
    case (n18889)
      21'b100000000000000000000: n18969 = header_amount;
      21'b010000000000000000000: n18969 = header_amount;
      21'b001000000000000000000: n18969 = header_amount;
      21'b000100000000000000000: n18969 = header_amount;
      21'b000010000000000000000: n18969 = header_amount;
      21'b000001000000000000000: n18969 = header_amount;
      21'b000000100000000000000: n18969 = header_amount;
      21'b000000010000000000000: n18969 = header_amount;
      21'b000000001000000000000: n18969 = n18703;
      21'b000000000100000000000: n18969 = header_amount;
      21'b000000000010000000000: n18969 = header_amount;
      21'b000000000001000000000: n18969 = header_amount;
      21'b000000000000100000000: n18969 = header_amount;
      21'b000000000000010000000: n18969 = header_amount;
      21'b000000000000001000000: n18969 = header_amount;
      21'b000000000000000100000: n18969 = header_amount;
      21'b000000000000000010000: n18969 = header_amount;
      21'b000000000000000001000: n18969 = header_amount;
      21'b000000000000000000100: n18969 = header_amount;
      21'b000000000000000000010: n18969 = header_amount;
      21'b000000000000000000001: n18969 = n18394;
      default: n18969 = 32'bX;
    endcase
  assign n18971 = reset_in ? 5'b00000 : n18955;
  assign n19065 = n18319[95:32];
  assign n19066 = {n19065, n19112};
  assign n19067 = ws_step ? n18892 : n19068;
  always @(posedge clk)
    n19068 <= n19067;
  initial
    n19068 = 1'b0;
  assign n19069 = ws_step ? n18896 : n19070;
  always @(posedge clk)
    n19070 <= n19069;
  initial
    n19070 = 1'b0;
  assign n19071 = ws_step ? n18900 : n19072;
  always @(posedge clk)
    n19072 <= n19071;
  initial
    n19072 = 1'b0;
  assign n19073 = ws_step ? n18903 : n19074;
  always @(posedge clk)
    n19074 <= n19073;
  initial
    n19074 = 1'b0;
  assign n19075 = ws_step ? n18905 : n19076;
  always @(posedge clk)
    n19076 <= n19075;
  initial
    n19076 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  assign n19077 = ws_step ? n18907 : n19078;
  always @(posedge clk)
    n19078 <= n19077;
  initial
    n19078 = 7'b0000000;
  assign n19079 = ws_step ? n18910 : n19080;
  always @(posedge clk)
    n19080 <= n19079;
  initial
    n19080 = 1'b0;
  assign n19081 = ws_step ? n18914 : n19082;
  always @(posedge clk)
    n19082 <= n19081;
  initial
    n19082 = 1'b0;
  assign n19083 = ws_step ? n18917 : n19084;
  always @(posedge clk)
    n19084 <= n19083;
  initial
    n19084 = 1'b0;
  assign n19085 = ws_step ? n18919 : n19086;
  always @(posedge clk)
    n19086 <= n19085;
  initial
    n19086 = 1'b0;
  assign n19087 = ws_step ? n18921 : n19088;
  always @(posedge clk)
    n19088 <= n19087;
  initial
    n19088 = 1'b0;
  assign n19089 = ws_step ? n18923 : n19090;
  always @(posedge clk)
    n19090 <= n19089;
  initial
    n19090 = 19'b0000000000000000000;
  assign n19091 = ws_step ? n18926 : n19092;
  always @(posedge clk)
    n19092 <= n19091;
  initial
    n19092 = 3'b000;
  assign n19093 = ws_step ? n18930 : n19094;
  always @(posedge clk)
    n19094 <= n19093;
  initial
    n19094 = 3'b000;
  assign n19095 = ws_step ? n18933 : n19096;
  always @(posedge clk)
    n19096 <= n19095;
  initial
    n19096 = 16'b0000000000000000;
  assign n19097 = ws_step ? n18935 : n19098;
  always @(posedge clk)
    n19098 <= n19097;
  initial
    n19098 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  assign n19099 = ws_step ? n18937 : n19100;
  always @(posedge clk)
    n19100 <= n19099;
  initial
    n19100 = 26'b00000000000000000000000000;
  assign n19101 = ws_step ? n18939 : n19102;
  always @(posedge clk)
    n19102 <= n19101;
  initial
    n19102 = 1'b0;
  assign n19103 = ws_step ? n18943 : n19104;
  always @(posedge clk)
    n19104 <= n19103;
  initial
    n19104 = 1'b0;
  assign n19105 = ws_step ? n18947 : n19106;
  always @(posedge clk)
    n19106 <= n19105;
  initial
    n19106 = 8'b00000000;
  assign n19107 = ws_step ? n18951 : savetype_counter;
  always @(posedge clk)
    n19108 <= n19107;
  assign n19109 = n18319[31:0];
  assign n19110 = savetypes[31:0];
  assign n19111 = ws_step ? n18362 : n19110;
  always @(posedge clk)
    n19112 <= n19111;
  initial
    n19112 = n18319[31:0];
  assign n19113 = ws_step ? n18971 : state;
  always @(posedge clk)
    n19114 <= n19113;
  initial
    n19114 = 5'b00000;
  assign n19115 = ws_step ? n18957 : count;
  always @(posedge clk)
    n19116 <= n19115;
  initial
    n19116 = 20'b00000000000000000000;
  assign n19117 = ws_step ? n18959 : maxcount;
  always @(posedge clk)
    n19118 <= n19117;
  assign n19119 = ws_step ? n18961 : settle;
  always @(posedge clk)
    n19120 <= n19119;
  initial
    n19120 = 7'b0000000;
  assign n19121 = ws_step ? n18963 : bytecounter;
  always @(posedge clk)
    n19122 <= n19121;
  initial
    n19122 = 3'b000;
  assign n19123 = ws_step ? n18965 : ramaddrnext;
  always @(posedge clk)
    n19124 <= n19123;
  initial
    n19124 = 19'b0000000000000000000;
  assign n19125 = ws_step ? n18967 : slowcounter;
  always @(posedge clk)
    n19126 <= n19125;
  initial
    n19126 = 2'b00;
  assign n19127 = ws_step ? n18969 : header_amount;
  always @(posedge clk)
    n19128 <= n19127;
  initial
    n19128 = 32'b00000000000000000000000000000001;
  assign n19130 = {32'bX, savetypes};
  assign n19131 = n19130[n18462 * 32 +: 32]; //(Bmux)
  assign n19132 = savetype_counter[1];
  assign n19133 = ~n19132;
  assign n19134 = savetype_counter[0];
  assign n19135 = ~n19134;
  assign n19136 = n19133 & n19135;
  assign n19137 = n19133 & n19134;
  assign n19138 = n19132 & n19135;
  assign n19139 = n18495[0];
  assign n19140 = n19136 ? 1'b1 : n19139;
  assign n19141 = n18495[1];
  assign n19142 = n19137 ? 1'b1 : n19141;
  assign n19143 = n18495[2];
  assign n19144 = n19138 ? 1'b1 : n19143;
  assign n19145 = {n19144, n19142, n19140};
  assign n19146 = bytecounter[2];
  assign n19147 = ~n19146;
  assign n19148 = bytecounter[1];
  assign n19149 = ~n19148;
  assign n19150 = n19147 & n19149;
  assign n19151 = n19147 & n19148;
  assign n19152 = n19146 & n19149;
  assign n19153 = n19146 & n19148;
  assign n19154 = bytecounter[0];
  assign n19155 = ~n19154;
  assign n19156 = n19150 & n19155;
  assign n19157 = n19150 & n19154;
  assign n19158 = n19151 & n19155;
  assign n19159 = n19151 & n19154;
  assign n19160 = n19152 & n19155;
  assign n19161 = n19152 & n19154;
  assign n19162 = n19153 & n19155;
  assign n19163 = n19153 & n19154;
  assign n19164 = n19098[7:0];
  assign n19165 = n19156 ? n18534 : n19164;
  assign n19166 = n19098[15:8];
  assign n19167 = n19157 ? n18534 : n19166;
  assign n19168 = n19098[23:16];
  assign n19169 = n19158 ? n18534 : n19168;
  assign n19170 = n19098[31:24];
  assign n19171 = n19159 ? n18534 : n19170;
  assign n19172 = n19098[39:32];
  assign n19173 = n19160 ? n18534 : n19172;
  assign n19174 = n19098[47:40];
  assign n19175 = n19161 ? n18534 : n19174;
  assign n19176 = n19098[55:48];
  assign n19177 = n19162 ? n18534 : n19176;
  assign n19178 = n19098[63:56];
  assign n19179 = n19163 ? n18534 : n19178;
  assign n19180 = {n19179, n19177, n19175, n19173, n19171, n19169, n19167, n19165};
  assign n19181 = bytecounter[2];
  assign n19182 = ~n19181;
  assign n19183 = bytecounter[1];
  assign n19184 = ~n19183;
  assign n19185 = n19182 & n19184;
  assign n19186 = n19182 & n19183;
  assign n19187 = n19181 & n19184;
  assign n19188 = n19181 & n19183;
  assign n19189 = bytecounter[0];
  assign n19190 = ~n19189;
  assign n19191 = n19185 & n19190;
  assign n19192 = n19185 & n19189;
  assign n19193 = n19186 & n19190;
  assign n19194 = n19186 & n19189;
  assign n19195 = n19187 & n19190;
  assign n19196 = n19187 & n19189;
  assign n19197 = n19188 & n19190;
  assign n19198 = n19098[15:0];
  assign n19199 = n19191 ? save_ramreaddata : n19198;
  assign n19200 = n19199[7:0];
  assign n19201 = n19199[15:8];
  assign n19202 = n19098[23:16];
  assign n19203 = {n19202, n19201};
  assign n19204 = n19192 ? save_ramreaddata : n19203;
  assign n19205 = n19204[7:0];
  assign n19206 = n19204[15:8];
  assign n19207 = n19098[31:24];
  assign n19208 = {n19207, n19206};
  assign n19209 = n19193 ? save_ramreaddata : n19208;
  assign n19210 = n19209[7:0];
  assign n19211 = n19209[15:8];
  assign n19212 = n19098[39:32];
  assign n19213 = {n19212, n19211};
  assign n19214 = n19194 ? save_ramreaddata : n19213;
  assign n19215 = n19214[7:0];
  assign n19216 = n19214[15:8];
  assign n19217 = n19098[47:40];
  assign n19218 = {n19217, n19216};
  assign n19219 = n19195 ? save_ramreaddata : n19218;
  assign n19220 = n19219[7:0];
  assign n19221 = n19219[15:8];
  assign n19222 = n19098[55:48];
  assign n19223 = {n19222, n19221};
  assign n19224 = n19196 ? save_ramreaddata : n19223;
  assign n19225 = n19224[7:0];
  assign n19226 = n19224[15:8];
  assign n19227 = n19098[63:56];
  assign n19228 = {n19227, n19226};
  assign n19229 = n19197 ? save_ramreaddata : n19228;
  assign n19230 = {n19229, n19225, n19220, n19215, n19210, n19205, n19200};
  assign n19231 = savetype_counter[1];
  assign n19232 = ~n19231;
  assign n19233 = savetype_counter[0];
  assign n19234 = ~n19233;
  assign n19235 = n19232 & n19234;
  assign n19236 = n19232 & n19233;
  assign n19237 = n19231 & n19234;
  assign n19238 = n18571[0];
  assign n19239 = n19235 ? 1'b1 : n19238;
  assign n19240 = n18571[1];
  assign n19241 = n19236 ? 1'b1 : n19240;
  assign n19242 = n18571[2];
  assign n19243 = n19237 ? 1'b1 : n19242;
  assign n19244 = {n19243, n19241, n19239};
  assign n19246 = {32'bX, savetypes};
  assign n19247 = n19246[n18740 * 32 +: 32]; //(Bmux)
  assign n19248 = bus_out_dout[bytecounter * 8 +: 8]; //(Bmux)
  assign n19250 = {bytecounter, 3'b000};
  assign n19251 = savetype_counter[1];
  assign n19252 = ~n19251;
  assign n19253 = savetype_counter[0];
  assign n19254 = ~n19253;
  assign n19255 = n19252 & n19254;
  assign n19256 = n19252 & n19253;
  assign n19257 = n19251 & n19254;
  assign n19258 = n18812[0];
  assign n19259 = n19255 ? 1'b1 : n19258;
  assign n19260 = n18812[1];
  assign n19261 = n19256 ? 1'b1 : n19260;
  assign n19262 = n18812[2];
  assign n19263 = n19257 ? 1'b1 : n19262;
  assign n19264 = {n19263, n19261, n19259};
endmodule
