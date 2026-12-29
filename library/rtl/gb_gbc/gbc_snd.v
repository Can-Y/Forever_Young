// TV24 Game Boy. Derived from gbc_snd via GHDL 6; see STATUS.md for provenance.
module gbc_snd
  (input  clk,
   input  ce,
   input  apu_framecount_en,
   input  reset,
   input  is_gbc,
   input  remove_pops,
   input  s1_read,
   input  s1_write,
   input  [6:0] s1_addr,
   output [7:0] s1_readdata,
   input  [7:0] s1_writedata,
   output [15:0] snd_left,
   output [15:0] snd_right,
   input  [63:0] SaveStateBus_Din,
   input  [9:0] SaveStateBus_Adr,
   input  SaveStateBus_wren,
   input  SaveStateBus_rst,
   output [63:0] SaveStateBus_Dout);
  wire en_snd2;
  wire en_snd4;
  wire en_snden2;
  wire en_snden4;
  wire en_len;
  wire en_len_r;
  wire en_env;
  wire en_sweep;
  wire snd_enable;
  wire [2:0] sq1_swper;
  wire sq1_swdir;
  wire sq1_swdir_change;
  wire [2:0] sq1_swshift;
  wire [1:0] sq1_duty;
  wire [6:0] sq1_slen;
  wire [3:0] sq1_svol;
  wire sq1_out;
  wire sq1_envsgn;
  wire sq1_envsgn_old;
  wire [2:0] sq1_envper;
  wire [2:0] sq1_envper_old;
  wire [10:0] sq1_freq;
  wire sq1_trigger;
  wire sq1_lenchk;
  wire [10:0] sq1_fr2;
  wire [3:0] sq1_vol;
  wire sq1_nr2change;
  wire sq1_lenchange;
  wire sq1_lenquirk;
  wire sq1_freqchange;
  wire sq1_playing;
  wire [3:0] sq1_wav;
  wire sq1_suppressed;
  wire sq2_out;
  wire [1:0] sq2_duty;
  wire [6:0] sq2_slen;
  wire [3:0] sq2_svol;
  wire sq2_nr2change;
  wire sq2_lenchange;
  wire sq2_lenquirk;
  wire sq2_envsgn;
  wire [2:0] sq2_envper;
  wire sq2_envsgn_old;
  wire [2:0] sq2_envper_old;
  wire [10:0] sq2_freq;
  wire sq2_trigger;
  wire sq2_lenchk;
  wire [3:0] sq2_vol;
  wire sq2_playing;
  wire [3:0] sq2_wav;
  wire sq2_suppressed;
  wire wav_enable;
  wire [8:0] wav_slen;
  wire wav_lenchange;
  wire wav_lenquirk;
  wire [1:0] wav_volsh;
  wire [10:0] wav_freq;
  wire wav_trigger;
  wire wav_lenchk;
  wire [4:0] wav_index;
  wire [1:0] wav_access;
  wire wav_playing;
  wire [3:0] wav_wav;
  wire [127:0] wav_ram;
  wire [3:0] wav_wav_r;
  wire [6:0] noi_slen;
  wire noi_lenchange;
  wire noi_lenquirk;
  wire [3:0] noi_svol;
  wire noi_nr2change;
  wire noi_envsgn;
  wire [2:0] noi_envper;
  wire noi_envsgn_old;
  wire [2:0] noi_envper_old;
  wire [3:0] noi_freqsh;
  wire noi_freqchange;
  wire noi_short;
  wire [2:0] noi_div;
  wire noi_trigger;
  wire noi_lenchk;
  wire [3:0] noi_vol;
  wire noi_playing;
  wire [3:0] noi_wav;
  wire [7:0] ch_map;
  wire [7:0] ch_vol;
  wire [2:0] framecnt;
  wire sq1_trigger_r;
  wire sq2_trigger_r;
  wire wav_trigger_r;
  wire noi_trigger_r;
  wire s1_write_r;
  wire [447:0] reg_wired_or;
  wire [63:0] ss_sound1;
  wire [63:0] ss_sound1_back;
  wire [54:0] ss_sound2;
  wire [54:0] ss_sound2_back;
  wire [62:0] ss_sound3;
  wire [62:0] ss_sound3_back;
  wire [63:0] ss_wave1;
  wire [63:0] ss_wave1_back;
  wire [63:0] ss_wave2;
  wire [63:0] ss_wave2_back;
  wire [63:0] ss_wave1_gbc;
  wire [63:0] ss_wave2_gbc;
  wire sq1_dac_en;
  wire sq2_dac_en;
  wire noi_dac_en;
  wire [8:0] sq1_dac_out;
  wire [8:0] sq2_dac_out;
  wire [8:0] wav_dac_out;
  wire [8:0] noi_dac_out;
  wire [63:0] ireg_savestate_sound1__bus_dout;
  wire [63:0] ireg_savestate_sound2__bus_dout;
  wire [63:0] ireg_savestate_sound3__bus_dout;
  wire [63:0] ireg_savestate_wave1__bus_dout;
  wire [63:0] ireg_savestate_wave2__bus_dout;
  wire [63:0] ireg_savestate_wave1_gbc__bus_dout;
  wire [63:0] ireg_savestate_wave2_gbc__bus_dout;
  wire [63:0] n22;
  wire [63:0] n23;
  wire [63:0] n24;
  wire [63:0] n25;
  wire [63:0] n26;
  wire [63:0] n27;
  wire [63:0] n28;
  wire [63:0] n29;
  wire [63:0] n30;
  wire [63:0] n31;
  wire [63:0] n32;
  wire [63:0] n33;
  wire [63:0] n34;
  wire n36;
  wire n37;
  wire [1:0] frame_sequencer_clkcnt;
  wire [2:0] n44;
  wire n46;
  wire n47;
  wire n48;
  wire n49;
  wire n50;
  wire n51;
  wire n52;
  wire [31:0] n53;
  wire n55;
  wire [31:0] n56;
  wire n58;
  wire n59;
  wire [31:0] n60;
  wire n62;
  wire n63;
  wire [31:0] n64;
  wire n66;
  wire n67;
  wire n70;
  wire [31:0] n71;
  wire n73;
  wire [31:0] n74;
  wire n76;
  wire n77;
  wire n80;
  wire [31:0] n81;
  wire n83;
  wire n86;
  wire [31:0] n87;
  wire n89;
  wire [31:0] n90;
  wire [31:0] n92;
  wire [2:0] n93;
  wire [2:0] n95;
  wire n97;
  wire n100;
  wire n103;
  wire [2:0] n105;
  wire n106;
  wire n107;
  wire n108;
  wire n109;
  wire n110;
  wire [1:0] n112;
  wire n113;
  wire n116;
  wire n118;
  wire n121;
  wire n122;
  wire n123;
  wire [1:0] n124;
  wire n126;
  wire n128;
  wire n130;
  wire n132;
  wire n134;
  wire n136;
  wire [2:0] n138;
  wire [1:0] n140;
  wire n141;
  wire n142;
  wire n143;
  wire n144;
  wire n145;
  wire n146;
  wire [2:0] n147;
  wire [1:0] n149;
  wire [3:0] n161;
  wire [3:0] n162;
  wire [3:0] n163;
  wire [3:0] n164;
  wire [3:0] n165;
  wire [3:0] n166;
  wire [3:0] n167;
  wire [3:0] n168;
  wire [3:0] n169;
  wire [3:0] n170;
  wire [3:0] n171;
  wire [3:0] n172;
  wire [3:0] n173;
  wire [3:0] n174;
  wire [3:0] n175;
  wire [3:0] n176;
  wire [3:0] n177;
  wire [3:0] n178;
  wire [3:0] n179;
  wire [3:0] n180;
  wire [3:0] n181;
  wire [3:0] n182;
  wire [3:0] n183;
  wire [3:0] n184;
  wire [3:0] n185;
  wire [3:0] n186;
  wire [3:0] n187;
  wire [3:0] n188;
  wire [3:0] n189;
  wire [3:0] n190;
  wire [3:0] n191;
  wire [3:0] n192;
  wire [2:0] write_registers_sq1_trigger_cnt;
  wire [2:0] write_registers_sq2_trigger_cnt;
  wire [2:0] write_registers_noi_trigger_cnt;
  wire [1:0] write_registers_wav_trigger_cnt;
  wire [2:0] n201;
  wire n202;
  wire [2:0] n203;
  wire [1:0] n204;
  wire [6:0] n205;
  wire [3:0] n206;
  wire n207;
  wire [2:0] n208;
  wire [10:0] n209;
  wire n210;
  wire n211;
  wire [1:0] n212;
  wire [6:0] n213;
  wire [3:0] n214;
  wire n215;
  wire [2:0] n216;
  wire [10:0] n217;
  wire n218;
  wire n219;
  wire n220;
  wire [1:0] n221;
  wire [10:0] n222;
  wire n223;
  wire n224;
  wire [6:0] n225;
  wire [3:0] n226;
  wire n227;
  wire [2:0] n228;
  wire [3:0] n229;
  wire n230;
  wire [2:0] n231;
  wire n232;
  wire n233;
  wire [7:0] n234;
  wire [7:0] n235;
  wire [3:0] n236;
  wire [3:0] n237;
  wire [3:0] n238;
  wire [3:0] n239;
  wire [3:0] n240;
  wire [3:0] n241;
  wire [3:0] n242;
  wire [3:0] n243;
  wire [3:0] n244;
  wire [3:0] n245;
  wire [3:0] n246;
  wire [3:0] n247;
  wire [3:0] n248;
  wire [3:0] n249;
  wire [3:0] n250;
  wire [3:0] n251;
  wire [3:0] n252;
  wire [3:0] n253;
  wire [3:0] n254;
  wire [3:0] n255;
  wire [3:0] n256;
  wire [3:0] n257;
  wire [3:0] n258;
  wire [3:0] n259;
  wire [3:0] n260;
  wire [3:0] n261;
  wire [3:0] n262;
  wire [3:0] n263;
  wire [3:0] n264;
  wire [3:0] n265;
  wire [3:0] n266;
  wire [3:0] n267;
  wire [3:0] n268;
  wire [3:0] n269;
  wire [3:0] n270;
  wire [3:0] n271;
  wire [3:0] n272;
  wire [3:0] n273;
  wire [3:0] n274;
  wire [3:0] n275;
  wire [3:0] n276;
  wire [3:0] n277;
  wire [3:0] n278;
  wire [3:0] n279;
  wire [3:0] n280;
  wire [3:0] n281;
  wire [3:0] n282;
  wire [3:0] n283;
  wire [3:0] n284;
  wire [3:0] n285;
  wire [3:0] n286;
  wire [3:0] n287;
  wire [3:0] n288;
  wire [3:0] n289;
  wire [3:0] n290;
  wire [3:0] n291;
  wire [3:0] n292;
  wire [3:0] n293;
  wire [3:0] n294;
  wire [3:0] n295;
  wire [3:0] n296;
  wire [3:0] n297;
  wire [3:0] n298;
  wire [3:0] n299;
  wire [127:0] n300;
  wire [127:0] n301;
  wire [127:0] n302;
  wire n303;
  wire n305;
  wire [2:0] n307;
  wire n309;
  wire [2:0] n310;
  wire n312;
  wire [2:0] n314;
  wire n316;
  wire [2:0] n317;
  wire n319;
  wire [1:0] n321;
  wire n323;
  wire [1:0] n324;
  wire n326;
  wire [2:0] n328;
  wire n330;
  wire [2:0] n331;
  wire n332;
  wire n333;
  wire n334;
  wire n335;
  wire [2:0] n336;
  wire [2:0] n337;
  wire [2:0] n338;
  wire [1:0] n339;
  wire [10:0] n340;
  wire n341;
  wire n342;
  wire n344;
  wire n345;
  wire [1:0] n346;
  wire n348;
  wire n349;
  wire n350;
  wire n352;
  wire n354;
  wire n355;
  wire n357;
  wire n358;
  wire n360;
  wire n361;
  wire n362;
  wire n363;
  wire n364;
  wire [2:0] n365;
  wire n366;
  wire n367;
  wire n370;
  wire n371;
  wire [2:0] n372;
  wire n374;
  wire [1:0] n375;
  wire [1:0] n376;
  wire [5:0] n377;
  wire [6:0] n379;
  wire [6:0] n380;
  wire n382;
  wire [3:0] n383;
  wire n384;
  wire [2:0] n385;
  wire n387;
  wire n389;
  wire n390;
  wire n391;
  wire [2:0] n394;
  wire [2:0] n395;
  wire n396;
  wire n397;
  wire n398;
  wire n399;
  wire n402;
  wire n403;
  wire [2:0] n404;
  wire n406;
  wire [1:0] n407;
  wire [1:0] n408;
  wire [5:0] n409;
  wire [6:0] n411;
  wire [6:0] n412;
  wire n414;
  wire [3:0] n415;
  wire n416;
  wire [2:0] n417;
  wire n419;
  wire n421;
  wire n422;
  wire n423;
  wire [2:0] n426;
  wire [2:0] n427;
  wire n428;
  wire n429;
  wire n430;
  wire n431;
  wire n434;
  wire n435;
  wire [2:0] n436;
  wire n438;
  wire n439;
  wire n441;
  wire [8:0] n443;
  wire [8:0] n444;
  wire n446;
  wire [1:0] n447;
  wire n449;
  wire n451;
  wire n452;
  wire n453;
  wire [1:0] n455;
  wire n456;
  wire n457;
  wire n458;
  wire n459;
  wire n462;
  wire n463;
  wire [2:0] n464;
  wire n466;
  wire [5:0] n467;
  wire [6:0] n469;
  wire [6:0] n470;
  wire n472;
  wire [3:0] n473;
  wire n474;
  wire [2:0] n475;
  wire n477;
  wire [3:0] n478;
  wire n479;
  wire [2:0] n480;
  wire n482;
  wire n483;
  wire n484;
  wire n485;
  wire [2:0] n488;
  wire [2:0] n489;
  wire n490;
  wire n491;
  wire n492;
  wire n493;
  wire n496;
  wire n497;
  wire n499;
  wire n501;
  wire n503;
  wire n504;
  wire n505;
  wire n506;
  wire [6:0] n508;
  wire [6:0] n510;
  wire [8:0] n512;
  wire [6:0] n514;
  wire [2:0] n516;
  wire n518;
  wire [2:0] n520;
  wire [1:0] n522;
  wire n523;
  wire [3:0] n525;
  wire n527;
  wire [2:0] n529;
  wire [10:0] n531;
  wire n533;
  wire n535;
  wire [1:0] n537;
  wire n538;
  wire [3:0] n540;
  wire n542;
  wire [2:0] n544;
  wire [10:0] n546;
  wire n548;
  wire n550;
  wire n552;
  wire n553;
  wire [1:0] n555;
  wire [10:0] n557;
  wire n559;
  wire n561;
  wire n562;
  wire [3:0] n564;
  wire n566;
  wire [2:0] n568;
  wire [3:0] n570;
  wire n572;
  wire [2:0] n574;
  wire n576;
  wire n578;
  wire [7:0] n580;
  wire [7:0] n582;
  wire n584;
  wire [2:0] n586;
  wire [2:0] n588;
  wire [2:0] n590;
  wire [1:0] n592;
  wire n594;
  wire [3:0] n595;
  wire [3:0] n596;
  wire [3:0] n597;
  wire n599;
  wire n600;
  wire n601;
  wire n602;
  wire [4:0] n604;
  wire [4:0] n607;
  wire [3:0] n609;
  wire [31:0] n611;
  wire [31:0] n613;
  wire [4:0] n614;
  wire [4:0] n616;
  wire [3:0] n618;
  wire [127:0] n620;
  wire n623;
  wire n625;
  wire n626;
  wire n628;
  wire n629;
  wire n631;
  wire n632;
  wire n634;
  wire n635;
  wire n637;
  wire n638;
  wire n640;
  wire n641;
  wire n643;
  wire n644;
  wire n646;
  wire n647;
  wire n649;
  wire n650;
  wire n652;
  wire n653;
  wire n655;
  wire n656;
  wire n658;
  wire n659;
  wire n661;
  wire n662;
  wire n664;
  wire n665;
  wire n667;
  wire n668;
  wire [21:0] n669;
  reg n670;
  reg [2:0] n671;
  reg n672;
  reg n674;
  reg [2:0] n675;
  reg [1:0] n676;
  reg [6:0] n677;
  reg [3:0] n678;
  reg n679;
  reg n680;
  reg [2:0] n681;
  reg [2:0] n682;
  wire [7:0] n683;
  wire [7:0] n684;
  reg [7:0] n685;
  wire [2:0] n686;
  wire [2:0] n687;
  reg [2:0] n688;
  reg n689;
  reg n690;
  reg n693;
  reg n696;
  reg n698;
  reg [1:0] n699;
  reg [6:0] n700;
  reg [3:0] n701;
  reg n704;
  reg n707;
  reg n709;
  reg n710;
  reg [2:0] n711;
  reg n712;
  reg [2:0] n713;
  wire [7:0] n714;
  wire [7:0] n715;
  reg [7:0] n716;
  wire [2:0] n717;
  wire [2:0] n718;
  reg [2:0] n719;
  reg n720;
  reg n721;
  reg n722;
  reg [8:0] n723;
  reg n726;
  reg n728;
  reg [1:0] n729;
  wire [7:0] n730;
  wire [7:0] n731;
  reg [7:0] n732;
  wire [2:0] n733;
  wire [2:0] n734;
  reg [2:0] n735;
  reg n736;
  reg n737;
  reg [127:0] n738;
  reg [6:0] n739;
  reg n742;
  reg n744;
  reg [3:0] n745;
  reg n748;
  reg n749;
  reg [2:0] n750;
  reg n751;
  reg [2:0] n752;
  reg [3:0] n753;
  reg n756;
  reg n757;
  reg [2:0] n758;
  reg n759;
  reg n760;
  reg [7:0] n761;
  reg [7:0] n762;
  reg n763;
  reg [2:0] n764;
  reg [2:0] n765;
  reg [2:0] n766;
  reg [1:0] n767;
  wire n770;
  wire [2:0] n771;
  wire n772;
  wire n774;
  wire [2:0] n776;
  wire [1:0] n777;
  wire [6:0] n778;
  wire [3:0] n779;
  wire n780;
  wire n781;
  wire [2:0] n782;
  wire [2:0] n783;
  wire [10:0] n784;
  wire [10:0] n785;
  wire n786;
  wire n787;
  wire n789;
  wire n792;
  wire n795;
  wire [1:0] n797;
  wire [6:0] n798;
  wire [3:0] n799;
  wire n801;
  wire n804;
  wire n807;
  wire n809;
  wire [2:0] n810;
  wire n811;
  wire [2:0] n812;
  wire [10:0] n813;
  wire [10:0] n814;
  wire n815;
  wire n816;
  wire n817;
  wire [8:0] n818;
  wire n820;
  wire n823;
  wire [1:0] n825;
  wire [10:0] n826;
  wire [10:0] n827;
  wire n828;
  wire n829;
  wire [127:0] n830;
  wire [6:0] n831;
  wire n833;
  wire n836;
  wire [3:0] n838;
  wire n840;
  wire n842;
  wire [2:0] n843;
  wire n844;
  wire [2:0] n845;
  wire [3:0] n846;
  wire n848;
  wire n850;
  wire [2:0] n851;
  wire n852;
  wire n853;
  wire [7:0] n854;
  wire [7:0] n855;
  wire n856;
  wire [2:0] n857;
  wire [2:0] n858;
  wire [2:0] n859;
  wire [1:0] n860;
  wire n863;
  wire n864;
  wire n865;
  wire n866;
  wire n867;
  wire n868;
  wire n869;
  wire n870;
  wire n871;
  wire n872;
  wire n873;
  wire n874;
  wire [10:0] n875;
  wire n876;
  wire n877;
  wire n878;
  wire n879;
  wire n880;
  wire n881;
  wire n882;
  wire n883;
  wire n884;
  wire n885;
  wire n886;
  wire n887;
  wire n888;
  wire n889;
  wire n890;
  wire n891;
  wire n892;
  wire n893;
  wire n894;
  wire n895;
  wire n896;
  wire n897;
  wire n898;
  wire n899;
  wire n900;
  wire n901;
  wire n902;
  wire n903;
  wire n904;
  wire n905;
  wire n906;
  wire n907;
  wire n908;
  wire n909;
  wire n910;
  wire n911;
  wire n912;
  wire n913;
  wire n914;
  wire n915;
  wire n916;
  wire n917;
  wire n918;
  wire n919;
  wire n920;
  wire [2:0] n921;
  wire [2:0] n922;
  wire [2:0] n923;
  wire [1:0] n924;
  wire n927;
  wire [2:0] n928;
  wire n929;
  wire n930;
  wire [2:0] n931;
  wire [1:0] n932;
  wire [6:0] n933;
  wire [3:0] n934;
  wire n935;
  wire n936;
  wire [2:0] n937;
  wire [2:0] n938;
  wire [10:0] n939;
  wire n940;
  wire n941;
  wire n942;
  wire n943;
  wire n944;
  wire [1:0] n945;
  wire [6:0] n946;
  wire [3:0] n947;
  wire n948;
  wire n949;
  wire n950;
  wire n951;
  wire [2:0] n952;
  wire n953;
  wire [2:0] n954;
  wire [10:0] n955;
  wire n956;
  wire n957;
  wire n958;
  wire [8:0] n959;
  wire n960;
  wire n961;
  wire [1:0] n962;
  wire [10:0] n963;
  wire n964;
  wire n965;
  wire [127:0] n966;
  wire [6:0] n967;
  wire n968;
  wire n969;
  wire [3:0] n970;
  wire n971;
  wire n972;
  wire [2:0] n973;
  wire n974;
  wire [2:0] n975;
  wire [3:0] n976;
  wire n977;
  wire n978;
  wire [2:0] n979;
  wire n980;
  wire n981;
  wire [7:0] n982;
  wire [7:0] n983;
  wire n985;
  wire [2:0] n987;
  wire [2:0] n989;
  wire [2:0] n991;
  wire [1:0] n993;
  wire [3:0] n1065;
  wire [4:0] n1066;
  wire [7:0] n1067;
  wire n1069;
  wire [7:0] n1071;
  wire n1073;
  wire [4:0] n1074;
  wire [7:0] n1075;
  wire n1077;
  wire n1079;
  wire [1:0] n1081;
  wire [7:0] n1083;
  wire n1085;
  wire [7:0] n1087;
  wire n1089;
  wire [4:0] n1090;
  wire [7:0] n1091;
  wire n1093;
  wire n1095;
  wire [1:0] n1097;
  wire [7:0] n1099;
  wire n1101;
  wire [7:0] n1103;
  wire n1105;
  wire n1107;
  wire [2:0] n1109;
  wire [7:0] n1111;
  wire n1113;
  wire n1115;
  wire [1:0] n1117;
  wire [7:0] n1119;
  wire n1121;
  wire n1123;
  wire [4:0] n1124;
  wire [7:0] n1125;
  wire n1127;
  wire [4:0] n1128;
  wire [7:0] n1129;
  wire n1131;
  wire [1:0] n1133;
  wire [7:0] n1135;
  wire n1137;
  wire [3:0] n1138;
  wire [3:0] n1139;
  wire [3:0] n1140;
  wire n1142;
  wire n1143;
  wire n1144;
  wire n1145;
  wire [4:0] n1147;
  wire [4:0] n1150;
  wire [31:0] n1153;
  wire [31:0] n1155;
  wire [4:0] n1156;
  wire [4:0] n1158;
  wire [7:0] n1161;
  wire [7:0] n1163;
  wire n1166;
  wire n1168;
  wire n1169;
  wire n1171;
  wire n1172;
  wire n1174;
  wire n1175;
  wire n1177;
  wire n1178;
  wire n1180;
  wire n1181;
  wire n1183;
  wire n1184;
  wire n1186;
  wire n1187;
  wire n1189;
  wire n1190;
  wire n1192;
  wire n1193;
  wire n1195;
  wire n1196;
  wire n1198;
  wire n1199;
  wire n1201;
  wire n1202;
  wire n1204;
  wire n1205;
  wire n1207;
  wire n1208;
  wire n1210;
  wire n1211;
  wire n1213;
  wire n1215;
  wire [3:0] n1217;
  wire [4:0] n1218;
  wire [5:0] n1219;
  wire [6:0] n1220;
  wire [7:0] n1221;
  wire n1223;
  wire [3:0] n1225;
  localparam [7:0] n1226 = 8'b00000000;
  wire [3:0] n1227;
  wire [3:0] n1228;
  wire [7:0] n1229;
  wire [7:0] n1231;
  wire n1233;
  wire [3:0] n1235;
  localparam [7:0] n1236 = 8'b00000000;
  wire [3:0] n1237;
  wire [3:0] n1238;
  wire [7:0] n1239;
  wire [7:0] n1241;
  wire n1243;
  wire [23:0] n1244;
  reg [7:0] n1251;
  wire [10:0] square1_sq1_fcnt;
  wire [2:0] square1_sq1_phase;
  wire [6:0] square1_sq1_len;
  wire [3:0] square1_sq1_envcnt;
  wire [3:0] square1_sq1_swcnt;
  wire [11:0] square1_sq1_swfr;
  wire square1_sq1_sweep_en;
  wire square1_sweep_calculate;
  wire square1_sweep_update;
  wire square1_sweep_negate;
  wire [1:0] square1_sq1_sduty;
  wire [10:0] square1_sq1_trigger_freq;
  wire [4:0] n1271;
  wire n1273;
  wire n1276;
  wire n1278;
  wire n1279;
  wire [3:0] n1281;
  wire n1283;
  wire [10:0] n1284;
  wire [3:0] n1285;
  wire [6:0] n1286;
  wire [11:0] n1288;
  wire [11:0] n1290;
  wire n1291;
  wire [31:0] n1292;
  wire n1294;
  wire [31:0] n1295;
  wire [31:0] n1297;
  wire [2:0] n1298;
  wire [2:0] n1300;
  wire [10:0] n1301;
  wire n1303;
  wire [10:0] n1304;
  wire [2:0] n1305;
  wire [1:0] n1306;
  wire n1307;
  wire [10:0] n1308;
  wire n1309;
  wire n1310;
  wire n1318;
  wire n1325;
  wire n1332;
  wire n1339;
  wire [3:0] n1340;
  reg n1341;
  wire n1342;
  wire n1343;
  wire n1344;
  wire [2:0] n1345;
  wire [1:0] n1346;
  wire n1348;
  wire n1350;
  wire n1351;
  wire [6:0] n1353;
  wire [6:0] n1354;
  wire n1355;
  wire [3:0] n1357;
  wire n1359;
  wire n1361;
  wire [3:0] n1363;
  wire [3:0] n1365;
  wire n1367;
  wire n1368;
  wire n1370;
  wire n1372;
  wire [3:0] n1373;
  wire n1374;
  wire n1375;
  wire [3:0] n1376;
  wire n1377;
  wire n1378;
  wire [11:0] n1380;
  wire n1382;
  wire [9:0] n1383;
  wire [11:0] n1385;
  wire n1387;
  wire [8:0] n1388;
  wire [11:0] n1390;
  wire n1392;
  wire [7:0] n1393;
  wire [11:0] n1395;
  wire n1397;
  wire [6:0] n1398;
  wire [11:0] n1400;
  wire n1402;
  wire [5:0] n1403;
  wire [11:0] n1405;
  wire n1407;
  wire [4:0] n1408;
  wire [11:0] n1410;
  wire n1412;
  wire [3:0] n1413;
  wire [11:0] n1415;
  wire n1417;
  wire [11:0] n1419;
  wire [7:0] n1420;
  reg [11:0] n1421;
  wire [11:0] n1423;
  wire [11:0] n1424;
  wire [11:0] n1426;
  wire [11:0] n1427;
  wire [11:0] n1428;
  wire n1431;
  wire [11:0] n1433;
  wire n1435;
  wire n1436;
  wire n1438;
  wire n1440;
  wire n1441;
  wire [10:0] n1442;
  wire [10:0] n1443;
  wire n1446;
  wire n1448;
  wire n1449;
  wire n1451;
  wire n1452;
  wire n1454;
  wire n1455;
  wire n1457;
  wire [11:0] n1460;
  wire n1461;
  wire n1462;
  wire n1463;
  wire n1465;
  wire n1466;
  wire [3:0] n1468;
  wire n1470;
  wire n1472;
  wire [3:0] n1474;
  wire [3:0] n1475;
  wire n1477;
  wire [3:0] n1479;
  wire [3:0] n1480;
  wire [3:0] n1481;
  wire n1483;
  wire [3:0] n1485;
  wire [3:0] n1487;
  wire [3:0] n1488;
  wire [3:0] n1489;
  wire n1490;
  wire [3:0] n1491;
  wire n1493;
  wire n1494;
  wire n1495;
  wire n1496;
  wire n1497;
  wire n1498;
  wire n1499;
  wire n1500;
  wire n1502;
  wire [3:0] n1504;
  wire [3:0] n1506;
  wire [11:0] n1508;
  wire n1510;
  wire n1511;
  wire n1512;
  wire [3:0] n1513;
  wire n1514;
  wire n1515;
  wire n1516;
  wire n1517;
  wire n1518;
  wire n1519;
  wire n1520;
  wire [7:0] n1522;
  wire [7:0] n1524;
  wire [7:0] n1525;
  wire n1526;
  wire [7:0] n1528;
  wire [7:0] n1529;
  wire n1531;
  wire n1533;
  wire n1534;
  wire n1536;
  wire n1537;
  wire n1538;
  wire n1539;
  wire [7:0] n1541;
  wire [7:0] n1542;
  wire n1544;
  wire n1545;
  wire [7:0] n1547;
  wire [7:0] n1548;
  wire [3:0] n1549;
  wire [4:0] n1550;
  wire n1552;
  wire n1553;
  wire n1554;
  wire n1556;
  wire [3:0] n1557;
  wire n1558;
  wire n1560;
  wire [10:0] n1562;
  wire n1563;
  wire n1564;
  wire [10:0] n1565;
  wire n1566;
  wire n1567;
  wire n1568;
  wire n1570;
  wire n1572;
  wire n1574;
  wire n1575;
  wire n1578;
  wire n1581;
  wire n1583;
  wire n1585;
  wire [3:0] n1587;
  wire [3:0] n1589;
  wire [4:0] n1590;
  wire n1592;
  wire n1593;
  wire n1594;
  wire n1595;
  wire n1597;
  wire n1599;
  wire [3:0] n1601;
  wire [3:0] n1603;
  wire n1605;
  wire n1606;
  wire [6:0] n1609;
  wire [6:0] n1610;
  wire [10:0] n1611;
  wire [3:0] n1612;
  wire n1613;
  wire n1614;
  wire [10:0] n1615;
  wire n1616;
  wire [3:0] n1617;
  wire [3:0] n1618;
  wire n1619;
  wire n1620;
  wire n1622;
  wire [6:0] n1624;
  wire n1626;
  wire [10:0] n1628;
  wire [3:0] n1630;
  wire n1631;
  wire n1633;
  wire n1635;
  wire n1637;
  wire [10:0] n1639;
  wire [2:0] n1641;
  wire [6:0] n1642;
  wire [3:0] n1644;
  wire [3:0] n1646;
  wire [11:0] n1650;
  wire n1652;
  wire n1654;
  wire n1656;
  wire n1658;
  wire [1:0] n1660;
  wire [10:0] n1661;
  wire n1664;
  wire [10:0] n1665;
  wire [3:0] n1666;
  wire n1667;
  wire n1668;
  wire n1669;
  wire n1670;
  wire [10:0] n1671;
  wire [2:0] n1672;
  wire [6:0] n1673;
  wire [3:0] n1674;
  wire [3:0] n1675;
  wire [11:0] n1677;
  wire n1678;
  wire n1679;
  wire n1680;
  wire n1681;
  wire [1:0] n1682;
  wire n1683;
  wire n1687;
  wire [10:0] n1688;
  wire [3:0] n1689;
  wire n1690;
  wire n1691;
  wire n1693;
  wire n1695;
  wire [10:0] n1697;
  wire [2:0] n1699;
  wire [6:0] n1701;
  wire [3:0] n1703;
  wire [3:0] n1705;
  wire [11:0] n1709;
  wire n1711;
  wire n1713;
  wire n1715;
  wire n1717;
  wire [1:0] n1719;
  wire [10:0] n1721;
  wire [10:0] square2_sq2_fcnt;
  wire [2:0] square2_sq2_phase;
  wire [6:0] square2_sq2_len;
  wire [3:0] square2_sq2_envcnt;
  wire [1:0] square2_sq2_sduty;
  wire [10:0] square2_sq2_trigger_freq;
  wire [4:0] n1756;
  wire n1758;
  wire n1761;
  wire n1763;
  wire n1764;
  wire [3:0] n1766;
  wire n1768;
  wire [3:0] n1769;
  wire [6:0] n1770;
  wire [11:0] n1772;
  wire [11:0] n1774;
  wire n1775;
  wire [31:0] n1776;
  wire n1778;
  wire [31:0] n1779;
  wire [31:0] n1781;
  wire [2:0] n1782;
  wire [2:0] n1784;
  wire [10:0] n1785;
  wire n1787;
  wire [10:0] n1788;
  wire [2:0] n1789;
  wire [1:0] n1790;
  wire n1791;
  wire [10:0] n1792;
  wire n1793;
  wire n1794;
  wire n1802;
  wire n1809;
  wire n1816;
  wire n1823;
  wire [3:0] n1824;
  reg n1825;
  wire n1826;
  wire n1827;
  wire n1828;
  wire [2:0] n1829;
  wire [1:0] n1830;
  wire n1832;
  wire n1834;
  wire n1835;
  wire [6:0] n1837;
  wire [6:0] n1838;
  wire n1839;
  wire n1841;
  wire n1842;
  wire [3:0] n1844;
  wire n1846;
  wire n1848;
  wire [3:0] n1850;
  wire [3:0] n1851;
  wire n1853;
  wire [3:0] n1855;
  wire [3:0] n1856;
  wire [3:0] n1857;
  wire n1859;
  wire [3:0] n1861;
  wire [3:0] n1863;
  wire [3:0] n1864;
  wire [3:0] n1865;
  wire n1866;
  wire [3:0] n1867;
  wire n1869;
  wire n1870;
  wire n1872;
  wire [3:0] n1874;
  wire n1875;
  wire n1876;
  wire [3:0] n1877;
  wire n1878;
  wire n1879;
  wire n1880;
  wire n1881;
  wire [7:0] n1883;
  wire [7:0] n1885;
  wire [7:0] n1886;
  wire n1887;
  wire [7:0] n1889;
  wire [7:0] n1890;
  wire n1892;
  wire n1894;
  wire n1895;
  wire n1897;
  wire n1898;
  wire n1899;
  wire n1900;
  wire [7:0] n1902;
  wire [7:0] n1903;
  wire n1905;
  wire n1906;
  wire [7:0] n1908;
  wire [7:0] n1909;
  wire [3:0] n1910;
  wire [4:0] n1911;
  wire n1913;
  wire n1914;
  wire n1915;
  wire n1917;
  wire [3:0] n1918;
  wire n1919;
  wire n1921;
  wire [10:0] n1923;
  wire n1924;
  wire n1925;
  wire [10:0] n1926;
  wire n1927;
  wire n1928;
  wire n1929;
  wire n1931;
  wire [4:0] n1932;
  wire n1934;
  wire n1935;
  wire n1936;
  wire n1937;
  wire n1939;
  wire n1941;
  wire [3:0] n1943;
  wire [3:0] n1945;
  wire n1947;
  wire n1948;
  wire [6:0] n1951;
  wire [6:0] n1952;
  wire [3:0] n1953;
  wire n1954;
  wire n1955;
  wire [10:0] n1956;
  wire n1957;
  wire [3:0] n1958;
  wire [6:0] n1960;
  wire n1962;
  wire [3:0] n1964;
  wire n1966;
  wire n1968;
  wire n1970;
  wire [10:0] n1972;
  wire [2:0] n1974;
  wire [6:0] n1975;
  wire [3:0] n1977;
  wire [1:0] n1979;
  wire [10:0] n1980;
  wire n1983;
  wire [3:0] n1984;
  wire n1985;
  wire n1986;
  wire n1987;
  wire [10:0] n1988;
  wire [2:0] n1989;
  wire [6:0] n1990;
  wire [3:0] n1991;
  wire [1:0] n1992;
  wire n1993;
  wire n1997;
  wire [3:0] n1998;
  wire n1999;
  wire n2001;
  wire n2003;
  wire [10:0] n2005;
  wire [2:0] n2007;
  wire [6:0] n2009;
  wire [3:0] n2011;
  wire [1:0] n2013;
  wire [10:0] n2015;
  wire [10:0] wave_wav_fcnt;
  wire [8:0] wave_wav_len;
  wire wave_wav_shift_r;
  wire [10:0] wave_wav_trigger_freq;
  wire n2039;
  wire n2041;
  wire [2:0] n2042;
  wire [3:0] n2044;
  wire n2046;
  wire [1:0] n2047;
  wire [3:0] n2049;
  wire n2051;
  wire [2:0] n2052;
  reg [3:0] n2054;
  wire [3:0] n2056;
  wire [3:0] n2058;
  wire n2059;
  wire [4:0] n2060;
  wire [1:0] n2061;
  wire [8:0] n2062;
  wire n2064;
  wire [1:0] n2066;
  wire [1:0] n2067;
  wire [11:0] n2069;
  wire [11:0] n2071;
  wire n2072;
  wire [10:0] n2073;
  wire [10:0] n2074;
  wire n2077;
  wire [10:0] n2078;
  wire n2080;
  wire n2082;
  wire n2084;
  wire n2087;
  wire n2088;
  wire n2089;
  wire n2090;
  wire [4:0] n2092;
  wire [4:0] n2094;
  wire [4:0] n2097;
  wire [4:0] n2100;
  wire [1:0] n2102;
  wire [3:0] n2103;
  wire [4:0] n2105;
  wire [1:0] n2106;
  wire [3:0] n2107;
  wire n2109;
  wire n2110;
  wire n2112;
  wire n2113;
  wire [8:0] n2115;
  wire [8:0] n2116;
  wire n2117;
  wire n2119;
  wire n2120;
  wire n2121;
  wire n2122;
  wire n2124;
  wire n2125;
  wire n2126;
  wire n2127;
  wire [10:0] n2128;
  wire n2129;
  wire n2130;
  wire n2132;
  wire n2133;
  wire [8:0] n2136;
  wire [8:0] n2137;
  wire n2139;
  wire [10:0] n2140;
  wire n2141;
  wire [8:0] n2143;
  wire [4:0] n2145;
  wire [1:0] n2147;
  wire n2149;
  wire [3:0] n2151;
  wire n2153;
  wire [10:0] n2155;
  wire [8:0] n2156;
  wire n2158;
  wire [10:0] n2161;
  wire [4:0] n2162;
  wire [1:0] n2163;
  wire n2164;
  wire [3:0] n2165;
  wire n2166;
  wire [10:0] n2167;
  wire [8:0] n2168;
  wire n2169;
  wire n2172;
  wire [4:0] n2173;
  wire [1:0] n2174;
  wire n2175;
  wire [3:0] n2176;
  wire n2178;
  wire [10:0] n2180;
  wire [8:0] n2182;
  wire n2184;
  wire [10:0] n2188;
  wire [19:0] noise_noi_period;
  wire [19:0] noise_noi_fcnt;
  wire [14:0] noise_noi_lfsr;
  wire [6:0] noise_noi_len;
  wire [2:0] noise_noi_envcnt;
  wire noise_noi_out;
  wire [4:0] n2210;
  wire n2212;
  wire n2215;
  wire [3:0] n2218;
  wire n2220;
  wire [3:0] n2221;
  wire [6:0] n2222;
  wire n2223;
  wire [6:0] n2225;
  wire n2226;
  wire n2228;
  wire n2229;
  wire n2230;
  wire n2231;
  wire n2232;
  wire [13:0] n2233;
  wire [14:0] n2234;
  wire n2235;
  wire n2236;
  wire [7:0] n2237;
  wire [5:0] n2238;
  wire [14:0] n2239;
  wire n2240;
  wire [19:0] n2242;
  wire [19:0] n2243;
  wire [14:0] n2244;
  wire [14:0] n2245;
  wire n2246;
  wire [19:0] n2248;
  wire n2249;
  wire n2250;
  wire n2252;
  wire n2253;
  wire n2255;
  wire [6:0] n2257;
  wire [6:0] n2258;
  wire n2259;
  wire n2261;
  wire n2262;
  wire n2264;
  wire n2265;
  wire n2267;
  wire n2268;
  wire [2:0] n2270;
  wire n2272;
  wire n2274;
  wire [3:0] n2276;
  wire [3:0] n2277;
  wire n2279;
  wire [3:0] n2281;
  wire [3:0] n2282;
  wire [3:0] n2283;
  wire [3:0] n2284;
  wire [2:0] n2285;
  wire n2286;
  wire [2:0] n2287;
  wire n2288;
  wire n2289;
  wire n2290;
  wire n2291;
  wire [7:0] n2293;
  wire [7:0] n2295;
  wire [7:0] n2296;
  wire n2297;
  wire [7:0] n2299;
  wire [7:0] n2300;
  wire n2302;
  wire n2304;
  wire n2305;
  wire n2307;
  wire n2308;
  wire n2309;
  wire n2310;
  wire [7:0] n2312;
  wire [7:0] n2313;
  wire n2315;
  wire n2316;
  wire [7:0] n2318;
  wire [7:0] n2319;
  wire [3:0] n2320;
  wire [3:0] n2321;
  wire n2323;
  localparam [19:0] n2324 = 20'b00000000000000000000;
  wire [14:0] n2325;
  wire n2328;
  wire n2330;
  wire n2331;
  wire n2332;
  wire [30:0] n2333;
  wire [31:0] n2334;
  wire [19:0] n2335;
  wire [19:0] n2336;
  wire [19:0] n2337;
  wire [19:0] n2338;
  wire n2339;
  wire n2340;
  wire n2342;
  wire n2343;
  wire [6:0] n2346;
  wire [6:0] n2347;
  wire [3:0] n2348;
  wire n2350;
  wire [14:0] n2352;
  wire n2353;
  wire [2:0] n2354;
  wire [4:0] n2355;
  wire n2357;
  wire n2359;
  wire [3:0] n2361;
  wire n2363;
  wire n2365;
  wire [19:0] n2366;
  wire [19:0] n2368;
  wire [14:0] n2370;
  wire [6:0] n2371;
  wire [2:0] n2373;
  wire n2375;
  wire [3:0] n2378;
  wire n2379;
  wire n2380;
  wire [19:0] n2381;
  wire [19:0] n2382;
  wire [14:0] n2383;
  wire [6:0] n2384;
  wire [2:0] n2385;
  wire n2386;
  wire [3:0] n2389;
  wire n2390;
  wire n2392;
  wire [19:0] n2393;
  wire [19:0] n2395;
  wire [14:0] n2397;
  wire [6:0] n2399;
  wire [2:0] n2401;
  wire n2403;
  wire n2418;
  wire [8:0] sq1_dac_n2419;
  wire n2422;
  wire [8:0] sq2_dac_n2423;
  wire n2426;
  wire [8:0] wav_dac_n2427;
  wire n2430;
  wire [8:0] noi_dac_n2431;
  wire n2439;
  wire [10:0] n2441;
  wire [10:0] n2442;
  wire [10:0] n2444;
  wire n2446;
  wire [10:0] n2448;
  wire [10:0] n2449;
  wire [10:0] n2451;
  wire n2453;
  wire [10:0] n2454;
  wire [10:0] n2455;
  wire [10:0] n2456;
  wire n2457;
  wire [10:0] n2458;
  wire [10:0] n2459;
  wire [10:0] n2460;
  wire n2461;
  wire [10:0] n2462;
  wire [10:0] n2463;
  wire [10:0] n2464;
  wire n2465;
  wire [10:0] n2466;
  wire [10:0] n2467;
  wire [10:0] n2468;
  wire n2469;
  wire [10:0] n2470;
  wire [10:0] n2471;
  wire [10:0] n2472;
  wire n2473;
  wire [10:0] n2474;
  wire [10:0] n2475;
  wire [10:0] n2476;
  wire [2:0] n2477;
  wire [4:0] n2479;
  wire [4:0] n2482;
  wire [15:0] n2483;
  wire [15:0] n2484;
  wire [15:0] n2485;
  wire [15:0] n2487;
  wire [15:0] n2488;
  wire [2:0] n2489;
  wire [4:0] n2491;
  wire [4:0] n2494;
  wire [15:0] n2495;
  wire [15:0] n2496;
  wire [15:0] n2497;
  wire [15:0] n2499;
  wire [15:0] n2500;
  wire [447:0] n2503;
  wire [63:0] n2504;
  wire [54:0] n2505;
  wire [62:0] n2506;
  wire [63:0] n2507;
  wire [63:0] n2508;
  reg n2509;
  reg n2510;
  reg n2511;
  reg n2512;
  reg n2513;
  reg n2514;
  reg n2515;
  reg [2:0] n2516;
  reg n2517;
  reg n2518;
  reg [2:0] n2519;
  reg [1:0] n2520;
  reg [6:0] n2521;
  reg [3:0] n2522;
  reg n2523;
  reg n2524;
  reg n2525;
  reg [2:0] n2526;
  reg [2:0] n2527;
  reg [10:0] n2528;
  reg n2529;
  reg n2530;
  reg [10:0] n2531;
  reg [3:0] n2532;
  reg n2533;
  reg n2534;
  reg n2535;
  reg n2536;
  reg n2537;
  reg n2538;
  reg n2539;
  reg [1:0] n2540;
  reg [6:0] n2541;
  reg [3:0] n2542;
  reg n2543;
  reg n2544;
  reg n2545;
  reg n2546;
  reg [2:0] n2547;
  reg n2548;
  reg [2:0] n2549;
  reg [10:0] n2550;
  reg n2551;
  reg n2552;
  reg [3:0] n2553;
  reg n2554;
  reg n2555;
  reg n2556;
  reg [8:0] n2557;
  reg n2558;
  reg n2559;
  reg [1:0] n2560;
  reg [10:0] n2561;
  reg n2562;
  reg n2563;
  reg [4:0] n2564;
  reg [1:0] n2565;
  reg n2566;
  reg [127:0] n2567;
  reg [3:0] n2568;
  reg [6:0] n2569;
  reg n2570;
  reg n2571;
  reg [3:0] n2572;
  reg n2573;
  reg n2574;
  reg [2:0] n2575;
  reg n2576;
  reg [2:0] n2577;
  reg [3:0] n2578;
  reg n2579;
  reg n2580;
  reg [2:0] n2581;
  reg n2582;
  reg n2583;
  reg [3:0] n2584;
  reg n2585;
  reg [7:0] n2586;
  reg [7:0] n2587;
  reg [2:0] n2588;
  reg n2589;
  reg n2590;
  reg n2591;
  reg n2592;
  reg n2593;
  reg [1:0] n2594;
  reg [2:0] n2595;
  reg [2:0] n2596;
  reg [2:0] n2597;
  reg [1:0] n2598;
  reg [10:0] n2599;
  reg [2:0] n2600;
  reg [6:0] n2601;
  reg [3:0] n2602;
  reg [3:0] n2603;
  reg [11:0] n2604;
  reg n2605;
  reg n2606;
  reg n2607;
  reg n2608;
  reg [1:0] n2609;
  reg [10:0] n2610;
  reg [10:0] n2611;
  reg [2:0] n2612;
  reg [6:0] n2613;
  reg [3:0] n2614;
  reg [1:0] n2615;
  reg [10:0] n2616;
  reg [10:0] n2617;
  reg [8:0] n2618;
  reg n2619;
  reg [10:0] n2620;
  reg [19:0] n2621;
  reg [19:0] n2622;
  reg [14:0] n2623;
  reg [6:0] n2624;
  reg [2:0] n2625;
  reg n2626;
  wire n2629; // mem_rd
  wire n2632; // mem_rd
  wire n2635; // mem_rd
  wire n2638; // mem_rd
  wire n2641; // mem_rd
  wire n2644; // mem_rd
  wire n2647; // mem_rd
  wire n2650; // mem_rd
  wire n2651;
  wire n2652;
  wire n2653;
  wire n2654;
  wire n2655;
  wire n2656;
  wire n2657;
  wire n2658;
  wire n2659;
  wire n2660;
  wire n2661;
  wire n2662;
  wire n2663;
  wire n2664;
  wire n2665;
  wire n2666;
  wire n2667;
  wire n2668;
  wire n2669;
  wire n2670;
  wire n2671;
  wire n2672;
  wire n2673;
  wire n2674;
  wire n2675;
  wire n2676;
  wire n2677;
  wire n2678;
  wire n2679;
  wire n2680;
  wire n2681;
  wire n2682;
  wire n2683;
  wire n2684;
  wire n2685;
  wire n2686;
  wire n2687;
  wire n2688;
  wire n2689;
  wire n2690;
  wire n2691;
  wire n2692;
  wire n2693;
  wire n2694;
  wire n2695;
  wire n2696;
  wire n2697;
  wire n2698;
  wire n2699;
  wire n2700;
  wire n2701;
  wire n2702;
  wire n2703;
  wire n2704;
  wire n2705;
  wire n2706;
  wire n2707;
  wire n2708;
  wire n2709;
  wire n2710;
  wire n2711;
  wire n2712;
  wire n2713;
  wire n2714;
  wire n2715;
  wire n2716;
  wire n2717;
  wire n2718;
  wire n2719;
  wire n2720;
  wire [3:0] n2721;
  wire [3:0] n2722;
  wire [3:0] n2723;
  wire [3:0] n2724;
  wire [3:0] n2725;
  wire [3:0] n2726;
  wire [3:0] n2727;
  wire [3:0] n2728;
  wire [3:0] n2729;
  wire [3:0] n2730;
  wire [3:0] n2731;
  wire [3:0] n2732;
  wire [3:0] n2733;
  wire [3:0] n2734;
  wire [3:0] n2735;
  wire [3:0] n2736;
  wire [3:0] n2737;
  wire [3:0] n2738;
  wire [3:0] n2739;
  wire [3:0] n2740;
  wire [3:0] n2741;
  wire [3:0] n2742;
  wire [3:0] n2743;
  wire [3:0] n2744;
  wire [3:0] n2745;
  wire [3:0] n2746;
  wire [3:0] n2747;
  wire [3:0] n2748;
  wire [3:0] n2749;
  wire [3:0] n2750;
  wire [3:0] n2751;
  wire [3:0] n2752;
  wire [3:0] n2753;
  wire [3:0] n2754;
  wire [3:0] n2755;
  wire [3:0] n2756;
  wire [3:0] n2757;
  wire [3:0] n2758;
  wire [3:0] n2759;
  wire [3:0] n2760;
  wire [3:0] n2761;
  wire [3:0] n2762;
  wire [3:0] n2763;
  wire [3:0] n2764;
  wire [3:0] n2765;
  wire [3:0] n2766;
  wire [3:0] n2767;
  wire [3:0] n2768;
  wire [3:0] n2769;
  wire [3:0] n2770;
  wire [3:0] n2771;
  wire [3:0] n2772;
  wire [3:0] n2773;
  wire [3:0] n2774;
  wire [3:0] n2775;
  wire [3:0] n2776;
  wire [3:0] n2777;
  wire [3:0] n2778;
  wire [3:0] n2779;
  wire [3:0] n2780;
  wire [3:0] n2781;
  wire [3:0] n2782;
  wire [3:0] n2783;
  wire [3:0] n2784;
  wire [127:0] n2785;
  wire n2786;
  wire n2787;
  wire n2788;
  wire n2789;
  wire n2790;
  wire n2791;
  wire n2792;
  wire n2793;
  wire n2794;
  wire n2795;
  wire n2796;
  wire n2797;
  wire n2798;
  wire n2799;
  wire n2800;
  wire n2801;
  wire n2802;
  wire n2803;
  wire n2804;
  wire n2805;
  wire n2806;
  wire n2807;
  wire n2808;
  wire n2809;
  wire n2810;
  wire n2811;
  wire n2812;
  wire n2813;
  wire n2814;
  wire n2815;
  wire n2816;
  wire n2817;
  wire n2818;
  wire n2819;
  wire n2820;
  wire n2821;
  wire n2822;
  wire n2823;
  wire n2824;
  wire n2825;
  wire n2826;
  wire n2827;
  wire n2828;
  wire n2829;
  wire n2830;
  wire n2831;
  wire n2832;
  wire n2833;
  wire n2834;
  wire n2835;
  wire n2836;
  wire n2837;
  wire n2838;
  wire n2839;
  wire n2840;
  wire n2841;
  wire n2842;
  wire n2843;
  wire n2844;
  wire n2845;
  wire n2846;
  wire n2847;
  wire n2848;
  wire n2849;
  wire n2850;
  wire n2851;
  wire n2852;
  wire n2853;
  wire n2854;
  wire n2855;
  wire [3:0] n2856;
  wire [3:0] n2857;
  wire [3:0] n2858;
  wire [3:0] n2859;
  wire [3:0] n2860;
  wire [3:0] n2861;
  wire [3:0] n2862;
  wire [3:0] n2863;
  wire [3:0] n2864;
  wire [3:0] n2865;
  wire [3:0] n2866;
  wire [3:0] n2867;
  wire [3:0] n2868;
  wire [3:0] n2869;
  wire [3:0] n2870;
  wire [3:0] n2871;
  wire [3:0] n2872;
  wire [3:0] n2873;
  wire [3:0] n2874;
  wire [3:0] n2875;
  wire [3:0] n2876;
  wire [3:0] n2877;
  wire [3:0] n2878;
  wire [3:0] n2879;
  wire [3:0] n2880;
  wire [3:0] n2881;
  wire [3:0] n2882;
  wire [3:0] n2883;
  wire [3:0] n2884;
  wire [3:0] n2885;
  wire [3:0] n2886;
  wire [3:0] n2887;
  wire [3:0] n2888;
  wire [3:0] n2889;
  wire [3:0] n2890;
  wire [3:0] n2891;
  wire [3:0] n2892;
  wire [3:0] n2893;
  wire [3:0] n2894;
  wire [3:0] n2895;
  wire [3:0] n2896;
  wire [3:0] n2897;
  wire [3:0] n2898;
  wire [3:0] n2899;
  wire [3:0] n2900;
  wire [3:0] n2901;
  wire [3:0] n2902;
  wire [3:0] n2903;
  wire [3:0] n2904;
  wire [3:0] n2905;
  wire [3:0] n2906;
  wire [3:0] n2907;
  wire [3:0] n2908;
  wire [3:0] n2909;
  wire [3:0] n2910;
  wire [3:0] n2911;
  wire [3:0] n2912;
  wire [3:0] n2913;
  wire [3:0] n2914;
  wire [3:0] n2915;
  wire [3:0] n2916;
  wire [3:0] n2917;
  wire [3:0] n2918;
  wire [3:0] n2919;
  wire [127:0] n2920;
  wire [3:0] n2921;
  wire [3:0] n2922;
  wire [3:0] n2923;
  assign s1_readdata = n1251; //(module output)
  assign snd_left = n2500; //(module output)
  assign snd_right = n2488; //(module output)
  assign SaveStateBus_Dout = n34; //(module output)
  assign en_snd2 = n36; // (signal)
  assign en_snd4 = n37; // (signal)
  assign en_snden2 = n2509; // (signal)
  assign en_snden4 = n2510; // (signal)
  assign en_len = n2511; // (signal)
  assign en_len_r = n2512; // (signal)
  assign en_env = n2513; // (signal)
  assign en_sweep = n2514; // (signal)
  assign snd_enable = n2515; // (signal)
  assign sq1_swper = n2516; // (signal)
  assign sq1_swdir = n2517; // (signal)
  assign sq1_swdir_change = n2518; // (signal)
  assign sq1_swshift = n2519; // (signal)
  assign sq1_duty = n2520; // (signal)
  assign sq1_slen = n2521; // (signal)
  assign sq1_svol = n2522; // (signal)
  assign sq1_out = n2523; // (signal)
  assign sq1_envsgn = n2524; // (signal)
  assign sq1_envsgn_old = n2525; // (signal)
  assign sq1_envper = n2526; // (signal)
  assign sq1_envper_old = n2527; // (signal)
  assign sq1_freq = n2528; // (signal)
  assign sq1_trigger = n2529; // (signal)
  assign sq1_lenchk = n2530; // (signal)
  assign sq1_fr2 = n2531; // (signal)
  assign sq1_vol = n2532; // (signal)
  assign sq1_nr2change = n2533; // (signal)
  assign sq1_lenchange = n2534; // (signal)
  assign sq1_lenquirk = n2535; // (signal)
  assign sq1_freqchange = n2536; // (signal)
  assign sq1_playing = n2537; // (signal)
  assign sq1_wav = n1281; // (signal)
  assign sq1_suppressed = n2538; // (signal)
  assign sq2_out = n2539; // (signal)
  assign sq2_duty = n2540; // (signal)
  assign sq2_slen = n2541; // (signal)
  assign sq2_svol = n2542; // (signal)
  assign sq2_nr2change = n2543; // (signal)
  assign sq2_lenchange = n2544; // (signal)
  assign sq2_lenquirk = n2545; // (signal)
  assign sq2_envsgn = n2546; // (signal)
  assign sq2_envper = n2547; // (signal)
  assign sq2_envsgn_old = n2548; // (signal)
  assign sq2_envper_old = n2549; // (signal)
  assign sq2_freq = n2550; // (signal)
  assign sq2_trigger = n2551; // (signal)
  assign sq2_lenchk = n2552; // (signal)
  assign sq2_vol = n2553; // (signal)
  assign sq2_playing = n2554; // (signal)
  assign sq2_wav = n1766; // (signal)
  assign sq2_suppressed = n2555; // (signal)
  assign wav_enable = n2556; // (signal)
  assign wav_slen = n2557; // (signal)
  assign wav_lenchange = n2558; // (signal)
  assign wav_lenquirk = n2559; // (signal)
  assign wav_volsh = n2560; // (signal)
  assign wav_freq = n2561; // (signal)
  assign wav_trigger = n2562; // (signal)
  assign wav_lenchk = n2563; // (signal)
  assign wav_index = n2564; // (signal)
  assign wav_access = n2565; // (signal)
  assign wav_playing = n2566; // (signal)
  assign wav_wav = n2056; // (signal)
  assign wav_ram = n2567; // (signal)
  assign wav_wav_r = n2568; // (signal)
  assign noi_slen = n2569; // (signal)
  assign noi_lenchange = n2570; // (signal)
  assign noi_lenquirk = n2571; // (signal)
  assign noi_svol = n2572; // (signal)
  assign noi_nr2change = n2573; // (signal)
  assign noi_envsgn = n2574; // (signal)
  assign noi_envper = n2575; // (signal)
  assign noi_envsgn_old = n2576; // (signal)
  assign noi_envper_old = n2577; // (signal)
  assign noi_freqsh = n2578; // (signal)
  assign noi_freqchange = n2579; // (signal)
  assign noi_short = n2580; // (signal)
  assign noi_div = n2581; // (signal)
  assign noi_trigger = n2582; // (signal)
  assign noi_lenchk = n2583; // (signal)
  assign noi_vol = n2584; // (signal)
  assign noi_playing = n2585; // (signal)
  assign noi_wav = n2218; // (signal)
  assign ch_map = n2586; // (signal)
  assign ch_vol = n2587; // (signal)
  assign framecnt = n2588;
  assign sq1_trigger_r = n2589; // (signal)
  assign sq2_trigger_r = n2590; // (signal)
  assign wav_trigger_r = n2591; // (signal)
  assign noi_trigger_r = n2592; // (signal)
  assign s1_write_r = n2593; // (signal)
  assign reg_wired_or = n2503; // (signal)
  assign ss_sound1_back = n2504; // (signal)
  assign ss_sound2_back = n2505; // (signal)
  assign ss_sound3_back = n2506; // (signal)
  assign ss_wave1_back = n2507; // (signal)
  assign ss_wave2_back = n2508; // (signal)
  assign sq1_dac_en = n1276; // (signal)
  assign sq2_dac_en = n1761; // (signal)
  assign noi_dac_en = n2215; // (signal)
  assign sq1_dac_out = sq1_dac_n2419; // (signal)
  assign sq2_dac_out = sq2_dac_n2423; // (signal)
  assign wav_dac_out = wav_dac_n2427; // (signal)
  assign noi_dac_out = noi_dac_n2431; // (signal)
  eReg_SavestateV #(0, 28, 63, 0, 64'h0000000000000000) ireg_savestate_sound1 (
    .clk(clk),
    .BUS_Din(SaveStateBus_Din),
    .BUS_Adr(SaveStateBus_Adr),
    .BUS_wren(SaveStateBus_wren),
    .BUS_rst(SaveStateBus_rst),
    .Din(ss_sound1_back),
    .BUS_Dout(ireg_savestate_sound1__bus_dout),
    .Dout(ss_sound1));
  eReg_SavestateV #(0, 29, 54, 0, 64'h0000000000000000) ireg_savestate_sound2 (
    .clk(clk),
    .BUS_Din(SaveStateBus_Din),
    .BUS_Adr(SaveStateBus_Adr),
    .BUS_wren(SaveStateBus_wren),
    .BUS_rst(SaveStateBus_rst),
    .Din(ss_sound2_back),
    .BUS_Dout(ireg_savestate_sound2__bus_dout),
    .Dout(ss_sound2));
  eReg_SavestateV #(0, 30, 62, 0, 64'h0000000000000000) ireg_savestate_sound3 (
    .clk(clk),
    .BUS_Din(SaveStateBus_Din),
    .BUS_Adr(SaveStateBus_Adr),
    .BUS_wren(SaveStateBus_wren),
    .BUS_rst(SaveStateBus_rst),
    .Din(ss_sound3_back),
    .BUS_Dout(ireg_savestate_sound3__bus_dout),
    .Dout(ss_sound3));
  eReg_SavestateV #(0, 33, 63, 0, 64'hC32987D2AA340448) ireg_savestate_wave1 (
    .clk(clk),
    .BUS_Din(SaveStateBus_Din),
    .BUS_Adr(SaveStateBus_Adr),
    .BUS_wren(SaveStateBus_wren),
    .BUS_rst(SaveStateBus_rst),
    .Din(ss_wave1_back),
    .BUS_Dout(ireg_savestate_wave1__bus_dout),
    .Dout(ss_wave1));
  eReg_SavestateV #(0, 34, 63, 0, 64'hADE28B430B959506) ireg_savestate_wave2 (
    .clk(clk),
    .BUS_Din(SaveStateBus_Din),
    .BUS_Adr(SaveStateBus_Adr),
    .BUS_wren(SaveStateBus_wren),
    .BUS_rst(SaveStateBus_rst),
    .Din(ss_wave2_back),
    .BUS_Dout(ireg_savestate_wave2__bus_dout),
    .Dout(ss_wave2));
  eReg_SavestateV #(0, 33, 63, 0, 64'hC32987D2AA340448) ireg_savestate_wave1_gbc (
    .clk(clk),
    .BUS_Din(SaveStateBus_Din),
    .BUS_Adr(SaveStateBus_Adr),
    .BUS_wren(SaveStateBus_wren),
    .BUS_rst(SaveStateBus_rst),
    .Din(ss_wave1_back),
    .BUS_Dout(ireg_savestate_wave1_gbc__bus_dout),
    .Dout(ss_wave1_gbc));
  eReg_SavestateV #(0, 34, 63, 0, 64'hADE28B430B959506) ireg_savestate_wave2_gbc (
    .clk(clk),
    .BUS_Din(SaveStateBus_Din),
    .BUS_Adr(SaveStateBus_Adr),
    .BUS_wren(SaveStateBus_wren),
    .BUS_rst(SaveStateBus_rst),
    .Din(ss_wave2_back),
    .BUS_Dout(ireg_savestate_wave2_gbc__bus_dout),
    .Dout(ss_wave2_gbc));
  assign n22 = reg_wired_or[447:384]; // extract
  assign n23 = reg_wired_or[383:320]; // extract
  assign n24 = n22 | n23;
  assign n25 = reg_wired_or[319:256]; // extract
  assign n26 = n24 | n25;
  assign n27 = reg_wired_or[255:192]; // extract
  assign n28 = n26 | n27;
  assign n29 = reg_wired_or[191:128]; // extract
  assign n30 = n28 | n29;
  assign n31 = reg_wired_or[127:64]; // extract
  assign n32 = n30 | n31;
  assign n33 = reg_wired_or[63:0]; // extract
  assign n34 = n32 | n33;
  assign n36 = ce & en_snden2;
  assign n37 = ce & en_snden4;
  assign frame_sequencer_clkcnt = n2594;
  assign n44 = ss_sound1[3:1]; // extract
  assign n46 = ss_sound1[4]; // extract
  assign n47 = ss_sound1[5]; // extract
  assign n48 = ss_sound1[6]; // extract
  assign n49 = ss_sound1[7]; // extract
  assign n50 = ss_sound1[8]; // extract
  assign n51 = ss_sound1[9]; // extract
  assign n52 = ~snd_enable;
  assign n53 = {29'b0, framecnt};  // uext
  assign n55 = n53 == 32'b00000000000000000000000000000000;
  assign n56 = {29'b0, framecnt};  // uext
  assign n58 = n56 == 32'b00000000000000000000000000000010;
  assign n59 = n55 | n58;
  assign n60 = {29'b0, framecnt};  // uext
  assign n62 = n60 == 32'b00000000000000000000000000000100;
  assign n63 = n59 | n62;
  assign n64 = {29'b0, framecnt};  // uext
  assign n66 = n64 == 32'b00000000000000000000000000000110;
  assign n67 = n63 | n66;
  assign n70 = n67 ? 1'b1 : 1'b0;
  assign n71 = {29'b0, framecnt};  // uext
  assign n73 = n71 == 32'b00000000000000000000000000000010;
  assign n74 = {29'b0, framecnt};  // uext
  assign n76 = n74 == 32'b00000000000000000000000000000110;
  assign n77 = n73 | n76;
  assign n80 = n77 ? 1'b1 : 1'b0;
  assign n81 = {29'b0, framecnt};  // uext
  assign n83 = n81 == 32'b00000000000000000000000000000111;
  assign n86 = n83 ? 1'b1 : 1'b0;
  assign n87 = {29'b0, framecnt};  // uext
  assign n89 = $signed(n87) < $signed(32'b00000000000000000000000000000111);
  assign n90 = {29'b0, framecnt};  // uext
  assign n92 = n90 + 32'b00000000000000000000000000000001;
  assign n93 = n92[2:0];  // trunc
  assign n95 = n89 ? n93 : 3'b000;
  assign n97 = apu_framecount_en ? n70 : 1'b0;
  assign n100 = apu_framecount_en ? n86 : 1'b0;
  assign n103 = apu_framecount_en ? n80 : 1'b0;
  assign n105 = n110 ? n95 : framecnt;
  assign n106 = ce ? n97 : en_len;
  assign n107 = ce ? en_len : en_len_r;
  assign n108 = ce ? n100 : en_env;
  assign n109 = ce ? n103 : en_sweep;
  assign n110 = apu_framecount_en & ce;
  assign n112 = frame_sequencer_clkcnt + 2'b01;
  assign n113 = n112[0]; // extract
  assign n116 = n113 ? 1'b1 : 1'b0;
  assign n118 = n112 == 2'b11;
  assign n121 = n118 ? 1'b1 : 1'b0;
  assign n122 = ce ? n116 : en_snden2;
  assign n123 = ce ? n121 : en_snden4;
  assign n124 = ce ? n112 : frame_sequencer_clkcnt;
  assign n126 = n52 ? 1'b0 : n122;
  assign n128 = n52 ? 1'b0 : n123;
  assign n130 = n52 ? 1'b0 : n106;
  assign n132 = n52 ? 1'b0 : n107;
  assign n134 = n52 ? 1'b0 : n108;
  assign n136 = n52 ? 1'b0 : n109;
  assign n138 = n52 ? 3'b000 : n105;
  assign n140 = n52 ? 2'b00 : n124;
  assign n141 = reset ? n47 : n126;
  assign n142 = reset ? n48 : n128;
  assign n143 = reset ? n49 : n130;
  assign n144 = reset ? n46 : n132;
  assign n145 = reset ? n50 : n134;
  assign n146 = reset ? n51 : n136;
  assign n147 = reset ? n44 : n138;
  assign n149 = reset ? 2'b00 : n140;
  assign n161 = wav_ram[127:124]; // extract
  assign n162 = wav_ram[63:60]; // extract
  assign n163 = wav_ram[123:120]; // extract
  assign n164 = wav_ram[59:56]; // extract
  assign n165 = wav_ram[119:116]; // extract
  assign n166 = wav_ram[55:52]; // extract
  assign n167 = wav_ram[115:112]; // extract
  assign n168 = wav_ram[51:48]; // extract
  assign n169 = wav_ram[111:108]; // extract
  assign n170 = wav_ram[47:44]; // extract
  assign n171 = wav_ram[107:104]; // extract
  assign n172 = wav_ram[43:40]; // extract
  assign n173 = wav_ram[103:100]; // extract
  assign n174 = wav_ram[39:36]; // extract
  assign n175 = wav_ram[99:96]; // extract
  assign n176 = wav_ram[35:32]; // extract
  assign n177 = wav_ram[95:92]; // extract
  assign n178 = wav_ram[31:28]; // extract
  assign n179 = wav_ram[91:88]; // extract
  assign n180 = wav_ram[27:24]; // extract
  assign n181 = wav_ram[87:84]; // extract
  assign n182 = wav_ram[23:20]; // extract
  assign n183 = wav_ram[83:80]; // extract
  assign n184 = wav_ram[19:16]; // extract
  assign n185 = wav_ram[79:76]; // extract
  assign n186 = wav_ram[15:12]; // extract
  assign n187 = wav_ram[75:72]; // extract
  assign n188 = wav_ram[11:8]; // extract
  assign n189 = wav_ram[71:68]; // extract
  assign n190 = wav_ram[7:4]; // extract
  assign n191 = wav_ram[67:64]; // extract
  assign n192 = wav_ram[3:0]; // extract
  assign write_registers_sq1_trigger_cnt = n2595;
  assign write_registers_sq2_trigger_cnt = n2596;
  assign write_registers_noi_trigger_cnt = n2597;
  assign write_registers_wav_trigger_cnt = n2598;
  assign n201 = ss_sound1[13:11]; // extract
  assign n202 = ss_sound1[14]; // extract
  assign n203 = ss_sound1[17:15]; // extract
  assign n204 = ss_sound1[19:18]; // extract
  assign n205 = ss_sound3[22:16]; // extract
  assign n206 = ss_sound1[29:26]; // extract
  assign n207 = ss_sound1[30]; // extract
  assign n208 = ss_sound1[33:31]; // extract
  assign n209 = ss_sound1[44:34]; // extract
  assign n210 = ss_sound1[45]; // extract
  assign n211 = ss_sound1[46]; // extract
  assign n212 = ss_sound1[48:47]; // extract
  assign n213 = ss_sound1[55:49]; // extract
  assign n214 = ss_sound1[59:56]; // extract
  assign n215 = ss_sound1[60]; // extract
  assign n216 = ss_sound1[63:61]; // extract
  assign n217 = ss_sound2[10:0]; // extract
  assign n218 = ss_sound2[11]; // extract
  assign n219 = ss_sound2[12]; // extract
  assign n220 = ss_sound2[13]; // extract
  assign n221 = ss_sound2[15:14]; // extract
  assign n222 = ss_sound2[26:16]; // extract
  assign n223 = ss_sound2[27]; // extract
  assign n224 = ss_sound2[28]; // extract
  assign n225 = ss_sound2[35:29]; // extract
  assign n226 = ss_sound2[39:36]; // extract
  assign n227 = ss_sound2[40]; // extract
  assign n228 = ss_sound2[43:41]; // extract
  assign n229 = ss_sound2[47:44]; // extract
  assign n230 = ss_sound2[48]; // extract
  assign n231 = ss_sound2[51:49]; // extract
  assign n232 = ss_sound2[52]; // extract
  assign n233 = ss_sound2[53]; // extract
  assign n234 = ss_sound3[7:0]; // extract
  assign n235 = ss_sound3[15:8]; // extract
  assign n236 = ss_wave1_gbc[3:0]; // extract
  assign n237 = ss_wave2_gbc[3:0]; // extract
  assign n238 = ss_wave1_gbc[7:4]; // extract
  assign n239 = ss_wave2_gbc[7:4]; // extract
  assign n240 = ss_wave1_gbc[11:8]; // extract
  assign n241 = ss_wave2_gbc[11:8]; // extract
  assign n242 = ss_wave1_gbc[15:12]; // extract
  assign n243 = ss_wave2_gbc[15:12]; // extract
  assign n244 = ss_wave1_gbc[19:16]; // extract
  assign n245 = ss_wave2_gbc[19:16]; // extract
  assign n246 = ss_wave1_gbc[23:20]; // extract
  assign n247 = ss_wave2_gbc[23:20]; // extract
  assign n248 = ss_wave1_gbc[27:24]; // extract
  assign n249 = ss_wave2_gbc[27:24]; // extract
  assign n250 = ss_wave1_gbc[31:28]; // extract
  assign n251 = ss_wave2_gbc[31:28]; // extract
  assign n252 = ss_wave1_gbc[35:32]; // extract
  assign n253 = ss_wave2_gbc[35:32]; // extract
  assign n254 = ss_wave1_gbc[39:36]; // extract
  assign n255 = ss_wave2_gbc[39:36]; // extract
  assign n256 = ss_wave1_gbc[43:40]; // extract
  assign n257 = ss_wave2_gbc[43:40]; // extract
  assign n258 = ss_wave1_gbc[47:44]; // extract
  assign n259 = ss_wave2_gbc[47:44]; // extract
  assign n260 = ss_wave1_gbc[51:48]; // extract
  assign n261 = ss_wave2_gbc[51:48]; // extract
  assign n262 = ss_wave1_gbc[55:52]; // extract
  assign n263 = ss_wave2_gbc[55:52]; // extract
  assign n264 = ss_wave1_gbc[59:56]; // extract
  assign n265 = ss_wave2_gbc[59:56]; // extract
  assign n266 = ss_wave1_gbc[63:60]; // extract
  assign n267 = ss_wave2_gbc[63:60]; // extract
  assign n268 = ss_wave1[3:0]; // extract
  assign n269 = ss_wave2[3:0]; // extract
  assign n270 = ss_wave1[7:4]; // extract
  assign n271 = ss_wave2[7:4]; // extract
  assign n272 = ss_wave1[11:8]; // extract
  assign n273 = ss_wave2[11:8]; // extract
  assign n274 = ss_wave1[15:12]; // extract
  assign n275 = ss_wave2[15:12]; // extract
  assign n276 = ss_wave1[19:16]; // extract
  assign n277 = ss_wave2[19:16]; // extract
  assign n278 = ss_wave1[23:20]; // extract
  assign n279 = ss_wave2[23:20]; // extract
  assign n280 = ss_wave1[27:24]; // extract
  assign n281 = ss_wave2[27:24]; // extract
  assign n282 = ss_wave1[31:28]; // extract
  assign n283 = ss_wave2[31:28]; // extract
  assign n284 = ss_wave1[35:32]; // extract
  assign n285 = ss_wave2[35:32]; // extract
  assign n286 = ss_wave1[39:36]; // extract
  assign n287 = ss_wave2[39:36]; // extract
  assign n288 = ss_wave1[43:40]; // extract
  assign n289 = ss_wave2[43:40]; // extract
  assign n290 = ss_wave1[47:44]; // extract
  assign n291 = ss_wave2[47:44]; // extract
  assign n292 = ss_wave1[51:48]; // extract
  assign n293 = ss_wave2[51:48]; // extract
  assign n294 = ss_wave1[55:52]; // extract
  assign n295 = ss_wave2[55:52]; // extract
  assign n296 = ss_wave1[59:56]; // extract
  assign n297 = ss_wave2[59:56]; // extract
  assign n298 = ss_wave1[63:60]; // extract
  assign n299 = ss_wave2[63:60]; // extract
  assign n300 = {n268, n270, n272, n274, n276, n278, n280, n282, n284, n286, n288, n290, n292, n294, n296, n298, n269, n271, n273, n275, n277, n279, n281, n283, n285, n287, n289, n291, n293, n295, n297, n299};
  assign n301 = {n236, n238, n240, n242, n244, n246, n248, n250, n252, n254, n256, n258, n260, n262, n264, n266, n237, n239, n241, n243, n245, n247, n249, n251, n253, n255, n257, n259, n261, n263, n265, n267};
  assign n302 = is_gbc ? n301 : n300;
  assign n303 = ss_sound2[54]; // extract
  assign n305 = write_registers_sq1_trigger_cnt == 3'b000;
  assign n307 = write_registers_sq1_trigger_cnt - 3'b001;
  assign n309 = n332 ? 1'b0 : sq1_trigger;
  assign n310 = n305 ? write_registers_sq1_trigger_cnt : n307;
  assign n312 = write_registers_sq2_trigger_cnt == 3'b000;
  assign n314 = write_registers_sq2_trigger_cnt - 3'b001;
  assign n316 = n333 ? 1'b0 : sq2_trigger;
  assign n317 = n312 ? write_registers_sq2_trigger_cnt : n314;
  assign n319 = write_registers_wav_trigger_cnt == 2'b00;
  assign n321 = write_registers_wav_trigger_cnt - 2'b01;
  assign n323 = n334 ? 1'b0 : wav_trigger;
  assign n324 = n319 ? write_registers_wav_trigger_cnt : n321;
  assign n326 = write_registers_noi_trigger_cnt == 3'b000;
  assign n328 = write_registers_noi_trigger_cnt - 3'b001;
  assign n330 = n335 ? 1'b0 : noi_trigger;
  assign n331 = n326 ? write_registers_noi_trigger_cnt : n328;
  assign n332 = n305 & en_snd2;
  assign n333 = n312 & en_snd2;
  assign n334 = n319 & en_snd2;
  assign n335 = n326 & en_snd2;
  assign n336 = en_snd2 ? n310 : write_registers_sq1_trigger_cnt;
  assign n337 = en_snd2 ? n317 : write_registers_sq2_trigger_cnt;
  assign n338 = en_snd2 ? n331 : write_registers_noi_trigger_cnt;
  assign n339 = en_snd2 ? n324 : write_registers_wav_trigger_cnt;
  assign n340 = sq1_freqchange ? sq1_fr2 : sq1_freq;
  assign n341 = ~s1_write_r;
  assign n342 = n341 & s1_write;
  assign n344 = s1_addr == 7'b0100110;
  assign n345 = snd_enable | n344;
  assign n346 = s1_addr[5:4]; // extract
  assign n348 = n346 == 2'b11;
  assign n349 = n345 | n348;
  assign n350 = ~is_gbc;
  assign n352 = s1_addr == 7'b0010001;
  assign n354 = s1_addr == 7'b0010110;
  assign n355 = n352 | n354;
  assign n357 = s1_addr == 7'b0011011;
  assign n358 = n355 | n357;
  assign n360 = s1_addr == 7'b0100000;
  assign n361 = n358 | n360;
  assign n362 = n361 & n350;
  assign n363 = n349 | n362;
  assign n364 = n363 & n342;
  assign n365 = s1_writedata[6:4]; // extract
  assign n366 = s1_writedata[3]; // extract
  assign n367 = ~n366;
  assign n370 = n367 ? 1'b1 : 1'b0;
  assign n371 = s1_writedata[3]; // extract
  assign n372 = s1_writedata[2:0]; // extract
  assign n374 = s1_addr == 7'b0010000;
  assign n375 = s1_writedata[7:6]; // extract
  assign n376 = snd_enable ? n375 : sq1_duty;
  assign n377 = s1_writedata[5:0]; // extract
  assign n379 = {1'b0, n377};  // uext
  assign n380 = 7'b1000000 - n379;
  assign n382 = s1_addr == 7'b0010001;
  assign n383 = s1_writedata[7:4]; // extract
  assign n384 = s1_writedata[3]; // extract
  assign n385 = s1_writedata[2:0]; // extract
  assign n387 = s1_addr == 7'b0010010;
  assign n389 = s1_addr == 7'b0010011;
  assign n390 = s1_writedata[7]; // extract
  assign n391 = s1_writedata[7]; // extract
  assign n394 = sq1_playing ? 3'b010 : 3'b100;
  assign n395 = n391 ? n394 : n336;
  assign n396 = ~sq1_lenchk;
  assign n397 = s1_writedata[6]; // extract
  assign n398 = n397 & n396;
  assign n399 = en_len_r & n398;
  assign n402 = n399 ? 1'b1 : 1'b0;
  assign n403 = s1_writedata[6]; // extract
  assign n404 = s1_writedata[2:0]; // extract
  assign n406 = s1_addr == 7'b0010100;
  assign n407 = s1_writedata[7:6]; // extract
  assign n408 = snd_enable ? n407 : sq2_duty;
  assign n409 = s1_writedata[5:0]; // extract
  assign n411 = {1'b0, n409};  // uext
  assign n412 = 7'b1000000 - n411;
  assign n414 = s1_addr == 7'b0010110;
  assign n415 = s1_writedata[7:4]; // extract
  assign n416 = s1_writedata[3]; // extract
  assign n417 = s1_writedata[2:0]; // extract
  assign n419 = s1_addr == 7'b0010111;
  assign n421 = s1_addr == 7'b0011000;
  assign n422 = s1_writedata[7]; // extract
  assign n423 = s1_writedata[7]; // extract
  assign n426 = sq2_playing ? 3'b010 : 3'b100;
  assign n427 = n423 ? n426 : n337;
  assign n428 = ~sq2_lenchk;
  assign n429 = s1_writedata[6]; // extract
  assign n430 = n429 & n428;
  assign n431 = en_len_r & n430;
  assign n434 = n431 ? 1'b1 : 1'b0;
  assign n435 = s1_writedata[6]; // extract
  assign n436 = s1_writedata[2:0]; // extract
  assign n438 = s1_addr == 7'b0011001;
  assign n439 = s1_writedata[7]; // extract
  assign n441 = s1_addr == 7'b0011010;
  assign n443 = {1'b0, s1_writedata};  // uext
  assign n444 = 9'b100000000 - n443;
  assign n446 = s1_addr == 7'b0011011;
  assign n447 = s1_writedata[6:5]; // extract
  assign n449 = s1_addr == 7'b0011100;
  assign n451 = s1_addr == 7'b0011101;
  assign n452 = s1_writedata[7]; // extract
  assign n453 = s1_writedata[7]; // extract
  assign n455 = n453 ? 2'b10 : n339;
  assign n456 = ~wav_lenchk;
  assign n457 = s1_writedata[6]; // extract
  assign n458 = n457 & n456;
  assign n459 = en_len_r & n458;
  assign n462 = n459 ? 1'b1 : 1'b0;
  assign n463 = s1_writedata[6]; // extract
  assign n464 = s1_writedata[2:0]; // extract
  assign n466 = s1_addr == 7'b0011110;
  assign n467 = s1_writedata[5:0]; // extract
  assign n469 = {1'b0, n467};  // uext
  assign n470 = 7'b1000000 - n469;
  assign n472 = s1_addr == 7'b0100000;
  assign n473 = s1_writedata[7:4]; // extract
  assign n474 = s1_writedata[3]; // extract
  assign n475 = s1_writedata[2:0]; // extract
  assign n477 = s1_addr == 7'b0100001;
  assign n478 = s1_writedata[7:4]; // extract
  assign n479 = s1_writedata[3]; // extract
  assign n480 = s1_writedata[2:0]; // extract
  assign n482 = s1_addr == 7'b0100010;
  assign n483 = s1_writedata[7]; // extract
  assign n484 = s1_writedata[7]; // extract
  assign n485 = ~noi_playing;
  assign n488 = n485 ? 3'b010 : 3'b100;
  assign n489 = n484 ? n488 : n338;
  assign n490 = ~noi_lenchk;
  assign n491 = s1_writedata[6]; // extract
  assign n492 = n491 & n490;
  assign n493 = en_len_r & n492;
  assign n496 = n493 ? 1'b1 : 1'b0;
  assign n497 = s1_writedata[6]; // extract
  assign n499 = s1_addr == 7'b0100011;
  assign n501 = s1_addr == 7'b0100100;
  assign n503 = s1_addr == 7'b0100101;
  assign n504 = s1_writedata[7]; // extract
  assign n505 = s1_writedata[7]; // extract
  assign n506 = ~n505;
  assign n508 = n523 ? 7'b0000000 : sq1_slen;
  assign n510 = n538 ? 7'b0000000 : sq2_slen;
  assign n512 = n553 ? 9'b000000000 : wav_slen;
  assign n514 = n562 ? 7'b0000000 : noi_slen;
  assign n516 = n506 ? 3'b000 : sq1_swper;
  assign n518 = n506 ? 1'b0 : sq1_swdir;
  assign n520 = n506 ? 3'b000 : sq1_swshift;
  assign n522 = n506 ? 2'b00 : sq1_duty;
  assign n523 = is_gbc & n506;
  assign n525 = n506 ? 4'b0000 : sq1_svol;
  assign n527 = n506 ? 1'b0 : sq1_envsgn;
  assign n529 = n506 ? 3'b000 : sq1_envper;
  assign n531 = n506 ? 11'b00000000000 : n340;
  assign n533 = n506 ? 1'b0 : n309;
  assign n535 = n506 ? 1'b0 : sq1_lenchk;
  assign n537 = n506 ? 2'b00 : sq2_duty;
  assign n538 = is_gbc & n506;
  assign n540 = n506 ? 4'b0000 : sq2_svol;
  assign n542 = n506 ? 1'b0 : sq2_envsgn;
  assign n544 = n506 ? 3'b000 : sq2_envper;
  assign n546 = n506 ? 11'b00000000000 : sq2_freq;
  assign n548 = n506 ? 1'b0 : n316;
  assign n550 = n506 ? 1'b0 : sq2_lenchk;
  assign n552 = n506 ? 1'b0 : wav_enable;
  assign n553 = is_gbc & n506;
  assign n555 = n506 ? 2'b00 : wav_volsh;
  assign n557 = n506 ? 11'b00000000000 : wav_freq;
  assign n559 = n506 ? 1'b0 : n323;
  assign n561 = n506 ? 1'b0 : wav_lenchk;
  assign n562 = is_gbc & n506;
  assign n564 = n506 ? 4'b0000 : noi_svol;
  assign n566 = n506 ? 1'b0 : noi_envsgn;
  assign n568 = n506 ? 3'b000 : noi_envper;
  assign n570 = n506 ? 4'b0000 : noi_freqsh;
  assign n572 = n506 ? 1'b0 : noi_short;
  assign n574 = n506 ? 3'b000 : noi_div;
  assign n576 = n506 ? 1'b0 : n330;
  assign n578 = n506 ? 1'b0 : noi_lenchk;
  assign n580 = n506 ? 8'b00000000 : ch_map;
  assign n582 = n506 ? 8'b00000000 : ch_vol;
  assign n584 = n506 ? 1'b0 : s1_write;
  assign n586 = n506 ? 3'b000 : n336;
  assign n588 = n506 ? 3'b000 : n337;
  assign n590 = n506 ? 3'b000 : n338;
  assign n592 = n506 ? 2'b00 : n339;
  assign n594 = s1_addr == 7'b0100110;
  assign n595 = wav_index[4:1]; // extract
  assign n596 = s1_addr[3:0]; // extract
  assign n597 = wav_playing ? n595 : n596;
  assign n599 = $unsigned(wav_access) > $unsigned(2'b00);
  assign n600 = is_gbc | n599;
  assign n601 = ~wav_playing;
  assign n602 = n600 | n601;
  assign n604 = {n597, 1'b0};
  assign n607 = 5'b11111 - n604;
  assign n609 = s1_writedata[7:4]; // extract
  assign n611 = {27'b0, n604};  // uext
  assign n613 = n611 + 32'b00000000000000000000000000000001;
  assign n614 = n613[4:0];  // trunc
  assign n616 = 5'b11111 - n614;
  assign n618 = s1_writedata[3:0]; // extract
  assign n620 = n602 ? n2920 : wav_ram;
  assign n623 = s1_addr == 7'b0110000;
  assign n625 = s1_addr == 7'b0110001;
  assign n626 = n623 | n625;
  assign n628 = s1_addr == 7'b0110010;
  assign n629 = n626 | n628;
  assign n631 = s1_addr == 7'b0110011;
  assign n632 = n629 | n631;
  assign n634 = s1_addr == 7'b0110100;
  assign n635 = n632 | n634;
  assign n637 = s1_addr == 7'b0110101;
  assign n638 = n635 | n637;
  assign n640 = s1_addr == 7'b0110110;
  assign n641 = n638 | n640;
  assign n643 = s1_addr == 7'b0110111;
  assign n644 = n641 | n643;
  assign n646 = s1_addr == 7'b0111000;
  assign n647 = n644 | n646;
  assign n649 = s1_addr == 7'b0111001;
  assign n650 = n647 | n649;
  assign n652 = s1_addr == 7'b0111010;
  assign n653 = n650 | n652;
  assign n655 = s1_addr == 7'b0111011;
  assign n656 = n653 | n655;
  assign n658 = s1_addr == 7'b0111100;
  assign n659 = n656 | n658;
  assign n661 = s1_addr == 7'b0111101;
  assign n662 = n659 | n661;
  assign n664 = s1_addr == 7'b0111110;
  assign n665 = n662 | n664;
  assign n667 = s1_addr == 7'b0111111;
  assign n668 = n665 | n667;
  assign n669 = {n668, n594, n503, n501, n499, n482, n477, n472, n466, n451, n449, n446, n441, n438, n421, n419, n414, n406, n389, n387, n382, n374};
  always @*
    case (n669)
      22'b1000000000000000000000: n670 = snd_enable;
      22'b0100000000000000000000: n670 = n504;
      22'b0010000000000000000000: n670 = snd_enable;
      22'b0001000000000000000000: n670 = snd_enable;
      22'b0000100000000000000000: n670 = snd_enable;
      22'b0000010000000000000000: n670 = snd_enable;
      22'b0000001000000000000000: n670 = snd_enable;
      22'b0000000100000000000000: n670 = snd_enable;
      22'b0000000010000000000000: n670 = snd_enable;
      22'b0000000001000000000000: n670 = snd_enable;
      22'b0000000000100000000000: n670 = snd_enable;
      22'b0000000000010000000000: n670 = snd_enable;
      22'b0000000000001000000000: n670 = snd_enable;
      22'b0000000000000100000000: n670 = snd_enable;
      22'b0000000000000010000000: n670 = snd_enable;
      22'b0000000000000001000000: n670 = snd_enable;
      22'b0000000000000000100000: n670 = snd_enable;
      22'b0000000000000000010000: n670 = snd_enable;
      22'b0000000000000000001000: n670 = snd_enable;
      22'b0000000000000000000100: n670 = snd_enable;
      22'b0000000000000000000010: n670 = snd_enable;
      22'b0000000000000000000001: n670 = snd_enable;
      default: n670 = snd_enable;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n671 = sq1_swper;
      22'b0100000000000000000000: n671 = n516;
      22'b0010000000000000000000: n671 = sq1_swper;
      22'b0001000000000000000000: n671 = sq1_swper;
      22'b0000100000000000000000: n671 = sq1_swper;
      22'b0000010000000000000000: n671 = sq1_swper;
      22'b0000001000000000000000: n671 = sq1_swper;
      22'b0000000100000000000000: n671 = sq1_swper;
      22'b0000000010000000000000: n671 = sq1_swper;
      22'b0000000001000000000000: n671 = sq1_swper;
      22'b0000000000100000000000: n671 = sq1_swper;
      22'b0000000000010000000000: n671 = sq1_swper;
      22'b0000000000001000000000: n671 = sq1_swper;
      22'b0000000000000100000000: n671 = sq1_swper;
      22'b0000000000000010000000: n671 = sq1_swper;
      22'b0000000000000001000000: n671 = sq1_swper;
      22'b0000000000000000100000: n671 = sq1_swper;
      22'b0000000000000000010000: n671 = sq1_swper;
      22'b0000000000000000001000: n671 = sq1_swper;
      22'b0000000000000000000100: n671 = sq1_swper;
      22'b0000000000000000000010: n671 = sq1_swper;
      22'b0000000000000000000001: n671 = n365;
      default: n671 = sq1_swper;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n672 = sq1_swdir;
      22'b0100000000000000000000: n672 = n518;
      22'b0010000000000000000000: n672 = sq1_swdir;
      22'b0001000000000000000000: n672 = sq1_swdir;
      22'b0000100000000000000000: n672 = sq1_swdir;
      22'b0000010000000000000000: n672 = sq1_swdir;
      22'b0000001000000000000000: n672 = sq1_swdir;
      22'b0000000100000000000000: n672 = sq1_swdir;
      22'b0000000010000000000000: n672 = sq1_swdir;
      22'b0000000001000000000000: n672 = sq1_swdir;
      22'b0000000000100000000000: n672 = sq1_swdir;
      22'b0000000000010000000000: n672 = sq1_swdir;
      22'b0000000000001000000000: n672 = sq1_swdir;
      22'b0000000000000100000000: n672 = sq1_swdir;
      22'b0000000000000010000000: n672 = sq1_swdir;
      22'b0000000000000001000000: n672 = sq1_swdir;
      22'b0000000000000000100000: n672 = sq1_swdir;
      22'b0000000000000000010000: n672 = sq1_swdir;
      22'b0000000000000000001000: n672 = sq1_swdir;
      22'b0000000000000000000100: n672 = sq1_swdir;
      22'b0000000000000000000010: n672 = sq1_swdir;
      22'b0000000000000000000001: n672 = n371;
      default: n672 = sq1_swdir;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n674 = 1'b0;
      22'b0100000000000000000000: n674 = 1'b0;
      22'b0010000000000000000000: n674 = 1'b0;
      22'b0001000000000000000000: n674 = 1'b0;
      22'b0000100000000000000000: n674 = 1'b0;
      22'b0000010000000000000000: n674 = 1'b0;
      22'b0000001000000000000000: n674 = 1'b0;
      22'b0000000100000000000000: n674 = 1'b0;
      22'b0000000010000000000000: n674 = 1'b0;
      22'b0000000001000000000000: n674 = 1'b0;
      22'b0000000000100000000000: n674 = 1'b0;
      22'b0000000000010000000000: n674 = 1'b0;
      22'b0000000000001000000000: n674 = 1'b0;
      22'b0000000000000100000000: n674 = 1'b0;
      22'b0000000000000010000000: n674 = 1'b0;
      22'b0000000000000001000000: n674 = 1'b0;
      22'b0000000000000000100000: n674 = 1'b0;
      22'b0000000000000000010000: n674 = 1'b0;
      22'b0000000000000000001000: n674 = 1'b0;
      22'b0000000000000000000100: n674 = 1'b0;
      22'b0000000000000000000010: n674 = 1'b0;
      22'b0000000000000000000001: n674 = n370;
      default: n674 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n675 = sq1_swshift;
      22'b0100000000000000000000: n675 = n520;
      22'b0010000000000000000000: n675 = sq1_swshift;
      22'b0001000000000000000000: n675 = sq1_swshift;
      22'b0000100000000000000000: n675 = sq1_swshift;
      22'b0000010000000000000000: n675 = sq1_swshift;
      22'b0000001000000000000000: n675 = sq1_swshift;
      22'b0000000100000000000000: n675 = sq1_swshift;
      22'b0000000010000000000000: n675 = sq1_swshift;
      22'b0000000001000000000000: n675 = sq1_swshift;
      22'b0000000000100000000000: n675 = sq1_swshift;
      22'b0000000000010000000000: n675 = sq1_swshift;
      22'b0000000000001000000000: n675 = sq1_swshift;
      22'b0000000000000100000000: n675 = sq1_swshift;
      22'b0000000000000010000000: n675 = sq1_swshift;
      22'b0000000000000001000000: n675 = sq1_swshift;
      22'b0000000000000000100000: n675 = sq1_swshift;
      22'b0000000000000000010000: n675 = sq1_swshift;
      22'b0000000000000000001000: n675 = sq1_swshift;
      22'b0000000000000000000100: n675 = sq1_swshift;
      22'b0000000000000000000010: n675 = sq1_swshift;
      22'b0000000000000000000001: n675 = n372;
      default: n675 = sq1_swshift;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n676 = sq1_duty;
      22'b0100000000000000000000: n676 = n522;
      22'b0010000000000000000000: n676 = sq1_duty;
      22'b0001000000000000000000: n676 = sq1_duty;
      22'b0000100000000000000000: n676 = sq1_duty;
      22'b0000010000000000000000: n676 = sq1_duty;
      22'b0000001000000000000000: n676 = sq1_duty;
      22'b0000000100000000000000: n676 = sq1_duty;
      22'b0000000010000000000000: n676 = sq1_duty;
      22'b0000000001000000000000: n676 = sq1_duty;
      22'b0000000000100000000000: n676 = sq1_duty;
      22'b0000000000010000000000: n676 = sq1_duty;
      22'b0000000000001000000000: n676 = sq1_duty;
      22'b0000000000000100000000: n676 = sq1_duty;
      22'b0000000000000010000000: n676 = sq1_duty;
      22'b0000000000000001000000: n676 = sq1_duty;
      22'b0000000000000000100000: n676 = sq1_duty;
      22'b0000000000000000010000: n676 = sq1_duty;
      22'b0000000000000000001000: n676 = sq1_duty;
      22'b0000000000000000000100: n676 = sq1_duty;
      22'b0000000000000000000010: n676 = n376;
      22'b0000000000000000000001: n676 = sq1_duty;
      default: n676 = sq1_duty;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n677 = sq1_slen;
      22'b0100000000000000000000: n677 = n508;
      22'b0010000000000000000000: n677 = sq1_slen;
      22'b0001000000000000000000: n677 = sq1_slen;
      22'b0000100000000000000000: n677 = sq1_slen;
      22'b0000010000000000000000: n677 = sq1_slen;
      22'b0000001000000000000000: n677 = sq1_slen;
      22'b0000000100000000000000: n677 = sq1_slen;
      22'b0000000010000000000000: n677 = sq1_slen;
      22'b0000000001000000000000: n677 = sq1_slen;
      22'b0000000000100000000000: n677 = sq1_slen;
      22'b0000000000010000000000: n677 = sq1_slen;
      22'b0000000000001000000000: n677 = sq1_slen;
      22'b0000000000000100000000: n677 = sq1_slen;
      22'b0000000000000010000000: n677 = sq1_slen;
      22'b0000000000000001000000: n677 = sq1_slen;
      22'b0000000000000000100000: n677 = sq1_slen;
      22'b0000000000000000010000: n677 = sq1_slen;
      22'b0000000000000000001000: n677 = sq1_slen;
      22'b0000000000000000000100: n677 = sq1_slen;
      22'b0000000000000000000010: n677 = n380;
      22'b0000000000000000000001: n677 = sq1_slen;
      default: n677 = sq1_slen;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n678 = sq1_svol;
      22'b0100000000000000000000: n678 = n525;
      22'b0010000000000000000000: n678 = sq1_svol;
      22'b0001000000000000000000: n678 = sq1_svol;
      22'b0000100000000000000000: n678 = sq1_svol;
      22'b0000010000000000000000: n678 = sq1_svol;
      22'b0000001000000000000000: n678 = sq1_svol;
      22'b0000000100000000000000: n678 = sq1_svol;
      22'b0000000010000000000000: n678 = sq1_svol;
      22'b0000000001000000000000: n678 = sq1_svol;
      22'b0000000000100000000000: n678 = sq1_svol;
      22'b0000000000010000000000: n678 = sq1_svol;
      22'b0000000000001000000000: n678 = sq1_svol;
      22'b0000000000000100000000: n678 = sq1_svol;
      22'b0000000000000010000000: n678 = sq1_svol;
      22'b0000000000000001000000: n678 = sq1_svol;
      22'b0000000000000000100000: n678 = sq1_svol;
      22'b0000000000000000010000: n678 = sq1_svol;
      22'b0000000000000000001000: n678 = sq1_svol;
      22'b0000000000000000000100: n678 = n383;
      22'b0000000000000000000010: n678 = sq1_svol;
      22'b0000000000000000000001: n678 = sq1_svol;
      default: n678 = sq1_svol;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n679 = sq1_envsgn;
      22'b0100000000000000000000: n679 = n527;
      22'b0010000000000000000000: n679 = sq1_envsgn;
      22'b0001000000000000000000: n679 = sq1_envsgn;
      22'b0000100000000000000000: n679 = sq1_envsgn;
      22'b0000010000000000000000: n679 = sq1_envsgn;
      22'b0000001000000000000000: n679 = sq1_envsgn;
      22'b0000000100000000000000: n679 = sq1_envsgn;
      22'b0000000010000000000000: n679 = sq1_envsgn;
      22'b0000000001000000000000: n679 = sq1_envsgn;
      22'b0000000000100000000000: n679 = sq1_envsgn;
      22'b0000000000010000000000: n679 = sq1_envsgn;
      22'b0000000000001000000000: n679 = sq1_envsgn;
      22'b0000000000000100000000: n679 = sq1_envsgn;
      22'b0000000000000010000000: n679 = sq1_envsgn;
      22'b0000000000000001000000: n679 = sq1_envsgn;
      22'b0000000000000000100000: n679 = sq1_envsgn;
      22'b0000000000000000010000: n679 = sq1_envsgn;
      22'b0000000000000000001000: n679 = sq1_envsgn;
      22'b0000000000000000000100: n679 = n384;
      22'b0000000000000000000010: n679 = sq1_envsgn;
      22'b0000000000000000000001: n679 = sq1_envsgn;
      default: n679 = sq1_envsgn;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n680 = sq1_envsgn_old;
      22'b0100000000000000000000: n680 = sq1_envsgn_old;
      22'b0010000000000000000000: n680 = sq1_envsgn_old;
      22'b0001000000000000000000: n680 = sq1_envsgn_old;
      22'b0000100000000000000000: n680 = sq1_envsgn_old;
      22'b0000010000000000000000: n680 = sq1_envsgn_old;
      22'b0000001000000000000000: n680 = sq1_envsgn_old;
      22'b0000000100000000000000: n680 = sq1_envsgn_old;
      22'b0000000010000000000000: n680 = sq1_envsgn_old;
      22'b0000000001000000000000: n680 = sq1_envsgn_old;
      22'b0000000000100000000000: n680 = sq1_envsgn_old;
      22'b0000000000010000000000: n680 = sq1_envsgn_old;
      22'b0000000000001000000000: n680 = sq1_envsgn_old;
      22'b0000000000000100000000: n680 = sq1_envsgn_old;
      22'b0000000000000010000000: n680 = sq1_envsgn_old;
      22'b0000000000000001000000: n680 = sq1_envsgn_old;
      22'b0000000000000000100000: n680 = sq1_envsgn_old;
      22'b0000000000000000010000: n680 = sq1_envsgn_old;
      22'b0000000000000000001000: n680 = sq1_envsgn_old;
      22'b0000000000000000000100: n680 = sq1_envsgn;
      22'b0000000000000000000010: n680 = sq1_envsgn_old;
      22'b0000000000000000000001: n680 = sq1_envsgn_old;
      default: n680 = sq1_envsgn_old;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n681 = sq1_envper;
      22'b0100000000000000000000: n681 = n529;
      22'b0010000000000000000000: n681 = sq1_envper;
      22'b0001000000000000000000: n681 = sq1_envper;
      22'b0000100000000000000000: n681 = sq1_envper;
      22'b0000010000000000000000: n681 = sq1_envper;
      22'b0000001000000000000000: n681 = sq1_envper;
      22'b0000000100000000000000: n681 = sq1_envper;
      22'b0000000010000000000000: n681 = sq1_envper;
      22'b0000000001000000000000: n681 = sq1_envper;
      22'b0000000000100000000000: n681 = sq1_envper;
      22'b0000000000010000000000: n681 = sq1_envper;
      22'b0000000000001000000000: n681 = sq1_envper;
      22'b0000000000000100000000: n681 = sq1_envper;
      22'b0000000000000010000000: n681 = sq1_envper;
      22'b0000000000000001000000: n681 = sq1_envper;
      22'b0000000000000000100000: n681 = sq1_envper;
      22'b0000000000000000010000: n681 = sq1_envper;
      22'b0000000000000000001000: n681 = sq1_envper;
      22'b0000000000000000000100: n681 = n385;
      22'b0000000000000000000010: n681 = sq1_envper;
      22'b0000000000000000000001: n681 = sq1_envper;
      default: n681 = sq1_envper;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n682 = sq1_envper_old;
      22'b0100000000000000000000: n682 = sq1_envper_old;
      22'b0010000000000000000000: n682 = sq1_envper_old;
      22'b0001000000000000000000: n682 = sq1_envper_old;
      22'b0000100000000000000000: n682 = sq1_envper_old;
      22'b0000010000000000000000: n682 = sq1_envper_old;
      22'b0000001000000000000000: n682 = sq1_envper_old;
      22'b0000000100000000000000: n682 = sq1_envper_old;
      22'b0000000010000000000000: n682 = sq1_envper_old;
      22'b0000000001000000000000: n682 = sq1_envper_old;
      22'b0000000000100000000000: n682 = sq1_envper_old;
      22'b0000000000010000000000: n682 = sq1_envper_old;
      22'b0000000000001000000000: n682 = sq1_envper_old;
      22'b0000000000000100000000: n682 = sq1_envper_old;
      22'b0000000000000010000000: n682 = sq1_envper_old;
      22'b0000000000000001000000: n682 = sq1_envper_old;
      22'b0000000000000000100000: n682 = sq1_envper_old;
      22'b0000000000000000010000: n682 = sq1_envper_old;
      22'b0000000000000000001000: n682 = sq1_envper_old;
      22'b0000000000000000000100: n682 = sq1_envper;
      22'b0000000000000000000010: n682 = sq1_envper_old;
      22'b0000000000000000000001: n682 = sq1_envper_old;
      default: n682 = sq1_envper_old;
    endcase
  assign n683 = n531[7:0]; // extract
  assign n684 = n340[7:0]; // extract
  always @*
    case (n669)
      22'b1000000000000000000000: n685 = n684;
      22'b0100000000000000000000: n685 = n683;
      22'b0010000000000000000000: n685 = n684;
      22'b0001000000000000000000: n685 = n684;
      22'b0000100000000000000000: n685 = n684;
      22'b0000010000000000000000: n685 = n684;
      22'b0000001000000000000000: n685 = n684;
      22'b0000000100000000000000: n685 = n684;
      22'b0000000010000000000000: n685 = n684;
      22'b0000000001000000000000: n685 = n684;
      22'b0000000000100000000000: n685 = n684;
      22'b0000000000010000000000: n685 = n684;
      22'b0000000000001000000000: n685 = n684;
      22'b0000000000000100000000: n685 = n684;
      22'b0000000000000010000000: n685 = n684;
      22'b0000000000000001000000: n685 = n684;
      22'b0000000000000000100000: n685 = n684;
      22'b0000000000000000010000: n685 = n684;
      22'b0000000000000000001000: n685 = s1_writedata;
      22'b0000000000000000000100: n685 = n684;
      22'b0000000000000000000010: n685 = n684;
      22'b0000000000000000000001: n685 = n684;
      default: n685 = n684;
    endcase
  assign n686 = n531[10:8]; // extract
  assign n687 = n340[10:8]; // extract
  always @*
    case (n669)
      22'b1000000000000000000000: n688 = n687;
      22'b0100000000000000000000: n688 = n686;
      22'b0010000000000000000000: n688 = n687;
      22'b0001000000000000000000: n688 = n687;
      22'b0000100000000000000000: n688 = n687;
      22'b0000010000000000000000: n688 = n687;
      22'b0000001000000000000000: n688 = n687;
      22'b0000000100000000000000: n688 = n687;
      22'b0000000010000000000000: n688 = n687;
      22'b0000000001000000000000: n688 = n687;
      22'b0000000000100000000000: n688 = n687;
      22'b0000000000010000000000: n688 = n687;
      22'b0000000000001000000000: n688 = n687;
      22'b0000000000000100000000: n688 = n687;
      22'b0000000000000010000000: n688 = n687;
      22'b0000000000000001000000: n688 = n687;
      22'b0000000000000000100000: n688 = n687;
      22'b0000000000000000010000: n688 = n404;
      22'b0000000000000000001000: n688 = n687;
      22'b0000000000000000000100: n688 = n687;
      22'b0000000000000000000010: n688 = n687;
      22'b0000000000000000000001: n688 = n687;
      default: n688 = n687;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n689 = n309;
      22'b0100000000000000000000: n689 = n533;
      22'b0010000000000000000000: n689 = n309;
      22'b0001000000000000000000: n689 = n309;
      22'b0000100000000000000000: n689 = n309;
      22'b0000010000000000000000: n689 = n309;
      22'b0000001000000000000000: n689 = n309;
      22'b0000000100000000000000: n689 = n309;
      22'b0000000010000000000000: n689 = n309;
      22'b0000000001000000000000: n689 = n309;
      22'b0000000000100000000000: n689 = n309;
      22'b0000000000010000000000: n689 = n309;
      22'b0000000000001000000000: n689 = n309;
      22'b0000000000000100000000: n689 = n309;
      22'b0000000000000010000000: n689 = n309;
      22'b0000000000000001000000: n689 = n309;
      22'b0000000000000000100000: n689 = n309;
      22'b0000000000000000010000: n689 = n390;
      22'b0000000000000000001000: n689 = n309;
      22'b0000000000000000000100: n689 = n309;
      22'b0000000000000000000010: n689 = n309;
      22'b0000000000000000000001: n689 = n309;
      default: n689 = n309;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n690 = sq1_lenchk;
      22'b0100000000000000000000: n690 = n535;
      22'b0010000000000000000000: n690 = sq1_lenchk;
      22'b0001000000000000000000: n690 = sq1_lenchk;
      22'b0000100000000000000000: n690 = sq1_lenchk;
      22'b0000010000000000000000: n690 = sq1_lenchk;
      22'b0000001000000000000000: n690 = sq1_lenchk;
      22'b0000000100000000000000: n690 = sq1_lenchk;
      22'b0000000010000000000000: n690 = sq1_lenchk;
      22'b0000000001000000000000: n690 = sq1_lenchk;
      22'b0000000000100000000000: n690 = sq1_lenchk;
      22'b0000000000010000000000: n690 = sq1_lenchk;
      22'b0000000000001000000000: n690 = sq1_lenchk;
      22'b0000000000000100000000: n690 = sq1_lenchk;
      22'b0000000000000010000000: n690 = sq1_lenchk;
      22'b0000000000000001000000: n690 = sq1_lenchk;
      22'b0000000000000000100000: n690 = sq1_lenchk;
      22'b0000000000000000010000: n690 = n403;
      22'b0000000000000000001000: n690 = sq1_lenchk;
      22'b0000000000000000000100: n690 = sq1_lenchk;
      22'b0000000000000000000010: n690 = sq1_lenchk;
      22'b0000000000000000000001: n690 = sq1_lenchk;
      default: n690 = sq1_lenchk;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n693 = 1'b0;
      22'b0100000000000000000000: n693 = 1'b0;
      22'b0010000000000000000000: n693 = 1'b0;
      22'b0001000000000000000000: n693 = 1'b0;
      22'b0000100000000000000000: n693 = 1'b0;
      22'b0000010000000000000000: n693 = 1'b0;
      22'b0000001000000000000000: n693 = 1'b0;
      22'b0000000100000000000000: n693 = 1'b0;
      22'b0000000010000000000000: n693 = 1'b0;
      22'b0000000001000000000000: n693 = 1'b0;
      22'b0000000000100000000000: n693 = 1'b0;
      22'b0000000000010000000000: n693 = 1'b0;
      22'b0000000000001000000000: n693 = 1'b0;
      22'b0000000000000100000000: n693 = 1'b0;
      22'b0000000000000010000000: n693 = 1'b0;
      22'b0000000000000001000000: n693 = 1'b0;
      22'b0000000000000000100000: n693 = 1'b0;
      22'b0000000000000000010000: n693 = 1'b0;
      22'b0000000000000000001000: n693 = 1'b0;
      22'b0000000000000000000100: n693 = 1'b1;
      22'b0000000000000000000010: n693 = 1'b0;
      22'b0000000000000000000001: n693 = 1'b0;
      default: n693 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n696 = 1'b0;
      22'b0100000000000000000000: n696 = 1'b0;
      22'b0010000000000000000000: n696 = 1'b0;
      22'b0001000000000000000000: n696 = 1'b0;
      22'b0000100000000000000000: n696 = 1'b0;
      22'b0000010000000000000000: n696 = 1'b0;
      22'b0000001000000000000000: n696 = 1'b0;
      22'b0000000100000000000000: n696 = 1'b0;
      22'b0000000010000000000000: n696 = 1'b0;
      22'b0000000001000000000000: n696 = 1'b0;
      22'b0000000000100000000000: n696 = 1'b0;
      22'b0000000000010000000000: n696 = 1'b0;
      22'b0000000000001000000000: n696 = 1'b0;
      22'b0000000000000100000000: n696 = 1'b0;
      22'b0000000000000010000000: n696 = 1'b0;
      22'b0000000000000001000000: n696 = 1'b0;
      22'b0000000000000000100000: n696 = 1'b0;
      22'b0000000000000000010000: n696 = 1'b0;
      22'b0000000000000000001000: n696 = 1'b0;
      22'b0000000000000000000100: n696 = 1'b0;
      22'b0000000000000000000010: n696 = 1'b1;
      22'b0000000000000000000001: n696 = 1'b0;
      default: n696 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n698 = 1'b0;
      22'b0100000000000000000000: n698 = 1'b0;
      22'b0010000000000000000000: n698 = 1'b0;
      22'b0001000000000000000000: n698 = 1'b0;
      22'b0000100000000000000000: n698 = 1'b0;
      22'b0000010000000000000000: n698 = 1'b0;
      22'b0000001000000000000000: n698 = 1'b0;
      22'b0000000100000000000000: n698 = 1'b0;
      22'b0000000010000000000000: n698 = 1'b0;
      22'b0000000001000000000000: n698 = 1'b0;
      22'b0000000000100000000000: n698 = 1'b0;
      22'b0000000000010000000000: n698 = 1'b0;
      22'b0000000000001000000000: n698 = 1'b0;
      22'b0000000000000100000000: n698 = 1'b0;
      22'b0000000000000010000000: n698 = 1'b0;
      22'b0000000000000001000000: n698 = 1'b0;
      22'b0000000000000000100000: n698 = 1'b0;
      22'b0000000000000000010000: n698 = n402;
      22'b0000000000000000001000: n698 = 1'b0;
      22'b0000000000000000000100: n698 = 1'b0;
      22'b0000000000000000000010: n698 = 1'b0;
      22'b0000000000000000000001: n698 = 1'b0;
      default: n698 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n699 = sq2_duty;
      22'b0100000000000000000000: n699 = n537;
      22'b0010000000000000000000: n699 = sq2_duty;
      22'b0001000000000000000000: n699 = sq2_duty;
      22'b0000100000000000000000: n699 = sq2_duty;
      22'b0000010000000000000000: n699 = sq2_duty;
      22'b0000001000000000000000: n699 = sq2_duty;
      22'b0000000100000000000000: n699 = sq2_duty;
      22'b0000000010000000000000: n699 = sq2_duty;
      22'b0000000001000000000000: n699 = sq2_duty;
      22'b0000000000100000000000: n699 = sq2_duty;
      22'b0000000000010000000000: n699 = sq2_duty;
      22'b0000000000001000000000: n699 = sq2_duty;
      22'b0000000000000100000000: n699 = sq2_duty;
      22'b0000000000000010000000: n699 = sq2_duty;
      22'b0000000000000001000000: n699 = sq2_duty;
      22'b0000000000000000100000: n699 = n408;
      22'b0000000000000000010000: n699 = sq2_duty;
      22'b0000000000000000001000: n699 = sq2_duty;
      22'b0000000000000000000100: n699 = sq2_duty;
      22'b0000000000000000000010: n699 = sq2_duty;
      22'b0000000000000000000001: n699 = sq2_duty;
      default: n699 = sq2_duty;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n700 = sq2_slen;
      22'b0100000000000000000000: n700 = n510;
      22'b0010000000000000000000: n700 = sq2_slen;
      22'b0001000000000000000000: n700 = sq2_slen;
      22'b0000100000000000000000: n700 = sq2_slen;
      22'b0000010000000000000000: n700 = sq2_slen;
      22'b0000001000000000000000: n700 = sq2_slen;
      22'b0000000100000000000000: n700 = sq2_slen;
      22'b0000000010000000000000: n700 = sq2_slen;
      22'b0000000001000000000000: n700 = sq2_slen;
      22'b0000000000100000000000: n700 = sq2_slen;
      22'b0000000000010000000000: n700 = sq2_slen;
      22'b0000000000001000000000: n700 = sq2_slen;
      22'b0000000000000100000000: n700 = sq2_slen;
      22'b0000000000000010000000: n700 = sq2_slen;
      22'b0000000000000001000000: n700 = sq2_slen;
      22'b0000000000000000100000: n700 = n412;
      22'b0000000000000000010000: n700 = sq2_slen;
      22'b0000000000000000001000: n700 = sq2_slen;
      22'b0000000000000000000100: n700 = sq2_slen;
      22'b0000000000000000000010: n700 = sq2_slen;
      22'b0000000000000000000001: n700 = sq2_slen;
      default: n700 = sq2_slen;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n701 = sq2_svol;
      22'b0100000000000000000000: n701 = n540;
      22'b0010000000000000000000: n701 = sq2_svol;
      22'b0001000000000000000000: n701 = sq2_svol;
      22'b0000100000000000000000: n701 = sq2_svol;
      22'b0000010000000000000000: n701 = sq2_svol;
      22'b0000001000000000000000: n701 = sq2_svol;
      22'b0000000100000000000000: n701 = sq2_svol;
      22'b0000000010000000000000: n701 = sq2_svol;
      22'b0000000001000000000000: n701 = sq2_svol;
      22'b0000000000100000000000: n701 = sq2_svol;
      22'b0000000000010000000000: n701 = sq2_svol;
      22'b0000000000001000000000: n701 = sq2_svol;
      22'b0000000000000100000000: n701 = sq2_svol;
      22'b0000000000000010000000: n701 = sq2_svol;
      22'b0000000000000001000000: n701 = n415;
      22'b0000000000000000100000: n701 = sq2_svol;
      22'b0000000000000000010000: n701 = sq2_svol;
      22'b0000000000000000001000: n701 = sq2_svol;
      22'b0000000000000000000100: n701 = sq2_svol;
      22'b0000000000000000000010: n701 = sq2_svol;
      22'b0000000000000000000001: n701 = sq2_svol;
      default: n701 = sq2_svol;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n704 = 1'b0;
      22'b0100000000000000000000: n704 = 1'b0;
      22'b0010000000000000000000: n704 = 1'b0;
      22'b0001000000000000000000: n704 = 1'b0;
      22'b0000100000000000000000: n704 = 1'b0;
      22'b0000010000000000000000: n704 = 1'b0;
      22'b0000001000000000000000: n704 = 1'b0;
      22'b0000000100000000000000: n704 = 1'b0;
      22'b0000000010000000000000: n704 = 1'b0;
      22'b0000000001000000000000: n704 = 1'b0;
      22'b0000000000100000000000: n704 = 1'b0;
      22'b0000000000010000000000: n704 = 1'b0;
      22'b0000000000001000000000: n704 = 1'b0;
      22'b0000000000000100000000: n704 = 1'b0;
      22'b0000000000000010000000: n704 = 1'b0;
      22'b0000000000000001000000: n704 = 1'b1;
      22'b0000000000000000100000: n704 = 1'b0;
      22'b0000000000000000010000: n704 = 1'b0;
      22'b0000000000000000001000: n704 = 1'b0;
      22'b0000000000000000000100: n704 = 1'b0;
      22'b0000000000000000000010: n704 = 1'b0;
      22'b0000000000000000000001: n704 = 1'b0;
      default: n704 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n707 = 1'b0;
      22'b0100000000000000000000: n707 = 1'b0;
      22'b0010000000000000000000: n707 = 1'b0;
      22'b0001000000000000000000: n707 = 1'b0;
      22'b0000100000000000000000: n707 = 1'b0;
      22'b0000010000000000000000: n707 = 1'b0;
      22'b0000001000000000000000: n707 = 1'b0;
      22'b0000000100000000000000: n707 = 1'b0;
      22'b0000000010000000000000: n707 = 1'b0;
      22'b0000000001000000000000: n707 = 1'b0;
      22'b0000000000100000000000: n707 = 1'b0;
      22'b0000000000010000000000: n707 = 1'b0;
      22'b0000000000001000000000: n707 = 1'b0;
      22'b0000000000000100000000: n707 = 1'b0;
      22'b0000000000000010000000: n707 = 1'b0;
      22'b0000000000000001000000: n707 = 1'b0;
      22'b0000000000000000100000: n707 = 1'b1;
      22'b0000000000000000010000: n707 = 1'b0;
      22'b0000000000000000001000: n707 = 1'b0;
      22'b0000000000000000000100: n707 = 1'b0;
      22'b0000000000000000000010: n707 = 1'b0;
      22'b0000000000000000000001: n707 = 1'b0;
      default: n707 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n709 = 1'b0;
      22'b0100000000000000000000: n709 = 1'b0;
      22'b0010000000000000000000: n709 = 1'b0;
      22'b0001000000000000000000: n709 = 1'b0;
      22'b0000100000000000000000: n709 = 1'b0;
      22'b0000010000000000000000: n709 = 1'b0;
      22'b0000001000000000000000: n709 = 1'b0;
      22'b0000000100000000000000: n709 = 1'b0;
      22'b0000000010000000000000: n709 = 1'b0;
      22'b0000000001000000000000: n709 = 1'b0;
      22'b0000000000100000000000: n709 = 1'b0;
      22'b0000000000010000000000: n709 = 1'b0;
      22'b0000000000001000000000: n709 = 1'b0;
      22'b0000000000000100000000: n709 = n434;
      22'b0000000000000010000000: n709 = 1'b0;
      22'b0000000000000001000000: n709 = 1'b0;
      22'b0000000000000000100000: n709 = 1'b0;
      22'b0000000000000000010000: n709 = 1'b0;
      22'b0000000000000000001000: n709 = 1'b0;
      22'b0000000000000000000100: n709 = 1'b0;
      22'b0000000000000000000010: n709 = 1'b0;
      22'b0000000000000000000001: n709 = 1'b0;
      default: n709 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n710 = sq2_envsgn;
      22'b0100000000000000000000: n710 = n542;
      22'b0010000000000000000000: n710 = sq2_envsgn;
      22'b0001000000000000000000: n710 = sq2_envsgn;
      22'b0000100000000000000000: n710 = sq2_envsgn;
      22'b0000010000000000000000: n710 = sq2_envsgn;
      22'b0000001000000000000000: n710 = sq2_envsgn;
      22'b0000000100000000000000: n710 = sq2_envsgn;
      22'b0000000010000000000000: n710 = sq2_envsgn;
      22'b0000000001000000000000: n710 = sq2_envsgn;
      22'b0000000000100000000000: n710 = sq2_envsgn;
      22'b0000000000010000000000: n710 = sq2_envsgn;
      22'b0000000000001000000000: n710 = sq2_envsgn;
      22'b0000000000000100000000: n710 = sq2_envsgn;
      22'b0000000000000010000000: n710 = sq2_envsgn;
      22'b0000000000000001000000: n710 = n416;
      22'b0000000000000000100000: n710 = sq2_envsgn;
      22'b0000000000000000010000: n710 = sq2_envsgn;
      22'b0000000000000000001000: n710 = sq2_envsgn;
      22'b0000000000000000000100: n710 = sq2_envsgn;
      22'b0000000000000000000010: n710 = sq2_envsgn;
      22'b0000000000000000000001: n710 = sq2_envsgn;
      default: n710 = sq2_envsgn;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n711 = sq2_envper;
      22'b0100000000000000000000: n711 = n544;
      22'b0010000000000000000000: n711 = sq2_envper;
      22'b0001000000000000000000: n711 = sq2_envper;
      22'b0000100000000000000000: n711 = sq2_envper;
      22'b0000010000000000000000: n711 = sq2_envper;
      22'b0000001000000000000000: n711 = sq2_envper;
      22'b0000000100000000000000: n711 = sq2_envper;
      22'b0000000010000000000000: n711 = sq2_envper;
      22'b0000000001000000000000: n711 = sq2_envper;
      22'b0000000000100000000000: n711 = sq2_envper;
      22'b0000000000010000000000: n711 = sq2_envper;
      22'b0000000000001000000000: n711 = sq2_envper;
      22'b0000000000000100000000: n711 = sq2_envper;
      22'b0000000000000010000000: n711 = sq2_envper;
      22'b0000000000000001000000: n711 = n417;
      22'b0000000000000000100000: n711 = sq2_envper;
      22'b0000000000000000010000: n711 = sq2_envper;
      22'b0000000000000000001000: n711 = sq2_envper;
      22'b0000000000000000000100: n711 = sq2_envper;
      22'b0000000000000000000010: n711 = sq2_envper;
      22'b0000000000000000000001: n711 = sq2_envper;
      default: n711 = sq2_envper;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n712 = sq2_envsgn_old;
      22'b0100000000000000000000: n712 = sq2_envsgn_old;
      22'b0010000000000000000000: n712 = sq2_envsgn_old;
      22'b0001000000000000000000: n712 = sq2_envsgn_old;
      22'b0000100000000000000000: n712 = sq2_envsgn_old;
      22'b0000010000000000000000: n712 = sq2_envsgn_old;
      22'b0000001000000000000000: n712 = sq2_envsgn_old;
      22'b0000000100000000000000: n712 = sq2_envsgn_old;
      22'b0000000010000000000000: n712 = sq2_envsgn_old;
      22'b0000000001000000000000: n712 = sq2_envsgn_old;
      22'b0000000000100000000000: n712 = sq2_envsgn_old;
      22'b0000000000010000000000: n712 = sq2_envsgn_old;
      22'b0000000000001000000000: n712 = sq2_envsgn_old;
      22'b0000000000000100000000: n712 = sq2_envsgn_old;
      22'b0000000000000010000000: n712 = sq2_envsgn_old;
      22'b0000000000000001000000: n712 = sq2_envsgn;
      22'b0000000000000000100000: n712 = sq2_envsgn_old;
      22'b0000000000000000010000: n712 = sq2_envsgn_old;
      22'b0000000000000000001000: n712 = sq2_envsgn_old;
      22'b0000000000000000000100: n712 = sq2_envsgn_old;
      22'b0000000000000000000010: n712 = sq2_envsgn_old;
      22'b0000000000000000000001: n712 = sq2_envsgn_old;
      default: n712 = sq2_envsgn_old;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n713 = sq2_envper_old;
      22'b0100000000000000000000: n713 = sq2_envper_old;
      22'b0010000000000000000000: n713 = sq2_envper_old;
      22'b0001000000000000000000: n713 = sq2_envper_old;
      22'b0000100000000000000000: n713 = sq2_envper_old;
      22'b0000010000000000000000: n713 = sq2_envper_old;
      22'b0000001000000000000000: n713 = sq2_envper_old;
      22'b0000000100000000000000: n713 = sq2_envper_old;
      22'b0000000010000000000000: n713 = sq2_envper_old;
      22'b0000000001000000000000: n713 = sq2_envper_old;
      22'b0000000000100000000000: n713 = sq2_envper_old;
      22'b0000000000010000000000: n713 = sq2_envper_old;
      22'b0000000000001000000000: n713 = sq2_envper_old;
      22'b0000000000000100000000: n713 = sq2_envper_old;
      22'b0000000000000010000000: n713 = sq2_envper_old;
      22'b0000000000000001000000: n713 = sq2_envper;
      22'b0000000000000000100000: n713 = sq2_envper_old;
      22'b0000000000000000010000: n713 = sq2_envper_old;
      22'b0000000000000000001000: n713 = sq2_envper_old;
      22'b0000000000000000000100: n713 = sq2_envper_old;
      22'b0000000000000000000010: n713 = sq2_envper_old;
      22'b0000000000000000000001: n713 = sq2_envper_old;
      default: n713 = sq2_envper_old;
    endcase
  assign n714 = n546[7:0]; // extract
  assign n715 = sq2_freq[7:0]; // extract
  always @*
    case (n669)
      22'b1000000000000000000000: n716 = n715;
      22'b0100000000000000000000: n716 = n714;
      22'b0010000000000000000000: n716 = n715;
      22'b0001000000000000000000: n716 = n715;
      22'b0000100000000000000000: n716 = n715;
      22'b0000010000000000000000: n716 = n715;
      22'b0000001000000000000000: n716 = n715;
      22'b0000000100000000000000: n716 = n715;
      22'b0000000010000000000000: n716 = n715;
      22'b0000000001000000000000: n716 = n715;
      22'b0000000000100000000000: n716 = n715;
      22'b0000000000010000000000: n716 = n715;
      22'b0000000000001000000000: n716 = n715;
      22'b0000000000000100000000: n716 = n715;
      22'b0000000000000010000000: n716 = s1_writedata;
      22'b0000000000000001000000: n716 = n715;
      22'b0000000000000000100000: n716 = n715;
      22'b0000000000000000010000: n716 = n715;
      22'b0000000000000000001000: n716 = n715;
      22'b0000000000000000000100: n716 = n715;
      22'b0000000000000000000010: n716 = n715;
      22'b0000000000000000000001: n716 = n715;
      default: n716 = n715;
    endcase
  assign n717 = n546[10:8]; // extract
  assign n718 = sq2_freq[10:8]; // extract
  always @*
    case (n669)
      22'b1000000000000000000000: n719 = n718;
      22'b0100000000000000000000: n719 = n717;
      22'b0010000000000000000000: n719 = n718;
      22'b0001000000000000000000: n719 = n718;
      22'b0000100000000000000000: n719 = n718;
      22'b0000010000000000000000: n719 = n718;
      22'b0000001000000000000000: n719 = n718;
      22'b0000000100000000000000: n719 = n718;
      22'b0000000010000000000000: n719 = n718;
      22'b0000000001000000000000: n719 = n718;
      22'b0000000000100000000000: n719 = n718;
      22'b0000000000010000000000: n719 = n718;
      22'b0000000000001000000000: n719 = n718;
      22'b0000000000000100000000: n719 = n436;
      22'b0000000000000010000000: n719 = n718;
      22'b0000000000000001000000: n719 = n718;
      22'b0000000000000000100000: n719 = n718;
      22'b0000000000000000010000: n719 = n718;
      22'b0000000000000000001000: n719 = n718;
      22'b0000000000000000000100: n719 = n718;
      22'b0000000000000000000010: n719 = n718;
      22'b0000000000000000000001: n719 = n718;
      default: n719 = n718;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n720 = n316;
      22'b0100000000000000000000: n720 = n548;
      22'b0010000000000000000000: n720 = n316;
      22'b0001000000000000000000: n720 = n316;
      22'b0000100000000000000000: n720 = n316;
      22'b0000010000000000000000: n720 = n316;
      22'b0000001000000000000000: n720 = n316;
      22'b0000000100000000000000: n720 = n316;
      22'b0000000010000000000000: n720 = n316;
      22'b0000000001000000000000: n720 = n316;
      22'b0000000000100000000000: n720 = n316;
      22'b0000000000010000000000: n720 = n316;
      22'b0000000000001000000000: n720 = n316;
      22'b0000000000000100000000: n720 = n422;
      22'b0000000000000010000000: n720 = n316;
      22'b0000000000000001000000: n720 = n316;
      22'b0000000000000000100000: n720 = n316;
      22'b0000000000000000010000: n720 = n316;
      22'b0000000000000000001000: n720 = n316;
      22'b0000000000000000000100: n720 = n316;
      22'b0000000000000000000010: n720 = n316;
      22'b0000000000000000000001: n720 = n316;
      default: n720 = n316;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n721 = sq2_lenchk;
      22'b0100000000000000000000: n721 = n550;
      22'b0010000000000000000000: n721 = sq2_lenchk;
      22'b0001000000000000000000: n721 = sq2_lenchk;
      22'b0000100000000000000000: n721 = sq2_lenchk;
      22'b0000010000000000000000: n721 = sq2_lenchk;
      22'b0000001000000000000000: n721 = sq2_lenchk;
      22'b0000000100000000000000: n721 = sq2_lenchk;
      22'b0000000010000000000000: n721 = sq2_lenchk;
      22'b0000000001000000000000: n721 = sq2_lenchk;
      22'b0000000000100000000000: n721 = sq2_lenchk;
      22'b0000000000010000000000: n721 = sq2_lenchk;
      22'b0000000000001000000000: n721 = sq2_lenchk;
      22'b0000000000000100000000: n721 = n435;
      22'b0000000000000010000000: n721 = sq2_lenchk;
      22'b0000000000000001000000: n721 = sq2_lenchk;
      22'b0000000000000000100000: n721 = sq2_lenchk;
      22'b0000000000000000010000: n721 = sq2_lenchk;
      22'b0000000000000000001000: n721 = sq2_lenchk;
      22'b0000000000000000000100: n721 = sq2_lenchk;
      22'b0000000000000000000010: n721 = sq2_lenchk;
      22'b0000000000000000000001: n721 = sq2_lenchk;
      default: n721 = sq2_lenchk;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n722 = wav_enable;
      22'b0100000000000000000000: n722 = n552;
      22'b0010000000000000000000: n722 = wav_enable;
      22'b0001000000000000000000: n722 = wav_enable;
      22'b0000100000000000000000: n722 = wav_enable;
      22'b0000010000000000000000: n722 = wav_enable;
      22'b0000001000000000000000: n722 = wav_enable;
      22'b0000000100000000000000: n722 = wav_enable;
      22'b0000000010000000000000: n722 = wav_enable;
      22'b0000000001000000000000: n722 = wav_enable;
      22'b0000000000100000000000: n722 = wav_enable;
      22'b0000000000010000000000: n722 = wav_enable;
      22'b0000000000001000000000: n722 = n439;
      22'b0000000000000100000000: n722 = wav_enable;
      22'b0000000000000010000000: n722 = wav_enable;
      22'b0000000000000001000000: n722 = wav_enable;
      22'b0000000000000000100000: n722 = wav_enable;
      22'b0000000000000000010000: n722 = wav_enable;
      22'b0000000000000000001000: n722 = wav_enable;
      22'b0000000000000000000100: n722 = wav_enable;
      22'b0000000000000000000010: n722 = wav_enable;
      22'b0000000000000000000001: n722 = wav_enable;
      default: n722 = wav_enable;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n723 = wav_slen;
      22'b0100000000000000000000: n723 = n512;
      22'b0010000000000000000000: n723 = wav_slen;
      22'b0001000000000000000000: n723 = wav_slen;
      22'b0000100000000000000000: n723 = wav_slen;
      22'b0000010000000000000000: n723 = wav_slen;
      22'b0000001000000000000000: n723 = wav_slen;
      22'b0000000100000000000000: n723 = wav_slen;
      22'b0000000010000000000000: n723 = wav_slen;
      22'b0000000001000000000000: n723 = wav_slen;
      22'b0000000000100000000000: n723 = wav_slen;
      22'b0000000000010000000000: n723 = n444;
      22'b0000000000001000000000: n723 = wav_slen;
      22'b0000000000000100000000: n723 = wav_slen;
      22'b0000000000000010000000: n723 = wav_slen;
      22'b0000000000000001000000: n723 = wav_slen;
      22'b0000000000000000100000: n723 = wav_slen;
      22'b0000000000000000010000: n723 = wav_slen;
      22'b0000000000000000001000: n723 = wav_slen;
      22'b0000000000000000000100: n723 = wav_slen;
      22'b0000000000000000000010: n723 = wav_slen;
      22'b0000000000000000000001: n723 = wav_slen;
      default: n723 = wav_slen;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n726 = 1'b0;
      22'b0100000000000000000000: n726 = 1'b0;
      22'b0010000000000000000000: n726 = 1'b0;
      22'b0001000000000000000000: n726 = 1'b0;
      22'b0000100000000000000000: n726 = 1'b0;
      22'b0000010000000000000000: n726 = 1'b0;
      22'b0000001000000000000000: n726 = 1'b0;
      22'b0000000100000000000000: n726 = 1'b0;
      22'b0000000010000000000000: n726 = 1'b0;
      22'b0000000001000000000000: n726 = 1'b0;
      22'b0000000000100000000000: n726 = 1'b0;
      22'b0000000000010000000000: n726 = 1'b1;
      22'b0000000000001000000000: n726 = 1'b0;
      22'b0000000000000100000000: n726 = 1'b0;
      22'b0000000000000010000000: n726 = 1'b0;
      22'b0000000000000001000000: n726 = 1'b0;
      22'b0000000000000000100000: n726 = 1'b0;
      22'b0000000000000000010000: n726 = 1'b0;
      22'b0000000000000000001000: n726 = 1'b0;
      22'b0000000000000000000100: n726 = 1'b0;
      22'b0000000000000000000010: n726 = 1'b0;
      22'b0000000000000000000001: n726 = 1'b0;
      default: n726 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n728 = 1'b0;
      22'b0100000000000000000000: n728 = 1'b0;
      22'b0010000000000000000000: n728 = 1'b0;
      22'b0001000000000000000000: n728 = 1'b0;
      22'b0000100000000000000000: n728 = 1'b0;
      22'b0000010000000000000000: n728 = 1'b0;
      22'b0000001000000000000000: n728 = 1'b0;
      22'b0000000100000000000000: n728 = 1'b0;
      22'b0000000010000000000000: n728 = n462;
      22'b0000000001000000000000: n728 = 1'b0;
      22'b0000000000100000000000: n728 = 1'b0;
      22'b0000000000010000000000: n728 = 1'b0;
      22'b0000000000001000000000: n728 = 1'b0;
      22'b0000000000000100000000: n728 = 1'b0;
      22'b0000000000000010000000: n728 = 1'b0;
      22'b0000000000000001000000: n728 = 1'b0;
      22'b0000000000000000100000: n728 = 1'b0;
      22'b0000000000000000010000: n728 = 1'b0;
      22'b0000000000000000001000: n728 = 1'b0;
      22'b0000000000000000000100: n728 = 1'b0;
      22'b0000000000000000000010: n728 = 1'b0;
      22'b0000000000000000000001: n728 = 1'b0;
      default: n728 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n729 = wav_volsh;
      22'b0100000000000000000000: n729 = n555;
      22'b0010000000000000000000: n729 = wav_volsh;
      22'b0001000000000000000000: n729 = wav_volsh;
      22'b0000100000000000000000: n729 = wav_volsh;
      22'b0000010000000000000000: n729 = wav_volsh;
      22'b0000001000000000000000: n729 = wav_volsh;
      22'b0000000100000000000000: n729 = wav_volsh;
      22'b0000000010000000000000: n729 = wav_volsh;
      22'b0000000001000000000000: n729 = wav_volsh;
      22'b0000000000100000000000: n729 = n447;
      22'b0000000000010000000000: n729 = wav_volsh;
      22'b0000000000001000000000: n729 = wav_volsh;
      22'b0000000000000100000000: n729 = wav_volsh;
      22'b0000000000000010000000: n729 = wav_volsh;
      22'b0000000000000001000000: n729 = wav_volsh;
      22'b0000000000000000100000: n729 = wav_volsh;
      22'b0000000000000000010000: n729 = wav_volsh;
      22'b0000000000000000001000: n729 = wav_volsh;
      22'b0000000000000000000100: n729 = wav_volsh;
      22'b0000000000000000000010: n729 = wav_volsh;
      22'b0000000000000000000001: n729 = wav_volsh;
      default: n729 = wav_volsh;
    endcase
  assign n730 = n557[7:0]; // extract
  assign n731 = wav_freq[7:0]; // extract
  always @*
    case (n669)
      22'b1000000000000000000000: n732 = n731;
      22'b0100000000000000000000: n732 = n730;
      22'b0010000000000000000000: n732 = n731;
      22'b0001000000000000000000: n732 = n731;
      22'b0000100000000000000000: n732 = n731;
      22'b0000010000000000000000: n732 = n731;
      22'b0000001000000000000000: n732 = n731;
      22'b0000000100000000000000: n732 = n731;
      22'b0000000010000000000000: n732 = n731;
      22'b0000000001000000000000: n732 = s1_writedata;
      22'b0000000000100000000000: n732 = n731;
      22'b0000000000010000000000: n732 = n731;
      22'b0000000000001000000000: n732 = n731;
      22'b0000000000000100000000: n732 = n731;
      22'b0000000000000010000000: n732 = n731;
      22'b0000000000000001000000: n732 = n731;
      22'b0000000000000000100000: n732 = n731;
      22'b0000000000000000010000: n732 = n731;
      22'b0000000000000000001000: n732 = n731;
      22'b0000000000000000000100: n732 = n731;
      22'b0000000000000000000010: n732 = n731;
      22'b0000000000000000000001: n732 = n731;
      default: n732 = n731;
    endcase
  assign n733 = n557[10:8]; // extract
  assign n734 = wav_freq[10:8]; // extract
  always @*
    case (n669)
      22'b1000000000000000000000: n735 = n734;
      22'b0100000000000000000000: n735 = n733;
      22'b0010000000000000000000: n735 = n734;
      22'b0001000000000000000000: n735 = n734;
      22'b0000100000000000000000: n735 = n734;
      22'b0000010000000000000000: n735 = n734;
      22'b0000001000000000000000: n735 = n734;
      22'b0000000100000000000000: n735 = n734;
      22'b0000000010000000000000: n735 = n464;
      22'b0000000001000000000000: n735 = n734;
      22'b0000000000100000000000: n735 = n734;
      22'b0000000000010000000000: n735 = n734;
      22'b0000000000001000000000: n735 = n734;
      22'b0000000000000100000000: n735 = n734;
      22'b0000000000000010000000: n735 = n734;
      22'b0000000000000001000000: n735 = n734;
      22'b0000000000000000100000: n735 = n734;
      22'b0000000000000000010000: n735 = n734;
      22'b0000000000000000001000: n735 = n734;
      22'b0000000000000000000100: n735 = n734;
      22'b0000000000000000000010: n735 = n734;
      22'b0000000000000000000001: n735 = n734;
      default: n735 = n734;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n736 = n323;
      22'b0100000000000000000000: n736 = n559;
      22'b0010000000000000000000: n736 = n323;
      22'b0001000000000000000000: n736 = n323;
      22'b0000100000000000000000: n736 = n323;
      22'b0000010000000000000000: n736 = n323;
      22'b0000001000000000000000: n736 = n323;
      22'b0000000100000000000000: n736 = n323;
      22'b0000000010000000000000: n736 = n452;
      22'b0000000001000000000000: n736 = n323;
      22'b0000000000100000000000: n736 = n323;
      22'b0000000000010000000000: n736 = n323;
      22'b0000000000001000000000: n736 = n323;
      22'b0000000000000100000000: n736 = n323;
      22'b0000000000000010000000: n736 = n323;
      22'b0000000000000001000000: n736 = n323;
      22'b0000000000000000100000: n736 = n323;
      22'b0000000000000000010000: n736 = n323;
      22'b0000000000000000001000: n736 = n323;
      22'b0000000000000000000100: n736 = n323;
      22'b0000000000000000000010: n736 = n323;
      22'b0000000000000000000001: n736 = n323;
      default: n736 = n323;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n737 = wav_lenchk;
      22'b0100000000000000000000: n737 = n561;
      22'b0010000000000000000000: n737 = wav_lenchk;
      22'b0001000000000000000000: n737 = wav_lenchk;
      22'b0000100000000000000000: n737 = wav_lenchk;
      22'b0000010000000000000000: n737 = wav_lenchk;
      22'b0000001000000000000000: n737 = wav_lenchk;
      22'b0000000100000000000000: n737 = wav_lenchk;
      22'b0000000010000000000000: n737 = n463;
      22'b0000000001000000000000: n737 = wav_lenchk;
      22'b0000000000100000000000: n737 = wav_lenchk;
      22'b0000000000010000000000: n737 = wav_lenchk;
      22'b0000000000001000000000: n737 = wav_lenchk;
      22'b0000000000000100000000: n737 = wav_lenchk;
      22'b0000000000000010000000: n737 = wav_lenchk;
      22'b0000000000000001000000: n737 = wav_lenchk;
      22'b0000000000000000100000: n737 = wav_lenchk;
      22'b0000000000000000010000: n737 = wav_lenchk;
      22'b0000000000000000001000: n737 = wav_lenchk;
      22'b0000000000000000000100: n737 = wav_lenchk;
      22'b0000000000000000000010: n737 = wav_lenchk;
      22'b0000000000000000000001: n737 = wav_lenchk;
      default: n737 = wav_lenchk;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n738 = n620;
      22'b0100000000000000000000: n738 = wav_ram;
      22'b0010000000000000000000: n738 = wav_ram;
      22'b0001000000000000000000: n738 = wav_ram;
      22'b0000100000000000000000: n738 = wav_ram;
      22'b0000010000000000000000: n738 = wav_ram;
      22'b0000001000000000000000: n738 = wav_ram;
      22'b0000000100000000000000: n738 = wav_ram;
      22'b0000000010000000000000: n738 = wav_ram;
      22'b0000000001000000000000: n738 = wav_ram;
      22'b0000000000100000000000: n738 = wav_ram;
      22'b0000000000010000000000: n738 = wav_ram;
      22'b0000000000001000000000: n738 = wav_ram;
      22'b0000000000000100000000: n738 = wav_ram;
      22'b0000000000000010000000: n738 = wav_ram;
      22'b0000000000000001000000: n738 = wav_ram;
      22'b0000000000000000100000: n738 = wav_ram;
      22'b0000000000000000010000: n738 = wav_ram;
      22'b0000000000000000001000: n738 = wav_ram;
      22'b0000000000000000000100: n738 = wav_ram;
      22'b0000000000000000000010: n738 = wav_ram;
      22'b0000000000000000000001: n738 = wav_ram;
      default: n738 = wav_ram;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n739 = noi_slen;
      22'b0100000000000000000000: n739 = n514;
      22'b0010000000000000000000: n739 = noi_slen;
      22'b0001000000000000000000: n739 = noi_slen;
      22'b0000100000000000000000: n739 = noi_slen;
      22'b0000010000000000000000: n739 = noi_slen;
      22'b0000001000000000000000: n739 = noi_slen;
      22'b0000000100000000000000: n739 = n470;
      22'b0000000010000000000000: n739 = noi_slen;
      22'b0000000001000000000000: n739 = noi_slen;
      22'b0000000000100000000000: n739 = noi_slen;
      22'b0000000000010000000000: n739 = noi_slen;
      22'b0000000000001000000000: n739 = noi_slen;
      22'b0000000000000100000000: n739 = noi_slen;
      22'b0000000000000010000000: n739 = noi_slen;
      22'b0000000000000001000000: n739 = noi_slen;
      22'b0000000000000000100000: n739 = noi_slen;
      22'b0000000000000000010000: n739 = noi_slen;
      22'b0000000000000000001000: n739 = noi_slen;
      22'b0000000000000000000100: n739 = noi_slen;
      22'b0000000000000000000010: n739 = noi_slen;
      22'b0000000000000000000001: n739 = noi_slen;
      default: n739 = noi_slen;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n742 = 1'b0;
      22'b0100000000000000000000: n742 = 1'b0;
      22'b0010000000000000000000: n742 = 1'b0;
      22'b0001000000000000000000: n742 = 1'b0;
      22'b0000100000000000000000: n742 = 1'b0;
      22'b0000010000000000000000: n742 = 1'b0;
      22'b0000001000000000000000: n742 = 1'b0;
      22'b0000000100000000000000: n742 = 1'b1;
      22'b0000000010000000000000: n742 = 1'b0;
      22'b0000000001000000000000: n742 = 1'b0;
      22'b0000000000100000000000: n742 = 1'b0;
      22'b0000000000010000000000: n742 = 1'b0;
      22'b0000000000001000000000: n742 = 1'b0;
      22'b0000000000000100000000: n742 = 1'b0;
      22'b0000000000000010000000: n742 = 1'b0;
      22'b0000000000000001000000: n742 = 1'b0;
      22'b0000000000000000100000: n742 = 1'b0;
      22'b0000000000000000010000: n742 = 1'b0;
      22'b0000000000000000001000: n742 = 1'b0;
      22'b0000000000000000000100: n742 = 1'b0;
      22'b0000000000000000000010: n742 = 1'b0;
      22'b0000000000000000000001: n742 = 1'b0;
      default: n742 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n744 = 1'b0;
      22'b0100000000000000000000: n744 = 1'b0;
      22'b0010000000000000000000: n744 = 1'b0;
      22'b0001000000000000000000: n744 = 1'b0;
      22'b0000100000000000000000: n744 = n496;
      22'b0000010000000000000000: n744 = 1'b0;
      22'b0000001000000000000000: n744 = 1'b0;
      22'b0000000100000000000000: n744 = 1'b0;
      22'b0000000010000000000000: n744 = 1'b0;
      22'b0000000001000000000000: n744 = 1'b0;
      22'b0000000000100000000000: n744 = 1'b0;
      22'b0000000000010000000000: n744 = 1'b0;
      22'b0000000000001000000000: n744 = 1'b0;
      22'b0000000000000100000000: n744 = 1'b0;
      22'b0000000000000010000000: n744 = 1'b0;
      22'b0000000000000001000000: n744 = 1'b0;
      22'b0000000000000000100000: n744 = 1'b0;
      22'b0000000000000000010000: n744 = 1'b0;
      22'b0000000000000000001000: n744 = 1'b0;
      22'b0000000000000000000100: n744 = 1'b0;
      22'b0000000000000000000010: n744 = 1'b0;
      22'b0000000000000000000001: n744 = 1'b0;
      default: n744 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n745 = noi_svol;
      22'b0100000000000000000000: n745 = n564;
      22'b0010000000000000000000: n745 = noi_svol;
      22'b0001000000000000000000: n745 = noi_svol;
      22'b0000100000000000000000: n745 = noi_svol;
      22'b0000010000000000000000: n745 = noi_svol;
      22'b0000001000000000000000: n745 = n473;
      22'b0000000100000000000000: n745 = noi_svol;
      22'b0000000010000000000000: n745 = noi_svol;
      22'b0000000001000000000000: n745 = noi_svol;
      22'b0000000000100000000000: n745 = noi_svol;
      22'b0000000000010000000000: n745 = noi_svol;
      22'b0000000000001000000000: n745 = noi_svol;
      22'b0000000000000100000000: n745 = noi_svol;
      22'b0000000000000010000000: n745 = noi_svol;
      22'b0000000000000001000000: n745 = noi_svol;
      22'b0000000000000000100000: n745 = noi_svol;
      22'b0000000000000000010000: n745 = noi_svol;
      22'b0000000000000000001000: n745 = noi_svol;
      22'b0000000000000000000100: n745 = noi_svol;
      22'b0000000000000000000010: n745 = noi_svol;
      22'b0000000000000000000001: n745 = noi_svol;
      default: n745 = noi_svol;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n748 = 1'b0;
      22'b0100000000000000000000: n748 = 1'b0;
      22'b0010000000000000000000: n748 = 1'b0;
      22'b0001000000000000000000: n748 = 1'b0;
      22'b0000100000000000000000: n748 = 1'b0;
      22'b0000010000000000000000: n748 = 1'b0;
      22'b0000001000000000000000: n748 = 1'b1;
      22'b0000000100000000000000: n748 = 1'b0;
      22'b0000000010000000000000: n748 = 1'b0;
      22'b0000000001000000000000: n748 = 1'b0;
      22'b0000000000100000000000: n748 = 1'b0;
      22'b0000000000010000000000: n748 = 1'b0;
      22'b0000000000001000000000: n748 = 1'b0;
      22'b0000000000000100000000: n748 = 1'b0;
      22'b0000000000000010000000: n748 = 1'b0;
      22'b0000000000000001000000: n748 = 1'b0;
      22'b0000000000000000100000: n748 = 1'b0;
      22'b0000000000000000010000: n748 = 1'b0;
      22'b0000000000000000001000: n748 = 1'b0;
      22'b0000000000000000000100: n748 = 1'b0;
      22'b0000000000000000000010: n748 = 1'b0;
      22'b0000000000000000000001: n748 = 1'b0;
      default: n748 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n749 = noi_envsgn;
      22'b0100000000000000000000: n749 = n566;
      22'b0010000000000000000000: n749 = noi_envsgn;
      22'b0001000000000000000000: n749 = noi_envsgn;
      22'b0000100000000000000000: n749 = noi_envsgn;
      22'b0000010000000000000000: n749 = noi_envsgn;
      22'b0000001000000000000000: n749 = n474;
      22'b0000000100000000000000: n749 = noi_envsgn;
      22'b0000000010000000000000: n749 = noi_envsgn;
      22'b0000000001000000000000: n749 = noi_envsgn;
      22'b0000000000100000000000: n749 = noi_envsgn;
      22'b0000000000010000000000: n749 = noi_envsgn;
      22'b0000000000001000000000: n749 = noi_envsgn;
      22'b0000000000000100000000: n749 = noi_envsgn;
      22'b0000000000000010000000: n749 = noi_envsgn;
      22'b0000000000000001000000: n749 = noi_envsgn;
      22'b0000000000000000100000: n749 = noi_envsgn;
      22'b0000000000000000010000: n749 = noi_envsgn;
      22'b0000000000000000001000: n749 = noi_envsgn;
      22'b0000000000000000000100: n749 = noi_envsgn;
      22'b0000000000000000000010: n749 = noi_envsgn;
      22'b0000000000000000000001: n749 = noi_envsgn;
      default: n749 = noi_envsgn;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n750 = noi_envper;
      22'b0100000000000000000000: n750 = n568;
      22'b0010000000000000000000: n750 = noi_envper;
      22'b0001000000000000000000: n750 = noi_envper;
      22'b0000100000000000000000: n750 = noi_envper;
      22'b0000010000000000000000: n750 = noi_envper;
      22'b0000001000000000000000: n750 = n475;
      22'b0000000100000000000000: n750 = noi_envper;
      22'b0000000010000000000000: n750 = noi_envper;
      22'b0000000001000000000000: n750 = noi_envper;
      22'b0000000000100000000000: n750 = noi_envper;
      22'b0000000000010000000000: n750 = noi_envper;
      22'b0000000000001000000000: n750 = noi_envper;
      22'b0000000000000100000000: n750 = noi_envper;
      22'b0000000000000010000000: n750 = noi_envper;
      22'b0000000000000001000000: n750 = noi_envper;
      22'b0000000000000000100000: n750 = noi_envper;
      22'b0000000000000000010000: n750 = noi_envper;
      22'b0000000000000000001000: n750 = noi_envper;
      22'b0000000000000000000100: n750 = noi_envper;
      22'b0000000000000000000010: n750 = noi_envper;
      22'b0000000000000000000001: n750 = noi_envper;
      default: n750 = noi_envper;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n751 = noi_envsgn_old;
      22'b0100000000000000000000: n751 = noi_envsgn_old;
      22'b0010000000000000000000: n751 = noi_envsgn_old;
      22'b0001000000000000000000: n751 = noi_envsgn_old;
      22'b0000100000000000000000: n751 = noi_envsgn_old;
      22'b0000010000000000000000: n751 = noi_envsgn_old;
      22'b0000001000000000000000: n751 = noi_envsgn;
      22'b0000000100000000000000: n751 = noi_envsgn_old;
      22'b0000000010000000000000: n751 = noi_envsgn_old;
      22'b0000000001000000000000: n751 = noi_envsgn_old;
      22'b0000000000100000000000: n751 = noi_envsgn_old;
      22'b0000000000010000000000: n751 = noi_envsgn_old;
      22'b0000000000001000000000: n751 = noi_envsgn_old;
      22'b0000000000000100000000: n751 = noi_envsgn_old;
      22'b0000000000000010000000: n751 = noi_envsgn_old;
      22'b0000000000000001000000: n751 = noi_envsgn_old;
      22'b0000000000000000100000: n751 = noi_envsgn_old;
      22'b0000000000000000010000: n751 = noi_envsgn_old;
      22'b0000000000000000001000: n751 = noi_envsgn_old;
      22'b0000000000000000000100: n751 = noi_envsgn_old;
      22'b0000000000000000000010: n751 = noi_envsgn_old;
      22'b0000000000000000000001: n751 = noi_envsgn_old;
      default: n751 = noi_envsgn_old;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n752 = noi_envper_old;
      22'b0100000000000000000000: n752 = noi_envper_old;
      22'b0010000000000000000000: n752 = noi_envper_old;
      22'b0001000000000000000000: n752 = noi_envper_old;
      22'b0000100000000000000000: n752 = noi_envper_old;
      22'b0000010000000000000000: n752 = noi_envper_old;
      22'b0000001000000000000000: n752 = noi_envper;
      22'b0000000100000000000000: n752 = noi_envper_old;
      22'b0000000010000000000000: n752 = noi_envper_old;
      22'b0000000001000000000000: n752 = noi_envper_old;
      22'b0000000000100000000000: n752 = noi_envper_old;
      22'b0000000000010000000000: n752 = noi_envper_old;
      22'b0000000000001000000000: n752 = noi_envper_old;
      22'b0000000000000100000000: n752 = noi_envper_old;
      22'b0000000000000010000000: n752 = noi_envper_old;
      22'b0000000000000001000000: n752 = noi_envper_old;
      22'b0000000000000000100000: n752 = noi_envper_old;
      22'b0000000000000000010000: n752 = noi_envper_old;
      22'b0000000000000000001000: n752 = noi_envper_old;
      22'b0000000000000000000100: n752 = noi_envper_old;
      22'b0000000000000000000010: n752 = noi_envper_old;
      22'b0000000000000000000001: n752 = noi_envper_old;
      default: n752 = noi_envper_old;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n753 = noi_freqsh;
      22'b0100000000000000000000: n753 = n570;
      22'b0010000000000000000000: n753 = noi_freqsh;
      22'b0001000000000000000000: n753 = noi_freqsh;
      22'b0000100000000000000000: n753 = noi_freqsh;
      22'b0000010000000000000000: n753 = n478;
      22'b0000001000000000000000: n753 = noi_freqsh;
      22'b0000000100000000000000: n753 = noi_freqsh;
      22'b0000000010000000000000: n753 = noi_freqsh;
      22'b0000000001000000000000: n753 = noi_freqsh;
      22'b0000000000100000000000: n753 = noi_freqsh;
      22'b0000000000010000000000: n753 = noi_freqsh;
      22'b0000000000001000000000: n753 = noi_freqsh;
      22'b0000000000000100000000: n753 = noi_freqsh;
      22'b0000000000000010000000: n753 = noi_freqsh;
      22'b0000000000000001000000: n753 = noi_freqsh;
      22'b0000000000000000100000: n753 = noi_freqsh;
      22'b0000000000000000010000: n753 = noi_freqsh;
      22'b0000000000000000001000: n753 = noi_freqsh;
      22'b0000000000000000000100: n753 = noi_freqsh;
      22'b0000000000000000000010: n753 = noi_freqsh;
      22'b0000000000000000000001: n753 = noi_freqsh;
      default: n753 = noi_freqsh;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n756 = 1'b0;
      22'b0100000000000000000000: n756 = 1'b0;
      22'b0010000000000000000000: n756 = 1'b0;
      22'b0001000000000000000000: n756 = 1'b0;
      22'b0000100000000000000000: n756 = 1'b0;
      22'b0000010000000000000000: n756 = 1'b1;
      22'b0000001000000000000000: n756 = 1'b0;
      22'b0000000100000000000000: n756 = 1'b0;
      22'b0000000010000000000000: n756 = 1'b0;
      22'b0000000001000000000000: n756 = 1'b0;
      22'b0000000000100000000000: n756 = 1'b0;
      22'b0000000000010000000000: n756 = 1'b0;
      22'b0000000000001000000000: n756 = 1'b0;
      22'b0000000000000100000000: n756 = 1'b0;
      22'b0000000000000010000000: n756 = 1'b0;
      22'b0000000000000001000000: n756 = 1'b0;
      22'b0000000000000000100000: n756 = 1'b0;
      22'b0000000000000000010000: n756 = 1'b0;
      22'b0000000000000000001000: n756 = 1'b0;
      22'b0000000000000000000100: n756 = 1'b0;
      22'b0000000000000000000010: n756 = 1'b0;
      22'b0000000000000000000001: n756 = 1'b0;
      default: n756 = 1'b0;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n757 = noi_short;
      22'b0100000000000000000000: n757 = n572;
      22'b0010000000000000000000: n757 = noi_short;
      22'b0001000000000000000000: n757 = noi_short;
      22'b0000100000000000000000: n757 = noi_short;
      22'b0000010000000000000000: n757 = n479;
      22'b0000001000000000000000: n757 = noi_short;
      22'b0000000100000000000000: n757 = noi_short;
      22'b0000000010000000000000: n757 = noi_short;
      22'b0000000001000000000000: n757 = noi_short;
      22'b0000000000100000000000: n757 = noi_short;
      22'b0000000000010000000000: n757 = noi_short;
      22'b0000000000001000000000: n757 = noi_short;
      22'b0000000000000100000000: n757 = noi_short;
      22'b0000000000000010000000: n757 = noi_short;
      22'b0000000000000001000000: n757 = noi_short;
      22'b0000000000000000100000: n757 = noi_short;
      22'b0000000000000000010000: n757 = noi_short;
      22'b0000000000000000001000: n757 = noi_short;
      22'b0000000000000000000100: n757 = noi_short;
      22'b0000000000000000000010: n757 = noi_short;
      22'b0000000000000000000001: n757 = noi_short;
      default: n757 = noi_short;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n758 = noi_div;
      22'b0100000000000000000000: n758 = n574;
      22'b0010000000000000000000: n758 = noi_div;
      22'b0001000000000000000000: n758 = noi_div;
      22'b0000100000000000000000: n758 = noi_div;
      22'b0000010000000000000000: n758 = n480;
      22'b0000001000000000000000: n758 = noi_div;
      22'b0000000100000000000000: n758 = noi_div;
      22'b0000000010000000000000: n758 = noi_div;
      22'b0000000001000000000000: n758 = noi_div;
      22'b0000000000100000000000: n758 = noi_div;
      22'b0000000000010000000000: n758 = noi_div;
      22'b0000000000001000000000: n758 = noi_div;
      22'b0000000000000100000000: n758 = noi_div;
      22'b0000000000000010000000: n758 = noi_div;
      22'b0000000000000001000000: n758 = noi_div;
      22'b0000000000000000100000: n758 = noi_div;
      22'b0000000000000000010000: n758 = noi_div;
      22'b0000000000000000001000: n758 = noi_div;
      22'b0000000000000000000100: n758 = noi_div;
      22'b0000000000000000000010: n758 = noi_div;
      22'b0000000000000000000001: n758 = noi_div;
      default: n758 = noi_div;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n759 = n330;
      22'b0100000000000000000000: n759 = n576;
      22'b0010000000000000000000: n759 = n330;
      22'b0001000000000000000000: n759 = n330;
      22'b0000100000000000000000: n759 = n483;
      22'b0000010000000000000000: n759 = n330;
      22'b0000001000000000000000: n759 = n330;
      22'b0000000100000000000000: n759 = n330;
      22'b0000000010000000000000: n759 = n330;
      22'b0000000001000000000000: n759 = n330;
      22'b0000000000100000000000: n759 = n330;
      22'b0000000000010000000000: n759 = n330;
      22'b0000000000001000000000: n759 = n330;
      22'b0000000000000100000000: n759 = n330;
      22'b0000000000000010000000: n759 = n330;
      22'b0000000000000001000000: n759 = n330;
      22'b0000000000000000100000: n759 = n330;
      22'b0000000000000000010000: n759 = n330;
      22'b0000000000000000001000: n759 = n330;
      22'b0000000000000000000100: n759 = n330;
      22'b0000000000000000000010: n759 = n330;
      22'b0000000000000000000001: n759 = n330;
      default: n759 = n330;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n760 = noi_lenchk;
      22'b0100000000000000000000: n760 = n578;
      22'b0010000000000000000000: n760 = noi_lenchk;
      22'b0001000000000000000000: n760 = noi_lenchk;
      22'b0000100000000000000000: n760 = n497;
      22'b0000010000000000000000: n760 = noi_lenchk;
      22'b0000001000000000000000: n760 = noi_lenchk;
      22'b0000000100000000000000: n760 = noi_lenchk;
      22'b0000000010000000000000: n760 = noi_lenchk;
      22'b0000000001000000000000: n760 = noi_lenchk;
      22'b0000000000100000000000: n760 = noi_lenchk;
      22'b0000000000010000000000: n760 = noi_lenchk;
      22'b0000000000001000000000: n760 = noi_lenchk;
      22'b0000000000000100000000: n760 = noi_lenchk;
      22'b0000000000000010000000: n760 = noi_lenchk;
      22'b0000000000000001000000: n760 = noi_lenchk;
      22'b0000000000000000100000: n760 = noi_lenchk;
      22'b0000000000000000010000: n760 = noi_lenchk;
      22'b0000000000000000001000: n760 = noi_lenchk;
      22'b0000000000000000000100: n760 = noi_lenchk;
      22'b0000000000000000000010: n760 = noi_lenchk;
      22'b0000000000000000000001: n760 = noi_lenchk;
      default: n760 = noi_lenchk;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n761 = ch_map;
      22'b0100000000000000000000: n761 = n580;
      22'b0010000000000000000000: n761 = s1_writedata;
      22'b0001000000000000000000: n761 = ch_map;
      22'b0000100000000000000000: n761 = ch_map;
      22'b0000010000000000000000: n761 = ch_map;
      22'b0000001000000000000000: n761 = ch_map;
      22'b0000000100000000000000: n761 = ch_map;
      22'b0000000010000000000000: n761 = ch_map;
      22'b0000000001000000000000: n761 = ch_map;
      22'b0000000000100000000000: n761 = ch_map;
      22'b0000000000010000000000: n761 = ch_map;
      22'b0000000000001000000000: n761 = ch_map;
      22'b0000000000000100000000: n761 = ch_map;
      22'b0000000000000010000000: n761 = ch_map;
      22'b0000000000000001000000: n761 = ch_map;
      22'b0000000000000000100000: n761 = ch_map;
      22'b0000000000000000010000: n761 = ch_map;
      22'b0000000000000000001000: n761 = ch_map;
      22'b0000000000000000000100: n761 = ch_map;
      22'b0000000000000000000010: n761 = ch_map;
      22'b0000000000000000000001: n761 = ch_map;
      default: n761 = ch_map;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n762 = ch_vol;
      22'b0100000000000000000000: n762 = n582;
      22'b0010000000000000000000: n762 = ch_vol;
      22'b0001000000000000000000: n762 = s1_writedata;
      22'b0000100000000000000000: n762 = ch_vol;
      22'b0000010000000000000000: n762 = ch_vol;
      22'b0000001000000000000000: n762 = ch_vol;
      22'b0000000100000000000000: n762 = ch_vol;
      22'b0000000010000000000000: n762 = ch_vol;
      22'b0000000001000000000000: n762 = ch_vol;
      22'b0000000000100000000000: n762 = ch_vol;
      22'b0000000000010000000000: n762 = ch_vol;
      22'b0000000000001000000000: n762 = ch_vol;
      22'b0000000000000100000000: n762 = ch_vol;
      22'b0000000000000010000000: n762 = ch_vol;
      22'b0000000000000001000000: n762 = ch_vol;
      22'b0000000000000000100000: n762 = ch_vol;
      22'b0000000000000000010000: n762 = ch_vol;
      22'b0000000000000000001000: n762 = ch_vol;
      22'b0000000000000000000100: n762 = ch_vol;
      22'b0000000000000000000010: n762 = ch_vol;
      22'b0000000000000000000001: n762 = ch_vol;
      default: n762 = ch_vol;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n763 = s1_write;
      22'b0100000000000000000000: n763 = n584;
      22'b0010000000000000000000: n763 = s1_write;
      22'b0001000000000000000000: n763 = s1_write;
      22'b0000100000000000000000: n763 = s1_write;
      22'b0000010000000000000000: n763 = s1_write;
      22'b0000001000000000000000: n763 = s1_write;
      22'b0000000100000000000000: n763 = s1_write;
      22'b0000000010000000000000: n763 = s1_write;
      22'b0000000001000000000000: n763 = s1_write;
      22'b0000000000100000000000: n763 = s1_write;
      22'b0000000000010000000000: n763 = s1_write;
      22'b0000000000001000000000: n763 = s1_write;
      22'b0000000000000100000000: n763 = s1_write;
      22'b0000000000000010000000: n763 = s1_write;
      22'b0000000000000001000000: n763 = s1_write;
      22'b0000000000000000100000: n763 = s1_write;
      22'b0000000000000000010000: n763 = s1_write;
      22'b0000000000000000001000: n763 = s1_write;
      22'b0000000000000000000100: n763 = s1_write;
      22'b0000000000000000000010: n763 = s1_write;
      22'b0000000000000000000001: n763 = s1_write;
      default: n763 = s1_write;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n764 = n336;
      22'b0100000000000000000000: n764 = n586;
      22'b0010000000000000000000: n764 = n336;
      22'b0001000000000000000000: n764 = n336;
      22'b0000100000000000000000: n764 = n336;
      22'b0000010000000000000000: n764 = n336;
      22'b0000001000000000000000: n764 = n336;
      22'b0000000100000000000000: n764 = n336;
      22'b0000000010000000000000: n764 = n336;
      22'b0000000001000000000000: n764 = n336;
      22'b0000000000100000000000: n764 = n336;
      22'b0000000000010000000000: n764 = n336;
      22'b0000000000001000000000: n764 = n336;
      22'b0000000000000100000000: n764 = n336;
      22'b0000000000000010000000: n764 = n336;
      22'b0000000000000001000000: n764 = n336;
      22'b0000000000000000100000: n764 = n336;
      22'b0000000000000000010000: n764 = n395;
      22'b0000000000000000001000: n764 = n336;
      22'b0000000000000000000100: n764 = n336;
      22'b0000000000000000000010: n764 = n336;
      22'b0000000000000000000001: n764 = n336;
      default: n764 = n336;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n765 = n337;
      22'b0100000000000000000000: n765 = n588;
      22'b0010000000000000000000: n765 = n337;
      22'b0001000000000000000000: n765 = n337;
      22'b0000100000000000000000: n765 = n337;
      22'b0000010000000000000000: n765 = n337;
      22'b0000001000000000000000: n765 = n337;
      22'b0000000100000000000000: n765 = n337;
      22'b0000000010000000000000: n765 = n337;
      22'b0000000001000000000000: n765 = n337;
      22'b0000000000100000000000: n765 = n337;
      22'b0000000000010000000000: n765 = n337;
      22'b0000000000001000000000: n765 = n337;
      22'b0000000000000100000000: n765 = n427;
      22'b0000000000000010000000: n765 = n337;
      22'b0000000000000001000000: n765 = n337;
      22'b0000000000000000100000: n765 = n337;
      22'b0000000000000000010000: n765 = n337;
      22'b0000000000000000001000: n765 = n337;
      22'b0000000000000000000100: n765 = n337;
      22'b0000000000000000000010: n765 = n337;
      22'b0000000000000000000001: n765 = n337;
      default: n765 = n337;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n766 = n338;
      22'b0100000000000000000000: n766 = n590;
      22'b0010000000000000000000: n766 = n338;
      22'b0001000000000000000000: n766 = n338;
      22'b0000100000000000000000: n766 = n489;
      22'b0000010000000000000000: n766 = n338;
      22'b0000001000000000000000: n766 = n338;
      22'b0000000100000000000000: n766 = n338;
      22'b0000000010000000000000: n766 = n338;
      22'b0000000001000000000000: n766 = n338;
      22'b0000000000100000000000: n766 = n338;
      22'b0000000000010000000000: n766 = n338;
      22'b0000000000001000000000: n766 = n338;
      22'b0000000000000100000000: n766 = n338;
      22'b0000000000000010000000: n766 = n338;
      22'b0000000000000001000000: n766 = n338;
      22'b0000000000000000100000: n766 = n338;
      22'b0000000000000000010000: n766 = n338;
      22'b0000000000000000001000: n766 = n338;
      22'b0000000000000000000100: n766 = n338;
      22'b0000000000000000000010: n766 = n338;
      22'b0000000000000000000001: n766 = n338;
      default: n766 = n338;
    endcase
  always @*
    case (n669)
      22'b1000000000000000000000: n767 = n339;
      22'b0100000000000000000000: n767 = n592;
      22'b0010000000000000000000: n767 = n339;
      22'b0001000000000000000000: n767 = n339;
      22'b0000100000000000000000: n767 = n339;
      22'b0000010000000000000000: n767 = n339;
      22'b0000001000000000000000: n767 = n339;
      22'b0000000100000000000000: n767 = n339;
      22'b0000000010000000000000: n767 = n455;
      22'b0000000001000000000000: n767 = n339;
      22'b0000000000100000000000: n767 = n339;
      22'b0000000000010000000000: n767 = n339;
      22'b0000000000001000000000: n767 = n339;
      22'b0000000000000100000000: n767 = n339;
      22'b0000000000000010000000: n767 = n339;
      22'b0000000000000001000000: n767 = n339;
      22'b0000000000000000100000: n767 = n339;
      22'b0000000000000000010000: n767 = n339;
      22'b0000000000000000001000: n767 = n339;
      22'b0000000000000000000100: n767 = n339;
      22'b0000000000000000000010: n767 = n339;
      22'b0000000000000000000001: n767 = n339;
      default: n767 = n339;
    endcase
  assign n770 = n863 ? n670 : snd_enable;
  assign n771 = n864 ? n671 : sq1_swper;
  assign n772 = n865 ? n672 : sq1_swdir;
  assign n774 = n364 ? n674 : 1'b0;
  assign n776 = n867 ? n675 : sq1_swshift;
  assign n777 = n868 ? n676 : sq1_duty;
  assign n778 = n869 ? n677 : sq1_slen;
  assign n779 = n870 ? n678 : sq1_svol;
  assign n780 = n871 ? n679 : sq1_envsgn;
  assign n781 = n872 ? n680 : sq1_envsgn_old;
  assign n782 = n873 ? n681 : sq1_envper;
  assign n783 = n874 ? n682 : sq1_envper_old;
  assign n784 = {n688, n685};
  assign n785 = n364 ? n784 : n340;
  assign n786 = n364 ? n689 : n309;
  assign n787 = n877 ? n690 : sq1_lenchk;
  assign n789 = n364 ? n693 : 1'b0;
  assign n792 = n364 ? n696 : 1'b0;
  assign n795 = n364 ? n698 : 1'b0;
  assign n797 = n881 ? n699 : sq2_duty;
  assign n798 = n882 ? n700 : sq2_slen;
  assign n799 = n883 ? n701 : sq2_svol;
  assign n801 = n364 ? n704 : 1'b0;
  assign n804 = n364 ? n707 : 1'b0;
  assign n807 = n364 ? n709 : 1'b0;
  assign n809 = n887 ? n710 : sq2_envsgn;
  assign n810 = n888 ? n711 : sq2_envper;
  assign n811 = n889 ? n712 : sq2_envsgn_old;
  assign n812 = n890 ? n713 : sq2_envper_old;
  assign n813 = {n719, n716};
  assign n814 = n891 ? n813 : sq2_freq;
  assign n815 = n364 ? n720 : n316;
  assign n816 = n893 ? n721 : sq2_lenchk;
  assign n817 = n894 ? n722 : wav_enable;
  assign n818 = n895 ? n723 : wav_slen;
  assign n820 = n364 ? n726 : 1'b0;
  assign n823 = n364 ? n728 : 1'b0;
  assign n825 = n898 ? n729 : wav_volsh;
  assign n826 = {n735, n732};
  assign n827 = n899 ? n826 : wav_freq;
  assign n828 = n364 ? n736 : n323;
  assign n829 = n901 ? n737 : wav_lenchk;
  assign n830 = n902 ? n738 : wav_ram;
  assign n831 = n903 ? n739 : noi_slen;
  assign n833 = n364 ? n742 : 1'b0;
  assign n836 = n364 ? n744 : 1'b0;
  assign n838 = n906 ? n745 : noi_svol;
  assign n840 = n364 ? n748 : 1'b0;
  assign n842 = n908 ? n749 : noi_envsgn;
  assign n843 = n909 ? n750 : noi_envper;
  assign n844 = n910 ? n751 : noi_envsgn_old;
  assign n845 = n911 ? n752 : noi_envper_old;
  assign n846 = n912 ? n753 : noi_freqsh;
  assign n848 = n364 ? n756 : 1'b0;
  assign n850 = n914 ? n757 : noi_short;
  assign n851 = n915 ? n758 : noi_div;
  assign n852 = n364 ? n759 : n330;
  assign n853 = n917 ? n760 : noi_lenchk;
  assign n854 = n918 ? n761 : ch_map;
  assign n855 = n919 ? n762 : ch_vol;
  assign n856 = n364 ? n763 : s1_write;
  assign n857 = n364 ? n764 : n336;
  assign n858 = n364 ? n765 : n337;
  assign n859 = n364 ? n766 : n338;
  assign n860 = n364 ? n767 : n339;
  assign n863 = n364 & ce;
  assign n864 = n364 & ce;
  assign n865 = n364 & ce;
  assign n866 = ce ? n774 : sq1_swdir_change;
  assign n867 = n364 & ce;
  assign n868 = n364 & ce;
  assign n869 = n364 & ce;
  assign n870 = n364 & ce;
  assign n871 = n364 & ce;
  assign n872 = n364 & ce;
  assign n873 = n364 & ce;
  assign n874 = n364 & ce;
  assign n875 = ce ? n785 : sq1_freq;
  assign n876 = ce ? n786 : sq1_trigger;
  assign n877 = n364 & ce;
  assign n878 = ce ? n789 : sq1_nr2change;
  assign n879 = ce ? n792 : sq1_lenchange;
  assign n880 = ce ? n795 : sq1_lenquirk;
  assign n881 = n364 & ce;
  assign n882 = n364 & ce;
  assign n883 = n364 & ce;
  assign n884 = ce ? n801 : sq2_nr2change;
  assign n885 = ce ? n804 : sq2_lenchange;
  assign n886 = ce ? n807 : sq2_lenquirk;
  assign n887 = n364 & ce;
  assign n888 = n364 & ce;
  assign n889 = n364 & ce;
  assign n890 = n364 & ce;
  assign n891 = n364 & ce;
  assign n892 = ce ? n815 : sq2_trigger;
  assign n893 = n364 & ce;
  assign n894 = n364 & ce;
  assign n895 = n364 & ce;
  assign n896 = ce ? n820 : wav_lenchange;
  assign n897 = ce ? n823 : wav_lenquirk;
  assign n898 = n364 & ce;
  assign n899 = n364 & ce;
  assign n900 = ce ? n828 : wav_trigger;
  assign n901 = n364 & ce;
  assign n902 = n364 & ce;
  assign n903 = n364 & ce;
  assign n904 = ce ? n833 : noi_lenchange;
  assign n905 = ce ? n836 : noi_lenquirk;
  assign n906 = n364 & ce;
  assign n907 = ce ? n840 : noi_nr2change;
  assign n908 = n364 & ce;
  assign n909 = n364 & ce;
  assign n910 = n364 & ce;
  assign n911 = n364 & ce;
  assign n912 = n364 & ce;
  assign n913 = ce ? n848 : noi_freqchange;
  assign n914 = n364 & ce;
  assign n915 = n364 & ce;
  assign n916 = ce ? n852 : noi_trigger;
  assign n917 = n364 & ce;
  assign n918 = n364 & ce;
  assign n919 = n364 & ce;
  assign n920 = ce ? n856 : s1_write_r;
  assign n921 = ce ? n857 : write_registers_sq1_trigger_cnt;
  assign n922 = ce ? n858 : write_registers_sq2_trigger_cnt;
  assign n923 = ce ? n859 : write_registers_noi_trigger_cnt;
  assign n924 = ce ? n860 : write_registers_wav_trigger_cnt;
  assign n927 = reset ? n303 : n770;
  assign n928 = reset ? n201 : n771;
  assign n929 = reset ? n202 : n772;
  assign n930 = reset ? sq1_swdir_change : n866;
  assign n931 = reset ? n203 : n776;
  assign n932 = reset ? n204 : n777;
  assign n933 = reset ? n205 : n778;
  assign n934 = reset ? n206 : n779;
  assign n935 = reset ? n207 : n780;
  assign n936 = reset ? sq1_envsgn_old : n781;
  assign n937 = reset ? n208 : n782;
  assign n938 = reset ? sq1_envper_old : n783;
  assign n939 = reset ? n209 : n875;
  assign n940 = reset ? n211 : n876;
  assign n941 = reset ? n210 : n787;
  assign n942 = reset ? sq1_nr2change : n878;
  assign n943 = reset ? sq1_lenchange : n879;
  assign n944 = reset ? sq1_lenquirk : n880;
  assign n945 = reset ? n212 : n797;
  assign n946 = reset ? n213 : n798;
  assign n947 = reset ? n214 : n799;
  assign n948 = reset ? sq2_nr2change : n884;
  assign n949 = reset ? sq2_lenchange : n885;
  assign n950 = reset ? sq2_lenquirk : n886;
  assign n951 = reset ? n215 : n809;
  assign n952 = reset ? n216 : n810;
  assign n953 = reset ? sq2_envsgn_old : n811;
  assign n954 = reset ? sq2_envper_old : n812;
  assign n955 = reset ? n217 : n814;
  assign n956 = reset ? n219 : n892;
  assign n957 = reset ? n218 : n816;
  assign n958 = reset ? n220 : n817;
  assign n959 = reset ? wav_slen : n818;
  assign n960 = reset ? wav_lenchange : n896;
  assign n961 = reset ? wav_lenquirk : n897;
  assign n962 = reset ? n221 : n825;
  assign n963 = reset ? n222 : n827;
  assign n964 = reset ? n223 : n900;
  assign n965 = reset ? n224 : n829;
  assign n966 = reset ? n302 : n830;
  assign n967 = reset ? n225 : n831;
  assign n968 = reset ? noi_lenchange : n904;
  assign n969 = reset ? noi_lenquirk : n905;
  assign n970 = reset ? n226 : n838;
  assign n971 = reset ? noi_nr2change : n907;
  assign n972 = reset ? n227 : n842;
  assign n973 = reset ? n228 : n843;
  assign n974 = reset ? noi_envsgn_old : n844;
  assign n975 = reset ? noi_envper_old : n845;
  assign n976 = reset ? n229 : n846;
  assign n977 = reset ? noi_freqchange : n913;
  assign n978 = reset ? n230 : n850;
  assign n979 = reset ? n231 : n851;
  assign n980 = reset ? n232 : n916;
  assign n981 = reset ? n233 : n853;
  assign n982 = reset ? n234 : n854;
  assign n983 = reset ? n235 : n855;
  assign n985 = reset ? 1'b0 : n920;
  assign n987 = reset ? 3'b000 : n921;
  assign n989 = reset ? 3'b000 : n922;
  assign n991 = reset ? 3'b000 : n923;
  assign n993 = reset ? 2'b00 : n924;
  assign n1065 = {1'b1, sq1_swper};
  assign n1066 = {n1065, sq1_swdir};
  assign n1067 = {n1066, sq1_swshift};
  assign n1069 = s1_addr == 7'b0010000;
  assign n1071 = {sq1_duty, 6'b111111};
  assign n1073 = s1_addr == 7'b0010001;
  assign n1074 = {sq1_svol, sq1_envsgn};
  assign n1075 = {n1074, sq1_envper};
  assign n1077 = s1_addr == 7'b0010010;
  assign n1079 = s1_addr == 7'b0010011;
  assign n1081 = {1'b1, sq1_lenchk};
  assign n1083 = {n1081, 6'b111111};
  assign n1085 = s1_addr == 7'b0010100;
  assign n1087 = {sq2_duty, 6'b111111};
  assign n1089 = s1_addr == 7'b0010110;
  assign n1090 = {sq2_svol, sq2_envsgn};
  assign n1091 = {n1090, sq2_envper};
  assign n1093 = s1_addr == 7'b0010111;
  assign n1095 = s1_addr == 7'b0011000;
  assign n1097 = {1'b1, sq2_lenchk};
  assign n1099 = {n1097, 6'b111111};
  assign n1101 = s1_addr == 7'b0011001;
  assign n1103 = {wav_enable, 7'b1111111};
  assign n1105 = s1_addr == 7'b0011010;
  assign n1107 = s1_addr == 7'b0011011;
  assign n1109 = {1'b1, wav_volsh};
  assign n1111 = {n1109, 5'b11111};
  assign n1113 = s1_addr == 7'b0011100;
  assign n1115 = s1_addr == 7'b0011101;
  assign n1117 = {1'b1, wav_lenchk};
  assign n1119 = {n1117, 6'b111111};
  assign n1121 = s1_addr == 7'b0011110;
  assign n1123 = s1_addr == 7'b0100000;
  assign n1124 = {noi_svol, noi_envsgn};
  assign n1125 = {n1124, noi_envper};
  assign n1127 = s1_addr == 7'b0100001;
  assign n1128 = {noi_freqsh, noi_short};
  assign n1129 = {n1128, noi_div};
  assign n1131 = s1_addr == 7'b0100010;
  assign n1133 = {1'b1, noi_lenchk};
  assign n1135 = {n1133, 6'b111111};
  assign n1137 = s1_addr == 7'b0100011;
  assign n1138 = wav_index[4:1]; // extract
  assign n1139 = s1_addr[3:0]; // extract
  assign n1140 = wav_playing ? n1138 : n1139;
  assign n1142 = $unsigned(wav_access) > $unsigned(2'b00);
  assign n1143 = is_gbc | n1142;
  assign n1144 = ~wav_playing;
  assign n1145 = n1143 | n1144;
  assign n1147 = {n1140, 1'b0};
  assign n1150 = 5'b11111 - n1147;
  assign n1153 = {27'b0, n1147};  // uext
  assign n1155 = n1153 + 32'b00000000000000000000000000000001;
  assign n1156 = n1155[4:0];  // trunc
  assign n1158 = 5'b11111 - n1156;
  assign n1161 = {n2921, n2922};
  assign n1163 = n1145 ? n1161 : 8'b11111111;
  assign n1166 = s1_addr == 7'b0110000;
  assign n1168 = s1_addr == 7'b0110001;
  assign n1169 = n1166 | n1168;
  assign n1171 = s1_addr == 7'b0110010;
  assign n1172 = n1169 | n1171;
  assign n1174 = s1_addr == 7'b0110011;
  assign n1175 = n1172 | n1174;
  assign n1177 = s1_addr == 7'b0110100;
  assign n1178 = n1175 | n1177;
  assign n1180 = s1_addr == 7'b0110101;
  assign n1181 = n1178 | n1180;
  assign n1183 = s1_addr == 7'b0110110;
  assign n1184 = n1181 | n1183;
  assign n1186 = s1_addr == 7'b0110111;
  assign n1187 = n1184 | n1186;
  assign n1189 = s1_addr == 7'b0111000;
  assign n1190 = n1187 | n1189;
  assign n1192 = s1_addr == 7'b0111001;
  assign n1193 = n1190 | n1192;
  assign n1195 = s1_addr == 7'b0111010;
  assign n1196 = n1193 | n1195;
  assign n1198 = s1_addr == 7'b0111011;
  assign n1199 = n1196 | n1198;
  assign n1201 = s1_addr == 7'b0111100;
  assign n1202 = n1199 | n1201;
  assign n1204 = s1_addr == 7'b0111101;
  assign n1205 = n1202 | n1204;
  assign n1207 = s1_addr == 7'b0111110;
  assign n1208 = n1205 | n1207;
  assign n1210 = s1_addr == 7'b0111111;
  assign n1211 = n1208 | n1210;
  assign n1213 = s1_addr == 7'b0100100;
  assign n1215 = s1_addr == 7'b0100101;
  assign n1217 = {snd_enable, 3'b111};
  assign n1218 = {n1217, noi_playing};
  assign n1219 = {n1218, wav_playing};
  assign n1220 = {n1219, sq2_playing};
  assign n1221 = {n1220, sq1_playing};
  assign n1223 = s1_addr == 7'b0100110;
  assign n1225 = sq2_playing ? sq2_wav : 4'b0000;
  assign n1227 = n1226[3:0]; // extract
  assign n1228 = sq1_playing ? sq1_wav : n1227;
  assign n1229 = {n1225, n1228};
  assign n1231 = is_gbc ? n1229 : 8'b11111111;
  assign n1233 = s1_addr == 7'b1110110;
  assign n1235 = noi_playing ? noi_wav : 4'b0000;
  assign n1237 = n1236[3:0]; // extract
  assign n1238 = wav_playing ? wav_wav : n1237;
  assign n1239 = {n1235, n1238};
  assign n1241 = is_gbc ? n1239 : 8'b11111111;
  assign n1243 = s1_addr == 7'b1110111;
  assign n1244 = {n1243, n1233, n1223, n1215, n1213, n1211, n1137, n1131, n1127, n1123, n1121, n1115, n1113, n1107, n1105, n1101, n1095, n1093, n1089, n1085, n1079, n1077, n1073, n1069};
  always @*
    case (n1244)
      24'b100000000000000000000000: n1251 = n1241;
      24'b010000000000000000000000: n1251 = n1231;
      24'b001000000000000000000000: n1251 = n1221;
      24'b000100000000000000000000: n1251 = ch_map;
      24'b000010000000000000000000: n1251 = ch_vol;
      24'b000001000000000000000000: n1251 = n1163;
      24'b000000100000000000000000: n1251 = n1135;
      24'b000000010000000000000000: n1251 = n1129;
      24'b000000001000000000000000: n1251 = n1125;
      24'b000000000100000000000000: n1251 = 8'b11111111;
      24'b000000000010000000000000: n1251 = n1119;
      24'b000000000001000000000000: n1251 = 8'b11111111;
      24'b000000000000100000000000: n1251 = n1111;
      24'b000000000000010000000000: n1251 = 8'b11111111;
      24'b000000000000001000000000: n1251 = n1103;
      24'b000000000000000100000000: n1251 = n1099;
      24'b000000000000000010000000: n1251 = 8'b11111111;
      24'b000000000000000001000000: n1251 = n1091;
      24'b000000000000000000100000: n1251 = n1087;
      24'b000000000000000000010000: n1251 = n1083;
      24'b000000000000000000001000: n1251 = 8'b11111111;
      24'b000000000000000000000100: n1251 = n1075;
      24'b000000000000000000000010: n1251 = n1071;
      24'b000000000000000000000001: n1251 = n1067;
      default: n1251 = 8'b11111111;
    endcase
  assign square1_sq1_fcnt = n2599;
  assign square1_sq1_phase = n2600;
  assign square1_sq1_len = n2601;
  assign square1_sq1_envcnt = n2602;
  assign square1_sq1_swcnt = n2603;
  assign square1_sq1_swfr = n2604;
  assign square1_sq1_sweep_en = n2605;
  assign square1_sweep_calculate = n2606;
  assign square1_sweep_update = n2607;
  assign square1_sweep_negate = n2608;
  assign square1_sq1_sduty = n2609;
  assign square1_sq1_trigger_freq = n2610;
  assign n1271 = {sq1_svol, sq1_envsgn};
  assign n1273 = n1271 == 5'b00000;
  assign n1276 = n1273 ? 1'b0 : 1'b1;
  assign n1278 = ~sq1_suppressed;
  assign n1279 = n1278 & sq1_out;
  assign n1281 = n1279 ? sq1_vol : 4'b0000;
  assign n1283 = ss_sound3[23]; // extract
  assign n1284 = ss_sound3[34:24]; // extract
  assign n1285 = ss_sound3[38:35]; // extract
  assign n1286 = sq1_lenchange ? sq1_slen : square1_sq1_len;
  assign n1288 = {1'b0, square1_sq1_fcnt};
  assign n1290 = n1288 + 12'b000000000001;
  assign n1291 = n1290[11]; // extract
  assign n1292 = {29'b0, square1_sq1_phase};  // uext
  assign n1294 = $signed(n1292) < $signed(32'b00000000000000000000000000000111);
  assign n1295 = {29'b0, square1_sq1_phase};  // uext
  assign n1297 = n1295 + 32'b00000000000000000000000000000001;
  assign n1298 = n1297[2:0];  // trunc
  assign n1300 = n1294 ? n1298 : 3'b000;
  assign n1301 = n1290[10:0]; // extract
  assign n1303 = n1343 ? 1'b0 : sq1_suppressed;
  assign n1304 = n1291 ? sq1_freq : n1301;
  assign n1305 = n1309 ? n1300 : square1_sq1_phase;
  assign n1306 = n1310 ? sq1_duty : square1_sq1_sduty;
  assign n1307 = n1291 & sq1_playing;
  assign n1308 = n1344 ? n1304 : square1_sq1_fcnt;
  assign n1309 = n1291 & sq1_playing;
  assign n1310 = n1291 & sq1_playing;
  assign n1318 = n1306 == 2'b00;
  assign n1325 = n1306 == 2'b01;
  assign n1332 = n1306 == 2'b10;
  assign n1339 = n1306 == 2'b11;
  assign n1340 = {n1339, n1332, n1325, n1318};
  always @*
    case (n1340)
      4'b1000: n1341 = n2638;
      4'b0100: n1341 = n2635;
      4'b0010: n1341 = n2632;
      4'b0001: n1341 = n2629;
      default: n1341 = sq1_out;
    endcase
  assign n1342 = en_snd4 ? n1341 : sq1_out;
  assign n1343 = n1307 & en_snd4;
  assign n1344 = sq1_playing & en_snd4;
  assign n1345 = en_snd4 ? n1305 : square1_sq1_phase;
  assign n1346 = en_snd4 ? n1306 : square1_sq1_sduty;
  assign n1348 = en_len | sq1_lenquirk;
  assign n1350 = $unsigned(n1286) > $unsigned(7'b0000000);
  assign n1351 = sq1_lenchk & n1350;
  assign n1353 = n1286 - 7'b0000001;
  assign n1354 = n1355 ? n1353 : n1286;
  assign n1355 = n1351 & n1348;
  assign n1357 = square1_sq1_swcnt - 4'b0001;
  assign n1359 = n1357 == 4'b0000;
  assign n1361 = sq1_swper == 3'b000;
  assign n1363 = {1'b0, sq1_swper};
  assign n1365 = n1361 ? 4'b1000 : n1363;
  assign n1367 = sq1_swper != 3'b000;
  assign n1368 = n1367 & square1_sq1_sweep_en;
  assign n1370 = n1377 ? 1'b1 : square1_sweep_calculate;
  assign n1372 = n1378 ? 1'b1 : square1_sweep_update;
  assign n1373 = n1359 ? n1365 : n1357;
  assign n1374 = n1368 & n1359;
  assign n1375 = n1368 & n1359;
  assign n1376 = en_sweep ? n1373 : square1_sq1_swcnt;
  assign n1377 = n1374 & en_sweep;
  assign n1378 = n1375 & en_sweep;
  assign n1380 = {1'b0, sq1_fr2};
  assign n1382 = sq1_swshift == 3'b000;
  assign n1383 = sq1_fr2[10:1]; // extract
  assign n1385 = {2'b00, n1383};
  assign n1387 = sq1_swshift == 3'b001;
  assign n1388 = sq1_fr2[10:2]; // extract
  assign n1390 = {3'b000, n1388};
  assign n1392 = sq1_swshift == 3'b010;
  assign n1393 = sq1_fr2[10:3]; // extract
  assign n1395 = {4'b0000, n1393};
  assign n1397 = sq1_swshift == 3'b011;
  assign n1398 = sq1_fr2[10:4]; // extract
  assign n1400 = {5'b00000, n1398};
  assign n1402 = sq1_swshift == 3'b100;
  assign n1403 = sq1_fr2[10:5]; // extract
  assign n1405 = {6'b000000, n1403};
  assign n1407 = sq1_swshift == 3'b101;
  assign n1408 = sq1_fr2[10:6]; // extract
  assign n1410 = {7'b0000000, n1408};
  assign n1412 = sq1_swshift == 3'b110;
  assign n1413 = sq1_fr2[10:7]; // extract
  assign n1415 = {8'b00000000, n1413};
  assign n1417 = sq1_swshift == 3'b111;
  assign n1419 = {1'b0, sq1_fr2};
  assign n1420 = {n1417, n1412, n1407, n1402, n1397, n1392, n1387, n1382};
  always @*
    case (n1420)
      8'b10000000: n1421 = n1415;
      8'b01000000: n1421 = n1410;
      8'b00100000: n1421 = n1405;
      8'b00010000: n1421 = n1400;
      8'b00001000: n1421 = n1395;
      8'b00000100: n1421 = n1390;
      8'b00000010: n1421 = n1385;
      8'b00000001: n1421 = n1380;
      default: n1421 = n1419;
    endcase
  assign n1423 = {1'b0, sq1_fr2};
  assign n1424 = n1423 - n1421;
  assign n1426 = {1'b0, sq1_fr2};
  assign n1427 = n1426 + n1421;
  assign n1428 = sq1_swdir ? n1424 : n1427;
  assign n1431 = sq1_swdir ? 1'b1 : 1'b0;
  assign n1433 = n1370 ? n1428 : square1_sq1_swfr;
  assign n1435 = n1370 ? 1'b0 : n1370;
  assign n1436 = n1463 ? n1431 : square1_sweep_negate;
  assign n1438 = sq1_swper != 3'b000;
  assign n1440 = sq1_swshift != 3'b000;
  assign n1441 = n1440 & n1438;
  assign n1442 = n1433[10:0]; // extract
  assign n1443 = n1455 ? n1442 : sq1_fr2;
  assign n1446 = n1441 ? 1'b1 : 1'b0;
  assign n1448 = n1452 ? 1'b1 : n1435;
  assign n1449 = n1441 & n1372;
  assign n1451 = n1372 ? n1446 : 1'b0;
  assign n1452 = n1441 & n1372;
  assign n1454 = n1462 ? 1'b0 : n1372;
  assign n1455 = n1449 & square1_sq1_sweep_en;
  assign n1457 = square1_sq1_sweep_en ? n1451 : 1'b0;
  assign n1460 = square1_sq1_sweep_en ? n1433 : square1_sq1_swfr;
  assign n1461 = square1_sq1_sweep_en ? n1448 : n1370;
  assign n1462 = n1372 & square1_sq1_sweep_en;
  assign n1463 = n1370 & square1_sq1_sweep_en;
  assign n1465 = sq1_envper != 3'b000;
  assign n1466 = n1465 & en_env;
  assign n1468 = square1_sq1_envcnt - 4'b0001;
  assign n1470 = n1468 == 4'b0000;
  assign n1472 = sq1_vol != 4'b1111;
  assign n1474 = sq1_vol + 4'b0001;
  assign n1475 = n1472 ? n1474 : sq1_vol;
  assign n1477 = sq1_vol != 4'b0000;
  assign n1479 = sq1_vol - 4'b0001;
  assign n1480 = n1477 ? n1479 : sq1_vol;
  assign n1481 = sq1_envsgn ? n1475 : n1480;
  assign n1483 = sq1_envper == 3'b000;
  assign n1485 = {1'b0, sq1_envper};
  assign n1487 = n1483 ? 4'b1000 : n1485;
  assign n1488 = n1511 ? n1481 : sq1_vol;
  assign n1489 = n1470 ? n1487 : n1468;
  assign n1490 = n1470 & n1466;
  assign n1491 = n1466 ? n1489 : square1_sq1_envcnt;
  assign n1493 = n1354 == 7'b0000000;
  assign n1494 = n1493 & sq1_lenchk;
  assign n1495 = n1460[11]; // extract
  assign n1496 = n1495 & square1_sq1_sweep_en;
  assign n1497 = n1494 | n1496;
  assign n1498 = sq1_swdir_change & square1_sq1_sweep_en;
  assign n1499 = n1436 & n1498;
  assign n1500 = n1497 | n1499;
  assign n1502 = n1512 ? 1'b0 : sq1_playing;
  assign n1504 = n1500 ? 4'b0000 : n1491;
  assign n1506 = n1514 ? 4'b0000 : n1376;
  assign n1508 = n1515 ? 12'b000000000000 : n1460;
  assign n1510 = n1516 ? 1'b0 : square1_sq1_sweep_en;
  assign n1511 = n1490 & sq1_playing;
  assign n1512 = n1500 & sq1_playing;
  assign n1513 = sq1_playing ? n1504 : square1_sq1_envcnt;
  assign n1514 = n1500 & sq1_playing;
  assign n1515 = n1500 & sq1_playing;
  assign n1516 = n1500 & sq1_playing;
  assign n1517 = ~sq1_trigger;
  assign n1518 = n1517 & sq1_trigger_r;
  assign n1519 = n1518 | sq1_nr2change;
  assign n1520 = sq1_playing & n1519;
  assign n1522 = {4'b0000, sq1_vol};
  assign n1524 = n1522 + 8'b00000001;
  assign n1525 = sq1_envsgn ? n1524 : n1522;
  assign n1526 = sq1_envsgn ^ sq1_envsgn_old;
  assign n1528 = 8'b00010000 - n1525;
  assign n1529 = n1526 ? n1528 : n1525;
  assign n1531 = sq1_envper != 3'b000;
  assign n1533 = sq1_envper_old == 3'b000;
  assign n1534 = n1533 & n1531;
  assign n1536 = n1529 != 8'b00000000;
  assign n1537 = n1536 & n1534;
  assign n1538 = ~sq1_envsgn;
  assign n1539 = n1538 & n1537;
  assign n1541 = n1529 - 8'b00000001;
  assign n1542 = n1539 ? n1541 : n1529;
  assign n1544 = sq1_envper_old != 3'b000;
  assign n1545 = sq1_envsgn & n1544;
  assign n1547 = n1542 - 8'b00000001;
  assign n1548 = n1545 ? n1547 : n1542;
  assign n1549 = n1548[3:0]; // extract
  assign n1550 = {1'b0, sq1_svol};  // uext
  assign n1552 = n1550 == 5'b00000;
  assign n1553 = ~sq1_envsgn;
  assign n1554 = n1553 & n1552;
  assign n1556 = n1558 ? 1'b0 : n1502;
  assign n1557 = n1520 ? n1549 : n1488;
  assign n1558 = n1554 & n1520;
  assign n1560 = sq1_playing & sq1_trigger;
  assign n1562 = n1560 ? 11'b00000000000 : n1308;
  assign n1563 = ~sq1_trigger_r;
  assign n1564 = sq1_trigger & n1563;
  assign n1565 = n1564 ? sq1_freq : square1_sq1_trigger_freq;
  assign n1566 = ~sq1_trigger;
  assign n1567 = n1566 & sq1_trigger_r;
  assign n1568 = ~sq1_playing;
  assign n1570 = n1614 ? 1'b1 : n1303;
  assign n1572 = sq1_swper != 3'b000;
  assign n1574 = sq1_swshift != 3'b000;
  assign n1575 = n1572 | n1574;
  assign n1578 = n1575 ? 1'b1 : 1'b0;
  assign n1581 = sq1_swshift != 3'b000;
  assign n1583 = n1620 ? 1'b1 : n1461;
  assign n1585 = sq1_swper == 3'b000;
  assign n1587 = {1'b0, sq1_swper};
  assign n1589 = n1585 ? 4'b1000 : n1587;
  assign n1590 = {1'b0, sq1_svol};  // uext
  assign n1592 = n1590 == 5'b00000;
  assign n1593 = ~sq1_envsgn;
  assign n1594 = n1593 & n1592;
  assign n1595 = ~n1594;
  assign n1597 = n1613 ? 1'b1 : n1556;
  assign n1599 = sq1_envper == 3'b000;
  assign n1601 = {1'b0, sq1_envper};
  assign n1603 = n1599 ? 4'b1000 : n1601;
  assign n1605 = n1354 == 7'b0000000;
  assign n1606 = en_len_r & sq1_lenchk;
  assign n1609 = n1606 ? 7'b0111111 : 7'b1000000;
  assign n1610 = n1616 ? n1609 : n1354;
  assign n1611 = n1567 ? sq1_freq : n1443;
  assign n1612 = n1567 ? sq1_svol : n1557;
  assign n1613 = n1595 & n1567;
  assign n1614 = n1568 & n1567;
  assign n1615 = n1567 ? n1565 : n1562;
  assign n1616 = n1605 & n1567;
  assign n1617 = n1567 ? n1603 : n1513;
  assign n1618 = n1567 ? n1589 : n1506;
  assign n1619 = n1567 ? n1578 : n1510;
  assign n1620 = n1581 & n1567;
  assign n1622 = n1567 ? 1'b0 : n1436;
  assign n1624 = is_gbc ? 7'b0000000 : n1286;
  assign n1626 = snd_enable ? n1342 : 1'b0;
  assign n1628 = snd_enable ? n1611 : 11'b00000000000;
  assign n1630 = snd_enable ? n1612 : 4'b0000;
  assign n1631 = n1667 ? n1457 : sq1_freqchange;
  assign n1633 = snd_enable ? n1597 : 1'b0;
  assign n1635 = snd_enable ? n1570 : 1'b1;
  assign n1637 = snd_enable ? sq1_trigger : 1'b0;
  assign n1639 = snd_enable ? n1615 : 11'b00000000000;
  assign n1641 = snd_enable ? n1345 : 3'b000;
  assign n1642 = snd_enable ? n1610 : n1624;
  assign n1644 = snd_enable ? n1617 : 4'b0000;
  assign n1646 = snd_enable ? n1618 : 4'b0000;
  assign n1650 = snd_enable ? n1508 : 12'b000000000000;
  assign n1652 = snd_enable ? n1619 : 1'b0;
  assign n1654 = snd_enable ? n1583 : 1'b0;
  assign n1656 = snd_enable ? n1454 : 1'b0;
  assign n1658 = snd_enable ? n1622 : 1'b0;
  assign n1660 = snd_enable ? n1346 : 2'b00;
  assign n1661 = n1683 ? n1565 : square1_sq1_trigger_freq;
  assign n1664 = ce ? n1626 : sq1_out;
  assign n1665 = ce ? n1628 : sq1_fr2;
  assign n1666 = ce ? n1630 : sq1_vol;
  assign n1667 = snd_enable & ce;
  assign n1668 = ce ? n1633 : sq1_playing;
  assign n1669 = ce ? n1635 : sq1_suppressed;
  assign n1670 = ce ? n1637 : sq1_trigger_r;
  assign n1671 = ce ? n1639 : square1_sq1_fcnt;
  assign n1672 = ce ? n1641 : square1_sq1_phase;
  assign n1673 = ce ? n1642 : square1_sq1_len;
  assign n1674 = ce ? n1644 : square1_sq1_envcnt;
  assign n1675 = ce ? n1646 : square1_sq1_swcnt;
  assign n1677 = ce ? n1650 : square1_sq1_swfr;
  assign n1678 = ce ? n1652 : square1_sq1_sweep_en;
  assign n1679 = ce ? n1654 : square1_sweep_calculate;
  assign n1680 = ce ? n1656 : square1_sweep_update;
  assign n1681 = ce ? n1658 : square1_sweep_negate;
  assign n1682 = ce ? n1660 : square1_sq1_sduty;
  assign n1683 = snd_enable & ce;
  assign n1687 = reset ? 1'b0 : n1664;
  assign n1688 = reset ? n1284 : n1665;
  assign n1689 = reset ? n1285 : n1666;
  assign n1690 = reset ? sq1_freqchange : n1631;
  assign n1691 = reset ? n1283 : n1668;
  assign n1693 = reset ? 1'b1 : n1669;
  assign n1695 = reset ? 1'b0 : n1670;
  assign n1697 = reset ? 11'b00000000000 : n1671;
  assign n1699 = reset ? 3'b000 : n1672;
  assign n1701 = reset ? 7'b0000000 : n1673;
  assign n1703 = reset ? 4'b0000 : n1674;
  assign n1705 = reset ? 4'b0000 : n1675;
  assign n1709 = reset ? 12'b000000000000 : n1677;
  assign n1711 = reset ? 1'b0 : n1678;
  assign n1713 = reset ? 1'b0 : n1679;
  assign n1715 = reset ? 1'b0 : n1680;
  assign n1717 = reset ? 1'b0 : n1681;
  assign n1719 = reset ? 2'b00 : n1682;
  assign n1721 = reset ? 11'b00000000000 : n1661;
  assign square2_sq2_fcnt = n2611;
  assign square2_sq2_phase = n2612;
  assign square2_sq2_len = n2613;
  assign square2_sq2_envcnt = n2614;
  assign square2_sq2_sduty = n2615;
  assign square2_sq2_trigger_freq = n2616;
  assign n1756 = {sq2_svol, sq2_envsgn};
  assign n1758 = n1756 == 5'b00000;
  assign n1761 = n1758 ? 1'b0 : 1'b1;
  assign n1763 = ~sq2_suppressed;
  assign n1764 = n1763 & sq2_out;
  assign n1766 = n1764 ? sq2_vol : 4'b0000;
  assign n1768 = ss_sound3[39]; // extract
  assign n1769 = ss_sound3[43:40]; // extract
  assign n1770 = sq2_lenchange ? sq2_slen : square2_sq2_len;
  assign n1772 = {1'b0, square2_sq2_fcnt};
  assign n1774 = n1772 + 12'b000000000001;
  assign n1775 = n1774[11]; // extract
  assign n1776 = {29'b0, square2_sq2_phase};  // uext
  assign n1778 = $signed(n1776) < $signed(32'b00000000000000000000000000000111);
  assign n1779 = {29'b0, square2_sq2_phase};  // uext
  assign n1781 = n1779 + 32'b00000000000000000000000000000001;
  assign n1782 = n1781[2:0];  // trunc
  assign n1784 = n1778 ? n1782 : 3'b000;
  assign n1785 = n1774[10:0]; // extract
  assign n1787 = n1827 ? 1'b0 : sq2_suppressed;
  assign n1788 = n1775 ? sq2_freq : n1785;
  assign n1789 = n1793 ? n1784 : square2_sq2_phase;
  assign n1790 = n1794 ? sq2_duty : square2_sq2_sduty;
  assign n1791 = n1775 & sq2_playing;
  assign n1792 = n1828 ? n1788 : square2_sq2_fcnt;
  assign n1793 = n1775 & sq2_playing;
  assign n1794 = n1775 & sq2_playing;
  assign n1802 = n1790 == 2'b00;
  assign n1809 = n1790 == 2'b01;
  assign n1816 = n1790 == 2'b10;
  assign n1823 = n1790 == 2'b11;
  assign n1824 = {n1823, n1816, n1809, n1802};
  always @*
    case (n1824)
      4'b1000: n1825 = n2650;
      4'b0100: n1825 = n2647;
      4'b0010: n1825 = n2644;
      4'b0001: n1825 = n2641;
      default: n1825 = sq2_out;
    endcase
  assign n1826 = en_snd4 ? n1825 : sq2_out;
  assign n1827 = n1791 & en_snd4;
  assign n1828 = sq2_playing & en_snd4;
  assign n1829 = en_snd4 ? n1789 : square2_sq2_phase;
  assign n1830 = en_snd4 ? n1790 : square2_sq2_sduty;
  assign n1832 = en_len | sq2_lenquirk;
  assign n1834 = $unsigned(n1770) > $unsigned(7'b0000000);
  assign n1835 = sq2_lenchk & n1834;
  assign n1837 = n1770 - 7'b0000001;
  assign n1838 = n1839 ? n1837 : n1770;
  assign n1839 = n1835 & n1832;
  assign n1841 = sq2_envper != 3'b000;
  assign n1842 = n1841 & en_env;
  assign n1844 = square2_sq2_envcnt - 4'b0001;
  assign n1846 = n1844 == 4'b0000;
  assign n1848 = sq2_vol != 4'b1111;
  assign n1850 = sq2_vol + 4'b0001;
  assign n1851 = n1848 ? n1850 : sq2_vol;
  assign n1853 = sq2_vol != 4'b0000;
  assign n1855 = sq2_vol - 4'b0001;
  assign n1856 = n1853 ? n1855 : sq2_vol;
  assign n1857 = sq2_envsgn ? n1851 : n1856;
  assign n1859 = sq2_envper == 3'b000;
  assign n1861 = {1'b0, sq2_envper};
  assign n1863 = n1859 ? 4'b1000 : n1861;
  assign n1864 = n1875 ? n1857 : sq2_vol;
  assign n1865 = n1846 ? n1863 : n1844;
  assign n1866 = n1846 & n1842;
  assign n1867 = n1842 ? n1865 : square2_sq2_envcnt;
  assign n1869 = n1838 == 7'b0000000;
  assign n1870 = n1869 & sq2_lenchk;
  assign n1872 = n1876 ? 1'b0 : sq2_playing;
  assign n1874 = n1870 ? 4'b0000 : n1867;
  assign n1875 = n1866 & sq2_playing;
  assign n1876 = n1870 & sq2_playing;
  assign n1877 = sq2_playing ? n1874 : square2_sq2_envcnt;
  assign n1878 = ~sq2_trigger;
  assign n1879 = n1878 & sq2_trigger_r;
  assign n1880 = n1879 | sq2_nr2change;
  assign n1881 = sq2_playing & n1880;
  assign n1883 = {4'b0000, sq2_vol};
  assign n1885 = n1883 + 8'b00000001;
  assign n1886 = sq2_envsgn ? n1885 : n1883;
  assign n1887 = sq2_envsgn ^ sq2_envsgn_old;
  assign n1889 = 8'b00010000 - n1886;
  assign n1890 = n1887 ? n1889 : n1886;
  assign n1892 = sq2_envper != 3'b000;
  assign n1894 = sq2_envper_old == 3'b000;
  assign n1895 = n1894 & n1892;
  assign n1897 = n1890 != 8'b00000000;
  assign n1898 = n1897 & n1895;
  assign n1899 = ~sq2_envsgn;
  assign n1900 = n1899 & n1898;
  assign n1902 = n1890 - 8'b00000001;
  assign n1903 = n1900 ? n1902 : n1890;
  assign n1905 = sq2_envper_old != 3'b000;
  assign n1906 = sq2_envsgn & n1905;
  assign n1908 = n1903 - 8'b00000001;
  assign n1909 = n1906 ? n1908 : n1903;
  assign n1910 = n1909[3:0]; // extract
  assign n1911 = {1'b0, sq2_svol};  // uext
  assign n1913 = n1911 == 5'b00000;
  assign n1914 = ~sq2_envsgn;
  assign n1915 = n1914 & n1913;
  assign n1917 = n1919 ? 1'b0 : n1872;
  assign n1918 = n1881 ? n1910 : n1864;
  assign n1919 = n1915 & n1881;
  assign n1921 = sq2_playing & sq2_trigger;
  assign n1923 = n1921 ? 11'b00000000000 : n1792;
  assign n1924 = ~sq2_trigger_r;
  assign n1925 = sq2_trigger & n1924;
  assign n1926 = n1925 ? sq2_freq : square2_sq2_trigger_freq;
  assign n1927 = ~sq2_trigger;
  assign n1928 = n1927 & sq2_trigger_r;
  assign n1929 = ~sq2_playing;
  assign n1931 = n1955 ? 1'b1 : n1787;
  assign n1932 = {1'b0, sq2_svol};  // uext
  assign n1934 = n1932 == 5'b00000;
  assign n1935 = ~sq2_envsgn;
  assign n1936 = n1935 & n1934;
  assign n1937 = ~n1936;
  assign n1939 = n1954 ? 1'b1 : n1917;
  assign n1941 = sq2_envper == 3'b000;
  assign n1943 = {1'b0, sq2_envper};
  assign n1945 = n1941 ? 4'b1000 : n1943;
  assign n1947 = n1838 == 7'b0000000;
  assign n1948 = en_len_r & sq2_lenchk;
  assign n1951 = n1948 ? 7'b0111111 : 7'b1000000;
  assign n1952 = n1957 ? n1951 : n1838;
  assign n1953 = n1928 ? sq2_svol : n1918;
  assign n1954 = n1937 & n1928;
  assign n1955 = n1929 & n1928;
  assign n1956 = n1928 ? n1926 : n1923;
  assign n1957 = n1947 & n1928;
  assign n1958 = n1928 ? n1945 : n1877;
  assign n1960 = is_gbc ? 7'b0000000 : n1770;
  assign n1962 = snd_enable ? n1826 : 1'b0;
  assign n1964 = snd_enable ? n1953 : 4'b0000;
  assign n1966 = snd_enable ? n1939 : 1'b0;
  assign n1968 = snd_enable ? n1931 : 1'b1;
  assign n1970 = snd_enable ? sq2_trigger : 1'b0;
  assign n1972 = snd_enable ? n1956 : 11'b00000000000;
  assign n1974 = snd_enable ? n1829 : 3'b000;
  assign n1975 = snd_enable ? n1952 : n1960;
  assign n1977 = snd_enable ? n1958 : 4'b0000;
  assign n1979 = snd_enable ? n1830 : 2'b00;
  assign n1980 = n1993 ? n1926 : square2_sq2_trigger_freq;
  assign n1983 = ce ? n1962 : sq2_out;
  assign n1984 = ce ? n1964 : sq2_vol;
  assign n1985 = ce ? n1966 : sq2_playing;
  assign n1986 = ce ? n1968 : sq2_suppressed;
  assign n1987 = ce ? n1970 : sq2_trigger_r;
  assign n1988 = ce ? n1972 : square2_sq2_fcnt;
  assign n1989 = ce ? n1974 : square2_sq2_phase;
  assign n1990 = ce ? n1975 : square2_sq2_len;
  assign n1991 = ce ? n1977 : square2_sq2_envcnt;
  assign n1992 = ce ? n1979 : square2_sq2_sduty;
  assign n1993 = snd_enable & ce;
  assign n1997 = reset ? 1'b0 : n1983;
  assign n1998 = reset ? n1769 : n1984;
  assign n1999 = reset ? n1768 : n1985;
  assign n2001 = reset ? 1'b1 : n1986;
  assign n2003 = reset ? 1'b0 : n1987;
  assign n2005 = reset ? 11'b00000000000 : n1988;
  assign n2007 = reset ? 3'b000 : n1989;
  assign n2009 = reset ? 7'b0000000 : n1990;
  assign n2011 = reset ? 4'b0000 : n1991;
  assign n2013 = reset ? 2'b00 : n1992;
  assign n2015 = reset ? 11'b00000000000 : n1980;
  assign wave_wav_fcnt = n2617;
  assign wave_wav_len = n2618;
  assign wave_wav_shift_r = n2619;
  assign wave_wav_trigger_freq = n2620;
  assign n2039 = ~wav_playing;
  assign n2041 = wav_volsh == 2'b01;
  assign n2042 = wav_wav_r[3:1]; // extract
  assign n2044 = {1'b0, n2042};
  assign n2046 = wav_volsh == 2'b10;
  assign n2047 = wav_wav_r[3:2]; // extract
  assign n2049 = {2'b00, n2047};
  assign n2051 = wav_volsh == 2'b11;
  assign n2052 = {n2051, n2046, n2041};
  always @*
    case (n2052)
      3'b100: n2054 = n2049;
      3'b010: n2054 = n2044;
      3'b001: n2054 = wav_wav_r;
      default: n2054 = 4'b0000;
    endcase
  assign n2056 = n2039 ? 4'b0000 : n2054;
  assign n2058 = ss_sound3[49:46]; // extract
  assign n2059 = ss_sound3[50]; // extract
  assign n2060 = ss_sound3[55:51]; // extract
  assign n2061 = ss_sound3[57:56]; // extract
  assign n2062 = wav_lenchange ? wav_slen : wave_wav_len;
  assign n2064 = $unsigned(wav_access) > $unsigned(2'b00);
  assign n2066 = wav_access - 2'b01;
  assign n2067 = n2064 ? n2066 : wav_access;
  assign n2069 = {1'b0, wave_wav_fcnt};
  assign n2071 = n2069 + 12'b000000000001;
  assign n2072 = n2071[11]; // extract
  assign n2073 = n2071[10:0]; // extract
  assign n2074 = n2072 ? wav_freq : n2073;
  assign n2077 = n2072 ? 1'b1 : 1'b0;
  assign n2078 = n2082 ? n2074 : wave_wav_fcnt;
  assign n2080 = wav_playing ? n2077 : 1'b0;
  assign n2082 = wav_playing & en_snd2;
  assign n2084 = en_snd2 ? n2080 : 1'b0;
  assign n2087 = ~wav_trigger;
  assign n2088 = n2087 & wav_trigger_r;
  assign n2089 = ~wave_wav_shift_r;
  assign n2090 = n2089 & n2084;
  assign n2092 = wav_index + 5'b00001;
  assign n2094 = wav_index + 5'b00001;
  assign n2097 = 5'b11111 - n2094;
  assign n2100 = n2090 ? n2092 : wav_index;
  assign n2102 = n2090 ? 2'b10 : n2067;
  assign n2103 = n2090 ? n2923 : wav_wav_r;
  assign n2105 = n2088 ? 5'b00000 : n2100;
  assign n2106 = n2088 ? n2067 : n2102;
  assign n2107 = n2088 ? wav_wav_r : n2103;
  assign n2109 = n2088 ? 1'b0 : n2084;
  assign n2110 = en_len | wav_lenquirk;
  assign n2112 = $unsigned(n2062) > $unsigned(9'b000000000);
  assign n2113 = wav_lenchk & n2112;
  assign n2115 = n2062 - 9'b000000001;
  assign n2116 = n2117 ? n2115 : n2062;
  assign n2117 = n2113 & n2110;
  assign n2119 = n2116 == 9'b000000000;
  assign n2120 = n2119 & wav_lenchk;
  assign n2121 = ~wav_enable;
  assign n2122 = n2120 | n2121;
  assign n2124 = n2125 ? 1'b0 : wav_playing;
  assign n2125 = n2122 & wav_playing;
  assign n2126 = ~wav_trigger_r;
  assign n2127 = wav_trigger & n2126;
  assign n2128 = n2127 ? wav_freq : wave_wav_trigger_freq;
  assign n2129 = ~wav_trigger;
  assign n2130 = n2129 & wav_trigger_r;
  assign n2132 = n2116 == 9'b000000000;
  assign n2133 = en_len_r & wav_lenchk;
  assign n2136 = n2133 ? 9'b011111111 : 9'b100000000;
  assign n2137 = n2141 ? n2136 : n2116;
  assign n2139 = n2130 ? 1'b1 : n2124;
  assign n2140 = n2130 ? n2128 : n2078;
  assign n2141 = n2132 & n2130;
  assign n2143 = is_gbc ? 9'b000000000 : n2062;
  assign n2145 = snd_enable ? n2105 : 5'b00000;
  assign n2147 = snd_enable ? n2106 : 2'b00;
  assign n2149 = snd_enable ? n2139 : 1'b0;
  assign n2151 = snd_enable ? n2107 : 4'b0000;
  assign n2153 = snd_enable ? wav_trigger : 1'b0;
  assign n2155 = snd_enable ? n2140 : 11'b00000000000;
  assign n2156 = snd_enable ? n2137 : n2143;
  assign n2158 = snd_enable ? n2109 : 1'b0;
  assign n2161 = n2172 ? n2128 : wave_wav_trigger_freq;
  assign n2162 = ce ? n2145 : wav_index;
  assign n2163 = ce ? n2147 : wav_access;
  assign n2164 = ce ? n2149 : wav_playing;
  assign n2165 = ce ? n2151 : wav_wav_r;
  assign n2166 = ce ? n2153 : wav_trigger_r;
  assign n2167 = ce ? n2155 : wave_wav_fcnt;
  assign n2168 = ce ? n2156 : wave_wav_len;
  assign n2169 = ce ? n2158 : wave_wav_shift_r;
  assign n2172 = snd_enable & ce;
  assign n2173 = reset ? n2060 : n2162;
  assign n2174 = reset ? n2061 : n2163;
  assign n2175 = reset ? n2059 : n2164;
  assign n2176 = reset ? n2058 : n2165;
  assign n2178 = reset ? 1'b0 : n2166;
  assign n2180 = reset ? 11'b00000000000 : n2167;
  assign n2182 = reset ? 9'b000000000 : n2168;
  assign n2184 = reset ? 1'b0 : n2169;
  assign n2188 = reset ? 11'b00000000000 : n2161;
  assign noise_noi_period = n2621;
  assign noise_noi_fcnt = n2622;
  assign noise_noi_lfsr = n2623;
  assign noise_noi_len = n2624;
  assign noise_noi_envcnt = n2625;
  assign noise_noi_out = n2626;
  assign n2210 = {noi_svol, noi_envsgn};
  assign n2212 = n2210 == 5'b00000;
  assign n2215 = n2212 ? 1'b0 : 1'b1;
  assign n2218 = noise_noi_out ? noi_vol : 4'b0000;
  assign n2220 = ss_sound3[58]; // extract
  assign n2221 = ss_sound3[62:59]; // extract
  assign n2222 = noi_lenchange ? noi_slen : noise_noi_len;
  assign n2223 = ~snd_enable;
  assign n2225 = is_gbc ? 7'b0000000 : n2222;
  assign n2226 = en_snd4 & noi_playing;
  assign n2228 = noise_noi_fcnt == 20'b00000000000000000001;
  assign n2229 = noise_noi_lfsr[0]; // extract
  assign n2230 = noise_noi_lfsr[1]; // extract
  assign n2231 = n2229 ^ n2230;
  assign n2232 = ~n2231;
  assign n2233 = noise_noi_lfsr[14:1]; // extract
  assign n2234 = {n2232, n2233};
  assign n2235 = n2234[6]; // extract
  assign n2236 = noi_short ? n2232 : n2235;
  assign n2237 = n2234[14:7]; // extract
  assign n2238 = n2234[5:0]; // extract
  assign n2239 = {n2237, n2236, n2238};
  assign n2240 = n2239[0]; // extract
  assign n2242 = noise_noi_fcnt - 20'b00000000000000000001;
  assign n2243 = n2228 ? noise_noi_period : n2242;
  assign n2244 = {n2237, n2236, n2238};
  assign n2245 = n2249 ? n2244 : noise_noi_lfsr;
  assign n2246 = n2250 ? n2240 : noise_noi_out;
  assign n2248 = n2226 ? n2243 : noise_noi_fcnt;
  assign n2249 = n2228 & n2226;
  assign n2250 = n2228 & n2226;
  assign n2252 = en_len | noi_lenquirk;
  assign n2253 = noi_lenchk & n2252;
  assign n2255 = $unsigned(n2222) > $unsigned(7'b0000000);
  assign n2257 = n2222 - 7'b0000001;
  assign n2258 = n2259 ? n2257 : n2222;
  assign n2259 = n2255 & n2253;
  assign n2261 = n2258 == 7'b0000000;
  assign n2262 = n2261 & noi_lenchk;
  assign n2264 = n2262 ? 1'b0 : noi_playing;
  assign n2265 = en_env & noi_playing;
  assign n2267 = noi_envper != 3'b000;
  assign n2268 = n2267 & n2265;
  assign n2270 = noise_noi_envcnt - 3'b001;
  assign n2272 = n2270 == 3'b000;
  assign n2274 = noi_vol != 4'b1111;
  assign n2276 = noi_vol + 4'b0001;
  assign n2277 = n2274 ? n2276 : noi_vol;
  assign n2279 = noi_vol != 4'b0000;
  assign n2281 = noi_vol - 4'b0001;
  assign n2282 = n2279 ? n2281 : noi_vol;
  assign n2283 = noi_envsgn ? n2277 : n2282;
  assign n2284 = n2286 ? n2283 : noi_vol;
  assign n2285 = n2272 ? noi_envper : n2270;
  assign n2286 = n2272 & n2268;
  assign n2287 = n2268 ? n2285 : noise_noi_envcnt;
  assign n2288 = ~noi_trigger;
  assign n2289 = noi_trigger_r & n2288;
  assign n2290 = n2289 | noi_nr2change;
  assign n2291 = noi_playing & n2290;
  assign n2293 = {4'b0000, noi_vol};
  assign n2295 = n2293 + 8'b00000001;
  assign n2296 = noi_envsgn ? n2295 : n2293;
  assign n2297 = noi_envsgn ^ noi_envsgn_old;
  assign n2299 = 8'b00010000 - n2296;
  assign n2300 = n2297 ? n2299 : n2296;
  assign n2302 = noi_envper != 3'b000;
  assign n2304 = noi_envper_old == 3'b000;
  assign n2305 = n2304 & n2302;
  assign n2307 = n2300 != 8'b00000000;
  assign n2308 = n2307 & n2305;
  assign n2309 = ~noi_envsgn;
  assign n2310 = n2309 & n2308;
  assign n2312 = n2300 - 8'b00000001;
  assign n2313 = n2310 ? n2312 : n2300;
  assign n2315 = noi_envper_old != 3'b000;
  assign n2316 = noi_envsgn & n2315;
  assign n2318 = n2313 - 8'b00000001;
  assign n2319 = n2316 ? n2318 : n2313;
  assign n2320 = n2319[3:0]; // extract
  assign n2321 = n2291 ? n2320 : n2284;
  assign n2323 = noi_trigger | noi_freqchange;
  assign n2325 = n2324[19:5]; // extract
  assign n2328 = noi_div == 3'b000;
  assign n2330 = n2324[1]; // extract
  assign n2331 = n2328 ? 1'b1 : n2330;
  assign n2332 = n2324[0]; // extract
  assign n2333 = {27'b0, noi_freqsh};  // uext
  assign n2334 = {1'b0, n2333};  // uext
  assign n2335 = {n2325, noi_div, n2331, n2332};
  assign n2336 = n2335 << n2334;
  assign n2337 = n2323 ? n2336 : noise_noi_period;
  assign n2338 = n2323 ? n2336 : n2248;
  assign n2339 = ~noi_trigger;
  assign n2340 = n2339 & noi_trigger_r;
  assign n2342 = n2258 == 7'b0000000;
  assign n2343 = en_len_r & noi_lenchk;
  assign n2346 = n2343 ? 7'b0111111 : 7'b1000000;
  assign n2347 = n2353 ? n2346 : n2258;
  assign n2348 = n2340 ? noi_svol : n2321;
  assign n2350 = n2340 ? 1'b1 : n2264;
  assign n2352 = n2340 ? 15'b000000000000000 : n2245;
  assign n2353 = n2342 & n2340;
  assign n2354 = n2340 ? noi_envper : n2287;
  assign n2355 = {noi_svol, noi_envsgn};
  assign n2357 = n2355 == 5'b00000;
  assign n2359 = n2357 ? 1'b0 : n2350;
  assign n2361 = n2223 ? 4'b0000 : n2348;
  assign n2363 = n2223 ? 1'b0 : n2359;
  assign n2365 = n2223 ? 1'b0 : noi_trigger;
  assign n2366 = n2223 ? noise_noi_period : n2337;
  assign n2368 = n2223 ? 20'b00000000000000000000 : n2338;
  assign n2370 = n2223 ? 15'b000000000000000 : n2352;
  assign n2371 = n2223 ? n2225 : n2347;
  assign n2373 = n2223 ? 3'b000 : n2354;
  assign n2375 = n2223 ? 1'b0 : n2246;
  assign n2378 = ce ? n2361 : noi_vol;
  assign n2379 = ce ? n2363 : noi_playing;
  assign n2380 = ce ? n2365 : noi_trigger_r;
  assign n2381 = ce ? n2366 : noise_noi_period;
  assign n2382 = ce ? n2368 : noise_noi_fcnt;
  assign n2383 = ce ? n2370 : noise_noi_lfsr;
  assign n2384 = ce ? n2371 : noise_noi_len;
  assign n2385 = ce ? n2373 : noise_noi_envcnt;
  assign n2386 = ce ? n2375 : noise_noi_out;
  assign n2389 = reset ? n2221 : n2378;
  assign n2390 = reset ? n2220 : n2379;
  assign n2392 = reset ? 1'b0 : n2380;
  assign n2393 = reset ? noise_noi_period : n2381;
  assign n2395 = reset ? 20'b00000000000000000000 : n2382;
  assign n2397 = reset ? 15'b000000000000000 : n2383;
  assign n2399 = reset ? 7'b0000000 : n2384;
  assign n2401 = reset ? 3'b000 : n2385;
  assign n2403 = reset ? 1'b0 : n2386;
  assign n2418 = ~remove_pops;
  tv24_gb_apu_dac sq1_dac (
    .clk(clk),
    .ce(ce),
    .dac_en(sq1_dac_en),
    .dac_invert(n2418),
    .dac_input(sq1_wav),
    .dac_output(sq1_dac_n2419));
  assign n2422 = ~remove_pops;
  tv24_gb_apu_dac sq2_dac (
    .clk(clk),
    .ce(ce),
    .dac_en(sq2_dac_en),
    .dac_invert(n2422),
    .dac_input(sq2_wav),
    .dac_output(sq2_dac_n2423));
  assign n2426 = ~remove_pops;
  tv24_gb_apu_dac wav_dac (
    .clk(clk),
    .ce(ce),
    .dac_en(wav_enable),
    .dac_invert(n2426),
    .dac_input(wav_wav),
    .dac_output(wav_dac_n2427));
  assign n2430 = ~remove_pops;
  tv24_gb_apu_dac noi_dac (
    .clk(clk),
    .ce(ce),
    .dac_en(noi_dac_en),
    .dac_invert(n2430),
    .dac_input(noi_wav),
    .dac_output(noi_dac_n2431));
  assign n2439 = ch_map[0]; // extract
  assign n2441 = {{2{sq1_dac_out[8]}}, sq1_dac_out}; // sext
  assign n2442 = 11'b00000000000 + n2441;
  assign n2444 = n2439 ? n2442 : 11'b00000000000;
  assign n2446 = ch_map[4]; // extract
  assign n2448 = {{2{sq1_dac_out[8]}}, sq1_dac_out}; // sext
  assign n2449 = 11'b00000000000 + n2448;
  assign n2451 = n2446 ? n2449 : 11'b00000000000;
  assign n2453 = ch_map[1]; // extract
  assign n2454 = {{2{sq2_dac_out[8]}}, sq2_dac_out}; // sext
  assign n2455 = n2444 + n2454;
  assign n2456 = n2453 ? n2455 : n2444;
  assign n2457 = ch_map[5]; // extract
  assign n2458 = {{2{sq2_dac_out[8]}}, sq2_dac_out}; // sext
  assign n2459 = n2451 + n2458;
  assign n2460 = n2457 ? n2459 : n2451;
  assign n2461 = ch_map[2]; // extract
  assign n2462 = {{2{wav_dac_out[8]}}, wav_dac_out}; // sext
  assign n2463 = n2456 + n2462;
  assign n2464 = n2461 ? n2463 : n2456;
  assign n2465 = ch_map[6]; // extract
  assign n2466 = {{2{wav_dac_out[8]}}, wav_dac_out}; // sext
  assign n2467 = n2460 + n2466;
  assign n2468 = n2465 ? n2467 : n2460;
  assign n2469 = ch_map[3]; // extract
  assign n2470 = {{2{noi_dac_out[8]}}, noi_dac_out}; // sext
  assign n2471 = n2464 + n2470;
  assign n2472 = n2469 ? n2471 : n2464;
  assign n2473 = ch_map[7]; // extract
  assign n2474 = {{2{noi_dac_out[8]}}, noi_dac_out}; // sext
  assign n2475 = n2468 + n2474;
  assign n2476 = n2473 ? n2475 : n2468;
  assign n2477 = ch_vol[2:0]; // extract
  assign n2479 = {2'b00, n2477};
  assign n2482 = n2479 + 5'b00001;
  assign n2483 = {{5{n2472[10]}}, n2472}; // sext
  assign n2484 = {{11{n2482[4]}}, n2482}; // sext
  assign n2485 = $signed(n2483) * $signed(n2484); // smul
  assign n2487 = n2485 << 31'b0000000000000000000000000000001;
  assign n2488 = remove_pops ? n2487 : n2485;
  assign n2489 = ch_vol[6:4]; // extract
  assign n2491 = {2'b00, n2489};
  assign n2494 = n2491 + 5'b00001;
  assign n2495 = {{5{n2476[10]}}, n2476}; // sext
  assign n2496 = {{11{n2494[4]}}, n2494}; // sext
  assign n2497 = $signed(n2495) * $signed(n2496); // smul
  assign n2499 = n2497 << 31'b0000000000000000000000000000001;
  assign n2500 = remove_pops ? n2499 : n2497;
  assign n2503 = {ireg_savestate_sound1__bus_dout, ireg_savestate_sound2__bus_dout, ireg_savestate_sound3__bus_dout, ireg_savestate_wave1__bus_dout, ireg_savestate_wave2__bus_dout, ireg_savestate_wave1_gbc__bus_dout, ireg_savestate_wave2_gbc__bus_dout};
  assign n2504 = {sq2_envper, sq2_envsgn, sq2_svol, sq2_slen, sq2_duty, sq1_trigger, sq1_lenchk, sq1_freq, sq1_envper, sq1_envsgn, sq1_svol, 6'b000000, sq1_duty, sq1_swshift, sq1_swdir, sq1_swper, 1'b0, en_sweep, en_env, en_len, en_snden4, en_snden2, en_len_r, framecnt, 1'b0};
  assign n2505 = {snd_enable, noi_lenchk, noi_trigger, noi_div, noi_short, noi_freqsh, noi_envper, noi_envsgn, noi_svol, noi_slen, wav_lenchk, wav_trigger, wav_freq, wav_volsh, wav_enable, sq2_trigger, sq2_lenchk, sq2_freq};
  assign n2506 = {noi_vol, noi_playing, wav_access, wav_index, wav_playing, wav_wav_r, 2'b00, sq2_vol, sq2_playing, sq1_vol, sq1_fr2, sq1_playing, sq1_slen, ch_vol, ch_map};
  assign n2507 = {n191, n189, n187, n185, n183, n181, n179, n177, n175, n173, n171, n169, n167, n165, n163, n161};
  assign n2508 = {n192, n190, n188, n186, n184, n182, n180, n178, n176, n174, n172, n170, n168, n166, n164, n162};
  always @(posedge clk)
    n2509 <= n141;
  always @(posedge clk)
    n2510 <= n142;
  always @(posedge clk)
    n2511 <= n143;
  always @(posedge clk)
    n2512 <= n144;
  always @(posedge clk)
    n2513 <= n145;
  always @(posedge clk)
    n2514 <= n146;
  always @(posedge clk)
    n2515 <= n927;
  always @(posedge clk)
    n2516 <= n928;
  always @(posedge clk)
    n2517 <= n929;
  always @(posedge clk)
    n2518 <= n930;
  always @(posedge clk)
    n2519 <= n931;
  always @(posedge clk)
    n2520 <= n932;
  always @(posedge clk)
    n2521 <= n933;
  always @(posedge clk)
    n2522 <= n934;
  always @(posedge clk)
    n2523 <= n1687;
  always @(posedge clk)
    n2524 <= n935;
  always @(posedge clk)
    n2525 <= n936;
  always @(posedge clk)
    n2526 <= n937;
  always @(posedge clk)
    n2527 <= n938;
  always @(posedge clk)
    n2528 <= n939;
  always @(posedge clk)
    n2529 <= n940;
  always @(posedge clk)
    n2530 <= n941;
  always @(posedge clk)
    n2531 <= n1688;
  always @(posedge clk)
    n2532 <= n1689;
  always @(posedge clk)
    n2533 <= n942;
  always @(posedge clk)
    n2534 <= n943;
  always @(posedge clk)
    n2535 <= n944;
  always @(posedge clk)
    n2536 <= n1690;
  always @(posedge clk)
    n2537 <= n1691;
  always @(posedge clk)
    n2538 <= n1693;
  always @(posedge clk)
    n2539 <= n1997;
  always @(posedge clk)
    n2540 <= n945;
  always @(posedge clk)
    n2541 <= n946;
  always @(posedge clk)
    n2542 <= n947;
  always @(posedge clk)
    n2543 <= n948;
  always @(posedge clk)
    n2544 <= n949;
  always @(posedge clk)
    n2545 <= n950;
  always @(posedge clk)
    n2546 <= n951;
  always @(posedge clk)
    n2547 <= n952;
  always @(posedge clk)
    n2548 <= n953;
  always @(posedge clk)
    n2549 <= n954;
  always @(posedge clk)
    n2550 <= n955;
  always @(posedge clk)
    n2551 <= n956;
  always @(posedge clk)
    n2552 <= n957;
  always @(posedge clk)
    n2553 <= n1998;
  always @(posedge clk)
    n2554 <= n1999;
  always @(posedge clk)
    n2555 <= n2001;
  always @(posedge clk)
    n2556 <= n958;
  always @(posedge clk)
    n2557 <= n959;
  always @(posedge clk)
    n2558 <= n960;
  always @(posedge clk)
    n2559 <= n961;
  always @(posedge clk)
    n2560 <= n962;
  always @(posedge clk)
    n2561 <= n963;
  always @(posedge clk)
    n2562 <= n964;
  always @(posedge clk)
    n2563 <= n965;
  always @(posedge clk)
    n2564 <= n2173;
  always @(posedge clk)
    n2565 <= n2174;
  always @(posedge clk)
    n2566 <= n2175;
  always @(posedge clk)
    n2567 <= n966;
  always @(posedge clk)
    n2568 <= n2176;
  always @(posedge clk)
    n2569 <= n967;
  always @(posedge clk)
    n2570 <= n968;
  always @(posedge clk)
    n2571 <= n969;
  always @(posedge clk)
    n2572 <= n970;
  always @(posedge clk)
    n2573 <= n971;
  always @(posedge clk)
    n2574 <= n972;
  always @(posedge clk)
    n2575 <= n973;
  always @(posedge clk)
    n2576 <= n974;
  always @(posedge clk)
    n2577 <= n975;
  always @(posedge clk)
    n2578 <= n976;
  always @(posedge clk)
    n2579 <= n977;
  always @(posedge clk)
    n2580 <= n978;
  always @(posedge clk)
    n2581 <= n979;
  always @(posedge clk)
    n2582 <= n980;
  always @(posedge clk)
    n2583 <= n981;
  always @(posedge clk)
    n2584 <= n2389;
  always @(posedge clk)
    n2585 <= n2390;
  always @(posedge clk)
    n2586 <= n982;
  always @(posedge clk)
    n2587 <= n983;
  always @(posedge clk)
    n2588 <= n147;
  initial
    n2588 = 3'b000;
  always @(posedge clk)
    n2589 <= n1695;
  always @(posedge clk)
    n2590 <= n2003;
  always @(posedge clk)
    n2591 <= n2178;
  always @(posedge clk)
    n2592 <= n2392;
  always @(posedge clk)
    n2593 <= n985;
  always @(posedge clk)
    n2594 <= n149;
  always @(posedge clk)
    n2595 <= n987;
  always @(posedge clk)
    n2596 <= n989;
  always @(posedge clk)
    n2597 <= n991;
  always @(posedge clk)
    n2598 <= n993;
  always @(posedge clk)
    n2599 <= n1697;
  always @(posedge clk)
    n2600 <= n1699;
  initial
    n2600 = 3'b000;
  always @(posedge clk)
    n2601 <= n1701;
  always @(posedge clk)
    n2602 <= n1703;
  always @(posedge clk)
    n2603 <= n1705;
  always @(posedge clk)
    n2604 <= n1709;
  always @(posedge clk)
    n2605 <= n1711;
  always @(posedge clk)
    n2606 <= n1713;
  always @(posedge clk)
    n2607 <= n1715;
  always @(posedge clk)
    n2608 <= n1717;
  always @(posedge clk)
    n2609 <= n1719;
  always @(posedge clk)
    n2610 <= n1721;
  always @(posedge clk)
    n2611 <= n2005;
  always @(posedge clk)
    n2612 <= n2007;
  initial
    n2612 = 3'b000;
  always @(posedge clk)
    n2613 <= n2009;
  always @(posedge clk)
    n2614 <= n2011;
  always @(posedge clk)
    n2615 <= n2013;
  always @(posedge clk)
    n2616 <= n2015;
  always @(posedge clk)
    n2617 <= n2180;
  always @(posedge clk)
    n2618 <= n2182;
  always @(posedge clk)
    n2619 <= n2184;
  always @(posedge clk)
    n2620 <= n2188;
  always @(posedge clk)
    n2621 <= n2393;
  always @(posedge clk)
    n2622 <= n2395;
  always @(posedge clk)
    n2623 <= n2397;
  always @(posedge clk)
    n2624 <= n2399;
  always @(posedge clk)
    n2625 <= n2401;
  always @(posedge clk)
    n2626 <= n2403;
  reg n2627[7:0] ; // memory
  initial begin
    n2627[7] = 1'b1;
    n2627[6] = 1'b0;
    n2627[5] = 1'b0;
    n2627[4] = 1'b0;
    n2627[3] = 1'b0;
    n2627[2] = 1'b0;
    n2627[1] = 1'b0;
    n2627[0] = 1'b0;
    end
  assign n2629 = n2627[n1305];
  reg n2630[7:0] ; // memory
  initial begin
    n2630[7] = 1'b1;
    n2630[6] = 1'b0;
    n2630[5] = 1'b0;
    n2630[4] = 1'b0;
    n2630[3] = 1'b0;
    n2630[2] = 1'b0;
    n2630[1] = 1'b0;
    n2630[0] = 1'b1;
    end
  assign n2632 = n2630[n1305];
  reg n2633[7:0] ; // memory
  initial begin
    n2633[7] = 1'b1;
    n2633[6] = 1'b1;
    n2633[5] = 1'b1;
    n2633[4] = 1'b0;
    n2633[3] = 1'b0;
    n2633[2] = 1'b0;
    n2633[1] = 1'b0;
    n2633[0] = 1'b1;
    end
  assign n2635 = n2633[n1305];
  reg n2636[7:0] ; // memory
  initial begin
    n2636[7] = 1'b0;
    n2636[6] = 1'b1;
    n2636[5] = 1'b1;
    n2636[4] = 1'b1;
    n2636[3] = 1'b1;
    n2636[2] = 1'b1;
    n2636[1] = 1'b1;
    n2636[0] = 1'b0;
    end
  assign n2638 = n2636[n1305];
  reg n2639[7:0] ; // memory
  initial begin
    n2639[7] = 1'b1;
    n2639[6] = 1'b0;
    n2639[5] = 1'b0;
    n2639[4] = 1'b0;
    n2639[3] = 1'b0;
    n2639[2] = 1'b0;
    n2639[1] = 1'b0;
    n2639[0] = 1'b0;
    end
  assign n2641 = n2639[n1789];
  reg n2642[7:0] ; // memory
  initial begin
    n2642[7] = 1'b1;
    n2642[6] = 1'b0;
    n2642[5] = 1'b0;
    n2642[4] = 1'b0;
    n2642[3] = 1'b0;
    n2642[2] = 1'b0;
    n2642[1] = 1'b0;
    n2642[0] = 1'b1;
    end
  assign n2644 = n2642[n1789];
  reg n2645[7:0] ; // memory
  initial begin
    n2645[7] = 1'b1;
    n2645[6] = 1'b1;
    n2645[5] = 1'b1;
    n2645[4] = 1'b0;
    n2645[3] = 1'b0;
    n2645[2] = 1'b0;
    n2645[1] = 1'b0;
    n2645[0] = 1'b1;
    end
  assign n2647 = n2645[n1789];
  reg n2648[7:0] ; // memory
  initial begin
    n2648[7] = 1'b0;
    n2648[6] = 1'b1;
    n2648[5] = 1'b1;
    n2648[4] = 1'b1;
    n2648[3] = 1'b1;
    n2648[2] = 1'b1;
    n2648[1] = 1'b1;
    n2648[0] = 1'b0;
    end
  assign n2650 = n2648[n1789];
  assign n2651 = n607[4]; // extract
  assign n2652 = ~n2651;
  assign n2653 = n607[3]; // extract
  assign n2654 = ~n2653;
  assign n2655 = n2652 & n2654;
  assign n2656 = n2652 & n2653;
  assign n2657 = n2651 & n2654;
  assign n2658 = n2651 & n2653;
  assign n2659 = n607[2]; // extract
  assign n2660 = ~n2659;
  assign n2661 = n2655 & n2660;
  assign n2662 = n2655 & n2659;
  assign n2663 = n2656 & n2660;
  assign n2664 = n2656 & n2659;
  assign n2665 = n2657 & n2660;
  assign n2666 = n2657 & n2659;
  assign n2667 = n2658 & n2660;
  assign n2668 = n2658 & n2659;
  assign n2669 = n607[1]; // extract
  assign n2670 = ~n2669;
  assign n2671 = n2661 & n2670;
  assign n2672 = n2661 & n2669;
  assign n2673 = n2662 & n2670;
  assign n2674 = n2662 & n2669;
  assign n2675 = n2663 & n2670;
  assign n2676 = n2663 & n2669;
  assign n2677 = n2664 & n2670;
  assign n2678 = n2664 & n2669;
  assign n2679 = n2665 & n2670;
  assign n2680 = n2665 & n2669;
  assign n2681 = n2666 & n2670;
  assign n2682 = n2666 & n2669;
  assign n2683 = n2667 & n2670;
  assign n2684 = n2667 & n2669;
  assign n2685 = n2668 & n2670;
  assign n2686 = n2668 & n2669;
  assign n2687 = n607[0]; // extract
  assign n2688 = ~n2687;
  assign n2689 = n2671 & n2688;
  assign n2690 = n2671 & n2687;
  assign n2691 = n2672 & n2688;
  assign n2692 = n2672 & n2687;
  assign n2693 = n2673 & n2688;
  assign n2694 = n2673 & n2687;
  assign n2695 = n2674 & n2688;
  assign n2696 = n2674 & n2687;
  assign n2697 = n2675 & n2688;
  assign n2698 = n2675 & n2687;
  assign n2699 = n2676 & n2688;
  assign n2700 = n2676 & n2687;
  assign n2701 = n2677 & n2688;
  assign n2702 = n2677 & n2687;
  assign n2703 = n2678 & n2688;
  assign n2704 = n2678 & n2687;
  assign n2705 = n2679 & n2688;
  assign n2706 = n2679 & n2687;
  assign n2707 = n2680 & n2688;
  assign n2708 = n2680 & n2687;
  assign n2709 = n2681 & n2688;
  assign n2710 = n2681 & n2687;
  assign n2711 = n2682 & n2688;
  assign n2712 = n2682 & n2687;
  assign n2713 = n2683 & n2688;
  assign n2714 = n2683 & n2687;
  assign n2715 = n2684 & n2688;
  assign n2716 = n2684 & n2687;
  assign n2717 = n2685 & n2688;
  assign n2718 = n2685 & n2687;
  assign n2719 = n2686 & n2688;
  assign n2720 = n2686 & n2687;
  assign n2721 = wav_ram[3:0]; // extract
  assign n2722 = n2689 ? n609 : n2721;
  assign n2723 = wav_ram[7:4]; // extract
  assign n2724 = n2690 ? n609 : n2723;
  assign n2725 = wav_ram[11:8]; // extract
  assign n2726 = n2691 ? n609 : n2725;
  assign n2727 = wav_ram[15:12]; // extract
  assign n2728 = n2692 ? n609 : n2727;
  assign n2729 = wav_ram[19:16]; // extract
  assign n2730 = n2693 ? n609 : n2729;
  assign n2731 = wav_ram[23:20]; // extract
  assign n2732 = n2694 ? n609 : n2731;
  assign n2733 = wav_ram[27:24]; // extract
  assign n2734 = n2695 ? n609 : n2733;
  assign n2735 = wav_ram[31:28]; // extract
  assign n2736 = n2696 ? n609 : n2735;
  assign n2737 = wav_ram[35:32]; // extract
  assign n2738 = n2697 ? n609 : n2737;
  assign n2739 = wav_ram[39:36]; // extract
  assign n2740 = n2698 ? n609 : n2739;
  assign n2741 = wav_ram[43:40]; // extract
  assign n2742 = n2699 ? n609 : n2741;
  assign n2743 = wav_ram[47:44]; // extract
  assign n2744 = n2700 ? n609 : n2743;
  assign n2745 = wav_ram[51:48]; // extract
  assign n2746 = n2701 ? n609 : n2745;
  assign n2747 = wav_ram[55:52]; // extract
  assign n2748 = n2702 ? n609 : n2747;
  assign n2749 = wav_ram[59:56]; // extract
  assign n2750 = n2703 ? n609 : n2749;
  assign n2751 = wav_ram[63:60]; // extract
  assign n2752 = n2704 ? n609 : n2751;
  assign n2753 = wav_ram[67:64]; // extract
  assign n2754 = n2705 ? n609 : n2753;
  assign n2755 = wav_ram[71:68]; // extract
  assign n2756 = n2706 ? n609 : n2755;
  assign n2757 = wav_ram[75:72]; // extract
  assign n2758 = n2707 ? n609 : n2757;
  assign n2759 = wav_ram[79:76]; // extract
  assign n2760 = n2708 ? n609 : n2759;
  assign n2761 = wav_ram[83:80]; // extract
  assign n2762 = n2709 ? n609 : n2761;
  assign n2763 = wav_ram[87:84]; // extract
  assign n2764 = n2710 ? n609 : n2763;
  assign n2765 = wav_ram[91:88]; // extract
  assign n2766 = n2711 ? n609 : n2765;
  assign n2767 = wav_ram[95:92]; // extract
  assign n2768 = n2712 ? n609 : n2767;
  assign n2769 = wav_ram[99:96]; // extract
  assign n2770 = n2713 ? n609 : n2769;
  assign n2771 = wav_ram[103:100]; // extract
  assign n2772 = n2714 ? n609 : n2771;
  assign n2773 = wav_ram[107:104]; // extract
  assign n2774 = n2715 ? n609 : n2773;
  assign n2775 = wav_ram[111:108]; // extract
  assign n2776 = n2716 ? n609 : n2775;
  assign n2777 = wav_ram[115:112]; // extract
  assign n2778 = n2717 ? n609 : n2777;
  assign n2779 = wav_ram[119:116]; // extract
  assign n2780 = n2718 ? n609 : n2779;
  assign n2781 = wav_ram[123:120]; // extract
  assign n2782 = n2719 ? n609 : n2781;
  assign n2783 = wav_ram[127:124]; // extract
  assign n2784 = n2720 ? n609 : n2783;
  assign n2785 = {n2784, n2782, n2780, n2778, n2776, n2774, n2772, n2770, n2768, n2766, n2764, n2762, n2760, n2758, n2756, n2754, n2752, n2750, n2748, n2746, n2744, n2742, n2740, n2738, n2736, n2734, n2732, n2730, n2728, n2726, n2724, n2722};
  assign n2786 = n616[4]; // extract
  assign n2787 = ~n2786;
  assign n2788 = n616[3]; // extract
  assign n2789 = ~n2788;
  assign n2790 = n2787 & n2789;
  assign n2791 = n2787 & n2788;
  assign n2792 = n2786 & n2789;
  assign n2793 = n2786 & n2788;
  assign n2794 = n616[2]; // extract
  assign n2795 = ~n2794;
  assign n2796 = n2790 & n2795;
  assign n2797 = n2790 & n2794;
  assign n2798 = n2791 & n2795;
  assign n2799 = n2791 & n2794;
  assign n2800 = n2792 & n2795;
  assign n2801 = n2792 & n2794;
  assign n2802 = n2793 & n2795;
  assign n2803 = n2793 & n2794;
  assign n2804 = n616[1]; // extract
  assign n2805 = ~n2804;
  assign n2806 = n2796 & n2805;
  assign n2807 = n2796 & n2804;
  assign n2808 = n2797 & n2805;
  assign n2809 = n2797 & n2804;
  assign n2810 = n2798 & n2805;
  assign n2811 = n2798 & n2804;
  assign n2812 = n2799 & n2805;
  assign n2813 = n2799 & n2804;
  assign n2814 = n2800 & n2805;
  assign n2815 = n2800 & n2804;
  assign n2816 = n2801 & n2805;
  assign n2817 = n2801 & n2804;
  assign n2818 = n2802 & n2805;
  assign n2819 = n2802 & n2804;
  assign n2820 = n2803 & n2805;
  assign n2821 = n2803 & n2804;
  assign n2822 = n616[0]; // extract
  assign n2823 = ~n2822;
  assign n2824 = n2806 & n2823;
  assign n2825 = n2806 & n2822;
  assign n2826 = n2807 & n2823;
  assign n2827 = n2807 & n2822;
  assign n2828 = n2808 & n2823;
  assign n2829 = n2808 & n2822;
  assign n2830 = n2809 & n2823;
  assign n2831 = n2809 & n2822;
  assign n2832 = n2810 & n2823;
  assign n2833 = n2810 & n2822;
  assign n2834 = n2811 & n2823;
  assign n2835 = n2811 & n2822;
  assign n2836 = n2812 & n2823;
  assign n2837 = n2812 & n2822;
  assign n2838 = n2813 & n2823;
  assign n2839 = n2813 & n2822;
  assign n2840 = n2814 & n2823;
  assign n2841 = n2814 & n2822;
  assign n2842 = n2815 & n2823;
  assign n2843 = n2815 & n2822;
  assign n2844 = n2816 & n2823;
  assign n2845 = n2816 & n2822;
  assign n2846 = n2817 & n2823;
  assign n2847 = n2817 & n2822;
  assign n2848 = n2818 & n2823;
  assign n2849 = n2818 & n2822;
  assign n2850 = n2819 & n2823;
  assign n2851 = n2819 & n2822;
  assign n2852 = n2820 & n2823;
  assign n2853 = n2820 & n2822;
  assign n2854 = n2821 & n2823;
  assign n2855 = n2821 & n2822;
  assign n2856 = n2785[3:0]; // extract
  assign n2857 = n2824 ? n618 : n2856;
  assign n2858 = n2785[7:4]; // extract
  assign n2859 = n2825 ? n618 : n2858;
  assign n2860 = n2785[11:8]; // extract
  assign n2861 = n2826 ? n618 : n2860;
  assign n2862 = n2785[15:12]; // extract
  assign n2863 = n2827 ? n618 : n2862;
  assign n2864 = n2785[19:16]; // extract
  assign n2865 = n2828 ? n618 : n2864;
  assign n2866 = n2785[23:20]; // extract
  assign n2867 = n2829 ? n618 : n2866;
  assign n2868 = n2785[27:24]; // extract
  assign n2869 = n2830 ? n618 : n2868;
  assign n2870 = n2785[31:28]; // extract
  assign n2871 = n2831 ? n618 : n2870;
  assign n2872 = n2785[35:32]; // extract
  assign n2873 = n2832 ? n618 : n2872;
  assign n2874 = n2785[39:36]; // extract
  assign n2875 = n2833 ? n618 : n2874;
  assign n2876 = n2785[43:40]; // extract
  assign n2877 = n2834 ? n618 : n2876;
  assign n2878 = n2785[47:44]; // extract
  assign n2879 = n2835 ? n618 : n2878;
  assign n2880 = n2785[51:48]; // extract
  assign n2881 = n2836 ? n618 : n2880;
  assign n2882 = n2785[55:52]; // extract
  assign n2883 = n2837 ? n618 : n2882;
  assign n2884 = n2785[59:56]; // extract
  assign n2885 = n2838 ? n618 : n2884;
  assign n2886 = n2785[63:60]; // extract
  assign n2887 = n2839 ? n618 : n2886;
  assign n2888 = n2785[67:64]; // extract
  assign n2889 = n2840 ? n618 : n2888;
  assign n2890 = n2785[71:68]; // extract
  assign n2891 = n2841 ? n618 : n2890;
  assign n2892 = n2785[75:72]; // extract
  assign n2893 = n2842 ? n618 : n2892;
  assign n2894 = n2785[79:76]; // extract
  assign n2895 = n2843 ? n618 : n2894;
  assign n2896 = n2785[83:80]; // extract
  assign n2897 = n2844 ? n618 : n2896;
  assign n2898 = n2785[87:84]; // extract
  assign n2899 = n2845 ? n618 : n2898;
  assign n2900 = n2785[91:88]; // extract
  assign n2901 = n2846 ? n618 : n2900;
  assign n2902 = n2785[95:92]; // extract
  assign n2903 = n2847 ? n618 : n2902;
  assign n2904 = n2785[99:96]; // extract
  assign n2905 = n2848 ? n618 : n2904;
  assign n2906 = n2785[103:100]; // extract
  assign n2907 = n2849 ? n618 : n2906;
  assign n2908 = n2785[107:104]; // extract
  assign n2909 = n2850 ? n618 : n2908;
  assign n2910 = n2785[111:108]; // extract
  assign n2911 = n2851 ? n618 : n2910;
  assign n2912 = n2785[115:112]; // extract
  assign n2913 = n2852 ? n618 : n2912;
  assign n2914 = n2785[119:116]; // extract
  assign n2915 = n2853 ? n618 : n2914;
  assign n2916 = n2785[123:120]; // extract
  assign n2917 = n2854 ? n618 : n2916;
  assign n2918 = n2785[127:124]; // extract
  assign n2919 = n2855 ? n618 : n2918;
  assign n2920 = {n2919, n2917, n2915, n2913, n2911, n2909, n2907, n2905, n2903, n2901, n2899, n2897, n2895, n2893, n2891, n2889, n2887, n2885, n2883, n2881, n2879, n2877, n2875, n2873, n2871, n2869, n2867, n2865, n2863, n2861, n2859, n2857};
  assign n2921 = wav_ram[n1150 * 4 +: 4]; //(Bmux)
  assign n2922 = wav_ram[n1158 * 4 +: 4]; //(Bmux)
  assign n2923 = wav_ram[n2097 * 4 +: 4]; //(Bmux)
endmodule
