// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_gpu_videoout_sync
  (input wire clk1x,
   input wire clk2x,
   input wire ce,
   input wire reset,
   input wire softreset,
   input wire videoout_settings_gpustat_verres,
   input wire videoout_settings_gpustat_palvideomode,
   input wire videoout_settings_gpustat_vertinterlace,
   input wire videoout_settings_gpustat_horres2,
   input wire [1:0] videoout_settings_gpustat_horres1,
   input wire videoout_settings_gpustat_colordepth24,
   input wire videoout_settings_gpustat_displaydisable,
   input wire [18:0] videoout_settings_vramrange,
   input wire [23:0] videoout_settings_hdisplayrange,
   input wire [19:0] videoout_settings_vdisplayrange,
   input wire videoout_settings_pal60,
   input wire videoout_settings_syncinterlace,
   input wire videoout_settings_rotate180,
   input wire videoout_settings_fixedvblank,
   input wire [1:0] videoout_settings_vcrop,
   input wire videoout_settings_hcrop,
   input wire videoout_settings_dither24,
   input wire videoout_settings_render24,
   output wire videoout_reports_vsync,
   output wire videoout_reports_irq_vblank,
   output wire videoout_reports_hblank_tmr,
   output wire videoout_reports_gpustat_interlacefield,
   output wire videoout_reports_gpustat_drawingoddline,
   output wire videoout_reports_invsync,
   output wire videoout_reports_interlaceddisplayfield,
   output wire videoout_reports_activelinelsb,
   output wire videoout_reports_dotclock,
   output wire videoout_request_fetch,
   output wire [9:0] videoout_request_fetchsize,
   output wire [8:0] videoout_request_lineinnext,
   output wire [9:0] videoout_request_xpos,
   output wire [8:0] videoout_request_linedisp,
   output wire [10:0] videoout_readaddr,
   input wire [15:0] videoout_pixelread,
   input wire [23:0] overlay_data,
   input wire overlay_ena,
   output wire videoout_out_hsync,
   output wire videoout_out_vsync,
   output wire videoout_out_hblank,
   output wire videoout_out_vblank,
   output wire [10:0] videoout_out_displaywidth,
   output wire [9:0] videoout_out_displayheight,
   output wire [10:0] videoout_out_displaywidthreal,
   output wire [9:0] videoout_out_displayheightreal,
   output wire [9:0] videoout_out_displayoffsetx,
   output wire [8:0] videoout_out_displayoffsety,
   output wire videoout_out_ce,
   output wire videoout_out_interlace,
   output wire [7:0] videoout_out_r,
   output wire [7:0] videoout_out_g,
   output wire [7:0] videoout_out_b,
   output wire videoout_out_ispal,
   output wire [2:0] videoout_out_hresmode,
   input wire videoout_ss_in_interlaceddisplayfield,
   input wire [11:0] videoout_ss_in_nexthcount,
   input wire [8:0] videoout_ss_in_vpos,
   input wire [8:0] videoout_ss_in_vdisp,
   input wire videoout_ss_in_invsync,
   input wire videoout_ss_in_activelinelsb,
   input wire videoout_ss_in_gpustat_interlacefield,
   input wire videoout_ss_in_gpustat_drawingoddline,
   output wire videoout_ss_out_interlaceddisplayfield,
   output wire [11:0] videoout_ss_out_nexthcount,
   output wire [8:0] videoout_ss_out_vpos,
   output wire [8:0] videoout_ss_out_vdisp,
   output wire videoout_ss_out_invsync,
   output wire videoout_ss_out_activelinelsb,
   output wire videoout_ss_out_gpustat_interlacefield,
   output wire videoout_ss_out_gpustat_drawingoddline);
  wire [79:0] n0;
  wire n2;
  wire n3;
  wire n4;
  wire n5;
  wire n6;
  wire n7;
  wire n8;
  wire n9;
  wire n10;
  localparam [38:0] n11 = 39'b000000000000000000000000000000000000000;
  wire n13;
  wire [9:0] n14;
  wire [8:0] n15;
  wire [9:0] n16;
  wire [8:0] n17;
  wire n21;
  wire n22;
  wire n23;
  wire n24;
  wire [10:0] n25;
  wire [9:0] n26;
  wire [10:0] n27;
  wire [9:0] n28;
  wire [9:0] n29;
  wire [8:0] n30;
  wire n31;
  wire n32;
  wire [7:0] n33;
  wire [7:0] n34;
  wire [7:0] n35;
  wire n36;
  wire [2:0] n37;
  wire [34:0] n38;
  wire n40;
  wire [11:0] n41;
  wire [8:0] n42;
  wire [8:0] n43;
  wire n44;
  wire n45;
  wire n46;
  wire n47;
  reg [8:0] linein;
  wire [11:0] nexthcount;
  wire [8:0] vpos;
  wire [8:0] vsynccount;
  wire [11:0] htotal;
  wire [8:0] vtotal;
  wire [8:0] vdisplaystart;
  wire [8:0] vdisplayend;
  reg [7:0] pixeldata_r;
  reg [7:0] pixeldata_g;
  reg [7:0] pixeldata_b;
  reg [3:0] clkdiv;
  reg [3:0] clkcnt;
  wire [9:0] xmax;
  wire [11:0] hsync_start;
  wire [11:0] hsync_end;
  reg [2:0] readstate;
  reg [2:0] readstate24;
  wire n57;
  wire n61;
  wire n62;
  wire n63;
  wire n64;
  wire [9:0] n65;
  wire [31:0] n73;
  wire n75;
  wire n78;
  wire n81;
  wire [31:0] n82;
  wire n84;
  wire [31:0] n85;
  wire n87;
  wire n88;
  wire n90;
  wire [31:0] n91;
  wire n93;
  wire [31:0] n94;
  wire n96;
  wire n97;
  wire n99;
  wire n100;
  wire n102;
  wire [11:0] n103;
  wire [8:0] n105;
  wire n107;
  wire n108;
  wire n109;
  wire n110;
  wire n112;
  wire n113;
  wire n114;
  wire n115;
  wire n118;
  wire [11:0] n121;
  wire [8:0] n124;
  wire n125;
  wire [1:0] n126;
  wire n128;
  wire n130;
  wire n132;
  wire n134;
  wire [3:0] n135;
  reg [11:0] n140;
  wire [11:0] n142;
  wire [9:0] n143;
  wire n145;
  wire [9:0] n146;
  wire [8:0] n148;
  wire [8:0] n150;
  wire [9:0] n151;
  wire n153;
  wire [9:0] n154;
  wire [8:0] n156;
  wire [8:0] n158;
  wire [31:0] n159;
  wire n161;
  wire [31:0] n162;
  wire [31:0] n164;
  wire [11:0] n165;
  wire [31:0] n166;
  wire [31:0] n168;
  wire [8:0] n169;
  wire [31:0] n170;
  wire [31:0] n171;
  wire n172;
  wire n173;
  wire n174;
  wire n175;
  wire n177;
  wire n178;
  wire n179;
  wire [8:0] n181;
  wire n182;
  wire n183;
  wire n184;
  wire n187;
  wire [31:0] n189;
  wire [31:0] n190;
  wire n191;
  wire [31:0] n192;
  wire [31:0] n193;
  wire n194;
  wire n195;
  wire [31:0] n196;
  wire [31:0] n198;
  wire [8:0] n199;
  wire n200;
  wire n201;
  wire [31:0] n202;
  wire [31:0] n203;
  wire [31:0] n204;
  wire [31:0] n206;
  wire [31:0] n208;
  wire [30:0] n209;
  wire [8:0] n210;
  wire [31:0] n211;
  wire [31:0] n212;
  wire [31:0] n213;
  wire [31:0] n215;
  wire [30:0] n216;
  wire [8:0] n217;
  wire [8:0] n218;
  wire [31:0] n219;
  wire [31:0] n220;
  wire [31:0] n221;
  wire [30:0] n222;
  wire [8:0] n223;
  wire [8:0] n224;
  wire [8:0] n225;
  wire [8:0] n227;
  wire n231;
  wire n233;
  wire n234;
  wire n235;
  wire n238;
  wire n239;
  wire n241;
  wire n242;
  wire n243;
  wire n244;
  wire n245;
  wire n246;
  wire n247;
  wire n248;
  wire n250;
  wire n251;
  wire n254;
  wire n255;
  wire n256;
  wire n258;
  wire n259;
  wire n260;
  wire n261;
  wire n263;
  wire n264;
  wire n265;
  wire n266;
  wire n267;
  wire n268;
  wire n270;
  wire n271;
  wire n272;
  wire n273;
  wire n274;
  wire n275;
  wire n277;
  wire n278;
  wire n279;
  wire [31:0] n280;
  wire n281;
  wire [31:0] n282;
  wire n284;
  wire n285;
  wire n287;
  wire n288;
  wire [31:0] n289;
  wire n290;
  wire [31:0] n291;
  wire n293;
  wire n294;
  wire n296;
  wire n297;
  wire n298;
  wire [31:0] n299;
  wire [31:0] n301;
  wire [8:0] n302;
  wire [31:0] n303;
  wire n305;
  wire [31:0] n306;
  wire [31:0] n307;
  wire n308;
  wire [31:0] n309;
  wire [31:0] n310;
  wire n311;
  wire n312;
  wire n313;
  wire n314;
  wire [31:0] n315;
  wire [31:0] n316;
  wire [31:0] n317;
  wire [31:0] n319;
  wire [31:0] n321;
  wire [30:0] n322;
  wire [8:0] n323;
  wire [31:0] n324;
  wire [31:0] n325;
  wire [31:0] n326;
  wire [31:0] n328;
  wire [30:0] n329;
  wire [8:0] n330;
  wire [8:0] n331;
  wire [31:0] n332;
  wire [31:0] n333;
  wire [31:0] n334;
  wire [30:0] n335;
  wire [8:0] n336;
  wire [8:0] n337;
  wire n339;
  wire [8:0] n340;
  wire [8:0] n341;
  wire [31:0] n342;
  wire [31:0] n343;
  wire n344;
  wire n345;
  wire n346;
  wire n347;
  wire [8:0] n350;
  wire [31:0] n352;
  wire [31:0] n353;
  wire n354;
  wire [31:0] n355;
  wire [31:0] n356;
  wire n357;
  wire n358;
  wire n359;
  wire n360;
  wire [31:0] n361;
  wire [31:0] n362;
  wire [31:0] n363;
  wire [31:0] n365;
  wire [31:0] n367;
  wire [30:0] n368;
  wire [8:0] n369;
  wire [31:0] n370;
  wire [31:0] n371;
  wire [31:0] n372;
  wire [31:0] n374;
  wire [30:0] n375;
  wire [8:0] n376;
  wire [8:0] n377;
  wire [31:0] n378;
  wire [31:0] n379;
  wire [31:0] n380;
  wire [30:0] n381;
  wire [8:0] n382;
  wire [8:0] n383;
  wire n385;
  wire [8:0] n386;
  wire [8:0] n387;
  wire n388;
  wire [8:0] n389;
  wire n390;
  wire [8:0] n391;
  wire [4:0] n392;
  wire n393;
  wire [4:0] n394;
  wire [4:0] n395;
  wire n396;
  wire n397;
  wire [8:0] n398;
  wire [8:0] n399;
  wire [8:0] n400;
  wire [11:0] n401;
  wire [8:0] n402;
  wire [8:0] n403;
  wire [2:0] n412;
  wire n413;
  wire [2:0] n414;
  wire [2:0] n415;
  wire [1:0] n416;
  wire [11:0] n417;
  wire [8:0] n419;
  wire [4:0] n420;
  wire n421;
  wire n422;
  wire [4:0] n423;
  wire [4:0] n424;
  wire n425;
  wire n426;
  wire [8:0] n427;
  wire [8:0] n428;
  wire n429;
  wire n430;
  wire [8:0] n431;
  wire [11:0] n432;
  wire [8:0] n433;
  wire [8:0] n434;
  wire [11:0] n435;
  wire [8:0] n436;
  wire [8:0] n437;
  wire [8:0] n438;
  wire [4:0] n443;
  wire n444;
  wire [4:0] n445;
  wire n446;
  wire n447;
  wire [8:0] n448;
  wire [8:0] n449;
  wire n450;
  wire n451;
  wire [8:0] n452;
  wire [11:0] n453;
  wire [8:0] n454;
  wire [8:0] n455;
  wire [11:0] n456;
  wire [8:0] n457;
  wire [8:0] n458;
  wire [8:0] n459;
  wire [8:0] n464;
  wire n485;
  wire n486;
  wire n487;
  wire n488;
  wire n489;
  wire [9:0] n490;
  wire [8:0] n491;
  wire [10:0] n492;
  wire [9:0] n493;
  wire n498;
  wire [1:0] n500;
  wire n503;
  wire n506;
  wire n509;
  wire n512;
  wire [3:0] n513;
  wire [2:0] n514;
  reg [2:0] n515;
  reg [3:0] n520;
  wire [2:0] n521;
  wire [3:0] n523;
  wire n524;
  wire [1:0] n526;
  wire n529;
  wire n532;
  wire n535;
  wire n538;
  wire [3:0] n539;
  wire [10:0] n540;
  reg [10:0] n541;
  wire [10:0] n542;
  wire n543;
  wire [9:0] n546;
  wire [31:0] n549;
  wire [31:0] n550;
  wire [31:0] n552;
  wire n553;
  wire [31:0] n554;
  wire [31:0] n556;
  wire [3:0] n557;
  wire [9:0] n559;
  wire [31:0] n560;
  wire n562;
  wire [9:0] n563;
  wire [31:0] n564;
  wire [31:0] n566;
  wire [9:0] n567;
  wire [9:0] n568;
  wire [9:0] n569;
  wire [9:0] n570;
  wire [31:0] n571;
  wire n573;
  wire [9:0] n574;
  wire [31:0] n575;
  wire [31:0] n576;
  wire n577;
  wire n578;
  wire [7:0] n580;
  wire [7:0] n581;
  wire [7:0] n582;
  wire n583;
  wire [23:0] n587;
  wire [23:0] n588;
  wire [23:0] n589;
  wire [23:0] n590;
  wire [23:0] n591;
  wire n593;
  wire n594;
  wire [31:0] n595;
  wire [31:0] n597;
  wire [31:0] n598;
  wire [31:0] n600;
  wire [31:0] n601;
  wire [11:0] n602;
  wire [31:0] n603;
  wire [31:0] n605;
  wire [11:0] n606;
  wire [11:0] n607;
  wire [11:0] n608;
  wire n609;
  wire [23:0] n610;
  wire [23:0] n611;
  wire [11:0] n612;
  wire [11:0] n613;
  wire [9:0] n614;
  wire [9:0] n615;
  wire n616;
  wire n617;
  wire n618;
  wire [23:0] n619;
  wire [23:0] n620;
  wire [3:0] n622;
  wire [11:0] n623;
  wire [11:0] n624;
  wire [8:0] n625;
  wire n626;
  wire n627;
  wire [8:0] n629;
  wire [1:0] n630;
  wire [10:0] n631;
  wire n632;
  wire n633;
  wire n634;
  wire n635;
  wire [9:0] n636;
  wire [10:0] n638;
  wire [9:0] n640;
  wire [18:0] n641;
  wire [8:0] n642;
  wire [18:0] n643;
  wire [18:0] n644;
  wire [10:0] n645;
  wire [10:0] n646;
  wire [9:0] n647;
  wire [31:0] n648;
  wire [31:0] n649;
  wire n650;
  wire n652;
  wire n653;
  wire [31:0] n654;
  wire [31:0] n655;
  wire n656;
  wire n658;
  wire [31:0] n659;
  wire [31:0] n660;
  wire [31:0] n662;
  wire n663;
  wire [9:0] n664;
  wire [31:0] n665;
  wire [31:0] n666;
  wire n667;
  wire n668;
  wire n669;
  wire [10:0] n671;
  wire [9:0] n672;
  wire [31:0] n673;
  wire n675;
  wire n677;
  wire n678;
  wire [2:0] n681;
  wire [10:0] n682;
  wire [2:0] n684;
  wire n685;
  wire [2:0] n686;
  wire n688;
  wire [10:0] n690;
  wire [4:0] n691;
  wire [2:0] n692;
  wire [7:0] n693;
  wire [4:0] n694;
  wire [2:0] n695;
  wire [7:0] n696;
  wire [4:0] n697;
  wire [2:0] n698;
  wire [7:0] n699;
  wire n701;
  wire [7:0] n702;
  wire [7:0] n703;
  wire n705;
  wire [7:0] n706;
  wire n708;
  wire [7:0] n709;
  wire n711;
  wire [10:0] n713;
  wire [7:0] n714;
  wire [7:0] n715;
  wire n717;
  wire [5:0] n718;
  reg [10:0] n720;
  reg [7:0] n722;
  reg [7:0] n724;
  reg [7:0] n726;
  reg [2:0] n733;
  reg [2:0] n737;
  wire [18:0] n738;
  wire [18:0] n739;
  wire [10:0] n740;
  wire n741;
  wire n742;
  wire n743;
  wire n744;
  wire n745;
  wire [23:0] n746;
  wire [23:0] n747;
  wire [7:0] n748;
  wire [7:0] n749;
  wire [7:0] n750;
  wire [3:0] n751;
  wire n752;
  wire [11:0] n753;
  wire [11:0] n754;
  wire [2:0] n755;
  wire [2:0] n756;
  wire [9:0] n757;
  wire [9:0] n758;
  wire [9:0] n759;
  wire [8:0] n760;
  wire [8:0] n761;
  wire [10:0] n762;
  wire n763;
  wire n764;
  wire n765;
  wire n766;
  wire [23:0] n767;
  wire [23:0] n768;
  wire [7:0] n769;
  wire [7:0] n770;
  wire [7:0] n771;
  wire [3:0] n773;
  wire [9:0] n774;
  wire [11:0] n775;
  wire [11:0] n776;
  wire [2:0] n778;
  wire [2:0] n779;
  wire [18:0] n780;
  wire [20:0] n784;
  wire [38:0] n808;
  wire [94:0] n809;
  wire [34:0] n810;
  reg [8:0] n811;
  wire [18:0] n812;
  reg [18:0] n813;
  wire [8:0] n814;
  reg [8:0] n815;
  wire n816;
  reg n817;
  reg [10:0] n818;
  reg [2:0] n819;
  reg n820;
  reg [23:0] n821;
  reg n822;
  reg [20:0] n823;
  reg n824;
  reg n825;
  reg [8:0] n826;
  reg [11:0] n827;
  reg [8:0] n828;
  reg [8:0] n829;
  reg [11:0] n830;
  reg [8:0] n831;
  reg [8:0] n832;
  reg [8:0] n833;
  reg [7:0] n834;
  reg [7:0] n835;
  reg [7:0] n836;
  reg [3:0] n837;
  reg [3:0] n838;
  reg [9:0] n839;
  reg [11:0] n840;
  reg [11:0] n841;
  reg [2:0] n842;
  reg [2:0] n843;
  assign videoout_reports_vsync = n2; //(module output)
  assign videoout_reports_irq_vblank = n3; //(module output)
  assign videoout_reports_hblank_tmr = n4; //(module output)
  assign videoout_reports_gpustat_interlacefield = n5; //(module output)
  assign videoout_reports_gpustat_drawingoddline = n6; //(module output)
  assign videoout_reports_invsync = n7; //(module output)
  assign videoout_reports_interlaceddisplayfield = n8; //(module output)
  assign videoout_reports_activelinelsb = n9; //(module output)
  assign videoout_reports_dotclock = n10; //(module output)
  assign videoout_request_fetch = n13; //(module output)
  assign videoout_request_fetchsize = n14; //(module output)
  assign videoout_request_lineinnext = n15; //(module output)
  assign videoout_request_xpos = n16; //(module output)
  assign videoout_request_linedisp = n17; //(module output)
  assign videoout_readaddr = n818; //(module output)
  assign videoout_out_hsync = n21; //(module output)
  assign videoout_out_vsync = n22; //(module output)
  assign videoout_out_hblank = n23; //(module output)
  assign videoout_out_vblank = n24; //(module output)
  assign videoout_out_displaywidth = n25; //(module output)
  assign videoout_out_displayheight = n26; //(module output)
  assign videoout_out_displaywidthreal = n27; //(module output)
  assign videoout_out_displayheightreal = n28; //(module output)
  assign videoout_out_displayoffsetx = n29; //(module output)
  assign videoout_out_displayoffsety = n30; //(module output)
  assign videoout_out_ce = n31; //(module output)
  assign videoout_out_interlace = n32; //(module output)
  assign videoout_out_r = n33; //(module output)
  assign videoout_out_g = n34; //(module output)
  assign videoout_out_b = n35; //(module output)
  assign videoout_out_ispal = n36; //(module output)
  assign videoout_out_hresmode = n37; //(module output)
  assign videoout_ss_out_interlaceddisplayfield = n40; //(module output)
  assign videoout_ss_out_nexthcount = n41; //(module output)
  assign videoout_ss_out_vpos = n42; //(module output)
  assign videoout_ss_out_vdisp = n43; //(module output)
  assign videoout_ss_out_invsync = n44; //(module output)
  assign videoout_ss_out_activelinelsb = n45; //(module output)
  assign videoout_ss_out_gpustat_interlacefield = n46; //(module output)
  assign videoout_ss_out_gpustat_drawingoddline = n47; //(module output)
  assign n0 = {videoout_settings_render24, videoout_settings_dither24, videoout_settings_hcrop, videoout_settings_vcrop, videoout_settings_fixedvblank, videoout_settings_rotate180, videoout_settings_syncinterlace, videoout_settings_pal60, videoout_settings_vdisplayrange, videoout_settings_hdisplayrange, videoout_settings_vramrange, videoout_settings_gpustat_displaydisable, videoout_settings_gpustat_colordepth24, videoout_settings_gpustat_horres1, videoout_settings_gpustat_horres2, videoout_settings_gpustat_vertinterlace, videoout_settings_gpustat_palvideomode, videoout_settings_gpustat_verres};
  assign n2 = n811[0]; // extract
  assign n3 = n811[1]; // extract
  assign n4 = n811[2]; // extract
  assign n5 = n811[3]; // extract
  assign n6 = n811[4]; // extract
  assign n7 = n811[5]; // extract
  assign n8 = n811[6]; // extract
  assign n9 = n811[7]; // extract
  assign n10 = n811[8]; // extract
  assign n13 = n808[0]; // extract
  assign n14 = n808[10:1]; // extract
  assign n15 = n808[19:11]; // extract
  assign n16 = n808[29:20]; // extract
  assign n17 = n808[38:30]; // extract
  assign n21 = n809[0]; // extract
  assign n22 = n809[1]; // extract
  assign n23 = n809[2]; // extract
  assign n24 = n809[3]; // extract
  assign n25 = n809[14:4]; // extract
  assign n26 = n809[24:15]; // extract
  assign n27 = n809[35:25]; // extract
  assign n28 = n809[45:36]; // extract
  assign n29 = n809[55:46]; // extract
  assign n30 = n809[64:56]; // extract
  assign n31 = n809[65]; // extract
  assign n32 = n809[66]; // extract
  assign n33 = n809[74:67]; // extract
  assign n34 = n809[82:75]; // extract
  assign n35 = n809[90:83]; // extract
  assign n36 = n809[91]; // extract
  assign n37 = n809[94:92]; // extract
  assign n38 = {videoout_ss_in_gpustat_drawingoddline, videoout_ss_in_gpustat_interlacefield, videoout_ss_in_activelinelsb, videoout_ss_in_invsync, videoout_ss_in_vdisp, videoout_ss_in_vpos, videoout_ss_in_nexthcount, videoout_ss_in_interlaceddisplayfield};
  assign n40 = n810[0]; // extract
  assign n41 = n810[12:1]; // extract
  assign n42 = n810[21:13]; // extract
  assign n43 = n810[30:22]; // extract
  assign n44 = n810[31]; // extract
  assign n45 = n810[32]; // extract
  assign n46 = n810[33]; // extract
  assign n47 = n810[34]; // extract
  always @*
    linein = n826; // (isignal)
  initial
    linein = 9'b000000000;
  assign nexthcount = n827; // (signal)
  assign vpos = n828; // (signal)
  assign vsynccount = n829; // (signal)
  assign htotal = n830; // (signal)
  assign vtotal = n831; // (signal)
  assign vdisplaystart = n832; // (signal)
  assign vdisplayend = n833; // (signal)
  always @*
    pixeldata_r = n834; // (isignal)
  initial
    pixeldata_r = 8'b00000000;
  always @*
    pixeldata_g = n835; // (isignal)
  initial
    pixeldata_g = 8'b00000000;
  always @*
    pixeldata_b = n836; // (isignal)
  initial
    pixeldata_b = 8'b00000000;
  always @*
    clkdiv = n837; // (isignal)
  initial
    clkdiv = 4'b0101;
  always @*
    clkcnt = n838; // (isignal)
  initial
    clkcnt = 4'b0000;
  assign xmax = n839; // (signal)
  assign hsync_start = n840; // (signal)
  assign hsync_end = n841; // (signal)
  always @*
    readstate = n842; // (isignal)
  initial
    readstate = 3'b000;
  always @*
    readstate24 = n843; // (isignal)
  initial
    readstate24 = 3'b010;
  assign n57 = n811[6]; // extract
  assign n61 = n811[5]; // extract
  assign n62 = n811[7]; // extract
  assign n63 = n811[3]; // extract
  assign n64 = n811[4]; // extract
  assign n65 = n809[13:4]; // extract
  assign n73 = {20'b0, nexthcount};  // uext
  assign n75 = $signed(n73) < $signed(32'b00000000000000000000000000000011);
  assign n78 = n75 ? 1'b1 : 1'b0;
  assign n81 = n0[0]; // extract
  assign n82 = {23'b0, vsynccount};  // uext
  assign n84 = $signed(n82) >= $signed(32'b00000000000000000000000000000101);
  assign n85 = {23'b0, vsynccount};  // uext
  assign n87 = $signed(n85) < $signed(32'b00000000000000000000000000001000);
  assign n88 = n87 & n84;
  assign n90 = n88 ? 1'b1 : 1'b0;
  assign n91 = {23'b0, vsynccount};  // uext
  assign n93 = $signed(n91) >= $signed(32'b00000000000000000000000000001010);
  assign n94 = {23'b0, vsynccount};  // uext
  assign n96 = $signed(n94) < $signed(32'b00000000000000000000000000001101);
  assign n97 = n96 & n93;
  assign n99 = n97 ? 1'b1 : 1'b0;
  assign n100 = n81 ? n90 : n99;
  assign n102 = n38[0]; // extract
  assign n103 = n38[12:1]; // extract
  assign n105 = n38[21:13]; // extract
  assign n107 = n38[31]; // extract
  assign n108 = n38[32]; // extract
  assign n109 = n38[33]; // extract
  assign n110 = n38[34]; // extract
  assign n112 = n0[1]; // extract
  assign n113 = n0[71]; // extract
  assign n114 = ~n113;
  assign n115 = n114 & n112;
  assign n118 = n115 ? 1'b1 : 1'b0;
  assign n121 = n115 ? 12'b100001111001 : 12'b100001111101;
  assign n124 = n115 ? 9'b100111010 : 9'b100000111;
  assign n125 = n0[3]; // extract
  assign n126 = n0[5:4]; // extract
  assign n128 = n126 == 2'b00;
  assign n130 = n126 == 2'b01;
  assign n132 = n126 == 2'b10;
  assign n134 = n126 == 2'b11;
  assign n135 = {n134, n132, n130, n128};
  always @*
    case (n135)
      4'b1000: n140 = 12'b100001111010;
      4'b0100: n140 = 12'b100001111001;
      4'b0010: n140 = 12'b100001111010;
      4'b0001: n140 = 12'b100001111100;
      default: n140 = n121;
    endcase
  assign n142 = n125 ? 12'b100001111001 : n140;
  assign n143 = n0[60:51]; // extract
  assign n145 = $unsigned(n143) < $unsigned(10'b0100111010);
  assign n146 = n0[60:51]; // extract
  assign n148 = n146[8:0];  // trunc
  assign n150 = n145 ? n148 : 9'b100111010;
  assign n151 = n0[70:61]; // extract
  assign n153 = $unsigned(n151) < $unsigned(10'b0100111010);
  assign n154 = n0[70:61]; // extract
  assign n156 = n154[8:0];  // trunc
  assign n158 = n153 ? n156 : 9'b100111010;
  assign n159 = {20'b0, nexthcount};  // uext
  assign n161 = $signed(n159) > $signed(32'b00000000000000000000000000000001);
  assign n162 = {20'b0, nexthcount};  // uext
  assign n164 = n162 - 32'b00000000000000000000000000000001;
  assign n165 = n164[11:0];  // trunc
  assign n166 = {23'b0, vpos};  // uext
  assign n168 = n166 + 32'b00000000000000000000000000000001;
  assign n169 = n168[8:0];  // trunc
  assign n170 = {23'b0, n169};  // uext
  assign n171 = {23'b0, vtotal};  // uext
  assign n172 = $signed(n170) >= $signed(n171);
  assign n173 = n0[2]; // extract
  assign n174 = n811[3]; // extract
  assign n175 = ~n174;
  assign n177 = n173 ? n175 : 1'b0;
  assign n178 = n811[3]; // extract
  assign n179 = n172 ? n177 : n178;
  assign n181 = n172 ? 9'b000000000 : n169;
  assign n182 = n0[0]; // extract
  assign n183 = n0[2]; // extract
  assign n184 = n183 & n182;
  assign n187 = n184 ? 1'b1 : 1'b0;
  assign n189 = {23'b0, n181};  // uext
  assign n190 = {23'b0, vdisplaystart};  // uext
  assign n191 = $signed(n189) < $signed(n190);
  assign n192 = {23'b0, n181};  // uext
  assign n193 = {23'b0, vdisplayend};  // uext
  assign n194 = $signed(n192) >= $signed(n193);
  assign n195 = n191 | n194;
  assign n196 = {23'b0, vsynccount};  // uext
  assign n198 = n196 + 32'b00000000000000000000000000000001;
  assign n199 = n198[8:0];  // trunc
  assign n200 = n0[0]; // extract
  assign n201 = n811[6]; // extract
  assign n202 = {23'b0, n181};  // uext
  assign n203 = {23'b0, vdisplaystart};  // uext
  assign n204 = n202 - n203;
  assign n206 = $signed(n204) * $signed(32'b00000000000000000000000000000010); // smul
  assign n208 = n206 + 32'b00000000000000000000000000000001;
  assign n209 = n208[30:0];  // trunc
  assign n210 = n209[8:0];  // trunc
  assign n211 = {23'b0, n181};  // uext
  assign n212 = {23'b0, vdisplaystart};  // uext
  assign n213 = n211 - n212;
  assign n215 = $signed(n213) * $signed(32'b00000000000000000000000000000010); // smul
  assign n216 = n215[30:0];  // trunc
  assign n217 = n216[8:0];  // trunc
  assign n218 = n201 ? n210 : n217;
  assign n219 = {23'b0, n181};  // uext
  assign n220 = {23'b0, vdisplaystart};  // uext
  assign n221 = n219 - n220;
  assign n222 = n221[30:0];  // trunc
  assign n223 = n222[8:0];  // trunc
  assign n224 = n200 ? n218 : n223;
  assign n225 = n195 ? linein : n224;
  assign n227 = n195 ? n199 : 9'b000000000;
  assign n231 = n195 ? 1'b1 : 1'b0;
  assign n233 = n811[6]; // extract
  assign n234 = n811[5]; // extract
  assign n235 = n231 != n234;
  assign n238 = n811[3]; // extract
  assign n239 = ~n238;
  assign n241 = n187 ? n239 : 1'b0;
  assign n242 = n246 ? 1'b1 : 1'b0;
  assign n243 = n808[0]; // extract
  assign n244 = n250 ? 1'b0 : n243;
  assign n245 = n251 ? n241 : n233;
  assign n246 = n231 & n235;
  assign n247 = n811[5]; // extract
  assign n248 = n235 ? n231 : n247;
  assign n250 = n231 & n235;
  assign n251 = n231 & n235;
  assign n254 = n0[18]; // extract
  assign n255 = ~n254;
  assign n256 = n245 & n255;
  assign n258 = n256 ? 1'b1 : 1'b0;
  assign n259 = n0[18]; // extract
  assign n260 = ~n245;
  assign n261 = n260 & n259;
  assign n263 = n261 ? 1'b1 : n258;
  assign n264 = n0[18]; // extract
  assign n265 = ~n264;
  assign n266 = ~n231;
  assign n267 = n266 & n265;
  assign n268 = n245 & n267;
  assign n270 = n268 ? 1'b1 : 1'b0;
  assign n271 = n0[18]; // extract
  assign n272 = ~n231;
  assign n273 = n272 & n271;
  assign n274 = ~n245;
  assign n275 = n274 & n273;
  assign n277 = n275 ? 1'b1 : n270;
  assign n278 = n0[18]; // extract
  assign n279 = ~n278;
  assign n280 = {23'b0, n181};  // uext
  assign n281 = n280[0]; // extract
  assign n282 = {31'b0, n281};  // uext
  assign n284 = n282 == 32'b00000000000000000000000000000001;
  assign n285 = n284 & n279;
  assign n287 = n285 ? 1'b1 : 1'b0;
  assign n288 = n0[18]; // extract
  assign n289 = {23'b0, n181};  // uext
  assign n290 = n289[0]; // extract
  assign n291 = {31'b0, n290};  // uext
  assign n293 = n291 == 32'b00000000000000000000000000000000;
  assign n294 = n293 & n288;
  assign n296 = n294 ? 1'b1 : n287;
  assign n297 = n187 ? n277 : n296;
  assign n298 = n187 ? n263 : 1'b0;
  assign n299 = {23'b0, n181};  // uext
  assign n301 = n299 + 32'b00000000000000000000000000000001;
  assign n302 = n301[8:0];  // trunc
  assign n303 = {23'b0, vdisplaystart};  // uext
  assign n305 = $signed(n303) > $signed(32'b00000000000000000000000000000000);
  assign n306 = {23'b0, n302};  // uext
  assign n307 = {23'b0, vdisplaystart};  // uext
  assign n308 = $signed(n306) >= $signed(n307);
  assign n309 = {23'b0, n302};  // uext
  assign n310 = {23'b0, vdisplayend};  // uext
  assign n311 = $signed(n309) < $signed(n310);
  assign n312 = n311 & n308;
  assign n313 = n0[0]; // extract
  assign n314 = n811[7]; // extract
  assign n315 = {23'b0, n302};  // uext
  assign n316 = {23'b0, vdisplaystart};  // uext
  assign n317 = n315 - n316;
  assign n319 = $signed(n317) * $signed(32'b00000000000000000000000000000010); // smul
  assign n321 = n319 + 32'b00000000000000000000000000000001;
  assign n322 = n321[30:0];  // trunc
  assign n323 = n322[8:0];  // trunc
  assign n324 = {23'b0, n302};  // uext
  assign n325 = {23'b0, vdisplaystart};  // uext
  assign n326 = n324 - n325;
  assign n328 = $signed(n326) * $signed(32'b00000000000000000000000000000010); // smul
  assign n329 = n328[30:0];  // trunc
  assign n330 = n329[8:0];  // trunc
  assign n331 = n314 ? n323 : n330;
  assign n332 = {23'b0, n302};  // uext
  assign n333 = {23'b0, vdisplaystart};  // uext
  assign n334 = n332 - n333;
  assign n335 = n334[30:0];  // trunc
  assign n336 = n335[8:0];  // trunc
  assign n337 = n313 ? n331 : n336;
  assign n339 = n312 ? 1'b1 : n244;
  assign n340 = n808[19:11]; // extract
  assign n341 = n312 ? n337 : n340;
  assign n342 = {23'b0, n302};  // uext
  assign n343 = {23'b0, vtotal};  // uext
  assign n344 = n342 == n343;
  assign n345 = n0[0]; // extract
  assign n346 = n811[6]; // extract
  assign n347 = n346 & n345;
  assign n350 = n347 ? 9'b000000001 : 9'b000000000;
  assign n352 = {23'b0, n302};  // uext
  assign n353 = {23'b0, vdisplaystart};  // uext
  assign n354 = $signed(n352) >= $signed(n353);
  assign n355 = {23'b0, n302};  // uext
  assign n356 = {23'b0, vdisplayend};  // uext
  assign n357 = $signed(n355) < $signed(n356);
  assign n358 = n357 & n354;
  assign n359 = n0[0]; // extract
  assign n360 = n811[7]; // extract
  assign n361 = {23'b0, n302};  // uext
  assign n362 = {23'b0, vdisplaystart};  // uext
  assign n363 = n361 - n362;
  assign n365 = $signed(n363) * $signed(32'b00000000000000000000000000000010); // smul
  assign n367 = n365 + 32'b00000000000000000000000000000001;
  assign n368 = n367[30:0];  // trunc
  assign n369 = n368[8:0];  // trunc
  assign n370 = {23'b0, n302};  // uext
  assign n371 = {23'b0, vdisplaystart};  // uext
  assign n372 = n370 - n371;
  assign n374 = $signed(n372) * $signed(32'b00000000000000000000000000000010); // smul
  assign n375 = n374[30:0];  // trunc
  assign n376 = n375[8:0];  // trunc
  assign n377 = n360 ? n369 : n376;
  assign n378 = {23'b0, n302};  // uext
  assign n379 = {23'b0, vdisplaystart};  // uext
  assign n380 = n378 - n379;
  assign n381 = n380[30:0];  // trunc
  assign n382 = n381[8:0];  // trunc
  assign n383 = n359 ? n377 : n382;
  assign n385 = n358 ? 1'b1 : n244;
  assign n386 = n808[19:11]; // extract
  assign n387 = n358 ? n383 : n386;
  assign n388 = n344 ? 1'b1 : n385;
  assign n389 = n344 ? n350 : n387;
  assign n390 = n305 ? n339 : n388;
  assign n391 = n305 ? n341 : n389;
  assign n392 = {n298, n245, n248, n297, n179};
  assign n393 = n161 ? 1'b0 : n242;
  assign n394 = n811[7:3]; // extract
  assign n395 = n161 ? n394 : n392;
  assign n396 = n808[0]; // extract
  assign n397 = n161 ? n396 : n390;
  assign n398 = n808[19:11]; // extract
  assign n399 = n161 ? n398 : n391;
  assign n400 = n161 ? linein : n225;
  assign n401 = n161 ? n165 : htotal;
  assign n402 = n161 ? vpos : n181;
  assign n403 = n161 ? vsynccount : n227;
  assign n412 = {1'b0, 1'b0, 1'b1};
  assign n413 = softreset ? 1'b0 : n393;
  assign n414 = n395[2:0]; // extract
  assign n415 = softreset ? n412 : n414;
  assign n416 = n395[4:3]; // extract
  assign n417 = softreset ? htotal : n401;
  assign n419 = softreset ? 9'b000000000 : n402;
  assign n420 = {n416, n415};
  assign n421 = n811[1]; // extract
  assign n422 = ce ? n413 : n421;
  assign n423 = n811[7:3]; // extract
  assign n424 = ce ? n420 : n423;
  assign n425 = n808[0]; // extract
  assign n426 = ce ? n397 : n425;
  assign n427 = n808[19:11]; // extract
  assign n428 = ce ? n399 : n427;
  assign n429 = n809[91]; // extract
  assign n430 = ce ? n118 : n429;
  assign n431 = ce ? n400 : linein;
  assign n432 = ce ? n417 : nexthcount;
  assign n433 = ce ? n419 : vpos;
  assign n434 = ce ? n403 : vsynccount;
  assign n435 = ce ? n142 : htotal;
  assign n436 = ce ? n124 : vtotal;
  assign n437 = ce ? n150 : vdisplaystart;
  assign n438 = ce ? n158 : vdisplayend;
  assign n443 = {n108, n102, n107, n110, n109};
  assign n444 = reset ? 1'b0 : n422;
  assign n445 = reset ? n443 : n424;
  assign n446 = n808[0]; // extract
  assign n447 = reset ? n446 : n426;
  assign n448 = n808[19:11]; // extract
  assign n449 = reset ? n448 : n428;
  assign n450 = n809[91]; // extract
  assign n451 = reset ? n450 : n430;
  assign n452 = reset ? linein : n431;
  assign n453 = reset ? n103 : n432;
  assign n454 = reset ? n105 : n433;
  assign n455 = reset ? vsynccount : n434;
  assign n456 = reset ? htotal : n435;
  assign n457 = reset ? vtotal : n436;
  assign n458 = reset ? vdisplaystart : n437;
  assign n459 = reset ? vdisplayend : n438;
  assign n464 = {1'b0, n445, n78, n444, n100};
  assign n485 = n811[0]; // extract
  assign n486 = n811[5]; // extract
  assign n487 = n0[0]; // extract
  assign n488 = n811[6]; // extract
  assign n489 = n487 & n488;
  assign n490 = n0[17:8]; // extract
  assign n491 = n0[26:18]; // extract
  assign n492 = n809[14:4]; // extract
  assign n493 = n809[24:15]; // extract
  assign n498 = n0[3]; // extract
  assign n500 = n0[5:4]; // extract
  assign n503 = n500 == 2'b00;
  assign n506 = n500 == 2'b01;
  assign n509 = n500 == 2'b10;
  assign n512 = n500 == 2'b11;
  assign n513 = {n512, n509, n506, n503};
  assign n514 = n809[94:92]; // extract
  always @*
    case (n513)
      4'b1000: n515 = 3'b000;
      4'b0100: n515 = 3'b001;
      4'b0010: n515 = 3'b011;
      4'b0001: n515 = 3'b100;
      default: n515 = n514;
    endcase
  always @*
    case (n513)
      4'b1000: n520 = 4'b0101;
      4'b0100: n520 = 4'b0110;
      4'b0010: n520 = 4'b1010;
      4'b0001: n520 = 4'b1100;
      default: n520 = clkdiv;
    endcase
  assign n521 = n498 ? 3'b010 : n515;
  assign n523 = n498 ? 4'b1001 : n520;
  assign n524 = n0[3]; // extract
  assign n526 = n0[5:4]; // extract
  assign n529 = n526 == 2'b00;
  assign n532 = n526 == 2'b01;
  assign n535 = n526 == 2'b10;
  assign n538 = n526 == 2'b11;
  assign n539 = {n538, n535, n532, n529};
  assign n540 = n809[14:4]; // extract
  always @*
    case (n539)
      4'b1000: n541 = 11'b01010000000;
      4'b0100: n541 = 11'b01000000000;
      4'b0010: n541 = 11'b00101000000;
      4'b0001: n541 = 11'b00100000000;
      default: n541 = n540;
    endcase
  assign n542 = n524 ? 11'b00101110000 : n541;
  assign n543 = n0[0]; // extract
  assign n546 = n543 ? 10'b0111100000 : 10'b0011110000;
  assign n549 = {28'b0, clkcnt};  // uext
  assign n550 = {28'b0, clkdiv};  // uext
  assign n552 = n550 - 32'b00000000000000000000000000000001;
  assign n553 = $signed(n549) < $signed(n552);
  assign n554 = {28'b0, clkcnt};  // uext
  assign n556 = n554 + 32'b00000000000000000000000000000001;
  assign n557 = n556[3:0];  // trunc
  assign n559 = n808[29:20]; // extract
  assign n560 = {22'b0, n559};  // uext
  assign n562 = $signed(n560) < $signed(32'b00000000000000000000001111111111);
  assign n563 = n808[29:20]; // extract
  assign n564 = {22'b0, n563};  // uext
  assign n566 = n564 + 32'b00000000000000000000000000000001;
  assign n567 = n566[9:0];  // trunc
  assign n568 = n808[29:20]; // extract
  assign n569 = n562 ? n567 : n568;
  assign n570 = n808[29:20]; // extract
  assign n571 = {22'b0, n570};  // uext
  assign n573 = $signed(n571) > $signed(32'b00000000000000000000000000000000);
  assign n574 = n808[29:20]; // extract
  assign n575 = {22'b0, n574};  // uext
  assign n576 = {22'b0, xmax};  // uext
  assign n577 = $signed(n575) <= $signed(n576);
  assign n578 = n577 & n573;
  assign n580 = overlay_data[7:0]; // extract
  assign n581 = overlay_data[15:8]; // extract
  assign n582 = overlay_data[23:16]; // extract
  assign n583 = n0[7]; // extract
  assign n587 = {pixeldata_b, pixeldata_g, pixeldata_r};
  assign n588 = {8'b00000000, 8'b00000000, 8'b00000000};
  assign n589 = n583 ? n588 : n587;
  assign n590 = {n582, n581, n580};
  assign n591 = overlay_ena ? n590 : n589;
  assign n593 = n809[2]; // extract
  assign n594 = ~n593;
  assign n595 = {20'b0, nexthcount};  // uext
  assign n597 = $signed(n595) / $signed(32'b00000000000000000000000000000010); // sdiv
  assign n598 = {28'b0, clkdiv};  // uext
  assign n600 = $signed(32'b00000000000000000000000000010000) * $signed(n598); // smul
  assign n601 = n597 + n600;
  assign n602 = n601[11:0];  // trunc
  assign n603 = {20'b0, nexthcount};  // uext
  assign n605 = $signed(n603) / $signed(32'b00000000000000000000000000000010); // sdiv
  assign n606 = n605[11:0];  // trunc
  assign n607 = n594 ? n602 : hsync_start;
  assign n608 = n594 ? n606 : hsync_end;
  assign n609 = n578 ? 1'b0 : 1'b1;
  assign n610 = n809[90:67]; // extract
  assign n611 = n578 ? n591 : n610;
  assign n612 = n578 ? hsync_start : n607;
  assign n613 = n578 ? hsync_end : n608;
  assign n614 = n808[29:20]; // extract
  assign n615 = n553 ? n614 : n569;
  assign n616 = n809[2]; // extract
  assign n617 = n553 ? n616 : n609;
  assign n618 = n553 ? 1'b0 : 1'b1;
  assign n619 = n809[90:67]; // extract
  assign n620 = n553 ? n619 : n611;
  assign n622 = n553 ? n557 : 4'b0000;
  assign n623 = n553 ? hsync_start : n612;
  assign n624 = n553 ? hsync_end : n613;
  assign n625 = n808[38:30]; // extract
  assign n626 = linein != n625;
  assign n627 = linein[0]; // extract
  assign n629 = {n627, 8'b00000000};
  assign n630 = n809[47:46]; // extract
  assign n631 = {n629, n630};
  assign n632 = n0[0]; // extract
  assign n633 = linein[1]; // extract
  assign n634 = n631[10]; // extract
  assign n635 = n632 ? n633 : n634;
  assign n636 = n631[9:0]; // extract
  assign n638 = n809[14:4]; // extract
  assign n640 = n638[9:0];  // trunc
  assign n641 = {linein, 10'b0000000000};
  assign n642 = n808[38:30]; // extract
  assign n643 = {n642, n615};
  assign n644 = n626 ? n641 : n643;
  assign n645 = {n635, n636};
  assign n646 = n626 ? n645 : n818;
  assign n647 = n752 ? n640 : xmax;
  assign n648 = {20'b0, nexthcount};  // uext
  assign n649 = {20'b0, hsync_start};  // uext
  assign n650 = n648 == n649;
  assign n652 = n809[0]; // extract
  assign n653 = n650 ? 1'b1 : n652;
  assign n654 = {20'b0, nexthcount};  // uext
  assign n655 = {20'b0, hsync_end};  // uext
  assign n656 = n654 == n655;
  assign n658 = n656 ? 1'b0 : n653;
  assign n659 = {28'b0, clkcnt};  // uext
  assign n660 = {28'b0, clkdiv};  // uext
  assign n662 = n660 - 32'b00000000000000000000000000000001;
  assign n663 = $signed(n659) >= $signed(n662);
  assign n664 = n808[29:20]; // extract
  assign n665 = {22'b0, n664};  // uext
  assign n666 = {22'b0, xmax};  // uext
  assign n667 = $signed(n665) < $signed(n666);
  assign n668 = n667 & n663;
  assign n669 = n0[6]; // extract
  assign n671 = n818 + 11'b00000000001;
  assign n672 = n808[29:20]; // extract
  assign n673 = {22'b0, n672};  // uext
  assign n675 = n673 == 32'b00000000000000000000000000000000;
  assign n677 = readstate24 == 3'b010;
  assign n678 = n675 | n677;
  assign n681 = n678 ? 3'b010 : 3'b011;
  assign n682 = n685 ? n671 : n646;
  assign n684 = n669 ? n681 : 3'b001;
  assign n685 = n669 & n668;
  assign n686 = n668 ? n684 : readstate;
  assign n688 = readstate == 3'b000;
  assign n690 = n818 + 11'b00000000001;
  assign n691 = videoout_pixelread[4:0]; // extract
  assign n692 = videoout_pixelread[4:2]; // extract
  assign n693 = {n691, n692};
  assign n694 = videoout_pixelread[9:5]; // extract
  assign n695 = videoout_pixelread[9:7]; // extract
  assign n696 = {n694, n695};
  assign n697 = videoout_pixelread[14:10]; // extract
  assign n698 = videoout_pixelread[14:12]; // extract
  assign n699 = {n697, n698};
  assign n701 = readstate == 3'b001;
  assign n702 = videoout_pixelread[7:0]; // extract
  assign n703 = videoout_pixelread[15:8]; // extract
  assign n705 = readstate == 3'b010;
  assign n706 = videoout_pixelread[15:8]; // extract
  assign n708 = readstate == 3'b011;
  assign n709 = videoout_pixelread[7:0]; // extract
  assign n711 = readstate == 3'b100;
  assign n713 = n818 + 11'b00000000001;
  assign n714 = videoout_pixelread[7:0]; // extract
  assign n715 = videoout_pixelread[15:8]; // extract
  assign n717 = readstate == 3'b101;
  assign n718 = {n717, n711, n708, n705, n701, n688};
  always @*
    case (n718)
      6'b100000: n720 = n713;
      6'b010000: n720 = n646;
      6'b001000: n720 = n646;
      6'b000100: n720 = n646;
      6'b000010: n720 = n690;
      6'b000001: n720 = n682;
      default: n720 = 11'bX;
    endcase
  always @*
    case (n718)
      6'b100000: n722 = pixeldata_r;
      6'b010000: n722 = pixeldata_r;
      6'b001000: n722 = n706;
      6'b000100: n722 = n702;
      6'b000010: n722 = n693;
      6'b000001: n722 = pixeldata_r;
      default: n722 = 8'bX;
    endcase
  always @*
    case (n718)
      6'b100000: n724 = n714;
      6'b010000: n724 = pixeldata_g;
      6'b001000: n724 = pixeldata_g;
      6'b000100: n724 = n703;
      6'b000010: n724 = n696;
      6'b000001: n724 = pixeldata_g;
      default: n724 = 8'bX;
    endcase
  always @*
    case (n718)
      6'b100000: n726 = n715;
      6'b010000: n726 = n709;
      6'b001000: n726 = pixeldata_b;
      6'b000100: n726 = pixeldata_b;
      6'b000010: n726 = n699;
      6'b000001: n726 = pixeldata_b;
      default: n726 = 8'bX;
    endcase
  always @*
    case (n718)
      6'b100000: n733 = 3'b000;
      6'b010000: n733 = 3'b000;
      6'b001000: n733 = 3'b101;
      6'b000100: n733 = 3'b100;
      6'b000010: n733 = 3'b000;
      6'b000001: n733 = n686;
      default: n733 = 3'bX;
    endcase
  always @*
    case (n718)
      6'b100000: n737 = 3'b010;
      6'b010000: n737 = 3'b011;
      6'b001000: n737 = readstate24;
      6'b000100: n737 = readstate24;
      6'b000010: n737 = readstate24;
      6'b000001: n737 = readstate24;
      default: n737 = 3'bX;
    endcase
  assign n738 = n808[38:20]; // extract
  assign n739 = ce ? n644 : n738;
  assign n740 = ce ? n720 : n818;
  assign n741 = n809[0]; // extract
  assign n742 = ce ? n658 : n741;
  assign n743 = n809[2]; // extract
  assign n744 = ce ? n617 : n743;
  assign n745 = ce ? n618 : 1'b0;
  assign n746 = n809[90:67]; // extract
  assign n747 = ce ? n620 : n746;
  assign n748 = ce ? n722 : pixeldata_r;
  assign n749 = ce ? n724 : pixeldata_g;
  assign n750 = ce ? n726 : pixeldata_b;
  assign n751 = ce ? n622 : clkcnt;
  assign n752 = n626 & ce;
  assign n753 = ce ? n623 : hsync_start;
  assign n754 = ce ? n624 : hsync_end;
  assign n755 = ce ? n733 : readstate;
  assign n756 = ce ? n737 : readstate24;
  assign n757 = n739[9:0]; // extract
  assign n758 = n808[29:20]; // extract
  assign n759 = reset ? n758 : n757;
  assign n760 = n739[18:10]; // extract
  assign n761 = reset ? 9'b000000000 : n760;
  assign n762 = reset ? n818 : n740;
  assign n763 = n809[0]; // extract
  assign n764 = reset ? n763 : n742;
  assign n765 = reset ? 1'b1 : n744;
  assign n766 = reset ? 1'b0 : n745;
  assign n767 = n809[90:67]; // extract
  assign n768 = reset ? n767 : n747;
  assign n769 = reset ? pixeldata_r : n748;
  assign n770 = reset ? pixeldata_g : n749;
  assign n771 = reset ? pixeldata_b : n750;
  assign n773 = reset ? 4'b0000 : n751;
  assign n774 = reset ? xmax : n647;
  assign n775 = reset ? hsync_start : n753;
  assign n776 = reset ? hsync_end : n754;
  assign n778 = reset ? 3'b000 : n755;
  assign n779 = reset ? readstate24 : n756;
  assign n780 = {n761, n759};
  assign n784 = {n546, n542};
  assign n808 = {n813, n815, n65, n817};
  assign n809 = {n819, n820, n821, n489, n822, n491, n490, n493, n492, n823, n486, n824, n485, n825};
  assign n810 = {n64, n63, n62, n61, vpos, vpos, nexthcount, n57};
  always @(posedge clk1x)
    n811 <= n464;
  assign n812 = n11[38:20]; // extract
  always @(posedge clk2x)
    n813 <= n780;
  initial
    n813 = n11[38:20];
  assign n814 = n11[19:11]; // extract
  always @(posedge clk1x)
    n815 <= n449;
  initial
    n815 = n11[19:11];
  assign n816 = n11[0]; // extract
  always @(posedge clk1x)
    n817 <= n447;
  initial
    n817 = n11[0];
  always @(posedge clk2x)
    n818 <= n762;
  initial
    n818 = 11'b00000000000;
  always @(posedge clk2x)
    n819 <= n521;
  always @(posedge clk1x)
    n820 <= n451;
  always @(posedge clk2x)
    n821 <= n768;
  always @(posedge clk2x)
    n822 <= n766;
  always @(posedge clk2x)
    n823 <= n784;
  always @(posedge clk2x)
    n824 <= n765;
  always @(posedge clk2x)
    n825 <= n764;
  always @(posedge clk1x)
    n826 <= n452;
  initial
    n826 = 9'b000000000;
  always @(posedge clk1x)
    n827 <= n453;
  always @(posedge clk1x)
    n828 <= n454;
  always @(posedge clk1x)
    n829 <= n455;
  always @(posedge clk1x)
    n830 <= n456;
  always @(posedge clk1x)
    n831 <= n457;
  always @(posedge clk1x)
    n832 <= n458;
  always @(posedge clk1x)
    n833 <= n459;
  always @(posedge clk2x)
    n834 <= n769;
  initial
    n834 = 8'b00000000;
  always @(posedge clk2x)
    n835 <= n770;
  initial
    n835 = 8'b00000000;
  always @(posedge clk2x)
    n836 <= n771;
  initial
    n836 = 8'b00000000;
  always @(posedge clk2x)
    n837 <= n523;
  initial
    n837 = 4'b0101;
  always @(posedge clk2x)
    n838 <= n773;
  initial
    n838 = 4'b0000;
  always @(posedge clk2x)
    n839 <= n774;
  always @(posedge clk2x)
    n840 <= n775;
  always @(posedge clk2x)
    n841 <= n776;
  always @(posedge clk2x)
    n842 <= n778;
  initial
    n842 = 3'b000;
  always @(posedge clk2x)
    n843 <= n779;
  initial
    n843 = 3'b010;
endmodule
`default_nettype wire
