// Derived from MiSTer NES T65(b), GHDL 6.0.0 conversion to Verilog-2001.
// Original notices, upstream revision and limitations in ORIGINS.txt.
// Copyright (c) 2002...2015
//               Daniel Wallner (jesus <at> opencores <dot> org)
//               Mike Johnson   (mikej <at> fpgaarcade <dot> com)
//               Wolfgang Scherr (WoS <at> pin4 <dot> at>
//               Morten Leikvoll ()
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

module T65
  (input  [1:0] mode,
   input  BCD_en,
   input  res_n,
   input  pwr_n,
   input  enable,
   input  clk,
   input  rdy,
   input  Abort_n,
   input  IRQ_n,
   input  NMI_n,
   input  SO_n,
   output R_W_n,
   output Sync,
   output EF,
   output MF,
   output XF,
   output ML_n,
   output VP_n,
   output VDA,
   output VPA,
   output [23:0] A,
   input  [7:0] DI,
   output [7:0] DO,
   output [63:0] Regs,
   output [47:0] DEBUG, // {I,A,X,Y,S,P}
   output NMI_ack,
   output Instrnew,
   input  [63:0] SaveStateBus_Din,
   input  [9:0] SaveStateBus_Adr,
   input  SaveStateBus_wren,
   input  SaveStateBus_rst,
   input  SaveStateBus_load,
   output [63:0] SaveStateBus_Dout);
  wire [7:0] n13;
  wire [7:0] n14;
  wire [7:0] n15;
  wire [7:0] n16;
  wire [7:0] n17;
  wire [7:0] n18;
  wire [15:0] abc;
  wire [15:0] x;
  wire [15:0] y;
  wire [7:0] p;
  wire [7:0] ad;
  wire [7:0] dl;
  wire [7:0] pwithb;
  wire [7:0] bah;
  wire [8:0] bal;
  wire [7:0] pbr;
  wire [7:0] dbr;
  wire [15:0] pc;
  wire [15:0] s;
  wire ef_i;
  wire mf_i;
  wire xf_i;
  wire [7:0] ir;
  wire [2:0] mcycle;
  wire [7:0] do_r;
  wire [1:0] mode_r;
  wire bcd_en_r;
  wire [4:0] alu_op_r;
  wire [3:0] write_data_r;
  wire [1:0] set_addr_to_r;
  wire [8:0] pcadder;
  wire rstcycle;
  wire irqcycle;
  wire nmicycle;
  wire so_n_o;
  wire irq_n_o;
  wire nmi_n_o;
  wire nmiact;
  wire break_flag;
  wire [7:0] busa;
  wire [7:0] busa_r;
  wire [7:0] busb;
  wire [7:0] busb_r;
  wire [7:0] alu_q;
  wire [7:0] p_out;
  wire [2:0] lcycle;
  wire [4:0] alu_op;
  wire [3:0] set_busa_to;
  wire [1:0] set_addr_to;
  wire [3:0] write_data;
  wire [1:0] jump;
  wire [1:0] baadd;
  wire [1:0] baquirk;
  wire breakatna;
  wire adadd;
  wire addy;
  wire pcadd;
  wire inc_s;
  wire dec_s;
  wire lda;
  wire ldp;
  wire ldx;
  wire ldy;
  wire lds;
  wire lddi;
  wire ldalu;
  wire ldad;
  wire ldbal;
  wire ldbah;
  wire savep;
  wire write;
  wire res_n_i;
  wire res_n_d;
  wire rdy_mod;
  wire really_rdy;
  wire wrn_i;
  wire nmi_entered;
  wire [63:0] reg_wired_or_0;
  wire [63:0] reg_wired_or_1;
  wire [63:0] reg_wired_or_2;
  wire [63:0] ss_1;
  wire [63:0] ss_1_back;
  wire [63:0] ss_2;
  wire [63:0] ss_2_back;
  wire [63:0] ss_3;
  wire [63:0] ss_3_back;
  wire [63:0] n31;
  wire [63:0] n32;
  wire n33;
  wire n34;
  wire n37;
  wire n38;
  wire [1:0] n41;
  wire n43;
  wire [1:0] n44;
  wire n46;
  wire n47;
  wire [1:0] n48;
  wire n50;
  wire n51;
  wire n52;
  wire n56;
  wire n58;
  wire n59;
  wire n60;
  wire n61;
  wire n65;
  wire n66;
  wire n69;
  wire n70;
  wire n71;
  wire [7:0] n73;
  wire [7:0] n74;
  wire [7:0] n75;
  wire [7:0] n76;
  wire [31:0] n77;
  wire [39:0] n78;
  wire [7:0] n79;
  wire [47:0] n80;
  wire [7:0] n81;
  wire [55:0] n82;
  wire [7:0] n83;
  wire [63:0] n84;
  wire n115;
  wire [7:0] n126;
  wire [3:0] n129;
  wire n137;
  wire n138;
  wire [15:0] n139;
  wire [7:0] n140;
  wire [7:0] n141;
  wire [7:0] n142;
  wire [1:0] n143;
  wire n144;
  wire [3:0] n145;
  wire [4:0] n147;
  wire [3:0] n148;
  wire [1:0] n150;
  wire n152;
  wire n153;
  wire n154;
  wire n155;
  wire [7:0] n157;
  wire n158;
  wire n160;
  wire n162;
  wire n164;
  wire n165;
  wire n167;
  wire n169;
  wire n170;
  wire n171;
  wire n172;
  wire n173;
  wire n175;
  wire n177;
  wire n178;
  wire n179;
  wire n181;
  wire n182;
  wire n183;
  wire n184;
  wire [15:0] n186;
  wire [15:0] n187;
  wire n188;
  wire [7:0] n190;
  wire [7:0] n191;
  wire [7:0] n192;
  wire n193;
  wire n195;
  wire [7:0] n196;
  wire [1:0] n197;
  wire n198;
  wire [1:0] n200;
  wire [15:0] n202;
  wire [7:0] n203;
  wire [15:0] n204;
  wire [15:0] n205;
  wire n206;
  wire n208;
  wire n209;
  wire n210;
  wire [15:0] n212;
  wire [15:0] n213;
  wire n215;
  wire n217;
  wire n218;
  wire n219;
  wire n220;
  wire n221;
  wire n222;
  wire [15:0] n224;
  wire [15:0] n225;
  wire [15:0] n227;
  wire n229;
  wire [15:0] n230;
  wire n232;
  wire n233;
  wire n234;
  wire n235;
  wire [7:0] n236;
  wire [7:0] n238;
  wire [7:0] n239;
  wire [7:0] n241;
  wire [7:0] n242;
  wire [7:0] n243;
  wire [7:0] n244;
  wire [7:0] n245;
  wire n247;
  wire [2:0] n248;
  wire [7:0] n249;
  wire [7:0] n250;
  wire [7:0] n251;
  reg [7:0] n252;
  wire [7:0] n253;
  wire [7:0] n254;
  wire [7:0] n255;
  reg [7:0] n256;
  wire [7:0] n259;
  wire [7:0] n261;
  wire [15:0] n262;
  wire [15:0] n263;
  wire [15:0] n264;
  wire n266;
  wire n268;
  wire n270;
  wire n271;
  wire n272;
  wire n273;
  wire [4:0] n274;
  wire [3:0] n275;
  wire [1:0] n276;
  wire n277;
  wire n278;
  wire n279;
  wire n280;
  wire n281;
  wire n282;
  wire n283;
  wire n284;
  wire n285;
  wire n286;
  wire n287;
  wire n288;
  wire n289;
  wire n290;
  wire n291;
  wire n292;
  wire [7:0] n293;
  wire [7:0] n294;
  wire [15:0] n295;
  wire [15:0] n296;
  wire [15:0] n297;
  wire n298;
  wire n299;
  wire n300;
  wire [7:0] n301;
  wire [1:0] n302;
  wire n303;
  wire [4:0] n304;
  wire [3:0] n305;
  wire [1:0] n306;
  wire n307;
  wire n308;
  wire [7:0] n309;
  wire [7:0] n310;
  wire [15:0] n311;
  wire [15:0] n312;
  wire n313;
  wire n314;
  wire n315;
  wire [7:0] n316;
  wire [1:0] n317;
  wire n318;
  wire [4:0] n319;
  wire [3:0] n320;
  wire [1:0] n321;
  wire n322;
  wire n323;
  wire [7:0] n324;
  wire [7:0] n325;
  wire [15:0] n326;
  wire [15:0] n328;
  wire n329;
  wire n330;
  wire n331;
  wire [7:0] n332;
  wire [1:0] n333;
  wire n334;
  wire [4:0] n335;
  wire [3:0] n336;
  wire [1:0] n337;
  wire n338;
  wire n339;
  wire [7:0] n356;
  wire [8:0] n357;
  wire n358;
  wire [8:0] n359;
  wire [8:0] n360;
  wire [8:0] n361;
  wire [7:0] n362;
  wire [8:0] n364;
  wire [7:0] n365;
  wire [7:0] n366;
  wire [7:0] n367;
  wire n372;
  wire [7:0] n373;
  wire [7:0] n374;
  wire [7:0] n375;
  wire [7:0] n376;
  wire n377;
  wire n378;
  wire n381;
  wire [7:0] n382;
  wire [7:0] n383;
  wire [7:0] n384;
  wire [7:0] n385;
  wire [7:0] n386;
  wire [7:0] n387;
  wire n388;
  wire n389;
  wire [7:0] n390;
  wire n392;
  wire n394;
  wire n396;
  wire n397;
  wire [7:0] n398;
  wire [7:0] n399;
  wire [4:0] n400;
  wire n402;
  wire [2:0] n403;
  wire n406;
  wire n409;
  wire n412;
  wire n415;
  wire n418;
  wire n421;
  wire n424;
  wire [6:0] n425;
  wire n426;
  reg n427;
  wire n428;
  reg n429;
  wire n430;
  reg n431;
  wire n432;
  reg n433;
  wire [1:0] n434;
  wire n435;
  wire n436;
  wire [1:0] n437;
  wire [1:0] n438;
  wire n439;
  wire n440;
  wire n443;
  wire n444;
  wire n449;
  wire n451;
  wire n452;
  wire n453;
  wire n454;
  wire n456;
  wire n457;
  wire n458;
  wire n461;
  wire n463;
  wire [1:0] n464;
  wire [1:0] n465;
  wire [1:0] n466;
  wire [7:0] n468;
  wire n470;
  wire n472;
  wire n474;
  wire [7:0] n475;
  wire [4:0] n478;
  wire n480;
  wire n482;
  wire n483;
  wire n484;
  wire n485;
  wire n486;
  wire [4:0] n487;
  wire n489;
  wire n491;
  wire n492;
  wire n493;
  wire n495;
  wire n497;
  wire n499;
  wire n500;
  wire n501;
  wire n502;
  wire [7:0] n504;
  wire [7:0] n505;
  wire [7:0] n506;
  wire [7:0] n507;
  wire n509;
  wire n510;
  wire [7:0] n513;
  wire [7:0] n515;
  wire [7:0] n516;
  wire [7:0] n518;
  wire [7:0] n520;
  wire [7:0] n521;
  wire [7:0] n523;
  wire [7:0] n525;
  wire [7:0] n526;
  wire [7:0] n528;
  wire n530;
  wire n531;
  wire n533;
  wire n534;
  wire n536;
  wire n537;
  wire n538;
  wire [5:0] n539;
  wire [15:0] n540;
  wire [15:0] n542;
  wire [15:0] n544;
  wire [7:0] n546;
  wire n557;
  wire [7:0] n558;
  wire [7:0] n559;
  wire [7:0] n560;
  wire [7:0] n561;
  wire [8:0] n562;
  wire [7:0] n563;
  wire [7:0] n564;
  wire n565;
  wire n567;
  wire n569;
  wire n570;
  wire [7:0] n572;
  wire [7:0] n573;
  wire [7:0] n575;
  wire [8:0] n577;
  wire n579;
  wire [7:0] n580;
  wire [8:0] n581;
  wire [8:0] n582;
  wire [8:0] n583;
  wire n585;
  wire n586;
  wire [7:0] n588;
  wire n590;
  wire [7:0] n592;
  wire [7:0] n593;
  wire n595;
  wire n597;
  wire [2:0] n598;
  reg [7:0] n599;
  wire [7:0] n600;
  wire n602;
  wire [2:0] n603;
  reg [7:0] n604;
  reg [7:0] n605;
  reg [8:0] n606;
  wire [7:0] n607;
  wire [7:0] n608;
  wire [7:0] n609;
  wire [7:0] n610;
  wire [7:0] n611;
  wire [7:0] n612;
  wire n614;
  wire n617;
  wire n618;
  wire n619;
  wire n620;
  wire n623;
  wire n626;
  wire [2:0] n628;
  wire n630;
  wire [2:0] n631;
  localparam [8:0] n632 = 9'b111111111;
  wire [5:0] n633;
  wire n635;
  wire n637;
  wire n639;
  wire n640;
  wire [1:0] n641;
  wire [7:0] n643;
  wire [8:0] n644;
  wire [8:0] n645;
  wire n647;
  wire [7:0] n649;
  wire [7:0] n650;
  wire [7:0] n651;
  wire [7:0] n652;
  wire [7:0] n653;
  wire n654;
  wire [7:0] n655;
  wire [7:0] n656;
  wire [7:0] n657;
  wire [7:0] n658;
  wire [8:0] n659;
  wire [8:0] n660;
  wire [7:0] n661;
  wire [7:0] n662;
  wire n663;
  wire n664;
  wire n665;
  wire n666;
  wire n667;
  wire n668;
  wire n669;
  wire n670;
  wire n671;
  wire n672;
  wire [7:0] n673;
  wire [7:0] n674;
  wire [7:0] n675;
  wire [8:0] n676;
  wire [7:0] n677;
  wire [7:0] n678;
  wire [7:0] n679;
  wire n680;
  wire [7:0] n681;
  wire [7:0] n682;
  wire [7:0] n683;
  wire [8:0] n684;
  wire [7:0] n685;
  wire [7:0] n686;
  wire [7:0] n687;
  wire n688;
  wire n698;
  wire n699;
  wire n700;
  wire n701;
  wire n702;
  wire n703;
  wire n704;
  wire n706;
  wire [7:0] n707;
  wire n709;
  wire [7:0] n710;
  wire n712;
  wire [7:0] n713;
  wire n715;
  wire [7:0] n716;
  wire n718;
  wire n720;
  wire [7:0] n721;
  wire [7:0] n722;
  wire n724;
  wire [7:0] n725;
  wire [7:0] n727;
  wire [7:0] n728;
  wire n730;
  wire [7:0] n731;
  wire [7:0] n733;
  wire [7:0] n734;
  wire [7:0] n735;
  wire [7:0] n736;
  wire n738;
  wire [7:0] n739;
  wire [7:0] n740;
  wire [7:0] n741;
  wire n743;
  wire n746;
  wire [10:0] n747;
  reg [7:0] n749;
  wire [7:0] n750;
  wire [23:0] n752;
  wire n754;
  wire [15:0] n756;
  wire [23:0] n757;
  wire n759;
  wire [15:0] n761;
  wire [7:0] n762;
  wire [23:0] n763;
  wire n765;
  wire [7:0] n766;
  wire [15:0] n767;
  wire [7:0] n768;
  wire [23:0] n769;
  wire n771;
  wire [3:0] n772;
  reg [23:0] n774;
  wire [7:0] n776;
  wire n777;
  wire [7:0] n778;
  wire n780;
  wire [7:0] n781;
  wire n783;
  wire [7:0] n784;
  wire n786;
  wire [7:0] n787;
  wire n789;
  wire [7:0] n790;
  wire n792;
  wire n794;
  wire [7:0] n795;
  wire n797;
  wire [7:0] n798;
  wire n800;
  wire [7:0] n801;
  wire [7:0] n802;
  wire [7:0] n803;
  wire n805;
  wire [7:0] n806;
  wire [7:0] n807;
  wire [7:0] n808;
  wire [7:0] n809;
  wire n811;
  wire [7:0] n812;
  wire [7:0] n813;
  wire n815;
  wire [7:0] n816;
  wire [7:0] n817;
  wire n819;
  wire n822;
  wire [12:0] n823;
  reg [7:0] n825;
  wire n828;
  wire n829;
  wire n830;
  wire n831;
  wire n836;
  wire [2:0] n837;
  wire n838;
  wire n839;
  wire n840;
  wire n841;
  wire n842;
  wire n843;
  wire n845;
  wire n846;
  wire n847;
  wire n848;
  wire n849;
  wire n850;
  wire n853;
  wire n855;
  wire n859;
  wire n862;
  wire n864;
  wire [2:0] n866;
  wire [2:0] n867;
  wire [2:0] n869;
  wire n871;
  wire n872;
  wire n873;
  wire n874;
  wire [2:0] n875;
  wire n876;
  wire n877;
  wire n878;
  wire n879;
  wire n880;
  wire [4:0] n881;
  wire n883;
  wire n885;
  wire n886;
  wire n887;
  wire n888;
  wire n890;
  wire n892;
  wire n893;
  wire n894;
  wire n895;
  wire n896;
  wire n897;
  wire [2:0] n898;
  wire n899;
  wire n900;
  wire n901;
  wire n902;
  wire [63:0] n909;
  wire [63:0] n910;
  wire [63:0] n911;
  wire [47:0] n912;
  reg [15:0] n913;
  reg [15:0] n914;
  reg [15:0] n915;
  reg [7:0] n916;
  reg [7:0] n917;
  reg [7:0] n918;
  reg [7:0] n919;
  reg [8:0] n920;
  reg [7:0] n921;
  reg [7:0] n922;
  reg [15:0] n923;
  reg [15:0] n924;
  reg n925;
  reg n926;
  reg n927;
  reg [7:0] n928;
  reg [2:0] n929;
  reg [1:0] n930;
  reg n931;
  reg [4:0] n932;
  reg [3:0] n933;
  reg [1:0] n934;
  reg n935;
  reg n936;
  reg n937;
  reg n938;
  reg n939;
  reg n940;
  reg n941;
  reg [7:0] n942;
  reg [7:0] n943;
  reg [7:0] n944;
  wire n945;
  reg n946;
  wire n947;
  reg n948;
  reg n949;
  reg n950;
  reg n951;
  assign R_W_n = wrn_i;
  assign Sync = n38;
  assign EF = ef_i;
  assign MF = mf_i;
  assign XF = xf_i;
  assign ML_n = n52;
  assign VP_n = n61;
  assign VDA = n66;
  assign VPA = n71;
  assign A = n774;
  assign DO = do_r;
  assign Regs = n84;
  assign DEBUG[47:40] = n13;
  assign DEBUG[39:32] = n14;
  assign DEBUG[31:24] = n15;
  assign DEBUG[23:16] = n16;
  assign DEBUG[15:8] = n17;
  assign DEBUG[7:0] = n18;
  assign NMI_ack = nmiact;
  assign Instrnew = n831;
  assign SaveStateBus_Dout = n32;
  assign n13 = n912[7:0];
  assign n14 = n912[15:8];
  assign n15 = n912[23:16];
  assign n16 = n912[31:24];
  assign n17 = n912[39:32];
  assign n18 = n912[47:40];
  // T65 L180
  assign abc = n913;
  // T65 L180
  assign x = n914;
  // T65 L180
  assign y = n915;
  // T65 L181
  assign p = n916;
  // T65 L181
  assign ad = n917;
  // T65 L181
  assign dl = n918;
  // T65 L182
  assign pwithb = n778;
  // T65 L183
  assign bah = n919;
  // T65 L184
  assign bal = n920;
  // T65 L185
  assign pbr = n921;
  // T65 L186
  assign dbr = n922;
  // T65 L187
  assign pc = n923;
  // T65 L188
  assign s = n924;
  // T65 L189
  assign ef_i = n925;
  // T65 L190
  assign mf_i = n926;
  // T65 L191
  assign xf_i = n927;
  // T65 L193
  assign ir = n928;
  // T65 L194
  assign mcycle = n929;
  // T65 L196
  assign do_r = n825;
  // T65 L198
  assign mode_r = n930;
  // T65 L199
  assign bcd_en_r = n931;
  // T65 L200
  assign alu_op_r = n932;
  // T65 L201
  assign write_data_r = n933;
  // T65 L202
  assign set_addr_to_r = n934;
  // T65 L203
  assign pcadder = n361;
  // T65 L205
  assign rstcycle = n935;
  // T65 L206
  assign irqcycle = n936;
  // T65 L207
  assign nmicycle = n937;
  // T65 L209
  assign so_n_o = n938;
  // T65 L210
  assign irq_n_o = n939;
  // T65 L211
  assign nmi_n_o = n940;
  // T65 L212
  assign nmiact = n941;
  // T65 L214
  assign break_flag = n704;
  // T65 L217
  assign busa = n749;
  // T65 L218
  assign busa_r = n942;
  // T65 L219
  assign busb = n943;
  // T65 L220
  assign busb_r = n944;
  // T65 L252
  assign res_n_i = n946;
  // T65 L253
  assign res_n_d = n948;
  // T65 L255
  assign rdy_mod = n949;
  // T65 L256
  assign really_rdy = n34;
  // T65 L257
  assign wrn_i = n950;
  // T65 L259
  assign nmi_entered = n951;
  // T65 L267
  assign ss_1_back = n909;
  // T65 L269
  assign ss_2_back = n910;
  // T65 L271
  assign ss_3_back = n911;
  // T65 L275
  eReg_SavestateV #(10'd0, 64'hE064000000000000) state_0 (
    .clk(clk),
    .BUS_Din(SaveStateBus_Din),
    .BUS_Adr(SaveStateBus_Adr),
    .BUS_wren(SaveStateBus_wren),
    .BUS_rst(SaveStateBus_rst),
    .Din(ss_1_back),
    .BUS_Dout(reg_wired_or_0),
    .Dout(ss_1));
  // T65 L276
  eReg_SavestateV #(10'd1, 64'h0000012000000001) state_1 (
    .clk(clk),
    .BUS_Din(SaveStateBus_Din),
    .BUS_Adr(SaveStateBus_Adr),
    .BUS_wren(SaveStateBus_wren),
    .BUS_rst(SaveStateBus_rst),
    .Din(ss_2_back),
    .BUS_Dout(reg_wired_or_1),
    .Dout(ss_2));
  // T65 L277
  eReg_SavestateV #(10'd2, 64'h0000000000000000) state_2 (
    .clk(clk),
    .BUS_Din(SaveStateBus_Din),
    .BUS_Adr(SaveStateBus_Adr),
    .BUS_wren(SaveStateBus_wren),
    .BUS_rst(SaveStateBus_rst),
    .Din(ss_3_back),
    .BUS_Dout(reg_wired_or_2),
    .Dout(ss_3));
  // T65 L278
  assign n31 = reg_wired_or_0 | reg_wired_or_1;
  // T65 L278
  assign n32 = n31 | reg_wired_or_2;
  // T65 L284
  assign n33 = ~wrn_i;
  // T65 L284
  assign n34 = rdy | n33;
  // T65 L285
  assign n37 = mcycle == 3'b000;
  // T65 L285
  assign n38 = n37 ? 1'b1 : 1'b0;
  assign n41 = ir[7:6];
  // T65 L290
  assign n43 = n41 != 2'b10;
  assign n44 = ir[2:1];
  // T65 L290
  assign n46 = n44 == 2'b11;
  // T65 L290
  assign n47 = n46 & n43;
  assign n48 = mcycle[2:1];
  // T65 L290
  assign n50 = n48 != 2'b00;
  // T65 L290
  assign n51 = n50 & n47;
  // T65 L290
  assign n52 = n51 ? 1'b0 : 1'b1;
  // T65 L291
  assign n56 = mcycle == 3'b101;
  // T65 L291
  assign n58 = mcycle == 3'b110;
  // T65 L291
  assign n59 = n56 | n58;
  // T65 L291
  assign n60 = n59 & irqcycle;
  // T65 L291
  assign n61 = n60 ? 1'b0 : 1'b1;
  // T65 L292
  assign n65 = set_addr_to_r != 2'b00;
  // T65 L292
  assign n66 = n65 ? 1'b1 : 1'b0;
  assign n69 = jump[1];
  // T65 L293
  assign n70 = ~n69;
  // T65 L293
  assign n71 = n70 ? 1'b1 : 1'b0;
  assign n73 = abc[7:0];
  assign n74 = x[7:0];
  assign n75 = y[7:0];
  assign n76 = s[7:0];
  // T65 L303
  assign n77 = {pc, s};
  // T65 L303
  assign n78 = {n77, p};
  assign n79 = y[7:0];
  // T65 L303
  assign n80 = {n78, n79};
  assign n81 = x[7:0];
  // T65 L303
  assign n82 = {n80, n81};
  assign n83 = abc[7:0];
  // T65 L303
  assign n84 = {n82, n83};
  // T65 L305
  T65_MCode mcode (
    .mode(mode_r),
    .bcd_en(bcd_en_r),
    .ir(ir),
    .mcycle(mcycle),
    .p(p),
    .rdy_mod(rdy_mod),
    .lcycle(lcycle),
    .alu_op(alu_op),
    .set_busa_to(set_busa_to),
    .set_addr_to(set_addr_to),
    .write_data(write_data),
    .jump(jump),
    .baadd(baadd),
    .baquirk(baquirk),
    .breakatna(breakatna),
    .adadd(adadd),
    .addy(addy),
    .pcadd(pcadd),
    .inc_s(inc_s),
    .dec_s(dec_s),
    .lda(lda),
    .ldp(ldp),
    .ldx(ldx),
    .ldy(ldy),
    .lds(lds),
    .lddi(lddi),
    .ldalu(ldalu),
    .ldad(ldad),
    .ldbal(ldbal),
    .ldbah(ldbah),
    .savep(savep),
    .write(write));
  // T65 L343
  T65_ALU alu (
    .mode(mode_r),
    .bcd_en(bcd_en_r),
    .op(alu_op_r),
    .busa(busa_r),
    .busb(busb),
    .p_in(p),
    .p_out(p_out),
    .q(alu_q));
  // T65 L359
  assign n115 = ~res_n;
  assign n126 = s[7:0];
  assign n129 = alu_op_r[3:0];  // trunc
  // T65 L388
  assign n137 = ~pwr_n;
  // T65 L390
  assign n138 = ~res_n_i;
  assign n139 = ss_1[15:0];
  assign n140 = ss_1[23:16];
  assign n141 = ss_1[39:32];
  assign n142 = ss_1[47:40];
  assign n143 = ss_1[49:48];
  assign n144 = ss_1[50];
  assign n145 = ss_1[54:51];
  // T65 L397
  assign n147 = {1'b0, n145};  // uext
  assign n148 = ss_1[58:55];
  assign n150 = ss_1[60:59];
  assign n152 = ss_1[61];
  assign n153 = ss_1[62];
  assign n154 = ss_1[63];
  assign n155 = ss_2[0];
  assign n157 = ss_1[31:24];
  assign n158 = ss_2[1];
  // T65 L412
  assign n160 = mcycle == 3'b000;
  // T65 L414
  assign n162 = mcycle == 3'b011;
  // T65 L414
  assign n164 = ir != 8'b10010011;
  // T65 L414
  assign n165 = n164 & n162;
  // T65 L414
  assign n167 = mcycle == 3'b100;
  // T65 L414
  assign n169 = ir == 8'b10010011;
  // T65 L414
  assign n170 = n169 & n167;
  // T65 L414
  assign n171 = n165 | n170;
  // T65 L414
  assign n172 = ~rdy;
  // T65 L414
  assign n173 = n172 & n171;
  // T65 L414
  assign n175 = n173 ? 1'b1 : rdy_mod;
  // T65 L412
  assign n177 = n160 ? 1'b0 : n175;
  // T65 L419
  assign n178 = ~write;
  // T65 L419
  assign n179 = n178 | rstcycle;
  // T65 L427
  assign n181 = mcycle == 3'b000;
  // T65 L431
  assign n182 = ~irqcycle;
  // T65 L431
  assign n183 = ~nmicycle;
  // T65 L431
  assign n184 = n183 & n182;
  // T65 L432
  assign n186 = pc + 16'b0000000000000001;
  // T65 L427
  assign n187 = n193 ? n186 : pc;
  // T65 L435
  assign n188 = irqcycle | nmicycle;
  // T65 L435
  assign n190 = n188 ? 8'b00000000 : DI;
  assign n191 = s[7:0];
  // T65 L427
  assign n192 = n195 ? alu_q : n191;
  // T65 L427
  assign n193 = n184 & n181;
  // T65 L427
  assign n195 = lds & n181;
  // T65 L410
  assign n196 = n285 ? n190 : ir;
  // T65 L410
  assign n197 = n286 ? mode : mode_r;
  // T65 L410
  assign n198 = n287 ? BCD_en : bcd_en_r;
  // T65 L448
  assign n200 = break_flag ? 2'b00 : set_addr_to;
  // T65 L455
  assign n202 = s + 16'b0000000000000001;
  assign n203 = s[15:8];
  // T65 L188
  assign n204 = {n203, n192};
  // T65 L454
  assign n205 = inc_s ? n202 : n204;
  // T65 L457
  assign n206 = ~rstcycle;
  // T65 L457
  assign n208 = mode == 2'b00;
  // T65 L457
  assign n209 = n206 | n208;
  // T65 L457
  assign n210 = n209 & dec_s;
  // T65 L458
  assign n212 = s - 16'b0000000000000001;
  // T65 L457
  assign n213 = n210 ? n212 : n205;
  // T65 L461
  assign n215 = ir == 8'b00000000;
  // T65 L461
  assign n217 = mcycle == 3'b001;
  // T65 L461
  assign n218 = n217 & n215;
  // T65 L461
  assign n219 = ~irqcycle;
  // T65 L461
  assign n220 = n219 & n218;
  // T65 L461
  assign n221 = ~nmicycle;
  // T65 L461
  assign n222 = n221 & n220;
  // T65 L462
  assign n224 = pc + 16'b0000000000000001;
  // T65 L461
  assign n225 = n222 ? n224 : n187;
  // T65 L469
  assign n227 = pc + 16'b0000000000000001;
  // T65 L468
  assign n229 = jump == 2'b01;
  // T65 L471
  assign n230 = {DI, dl};
  // T65 L470
  assign n232 = jump == 2'b10;
  assign n233 = pcadder[8];
  assign n234 = dl[7];
  // T65 L474
  assign n235 = ~n234;
  assign n236 = pc[15:8];
  // T65 L475
  assign n238 = n236 + 8'b00000001;
  assign n239 = pc[15:8];
  // T65 L477
  assign n241 = n239 - 8'b00000001;
  // T65 L474
  assign n242 = n235 ? n238 : n241;
  assign n243 = n225[15:8];
  // T65 L473
  assign n244 = n233 ? n242 : n243;
  assign n245 = pcadder[7:0];
  // T65 L472
  assign n247 = jump == 2'b11;
  // T65 L467
  assign n248 = {n247, n232, n229};
  assign n249 = n227[7:0];
  assign n250 = n230[7:0];
  assign n251 = n225[7:0];
  // T65 L467
  always @*
    case (n248)
      3'b100: n252 = n245;
      3'b010: n252 = n250;
      3'b001: n252 = n249;
      default: n252 = n251;
    endcase
  assign n253 = n227[15:8];
  assign n254 = n230[15:8];
  assign n255 = n225[15:8];
  // T65 L467
  always @*
    case (n248)
      3'b100: n256 = n244;
      3'b010: n256 = n254;
      3'b001: n256 = n253;
      default: n256 = n255;
    endcase
  // T65 L410
  assign n259 = n278 ? 8'b11111111 : pbr;
  // T65 L410
  assign n261 = n279 ? 8'b11111111 : dbr;
  // T65 L418
  assign n262 = {n256, n252};
  // T65 L410
  assign n263 = n280 ? n262 : pc;
  // T65 L410
  assign n264 = n281 ? n213 : s;
  // T65 L410
  assign n266 = n282 ? 1'b0 : ef_i;
  // T65 L410
  assign n268 = n283 ? 1'b0 : mf_i;
  // T65 L410
  assign n270 = n284 ? 1'b0 : xf_i;
  // T65 L418
  assign n271 = n181 & really_rdy;
  // T65 L418
  assign n272 = n181 & really_rdy;
  // T65 L418
  assign n273 = n181 & really_rdy;
  // T65 L410
  assign n274 = n288 ? alu_op : alu_op_r;
  // T65 L410
  assign n275 = n289 ? write_data : write_data_r;
  // T65 L410
  assign n276 = n290 ? n200 : set_addr_to_r;
  // T65 L410
  assign n277 = n292 ? n179 : wrn_i;
  // T65 L410
  assign n278 = really_rdy & enable;
  // T65 L410
  assign n279 = really_rdy & enable;
  // T65 L410
  assign n280 = really_rdy & enable;
  // T65 L410
  assign n281 = really_rdy & enable;
  // T65 L410
  assign n282 = really_rdy & enable;
  // T65 L410
  assign n283 = really_rdy & enable;
  // T65 L410
  assign n284 = really_rdy & enable;
  // T65 L410
  assign n285 = n271 & enable;
  // T65 L410
  assign n286 = n272 & enable;
  // T65 L410
  assign n287 = n273 & enable;
  // T65 L410
  assign n288 = really_rdy & enable;
  // T65 L410
  assign n289 = really_rdy & enable;
  // T65 L410
  assign n290 = really_rdy & enable;
  // T65 L410
  assign n291 = enable ? n177 : rdy_mod;
  // T65 L410
  assign n292 = really_rdy & enable;
  // T65 L405
  assign n293 = SaveStateBus_load ? pbr : n259;
  // T65 L405
  assign n294 = SaveStateBus_load ? dbr : n261;
  // T65 L405
  assign n295 = SaveStateBus_load ? pc : n263;
  // T65 L405
  assign n296 = {8'b00000000, n157};
  // T65 L405
  assign n297 = SaveStateBus_load ? n296 : n264;
  // T65 L405
  assign n298 = SaveStateBus_load ? ef_i : n266;
  // T65 L405
  assign n299 = SaveStateBus_load ? mf_i : n268;
  // T65 L405
  assign n300 = SaveStateBus_load ? xf_i : n270;
  // T65 L405
  assign n301 = SaveStateBus_load ? ir : n196;
  // T65 L405
  assign n302 = SaveStateBus_load ? mode_r : n197;
  // T65 L405
  assign n303 = SaveStateBus_load ? bcd_en_r : n198;
  // T65 L405
  assign n304 = SaveStateBus_load ? alu_op_r : n274;
  // T65 L405
  assign n305 = SaveStateBus_load ? write_data_r : n275;
  // T65 L405
  assign n306 = SaveStateBus_load ? set_addr_to_r : n276;
  // T65 L405
  assign n307 = SaveStateBus_load ? n158 : n291;
  // T65 L405
  assign n308 = SaveStateBus_load ? wrn_i : n277;
  // T65 L390
  assign n309 = n138 ? n141 : n293;
  // T65 L390
  assign n310 = n138 ? n142 : n294;
  // T65 L390
  assign n311 = n138 ? n139 : n295;
  // T65 L390
  assign n312 = n138 ? s : n297;
  // T65 L390
  assign n313 = n138 ? n153 : n298;
  // T65 L390
  assign n314 = n138 ? n154 : n299;
  // T65 L390
  assign n315 = n138 ? n155 : n300;
  // T65 L390
  assign n316 = n138 ? n140 : n301;
  // T65 L390
  assign n317 = n138 ? n143 : n302;
  // T65 L390
  assign n318 = n138 ? n144 : n303;
  // T65 L390
  assign n319 = n138 ? n147 : n304;
  // T65 L390
  assign n320 = n138 ? n148 : n305;
  // T65 L390
  assign n321 = n138 ? n150 : n306;
  // T65 L390
  assign n322 = n138 ? rdy_mod : n307;
  // T65 L390
  assign n323 = n138 ? n152 : n308;
  // T65 L388
  assign n324 = n137 ? pbr : n309;
  // T65 L388
  assign n325 = n137 ? dbr : n310;
  // T65 L388
  assign n326 = n137 ? pc : n311;
  // T65 L388
  assign n328 = n137 ? 16'b0000000000000000 : n312;
  // T65 L388
  assign n329 = n137 ? ef_i : n313;
  // T65 L388
  assign n330 = n137 ? mf_i : n314;
  // T65 L388
  assign n331 = n137 ? xf_i : n315;
  // T65 L388
  assign n332 = n137 ? ir : n316;
  // T65 L388
  assign n333 = n137 ? mode_r : n317;
  // T65 L388
  assign n334 = n137 ? bcd_en_r : n318;
  // T65 L388
  assign n335 = n137 ? alu_op_r : n319;
  // T65 L388
  assign n336 = n137 ? write_data_r : n320;
  // T65 L388
  assign n337 = n137 ? set_addr_to_r : n321;
  // T65 L388
  assign n338 = n137 ? rdy_mod : n322;
  // T65 L388
  assign n339 = n137 ? wrn_i : n323;
  assign n356 = pc[7:0];
  // T65 L488
  assign n357 = {1'b0, n356};  // uext
  assign n358 = dl[7];
  // T65 L488
  assign n359 = {n358, dl};
  // T65 L488
  assign n360 = n357 + n359;
  // T65 L488
  assign n361 = pcadd ? n360 : n364;
  assign n362 = pc[7:0];
  // T65 L489
  assign n364 = {1'b0, n362};
  assign n365 = abc[7:0];
  assign n366 = x[7:0];
  assign n367 = y[7:0];
  // T65 L503
  assign n372 = ~pwr_n;
  assign n373 = ss_2[9:2];
  assign n374 = ss_2[17:10];
  assign n375 = ss_2[25:18];
  assign n376 = ss_2[33:26];
  assign n377 = ss_2[34];
  assign n378 = ss_2[35];
  // T65 L520
  assign n381 = mcycle == 3'b000;
  assign n382 = abc[7:0];
  // T65 L517
  assign n383 = n495 ? alu_q : n382;
  assign n384 = x[7:0];
  // T65 L517
  assign n385 = n497 ? alu_q : n384;
  assign n386 = y[7:0];
  // T65 L517
  assign n387 = n499 ? alu_q : n386;
  // T65 L530
  assign n388 = lda | ldx;
  // T65 L530
  assign n389 = n388 | ldy;
  // T65 L520
  assign n390 = n397 ? p_out : p;
  // T65 L520
  assign n392 = lda & n381;
  // T65 L520
  assign n394 = ldx & n381;
  // T65 L520
  assign n396 = ldy & n381;
  // T65 L520
  assign n397 = n389 & n381;
  // T65 L534
  assign n398 = savep ? p_out : n390;
  // T65 L537
  assign n399 = ldp ? alu_q : n398;
  assign n400 = ir[4:0];
  // T65 L540
  assign n402 = n400 == 5'b11000;
  assign n403 = ir[7:5];
  // T65 L542
  assign n406 = n403 == 3'b000;
  // T65 L544
  assign n409 = n403 == 3'b001;
  // T65 L546
  assign n412 = n403 == 3'b010;
  // T65 L548
  assign n415 = n403 == 3'b011;
  // T65 L550
  assign n418 = n403 == 3'b101;
  // T65 L552
  assign n421 = n403 == 3'b110;
  // T65 L554
  assign n424 = n403 == 3'b111;
  // T65 L541
  assign n425 = {n424, n421, n418, n415, n412, n409, n406};
  assign n426 = n399[0];
  // T65 L541
  always @*
    case (n425)
      7'b1000000: n427 = n426;
      7'b0100000: n427 = n426;
      7'b0010000: n427 = n426;
      7'b0001000: n427 = n426;
      7'b0000100: n427 = n426;
      7'b0000010: n427 = 1'b1;
      7'b0000001: n427 = 1'b0;
      default: n427 = n426;
    endcase
  assign n428 = n399[2];
  // T65 L541
  always @*
    case (n425)
      7'b1000000: n429 = n428;
      7'b0100000: n429 = n428;
      7'b0010000: n429 = n428;
      7'b0001000: n429 = 1'b1;
      7'b0000100: n429 = 1'b0;
      7'b0000010: n429 = n428;
      7'b0000001: n429 = n428;
      default: n429 = n428;
    endcase
  assign n430 = n399[3];
  // T65 L541
  always @*
    case (n425)
      7'b1000000: n431 = 1'b1;
      7'b0100000: n431 = 1'b0;
      7'b0010000: n431 = n430;
      7'b0001000: n431 = n430;
      7'b0000100: n431 = n430;
      7'b0000010: n431 = n430;
      7'b0000001: n431 = n430;
      default: n431 = n430;
    endcase
  assign n432 = n399[6];
  // T65 L541
  always @*
    case (n425)
      7'b1000000: n433 = n432;
      7'b0100000: n433 = n432;
      7'b0010000: n433 = 1'b0;
      7'b0001000: n433 = n432;
      7'b0000100: n433 = n432;
      7'b0000010: n433 = n432;
      7'b0000001: n433 = n432;
      default: n433 = n432;
    endcase
  // T65 L540
  assign n434 = {n431, n429};
  assign n435 = n399[0];
  // T65 L540
  assign n436 = n402 ? n427 : n435;
  assign n437 = n399[3:2];
  // T65 L540
  assign n438 = n402 ? n434 : n437;
  assign n439 = n399[6];
  // T65 L540
  assign n440 = n402 ? n433 : n439;
  assign n443 = n399[1];
  assign n444 = n399[7];
  // T65 L560
  assign n449 = ir == 8'b00000000;
  // T65 L560
  assign n451 = mcycle == 3'b100;
  // T65 L560
  assign n452 = n451 & n449;
  // T65 L560
  assign n453 = ~rstcycle;
  // T65 L560
  assign n454 = n453 & n452;
  assign n456 = n438[0];
  // T65 L560
  assign n457 = n454 ? 1'b1 : n456;
  assign n458 = n438[1];
  // T65 L566
  assign n461 = mode != 2'b00;
  // T65 L566
  assign n463 = n461 ? 1'b0 : n458;
  // T65 L564
  assign n464 = {n463, 1'b1};
  // T65 L500
  assign n465 = {n458, n457};
  // T65 L564
  assign n466 = rstcycle ? n464 : n465;
  // T65 L500
  assign n468 = {n444, n440, 1'b1, 1'b1, n466, n443, n436};
  // T65 L519
  assign n470 = n392 & really_rdy;
  // T65 L519
  assign n472 = n394 & really_rdy;
  // T65 L519
  assign n474 = n396 & really_rdy;
  // T65 L517
  assign n475 = n500 ? n468 : p;
  assign n478 = ir[4:0];
  // T65 L577
  assign n480 = n478 != 5'b10000;
  // T65 L577
  assign n482 = jump != 2'b01;
  // T65 L577
  assign n483 = n480 | n482;
  // T65 L577
  assign n484 = ~really_rdy;
  // T65 L577
  assign n485 = n483 | n484;
  // T65 L517
  assign n486 = n501 ? IRQ_n : irq_n_o;
  assign n487 = ir[4:0];
  // T65 L581
  assign n489 = n487 != 5'b10000;
  // T65 L581
  assign n491 = jump != 2'b01;
  // T65 L581
  assign n492 = n489 | n491;
  // T65 L517
  assign n493 = n502 ? NMI_n : nmi_n_o;
  // T65 L517
  assign n495 = n470 & enable;
  // T65 L517
  assign n497 = n472 & enable;
  // T65 L517
  assign n499 = n474 & enable;
  // T65 L517
  assign n500 = really_rdy & enable;
  // T65 L517
  assign n501 = n485 & enable;
  // T65 L517
  assign n502 = n492 & enable;
  // T65 L508
  assign n504 = SaveStateBus_load ? n374 : n383;
  // T65 L508
  assign n505 = SaveStateBus_load ? n375 : n385;
  // T65 L508
  assign n506 = SaveStateBus_load ? n376 : n387;
  // T65 L508
  assign n507 = SaveStateBus_load ? n373 : n475;
  // T65 L508
  assign n509 = SaveStateBus_load ? n377 : n486;
  // T65 L508
  assign n510 = SaveStateBus_load ? n378 : n493;
  // T65 L503
  assign n513 = n372 ? 8'b00000000 : n504;
  assign n515 = abc[15:8];
  // T65 L503
  assign n516 = n372 ? 8'b00000000 : n515;
  // T65 L503
  assign n518 = n372 ? 8'b00000000 : n505;
  assign n520 = x[15:8];
  // T65 L503
  assign n521 = n372 ? 8'b00000000 : n520;
  // T65 L503
  assign n523 = n372 ? 8'b00000000 : n506;
  assign n525 = y[15:8];
  // T65 L503
  assign n526 = n372 ? 8'b00000000 : n525;
  // T65 L503
  assign n528 = n372 ? 8'b00000000 : n507;
  // T65 L503
  assign n530 = n372 ? irq_n_o : n509;
  // T65 L503
  assign n531 = n372 ? nmi_n_o : n510;
  // T65 L588
  assign n533 = ~SO_n;
  // T65 L588
  assign n534 = n533 & so_n_o;
  assign n536 = n528[6];
  // T65 L588
  assign n537 = n534 ? 1'b1 : n536;
  assign n538 = n528[7];
  assign n539 = n528[5:0];
  // T65 L502
  assign n540 = {n516, n513};
  // T65 L502
  assign n542 = {n521, n518};
  // T65 L502
  assign n544 = {n526, n523};
  // T65 L502
  assign n546 = {n538, n537, n539};
  // T65 L614
  assign n557 = ~res_n_i;
  assign n558 = ss_3[7:0];
  assign n559 = ss_3[15:8];
  assign n560 = ss_3[23:16];
  assign n561 = ss_3[31:24];
  assign n562 = ss_3[40:32];
  assign n563 = ss_3[48:41];
  assign n564 = ss_3[56:49];
  assign n565 = ss_3[57];
  // T65 L631
  assign n567 = set_addr_to_r == 2'b00;
  // T65 L631
  assign n569 = set_addr_to_r == 2'b10;
  // T65 L631
  assign n570 = n567 | n569;
  // T65 L632
  assign n572 = DI + 8'b00000001;
  // T65 L624
  assign n573 = n671 ? n572 : busb_r;
  // T65 L638
  assign n575 = ad + 8'b00000001;
  // T65 L639
  assign n577 = bal + 9'b000000001;
  // T65 L636
  assign n579 = baadd == 2'b01;
  assign n580 = bal[7:0];
  // T65 L642
  assign n581 = {1'b0, n580};  // uext
  // T65 L642
  assign n582 = {1'b0, busa};  // uext
  // T65 L642
  assign n583 = n581 + n582;
  // T65 L640
  assign n585 = baadd == 2'b10;
  assign n586 = bal[8];
  // T65 L648
  assign n588 = bah + 8'b00000001;
  // T65 L648
  assign n590 = baquirk == 2'b00;
  // T65 L649
  assign n592 = bah + 8'b00000001;
  // T65 L649
  assign n593 = n592 & do_r;
  // T65 L649
  assign n595 = baquirk == 2'b01;
  // T65 L650
  assign n597 = baquirk == 2'b10;
  // T65 L647
  assign n598 = {n597, n595, n590};
  // T65 L647
  always @*
    case (n598)
      3'b100: n599 = do_r;
      3'b010: n599 = n593;
      3'b001: n599 = n588;
      default: n599 = bah;
    endcase
  // T65 L645
  assign n600 = n586 ? n599 : bah;
  // T65 L643
  assign n602 = baadd == 2'b11;
  // T65 L635
  assign n603 = {n602, n585, n579};
  // T65 L635
  always @*
    case (n603)
      3'b100: n604 = ad;
      3'b010: n604 = ad;
      3'b001: n604 = n575;
      default: n604 = ad;
    endcase
  // T65 L635
  always @*
    case (n603)
      3'b100: n605 = n600;
      3'b010: n605 = bah;
      3'b001: n605 = bah;
      default: n605 = bah;
    endcase
  // T65 L635
  always @*
    case (n603)
      3'b100: n606 = bal;
      3'b010: n606 = n583;
      3'b001: n606 = n577;
      default: n606 = bal;
    endcase
  assign n607 = y[7:0];
  // T65 L660
  assign n608 = ad + n607;
  assign n609 = x[7:0];
  // T65 L662
  assign n610 = ad + n609;
  // T65 L659
  assign n611 = addy ? n608 : n610;
  // T65 L658
  assign n612 = adadd ? n611 : n604;
  // T65 L666
  assign n614 = ir == 8'b00000000;
  // T65 L671
  assign n617 = mcycle == 3'b100;
  // T65 L671
  assign n618 = n617 & nmiact;
  // T65 L671
  assign n619 = nmicycle | n618;
  // T65 L671
  assign n620 = n619 | nmi_entered;
  // T65 L673
  assign n623 = mcycle == 3'b100;
  // T65 L673
  assign n626 = n623 ? 1'b1 : 1'b0;
  // T65 L671
  assign n628 = n620 ? 3'b010 : 3'b110;
  // T65 L671
  assign n630 = n620 ? n626 : 1'b0;
  // T65 L669
  assign n631 = rstcycle ? 3'b100 : n628;
  assign n633 = n632[8:3];
  // T65 L669
  assign n635 = rstcycle ? 1'b0 : n630;
  // T65 L679
  assign n637 = set_addr_to_r == 2'b11;
  assign n639 = n631[0];
  // T65 L679
  assign n640 = n637 ? 1'b1 : n639;
  assign n641 = n631[2:1];
  // T65 L666
  assign n643 = n614 ? 8'b11111111 : n605;
  // T65 L666
  assign n644 = {n633, n641, n640};
  // T65 L666
  assign n645 = n614 ? n644 : n606;
  // T65 L666
  assign n647 = n614 ? n635 : 1'b0;
  // T65 L684
  assign n649 = lddi ? DI : dl;
  // T65 L687
  assign n650 = ldalu ? alu_q : n649;
  // T65 L690
  assign n651 = ldad ? DI : n612;
  assign n652 = n645[7:0];
  // T65 L693
  assign n653 = ldbal ? DI : n652;
  assign n654 = n645[8];
  // T65 L696
  assign n655 = ldbah ? DI : n643;
  // T65 L624
  assign n656 = n665 ? n651 : ad;
  // T65 L624
  assign n657 = n666 ? n650 : dl;
  // T65 L624
  assign n658 = n667 ? n655 : bah;
  // T65 L625
  assign n659 = {n654, n653};
  // T65 L624
  assign n660 = n668 ? n659 : bal;
  // T65 L624
  assign n661 = n669 ? busa : busa_r;
  // T65 L624
  assign n662 = n670 ? DI : busb;
  // T65 L625
  assign n663 = n570 & really_rdy;
  // T65 L624
  assign n664 = n672 ? n647 : nmi_entered;
  // T65 L624
  assign n665 = really_rdy & enable;
  // T65 L624
  assign n666 = really_rdy & enable;
  // T65 L624
  assign n667 = really_rdy & enable;
  // T65 L624
  assign n668 = really_rdy & enable;
  // T65 L624
  assign n669 = really_rdy & enable;
  // T65 L624
  assign n670 = really_rdy & enable;
  // T65 L624
  assign n671 = n663 & enable;
  // T65 L624
  assign n672 = really_rdy & enable;
  // T65 L622
  assign n673 = SaveStateBus_load ? ad : n656;
  // T65 L622
  assign n674 = SaveStateBus_load ? dl : n657;
  // T65 L622
  assign n675 = SaveStateBus_load ? bah : n658;
  // T65 L622
  assign n676 = SaveStateBus_load ? bal : n660;
  // T65 L622
  assign n677 = SaveStateBus_load ? busa_r : n661;
  // T65 L622
  assign n678 = SaveStateBus_load ? busb : n662;
  // T65 L622
  assign n679 = SaveStateBus_load ? busb_r : n573;
  // T65 L622
  assign n680 = SaveStateBus_load ? n565 : n664;
  // T65 L614
  assign n681 = n557 ? n561 : n673;
  // T65 L614
  assign n682 = n557 ? n564 : n674;
  // T65 L614
  assign n683 = n557 ? n563 : n675;
  // T65 L614
  assign n684 = n557 ? n562 : n676;
  // T65 L614
  assign n685 = n557 ? n558 : n677;
  // T65 L614
  assign n686 = n557 ? n559 : n678;
  // T65 L614
  assign n687 = n557 ? n560 : n679;
  // T65 L614
  assign n688 = n557 ? nmi_entered : n680;
  assign n698 = bal[8];
  // T65 L704
  assign n699 = ~n698;
  // T65 L704
  assign n700 = breakatna & n699;
  assign n701 = pcadder[8];
  // T65 L704
  assign n702 = ~n701;
  // T65 L704
  assign n703 = pcadd & n702;
  // T65 L704
  assign n704 = n700 | n703;
  // T65 L708
  assign n706 = set_busa_to == 4'b0000;
  assign n707 = abc[7:0];
  // T65 L709
  assign n709 = set_busa_to == 4'b0001;
  assign n710 = x[7:0];
  // T65 L710
  assign n712 = set_busa_to == 4'b0010;
  assign n713 = y[7:0];
  // T65 L711
  assign n715 = set_busa_to == 4'b0011;
  assign n716 = s[7:0];
  // T65 L712
  assign n718 = set_busa_to == 4'b0100;
  // T65 L713
  assign n720 = set_busa_to == 4'b0101;
  assign n721 = abc[7:0];
  // T65 L714
  assign n722 = n721 & DI;
  // T65 L714
  assign n724 = set_busa_to == 4'b0110;
  assign n725 = abc[7:0];
  // T65 L715
  assign n727 = n725 | 8'b11101110;
  // T65 L715
  assign n728 = n727 & DI;
  // T65 L715
  assign n730 = set_busa_to == 4'b0111;
  assign n731 = abc[7:0];
  // T65 L716
  assign n733 = n731 | 8'b11101110;
  // T65 L716
  assign n734 = n733 & DI;
  assign n735 = x[7:0];
  // T65 L716
  assign n736 = n734 & n735;
  // T65 L716
  assign n738 = set_busa_to == 4'b1000;
  assign n739 = abc[7:0];
  assign n740 = x[7:0];
  // T65 L717
  assign n741 = n739 & n740;
  // T65 L717
  assign n743 = set_busa_to == 4'b1001;
  // T65 L718
  assign n746 = set_busa_to == 4'b1010;
  // T65 L706
  assign n747 = {n746, n743, n738, n730, n724, n720, n718, n715, n712, n709, n706};
  // T65 L706
  always @*
    case (n747)
      11'b10000000000: n749 = 8'bX;
      11'b01000000000: n749 = n741;
      11'b00100000000: n749 = n736;
      11'b00010000000: n749 = n728;
      11'b00001000000: n749 = n722;
      11'b00000100000: n749 = p;
      11'b00000010000: n749 = n716;
      11'b00000001000: n749 = n713;
      11'b00000000100: n749 = n710;
      11'b00000000010: n749 = n707;
      11'b00000000001: n749 = DI;
      default: n749 = 8'bX;
    endcase
  assign n750 = s[7:0];
  // T65 L722
  assign n752 = {16'b0000000000000001, n750};
  // T65 L722
  assign n754 = set_addr_to_r == 2'b01;
  // T65 L723
  assign n756 = {dbr, 8'b00000000};
  // T65 L723
  assign n757 = {n756, ad};
  // T65 L723
  assign n759 = set_addr_to_r == 2'b10;
  // T65 L724
  assign n761 = {8'b00000000, bah};
  assign n762 = bal[7:0];
  // T65 L724
  assign n763 = {n761, n762};
  // T65 L724
  assign n765 = set_addr_to_r == 2'b11;
  assign n766 = pc[15:8];
  // T65 L725
  assign n767 = {pbr, n766};
  assign n768 = pcadder[7:0];
  // T65 L725
  assign n769 = {n767, n768};
  // T65 L725
  assign n771 = set_addr_to_r == 2'b00;
  // T65 L720
  assign n772 = {n771, n765, n759, n754};
  // T65 L720
  always @*
    case (n772)
      4'b1000: n774 = n769;
      4'b0100: n774 = n763;
      4'b0010: n774 = n757;
      4'b0001: n774 = n752;
      default: n774 = 24'bX;
    endcase
  // T65 L728
  assign n776 = p & 8'b11101111;
  // T65 L728
  assign n777 = irqcycle | nmicycle;
  // T65 L728
  assign n778 = n777 ? n776 : p;
  // T65 L734
  assign n780 = write_data_r == 4'b0000;
  assign n781 = abc[7:0];
  // T65 L735
  assign n783 = write_data_r == 4'b0001;
  assign n784 = x[7:0];
  // T65 L736
  assign n786 = write_data_r == 4'b0010;
  assign n787 = y[7:0];
  // T65 L737
  assign n789 = write_data_r == 4'b0011;
  assign n790 = s[7:0];
  // T65 L738
  assign n792 = write_data_r == 4'b0100;
  // T65 L739
  assign n794 = write_data_r == 4'b0101;
  assign n795 = pc[7:0];
  // T65 L740
  assign n797 = write_data_r == 4'b0110;
  assign n798 = pc[15:8];
  // T65 L741
  assign n800 = write_data_r == 4'b0111;
  assign n801 = abc[7:0];
  assign n802 = x[7:0];
  // T65 L742
  assign n803 = n801 & n802;
  // T65 L742
  assign n805 = write_data_r == 4'b1000;
  assign n806 = abc[7:0];
  assign n807 = x[7:0];
  // T65 L743
  assign n808 = n806 & n807;
  // T65 L743
  assign n809 = n808 & busb_r;
  // T65 L743
  assign n811 = write_data_r == 4'b1001;
  assign n812 = x[7:0];
  // T65 L744
  assign n813 = n812 & busb_r;
  // T65 L744
  assign n815 = write_data_r == 4'b1010;
  assign n816 = y[7:0];
  // T65 L745
  assign n817 = n816 & busb_r;
  // T65 L745
  assign n819 = write_data_r == 4'b1011;
  // T65 L746
  assign n822 = write_data_r == 4'b1100;
  // T65 L732
  assign n823 = {n822, n819, n815, n811, n805, n800, n797, n794, n792, n789, n786, n783, n780};
  // T65 L732
  always @*
    case (n823)
      13'b1000000000000: n825 = 8'bX;
      13'b0100000000000: n825 = n817;
      13'b0010000000000: n825 = n813;
      13'b0001000000000: n825 = n809;
      13'b0000100000000: n825 = n803;
      13'b0000010000000: n825 = n798;
      13'b0000001000000: n825 = n795;
      13'b0000000100000: n825 = pwithb;
      13'b0000000010000: n825 = n790;
      13'b0000000001000: n825 = n787;
      13'b0000000000100: n825 = n784;
      13'b0000000000010: n825 = n781;
      13'b0000000000001: n825 = dl;
      default: n825 = 8'bX;
    endcase
  // T65 L762
  assign n828 = mcycle == lcycle;
  // T65 L762
  assign n829 = ~break_flag;
  // T65 L762
  assign n830 = n829 & n828;
  // T65 L762
  assign n831 = n830 ? 1'b1 : 1'b0;
  // T65 L767
  assign n836 = ~res_n_i;
  assign n837 = ss_2[39:37];
  assign n838 = ss_2[40];
  assign n839 = ss_2[41];
  assign n840 = ss_2[42];
  assign n841 = ss_2[43];
  // T65 L775
  assign n842 = mcycle == lcycle;
  // T65 L775
  assign n843 = n842 | break_flag;
  // T65 L780
  assign n845 = ir != 8'b00000000;
  // T65 L780
  assign n846 = n845 & nmiact;
  // T65 L783
  assign n847 = ~irq_n_o;
  assign n848 = p[2];
  // T65 L783
  assign n849 = ~n848;
  // T65 L783
  assign n850 = n849 & n847;
  // T65 L783
  assign n853 = n850 ? 1'b1 : 1'b0;
  // T65 L780
  assign n855 = n846 ? 1'b0 : n853;
  // T65 L780
  assign n859 = n846 ? 1'b1 : 1'b0;
  // T65 L774
  assign n862 = n879 ? 1'b0 : nmiact;
  // T65 L786
  assign n864 = mcycle != 3'b111;
  // T65 L787
  assign n866 = mcycle + 3'b001;
  // T65 L786
  assign n867 = n864 ? n866 : mcycle;
  // T65 L775
  assign n869 = n843 ? 3'b000 : n867;
  // T65 L773
  assign n871 = n894 ? 1'b0 : rstcycle;
  // T65 L773
  assign n872 = n895 ? n855 : irqcycle;
  // T65 L773
  assign n873 = n896 ? n859 : nmicycle;
  // T65 L775
  assign n874 = n846 & n843;
  // T65 L773
  assign n875 = n893 ? n869 : mcycle;
  // T65 L774
  assign n876 = n843 & really_rdy;
  // T65 L774
  assign n877 = n843 & really_rdy;
  // T65 L774
  assign n878 = n843 & really_rdy;
  // T65 L774
  assign n879 = n874 & really_rdy;
  // T65 L791
  assign n880 = ~NMI_n;
  assign n881 = ir[4:0];
  // T65 L791
  assign n883 = n881 != 5'b10000;
  // T65 L791
  assign n885 = jump != 2'b01;
  // T65 L791
  assign n886 = n883 | n885;
  // T65 L791
  assign n887 = n886 & n880;
  // T65 L791
  assign n888 = n887 & nmi_n_o;
  // T65 L791
  assign n890 = n888 ? 1'b1 : n862;
  // T65 L795
  assign n892 = nmi_entered ? 1'b0 : n890;
  // T65 L773
  assign n893 = really_rdy & enable;
  // T65 L773
  assign n894 = n876 & enable;
  // T65 L773
  assign n895 = n877 & enable;
  // T65 L773
  assign n896 = n878 & enable;
  // T65 L773
  assign n897 = enable ? n892 : nmiact;
  // T65 L767
  assign n898 = n836 ? n837 : n875;
  // T65 L767
  assign n899 = n836 ? n838 : n871;
  // T65 L767
  assign n900 = n836 ? n839 : n872;
  // T65 L767
  assign n901 = n836 ? n840 : n873;
  // T65 L767
  assign n902 = n836 ? n841 : n897;
  // T65 L267
  assign n909 = {mf_i, ef_i, wrn_i, set_addr_to_r, write_data_r, n129, bcd_en_r, mode_r, dbr, pbr, n126, ir, pc};
  // T65 L269
  assign n910 = {20'b00000000000000000000, nmiact, nmicycle, irqcycle, rstcycle, mcycle, so_n_o, nmi_n_o, irq_n_o, n367, n366, n365, p, rdy_mod, xf_i};
  // T65 L271
  assign n911 = {6'b000000, nmi_entered, dl, bah, bal, ad, busb_r, busb, busa_r};
  // T65 L164
  assign n912 = {p, n76, n75, n74, n73, ir};
  // T65 L502
  always @(posedge clk)
    n913 <= n540;
  // T65 L502
  always @(posedge clk)
    n914 <= n542;
  // T65 L502
  always @(posedge clk)
    n915 <= n544;
  // T65 L502
  always @(posedge clk)
    n916 <= n546;
  initial
    n916 = 8'b00000000;
  // T65 L613
  always @(posedge clk)
    n917 <= n681;
  initial
    n917 = 8'b00000000;
  // T65 L613
  always @(posedge clk)
    n918 <= n682;
  initial
    n918 = 8'b00000000;
  // T65 L613
  always @(posedge clk)
    n919 <= n683;
  // T65 L613
  always @(posedge clk)
    n920 <= n684;
  // T65 L387
  always @(posedge clk)
    n921 <= n324;
  // T65 L387
  always @(posedge clk)
    n922 <= n325;
  // T65 L387
  always @(posedge clk)
    n923 <= n326;
  // T65 L387
  always @(posedge clk)
    n924 <= n328;
  // T65 L387
  always @(posedge clk)
    n925 <= n329;
  // T65 L387
  always @(posedge clk)
    n926 <= n330;
  // T65 L387
  always @(posedge clk)
    n927 <= n331;
  // T65 L387
  always @(posedge clk)
    n928 <= n332;
  // T65 L766
  always @(posedge clk)
    n929 <= n898;
  // T65 L387
  always @(posedge clk)
    n930 <= n333;
  // T65 L387
  always @(posedge clk)
    n931 <= n334;
  // T65 L387
  always @(posedge clk)
    n932 <= n335;
  // T65 L387
  always @(posedge clk)
    n933 <= n336;
  // T65 L387
  always @(posedge clk)
    n934 <= n337;
  // T65 L766
  always @(posedge clk)
    n935 <= n899;
  // T65 L766
  always @(posedge clk)
    n936 <= n900;
  // T65 L766
  always @(posedge clk)
    n937 <= n901;
  // T65 L502
  always @(posedge clk)
    n938 <= SO_n;
  // T65 L502
  always @(posedge clk)
    n939 <= n530;
  // T65 L502
  always @(posedge clk)
    n940 <= n531;
  // T65 L766
  always @(posedge clk)
    n941 <= n902;
  // T65 L613
  always @(posedge clk)
    n942 <= n685;
  // T65 L613
  always @(posedge clk)
    n943 <= n686;
  // T65 L613
  always @(posedge clk)
    n944 <= n687;
  // T65 L362
  assign n945 = enable ? res_n_d : res_n_i;
  // T65 L362
  always @(posedge clk or posedge n115)
    if (n115)
      n946 <= 1'b0;
    else
      n946 <= n945;
  // T65 L362
  assign n947 = enable ? 1'b1 : res_n_d;
  // T65 L362
  always @(posedge clk or posedge n115)
    if (n115)
      n948 <= 1'b0;
    else
      n948 <= n947;
  // T65 L387
  always @(posedge clk)
    n949 <= n338;
  // T65 L387
  always @(posedge clk)
    n950 <= n339;
  // T65 L613
  always @(posedge clk)
    n951 <= n688;
endmodule
