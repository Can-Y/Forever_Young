// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module vdp_sprites_Bbehavioral_7
  (input  clk_sys,
   input  ce_vdp,
   input  ce_pix,
   input  ce_sp,
   input  sp64,
   input  [6:0] table_address,
   input  [2:0] char_high_bits,
   input  tall,
   input  wide,
   input  shift,
   input  smode_m1,
   input  smode_m3,
   input  smode_m4,
   output [13:0] vram_a,
   input  [7:0] vram_d,
   input  [8:0] x,
   input  [8:0] y,
   output collide,
   output overflow,
   output [3:0] color,
   input  ss_regs_set);
  wire [2:0] state;
  wire [6:0] count;
  wire [5:0] index;
  wire [13:0] data_address;
  wire ce_spload;
  wire [7:0] m2_flags;
  wire [7:0] enable;
  wire [63:0] spr_x;
  wire [63:0] spr_d0;
  wire [63:0] spr_d1;
  wire [63:0] spr_d2;
  wire [63:0] spr_d3;
  wire [31:0] spr_color;
  wire [7:0] spr_active;
  wire [3:0] \shifters_n1_shifter.color ;
  wire \shifters_n1_shifter.active ;
  wire [7:0] n20593;
  wire [7:0] n20594;
  wire n20595;
  wire n20597;
  wire n20599;
  wire n20600;
  wire n20601;
  wire n20602;
  wire n20604;
  wire n20605;
  wire n20606;
  wire n20607;
  wire n20609;
  wire n20611;
  wire n20612;
  wire n20613;
  wire n20614;
  wire n20615;
  wire n20617;
  wire n20619;
  wire n20620;
  wire n20621;
  wire n20622;
  wire [7:0] n20623;
  wire [7:0] n20624;
  wire [7:0] n20625;
  wire [7:0] n20626;
  wire [3:0] \shifters_n2_shifter.color ;
  wire \shifters_n2_shifter.active ;
  wire [7:0] n20629;
  wire [7:0] n20630;
  wire n20631;
  wire n20633;
  wire n20635;
  wire n20636;
  wire n20637;
  wire n20638;
  wire n20640;
  wire n20641;
  wire n20642;
  wire n20643;
  wire n20645;
  wire n20647;
  wire n20648;
  wire n20649;
  wire n20650;
  wire n20651;
  wire n20653;
  wire n20655;
  wire n20656;
  wire n20657;
  wire n20658;
  wire [7:0] n20659;
  wire [7:0] n20660;
  wire [7:0] n20661;
  wire [7:0] n20662;
  wire [3:0] \shifters_n3_shifter.color ;
  wire \shifters_n3_shifter.active ;
  wire [7:0] n20665;
  wire [7:0] n20666;
  wire n20667;
  wire n20669;
  wire n20671;
  wire n20672;
  wire n20673;
  wire n20674;
  wire n20676;
  wire n20677;
  wire n20678;
  wire n20679;
  wire n20681;
  wire n20683;
  wire n20684;
  wire n20685;
  wire n20686;
  wire n20687;
  wire n20689;
  wire n20691;
  wire n20692;
  wire n20693;
  wire n20694;
  wire [7:0] n20695;
  wire [7:0] n20696;
  wire [7:0] n20697;
  wire [7:0] n20698;
  wire [3:0] \shifters_n4_shifter.color ;
  wire \shifters_n4_shifter.active ;
  wire [7:0] n20701;
  wire [7:0] n20702;
  wire n20703;
  wire n20705;
  wire n20707;
  wire n20708;
  wire n20709;
  wire n20710;
  wire n20712;
  wire n20713;
  wire n20714;
  wire n20715;
  wire n20717;
  wire n20719;
  wire n20720;
  wire n20721;
  wire n20722;
  wire n20723;
  wire n20725;
  wire n20727;
  wire n20728;
  wire n20729;
  wire n20730;
  wire [7:0] n20731;
  wire [7:0] n20732;
  wire [7:0] n20733;
  wire [7:0] n20734;
  wire [3:0] \shifters_n5_shifter.color ;
  wire \shifters_n5_shifter.active ;
  wire [7:0] n20737;
  wire [7:0] n20738;
  wire n20739;
  wire n20741;
  wire n20743;
  wire n20744;
  wire n20745;
  wire n20746;
  wire n20748;
  wire n20749;
  wire n20750;
  wire n20751;
  wire n20753;
  wire n20755;
  wire n20756;
  wire n20757;
  wire n20758;
  wire n20759;
  wire n20761;
  wire n20763;
  wire n20764;
  wire n20765;
  wire n20766;
  wire [7:0] n20767;
  wire [7:0] n20768;
  wire [7:0] n20769;
  wire [7:0] n20770;
  wire [3:0] \shifters_n6_shifter.color ;
  wire \shifters_n6_shifter.active ;
  wire [7:0] n20773;
  wire [7:0] n20774;
  wire n20775;
  wire n20777;
  wire n20779;
  wire n20780;
  wire n20781;
  wire n20782;
  wire n20784;
  wire n20785;
  wire n20786;
  wire n20787;
  wire n20789;
  wire n20791;
  wire n20792;
  wire n20793;
  wire n20794;
  wire n20795;
  wire n20797;
  wire n20799;
  wire n20800;
  wire n20801;
  wire n20802;
  wire [7:0] n20803;
  wire [7:0] n20804;
  wire [7:0] n20805;
  wire [7:0] n20806;
  wire [3:0] \shifters_n7_shifter.color ;
  wire \shifters_n7_shifter.active ;
  wire [7:0] n20809;
  wire [7:0] n20810;
  wire n20811;
  wire n20813;
  wire n20815;
  wire n20816;
  wire n20817;
  wire n20818;
  wire n20820;
  wire n20821;
  wire n20822;
  wire n20823;
  wire n20825;
  wire n20827;
  wire n20828;
  wire n20829;
  wire n20830;
  wire n20831;
  wire n20833;
  wire n20835;
  wire n20836;
  wire n20837;
  wire n20838;
  wire [7:0] n20839;
  wire [7:0] n20840;
  wire [7:0] n20841;
  wire [7:0] n20842;
  wire [3:0] \shifters_n8_shifter.color ;
  wire \shifters_n8_shifter.active ;
  wire [7:0] n20845;
  wire [7:0] n20846;
  wire n20847;
  wire n20849;
  wire n20851;
  wire n20852;
  wire n20853;
  wire n20854;
  wire n20856;
  wire n20857;
  wire n20858;
  wire n20859;
  wire n20861;
  wire n20863;
  wire n20864;
  wire n20865;
  wire n20866;
  wire n20867;
  wire n20869;
  wire n20871;
  wire n20872;
  wire n20873;
  wire n20874;
  wire [7:0] n20875;
  wire [7:0] n20876;
  wire [7:0] n20877;
  wire [7:0] n20878;
  wire [3:0] n20881;
  wire [4:0] n20882;
  wire [11:0] n20883;
  wire [13:0] n20885;
  wire n20887;
  wire [4:0] n20888;
  wire [11:0] n20889;
  wire [13:0] n20891;
  wire n20893;
  wire [4:0] n20894;
  wire [11:0] n20895;
  wire [13:0] n20897;
  wire n20899;
  wire [4:0] n20900;
  wire [11:0] n20901;
  wire [13:0] n20903;
  wire n20905;
  wire n20907;
  wire n20909;
  wire [5:0] n20910;
  wire [7:0] n20912;
  wire [13:0] n20913;
  wire n20915;
  wire [5:0] n20916;
  wire [6:0] n20918;
  wire [12:0] n20919;
  wire [13:0] n20921;
  wire n20923;
  wire [5:0] n20924;
  wire [6:0] n20926;
  wire [12:0] n20927;
  wire [13:0] n20929;
  wire n20931;
  wire [11:0] n20932;
  wire [13:0] n20934;
  wire n20936;
  wire [11:0] n20937;
  wire [13:0] n20939;
  wire n20941;
  wire [11:0] n20942;
  wire [13:0] n20944;
  wire n20946;
  wire [11:0] n20947;
  wire [13:0] n20949;
  wire n20951;
  wire [12:0] n20953;
  reg [13:0] n20954;
  wire n20956;
  wire n21004;
  wire n21006;
  wire [8:0] n21008;
  wire n21010;
  wire [8:0] n21012;
  wire [8:0] n21013;
  wire [8:0] n21014;
  wire [3:0] n21015;
  wire n21017;
  wire n21018;
  wire n21019;
  wire n21020;
  wire n21021;
  wire [3:0] n21022;
  wire n21024;
  wire n21025;
  wire n21026;
  wire n21027;
  wire n21028;
  wire n21029;
  wire n21030;
  wire n21031;
  wire n21032;
  wire n21033;
  wire n21034;
  wire [3:0] n21035;
  wire [3:0] n21036;
  wire [3:0] n21037;
  wire [31:0] n21038;
  wire n21040;
  wire n21042;
  wire n21044;
  wire n21045;
  wire n21046;
  wire n21048;
  wire n21049;
  wire n21050;
  wire n21051;
  wire n21053;
  wire [31:0] n21054;
  wire n21056;
  wire [31:0] n21057;
  wire n21059;
  wire n21060;
  wire n21061;
  wire [2:0] n21064;
  wire n21066;
  wire [5:0] n21068;
  wire [2:0] n21070;
  wire [5:0] n21071;
  wire n21072;
  wire [2:0] n21073;
  wire [5:0] n21074;
  wire [3:0] n21075;
  wire [3:0] n21076;
  wire n21077;
  wire [2:0] n21079;
  wire [5:0] n21080;
  wire [3:0] n21081;
  wire [3:0] n21082;
  wire n21084;
  wire n21085;
  wire [6:0] n21086;
  wire n21087;
  wire n21088;
  wire n21089;
  wire n21090;
  wire n21092;
  wire [2:0] n21093;
  wire [2:0] n21095;
  wire [7:0] n21098;
  wire n21101;
  wire [2:0] n21102;
  wire [2:0] n21104;
  wire n21108;
  wire [2:0] n21109;
  wire [2:0] n21111;
  wire n21115;
  wire [2:0] n21116;
  wire [2:0] n21118;
  wire n21122;
  wire [2:0] n21123;
  wire [2:0] n21125;
  wire [2:0] n21128;
  wire [2:0] n21130;
  wire [5:0] n21135;
  wire [31:0] n21136;
  wire [31:0] n21138;
  wire [6:0] n21139;
  wire n21141;
  wire n21143;
  wire [3:0] n21144;
  wire n21146;
  wire n21147;
  wire n21148;
  wire n21149;
  wire n21150;
  wire n21151;
  wire n21152;
  wire n21153;
  wire n21154;
  wire n21155;
  wire n21156;
  wire [3:0] n21157;
  wire [3:0] n21158;
  wire [3:0] n21159;
  wire [31:0] n21160;
  wire n21162;
  wire [31:0] n21163;
  wire n21165;
  wire n21166;
  wire n21167;
  wire [2:0] n21170;
  wire n21172;
  wire [5:0] n21174;
  wire [2:0] n21176;
  wire [5:0] n21177;
  wire [2:0] n21178;
  wire [5:0] n21179;
  wire [3:0] n21180;
  wire [3:0] n21181;
  wire [2:0] n21182;
  wire [2:0] n21183;
  wire [2:0] n21185;
  wire [5:0] n21186;
  wire [3:0] n21187;
  wire [3:0] n21188;
  wire [2:0] n21189;
  wire [2:0] n21190;
  wire n21192;
  wire [6:0] n21193;
  wire n21194;
  wire n21195;
  wire n21196;
  wire [6:0] n21197;
  wire [6:0] n21198;
  wire n21200;
  wire n21202;
  wire n21203;
  wire n21204;
  wire [2:0] n21205;
  wire [2:0] n21207;
  wire [7:0] n21210;
  wire [2:0] n21212;
  wire [2:0] n21214;
  wire [7:0] n21217;
  wire [63:0] n21219;
  wire n21221;
  wire [2:0] n21222;
  wire [2:0] n21224;
  wire [2:0] n21227;
  wire [2:0] n21229;
  wire [2:0] n21233;
  wire [2:0] n21235;
  wire [2:0] n21239;
  wire [2:0] n21241;
  wire [6:0] n21244;
  wire [6:0] n21246;
  wire n21248;
  wire [2:0] n21249;
  wire [2:0] n21251;
  wire [63:0] n21254;
  wire [2:0] n21255;
  wire [2:0] n21257;
  wire [5:0] n21262;
  wire [31:0] n21263;
  wire [31:0] n21265;
  wire [6:0] n21266;
  wire n21268;
  wire [12:0] n21269;
  reg n21270;
  reg [2:0] n21282;
  reg [6:0] n21283;
  reg [5:0] n21284;
  wire [1:0] n21285;
  wire [1:0] n21286;
  reg [1:0] n21287;
  wire n21288;
  wire n21289;
  wire n21290;
  reg n21291;
  wire n21292;
  wire n21293;
  wire n21294;
  reg n21295;
  wire n21296;
  wire n21297;
  wire n21298;
  wire n21299;
  reg n21300;
  wire n21301;
  wire n21302;
  wire n21303;
  wire n21304;
  reg n21305;
  wire [4:0] n21306;
  wire [4:0] n21307;
  wire [4:0] n21308;
  wire [4:0] n21309;
  reg [4:0] n21310;
  wire [1:0] n21311;
  wire [1:0] n21312;
  wire [1:0] n21313;
  reg [1:0] n21314;
  wire n21315;
  wire n21316;
  reg n21317;
  reg [7:0] n21318;
  reg [7:0] n21319;
  reg [63:0] n21320;
  reg [63:0] n21321;
  reg [63:0] n21322;
  reg [63:0] n21323;
  reg [63:0] n21324;
  wire n21325;
  wire [2:0] n21327;
  wire [6:0] n21328;
  wire [5:0] n21329;
  wire [13:0] n21330;
  wire [13:0] n21331;
  wire [7:0] n21332;
  wire [7:0] n21333;
  wire [63:0] n21334;
  wire [63:0] n21335;
  wire [63:0] n21336;
  wire [63:0] n21337;
  wire [63:0] n21338;
  wire n21343;
  wire [2:0] n21345;
  wire [6:0] n21347;
  wire [5:0] n21349;
  wire [13:0] n21350;
  wire [7:0] n21351;
  wire [7:0] n21353;
  wire [63:0] n21354;
  wire [63:0] n21355;
  wire [63:0] n21356;
  wire [63:0] n21357;
  wire [63:0] n21358;
  wire n21362;
  wire [2:0] n21363;
  wire [6:0] n21364;
  wire [5:0] n21365;
  wire [13:0] n21366;
  wire [7:0] n21367;
  wire [7:0] n21368;
  wire [63:0] n21369;
  wire [63:0] n21370;
  wire [63:0] n21371;
  wire [63:0] n21372;
  wire [63:0] n21373;
  wire n21378;
  wire [2:0] n21380;
  wire [6:0] n21382;
  wire [5:0] n21384;
  wire [13:0] n21385;
  wire [7:0] n21386;
  wire [7:0] n21388;
  wire [63:0] n21389;
  wire [63:0] n21390;
  wire [63:0] n21391;
  wire [63:0] n21392;
  wire [63:0] n21393;
  wire [63:0] n21394;
  wire [63:0] n21395;
  wire [63:0] n21396;
  wire [63:0] n21397;
  wire [63:0] n21398;
  wire n21422;
  wire n21423;
  wire n21424;
  wire [3:0] n21426;
  wire [3:0] n21428;
  wire n21431;
  localparam [7:0] n21432 = 8'b00000000;
  wire n21434;
  wire n21435;
  wire n21436;
  wire [3:0] n21438;
  wire [3:0] n21439;
  wire n21440;
  wire n21441;
  wire n21443;
  wire n21444;
  wire n21445;
  wire [3:0] n21447;
  wire [3:0] n21448;
  wire n21449;
  wire n21450;
  wire n21452;
  wire n21453;
  wire n21454;
  wire [3:0] n21456;
  wire [3:0] n21457;
  wire n21458;
  wire n21459;
  wire n21461;
  wire n21462;
  wire n21463;
  wire [3:0] n21465;
  wire [3:0] n21466;
  wire n21467;
  wire n21468;
  wire n21470;
  wire n21471;
  wire n21472;
  wire [3:0] n21474;
  wire [3:0] n21475;
  wire n21476;
  wire n21477;
  wire n21479;
  wire n21480;
  wire n21481;
  wire [3:0] n21483;
  wire [3:0] n21484;
  wire n21485;
  wire n21486;
  wire n21487;
  wire n21488;
  wire n21489;
  wire n21490;
  wire [3:0] n21492;
  wire [3:0] n21493;
  wire n21494;
  wire [7:0] n21495;
  wire n21497;
  wire n21499;
  wire n21500;
  wire n21502;
  wire n21503;
  wire n21505;
  wire n21506;
  wire n21508;
  wire n21509;
  wire n21511;
  wire n21512;
  wire n21514;
  wire n21515;
  wire n21517;
  wire n21518;
  wire n21520;
  wire n21521;
  wire n21523;
  wire n21525;
  wire n21526;
  wire n21527;
  wire n21529;
  wire n21530;
  wire n21531;
  wire n21532;
  wire n21533;
  wire n21536;
  reg n21538;
  wire [31:0] n21547;
  wire [7:0] n21548;
  wire n21549;
  reg n21550;
  reg n21551;
  wire [3:0] n21552;
  reg [3:0] n21553;
  reg [2:0] n21554;
  reg [6:0] n21555;
  reg [5:0] n21556;
  reg [13:0] n21557;
  reg [7:0] n21558;
  reg [7:0] n21559;
  reg [63:0] n21560;
  reg [63:0] n21561;
  reg [63:0] n21562;
  reg [63:0] n21563;
  reg [63:0] n21564;
  wire n21565;
  wire n21566;
  wire n21567;
  wire n21568;
  wire n21569;
  wire n21570;
  wire n21571;
  wire n21572;
  wire n21573;
  wire n21574;
  wire n21575;
  wire n21576;
  wire n21577;
  wire n21578;
  wire n21579;
  wire n21580;
  wire n21581;
  wire n21582;
  wire [7:0] n21583;
  wire [7:0] n21584;
  wire [7:0] n21585;
  wire [7:0] n21586;
  wire [7:0] n21587;
  wire [7:0] n21588;
  wire [7:0] n21589;
  wire [7:0] n21590;
  wire [7:0] n21591;
  wire [7:0] n21592;
  wire [7:0] n21593;
  wire [7:0] n21594;
  wire [7:0] n21595;
  wire [7:0] n21596;
  wire [7:0] n21597;
  wire [7:0] n21598;
  wire [63:0] n21599;
  wire n21600;
  wire n21601;
  wire n21602;
  wire n21603;
  wire n21604;
  wire n21605;
  wire n21606;
  wire n21607;
  wire n21608;
  wire n21609;
  wire n21610;
  wire n21611;
  wire n21612;
  wire n21613;
  wire n21614;
  wire n21615;
  wire n21616;
  wire n21617;
  wire [7:0] n21618;
  wire [7:0] n21619;
  wire [7:0] n21620;
  wire [7:0] n21621;
  wire [7:0] n21622;
  wire [7:0] n21623;
  wire [7:0] n21624;
  wire [7:0] n21625;
  wire [7:0] n21626;
  wire [7:0] n21627;
  wire [7:0] n21628;
  wire [7:0] n21629;
  wire [7:0] n21630;
  wire [7:0] n21631;
  wire [7:0] n21632;
  wire [7:0] n21633;
  wire [63:0] n21634;
  wire n21635;
  wire n21636;
  wire n21637;
  wire n21638;
  wire n21639;
  wire n21640;
  wire n21641;
  wire n21642;
  wire n21643;
  wire n21644;
  wire n21645;
  wire n21646;
  wire n21647;
  wire n21648;
  wire n21649;
  wire n21650;
  wire n21651;
  wire n21652;
  wire [7:0] n21653;
  wire [7:0] n21654;
  wire [7:0] n21655;
  wire [7:0] n21656;
  wire [7:0] n21657;
  wire [7:0] n21658;
  wire [7:0] n21659;
  wire [7:0] n21660;
  wire [7:0] n21661;
  wire [7:0] n21662;
  wire [7:0] n21663;
  wire [7:0] n21664;
  wire [7:0] n21665;
  wire [7:0] n21666;
  wire [7:0] n21667;
  wire [7:0] n21668;
  wire [63:0] n21669;
  wire n21670;
  wire n21671;
  wire n21672;
  wire n21673;
  wire n21674;
  wire n21675;
  wire n21676;
  wire n21677;
  wire n21678;
  wire n21679;
  wire n21680;
  wire n21681;
  wire n21682;
  wire n21683;
  wire n21684;
  wire n21685;
  wire n21686;
  wire n21687;
  wire [7:0] n21688;
  wire [7:0] n21689;
  wire [7:0] n21690;
  wire [7:0] n21691;
  wire [7:0] n21692;
  wire [7:0] n21693;
  wire [7:0] n21694;
  wire [7:0] n21695;
  wire [7:0] n21696;
  wire [7:0] n21697;
  wire [7:0] n21698;
  wire [7:0] n21699;
  wire [7:0] n21700;
  wire [7:0] n21701;
  wire [7:0] n21702;
  wire [7:0] n21703;
  wire [63:0] n21704;
  wire n21705;
  wire n21706;
  wire n21707;
  wire n21708;
  wire n21709;
  wire n21710;
  wire n21711;
  wire n21712;
  wire n21713;
  wire n21714;
  wire n21715;
  wire n21716;
  wire n21717;
  wire n21718;
  wire n21719;
  wire n21720;
  wire n21721;
  wire n21722;
  wire [7:0] n21723;
  wire [7:0] n21724;
  wire [7:0] n21725;
  wire [7:0] n21726;
  wire [7:0] n21727;
  wire [7:0] n21728;
  wire [7:0] n21729;
  wire [7:0] n21730;
  wire [7:0] n21731;
  wire [7:0] n21732;
  wire [7:0] n21733;
  wire [7:0] n21734;
  wire [7:0] n21735;
  wire [7:0] n21736;
  wire [7:0] n21737;
  wire [7:0] n21738;
  wire [63:0] n21739;
  wire n21740;
  wire n21741;
  wire n21742;
  wire n21743;
  wire n21744;
  wire n21745;
  wire n21746;
  wire n21747;
  wire n21748;
  wire n21749;
  wire n21750;
  wire n21751;
  wire n21752;
  wire n21753;
  wire n21754;
  wire n21755;
  wire n21756;
  wire n21757;
  wire n21758;
  wire n21759;
  wire n21760;
  wire n21761;
  wire n21762;
  wire n21763;
  wire n21764;
  wire n21765;
  wire n21766;
  wire n21767;
  wire n21768;
  wire n21769;
  wire n21770;
  wire n21771;
  wire n21772;
  wire n21773;
  wire [7:0] n21774;
  wire n21775;
  wire n21776;
  wire n21777;
  wire n21778;
  wire n21779;
  wire n21780;
  wire n21781;
  wire n21782;
  wire n21783;
  wire n21784;
  wire n21785;
  wire n21786;
  wire n21787;
  wire n21788;
  wire n21789;
  wire n21790;
  wire n21791;
  wire n21792;
  wire [7:0] n21793;
  wire [7:0] n21794;
  wire [7:0] n21795;
  wire [7:0] n21796;
  wire [7:0] n21797;
  wire [7:0] n21798;
  wire [7:0] n21799;
  wire [7:0] n21800;
  wire [7:0] n21801;
  wire [7:0] n21802;
  wire [7:0] n21803;
  wire [7:0] n21804;
  wire [7:0] n21805;
  wire [7:0] n21806;
  wire [7:0] n21807;
  wire [7:0] n21808;
  wire [63:0] n21809;
  wire n21810;
  wire n21811;
  wire n21812;
  wire n21813;
  wire n21814;
  wire n21815;
  wire n21816;
  wire n21817;
  wire n21818;
  wire n21819;
  wire n21820;
  wire n21821;
  wire n21822;
  wire n21823;
  wire n21824;
  wire n21825;
  wire n21826;
  wire n21827;
  wire [7:0] n21828;
  wire [7:0] n21829;
  wire [7:0] n21830;
  wire [7:0] n21831;
  wire [7:0] n21832;
  wire [7:0] n21833;
  wire [7:0] n21834;
  wire [7:0] n21835;
  wire [7:0] n21836;
  wire [7:0] n21837;
  wire [7:0] n21838;
  wire [7:0] n21839;
  wire [7:0] n21840;
  wire [7:0] n21841;
  wire [7:0] n21842;
  wire [7:0] n21843;
  wire [63:0] n21844;
  wire n21845;
  wire n21846;
  wire n21847;
  wire n21848;
  wire n21849;
  wire n21850;
  wire n21851;
  wire n21852;
  wire n21853;
  wire n21854;
  wire n21855;
  wire n21856;
  wire n21857;
  wire n21858;
  wire n21859;
  wire n21860;
  wire n21861;
  wire n21862;
  wire [7:0] n21863;
  wire [7:0] n21864;
  wire [7:0] n21865;
  wire [7:0] n21866;
  wire [7:0] n21867;
  wire [7:0] n21868;
  wire [7:0] n21869;
  wire [7:0] n21870;
  wire [7:0] n21871;
  wire [7:0] n21872;
  wire [7:0] n21873;
  wire [7:0] n21874;
  wire [7:0] n21875;
  wire [7:0] n21876;
  wire [7:0] n21877;
  wire [7:0] n21878;
  wire [63:0] n21879;
  wire n21880;
  wire n21881;
  wire n21882;
  wire n21883;
  wire n21884;
  wire n21885;
  wire n21886;
  wire n21887;
  wire n21888;
  wire n21889;
  wire n21890;
  wire n21891;
  wire n21892;
  wire n21893;
  wire n21894;
  wire n21895;
  wire n21896;
  wire n21897;
  wire [7:0] n21898;
  wire [7:0] n21899;
  wire [7:0] n21900;
  wire [7:0] n21901;
  wire [7:0] n21902;
  wire [7:0] n21903;
  wire [7:0] n21904;
  wire [7:0] n21905;
  wire [7:0] n21906;
  wire [7:0] n21907;
  wire [7:0] n21908;
  wire [7:0] n21909;
  wire [7:0] n21910;
  wire [7:0] n21911;
  wire [7:0] n21912;
  wire [7:0] n21913;
  wire [63:0] n21914;
  wire n21915;
  wire n21916;
  wire n21917;
  wire n21918;
  wire n21919;
  wire n21920;
  wire n21921;
  wire n21922;
  wire n21923;
  wire n21924;
  wire n21925;
  wire n21926;
  wire n21927;
  wire n21928;
  wire n21929;
  wire n21930;
  wire n21931;
  wire n21932;
  wire [7:0] n21933;
  wire [7:0] n21934;
  wire [7:0] n21935;
  wire [7:0] n21936;
  wire [7:0] n21937;
  wire [7:0] n21938;
  wire [7:0] n21939;
  wire [7:0] n21940;
  wire [7:0] n21941;
  wire [7:0] n21942;
  wire [7:0] n21943;
  wire [7:0] n21944;
  wire [7:0] n21945;
  wire [7:0] n21946;
  wire [7:0] n21947;
  wire [7:0] n21948;
  wire [63:0] n21949;
  wire n21950;
  wire n21951;
  wire n21952;
  wire n21953;
  wire n21954;
  wire n21955;
  wire n21956;
  wire n21957;
  wire n21958;
  wire n21959;
  wire n21960;
  wire n21961;
  wire n21962;
  wire n21963;
  wire n21964;
  wire n21965;
  wire n21966;
  wire n21967;
  wire [7:0] n21968;
  wire [7:0] n21969;
  wire [7:0] n21970;
  wire [7:0] n21971;
  wire [7:0] n21972;
  wire [7:0] n21973;
  wire [7:0] n21974;
  wire [7:0] n21975;
  wire [7:0] n21976;
  wire [7:0] n21977;
  wire [7:0] n21978;
  wire [7:0] n21979;
  wire [7:0] n21980;
  wire [7:0] n21981;
  wire [7:0] n21982;
  wire [7:0] n21983;
  wire [63:0] n21984;
  wire n21985;
  wire n21986;
  wire n21987;
  wire n21988;
  wire n21989;
  wire n21990;
  wire n21991;
  wire n21992;
  wire n21993;
  wire n21994;
  wire n21995;
  wire n21996;
  wire n21997;
  wire n21998;
  wire n21999;
  wire n22000;
  wire n22001;
  wire n22002;
  wire [7:0] n22003;
  wire [7:0] n22004;
  wire [7:0] n22005;
  wire [7:0] n22006;
  wire [7:0] n22007;
  wire [7:0] n22008;
  wire [7:0] n22009;
  wire [7:0] n22010;
  wire [7:0] n22011;
  wire [7:0] n22012;
  wire [7:0] n22013;
  wire [7:0] n22014;
  wire [7:0] n22015;
  wire [7:0] n22016;
  wire [7:0] n22017;
  wire [7:0] n22018;
  wire [63:0] n22019;
  wire n22020;
  wire n22021;
  wire n22022;
  wire n22023;
  wire n22024;
  wire n22025;
  wire n22026;
  wire n22027;
  wire n22028;
  wire n22029;
  wire n22030;
  wire n22031;
  wire n22032;
  wire n22033;
  wire n22034;
  wire n22035;
  wire n22036;
  wire n22037;
  wire n22038;
  wire n22039;
  wire n22040;
  wire n22041;
  wire n22042;
  wire n22043;
  wire n22044;
  wire n22045;
  wire n22046;
  wire n22047;
  wire n22048;
  wire n22049;
  wire n22050;
  wire n22051;
  wire n22052;
  wire n22053;
  wire [7:0] n22054;
  assign vram_a = n20954; //(module output)
  assign collide = n21550; //(module output)
  assign overflow = n21551; //(module output)
  assign color = n21553; //(module output)
  // upstream/rtl/vdp_sprites:46
  assign state = n21554;
  // upstream/rtl/vdp_sprites:47
  assign count = n21555; // (signal)
  // upstream/rtl/vdp_sprites:48
  assign index = n21556; // (signal)
  // upstream/rtl/vdp_sprites:49
  assign data_address = n21557; // (signal)
  // upstream/rtl/vdp_sprites:50
  assign ce_spload = n20956; // (signal)
  // upstream/rtl/vdp_sprites:51
  assign m2_flags = n21558; // (signal)
  // upstream/rtl/vdp_sprites:56
  assign enable = n21559; // (signal)
  // upstream/rtl/vdp_sprites:57
  assign spr_x = n21560; // (signal)
  // upstream/rtl/vdp_sprites:58
  assign spr_d0 = n21561; // (signal)
  // upstream/rtl/vdp_sprites:59
  assign spr_d1 = n21562; // (signal)
  // upstream/rtl/vdp_sprites:60
  assign spr_d2 = n21563; // (signal)
  // upstream/rtl/vdp_sprites:61
  assign spr_d3 = n21564; // (signal)
  // upstream/rtl/vdp_sprites:64
  assign spr_color = n21547; // (signal)
  // upstream/rtl/vdp_sprites:65
  assign spr_active = n21548; // (signal)
  // upstream/rtl/vdp_sprites:71
  vpd_sprite_shifter_Bbehavioral shifters_n1_shifter (
    .clk_sys(clk_sys),
    .ce_pix(ce_pix),
    .x(n20593),
    .spr_x(n20594),
    .load(n20607),
    .x248(n20614),
    .x224(n20621),
    .m4(smode_m4),
    .wide_n(n20622),
    .spr_d0(n20623),
    .spr_d1(n20624),
    .spr_d2(n20625),
    .spr_d3(n20626),
    .ss_regs_set(ss_regs_set),
    .color(\shifters_n1_shifter.color ),
    .active(\shifters_n1_shifter.active ));
  // upstream/rtl/vdp_sprites:75
  assign n20593 = x[7:0]; // extract
  // upstream/rtl/vdp_sprites:76
  assign n20594 = spr_x[63:56]; // extract
  // upstream/rtl/vdp_sprites:82
  assign n20595 = ~shift;
  // upstream/rtl/vdp_sprites:82
  assign n20597 = $unsigned(x) < $unsigned(9'b011111111);
  // upstream/rtl/vdp_sprites:82
  assign n20599 = x == 9'b111111111;
  // upstream/rtl/vdp_sprites:82
  assign n20600 = n20597 | n20599;
  // upstream/rtl/vdp_sprites:82
  assign n20601 = n20600 & smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20602 = ~smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20604 = $unsigned(x) < $unsigned(9'b100000000);
  // upstream/rtl/vdp_sprites:83
  assign n20605 = n20604 & n20602;
  // upstream/rtl/vdp_sprites:82
  assign n20606 = n20601 | n20605;
  // upstream/rtl/vdp_sprites:82
  assign n20607 = n20606 & n20595;
  // upstream/rtl/vdp_sprites:84
  assign n20609 = $unsigned(x) < $unsigned(9'b011111000);
  // upstream/rtl/vdp_sprites:84
  assign n20611 = $unsigned(x) >= $unsigned(9'b111111000);
  // upstream/rtl/vdp_sprites:84
  assign n20612 = n20609 | n20611;
  // upstream/rtl/vdp_sprites:84
  assign n20613 = n20612 & shift;
  // upstream/rtl/vdp_sprites:84
  assign n20614 = smode_m4 & n20613;
  // upstream/rtl/vdp_sprites:85
  assign n20615 = ~smode_m4;
  // upstream/rtl/vdp_sprites:85
  assign n20617 = $unsigned(x) < $unsigned(9'b011011111);
  // upstream/rtl/vdp_sprites:85
  assign n20619 = $unsigned(x) >= $unsigned(9'b111100000);
  // upstream/rtl/vdp_sprites:85
  assign n20620 = n20617 | n20619;
  // upstream/rtl/vdp_sprites:85
  assign n20621 = n20620 & n20615;
  // upstream/rtl/vdp_sprites:87
  assign n20622 = ~wide;
  // upstream/rtl/vdp_sprites:88
  assign n20623 = spr_d0[63:56]; // extract
  // upstream/rtl/vdp_sprites:89
  assign n20624 = spr_d1[63:56]; // extract
  // upstream/rtl/vdp_sprites:90
  assign n20625 = spr_d2[63:56]; // extract
  // upstream/rtl/vdp_sprites:91
  assign n20626 = spr_d3[63:56]; // extract
  // upstream/rtl/vdp_sprites:71
  vpd_sprite_shifter_Bbehavioral shifters_n2_shifter (
    .clk_sys(clk_sys),
    .ce_pix(ce_pix),
    .x(n20629),
    .spr_x(n20630),
    .load(n20643),
    .x248(n20650),
    .x224(n20657),
    .m4(smode_m4),
    .wide_n(n20658),
    .spr_d0(n20659),
    .spr_d1(n20660),
    .spr_d2(n20661),
    .spr_d3(n20662),
    .ss_regs_set(ss_regs_set),
    .color(\shifters_n2_shifter.color ),
    .active(\shifters_n2_shifter.active ));
  // upstream/rtl/vdp_sprites:75
  assign n20629 = x[7:0]; // extract
  // upstream/rtl/vdp_sprites:76
  assign n20630 = spr_x[55:48]; // extract
  // upstream/rtl/vdp_sprites:82
  assign n20631 = ~shift;
  // upstream/rtl/vdp_sprites:82
  assign n20633 = $unsigned(x) < $unsigned(9'b011111111);
  // upstream/rtl/vdp_sprites:82
  assign n20635 = x == 9'b111111111;
  // upstream/rtl/vdp_sprites:82
  assign n20636 = n20633 | n20635;
  // upstream/rtl/vdp_sprites:82
  assign n20637 = n20636 & smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20638 = ~smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20640 = $unsigned(x) < $unsigned(9'b100000000);
  // upstream/rtl/vdp_sprites:83
  assign n20641 = n20640 & n20638;
  // upstream/rtl/vdp_sprites:82
  assign n20642 = n20637 | n20641;
  // upstream/rtl/vdp_sprites:82
  assign n20643 = n20642 & n20631;
  // upstream/rtl/vdp_sprites:84
  assign n20645 = $unsigned(x) < $unsigned(9'b011111000);
  // upstream/rtl/vdp_sprites:84
  assign n20647 = $unsigned(x) >= $unsigned(9'b111111000);
  // upstream/rtl/vdp_sprites:84
  assign n20648 = n20645 | n20647;
  // upstream/rtl/vdp_sprites:84
  assign n20649 = n20648 & shift;
  // upstream/rtl/vdp_sprites:84
  assign n20650 = smode_m4 & n20649;
  // upstream/rtl/vdp_sprites:85
  assign n20651 = ~smode_m4;
  // upstream/rtl/vdp_sprites:85
  assign n20653 = $unsigned(x) < $unsigned(9'b011011111);
  // upstream/rtl/vdp_sprites:85
  assign n20655 = $unsigned(x) >= $unsigned(9'b111100000);
  // upstream/rtl/vdp_sprites:85
  assign n20656 = n20653 | n20655;
  // upstream/rtl/vdp_sprites:85
  assign n20657 = n20656 & n20651;
  // upstream/rtl/vdp_sprites:87
  assign n20658 = ~wide;
  // upstream/rtl/vdp_sprites:88
  assign n20659 = spr_d0[55:48]; // extract
  // upstream/rtl/vdp_sprites:89
  assign n20660 = spr_d1[55:48]; // extract
  // upstream/rtl/vdp_sprites:90
  assign n20661 = spr_d2[55:48]; // extract
  // upstream/rtl/vdp_sprites:91
  assign n20662 = spr_d3[55:48]; // extract
  // upstream/rtl/vdp_sprites:71
  vpd_sprite_shifter_Bbehavioral shifters_n3_shifter (
    .clk_sys(clk_sys),
    .ce_pix(ce_pix),
    .x(n20665),
    .spr_x(n20666),
    .load(n20679),
    .x248(n20686),
    .x224(n20693),
    .m4(smode_m4),
    .wide_n(n20694),
    .spr_d0(n20695),
    .spr_d1(n20696),
    .spr_d2(n20697),
    .spr_d3(n20698),
    .ss_regs_set(ss_regs_set),
    .color(\shifters_n3_shifter.color ),
    .active(\shifters_n3_shifter.active ));
  // upstream/rtl/vdp_sprites:75
  assign n20665 = x[7:0]; // extract
  // upstream/rtl/vdp_sprites:76
  assign n20666 = spr_x[47:40]; // extract
  // upstream/rtl/vdp_sprites:82
  assign n20667 = ~shift;
  // upstream/rtl/vdp_sprites:82
  assign n20669 = $unsigned(x) < $unsigned(9'b011111111);
  // upstream/rtl/vdp_sprites:82
  assign n20671 = x == 9'b111111111;
  // upstream/rtl/vdp_sprites:82
  assign n20672 = n20669 | n20671;
  // upstream/rtl/vdp_sprites:82
  assign n20673 = n20672 & smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20674 = ~smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20676 = $unsigned(x) < $unsigned(9'b100000000);
  // upstream/rtl/vdp_sprites:83
  assign n20677 = n20676 & n20674;
  // upstream/rtl/vdp_sprites:82
  assign n20678 = n20673 | n20677;
  // upstream/rtl/vdp_sprites:82
  assign n20679 = n20678 & n20667;
  // upstream/rtl/vdp_sprites:84
  assign n20681 = $unsigned(x) < $unsigned(9'b011111000);
  // upstream/rtl/vdp_sprites:84
  assign n20683 = $unsigned(x) >= $unsigned(9'b111111000);
  // upstream/rtl/vdp_sprites:84
  assign n20684 = n20681 | n20683;
  // upstream/rtl/vdp_sprites:84
  assign n20685 = n20684 & shift;
  // upstream/rtl/vdp_sprites:84
  assign n20686 = smode_m4 & n20685;
  // upstream/rtl/vdp_sprites:85
  assign n20687 = ~smode_m4;
  // upstream/rtl/vdp_sprites:85
  assign n20689 = $unsigned(x) < $unsigned(9'b011011111);
  // upstream/rtl/vdp_sprites:85
  assign n20691 = $unsigned(x) >= $unsigned(9'b111100000);
  // upstream/rtl/vdp_sprites:85
  assign n20692 = n20689 | n20691;
  // upstream/rtl/vdp_sprites:85
  assign n20693 = n20692 & n20687;
  // upstream/rtl/vdp_sprites:87
  assign n20694 = ~wide;
  // upstream/rtl/vdp_sprites:88
  assign n20695 = spr_d0[47:40]; // extract
  // upstream/rtl/vdp_sprites:89
  assign n20696 = spr_d1[47:40]; // extract
  // upstream/rtl/vdp_sprites:90
  assign n20697 = spr_d2[47:40]; // extract
  // upstream/rtl/vdp_sprites:91
  assign n20698 = spr_d3[47:40]; // extract
  // upstream/rtl/vdp_sprites:71
  vpd_sprite_shifter_Bbehavioral shifters_n4_shifter (
    .clk_sys(clk_sys),
    .ce_pix(ce_pix),
    .x(n20701),
    .spr_x(n20702),
    .load(n20715),
    .x248(n20722),
    .x224(n20729),
    .m4(smode_m4),
    .wide_n(n20730),
    .spr_d0(n20731),
    .spr_d1(n20732),
    .spr_d2(n20733),
    .spr_d3(n20734),
    .ss_regs_set(ss_regs_set),
    .color(\shifters_n4_shifter.color ),
    .active(\shifters_n4_shifter.active ));
  // upstream/rtl/vdp_sprites:75
  assign n20701 = x[7:0]; // extract
  // upstream/rtl/vdp_sprites:76
  assign n20702 = spr_x[39:32]; // extract
  // upstream/rtl/vdp_sprites:82
  assign n20703 = ~shift;
  // upstream/rtl/vdp_sprites:82
  assign n20705 = $unsigned(x) < $unsigned(9'b011111111);
  // upstream/rtl/vdp_sprites:82
  assign n20707 = x == 9'b111111111;
  // upstream/rtl/vdp_sprites:82
  assign n20708 = n20705 | n20707;
  // upstream/rtl/vdp_sprites:82
  assign n20709 = n20708 & smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20710 = ~smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20712 = $unsigned(x) < $unsigned(9'b100000000);
  // upstream/rtl/vdp_sprites:83
  assign n20713 = n20712 & n20710;
  // upstream/rtl/vdp_sprites:82
  assign n20714 = n20709 | n20713;
  // upstream/rtl/vdp_sprites:82
  assign n20715 = n20714 & n20703;
  // upstream/rtl/vdp_sprites:84
  assign n20717 = $unsigned(x) < $unsigned(9'b011111000);
  // upstream/rtl/vdp_sprites:84
  assign n20719 = $unsigned(x) >= $unsigned(9'b111111000);
  // upstream/rtl/vdp_sprites:84
  assign n20720 = n20717 | n20719;
  // upstream/rtl/vdp_sprites:84
  assign n20721 = n20720 & shift;
  // upstream/rtl/vdp_sprites:84
  assign n20722 = smode_m4 & n20721;
  // upstream/rtl/vdp_sprites:85
  assign n20723 = ~smode_m4;
  // upstream/rtl/vdp_sprites:85
  assign n20725 = $unsigned(x) < $unsigned(9'b011011111);
  // upstream/rtl/vdp_sprites:85
  assign n20727 = $unsigned(x) >= $unsigned(9'b111100000);
  // upstream/rtl/vdp_sprites:85
  assign n20728 = n20725 | n20727;
  // upstream/rtl/vdp_sprites:85
  assign n20729 = n20728 & n20723;
  // upstream/rtl/vdp_sprites:87
  assign n20730 = ~wide;
  // upstream/rtl/vdp_sprites:88
  assign n20731 = spr_d0[39:32]; // extract
  // upstream/rtl/vdp_sprites:89
  assign n20732 = spr_d1[39:32]; // extract
  // upstream/rtl/vdp_sprites:90
  assign n20733 = spr_d2[39:32]; // extract
  // upstream/rtl/vdp_sprites:91
  assign n20734 = spr_d3[39:32]; // extract
  // upstream/rtl/vdp_sprites:71
  vpd_sprite_shifter_Bbehavioral shifters_n5_shifter (
    .clk_sys(clk_sys),
    .ce_pix(ce_pix),
    .x(n20737),
    .spr_x(n20738),
    .load(n20751),
    .x248(n20758),
    .x224(n20765),
    .m4(smode_m4),
    .wide_n(n20766),
    .spr_d0(n20767),
    .spr_d1(n20768),
    .spr_d2(n20769),
    .spr_d3(n20770),
    .ss_regs_set(ss_regs_set),
    .color(\shifters_n5_shifter.color ),
    .active(\shifters_n5_shifter.active ));
  // upstream/rtl/vdp_sprites:75
  assign n20737 = x[7:0]; // extract
  // upstream/rtl/vdp_sprites:76
  assign n20738 = spr_x[31:24]; // extract
  // upstream/rtl/vdp_sprites:82
  assign n20739 = ~shift;
  // upstream/rtl/vdp_sprites:82
  assign n20741 = $unsigned(x) < $unsigned(9'b011111111);
  // upstream/rtl/vdp_sprites:82
  assign n20743 = x == 9'b111111111;
  // upstream/rtl/vdp_sprites:82
  assign n20744 = n20741 | n20743;
  // upstream/rtl/vdp_sprites:82
  assign n20745 = n20744 & smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20746 = ~smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20748 = $unsigned(x) < $unsigned(9'b100000000);
  // upstream/rtl/vdp_sprites:83
  assign n20749 = n20748 & n20746;
  // upstream/rtl/vdp_sprites:82
  assign n20750 = n20745 | n20749;
  // upstream/rtl/vdp_sprites:82
  assign n20751 = n20750 & n20739;
  // upstream/rtl/vdp_sprites:84
  assign n20753 = $unsigned(x) < $unsigned(9'b011111000);
  // upstream/rtl/vdp_sprites:84
  assign n20755 = $unsigned(x) >= $unsigned(9'b111111000);
  // upstream/rtl/vdp_sprites:84
  assign n20756 = n20753 | n20755;
  // upstream/rtl/vdp_sprites:84
  assign n20757 = n20756 & shift;
  // upstream/rtl/vdp_sprites:84
  assign n20758 = smode_m4 & n20757;
  // upstream/rtl/vdp_sprites:85
  assign n20759 = ~smode_m4;
  // upstream/rtl/vdp_sprites:85
  assign n20761 = $unsigned(x) < $unsigned(9'b011011111);
  // upstream/rtl/vdp_sprites:85
  assign n20763 = $unsigned(x) >= $unsigned(9'b111100000);
  // upstream/rtl/vdp_sprites:85
  assign n20764 = n20761 | n20763;
  // upstream/rtl/vdp_sprites:85
  assign n20765 = n20764 & n20759;
  // upstream/rtl/vdp_sprites:87
  assign n20766 = ~wide;
  // upstream/rtl/vdp_sprites:88
  assign n20767 = spr_d0[31:24]; // extract
  // upstream/rtl/vdp_sprites:89
  assign n20768 = spr_d1[31:24]; // extract
  // upstream/rtl/vdp_sprites:90
  assign n20769 = spr_d2[31:24]; // extract
  // upstream/rtl/vdp_sprites:91
  assign n20770 = spr_d3[31:24]; // extract
  // upstream/rtl/vdp_sprites:71
  vpd_sprite_shifter_Bbehavioral shifters_n6_shifter (
    .clk_sys(clk_sys),
    .ce_pix(ce_pix),
    .x(n20773),
    .spr_x(n20774),
    .load(n20787),
    .x248(n20794),
    .x224(n20801),
    .m4(smode_m4),
    .wide_n(n20802),
    .spr_d0(n20803),
    .spr_d1(n20804),
    .spr_d2(n20805),
    .spr_d3(n20806),
    .ss_regs_set(ss_regs_set),
    .color(\shifters_n6_shifter.color ),
    .active(\shifters_n6_shifter.active ));
  // upstream/rtl/vdp_sprites:75
  assign n20773 = x[7:0]; // extract
  // upstream/rtl/vdp_sprites:76
  assign n20774 = spr_x[23:16]; // extract
  // upstream/rtl/vdp_sprites:82
  assign n20775 = ~shift;
  // upstream/rtl/vdp_sprites:82
  assign n20777 = $unsigned(x) < $unsigned(9'b011111111);
  // upstream/rtl/vdp_sprites:82
  assign n20779 = x == 9'b111111111;
  // upstream/rtl/vdp_sprites:82
  assign n20780 = n20777 | n20779;
  // upstream/rtl/vdp_sprites:82
  assign n20781 = n20780 & smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20782 = ~smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20784 = $unsigned(x) < $unsigned(9'b100000000);
  // upstream/rtl/vdp_sprites:83
  assign n20785 = n20784 & n20782;
  // upstream/rtl/vdp_sprites:82
  assign n20786 = n20781 | n20785;
  // upstream/rtl/vdp_sprites:82
  assign n20787 = n20786 & n20775;
  // upstream/rtl/vdp_sprites:84
  assign n20789 = $unsigned(x) < $unsigned(9'b011111000);
  // upstream/rtl/vdp_sprites:84
  assign n20791 = $unsigned(x) >= $unsigned(9'b111111000);
  // upstream/rtl/vdp_sprites:84
  assign n20792 = n20789 | n20791;
  // upstream/rtl/vdp_sprites:84
  assign n20793 = n20792 & shift;
  // upstream/rtl/vdp_sprites:84
  assign n20794 = smode_m4 & n20793;
  // upstream/rtl/vdp_sprites:85
  assign n20795 = ~smode_m4;
  // upstream/rtl/vdp_sprites:85
  assign n20797 = $unsigned(x) < $unsigned(9'b011011111);
  // upstream/rtl/vdp_sprites:85
  assign n20799 = $unsigned(x) >= $unsigned(9'b111100000);
  // upstream/rtl/vdp_sprites:85
  assign n20800 = n20797 | n20799;
  // upstream/rtl/vdp_sprites:85
  assign n20801 = n20800 & n20795;
  // upstream/rtl/vdp_sprites:87
  assign n20802 = ~wide;
  // upstream/rtl/vdp_sprites:88
  assign n20803 = spr_d0[23:16]; // extract
  // upstream/rtl/vdp_sprites:89
  assign n20804 = spr_d1[23:16]; // extract
  // upstream/rtl/vdp_sprites:90
  assign n20805 = spr_d2[23:16]; // extract
  // upstream/rtl/vdp_sprites:91
  assign n20806 = spr_d3[23:16]; // extract
  // upstream/rtl/vdp_sprites:71
  vpd_sprite_shifter_Bbehavioral shifters_n7_shifter (
    .clk_sys(clk_sys),
    .ce_pix(ce_pix),
    .x(n20809),
    .spr_x(n20810),
    .load(n20823),
    .x248(n20830),
    .x224(n20837),
    .m4(smode_m4),
    .wide_n(n20838),
    .spr_d0(n20839),
    .spr_d1(n20840),
    .spr_d2(n20841),
    .spr_d3(n20842),
    .ss_regs_set(ss_regs_set),
    .color(\shifters_n7_shifter.color ),
    .active(\shifters_n7_shifter.active ));
  // upstream/rtl/vdp_sprites:75
  assign n20809 = x[7:0]; // extract
  // upstream/rtl/vdp_sprites:76
  assign n20810 = spr_x[15:8]; // extract
  // upstream/rtl/vdp_sprites:82
  assign n20811 = ~shift;
  // upstream/rtl/vdp_sprites:82
  assign n20813 = $unsigned(x) < $unsigned(9'b011111111);
  // upstream/rtl/vdp_sprites:82
  assign n20815 = x == 9'b111111111;
  // upstream/rtl/vdp_sprites:82
  assign n20816 = n20813 | n20815;
  // upstream/rtl/vdp_sprites:82
  assign n20817 = n20816 & smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20818 = ~smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20820 = $unsigned(x) < $unsigned(9'b100000000);
  // upstream/rtl/vdp_sprites:83
  assign n20821 = n20820 & n20818;
  // upstream/rtl/vdp_sprites:82
  assign n20822 = n20817 | n20821;
  // upstream/rtl/vdp_sprites:82
  assign n20823 = n20822 & n20811;
  // upstream/rtl/vdp_sprites:84
  assign n20825 = $unsigned(x) < $unsigned(9'b011111000);
  // upstream/rtl/vdp_sprites:84
  assign n20827 = $unsigned(x) >= $unsigned(9'b111111000);
  // upstream/rtl/vdp_sprites:84
  assign n20828 = n20825 | n20827;
  // upstream/rtl/vdp_sprites:84
  assign n20829 = n20828 & shift;
  // upstream/rtl/vdp_sprites:84
  assign n20830 = smode_m4 & n20829;
  // upstream/rtl/vdp_sprites:85
  assign n20831 = ~smode_m4;
  // upstream/rtl/vdp_sprites:85
  assign n20833 = $unsigned(x) < $unsigned(9'b011011111);
  // upstream/rtl/vdp_sprites:85
  assign n20835 = $unsigned(x) >= $unsigned(9'b111100000);
  // upstream/rtl/vdp_sprites:85
  assign n20836 = n20833 | n20835;
  // upstream/rtl/vdp_sprites:85
  assign n20837 = n20836 & n20831;
  // upstream/rtl/vdp_sprites:87
  assign n20838 = ~wide;
  // upstream/rtl/vdp_sprites:88
  assign n20839 = spr_d0[15:8]; // extract
  // upstream/rtl/vdp_sprites:89
  assign n20840 = spr_d1[15:8]; // extract
  // upstream/rtl/vdp_sprites:90
  assign n20841 = spr_d2[15:8]; // extract
  // upstream/rtl/vdp_sprites:91
  assign n20842 = spr_d3[15:8]; // extract
  // upstream/rtl/vdp_sprites:71
  vpd_sprite_shifter_Bbehavioral shifters_n8_shifter (
    .clk_sys(clk_sys),
    .ce_pix(ce_pix),
    .x(n20845),
    .spr_x(n20846),
    .load(n20859),
    .x248(n20866),
    .x224(n20873),
    .m4(smode_m4),
    .wide_n(n20874),
    .spr_d0(n20875),
    .spr_d1(n20876),
    .spr_d2(n20877),
    .spr_d3(n20878),
    .ss_regs_set(ss_regs_set),
    .color(\shifters_n8_shifter.color ),
    .active(\shifters_n8_shifter.active ));
  // upstream/rtl/vdp_sprites:75
  assign n20845 = x[7:0]; // extract
  // upstream/rtl/vdp_sprites:76
  assign n20846 = spr_x[7:0]; // extract
  // upstream/rtl/vdp_sprites:82
  assign n20847 = ~shift;
  // upstream/rtl/vdp_sprites:82
  assign n20849 = $unsigned(x) < $unsigned(9'b011111111);
  // upstream/rtl/vdp_sprites:82
  assign n20851 = x == 9'b111111111;
  // upstream/rtl/vdp_sprites:82
  assign n20852 = n20849 | n20851;
  // upstream/rtl/vdp_sprites:82
  assign n20853 = n20852 & smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20854 = ~smode_m4;
  // upstream/rtl/vdp_sprites:83
  assign n20856 = $unsigned(x) < $unsigned(9'b100000000);
  // upstream/rtl/vdp_sprites:83
  assign n20857 = n20856 & n20854;
  // upstream/rtl/vdp_sprites:82
  assign n20858 = n20853 | n20857;
  // upstream/rtl/vdp_sprites:82
  assign n20859 = n20858 & n20847;
  // upstream/rtl/vdp_sprites:84
  assign n20861 = $unsigned(x) < $unsigned(9'b011111000);
  // upstream/rtl/vdp_sprites:84
  assign n20863 = $unsigned(x) >= $unsigned(9'b111111000);
  // upstream/rtl/vdp_sprites:84
  assign n20864 = n20861 | n20863;
  // upstream/rtl/vdp_sprites:84
  assign n20865 = n20864 & shift;
  // upstream/rtl/vdp_sprites:84
  assign n20866 = smode_m4 & n20865;
  // upstream/rtl/vdp_sprites:85
  assign n20867 = ~smode_m4;
  // upstream/rtl/vdp_sprites:85
  assign n20869 = $unsigned(x) < $unsigned(9'b011011111);
  // upstream/rtl/vdp_sprites:85
  assign n20871 = $unsigned(x) >= $unsigned(9'b111100000);
  // upstream/rtl/vdp_sprites:85
  assign n20872 = n20869 | n20871;
  // upstream/rtl/vdp_sprites:85
  assign n20873 = n20872 & n20867;
  // upstream/rtl/vdp_sprites:87
  assign n20874 = ~wide;
  // upstream/rtl/vdp_sprites:88
  assign n20875 = spr_d0[7:0]; // extract
  // upstream/rtl/vdp_sprites:89
  assign n20876 = spr_d1[7:0]; // extract
  // upstream/rtl/vdp_sprites:90
  assign n20877 = spr_d2[7:0]; // extract
  // upstream/rtl/vdp_sprites:91
  assign n20878 = spr_d3[7:0]; // extract
  // upstream/rtl/vdp_sprites:99
  assign n20881 = {smode_m4, state};
  // upstream/rtl/vdp_sprites:100
  assign n20882 = index[4:0]; // extract
  // upstream/rtl/vdp_sprites:100
  assign n20883 = {table_address, n20882};
  // upstream/rtl/vdp_sprites:100
  assign n20885 = {n20883, 2'b00};
  // upstream/rtl/vdp_sprites:100
  assign n20887 = n20881 == 4'b0001;
  // upstream/rtl/vdp_sprites:101
  assign n20888 = index[4:0]; // extract
  // upstream/rtl/vdp_sprites:101
  assign n20889 = {table_address, n20888};
  // upstream/rtl/vdp_sprites:101
  assign n20891 = {n20889, 2'b10};
  // upstream/rtl/vdp_sprites:101
  assign n20893 = n20881 == 4'b0010;
  // upstream/rtl/vdp_sprites:102
  assign n20894 = index[4:0]; // extract
  // upstream/rtl/vdp_sprites:102
  assign n20895 = {table_address, n20894};
  // upstream/rtl/vdp_sprites:102
  assign n20897 = {n20895, 2'b01};
  // upstream/rtl/vdp_sprites:102
  assign n20899 = n20881 == 4'b0011;
  // upstream/rtl/vdp_sprites:103
  assign n20900 = index[4:0]; // extract
  // upstream/rtl/vdp_sprites:103
  assign n20901 = {table_address, n20900};
  // upstream/rtl/vdp_sprites:103
  assign n20903 = {n20901, 2'b11};
  // upstream/rtl/vdp_sprites:103
  assign n20905 = n20881 == 4'b0100;
  // upstream/rtl/vdp_sprites:104
  assign n20907 = n20881 == 4'b0101;
  // upstream/rtl/vdp_sprites:105
  assign n20909 = n20881 == 4'b0110;
  // upstream/rtl/vdp_sprites:107
  assign n20910 = table_address[6:1]; // extract
  // upstream/rtl/vdp_sprites:107
  assign n20912 = {n20910, 2'b00};
  // upstream/rtl/vdp_sprites:107
  assign n20913 = {n20912, index};
  // upstream/rtl/vdp_sprites:107
  assign n20915 = n20881 == 4'b1001;
  // upstream/rtl/vdp_sprites:108
  assign n20916 = table_address[6:1]; // extract
  // upstream/rtl/vdp_sprites:108
  assign n20918 = {n20916, 1'b1};
  // upstream/rtl/vdp_sprites:108
  assign n20919 = {n20918, index};
  // upstream/rtl/vdp_sprites:108
  assign n20921 = {n20919, 1'b1};
  // upstream/rtl/vdp_sprites:108
  assign n20923 = n20881 == 4'b1010;
  // upstream/rtl/vdp_sprites:109
  assign n20924 = table_address[6:1]; // extract
  // upstream/rtl/vdp_sprites:109
  assign n20926 = {n20924, 1'b1};
  // upstream/rtl/vdp_sprites:109
  assign n20927 = {n20926, index};
  // upstream/rtl/vdp_sprites:109
  assign n20929 = {n20927, 1'b0};
  // upstream/rtl/vdp_sprites:109
  assign n20931 = n20881 == 4'b1011;
  // upstream/rtl/vdp_sprites:110
  assign n20932 = data_address[13:2]; // extract
  // upstream/rtl/vdp_sprites:110
  assign n20934 = {n20932, 2'b00};
  // upstream/rtl/vdp_sprites:110
  assign n20936 = n20881 == 4'b1100;
  // upstream/rtl/vdp_sprites:111
  assign n20937 = data_address[13:2]; // extract
  // upstream/rtl/vdp_sprites:111
  assign n20939 = {n20937, 2'b01};
  // upstream/rtl/vdp_sprites:111
  assign n20941 = n20881 == 4'b1101;
  // upstream/rtl/vdp_sprites:112
  assign n20942 = data_address[13:2]; // extract
  // upstream/rtl/vdp_sprites:112
  assign n20944 = {n20942, 2'b10};
  // upstream/rtl/vdp_sprites:112
  assign n20946 = n20881 == 4'b1110;
  // upstream/rtl/vdp_sprites:113
  assign n20947 = data_address[13:2]; // extract
  // upstream/rtl/vdp_sprites:113
  assign n20949 = {n20947, 2'b11};
  // upstream/rtl/vdp_sprites:113
  assign n20951 = n20881 == 4'b1111;
  // upstream/rtl/vdp_sprites:99
  assign n20953 = {n20951, n20946, n20941, n20936, n20931, n20923, n20915, n20909, n20907, n20905, n20899, n20893, n20887};
  // upstream/rtl/vdp_sprites:99
  always @*
    case (n20953)
      13'b1000000000000: n20954 = n20949;
      13'b0100000000000: n20954 = n20944;
      13'b0010000000000: n20954 = n20939;
      13'b0001000000000: n20954 = n20934;
      13'b0000100000000: n20954 = n20929;
      13'b0000010000000: n20954 = n20921;
      13'b0000001000000: n20954 = n20913;
      13'b0000000100000: n20954 = data_address;
      13'b0000000010000: n20954 = data_address;
      13'b0000000001000: n20954 = n20903;
      13'b0000000000100: n20954 = n20897;
      13'b0000000000010: n20954 = n20891;
      13'b0000000000001: n20954 = n20885;
      default: n20954 = 14'b00000000000000;
    endcase
  // upstream/rtl/vdp_sprites:117
  assign n20956 = 1'b1 ? ce_vdp : ce_sp;
  // upstream/rtl/vdp_sprites:142
  assign n21004 = x == 9'b100000001;
  // upstream/rtl/vdp_sprites:151
  assign n21006 = x == 9'b111110000;
  // upstream/rtl/vdp_sprites:156
  assign n21008 = {1'b0, vram_d};
  // upstream/rtl/vdp_sprites:157
  assign n21010 = $unsigned(n21008) >= $unsigned(9'b011110000);
  // upstream/rtl/vdp_sprites:158
  assign n21012 = n21008 - 9'b100000000;
  // upstream/rtl/vdp_sprites:157
  assign n21013 = n21010 ? n21012 : n21008;
  // upstream/rtl/vdp_sprites:160
  assign n21014 = y - n21013;
  // upstream/rtl/vdp_sprites:163
  assign n21015 = {smode_m4, state};
  // upstream/rtl/vdp_sprites:165
  assign n21017 = n21013 == 9'b011010000;
  // upstream/rtl/vdp_sprites:165
  assign n21018 = ~smode_m1;
  // upstream/rtl/vdp_sprites:165
  assign n21019 = n21018 & n21017;
  // upstream/rtl/vdp_sprites:165
  assign n21020 = ~smode_m3;
  // upstream/rtl/vdp_sprites:165
  assign n21021 = n21020 & n21019;
  // upstream/rtl/vdp_sprites:168
  assign n21022 = n21014[8:5]; // extract
  // upstream/rtl/vdp_sprites:168
  assign n21024 = n21022 == 4'b0000;
  // upstream/rtl/vdp_sprites:169
  assign n21025 = n21014[4]; // extract
  // upstream/rtl/vdp_sprites:169
  assign n21026 = ~n21025;
  // upstream/rtl/vdp_sprites:169
  assign n21027 = wide & tall;
  // upstream/rtl/vdp_sprites:169
  assign n21028 = n21026 | n21027;
  // upstream/rtl/vdp_sprites:168
  assign n21029 = n21028 & n21024;
  // upstream/rtl/vdp_sprites:170
  assign n21030 = n21014[3]; // extract
  // upstream/rtl/vdp_sprites:170
  assign n21031 = ~n21030;
  // upstream/rtl/vdp_sprites:170
  assign n21032 = n21031 | tall;
  // upstream/rtl/vdp_sprites:170
  assign n21033 = n21032 | wide;
  // upstream/rtl/vdp_sprites:169
  assign n21034 = n21033 & n21029;
  // upstream/rtl/vdp_sprites:172
  assign n21035 = n21014[4:1]; // extract
  // upstream/rtl/vdp_sprites:174
  assign n21036 = n21014[3:0]; // extract
  // upstream/rtl/vdp_sprites:171
  assign n21037 = wide ? n21035 : n21036;
  // upstream/rtl/vdp_sprites:176
  assign n21038 = {25'b0, count};  // uext
  // upstream/rtl/vdp_sprites:176
  assign n21040 = $signed(n21038) >= $signed(32'b00000000000000000000000000001000);
  // upstream/rtl/vdp_sprites:176
  assign n21042 = $unsigned(y) < $unsigned(9'b011000000);
  // upstream/rtl/vdp_sprites:176
  assign n21044 = $unsigned(y) < $unsigned(9'b011100000);
  // upstream/rtl/vdp_sprites:176
  assign n21045 = smode_m1 & n21044;
  // upstream/rtl/vdp_sprites:176
  assign n21046 = n21042 | n21045;
  // upstream/rtl/vdp_sprites:176
  assign n21048 = $unsigned(y) < $unsigned(9'b011110000);
  // upstream/rtl/vdp_sprites:176
  assign n21049 = smode_m3 & n21048;
  // upstream/rtl/vdp_sprites:176
  assign n21050 = n21046 | n21049;
  // upstream/rtl/vdp_sprites:176
  assign n21051 = n21050 & n21040;
  // upstream/rtl/vdp_sprites:168
  assign n21053 = n21072 ? 1'b1 : n21551;
  // upstream/rtl/vdp_sprites:179
  assign n21054 = {25'b0, count};  // uext
  // upstream/rtl/vdp_sprites:179
  assign n21056 = $signed(n21054) < $signed(32'b00000000000000000000000000001000);
  // upstream/rtl/vdp_sprites:179
  assign n21057 = {25'b0, count};  // uext
  // upstream/rtl/vdp_sprites:179
  assign n21059 = $signed(n21057) < $signed(32'b00000000000000000000000000001000);
  // upstream/rtl/vdp_sprites:179
  assign n21060 = n21059 | sp64;
  // upstream/rtl/vdp_sprites:179
  assign n21061 = n21060 & n21056;
  // upstream/rtl/vdp_sprites:179
  assign n21064 = n21061 ? 3'b010 : 3'b000;
  // upstream/rtl/vdp_sprites:185
  assign n21066 = $unsigned(index) < $unsigned(6'b111111);
  // upstream/rtl/vdp_sprites:186
  assign n21068 = index + 6'b000001;
  // upstream/rtl/vdp_sprites:185
  assign n21070 = n21066 ? state : 3'b000;
  // upstream/rtl/vdp_sprites:185
  assign n21071 = n21066 ? n21068 : index;
  // upstream/rtl/vdp_sprites:168
  assign n21072 = n21051 & n21034;
  // upstream/rtl/vdp_sprites:168
  assign n21073 = n21034 ? n21064 : n21070;
  // upstream/rtl/vdp_sprites:168
  assign n21074 = n21034 ? index : n21071;
  // upstream/rtl/vdp_sprites:49
  assign n21075 = data_address[5:2]; // extract
  // upstream/rtl/vdp_sprites:168
  assign n21076 = n21034 ? n21037 : n21075;
  // upstream/rtl/vdp_sprites:165
  assign n21077 = n21021 ? n21551 : n21053;
  // upstream/rtl/vdp_sprites:165
  assign n21079 = n21021 ? 3'b000 : n21073;
  // upstream/rtl/vdp_sprites:165
  assign n21080 = n21021 ? index : n21074;
  // upstream/rtl/vdp_sprites:49
  assign n21081 = data_address[5:2]; // extract
  // upstream/rtl/vdp_sprites:165
  assign n21082 = n21021 ? n21081 : n21076;
  // upstream/rtl/vdp_sprites:164
  assign n21084 = n21015 == 4'b1001;
  // upstream/rtl/vdp_sprites:193
  assign n21085 = char_high_bits[2]; // extract
  // upstream/rtl/vdp_sprites:194
  assign n21086 = vram_d[7:1]; // extract
  // upstream/rtl/vdp_sprites:195
  assign n21087 = ~tall;
  // upstream/rtl/vdp_sprites:197
  assign n21088 = vram_d[0]; // extract
  // upstream/rtl/vdp_sprites:49
  assign n21089 = data_address[5]; // extract
  // upstream/rtl/vdp_sprites:195
  assign n21090 = n21087 ? n21088 : n21089;
  // upstream/rtl/vdp_sprites:192
  assign n21092 = n21015 == 4'b1010;
  // upstream/rtl/vdp_sprites:202
  assign n21093 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:202
  assign n21095 = 3'b111 - n21093;
  // upstream/rtl/vdp_sprites:202
  assign n21098 = vram_d - 8'b00000001;
  // upstream/rtl/vdp_sprites:201
  assign n21101 = n21015 == 4'b1011;
  // upstream/rtl/vdp_sprites:206
  assign n21102 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:206
  assign n21104 = 3'b111 - n21102;
  // upstream/rtl/vdp_sprites:205
  assign n21108 = n21015 == 4'b1100;
  // upstream/rtl/vdp_sprites:210
  assign n21109 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:210
  assign n21111 = 3'b111 - n21109;
  // upstream/rtl/vdp_sprites:209
  assign n21115 = n21015 == 4'b1101;
  // upstream/rtl/vdp_sprites:214
  assign n21116 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:214
  assign n21118 = 3'b111 - n21116;
  // upstream/rtl/vdp_sprites:213
  assign n21122 = n21015 == 4'b1110;
  // upstream/rtl/vdp_sprites:218
  assign n21123 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:218
  assign n21125 = 3'b111 - n21123;
  // upstream/rtl/vdp_sprites:219
  assign n21128 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:219
  assign n21130 = 3'b111 - n21128;
  // upstream/rtl/vdp_sprites:221
  assign n21135 = index + 6'b000001;
  // upstream/rtl/vdp_sprites:222
  assign n21136 = {25'b0, count};  // uext
  // upstream/rtl/vdp_sprites:222
  assign n21138 = n21136 + 32'b00000000000000000000000000000001;
  // upstream/rtl/vdp_sprites:222
  assign n21139 = n21138[6:0];  // trunc
  // upstream/rtl/vdp_sprites:217
  assign n21141 = n21015 == 4'b1111;
  // upstream/rtl/vdp_sprites:227
  assign n21143 = n21013 == 9'b011010000;
  // upstream/rtl/vdp_sprites:229
  assign n21144 = n21014[8:5]; // extract
  // upstream/rtl/vdp_sprites:229
  assign n21146 = n21144 == 4'b0000;
  // upstream/rtl/vdp_sprites:230
  assign n21147 = n21014[4]; // extract
  // upstream/rtl/vdp_sprites:230
  assign n21148 = ~n21147;
  // upstream/rtl/vdp_sprites:230
  assign n21149 = wide & tall;
  // upstream/rtl/vdp_sprites:230
  assign n21150 = n21148 | n21149;
  // upstream/rtl/vdp_sprites:229
  assign n21151 = n21150 & n21146;
  // upstream/rtl/vdp_sprites:231
  assign n21152 = n21014[3]; // extract
  // upstream/rtl/vdp_sprites:231
  assign n21153 = ~n21152;
  // upstream/rtl/vdp_sprites:231
  assign n21154 = n21153 | tall;
  // upstream/rtl/vdp_sprites:231
  assign n21155 = n21154 | wide;
  // upstream/rtl/vdp_sprites:230
  assign n21156 = n21155 & n21151;
  // upstream/rtl/vdp_sprites:234
  assign n21157 = n21014[4:1]; // extract
  // upstream/rtl/vdp_sprites:236
  assign n21158 = n21014[3:0]; // extract
  // upstream/rtl/vdp_sprites:233
  assign n21159 = wide ? n21157 : n21158;
  // upstream/rtl/vdp_sprites:238
  assign n21160 = {25'b0, count};  // uext
  // upstream/rtl/vdp_sprites:238
  assign n21162 = $signed(n21160) < $signed(32'b00000000000000000000000000100000);
  // upstream/rtl/vdp_sprites:238
  assign n21163 = {25'b0, count};  // uext
  // upstream/rtl/vdp_sprites:238
  assign n21165 = $signed(n21163) < $signed(32'b00000000000000000000000000000100);
  // upstream/rtl/vdp_sprites:238
  assign n21166 = n21165 | sp64;
  // upstream/rtl/vdp_sprites:238
  assign n21167 = n21166 & n21162;
  // upstream/rtl/vdp_sprites:238
  assign n21170 = n21167 ? 3'b010 : 3'b000;
  // upstream/rtl/vdp_sprites:244
  assign n21172 = $unsigned(index) < $unsigned(6'b011111);
  // upstream/rtl/vdp_sprites:245
  assign n21174 = index + 6'b000001;
  // upstream/rtl/vdp_sprites:244
  assign n21176 = n21172 ? state : 3'b000;
  // upstream/rtl/vdp_sprites:244
  assign n21177 = n21172 ? n21174 : index;
  // upstream/rtl/vdp_sprites:229
  assign n21178 = n21156 ? n21170 : n21176;
  // upstream/rtl/vdp_sprites:229
  assign n21179 = n21156 ? index : n21177;
  // upstream/rtl/vdp_sprites:49
  assign n21180 = data_address[3:0]; // extract
  // upstream/rtl/vdp_sprites:229
  assign n21181 = n21156 ? n21159 : n21180;
  // upstream/rtl/vdp_sprites:49
  assign n21182 = data_address[13:11]; // extract
  // upstream/rtl/vdp_sprites:229
  assign n21183 = n21156 ? char_high_bits : n21182;
  // upstream/rtl/vdp_sprites:227
  assign n21185 = n21143 ? 3'b000 : n21178;
  // upstream/rtl/vdp_sprites:227
  assign n21186 = n21143 ? index : n21179;
  // upstream/rtl/vdp_sprites:49
  assign n21187 = data_address[3:0]; // extract
  // upstream/rtl/vdp_sprites:227
  assign n21188 = n21143 ? n21187 : n21181;
  // upstream/rtl/vdp_sprites:49
  assign n21189 = data_address[13:11]; // extract
  // upstream/rtl/vdp_sprites:227
  assign n21190 = n21143 ? n21189 : n21183;
  // upstream/rtl/vdp_sprites:226
  assign n21192 = n21015 == 4'b0001;
  // upstream/rtl/vdp_sprites:253
  assign n21193 = vram_d[7:1]; // extract
  // upstream/rtl/vdp_sprites:6
  assign n21194 = vram_d[0]; // extract
  // upstream/rtl/vdp_sprites:49
  assign n21195 = data_address[3]; // extract
  // upstream/rtl/vdp_sprites:252
  assign n21196 = tall ? n21195 : n21194;
  // upstream/rtl/vdp_sprites:6
  assign n21197 = vram_d[7:1]; // extract
  // upstream/rtl/vdp_sprites:252
  assign n21198 = tall ? n21193 : n21197;
  // upstream/rtl/vdp_sprites:251
  assign n21200 = n21015 == 4'b0010;
  // upstream/rtl/vdp_sprites:259
  assign n21202 = n21015 == 4'b0100;
  // upstream/rtl/vdp_sprites:267
  assign n21203 = m2_flags[7]; // extract
  // upstream/rtl/vdp_sprites:267
  assign n21204 = ~n21203;
  // upstream/rtl/vdp_sprites:268
  assign n21205 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:268
  assign n21207 = 3'b111 - n21205;
  // upstream/rtl/vdp_sprites:268
  assign n21210 = vram_d - 8'b00000001;
  // upstream/rtl/vdp_sprites:270
  assign n21212 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:270
  assign n21214 = 3'b111 - n21212;
  // upstream/rtl/vdp_sprites:270
  assign n21217 = vram_d - 8'b00100001;
  // upstream/rtl/vdp_sprites:267
  assign n21219 = n21204 ? n21809 : n21844;
  // upstream/rtl/vdp_sprites:266
  assign n21221 = n21015 == 4'b0011;
  // upstream/rtl/vdp_sprites:277
  assign n21222 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:277
  assign n21224 = 3'b111 - n21222;
  // upstream/rtl/vdp_sprites:278
  assign n21227 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:278
  assign n21229 = 3'b111 - n21227;
  // upstream/rtl/vdp_sprites:279
  assign n21233 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:279
  assign n21235 = 3'b111 - n21233;
  // upstream/rtl/vdp_sprites:280
  assign n21239 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:280
  assign n21241 = 3'b111 - n21239;
  // upstream/rtl/vdp_sprites:281
  assign n21244 = data_address[10:4]; // extract
  // upstream/rtl/vdp_sprites:281
  assign n21246 = n21244 + 7'b0000001;
  // upstream/rtl/vdp_sprites:274
  assign n21248 = n21015 == 4'b0101;
  // upstream/rtl/vdp_sprites:286
  assign n21249 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:286
  assign n21251 = 3'b111 - n21249;
  // upstream/rtl/vdp_sprites:285
  assign n21254 = tall ? n22019 : spr_d1;
  // upstream/rtl/vdp_sprites:288
  assign n21255 = count[2:0];  // trunc
  // upstream/rtl/vdp_sprites:288
  assign n21257 = 3'b111 - n21255;
  // upstream/rtl/vdp_sprites:290
  assign n21262 = index + 6'b000001;
  // upstream/rtl/vdp_sprites:291
  assign n21263 = {25'b0, count};  // uext
  // upstream/rtl/vdp_sprites:291
  assign n21265 = n21263 + 32'b00000000000000000000000000000001;
  // upstream/rtl/vdp_sprites:291
  assign n21266 = n21265[6:0];  // trunc
  // upstream/rtl/vdp_sprites:284
  assign n21268 = n21015 == 4'b0110;
  // upstream/rtl/vdp_sprites:163
  assign n21269 = {n21268, n21248, n21221, n21202, n21200, n21192, n21141, n21122, n21115, n21108, n21101, n21092, n21084};
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21270 = n21551;
      13'b0100000000000: n21270 = n21551;
      13'b0010000000000: n21270 = n21551;
      13'b0001000000000: n21270 = n21551;
      13'b0000100000000: n21270 = n21551;
      13'b0000010000000: n21270 = n21551;
      13'b0000001000000: n21270 = n21551;
      13'b0000000100000: n21270 = n21551;
      13'b0000000010000: n21270 = n21551;
      13'b0000000001000: n21270 = n21551;
      13'b0000000000100: n21270 = n21551;
      13'b0000000000010: n21270 = n21551;
      13'b0000000000001: n21270 = n21077;
      default: n21270 = n21551;
    endcase
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21282 = 3'b001;
      13'b0100000000000: n21282 = 3'b110;
      13'b0010000000000: n21282 = 3'b101;
      13'b0001000000000: n21282 = 3'b011;
      13'b0000100000000: n21282 = 3'b100;
      13'b0000010000000: n21282 = n21185;
      13'b0000001000000: n21282 = 3'b001;
      13'b0000000100000: n21282 = 3'b111;
      13'b0000000010000: n21282 = 3'b110;
      13'b0000000001000: n21282 = 3'b101;
      13'b0000000000100: n21282 = 3'b100;
      13'b0000000000010: n21282 = 3'b011;
      13'b0000000000001: n21282 = n21079;
      default: n21282 = state;
    endcase
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21283 = n21266;
      13'b0100000000000: n21283 = count;
      13'b0010000000000: n21283 = count;
      13'b0001000000000: n21283 = count;
      13'b0000100000000: n21283 = count;
      13'b0000010000000: n21283 = count;
      13'b0000001000000: n21283 = n21139;
      13'b0000000100000: n21283 = count;
      13'b0000000010000: n21283 = count;
      13'b0000000001000: n21283 = count;
      13'b0000000000100: n21283 = count;
      13'b0000000000010: n21283 = count;
      13'b0000000000001: n21283 = count;
      default: n21283 = count;
    endcase
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21284 = n21262;
      13'b0100000000000: n21284 = index;
      13'b0010000000000: n21284 = index;
      13'b0001000000000: n21284 = index;
      13'b0000100000000: n21284 = index;
      13'b0000010000000: n21284 = n21186;
      13'b0000001000000: n21284 = n21135;
      13'b0000000100000: n21284 = index;
      13'b0000000010000: n21284 = index;
      13'b0000000001000: n21284 = index;
      13'b0000000000100: n21284 = index;
      13'b0000000000010: n21284 = index;
      13'b0000000000001: n21284 = n21080;
      default: n21284 = index;
    endcase
  // upstream/rtl/vdp_sprites:227
  assign n21285 = n21188[1:0]; // extract
  // upstream/rtl/vdp_sprites:49
  assign n21286 = data_address[1:0]; // extract
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21287 = n21286;
      13'b0100000000000: n21287 = n21286;
      13'b0010000000000: n21287 = n21286;
      13'b0001000000000: n21287 = n21286;
      13'b0000100000000: n21287 = n21286;
      13'b0000010000000: n21287 = n21285;
      13'b0000001000000: n21287 = n21286;
      13'b0000000100000: n21287 = n21286;
      13'b0000000010000: n21287 = n21286;
      13'b0000000001000: n21287 = n21286;
      13'b0000000000100: n21287 = n21286;
      13'b0000000000010: n21287 = n21286;
      13'b0000000000001: n21287 = n21286;
      default: n21287 = n21286;
    endcase
  // upstream/rtl/vdp_sprites:165
  assign n21288 = n21082[0]; // extract
  // upstream/rtl/vdp_sprites:227
  assign n21289 = n21188[2]; // extract
  // upstream/rtl/vdp_sprites:49
  assign n21290 = data_address[2]; // extract
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21291 = n21290;
      13'b0100000000000: n21291 = n21290;
      13'b0010000000000: n21291 = n21290;
      13'b0001000000000: n21291 = n21290;
      13'b0000100000000: n21291 = n21290;
      13'b0000010000000: n21291 = n21289;
      13'b0000001000000: n21291 = n21290;
      13'b0000000100000: n21291 = n21290;
      13'b0000000010000: n21291 = n21290;
      13'b0000000001000: n21291 = n21290;
      13'b0000000000100: n21291 = n21290;
      13'b0000000000010: n21291 = n21290;
      13'b0000000000001: n21291 = n21288;
      default: n21291 = n21290;
    endcase
  // upstream/rtl/vdp_sprites:165
  assign n21292 = n21082[1]; // extract
  // upstream/rtl/vdp_sprites:227
  assign n21293 = n21188[3]; // extract
  // upstream/rtl/vdp_sprites:49
  assign n21294 = data_address[3]; // extract
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21295 = n21294;
      13'b0100000000000: n21295 = n21294;
      13'b0010000000000: n21295 = n21294;
      13'b0001000000000: n21295 = n21294;
      13'b0000100000000: n21295 = n21196;
      13'b0000010000000: n21295 = n21293;
      13'b0000001000000: n21295 = n21294;
      13'b0000000100000: n21295 = n21294;
      13'b0000000010000: n21295 = n21294;
      13'b0000000001000: n21295 = n21294;
      13'b0000000000100: n21295 = n21294;
      13'b0000000000010: n21295 = n21294;
      13'b0000000000001: n21295 = n21292;
      default: n21295 = n21294;
    endcase
  // upstream/rtl/vdp_sprites:165
  assign n21296 = n21082[2]; // extract
  // upstream/rtl/vdp_sprites:252
  assign n21297 = n21198[0]; // extract
  // upstream/rtl/vdp_sprites:281
  assign n21298 = n21246[0]; // extract
  // upstream/rtl/vdp_sprites:49
  assign n21299 = data_address[4]; // extract
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21300 = n21299;
      13'b0100000000000: n21300 = n21298;
      13'b0010000000000: n21300 = n21299;
      13'b0001000000000: n21300 = n21299;
      13'b0000100000000: n21300 = n21297;
      13'b0000010000000: n21300 = n21299;
      13'b0000001000000: n21300 = n21299;
      13'b0000000100000: n21300 = n21299;
      13'b0000000010000: n21300 = n21299;
      13'b0000000001000: n21300 = n21299;
      13'b0000000000100: n21300 = n21299;
      13'b0000000000010: n21300 = n21299;
      13'b0000000000001: n21300 = n21296;
      default: n21300 = n21299;
    endcase
  // upstream/rtl/vdp_sprites:165
  assign n21301 = n21082[3]; // extract
  // upstream/rtl/vdp_sprites:252
  assign n21302 = n21198[1]; // extract
  // upstream/rtl/vdp_sprites:281
  assign n21303 = n21246[1]; // extract
  // upstream/rtl/vdp_sprites:49
  assign n21304 = data_address[5]; // extract
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21305 = n21304;
      13'b0100000000000: n21305 = n21303;
      13'b0010000000000: n21305 = n21304;
      13'b0001000000000: n21305 = n21304;
      13'b0000100000000: n21305 = n21302;
      13'b0000010000000: n21305 = n21304;
      13'b0000001000000: n21305 = n21304;
      13'b0000000100000: n21305 = n21304;
      13'b0000000010000: n21305 = n21304;
      13'b0000000001000: n21305 = n21304;
      13'b0000000000100: n21305 = n21304;
      13'b0000000000010: n21305 = n21090;
      13'b0000000000001: n21305 = n21301;
      default: n21305 = n21304;
    endcase
  // upstream/rtl/vdp_sprites:194
  assign n21306 = n21086[4:0]; // extract
  // upstream/rtl/vdp_sprites:252
  assign n21307 = n21198[6:2]; // extract
  // upstream/rtl/vdp_sprites:281
  assign n21308 = n21246[6:2]; // extract
  // upstream/rtl/vdp_sprites:49
  assign n21309 = data_address[10:6]; // extract
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21310 = n21309;
      13'b0100000000000: n21310 = n21308;
      13'b0010000000000: n21310 = n21309;
      13'b0001000000000: n21310 = n21309;
      13'b0000100000000: n21310 = n21307;
      13'b0000010000000: n21310 = n21309;
      13'b0000001000000: n21310 = n21309;
      13'b0000000100000: n21310 = n21309;
      13'b0000000010000: n21310 = n21309;
      13'b0000000001000: n21310 = n21309;
      13'b0000000000100: n21310 = n21309;
      13'b0000000000010: n21310 = n21306;
      13'b0000000000001: n21310 = n21309;
      default: n21310 = n21309;
    endcase
  // upstream/rtl/vdp_sprites:194
  assign n21311 = n21086[6:5]; // extract
  // upstream/rtl/vdp_sprites:227
  assign n21312 = n21190[1:0]; // extract
  // upstream/rtl/vdp_sprites:49
  assign n21313 = data_address[12:11]; // extract
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21314 = n21313;
      13'b0100000000000: n21314 = n21313;
      13'b0010000000000: n21314 = n21313;
      13'b0001000000000: n21314 = n21313;
      13'b0000100000000: n21314 = n21313;
      13'b0000010000000: n21314 = n21312;
      13'b0000001000000: n21314 = n21313;
      13'b0000000100000: n21314 = n21313;
      13'b0000000010000: n21314 = n21313;
      13'b0000000001000: n21314 = n21313;
      13'b0000000000100: n21314 = n21313;
      13'b0000000000010: n21314 = n21311;
      13'b0000000000001: n21314 = n21313;
      default: n21314 = n21313;
    endcase
  // upstream/rtl/vdp_sprites:227
  assign n21315 = n21190[2]; // extract
  // upstream/rtl/vdp_sprites:49
  assign n21316 = data_address[13]; // extract
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21317 = n21316;
      13'b0100000000000: n21317 = n21316;
      13'b0010000000000: n21317 = n21316;
      13'b0001000000000: n21317 = n21316;
      13'b0000100000000: n21317 = n21316;
      13'b0000010000000: n21317 = n21315;
      13'b0000001000000: n21317 = n21316;
      13'b0000000100000: n21317 = n21316;
      13'b0000000010000: n21317 = n21316;
      13'b0000000001000: n21317 = n21316;
      13'b0000000000100: n21317 = n21316;
      13'b0000000000010: n21317 = n21085;
      13'b0000000000001: n21317 = n21316;
      default: n21317 = n21316;
    endcase
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21318 = m2_flags;
      13'b0100000000000: n21318 = m2_flags;
      13'b0010000000000: n21318 = m2_flags;
      13'b0001000000000: n21318 = vram_d;
      13'b0000100000000: n21318 = m2_flags;
      13'b0000010000000: n21318 = m2_flags;
      13'b0000001000000: n21318 = m2_flags;
      13'b0000000100000: n21318 = m2_flags;
      13'b0000000010000: n21318 = m2_flags;
      13'b0000000001000: n21318 = m2_flags;
      13'b0000000000100: n21318 = m2_flags;
      13'b0000000000010: n21318 = m2_flags;
      13'b0000000000001: n21318 = m2_flags;
      default: n21318 = m2_flags;
    endcase
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21319 = n22054;
      13'b0100000000000: n21319 = enable;
      13'b0010000000000: n21319 = enable;
      13'b0001000000000: n21319 = enable;
      13'b0000100000000: n21319 = enable;
      13'b0000010000000: n21319 = enable;
      13'b0000001000000: n21319 = n21774;
      13'b0000000100000: n21319 = enable;
      13'b0000000010000: n21319 = enable;
      13'b0000000001000: n21319 = enable;
      13'b0000000000100: n21319 = enable;
      13'b0000000000010: n21319 = enable;
      13'b0000000000001: n21319 = enable;
      default: n21319 = enable;
    endcase
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21320 = spr_x;
      13'b0100000000000: n21320 = spr_x;
      13'b0010000000000: n21320 = n21219;
      13'b0001000000000: n21320 = spr_x;
      13'b0000100000000: n21320 = spr_x;
      13'b0000010000000: n21320 = spr_x;
      13'b0000001000000: n21320 = spr_x;
      13'b0000000100000: n21320 = spr_x;
      13'b0000000010000: n21320 = spr_x;
      13'b0000000001000: n21320 = spr_x;
      13'b0000000000100: n21320 = n21599;
      13'b0000000000010: n21320 = spr_x;
      13'b0000000000001: n21320 = spr_x;
      default: n21320 = spr_x;
    endcase
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21321 = spr_d0;
      13'b0100000000000: n21321 = n21879;
      13'b0010000000000: n21321 = spr_d0;
      13'b0001000000000: n21321 = spr_d0;
      13'b0000100000000: n21321 = spr_d0;
      13'b0000010000000: n21321 = spr_d0;
      13'b0000001000000: n21321 = spr_d0;
      13'b0000000100000: n21321 = spr_d0;
      13'b0000000010000: n21321 = spr_d0;
      13'b0000000001000: n21321 = n21634;
      13'b0000000000100: n21321 = spr_d0;
      13'b0000000000010: n21321 = spr_d0;
      13'b0000000000001: n21321 = spr_d0;
      default: n21321 = spr_d0;
    endcase
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21322 = n21254;
      13'b0100000000000: n21322 = n21914;
      13'b0010000000000: n21322 = spr_d1;
      13'b0001000000000: n21322 = spr_d1;
      13'b0000100000000: n21322 = spr_d1;
      13'b0000010000000: n21322 = spr_d1;
      13'b0000001000000: n21322 = spr_d1;
      13'b0000000100000: n21322 = spr_d1;
      13'b0000000010000: n21322 = n21669;
      13'b0000000001000: n21322 = spr_d1;
      13'b0000000000100: n21322 = spr_d1;
      13'b0000000000010: n21322 = spr_d1;
      13'b0000000000001: n21322 = spr_d1;
      default: n21322 = spr_d1;
    endcase
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21323 = spr_d2;
      13'b0100000000000: n21323 = n21949;
      13'b0010000000000: n21323 = spr_d2;
      13'b0001000000000: n21323 = spr_d2;
      13'b0000100000000: n21323 = spr_d2;
      13'b0000010000000: n21323 = spr_d2;
      13'b0000001000000: n21323 = spr_d2;
      13'b0000000100000: n21323 = n21704;
      13'b0000000010000: n21323 = spr_d2;
      13'b0000000001000: n21323 = spr_d2;
      13'b0000000000100: n21323 = spr_d2;
      13'b0000000000010: n21323 = spr_d2;
      13'b0000000000001: n21323 = spr_d2;
      default: n21323 = spr_d2;
    endcase
  // upstream/rtl/vdp_sprites:163
  always @*
    case (n21269)
      13'b1000000000000: n21324 = spr_d3;
      13'b0100000000000: n21324 = n21984;
      13'b0010000000000: n21324 = spr_d3;
      13'b0001000000000: n21324 = spr_d3;
      13'b0000100000000: n21324 = spr_d3;
      13'b0000010000000: n21324 = spr_d3;
      13'b0000001000000: n21324 = n21739;
      13'b0000000100000: n21324 = spr_d3;
      13'b0000000010000: n21324 = spr_d3;
      13'b0000000001000: n21324 = spr_d3;
      13'b0000000000100: n21324 = spr_d3;
      13'b0000000000010: n21324 = spr_d3;
      13'b0000000000001: n21324 = spr_d3;
      default: n21324 = spr_d3;
    endcase
  // upstream/rtl/vdp_sprites:151
  assign n21325 = n21006 ? n21551 : n21270;
  // upstream/rtl/vdp_sprites:151
  assign n21327 = n21006 ? 3'b000 : n21282;
  // upstream/rtl/vdp_sprites:151
  assign n21328 = n21006 ? count : n21283;
  // upstream/rtl/vdp_sprites:151
  assign n21329 = n21006 ? index : n21284;
  // upstream/rtl/vdp_sprites:151
  assign n21330 = {n21317, n21314, n21310, n21305, n21300, n21295, n21291, n21287};
  // upstream/rtl/vdp_sprites:151
  assign n21331 = n21006 ? data_address : n21330;
  // upstream/rtl/vdp_sprites:151
  assign n21332 = n21006 ? m2_flags : n21318;
  // upstream/rtl/vdp_sprites:151
  assign n21333 = n21006 ? enable : n21319;
  // upstream/rtl/vdp_sprites:151
  assign n21334 = n21006 ? spr_x : n21320;
  // upstream/rtl/vdp_sprites:151
  assign n21335 = n21006 ? spr_d0 : n21321;
  // upstream/rtl/vdp_sprites:151
  assign n21336 = n21006 ? spr_d1 : n21322;
  // upstream/rtl/vdp_sprites:151
  assign n21337 = n21006 ? spr_d2 : n21323;
  // upstream/rtl/vdp_sprites:151
  assign n21338 = n21006 ? spr_d3 : n21324;
  // upstream/rtl/vdp_sprites:142
  assign n21343 = n21004 ? 1'b0 : n21325;
  // upstream/rtl/vdp_sprites:142
  assign n21345 = n21004 ? 3'b001 : n21327;
  // upstream/rtl/vdp_sprites:142
  assign n21347 = n21004 ? 7'b0000000 : n21328;
  // upstream/rtl/vdp_sprites:142
  assign n21349 = n21004 ? 6'b000000 : n21329;
  // upstream/rtl/vdp_sprites:142
  assign n21350 = n21004 ? data_address : n21331;
  // upstream/rtl/vdp_sprites:142
  assign n21351 = n21004 ? m2_flags : n21332;
  // upstream/rtl/vdp_sprites:142
  assign n21353 = n21004 ? 8'b00000000 : n21333;
  // upstream/rtl/vdp_sprites:142
  assign n21354 = n21004 ? spr_x : n21334;
  // upstream/rtl/vdp_sprites:142
  assign n21355 = n21004 ? spr_d0 : n21335;
  // upstream/rtl/vdp_sprites:142
  assign n21356 = n21004 ? spr_d1 : n21336;
  // upstream/rtl/vdp_sprites:142
  assign n21357 = n21004 ? spr_d2 : n21337;
  // upstream/rtl/vdp_sprites:142
  assign n21358 = n21004 ? spr_d3 : n21338;
  // upstream/rtl/vdp_sprites:140
  assign n21362 = ce_spload ? n21343 : n21551;
  // upstream/rtl/vdp_sprites:140
  assign n21363 = ce_spload ? n21345 : state;
  // upstream/rtl/vdp_sprites:140
  assign n21364 = ce_spload ? n21347 : count;
  // upstream/rtl/vdp_sprites:140
  assign n21365 = ce_spload ? n21349 : index;
  // upstream/rtl/vdp_sprites:140
  assign n21366 = ce_spload ? n21350 : data_address;
  // upstream/rtl/vdp_sprites:140
  assign n21367 = ce_spload ? n21351 : m2_flags;
  // upstream/rtl/vdp_sprites:140
  assign n21368 = ce_spload ? n21353 : enable;
  // upstream/rtl/vdp_sprites:140
  assign n21369 = ce_spload ? n21354 : spr_x;
  // upstream/rtl/vdp_sprites:140
  assign n21370 = ce_spload ? n21355 : spr_d0;
  // upstream/rtl/vdp_sprites:140
  assign n21371 = ce_spload ? n21356 : spr_d1;
  // upstream/rtl/vdp_sprites:140
  assign n21372 = ce_spload ? n21357 : spr_d2;
  // upstream/rtl/vdp_sprites:140
  assign n21373 = ce_spload ? n21358 : spr_d3;
  // upstream/rtl/vdp_sprites:127
  assign n21378 = ss_regs_set ? 1'b0 : n21362;
  // upstream/rtl/vdp_sprites:127
  assign n21380 = ss_regs_set ? 3'b000 : n21363;
  // upstream/rtl/vdp_sprites:127
  assign n21382 = ss_regs_set ? 7'b0000000 : n21364;
  // upstream/rtl/vdp_sprites:127
  assign n21384 = ss_regs_set ? 6'b000000 : n21365;
  // upstream/rtl/vdp_sprites:127
  assign n21385 = ss_regs_set ? data_address : n21366;
  // upstream/rtl/vdp_sprites:127
  assign n21386 = ss_regs_set ? m2_flags : n21367;
  // upstream/rtl/vdp_sprites:127
  assign n21388 = ss_regs_set ? 8'b00000000 : n21368;
  // upstream/rtl/vdp_sprites:127
  assign n21389 = {8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000};
  // upstream/rtl/vdp_sprites:127
  assign n21390 = ss_regs_set ? n21389 : n21369;
  // upstream/rtl/vdp_sprites:127
  assign n21391 = {8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000};
  // upstream/rtl/vdp_sprites:127
  assign n21392 = ss_regs_set ? n21391 : n21370;
  // upstream/rtl/vdp_sprites:127
  assign n21393 = {8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000};
  // upstream/rtl/vdp_sprites:127
  assign n21394 = ss_regs_set ? n21393 : n21371;
  // upstream/rtl/vdp_sprites:127
  assign n21395 = {8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000};
  // upstream/rtl/vdp_sprites:127
  assign n21396 = ss_regs_set ? n21395 : n21372;
  // upstream/rtl/vdp_sprites:127
  assign n21397 = {8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000, 8'b00000000};
  // upstream/rtl/vdp_sprites:127
  assign n21398 = ss_regs_set ? n21397 : n21373;
  // upstream/rtl/vdp_sprites:313
  assign n21422 = enable[0]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21423 = spr_active[0]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21424 = n21423 & n21422;
  // upstream/rtl/vdp_sprites:315
  assign n21426 = spr_color[3:0]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21428 = n21424 ? n21426 : 4'b0000;
  // upstream/rtl/vdp_sprites:313
  assign n21431 = n21424 ? 1'b1 : 1'b0;
  // upstream/rtl/vdp_sprites:313
  assign n21434 = enable[1]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21435 = spr_active[1]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21436 = n21435 & n21434;
  // upstream/rtl/vdp_sprites:315
  assign n21438 = spr_color[7:4]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21439 = n21436 ? n21438 : n21428;
  // upstream/rtl/vdp_sprites:301
  assign n21440 = n21432[6]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21441 = n21436 ? 1'b1 : n21440;
  // upstream/rtl/vdp_sprites:313
  assign n21443 = enable[2]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21444 = spr_active[2]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21445 = n21444 & n21443;
  // upstream/rtl/vdp_sprites:315
  assign n21447 = spr_color[11:8]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21448 = n21445 ? n21447 : n21439;
  // upstream/rtl/vdp_sprites:301
  assign n21449 = n21432[5]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21450 = n21445 ? 1'b1 : n21449;
  // upstream/rtl/vdp_sprites:313
  assign n21452 = enable[3]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21453 = spr_active[3]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21454 = n21453 & n21452;
  // upstream/rtl/vdp_sprites:315
  assign n21456 = spr_color[15:12]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21457 = n21454 ? n21456 : n21448;
  // upstream/rtl/vdp_sprites:301
  assign n21458 = n21432[4]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21459 = n21454 ? 1'b1 : n21458;
  // upstream/rtl/vdp_sprites:313
  assign n21461 = enable[4]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21462 = spr_active[4]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21463 = n21462 & n21461;
  // upstream/rtl/vdp_sprites:315
  assign n21465 = spr_color[19:16]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21466 = n21463 ? n21465 : n21457;
  // upstream/rtl/vdp_sprites:301
  assign n21467 = n21432[3]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21468 = n21463 ? 1'b1 : n21467;
  // upstream/rtl/vdp_sprites:313
  assign n21470 = enable[5]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21471 = spr_active[5]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21472 = n21471 & n21470;
  // upstream/rtl/vdp_sprites:315
  assign n21474 = spr_color[23:20]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21475 = n21472 ? n21474 : n21466;
  // upstream/rtl/vdp_sprites:301
  assign n21476 = n21432[2]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21477 = n21472 ? 1'b1 : n21476;
  // upstream/rtl/vdp_sprites:313
  assign n21479 = enable[6]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21480 = spr_active[6]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21481 = n21480 & n21479;
  // upstream/rtl/vdp_sprites:315
  assign n21483 = spr_color[27:24]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21484 = n21481 ? n21483 : n21475;
  // upstream/rtl/vdp_sprites:301
  assign n21485 = n21432[1]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21486 = n21481 ? 1'b1 : n21485;
  // upstream/rtl/vdp_sprites:301
  assign n21487 = n21432[0]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21488 = enable[7]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21489 = spr_active[7]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21490 = n21489 & n21488;
  // upstream/rtl/vdp_sprites:315
  assign n21492 = spr_color[31:28]; // extract
  // upstream/rtl/vdp_sprites:313
  assign n21493 = n21490 ? n21492 : n21484;
  // upstream/rtl/vdp_sprites:313
  assign n21494 = n21490 ? 1'b1 : n21487;
  // upstream/rtl/vdp_sprites:301
  assign n21495 = {n21431, n21441, n21450, n21459, n21468, n21477, n21486, n21494};
  // upstream/rtl/vdp_sprites:319
  assign n21497 = n21495 == 8'b00000000;
  // upstream/rtl/vdp_sprites:319
  assign n21499 = n21495 == 8'b00000001;
  // upstream/rtl/vdp_sprites:319
  assign n21500 = n21497 | n21499;
  // upstream/rtl/vdp_sprites:319
  assign n21502 = n21495 == 8'b00000010;
  // upstream/rtl/vdp_sprites:319
  assign n21503 = n21500 | n21502;
  // upstream/rtl/vdp_sprites:319
  assign n21505 = n21495 == 8'b00000100;
  // upstream/rtl/vdp_sprites:319
  assign n21506 = n21503 | n21505;
  // upstream/rtl/vdp_sprites:319
  assign n21508 = n21495 == 8'b00001000;
  // upstream/rtl/vdp_sprites:319
  assign n21509 = n21506 | n21508;
  // upstream/rtl/vdp_sprites:319
  assign n21511 = n21495 == 8'b00010000;
  // upstream/rtl/vdp_sprites:319
  assign n21512 = n21509 | n21511;
  // upstream/rtl/vdp_sprites:319
  assign n21514 = n21495 == 8'b00100000;
  // upstream/rtl/vdp_sprites:319
  assign n21515 = n21512 | n21514;
  // upstream/rtl/vdp_sprites:319
  assign n21517 = n21495 == 8'b01000000;
  // upstream/rtl/vdp_sprites:319
  assign n21518 = n21515 | n21517;
  // upstream/rtl/vdp_sprites:319
  assign n21520 = n21495 == 8'b10000000;
  // upstream/rtl/vdp_sprites:319
  assign n21521 = n21518 | n21520;
  // upstream/rtl/vdp_sprites:322
  assign n21523 = $unsigned(y) < $unsigned(9'b011000000);
  // upstream/rtl/vdp_sprites:322
  assign n21525 = $unsigned(y) < $unsigned(9'b011100000);
  // upstream/rtl/vdp_sprites:322
  assign n21526 = smode_m1 & n21525;
  // upstream/rtl/vdp_sprites:322
  assign n21527 = n21523 | n21526;
  // upstream/rtl/vdp_sprites:322
  assign n21529 = $unsigned(y) < $unsigned(9'b011110000);
  // upstream/rtl/vdp_sprites:322
  assign n21530 = smode_m3 & n21529;
  // upstream/rtl/vdp_sprites:322
  assign n21531 = n21527 | n21530;
  // upstream/rtl/vdp_sprites:322
  assign n21532 = y[8]; // extract
  // upstream/rtl/vdp_sprites:322
  assign n21533 = n21531 | n21532;
  // upstream/rtl/vdp_sprites:322
  assign n21536 = n21533 ? 1'b1 : 1'b0;
  // upstream/rtl/vdp_sprites:318
  always @*
    case (n21521)
      1'b1: n21538 = 1'b0;
      default: n21538 = n21536;
    endcase
  // upstream/rtl/vdp_sprites:64
  assign n21547 = {\shifters_n1_shifter.color , \shifters_n2_shifter.color , \shifters_n3_shifter.color , \shifters_n4_shifter.color , \shifters_n5_shifter.color , \shifters_n6_shifter.color , \shifters_n7_shifter.color , \shifters_n8_shifter.color };
  // upstream/rtl/vdp_sprites:65
  assign n21548 = {\shifters_n1_shifter.active , \shifters_n2_shifter.active , \shifters_n3_shifter.active , \shifters_n4_shifter.active , \shifters_n5_shifter.active , \shifters_n6_shifter.active , \shifters_n7_shifter.active , \shifters_n8_shifter.active };
  // upstream/rtl/vdp_sprites:303
  assign n21549 = ce_pix ? n21538 : n21550;
  // upstream/rtl/vdp_sprites:303
  always @(posedge clk_sys)
    n21550 <= n21549;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21551 <= n21378;
  // upstream/rtl/vdp_sprites:303
  assign n21552 = ce_pix ? n21493 : n21553;
  // upstream/rtl/vdp_sprites:303
  always @(posedge clk_sys)
    n21553 <= n21552;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21554 <= n21380;
  initial
    n21554 = 3'b000;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21555 <= n21382;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21556 <= n21384;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21557 <= n21385;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21558 <= n21386;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21559 <= n21388;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21560 <= n21390;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21561 <= n21392;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21562 <= n21394;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21563 <= n21396;
  // upstream/rtl/vdp_sprites:124
  always @(posedge clk_sys)
    n21564 <= n21398;
  // upstream/rtl/vdp_sprites:202
  assign n21565 = n21095[2]; // extract
  // upstream/rtl/vdp_sprites:202
  assign n21566 = ~n21565;
  // upstream/rtl/vdp_sprites:202
  assign n21567 = n21095[1]; // extract
  // upstream/rtl/vdp_sprites:202
  assign n21568 = ~n21567;
  // upstream/rtl/vdp_sprites:202
  assign n21569 = n21566 & n21568;
  // upstream/rtl/vdp_sprites:202
  assign n21570 = n21566 & n21567;
  // upstream/rtl/vdp_sprites:202
  assign n21571 = n21565 & n21568;
  // upstream/rtl/vdp_sprites:202
  assign n21572 = n21565 & n21567;
  // upstream/rtl/vdp_sprites:202
  assign n21573 = n21095[0]; // extract
  // upstream/rtl/vdp_sprites:202
  assign n21574 = ~n21573;
  // upstream/rtl/vdp_sprites:202
  assign n21575 = n21569 & n21574;
  // upstream/rtl/vdp_sprites:202
  assign n21576 = n21569 & n21573;
  // upstream/rtl/vdp_sprites:202
  assign n21577 = n21570 & n21574;
  // upstream/rtl/vdp_sprites:202
  assign n21578 = n21570 & n21573;
  // upstream/rtl/vdp_sprites:202
  assign n21579 = n21571 & n21574;
  // upstream/rtl/vdp_sprites:202
  assign n21580 = n21571 & n21573;
  // upstream/rtl/vdp_sprites:202
  assign n21581 = n21572 & n21574;
  // upstream/rtl/vdp_sprites:202
  assign n21582 = n21572 & n21573;
  // upstream/rtl/vdp_sprites:202
  assign n21583 = spr_x[7:0]; // extract
  // upstream/rtl/vdp_sprites:202
  assign n21584 = n21575 ? n21098 : n21583;
  // upstream/rtl/vdp_sprites:202
  assign n21585 = spr_x[15:8]; // extract
  // upstream/rtl/vdp_sprites:202
  assign n21586 = n21576 ? n21098 : n21585;
  // upstream/rtl/vdp_sprites:202
  assign n21587 = spr_x[23:16]; // extract
  // upstream/rtl/vdp_sprites:202
  assign n21588 = n21577 ? n21098 : n21587;
  // upstream/rtl/vdp_sprites:202
  assign n21589 = spr_x[31:24]; // extract
  // upstream/rtl/vdp_sprites:202
  assign n21590 = n21578 ? n21098 : n21589;
  // upstream/rtl/vdp_sprites:202
  assign n21591 = spr_x[39:32]; // extract
  // upstream/rtl/vdp_sprites:202
  assign n21592 = n21579 ? n21098 : n21591;
  // upstream/rtl/vdp_sprites:202
  assign n21593 = spr_x[47:40]; // extract
  // upstream/rtl/vdp_sprites:202
  assign n21594 = n21580 ? n21098 : n21593;
  // upstream/rtl/vdp_sprites:202
  assign n21595 = spr_x[55:48]; // extract
  // upstream/rtl/vdp_sprites:202
  assign n21596 = n21581 ? n21098 : n21595;
  // upstream/rtl/vdp_sprites:202
  assign n21597 = spr_x[63:56]; // extract
  // upstream/rtl/vdp_sprites:202
  assign n21598 = n21582 ? n21098 : n21597;
  // upstream/rtl/vdp_sprites:202
  assign n21599 = {n21598, n21596, n21594, n21592, n21590, n21588, n21586, n21584};
  // upstream/rtl/vdp_sprites:206
  assign n21600 = n21104[2]; // extract
  // upstream/rtl/vdp_sprites:206
  assign n21601 = ~n21600;
  // upstream/rtl/vdp_sprites:206
  assign n21602 = n21104[1]; // extract
  // upstream/rtl/vdp_sprites:206
  assign n21603 = ~n21602;
  // upstream/rtl/vdp_sprites:206
  assign n21604 = n21601 & n21603;
  // upstream/rtl/vdp_sprites:206
  assign n21605 = n21601 & n21602;
  // upstream/rtl/vdp_sprites:206
  assign n21606 = n21600 & n21603;
  // upstream/rtl/vdp_sprites:206
  assign n21607 = n21600 & n21602;
  // upstream/rtl/vdp_sprites:206
  assign n21608 = n21104[0]; // extract
  // upstream/rtl/vdp_sprites:206
  assign n21609 = ~n21608;
  // upstream/rtl/vdp_sprites:206
  assign n21610 = n21604 & n21609;
  // upstream/rtl/vdp_sprites:206
  assign n21611 = n21604 & n21608;
  // upstream/rtl/vdp_sprites:206
  assign n21612 = n21605 & n21609;
  // upstream/rtl/vdp_sprites:206
  assign n21613 = n21605 & n21608;
  // upstream/rtl/vdp_sprites:206
  assign n21614 = n21606 & n21609;
  // upstream/rtl/vdp_sprites:206
  assign n21615 = n21606 & n21608;
  // upstream/rtl/vdp_sprites:206
  assign n21616 = n21607 & n21609;
  // upstream/rtl/vdp_sprites:206
  assign n21617 = n21607 & n21608;
  // upstream/rtl/vdp_sprites:206
  assign n21618 = spr_d0[7:0]; // extract
  // upstream/rtl/vdp_sprites:206
  assign n21619 = n21610 ? vram_d : n21618;
  // upstream/rtl/vdp_sprites:206
  assign n21620 = spr_d0[15:8]; // extract
  // upstream/rtl/vdp_sprites:206
  assign n21621 = n21611 ? vram_d : n21620;
  // upstream/rtl/vdp_sprites:206
  assign n21622 = spr_d0[23:16]; // extract
  // upstream/rtl/vdp_sprites:206
  assign n21623 = n21612 ? vram_d : n21622;
  // upstream/rtl/vdp_sprites:206
  assign n21624 = spr_d0[31:24]; // extract
  // upstream/rtl/vdp_sprites:206
  assign n21625 = n21613 ? vram_d : n21624;
  // upstream/rtl/vdp_sprites:206
  assign n21626 = spr_d0[39:32]; // extract
  // upstream/rtl/vdp_sprites:206
  assign n21627 = n21614 ? vram_d : n21626;
  // upstream/rtl/vdp_sprites:206
  assign n21628 = spr_d0[47:40]; // extract
  // upstream/rtl/vdp_sprites:206
  assign n21629 = n21615 ? vram_d : n21628;
  // upstream/rtl/vdp_sprites:206
  assign n21630 = spr_d0[55:48]; // extract
  // upstream/rtl/vdp_sprites:206
  assign n21631 = n21616 ? vram_d : n21630;
  // upstream/rtl/vdp_sprites:206
  assign n21632 = spr_d0[63:56]; // extract
  // upstream/rtl/vdp_sprites:206
  assign n21633 = n21617 ? vram_d : n21632;
  // upstream/rtl/vdp_sprites:206
  assign n21634 = {n21633, n21631, n21629, n21627, n21625, n21623, n21621, n21619};
  // upstream/rtl/vdp_sprites:210
  assign n21635 = n21111[2]; // extract
  // upstream/rtl/vdp_sprites:210
  assign n21636 = ~n21635;
  // upstream/rtl/vdp_sprites:210
  assign n21637 = n21111[1]; // extract
  // upstream/rtl/vdp_sprites:210
  assign n21638 = ~n21637;
  // upstream/rtl/vdp_sprites:210
  assign n21639 = n21636 & n21638;
  // upstream/rtl/vdp_sprites:210
  assign n21640 = n21636 & n21637;
  // upstream/rtl/vdp_sprites:210
  assign n21641 = n21635 & n21638;
  // upstream/rtl/vdp_sprites:210
  assign n21642 = n21635 & n21637;
  // upstream/rtl/vdp_sprites:210
  assign n21643 = n21111[0]; // extract
  // upstream/rtl/vdp_sprites:210
  assign n21644 = ~n21643;
  // upstream/rtl/vdp_sprites:210
  assign n21645 = n21639 & n21644;
  // upstream/rtl/vdp_sprites:210
  assign n21646 = n21639 & n21643;
  // upstream/rtl/vdp_sprites:210
  assign n21647 = n21640 & n21644;
  // upstream/rtl/vdp_sprites:210
  assign n21648 = n21640 & n21643;
  // upstream/rtl/vdp_sprites:210
  assign n21649 = n21641 & n21644;
  // upstream/rtl/vdp_sprites:210
  assign n21650 = n21641 & n21643;
  // upstream/rtl/vdp_sprites:210
  assign n21651 = n21642 & n21644;
  // upstream/rtl/vdp_sprites:210
  assign n21652 = n21642 & n21643;
  // upstream/rtl/vdp_sprites:210
  assign n21653 = spr_d1[7:0]; // extract
  // upstream/rtl/vdp_sprites:210
  assign n21654 = n21645 ? vram_d : n21653;
  // upstream/rtl/vdp_sprites:210
  assign n21655 = spr_d1[15:8]; // extract
  // upstream/rtl/vdp_sprites:210
  assign n21656 = n21646 ? vram_d : n21655;
  // upstream/rtl/vdp_sprites:210
  assign n21657 = spr_d1[23:16]; // extract
  // upstream/rtl/vdp_sprites:210
  assign n21658 = n21647 ? vram_d : n21657;
  // upstream/rtl/vdp_sprites:210
  assign n21659 = spr_d1[31:24]; // extract
  // upstream/rtl/vdp_sprites:210
  assign n21660 = n21648 ? vram_d : n21659;
  // upstream/rtl/vdp_sprites:210
  assign n21661 = spr_d1[39:32]; // extract
  // upstream/rtl/vdp_sprites:210
  assign n21662 = n21649 ? vram_d : n21661;
  // upstream/rtl/vdp_sprites:210
  assign n21663 = spr_d1[47:40]; // extract
  // upstream/rtl/vdp_sprites:210
  assign n21664 = n21650 ? vram_d : n21663;
  // upstream/rtl/vdp_sprites:210
  assign n21665 = spr_d1[55:48]; // extract
  // upstream/rtl/vdp_sprites:210
  assign n21666 = n21651 ? vram_d : n21665;
  // upstream/rtl/vdp_sprites:210
  assign n21667 = spr_d1[63:56]; // extract
  // upstream/rtl/vdp_sprites:210
  assign n21668 = n21652 ? vram_d : n21667;
  // upstream/rtl/vdp_sprites:210
  assign n21669 = {n21668, n21666, n21664, n21662, n21660, n21658, n21656, n21654};
  // upstream/rtl/vdp_sprites:214
  assign n21670 = n21118[2]; // extract
  // upstream/rtl/vdp_sprites:214
  assign n21671 = ~n21670;
  // upstream/rtl/vdp_sprites:214
  assign n21672 = n21118[1]; // extract
  // upstream/rtl/vdp_sprites:214
  assign n21673 = ~n21672;
  // upstream/rtl/vdp_sprites:214
  assign n21674 = n21671 & n21673;
  // upstream/rtl/vdp_sprites:214
  assign n21675 = n21671 & n21672;
  // upstream/rtl/vdp_sprites:214
  assign n21676 = n21670 & n21673;
  // upstream/rtl/vdp_sprites:214
  assign n21677 = n21670 & n21672;
  // upstream/rtl/vdp_sprites:214
  assign n21678 = n21118[0]; // extract
  // upstream/rtl/vdp_sprites:214
  assign n21679 = ~n21678;
  // upstream/rtl/vdp_sprites:214
  assign n21680 = n21674 & n21679;
  // upstream/rtl/vdp_sprites:214
  assign n21681 = n21674 & n21678;
  // upstream/rtl/vdp_sprites:214
  assign n21682 = n21675 & n21679;
  // upstream/rtl/vdp_sprites:214
  assign n21683 = n21675 & n21678;
  // upstream/rtl/vdp_sprites:214
  assign n21684 = n21676 & n21679;
  // upstream/rtl/vdp_sprites:214
  assign n21685 = n21676 & n21678;
  // upstream/rtl/vdp_sprites:214
  assign n21686 = n21677 & n21679;
  // upstream/rtl/vdp_sprites:214
  assign n21687 = n21677 & n21678;
  // upstream/rtl/vdp_sprites:214
  assign n21688 = spr_d2[7:0]; // extract
  // upstream/rtl/vdp_sprites:214
  assign n21689 = n21680 ? vram_d : n21688;
  // upstream/rtl/vdp_sprites:214
  assign n21690 = spr_d2[15:8]; // extract
  // upstream/rtl/vdp_sprites:214
  assign n21691 = n21681 ? vram_d : n21690;
  // upstream/rtl/vdp_sprites:214
  assign n21692 = spr_d2[23:16]; // extract
  // upstream/rtl/vdp_sprites:214
  assign n21693 = n21682 ? vram_d : n21692;
  // upstream/rtl/vdp_sprites:214
  assign n21694 = spr_d2[31:24]; // extract
  // upstream/rtl/vdp_sprites:214
  assign n21695 = n21683 ? vram_d : n21694;
  // upstream/rtl/vdp_sprites:214
  assign n21696 = spr_d2[39:32]; // extract
  // upstream/rtl/vdp_sprites:214
  assign n21697 = n21684 ? vram_d : n21696;
  // upstream/rtl/vdp_sprites:214
  assign n21698 = spr_d2[47:40]; // extract
  // upstream/rtl/vdp_sprites:214
  assign n21699 = n21685 ? vram_d : n21698;
  // upstream/rtl/vdp_sprites:214
  assign n21700 = spr_d2[55:48]; // extract
  // upstream/rtl/vdp_sprites:214
  assign n21701 = n21686 ? vram_d : n21700;
  // upstream/rtl/vdp_sprites:214
  assign n21702 = spr_d2[63:56]; // extract
  // upstream/rtl/vdp_sprites:214
  assign n21703 = n21687 ? vram_d : n21702;
  // upstream/rtl/vdp_sprites:214
  assign n21704 = {n21703, n21701, n21699, n21697, n21695, n21693, n21691, n21689};
  // upstream/rtl/vdp_sprites:218
  assign n21705 = n21125[2]; // extract
  // upstream/rtl/vdp_sprites:218
  assign n21706 = ~n21705;
  // upstream/rtl/vdp_sprites:218
  assign n21707 = n21125[1]; // extract
  // upstream/rtl/vdp_sprites:218
  assign n21708 = ~n21707;
  // upstream/rtl/vdp_sprites:218
  assign n21709 = n21706 & n21708;
  // upstream/rtl/vdp_sprites:218
  assign n21710 = n21706 & n21707;
  // upstream/rtl/vdp_sprites:218
  assign n21711 = n21705 & n21708;
  // upstream/rtl/vdp_sprites:218
  assign n21712 = n21705 & n21707;
  // upstream/rtl/vdp_sprites:218
  assign n21713 = n21125[0]; // extract
  // upstream/rtl/vdp_sprites:218
  assign n21714 = ~n21713;
  // upstream/rtl/vdp_sprites:218
  assign n21715 = n21709 & n21714;
  // upstream/rtl/vdp_sprites:218
  assign n21716 = n21709 & n21713;
  // upstream/rtl/vdp_sprites:218
  assign n21717 = n21710 & n21714;
  // upstream/rtl/vdp_sprites:218
  assign n21718 = n21710 & n21713;
  // upstream/rtl/vdp_sprites:218
  assign n21719 = n21711 & n21714;
  // upstream/rtl/vdp_sprites:218
  assign n21720 = n21711 & n21713;
  // upstream/rtl/vdp_sprites:218
  assign n21721 = n21712 & n21714;
  // upstream/rtl/vdp_sprites:218
  assign n21722 = n21712 & n21713;
  // upstream/rtl/vdp_sprites:218
  assign n21723 = spr_d3[7:0]; // extract
  // upstream/rtl/vdp_sprites:218
  assign n21724 = n21715 ? vram_d : n21723;
  // upstream/rtl/vdp_sprites:218
  assign n21725 = spr_d3[15:8]; // extract
  // upstream/rtl/vdp_sprites:218
  assign n21726 = n21716 ? vram_d : n21725;
  // upstream/rtl/vdp_sprites:218
  assign n21727 = spr_d3[23:16]; // extract
  // upstream/rtl/vdp_sprites:218
  assign n21728 = n21717 ? vram_d : n21727;
  // upstream/rtl/vdp_sprites:218
  assign n21729 = spr_d3[31:24]; // extract
  // upstream/rtl/vdp_sprites:218
  assign n21730 = n21718 ? vram_d : n21729;
  // upstream/rtl/vdp_sprites:218
  assign n21731 = spr_d3[39:32]; // extract
  // upstream/rtl/vdp_sprites:218
  assign n21732 = n21719 ? vram_d : n21731;
  // upstream/rtl/vdp_sprites:218
  assign n21733 = spr_d3[47:40]; // extract
  // upstream/rtl/vdp_sprites:218
  assign n21734 = n21720 ? vram_d : n21733;
  // upstream/rtl/vdp_sprites:218
  assign n21735 = spr_d3[55:48]; // extract
  // upstream/rtl/vdp_sprites:218
  assign n21736 = n21721 ? vram_d : n21735;
  // upstream/rtl/vdp_sprites:218
  assign n21737 = spr_d3[63:56]; // extract
  // upstream/rtl/vdp_sprites:218
  assign n21738 = n21722 ? vram_d : n21737;
  // upstream/rtl/vdp_sprites:218
  assign n21739 = {n21738, n21736, n21734, n21732, n21730, n21728, n21726, n21724};
  // upstream/rtl/vdp_sprites:219
  assign n21740 = n21130[2]; // extract
  // upstream/rtl/vdp_sprites:219
  assign n21741 = ~n21740;
  // upstream/rtl/vdp_sprites:219
  assign n21742 = n21130[1]; // extract
  // upstream/rtl/vdp_sprites:219
  assign n21743 = ~n21742;
  // upstream/rtl/vdp_sprites:219
  assign n21744 = n21741 & n21743;
  // upstream/rtl/vdp_sprites:219
  assign n21745 = n21741 & n21742;
  // upstream/rtl/vdp_sprites:219
  assign n21746 = n21740 & n21743;
  // upstream/rtl/vdp_sprites:219
  assign n21747 = n21740 & n21742;
  // upstream/rtl/vdp_sprites:219
  assign n21748 = n21130[0]; // extract
  // upstream/rtl/vdp_sprites:219
  assign n21749 = ~n21748;
  // upstream/rtl/vdp_sprites:219
  assign n21750 = n21744 & n21749;
  // upstream/rtl/vdp_sprites:219
  assign n21751 = n21744 & n21748;
  // upstream/rtl/vdp_sprites:219
  assign n21752 = n21745 & n21749;
  // upstream/rtl/vdp_sprites:219
  assign n21753 = n21745 & n21748;
  // upstream/rtl/vdp_sprites:219
  assign n21754 = n21746 & n21749;
  // upstream/rtl/vdp_sprites:219
  assign n21755 = n21746 & n21748;
  // upstream/rtl/vdp_sprites:219
  assign n21756 = n21747 & n21749;
  // upstream/rtl/vdp_sprites:219
  assign n21757 = n21747 & n21748;
  // upstream/rtl/vdp_sprites:219
  assign n21758 = enable[0]; // extract
  // upstream/rtl/vdp_sprites:219
  assign n21759 = n21750 ? 1'b1 : n21758;
  // upstream/rtl/vdp_sprites:219
  assign n21760 = enable[1]; // extract
  // upstream/rtl/vdp_sprites:219
  assign n21761 = n21751 ? 1'b1 : n21760;
  // upstream/rtl/vdp_sprites:219
  assign n21762 = enable[2]; // extract
  // upstream/rtl/vdp_sprites:219
  assign n21763 = n21752 ? 1'b1 : n21762;
  // upstream/rtl/vdp_sprites:219
  assign n21764 = enable[3]; // extract
  // upstream/rtl/vdp_sprites:219
  assign n21765 = n21753 ? 1'b1 : n21764;
  // upstream/rtl/vdp_sprites:219
  assign n21766 = enable[4]; // extract
  // upstream/rtl/vdp_sprites:219
  assign n21767 = n21754 ? 1'b1 : n21766;
  // upstream/rtl/vdp_sprites:219
  assign n21768 = enable[5]; // extract
  // upstream/rtl/vdp_sprites:219
  assign n21769 = n21755 ? 1'b1 : n21768;
  // upstream/rtl/vdp_sprites:219
  assign n21770 = enable[6]; // extract
  // upstream/rtl/vdp_sprites:219
  assign n21771 = n21756 ? 1'b1 : n21770;
  // upstream/rtl/vdp_sprites:219
  assign n21772 = enable[7]; // extract
  // upstream/rtl/vdp_sprites:219
  assign n21773 = n21757 ? 1'b1 : n21772;
  // upstream/rtl/vdp_sprites:219
  assign n21774 = {n21773, n21771, n21769, n21767, n21765, n21763, n21761, n21759};
  // upstream/rtl/vdp_sprites:268
  assign n21775 = n21207[2]; // extract
  // upstream/rtl/vdp_sprites:268
  assign n21776 = ~n21775;
  // upstream/rtl/vdp_sprites:268
  assign n21777 = n21207[1]; // extract
  // upstream/rtl/vdp_sprites:268
  assign n21778 = ~n21777;
  // upstream/rtl/vdp_sprites:268
  assign n21779 = n21776 & n21778;
  // upstream/rtl/vdp_sprites:268
  assign n21780 = n21776 & n21777;
  // upstream/rtl/vdp_sprites:268
  assign n21781 = n21775 & n21778;
  // upstream/rtl/vdp_sprites:268
  assign n21782 = n21775 & n21777;
  // upstream/rtl/vdp_sprites:268
  assign n21783 = n21207[0]; // extract
  // upstream/rtl/vdp_sprites:268
  assign n21784 = ~n21783;
  // upstream/rtl/vdp_sprites:268
  assign n21785 = n21779 & n21784;
  // upstream/rtl/vdp_sprites:268
  assign n21786 = n21779 & n21783;
  // upstream/rtl/vdp_sprites:268
  assign n21787 = n21780 & n21784;
  // upstream/rtl/vdp_sprites:268
  assign n21788 = n21780 & n21783;
  // upstream/rtl/vdp_sprites:268
  assign n21789 = n21781 & n21784;
  // upstream/rtl/vdp_sprites:268
  assign n21790 = n21781 & n21783;
  // upstream/rtl/vdp_sprites:268
  assign n21791 = n21782 & n21784;
  // upstream/rtl/vdp_sprites:268
  assign n21792 = n21782 & n21783;
  // upstream/rtl/vdp_sprites:268
  assign n21793 = spr_x[7:0]; // extract
  // upstream/rtl/vdp_sprites:268
  assign n21794 = n21785 ? n21210 : n21793;
  // upstream/rtl/vdp_sprites:268
  assign n21795 = spr_x[15:8]; // extract
  // upstream/rtl/vdp_sprites:268
  assign n21796 = n21786 ? n21210 : n21795;
  // upstream/rtl/vdp_sprites:268
  assign n21797 = spr_x[23:16]; // extract
  // upstream/rtl/vdp_sprites:268
  assign n21798 = n21787 ? n21210 : n21797;
  // upstream/rtl/vdp_sprites:268
  assign n21799 = spr_x[31:24]; // extract
  // upstream/rtl/vdp_sprites:268
  assign n21800 = n21788 ? n21210 : n21799;
  // upstream/rtl/vdp_sprites:268
  assign n21801 = spr_x[39:32]; // extract
  // upstream/rtl/vdp_sprites:268
  assign n21802 = n21789 ? n21210 : n21801;
  // upstream/rtl/vdp_sprites:268
  assign n21803 = spr_x[47:40]; // extract
  // upstream/rtl/vdp_sprites:268
  assign n21804 = n21790 ? n21210 : n21803;
  // upstream/rtl/vdp_sprites:268
  assign n21805 = spr_x[55:48]; // extract
  // upstream/rtl/vdp_sprites:268
  assign n21806 = n21791 ? n21210 : n21805;
  // upstream/rtl/vdp_sprites:268
  assign n21807 = spr_x[63:56]; // extract
  // upstream/rtl/vdp_sprites:268
  assign n21808 = n21792 ? n21210 : n21807;
  // upstream/rtl/vdp_sprites:268
  assign n21809 = {n21808, n21806, n21804, n21802, n21800, n21798, n21796, n21794};
  // upstream/rtl/vdp_sprites:270
  assign n21810 = n21214[2]; // extract
  // upstream/rtl/vdp_sprites:270
  assign n21811 = ~n21810;
  // upstream/rtl/vdp_sprites:270
  assign n21812 = n21214[1]; // extract
  // upstream/rtl/vdp_sprites:270
  assign n21813 = ~n21812;
  // upstream/rtl/vdp_sprites:270
  assign n21814 = n21811 & n21813;
  // upstream/rtl/vdp_sprites:270
  assign n21815 = n21811 & n21812;
  // upstream/rtl/vdp_sprites:270
  assign n21816 = n21810 & n21813;
  // upstream/rtl/vdp_sprites:270
  assign n21817 = n21810 & n21812;
  // upstream/rtl/vdp_sprites:270
  assign n21818 = n21214[0]; // extract
  // upstream/rtl/vdp_sprites:270
  assign n21819 = ~n21818;
  // upstream/rtl/vdp_sprites:270
  assign n21820 = n21814 & n21819;
  // upstream/rtl/vdp_sprites:270
  assign n21821 = n21814 & n21818;
  // upstream/rtl/vdp_sprites:270
  assign n21822 = n21815 & n21819;
  // upstream/rtl/vdp_sprites:270
  assign n21823 = n21815 & n21818;
  // upstream/rtl/vdp_sprites:270
  assign n21824 = n21816 & n21819;
  // upstream/rtl/vdp_sprites:270
  assign n21825 = n21816 & n21818;
  // upstream/rtl/vdp_sprites:270
  assign n21826 = n21817 & n21819;
  // upstream/rtl/vdp_sprites:270
  assign n21827 = n21817 & n21818;
  // upstream/rtl/vdp_sprites:270
  assign n21828 = spr_x[7:0]; // extract
  // upstream/rtl/vdp_sprites:270
  assign n21829 = n21820 ? n21217 : n21828;
  // upstream/rtl/vdp_sprites:270
  assign n21830 = spr_x[15:8]; // extract
  // upstream/rtl/vdp_sprites:270
  assign n21831 = n21821 ? n21217 : n21830;
  // upstream/rtl/vdp_sprites:270
  assign n21832 = spr_x[23:16]; // extract
  // upstream/rtl/vdp_sprites:270
  assign n21833 = n21822 ? n21217 : n21832;
  // upstream/rtl/vdp_sprites:270
  assign n21834 = spr_x[31:24]; // extract
  // upstream/rtl/vdp_sprites:270
  assign n21835 = n21823 ? n21217 : n21834;
  // upstream/rtl/vdp_sprites:270
  assign n21836 = spr_x[39:32]; // extract
  // upstream/rtl/vdp_sprites:270
  assign n21837 = n21824 ? n21217 : n21836;
  // upstream/rtl/vdp_sprites:270
  assign n21838 = spr_x[47:40]; // extract
  // upstream/rtl/vdp_sprites:270
  assign n21839 = n21825 ? n21217 : n21838;
  // upstream/rtl/vdp_sprites:270
  assign n21840 = spr_x[55:48]; // extract
  // upstream/rtl/vdp_sprites:270
  assign n21841 = n21826 ? n21217 : n21840;
  // upstream/rtl/vdp_sprites:270
  assign n21842 = spr_x[63:56]; // extract
  // upstream/rtl/vdp_sprites:270
  assign n21843 = n21827 ? n21217 : n21842;
  // upstream/rtl/vdp_sprites:270
  assign n21844 = {n21843, n21841, n21839, n21837, n21835, n21833, n21831, n21829};
  // upstream/rtl/vdp_sprites:277
  assign n21845 = n21224[2]; // extract
  // upstream/rtl/vdp_sprites:277
  assign n21846 = ~n21845;
  // upstream/rtl/vdp_sprites:277
  assign n21847 = n21224[1]; // extract
  // upstream/rtl/vdp_sprites:277
  assign n21848 = ~n21847;
  // upstream/rtl/vdp_sprites:277
  assign n21849 = n21846 & n21848;
  // upstream/rtl/vdp_sprites:277
  assign n21850 = n21846 & n21847;
  // upstream/rtl/vdp_sprites:277
  assign n21851 = n21845 & n21848;
  // upstream/rtl/vdp_sprites:277
  assign n21852 = n21845 & n21847;
  // upstream/rtl/vdp_sprites:277
  assign n21853 = n21224[0]; // extract
  // upstream/rtl/vdp_sprites:277
  assign n21854 = ~n21853;
  // upstream/rtl/vdp_sprites:277
  assign n21855 = n21849 & n21854;
  // upstream/rtl/vdp_sprites:277
  assign n21856 = n21849 & n21853;
  // upstream/rtl/vdp_sprites:277
  assign n21857 = n21850 & n21854;
  // upstream/rtl/vdp_sprites:277
  assign n21858 = n21850 & n21853;
  // upstream/rtl/vdp_sprites:277
  assign n21859 = n21851 & n21854;
  // upstream/rtl/vdp_sprites:277
  assign n21860 = n21851 & n21853;
  // upstream/rtl/vdp_sprites:277
  assign n21861 = n21852 & n21854;
  // upstream/rtl/vdp_sprites:277
  assign n21862 = n21852 & n21853;
  // upstream/rtl/vdp_sprites:277
  assign n21863 = spr_d0[7:0]; // extract
  // upstream/rtl/vdp_sprites:277
  assign n21864 = n21855 ? vram_d : n21863;
  // upstream/rtl/vdp_sprites:277
  assign n21865 = spr_d0[15:8]; // extract
  // upstream/rtl/vdp_sprites:277
  assign n21866 = n21856 ? vram_d : n21865;
  // upstream/rtl/vdp_sprites:277
  assign n21867 = spr_d0[23:16]; // extract
  // upstream/rtl/vdp_sprites:277
  assign n21868 = n21857 ? vram_d : n21867;
  // upstream/rtl/vdp_sprites:277
  assign n21869 = spr_d0[31:24]; // extract
  // upstream/rtl/vdp_sprites:277
  assign n21870 = n21858 ? vram_d : n21869;
  // upstream/rtl/vdp_sprites:277
  assign n21871 = spr_d0[39:32]; // extract
  // upstream/rtl/vdp_sprites:277
  assign n21872 = n21859 ? vram_d : n21871;
  // upstream/rtl/vdp_sprites:277
  assign n21873 = spr_d0[47:40]; // extract
  // upstream/rtl/vdp_sprites:277
  assign n21874 = n21860 ? vram_d : n21873;
  // upstream/rtl/vdp_sprites:277
  assign n21875 = spr_d0[55:48]; // extract
  // upstream/rtl/vdp_sprites:277
  assign n21876 = n21861 ? vram_d : n21875;
  // upstream/rtl/vdp_sprites:277
  assign n21877 = spr_d0[63:56]; // extract
  // upstream/rtl/vdp_sprites:277
  assign n21878 = n21862 ? vram_d : n21877;
  // upstream/rtl/vdp_sprites:277
  assign n21879 = {n21878, n21876, n21874, n21872, n21870, n21868, n21866, n21864};
  // upstream/rtl/vdp_sprites:278
  assign n21880 = n21229[2]; // extract
  // upstream/rtl/vdp_sprites:278
  assign n21881 = ~n21880;
  // upstream/rtl/vdp_sprites:278
  assign n21882 = n21229[1]; // extract
  // upstream/rtl/vdp_sprites:278
  assign n21883 = ~n21882;
  // upstream/rtl/vdp_sprites:278
  assign n21884 = n21881 & n21883;
  // upstream/rtl/vdp_sprites:278
  assign n21885 = n21881 & n21882;
  // upstream/rtl/vdp_sprites:278
  assign n21886 = n21880 & n21883;
  // upstream/rtl/vdp_sprites:278
  assign n21887 = n21880 & n21882;
  // upstream/rtl/vdp_sprites:278
  assign n21888 = n21229[0]; // extract
  // upstream/rtl/vdp_sprites:278
  assign n21889 = ~n21888;
  // upstream/rtl/vdp_sprites:278
  assign n21890 = n21884 & n21889;
  // upstream/rtl/vdp_sprites:278
  assign n21891 = n21884 & n21888;
  // upstream/rtl/vdp_sprites:278
  assign n21892 = n21885 & n21889;
  // upstream/rtl/vdp_sprites:278
  assign n21893 = n21885 & n21888;
  // upstream/rtl/vdp_sprites:278
  assign n21894 = n21886 & n21889;
  // upstream/rtl/vdp_sprites:278
  assign n21895 = n21886 & n21888;
  // upstream/rtl/vdp_sprites:278
  assign n21896 = n21887 & n21889;
  // upstream/rtl/vdp_sprites:278
  assign n21897 = n21887 & n21888;
  // upstream/rtl/vdp_sprites:278
  assign n21898 = spr_d1[7:0]; // extract
  // upstream/rtl/vdp_sprites:278
  assign n21899 = n21890 ? 8'b00000000 : n21898;
  // upstream/rtl/vdp_sprites:278
  assign n21900 = spr_d1[15:8]; // extract
  // upstream/rtl/vdp_sprites:278
  assign n21901 = n21891 ? 8'b00000000 : n21900;
  // upstream/rtl/vdp_sprites:278
  assign n21902 = spr_d1[23:16]; // extract
  // upstream/rtl/vdp_sprites:278
  assign n21903 = n21892 ? 8'b00000000 : n21902;
  // upstream/rtl/vdp_sprites:278
  assign n21904 = spr_d1[31:24]; // extract
  // upstream/rtl/vdp_sprites:278
  assign n21905 = n21893 ? 8'b00000000 : n21904;
  // upstream/rtl/vdp_sprites:278
  assign n21906 = spr_d1[39:32]; // extract
  // upstream/rtl/vdp_sprites:278
  assign n21907 = n21894 ? 8'b00000000 : n21906;
  // upstream/rtl/vdp_sprites:278
  assign n21908 = spr_d1[47:40]; // extract
  // upstream/rtl/vdp_sprites:278
  assign n21909 = n21895 ? 8'b00000000 : n21908;
  // upstream/rtl/vdp_sprites:278
  assign n21910 = spr_d1[55:48]; // extract
  // upstream/rtl/vdp_sprites:278
  assign n21911 = n21896 ? 8'b00000000 : n21910;
  // upstream/rtl/vdp_sprites:278
  assign n21912 = spr_d1[63:56]; // extract
  // upstream/rtl/vdp_sprites:278
  assign n21913 = n21897 ? 8'b00000000 : n21912;
  // upstream/rtl/vdp_sprites:278
  assign n21914 = {n21913, n21911, n21909, n21907, n21905, n21903, n21901, n21899};
  // upstream/rtl/vdp_sprites:279
  assign n21915 = n21235[2]; // extract
  // upstream/rtl/vdp_sprites:279
  assign n21916 = ~n21915;
  // upstream/rtl/vdp_sprites:279
  assign n21917 = n21235[1]; // extract
  // upstream/rtl/vdp_sprites:279
  assign n21918 = ~n21917;
  // upstream/rtl/vdp_sprites:279
  assign n21919 = n21916 & n21918;
  // upstream/rtl/vdp_sprites:279
  assign n21920 = n21916 & n21917;
  // upstream/rtl/vdp_sprites:279
  assign n21921 = n21915 & n21918;
  // upstream/rtl/vdp_sprites:279
  assign n21922 = n21915 & n21917;
  // upstream/rtl/vdp_sprites:279
  assign n21923 = n21235[0]; // extract
  // upstream/rtl/vdp_sprites:279
  assign n21924 = ~n21923;
  // upstream/rtl/vdp_sprites:279
  assign n21925 = n21919 & n21924;
  // upstream/rtl/vdp_sprites:279
  assign n21926 = n21919 & n21923;
  // upstream/rtl/vdp_sprites:279
  assign n21927 = n21920 & n21924;
  // upstream/rtl/vdp_sprites:279
  assign n21928 = n21920 & n21923;
  // upstream/rtl/vdp_sprites:279
  assign n21929 = n21921 & n21924;
  // upstream/rtl/vdp_sprites:279
  assign n21930 = n21921 & n21923;
  // upstream/rtl/vdp_sprites:279
  assign n21931 = n21922 & n21924;
  // upstream/rtl/vdp_sprites:279
  assign n21932 = n21922 & n21923;
  // upstream/rtl/vdp_sprites:279
  assign n21933 = spr_d2[7:0]; // extract
  // upstream/rtl/vdp_sprites:279
  assign n21934 = n21925 ? 8'b00000000 : n21933;
  // upstream/rtl/vdp_sprites:279
  assign n21935 = spr_d2[15:8]; // extract
  // upstream/rtl/vdp_sprites:279
  assign n21936 = n21926 ? 8'b00000000 : n21935;
  // upstream/rtl/vdp_sprites:279
  assign n21937 = spr_d2[23:16]; // extract
  // upstream/rtl/vdp_sprites:279
  assign n21938 = n21927 ? 8'b00000000 : n21937;
  // upstream/rtl/vdp_sprites:279
  assign n21939 = spr_d2[31:24]; // extract
  // upstream/rtl/vdp_sprites:279
  assign n21940 = n21928 ? 8'b00000000 : n21939;
  // upstream/rtl/vdp_sprites:279
  assign n21941 = spr_d2[39:32]; // extract
  // upstream/rtl/vdp_sprites:279
  assign n21942 = n21929 ? 8'b00000000 : n21941;
  // upstream/rtl/vdp_sprites:279
  assign n21943 = spr_d2[47:40]; // extract
  // upstream/rtl/vdp_sprites:279
  assign n21944 = n21930 ? 8'b00000000 : n21943;
  // upstream/rtl/vdp_sprites:279
  assign n21945 = spr_d2[55:48]; // extract
  // upstream/rtl/vdp_sprites:279
  assign n21946 = n21931 ? 8'b00000000 : n21945;
  // upstream/rtl/vdp_sprites:279
  assign n21947 = spr_d2[63:56]; // extract
  // upstream/rtl/vdp_sprites:279
  assign n21948 = n21932 ? 8'b00000000 : n21947;
  // upstream/rtl/vdp_sprites:279
  assign n21949 = {n21948, n21946, n21944, n21942, n21940, n21938, n21936, n21934};
  // upstream/rtl/vdp_sprites:280
  assign n21950 = n21241[2]; // extract
  // upstream/rtl/vdp_sprites:280
  assign n21951 = ~n21950;
  // upstream/rtl/vdp_sprites:280
  assign n21952 = n21241[1]; // extract
  // upstream/rtl/vdp_sprites:280
  assign n21953 = ~n21952;
  // upstream/rtl/vdp_sprites:280
  assign n21954 = n21951 & n21953;
  // upstream/rtl/vdp_sprites:280
  assign n21955 = n21951 & n21952;
  // upstream/rtl/vdp_sprites:280
  assign n21956 = n21950 & n21953;
  // upstream/rtl/vdp_sprites:280
  assign n21957 = n21950 & n21952;
  // upstream/rtl/vdp_sprites:280
  assign n21958 = n21241[0]; // extract
  // upstream/rtl/vdp_sprites:280
  assign n21959 = ~n21958;
  // upstream/rtl/vdp_sprites:280
  assign n21960 = n21954 & n21959;
  // upstream/rtl/vdp_sprites:280
  assign n21961 = n21954 & n21958;
  // upstream/rtl/vdp_sprites:280
  assign n21962 = n21955 & n21959;
  // upstream/rtl/vdp_sprites:280
  assign n21963 = n21955 & n21958;
  // upstream/rtl/vdp_sprites:280
  assign n21964 = n21956 & n21959;
  // upstream/rtl/vdp_sprites:280
  assign n21965 = n21956 & n21958;
  // upstream/rtl/vdp_sprites:280
  assign n21966 = n21957 & n21959;
  // upstream/rtl/vdp_sprites:280
  assign n21967 = n21957 & n21958;
  // upstream/rtl/vdp_sprites:280
  assign n21968 = spr_d3[7:0]; // extract
  // upstream/rtl/vdp_sprites:280
  assign n21969 = n21960 ? m2_flags : n21968;
  // upstream/rtl/vdp_sprites:280
  assign n21970 = spr_d3[15:8]; // extract
  // upstream/rtl/vdp_sprites:280
  assign n21971 = n21961 ? m2_flags : n21970;
  // upstream/rtl/vdp_sprites:280
  assign n21972 = spr_d3[23:16]; // extract
  // upstream/rtl/vdp_sprites:280
  assign n21973 = n21962 ? m2_flags : n21972;
  // upstream/rtl/vdp_sprites:280
  assign n21974 = spr_d3[31:24]; // extract
  // upstream/rtl/vdp_sprites:280
  assign n21975 = n21963 ? m2_flags : n21974;
  // upstream/rtl/vdp_sprites:280
  assign n21976 = spr_d3[39:32]; // extract
  // upstream/rtl/vdp_sprites:280
  assign n21977 = n21964 ? m2_flags : n21976;
  // upstream/rtl/vdp_sprites:280
  assign n21978 = spr_d3[47:40]; // extract
  // upstream/rtl/vdp_sprites:280
  assign n21979 = n21965 ? m2_flags : n21978;
  // upstream/rtl/vdp_sprites:280
  assign n21980 = spr_d3[55:48]; // extract
  // upstream/rtl/vdp_sprites:280
  assign n21981 = n21966 ? m2_flags : n21980;
  // upstream/rtl/vdp_sprites:280
  assign n21982 = spr_d3[63:56]; // extract
  // upstream/rtl/vdp_sprites:280
  assign n21983 = n21967 ? m2_flags : n21982;
  // upstream/rtl/vdp_sprites:280
  assign n21984 = {n21983, n21981, n21979, n21977, n21975, n21973, n21971, n21969};
  // upstream/rtl/vdp_sprites:286
  assign n21985 = n21251[2]; // extract
  // upstream/rtl/vdp_sprites:286
  assign n21986 = ~n21985;
  // upstream/rtl/vdp_sprites:286
  assign n21987 = n21251[1]; // extract
  // upstream/rtl/vdp_sprites:286
  assign n21988 = ~n21987;
  // upstream/rtl/vdp_sprites:286
  assign n21989 = n21986 & n21988;
  // upstream/rtl/vdp_sprites:286
  assign n21990 = n21986 & n21987;
  // upstream/rtl/vdp_sprites:286
  assign n21991 = n21985 & n21988;
  // upstream/rtl/vdp_sprites:286
  assign n21992 = n21985 & n21987;
  // upstream/rtl/vdp_sprites:286
  assign n21993 = n21251[0]; // extract
  // upstream/rtl/vdp_sprites:286
  assign n21994 = ~n21993;
  // upstream/rtl/vdp_sprites:286
  assign n21995 = n21989 & n21994;
  // upstream/rtl/vdp_sprites:286
  assign n21996 = n21989 & n21993;
  // upstream/rtl/vdp_sprites:286
  assign n21997 = n21990 & n21994;
  // upstream/rtl/vdp_sprites:286
  assign n21998 = n21990 & n21993;
  // upstream/rtl/vdp_sprites:286
  assign n21999 = n21991 & n21994;
  // upstream/rtl/vdp_sprites:286
  assign n22000 = n21991 & n21993;
  // upstream/rtl/vdp_sprites:286
  assign n22001 = n21992 & n21994;
  // upstream/rtl/vdp_sprites:286
  assign n22002 = n21992 & n21993;
  // upstream/rtl/vdp_sprites:286
  assign n22003 = spr_d1[7:0]; // extract
  // upstream/rtl/vdp_sprites:286
  assign n22004 = n21995 ? vram_d : n22003;
  // upstream/rtl/vdp_sprites:286
  assign n22005 = spr_d1[15:8]; // extract
  // upstream/rtl/vdp_sprites:286
  assign n22006 = n21996 ? vram_d : n22005;
  // upstream/rtl/vdp_sprites:286
  assign n22007 = spr_d1[23:16]; // extract
  // upstream/rtl/vdp_sprites:286
  assign n22008 = n21997 ? vram_d : n22007;
  // upstream/rtl/vdp_sprites:286
  assign n22009 = spr_d1[31:24]; // extract
  // upstream/rtl/vdp_sprites:286
  assign n22010 = n21998 ? vram_d : n22009;
  // upstream/rtl/vdp_sprites:286
  assign n22011 = spr_d1[39:32]; // extract
  // upstream/rtl/vdp_sprites:286
  assign n22012 = n21999 ? vram_d : n22011;
  // upstream/rtl/vdp_sprites:286
  assign n22013 = spr_d1[47:40]; // extract
  // upstream/rtl/vdp_sprites:286
  assign n22014 = n22000 ? vram_d : n22013;
  // upstream/rtl/vdp_sprites:286
  assign n22015 = spr_d1[55:48]; // extract
  // upstream/rtl/vdp_sprites:286
  assign n22016 = n22001 ? vram_d : n22015;
  // upstream/rtl/vdp_sprites:286
  assign n22017 = spr_d1[63:56]; // extract
  // upstream/rtl/vdp_sprites:286
  assign n22018 = n22002 ? vram_d : n22017;
  // upstream/rtl/vdp_sprites:286
  assign n22019 = {n22018, n22016, n22014, n22012, n22010, n22008, n22006, n22004};
  // upstream/rtl/vdp_sprites:288
  assign n22020 = n21257[2]; // extract
  // upstream/rtl/vdp_sprites:288
  assign n22021 = ~n22020;
  // upstream/rtl/vdp_sprites:288
  assign n22022 = n21257[1]; // extract
  // upstream/rtl/vdp_sprites:288
  assign n22023 = ~n22022;
  // upstream/rtl/vdp_sprites:288
  assign n22024 = n22021 & n22023;
  // upstream/rtl/vdp_sprites:288
  assign n22025 = n22021 & n22022;
  // upstream/rtl/vdp_sprites:288
  assign n22026 = n22020 & n22023;
  // upstream/rtl/vdp_sprites:288
  assign n22027 = n22020 & n22022;
  // upstream/rtl/vdp_sprites:288
  assign n22028 = n21257[0]; // extract
  // upstream/rtl/vdp_sprites:288
  assign n22029 = ~n22028;
  // upstream/rtl/vdp_sprites:288
  assign n22030 = n22024 & n22029;
  // upstream/rtl/vdp_sprites:288
  assign n22031 = n22024 & n22028;
  // upstream/rtl/vdp_sprites:288
  assign n22032 = n22025 & n22029;
  // upstream/rtl/vdp_sprites:288
  assign n22033 = n22025 & n22028;
  // upstream/rtl/vdp_sprites:288
  assign n22034 = n22026 & n22029;
  // upstream/rtl/vdp_sprites:288
  assign n22035 = n22026 & n22028;
  // upstream/rtl/vdp_sprites:288
  assign n22036 = n22027 & n22029;
  // upstream/rtl/vdp_sprites:288
  assign n22037 = n22027 & n22028;
  // upstream/rtl/vdp_sprites:288
  assign n22038 = enable[0]; // extract
  // upstream/rtl/vdp_sprites:288
  assign n22039 = n22030 ? 1'b1 : n22038;
  // upstream/rtl/vdp_sprites:288
  assign n22040 = enable[1]; // extract
  // upstream/rtl/vdp_sprites:288
  assign n22041 = n22031 ? 1'b1 : n22040;
  // upstream/rtl/vdp_sprites:288
  assign n22042 = enable[2]; // extract
  // upstream/rtl/vdp_sprites:288
  assign n22043 = n22032 ? 1'b1 : n22042;
  // upstream/rtl/vdp_sprites:288
  assign n22044 = enable[3]; // extract
  // upstream/rtl/vdp_sprites:288
  assign n22045 = n22033 ? 1'b1 : n22044;
  // upstream/rtl/vdp_sprites:288
  assign n22046 = enable[4]; // extract
  // upstream/rtl/vdp_sprites:288
  assign n22047 = n22034 ? 1'b1 : n22046;
  // upstream/rtl/vdp_sprites:288
  assign n22048 = enable[5]; // extract
  // upstream/rtl/vdp_sprites:288
  assign n22049 = n22035 ? 1'b1 : n22048;
  // upstream/rtl/vdp_sprites:288
  assign n22050 = enable[6]; // extract
  // upstream/rtl/vdp_sprites:288
  assign n22051 = n22036 ? 1'b1 : n22050;
  // upstream/rtl/vdp_sprites:288
  assign n22052 = enable[7]; // extract
  // upstream/rtl/vdp_sprites:288
  assign n22053 = n22037 ? 1'b1 : n22052;
  // upstream/rtl/vdp_sprites:288
  assign n22054 = {n22053, n22051, n22049, n22047, n22045, n22043, n22041, n22039};
endmodule
