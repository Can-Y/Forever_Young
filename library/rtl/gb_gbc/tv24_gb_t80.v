// ****
// T80(b) core. In an effort to merge and maintain bug fixes ....
//
//
// Ver 303 add undocumented DDCB and FDCB opcodes by TobiFlex 20.04.2010
// Ver 302 fixed IO cycle timing, tested thanks to Alessandro.
// Ver 301 parity flag is just parity for 8080, also overflow for Z80, by Sean Riddle
// Ver 300 started tidyup. Rmoved some auto_wait bits from 0247 which caused problems
//
// MikeJ March 2005
// Latest version from www.fpgaarcade.com (original www.opencores.org)
//
// ****
//
// Z80 compatible microprocessor core
//
// Version : 0247
//
// Copyright (c) 2001-2002 Daniel Wallner (jesus@opencores.org)
//
// All rights reserved
//
// Redistribution and use in source and synthezised forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// Redistributions of source code must retain the above copyright notice,
// this list of conditions and the following disclaimer.
//
// Redistributions in synthesized form must reproduce the above copyright
// notice, this list of conditions and the following disclaimer in the
// documentation and/or other materials provided with the distribution.
//
// Neither the name of the author nor the names of other contributors may
// be used to endorse or promote products derived from this software without
// specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
// THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
// PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE AUTHOR OR CONTRIBUTORS BE
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
// INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
// CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
// ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
// POSSIBILITY OF SUCH DAMAGE.
//
// Please report bugs to the author, but before you do so, please
// make sure that this is not a derivative work and that
// you have the latest version of this file.
//
// The latest version of this file can be found at:
//      http://www.opencores.org/cvsweb.shtml/t80/
//
// Limitations :
//
// File history :
//
//      0208 : First complete release
//
//      0210 : Fixed wait and halt
//
//      0211 : Fixed Refresh addition and IM 1
//
//      0214 : Fixed mostly flags, only the block instructions now fail the zex regression test
//
//      0232 : Removed refresh address output for Mode > 1 and added DJNZ M1_n fix by Mike Johnson
//
//      0235 : Added clock enable and IM 2 fix by Mike Johnson
//
//      0237 : Changed 8080 I/O address output, added IntE output
//
//      0238 : Fixed (IX/IY+d) timing and 16 bit ADC and SBC zero flag
//
//      0240 : Added interrupt ack fix by Mike Johnson, changed (IX/IY+d) timing and changed flags in GB mode
//
//      0242 : Added I/O wait, fixed refresh address, moved some registers to RAM
//
//      0247 : Fixed bus req/ack cycle
//
// TV24 Game Boy. Derived from T80 via GHDL 6; see STATUS.md for provenance.
module tv24_gb_t80
  (input  reset_n,
   input  clk_n,
   input  cen,
   input  wait_n,
   input  int_n,
   input  nmi_n,
   input  busrq_n,
   output m1_n,
   output iorq,
   output noread,
   output write,
   output rfsh_n,
   output halt_n,
   output busak_n,
   output [15:0] a,
   input  [7:0] dinst,
   input  [7:0] di,
   output [7:0] \do ,
   output [2:0] mc,
   output [2:0] ts,
   output intcycle_n,
   output inte,
   output stop,
   input  isgbc,
   input  [63:0] savestatebus_din,
   input  [9:0] savestatebus_adr,
   input  savestatebus_wren,
   input  savestatebus_rst,
   output [63:0] savestatebus_dout);
  wire [7:0] acc;
  wire [7:0] f;
  wire [7:0] ap;
  wire [7:0] fp;
  wire [7:0] i;
  wire [7:0] r;
  wire [15:0] sp;
  wire [15:0] pc;
  wire [7:0] regdih;
  wire [7:0] regdil;
  wire [15:0] regbusa;
  wire [15:0] regbusb;
  wire [15:0] regbusc;
  wire [2:0] regaddra_r;
  wire [2:0] regaddra;
  wire [2:0] regaddrb_r;
  wire [2:0] regaddrb;
  wire [2:0] regaddrc;
  wire regweh;
  wire regwel;
  wire alternate;
  wire [15:0] tmpaddr;
  wire [15:0] tmpaddr2;
  wire [7:0] ir;
  wire [1:0] iset;
  wire [15:0] regbusa_r;
  wire [15:0] id16;
  wire [7:0] save_mux;
  wire [2:0] tstate;
  wire [2:0] mcycle;
  wire inte_ff1;
  wire inte_ff2;
  wire halt_ff;
  wire busreq_s;
  wire busack;
  wire clken;
  wire nmi_s;
  wire oldnmi_n;
  wire int_s;
  wire [1:0] istatus;
  wire [7:0] di_reg;
  wire t_res;
  wire [1:0] xy_state;
  wire [2:0] pre_xy_f_m;
  wire nextis_xy_fetch;
  wire xy_ind;
  wire no_btr;
  wire btr_r;
  wire auto_wait;
  wire auto_wait_t1;
  wire auto_wait_t2;
  wire incdecz;
  wire [7:0] busb;
  wire [7:0] busa;
  wire [7:0] alu_q;
  wire [7:0] f_out;
  wire [4:0] read_to_reg_r;
  wire arith16_r;
  wire z16_r;
  wire [3:0] alu_op_r;
  wire save_alu_r;
  wire preservec_r;
  wire [2:0] mcycles;
  wire [2:0] mcycles_d;
  wire [2:0] tstates;
  wire intcycle;
  wire nmicycle;
  wire inc_pc;
  wire inc_wz;
  wire [3:0] incdec_16;
  wire [1:0] prefix;
  wire read_to_acc;
  wire read_to_reg;
  wire [3:0] set_busb_to;
  wire [3:0] set_busa_to;
  wire [3:0] alu_op;
  wire save_alu;
  wire rot_akku;
  wire preservec;
  wire arith16;
  wire [2:0] set_addr_to;
  wire jump;
  wire jumpe;
  wire jumpxy;
  wire call;
  wire rstp;
  wire ldz;
  wire ldw;
  wire ldsphl;
  wire ldhlsp;
  wire addspdd;
  wire iorq_i;
  wire [2:0] special_ld;
  wire exchangedh;
  wire exchangerp;
  wire exchangeaf;
  wire exchangers;
  wire i_djnz;
  wire i_cpl;
  wire i_ccf;
  wire i_scf;
  wire i_retn;
  wire i_bt;
  wire i_bc;
  wire i_btr;
  wire i_rld;
  wire i_rrd;
  wire i_inrc;
  wire setdi;
  wire setei;
  wire halt;
  wire xybit_undoc;
  wire [319:0] reg_wired_or;
  wire [61:0] ss_1;
  wire [61:0] ss_1_back;
  wire [50:0] ss_2;
  wire [50:0] ss_2_back;
  wire [57:0] ss_3;
  wire [57:0] ss_3_back;
  wire [52:0] ss_4;
  wire [52:0] ss_4_back;
  wire [63:0] ireg_savestate_t80_1__bus_dout;
  wire [63:0] ireg_savestate_t80_2__bus_dout;
  wire [63:0] ireg_savestate_t80_3__bus_dout;
  wire [63:0] ireg_savestate_t80_4__bus_dout;
  wire [63:0] n205;
  wire [63:0] n206;
  wire [63:0] n207;
  wire [63:0] n208;
  wire [63:0] n209;
  wire [63:0] n210;
  wire [63:0] n211;
  wire [63:0] n212;
  wire [63:0] n213;
  wire [2:0] mcode_n215;
  wire [2:0] mcode_n216;
  wire [1:0] mcode_n217;
  wire mcode_n218;
  wire mcode_n219;
  wire [3:0] mcode_n220;
  wire mcode_n221;
  wire mcode_n222;
  wire [3:0] mcode_n223;
  wire [3:0] mcode_n224;
  wire [3:0] mcode_n225;
  wire mcode_n226;
  wire mcode_n227;
  wire mcode_n228;
  wire mcode_n229;
  wire [2:0] mcode_n230;
  wire mcode_n231;
  wire mcode_n232;
  wire mcode_n233;
  wire mcode_n234;
  wire mcode_n235;
  wire mcode_n236;
  wire mcode_n237;
  wire mcode_n238;
  wire mcode_n239;
  wire mcode_n240;
  wire mcode_n241;
  wire [2:0] mcode_n242;
  wire mcode_n243;
  wire mcode_n244;
  wire mcode_n245;
  wire mcode_n246;
  wire mcode_n247;
  wire mcode_n248;
  wire mcode_n249;
  wire mcode_n250;
  wire mcode_n251;
  wire mcode_n252;
  wire mcode_n253;
  wire mcode_n254;
  wire mcode_n255;
  wire mcode_n256;
  wire mcode_n257;
  wire mcode_n258;
  wire mcode_n259;
  wire mcode_n261;
  wire mcode_n262;
  wire mcode_n263;
  wire mcode_n264;
  wire [1:0] mcode__imode;
  wire [5:0] n365;
  wire [7:0] alu_n366;
  wire [7:0] alu_n367;
  wire n372;
  wire n373;
  wire n375;
  wire n376;
  wire n380;
  wire n381;
  wire n382;
  wire n384;
  wire n386;
  wire n388;
  wire n389;
  wire n390;
  wire n392;
  wire n394;
  wire n395;
  wire n396;
  wire n397;
  wire n398;
  wire [7:0] n400;
  wire n401;
  wire [7:0] n402;
  wire n408;
  wire [15:0] n409;
  wire [15:0] n410;
  wire [15:0] n411;
  wire [7:0] n412;
  wire [1:0] n413;
  wire [1:0] n414;
  wire [1:0] n415;
  wire [2:0] n416;
  wire [7:0] n417;
  wire [7:0] n418;
  wire [7:0] n419;
  wire [7:0] n420;
  wire [7:0] n421;
  wire [7:0] n422;
  wire [15:0] n423;
  wire [4:0] n424;
  wire [7:0] n425;
  wire n427;
  wire n428;
  wire n429;
  wire [3:0] n430;
  wire n431;
  wire n432;
  wire n433;
  wire n435;
  wire n436;
  wire n438;
  wire n439;
  wire [7:0] n440;
  wire [8:0] n442;
  wire [8:0] n444;
  wire [8:0] n445;
  wire [3:0] n446;
  wire [4:0] n448;
  wire [3:0] n449;
  wire [4:0] n451;
  wire [4:0] n452;
  wire n455;
  wire n456;
  wire [3:0] n457;
  wire [3:0] n458;
  wire [3:0] n459;
  wire n463;
  wire n464;
  wire [7:0] n465;
  wire [8:0] n467;
  wire [8:0] n469;
  wire [8:0] n470;
  wire [3:0] n471;
  wire [4:0] n473;
  wire [3:0] n474;
  wire [4:0] n476;
  wire [4:0] n477;
  wire n480;
  wire n481;
  wire [3:0] n482;
  wire [3:0] n483;
  wire n487;
  wire n488;
  wire n489;
  wire n490;
  wire n491;
  wire n492;
  wire n494;
  wire n495;
  wire n498;
  wire n500;
  wire n502;
  wire n503;
  wire n504;
  wire n506;
  wire n508;
  wire n510;
  wire n512;
  wire n513;
  wire n514;
  wire [2:0] n515;
  wire n517;
  wire n518;
  wire [15:0] n520;
  wire [15:0] n522;
  wire [15:0] n523;
  wire [15:0] n524;
  wire n525;
  wire n527;
  wire n528;
  wire n529;
  wire n530;
  wire n532;
  wire n533;
  wire n534;
  wire n535;
  wire n536;
  wire n537;
  wire n538;
  wire n539;
  wire n540;
  wire n541;
  wire n542;
  wire n543;
  wire n545;
  wire n546;
  wire n548;
  wire n549;
  wire n550;
  wire n551;
  wire [15:0] n553;
  wire [15:0] n554;
  wire n556;
  wire n557;
  wire n559;
  wire n560;
  wire n561;
  wire n562;
  wire n564;
  wire n565;
  wire n567;
  wire n568;
  wire n569;
  wire [7:0] n571;
  wire [7:0] n573;
  wire n575;
  wire n577;
  wire n578;
  wire [1:0] n581;
  wire n583;
  wire [1:0] n585;
  wire n587;
  wire [1:0] n589;
  wire [1:0] n590;
  wire n591;
  wire [1:0] n593;
  wire [1:0] n596;
  wire n598;
  wire n599;
  wire [7:0] n600;
  wire [1:0] n601;
  wire [1:0] n602;
  wire n603;
  wire n605;
  wire n607;
  wire [1:0] n609;
  wire n610;
  wire n612;
  wire n613;
  wire n614;
  wire n615;
  wire n616;
  wire [7:0] n617;
  wire [7:0] n618;
  wire n619;
  wire n620;
  wire n621;
  wire n623;
  wire n625;
  wire n627;
  wire n628;
  wire n630;
  wire n631;
  wire [7:0] n632;
  wire [7:0] n633;
  wire n635;
  wire [15:0] n636;
  wire [15:0] n637;
  wire n639;
  wire n642;
  wire n644;
  wire n646;
  wire [7:0] n648;
  wire [15:0] n649;
  wire [15:0] n650;
  wire n652;
  wire n654;
  wire [15:0] n656;
  wire [7:0] n657;
  wire [15:0] n658;
  wire [15:0] n659;
  wire n661;
  wire [5:0] n662;
  wire [7:0] n663;
  wire [7:0] n664;
  wire [7:0] n665;
  wire [7:0] n666;
  wire [7:0] n667;
  wire [7:0] n668;
  reg [7:0] n669;
  wire [7:0] n670;
  wire [7:0] n671;
  wire [7:0] n672;
  wire [7:0] n673;
  wire [7:0] n674;
  wire [7:0] n675;
  reg [7:0] n676;
  wire [15:0] n677;
  wire [15:0] n678;
  wire [15:0] n679;
  wire [15:0] n680;
  wire [15:0] n681;
  wire [15:0] n683;
  wire [15:0] n685;
  wire [15:0] n686;
  wire [15:0] n687;
  wire [15:0] n688;
  wire [15:0] n689;
  wire [15:0] n690;
  wire [15:0] n691;
  wire [15:0] n692;
  wire [15:0] n693;
  wire [7:0] n694;
  wire [7:0] n697;
  wire [1:0] n698;
  wire [1:0] n699;
  wire [1:0] n700;
  wire n701;
  wire n702;
  wire [2:0] n705;
  wire n706;
  wire [2:0] n707;
  wire [2:0] n708;
  wire [2:0] n712;
  wire [2:0] n713;
  wire [15:0] n714;
  wire n715;
  wire [2:0] n716;
  wire [2:0] n717;
  wire [15:0] n718;
  wire n719;
  wire [3:0] n721;
  wire n723;
  wire n725;
  wire n726;
  wire n728;
  wire n730;
  wire n731;
  wire [7:0] n732;
  wire [15:0] n733;
  wire [15:0] n734;
  wire [15:0] n736;
  wire [15:0] n737;
  wire [15:0] n738;
  wire [15:0] n740;
  wire [15:0] n741;
  wire [2:0] n742;
  localparam [15:0] n743 = 16'b0000000000000000;
  wire [9:0] n744;
  wire [2:0] n745;
  wire [15:0] n746;
  wire [15:0] n747;
  wire [15:0] n748;
  wire n749;
  wire n750;
  wire n752;
  wire n754;
  wire n755;
  wire [15:0] n756;
  wire [15:0] n757;
  wire [15:0] n758;
  wire n760;
  wire n761;
  wire [15:0] n762;
  wire [15:0] n763;
  wire [15:0] n764;
  wire [15:0] n765;
  wire [15:0] n766;
  wire [7:0] n767;
  wire [3:0] n768;
  wire n769;
  wire [7:0] n770;
  wire [7:0] n771;
  wire [7:0] n772;
  wire [7:0] n773;
  wire n774;
  wire n775;
  wire [15:0] n776;
  wire [7:0] n777;
  wire [3:0] n778;
  wire [7:0] n779;
  wire [7:0] n780;
  wire [7:0] n781;
  wire [7:0] n782;
  wire [15:0] n783;
  wire [15:0] n784;
  wire n785;
  wire [15:0] n786;
  wire [7:0] n787;
  wire [1:0] n788;
  wire n789;
  wire n790;
  wire n791;
  wire [3:0] n793;
  wire n796;
  wire n799;
  wire [7:0] n800;
  wire [7:0] n801;
  wire [7:0] n802;
  wire [7:0] n803;
  wire n804;
  wire [1:0] n805;
  wire n807;
  wire n809;
  wire n811;
  wire [2:0] n812;
  reg [7:0] n813;
  wire n814;
  reg n815;
  reg [7:0] n816;
  reg [7:0] n817;
  wire [7:0] n818;
  wire n819;
  wire n820;
  wire [7:0] n821;
  wire [7:0] n822;
  wire n823;
  wire n825;
  wire n827;
  wire n828;
  wire [15:0] n829;
  wire [15:0] n830;
  wire n831;
  wire n832;
  wire n834;
  wire n835;
  wire n836;
  wire n837;
  wire n838;
  wire n839;
  wire n840;
  wire n841;
  wire n842;
  wire [3:0] n843;
  wire [3:0] n844;
  wire [3:0] n845;
  wire [2:0] n846;
  wire n847;
  wire n851;
  wire n854;
  wire n856;
  wire n857;
  wire n858;
  wire n859;
  wire n860;
  wire n861;
  wire n862;
  wire n863;
  wire n864;
  wire n865;
  wire n866;
  wire n867;
  wire n868;
  wire n869;
  wire n870;
  wire n871;
  wire [2:0] n872;
  wire n873;
  wire [2:0] n874;
  wire [2:0] n875;
  wire n876;
  wire n878;
  wire [3:0] n879;
  wire [3:0] n880;
  wire [7:0] n881;
  wire [7:0] n882;
  wire [3:0] n883;
  wire [3:0] n884;
  wire [7:0] n885;
  wire [7:0] n886;
  wire [7:0] n887;
  wire [4:0] n890;
  wire [4:0] n891;
  wire [4:0] n892;
  wire [4:0] n894;
  wire n897;
  wire n898;
  wire n900;
  wire [1:0] n903;
  wire n904;
  wire [1:0] n905;
  wire [1:0] n906;
  wire n907;
  wire n908;
  wire n909;
  wire n911;
  wire n912;
  wire n913;
  wire n915;
  wire n916;
  wire n917;
  wire n919;
  wire n921;
  wire n923;
  wire n925;
  wire [3:0] n926;
  wire n929;
  wire [4:0] n930;
  reg [7:0] n931;
  reg [7:0] n932;
  wire [3:0] n933;
  reg [3:0] n934;
  wire [3:0] n935;
  reg [3:0] n936;
  wire [7:0] n937;
  reg [7:0] n938;
  wire [7:0] n939;
  reg [7:0] n940;
  wire [7:0] n941;
  wire [7:0] n942;
  wire [7:0] n943;
  wire [7:0] n944;
  wire [7:0] n945;
  wire [7:0] n946;
  wire [15:0] n947;
  wire [15:0] n948;
  wire [15:0] n949;
  wire [7:0] n950;
  wire [7:0] n951;
  wire [7:0] n952;
  wire [7:0] n953;
  wire [7:0] n954;
  wire n955;
  wire n956;
  wire [15:0] n957;
  wire [15:0] n958;
  wire n959;
  wire [15:0] n960;
  wire [7:0] n961;
  wire [1:0] n962;
  wire [1:0] n964;
  wire n965;
  wire n966;
  wire n967;
  wire [4:0] n968;
  wire n969;
  wire n970;
  wire [3:0] n971;
  wire n972;
  wire n973;
  wire [2:0] n974;
  wire [15:0] n977;
  wire [7:0] n978;
  wire [7:0] n979;
  wire [7:0] n980;
  wire [7:0] n981;
  wire [7:0] n982;
  wire [7:0] n983;
  wire [7:0] n984;
  wire [15:0] n985;
  wire [15:0] n986;
  wire n988;
  wire [15:0] n989;
  wire [7:0] n990;
  wire [1:0] n991;
  wire [1:0] n992;
  wire [1:0] n993;
  wire n994;
  wire n995;
  wire [4:0] n996;
  wire n997;
  wire n998;
  wire [3:0] n999;
  wire n1000;
  wire n1001;
  wire [2:0] n1002;
  wire n1038;
  wire [15:0] n1039;
  wire [2:0] n1040;
  wire [2:0] n1041;
  wire [2:0] n1042;
  wire n1043;
  wire [1:0] n1044;
  wire [2:0] n1045;
  wire n1046;
  wire n1048;
  wire n1049;
  wire [1:0] n1050;
  wire n1052;
  wire n1053;
  wire n1054;
  wire [2:0] n1056;
  wire [2:0] n1057;
  wire [1:0] n1058;
  wire [2:0] n1059;
  wire n1060;
  wire n1062;
  wire n1063;
  wire [1:0] n1064;
  wire n1066;
  wire n1067;
  wire n1068;
  wire [2:0] n1070;
  wire [2:0] n1071;
  wire [1:0] n1072;
  wire [2:0] n1073;
  wire n1074;
  wire [2:0] n1076;
  wire [2:0] n1077;
  wire n1078;
  wire n1080;
  wire n1081;
  wire n1083;
  wire n1084;
  wire n1085;
  wire [2:0] n1087;
  wire [2:0] n1088;
  wire n1091;
  wire n1093;
  wire n1095;
  wire n1096;
  wire n1097;
  wire [2:0] n1098;
  wire n1100;
  wire n1101;
  wire n1103;
  wire n1106;
  wire n1107;
  wire [2:0] n1108;
  wire [2:0] n1109;
  wire [2:0] n1110;
  wire [15:0] n1111;
  wire n1112;
  wire [2:0] n1113;
  wire [2:0] n1114;
  wire [2:0] n1115;
  wire [15:0] n1116;
  wire n1117;
  wire [1:0] n1124;
  wire [2:0] n1125;
  wire n1127;
  wire n1129;
  wire n1131;
  wire n1132;
  wire n1133;
  wire n1134;
  wire n1135;
  wire n1137;
  wire n1138;
  wire [2:0] n1139;
  wire n1140;
  wire [2:0] n1142;
  wire n1144;
  wire n1146;
  wire n1148;
  wire n1149;
  wire n1150;
  wire n1151;
  wire n1152;
  wire [1:0] n1153;
  wire n1155;
  wire n1156;
  wire [2:0] n1157;
  wire [2:0] n1159;
  wire n1161;
  wire n1162;
  wire [2:0] n1163;
  wire [2:0] n1165;
  wire n1167;
  wire n1168;
  wire [2:0] n1169;
  wire n1172;
  wire n1173;
  wire [2:0] n1174;
  wire [2:0] n1176;
  wire n1178;
  wire n1179;
  wire [2:0] n1180;
  wire [15:0] n1182;
  wire n1183;
  wire [15:0] n1184;
  wire [15:0] n1186;
  wire n1190;
  wire n1191;
  wire n1192;
  wire n1194;
  wire n1195;
  wire n1196;
  wire n1197;
  wire n1198;
  wire n1199;
  wire n1201;
  wire n1203;
  wire n1204;
  wire n1206;
  wire n1207;
  wire n1209;
  wire n1210;
  wire n1212;
  wire n1213;
  wire n1215;
  wire n1216;
  reg n1218;
  reg n1220;
  wire n1222;
  wire n1225;
  wire n1228;
  wire n1230;
  wire n1231;
  wire n1232;
  wire n1234;
  wire n1236;
  wire n1238;
  wire n1239;
  wire n1241;
  wire n1242;
  wire n1244;
  wire n1246;
  wire n1247;
  wire n1249;
  wire n1250;
  wire n1252;
  wire n1253;
  wire n1255;
  wire n1257;
  wire n1258;
  wire n1259;
  wire n1260;
  wire [1:0] n1261;
  wire n1263;
  wire n1265;
  wire n1266;
  wire n1268;
  wire n1269;
  reg n1271;
  reg n1273;
  wire n1274;
  wire n1275;
  wire [15:0] n1277;
  wire [15:0] n1278;
  wire n1282;
  wire n1283;
  wire n1285;
  wire n1286;
  wire [7:0] n1287;
  wire [7:0] n1288;
  wire [7:0] n1289;
  wire [7:0] n1290;
  wire n1292;
  wire n1293;
  wire [7:0] n1294;
  wire [7:0] n1295;
  wire [7:0] n1296;
  wire [7:0] n1297;
  wire n1299;
  wire n1300;
  wire [7:0] n1301;
  wire [7:0] n1302;
  wire [7:0] n1303;
  wire [7:0] n1304;
  wire n1305;
  wire n1307;
  wire n1309;
  wire n1310;
  wire n1312;
  wire n1314;
  wire n1315;
  wire n1316;
  wire n1317;
  wire [7:0] n1318;
  wire [7:0] n1319;
  wire [7:0] n1320;
  wire [7:0] n1321;
  wire [7:0] regs_n1323;
  wire [7:0] regs_n1324;
  wire [7:0] regs_n1325;
  wire [7:0] regs_n1326;
  wire [7:0] regs_n1327;
  wire [7:0] regs_n1328;
  wire [63:0] regs_n1329;
  wire n1347;
  wire [7:0] n1348;
  wire [7:0] n1349;
  wire n1351;
  wire n1352;
  wire [7:0] n1353;
  wire [7:0] n1354;
  wire [7:0] n1355;
  wire n1357;
  wire n1359;
  wire n1360;
  wire n1362;
  wire n1363;
  wire n1365;
  wire n1366;
  wire n1368;
  wire n1369;
  wire n1371;
  wire n1372;
  wire n1374;
  wire [7:0] n1375;
  wire n1377;
  wire [7:0] n1378;
  wire n1380;
  wire n1382;
  wire n1384;
  wire [7:0] n1385;
  wire n1387;
  wire [7:0] n1388;
  wire n1390;
  wire n1392;
  wire [9:0] n1393;
  reg [7:0] n1397;
  wire n1399;
  wire n1400;
  wire [7:0] n1401;
  wire [7:0] n1402;
  wire [7:0] n1403;
  wire n1405;
  wire n1407;
  wire n1408;
  wire n1410;
  wire n1411;
  wire n1413;
  wire n1414;
  wire n1416;
  wire n1417;
  wire n1419;
  wire n1420;
  wire n1422;
  wire [7:0] n1423;
  wire n1425;
  wire [7:0] n1426;
  wire n1428;
  wire n1430;
  wire [5:0] n1431;
  reg [7:0] n1434;
  wire [7:0] n1435;
  wire [7:0] n1436;
  wire [7:0] n1437;
  wire [7:0] n1438;
  wire [7:0] n1439;
  wire [7:0] n1440;
  wire n1447;
  wire n1448;
  wire n1450;
  wire n1452;
  wire n1453;
  wire n1455;
  wire n1456;
  wire n1457;
  wire n1460;
  wire n1461;
  wire n1462;
  wire n1465;
  wire n1466;
  wire n1467;
  wire n1471;
  wire n1472;
  wire n1473;
  wire n1474;
  wire n1475;
  wire n1476;
  wire n1477;
  wire n1478;
  wire n1479;
  wire n1481;
  wire n1483;
  wire n1484;
  wire n1485;
  wire n1486;
  wire n1487;
  wire n1488;
  wire n1489;
  wire n1490;
  wire n1491;
  wire n1500;
  wire [2:0] n1501;
  wire [2:0] n1502;
  wire [2:0] n1503;
  wire n1504;
  wire n1505;
  wire n1506;
  wire n1507;
  wire n1508;
  wire n1509;
  wire n1510;
  wire n1511;
  wire n1512;
  wire n1513;
  wire n1514;
  wire n1515;
  wire n1516;
  wire n1517;
  wire n1518;
  wire n1519;
  wire n1520;
  wire n1521;
  wire n1522;
  wire n1523;
  wire n1524;
  wire n1525;
  wire n1526;
  wire n1527;
  wire n1528;
  wire n1529;
  wire n1530;
  wire n1531;
  wire n1532;
  wire n1533;
  wire n1534;
  wire n1536;
  wire n1537;
  wire n1539;
  wire n1540;
  wire n1541;
  wire n1543;
  wire n1544;
  wire n1546;
  wire n1548;
  wire n1550;
  wire n1551;
  wire n1552;
  wire n1553;
  wire n1555;
  wire n1557;
  wire n1559;
  wire n1560;
  wire n1561;
  wire n1562;
  wire n1564;
  wire n1566;
  wire n1568;
  wire n1569;
  wire n1570;
  wire n1572;
  wire n1573;
  wire n1575;
  wire n1576;
  wire n1577;
  wire n1578;
  wire n1580;
  wire n1581;
  wire n1582;
  wire n1583;
  wire n1584;
  wire n1586;
  wire n1588;
  wire n1590;
  wire n1593;
  wire n1594;
  wire n1598;
  wire n1602;
  wire [2:0] n1604;
  wire n1605;
  wire n1606;
  wire n1608;
  wire n1609;
  wire n1610;
  wire n1611;
  wire n1613;
  wire n1614;
  wire n1615;
  wire n1617;
  wire n1618;
  wire n1619;
  wire n1620;
  wire n1622;
  wire n1623;
  wire n1624;
  wire n1626;
  wire n1627;
  wire n1628;
  wire n1630;
  wire n1632;
  wire n1634;
  wire n1636;
  wire n1637;
  wire n1640;
  wire n1642;
  wire n1643;
  wire n1644;
  wire n1646;
  wire n1650;
  wire [2:0] n1653;
  wire n1655;
  wire [2:0] n1657;
  wire n1658;
  wire n1659;
  wire n1660;
  wire n1661;
  wire n1662;
  wire n1663;
  wire [2:0] n1664;
  wire n1665;
  wire n1666;
  wire n1667;
  wire n1668;
  wire n1669;
  wire n1670;
  wire [2:0] n1672;
  wire n1673;
  wire n1674;
  wire n1675;
  wire [2:0] n1676;
  wire n1677;
  wire n1678;
  wire n1679;
  wire [2:0] n1681;
  wire [2:0] n1682;
  wire n1683;
  wire n1684;
  wire n1685;
  wire n1688;
  wire [2:0] n1689;
  wire n1690;
  wire n1691;
  wire n1692;
  wire n1693;
  wire n1694;
  wire [2:0] n1696;
  wire [2:0] n1697;
  wire n1698;
  wire [2:0] n1699;
  wire [2:0] n1700;
  wire n1701;
  wire n1702;
  wire n1703;
  wire n1705;
  wire [2:0] n1706;
  wire n1707;
  wire n1708;
  wire n1709;
  wire [2:0] n1710;
  wire [2:0] n1711;
  wire n1712;
  wire n1713;
  wire n1714;
  wire n1716;
  wire [2:0] n1718;
  wire n1719;
  wire n1720;
  wire n1721;
  wire [2:0] n1722;
  wire [2:0] n1723;
  wire n1724;
  wire n1725;
  wire n1726;
  wire n1727;
  wire [2:0] n1728;
  wire n1729;
  wire n1730;
  wire n1732;
  wire n1734;
  wire n1735;
  wire [2:0] n1736;
  wire [2:0] n1737;
  wire n1738;
  wire n1739;
  wire n1740;
  wire n1741;
  wire [2:0] n1742;
  wire n1743;
  wire n1744;
  wire n1745;
  wire n1746;
  wire n1747;
  wire n1748;
  wire [2:0] n1749;
  wire [2:0] n1750;
  wire n1751;
  wire n1752;
  wire n1753;
  wire n1754;
  wire [2:0] n1755;
  wire n1756;
  wire n1757;
  wire n1758;
  wire n1759;
  wire n1760;
  wire [15:0] n1779;
  wire [15:0] n1780;
  wire [15:0] n1781;
  wire [319:0] n1782;
  wire [61:0] n1783;
  wire [50:0] n1784;
  wire [57:0] n1785;
  wire [52:0] n1786;
  reg n1787;
  reg n1788;
  reg [15:0] n1789;
  reg [7:0] n1790;
  reg [7:0] n1791;
  reg [7:0] n1792;
  reg [7:0] n1793;
  reg [7:0] n1794;
  reg [7:0] n1795;
  reg [7:0] n1796;
  reg [15:0] n1797;
  reg [15:0] n1798;
  reg [2:0] n1799;
  reg [2:0] n1800;
  reg [2:0] n1801;
  reg n1802;
  reg [15:0] n1803;
  reg [7:0] n1804;
  reg [1:0] n1805;
  reg [15:0] n1806;
  reg [2:0] n1807;
  reg [2:0] n1808;
  reg n1809;
  reg n1810;
  reg n1811;
  reg n1812;
  reg n1813;
  reg n1814;
  reg n1815;
  reg n1816;
  reg [1:0] n1817;
  reg [1:0] n1818;
  reg [2:0] n1819;
  reg n1820;
  reg n1821;
  reg n1822;
  reg n1823;
  reg n1824;
  reg n1825;
  reg [7:0] n1826;
  reg [7:0] n1827;
  reg [4:0] n1828;
  reg n1829;
  reg n1830;
  reg [3:0] n1831;
  reg n1832;
  reg n1833;
  reg [2:0] n1834;
  reg n1835;
  reg n1836;
  assign m1_n = n1787; //(module output)
  assign iorq = iorq_i; //(module output)
  assign noread = mcode_n262; //(module output)
  assign write = mcode_n263; //(module output)
  assign rfsh_n = n1788; //(module output)
  assign halt_n = n1465; //(module output)
  assign busak_n = n1466; //(module output)
  assign a = n1789; //(module output)
  assign \do  = n1790; //(module output)
  assign mc = mcycle; //(module output)
  assign ts = tstate; //(module output)
  assign intcycle_n = n1467; //(module output)
  assign inte = inte_ff1; //(module output)
  assign stop = i_djnz; //(module output)
  assign savestatebus_dout = n213; //(module output)
  assign acc = n1791; // (signal)
  assign f = n1792; // (signal)
  assign ap = n1793; // (signal)
  assign fp = n1794; // (signal)
  assign i = n1795; // (signal)
  assign r = n1796; // (signal)
  assign sp = n1797; // (signal)
  assign pc = n1798; // (signal)
  assign regdih = n1320; // (signal)
  assign regdil = n1321; // (signal)
  assign regbusa = n1779; // (signal)
  assign regbusb = n1780; // (signal)
  assign regbusc = n1781; // (signal)
  assign regaddra_r = n1799; // (signal)
  assign regaddra = n1139; // (signal)
  assign regaddrb_r = n1800; // (signal)
  assign regaddrb = n1180; // (signal)
  assign regaddrc = n1801; // (signal)
  assign regweh = n1274; // (signal)
  assign regwel = n1275; // (signal)
  assign alternate = n1802; // (signal)
  assign tmpaddr = n1803; // (signal)
  assign tmpaddr2 = n1278; // (signal)
  assign ir = n1804; // (signal)
  assign iset = n1805; // (signal)
  assign regbusa_r = n1806; // (signal)
  assign id16 = n1184; // (signal)
  assign save_mux = n400; // (signal)
  assign tstate = n1807; // (signal)
  assign mcycle = n1808; // (signal)
  assign inte_ff1 = n1809; // (signal)
  assign inte_ff2 = n1810; // (signal)
  assign halt_ff = n1811; // (signal)
  assign busreq_s = n1812; // (signal)
  assign busack = n1813; // (signal)
  assign clken = n373; // (signal)
  assign nmi_s = n1814; // (signal)
  assign oldnmi_n = n1815; // (signal)
  assign int_s = n1816; // (signal)
  assign istatus = n1817; // (signal)
  assign di_reg = di; // (signal)
  assign t_res = n376; // (signal)
  assign xy_state = n1818; // (signal)
  assign pre_xy_f_m = n1819; // (signal)
  assign nextis_xy_fetch = n398; // (signal)
  assign xy_ind = n1820; // (signal)
  assign no_btr = n1821; // (signal)
  assign btr_r = n1822; // (signal)
  assign auto_wait = 1'b0; // (signal)
  assign auto_wait_t1 = n1823; // (signal)
  assign auto_wait_t2 = n1824; // (signal)
  assign incdecz = n1825; // (signal)
  assign busb = n1826; // (signal)
  assign busa = n1827; // (signal)
  assign alu_q = alu_n366; // (signal)
  assign f_out = alu_n367; // (signal)
  assign read_to_reg_r = n1828; // (signal)
  assign arith16_r = n1829; // (signal)
  assign z16_r = n1830; // (signal)
  assign alu_op_r = n1831; // (signal)
  assign save_alu_r = n1832; // (signal)
  assign preservec_r = n1833; // (signal)
  assign mcycles = n1834; // (signal)
  assign mcycles_d = mcode_n215; // (signal)
  assign tstates = mcode_n216; // (signal)
  assign intcycle = n1835; // (signal)
  assign nmicycle = n1836; // (signal)
  assign inc_pc = mcode_n218; // (signal)
  assign inc_wz = mcode_n219; // (signal)
  assign incdec_16 = mcode_n220; // (signal)
  assign prefix = mcode_n217; // (signal)
  assign read_to_acc = mcode_n222; // (signal)
  assign read_to_reg = mcode_n221; // (signal)
  assign set_busb_to = mcode_n224; // (signal)
  assign set_busa_to = mcode_n223; // (signal)
  assign alu_op = mcode_n225; // (signal)
  assign save_alu = mcode_n226; // (signal)
  assign rot_akku = mcode_n227; // (signal)
  assign preservec = mcode_n228; // (signal)
  assign arith16 = mcode_n229; // (signal)
  assign set_addr_to = mcode_n230; // (signal)
  assign jump = mcode_n232; // (signal)
  assign jumpe = mcode_n233; // (signal)
  assign jumpxy = mcode_n234; // (signal)
  assign call = mcode_n235; // (signal)
  assign rstp = mcode_n236; // (signal)
  assign ldz = mcode_n237; // (signal)
  assign ldw = mcode_n238; // (signal)
  assign ldsphl = mcode_n239; // (signal)
  assign ldhlsp = mcode_n240; // (signal)
  assign addspdd = mcode_n241; // (signal)
  assign iorq_i = mcode_n231; // (signal)
  assign special_ld = mcode_n242; // (signal)
  assign exchangedh = mcode_n243; // (signal)
  assign exchangerp = mcode_n244; // (signal)
  assign exchangeaf = mcode_n245; // (signal)
  assign exchangers = mcode_n246; // (signal)
  assign i_djnz = mcode_n247; // (signal)
  assign i_cpl = mcode_n248; // (signal)
  assign i_ccf = mcode_n249; // (signal)
  assign i_scf = mcode_n250; // (signal)
  assign i_retn = mcode_n251; // (signal)
  assign i_bt = mcode_n252; // (signal)
  assign i_bc = mcode_n253; // (signal)
  assign i_btr = mcode_n254; // (signal)
  assign i_rld = mcode_n255; // (signal)
  assign i_rrd = mcode_n256; // (signal)
  assign i_inrc = mcode_n257; // (signal)
  assign setdi = mcode_n258; // (signal)
  assign setei = mcode_n259; // (signal)
  assign halt = mcode_n261; // (signal)
  assign xybit_undoc = mcode_n264; // (signal)
  assign reg_wired_or = n1782; // (signal)
  assign ss_1_back = n1783; // (signal)
  assign ss_2_back = n1784; // (signal)
  assign ss_3_back = n1785; // (signal)
  assign ss_4_back = n1786; // (signal)
  eReg_SavestateV #(0, 2, 61, 0, 64'h0000000000000000) ireg_savestate_t80_1 (
    .clk(clk_n),
    .BUS_Din(savestatebus_din),
    .BUS_Adr(savestatebus_adr),
    .BUS_wren(savestatebus_wren),
    .BUS_rst(savestatebus_rst),
    .Din(ss_1_back),
    .BUS_Dout(ireg_savestate_t80_1__bus_dout),
    .Dout(ss_1));
  eReg_SavestateV #(0, 3, 50, 0, 64'h00000000FFFF0000) ireg_savestate_t80_2 (
    .clk(clk_n),
    .BUS_Din(savestatebus_din),
    .BUS_Adr(savestatebus_adr),
    .BUS_wren(savestatebus_wren),
    .BUS_rst(savestatebus_rst),
    .Din(ss_2_back),
    .BUS_Dout(ireg_savestate_t80_2__bus_dout),
    .Dout(ss_2));
  eReg_SavestateV #(0, 4, 57, 0, 64'h020000801FE0FFFF) ireg_savestate_t80_3 (
    .clk(clk_n),
    .BUS_Din(savestatebus_din),
    .BUS_Adr(savestatebus_adr),
    .BUS_wren(savestatebus_wren),
    .BUS_rst(savestatebus_rst),
    .Din(ss_3_back),
    .BUS_Dout(ireg_savestate_t80_3__bus_dout),
    .Dout(ss_3));
  eReg_SavestateV #(0, 5, 52, 0, 64'h0001000000000000) ireg_savestate_t80_4 (
    .clk(clk_n),
    .BUS_Din(savestatebus_din),
    .BUS_Adr(savestatebus_adr),
    .BUS_wren(savestatebus_wren),
    .BUS_rst(savestatebus_rst),
    .Din(ss_4_back),
    .BUS_Dout(ireg_savestate_t80_4__bus_dout),
    .Dout(ss_4));
  assign n205 = reg_wired_or[319:256]; // extract
  assign n206 = reg_wired_or[255:192]; // extract
  assign n207 = n205 | n206;
  assign n208 = reg_wired_or[191:128]; // extract
  assign n209 = n207 | n208;
  assign n210 = reg_wired_or[127:64]; // extract
  assign n211 = n209 | n210;
  assign n212 = reg_wired_or[63:0]; // extract
  assign n213 = n211 | n212;
  tv24_gb_mcode mcode (
    .ir(ir),
    .iset(iset),
    .mcycle(mcycle),
    .f(f),
    .nmicycle(nmicycle),
    .intcycle(intcycle),
    .xy_state(xy_state),
    .mcycles(mcode_n215),
    .tstates(mcode_n216),
    .prefix(mcode_n217),
    .inc_pc(mcode_n218),
    .inc_wz(mcode_n219),
    .incdec_16(mcode_n220),
    .read_to_reg(mcode_n221),
    .read_to_acc(mcode_n222),
    .set_busa_to(mcode_n223),
    .set_busb_to(mcode_n224),
    .alu_op(mcode_n225),
    .save_alu(mcode_n226),
    .rot_akku(mcode_n227),
    .preservec(mcode_n228),
    .arith16(mcode_n229),
    .set_addr_to(mcode_n230),
    .iorq(mcode_n231),
    .jump(mcode_n232),
    .jumpe(mcode_n233),
    .jumpxy(mcode_n234),
    .call(mcode_n235),
    .rstp(mcode_n236),
    .ldz(mcode_n237),
    .ldw(mcode_n238),
    .ldsphl(mcode_n239),
    .ldhlsp(mcode_n240),
    .addspdd(mcode_n241),
    .special_ld(mcode_n242),
    .exchangedh(mcode_n243),
    .exchangerp(mcode_n244),
    .exchangeaf(mcode_n245),
    .exchangers(mcode_n246),
    .i_djnz(mcode_n247),
    .i_cpl(mcode_n248),
    .i_ccf(mcode_n249),
    .i_scf(mcode_n250),
    .i_retn(mcode_n251),
    .i_bt(mcode_n252),
    .i_bc(mcode_n253),
    .i_btr(mcode_n254),
    .i_rld(mcode_n255),
    .i_rrd(mcode_n256),
    .i_inrc(mcode_n257),
    .setdi(mcode_n258),
    .setei(mcode_n259),
    .imode(),
    .halt(mcode_n261),
    .noread(mcode_n262),
    .write(mcode_n263),
    .xybit_undoc(mcode_n264));
  assign n365 = ir[5:0]; // extract
  tv24_gb_alu alu (
    .arith16(arith16_r),
    .z16(z16_r),
    .alu_op(alu_op_r),
    .rot_akku(rot_akku),
    .ir(n365),
    .iset(iset),
    .busa(busa),
    .busb(busb),
    .f_in(f),
    .q(alu_n366),
    .f_out(alu_n367));
  assign n372 = ~busack;
  assign n373 = cen & n372;
  assign n375 = tstate == tstates;
  assign n376 = n375 ? 1'b1 : 1'b0;
  assign n380 = xy_state != 2'b00;
  assign n381 = ~xy_ind;
  assign n382 = n381 & n380;
  assign n384 = set_addr_to == 3'b010;
  assign n386 = mcycle == 3'b001;
  assign n388 = ir == 8'b11001011;
  assign n389 = n388 & n386;
  assign n390 = n384 | n389;
  assign n392 = mcycle == 3'b001;
  assign n394 = ir == 8'b00110110;
  assign n395 = n394 & n392;
  assign n396 = n390 | n395;
  assign n397 = n396 & n382;
  assign n398 = n397 ? 1'b1 : 1'b0;
  assign n400 = exchangerp ? busb : n402;
  assign n401 = ~save_alu_r;
  assign n402 = n401 ? di_reg : alu_q;
  assign n408 = ~reset_n;
  assign n409 = ss_1[15:0]; // extract
  assign n410 = ss_1[31:16]; // extract
  assign n411 = ss_1[47:32]; // extract
  assign n412 = ss_1[55:48]; // extract
  assign n413 = ss_1[57:56]; // extract
  assign n414 = ss_1[59:58]; // extract
  assign n415 = ss_1[61:60]; // extract
  assign n416 = ss_2[50:48]; // extract
  assign n417 = ss_2[7:0]; // extract
  assign n418 = ss_2[15:8]; // extract
  assign n419 = ss_2[23:16]; // extract
  assign n420 = ss_2[31:24]; // extract
  assign n421 = ss_2[39:32]; // extract
  assign n422 = ss_2[47:40]; // extract
  assign n423 = ss_3[15:0]; // extract
  assign n424 = ss_3[20:16]; // extract
  assign n425 = ss_3[28:21]; // extract
  assign n427 = ss_3[29]; // extract
  assign n428 = ss_3[30]; // extract
  assign n429 = ss_3[31]; // extract
  assign n430 = ss_3[35:32]; // extract
  assign n431 = ss_3[36]; // extract
  assign n432 = ss_3[37]; // extract
  assign n433 = ss_3[38]; // extract
  assign n435 = mcycle == 3'b011;
  assign n436 = n435 & ldhlsp;
  assign n438 = tstate == 3'b001;
  assign n439 = n438 & n436;
  assign n440 = sp[7:0]; // extract
  assign n442 = {1'b0, n440};
  assign n444 = {1'b0, save_mux};
  assign n445 = n442 + n444;
  assign n446 = sp[3:0]; // extract
  assign n448 = {1'b0, n446};
  assign n449 = save_mux[3:0]; // extract
  assign n451 = {1'b0, n449};
  assign n452 = n448 + n451;
  assign n455 = n452[4]; // extract
  assign n456 = n445[8]; // extract
  assign n457 = {1'b0, 1'b0, n455, n456};
  assign n458 = f[7:4]; // extract
  assign n459 = n439 ? n457 : n458;
  assign n463 = tstate == 3'b001;
  assign n464 = n463 & addspdd;
  assign n465 = sp[7:0]; // extract
  assign n467 = {1'b0, n465};
  assign n469 = {1'b0, save_mux};
  assign n470 = n467 + n469;
  assign n471 = sp[3:0]; // extract
  assign n473 = {1'b0, n471};
  assign n474 = save_mux[3:0]; // extract
  assign n476 = {1'b0, n474};
  assign n477 = n473 + n476;
  assign n480 = n477[4]; // extract
  assign n481 = n470[8]; // extract
  assign n482 = {1'b0, 1'b0, n480, n481};
  assign n483 = n464 ? n482 : n459;
  assign n487 = iset == 2'b10;
  assign n488 = alu_op[2]; // extract
  assign n489 = ~n488;
  assign n490 = n489 & n487;
  assign n491 = alu_op[0]; // extract
  assign n492 = n491 & n490;
  assign n494 = mcycle == 3'b011;
  assign n495 = n494 & n492;
  assign n498 = n495 ? 1'b1 : 1'b0;
  assign n500 = mcycle != 3'b001;
  assign n502 = tstate == 3'b010;
  assign n503 = n502 & n500;
  assign n504 = wait_n & n503;
  assign n506 = mcycle == 3'b001;
  assign n508 = tstate == 3'b011;
  assign n510 = n508 & 1'b1;
  assign n512 = n510 | 1'b0;
  assign n513 = n512 & n506;
  assign n514 = n504 | n513;
  assign n515 = incdec_16[2:0]; // extract
  assign n517 = n515 == 3'b111;
  assign n518 = incdec_16[3]; // extract
  assign n520 = sp - 16'b0000000000000001;
  assign n522 = sp + 16'b0000000000000001;
  assign n523 = n518 ? n520 : n522;
  assign n524 = n525 ? n523 : sp;
  assign n525 = n517 & n514;
  assign n527 = mcycle == 3'b001;
  assign n528 = tstate[2]; // extract
  assign n529 = ~n528;
  assign n530 = n529 & n527;
  assign n532 = tstate == 3'b010;
  assign n533 = wait_n & n532;
  assign n534 = ~jump;
  assign n535 = ~call;
  assign n536 = n535 & n534;
  assign n537 = ~nmicycle;
  assign n538 = n537 & n536;
  assign n539 = ~intcycle;
  assign n540 = n539 & n538;
  assign n541 = halt_ff | halt;
  assign n542 = ~n541;
  assign n543 = n542 & n540;
  assign n545 = inte_ff1 & 1'b1;
  assign n546 = int_s & n545;
  assign n548 = prefix == 2'b00;
  assign n549 = n548 & n546;
  assign n550 = ~n549;
  assign n551 = n550 & n543;
  assign n553 = pc + 16'b0000000000000001;
  assign n554 = n599 ? n553 : pc;
  assign n556 = istatus == 2'b01;
  assign n557 = n556 & intcycle;
  assign n559 = istatus == 2'b10;
  assign n560 = n559 & intcycle;
  assign n561 = halt_ff | n560;
  assign n562 = n561 | nmicycle;
  assign n564 = inte_ff1 & 1'b1;
  assign n565 = int_s & n564;
  assign n567 = prefix == 2'b00;
  assign n568 = n567 & n565;
  assign n569 = n562 | n568;
  assign n571 = n569 ? 8'b00000000 : dinst;
  assign n573 = n557 ? 8'b11111111 : n571;
  assign n575 = prefix != 2'b00;
  assign n577 = prefix == 2'b11;
  assign n578 = ir[5]; // extract
  assign n581 = n578 ? 2'b10 : 2'b01;
  assign n583 = prefix == 2'b10;
  assign n585 = n583 ? 2'b00 : xy_state;
  assign n587 = n583 ? 1'b0 : xy_ind;
  assign n589 = n577 ? 2'b00 : prefix;
  assign n590 = n577 ? n581 : n585;
  assign n591 = n577 ? xy_ind : n587;
  assign n593 = n575 ? n589 : 2'b00;
  assign n596 = n575 ? n590 : 2'b00;
  assign n598 = n575 ? n591 : 1'b0;
  assign n599 = n551 & n533;
  assign n600 = n533 ? n573 : ir;
  assign n601 = n533 ? n593 : iset;
  assign n602 = n965 ? n596 : xy_state;
  assign n603 = n533 ? n598 : xy_ind;
  assign n605 = mcycle == 3'b110;
  assign n607 = prefix == 2'b01;
  assign n609 = n610 ? 2'b01 : iset;
  assign n610 = n607 & n605;
  assign n612 = n605 ? 1'b1 : xy_ind;
  assign n613 = i_bt | i_bc;
  assign n614 = n613 | i_btr;
  assign n615 = ~no_btr;
  assign n616 = n614 & n615;
  assign n617 = tmpaddr[7:0]; // extract
  assign n618 = tmpaddr[7:0]; // extract
  assign n619 = call | rstp;
  assign n620 = mcycle == mcycles;
  assign n621 = nmicycle & n620;
  assign n623 = mcycle == 3'b100;
  assign n625 = n623 & 1'b1;
  assign n627 = 1'b0 | n625;
  assign n628 = intcycle & n627;
  assign n630 = istatus == 2'b10;
  assign n631 = n630 & n628;
  assign n632 = tmpaddr[7:0]; // extract
  assign n633 = tmpaddr[7:0]; // extract
  assign n635 = xy_state == 2'b00;
  assign n636 = nextis_xy_fetch ? pc : tmpaddr;
  assign n637 = n635 ? regbusc : n636;
  assign n639 = set_addr_to == 3'b010;
  assign n642 = set_addr_to == 3'b100;
  assign n644 = set_addr_to == 3'b101;
  assign n646 = iorq_i & 1'b1;
  assign n648 = regbusc[7:0]; // extract
  assign n649 = {8'b11111111, n648};
  assign n650 = n646 ? n649 : regbusc;
  assign n652 = set_addr_to == 3'b000;
  assign n654 = set_addr_to == 3'b001;
  assign n656 = tmpaddr + 16'b0000000000000001;
  assign n657 = tmpaddr[7:0]; // extract
  assign n658 = {di_reg, n657};
  assign n659 = inc_wz ? n656 : n658;
  assign n661 = set_addr_to == 3'b110;
  assign n662 = {n661, n654, n652, n644, n642, n639};
  assign n663 = n637[7:0]; // extract
  assign n664 = sp[7:0]; // extract
  assign n665 = n650[7:0]; // extract
  assign n666 = regbusc[7:0]; // extract
  assign n667 = n659[7:0]; // extract
  assign n668 = pc[7:0]; // extract
  always @*
    case (n662)
      6'b100000: n669 = n667;
      6'b010000: n669 = n666;
      6'b001000: n669 = n665;
      6'b000100: n669 = n664;
      6'b000010: n669 = di_reg;
      6'b000001: n669 = n663;
      default: n669 = n668;
    endcase
  assign n670 = n637[15:8]; // extract
  assign n671 = sp[15:8]; // extract
  assign n672 = n650[15:8]; // extract
  assign n673 = regbusc[15:8]; // extract
  assign n674 = n659[15:8]; // extract
  assign n675 = pc[15:8]; // extract
  always @*
    case (n662)
      6'b100000: n676 = n674;
      6'b010000: n676 = n673;
      6'b001000: n676 = n672;
      6'b000100: n676 = n671;
      6'b000010: n676 = 8'b11111111;
      6'b000001: n676 = n670;
      default: n676 = n675;
    endcase
  assign n677 = {n676, n669};
  assign n678 = {i, n632};
  assign n679 = n631 ? n678 : n677;
  assign n680 = {i, n633};
  assign n681 = n631 ? n680 : pc;
  assign n683 = n621 ? 16'b0000000001100110 : n679;
  assign n685 = n621 ? 16'b0000000001100110 : n681;
  assign n686 = n619 ? tmpaddr : n683;
  assign n687 = n619 ? tmpaddr : n685;
  assign n688 = jumpxy ? regbusc : n686;
  assign n689 = jumpxy ? regbusc : n687;
  assign n690 = {di_reg, n617};
  assign n691 = jump ? n690 : n688;
  assign n692 = {di_reg, n618};
  assign n693 = jump ? n692 : n689;
  assign n694 = ~acc;
  assign n697 = n715 ? n694 : acc;
  assign n698 = {1'b1, 1'b1};
  assign n699 = n483[2:1]; // extract
  assign n700 = i_cpl ? n698 : n699;
  assign n701 = f[4]; // extract
  assign n702 = ~n701;
  assign n705 = {1'b0, 1'b0, n702};
  assign n706 = n483[0]; // extract
  assign n707 = {n700, n706};
  assign n708 = i_ccf ? n705 : n707;
  assign n712 = {1'b0, 1'b0, 1'b1};
  assign n713 = i_scf ? n712 : n708;
  assign n714 = t_res ? n691 : n1789;
  assign n715 = i_cpl & t_res;
  assign n716 = n483[2:0]; // extract
  assign n717 = t_res ? n713 : n716;
  assign n718 = t_res ? n693 : pc;
  assign n719 = t_res ? n616 : btr_r;
  assign n721 = t_res ? alu_op : 4'b0000;
  assign n723 = t_res ? save_alu : 1'b0;
  assign n725 = tstate == 3'b010;
  assign n726 = wait_n & n725;
  assign n728 = iset == 2'b01;
  assign n730 = mcycle == 3'b111;
  assign n731 = n730 & n728;
  assign n732 = n750 ? dinst : ir;
  assign n733 = {{8{di_reg[7]}}, di_reg}; // sext
  assign n734 = pc + n733;
  assign n736 = pc + 16'b0000000000000001;
  assign n737 = inc_pc ? n736 : n718;
  assign n738 = jumpe ? n734 : n737;
  assign n740 = pc - 16'b0000000000000010;
  assign n741 = btr_r ? n740 : n738;
  assign n742 = ir[5:3]; // extract
  assign n744 = n743[15:6]; // extract
  assign n745 = n743[2:0]; // extract
  assign n746 = {n744, n742, n745};
  assign n747 = n749 ? n746 : tmpaddr;
  assign n748 = n726 ? n741 : n718;
  assign n749 = rstp & n726;
  assign n750 = n731 & n726;
  assign n752 = tstate == 3'b011;
  assign n754 = mcycle == 3'b110;
  assign n755 = n754 & n752;
  assign n756 = {{8{dinst[7]}}, dinst}; // sext
  assign n757 = regbusc + n756;
  assign n758 = n755 ? n757 : n747;
  assign n760 = tstate == 3'b010;
  assign n761 = n760 & addspdd;
  assign n762 = {{8{save_mux[7]}}, save_mux}; // sext
  assign n763 = sp + n762;
  assign n764 = n761 ? n763 : n524;
  assign n765 = n761 ? sp : n758;
  assign n766 = ldsphl ? regbusc : n764;
  assign n767 = exchangeaf ? ap : n697;
  assign n768 = f[3:0]; // extract
  assign n769 = n483[3]; // extract
  assign n770 = {n769, n717, n768};
  assign n771 = exchangeaf ? fp : n770;
  assign n772 = exchangeaf ? acc : ap;
  assign n773 = exchangeaf ? f : fp;
  assign n774 = ~alternate;
  assign n775 = exchangers ? n774 : alternate;
  assign n776 = n530 ? n1789 : n714;
  assign n777 = n530 ? acc : n767;
  assign n778 = f[3:0]; // extract
  assign n779 = {n483, n778};
  assign n780 = n530 ? n779 : n771;
  assign n781 = n530 ? ap : n772;
  assign n782 = n530 ? fp : n773;
  assign n783 = n530 ? n524 : n766;
  assign n784 = n530 ? n554 : n748;
  assign n785 = n530 ? alternate : n775;
  assign n786 = n530 ? tmpaddr : n765;
  assign n787 = n530 ? n600 : n732;
  assign n788 = n530 ? n601 : n609;
  assign n789 = n533 & n530;
  assign n790 = n530 ? n603 : n612;
  assign n791 = n530 ? btr_r : n719;
  assign n793 = n530 ? 4'b0000 : n721;
  assign n796 = n530 ? 1'b0 : n723;
  assign n799 = tstate == 3'b011;
  assign n800 = n786[7:0]; // extract
  assign n801 = ldz ? dinst : n800;
  assign n802 = n786[15:8]; // extract
  assign n803 = ldw ? dinst : n802;
  assign n804 = special_ld[2]; // extract
  assign n805 = special_ld[1:0]; // extract
  assign n807 = n805 == 2'b00;
  assign n809 = n805 == 2'b01;
  assign n811 = n805 == 2'b10;
  assign n812 = {n811, n809, n807};
  always @*
    case (n812)
      3'b100: n813 = n777;
      3'b010: n813 = r;
      3'b001: n813 = i;
      default: n813 = n777;
    endcase
  assign n814 = n780[0]; // extract
  always @*
    case (n812)
      3'b100: n815 = n814;
      3'b010: n815 = inte_ff2;
      3'b001: n815 = inte_ff2;
      default: n815 = n814;
    endcase
  always @*
    case (n812)
      3'b100: n816 = acc;
      3'b010: n816 = i;
      3'b001: n816 = i;
      default: n816 = i;
    endcase
  always @*
    case (n812)
      3'b100: n817 = r;
      3'b010: n817 = r;
      3'b001: n817 = r;
      default: n817 = acc;
    endcase
  assign n818 = n823 ? n813 : n777;
  assign n819 = n780[0]; // extract
  assign n820 = n825 ? n815 : n819;
  assign n821 = n955 ? n816 : i;
  assign n822 = n956 ? n817 : r;
  assign n823 = n804 & n799;
  assign n825 = n804 & n799;
  assign n827 = n804 & n799;
  assign n828 = n804 & n799;
  assign n829 = {n803, n801};
  assign n830 = n799 ? n829 : n786;
  assign n831 = ~i_djnz;
  assign n832 = save_alu_r & n831;
  assign n834 = alu_op_r == 4'b1001;
  assign n835 = n832 | n834;
  assign n836 = f_out[6]; // extract
  assign n837 = f_out[5]; // extract
  assign n838 = f_out[7]; // extract
  assign n839 = ~preservec_r;
  assign n840 = f_out[4]; // extract
  assign n841 = n780[4]; // extract
  assign n842 = n839 ? n840 : n841;
  assign n843 = {n838, n836, n837, n842};
  assign n844 = n780[7:4]; // extract
  assign n845 = n835 ? n843 : n844;
  assign n846 = n780[3:1]; // extract
  assign n847 = i_inrc & t_res;
  assign n851 = di_reg == 8'b00000000;
  assign n854 = n851 ? 1'b1 : 1'b0;
  assign n856 = di_reg[0]; // extract
  assign n857 = di_reg[1]; // extract
  assign n858 = n856 ^ n857;
  assign n859 = di_reg[2]; // extract
  assign n860 = n858 ^ n859;
  assign n861 = di_reg[3]; // extract
  assign n862 = n860 ^ n861;
  assign n863 = di_reg[4]; // extract
  assign n864 = n862 ^ n863;
  assign n865 = di_reg[5]; // extract
  assign n866 = n864 ^ n865;
  assign n867 = di_reg[6]; // extract
  assign n868 = n866 ^ n867;
  assign n869 = di_reg[7]; // extract
  assign n870 = n868 ^ n869;
  assign n871 = ~n870;
  assign n872 = {n854, 1'b0, 1'b0};
  assign n873 = n847 ? n871 : n820;
  assign n874 = n845[3:1]; // extract
  assign n875 = n847 ? n872 : n874;
  assign n876 = n845[0]; // extract
  assign n878 = tstate == 3'b001;
  assign n879 = busa[3:0]; // extract
  assign n880 = busb[3:0]; // extract
  assign n881 = {n880, n879};
  assign n882 = i_rld ? n881 : busb;
  assign n883 = busb[7:4]; // extract
  assign n884 = busa[3:0]; // extract
  assign n885 = {n884, n883};
  assign n886 = i_rrd ? n885 : n882;
  assign n887 = n878 ? n886 : n1790;
  assign n890 = {1'b1, 4'b0111};
  assign n891 = {read_to_reg, set_busa_to};
  assign n892 = read_to_acc ? n890 : n891;
  assign n894 = t_res ? n892 : 5'b00000;
  assign n897 = tstate == 3'b001;
  assign n898 = i_bt & n897;
  assign n900 = alu_q[1]; // extract
  assign n903 = {1'b0, 1'b0};
  assign n904 = n898 ? n900 : n873;
  assign n905 = n875[1:0]; // extract
  assign n906 = n898 ? n903 : n905;
  assign n907 = n875[2]; // extract
  assign n908 = i_bc | i_bt;
  assign n909 = n908 ? incdecz : n904;
  assign n911 = tstate == 3'b001;
  assign n912 = ~save_alu_r;
  assign n913 = n912 & n911;
  assign n915 = alu_op_r != 4'b0111;
  assign n916 = n915 & save_alu_r;
  assign n917 = n913 | n916;
  assign n919 = read_to_reg_r == 5'b10111;
  assign n921 = read_to_reg_r == 5'b10110;
  assign n923 = read_to_reg_r == 5'b11000;
  assign n925 = read_to_reg_r == 5'b11001;
  assign n926 = save_mux[7:4]; // extract
  assign n929 = read_to_reg_r == 5'b11011;
  assign n930 = {n929, n925, n923, n921, n919};
  always @*
    case (n930)
      5'b10000: n931 = n887;
      5'b01000: n931 = n887;
      5'b00100: n931 = n887;
      5'b00010: n931 = save_mux;
      5'b00001: n931 = n887;
      default: n931 = n887;
    endcase
  always @*
    case (n930)
      5'b10000: n932 = n818;
      5'b01000: n932 = n818;
      5'b00100: n932 = n818;
      5'b00010: n932 = n818;
      5'b00001: n932 = save_mux;
      default: n932 = n818;
    endcase
  assign n933 = {n846, n909};
  always @*
    case (n930)
      5'b10000: n934 = 4'b0000;
      5'b01000: n934 = n933;
      5'b00100: n934 = n933;
      5'b00010: n934 = n933;
      5'b00001: n934 = n933;
      default: n934 = n933;
    endcase
  assign n935 = {n907, n906, n876};
  always @*
    case (n930)
      5'b10000: n936 = n926;
      5'b01000: n936 = n935;
      5'b00100: n936 = n935;
      5'b00010: n936 = n935;
      5'b00001: n936 = n935;
      default: n936 = n935;
    endcase
  assign n937 = n783[7:0]; // extract
  always @*
    case (n930)
      5'b10000: n938 = n937;
      5'b01000: n938 = n937;
      5'b00100: n938 = save_mux;
      5'b00010: n938 = n937;
      5'b00001: n938 = n937;
      default: n938 = n937;
    endcase
  assign n939 = n783[15:8]; // extract
  always @*
    case (n930)
      5'b10000: n940 = n939;
      5'b01000: n940 = save_mux;
      5'b00100: n940 = n939;
      5'b00010: n940 = n939;
      5'b00001: n940 = n939;
      default: n940 = n939;
    endcase
  assign n941 = xybit_undoc ? alu_q : n931;
  assign n942 = n917 ? n941 : n887;
  assign n943 = n917 ? n932 : n818;
  assign n944 = {n936, n934};
  assign n945 = {n907, n906, n876, n846, n909};
  assign n946 = n917 ? n944 : n945;
  assign n947 = {n940, n938};
  assign n948 = n917 ? n947 : n783;
  assign n949 = clken ? n776 : n1789;
  assign n950 = clken ? n942 : n1790;
  assign n951 = clken ? n943 : acc;
  assign n952 = clken ? n946 : f;
  assign n953 = clken ? n781 : ap;
  assign n954 = clken ? n782 : fp;
  assign n955 = n827 & clken;
  assign n956 = n828 & clken;
  assign n957 = clken ? n948 : sp;
  assign n958 = clken ? n784 : pc;
  assign n959 = clken ? n785 : alternate;
  assign n960 = clken ? n830 : tmpaddr;
  assign n961 = clken ? n787 : ir;
  assign n962 = clken ? n788 : iset;
  assign n964 = clken ? 2'b10 : istatus;
  assign n965 = n789 & clken;
  assign n966 = clken ? n790 : xy_ind;
  assign n967 = clken ? n791 : btr_r;
  assign n968 = clken ? n894 : read_to_reg_r;
  assign n969 = clken ? arith16 : arith16_r;
  assign n970 = clken ? n498 : z16_r;
  assign n971 = clken ? n793 : alu_op_r;
  assign n972 = clken ? n796 : save_alu_r;
  assign n973 = clken ? preservec : preservec_r;
  assign n974 = clken ? mcycles_d : mcycles;
  assign n977 = n408 ? n410 : n949;
  assign n978 = n408 ? n417 : n950;
  assign n979 = n408 ? n418 : n951;
  assign n980 = n408 ? n425 : n952;
  assign n981 = n408 ? n419 : n953;
  assign n982 = n408 ? n420 : n954;
  assign n983 = n408 ? n421 : n821;
  assign n984 = n408 ? n422 : n822;
  assign n985 = n408 ? n423 : n957;
  assign n986 = n408 ? n409 : n958;
  assign n988 = n408 ? 1'b0 : n959;
  assign n989 = n408 ? n411 : n960;
  assign n990 = n408 ? n412 : n961;
  assign n991 = n408 ? n413 : n962;
  assign n992 = n408 ? n415 : n964;
  assign n993 = n408 ? n414 : n602;
  assign n994 = n408 ? n433 : n966;
  assign n995 = n408 ? n428 : n967;
  assign n996 = n408 ? n424 : n968;
  assign n997 = n408 ? n427 : n969;
  assign n998 = n408 ? n429 : n970;
  assign n999 = n408 ? n430 : n971;
  assign n1000 = n408 ? n431 : n972;
  assign n1001 = n408 ? n432 : n973;
  assign n1002 = n408 ? n416 : n974;
  assign n1038 = ~reset_n;
  assign n1039 = ss_4[15:0]; // extract
  assign n1040 = ss_4[21:19]; // extract
  assign n1041 = ss_4[27:25]; // extract
  assign n1042 = ss_4[30:28]; // extract
  assign n1043 = ss_4[31]; // extract
  assign n1044 = set_busa_to[2:1]; // extract
  assign n1045 = {alternate, n1044};
  assign n1046 = ~xy_ind;
  assign n1048 = xy_state != 2'b00;
  assign n1049 = n1048 & n1046;
  assign n1050 = set_busa_to[2:1]; // extract
  assign n1052 = n1050 == 2'b10;
  assign n1053 = n1052 & n1049;
  assign n1054 = xy_state[1]; // extract
  assign n1056 = {n1054, 2'b11};
  assign n1057 = n1053 ? n1056 : n1045;
  assign n1058 = set_busb_to[2:1]; // extract
  assign n1059 = {alternate, n1058};
  assign n1060 = ~xy_ind;
  assign n1062 = xy_state != 2'b00;
  assign n1063 = n1062 & n1060;
  assign n1064 = set_busb_to[2:1]; // extract
  assign n1066 = n1064 == 2'b10;
  assign n1067 = n1066 & n1063;
  assign n1068 = xy_state[1]; // extract
  assign n1070 = {n1068, 2'b11};
  assign n1071 = n1067 ? n1070 : n1059;
  assign n1072 = set_addr_to[1:0]; // extract
  assign n1073 = {alternate, n1072};
  assign n1074 = jumpxy | ldsphl;
  assign n1076 = {alternate, 2'b10};
  assign n1077 = n1074 ? n1076 : n1073;
  assign n1078 = jumpxy | ldsphl;
  assign n1080 = xy_state != 2'b00;
  assign n1081 = n1080 & n1078;
  assign n1083 = mcycle == 3'b110;
  assign n1084 = n1081 | n1083;
  assign n1085 = xy_state[1]; // extract
  assign n1087 = {n1085, 2'b11};
  assign n1088 = n1084 ? n1087 : n1077;
  assign n1091 = tstate == 3'b010;
  assign n1093 = tstate == 3'b011;
  assign n1095 = mcycle == 3'b001;
  assign n1096 = n1095 & n1093;
  assign n1097 = n1091 | n1096;
  assign n1098 = incdec_16[2:0]; // extract
  assign n1100 = n1098 == 3'b100;
  assign n1101 = n1100 & n1097;
  assign n1103 = id16 == 16'b0000000000000000;
  assign n1106 = n1103 ? 1'b0 : 1'b1;
  assign n1107 = n1112 ? n1106 : incdecz;
  assign n1108 = clken ? n1057 : regaddra_r;
  assign n1109 = clken ? n1071 : regaddrb_r;
  assign n1110 = clken ? n1088 : regaddrc;
  assign n1111 = clken ? regbusa : regbusa_r;
  assign n1112 = n1101 & clken;
  assign n1113 = n1038 ? n1040 : n1108;
  assign n1114 = n1038 ? n1041 : n1109;
  assign n1115 = n1038 ? n1042 : n1110;
  assign n1116 = n1038 ? n1039 : n1111;
  assign n1117 = n1038 ? n1043 : n1107;
  assign n1124 = incdec_16[1:0]; // extract
  assign n1125 = {alternate, n1124};
  assign n1127 = tstate == 3'b010;
  assign n1129 = tstate == 3'b011;
  assign n1131 = mcycle == 3'b001;
  assign n1132 = n1131 & n1129;
  assign n1133 = incdec_16[2]; // extract
  assign n1134 = n1133 & n1132;
  assign n1135 = n1127 | n1134;
  assign n1137 = xy_state == 2'b00;
  assign n1138 = n1137 & n1135;
  assign n1139 = n1138 ? n1125 : n1157;
  assign n1140 = xy_state[1]; // extract
  assign n1142 = {n1140, 2'b11};
  assign n1144 = tstate == 3'b010;
  assign n1146 = tstate == 3'b011;
  assign n1148 = mcycle == 3'b001;
  assign n1149 = n1148 & n1146;
  assign n1150 = incdec_16[2]; // extract
  assign n1151 = n1150 & n1149;
  assign n1152 = n1144 | n1151;
  assign n1153 = incdec_16[1:0]; // extract
  assign n1155 = n1153 == 2'b10;
  assign n1156 = n1155 & n1152;
  assign n1157 = n1156 ? n1142 : n1163;
  assign n1159 = {alternate, 2'b10};
  assign n1161 = tstate == 3'b011;
  assign n1162 = n1161 & exchangedh;
  assign n1163 = n1162 ? n1159 : n1169;
  assign n1165 = {alternate, 2'b01};
  assign n1167 = tstate == 3'b100;
  assign n1168 = n1167 & exchangedh;
  assign n1169 = n1168 ? n1165 : n1174;
  assign n1172 = tstate == 3'b100;
  assign n1173 = n1172 & ldhlsp;
  assign n1174 = n1173 ? 3'b010 : regaddra_r;
  assign n1176 = {alternate, 2'b01};
  assign n1178 = tstate == 3'b011;
  assign n1179 = n1178 & exchangedh;
  assign n1180 = n1179 ? n1176 : regaddrb_r;
  assign n1182 = regbusa - 16'b0000000000000001;
  assign n1183 = incdec_16[3]; // extract
  assign n1184 = n1183 ? n1182 : n1186;
  assign n1186 = regbusa + 16'b0000000000000001;
  assign n1190 = tstate == 3'b001;
  assign n1191 = ~save_alu_r;
  assign n1192 = n1191 & n1190;
  assign n1194 = alu_op_r != 4'b0111;
  assign n1195 = n1194 & save_alu_r;
  assign n1196 = n1192 | n1195;
  assign n1197 = read_to_reg_r[0]; // extract
  assign n1198 = ~n1197;
  assign n1199 = read_to_reg_r[0]; // extract
  assign n1201 = read_to_reg_r == 5'b10000;
  assign n1203 = read_to_reg_r == 5'b10001;
  assign n1204 = n1201 | n1203;
  assign n1206 = read_to_reg_r == 5'b10010;
  assign n1207 = n1204 | n1206;
  assign n1209 = read_to_reg_r == 5'b10011;
  assign n1210 = n1207 | n1209;
  assign n1212 = read_to_reg_r == 5'b10100;
  assign n1213 = n1210 | n1212;
  assign n1215 = read_to_reg_r == 5'b10101;
  assign n1216 = n1213 | n1215;
  always @*
    case (n1216)
      1'b1: n1218 = n1198;
      default: n1218 = 1'b0;
    endcase
  always @*
    case (n1216)
      1'b1: n1220 = n1199;
      default: n1220 = 1'b0;
    endcase
  assign n1222 = n1196 ? n1218 : 1'b0;
  assign n1225 = n1196 ? n1220 : 1'b0;
  assign n1228 = tstate == 3'b011;
  assign n1230 = tstate == 3'b100;
  assign n1231 = n1228 | n1230;
  assign n1232 = n1231 & exchangedh;
  assign n1234 = n1232 ? 1'b1 : n1222;
  assign n1236 = n1232 ? 1'b1 : n1225;
  assign n1238 = mcycle == 3'b010;
  assign n1239 = n1238 & ldhlsp;
  assign n1241 = tstate == 3'b100;
  assign n1242 = n1241 & n1239;
  assign n1244 = n1242 ? 1'b1 : n1234;
  assign n1246 = n1242 ? 1'b1 : n1236;
  assign n1247 = incdec_16[2]; // extract
  assign n1249 = tstate == 3'b010;
  assign n1250 = wait_n & n1249;
  assign n1252 = mcycle != 3'b001;
  assign n1253 = n1252 & n1250;
  assign n1255 = tstate == 3'b011;
  assign n1257 = mcycle == 3'b001;
  assign n1258 = n1257 & n1255;
  assign n1259 = n1253 | n1258;
  assign n1260 = n1259 & n1247;
  assign n1261 = incdec_16[1:0]; // extract
  assign n1263 = n1261 == 2'b00;
  assign n1265 = n1261 == 2'b01;
  assign n1266 = n1263 | n1265;
  assign n1268 = n1261 == 2'b10;
  assign n1269 = n1266 | n1268;
  always @*
    case (n1269)
      1'b1: n1271 = 1'b1;
      default: n1271 = n1244;
    endcase
  always @*
    case (n1269)
      1'b1: n1273 = 1'b1;
      default: n1273 = n1246;
    endcase
  assign n1274 = n1260 ? n1271 : n1244;
  assign n1275 = n1260 ? n1273 : n1246;
  assign n1277 = {{8{save_mux[7]}}, save_mux}; // sext
  assign n1278 = sp + n1277;
  assign n1282 = mcycle == 3'b010;
  assign n1283 = n1282 & ldhlsp;
  assign n1285 = tstate == 3'b100;
  assign n1286 = n1285 & n1283;
  assign n1287 = tmpaddr2[15:8]; // extract
  assign n1288 = tmpaddr2[7:0]; // extract
  assign n1289 = n1286 ? n1287 : save_mux;
  assign n1290 = n1286 ? n1288 : save_mux;
  assign n1292 = tstate == 3'b011;
  assign n1293 = n1292 & exchangedh;
  assign n1294 = regbusb[15:8]; // extract
  assign n1295 = regbusb[7:0]; // extract
  assign n1296 = n1293 ? n1294 : n1289;
  assign n1297 = n1293 ? n1295 : n1290;
  assign n1299 = tstate == 3'b100;
  assign n1300 = n1299 & exchangedh;
  assign n1301 = regbusa_r[15:8]; // extract
  assign n1302 = regbusa_r[7:0]; // extract
  assign n1303 = n1300 ? n1301 : n1296;
  assign n1304 = n1300 ? n1302 : n1297;
  assign n1305 = incdec_16[2]; // extract
  assign n1307 = tstate == 3'b010;
  assign n1309 = mcycle != 3'b001;
  assign n1310 = n1309 & n1307;
  assign n1312 = tstate == 3'b011;
  assign n1314 = mcycle == 3'b001;
  assign n1315 = n1314 & n1312;
  assign n1316 = n1310 | n1315;
  assign n1317 = n1316 & n1305;
  assign n1318 = id16[15:8]; // extract
  assign n1319 = id16[7:0]; // extract
  assign n1320 = n1317 ? n1318 : n1303;
  assign n1321 = n1317 ? n1319 : n1304;
  tv24_gb_regfile regs (
    .reset_n(reset_n),
    .clk(clk_n),
    .cen(clken),
    .weh(regweh),
    .wel(regwel),
    .addra(regaddra),
    .addrb(regaddrb),
    .addrc(regaddrc),
    .dih(regdih),
    .dil(regdil),
    .savestatebus_din(savestatebus_din),
    .savestatebus_adr(savestatebus_adr),
    .savestatebus_wren(savestatebus_wren),
    .savestatebus_rst(savestatebus_rst),
    .doah(regs_n1323),
    .doal(regs_n1324),
    .dobh(regs_n1325),
    .dobl(regs_n1326),
    .doch(regs_n1327),
    .docl(regs_n1328),
    .savestatebus_dout(regs_n1329));
  assign n1347 = ~reset_n;
  assign n1348 = ss_4[39:32]; // extract
  assign n1349 = ss_4[47:40]; // extract
  assign n1351 = set_busb_to == 4'b0111;
  assign n1352 = set_busb_to[0]; // extract
  assign n1353 = regbusb[7:0]; // extract
  assign n1354 = regbusb[15:8]; // extract
  assign n1355 = n1352 ? n1353 : n1354;
  assign n1357 = set_busb_to == 4'b0000;
  assign n1359 = set_busb_to == 4'b0001;
  assign n1360 = n1357 | n1359;
  assign n1362 = set_busb_to == 4'b0010;
  assign n1363 = n1360 | n1362;
  assign n1365 = set_busb_to == 4'b0011;
  assign n1366 = n1363 | n1365;
  assign n1368 = set_busb_to == 4'b0100;
  assign n1369 = n1366 | n1368;
  assign n1371 = set_busb_to == 4'b0101;
  assign n1372 = n1369 | n1371;
  assign n1374 = set_busb_to == 4'b0110;
  assign n1375 = sp[7:0]; // extract
  assign n1377 = set_busb_to == 4'b1000;
  assign n1378 = sp[15:8]; // extract
  assign n1380 = set_busb_to == 4'b1001;
  assign n1382 = set_busb_to == 4'b1010;
  assign n1384 = set_busb_to == 4'b1011;
  assign n1385 = pc[7:0]; // extract
  assign n1387 = set_busb_to == 4'b1100;
  assign n1388 = pc[15:8]; // extract
  assign n1390 = set_busb_to == 4'b1101;
  assign n1392 = set_busb_to == 4'b1110;
  assign n1393 = {n1392, n1390, n1387, n1384, n1382, n1380, n1377, n1374, n1372, n1351};
  always @*
    case (n1393)
      10'b1000000000: n1397 = 8'b00000000;
      10'b0100000000: n1397 = n1388;
      10'b0010000000: n1397 = n1385;
      10'b0001000000: n1397 = f;
      10'b0000100000: n1397 = 8'b00000001;
      10'b0000010000: n1397 = n1378;
      10'b0000001000: n1397 = n1375;
      10'b0000000100: n1397 = di_reg;
      10'b0000000010: n1397 = n1355;
      10'b0000000001: n1397 = acc;
      default: n1397 = 8'bX;
    endcase
  assign n1399 = set_busa_to == 4'b0111;
  assign n1400 = set_busa_to[0]; // extract
  assign n1401 = regbusa[7:0]; // extract
  assign n1402 = regbusa[15:8]; // extract
  assign n1403 = n1400 ? n1401 : n1402;
  assign n1405 = set_busa_to == 4'b0000;
  assign n1407 = set_busa_to == 4'b0001;
  assign n1408 = n1405 | n1407;
  assign n1410 = set_busa_to == 4'b0010;
  assign n1411 = n1408 | n1410;
  assign n1413 = set_busa_to == 4'b0011;
  assign n1414 = n1411 | n1413;
  assign n1416 = set_busa_to == 4'b0100;
  assign n1417 = n1414 | n1416;
  assign n1419 = set_busa_to == 4'b0101;
  assign n1420 = n1417 | n1419;
  assign n1422 = set_busa_to == 4'b0110;
  assign n1423 = sp[7:0]; // extract
  assign n1425 = set_busa_to == 4'b1000;
  assign n1426 = sp[15:8]; // extract
  assign n1428 = set_busa_to == 4'b1001;
  assign n1430 = set_busa_to == 4'b1010;
  assign n1431 = {n1430, n1428, n1425, n1422, n1420, n1399};
  always @*
    case (n1431)
      6'b100000: n1434 = 8'b00000000;
      6'b010000: n1434 = n1426;
      6'b001000: n1434 = n1423;
      6'b000100: n1434 = di_reg;
      6'b000010: n1434 = n1403;
      6'b000001: n1434 = acc;
      default: n1434 = 8'bX;
    endcase
  assign n1435 = xybit_undoc ? di_reg : n1397;
  assign n1436 = xybit_undoc ? di_reg : n1434;
  assign n1437 = clken ? n1435 : busb;
  assign n1438 = clken ? n1436 : busa;
  assign n1439 = n1347 ? n1349 : n1437;
  assign n1440 = n1347 ? n1348 : n1438;
  assign n1447 = ~reset_n;
  assign n1448 = ss_4[48]; // extract
  assign n1450 = mcycle == 3'b001;
  assign n1452 = tstate == 3'b010;
  assign n1453 = wait_n & n1452;
  assign n1455 = tstate == 3'b011;
  assign n1456 = n1453 | n1455;
  assign n1457 = n1456 & n1450;
  assign n1460 = n1457 ? 1'b0 : 1'b1;
  assign n1461 = cen ? n1460 : n1788;
  assign n1462 = n1447 ? n1448 : n1461;
  assign n1465 = ~halt_ff;
  assign n1466 = ~busack;
  assign n1467 = ~intcycle;
  assign n1471 = ~reset_n;
  assign n1472 = ss_4[49]; // extract
  assign n1473 = ss_4[50]; // extract
  assign n1474 = ss_4[51]; // extract
  assign n1475 = ss_4[52]; // extract
  assign n1476 = ~busrq_n;
  assign n1477 = ~int_n;
  assign n1478 = ~nmi_n;
  assign n1479 = oldnmi_n & n1478;
  assign n1481 = n1479 ? 1'b1 : nmi_s;
  assign n1483 = nmicycle ? 1'b0 : n1481;
  assign n1484 = cen ? n1476 : busreq_s;
  assign n1485 = cen ? n1483 : nmi_s;
  assign n1486 = cen ? nmi_n : oldnmi_n;
  assign n1487 = cen ? n1477 : int_s;
  assign n1488 = n1471 ? n1472 : n1484;
  assign n1489 = n1471 ? n1474 : n1485;
  assign n1490 = n1471 ? n1475 : n1486;
  assign n1491 = n1471 ? n1473 : n1487;
  assign n1500 = ~reset_n;
  assign n1501 = ss_3[41:39]; // extract
  assign n1502 = ss_3[44:42]; // extract
  assign n1503 = ss_3[47:45]; // extract
  assign n1504 = ss_3[48]; // extract
  assign n1505 = ss_3[49]; // extract
  assign n1506 = ss_3[50]; // extract
  assign n1507 = ss_3[51]; // extract
  assign n1508 = ss_3[52]; // extract
  assign n1509 = ss_3[53]; // extract
  assign n1510 = ss_3[54]; // extract
  assign n1511 = ss_3[55]; // extract
  assign n1512 = ss_3[56]; // extract
  assign n1513 = ss_3[57]; // extract
  assign n1514 = ir[4]; // extract
  assign n1515 = ~n1514;
  assign n1516 = f[0]; // extract
  assign n1517 = ~n1516;
  assign n1518 = n1515 | n1517;
  assign n1519 = i_bt & n1518;
  assign n1520 = ir[4]; // extract
  assign n1521 = ~n1520;
  assign n1522 = f[7]; // extract
  assign n1523 = n1521 | n1522;
  assign n1524 = f[0]; // extract
  assign n1525 = ~n1524;
  assign n1526 = n1523 | n1525;
  assign n1527 = i_bc & n1526;
  assign n1528 = n1519 | n1527;
  assign n1529 = ir[4]; // extract
  assign n1530 = ~n1529;
  assign n1531 = f[7]; // extract
  assign n1532 = n1530 | n1531;
  assign n1533 = i_btr & n1532;
  assign n1534 = n1528 | n1533;
  assign n1536 = tstate == 3'b001;
  assign n1537 = ~int_n;
  assign n1539 = n1537 & 1'b1;
  assign n1540 = ~isgbc;
  assign n1541 = n1540 & n1539;
  assign n1543 = n1544 ? 1'b0 : halt_ff;
  assign n1544 = n1541 & n1536;
  assign n1546 = tstate == 3'b010;
  assign n1548 = setei ? 1'b1 : inte_ff1;
  assign n1550 = n1553 ? 1'b1 : inte_ff2;
  assign n1551 = i_retn ? inte_ff2 : n1548;
  assign n1552 = n1546 ? n1551 : inte_ff1;
  assign n1553 = setei & n1546;
  assign n1555 = tstate == 3'b011;
  assign n1557 = n1560 ? 1'b0 : n1552;
  assign n1559 = n1561 ? 1'b0 : n1550;
  assign n1560 = setdi & n1555;
  assign n1561 = setdi & n1555;
  assign n1562 = intcycle | nmicycle;
  assign n1564 = n1562 ? 1'b0 : n1543;
  assign n1566 = mcycle == 3'b001;
  assign n1568 = tstate == 3'b010;
  assign n1569 = n1568 & n1566;
  assign n1570 = wait_n & n1569;
  assign n1572 = n1570 ? 1'b1 : n1787;
  assign n1573 = busack & busreq_s;
  assign n1575 = tstate == 3'b010;
  assign n1576 = ~wait_n;
  assign n1577 = n1576 & n1575;
  assign n1578 = ~int_n;
  assign n1580 = n1578 & 1'b1;
  assign n1581 = ~inte_ff1;
  assign n1582 = n1581 & n1580;
  assign n1583 = ~n1582;
  assign n1584 = n1583 & halt;
  assign n1586 = n1584 ? 1'b1 : n1564;
  assign n1588 = 1'b1 & intcycle;
  assign n1590 = mcycle == 3'b010;
  assign n1593 = n1590 ? 1'b0 : 1'b1;
  assign n1594 = n1588 ? n1593 : n1572;
  assign n1598 = mcycle == 3'b111;
  assign n1602 = n1598 | 1'b0;
  assign n1604 = pre_xy_f_m + 3'b001;
  assign n1605 = mcycle == mcycles;
  assign n1606 = n1605 | no_btr;
  assign n1608 = mcycle == 3'b010;
  assign n1609 = i_djnz & n1608;
  assign n1610 = incdecz & n1609;
  assign n1611 = n1606 | n1610;
  assign n1613 = prefix == 2'b00;
  assign n1614 = n1613 & nmi_s;
  assign n1615 = int_s & inte_ff1;
  assign n1617 = prefix == 2'b00;
  assign n1618 = n1617 & n1615;
  assign n1619 = ~setei;
  assign n1620 = n1619 & n1618;
  assign n1622 = mcycle == 3'b001;
  assign n1623 = ~halt_ff;
  assign n1624 = n1623 & n1622;
  assign n1626 = n1624 | 1'b0;
  assign n1627 = n1626 & n1620;
  assign n1628 = int_s & halt_ff;
  assign n1630 = 1'b1 & n1628;
  assign n1632 = n1630 ? 1'b0 : n1586;
  assign n1634 = n1627 ? 1'b0 : n1557;
  assign n1636 = n1627 ? 1'b0 : n1559;
  assign n1637 = n1627 ? n1586 : n1632;
  assign n1640 = n1627 ? 1'b1 : 1'b0;
  assign n1642 = n1614 ? 1'b0 : n1634;
  assign n1643 = n1614 ? n1559 : n1636;
  assign n1644 = n1614 ? n1586 : n1637;
  assign n1646 = n1614 ? 1'b0 : n1640;
  assign n1650 = n1614 ? 1'b1 : 1'b0;
  assign n1653 = mcycle + 3'b001;
  assign n1655 = n1611 ? 1'b0 : n1594;
  assign n1657 = n1611 ? 3'b001 : n1653;
  assign n1658 = n1611 ? n1642 : n1557;
  assign n1659 = n1611 ? n1643 : n1559;
  assign n1660 = n1611 ? n1644 : n1586;
  assign n1661 = n1611 ? n1646 : intcycle;
  assign n1662 = n1611 ? n1650 : nmicycle;
  assign n1663 = n1602 ? n1594 : n1655;
  assign n1664 = n1602 ? n1604 : n1657;
  assign n1665 = n1602 ? n1557 : n1658;
  assign n1666 = n1602 ? n1559 : n1659;
  assign n1667 = n1602 ? n1586 : n1660;
  assign n1668 = n1602 ? intcycle : n1661;
  assign n1669 = n1602 ? nmicycle : n1662;
  assign n1670 = nextis_xy_fetch ? n1594 : n1663;
  assign n1672 = nextis_xy_fetch ? 3'b110 : n1664;
  assign n1673 = nextis_xy_fetch ? n1557 : n1665;
  assign n1674 = nextis_xy_fetch ? n1559 : n1666;
  assign n1675 = nextis_xy_fetch ? n1586 : n1667;
  assign n1676 = nextis_xy_fetch ? mcycle : pre_xy_f_m;
  assign n1677 = nextis_xy_fetch ? intcycle : n1668;
  assign n1678 = nextis_xy_fetch ? nmicycle : n1669;
  assign n1679 = busreq_s ? n1572 : n1670;
  assign n1681 = busreq_s ? tstate : 3'b001;
  assign n1682 = busreq_s ? mcycle : n1672;
  assign n1683 = busreq_s ? n1557 : n1673;
  assign n1684 = busreq_s ? n1559 : n1674;
  assign n1685 = busreq_s ? n1586 : n1675;
  assign n1688 = busreq_s ? 1'b1 : 1'b0;
  assign n1689 = busreq_s ? pre_xy_f_m : n1676;
  assign n1690 = busreq_s ? intcycle : n1677;
  assign n1691 = busreq_s ? nmicycle : n1678;
  assign n1692 = ~auto_wait_t2;
  assign n1693 = n1692 & auto_wait;
  assign n1694 = ~n1693;
  assign n1696 = tstate + 3'b001;
  assign n1697 = n1694 ? n1696 : tstate;
  assign n1698 = t_res ? n1679 : n1572;
  assign n1699 = t_res ? n1681 : n1697;
  assign n1700 = t_res ? n1682 : mcycle;
  assign n1701 = t_res ? n1683 : n1557;
  assign n1702 = t_res ? n1684 : n1559;
  assign n1703 = t_res ? n1685 : n1564;
  assign n1705 = t_res ? n1688 : 1'b0;
  assign n1706 = t_res ? n1689 : pre_xy_f_m;
  assign n1707 = t_res ? n1690 : intcycle;
  assign n1708 = t_res ? n1691 : nmicycle;
  assign n1709 = n1577 ? n1572 : n1698;
  assign n1710 = n1577 ? tstate : n1699;
  assign n1711 = n1577 ? mcycle : n1700;
  assign n1712 = n1577 ? n1557 : n1701;
  assign n1713 = n1577 ? n1559 : n1702;
  assign n1714 = n1577 ? n1564 : n1703;
  assign n1716 = n1577 ? 1'b0 : n1705;
  assign n1718 = n1577 ? pre_xy_f_m : n1706;
  assign n1719 = n1577 ? intcycle : n1707;
  assign n1720 = n1577 ? nmicycle : n1708;
  assign n1721 = n1573 ? n1572 : n1709;
  assign n1722 = n1573 ? tstate : n1710;
  assign n1723 = n1573 ? mcycle : n1711;
  assign n1724 = n1573 ? n1557 : n1712;
  assign n1725 = n1573 ? n1559 : n1713;
  assign n1726 = n1573 ? n1564 : n1714;
  assign n1727 = n1573 ? busack : n1716;
  assign n1728 = n1573 ? pre_xy_f_m : n1718;
  assign n1729 = n1573 ? intcycle : n1719;
  assign n1730 = n1573 ? nmicycle : n1720;
  assign n1732 = tstate == 3'b000;
  assign n1734 = n1732 ? 1'b0 : n1721;
  assign n1735 = cen ? n1734 : n1787;
  assign n1736 = cen ? n1722 : tstate;
  assign n1737 = cen ? n1723 : mcycle;
  assign n1738 = cen ? n1724 : inte_ff1;
  assign n1739 = cen ? n1725 : inte_ff2;
  assign n1740 = cen ? n1726 : halt_ff;
  assign n1741 = cen ? n1727 : busack;
  assign n1742 = cen ? n1728 : pre_xy_f_m;
  assign n1743 = cen ? n1534 : no_btr;
  assign n1744 = cen ? auto_wait : auto_wait_t1;
  assign n1745 = cen ? auto_wait_t1 : auto_wait_t2;
  assign n1746 = cen ? n1729 : intcycle;
  assign n1747 = cen ? n1730 : nmicycle;
  assign n1748 = n1500 ? n1513 : n1735;
  assign n1749 = n1500 ? n1502 : n1736;
  assign n1750 = n1500 ? n1501 : n1737;
  assign n1751 = n1500 ? n1508 : n1738;
  assign n1752 = n1500 ? n1509 : n1739;
  assign n1753 = n1500 ? n1504 : n1740;
  assign n1754 = n1500 ? n1505 : n1741;
  assign n1755 = n1500 ? n1503 : n1742;
  assign n1756 = n1500 ? n1510 : n1743;
  assign n1757 = n1500 ? n1511 : n1744;
  assign n1758 = n1500 ? n1512 : n1745;
  assign n1759 = n1500 ? n1507 : n1746;
  assign n1760 = n1500 ? n1506 : n1747;
  assign n1779 = {regs_n1323, regs_n1324};
  assign n1780 = {regs_n1325, regs_n1326};
  assign n1781 = {regs_n1327, regs_n1328};
  assign n1782 = {regs_n1329, ireg_savestate_t80_1__bus_dout, ireg_savestate_t80_2__bus_dout, ireg_savestate_t80_3__bus_dout, ireg_savestate_t80_4__bus_dout};
  assign n1783 = {istatus, xy_state, iset, ir, tmpaddr, n1789, pc};
  assign n1784 = {mcycles, r, i, fp, ap, acc, n1790};
  assign n1785 = {n1787, auto_wait_t2, auto_wait_t1, no_btr, inte_ff2, inte_ff1, intcycle, nmicycle, busack, halt_ff, pre_xy_f_m, tstate, mcycle, xy_ind, preservec_r, save_alu_r, alu_op_r, z16_r, btr_r, arith16_r, f, read_to_reg_r, sp};
  assign n1786 = {oldnmi_n, nmi_s, int_s, busreq_s, n1788, busb, busa, incdecz, regaddrc, regaddrb_r, 3'b000, regaddra_r, 3'b000, regbusa_r};
  always @(posedge clk_n)
    n1787 <= n1748;
  always @(posedge clk_n)
    n1788 <= n1462;
  always @(posedge clk_n)
    n1789 <= n977;
  always @(posedge clk_n)
    n1790 <= n978;
  always @(posedge clk_n)
    n1791 <= n979;
  always @(posedge clk_n)
    n1792 <= n980;
  always @(posedge clk_n)
    n1793 <= n981;
  always @(posedge clk_n)
    n1794 <= n982;
  always @(posedge clk_n)
    n1795 <= n983;
  always @(posedge clk_n)
    n1796 <= n984;
  always @(posedge clk_n)
    n1797 <= n985;
  always @(posedge clk_n)
    n1798 <= n986;
  always @(posedge clk_n)
    n1799 <= n1113;
  always @(posedge clk_n)
    n1800 <= n1114;
  always @(posedge clk_n)
    n1801 <= n1115;
  always @(posedge clk_n)
    n1802 <= n988;
  always @(posedge clk_n)
    n1803 <= n989;
  always @(posedge clk_n)
    n1804 <= n990;
  always @(posedge clk_n)
    n1805 <= n991;
  always @(posedge clk_n)
    n1806 <= n1116;
  always @(posedge clk_n)
    n1807 <= n1749;
  always @(posedge clk_n)
    n1808 <= n1750;
  always @(posedge clk_n)
    n1809 <= n1751;
  always @(posedge clk_n)
    n1810 <= n1752;
  always @(posedge clk_n)
    n1811 <= n1753;
  always @(posedge clk_n)
    n1812 <= n1488;
  always @(posedge clk_n)
    n1813 <= n1754;
  always @(posedge clk_n)
    n1814 <= n1489;
  always @(posedge clk_n)
    n1815 <= n1490;
  always @(posedge clk_n)
    n1816 <= n1491;
  always @(posedge clk_n)
    n1817 <= n992;
  always @(posedge clk_n)
    n1818 <= n993;
  always @(posedge clk_n)
    n1819 <= n1755;
  always @(posedge clk_n)
    n1820 <= n994;
  always @(posedge clk_n)
    n1821 <= n1756;
  always @(posedge clk_n)
    n1822 <= n995;
  always @(posedge clk_n)
    n1823 <= n1757;
  always @(posedge clk_n)
    n1824 <= n1758;
  always @(posedge clk_n)
    n1825 <= n1117;
  always @(posedge clk_n)
    n1826 <= n1439;
  always @(posedge clk_n)
    n1827 <= n1440;
  always @(posedge clk_n)
    n1828 <= n996;
  always @(posedge clk_n)
    n1829 <= n997;
  always @(posedge clk_n)
    n1830 <= n998;
  always @(posedge clk_n)
    n1831 <= n999;
  always @(posedge clk_n)
    n1832 <= n1000;
  always @(posedge clk_n)
    n1833 <= n1001;
  always @(posedge clk_n)
    n1834 <= n1002;
  always @(posedge clk_n)
    n1835 <= n1759;
  always @(posedge clk_n)
    n1836 <= n1760;
endmodule
