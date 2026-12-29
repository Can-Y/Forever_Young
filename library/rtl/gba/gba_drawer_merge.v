`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_drawer_merge_Barch
  (input  clk100,
   input  enable,
   input  hblank,
   input  [7:0] xpos,
   input  [7:0] ypos,
   input  in_wnd0_on,
   input  in_wnd1_on,
   input  in_wndobj_on,
   input  [7:0] in_wnd0_x1,
   input  [7:0] in_wnd0_x2,
   input  [7:0] in_wnd0_y1,
   input  [7:0] in_wnd0_y2,
   input  [7:0] in_wnd1_x1,
   input  [7:0] in_wnd1_x2,
   input  [7:0] in_wnd1_y1,
   input  [7:0] in_wnd1_y2,
   input  [5:0] in_enables_wnd0,
   input  [5:0] in_enables_wnd1,
   input  [5:0] in_enables_wndobj,
   input  [5:0] in_enables_wndout,
   input  [1:0] in_special_effect_in,
   input  in_effect_1st_bg0,
   input  in_effect_1st_bg1,
   input  in_effect_1st_bg2,
   input  in_effect_1st_bg3,
   input  in_effect_1st_obj,
   input  in_effect_1st_bd,
   input  in_effect_2nd_bg0,
   input  in_effect_2nd_bg1,
   input  in_effect_2nd_bg2,
   input  in_effect_2nd_bg3,
   input  in_effect_2nd_obj,
   input  in_effect_2nd_bd,
   input  [1:0] in_prio_bg0,
   input  [1:0] in_prio_bg1,
   input  [1:0] in_prio_bg2,
   input  [1:0] in_prio_bg3,
   input  [4:0] in_eva,
   input  [4:0] in_evb,
   input  [4:0] in_bldy,
   input  in_ena_bg0,
   input  in_ena_bg1,
   input  in_ena_bg2,
   input  in_ena_bg3,
   input  in_ena_obj,
   input  [15:0] pixeldata_bg0,
   input  [15:0] pixeldata_bg1,
   input  [15:0] pixeldata_bg2,
   input  [15:0] pixeldata_bg3,
   input  [18:0] pixeldata_obj,
   input  [15:0] pixeldata_back,
   input  objwindow_in,
   output [15:0] pixeldata_out,
   output [7:0] pixel_x,
   output [7:0] pixel_y,
   output pixel_we);
  wire wnd0_on;
  wire wnd1_on;
  wire wndobj_on;
  wire [7:0] wnd0_x1;
  wire [7:0] wnd0_x2;
  wire [7:0] wnd0_y1;
  wire [7:0] wnd0_y2;
  wire [7:0] wnd1_x1;
  wire [7:0] wnd1_x2;
  wire [7:0] wnd1_y1;
  wire [7:0] wnd1_y2;
  wire [5:0] enables_wnd0;
  wire [5:0] enables_wnd1;
  wire [5:0] enables_wndobj;
  wire [5:0] enables_wndout;
  wire [1:0] special_effect_in;
  wire effect_1st_bg0;
  wire effect_1st_bg1;
  wire effect_1st_bg2;
  wire effect_1st_bg3;
  wire effect_1st_obj;
  wire effect_1st_bd;
  wire effect_2nd_bg0;
  wire effect_2nd_bg1;
  wire effect_2nd_bg2;
  wire effect_2nd_bg3;
  wire effect_2nd_obj;
  wire effect_2nd_bd;
  wire [1:0] prio_bg0;
  wire [1:0] prio_bg1;
  wire [1:0] prio_bg2;
  wire [1:0] prio_bg3;
  wire [4:0] eva;
  wire [4:0] evb;
  wire [4:0] bldy;
  wire ena_bg0;
  wire ena_bg1;
  wire ena_bg2;
  wire ena_bg3;
  wire ena_obj;
  wire [4:0] eva_maxed;
  wire [4:0] evb_maxed;
  wire [4:0] bldy_maxed;
  wire anywindow;
  wire inwin_0y;
  wire inwin_1y;
  wire [5:0] first_target;
  wire [5:0] second_target;
  wire enable_cycle1;
  wire [7:0] xpos_cycle1;
  wire [7:0] ypos_cycle1;
  wire [15:0] pixeldata_bg0_cycle1;
  wire [15:0] pixeldata_bg1_cycle1;
  wire [15:0] pixeldata_bg2_cycle1;
  wire [15:0] pixeldata_bg3_cycle1;
  wire [18:0] pixeldata_obj_cycle1;
  wire [5:0] enables_cycle1;
  wire special_enable_cycle1;
  wire enable_cycle2;
  wire [7:0] xpos_cycle2;
  wire [7:0] ypos_cycle2;
  wire [15:0] pixeldata_bg0_cycle2;
  wire [15:0] pixeldata_bg1_cycle2;
  wire [15:0] pixeldata_bg2_cycle2;
  wire [15:0] pixeldata_bg3_cycle2;
  wire [18:0] pixeldata_obj_cycle2;
  wire [5:0] enables_cycle2;
  wire special_enable_cycle2;
  wire [5:0] topprio_cycle2;
  wire enable_cycle3;
  wire [7:0] xpos_cycle3;
  wire [7:0] ypos_cycle3;
  wire [15:0] pixeldata_bg0_cycle3;
  wire [15:0] pixeldata_bg1_cycle3;
  wire [15:0] pixeldata_bg2_cycle3;
  wire [15:0] pixeldata_bg3_cycle3;
  wire [18:0] pixeldata_obj_cycle3;
  wire [5:0] topprio_cycle3;
  wire special_enable_cycle3;
  wire [5:0] firstprio_cycle3;
  wire [5:0] secondprio_cycle3;
  wire [14:0] firstpixel_cycle3;
  wire enable_cycle4;
  wire [7:0] xpos_cycle4;
  wire [7:0] ypos_cycle4;
  wire [15:0] pixeldata_bg0_cycle4;
  wire [15:0] pixeldata_bg1_cycle4;
  wire [15:0] pixeldata_bg2_cycle4;
  wire [15:0] pixeldata_bg3_cycle4;
  wire [18:0] pixeldata_obj_cycle4;
  wire [5:0] topprio_cycle4;
  wire [1:0] special_effect_cycle4;
  wire special_out_cycle4;
  wire [8:0] alpha_red;
  wire [8:0] alpha_green;
  wire [8:0] alpha_blue;
  wire [8:0] whiter_red;
  wire [8:0] whiter_green;
  wire [8:0] whiter_blue;
  wire [8:0] blacker_red;
  wire [8:0] blacker_green;
  wire [8:0] blacker_blue;
  wire [1:0] n165104;
  wire [2:0] n165105;
  wire [3:0] n165106;
  wire [4:0] n165107;
  wire [5:0] n165108;
  wire [1:0] n165109;
  wire [2:0] n165110;
  wire [3:0] n165111;
  wire [4:0] n165112;
  wire [5:0] n165113;
  wire n165118;
  wire [4:0] n165121;
  wire n165123;
  wire [4:0] n165126;
  wire n165128;
  wire [4:0] n165131;
  wire n165132;
  wire n165133;
  wire n165134;
  wire n165136;
  wire n165137;
  wire n165139;
  wire n165140;
  wire n165141;
  wire n165143;
  wire n165145;
  wire n165146;
  wire n165147;
  wire n165148;
  wire n165151;
  wire n165153;
  wire n165155;
  wire n165157;
  wire n165158;
  wire n165160;
  wire n165161;
  wire n165162;
  wire n165164;
  wire n165166;
  wire n165167;
  wire n165168;
  wire n165169;
  wire n165172;
  wire n165174;
  wire n165187;
  wire n165188;
  wire n165189;
  wire n165190;
  wire [1:0] n165191;
  wire n165192;
  wire n165193;
  wire [2:0] n165194;
  wire n165195;
  wire n165196;
  wire [3:0] n165197;
  wire n165198;
  wire n165199;
  wire [4:0] n165200;
  wire n165201;
  wire n165203;
  wire n165204;
  wire n165206;
  wire n165207;
  wire n165208;
  wire n165210;
  wire n165212;
  wire n165213;
  wire n165214;
  wire n165215;
  wire n165216;
  wire n165217;
  wire [4:0] n165218;
  wire [4:0] n165219;
  wire n165220;
  wire n165222;
  wire n165223;
  wire n165225;
  wire n165226;
  wire n165227;
  wire n165229;
  wire n165231;
  wire n165232;
  wire n165233;
  wire n165234;
  wire n165235;
  wire n165236;
  wire [4:0] n165237;
  wire [4:0] n165238;
  wire n165239;
  wire [4:0] n165240;
  wire [4:0] n165241;
  wire n165242;
  wire [4:0] n165243;
  wire [4:0] n165244;
  wire n165245;
  wire [4:0] n165246;
  wire n165247;
  wire [4:0] n165248;
  wire n165249;
  wire [4:0] n165250;
  wire n165252;
  wire [4:0] n165254;
  wire [5:0] n165256;
  wire n165257;
  wire n165259;
  wire n165260;
  wire n165262;
  wire n165264;
  wire n165265;
  wire n165267;
  wire n165269;
  wire n165270;
  wire n165272;
  wire n165274;
  wire n165275;
  wire n165277;
  wire n165279;
  wire n165280;
  wire n165281;
  wire [5:0] n165290;
  wire n165299;
  wire n165300;
  wire n165301;
  wire [1:0] n165302;
  wire n165303;
  wire n165304;
  wire n165306;
  wire n165307;
  wire n165308;
  wire [3:0] n165309;
  wire [5:0] n165310;
  wire n165311;
  wire [5:0] n165312;
  wire n165313;
  wire n165314;
  wire [1:0] n165315;
  wire n165316;
  wire n165317;
  wire n165319;
  wire [5:0] n165320;
  wire n165321;
  wire [5:0] n165322;
  wire n165323;
  wire n165324;
  wire [1:0] n165325;
  wire n165326;
  wire n165327;
  wire n165329;
  wire [5:0] n165330;
  wire n165331;
  wire [5:0] n165332;
  wire n165333;
  wire n165334;
  wire [1:0] n165335;
  wire n165336;
  wire n165337;
  wire n165339;
  wire [5:0] n165340;
  wire n165341;
  wire [5:0] n165342;
  wire n165343;
  wire n165344;
  wire n165345;
  wire n165346;
  wire n165348;
  wire n165349;
  wire [2:0] n165350;
  wire [5:0] n165351;
  wire n165352;
  wire [5:0] n165353;
  wire n165354;
  wire n165355;
  wire n165356;
  wire n165357;
  wire n165359;
  wire [5:0] n165360;
  wire n165361;
  wire [5:0] n165362;
  wire n165363;
  wire n165364;
  wire n165365;
  wire n165366;
  wire n165368;
  wire [5:0] n165369;
  wire n165370;
  wire [5:0] n165371;
  wire n165372;
  wire n165373;
  wire n165374;
  wire n165375;
  wire n165377;
  wire n165378;
  wire [1:0] n165379;
  wire [5:0] n165380;
  wire n165381;
  wire [5:0] n165382;
  wire n165383;
  wire n165384;
  wire n165385;
  wire n165386;
  wire n165388;
  wire [5:0] n165389;
  wire n165390;
  wire [5:0] n165391;
  wire n165392;
  wire n165393;
  wire n165394;
  wire n165395;
  wire n165397;
  wire n165398;
  wire n165399;
  wire [5:0] n165400;
  wire n165401;
  wire [5:0] n165402;
  wire n165403;
  wire [5:0] n165404;
  wire n165405;
  wire [5:0] n165406;
  wire n165407;
  wire [5:0] n165408;
  wire n165409;
  wire [5:0] n165412;
  wire [5:0] n165414;
  wire [5:0] n165416;
  wire [5:0] n165418;
  wire [5:0] n165420;
  wire [5:0] n165439;
  wire n165440;
  wire n165442;
  wire n165443;
  wire n165444;
  wire [3:0] n165445;
  wire [5:0] n165446;
  wire [5:0] n165447;
  wire [5:0] n165448;
  wire [5:0] n165449;
  wire n165450;
  wire n165451;
  wire n165452;
  wire [1:0] n165453;
  wire n165454;
  wire n165455;
  wire n165457;
  wire n165458;
  wire n165459;
  wire [3:0] n165460;
  wire [5:0] n165461;
  wire n165462;
  wire [5:0] n165463;
  wire n165464;
  wire n165465;
  wire [1:0] n165466;
  wire n165467;
  wire n165468;
  wire n165470;
  wire [5:0] n165471;
  wire n165472;
  wire [5:0] n165473;
  wire n165474;
  wire n165475;
  wire [1:0] n165476;
  wire n165477;
  wire n165478;
  wire n165480;
  wire [5:0] n165481;
  wire n165482;
  wire [5:0] n165483;
  wire n165484;
  wire n165485;
  wire [1:0] n165486;
  wire n165487;
  wire n165488;
  wire n165490;
  wire [5:0] n165491;
  wire n165492;
  wire [5:0] n165493;
  wire n165494;
  wire n165495;
  wire n165496;
  wire n165497;
  wire n165499;
  wire n165500;
  wire [2:0] n165501;
  wire [5:0] n165502;
  wire n165503;
  wire [5:0] n165504;
  wire n165505;
  wire n165506;
  wire n165507;
  wire n165508;
  wire n165510;
  wire [5:0] n165511;
  wire n165512;
  wire [5:0] n165513;
  wire n165514;
  wire n165515;
  wire n165516;
  wire n165517;
  wire n165519;
  wire [5:0] n165520;
  wire n165521;
  wire [5:0] n165522;
  wire n165523;
  wire n165524;
  wire n165525;
  wire n165526;
  wire n165528;
  wire n165529;
  wire [1:0] n165530;
  wire [5:0] n165531;
  wire n165532;
  wire [5:0] n165533;
  wire n165534;
  wire n165535;
  wire n165536;
  wire n165537;
  wire n165539;
  wire [5:0] n165540;
  wire n165541;
  wire [5:0] n165542;
  wire n165543;
  wire n165544;
  wire n165545;
  wire n165546;
  wire n165548;
  wire n165549;
  wire n165550;
  wire [5:0] n165551;
  wire n165552;
  wire [5:0] n165553;
  wire n165554;
  wire [5:0] n165555;
  wire n165556;
  wire [5:0] n165557;
  wire n165558;
  wire [5:0] n165559;
  wire n165560;
  wire [5:0] n165563;
  wire [5:0] n165565;
  wire [5:0] n165567;
  wire [5:0] n165569;
  wire [5:0] n165571;
  wire [5:0] n165572;
  wire n165573;
  wire [14:0] n165574;
  wire n165575;
  wire [14:0] n165576;
  wire n165577;
  wire [14:0] n165578;
  wire n165579;
  wire [14:0] n165580;
  wire n165581;
  wire [14:0] n165582;
  wire [14:0] n165583;
  wire [14:0] n165584;
  wire [14:0] n165585;
  wire [14:0] n165586;
  wire [14:0] n165587;
  wire [14:0] n165588;
  wire n165612;
  wire n165613;
  wire n165615;
  wire n165617;
  wire n165619;
  wire n165622;
  wire n165624;
  wire n165626;
  wire n165628;
  wire n165630;
  wire [4:0] n165631;
  wire n165633;
  wire n165634;
  wire n165636;
  wire n165637;
  wire n165639;
  wire [1:0] n165641;
  wire n165643;
  wire [4:0] n165644;
  wire n165646;
  wire n165647;
  wire n165648;
  wire n165649;
  wire n165651;
  wire n165652;
  wire [14:0] n165653;
  wire n165654;
  wire [14:0] n165655;
  wire n165656;
  wire [14:0] n165657;
  wire n165658;
  wire [14:0] n165659;
  wire n165660;
  wire [14:0] n165661;
  wire [14:0] n165662;
  wire [14:0] n165663;
  wire [14:0] n165664;
  wire [14:0] n165665;
  wire [14:0] n165666;
  wire [14:0] n165667;
  wire [4:0] n165669;
  wire [30:0] n165670;
  wire [31:0] n165671;
  wire [31:0] n165672;
  wire [31:0] n165673;
  wire [4:0] n165674;
  wire [30:0] n165675;
  wire [31:0] n165676;
  wire [31:0] n165677;
  wire [31:0] n165678;
  wire [31:0] n165679;
  wire [31:0] n165681;
  wire [8:0] n165682;
  wire [4:0] n165683;
  wire [30:0] n165684;
  wire [31:0] n165685;
  wire [31:0] n165686;
  wire [31:0] n165687;
  wire [4:0] n165688;
  wire [30:0] n165689;
  wire [31:0] n165690;
  wire [31:0] n165691;
  wire [31:0] n165692;
  wire [31:0] n165693;
  wire [31:0] n165695;
  wire [8:0] n165696;
  wire [4:0] n165697;
  wire [30:0] n165698;
  wire [31:0] n165699;
  wire [31:0] n165700;
  wire [31:0] n165701;
  wire [4:0] n165702;
  wire [30:0] n165703;
  wire [31:0] n165704;
  wire [31:0] n165705;
  wire [31:0] n165706;
  wire [31:0] n165707;
  wire [31:0] n165709;
  wire [8:0] n165710;
  wire [4:0] n165711;
  wire [30:0] n165712;
  wire [31:0] n165713;
  wire [4:0] n165714;
  wire [30:0] n165715;
  wire [31:0] n165716;
  wire [31:0] n165718;
  wire [31:0] n165719;
  wire [31:0] n165720;
  wire [31:0] n165722;
  wire [31:0] n165723;
  wire [8:0] n165724;
  wire [4:0] n165725;
  wire [30:0] n165726;
  wire [31:0] n165727;
  wire [4:0] n165728;
  wire [30:0] n165729;
  wire [31:0] n165730;
  wire [31:0] n165732;
  wire [31:0] n165733;
  wire [31:0] n165734;
  wire [31:0] n165736;
  wire [31:0] n165737;
  wire [8:0] n165738;
  wire [4:0] n165739;
  wire [30:0] n165740;
  wire [31:0] n165741;
  wire [4:0] n165742;
  wire [30:0] n165743;
  wire [31:0] n165744;
  wire [31:0] n165746;
  wire [31:0] n165747;
  wire [31:0] n165748;
  wire [31:0] n165750;
  wire [31:0] n165751;
  wire [8:0] n165752;
  wire [4:0] n165753;
  wire [30:0] n165754;
  wire [31:0] n165755;
  wire [4:0] n165756;
  wire [30:0] n165757;
  wire [31:0] n165758;
  wire [31:0] n165759;
  wire [31:0] n165760;
  wire [31:0] n165762;
  wire [31:0] n165763;
  wire [8:0] n165764;
  wire [4:0] n165765;
  wire [30:0] n165766;
  wire [31:0] n165767;
  wire [4:0] n165768;
  wire [30:0] n165769;
  wire [31:0] n165770;
  wire [31:0] n165771;
  wire [31:0] n165772;
  wire [31:0] n165774;
  wire [31:0] n165775;
  wire [8:0] n165776;
  wire [4:0] n165777;
  wire [30:0] n165778;
  wire [31:0] n165779;
  wire [4:0] n165780;
  wire [30:0] n165781;
  wire [31:0] n165782;
  wire [31:0] n165783;
  wire [31:0] n165784;
  wire [31:0] n165786;
  wire [31:0] n165787;
  wire [8:0] n165788;
  wire [30:0] n165816;
  wire [31:0] n165817;
  wire n165819;
  wire [4:0] n165821;
  wire [4:0] n165823;
  wire [31:0] n165824;
  wire n165826;
  wire [4:0] n165828;
  wire [4:0] n165830;
  wire [31:0] n165831;
  wire n165833;
  wire [4:0] n165835;
  wire [4:0] n165837;
  wire n165839;
  wire [31:0] n165840;
  wire n165842;
  wire [4:0] n165844;
  wire [4:0] n165846;
  wire [31:0] n165847;
  wire n165849;
  wire [4:0] n165851;
  wire [4:0] n165853;
  wire [31:0] n165854;
  wire n165856;
  wire [4:0] n165858;
  wire [4:0] n165860;
  wire n165862;
  wire [31:0] n165863;
  wire n165865;
  wire [4:0] n165867;
  wire [4:0] n165869;
  wire [31:0] n165870;
  wire n165872;
  wire [4:0] n165874;
  wire [4:0] n165876;
  wire [31:0] n165877;
  wire n165879;
  wire [4:0] n165881;
  wire [4:0] n165883;
  wire n165885;
  wire [2:0] n165886;
  wire [4:0] n165887;
  reg [4:0] n165888;
  wire [4:0] n165889;
  reg [4:0] n165890;
  wire [4:0] n165891;
  reg [4:0] n165892;
  wire n165893;
  wire [15:0] n165894;
  wire n165895;
  wire n165896;
  wire n165897;
  wire n165898;
  wire [15:0] n165899;
  wire [15:0] n165900;
  wire [15:0] n165901;
  wire [15:0] n165902;
  wire [15:0] n165903;
  wire [14:0] n165904;
  wire [14:0] n165905;
  wire [14:0] n165906;
  wire n165907;
  wire n165908;
  wire n165909;
  wire [15:0] n165910;
  wire n165916;
  wire [15:0] n165923;
  reg [15:0] n165924;
  wire [7:0] n165925;
  reg [7:0] n165926;
  wire [7:0] n165927;
  reg [7:0] n165928;
  reg n165929;
  wire n165930;
  reg n165931;
  wire n165932;
  reg n165933;
  wire n165934;
  reg n165935;
  wire [7:0] n165936;
  reg [7:0] n165937;
  wire [7:0] n165938;
  reg [7:0] n165939;
  wire [7:0] n165940;
  reg [7:0] n165941;
  wire [7:0] n165942;
  reg [7:0] n165943;
  wire [7:0] n165944;
  reg [7:0] n165945;
  wire [7:0] n165946;
  reg [7:0] n165947;
  wire [7:0] n165948;
  reg [7:0] n165949;
  wire [7:0] n165950;
  reg [7:0] n165951;
  wire [5:0] n165952;
  reg [5:0] n165953;
  wire [5:0] n165954;
  reg [5:0] n165955;
  wire [5:0] n165956;
  reg [5:0] n165957;
  wire [5:0] n165958;
  reg [5:0] n165959;
  wire [1:0] n165960;
  reg [1:0] n165961;
  wire n165962;
  reg n165963;
  wire n165964;
  reg n165965;
  wire n165966;
  reg n165967;
  wire n165968;
  reg n165969;
  wire n165970;
  reg n165971;
  wire n165972;
  reg n165973;
  wire n165974;
  reg n165975;
  wire n165976;
  reg n165977;
  wire n165978;
  reg n165979;
  wire n165980;
  reg n165981;
  wire n165982;
  reg n165983;
  wire n165984;
  reg n165985;
  wire [1:0] n165986;
  reg [1:0] n165987;
  wire [1:0] n165988;
  reg [1:0] n165989;
  wire [1:0] n165990;
  reg [1:0] n165991;
  wire [1:0] n165992;
  reg [1:0] n165993;
  wire [4:0] n165994;
  reg [4:0] n165995;
  wire [4:0] n165996;
  reg [4:0] n165997;
  wire [4:0] n165998;
  reg [4:0] n165999;
  wire n166000;
  reg n166001;
  wire n166002;
  reg n166003;
  wire n166004;
  reg n166005;
  wire n166006;
  reg n166007;
  wire n166008;
  reg n166009;
  reg [4:0] n166010;
  reg [4:0] n166011;
  reg [4:0] n166012;
  reg n166013;
  reg n166014;
  reg n166015;
  reg n166016;
  reg [7:0] n166017;
  reg [7:0] n166018;
  reg [15:0] n166019;
  reg [15:0] n166020;
  reg [15:0] n166021;
  reg [15:0] n166022;
  reg [18:0] n166023;
  reg [5:0] n166024;
  reg n166025;
  reg n166026;
  reg [7:0] n166027;
  reg [7:0] n166028;
  reg [15:0] n166029;
  reg [15:0] n166030;
  reg [15:0] n166031;
  reg [15:0] n166032;
  reg [18:0] n166033;
  reg [5:0] n166034;
  reg n166035;
  reg [5:0] n166036;
  reg n166037;
  reg [7:0] n166038;
  reg [7:0] n166039;
  reg [15:0] n166040;
  reg [15:0] n166041;
  reg [15:0] n166042;
  reg [15:0] n166043;
  reg [18:0] n166044;
  reg [5:0] n166045;
  reg n166046;
  reg [5:0] n166047;
  reg [5:0] n166048;
  reg [14:0] n166049;
  reg n166050;
  reg [7:0] n166051;
  reg [7:0] n166052;
  reg [15:0] n166053;
  reg [15:0] n166054;
  reg [15:0] n166055;
  reg [15:0] n166056;
  reg [18:0] n166057;
  reg [5:0] n166058;
  reg [1:0] n166059;
  reg n166060;
  reg [8:0] n166061;
  reg [8:0] n166062;
  reg [8:0] n166063;
  reg [8:0] n166064;
  reg [8:0] n166065;
  reg [8:0] n166066;
  reg [8:0] n166067;
  reg [8:0] n166068;
  reg [8:0] n166069;
  assign pixeldata_out = n165924; //(module output)
  assign pixel_x = n165926; //(module output)
  assign pixel_y = n165928; //(module output)
  assign pixel_we = n165929; //(module output)
  assign wnd0_on = n165931;
  assign wnd1_on = n165933;
  assign wndobj_on = n165935;
  assign wnd0_x1 = n165937;
  assign wnd0_x2 = n165939;
  assign wnd0_y1 = n165941;
  assign wnd0_y2 = n165943;
  assign wnd1_x1 = n165945;
  assign wnd1_x2 = n165947;
  assign wnd1_y1 = n165949;
  assign wnd1_y2 = n165951;
  assign enables_wnd0 = n165953;
  assign enables_wnd1 = n165955;
  assign enables_wndobj = n165957;
  assign enables_wndout = n165959;
  assign special_effect_in = n165961;
  assign effect_1st_bg0 = n165963;
  assign effect_1st_bg1 = n165965;
  assign effect_1st_bg2 = n165967;
  assign effect_1st_bg3 = n165969;
  assign effect_1st_obj = n165971;
  assign effect_1st_bd = n165973;
  assign effect_2nd_bg0 = n165975;
  assign effect_2nd_bg1 = n165977;
  assign effect_2nd_bg2 = n165979;
  assign effect_2nd_bg3 = n165981;
  assign effect_2nd_obj = n165983;
  assign effect_2nd_bd = n165985;
  assign prio_bg0 = n165987;
  assign prio_bg1 = n165989;
  assign prio_bg2 = n165991;
  assign prio_bg3 = n165993;
  assign eva = n165995;
  assign evb = n165997;
  assign bldy = n165999;
  assign ena_bg0 = n166001;
  assign ena_bg1 = n166003;
  assign ena_bg2 = n166005;
  assign ena_bg3 = n166007;
  assign ena_obj = n166009;
  assign eva_maxed = n166010; // (signal)
  assign evb_maxed = n166011; // (signal)
  assign bldy_maxed = n166012; // (signal)
  assign anywindow = n166013;
  assign inwin_0y = n166014;
  assign inwin_1y = n166015;
  assign first_target = n165108;
  assign second_target = n165113;
  assign enable_cycle1 = n166016; // (signal)
  assign xpos_cycle1 = n166017; // (signal)
  assign ypos_cycle1 = n166018; // (signal)
  assign pixeldata_bg0_cycle1 = n166019;
  assign pixeldata_bg1_cycle1 = n166020;
  assign pixeldata_bg2_cycle1 = n166021;
  assign pixeldata_bg3_cycle1 = n166022;
  assign pixeldata_obj_cycle1 = n166023;
  assign enables_cycle1 = n166024;
  assign special_enable_cycle1 = n166025; // (signal)
  assign enable_cycle2 = n166026; // (signal)
  assign xpos_cycle2 = n166027; // (signal)
  assign ypos_cycle2 = n166028; // (signal)
  assign pixeldata_bg0_cycle2 = n166029;
  assign pixeldata_bg1_cycle2 = n166030;
  assign pixeldata_bg2_cycle2 = n166031;
  assign pixeldata_bg3_cycle2 = n166032;
  assign pixeldata_obj_cycle2 = n166033;
  assign enables_cycle2 = n166034;
  assign special_enable_cycle2 = n166035; // (signal)
  assign topprio_cycle2 = n166036;
  assign enable_cycle3 = n166037; // (signal)
  assign xpos_cycle3 = n166038; // (signal)
  assign ypos_cycle3 = n166039; // (signal)
  assign pixeldata_bg0_cycle3 = n166040;
  assign pixeldata_bg1_cycle3 = n166041;
  assign pixeldata_bg2_cycle3 = n166042;
  assign pixeldata_bg3_cycle3 = n166043;
  assign pixeldata_obj_cycle3 = n166044;
  assign topprio_cycle3 = n166045;
  assign special_enable_cycle3 = n166046; // (signal)
  assign firstprio_cycle3 = n166047;
  assign secondprio_cycle3 = n166048;
  assign firstpixel_cycle3 = n166049;
  assign enable_cycle4 = n166050; // (signal)
  assign xpos_cycle4 = n166051; // (signal)
  assign ypos_cycle4 = n166052; // (signal)
  assign pixeldata_bg0_cycle4 = n166053;
  assign pixeldata_bg1_cycle4 = n166054;
  assign pixeldata_bg2_cycle4 = n166055;
  assign pixeldata_bg3_cycle4 = n166056;
  assign pixeldata_obj_cycle4 = n166057;
  assign topprio_cycle4 = n166058; // (signal)
  assign special_effect_cycle4 = n166059;
  assign special_out_cycle4 = n166060; // (signal)
  assign alpha_red = n166061; // (signal)
  assign alpha_green = n166062; // (signal)
  assign alpha_blue = n166063; // (signal)
  assign whiter_red = n166064; // (signal)
  assign whiter_green = n166065; // (signal)
  assign whiter_blue = n166066; // (signal)
  assign blacker_red = n166067; // (signal)
  assign blacker_green = n166068; // (signal)
  assign blacker_blue = n166069; // (signal)
  assign n165104 = {effect_1st_bd, effect_1st_obj};
  assign n165105 = {n165104, effect_1st_bg3};
  assign n165106 = {n165105, effect_1st_bg2};
  assign n165107 = {n165106, effect_1st_bg1};
  assign n165108 = {n165107, effect_1st_bg0};
  assign n165109 = {effect_2nd_bd, effect_2nd_obj};
  assign n165110 = {n165109, effect_2nd_bg3};
  assign n165111 = {n165110, effect_2nd_bg2};
  assign n165112 = {n165111, effect_2nd_bg1};
  assign n165113 = {n165112, effect_2nd_bg0};
  assign n165118 = $unsigned(eva) < $unsigned(5'b10000);
  assign n165121 = n165118 ? eva : 5'b10000;
  assign n165123 = $unsigned(evb) < $unsigned(5'b10000);
  assign n165126 = n165123 ? evb : 5'b10000;
  assign n165128 = $unsigned(bldy) < $unsigned(5'b10000);
  assign n165131 = n165128 ? bldy : 5'b10000;
  assign n165132 = wnd0_on | wnd1_on;
  assign n165133 = n165132 | wndobj_on;
  assign n165134 = $unsigned(wnd0_y1) <= $unsigned(wnd0_y2);
  assign n165136 = $unsigned(ypos) >= $unsigned(wnd0_y1);
  assign n165137 = n165136 & n165134;
  assign n165139 = $unsigned(ypos) < $unsigned(wnd0_y2);
  assign n165140 = n165139 & n165137;
  assign n165141 = $unsigned(wnd0_y1) > $unsigned(wnd0_y2);
  assign n165143 = $unsigned(ypos) >= $unsigned(wnd0_y1);
  assign n165145 = $unsigned(ypos) < $unsigned(wnd0_y2);
  assign n165146 = n165143 | n165145;
  assign n165147 = n165146 & n165141;
  assign n165148 = n165140 | n165147;
  assign n165151 = n165148 ? 1'b1 : 1'b0;
  assign n165153 = wnd0_on ? n165151 : 1'b0;
  assign n165155 = $unsigned(wnd1_y1) <= $unsigned(wnd1_y2);
  assign n165157 = $unsigned(ypos) >= $unsigned(wnd1_y1);
  assign n165158 = n165157 & n165155;
  assign n165160 = $unsigned(ypos) < $unsigned(wnd1_y2);
  assign n165161 = n165160 & n165158;
  assign n165162 = $unsigned(wnd1_y1) > $unsigned(wnd1_y2);
  assign n165164 = $unsigned(ypos) >= $unsigned(wnd1_y1);
  assign n165166 = $unsigned(ypos) < $unsigned(wnd1_y2);
  assign n165167 = n165164 | n165166;
  assign n165168 = n165167 & n165162;
  assign n165169 = n165161 | n165168;
  assign n165172 = n165169 ? 1'b1 : 1'b0;
  assign n165174 = wnd1_on ? n165172 : 1'b0;
  assign n165187 = pixeldata_obj[15]; // extract
  assign n165188 = ~n165187;
  assign n165189 = pixeldata_bg3[15]; // extract
  assign n165190 = ~n165189;
  assign n165191 = {n165188, n165190};
  assign n165192 = pixeldata_bg2[15]; // extract
  assign n165193 = ~n165192;
  assign n165194 = {n165191, n165193};
  assign n165195 = pixeldata_bg1[15]; // extract
  assign n165196 = ~n165195;
  assign n165197 = {n165194, n165196};
  assign n165198 = pixeldata_bg0[15]; // extract
  assign n165199 = ~n165198;
  assign n165200 = {n165197, n165199};
  assign n165201 = $unsigned(wnd0_x1) <= $unsigned(wnd0_x2);
  assign n165203 = $unsigned(xpos) >= $unsigned(wnd0_x1);
  assign n165204 = n165203 & n165201;
  assign n165206 = $unsigned(xpos) < $unsigned(wnd0_x2);
  assign n165207 = n165206 & n165204;
  assign n165208 = $unsigned(wnd0_x1) > $unsigned(wnd0_x2);
  assign n165210 = $unsigned(xpos) >= $unsigned(wnd0_x1);
  assign n165212 = $unsigned(xpos) < $unsigned(wnd0_x2);
  assign n165213 = n165210 | n165212;
  assign n165214 = n165213 & n165208;
  assign n165215 = n165207 | n165214;
  assign n165216 = n165215 & inwin_0y;
  assign n165217 = enables_wnd0[5]; // extract
  assign n165218 = enables_wnd0[4:0]; // extract
  assign n165219 = n165200 & n165218;
  assign n165220 = $unsigned(wnd1_x1) <= $unsigned(wnd1_x2);
  assign n165222 = $unsigned(xpos) >= $unsigned(wnd1_x1);
  assign n165223 = n165222 & n165220;
  assign n165225 = $unsigned(xpos) < $unsigned(wnd1_x2);
  assign n165226 = n165225 & n165223;
  assign n165227 = $unsigned(wnd1_x1) > $unsigned(wnd1_x2);
  assign n165229 = $unsigned(xpos) >= $unsigned(wnd1_x1);
  assign n165231 = $unsigned(xpos) < $unsigned(wnd1_x2);
  assign n165232 = n165229 | n165231;
  assign n165233 = n165232 & n165227;
  assign n165234 = n165226 | n165233;
  assign n165235 = n165234 & inwin_1y;
  assign n165236 = enables_wnd1[5]; // extract
  assign n165237 = enables_wnd1[4:0]; // extract
  assign n165238 = n165200 & n165237;
  assign n165239 = enables_wndobj[5]; // extract
  assign n165240 = enables_wndobj[4:0]; // extract
  assign n165241 = n165200 & n165240;
  assign n165242 = enables_wndout[5]; // extract
  assign n165243 = enables_wndout[4:0]; // extract
  assign n165244 = n165200 & n165243;
  assign n165245 = objwindow_in ? n165239 : n165242;
  assign n165246 = objwindow_in ? n165241 : n165244;
  assign n165247 = n165235 ? n165236 : n165245;
  assign n165248 = n165235 ? n165238 : n165246;
  assign n165249 = n165216 ? n165217 : n165247;
  assign n165250 = n165216 ? n165219 : n165248;
  assign n165252 = anywindow ? n165249 : 1'b1;
  assign n165254 = anywindow ? n165250 : n165200;
  assign n165256 = {1'b1, n165254};
  assign n165257 = ~ena_bg0;
  assign n165259 = n165256[0]; // extract
  assign n165260 = n165257 ? 1'b0 : n165259;
  assign n165262 = ~ena_bg1;
  assign n165264 = n165256[1]; // extract
  assign n165265 = n165262 ? 1'b0 : n165264;
  assign n165267 = ~ena_bg2;
  assign n165269 = n165256[2]; // extract
  assign n165270 = n165267 ? 1'b0 : n165269;
  assign n165272 = ~ena_bg3;
  assign n165274 = n165256[3]; // extract
  assign n165275 = n165272 ? 1'b0 : n165274;
  assign n165277 = ~ena_obj;
  assign n165279 = n165256[4]; // extract
  assign n165280 = n165277 ? 1'b0 : n165279;
  assign n165281 = n165256[5]; // extract
  assign n165290 = {n165281, n165280, n165275, n165270, n165265, n165260};
  assign n165299 = enables_cycle1[0]; // extract
  assign n165300 = enables_cycle1[4]; // extract
  assign n165301 = n165300 & n165299;
  assign n165302 = pixeldata_obj_cycle1[18:17]; // extract
  assign n165303 = $unsigned(n165302) > $unsigned(prio_bg0);
  assign n165304 = n165303 & n165301;
  assign n165306 = enables_cycle1[4]; // extract
  assign n165307 = n165304 ? 1'b0 : n165306;
  assign n165308 = enables_cycle1[5]; // extract
  assign n165309 = enables_cycle1[3:0]; // extract
  assign n165310 = {n165308, n165307, n165309};
  assign n165311 = n165310[1]; // extract
  assign n165312 = {n165308, n165307, n165309};
  assign n165313 = n165312[4]; // extract
  assign n165314 = n165313 & n165311;
  assign n165315 = pixeldata_obj_cycle1[18:17]; // extract
  assign n165316 = $unsigned(n165315) > $unsigned(prio_bg1);
  assign n165317 = n165316 & n165314;
  assign n165319 = n165317 ? 1'b0 : n165307;
  assign n165320 = {n165308, n165319, n165309};
  assign n165321 = n165320[2]; // extract
  assign n165322 = {n165308, n165319, n165309};
  assign n165323 = n165322[4]; // extract
  assign n165324 = n165323 & n165321;
  assign n165325 = pixeldata_obj_cycle1[18:17]; // extract
  assign n165326 = $unsigned(n165325) > $unsigned(prio_bg2);
  assign n165327 = n165326 & n165324;
  assign n165329 = n165327 ? 1'b0 : n165319;
  assign n165330 = {n165308, n165329, n165309};
  assign n165331 = n165330[3]; // extract
  assign n165332 = {n165308, n165329, n165309};
  assign n165333 = n165332[4]; // extract
  assign n165334 = n165333 & n165331;
  assign n165335 = pixeldata_obj_cycle1[18:17]; // extract
  assign n165336 = $unsigned(n165335) > $unsigned(prio_bg3);
  assign n165337 = n165336 & n165334;
  assign n165339 = n165337 ? 1'b0 : n165329;
  assign n165340 = {n165308, n165339, n165309};
  assign n165341 = n165340[0]; // extract
  assign n165342 = {n165308, n165339, n165309};
  assign n165343 = n165342[1]; // extract
  assign n165344 = n165343 & n165341;
  assign n165345 = $unsigned(prio_bg0) > $unsigned(prio_bg1);
  assign n165346 = n165345 & n165344;
  assign n165348 = enables_cycle1[0]; // extract
  assign n165349 = n165346 ? 1'b0 : n165348;
  assign n165350 = enables_cycle1[3:1]; // extract
  assign n165351 = {n165308, n165339, n165350, n165349};
  assign n165352 = n165351[0]; // extract
  assign n165353 = {n165308, n165339, n165350, n165349};
  assign n165354 = n165353[2]; // extract
  assign n165355 = n165354 & n165352;
  assign n165356 = $unsigned(prio_bg0) > $unsigned(prio_bg2);
  assign n165357 = n165356 & n165355;
  assign n165359 = n165357 ? 1'b0 : n165349;
  assign n165360 = {n165308, n165339, n165350, n165359};
  assign n165361 = n165360[0]; // extract
  assign n165362 = {n165308, n165339, n165350, n165359};
  assign n165363 = n165362[3]; // extract
  assign n165364 = n165363 & n165361;
  assign n165365 = $unsigned(prio_bg0) > $unsigned(prio_bg3);
  assign n165366 = n165365 & n165364;
  assign n165368 = n165366 ? 1'b0 : n165359;
  assign n165369 = {n165308, n165339, n165350, n165368};
  assign n165370 = n165369[1]; // extract
  assign n165371 = {n165308, n165339, n165350, n165368};
  assign n165372 = n165371[2]; // extract
  assign n165373 = n165372 & n165370;
  assign n165374 = $unsigned(prio_bg1) > $unsigned(prio_bg2);
  assign n165375 = n165374 & n165373;
  assign n165377 = enables_cycle1[1]; // extract
  assign n165378 = n165375 ? 1'b0 : n165377;
  assign n165379 = enables_cycle1[3:2]; // extract
  assign n165380 = {n165308, n165339, n165379, n165378, n165368};
  assign n165381 = n165380[1]; // extract
  assign n165382 = {n165308, n165339, n165379, n165378, n165368};
  assign n165383 = n165382[3]; // extract
  assign n165384 = n165383 & n165381;
  assign n165385 = $unsigned(prio_bg1) > $unsigned(prio_bg3);
  assign n165386 = n165385 & n165384;
  assign n165388 = n165386 ? 1'b0 : n165378;
  assign n165389 = {n165308, n165339, n165379, n165388, n165368};
  assign n165390 = n165389[2]; // extract
  assign n165391 = {n165308, n165339, n165379, n165388, n165368};
  assign n165392 = n165391[3]; // extract
  assign n165393 = n165392 & n165390;
  assign n165394 = $unsigned(prio_bg2) > $unsigned(prio_bg3);
  assign n165395 = n165394 & n165393;
  assign n165397 = enables_cycle1[2]; // extract
  assign n165398 = n165395 ? 1'b0 : n165397;
  assign n165399 = enables_cycle1[3]; // extract
  assign n165400 = {n165308, n165339, n165399, n165398, n165388, n165368};
  assign n165401 = n165400[4]; // extract
  assign n165402 = {n165308, n165339, n165399, n165398, n165388, n165368};
  assign n165403 = n165402[0]; // extract
  assign n165404 = {n165308, n165339, n165399, n165398, n165388, n165368};
  assign n165405 = n165404[1]; // extract
  assign n165406 = {n165308, n165339, n165399, n165398, n165388, n165368};
  assign n165407 = n165406[2]; // extract
  assign n165408 = {n165308, n165339, n165399, n165398, n165388, n165368};
  assign n165409 = n165408[3]; // extract
  assign n165412 = n165409 ? 6'b001000 : 6'b100000;
  assign n165414 = n165407 ? 6'b000100 : n165412;
  assign n165416 = n165405 ? 6'b000010 : n165414;
  assign n165418 = n165403 ? 6'b000001 : n165416;
  assign n165420 = n165401 ? 6'b010000 : n165418;
  assign n165439 = enables_cycle2 & first_target;
  assign n165440 = pixeldata_obj_cycle2[16]; // extract
  assign n165442 = n165439[4]; // extract
  assign n165443 = n165440 ? 1'b1 : n165442;
  assign n165444 = n165439[5]; // extract
  assign n165445 = n165439[3:0]; // extract
  assign n165446 = {n165444, n165443, n165445};
  assign n165447 = n165446 & topprio_cycle2;
  assign n165448 = ~n165447;
  assign n165449 = enables_cycle2 & n165448;
  assign n165450 = n165449[0]; // extract
  assign n165451 = n165449[4]; // extract
  assign n165452 = n165451 & n165450;
  assign n165453 = pixeldata_obj_cycle2[18:17]; // extract
  assign n165454 = $unsigned(n165453) > $unsigned(prio_bg0);
  assign n165455 = n165454 & n165452;
  assign n165457 = n165449[4]; // extract
  assign n165458 = n165455 ? 1'b0 : n165457;
  assign n165459 = n165449[5]; // extract
  assign n165460 = n165449[3:0]; // extract
  assign n165461 = {n165459, n165458, n165460};
  assign n165462 = n165461[1]; // extract
  assign n165463 = {n165459, n165458, n165460};
  assign n165464 = n165463[4]; // extract
  assign n165465 = n165464 & n165462;
  assign n165466 = pixeldata_obj_cycle2[18:17]; // extract
  assign n165467 = $unsigned(n165466) > $unsigned(prio_bg1);
  assign n165468 = n165467 & n165465;
  assign n165470 = n165468 ? 1'b0 : n165458;
  assign n165471 = {n165459, n165470, n165460};
  assign n165472 = n165471[2]; // extract
  assign n165473 = {n165459, n165470, n165460};
  assign n165474 = n165473[4]; // extract
  assign n165475 = n165474 & n165472;
  assign n165476 = pixeldata_obj_cycle2[18:17]; // extract
  assign n165477 = $unsigned(n165476) > $unsigned(prio_bg2);
  assign n165478 = n165477 & n165475;
  assign n165480 = n165478 ? 1'b0 : n165470;
  assign n165481 = {n165459, n165480, n165460};
  assign n165482 = n165481[3]; // extract
  assign n165483 = {n165459, n165480, n165460};
  assign n165484 = n165483[4]; // extract
  assign n165485 = n165484 & n165482;
  assign n165486 = pixeldata_obj_cycle2[18:17]; // extract
  assign n165487 = $unsigned(n165486) > $unsigned(prio_bg3);
  assign n165488 = n165487 & n165485;
  assign n165490 = n165488 ? 1'b0 : n165480;
  assign n165491 = {n165459, n165490, n165460};
  assign n165492 = n165491[0]; // extract
  assign n165493 = {n165459, n165490, n165460};
  assign n165494 = n165493[1]; // extract
  assign n165495 = n165494 & n165492;
  assign n165496 = $unsigned(prio_bg0) > $unsigned(prio_bg1);
  assign n165497 = n165496 & n165495;
  assign n165499 = n165449[0]; // extract
  assign n165500 = n165497 ? 1'b0 : n165499;
  assign n165501 = n165449[3:1]; // extract
  assign n165502 = {n165459, n165490, n165501, n165500};
  assign n165503 = n165502[0]; // extract
  assign n165504 = {n165459, n165490, n165501, n165500};
  assign n165505 = n165504[2]; // extract
  assign n165506 = n165505 & n165503;
  assign n165507 = $unsigned(prio_bg0) > $unsigned(prio_bg2);
  assign n165508 = n165507 & n165506;
  assign n165510 = n165508 ? 1'b0 : n165500;
  assign n165511 = {n165459, n165490, n165501, n165510};
  assign n165512 = n165511[0]; // extract
  assign n165513 = {n165459, n165490, n165501, n165510};
  assign n165514 = n165513[3]; // extract
  assign n165515 = n165514 & n165512;
  assign n165516 = $unsigned(prio_bg0) > $unsigned(prio_bg3);
  assign n165517 = n165516 & n165515;
  assign n165519 = n165517 ? 1'b0 : n165510;
  assign n165520 = {n165459, n165490, n165501, n165519};
  assign n165521 = n165520[1]; // extract
  assign n165522 = {n165459, n165490, n165501, n165519};
  assign n165523 = n165522[2]; // extract
  assign n165524 = n165523 & n165521;
  assign n165525 = $unsigned(prio_bg1) > $unsigned(prio_bg2);
  assign n165526 = n165525 & n165524;
  assign n165528 = n165449[1]; // extract
  assign n165529 = n165526 ? 1'b0 : n165528;
  assign n165530 = n165449[3:2]; // extract
  assign n165531 = {n165459, n165490, n165530, n165529, n165519};
  assign n165532 = n165531[1]; // extract
  assign n165533 = {n165459, n165490, n165530, n165529, n165519};
  assign n165534 = n165533[3]; // extract
  assign n165535 = n165534 & n165532;
  assign n165536 = $unsigned(prio_bg1) > $unsigned(prio_bg3);
  assign n165537 = n165536 & n165535;
  assign n165539 = n165537 ? 1'b0 : n165529;
  assign n165540 = {n165459, n165490, n165530, n165539, n165519};
  assign n165541 = n165540[2]; // extract
  assign n165542 = {n165459, n165490, n165530, n165539, n165519};
  assign n165543 = n165542[3]; // extract
  assign n165544 = n165543 & n165541;
  assign n165545 = $unsigned(prio_bg2) > $unsigned(prio_bg3);
  assign n165546 = n165545 & n165544;
  assign n165548 = n165449[2]; // extract
  assign n165549 = n165546 ? 1'b0 : n165548;
  assign n165550 = n165449[3]; // extract
  assign n165551 = {n165459, n165490, n165550, n165549, n165539, n165519};
  assign n165552 = n165551[4]; // extract
  assign n165553 = {n165459, n165490, n165550, n165549, n165539, n165519};
  assign n165554 = n165553[0]; // extract
  assign n165555 = {n165459, n165490, n165550, n165549, n165539, n165519};
  assign n165556 = n165555[1]; // extract
  assign n165557 = {n165459, n165490, n165550, n165549, n165539, n165519};
  assign n165558 = n165557[2]; // extract
  assign n165559 = {n165459, n165490, n165550, n165549, n165539, n165519};
  assign n165560 = n165559[3]; // extract
  assign n165563 = n165560 ? 6'b001000 : 6'b100000;
  assign n165565 = n165558 ? 6'b000100 : n165563;
  assign n165567 = n165556 ? 6'b000010 : n165565;
  assign n165569 = n165554 ? 6'b000001 : n165567;
  assign n165571 = n165552 ? 6'b010000 : n165569;
  assign n165572 = n165571 & second_target;
  assign n165573 = n165447[4]; // extract
  assign n165574 = pixeldata_obj_cycle2[14:0]; // extract
  assign n165575 = n165447[0]; // extract
  assign n165576 = pixeldata_bg0_cycle2[14:0]; // extract
  assign n165577 = n165447[1]; // extract
  assign n165578 = pixeldata_bg1_cycle2[14:0]; // extract
  assign n165579 = n165447[2]; // extract
  assign n165580 = pixeldata_bg2_cycle2[14:0]; // extract
  assign n165581 = n165447[3]; // extract
  assign n165582 = pixeldata_bg3_cycle2[14:0]; // extract
  assign n165583 = pixeldata_back[14:0]; // extract
  assign n165584 = n165581 ? n165582 : n165583;
  assign n165585 = n165579 ? n165580 : n165584;
  assign n165586 = n165577 ? n165578 : n165585;
  assign n165587 = n165575 ? n165576 : n165586;
  assign n165588 = n165573 ? n165574 : n165587;
  assign n165612 = $unsigned(special_effect_in) > $unsigned(2'b00);
  assign n165613 = n165612 & special_enable_cycle3;
  assign n165615 = firstprio_cycle3 != 6'b000000;
  assign n165617 = special_effect_in == 2'b01;
  assign n165619 = secondprio_cycle3 != 6'b000000;
  assign n165622 = n165619 ? 1'b1 : 1'b0;
  assign n165624 = n165617 ? n165622 : 1'b1;
  assign n165626 = n165615 ? n165624 : 1'b0;
  assign n165628 = n165613 ? n165626 : 1'b0;
  assign n165630 = pixeldata_obj_cycle3[16]; // extract
  assign n165631 = firstprio_cycle3[4:0]; // extract
  assign n165633 = n165631 == 5'b10000;
  assign n165634 = n165633 & n165630;
  assign n165636 = secondprio_cycle3 != 6'b000000;
  assign n165637 = n165636 & n165634;
  assign n165639 = n165637 ? 1'b1 : n165628;
  assign n165641 = n165637 ? 2'b01 : special_effect_in;
  assign n165643 = $unsigned(n165641) > $unsigned(2'b01);
  assign n165644 = firstprio_cycle3[4:0]; // extract
  assign n165646 = n165644 == 5'b10000;
  assign n165647 = n165646 & n165643;
  assign n165648 = ~effect_1st_obj;
  assign n165649 = n165648 & n165647;
  assign n165651 = n165649 ? 1'b0 : n165639;
  assign n165652 = secondprio_cycle3[4]; // extract
  assign n165653 = pixeldata_obj_cycle3[14:0]; // extract
  assign n165654 = secondprio_cycle3[0]; // extract
  assign n165655 = pixeldata_bg0_cycle3[14:0]; // extract
  assign n165656 = secondprio_cycle3[1]; // extract
  assign n165657 = pixeldata_bg1_cycle3[14:0]; // extract
  assign n165658 = secondprio_cycle3[2]; // extract
  assign n165659 = pixeldata_bg2_cycle3[14:0]; // extract
  assign n165660 = secondprio_cycle3[3]; // extract
  assign n165661 = pixeldata_bg3_cycle3[14:0]; // extract
  assign n165662 = pixeldata_back[14:0]; // extract
  assign n165663 = n165660 ? n165661 : n165662;
  assign n165664 = n165658 ? n165659 : n165663;
  assign n165665 = n165656 ? n165657 : n165664;
  assign n165666 = n165654 ? n165655 : n165665;
  assign n165667 = n165652 ? n165653 : n165666;
  assign n165669 = firstpixel_cycle3[14:10]; // extract
  assign n165670 = {26'b0, n165669};  // uext
  assign n165671 = {1'b0, n165670};  // uext
  assign n165672 = {27'b0, eva_maxed};  // uext
  assign n165673 = $signed(n165671) * $signed(n165672); // smul
  assign n165674 = n165667[14:10]; // extract
  assign n165675 = {26'b0, n165674};  // uext
  assign n165676 = {1'b0, n165675};  // uext
  assign n165677 = {27'b0, evb_maxed};  // uext
  assign n165678 = $signed(n165676) * $signed(n165677); // smul
  assign n165679 = n165673 + n165678;
  assign n165681 = $signed(n165679) / $signed(32'b00000000000000000000000000010000); // sdiv
  assign n165682 = n165681[8:0];  // trunc
  assign n165683 = firstpixel_cycle3[9:5]; // extract
  assign n165684 = {26'b0, n165683};  // uext
  assign n165685 = {1'b0, n165684};  // uext
  assign n165686 = {27'b0, eva_maxed};  // uext
  assign n165687 = $signed(n165685) * $signed(n165686); // smul
  assign n165688 = n165667[9:5]; // extract
  assign n165689 = {26'b0, n165688};  // uext
  assign n165690 = {1'b0, n165689};  // uext
  assign n165691 = {27'b0, evb_maxed};  // uext
  assign n165692 = $signed(n165690) * $signed(n165691); // smul
  assign n165693 = n165687 + n165692;
  assign n165695 = $signed(n165693) / $signed(32'b00000000000000000000000000010000); // sdiv
  assign n165696 = n165695[8:0];  // trunc
  assign n165697 = firstpixel_cycle3[4:0]; // extract
  assign n165698 = {26'b0, n165697};  // uext
  assign n165699 = {1'b0, n165698};  // uext
  assign n165700 = {27'b0, eva_maxed};  // uext
  assign n165701 = $signed(n165699) * $signed(n165700); // smul
  assign n165702 = n165667[4:0]; // extract
  assign n165703 = {26'b0, n165702};  // uext
  assign n165704 = {1'b0, n165703};  // uext
  assign n165705 = {27'b0, evb_maxed};  // uext
  assign n165706 = $signed(n165704) * $signed(n165705); // smul
  assign n165707 = n165701 + n165706;
  assign n165709 = $signed(n165707) / $signed(32'b00000000000000000000000000010000); // sdiv
  assign n165710 = n165709[8:0];  // trunc
  assign n165711 = firstpixel_cycle3[14:10]; // extract
  assign n165712 = {26'b0, n165711};  // uext
  assign n165713 = {1'b0, n165712};  // uext
  assign n165714 = firstpixel_cycle3[14:10]; // extract
  assign n165715 = {26'b0, n165714};  // uext
  assign n165716 = {1'b0, n165715};  // uext
  assign n165718 = 32'b00000000000000000000000000011111 - n165716;
  assign n165719 = {27'b0, bldy_maxed};  // uext
  assign n165720 = $signed(n165718) * $signed(n165719); // smul
  assign n165722 = $signed(n165720) / $signed(32'b00000000000000000000000000010000); // sdiv
  assign n165723 = n165713 + n165722;
  assign n165724 = n165723[8:0];  // trunc
  assign n165725 = firstpixel_cycle3[9:5]; // extract
  assign n165726 = {26'b0, n165725};  // uext
  assign n165727 = {1'b0, n165726};  // uext
  assign n165728 = firstpixel_cycle3[9:5]; // extract
  assign n165729 = {26'b0, n165728};  // uext
  assign n165730 = {1'b0, n165729};  // uext
  assign n165732 = 32'b00000000000000000000000000011111 - n165730;
  assign n165733 = {27'b0, bldy_maxed};  // uext
  assign n165734 = $signed(n165732) * $signed(n165733); // smul
  assign n165736 = $signed(n165734) / $signed(32'b00000000000000000000000000010000); // sdiv
  assign n165737 = n165727 + n165736;
  assign n165738 = n165737[8:0];  // trunc
  assign n165739 = firstpixel_cycle3[4:0]; // extract
  assign n165740 = {26'b0, n165739};  // uext
  assign n165741 = {1'b0, n165740};  // uext
  assign n165742 = firstpixel_cycle3[4:0]; // extract
  assign n165743 = {26'b0, n165742};  // uext
  assign n165744 = {1'b0, n165743};  // uext
  assign n165746 = 32'b00000000000000000000000000011111 - n165744;
  assign n165747 = {27'b0, bldy_maxed};  // uext
  assign n165748 = $signed(n165746) * $signed(n165747); // smul
  assign n165750 = $signed(n165748) / $signed(32'b00000000000000000000000000010000); // sdiv
  assign n165751 = n165741 + n165750;
  assign n165752 = n165751[8:0];  // trunc
  assign n165753 = firstpixel_cycle3[14:10]; // extract
  assign n165754 = {26'b0, n165753};  // uext
  assign n165755 = {1'b0, n165754};  // uext
  assign n165756 = firstpixel_cycle3[14:10]; // extract
  assign n165757 = {26'b0, n165756};  // uext
  assign n165758 = {1'b0, n165757};  // uext
  assign n165759 = {27'b0, bldy_maxed};  // uext
  assign n165760 = $signed(n165758) * $signed(n165759); // smul
  assign n165762 = $signed(n165760) / $signed(32'b00000000000000000000000000010000); // sdiv
  assign n165763 = n165755 - n165762;
  assign n165764 = n165763[8:0];  // trunc
  assign n165765 = firstpixel_cycle3[9:5]; // extract
  assign n165766 = {26'b0, n165765};  // uext
  assign n165767 = {1'b0, n165766};  // uext
  assign n165768 = firstpixel_cycle3[9:5]; // extract
  assign n165769 = {26'b0, n165768};  // uext
  assign n165770 = {1'b0, n165769};  // uext
  assign n165771 = {27'b0, bldy_maxed};  // uext
  assign n165772 = $signed(n165770) * $signed(n165771); // smul
  assign n165774 = $signed(n165772) / $signed(32'b00000000000000000000000000010000); // sdiv
  assign n165775 = n165767 - n165774;
  assign n165776 = n165775[8:0];  // trunc
  assign n165777 = firstpixel_cycle3[4:0]; // extract
  assign n165778 = {26'b0, n165777};  // uext
  assign n165779 = {1'b0, n165778};  // uext
  assign n165780 = firstpixel_cycle3[4:0]; // extract
  assign n165781 = {26'b0, n165780};  // uext
  assign n165782 = {1'b0, n165781};  // uext
  assign n165783 = {27'b0, bldy_maxed};  // uext
  assign n165784 = $signed(n165782) * $signed(n165783); // smul
  assign n165786 = $signed(n165784) / $signed(32'b00000000000000000000000000010000); // sdiv
  assign n165787 = n165779 - n165786;
  assign n165788 = n165787[8:0];  // trunc
  assign n165816 = {29'b0, special_effect_cycle4};  // uext
  assign n165817 = {23'b0, alpha_blue};  // uext
  assign n165819 = $signed(n165817) < $signed(32'b00000000000000000000000000011111);
  assign n165821 = alpha_blue[4:0];  // trunc
  assign n165823 = n165819 ? n165821 : 5'b11111;
  assign n165824 = {23'b0, alpha_green};  // uext
  assign n165826 = $signed(n165824) < $signed(32'b00000000000000000000000000011111);
  assign n165828 = alpha_green[4:0];  // trunc
  assign n165830 = n165826 ? n165828 : 5'b11111;
  assign n165831 = {23'b0, alpha_red};  // uext
  assign n165833 = $signed(n165831) < $signed(32'b00000000000000000000000000011111);
  assign n165835 = alpha_red[4:0];  // trunc
  assign n165837 = n165833 ? n165835 : 5'b11111;
  assign n165839 = n165816 == 31'b0000000000000000000000000000001;
  assign n165840 = {23'b0, whiter_blue};  // uext
  assign n165842 = $signed(n165840) < $signed(32'b00000000000000000000000000011111);
  assign n165844 = whiter_blue[4:0];  // trunc
  assign n165846 = n165842 ? n165844 : 5'b11111;
  assign n165847 = {23'b0, whiter_green};  // uext
  assign n165849 = $signed(n165847) < $signed(32'b00000000000000000000000000011111);
  assign n165851 = whiter_green[4:0];  // trunc
  assign n165853 = n165849 ? n165851 : 5'b11111;
  assign n165854 = {23'b0, whiter_red};  // uext
  assign n165856 = $signed(n165854) < $signed(32'b00000000000000000000000000011111);
  assign n165858 = whiter_red[4:0];  // trunc
  assign n165860 = n165856 ? n165858 : 5'b11111;
  assign n165862 = n165816 == 31'b0000000000000000000000000000010;
  assign n165863 = {{23{blacker_blue[8]}}, blacker_blue}; // sext
  assign n165865 = $signed(n165863) > $signed(32'b00000000000000000000000000000000);
  assign n165867 = blacker_blue[4:0];  // trunc
  assign n165869 = n165865 ? n165867 : 5'b00000;
  assign n165870 = {{23{blacker_green[8]}}, blacker_green}; // sext
  assign n165872 = $signed(n165870) > $signed(32'b00000000000000000000000000000000);
  assign n165874 = blacker_green[4:0];  // trunc
  assign n165876 = n165872 ? n165874 : 5'b00000;
  assign n165877 = {{23{blacker_red[8]}}, blacker_red}; // sext
  assign n165879 = $signed(n165877) > $signed(32'b00000000000000000000000000000000);
  assign n165881 = blacker_red[4:0];  // trunc
  assign n165883 = n165879 ? n165881 : 5'b00000;
  assign n165885 = n165816 == 31'b0000000000000000000000000000011;
  assign n165886 = {n165885, n165862, n165839};
  assign n165887 = n165924[4:0]; // extract
  always @*
    case (n165886)
      3'b100: n165888 = n165883;
      3'b010: n165888 = n165860;
      3'b001: n165888 = n165837;
      default: n165888 = n165887;
    endcase
  assign n165889 = n165924[9:5]; // extract
  always @*
    case (n165886)
      3'b100: n165890 = n165876;
      3'b010: n165890 = n165853;
      3'b001: n165890 = n165830;
      default: n165890 = n165889;
    endcase
  assign n165891 = n165924[14:10]; // extract
  always @*
    case (n165886)
      3'b100: n165892 = n165869;
      3'b010: n165892 = n165846;
      3'b001: n165892 = n165823;
      default: n165892 = n165891;
    endcase
  assign n165893 = topprio_cycle4[4]; // extract
  assign n165894 = pixeldata_obj_cycle4[15:0]; // extract
  assign n165895 = topprio_cycle4[0]; // extract
  assign n165896 = topprio_cycle4[1]; // extract
  assign n165897 = topprio_cycle4[2]; // extract
  assign n165898 = topprio_cycle4[3]; // extract
  assign n165899 = n165898 ? pixeldata_bg3_cycle4 : pixeldata_back;
  assign n165900 = n165897 ? pixeldata_bg2_cycle4 : n165899;
  assign n165901 = n165896 ? pixeldata_bg1_cycle4 : n165900;
  assign n165902 = n165895 ? pixeldata_bg0_cycle4 : n165901;
  assign n165903 = n165893 ? n165894 : n165902;
  assign n165904 = {n165892, n165890, n165888};
  assign n165905 = n165903[14:0]; // extract
  assign n165906 = special_out_cycle4 ? n165904 : n165905;
  assign n165907 = n165903[15]; // extract
  assign n165908 = n165924[15]; // extract
  assign n165909 = special_out_cycle4 ? n165908 : n165907;
  assign n165910 = {n165909, n165906};
  assign n165916 = enable_cycle4 ? 1'b1 : 1'b0;
  assign n165923 = enable_cycle4 ? n165910 : n165924;
  always @(posedge clk100)
    n165924 <= n165923;
  initial
    n165924 = 16'b0000000000000000;
  assign n165925 = enable_cycle4 ? xpos_cycle4 : n165926;
  always @(posedge clk100)
    n165926 <= n165925;
  assign n165927 = enable_cycle4 ? ypos_cycle4 : n165928;
  always @(posedge clk100)
    n165928 <= n165927;
  always @(posedge clk100)
    n165929 <= n165916;
  assign n165930 = hblank ? in_wnd0_on : wnd0_on;
  always @(posedge clk100)
    n165931 <= n165930;
  initial
    n165931 = 1'b0;
  assign n165932 = hblank ? in_wnd1_on : wnd1_on;
  always @(posedge clk100)
    n165933 <= n165932;
  initial
    n165933 = 1'b0;
  assign n165934 = hblank ? in_wndobj_on : wndobj_on;
  always @(posedge clk100)
    n165935 <= n165934;
  initial
    n165935 = 1'b0;
  assign n165936 = hblank ? in_wnd0_x1 : wnd0_x1;
  always @(posedge clk100)
    n165937 <= n165936;
  initial
    n165937 = 8'b00000000;
  assign n165938 = hblank ? in_wnd0_x2 : wnd0_x2;
  always @(posedge clk100)
    n165939 <= n165938;
  initial
    n165939 = 8'b00000000;
  assign n165940 = hblank ? in_wnd0_y1 : wnd0_y1;
  always @(posedge clk100)
    n165941 <= n165940;
  initial
    n165941 = 8'b00000000;
  assign n165942 = hblank ? in_wnd0_y2 : wnd0_y2;
  always @(posedge clk100)
    n165943 <= n165942;
  initial
    n165943 = 8'b00000000;
  assign n165944 = hblank ? in_wnd1_x1 : wnd1_x1;
  always @(posedge clk100)
    n165945 <= n165944;
  initial
    n165945 = 8'b00000000;
  assign n165946 = hblank ? in_wnd1_x2 : wnd1_x2;
  always @(posedge clk100)
    n165947 <= n165946;
  initial
    n165947 = 8'b00000000;
  assign n165948 = hblank ? in_wnd1_y1 : wnd1_y1;
  always @(posedge clk100)
    n165949 <= n165948;
  initial
    n165949 = 8'b00000000;
  assign n165950 = hblank ? in_wnd1_y2 : wnd1_y2;
  always @(posedge clk100)
    n165951 <= n165950;
  initial
    n165951 = 8'b00000000;
  assign n165952 = hblank ? in_enables_wnd0 : enables_wnd0;
  always @(posedge clk100)
    n165953 <= n165952;
  initial
    n165953 = 6'b000000;
  assign n165954 = hblank ? in_enables_wnd1 : enables_wnd1;
  always @(posedge clk100)
    n165955 <= n165954;
  initial
    n165955 = 6'b000000;
  assign n165956 = hblank ? in_enables_wndobj : enables_wndobj;
  always @(posedge clk100)
    n165957 <= n165956;
  initial
    n165957 = 6'b000000;
  assign n165958 = hblank ? in_enables_wndout : enables_wndout;
  always @(posedge clk100)
    n165959 <= n165958;
  initial
    n165959 = 6'b000000;
  assign n165960 = hblank ? in_special_effect_in : special_effect_in;
  always @(posedge clk100)
    n165961 <= n165960;
  initial
    n165961 = 2'b00;
  assign n165962 = hblank ? in_effect_1st_bg0 : effect_1st_bg0;
  always @(posedge clk100)
    n165963 <= n165962;
  initial
    n165963 = 1'b0;
  assign n165964 = hblank ? in_effect_1st_bg1 : effect_1st_bg1;
  always @(posedge clk100)
    n165965 <= n165964;
  initial
    n165965 = 1'b0;
  assign n165966 = hblank ? in_effect_1st_bg2 : effect_1st_bg2;
  always @(posedge clk100)
    n165967 <= n165966;
  initial
    n165967 = 1'b0;
  assign n165968 = hblank ? in_effect_1st_bg3 : effect_1st_bg3;
  always @(posedge clk100)
    n165969 <= n165968;
  initial
    n165969 = 1'b0;
  assign n165970 = hblank ? in_effect_1st_obj : effect_1st_obj;
  always @(posedge clk100)
    n165971 <= n165970;
  initial
    n165971 = 1'b0;
  assign n165972 = hblank ? in_effect_1st_bd : effect_1st_bd;
  always @(posedge clk100)
    n165973 <= n165972;
  initial
    n165973 = 1'b0;
  assign n165974 = hblank ? in_effect_2nd_bg0 : effect_2nd_bg0;
  always @(posedge clk100)
    n165975 <= n165974;
  initial
    n165975 = 1'b0;
  assign n165976 = hblank ? in_effect_2nd_bg1 : effect_2nd_bg1;
  always @(posedge clk100)
    n165977 <= n165976;
  initial
    n165977 = 1'b0;
  assign n165978 = hblank ? in_effect_2nd_bg2 : effect_2nd_bg2;
  always @(posedge clk100)
    n165979 <= n165978;
  initial
    n165979 = 1'b0;
  assign n165980 = hblank ? in_effect_2nd_bg3 : effect_2nd_bg3;
  always @(posedge clk100)
    n165981 <= n165980;
  initial
    n165981 = 1'b0;
  assign n165982 = hblank ? in_effect_2nd_obj : effect_2nd_obj;
  always @(posedge clk100)
    n165983 <= n165982;
  initial
    n165983 = 1'b0;
  assign n165984 = hblank ? in_effect_2nd_bd : effect_2nd_bd;
  always @(posedge clk100)
    n165985 <= n165984;
  initial
    n165985 = 1'b0;
  assign n165986 = hblank ? in_prio_bg0 : prio_bg0;
  always @(posedge clk100)
    n165987 <= n165986;
  initial
    n165987 = 2'b00;
  assign n165988 = hblank ? in_prio_bg1 : prio_bg1;
  always @(posedge clk100)
    n165989 <= n165988;
  initial
    n165989 = 2'b00;
  assign n165990 = hblank ? in_prio_bg2 : prio_bg2;
  always @(posedge clk100)
    n165991 <= n165990;
  initial
    n165991 = 2'b00;
  assign n165992 = hblank ? in_prio_bg3 : prio_bg3;
  always @(posedge clk100)
    n165993 <= n165992;
  initial
    n165993 = 2'b00;
  assign n165994 = hblank ? in_eva : eva;
  always @(posedge clk100)
    n165995 <= n165994;
  initial
    n165995 = 5'b00000;
  assign n165996 = hblank ? in_evb : evb;
  always @(posedge clk100)
    n165997 <= n165996;
  initial
    n165997 = 5'b00000;
  assign n165998 = hblank ? in_bldy : bldy;
  always @(posedge clk100)
    n165999 <= n165998;
  initial
    n165999 = 5'b00000;
  assign n166000 = hblank ? in_ena_bg0 : ena_bg0;
  always @(posedge clk100)
    n166001 <= n166000;
  initial
    n166001 = 1'b0;
  assign n166002 = hblank ? in_ena_bg1 : ena_bg1;
  always @(posedge clk100)
    n166003 <= n166002;
  initial
    n166003 = 1'b0;
  assign n166004 = hblank ? in_ena_bg2 : ena_bg2;
  always @(posedge clk100)
    n166005 <= n166004;
  initial
    n166005 = 1'b0;
  assign n166006 = hblank ? in_ena_bg3 : ena_bg3;
  always @(posedge clk100)
    n166007 <= n166006;
  initial
    n166007 = 1'b0;
  assign n166008 = hblank ? in_ena_obj : ena_obj;
  always @(posedge clk100)
    n166009 <= n166008;
  initial
    n166009 = 1'b0;
  always @(posedge clk100)
    n166010 <= n165121;
  always @(posedge clk100)
    n166011 <= n165126;
  always @(posedge clk100)
    n166012 <= n165131;
  always @(posedge clk100)
    n166013 <= n165133;
  initial
    n166013 = 1'b0;
  always @(posedge clk100)
    n166014 <= n165153;
  initial
    n166014 = 1'b0;
  always @(posedge clk100)
    n166015 <= n165174;
  initial
    n166015 = 1'b0;
  always @(posedge clk100)
    n166016 <= enable;
  always @(posedge clk100)
    n166017 <= xpos;
  always @(posedge clk100)
    n166018 <= ypos;
  always @(posedge clk100)
    n166019 <= pixeldata_bg0;
  initial
    n166019 = 16'b0000000000000000;
  always @(posedge clk100)
    n166020 <= pixeldata_bg1;
  initial
    n166020 = 16'b0000000000000000;
  always @(posedge clk100)
    n166021 <= pixeldata_bg2;
  initial
    n166021 = 16'b0000000000000000;
  always @(posedge clk100)
    n166022 <= pixeldata_bg3;
  initial
    n166022 = 16'b0000000000000000;
  always @(posedge clk100)
    n166023 <= pixeldata_obj;
  initial
    n166023 = 19'b0000000000000000000;
  always @(posedge clk100)
    n166024 <= n165290;
  initial
    n166024 = 6'b000000;
  always @(posedge clk100)
    n166025 <= n165252;
  always @(posedge clk100)
    n166026 <= enable_cycle1;
  always @(posedge clk100)
    n166027 <= xpos_cycle1;
  always @(posedge clk100)
    n166028 <= ypos_cycle1;
  always @(posedge clk100)
    n166029 <= pixeldata_bg0_cycle1;
  initial
    n166029 = 16'b0000000000000000;
  always @(posedge clk100)
    n166030 <= pixeldata_bg1_cycle1;
  initial
    n166030 = 16'b0000000000000000;
  always @(posedge clk100)
    n166031 <= pixeldata_bg2_cycle1;
  initial
    n166031 = 16'b0000000000000000;
  always @(posedge clk100)
    n166032 <= pixeldata_bg3_cycle1;
  initial
    n166032 = 16'b0000000000000000;
  always @(posedge clk100)
    n166033 <= pixeldata_obj_cycle1;
  initial
    n166033 = 19'b0000000000000000000;
  always @(posedge clk100)
    n166034 <= enables_cycle1;
  initial
    n166034 = 6'b000000;
  always @(posedge clk100)
    n166035 <= special_enable_cycle1;
  always @(posedge clk100)
    n166036 <= n165420;
  initial
    n166036 = 6'b000000;
  always @(posedge clk100)
    n166037 <= enable_cycle2;
  always @(posedge clk100)
    n166038 <= xpos_cycle2;
  always @(posedge clk100)
    n166039 <= ypos_cycle2;
  always @(posedge clk100)
    n166040 <= pixeldata_bg0_cycle2;
  initial
    n166040 = 16'b0000000000000000;
  always @(posedge clk100)
    n166041 <= pixeldata_bg1_cycle2;
  initial
    n166041 = 16'b0000000000000000;
  always @(posedge clk100)
    n166042 <= pixeldata_bg2_cycle2;
  initial
    n166042 = 16'b0000000000000000;
  always @(posedge clk100)
    n166043 <= pixeldata_bg3_cycle2;
  initial
    n166043 = 16'b0000000000000000;
  always @(posedge clk100)
    n166044 <= pixeldata_obj_cycle2;
  initial
    n166044 = 19'b0000000000000000000;
  always @(posedge clk100)
    n166045 <= topprio_cycle2;
  initial
    n166045 = 6'b000000;
  always @(posedge clk100)
    n166046 <= special_enable_cycle2;
  always @(posedge clk100)
    n166047 <= n165447;
  initial
    n166047 = 6'b000000;
  always @(posedge clk100)
    n166048 <= n165572;
  initial
    n166048 = 6'b000000;
  always @(posedge clk100)
    n166049 <= n165588;
  initial
    n166049 = 15'b000000000000000;
  always @(posedge clk100)
    n166050 <= enable_cycle3;
  always @(posedge clk100)
    n166051 <= xpos_cycle3;
  always @(posedge clk100)
    n166052 <= ypos_cycle3;
  always @(posedge clk100)
    n166053 <= pixeldata_bg0_cycle3;
  initial
    n166053 = 16'b0000000000000000;
  always @(posedge clk100)
    n166054 <= pixeldata_bg1_cycle3;
  initial
    n166054 = 16'b0000000000000000;
  always @(posedge clk100)
    n166055 <= pixeldata_bg2_cycle3;
  initial
    n166055 = 16'b0000000000000000;
  always @(posedge clk100)
    n166056 <= pixeldata_bg3_cycle3;
  initial
    n166056 = 16'b0000000000000000;
  always @(posedge clk100)
    n166057 <= pixeldata_obj_cycle3;
  initial
    n166057 = 19'b0000000000000000000;
  always @(posedge clk100)
    n166058 <= topprio_cycle3;
  always @(posedge clk100)
    n166059 <= n165641;
  initial
    n166059 = 2'b00;
  always @(posedge clk100)
    n166060 <= n165651;
  always @(posedge clk100)
    n166061 <= n165710;
  always @(posedge clk100)
    n166062 <= n165696;
  always @(posedge clk100)
    n166063 <= n165682;
  always @(posedge clk100)
    n166064 <= n165752;
  always @(posedge clk100)
    n166065 <= n165738;
  always @(posedge clk100)
    n166066 <= n165724;
  always @(posedge clk100)
    n166067 <= n165788;
  always @(posedge clk100)
    n166068 <= n165776;
  always @(posedge clk100)
    n166069 <= n165764;
  initial n165926 = 0;
  initial n165928 = 0;
  initial n165929 = 0;
  initial n166010 = 0;
  initial n166011 = 0;
  initial n166012 = 0;
  initial n166016 = 0;
  initial n166017 = 0;
  initial n166018 = 0;
  initial n166025 = 0;
  initial n166026 = 0;
  initial n166027 = 0;
  initial n166028 = 0;
  initial n166035 = 0;
  initial n166037 = 0;
  initial n166038 = 0;
  initial n166039 = 0;
  initial n166046 = 0;
  initial n166050 = 0;
  initial n166051 = 0;
  initial n166052 = 0;
  initial n166058 = 0;
  initial n166060 = 0;
  initial n166061 = 0;
  initial n166062 = 0;
  initial n166063 = 0;
  initial n166064 = 0;
  initial n166065 = 0;
  initial n166066 = 0;
  initial n166067 = 0;
  initial n166068 = 0;
  initial n166069 = 0;
endmodule
