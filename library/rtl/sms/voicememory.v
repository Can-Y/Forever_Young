// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module voicememory_Brtl
  (input  clk,
   input  reset,
   input  \idata[am] ,
   input  \idata[pm] ,
   input  \idata[eg] ,
   input  \idata[kr] ,
   input  [3:0] \idata[ml] ,
   input  [1:0] \idata[kl] ,
   input  [5:0] \idata[tl] ,
   input  \idata[wf] ,
   input  [2:0] \idata[fb] ,
   input  [3:0] \idata[ar] ,
   input  [3:0] \idata[dr] ,
   input  [3:0] \idata[sl] ,
   input  [3:0] \idata[rr] ,
   input  wr,
   input  [5:0] rwaddr,
   input  [5:0] roaddr,
   output \odata[am] ,
   output \odata[pm] ,
   output \odata[eg] ,
   output \odata[kr] ,
   output [3:0] \odata[ml] ,
   output [1:0] \odata[kl] ,
   output [5:0] \odata[tl] ,
   output \odata[wf] ,
   output [2:0] \odata[fb] ,
   output [3:0] \odata[ar] ,
   output [3:0] \odata[dr] ,
   output [3:0] \odata[sl] ,
   output [3:0] \odata[rr] ,
   output \rodata[am] ,
   output \rodata[pm] ,
   output \rodata[eg] ,
   output \rodata[kr] ,
   output [3:0] \rodata[ml] ,
   output [1:0] \rodata[kl] ,
   output [5:0] \rodata[tl] ,
   output \rodata[wf] ,
   output [2:0] \rodata[fb] ,
   output [3:0] \rodata[ar] ,
   output [3:0] \rodata[dr] ,
   output [3:0] \rodata[sl] ,
   output [3:0] \rodata[rr] ,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [35:0] n22304;
  wire n22306;
  wire n22307;
  wire n22308;
  wire n22309;
  wire [3:0] n22310;
  wire [1:0] n22311;
  wire [5:0] n22312;
  wire n22313;
  wire [2:0] n22314;
  wire [3:0] n22315;
  wire [3:0] n22316;
  wire [3:0] n22317;
  wire [3:0] n22318;
  wire n22320;
  wire n22321;
  wire n22322;
  wire n22323;
  wire [3:0] n22324;
  wire [1:0] n22325;
  wire [5:0] n22326;
  wire n22327;
  wire [2:0] n22328;
  wire [3:0] n22329;
  wire [3:0] n22330;
  wire [3:0] n22331;
  wire [3:0] n22332;
  wire [1367:0] voices;
  wire [5:0] rom_addr;
  wire [35:0] rom_data;
  wire [1:0] rstate;
  wire [31:0] ss_local_data;
  wire ss_mem_active;
  wire [5:0] ss_mem_index;
  wire ss_mem_ready;
  wire [31:0] ss_voice_low;
  wire [35:0] ss_mem_vector;
  wire [35:0] rom2413_n22337;
  wire \rom2413.data[am] ;
  wire \rom2413.data[pm] ;
  wire \rom2413.data[eg] ;
  wire \rom2413.data[kr] ;
  wire [3:0] \rom2413.data[ml] ;
  wire [1:0] \rom2413.data[kl] ;
  wire [5:0] \rom2413.data[tl] ;
  wire \rom2413.data[wf] ;
  wire [2:0] \rom2413.data[fb] ;
  wire [3:0] \rom2413.data[ar] ;
  wire [3:0] \rom2413.data[dr] ;
  wire [3:0] \rom2413.data[sl] ;
  wire [3:0] \rom2413.data[rr] ;
  wire [35:0] n22338;
  wire [5:0] n22341_init_id;
  wire [31:0] n22345;
  wire n22347;
  wire n22350;
  wire n22352;
  wire [31:0] n22353;
  wire n22355;
  wire n22357;
  wire n22359;
  wire [5:0] n22361;
  wire n22368;
  wire n22369;
  wire [1:0] n22370;
  wire n22371;
  wire [2:0] n22372;
  wire n22373;
  wire [3:0] n22374;
  wire [3:0] n22375;
  wire [7:0] n22376;
  wire [1:0] n22377;
  wire [9:0] n22378;
  wire [5:0] n22379;
  wire [15:0] n22380;
  wire n22381;
  wire [16:0] n22382;
  wire [2:0] n22383;
  wire [19:0] n22384;
  wire [3:0] n22385;
  wire [23:0] n22386;
  wire [3:0] n22387;
  wire [27:0] n22388;
  wire [3:0] n22389;
  wire [31:0] n22390;
  wire [3:0] n22391;
  wire [35:0] n22392;
  wire [31:0] n22394;
  wire [31:0] n22396;
  wire [5:0] n22397;
  wire n22399;
  wire [2:0] n22400;
  reg [1367:0] n22402;
  reg [5:0] n22404;
  reg [1:0] n22409;
  reg [5:0] n22411;
  wire [5:0] n22413;
  wire n22420;
  wire n22421;
  wire [1:0] n22422;
  wire n22423;
  wire [2:0] n22424;
  wire n22425;
  wire [3:0] n22426;
  wire [3:0] n22427;
  wire [7:0] n22428;
  wire [1:0] n22429;
  wire [9:0] n22430;
  wire [5:0] n22431;
  wire [15:0] n22432;
  wire n22433;
  wire [16:0] n22434;
  wire [2:0] n22435;
  wire [19:0] n22436;
  wire [3:0] n22437;
  wire [23:0] n22438;
  wire [3:0] n22439;
  wire [27:0] n22440;
  wire [3:0] n22441;
  wire [31:0] n22442;
  wire [3:0] n22443;
  wire [35:0] n22444;
  wire [1367:0] n22446;
  wire [1367:0] n22447;
  wire n22451;
  wire n22452;
  wire [5:0] n22454;
  wire [3:0] n22456;
  wire [35:0] n22457;
  wire [1367:0] n22459;
  wire [31:0] n22460;
  wire [1367:0] n22461;
  wire n22462;
  wire [1367:0] n22463;
  wire n22464;
  wire n22465;
  wire [31:0] n22466;
  wire n22467;
  wire [5:0] n22470;
  wire n22477;
  wire n22478;
  wire n22479;
  wire n22480;
  wire [3:0] n22481;
  wire [1:0] n22482;
  wire [5:0] n22483;
  wire n22484;
  wire [2:0] n22485;
  wire [3:0] n22486;
  wire [3:0] n22487;
  wire [3:0] n22488;
  wire [3:0] n22489;
  wire [35:0] n22490;
  wire [5:0] n22493;
  wire n22500;
  wire n22501;
  wire n22502;
  wire n22503;
  wire [3:0] n22504;
  wire [1:0] n22505;
  wire [5:0] n22506;
  wire n22507;
  wire [2:0] n22508;
  wire [3:0] n22509;
  wire [3:0] n22510;
  wire [3:0] n22511;
  wire [3:0] n22512;
  wire [35:0] n22513;
  wire [35:0] n22514;
  wire [5:0] n22517;
  wire n22524;
  wire n22525;
  wire n22526;
  wire n22527;
  wire [3:0] n22528;
  wire [1:0] n22529;
  wire [5:0] n22530;
  wire n22531;
  wire [2:0] n22532;
  wire [3:0] n22533;
  wire [3:0] n22534;
  wire [3:0] n22535;
  wire [3:0] n22536;
  wire [35:0] n22537;
  wire [31:0] n22559;
  wire n22561;
  wire n22562;
  wire [31:0] n22563;
  wire n22565;
  wire n22566;
  wire n22567;
  wire [31:0] n22569;
  wire [31:0] n22571;
  wire [31:0] n22573;
  wire [5:0] n22574;
  wire [31:0] n22575;
  wire n22577;
  wire [31:0] n22578;
  wire n22580;
  wire n22581;
  wire [5:0] n22582;
  wire n22589;
  wire n22590;
  wire [1:0] n22591;
  wire n22592;
  wire [2:0] n22593;
  wire n22594;
  wire [3:0] n22595;
  wire [3:0] n22596;
  wire [7:0] n22597;
  wire [1:0] n22598;
  wire [9:0] n22599;
  wire [5:0] n22600;
  wire [15:0] n22601;
  wire n22602;
  wire [16:0] n22603;
  wire [2:0] n22604;
  wire [19:0] n22605;
  wire [3:0] n22606;
  wire [23:0] n22607;
  wire [3:0] n22608;
  wire [27:0] n22609;
  wire [3:0] n22610;
  wire [31:0] n22611;
  wire [3:0] n22612;
  wire [35:0] n22613;
  wire [31:0] n22614;
  wire n22615;
  wire n22616;
  wire [31:0] n22617;
  wire [3:0] n22618;
  wire [31:0] n22620;
  wire [31:0] n22621;
  wire n22623;
  wire [35:0] n22624;
  reg [35:0] n22625;
  wire n22626;
  wire [35:0] n22627;
  reg [35:0] n22628;
  wire n22629;
  wire [1367:0] n22630;
  reg [1367:0] n22631;
  wire n22632;
  wire n22633;
  wire [5:0] n22634;
  reg [5:0] n22635;
  wire [1:0] n22636;
  reg [1:0] n22637;
  reg n22638;
  wire n22639;
  wire [31:0] n22640;
  reg [31:0] n22641;
  wire [5:0] n22642;
  reg [5:0] n22643;
  wire n22644;
  wire n22645;
  wire n22646;
  wire n22647;
  wire n22648;
  wire n22649;
  wire n22650;
  wire n22651;
  wire n22652;
  wire n22653;
  wire n22654;
  wire n22655;
  wire n22656;
  wire n22657;
  wire n22658;
  wire n22659;
  wire n22660;
  wire n22661;
  wire n22662;
  wire n22663;
  wire n22664;
  wire n22665;
  wire n22666;
  wire n22667;
  wire n22668;
  wire n22669;
  wire n22670;
  wire n22671;
  wire n22672;
  wire n22673;
  wire n22674;
  wire n22675;
  wire n22676;
  wire n22677;
  wire n22678;
  wire n22679;
  wire n22680;
  wire n22681;
  wire n22682;
  wire n22683;
  wire n22684;
  wire n22685;
  wire n22686;
  wire n22687;
  wire n22688;
  wire n22689;
  wire n22690;
  wire n22691;
  wire n22692;
  wire n22693;
  wire n22694;
  wire n22695;
  wire n22696;
  wire n22697;
  wire n22698;
  wire n22699;
  wire n22700;
  wire n22701;
  wire n22702;
  wire n22703;
  wire n22704;
  wire n22705;
  wire n22706;
  wire n22707;
  wire n22708;
  wire n22709;
  wire n22710;
  wire n22711;
  wire n22712;
  wire n22713;
  wire n22714;
  wire n22715;
  wire n22716;
  wire n22717;
  wire n22718;
  wire n22719;
  wire n22720;
  wire n22721;
  wire n22722;
  wire n22723;
  wire n22724;
  wire n22725;
  wire n22726;
  wire n22727;
  wire n22728;
  wire n22729;
  wire n22730;
  wire [35:0] n22731;
  wire [35:0] n22732;
  wire [35:0] n22733;
  wire [35:0] n22734;
  wire [35:0] n22735;
  wire [35:0] n22736;
  wire [35:0] n22737;
  wire [35:0] n22738;
  wire [35:0] n22739;
  wire [35:0] n22740;
  wire [35:0] n22741;
  wire [35:0] n22742;
  wire [35:0] n22743;
  wire [35:0] n22744;
  wire [35:0] n22745;
  wire [35:0] n22746;
  wire [35:0] n22747;
  wire [35:0] n22748;
  wire [35:0] n22749;
  wire [35:0] n22750;
  wire [35:0] n22751;
  wire [35:0] n22752;
  wire [35:0] n22753;
  wire [35:0] n22754;
  wire [35:0] n22755;
  wire [35:0] n22756;
  wire [35:0] n22757;
  wire [35:0] n22758;
  wire [35:0] n22759;
  wire [35:0] n22760;
  wire [35:0] n22761;
  wire [35:0] n22762;
  wire [35:0] n22763;
  wire [35:0] n22764;
  wire [35:0] n22765;
  wire [35:0] n22766;
  wire [35:0] n22767;
  wire [35:0] n22768;
  wire [35:0] n22769;
  wire [35:0] n22770;
  wire [35:0] n22771;
  wire [35:0] n22772;
  wire [35:0] n22773;
  wire [35:0] n22774;
  wire [35:0] n22775;
  wire [35:0] n22776;
  wire [35:0] n22777;
  wire [35:0] n22778;
  wire [35:0] n22779;
  wire [35:0] n22780;
  wire [35:0] n22781;
  wire [35:0] n22782;
  wire [35:0] n22783;
  wire [35:0] n22784;
  wire [35:0] n22785;
  wire [35:0] n22786;
  wire [35:0] n22787;
  wire [35:0] n22788;
  wire [35:0] n22789;
  wire [35:0] n22790;
  wire [35:0] n22791;
  wire [35:0] n22792;
  wire [35:0] n22793;
  wire [35:0] n22794;
  wire [35:0] n22795;
  wire [35:0] n22796;
  wire [35:0] n22797;
  wire [35:0] n22798;
  wire [35:0] n22799;
  wire [35:0] n22800;
  wire [35:0] n22801;
  wire [35:0] n22802;
  wire [35:0] n22803;
  wire [35:0] n22804;
  wire [35:0] n22805;
  wire [35:0] n22806;
  wire [1367:0] n22807;
  wire n22808;
  wire n22809;
  wire n22810;
  wire n22811;
  wire n22812;
  wire n22813;
  wire n22814;
  wire n22815;
  wire n22816;
  wire n22817;
  wire n22818;
  wire n22819;
  wire n22820;
  wire n22821;
  wire n22822;
  wire n22823;
  wire n22824;
  wire n22825;
  wire n22826;
  wire n22827;
  wire n22828;
  wire n22829;
  wire n22830;
  wire n22831;
  wire n22832;
  wire n22833;
  wire n22834;
  wire n22835;
  wire n22836;
  wire n22837;
  wire n22838;
  wire n22839;
  wire n22840;
  wire n22841;
  wire n22842;
  wire n22843;
  wire n22844;
  wire n22845;
  wire n22846;
  wire n22847;
  wire n22848;
  wire n22849;
  wire n22850;
  wire n22851;
  wire n22852;
  wire n22853;
  wire n22854;
  wire n22855;
  wire n22856;
  wire n22857;
  wire n22858;
  wire n22859;
  wire n22860;
  wire n22861;
  wire n22862;
  wire n22863;
  wire n22864;
  wire n22865;
  wire n22866;
  wire n22867;
  wire n22868;
  wire n22869;
  wire n22870;
  wire n22871;
  wire n22872;
  wire n22873;
  wire n22874;
  wire n22875;
  wire n22876;
  wire n22877;
  wire n22878;
  wire n22879;
  wire n22880;
  wire n22881;
  wire n22882;
  wire n22883;
  wire n22884;
  wire n22885;
  wire n22886;
  wire n22887;
  wire n22888;
  wire n22889;
  wire n22890;
  wire n22891;
  wire n22892;
  wire n22893;
  wire n22894;
  wire [35:0] n22895;
  wire [35:0] n22896;
  wire [35:0] n22897;
  wire [35:0] n22898;
  wire [35:0] n22899;
  wire [35:0] n22900;
  wire [35:0] n22901;
  wire [35:0] n22902;
  wire [35:0] n22903;
  wire [35:0] n22904;
  wire [35:0] n22905;
  wire [35:0] n22906;
  wire [35:0] n22907;
  wire [35:0] n22908;
  wire [35:0] n22909;
  wire [35:0] n22910;
  wire [35:0] n22911;
  wire [35:0] n22912;
  wire [35:0] n22913;
  wire [35:0] n22914;
  wire [35:0] n22915;
  wire [35:0] n22916;
  wire [35:0] n22917;
  wire [35:0] n22918;
  wire [35:0] n22919;
  wire [35:0] n22920;
  wire [35:0] n22921;
  wire [35:0] n22922;
  wire [35:0] n22923;
  wire [35:0] n22924;
  wire [35:0] n22925;
  wire [35:0] n22926;
  wire [35:0] n22927;
  wire [35:0] n22928;
  wire [35:0] n22929;
  wire [35:0] n22930;
  wire [35:0] n22931;
  wire [35:0] n22932;
  wire [35:0] n22933;
  wire [35:0] n22934;
  wire [35:0] n22935;
  wire [35:0] n22936;
  wire [35:0] n22937;
  wire [35:0] n22938;
  wire [35:0] n22939;
  wire [35:0] n22940;
  wire [35:0] n22941;
  wire [35:0] n22942;
  wire [35:0] n22943;
  wire [35:0] n22944;
  wire [35:0] n22945;
  wire [35:0] n22946;
  wire [35:0] n22947;
  wire [35:0] n22948;
  wire [35:0] n22949;
  wire [35:0] n22950;
  wire [35:0] n22951;
  wire [35:0] n22952;
  wire [35:0] n22953;
  wire [35:0] n22954;
  wire [35:0] n22955;
  wire [35:0] n22956;
  wire [35:0] n22957;
  wire [35:0] n22958;
  wire [35:0] n22959;
  wire [35:0] n22960;
  wire [35:0] n22961;
  wire [35:0] n22962;
  wire [35:0] n22963;
  wire [35:0] n22964;
  wire [35:0] n22965;
  wire [35:0] n22966;
  wire [35:0] n22967;
  wire [35:0] n22968;
  wire [35:0] n22969;
  wire [35:0] n22970;
  wire [1367:0] n22971;
  wire n22972;
  wire n22973;
  wire n22974;
  wire n22975;
  wire n22976;
  wire n22977;
  wire n22978;
  wire n22979;
  wire n22980;
  wire n22981;
  wire n22982;
  wire n22983;
  wire n22984;
  wire n22985;
  wire n22986;
  wire n22987;
  wire n22988;
  wire n22989;
  wire n22990;
  wire n22991;
  wire n22992;
  wire n22993;
  wire n22994;
  wire n22995;
  wire n22996;
  wire n22997;
  wire n22998;
  wire n22999;
  wire n23000;
  wire n23001;
  wire n23002;
  wire n23003;
  wire n23004;
  wire n23005;
  wire n23006;
  wire n23007;
  wire n23008;
  wire n23009;
  wire n23010;
  wire n23011;
  wire n23012;
  wire n23013;
  wire n23014;
  wire n23015;
  wire n23016;
  wire n23017;
  wire n23018;
  wire n23019;
  wire n23020;
  wire n23021;
  wire n23022;
  wire n23023;
  wire n23024;
  wire n23025;
  wire n23026;
  wire n23027;
  wire n23028;
  wire n23029;
  wire n23030;
  wire n23031;
  wire n23032;
  wire n23033;
  wire n23034;
  wire n23035;
  wire n23036;
  wire n23037;
  wire n23038;
  wire n23039;
  wire n23040;
  wire n23041;
  wire n23042;
  wire n23043;
  wire n23044;
  wire n23045;
  wire n23046;
  wire n23047;
  wire n23048;
  wire n23049;
  wire n23050;
  wire n23051;
  wire n23052;
  wire n23053;
  wire n23054;
  wire n23055;
  wire n23056;
  wire n23057;
  wire n23058;
  wire [35:0] n23059;
  wire [35:0] n23060;
  wire [35:0] n23061;
  wire [35:0] n23062;
  wire [35:0] n23063;
  wire [35:0] n23064;
  wire [35:0] n23065;
  wire [35:0] n23066;
  wire [35:0] n23067;
  wire [35:0] n23068;
  wire [35:0] n23069;
  wire [35:0] n23070;
  wire [35:0] n23071;
  wire [35:0] n23072;
  wire [35:0] n23073;
  wire [35:0] n23074;
  wire [35:0] n23075;
  wire [35:0] n23076;
  wire [35:0] n23077;
  wire [35:0] n23078;
  wire [35:0] n23079;
  wire [35:0] n23080;
  wire [35:0] n23081;
  wire [35:0] n23082;
  wire [35:0] n23083;
  wire [35:0] n23084;
  wire [35:0] n23085;
  wire [35:0] n23086;
  wire [35:0] n23087;
  wire [35:0] n23088;
  wire [35:0] n23089;
  wire [35:0] n23090;
  wire [35:0] n23091;
  wire [35:0] n23092;
  wire [35:0] n23093;
  wire [35:0] n23094;
  wire [35:0] n23095;
  wire [35:0] n23096;
  wire [35:0] n23097;
  wire [35:0] n23098;
  wire [35:0] n23099;
  wire [35:0] n23100;
  wire [35:0] n23101;
  wire [35:0] n23102;
  wire [35:0] n23103;
  wire [35:0] n23104;
  wire [35:0] n23105;
  wire [35:0] n23106;
  wire [35:0] n23107;
  wire [35:0] n23108;
  wire [35:0] n23109;
  wire [35:0] n23110;
  wire [35:0] n23111;
  wire [35:0] n23112;
  wire [35:0] n23113;
  wire [35:0] n23114;
  wire [35:0] n23115;
  wire [35:0] n23116;
  wire [35:0] n23117;
  wire [35:0] n23118;
  wire [35:0] n23119;
  wire [35:0] n23120;
  wire [35:0] n23121;
  wire [35:0] n23122;
  wire [35:0] n23123;
  wire [35:0] n23124;
  wire [35:0] n23125;
  wire [35:0] n23126;
  wire [35:0] n23127;
  wire [35:0] n23128;
  wire [35:0] n23129;
  wire [35:0] n23130;
  wire [35:0] n23131;
  wire [35:0] n23132;
  wire [35:0] n23133;
  wire [35:0] n23134;
  wire [1367:0] n23135;
  wire [2303:0] n23137;
  wire [35:0] n23138;
  wire [2303:0] n23140;
  wire [35:0] n23141;
  wire [2303:0] n23143;
  wire [35:0] n23144;
  assign \odata[am]  = n22306; //(module output)
  assign \odata[pm]  = n22307; //(module output)
  assign \odata[eg]  = n22308; //(module output)
  assign \odata[kr]  = n22309; //(module output)
  assign \odata[ml]  = n22310; //(module output)
  assign \odata[kl]  = n22311; //(module output)
  assign \odata[tl]  = n22312; //(module output)
  assign \odata[wf]  = n22313; //(module output)
  assign \odata[fb]  = n22314; //(module output)
  assign \odata[ar]  = n22315; //(module output)
  assign \odata[dr]  = n22316; //(module output)
  assign \odata[sl]  = n22317; //(module output)
  assign \odata[rr]  = n22318; //(module output)
  assign \rodata[am]  = n22320; //(module output)
  assign \rodata[pm]  = n22321; //(module output)
  assign \rodata[eg]  = n22322; //(module output)
  assign \rodata[kr]  = n22323; //(module output)
  assign \rodata[ml]  = n22324; //(module output)
  assign \rodata[kl]  = n22325; //(module output)
  assign \rodata[tl]  = n22326; //(module output)
  assign \rodata[wf]  = n22327; //(module output)
  assign \rodata[fb]  = n22328; //(module output)
  assign \rodata[ar]  = n22329; //(module output)
  assign \rodata[dr]  = n22330; //(module output)
  assign \rodata[sl]  = n22331; //(module output)
  assign \rodata[rr]  = n22332; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = ss_mem_ready; //(module output)
  // port/rtl/VM2413/voicememory:37
  assign n22304 = {\idata[rr] , \idata[sl] , \idata[dr] , \idata[ar] , \idata[fb] , \idata[wf] , \idata[tl] , \idata[kl] , \idata[ml] , \idata[kr] , \idata[eg] , \idata[pm] , \idata[am] };
  // port/rtl/VM2413/voicememory:37
  assign n22306 = n22625[0]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22307 = n22625[1]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22308 = n22625[2]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22309 = n22625[3]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22310 = n22625[7:4]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22311 = n22625[9:8]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22312 = n22625[15:10]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22313 = n22625[16]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22314 = n22625[19:17]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22315 = n22625[23:20]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22316 = n22625[27:24]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22317 = n22625[31:28]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22318 = n22625[35:32]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22320 = n22628[0]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22321 = n22628[1]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22322 = n22628[2]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22323 = n22628[3]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22324 = n22628[7:4]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22325 = n22628[9:8]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22326 = n22628[15:10]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22327 = n22628[16]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22328 = n22628[19:17]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22329 = n22628[23:20]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22330 = n22628[27:24]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22331 = n22628[31:28]; // extract
  // port/rtl/VM2413/voicememory:37
  assign n22332 = n22628[35:32]; // extract
  // port/rtl/VM2413/voicememory:65
  assign voices = n22631; // (signal)
  // port/rtl/VM2413/voicememory:74
  assign rom_addr = n22635; // (signal)
  // port/rtl/VM2413/voicememory:75
  assign rom_data = rom2413_n22337; // (signal)
  // port/rtl/VM2413/voicememory:76
  assign rstate = n22637; // (signal)
  // port/rtl/VM2413/voicememory:78
  assign ss_local_data = n22617;
  // port/rtl/VM2413/voicememory:79
  assign ss_mem_active = n22567; // (signal)
  // port/rtl/VM2413/voicememory:80
  assign ss_mem_index = n22582; // (signal)
  // port/rtl/VM2413/voicememory:81
  assign ss_mem_ready = n22638;
  initial
    n22638 = 1'b0;
  // port/rtl/VM2413/voicememory:82
  assign ss_voice_low = n22641; // (signal)
  // port/rtl/VM2413/voicememory:83
  assign ss_mem_vector = n22613; // (signal)
  // port/rtl/VM2413/voicememory:87
  assign rom2413_n22337 = n22338; // (signal)
  // port/rtl/VM2413/voicememory:87
  voicerom_Brtl_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e rom2413 (
    .clk(clk),
    .addr(rom_addr),
    .\data[am] (\rom2413.data[am] ),
    .\data[pm] (\rom2413.data[pm] ),
    .\data[eg] (\rom2413.data[eg] ),
    .\data[kr] (\rom2413.data[kr] ),
    .\data[ml] (\rom2413.data[ml] ),
    .\data[kl] (\rom2413.data[kl] ),
    .\data[tl] (\rom2413.data[tl] ),
    .\data[wf] (\rom2413.data[wf] ),
    .\data[fb] (\rom2413.data[fb] ),
    .\data[ar] (\rom2413.data[ar] ),
    .\data[dr] (\rom2413.data[dr] ),
    .\data[sl] (\rom2413.data[sl] ),
    .\data[rr] (\rom2413.data[rr] ));
  // port/rtl/VM2413/voicememory:87
  assign n22338 = {\rom2413.data[rr] , \rom2413.data[sl] , \rom2413.data[dr] , \rom2413.data[ar] , \rom2413.data[fb] , \rom2413.data[wf] , \rom2413.data[tl] , \rom2413.data[kl] , \rom2413.data[ml] , \rom2413.data[kr] , \rom2413.data[eg] , \rom2413.data[pm] , \rom2413.data[am] };
  // port/rtl/VM2413/voicememory:91
  assign n22341_init_id = n22643;
  initial
    n22643 = 6'b000000;
  // port/rtl/VM2413/voicememory:103
  assign n22345 = {26'b0, n22341_init_id};  // uext
  // port/rtl/VM2413/voicememory:103
  assign n22347 = n22345 == 32'b00000000000000000000000000100110;
  // port/rtl/VM2413/voicememory:103
  assign n22350 = n22347 ? 1'b1 : 1'b0;
  // port/rtl/VM2413/voicememory:104
  assign n22352 = ~ss_hold;
  // port/rtl/VM2413/voicememory:105
  assign n22353 = {26'b0, n22341_init_id};  // uext
  // port/rtl/VM2413/voicememory:105
  assign n22355 = n22353 != 32'b00000000000000000000000000100110;
  // port/rtl/VM2413/voicememory:108
  assign n22357 = rstate == 2'b00;
  // port/rtl/VM2413/voicememory:111
  assign n22359 = rstate == 2'b01;
  // port/rtl/VM2413/voicememory:114
  assign n22361 = 6'b100101 - n22341_init_id;
  // upstream/rtl/VM2413/vm2413:178
  assign n22368 = rom_data[0]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22369 = rom_data[1]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22370 = {n22368, n22369};
  // upstream/rtl/VM2413/vm2413:178
  assign n22371 = rom_data[2]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22372 = {n22370, n22371};
  // upstream/rtl/VM2413/vm2413:178
  assign n22373 = rom_data[3]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22374 = {n22372, n22373};
  // upstream/rtl/VM2413/vm2413:179
  assign n22375 = rom_data[7:4]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22376 = {n22374, n22375};
  // upstream/rtl/VM2413/vm2413:179
  assign n22377 = rom_data[9:8]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22378 = {n22376, n22377};
  // upstream/rtl/VM2413/vm2413:179
  assign n22379 = rom_data[15:10]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22380 = {n22378, n22379};
  // upstream/rtl/VM2413/vm2413:179
  assign n22381 = rom_data[16]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22382 = {n22380, n22381};
  // upstream/rtl/VM2413/vm2413:179
  assign n22383 = rom_data[19:17]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22384 = {n22382, n22383};
  // upstream/rtl/VM2413/vm2413:180
  assign n22385 = rom_data[23:20]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22386 = {n22384, n22385};
  // upstream/rtl/VM2413/vm2413:180
  assign n22387 = rom_data[27:24]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n22388 = {n22386, n22387};
  // upstream/rtl/VM2413/vm2413:180
  assign n22389 = rom_data[31:28]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n22390 = {n22388, n22389};
  // upstream/rtl/VM2413/vm2413:180
  assign n22391 = rom_data[35:32]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n22392 = {n22390, n22391};
  // port/rtl/VM2413/voicememory:116
  assign n22394 = {26'b0, n22341_init_id};  // uext
  // port/rtl/VM2413/voicememory:116
  assign n22396 = n22394 + 32'b00000000000000000000000000000001;
  // port/rtl/VM2413/voicememory:116
  assign n22397 = n22396[5:0];  // trunc
  // port/rtl/VM2413/voicememory:113
  assign n22399 = rstate == 2'b10;
  // port/rtl/VM2413/voicememory:107
  assign n22400 = {n22399, n22359, n22357};
  // port/rtl/VM2413/voicememory:107
  always @*
    case (n22400)
      3'b100: n22402 = n22807;
      3'b010: n22402 = voices;
      3'b001: n22402 = voices;
      default: n22402 = 1368'bX;
    endcase
  // port/rtl/VM2413/voicememory:107
  always @*
    case (n22400)
      3'b100: n22404 = rom_addr;
      3'b010: n22404 = rom_addr;
      3'b001: n22404 = n22341_init_id;
      default: n22404 = 6'bX;
    endcase
  // port/rtl/VM2413/voicememory:107
  always @*
    case (n22400)
      3'b100: n22409 = 2'b00;
      3'b010: n22409 = 2'b10;
      3'b001: n22409 = 2'b01;
      default: n22409 = 2'bX;
    endcase
  // port/rtl/VM2413/voicememory:107
  always @*
    case (n22400)
      3'b100: n22411 = n22397;
      3'b010: n22411 = n22341_init_id;
      3'b001: n22411 = n22341_init_id;
      default: n22411 = 6'bX;
    endcase
  // port/rtl/VM2413/voicememory:120
  assign n22413 = 6'b100101 - rwaddr;
  // upstream/rtl/VM2413/vm2413:178
  assign n22420 = n22304[0]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22421 = n22304[1]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22422 = {n22420, n22421};
  // upstream/rtl/VM2413/vm2413:178
  assign n22423 = n22304[2]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22424 = {n22422, n22423};
  // upstream/rtl/VM2413/vm2413:178
  assign n22425 = n22304[3]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22426 = {n22424, n22425};
  // upstream/rtl/VM2413/vm2413:179
  assign n22427 = n22304[7:4]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22428 = {n22426, n22427};
  // upstream/rtl/VM2413/vm2413:179
  assign n22429 = n22304[9:8]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22430 = {n22428, n22429};
  // upstream/rtl/VM2413/vm2413:179
  assign n22431 = n22304[15:10]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22432 = {n22430, n22431};
  // upstream/rtl/VM2413/vm2413:179
  assign n22433 = n22304[16]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22434 = {n22432, n22433};
  // upstream/rtl/VM2413/vm2413:179
  assign n22435 = n22304[19:17]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22436 = {n22434, n22435};
  // upstream/rtl/VM2413/vm2413:180
  assign n22437 = n22304[23:20]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22438 = {n22436, n22437};
  // upstream/rtl/VM2413/vm2413:180
  assign n22439 = n22304[27:24]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n22440 = {n22438, n22439};
  // upstream/rtl/VM2413/vm2413:180
  assign n22441 = n22304[31:28]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n22442 = {n22440, n22441};
  // upstream/rtl/VM2413/vm2413:180
  assign n22443 = n22304[35:32]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n22444 = {n22442, n22443};
  // port/rtl/VM2413/voicememory:119
  assign n22446 = wr ? n22971 : voices;
  // port/rtl/VM2413/voicememory:105
  assign n22447 = n22355 ? n22402 : n22446;
  // port/rtl/VM2413/voicememory:124
  assign n22451 = ss_mem_active & ss_write;
  // port/rtl/VM2413/voicememory:125
  assign n22452 = ss_addr[0]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n22454 = 6'b100101 - ss_mem_index;
  // port/rtl/VM2413/voicememory:125
  assign n22456 = ss_wdata[3:0]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n22457 = {n22456, ss_voice_low};
  // port/rtl/VM2413/voicememory:125
  assign n22459 = n22452 ? voices : n23135;
  // port/rtl/VM2413/voicememory:124
  assign n22460 = n22462 ? ss_wdata : ss_voice_low;
  // port/rtl/VM2413/voicememory:124
  assign n22461 = n22451 ? n22459 : voices;
  // port/rtl/VM2413/voicememory:124
  assign n22462 = n22452 & n22451;
  // port/rtl/VM2413/voicememory:104
  assign n22463 = n22352 ? n22447 : n22461;
  // port/rtl/VM2413/voicememory:104
  assign n22464 = n22355 & n22352;
  // port/rtl/VM2413/voicememory:104
  assign n22465 = n22355 & n22352;
  // port/rtl/VM2413/voicememory:104
  assign n22466 = n22352 ? ss_voice_low : n22460;
  // port/rtl/VM2413/voicememory:104
  assign n22467 = n22355 & n22352;
  // port/rtl/VM2413/voicememory:127
  assign n22470 = 6'b100101 - ss_mem_index;
  // upstream/rtl/VM2413/vm2413:186
  assign n22477 = n23138[35]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n22478 = n23138[34]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n22479 = n23138[33]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n22480 = n23138[32]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n22481 = n23138[31:28]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n22482 = n23138[27:26]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n22483 = n23138[25:20]; // extract
  // upstream/rtl/VM2413/vm2413:188
  assign n22484 = n23138[19]; // extract
  // upstream/rtl/VM2413/vm2413:188
  assign n22485 = n23138[18:16]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22486 = n23138[15:12]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22487 = n23138[11:8]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22488 = n23138[7:4]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22489 = n23138[3:0]; // extract
  // upstream/rtl/VM2413/vm2413:185
  assign n22490 = {n22489, n22488, n22487, n22486, n22485, n22484, n22483, n22482, n22481, n22480, n22479, n22478, n22477};
  // port/rtl/VM2413/voicememory:127
  assign n22493 = 6'b100101 - rwaddr;
  // upstream/rtl/VM2413/vm2413:186
  assign n22500 = n23141[35]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n22501 = n23141[34]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n22502 = n23141[33]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n22503 = n23141[32]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n22504 = n23141[31:28]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n22505 = n23141[27:26]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n22506 = n23141[25:20]; // extract
  // upstream/rtl/VM2413/vm2413:188
  assign n22507 = n23141[19]; // extract
  // upstream/rtl/VM2413/vm2413:188
  assign n22508 = n23141[18:16]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22509 = n23141[15:12]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22510 = n23141[11:8]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22511 = n23141[7:4]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22512 = n23141[3:0]; // extract
  // upstream/rtl/VM2413/vm2413:185
  assign n22513 = {n22512, n22511, n22510, n22509, n22508, n22507, n22506, n22505, n22504, n22503, n22502, n22501, n22500};
  // port/rtl/VM2413/voicememory:127
  assign n22514 = ss_mem_active ? n22490 : n22513;
  // port/rtl/VM2413/voicememory:128
  assign n22517 = 6'b100101 - roaddr;
  // upstream/rtl/VM2413/vm2413:186
  assign n22524 = n23144[35]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n22525 = n23144[34]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n22526 = n23144[33]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n22527 = n23144[32]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n22528 = n23144[31:28]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n22529 = n23144[27:26]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n22530 = n23144[25:20]; // extract
  // upstream/rtl/VM2413/vm2413:188
  assign n22531 = n23144[19]; // extract
  // upstream/rtl/VM2413/vm2413:188
  assign n22532 = n23144[18:16]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22533 = n23144[15:12]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22534 = n23144[11:8]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22535 = n23144[7:4]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n22536 = n23144[3:0]; // extract
  // upstream/rtl/VM2413/vm2413:185
  assign n22537 = {n22536, n22535, n22534, n22533, n22532, n22531, n22530, n22529, n22528, n22527, n22526, n22525, n22524};
  // port/rtl/VM2413/voicememory:133
  assign n22559 = {24'b0, ss_addr};  // uext
  // port/rtl/VM2413/voicememory:133
  assign n22561 = $signed(n22559) >= $signed(32'b00000000000000000000000000001001);
  // port/rtl/VM2413/voicememory:133
  assign n22562 = n22561 & ss_hold;
  // port/rtl/VM2413/voicememory:133
  assign n22563 = {24'b0, ss_addr};  // uext
  // port/rtl/VM2413/voicememory:133
  assign n22565 = $signed(n22563) <= $signed(32'b00000000000000000000000000001100);
  // port/rtl/VM2413/voicememory:133
  assign n22566 = n22565 & n22562;
  // port/rtl/VM2413/voicememory:133
  assign n22567 = n22566 ? 1'b1 : 1'b0;
  // port/rtl/VM2413/voicememory:134
  assign n22569 = {24'b0, ss_addr};  // uext
  // port/rtl/VM2413/voicememory:134
  assign n22571 = n22569 - 32'b00000000000000000000000000001001;
  // port/rtl/VM2413/voicememory:134
  assign n22573 = $signed(n22571) / $signed(32'b00000000000000000000000000000010); // sdiv
  // port/rtl/VM2413/voicememory:134
  assign n22574 = n22573[5:0];  // trunc
  // port/rtl/VM2413/voicememory:134
  assign n22575 = {24'b0, ss_addr};  // uext
  // port/rtl/VM2413/voicememory:134
  assign n22577 = $signed(n22575) >= $signed(32'b00000000000000000000000000001001);
  // port/rtl/VM2413/voicememory:134
  assign n22578 = {24'b0, ss_addr};  // uext
  // port/rtl/VM2413/voicememory:134
  assign n22580 = $signed(n22578) <= $signed(32'b00000000000000000000000000001100);
  // port/rtl/VM2413/voicememory:134
  assign n22581 = n22580 & n22577;
  // port/rtl/VM2413/voicememory:134
  assign n22582 = n22581 ? n22574 : 6'b000000;
  // upstream/rtl/VM2413/vm2413:178
  assign n22589 = n22625[0]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22590 = n22625[1]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22591 = {n22589, n22590};
  // upstream/rtl/VM2413/vm2413:178
  assign n22592 = n22625[2]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22593 = {n22591, n22592};
  // upstream/rtl/VM2413/vm2413:178
  assign n22594 = n22625[3]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22595 = {n22593, n22594};
  // upstream/rtl/VM2413/vm2413:179
  assign n22596 = n22625[7:4]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n22597 = {n22595, n22596};
  // upstream/rtl/VM2413/vm2413:179
  assign n22598 = n22625[9:8]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22599 = {n22597, n22598};
  // upstream/rtl/VM2413/vm2413:179
  assign n22600 = n22625[15:10]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22601 = {n22599, n22600};
  // upstream/rtl/VM2413/vm2413:179
  assign n22602 = n22625[16]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22603 = {n22601, n22602};
  // upstream/rtl/VM2413/vm2413:179
  assign n22604 = n22625[19:17]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22605 = {n22603, n22604};
  // upstream/rtl/VM2413/vm2413:180
  assign n22606 = n22625[23:20]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n22607 = {n22605, n22606};
  // upstream/rtl/VM2413/vm2413:180
  assign n22608 = n22625[27:24]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n22609 = {n22607, n22608};
  // upstream/rtl/VM2413/vm2413:180
  assign n22610 = n22625[31:28]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n22611 = {n22609, n22610};
  // upstream/rtl/VM2413/vm2413:180
  assign n22612 = n22625[35:32]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n22613 = {n22611, n22612};
  // port/rtl/VM2413/voicememory:136
  assign n22614 = ss_mem_vector[31:0]; // extract
  // port/rtl/VM2413/voicememory:136
  assign n22615 = ss_addr[0]; // extract
  // port/rtl/VM2413/voicememory:136
  assign n22616 = n22615 & ss_mem_active;
  // port/rtl/VM2413/voicememory:136
  assign n22617 = n22616 ? n22614 : n22621;
  // port/rtl/VM2413/voicememory:136
  assign n22618 = ss_mem_vector[35:32]; // extract
  // port/rtl/VM2413/voicememory:136
  assign n22620 = {28'b0000000000000000000000000000, n22618};
  // port/rtl/VM2413/voicememory:136
  assign n22621 = ss_mem_active ? n22620 : 32'b00000000000000000000000000000000;
  // port/rtl/VM2413/voicememory:46
  assign n22623 = ~reset;
  // port/rtl/VM2413/voicememory:101
  assign n22624 = n22623 ? n22514 : n22625;
  // port/rtl/VM2413/voicememory:101
  always @(posedge clk)
    n22625 <= n22624;
  // port/rtl/VM2413/voicememory:47
  assign n22626 = ~reset;
  // port/rtl/VM2413/voicememory:101
  assign n22627 = n22626 ? n22537 : n22628;
  // port/rtl/VM2413/voicememory:101
  always @(posedge clk)
    n22628 <= n22627;
  // port/rtl/VM2413/voicememory:65
  assign n22629 = ~reset;
  // port/rtl/VM2413/voicememory:101
  assign n22630 = n22629 ? n22463 : voices;
  // port/rtl/VM2413/voicememory:101
  always @(posedge clk)
    n22631 <= n22630;
  // port/rtl/VM2413/voicememory:74
  assign n22632 = ~reset;
  // port/rtl/VM2413/voicememory:74
  assign n22633 = n22464 & n22632;
  // port/rtl/VM2413/voicememory:101
  assign n22634 = n22633 ? n22404 : rom_addr;
  // port/rtl/VM2413/voicememory:101
  always @(posedge clk)
    n22635 <= n22634;
  // port/rtl/VM2413/voicememory:101
  assign n22636 = n22465 ? n22409 : rstate;
  // port/rtl/VM2413/voicememory:101
  always @(posedge clk or posedge reset)
    if (reset)
      n22637 <= 2'b00;
    else
      n22637 <= n22636;
  // port/rtl/VM2413/voicememory:101
  always @(posedge clk or posedge reset)
    if (reset)
      n22638 <= 1'b0;
    else
      n22638 <= n22350;
  // port/rtl/VM2413/voicememory:82
  assign n22639 = ~reset;
  // port/rtl/VM2413/voicememory:101
  assign n22640 = n22639 ? n22466 : ss_voice_low;
  // port/rtl/VM2413/voicememory:101
  always @(posedge clk)
    n22641 <= n22640;
  // port/rtl/VM2413/voicememory:101
  assign n22642 = n22467 ? n22411 : n22341_init_id;
  // port/rtl/VM2413/voicememory:101
  always @(posedge clk or posedge reset)
    if (reset)
      n22643 <= 6'b000000;
    else
      n22643 <= n22642;
  // port/rtl/VM2413/voicememory:114
  assign n22644 = n22361[5]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22645 = ~n22644;
  // port/rtl/VM2413/voicememory:114
  assign n22646 = n22361[4]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22647 = ~n22646;
  // port/rtl/VM2413/voicememory:114
  assign n22648 = n22645 & n22647;
  // port/rtl/VM2413/voicememory:114
  assign n22649 = n22645 & n22646;
  // port/rtl/VM2413/voicememory:114
  assign n22650 = n22644 & n22647;
  // port/rtl/VM2413/voicememory:114
  assign n22651 = n22361[3]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22652 = ~n22651;
  // port/rtl/VM2413/voicememory:114
  assign n22653 = n22648 & n22652;
  // port/rtl/VM2413/voicememory:114
  assign n22654 = n22648 & n22651;
  // port/rtl/VM2413/voicememory:114
  assign n22655 = n22649 & n22652;
  // port/rtl/VM2413/voicememory:114
  assign n22656 = n22649 & n22651;
  // port/rtl/VM2413/voicememory:114
  assign n22657 = n22650 & n22652;
  // port/rtl/VM2413/voicememory:114
  assign n22658 = n22361[2]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22659 = ~n22658;
  // port/rtl/VM2413/voicememory:114
  assign n22660 = n22653 & n22659;
  // port/rtl/VM2413/voicememory:114
  assign n22661 = n22653 & n22658;
  // port/rtl/VM2413/voicememory:114
  assign n22662 = n22654 & n22659;
  // port/rtl/VM2413/voicememory:114
  assign n22663 = n22654 & n22658;
  // port/rtl/VM2413/voicememory:114
  assign n22664 = n22655 & n22659;
  // port/rtl/VM2413/voicememory:114
  assign n22665 = n22655 & n22658;
  // port/rtl/VM2413/voicememory:114
  assign n22666 = n22656 & n22659;
  // port/rtl/VM2413/voicememory:114
  assign n22667 = n22656 & n22658;
  // port/rtl/VM2413/voicememory:114
  assign n22668 = n22657 & n22659;
  // port/rtl/VM2413/voicememory:114
  assign n22669 = n22657 & n22658;
  // port/rtl/VM2413/voicememory:114
  assign n22670 = n22361[1]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22671 = ~n22670;
  // port/rtl/VM2413/voicememory:114
  assign n22672 = n22660 & n22671;
  // port/rtl/VM2413/voicememory:114
  assign n22673 = n22660 & n22670;
  // port/rtl/VM2413/voicememory:114
  assign n22674 = n22661 & n22671;
  // port/rtl/VM2413/voicememory:114
  assign n22675 = n22661 & n22670;
  // port/rtl/VM2413/voicememory:114
  assign n22676 = n22662 & n22671;
  // port/rtl/VM2413/voicememory:114
  assign n22677 = n22662 & n22670;
  // port/rtl/VM2413/voicememory:114
  assign n22678 = n22663 & n22671;
  // port/rtl/VM2413/voicememory:114
  assign n22679 = n22663 & n22670;
  // port/rtl/VM2413/voicememory:114
  assign n22680 = n22664 & n22671;
  // port/rtl/VM2413/voicememory:114
  assign n22681 = n22664 & n22670;
  // port/rtl/VM2413/voicememory:114
  assign n22682 = n22665 & n22671;
  // port/rtl/VM2413/voicememory:114
  assign n22683 = n22665 & n22670;
  // port/rtl/VM2413/voicememory:114
  assign n22684 = n22666 & n22671;
  // port/rtl/VM2413/voicememory:114
  assign n22685 = n22666 & n22670;
  // port/rtl/VM2413/voicememory:114
  assign n22686 = n22667 & n22671;
  // port/rtl/VM2413/voicememory:114
  assign n22687 = n22667 & n22670;
  // port/rtl/VM2413/voicememory:114
  assign n22688 = n22668 & n22671;
  // port/rtl/VM2413/voicememory:114
  assign n22689 = n22668 & n22670;
  // port/rtl/VM2413/voicememory:114
  assign n22690 = n22669 & n22671;
  // port/rtl/VM2413/voicememory:114
  assign n22691 = n22361[0]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22692 = ~n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22693 = n22672 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22694 = n22672 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22695 = n22673 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22696 = n22673 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22697 = n22674 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22698 = n22674 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22699 = n22675 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22700 = n22675 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22701 = n22676 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22702 = n22676 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22703 = n22677 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22704 = n22677 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22705 = n22678 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22706 = n22678 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22707 = n22679 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22708 = n22679 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22709 = n22680 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22710 = n22680 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22711 = n22681 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22712 = n22681 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22713 = n22682 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22714 = n22682 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22715 = n22683 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22716 = n22683 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22717 = n22684 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22718 = n22684 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22719 = n22685 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22720 = n22685 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22721 = n22686 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22722 = n22686 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22723 = n22687 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22724 = n22687 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22725 = n22688 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22726 = n22688 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22727 = n22689 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22728 = n22689 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22729 = n22690 & n22692;
  // port/rtl/VM2413/voicememory:114
  assign n22730 = n22690 & n22691;
  // port/rtl/VM2413/voicememory:114
  assign n22731 = voices[35:0]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22732 = n22693 ? n22392 : n22731;
  // port/rtl/VM2413/voicememory:114
  assign n22733 = voices[71:36]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22734 = n22694 ? n22392 : n22733;
  // port/rtl/VM2413/voicememory:114
  assign n22735 = voices[107:72]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22736 = n22695 ? n22392 : n22735;
  // port/rtl/VM2413/voicememory:114
  assign n22737 = voices[143:108]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22738 = n22696 ? n22392 : n22737;
  // port/rtl/VM2413/voicememory:114
  assign n22739 = voices[179:144]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22740 = n22697 ? n22392 : n22739;
  // port/rtl/VM2413/voicememory:114
  assign n22741 = voices[215:180]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22742 = n22698 ? n22392 : n22741;
  // port/rtl/VM2413/voicememory:114
  assign n22743 = voices[251:216]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22744 = n22699 ? n22392 : n22743;
  // port/rtl/VM2413/voicememory:114
  assign n22745 = voices[287:252]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22746 = n22700 ? n22392 : n22745;
  // port/rtl/VM2413/voicememory:114
  assign n22747 = voices[323:288]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22748 = n22701 ? n22392 : n22747;
  // port/rtl/VM2413/voicememory:114
  assign n22749 = voices[359:324]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22750 = n22702 ? n22392 : n22749;
  // port/rtl/VM2413/voicememory:114
  assign n22751 = voices[395:360]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22752 = n22703 ? n22392 : n22751;
  // port/rtl/VM2413/voicememory:114
  assign n22753 = voices[431:396]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22754 = n22704 ? n22392 : n22753;
  // port/rtl/VM2413/voicememory:114
  assign n22755 = voices[467:432]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22756 = n22705 ? n22392 : n22755;
  // port/rtl/VM2413/voicememory:114
  assign n22757 = voices[503:468]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22758 = n22706 ? n22392 : n22757;
  // port/rtl/VM2413/voicememory:114
  assign n22759 = voices[539:504]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22760 = n22707 ? n22392 : n22759;
  // port/rtl/VM2413/voicememory:114
  assign n22761 = voices[575:540]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22762 = n22708 ? n22392 : n22761;
  // port/rtl/VM2413/voicememory:114
  assign n22763 = voices[611:576]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22764 = n22709 ? n22392 : n22763;
  // port/rtl/VM2413/voicememory:114
  assign n22765 = voices[647:612]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22766 = n22710 ? n22392 : n22765;
  // port/rtl/VM2413/voicememory:114
  assign n22767 = voices[683:648]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22768 = n22711 ? n22392 : n22767;
  // port/rtl/VM2413/voicememory:114
  assign n22769 = voices[719:684]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22770 = n22712 ? n22392 : n22769;
  // port/rtl/VM2413/voicememory:114
  assign n22771 = voices[755:720]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22772 = n22713 ? n22392 : n22771;
  // port/rtl/VM2413/voicememory:114
  assign n22773 = voices[791:756]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22774 = n22714 ? n22392 : n22773;
  // port/rtl/VM2413/voicememory:114
  assign n22775 = voices[827:792]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22776 = n22715 ? n22392 : n22775;
  // port/rtl/VM2413/voicememory:114
  assign n22777 = voices[863:828]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22778 = n22716 ? n22392 : n22777;
  // port/rtl/VM2413/voicememory:114
  assign n22779 = voices[899:864]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22780 = n22717 ? n22392 : n22779;
  // port/rtl/VM2413/voicememory:114
  assign n22781 = voices[935:900]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22782 = n22718 ? n22392 : n22781;
  // port/rtl/VM2413/voicememory:114
  assign n22783 = voices[971:936]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22784 = n22719 ? n22392 : n22783;
  // port/rtl/VM2413/voicememory:114
  assign n22785 = voices[1007:972]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22786 = n22720 ? n22392 : n22785;
  // port/rtl/VM2413/voicememory:114
  assign n22787 = voices[1043:1008]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22788 = n22721 ? n22392 : n22787;
  // port/rtl/VM2413/voicememory:114
  assign n22789 = voices[1079:1044]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22790 = n22722 ? n22392 : n22789;
  // port/rtl/VM2413/voicememory:114
  assign n22791 = voices[1115:1080]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22792 = n22723 ? n22392 : n22791;
  // port/rtl/VM2413/voicememory:114
  assign n22793 = voices[1151:1116]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22794 = n22724 ? n22392 : n22793;
  // port/rtl/VM2413/voicememory:114
  assign n22795 = voices[1187:1152]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22796 = n22725 ? n22392 : n22795;
  // port/rtl/VM2413/voicememory:114
  assign n22797 = voices[1223:1188]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22798 = n22726 ? n22392 : n22797;
  // port/rtl/VM2413/voicememory:114
  assign n22799 = voices[1259:1224]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22800 = n22727 ? n22392 : n22799;
  // port/rtl/VM2413/voicememory:114
  assign n22801 = voices[1295:1260]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22802 = n22728 ? n22392 : n22801;
  // port/rtl/VM2413/voicememory:114
  assign n22803 = voices[1331:1296]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22804 = n22729 ? n22392 : n22803;
  // port/rtl/VM2413/voicememory:114
  assign n22805 = voices[1367:1332]; // extract
  // port/rtl/VM2413/voicememory:114
  assign n22806 = n22730 ? n22392 : n22805;
  // port/rtl/VM2413/voicememory:114
  assign n22807 = {n22806, n22804, n22802, n22800, n22798, n22796, n22794, n22792, n22790, n22788, n22786, n22784, n22782, n22780, n22778, n22776, n22774, n22772, n22770, n22768, n22766, n22764, n22762, n22760, n22758, n22756, n22754, n22752, n22750, n22748, n22746, n22744, n22742, n22740, n22738, n22736, n22734, n22732};
  // port/rtl/VM2413/voicememory:120
  assign n22808 = n22413[5]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22809 = ~n22808;
  // port/rtl/VM2413/voicememory:120
  assign n22810 = n22413[4]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22811 = ~n22810;
  // port/rtl/VM2413/voicememory:120
  assign n22812 = n22809 & n22811;
  // port/rtl/VM2413/voicememory:120
  assign n22813 = n22809 & n22810;
  // port/rtl/VM2413/voicememory:120
  assign n22814 = n22808 & n22811;
  // port/rtl/VM2413/voicememory:120
  assign n22815 = n22413[3]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22816 = ~n22815;
  // port/rtl/VM2413/voicememory:120
  assign n22817 = n22812 & n22816;
  // port/rtl/VM2413/voicememory:120
  assign n22818 = n22812 & n22815;
  // port/rtl/VM2413/voicememory:120
  assign n22819 = n22813 & n22816;
  // port/rtl/VM2413/voicememory:120
  assign n22820 = n22813 & n22815;
  // port/rtl/VM2413/voicememory:120
  assign n22821 = n22814 & n22816;
  // port/rtl/VM2413/voicememory:120
  assign n22822 = n22413[2]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22823 = ~n22822;
  // port/rtl/VM2413/voicememory:120
  assign n22824 = n22817 & n22823;
  // port/rtl/VM2413/voicememory:120
  assign n22825 = n22817 & n22822;
  // port/rtl/VM2413/voicememory:120
  assign n22826 = n22818 & n22823;
  // port/rtl/VM2413/voicememory:120
  assign n22827 = n22818 & n22822;
  // port/rtl/VM2413/voicememory:120
  assign n22828 = n22819 & n22823;
  // port/rtl/VM2413/voicememory:120
  assign n22829 = n22819 & n22822;
  // port/rtl/VM2413/voicememory:120
  assign n22830 = n22820 & n22823;
  // port/rtl/VM2413/voicememory:120
  assign n22831 = n22820 & n22822;
  // port/rtl/VM2413/voicememory:120
  assign n22832 = n22821 & n22823;
  // port/rtl/VM2413/voicememory:120
  assign n22833 = n22821 & n22822;
  // port/rtl/VM2413/voicememory:120
  assign n22834 = n22413[1]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22835 = ~n22834;
  // port/rtl/VM2413/voicememory:120
  assign n22836 = n22824 & n22835;
  // port/rtl/VM2413/voicememory:120
  assign n22837 = n22824 & n22834;
  // port/rtl/VM2413/voicememory:120
  assign n22838 = n22825 & n22835;
  // port/rtl/VM2413/voicememory:120
  assign n22839 = n22825 & n22834;
  // port/rtl/VM2413/voicememory:120
  assign n22840 = n22826 & n22835;
  // port/rtl/VM2413/voicememory:120
  assign n22841 = n22826 & n22834;
  // port/rtl/VM2413/voicememory:120
  assign n22842 = n22827 & n22835;
  // port/rtl/VM2413/voicememory:120
  assign n22843 = n22827 & n22834;
  // port/rtl/VM2413/voicememory:120
  assign n22844 = n22828 & n22835;
  // port/rtl/VM2413/voicememory:120
  assign n22845 = n22828 & n22834;
  // port/rtl/VM2413/voicememory:120
  assign n22846 = n22829 & n22835;
  // port/rtl/VM2413/voicememory:120
  assign n22847 = n22829 & n22834;
  // port/rtl/VM2413/voicememory:120
  assign n22848 = n22830 & n22835;
  // port/rtl/VM2413/voicememory:120
  assign n22849 = n22830 & n22834;
  // port/rtl/VM2413/voicememory:120
  assign n22850 = n22831 & n22835;
  // port/rtl/VM2413/voicememory:120
  assign n22851 = n22831 & n22834;
  // port/rtl/VM2413/voicememory:120
  assign n22852 = n22832 & n22835;
  // port/rtl/VM2413/voicememory:120
  assign n22853 = n22832 & n22834;
  // port/rtl/VM2413/voicememory:120
  assign n22854 = n22833 & n22835;
  // port/rtl/VM2413/voicememory:120
  assign n22855 = n22413[0]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22856 = ~n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22857 = n22836 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22858 = n22836 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22859 = n22837 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22860 = n22837 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22861 = n22838 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22862 = n22838 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22863 = n22839 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22864 = n22839 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22865 = n22840 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22866 = n22840 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22867 = n22841 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22868 = n22841 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22869 = n22842 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22870 = n22842 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22871 = n22843 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22872 = n22843 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22873 = n22844 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22874 = n22844 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22875 = n22845 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22876 = n22845 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22877 = n22846 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22878 = n22846 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22879 = n22847 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22880 = n22847 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22881 = n22848 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22882 = n22848 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22883 = n22849 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22884 = n22849 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22885 = n22850 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22886 = n22850 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22887 = n22851 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22888 = n22851 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22889 = n22852 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22890 = n22852 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22891 = n22853 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22892 = n22853 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22893 = n22854 & n22856;
  // port/rtl/VM2413/voicememory:120
  assign n22894 = n22854 & n22855;
  // port/rtl/VM2413/voicememory:120
  assign n22895 = voices[35:0]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22896 = n22857 ? n22444 : n22895;
  // port/rtl/VM2413/voicememory:120
  assign n22897 = voices[71:36]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22898 = n22858 ? n22444 : n22897;
  // port/rtl/VM2413/voicememory:120
  assign n22899 = voices[107:72]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22900 = n22859 ? n22444 : n22899;
  // port/rtl/VM2413/voicememory:120
  assign n22901 = voices[143:108]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22902 = n22860 ? n22444 : n22901;
  // port/rtl/VM2413/voicememory:120
  assign n22903 = voices[179:144]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22904 = n22861 ? n22444 : n22903;
  // port/rtl/VM2413/voicememory:120
  assign n22905 = voices[215:180]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22906 = n22862 ? n22444 : n22905;
  // port/rtl/VM2413/voicememory:120
  assign n22907 = voices[251:216]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22908 = n22863 ? n22444 : n22907;
  // port/rtl/VM2413/voicememory:120
  assign n22909 = voices[287:252]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22910 = n22864 ? n22444 : n22909;
  // port/rtl/VM2413/voicememory:120
  assign n22911 = voices[323:288]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22912 = n22865 ? n22444 : n22911;
  // port/rtl/VM2413/voicememory:120
  assign n22913 = voices[359:324]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22914 = n22866 ? n22444 : n22913;
  // port/rtl/VM2413/voicememory:120
  assign n22915 = voices[395:360]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22916 = n22867 ? n22444 : n22915;
  // port/rtl/VM2413/voicememory:120
  assign n22917 = voices[431:396]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22918 = n22868 ? n22444 : n22917;
  // port/rtl/VM2413/voicememory:120
  assign n22919 = voices[467:432]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22920 = n22869 ? n22444 : n22919;
  // port/rtl/VM2413/voicememory:120
  assign n22921 = voices[503:468]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22922 = n22870 ? n22444 : n22921;
  // port/rtl/VM2413/voicememory:120
  assign n22923 = voices[539:504]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22924 = n22871 ? n22444 : n22923;
  // port/rtl/VM2413/voicememory:120
  assign n22925 = voices[575:540]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22926 = n22872 ? n22444 : n22925;
  // port/rtl/VM2413/voicememory:120
  assign n22927 = voices[611:576]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22928 = n22873 ? n22444 : n22927;
  // port/rtl/VM2413/voicememory:120
  assign n22929 = voices[647:612]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22930 = n22874 ? n22444 : n22929;
  // port/rtl/VM2413/voicememory:120
  assign n22931 = voices[683:648]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22932 = n22875 ? n22444 : n22931;
  // port/rtl/VM2413/voicememory:120
  assign n22933 = voices[719:684]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22934 = n22876 ? n22444 : n22933;
  // port/rtl/VM2413/voicememory:120
  assign n22935 = voices[755:720]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22936 = n22877 ? n22444 : n22935;
  // port/rtl/VM2413/voicememory:120
  assign n22937 = voices[791:756]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22938 = n22878 ? n22444 : n22937;
  // port/rtl/VM2413/voicememory:120
  assign n22939 = voices[827:792]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22940 = n22879 ? n22444 : n22939;
  // port/rtl/VM2413/voicememory:120
  assign n22941 = voices[863:828]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22942 = n22880 ? n22444 : n22941;
  // port/rtl/VM2413/voicememory:120
  assign n22943 = voices[899:864]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22944 = n22881 ? n22444 : n22943;
  // port/rtl/VM2413/voicememory:120
  assign n22945 = voices[935:900]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22946 = n22882 ? n22444 : n22945;
  // port/rtl/VM2413/voicememory:120
  assign n22947 = voices[971:936]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22948 = n22883 ? n22444 : n22947;
  // port/rtl/VM2413/voicememory:120
  assign n22949 = voices[1007:972]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22950 = n22884 ? n22444 : n22949;
  // port/rtl/VM2413/voicememory:120
  assign n22951 = voices[1043:1008]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22952 = n22885 ? n22444 : n22951;
  // port/rtl/VM2413/voicememory:120
  assign n22953 = voices[1079:1044]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22954 = n22886 ? n22444 : n22953;
  // port/rtl/VM2413/voicememory:120
  assign n22955 = voices[1115:1080]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22956 = n22887 ? n22444 : n22955;
  // port/rtl/VM2413/voicememory:120
  assign n22957 = voices[1151:1116]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22958 = n22888 ? n22444 : n22957;
  // port/rtl/VM2413/voicememory:120
  assign n22959 = voices[1187:1152]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22960 = n22889 ? n22444 : n22959;
  // port/rtl/VM2413/voicememory:120
  assign n22961 = voices[1223:1188]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22962 = n22890 ? n22444 : n22961;
  // port/rtl/VM2413/voicememory:120
  assign n22963 = voices[1259:1224]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22964 = n22891 ? n22444 : n22963;
  // port/rtl/VM2413/voicememory:120
  assign n22965 = voices[1295:1260]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22966 = n22892 ? n22444 : n22965;
  // port/rtl/VM2413/voicememory:120
  assign n22967 = voices[1331:1296]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22968 = n22893 ? n22444 : n22967;
  // port/rtl/VM2413/voicememory:120
  assign n22969 = voices[1367:1332]; // extract
  // port/rtl/VM2413/voicememory:120
  assign n22970 = n22894 ? n22444 : n22969;
  // port/rtl/VM2413/voicememory:120
  assign n22971 = {n22970, n22968, n22966, n22964, n22962, n22960, n22958, n22956, n22954, n22952, n22950, n22948, n22946, n22944, n22942, n22940, n22938, n22936, n22934, n22932, n22930, n22928, n22926, n22924, n22922, n22920, n22918, n22916, n22914, n22912, n22910, n22908, n22906, n22904, n22902, n22900, n22898, n22896};
  // port/rtl/VM2413/voicememory:125
  assign n22972 = n22454[5]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n22973 = ~n22972;
  // port/rtl/VM2413/voicememory:125
  assign n22974 = n22454[4]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n22975 = ~n22974;
  // port/rtl/VM2413/voicememory:125
  assign n22976 = n22973 & n22975;
  // port/rtl/VM2413/voicememory:125
  assign n22977 = n22973 & n22974;
  // port/rtl/VM2413/voicememory:125
  assign n22978 = n22972 & n22975;
  // port/rtl/VM2413/voicememory:125
  assign n22979 = n22454[3]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n22980 = ~n22979;
  // port/rtl/VM2413/voicememory:125
  assign n22981 = n22976 & n22980;
  // port/rtl/VM2413/voicememory:125
  assign n22982 = n22976 & n22979;
  // port/rtl/VM2413/voicememory:125
  assign n22983 = n22977 & n22980;
  // port/rtl/VM2413/voicememory:125
  assign n22984 = n22977 & n22979;
  // port/rtl/VM2413/voicememory:125
  assign n22985 = n22978 & n22980;
  // port/rtl/VM2413/voicememory:125
  assign n22986 = n22454[2]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n22987 = ~n22986;
  // port/rtl/VM2413/voicememory:125
  assign n22988 = n22981 & n22987;
  // port/rtl/VM2413/voicememory:125
  assign n22989 = n22981 & n22986;
  // port/rtl/VM2413/voicememory:125
  assign n22990 = n22982 & n22987;
  // port/rtl/VM2413/voicememory:125
  assign n22991 = n22982 & n22986;
  // port/rtl/VM2413/voicememory:125
  assign n22992 = n22983 & n22987;
  // port/rtl/VM2413/voicememory:125
  assign n22993 = n22983 & n22986;
  // port/rtl/VM2413/voicememory:125
  assign n22994 = n22984 & n22987;
  // port/rtl/VM2413/voicememory:125
  assign n22995 = n22984 & n22986;
  // port/rtl/VM2413/voicememory:125
  assign n22996 = n22985 & n22987;
  // port/rtl/VM2413/voicememory:125
  assign n22997 = n22985 & n22986;
  // port/rtl/VM2413/voicememory:125
  assign n22998 = n22454[1]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n22999 = ~n22998;
  // port/rtl/VM2413/voicememory:125
  assign n23000 = n22988 & n22999;
  // port/rtl/VM2413/voicememory:125
  assign n23001 = n22988 & n22998;
  // port/rtl/VM2413/voicememory:125
  assign n23002 = n22989 & n22999;
  // port/rtl/VM2413/voicememory:125
  assign n23003 = n22989 & n22998;
  // port/rtl/VM2413/voicememory:125
  assign n23004 = n22990 & n22999;
  // port/rtl/VM2413/voicememory:125
  assign n23005 = n22990 & n22998;
  // port/rtl/VM2413/voicememory:125
  assign n23006 = n22991 & n22999;
  // port/rtl/VM2413/voicememory:125
  assign n23007 = n22991 & n22998;
  // port/rtl/VM2413/voicememory:125
  assign n23008 = n22992 & n22999;
  // port/rtl/VM2413/voicememory:125
  assign n23009 = n22992 & n22998;
  // port/rtl/VM2413/voicememory:125
  assign n23010 = n22993 & n22999;
  // port/rtl/VM2413/voicememory:125
  assign n23011 = n22993 & n22998;
  // port/rtl/VM2413/voicememory:125
  assign n23012 = n22994 & n22999;
  // port/rtl/VM2413/voicememory:125
  assign n23013 = n22994 & n22998;
  // port/rtl/VM2413/voicememory:125
  assign n23014 = n22995 & n22999;
  // port/rtl/VM2413/voicememory:125
  assign n23015 = n22995 & n22998;
  // port/rtl/VM2413/voicememory:125
  assign n23016 = n22996 & n22999;
  // port/rtl/VM2413/voicememory:125
  assign n23017 = n22996 & n22998;
  // port/rtl/VM2413/voicememory:125
  assign n23018 = n22997 & n22999;
  // port/rtl/VM2413/voicememory:125
  assign n23019 = n22454[0]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23020 = ~n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23021 = n23000 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23022 = n23000 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23023 = n23001 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23024 = n23001 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23025 = n23002 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23026 = n23002 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23027 = n23003 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23028 = n23003 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23029 = n23004 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23030 = n23004 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23031 = n23005 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23032 = n23005 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23033 = n23006 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23034 = n23006 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23035 = n23007 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23036 = n23007 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23037 = n23008 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23038 = n23008 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23039 = n23009 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23040 = n23009 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23041 = n23010 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23042 = n23010 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23043 = n23011 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23044 = n23011 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23045 = n23012 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23046 = n23012 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23047 = n23013 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23048 = n23013 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23049 = n23014 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23050 = n23014 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23051 = n23015 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23052 = n23015 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23053 = n23016 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23054 = n23016 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23055 = n23017 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23056 = n23017 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23057 = n23018 & n23020;
  // port/rtl/VM2413/voicememory:125
  assign n23058 = n23018 & n23019;
  // port/rtl/VM2413/voicememory:125
  assign n23059 = voices[35:0]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23060 = n23021 ? n22457 : n23059;
  // port/rtl/VM2413/voicememory:125
  assign n23061 = voices[71:36]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23062 = n23022 ? n22457 : n23061;
  // port/rtl/VM2413/voicememory:125
  assign n23063 = voices[107:72]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23064 = n23023 ? n22457 : n23063;
  // port/rtl/VM2413/voicememory:125
  assign n23065 = voices[143:108]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23066 = n23024 ? n22457 : n23065;
  // port/rtl/VM2413/voicememory:125
  assign n23067 = voices[179:144]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23068 = n23025 ? n22457 : n23067;
  // port/rtl/VM2413/voicememory:125
  assign n23069 = voices[215:180]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23070 = n23026 ? n22457 : n23069;
  // port/rtl/VM2413/voicememory:125
  assign n23071 = voices[251:216]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23072 = n23027 ? n22457 : n23071;
  // port/rtl/VM2413/voicememory:125
  assign n23073 = voices[287:252]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23074 = n23028 ? n22457 : n23073;
  // port/rtl/VM2413/voicememory:125
  assign n23075 = voices[323:288]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23076 = n23029 ? n22457 : n23075;
  // port/rtl/VM2413/voicememory:125
  assign n23077 = voices[359:324]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23078 = n23030 ? n22457 : n23077;
  // port/rtl/VM2413/voicememory:125
  assign n23079 = voices[395:360]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23080 = n23031 ? n22457 : n23079;
  // port/rtl/VM2413/voicememory:125
  assign n23081 = voices[431:396]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23082 = n23032 ? n22457 : n23081;
  // port/rtl/VM2413/voicememory:125
  assign n23083 = voices[467:432]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23084 = n23033 ? n22457 : n23083;
  // port/rtl/VM2413/voicememory:125
  assign n23085 = voices[503:468]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23086 = n23034 ? n22457 : n23085;
  // port/rtl/VM2413/voicememory:125
  assign n23087 = voices[539:504]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23088 = n23035 ? n22457 : n23087;
  // port/rtl/VM2413/voicememory:125
  assign n23089 = voices[575:540]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23090 = n23036 ? n22457 : n23089;
  // port/rtl/VM2413/voicememory:125
  assign n23091 = voices[611:576]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23092 = n23037 ? n22457 : n23091;
  // port/rtl/VM2413/voicememory:125
  assign n23093 = voices[647:612]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23094 = n23038 ? n22457 : n23093;
  // port/rtl/VM2413/voicememory:125
  assign n23095 = voices[683:648]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23096 = n23039 ? n22457 : n23095;
  // port/rtl/VM2413/voicememory:125
  assign n23097 = voices[719:684]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23098 = n23040 ? n22457 : n23097;
  // port/rtl/VM2413/voicememory:125
  assign n23099 = voices[755:720]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23100 = n23041 ? n22457 : n23099;
  // port/rtl/VM2413/voicememory:125
  assign n23101 = voices[791:756]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23102 = n23042 ? n22457 : n23101;
  // port/rtl/VM2413/voicememory:125
  assign n23103 = voices[827:792]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23104 = n23043 ? n22457 : n23103;
  // port/rtl/VM2413/voicememory:125
  assign n23105 = voices[863:828]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23106 = n23044 ? n22457 : n23105;
  // port/rtl/VM2413/voicememory:125
  assign n23107 = voices[899:864]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23108 = n23045 ? n22457 : n23107;
  // port/rtl/VM2413/voicememory:125
  assign n23109 = voices[935:900]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23110 = n23046 ? n22457 : n23109;
  // port/rtl/VM2413/voicememory:125
  assign n23111 = voices[971:936]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23112 = n23047 ? n22457 : n23111;
  // port/rtl/VM2413/voicememory:125
  assign n23113 = voices[1007:972]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23114 = n23048 ? n22457 : n23113;
  // port/rtl/VM2413/voicememory:125
  assign n23115 = voices[1043:1008]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23116 = n23049 ? n22457 : n23115;
  // port/rtl/VM2413/voicememory:125
  assign n23117 = voices[1079:1044]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23118 = n23050 ? n22457 : n23117;
  // port/rtl/VM2413/voicememory:125
  assign n23119 = voices[1115:1080]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23120 = n23051 ? n22457 : n23119;
  // port/rtl/VM2413/voicememory:125
  assign n23121 = voices[1151:1116]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23122 = n23052 ? n22457 : n23121;
  // port/rtl/VM2413/voicememory:125
  assign n23123 = voices[1187:1152]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23124 = n23053 ? n22457 : n23123;
  // port/rtl/VM2413/voicememory:125
  assign n23125 = voices[1223:1188]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23126 = n23054 ? n22457 : n23125;
  // port/rtl/VM2413/voicememory:125
  assign n23127 = voices[1259:1224]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23128 = n23055 ? n22457 : n23127;
  // port/rtl/VM2413/voicememory:125
  assign n23129 = voices[1295:1260]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23130 = n23056 ? n22457 : n23129;
  // port/rtl/VM2413/voicememory:125
  assign n23131 = voices[1331:1296]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23132 = n23057 ? n22457 : n23131;
  // port/rtl/VM2413/voicememory:125
  assign n23133 = voices[1367:1332]; // extract
  // port/rtl/VM2413/voicememory:125
  assign n23134 = n23058 ? n22457 : n23133;
  // port/rtl/VM2413/voicememory:125
  assign n23135 = {n23134, n23132, n23130, n23128, n23126, n23124, n23122, n23120, n23118, n23116, n23114, n23112, n23110, n23108, n23106, n23104, n23102, n23100, n23098, n23096, n23094, n23092, n23090, n23088, n23086, n23084, n23082, n23080, n23078, n23076, n23074, n23072, n23070, n23068, n23066, n23064, n23062, n23060};
  // port/rtl/VM2413/voicememory:127
  assign n23137 = {936'bX, voices};
  // port/rtl/VM2413/voicememory:127
  assign n23138 = n23137[n22470 * 36 +: 36]; //(Bmux)
  // port/rtl/VM2413/voicememory:127
  assign n23140 = {936'bX, voices};
  // port/rtl/VM2413/voicememory:127
  assign n23141 = n23140[n22493 * 36 +: 36]; //(Bmux)
  // port/rtl/VM2413/voicememory:128
  assign n23143 = {936'bX, voices};
  // port/rtl/VM2413/voicememory:128
  assign n23144 = n23143[n22517 * 36 +: 36]; //(Bmux)
endmodule
