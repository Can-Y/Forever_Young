// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module vdp_background_Brtl
  (input  clk_sys,
   input  ce_pix,
   input  reset,
   input  [8:0] screen_x,
   input  [3:0] table_address,
   input  [2:0] pt_address,
   input  [7:0] ct_address,
   input  [7:0] scroll_x_latched,
   input  disable_hscroll,
   input  mode_m1_raw,
   input  mode_m2_raw,
   input  mode_m3_raw,
   input  smode_m1,
   input  smode_m3,
   input  smode_m4,
   input  ysj_quirk,
   input  legacy_ext_nt,
   input  [7:0] y,
   input  [8:0] screen_y,
   input  [3:0] text_fg_color,
   input  [3:0] overscan,
   input  ss_restore,
   output [13:0] vram_a,
   input  [7:0] vram_d,
   output [4:0] color,
   output bg_priority);
  wire [8:0] tile_index;
  wire [7:0] x;
  wire [2:0] tile_y;
  wire palette;
  wire palette_shift;
  wire priority_latch;
  wire flip_x;
  wire [7:0] datac;
  wire [7:0] data0;
  wire [7:0] data1;
  wire [7:0] data2;
  wire [7:0] data3;
  wire [7:0] shift0;
  wire [7:0] shift1;
  wire [7:0] shift2;
  wire [7:0] shift3;
  wire [5:0] text_shift;
  wire [7:0] text_tile_index;
  wire [7:0] text_pattern;
  wire [2:0] text_phase;
  wire [5:0] text_column;
  wire text_mode;
  wire gfx1_mode;
  wire n19599;
  wire n19600;
  wire n19601;
  wire n19602;
  wire n19603;
  wire n19604;
  wire n19605;
  wire n19608;
  wire n19609;
  wire n19610;
  wire n19611;
  wire n19612;
  wire n19613;
  wire n19614;
  wire n19615;
  wire n19620;
  wire n19621;
  wire n19623;
  wire n19624;
  wire [7:0] n19626;
  wire [7:0] n19628;
  wire [7:0] n19630;
  wire n19631;
  wire n19632;
  wire n19634;
  wire n19635;
  wire [7:0] n19637;
  wire [7:0] n19639;
  wire [7:0] n19641;
  wire [7:0] n19643;
  wire [7:0] n19644;
  wire [7:0] n19645;
  wire [7:0] n19646;
  wire n19652;
  wire n19653;
  wire [31:0] n19654;
  wire n19656;
  wire [31:0] n19657;
  wire n19659;
  wire [31:0] n19660;
  wire n19662;
  wire n19663;
  wire n19665;
  wire [5:0] n19667;
  wire [2:0] n19669;
  wire [2:0] n19671;
  wire [5:0] n19672;
  wire [2:0] n19674;
  wire [5:0] n19676;
  wire [2:0] n19678;
  wire [5:0] n19680;
  wire [2:0] n19682;
  wire [5:0] n19684;
  wire [2:0] n19685;
  wire [5:0] n19686;
  wire [2:0] n19688;
  wire [5:0] n19690;
  wire [31:0] n19702;
  wire [4:0] n19703;
  wire [31:0] n19704;
  wire n19706;
  wire [31:0] n19708;
  wire [9:0] n19709;
  wire [13:0] n19710;
  wire n19712;
  wire [10:0] n19713;
  wire [2:0] n19714;
  wire [13:0] n19715;
  wire n19717;
  wire [1:0] n19718;
  reg [13:0] n19719;
  wire n19721;
  wire n19723;
  wire n19724;
  wire n19726;
  wire [31:0] n19728;
  wire [31:0] n19729;
  wire [31:0] n19730;
  wire [31:0] n19732;
  wire [9:0] n19733;
  wire [13:0] n19734;
  wire [13:0] n19735;
  wire n19738;
  wire n19740;
  wire [10:0] n19741;
  wire [2:0] n19742;
  wire [13:0] n19743;
  wire [13:0] n19744;
  wire n19746;
  wire [1:0] n19747;
  reg [13:0] n19748;
  wire [13:0] n19750;
  wire [13:0] n19752;
  wire n19754;
  wire n19755;
  wire n19756;
  wire [1:0] n19757;
  wire [4:0] n19758;
  wire [5:0] n19760;
  wire [5:0] n19761;
  wire [7:0] n19762;
  wire [2:0] n19763;
  wire n19764;
  wire n19765;
  wire n19766;
  wire [3:0] n19767;
  wire n19768;
  wire [3:0] n19769;
  wire [4:0] n19770;
  wire [4:0] n19771;
  wire [4:0] n19772;
  wire [7:0] n19773;
  wire [7:0] n19774;
  wire [4:0] n19775;
  wire [4:0] n19777;
  wire [11:0] n19778;
  wire [2:0] n19779;
  wire [12:0] n19780;
  wire [13:0] n19782;
  wire n19784;
  wire [12:0] n19785;
  wire [13:0] n19787;
  wire n19789;
  wire [13:0] n19791;
  wire n19793;
  wire [13:0] n19795;
  wire n19797;
  wire [13:0] n19799;
  wire n19801;
  wire [13:0] n19803;
  wire n19805;
  wire [5:0] n19806;
  reg [13:0] n19807;
  wire [2:0] n19808;
  wire [4:0] n19809;
  wire [8:0] n19810;
  wire [4:0] n19811;
  wire [13:0] n19812;
  wire n19814;
  wire [7:0] n19815;
  wire [10:0] n19816;
  wire [2:0] n19817;
  wire [13:0] n19818;
  wire n19819;
  wire [1:0] n19820;
  wire [1:0] n19821;
  wire [1:0] n19822;
  wire [2:0] n19823;
  wire [7:0] n19824;
  wire [10:0] n19825;
  wire [2:0] n19826;
  wire [13:0] n19827;
  wire [13:0] n19828;
  wire n19830;
  wire [8:0] n19832;
  wire [4:0] n19833;
  wire [13:0] n19834;
  wire n19835;
  wire [1:0] n19836;
  wire [4:0] n19837;
  wire [6:0] n19838;
  wire [6:0] n19839;
  wire [6:0] n19840;
  wire [7:0] n19841;
  wire [2:0] n19842;
  wire [10:0] n19843;
  wire [2:0] n19844;
  wire [13:0] n19845;
  wire [13:0] n19846;
  wire n19848;
  wire [2:0] n19849;
  reg [13:0] n19850;
  wire [13:0] n19851;
  wire [13:0] n19855;
  wire [31:0] n19876;
  wire n19878;
  wire [31:0] n19879;
  wire n19881;
  wire [31:0] n19882;
  wire n19884;
  wire [31:0] n19885;
  wire n19887;
  wire n19888;
  wire n19890;
  wire [7:0] n19891;
  wire n19893;
  wire n19895;
  wire [7:0] n19896;
  wire n19898;
  wire [1:0] n19899;
  reg [7:0] n19900;
  reg [7:0] n19901;
  wire [7:0] n19902;
  wire [7:0] n19903;
  wire [7:0] n19904;
  wire [7:0] n19905;
  wire [7:0] n19906;
  wire [7:0] n19907;
  wire [2:0] n19908;
  wire n19910;
  wire n19911;
  wire n19912;
  wire n19913;
  wire n19914;
  wire n19915;
  wire n19916;
  wire n19917;
  wire n19918;
  wire n19919;
  wire n19920;
  wire n19921;
  wire n19922;
  wire n19923;
  wire n19925;
  wire n19927;
  wire n19929;
  wire n19931;
  wire [4:0] n19932;
  wire [7:0] n19933;
  reg [7:0] n19934;
  wire n19935;
  reg n19936;
  wire n19937;
  reg n19938;
  wire n19939;
  reg n19940;
  wire n19941;
  reg n19942;
  reg n19943;
  reg n19944;
  reg n19945;
  reg [7:0] n19946;
  reg [7:0] n19947;
  reg [7:0] n19948;
  wire [2:0] n19949;
  wire n19951;
  wire n19953;
  wire n19954;
  wire n19955;
  wire n19956;
  wire n19957;
  wire n19958;
  wire n19959;
  wire n19960;
  wire n19961;
  wire n19962;
  wire n19963;
  wire n19964;
  wire n19965;
  wire n19966;
  wire n19967;
  wire n19968;
  wire n19969;
  wire n19970;
  wire n19971;
  wire n19972;
  wire n19973;
  wire n19974;
  wire n19975;
  wire n19976;
  wire n19977;
  wire n19978;
  wire n19979;
  wire n19980;
  wire n19981;
  wire n19982;
  wire n19983;
  wire n19984;
  wire n19985;
  wire n19986;
  wire n19987;
  wire n19988;
  wire n19989;
  wire n19990;
  wire n19991;
  wire n19992;
  wire n19993;
  wire n19994;
  wire n19995;
  wire n19996;
  wire n19997;
  wire n19998;
  wire n19999;
  wire n20000;
  wire n20001;
  wire n20002;
  wire n20003;
  wire n20004;
  wire n20005;
  wire n20006;
  wire n20007;
  wire n20008;
  wire n20009;
  wire n20010;
  wire n20011;
  wire n20012;
  wire n20013;
  wire n20014;
  wire n20015;
  wire n20016;
  wire n20017;
  wire n20018;
  wire n20019;
  wire n20020;
  wire n20021;
  wire n20022;
  wire n20023;
  wire n20024;
  wire n20025;
  wire n20026;
  wire n20027;
  wire n20028;
  wire n20029;
  wire n20030;
  wire n20031;
  wire n20032;
  wire n20033;
  wire n20034;
  wire n20035;
  wire n20036;
  wire n20037;
  wire n20038;
  wire n20039;
  wire n20040;
  wire n20041;
  wire n20042;
  wire n20043;
  wire n20044;
  wire n20045;
  wire n20046;
  wire n20047;
  wire n20048;
  wire n20049;
  wire n20050;
  wire n20051;
  wire n20052;
  wire n20053;
  wire n20054;
  wire n20055;
  wire n20056;
  wire n20057;
  wire n20058;
  wire n20059;
  wire n20060;
  wire n20061;
  wire n20062;
  wire n20063;
  wire n20064;
  wire n20065;
  wire n20066;
  wire n20067;
  wire n20068;
  wire n20069;
  wire n20070;
  wire n20071;
  wire n20072;
  wire n20073;
  wire n20074;
  wire n20075;
  wire n20076;
  wire n20077;
  wire n20078;
  wire n20079;
  wire n20080;
  wire n20081;
  wire n20082;
  wire n20083;
  wire n20084;
  wire n20085;
  wire n20086;
  wire n20087;
  wire n20088;
  wire n20089;
  wire n20090;
  wire n20091;
  wire n20092;
  wire n20093;
  wire n20094;
  wire n20095;
  wire n20096;
  wire n20097;
  wire n20098;
  wire n20099;
  wire n20100;
  wire n20101;
  wire n20102;
  wire n20103;
  wire n20104;
  wire n20105;
  wire n20106;
  wire n20107;
  wire n20108;
  wire n20109;
  wire n20110;
  wire n20111;
  wire n20112;
  wire n20113;
  wire n20114;
  wire n20115;
  wire n20116;
  wire n20117;
  wire n20118;
  wire n20119;
  wire n20120;
  wire n20121;
  wire n20122;
  wire n20123;
  wire n20124;
  wire n20125;
  wire n20126;
  wire n20127;
  wire n20128;
  wire n20129;
  wire n20130;
  wire n20131;
  wire n20132;
  wire n20133;
  wire n20134;
  wire n20135;
  wire n20136;
  wire n20137;
  wire n20138;
  wire n20139;
  wire n20140;
  wire n20141;
  wire n20142;
  wire n20143;
  wire n20144;
  wire n20145;
  wire n20146;
  wire n20147;
  wire n20148;
  wire n20149;
  wire n20150;
  wire n20151;
  wire n20152;
  wire n20153;
  wire n20154;
  wire n20155;
  wire n20156;
  wire n20157;
  wire n20158;
  wire n20159;
  wire n20160;
  wire n20161;
  wire n20162;
  wire n20163;
  wire n20164;
  wire n20165;
  wire n20166;
  wire n20167;
  wire n20168;
  wire n20169;
  wire n20170;
  wire n20171;
  wire n20172;
  wire n20173;
  wire n20174;
  wire n20175;
  wire n20176;
  wire n20177;
  wire n20178;
  wire n20179;
  wire n20180;
  wire n20181;
  wire n20182;
  wire n20183;
  wire n20184;
  wire n20185;
  wire n20186;
  wire n20187;
  wire n20188;
  wire n20189;
  wire n20190;
  wire n20191;
  wire n20192;
  wire n20193;
  wire n20194;
  wire n20195;
  wire n20196;
  wire n20197;
  wire n20198;
  wire n20199;
  wire n20200;
  wire n20201;
  wire n20202;
  wire n20203;
  wire n20204;
  wire n20205;
  wire n20206;
  wire n20207;
  wire n20208;
  wire n20209;
  wire n20211;
  wire [2:0] n20212;
  wire [7:0] n20213;
  reg [7:0] n20214;
  reg n20216;
  reg n20218;
  reg n20220;
  reg [7:0] n20221;
  wire n20222;
  reg n20223;
  wire n20224;
  reg n20225;
  wire n20226;
  reg n20227;
  wire n20228;
  reg n20229;
  wire n20230;
  reg n20231;
  wire n20232;
  reg n20233;
  wire n20234;
  reg n20235;
  wire n20236;
  reg n20237;
  wire n20238;
  reg n20239;
  wire n20240;
  reg n20241;
  wire n20242;
  reg n20243;
  wire n20244;
  reg n20245;
  wire n20246;
  reg n20247;
  wire n20248;
  reg n20249;
  wire n20250;
  reg n20251;
  wire n20252;
  reg n20253;
  wire n20254;
  reg n20255;
  wire n20256;
  reg n20257;
  wire n20258;
  reg n20259;
  wire n20260;
  reg n20261;
  wire n20262;
  reg n20263;
  wire n20264;
  reg n20265;
  wire n20266;
  reg n20267;
  wire n20268;
  reg n20269;
  wire n20270;
  reg n20271;
  wire n20272;
  reg n20273;
  wire n20274;
  reg n20275;
  wire n20276;
  reg n20277;
  wire n20278;
  reg n20279;
  wire n20280;
  reg n20281;
  wire n20282;
  reg n20283;
  wire n20284;
  reg n20285;
  wire [8:0] n20286;
  wire [7:0] n20287;
  wire [7:0] n20288;
  wire n20289;
  wire n20290;
  wire n20291;
  wire [2:0] n20292;
  wire [2:0] n20293;
  wire n20294;
  wire n20295;
  wire n20296;
  wire [7:0] n20297;
  wire [7:0] n20298;
  wire [7:0] n20299;
  wire [7:0] n20300;
  wire [7:0] n20301;
  wire [7:0] n20302;
  wire [7:0] n20303;
  wire [7:0] n20304;
  wire [7:0] n20305;
  wire [8:0] n20306;
  wire [8:0] n20307;
  wire [2:0] n20308;
  wire n20309;
  wire n20310;
  wire n20311;
  wire [7:0] n20312;
  wire [7:0] n20313;
  wire [7:0] n20314;
  wire [7:0] n20315;
  wire [7:0] n20316;
  wire [7:0] n20317;
  wire [7:0] n20318;
  wire [8:0] n20319;
  wire [2:0] n20320;
  wire n20321;
  wire n20322;
  wire n20323;
  wire [7:0] n20324;
  wire [7:0] n20325;
  wire [7:0] n20326;
  wire [7:0] n20327;
  wire [7:0] n20328;
  wire n20329;
  wire n20330;
  wire [8:0] n20332;
  wire [2:0] n20334;
  wire n20336;
  wire n20338;
  wire n20340;
  wire [7:0] n20342;
  wire [7:0] n20344;
  wire [7:0] n20346;
  wire [7:0] n20348;
  wire [7:0] n20350;
  wire [7:0] n20352;
  wire [7:0] n20354;
  wire [31:0] n20371;
  wire n20373;
  wire [5:0] n20374;
  wire [31:0] n20375;
  wire n20377;
  wire [31:0] n20378;
  wire n20380;
  wire n20381;
  wire n20383;
  wire [5:0] n20384;
  wire [4:0] n20385;
  wire n20388;
  wire [5:0] n20389;
  wire [5:0] n20390;
  wire n20392;
  wire [5:0] n20394;
  wire n20396;
  wire [5:0] n20397;
  wire [2:0] n20398;
  wire n20399;
  wire [7:0] n20400;
  wire n20401;
  wire n20402;
  wire [1:0] n20403;
  wire n20404;
  wire [2:0] n20405;
  wire n20406;
  wire [3:0] n20407;
  wire n20408;
  wire [4:0] n20409;
  wire n20410;
  wire [5:0] n20411;
  wire n20412;
  wire [6:0] n20413;
  wire n20414;
  wire [7:0] n20415;
  wire n20416;
  wire n20417;
  wire [1:0] n20418;
  wire n20419;
  wire [2:0] n20420;
  wire n20421;
  wire [3:0] n20422;
  wire n20423;
  wire [4:0] n20424;
  wire n20425;
  wire [5:0] n20426;
  wire n20427;
  wire [6:0] n20428;
  wire n20429;
  wire [7:0] n20430;
  wire n20431;
  wire n20432;
  wire [1:0] n20433;
  wire n20434;
  wire [2:0] n20435;
  wire n20436;
  wire [3:0] n20437;
  wire n20438;
  wire [4:0] n20439;
  wire n20440;
  wire [5:0] n20441;
  wire n20442;
  wire [6:0] n20443;
  wire n20444;
  wire [7:0] n20445;
  wire n20446;
  wire n20447;
  wire [1:0] n20448;
  wire n20449;
  wire [2:0] n20450;
  wire n20451;
  wire [3:0] n20452;
  wire n20453;
  wire [4:0] n20454;
  wire n20455;
  wire [5:0] n20456;
  wire n20457;
  wire [6:0] n20458;
  wire n20459;
  wire [7:0] n20460;
  wire [7:0] n20461;
  wire [7:0] n20462;
  wire [7:0] n20463;
  wire [7:0] n20464;
  wire n20466;
  wire [6:0] n20467;
  wire [6:0] n20468;
  wire [6:0] n20469;
  wire [6:0] n20470;
  reg n20471;
  reg n20472;
  wire n20473;
  wire n20474;
  reg n20475;
  wire [6:0] n20476;
  reg [6:0] n20477;
  wire n20478;
  wire n20479;
  reg n20480;
  wire [6:0] n20481;
  reg [6:0] n20482;
  wire n20483;
  wire n20484;
  reg n20485;
  wire [6:0] n20486;
  reg [6:0] n20487;
  wire n20488;
  wire n20489;
  reg n20490;
  wire [6:0] n20491;
  reg [6:0] n20492;
  wire n20493;
  wire n20494;
  wire [7:0] n20495;
  wire [7:0] n20496;
  wire [7:0] n20497;
  wire [7:0] n20498;
  wire [7:0] n20499;
  wire [7:0] n20500;
  wire [7:0] n20501;
  wire [7:0] n20502;
  wire [5:0] n20503;
  wire n20504;
  wire n20505;
  wire [7:0] n20506;
  wire [7:0] n20507;
  wire [7:0] n20508;
  wire [7:0] n20509;
  wire n20510;
  wire n20512;
  wire n20514;
  wire [7:0] n20516;
  wire [7:0] n20518;
  wire [7:0] n20520;
  wire [7:0] n20522;
  wire [5:0] n20524;
  wire n20533;
  wire n20534;
  wire n20535;
  wire n20536;
  wire n20537;
  wire n20538;
  wire n20539;
  wire n20540;
  wire n20541;
  wire n20542;
  wire n20543;
  wire n20544;
  wire n20545;
  wire n20546;
  wire n20547;
  wire n20548;
  wire n20549;
  wire n20550;
  wire n20551;
  wire n20552;
  wire n20553;
  wire n20554;
  wire n20555;
  wire n20556;
  wire n20557;
  wire n20558;
  wire n20559;
  wire n20560;
  wire n20562;
  wire [4:0] n20563;
  wire [13:0] n20564;
  reg [13:0] n20565;
  reg n20566;
  reg [8:0] n20567;
  reg [7:0] n20568;
  reg [2:0] n20569;
  reg n20570;
  reg n20571;
  reg n20572;
  reg n20573;
  reg [7:0] n20574;
  reg [7:0] n20575;
  reg [7:0] n20576;
  reg [7:0] n20577;
  reg [7:0] n20578;
  reg [7:0] n20579;
  reg [7:0] n20580;
  reg [7:0] n20581;
  reg [7:0] n20582;
  reg [5:0] n20583;
  reg [7:0] n20584;
  reg [7:0] n20585;
  reg [2:0] n20586;
  reg [5:0] n20587;
  assign vram_a = n20565; //(module output)
  assign color = n20563; //(module output)
  assign bg_priority = n20566; //(module output)
  // upstream/rtl/vdp_background:41
  assign tile_index = n20567; // (signal)
  // upstream/rtl/vdp_background:42
  assign x = n20568; // (signal)
  // upstream/rtl/vdp_background:43
  assign tile_y = n20569; // (signal)
  // upstream/rtl/vdp_background:44
  assign palette = n20570; // (signal)
  // upstream/rtl/vdp_background:45
  assign palette_shift = n20571; // (signal)
  // upstream/rtl/vdp_background:46
  assign priority_latch = n20572; // (signal)
  // upstream/rtl/vdp_background:47
  assign flip_x = n20573; // (signal)
  // upstream/rtl/vdp_background:54
  assign datac = n20574; // (signal)
  // upstream/rtl/vdp_background:55
  assign data0 = n20575; // (signal)
  // upstream/rtl/vdp_background:56
  assign data1 = n20576; // (signal)
  // upstream/rtl/vdp_background:57
  assign data2 = n20577; // (signal)
  // upstream/rtl/vdp_background:58
  assign data3 = n20578; // (signal)
  // upstream/rtl/vdp_background:60
  assign shift0 = n20579; // (signal)
  // upstream/rtl/vdp_background:61
  assign shift1 = n20580; // (signal)
  // upstream/rtl/vdp_background:62
  assign shift2 = n20581; // (signal)
  // upstream/rtl/vdp_background:63
  assign shift3 = n20582; // (signal)
  // upstream/rtl/vdp_background:65
  assign text_shift = n20583;
  // upstream/rtl/vdp_background:66
  assign text_tile_index = n20584;
  // upstream/rtl/vdp_background:67
  assign text_pattern = n20585;
  // upstream/rtl/vdp_background:68
  assign text_phase = n20586;
  // upstream/rtl/vdp_background:69
  assign text_column = n20587;
  // upstream/rtl/vdp_background:71
  assign text_mode = n19605; // (signal)
  // upstream/rtl/vdp_background:72
  assign gfx1_mode = n19615; // (signal)
  // upstream/rtl/vdp_background:76
  assign n19599 = ~smode_m4;
  // upstream/rtl/vdp_background:76
  assign n19600 = mode_m1_raw & n19599;
  // upstream/rtl/vdp_background:76
  assign n19601 = ~mode_m2_raw;
  // upstream/rtl/vdp_background:76
  assign n19602 = n19601 & n19600;
  // upstream/rtl/vdp_background:76
  assign n19603 = ~mode_m3_raw;
  // upstream/rtl/vdp_background:76
  assign n19604 = n19603 & n19602;
  // upstream/rtl/vdp_background:76
  assign n19605 = n19604 ? 1'b1 : 1'b0;
  // upstream/rtl/vdp_background:77
  assign n19608 = ~smode_m4;
  // upstream/rtl/vdp_background:77
  assign n19609 = ~mode_m1_raw;
  // upstream/rtl/vdp_background:77
  assign n19610 = n19609 & n19608;
  // upstream/rtl/vdp_background:77
  assign n19611 = ~mode_m2_raw;
  // upstream/rtl/vdp_background:77
  assign n19612 = n19611 & n19610;
  // upstream/rtl/vdp_background:77
  assign n19613 = ~mode_m3_raw;
  // upstream/rtl/vdp_background:77
  assign n19614 = n19613 & n19612;
  // upstream/rtl/vdp_background:77
  assign n19615 = n19614 ? 1'b1 : 1'b0;
  // upstream/rtl/vdp_background:85
  assign n19620 = ~smode_m4;
  // upstream/rtl/vdp_background:87
  assign n19621 = ~disable_hscroll;
  // upstream/rtl/vdp_background:87
  assign n19623 = $unsigned(screen_y) >= $unsigned(9'b000010000);
  // upstream/rtl/vdp_background:87
  assign n19624 = n19621 | n19623;
  // upstream/rtl/vdp_background:88
  assign n19626 = 8'b11101000 - scroll_x_latched;
  // upstream/rtl/vdp_background:87
  assign n19628 = n19624 ? n19626 : 8'b11101000;
  // upstream/rtl/vdp_background:85
  assign n19630 = n19620 ? 8'b11110000 : n19628;
  // upstream/rtl/vdp_background:94
  assign n19631 = ~smode_m4;
  // upstream/rtl/vdp_background:101
  assign n19632 = ~disable_hscroll;
  // upstream/rtl/vdp_background:101
  assign n19634 = $unsigned(screen_y) >= $unsigned(9'b000010000);
  // upstream/rtl/vdp_background:101
  assign n19635 = n19632 | n19634;
  // upstream/rtl/vdp_background:104
  assign n19637 = 8'b11101000 - scroll_x_latched;
  // upstream/rtl/vdp_background:101
  assign n19639 = n19635 ? n19637 : 8'b11101000;
  // upstream/rtl/vdp_background:94
  assign n19641 = n19631 ? 8'b11110000 : n19639;
  // upstream/rtl/vdp_background:109
  assign n19643 = x + 8'b00000001;
  // upstream/rtl/vdp_background:93
  assign n19644 = reset ? n19641 : n19643;
  // upstream/rtl/vdp_background:92
  assign n19645 = ce_pix ? n19644 : x;
  // upstream/rtl/vdp_background:84
  assign n19646 = ss_restore ? n19630 : n19645;
  // upstream/rtl/vdp_background:124
  assign n19652 = ~text_mode;
  // upstream/rtl/vdp_background:124
  assign n19653 = reset | n19652;
  // upstream/rtl/vdp_background:127
  assign n19654 = {23'b0, screen_x};  // uext
  // upstream/rtl/vdp_background:127
  assign n19656 = n19654 == 32'b00000000000000000000000000000111;
  // upstream/rtl/vdp_background:130
  assign n19657 = {23'b0, screen_x};  // uext
  // upstream/rtl/vdp_background:130
  assign n19659 = $signed(n19657) >= $signed(32'b00000000000000000000000000001000);
  // upstream/rtl/vdp_background:130
  assign n19660 = {23'b0, screen_x};  // uext
  // upstream/rtl/vdp_background:130
  assign n19662 = $signed(n19660) < $signed(32'b00000000000000000000000011110111);
  // upstream/rtl/vdp_background:130
  assign n19663 = n19662 & n19659;
  // upstream/rtl/vdp_background:131
  assign n19665 = text_phase == 3'b101;
  // upstream/rtl/vdp_background:133
  assign n19667 = text_column + 6'b000001;
  // upstream/rtl/vdp_background:135
  assign n19669 = text_phase + 3'b001;
  // upstream/rtl/vdp_background:131
  assign n19671 = n19665 ? 3'b000 : n19669;
  // upstream/rtl/vdp_background:131
  assign n19672 = n19665 ? n19667 : text_column;
  // upstream/rtl/vdp_background:130
  assign n19674 = n19663 ? n19671 : 3'b000;
  // upstream/rtl/vdp_background:130
  assign n19676 = n19663 ? n19672 : 6'b000000;
  // upstream/rtl/vdp_background:127
  assign n19678 = n19656 ? 3'b000 : n19674;
  // upstream/rtl/vdp_background:127
  assign n19680 = n19656 ? 6'b000000 : n19676;
  // upstream/rtl/vdp_background:124
  assign n19682 = n19653 ? 3'b000 : n19678;
  // upstream/rtl/vdp_background:124
  assign n19684 = n19653 ? 6'b000000 : n19680;
  // upstream/rtl/vdp_background:123
  assign n19685 = ce_pix ? n19682 : text_phase;
  // upstream/rtl/vdp_background:123
  assign n19686 = ce_pix ? n19684 : text_column;
  // upstream/rtl/vdp_background:120
  assign n19688 = ss_restore ? 3'b000 : n19685;
  // upstream/rtl/vdp_background:120
  assign n19690 = ss_restore ? 6'b000000 : n19686;
  // upstream/rtl/vdp_background:157
  assign n19702 = {23'b0, screen_x};  // uext
  // upstream/rtl/vdp_background:160
  assign n19703 = y[7:3]; // extract
  // upstream/rtl/vdp_background:160
  assign n19704 = {27'b0, n19703};  // uext
  // upstream/rtl/vdp_background:161
  assign n19706 = $signed(n19702) < $signed(32'b00000000000000000000000000001000);
  // upstream/rtl/vdp_background:164
  assign n19708 = $signed(n19704) * $signed(32'b00000000000000000000000000101000); // smul
  // upstream/rtl/vdp_background:164
  assign n19709 = n19708[9:0];  // trunc
  // upstream/rtl/vdp_background:164
  assign n19710 = {table_address, n19709};
  // upstream/rtl/vdp_background:163
  assign n19712 = n19702 == 32'b00000000000000000000000000000000;
  // upstream/rtl/vdp_background:166
  assign n19713 = {pt_address, text_tile_index};
  // upstream/rtl/vdp_background:166
  assign n19714 = y[2:0]; // extract
  // upstream/rtl/vdp_background:166
  assign n19715 = {n19713, n19714};
  // upstream/rtl/vdp_background:165
  assign n19717 = n19702 == 32'b00000000000000000000000000000010;
  // upstream/rtl/vdp_background:162
  assign n19718 = {n19717, n19712};
  // upstream/rtl/vdp_background:162
  always @*
    case (n19718)
      2'b10: n19719 = n19715;
      2'b01: n19719 = n19710;
      default: n19719 = n20565;
    endcase
  // upstream/rtl/vdp_background:170
  assign n19721 = $signed(n19702) >= $signed(32'b00000000000000000000000000001000);
  // upstream/rtl/vdp_background:170
  assign n19723 = $signed(n19702) < $signed(32'b00000000000000000000000011111000);
  // upstream/rtl/vdp_background:170
  assign n19724 = n19723 & n19721;
  // upstream/rtl/vdp_background:173
  assign n19726 = $unsigned(text_column) < $unsigned(6'b100111);
  // upstream/rtl/vdp_background:174
  assign n19728 = $signed(n19704) * $signed(32'b00000000000000000000000000101000); // smul
  // upstream/rtl/vdp_background:174
  assign n19729 = {26'b0, text_column};  // uext
  // upstream/rtl/vdp_background:174
  assign n19730 = n19728 + n19729;
  // upstream/rtl/vdp_background:174
  assign n19732 = n19730 + 32'b00000000000000000000000000000001;
  // upstream/rtl/vdp_background:175
  assign n19733 = n19732[9:0];  // trunc
  // upstream/rtl/vdp_background:175
  assign n19734 = {table_address, n19733};
  // upstream/rtl/vdp_background:173
  assign n19735 = n19726 ? n19734 : n20565;
  // upstream/rtl/vdp_background:172
  assign n19738 = text_phase == 3'b000;
  // upstream/rtl/vdp_background:178
  assign n19740 = $unsigned(text_column) < $unsigned(6'b100111);
  // upstream/rtl/vdp_background:179
  assign n19741 = {pt_address, text_tile_index};
  // upstream/rtl/vdp_background:179
  assign n19742 = y[2:0]; // extract
  // upstream/rtl/vdp_background:179
  assign n19743 = {n19741, n19742};
  // upstream/rtl/vdp_background:178
  assign n19744 = n19740 ? n19743 : n20565;
  // upstream/rtl/vdp_background:177
  assign n19746 = text_phase == 3'b010;
  // upstream/rtl/vdp_background:171
  assign n19747 = {n19746, n19738};
  // upstream/rtl/vdp_background:171
  always @*
    case (n19747)
      2'b10: n19748 = n19744;
      2'b01: n19748 = n19735;
      default: n19748 = n20565;
    endcase
  // upstream/rtl/vdp_background:170
  assign n19750 = n19724 ? n19748 : n20565;
  // upstream/rtl/vdp_background:161
  assign n19752 = n19706 ? n19719 : n19750;
  // upstream/rtl/vdp_background:189
  assign n19754 = smode_m1 | smode_m3;
  // upstream/rtl/vdp_background:189
  assign n19755 = ~legacy_ext_nt;
  // upstream/rtl/vdp_background:189
  assign n19756 = n19755 & n19754;
  // upstream/rtl/vdp_background:190
  assign n19757 = table_address[3:2]; // extract
  // upstream/rtl/vdp_background:190
  assign n19758 = y[7:3]; // extract
  // upstream/rtl/vdp_background:190
  assign n19760 = {1'b0, n19758};  // uext
  // upstream/rtl/vdp_background:190
  assign n19761 = 6'b011100 + n19760;
  // upstream/rtl/vdp_background:190
  assign n19762 = {n19757, n19761};
  // upstream/rtl/vdp_background:192
  assign n19763 = table_address[3:1]; // extract
  // upstream/rtl/vdp_background:194
  assign n19764 = table_address[0]; // extract
  // upstream/rtl/vdp_background:194
  assign n19765 = y[7]; // extract
  // upstream/rtl/vdp_background:194
  assign n19766 = n19764 & n19765;
  // upstream/rtl/vdp_background:195
  assign n19767 = y[6:3]; // extract
  // upstream/rtl/vdp_background:197
  assign n19768 = y[7]; // extract
  // upstream/rtl/vdp_background:198
  assign n19769 = y[6:3]; // extract
  // upstream/rtl/vdp_background:193
  assign n19770 = {n19768, n19769};
  // upstream/rtl/vdp_background:193
  assign n19771 = {n19766, n19767};
  // upstream/rtl/vdp_background:193
  assign n19772 = ysj_quirk ? n19771 : n19770;
  // upstream/rtl/vdp_background:189
  assign n19773 = {n19763, n19772};
  // upstream/rtl/vdp_background:189
  assign n19774 = n19756 ? n19762 : n19773;
  // upstream/rtl/vdp_background:201
  assign n19775 = x[7:3]; // extract
  // upstream/rtl/vdp_background:201
  assign n19777 = n19775 + 5'b00001;
  // upstream/rtl/vdp_background:202
  assign n19778 = {tile_index, tile_y};
  // upstream/rtl/vdp_background:204
  assign n19779 = x[2:0]; // extract
  // upstream/rtl/vdp_background:149
  assign n19780 = {n19774, n19777};
  // upstream/rtl/vdp_background:205
  assign n19782 = {n19780, 1'b0};
  // upstream/rtl/vdp_background:205
  assign n19784 = n19779 == 3'b000;
  // upstream/rtl/vdp_background:149
  assign n19785 = {n19774, n19777};
  // upstream/rtl/vdp_background:206
  assign n19787 = {n19785, 1'b1};
  // upstream/rtl/vdp_background:206
  assign n19789 = n19779 == 3'b001;
  // upstream/rtl/vdp_background:207
  assign n19791 = {n19778, 2'b00};
  // upstream/rtl/vdp_background:207
  assign n19793 = n19779 == 3'b011;
  // upstream/rtl/vdp_background:208
  assign n19795 = {n19778, 2'b01};
  // upstream/rtl/vdp_background:208
  assign n19797 = n19779 == 3'b100;
  // upstream/rtl/vdp_background:209
  assign n19799 = {n19778, 2'b10};
  // upstream/rtl/vdp_background:209
  assign n19801 = n19779 == 3'b101;
  // upstream/rtl/vdp_background:210
  assign n19803 = {n19778, 2'b11};
  // upstream/rtl/vdp_background:210
  assign n19805 = n19779 == 3'b110;
  // upstream/rtl/vdp_background:204
  assign n19806 = {n19805, n19801, n19797, n19793, n19789, n19784};
  // upstream/rtl/vdp_background:204
  always @*
    case (n19806)
      6'b100000: n19807 = n19803;
      6'b010000: n19807 = n19799;
      6'b001000: n19807 = n19795;
      6'b000100: n19807 = n19791;
      6'b000010: n19807 = n19787;
      6'b000001: n19807 = n19782;
      default: n19807 = n20565;
    endcase
  // upstream/rtl/vdp_background:220
  assign n19808 = x[2:0]; // extract
  // upstream/rtl/vdp_background:221
  assign n19809 = y[7:3]; // extract
  // upstream/rtl/vdp_background:221
  assign n19810 = {table_address, n19809};
  // upstream/rtl/vdp_background:221
  assign n19811 = x[7:3]; // extract
  // upstream/rtl/vdp_background:221
  assign n19812 = {n19810, n19811};
  // upstream/rtl/vdp_background:221
  assign n19814 = n19808 == 3'b000;
  // upstream/rtl/vdp_background:225
  assign n19815 = tile_index[7:0]; // extract
  // upstream/rtl/vdp_background:225
  assign n19816 = {pt_address, n19815};
  // upstream/rtl/vdp_background:225
  assign n19817 = y[2:0]; // extract
  // upstream/rtl/vdp_background:225
  assign n19818 = {n19816, n19817};
  // upstream/rtl/vdp_background:228
  assign n19819 = pt_address[2]; // extract
  // upstream/rtl/vdp_background:228
  assign n19820 = y[7:6]; // extract
  // upstream/rtl/vdp_background:228
  assign n19821 = pt_address[1:0]; // extract
  // upstream/rtl/vdp_background:228
  assign n19822 = n19820 & n19821;
  // upstream/rtl/vdp_background:228
  assign n19823 = {n19819, n19822};
  // upstream/rtl/vdp_background:229
  assign n19824 = tile_index[7:0]; // extract
  // upstream/rtl/vdp_background:228
  assign n19825 = {n19823, n19824};
  // upstream/rtl/vdp_background:229
  assign n19826 = y[2:0]; // extract
  // upstream/rtl/vdp_background:229
  assign n19827 = {n19825, n19826};
  // upstream/rtl/vdp_background:223
  assign n19828 = gfx1_mode ? n19818 : n19827;
  // upstream/rtl/vdp_background:222
  assign n19830 = n19808 == 3'b010;
  // upstream/rtl/vdp_background:234
  assign n19832 = {ct_address, 1'b0};
  // upstream/rtl/vdp_background:234
  assign n19833 = tile_index[7:3]; // extract
  // upstream/rtl/vdp_background:234
  assign n19834 = {n19832, n19833};
  // upstream/rtl/vdp_background:237
  assign n19835 = ct_address[7]; // extract
  // upstream/rtl/vdp_background:238
  assign n19836 = y[7:6]; // extract
  // upstream/rtl/vdp_background:238
  assign n19837 = tile_index[7:3]; // extract
  // upstream/rtl/vdp_background:238
  assign n19838 = {n19836, n19837};
  // upstream/rtl/vdp_background:238
  assign n19839 = ct_address[6:0]; // extract
  // upstream/rtl/vdp_background:238
  assign n19840 = n19838 & n19839;
  // upstream/rtl/vdp_background:237
  assign n19841 = {n19835, n19840};
  // upstream/rtl/vdp_background:239
  assign n19842 = tile_index[2:0]; // extract
  // upstream/rtl/vdp_background:238
  assign n19843 = {n19841, n19842};
  // upstream/rtl/vdp_background:239
  assign n19844 = y[2:0]; // extract
  // upstream/rtl/vdp_background:239
  assign n19845 = {n19843, n19844};
  // upstream/rtl/vdp_background:232
  assign n19846 = gfx1_mode ? n19834 : n19845;
  // upstream/rtl/vdp_background:231
  assign n19848 = n19808 == 3'b011;
  // upstream/rtl/vdp_background:220
  assign n19849 = {n19848, n19830, n19814};
  // upstream/rtl/vdp_background:220
  always @*
    case (n19849)
      3'b100: n19850 = n19846;
      3'b010: n19850 = n19828;
      3'b001: n19850 = n19812;
      default: n19850 = n20565;
    endcase
  // upstream/rtl/vdp_background:186
  assign n19851 = smode_m4 ? n19807 : n19850;
  // upstream/rtl/vdp_background:159
  assign n19855 = text_mode ? n19752 : n19851;
  // upstream/rtl/vdp_background:268
  assign n19876 = {23'b0, screen_x};  // uext
  // upstream/rtl/vdp_background:268
  assign n19878 = n19876 == 32'b00000000000000000000000000000001;
  // upstream/rtl/vdp_background:270
  assign n19879 = {23'b0, screen_x};  // uext
  // upstream/rtl/vdp_background:270
  assign n19881 = n19879 == 32'b00000000000000000000000000000011;
  // upstream/rtl/vdp_background:272
  assign n19882 = {23'b0, screen_x};  // uext
  // upstream/rtl/vdp_background:272
  assign n19884 = $signed(n19882) >= $signed(32'b00000000000000000000000000001000);
  // upstream/rtl/vdp_background:272
  assign n19885 = {23'b0, screen_x};  // uext
  // upstream/rtl/vdp_background:272
  assign n19887 = $signed(n19885) < $signed(32'b00000000000000000000000011111000);
  // upstream/rtl/vdp_background:272
  assign n19888 = n19887 & n19884;
  // upstream/rtl/vdp_background:275
  assign n19890 = $unsigned(text_column) < $unsigned(6'b100111);
  // upstream/rtl/vdp_background:275
  assign n19891 = n19890 ? vram_d : text_tile_index;
  // upstream/rtl/vdp_background:274
  assign n19893 = text_phase == 3'b001;
  // upstream/rtl/vdp_background:279
  assign n19895 = $unsigned(text_column) < $unsigned(6'b100111);
  // upstream/rtl/vdp_background:279
  assign n19896 = n19895 ? vram_d : text_pattern;
  // upstream/rtl/vdp_background:278
  assign n19898 = text_phase == 3'b011;
  // upstream/rtl/vdp_background:273
  assign n19899 = {n19898, n19893};
  // upstream/rtl/vdp_background:273
  always @*
    case (n19899)
      2'b10: n19900 = text_tile_index;
      2'b01: n19900 = n19891;
      default: n19900 = text_tile_index;
    endcase
  // upstream/rtl/vdp_background:273
  always @*
    case (n19899)
      2'b10: n19901 = n19896;
      2'b01: n19901 = text_pattern;
      default: n19901 = text_pattern;
    endcase
  // upstream/rtl/vdp_background:272
  assign n19902 = n19888 ? n19900 : text_tile_index;
  // upstream/rtl/vdp_background:272
  assign n19903 = n19888 ? n19901 : text_pattern;
  // upstream/rtl/vdp_background:270
  assign n19904 = n19881 ? text_tile_index : n19902;
  // upstream/rtl/vdp_background:270
  assign n19905 = n19881 ? vram_d : n19903;
  // upstream/rtl/vdp_background:268
  assign n19906 = n19878 ? vram_d : n19904;
  // upstream/rtl/vdp_background:268
  assign n19907 = n19878 ? text_pattern : n19905;
  // upstream/rtl/vdp_background:288
  assign n19908 = x[2:0]; // extract
  // upstream/rtl/vdp_background:289
  assign n19910 = n19908 == 3'b001;
  // upstream/rtl/vdp_background:292
  assign n19911 = vram_d[0]; // extract
  // upstream/rtl/vdp_background:293
  assign n19912 = vram_d[1]; // extract
  // upstream/rtl/vdp_background:294
  assign n19913 = y[0]; // extract
  // upstream/rtl/vdp_background:294
  assign n19914 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:294
  assign n19915 = n19913 ^ n19914;
  // upstream/rtl/vdp_background:295
  assign n19916 = y[1]; // extract
  // upstream/rtl/vdp_background:295
  assign n19917 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:295
  assign n19918 = n19916 ^ n19917;
  // upstream/rtl/vdp_background:296
  assign n19919 = y[2]; // extract
  // upstream/rtl/vdp_background:296
  assign n19920 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:296
  assign n19921 = n19919 ^ n19920;
  // upstream/rtl/vdp_background:297
  assign n19922 = vram_d[3]; // extract
  // upstream/rtl/vdp_background:298
  assign n19923 = vram_d[4]; // extract
  // upstream/rtl/vdp_background:291
  assign n19925 = n19908 == 3'b010;
  // upstream/rtl/vdp_background:299
  assign n19927 = n19908 == 3'b100;
  // upstream/rtl/vdp_background:301
  assign n19929 = n19908 == 3'b101;
  // upstream/rtl/vdp_background:303
  assign n19931 = n19908 == 3'b110;
  // upstream/rtl/vdp_background:288
  assign n19932 = {n19931, n19929, n19927, n19925, n19910};
  // upstream/rtl/vdp_background:41
  assign n19933 = tile_index[7:0]; // extract
  // upstream/rtl/vdp_background:288
  always @*
    case (n19932)
      5'b10000: n19934 = n19933;
      5'b01000: n19934 = n19933;
      5'b00100: n19934 = n19933;
      5'b00010: n19934 = n19933;
      5'b00001: n19934 = vram_d;
      default: n19934 = n19933;
    endcase
  // upstream/rtl/vdp_background:41
  assign n19935 = tile_index[8]; // extract
  // upstream/rtl/vdp_background:288
  always @*
    case (n19932)
      5'b10000: n19936 = n19935;
      5'b01000: n19936 = n19935;
      5'b00100: n19936 = n19935;
      5'b00010: n19936 = n19911;
      5'b00001: n19936 = n19935;
      default: n19936 = n19935;
    endcase
  // upstream/rtl/vdp_background:43
  assign n19937 = tile_y[0]; // extract
  // upstream/rtl/vdp_background:288
  always @*
    case (n19932)
      5'b10000: n19938 = n19937;
      5'b01000: n19938 = n19937;
      5'b00100: n19938 = n19937;
      5'b00010: n19938 = n19915;
      5'b00001: n19938 = n19937;
      default: n19938 = n19937;
    endcase
  // upstream/rtl/vdp_background:43
  assign n19939 = tile_y[1]; // extract
  // upstream/rtl/vdp_background:288
  always @*
    case (n19932)
      5'b10000: n19940 = n19939;
      5'b01000: n19940 = n19939;
      5'b00100: n19940 = n19939;
      5'b00010: n19940 = n19918;
      5'b00001: n19940 = n19939;
      default: n19940 = n19939;
    endcase
  // upstream/rtl/vdp_background:43
  assign n19941 = tile_y[2]; // extract
  // upstream/rtl/vdp_background:288
  always @*
    case (n19932)
      5'b10000: n19942 = n19941;
      5'b01000: n19942 = n19941;
      5'b00100: n19942 = n19941;
      5'b00010: n19942 = n19921;
      5'b00001: n19942 = n19941;
      default: n19942 = n19941;
    endcase
  // upstream/rtl/vdp_background:288
  always @*
    case (n19932)
      5'b10000: n19943 = palette;
      5'b01000: n19943 = palette;
      5'b00100: n19943 = palette;
      5'b00010: n19943 = n19922;
      5'b00001: n19943 = palette;
      default: n19943 = palette;
    endcase
  // upstream/rtl/vdp_background:288
  always @*
    case (n19932)
      5'b10000: n19944 = priority_latch;
      5'b01000: n19944 = priority_latch;
      5'b00100: n19944 = priority_latch;
      5'b00010: n19944 = n19923;
      5'b00001: n19944 = priority_latch;
      default: n19944 = priority_latch;
    endcase
  // upstream/rtl/vdp_background:288
  always @*
    case (n19932)
      5'b10000: n19945 = flip_x;
      5'b01000: n19945 = flip_x;
      5'b00100: n19945 = flip_x;
      5'b00010: n19945 = n19912;
      5'b00001: n19945 = flip_x;
      default: n19945 = flip_x;
    endcase
  // upstream/rtl/vdp_background:288
  always @*
    case (n19932)
      5'b10000: n19946 = data0;
      5'b01000: n19946 = data0;
      5'b00100: n19946 = vram_d;
      5'b00010: n19946 = data0;
      5'b00001: n19946 = data0;
      default: n19946 = data0;
    endcase
  // upstream/rtl/vdp_background:288
  always @*
    case (n19932)
      5'b10000: n19947 = data1;
      5'b01000: n19947 = vram_d;
      5'b00100: n19947 = data1;
      5'b00010: n19947 = data1;
      5'b00001: n19947 = data1;
      default: n19947 = data1;
    endcase
  // upstream/rtl/vdp_background:288
  always @*
    case (n19932)
      5'b10000: n19948 = vram_d;
      5'b01000: n19948 = data2;
      5'b00100: n19948 = data2;
      5'b00010: n19948 = data2;
      5'b00001: n19948 = data2;
      default: n19948 = data2;
    endcase
  // upstream/rtl/vdp_background:319
  assign n19949 = x[2:0]; // extract
  // upstream/rtl/vdp_background:320
  assign n19951 = n19949 == 3'b001;
  // upstream/rtl/vdp_background:322
  assign n19953 = n19949 == 3'b011;
  // upstream/rtl/vdp_background:332
  assign n19954 = datac[0]; // extract
  // upstream/rtl/vdp_background:332
  assign n19955 = vram_d[4]; // extract
  // upstream/rtl/vdp_background:332
  assign n19956 = n19954 & n19955;
  // upstream/rtl/vdp_background:332
  assign n19957 = datac[0]; // extract
  // upstream/rtl/vdp_background:332
  assign n19958 = ~n19957;
  // upstream/rtl/vdp_background:332
  assign n19959 = vram_d[0]; // extract
  // upstream/rtl/vdp_background:332
  assign n19960 = n19958 & n19959;
  // upstream/rtl/vdp_background:332
  assign n19961 = n19956 | n19960;
  // upstream/rtl/vdp_background:333
  assign n19962 = datac[0]; // extract
  // upstream/rtl/vdp_background:333
  assign n19963 = vram_d[5]; // extract
  // upstream/rtl/vdp_background:333
  assign n19964 = n19962 & n19963;
  // upstream/rtl/vdp_background:333
  assign n19965 = datac[0]; // extract
  // upstream/rtl/vdp_background:333
  assign n19966 = ~n19965;
  // upstream/rtl/vdp_background:333
  assign n19967 = vram_d[1]; // extract
  // upstream/rtl/vdp_background:333
  assign n19968 = n19966 & n19967;
  // upstream/rtl/vdp_background:333
  assign n19969 = n19964 | n19968;
  // upstream/rtl/vdp_background:334
  assign n19970 = datac[0]; // extract
  // upstream/rtl/vdp_background:334
  assign n19971 = vram_d[6]; // extract
  // upstream/rtl/vdp_background:334
  assign n19972 = n19970 & n19971;
  // upstream/rtl/vdp_background:334
  assign n19973 = datac[0]; // extract
  // upstream/rtl/vdp_background:334
  assign n19974 = ~n19973;
  // upstream/rtl/vdp_background:334
  assign n19975 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:334
  assign n19976 = n19974 & n19975;
  // upstream/rtl/vdp_background:334
  assign n19977 = n19972 | n19976;
  // upstream/rtl/vdp_background:335
  assign n19978 = datac[0]; // extract
  // upstream/rtl/vdp_background:335
  assign n19979 = vram_d[7]; // extract
  // upstream/rtl/vdp_background:335
  assign n19980 = n19978 & n19979;
  // upstream/rtl/vdp_background:335
  assign n19981 = datac[0]; // extract
  // upstream/rtl/vdp_background:335
  assign n19982 = ~n19981;
  // upstream/rtl/vdp_background:335
  assign n19983 = vram_d[3]; // extract
  // upstream/rtl/vdp_background:335
  assign n19984 = n19982 & n19983;
  // upstream/rtl/vdp_background:335
  assign n19985 = n19980 | n19984;
  // upstream/rtl/vdp_background:332
  assign n19986 = datac[1]; // extract
  // upstream/rtl/vdp_background:332
  assign n19987 = vram_d[4]; // extract
  // upstream/rtl/vdp_background:332
  assign n19988 = n19986 & n19987;
  // upstream/rtl/vdp_background:332
  assign n19989 = datac[1]; // extract
  // upstream/rtl/vdp_background:332
  assign n19990 = ~n19989;
  // upstream/rtl/vdp_background:332
  assign n19991 = vram_d[0]; // extract
  // upstream/rtl/vdp_background:332
  assign n19992 = n19990 & n19991;
  // upstream/rtl/vdp_background:332
  assign n19993 = n19988 | n19992;
  // upstream/rtl/vdp_background:333
  assign n19994 = datac[1]; // extract
  // upstream/rtl/vdp_background:333
  assign n19995 = vram_d[5]; // extract
  // upstream/rtl/vdp_background:333
  assign n19996 = n19994 & n19995;
  // upstream/rtl/vdp_background:333
  assign n19997 = datac[1]; // extract
  // upstream/rtl/vdp_background:333
  assign n19998 = ~n19997;
  // upstream/rtl/vdp_background:333
  assign n19999 = vram_d[1]; // extract
  // upstream/rtl/vdp_background:333
  assign n20000 = n19998 & n19999;
  // upstream/rtl/vdp_background:333
  assign n20001 = n19996 | n20000;
  // upstream/rtl/vdp_background:334
  assign n20002 = datac[1]; // extract
  // upstream/rtl/vdp_background:334
  assign n20003 = vram_d[6]; // extract
  // upstream/rtl/vdp_background:334
  assign n20004 = n20002 & n20003;
  // upstream/rtl/vdp_background:334
  assign n20005 = datac[1]; // extract
  // upstream/rtl/vdp_background:334
  assign n20006 = ~n20005;
  // upstream/rtl/vdp_background:334
  assign n20007 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:334
  assign n20008 = n20006 & n20007;
  // upstream/rtl/vdp_background:334
  assign n20009 = n20004 | n20008;
  // upstream/rtl/vdp_background:335
  assign n20010 = datac[1]; // extract
  // upstream/rtl/vdp_background:335
  assign n20011 = vram_d[7]; // extract
  // upstream/rtl/vdp_background:335
  assign n20012 = n20010 & n20011;
  // upstream/rtl/vdp_background:335
  assign n20013 = datac[1]; // extract
  // upstream/rtl/vdp_background:335
  assign n20014 = ~n20013;
  // upstream/rtl/vdp_background:335
  assign n20015 = vram_d[3]; // extract
  // upstream/rtl/vdp_background:335
  assign n20016 = n20014 & n20015;
  // upstream/rtl/vdp_background:335
  assign n20017 = n20012 | n20016;
  // upstream/rtl/vdp_background:332
  assign n20018 = datac[2]; // extract
  // upstream/rtl/vdp_background:332
  assign n20019 = vram_d[4]; // extract
  // upstream/rtl/vdp_background:332
  assign n20020 = n20018 & n20019;
  // upstream/rtl/vdp_background:332
  assign n20021 = datac[2]; // extract
  // upstream/rtl/vdp_background:332
  assign n20022 = ~n20021;
  // upstream/rtl/vdp_background:332
  assign n20023 = vram_d[0]; // extract
  // upstream/rtl/vdp_background:332
  assign n20024 = n20022 & n20023;
  // upstream/rtl/vdp_background:332
  assign n20025 = n20020 | n20024;
  // upstream/rtl/vdp_background:333
  assign n20026 = datac[2]; // extract
  // upstream/rtl/vdp_background:333
  assign n20027 = vram_d[5]; // extract
  // upstream/rtl/vdp_background:333
  assign n20028 = n20026 & n20027;
  // upstream/rtl/vdp_background:333
  assign n20029 = datac[2]; // extract
  // upstream/rtl/vdp_background:333
  assign n20030 = ~n20029;
  // upstream/rtl/vdp_background:333
  assign n20031 = vram_d[1]; // extract
  // upstream/rtl/vdp_background:333
  assign n20032 = n20030 & n20031;
  // upstream/rtl/vdp_background:333
  assign n20033 = n20028 | n20032;
  // upstream/rtl/vdp_background:334
  assign n20034 = datac[2]; // extract
  // upstream/rtl/vdp_background:334
  assign n20035 = vram_d[6]; // extract
  // upstream/rtl/vdp_background:334
  assign n20036 = n20034 & n20035;
  // upstream/rtl/vdp_background:334
  assign n20037 = datac[2]; // extract
  // upstream/rtl/vdp_background:334
  assign n20038 = ~n20037;
  // upstream/rtl/vdp_background:334
  assign n20039 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:334
  assign n20040 = n20038 & n20039;
  // upstream/rtl/vdp_background:334
  assign n20041 = n20036 | n20040;
  // upstream/rtl/vdp_background:335
  assign n20042 = datac[2]; // extract
  // upstream/rtl/vdp_background:335
  assign n20043 = vram_d[7]; // extract
  // upstream/rtl/vdp_background:335
  assign n20044 = n20042 & n20043;
  // upstream/rtl/vdp_background:335
  assign n20045 = datac[2]; // extract
  // upstream/rtl/vdp_background:335
  assign n20046 = ~n20045;
  // upstream/rtl/vdp_background:335
  assign n20047 = vram_d[3]; // extract
  // upstream/rtl/vdp_background:335
  assign n20048 = n20046 & n20047;
  // upstream/rtl/vdp_background:335
  assign n20049 = n20044 | n20048;
  // upstream/rtl/vdp_background:332
  assign n20050 = datac[3]; // extract
  // upstream/rtl/vdp_background:332
  assign n20051 = vram_d[4]; // extract
  // upstream/rtl/vdp_background:332
  assign n20052 = n20050 & n20051;
  // upstream/rtl/vdp_background:332
  assign n20053 = datac[3]; // extract
  // upstream/rtl/vdp_background:332
  assign n20054 = ~n20053;
  // upstream/rtl/vdp_background:332
  assign n20055 = vram_d[0]; // extract
  // upstream/rtl/vdp_background:332
  assign n20056 = n20054 & n20055;
  // upstream/rtl/vdp_background:332
  assign n20057 = n20052 | n20056;
  // upstream/rtl/vdp_background:333
  assign n20058 = datac[3]; // extract
  // upstream/rtl/vdp_background:333
  assign n20059 = vram_d[5]; // extract
  // upstream/rtl/vdp_background:333
  assign n20060 = n20058 & n20059;
  // upstream/rtl/vdp_background:333
  assign n20061 = datac[3]; // extract
  // upstream/rtl/vdp_background:333
  assign n20062 = ~n20061;
  // upstream/rtl/vdp_background:333
  assign n20063 = vram_d[1]; // extract
  // upstream/rtl/vdp_background:333
  assign n20064 = n20062 & n20063;
  // upstream/rtl/vdp_background:333
  assign n20065 = n20060 | n20064;
  // upstream/rtl/vdp_background:334
  assign n20066 = datac[3]; // extract
  // upstream/rtl/vdp_background:334
  assign n20067 = vram_d[6]; // extract
  // upstream/rtl/vdp_background:334
  assign n20068 = n20066 & n20067;
  // upstream/rtl/vdp_background:334
  assign n20069 = datac[3]; // extract
  // upstream/rtl/vdp_background:334
  assign n20070 = ~n20069;
  // upstream/rtl/vdp_background:334
  assign n20071 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:334
  assign n20072 = n20070 & n20071;
  // upstream/rtl/vdp_background:334
  assign n20073 = n20068 | n20072;
  // upstream/rtl/vdp_background:335
  assign n20074 = datac[3]; // extract
  // upstream/rtl/vdp_background:335
  assign n20075 = vram_d[7]; // extract
  // upstream/rtl/vdp_background:335
  assign n20076 = n20074 & n20075;
  // upstream/rtl/vdp_background:335
  assign n20077 = datac[3]; // extract
  // upstream/rtl/vdp_background:335
  assign n20078 = ~n20077;
  // upstream/rtl/vdp_background:335
  assign n20079 = vram_d[3]; // extract
  // upstream/rtl/vdp_background:335
  assign n20080 = n20078 & n20079;
  // upstream/rtl/vdp_background:335
  assign n20081 = n20076 | n20080;
  // upstream/rtl/vdp_background:332
  assign n20082 = datac[4]; // extract
  // upstream/rtl/vdp_background:332
  assign n20083 = vram_d[4]; // extract
  // upstream/rtl/vdp_background:332
  assign n20084 = n20082 & n20083;
  // upstream/rtl/vdp_background:332
  assign n20085 = datac[4]; // extract
  // upstream/rtl/vdp_background:332
  assign n20086 = ~n20085;
  // upstream/rtl/vdp_background:332
  assign n20087 = vram_d[0]; // extract
  // upstream/rtl/vdp_background:332
  assign n20088 = n20086 & n20087;
  // upstream/rtl/vdp_background:332
  assign n20089 = n20084 | n20088;
  // upstream/rtl/vdp_background:333
  assign n20090 = datac[4]; // extract
  // upstream/rtl/vdp_background:333
  assign n20091 = vram_d[5]; // extract
  // upstream/rtl/vdp_background:333
  assign n20092 = n20090 & n20091;
  // upstream/rtl/vdp_background:333
  assign n20093 = datac[4]; // extract
  // upstream/rtl/vdp_background:333
  assign n20094 = ~n20093;
  // upstream/rtl/vdp_background:333
  assign n20095 = vram_d[1]; // extract
  // upstream/rtl/vdp_background:333
  assign n20096 = n20094 & n20095;
  // upstream/rtl/vdp_background:333
  assign n20097 = n20092 | n20096;
  // upstream/rtl/vdp_background:334
  assign n20098 = datac[4]; // extract
  // upstream/rtl/vdp_background:334
  assign n20099 = vram_d[6]; // extract
  // upstream/rtl/vdp_background:334
  assign n20100 = n20098 & n20099;
  // upstream/rtl/vdp_background:334
  assign n20101 = datac[4]; // extract
  // upstream/rtl/vdp_background:334
  assign n20102 = ~n20101;
  // upstream/rtl/vdp_background:334
  assign n20103 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:334
  assign n20104 = n20102 & n20103;
  // upstream/rtl/vdp_background:334
  assign n20105 = n20100 | n20104;
  // upstream/rtl/vdp_background:335
  assign n20106 = datac[4]; // extract
  // upstream/rtl/vdp_background:335
  assign n20107 = vram_d[7]; // extract
  // upstream/rtl/vdp_background:335
  assign n20108 = n20106 & n20107;
  // upstream/rtl/vdp_background:335
  assign n20109 = datac[4]; // extract
  // upstream/rtl/vdp_background:335
  assign n20110 = ~n20109;
  // upstream/rtl/vdp_background:335
  assign n20111 = vram_d[3]; // extract
  // upstream/rtl/vdp_background:335
  assign n20112 = n20110 & n20111;
  // upstream/rtl/vdp_background:335
  assign n20113 = n20108 | n20112;
  // upstream/rtl/vdp_background:332
  assign n20114 = datac[5]; // extract
  // upstream/rtl/vdp_background:332
  assign n20115 = vram_d[4]; // extract
  // upstream/rtl/vdp_background:332
  assign n20116 = n20114 & n20115;
  // upstream/rtl/vdp_background:332
  assign n20117 = datac[5]; // extract
  // upstream/rtl/vdp_background:332
  assign n20118 = ~n20117;
  // upstream/rtl/vdp_background:332
  assign n20119 = vram_d[0]; // extract
  // upstream/rtl/vdp_background:332
  assign n20120 = n20118 & n20119;
  // upstream/rtl/vdp_background:332
  assign n20121 = n20116 | n20120;
  // upstream/rtl/vdp_background:333
  assign n20122 = datac[5]; // extract
  // upstream/rtl/vdp_background:333
  assign n20123 = vram_d[5]; // extract
  // upstream/rtl/vdp_background:333
  assign n20124 = n20122 & n20123;
  // upstream/rtl/vdp_background:333
  assign n20125 = datac[5]; // extract
  // upstream/rtl/vdp_background:333
  assign n20126 = ~n20125;
  // upstream/rtl/vdp_background:333
  assign n20127 = vram_d[1]; // extract
  // upstream/rtl/vdp_background:333
  assign n20128 = n20126 & n20127;
  // upstream/rtl/vdp_background:333
  assign n20129 = n20124 | n20128;
  // upstream/rtl/vdp_background:334
  assign n20130 = datac[5]; // extract
  // upstream/rtl/vdp_background:334
  assign n20131 = vram_d[6]; // extract
  // upstream/rtl/vdp_background:334
  assign n20132 = n20130 & n20131;
  // upstream/rtl/vdp_background:334
  assign n20133 = datac[5]; // extract
  // upstream/rtl/vdp_background:334
  assign n20134 = ~n20133;
  // upstream/rtl/vdp_background:334
  assign n20135 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:334
  assign n20136 = n20134 & n20135;
  // upstream/rtl/vdp_background:334
  assign n20137 = n20132 | n20136;
  // upstream/rtl/vdp_background:335
  assign n20138 = datac[5]; // extract
  // upstream/rtl/vdp_background:335
  assign n20139 = vram_d[7]; // extract
  // upstream/rtl/vdp_background:335
  assign n20140 = n20138 & n20139;
  // upstream/rtl/vdp_background:335
  assign n20141 = datac[5]; // extract
  // upstream/rtl/vdp_background:335
  assign n20142 = ~n20141;
  // upstream/rtl/vdp_background:335
  assign n20143 = vram_d[3]; // extract
  // upstream/rtl/vdp_background:335
  assign n20144 = n20142 & n20143;
  // upstream/rtl/vdp_background:335
  assign n20145 = n20140 | n20144;
  // upstream/rtl/vdp_background:332
  assign n20146 = datac[6]; // extract
  // upstream/rtl/vdp_background:332
  assign n20147 = vram_d[4]; // extract
  // upstream/rtl/vdp_background:332
  assign n20148 = n20146 & n20147;
  // upstream/rtl/vdp_background:332
  assign n20149 = datac[6]; // extract
  // upstream/rtl/vdp_background:332
  assign n20150 = ~n20149;
  // upstream/rtl/vdp_background:332
  assign n20151 = vram_d[0]; // extract
  // upstream/rtl/vdp_background:332
  assign n20152 = n20150 & n20151;
  // upstream/rtl/vdp_background:332
  assign n20153 = n20148 | n20152;
  // upstream/rtl/vdp_background:333
  assign n20154 = datac[6]; // extract
  // upstream/rtl/vdp_background:333
  assign n20155 = vram_d[5]; // extract
  // upstream/rtl/vdp_background:333
  assign n20156 = n20154 & n20155;
  // upstream/rtl/vdp_background:333
  assign n20157 = datac[6]; // extract
  // upstream/rtl/vdp_background:333
  assign n20158 = ~n20157;
  // upstream/rtl/vdp_background:333
  assign n20159 = vram_d[1]; // extract
  // upstream/rtl/vdp_background:333
  assign n20160 = n20158 & n20159;
  // upstream/rtl/vdp_background:333
  assign n20161 = n20156 | n20160;
  // upstream/rtl/vdp_background:334
  assign n20162 = datac[6]; // extract
  // upstream/rtl/vdp_background:334
  assign n20163 = vram_d[6]; // extract
  // upstream/rtl/vdp_background:334
  assign n20164 = n20162 & n20163;
  // upstream/rtl/vdp_background:334
  assign n20165 = datac[6]; // extract
  // upstream/rtl/vdp_background:334
  assign n20166 = ~n20165;
  // upstream/rtl/vdp_background:334
  assign n20167 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:334
  assign n20168 = n20166 & n20167;
  // upstream/rtl/vdp_background:334
  assign n20169 = n20164 | n20168;
  // upstream/rtl/vdp_background:335
  assign n20170 = datac[6]; // extract
  // upstream/rtl/vdp_background:335
  assign n20171 = vram_d[7]; // extract
  // upstream/rtl/vdp_background:335
  assign n20172 = n20170 & n20171;
  // upstream/rtl/vdp_background:335
  assign n20173 = datac[6]; // extract
  // upstream/rtl/vdp_background:335
  assign n20174 = ~n20173;
  // upstream/rtl/vdp_background:335
  assign n20175 = vram_d[3]; // extract
  // upstream/rtl/vdp_background:335
  assign n20176 = n20174 & n20175;
  // upstream/rtl/vdp_background:335
  assign n20177 = n20172 | n20176;
  // upstream/rtl/vdp_background:332
  assign n20178 = datac[7]; // extract
  // upstream/rtl/vdp_background:332
  assign n20179 = vram_d[4]; // extract
  // upstream/rtl/vdp_background:332
  assign n20180 = n20178 & n20179;
  // upstream/rtl/vdp_background:332
  assign n20181 = datac[7]; // extract
  // upstream/rtl/vdp_background:332
  assign n20182 = ~n20181;
  // upstream/rtl/vdp_background:332
  assign n20183 = vram_d[0]; // extract
  // upstream/rtl/vdp_background:332
  assign n20184 = n20182 & n20183;
  // upstream/rtl/vdp_background:332
  assign n20185 = n20180 | n20184;
  // upstream/rtl/vdp_background:333
  assign n20186 = datac[7]; // extract
  // upstream/rtl/vdp_background:333
  assign n20187 = vram_d[5]; // extract
  // upstream/rtl/vdp_background:333
  assign n20188 = n20186 & n20187;
  // upstream/rtl/vdp_background:333
  assign n20189 = datac[7]; // extract
  // upstream/rtl/vdp_background:333
  assign n20190 = ~n20189;
  // upstream/rtl/vdp_background:333
  assign n20191 = vram_d[1]; // extract
  // upstream/rtl/vdp_background:333
  assign n20192 = n20190 & n20191;
  // upstream/rtl/vdp_background:333
  assign n20193 = n20188 | n20192;
  // upstream/rtl/vdp_background:334
  assign n20194 = datac[7]; // extract
  // upstream/rtl/vdp_background:334
  assign n20195 = vram_d[6]; // extract
  // upstream/rtl/vdp_background:334
  assign n20196 = n20194 & n20195;
  // upstream/rtl/vdp_background:334
  assign n20197 = datac[7]; // extract
  // upstream/rtl/vdp_background:334
  assign n20198 = ~n20197;
  // upstream/rtl/vdp_background:334
  assign n20199 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:334
  assign n20200 = n20198 & n20199;
  // upstream/rtl/vdp_background:334
  assign n20201 = n20196 | n20200;
  // upstream/rtl/vdp_background:335
  assign n20202 = datac[7]; // extract
  // upstream/rtl/vdp_background:335
  assign n20203 = vram_d[7]; // extract
  // upstream/rtl/vdp_background:335
  assign n20204 = n20202 & n20203;
  // upstream/rtl/vdp_background:335
  assign n20205 = datac[7]; // extract
  // upstream/rtl/vdp_background:335
  assign n20206 = ~n20205;
  // upstream/rtl/vdp_background:335
  assign n20207 = vram_d[3]; // extract
  // upstream/rtl/vdp_background:335
  assign n20208 = n20206 & n20207;
  // upstream/rtl/vdp_background:335
  assign n20209 = n20204 | n20208;
  // upstream/rtl/vdp_background:325
  assign n20211 = n19949 == 3'b100;
  // upstream/rtl/vdp_background:319
  assign n20212 = {n20211, n19953, n19951};
  // upstream/rtl/vdp_background:41
  assign n20213 = tile_index[7:0]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20214 = n20213;
      3'b010: n20214 = n20213;
      3'b001: n20214 = vram_d;
      default: n20214 = n20213;
    endcase
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20216 = 1'b0;
      3'b010: n20216 = palette;
      3'b001: n20216 = palette;
      default: n20216 = palette;
    endcase
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20218 = 1'b0;
      3'b010: n20218 = priority_latch;
      3'b001: n20218 = priority_latch;
      default: n20218 = priority_latch;
    endcase
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20220 = 1'b0;
      3'b010: n20220 = flip_x;
      3'b001: n20220 = flip_x;
      default: n20220 = flip_x;
    endcase
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20221 = datac;
      3'b010: n20221 = vram_d;
      3'b001: n20221 = datac;
      default: n20221 = datac;
    endcase
  // upstream/rtl/vdp_background:55
  assign n20222 = data0[0]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20223 = n19961;
      3'b010: n20223 = n20222;
      3'b001: n20223 = n20222;
      default: n20223 = n20222;
    endcase
  // upstream/rtl/vdp_background:55
  assign n20224 = data0[1]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20225 = n19993;
      3'b010: n20225 = n20224;
      3'b001: n20225 = n20224;
      default: n20225 = n20224;
    endcase
  // upstream/rtl/vdp_background:55
  assign n20226 = data0[2]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20227 = n20025;
      3'b010: n20227 = n20226;
      3'b001: n20227 = n20226;
      default: n20227 = n20226;
    endcase
  // upstream/rtl/vdp_background:55
  assign n20228 = data0[3]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20229 = n20057;
      3'b010: n20229 = n20228;
      3'b001: n20229 = n20228;
      default: n20229 = n20228;
    endcase
  // upstream/rtl/vdp_background:55
  assign n20230 = data0[4]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20231 = n20089;
      3'b010: n20231 = n20230;
      3'b001: n20231 = n20230;
      default: n20231 = n20230;
    endcase
  // upstream/rtl/vdp_background:55
  assign n20232 = data0[5]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20233 = n20121;
      3'b010: n20233 = n20232;
      3'b001: n20233 = n20232;
      default: n20233 = n20232;
    endcase
  // upstream/rtl/vdp_background:55
  assign n20234 = data0[6]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20235 = n20153;
      3'b010: n20235 = n20234;
      3'b001: n20235 = n20234;
      default: n20235 = n20234;
    endcase
  // upstream/rtl/vdp_background:55
  assign n20236 = data0[7]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20237 = n20185;
      3'b010: n20237 = n20236;
      3'b001: n20237 = n20236;
      default: n20237 = n20236;
    endcase
  // upstream/rtl/vdp_background:56
  assign n20238 = data1[0]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20239 = n19969;
      3'b010: n20239 = n20238;
      3'b001: n20239 = n20238;
      default: n20239 = n20238;
    endcase
  // upstream/rtl/vdp_background:56
  assign n20240 = data1[1]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20241 = n20001;
      3'b010: n20241 = n20240;
      3'b001: n20241 = n20240;
      default: n20241 = n20240;
    endcase
  // upstream/rtl/vdp_background:56
  assign n20242 = data1[2]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20243 = n20033;
      3'b010: n20243 = n20242;
      3'b001: n20243 = n20242;
      default: n20243 = n20242;
    endcase
  // upstream/rtl/vdp_background:56
  assign n20244 = data1[3]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20245 = n20065;
      3'b010: n20245 = n20244;
      3'b001: n20245 = n20244;
      default: n20245 = n20244;
    endcase
  // upstream/rtl/vdp_background:56
  assign n20246 = data1[4]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20247 = n20097;
      3'b010: n20247 = n20246;
      3'b001: n20247 = n20246;
      default: n20247 = n20246;
    endcase
  // upstream/rtl/vdp_background:56
  assign n20248 = data1[5]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20249 = n20129;
      3'b010: n20249 = n20248;
      3'b001: n20249 = n20248;
      default: n20249 = n20248;
    endcase
  // upstream/rtl/vdp_background:56
  assign n20250 = data1[6]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20251 = n20161;
      3'b010: n20251 = n20250;
      3'b001: n20251 = n20250;
      default: n20251 = n20250;
    endcase
  // upstream/rtl/vdp_background:56
  assign n20252 = data1[7]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20253 = n20193;
      3'b010: n20253 = n20252;
      3'b001: n20253 = n20252;
      default: n20253 = n20252;
    endcase
  // upstream/rtl/vdp_background:57
  assign n20254 = data2[0]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20255 = n19977;
      3'b010: n20255 = n20254;
      3'b001: n20255 = n20254;
      default: n20255 = n20254;
    endcase
  // upstream/rtl/vdp_background:57
  assign n20256 = data2[1]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20257 = n20009;
      3'b010: n20257 = n20256;
      3'b001: n20257 = n20256;
      default: n20257 = n20256;
    endcase
  // upstream/rtl/vdp_background:57
  assign n20258 = data2[2]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20259 = n20041;
      3'b010: n20259 = n20258;
      3'b001: n20259 = n20258;
      default: n20259 = n20258;
    endcase
  // upstream/rtl/vdp_background:57
  assign n20260 = data2[3]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20261 = n20073;
      3'b010: n20261 = n20260;
      3'b001: n20261 = n20260;
      default: n20261 = n20260;
    endcase
  // upstream/rtl/vdp_background:57
  assign n20262 = data2[4]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20263 = n20105;
      3'b010: n20263 = n20262;
      3'b001: n20263 = n20262;
      default: n20263 = n20262;
    endcase
  // upstream/rtl/vdp_background:57
  assign n20264 = data2[5]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20265 = n20137;
      3'b010: n20265 = n20264;
      3'b001: n20265 = n20264;
      default: n20265 = n20264;
    endcase
  // upstream/rtl/vdp_background:57
  assign n20266 = data2[6]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20267 = n20169;
      3'b010: n20267 = n20266;
      3'b001: n20267 = n20266;
      default: n20267 = n20266;
    endcase
  // upstream/rtl/vdp_background:57
  assign n20268 = data2[7]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20269 = n20201;
      3'b010: n20269 = n20268;
      3'b001: n20269 = n20268;
      default: n20269 = n20268;
    endcase
  // upstream/rtl/vdp_background:58
  assign n20270 = data3[0]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20271 = n19985;
      3'b010: n20271 = n20270;
      3'b001: n20271 = n20270;
      default: n20271 = n20270;
    endcase
  // upstream/rtl/vdp_background:58
  assign n20272 = data3[1]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20273 = n20017;
      3'b010: n20273 = n20272;
      3'b001: n20273 = n20272;
      default: n20273 = n20272;
    endcase
  // upstream/rtl/vdp_background:58
  assign n20274 = data3[2]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20275 = n20049;
      3'b010: n20275 = n20274;
      3'b001: n20275 = n20274;
      default: n20275 = n20274;
    endcase
  // upstream/rtl/vdp_background:58
  assign n20276 = data3[3]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20277 = n20081;
      3'b010: n20277 = n20276;
      3'b001: n20277 = n20276;
      default: n20277 = n20276;
    endcase
  // upstream/rtl/vdp_background:58
  assign n20278 = data3[4]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20279 = n20113;
      3'b010: n20279 = n20278;
      3'b001: n20279 = n20278;
      default: n20279 = n20278;
    endcase
  // upstream/rtl/vdp_background:58
  assign n20280 = data3[5]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20281 = n20145;
      3'b010: n20281 = n20280;
      3'b001: n20281 = n20280;
      default: n20281 = n20280;
    endcase
  // upstream/rtl/vdp_background:58
  assign n20282 = data3[6]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20283 = n20177;
      3'b010: n20283 = n20282;
      3'b001: n20283 = n20282;
      default: n20283 = n20282;
    endcase
  // upstream/rtl/vdp_background:58
  assign n20284 = data3[7]; // extract
  // upstream/rtl/vdp_background:319
  always @*
    case (n20212)
      3'b100: n20285 = n20209;
      3'b010: n20285 = n20284;
      3'b001: n20285 = n20284;
      default: n20285 = n20284;
    endcase
  // upstream/rtl/vdp_background:287
  assign n20286 = {n19936, n19934};
  // upstream/rtl/vdp_background:287
  assign n20287 = n20286[7:0]; // extract
  // upstream/rtl/vdp_background:287
  assign n20288 = smode_m4 ? n20287 : n20214;
  // upstream/rtl/vdp_background:287
  assign n20289 = n20286[8]; // extract
  // upstream/rtl/vdp_background:41
  assign n20290 = tile_index[8]; // extract
  // upstream/rtl/vdp_background:287
  assign n20291 = smode_m4 ? n20289 : n20290;
  // upstream/rtl/vdp_background:287
  assign n20292 = {n19942, n19940, n19938};
  // upstream/rtl/vdp_background:287
  assign n20293 = smode_m4 ? n20292 : tile_y;
  // upstream/rtl/vdp_background:287
  assign n20294 = smode_m4 ? n19943 : n20216;
  // upstream/rtl/vdp_background:287
  assign n20295 = smode_m4 ? n19944 : n20218;
  // upstream/rtl/vdp_background:287
  assign n20296 = smode_m4 ? n19945 : n20220;
  // upstream/rtl/vdp_background:287
  assign n20297 = smode_m4 ? datac : n20221;
  // upstream/rtl/vdp_background:287
  assign n20298 = {n20237, n20235, n20233, n20231, n20229, n20227, n20225, n20223};
  // upstream/rtl/vdp_background:287
  assign n20299 = smode_m4 ? n19946 : n20298;
  // upstream/rtl/vdp_background:287
  assign n20300 = {n20253, n20251, n20249, n20247, n20245, n20243, n20241, n20239};
  // upstream/rtl/vdp_background:287
  assign n20301 = smode_m4 ? n19947 : n20300;
  // upstream/rtl/vdp_background:287
  assign n20302 = {n20269, n20267, n20265, n20263, n20261, n20259, n20257, n20255};
  // upstream/rtl/vdp_background:287
  assign n20303 = smode_m4 ? n19948 : n20302;
  // upstream/rtl/vdp_background:287
  assign n20304 = {n20285, n20283, n20281, n20279, n20277, n20275, n20273, n20271};
  // upstream/rtl/vdp_background:287
  assign n20305 = smode_m4 ? data3 : n20304;
  // upstream/rtl/vdp_background:267
  assign n20306 = {n20291, n20288};
  // upstream/rtl/vdp_background:267
  assign n20307 = text_mode ? tile_index : n20306;
  // upstream/rtl/vdp_background:267
  assign n20308 = text_mode ? tile_y : n20293;
  // upstream/rtl/vdp_background:267
  assign n20309 = text_mode ? palette : n20294;
  // upstream/rtl/vdp_background:267
  assign n20310 = text_mode ? priority_latch : n20295;
  // upstream/rtl/vdp_background:267
  assign n20311 = text_mode ? flip_x : n20296;
  // upstream/rtl/vdp_background:267
  assign n20312 = text_mode ? datac : n20297;
  // upstream/rtl/vdp_background:267
  assign n20313 = text_mode ? data0 : n20299;
  // upstream/rtl/vdp_background:267
  assign n20314 = text_mode ? data1 : n20301;
  // upstream/rtl/vdp_background:267
  assign n20315 = text_mode ? data2 : n20303;
  // upstream/rtl/vdp_background:267
  assign n20316 = text_mode ? data3 : n20305;
  // upstream/rtl/vdp_background:266
  assign n20317 = n20329 ? n19906 : text_tile_index;
  // upstream/rtl/vdp_background:266
  assign n20318 = n20330 ? n19907 : text_pattern;
  // upstream/rtl/vdp_background:266
  assign n20319 = ce_pix ? n20307 : tile_index;
  // upstream/rtl/vdp_background:266
  assign n20320 = ce_pix ? n20308 : tile_y;
  // upstream/rtl/vdp_background:266
  assign n20321 = ce_pix ? n20309 : palette;
  // upstream/rtl/vdp_background:266
  assign n20322 = ce_pix ? n20310 : priority_latch;
  // upstream/rtl/vdp_background:266
  assign n20323 = ce_pix ? n20311 : flip_x;
  // upstream/rtl/vdp_background:266
  assign n20324 = ce_pix ? n20312 : datac;
  // upstream/rtl/vdp_background:266
  assign n20325 = ce_pix ? n20313 : data0;
  // upstream/rtl/vdp_background:266
  assign n20326 = ce_pix ? n20314 : data1;
  // upstream/rtl/vdp_background:266
  assign n20327 = ce_pix ? n20315 : data2;
  // upstream/rtl/vdp_background:266
  assign n20328 = ce_pix ? n20316 : data3;
  // upstream/rtl/vdp_background:266
  assign n20329 = text_mode & ce_pix;
  // upstream/rtl/vdp_background:266
  assign n20330 = text_mode & ce_pix;
  // upstream/rtl/vdp_background:253
  assign n20332 = ss_restore ? 9'b000000000 : n20319;
  // upstream/rtl/vdp_background:253
  assign n20334 = ss_restore ? 3'b000 : n20320;
  // upstream/rtl/vdp_background:253
  assign n20336 = ss_restore ? 1'b0 : n20321;
  // upstream/rtl/vdp_background:253
  assign n20338 = ss_restore ? 1'b0 : n20322;
  // upstream/rtl/vdp_background:253
  assign n20340 = ss_restore ? 1'b0 : n20323;
  // upstream/rtl/vdp_background:253
  assign n20342 = ss_restore ? 8'b00000000 : n20324;
  // upstream/rtl/vdp_background:253
  assign n20344 = ss_restore ? 8'b00000000 : n20325;
  // upstream/rtl/vdp_background:253
  assign n20346 = ss_restore ? 8'b00000000 : n20326;
  // upstream/rtl/vdp_background:253
  assign n20348 = ss_restore ? 8'b00000000 : n20327;
  // upstream/rtl/vdp_background:253
  assign n20350 = ss_restore ? 8'b00000000 : n20328;
  // upstream/rtl/vdp_background:253
  assign n20352 = ss_restore ? 8'b00000000 : n20317;
  // upstream/rtl/vdp_background:253
  assign n20354 = ss_restore ? 8'b00000000 : n20318;
  // upstream/rtl/vdp_background:359
  assign n20371 = {23'b0, screen_x};  // uext
  // upstream/rtl/vdp_background:359
  assign n20373 = n20371 == 32'b00000000000000000000000000000111;
  // upstream/rtl/vdp_background:360
  assign n20374 = text_pattern[7:2]; // extract
  // upstream/rtl/vdp_background:362
  assign n20375 = {23'b0, screen_x};  // uext
  // upstream/rtl/vdp_background:362
  assign n20377 = $signed(n20375) >= $signed(32'b00000000000000000000000000001000);
  // upstream/rtl/vdp_background:362
  assign n20378 = {23'b0, screen_x};  // uext
  // upstream/rtl/vdp_background:362
  assign n20380 = $signed(n20378) < $signed(32'b00000000000000000000000011111000);
  // upstream/rtl/vdp_background:362
  assign n20381 = n20380 & n20377;
  // upstream/rtl/vdp_background:363
  assign n20383 = text_phase == 3'b101;
  // upstream/rtl/vdp_background:364
  assign n20384 = text_pattern[7:2]; // extract
  // upstream/rtl/vdp_background:367
  assign n20385 = text_shift[4:0]; // extract
  // upstream/rtl/vdp_background:363
  assign n20388 = n20383 ? 1'b0 : n20566;
  // upstream/rtl/vdp_background:363
  assign n20389 = {n20385, 1'b0};
  // upstream/rtl/vdp_background:363
  assign n20390 = n20383 ? n20384 : n20389;
  // upstream/rtl/vdp_background:362
  assign n20392 = n20381 ? n20388 : 1'b0;
  // upstream/rtl/vdp_background:362
  assign n20394 = n20381 ? n20390 : 6'b000000;
  // upstream/rtl/vdp_background:359
  assign n20396 = n20373 ? 1'b0 : n20392;
  // upstream/rtl/vdp_background:359
  assign n20397 = n20373 ? n20374 : n20394;
  // upstream/rtl/vdp_background:375
  assign n20398 = x[2:0]; // extract
  // upstream/rtl/vdp_background:377
  assign n20399 = ~flip_x;
  // upstream/rtl/vdp_background:381
  assign n20400 = smode_m4 ? vram_d : data3;
  // upstream/rtl/vdp_background:387
  assign n20401 = data0[0]; // extract
  // upstream/rtl/vdp_background:387
  assign n20402 = data0[1]; // extract
  // upstream/rtl/vdp_background:387
  assign n20403 = {n20401, n20402};
  // upstream/rtl/vdp_background:387
  assign n20404 = data0[2]; // extract
  // upstream/rtl/vdp_background:387
  assign n20405 = {n20403, n20404};
  // upstream/rtl/vdp_background:387
  assign n20406 = data0[3]; // extract
  // upstream/rtl/vdp_background:387
  assign n20407 = {n20405, n20406};
  // upstream/rtl/vdp_background:387
  assign n20408 = data0[4]; // extract
  // upstream/rtl/vdp_background:387
  assign n20409 = {n20407, n20408};
  // upstream/rtl/vdp_background:387
  assign n20410 = data0[5]; // extract
  // upstream/rtl/vdp_background:387
  assign n20411 = {n20409, n20410};
  // upstream/rtl/vdp_background:387
  assign n20412 = data0[6]; // extract
  // upstream/rtl/vdp_background:387
  assign n20413 = {n20411, n20412};
  // upstream/rtl/vdp_background:387
  assign n20414 = data0[7]; // extract
  // upstream/rtl/vdp_background:387
  assign n20415 = {n20413, n20414};
  // upstream/rtl/vdp_background:388
  assign n20416 = data1[0]; // extract
  // upstream/rtl/vdp_background:388
  assign n20417 = data1[1]; // extract
  // upstream/rtl/vdp_background:388
  assign n20418 = {n20416, n20417};
  // upstream/rtl/vdp_background:388
  assign n20419 = data1[2]; // extract
  // upstream/rtl/vdp_background:388
  assign n20420 = {n20418, n20419};
  // upstream/rtl/vdp_background:388
  assign n20421 = data1[3]; // extract
  // upstream/rtl/vdp_background:388
  assign n20422 = {n20420, n20421};
  // upstream/rtl/vdp_background:388
  assign n20423 = data1[4]; // extract
  // upstream/rtl/vdp_background:388
  assign n20424 = {n20422, n20423};
  // upstream/rtl/vdp_background:388
  assign n20425 = data1[5]; // extract
  // upstream/rtl/vdp_background:388
  assign n20426 = {n20424, n20425};
  // upstream/rtl/vdp_background:388
  assign n20427 = data1[6]; // extract
  // upstream/rtl/vdp_background:388
  assign n20428 = {n20426, n20427};
  // upstream/rtl/vdp_background:388
  assign n20429 = data1[7]; // extract
  // upstream/rtl/vdp_background:388
  assign n20430 = {n20428, n20429};
  // upstream/rtl/vdp_background:389
  assign n20431 = data2[0]; // extract
  // upstream/rtl/vdp_background:389
  assign n20432 = data2[1]; // extract
  // upstream/rtl/vdp_background:389
  assign n20433 = {n20431, n20432};
  // upstream/rtl/vdp_background:389
  assign n20434 = data2[2]; // extract
  // upstream/rtl/vdp_background:389
  assign n20435 = {n20433, n20434};
  // upstream/rtl/vdp_background:389
  assign n20436 = data2[3]; // extract
  // upstream/rtl/vdp_background:389
  assign n20437 = {n20435, n20436};
  // upstream/rtl/vdp_background:389
  assign n20438 = data2[4]; // extract
  // upstream/rtl/vdp_background:389
  assign n20439 = {n20437, n20438};
  // upstream/rtl/vdp_background:389
  assign n20440 = data2[5]; // extract
  // upstream/rtl/vdp_background:389
  assign n20441 = {n20439, n20440};
  // upstream/rtl/vdp_background:389
  assign n20442 = data2[6]; // extract
  // upstream/rtl/vdp_background:389
  assign n20443 = {n20441, n20442};
  // upstream/rtl/vdp_background:389
  assign n20444 = data2[7]; // extract
  // upstream/rtl/vdp_background:389
  assign n20445 = {n20443, n20444};
  // upstream/rtl/vdp_background:390
  assign n20446 = vram_d[0]; // extract
  // upstream/rtl/vdp_background:390
  assign n20447 = vram_d[1]; // extract
  // upstream/rtl/vdp_background:390
  assign n20448 = {n20446, n20447};
  // upstream/rtl/vdp_background:390
  assign n20449 = vram_d[2]; // extract
  // upstream/rtl/vdp_background:390
  assign n20450 = {n20448, n20449};
  // upstream/rtl/vdp_background:390
  assign n20451 = vram_d[3]; // extract
  // upstream/rtl/vdp_background:390
  assign n20452 = {n20450, n20451};
  // upstream/rtl/vdp_background:390
  assign n20453 = vram_d[4]; // extract
  // upstream/rtl/vdp_background:390
  assign n20454 = {n20452, n20453};
  // upstream/rtl/vdp_background:390
  assign n20455 = vram_d[5]; // extract
  // upstream/rtl/vdp_background:390
  assign n20456 = {n20454, n20455};
  // upstream/rtl/vdp_background:390
  assign n20457 = vram_d[6]; // extract
  // upstream/rtl/vdp_background:390
  assign n20458 = {n20456, n20457};
  // upstream/rtl/vdp_background:390
  assign n20459 = vram_d[7]; // extract
  // upstream/rtl/vdp_background:390
  assign n20460 = {n20458, n20459};
  // upstream/rtl/vdp_background:377
  assign n20461 = n20399 ? data0 : n20415;
  // upstream/rtl/vdp_background:377
  assign n20462 = n20399 ? data1 : n20430;
  // upstream/rtl/vdp_background:377
  assign n20463 = n20399 ? data2 : n20445;
  // upstream/rtl/vdp_background:377
  assign n20464 = n20399 ? n20400 : n20460;
  // upstream/rtl/vdp_background:376
  assign n20466 = n20398 == 3'b111;
  // upstream/rtl/vdp_background:395
  assign n20467 = shift0[6:0]; // extract
  // upstream/rtl/vdp_background:396
  assign n20468 = shift1[6:0]; // extract
  // upstream/rtl/vdp_background:397
  assign n20469 = shift2[6:0]; // extract
  // upstream/rtl/vdp_background:398
  assign n20470 = shift3[6:0]; // extract
  // upstream/rtl/vdp_background:375
  always @*
    case (n20466)
      1'b1: n20471 = priority_latch;
      default: n20471 = n20566;
    endcase
  // upstream/rtl/vdp_background:375
  always @*
    case (n20466)
      1'b1: n20472 = palette;
      default: n20472 = palette_shift;
    endcase
  // upstream/rtl/vdp_background:377
  assign n20473 = n20461[0]; // extract
  // upstream/rtl/vdp_background:60
  assign n20474 = shift0[0]; // extract
  // upstream/rtl/vdp_background:375
  always @*
    case (n20466)
      1'b1: n20475 = n20473;
      default: n20475 = n20474;
    endcase
  // upstream/rtl/vdp_background:377
  assign n20476 = n20461[7:1]; // extract
  // upstream/rtl/vdp_background:375
  always @*
    case (n20466)
      1'b1: n20477 = n20476;
      default: n20477 = n20467;
    endcase
  // upstream/rtl/vdp_background:377
  assign n20478 = n20462[0]; // extract
  // upstream/rtl/vdp_background:61
  assign n20479 = shift1[0]; // extract
  // upstream/rtl/vdp_background:375
  always @*
    case (n20466)
      1'b1: n20480 = n20478;
      default: n20480 = n20479;
    endcase
  // upstream/rtl/vdp_background:377
  assign n20481 = n20462[7:1]; // extract
  // upstream/rtl/vdp_background:375
  always @*
    case (n20466)
      1'b1: n20482 = n20481;
      default: n20482 = n20468;
    endcase
  // upstream/rtl/vdp_background:377
  assign n20483 = n20463[0]; // extract
  // upstream/rtl/vdp_background:62
  assign n20484 = shift2[0]; // extract
  // upstream/rtl/vdp_background:375
  always @*
    case (n20466)
      1'b1: n20485 = n20483;
      default: n20485 = n20484;
    endcase
  // upstream/rtl/vdp_background:377
  assign n20486 = n20463[7:1]; // extract
  // upstream/rtl/vdp_background:375
  always @*
    case (n20466)
      1'b1: n20487 = n20486;
      default: n20487 = n20469;
    endcase
  // upstream/rtl/vdp_background:377
  assign n20488 = n20464[0]; // extract
  // upstream/rtl/vdp_background:63
  assign n20489 = shift3[0]; // extract
  // upstream/rtl/vdp_background:375
  always @*
    case (n20466)
      1'b1: n20490 = n20488;
      default: n20490 = n20489;
    endcase
  // upstream/rtl/vdp_background:377
  assign n20491 = n20464[7:1]; // extract
  // upstream/rtl/vdp_background:375
  always @*
    case (n20466)
      1'b1: n20492 = n20491;
      default: n20492 = n20470;
    endcase
  // upstream/rtl/vdp_background:358
  assign n20493 = text_mode ? n20396 : n20471;
  // upstream/rtl/vdp_background:358
  assign n20494 = text_mode ? palette_shift : n20472;
  // upstream/rtl/vdp_background:358
  assign n20495 = {n20477, n20475};
  // upstream/rtl/vdp_background:358
  assign n20496 = text_mode ? shift0 : n20495;
  // upstream/rtl/vdp_background:358
  assign n20497 = {n20482, n20480};
  // upstream/rtl/vdp_background:358
  assign n20498 = text_mode ? shift1 : n20497;
  // upstream/rtl/vdp_background:358
  assign n20499 = {n20487, n20485};
  // upstream/rtl/vdp_background:358
  assign n20500 = text_mode ? shift2 : n20499;
  // upstream/rtl/vdp_background:358
  assign n20501 = {n20492, n20490};
  // upstream/rtl/vdp_background:358
  assign n20502 = text_mode ? shift3 : n20501;
  // upstream/rtl/vdp_background:357
  assign n20503 = n20510 ? n20397 : text_shift;
  // upstream/rtl/vdp_background:357
  assign n20504 = ce_pix ? n20493 : n20566;
  // upstream/rtl/vdp_background:357
  assign n20505 = ce_pix ? n20494 : palette_shift;
  // upstream/rtl/vdp_background:357
  assign n20506 = ce_pix ? n20496 : shift0;
  // upstream/rtl/vdp_background:357
  assign n20507 = ce_pix ? n20498 : shift1;
  // upstream/rtl/vdp_background:357
  assign n20508 = ce_pix ? n20500 : shift2;
  // upstream/rtl/vdp_background:357
  assign n20509 = ce_pix ? n20502 : shift3;
  // upstream/rtl/vdp_background:357
  assign n20510 = text_mode & ce_pix;
  // upstream/rtl/vdp_background:349
  assign n20512 = ss_restore ? 1'b0 : n20504;
  // upstream/rtl/vdp_background:349
  assign n20514 = ss_restore ? 1'b0 : n20505;
  // upstream/rtl/vdp_background:349
  assign n20516 = ss_restore ? 8'b00000000 : n20506;
  // upstream/rtl/vdp_background:349
  assign n20518 = ss_restore ? 8'b00000000 : n20507;
  // upstream/rtl/vdp_background:349
  assign n20520 = ss_restore ? 8'b00000000 : n20508;
  // upstream/rtl/vdp_background:349
  assign n20522 = ss_restore ? 8'b00000000 : n20509;
  // upstream/rtl/vdp_background:349
  assign n20524 = ss_restore ? 6'b000000 : n20503;
  // upstream/rtl/vdp_background:405
  assign n20533 = shift0[7]; // extract
  // upstream/rtl/vdp_background:405
  assign n20534 = ~text_mode;
  // upstream/rtl/vdp_background:405
  assign n20535 = n20534 ? n20533 : n20538;
  // upstream/rtl/vdp_background:405
  assign n20536 = text_fg_color[0]; // extract
  // upstream/rtl/vdp_background:405
  assign n20537 = text_shift[5]; // extract
  // upstream/rtl/vdp_background:405
  assign n20538 = n20537 ? n20536 : n20539;
  // upstream/rtl/vdp_background:405
  assign n20539 = overscan[0]; // extract
  // upstream/rtl/vdp_background:406
  assign n20540 = shift1[7]; // extract
  // upstream/rtl/vdp_background:406
  assign n20541 = ~text_mode;
  // upstream/rtl/vdp_background:406
  assign n20542 = n20541 ? n20540 : n20545;
  // upstream/rtl/vdp_background:406
  assign n20543 = text_fg_color[1]; // extract
  // upstream/rtl/vdp_background:406
  assign n20544 = text_shift[5]; // extract
  // upstream/rtl/vdp_background:406
  assign n20545 = n20544 ? n20543 : n20546;
  // upstream/rtl/vdp_background:406
  assign n20546 = overscan[1]; // extract
  // upstream/rtl/vdp_background:407
  assign n20547 = shift2[7]; // extract
  // upstream/rtl/vdp_background:407
  assign n20548 = ~text_mode;
  // upstream/rtl/vdp_background:407
  assign n20549 = n20548 ? n20547 : n20552;
  // upstream/rtl/vdp_background:407
  assign n20550 = text_fg_color[2]; // extract
  // upstream/rtl/vdp_background:407
  assign n20551 = text_shift[5]; // extract
  // upstream/rtl/vdp_background:407
  assign n20552 = n20551 ? n20550 : n20553;
  // upstream/rtl/vdp_background:407
  assign n20553 = overscan[2]; // extract
  // upstream/rtl/vdp_background:408
  assign n20554 = shift3[7]; // extract
  // upstream/rtl/vdp_background:408
  assign n20555 = ~text_mode;
  // upstream/rtl/vdp_background:408
  assign n20556 = n20555 ? n20554 : n20559;
  // upstream/rtl/vdp_background:408
  assign n20557 = text_fg_color[3]; // extract
  // upstream/rtl/vdp_background:408
  assign n20558 = text_shift[5]; // extract
  // upstream/rtl/vdp_background:408
  assign n20559 = n20558 ? n20557 : n20560;
  // upstream/rtl/vdp_background:408
  assign n20560 = overscan[3]; // extract
  // upstream/rtl/vdp_background:409
  assign n20562 = text_mode ? 1'b0 : palette_shift;
  // upstream/rtl/vdp_background:34
  assign n20563 = {n20562, n20556, n20549, n20542, n20535};
  // upstream/rtl/vdp_background:155
  assign n20564 = ce_pix ? n19855 : n20565;
  // upstream/rtl/vdp_background:155
  always @(posedge clk_sys)
    n20565 <= n20564;
  // upstream/rtl/vdp_background:348
  always @(posedge clk_sys)
    n20566 <= n20512;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20567 <= n20332;
  // upstream/rtl/vdp_background:83
  always @(posedge clk_sys)
    n20568 <= n19646;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20569 <= n20334;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20570 <= n20336;
  // upstream/rtl/vdp_background:348
  always @(posedge clk_sys)
    n20571 <= n20514;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20572 <= n20338;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20573 <= n20340;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20574 <= n20342;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20575 <= n20344;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20576 <= n20346;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20577 <= n20348;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20578 <= n20350;
  // upstream/rtl/vdp_background:348
  always @(posedge clk_sys)
    n20579 <= n20516;
  // upstream/rtl/vdp_background:348
  always @(posedge clk_sys)
    n20580 <= n20518;
  // upstream/rtl/vdp_background:348
  always @(posedge clk_sys)
    n20581 <= n20520;
  // upstream/rtl/vdp_background:348
  always @(posedge clk_sys)
    n20582 <= n20522;
  // upstream/rtl/vdp_background:348
  always @(posedge clk_sys)
    n20583 <= n20524;
  initial
    n20583 = 6'b000000;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20584 <= n20352;
  initial
    n20584 = 8'b00000000;
  // upstream/rtl/vdp_background:252
  always @(posedge clk_sys)
    n20585 <= n20354;
  initial
    n20585 = 8'b00000000;
  // upstream/rtl/vdp_background:119
  always @(posedge clk_sys)
    n20586 <= n19688;
  initial
    n20586 = 3'b000;
  // upstream/rtl/vdp_background:119
  always @(posedge clk_sys)
    n20587 <= n19690;
  initial
    n20587 = 6'b000000;
endmodule
