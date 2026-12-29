`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_gpu_colorshade_Barch
  (input  clk100,
   input  [2:0] shade_mode,
   input  [7:0] pixel_in_x,
   input  [8:0] pixel_in_2x,
   input  [7:0] pixel_in_y,
   input  [15:0] pixel_in_addr,
   input  [14:0] pixel_in_data,
   input  pixel_in_we,
   output [7:0] pixel_out_x,
   output [8:0] pixel_out_2x,
   output [7:0] pixel_out_y,
   output [15:0] pixel_out_addr,
   output [17:0] pixel_out_data,
   output pixel_out_we);
  wire [319:0] shade_lookup_linear;
  wire [98:0] shade_mult;
  wire [639:0] shade_lookup_rgb_border;
  wire shade_on;
  wire [2:0] shade_mode_act;
  wire [1:0] state;
  wire [4:0] linear_count;
  wire [3:0] mult_count;
  wire [5:0] rgb_count;
  wire [6:0] linear_address;
  wire [5:0] mult_address;
  wire [7:0] rgb_address;
  wire [9:0] linear_value;
  wire [10:0] mult_value;
  wire [9:0] rgb_value;
  wire [7:0] pixel_1_x;
  wire [8:0] pixel_1_2x;
  wire [7:0] pixel_1_y;
  wire [15:0] pixel_1_addr;
  wire pixel_1_we;
  wire [9:0] color_linear_1;
  wire [9:0] color_linear_2;
  wire [9:0] color_linear_3;
  wire [7:0] pixel_2_x;
  wire [8:0] pixel_2_2x;
  wire [7:0] pixel_2_y;
  wire [15:0] pixel_2_addr;
  wire pixel_2_we;
  wire [188:0] shade_precalc;
  wire [7:0] pixel_3_x;
  wire [8:0] pixel_3_2x;
  wire [7:0] pixel_3_y;
  wire [15:0] pixel_3_addr;
  wire pixel_3_we;
  wire [35:0] shade_linear;
  wire [7:0] pixel_4_x;
  wire [8:0] pixel_4_2x;
  wire [7:0] pixel_4_y;
  wire [15:0] pixel_4_addr;
  wire pixel_4_we;
  wire [29:0] clip_linear;
  wire [7:0] pixel_5_x;
  wire [8:0] pixel_5_2x;
  wire [7:0] pixel_5_y;
  wire [15:0] pixel_5_addr;
  wire pixel_5_we;
  wire [29:0] clip_linear_1;
  wire [8:0] color_upper;
  wire [209:0] colorlimitnext;
  wire n47825;
  wire n47828;
  wire n47830;
  wire n47832;
  wire [30:0] n47833;
  wire [31:0] n47834;
  wire [31:0] n47836;
  wire [31:0] n47838;
  wire [6:0] n47839;
  wire [30:0] n47840;
  wire [31:0] n47841;
  wire [31:0] n47843;
  wire [31:0] n47845;
  wire [5:0] n47846;
  wire [30:0] n47847;
  wire [31:0] n47848;
  wire [31:0] n47850;
  wire [31:0] n47852;
  wire [7:0] n47853;
  wire [1:0] n47855;
  wire [4:0] n47857;
  wire [3:0] n47859;
  wire [5:0] n47861;
  wire [6:0] n47862;
  wire [5:0] n47863;
  wire [7:0] n47864;
  wire [2:0] n47865;
  wire n47866;
  wire n47867;
  wire n47868;
  wire n47869;
  wire n47870;
  wire n47871;
  wire n47872;
  wire n47874;
  wire n47891;
  wire [4:0] n47893;
  wire [3:0] n47897;
  wire [5:0] n47901;
  wire [31:0] n47904;
  wire n47906;
  wire [31:0] n47907;
  wire n47909;
  wire [31:0] n47910;
  wire [31:0] n47912;
  wire [4:0] n47913;
  wire [31:0] n47914;
  wire [31:0] n47916;
  wire [6:0] n47917;
  wire [4:0] n47918;
  wire [6:0] n47919;
  wire [31:0] n47920;
  wire n47922;
  wire [31:0] n47923;
  wire [31:0] n47925;
  wire [3:0] n47926;
  wire [31:0] n47927;
  wire [31:0] n47929;
  wire [5:0] n47930;
  wire [3:0] n47931;
  wire [5:0] n47932;
  wire [31:0] n47933;
  wire [31:0] n47935;
  wire [7:0] n47936;
  wire [31:0] n47937;
  wire [31:0] n47939;
  wire [5:0] n47940;
  wire [1:0] n47943;
  wire n47944;
  wire n47945;
  wire [5:0] n47946;
  wire n47947;
  wire n47948;
  wire [7:0] n47949;
  wire n47951;
  wire [2:0] n47952;
  reg [319:0] n47954;
  reg [98:0] n47956;
  reg [639:0] n47958;
  reg [2:0] n47960;
  reg [1:0] n47963;
  reg [4:0] n47965;
  reg [3:0] n47967;
  reg [5:0] n47969;
  reg [6:0] n47971;
  reg [5:0] n47973;
  reg [7:0] n47975;
  reg [9:0] n47977;
  reg [10:0] n47979;
  reg [9:0] n47981;
  wire [4:0] n48001;
  wire [4:0] n48004;
  wire [4:0] n48007;
  wire [4:0] n48010;
  wire [4:0] n48013;
  wire [4:0] n48016;
  wire [10:0] n48055;
  wire [31:0] n48056;
  wire [31:0] n48057;
  wire [31:0] n48058;
  wire [20:0] n48059;
  wire [10:0] n48060;
  wire [31:0] n48061;
  wire [31:0] n48062;
  wire [31:0] n48063;
  wire [20:0] n48064;
  wire [10:0] n48065;
  wire [31:0] n48066;
  wire [31:0] n48067;
  wire [31:0] n48068;
  wire [20:0] n48069;
  wire [10:0] n48070;
  wire [31:0] n48071;
  wire [31:0] n48072;
  wire [31:0] n48073;
  wire [20:0] n48074;
  wire [10:0] n48075;
  wire [31:0] n48076;
  wire [31:0] n48077;
  wire [31:0] n48078;
  wire [20:0] n48079;
  wire [10:0] n48080;
  wire [31:0] n48081;
  wire [31:0] n48082;
  wire [31:0] n48083;
  wire [20:0] n48084;
  wire [10:0] n48085;
  wire [31:0] n48086;
  wire [31:0] n48087;
  wire [31:0] n48088;
  wire [20:0] n48089;
  wire [10:0] n48090;
  wire [31:0] n48091;
  wire [31:0] n48092;
  wire [31:0] n48093;
  wire [20:0] n48094;
  wire [10:0] n48095;
  wire [31:0] n48096;
  wire [31:0] n48097;
  wire [31:0] n48098;
  wire [20:0] n48099;
  wire [20:0] n48100;
  wire [31:0] n48101;
  wire [20:0] n48102;
  wire [31:0] n48103;
  wire [31:0] n48104;
  wire [20:0] n48105;
  wire [31:0] n48106;
  wire [31:0] n48107;
  wire [31:0] n48109;
  wire [11:0] n48110;
  wire [20:0] n48111;
  wire [31:0] n48112;
  wire [20:0] n48113;
  wire [31:0] n48114;
  wire [31:0] n48115;
  wire [20:0] n48116;
  wire [31:0] n48117;
  wire [31:0] n48118;
  wire [31:0] n48120;
  wire [11:0] n48121;
  wire [20:0] n48122;
  wire [31:0] n48123;
  wire [20:0] n48124;
  wire [31:0] n48125;
  wire [31:0] n48126;
  wire [20:0] n48127;
  wire [31:0] n48128;
  wire [31:0] n48129;
  wire [31:0] n48131;
  wire [11:0] n48132;
  wire [11:0] n48133;
  wire [31:0] n48134;
  wire n48136;
  wire [11:0] n48138;
  wire [31:0] n48139;
  wire n48141;
  wire [11:0] n48143;
  wire [9:0] n48144;
  wire [9:0] n48145;
  wire [9:0] n48146;
  wire [11:0] n48147;
  wire [31:0] n48148;
  wire n48150;
  wire [11:0] n48152;
  wire [31:0] n48153;
  wire n48155;
  wire [11:0] n48157;
  wire [9:0] n48158;
  wire [9:0] n48159;
  wire [9:0] n48160;
  wire [11:0] n48161;
  wire [31:0] n48162;
  wire n48164;
  wire [11:0] n48166;
  wire [31:0] n48167;
  wire n48169;
  wire [11:0] n48171;
  wire [9:0] n48172;
  wire [9:0] n48173;
  wire [9:0] n48174;
  wire [9:0] n48178;
  wire [9:0] n48179;
  wire [9:0] n48180;
  wire [9:0] n48181;
  wire [9:0] n48182;
  wire [9:0] n48183;
  wire [9:0] n48184;
  wire [9:0] n48185;
  wire [31:0] n48186;
  wire [9:0] n48187;
  wire [31:0] n48188;
  wire n48189;
  wire [9:0] n48191;
  wire [9:0] n48192;
  wire [9:0] n48193;
  wire [9:0] n48194;
  wire [9:0] n48195;
  wire [9:0] n48196;
  wire [9:0] n48197;
  wire [2:0] n48198;
  wire [69:0] n48199;
  wire [69:0] n48200;
  wire [69:0] n48201;
  wire [9:0] n48202;
  wire [31:0] n48203;
  wire [9:0] n48204;
  wire [31:0] n48205;
  wire n48206;
  wire [9:0] n48208;
  wire [9:0] n48209;
  wire [9:0] n48210;
  wire [9:0] n48211;
  wire [9:0] n48212;
  wire [9:0] n48213;
  wire [9:0] n48214;
  wire [2:0] n48215;
  wire [69:0] n48216;
  wire [69:0] n48217;
  wire [9:0] n48218;
  wire [31:0] n48219;
  wire [9:0] n48220;
  wire [31:0] n48221;
  wire n48222;
  wire [9:0] n48224;
  wire [9:0] n48225;
  wire [9:0] n48226;
  wire [9:0] n48227;
  wire [9:0] n48228;
  wire [9:0] n48229;
  wire [9:0] n48230;
  wire [2:0] n48231;
  wire [69:0] n48232;
  wire [69:0] n48233;
  wire [9:0] n48234;
  wire [31:0] n48235;
  wire [9:0] n48236;
  wire [31:0] n48237;
  wire n48238;
  wire [9:0] n48240;
  wire [9:0] n48241;
  wire [9:0] n48242;
  wire [9:0] n48243;
  wire [9:0] n48244;
  wire [9:0] n48245;
  wire [9:0] n48246;
  wire [2:0] n48247;
  wire [69:0] n48248;
  wire [69:0] n48249;
  wire [9:0] n48250;
  wire [31:0] n48251;
  wire [9:0] n48252;
  wire [31:0] n48253;
  wire n48254;
  wire [9:0] n48256;
  wire [9:0] n48257;
  wire [9:0] n48258;
  wire [9:0] n48259;
  wire [9:0] n48260;
  wire [9:0] n48261;
  wire [9:0] n48262;
  wire [2:0] n48263;
  wire [69:0] n48264;
  wire [69:0] n48265;
  wire [9:0] n48266;
  wire [31:0] n48267;
  wire [9:0] n48268;
  wire [31:0] n48269;
  wire n48270;
  wire [9:0] n48272;
  wire [9:0] n48273;
  wire [9:0] n48274;
  wire [9:0] n48275;
  wire [9:0] n48276;
  wire [9:0] n48277;
  wire [9:0] n48278;
  wire [2:0] n48279;
  wire [69:0] n48280;
  wire [69:0] n48281;
  wire [9:0] n48282;
  wire [31:0] n48283;
  wire [9:0] n48284;
  wire [31:0] n48285;
  wire n48286;
  wire [9:0] n48288;
  wire [9:0] n48289;
  wire [9:0] n48290;
  wire [9:0] n48291;
  wire [9:0] n48292;
  wire [9:0] n48293;
  wire [9:0] n48294;
  wire [2:0] n48295;
  wire [69:0] n48296;
  wire [69:0] n48297;
  wire [9:0] n48298;
  wire [9:0] n48299;
  wire [9:0] n48300;
  wire [9:0] n48301;
  wire [9:0] n48302;
  wire [9:0] n48303;
  wire [9:0] n48304;
  wire [9:0] n48305;
  wire [31:0] n48306;
  wire [9:0] n48307;
  wire [31:0] n48308;
  wire n48309;
  wire [9:0] n48311;
  wire [9:0] n48312;
  wire [9:0] n48313;
  wire [9:0] n48314;
  wire [9:0] n48315;
  wire [9:0] n48316;
  wire [9:0] n48317;
  wire [2:0] n48318;
  wire [69:0] n48319;
  wire [69:0] n48320;
  wire [69:0] n48321;
  wire [9:0] n48322;
  wire [31:0] n48323;
  wire [9:0] n48324;
  wire [31:0] n48325;
  wire n48326;
  wire [9:0] n48328;
  wire [9:0] n48329;
  wire [9:0] n48330;
  wire [9:0] n48331;
  wire [9:0] n48332;
  wire [9:0] n48333;
  wire [9:0] n48334;
  wire [2:0] n48335;
  wire [69:0] n48336;
  wire [69:0] n48337;
  wire [9:0] n48338;
  wire [31:0] n48339;
  wire [9:0] n48340;
  wire [31:0] n48341;
  wire n48342;
  wire [9:0] n48344;
  wire [9:0] n48345;
  wire [9:0] n48346;
  wire [9:0] n48347;
  wire [9:0] n48348;
  wire [9:0] n48349;
  wire [9:0] n48350;
  wire [2:0] n48351;
  wire [69:0] n48352;
  wire [69:0] n48353;
  wire [9:0] n48354;
  wire [31:0] n48355;
  wire [9:0] n48356;
  wire [31:0] n48357;
  wire n48358;
  wire [9:0] n48360;
  wire [9:0] n48361;
  wire [9:0] n48362;
  wire [9:0] n48363;
  wire [9:0] n48364;
  wire [9:0] n48365;
  wire [9:0] n48366;
  wire [2:0] n48367;
  wire [69:0] n48368;
  wire [69:0] n48369;
  wire [9:0] n48370;
  wire [31:0] n48371;
  wire [9:0] n48372;
  wire [31:0] n48373;
  wire n48374;
  wire [9:0] n48376;
  wire [9:0] n48377;
  wire [9:0] n48378;
  wire [9:0] n48379;
  wire [9:0] n48380;
  wire [9:0] n48381;
  wire [9:0] n48382;
  wire [2:0] n48383;
  wire [69:0] n48384;
  wire [69:0] n48385;
  wire [9:0] n48386;
  wire [31:0] n48387;
  wire [9:0] n48388;
  wire [31:0] n48389;
  wire n48390;
  wire [9:0] n48392;
  wire [9:0] n48393;
  wire [9:0] n48394;
  wire [9:0] n48395;
  wire [9:0] n48396;
  wire [9:0] n48397;
  wire [9:0] n48398;
  wire [2:0] n48399;
  wire [69:0] n48400;
  wire [69:0] n48401;
  wire [9:0] n48402;
  wire [31:0] n48403;
  wire [9:0] n48404;
  wire [31:0] n48405;
  wire n48406;
  wire [9:0] n48408;
  wire [9:0] n48409;
  wire [9:0] n48410;
  wire [9:0] n48411;
  wire [9:0] n48412;
  wire [9:0] n48413;
  wire [9:0] n48414;
  wire [2:0] n48415;
  wire [69:0] n48416;
  wire [69:0] n48417;
  wire [9:0] n48418;
  wire [9:0] n48419;
  wire [9:0] n48420;
  wire [9:0] n48421;
  wire [9:0] n48422;
  wire [9:0] n48423;
  wire [9:0] n48424;
  wire [9:0] n48425;
  wire [31:0] n48426;
  wire [9:0] n48427;
  wire [31:0] n48428;
  wire n48429;
  wire [9:0] n48431;
  wire [9:0] n48432;
  wire [9:0] n48433;
  wire [9:0] n48434;
  wire [9:0] n48435;
  wire [9:0] n48436;
  wire [9:0] n48437;
  wire [2:0] n48438;
  wire [69:0] n48439;
  wire [69:0] n48440;
  wire [69:0] n48441;
  wire [9:0] n48442;
  wire [31:0] n48443;
  wire [9:0] n48444;
  wire [31:0] n48445;
  wire n48446;
  wire [9:0] n48448;
  wire [9:0] n48449;
  wire [9:0] n48450;
  wire [9:0] n48451;
  wire [9:0] n48452;
  wire [9:0] n48453;
  wire [9:0] n48454;
  wire [2:0] n48455;
  wire [69:0] n48456;
  wire [69:0] n48457;
  wire [9:0] n48458;
  wire [31:0] n48459;
  wire [9:0] n48460;
  wire [31:0] n48461;
  wire n48462;
  wire [9:0] n48464;
  wire [9:0] n48465;
  wire [9:0] n48466;
  wire [9:0] n48467;
  wire [9:0] n48468;
  wire [9:0] n48469;
  wire [9:0] n48470;
  wire [2:0] n48471;
  wire [69:0] n48472;
  wire [69:0] n48473;
  wire [9:0] n48474;
  wire [31:0] n48475;
  wire [9:0] n48476;
  wire [31:0] n48477;
  wire n48478;
  wire [9:0] n48480;
  wire [9:0] n48481;
  wire [9:0] n48482;
  wire [9:0] n48483;
  wire [9:0] n48484;
  wire [9:0] n48485;
  wire [9:0] n48486;
  wire [2:0] n48487;
  wire [69:0] n48488;
  wire [69:0] n48489;
  wire [9:0] n48490;
  wire [31:0] n48491;
  wire [9:0] n48492;
  wire [31:0] n48493;
  wire n48494;
  wire [9:0] n48496;
  wire [9:0] n48497;
  wire [9:0] n48498;
  wire [9:0] n48499;
  wire [9:0] n48500;
  wire [9:0] n48501;
  wire [9:0] n48502;
  wire [2:0] n48503;
  wire [69:0] n48504;
  wire [69:0] n48505;
  wire [9:0] n48506;
  wire [31:0] n48507;
  wire [9:0] n48508;
  wire [31:0] n48509;
  wire n48510;
  wire [9:0] n48512;
  wire [9:0] n48513;
  wire [9:0] n48514;
  wire [9:0] n48515;
  wire [9:0] n48516;
  wire [9:0] n48517;
  wire [9:0] n48518;
  wire [2:0] n48519;
  wire [69:0] n48520;
  wire [69:0] n48521;
  wire [9:0] n48522;
  wire [31:0] n48523;
  wire [9:0] n48524;
  wire [31:0] n48525;
  wire n48526;
  wire [9:0] n48528;
  wire [9:0] n48529;
  wire [9:0] n48530;
  wire [9:0] n48531;
  wire [9:0] n48532;
  wire [9:0] n48533;
  wire [9:0] n48534;
  wire [2:0] n48535;
  wire [69:0] n48536;
  wire [69:0] n48537;
  wire [2:0] n48538;
  wire [5:0] n48540;
  wire [2:0] n48541;
  wire [5:0] n48543;
  wire [2:0] n48544;
  wire [5:0] n48546;
  wire [9:0] n48547;
  wire [31:0] n48548;
  wire [9:0] n48549;
  wire [31:0] n48550;
  wire n48551;
  wire [2:0] n48553;
  wire [2:0] n48554;
  wire [2:0] n48555;
  wire [9:0] n48556;
  wire [31:0] n48557;
  wire [9:0] n48558;
  wire [31:0] n48559;
  wire n48560;
  wire [2:0] n48562;
  wire [9:0] n48563;
  wire [31:0] n48564;
  wire [9:0] n48565;
  wire [31:0] n48566;
  wire n48567;
  wire [2:0] n48569;
  wire [9:0] n48570;
  wire [31:0] n48571;
  wire [9:0] n48572;
  wire [31:0] n48573;
  wire n48574;
  wire [2:0] n48576;
  wire [9:0] n48577;
  wire [31:0] n48578;
  wire [9:0] n48579;
  wire [31:0] n48580;
  wire n48581;
  wire [2:0] n48583;
  wire [9:0] n48584;
  wire [31:0] n48585;
  wire [9:0] n48586;
  wire [31:0] n48587;
  wire n48588;
  wire [2:0] n48590;
  wire [9:0] n48591;
  wire [31:0] n48592;
  wire [9:0] n48593;
  wire [31:0] n48594;
  wire n48595;
  wire [2:0] n48597;
  wire [9:0] n48598;
  wire [31:0] n48599;
  wire [9:0] n48600;
  wire [31:0] n48601;
  wire n48602;
  wire [2:0] n48604;
  wire [2:0] n48605;
  wire [2:0] n48606;
  wire [9:0] n48607;
  wire [31:0] n48608;
  wire [9:0] n48609;
  wire [31:0] n48610;
  wire n48611;
  wire [2:0] n48613;
  wire [9:0] n48614;
  wire [31:0] n48615;
  wire [9:0] n48616;
  wire [31:0] n48617;
  wire n48618;
  wire [2:0] n48620;
  wire [9:0] n48621;
  wire [31:0] n48622;
  wire [9:0] n48623;
  wire [31:0] n48624;
  wire n48625;
  wire [2:0] n48627;
  wire [9:0] n48628;
  wire [31:0] n48629;
  wire [9:0] n48630;
  wire [31:0] n48631;
  wire n48632;
  wire [2:0] n48634;
  wire [9:0] n48635;
  wire [31:0] n48636;
  wire [9:0] n48637;
  wire [31:0] n48638;
  wire n48639;
  wire [2:0] n48641;
  wire [9:0] n48642;
  wire [31:0] n48643;
  wire [9:0] n48644;
  wire [31:0] n48645;
  wire n48646;
  wire [2:0] n48648;
  wire [9:0] n48649;
  wire [31:0] n48650;
  wire [9:0] n48651;
  wire [31:0] n48652;
  wire n48653;
  wire [2:0] n48655;
  wire [2:0] n48656;
  wire [2:0] n48657;
  wire [9:0] n48658;
  wire [31:0] n48659;
  wire [9:0] n48660;
  wire [31:0] n48661;
  wire n48662;
  wire [2:0] n48664;
  wire [9:0] n48665;
  wire [31:0] n48666;
  wire [9:0] n48667;
  wire [31:0] n48668;
  wire n48669;
  wire [2:0] n48671;
  wire [9:0] n48672;
  wire [31:0] n48673;
  wire [9:0] n48674;
  wire [31:0] n48675;
  wire n48676;
  wire [2:0] n48678;
  wire [9:0] n48679;
  wire [31:0] n48680;
  wire [9:0] n48681;
  wire [31:0] n48682;
  wire n48683;
  wire [2:0] n48685;
  wire [9:0] n48686;
  wire [31:0] n48687;
  wire [9:0] n48688;
  wire [31:0] n48689;
  wire n48690;
  wire [2:0] n48692;
  wire [9:0] n48693;
  wire [31:0] n48694;
  wire [9:0] n48695;
  wire [31:0] n48696;
  wire n48697;
  wire [2:0] n48699;
  wire [4:0] n48700;
  wire n48701;
  wire [5:0] n48702;
  wire [4:0] n48703;
  wire [10:0] n48704;
  wire n48705;
  wire [11:0] n48706;
  wire [4:0] n48707;
  wire [16:0] n48708;
  wire n48709;
  wire [17:0] n48710;
  wire [7:0] n48711;
  wire [8:0] n48712;
  wire [7:0] n48713;
  wire [15:0] n48714;
  wire [17:0] n48715;
  wire [17:0] n48716;
  wire n48717;
  wire [188:0] n48737;
  wire [35:0] n48744;
  wire [29:0] n48751;
  wire [8:0] n48759;
  wire [209:0] n48761;
  reg [7:0] n48764;
  reg [8:0] n48765;
  reg [7:0] n48766;
  reg [15:0] n48767;
  reg [17:0] n48768;
  reg n48769;
  reg [319:0] n48770;
  reg [98:0] n48771;
  reg [639:0] n48772;
  reg n48773;
  reg [2:0] n48774;
  reg [1:0] n48775;
  reg [4:0] n48776;
  reg [3:0] n48777;
  reg [5:0] n48778;
  reg [6:0] n48779;
  reg [5:0] n48780;
  reg [7:0] n48781;
  reg [9:0] n48782;
  reg [10:0] n48783;
  reg [9:0] n48784;
  reg [7:0] n48785;
  reg [8:0] n48786;
  reg [7:0] n48787;
  reg [15:0] n48788;
  reg n48789;
  reg [9:0] n48790;
  reg [9:0] n48791;
  reg [9:0] n48792;
  reg [7:0] n48793;
  reg [8:0] n48794;
  reg [7:0] n48795;
  reg [15:0] n48796;
  reg n48797;
  reg [188:0] n48798;
  reg [7:0] n48799;
  reg [8:0] n48800;
  reg [7:0] n48801;
  reg [15:0] n48802;
  reg n48803;
  reg [35:0] n48804;
  reg [7:0] n48805;
  reg [8:0] n48806;
  reg [7:0] n48807;
  reg [15:0] n48808;
  reg n48809;
  reg [29:0] n48810;
  reg [7:0] n48811;
  reg [8:0] n48812;
  reg [7:0] n48813;
  reg [15:0] n48814;
  reg n48815;
  reg [29:0] n48816;
  reg [8:0] n48817;
  reg [209:0] n48818;
  wire [9:0] n48821; // mem_rd
  wire [10:0] n48824; // mem_rd
  wire [9:0] n48827; // mem_rd
  wire n48828;
  wire n48829;
  wire n48830;
  wire n48831;
  wire n48832;
  wire n48833;
  wire n48834;
  wire n48835;
  wire n48836;
  wire n48837;
  wire n48838;
  wire n48839;
  wire n48840;
  wire n48841;
  wire n48842;
  wire n48843;
  wire n48844;
  wire n48845;
  wire n48846;
  wire n48847;
  wire n48848;
  wire n48849;
  wire n48850;
  wire n48851;
  wire n48852;
  wire n48853;
  wire n48854;
  wire n48855;
  wire n48856;
  wire n48857;
  wire n48858;
  wire n48859;
  wire n48860;
  wire n48861;
  wire n48862;
  wire n48863;
  wire n48864;
  wire n48865;
  wire n48866;
  wire n48867;
  wire n48868;
  wire n48869;
  wire n48870;
  wire n48871;
  wire n48872;
  wire n48873;
  wire n48874;
  wire n48875;
  wire n48876;
  wire n48877;
  wire n48878;
  wire n48879;
  wire n48880;
  wire n48881;
  wire n48882;
  wire n48883;
  wire n48884;
  wire n48885;
  wire n48886;
  wire n48887;
  wire n48888;
  wire n48889;
  wire n48890;
  wire n48891;
  wire n48892;
  wire n48893;
  wire n48894;
  wire n48895;
  wire n48896;
  wire n48897;
  wire [9:0] n48898;
  wire [9:0] n48899;
  wire [9:0] n48900;
  wire [9:0] n48901;
  wire [9:0] n48902;
  wire [9:0] n48903;
  wire [9:0] n48904;
  wire [9:0] n48905;
  wire [9:0] n48906;
  wire [9:0] n48907;
  wire [9:0] n48908;
  wire [9:0] n48909;
  wire [9:0] n48910;
  wire [9:0] n48911;
  wire [9:0] n48912;
  wire [9:0] n48913;
  wire [9:0] n48914;
  wire [9:0] n48915;
  wire [9:0] n48916;
  wire [9:0] n48917;
  wire [9:0] n48918;
  wire [9:0] n48919;
  wire [9:0] n48920;
  wire [9:0] n48921;
  wire [9:0] n48922;
  wire [9:0] n48923;
  wire [9:0] n48924;
  wire [9:0] n48925;
  wire [9:0] n48926;
  wire [9:0] n48927;
  wire [9:0] n48928;
  wire [9:0] n48929;
  wire [9:0] n48930;
  wire [9:0] n48931;
  wire [9:0] n48932;
  wire [9:0] n48933;
  wire [9:0] n48934;
  wire [9:0] n48935;
  wire [9:0] n48936;
  wire [9:0] n48937;
  wire [9:0] n48938;
  wire [9:0] n48939;
  wire [9:0] n48940;
  wire [9:0] n48941;
  wire [9:0] n48942;
  wire [9:0] n48943;
  wire [9:0] n48944;
  wire [9:0] n48945;
  wire [9:0] n48946;
  wire [9:0] n48947;
  wire [9:0] n48948;
  wire [9:0] n48949;
  wire [9:0] n48950;
  wire [9:0] n48951;
  wire [9:0] n48952;
  wire [9:0] n48953;
  wire [9:0] n48954;
  wire [9:0] n48955;
  wire [9:0] n48956;
  wire [9:0] n48957;
  wire [9:0] n48958;
  wire [9:0] n48959;
  wire [9:0] n48960;
  wire [9:0] n48961;
  wire [319:0] n48962;
  wire n48963;
  wire n48964;
  wire n48965;
  wire n48966;
  wire n48967;
  wire n48968;
  wire n48969;
  wire n48970;
  wire n48971;
  wire n48972;
  wire n48973;
  wire n48974;
  wire n48975;
  wire n48976;
  wire n48977;
  wire n48978;
  wire n48979;
  wire n48980;
  wire n48981;
  wire n48982;
  wire n48983;
  wire n48984;
  wire n48985;
  wire n48986;
  wire n48987;
  wire [10:0] n48988;
  wire [10:0] n48989;
  wire [10:0] n48990;
  wire [10:0] n48991;
  wire [10:0] n48992;
  wire [10:0] n48993;
  wire [10:0] n48994;
  wire [10:0] n48995;
  wire [10:0] n48996;
  wire [10:0] n48997;
  wire [10:0] n48998;
  wire [10:0] n48999;
  wire [10:0] n49000;
  wire [10:0] n49001;
  wire [10:0] n49002;
  wire [10:0] n49003;
  wire [10:0] n49004;
  wire [10:0] n49005;
  wire [98:0] n49006;
  wire n49007;
  wire n49008;
  wire n49009;
  wire n49010;
  wire n49011;
  wire n49012;
  wire n49013;
  wire n49014;
  wire n49015;
  wire n49016;
  wire n49017;
  wire n49018;
  wire n49019;
  wire n49020;
  wire n49021;
  wire n49022;
  wire n49023;
  wire n49024;
  wire n49025;
  wire n49026;
  wire n49027;
  wire n49028;
  wire n49029;
  wire n49030;
  wire n49031;
  wire n49032;
  wire n49033;
  wire n49034;
  wire n49035;
  wire n49036;
  wire n49037;
  wire n49038;
  wire n49039;
  wire n49040;
  wire n49041;
  wire n49042;
  wire n49043;
  wire n49044;
  wire n49045;
  wire n49046;
  wire n49047;
  wire n49048;
  wire n49049;
  wire n49050;
  wire n49051;
  wire n49052;
  wire n49053;
  wire n49054;
  wire n49055;
  wire n49056;
  wire n49057;
  wire n49058;
  wire n49059;
  wire n49060;
  wire n49061;
  wire n49062;
  wire n49063;
  wire n49064;
  wire n49065;
  wire n49066;
  wire n49067;
  wire n49068;
  wire n49069;
  wire n49070;
  wire n49071;
  wire n49072;
  wire n49073;
  wire n49074;
  wire n49075;
  wire n49076;
  wire n49077;
  wire n49078;
  wire n49079;
  wire n49080;
  wire n49081;
  wire n49082;
  wire n49083;
  wire n49084;
  wire n49085;
  wire n49086;
  wire n49087;
  wire n49088;
  wire n49089;
  wire n49090;
  wire n49091;
  wire n49092;
  wire n49093;
  wire n49094;
  wire n49095;
  wire n49096;
  wire n49097;
  wire n49098;
  wire n49099;
  wire n49100;
  wire n49101;
  wire n49102;
  wire n49103;
  wire n49104;
  wire n49105;
  wire n49106;
  wire n49107;
  wire n49108;
  wire n49109;
  wire n49110;
  wire n49111;
  wire n49112;
  wire n49113;
  wire n49114;
  wire n49115;
  wire n49116;
  wire n49117;
  wire n49118;
  wire n49119;
  wire n49120;
  wire n49121;
  wire n49122;
  wire n49123;
  wire n49124;
  wire n49125;
  wire n49126;
  wire n49127;
  wire n49128;
  wire n49129;
  wire n49130;
  wire n49131;
  wire n49132;
  wire n49133;
  wire n49134;
  wire n49135;
  wire n49136;
  wire n49137;
  wire n49138;
  wire n49139;
  wire n49140;
  wire n49141;
  wire n49142;
  wire [9:0] n49143;
  wire [9:0] n49144;
  wire [9:0] n49145;
  wire [9:0] n49146;
  wire [9:0] n49147;
  wire [9:0] n49148;
  wire [9:0] n49149;
  wire [9:0] n49150;
  wire [9:0] n49151;
  wire [9:0] n49152;
  wire [9:0] n49153;
  wire [9:0] n49154;
  wire [9:0] n49155;
  wire [9:0] n49156;
  wire [9:0] n49157;
  wire [9:0] n49158;
  wire [9:0] n49159;
  wire [9:0] n49160;
  wire [9:0] n49161;
  wire [9:0] n49162;
  wire [9:0] n49163;
  wire [9:0] n49164;
  wire [9:0] n49165;
  wire [9:0] n49166;
  wire [9:0] n49167;
  wire [9:0] n49168;
  wire [9:0] n49169;
  wire [9:0] n49170;
  wire [9:0] n49171;
  wire [9:0] n49172;
  wire [9:0] n49173;
  wire [9:0] n49174;
  wire [9:0] n49175;
  wire [9:0] n49176;
  wire [9:0] n49177;
  wire [9:0] n49178;
  wire [9:0] n49179;
  wire [9:0] n49180;
  wire [9:0] n49181;
  wire [9:0] n49182;
  wire [9:0] n49183;
  wire [9:0] n49184;
  wire [9:0] n49185;
  wire [9:0] n49186;
  wire [9:0] n49187;
  wire [9:0] n49188;
  wire [9:0] n49189;
  wire [9:0] n49190;
  wire [9:0] n49191;
  wire [9:0] n49192;
  wire [9:0] n49193;
  wire [9:0] n49194;
  wire [9:0] n49195;
  wire [9:0] n49196;
  wire [9:0] n49197;
  wire [9:0] n49198;
  wire [9:0] n49199;
  wire [9:0] n49200;
  wire [9:0] n49201;
  wire [9:0] n49202;
  wire [9:0] n49203;
  wire [9:0] n49204;
  wire [9:0] n49205;
  wire [9:0] n49206;
  wire [9:0] n49207;
  wire [9:0] n49208;
  wire [9:0] n49209;
  wire [9:0] n49210;
  wire [9:0] n49211;
  wire [9:0] n49212;
  wire [9:0] n49213;
  wire [9:0] n49214;
  wire [9:0] n49215;
  wire [9:0] n49216;
  wire [9:0] n49217;
  wire [9:0] n49218;
  wire [9:0] n49219;
  wire [9:0] n49220;
  wire [9:0] n49221;
  wire [9:0] n49222;
  wire [9:0] n49223;
  wire [9:0] n49224;
  wire [9:0] n49225;
  wire [9:0] n49226;
  wire [9:0] n49227;
  wire [9:0] n49228;
  wire [9:0] n49229;
  wire [9:0] n49230;
  wire [9:0] n49231;
  wire [9:0] n49232;
  wire [9:0] n49233;
  wire [9:0] n49234;
  wire [9:0] n49235;
  wire [9:0] n49236;
  wire [9:0] n49237;
  wire [9:0] n49238;
  wire [9:0] n49239;
  wire [9:0] n49240;
  wire [9:0] n49241;
  wire [9:0] n49242;
  wire [9:0] n49243;
  wire [9:0] n49244;
  wire [9:0] n49245;
  wire [9:0] n49246;
  wire [9:0] n49247;
  wire [9:0] n49248;
  wire [9:0] n49249;
  wire [9:0] n49250;
  wire [9:0] n49251;
  wire [9:0] n49252;
  wire [9:0] n49253;
  wire [9:0] n49254;
  wire [9:0] n49255;
  wire [9:0] n49256;
  wire [9:0] n49257;
  wire [9:0] n49258;
  wire [9:0] n49259;
  wire [9:0] n49260;
  wire [9:0] n49261;
  wire [9:0] n49262;
  wire [9:0] n49263;
  wire [9:0] n49264;
  wire [9:0] n49265;
  wire [9:0] n49266;
  wire [9:0] n49267;
  wire [9:0] n49268;
  wire [9:0] n49269;
  wire [9:0] n49270;
  wire [639:0] n49271;
  wire [9:0] n49272;
  wire [9:0] n49273;
  wire [9:0] n49274;
  assign pixel_out_x = n48764; //(module output)
  assign pixel_out_2x = n48765; //(module output)
  assign pixel_out_y = n48766; //(module output)
  assign pixel_out_addr = n48767; //(module output)
  assign pixel_out_data = n48768; //(module output)
  assign pixel_out_we = n48769; //(module output)
  assign shade_lookup_linear = n48770; // (signal)
  assign shade_mult = n48771; // (signal)
  assign shade_lookup_rgb_border = n48772; // (signal)
  assign shade_on = n48773;
  assign shade_mode_act = n48774;
  assign state = n48775;
  assign linear_count = n48776; // (signal)
  assign mult_count = n48777; // (signal)
  assign rgb_count = n48778; // (signal)
  assign linear_address = n48779; // (signal)
  assign mult_address = n48780; // (signal)
  assign rgb_address = n48781; // (signal)
  assign linear_value = n48782; // (signal)
  assign mult_value = n48783; // (signal)
  assign rgb_value = n48784; // (signal)
  assign pixel_1_x = n48785; // (signal)
  assign pixel_1_2x = n48786; // (signal)
  assign pixel_1_y = n48787; // (signal)
  assign pixel_1_addr = n48788; // (signal)
  assign pixel_1_we = n48789;
  assign color_linear_1 = n48790; // (signal)
  assign color_linear_2 = n48791; // (signal)
  assign color_linear_3 = n48792; // (signal)
  assign pixel_2_x = n48793; // (signal)
  assign pixel_2_2x = n48794; // (signal)
  assign pixel_2_y = n48795; // (signal)
  assign pixel_2_addr = n48796; // (signal)
  assign pixel_2_we = n48797;
  assign shade_precalc = n48798;
  assign pixel_3_x = n48799; // (signal)
  assign pixel_3_2x = n48800; // (signal)
  assign pixel_3_y = n48801; // (signal)
  assign pixel_3_addr = n48802; // (signal)
  assign pixel_3_we = n48803;
  assign shade_linear = n48804; // (signal)
  assign pixel_4_x = n48805; // (signal)
  assign pixel_4_2x = n48806; // (signal)
  assign pixel_4_y = n48807; // (signal)
  assign pixel_4_addr = n48808; // (signal)
  assign pixel_4_we = n48809;
  assign clip_linear = n48810; // (signal)
  assign pixel_5_x = n48811; // (signal)
  assign pixel_5_2x = n48812; // (signal)
  assign pixel_5_y = n48813; // (signal)
  assign pixel_5_addr = n48814; // (signal)
  assign pixel_5_we = n48815;
  assign clip_linear_1 = n48816; // (signal)
  assign color_upper = n48817; // (signal)
  assign colorlimitnext = n48818; // (signal)
  assign n47825 = shade_mode != 3'b000;
  assign n47828 = n47825 ? 1'b1 : 1'b0;
  assign n47830 = shade_mode_act != shade_mode;
  assign n47832 = shade_mode != 3'b000;
  assign n47833 = {28'b0, shade_mode};  // uext
  assign n47834 = {1'b0, n47833};  // uext
  assign n47836 = n47834 - 32'b00000000000000000000000000000001;
  assign n47838 = $signed(n47836) * $signed(32'b00000000000000000000000000100000); // smul
  assign n47839 = n47838[6:0];  // trunc
  assign n47840 = {28'b0, shade_mode};  // uext
  assign n47841 = {1'b0, n47840};  // uext
  assign n47843 = n47841 - 32'b00000000000000000000000000000001;
  assign n47845 = $signed(n47843) * $signed(32'b00000000000000000000000000001001); // smul
  assign n47846 = n47845[5:0];  // trunc
  assign n47847 = {28'b0, shade_mode};  // uext
  assign n47848 = {1'b0, n47847};  // uext
  assign n47850 = n47848 - 32'b00000000000000000000000000000001;
  assign n47852 = $signed(n47850) * $signed(32'b00000000000000000000000001000000); // smul
  assign n47853 = n47852[7:0];  // trunc
  assign n47855 = n47866 ? 2'b01 : state;
  assign n47857 = n47867 ? 5'b00000 : linear_count;
  assign n47859 = n47868 ? 4'b0000 : mult_count;
  assign n47861 = n47869 ? 6'b000000 : rgb_count;
  assign n47862 = n47870 ? n47839 : linear_address;
  assign n47863 = n47871 ? n47846 : mult_address;
  assign n47864 = n47872 ? n47853 : rgb_address;
  assign n47865 = n47830 ? shade_mode : shade_mode_act;
  assign n47866 = n47832 & n47830;
  assign n47867 = n47832 & n47830;
  assign n47868 = n47832 & n47830;
  assign n47869 = n47832 & n47830;
  assign n47870 = n47832 & n47830;
  assign n47871 = n47832 & n47830;
  assign n47872 = n47832 & n47830;
  assign n47874 = state == 2'b00;
  assign n47891 = state == 2'b01;
  assign n47893 = 5'b11111 - linear_count;
  assign n47897 = 4'b1000 - mult_count;
  assign n47901 = 6'b111111 - rgb_count;
  assign n47904 = {26'b0, rgb_count};  // uext
  assign n47906 = $signed(n47904) < $signed(32'b00000000000000000000000000111111);
  assign n47907 = {27'b0, linear_count};  // uext
  assign n47909 = $signed(n47907) < $signed(32'b00000000000000000000000000011111);
  assign n47910 = {27'b0, linear_count};  // uext
  assign n47912 = n47910 + 32'b00000000000000000000000000000001;
  assign n47913 = n47912[4:0];  // trunc
  assign n47914 = {25'b0, linear_address};  // uext
  assign n47916 = n47914 + 32'b00000000000000000000000000000001;
  assign n47917 = n47916[6:0];  // trunc
  assign n47918 = n47944 ? n47913 : linear_count;
  assign n47919 = n47947 ? n47917 : linear_address;
  assign n47920 = {28'b0, mult_count};  // uext
  assign n47922 = $signed(n47920) < $signed(32'b00000000000000000000000000001000);
  assign n47923 = {28'b0, mult_count};  // uext
  assign n47925 = n47923 + 32'b00000000000000000000000000000001;
  assign n47926 = n47925[3:0];  // trunc
  assign n47927 = {26'b0, mult_address};  // uext
  assign n47929 = n47927 + 32'b00000000000000000000000000000001;
  assign n47930 = n47929[5:0];  // trunc
  assign n47931 = n47945 ? n47926 : mult_count;
  assign n47932 = n47948 ? n47930 : mult_address;
  assign n47933 = {24'b0, rgb_address};  // uext
  assign n47935 = n47933 + 32'b00000000000000000000000000000001;
  assign n47936 = n47935[7:0];  // trunc
  assign n47937 = {26'b0, rgb_count};  // uext
  assign n47939 = n47937 + 32'b00000000000000000000000000000001;
  assign n47940 = n47939[5:0];  // trunc
  assign n47943 = n47906 ? 2'b01 : 2'b00;
  assign n47944 = n47909 & n47906;
  assign n47945 = n47922 & n47906;
  assign n47946 = n47906 ? n47940 : rgb_count;
  assign n47947 = n47909 & n47906;
  assign n47948 = n47922 & n47906;
  assign n47949 = n47906 ? n47936 : rgb_address;
  assign n47951 = state == 2'b10;
  assign n47952 = {n47951, n47891, n47874};
  always @*
    case (n47952)
      3'b100: n47954 = n48962;
      3'b010: n47954 = shade_lookup_linear;
      3'b001: n47954 = shade_lookup_linear;
      default: n47954 = 320'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47956 = n49006;
      3'b010: n47956 = shade_mult;
      3'b001: n47956 = shade_mult;
      default: n47956 = 99'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47958 = n49271;
      3'b010: n47958 = shade_lookup_rgb_border;
      3'b001: n47958 = shade_lookup_rgb_border;
      default: n47958 = 640'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47960 = shade_mode_act;
      3'b010: n47960 = shade_mode_act;
      3'b001: n47960 = n47865;
      default: n47960 = 3'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47963 = n47943;
      3'b010: n47963 = 2'b10;
      3'b001: n47963 = n47855;
      default: n47963 = 2'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47965 = n47918;
      3'b010: n47965 = linear_count;
      3'b001: n47965 = n47857;
      default: n47965 = 5'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47967 = n47931;
      3'b010: n47967 = mult_count;
      3'b001: n47967 = n47859;
      default: n47967 = 4'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47969 = n47946;
      3'b010: n47969 = rgb_count;
      3'b001: n47969 = n47861;
      default: n47969 = 6'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47971 = n47919;
      3'b010: n47971 = linear_address;
      3'b001: n47971 = n47862;
      default: n47971 = 7'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47973 = n47932;
      3'b010: n47973 = mult_address;
      3'b001: n47973 = n47863;
      default: n47973 = 6'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47975 = n47949;
      3'b010: n47975 = rgb_address;
      3'b001: n47975 = n47864;
      default: n47975 = 8'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47977 = linear_value;
      3'b010: n47977 = n48821;
      3'b001: n47977 = linear_value;
      default: n47977 = 10'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47979 = mult_value;
      3'b010: n47979 = n48824;
      3'b001: n47979 = mult_value;
      default: n47979 = 11'bX;
    endcase
  always @*
    case (n47952)
      3'b100: n47981 = rgb_value;
      3'b010: n47981 = n48827;
      3'b001: n47981 = rgb_value;
      default: n47981 = 10'bX;
    endcase
  assign n48001 = pixel_in_data[14:10]; // extract
  assign n48004 = 5'b11111 - n48001;
  assign n48007 = pixel_in_data[9:5]; // extract
  assign n48010 = 5'b11111 - n48007;
  assign n48013 = pixel_in_data[4:0]; // extract
  assign n48016 = 5'b11111 - n48013;
  assign n48055 = shade_mult[98:88]; // extract
  assign n48056 = {{21{n48055[10]}}, n48055}; // sext
  assign n48057 = {22'b0, color_linear_1};  // uext
  assign n48058 = $signed(n48056) * $signed(n48057); // smul
  assign n48059 = n48058[20:0];  // trunc
  assign n48060 = shade_mult[87:77]; // extract
  assign n48061 = {{21{n48060[10]}}, n48060}; // sext
  assign n48062 = {22'b0, color_linear_2};  // uext
  assign n48063 = $signed(n48061) * $signed(n48062); // smul
  assign n48064 = n48063[20:0];  // trunc
  assign n48065 = shade_mult[76:66]; // extract
  assign n48066 = {{21{n48065[10]}}, n48065}; // sext
  assign n48067 = {22'b0, color_linear_3};  // uext
  assign n48068 = $signed(n48066) * $signed(n48067); // smul
  assign n48069 = n48068[20:0];  // trunc
  assign n48070 = shade_mult[65:55]; // extract
  assign n48071 = {{21{n48070[10]}}, n48070}; // sext
  assign n48072 = {22'b0, color_linear_1};  // uext
  assign n48073 = $signed(n48071) * $signed(n48072); // smul
  assign n48074 = n48073[20:0];  // trunc
  assign n48075 = shade_mult[54:44]; // extract
  assign n48076 = {{21{n48075[10]}}, n48075}; // sext
  assign n48077 = {22'b0, color_linear_2};  // uext
  assign n48078 = $signed(n48076) * $signed(n48077); // smul
  assign n48079 = n48078[20:0];  // trunc
  assign n48080 = shade_mult[43:33]; // extract
  assign n48081 = {{21{n48080[10]}}, n48080}; // sext
  assign n48082 = {22'b0, color_linear_3};  // uext
  assign n48083 = $signed(n48081) * $signed(n48082); // smul
  assign n48084 = n48083[20:0];  // trunc
  assign n48085 = shade_mult[32:22]; // extract
  assign n48086 = {{21{n48085[10]}}, n48085}; // sext
  assign n48087 = {22'b0, color_linear_1};  // uext
  assign n48088 = $signed(n48086) * $signed(n48087); // smul
  assign n48089 = n48088[20:0];  // trunc
  assign n48090 = shade_mult[21:11]; // extract
  assign n48091 = {{21{n48090[10]}}, n48090}; // sext
  assign n48092 = {22'b0, color_linear_2};  // uext
  assign n48093 = $signed(n48091) * $signed(n48092); // smul
  assign n48094 = n48093[20:0];  // trunc
  assign n48095 = shade_mult[10:0]; // extract
  assign n48096 = {{21{n48095[10]}}, n48095}; // sext
  assign n48097 = {22'b0, color_linear_3};  // uext
  assign n48098 = $signed(n48096) * $signed(n48097); // smul
  assign n48099 = n48098[20:0];  // trunc
  assign n48100 = shade_precalc[188:168]; // extract
  assign n48101 = {{11{n48100[20]}}, n48100}; // sext
  assign n48102 = shade_precalc[167:147]; // extract
  assign n48103 = {{11{n48102[20]}}, n48102}; // sext
  assign n48104 = n48101 + n48103;
  assign n48105 = shade_precalc[146:126]; // extract
  assign n48106 = {{11{n48105[20]}}, n48105}; // sext
  assign n48107 = n48104 + n48106;
  assign n48109 = $signed(n48107) / $signed(32'b00000000000000000000010000000000); // sdiv
  assign n48110 = n48109[11:0];  // trunc
  assign n48111 = shade_precalc[125:105]; // extract
  assign n48112 = {{11{n48111[20]}}, n48111}; // sext
  assign n48113 = shade_precalc[104:84]; // extract
  assign n48114 = {{11{n48113[20]}}, n48113}; // sext
  assign n48115 = n48112 + n48114;
  assign n48116 = shade_precalc[83:63]; // extract
  assign n48117 = {{11{n48116[20]}}, n48116}; // sext
  assign n48118 = n48115 + n48117;
  assign n48120 = $signed(n48118) / $signed(32'b00000000000000000000010000000000); // sdiv
  assign n48121 = n48120[11:0];  // trunc
  assign n48122 = shade_precalc[62:42]; // extract
  assign n48123 = {{11{n48122[20]}}, n48122}; // sext
  assign n48124 = shade_precalc[41:21]; // extract
  assign n48125 = {{11{n48124[20]}}, n48124}; // sext
  assign n48126 = n48123 + n48125;
  assign n48127 = shade_precalc[20:0]; // extract
  assign n48128 = {{11{n48127[20]}}, n48127}; // sext
  assign n48129 = n48126 + n48128;
  assign n48131 = $signed(n48129) / $signed(32'b00000000000000000000010000000000); // sdiv
  assign n48132 = n48131[11:0];  // trunc
  assign n48133 = shade_linear[35:24]; // extract
  assign n48134 = {{20{n48133[11]}}, n48133}; // sext
  assign n48136 = $signed(n48134) < $signed(32'b00000000000000000000000000000000);
  assign n48138 = shade_linear[35:24]; // extract
  assign n48139 = {{20{n48138[11]}}, n48138}; // sext
  assign n48141 = $signed(n48139) > $signed(32'b00000000000000000000001111111111);
  assign n48143 = shade_linear[35:24]; // extract
  assign n48144 = n48143[9:0];  // trunc
  assign n48145 = n48141 ? 10'b1111111111 : n48144;
  assign n48146 = n48136 ? 10'b0000000000 : n48145;
  assign n48147 = shade_linear[23:12]; // extract
  assign n48148 = {{20{n48147[11]}}, n48147}; // sext
  assign n48150 = $signed(n48148) < $signed(32'b00000000000000000000000000000000);
  assign n48152 = shade_linear[23:12]; // extract
  assign n48153 = {{20{n48152[11]}}, n48152}; // sext
  assign n48155 = $signed(n48153) > $signed(32'b00000000000000000000001111111111);
  assign n48157 = shade_linear[23:12]; // extract
  assign n48158 = n48157[9:0];  // trunc
  assign n48159 = n48155 ? 10'b1111111111 : n48158;
  assign n48160 = n48150 ? 10'b0000000000 : n48159;
  assign n48161 = shade_linear[11:0]; // extract
  assign n48162 = {{20{n48161[11]}}, n48161}; // sext
  assign n48164 = $signed(n48162) < $signed(32'b00000000000000000000000000000000);
  assign n48166 = shade_linear[11:0]; // extract
  assign n48167 = {{20{n48166[11]}}, n48166}; // sext
  assign n48169 = $signed(n48167) > $signed(32'b00000000000000000000001111111111);
  assign n48171 = shade_linear[11:0]; // extract
  assign n48172 = n48171[9:0];  // trunc
  assign n48173 = n48169 ? 10'b1111111111 : n48172;
  assign n48174 = n48164 ? 10'b0000000000 : n48173;
  assign n48178 = shade_lookup_rgb_border[629:620]; // extract
  assign n48179 = shade_lookup_rgb_border[619:610]; // extract
  assign n48180 = shade_lookup_rgb_border[609:600]; // extract
  assign n48181 = shade_lookup_rgb_border[599:590]; // extract
  assign n48182 = shade_lookup_rgb_border[589:580]; // extract
  assign n48183 = shade_lookup_rgb_border[579:570]; // extract
  assign n48184 = shade_lookup_rgb_border[569:560]; // extract
  assign n48185 = clip_linear[29:20]; // extract
  assign n48186 = {22'b0, n48185};  // uext
  assign n48187 = shade_lookup_rgb_border[559:550]; // extract
  assign n48188 = {22'b0, n48187};  // uext
  assign n48189 = $signed(n48186) > $signed(n48188);
  assign n48191 = shade_lookup_rgb_border[549:540]; // extract
  assign n48192 = shade_lookup_rgb_border[539:530]; // extract
  assign n48193 = shade_lookup_rgb_border[529:520]; // extract
  assign n48194 = shade_lookup_rgb_border[519:510]; // extract
  assign n48195 = shade_lookup_rgb_border[509:500]; // extract
  assign n48196 = shade_lookup_rgb_border[499:490]; // extract
  assign n48197 = shade_lookup_rgb_border[489:480]; // extract
  assign n48198 = n48189 ? 3'b001 : 3'b000;
  assign n48199 = {n48191, n48192, n48193, n48194, n48195, n48196, n48197};
  assign n48200 = {n48178, n48179, n48180, n48181, n48182, n48183, n48184};
  assign n48201 = n48189 ? n48199 : n48200;
  assign n48202 = clip_linear[29:20]; // extract
  assign n48203 = {22'b0, n48202};  // uext
  assign n48204 = shade_lookup_rgb_border[479:470]; // extract
  assign n48205 = {22'b0, n48204};  // uext
  assign n48206 = $signed(n48203) > $signed(n48205);
  assign n48208 = shade_lookup_rgb_border[469:460]; // extract
  assign n48209 = shade_lookup_rgb_border[459:450]; // extract
  assign n48210 = shade_lookup_rgb_border[449:440]; // extract
  assign n48211 = shade_lookup_rgb_border[439:430]; // extract
  assign n48212 = shade_lookup_rgb_border[429:420]; // extract
  assign n48213 = shade_lookup_rgb_border[419:410]; // extract
  assign n48214 = shade_lookup_rgb_border[409:400]; // extract
  assign n48215 = n48206 ? 3'b010 : n48198;
  assign n48216 = {n48208, n48209, n48210, n48211, n48212, n48213, n48214};
  assign n48217 = n48206 ? n48216 : n48201;
  assign n48218 = clip_linear[29:20]; // extract
  assign n48219 = {22'b0, n48218};  // uext
  assign n48220 = shade_lookup_rgb_border[399:390]; // extract
  assign n48221 = {22'b0, n48220};  // uext
  assign n48222 = $signed(n48219) > $signed(n48221);
  assign n48224 = shade_lookup_rgb_border[389:380]; // extract
  assign n48225 = shade_lookup_rgb_border[379:370]; // extract
  assign n48226 = shade_lookup_rgb_border[369:360]; // extract
  assign n48227 = shade_lookup_rgb_border[359:350]; // extract
  assign n48228 = shade_lookup_rgb_border[349:340]; // extract
  assign n48229 = shade_lookup_rgb_border[339:330]; // extract
  assign n48230 = shade_lookup_rgb_border[329:320]; // extract
  assign n48231 = n48222 ? 3'b011 : n48215;
  assign n48232 = {n48224, n48225, n48226, n48227, n48228, n48229, n48230};
  assign n48233 = n48222 ? n48232 : n48217;
  assign n48234 = clip_linear[29:20]; // extract
  assign n48235 = {22'b0, n48234};  // uext
  assign n48236 = shade_lookup_rgb_border[319:310]; // extract
  assign n48237 = {22'b0, n48236};  // uext
  assign n48238 = $signed(n48235) > $signed(n48237);
  assign n48240 = shade_lookup_rgb_border[309:300]; // extract
  assign n48241 = shade_lookup_rgb_border[299:290]; // extract
  assign n48242 = shade_lookup_rgb_border[289:280]; // extract
  assign n48243 = shade_lookup_rgb_border[279:270]; // extract
  assign n48244 = shade_lookup_rgb_border[269:260]; // extract
  assign n48245 = shade_lookup_rgb_border[259:250]; // extract
  assign n48246 = shade_lookup_rgb_border[249:240]; // extract
  assign n48247 = n48238 ? 3'b100 : n48231;
  assign n48248 = {n48240, n48241, n48242, n48243, n48244, n48245, n48246};
  assign n48249 = n48238 ? n48248 : n48233;
  assign n48250 = clip_linear[29:20]; // extract
  assign n48251 = {22'b0, n48250};  // uext
  assign n48252 = shade_lookup_rgb_border[239:230]; // extract
  assign n48253 = {22'b0, n48252};  // uext
  assign n48254 = $signed(n48251) > $signed(n48253);
  assign n48256 = shade_lookup_rgb_border[229:220]; // extract
  assign n48257 = shade_lookup_rgb_border[219:210]; // extract
  assign n48258 = shade_lookup_rgb_border[209:200]; // extract
  assign n48259 = shade_lookup_rgb_border[199:190]; // extract
  assign n48260 = shade_lookup_rgb_border[189:180]; // extract
  assign n48261 = shade_lookup_rgb_border[179:170]; // extract
  assign n48262 = shade_lookup_rgb_border[169:160]; // extract
  assign n48263 = n48254 ? 3'b101 : n48247;
  assign n48264 = {n48256, n48257, n48258, n48259, n48260, n48261, n48262};
  assign n48265 = n48254 ? n48264 : n48249;
  assign n48266 = clip_linear[29:20]; // extract
  assign n48267 = {22'b0, n48266};  // uext
  assign n48268 = shade_lookup_rgb_border[159:150]; // extract
  assign n48269 = {22'b0, n48268};  // uext
  assign n48270 = $signed(n48267) > $signed(n48269);
  assign n48272 = shade_lookup_rgb_border[149:140]; // extract
  assign n48273 = shade_lookup_rgb_border[139:130]; // extract
  assign n48274 = shade_lookup_rgb_border[129:120]; // extract
  assign n48275 = shade_lookup_rgb_border[119:110]; // extract
  assign n48276 = shade_lookup_rgb_border[109:100]; // extract
  assign n48277 = shade_lookup_rgb_border[99:90]; // extract
  assign n48278 = shade_lookup_rgb_border[89:80]; // extract
  assign n48279 = n48270 ? 3'b110 : n48263;
  assign n48280 = {n48272, n48273, n48274, n48275, n48276, n48277, n48278};
  assign n48281 = n48270 ? n48280 : n48265;
  assign n48282 = clip_linear[29:20]; // extract
  assign n48283 = {22'b0, n48282};  // uext
  assign n48284 = shade_lookup_rgb_border[79:70]; // extract
  assign n48285 = {22'b0, n48284};  // uext
  assign n48286 = $signed(n48283) > $signed(n48285);
  assign n48288 = shade_lookup_rgb_border[69:60]; // extract
  assign n48289 = shade_lookup_rgb_border[59:50]; // extract
  assign n48290 = shade_lookup_rgb_border[49:40]; // extract
  assign n48291 = shade_lookup_rgb_border[39:30]; // extract
  assign n48292 = shade_lookup_rgb_border[29:20]; // extract
  assign n48293 = shade_lookup_rgb_border[19:10]; // extract
  assign n48294 = shade_lookup_rgb_border[9:0]; // extract
  assign n48295 = n48286 ? 3'b111 : n48279;
  assign n48296 = {n48288, n48289, n48290, n48291, n48292, n48293, n48294};
  assign n48297 = n48286 ? n48296 : n48281;
  assign n48298 = shade_lookup_rgb_border[629:620]; // extract
  assign n48299 = shade_lookup_rgb_border[619:610]; // extract
  assign n48300 = shade_lookup_rgb_border[609:600]; // extract
  assign n48301 = shade_lookup_rgb_border[599:590]; // extract
  assign n48302 = shade_lookup_rgb_border[589:580]; // extract
  assign n48303 = shade_lookup_rgb_border[579:570]; // extract
  assign n48304 = shade_lookup_rgb_border[569:560]; // extract
  assign n48305 = clip_linear[19:10]; // extract
  assign n48306 = {22'b0, n48305};  // uext
  assign n48307 = shade_lookup_rgb_border[559:550]; // extract
  assign n48308 = {22'b0, n48307};  // uext
  assign n48309 = $signed(n48306) > $signed(n48308);
  assign n48311 = shade_lookup_rgb_border[549:540]; // extract
  assign n48312 = shade_lookup_rgb_border[539:530]; // extract
  assign n48313 = shade_lookup_rgb_border[529:520]; // extract
  assign n48314 = shade_lookup_rgb_border[519:510]; // extract
  assign n48315 = shade_lookup_rgb_border[509:500]; // extract
  assign n48316 = shade_lookup_rgb_border[499:490]; // extract
  assign n48317 = shade_lookup_rgb_border[489:480]; // extract
  assign n48318 = n48309 ? 3'b001 : 3'b000;
  assign n48319 = {n48311, n48312, n48313, n48314, n48315, n48316, n48317};
  assign n48320 = {n48298, n48299, n48300, n48301, n48302, n48303, n48304};
  assign n48321 = n48309 ? n48319 : n48320;
  assign n48322 = clip_linear[19:10]; // extract
  assign n48323 = {22'b0, n48322};  // uext
  assign n48324 = shade_lookup_rgb_border[479:470]; // extract
  assign n48325 = {22'b0, n48324};  // uext
  assign n48326 = $signed(n48323) > $signed(n48325);
  assign n48328 = shade_lookup_rgb_border[469:460]; // extract
  assign n48329 = shade_lookup_rgb_border[459:450]; // extract
  assign n48330 = shade_lookup_rgb_border[449:440]; // extract
  assign n48331 = shade_lookup_rgb_border[439:430]; // extract
  assign n48332 = shade_lookup_rgb_border[429:420]; // extract
  assign n48333 = shade_lookup_rgb_border[419:410]; // extract
  assign n48334 = shade_lookup_rgb_border[409:400]; // extract
  assign n48335 = n48326 ? 3'b010 : n48318;
  assign n48336 = {n48328, n48329, n48330, n48331, n48332, n48333, n48334};
  assign n48337 = n48326 ? n48336 : n48321;
  assign n48338 = clip_linear[19:10]; // extract
  assign n48339 = {22'b0, n48338};  // uext
  assign n48340 = shade_lookup_rgb_border[399:390]; // extract
  assign n48341 = {22'b0, n48340};  // uext
  assign n48342 = $signed(n48339) > $signed(n48341);
  assign n48344 = shade_lookup_rgb_border[389:380]; // extract
  assign n48345 = shade_lookup_rgb_border[379:370]; // extract
  assign n48346 = shade_lookup_rgb_border[369:360]; // extract
  assign n48347 = shade_lookup_rgb_border[359:350]; // extract
  assign n48348 = shade_lookup_rgb_border[349:340]; // extract
  assign n48349 = shade_lookup_rgb_border[339:330]; // extract
  assign n48350 = shade_lookup_rgb_border[329:320]; // extract
  assign n48351 = n48342 ? 3'b011 : n48335;
  assign n48352 = {n48344, n48345, n48346, n48347, n48348, n48349, n48350};
  assign n48353 = n48342 ? n48352 : n48337;
  assign n48354 = clip_linear[19:10]; // extract
  assign n48355 = {22'b0, n48354};  // uext
  assign n48356 = shade_lookup_rgb_border[319:310]; // extract
  assign n48357 = {22'b0, n48356};  // uext
  assign n48358 = $signed(n48355) > $signed(n48357);
  assign n48360 = shade_lookup_rgb_border[309:300]; // extract
  assign n48361 = shade_lookup_rgb_border[299:290]; // extract
  assign n48362 = shade_lookup_rgb_border[289:280]; // extract
  assign n48363 = shade_lookup_rgb_border[279:270]; // extract
  assign n48364 = shade_lookup_rgb_border[269:260]; // extract
  assign n48365 = shade_lookup_rgb_border[259:250]; // extract
  assign n48366 = shade_lookup_rgb_border[249:240]; // extract
  assign n48367 = n48358 ? 3'b100 : n48351;
  assign n48368 = {n48360, n48361, n48362, n48363, n48364, n48365, n48366};
  assign n48369 = n48358 ? n48368 : n48353;
  assign n48370 = clip_linear[19:10]; // extract
  assign n48371 = {22'b0, n48370};  // uext
  assign n48372 = shade_lookup_rgb_border[239:230]; // extract
  assign n48373 = {22'b0, n48372};  // uext
  assign n48374 = $signed(n48371) > $signed(n48373);
  assign n48376 = shade_lookup_rgb_border[229:220]; // extract
  assign n48377 = shade_lookup_rgb_border[219:210]; // extract
  assign n48378 = shade_lookup_rgb_border[209:200]; // extract
  assign n48379 = shade_lookup_rgb_border[199:190]; // extract
  assign n48380 = shade_lookup_rgb_border[189:180]; // extract
  assign n48381 = shade_lookup_rgb_border[179:170]; // extract
  assign n48382 = shade_lookup_rgb_border[169:160]; // extract
  assign n48383 = n48374 ? 3'b101 : n48367;
  assign n48384 = {n48376, n48377, n48378, n48379, n48380, n48381, n48382};
  assign n48385 = n48374 ? n48384 : n48369;
  assign n48386 = clip_linear[19:10]; // extract
  assign n48387 = {22'b0, n48386};  // uext
  assign n48388 = shade_lookup_rgb_border[159:150]; // extract
  assign n48389 = {22'b0, n48388};  // uext
  assign n48390 = $signed(n48387) > $signed(n48389);
  assign n48392 = shade_lookup_rgb_border[149:140]; // extract
  assign n48393 = shade_lookup_rgb_border[139:130]; // extract
  assign n48394 = shade_lookup_rgb_border[129:120]; // extract
  assign n48395 = shade_lookup_rgb_border[119:110]; // extract
  assign n48396 = shade_lookup_rgb_border[109:100]; // extract
  assign n48397 = shade_lookup_rgb_border[99:90]; // extract
  assign n48398 = shade_lookup_rgb_border[89:80]; // extract
  assign n48399 = n48390 ? 3'b110 : n48383;
  assign n48400 = {n48392, n48393, n48394, n48395, n48396, n48397, n48398};
  assign n48401 = n48390 ? n48400 : n48385;
  assign n48402 = clip_linear[19:10]; // extract
  assign n48403 = {22'b0, n48402};  // uext
  assign n48404 = shade_lookup_rgb_border[79:70]; // extract
  assign n48405 = {22'b0, n48404};  // uext
  assign n48406 = $signed(n48403) > $signed(n48405);
  assign n48408 = shade_lookup_rgb_border[69:60]; // extract
  assign n48409 = shade_lookup_rgb_border[59:50]; // extract
  assign n48410 = shade_lookup_rgb_border[49:40]; // extract
  assign n48411 = shade_lookup_rgb_border[39:30]; // extract
  assign n48412 = shade_lookup_rgb_border[29:20]; // extract
  assign n48413 = shade_lookup_rgb_border[19:10]; // extract
  assign n48414 = shade_lookup_rgb_border[9:0]; // extract
  assign n48415 = n48406 ? 3'b111 : n48399;
  assign n48416 = {n48408, n48409, n48410, n48411, n48412, n48413, n48414};
  assign n48417 = n48406 ? n48416 : n48401;
  assign n48418 = shade_lookup_rgb_border[629:620]; // extract
  assign n48419 = shade_lookup_rgb_border[619:610]; // extract
  assign n48420 = shade_lookup_rgb_border[609:600]; // extract
  assign n48421 = shade_lookup_rgb_border[599:590]; // extract
  assign n48422 = shade_lookup_rgb_border[589:580]; // extract
  assign n48423 = shade_lookup_rgb_border[579:570]; // extract
  assign n48424 = shade_lookup_rgb_border[569:560]; // extract
  assign n48425 = clip_linear[9:0]; // extract
  assign n48426 = {22'b0, n48425};  // uext
  assign n48427 = shade_lookup_rgb_border[559:550]; // extract
  assign n48428 = {22'b0, n48427};  // uext
  assign n48429 = $signed(n48426) > $signed(n48428);
  assign n48431 = shade_lookup_rgb_border[549:540]; // extract
  assign n48432 = shade_lookup_rgb_border[539:530]; // extract
  assign n48433 = shade_lookup_rgb_border[529:520]; // extract
  assign n48434 = shade_lookup_rgb_border[519:510]; // extract
  assign n48435 = shade_lookup_rgb_border[509:500]; // extract
  assign n48436 = shade_lookup_rgb_border[499:490]; // extract
  assign n48437 = shade_lookup_rgb_border[489:480]; // extract
  assign n48438 = n48429 ? 3'b001 : 3'b000;
  assign n48439 = {n48431, n48432, n48433, n48434, n48435, n48436, n48437};
  assign n48440 = {n48418, n48419, n48420, n48421, n48422, n48423, n48424};
  assign n48441 = n48429 ? n48439 : n48440;
  assign n48442 = clip_linear[9:0]; // extract
  assign n48443 = {22'b0, n48442};  // uext
  assign n48444 = shade_lookup_rgb_border[479:470]; // extract
  assign n48445 = {22'b0, n48444};  // uext
  assign n48446 = $signed(n48443) > $signed(n48445);
  assign n48448 = shade_lookup_rgb_border[469:460]; // extract
  assign n48449 = shade_lookup_rgb_border[459:450]; // extract
  assign n48450 = shade_lookup_rgb_border[449:440]; // extract
  assign n48451 = shade_lookup_rgb_border[439:430]; // extract
  assign n48452 = shade_lookup_rgb_border[429:420]; // extract
  assign n48453 = shade_lookup_rgb_border[419:410]; // extract
  assign n48454 = shade_lookup_rgb_border[409:400]; // extract
  assign n48455 = n48446 ? 3'b010 : n48438;
  assign n48456 = {n48448, n48449, n48450, n48451, n48452, n48453, n48454};
  assign n48457 = n48446 ? n48456 : n48441;
  assign n48458 = clip_linear[9:0]; // extract
  assign n48459 = {22'b0, n48458};  // uext
  assign n48460 = shade_lookup_rgb_border[399:390]; // extract
  assign n48461 = {22'b0, n48460};  // uext
  assign n48462 = $signed(n48459) > $signed(n48461);
  assign n48464 = shade_lookup_rgb_border[389:380]; // extract
  assign n48465 = shade_lookup_rgb_border[379:370]; // extract
  assign n48466 = shade_lookup_rgb_border[369:360]; // extract
  assign n48467 = shade_lookup_rgb_border[359:350]; // extract
  assign n48468 = shade_lookup_rgb_border[349:340]; // extract
  assign n48469 = shade_lookup_rgb_border[339:330]; // extract
  assign n48470 = shade_lookup_rgb_border[329:320]; // extract
  assign n48471 = n48462 ? 3'b011 : n48455;
  assign n48472 = {n48464, n48465, n48466, n48467, n48468, n48469, n48470};
  assign n48473 = n48462 ? n48472 : n48457;
  assign n48474 = clip_linear[9:0]; // extract
  assign n48475 = {22'b0, n48474};  // uext
  assign n48476 = shade_lookup_rgb_border[319:310]; // extract
  assign n48477 = {22'b0, n48476};  // uext
  assign n48478 = $signed(n48475) > $signed(n48477);
  assign n48480 = shade_lookup_rgb_border[309:300]; // extract
  assign n48481 = shade_lookup_rgb_border[299:290]; // extract
  assign n48482 = shade_lookup_rgb_border[289:280]; // extract
  assign n48483 = shade_lookup_rgb_border[279:270]; // extract
  assign n48484 = shade_lookup_rgb_border[269:260]; // extract
  assign n48485 = shade_lookup_rgb_border[259:250]; // extract
  assign n48486 = shade_lookup_rgb_border[249:240]; // extract
  assign n48487 = n48478 ? 3'b100 : n48471;
  assign n48488 = {n48480, n48481, n48482, n48483, n48484, n48485, n48486};
  assign n48489 = n48478 ? n48488 : n48473;
  assign n48490 = clip_linear[9:0]; // extract
  assign n48491 = {22'b0, n48490};  // uext
  assign n48492 = shade_lookup_rgb_border[239:230]; // extract
  assign n48493 = {22'b0, n48492};  // uext
  assign n48494 = $signed(n48491) > $signed(n48493);
  assign n48496 = shade_lookup_rgb_border[229:220]; // extract
  assign n48497 = shade_lookup_rgb_border[219:210]; // extract
  assign n48498 = shade_lookup_rgb_border[209:200]; // extract
  assign n48499 = shade_lookup_rgb_border[199:190]; // extract
  assign n48500 = shade_lookup_rgb_border[189:180]; // extract
  assign n48501 = shade_lookup_rgb_border[179:170]; // extract
  assign n48502 = shade_lookup_rgb_border[169:160]; // extract
  assign n48503 = n48494 ? 3'b101 : n48487;
  assign n48504 = {n48496, n48497, n48498, n48499, n48500, n48501, n48502};
  assign n48505 = n48494 ? n48504 : n48489;
  assign n48506 = clip_linear[9:0]; // extract
  assign n48507 = {22'b0, n48506};  // uext
  assign n48508 = shade_lookup_rgb_border[159:150]; // extract
  assign n48509 = {22'b0, n48508};  // uext
  assign n48510 = $signed(n48507) > $signed(n48509);
  assign n48512 = shade_lookup_rgb_border[149:140]; // extract
  assign n48513 = shade_lookup_rgb_border[139:130]; // extract
  assign n48514 = shade_lookup_rgb_border[129:120]; // extract
  assign n48515 = shade_lookup_rgb_border[119:110]; // extract
  assign n48516 = shade_lookup_rgb_border[109:100]; // extract
  assign n48517 = shade_lookup_rgb_border[99:90]; // extract
  assign n48518 = shade_lookup_rgb_border[89:80]; // extract
  assign n48519 = n48510 ? 3'b110 : n48503;
  assign n48520 = {n48512, n48513, n48514, n48515, n48516, n48517, n48518};
  assign n48521 = n48510 ? n48520 : n48505;
  assign n48522 = clip_linear[9:0]; // extract
  assign n48523 = {22'b0, n48522};  // uext
  assign n48524 = shade_lookup_rgb_border[79:70]; // extract
  assign n48525 = {22'b0, n48524};  // uext
  assign n48526 = $signed(n48523) > $signed(n48525);
  assign n48528 = shade_lookup_rgb_border[69:60]; // extract
  assign n48529 = shade_lookup_rgb_border[59:50]; // extract
  assign n48530 = shade_lookup_rgb_border[49:40]; // extract
  assign n48531 = shade_lookup_rgb_border[39:30]; // extract
  assign n48532 = shade_lookup_rgb_border[29:20]; // extract
  assign n48533 = shade_lookup_rgb_border[19:10]; // extract
  assign n48534 = shade_lookup_rgb_border[9:0]; // extract
  assign n48535 = n48526 ? 3'b111 : n48519;
  assign n48536 = {n48528, n48529, n48530, n48531, n48532, n48533, n48534};
  assign n48537 = n48526 ? n48536 : n48521;
  assign n48538 = color_upper[8:6]; // extract
  assign n48540 = {n48538, 3'b000};
  assign n48541 = color_upper[5:3]; // extract
  assign n48543 = {n48541, 3'b000};
  assign n48544 = color_upper[2:0]; // extract
  assign n48546 = {n48544, 3'b000};
  assign n48547 = clip_linear_1[29:20]; // extract
  assign n48548 = {22'b0, n48547};  // uext
  assign n48549 = colorlimitnext[209:200]; // extract
  assign n48550 = {22'b0, n48549};  // uext
  assign n48551 = $signed(n48548) > $signed(n48550);
  assign n48553 = n48540[2:0]; // extract
  assign n48554 = n48551 ? 3'b001 : n48553;
  assign n48555 = n48540[5:3]; // extract
  assign n48556 = clip_linear_1[29:20]; // extract
  assign n48557 = {22'b0, n48556};  // uext
  assign n48558 = colorlimitnext[199:190]; // extract
  assign n48559 = {22'b0, n48558};  // uext
  assign n48560 = $signed(n48557) > $signed(n48559);
  assign n48562 = n48560 ? 3'b010 : n48554;
  assign n48563 = clip_linear_1[29:20]; // extract
  assign n48564 = {22'b0, n48563};  // uext
  assign n48565 = colorlimitnext[189:180]; // extract
  assign n48566 = {22'b0, n48565};  // uext
  assign n48567 = $signed(n48564) > $signed(n48566);
  assign n48569 = n48567 ? 3'b011 : n48562;
  assign n48570 = clip_linear_1[29:20]; // extract
  assign n48571 = {22'b0, n48570};  // uext
  assign n48572 = colorlimitnext[179:170]; // extract
  assign n48573 = {22'b0, n48572};  // uext
  assign n48574 = $signed(n48571) > $signed(n48573);
  assign n48576 = n48574 ? 3'b100 : n48569;
  assign n48577 = clip_linear_1[29:20]; // extract
  assign n48578 = {22'b0, n48577};  // uext
  assign n48579 = colorlimitnext[169:160]; // extract
  assign n48580 = {22'b0, n48579};  // uext
  assign n48581 = $signed(n48578) > $signed(n48580);
  assign n48583 = n48581 ? 3'b101 : n48576;
  assign n48584 = clip_linear_1[29:20]; // extract
  assign n48585 = {22'b0, n48584};  // uext
  assign n48586 = colorlimitnext[159:150]; // extract
  assign n48587 = {22'b0, n48586};  // uext
  assign n48588 = $signed(n48585) > $signed(n48587);
  assign n48590 = n48588 ? 3'b110 : n48583;
  assign n48591 = clip_linear_1[29:20]; // extract
  assign n48592 = {22'b0, n48591};  // uext
  assign n48593 = colorlimitnext[149:140]; // extract
  assign n48594 = {22'b0, n48593};  // uext
  assign n48595 = $signed(n48592) > $signed(n48594);
  assign n48597 = n48595 ? 3'b111 : n48590;
  assign n48598 = clip_linear_1[19:10]; // extract
  assign n48599 = {22'b0, n48598};  // uext
  assign n48600 = colorlimitnext[139:130]; // extract
  assign n48601 = {22'b0, n48600};  // uext
  assign n48602 = $signed(n48599) > $signed(n48601);
  assign n48604 = n48543[2:0]; // extract
  assign n48605 = n48602 ? 3'b001 : n48604;
  assign n48606 = n48543[5:3]; // extract
  assign n48607 = clip_linear_1[19:10]; // extract
  assign n48608 = {22'b0, n48607};  // uext
  assign n48609 = colorlimitnext[129:120]; // extract
  assign n48610 = {22'b0, n48609};  // uext
  assign n48611 = $signed(n48608) > $signed(n48610);
  assign n48613 = n48611 ? 3'b010 : n48605;
  assign n48614 = clip_linear_1[19:10]; // extract
  assign n48615 = {22'b0, n48614};  // uext
  assign n48616 = colorlimitnext[119:110]; // extract
  assign n48617 = {22'b0, n48616};  // uext
  assign n48618 = $signed(n48615) > $signed(n48617);
  assign n48620 = n48618 ? 3'b011 : n48613;
  assign n48621 = clip_linear_1[19:10]; // extract
  assign n48622 = {22'b0, n48621};  // uext
  assign n48623 = colorlimitnext[109:100]; // extract
  assign n48624 = {22'b0, n48623};  // uext
  assign n48625 = $signed(n48622) > $signed(n48624);
  assign n48627 = n48625 ? 3'b100 : n48620;
  assign n48628 = clip_linear_1[19:10]; // extract
  assign n48629 = {22'b0, n48628};  // uext
  assign n48630 = colorlimitnext[99:90]; // extract
  assign n48631 = {22'b0, n48630};  // uext
  assign n48632 = $signed(n48629) > $signed(n48631);
  assign n48634 = n48632 ? 3'b101 : n48627;
  assign n48635 = clip_linear_1[19:10]; // extract
  assign n48636 = {22'b0, n48635};  // uext
  assign n48637 = colorlimitnext[89:80]; // extract
  assign n48638 = {22'b0, n48637};  // uext
  assign n48639 = $signed(n48636) > $signed(n48638);
  assign n48641 = n48639 ? 3'b110 : n48634;
  assign n48642 = clip_linear_1[19:10]; // extract
  assign n48643 = {22'b0, n48642};  // uext
  assign n48644 = colorlimitnext[79:70]; // extract
  assign n48645 = {22'b0, n48644};  // uext
  assign n48646 = $signed(n48643) > $signed(n48645);
  assign n48648 = n48646 ? 3'b111 : n48641;
  assign n48649 = clip_linear_1[9:0]; // extract
  assign n48650 = {22'b0, n48649};  // uext
  assign n48651 = colorlimitnext[69:60]; // extract
  assign n48652 = {22'b0, n48651};  // uext
  assign n48653 = $signed(n48650) > $signed(n48652);
  assign n48655 = n48546[2:0]; // extract
  assign n48656 = n48653 ? 3'b001 : n48655;
  assign n48657 = n48546[5:3]; // extract
  assign n48658 = clip_linear_1[9:0]; // extract
  assign n48659 = {22'b0, n48658};  // uext
  assign n48660 = colorlimitnext[59:50]; // extract
  assign n48661 = {22'b0, n48660};  // uext
  assign n48662 = $signed(n48659) > $signed(n48661);
  assign n48664 = n48662 ? 3'b010 : n48656;
  assign n48665 = clip_linear_1[9:0]; // extract
  assign n48666 = {22'b0, n48665};  // uext
  assign n48667 = colorlimitnext[49:40]; // extract
  assign n48668 = {22'b0, n48667};  // uext
  assign n48669 = $signed(n48666) > $signed(n48668);
  assign n48671 = n48669 ? 3'b011 : n48664;
  assign n48672 = clip_linear_1[9:0]; // extract
  assign n48673 = {22'b0, n48672};  // uext
  assign n48674 = colorlimitnext[39:30]; // extract
  assign n48675 = {22'b0, n48674};  // uext
  assign n48676 = $signed(n48673) > $signed(n48675);
  assign n48678 = n48676 ? 3'b100 : n48671;
  assign n48679 = clip_linear_1[9:0]; // extract
  assign n48680 = {22'b0, n48679};  // uext
  assign n48681 = colorlimitnext[29:20]; // extract
  assign n48682 = {22'b0, n48681};  // uext
  assign n48683 = $signed(n48680) > $signed(n48682);
  assign n48685 = n48683 ? 3'b101 : n48678;
  assign n48686 = clip_linear_1[9:0]; // extract
  assign n48687 = {22'b0, n48686};  // uext
  assign n48688 = colorlimitnext[19:10]; // extract
  assign n48689 = {22'b0, n48688};  // uext
  assign n48690 = $signed(n48687) > $signed(n48689);
  assign n48692 = n48690 ? 3'b110 : n48685;
  assign n48693 = clip_linear_1[9:0]; // extract
  assign n48694 = {22'b0, n48693};  // uext
  assign n48695 = colorlimitnext[9:0]; // extract
  assign n48696 = {22'b0, n48695};  // uext
  assign n48697 = $signed(n48694) > $signed(n48696);
  assign n48699 = n48697 ? 3'b111 : n48692;
  assign n48700 = pixel_in_data[14:10]; // extract
  assign n48701 = pixel_in_data[14]; // extract
  assign n48702 = {n48700, n48701};
  assign n48703 = pixel_in_data[9:5]; // extract
  assign n48704 = {n48702, n48703};
  assign n48705 = pixel_in_data[9]; // extract
  assign n48706 = {n48704, n48705};
  assign n48707 = pixel_in_data[4:0]; // extract
  assign n48708 = {n48706, n48707};
  assign n48709 = pixel_in_data[4]; // extract
  assign n48710 = {n48708, n48709};
  assign n48711 = shade_on ? pixel_5_x : pixel_in_x;
  assign n48712 = shade_on ? pixel_5_2x : pixel_in_2x;
  assign n48713 = shade_on ? pixel_5_y : pixel_in_y;
  assign n48714 = shade_on ? pixel_5_addr : pixel_in_addr;
  assign n48715 = {n48555, n48597, n48606, n48648, n48657, n48699};
  assign n48716 = shade_on ? n48715 : n48710;
  assign n48717 = shade_on ? pixel_5_we : pixel_in_we;
  assign n48737 = {n48059, n48064, n48069, n48074, n48079, n48084, n48089, n48094, n48099};
  assign n48744 = {n48110, n48121, n48132};
  assign n48751 = {n48146, n48160, n48174};
  assign n48759 = {n48295, n48415, n48535};
  assign n48761 = {n48297, n48417, n48537};
  always @(posedge clk100)
    n48764 <= n48711;
  always @(posedge clk100)
    n48765 <= n48712;
  always @(posedge clk100)
    n48766 <= n48713;
  always @(posedge clk100)
    n48767 <= n48714;
  always @(posedge clk100)
    n48768 <= n48716;
  always @(posedge clk100)
    n48769 <= n48717;
  initial
    n48769 = 1'b0;
  always @(posedge clk100)
    n48770 <= n47954;
  always @(posedge clk100)
    n48771 <= n47956;
  always @(posedge clk100)
    n48772 <= n47958;
  always @(posedge clk100)
    n48773 <= n47828;
  initial
    n48773 = 1'b0;
  always @(posedge clk100)
    n48774 <= n47960;
  initial
    n48774 = 3'b000;
  always @(posedge clk100)
    n48775 <= n47963;
  initial
    n48775 = 2'b00;
  always @(posedge clk100)
    n48776 <= n47965;
  always @(posedge clk100)
    n48777 <= n47967;
  always @(posedge clk100)
    n48778 <= n47969;
  always @(posedge clk100)
    n48779 <= n47971;
  always @(posedge clk100)
    n48780 <= n47973;
  always @(posedge clk100)
    n48781 <= n47975;
  always @(posedge clk100)
    n48782 <= n47977;
  always @(posedge clk100)
    n48783 <= n47979;
  always @(posedge clk100)
    n48784 <= n47981;
  always @(posedge clk100)
    n48785 <= pixel_in_x;
  always @(posedge clk100)
    n48786 <= pixel_in_2x;
  always @(posedge clk100)
    n48787 <= pixel_in_y;
  always @(posedge clk100)
    n48788 <= pixel_in_addr;
  always @(posedge clk100)
    n48789 <= pixel_in_we;
  initial
    n48789 = 1'b0;
  always @(posedge clk100)
    n48790 <= n49272;
  always @(posedge clk100)
    n48791 <= n49273;
  always @(posedge clk100)
    n48792 <= n49274;
  always @(posedge clk100)
    n48793 <= pixel_1_x;
  always @(posedge clk100)
    n48794 <= pixel_1_2x;
  always @(posedge clk100)
    n48795 <= pixel_1_y;
  always @(posedge clk100)
    n48796 <= pixel_1_addr;
  always @(posedge clk100)
    n48797 <= pixel_1_we;
  initial
    n48797 = 1'b0;
  always @(posedge clk100)
    n48798 <= n48737;
  initial
    n48798 = 189'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  always @(posedge clk100)
    n48799 <= pixel_2_x;
  always @(posedge clk100)
    n48800 <= pixel_2_2x;
  always @(posedge clk100)
    n48801 <= pixel_2_y;
  always @(posedge clk100)
    n48802 <= pixel_2_addr;
  always @(posedge clk100)
    n48803 <= pixel_2_we;
  initial
    n48803 = 1'b0;
  always @(posedge clk100)
    n48804 <= n48744;
  always @(posedge clk100)
    n48805 <= pixel_3_x;
  always @(posedge clk100)
    n48806 <= pixel_3_2x;
  always @(posedge clk100)
    n48807 <= pixel_3_y;
  always @(posedge clk100)
    n48808 <= pixel_3_addr;
  always @(posedge clk100)
    n48809 <= pixel_3_we;
  initial
    n48809 = 1'b0;
  always @(posedge clk100)
    n48810 <= n48751;
  always @(posedge clk100)
    n48811 <= pixel_4_x;
  always @(posedge clk100)
    n48812 <= pixel_4_2x;
  always @(posedge clk100)
    n48813 <= pixel_4_y;
  always @(posedge clk100)
    n48814 <= pixel_4_addr;
  always @(posedge clk100)
    n48815 <= pixel_4_we;
  initial
    n48815 = 1'b0;
  always @(posedge clk100)
    n48816 <= clip_linear;
  always @(posedge clk100)
    n48817 <= n48759;
  always @(posedge clk100)
    n48818 <= n48761;
  reg [9:0] n48819[127:0] ; // memory
  initial begin
    n48819[127] = 10'b1111010011;
    n48819[126] = 10'b1110101000;
    n48819[125] = 10'b1101111100;
    n48819[124] = 10'b1101010001;
    n48819[123] = 10'b1100100111;
    n48819[122] = 10'b1011111110;
    n48819[121] = 10'b1011010101;
    n48819[120] = 10'b1010101101;
    n48819[119] = 10'b1010000101;
    n48819[118] = 10'b1001011110;
    n48819[117] = 10'b1000111000;
    n48819[116] = 10'b1000010010;
    n48819[115] = 10'b0111101110;
    n48819[114] = 10'b0111001010;
    n48819[113] = 10'b0110100110;
    n48819[112] = 10'b0110000100;
    n48819[111] = 10'b0101100011;
    n48819[110] = 10'b0101000010;
    n48819[109] = 10'b0100100010;
    n48819[108] = 10'b0100000011;
    n48819[107] = 10'b0011100110;
    n48819[106] = 10'b0011001001;
    n48819[105] = 10'b0010101101;
    n48819[104] = 10'b0010010011;
    n48819[103] = 10'b0001111010;
    n48819[102] = 10'b0001100010;
    n48819[101] = 10'b0001001100;
    n48819[100] = 10'b0000111000;
    n48819[99] = 10'b0000100101;
    n48819[98] = 10'b0000010101;
    n48819[97] = 10'b0000001000;
    n48819[96] = 10'b0000000000;
    n48819[95] = 10'b1111001101;
    n48819[94] = 10'b1110011100;
    n48819[93] = 10'b1101101011;
    n48819[92] = 10'b1100111011;
    n48819[91] = 10'b1100001100;
    n48819[90] = 10'b1011011111;
    n48819[89] = 10'b1010110010;
    n48819[88] = 10'b1010000110;
    n48819[87] = 10'b1001011100;
    n48819[86] = 10'b1000110010;
    n48819[85] = 10'b1000001010;
    n48819[84] = 10'b0111100011;
    n48819[83] = 10'b0110111101;
    n48819[82] = 10'b0110011000;
    n48819[81] = 10'b0101110100;
    n48819[80] = 10'b0101010010;
    n48819[79] = 10'b0100110001;
    n48819[78] = 10'b0100010001;
    n48819[77] = 10'b0011110010;
    n48819[76] = 10'b0011010101;
    n48819[75] = 10'b0010111001;
    n48819[74] = 10'b0010011111;
    n48819[73] = 10'b0010000111;
    n48819[72] = 10'b0001101111;
    n48819[71] = 10'b0001011010;
    n48819[70] = 10'b0001000110;
    n48819[69] = 10'b0000110101;
    n48819[68] = 10'b0000100101;
    n48819[67] = 10'b0000010111;
    n48819[66] = 10'b0000001100;
    n48819[65] = 10'b0000000100;
    n48819[64] = 10'b0000000000;
    n48819[63] = 10'b1111001101;
    n48819[62] = 10'b1110011100;
    n48819[61] = 10'b1101101011;
    n48819[60] = 10'b1100111011;
    n48819[59] = 10'b1100001100;
    n48819[58] = 10'b1011011111;
    n48819[57] = 10'b1010110010;
    n48819[56] = 10'b1010000110;
    n48819[55] = 10'b1001011100;
    n48819[54] = 10'b1000110010;
    n48819[53] = 10'b1000001010;
    n48819[52] = 10'b0111100011;
    n48819[51] = 10'b0110111101;
    n48819[50] = 10'b0110011000;
    n48819[49] = 10'b0101110100;
    n48819[48] = 10'b0101010010;
    n48819[47] = 10'b0100110001;
    n48819[46] = 10'b0100010001;
    n48819[45] = 10'b0011110010;
    n48819[44] = 10'b0011010101;
    n48819[43] = 10'b0010111001;
    n48819[42] = 10'b0010011111;
    n48819[41] = 10'b0010000111;
    n48819[40] = 10'b0001101111;
    n48819[39] = 10'b0001011010;
    n48819[38] = 10'b0001000110;
    n48819[37] = 10'b0000110101;
    n48819[36] = 10'b0000100101;
    n48819[35] = 10'b0000010111;
    n48819[34] = 10'b0000001100;
    n48819[33] = 10'b0000000100;
    n48819[32] = 10'b0000000000;
    n48819[31] = 10'b1110111011;
    n48819[30] = 10'b1101111000;
    n48819[29] = 10'b1100111001;
    n48819[28] = 10'b1011111011;
    n48819[27] = 10'b1011000001;
    n48819[26] = 10'b1010001001;
    n48819[25] = 10'b1001010011;
    n48819[24] = 10'b1000100000;
    n48819[23] = 10'b0111101111;
    n48819[22] = 10'b0111000001;
    n48819[21] = 10'b0110010101;
    n48819[20] = 10'b0101101100;
    n48819[19] = 10'b0101000101;
    n48819[18] = 10'b0100100001;
    n48819[17] = 10'b0011111111;
    n48819[16] = 10'b0011011111;
    n48819[15] = 10'b0011000001;
    n48819[14] = 10'b0010100110;
    n48819[13] = 10'b0010001101;
    n48819[12] = 10'b0001110110;
    n48819[11] = 10'b0001100010;
    n48819[10] = 10'b0001001111;
    n48819[9] = 10'b0000111111;
    n48819[8] = 10'b0000110001;
    n48819[7] = 10'b0000100100;
    n48819[6] = 10'b0000011010;
    n48819[5] = 10'b0000010001;
    n48819[4] = 10'b0000001011;
    n48819[3] = 10'b0000000110;
    n48819[2] = 10'b0000000010;
    n48819[1] = 10'b0000000001;
    n48819[0] = 10'b0000000000;
    end
  assign n48821 = n48819[linear_address];
  reg [10:0] n48822[35:0] ; // memory
  initial begin
    n48822[35] = 11'b01010111000;
    n48822[34] = 11'b00011110110;
    n48822[33] = 11'b00001010010;
    n48822[32] = 11'b00011110110;
    n48822[31] = 11'b01010111000;
    n48822[30] = 11'b00001010010;
    n48822[29] = 11'b00000000000;
    n48822[28] = 11'b00100001010;
    n48822[27] = 11'b01011110110;
    n48822[26] = 11'b01100001111;
    n48822[25] = 11'b00010000110;
    n48822[24] = 11'b00001101011;
    n48822[23] = 11'b00011111011;
    n48822[22] = 11'b01010011010;
    n48822[21] = 11'b00001101011;
    n48822[20] = 11'b11111100001;
    n48822[19] = 11'b00011001101;
    n48822[18] = 11'b01101010010;
    n48822[17] = 11'b01100000101;
    n48822[16] = 11'b00001010111;
    n48822[15] = 11'b00010100100;
    n48822[14] = 11'b00011101100;
    n48822[13] = 11'b01010111000;
    n48822[12] = 11'b00001011100;
    n48822[11] = 11'b11111110001;
    n48822[10] = 11'b00010101110;
    n48822[9] = 11'b01101100001;
    n48822[8] = 11'b01100000101;
    n48822[7] = 11'b00001010111;
    n48822[6] = 11'b00010100100;
    n48822[5] = 11'b00011101100;
    n48822[4] = 11'b01010111000;
    n48822[3] = 11'b00001011100;
    n48822[2] = 11'b11111110001;
    n48822[1] = 11'b00010101110;
    n48822[0] = 11'b01101100001;
    end
  assign n48824 = n48822[mult_address];
  reg [9:0] n48825[255:0] ; // memory
  initial begin
    n48825[255] = 10'b1111101010;
    n48825[254] = 10'b1111010011;
    n48825[253] = 10'b1110111101;
    n48825[252] = 10'b1110101000;
    n48825[251] = 10'b1110010010;
    n48825[250] = 10'b1101111100;
    n48825[249] = 10'b1101100111;
    n48825[248] = 10'b1101010001;
    n48825[247] = 10'b1100111100;
    n48825[246] = 10'b1100100111;
    n48825[245] = 10'b1100010010;
    n48825[244] = 10'b1011111110;
    n48825[243] = 10'b1011101001;
    n48825[242] = 10'b1011010101;
    n48825[241] = 10'b1011000001;
    n48825[240] = 10'b1010101101;
    n48825[239] = 10'b1010011001;
    n48825[238] = 10'b1010000101;
    n48825[237] = 10'b1001110001;
    n48825[236] = 10'b1001011110;
    n48825[235] = 10'b1001001011;
    n48825[234] = 10'b1000111000;
    n48825[233] = 10'b1000100101;
    n48825[232] = 10'b1000010010;
    n48825[231] = 10'b1000000000;
    n48825[230] = 10'b0111101110;
    n48825[229] = 10'b0111011011;
    n48825[228] = 10'b0111001010;
    n48825[227] = 10'b0110111000;
    n48825[226] = 10'b0110100110;
    n48825[225] = 10'b0110010101;
    n48825[224] = 10'b0110000100;
    n48825[223] = 10'b0101110011;
    n48825[222] = 10'b0101100011;
    n48825[221] = 10'b0101010010;
    n48825[220] = 10'b0101000010;
    n48825[219] = 10'b0100110010;
    n48825[218] = 10'b0100100010;
    n48825[217] = 10'b0100010011;
    n48825[216] = 10'b0100000011;
    n48825[215] = 10'b0011110100;
    n48825[214] = 10'b0011100110;
    n48825[213] = 10'b0011010111;
    n48825[212] = 10'b0011001001;
    n48825[211] = 10'b0010111011;
    n48825[210] = 10'b0010101101;
    n48825[209] = 10'b0010100000;
    n48825[208] = 10'b0010010011;
    n48825[207] = 10'b0010000110;
    n48825[206] = 10'b0001111010;
    n48825[205] = 10'b0001101110;
    n48825[204] = 10'b0001100010;
    n48825[203] = 10'b0001010111;
    n48825[202] = 10'b0001001100;
    n48825[201] = 10'b0001000010;
    n48825[200] = 10'b0000111000;
    n48825[199] = 10'b0000101110;
    n48825[198] = 10'b0000100101;
    n48825[197] = 10'b0000011101;
    n48825[196] = 10'b0000010101;
    n48825[195] = 10'b0000001110;
    n48825[194] = 10'b0000001000;
    n48825[193] = 10'b0000000011;
    n48825[192] = 10'b0000000000;
    n48825[191] = 10'b1111100111;
    n48825[190] = 10'b1111001101;
    n48825[189] = 10'b1110110100;
    n48825[188] = 10'b1110011100;
    n48825[187] = 10'b1110000011;
    n48825[186] = 10'b1101101011;
    n48825[185] = 10'b1101010011;
    n48825[184] = 10'b1100111011;
    n48825[183] = 10'b1100100100;
    n48825[182] = 10'b1100001100;
    n48825[181] = 10'b1011110101;
    n48825[180] = 10'b1011011111;
    n48825[179] = 10'b1011001000;
    n48825[178] = 10'b1010110010;
    n48825[177] = 10'b1010011100;
    n48825[176] = 10'b1010000110;
    n48825[175] = 10'b1001110001;
    n48825[174] = 10'b1001011100;
    n48825[173] = 10'b1001000111;
    n48825[172] = 10'b1000110010;
    n48825[171] = 10'b1000011110;
    n48825[170] = 10'b1000001010;
    n48825[169] = 10'b0111110110;
    n48825[168] = 10'b0111100011;
    n48825[167] = 10'b0111010000;
    n48825[166] = 10'b0110111101;
    n48825[165] = 10'b0110101010;
    n48825[164] = 10'b0110011000;
    n48825[163] = 10'b0110000110;
    n48825[162] = 10'b0101110100;
    n48825[161] = 10'b0101100011;
    n48825[160] = 10'b0101010010;
    n48825[159] = 10'b0101000001;
    n48825[158] = 10'b0100110001;
    n48825[157] = 10'b0100100001;
    n48825[156] = 10'b0100010001;
    n48825[155] = 10'b0100000001;
    n48825[154] = 10'b0011110010;
    n48825[153] = 10'b0011100100;
    n48825[152] = 10'b0011010101;
    n48825[151] = 10'b0011000111;
    n48825[150] = 10'b0010111001;
    n48825[149] = 10'b0010101100;
    n48825[148] = 10'b0010011111;
    n48825[147] = 10'b0010010011;
    n48825[146] = 10'b0010000111;
    n48825[145] = 10'b0001111011;
    n48825[144] = 10'b0001101111;
    n48825[143] = 10'b0001100100;
    n48825[142] = 10'b0001011010;
    n48825[141] = 10'b0001010000;
    n48825[140] = 10'b0001000110;
    n48825[139] = 10'b0000111101;
    n48825[138] = 10'b0000110101;
    n48825[137] = 10'b0000101100;
    n48825[136] = 10'b0000100101;
    n48825[135] = 10'b0000011110;
    n48825[134] = 10'b0000010111;
    n48825[133] = 10'b0000010001;
    n48825[132] = 10'b0000001100;
    n48825[131] = 10'b0000001000;
    n48825[130] = 10'b0000000100;
    n48825[129] = 10'b0000000001;
    n48825[128] = 10'b0000000000;
    n48825[127] = 10'b1111100111;
    n48825[126] = 10'b1111001101;
    n48825[125] = 10'b1110110100;
    n48825[124] = 10'b1110011100;
    n48825[123] = 10'b1110000011;
    n48825[122] = 10'b1101101011;
    n48825[121] = 10'b1101010011;
    n48825[120] = 10'b1100111011;
    n48825[119] = 10'b1100100100;
    n48825[118] = 10'b1100001100;
    n48825[117] = 10'b1011110101;
    n48825[116] = 10'b1011011111;
    n48825[115] = 10'b1011001000;
    n48825[114] = 10'b1010110010;
    n48825[113] = 10'b1010011100;
    n48825[112] = 10'b1010000110;
    n48825[111] = 10'b1001110001;
    n48825[110] = 10'b1001011100;
    n48825[109] = 10'b1001000111;
    n48825[108] = 10'b1000110010;
    n48825[107] = 10'b1000011110;
    n48825[106] = 10'b1000001010;
    n48825[105] = 10'b0111110110;
    n48825[104] = 10'b0111100011;
    n48825[103] = 10'b0111010000;
    n48825[102] = 10'b0110111101;
    n48825[101] = 10'b0110101010;
    n48825[100] = 10'b0110011000;
    n48825[99] = 10'b0110000110;
    n48825[98] = 10'b0101110100;
    n48825[97] = 10'b0101100011;
    n48825[96] = 10'b0101010010;
    n48825[95] = 10'b0101000001;
    n48825[94] = 10'b0100110001;
    n48825[93] = 10'b0100100001;
    n48825[92] = 10'b0100010001;
    n48825[91] = 10'b0100000001;
    n48825[90] = 10'b0011110010;
    n48825[89] = 10'b0011100100;
    n48825[88] = 10'b0011010101;
    n48825[87] = 10'b0011000111;
    n48825[86] = 10'b0010111001;
    n48825[85] = 10'b0010101100;
    n48825[84] = 10'b0010011111;
    n48825[83] = 10'b0010010011;
    n48825[82] = 10'b0010000111;
    n48825[81] = 10'b0001111011;
    n48825[80] = 10'b0001101111;
    n48825[79] = 10'b0001100100;
    n48825[78] = 10'b0001011010;
    n48825[77] = 10'b0001010000;
    n48825[76] = 10'b0001000110;
    n48825[75] = 10'b0000111101;
    n48825[74] = 10'b0000110101;
    n48825[73] = 10'b0000101100;
    n48825[72] = 10'b0000100101;
    n48825[71] = 10'b0000011110;
    n48825[70] = 10'b0000010111;
    n48825[69] = 10'b0000010001;
    n48825[68] = 10'b0000001100;
    n48825[67] = 10'b0000001000;
    n48825[66] = 10'b0000000100;
    n48825[65] = 10'b0000000001;
    n48825[64] = 10'b0000000000;
    n48825[63] = 10'b1111011101;
    n48825[62] = 10'b1110111011;
    n48825[61] = 10'b1110011001;
    n48825[60] = 10'b1101111000;
    n48825[59] = 10'b1101011000;
    n48825[58] = 10'b1100111001;
    n48825[57] = 10'b1100011010;
    n48825[56] = 10'b1011111011;
    n48825[55] = 10'b1011011110;
    n48825[54] = 10'b1011000001;
    n48825[53] = 10'b1010100100;
    n48825[52] = 10'b1010001001;
    n48825[51] = 10'b1001101101;
    n48825[50] = 10'b1001010011;
    n48825[49] = 10'b1000111001;
    n48825[48] = 10'b1000100000;
    n48825[47] = 10'b1000000111;
    n48825[46] = 10'b0111101111;
    n48825[45] = 10'b0111011000;
    n48825[44] = 10'b0111000001;
    n48825[43] = 10'b0110101011;
    n48825[42] = 10'b0110010101;
    n48825[41] = 10'b0110000000;
    n48825[40] = 10'b0101101100;
    n48825[39] = 10'b0101011000;
    n48825[38] = 10'b0101000101;
    n48825[37] = 10'b0100110011;
    n48825[36] = 10'b0100100001;
    n48825[35] = 10'b0100001111;
    n48825[34] = 10'b0011111111;
    n48825[33] = 10'b0011101110;
    n48825[32] = 10'b0011011111;
    n48825[31] = 10'b0011010000;
    n48825[30] = 10'b0011000001;
    n48825[29] = 10'b0010110011;
    n48825[28] = 10'b0010100110;
    n48825[27] = 10'b0010011001;
    n48825[26] = 10'b0010001101;
    n48825[25] = 10'b0010000001;
    n48825[24] = 10'b0001110110;
    n48825[23] = 10'b0001101100;
    n48825[22] = 10'b0001100010;
    n48825[21] = 10'b0001011000;
    n48825[20] = 10'b0001001111;
    n48825[19] = 10'b0001000111;
    n48825[18] = 10'b0000111111;
    n48825[17] = 10'b0000110111;
    n48825[16] = 10'b0000110001;
    n48825[15] = 10'b0000101010;
    n48825[14] = 10'b0000100100;
    n48825[13] = 10'b0000011111;
    n48825[12] = 10'b0000011010;
    n48825[11] = 10'b0000010101;
    n48825[10] = 10'b0000010001;
    n48825[9] = 10'b0000001110;
    n48825[8] = 10'b0000001011;
    n48825[7] = 10'b0000001000;
    n48825[6] = 10'b0000000110;
    n48825[5] = 10'b0000000101;
    n48825[4] = 10'b0000000100;
    n48825[3] = 10'b0000000011;
    n48825[2] = 10'b0000000010;
    n48825[1] = 10'b0000000001;
    n48825[0] = 10'b0000000000;
    end
  assign n48827 = n48825[rgb_address];
  assign n48828 = n47893[4]; // extract
  assign n48829 = ~n48828;
  assign n48830 = n47893[3]; // extract
  assign n48831 = ~n48830;
  assign n48832 = n48829 & n48831;
  assign n48833 = n48829 & n48830;
  assign n48834 = n48828 & n48831;
  assign n48835 = n48828 & n48830;
  assign n48836 = n47893[2]; // extract
  assign n48837 = ~n48836;
  assign n48838 = n48832 & n48837;
  assign n48839 = n48832 & n48836;
  assign n48840 = n48833 & n48837;
  assign n48841 = n48833 & n48836;
  assign n48842 = n48834 & n48837;
  assign n48843 = n48834 & n48836;
  assign n48844 = n48835 & n48837;
  assign n48845 = n48835 & n48836;
  assign n48846 = n47893[1]; // extract
  assign n48847 = ~n48846;
  assign n48848 = n48838 & n48847;
  assign n48849 = n48838 & n48846;
  assign n48850 = n48839 & n48847;
  assign n48851 = n48839 & n48846;
  assign n48852 = n48840 & n48847;
  assign n48853 = n48840 & n48846;
  assign n48854 = n48841 & n48847;
  assign n48855 = n48841 & n48846;
  assign n48856 = n48842 & n48847;
  assign n48857 = n48842 & n48846;
  assign n48858 = n48843 & n48847;
  assign n48859 = n48843 & n48846;
  assign n48860 = n48844 & n48847;
  assign n48861 = n48844 & n48846;
  assign n48862 = n48845 & n48847;
  assign n48863 = n48845 & n48846;
  assign n48864 = n47893[0]; // extract
  assign n48865 = ~n48864;
  assign n48866 = n48848 & n48865;
  assign n48867 = n48848 & n48864;
  assign n48868 = n48849 & n48865;
  assign n48869 = n48849 & n48864;
  assign n48870 = n48850 & n48865;
  assign n48871 = n48850 & n48864;
  assign n48872 = n48851 & n48865;
  assign n48873 = n48851 & n48864;
  assign n48874 = n48852 & n48865;
  assign n48875 = n48852 & n48864;
  assign n48876 = n48853 & n48865;
  assign n48877 = n48853 & n48864;
  assign n48878 = n48854 & n48865;
  assign n48879 = n48854 & n48864;
  assign n48880 = n48855 & n48865;
  assign n48881 = n48855 & n48864;
  assign n48882 = n48856 & n48865;
  assign n48883 = n48856 & n48864;
  assign n48884 = n48857 & n48865;
  assign n48885 = n48857 & n48864;
  assign n48886 = n48858 & n48865;
  assign n48887 = n48858 & n48864;
  assign n48888 = n48859 & n48865;
  assign n48889 = n48859 & n48864;
  assign n48890 = n48860 & n48865;
  assign n48891 = n48860 & n48864;
  assign n48892 = n48861 & n48865;
  assign n48893 = n48861 & n48864;
  assign n48894 = n48862 & n48865;
  assign n48895 = n48862 & n48864;
  assign n48896 = n48863 & n48865;
  assign n48897 = n48863 & n48864;
  assign n48898 = shade_lookup_linear[9:0]; // extract
  assign n48899 = n48866 ? linear_value : n48898;
  assign n48900 = shade_lookup_linear[19:10]; // extract
  assign n48901 = n48867 ? linear_value : n48900;
  assign n48902 = shade_lookup_linear[29:20]; // extract
  assign n48903 = n48868 ? linear_value : n48902;
  assign n48904 = shade_lookup_linear[39:30]; // extract
  assign n48905 = n48869 ? linear_value : n48904;
  assign n48906 = shade_lookup_linear[49:40]; // extract
  assign n48907 = n48870 ? linear_value : n48906;
  assign n48908 = shade_lookup_linear[59:50]; // extract
  assign n48909 = n48871 ? linear_value : n48908;
  assign n48910 = shade_lookup_linear[69:60]; // extract
  assign n48911 = n48872 ? linear_value : n48910;
  assign n48912 = shade_lookup_linear[79:70]; // extract
  assign n48913 = n48873 ? linear_value : n48912;
  assign n48914 = shade_lookup_linear[89:80]; // extract
  assign n48915 = n48874 ? linear_value : n48914;
  assign n48916 = shade_lookup_linear[99:90]; // extract
  assign n48917 = n48875 ? linear_value : n48916;
  assign n48918 = shade_lookup_linear[109:100]; // extract
  assign n48919 = n48876 ? linear_value : n48918;
  assign n48920 = shade_lookup_linear[119:110]; // extract
  assign n48921 = n48877 ? linear_value : n48920;
  assign n48922 = shade_lookup_linear[129:120]; // extract
  assign n48923 = n48878 ? linear_value : n48922;
  assign n48924 = shade_lookup_linear[139:130]; // extract
  assign n48925 = n48879 ? linear_value : n48924;
  assign n48926 = shade_lookup_linear[149:140]; // extract
  assign n48927 = n48880 ? linear_value : n48926;
  assign n48928 = shade_lookup_linear[159:150]; // extract
  assign n48929 = n48881 ? linear_value : n48928;
  assign n48930 = shade_lookup_linear[169:160]; // extract
  assign n48931 = n48882 ? linear_value : n48930;
  assign n48932 = shade_lookup_linear[179:170]; // extract
  assign n48933 = n48883 ? linear_value : n48932;
  assign n48934 = shade_lookup_linear[189:180]; // extract
  assign n48935 = n48884 ? linear_value : n48934;
  assign n48936 = shade_lookup_linear[199:190]; // extract
  assign n48937 = n48885 ? linear_value : n48936;
  assign n48938 = shade_lookup_linear[209:200]; // extract
  assign n48939 = n48886 ? linear_value : n48938;
  assign n48940 = shade_lookup_linear[219:210]; // extract
  assign n48941 = n48887 ? linear_value : n48940;
  assign n48942 = shade_lookup_linear[229:220]; // extract
  assign n48943 = n48888 ? linear_value : n48942;
  assign n48944 = shade_lookup_linear[239:230]; // extract
  assign n48945 = n48889 ? linear_value : n48944;
  assign n48946 = shade_lookup_linear[249:240]; // extract
  assign n48947 = n48890 ? linear_value : n48946;
  assign n48948 = shade_lookup_linear[259:250]; // extract
  assign n48949 = n48891 ? linear_value : n48948;
  assign n48950 = shade_lookup_linear[269:260]; // extract
  assign n48951 = n48892 ? linear_value : n48950;
  assign n48952 = shade_lookup_linear[279:270]; // extract
  assign n48953 = n48893 ? linear_value : n48952;
  assign n48954 = shade_lookup_linear[289:280]; // extract
  assign n48955 = n48894 ? linear_value : n48954;
  assign n48956 = shade_lookup_linear[299:290]; // extract
  assign n48957 = n48895 ? linear_value : n48956;
  assign n48958 = shade_lookup_linear[309:300]; // extract
  assign n48959 = n48896 ? linear_value : n48958;
  assign n48960 = shade_lookup_linear[319:310]; // extract
  assign n48961 = n48897 ? linear_value : n48960;
  assign n48962 = {n48961, n48959, n48957, n48955, n48953, n48951, n48949, n48947, n48945, n48943, n48941, n48939, n48937, n48935, n48933, n48931, n48929, n48927, n48925, n48923, n48921, n48919, n48917, n48915, n48913, n48911, n48909, n48907, n48905, n48903, n48901, n48899};
  assign n48963 = n47897[3]; // extract
  assign n48964 = ~n48963;
  assign n48965 = n47897[2]; // extract
  assign n48966 = ~n48965;
  assign n48967 = n48964 & n48966;
  assign n48968 = n48964 & n48965;
  assign n48969 = n48963 & n48966;
  assign n48970 = n47897[1]; // extract
  assign n48971 = ~n48970;
  assign n48972 = n48967 & n48971;
  assign n48973 = n48967 & n48970;
  assign n48974 = n48968 & n48971;
  assign n48975 = n48968 & n48970;
  assign n48976 = n48969 & n48971;
  assign n48977 = n47897[0]; // extract
  assign n48978 = ~n48977;
  assign n48979 = n48972 & n48978;
  assign n48980 = n48972 & n48977;
  assign n48981 = n48973 & n48978;
  assign n48982 = n48973 & n48977;
  assign n48983 = n48974 & n48978;
  assign n48984 = n48974 & n48977;
  assign n48985 = n48975 & n48978;
  assign n48986 = n48975 & n48977;
  assign n48987 = n48976 & n48978;
  assign n48988 = shade_mult[10:0]; // extract
  assign n48989 = n48979 ? mult_value : n48988;
  assign n48990 = shade_mult[21:11]; // extract
  assign n48991 = n48980 ? mult_value : n48990;
  assign n48992 = shade_mult[32:22]; // extract
  assign n48993 = n48981 ? mult_value : n48992;
  assign n48994 = shade_mult[43:33]; // extract
  assign n48995 = n48982 ? mult_value : n48994;
  assign n48996 = shade_mult[54:44]; // extract
  assign n48997 = n48983 ? mult_value : n48996;
  assign n48998 = shade_mult[65:55]; // extract
  assign n48999 = n48984 ? mult_value : n48998;
  assign n49000 = shade_mult[76:66]; // extract
  assign n49001 = n48985 ? mult_value : n49000;
  assign n49002 = shade_mult[87:77]; // extract
  assign n49003 = n48986 ? mult_value : n49002;
  assign n49004 = shade_mult[98:88]; // extract
  assign n49005 = n48987 ? mult_value : n49004;
  assign n49006 = {n49005, n49003, n49001, n48999, n48997, n48995, n48993, n48991, n48989};
  assign n49007 = n47901[5]; // extract
  assign n49008 = ~n49007;
  assign n49009 = n47901[4]; // extract
  assign n49010 = ~n49009;
  assign n49011 = n49008 & n49010;
  assign n49012 = n49008 & n49009;
  assign n49013 = n49007 & n49010;
  assign n49014 = n49007 & n49009;
  assign n49015 = n47901[3]; // extract
  assign n49016 = ~n49015;
  assign n49017 = n49011 & n49016;
  assign n49018 = n49011 & n49015;
  assign n49019 = n49012 & n49016;
  assign n49020 = n49012 & n49015;
  assign n49021 = n49013 & n49016;
  assign n49022 = n49013 & n49015;
  assign n49023 = n49014 & n49016;
  assign n49024 = n49014 & n49015;
  assign n49025 = n47901[2]; // extract
  assign n49026 = ~n49025;
  assign n49027 = n49017 & n49026;
  assign n49028 = n49017 & n49025;
  assign n49029 = n49018 & n49026;
  assign n49030 = n49018 & n49025;
  assign n49031 = n49019 & n49026;
  assign n49032 = n49019 & n49025;
  assign n49033 = n49020 & n49026;
  assign n49034 = n49020 & n49025;
  assign n49035 = n49021 & n49026;
  assign n49036 = n49021 & n49025;
  assign n49037 = n49022 & n49026;
  assign n49038 = n49022 & n49025;
  assign n49039 = n49023 & n49026;
  assign n49040 = n49023 & n49025;
  assign n49041 = n49024 & n49026;
  assign n49042 = n49024 & n49025;
  assign n49043 = n47901[1]; // extract
  assign n49044 = ~n49043;
  assign n49045 = n49027 & n49044;
  assign n49046 = n49027 & n49043;
  assign n49047 = n49028 & n49044;
  assign n49048 = n49028 & n49043;
  assign n49049 = n49029 & n49044;
  assign n49050 = n49029 & n49043;
  assign n49051 = n49030 & n49044;
  assign n49052 = n49030 & n49043;
  assign n49053 = n49031 & n49044;
  assign n49054 = n49031 & n49043;
  assign n49055 = n49032 & n49044;
  assign n49056 = n49032 & n49043;
  assign n49057 = n49033 & n49044;
  assign n49058 = n49033 & n49043;
  assign n49059 = n49034 & n49044;
  assign n49060 = n49034 & n49043;
  assign n49061 = n49035 & n49044;
  assign n49062 = n49035 & n49043;
  assign n49063 = n49036 & n49044;
  assign n49064 = n49036 & n49043;
  assign n49065 = n49037 & n49044;
  assign n49066 = n49037 & n49043;
  assign n49067 = n49038 & n49044;
  assign n49068 = n49038 & n49043;
  assign n49069 = n49039 & n49044;
  assign n49070 = n49039 & n49043;
  assign n49071 = n49040 & n49044;
  assign n49072 = n49040 & n49043;
  assign n49073 = n49041 & n49044;
  assign n49074 = n49041 & n49043;
  assign n49075 = n49042 & n49044;
  assign n49076 = n49042 & n49043;
  assign n49077 = n47901[0]; // extract
  assign n49078 = ~n49077;
  assign n49079 = n49045 & n49078;
  assign n49080 = n49045 & n49077;
  assign n49081 = n49046 & n49078;
  assign n49082 = n49046 & n49077;
  assign n49083 = n49047 & n49078;
  assign n49084 = n49047 & n49077;
  assign n49085 = n49048 & n49078;
  assign n49086 = n49048 & n49077;
  assign n49087 = n49049 & n49078;
  assign n49088 = n49049 & n49077;
  assign n49089 = n49050 & n49078;
  assign n49090 = n49050 & n49077;
  assign n49091 = n49051 & n49078;
  assign n49092 = n49051 & n49077;
  assign n49093 = n49052 & n49078;
  assign n49094 = n49052 & n49077;
  assign n49095 = n49053 & n49078;
  assign n49096 = n49053 & n49077;
  assign n49097 = n49054 & n49078;
  assign n49098 = n49054 & n49077;
  assign n49099 = n49055 & n49078;
  assign n49100 = n49055 & n49077;
  assign n49101 = n49056 & n49078;
  assign n49102 = n49056 & n49077;
  assign n49103 = n49057 & n49078;
  assign n49104 = n49057 & n49077;
  assign n49105 = n49058 & n49078;
  assign n49106 = n49058 & n49077;
  assign n49107 = n49059 & n49078;
  assign n49108 = n49059 & n49077;
  assign n49109 = n49060 & n49078;
  assign n49110 = n49060 & n49077;
  assign n49111 = n49061 & n49078;
  assign n49112 = n49061 & n49077;
  assign n49113 = n49062 & n49078;
  assign n49114 = n49062 & n49077;
  assign n49115 = n49063 & n49078;
  assign n49116 = n49063 & n49077;
  assign n49117 = n49064 & n49078;
  assign n49118 = n49064 & n49077;
  assign n49119 = n49065 & n49078;
  assign n49120 = n49065 & n49077;
  assign n49121 = n49066 & n49078;
  assign n49122 = n49066 & n49077;
  assign n49123 = n49067 & n49078;
  assign n49124 = n49067 & n49077;
  assign n49125 = n49068 & n49078;
  assign n49126 = n49068 & n49077;
  assign n49127 = n49069 & n49078;
  assign n49128 = n49069 & n49077;
  assign n49129 = n49070 & n49078;
  assign n49130 = n49070 & n49077;
  assign n49131 = n49071 & n49078;
  assign n49132 = n49071 & n49077;
  assign n49133 = n49072 & n49078;
  assign n49134 = n49072 & n49077;
  assign n49135 = n49073 & n49078;
  assign n49136 = n49073 & n49077;
  assign n49137 = n49074 & n49078;
  assign n49138 = n49074 & n49077;
  assign n49139 = n49075 & n49078;
  assign n49140 = n49075 & n49077;
  assign n49141 = n49076 & n49078;
  assign n49142 = n49076 & n49077;
  assign n49143 = shade_lookup_rgb_border[9:0]; // extract
  assign n49144 = n49079 ? rgb_value : n49143;
  assign n49145 = shade_lookup_rgb_border[19:10]; // extract
  assign n49146 = n49080 ? rgb_value : n49145;
  assign n49147 = shade_lookup_rgb_border[29:20]; // extract
  assign n49148 = n49081 ? rgb_value : n49147;
  assign n49149 = shade_lookup_rgb_border[39:30]; // extract
  assign n49150 = n49082 ? rgb_value : n49149;
  assign n49151 = shade_lookup_rgb_border[49:40]; // extract
  assign n49152 = n49083 ? rgb_value : n49151;
  assign n49153 = shade_lookup_rgb_border[59:50]; // extract
  assign n49154 = n49084 ? rgb_value : n49153;
  assign n49155 = shade_lookup_rgb_border[69:60]; // extract
  assign n49156 = n49085 ? rgb_value : n49155;
  assign n49157 = shade_lookup_rgb_border[79:70]; // extract
  assign n49158 = n49086 ? rgb_value : n49157;
  assign n49159 = shade_lookup_rgb_border[89:80]; // extract
  assign n49160 = n49087 ? rgb_value : n49159;
  assign n49161 = shade_lookup_rgb_border[99:90]; // extract
  assign n49162 = n49088 ? rgb_value : n49161;
  assign n49163 = shade_lookup_rgb_border[109:100]; // extract
  assign n49164 = n49089 ? rgb_value : n49163;
  assign n49165 = shade_lookup_rgb_border[119:110]; // extract
  assign n49166 = n49090 ? rgb_value : n49165;
  assign n49167 = shade_lookup_rgb_border[129:120]; // extract
  assign n49168 = n49091 ? rgb_value : n49167;
  assign n49169 = shade_lookup_rgb_border[139:130]; // extract
  assign n49170 = n49092 ? rgb_value : n49169;
  assign n49171 = shade_lookup_rgb_border[149:140]; // extract
  assign n49172 = n49093 ? rgb_value : n49171;
  assign n49173 = shade_lookup_rgb_border[159:150]; // extract
  assign n49174 = n49094 ? rgb_value : n49173;
  assign n49175 = shade_lookup_rgb_border[169:160]; // extract
  assign n49176 = n49095 ? rgb_value : n49175;
  assign n49177 = shade_lookup_rgb_border[179:170]; // extract
  assign n49178 = n49096 ? rgb_value : n49177;
  assign n49179 = shade_lookup_rgb_border[189:180]; // extract
  assign n49180 = n49097 ? rgb_value : n49179;
  assign n49181 = shade_lookup_rgb_border[199:190]; // extract
  assign n49182 = n49098 ? rgb_value : n49181;
  assign n49183 = shade_lookup_rgb_border[209:200]; // extract
  assign n49184 = n49099 ? rgb_value : n49183;
  assign n49185 = shade_lookup_rgb_border[219:210]; // extract
  assign n49186 = n49100 ? rgb_value : n49185;
  assign n49187 = shade_lookup_rgb_border[229:220]; // extract
  assign n49188 = n49101 ? rgb_value : n49187;
  assign n49189 = shade_lookup_rgb_border[239:230]; // extract
  assign n49190 = n49102 ? rgb_value : n49189;
  assign n49191 = shade_lookup_rgb_border[249:240]; // extract
  assign n49192 = n49103 ? rgb_value : n49191;
  assign n49193 = shade_lookup_rgb_border[259:250]; // extract
  assign n49194 = n49104 ? rgb_value : n49193;
  assign n49195 = shade_lookup_rgb_border[269:260]; // extract
  assign n49196 = n49105 ? rgb_value : n49195;
  assign n49197 = shade_lookup_rgb_border[279:270]; // extract
  assign n49198 = n49106 ? rgb_value : n49197;
  assign n49199 = shade_lookup_rgb_border[289:280]; // extract
  assign n49200 = n49107 ? rgb_value : n49199;
  assign n49201 = shade_lookup_rgb_border[299:290]; // extract
  assign n49202 = n49108 ? rgb_value : n49201;
  assign n49203 = shade_lookup_rgb_border[309:300]; // extract
  assign n49204 = n49109 ? rgb_value : n49203;
  assign n49205 = shade_lookup_rgb_border[319:310]; // extract
  assign n49206 = n49110 ? rgb_value : n49205;
  assign n49207 = shade_lookup_rgb_border[329:320]; // extract
  assign n49208 = n49111 ? rgb_value : n49207;
  assign n49209 = shade_lookup_rgb_border[339:330]; // extract
  assign n49210 = n49112 ? rgb_value : n49209;
  assign n49211 = shade_lookup_rgb_border[349:340]; // extract
  assign n49212 = n49113 ? rgb_value : n49211;
  assign n49213 = shade_lookup_rgb_border[359:350]; // extract
  assign n49214 = n49114 ? rgb_value : n49213;
  assign n49215 = shade_lookup_rgb_border[369:360]; // extract
  assign n49216 = n49115 ? rgb_value : n49215;
  assign n49217 = shade_lookup_rgb_border[379:370]; // extract
  assign n49218 = n49116 ? rgb_value : n49217;
  assign n49219 = shade_lookup_rgb_border[389:380]; // extract
  assign n49220 = n49117 ? rgb_value : n49219;
  assign n49221 = shade_lookup_rgb_border[399:390]; // extract
  assign n49222 = n49118 ? rgb_value : n49221;
  assign n49223 = shade_lookup_rgb_border[409:400]; // extract
  assign n49224 = n49119 ? rgb_value : n49223;
  assign n49225 = shade_lookup_rgb_border[419:410]; // extract
  assign n49226 = n49120 ? rgb_value : n49225;
  assign n49227 = shade_lookup_rgb_border[429:420]; // extract
  assign n49228 = n49121 ? rgb_value : n49227;
  assign n49229 = shade_lookup_rgb_border[439:430]; // extract
  assign n49230 = n49122 ? rgb_value : n49229;
  assign n49231 = shade_lookup_rgb_border[449:440]; // extract
  assign n49232 = n49123 ? rgb_value : n49231;
  assign n49233 = shade_lookup_rgb_border[459:450]; // extract
  assign n49234 = n49124 ? rgb_value : n49233;
  assign n49235 = shade_lookup_rgb_border[469:460]; // extract
  assign n49236 = n49125 ? rgb_value : n49235;
  assign n49237 = shade_lookup_rgb_border[479:470]; // extract
  assign n49238 = n49126 ? rgb_value : n49237;
  assign n49239 = shade_lookup_rgb_border[489:480]; // extract
  assign n49240 = n49127 ? rgb_value : n49239;
  assign n49241 = shade_lookup_rgb_border[499:490]; // extract
  assign n49242 = n49128 ? rgb_value : n49241;
  assign n49243 = shade_lookup_rgb_border[509:500]; // extract
  assign n49244 = n49129 ? rgb_value : n49243;
  assign n49245 = shade_lookup_rgb_border[519:510]; // extract
  assign n49246 = n49130 ? rgb_value : n49245;
  assign n49247 = shade_lookup_rgb_border[529:520]; // extract
  assign n49248 = n49131 ? rgb_value : n49247;
  assign n49249 = shade_lookup_rgb_border[539:530]; // extract
  assign n49250 = n49132 ? rgb_value : n49249;
  assign n49251 = shade_lookup_rgb_border[549:540]; // extract
  assign n49252 = n49133 ? rgb_value : n49251;
  assign n49253 = shade_lookup_rgb_border[559:550]; // extract
  assign n49254 = n49134 ? rgb_value : n49253;
  assign n49255 = shade_lookup_rgb_border[569:560]; // extract
  assign n49256 = n49135 ? rgb_value : n49255;
  assign n49257 = shade_lookup_rgb_border[579:570]; // extract
  assign n49258 = n49136 ? rgb_value : n49257;
  assign n49259 = shade_lookup_rgb_border[589:580]; // extract
  assign n49260 = n49137 ? rgb_value : n49259;
  assign n49261 = shade_lookup_rgb_border[599:590]; // extract
  assign n49262 = n49138 ? rgb_value : n49261;
  assign n49263 = shade_lookup_rgb_border[609:600]; // extract
  assign n49264 = n49139 ? rgb_value : n49263;
  assign n49265 = shade_lookup_rgb_border[619:610]; // extract
  assign n49266 = n49140 ? rgb_value : n49265;
  assign n49267 = shade_lookup_rgb_border[629:620]; // extract
  assign n49268 = n49141 ? rgb_value : n49267;
  assign n49269 = shade_lookup_rgb_border[639:630]; // extract
  assign n49270 = n49142 ? rgb_value : n49269;
  assign n49271 = {n49270, n49268, n49266, n49264, n49262, n49260, n49258, n49256, n49254, n49252, n49250, n49248, n49246, n49244, n49242, n49240, n49238, n49236, n49234, n49232, n49230, n49228, n49226, n49224, n49222, n49220, n49218, n49216, n49214, n49212, n49210, n49208, n49206, n49204, n49202, n49200, n49198, n49196, n49194, n49192, n49190, n49188, n49186, n49184, n49182, n49180, n49178, n49176, n49174, n49172, n49170, n49168, n49166, n49164, n49162, n49160, n49158, n49156, n49154, n49152, n49150, n49148, n49146, n49144};
  assign n49272 = shade_lookup_linear[n48004 * 10 +: 10]; //(Bmux)
  assign n49273 = shade_lookup_linear[n48010 * 10 +: 10]; //(Bmux)
  assign n49274 = shade_lookup_linear[n48016 * 10 +: 10]; //(Bmux)
  initial n48764 = 0;
  initial n48765 = 0;
  initial n48766 = 0;
  initial n48767 = 0;
  initial n48768 = 0;
  initial n48770 = 0;
  initial n48771 = 0;
  initial n48772 = 0;
  initial n48776 = 0;
  initial n48777 = 0;
  initial n48778 = 0;
  initial n48779 = 0;
  initial n48780 = 0;
  initial n48781 = 0;
  initial n48782 = 0;
  initial n48783 = 0;
  initial n48784 = 0;
  initial n48785 = 0;
  initial n48786 = 0;
  initial n48787 = 0;
  initial n48788 = 0;
  initial n48790 = 0;
  initial n48791 = 0;
  initial n48792 = 0;
  initial n48793 = 0;
  initial n48794 = 0;
  initial n48795 = 0;
  initial n48796 = 0;
  initial n48799 = 0;
  initial n48800 = 0;
  initial n48801 = 0;
  initial n48802 = 0;
  initial n48804 = 0;
  initial n48805 = 0;
  initial n48806 = 0;
  initial n48807 = 0;
  initial n48808 = 0;
  initial n48810 = 0;
  initial n48811 = 0;
  initial n48812 = 0;
  initial n48813 = 0;
  initial n48814 = 0;
  initial n48816 = 0;
  initial n48817 = 0;
  initial n48818 = 0;
endmodule
