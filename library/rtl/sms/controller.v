// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module controller_Brtl
  (input  clk,
   input  reset,
   input  clkena,
   input  [4:0] slot,
   input  [1:0] stage,
   input  wr,
   input  [7:0] addr,
   input  [7:0] data,
   output am,
   output pm,
   output wf,
   output [3:0] ml,
   output [6:0] tl,
   output [2:0] fb,
   output [3:0] ar,
   output [3:0] dr,
   output [3:0] sl,
   output [3:0] rr,
   output [2:0] blk,
   output [8:0] fnum,
   output [3:0] rks,
   output key,
   output rhythm,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [35:0] inst_cache;
  wire [5:0] slot_voice_addr;
  wire [35:0] slot_voice_data;
  wire user_voice_wr;
  wire [5:0] user_voice_addr;
  wire [35:0] user_voice_rdata;
  wire [35:0] user_voice_wdata;
  wire regs_wr;
  wire [3:0] regs_addr;
  wire [23:0] regs_rdata;
  wire [23:0] regs_wdata;
  wire [7:0] rflag;
  wire [3:0] w_channel;
  wire [31:0] ss_local_data;
  wire [31:0] ss_u_register_memory_data;
  wire ss_u_register_memory_ready;
  wire [31:0] ss_vmem_data;
  wire ss_vmem_ready;
  wire [23:0] u_register_memory_n9820;
  wire [31:0] u_register_memory_n9821;
  wire u_register_memory_n9822;
  wire [35:0] vmem_n9829;
  wire [35:0] vmem_n9830;
  wire [31:0] vmem_n9831;
  wire vmem_n9832;
  wire \vmem.odata[am] ;
  wire \vmem.odata[pm] ;
  wire \vmem.odata[eg] ;
  wire \vmem.odata[kr] ;
  wire [3:0] \vmem.odata[ml] ;
  wire [1:0] \vmem.odata[kl] ;
  wire [5:0] \vmem.odata[tl] ;
  wire \vmem.odata[wf] ;
  wire [2:0] \vmem.odata[fb] ;
  wire [3:0] \vmem.odata[ar] ;
  wire [3:0] \vmem.odata[dr] ;
  wire [3:0] \vmem.odata[sl] ;
  wire [3:0] \vmem.odata[rr] ;
  wire \vmem.rodata[am] ;
  wire \vmem.rodata[pm] ;
  wire \vmem.rodata[eg] ;
  wire \vmem.rodata[kr] ;
  wire [3:0] \vmem.rodata[ml] ;
  wire [1:0] \vmem.rodata[kl] ;
  wire [5:0] \vmem.rodata[tl] ;
  wire \vmem.rodata[wf] ;
  wire [2:0] \vmem.rodata[fb] ;
  wire [3:0] \vmem.rodata[ar] ;
  wire [3:0] \vmem.rodata[dr] ;
  wire [3:0] \vmem.rodata[sl] ;
  wire [3:0] \vmem.rodata[rr] ;
  wire n9833;
  wire n9834;
  wire n9835;
  wire n9836;
  wire [3:0] n9837;
  wire [1:0] n9838;
  wire [5:0] n9839;
  wire n9840;
  wire [2:0] n9841;
  wire [3:0] n9842;
  wire [3:0] n9843;
  wire [3:0] n9844;
  wire [3:0] n9845;
  wire [35:0] n9846;
  wire [35:0] n9848;
  wire n9856_kflag;
  wire n9856_extra_mode;
  wire [5:0] n9856_vindex;
  wire n9895;
  wire n9896;
  wire [3:0] n9897;
  wire [3:0] n9899;
  wire [3:0] n9901;
  wire [3:0] n9903;
  wire [3:0] n9905;
  wire [3:0] n9907;
  wire [3:0] n9909;
  wire [3:0] n9911;
  wire [3:0] n9913;
  wire n9922;
  wire n9923;
  wire [1:0] n9924;
  wire n9925;
  wire [2:0] n9926;
  wire n9927;
  wire [3:0] n9928;
  wire [3:0] n9929;
  wire [7:0] n9930;
  wire [1:0] n9931;
  wire [9:0] n9932;
  wire [5:0] n9933;
  wire [15:0] n9934;
  wire n9935;
  wire [16:0] n9936;
  wire [2:0] n9937;
  wire [19:0] n9938;
  wire [3:0] n9939;
  wire [23:0] n9940;
  wire [3:0] n9941;
  wire [27:0] n9942;
  wire [3:0] n9943;
  wire [31:0] n9944;
  wire [3:0] n9945;
  wire [35:0] n9946;
  wire [31:0] n9948;
  wire [35:0] n9949;
  wire [31:0] n9950;
  wire n9952;
  wire [35:0] n9953;
  wire [3:0] n9954;
  wire n9955;
  wire n9957;
  wire [31:0] n9958;
  wire n9960;
  wire [3:0] n9961;
  wire [7:0] n9962;
  wire [13:0] n9963;
  wire [21:0] n9964;
  wire n9966;
  wire [5:0] n9967;
  wire n9969;
  wire n9970;
  wire n9972;
  wire [5:0] n9973;
  wire [3:0] n9974;
  wire [3:0] n9975;
  wire [3:0] n9976;
  reg [3:0] n9978;
  wire n9979;
  wire n9980;
  wire n9981;
  wire n9982;
  wire n9983;
  reg n9985;
  wire n9986;
  wire n9987;
  wire n9988;
  wire n9989;
  wire n9990;
  wire n9991;
  reg n9993;
  wire n9994;
  wire n9995;
  wire n9996;
  wire n9997;
  wire n9998;
  reg n10000;
  wire n10001;
  wire n10002;
  wire n10003;
  wire n10004;
  wire n10005;
  reg n10007;
  wire n10008;
  wire n10009;
  wire n10010;
  wire n10011;
  wire n10012;
  reg n10014;
  wire [1:0] n10015;
  wire [1:0] n10016;
  wire [1:0] n10017;
  wire [1:0] n10018;
  wire [1:0] n10019;
  wire [1:0] n10020;
  reg [1:0] n10022;
  wire [1:0] n10023;
  wire [1:0] n10024;
  wire [1:0] n10025;
  wire [1:0] n10026;
  wire [1:0] n10027;
  wire [1:0] n10028;
  reg [1:0] n10030;
  wire n10031;
  wire n10032;
  wire n10033;
  wire n10034;
  wire n10035;
  wire n10036;
  reg n10038;
  wire n10039;
  wire n10040;
  wire n10041;
  wire n10042;
  wire n10043;
  reg n10045;
  wire n10046;
  wire n10047;
  wire n10048;
  wire n10049;
  wire n10050;
  reg n10052;
  wire [3:0] n10053;
  wire [3:0] n10054;
  wire [3:0] n10055;
  wire [3:0] n10056;
  wire [3:0] n10057;
  reg [3:0] n10059;
  wire [2:0] n10060;
  wire [2:0] n10061;
  wire [2:0] n10062;
  wire [2:0] n10063;
  reg [2:0] n10065;
  wire n10066;
  wire n10067;
  wire n10068;
  wire n10069;
  wire n10070;
  reg n10072;
  wire n10073;
  wire n10074;
  wire n10075;
  wire n10076;
  reg n10078;
  wire n10079;
  wire n10080;
  wire n10081;
  wire n10082;
  reg n10084;
  wire n10085;
  wire n10086;
  wire n10087;
  wire n10088;
  reg n10090;
  wire n10091;
  wire n10092;
  wire n10093;
  reg n10095;
  wire [2:0] n10096;
  wire [2:0] n10097;
  wire [2:0] n10098;
  reg [2:0] n10100;
  wire n10101;
  wire n10102;
  reg n10104;
  wire [31:0] n10105;
  wire [31:0] n10107;
  wire [31:0] n10108;
  wire [35:0] n10109;
  wire [3:0] n10110;
  wire [35:0] n10112;
  wire [3:0] n10113;
  wire [35:0] n10115;
  wire [3:0] n10116;
  wire [35:0] n10118;
  wire [3:0] n10119;
  wire [35:0] n10121;
  wire [3:0] n10122;
  wire [35:0] n10124;
  wire [3:0] n10125;
  wire [35:0] n10127;
  wire [3:0] n10128;
  wire [35:0] n10130;
  wire [3:0] n10131;
  wire [35:0] n10133;
  wire [3:0] n10134;
  wire n10137;
  wire [3:0] n10138;
  wire [35:0] n10139;
  wire [3:0] n10140;
  wire [35:0] n10142;
  wire [3:0] n10143;
  wire [35:0] n10145;
  wire [3:0] n10146;
  wire [35:0] n10148;
  wire [3:0] n10149;
  wire [35:0] n10151;
  wire [3:0] n10152;
  wire [35:0] n10154;
  wire [3:0] n10155;
  wire [35:0] n10157;
  wire [3:0] n10158;
  wire [35:0] n10160;
  wire [3:0] n10161;
  wire [35:0] n10163;
  wire [3:0] n10164;
  wire [3:0] n10166;
  wire [5:0] n10167;
  wire n10169;
  wire [4:0] n10170;
  wire [5:0] n10171;
  wire n10173;
  wire n10175;
  wire [3:0] n10181;
  wire [35:0] n10182;
  wire n10183;
  wire [3:0] n10184;
  wire [35:0] n10185;
  wire n10186;
  wire [3:0] n10187;
  wire [35:0] n10188;
  wire n10189;
  wire [3:0] n10190;
  wire [35:0] n10191;
  wire n10192;
  wire [3:0] n10193;
  wire [35:0] n10194;
  wire [3:0] n10195;
  wire [3:0] n10196;
  wire [35:0] n10197;
  wire [1:0] n10198;
  wire [3:0] n10199;
  wire [35:0] n10200;
  wire [5:0] n10201;
  wire [3:0] n10202;
  wire [35:0] n10203;
  wire n10204;
  wire [3:0] n10205;
  wire [35:0] n10206;
  wire [2:0] n10207;
  wire [3:0] n10208;
  wire [35:0] n10209;
  wire [3:0] n10210;
  wire [3:0] n10211;
  wire [35:0] n10212;
  wire [3:0] n10213;
  wire [3:0] n10214;
  wire [35:0] n10215;
  wire [3:0] n10216;
  wire [3:0] n10217;
  wire [35:0] n10218;
  wire [3:0] n10219;
  wire [35:0] n10220;
  wire n10222;
  wire [3:0] n10223;
  wire [31:0] n10229;
  wire [35:0] n10230;
  wire n10231;
  wire [31:0] n10232;
  wire [35:0] n10233;
  wire n10234;
  wire [31:0] n10235;
  wire [35:0] n10236;
  wire n10237;
  wire [31:0] n10238;
  wire [35:0] n10239;
  wire n10240;
  wire [31:0] n10241;
  wire [35:0] n10242;
  wire [3:0] n10243;
  wire [31:0] n10244;
  wire [35:0] n10245;
  wire [1:0] n10246;
  wire [31:0] n10247;
  wire [35:0] n10248;
  wire [5:0] n10249;
  wire [31:0] n10250;
  wire [35:0] n10251;
  wire n10252;
  wire [31:0] n10253;
  wire [35:0] n10254;
  wire [2:0] n10255;
  wire [31:0] n10256;
  wire [35:0] n10257;
  wire [3:0] n10258;
  wire [31:0] n10259;
  wire [35:0] n10260;
  wire [3:0] n10261;
  wire [31:0] n10262;
  wire [35:0] n10263;
  wire [3:0] n10264;
  wire [31:0] n10265;
  wire [35:0] n10266;
  wire [3:0] n10267;
  wire [35:0] n10268;
  wire n10269;
  wire [13:0] n10271;
  wire [7:0] n10272;
  wire [23:0] n10273;
  wire n10275;
  wire [5:0] n10276;
  wire [1:0] n10277;
  wire [7:0] n10278;
  wire n10279;
  wire n10280;
  wire n10281;
  wire [3:0] n10282;
  wire [6:0] n10283;
  wire [2:0] n10284;
  wire [3:0] n10285;
  wire [3:0] n10286;
  wire n10288;
  wire [3:0] n10289;
  wire [3:0] n10290;
  wire [2:0] n10291;
  wire [8:0] n10292;
  wire [3:0] n10293;
  wire n10294;
  wire n10295;
  wire n10296;
  wire n10297;
  wire [4:0] n10298;
  wire [5:0] n10299;
  wire n10302;
  wire [5:0] n10303;
  reg n10304;
  reg n10305;
  reg n10306;
  reg [3:0] n10307;
  reg [6:0] n10308;
  reg [2:0] n10309;
  reg [3:0] n10310;
  reg [3:0] n10311;
  reg [3:0] n10312;
  reg [3:0] n10313;
  reg [2:0] n10314;
  reg [8:0] n10315;
  reg [3:0] n10316;
  reg n10317;
  reg n10318;
  wire [3:0] n10319;
  reg [3:0] n10320;
  wire [3:0] n10321;
  reg [3:0] n10322;
  wire [3:0] n10323;
  reg [3:0] n10324;
  wire [3:0] n10325;
  reg [3:0] n10326;
  wire [3:0] n10327;
  reg [3:0] n10328;
  wire [3:0] n10329;
  reg [3:0] n10330;
  wire [3:0] n10331;
  reg [3:0] n10332;
  wire [3:0] n10333;
  reg [3:0] n10334;
  wire [3:0] n10335;
  reg [3:0] n10336;
  reg [5:0] n10337;
  reg n10338;
  reg [5:0] n10339;
  reg [35:0] n10340;
  reg n10341;
  reg [3:0] n10342;
  reg [23:0] n10343;
  reg [7:0] n10344;
  reg n10345;
  reg [5:0] n10346;
  wire n10386;
  wire n10387;
  wire n10388;
  wire [3:0] n10389;
  wire [6:0] n10390;
  wire [2:0] n10391;
  wire [3:0] n10392;
  wire [3:0] n10393;
  wire [3:0] n10394;
  wire [3:0] n10395;
  wire [2:0] n10396;
  wire [8:0] n10397;
  wire [3:0] n10398;
  wire n10399;
  wire n10400;
  wire [35:0] n10401;
  wire [35:0] n10402;
  wire [5:0] n10403;
  wire n10404;
  wire [5:0] n10405;
  wire [35:0] n10406;
  wire n10407;
  wire [3:0] n10408;
  wire [23:0] n10409;
  wire [7:0] n10410;
  wire n10411;
  wire [5:0] n10412;
  wire n10449;
  wire n10450;
  wire n10451;
  wire n10452;
  wire n10453;
  wire n10454;
  wire n10455;
  wire n10456;
  wire n10457;
  wire n10458;
  wire n10459;
  wire n10460;
  wire n10461;
  wire n10462;
  wire n10463;
  wire n10464;
  wire n10465;
  wire n10466;
  wire n10467;
  wire n10468;
  wire n10469;
  wire n10470;
  wire n10471;
  wire n10472;
  wire n10473;
  wire n10474;
  wire [31:0] n10505;
  wire n10507;
  wire n10509;
  wire [3:0] n10510;
  wire [3:0] n10511;
  wire n10512;
  wire n10514;
  wire n10515;
  wire n10517;
  wire n10518;
  wire [31:0] n10519;
  wire [31:0] n10521;
  wire [31:0] n10523;
  wire [5:0] n10524;
  wire [31:0] n10525;
  wire [31:0] n10527;
  wire [3:0] n10528;
  wire [3:0] n10530;
  wire [31:0] n10533;
  wire [31:0] n10535;
  wire [31:0] n10536;
  wire n10537;
  wire [31:0] n10538;
  wire [31:0] n10539;
  wire [5:0] n10540;
  wire [5:0] n10541;
  wire [5:0] n10542;
  wire n10543;
  wire [31:0] n10544;
  wire n10545;
  wire [5:0] n10547;
  wire n10549;
  wire n10551;
  wire n10552;
  wire [31:0] n10553;
  wire n10555;
  wire n10556;
  wire [1:0] n10557;
  wire n10558;
  wire [31:0] n10559;
  wire [31:0] n10560;
  wire n10561;
  wire [31:0] n10562;
  wire n10563;
  wire n10564;
  wire n10565;
  wire n10566;
  wire n10567;
  wire [3:0] n10568;
  wire n10570;
  wire [7:0] n10571;
  wire [7:0] n10572;
  wire [7:0] n10573;
  wire n10575;
  wire n10576;
  wire n10577;
  wire [31:0] n10578;
  wire n10579;
  wire [31:0] n10580;
  wire n10582;
  wire n10583;
  wire [1:0] n10584;
  wire [5:0] n10585;
  wire n10586;
  wire [31:0] n10587;
  wire n10588;
  wire [31:0] n10589;
  wire n10591;
  wire n10592;
  wire n10593;
  wire [2:0] n10594;
  wire n10595;
  wire [31:0] n10596;
  wire n10597;
  wire [31:0] n10598;
  wire n10600;
  wire n10601;
  wire [1:0] n10602;
  wire n10603;
  wire n10605;
  wire [1:0] n10606;
  wire [1:0] n10607;
  wire n10608;
  wire n10609;
  wire n10611;
  wire [3:0] n10612;
  wire [1:0] n10613;
  wire [1:0] n10614;
  wire n10615;
  wire n10616;
  wire [2:0] n10617;
  wire [2:0] n10618;
  wire [2:0] n10619;
  wire n10621;
  wire [3:0] n10622;
  wire [7:0] n10623;
  wire [1:0] n10624;
  wire [1:0] n10625;
  wire [5:0] n10626;
  wire [5:0] n10627;
  wire [5:0] n10628;
  wire [3:0] n10629;
  wire [3:0] n10630;
  wire n10632;
  wire n10633;
  wire [31:0] n10634;
  wire [31:0] n10635;
  wire n10636;
  wire [31:0] n10637;
  wire n10638;
  wire [3:0] n10639;
  wire [3:0] n10640;
  wire n10642;
  wire [7:0] n10643;
  wire [7:0] n10644;
  wire [7:0] n10645;
  wire n10647;
  wire n10648;
  wire [31:0] n10649;
  wire [31:0] n10650;
  wire n10651;
  wire [31:0] n10652;
  wire n10653;
  wire [3:0] n10654;
  wire [3:0] n10655;
  wire n10657;
  wire [7:0] n10658;
  wire [7:0] n10659;
  wire [7:0] n10660;
  wire n10662;
  wire [3:0] n10663;
  reg n10665;
  wire [7:0] n10666;
  reg [7:0] n10668;
  wire [1:0] n10669;
  reg [1:0] n10671;
  wire [5:0] n10672;
  reg [5:0] n10674;
  wire [3:0] n10675;
  reg [3:0] n10677;
  wire [7:0] n10678;
  reg [7:0] n10680;
  wire [7:0] n10681;
  reg [7:0] n10683;
  wire [35:0] n10689;
  wire [31:0] n10690;
  wire n10692;
  wire [31:0] n10693;
  wire n10695;
  wire [31:0] n10696;
  wire n10698;
  wire [3:0] n10699;
  wire [31:0] n10700;
  wire [31:0] n10701;
  wire [31:0] n10703;
  wire n10704;
  wire [1:0] n10705;
  wire n10707;
  wire n10708;
  wire n10709;
  wire [2:0] n10710;
  wire n10711;
  wire n10713;
  wire [3:0] n10714;
  wire [3:0] n10715;
  wire n10717;
  wire [2:0] n10718;
  reg n10722;
  wire [7:0] n10723;
  reg [7:0] n10724;
  wire n10725;
  reg n10726;
  wire [2:0] n10727;
  reg [2:0] n10728;
  wire n10729;
  reg n10730;
  wire n10731;
  reg n10732;
  wire [3:0] n10733;
  reg [3:0] n10734;
  wire [3:0] n10735;
  reg [3:0] n10736;
  wire [1:0] n10743;
  wire [23:0] n10744;
  wire n10745;
  wire [23:0] n10746;
  wire [31:0] n10749;
  wire n10751;
  wire n10753;
  wire n10756;
  wire n10757;
  wire n10758;
  wire n10759;
  wire n10761;
  wire n10762;
  wire [23:0] n10763;
  wire n10765;
  wire n10766;
  wire [23:0] n10767;
  wire [7:0] n10768;
  wire n10770;
  wire n10771;
  wire [35:0] n10772;
  wire n10773;
  wire [23:0] n10774;
  wire [7:0] n10775;
  wire n10779;
  wire n10780;
  wire n10781;
  wire n10782;
  wire [23:0] n10783;
  wire [7:0] n10784;
  wire n10787;
  wire n10789;
  wire [31:0] n10790;
  wire [31:0] n10792;
  wire [3:0] n10793;
  wire [3:0] n10795;
  wire [3:0] n10797;
  wire n10800;
  wire n10801;
  wire n10803;
  wire n10804;
  wire n10805;
  wire n10807;
  wire n10809;
  wire n10810;
  wire n10811;
  wire n10813;
  wire n10814;
  wire n10816;
  wire n10817;
  wire n10819;
  wire n10820;
  wire n10822;
  wire [4:0] n10823;
  reg n10824;
  wire n10826;
  wire n10827;
  wire n10828;
  wire [3:0] n10829;
  wire [6:0] n10837;
  wire [2:0] n10838;
  wire [2:0] n10840;
  wire [3:0] n10842;
  wire [6:0] n10844;
  wire [6:0] n10845;
  wire [7:0] n10847;
  wire n10848;
  wire [1:0] n10849;
  wire n10851;
  wire n10852;
  wire [1:0] n10853;
  wire [1:0] n10855;
  wire [7:0] n10856;
  wire [7:0] n10858;
  wire n10859;
  wire n10861;
  wire n10863;
  wire n10864;
  wire n10865;
  wire [3:0] n10866;
  wire [4:0] n10868;
  wire [7:0] n10870;
  wire n10871;
  wire n10872;
  wire [5:0] n10873;
  wire [6:0] n10875;
  wire [7:0] n10877;
  wire [3:0] n10878;
  wire [4:0] n10880;
  wire [7:0] n10882;
  wire [7:0] n10883;
  wire [7:0] n10884;
  wire [7:0] n10885;
  wire n10886;
  wire [6:0] n10887;
  wire [6:0] n10889;
  wire [8:0] n10890;
  wire [2:0] n10891;
  wire n10892;
  wire n10894;
  wire n10895;
  wire n10896;
  wire [1:0] n10897;
  wire [3:0] n10899;
  wire [3:0] n10901;
  wire n10902;
  wire [2:0] n10903;
  wire n10904;
  wire [3:0] n10905;
  wire [1:0] n10906;
  wire [3:0] n10908;
  wire [3:0] n10909;
  wire [3:0] n10910;
  wire n10911;
  wire n10912;
  wire [3:0] n10913;
  wire n10914;
  wire [2:0] n10915;
  wire [3:0] n10916;
  wire [3:0] n10917;
  wire [3:0] n10918;
  wire n10919;
  wire [3:0] n10920;
  wire [3:0] n10922;
  wire n10923;
  wire n10924;
  wire n10925;
  wire [31:0] n10926;
  wire [31:0] n10928;
  wire n10930;
  wire n10931;
  wire n10932;
  wire n10933;
  wire n10934;
  wire n10935;
  wire n10936;
  wire [3:0] n10937;
  wire [3:0] n10939;
  wire [3:0] n10941;
  wire [3:0] n10943;
  wire [3:0] n10944;
  wire n10946;
  wire [3:0] n10947;
  reg n10949;
  reg n10951;
  reg n10953;
  reg [3:0] n10955;
  reg [6:0] n10957;
  reg [2:0] n10959;
  reg [3:0] n10961;
  reg [3:0] n10963;
  reg [3:0] n10965;
  reg [3:0] n10967;
  reg [2:0] n10969;
  reg [8:0] n10971;
  reg [3:0] n10973;
  reg n10975;
  reg n10977;
  reg [35:0] n10979;
  reg n10982;
  reg [5:0] n10984;
  reg [35:0] n10986;
  reg n10989;
  reg [23:0] n10991;
  reg [7:0] n10993;
  reg n10995;
  reg n11009;
  reg [5:0] n11011;
  wire n11012;
  wire n11013;
  wire n11014;
  wire [3:0] n11015;
  wire [6:0] n11016;
  wire [2:0] n11017;
  wire [3:0] n11018;
  wire [3:0] n11019;
  wire [3:0] n11020;
  wire [3:0] n11021;
  wire [2:0] n11022;
  wire [8:0] n11023;
  wire [3:0] n11024;
  wire n11025;
  wire n11026;
  wire [35:0] n11027;
  wire n11028;
  wire [5:0] n11029;
  wire [35:0] n11030;
  wire n11031;
  wire [23:0] n11032;
  wire [7:0] n11033;
  wire n11041;
  wire [5:0] n11042;
  wire n11043;
  wire n11044;
  wire n11045;
  wire n11046;
  wire n11047;
  wire n11048;
  wire n11049;
  wire n11050;
  wire n11051;
  wire n11052;
  wire n11053;
  wire n11054;
  wire n11055;
  wire n11056;
  wire n11057;
  wire n11058;
  wire n11059;
  wire n11060;
  wire n11061;
  wire n11062;
  wire n11063;
  wire n11064;
  wire n11065;
  wire n11066;
  wire n11067;
  wire n11074;
  wire n11075;
  wire [3:0] n11224;
  wire [31:0] n11225;
  wire [31:0] n11226;
  wire n11228;
  wire n11229;
  wire n11230;
  wire n11231;
  reg n11232;
  wire n11233;
  wire n11234;
  reg n11235;
  reg n11236;
  reg [3:0] n11237;
  reg [6:0] n11238;
  reg [2:0] n11239;
  reg [3:0] n11240;
  reg [3:0] n11241;
  reg [3:0] n11242;
  reg [3:0] n11243;
  reg [2:0] n11244;
  reg [8:0] n11245;
  reg [3:0] n11246;
  reg n11247;
  reg n11248;
  wire n11249;
  wire [35:0] n11250;
  reg [35:0] n11251;
  reg [5:0] n11252;
  reg n11253;
  reg [5:0] n11254;
  wire n11255;
  wire [35:0] n11256;
  reg [35:0] n11257;
  reg n11258;
  reg [3:0] n11259;
  wire n11260;
  wire [23:0] n11261;
  reg [23:0] n11262;
  reg [7:0] n11263;
  reg [31:0] n11264;
  wire n11265;
  reg n11266;
  reg n11267;
  reg [5:0] n11268;
  wire [5:0] n11271; // mem_rd
  wire [63:0] n11273;
  wire [3:0] n11274;
  wire n11275;
  wire n11276;
  wire n11277;
  wire n11278;
  wire n11279;
  wire n11280;
  wire n11281;
  wire n11282;
  wire n11283;
  wire n11284;
  wire n11285;
  wire n11286;
  wire n11287;
  wire n11288;
  wire n11289;
  wire n11290;
  wire n11291;
  wire n11292;
  wire n11293;
  wire n11294;
  wire n11295;
  wire n11296;
  wire n11297;
  wire n11298;
  wire n11299;
  wire [3:0] n11300;
  wire [3:0] n11301;
  wire [3:0] n11302;
  wire [3:0] n11303;
  wire [3:0] n11304;
  wire [3:0] n11305;
  wire [3:0] n11306;
  wire [3:0] n11307;
  wire [3:0] n11308;
  wire [3:0] n11309;
  wire [3:0] n11310;
  wire [3:0] n11311;
  wire [3:0] n11312;
  wire [3:0] n11313;
  wire [3:0] n11314;
  wire [3:0] n11315;
  wire [3:0] n11316;
  wire [3:0] n11317;
  wire [35:0] n11318;
  assign am = n11232; //(module output)
  assign pm = n11235; //(module output)
  assign wf = n11236; //(module output)
  assign ml = n11237; //(module output)
  assign tl = n11238; //(module output)
  assign fb = n11239; //(module output)
  assign ar = n11240; //(module output)
  assign dr = n11241; //(module output)
  assign sl = n11242; //(module output)
  assign rr = n11243; //(module output)
  assign blk = n11244; //(module output)
  assign fnum = n11245; //(module output)
  assign rks = n11246; //(module output)
  assign key = n11247; //(module output)
  assign rhythm = n11248; //(module output)
  assign ss_rdata = n11226; //(module output)
  assign ss_initialized = n11229; //(module output)
  // port/rtl/VM2413/controller:160
  assign inst_cache = n11251; // (signal)
  // port/rtl/VM2413/controller:171
  assign slot_voice_addr = n11252; // (signal)
  // port/rtl/VM2413/controller:172
  assign slot_voice_data = vmem_n9830; // (signal)
  // port/rtl/VM2413/controller:175
  assign user_voice_wr = n11253; // (signal)
  // port/rtl/VM2413/controller:176
  assign user_voice_addr = n11254; // (signal)
  // port/rtl/VM2413/controller:177
  assign user_voice_rdata = vmem_n9829; // (signal)
  // port/rtl/VM2413/controller:178
  assign user_voice_wdata = n11257; // (signal)
  // port/rtl/VM2413/controller:181
  assign regs_wr = n11258; // (signal)
  // port/rtl/VM2413/controller:182
  assign regs_addr = n11259; // (signal)
  // port/rtl/VM2413/controller:183
  assign regs_rdata = u_register_memory_n9820; // (signal)
  // port/rtl/VM2413/controller:184
  assign regs_wdata = n11262; // (signal)
  // port/rtl/VM2413/controller:186
  assign rflag = n11263; // (signal)
  // port/rtl/VM2413/controller:187
  assign w_channel = n11224; // (signal)
  // port/rtl/VM2413/controller:190
  assign ss_local_data = n11264;
  initial
    n11264 = 32'b00000000000000000000000000000000;
  // port/rtl/VM2413/controller:191
  assign ss_u_register_memory_data = u_register_memory_n9821; // (signal)
  // port/rtl/VM2413/controller:192
  assign ss_u_register_memory_ready = u_register_memory_n9822; // (signal)
  // port/rtl/VM2413/controller:193
  assign ss_vmem_data = vmem_n9831; // (signal)
  // port/rtl/VM2413/controller:194
  assign ss_vmem_ready = vmem_n9832; // (signal)
  // port/rtl/VM2413/controller:199
  registermemory_Brtl u_register_memory (
    .clk(clk),
    .reset(reset),
    .addr(regs_addr),
    .wr(regs_wr),
    .idata(regs_wdata),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .odata(u_register_memory_n9820),
    .ss_rdata(u_register_memory_n9821),
    .ss_initialized(u_register_memory_n9822));
  // port/rtl/VM2413/controller:212
  assign vmem_n9829 = n9846; // (signal)
  // port/rtl/VM2413/controller:212
  assign vmem_n9830 = n9848; // (signal)
  // port/rtl/VM2413/controller:210
  voicememory_Brtl vmem (
    .clk(clk),
    .reset(reset),
    .\idata[am] (n9833),
    .\idata[pm] (n9834),
    .\idata[eg] (n9835),
    .\idata[kr] (n9836),
    .\idata[ml] (n9837),
    .\idata[kl] (n9838),
    .\idata[tl] (n9839),
    .\idata[wf] (n9840),
    .\idata[fb] (n9841),
    .\idata[ar] (n9842),
    .\idata[dr] (n9843),
    .\idata[sl] (n9844),
    .\idata[rr] (n9845),
    .wr(user_voice_wr),
    .rwaddr(user_voice_addr),
    .roaddr(slot_voice_addr),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .\odata[am] (\vmem.odata[am] ),
    .\odata[pm] (\vmem.odata[pm] ),
    .\odata[eg] (\vmem.odata[eg] ),
    .\odata[kr] (\vmem.odata[kr] ),
    .\odata[ml] (\vmem.odata[ml] ),
    .\odata[kl] (\vmem.odata[kl] ),
    .\odata[tl] (\vmem.odata[tl] ),
    .\odata[wf] (\vmem.odata[wf] ),
    .\odata[fb] (\vmem.odata[fb] ),
    .\odata[ar] (\vmem.odata[ar] ),
    .\odata[dr] (\vmem.odata[dr] ),
    .\odata[sl] (\vmem.odata[sl] ),
    .\odata[rr] (\vmem.odata[rr] ),
    .\rodata[am] (\vmem.rodata[am] ),
    .\rodata[pm] (\vmem.rodata[pm] ),
    .\rodata[eg] (\vmem.rodata[eg] ),
    .\rodata[kr] (\vmem.rodata[kr] ),
    .\rodata[ml] (\vmem.rodata[ml] ),
    .\rodata[kl] (\vmem.rodata[kl] ),
    .\rodata[tl] (\vmem.rodata[tl] ),
    .\rodata[wf] (\vmem.rodata[wf] ),
    .\rodata[fb] (\vmem.rodata[fb] ),
    .\rodata[ar] (\vmem.rodata[ar] ),
    .\rodata[dr] (\vmem.rodata[dr] ),
    .\rodata[sl] (\vmem.rodata[sl] ),
    .\rodata[rr] (\vmem.rodata[rr] ),
    .ss_rdata(vmem_n9831),
    .ss_initialized(vmem_n9832));
  // port/rtl/VM2413/controller:210
  assign n9833 = user_voice_wdata[0]; // extract
  // port/rtl/VM2413/controller:210
  assign n9834 = user_voice_wdata[1]; // extract
  // port/rtl/VM2413/controller:210
  assign n9835 = user_voice_wdata[2]; // extract
  // port/rtl/VM2413/controller:210
  assign n9836 = user_voice_wdata[3]; // extract
  // port/rtl/VM2413/controller:210
  assign n9837 = user_voice_wdata[7:4]; // extract
  // port/rtl/VM2413/controller:210
  assign n9838 = user_voice_wdata[9:8]; // extract
  // port/rtl/VM2413/controller:210
  assign n9839 = user_voice_wdata[15:10]; // extract
  // port/rtl/VM2413/controller:210
  assign n9840 = user_voice_wdata[16]; // extract
  // port/rtl/VM2413/controller:210
  assign n9841 = user_voice_wdata[19:17]; // extract
  // port/rtl/VM2413/controller:210
  assign n9842 = user_voice_wdata[23:20]; // extract
  // port/rtl/VM2413/controller:210
  assign n9843 = user_voice_wdata[27:24]; // extract
  // port/rtl/VM2413/controller:210
  assign n9844 = user_voice_wdata[31:28]; // extract
  // port/rtl/VM2413/controller:210
  assign n9845 = user_voice_wdata[35:32]; // extract
  // port/rtl/VM2413/controller:210
  assign n9846 = {\vmem.odata[rr] , \vmem.odata[sl] , \vmem.odata[dr] , \vmem.odata[ar] , \vmem.odata[fb] , \vmem.odata[wf] , \vmem.odata[tl] , \vmem.odata[kl] , \vmem.odata[ml] , \vmem.odata[kr] , \vmem.odata[eg] , \vmem.odata[pm] , \vmem.odata[am] };
  // port/rtl/VM2413/controller:210
  assign n9848 = {\vmem.rodata[rr] , \vmem.rodata[sl] , \vmem.rodata[dr] , \vmem.rodata[ar] , \vmem.rodata[fb] , \vmem.rodata[wf] , \vmem.rodata[tl] , \vmem.rodata[kl] , \vmem.rodata[ml] , \vmem.rodata[kr] , \vmem.rodata[eg] , \vmem.rodata[pm] , \vmem.rodata[am] };
  // port/rtl/VM2413/controller:223
  assign n9856_kflag = n11266;
  // port/rtl/VM2413/controller:233
  assign n9856_extra_mode = n11267;
  // port/rtl/VM2413/controller:234
  assign n9856_vindex = n11268;
  initial
    n11268 = 6'b000000;
  // port/rtl/VM2413/controller:304
  assign n9895 = ss_read | ss_write;
  // port/rtl/VM2413/controller:304
  assign n9896 = n9895 & ss_hold;
  // port/rtl/VM2413/controller:305
  assign n9897 = inst_cache[35:32]; // extract
  // port/rtl/VM2413/controller:306
  assign n9899 = inst_cache[31:28]; // extract
  // port/rtl/VM2413/controller:307
  assign n9901 = inst_cache[27:24]; // extract
  // port/rtl/VM2413/controller:308
  assign n9903 = inst_cache[23:20]; // extract
  // port/rtl/VM2413/controller:309
  assign n9905 = inst_cache[19:16]; // extract
  // port/rtl/VM2413/controller:310
  assign n9907 = inst_cache[15:12]; // extract
  // port/rtl/VM2413/controller:311
  assign n9909 = inst_cache[11:8]; // extract
  // port/rtl/VM2413/controller:312
  assign n9911 = inst_cache[7:4]; // extract
  // port/rtl/VM2413/controller:313
  assign n9913 = inst_cache[3:0]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n9922 = user_voice_wdata[0]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n9923 = user_voice_wdata[1]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n9924 = {n9922, n9923};
  // upstream/rtl/VM2413/vm2413:178
  assign n9925 = user_voice_wdata[2]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n9926 = {n9924, n9925};
  // upstream/rtl/VM2413/vm2413:178
  assign n9927 = user_voice_wdata[3]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n9928 = {n9926, n9927};
  // upstream/rtl/VM2413/vm2413:179
  assign n9929 = user_voice_wdata[7:4]; // extract
  // upstream/rtl/VM2413/vm2413:178
  assign n9930 = {n9928, n9929};
  // upstream/rtl/VM2413/vm2413:179
  assign n9931 = user_voice_wdata[9:8]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n9932 = {n9930, n9931};
  // upstream/rtl/VM2413/vm2413:179
  assign n9933 = user_voice_wdata[15:10]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n9934 = {n9932, n9933};
  // upstream/rtl/VM2413/vm2413:179
  assign n9935 = user_voice_wdata[16]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n9936 = {n9934, n9935};
  // upstream/rtl/VM2413/vm2413:179
  assign n9937 = user_voice_wdata[19:17]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n9938 = {n9936, n9937};
  // upstream/rtl/VM2413/vm2413:180
  assign n9939 = user_voice_wdata[23:20]; // extract
  // upstream/rtl/VM2413/vm2413:179
  assign n9940 = {n9938, n9939};
  // upstream/rtl/VM2413/vm2413:180
  assign n9941 = user_voice_wdata[27:24]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n9942 = {n9940, n9941};
  // upstream/rtl/VM2413/vm2413:180
  assign n9943 = user_voice_wdata[31:28]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n9944 = {n9942, n9943};
  // upstream/rtl/VM2413/vm2413:180
  assign n9945 = user_voice_wdata[35:32]; // extract
  // upstream/rtl/VM2413/vm2413:180
  assign n9946 = {n9944, n9945};
  // port/rtl/VM2413/controller:341
  assign n9948 = {24'b0, ss_addr};  // uext
  // port/rtl/VM2413/controller:237
  assign n9949 = {n9913, n9911, n9909, n9907, n9905, n9903, n9901, n9899, n9897};
  // port/rtl/VM2413/controller:343
  assign n9950 = n9949[31:0]; // extract
  // port/rtl/VM2413/controller:342
  assign n9952 = n9948 == 32'b00000000000000000000000001010000;
  // port/rtl/VM2413/controller:237
  assign n9953 = {n9913, n9911, n9909, n9907, n9905, n9903, n9901, n9899, n9897};
  // port/rtl/VM2413/controller:345
  assign n9954 = n9953[35:32]; // extract
  // port/rtl/VM2413/controller:348
  assign n9955 = user_voice_addr[0]; // extract
  // port/rtl/VM2413/controller:344
  assign n9957 = n9948 == 32'b00000000000000000000000001010001;
  // port/rtl/VM2413/controller:351
  assign n9958 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:350
  assign n9960 = n9948 == 32'b00000000000000000000000001010010;
  // port/rtl/VM2413/controller:353
  assign n9961 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:355
  assign n9962 = regs_wdata[23:16]; // extract
  // port/rtl/VM2413/controller:355
  assign n9963 = regs_wdata[13:0]; // extract
  // port/rtl/VM2413/controller:355
  assign n9964 = {n9962, n9963};
  // port/rtl/VM2413/controller:352
  assign n9966 = n9948 == 32'b00000000000000000000000001010011;
  // port/rtl/VM2413/controller:357
  assign n9967 = rflag[5:0]; // extract
  // port/rtl/VM2413/controller:356
  assign n9969 = n9948 == 32'b00000000000000000000000001010100;
  // port/rtl/VM2413/controller:375
  assign n9970 = n9856_vindex[0]; // extract
  // port/rtl/VM2413/controller:366
  assign n9972 = n9948 == 32'b00000000000000000000000001010101;
  // port/rtl/VM2413/controller:341
  assign n9973 = {n9972, n9969, n9966, n9960, n9957, n9952};
  // port/rtl/VM2413/controller:343
  assign n9974 = n9950[3:0]; // extract
  // port/rtl/VM2413/controller:351
  assign n9975 = n9958[3:0]; // extract
  // port/rtl/VM2413/controller:357
  assign n9976 = n9967[3:0]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n9978 = n11242;
      6'b010000: n9978 = n9976;
      6'b001000: n9978 = n9961;
      6'b000100: n9978 = n9975;
      6'b000010: n9978 = n9954;
      6'b000001: n9978 = n9974;
      default: n9978 = 4'b0000;
    endcase
  // port/rtl/VM2413/controller:343
  assign n9979 = n9950[4]; // extract
  // port/rtl/VM2413/controller:182
  assign n9980 = regs_addr[0]; // extract
  // port/rtl/VM2413/controller:351
  assign n9981 = n9958[4]; // extract
  // port/rtl/VM2413/controller:357
  assign n9982 = n9967[4]; // extract
  // port/rtl/VM2413/controller:94
  assign n9983 = n11243[0]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n9985 = n9983;
      6'b010000: n9985 = n9982;
      6'b001000: n9985 = regs_wr;
      6'b000100: n9985 = n9981;
      6'b000010: n9985 = n9980;
      6'b000001: n9985 = n9979;
      default: n9985 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n9986 = n9950[5]; // extract
  // port/rtl/VM2413/controller:182
  assign n9987 = regs_addr[1]; // extract
  // port/rtl/VM2413/controller:351
  assign n9988 = n9958[5]; // extract
  // port/rtl/VM2413/controller:355
  assign n9989 = n9964[0]; // extract
  // port/rtl/VM2413/controller:357
  assign n9990 = n9967[5]; // extract
  // port/rtl/VM2413/controller:94
  assign n9991 = n11243[1]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n9993 = n9991;
      6'b010000: n9993 = n9990;
      6'b001000: n9993 = n9989;
      6'b000100: n9993 = n9988;
      6'b000010: n9993 = n9987;
      6'b000001: n9993 = n9986;
      default: n9993 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n9994 = n9950[6]; // extract
  // port/rtl/VM2413/controller:182
  assign n9995 = regs_addr[2]; // extract
  // port/rtl/VM2413/controller:351
  assign n9996 = n9958[6]; // extract
  // port/rtl/VM2413/controller:355
  assign n9997 = n9964[1]; // extract
  // port/rtl/VM2413/controller:94
  assign n9998 = n11243[2]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10000 = n9998;
      6'b010000: n10000 = n11232;
      6'b001000: n10000 = n9997;
      6'b000100: n10000 = n9996;
      6'b000010: n10000 = n9995;
      6'b000001: n10000 = n9994;
      default: n10000 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10001 = n9950[7]; // extract
  // port/rtl/VM2413/controller:182
  assign n10002 = regs_addr[3]; // extract
  // port/rtl/VM2413/controller:351
  assign n10003 = n9958[7]; // extract
  // port/rtl/VM2413/controller:355
  assign n10004 = n9964[2]; // extract
  // port/rtl/VM2413/controller:94
  assign n10005 = n11243[3]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10007 = n10005;
      6'b010000: n10007 = n11235;
      6'b001000: n10007 = n10004;
      6'b000100: n10007 = n10003;
      6'b000010: n10007 = n10002;
      6'b000001: n10007 = n10001;
      default: n10007 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10008 = n9950[8]; // extract
  // port/rtl/VM2413/controller:171
  assign n10009 = slot_voice_addr[0]; // extract
  // port/rtl/VM2413/controller:351
  assign n10010 = n9958[8]; // extract
  // port/rtl/VM2413/controller:355
  assign n10011 = n9964[3]; // extract
  // port/rtl/VM2413/controller:96
  assign n10012 = n11244[0]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10014 = n10012;
      6'b010000: n10014 = n11236;
      6'b001000: n10014 = n10011;
      6'b000100: n10014 = n10010;
      6'b000010: n10014 = n10009;
      6'b000001: n10014 = n10008;
      default: n10014 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10015 = n9950[10:9]; // extract
  // port/rtl/VM2413/controller:171
  assign n10016 = slot_voice_addr[2:1]; // extract
  // port/rtl/VM2413/controller:351
  assign n10017 = n9958[10:9]; // extract
  // port/rtl/VM2413/controller:355
  assign n10018 = n9964[5:4]; // extract
  // port/rtl/VM2413/controller:88
  assign n10019 = n11237[1:0]; // extract
  // port/rtl/VM2413/controller:96
  assign n10020 = n11244[2:1]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10022 = n10020;
      6'b010000: n10022 = n10019;
      6'b001000: n10022 = n10018;
      6'b000100: n10022 = n10017;
      6'b000010: n10022 = n10016;
      6'b000001: n10022 = n10015;
      default: n10022 = 2'b00;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10023 = n9950[12:11]; // extract
  // port/rtl/VM2413/controller:171
  assign n10024 = slot_voice_addr[4:3]; // extract
  // port/rtl/VM2413/controller:351
  assign n10025 = n9958[12:11]; // extract
  // port/rtl/VM2413/controller:355
  assign n10026 = n9964[7:6]; // extract
  // port/rtl/VM2413/controller:88
  assign n10027 = n11237[3:2]; // extract
  // port/rtl/VM2413/controller:97
  assign n10028 = n11245[1:0]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10030 = n10028;
      6'b010000: n10030 = n10027;
      6'b001000: n10030 = n10026;
      6'b000100: n10030 = n10025;
      6'b000010: n10030 = n10024;
      6'b000001: n10030 = n10023;
      default: n10030 = 2'b00;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10031 = n9950[13]; // extract
  // port/rtl/VM2413/controller:171
  assign n10032 = slot_voice_addr[5]; // extract
  // port/rtl/VM2413/controller:351
  assign n10033 = n9958[13]; // extract
  // port/rtl/VM2413/controller:355
  assign n10034 = n9964[8]; // extract
  // port/rtl/VM2413/controller:89
  assign n10035 = n11238[0]; // extract
  // port/rtl/VM2413/controller:97
  assign n10036 = n11245[2]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10038 = n10036;
      6'b010000: n10038 = n10035;
      6'b001000: n10038 = n10034;
      6'b000100: n10038 = n10033;
      6'b000010: n10038 = n10032;
      6'b000001: n10038 = n10031;
      default: n10038 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10039 = n9950[14]; // extract
  // port/rtl/VM2413/controller:351
  assign n10040 = n9958[14]; // extract
  // port/rtl/VM2413/controller:355
  assign n10041 = n9964[9]; // extract
  // port/rtl/VM2413/controller:89
  assign n10042 = n11238[1]; // extract
  // port/rtl/VM2413/controller:97
  assign n10043 = n11245[3]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10045 = n10043;
      6'b010000: n10045 = n10042;
      6'b001000: n10045 = n10041;
      6'b000100: n10045 = n10040;
      6'b000010: n10045 = n9955;
      6'b000001: n10045 = n10039;
      default: n10045 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10046 = n9950[15]; // extract
  // port/rtl/VM2413/controller:351
  assign n10047 = n9958[15]; // extract
  // port/rtl/VM2413/controller:355
  assign n10048 = n9964[10]; // extract
  // port/rtl/VM2413/controller:89
  assign n10049 = n11238[2]; // extract
  // port/rtl/VM2413/controller:97
  assign n10050 = n11245[4]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10052 = n10050;
      6'b010000: n10052 = n10049;
      6'b001000: n10052 = n10048;
      6'b000100: n10052 = n10047;
      6'b000010: n10052 = user_voice_wr;
      6'b000001: n10052 = n10046;
      default: n10052 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10053 = n9950[19:16]; // extract
  // port/rtl/VM2413/controller:351
  assign n10054 = n9958[19:16]; // extract
  // port/rtl/VM2413/controller:355
  assign n10055 = n9964[14:11]; // extract
  // port/rtl/VM2413/controller:89
  assign n10056 = n11238[6:3]; // extract
  // port/rtl/VM2413/controller:97
  assign n10057 = n11245[8:5]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10059 = n10057;
      6'b010000: n10059 = n10056;
      6'b001000: n10059 = n10055;
      6'b000100: n10059 = n10054;
      6'b000010: n10059 = 4'b0000;
      6'b000001: n10059 = n10053;
      default: n10059 = 4'b0000;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10060 = n9950[22:20]; // extract
  // port/rtl/VM2413/controller:351
  assign n10061 = n9958[22:20]; // extract
  // port/rtl/VM2413/controller:355
  assign n10062 = n9964[17:15]; // extract
  // port/rtl/VM2413/controller:98
  assign n10063 = n11246[2:0]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10065 = n10063;
      6'b010000: n10065 = n11239;
      6'b001000: n10065 = n10062;
      6'b000100: n10065 = n10061;
      6'b000010: n10065 = 3'b000;
      6'b000001: n10065 = n10060;
      default: n10065 = 3'b000;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10066 = n9950[23]; // extract
  // port/rtl/VM2413/controller:351
  assign n10067 = n9958[23]; // extract
  // port/rtl/VM2413/controller:355
  assign n10068 = n9964[18]; // extract
  // port/rtl/VM2413/controller:91
  assign n10069 = n11240[0]; // extract
  // port/rtl/VM2413/controller:98
  assign n10070 = n11246[3]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10072 = n10070;
      6'b010000: n10072 = n10069;
      6'b001000: n10072 = n10068;
      6'b000100: n10072 = n10067;
      6'b000010: n10072 = 1'b0;
      6'b000001: n10072 = n10066;
      default: n10072 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10073 = n9950[24]; // extract
  // port/rtl/VM2413/controller:351
  assign n10074 = n9958[24]; // extract
  // port/rtl/VM2413/controller:355
  assign n10075 = n9964[19]; // extract
  // port/rtl/VM2413/controller:91
  assign n10076 = n11240[1]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10078 = n11247;
      6'b010000: n10078 = n10076;
      6'b001000: n10078 = n10075;
      6'b000100: n10078 = n10074;
      6'b000010: n10078 = 1'b0;
      6'b000001: n10078 = n10073;
      default: n10078 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10079 = n9950[25]; // extract
  // port/rtl/VM2413/controller:351
  assign n10080 = n9958[25]; // extract
  // port/rtl/VM2413/controller:355
  assign n10081 = n9964[20]; // extract
  // port/rtl/VM2413/controller:91
  assign n10082 = n11240[2]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10084 = n11248;
      6'b010000: n10084 = n10082;
      6'b001000: n10084 = n10081;
      6'b000100: n10084 = n10080;
      6'b000010: n10084 = 1'b0;
      6'b000001: n10084 = n10079;
      default: n10084 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10085 = n9950[26]; // extract
  // port/rtl/VM2413/controller:351
  assign n10086 = n9958[26]; // extract
  // port/rtl/VM2413/controller:355
  assign n10087 = n9964[21]; // extract
  // port/rtl/VM2413/controller:91
  assign n10088 = n11240[3]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10090 = n9856_extra_mode;
      6'b010000: n10090 = n10088;
      6'b001000: n10090 = n10087;
      6'b000100: n10090 = n10086;
      6'b000010: n10090 = 1'b0;
      6'b000001: n10090 = n10085;
      default: n10090 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10091 = n9950[27]; // extract
  // port/rtl/VM2413/controller:351
  assign n10092 = n9958[27]; // extract
  // port/rtl/VM2413/controller:92
  assign n10093 = n11241[0]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10095 = n9970;
      6'b010000: n10095 = n10093;
      6'b001000: n10095 = 1'b0;
      6'b000100: n10095 = n10092;
      6'b000010: n10095 = 1'b0;
      6'b000001: n10095 = n10091;
      default: n10095 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10096 = n9950[30:28]; // extract
  // port/rtl/VM2413/controller:351
  assign n10097 = n9958[30:28]; // extract
  // port/rtl/VM2413/controller:92
  assign n10098 = n11241[3:1]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10100 = 3'b000;
      6'b010000: n10100 = n10098;
      6'b001000: n10100 = 3'b000;
      6'b000100: n10100 = n10097;
      6'b000010: n10100 = 3'b000;
      6'b000001: n10100 = n10096;
      default: n10100 = 3'b000;
    endcase
  // port/rtl/VM2413/controller:343
  assign n10101 = n9950[31]; // extract
  // port/rtl/VM2413/controller:351
  assign n10102 = n9958[31]; // extract
  // port/rtl/VM2413/controller:341
  always @*
    case (n9973)
      6'b100000: n10104 = 1'b0;
      6'b010000: n10104 = 1'b0;
      6'b001000: n10104 = 1'b0;
      6'b000100: n10104 = n10102;
      6'b000010: n10104 = 1'b0;
      6'b000001: n10104 = n10101;
      default: n10104 = 1'b0;
    endcase
  // port/rtl/VM2413/controller:340
  assign n10105 = {n10104, n10100, n10095, n10090, n10084, n10078, n10072, n10065, n10059, n10052, n10045, n10038, n10030, n10022, n10014, n10007, n10000, n9993, n9985, n9978};
  // port/rtl/VM2413/controller:340
  assign n10107 = ss_read ? n10105 : 32'b00000000000000000000000000000000;
  // port/rtl/VM2413/controller:379
  assign n10108 = {24'b0, ss_addr};  // uext
  // port/rtl/VM2413/controller:237
  assign n10109 = {n9913, ss_wdata};
  // port/rtl/VM2413/controller:382
  assign n10110 = n10109[3:0]; // extract
  // port/rtl/VM2413/controller:237
  assign n10112 = {n9913, ss_wdata};
  // port/rtl/VM2413/controller:383
  assign n10113 = n10112[7:4]; // extract
  // port/rtl/VM2413/controller:237
  assign n10115 = {n9913, ss_wdata};
  // port/rtl/VM2413/controller:384
  assign n10116 = n10115[11:8]; // extract
  // port/rtl/VM2413/controller:237
  assign n10118 = {n9913, ss_wdata};
  // port/rtl/VM2413/controller:385
  assign n10119 = n10118[15:12]; // extract
  // port/rtl/VM2413/controller:237
  assign n10121 = {n9913, ss_wdata};
  // port/rtl/VM2413/controller:386
  assign n10122 = n10121[19:16]; // extract
  // port/rtl/VM2413/controller:237
  assign n10124 = {n9913, ss_wdata};
  // port/rtl/VM2413/controller:387
  assign n10125 = n10124[23:20]; // extract
  // port/rtl/VM2413/controller:237
  assign n10127 = {n9913, ss_wdata};
  // port/rtl/VM2413/controller:388
  assign n10128 = n10127[27:24]; // extract
  // port/rtl/VM2413/controller:237
  assign n10130 = {n9913, ss_wdata};
  // port/rtl/VM2413/controller:389
  assign n10131 = n10130[31:28]; // extract
  // port/rtl/VM2413/controller:237
  assign n10133 = {n9913, ss_wdata};
  // port/rtl/VM2413/controller:390
  assign n10134 = n10133[35:32]; // extract
  // port/rtl/VM2413/controller:380
  assign n10137 = n10108 == 32'b00000000000000000000000001010000;
  // port/rtl/VM2413/controller:392
  assign n10138 = ss_wdata[3:0]; // extract
  // port/rtl/VM2413/controller:237
  assign n10139 = {n10138, n9911, n9909, n9907, n9905, n9903, n9901, n9899, n9897};
  // port/rtl/VM2413/controller:393
  assign n10140 = n10139[3:0]; // extract
  // port/rtl/VM2413/controller:237
  assign n10142 = {n10138, n9911, n9909, n9907, n9905, n9903, n9901, n9899, n9897};
  // port/rtl/VM2413/controller:394
  assign n10143 = n10142[7:4]; // extract
  // port/rtl/VM2413/controller:237
  assign n10145 = {n10138, n9911, n9909, n9907, n9905, n9903, n9901, n9899, n9897};
  // port/rtl/VM2413/controller:395
  assign n10146 = n10145[11:8]; // extract
  // port/rtl/VM2413/controller:237
  assign n10148 = {n10138, n9911, n9909, n9907, n9905, n9903, n9901, n9899, n9897};
  // port/rtl/VM2413/controller:396
  assign n10149 = n10148[15:12]; // extract
  // port/rtl/VM2413/controller:237
  assign n10151 = {n10138, n9911, n9909, n9907, n9905, n9903, n9901, n9899, n9897};
  // port/rtl/VM2413/controller:397
  assign n10152 = n10151[19:16]; // extract
  // port/rtl/VM2413/controller:237
  assign n10154 = {n10138, n9911, n9909, n9907, n9905, n9903, n9901, n9899, n9897};
  // port/rtl/VM2413/controller:398
  assign n10155 = n10154[23:20]; // extract
  // port/rtl/VM2413/controller:237
  assign n10157 = {n10138, n9911, n9909, n9907, n9905, n9903, n9901, n9899, n9897};
  // port/rtl/VM2413/controller:399
  assign n10158 = n10157[27:24]; // extract
  // port/rtl/VM2413/controller:237
  assign n10160 = {n10138, n9911, n9909, n9907, n9905, n9903, n9901, n9899, n9897};
  // port/rtl/VM2413/controller:400
  assign n10161 = n10160[31:28]; // extract
  // port/rtl/VM2413/controller:237
  assign n10163 = {n10138, n9911, n9909, n9907, n9905, n9903, n9901, n9899, n9897};
  // port/rtl/VM2413/controller:401
  assign n10164 = n10163[35:32]; // extract
  // port/rtl/VM2413/controller:402
  assign n10166 = ss_wdata[7:4]; // extract
  // port/rtl/VM2413/controller:404
  assign n10167 = ss_wdata[13:8]; // extract
  // port/rtl/VM2413/controller:406
  assign n10169 = ss_wdata[14]; // extract
  // port/rtl/VM2413/controller:240
  assign n10170 = user_voice_addr[5:1]; // extract
  // port/rtl/VM2413/controller:240
  assign n10171 = {n10170, n10169};
  // port/rtl/VM2413/controller:408
  assign n10173 = ss_wdata[15]; // extract
  // port/rtl/VM2413/controller:391
  assign n10175 = n10108 == 32'b00000000000000000000000001010001;
  // port/rtl/VM2413/controller:242
  assign n10181 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10182 = {n10181, ss_wdata};
  // upstream/rtl/VM2413/vm2413:186
  assign n10183 = n10182[35]; // extract
  // port/rtl/VM2413/controller:242
  assign n10184 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10185 = {n10184, ss_wdata};
  // upstream/rtl/VM2413/vm2413:186
  assign n10186 = n10185[34]; // extract
  // port/rtl/VM2413/controller:242
  assign n10187 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10188 = {n10187, ss_wdata};
  // upstream/rtl/VM2413/vm2413:186
  assign n10189 = n10188[33]; // extract
  // port/rtl/VM2413/controller:242
  assign n10190 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10191 = {n10190, ss_wdata};
  // upstream/rtl/VM2413/vm2413:186
  assign n10192 = n10191[32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10193 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10194 = {n10193, ss_wdata};
  // upstream/rtl/VM2413/vm2413:187
  assign n10195 = n10194[31:28]; // extract
  // port/rtl/VM2413/controller:242
  assign n10196 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10197 = {n10196, ss_wdata};
  // upstream/rtl/VM2413/vm2413:187
  assign n10198 = n10197[27:26]; // extract
  // port/rtl/VM2413/controller:242
  assign n10199 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10200 = {n10199, ss_wdata};
  // upstream/rtl/VM2413/vm2413:187
  assign n10201 = n10200[25:20]; // extract
  // port/rtl/VM2413/controller:242
  assign n10202 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10203 = {n10202, ss_wdata};
  // upstream/rtl/VM2413/vm2413:188
  assign n10204 = n10203[19]; // extract
  // port/rtl/VM2413/controller:242
  assign n10205 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10206 = {n10205, ss_wdata};
  // upstream/rtl/VM2413/vm2413:188
  assign n10207 = n10206[18:16]; // extract
  // port/rtl/VM2413/controller:242
  assign n10208 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10209 = {n10208, ss_wdata};
  // upstream/rtl/VM2413/vm2413:189
  assign n10210 = n10209[15:12]; // extract
  // port/rtl/VM2413/controller:242
  assign n10211 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10212 = {n10211, ss_wdata};
  // upstream/rtl/VM2413/vm2413:189
  assign n10213 = n10212[11:8]; // extract
  // port/rtl/VM2413/controller:242
  assign n10214 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10215 = {n10214, ss_wdata};
  // upstream/rtl/VM2413/vm2413:189
  assign n10216 = n10215[7:4]; // extract
  // port/rtl/VM2413/controller:242
  assign n10217 = n9946[35:32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10218 = {n10217, ss_wdata};
  // upstream/rtl/VM2413/vm2413:189
  assign n10219 = n10218[3:0]; // extract
  // upstream/rtl/VM2413/vm2413:185
  assign n10220 = {n10219, n10216, n10213, n10210, n10207, n10204, n10201, n10198, n10195, n10192, n10189, n10186, n10183};
  // port/rtl/VM2413/controller:410
  assign n10222 = n10108 == 32'b00000000000000000000000001010010;
  // port/rtl/VM2413/controller:414
  assign n10223 = ss_wdata[3:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10229 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10230 = {n10223, n10229};
  // upstream/rtl/VM2413/vm2413:186
  assign n10231 = n10230[35]; // extract
  // port/rtl/VM2413/controller:242
  assign n10232 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10233 = {n10223, n10232};
  // upstream/rtl/VM2413/vm2413:186
  assign n10234 = n10233[34]; // extract
  // port/rtl/VM2413/controller:242
  assign n10235 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10236 = {n10223, n10235};
  // upstream/rtl/VM2413/vm2413:186
  assign n10237 = n10236[33]; // extract
  // port/rtl/VM2413/controller:242
  assign n10238 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10239 = {n10223, n10238};
  // upstream/rtl/VM2413/vm2413:186
  assign n10240 = n10239[32]; // extract
  // port/rtl/VM2413/controller:242
  assign n10241 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10242 = {n10223, n10241};
  // upstream/rtl/VM2413/vm2413:187
  assign n10243 = n10242[31:28]; // extract
  // port/rtl/VM2413/controller:242
  assign n10244 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10245 = {n10223, n10244};
  // upstream/rtl/VM2413/vm2413:187
  assign n10246 = n10245[27:26]; // extract
  // port/rtl/VM2413/controller:242
  assign n10247 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10248 = {n10223, n10247};
  // upstream/rtl/VM2413/vm2413:187
  assign n10249 = n10248[25:20]; // extract
  // port/rtl/VM2413/controller:242
  assign n10250 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10251 = {n10223, n10250};
  // upstream/rtl/VM2413/vm2413:188
  assign n10252 = n10251[19]; // extract
  // port/rtl/VM2413/controller:242
  assign n10253 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10254 = {n10223, n10253};
  // upstream/rtl/VM2413/vm2413:188
  assign n10255 = n10254[18:16]; // extract
  // port/rtl/VM2413/controller:242
  assign n10256 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10257 = {n10223, n10256};
  // upstream/rtl/VM2413/vm2413:189
  assign n10258 = n10257[15:12]; // extract
  // port/rtl/VM2413/controller:242
  assign n10259 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10260 = {n10223, n10259};
  // upstream/rtl/VM2413/vm2413:189
  assign n10261 = n10260[11:8]; // extract
  // port/rtl/VM2413/controller:242
  assign n10262 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10263 = {n10223, n10262};
  // upstream/rtl/VM2413/vm2413:189
  assign n10264 = n10263[7:4]; // extract
  // port/rtl/VM2413/controller:242
  assign n10265 = n9946[31:0]; // extract
  // port/rtl/VM2413/controller:242
  assign n10266 = {n10223, n10265};
  // upstream/rtl/VM2413/vm2413:189
  assign n10267 = n10266[3:0]; // extract
  // upstream/rtl/VM2413/vm2413:185
  assign n10268 = {n10267, n10264, n10261, n10258, n10255, n10252, n10249, n10246, n10243, n10240, n10237, n10234, n10231};
  // port/rtl/VM2413/controller:416
  assign n10269 = ss_wdata[4]; // extract
  // port/rtl/VM2413/controller:418
  assign n10271 = ss_wdata[18:5]; // extract
  // port/rtl/VM2413/controller:418
  assign n10272 = ss_wdata[26:19]; // extract
  // port/rtl/VM2413/controller:244
  assign n10273 = {n10272, 2'b00, n10271};
  // port/rtl/VM2413/controller:413
  assign n10275 = n10108 == 32'b00000000000000000000000001010011;
  // port/rtl/VM2413/controller:421
  assign n10276 = ss_wdata[5:0]; // extract
  // port/rtl/VM2413/controller:245
  assign n10277 = rflag[7:6]; // extract
  // port/rtl/VM2413/controller:245
  assign n10278 = {n10277, n10276};
  // port/rtl/VM2413/controller:423
  assign n10279 = ss_wdata[6]; // extract
  // port/rtl/VM2413/controller:425
  assign n10280 = ss_wdata[7]; // extract
  // port/rtl/VM2413/controller:427
  assign n10281 = ss_wdata[8]; // extract
  // port/rtl/VM2413/controller:429
  assign n10282 = ss_wdata[12:9]; // extract
  // port/rtl/VM2413/controller:431
  assign n10283 = ss_wdata[19:13]; // extract
  // port/rtl/VM2413/controller:433
  assign n10284 = ss_wdata[22:20]; // extract
  // port/rtl/VM2413/controller:435
  assign n10285 = ss_wdata[26:23]; // extract
  // port/rtl/VM2413/controller:437
  assign n10286 = ss_wdata[30:27]; // extract
  // port/rtl/VM2413/controller:420
  assign n10288 = n10108 == 32'b00000000000000000000000001010100;
  // port/rtl/VM2413/controller:440
  assign n10289 = ss_wdata[3:0]; // extract
  // port/rtl/VM2413/controller:442
  assign n10290 = ss_wdata[7:4]; // extract
  // port/rtl/VM2413/controller:444
  assign n10291 = ss_wdata[10:8]; // extract
  // port/rtl/VM2413/controller:446
  assign n10292 = ss_wdata[19:11]; // extract
  // port/rtl/VM2413/controller:448
  assign n10293 = ss_wdata[23:20]; // extract
  // port/rtl/VM2413/controller:450
  assign n10294 = ss_wdata[24]; // extract
  // port/rtl/VM2413/controller:452
  assign n10295 = ss_wdata[25]; // extract
  // port/rtl/VM2413/controller:454
  assign n10296 = ss_wdata[26]; // extract
  // port/rtl/VM2413/controller:456
  assign n10297 = ss_wdata[27]; // extract
  // port/rtl/VM2413/controller:262
  assign n10298 = n9856_vindex[5:1]; // extract
  // port/rtl/VM2413/controller:262
  assign n10299 = {n10298, n10297};
  // port/rtl/VM2413/controller:439
  assign n10302 = n10108 == 32'b00000000000000000000000001010101;
  // port/rtl/VM2413/controller:379
  assign n10303 = {n10302, n10288, n10275, n10222, n10175, n10137};
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10304 = n11232;
      6'b010000: n10304 = n10279;
      6'b001000: n10304 = n11232;
      6'b000100: n10304 = n11232;
      6'b000010: n10304 = n11232;
      6'b000001: n10304 = n11232;
      default: n10304 = n11232;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10305 = n11235;
      6'b010000: n10305 = n10280;
      6'b001000: n10305 = n11235;
      6'b000100: n10305 = n11235;
      6'b000010: n10305 = n11235;
      6'b000001: n10305 = n11235;
      default: n10305 = n11235;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10306 = n11236;
      6'b010000: n10306 = n10281;
      6'b001000: n10306 = n11236;
      6'b000100: n10306 = n11236;
      6'b000010: n10306 = n11236;
      6'b000001: n10306 = n11236;
      default: n10306 = n11236;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10307 = n11237;
      6'b010000: n10307 = n10282;
      6'b001000: n10307 = n11237;
      6'b000100: n10307 = n11237;
      6'b000010: n10307 = n11237;
      6'b000001: n10307 = n11237;
      default: n10307 = n11237;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10308 = n11238;
      6'b010000: n10308 = n10283;
      6'b001000: n10308 = n11238;
      6'b000100: n10308 = n11238;
      6'b000010: n10308 = n11238;
      6'b000001: n10308 = n11238;
      default: n10308 = n11238;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10309 = n11239;
      6'b010000: n10309 = n10284;
      6'b001000: n10309 = n11239;
      6'b000100: n10309 = n11239;
      6'b000010: n10309 = n11239;
      6'b000001: n10309 = n11239;
      default: n10309 = n11239;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10310 = n11240;
      6'b010000: n10310 = n10285;
      6'b001000: n10310 = n11240;
      6'b000100: n10310 = n11240;
      6'b000010: n10310 = n11240;
      6'b000001: n10310 = n11240;
      default: n10310 = n11240;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10311 = n11241;
      6'b010000: n10311 = n10286;
      6'b001000: n10311 = n11241;
      6'b000100: n10311 = n11241;
      6'b000010: n10311 = n11241;
      6'b000001: n10311 = n11241;
      default: n10311 = n11241;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10312 = n10289;
      6'b010000: n10312 = n11242;
      6'b001000: n10312 = n11242;
      6'b000100: n10312 = n11242;
      6'b000010: n10312 = n11242;
      6'b000001: n10312 = n11242;
      default: n10312 = n11242;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10313 = n10290;
      6'b010000: n10313 = n11243;
      6'b001000: n10313 = n11243;
      6'b000100: n10313 = n11243;
      6'b000010: n10313 = n11243;
      6'b000001: n10313 = n11243;
      default: n10313 = n11243;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10314 = n10291;
      6'b010000: n10314 = n11244;
      6'b001000: n10314 = n11244;
      6'b000100: n10314 = n11244;
      6'b000010: n10314 = n11244;
      6'b000001: n10314 = n11244;
      default: n10314 = n11244;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10315 = n10292;
      6'b010000: n10315 = n11245;
      6'b001000: n10315 = n11245;
      6'b000100: n10315 = n11245;
      6'b000010: n10315 = n11245;
      6'b000001: n10315 = n11245;
      default: n10315 = n11245;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10316 = n10293;
      6'b010000: n10316 = n11246;
      6'b001000: n10316 = n11246;
      6'b000100: n10316 = n11246;
      6'b000010: n10316 = n11246;
      6'b000001: n10316 = n11246;
      default: n10316 = n11246;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10317 = n10294;
      6'b010000: n10317 = n11247;
      6'b001000: n10317 = n11247;
      6'b000100: n10317 = n11247;
      6'b000010: n10317 = n11247;
      6'b000001: n10317 = n11247;
      default: n10317 = n11247;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10318 = n10295;
      6'b010000: n10318 = n11248;
      6'b001000: n10318 = n11248;
      6'b000100: n10318 = n11248;
      6'b000010: n10318 = n11248;
      6'b000001: n10318 = n11248;
      default: n10318 = n11248;
    endcase
  // port/rtl/VM2413/controller:160
  assign n10319 = inst_cache[3:0]; // extract
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10320 = n10319;
      6'b010000: n10320 = n10319;
      6'b001000: n10320 = n10319;
      6'b000100: n10320 = n10319;
      6'b000010: n10320 = n10164;
      6'b000001: n10320 = n10134;
      default: n10320 = n10319;
    endcase
  // port/rtl/VM2413/controller:160
  assign n10321 = inst_cache[7:4]; // extract
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10322 = n10321;
      6'b010000: n10322 = n10321;
      6'b001000: n10322 = n10321;
      6'b000100: n10322 = n10321;
      6'b000010: n10322 = n10161;
      6'b000001: n10322 = n10131;
      default: n10322 = n10321;
    endcase
  // port/rtl/VM2413/controller:160
  assign n10323 = inst_cache[11:8]; // extract
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10324 = n10323;
      6'b010000: n10324 = n10323;
      6'b001000: n10324 = n10323;
      6'b000100: n10324 = n10323;
      6'b000010: n10324 = n10158;
      6'b000001: n10324 = n10128;
      default: n10324 = n10323;
    endcase
  // port/rtl/VM2413/controller:160
  assign n10325 = inst_cache[15:12]; // extract
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10326 = n10325;
      6'b010000: n10326 = n10325;
      6'b001000: n10326 = n10325;
      6'b000100: n10326 = n10325;
      6'b000010: n10326 = n10155;
      6'b000001: n10326 = n10125;
      default: n10326 = n10325;
    endcase
  // port/rtl/VM2413/controller:160
  assign n10327 = inst_cache[19:16]; // extract
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10328 = n10327;
      6'b010000: n10328 = n10327;
      6'b001000: n10328 = n10327;
      6'b000100: n10328 = n10327;
      6'b000010: n10328 = n10152;
      6'b000001: n10328 = n10122;
      default: n10328 = n10327;
    endcase
  // port/rtl/VM2413/controller:160
  assign n10329 = inst_cache[23:20]; // extract
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10330 = n10329;
      6'b010000: n10330 = n10329;
      6'b001000: n10330 = n10329;
      6'b000100: n10330 = n10329;
      6'b000010: n10330 = n10149;
      6'b000001: n10330 = n10119;
      default: n10330 = n10329;
    endcase
  // port/rtl/VM2413/controller:160
  assign n10331 = inst_cache[27:24]; // extract
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10332 = n10331;
      6'b010000: n10332 = n10331;
      6'b001000: n10332 = n10331;
      6'b000100: n10332 = n10331;
      6'b000010: n10332 = n10146;
      6'b000001: n10332 = n10116;
      default: n10332 = n10331;
    endcase
  // port/rtl/VM2413/controller:160
  assign n10333 = inst_cache[31:28]; // extract
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10334 = n10333;
      6'b010000: n10334 = n10333;
      6'b001000: n10334 = n10333;
      6'b000100: n10334 = n10333;
      6'b000010: n10334 = n10143;
      6'b000001: n10334 = n10113;
      default: n10334 = n10333;
    endcase
  // port/rtl/VM2413/controller:160
  assign n10335 = inst_cache[35:32]; // extract
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10336 = n10335;
      6'b010000: n10336 = n10335;
      6'b001000: n10336 = n10335;
      6'b000100: n10336 = n10335;
      6'b000010: n10336 = n10140;
      6'b000001: n10336 = n10110;
      default: n10336 = n10335;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10337 = slot_voice_addr;
      6'b010000: n10337 = slot_voice_addr;
      6'b001000: n10337 = slot_voice_addr;
      6'b000100: n10337 = slot_voice_addr;
      6'b000010: n10337 = n10167;
      6'b000001: n10337 = slot_voice_addr;
      default: n10337 = slot_voice_addr;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10338 = user_voice_wr;
      6'b010000: n10338 = user_voice_wr;
      6'b001000: n10338 = user_voice_wr;
      6'b000100: n10338 = user_voice_wr;
      6'b000010: n10338 = n10173;
      6'b000001: n10338 = user_voice_wr;
      default: n10338 = user_voice_wr;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10339 = user_voice_addr;
      6'b010000: n10339 = user_voice_addr;
      6'b001000: n10339 = user_voice_addr;
      6'b000100: n10339 = user_voice_addr;
      6'b000010: n10339 = n10171;
      6'b000001: n10339 = user_voice_addr;
      default: n10339 = user_voice_addr;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10340 = user_voice_wdata;
      6'b010000: n10340 = user_voice_wdata;
      6'b001000: n10340 = n10268;
      6'b000100: n10340 = n10220;
      6'b000010: n10340 = user_voice_wdata;
      6'b000001: n10340 = user_voice_wdata;
      default: n10340 = user_voice_wdata;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10341 = regs_wr;
      6'b010000: n10341 = regs_wr;
      6'b001000: n10341 = n10269;
      6'b000100: n10341 = regs_wr;
      6'b000010: n10341 = regs_wr;
      6'b000001: n10341 = regs_wr;
      default: n10341 = regs_wr;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10342 = regs_addr;
      6'b010000: n10342 = regs_addr;
      6'b001000: n10342 = regs_addr;
      6'b000100: n10342 = regs_addr;
      6'b000010: n10342 = n10166;
      6'b000001: n10342 = regs_addr;
      default: n10342 = regs_addr;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10343 = regs_wdata;
      6'b010000: n10343 = regs_wdata;
      6'b001000: n10343 = n10273;
      6'b000100: n10343 = regs_wdata;
      6'b000010: n10343 = regs_wdata;
      6'b000001: n10343 = regs_wdata;
      default: n10343 = regs_wdata;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10344 = rflag;
      6'b010000: n10344 = n10278;
      6'b001000: n10344 = rflag;
      6'b000100: n10344 = rflag;
      6'b000010: n10344 = rflag;
      6'b000001: n10344 = rflag;
      default: n10344 = rflag;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10345 = n10296;
      6'b010000: n10345 = n9856_extra_mode;
      6'b001000: n10345 = n9856_extra_mode;
      6'b000100: n10345 = n9856_extra_mode;
      6'b000010: n10345 = n9856_extra_mode;
      6'b000001: n10345 = n9856_extra_mode;
      default: n10345 = n9856_extra_mode;
    endcase
  // port/rtl/VM2413/controller:379
  always @*
    case (n10303)
      6'b100000: n10346 = n10299;
      6'b010000: n10346 = n9856_vindex;
      6'b001000: n10346 = n9856_vindex;
      6'b000100: n10346 = n9856_vindex;
      6'b000010: n10346 = n9856_vindex;
      6'b000001: n10346 = n9856_vindex;
      default: n10346 = n9856_vindex;
    endcase
  // port/rtl/VM2413/controller:304
  assign n10386 = n10449 ? n10304 : n11232;
  // port/rtl/VM2413/controller:304
  assign n10387 = n10450 ? n10305 : n11235;
  // port/rtl/VM2413/controller:304
  assign n10388 = n10451 ? n10306 : n11236;
  // port/rtl/VM2413/controller:304
  assign n10389 = n10452 ? n10307 : n11237;
  // port/rtl/VM2413/controller:304
  assign n10390 = n10453 ? n10308 : n11238;
  // port/rtl/VM2413/controller:304
  assign n10391 = n10454 ? n10309 : n11239;
  // port/rtl/VM2413/controller:304
  assign n10392 = n10455 ? n10310 : n11240;
  // port/rtl/VM2413/controller:304
  assign n10393 = n10456 ? n10311 : n11241;
  // port/rtl/VM2413/controller:304
  assign n10394 = n10457 ? n10312 : n11242;
  // port/rtl/VM2413/controller:304
  assign n10395 = n10458 ? n10313 : n11243;
  // port/rtl/VM2413/controller:304
  assign n10396 = n10459 ? n10314 : n11244;
  // port/rtl/VM2413/controller:304
  assign n10397 = n10460 ? n10315 : n11245;
  // port/rtl/VM2413/controller:304
  assign n10398 = n10461 ? n10316 : n11246;
  // port/rtl/VM2413/controller:304
  assign n10399 = n10462 ? n10317 : n11247;
  // port/rtl/VM2413/controller:304
  assign n10400 = n10463 ? n10318 : n11248;
  // port/rtl/VM2413/controller:378
  assign n10401 = {n10336, n10334, n10332, n10330, n10328, n10326, n10324, n10322, n10320};
  // port/rtl/VM2413/controller:304
  assign n10402 = n10464 ? n10401 : inst_cache;
  // port/rtl/VM2413/controller:304
  assign n10403 = n10465 ? n10337 : slot_voice_addr;
  // port/rtl/VM2413/controller:304
  assign n10404 = n10466 ? n10338 : user_voice_wr;
  // port/rtl/VM2413/controller:304
  assign n10405 = n10467 ? n10339 : user_voice_addr;
  // port/rtl/VM2413/controller:304
  assign n10406 = n10468 ? n10340 : user_voice_wdata;
  // port/rtl/VM2413/controller:304
  assign n10407 = n10469 ? n10341 : regs_wr;
  // port/rtl/VM2413/controller:304
  assign n10408 = n10470 ? n10342 : regs_addr;
  // port/rtl/VM2413/controller:304
  assign n10409 = n10471 ? n10343 : regs_wdata;
  // port/rtl/VM2413/controller:304
  assign n10410 = n10472 ? n10344 : rflag;
  // port/rtl/VM2413/controller:304
  assign n10411 = n10473 ? n10345 : n9856_extra_mode;
  // port/rtl/VM2413/controller:304
  assign n10412 = n10474 ? n10346 : n9856_vindex;
  // port/rtl/VM2413/controller:304
  assign n10449 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10450 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10451 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10452 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10453 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10454 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10455 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10456 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10457 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10458 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10459 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10460 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10461 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10462 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10463 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10464 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10465 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10466 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10467 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10468 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10469 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10470 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10471 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10472 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10473 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10474 = ss_write & n9896;
  // port/rtl/VM2413/controller:304
  assign n10505 = n9896 ? n10107 : 32'b00000000000000000000000000000000;
  // port/rtl/VM2413/controller:463
  assign n10507 = ~ss_hold;
  // port/rtl/VM2413/controller:466
  assign n10509 = stage == 2'b00;
  // port/rtl/VM2413/controller:467
  assign n10510 = slot[4:1]; // extract
  // port/rtl/VM2413/controller:463
  assign n10511 = n11064 ? n10510 : n10408;
  // port/rtl/VM2413/controller:465
  assign n10512 = n10509 & clkena;
  // port/rtl/VM2413/controller:475
  assign n10514 = stage == 2'b00;
  // port/rtl/VM2413/controller:476
  assign n10515 = rflag[5]; // extract
  // port/rtl/VM2413/controller:476
  assign n10517 = $unsigned(w_channel) >= $unsigned(4'b0110);
  // port/rtl/VM2413/controller:476
  assign n10518 = n10517 & n10515;
  // port/rtl/VM2413/controller:478
  assign n10519 = {27'b0, slot};  // uext
  // port/rtl/VM2413/controller:478
  assign n10521 = n10519 - 32'b00000000000000000000000000001100;
  // port/rtl/VM2413/controller:478
  assign n10523 = n10521 + 32'b00000000000000000000000000100000;
  // port/rtl/VM2413/controller:478
  assign n10524 = n10523[5:0];  // trunc
  // port/rtl/VM2413/controller:480
  assign n10525 = {27'b0, slot};  // uext
  // port/rtl/VM2413/controller:480
  assign n10527 = $signed(n10525) / $signed(32'b00000000000000000000000000000010); // sdiv
  // port/rtl/VM2413/controller:480
  assign n10528 = n10527[3:0];  // trunc
  // port/rtl/VM2413/controller:480
  assign n10530 = 4'b1000 - n10528;
  // port/rtl/VM2413/controller:480
  assign n10533 = {28'b0, n11274};  // uext
  // port/rtl/VM2413/controller:480
  assign n10535 = $signed(n10533) * $signed(32'b00000000000000000000000000000010); // smul
  // port/rtl/VM2413/controller:480
  assign n10536 = {27'b0, slot};  // uext
  // port/rtl/VM2413/controller:480
  assign n10537 = n10536[0]; // extract
  // port/rtl/VM2413/controller:480
  assign n10538 = {31'b0, n10537};  // uext
  // port/rtl/VM2413/controller:480
  assign n10539 = n10535 + n10538;
  // port/rtl/VM2413/controller:480
  assign n10540 = n10539[5:0];  // trunc
  // port/rtl/VM2413/controller:476
  assign n10541 = n10518 ? n10524 : n10540;
  // port/rtl/VM2413/controller:463
  assign n10542 = n11059 ? n10541 : n10403;
  // port/rtl/VM2413/controller:474
  assign n10543 = n10514 & clkena;
  // port/rtl/VM2413/controller:497
  assign n10544 = {27'b0, slot};  // uext
  // port/rtl/VM2413/controller:497
  assign n10545 = n10544[0]; // extract
  // port/rtl/VM2413/controller:497
  assign n10547 = {5'b0, n10545};  // uext
  // port/rtl/VM2413/controller:493
  assign n10549 = stage == 2'b00;
  // port/rtl/VM2413/controller:513
  assign n10551 = stage == 2'b01;
  // port/rtl/VM2413/controller:525
  assign n10552 = ~n10411;
  // port/rtl/VM2413/controller:525
  assign n10553 = {24'b0, addr};  // uext
  // port/rtl/VM2413/controller:525
  assign n10555 = $signed(n10553) < $signed(32'b00000000000000000000000000001000);
  // port/rtl/VM2413/controller:525
  assign n10556 = n10555 & n10552;
  // port/rtl/VM2413/controller:530
  assign n10557 = addr[2:1]; // extract
  // port/rtl/VM2413/controller:532
  assign n10558 = addr[0]; // extract
  // port/rtl/VM2413/controller:532
  assign n10559 = {31'b0, n10558};  // uext
  // port/rtl/VM2413/controller:532
  assign n10560 = {26'b0, n10412};  // uext
  // port/rtl/VM2413/controller:532
  assign n10561 = n10560[0]; // extract
  // port/rtl/VM2413/controller:532
  assign n10562 = {31'b0, n10561};  // uext
  // port/rtl/VM2413/controller:532
  assign n10563 = n10559 == n10562;
  // port/rtl/VM2413/controller:533
  assign n10564 = data[7]; // extract
  // port/rtl/VM2413/controller:534
  assign n10565 = data[6]; // extract
  // port/rtl/VM2413/controller:535
  assign n10566 = data[5]; // extract
  // port/rtl/VM2413/controller:536
  assign n10567 = data[4]; // extract
  // port/rtl/VM2413/controller:537
  assign n10568 = data[3:0]; // extract
  // port/rtl/VM2413/controller:532
  assign n10570 = n10563 ? 1'b1 : n10404;
  // port/rtl/VM2413/controller:532
  assign n10571 = {n10568, n10567, n10566, n10565, n10564};
  // port/rtl/VM2413/controller:228
  assign n10572 = user_voice_rdata[7:0]; // extract
  // port/rtl/VM2413/controller:532
  assign n10573 = n10563 ? n10571 : n10572;
  // port/rtl/VM2413/controller:531
  assign n10575 = n10557 == 2'b00;
  // port/rtl/VM2413/controller:542
  assign n10576 = addr[0]; // extract
  // port/rtl/VM2413/controller:542
  assign n10577 = ~n10576;
  // port/rtl/VM2413/controller:542
  assign n10578 = {26'b0, n10412};  // uext
  // port/rtl/VM2413/controller:542
  assign n10579 = n10578[0]; // extract
  // port/rtl/VM2413/controller:542
  assign n10580 = {31'b0, n10579};  // uext
  // port/rtl/VM2413/controller:542
  assign n10582 = n10580 == 32'b00000000000000000000000000000000;
  // port/rtl/VM2413/controller:542
  assign n10583 = n10582 & n10577;
  // port/rtl/VM2413/controller:543
  assign n10584 = data[7:6]; // extract
  // port/rtl/VM2413/controller:544
  assign n10585 = data[5:0]; // extract
  // port/rtl/VM2413/controller:546
  assign n10586 = addr[0]; // extract
  // port/rtl/VM2413/controller:546
  assign n10587 = {26'b0, n10412};  // uext
  // port/rtl/VM2413/controller:546
  assign n10588 = n10587[0]; // extract
  // port/rtl/VM2413/controller:546
  assign n10589 = {31'b0, n10588};  // uext
  // port/rtl/VM2413/controller:546
  assign n10591 = n10589 == 32'b00000000000000000000000000000000;
  // port/rtl/VM2413/controller:546
  assign n10592 = n10591 & n10586;
  // port/rtl/VM2413/controller:547
  assign n10593 = data[3]; // extract
  // port/rtl/VM2413/controller:548
  assign n10594 = data[2:0]; // extract
  // port/rtl/VM2413/controller:550
  assign n10595 = addr[0]; // extract
  // port/rtl/VM2413/controller:550
  assign n10596 = {26'b0, n10412};  // uext
  // port/rtl/VM2413/controller:550
  assign n10597 = n10596[0]; // extract
  // port/rtl/VM2413/controller:550
  assign n10598 = {31'b0, n10597};  // uext
  // port/rtl/VM2413/controller:550
  assign n10600 = n10598 == 32'b00000000000000000000000000000001;
  // port/rtl/VM2413/controller:550
  assign n10601 = n10600 & n10595;
  // port/rtl/VM2413/controller:551
  assign n10602 = data[7:6]; // extract
  // port/rtl/VM2413/controller:552
  assign n10603 = data[4]; // extract
  // port/rtl/VM2413/controller:550
  assign n10605 = n10601 ? 1'b1 : n10404;
  // port/rtl/VM2413/controller:228
  assign n10606 = user_voice_rdata[9:8]; // extract
  // port/rtl/VM2413/controller:550
  assign n10607 = n10601 ? n10602 : n10606;
  // port/rtl/VM2413/controller:228
  assign n10608 = user_voice_rdata[16]; // extract
  // port/rtl/VM2413/controller:550
  assign n10609 = n10601 ? n10603 : n10608;
  // port/rtl/VM2413/controller:546
  assign n10611 = n10592 ? 1'b1 : n10605;
  // port/rtl/VM2413/controller:546
  assign n10612 = {n10594, n10593};
  // port/rtl/VM2413/controller:228
  assign n10613 = user_voice_rdata[9:8]; // extract
  // port/rtl/VM2413/controller:546
  assign n10614 = n10592 ? n10613 : n10607;
  // port/rtl/VM2413/controller:546
  assign n10615 = n10612[0]; // extract
  // port/rtl/VM2413/controller:546
  assign n10616 = n10592 ? n10615 : n10609;
  // port/rtl/VM2413/controller:546
  assign n10617 = n10612[3:1]; // extract
  // port/rtl/VM2413/controller:228
  assign n10618 = user_voice_rdata[19:17]; // extract
  // port/rtl/VM2413/controller:546
  assign n10619 = n10592 ? n10617 : n10618;
  // port/rtl/VM2413/controller:542
  assign n10621 = n10583 ? 1'b1 : n10611;
  // port/rtl/VM2413/controller:542
  assign n10622 = {n10619, n10616};
  // port/rtl/VM2413/controller:542
  assign n10623 = {n10585, n10584};
  // port/rtl/VM2413/controller:542
  assign n10624 = n10623[1:0]; // extract
  // port/rtl/VM2413/controller:542
  assign n10625 = n10583 ? n10624 : n10614;
  // port/rtl/VM2413/controller:542
  assign n10626 = n10623[7:2]; // extract
  // port/rtl/VM2413/controller:228
  assign n10627 = user_voice_rdata[15:10]; // extract
  // port/rtl/VM2413/controller:542
  assign n10628 = n10583 ? n10626 : n10627;
  // port/rtl/VM2413/controller:228
  assign n10629 = user_voice_rdata[19:16]; // extract
  // port/rtl/VM2413/controller:542
  assign n10630 = n10583 ? n10629 : n10622;
  // port/rtl/VM2413/controller:541
  assign n10632 = n10557 == 2'b01;
  // port/rtl/VM2413/controller:557
  assign n10633 = addr[0]; // extract
  // port/rtl/VM2413/controller:557
  assign n10634 = {31'b0, n10633};  // uext
  // port/rtl/VM2413/controller:557
  assign n10635 = {26'b0, n10412};  // uext
  // port/rtl/VM2413/controller:557
  assign n10636 = n10635[0]; // extract
  // port/rtl/VM2413/controller:557
  assign n10637 = {31'b0, n10636};  // uext
  // port/rtl/VM2413/controller:557
  assign n10638 = n10634 == n10637;
  // port/rtl/VM2413/controller:558
  assign n10639 = data[7:4]; // extract
  // port/rtl/VM2413/controller:559
  assign n10640 = data[3:0]; // extract
  // port/rtl/VM2413/controller:557
  assign n10642 = n10638 ? 1'b1 : n10404;
  // port/rtl/VM2413/controller:557
  assign n10643 = {n10640, n10639};
  // port/rtl/VM2413/controller:228
  assign n10644 = user_voice_rdata[27:20]; // extract
  // port/rtl/VM2413/controller:557
  assign n10645 = n10638 ? n10643 : n10644;
  // port/rtl/VM2413/controller:556
  assign n10647 = n10557 == 2'b10;
  // port/rtl/VM2413/controller:564
  assign n10648 = addr[0]; // extract
  // port/rtl/VM2413/controller:564
  assign n10649 = {31'b0, n10648};  // uext
  // port/rtl/VM2413/controller:564
  assign n10650 = {26'b0, n10412};  // uext
  // port/rtl/VM2413/controller:564
  assign n10651 = n10650[0]; // extract
  // port/rtl/VM2413/controller:564
  assign n10652 = {31'b0, n10651};  // uext
  // port/rtl/VM2413/controller:564
  assign n10653 = n10649 == n10652;
  // port/rtl/VM2413/controller:565
  assign n10654 = data[7:4]; // extract
  // port/rtl/VM2413/controller:566
  assign n10655 = data[3:0]; // extract
  // port/rtl/VM2413/controller:564
  assign n10657 = n10653 ? 1'b1 : n10404;
  // port/rtl/VM2413/controller:564
  assign n10658 = {n10655, n10654};
  // port/rtl/VM2413/controller:228
  assign n10659 = user_voice_rdata[35:28]; // extract
  // port/rtl/VM2413/controller:564
  assign n10660 = n10653 ? n10658 : n10659;
  // port/rtl/VM2413/controller:563
  assign n10662 = n10557 == 2'b11;
  // port/rtl/VM2413/controller:530
  assign n10663 = {n10662, n10647, n10632, n10575};
  // port/rtl/VM2413/controller:530
  always @*
    case (n10663)
      4'b1000: n10665 = n10657;
      4'b0100: n10665 = n10642;
      4'b0010: n10665 = n10621;
      4'b0001: n10665 = n10570;
      default: n10665 = 1'bX;
    endcase
  // port/rtl/VM2413/controller:228
  assign n10666 = user_voice_rdata[7:0]; // extract
  // port/rtl/VM2413/controller:530
  always @*
    case (n10663)
      4'b1000: n10668 = n10666;
      4'b0100: n10668 = n10666;
      4'b0010: n10668 = n10666;
      4'b0001: n10668 = n10573;
      default: n10668 = 8'bX;
    endcase
  // port/rtl/VM2413/controller:228
  assign n10669 = user_voice_rdata[9:8]; // extract
  // port/rtl/VM2413/controller:530
  always @*
    case (n10663)
      4'b1000: n10671 = n10669;
      4'b0100: n10671 = n10669;
      4'b0010: n10671 = n10625;
      4'b0001: n10671 = n10669;
      default: n10671 = 2'bX;
    endcase
  // port/rtl/VM2413/controller:228
  assign n10672 = user_voice_rdata[15:10]; // extract
  // port/rtl/VM2413/controller:530
  always @*
    case (n10663)
      4'b1000: n10674 = n10672;
      4'b0100: n10674 = n10672;
      4'b0010: n10674 = n10628;
      4'b0001: n10674 = n10672;
      default: n10674 = 6'bX;
    endcase
  // port/rtl/VM2413/controller:228
  assign n10675 = user_voice_rdata[19:16]; // extract
  // port/rtl/VM2413/controller:530
  always @*
    case (n10663)
      4'b1000: n10677 = n10675;
      4'b0100: n10677 = n10675;
      4'b0010: n10677 = n10630;
      4'b0001: n10677 = n10675;
      default: n10677 = 4'bX;
    endcase
  // port/rtl/VM2413/controller:228
  assign n10678 = user_voice_rdata[27:20]; // extract
  // port/rtl/VM2413/controller:530
  always @*
    case (n10663)
      4'b1000: n10680 = n10678;
      4'b0100: n10680 = n10645;
      4'b0010: n10680 = n10678;
      4'b0001: n10680 = n10678;
      default: n10680 = 8'bX;
    endcase
  // port/rtl/VM2413/controller:228
  assign n10681 = user_voice_rdata[35:28]; // extract
  // port/rtl/VM2413/controller:530
  always @*
    case (n10663)
      4'b1000: n10683 = n10660;
      4'b0100: n10683 = n10681;
      4'b0010: n10683 = n10681;
      4'b0001: n10683 = n10681;
      default: n10683 = 8'bX;
    endcase
  // port/rtl/VM2413/controller:228
  assign n10689 = {n10683, n10680, n10677, n10674, n10671, n10668};
  // port/rtl/VM2413/controller:573
  assign n10690 = {24'b0, addr};  // uext
  // port/rtl/VM2413/controller:573
  assign n10692 = n10690 == 32'b00000000000000000000000000001110;
  // port/rtl/VM2413/controller:577
  assign n10693 = {24'b0, addr};  // uext
  // port/rtl/VM2413/controller:577
  assign n10695 = $signed(n10693) < $signed(32'b00000000000000000000000000010000);
  // port/rtl/VM2413/controller:581
  assign n10696 = {24'b0, addr};  // uext
  // port/rtl/VM2413/controller:581
  assign n10698 = $signed(n10696) <= $signed(32'b00000000000000000000000000111111);
  // port/rtl/VM2413/controller:583
  assign n10699 = addr[3:0]; // extract
  // port/rtl/VM2413/controller:583
  assign n10700 = {28'b0, n10699};  // uext
  // port/rtl/VM2413/controller:583
  assign n10701 = {27'b0, slot};  // uext
  // port/rtl/VM2413/controller:583
  assign n10703 = $signed(n10701) / $signed(32'b00000000000000000000000000000010); // sdiv
  // port/rtl/VM2413/controller:583
  assign n10704 = n10700 == n10703;
  // port/rtl/VM2413/controller:585
  assign n10705 = addr[5:4]; // extract
  // port/rtl/VM2413/controller:586
  assign n10707 = n10705 == 2'b01;
  // port/rtl/VM2413/controller:590
  assign n10708 = data[5]; // extract
  // port/rtl/VM2413/controller:591
  assign n10709 = data[4]; // extract
  // port/rtl/VM2413/controller:592
  assign n10710 = data[3:1]; // extract
  // port/rtl/VM2413/controller:593
  assign n10711 = data[0]; // extract
  // port/rtl/VM2413/controller:589
  assign n10713 = n10705 == 2'b10;
  // port/rtl/VM2413/controller:596
  assign n10714 = data[7:4]; // extract
  // port/rtl/VM2413/controller:597
  assign n10715 = data[3:0]; // extract
  // port/rtl/VM2413/controller:595
  assign n10717 = n10705 == 2'b11;
  // port/rtl/VM2413/controller:585
  assign n10718 = {n10717, n10713, n10707};
  // port/rtl/VM2413/controller:585
  always @*
    case (n10718)
      3'b100: n10722 = 1'b1;
      3'b010: n10722 = 1'b1;
      3'b001: n10722 = 1'b1;
      default: n10722 = n10407;
    endcase
  // port/rtl/VM2413/controller:227
  assign n10723 = regs_rdata[7:0]; // extract
  // port/rtl/VM2413/controller:585
  always @*
    case (n10718)
      3'b100: n10724 = n10723;
      3'b010: n10724 = n10723;
      3'b001: n10724 = data;
      default: n10724 = n10723;
    endcase
  // port/rtl/VM2413/controller:227
  assign n10725 = regs_rdata[8]; // extract
  // port/rtl/VM2413/controller:585
  always @*
    case (n10718)
      3'b100: n10726 = n10725;
      3'b010: n10726 = n10711;
      3'b001: n10726 = n10725;
      default: n10726 = n10725;
    endcase
  // port/rtl/VM2413/controller:227
  assign n10727 = regs_rdata[11:9]; // extract
  // port/rtl/VM2413/controller:585
  always @*
    case (n10718)
      3'b100: n10728 = n10727;
      3'b010: n10728 = n10710;
      3'b001: n10728 = n10727;
      default: n10728 = n10727;
    endcase
  // port/rtl/VM2413/controller:227
  assign n10729 = regs_rdata[12]; // extract
  // port/rtl/VM2413/controller:585
  always @*
    case (n10718)
      3'b100: n10730 = n10729;
      3'b010: n10730 = n10709;
      3'b001: n10730 = n10729;
      default: n10730 = n10729;
    endcase
  // port/rtl/VM2413/controller:227
  assign n10731 = regs_rdata[13]; // extract
  // port/rtl/VM2413/controller:585
  always @*
    case (n10718)
      3'b100: n10732 = n10731;
      3'b010: n10732 = n10708;
      3'b001: n10732 = n10731;
      default: n10732 = n10731;
    endcase
  // port/rtl/VM2413/controller:227
  assign n10733 = regs_rdata[19:16]; // extract
  // port/rtl/VM2413/controller:585
  always @*
    case (n10718)
      3'b100: n10734 = n10715;
      3'b010: n10734 = n10733;
      3'b001: n10734 = n10733;
      default: n10734 = n10733;
    endcase
  // port/rtl/VM2413/controller:227
  assign n10735 = regs_rdata[23:20]; // extract
  // port/rtl/VM2413/controller:585
  always @*
    case (n10718)
      3'b100: n10736 = n10714;
      3'b010: n10736 = n10735;
      3'b001: n10736 = n10735;
      default: n10736 = n10735;
    endcase
  // port/rtl/VM2413/controller:227
  assign n10743 = regs_rdata[15:14]; // extract
  // port/rtl/VM2413/controller:227
  assign n10744 = {n10736, n10734, n10743, n10732, n10730, n10728, n10726, n10724};
  // port/rtl/VM2413/controller:581
  assign n10745 = n10758 ? n10722 : n10407;
  // port/rtl/VM2413/controller:581
  assign n10746 = n10759 ? n10744 : n10409;
  // port/rtl/VM2413/controller:605
  assign n10749 = {24'b0, addr};  // uext
  // port/rtl/VM2413/controller:605
  assign n10751 = n10749 == 32'b00000000000000000000000011110000;
  // port/rtl/VM2413/controller:607
  assign n10753 = data == 8'b10000000;
  // port/rtl/VM2413/controller:607
  assign n10756 = n10753 ? 1'b1 : 1'b0;
  // port/rtl/VM2413/controller:605
  assign n10757 = n10751 ? n10756 : n10411;
  // port/rtl/VM2413/controller:581
  assign n10758 = n10704 & n10698;
  // port/rtl/VM2413/controller:581
  assign n10759 = n10704 & n10698;
  // port/rtl/VM2413/controller:581
  assign n10761 = n10698 ? n10411 : n10757;
  // port/rtl/VM2413/controller:577
  assign n10762 = n10695 ? n10407 : n10745;
  // port/rtl/VM2413/controller:577
  assign n10763 = n10695 ? n10409 : n10746;
  // port/rtl/VM2413/controller:577
  assign n10765 = n10695 ? n10411 : n10761;
  // port/rtl/VM2413/controller:573
  assign n10766 = n10692 ? n10407 : n10762;
  // port/rtl/VM2413/controller:573
  assign n10767 = n10692 ? n10409 : n10763;
  // port/rtl/VM2413/controller:573
  assign n10768 = n10692 ? data : n10410;
  // port/rtl/VM2413/controller:573
  assign n10770 = n10692 ? n10411 : n10765;
  // port/rtl/VM2413/controller:521
  assign n10771 = n10780 ? n10665 : n10404;
  // port/rtl/VM2413/controller:521
  assign n10772 = n10781 ? n10689 : n10406;
  // port/rtl/VM2413/controller:525
  assign n10773 = n10556 ? n10407 : n10766;
  // port/rtl/VM2413/controller:525
  assign n10774 = n10556 ? n10409 : n10767;
  // port/rtl/VM2413/controller:525
  assign n10775 = n10556 ? n10410 : n10768;
  // port/rtl/VM2413/controller:525
  assign n10779 = n10556 ? n10411 : n10770;
  // port/rtl/VM2413/controller:521
  assign n10780 = n10556 & wr;
  // port/rtl/VM2413/controller:521
  assign n10781 = n10556 & wr;
  // port/rtl/VM2413/controller:521
  assign n10782 = wr ? n10773 : n10407;
  // port/rtl/VM2413/controller:521
  assign n10783 = wr ? n10774 : n10409;
  // port/rtl/VM2413/controller:521
  assign n10784 = wr ? n10775 : n10410;
  // port/rtl/VM2413/controller:521
  assign n10787 = wr ? n10779 : n10411;
  // port/rtl/VM2413/controller:519
  assign n10789 = stage == 2'b10;
  // port/rtl/VM2413/controller:626
  assign n10790 = {27'b0, slot};  // uext
  // port/rtl/VM2413/controller:626
  assign n10792 = $signed(n10790) / $signed(32'b00000000000000000000000000000010); // sdiv
  // port/rtl/VM2413/controller:626
  assign n10793 = n10792[3:0];  // trunc
  // port/rtl/VM2413/controller:626
  assign n10795 = 4'b1000 - n10793;
  // port/rtl/VM2413/controller:626
  assign n10797 = regs_rdata[23:20]; // extract
  // port/rtl/VM2413/controller:628
  assign n10800 = rflag[5]; // extract
  // port/rtl/VM2413/controller:631
  assign n10801 = rflag[5]; // extract
  // port/rtl/VM2413/controller:631
  assign n10803 = $unsigned(5'b01100) <= $unsigned(slot);
  // port/rtl/VM2413/controller:631
  assign n10804 = n10803 & n10801;
  // port/rtl/VM2413/controller:634
  assign n10805 = rflag[4]; // extract
  // port/rtl/VM2413/controller:633
  assign n10807 = slot == 5'b01100;
  // port/rtl/VM2413/controller:633
  assign n10809 = slot == 5'b01101;
  // port/rtl/VM2413/controller:633
  assign n10810 = n10807 | n10809;
  // port/rtl/VM2413/controller:636
  assign n10811 = rflag[0]; // extract
  // port/rtl/VM2413/controller:635
  assign n10813 = slot == 5'b01110;
  // port/rtl/VM2413/controller:638
  assign n10814 = rflag[3]; // extract
  // port/rtl/VM2413/controller:637
  assign n10816 = slot == 5'b01111;
  // port/rtl/VM2413/controller:640
  assign n10817 = rflag[2]; // extract
  // port/rtl/VM2413/controller:639
  assign n10819 = slot == 5'b10000;
  // port/rtl/VM2413/controller:642
  assign n10820 = rflag[1]; // extract
  // port/rtl/VM2413/controller:641
  assign n10822 = slot == 5'b10001;
  // port/rtl/VM2413/controller:632
  assign n10823 = {n10822, n10819, n10816, n10813, n10810};
  // port/rtl/VM2413/controller:632
  always @*
    case (n10823)
      5'b10000: n10824 = n10820;
      5'b01000: n10824 = n10817;
      5'b00100: n10824 = n10814;
      5'b00010: n10824 = n10811;
      5'b00001: n10824 = n10805;
      default: n10824 = n9856_kflag;
    endcase
  // port/rtl/VM2413/controller:631
  assign n10826 = n10804 ? n10824 : 1'b0;
  // port/rtl/VM2413/controller:649
  assign n10827 = regs_rdata[12]; // extract
  // port/rtl/VM2413/controller:649
  assign n10828 = n10826 | n10827;
  // port/rtl/VM2413/controller:652
  assign n10829 = regs_rdata[8:5]; // extract
  // port/rtl/VM2413/controller:652
  assign n10837 = {1'b0, n11271};
  // port/rtl/VM2413/controller:653
  assign n10838 = regs_rdata[11:9]; // extract
  // port/rtl/VM2413/controller:653
  assign n10840 = 3'b111 - n10838;
  // port/rtl/VM2413/controller:653
  assign n10842 = {1'b0, n10840};
  // port/rtl/VM2413/controller:653
  assign n10844 = {n10842, 3'b000};
  // port/rtl/VM2413/controller:653
  assign n10845 = n10837 - n10844;
  // port/rtl/VM2413/controller:653
  assign n10847 = {n10845, 1'b0};
  // port/rtl/VM2413/controller:655
  assign n10848 = n10847[7]; // extract
  // port/rtl/VM2413/controller:655
  assign n10849 = slot_voice_data[9:8]; // extract
  // port/rtl/VM2413/controller:655
  assign n10851 = n10849 == 2'b00;
  // port/rtl/VM2413/controller:655
  assign n10852 = n10848 | n10851;
  // port/rtl/VM2413/controller:658
  assign n10853 = slot_voice_data[9:8]; // extract
  // port/rtl/VM2413/controller:658
  assign n10855 = 2'b11 - n10853;
  // port/rtl/VM2413/controller:658
  assign n10856 = n10847 >> n10855;
  // port/rtl/VM2413/controller:655
  assign n10858 = n10852 ? 8'b00000000 : n10856;
  // port/rtl/VM2413/controller:662
  assign n10859 = rflag[5]; // extract
  // port/rtl/VM2413/controller:662
  assign n10861 = slot == 5'b01110;
  // port/rtl/VM2413/controller:662
  assign n10863 = slot == 5'b10000;
  // port/rtl/VM2413/controller:662
  assign n10864 = n10861 | n10863;
  // port/rtl/VM2413/controller:662
  assign n10865 = n10864 & n10859;
  // port/rtl/VM2413/controller:663
  assign n10866 = regs_rdata[23:20]; // extract
  // port/rtl/VM2413/controller:663
  assign n10868 = {1'b0, n10866};
  // port/rtl/VM2413/controller:663
  assign n10870 = {n10868, 3'b000};
  // port/rtl/VM2413/controller:664
  assign n10871 = slot[0]; // extract
  // port/rtl/VM2413/controller:664
  assign n10872 = ~n10871;
  // port/rtl/VM2413/controller:665
  assign n10873 = slot_voice_data[15:10]; // extract
  // port/rtl/VM2413/controller:665
  assign n10875 = {1'b0, n10873};
  // port/rtl/VM2413/controller:665
  assign n10877 = {n10875, 1'b0};
  // port/rtl/VM2413/controller:667
  assign n10878 = regs_rdata[19:16]; // extract
  // port/rtl/VM2413/controller:667
  assign n10880 = {1'b0, n10878};
  // port/rtl/VM2413/controller:667
  assign n10882 = {n10880, 3'b000};
  // port/rtl/VM2413/controller:664
  assign n10883 = n10872 ? n10877 : n10882;
  // port/rtl/VM2413/controller:662
  assign n10884 = n10865 ? n10870 : n10883;
  // port/rtl/VM2413/controller:670
  assign n10885 = n10884 + n10858;
  // port/rtl/VM2413/controller:672
  assign n10886 = n10885[7]; // extract
  // port/rtl/VM2413/controller:675
  assign n10887 = n10885[6:0]; // extract
  // port/rtl/VM2413/controller:672
  assign n10889 = n10886 ? 7'b1111111 : n10887;
  // port/rtl/VM2413/controller:679
  assign n10890 = regs_rdata[8:0]; // extract
  // port/rtl/VM2413/controller:680
  assign n10891 = regs_rdata[11:9]; // extract
  // port/rtl/VM2413/controller:683
  assign n10892 = rflag[5]; // extract
  // port/rtl/VM2413/controller:683
  assign n10894 = $unsigned(5'b01110) <= $unsigned(slot);
  // port/rtl/VM2413/controller:683
  assign n10895 = n10894 & n10892;
  // port/rtl/VM2413/controller:684
  assign n10896 = slot_voice_data[3]; // extract
  // port/rtl/VM2413/controller:687
  assign n10897 = regs_rdata[11:10]; // extract
  // port/rtl/VM2413/controller:687
  assign n10899 = {2'b00, n10897};
  // port/rtl/VM2413/controller:684
  assign n10901 = n10896 ? 4'b0101 : n10899;
  // port/rtl/VM2413/controller:690
  assign n10902 = slot_voice_data[3]; // extract
  // port/rtl/VM2413/controller:691
  assign n10903 = regs_rdata[11:9]; // extract
  // port/rtl/VM2413/controller:691
  assign n10904 = regs_rdata[8]; // extract
  // port/rtl/VM2413/controller:691
  assign n10905 = {n10903, n10904};
  // port/rtl/VM2413/controller:693
  assign n10906 = regs_rdata[11:10]; // extract
  // port/rtl/VM2413/controller:693
  assign n10908 = {2'b00, n10906};
  // port/rtl/VM2413/controller:690
  assign n10909 = n10902 ? n10905 : n10908;
  // port/rtl/VM2413/controller:683
  assign n10910 = n10895 ? n10901 : n10909;
  // port/rtl/VM2413/controller:701
  assign n10911 = slot_voice_data[0]; // extract
  // port/rtl/VM2413/controller:702
  assign n10912 = slot_voice_data[1]; // extract
  // port/rtl/VM2413/controller:703
  assign n10913 = slot_voice_data[7:4]; // extract
  // port/rtl/VM2413/controller:704
  assign n10914 = slot_voice_data[16]; // extract
  // port/rtl/VM2413/controller:705
  assign n10915 = slot_voice_data[19:17]; // extract
  // port/rtl/VM2413/controller:708
  assign n10916 = slot_voice_data[23:20]; // extract
  // port/rtl/VM2413/controller:709
  assign n10917 = slot_voice_data[27:24]; // extract
  // port/rtl/VM2413/controller:710
  assign n10918 = slot_voice_data[31:28]; // extract
  // port/rtl/VM2413/controller:714
  assign n10919 = slot_voice_data[2]; // extract
  // port/rtl/VM2413/controller:717
  assign n10920 = slot_voice_data[35:32]; // extract
  // port/rtl/VM2413/controller:714
  assign n10922 = n10919 ? 4'b0000 : n10920;
  // port/rtl/VM2413/controller:720
  assign n10923 = slot[0]; // extract
  // port/rtl/VM2413/controller:720
  assign n10924 = ~n10923;
  // port/rtl/VM2413/controller:720
  assign n10925 = rflag[5]; // extract
  // port/rtl/VM2413/controller:720
  assign n10926 = {27'b0, slot};  // uext
  // port/rtl/VM2413/controller:720
  assign n10928 = $signed(n10926) / $signed(32'b00000000000000000000000000000010); // sdiv
  // port/rtl/VM2413/controller:720
  assign n10930 = $signed(32'b00000000000000000000000000000111) <= $signed(n10928);
  // port/rtl/VM2413/controller:720
  assign n10931 = n10930 & n10925;
  // port/rtl/VM2413/controller:720
  assign n10932 = ~n10931;
  // port/rtl/VM2413/controller:720
  assign n10933 = n10932 & n10924;
  // port/rtl/VM2413/controller:722
  assign n10934 = regs_rdata[13]; // extract
  // port/rtl/VM2413/controller:724
  assign n10935 = slot_voice_data[2]; // extract
  // port/rtl/VM2413/controller:724
  assign n10936 = ~n10935;
  // port/rtl/VM2413/controller:727
  assign n10937 = slot_voice_data[35:32]; // extract
  // port/rtl/VM2413/controller:724
  assign n10939 = n10936 ? 4'b0111 : n10937;
  // port/rtl/VM2413/controller:722
  assign n10941 = n10934 ? 4'b0101 : n10939;
  // port/rtl/VM2413/controller:720
  assign n10943 = n10933 ? 4'b0000 : n10941;
  // port/rtl/VM2413/controller:713
  assign n10944 = n10828 ? n10922 : n10943;
  // port/rtl/VM2413/controller:620
  assign n10946 = stage == 2'b11;
  // port/rtl/VM2413/controller:489
  assign n10947 = {n10946, n10789, n10551, n10549};
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10949 = n10911;
      4'b0100: n10949 = n10386;
      4'b0010: n10949 = n10386;
      4'b0001: n10949 = n10386;
      default: n10949 = 1'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10951 = n10912;
      4'b0100: n10951 = n10387;
      4'b0010: n10951 = n10387;
      4'b0001: n10951 = n10387;
      default: n10951 = 1'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10953 = n10914;
      4'b0100: n10953 = n10388;
      4'b0010: n10953 = n10388;
      4'b0001: n10953 = n10388;
      default: n10953 = 1'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10955 = n10913;
      4'b0100: n10955 = n10389;
      4'b0010: n10955 = n10389;
      4'b0001: n10955 = n10389;
      default: n10955 = 4'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10957 = n10889;
      4'b0100: n10957 = n10390;
      4'b0010: n10957 = n10390;
      4'b0001: n10957 = n10390;
      default: n10957 = 7'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10959 = n10915;
      4'b0100: n10959 = n10391;
      4'b0010: n10959 = n10391;
      4'b0001: n10959 = n10391;
      default: n10959 = 3'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10961 = n10916;
      4'b0100: n10961 = n10392;
      4'b0010: n10961 = n10392;
      4'b0001: n10961 = n10392;
      default: n10961 = 4'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10963 = n10917;
      4'b0100: n10963 = n10393;
      4'b0010: n10963 = n10393;
      4'b0001: n10963 = n10393;
      default: n10963 = 4'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10965 = n10918;
      4'b0100: n10965 = n10394;
      4'b0010: n10965 = n10394;
      4'b0001: n10965 = n10394;
      default: n10965 = 4'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10967 = n10944;
      4'b0100: n10967 = n10395;
      4'b0010: n10967 = n10395;
      4'b0001: n10967 = n10395;
      default: n10967 = 4'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10969 = n10891;
      4'b0100: n10969 = n10396;
      4'b0010: n10969 = n10396;
      4'b0001: n10969 = n10396;
      default: n10969 = 3'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10971 = n10890;
      4'b0100: n10971 = n10397;
      4'b0010: n10971 = n10397;
      4'b0001: n10971 = n10397;
      default: n10971 = 9'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10973 = n10910;
      4'b0100: n10973 = n10398;
      4'b0010: n10973 = n10398;
      4'b0001: n10973 = n10398;
      default: n10973 = 4'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10975 = n10828;
      4'b0100: n10975 = n10399;
      4'b0010: n10975 = n10399;
      4'b0001: n10975 = n10399;
      default: n10975 = 1'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10977 = n10800;
      4'b0100: n10977 = n10400;
      4'b0010: n10977 = n10400;
      4'b0001: n10977 = n10400;
      default: n10977 = 1'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10979 = n11318;
      4'b0100: n10979 = n10402;
      4'b0010: n10979 = n10402;
      4'b0001: n10979 = n10402;
      default: n10979 = 36'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10982 = n10404;
      4'b0100: n10982 = n10771;
      4'b0010: n10982 = n10404;
      4'b0001: n10982 = 1'b0;
      default: n10982 = 1'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10984 = n10405;
      4'b0100: n10984 = n10405;
      4'b0010: n10984 = n10405;
      4'b0001: n10984 = n10547;
      default: n10984 = 6'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10986 = n10406;
      4'b0100: n10986 = n10772;
      4'b0010: n10986 = n10406;
      4'b0001: n10986 = n10406;
      default: n10986 = 36'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10989 = n10407;
      4'b0100: n10989 = n10782;
      4'b0010: n10989 = n10407;
      4'b0001: n10989 = 1'b0;
      default: n10989 = 1'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10991 = n10409;
      4'b0100: n10991 = n10783;
      4'b0010: n10991 = n10409;
      4'b0001: n10991 = n10409;
      default: n10991 = 24'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10993 = n10410;
      4'b0100: n10993 = n10784;
      4'b0010: n10993 = n10410;
      4'b0001: n10993 = n10410;
      default: n10993 = 8'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n10995 = n10828;
      4'b0100: n10995 = n9856_kflag;
      4'b0010: n10995 = n9856_kflag;
      4'b0001: n10995 = n9856_kflag;
      default: n10995 = 1'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n11009 = n10411;
      4'b0100: n11009 = n10787;
      4'b0010: n11009 = n10411;
      4'b0001: n11009 = n10411;
      default: n11009 = 1'bX;
    endcase
  // port/rtl/VM2413/controller:489
  always @*
    case (n10947)
      4'b1000: n11011 = n10412;
      4'b0100: n11011 = n10412;
      4'b0010: n11011 = n10412;
      4'b0001: n11011 = n10547;
      default: n11011 = 6'bX;
    endcase
  // port/rtl/VM2413/controller:463
  assign n11012 = n11043 ? n10949 : n10386;
  // port/rtl/VM2413/controller:463
  assign n11013 = n11044 ? n10951 : n10387;
  // port/rtl/VM2413/controller:463
  assign n11014 = n11045 ? n10953 : n10388;
  // port/rtl/VM2413/controller:463
  assign n11015 = n11046 ? n10955 : n10389;
  // port/rtl/VM2413/controller:463
  assign n11016 = n11047 ? n10957 : n10390;
  // port/rtl/VM2413/controller:463
  assign n11017 = n11048 ? n10959 : n10391;
  // port/rtl/VM2413/controller:463
  assign n11018 = n11049 ? n10961 : n10392;
  // port/rtl/VM2413/controller:463
  assign n11019 = n11050 ? n10963 : n10393;
  // port/rtl/VM2413/controller:463
  assign n11020 = n11051 ? n10965 : n10394;
  // port/rtl/VM2413/controller:463
  assign n11021 = n11052 ? n10967 : n10395;
  // port/rtl/VM2413/controller:463
  assign n11022 = n11053 ? n10969 : n10396;
  // port/rtl/VM2413/controller:463
  assign n11023 = n11054 ? n10971 : n10397;
  // port/rtl/VM2413/controller:463
  assign n11024 = n11055 ? n10973 : n10398;
  // port/rtl/VM2413/controller:463
  assign n11025 = n11056 ? n10975 : n10399;
  // port/rtl/VM2413/controller:463
  assign n11026 = n11057 ? n10977 : n10400;
  // port/rtl/VM2413/controller:463
  assign n11027 = n11058 ? n10979 : n10402;
  // port/rtl/VM2413/controller:463
  assign n11028 = n11060 ? n10982 : n10404;
  // port/rtl/VM2413/controller:463
  assign n11029 = n11061 ? n10984 : n10405;
  // port/rtl/VM2413/controller:463
  assign n11030 = n11062 ? n10986 : n10406;
  // port/rtl/VM2413/controller:463
  assign n11031 = n11063 ? n10989 : n10407;
  // port/rtl/VM2413/controller:463
  assign n11032 = n11065 ? n10991 : n10409;
  // port/rtl/VM2413/controller:463
  assign n11033 = n11066 ? n10993 : n10410;
  // port/rtl/VM2413/controller:463
  assign n11041 = n11074 ? n11009 : n10411;
  // port/rtl/VM2413/controller:463
  assign n11042 = n11075 ? n11011 : n10412;
  // port/rtl/VM2413/controller:463
  assign n11043 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11044 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11045 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11046 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11047 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11048 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11049 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11050 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11051 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11052 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11053 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11054 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11055 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11056 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11057 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11058 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11059 = n10543 & n10507;
  // port/rtl/VM2413/controller:463
  assign n11060 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11061 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11062 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11063 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11064 = n10512 & n10507;
  // port/rtl/VM2413/controller:463
  assign n11065 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11066 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11067 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11074 = clkena & n10507;
  // port/rtl/VM2413/controller:463
  assign n11075 = clkena & n10507;
  // port/rtl/VM2413/controller:743
  assign n11224 = slot[4:1]; // extract
  // port/rtl/VM2413/controller:748
  assign n11225 = ss_local_data | ss_u_register_memory_data;
  // port/rtl/VM2413/controller:748
  assign n11226 = n11225 | ss_vmem_data;
  // port/rtl/VM2413/controller:749
  assign n11228 = 1'b1 & ss_u_register_memory_ready;
  // port/rtl/VM2413/controller:749
  assign n11229 = n11228 & ss_vmem_ready;
  // port/rtl/VM2413/controller:85
  assign n11230 = ~reset;
  // port/rtl/VM2413/controller:301
  assign n11231 = n11230 ? n11012 : n11232;
  // port/rtl/VM2413/controller:301
  always @(posedge clk)
    n11232 <= n11231;
  // port/rtl/VM2413/controller:86
  assign n11233 = ~reset;
  // port/rtl/VM2413/controller:301
  assign n11234 = n11233 ? n11013 : n11235;
  // port/rtl/VM2413/controller:301
  always @(posedge clk)
    n11235 <= n11234;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11236 <= 1'b0;
    else
      n11236 <= n11014;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11237 <= 4'b0000;
    else
      n11237 <= n11015;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11238 <= 7'b0000000;
    else
      n11238 <= n11016;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11239 <= 3'b000;
    else
      n11239 <= n11017;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11240 <= 4'b0000;
    else
      n11240 <= n11018;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11241 <= 4'b0000;
    else
      n11241 <= n11019;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11242 <= 4'b0000;
    else
      n11242 <= n11020;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11243 <= 4'b0000;
    else
      n11243 <= n11021;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11244 <= 3'b000;
    else
      n11244 <= n11022;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11245 <= 9'b000000000;
    else
      n11245 <= n11023;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11246 <= 4'b0000;
    else
      n11246 <= n11024;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11247 <= 1'b0;
    else
      n11247 <= n11025;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11248 <= 1'b0;
    else
      n11248 <= n11026;
  // port/rtl/VM2413/controller:160
  assign n11249 = ~reset;
  // port/rtl/VM2413/controller:301
  assign n11250 = n11249 ? n11027 : inst_cache;
  // port/rtl/VM2413/controller:301
  always @(posedge clk)
    n11251 <= n11250;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11252 <= 6'b000000;
    else
      n11252 <= n10542;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11253 <= 1'b0;
    else
      n11253 <= n11028;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11254 <= 6'b000000;
    else
      n11254 <= n11029;
  // port/rtl/VM2413/controller:178
  assign n11255 = ~reset;
  // port/rtl/VM2413/controller:301
  assign n11256 = n11255 ? n11030 : user_voice_wdata;
  // port/rtl/VM2413/controller:301
  always @(posedge clk)
    n11257 <= n11256;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11258 <= 1'b0;
    else
      n11258 <= n11031;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11259 <= 4'b0000;
    else
      n11259 <= n10511;
  // port/rtl/VM2413/controller:184
  assign n11260 = ~reset;
  // port/rtl/VM2413/controller:301
  assign n11261 = n11260 ? n11032 : regs_wdata;
  // port/rtl/VM2413/controller:301
  always @(posedge clk)
    n11262 <= n11261;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11263 <= 8'b00000000;
    else
      n11263 <= n11033;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11264 <= 32'b00000000000000000000000000000000;
    else
      n11264 <= n10505;
  // port/rtl/VM2413/controller:301
  assign n11265 = n11067 ? n10995 : n9856_kflag;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11266 <= 1'b0;
    else
      n11266 <= n11265;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11267 <= 1'b0;
    else
      n11267 <= n11041;
  // port/rtl/VM2413/controller:301
  always @(posedge clk or posedge reset)
    if (reset)
      n11268 <= 6'b000000;
    else
      n11268 <= n11042;
  // port/rtl/VM2413/controller:652
  reg [5:0] n11269[15:0] ; // memory
  initial begin
    n11269[15] = 6'b111000;
    n11269[14] = 6'b110111;
    n11269[13] = 6'b110110;
    n11269[12] = 6'b110101;
    n11269[11] = 6'b110100;
    n11269[10] = 6'b110011;
    n11269[9] = 6'b110010;
    n11269[8] = 6'b110000;
    n11269[7] = 6'b101111;
    n11269[6] = 6'b101101;
    n11269[5] = 6'b101011;
    n11269[4] = 6'b101000;
    n11269[3] = 6'b100101;
    n11269[2] = 6'b100000;
    n11269[1] = 6'b011000;
    n11269[0] = 6'b000000;
    end
  assign n11271 = n11269[n10829];
  // port/rtl/VM2413/controller:652
  // port/rtl/VM2413/controller:480
  assign n11273 = {28'bX, inst_cache};
  // port/rtl/VM2413/controller:480
  assign n11274 = n11273[n10530 * 4 +: 4]; //(Bmux)
  // port/rtl/VM2413/controller:626
  assign n11275 = n10795[3]; // extract
  // port/rtl/VM2413/controller:626
  assign n11276 = ~n11275;
  // port/rtl/VM2413/controller:626
  assign n11277 = n10795[2]; // extract
  // port/rtl/VM2413/controller:626
  assign n11278 = ~n11277;
  // port/rtl/VM2413/controller:626
  assign n11279 = n11276 & n11278;
  // port/rtl/VM2413/controller:626
  assign n11280 = n11276 & n11277;
  // port/rtl/VM2413/controller:626
  assign n11281 = n11275 & n11278;
  // port/rtl/VM2413/controller:626
  assign n11282 = n10795[1]; // extract
  // port/rtl/VM2413/controller:626
  assign n11283 = ~n11282;
  // port/rtl/VM2413/controller:626
  assign n11284 = n11279 & n11283;
  // port/rtl/VM2413/controller:626
  assign n11285 = n11279 & n11282;
  // port/rtl/VM2413/controller:626
  assign n11286 = n11280 & n11283;
  // port/rtl/VM2413/controller:626
  assign n11287 = n11280 & n11282;
  // port/rtl/VM2413/controller:626
  assign n11288 = n11281 & n11283;
  // port/rtl/VM2413/controller:626
  assign n11289 = n10795[0]; // extract
  // port/rtl/VM2413/controller:626
  assign n11290 = ~n11289;
  // port/rtl/VM2413/controller:626
  assign n11291 = n11284 & n11290;
  // port/rtl/VM2413/controller:626
  assign n11292 = n11284 & n11289;
  // port/rtl/VM2413/controller:626
  assign n11293 = n11285 & n11290;
  // port/rtl/VM2413/controller:626
  assign n11294 = n11285 & n11289;
  // port/rtl/VM2413/controller:626
  assign n11295 = n11286 & n11290;
  // port/rtl/VM2413/controller:626
  assign n11296 = n11286 & n11289;
  // port/rtl/VM2413/controller:626
  assign n11297 = n11287 & n11290;
  // port/rtl/VM2413/controller:626
  assign n11298 = n11287 & n11289;
  // port/rtl/VM2413/controller:626
  assign n11299 = n11288 & n11290;
  // port/rtl/VM2413/controller:626
  assign n11300 = n10402[3:0]; // extract
  // port/rtl/VM2413/controller:626
  assign n11301 = n11291 ? n10797 : n11300;
  // port/rtl/VM2413/controller:626
  assign n11302 = n10402[7:4]; // extract
  // port/rtl/VM2413/controller:626
  assign n11303 = n11292 ? n10797 : n11302;
  // port/rtl/VM2413/controller:626
  assign n11304 = n10402[11:8]; // extract
  // port/rtl/VM2413/controller:626
  assign n11305 = n11293 ? n10797 : n11304;
  // port/rtl/VM2413/controller:626
  assign n11306 = n10402[15:12]; // extract
  // port/rtl/VM2413/controller:626
  assign n11307 = n11294 ? n10797 : n11306;
  // port/rtl/VM2413/controller:626
  assign n11308 = n10402[19:16]; // extract
  // port/rtl/VM2413/controller:626
  assign n11309 = n11295 ? n10797 : n11308;
  // port/rtl/VM2413/controller:626
  assign n11310 = n10402[23:20]; // extract
  // port/rtl/VM2413/controller:626
  assign n11311 = n11296 ? n10797 : n11310;
  // port/rtl/VM2413/controller:626
  assign n11312 = n10402[27:24]; // extract
  // port/rtl/VM2413/controller:626
  assign n11313 = n11297 ? n10797 : n11312;
  // port/rtl/VM2413/controller:626
  assign n11314 = n10402[31:28]; // extract
  // port/rtl/VM2413/controller:626
  assign n11315 = n11298 ? n10797 : n11314;
  // port/rtl/VM2413/controller:626
  assign n11316 = n10402[35:32]; // extract
  // port/rtl/VM2413/controller:626
  assign n11317 = n11299 ? n10797 : n11316;
  // port/rtl/VM2413/controller:626
  assign n11318 = {n11317, n11315, n11313, n11311, n11309, n11307, n11305, n11303, n11301};
endmodule
