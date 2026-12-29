// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_gpu_videoout_async
  (input wire clk1x,
   input wire clk2x,
   input wire clkvid,
   input wire ce_1x,
   input wire reset_1x,
   input wire softreset_1x,
   input wire savestate_pause_1x,
   input wire system_paused_1x,
   output wire allowunpause1x,
   input wire videoout_settings_1x_gpustat_verres,
   input wire videoout_settings_1x_gpustat_palvideomode,
   input wire videoout_settings_1x_gpustat_vertinterlace,
   input wire videoout_settings_1x_gpustat_horres2,
   input wire [1:0] videoout_settings_1x_gpustat_horres1,
   input wire videoout_settings_1x_gpustat_colordepth24,
   input wire videoout_settings_1x_gpustat_displaydisable,
   input wire [18:0] videoout_settings_1x_vramrange,
   input wire [23:0] videoout_settings_1x_hdisplayrange,
   input wire [19:0] videoout_settings_1x_vdisplayrange,
   input wire videoout_settings_1x_pal60,
   input wire videoout_settings_1x_syncinterlace,
   input wire videoout_settings_1x_rotate180,
   input wire videoout_settings_1x_fixedvblank,
   input wire [1:0] videoout_settings_1x_vcrop,
   input wire videoout_settings_1x_hcrop,
   input wire videoout_settings_1x_dither24,
   input wire videoout_settings_1x_render24,
   output wire videoout_reports_1x_vsync,
   output wire videoout_reports_1x_irq_vblank,
   output wire videoout_reports_1x_hblank_tmr,
   output wire videoout_reports_1x_gpustat_interlacefield,
   output wire videoout_reports_1x_gpustat_drawingoddline,
   output wire videoout_reports_1x_invsync,
   output wire videoout_reports_1x_interlaceddisplayfield,
   output wire videoout_reports_1x_activelinelsb,
   output wire videoout_reports_1x_dotclock,
   output wire videoout_request_2x_fetch,
   output wire [9:0] videoout_request_2x_fetchsize,
   output wire [8:0] videoout_request_2x_lineinnext,
   output wire [9:0] videoout_request_2x_xpos,
   output wire [8:0] videoout_request_2x_linedisp,
   output wire videoout_request_vid_fetch,
   output wire [9:0] videoout_request_vid_fetchsize,
   output wire [8:0] videoout_request_vid_lineinnext,
   output wire [9:0] videoout_request_vid_xpos,
   output wire [8:0] videoout_request_vid_linedisp,
   output wire [10:0] videoout_readaddr,
   input wire [15:0] videoout_pixelread,
   input wire [15:0] videoout_pixelread2,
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
  wire [79:0] n1;
  wire n3;
  wire n4;
  wire n5;
  wire n6;
  wire n7;
  wire n8;
  wire n9;
  wire n10;
  wire n11;
  wire n14;
  wire [9:0] n15;
  wire [8:0] n16;
  wire [9:0] n17;
  wire [8:0] n18;
  wire n21;
  wire [9:0] n22;
  wire [8:0] n23;
  wire [9:0] n24;
  wire [8:0] n25;
  wire n29;
  wire n30;
  wire n31;
  wire n32;
  wire [10:0] n33;
  wire [9:0] n34;
  wire [10:0] n35;
  wire [9:0] n36;
  wire [9:0] n37;
  wire [8:0] n38;
  wire n39;
  wire n40;
  wire [7:0] n41;
  wire [7:0] n42;
  wire [7:0] n43;
  wire n44;
  wire [2:0] n45;
  wire [34:0] n46;
  wire n48;
  wire [11:0] n49;
  wire [8:0] n50;
  wire [8:0] n51;
  wire n52;
  wire n53;
  wire n54;
  wire n55;
  (* ASYNC_REG="TRUE" *) wire [79:0] videoout_settings_s2;
  (* ASYNC_REG="TRUE" *) wire [79:0] videoout_settings_s1;
  wire [79:0] videoout_settings;
  reg geometry_locked;
  reg reset_seen;
  reg scan_ready;
  wire ce_s2;
  wire ce_s1;
  wire ce;
  wire ce_1;
  wire reset_s2;
  wire reset_s1;
  wire reset;
  wire softreset_s2;
  wire softreset_s1;
  wire softreset;
  wire savestate_pause_s2;
  wire savestate_pause_s1;
  wire savestate_pause;
  wire system_paused_s2;
  wire system_paused_s1;
  wire system_paused;
  wire [8:0] videoout_reports_s2;
  wire [8:0] videoout_reports_s1;
  wire [8:0] videoout_reports;
  wire allowunpause;
  wire allowunpause_s1;
  wire allowunpause_s2;
  reg [38:0] videoout_request_s2;
  reg [38:0] videoout_request_s1;
  localparam [38:0] n61 = 39'b000000000000000000000000000000000000000;
  reg [38:0] videoout_request;
  reg [9:0] linemax;
  reg [8:0] linein;
  wire [11:0] nexthcount;
  wire [8:0] vpos;
  wire [8:0] vdisp;
  wire [11:0] nexthcount_pause;
  wire [8:0] vpos_pause;
  reg field_pause;
  reg activelsbpause;
  wire [8:0] vdisp_pause;
  reg invsync_pause;
  reg gpustat_interlacefield_pause;
  reg gpustat_drawingoddline_pause;
  reg [1:0] unpausecnt;
  wire [11:0] htotal;
  wire [8:0] vtotal;
  wire [8:0] vdisplaystart;
  wire [8:0] vdisplayend;
  reg [8:0] vdisplaycnt;
  reg [8:0] vdisplaymax;
  reg interlacefieldn;
  reg mode480i_1;
  reg vblankfixed;
  reg nodraw;
  reg newlinetrigger;
  reg [8:0] nextlinecalcsaved;
  reg [2:0] state;
  reg [7:0] pixeldata_r;
  reg [7:0] pixeldata_g;
  reg [7:0] pixeldata_b;
  reg [7:0] pixeldatadither_r;
  reg [7:0] pixeldatadither_g;
  reg [7:0] pixeldatadither_b;
  reg [3:0] clkdiv;
  reg [3:0] clkcnt;
  reg [9:0] xmax;
  reg [9:0] xpos;
  reg [9:0] xcount;
  reg [9:0] readaddrcount;
  reg rotate180;
  reg ditherce;
  reg ditherfirstline;
  wire [11:0] hsync_start;
  wire [11:0] hsync_end;
  reg [11:0] hcropcount;
  reg [1:0] hcroppixels;
  reg [2:0] readstate;
  reg [2:0] readstate24;
  wire n102;
  wire n103;
  wire n104;
  wire [31:0] n105;
  wire [31:0] n106;
  wire n107;
  wire n108;
  wire n109;
  wire n111;
  wire n113;
  wire n117;
  wire n118;
  wire n119;
  wire n120;
  wire n121;
  wire [19:0] n122;
  wire [23:0] n123;
  wire [1:0] n124;
  wire n125;
  wire n126;
  wire n127;
  wire n128;
  wire [5:0] n129;
  wire [43:0] n130;
  wire [5:0] n131;
  wire [5:0] n132;
  wire [43:0] n133;
  wire [43:0] n134;
  wire [5:0] n135;
  wire [5:0] n136;
  wire [43:0] n137;
  wire [43:0] n138;
  wire n140;
  wire [5:0] n141;
  wire [5:0] n142;
  wire [43:0] n143;
  wire [43:0] n144;
  wire [8:0] n146;
  wire [20:0] n147;
  wire n149;
  wire [79:0] n152;
  wire n194;
  wire n195;
  wire n196;
  wire [10:0] n198;
  wire n212;
  wire n213;
  wire [8:0] n216;
  wire [8:0] n218;
  wire n219;
  wire [31:0] n220;
  wire [31:0] n221;
  wire [31:0] n222;
  wire [31:0] n224;
  wire [9:0] n225;
  wire [31:0] n226;
  wire [31:0] n227;
  wire [31:0] n228;
  wire [9:0] n229;
  wire [9:0] n230;
  wire [9:0] n231;
  wire [8:0] n233;
  wire [9:0] n234;
  wire [8:0] n236;
  wire n237;
  wire [9:0] n238;
  wire n240;
  wire n241;
  wire [9:0] n242;
  wire [30:0] n243;
  wire [31:0] n244;
  wire [31:0] n246;
  wire [7:0] n247;
  wire [31:0] n248;
  wire [9:0] n249;
  wire [30:0] n250;
  wire [31:0] n251;
  wire n252;
  wire [9:0] n253;
  wire [30:0] n254;
  wire [31:0] n255;
  wire [31:0] n256;
  wire [31:0] n257;
  wire [8:0] n258;
  wire [9:0] n259;
  wire [30:0] n260;
  wire [31:0] n261;
  wire [31:0] n262;
  wire [31:0] n263;
  wire [8:0] n264;
  wire [8:0] n266;
  wire [8:0] n268;
  wire [8:0] n269;
  wire [8:0] n270;
  wire n273;
  wire [11:0] n274;
  wire [8:0] n276;
  wire n278;
  wire n279;
  wire n280;
  wire n281;
  wire [8:0] n282;
  wire n284;
  wire n285;
  wire n286;
  wire n287;
  wire n288;
  wire n289;
  wire n290;
  wire [11:0] n291;
  wire [8:0] n292;
  wire n293;
  wire n294;
  wire [8:0] n295;
  wire n296;
  wire n297;
  wire n298;
  wire [31:0] n299;
  wire n301;
  wire [31:0] n302;
  wire [31:0] n304;
  wire [1:0] n305;
  wire n307;
  wire [1:0] n308;
  wire [31:0] n309;
  wire [31:0] n310;
  wire n311;
  wire [31:0] n312;
  wire [31:0] n313;
  wire n314;
  wire n315;
  wire n316;
  wire n317;
  wire n318;
  wire n319;
  wire n321;
  wire [1:0] n323;
  wire n324;
  wire n325;
  wire n326;
  wire n327;
  wire n328;
  wire n329;
  wire n330;
  wire n331;
  wire n332;
  wire [8:0] n335;
  wire [8:0] n337;
  wire n338;
  wire n339;
  wire n340;
  wire n341;
  wire n342;
  wire n343;
  wire [8:0] n346;
  wire [11:0] n349;
  wire [8:0] n350;
  wire n351;
  wire n352;
  wire n353;
  wire n356;
  wire [31:0] n358;
  wire [31:0] n360;
  wire [8:0] n361;
  wire n362;
  wire n363;
  wire n364;
  wire n365;
  wire n366;
  wire n367;
  wire n368;
  wire n369;
  wire [31:0] n370;
  wire n372;
  wire [31:0] n373;
  wire [31:0] n375;
  wire [11:0] n376;
  wire [31:0] n377;
  wire [31:0] n379;
  wire [8:0] n380;
  wire [31:0] n381;
  wire [31:0] n383;
  wire [31:0] n384;
  wire n385;
  wire [8:0] n387;
  wire n388;
  wire [8:0] n390;
  wire [31:0] n391;
  wire n393;
  wire [31:0] n394;
  wire n396;
  wire n397;
  wire n398;
  wire n399;
  wire n400;
  wire n402;
  wire n403;
  wire [31:0] n404;
  wire [31:0] n405;
  wire n406;
  wire [31:0] n407;
  wire [31:0] n409;
  wire [8:0] n410;
  wire [8:0] n411;
  wire n412;
  wire [31:0] n413;
  wire [31:0] n414;
  wire n415;
  wire [31:0] n416;
  wire [31:0] n417;
  wire n418;
  wire [31:0] n419;
  wire n421;
  wire n422;
  wire n424;
  wire [8:0] n426;
  wire n428;
  wire n429;
  wire n430;
  wire n431;
  wire [31:0] n432;
  wire [31:0] n433;
  wire [31:0] n434;
  wire [31:0] n436;
  wire [31:0] n438;
  wire [30:0] n439;
  wire [8:0] n440;
  wire [31:0] n441;
  wire [31:0] n442;
  wire [31:0] n443;
  wire [31:0] n445;
  wire [30:0] n446;
  wire [8:0] n447;
  wire [8:0] n448;
  wire [31:0] n449;
  wire [31:0] n450;
  wire [31:0] n451;
  wire [30:0] n452;
  wire [8:0] n453;
  wire [8:0] n454;
  wire [8:0] n455;
  wire n457;
  wire n458;
  wire n459;
  wire n462;
  wire n463;
  wire n465;
  wire n466;
  wire n467;
  wire n468;
  wire n469;
  wire n470;
  wire n471;
  wire n472;
  wire n474;
  wire n475;
  wire n477;
  wire n478;
  wire n479;
  wire n481;
  wire n482;
  wire n483;
  wire n484;
  wire n486;
  wire n488;
  wire n489;
  wire [31:0] n490;
  wire n491;
  wire [31:0] n492;
  wire n494;
  wire n495;
  wire n497;
  wire n498;
  wire [31:0] n499;
  wire n500;
  wire [31:0] n501;
  wire n503;
  wire n504;
  wire n506;
  wire n507;
  wire n508;
  wire n509;
  wire n511;
  wire n512;
  wire n513;
  wire n514;
  wire n515;
  wire [1:0] n516;
  wire n518;
  wire [31:0] n519;
  wire n521;
  wire [31:0] n522;
  wire n524;
  wire n525;
  wire n528;
  wire [1:0] n529;
  wire n531;
  wire [31:0] n532;
  wire n534;
  wire [31:0] n535;
  wire n537;
  wire n538;
  wire n541;
  wire [31:0] n542;
  wire n544;
  wire [31:0] n545;
  wire n547;
  wire n548;
  wire n551;
  wire n552;
  wire n553;
  wire [1:0] n554;
  wire n556;
  wire [31:0] n557;
  wire n559;
  wire [31:0] n560;
  wire n562;
  wire n563;
  wire n566;
  wire [1:0] n567;
  wire n569;
  wire [31:0] n570;
  wire n572;
  wire [31:0] n573;
  wire n575;
  wire n576;
  wire n579;
  wire [31:0] n580;
  wire n582;
  wire [31:0] n583;
  wire n585;
  wire n586;
  wire n589;
  wire n590;
  wire n591;
  wire n592;
  wire [31:0] n594;
  wire [31:0] n596;
  wire [8:0] n597;
  wire [31:0] n598;
  wire [31:0] n599;
  wire n600;
  wire [31:0] n601;
  wire n603;
  wire [31:0] n604;
  wire n606;
  wire n607;
  wire n608;
  wire n609;
  wire n610;
  wire n611;
  wire n612;
  wire n614;
  wire n615;
  wire n616;
  wire n617;
  wire n618;
  wire n620;
  wire n621;
  wire [31:0] n622;
  wire [31:0] n623;
  wire n624;
  wire [31:0] n625;
  wire n627;
  wire n628;
  wire n630;
  wire n631;
  wire n633;
  wire n635;
  wire [31:0] n636;
  wire n638;
  wire [31:0] n639;
  wire [31:0] n640;
  wire n641;
  wire [31:0] n642;
  wire [31:0] n643;
  wire n644;
  wire n645;
  wire n646;
  wire n648;
  wire [31:0] n649;
  wire [31:0] n650;
  wire [31:0] n651;
  wire [31:0] n653;
  wire [31:0] n655;
  wire [30:0] n656;
  wire [8:0] n657;
  wire [31:0] n658;
  wire [31:0] n659;
  wire [31:0] n660;
  wire [31:0] n662;
  wire [30:0] n663;
  wire [8:0] n664;
  wire [8:0] n665;
  wire [31:0] n666;
  wire [31:0] n667;
  wire [31:0] n668;
  wire [30:0] n669;
  wire [8:0] n670;
  wire [8:0] n671;
  wire n672;
  wire n673;
  wire [8:0] n674;
  wire [31:0] n675;
  wire [31:0] n676;
  wire n677;
  wire n678;
  wire n679;
  wire [31:0] n680;
  wire [31:0] n682;
  wire [30:0] n683;
  wire [8:0] n684;
  wire [31:0] n685;
  wire [31:0] n687;
  wire [30:0] n688;
  wire [8:0] n689;
  wire [8:0] n690;
  wire n691;
  wire n692;
  wire [8:0] n695;
  wire [8:0] n696;
  wire n697;
  wire [31:0] n698;
  wire [31:0] n699;
  wire n700;
  wire [31:0] n701;
  wire [31:0] n702;
  wire n703;
  wire n704;
  wire n705;
  wire n707;
  wire [31:0] n708;
  wire [31:0] n709;
  wire [31:0] n710;
  wire [31:0] n712;
  wire [31:0] n714;
  wire [30:0] n715;
  wire [8:0] n716;
  wire [31:0] n717;
  wire [31:0] n718;
  wire [31:0] n719;
  wire [31:0] n721;
  wire [30:0] n722;
  wire [8:0] n723;
  wire [8:0] n724;
  wire [31:0] n725;
  wire [31:0] n726;
  wire [31:0] n727;
  wire [30:0] n728;
  wire [8:0] n729;
  wire [8:0] n730;
  wire n731;
  wire n732;
  wire [8:0] n733;
  wire n734;
  wire [8:0] n735;
  wire n736;
  wire [8:0] n737;
  wire [31:0] n738;
  wire [31:0] n740;
  wire [30:0] n741;
  wire [8:0] n742;
  wire [8:0] n743;
  wire [8:0] n744;
  wire [4:0] n745;
  wire n746;
  wire n747;
  wire [1:0] n748;
  wire n749;
  wire [4:0] n750;
  wire [4:0] n751;
  wire n752;
  wire n753;
  wire [8:0] n754;
  wire [8:0] n755;
  wire [8:0] n756;
  wire [11:0] n757;
  wire [8:0] n758;
  wire [8:0] n759;
  wire [8:0] n760;
  wire n761;
  wire n764;
  wire [8:0] n765;
  wire [1:0] n776;
  wire n777;
  wire [1:0] n778;
  wire [1:0] n779;
  wire [2:0] n780;
  wire n781;
  wire [4:0] n782;
  wire [4:0] n783;
  wire n784;
  wire [4:0] n785;
  wire n787;
  wire n788;
  wire n789;
  wire [8:0] n790;
  wire [8:0] n791;
  wire [8:0] n792;
  wire [11:0] n793;
  wire [8:0] n794;
  wire [8:0] n795;
  wire [11:0] n797;
  wire [8:0] n799;
  wire n801;
  wire n802;
  wire [8:0] n803;
  wire n804;
  wire n805;
  wire n806;
  wire [1:0] n808;
  wire [11:0] n809;
  wire [8:0] n810;
  wire [8:0] n811;
  wire n812;
  wire n813;
  wire n815;
  wire [8:0] n817;
  wire [7:0] igpu_dither_dout_r;
  wire [7:0] igpu_dither_dout_g;
  wire [7:0] igpu_dither_dout_b;
  wire n874;
  wire n875;
  wire n876;
  wire n877;
  wire n878;
  wire [31:0] n879;
  wire [31:0] n880;
  wire n881;
  wire n882;
  wire n884;
  wire n885;
  wire n886;
  wire [9:0] n887;
  wire [8:0] n888;
  reg [8:0] n889_vsync_vstart;
  wire n896;
  wire n897;
  wire n898;
  wire n899;
  wire n900;
  wire [1:0] n902;
  wire n905;
  wire n908;
  wire n911;
  wire n914;
  wire [3:0] n915;
  wire [2:0] n916;
  reg [2:0] n917;
  reg [3:0] n922;
  wire [2:0] n923;
  wire [3:0] n925;
  wire n926;
  wire [1:0] n928;
  wire n931;
  wire n934;
  wire n937;
  wire n940;
  wire [3:0] n941;
  wire [10:0] n942;
  reg [10:0] n943;
  wire [10:0] n944;
  wire n945;
  wire [9:0] n948;
  wire n952;
  wire [31:0] n954;
  wire [31:0] n955;
  wire [31:0] n957;
  wire n958;
  wire [31:0] n959;
  wire [31:0] n961;
  wire [3:0] n962;
  wire n964;
  wire [3:0] n966;
  wire [3:0] n968;
  wire [11:0] n970;
  wire [31:0] n973;
  wire [31:0] n975;
  wire [30:0] n976;
  wire [8:0] n977;
  wire [8:0] n978;
  wire [8:0] n979;
  wire n980;
  wire n981;
  wire n982;
  wire [8:0] n983;
  wire n984;
  wire n985;
  wire n986;
  wire [31:0] n987;
  wire [31:0] n989;
  wire [9:0] n990;
  wire n991;
  wire [9:0] n993;
  wire [10:0] n994;
  wire n995;
  wire [8:0] n997;
  wire [1:0] n998;
  wire [10:0] n999;
  wire [10:0] n1000;
  wire [8:0] n1001;
  wire [9:0] n1003;
  wire n1004;
  wire n1005;
  wire n1006;
  wire n1007;
  wire [9:0] n1008;
  wire n1009;
  wire n1010;
  wire n1011;
  wire n1012;
  wire [2:0] n1014;
  wire [11:0] n1016;
  wire [1:0] n1018;
  wire n1020;
  wire [2:0] n1022;
  wire [9:0] n1024;
  wire [9:0] n1026;
  wire [11:0] n1028;
  wire [1:0] n1030;
  wire [10:0] n1031;
  wire [10:0] n1032;
  wire [8:0] n1033;
  wire [8:0] n1034;
  wire n1036;
  wire [2:0] n1038;
  wire [9:0] n1039;
  wire [9:0] n1041;
  wire [9:0] n1043;
  wire [11:0] n1045;
  wire [1:0] n1047;
  wire n1049;
  wire [31:0] n1050;
  wire [31:0] n1051;
  wire [31:0] n1053;
  wire n1054;
  wire [11:0] n1055;
  wire n1056;
  wire n1058;
  wire [2:0] n1061;
  wire [2:0] n1062;
  wire [2:0] n1064;
  wire [2:0] n1066;
  wire n1067;
  wire n1068;
  wire n1069;
  wire n1071;
  wire n1073;
  wire n1074;
  wire [31:0] n1075;
  wire [31:0] n1076;
  wire [31:0] n1078;
  wire n1079;
  wire [1:0] n1082;
  wire [11:0] n1084;
  wire [11:0] n1085;
  wire n1086;
  wire [1:0] n1088;
  wire n1090;
  wire [2:0] n1092;
  wire n1093;
  wire n1094;
  wire n1095;
  wire n1096;
  wire [1:0] n1097;
  wire [31:0] n1098;
  wire n1100;
  wire [31:0] n1101;
  wire [31:0] n1102;
  wire n1103;
  wire n1104;
  wire [31:0] n1105;
  wire n1107;
  wire n1108;
  wire n1110;
  wire [2:0] n1112;
  wire n1114;
  wire [31:0] n1115;
  wire [31:0] n1116;
  wire [31:0] n1118;
  wire n1119;
  wire n1122;
  wire n1123;
  wire n1127;
  wire [10:0] n1129;
  wire [10:0] n1130;
  wire n1131;
  wire n1132;
  wire [7:0] n1136;
  wire [7:0] n1137;
  wire [7:0] n1138;
  wire n1139;
  wire n1140;
  wire n1141;
  wire n1145;
  wire n1146;
  wire n1147;
  wire n1148;
  wire n1149;
  wire [23:0] n1150;
  wire [23:0] n1151;
  wire [23:0] n1152;
  wire [23:0] n1153;
  wire [23:0] n1154;
  wire [23:0] n1155;
  wire [23:0] n1156;
  wire [23:0] n1157;
  wire [23:0] n1158;
  wire [23:0] n1159;
  wire [23:0] n1160;
  wire [31:0] n1161;
  wire n1163;
  wire [31:0] n1164;
  wire [31:0] n1166;
  wire [9:0] n1167;
  wire [9:0] n1168;
  wire [31:0] n1169;
  wire n1171;
  wire n1172;
  wire [31:0] n1173;
  wire [31:0] n1175;
  wire [9:0] n1176;
  wire n1177;
  wire [31:0] n1178;
  wire n1180;
  wire n1181;
  wire [31:0] n1182;
  wire [31:0] n1184;
  wire [9:0] n1185;
  wire [9:0] n1186;
  wire [9:0] n1187;
  wire [1:0] n1189;
  wire [11:0] n1191;
  wire [11:0] n1192;
  wire n1193;
  wire [1:0] n1195;
  wire n1197;
  wire [31:0] n1198;
  wire [31:0] n1200;
  wire [9:0] n1201;
  wire [2:0] n1203;
  wire [9:0] n1204;
  wire n1206;
  wire n1207;
  wire n1208;
  wire n1209;
  wire n1210;
  wire n1211;
  wire [23:0] n1212;
  wire [23:0] n1213;
  wire n1214;
  wire n1215;
  wire n1216;
  wire n1217;
  wire [9:0] n1218;
  wire n1219;
  wire n1220;
  wire [1:0] n1221;
  wire [31:0] n1222;
  wire n1224;
  wire n1225;
  wire [10:0] n1227;
  wire [31:0] n1228;
  wire n1230;
  wire n1232;
  wire n1233;
  wire [2:0] n1236;
  wire [10:0] n1237;
  wire [2:0] n1239;
  wire n1240;
  wire [2:0] n1241;
  wire n1243;
  wire [9:0] n1245;
  wire [10:0] n1247;
  wire [10:0] n1249;
  wire [10:0] n1250;
  wire n1251;
  wire [4:0] n1252;
  wire [2:0] n1253;
  wire [7:0] n1254;
  wire [4:0] n1255;
  wire [2:0] n1256;
  wire [7:0] n1257;
  wire [4:0] n1258;
  wire [2:0] n1259;
  wire [7:0] n1260;
  wire [4:0] n1261;
  wire [2:0] n1262;
  wire [7:0] n1263;
  wire [4:0] n1264;
  wire [2:0] n1265;
  wire [7:0] n1266;
  wire [4:0] n1267;
  wire [2:0] n1268;
  wire [7:0] n1269;
  wire [7:0] n1270;
  wire [7:0] n1271;
  wire [7:0] n1272;
  wire n1274;
  wire [7:0] n1275;
  wire [7:0] n1276;
  wire n1278;
  wire [7:0] n1279;
  wire n1281;
  wire [7:0] n1282;
  wire n1284;
  wire [10:0] n1286;
  wire [7:0] n1287;
  wire [7:0] n1288;
  wire n1290;
  wire [5:0] n1291;
  reg [10:0] n1293;
  reg [7:0] n1295;
  reg [7:0] n1297;
  reg [7:0] n1299;
  reg [9:0] n1301;
  reg n1307;
  reg [2:0] n1314;
  reg [2:0] n1318;
  wire n1320;
  wire [3:0] n1321;
  reg [10:0] n1323;
  wire n1324;
  reg n1326;
  wire [23:0] n1327;
  reg [23:0] n1329;
  wire n1330;
  reg n1332;
  wire [8:0] n1333;
  reg [8:0] n1335;
  reg n1337;
  reg [2:0] n1339;
  reg [7:0] n1341;
  reg [7:0] n1343;
  reg [7:0] n1345;
  reg [9:0] n1347;
  reg [9:0] n1349;
  reg [9:0] n1351;
  reg [9:0] n1353;
  reg n1356;
  reg n1358;
  reg [11:0] n1360;
  reg [1:0] n1362;
  reg [2:0] n1364;
  reg [2:0] n1366;
  wire [31:0] n1369;
  wire [31:0] n1370;
  wire n1371;
  wire n1373;
  wire n1374;
  wire [11:0] n1376;
  wire [31:0] n1377;
  wire n1379;
  wire [31:0] n1380;
  wire [31:0] n1382;
  wire [11:0] n1383;
  wire [31:0] n1384;
  wire n1386;
  wire n1388;
  wire n1389;
  wire [11:0] n1390;
  wire [31:0] n1391;
  wire n1393;
  wire n1394;
  wire n1395;
  wire n1396;
  wire n1397;
  wire n1398;
  wire n1399;
  wire n1400;
  wire n1401;
  wire [11:0] n1403;
  wire [8:0] n1406;
  wire [31:0] n1408;
  wire [31:0] n1409;
  wire n1410;
  wire [31:0] n1411;
  wire [31:0] n1412;
  wire n1413;
  wire n1415;
  wire n1416;
  wire [31:0] n1417;
  wire [31:0] n1418;
  wire [31:0] n1420;
  wire n1421;
  wire n1423;
  wire n1425;
  wire n1426;
  wire n1427;
  wire n1428;
  wire [10:0] n1429;
  wire [2:0] n1430;
  wire [1:0] n1431;
  wire n1432;
  wire n1433;
  wire n1434;
  wire [1:0] n1435;
  wire [1:0] n1436;
  wire n1437;
  wire [23:0] n1438;
  wire [23:0] n1439;
  wire n1440;
  wire [8:0] n1441;
  wire n1442;
  wire n1443;
  wire [2:0] n1445;
  wire [7:0] n1446;
  wire [7:0] n1447;
  wire [7:0] n1448;
  wire [3:0] n1450;
  wire [9:0] n1451;
  wire [9:0] n1452;
  wire [9:0] n1453;
  wire [9:0] n1454;
  wire n1456;
  wire n1458;
  wire [11:0] n1460;
  wire [11:0] n1461;
  wire [11:0] n1462;
  wire [1:0] n1463;
  wire [2:0] n1465;
  wire [2:0] n1466;
  wire [8:0] n1468;
  wire [2:0] n1471;
  wire [20:0] n1472;
  wire [8:0] n1512;
  wire [38:0] n1513;
  wire [94:0] n1514;
  wire [34:0] n1515;
  reg n1516;
  reg [8:0] n1517;
  reg [38:0] n1518;
  reg [10:0] n1519;
  reg [2:0] n1520;
  reg [23:0] n1521;
  reg n1522;
  reg [20:0] n1523;
  reg [2:0] n1524;
  (* ASYNC_REG = "TRUE" *) reg [79:0] n1525;
  (* ASYNC_REG = "TRUE" *) reg [79:0] n1526;
  reg [79:0] n1527;
  reg n1528;
  wire n1529;
  reg n1530;
  reg n1531;
  reg n1532;
  reg n1533;
  reg n1534;
  reg n1535;
  reg n1536;
  reg n1537;
  reg n1538;
  // Hold the video domain in reset during synchronizer fill. Otherwise the
  // first three unknown reset samples poison linein before its first fetch.
  initial begin
    n1536 = 1'b1;
    n1537 = 1'b1;
    n1538 = 1'b1;
  end
  reg n1539;
  reg n1540;
  reg n1541;
  reg n1542;
  reg n1543;
  reg n1544;
  reg n1545;
  reg n1546;
  reg n1547;
  reg [8:0] n1548;
  reg [8:0] n1549;
  reg [4:0] n1550;
  reg n1551;
  reg n1552;
  reg n1553;
  reg n1554;
  reg n1555;
  reg [38:0] n1556;
  reg [38:0] n1557;
  wire [8:0] n1558;
  reg [8:0] n1559;
  wire [8:0] n1560;
  reg [8:0] n1561;
  wire n1562;
  reg n1563;
  reg [9:0] n1564;
  reg [8:0] n1565;
  reg [11:0] n1566;
  reg [8:0] n1567;
  reg [8:0] n1568;
  reg [11:0] n1569;
  reg [8:0] n1570;
  reg n1571;
  reg n1572;
  reg [8:0] n1573;
  reg n1574;
  reg n1575;
  reg n1576;
  reg [1:0] n1577;
  reg [11:0] n1578;
  reg [8:0] n1579;
  reg [8:0] n1580;
  reg [8:0] n1581;
  reg [8:0] n1582;
  reg [8:0] n1583;
  reg n1584;
  reg n1585;
  reg n1586;
  reg n1587;
  reg n1588;
  reg [8:0] n1589;
  reg [2:0] n1590;
  reg [7:0] n1591;
  reg [7:0] n1592;
  reg [7:0] n1593;
  reg [3:0] n1594;
  reg [3:0] n1595;
  reg [9:0] n1596;
  reg [9:0] n1597;
  reg [9:0] n1598;
  reg [9:0] n1599;
  reg n1600;
  reg n1601;
  reg n1602;
  reg [11:0] n1603;
  reg [11:0] n1604;
  reg [11:0] n1605;
  reg [1:0] n1606;
  reg [2:0] n1607;
  reg [2:0] n1608;
  reg [8:0] n1609;
  assign allowunpause1x = n1516; //(module output)
  assign videoout_reports_1x_vsync = n3; //(module output)
  assign videoout_reports_1x_irq_vblank = n4; //(module output)
  assign videoout_reports_1x_hblank_tmr = n5; //(module output)
  assign videoout_reports_1x_gpustat_interlacefield = n6; //(module output)
  assign videoout_reports_1x_gpustat_drawingoddline = n7; //(module output)
  assign videoout_reports_1x_invsync = n8; //(module output)
  assign videoout_reports_1x_interlaceddisplayfield = n9; //(module output)
  assign videoout_reports_1x_activelinelsb = n10; //(module output)
  assign videoout_reports_1x_dotclock = n11; //(module output)
  assign videoout_request_2x_fetch = n14; //(module output)
  assign videoout_request_2x_fetchsize = n15; //(module output)
  assign videoout_request_2x_lineinnext = n16; //(module output)
  assign videoout_request_2x_xpos = n17; //(module output)
  assign videoout_request_2x_linedisp = n18; //(module output)
  assign videoout_request_vid_fetch = n21; //(module output)
  assign videoout_request_vid_fetchsize = n22; //(module output)
  assign videoout_request_vid_lineinnext = n23; //(module output)
  assign videoout_request_vid_xpos = n24; //(module output)
  assign videoout_request_vid_linedisp = n25; //(module output)
  assign videoout_readaddr = n1519; //(module output)
  assign videoout_out_hsync = n29; //(module output)
  assign videoout_out_vsync = n30; //(module output)
  assign videoout_out_hblank = n31; //(module output)
  assign videoout_out_vblank = n32; //(module output)
  assign videoout_out_displaywidth = n33; //(module output)
  assign videoout_out_displayheight = n34; //(module output)
  assign videoout_out_displaywidthreal = n35; //(module output)
  assign videoout_out_displayheightreal = n36; //(module output)
  assign videoout_out_displayoffsetx = n37; //(module output)
  assign videoout_out_displayoffsety = n38; //(module output)
  assign videoout_out_ce = n39; //(module output)
  assign videoout_out_interlace = n40; //(module output)
  assign videoout_out_r = n41; //(module output)
  assign videoout_out_g = n42; //(module output)
  assign videoout_out_b = n43; //(module output)
  assign videoout_out_ispal = n44; //(module output)
  assign videoout_out_hresmode = n45; //(module output)
  assign videoout_ss_out_interlaceddisplayfield = n48; //(module output)
  assign videoout_ss_out_nexthcount = n49; //(module output)
  assign videoout_ss_out_vpos = n50; //(module output)
  assign videoout_ss_out_vdisp = n51; //(module output)
  assign videoout_ss_out_invsync = n52; //(module output)
  assign videoout_ss_out_activelinelsb = n53; //(module output)
  assign videoout_ss_out_gpustat_interlacefield = n54; //(module output)
  assign videoout_ss_out_gpustat_drawingoddline = n55; //(module output)
  assign n1 = {videoout_settings_1x_render24, videoout_settings_1x_dither24, videoout_settings_1x_hcrop, videoout_settings_1x_vcrop, videoout_settings_1x_fixedvblank, videoout_settings_1x_rotate180, videoout_settings_1x_syncinterlace, videoout_settings_1x_pal60, videoout_settings_1x_vdisplayrange, videoout_settings_1x_hdisplayrange, videoout_settings_1x_vramrange, videoout_settings_1x_gpustat_displaydisable, videoout_settings_1x_gpustat_colordepth24, videoout_settings_1x_gpustat_horres1, videoout_settings_1x_gpustat_horres2, videoout_settings_1x_gpustat_vertinterlace, videoout_settings_1x_gpustat_palvideomode, videoout_settings_1x_gpustat_verres};
  assign n3 = n1517[0]; // extract
  assign n4 = n1517[1]; // extract
  assign n5 = n1517[2]; // extract
  assign n6 = n1517[3]; // extract
  assign n7 = n1517[4]; // extract
  assign n8 = n1517[5]; // extract
  assign n9 = n1517[6]; // extract
  assign n10 = n1517[7]; // extract
  assign n11 = n1517[8]; // extract
  assign n14 = n1518[0]; // extract
  assign n15 = n1518[10:1]; // extract
  assign n16 = n1518[19:11]; // extract
  assign n17 = n1518[29:20]; // extract
  assign n18 = n1518[38:30]; // extract
  assign n21 = videoout_request[0]; // extract
  assign n22 = videoout_request[10:1]; // extract
  assign n23 = videoout_request[19:11]; // extract
  assign n24 = videoout_request[29:20]; // extract
  assign n25 = videoout_request[38:30]; // extract
  assign n29 = n1514[0]; // extract
  assign n30 = n1514[1]; // extract
  assign n31 = n1514[2]; // extract
  assign n32 = n1514[3]; // extract
  assign n33 = n1514[14:4]; // extract
  assign n34 = n1514[24:15]; // extract
  assign n35 = n1514[35:25]; // extract
  assign n36 = n1514[45:36]; // extract
  assign n37 = n1514[55:46]; // extract
  assign n38 = n1514[64:56]; // extract
  assign n39 = n1514[65]; // extract
  assign n40 = n1514[66]; // extract
  assign n41 = n1514[74:67]; // extract
  assign n42 = n1514[82:75]; // extract
  assign n43 = n1514[90:83]; // extract
  assign n44 = n1514[91]; // extract
  assign n45 = n1514[94:92]; // extract
  assign n46 = {videoout_ss_in_gpustat_drawingoddline, videoout_ss_in_gpustat_interlacefield, videoout_ss_in_activelinelsb, videoout_ss_in_invsync, videoout_ss_in_vdisp, videoout_ss_in_vpos, videoout_ss_in_nexthcount, videoout_ss_in_interlaceddisplayfield};
  assign n48 = n1515[0]; // extract
  assign n49 = n1515[12:1]; // extract
  assign n50 = n1515[21:13]; // extract
  assign n51 = n1515[30:22]; // extract
  assign n52 = n1515[31]; // extract
  assign n53 = n1515[32]; // extract
  assign n54 = n1515[33]; // extract
  assign n55 = n1515[34]; // extract
  assign videoout_settings_s2 = n1525; // (signal)
  assign videoout_settings_s1 = n1526; // (signal)
  assign videoout_settings = n1527; // (signal)
  always @*
    geometry_locked = n1528; // (isignal)
  initial
    geometry_locked = 1'b0;
  always @*
    reset_seen = n1530; // (isignal)
  initial
    reset_seen = 1'b0;
  always @*
    scan_ready = n1531; // (isignal)
  initial
    scan_ready = 1'b0;
  assign ce_s2 = n1532; // (signal)
  assign ce_s1 = n1533; // (signal)
  assign ce = n1534; // (signal)
  assign ce_1 = n1535; // (signal)
  assign reset_s2 = n1536; // (signal)
  assign reset_s1 = n1537; // (signal)
  assign reset = n1538; // (signal)
  assign softreset_s2 = n1539; // (signal)
  assign softreset_s1 = n1540; // (signal)
  assign softreset = n1541; // (signal)
  assign savestate_pause_s2 = n1542; // (signal)
  assign savestate_pause_s1 = n1543; // (signal)
  assign savestate_pause = n1544; // (signal)
  assign system_paused_s2 = n1545; // (signal)
  assign system_paused_s1 = n1546; // (signal)
  assign system_paused = n1547; // (signal)
  assign videoout_reports_s2 = n1548; // (signal)
  assign videoout_reports_s1 = n1549; // (signal)
  assign videoout_reports = n1512; // (signal)
  assign allowunpause = n1553; // (signal)
  assign allowunpause_s1 = n1554; // (signal)
  assign allowunpause_s2 = n1555; // (signal)
  always @*
    videoout_request_s2 = n1556; // (isignal)
  initial
    videoout_request_s2 = 39'b000000000000000000000000000000000000000;
  always @*
    videoout_request_s1 = n1557; // (isignal)
  initial
    videoout_request_s1 = 39'b000000000000000000000000000000000000000;
  always @*
    videoout_request = n1513; // (isignal)
  initial
    videoout_request = 39'b000000000000000000000000000000000000000;
  always @*
    linemax = n1564; // (isignal)
  initial
    linemax = 10'b1000000000;
  always @*
    linein = n1565; // (isignal)
  initial
    linein = 9'b000000000;
  assign nexthcount = n1566; // (signal)
  assign vpos = n1567; // (signal)
  assign vdisp = n1568; // (signal)
  assign nexthcount_pause = n1569; // (signal)
  assign vpos_pause = n1570; // (signal)
  always @*
    field_pause = n1571; // (isignal)
  initial
    field_pause = 1'b0;
  always @*
    activelsbpause = n1572; // (isignal)
  initial
    activelsbpause = 1'b0;
  assign vdisp_pause = n1573; // (signal)
  always @*
    invsync_pause = n1574; // (isignal)
  initial
    invsync_pause = 1'b0;
  always @*
    gpustat_interlacefield_pause = n1575; // (isignal)
  initial
    gpustat_interlacefield_pause = 1'b0;
  always @*
    gpustat_drawingoddline_pause = n1576; // (isignal)
  initial
    gpustat_drawingoddline_pause = 1'b0;
  always @*
    unpausecnt = n1577; // (isignal)
  initial
    unpausecnt = 2'b00;
  assign htotal = n1578; // (signal)
  assign vtotal = n1579; // (signal)
  assign vdisplaystart = n1580; // (signal)
  assign vdisplayend = n1581; // (signal)
  always @*
    vdisplaycnt = n1582; // (isignal)
  initial
    vdisplaycnt = 9'b000000000;
  always @*
    vdisplaymax = n1583; // (isignal)
  initial
    vdisplaymax = 9'b011101111;
  always @*
    interlacefieldn = n1584; // (isignal)
  initial
    interlacefieldn = 1'b0;
  always @*
    mode480i_1 = n1585; // (isignal)
  initial
    mode480i_1 = 1'b0;
  always @*
    vblankfixed = n1586; // (isignal)
  initial
    vblankfixed = 1'b0;
  always @*
    nodraw = n1587; // (isignal)
  initial
    nodraw = 1'b0;
  always @*
    newlinetrigger = n1588; // (isignal)
  initial
    newlinetrigger = 1'b0;
  always @*
    nextlinecalcsaved = n1589; // (isignal)
  initial
    nextlinecalcsaved = 9'b000000000;
  always @*
    state = n1590; // (isignal)
  initial
    state = 3'b000;
  always @*
    pixeldata_r = n1591; // (isignal)
  initial
    pixeldata_r = 8'b00000000;
  always @*
    pixeldata_g = n1592; // (isignal)
  initial
    pixeldata_g = 8'b00000000;
  always @*
    pixeldata_b = n1593; // (isignal)
  initial
    pixeldata_b = 8'b00000000;
  always @*
    pixeldatadither_r = igpu_dither_dout_r; // (isignal)
  initial
    pixeldatadither_r = 8'b00000000;
  always @*
    pixeldatadither_g = igpu_dither_dout_g; // (isignal)
  initial
    pixeldatadither_g = 8'b00000000;
  always @*
    pixeldatadither_b = igpu_dither_dout_b; // (isignal)
  initial
    pixeldatadither_b = 8'b00000000;
  always @*
    clkdiv = n1594; // (isignal)
  initial
    clkdiv = 4'b0100;
  always @*
    clkcnt = n1595; // (isignal)
  initial
    clkcnt = 4'b0000;
  always @*
    xmax = n1596; // (isignal)
  initial
    xmax = 10'b0100000000;
  always @*
    xpos = n1597; // (isignal)
  initial
    xpos = 10'b0100000000;
  always @*
    xcount = n1598; // (isignal)
  initial
    xcount = 10'b0100000000;
  always @*
    readaddrcount = n1599; // (isignal)
  initial
    readaddrcount = 10'b0000000000;
  always @*
    rotate180 = n1600; // (isignal)
  initial
    rotate180 = 1'b0;
  always @*
    ditherce = n1601; // (isignal)
  initial
    ditherce = 1'b0;
  always @*
    ditherfirstline = n1602; // (isignal)
  initial
    ditherfirstline = 1'b0;
  assign hsync_start = n1603; // (signal)
  assign hsync_end = n1604; // (signal)
  always @*
    hcropcount = n1605; // (isignal)
  initial
    hcropcount = 12'b000000000000;
  always @*
    hcroppixels = n1606; // (isignal)
  initial
    hcroppixels = 2'b00;
  always @*
    readstate = n1607; // (isignal)
  initial
    readstate = 3'b000;
  always @*
    readstate24 = n1608; // (isignal)
  initial
    readstate24 = 3'b010;
  assign n102 = n1514[1]; // extract
  assign n103 = n102 & reset_seen;
  assign n104 = videoout_reports[5]; // extract
  assign n105 = {23'b0, vdisplaycnt};  // uext
  assign n106 = {23'b0, vdisplaymax};  // uext
  assign n107 = $signed(n105) >= $signed(n106);
  assign n108 = n104 | n107;
  assign n109 = n108 & n103;
  assign n111 = n109 ? 1'b1 : scan_ready;
  assign n113 = savestate_pause ? 1'b0 : n111;
  assign n117 = reset ? 1'b0 : n113;
  assign n118 = n1514[1]; // extract
  assign n119 = videoout_reports[5]; // extract
  assign n120 = ~n119;
  assign n121 = geometry_locked | n120;
  assign n122 = videoout_settings[70:51]; // extract
  assign n123 = videoout_settings[50:27]; // extract
  assign n124 = videoout_settings[5:4]; // extract
  assign n125 = videoout_settings[3]; // extract
  assign n126 = videoout_settings[0]; // extract
  assign n127 = videoout_settings[2]; // extract
  assign n128 = videoout_settings[1]; // extract
  assign n129 = {n124, n125, n127, n128, n126};
  assign n130 = {n122, n123};
  assign n131 = videoout_settings_s1[5:0]; // extract
  assign n132 = n121 ? n129 : n131;
  assign n133 = videoout_settings_s1[70:27]; // extract
  assign n134 = n121 ? n130 : n133;
  assign n135 = videoout_settings_s1[5:0]; // extract
  assign n136 = n118 ? n135 : n132;
  assign n137 = videoout_settings_s1[70:27]; // extract
  assign n138 = n118 ? n137 : n134;
  assign n140 = n118 ? 1'b1 : geometry_locked;
  assign n141 = videoout_settings_s1[5:0]; // extract
  assign n142 = reset ? n141 : n136;
  assign n143 = videoout_settings_s1[70:27]; // extract
  assign n144 = reset ? n143 : n138;
  assign n146 = videoout_settings_s1[79:71]; // extract
  assign n147 = videoout_settings_s1[26:6]; // extract
  assign n149 = reset ? 1'b0 : n140;
  assign n152 = {n146, n144, n147, n142};
  assign n194 = n1514[1]; // extract
  assign n195 = n1514[65]; // extract
  assign n196 = videoout_settings[1]; // extract
  assign n198 = {1'b0, xmax};  // uext
  assign n212 = videoout_settings[1]; // extract
  assign n213 = videoout_settings[71]; // extract
  assign n216 = n213 ? 9'b100000000 : 9'b100100000;
  assign n218 = n212 ? n216 : 9'b011110000;
  assign n219 = videoout_settings[0]; // extract
  assign n220 = {23'b0, vdisplayend};  // uext
  assign n221 = {23'b0, vdisplaystart};  // uext
  assign n222 = n220 - n221;
  assign n224 = $signed(n222) * $signed(32'b00000000000000000000000000000010); // smul
  assign n225 = n224[9:0];  // trunc
  assign n226 = {23'b0, vdisplayend};  // uext
  assign n227 = {23'b0, vdisplaystart};  // uext
  assign n228 = n226 - n227;
  assign n229 = n228[9:0];  // trunc
  assign n230 = n219 ? n225 : n229;
  assign n231 = videoout_settings[60:51]; // extract
  assign n233 = n231[8:0];  // trunc
  assign n234 = videoout_settings[70:61]; // extract
  assign n236 = n234[8:0];  // trunc
  assign n237 = videoout_settings[71]; // extract
  assign n238 = videoout_settings[70:61]; // extract
  assign n240 = $unsigned(n238) > $unsigned(10'b0100000100);
  assign n241 = n240 & n237;
  assign n242 = videoout_settings[70:61]; // extract
  assign n243 = {21'b0, n242};  // uext
  assign n244 = {1'b0, n243};  // uext
  assign n246 = n244 - 32'b00000000000000000000000100000100;
  assign n247 = n246[7:0];  // trunc
  assign n248 = {24'b0, n247};  // uext
  assign n249 = videoout_settings[60:51]; // extract
  assign n250 = {21'b0, n249};  // uext
  assign n251 = {1'b0, n250};  // uext
  assign n252 = $signed(n248) < $signed(n251);
  assign n253 = videoout_settings[60:51]; // extract
  assign n254 = {21'b0, n253};  // uext
  assign n255 = {1'b0, n254};  // uext
  assign n256 = {24'b0, n247};  // uext
  assign n257 = n255 - n256;
  assign n258 = n257[8:0];  // trunc
  assign n259 = videoout_settings[70:61]; // extract
  assign n260 = {21'b0, n259};  // uext
  assign n261 = {1'b0, n260};  // uext
  assign n262 = {24'b0, n247};  // uext
  assign n263 = n261 - n262;
  assign n264 = n263[8:0];  // trunc
  assign n266 = n252 ? n258 : 9'b000000101;
  assign n268 = n252 ? n264 : 9'b100000100;
  assign n269 = n241 ? n266 : n233;
  assign n270 = n241 ? n268 : n236;
  assign n273 = n46[0]; // extract
  assign n274 = n46[12:1]; // extract
  assign n276 = n46[21:13]; // extract
  assign n278 = n46[31]; // extract
  assign n279 = n46[32]; // extract
  assign n280 = n46[34]; // extract
  assign n281 = n46[33]; // extract
  assign n282 = n46[30:22]; // extract
  assign n284 = ~ce;
  assign n285 = n284 & ce_1;
  assign n286 = videoout_reports[6]; // extract
  assign n287 = videoout_reports[7]; // extract
  assign n288 = videoout_reports[5]; // extract
  assign n289 = videoout_reports[3]; // extract
  assign n290 = videoout_reports[4]; // extract
  assign n291 = n285 ? nexthcount : nexthcount_pause;
  assign n292 = n285 ? vpos : vpos_pause;
  assign n293 = n285 ? n286 : field_pause;
  assign n294 = n285 ? n287 : activelsbpause;
  assign n295 = n285 ? vdisp : vdisp_pause;
  assign n296 = n285 ? n288 : invsync_pause;
  assign n297 = n285 ? n289 : gpustat_interlacefield_pause;
  assign n298 = n285 ? n290 : gpustat_drawingoddline_pause;
  assign n299 = {30'b0, unpausecnt};  // uext
  assign n301 = $signed(n299) > $signed(32'b00000000000000000000000000000000);
  assign n302 = {30'b0, unpausecnt};  // uext
  assign n304 = n302 - 32'b00000000000000000000000000000001;
  assign n305 = n304[1:0];  // trunc
  assign n307 = n301 ? allowunpause : 1'b0;
  assign n308 = n301 ? n305 : unpausecnt;
  assign n309 = {23'b0, vpos_pause};  // uext
  assign n310 = {23'b0, vpos};  // uext
  assign n311 = n309 == n310;
  assign n312 = {20'b0, nexthcount_pause};  // uext
  assign n313 = {20'b0, nexthcount};  // uext
  assign n314 = n312 == n313;
  assign n315 = n314 & n311;
  assign n316 = videoout_reports[6]; // extract
  assign n317 = n316 == field_pause;
  assign n318 = n317 & n315;
  assign n319 = softreset | n318;
  assign n321 = n319 ? 1'b1 : n307;
  assign n323 = n319 ? 2'b11 : n308;
  assign n324 = videoout_settings[1]; // extract
  assign n325 = videoout_settings[71]; // extract
  assign n326 = ~n325;
  assign n327 = n326 & n324;
  assign n328 = videoout_settings[2]; // extract
  assign n329 = ~n328;
  assign n330 = videoout_settings[72]; // extract
  assign n331 = n329 | n330;
  assign n332 = ~interlacefieldn;
  assign n335 = n332 ? 9'b100111001 : 9'b100111000;
  assign n337 = n331 ? 9'b100111010 : n335;
  assign n338 = videoout_settings[2]; // extract
  assign n339 = ~n338;
  assign n340 = ~interlacefieldn;
  assign n341 = n339 | n340;
  assign n342 = videoout_settings[72]; // extract
  assign n343 = n341 | n342;
  assign n346 = n343 ? 9'b100000111 : 9'b100000110;
  assign n349 = n327 ? 12'b110101001110 : 12'b110101010101;
  assign n350 = n327 ? n337 : n346;
  assign n351 = videoout_settings[0]; // extract
  assign n352 = videoout_settings[2]; // extract
  assign n353 = n352 & n351;
  assign n356 = n353 ? 1'b1 : 1'b0;
  assign n358 = {23'b0, vdisp};  // uext
  assign n360 = n358 + 32'b00000000000000000000000000000001;
  assign n361 = n360[8:0];  // trunc
  assign n362 = ~mode480i_1;
  assign n363 = n356 & n362;
  assign n364 = videoout_reports[4]; // extract
  assign n365 = videoout_reports[4]; // extract
  assign n366 = videoout_reports[3]; // extract
  assign n367 = n363 ? n365 : n366;
  assign n368 = videoout_reports[6]; // extract
  assign n369 = n363 ? n364 : n368;
  assign n370 = {20'b0, nexthcount};  // uext
  assign n372 = $signed(n370) > $signed(32'b00000000000000000000000000000001);
  assign n373 = {20'b0, nexthcount};  // uext
  assign n375 = n373 - 32'b00000000000000000000000000000001;
  assign n376 = n375[11:0];  // trunc
  assign n377 = {23'b0, vpos};  // uext
  assign n379 = n377 + 32'b00000000000000000000000000000001;
  assign n380 = n379[8:0];  // trunc
  assign n381 = {23'b0, vpos};  // uext
  assign n383 = n381 + 32'b00000000000000000000000000000001;
  assign n384 = {23'b0, vtotal};  // uext
  assign n385 = n383 == n384;
  assign n387 = n385 ? 9'b000000000 : n380;
  assign n388 = n1514[1]; // extract
  assign n390 = n388 ? 9'b000000000 : n361;
  assign n391 = {23'b0, vdisp};  // uext
  assign n393 = n391 != 32'b00000000000000000000000000000000;
  assign n394 = {23'b0, n390};  // uext
  assign n396 = n394 == 32'b00000000000000000000000000000000;
  assign n397 = n396 & n393;
  assign n398 = videoout_settings[2]; // extract
  assign n399 = videoout_reports[3]; // extract
  assign n400 = ~n399;
  assign n402 = n398 ? n400 : 1'b0;
  assign n403 = n397 ? n402 : n367;
  assign n404 = {23'b0, vdisplaycnt};  // uext
  assign n405 = {23'b0, vdisplaymax};  // uext
  assign n406 = $signed(n404) < $signed(n405);
  assign n407 = {23'b0, vdisplaycnt};  // uext
  assign n409 = n407 + 32'b00000000000000000000000000000001;
  assign n410 = n409[8:0];  // trunc
  assign n411 = n406 ? n410 : vdisplaycnt;
  assign n412 = videoout_reports[5]; // extract
  assign n413 = {23'b0, n390};  // uext
  assign n414 = {23'b0, vdisplaystart};  // uext
  assign n415 = n413 == n414;
  assign n416 = {23'b0, n390};  // uext
  assign n417 = {23'b0, vdisplayend};  // uext
  assign n418 = n416 == n417;
  assign n419 = {23'b0, n390};  // uext
  assign n421 = n419 == 32'b00000000000000000000000000000000;
  assign n422 = n418 | n421;
  assign n424 = n422 ? 1'b1 : n412;
  assign n426 = n415 ? 9'b000000000 : n411;
  assign n428 = n415 ? 1'b0 : n424;
  assign n429 = ~n428;
  assign n430 = videoout_settings[0]; // extract
  assign n431 = videoout_reports[6]; // extract
  assign n432 = {23'b0, n390};  // uext
  assign n433 = {23'b0, vdisplaystart};  // uext
  assign n434 = n432 - n433;
  assign n436 = $signed(n434) * $signed(32'b00000000000000000000000000000010); // smul
  assign n438 = n436 + 32'b00000000000000000000000000000001;
  assign n439 = n438[30:0];  // trunc
  assign n440 = n439[8:0];  // trunc
  assign n441 = {23'b0, n390};  // uext
  assign n442 = {23'b0, vdisplaystart};  // uext
  assign n443 = n441 - n442;
  assign n445 = $signed(n443) * $signed(32'b00000000000000000000000000000010); // smul
  assign n446 = n445[30:0];  // trunc
  assign n447 = n446[8:0];  // trunc
  assign n448 = n431 ? n440 : n447;
  assign n449 = {23'b0, n390};  // uext
  assign n450 = {23'b0, vdisplaystart};  // uext
  assign n451 = n449 - n450;
  assign n452 = n451[30:0];  // trunc
  assign n453 = n452[8:0];  // trunc
  assign n454 = n430 ? n448 : n453;
  assign n455 = n429 ? n454 : linein;
  assign n457 = videoout_reports[6]; // extract
  assign n458 = videoout_reports[5]; // extract
  assign n459 = n428 != n458;
  assign n462 = videoout_reports[3]; // extract
  assign n463 = ~n462;
  assign n465 = n356 ? n463 : 1'b0;
  assign n466 = n470 ? 1'b1 : 1'b0;
  assign n467 = videoout_request[0]; // extract
  assign n468 = n474 ? 1'b0 : n467;
  assign n469 = n475 ? n465 : n457;
  assign n470 = n428 & n459;
  assign n471 = videoout_reports[5]; // extract
  assign n472 = n459 ? n428 : n471;
  assign n474 = n428 & n459;
  assign n475 = n428 & n459;
  assign n477 = videoout_settings[18]; // extract
  assign n478 = ~n477;
  assign n479 = n469 & n478;
  assign n481 = n479 ? 1'b1 : 1'b0;
  assign n482 = videoout_settings[18]; // extract
  assign n483 = ~n469;
  assign n484 = n483 & n482;
  assign n486 = n484 ? 1'b1 : n481;
  assign n488 = videoout_settings[18]; // extract
  assign n489 = ~n488;
  assign n490 = {23'b0, n390};  // uext
  assign n491 = n490[0]; // extract
  assign n492 = {31'b0, n491};  // uext
  assign n494 = n492 == 32'b00000000000000000000000000000001;
  assign n495 = n494 & n489;
  assign n497 = n495 ? 1'b1 : 1'b0;
  assign n498 = videoout_settings[18]; // extract
  assign n499 = {23'b0, n390};  // uext
  assign n500 = n499[0]; // extract
  assign n501 = {31'b0, n500};  // uext
  assign n503 = n501 == 32'b00000000000000000000000000000000;
  assign n504 = n503 & n498;
  assign n506 = n504 ? 1'b1 : n497;
  assign n507 = videoout_reports[4]; // extract
  assign n508 = n356 ? n507 : n506;
  assign n509 = n356 ? n486 : 1'b0;
  assign n511 = n428 ? 1'b0 : n508;
  assign n512 = videoout_settings[1]; // extract
  assign n513 = videoout_settings[71]; // extract
  assign n514 = ~n513;
  assign n515 = n514 & n512;
  assign n516 = videoout_settings[76:75]; // extract
  assign n518 = n516 == 2'b01;
  assign n519 = {23'b0, n390};  // uext
  assign n521 = $signed(n519) >= $signed(32'b00000000000000000000000000011100);
  assign n522 = {23'b0, n390};  // uext
  assign n524 = $signed(n522) < $signed(32'b00000000000000000000000100101010);
  assign n525 = n524 & n521;
  assign n528 = n525 ? 1'b0 : 1'b1;
  assign n529 = videoout_settings[76:75]; // extract
  assign n531 = n529 == 2'b10;
  assign n532 = {23'b0, n390};  // uext
  assign n534 = $signed(n532) >= $signed(32'b00000000000000000000000000100011);
  assign n535 = {23'b0, n390};  // uext
  assign n537 = $signed(n535) < $signed(32'b00000000000000000000000100100011);
  assign n538 = n537 & n534;
  assign n541 = n538 ? 1'b0 : 1'b1;
  assign n542 = {23'b0, n390};  // uext
  assign n544 = $signed(n542) >= $signed(32'b00000000000000000000000000010011);
  assign n545 = {23'b0, n390};  // uext
  assign n547 = $signed(n545) < $signed(32'b00000000000000000000000100110011);
  assign n548 = n547 & n544;
  assign n551 = n548 ? 1'b0 : 1'b1;
  assign n552 = n531 ? n541 : n551;
  assign n553 = n518 ? n528 : n552;
  assign n554 = videoout_settings[76:75]; // extract
  assign n556 = n554 == 2'b01;
  assign n557 = {23'b0, n390};  // uext
  assign n559 = $signed(n557) >= $signed(32'b00000000000000000000000000011000);
  assign n560 = {23'b0, n390};  // uext
  assign n562 = $signed(n560) < $signed(32'b00000000000000000000000011111000);
  assign n563 = n562 & n559;
  assign n566 = n563 ? 1'b0 : 1'b1;
  assign n567 = videoout_settings[76:75]; // extract
  assign n569 = n567 == 2'b10;
  assign n570 = {23'b0, n390};  // uext
  assign n572 = $signed(n570) >= $signed(32'b00000000000000000000000000011100);
  assign n573 = {23'b0, n390};  // uext
  assign n575 = $signed(n573) < $signed(32'b00000000000000000000000011110100);
  assign n576 = n575 & n572;
  assign n579 = n576 ? 1'b0 : 1'b1;
  assign n580 = {23'b0, n390};  // uext
  assign n582 = $signed(n580) >= $signed(32'b00000000000000000000000000010000);
  assign n583 = {23'b0, n390};  // uext
  assign n585 = $signed(n583) < $signed(32'b00000000000000000000000100000000);
  assign n586 = n585 & n582;
  assign n589 = n586 ? 1'b0 : 1'b1;
  assign n590 = n569 ? n579 : n589;
  assign n591 = n556 ? n566 : n590;
  assign n592 = n515 ? n553 : n591;
  assign n594 = {23'b0, n390};  // uext
  assign n596 = n594 + 32'b00000000000000000000000000000001;
  assign n597 = n596[8:0];  // trunc
  assign n598 = {23'b0, n597};  // uext
  assign n599 = {23'b0, vdisplaystart};  // uext
  assign n600 = n598 == n599;
  assign n601 = {23'b0, vdisplaystart};  // uext
  assign n603 = n601 == 32'b00000000000000000000000000000000;
  assign n604 = {23'b0, n597};  // uext
  assign n606 = n604 == 32'b00000000000000000000000000000001;
  assign n607 = n606 & n603;
  assign n608 = n600 | n607;
  assign n609 = videoout_settings[18]; // extract
  assign n610 = ~n609;
  assign n611 = videoout_reports[6]; // extract
  assign n612 = n611 & n610;
  assign n614 = n612 ? 1'b1 : n511;
  assign n615 = videoout_settings[18]; // extract
  assign n616 = videoout_reports[6]; // extract
  assign n617 = ~n616;
  assign n618 = n617 & n615;
  assign n620 = n618 ? 1'b1 : n614;
  assign n621 = n608 ? n620 : n511;
  assign n622 = {23'b0, n597};  // uext
  assign n623 = {23'b0, vdisplayend};  // uext
  assign n624 = n622 == n623;
  assign n625 = {23'b0, n597};  // uext
  assign n627 = n625 == 32'b00000000000000000000000000000000;
  assign n628 = n624 | n627;
  assign n630 = n628 ? 1'b0 : n621;
  assign n631 = n356 ? n630 : n511;
  assign n633 = videoout_reports[6]; // extract
  // Scanout still advances during CPU/CD pauses. Use the same display
  // field as linein and videoout_out_interlace for the next VRAM row.
  // The page origin is added in gpu_videoout. Do not apply its parity twice.
  assign n635 = n633;
  assign n636 = {23'b0, vdisplaystart};  // uext
  assign n638 = $signed(n636) > $signed(32'b00000000000000000000000000000000);
  assign n639 = {23'b0, n597};  // uext
  assign n640 = {23'b0, vdisplaystart};  // uext
  assign n641 = $signed(n639) >= $signed(n640);
  assign n642 = {23'b0, n597};  // uext
  assign n643 = {23'b0, vdisplayend};  // uext
  assign n644 = $signed(n642) < $signed(n643);
  assign n645 = n644 & n641;
  assign n646 = videoout_settings[0]; // extract
  assign n648 = n633;
  assign n649 = {23'b0, n597};  // uext
  assign n650 = {23'b0, vdisplaystart};  // uext
  assign n651 = n649 - n650;
  assign n653 = $signed(n651) * $signed(32'b00000000000000000000000000000010); // smul
  assign n655 = n653 + 32'b00000000000000000000000000000001;
  assign n656 = n655[30:0];  // trunc
  assign n657 = n656[8:0];  // trunc
  assign n658 = {23'b0, n597};  // uext
  assign n659 = {23'b0, vdisplaystart};  // uext
  assign n660 = n658 - n659;
  assign n662 = $signed(n660) * $signed(32'b00000000000000000000000000000010); // smul
  assign n663 = n662[30:0];  // trunc
  assign n664 = n663[8:0];  // trunc
  assign n665 = n648 ? n657 : n664;
  assign n666 = {23'b0, n597};  // uext
  assign n667 = {23'b0, vdisplaystart};  // uext
  assign n668 = n666 - n667;
  assign n669 = n668[30:0];  // trunc
  assign n670 = n669[8:0];  // trunc
  assign n671 = n646 ? n665 : n670;
  assign n672 = ~savestate_pause;
  assign n673 = n645 ? n672 : n468;
  assign n674 = n645 ? n671 : nextlinecalcsaved;
  assign n675 = {23'b0, n597};  // uext
  assign n676 = {23'b0, vtotal};  // uext
  assign n677 = n675 == n676;
  assign n678 = videoout_settings[0]; // extract
  assign n679 = n635 & n678;
  assign n680 = {22'b0, linemax};  // uext
  assign n682 = n680 - 32'b00000000000000000000000000000010;
  assign n683 = n682[30:0];  // trunc
  assign n684 = n683[8:0];  // trunc
  assign n685 = {22'b0, linemax};  // uext
  assign n687 = n685 - 32'b00000000000000000000000000000001;
  assign n688 = n687[30:0];  // trunc
  assign n689 = n688[8:0];  // trunc
  assign n690 = n679 ? n684 : n689;
  assign n691 = videoout_settings[0]; // extract
  assign n692 = n635 & n691;
  assign n695 = n692 ? 9'b000000001 : 9'b000000000;
  assign n696 = rotate180 ? n690 : n695;
  assign n697 = ~savestate_pause;
  assign n698 = {23'b0, n597};  // uext
  assign n699 = {23'b0, vdisplaystart};  // uext
  assign n700 = $signed(n698) >= $signed(n699);
  assign n701 = {23'b0, n597};  // uext
  assign n702 = {23'b0, vdisplayend};  // uext
  assign n703 = $signed(n701) < $signed(n702);
  assign n704 = n703 & n700;
  assign n705 = videoout_settings[0]; // extract
  assign n707 = n633;
  assign n708 = {23'b0, n597};  // uext
  assign n709 = {23'b0, vdisplaystart};  // uext
  assign n710 = n708 - n709;
  assign n712 = $signed(n710) * $signed(32'b00000000000000000000000000000010); // smul
  assign n714 = n712 + 32'b00000000000000000000000000000001;
  assign n715 = n714[30:0];  // trunc
  assign n716 = n715[8:0];  // trunc
  assign n717 = {23'b0, n597};  // uext
  assign n718 = {23'b0, vdisplaystart};  // uext
  assign n719 = n717 - n718;
  assign n721 = $signed(n719) * $signed(32'b00000000000000000000000000000010); // smul
  assign n722 = n721[30:0];  // trunc
  assign n723 = n722[8:0];  // trunc
  assign n724 = n707 ? n716 : n723;
  assign n725 = {23'b0, n597};  // uext
  assign n726 = {23'b0, vdisplaystart};  // uext
  assign n727 = n725 - n726;
  assign n728 = n727[30:0];  // trunc
  assign n729 = n728[8:0];  // trunc
  assign n730 = n705 ? n724 : n729;
  assign n731 = ~savestate_pause;
  assign n732 = n704 ? n731 : n468;
  assign n733 = n704 ? n730 : nextlinecalcsaved;
  assign n734 = n677 ? n697 : n732;
  assign n735 = n677 ? n696 : n733;
  assign n736 = n638 ? n673 : n734;
  assign n737 = n638 ? n674 : n735;
  assign n738 = {22'b0, linemax};  // uext
  assign n740 = n738 - 32'b00000000000000000000000000000001;
  assign n741 = n740[30:0];  // trunc
  assign n742 = n741[8:0];  // trunc
  assign n743 = n742 - n737;
  assign n744 = rotate180 ? n743 : n737;
  assign n745 = {n509, n469, n472, n631, n403};
  assign n746 = videoout_reports[1]; // extract
  assign n747 = n372 ? n746 : n466;
  assign n748 = videoout_reports[5:4]; // extract
  assign n749 = videoout_reports[7]; // extract
  assign n750 = {n749, n369, n748, n367};
  assign n751 = n372 ? n750 : n745;
  assign n752 = videoout_request[0]; // extract
  assign n753 = n372 ? n752 : n736;
  assign n754 = videoout_request[19:11]; // extract
  assign n755 = n372 ? n754 : n744;
  assign n756 = n372 ? linein : n455;
  assign n757 = n372 ? n376 : htotal;
  assign n758 = n372 ? vpos : n387;
  assign n759 = n372 ? vdisp : n390;
  assign n760 = n372 ? vdisplaycnt : n426;
  assign n761 = n372 ? vblankfixed : n592;
  assign n764 = n372 ? 1'b0 : 1'b1;
  assign n765 = n372 ? nextlinecalcsaved : n737;
  assign n776 = {1'b0, 1'b1};
  assign n777 = softreset ? 1'b0 : n747;
  assign n778 = n751[1:0]; // extract
  assign n779 = softreset ? n776 : n778;
  assign n780 = n751[4:2]; // extract
  assign n781 = reset ? ce_1 : ce;
  assign n782 = {n780, n779};
  assign n783 = {n279, n273, n278, n280, n281};
  assign n784 = reset ? 1'b0 : n777;
  assign n785 = reset ? n783 : n782;
  assign n787 = reset ? 1'b1 : n321;
  assign n788 = videoout_request[0]; // extract
  assign n789 = reset ? n788 : n753;
  assign n790 = videoout_request[19:11]; // extract
  assign n791 = reset ? n790 : n755;
  assign n792 = reset ? linein : n756;
  assign n793 = reset ? n274 : n757;
  assign n794 = reset ? n276 : n758;
  assign n795 = reset ? n282 : n759;
  assign n797 = reset ? 12'b000000000001 : n291;
  assign n799 = reset ? 9'b000000000 : n292;
  assign n801 = reset ? 1'b0 : n293;
  assign n802 = reset ? activelsbpause : n294;
  assign n803 = reset ? vdisp_pause : n295;
  assign n804 = reset ? invsync_pause : n296;
  assign n805 = reset ? gpustat_interlacefield_pause : n297;
  assign n806 = reset ? gpustat_drawingoddline_pause : n298;
  assign n808 = reset ? 2'b11 : n323;
  assign n809 = reset ? htotal : n349;
  assign n810 = reset ? vtotal : n350;
  assign n811 = reset ? vdisplaycnt : n760;
  assign n812 = reset ? mode480i_1 : n356;
  assign n813 = reset ? vblankfixed : n761;
  assign n815 = reset ? 1'b0 : n764;
  assign n817 = reset ? nextlinecalcsaved : n765;
  psx_gpu_dither igpu_dither (
    .clk(clkvid),
    .ce(ditherce),
    .x(xcount),
    .firstline(ditherfirstline),
    .din_r(pixeldata_r),
    .din_g(pixeldata_g),
    .din_b(pixeldata_b),
    .dout_r(igpu_dither_dout_r),
    .dout_g(igpu_dither_dout_g),
    .dout_b(igpu_dither_dout_b));
  assign n874 = ~scan_ready;
  assign n875 = n874 ? 1'b1 : n877;
  assign n876 = videoout_settings[74]; // extract
  assign n877 = n876 ? vblankfixed : n882;
  assign n878 = videoout_reports[5]; // extract
  assign n879 = {23'b0, vdisplaycnt};  // uext
  assign n880 = {23'b0, vdisplaymax};  // uext
  assign n881 = $signed(n879) < $signed(n880);
  assign n882 = n881 ? n878 : 1'b1;
  assign n884 = videoout_settings[0]; // extract
  // Interlaced display field, not GPUSTAT bit 13.
  assign n885 = videoout_reports[6];
  assign n886 = n884 & n885;
  assign n887 = videoout_settings[17:8]; // extract
  assign n888 = videoout_settings[26:18]; // extract
  always @*
    n889_vsync_vstart = n1609; // (isignal)
  initial
    n889_vsync_vstart = 9'b000000000;
  assign n896 = videoout_settings[73]; // extract
  assign n897 = videoout_settings[6]; // extract
  assign n898 = ~n897;
  assign n899 = n896 & n898;
  assign n900 = videoout_settings[3]; // extract
  assign n902 = videoout_settings[5:4]; // extract
  assign n905 = n902 == 2'b00;
  assign n908 = n902 == 2'b01;
  assign n911 = n902 == 2'b10;
  assign n914 = n902 == 2'b11;
  assign n915 = {n914, n911, n908, n905};
  assign n916 = n1514[94:92]; // extract
  always @*
    case (n915)
      4'b1000: n917 = 3'b000;
      4'b0100: n917 = 3'b001;
      4'b0010: n917 = 3'b011;
      4'b0001: n917 = 3'b100;
      default: n917 = n916;
    endcase
  always @*
    case (n915)
      4'b1000: n922 = 4'b0100;
      4'b0100: n922 = 4'b0101;
      4'b0010: n922 = 4'b1000;
      4'b0001: n922 = 4'b1010;
      default: n922 = clkdiv;
    endcase
  assign n923 = n900 ? 3'b010 : n917;
  assign n925 = n900 ? 4'b0111 : n922;
  assign n926 = videoout_settings[3]; // extract
  assign n928 = videoout_settings[5:4]; // extract
  assign n931 = n928 == 2'b00;
  assign n934 = n928 == 2'b01;
  assign n937 = n928 == 2'b10;
  assign n940 = n928 == 2'b11;
  assign n941 = {n940, n937, n934, n931};
  assign n942 = n1514[14:4]; // extract
  always @*
    case (n941)
      4'b1000: n943 = 11'b01010000000;
      4'b0100: n943 = 11'b01000000000;
      4'b0010: n943 = 11'b00101000000;
      4'b0001: n943 = 11'b00100000000;
      default: n943 = n942;
    endcase
  assign n944 = n926 ? 11'b00101110000 : n943;
  assign n945 = videoout_settings[0]; // extract
  assign n948 = n945 ? 10'b0111100000 : 10'b0011110000;
  assign n952 = n46[33]; // extract
  assign n954 = {28'b0, clkcnt};  // uext
  assign n955 = {28'b0, clkdiv};  // uext
  assign n957 = n955 - 32'b00000000000000000000000000000001;
  assign n958 = $signed(n954) < $signed(n957);
  assign n959 = {28'b0, clkcnt};  // uext
  assign n961 = n959 + 32'b00000000000000000000000000000001;
  assign n962 = n961[3:0];  // trunc
  assign n964 = n958 ? 1'b0 : 1'b1;
  assign n966 = n958 ? n962 : 4'b0000;
  assign n968 = newlinetrigger ? 4'b0000 : n966;
  assign n970 = hcropcount + 12'b000000000001;
  assign n973 = {22'b0, linemax};  // uext
  assign n975 = n973 - 32'b00000000000000000000000000000001;
  assign n976 = n975[30:0];  // trunc
  assign n977 = n976[8:0];  // trunc
  assign n978 = n977 - linein;
  assign n979 = videoout_request[38:30]; // extract
  assign n980 = n978 != n979;
  assign n981 = n980 & rotate180;
  assign n982 = ~rotate180;
  assign n983 = videoout_request[38:30]; // extract
  assign n984 = linein != n983;
  assign n985 = n984 & n982;
  assign n986 = n981 | n985;
  assign n987 = {22'b0, xmax};  // uext
  assign n989 = n987 - 32'b00000000000000000000000000000001;
  assign n990 = n989[9:0];  // trunc
  assign n991 = linein[0]; // extract
  assign n993 = readaddrcount - 10'b0000000001;
  assign n994 = {n991, n993};
  assign n995 = linein[0]; // extract
  assign n997 = {n995, 8'b00000000};
  assign n998 = n1514[47:46]; // extract
  assign n999 = {n997, n998};
  assign n1000 = rotate180 ? n994 : n999;
  assign n1001 = rotate180 ? n978 : linein;
  assign n1003 = rotate180 ? n990 : 10'b0000000000;
  assign n1004 = videoout_settings[0]; // extract
  assign n1005 = linein[1]; // extract
  assign n1006 = n1000[10]; // extract
  assign n1007 = n1004 ? n1005 : n1006;
  assign n1008 = n1000[9:0]; // extract
  assign n1009 = videoout_settings[74]; // extract
  assign n1010 = n1009 & newlinetrigger;
  assign n1011 = ~vblankfixed;
  assign n1012 = n1011 & n1010;
  assign n1014 = newlinetrigger ? 3'b010 : state;
  assign n1016 = newlinetrigger ? 12'b000000000000 : n970;
  assign n1018 = newlinetrigger ? 2'b00 : hcroppixels;
  assign n1020 = n1012 ? 1'b1 : nodraw;
  assign n1022 = n1012 ? 3'b001 : n1014;
  assign n1024 = n1012 ? 10'b0000000000 : xcount;
  assign n1026 = n1012 ? 10'b0000000000 : readaddrcount;
  assign n1028 = n1012 ? 12'b000000000000 : n1016;
  assign n1030 = n1012 ? 2'b00 : n1018;
  assign n1031 = {n1007, n1008};
  assign n1032 = n986 ? n1031 : n1519;
  assign n1033 = videoout_request[38:30]; // extract
  assign n1034 = n986 ? n1001 : n1033;
  assign n1036 = n986 ? 1'b0 : n1020;
  assign n1038 = n986 ? 3'b001 : n1022;
  assign n1039 = n986 ? n1003 : xpos;
  assign n1041 = n986 ? 10'b0000000000 : n1024;
  assign n1043 = n986 ? 10'b0000000000 : n1026;
  assign n1045 = n986 ? 12'b000000000000 : n1028;
  assign n1047 = n986 ? 2'b00 : n1030;
  assign n1049 = state == 3'b000;
  assign n1050 = {28'b0, clkcnt};  // uext
  assign n1051 = {28'b0, clkdiv};  // uext
  assign n1053 = n1051 - 32'b00000000000000000000000000000001;
  assign n1054 = $signed(n1050) >= $signed(n1053);
  assign n1055 = videoout_settings[38:27]; // extract
  assign n1056 = $unsigned(hcropcount) >= $unsigned(n1055);
  assign n1058 = state == 3'b010;
  assign n1061 = n1058 ? 3'b011 : 3'b100;
  assign n1062 = n1067 ? n1061 : state;
  assign n1064 = n1068 ? 3'b000 : readstate;
  assign n1066 = n1069 ? 3'b010 : readstate24;
  assign n1067 = n1056 & n1054;
  assign n1068 = n1056 & n1054;
  assign n1069 = n1056 & n1054;
  assign n1071 = state == 3'b001;
  assign n1073 = state == 3'b010;
  assign n1074 = n1071 | n1073;
  assign n1075 = {28'b0, clkcnt};  // uext
  assign n1076 = {28'b0, clkdiv};  // uext
  assign n1078 = n1076 - 32'b00000000000000000000000000000001;
  assign n1079 = $signed(n1075) >= $signed(n1078);
  assign n1082 = hcroppixels + 2'b01;
  assign n1084 = hcropcount + 12'b000000000001;
  assign n1085 = videoout_settings[50:39]; // extract
  assign n1086 = $unsigned(n1084) >= $unsigned(n1085);
  assign n1088 = hcroppixels + 2'b01;
  assign n1090 = n1088 == 2'b00;
  assign n1092 = n1096 ? 3'b000 : state;
  assign n1093 = n1090 & n1086;
  assign n1094 = videoout_reports[2]; // extract
  assign n1095 = n1079 ? 1'b0 : n1094;
  assign n1096 = n1093 & n1079;
  assign n1097 = n1079 ? n1082 : hcroppixels;
  assign n1098 = {20'b0, nexthcount};  // uext
  assign n1100 = n1098 == 32'b00000000000000000000011011001010;
  assign n1101 = {23'b0, vpos};  // uext
  assign n1102 = {23'b0, n889_vsync_vstart};  // uext
  assign n1103 = n1101 == n1102;
  assign n1104 = n1103 & n1100;
  assign n1105 = {23'b0, vtotal};  // uext
  assign n1107 = n1105 == 32'b00000000000000000000000100000110;
  assign n1108 = n1107 & n1104;
  assign n1110 = n1108 ? 1'b1 : n1095;
  assign n1112 = n1108 ? 3'b010 : n1092;
  assign n1114 = state == 3'b011;
  assign n1115 = {28'b0, clkcnt};  // uext
  assign n1116 = {28'b0, clkdiv};  // uext
  assign n1118 = n1116 - 32'b00000000000000000000000000000001;
  assign n1119 = $signed(n1115) >= $signed(n1118);
  assign n1122 = videoout_settings[74]; // extract
  assign n1123 = vblankfixed & n1122;
  assign n1127 = videoout_settings[77]; // extract
  assign n1129 = n1514[14:4]; // extract
  assign n1130 = {1'b0, xcount};  // uext
  assign n1131 = $unsigned(n1130) >= $unsigned(n1129);
  assign n1132 = n1131 & n1127;
  assign n1136 = overlay_data[7:0]; // extract
  assign n1137 = overlay_data[15:8]; // extract
  assign n1138 = overlay_data[23:16]; // extract
  assign n1139 = videoout_settings[7]; // extract
  assign n1140 = n1139 | savestate_pause;
  assign n1141 = n1140 | nodraw;
  assign n1145 = videoout_settings[78]; // extract
  assign n1146 = videoout_settings[6]; // extract
  assign n1147 = videoout_settings[79]; // extract
  assign n1148 = n1146 | n1147;
  assign n1149 = n1148 & n1145;
  assign n1150 = {pixeldata_b, pixeldata_g, pixeldata_r};
  assign n1151 = {pixeldatadither_b, pixeldatadither_g, pixeldatadither_r};
  assign n1152 = n1149 ? n1151 : n1150;
  assign n1153 = {8'b00000000, 8'b00000000, 8'b00000000};
  assign n1154 = n1141 ? n1153 : n1152;
  assign n1155 = {n1138, n1137, n1136};
  assign n1156 = overlay_ena ? n1155 : n1154;
  assign n1157 = {8'b00000000, 8'b00000000, 8'b00000000};
  assign n1158 = n1132 ? n1157 : n1156;
  assign n1159 = {8'b00000000, 8'b00000000, 8'b00000000};
  assign n1160 = n1123 ? n1159 : n1158;
  assign n1161 = {22'b0, xcount};  // uext
  assign n1163 = $signed(n1161) < $signed(32'b00000000000000000000001111111111);
  assign n1164 = {22'b0, xcount};  // uext
  assign n1166 = n1164 + 32'b00000000000000000000000000000001;
  assign n1167 = n1166[9:0];  // trunc
  assign n1168 = n1219 ? n1167 : xcount;
  assign n1169 = {22'b0, xpos};  // uext
  assign n1171 = $signed(n1169) > $signed(32'b00000000000000000000000000000000);
  assign n1172 = n1171 & rotate180;
  assign n1173 = {22'b0, xpos};  // uext
  assign n1175 = n1173 - 32'b00000000000000000000000000000001;
  assign n1176 = n1175[9:0];  // trunc
  assign n1177 = ~rotate180;
  assign n1178 = {22'b0, xpos};  // uext
  assign n1180 = $signed(n1178) < $signed(32'b00000000000000000000001111111111);
  assign n1181 = n1180 & n1177;
  assign n1182 = {22'b0, xpos};  // uext
  assign n1184 = n1182 + 32'b00000000000000000000000000000001;
  assign n1185 = n1184[9:0];  // trunc
  assign n1186 = n1181 ? n1185 : xpos;
  assign n1187 = n1172 ? n1176 : n1186;
  assign n1189 = hcroppixels + 2'b01;
  assign n1191 = hcropcount + 12'b000000000001;
  assign n1192 = videoout_settings[50:39]; // extract
  assign n1193 = $unsigned(n1191) >= $unsigned(n1192);
  assign n1195 = hcroppixels + 2'b01;
  assign n1197 = n1195 == 2'b00;
  assign n1198 = {22'b0, xcount};  // uext
  assign n1200 = n1198 + 32'b00000000000000000000000000000001;
  assign n1201 = n1200[9:0];  // trunc
  assign n1203 = n1216 ? 3'b000 : state;
  assign n1204 = n1217 ? n1201 : xmax;
  assign n1206 = n1220 ? 1'b0 : ditherfirstline;
  assign n1207 = n1197 & n1193;
  assign n1208 = n1197 & n1193;
  assign n1209 = n1197 & n1193;
  assign n1210 = n1514[2]; // extract
  assign n1211 = n1119 ? 1'b0 : n1210;
  assign n1212 = n1514[90:67]; // extract
  assign n1213 = n1119 ? n1160 : n1212;
  assign n1214 = videoout_reports[2]; // extract
  assign n1215 = n1119 ? 1'b0 : n1214;
  assign n1216 = n1207 & n1119;
  assign n1217 = n1208 & n1119;
  assign n1218 = n1119 ? n1187 : xpos;
  assign n1219 = n1163 & n1119;
  assign n1220 = n1209 & n1119;
  assign n1221 = n1119 ? n1189 : hcroppixels;
  assign n1222 = {28'b0, clkcnt};  // uext
  assign n1224 = n1222 == 32'b00000000000000000000000000000000;
  assign n1225 = videoout_settings[6]; // extract
  assign n1227 = n1519 + 11'b00000000001;
  assign n1228 = {22'b0, xcount};  // uext
  assign n1230 = n1228 == 32'b00000000000000000000000000000000;
  assign n1232 = readstate24 == 3'b010;
  assign n1233 = n1230 | n1232;
  assign n1236 = n1233 ? 3'b010 : 3'b011;
  assign n1237 = n1240 ? n1227 : n1519;
  assign n1239 = n1225 ? n1236 : 3'b001;
  assign n1240 = n1225 & n1224;
  assign n1241 = n1224 ? n1239 : readstate;
  assign n1243 = readstate == 3'b000;
  assign n1245 = readaddrcount + 10'b0000000001;
  assign n1247 = n1519 - 11'b00000000001;
  assign n1249 = n1519 + 11'b00000000001;
  assign n1250 = rotate180 ? n1247 : n1249;
  assign n1251 = videoout_settings[79]; // extract
  assign n1252 = videoout_pixelread[4:0]; // extract
  assign n1253 = videoout_pixelread2[2:0]; // extract
  assign n1254 = {n1252, n1253};
  assign n1255 = videoout_pixelread[9:5]; // extract
  assign n1256 = videoout_pixelread2[5:3]; // extract
  assign n1257 = {n1255, n1256};
  assign n1258 = videoout_pixelread[14:10]; // extract
  assign n1259 = videoout_pixelread2[8:6]; // extract
  assign n1260 = {n1258, n1259};
  assign n1261 = videoout_pixelread[4:0]; // extract
  assign n1262 = videoout_pixelread[4:2]; // extract
  assign n1263 = {n1261, n1262};
  assign n1264 = videoout_pixelread[9:5]; // extract
  assign n1265 = videoout_pixelread[9:7]; // extract
  assign n1266 = {n1264, n1265};
  assign n1267 = videoout_pixelread[14:10]; // extract
  assign n1268 = videoout_pixelread[14:12]; // extract
  assign n1269 = {n1267, n1268};
  assign n1270 = n1251 ? n1254 : n1263;
  assign n1271 = n1251 ? n1257 : n1266;
  assign n1272 = n1251 ? n1260 : n1269;
  assign n1274 = readstate == 3'b001;
  assign n1275 = videoout_pixelread[7:0]; // extract
  assign n1276 = videoout_pixelread[15:8]; // extract
  assign n1278 = readstate == 3'b010;
  assign n1279 = videoout_pixelread[15:8]; // extract
  assign n1281 = readstate == 3'b011;
  assign n1282 = videoout_pixelread[7:0]; // extract
  assign n1284 = readstate == 3'b100;
  assign n1286 = n1519 + 11'b00000000001;
  assign n1287 = videoout_pixelread[7:0]; // extract
  assign n1288 = videoout_pixelread[15:8]; // extract
  assign n1290 = readstate == 3'b101;
  assign n1291 = {n1290, n1284, n1281, n1278, n1274, n1243};
  always @*
    case (n1291)
      6'b100000: n1293 = n1286;
      6'b010000: n1293 = n1519;
      6'b001000: n1293 = n1519;
      6'b000100: n1293 = n1519;
      6'b000010: n1293 = n1250;
      6'b000001: n1293 = n1237;
      default: n1293 = 11'bX;
    endcase
  always @*
    case (n1291)
      6'b100000: n1295 = pixeldata_r;
      6'b010000: n1295 = pixeldata_r;
      6'b001000: n1295 = n1279;
      6'b000100: n1295 = n1275;
      6'b000010: n1295 = n1270;
      6'b000001: n1295 = pixeldata_r;
      default: n1295 = 8'bX;
    endcase
  always @*
    case (n1291)
      6'b100000: n1297 = n1287;
      6'b010000: n1297 = pixeldata_g;
      6'b001000: n1297 = pixeldata_g;
      6'b000100: n1297 = n1276;
      6'b000010: n1297 = n1271;
      6'b000001: n1297 = pixeldata_g;
      default: n1297 = 8'bX;
    endcase
  always @*
    case (n1291)
      6'b100000: n1299 = n1288;
      6'b010000: n1299 = n1282;
      6'b001000: n1299 = pixeldata_b;
      6'b000100: n1299 = pixeldata_b;
      6'b000010: n1299 = n1272;
      6'b000001: n1299 = pixeldata_b;
      default: n1299 = 8'bX;
    endcase
  always @*
    case (n1291)
      6'b100000: n1301 = readaddrcount;
      6'b010000: n1301 = readaddrcount;
      6'b001000: n1301 = readaddrcount;
      6'b000100: n1301 = readaddrcount;
      6'b000010: n1301 = n1245;
      6'b000001: n1301 = readaddrcount;
      default: n1301 = 10'bX;
    endcase
  always @*
    case (n1291)
      6'b100000: n1307 = 1'b1;
      6'b010000: n1307 = 1'b1;
      6'b001000: n1307 = 1'b0;
      6'b000100: n1307 = 1'b0;
      6'b000010: n1307 = 1'b1;
      6'b000001: n1307 = 1'b0;
      default: n1307 = 1'bX;
    endcase
  always @*
    case (n1291)
      6'b100000: n1314 = 3'b000;
      6'b010000: n1314 = 3'b000;
      6'b001000: n1314 = 3'b101;
      6'b000100: n1314 = 3'b100;
      6'b000010: n1314 = 3'b000;
      6'b000001: n1314 = n1241;
      default: n1314 = 3'bX;
    endcase
  always @*
    case (n1291)
      6'b100000: n1318 = 3'b010;
      6'b010000: n1318 = 3'b011;
      6'b001000: n1318 = readstate24;
      6'b000100: n1318 = readstate24;
      6'b000010: n1318 = readstate24;
      6'b000001: n1318 = readstate24;
      default: n1318 = 3'bX;
    endcase
  assign n1320 = state == 3'b100;
  assign n1321 = {n1320, n1114, n1074, n1049};
  always @*
    case (n1321)
      4'b1000: n1323 = n1293;
      4'b0100: n1323 = n1519;
      4'b0010: n1323 = n1519;
      4'b0001: n1323 = n1032;
      default: n1323 = 11'bX;
    endcase
  assign n1324 = n1514[2]; // extract
  always @*
    case (n1321)
      4'b1000: n1326 = n1211;
      4'b0100: n1326 = n1324;
      4'b0010: n1326 = n1324;
      4'b0001: n1326 = 1'b1;
      default: n1326 = 1'bX;
    endcase
  assign n1327 = n1514[90:67]; // extract
  always @*
    case (n1321)
      4'b1000: n1329 = n1213;
      4'b0100: n1329 = n1327;
      4'b0010: n1329 = n1327;
      4'b0001: n1329 = n1327;
      default: n1329 = 24'bX;
    endcase
  assign n1330 = videoout_reports[2]; // extract
  always @*
    case (n1321)
      4'b1000: n1332 = n1215;
      4'b0100: n1332 = n1110;
      4'b0010: n1332 = n1330;
      4'b0001: n1332 = 1'b1;
      default: n1332 = 1'bX;
    endcase
  assign n1333 = videoout_request[38:30]; // extract
  always @*
    case (n1321)
      4'b1000: n1335 = n1333;
      4'b0100: n1335 = n1333;
      4'b0010: n1335 = n1333;
      4'b0001: n1335 = n1034;
      default: n1335 = 9'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1337 = nodraw;
      4'b0100: n1337 = nodraw;
      4'b0010: n1337 = nodraw;
      4'b0001: n1337 = n1036;
      default: n1337 = 1'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1339 = n1203;
      4'b0100: n1339 = n1112;
      4'b0010: n1339 = n1062;
      4'b0001: n1339 = n1038;
      default: n1339 = 3'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1341 = n1295;
      4'b0100: n1341 = pixeldata_r;
      4'b0010: n1341 = pixeldata_r;
      4'b0001: n1341 = pixeldata_r;
      default: n1341 = 8'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1343 = n1297;
      4'b0100: n1343 = pixeldata_g;
      4'b0010: n1343 = pixeldata_g;
      4'b0001: n1343 = pixeldata_g;
      default: n1343 = 8'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1345 = n1299;
      4'b0100: n1345 = pixeldata_b;
      4'b0010: n1345 = pixeldata_b;
      4'b0001: n1345 = pixeldata_b;
      default: n1345 = 8'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1347 = n1204;
      4'b0100: n1347 = xmax;
      4'b0010: n1347 = xmax;
      4'b0001: n1347 = xmax;
      default: n1347 = 10'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1349 = n1218;
      4'b0100: n1349 = xpos;
      4'b0010: n1349 = xpos;
      4'b0001: n1349 = n1039;
      default: n1349 = 10'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1351 = n1168;
      4'b0100: n1351 = xcount;
      4'b0010: n1351 = xcount;
      4'b0001: n1351 = n1041;
      default: n1351 = 10'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1353 = n1301;
      4'b0100: n1353 = readaddrcount;
      4'b0010: n1353 = readaddrcount;
      4'b0001: n1353 = n1043;
      default: n1353 = 10'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1356 = n1307;
      4'b0100: n1356 = 1'b0;
      4'b0010: n1356 = 1'b0;
      4'b0001: n1356 = 1'b0;
      default: n1356 = 1'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1358 = n1206;
      4'b0100: n1358 = ditherfirstline;
      4'b0010: n1358 = ditherfirstline;
      4'b0001: n1358 = ditherfirstline;
      default: n1358 = 1'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1360 = n970;
      4'b0100: n1360 = n970;
      4'b0010: n1360 = n970;
      4'b0001: n1360 = n1045;
      default: n1360 = 12'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1362 = n1221;
      4'b0100: n1362 = n1097;
      4'b0010: n1362 = hcroppixels;
      4'b0001: n1362 = n1047;
      default: n1362 = 2'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1364 = n1314;
      4'b0100: n1364 = readstate;
      4'b0010: n1364 = n1064;
      4'b0001: n1364 = readstate;
      default: n1364 = 3'bX;
    endcase
  always @*
    case (n1321)
      4'b1000: n1366 = n1318;
      4'b0100: n1366 = readstate24;
      4'b0010: n1366 = n1066;
      4'b0001: n1366 = readstate24;
      default: n1366 = 3'bX;
    endcase
  assign n1369 = {20'b0, nexthcount};  // uext
  assign n1370 = {20'b0, hsync_start};  // uext
  assign n1371 = n1369 == n1370;
  assign n1373 = n1514[0]; // extract
  assign n1374 = n1371 ? 1'b1 : n1373;
  assign n1376 = n1371 ? 12'b000011111100 : hsync_end;
  assign n1377 = {20'b0, hsync_end};  // uext
  assign n1379 = $signed(n1377) > $signed(32'b00000000000000000000000000000000);
  assign n1380 = {20'b0, hsync_end};  // uext
  assign n1382 = n1380 - 32'b00000000000000000000000000000001;
  assign n1383 = n1382[11:0];  // trunc
  assign n1384 = {20'b0, hsync_end};  // uext
  assign n1386 = n1384 == 32'b00000000000000000000000000000001;
  assign n1388 = n1389 ? 1'b0 : n1374;
  assign n1389 = n1386 & n1379;
  assign n1390 = n1379 ? n1383 : n1376;
  assign n1391 = {23'b0, vpos};  // uext
  assign n1393 = n1391 == 32'b00000000000000000000000011010110;
  assign n1394 = videoout_reports[3]; // extract
  assign n1395 = n1393 ? n1394 : interlacefieldn;
  assign n1396 = videoout_settings[2]; // extract
  assign n1397 = ~interlacefieldn;
  assign n1398 = n1397 & n1396;
  assign n1399 = videoout_settings[72]; // extract
  assign n1400 = ~n1399;
  assign n1401 = n1400 & n1398;
  assign n1403 = n1401 ? 12'b011011001010 : hsync_start;
  assign n1406 = n1401 ? 9'b011110011 : 9'b011110010;
  assign n1408 = {20'b0, nexthcount};  // uext
  assign n1409 = {20'b0, n1403};  // uext
  assign n1410 = n1408 == n1409;
  assign n1411 = {23'b0, vpos};  // uext
  assign n1412 = {23'b0, n1406};  // uext
  assign n1413 = n1411 == n1412;
  assign n1415 = n1514[1]; // extract
  assign n1416 = n1413 ? 1'b1 : n1415;
  assign n1417 = {23'b0, vpos};  // uext
  assign n1418 = {23'b0, n1406};  // uext
  assign n1420 = n1418 + 32'b00000000000000000000000000000011;
  assign n1421 = n1417 == n1420;
  assign n1423 = n1421 ? 1'b0 : n1416;
  assign n1425 = n1428 ? 1'b1 : n1358;
  assign n1426 = n1514[1]; // extract
  assign n1427 = n1410 ? n1423 : n1426;
  assign n1428 = n1421 & n1410;
  assign n1429 = reset ? n1519 : n1323;
  assign n1430 = {n1326, n1427, n1388};
  assign n1431 = {1'b1, 1'b0};
  assign n1432 = n1430[0]; // extract
  assign n1433 = n1514[0]; // extract
  assign n1434 = reset ? n1433 : n1432;
  assign n1435 = n1430[2:1]; // extract
  assign n1436 = reset ? n1431 : n1435;
  assign n1437 = reset ? 1'b0 : n964;
  assign n1438 = n1514[90:67]; // extract
  assign n1439 = reset ? n1438 : n1329;
  assign n1440 = reset ? 1'b0 : n1332;
  assign n1441 = reset ? 9'b000000000 : n1335;
  assign n1442 = reset ? n952 : n1395;
  assign n1443 = reset ? nodraw : n1337;
  assign n1445 = reset ? 3'b000 : n1339;
  assign n1446 = reset ? pixeldata_r : n1341;
  assign n1447 = reset ? pixeldata_g : n1343;
  assign n1448 = reset ? pixeldata_b : n1345;
  assign n1450 = reset ? 4'b0000 : n968;
  assign n1451 = reset ? xmax : n1347;
  assign n1452 = reset ? xpos : n1349;
  assign n1453 = reset ? xcount : n1351;
  assign n1454 = reset ? readaddrcount : n1353;
  assign n1456 = reset ? 1'b0 : n1356;
  assign n1458 = reset ? ditherfirstline : n1425;
  assign n1460 = reset ? hsync_start : 12'b000000100000;
  assign n1461 = reset ? hsync_end : n1390;
  assign n1462 = reset ? hcropcount : n1360;
  assign n1463 = reset ? hcroppixels : n1362;
  assign n1465 = reset ? 3'b000 : n1364;
  assign n1466 = reset ? readstate24 : n1366;
  assign n1468 = reset ? n889_vsync_vstart : n1406;
  assign n1471 = {n1436, n1434};
  assign n1472 = {n948, n944};
  assign n1512 = {n195, n1550, n1551, n1552, n194};
  assign n1513 = {n1559, xpos, n1561, xmax, n1563};
  assign n1514 = {n1520, n196, n1521, n886, n1522, n888, n887, linemax, n198, n1523, n875, n1524};
  assign n1515 = {gpustat_drawingoddline_pause, gpustat_interlacefield_pause, activelsbpause, invsync_pause, vdisp_pause, vpos_pause, nexthcount_pause, field_pause};
  always @(posedge clk1x)
    n1516 <= allowunpause_s2;
  always @(posedge clk1x)
    n1517 <= videoout_reports_s2;
  always @(posedge clk2x)
    n1518 <= videoout_request_s2;
  initial
    n1518 = 39'b000000000000000000000000000000000000000;
  always @(posedge clkvid)
    n1519 <= n1429;
  initial
    n1519 = 11'b00000000000;
  always @(posedge clkvid)
    n1520 <= n923;
  always @(posedge clkvid)
    n1521 <= n1439;
  always @(posedge clkvid)
    n1522 <= n1437;
  always @(posedge clkvid)
    n1523 <= n1472;
  always @(posedge clkvid)
    n1524 <= n1471;
  always @(posedge clkvid)
    n1525 <= n1;
  always @(posedge clkvid)
    n1526 <= videoout_settings_s2;
  always @(posedge clkvid)
    n1527 <= n152;
  always @(posedge clkvid)
    n1528 <= n149;
  initial
    n1528 = 1'b0;
  assign n1529 = reset ? 1'b1 : reset_seen;
  always @(posedge clkvid)
    n1530 <= n1529;
  initial
    n1530 = 1'b0;
  always @(posedge clkvid)
    n1531 <= n117;
  initial
    n1531 = 1'b0;
  always @(posedge clkvid)
    n1532 <= ce_1x;
  always @(posedge clkvid)
    n1533 <= ce_s2;
  always @(posedge clkvid)
    n1534 <= ce_s1;
  always @(posedge clkvid)
    n1535 <= n781;
  always @(posedge clkvid)
    n1536 <= reset_1x;
  always @(posedge clkvid)
    n1537 <= reset_s2;
  always @(posedge clkvid)
    n1538 <= reset_s1;
  always @(posedge clkvid)
    n1539 <= softreset_1x;
  always @(posedge clkvid)
    n1540 <= softreset_s2;
  always @(posedge clkvid)
    n1541 <= softreset_s1;
  always @(posedge clkvid)
    n1542 <= savestate_pause_1x;
  always @(posedge clkvid)
    n1543 <= savestate_pause_s2;
  always @(posedge clkvid)
    n1544 <= savestate_pause_s1;
  always @(posedge clkvid)
    n1545 <= system_paused_1x;
  always @(posedge clkvid)
    n1546 <= system_paused_s2;
  always @(posedge clkvid)
    n1547 <= system_paused_s1;
  always @(posedge clk1x)
    n1548 <= videoout_reports_s1;
  always @(posedge clk1x)
    n1549 <= videoout_reports;
  always @(posedge clkvid)
    n1550 <= n785;
  always @(posedge clkvid)
    n1551 <= n1440;
  always @(posedge clkvid)
    n1552 <= n784;
  always @(posedge clkvid)
    n1553 <= n787;
  always @(posedge clk1x)
    n1554 <= allowunpause;
  always @(posedge clk1x)
    n1555 <= allowunpause_s1;
  always @(posedge clk2x)
    n1556 <= videoout_request_s1;
  initial
    n1556 = 39'b000000000000000000000000000000000000000;
  always @(posedge clk2x)
    n1557 <= videoout_request;
  initial
    n1557 = 39'b000000000000000000000000000000000000000;
  assign n1558 = n61[38:30]; // extract
  always @(posedge clkvid)
    n1559 <= n1441;
  initial
    n1559 = n61[38:30];
  assign n1560 = n61[19:11]; // extract
  always @(posedge clkvid)
    n1561 <= n791;
  initial
    n1561 = n61[19:11];
  assign n1562 = n61[0]; // extract
  always @(posedge clkvid)
    n1563 <= n789;
  initial
    n1563 = n61[0];
  always @(posedge clkvid)
    n1564 <= n230;
  initial
    n1564 = 10'b1000000000;
  always @(posedge clkvid)
    n1565 <= n792;
  initial
    n1565 = 9'b000000000;
  always @(posedge clkvid)
    n1566 <= n793;
  always @(posedge clkvid)
    n1567 <= n794;
  always @(posedge clkvid)
    n1568 <= n795;
  always @(posedge clkvid)
    n1569 <= n797;
  always @(posedge clkvid)
    n1570 <= n799;
  always @(posedge clkvid)
    n1571 <= n801;
  initial
    n1571 = 1'b0;
  always @(posedge clkvid)
    n1572 <= n802;
  initial
    n1572 = 1'b0;
  always @(posedge clkvid)
    n1573 <= n803;
  always @(posedge clkvid)
    n1574 <= n804;
  initial
    n1574 = 1'b0;
  always @(posedge clkvid)
    n1575 <= n805;
  initial
    n1575 = 1'b0;
  always @(posedge clkvid)
    n1576 <= n806;
  initial
    n1576 = 1'b0;
  always @(posedge clkvid)
    n1577 <= n808;
  initial
    n1577 = 2'b00;
  always @(posedge clkvid)
    n1578 <= n809;
  always @(posedge clkvid)
    n1579 <= n810;
  always @(posedge clkvid)
    n1580 <= n269;
  always @(posedge clkvid)
    n1581 <= n270;
  always @(posedge clkvid)
    n1582 <= n811;
  initial
    n1582 = 9'b000000000;
  always @(posedge clkvid)
    n1583 <= n218;
  initial
    n1583 = 9'b011101111;
  always @(posedge clkvid)
    n1584 <= n1442;
  initial
    n1584 = 1'b0;
  always @(posedge clkvid)
    n1585 <= n812;
  initial
    n1585 = 1'b0;
  always @(posedge clkvid)
    n1586 <= n813;
  initial
    n1586 = 1'b0;
  always @(posedge clkvid)
    n1587 <= n1443;
  initial
    n1587 = 1'b0;
  always @(posedge clkvid)
    n1588 <= n815;
  initial
    n1588 = 1'b0;
  always @(posedge clkvid)
    n1589 <= n817;
  initial
    n1589 = 9'b000000000;
  always @(posedge clkvid)
    n1590 <= n1445;
  initial
    n1590 = 3'b000;
  always @(posedge clkvid)
    n1591 <= n1446;
  initial
    n1591 = 8'b00000000;
  always @(posedge clkvid)
    n1592 <= n1447;
  initial
    n1592 = 8'b00000000;
  always @(posedge clkvid)
    n1593 <= n1448;
  initial
    n1593 = 8'b00000000;
  always @(posedge clkvid)
    n1594 <= n925;
  initial
    n1594 = 4'b0100;
  always @(posedge clkvid)
    n1595 <= n1450;
  initial
    n1595 = 4'b0000;
  always @(posedge clkvid)
    n1596 <= n1451;
  initial
    n1596 = 10'b0100000000;
  always @(posedge clkvid)
    n1597 <= n1452;
  initial
    n1597 = 10'b0100000000;
  always @(posedge clkvid)
    n1598 <= n1453;
  initial
    n1598 = 10'b0100000000;
  always @(posedge clkvid)
    n1599 <= n1454;
  initial
    n1599 = 10'b0000000000;
  always @(posedge clkvid)
    n1600 <= n899;
  initial
    n1600 = 1'b0;
  always @(posedge clkvid)
    n1601 <= n1456;
  initial
    n1601 = 1'b0;
  always @(posedge clkvid)
    n1602 <= n1458;
  initial
    n1602 = 1'b0;
  always @(posedge clkvid)
    n1603 <= n1460;
  always @(posedge clkvid)
    n1604 <= n1461;
  always @(posedge clkvid)
    n1605 <= n1462;
  initial
    n1605 = 12'b000000000000;
  always @(posedge clkvid)
    n1606 <= n1463;
  initial
    n1606 = 2'b00;
  always @(posedge clkvid)
    n1607 <= n1465;
  initial
    n1607 = 3'b000;
  always @(posedge clkvid)
    n1608 <= n1466;
  initial
    n1608 = 3'b010;
  always @(posedge clkvid)
    n1609 <= n1468;
  initial
    n1609 = 9'b000000000;
endmodule
`default_nettype wire
