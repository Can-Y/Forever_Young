// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module t80_mcode_Brtl_0_0_1_2_3_4_5_6_7
  (input  [7:0] ir,
   input  [1:0] iset,
   input  [2:0] mcycle,
   input  [7:0] f,
   input  nmicycle,
   input  intcycle,
   input  [1:0] xy_state,
   output [2:0] mcycles,
   output [2:0] tstates,
   output [1:0] prefix,
   output inc_pc,
   output inc_wz,
   output [3:0] incdec_16,
   output read_to_reg,
   output read_to_acc,
   output [3:0] set_busa_to,
   output [3:0] set_busb_to,
   output [3:0] alu_op,
   output save_alu,
   output preservec,
   output arith16,
   output [2:0] set_addr_to,
   output iorq,
   output jump,
   output jumpe,
   output jumpxy,
   output call,
   output rstp,
   output ldz,
   output ldw,
   output ldsphl,
   output [2:0] special_ld,
   output exchangedh,
   output exchangerp,
   output exchangeaf,
   output exchangers,
   output i_djnz,
   output i_cpl,
   output i_ccf,
   output i_scf,
   output i_retn,
   output i_bt,
   output i_bc,
   output i_btr,
   output i_rld,
   output i_rrd,
   output i_inrc,
   output [1:0] setwz,
   output setdi,
   output setei,
   output [1:0] imode,
   output halt,
   output noread,
   output write,
   output xybit_undoc);
  wire [2:0] n13803;
  wire [2:0] n13804;
  wire [1:0] n13805;
  wire n13807;
  wire [2:0] n13810;
  wire [2:0] n13811;
  wire [3:0] n13813;
  wire n13815;
  wire n13817;
  wire n13818;
  wire n13820;
  wire n13821;
  wire n13823;
  wire n13824;
  wire n13826;
  wire n13827;
  wire n13829;
  wire n13830;
  wire n13832;
  wire n13833;
  wire n13835;
  wire n13836;
  wire n13838;
  wire n13839;
  wire n13841;
  wire n13842;
  wire n13844;
  wire n13845;
  wire n13847;
  wire n13848;
  wire n13850;
  wire n13851;
  wire n13853;
  wire n13854;
  wire n13856;
  wire n13857;
  wire n13859;
  wire n13860;
  wire n13862;
  wire n13863;
  wire n13865;
  wire n13866;
  wire n13868;
  wire n13869;
  wire n13871;
  wire n13872;
  wire n13874;
  wire n13875;
  wire n13877;
  wire n13878;
  wire n13880;
  wire n13881;
  wire n13883;
  wire n13884;
  wire n13886;
  wire n13887;
  wire n13889;
  wire n13890;
  wire n13892;
  wire n13893;
  wire n13895;
  wire n13896;
  wire n13898;
  wire n13899;
  wire n13901;
  wire n13902;
  wire n13904;
  wire n13905;
  wire n13907;
  wire n13908;
  wire n13910;
  wire n13911;
  wire n13913;
  wire n13914;
  wire n13916;
  wire n13917;
  wire n13919;
  wire n13920;
  wire n13922;
  wire n13923;
  wire n13925;
  wire n13926;
  wire n13928;
  wire n13929;
  wire n13931;
  wire n13932;
  wire n13934;
  wire n13935;
  wire n13937;
  wire n13938;
  wire n13940;
  wire n13941;
  wire n13943;
  wire n13944;
  wire n13946;
  wire n13947;
  wire n13949;
  wire n13950;
  wire n13952;
  wire n13953;
  wire n13955;
  wire n13956;
  wire n13958;
  wire n13959;
  wire [30:0] n13960;
  wire n13962;
  reg n13965;
  reg n13968;
  reg [2:0] n13970;
  wire n13972;
  wire n13974;
  wire n13975;
  wire n13977;
  wire n13978;
  wire n13980;
  wire n13981;
  wire n13983;
  wire n13984;
  wire n13986;
  wire n13987;
  wire n13989;
  wire n13990;
  wire [30:0] n13991;
  wire n13993;
  wire n13995;
  wire [1:0] n13996;
  reg n13999;
  reg [2:0] n14001;
  reg [2:0] n14004;
  wire n14006;
  wire n14008;
  wire n14009;
  wire n14011;
  wire n14012;
  wire n14014;
  wire n14015;
  wire n14017;
  wire n14018;
  wire n14020;
  wire n14021;
  wire n14023;
  wire n14024;
  wire [30:0] n14025;
  wire n14028;
  wire n14030;
  wire [1:0] n14031;
  reg [2:0] n14033;
  reg n14035;
  reg [2:0] n14038;
  reg n14041;
  wire n14043;
  wire n14045;
  wire n14046;
  wire n14048;
  wire n14049;
  wire n14051;
  wire n14052;
  wire n14054;
  wire n14055;
  wire n14057;
  wire n14058;
  wire n14060;
  wire n14061;
  wire [30:0] n14062;
  wire n14065;
  wire n14067;
  wire [1:0] n14068;
  reg n14071;
  reg [2:0] n14073;
  reg n14075;
  reg [2:0] n14078;
  reg n14081;
  wire n14083;
  wire [30:0] n14084;
  wire n14086;
  wire n14088;
  wire [1:0] n14089;
  reg n14092;
  reg [2:0] n14095;
  wire n14097;
  wire [30:0] n14098;
  wire n14100;
  wire n14102;
  wire [1:0] n14103;
  reg n14106;
  reg [2:0] n14109;
  wire n14111;
  wire [30:0] n14112;
  wire n14114;
  wire n14116;
  wire n14118;
  wire [2:0] n14119;
  reg n14123;
  reg n14126;
  reg [2:0] n14129;
  reg n14132;
  wire n14134;
  wire [30:0] n14135;
  wire n14137;
  wire n14139;
  wire [1:0] n14140;
  reg [3:0] n14143;
  reg [2:0] n14146;
  reg [1:0] n14149;
  reg n14152;
  wire n14154;
  wire [30:0] n14155;
  wire n14157;
  wire n14159;
  wire [1:0] n14160;
  reg [3:0] n14163;
  reg [2:0] n14166;
  reg [1:0] n14169;
  reg n14172;
  wire n14174;
  wire [30:0] n14175;
  wire n14177;
  wire n14179;
  wire n14181;
  wire [2:0] n14182;
  reg n14186;
  reg [3:0] n14189;
  reg [2:0] n14192;
  reg n14195;
  reg [1:0] n14198;
  reg n14201;
  wire n14203;
  wire [30:0] n14204;
  wire n14206;
  wire [2:0] n14208;
  wire [2:0] n14210;
  wire n14213;
  wire n14215;
  wire n14217;
  wire [2:0] n14219;
  wire [2:0] n14221;
  wire n14224;
  wire n14226;
  wire [1:0] n14227;
  reg n14231;
  reg n14235;
  reg [2:0] n14237;
  reg n14239;
  wire n14241;
  wire n14243;
  wire n14244;
  wire n14246;
  wire n14247;
  wire n14249;
  wire n14250;
  wire [30:0] n14251;
  wire n14253;
  wire n14255;
  wire n14258;
  wire n14261;
  wire [3:0] n14262;
  reg n14266;
  reg n14269;
  reg n14273;
  reg [2:0] n14275;
  reg [2:0] n14279;
  reg n14282;
  reg n14285;
  wire n14287;
  wire [30:0] n14288;
  wire n14290;
  wire n14292;
  wire n14294;
  wire n14296;
  wire [3:0] n14297;
  reg n14301;
  reg n14304;
  reg [3:0] n14308;
  reg [2:0] n14312;
  reg n14315;
  reg n14318;
  reg n14322;
  wire n14324;
  wire n14326;
  wire [30:0] n14327;
  wire n14329;
  wire [3:0] n14332;
  wire [3:0] n14334;
  wire n14336;
  wire n14338;
  wire [3:0] n14341;
  wire [3:0] n14343;
  wire n14345;
  wire n14347;
  wire [2:0] n14348;
  reg [2:0] n14350;
  reg [3:0] n14354;
  reg [3:0] n14356;
  reg [2:0] n14360;
  reg n14364;
  wire n14366;
  wire n14368;
  wire n14369;
  wire n14371;
  wire n14372;
  wire n14374;
  wire n14375;
  wire [30:0] n14376;
  wire n14378;
  wire n14380;
  wire [2:0] n14382;
  wire [2:0] n14384;
  wire n14387;
  wire n14389;
  wire n14391;
  wire [2:0] n14393;
  wire [2:0] n14395;
  wire n14398;
  wire n14400;
  wire [2:0] n14401;
  reg [3:0] n14405;
  reg n14409;
  reg [2:0] n14411;
  reg n14413;
  reg [2:0] n14417;
  wire n14419;
  wire n14421;
  wire n14422;
  wire n14424;
  wire n14425;
  wire n14427;
  wire n14428;
  wire n14430;
  wire n14432;
  wire n14434;
  wire [30:0] n14435;
  wire n14437;
  wire n14439;
  wire n14441;
  wire n14443;
  wire n14445;
  wire [4:0] n14446;
  reg [2:0] n14449;
  reg [3:0] n14453;
  reg n14457;
  reg [3:0] n14461;
  reg [3:0] n14465;
  reg [2:0] n14471;
  reg n14474;
  reg n14477;
  reg n14481;
  wire n14483;
  wire n14486;
  wire n14488;
  wire n14489;
  wire n14491;
  wire n14492;
  wire n14494;
  wire n14495;
  wire n14497;
  wire n14498;
  wire n14500;
  wire n14501;
  wire n14503;
  wire n14504;
  wire n14506;
  wire n14507;
  wire n14509;
  wire n14510;
  wire n14512;
  wire n14513;
  wire n14515;
  wire n14516;
  wire n14518;
  wire n14519;
  wire n14521;
  wire n14522;
  wire n14524;
  wire n14525;
  wire n14527;
  wire n14528;
  wire n14530;
  wire n14531;
  wire n14533;
  wire n14534;
  wire n14536;
  wire n14537;
  wire n14539;
  wire n14540;
  wire n14542;
  wire n14543;
  wire n14545;
  wire n14546;
  wire n14548;
  wire n14549;
  wire n14551;
  wire n14552;
  wire n14554;
  wire n14555;
  wire n14557;
  wire n14558;
  wire n14560;
  wire n14561;
  wire n14563;
  wire n14564;
  wire n14566;
  wire n14567;
  wire n14569;
  wire n14570;
  wire n14572;
  wire n14573;
  wire n14575;
  wire n14576;
  wire n14578;
  wire n14579;
  wire n14581;
  wire n14582;
  wire n14584;
  wire n14585;
  wire n14587;
  wire n14588;
  wire n14590;
  wire n14591;
  wire n14593;
  wire n14594;
  wire n14596;
  wire n14597;
  wire n14599;
  wire n14600;
  wire n14602;
  wire n14603;
  wire n14605;
  wire n14606;
  wire n14608;
  wire n14609;
  wire n14611;
  wire n14612;
  wire n14614;
  wire n14615;
  wire n14617;
  wire n14618;
  wire n14620;
  wire n14621;
  wire n14623;
  wire n14624;
  wire n14626;
  wire n14627;
  wire n14629;
  wire n14630;
  wire n14632;
  wire n14633;
  wire n14635;
  wire n14636;
  wire n14638;
  wire n14639;
  wire n14641;
  wire n14642;
  wire n14644;
  wire n14645;
  wire n14647;
  wire n14648;
  wire n14650;
  wire n14651;
  wire [30:0] n14652;
  wire n14654;
  wire n14657;
  wire [1:0] n14658;
  reg n14661;
  reg [2:0] n14663;
  reg [2:0] n14665;
  reg n14668;
  reg [2:0] n14671;
  wire n14673;
  wire n14675;
  wire n14676;
  wire n14678;
  wire n14679;
  wire n14681;
  wire n14682;
  wire n14684;
  wire n14685;
  wire n14687;
  wire n14688;
  wire n14690;
  wire n14691;
  wire n14693;
  wire n14694;
  wire n14696;
  wire n14700;
  wire n14703;
  wire [2:0] n14705;
  wire [2:0] n14707;
  wire n14710;
  wire n14712;
  wire n14714;
  wire n14715;
  wire n14717;
  wire n14718;
  wire n14720;
  wire n14721;
  wire n14723;
  wire n14724;
  wire n14726;
  wire n14727;
  wire n14729;
  wire n14730;
  wire n14732;
  wire n14733;
  wire n14735;
  wire n14737;
  wire n14738;
  wire n14740;
  wire n14741;
  wire n14743;
  wire n14744;
  wire n14746;
  wire n14747;
  wire n14749;
  wire n14750;
  wire n14752;
  wire n14753;
  wire [30:0] n14754;
  wire n14756;
  wire n14758;
  wire n14760;
  wire [2:0] n14761;
  reg [2:0] n14763;
  reg n14766;
  reg [2:0] n14768;
  reg [3:0] n14771;
  reg [3:0] n14773;
  reg n14776;
  reg n14779;
  reg [2:0] n14783;
  reg n14786;
  wire n14788;
  wire n14790;
  wire n14792;
  wire n14793;
  wire n14795;
  wire n14796;
  wire n14798;
  wire n14799;
  wire n14801;
  wire n14802;
  wire n14804;
  wire n14805;
  wire n14807;
  wire n14808;
  wire [30:0] n14809;
  wire n14811;
  wire n14813;
  wire n14815;
  wire [2:0] n14816;
  reg [2:0] n14818;
  reg n14821;
  reg [2:0] n14823;
  reg [3:0] n14826;
  reg [3:0] n14828;
  reg n14831;
  reg n14834;
  reg [2:0] n14838;
  reg n14841;
  wire n14843;
  wire n14846;
  wire n14848;
  wire n14850;
  wire n14852;
  wire [30:0] n14853;
  wire n14855;
  wire n14857;
  wire n14859;
  wire [2:0] n14860;
  reg [2:0] n14862;
  reg [3:0] n14866;
  reg [3:0] n14870;
  reg [2:0] n14874;
  reg n14878;
  wire [30:0] n14879;
  wire n14881;
  wire n14883;
  wire n14885;
  wire n14887;
  wire n14889;
  wire [4:0] n14890;
  reg [2:0] n14892;
  reg n14895;
  reg [3:0] n14899;
  reg [3:0] n14903;
  reg [2:0] n14907;
  reg n14910;
  reg n14914;
  reg n14918;
  wire [2:0] n14921;
  wire [2:0] n14922;
  wire n14924;
  wire [3:0] n14926;
  wire [3:0] n14928;
  wire [2:0] n14930;
  wire n14932;
  wire n14934;
  wire n14936;
  wire [2:0] n14938;
  wire [2:0] n14939;
  wire n14941;
  wire [3:0] n14942;
  wire [3:0] n14943;
  wire [2:0] n14944;
  wire n14946;
  wire n14948;
  wire n14949;
  wire n14951;
  wire n14953;
  wire n14955;
  wire n14957;
  wire [30:0] n14958;
  wire [1:0] n14960;
  wire [30:0] n14961;
  wire [1:0] n14962;
  wire n14965;
  wire n14967;
  wire n14968;
  wire n14970;
  wire n14971;
  reg n14973;
  reg [1:0] n14975;
  reg n14978;
  wire n14980;
  wire [1:0] n14982;
  wire [30:0] n14983;
  wire [1:0] n14984;
  wire n14986;
  wire n14988;
  wire n14989;
  wire n14991;
  wire n14992;
  reg n14995;
  reg [1:0] n14997;
  reg n15000;
  wire n15002;
  wire [1:0] n15003;
  reg [2:0] n15005;
  reg n15009;
  reg [2:0] n15011;
  reg n15013;
  reg [1:0] n15015;
  reg n15017;
  reg [3:0] n15020;
  reg n15024;
  reg n15028;
  reg [1:0] n15031;
  reg n15035;
  wire n15037;
  wire n15039;
  wire n15040;
  wire n15042;
  wire n15043;
  wire n15045;
  wire n15046;
  wire n15049;
  wire n15051;
  wire n15052;
  wire n15054;
  wire n15055;
  wire n15057;
  wire n15058;
  wire n15061;
  wire n15063;
  wire n15064;
  wire n15066;
  wire n15067;
  wire n15069;
  wire n15070;
  wire n15073;
  wire n15075;
  wire n15076;
  wire n15078;
  wire n15079;
  wire n15081;
  wire n15082;
  wire [30:0] n15083;
  wire n15085;
  wire n15087;
  wire [1:0] n15088;
  reg n15092;
  reg n15095;
  reg n15098;
  reg n15101;
  wire n15103;
  wire [30:0] n15105;
  wire n15107;
  wire [2:0] n15109;
  wire n15114;
  wire n15115;
  wire n15117;
  wire n15118;
  wire n15120;
  wire n15121;
  wire n15122;
  wire n15124;
  wire n15125;
  wire n15127;
  wire n15128;
  wire n15129;
  wire n15131;
  wire n15132;
  wire n15134;
  wire n15135;
  wire n15136;
  wire n15138;
  wire n15139;
  wire n15141;
  wire [7:0] n15142;
  reg n15144;
  wire n15147;
  wire n15149;
  wire [1:0] n15150;
  reg n15154;
  reg n15156;
  reg n15159;
  reg n15162;
  wire n15164;
  wire n15166;
  wire n15167;
  wire n15169;
  wire n15170;
  wire n15172;
  wire n15173;
  wire n15175;
  wire n15176;
  wire n15178;
  wire n15179;
  wire n15181;
  wire n15182;
  wire n15184;
  wire n15185;
  wire [30:0] n15186;
  wire n15188;
  wire n15190;
  wire [1:0] n15191;
  reg [2:0] n15193;
  reg n15196;
  reg n15199;
  reg n15202;
  wire n15204;
  wire [30:0] n15205;
  wire n15206;
  wire n15207;
  wire [2:0] n15210;
  wire n15212;
  wire n15214;
  wire [1:0] n15215;
  reg [2:0] n15217;
  reg [2:0] n15220;
  reg n15223;
  reg n15226;
  reg n15229;
  wire n15231;
  wire [30:0] n15232;
  wire n15233;
  wire [2:0] n15236;
  wire n15238;
  wire n15240;
  wire [1:0] n15241;
  reg [2:0] n15243;
  reg [2:0] n15246;
  reg n15249;
  reg n15252;
  reg n15255;
  wire n15257;
  wire [30:0] n15258;
  wire n15259;
  wire n15260;
  wire [2:0] n15263;
  wire n15265;
  wire n15267;
  wire [1:0] n15268;
  reg [2:0] n15270;
  reg [2:0] n15273;
  reg n15276;
  reg n15279;
  reg n15282;
  wire n15284;
  wire [30:0] n15285;
  wire n15286;
  wire [2:0] n15289;
  wire n15291;
  wire n15293;
  wire [1:0] n15294;
  reg [2:0] n15296;
  reg [2:0] n15299;
  reg n15302;
  reg n15305;
  reg n15308;
  wire n15310;
  wire n15312;
  wire [30:0] n15313;
  wire n15316;
  wire n15318;
  wire n15320;
  wire [2:0] n15321;
  reg [2:0] n15324;
  reg n15327;
  reg n15330;
  reg [2:0] n15332;
  reg [3:0] n15335;
  reg [3:0] n15337;
  reg n15340;
  reg n15343;
  reg n15347;
  reg n15350;
  wire n15352;
  wire [30:0] n15353;
  wire n15355;
  wire n15357;
  wire n15359;
  wire n15361;
  wire [3:0] n15362;
  reg [2:0] n15364;
  reg n15368;
  reg [3:0] n15372;
  reg [3:0] n15376;
  reg [2:0] n15380;
  reg n15383;
  reg n15386;
  reg n15389;
  reg n15393;
  wire n15395;
  wire [30:0] n15398;
  wire n15400;
  wire [2:0] n15402;
  wire n15407;
  wire n15408;
  wire n15410;
  wire n15411;
  wire n15413;
  wire n15414;
  wire n15415;
  wire n15417;
  wire n15418;
  wire n15420;
  wire n15421;
  wire n15422;
  wire n15424;
  wire n15425;
  wire n15427;
  wire n15428;
  wire n15429;
  wire n15431;
  wire n15432;
  wire n15434;
  wire [7:0] n15435;
  reg n15437;
  wire [2:0] n15440;
  wire [2:0] n15442;
  wire [3:0] n15445;
  wire [3:0] n15448;
  wire [2:0] n15451;
  wire n15453;
  wire n15455;
  wire n15457;
  wire [3:0] n15458;
  reg [2:0] n15460;
  reg [2:0] n15462;
  reg n15466;
  reg [3:0] n15469;
  reg [3:0] n15472;
  reg [2:0] n15475;
  reg n15478;
  reg n15481;
  reg n15484;
  reg n15488;
  wire n15490;
  wire n15492;
  wire n15493;
  wire n15495;
  wire n15496;
  wire n15498;
  wire n15499;
  wire n15501;
  wire n15502;
  wire n15504;
  wire n15505;
  wire n15507;
  wire n15508;
  wire n15510;
  wire n15511;
  wire [30:0] n15512;
  wire n15514;
  wire n15516;
  wire n15518;
  wire [2:0] n15519;
  reg [3:0] n15523;
  reg [2:0] n15527;
  reg n15530;
  reg n15533;
  wire n15535;
  wire [30:0] n15537;
  wire [2:0] n15539;
  wire n15544;
  wire n15545;
  wire n15547;
  wire n15548;
  wire n15550;
  wire n15551;
  wire n15552;
  wire n15554;
  wire n15555;
  wire n15557;
  wire n15558;
  wire n15559;
  wire n15561;
  wire n15562;
  wire n15564;
  wire n15565;
  wire n15566;
  wire n15568;
  wire n15569;
  wire n15571;
  wire [7:0] n15572;
  reg n15574;
  wire [2:0] n15577;
  wire [2:0] n15580;
  wire n15582;
  wire n15584;
  wire n15586;
  wire [2:0] n15587;
  reg [2:0] n15589;
  reg [2:0] n15592;
  reg [3:0] n15596;
  reg [2:0] n15599;
  reg n15602;
  reg n15605;
  wire n15607;
  wire n15609;
  wire n15610;
  wire n15612;
  wire n15613;
  wire n15615;
  wire n15616;
  wire n15618;
  wire n15619;
  wire n15621;
  wire n15622;
  wire n15624;
  wire n15625;
  wire n15627;
  wire n15628;
  wire [30:0] n15629;
  wire n15631;
  wire n15633;
  wire n15635;
  wire [2:0] n15636;
  reg [2:0] n15638;
  reg [3:0] n15642;
  reg [3:0] n15646;
  reg [2:0] n15650;
  reg n15653;
  reg n15657;
  wire n15659;
  wire n15661;
  wire n15662;
  wire n15664;
  wire n15665;
  wire n15667;
  wire n15668;
  wire n15670;
  wire n15671;
  wire n15673;
  wire n15674;
  wire n15676;
  wire n15677;
  wire n15679;
  wire n15680;
  wire [30:0] n15681;
  wire n15683;
  wire n15685;
  wire [1:0] n15686;
  reg n15689;
  reg n15692;
  reg [2:0] n15695;
  reg n15698;
  wire n15700;
  wire [30:0] n15701;
  wire n15703;
  wire n15705;
  wire [1:0] n15706;
  reg n15709;
  reg [3:0] n15712;
  reg [2:0] n15715;
  reg n15718;
  reg n15721;
  wire n15723;
  wire n15725;
  wire n15727;
  wire n15729;
  wire n15731;
  wire n15732;
  wire [58:0] n15733;
  reg [2:0] n15766;
  reg [2:0] n15771;
  reg [1:0] n15777;
  reg n15780;
  reg n15783;
  wire [1:0] n15784;
  wire [1:0] n15785;
  wire [1:0] n15786;
  wire [1:0] n15787;
  wire [1:0] n15788;
  wire [1:0] n15789;
  wire [1:0] n15790;
  wire [1:0] n15791;
  wire [1:0] n15792;
  reg [1:0] n15795;
  wire [1:0] n15796;
  wire [1:0] n15797;
  wire [1:0] n15798;
  wire [1:0] n15799;
  wire [1:0] n15800;
  wire [1:0] n15801;
  wire [1:0] n15802;
  wire [1:0] n15803;
  wire [1:0] n15804;
  reg [1:0] n15807;
  reg n15816;
  reg n15819;
  wire [2:0] n15820;
  reg [2:0] n15823;
  wire n15824;
  reg n15827;
  wire n15828;
  wire n15829;
  wire n15830;
  wire n15831;
  wire n15832;
  wire n15833;
  wire n15834;
  wire n15835;
  wire n15836;
  wire n15837;
  wire n15838;
  wire n15839;
  wire n15841;
  wire n15843;
  wire n15844;
  wire n15845;
  wire n15846;
  wire n15847;
  wire n15848;
  wire n15849;
  reg n15852;
  wire [1:0] n15853;
  wire [1:0] n15854;
  wire [1:0] n15855;
  wire [1:0] n15856;
  wire [1:0] n15857;
  wire [1:0] n15858;
  wire [1:0] n15859;
  wire [1:0] n15860;
  wire [1:0] n15861;
  wire [1:0] n15862;
  wire [1:0] n15863;
  wire [1:0] n15864;
  wire [1:0] n15866;
  wire [1:0] n15868;
  wire [1:0] n15869;
  wire [1:0] n15870;
  wire [1:0] n15871;
  wire [1:0] n15872;
  wire [1:0] n15873;
  wire [1:0] n15874;
  reg [1:0] n15877;
  wire n15878;
  wire n15879;
  wire n15880;
  wire n15881;
  wire n15882;
  wire n15883;
  wire n15885;
  wire n15887;
  wire n15888;
  wire n15889;
  wire n15890;
  wire n15891;
  wire n15892;
  wire n15893;
  reg n15896;
  reg [3:0] n15902;
  reg n15910;
  reg n15915;
  reg n15918;
  reg [2:0] n15921;
  reg n15924;
  reg n15927;
  reg n15930;
  reg n15934;
  reg n15937;
  reg n15940;
  reg n15943;
  reg n15946;
  reg n15950;
  reg n15954;
  reg n15958;
  reg n15962;
  reg n15966;
  reg n15969;
  reg n15973;
  reg n15977;
  reg n15981;
  reg [1:0] n15984;
  reg n15988;
  reg n15992;
  reg n15996;
  reg n15999;
  reg n16002;
  wire n16004;
  wire [2:0] n16005;
  wire [2:0] n16006;
  wire n16008;
  wire n16010;
  wire n16013;
  wire [3:0] n16015;
  wire n16018;
  wire [30:0] n16019;
  wire n16021;
  wire n16023;
  wire n16024;
  wire n16026;
  wire n16028;
  wire [2:0] n16029;
  reg [2:0] n16031;
  reg n16034;
  reg [3:0] n16036;
  reg n16039;
  reg [2:0] n16043;
  reg n16046;
  wire [2:0] n16049;
  wire [2:0] n16050;
  wire n16051;
  wire [3:0] n16052;
  wire n16053;
  wire [2:0] n16055;
  wire n16057;
  wire n16060;
  wire n16062;
  wire n16064;
  wire n16065;
  wire n16067;
  wire n16068;
  wire n16070;
  wire n16071;
  wire n16073;
  wire n16074;
  wire n16076;
  wire n16077;
  wire n16079;
  wire n16080;
  wire n16082;
  wire n16083;
  wire n16085;
  wire n16086;
  wire n16088;
  wire n16089;
  wire n16091;
  wire n16092;
  wire n16094;
  wire n16095;
  wire n16097;
  wire n16098;
  wire n16100;
  wire n16101;
  wire n16103;
  wire n16104;
  wire n16106;
  wire n16107;
  wire n16109;
  wire n16110;
  wire n16112;
  wire n16113;
  wire n16115;
  wire n16116;
  wire n16118;
  wire n16119;
  wire n16121;
  wire n16122;
  wire n16124;
  wire n16125;
  wire n16127;
  wire n16128;
  wire n16130;
  wire n16131;
  wire n16133;
  wire n16134;
  wire n16136;
  wire n16137;
  wire n16139;
  wire n16140;
  wire n16142;
  wire n16143;
  wire n16145;
  wire n16146;
  wire n16148;
  wire n16149;
  wire n16151;
  wire n16152;
  wire n16154;
  wire n16155;
  wire n16157;
  wire n16158;
  wire n16160;
  wire n16161;
  wire n16163;
  wire n16164;
  wire n16166;
  wire n16167;
  wire n16169;
  wire n16170;
  wire n16172;
  wire n16173;
  wire n16175;
  wire n16176;
  wire n16178;
  wire n16179;
  wire n16181;
  wire n16182;
  wire n16184;
  wire n16185;
  wire n16187;
  wire n16188;
  wire n16190;
  wire n16191;
  wire n16193;
  wire n16194;
  wire n16196;
  wire n16197;
  wire n16199;
  wire n16200;
  wire n16202;
  wire n16203;
  wire n16205;
  wire n16206;
  wire n16208;
  wire n16209;
  wire n16211;
  wire n16212;
  wire n16214;
  wire n16215;
  wire n16217;
  wire n16218;
  wire n16220;
  wire n16221;
  wire n16223;
  wire n16224;
  wire n16226;
  wire n16227;
  wire [30:0] n16228;
  wire n16230;
  wire n16232;
  wire n16233;
  wire n16235;
  wire n16237;
  wire [2:0] n16238;
  reg [2:0] n16240;
  reg n16243;
  reg [3:0] n16245;
  reg n16248;
  reg [2:0] n16252;
  reg n16255;
  wire n16257;
  wire n16259;
  wire n16260;
  wire n16262;
  wire n16263;
  wire n16265;
  wire n16266;
  wire n16268;
  wire n16269;
  wire n16271;
  wire n16272;
  wire n16274;
  wire n16275;
  wire n16277;
  wire n16278;
  wire n16280;
  wire n16282;
  wire [2:0] n16283;
  wire [2:0] n16284;
  wire [3:0] n16286;
  wire [30:0] n16287;
  wire n16289;
  wire n16291;
  wire n16292;
  wire n16294;
  wire [1:0] n16295;
  reg [2:0] n16297;
  reg [3:0] n16299;
  reg [2:0] n16302;
  wire [2:0] n16305;
  wire [2:0] n16306;
  wire n16307;
  wire [3:0] n16308;
  wire [2:0] n16310;
  wire n16313;
  wire n16315;
  wire n16317;
  wire n16318;
  wire n16320;
  wire n16321;
  wire n16323;
  wire n16324;
  wire n16326;
  wire n16327;
  wire n16329;
  wire n16330;
  wire n16332;
  wire n16333;
  wire n16335;
  wire n16336;
  wire n16338;
  wire n16339;
  wire n16341;
  wire n16342;
  wire n16344;
  wire n16345;
  wire n16347;
  wire n16348;
  wire n16350;
  wire n16351;
  wire n16353;
  wire n16354;
  wire n16356;
  wire n16357;
  wire n16359;
  wire n16360;
  wire n16362;
  wire n16363;
  wire n16365;
  wire n16366;
  wire n16368;
  wire n16369;
  wire n16371;
  wire n16372;
  wire n16374;
  wire n16375;
  wire n16377;
  wire n16378;
  wire n16380;
  wire n16381;
  wire n16383;
  wire n16384;
  wire n16386;
  wire n16387;
  wire n16389;
  wire n16390;
  wire n16392;
  wire n16393;
  wire n16395;
  wire n16396;
  wire n16398;
  wire n16399;
  wire n16401;
  wire n16402;
  wire n16404;
  wire n16405;
  wire n16407;
  wire n16408;
  wire n16410;
  wire n16411;
  wire n16413;
  wire n16414;
  wire n16416;
  wire n16417;
  wire n16419;
  wire n16420;
  wire n16422;
  wire n16423;
  wire n16425;
  wire n16426;
  wire n16428;
  wire n16429;
  wire n16431;
  wire n16432;
  wire n16434;
  wire n16435;
  wire n16437;
  wire n16438;
  wire n16440;
  wire n16441;
  wire n16443;
  wire n16444;
  wire n16446;
  wire n16447;
  wire n16449;
  wire n16450;
  wire n16452;
  wire n16453;
  wire n16455;
  wire n16456;
  wire n16458;
  wire n16459;
  wire n16461;
  wire n16462;
  wire n16464;
  wire n16465;
  wire n16467;
  wire n16468;
  wire n16470;
  wire n16471;
  wire n16473;
  wire n16474;
  wire n16476;
  wire n16477;
  wire n16479;
  wire n16480;
  wire [30:0] n16481;
  wire n16483;
  wire n16485;
  wire n16486;
  wire n16488;
  wire [1:0] n16489;
  reg [2:0] n16491;
  reg [3:0] n16493;
  reg [2:0] n16496;
  wire n16498;
  wire n16500;
  wire n16501;
  wire n16503;
  wire n16504;
  wire n16506;
  wire n16507;
  wire n16509;
  wire n16510;
  wire n16512;
  wire n16513;
  wire n16515;
  wire n16516;
  wire n16518;
  wire n16519;
  wire n16521;
  wire n16523;
  wire n16526;
  wire [3:0] n16528;
  wire n16531;
  wire [30:0] n16532;
  wire n16534;
  wire n16536;
  wire n16537;
  wire n16539;
  wire n16541;
  wire [2:0] n16542;
  reg [2:0] n16544;
  reg n16547;
  reg [3:0] n16549;
  reg n16552;
  reg [2:0] n16556;
  reg n16559;
  wire [2:0] n16562;
  wire [2:0] n16563;
  wire n16564;
  wire [3:0] n16565;
  wire n16566;
  wire [2:0] n16568;
  wire n16570;
  wire n16573;
  wire n16575;
  wire n16577;
  wire n16578;
  wire n16580;
  wire n16581;
  wire n16583;
  wire n16584;
  wire n16586;
  wire n16587;
  wire n16589;
  wire n16590;
  wire n16592;
  wire n16593;
  wire n16595;
  wire n16596;
  wire n16598;
  wire n16599;
  wire n16601;
  wire n16602;
  wire n16604;
  wire n16605;
  wire n16607;
  wire n16608;
  wire n16610;
  wire n16611;
  wire n16613;
  wire n16614;
  wire n16616;
  wire n16617;
  wire n16619;
  wire n16620;
  wire n16622;
  wire n16623;
  wire n16625;
  wire n16626;
  wire n16628;
  wire n16629;
  wire n16631;
  wire n16632;
  wire n16634;
  wire n16635;
  wire n16637;
  wire n16638;
  wire n16640;
  wire n16641;
  wire n16643;
  wire n16644;
  wire n16646;
  wire n16647;
  wire n16649;
  wire n16650;
  wire n16652;
  wire n16653;
  wire n16655;
  wire n16656;
  wire n16658;
  wire n16659;
  wire n16661;
  wire n16662;
  wire n16664;
  wire n16665;
  wire n16667;
  wire n16668;
  wire n16670;
  wire n16671;
  wire n16673;
  wire n16674;
  wire n16676;
  wire n16677;
  wire n16679;
  wire n16680;
  wire n16682;
  wire n16683;
  wire n16685;
  wire n16686;
  wire n16688;
  wire n16689;
  wire n16691;
  wire n16692;
  wire n16694;
  wire n16695;
  wire n16697;
  wire n16698;
  wire n16700;
  wire n16701;
  wire n16703;
  wire n16704;
  wire n16706;
  wire n16707;
  wire n16709;
  wire n16710;
  wire n16712;
  wire n16713;
  wire n16715;
  wire n16716;
  wire n16718;
  wire n16719;
  wire n16721;
  wire n16722;
  wire n16724;
  wire n16725;
  wire n16727;
  wire n16728;
  wire n16730;
  wire n16731;
  wire n16733;
  wire n16734;
  wire n16736;
  wire n16737;
  wire n16739;
  wire n16740;
  wire [30:0] n16741;
  wire n16743;
  wire n16745;
  wire n16746;
  wire n16748;
  wire n16750;
  wire [2:0] n16751;
  reg [2:0] n16753;
  reg n16756;
  reg [3:0] n16758;
  reg n16761;
  reg [2:0] n16765;
  reg n16768;
  wire n16770;
  wire n16772;
  wire n16773;
  wire n16775;
  wire n16776;
  wire n16778;
  wire n16779;
  wire n16781;
  wire n16782;
  wire n16784;
  wire n16785;
  wire n16787;
  wire n16788;
  wire n16790;
  wire n16791;
  wire n16793;
  wire n16795;
  wire n16798;
  wire [3:0] n16800;
  wire n16803;
  wire [30:0] n16804;
  wire n16806;
  wire n16808;
  wire n16809;
  wire n16811;
  wire n16813;
  wire [2:0] n16814;
  reg [2:0] n16816;
  reg n16819;
  reg [3:0] n16821;
  reg n16824;
  reg [2:0] n16828;
  reg n16831;
  wire [2:0] n16834;
  wire [2:0] n16835;
  wire n16836;
  wire [3:0] n16837;
  wire n16838;
  wire [2:0] n16840;
  wire n16842;
  wire n16845;
  wire n16847;
  wire n16849;
  wire n16850;
  wire n16852;
  wire n16853;
  wire n16855;
  wire n16856;
  wire n16858;
  wire n16859;
  wire n16861;
  wire n16862;
  wire n16864;
  wire n16865;
  wire n16867;
  wire n16868;
  wire n16870;
  wire n16871;
  wire n16873;
  wire n16874;
  wire n16876;
  wire n16877;
  wire n16879;
  wire n16880;
  wire n16882;
  wire n16883;
  wire n16885;
  wire n16886;
  wire n16888;
  wire n16889;
  wire n16891;
  wire n16892;
  wire n16894;
  wire n16895;
  wire n16897;
  wire n16898;
  wire n16900;
  wire n16901;
  wire n16903;
  wire n16904;
  wire n16906;
  wire n16907;
  wire n16909;
  wire n16910;
  wire n16912;
  wire n16913;
  wire n16915;
  wire n16916;
  wire n16918;
  wire n16919;
  wire n16921;
  wire n16922;
  wire n16924;
  wire n16925;
  wire n16927;
  wire n16928;
  wire n16930;
  wire n16931;
  wire n16933;
  wire n16934;
  wire n16936;
  wire n16937;
  wire n16939;
  wire n16940;
  wire n16942;
  wire n16943;
  wire n16945;
  wire n16946;
  wire n16948;
  wire n16949;
  wire n16951;
  wire n16952;
  wire n16954;
  wire n16955;
  wire n16957;
  wire n16958;
  wire n16960;
  wire n16961;
  wire n16963;
  wire n16964;
  wire n16966;
  wire n16967;
  wire n16969;
  wire n16970;
  wire n16972;
  wire n16973;
  wire n16975;
  wire n16976;
  wire n16978;
  wire n16979;
  wire n16981;
  wire n16982;
  wire n16984;
  wire n16985;
  wire n16987;
  wire n16988;
  wire n16990;
  wire n16991;
  wire n16993;
  wire n16994;
  wire n16996;
  wire n16997;
  wire n16999;
  wire n17000;
  wire n17002;
  wire n17003;
  wire n17005;
  wire n17006;
  wire n17008;
  wire n17009;
  wire n17011;
  wire n17012;
  wire [30:0] n17013;
  wire n17015;
  wire n17017;
  wire n17018;
  wire n17020;
  wire n17022;
  wire [2:0] n17023;
  reg [2:0] n17025;
  reg n17028;
  reg [3:0] n17030;
  reg n17033;
  reg [2:0] n17037;
  reg n17040;
  wire n17042;
  wire n17044;
  wire n17045;
  wire n17047;
  wire n17048;
  wire n17050;
  wire n17051;
  wire n17053;
  wire n17054;
  wire n17056;
  wire n17057;
  wire n17059;
  wire n17060;
  wire n17062;
  wire n17063;
  wire [7:0] n17064;
  reg [2:0] n17070;
  reg [2:0] n17072;
  reg n17075;
  reg [2:0] n17077;
  reg [3:0] n17079;
  reg n17082;
  reg [2:0] n17084;
  reg n17087;
  reg n17090;
  wire n17092;
  wire n17094;
  wire n17096;
  wire n17097;
  wire n17099;
  wire n17100;
  wire n17102;
  wire n17103;
  wire n17105;
  wire n17106;
  wire n17108;
  wire n17109;
  wire n17111;
  wire n17112;
  wire n17114;
  wire n17115;
  wire n17117;
  wire n17118;
  wire n17120;
  wire n17121;
  wire n17123;
  wire n17124;
  wire n17126;
  wire n17127;
  wire n17129;
  wire n17130;
  wire n17132;
  wire n17133;
  wire n17135;
  wire n17136;
  wire n17138;
  wire n17139;
  wire n17141;
  wire n17142;
  wire n17144;
  wire n17145;
  wire n17147;
  wire n17148;
  wire n17150;
  wire n17151;
  wire n17153;
  wire n17154;
  wire n17156;
  wire n17157;
  wire n17159;
  wire n17160;
  wire n17162;
  wire n17163;
  wire n17165;
  wire n17166;
  wire n17168;
  wire n17169;
  wire n17171;
  wire n17172;
  wire n17174;
  wire n17175;
  wire n17177;
  wire n17178;
  wire n17180;
  wire n17181;
  wire n17183;
  wire n17184;
  wire n17186;
  wire n17187;
  wire n17189;
  wire n17190;
  wire n17192;
  wire n17193;
  wire n17195;
  wire n17196;
  wire n17198;
  wire n17199;
  wire n17201;
  wire n17202;
  wire n17204;
  wire n17205;
  wire n17207;
  wire n17208;
  wire n17210;
  wire n17211;
  wire n17213;
  wire n17214;
  wire n17216;
  wire n17217;
  wire n17219;
  wire n17220;
  wire n17222;
  wire n17223;
  wire n17225;
  wire n17226;
  wire n17228;
  wire n17229;
  wire n17231;
  wire n17232;
  wire n17234;
  wire n17235;
  wire n17237;
  wire n17238;
  wire n17240;
  wire n17241;
  wire n17243;
  wire n17244;
  wire n17246;
  wire n17247;
  wire n17249;
  wire n17250;
  wire n17252;
  wire n17253;
  wire n17255;
  wire n17256;
  wire n17258;
  wire n17259;
  wire n17261;
  wire n17262;
  wire n17264;
  wire n17265;
  wire n17267;
  wire n17268;
  wire n17270;
  wire n17271;
  wire n17273;
  wire n17274;
  wire n17276;
  wire n17277;
  wire n17279;
  wire n17280;
  wire n17282;
  wire n17283;
  wire n17285;
  wire n17286;
  wire n17288;
  wire n17289;
  wire n17291;
  wire n17292;
  wire n17294;
  wire n17295;
  wire n17297;
  wire n17298;
  wire n17300;
  wire n17301;
  wire n17303;
  wire n17304;
  wire n17306;
  wire n17307;
  wire n17309;
  wire n17310;
  wire n17312;
  wire n17313;
  wire n17315;
  wire n17316;
  wire n17318;
  wire n17319;
  wire n17321;
  wire n17322;
  wire n17324;
  wire n17325;
  wire n17327;
  wire n17328;
  wire n17330;
  wire n17331;
  wire n17333;
  wire n17334;
  wire n17336;
  wire n17337;
  wire n17339;
  wire n17340;
  wire n17342;
  wire n17343;
  wire n17345;
  wire n17346;
  wire n17348;
  wire n17349;
  wire n17351;
  wire n17352;
  wire n17354;
  wire n17355;
  wire n17357;
  wire n17358;
  wire n17360;
  wire n17361;
  wire n17363;
  wire n17364;
  wire n17366;
  wire n17367;
  wire n17369;
  wire n17370;
  wire n17372;
  wire n17373;
  wire n17375;
  wire n17376;
  wire n17378;
  wire n17379;
  wire n17381;
  wire n17382;
  wire n17384;
  wire n17385;
  wire n17387;
  wire n17388;
  wire n17390;
  wire n17391;
  wire n17393;
  wire n17394;
  wire n17396;
  wire n17397;
  wire n17399;
  wire n17400;
  wire n17402;
  wire n17403;
  wire n17405;
  wire n17406;
  wire n17408;
  wire n17409;
  wire n17411;
  wire n17412;
  wire n17414;
  wire n17415;
  wire n17417;
  wire n17418;
  wire n17420;
  wire n17421;
  wire n17423;
  wire n17424;
  wire n17426;
  wire n17427;
  wire n17429;
  wire n17430;
  wire n17432;
  wire n17433;
  wire n17435;
  wire n17436;
  wire n17438;
  wire n17439;
  wire n17441;
  wire n17442;
  wire n17444;
  wire n17445;
  wire n17447;
  wire n17448;
  wire n17450;
  wire n17451;
  wire n17453;
  wire n17454;
  wire n17456;
  wire n17457;
  wire n17459;
  wire n17460;
  wire n17462;
  wire n17463;
  wire n17465;
  wire n17466;
  wire n17468;
  wire n17469;
  wire n17471;
  wire n17472;
  wire n17474;
  wire n17475;
  wire n17477;
  wire n17478;
  wire n17480;
  wire n17481;
  wire n17483;
  wire n17484;
  wire n17486;
  wire n17487;
  wire n17489;
  wire n17490;
  wire n17492;
  wire n17493;
  wire n17495;
  wire n17496;
  wire n17498;
  wire n17499;
  wire n17501;
  wire n17502;
  wire n17504;
  wire n17505;
  wire n17507;
  wire n17508;
  wire n17510;
  wire n17511;
  wire n17513;
  wire n17514;
  wire n17516;
  wire n17517;
  wire n17519;
  wire n17520;
  wire n17522;
  wire n17523;
  wire n17525;
  wire n17526;
  wire n17528;
  wire n17529;
  wire n17531;
  wire n17532;
  wire n17534;
  wire n17535;
  wire n17537;
  wire n17538;
  wire n17540;
  wire n17541;
  wire n17543;
  wire n17544;
  wire n17546;
  wire n17547;
  wire n17549;
  wire n17550;
  wire n17552;
  wire n17553;
  wire n17555;
  wire n17556;
  wire n17558;
  wire n17559;
  wire n17561;
  wire n17562;
  wire n17564;
  wire n17565;
  wire n17567;
  wire n17568;
  wire n17570;
  wire n17571;
  wire n17573;
  wire n17574;
  wire n17576;
  wire n17577;
  wire n17579;
  wire n17580;
  wire n17582;
  wire n17583;
  wire n17585;
  wire n17586;
  wire n17588;
  wire n17589;
  wire n17591;
  wire n17592;
  wire n17594;
  wire n17595;
  wire n17597;
  wire n17598;
  wire n17600;
  wire n17601;
  wire n17603;
  wire n17604;
  wire n17606;
  wire n17607;
  wire n17609;
  wire n17610;
  wire n17612;
  wire n17613;
  wire n17615;
  wire n17616;
  wire n17618;
  wire n17619;
  wire n17621;
  wire n17623;
  wire n17624;
  wire n17626;
  wire n17628;
  wire n17630;
  wire n17632;
  wire [30:0] n17633;
  wire n17635;
  wire n17637;
  wire [1:0] n17638;
  wire n17640;
  wire [1:0] n17641;
  wire [2:0] n17643;
  wire [2:0] n17645;
  wire n17648;
  wire n17650;
  wire [1:0] n17651;
  wire n17653;
  wire [1:0] n17654;
  wire [2:0] n17656;
  wire [2:0] n17658;
  wire n17661;
  wire n17663;
  wire [3:0] n17664;
  reg n17668;
  reg n17671;
  reg n17675;
  reg [2:0] n17677;
  reg n17679;
  reg [2:0] n17683;
  reg n17686;
  reg n17689;
  wire n17691;
  wire n17693;
  wire n17694;
  wire n17696;
  wire n17697;
  wire n17699;
  wire n17700;
  wire [30:0] n17701;
  wire n17703;
  wire [1:0] n17704;
  wire n17706;
  wire [1:0] n17707;
  wire [3:0] n17710;
  wire [3:0] n17712;
  wire n17714;
  wire [1:0] n17715;
  wire n17717;
  wire [1:0] n17718;
  wire [3:0] n17721;
  wire [3:0] n17723;
  wire n17725;
  wire n17727;
  wire [3:0] n17728;
  reg n17732;
  reg n17735;
  reg [3:0] n17737;
  reg [2:0] n17741;
  reg n17744;
  reg n17747;
  reg n17751;
  wire n17753;
  wire n17755;
  wire n17756;
  wire n17758;
  wire n17759;
  wire n17761;
  wire n17762;
  wire [30:0] n17763;
  wire n17765;
  wire n17767;
  wire n17768;
  wire [3:0] n17771;
  wire n17773;
  wire n17774;
  wire n17775;
  wire [3:0] n17778;
  wire n17780;
  wire n17782;
  wire [3:0] n17783;
  reg [2:0] n17786;
  reg [3:0] n17789;
  reg [2:0] n17791;
  reg [3:0] n17794;
  reg [3:0] n17796;
  reg [2:0] n17800;
  reg n17803;
  reg n17806;
  reg n17809;
  wire n17811;
  wire n17813;
  wire n17814;
  wire n17816;
  wire n17817;
  wire n17819;
  wire n17820;
  wire [30:0] n17821;
  wire n17823;
  wire n17825;
  wire n17826;
  wire [3:0] n17829;
  wire n17831;
  wire n17833;
  wire n17835;
  wire [3:0] n17836;
  reg [2:0] n17839;
  reg [3:0] n17842;
  reg [2:0] n17844;
  reg [3:0] n17847;
  reg [3:0] n17849;
  reg n17852;
  reg n17855;
  reg [2:0] n17858;
  reg n17861;
  reg n17865;
  wire n17867;
  wire n17869;
  wire n17870;
  wire n17872;
  wire n17873;
  wire n17875;
  wire n17876;
  wire n17878;
  wire n17880;
  wire n17881;
  wire n17883;
  wire n17884;
  wire n17886;
  wire n17887;
  wire n17889;
  wire n17890;
  wire n17892;
  wire n17893;
  wire n17895;
  wire n17896;
  wire n17898;
  wire n17899;
  wire n17901;
  wire n17903;
  wire n17904;
  wire n17906;
  wire n17907;
  wire n17909;
  wire n17910;
  wire n17912;
  wire n17914;
  wire n17915;
  wire n17917;
  wire n17919;
  wire n17920;
  wire [30:0] n17921;
  wire [1:0] n17923;
  wire [30:0] n17924;
  wire [1:0] n17925;
  wire n17928;
  wire n17930;
  wire n17931;
  wire n17933;
  wire n17934;
  reg n17936;
  reg [1:0] n17938;
  reg n17941;
  wire n17943;
  wire [1:0] n17945;
  wire [30:0] n17946;
  wire [1:0] n17947;
  wire n17950;
  wire n17952;
  wire n17953;
  wire n17955;
  wire n17956;
  reg n17958;
  reg [1:0] n17960;
  reg n17963;
  wire n17965;
  wire [1:0] n17966;
  reg [2:0] n17968;
  reg n17972;
  reg [2:0] n17974;
  reg n17976;
  reg [1:0] n17978;
  reg n17980;
  reg [3:0] n17983;
  reg n17987;
  reg [1:0] n17990;
  reg n17994;
  wire n17996;
  wire n17998;
  wire n17999;
  wire n18001;
  wire n18002;
  wire n18004;
  wire n18005;
  wire [30:0] n18006;
  wire [1:0] n18008;
  wire [30:0] n18009;
  wire [1:0] n18010;
  wire n18013;
  wire n18015;
  wire n18016;
  wire n18018;
  wire n18019;
  reg n18021;
  reg [1:0] n18023;
  reg n18026;
  wire n18028;
  wire [1:0] n18030;
  wire [30:0] n18031;
  wire [1:0] n18032;
  wire n18034;
  wire n18036;
  wire n18037;
  wire n18039;
  wire n18040;
  reg n18043;
  reg [1:0] n18045;
  reg n18048;
  wire n18050;
  wire [1:0] n18051;
  reg [2:0] n18053;
  reg n18057;
  reg [2:0] n18059;
  reg n18061;
  reg [1:0] n18063;
  reg n18065;
  reg [3:0] n18068;
  reg n18072;
  reg [1:0] n18075;
  reg n18079;
  wire n18081;
  wire n18083;
  wire n18084;
  wire n18086;
  wire n18087;
  wire n18089;
  wire n18090;
  wire [30:0] n18091;
  wire n18093;
  wire n18097;
  wire n18099;
  wire n18101;
  wire [3:0] n18102;
  reg [2:0] n18104;
  reg n18107;
  reg [2:0] n18109;
  reg [2:0] n18111;
  reg [3:0] n18113;
  reg n18116;
  reg [2:0] n18120;
  reg n18123;
  reg n18126;
  reg n18129;
  wire n18131;
  wire [30:0] n18132;
  wire n18134;
  wire n18138;
  wire n18140;
  wire n18142;
  wire [3:0] n18143;
  reg [2:0] n18145;
  reg n18148;
  reg [2:0] n18150;
  reg [2:0] n18152;
  reg [3:0] n18154;
  reg n18157;
  reg [2:0] n18161;
  reg n18164;
  reg n18167;
  reg n18170;
  wire n18172;
  wire [30:0] n18173;
  wire n18175;
  wire n18177;
  wire n18179;
  wire [2:0] n18180;
  reg [3:0] n18184;
  reg [2:0] n18188;
  reg n18191;
  reg n18194;
  reg n18197;
  reg n18200;
  wire n18202;
  wire n18204;
  wire n18205;
  wire n18207;
  wire n18208;
  wire n18210;
  wire n18211;
  wire n18213;
  wire n18214;
  wire n18216;
  wire n18217;
  wire n18219;
  wire n18220;
  wire n18222;
  wire n18223;
  wire [30:0] n18224;
  wire n18226;
  wire [2:0] n18227;
  wire n18229;
  wire [2:0] n18230;
  wire n18233;
  wire [2:0] n18235;
  wire n18237;
  wire [1:0] n18238;
  reg n18240;
  reg [2:0] n18242;
  reg [2:0] n18245;
  reg n18248;
  reg n18251;
  reg [1:0] n18254;
  wire n18256;
  wire n18258;
  wire n18259;
  wire n18261;
  wire n18262;
  wire n18264;
  wire n18265;
  wire n18267;
  wire n18268;
  wire n18270;
  wire n18271;
  wire n18273;
  wire n18274;
  wire n18276;
  wire n18277;
  wire [30:0] n18278;
  wire [2:0] n18279;
  wire [2:0] n18280;
  wire n18282;
  wire n18285;
  wire n18287;
  wire n18289;
  wire [1:0] n18290;
  reg [2:0] n18292;
  reg n18294;
  reg [2:0] n18297;
  reg n18300;
  reg [1:0] n18303;
  reg n18306;
  wire n18308;
  wire n18310;
  wire n18311;
  wire n18313;
  wire n18314;
  wire n18316;
  wire n18317;
  wire n18319;
  wire n18320;
  wire n18322;
  wire n18323;
  wire n18325;
  wire n18326;
  wire n18328;
  wire n18329;
  wire [30:0] n18330;
  wire n18331;
  wire n18333;
  wire n18335;
  wire n18336;
  wire n18337;
  wire [3:0] n18340;
  wire n18342;
  wire n18344;
  wire [3:0] n18345;
  reg [2:0] n18348;
  wire [2:0] n18349;
  reg [2:0] n18351;
  wire n18352;
  reg n18354;
  reg n18357;
  reg [3:0] n18360;
  reg [3:0] n18364;
  reg [3:0] n18366;
  reg n18369;
  reg [2:0] n18373;
  reg n18376;
  reg n18379;
  reg [1:0] n18382;
  reg n18385;
  reg n18388;
  wire n18390;
  wire n18392;
  wire n18393;
  wire n18395;
  wire n18396;
  wire n18398;
  wire n18399;
  wire [30:0] n18400;
  wire n18402;
  wire n18403;
  wire n18405;
  wire n18406;
  wire n18407;
  wire [3:0] n18410;
  wire n18412;
  wire n18414;
  wire [3:0] n18415;
  reg [2:0] n18418;
  wire [2:0] n18419;
  reg [2:0] n18421;
  wire n18422;
  reg n18424;
  reg n18427;
  reg [3:0] n18430;
  reg [3:0] n18434;
  reg [3:0] n18436;
  reg n18439;
  reg [2:0] n18443;
  reg n18446;
  reg n18449;
  reg [1:0] n18452;
  reg n18455;
  reg n18458;
  wire n18460;
  wire n18462;
  wire n18463;
  wire n18465;
  wire n18466;
  wire n18468;
  wire n18469;
  wire [22:0] n18470;
  reg [2:0] n18486;
  reg [2:0] n18492;
  reg n18495;
  reg n18498;
  wire [2:0] n18499;
  wire [2:0] n18500;
  wire [2:0] n18501;
  reg [2:0] n18504;
  wire n18505;
  wire n18506;
  wire n18507;
  reg n18510;
  reg n18513;
  reg n18517;
  wire [2:0] n18519;
  wire [2:0] n18520;
  reg [2:0] n18523;
  wire n18525;
  wire n18526;
  reg n18529;
  wire n18530;
  wire n18531;
  wire n18532;
  wire n18534;
  wire n18535;
  wire n18536;
  wire n18537;
  wire n18538;
  reg n18541;
  wire [1:0] n18542;
  wire [1:0] n18543;
  wire [1:0] n18544;
  wire [1:0] n18546;
  wire [1:0] n18547;
  wire [1:0] n18548;
  wire [1:0] n18549;
  wire [1:0] n18550;
  reg [1:0] n18553;
  wire n18554;
  wire n18555;
  wire n18556;
  wire n18558;
  wire n18559;
  reg n18562;
  reg [3:0] n18565;
  reg n18569;
  reg n18572;
  reg [2:0] n18575;
  reg n18578;
  reg n18581;
  reg n18584;
  reg n18587;
  reg [2:0] n18594;
  reg n18597;
  reg n18600;
  reg n18603;
  reg n18606;
  reg n18609;
  reg n18612;
  reg n18615;
  reg [1:0] n18618;
  reg [1:0] n18624;
  reg n18627;
  reg n18630;
  wire [1:0] n18631;
  reg [2:0] n18632;
  reg [2:0] n18634;
  reg [1:0] n18636;
  reg n18639;
  reg n18642;
  wire [1:0] n18644;
  reg [1:0] n18646;
  wire n18647;
  wire n18648;
  reg n18650;
  wire n18651;
  reg n18653;
  reg n18657;
  reg n18660;
  reg [2:0] n18662;
  reg n18664;
  wire n18667;
  reg n18668;
  wire [1:0] n18669;
  reg [1:0] n18670;
  reg n18672;
  reg [3:0] n18676;
  reg n18677;
  reg n18680;
  reg n18683;
  reg [2:0] n18685;
  reg n18688;
  reg n18691;
  reg n18694;
  reg n18697;
  reg n18700;
  reg n18703;
  reg n18706;
  reg n18709;
  reg n18712;
  reg [2:0] n18715;
  reg n18718;
  reg n18721;
  reg n18724;
  reg n18727;
  reg n18730;
  reg n18733;
  reg n18736;
  reg n18739;
  reg n18742;
  reg n18745;
  reg n18748;
  reg n18751;
  reg n18754;
  reg n18757;
  reg n18760;
  reg [1:0] n18763;
  reg n18766;
  reg n18769;
  reg [1:0] n18772;
  reg n18775;
  reg n18778;
  reg n18780;
  reg n18783;
  wire n18786;
  wire n18788;
  wire n18790;
  wire n18791;
  wire [2:0] n18793;
  wire n18795;
  wire n18796;
  wire n18798;
  wire n18800;
  wire [2:0] n18802;
  wire n18805;
  wire n18807;
  wire n18808;
  wire n18810;
  wire n18812;
  wire [2:0] n18814;
  wire n18815;
  wire [3:0] n18816;
  wire [3:0] n18817;
  wire [3:0] n18818;
  wire n18819;
  wire n18820;
  wire [3:0] n18822;
  wire [3:0] n18823;
  assign mcycles = n18632; //(module output)
  assign tstates = n18814; //(module output)
  assign prefix = n18636; //(module output)
  assign inc_pc = n18810; //(module output)
  assign inc_wz = n18642; //(module output)
  assign incdec_16 = n18822; //(module output)
  assign read_to_reg = n18657; //(module output)
  assign read_to_acc = n18660; //(module output)
  assign set_busa_to = n18823; //(module output)
  assign set_busb_to = n18818; //(module output)
  assign alu_op = n18676; //(module output)
  assign save_alu = n18677; //(module output)
  assign preservec = n18680; //(module output)
  assign arith16 = n18683; //(module output)
  assign set_addr_to = n18802; //(module output)
  assign iorq = n18688; //(module output)
  assign jump = n18691; //(module output)
  assign jumpe = n18694; //(module output)
  assign jumpxy = n18697; //(module output)
  assign call = n18700; //(module output)
  assign rstp = n18703; //(module output)
  assign ldz = n18706; //(module output)
  assign ldw = n18709; //(module output)
  assign ldsphl = n18712; //(module output)
  assign special_ld = n18715; //(module output)
  assign exchangedh = n18718; //(module output)
  assign exchangerp = n18721; //(module output)
  assign exchangeaf = n18724; //(module output)
  assign exchangers = n18727; //(module output)
  assign i_djnz = n18730; //(module output)
  assign i_cpl = n18733; //(module output)
  assign i_ccf = n18736; //(module output)
  assign i_scf = n18739; //(module output)
  assign i_retn = n18742; //(module output)
  assign i_bt = n18745; //(module output)
  assign i_bc = n18748; //(module output)
  assign i_btr = n18751; //(module output)
  assign i_rld = n18754; //(module output)
  assign i_rrd = n18757; //(module output)
  assign i_inrc = n18760; //(module output)
  assign setwz = n18763; //(module output)
  assign setdi = n18766; //(module output)
  assign setei = n18769; //(module output)
  assign imode = n18772; //(module output)
  assign halt = n18775; //(module output)
  assign noread = n18820; //(module output)
  assign write = n18780; //(module output)
  assign xybit_undoc = n18783; //(module output)
  // upstream/rtl/T80/T80_MCode:198
  assign n13803 = ir[5:3]; // extract
  // upstream/rtl/T80/T80_MCode:199
  assign n13804 = ir[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:200
  assign n13805 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:204
  assign n13807 = mcycle == 3'b001;
  // upstream/rtl/T80/T80_MCode:204
  assign n13810 = n13807 ? 3'b100 : 3'b011;
  // upstream/rtl/T80/T80_MCode:217
  assign n13811 = ir[5:3]; // extract
  // upstream/rtl/T80/T80_MCode:217
  assign n13813 = {1'b0, n13811};
  // upstream/rtl/T80/T80_MCode:267
  assign n13815 = ir == 8'b01000000;
  // upstream/rtl/T80/T80_MCode:267
  assign n13817 = ir == 8'b01000001;
  // upstream/rtl/T80/T80_MCode:267
  assign n13818 = n13815 | n13817;
  // upstream/rtl/T80/T80_MCode:267
  assign n13820 = ir == 8'b01000010;
  // upstream/rtl/T80/T80_MCode:267
  assign n13821 = n13818 | n13820;
  // upstream/rtl/T80/T80_MCode:267
  assign n13823 = ir == 8'b01000011;
  // upstream/rtl/T80/T80_MCode:267
  assign n13824 = n13821 | n13823;
  // upstream/rtl/T80/T80_MCode:267
  assign n13826 = ir == 8'b01000100;
  // upstream/rtl/T80/T80_MCode:267
  assign n13827 = n13824 | n13826;
  // upstream/rtl/T80/T80_MCode:267
  assign n13829 = ir == 8'b01000101;
  // upstream/rtl/T80/T80_MCode:267
  assign n13830 = n13827 | n13829;
  // upstream/rtl/T80/T80_MCode:267
  assign n13832 = ir == 8'b01000111;
  // upstream/rtl/T80/T80_MCode:267
  assign n13833 = n13830 | n13832;
  // upstream/rtl/T80/T80_MCode:268
  assign n13835 = ir == 8'b01001000;
  // upstream/rtl/T80/T80_MCode:268
  assign n13836 = n13833 | n13835;
  // upstream/rtl/T80/T80_MCode:268
  assign n13838 = ir == 8'b01001001;
  // upstream/rtl/T80/T80_MCode:268
  assign n13839 = n13836 | n13838;
  // upstream/rtl/T80/T80_MCode:268
  assign n13841 = ir == 8'b01001010;
  // upstream/rtl/T80/T80_MCode:268
  assign n13842 = n13839 | n13841;
  // upstream/rtl/T80/T80_MCode:268
  assign n13844 = ir == 8'b01001011;
  // upstream/rtl/T80/T80_MCode:268
  assign n13845 = n13842 | n13844;
  // upstream/rtl/T80/T80_MCode:268
  assign n13847 = ir == 8'b01001100;
  // upstream/rtl/T80/T80_MCode:268
  assign n13848 = n13845 | n13847;
  // upstream/rtl/T80/T80_MCode:268
  assign n13850 = ir == 8'b01001101;
  // upstream/rtl/T80/T80_MCode:268
  assign n13851 = n13848 | n13850;
  // upstream/rtl/T80/T80_MCode:268
  assign n13853 = ir == 8'b01001111;
  // upstream/rtl/T80/T80_MCode:268
  assign n13854 = n13851 | n13853;
  // upstream/rtl/T80/T80_MCode:269
  assign n13856 = ir == 8'b01010000;
  // upstream/rtl/T80/T80_MCode:269
  assign n13857 = n13854 | n13856;
  // upstream/rtl/T80/T80_MCode:269
  assign n13859 = ir == 8'b01010001;
  // upstream/rtl/T80/T80_MCode:269
  assign n13860 = n13857 | n13859;
  // upstream/rtl/T80/T80_MCode:269
  assign n13862 = ir == 8'b01010010;
  // upstream/rtl/T80/T80_MCode:269
  assign n13863 = n13860 | n13862;
  // upstream/rtl/T80/T80_MCode:269
  assign n13865 = ir == 8'b01010011;
  // upstream/rtl/T80/T80_MCode:269
  assign n13866 = n13863 | n13865;
  // upstream/rtl/T80/T80_MCode:269
  assign n13868 = ir == 8'b01010100;
  // upstream/rtl/T80/T80_MCode:269
  assign n13869 = n13866 | n13868;
  // upstream/rtl/T80/T80_MCode:269
  assign n13871 = ir == 8'b01010101;
  // upstream/rtl/T80/T80_MCode:269
  assign n13872 = n13869 | n13871;
  // upstream/rtl/T80/T80_MCode:269
  assign n13874 = ir == 8'b01010111;
  // upstream/rtl/T80/T80_MCode:269
  assign n13875 = n13872 | n13874;
  // upstream/rtl/T80/T80_MCode:270
  assign n13877 = ir == 8'b01011000;
  // upstream/rtl/T80/T80_MCode:270
  assign n13878 = n13875 | n13877;
  // upstream/rtl/T80/T80_MCode:270
  assign n13880 = ir == 8'b01011001;
  // upstream/rtl/T80/T80_MCode:270
  assign n13881 = n13878 | n13880;
  // upstream/rtl/T80/T80_MCode:270
  assign n13883 = ir == 8'b01011010;
  // upstream/rtl/T80/T80_MCode:270
  assign n13884 = n13881 | n13883;
  // upstream/rtl/T80/T80_MCode:270
  assign n13886 = ir == 8'b01011011;
  // upstream/rtl/T80/T80_MCode:270
  assign n13887 = n13884 | n13886;
  // upstream/rtl/T80/T80_MCode:270
  assign n13889 = ir == 8'b01011100;
  // upstream/rtl/T80/T80_MCode:270
  assign n13890 = n13887 | n13889;
  // upstream/rtl/T80/T80_MCode:270
  assign n13892 = ir == 8'b01011101;
  // upstream/rtl/T80/T80_MCode:270
  assign n13893 = n13890 | n13892;
  // upstream/rtl/T80/T80_MCode:270
  assign n13895 = ir == 8'b01011111;
  // upstream/rtl/T80/T80_MCode:270
  assign n13896 = n13893 | n13895;
  // upstream/rtl/T80/T80_MCode:271
  assign n13898 = ir == 8'b01100000;
  // upstream/rtl/T80/T80_MCode:271
  assign n13899 = n13896 | n13898;
  // upstream/rtl/T80/T80_MCode:271
  assign n13901 = ir == 8'b01100001;
  // upstream/rtl/T80/T80_MCode:271
  assign n13902 = n13899 | n13901;
  // upstream/rtl/T80/T80_MCode:271
  assign n13904 = ir == 8'b01100010;
  // upstream/rtl/T80/T80_MCode:271
  assign n13905 = n13902 | n13904;
  // upstream/rtl/T80/T80_MCode:271
  assign n13907 = ir == 8'b01100011;
  // upstream/rtl/T80/T80_MCode:271
  assign n13908 = n13905 | n13907;
  // upstream/rtl/T80/T80_MCode:271
  assign n13910 = ir == 8'b01100100;
  // upstream/rtl/T80/T80_MCode:271
  assign n13911 = n13908 | n13910;
  // upstream/rtl/T80/T80_MCode:271
  assign n13913 = ir == 8'b01100101;
  // upstream/rtl/T80/T80_MCode:271
  assign n13914 = n13911 | n13913;
  // upstream/rtl/T80/T80_MCode:271
  assign n13916 = ir == 8'b01100111;
  // upstream/rtl/T80/T80_MCode:271
  assign n13917 = n13914 | n13916;
  // upstream/rtl/T80/T80_MCode:272
  assign n13919 = ir == 8'b01101000;
  // upstream/rtl/T80/T80_MCode:272
  assign n13920 = n13917 | n13919;
  // upstream/rtl/T80/T80_MCode:272
  assign n13922 = ir == 8'b01101001;
  // upstream/rtl/T80/T80_MCode:272
  assign n13923 = n13920 | n13922;
  // upstream/rtl/T80/T80_MCode:272
  assign n13925 = ir == 8'b01101010;
  // upstream/rtl/T80/T80_MCode:272
  assign n13926 = n13923 | n13925;
  // upstream/rtl/T80/T80_MCode:272
  assign n13928 = ir == 8'b01101011;
  // upstream/rtl/T80/T80_MCode:272
  assign n13929 = n13926 | n13928;
  // upstream/rtl/T80/T80_MCode:272
  assign n13931 = ir == 8'b01101100;
  // upstream/rtl/T80/T80_MCode:272
  assign n13932 = n13929 | n13931;
  // upstream/rtl/T80/T80_MCode:272
  assign n13934 = ir == 8'b01101101;
  // upstream/rtl/T80/T80_MCode:272
  assign n13935 = n13932 | n13934;
  // upstream/rtl/T80/T80_MCode:272
  assign n13937 = ir == 8'b01101111;
  // upstream/rtl/T80/T80_MCode:272
  assign n13938 = n13935 | n13937;
  // upstream/rtl/T80/T80_MCode:273
  assign n13940 = ir == 8'b01111000;
  // upstream/rtl/T80/T80_MCode:273
  assign n13941 = n13938 | n13940;
  // upstream/rtl/T80/T80_MCode:273
  assign n13943 = ir == 8'b01111001;
  // upstream/rtl/T80/T80_MCode:273
  assign n13944 = n13941 | n13943;
  // upstream/rtl/T80/T80_MCode:273
  assign n13946 = ir == 8'b01111010;
  // upstream/rtl/T80/T80_MCode:273
  assign n13947 = n13944 | n13946;
  // upstream/rtl/T80/T80_MCode:273
  assign n13949 = ir == 8'b01111011;
  // upstream/rtl/T80/T80_MCode:273
  assign n13950 = n13947 | n13949;
  // upstream/rtl/T80/T80_MCode:273
  assign n13952 = ir == 8'b01111100;
  // upstream/rtl/T80/T80_MCode:273
  assign n13953 = n13950 | n13952;
  // upstream/rtl/T80/T80_MCode:273
  assign n13955 = ir == 8'b01111101;
  // upstream/rtl/T80/T80_MCode:273
  assign n13956 = n13953 | n13955;
  // upstream/rtl/T80/T80_MCode:273
  assign n13958 = ir == 8'b01111111;
  // upstream/rtl/T80/T80_MCode:273
  assign n13959 = n13956 | n13958;
  // upstream/rtl/T80/T80_MCode:282
  assign n13960 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:283
  assign n13962 = n13960 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:282
  always @*
    case (n13962)
      1'b1: n13965 = 1'b1;
      default: n13965 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:282
  always @*
    case (n13962)
      1'b1: n13968 = 1'b1;
      default: n13968 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:282
  always @*
    case (n13962)
      1'b1: n13970 = n13803;
      default: n13970 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:279
  assign n13972 = ir == 8'b00000110;
  // upstream/rtl/T80/T80_MCode:279
  assign n13974 = ir == 8'b00001110;
  // upstream/rtl/T80/T80_MCode:279
  assign n13975 = n13972 | n13974;
  // upstream/rtl/T80/T80_MCode:279
  assign n13977 = ir == 8'b00010110;
  // upstream/rtl/T80/T80_MCode:279
  assign n13978 = n13975 | n13977;
  // upstream/rtl/T80/T80_MCode:279
  assign n13980 = ir == 8'b00011110;
  // upstream/rtl/T80/T80_MCode:279
  assign n13981 = n13978 | n13980;
  // upstream/rtl/T80/T80_MCode:279
  assign n13983 = ir == 8'b00100110;
  // upstream/rtl/T80/T80_MCode:279
  assign n13984 = n13981 | n13983;
  // upstream/rtl/T80/T80_MCode:279
  assign n13986 = ir == 8'b00101110;
  // upstream/rtl/T80/T80_MCode:279
  assign n13987 = n13984 | n13986;
  // upstream/rtl/T80/T80_MCode:279
  assign n13989 = ir == 8'b00111110;
  // upstream/rtl/T80/T80_MCode:279
  assign n13990 = n13987 | n13989;
  // upstream/rtl/T80/T80_MCode:292
  assign n13991 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:293
  assign n13993 = n13991 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:295
  assign n13995 = n13991 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:292
  assign n13996 = {n13995, n13993};
  // upstream/rtl/T80/T80_MCode:292
  always @*
    case (n13996)
      2'b10: n13999 = 1'b1;
      2'b01: n13999 = 1'b0;
      default: n13999 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:292
  always @*
    case (n13996)
      2'b10: n14001 = n13803;
      2'b01: n14001 = 3'b000;
      default: n14001 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:292
  always @*
    case (n13996)
      2'b10: n14004 = 3'b111;
      2'b01: n14004 = 3'b010;
      default: n14004 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:289
  assign n14006 = ir == 8'b01000110;
  // upstream/rtl/T80/T80_MCode:289
  assign n14008 = ir == 8'b01001110;
  // upstream/rtl/T80/T80_MCode:289
  assign n14009 = n14006 | n14008;
  // upstream/rtl/T80/T80_MCode:289
  assign n14011 = ir == 8'b01010110;
  // upstream/rtl/T80/T80_MCode:289
  assign n14012 = n14009 | n14011;
  // upstream/rtl/T80/T80_MCode:289
  assign n14014 = ir == 8'b01011110;
  // upstream/rtl/T80/T80_MCode:289
  assign n14015 = n14012 | n14014;
  // upstream/rtl/T80/T80_MCode:289
  assign n14017 = ir == 8'b01100110;
  // upstream/rtl/T80/T80_MCode:289
  assign n14018 = n14015 | n14017;
  // upstream/rtl/T80/T80_MCode:289
  assign n14020 = ir == 8'b01101110;
  // upstream/rtl/T80/T80_MCode:289
  assign n14021 = n14018 | n14020;
  // upstream/rtl/T80/T80_MCode:289
  assign n14023 = ir == 8'b01111110;
  // upstream/rtl/T80/T80_MCode:289
  assign n14024 = n14021 | n14023;
  // upstream/rtl/T80/T80_MCode:303
  assign n14025 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:304
  assign n14028 = n14025 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:308
  assign n14030 = n14025 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:303
  assign n14031 = {n14030, n14028};
  // upstream/rtl/T80/T80_MCode:303
  always @*
    case (n14031)
      2'b10: n14033 = 3'b000;
      2'b01: n14033 = n13804;
      default: n14033 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:303
  always @*
    case (n14031)
      2'b10: n14035 = 1'b0;
      2'b01: n14035 = 1'b0;
      default: n14035 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:303
  always @*
    case (n14031)
      2'b10: n14038 = 3'b111;
      2'b01: n14038 = 3'b010;
      default: n14038 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:303
  always @*
    case (n14031)
      2'b10: n14041 = 1'b1;
      2'b01: n14041 = 1'b0;
      default: n14041 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:300
  assign n14043 = ir == 8'b01110000;
  // upstream/rtl/T80/T80_MCode:300
  assign n14045 = ir == 8'b01110001;
  // upstream/rtl/T80/T80_MCode:300
  assign n14046 = n14043 | n14045;
  // upstream/rtl/T80/T80_MCode:300
  assign n14048 = ir == 8'b01110010;
  // upstream/rtl/T80/T80_MCode:300
  assign n14049 = n14046 | n14048;
  // upstream/rtl/T80/T80_MCode:300
  assign n14051 = ir == 8'b01110011;
  // upstream/rtl/T80/T80_MCode:300
  assign n14052 = n14049 | n14051;
  // upstream/rtl/T80/T80_MCode:300
  assign n14054 = ir == 8'b01110100;
  // upstream/rtl/T80/T80_MCode:300
  assign n14055 = n14052 | n14054;
  // upstream/rtl/T80/T80_MCode:300
  assign n14057 = ir == 8'b01110101;
  // upstream/rtl/T80/T80_MCode:300
  assign n14058 = n14055 | n14057;
  // upstream/rtl/T80/T80_MCode:300
  assign n14060 = ir == 8'b01110111;
  // upstream/rtl/T80/T80_MCode:300
  assign n14061 = n14058 | n14060;
  // upstream/rtl/T80/T80_MCode:315
  assign n14062 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:316
  assign n14065 = n14062 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:321
  assign n14067 = n14062 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:315
  assign n14068 = {n14067, n14065};
  // upstream/rtl/T80/T80_MCode:315
  always @*
    case (n14068)
      2'b10: n14071 = 1'b0;
      2'b01: n14071 = 1'b1;
      default: n14071 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:315
  always @*
    case (n14068)
      2'b10: n14073 = 3'b000;
      2'b01: n14073 = n13804;
      default: n14073 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:315
  always @*
    case (n14068)
      2'b10: n14075 = 1'b0;
      2'b01: n14075 = 1'b0;
      default: n14075 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:315
  always @*
    case (n14068)
      2'b10: n14078 = 3'b111;
      2'b01: n14078 = 3'b010;
      default: n14078 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:315
  always @*
    case (n14068)
      2'b10: n14081 = 1'b1;
      2'b01: n14081 = 1'b0;
      default: n14081 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:312
  assign n14083 = ir == 8'b00110110;
  // upstream/rtl/T80/T80_MCode:328
  assign n14084 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:329
  assign n14086 = n14084 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:331
  assign n14088 = n14084 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:328
  assign n14089 = {n14088, n14086};
  // upstream/rtl/T80/T80_MCode:328
  always @*
    case (n14089)
      2'b10: n14092 = 1'b1;
      2'b01: n14092 = 1'b0;
      default: n14092 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:328
  always @*
    case (n14089)
      2'b10: n14095 = 3'b111;
      2'b01: n14095 = 3'b000;
      default: n14095 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:325
  assign n14097 = ir == 8'b00001010;
  // upstream/rtl/T80/T80_MCode:338
  assign n14098 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:339
  assign n14100 = n14098 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:341
  assign n14102 = n14098 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:338
  assign n14103 = {n14102, n14100};
  // upstream/rtl/T80/T80_MCode:338
  always @*
    case (n14103)
      2'b10: n14106 = 1'b1;
      2'b01: n14106 = 1'b0;
      default: n14106 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:338
  always @*
    case (n14103)
      2'b10: n14109 = 3'b111;
      2'b01: n14109 = 3'b001;
      default: n14109 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:335
  assign n14111 = ir == 8'b00011010;
  // upstream/rtl/T80/T80_MCode:360
  assign n14112 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:361
  assign n14114 = n14112 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:364
  assign n14116 = n14112 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:367
  assign n14118 = n14112 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:360
  assign n14119 = {n14118, n14116, n14114};
  // upstream/rtl/T80/T80_MCode:360
  always @*
    case (n14119)
      3'b100: n14123 = 1'b0;
      3'b010: n14123 = 1'b1;
      3'b001: n14123 = 1'b1;
      default: n14123 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:360
  always @*
    case (n14119)
      3'b100: n14126 = 1'b1;
      3'b010: n14126 = 1'b0;
      3'b001: n14126 = 1'b0;
      default: n14126 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:360
  always @*
    case (n14119)
      3'b100: n14129 = 3'b111;
      3'b010: n14129 = 3'b110;
      3'b001: n14129 = 3'b111;
      default: n14129 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:360
  always @*
    case (n14119)
      3'b100: n14132 = 1'b0;
      3'b010: n14132 = 1'b0;
      3'b001: n14132 = 1'b1;
      default: n14132 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:345
  assign n14134 = ir == 8'b00111010;
  // upstream/rtl/T80/T80_MCode:375
  assign n14135 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:376
  assign n14137 = n14135 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:380
  assign n14139 = n14135 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:375
  assign n14140 = {n14139, n14137};
  // upstream/rtl/T80/T80_MCode:375
  always @*
    case (n14140)
      2'b10: n14143 = 4'b0000;
      2'b01: n14143 = 4'b0111;
      default: n14143 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:375
  always @*
    case (n14140)
      2'b10: n14146 = 3'b111;
      2'b01: n14146 = 3'b000;
      default: n14146 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:375
  always @*
    case (n14140)
      2'b10: n14149 = 2'b00;
      2'b01: n14149 = 2'b10;
      default: n14149 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:375
  always @*
    case (n14140)
      2'b10: n14152 = 1'b1;
      2'b01: n14152 = 1'b0;
      default: n14152 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:372
  assign n14154 = ir == 8'b00000010;
  // upstream/rtl/T80/T80_MCode:387
  assign n14155 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:388
  assign n14157 = n14155 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:392
  assign n14159 = n14155 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:387
  assign n14160 = {n14159, n14157};
  // upstream/rtl/T80/T80_MCode:387
  always @*
    case (n14160)
      2'b10: n14163 = 4'b0000;
      2'b01: n14163 = 4'b0111;
      default: n14163 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:387
  always @*
    case (n14160)
      2'b10: n14166 = 3'b111;
      2'b01: n14166 = 3'b001;
      default: n14166 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:387
  always @*
    case (n14160)
      2'b10: n14169 = 2'b00;
      2'b01: n14169 = 2'b10;
      default: n14169 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:387
  always @*
    case (n14160)
      2'b10: n14172 = 1'b1;
      2'b01: n14172 = 1'b0;
      default: n14172 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:384
  assign n14174 = ir == 8'b00010010;
  // upstream/rtl/T80/T80_MCode:412
  assign n14175 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:413
  assign n14177 = n14175 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:416
  assign n14179 = n14175 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:421
  assign n14181 = n14175 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:412
  assign n14182 = {n14181, n14179, n14177};
  // upstream/rtl/T80/T80_MCode:412
  always @*
    case (n14182)
      3'b100: n14186 = 1'b0;
      3'b010: n14186 = 1'b1;
      3'b001: n14186 = 1'b1;
      default: n14186 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:412
  always @*
    case (n14182)
      3'b100: n14189 = 4'b0000;
      3'b010: n14189 = 4'b0111;
      3'b001: n14189 = 4'b0000;
      default: n14189 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:412
  always @*
    case (n14182)
      3'b100: n14192 = 3'b111;
      3'b010: n14192 = 3'b110;
      3'b001: n14192 = 3'b111;
      default: n14192 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:412
  always @*
    case (n14182)
      3'b100: n14195 = 1'b0;
      3'b010: n14195 = 1'b0;
      3'b001: n14195 = 1'b1;
      default: n14195 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:412
  always @*
    case (n14182)
      3'b100: n14198 = 2'b00;
      3'b010: n14198 = 2'b10;
      3'b001: n14198 = 2'b00;
      default: n14198 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:412
  always @*
    case (n14182)
      3'b100: n14201 = 1'b1;
      3'b010: n14201 = 1'b0;
      3'b001: n14201 = 1'b0;
      default: n14201 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:396
  assign n14203 = ir == 8'b00110010;
  // upstream/rtl/T80/T80_MCode:431
  assign n14204 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:435
  assign n14206 = n13805 == 2'b11;
  // upstream/rtl/T80/T80_MCode:435
  assign n14208 = {n13805, 1'b1};
  // upstream/rtl/T80/T80_MCode:435
  assign n14210 = n14206 ? 3'b000 : n14208;
  // upstream/rtl/T80/T80_MCode:435
  assign n14213 = n14206 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:432
  assign n14215 = n14204 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:444
  assign n14217 = n13805 == 2'b11;
  // upstream/rtl/T80/T80_MCode:444
  assign n14219 = {n13805, 1'b0};
  // upstream/rtl/T80/T80_MCode:444
  assign n14221 = n14217 ? 3'b001 : n14219;
  // upstream/rtl/T80/T80_MCode:444
  assign n14224 = n14217 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:441
  assign n14226 = n14204 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:431
  assign n14227 = {n14226, n14215};
  // upstream/rtl/T80/T80_MCode:431
  always @*
    case (n14227)
      2'b10: n14231 = 1'b1;
      2'b01: n14231 = 1'b1;
      default: n14231 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:431
  always @*
    case (n14227)
      2'b10: n14235 = 1'b1;
      2'b01: n14235 = 1'b1;
      default: n14235 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:431
  always @*
    case (n14227)
      2'b10: n14237 = n14221;
      2'b01: n14237 = n14210;
      default: n14237 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:431
  always @*
    case (n14227)
      2'b10: n14239 = n14224;
      2'b01: n14239 = n14213;
      default: n14239 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:428
  assign n14241 = ir == 8'b00000001;
  // upstream/rtl/T80/T80_MCode:428
  assign n14243 = ir == 8'b00010001;
  // upstream/rtl/T80/T80_MCode:428
  assign n14244 = n14241 | n14243;
  // upstream/rtl/T80/T80_MCode:428
  assign n14246 = ir == 8'b00100001;
  // upstream/rtl/T80/T80_MCode:428
  assign n14247 = n14244 | n14246;
  // upstream/rtl/T80/T80_MCode:428
  assign n14249 = ir == 8'b00110001;
  // upstream/rtl/T80/T80_MCode:428
  assign n14250 = n14247 | n14249;
  // upstream/rtl/T80/T80_MCode:467
  assign n14251 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:468
  assign n14253 = n14251 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:471
  assign n14255 = n14251 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:475
  assign n14258 = n14251 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:480
  assign n14261 = n14251 == 31'b0000000000000000000000000000101;
  // upstream/rtl/T80/T80_MCode:467
  assign n14262 = {n14261, n14258, n14255, n14253};
  // upstream/rtl/T80/T80_MCode:467
  always @*
    case (n14262)
      4'b1000: n14266 = 1'b0;
      4'b0100: n14266 = 1'b0;
      4'b0010: n14266 = 1'b1;
      4'b0001: n14266 = 1'b1;
      default: n14266 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:467
  always @*
    case (n14262)
      4'b1000: n14269 = 1'b0;
      4'b0100: n14269 = 1'b1;
      4'b0010: n14269 = 1'b0;
      4'b0001: n14269 = 1'b0;
      default: n14269 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:467
  always @*
    case (n14262)
      4'b1000: n14273 = 1'b1;
      4'b0100: n14273 = 1'b1;
      4'b0010: n14273 = 1'b0;
      4'b0001: n14273 = 1'b0;
      default: n14273 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:467
  always @*
    case (n14262)
      4'b1000: n14275 = 3'b100;
      4'b0100: n14275 = 3'b101;
      4'b0010: n14275 = 3'b000;
      4'b0001: n14275 = 3'b000;
      default: n14275 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:467
  always @*
    case (n14262)
      4'b1000: n14279 = 3'b111;
      4'b0100: n14279 = 3'b110;
      4'b0010: n14279 = 3'b110;
      4'b0001: n14279 = 3'b111;
      default: n14279 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:467
  always @*
    case (n14262)
      4'b1000: n14282 = 1'b0;
      4'b0100: n14282 = 1'b0;
      4'b0010: n14282 = 1'b0;
      4'b0001: n14282 = 1'b1;
      default: n14282 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:467
  always @*
    case (n14262)
      4'b1000: n14285 = 1'b0;
      4'b0100: n14285 = 1'b0;
      4'b0010: n14285 = 1'b1;
      4'b0001: n14285 = 1'b0;
      default: n14285 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:452
  assign n14287 = ir == 8'b00101010;
  // upstream/rtl/T80/T80_MCode:502
  assign n14288 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:503
  assign n14290 = n14288 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:506
  assign n14292 = n14288 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:511
  assign n14294 = n14288 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:516
  assign n14296 = n14288 == 31'b0000000000000000000000000000101;
  // upstream/rtl/T80/T80_MCode:502
  assign n14297 = {n14296, n14294, n14292, n14290};
  // upstream/rtl/T80/T80_MCode:502
  always @*
    case (n14297)
      4'b1000: n14301 = 1'b0;
      4'b0100: n14301 = 1'b0;
      4'b0010: n14301 = 1'b1;
      4'b0001: n14301 = 1'b1;
      default: n14301 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:502
  always @*
    case (n14297)
      4'b1000: n14304 = 1'b0;
      4'b0100: n14304 = 1'b1;
      4'b0010: n14304 = 1'b0;
      4'b0001: n14304 = 1'b0;
      default: n14304 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:502
  always @*
    case (n14297)
      4'b1000: n14308 = 4'b0000;
      4'b0100: n14308 = 4'b0100;
      4'b0010: n14308 = 4'b0101;
      4'b0001: n14308 = 4'b0000;
      default: n14308 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:502
  always @*
    case (n14297)
      4'b1000: n14312 = 3'b111;
      4'b0100: n14312 = 3'b110;
      4'b0010: n14312 = 3'b110;
      4'b0001: n14312 = 3'b111;
      default: n14312 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:502
  always @*
    case (n14297)
      4'b1000: n14315 = 1'b0;
      4'b0100: n14315 = 1'b0;
      4'b0010: n14315 = 1'b0;
      4'b0001: n14315 = 1'b1;
      default: n14315 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:502
  always @*
    case (n14297)
      4'b1000: n14318 = 1'b0;
      4'b0100: n14318 = 1'b0;
      4'b0010: n14318 = 1'b1;
      4'b0001: n14318 = 1'b0;
      default: n14318 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:502
  always @*
    case (n14297)
      4'b1000: n14322 = 1'b1;
      4'b0100: n14322 = 1'b1;
      4'b0010: n14322 = 1'b0;
      4'b0001: n14322 = 1'b0;
      default: n14322 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:486
  assign n14324 = ir == 8'b00100010;
  // upstream/rtl/T80/T80_MCode:521
  assign n14326 = ir == 8'b11111001;
  // upstream/rtl/T80/T80_MCode:528
  assign n14327 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:533
  assign n14329 = n13805 == 2'b11;
  // upstream/rtl/T80/T80_MCode:533
  assign n14332 = {1'b0, n13805, 1'b0};
  // upstream/rtl/T80/T80_MCode:533
  assign n14334 = n14329 ? 4'b0111 : n14332;
  // upstream/rtl/T80/T80_MCode:529
  assign n14336 = n14327 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:543
  assign n14338 = n13805 == 2'b11;
  // upstream/rtl/T80/T80_MCode:543
  assign n14341 = {1'b0, n13805, 1'b1};
  // upstream/rtl/T80/T80_MCode:543
  assign n14343 = n14338 ? 4'b1011 : n14341;
  // upstream/rtl/T80/T80_MCode:540
  assign n14345 = n14327 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:551
  assign n14347 = n14327 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:528
  assign n14348 = {n14347, n14345, n14336};
  // upstream/rtl/T80/T80_MCode:528
  always @*
    case (n14348)
      3'b100: n14350 = n13810;
      3'b010: n14350 = n13810;
      3'b001: n14350 = 3'b101;
      default: n14350 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:528
  always @*
    case (n14348)
      3'b100: n14354 = 4'b0000;
      3'b010: n14354 = 4'b1111;
      3'b001: n14354 = 4'b1111;
      default: n14354 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:528
  always @*
    case (n14348)
      3'b100: n14356 = 4'b0000;
      3'b010: n14356 = n14343;
      3'b001: n14356 = n14334;
      default: n14356 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:528
  always @*
    case (n14348)
      3'b100: n14360 = 3'b111;
      3'b010: n14360 = 3'b101;
      3'b001: n14360 = 3'b101;
      default: n14360 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:528
  always @*
    case (n14348)
      3'b100: n14364 = 1'b1;
      3'b010: n14364 = 1'b1;
      3'b001: n14364 = 1'b0;
      default: n14364 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:525
  assign n14366 = ir == 8'b11000101;
  // upstream/rtl/T80/T80_MCode:525
  assign n14368 = ir == 8'b11010101;
  // upstream/rtl/T80/T80_MCode:525
  assign n14369 = n14366 | n14368;
  // upstream/rtl/T80/T80_MCode:525
  assign n14371 = ir == 8'b11100101;
  // upstream/rtl/T80/T80_MCode:525
  assign n14372 = n14369 | n14371;
  // upstream/rtl/T80/T80_MCode:525
  assign n14374 = ir == 8'b11110101;
  // upstream/rtl/T80/T80_MCode:525
  assign n14375 = n14372 | n14374;
  // upstream/rtl/T80/T80_MCode:558
  assign n14376 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:559
  assign n14378 = n14376 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:565
  assign n14380 = n13805 == 2'b11;
  // upstream/rtl/T80/T80_MCode:565
  assign n14382 = {n13805, 1'b1};
  // upstream/rtl/T80/T80_MCode:565
  assign n14384 = n14380 ? 3'b011 : n14382;
  // upstream/rtl/T80/T80_MCode:565
  assign n14387 = n14380 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:561
  assign n14389 = n14376 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:574
  assign n14391 = n13805 == 2'b11;
  // upstream/rtl/T80/T80_MCode:574
  assign n14393 = {n13805, 1'b0};
  // upstream/rtl/T80/T80_MCode:574
  assign n14395 = n14391 ? 3'b111 : n14393;
  // upstream/rtl/T80/T80_MCode:574
  assign n14398 = n14391 ? 1'b0 : 1'b0;
  // upstream/rtl/T80/T80_MCode:571
  assign n14400 = n14376 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:558
  assign n14401 = {n14400, n14389, n14378};
  // upstream/rtl/T80/T80_MCode:558
  always @*
    case (n14401)
      3'b100: n14405 = 4'b0111;
      3'b010: n14405 = 4'b0111;
      3'b001: n14405 = 4'b0000;
      default: n14405 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:558
  always @*
    case (n14401)
      3'b100: n14409 = 1'b1;
      3'b010: n14409 = 1'b1;
      3'b001: n14409 = 1'b0;
      default: n14409 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:558
  always @*
    case (n14401)
      3'b100: n14411 = n14395;
      3'b010: n14411 = n14384;
      3'b001: n14411 = 3'b000;
      default: n14411 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:558
  always @*
    case (n14401)
      3'b100: n14413 = n14398;
      3'b010: n14413 = n14387;
      3'b001: n14413 = 1'b0;
      default: n14413 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:558
  always @*
    case (n14401)
      3'b100: n14417 = 3'b111;
      3'b010: n14417 = 3'b101;
      3'b001: n14417 = 3'b101;
      default: n14417 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:555
  assign n14419 = ir == 8'b11000001;
  // upstream/rtl/T80/T80_MCode:555
  assign n14421 = ir == 8'b11010001;
  // upstream/rtl/T80/T80_MCode:555
  assign n14422 = n14419 | n14421;
  // upstream/rtl/T80/T80_MCode:555
  assign n14424 = ir == 8'b11100001;
  // upstream/rtl/T80/T80_MCode:555
  assign n14425 = n14422 | n14424;
  // upstream/rtl/T80/T80_MCode:555
  assign n14427 = ir == 8'b11110001;
  // upstream/rtl/T80/T80_MCode:555
  assign n14428 = n14425 | n14427;
  // upstream/rtl/T80/T80_MCode:584
  assign n14430 = ir == 8'b11101011;
  // upstream/rtl/T80/T80_MCode:589
  assign n14432 = ir == 8'b00001000;
  // upstream/rtl/T80/T80_MCode:615
  assign n14434 = ir == 8'b11011001;
  // upstream/rtl/T80/T80_MCode:641
  assign n14435 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:642
  assign n14437 = n14435 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:644
  assign n14439 = n14435 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:650
  assign n14441 = n14435 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:655
  assign n14443 = n14435 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:661
  assign n14445 = n14435 == 31'b0000000000000000000000000000101;
  // upstream/rtl/T80/T80_MCode:641
  assign n14446 = {n14445, n14443, n14441, n14439, n14437};
  // upstream/rtl/T80/T80_MCode:641
  always @*
    case (n14446)
      5'b10000: n14449 = 3'b101;
      5'b01000: n14449 = n13810;
      5'b00100: n14449 = 3'b100;
      5'b00010: n14449 = n13810;
      5'b00001: n14449 = n13810;
      default: n14449 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:641
  always @*
    case (n14446)
      5'b10000: n14453 = 4'b1111;
      5'b01000: n14453 = 4'b0000;
      5'b00100: n14453 = 4'b0111;
      5'b00010: n14453 = 4'b0000;
      5'b00001: n14453 = 4'b0000;
      default: n14453 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:641
  always @*
    case (n14446)
      5'b10000: n14457 = 1'b0;
      5'b01000: n14457 = 1'b1;
      5'b00100: n14457 = 1'b0;
      5'b00010: n14457 = 1'b1;
      5'b00001: n14457 = 1'b0;
      default: n14457 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:641
  always @*
    case (n14446)
      5'b10000: n14461 = 4'b0000;
      5'b01000: n14461 = 4'b0100;
      5'b00100: n14461 = 4'b0000;
      5'b00010: n14461 = 4'b0101;
      5'b00001: n14461 = 4'b0000;
      default: n14461 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:641
  always @*
    case (n14446)
      5'b10000: n14465 = 4'b0000;
      5'b01000: n14465 = 4'b0100;
      5'b00100: n14465 = 4'b0000;
      5'b00010: n14465 = 4'b0101;
      5'b00001: n14465 = 4'b0000;
      default: n14465 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:641
  always @*
    case (n14446)
      5'b10000: n14471 = 3'b111;
      5'b01000: n14471 = 3'b101;
      5'b00100: n14471 = 3'b101;
      5'b00010: n14471 = 3'b101;
      5'b00001: n14471 = 3'b101;
      default: n14471 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:641
  always @*
    case (n14446)
      5'b10000: n14474 = 1'b0;
      5'b01000: n14474 = 1'b0;
      5'b00100: n14474 = 1'b0;
      5'b00010: n14474 = 1'b1;
      5'b00001: n14474 = 1'b0;
      default: n14474 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:641
  always @*
    case (n14446)
      5'b10000: n14477 = 1'b0;
      5'b01000: n14477 = 1'b1;
      5'b00100: n14477 = 1'b0;
      5'b00010: n14477 = 1'b0;
      5'b00001: n14477 = 1'b0;
      default: n14477 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:641
  always @*
    case (n14446)
      5'b10000: n14481 = 1'b1;
      5'b01000: n14481 = 1'b0;
      5'b00100: n14481 = 1'b1;
      5'b00010: n14481 = 1'b0;
      5'b00001: n14481 = 1'b0;
      default: n14481 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:637
  assign n14483 = ir == 8'b11100011;
  // upstream/rtl/T80/T80_MCode:670
  assign n14486 = ir == 8'b10000000;
  // upstream/rtl/T80/T80_MCode:670
  assign n14488 = ir == 8'b10000001;
  // upstream/rtl/T80/T80_MCode:670
  assign n14489 = n14486 | n14488;
  // upstream/rtl/T80/T80_MCode:670
  assign n14491 = ir == 8'b10000010;
  // upstream/rtl/T80/T80_MCode:670
  assign n14492 = n14489 | n14491;
  // upstream/rtl/T80/T80_MCode:670
  assign n14494 = ir == 8'b10000011;
  // upstream/rtl/T80/T80_MCode:670
  assign n14495 = n14492 | n14494;
  // upstream/rtl/T80/T80_MCode:670
  assign n14497 = ir == 8'b10000100;
  // upstream/rtl/T80/T80_MCode:670
  assign n14498 = n14495 | n14497;
  // upstream/rtl/T80/T80_MCode:670
  assign n14500 = ir == 8'b10000101;
  // upstream/rtl/T80/T80_MCode:670
  assign n14501 = n14498 | n14500;
  // upstream/rtl/T80/T80_MCode:670
  assign n14503 = ir == 8'b10000111;
  // upstream/rtl/T80/T80_MCode:670
  assign n14504 = n14501 | n14503;
  // upstream/rtl/T80/T80_MCode:671
  assign n14506 = ir == 8'b10001000;
  // upstream/rtl/T80/T80_MCode:671
  assign n14507 = n14504 | n14506;
  // upstream/rtl/T80/T80_MCode:671
  assign n14509 = ir == 8'b10001001;
  // upstream/rtl/T80/T80_MCode:671
  assign n14510 = n14507 | n14509;
  // upstream/rtl/T80/T80_MCode:671
  assign n14512 = ir == 8'b10001010;
  // upstream/rtl/T80/T80_MCode:671
  assign n14513 = n14510 | n14512;
  // upstream/rtl/T80/T80_MCode:671
  assign n14515 = ir == 8'b10001011;
  // upstream/rtl/T80/T80_MCode:671
  assign n14516 = n14513 | n14515;
  // upstream/rtl/T80/T80_MCode:671
  assign n14518 = ir == 8'b10001100;
  // upstream/rtl/T80/T80_MCode:671
  assign n14519 = n14516 | n14518;
  // upstream/rtl/T80/T80_MCode:671
  assign n14521 = ir == 8'b10001101;
  // upstream/rtl/T80/T80_MCode:671
  assign n14522 = n14519 | n14521;
  // upstream/rtl/T80/T80_MCode:671
  assign n14524 = ir == 8'b10001111;
  // upstream/rtl/T80/T80_MCode:671
  assign n14525 = n14522 | n14524;
  // upstream/rtl/T80/T80_MCode:672
  assign n14527 = ir == 8'b10010000;
  // upstream/rtl/T80/T80_MCode:672
  assign n14528 = n14525 | n14527;
  // upstream/rtl/T80/T80_MCode:672
  assign n14530 = ir == 8'b10010001;
  // upstream/rtl/T80/T80_MCode:672
  assign n14531 = n14528 | n14530;
  // upstream/rtl/T80/T80_MCode:672
  assign n14533 = ir == 8'b10010010;
  // upstream/rtl/T80/T80_MCode:672
  assign n14534 = n14531 | n14533;
  // upstream/rtl/T80/T80_MCode:672
  assign n14536 = ir == 8'b10010011;
  // upstream/rtl/T80/T80_MCode:672
  assign n14537 = n14534 | n14536;
  // upstream/rtl/T80/T80_MCode:672
  assign n14539 = ir == 8'b10010100;
  // upstream/rtl/T80/T80_MCode:672
  assign n14540 = n14537 | n14539;
  // upstream/rtl/T80/T80_MCode:672
  assign n14542 = ir == 8'b10010101;
  // upstream/rtl/T80/T80_MCode:672
  assign n14543 = n14540 | n14542;
  // upstream/rtl/T80/T80_MCode:672
  assign n14545 = ir == 8'b10010111;
  // upstream/rtl/T80/T80_MCode:672
  assign n14546 = n14543 | n14545;
  // upstream/rtl/T80/T80_MCode:673
  assign n14548 = ir == 8'b10011000;
  // upstream/rtl/T80/T80_MCode:673
  assign n14549 = n14546 | n14548;
  // upstream/rtl/T80/T80_MCode:673
  assign n14551 = ir == 8'b10011001;
  // upstream/rtl/T80/T80_MCode:673
  assign n14552 = n14549 | n14551;
  // upstream/rtl/T80/T80_MCode:673
  assign n14554 = ir == 8'b10011010;
  // upstream/rtl/T80/T80_MCode:673
  assign n14555 = n14552 | n14554;
  // upstream/rtl/T80/T80_MCode:673
  assign n14557 = ir == 8'b10011011;
  // upstream/rtl/T80/T80_MCode:673
  assign n14558 = n14555 | n14557;
  // upstream/rtl/T80/T80_MCode:673
  assign n14560 = ir == 8'b10011100;
  // upstream/rtl/T80/T80_MCode:673
  assign n14561 = n14558 | n14560;
  // upstream/rtl/T80/T80_MCode:673
  assign n14563 = ir == 8'b10011101;
  // upstream/rtl/T80/T80_MCode:673
  assign n14564 = n14561 | n14563;
  // upstream/rtl/T80/T80_MCode:673
  assign n14566 = ir == 8'b10011111;
  // upstream/rtl/T80/T80_MCode:673
  assign n14567 = n14564 | n14566;
  // upstream/rtl/T80/T80_MCode:674
  assign n14569 = ir == 8'b10100000;
  // upstream/rtl/T80/T80_MCode:674
  assign n14570 = n14567 | n14569;
  // upstream/rtl/T80/T80_MCode:674
  assign n14572 = ir == 8'b10100001;
  // upstream/rtl/T80/T80_MCode:674
  assign n14573 = n14570 | n14572;
  // upstream/rtl/T80/T80_MCode:674
  assign n14575 = ir == 8'b10100010;
  // upstream/rtl/T80/T80_MCode:674
  assign n14576 = n14573 | n14575;
  // upstream/rtl/T80/T80_MCode:674
  assign n14578 = ir == 8'b10100011;
  // upstream/rtl/T80/T80_MCode:674
  assign n14579 = n14576 | n14578;
  // upstream/rtl/T80/T80_MCode:674
  assign n14581 = ir == 8'b10100100;
  // upstream/rtl/T80/T80_MCode:674
  assign n14582 = n14579 | n14581;
  // upstream/rtl/T80/T80_MCode:674
  assign n14584 = ir == 8'b10100101;
  // upstream/rtl/T80/T80_MCode:674
  assign n14585 = n14582 | n14584;
  // upstream/rtl/T80/T80_MCode:674
  assign n14587 = ir == 8'b10100111;
  // upstream/rtl/T80/T80_MCode:674
  assign n14588 = n14585 | n14587;
  // upstream/rtl/T80/T80_MCode:675
  assign n14590 = ir == 8'b10101000;
  // upstream/rtl/T80/T80_MCode:675
  assign n14591 = n14588 | n14590;
  // upstream/rtl/T80/T80_MCode:675
  assign n14593 = ir == 8'b10101001;
  // upstream/rtl/T80/T80_MCode:675
  assign n14594 = n14591 | n14593;
  // upstream/rtl/T80/T80_MCode:675
  assign n14596 = ir == 8'b10101010;
  // upstream/rtl/T80/T80_MCode:675
  assign n14597 = n14594 | n14596;
  // upstream/rtl/T80/T80_MCode:675
  assign n14599 = ir == 8'b10101011;
  // upstream/rtl/T80/T80_MCode:675
  assign n14600 = n14597 | n14599;
  // upstream/rtl/T80/T80_MCode:675
  assign n14602 = ir == 8'b10101100;
  // upstream/rtl/T80/T80_MCode:675
  assign n14603 = n14600 | n14602;
  // upstream/rtl/T80/T80_MCode:675
  assign n14605 = ir == 8'b10101101;
  // upstream/rtl/T80/T80_MCode:675
  assign n14606 = n14603 | n14605;
  // upstream/rtl/T80/T80_MCode:675
  assign n14608 = ir == 8'b10101111;
  // upstream/rtl/T80/T80_MCode:675
  assign n14609 = n14606 | n14608;
  // upstream/rtl/T80/T80_MCode:676
  assign n14611 = ir == 8'b10110000;
  // upstream/rtl/T80/T80_MCode:676
  assign n14612 = n14609 | n14611;
  // upstream/rtl/T80/T80_MCode:676
  assign n14614 = ir == 8'b10110001;
  // upstream/rtl/T80/T80_MCode:676
  assign n14615 = n14612 | n14614;
  // upstream/rtl/T80/T80_MCode:676
  assign n14617 = ir == 8'b10110010;
  // upstream/rtl/T80/T80_MCode:676
  assign n14618 = n14615 | n14617;
  // upstream/rtl/T80/T80_MCode:676
  assign n14620 = ir == 8'b10110011;
  // upstream/rtl/T80/T80_MCode:676
  assign n14621 = n14618 | n14620;
  // upstream/rtl/T80/T80_MCode:676
  assign n14623 = ir == 8'b10110100;
  // upstream/rtl/T80/T80_MCode:676
  assign n14624 = n14621 | n14623;
  // upstream/rtl/T80/T80_MCode:676
  assign n14626 = ir == 8'b10110101;
  // upstream/rtl/T80/T80_MCode:676
  assign n14627 = n14624 | n14626;
  // upstream/rtl/T80/T80_MCode:676
  assign n14629 = ir == 8'b10110111;
  // upstream/rtl/T80/T80_MCode:676
  assign n14630 = n14627 | n14629;
  // upstream/rtl/T80/T80_MCode:677
  assign n14632 = ir == 8'b10111000;
  // upstream/rtl/T80/T80_MCode:677
  assign n14633 = n14630 | n14632;
  // upstream/rtl/T80/T80_MCode:677
  assign n14635 = ir == 8'b10111001;
  // upstream/rtl/T80/T80_MCode:677
  assign n14636 = n14633 | n14635;
  // upstream/rtl/T80/T80_MCode:677
  assign n14638 = ir == 8'b10111010;
  // upstream/rtl/T80/T80_MCode:677
  assign n14639 = n14636 | n14638;
  // upstream/rtl/T80/T80_MCode:677
  assign n14641 = ir == 8'b10111011;
  // upstream/rtl/T80/T80_MCode:677
  assign n14642 = n14639 | n14641;
  // upstream/rtl/T80/T80_MCode:677
  assign n14644 = ir == 8'b10111100;
  // upstream/rtl/T80/T80_MCode:677
  assign n14645 = n14642 | n14644;
  // upstream/rtl/T80/T80_MCode:677
  assign n14647 = ir == 8'b10111101;
  // upstream/rtl/T80/T80_MCode:677
  assign n14648 = n14645 | n14647;
  // upstream/rtl/T80/T80_MCode:677
  assign n14650 = ir == 8'b10111111;
  // upstream/rtl/T80/T80_MCode:677
  assign n14651 = n14648 | n14650;
  // upstream/rtl/T80/T80_MCode:700
  assign n14652 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:701
  assign n14654 = n14652 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:703
  assign n14657 = n14652 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:700
  assign n14658 = {n14657, n14654};
  // upstream/rtl/T80/T80_MCode:700
  always @*
    case (n14658)
      2'b10: n14661 = 1'b1;
      2'b01: n14661 = 1'b0;
      default: n14661 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:700
  always @*
    case (n14658)
      2'b10: n14663 = 3'b111;
      2'b01: n14663 = 3'b000;
      default: n14663 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:700
  always @*
    case (n14658)
      2'b10: n14665 = n13804;
      2'b01: n14665 = 3'b000;
      default: n14665 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:700
  always @*
    case (n14658)
      2'b10: n14668 = 1'b1;
      2'b01: n14668 = 1'b0;
      default: n14668 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:700
  always @*
    case (n14658)
      2'b10: n14671 = 3'b111;
      2'b01: n14671 = 3'b010;
      default: n14671 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:690
  assign n14673 = ir == 8'b10000110;
  // upstream/rtl/T80/T80_MCode:690
  assign n14675 = ir == 8'b10001110;
  // upstream/rtl/T80/T80_MCode:690
  assign n14676 = n14673 | n14675;
  // upstream/rtl/T80/T80_MCode:690
  assign n14678 = ir == 8'b10010110;
  // upstream/rtl/T80/T80_MCode:690
  assign n14679 = n14676 | n14678;
  // upstream/rtl/T80/T80_MCode:690
  assign n14681 = ir == 8'b10011110;
  // upstream/rtl/T80/T80_MCode:690
  assign n14682 = n14679 | n14681;
  // upstream/rtl/T80/T80_MCode:690
  assign n14684 = ir == 8'b10100110;
  // upstream/rtl/T80/T80_MCode:690
  assign n14685 = n14682 | n14684;
  // upstream/rtl/T80/T80_MCode:690
  assign n14687 = ir == 8'b10101110;
  // upstream/rtl/T80/T80_MCode:690
  assign n14688 = n14685 | n14687;
  // upstream/rtl/T80/T80_MCode:690
  assign n14690 = ir == 8'b10110110;
  // upstream/rtl/T80/T80_MCode:690
  assign n14691 = n14688 | n14690;
  // upstream/rtl/T80/T80_MCode:690
  assign n14693 = ir == 8'b10111110;
  // upstream/rtl/T80/T80_MCode:690
  assign n14694 = n14691 | n14693;
  // upstream/rtl/T80/T80_MCode:720
  assign n14696 = mcycle == 3'b010;
  // upstream/rtl/T80/T80_MCode:720
  assign n14700 = n14696 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:720
  assign n14703 = n14696 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:720
  assign n14705 = n14696 ? 3'b111 : 3'b000;
  // upstream/rtl/T80/T80_MCode:720
  assign n14707 = n14696 ? n13804 : 3'b000;
  // upstream/rtl/T80/T80_MCode:720
  assign n14710 = n14696 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:710
  assign n14712 = ir == 8'b11000110;
  // upstream/rtl/T80/T80_MCode:710
  assign n14714 = ir == 8'b11001110;
  // upstream/rtl/T80/T80_MCode:710
  assign n14715 = n14712 | n14714;
  // upstream/rtl/T80/T80_MCode:710
  assign n14717 = ir == 8'b11010110;
  // upstream/rtl/T80/T80_MCode:710
  assign n14718 = n14715 | n14717;
  // upstream/rtl/T80/T80_MCode:710
  assign n14720 = ir == 8'b11011110;
  // upstream/rtl/T80/T80_MCode:710
  assign n14721 = n14718 | n14720;
  // upstream/rtl/T80/T80_MCode:710
  assign n14723 = ir == 8'b11100110;
  // upstream/rtl/T80/T80_MCode:710
  assign n14724 = n14721 | n14723;
  // upstream/rtl/T80/T80_MCode:710
  assign n14726 = ir == 8'b11101110;
  // upstream/rtl/T80/T80_MCode:710
  assign n14727 = n14724 | n14726;
  // upstream/rtl/T80/T80_MCode:710
  assign n14729 = ir == 8'b11110110;
  // upstream/rtl/T80/T80_MCode:710
  assign n14730 = n14727 | n14729;
  // upstream/rtl/T80/T80_MCode:710
  assign n14732 = ir == 8'b11111110;
  // upstream/rtl/T80/T80_MCode:710
  assign n14733 = n14730 | n14732;
  // upstream/rtl/T80/T80_MCode:727
  assign n14735 = ir == 8'b00000100;
  // upstream/rtl/T80/T80_MCode:727
  assign n14737 = ir == 8'b00001100;
  // upstream/rtl/T80/T80_MCode:727
  assign n14738 = n14735 | n14737;
  // upstream/rtl/T80/T80_MCode:727
  assign n14740 = ir == 8'b00010100;
  // upstream/rtl/T80/T80_MCode:727
  assign n14741 = n14738 | n14740;
  // upstream/rtl/T80/T80_MCode:727
  assign n14743 = ir == 8'b00011100;
  // upstream/rtl/T80/T80_MCode:727
  assign n14744 = n14741 | n14743;
  // upstream/rtl/T80/T80_MCode:727
  assign n14746 = ir == 8'b00100100;
  // upstream/rtl/T80/T80_MCode:727
  assign n14747 = n14744 | n14746;
  // upstream/rtl/T80/T80_MCode:727
  assign n14749 = ir == 8'b00101100;
  // upstream/rtl/T80/T80_MCode:727
  assign n14750 = n14747 | n14749;
  // upstream/rtl/T80/T80_MCode:727
  assign n14752 = ir == 8'b00111100;
  // upstream/rtl/T80/T80_MCode:727
  assign n14753 = n14750 | n14752;
  // upstream/rtl/T80/T80_MCode:738
  assign n14754 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:739
  assign n14756 = n14754 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:741
  assign n14758 = n14754 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:750
  assign n14760 = n14754 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:738
  assign n14761 = {n14760, n14758, n14756};
  // upstream/rtl/T80/T80_MCode:738
  always @*
    case (n14761)
      3'b100: n14763 = n13810;
      3'b010: n14763 = 3'b100;
      3'b001: n14763 = n13810;
      default: n14763 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:738
  always @*
    case (n14761)
      3'b100: n14766 = 1'b0;
      3'b010: n14766 = 1'b1;
      3'b001: n14766 = 1'b0;
      default: n14766 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:738
  always @*
    case (n14761)
      3'b100: n14768 = 3'b000;
      3'b010: n14768 = n13803;
      3'b001: n14768 = 3'b000;
      default: n14768 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:738
  always @*
    case (n14761)
      3'b100: n14771 = 4'b0000;
      3'b010: n14771 = 4'b1010;
      3'b001: n14771 = 4'b0000;
      default: n14771 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:738
  always @*
    case (n14761)
      3'b100: n14773 = n13813;
      3'b010: n14773 = 4'b0000;
      3'b001: n14773 = n13813;
      default: n14773 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:738
  always @*
    case (n14761)
      3'b100: n14776 = 1'b0;
      3'b010: n14776 = 1'b1;
      3'b001: n14776 = 1'b0;
      default: n14776 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:738
  always @*
    case (n14761)
      3'b100: n14779 = 1'b0;
      3'b010: n14779 = 1'b1;
      3'b001: n14779 = 1'b0;
      default: n14779 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:738
  always @*
    case (n14761)
      3'b100: n14783 = 3'b111;
      3'b010: n14783 = 3'b010;
      3'b001: n14783 = 3'b010;
      default: n14783 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:738
  always @*
    case (n14761)
      3'b100: n14786 = 1'b1;
      3'b010: n14786 = 1'b0;
      3'b001: n14786 = 1'b0;
      default: n14786 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:735
  assign n14788 = ir == 8'b00110100;
  // upstream/rtl/T80/T80_MCode:754
  assign n14790 = ir == 8'b00000101;
  // upstream/rtl/T80/T80_MCode:754
  assign n14792 = ir == 8'b00001101;
  // upstream/rtl/T80/T80_MCode:754
  assign n14793 = n14790 | n14792;
  // upstream/rtl/T80/T80_MCode:754
  assign n14795 = ir == 8'b00010101;
  // upstream/rtl/T80/T80_MCode:754
  assign n14796 = n14793 | n14795;
  // upstream/rtl/T80/T80_MCode:754
  assign n14798 = ir == 8'b00011101;
  // upstream/rtl/T80/T80_MCode:754
  assign n14799 = n14796 | n14798;
  // upstream/rtl/T80/T80_MCode:754
  assign n14801 = ir == 8'b00100101;
  // upstream/rtl/T80/T80_MCode:754
  assign n14802 = n14799 | n14801;
  // upstream/rtl/T80/T80_MCode:754
  assign n14804 = ir == 8'b00101101;
  // upstream/rtl/T80/T80_MCode:754
  assign n14805 = n14802 | n14804;
  // upstream/rtl/T80/T80_MCode:754
  assign n14807 = ir == 8'b00111101;
  // upstream/rtl/T80/T80_MCode:754
  assign n14808 = n14805 | n14807;
  // upstream/rtl/T80/T80_MCode:765
  assign n14809 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:766
  assign n14811 = n14809 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:768
  assign n14813 = n14809 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:777
  assign n14815 = n14809 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:765
  assign n14816 = {n14815, n14813, n14811};
  // upstream/rtl/T80/T80_MCode:765
  always @*
    case (n14816)
      3'b100: n14818 = n13810;
      3'b010: n14818 = 3'b100;
      3'b001: n14818 = n13810;
      default: n14818 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:765
  always @*
    case (n14816)
      3'b100: n14821 = 1'b0;
      3'b010: n14821 = 1'b1;
      3'b001: n14821 = 1'b0;
      default: n14821 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:765
  always @*
    case (n14816)
      3'b100: n14823 = 3'b000;
      3'b010: n14823 = n13803;
      3'b001: n14823 = 3'b000;
      default: n14823 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:765
  always @*
    case (n14816)
      3'b100: n14826 = 4'b0000;
      3'b010: n14826 = 4'b1010;
      3'b001: n14826 = 4'b0000;
      default: n14826 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:765
  always @*
    case (n14816)
      3'b100: n14828 = n13813;
      3'b010: n14828 = 4'b0010;
      3'b001: n14828 = n13813;
      default: n14828 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:765
  always @*
    case (n14816)
      3'b100: n14831 = 1'b0;
      3'b010: n14831 = 1'b1;
      3'b001: n14831 = 1'b0;
      default: n14831 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:765
  always @*
    case (n14816)
      3'b100: n14834 = 1'b0;
      3'b010: n14834 = 1'b1;
      3'b001: n14834 = 1'b0;
      default: n14834 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:765
  always @*
    case (n14816)
      3'b100: n14838 = 3'b111;
      3'b010: n14838 = 3'b010;
      3'b001: n14838 = 3'b010;
      default: n14838 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:765
  always @*
    case (n14816)
      3'b100: n14841 = 1'b1;
      3'b010: n14841 = 1'b0;
      3'b001: n14841 = 1'b0;
      default: n14841 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:762
  assign n14843 = ir == 8'b00110101;
  // upstream/rtl/T80/T80_MCode:783
  assign n14846 = ir == 8'b00100111;
  // upstream/rtl/T80/T80_MCode:789
  assign n14848 = ir == 8'b00101111;
  // upstream/rtl/T80/T80_MCode:792
  assign n14850 = ir == 8'b00111111;
  // upstream/rtl/T80/T80_MCode:795
  assign n14852 = ir == 8'b00110111;
  // upstream/rtl/T80/T80_MCode:802
  assign n14853 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:803
  assign n14855 = n14853 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:808
  assign n14857 = n14853 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:813
  assign n14859 = n14853 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:802
  assign n14860 = {n14859, n14857, n14855};
  // upstream/rtl/T80/T80_MCode:802
  always @*
    case (n14860)
      3'b100: n14862 = n13810;
      3'b010: n14862 = n13810;
      3'b001: n14862 = 3'b101;
      default: n14862 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:802
  always @*
    case (n14860)
      3'b100: n14866 = 4'b0000;
      3'b010: n14866 = 4'b1111;
      3'b001: n14866 = 4'b1111;
      default: n14866 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:802
  always @*
    case (n14860)
      3'b100: n14870 = 4'b0000;
      3'b010: n14870 = 4'b1100;
      3'b001: n14870 = 4'b1101;
      default: n14870 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:802
  always @*
    case (n14860)
      3'b100: n14874 = 3'b111;
      3'b010: n14874 = 3'b101;
      3'b001: n14874 = 3'b101;
      default: n14874 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:802
  always @*
    case (n14860)
      3'b100: n14878 = 1'b1;
      3'b010: n14878 = 1'b1;
      3'b001: n14878 = 1'b0;
      default: n14878 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:820
  assign n14879 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:821
  assign n14881 = n14879 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:827
  assign n14883 = n14879 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:833
  assign n14885 = n14879 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:836
  assign n14887 = n14879 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:839
  assign n14889 = n14879 == 31'b0000000000000000000000000000101;
  // upstream/rtl/T80/T80_MCode:820
  assign n14890 = {n14889, n14887, n14885, n14883, n14881};
  // upstream/rtl/T80/T80_MCode:820
  always @*
    case (n14890)
      5'b10000: n14892 = n13810;
      5'b01000: n14892 = n13810;
      5'b00100: n14892 = n13810;
      5'b00010: n14892 = n13810;
      5'b00001: n14892 = 3'b101;
      default: n14892 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:820
  always @*
    case (n14890)
      5'b10000: n14895 = 1'b0;
      5'b01000: n14895 = 1'b1;
      5'b00100: n14895 = 1'b0;
      5'b00010: n14895 = 1'b0;
      5'b00001: n14895 = 1'b0;
      default: n14895 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:820
  always @*
    case (n14890)
      5'b10000: n14899 = 4'b0000;
      5'b01000: n14899 = 4'b0000;
      5'b00100: n14899 = 4'b0000;
      5'b00010: n14899 = 4'b1111;
      5'b00001: n14899 = 4'b1111;
      default: n14899 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:820
  always @*
    case (n14890)
      5'b10000: n14903 = 4'b0000;
      5'b01000: n14903 = 4'b0000;
      5'b00100: n14903 = 4'b0000;
      5'b00010: n14903 = 4'b1100;
      5'b00001: n14903 = 4'b1101;
      default: n14903 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:820
  always @*
    case (n14890)
      5'b10000: n14907 = 3'b111;
      5'b01000: n14907 = 3'b111;
      5'b00100: n14907 = 3'b111;
      5'b00010: n14907 = 3'b101;
      5'b00001: n14907 = 3'b101;
      default: n14907 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:820
  always @*
    case (n14890)
      5'b10000: n14910 = 1'b1;
      5'b01000: n14910 = 1'b0;
      5'b00100: n14910 = 1'b0;
      5'b00010: n14910 = 1'b0;
      5'b00001: n14910 = 1'b0;
      default: n14910 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:820
  always @*
    case (n14890)
      5'b10000: n14914 = 1'b0;
      5'b01000: n14914 = 1'b1;
      5'b00100: n14914 = 1'b0;
      5'b00010: n14914 = 1'b0;
      5'b00001: n14914 = 1'b1;
      default: n14914 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:820
  always @*
    case (n14890)
      5'b10000: n14918 = 1'b0;
      5'b01000: n14918 = 1'b0;
      5'b00100: n14918 = 1'b1;
      5'b00010: n14918 = 1'b1;
      5'b00001: n14918 = 1'b0;
      default: n14918 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:817
  assign n14921 = intcycle ? 3'b101 : 3'b001;
  // upstream/rtl/T80/T80_MCode:817
  assign n14922 = intcycle ? n14892 : n13810;
  // upstream/rtl/T80/T80_MCode:817
  assign n14924 = intcycle ? n14895 : 1'b0;
  // upstream/rtl/T80/T80_MCode:817
  assign n14926 = intcycle ? n14899 : 4'b0000;
  // upstream/rtl/T80/T80_MCode:817
  assign n14928 = intcycle ? n14903 : 4'b0000;
  // upstream/rtl/T80/T80_MCode:817
  assign n14930 = intcycle ? n14907 : 3'b111;
  // upstream/rtl/T80/T80_MCode:817
  assign n14932 = intcycle ? n14910 : 1'b0;
  // upstream/rtl/T80/T80_MCode:817
  assign n14934 = intcycle ? n14914 : 1'b0;
  // upstream/rtl/T80/T80_MCode:817
  assign n14936 = intcycle ? n14918 : 1'b0;
  // upstream/rtl/T80/T80_MCode:799
  assign n14938 = nmicycle ? 3'b011 : n14921;
  // upstream/rtl/T80/T80_MCode:799
  assign n14939 = nmicycle ? n14862 : n14922;
  // upstream/rtl/T80/T80_MCode:799
  assign n14941 = nmicycle ? 1'b0 : n14924;
  // upstream/rtl/T80/T80_MCode:799
  assign n14942 = nmicycle ? n14866 : n14926;
  // upstream/rtl/T80/T80_MCode:799
  assign n14943 = nmicycle ? n14870 : n14928;
  // upstream/rtl/T80/T80_MCode:799
  assign n14944 = nmicycle ? n14874 : n14930;
  // upstream/rtl/T80/T80_MCode:799
  assign n14946 = nmicycle ? 1'b0 : n14932;
  // upstream/rtl/T80/T80_MCode:799
  assign n14948 = nmicycle ? 1'b0 : n14934;
  // upstream/rtl/T80/T80_MCode:799
  assign n14949 = nmicycle ? n14878 : n14936;
  // upstream/rtl/T80/T80_MCode:798
  assign n14951 = ir == 8'b00000000;
  // upstream/rtl/T80/T80_MCode:846
  assign n14953 = ir == 8'b01110110;
  // upstream/rtl/T80/T80_MCode:849
  assign n14955 = ir == 8'b11110011;
  // upstream/rtl/T80/T80_MCode:852
  assign n14957 = ir == 8'b11111011;
  // upstream/rtl/T80/T80_MCode:860
  assign n14958 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:867
  assign n14960 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:867
  assign n14961 = {29'b0, n14960};  // uext
  // upstream/rtl/T80/T80_MCode:869
  assign n14962 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:868
  assign n14965 = n14961 == 31'b0000000000000000000000000000000;
  // upstream/rtl/T80/T80_MCode:868
  assign n14967 = n14961 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:868
  assign n14968 = n14965 | n14967;
  // upstream/rtl/T80/T80_MCode:868
  assign n14970 = n14961 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:868
  assign n14971 = n14968 | n14970;
  // upstream/rtl/T80/T80_MCode:867
  always @*
    case (n14971)
      1'b1: n14973 = 1'b1;
      default: n14973 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:867
  always @*
    case (n14971)
      1'b1: n14975 = n14962;
      default: n14975 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:867
  always @*
    case (n14971)
      1'b1: n14978 = 1'b0;
      default: n14978 = 1'b1;
    endcase
  // upstream/rtl/T80/T80_MCode:861
  assign n14980 = n14958 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:883
  assign n14982 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:883
  assign n14983 = {29'b0, n14982};  // uext
  // upstream/rtl/T80/T80_MCode:885
  assign n14984 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:884
  assign n14986 = n14983 == 31'b0000000000000000000000000000000;
  // upstream/rtl/T80/T80_MCode:884
  assign n14988 = n14983 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:884
  assign n14989 = n14986 | n14988;
  // upstream/rtl/T80/T80_MCode:884
  assign n14991 = n14983 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:884
  assign n14992 = n14989 | n14991;
  // upstream/rtl/T80/T80_MCode:883
  always @*
    case (n14992)
      1'b1: n14995 = 1'b0;
      default: n14995 = 1'b1;
    endcase
  // upstream/rtl/T80/T80_MCode:883
  always @*
    case (n14992)
      1'b1: n14997 = n14984;
      default: n14997 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:883
  always @*
    case (n14992)
      1'b1: n15000 = 1'b0;
      default: n15000 = 1'b1;
    endcase
  // upstream/rtl/T80/T80_MCode:877
  assign n15002 = n14958 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:860
  assign n15003 = {n15002, n14980};
  // upstream/rtl/T80/T80_MCode:860
  always @*
    case (n15003)
      2'b10: n15005 = n13810;
      2'b01: n15005 = 3'b100;
      default: n15005 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:860
  always @*
    case (n15003)
      2'b10: n15009 = 1'b1;
      2'b01: n15009 = 1'b1;
      default: n15009 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:860
  always @*
    case (n15003)
      2'b10: n15011 = 3'b100;
      2'b01: n15011 = 3'b101;
      default: n15011 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:860
  always @*
    case (n15003)
      2'b10: n15013 = n14995;
      2'b01: n15013 = n14973;
      default: n15013 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:860
  always @*
    case (n15003)
      2'b10: n15015 = n14997;
      2'b01: n15015 = n14975;
      default: n15015 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:860
  always @*
    case (n15003)
      2'b10: n15017 = n15000;
      2'b01: n15017 = n14978;
      default: n15017 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:860
  always @*
    case (n15003)
      2'b10: n15020 = 4'b0001;
      2'b01: n15020 = 4'b0000;
      default: n15020 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:860
  always @*
    case (n15003)
      2'b10: n15024 = 1'b1;
      2'b01: n15024 = 1'b1;
      default: n15024 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:860
  always @*
    case (n15003)
      2'b10: n15028 = 1'b1;
      2'b01: n15028 = 1'b1;
      default: n15028 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:860
  always @*
    case (n15003)
      2'b10: n15031 = 2'b00;
      2'b01: n15031 = 2'b11;
      default: n15031 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:860
  always @*
    case (n15003)
      2'b10: n15035 = 1'b1;
      2'b01: n15035 = 1'b1;
      default: n15035 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:857
  assign n15037 = ir == 8'b00001001;
  // upstream/rtl/T80/T80_MCode:857
  assign n15039 = ir == 8'b00011001;
  // upstream/rtl/T80/T80_MCode:857
  assign n15040 = n15037 | n15039;
  // upstream/rtl/T80/T80_MCode:857
  assign n15042 = ir == 8'b00101001;
  // upstream/rtl/T80/T80_MCode:857
  assign n15043 = n15040 | n15042;
  // upstream/rtl/T80/T80_MCode:857
  assign n15045 = ir == 8'b00111001;
  // upstream/rtl/T80/T80_MCode:857
  assign n15046 = n15043 | n15045;
  // upstream/rtl/T80/T80_MCode:892
  assign n15049 = ir == 8'b00000011;
  // upstream/rtl/T80/T80_MCode:892
  assign n15051 = ir == 8'b00010011;
  // upstream/rtl/T80/T80_MCode:892
  assign n15052 = n15049 | n15051;
  // upstream/rtl/T80/T80_MCode:892
  assign n15054 = ir == 8'b00100011;
  // upstream/rtl/T80/T80_MCode:892
  assign n15055 = n15052 | n15054;
  // upstream/rtl/T80/T80_MCode:892
  assign n15057 = ir == 8'b00110011;
  // upstream/rtl/T80/T80_MCode:892
  assign n15058 = n15055 | n15057;
  // upstream/rtl/T80/T80_MCode:897
  assign n15061 = ir == 8'b00001011;
  // upstream/rtl/T80/T80_MCode:897
  assign n15063 = ir == 8'b00011011;
  // upstream/rtl/T80/T80_MCode:897
  assign n15064 = n15061 | n15063;
  // upstream/rtl/T80/T80_MCode:897
  assign n15066 = ir == 8'b00101011;
  // upstream/rtl/T80/T80_MCode:897
  assign n15067 = n15064 | n15066;
  // upstream/rtl/T80/T80_MCode:897
  assign n15069 = ir == 8'b00111011;
  // upstream/rtl/T80/T80_MCode:897
  assign n15070 = n15067 | n15069;
  // upstream/rtl/T80/T80_MCode:904
  assign n15073 = ir == 8'b00000111;
  // upstream/rtl/T80/T80_MCode:906
  assign n15075 = ir == 8'b00010111;
  // upstream/rtl/T80/T80_MCode:906
  assign n15076 = n15073 | n15075;
  // upstream/rtl/T80/T80_MCode:908
  assign n15078 = ir == 8'b00001111;
  // upstream/rtl/T80/T80_MCode:908
  assign n15079 = n15076 | n15078;
  // upstream/rtl/T80/T80_MCode:910
  assign n15081 = ir == 8'b00011111;
  // upstream/rtl/T80/T80_MCode:910
  assign n15082 = n15079 | n15081;
  // upstream/rtl/T80/T80_MCode:921
  assign n15083 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:922
  assign n15085 = n15083 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:925
  assign n15087 = n15083 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:921
  assign n15088 = {n15087, n15085};
  // upstream/rtl/T80/T80_MCode:921
  always @*
    case (n15088)
      2'b10: n15092 = 1'b1;
      2'b01: n15092 = 1'b1;
      default: n15092 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:921
  always @*
    case (n15088)
      2'b10: n15095 = 1'b1;
      2'b01: n15095 = 1'b0;
      default: n15095 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:921
  always @*
    case (n15088)
      2'b10: n15098 = 1'b0;
      2'b01: n15098 = 1'b1;
      default: n15098 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:921
  always @*
    case (n15088)
      2'b10: n15101 = 1'b1;
      2'b01: n15101 = 1'b0;
      default: n15101 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:918
  assign n15103 = ir == 8'b11000011;
  // upstream/rtl/T80/T80_MCode:990
  assign n15105 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:991
  assign n15107 = n15105 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:997
  assign n15109 = ir[5:3]; // extract
  // upstream/rtl/T80/T80_MCode:178
  assign n15114 = f[6]; // extract
  // upstream/rtl/T80/T80_MCode:178
  assign n15115 = ~n15114;
  // upstream/rtl/T80/T80_MCode:178
  assign n15117 = n15109 == 3'b000;
  // upstream/rtl/T80/T80_MCode:179
  assign n15118 = f[6]; // extract
  // upstream/rtl/T80/T80_MCode:179
  assign n15120 = n15109 == 3'b001;
  // upstream/rtl/T80/T80_MCode:180
  assign n15121 = f[0]; // extract
  // upstream/rtl/T80/T80_MCode:180
  assign n15122 = ~n15121;
  // upstream/rtl/T80/T80_MCode:180
  assign n15124 = n15109 == 3'b010;
  // upstream/rtl/T80/T80_MCode:181
  assign n15125 = f[0]; // extract
  // upstream/rtl/T80/T80_MCode:181
  assign n15127 = n15109 == 3'b011;
  // upstream/rtl/T80/T80_MCode:182
  assign n15128 = f[2]; // extract
  // upstream/rtl/T80/T80_MCode:182
  assign n15129 = ~n15128;
  // upstream/rtl/T80/T80_MCode:182
  assign n15131 = n15109 == 3'b100;
  // upstream/rtl/T80/T80_MCode:183
  assign n15132 = f[2]; // extract
  // upstream/rtl/T80/T80_MCode:183
  assign n15134 = n15109 == 3'b101;
  // upstream/rtl/T80/T80_MCode:184
  assign n15135 = f[7]; // extract
  // upstream/rtl/T80/T80_MCode:184
  assign n15136 = ~n15135;
  // upstream/rtl/T80/T80_MCode:184
  assign n15138 = n15109 == 3'b110;
  // upstream/rtl/T80/T80_MCode:185
  assign n15139 = f[7]; // extract
  // upstream/rtl/T80/T80_MCode:185
  assign n15141 = n15109 == 3'b111;
  // upstream/rtl/T80/T80_MCode:177
  assign n15142 = {n15141, n15138, n15134, n15131, n15127, n15124, n15120, n15117};
  // upstream/rtl/T80/T80_MCode:177
  always @*
    case (n15142)
      8'b10000000: n15144 = n15139;
      8'b01000000: n15144 = n15136;
      8'b00100000: n15144 = n15132;
      8'b00010000: n15144 = n15129;
      8'b00001000: n15144 = n15125;
      8'b00000100: n15144 = n15122;
      8'b00000010: n15144 = n15118;
      8'b00000001: n15144 = n15115;
      default: n15144 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:997
  assign n15147 = n15144 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:994
  assign n15149 = n15105 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:990
  assign n15150 = {n15149, n15107};
  // upstream/rtl/T80/T80_MCode:990
  always @*
    case (n15150)
      2'b10: n15154 = 1'b1;
      2'b01: n15154 = 1'b1;
      default: n15154 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:990
  always @*
    case (n15150)
      2'b10: n15156 = n15147;
      2'b01: n15156 = 1'b0;
      default: n15156 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:990
  always @*
    case (n15150)
      2'b10: n15159 = 1'b0;
      2'b01: n15159 = 1'b1;
      default: n15159 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:990
  always @*
    case (n15150)
      2'b10: n15162 = 1'b1;
      2'b01: n15162 = 1'b0;
      default: n15162 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:931
  assign n15164 = ir == 8'b11000010;
  // upstream/rtl/T80/T80_MCode:931
  assign n15166 = ir == 8'b11001010;
  // upstream/rtl/T80/T80_MCode:931
  assign n15167 = n15164 | n15166;
  // upstream/rtl/T80/T80_MCode:931
  assign n15169 = ir == 8'b11010010;
  // upstream/rtl/T80/T80_MCode:931
  assign n15170 = n15167 | n15169;
  // upstream/rtl/T80/T80_MCode:931
  assign n15172 = ir == 8'b11011010;
  // upstream/rtl/T80/T80_MCode:931
  assign n15173 = n15170 | n15172;
  // upstream/rtl/T80/T80_MCode:931
  assign n15175 = ir == 8'b11100010;
  // upstream/rtl/T80/T80_MCode:931
  assign n15176 = n15173 | n15175;
  // upstream/rtl/T80/T80_MCode:931
  assign n15178 = ir == 8'b11101010;
  // upstream/rtl/T80/T80_MCode:931
  assign n15179 = n15176 | n15178;
  // upstream/rtl/T80/T80_MCode:931
  assign n15181 = ir == 8'b11110010;
  // upstream/rtl/T80/T80_MCode:931
  assign n15182 = n15179 | n15181;
  // upstream/rtl/T80/T80_MCode:931
  assign n15184 = ir == 8'b11111010;
  // upstream/rtl/T80/T80_MCode:931
  assign n15185 = n15182 | n15184;
  // upstream/rtl/T80/T80_MCode:1007
  assign n15186 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1008
  assign n15188 = n15186 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1010
  assign n15190 = n15186 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1007
  assign n15191 = {n15190, n15188};
  // upstream/rtl/T80/T80_MCode:1007
  always @*
    case (n15191)
      2'b10: n15193 = 3'b101;
      2'b01: n15193 = n13810;
      default: n15193 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1007
  always @*
    case (n15191)
      2'b10: n15196 = 1'b0;
      2'b01: n15196 = 1'b1;
      default: n15196 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1007
  always @*
    case (n15191)
      2'b10: n15199 = 1'b1;
      2'b01: n15199 = 1'b0;
      default: n15199 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1007
  always @*
    case (n15191)
      2'b10: n15202 = 1'b1;
      2'b01: n15202 = 1'b0;
      default: n15202 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1003
  assign n15204 = ir == 8'b00011000;
  // upstream/rtl/T80/T80_MCode:1021
  assign n15205 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1024
  assign n15206 = f[0]; // extract
  // upstream/rtl/T80/T80_MCode:1024
  assign n15207 = ~n15206;
  // upstream/rtl/T80/T80_MCode:1024
  assign n15210 = n15207 ? 3'b010 : 3'b011;
  // upstream/rtl/T80/T80_MCode:1022
  assign n15212 = n15205 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1027
  assign n15214 = n15205 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1021
  assign n15215 = {n15214, n15212};
  // upstream/rtl/T80/T80_MCode:1021
  always @*
    case (n15215)
      2'b10: n15217 = 3'b011;
      2'b01: n15217 = n15210;
      default: n15217 = 3'b011;
    endcase
  // upstream/rtl/T80/T80_MCode:1021
  always @*
    case (n15215)
      2'b10: n15220 = 3'b101;
      2'b01: n15220 = n13810;
      default: n15220 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1021
  always @*
    case (n15215)
      2'b10: n15223 = 1'b0;
      2'b01: n15223 = 1'b1;
      default: n15223 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1021
  always @*
    case (n15215)
      2'b10: n15226 = 1'b1;
      2'b01: n15226 = 1'b0;
      default: n15226 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1021
  always @*
    case (n15215)
      2'b10: n15229 = 1'b1;
      2'b01: n15229 = 1'b0;
      default: n15229 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1017
  assign n15231 = ir == 8'b00111000;
  // upstream/rtl/T80/T80_MCode:1038
  assign n15232 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1041
  assign n15233 = f[0]; // extract
  // upstream/rtl/T80/T80_MCode:1041
  assign n15236 = n15233 ? 3'b010 : 3'b011;
  // upstream/rtl/T80/T80_MCode:1039
  assign n15238 = n15232 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1044
  assign n15240 = n15232 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1038
  assign n15241 = {n15240, n15238};
  // upstream/rtl/T80/T80_MCode:1038
  always @*
    case (n15241)
      2'b10: n15243 = 3'b011;
      2'b01: n15243 = n15236;
      default: n15243 = 3'b011;
    endcase
  // upstream/rtl/T80/T80_MCode:1038
  always @*
    case (n15241)
      2'b10: n15246 = 3'b101;
      2'b01: n15246 = n13810;
      default: n15246 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1038
  always @*
    case (n15241)
      2'b10: n15249 = 1'b0;
      2'b01: n15249 = 1'b1;
      default: n15249 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1038
  always @*
    case (n15241)
      2'b10: n15252 = 1'b1;
      2'b01: n15252 = 1'b0;
      default: n15252 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1038
  always @*
    case (n15241)
      2'b10: n15255 = 1'b1;
      2'b01: n15255 = 1'b0;
      default: n15255 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1034
  assign n15257 = ir == 8'b00110000;
  // upstream/rtl/T80/T80_MCode:1055
  assign n15258 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1058
  assign n15259 = f[6]; // extract
  // upstream/rtl/T80/T80_MCode:1058
  assign n15260 = ~n15259;
  // upstream/rtl/T80/T80_MCode:1058
  assign n15263 = n15260 ? 3'b010 : 3'b011;
  // upstream/rtl/T80/T80_MCode:1056
  assign n15265 = n15258 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1061
  assign n15267 = n15258 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1055
  assign n15268 = {n15267, n15265};
  // upstream/rtl/T80/T80_MCode:1055
  always @*
    case (n15268)
      2'b10: n15270 = 3'b011;
      2'b01: n15270 = n15263;
      default: n15270 = 3'b011;
    endcase
  // upstream/rtl/T80/T80_MCode:1055
  always @*
    case (n15268)
      2'b10: n15273 = 3'b101;
      2'b01: n15273 = n13810;
      default: n15273 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1055
  always @*
    case (n15268)
      2'b10: n15276 = 1'b0;
      2'b01: n15276 = 1'b1;
      default: n15276 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1055
  always @*
    case (n15268)
      2'b10: n15279 = 1'b1;
      2'b01: n15279 = 1'b0;
      default: n15279 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1055
  always @*
    case (n15268)
      2'b10: n15282 = 1'b1;
      2'b01: n15282 = 1'b0;
      default: n15282 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1051
  assign n15284 = ir == 8'b00101000;
  // upstream/rtl/T80/T80_MCode:1072
  assign n15285 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1075
  assign n15286 = f[6]; // extract
  // upstream/rtl/T80/T80_MCode:1075
  assign n15289 = n15286 ? 3'b010 : 3'b011;
  // upstream/rtl/T80/T80_MCode:1073
  assign n15291 = n15285 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1078
  assign n15293 = n15285 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1072
  assign n15294 = {n15293, n15291};
  // upstream/rtl/T80/T80_MCode:1072
  always @*
    case (n15294)
      2'b10: n15296 = 3'b011;
      2'b01: n15296 = n15289;
      default: n15296 = 3'b011;
    endcase
  // upstream/rtl/T80/T80_MCode:1072
  always @*
    case (n15294)
      2'b10: n15299 = 3'b101;
      2'b01: n15299 = n13810;
      default: n15299 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1072
  always @*
    case (n15294)
      2'b10: n15302 = 1'b0;
      2'b01: n15302 = 1'b1;
      default: n15302 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1072
  always @*
    case (n15294)
      2'b10: n15305 = 1'b1;
      2'b01: n15305 = 1'b0;
      default: n15305 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1072
  always @*
    case (n15294)
      2'b10: n15308 = 1'b1;
      2'b01: n15308 = 1'b0;
      default: n15308 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1068
  assign n15310 = ir == 8'b00100000;
  // upstream/rtl/T80/T80_MCode:1085
  assign n15312 = ir == 8'b11101001;
  // upstream/rtl/T80/T80_MCode:1094
  assign n15313 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1095
  assign n15316 = n15313 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1103
  assign n15318 = n15313 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1106
  assign n15320 = n15313 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1094
  assign n15321 = {n15320, n15318, n15316};
  // upstream/rtl/T80/T80_MCode:1094
  always @*
    case (n15321)
      3'b100: n15324 = 3'b101;
      3'b010: n15324 = n13810;
      3'b001: n15324 = 3'b101;
      default: n15324 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1094
  always @*
    case (n15321)
      3'b100: n15327 = 1'b0;
      3'b010: n15327 = 1'b1;
      3'b001: n15327 = 1'b0;
      default: n15327 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1094
  always @*
    case (n15321)
      3'b100: n15330 = 1'b0;
      3'b010: n15330 = 1'b0;
      3'b001: n15330 = 1'b1;
      default: n15330 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1094
  always @*
    case (n15321)
      3'b100: n15332 = 3'b000;
      3'b010: n15332 = 3'b000;
      3'b001: n15332 = 3'b000;
      default: n15332 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1094
  always @*
    case (n15321)
      3'b100: n15335 = 4'b0000;
      3'b010: n15335 = 4'b0000;
      3'b001: n15335 = 4'b1010;
      default: n15335 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1094
  always @*
    case (n15321)
      3'b100: n15337 = n13813;
      3'b010: n15337 = n13813;
      3'b001: n15337 = 4'b0010;
      default: n15337 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1094
  always @*
    case (n15321)
      3'b100: n15340 = 1'b0;
      3'b010: n15340 = 1'b0;
      3'b001: n15340 = 1'b1;
      default: n15340 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1094
  always @*
    case (n15321)
      3'b100: n15343 = 1'b1;
      3'b010: n15343 = 1'b0;
      3'b001: n15343 = 1'b0;
      default: n15343 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1094
  always @*
    case (n15321)
      3'b100: n15347 = 1'b0;
      3'b010: n15347 = 1'b1;
      3'b001: n15347 = 1'b1;
      default: n15347 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1094
  always @*
    case (n15321)
      3'b100: n15350 = 1'b1;
      3'b010: n15350 = 1'b0;
      3'b001: n15350 = 1'b0;
      default: n15350 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1088
  assign n15352 = ir == 8'b00010000;
  // upstream/rtl/T80/T80_MCode:1118
  assign n15353 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1119
  assign n15355 = n15353 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1122
  assign n15357 = n15353 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1129
  assign n15359 = n15353 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:1134
  assign n15361 = n15353 == 31'b0000000000000000000000000000101;
  // upstream/rtl/T80/T80_MCode:1118
  assign n15362 = {n15361, n15359, n15357, n15355};
  // upstream/rtl/T80/T80_MCode:1118
  always @*
    case (n15362)
      4'b1000: n15364 = n13810;
      4'b0100: n15364 = n13810;
      4'b0010: n15364 = 3'b100;
      4'b0001: n15364 = n13810;
      default: n15364 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1118
  always @*
    case (n15362)
      4'b1000: n15368 = 1'b0;
      4'b0100: n15368 = 1'b0;
      4'b0010: n15368 = 1'b1;
      4'b0001: n15368 = 1'b1;
      default: n15368 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1118
  always @*
    case (n15362)
      4'b1000: n15372 = 4'b0000;
      4'b0100: n15372 = 4'b1111;
      4'b0010: n15372 = 4'b1111;
      4'b0001: n15372 = 4'b0000;
      default: n15372 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1118
  always @*
    case (n15362)
      4'b1000: n15376 = 4'b0000;
      4'b0100: n15376 = 4'b1100;
      4'b0010: n15376 = 4'b1101;
      4'b0001: n15376 = 4'b0000;
      default: n15376 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1118
  always @*
    case (n15362)
      4'b1000: n15380 = 3'b111;
      4'b0100: n15380 = 3'b101;
      4'b0010: n15380 = 3'b101;
      4'b0001: n15380 = 3'b111;
      default: n15380 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1118
  always @*
    case (n15362)
      4'b1000: n15383 = 1'b1;
      4'b0100: n15383 = 1'b0;
      4'b0010: n15383 = 1'b0;
      4'b0001: n15383 = 1'b0;
      default: n15383 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1118
  always @*
    case (n15362)
      4'b1000: n15386 = 1'b0;
      4'b0100: n15386 = 1'b0;
      4'b0010: n15386 = 1'b0;
      4'b0001: n15386 = 1'b1;
      default: n15386 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1118
  always @*
    case (n15362)
      4'b1000: n15389 = 1'b0;
      4'b0100: n15389 = 1'b0;
      4'b0010: n15389 = 1'b1;
      4'b0001: n15389 = 1'b0;
      default: n15389 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1118
  always @*
    case (n15362)
      4'b1000: n15393 = 1'b1;
      4'b0100: n15393 = 1'b1;
      4'b0010: n15393 = 1'b0;
      4'b0001: n15393 = 1'b0;
      default: n15393 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1115
  assign n15395 = ir == 8'b11001101;
  // upstream/rtl/T80/T80_MCode:1143
  assign n15398 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1144
  assign n15400 = n15398 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1150
  assign n15402 = ir[5:3]; // extract
  // upstream/rtl/T80/T80_MCode:178
  assign n15407 = f[6]; // extract
  // upstream/rtl/T80/T80_MCode:178
  assign n15408 = ~n15407;
  // upstream/rtl/T80/T80_MCode:178
  assign n15410 = n15402 == 3'b000;
  // upstream/rtl/T80/T80_MCode:179
  assign n15411 = f[6]; // extract
  // upstream/rtl/T80/T80_MCode:179
  assign n15413 = n15402 == 3'b001;
  // upstream/rtl/T80/T80_MCode:180
  assign n15414 = f[0]; // extract
  // upstream/rtl/T80/T80_MCode:180
  assign n15415 = ~n15414;
  // upstream/rtl/T80/T80_MCode:180
  assign n15417 = n15402 == 3'b010;
  // upstream/rtl/T80/T80_MCode:181
  assign n15418 = f[0]; // extract
  // upstream/rtl/T80/T80_MCode:181
  assign n15420 = n15402 == 3'b011;
  // upstream/rtl/T80/T80_MCode:182
  assign n15421 = f[2]; // extract
  // upstream/rtl/T80/T80_MCode:182
  assign n15422 = ~n15421;
  // upstream/rtl/T80/T80_MCode:182
  assign n15424 = n15402 == 3'b100;
  // upstream/rtl/T80/T80_MCode:183
  assign n15425 = f[2]; // extract
  // upstream/rtl/T80/T80_MCode:183
  assign n15427 = n15402 == 3'b101;
  // upstream/rtl/T80/T80_MCode:184
  assign n15428 = f[7]; // extract
  // upstream/rtl/T80/T80_MCode:184
  assign n15429 = ~n15428;
  // upstream/rtl/T80/T80_MCode:184
  assign n15431 = n15402 == 3'b110;
  // upstream/rtl/T80/T80_MCode:185
  assign n15432 = f[7]; // extract
  // upstream/rtl/T80/T80_MCode:185
  assign n15434 = n15402 == 3'b111;
  // upstream/rtl/T80/T80_MCode:177
  assign n15435 = {n15434, n15431, n15427, n15424, n15420, n15417, n15413, n15410};
  // upstream/rtl/T80/T80_MCode:177
  always @*
    case (n15435)
      8'b10000000: n15437 = n15432;
      8'b01000000: n15437 = n15429;
      8'b00100000: n15437 = n15425;
      8'b00010000: n15437 = n15422;
      8'b00001000: n15437 = n15418;
      8'b00000100: n15437 = n15415;
      8'b00000010: n15437 = n15411;
      8'b00000001: n15437 = n15408;
      default: n15437 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1150
  assign n15440 = n15437 ? 3'b101 : 3'b011;
  // upstream/rtl/T80/T80_MCode:1150
  assign n15442 = n15437 ? 3'b100 : n13810;
  // upstream/rtl/T80/T80_MCode:1150
  assign n15445 = n15437 ? 4'b1111 : 4'b0000;
  // upstream/rtl/T80/T80_MCode:1150
  assign n15448 = n15437 ? 4'b1101 : 4'b0000;
  // upstream/rtl/T80/T80_MCode:1150
  assign n15451 = n15437 ? 3'b101 : 3'b111;
  // upstream/rtl/T80/T80_MCode:1147
  assign n15453 = n15398 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1158
  assign n15455 = n15398 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:1163
  assign n15457 = n15398 == 31'b0000000000000000000000000000101;
  // upstream/rtl/T80/T80_MCode:1143
  assign n15458 = {n15457, n15455, n15453, n15400};
  // upstream/rtl/T80/T80_MCode:1143
  always @*
    case (n15458)
      4'b1000: n15460 = 3'b101;
      4'b0100: n15460 = 3'b101;
      4'b0010: n15460 = n15440;
      4'b0001: n15460 = 3'b101;
      default: n15460 = 3'b101;
    endcase
  // upstream/rtl/T80/T80_MCode:1143
  always @*
    case (n15458)
      4'b1000: n15462 = n13810;
      4'b0100: n15462 = n13810;
      4'b0010: n15462 = n15442;
      4'b0001: n15462 = n13810;
      default: n15462 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1143
  always @*
    case (n15458)
      4'b1000: n15466 = 1'b0;
      4'b0100: n15466 = 1'b0;
      4'b0010: n15466 = 1'b1;
      4'b0001: n15466 = 1'b1;
      default: n15466 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1143
  always @*
    case (n15458)
      4'b1000: n15469 = 4'b0000;
      4'b0100: n15469 = 4'b1111;
      4'b0010: n15469 = n15445;
      4'b0001: n15469 = 4'b0000;
      default: n15469 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1143
  always @*
    case (n15458)
      4'b1000: n15472 = 4'b0000;
      4'b0100: n15472 = 4'b1100;
      4'b0010: n15472 = n15448;
      4'b0001: n15472 = 4'b0000;
      default: n15472 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1143
  always @*
    case (n15458)
      4'b1000: n15475 = 3'b111;
      4'b0100: n15475 = 3'b101;
      4'b0010: n15475 = n15451;
      4'b0001: n15475 = 3'b111;
      default: n15475 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1143
  always @*
    case (n15458)
      4'b1000: n15478 = 1'b1;
      4'b0100: n15478 = 1'b0;
      4'b0010: n15478 = 1'b0;
      4'b0001: n15478 = 1'b0;
      default: n15478 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1143
  always @*
    case (n15458)
      4'b1000: n15481 = 1'b0;
      4'b0100: n15481 = 1'b0;
      4'b0010: n15481 = 1'b0;
      4'b0001: n15481 = 1'b1;
      default: n15481 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1143
  always @*
    case (n15458)
      4'b1000: n15484 = 1'b0;
      4'b0100: n15484 = 1'b0;
      4'b0010: n15484 = 1'b1;
      4'b0001: n15484 = 1'b0;
      default: n15484 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1143
  always @*
    case (n15458)
      4'b1000: n15488 = 1'b1;
      4'b0100: n15488 = 1'b1;
      4'b0010: n15488 = 1'b0;
      4'b0001: n15488 = 1'b0;
      default: n15488 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1139
  assign n15490 = ir == 8'b11000100;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15492 = ir == 8'b11001100;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15493 = n15490 | n15492;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15495 = ir == 8'b11010100;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15496 = n15493 | n15495;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15498 = ir == 8'b11011100;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15499 = n15496 | n15498;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15501 = ir == 8'b11100100;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15502 = n15499 | n15501;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15504 = ir == 8'b11101100;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15505 = n15502 | n15504;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15507 = ir == 8'b11110100;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15508 = n15505 | n15507;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15510 = ir == 8'b11111100;
  // upstream/rtl/T80/T80_MCode:1139
  assign n15511 = n15508 | n15510;
  // upstream/rtl/T80/T80_MCode:1172
  assign n15512 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1173
  assign n15514 = n15512 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1176
  assign n15516 = n15512 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1180
  assign n15518 = n15512 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1172
  assign n15519 = {n15518, n15516, n15514};
  // upstream/rtl/T80/T80_MCode:1172
  always @*
    case (n15519)
      3'b100: n15523 = 4'b0111;
      3'b010: n15523 = 4'b0111;
      3'b001: n15523 = 4'b0000;
      default: n15523 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1172
  always @*
    case (n15519)
      3'b100: n15527 = 3'b111;
      3'b010: n15527 = 3'b101;
      3'b001: n15527 = 3'b101;
      default: n15527 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1172
  always @*
    case (n15519)
      3'b100: n15530 = 1'b1;
      3'b010: n15530 = 1'b0;
      3'b001: n15530 = 1'b0;
      default: n15530 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1172
  always @*
    case (n15519)
      3'b100: n15533 = 1'b0;
      3'b010: n15533 = 1'b1;
      3'b001: n15533 = 1'b0;
      default: n15533 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1169
  assign n15535 = ir == 8'b11001001;
  // upstream/rtl/T80/T80_MCode:1256
  assign n15537 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1258
  assign n15539 = ir[5:3]; // extract
  // upstream/rtl/T80/T80_MCode:178
  assign n15544 = f[6]; // extract
  // upstream/rtl/T80/T80_MCode:178
  assign n15545 = ~n15544;
  // upstream/rtl/T80/T80_MCode:178
  assign n15547 = n15539 == 3'b000;
  // upstream/rtl/T80/T80_MCode:179
  assign n15548 = f[6]; // extract
  // upstream/rtl/T80/T80_MCode:179
  assign n15550 = n15539 == 3'b001;
  // upstream/rtl/T80/T80_MCode:180
  assign n15551 = f[0]; // extract
  // upstream/rtl/T80/T80_MCode:180
  assign n15552 = ~n15551;
  // upstream/rtl/T80/T80_MCode:180
  assign n15554 = n15539 == 3'b010;
  // upstream/rtl/T80/T80_MCode:181
  assign n15555 = f[0]; // extract
  // upstream/rtl/T80/T80_MCode:181
  assign n15557 = n15539 == 3'b011;
  // upstream/rtl/T80/T80_MCode:182
  assign n15558 = f[2]; // extract
  // upstream/rtl/T80/T80_MCode:182
  assign n15559 = ~n15558;
  // upstream/rtl/T80/T80_MCode:182
  assign n15561 = n15539 == 3'b100;
  // upstream/rtl/T80/T80_MCode:183
  assign n15562 = f[2]; // extract
  // upstream/rtl/T80/T80_MCode:183
  assign n15564 = n15539 == 3'b101;
  // upstream/rtl/T80/T80_MCode:184
  assign n15565 = f[7]; // extract
  // upstream/rtl/T80/T80_MCode:184
  assign n15566 = ~n15565;
  // upstream/rtl/T80/T80_MCode:184
  assign n15568 = n15539 == 3'b110;
  // upstream/rtl/T80/T80_MCode:185
  assign n15569 = f[7]; // extract
  // upstream/rtl/T80/T80_MCode:185
  assign n15571 = n15539 == 3'b111;
  // upstream/rtl/T80/T80_MCode:177
  assign n15572 = {n15571, n15568, n15564, n15561, n15557, n15554, n15550, n15547};
  // upstream/rtl/T80/T80_MCode:177
  always @*
    case (n15572)
      8'b10000000: n15574 = n15569;
      8'b01000000: n15574 = n15566;
      8'b00100000: n15574 = n15562;
      8'b00010000: n15574 = n15559;
      8'b00001000: n15574 = n15555;
      8'b00000100: n15574 = n15552;
      8'b00000010: n15574 = n15548;
      8'b00000001: n15574 = n15545;
      default: n15574 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1258
  assign n15577 = n15574 ? 3'b011 : 3'b001;
  // upstream/rtl/T80/T80_MCode:1258
  assign n15580 = n15574 ? 3'b101 : 3'b111;
  // upstream/rtl/T80/T80_MCode:1257
  assign n15582 = n15537 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1264
  assign n15584 = n15537 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1268
  assign n15586 = n15537 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1256
  assign n15587 = {n15586, n15584, n15582};
  // upstream/rtl/T80/T80_MCode:1256
  always @*
    case (n15587)
      3'b100: n15589 = 3'b011;
      3'b010: n15589 = 3'b011;
      3'b001: n15589 = n15577;
      default: n15589 = 3'b011;
    endcase
  // upstream/rtl/T80/T80_MCode:1256
  always @*
    case (n15587)
      3'b100: n15592 = n13810;
      3'b010: n15592 = n13810;
      3'b001: n15592 = 3'b101;
      default: n15592 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1256
  always @*
    case (n15587)
      3'b100: n15596 = 4'b0111;
      3'b010: n15596 = 4'b0111;
      3'b001: n15596 = 4'b0000;
      default: n15596 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1256
  always @*
    case (n15587)
      3'b100: n15599 = 3'b111;
      3'b010: n15599 = 3'b101;
      3'b001: n15599 = n15580;
      default: n15599 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1256
  always @*
    case (n15587)
      3'b100: n15602 = 1'b1;
      3'b010: n15602 = 1'b0;
      3'b001: n15602 = 1'b0;
      default: n15602 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1256
  always @*
    case (n15587)
      3'b100: n15605 = 1'b0;
      3'b010: n15605 = 1'b1;
      3'b001: n15605 = 1'b0;
      default: n15605 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1185
  assign n15607 = ir == 8'b11000000;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15609 = ir == 8'b11001000;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15610 = n15607 | n15609;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15612 = ir == 8'b11010000;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15613 = n15610 | n15612;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15615 = ir == 8'b11011000;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15616 = n15613 | n15615;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15618 = ir == 8'b11100000;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15619 = n15616 | n15618;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15621 = ir == 8'b11101000;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15622 = n15619 | n15621;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15624 = ir == 8'b11110000;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15625 = n15622 | n15624;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15627 = ir == 8'b11111000;
  // upstream/rtl/T80/T80_MCode:1185
  assign n15628 = n15625 | n15627;
  // upstream/rtl/T80/T80_MCode:1277
  assign n15629 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1278
  assign n15631 = n15629 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1283
  assign n15633 = n15629 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1288
  assign n15635 = n15629 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1277
  assign n15636 = {n15635, n15633, n15631};
  // upstream/rtl/T80/T80_MCode:1277
  always @*
    case (n15636)
      3'b100: n15638 = n13810;
      3'b010: n15638 = n13810;
      3'b001: n15638 = 3'b101;
      default: n15638 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1277
  always @*
    case (n15636)
      3'b100: n15642 = 4'b0000;
      3'b010: n15642 = 4'b1111;
      3'b001: n15642 = 4'b1111;
      default: n15642 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1277
  always @*
    case (n15636)
      3'b100: n15646 = 4'b0000;
      3'b010: n15646 = 4'b1100;
      3'b001: n15646 = 4'b1101;
      default: n15646 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1277
  always @*
    case (n15636)
      3'b100: n15650 = 3'b111;
      3'b010: n15650 = 3'b101;
      3'b001: n15650 = 3'b101;
      default: n15650 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1277
  always @*
    case (n15636)
      3'b100: n15653 = 1'b1;
      3'b010: n15653 = 1'b0;
      3'b001: n15653 = 1'b0;
      default: n15653 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1277
  always @*
    case (n15636)
      3'b100: n15657 = 1'b1;
      3'b010: n15657 = 1'b1;
      3'b001: n15657 = 1'b0;
      default: n15657 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1274
  assign n15659 = ir == 8'b11000111;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15661 = ir == 8'b11001111;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15662 = n15659 | n15661;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15664 = ir == 8'b11010111;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15665 = n15662 | n15664;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15667 = ir == 8'b11011111;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15668 = n15665 | n15667;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15670 = ir == 8'b11100111;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15671 = n15668 | n15670;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15673 = ir == 8'b11101111;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15674 = n15671 | n15673;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15676 = ir == 8'b11110111;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15677 = n15674 | n15676;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15679 = ir == 8'b11111111;
  // upstream/rtl/T80/T80_MCode:1274
  assign n15680 = n15677 | n15679;
  // upstream/rtl/T80/T80_MCode:1299
  assign n15681 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1300
  assign n15683 = n15681 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1303
  assign n15685 = n15681 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1299
  assign n15686 = {n15685, n15683};
  // upstream/rtl/T80/T80_MCode:1299
  always @*
    case (n15686)
      2'b10: n15689 = 1'b0;
      2'b01: n15689 = 1'b1;
      default: n15689 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1299
  always @*
    case (n15686)
      2'b10: n15692 = 1'b1;
      2'b01: n15692 = 1'b0;
      default: n15692 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1299
  always @*
    case (n15686)
      2'b10: n15695 = 3'b111;
      2'b01: n15695 = 3'b100;
      default: n15695 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1299
  always @*
    case (n15686)
      2'b10: n15698 = 1'b1;
      2'b01: n15698 = 1'b0;
      default: n15698 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1295
  assign n15700 = ir == 8'b11011011;
  // upstream/rtl/T80/T80_MCode:1313
  assign n15701 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1314
  assign n15703 = n15701 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1318
  assign n15705 = n15701 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1313
  assign n15706 = {n15705, n15703};
  // upstream/rtl/T80/T80_MCode:1313
  always @*
    case (n15706)
      2'b10: n15709 = 1'b0;
      2'b01: n15709 = 1'b1;
      default: n15709 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1313
  always @*
    case (n15706)
      2'b10: n15712 = 4'b0000;
      2'b01: n15712 = 4'b0111;
      default: n15712 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1313
  always @*
    case (n15706)
      2'b10: n15715 = 3'b111;
      2'b01: n15715 = 3'b100;
      default: n15715 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1313
  always @*
    case (n15706)
      2'b10: n15718 = 1'b1;
      2'b01: n15718 = 1'b0;
      default: n15718 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1313
  always @*
    case (n15706)
      2'b10: n15721 = 1'b1;
      2'b01: n15721 = 1'b0;
      default: n15721 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1309
  assign n15723 = ir == 8'b11010011;
  // upstream/rtl/T80/T80_MCode:1331
  assign n15725 = ir == 8'b11001011;
  // upstream/rtl/T80/T80_MCode:1336
  assign n15727 = ir == 8'b11101101;
  // upstream/rtl/T80/T80_MCode:1341
  assign n15729 = ir == 8'b11011101;
  // upstream/rtl/T80/T80_MCode:1341
  assign n15731 = ir == 8'b11111101;
  // upstream/rtl/T80/T80_MCode:1341
  assign n15732 = n15729 | n15731;
  // upstream/rtl/T80/T80_MCode:265
  assign n15733 = {n15732, n15727, n15725, n15723, n15700, n15680, n15628, n15535, n15511, n15395, n15352, n15312, n15310, n15284, n15257, n15231, n15204, n15185, n15103, n15082, n15070, n15058, n15046, n14957, n14955, n14953, n14951, n14852, n14850, n14848, n14846, n14843, n14808, n14788, n14753, n14733, n14694, n14651, n14483, n14434, n14432, n14430, n14428, n14375, n14326, n14324, n14287, n14250, n14203, n14174, n14154, n14134, n14111, n14097, n14083, n14061, n14024, n13990, n13959};
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15766 = 3'b001;
      59'b01000000000000000000000000000000000000000000000000000000000: n15766 = 3'b001;
      59'b00100000000000000000000000000000000000000000000000000000000: n15766 = 3'b001;
      59'b00010000000000000000000000000000000000000000000000000000000: n15766 = 3'b011;
      59'b00001000000000000000000000000000000000000000000000000000000: n15766 = 3'b011;
      59'b00000100000000000000000000000000000000000000000000000000000: n15766 = 3'b011;
      59'b00000010000000000000000000000000000000000000000000000000000: n15766 = n15589;
      59'b00000001000000000000000000000000000000000000000000000000000: n15766 = 3'b011;
      59'b00000000100000000000000000000000000000000000000000000000000: n15766 = n15460;
      59'b00000000010000000000000000000000000000000000000000000000000: n15766 = 3'b101;
      59'b00000000001000000000000000000000000000000000000000000000000: n15766 = 3'b011;
      59'b00000000000100000000000000000000000000000000000000000000000: n15766 = 3'b001;
      59'b00000000000010000000000000000000000000000000000000000000000: n15766 = n15296;
      59'b00000000000001000000000000000000000000000000000000000000000: n15766 = n15270;
      59'b00000000000000100000000000000000000000000000000000000000000: n15766 = n15243;
      59'b00000000000000010000000000000000000000000000000000000000000: n15766 = n15217;
      59'b00000000000000001000000000000000000000000000000000000000000: n15766 = 3'b011;
      59'b00000000000000000100000000000000000000000000000000000000000: n15766 = 3'b011;
      59'b00000000000000000010000000000000000000000000000000000000000: n15766 = 3'b011;
      59'b00000000000000000001000000000000000000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000100000000000000000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000010000000000000000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000001000000000000000000000000000000000000: n15766 = 3'b011;
      59'b00000000000000000000000100000000000000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000010000000000000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000001000000000000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000100000000000000000000000000000000: n15766 = n14938;
      59'b00000000000000000000000000010000000000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000001000000000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000000100000000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000000010000000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000000001000000000000000000000000000: n15766 = 3'b011;
      59'b00000000000000000000000000000000100000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000000000010000000000000000000000000: n15766 = 3'b011;
      59'b00000000000000000000000000000000001000000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000000000000100000000000000000000000: n15766 = 3'b010;
      59'b00000000000000000000000000000000000010000000000000000000000: n15766 = 3'b010;
      59'b00000000000000000000000000000000000001000000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000000000000000100000000000000000000: n15766 = 3'b101;
      59'b00000000000000000000000000000000000000010000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000000000000000001000000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000000000000000000100000000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000000000000000000010000000000000000: n15766 = 3'b011;
      59'b00000000000000000000000000000000000000000001000000000000000: n15766 = 3'b011;
      59'b00000000000000000000000000000000000000000000100000000000000: n15766 = 3'b001;
      59'b00000000000000000000000000000000000000000000010000000000000: n15766 = 3'b101;
      59'b00000000000000000000000000000000000000000000001000000000000: n15766 = 3'b101;
      59'b00000000000000000000000000000000000000000000000100000000000: n15766 = 3'b011;
      59'b00000000000000000000000000000000000000000000000010000000000: n15766 = 3'b100;
      59'b00000000000000000000000000000000000000000000000001000000000: n15766 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000100000000: n15766 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000010000000: n15766 = 3'b100;
      59'b00000000000000000000000000000000000000000000000000001000000: n15766 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000100000: n15766 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000010000: n15766 = 3'b011;
      59'b00000000000000000000000000000000000000000000000000000001000: n15766 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000100: n15766 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000010: n15766 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000001: n15766 = 3'b001;
      default: n15766 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15771 = n13810;
      59'b01000000000000000000000000000000000000000000000000000000000: n15771 = n13810;
      59'b00100000000000000000000000000000000000000000000000000000000: n15771 = n13810;
      59'b00010000000000000000000000000000000000000000000000000000000: n15771 = n13810;
      59'b00001000000000000000000000000000000000000000000000000000000: n15771 = n13810;
      59'b00000100000000000000000000000000000000000000000000000000000: n15771 = n15638;
      59'b00000010000000000000000000000000000000000000000000000000000: n15771 = n15592;
      59'b00000001000000000000000000000000000000000000000000000000000: n15771 = n13810;
      59'b00000000100000000000000000000000000000000000000000000000000: n15771 = n15462;
      59'b00000000010000000000000000000000000000000000000000000000000: n15771 = n15364;
      59'b00000000001000000000000000000000000000000000000000000000000: n15771 = n15324;
      59'b00000000000100000000000000000000000000000000000000000000000: n15771 = n13810;
      59'b00000000000010000000000000000000000000000000000000000000000: n15771 = n15299;
      59'b00000000000001000000000000000000000000000000000000000000000: n15771 = n15273;
      59'b00000000000000100000000000000000000000000000000000000000000: n15771 = n15246;
      59'b00000000000000010000000000000000000000000000000000000000000: n15771 = n15220;
      59'b00000000000000001000000000000000000000000000000000000000000: n15771 = n15193;
      59'b00000000000000000100000000000000000000000000000000000000000: n15771 = n13810;
      59'b00000000000000000010000000000000000000000000000000000000000: n15771 = n13810;
      59'b00000000000000000001000000000000000000000000000000000000000: n15771 = n13810;
      59'b00000000000000000000100000000000000000000000000000000000000: n15771 = 3'b110;
      59'b00000000000000000000010000000000000000000000000000000000000: n15771 = 3'b110;
      59'b00000000000000000000001000000000000000000000000000000000000: n15771 = n15005;
      59'b00000000000000000000000100000000000000000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000010000000000000000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000001000000000000000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000100000000000000000000000000000000: n15771 = n14939;
      59'b00000000000000000000000000010000000000000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000001000000000000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000100000000000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000010000000000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000001000000000000000000000000000: n15771 = n14818;
      59'b00000000000000000000000000000000100000000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000000010000000000000000000000000: n15771 = n14763;
      59'b00000000000000000000000000000000001000000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000100000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000010000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000001000000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000100000000000000000000: n15771 = n14449;
      59'b00000000000000000000000000000000000000010000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000001000000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000100000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000010000000000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000001000000000000000: n15771 = n14350;
      59'b00000000000000000000000000000000000000000000100000000000000: n15771 = 3'b110;
      59'b00000000000000000000000000000000000000000000010000000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000001000000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000100000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000010000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000001000000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000000100000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000000010000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000000001000000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000000000100000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000000000010000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000000000001000: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000000000000100: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000000000000010: n15771 = n13810;
      59'b00000000000000000000000000000000000000000000000000000000001: n15771 = n13810;
      default: n15771 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15777 = 2'b11;
      59'b01000000000000000000000000000000000000000000000000000000000: n15777 = 2'b10;
      59'b00100000000000000000000000000000000000000000000000000000000: n15777 = 2'b01;
      59'b00010000000000000000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n15777 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n15777 = 2'b00;
      default: n15777 = 2'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15780 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15780 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15780 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15780 = n15709;
      59'b00001000000000000000000000000000000000000000000000000000000: n15780 = n15689;
      59'b00000100000000000000000000000000000000000000000000000000000: n15780 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15780 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15780 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15780 = n15466;
      59'b00000000010000000000000000000000000000000000000000000000000: n15780 = n15368;
      59'b00000000001000000000000000000000000000000000000000000000000: n15780 = n15327;
      59'b00000000000100000000000000000000000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15780 = n15302;
      59'b00000000000001000000000000000000000000000000000000000000000: n15780 = n15276;
      59'b00000000000000100000000000000000000000000000000000000000000: n15780 = n15249;
      59'b00000000000000010000000000000000000000000000000000000000000: n15780 = n15223;
      59'b00000000000000001000000000000000000000000000000000000000000: n15780 = n15196;
      59'b00000000000000000100000000000000000000000000000000000000000: n15780 = n15154;
      59'b00000000000000000010000000000000000000000000000000000000000: n15780 = n15092;
      59'b00000000000000000001000000000000000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15780 = n14941;
      59'b00000000000000000000000000010000000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15780 = n14700;
      59'b00000000000000000000000000000000000010000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15780 = n14301;
      59'b00000000000000000000000000000000000000000000001000000000000: n15780 = n14266;
      59'b00000000000000000000000000000000000000000000000100000000000: n15780 = n14231;
      59'b00000000000000000000000000000000000000000000000010000000000: n15780 = n14186;
      59'b00000000000000000000000000000000000000000000000001000000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15780 = n14123;
      59'b00000000000000000000000000000000000000000000000000001000000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15780 = n14071;
      59'b00000000000000000000000000000000000000000000000000000001000: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15780 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15780 = n13965;
      59'b00000000000000000000000000000000000000000000000000000000001: n15780 = 1'b0;
      default: n15780 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15783 = n14304;
      59'b00000000000000000000000000000000000000000000001000000000000: n15783 = n14269;
      59'b00000000000000000000000000000000000000000000000100000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15783 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15783 = 1'b0;
      default: n15783 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:528
  assign n15784 = n14354[1:0]; // extract
  // upstream/rtl/T80/T80_MCode:558
  assign n15785 = n14405[1:0]; // extract
  // upstream/rtl/T80/T80_MCode:641
  assign n15786 = n14453[1:0]; // extract
  // upstream/rtl/T80/T80_MCode:799
  assign n15787 = n14942[1:0]; // extract
  // upstream/rtl/T80/T80_MCode:1118
  assign n15788 = n15372[1:0]; // extract
  // upstream/rtl/T80/T80_MCode:1143
  assign n15789 = n15469[1:0]; // extract
  // upstream/rtl/T80/T80_MCode:1172
  assign n15790 = n15523[1:0]; // extract
  // upstream/rtl/T80/T80_MCode:1256
  assign n15791 = n15596[1:0]; // extract
  // upstream/rtl/T80/T80_MCode:1277
  assign n15792 = n15642[1:0]; // extract
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n15795 = n15792;
      59'b00000010000000000000000000000000000000000000000000000000000: n15795 = n15791;
      59'b00000001000000000000000000000000000000000000000000000000000: n15795 = n15790;
      59'b00000000100000000000000000000000000000000000000000000000000: n15795 = n15789;
      59'b00000000010000000000000000000000000000000000000000000000000: n15795 = n15788;
      59'b00000000001000000000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n15795 = n13805;
      59'b00000000000000000000010000000000000000000000000000000000000: n15795 = n13805;
      59'b00000000000000000000001000000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n15795 = n15787;
      59'b00000000000000000000000000010000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n15795 = n15786;
      59'b00000000000000000000000000000000000000010000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n15795 = n15785;
      59'b00000000000000000000000000000000000000000001000000000000000: n15795 = n15784;
      59'b00000000000000000000000000000000000000000000100000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n15795 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n15795 = 2'b00;
      default: n15795 = 2'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:528
  assign n15796 = n14354[3:2]; // extract
  // upstream/rtl/T80/T80_MCode:558
  assign n15797 = n14405[3:2]; // extract
  // upstream/rtl/T80/T80_MCode:641
  assign n15798 = n14453[3:2]; // extract
  // upstream/rtl/T80/T80_MCode:799
  assign n15799 = n14942[3:2]; // extract
  // upstream/rtl/T80/T80_MCode:1118
  assign n15800 = n15372[3:2]; // extract
  // upstream/rtl/T80/T80_MCode:1143
  assign n15801 = n15469[3:2]; // extract
  // upstream/rtl/T80/T80_MCode:1172
  assign n15802 = n15523[3:2]; // extract
  // upstream/rtl/T80/T80_MCode:1256
  assign n15803 = n15596[3:2]; // extract
  // upstream/rtl/T80/T80_MCode:1277
  assign n15804 = n15642[3:2]; // extract
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n15807 = n15804;
      59'b00000010000000000000000000000000000000000000000000000000000: n15807 = n15803;
      59'b00000001000000000000000000000000000000000000000000000000000: n15807 = n15802;
      59'b00000000100000000000000000000000000000000000000000000000000: n15807 = n15801;
      59'b00000000010000000000000000000000000000000000000000000000000: n15807 = n15800;
      59'b00000000001000000000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n15807 = 2'b11;
      59'b00000000000000000000010000000000000000000000000000000000000: n15807 = 2'b01;
      59'b00000000000000000000001000000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n15807 = n15799;
      59'b00000000000000000000000000010000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n15807 = n15798;
      59'b00000000000000000000000000000000000000010000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n15807 = n15797;
      59'b00000000000000000000000000000000000000000001000000000000000: n15807 = n15796;
      59'b00000000000000000000000000000000000000000000100000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n15807 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n15807 = 2'b00;
      default: n15807 = 2'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15816 = n15330;
      59'b00000000000100000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15816 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15816 = n15009;
      59'b00000000000000000000000100000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15816 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15816 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n15816 = n14821;
      59'b00000000000000000000000000000000100000000000000000000000000: n15816 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n15816 = n14766;
      59'b00000000000000000000000000000000001000000000000000000000000: n15816 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n15816 = n14703;
      59'b00000000000000000000000000000000000010000000000000000000000: n15816 = n14661;
      59'b00000000000000000000000000000000000001000000000000000000000: n15816 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n15816 = n14457;
      59'b00000000000000000000000000000000000000010000000000000000000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15816 = n14409;
      59'b00000000000000000000000000000000000000000001000000000000000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15816 = n14273;
      59'b00000000000000000000000000000000000000000000000100000000000: n15816 = n14235;
      59'b00000000000000000000000000000000000000000000000010000000000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15816 = n13999;
      59'b00000000000000000000000000000000000000000000000000000000010: n15816 = n13968;
      59'b00000000000000000000000000000000000000000000000000000000001: n15816 = 1'b1;
      default: n15816 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15819 = n15692;
      59'b00000100000000000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15819 = n14126;
      59'b00000000000000000000000000000000000000000000000000001000000: n15819 = n14106;
      59'b00000000000000000000000000000000000000000000000000000100000: n15819 = n14092;
      59'b00000000000000000000000000000000000000000000000000000010000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15819 = 1'b0;
      default: n15819 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:641
  assign n15820 = n14461[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b01000000000000000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00100000000000000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00010000000000000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00001000000000000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000100000000000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000010000000000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000001000000000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000100000000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000010000000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000001000000000000000000000000000000000000000000000000: n15823 = n15332;
      59'b00000000000100000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000010000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000001000000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000100000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000010000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000001000000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000100000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000010000000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000001000000000000000000000000000000000000000: n15823 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000000010000000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000000001000000000000000000000000000000000000: n15823 = n15011;
      59'b00000000000000000000000100000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000000000010000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000000000001000000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000000000000100000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000000000000010000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000000000000001000000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000000000000000100000000000000000000000000000: n15823 = 3'b000;
      59'b00000000000000000000000000000010000000000000000000000000000: n15823 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n15823 = n14823;
      59'b00000000000000000000000000000000100000000000000000000000000: n15823 = n13803;
      59'b00000000000000000000000000000000010000000000000000000000000: n15823 = n14768;
      59'b00000000000000000000000000000000001000000000000000000000000: n15823 = n13803;
      59'b00000000000000000000000000000000000100000000000000000000000: n15823 = n14705;
      59'b00000000000000000000000000000000000010000000000000000000000: n15823 = n14663;
      59'b00000000000000000000000000000000000001000000000000000000000: n15823 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n15823 = n15820;
      59'b00000000000000000000000000000000000000010000000000000000000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000001000000000000000000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000100000000000000000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000010000000000000000: n15823 = n14411;
      59'b00000000000000000000000000000000000000000001000000000000000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000000100000000000000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000000010000000000000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000000001000000000000: n15823 = n14275;
      59'b00000000000000000000000000000000000000000000000100000000000: n15823 = n14237;
      59'b00000000000000000000000000000000000000000000000010000000000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000000000001000000000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000100000000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000010000000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000001000000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000100000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000010000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000001000: n15823 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000000100: n15823 = n14001;
      59'b00000000000000000000000000000000000000000000000000000000010: n15823 = n13970;
      59'b00000000000000000000000000000000000000000000000000000000001: n15823 = n13803;
      default: n15823 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:641
  assign n15824 = n14461[3]; // extract
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15827 = n15824;
      59'b00000000000000000000000000000000000000010000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15827 = n14413;
      59'b00000000000000000000000000000000000000000001000000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15827 = n14239;
      59'b00000000000000000000000000000000000000000000000010000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15827 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15827 = 1'b0;
      default: n15827 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:199
  assign n15828 = n13804[0]; // extract
  // upstream/rtl/T80/T80_MCode:303
  assign n15829 = n14033[0]; // extract
  // upstream/rtl/T80/T80_MCode:315
  assign n15830 = n14073[0]; // extract
  // upstream/rtl/T80/T80_MCode:375
  assign n15831 = n14143[0]; // extract
  // upstream/rtl/T80/T80_MCode:387
  assign n15832 = n14163[0]; // extract
  // upstream/rtl/T80/T80_MCode:412
  assign n15833 = n14189[0]; // extract
  // upstream/rtl/T80/T80_MCode:502
  assign n15834 = n14308[0]; // extract
  // upstream/rtl/T80/T80_MCode:528
  assign n15835 = n14356[0]; // extract
  // upstream/rtl/T80/T80_MCode:641
  assign n15836 = n14465[0]; // extract
  // upstream/rtl/T80/T80_MCode:199
  assign n15837 = n13804[0]; // extract
  // upstream/rtl/T80/T80_MCode:700
  assign n15838 = n14665[0]; // extract
  // upstream/rtl/T80/T80_MCode:720
  assign n15839 = n14707[0]; // extract
  // upstream/rtl/T80/T80_MCode:738
  assign n15841 = n14771[0]; // extract
  // upstream/rtl/T80/T80_MCode:765
  assign n15843 = n14826[0]; // extract
  // upstream/rtl/T80/T80_MCode:799
  assign n15844 = n14943[0]; // extract
  // upstream/rtl/T80/T80_MCode:1094
  assign n15845 = n15335[0]; // extract
  // upstream/rtl/T80/T80_MCode:1118
  assign n15846 = n15376[0]; // extract
  // upstream/rtl/T80/T80_MCode:1143
  assign n15847 = n15472[0]; // extract
  // upstream/rtl/T80/T80_MCode:1277
  assign n15848 = n15646[0]; // extract
  // upstream/rtl/T80/T80_MCode:1313
  assign n15849 = n15712[0]; // extract
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15852 = n15849;
      59'b00001000000000000000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15852 = n15848;
      59'b00000010000000000000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15852 = n15847;
      59'b00000000010000000000000000000000000000000000000000000000000: n15852 = n15846;
      59'b00000000001000000000000000000000000000000000000000000000000: n15852 = n15845;
      59'b00000000000100000000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15852 = n15013;
      59'b00000000000000000000000100000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15852 = n15844;
      59'b00000000000000000000000000010000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15852 = n15843;
      59'b00000000000000000000000000000000100000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15852 = n15841;
      59'b00000000000000000000000000000000001000000000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15852 = n15839;
      59'b00000000000000000000000000000000000010000000000000000000000: n15852 = n15838;
      59'b00000000000000000000000000000000000001000000000000000000000: n15852 = n15837;
      59'b00000000000000000000000000000000000000100000000000000000000: n15852 = n15836;
      59'b00000000000000000000000000000000000000010000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15852 = n15835;
      59'b00000000000000000000000000000000000000000000100000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15852 = n15834;
      59'b00000000000000000000000000000000000000000000001000000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15852 = n15833;
      59'b00000000000000000000000000000000000000000000000001000000000: n15852 = n15832;
      59'b00000000000000000000000000000000000000000000000000100000000: n15852 = n15831;
      59'b00000000000000000000000000000000000000000000000000010000000: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15852 = n15830;
      59'b00000000000000000000000000000000000000000000000000000001000: n15852 = n15829;
      59'b00000000000000000000000000000000000000000000000000000000100: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15852 = n15828;
      default: n15852 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:199
  assign n15853 = n13804[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:303
  assign n15854 = n14033[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:315
  assign n15855 = n14073[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:375
  assign n15856 = n14143[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:387
  assign n15857 = n14163[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:412
  assign n15858 = n14189[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:502
  assign n15859 = n14308[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:528
  assign n15860 = n14356[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:641
  assign n15861 = n14465[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:199
  assign n15862 = n13804[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:700
  assign n15863 = n14665[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:720
  assign n15864 = n14707[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:738
  assign n15866 = n14771[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:765
  assign n15868 = n14826[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:799
  assign n15869 = n14943[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1094
  assign n15870 = n15335[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1118
  assign n15871 = n15376[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1143
  assign n15872 = n15472[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1277
  assign n15873 = n15646[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1313
  assign n15874 = n15712[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n15877 = n15874;
      59'b00001000000000000000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n15877 = n15873;
      59'b00000010000000000000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n15877 = n15872;
      59'b00000000010000000000000000000000000000000000000000000000000: n15877 = n15871;
      59'b00000000001000000000000000000000000000000000000000000000000: n15877 = n15870;
      59'b00000000000100000000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n15877 = n15015;
      59'b00000000000000000000000100000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n15877 = n15869;
      59'b00000000000000000000000000010000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n15877 = n15868;
      59'b00000000000000000000000000000000100000000000000000000000000: n15877 = 2'b01;
      59'b00000000000000000000000000000000010000000000000000000000000: n15877 = n15866;
      59'b00000000000000000000000000000000001000000000000000000000000: n15877 = 2'b01;
      59'b00000000000000000000000000000000000100000000000000000000000: n15877 = n15864;
      59'b00000000000000000000000000000000000010000000000000000000000: n15877 = n15863;
      59'b00000000000000000000000000000000000001000000000000000000000: n15877 = n15862;
      59'b00000000000000000000000000000000000000100000000000000000000: n15877 = n15861;
      59'b00000000000000000000000000000000000000010000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n15877 = n15860;
      59'b00000000000000000000000000000000000000000000100000000000000: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n15877 = n15859;
      59'b00000000000000000000000000000000000000000000001000000000000: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n15877 = n15858;
      59'b00000000000000000000000000000000000000000000000001000000000: n15877 = n15857;
      59'b00000000000000000000000000000000000000000000000000100000000: n15877 = n15856;
      59'b00000000000000000000000000000000000000000000000000010000000: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n15877 = n15855;
      59'b00000000000000000000000000000000000000000000000000000001000: n15877 = n15854;
      59'b00000000000000000000000000000000000000000000000000000000100: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n15877 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n15877 = n15853;
      default: n15877 = 2'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:375
  assign n15878 = n14143[3]; // extract
  // upstream/rtl/T80/T80_MCode:387
  assign n15879 = n14163[3]; // extract
  // upstream/rtl/T80/T80_MCode:412
  assign n15880 = n14189[3]; // extract
  // upstream/rtl/T80/T80_MCode:502
  assign n15881 = n14308[3]; // extract
  // upstream/rtl/T80/T80_MCode:528
  assign n15882 = n14356[3]; // extract
  // upstream/rtl/T80/T80_MCode:641
  assign n15883 = n14465[3]; // extract
  // upstream/rtl/T80/T80_MCode:738
  assign n15885 = n14771[3]; // extract
  // upstream/rtl/T80/T80_MCode:765
  assign n15887 = n14826[3]; // extract
  // upstream/rtl/T80/T80_MCode:799
  assign n15888 = n14943[3]; // extract
  // upstream/rtl/T80/T80_MCode:1094
  assign n15889 = n15335[3]; // extract
  // upstream/rtl/T80/T80_MCode:1118
  assign n15890 = n15376[3]; // extract
  // upstream/rtl/T80/T80_MCode:1143
  assign n15891 = n15472[3]; // extract
  // upstream/rtl/T80/T80_MCode:1277
  assign n15892 = n15646[3]; // extract
  // upstream/rtl/T80/T80_MCode:1313
  assign n15893 = n15712[3]; // extract
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15896 = n15893;
      59'b00001000000000000000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15896 = n15892;
      59'b00000010000000000000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15896 = n15891;
      59'b00000000010000000000000000000000000000000000000000000000000: n15896 = n15890;
      59'b00000000001000000000000000000000000000000000000000000000000: n15896 = n15889;
      59'b00000000000100000000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15896 = n15017;
      59'b00000000000000000000000100000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15896 = n15888;
      59'b00000000000000000000000000010000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15896 = n15887;
      59'b00000000000000000000000000000000100000000000000000000000000: n15896 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n15896 = n15885;
      59'b00000000000000000000000000000000001000000000000000000000000: n15896 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15896 = n15883;
      59'b00000000000000000000000000000000000000010000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15896 = n15882;
      59'b00000000000000000000000000000000000000000000100000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15896 = n15881;
      59'b00000000000000000000000000000000000000000000001000000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15896 = n15880;
      59'b00000000000000000000000000000000000000000000000001000000000: n15896 = n15879;
      59'b00000000000000000000000000000000000000000000000000100000000: n15896 = n15878;
      59'b00000000000000000000000000000000000000000000000000010000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15896 = n14075;
      59'b00000000000000000000000000000000000000000000000000000001000: n15896 = n14035;
      59'b00000000000000000000000000000000000000000000000000000000100: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15896 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15896 = 1'b0;
      default: n15896 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b01000000000000000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00100000000000000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00010000000000000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00001000000000000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000100000000000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000010000000000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000001000000000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000100000000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000010000000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000001000000000000000000000000000000000000000000000000: n15902 = n15337;
      59'b00000000000100000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000010000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000001000000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000100000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000010000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000001000000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000100000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000010000000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000001000000000000000000000000000000000000000: n15902 = 4'b1000;
      59'b00000000000000000000100000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000000010000000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000000001000000000000000000000000000000000000: n15902 = n15020;
      59'b00000000000000000000000100000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000000000010000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000000000001000000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000000000000100000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000000000000010000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000000000000001000000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000000000000000100000000000000000000000000000: n15902 = n13813;
      59'b00000000000000000000000000000010000000000000000000000000000: n15902 = 4'b1100;
      59'b00000000000000000000000000000001000000000000000000000000000: n15902 = n14828;
      59'b00000000000000000000000000000000100000000000000000000000000: n15902 = 4'b0010;
      59'b00000000000000000000000000000000010000000000000000000000000: n15902 = n14773;
      59'b00000000000000000000000000000000001000000000000000000000000: n15902 = 4'b0000;
      59'b00000000000000000000000000000000000100000000000000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000010000000000000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000001000000000000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000100000000000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000010000000000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000001000000000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000100000000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000010000000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000001000000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000100000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000010000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000001000000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000100000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000010000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000001000000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000000100000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000000010000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000000001000000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000000000100000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000000000010000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000000000001000: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000000000000100: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000000000000010: n15902 = n13813;
      59'b00000000000000000000000000000000000000000000000000000000001: n15902 = n13813;
      default: n15902 = 4'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15910 = n15340;
      59'b00000000000100000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15910 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15910 = n15024;
      59'b00000000000000000000000100000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15910 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n15910 = n14831;
      59'b00000000000000000000000000000000100000000000000000000000000: n15910 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n15910 = n14776;
      59'b00000000000000000000000000000000001000000000000000000000000: n15910 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n15910 = n14710;
      59'b00000000000000000000000000000000000010000000000000000000000: n15910 = n14668;
      59'b00000000000000000000000000000000000001000000000000000000000: n15910 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15910 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15910 = 1'b0;
      default: n15910 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15915 = n14834;
      59'b00000000000000000000000000000000100000000000000000000000000: n15915 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n15915 = n14779;
      59'b00000000000000000000000000000000001000000000000000000000000: n15915 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15915 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15915 = 1'b0;
      default: n15915 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15918 = n15028;
      59'b00000000000000000000000100000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15918 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15918 = 1'b0;
      default: n15918 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b01000000000000000000000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00100000000000000000000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00010000000000000000000000000000000000000000000000000000000: n15921 = n15715;
      59'b00001000000000000000000000000000000000000000000000000000000: n15921 = n15695;
      59'b00000100000000000000000000000000000000000000000000000000000: n15921 = n15650;
      59'b00000010000000000000000000000000000000000000000000000000000: n15921 = n15599;
      59'b00000001000000000000000000000000000000000000000000000000000: n15921 = n15527;
      59'b00000000100000000000000000000000000000000000000000000000000: n15921 = n15475;
      59'b00000000010000000000000000000000000000000000000000000000000: n15921 = n15380;
      59'b00000000001000000000000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000100000000000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000010000000000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000001000000000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000100000000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000010000000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000001000000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000100000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000010000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000001000000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000010000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000001000000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000100000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000010000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000001000000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000100000000000000000000000000000000: n15921 = n14944;
      59'b00000000000000000000000000010000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000001000000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000100000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000010000000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n15921 = n14838;
      59'b00000000000000000000000000000000100000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000000010000000000000000000000000: n15921 = n14783;
      59'b00000000000000000000000000000000001000000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000000000100000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000000000010000000000000000000000: n15921 = n14671;
      59'b00000000000000000000000000000000000001000000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n15921 = n14471;
      59'b00000000000000000000000000000000000000010000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000000000000001000000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000000000000000100000000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000000000000000010000000000000000: n15921 = n14417;
      59'b00000000000000000000000000000000000000000001000000000000000: n15921 = n14360;
      59'b00000000000000000000000000000000000000000000100000000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000000000000000000010000000000000: n15921 = n14312;
      59'b00000000000000000000000000000000000000000000001000000000000: n15921 = n14279;
      59'b00000000000000000000000000000000000000000000000100000000000: n15921 = 3'b111;
      59'b00000000000000000000000000000000000000000000000010000000000: n15921 = n14192;
      59'b00000000000000000000000000000000000000000000000001000000000: n15921 = n14166;
      59'b00000000000000000000000000000000000000000000000000100000000: n15921 = n14146;
      59'b00000000000000000000000000000000000000000000000000010000000: n15921 = n14129;
      59'b00000000000000000000000000000000000000000000000000001000000: n15921 = n14109;
      59'b00000000000000000000000000000000000000000000000000000100000: n15921 = n14095;
      59'b00000000000000000000000000000000000000000000000000000010000: n15921 = n14078;
      59'b00000000000000000000000000000000000000000000000000000001000: n15921 = n14038;
      59'b00000000000000000000000000000000000000000000000000000000100: n15921 = n14004;
      59'b00000000000000000000000000000000000000000000000000000000010: n15921 = 3'b111;
      59'b00000000000000000000000000000000000000000000000000000000001: n15921 = 3'b111;
      default: n15921 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15924 = n15718;
      59'b00001000000000000000000000000000000000000000000000000000000: n15924 = n15698;
      59'b00000100000000000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15924 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15924 = 1'b0;
      default: n15924 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15927 = n15602;
      59'b00000001000000000000000000000000000000000000000000000000000: n15927 = n15530;
      59'b00000000100000000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15927 = n15156;
      59'b00000000000000000010000000000000000000000000000000000000000: n15927 = n15095;
      59'b00000000000000000001000000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15927 = n14946;
      59'b00000000000000000000000000010000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15927 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15927 = 1'b0;
      default: n15927 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15930 = n15343;
      59'b00000000000100000000000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15930 = n15305;
      59'b00000000000001000000000000000000000000000000000000000000000: n15930 = n15279;
      59'b00000000000000100000000000000000000000000000000000000000000: n15930 = n15252;
      59'b00000000000000010000000000000000000000000000000000000000000: n15930 = n15226;
      59'b00000000000000001000000000000000000000000000000000000000000: n15930 = n15199;
      59'b00000000000000000100000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15930 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15930 = 1'b0;
      default: n15930 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15934 = 1'b1;
      59'b00000000000010000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15934 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15934 = 1'b0;
      default: n15934 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15937 = n15478;
      59'b00000000010000000000000000000000000000000000000000000000000: n15937 = n15383;
      59'b00000000001000000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15937 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15937 = 1'b0;
      default: n15937 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15940 = n15653;
      59'b00000010000000000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15940 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15940 = 1'b0;
      default: n15940 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15943 = n15605;
      59'b00000001000000000000000000000000000000000000000000000000000: n15943 = n15533;
      59'b00000000100000000000000000000000000000000000000000000000000: n15943 = n15481;
      59'b00000000010000000000000000000000000000000000000000000000000: n15943 = n15386;
      59'b00000000001000000000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15943 = n15159;
      59'b00000000000000000010000000000000000000000000000000000000000: n15943 = n15098;
      59'b00000000000000000001000000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15943 = n14948;
      59'b00000000000000000000000000010000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15943 = n14474;
      59'b00000000000000000000000000000000000000010000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15943 = n14315;
      59'b00000000000000000000000000000000000000000000001000000000000: n15943 = n14282;
      59'b00000000000000000000000000000000000000000000000100000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15943 = n14195;
      59'b00000000000000000000000000000000000000000000000001000000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15943 = n14132;
      59'b00000000000000000000000000000000000000000000000000001000000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15943 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15943 = 1'b0;
      default: n15943 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15946 = n15484;
      59'b00000000010000000000000000000000000000000000000000000000000: n15946 = n15389;
      59'b00000000001000000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15946 = n15162;
      59'b00000000000000000010000000000000000000000000000000000000000: n15946 = n15101;
      59'b00000000000000000001000000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15946 = n14477;
      59'b00000000000000000000000000000000000000010000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15946 = n14318;
      59'b00000000000000000000000000000000000000000000001000000000000: n15946 = n14285;
      59'b00000000000000000000000000000000000000000000000100000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15946 = 1'b0;
      default: n15946 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15950 = 1'b1;
      59'b00000000000000000000000000000000000000000000010000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15950 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15950 = 1'b0;
      default: n15950 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15954 = 1'b1;
      59'b00000000000000000000000000000000000000000010000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15954 = 1'b0;
      default: n15954 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15958 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15958 = 1'b1;
      default: n15958 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15962 = 1'b1;
      59'b00000000000000000000000000000000000000000100000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15962 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15962 = 1'b0;
      default: n15962 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15966 = 1'b1;
      59'b00000000000000000000000000000000000000001000000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15966 = 1'b0;
      default: n15966 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15969 = n15347;
      59'b00000000000100000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15969 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15969 = 1'b0;
      default: n15969 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15973 = 1'b1;
      59'b00000000000000000000000000000010000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15973 = 1'b0;
      default: n15973 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15977 = 1'b1;
      59'b00000000000000000000000000000100000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15977 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15977 = 1'b0;
      default: n15977 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15981 = 1'b1;
      59'b00000000000000000000000000001000000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15981 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15981 = 1'b0;
      default: n15981 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n15984 = n15031;
      59'b00000000000000000000000100000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n15984 = n14198;
      59'b00000000000000000000000000000000000000000000000001000000000: n15984 = n14169;
      59'b00000000000000000000000000000000000000000000000000100000000: n15984 = n14149;
      59'b00000000000000000000000000000000000000000000000000010000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n15984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n15984 = 2'b00;
      default: n15984 = 2'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15988 = 1'b1;
      59'b00000000000000000000000001000000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15988 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15988 = 1'b0;
      default: n15988 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15992 = 1'b1;
      59'b00000000000000000000000010000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15992 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15992 = 1'b0;
      default: n15992 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15996 = 1'b1;
      59'b00000000000000000000000000100000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15996 = 1'b0;
      default: n15996 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n15999 = n15350;
      59'b00000000000100000000000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n15999 = n15308;
      59'b00000000000001000000000000000000000000000000000000000000000: n15999 = n15282;
      59'b00000000000000100000000000000000000000000000000000000000000: n15999 = n15255;
      59'b00000000000000010000000000000000000000000000000000000000000: n15999 = n15229;
      59'b00000000000000001000000000000000000000000000000000000000000: n15999 = n15202;
      59'b00000000000000000100000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n15999 = n15035;
      59'b00000000000000000000000100000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n15999 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n15999 = 1'b0;
      default: n15999 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  always @*
    case (n15733)
      59'b10000000000000000000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n16002 = n15721;
      59'b00001000000000000000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n16002 = n15657;
      59'b00000010000000000000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n16002 = n15488;
      59'b00000000010000000000000000000000000000000000000000000000000: n16002 = n15393;
      59'b00000000001000000000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n16002 = n14949;
      59'b00000000000000000000000000010000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n16002 = n14841;
      59'b00000000000000000000000000000000100000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n16002 = n14786;
      59'b00000000000000000000000000000000001000000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n16002 = n14481;
      59'b00000000000000000000000000000000000000010000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n16002 = n14364;
      59'b00000000000000000000000000000000000000000000100000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n16002 = n14322;
      59'b00000000000000000000000000000000000000000000001000000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n16002 = n14201;
      59'b00000000000000000000000000000000000000000000000001000000000: n16002 = n14172;
      59'b00000000000000000000000000000000000000000000000000100000000: n16002 = n14152;
      59'b00000000000000000000000000000000000000000000000000010000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n16002 = n14081;
      59'b00000000000000000000000000000000000000000000000000000001000: n16002 = n14041;
      59'b00000000000000000000000000000000000000000000000000000000100: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n16002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n16002 = 1'b0;
      default: n16002 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:257
  assign n16004 = iset == 2'b00;
  // upstream/rtl/T80/T80_MCode:1356
  assign n16005 = ir[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:1357
  assign n16006 = ir[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:1376
  assign n16008 = xy_state == 2'b00;
  // upstream/rtl/T80/T80_MCode:1377
  assign n16010 = mcycle == 3'b001;
  // upstream/rtl/T80/T80_MCode:1377
  assign n16013 = n16010 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:1377
  assign n16015 = n16010 ? 4'b1000 : n13813;
  // upstream/rtl/T80/T80_MCode:1377
  assign n16018 = n16010 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:1386
  assign n16019 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1387
  assign n16021 = n16019 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1387
  assign n16023 = n16019 == 31'b0000000000000000000000000000111;
  // upstream/rtl/T80/T80_MCode:1387
  assign n16024 = n16021 | n16023;
  // upstream/rtl/T80/T80_MCode:1389
  assign n16026 = n16019 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1395
  assign n16028 = n16019 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1386
  assign n16029 = {n16028, n16026, n16024};
  // upstream/rtl/T80/T80_MCode:1386
  always @*
    case (n16029)
      3'b100: n16031 = n13810;
      3'b010: n16031 = 3'b100;
      3'b001: n16031 = n13810;
      default: n16031 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1386
  always @*
    case (n16029)
      3'b100: n16034 = 1'b0;
      3'b010: n16034 = 1'b1;
      3'b001: n16034 = 1'b0;
      default: n16034 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1386
  always @*
    case (n16029)
      3'b100: n16036 = n13813;
      3'b010: n16036 = 4'b1000;
      3'b001: n16036 = n13813;
      default: n16036 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1386
  always @*
    case (n16029)
      3'b100: n16039 = 1'b0;
      3'b010: n16039 = 1'b1;
      3'b001: n16039 = 1'b0;
      default: n16039 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1386
  always @*
    case (n16029)
      3'b100: n16043 = 3'b111;
      3'b010: n16043 = 3'b010;
      3'b001: n16043 = 3'b010;
      default: n16043 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1386
  always @*
    case (n16029)
      3'b100: n16046 = 1'b1;
      3'b010: n16046 = 1'b0;
      3'b001: n16046 = 1'b0;
      default: n16046 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1376
  assign n16049 = n16008 ? 3'b001 : 3'b011;
  // upstream/rtl/T80/T80_MCode:1376
  assign n16050 = n16008 ? n13810 : n16031;
  // upstream/rtl/T80/T80_MCode:1376
  assign n16051 = n16008 ? n16013 : n16034;
  // upstream/rtl/T80/T80_MCode:1376
  assign n16052 = n16008 ? n16015 : n16036;
  // upstream/rtl/T80/T80_MCode:1376
  assign n16053 = n16008 ? n16018 : n16039;
  // upstream/rtl/T80/T80_MCode:1376
  assign n16055 = n16008 ? 3'b111 : n16043;
  // upstream/rtl/T80/T80_MCode:1376
  assign n16057 = n16008 ? 1'b0 : n16046;
  // upstream/rtl/T80/T80_MCode:1376
  assign n16060 = n16008 ? 1'b0 : 1'b1;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16062 = ir == 8'b00000000;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16064 = ir == 8'b00000001;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16065 = n16062 | n16064;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16067 = ir == 8'b00000010;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16068 = n16065 | n16067;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16070 = ir == 8'b00000011;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16071 = n16068 | n16070;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16073 = ir == 8'b00000100;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16074 = n16071 | n16073;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16076 = ir == 8'b00000101;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16077 = n16074 | n16076;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16079 = ir == 8'b00000111;
  // upstream/rtl/T80/T80_MCode:1360
  assign n16080 = n16077 | n16079;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16082 = ir == 8'b00010000;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16083 = n16080 | n16082;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16085 = ir == 8'b00010001;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16086 = n16083 | n16085;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16088 = ir == 8'b00010010;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16089 = n16086 | n16088;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16091 = ir == 8'b00010011;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16092 = n16089 | n16091;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16094 = ir == 8'b00010100;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16095 = n16092 | n16094;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16097 = ir == 8'b00010101;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16098 = n16095 | n16097;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16100 = ir == 8'b00010111;
  // upstream/rtl/T80/T80_MCode:1361
  assign n16101 = n16098 | n16100;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16103 = ir == 8'b00001000;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16104 = n16101 | n16103;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16106 = ir == 8'b00001001;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16107 = n16104 | n16106;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16109 = ir == 8'b00001010;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16110 = n16107 | n16109;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16112 = ir == 8'b00001011;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16113 = n16110 | n16112;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16115 = ir == 8'b00001100;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16116 = n16113 | n16115;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16118 = ir == 8'b00001101;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16119 = n16116 | n16118;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16121 = ir == 8'b00001111;
  // upstream/rtl/T80/T80_MCode:1362
  assign n16122 = n16119 | n16121;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16124 = ir == 8'b00011000;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16125 = n16122 | n16124;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16127 = ir == 8'b00011001;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16128 = n16125 | n16127;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16130 = ir == 8'b00011010;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16131 = n16128 | n16130;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16133 = ir == 8'b00011011;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16134 = n16131 | n16133;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16136 = ir == 8'b00011100;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16137 = n16134 | n16136;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16139 = ir == 8'b00011101;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16140 = n16137 | n16139;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16142 = ir == 8'b00011111;
  // upstream/rtl/T80/T80_MCode:1363
  assign n16143 = n16140 | n16142;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16145 = ir == 8'b00100000;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16146 = n16143 | n16145;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16148 = ir == 8'b00100001;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16149 = n16146 | n16148;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16151 = ir == 8'b00100010;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16152 = n16149 | n16151;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16154 = ir == 8'b00100011;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16155 = n16152 | n16154;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16157 = ir == 8'b00100100;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16158 = n16155 | n16157;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16160 = ir == 8'b00100101;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16161 = n16158 | n16160;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16163 = ir == 8'b00100111;
  // upstream/rtl/T80/T80_MCode:1364
  assign n16164 = n16161 | n16163;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16166 = ir == 8'b00101000;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16167 = n16164 | n16166;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16169 = ir == 8'b00101001;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16170 = n16167 | n16169;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16172 = ir == 8'b00101010;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16173 = n16170 | n16172;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16175 = ir == 8'b00101011;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16176 = n16173 | n16175;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16178 = ir == 8'b00101100;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16179 = n16176 | n16178;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16181 = ir == 8'b00101101;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16182 = n16179 | n16181;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16184 = ir == 8'b00101111;
  // upstream/rtl/T80/T80_MCode:1365
  assign n16185 = n16182 | n16184;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16187 = ir == 8'b00110000;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16188 = n16185 | n16187;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16190 = ir == 8'b00110001;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16191 = n16188 | n16190;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16193 = ir == 8'b00110010;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16194 = n16191 | n16193;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16196 = ir == 8'b00110011;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16197 = n16194 | n16196;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16199 = ir == 8'b00110100;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16200 = n16197 | n16199;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16202 = ir == 8'b00110101;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16203 = n16200 | n16202;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16205 = ir == 8'b00110111;
  // upstream/rtl/T80/T80_MCode:1366
  assign n16206 = n16203 | n16205;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16208 = ir == 8'b00111000;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16209 = n16206 | n16208;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16211 = ir == 8'b00111001;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16212 = n16209 | n16211;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16214 = ir == 8'b00111010;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16215 = n16212 | n16214;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16217 = ir == 8'b00111011;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16218 = n16215 | n16217;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16220 = ir == 8'b00111100;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16221 = n16218 | n16220;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16223 = ir == 8'b00111101;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16224 = n16221 | n16223;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16226 = ir == 8'b00111111;
  // upstream/rtl/T80/T80_MCode:1367
  assign n16227 = n16224 | n16226;
  // upstream/rtl/T80/T80_MCode:1411
  assign n16228 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1412
  assign n16230 = n16228 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1412
  assign n16232 = n16228 == 31'b0000000000000000000000000000111;
  // upstream/rtl/T80/T80_MCode:1412
  assign n16233 = n16230 | n16232;
  // upstream/rtl/T80/T80_MCode:1414
  assign n16235 = n16228 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1420
  assign n16237 = n16228 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1411
  assign n16238 = {n16237, n16235, n16233};
  // upstream/rtl/T80/T80_MCode:1411
  always @*
    case (n16238)
      3'b100: n16240 = n13810;
      3'b010: n16240 = 3'b100;
      3'b001: n16240 = n13810;
      default: n16240 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1411
  always @*
    case (n16238)
      3'b100: n16243 = 1'b0;
      3'b010: n16243 = 1'b1;
      3'b001: n16243 = 1'b0;
      default: n16243 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1411
  always @*
    case (n16238)
      3'b100: n16245 = n13813;
      3'b010: n16245 = 4'b1000;
      3'b001: n16245 = n13813;
      default: n16245 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1411
  always @*
    case (n16238)
      3'b100: n16248 = 1'b0;
      3'b010: n16248 = 1'b1;
      3'b001: n16248 = 1'b0;
      default: n16248 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1411
  always @*
    case (n16238)
      3'b100: n16252 = 3'b111;
      3'b010: n16252 = 3'b010;
      3'b001: n16252 = 3'b010;
      default: n16252 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1411
  always @*
    case (n16238)
      3'b100: n16255 = 1'b1;
      3'b010: n16255 = 1'b0;
      3'b001: n16255 = 1'b0;
      default: n16255 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1401
  assign n16257 = ir == 8'b00000110;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16259 = ir == 8'b00010110;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16260 = n16257 | n16259;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16262 = ir == 8'b00001110;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16263 = n16260 | n16262;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16265 = ir == 8'b00011110;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16266 = n16263 | n16265;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16268 = ir == 8'b00101110;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16269 = n16266 | n16268;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16271 = ir == 8'b00111110;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16272 = n16269 | n16271;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16274 = ir == 8'b00100110;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16275 = n16272 | n16274;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16277 = ir == 8'b00110110;
  // upstream/rtl/T80/T80_MCode:1401
  assign n16278 = n16275 | n16277;
  // upstream/rtl/T80/T80_MCode:1433
  assign n16280 = xy_state == 2'b00;
  // upstream/rtl/T80/T80_MCode:1434
  assign n16282 = mcycle == 3'b001;
  // upstream/rtl/T80/T80_MCode:1435
  assign n16283 = ir[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:1433
  assign n16284 = n16307 ? n16283 : n16006;
  // upstream/rtl/T80/T80_MCode:1434
  assign n16286 = n16282 ? 4'b1001 : n13813;
  // upstream/rtl/T80/T80_MCode:1442
  assign n16287 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1443
  assign n16289 = n16287 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1443
  assign n16291 = n16287 == 31'b0000000000000000000000000000111;
  // upstream/rtl/T80/T80_MCode:1443
  assign n16292 = n16289 | n16291;
  // upstream/rtl/T80/T80_MCode:1445
  assign n16294 = n16287 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1442
  assign n16295 = {n16294, n16292};
  // upstream/rtl/T80/T80_MCode:1442
  always @*
    case (n16295)
      2'b10: n16297 = 3'b100;
      2'b01: n16297 = n13810;
      default: n16297 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1442
  always @*
    case (n16295)
      2'b10: n16299 = 4'b1001;
      2'b01: n16299 = n13813;
      default: n16299 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1442
  always @*
    case (n16295)
      2'b10: n16302 = 3'b111;
      2'b01: n16302 = 3'b010;
      default: n16302 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1433
  assign n16305 = n16280 ? 3'b001 : 3'b010;
  // upstream/rtl/T80/T80_MCode:1433
  assign n16306 = n16280 ? n13810 : n16297;
  // upstream/rtl/T80/T80_MCode:1433
  assign n16307 = n16282 & n16280;
  // upstream/rtl/T80/T80_MCode:1433
  assign n16308 = n16280 ? n16286 : n16299;
  // upstream/rtl/T80/T80_MCode:1433
  assign n16310 = n16280 ? 3'b111 : n16302;
  // upstream/rtl/T80/T80_MCode:1433
  assign n16313 = n16280 ? 1'b0 : 1'b1;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16315 = ir == 8'b01000000;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16317 = ir == 8'b01000001;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16318 = n16315 | n16317;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16320 = ir == 8'b01000010;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16321 = n16318 | n16320;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16323 = ir == 8'b01000011;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16324 = n16321 | n16323;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16326 = ir == 8'b01000100;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16327 = n16324 | n16326;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16329 = ir == 8'b01000101;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16330 = n16327 | n16329;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16332 = ir == 8'b01000111;
  // upstream/rtl/T80/T80_MCode:1424
  assign n16333 = n16330 | n16332;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16335 = ir == 8'b01001000;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16336 = n16333 | n16335;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16338 = ir == 8'b01001001;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16339 = n16336 | n16338;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16341 = ir == 8'b01001010;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16342 = n16339 | n16341;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16344 = ir == 8'b01001011;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16345 = n16342 | n16344;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16347 = ir == 8'b01001100;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16348 = n16345 | n16347;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16350 = ir == 8'b01001101;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16351 = n16348 | n16350;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16353 = ir == 8'b01001111;
  // upstream/rtl/T80/T80_MCode:1425
  assign n16354 = n16351 | n16353;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16356 = ir == 8'b01010000;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16357 = n16354 | n16356;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16359 = ir == 8'b01010001;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16360 = n16357 | n16359;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16362 = ir == 8'b01010010;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16363 = n16360 | n16362;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16365 = ir == 8'b01010011;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16366 = n16363 | n16365;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16368 = ir == 8'b01010100;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16369 = n16366 | n16368;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16371 = ir == 8'b01010101;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16372 = n16369 | n16371;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16374 = ir == 8'b01010111;
  // upstream/rtl/T80/T80_MCode:1426
  assign n16375 = n16372 | n16374;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16377 = ir == 8'b01011000;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16378 = n16375 | n16377;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16380 = ir == 8'b01011001;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16381 = n16378 | n16380;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16383 = ir == 8'b01011010;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16384 = n16381 | n16383;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16386 = ir == 8'b01011011;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16387 = n16384 | n16386;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16389 = ir == 8'b01011100;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16390 = n16387 | n16389;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16392 = ir == 8'b01011101;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16393 = n16390 | n16392;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16395 = ir == 8'b01011111;
  // upstream/rtl/T80/T80_MCode:1427
  assign n16396 = n16393 | n16395;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16398 = ir == 8'b01100000;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16399 = n16396 | n16398;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16401 = ir == 8'b01100001;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16402 = n16399 | n16401;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16404 = ir == 8'b01100010;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16405 = n16402 | n16404;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16407 = ir == 8'b01100011;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16408 = n16405 | n16407;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16410 = ir == 8'b01100100;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16411 = n16408 | n16410;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16413 = ir == 8'b01100101;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16414 = n16411 | n16413;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16416 = ir == 8'b01100111;
  // upstream/rtl/T80/T80_MCode:1428
  assign n16417 = n16414 | n16416;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16419 = ir == 8'b01101000;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16420 = n16417 | n16419;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16422 = ir == 8'b01101001;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16423 = n16420 | n16422;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16425 = ir == 8'b01101010;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16426 = n16423 | n16425;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16428 = ir == 8'b01101011;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16429 = n16426 | n16428;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16431 = ir == 8'b01101100;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16432 = n16429 | n16431;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16434 = ir == 8'b01101101;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16435 = n16432 | n16434;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16437 = ir == 8'b01101111;
  // upstream/rtl/T80/T80_MCode:1429
  assign n16438 = n16435 | n16437;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16440 = ir == 8'b01110000;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16441 = n16438 | n16440;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16443 = ir == 8'b01110001;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16444 = n16441 | n16443;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16446 = ir == 8'b01110010;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16447 = n16444 | n16446;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16449 = ir == 8'b01110011;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16450 = n16447 | n16449;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16452 = ir == 8'b01110100;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16453 = n16450 | n16452;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16455 = ir == 8'b01110101;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16456 = n16453 | n16455;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16458 = ir == 8'b01110111;
  // upstream/rtl/T80/T80_MCode:1430
  assign n16459 = n16456 | n16458;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16461 = ir == 8'b01111000;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16462 = n16459 | n16461;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16464 = ir == 8'b01111001;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16465 = n16462 | n16464;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16467 = ir == 8'b01111010;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16468 = n16465 | n16467;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16470 = ir == 8'b01111011;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16471 = n16468 | n16470;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16473 = ir == 8'b01111100;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16474 = n16471 | n16473;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16476 = ir == 8'b01111101;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16477 = n16474 | n16476;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16479 = ir == 8'b01111111;
  // upstream/rtl/T80/T80_MCode:1431
  assign n16480 = n16477 | n16479;
  // upstream/rtl/T80/T80_MCode:1455
  assign n16481 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1456
  assign n16483 = n16481 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1456
  assign n16485 = n16481 == 31'b0000000000000000000000000000111;
  // upstream/rtl/T80/T80_MCode:1456
  assign n16486 = n16483 | n16485;
  // upstream/rtl/T80/T80_MCode:1458
  assign n16488 = n16481 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1455
  assign n16489 = {n16488, n16486};
  // upstream/rtl/T80/T80_MCode:1455
  always @*
    case (n16489)
      2'b10: n16491 = 3'b100;
      2'b01: n16491 = n13810;
      default: n16491 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1455
  always @*
    case (n16489)
      2'b10: n16493 = 4'b1001;
      2'b01: n16493 = n13813;
      default: n16493 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1455
  always @*
    case (n16489)
      2'b10: n16496 = 3'b111;
      2'b01: n16496 = 3'b010;
      default: n16496 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1452
  assign n16498 = ir == 8'b01000110;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16500 = ir == 8'b01001110;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16501 = n16498 | n16500;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16503 = ir == 8'b01010110;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16504 = n16501 | n16503;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16506 = ir == 8'b01011110;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16507 = n16504 | n16506;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16509 = ir == 8'b01100110;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16510 = n16507 | n16509;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16512 = ir == 8'b01101110;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16513 = n16510 | n16512;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16515 = ir == 8'b01110110;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16516 = n16513 | n16515;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16518 = ir == 8'b01111110;
  // upstream/rtl/T80/T80_MCode:1452
  assign n16519 = n16516 | n16518;
  // upstream/rtl/T80/T80_MCode:1472
  assign n16521 = xy_state == 2'b00;
  // upstream/rtl/T80/T80_MCode:1473
  assign n16523 = mcycle == 3'b001;
  // upstream/rtl/T80/T80_MCode:1473
  assign n16526 = n16523 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:1473
  assign n16528 = n16523 ? 4'b1010 : n13813;
  // upstream/rtl/T80/T80_MCode:1473
  assign n16531 = n16523 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:1482
  assign n16532 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1483
  assign n16534 = n16532 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1483
  assign n16536 = n16532 == 31'b0000000000000000000000000000111;
  // upstream/rtl/T80/T80_MCode:1483
  assign n16537 = n16534 | n16536;
  // upstream/rtl/T80/T80_MCode:1485
  assign n16539 = n16532 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1491
  assign n16541 = n16532 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1482
  assign n16542 = {n16541, n16539, n16537};
  // upstream/rtl/T80/T80_MCode:1482
  always @*
    case (n16542)
      3'b100: n16544 = n13810;
      3'b010: n16544 = 3'b100;
      3'b001: n16544 = n13810;
      default: n16544 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1482
  always @*
    case (n16542)
      3'b100: n16547 = 1'b0;
      3'b010: n16547 = 1'b1;
      3'b001: n16547 = 1'b0;
      default: n16547 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1482
  always @*
    case (n16542)
      3'b100: n16549 = n13813;
      3'b010: n16549 = 4'b1010;
      3'b001: n16549 = n13813;
      default: n16549 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1482
  always @*
    case (n16542)
      3'b100: n16552 = 1'b0;
      3'b010: n16552 = 1'b1;
      3'b001: n16552 = 1'b0;
      default: n16552 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1482
  always @*
    case (n16542)
      3'b100: n16556 = 3'b111;
      3'b010: n16556 = 3'b010;
      3'b001: n16556 = 3'b010;
      default: n16556 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1482
  always @*
    case (n16542)
      3'b100: n16559 = 1'b1;
      3'b010: n16559 = 1'b0;
      3'b001: n16559 = 1'b0;
      default: n16559 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1472
  assign n16562 = n16521 ? 3'b001 : 3'b011;
  // upstream/rtl/T80/T80_MCode:1472
  assign n16563 = n16521 ? n13810 : n16544;
  // upstream/rtl/T80/T80_MCode:1472
  assign n16564 = n16521 ? n16526 : n16547;
  // upstream/rtl/T80/T80_MCode:1472
  assign n16565 = n16521 ? n16528 : n16549;
  // upstream/rtl/T80/T80_MCode:1472
  assign n16566 = n16521 ? n16531 : n16552;
  // upstream/rtl/T80/T80_MCode:1472
  assign n16568 = n16521 ? 3'b111 : n16556;
  // upstream/rtl/T80/T80_MCode:1472
  assign n16570 = n16521 ? 1'b0 : n16559;
  // upstream/rtl/T80/T80_MCode:1472
  assign n16573 = n16521 ? 1'b0 : 1'b1;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16575 = ir == 8'b11000000;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16577 = ir == 8'b11000001;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16578 = n16575 | n16577;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16580 = ir == 8'b11000010;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16581 = n16578 | n16580;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16583 = ir == 8'b11000011;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16584 = n16581 | n16583;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16586 = ir == 8'b11000100;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16587 = n16584 | n16586;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16589 = ir == 8'b11000101;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16590 = n16587 | n16589;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16592 = ir == 8'b11000111;
  // upstream/rtl/T80/T80_MCode:1463
  assign n16593 = n16590 | n16592;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16595 = ir == 8'b11001000;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16596 = n16593 | n16595;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16598 = ir == 8'b11001001;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16599 = n16596 | n16598;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16601 = ir == 8'b11001010;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16602 = n16599 | n16601;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16604 = ir == 8'b11001011;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16605 = n16602 | n16604;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16607 = ir == 8'b11001100;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16608 = n16605 | n16607;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16610 = ir == 8'b11001101;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16611 = n16608 | n16610;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16613 = ir == 8'b11001111;
  // upstream/rtl/T80/T80_MCode:1464
  assign n16614 = n16611 | n16613;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16616 = ir == 8'b11010000;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16617 = n16614 | n16616;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16619 = ir == 8'b11010001;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16620 = n16617 | n16619;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16622 = ir == 8'b11010010;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16623 = n16620 | n16622;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16625 = ir == 8'b11010011;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16626 = n16623 | n16625;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16628 = ir == 8'b11010100;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16629 = n16626 | n16628;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16631 = ir == 8'b11010101;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16632 = n16629 | n16631;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16634 = ir == 8'b11010111;
  // upstream/rtl/T80/T80_MCode:1465
  assign n16635 = n16632 | n16634;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16637 = ir == 8'b11011000;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16638 = n16635 | n16637;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16640 = ir == 8'b11011001;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16641 = n16638 | n16640;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16643 = ir == 8'b11011010;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16644 = n16641 | n16643;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16646 = ir == 8'b11011011;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16647 = n16644 | n16646;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16649 = ir == 8'b11011100;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16650 = n16647 | n16649;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16652 = ir == 8'b11011101;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16653 = n16650 | n16652;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16655 = ir == 8'b11011111;
  // upstream/rtl/T80/T80_MCode:1466
  assign n16656 = n16653 | n16655;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16658 = ir == 8'b11100000;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16659 = n16656 | n16658;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16661 = ir == 8'b11100001;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16662 = n16659 | n16661;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16664 = ir == 8'b11100010;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16665 = n16662 | n16664;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16667 = ir == 8'b11100011;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16668 = n16665 | n16667;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16670 = ir == 8'b11100100;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16671 = n16668 | n16670;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16673 = ir == 8'b11100101;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16674 = n16671 | n16673;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16676 = ir == 8'b11100111;
  // upstream/rtl/T80/T80_MCode:1467
  assign n16677 = n16674 | n16676;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16679 = ir == 8'b11101000;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16680 = n16677 | n16679;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16682 = ir == 8'b11101001;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16683 = n16680 | n16682;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16685 = ir == 8'b11101010;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16686 = n16683 | n16685;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16688 = ir == 8'b11101011;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16689 = n16686 | n16688;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16691 = ir == 8'b11101100;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16692 = n16689 | n16691;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16694 = ir == 8'b11101101;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16695 = n16692 | n16694;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16697 = ir == 8'b11101111;
  // upstream/rtl/T80/T80_MCode:1468
  assign n16698 = n16695 | n16697;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16700 = ir == 8'b11110000;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16701 = n16698 | n16700;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16703 = ir == 8'b11110001;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16704 = n16701 | n16703;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16706 = ir == 8'b11110010;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16707 = n16704 | n16706;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16709 = ir == 8'b11110011;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16710 = n16707 | n16709;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16712 = ir == 8'b11110100;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16713 = n16710 | n16712;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16715 = ir == 8'b11110101;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16716 = n16713 | n16715;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16718 = ir == 8'b11110111;
  // upstream/rtl/T80/T80_MCode:1469
  assign n16719 = n16716 | n16718;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16721 = ir == 8'b11111000;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16722 = n16719 | n16721;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16724 = ir == 8'b11111001;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16725 = n16722 | n16724;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16727 = ir == 8'b11111010;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16728 = n16725 | n16727;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16730 = ir == 8'b11111011;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16731 = n16728 | n16730;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16733 = ir == 8'b11111100;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16734 = n16731 | n16733;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16736 = ir == 8'b11111101;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16737 = n16734 | n16736;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16739 = ir == 8'b11111111;
  // upstream/rtl/T80/T80_MCode:1470
  assign n16740 = n16737 | n16739;
  // upstream/rtl/T80/T80_MCode:1500
  assign n16741 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1501
  assign n16743 = n16741 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1501
  assign n16745 = n16741 == 31'b0000000000000000000000000000111;
  // upstream/rtl/T80/T80_MCode:1501
  assign n16746 = n16743 | n16745;
  // upstream/rtl/T80/T80_MCode:1503
  assign n16748 = n16741 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1509
  assign n16750 = n16741 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1500
  assign n16751 = {n16750, n16748, n16746};
  // upstream/rtl/T80/T80_MCode:1500
  always @*
    case (n16751)
      3'b100: n16753 = n13810;
      3'b010: n16753 = 3'b100;
      3'b001: n16753 = n13810;
      default: n16753 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1500
  always @*
    case (n16751)
      3'b100: n16756 = 1'b0;
      3'b010: n16756 = 1'b1;
      3'b001: n16756 = 1'b0;
      default: n16756 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1500
  always @*
    case (n16751)
      3'b100: n16758 = n13813;
      3'b010: n16758 = 4'b1010;
      3'b001: n16758 = n13813;
      default: n16758 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1500
  always @*
    case (n16751)
      3'b100: n16761 = 1'b0;
      3'b010: n16761 = 1'b1;
      3'b001: n16761 = 1'b0;
      default: n16761 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1500
  always @*
    case (n16751)
      3'b100: n16765 = 3'b111;
      3'b010: n16765 = 3'b010;
      3'b001: n16765 = 3'b010;
      default: n16765 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1500
  always @*
    case (n16751)
      3'b100: n16768 = 1'b1;
      3'b010: n16768 = 1'b0;
      3'b001: n16768 = 1'b0;
      default: n16768 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1497
  assign n16770 = ir == 8'b11000110;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16772 = ir == 8'b11001110;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16773 = n16770 | n16772;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16775 = ir == 8'b11010110;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16776 = n16773 | n16775;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16778 = ir == 8'b11011110;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16779 = n16776 | n16778;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16781 = ir == 8'b11100110;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16782 = n16779 | n16781;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16784 = ir == 8'b11101110;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16785 = n16782 | n16784;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16787 = ir == 8'b11110110;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16788 = n16785 | n16787;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16790 = ir == 8'b11111110;
  // upstream/rtl/T80/T80_MCode:1497
  assign n16791 = n16788 | n16790;
  // upstream/rtl/T80/T80_MCode:1522
  assign n16793 = xy_state == 2'b00;
  // upstream/rtl/T80/T80_MCode:1523
  assign n16795 = mcycle == 3'b001;
  // upstream/rtl/T80/T80_MCode:1523
  assign n16798 = n16795 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:1523
  assign n16800 = n16795 ? 4'b1011 : n13813;
  // upstream/rtl/T80/T80_MCode:1523
  assign n16803 = n16795 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:1532
  assign n16804 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1533
  assign n16806 = n16804 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1533
  assign n16808 = n16804 == 31'b0000000000000000000000000000111;
  // upstream/rtl/T80/T80_MCode:1533
  assign n16809 = n16806 | n16808;
  // upstream/rtl/T80/T80_MCode:1535
  assign n16811 = n16804 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1541
  assign n16813 = n16804 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1532
  assign n16814 = {n16813, n16811, n16809};
  // upstream/rtl/T80/T80_MCode:1532
  always @*
    case (n16814)
      3'b100: n16816 = n13810;
      3'b010: n16816 = 3'b100;
      3'b001: n16816 = n13810;
      default: n16816 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1532
  always @*
    case (n16814)
      3'b100: n16819 = 1'b0;
      3'b010: n16819 = 1'b1;
      3'b001: n16819 = 1'b0;
      default: n16819 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1532
  always @*
    case (n16814)
      3'b100: n16821 = n13813;
      3'b010: n16821 = 4'b1011;
      3'b001: n16821 = n13813;
      default: n16821 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1532
  always @*
    case (n16814)
      3'b100: n16824 = 1'b0;
      3'b010: n16824 = 1'b1;
      3'b001: n16824 = 1'b0;
      default: n16824 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1532
  always @*
    case (n16814)
      3'b100: n16828 = 3'b111;
      3'b010: n16828 = 3'b010;
      3'b001: n16828 = 3'b010;
      default: n16828 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1532
  always @*
    case (n16814)
      3'b100: n16831 = 1'b1;
      3'b010: n16831 = 1'b0;
      3'b001: n16831 = 1'b0;
      default: n16831 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1522
  assign n16834 = n16793 ? 3'b001 : 3'b011;
  // upstream/rtl/T80/T80_MCode:1522
  assign n16835 = n16793 ? n13810 : n16816;
  // upstream/rtl/T80/T80_MCode:1522
  assign n16836 = n16793 ? n16798 : n16819;
  // upstream/rtl/T80/T80_MCode:1522
  assign n16837 = n16793 ? n16800 : n16821;
  // upstream/rtl/T80/T80_MCode:1522
  assign n16838 = n16793 ? n16803 : n16824;
  // upstream/rtl/T80/T80_MCode:1522
  assign n16840 = n16793 ? 3'b111 : n16828;
  // upstream/rtl/T80/T80_MCode:1522
  assign n16842 = n16793 ? 1'b0 : n16831;
  // upstream/rtl/T80/T80_MCode:1522
  assign n16845 = n16793 ? 1'b0 : 1'b1;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16847 = ir == 8'b10000000;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16849 = ir == 8'b10000001;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16850 = n16847 | n16849;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16852 = ir == 8'b10000010;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16853 = n16850 | n16852;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16855 = ir == 8'b10000011;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16856 = n16853 | n16855;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16858 = ir == 8'b10000100;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16859 = n16856 | n16858;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16861 = ir == 8'b10000101;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16862 = n16859 | n16861;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16864 = ir == 8'b10000111;
  // upstream/rtl/T80/T80_MCode:1513
  assign n16865 = n16862 | n16864;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16867 = ir == 8'b10001000;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16868 = n16865 | n16867;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16870 = ir == 8'b10001001;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16871 = n16868 | n16870;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16873 = ir == 8'b10001010;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16874 = n16871 | n16873;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16876 = ir == 8'b10001011;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16877 = n16874 | n16876;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16879 = ir == 8'b10001100;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16880 = n16877 | n16879;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16882 = ir == 8'b10001101;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16883 = n16880 | n16882;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16885 = ir == 8'b10001111;
  // upstream/rtl/T80/T80_MCode:1514
  assign n16886 = n16883 | n16885;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16888 = ir == 8'b10010000;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16889 = n16886 | n16888;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16891 = ir == 8'b10010001;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16892 = n16889 | n16891;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16894 = ir == 8'b10010010;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16895 = n16892 | n16894;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16897 = ir == 8'b10010011;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16898 = n16895 | n16897;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16900 = ir == 8'b10010100;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16901 = n16898 | n16900;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16903 = ir == 8'b10010101;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16904 = n16901 | n16903;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16906 = ir == 8'b10010111;
  // upstream/rtl/T80/T80_MCode:1515
  assign n16907 = n16904 | n16906;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16909 = ir == 8'b10011000;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16910 = n16907 | n16909;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16912 = ir == 8'b10011001;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16913 = n16910 | n16912;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16915 = ir == 8'b10011010;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16916 = n16913 | n16915;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16918 = ir == 8'b10011011;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16919 = n16916 | n16918;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16921 = ir == 8'b10011100;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16922 = n16919 | n16921;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16924 = ir == 8'b10011101;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16925 = n16922 | n16924;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16927 = ir == 8'b10011111;
  // upstream/rtl/T80/T80_MCode:1516
  assign n16928 = n16925 | n16927;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16930 = ir == 8'b10100000;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16931 = n16928 | n16930;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16933 = ir == 8'b10100001;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16934 = n16931 | n16933;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16936 = ir == 8'b10100010;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16937 = n16934 | n16936;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16939 = ir == 8'b10100011;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16940 = n16937 | n16939;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16942 = ir == 8'b10100100;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16943 = n16940 | n16942;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16945 = ir == 8'b10100101;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16946 = n16943 | n16945;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16948 = ir == 8'b10100111;
  // upstream/rtl/T80/T80_MCode:1517
  assign n16949 = n16946 | n16948;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16951 = ir == 8'b10101000;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16952 = n16949 | n16951;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16954 = ir == 8'b10101001;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16955 = n16952 | n16954;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16957 = ir == 8'b10101010;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16958 = n16955 | n16957;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16960 = ir == 8'b10101011;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16961 = n16958 | n16960;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16963 = ir == 8'b10101100;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16964 = n16961 | n16963;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16966 = ir == 8'b10101101;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16967 = n16964 | n16966;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16969 = ir == 8'b10101111;
  // upstream/rtl/T80/T80_MCode:1518
  assign n16970 = n16967 | n16969;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16972 = ir == 8'b10110000;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16973 = n16970 | n16972;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16975 = ir == 8'b10110001;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16976 = n16973 | n16975;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16978 = ir == 8'b10110010;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16979 = n16976 | n16978;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16981 = ir == 8'b10110011;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16982 = n16979 | n16981;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16984 = ir == 8'b10110100;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16985 = n16982 | n16984;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16987 = ir == 8'b10110101;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16988 = n16985 | n16987;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16990 = ir == 8'b10110111;
  // upstream/rtl/T80/T80_MCode:1519
  assign n16991 = n16988 | n16990;
  // upstream/rtl/T80/T80_MCode:1520
  assign n16993 = ir == 8'b10111000;
  // upstream/rtl/T80/T80_MCode:1520
  assign n16994 = n16991 | n16993;
  // upstream/rtl/T80/T80_MCode:1520
  assign n16996 = ir == 8'b10111001;
  // upstream/rtl/T80/T80_MCode:1520
  assign n16997 = n16994 | n16996;
  // upstream/rtl/T80/T80_MCode:1520
  assign n16999 = ir == 8'b10111010;
  // upstream/rtl/T80/T80_MCode:1520
  assign n17000 = n16997 | n16999;
  // upstream/rtl/T80/T80_MCode:1520
  assign n17002 = ir == 8'b10111011;
  // upstream/rtl/T80/T80_MCode:1520
  assign n17003 = n17000 | n17002;
  // upstream/rtl/T80/T80_MCode:1520
  assign n17005 = ir == 8'b10111100;
  // upstream/rtl/T80/T80_MCode:1520
  assign n17006 = n17003 | n17005;
  // upstream/rtl/T80/T80_MCode:1520
  assign n17008 = ir == 8'b10111101;
  // upstream/rtl/T80/T80_MCode:1520
  assign n17009 = n17006 | n17008;
  // upstream/rtl/T80/T80_MCode:1520
  assign n17011 = ir == 8'b10111111;
  // upstream/rtl/T80/T80_MCode:1520
  assign n17012 = n17009 | n17011;
  // upstream/rtl/T80/T80_MCode:1550
  assign n17013 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1551
  assign n17015 = n17013 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1551
  assign n17017 = n17013 == 31'b0000000000000000000000000000111;
  // upstream/rtl/T80/T80_MCode:1551
  assign n17018 = n17015 | n17017;
  // upstream/rtl/T80/T80_MCode:1553
  assign n17020 = n17013 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1559
  assign n17022 = n17013 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1550
  assign n17023 = {n17022, n17020, n17018};
  // upstream/rtl/T80/T80_MCode:1550
  always @*
    case (n17023)
      3'b100: n17025 = n13810;
      3'b010: n17025 = 3'b100;
      3'b001: n17025 = n13810;
      default: n17025 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1550
  always @*
    case (n17023)
      3'b100: n17028 = 1'b0;
      3'b010: n17028 = 1'b1;
      3'b001: n17028 = 1'b0;
      default: n17028 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1550
  always @*
    case (n17023)
      3'b100: n17030 = n13813;
      3'b010: n17030 = 4'b1011;
      3'b001: n17030 = n13813;
      default: n17030 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1550
  always @*
    case (n17023)
      3'b100: n17033 = 1'b0;
      3'b010: n17033 = 1'b1;
      3'b001: n17033 = 1'b0;
      default: n17033 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1550
  always @*
    case (n17023)
      3'b100: n17037 = 3'b111;
      3'b010: n17037 = 3'b010;
      3'b001: n17037 = 3'b010;
      default: n17037 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1550
  always @*
    case (n17023)
      3'b100: n17040 = 1'b1;
      3'b010: n17040 = 1'b0;
      3'b001: n17040 = 1'b0;
      default: n17040 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1547
  assign n17042 = ir == 8'b10000110;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17044 = ir == 8'b10001110;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17045 = n17042 | n17044;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17047 = ir == 8'b10010110;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17048 = n17045 | n17047;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17050 = ir == 8'b10011110;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17051 = n17048 | n17050;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17053 = ir == 8'b10100110;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17054 = n17051 | n17053;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17056 = ir == 8'b10101110;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17057 = n17054 | n17056;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17059 = ir == 8'b10110110;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17060 = n17057 | n17059;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17062 = ir == 8'b10111110;
  // upstream/rtl/T80/T80_MCode:1547
  assign n17063 = n17060 | n17062;
  // upstream/rtl/T80/T80_MCode:1359
  assign n17064 = {n17063, n17012, n16791, n16740, n16519, n16480, n16278, n16227};
  // upstream/rtl/T80/T80_MCode:1359
  always @*
    case (n17064)
      8'b10000000: n17070 = 3'b011;
      8'b01000000: n17070 = n16834;
      8'b00100000: n17070 = 3'b011;
      8'b00010000: n17070 = n16562;
      8'b00001000: n17070 = 3'b010;
      8'b00000100: n17070 = n16305;
      8'b00000010: n17070 = 3'b011;
      8'b00000001: n17070 = n16049;
      default: n17070 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1359
  always @*
    case (n17064)
      8'b10000000: n17072 = n17025;
      8'b01000000: n17072 = n16835;
      8'b00100000: n17072 = n16753;
      8'b00010000: n17072 = n16563;
      8'b00001000: n17072 = n16491;
      8'b00000100: n17072 = n16306;
      8'b00000010: n17072 = n16240;
      8'b00000001: n17072 = n16050;
      default: n17072 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1359
  always @*
    case (n17064)
      8'b10000000: n17075 = n17028;
      8'b01000000: n17075 = n16836;
      8'b00100000: n17075 = n16756;
      8'b00010000: n17075 = n16564;
      8'b00001000: n17075 = 1'b0;
      8'b00000100: n17075 = 1'b0;
      8'b00000010: n17075 = n16243;
      8'b00000001: n17075 = n16051;
      default: n17075 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1359
  always @*
    case (n17064)
      8'b10000000: n17077 = n16006;
      8'b01000000: n17077 = n16006;
      8'b00100000: n17077 = n16006;
      8'b00010000: n17077 = n16006;
      8'b00001000: n17077 = n16006;
      8'b00000100: n17077 = n16284;
      8'b00000010: n17077 = n16006;
      8'b00000001: n17077 = n16006;
      default: n17077 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1359
  always @*
    case (n17064)
      8'b10000000: n17079 = n17030;
      8'b01000000: n17079 = n16837;
      8'b00100000: n17079 = n16758;
      8'b00010000: n17079 = n16565;
      8'b00001000: n17079 = n16493;
      8'b00000100: n17079 = n16308;
      8'b00000010: n17079 = n16245;
      8'b00000001: n17079 = n16052;
      default: n17079 = 4'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1359
  always @*
    case (n17064)
      8'b10000000: n17082 = n17033;
      8'b01000000: n17082 = n16838;
      8'b00100000: n17082 = n16761;
      8'b00010000: n17082 = n16566;
      8'b00001000: n17082 = 1'b0;
      8'b00000100: n17082 = 1'b0;
      8'b00000010: n17082 = n16248;
      8'b00000001: n17082 = n16053;
      default: n17082 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1359
  always @*
    case (n17064)
      8'b10000000: n17084 = n17037;
      8'b01000000: n17084 = n16840;
      8'b00100000: n17084 = n16765;
      8'b00010000: n17084 = n16568;
      8'b00001000: n17084 = n16496;
      8'b00000100: n17084 = n16310;
      8'b00000010: n17084 = n16252;
      8'b00000001: n17084 = n16055;
      default: n17084 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1359
  always @*
    case (n17064)
      8'b10000000: n17087 = n17040;
      8'b01000000: n17087 = n16842;
      8'b00100000: n17087 = n16768;
      8'b00010000: n17087 = n16570;
      8'b00001000: n17087 = 1'b0;
      8'b00000100: n17087 = 1'b0;
      8'b00000010: n17087 = n16255;
      8'b00000001: n17087 = n16057;
      default: n17087 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1359
  always @*
    case (n17064)
      8'b10000000: n17090 = 1'b0;
      8'b01000000: n17090 = n16845;
      8'b00100000: n17090 = 1'b0;
      8'b00010000: n17090 = n16573;
      8'b00001000: n17090 = 1'b0;
      8'b00000100: n17090 = n16313;
      8'b00000010: n17090 = 1'b0;
      8'b00000001: n17090 = n16060;
      default: n17090 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1348
  assign n17092 = iset == 2'b01;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17094 = ir == 8'b00000000;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17096 = ir == 8'b00000001;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17097 = n17094 | n17096;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17099 = ir == 8'b00000010;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17100 = n17097 | n17099;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17102 = ir == 8'b00000011;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17103 = n17100 | n17102;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17105 = ir == 8'b00000100;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17106 = n17103 | n17105;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17108 = ir == 8'b00000101;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17109 = n17106 | n17108;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17111 = ir == 8'b00000110;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17112 = n17109 | n17111;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17114 = ir == 8'b00000111;
  // upstream/rtl/T80/T80_MCode:1574
  assign n17115 = n17112 | n17114;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17117 = ir == 8'b00001000;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17118 = n17115 | n17117;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17120 = ir == 8'b00001001;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17121 = n17118 | n17120;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17123 = ir == 8'b00001010;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17124 = n17121 | n17123;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17126 = ir == 8'b00001011;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17127 = n17124 | n17126;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17129 = ir == 8'b00001100;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17130 = n17127 | n17129;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17132 = ir == 8'b00001101;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17133 = n17130 | n17132;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17135 = ir == 8'b00001110;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17136 = n17133 | n17135;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17138 = ir == 8'b00001111;
  // upstream/rtl/T80/T80_MCode:1575
  assign n17139 = n17136 | n17138;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17141 = ir == 8'b00010000;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17142 = n17139 | n17141;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17144 = ir == 8'b00010001;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17145 = n17142 | n17144;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17147 = ir == 8'b00010010;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17148 = n17145 | n17147;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17150 = ir == 8'b00010011;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17151 = n17148 | n17150;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17153 = ir == 8'b00010100;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17154 = n17151 | n17153;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17156 = ir == 8'b00010101;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17157 = n17154 | n17156;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17159 = ir == 8'b00010110;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17160 = n17157 | n17159;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17162 = ir == 8'b00010111;
  // upstream/rtl/T80/T80_MCode:1576
  assign n17163 = n17160 | n17162;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17165 = ir == 8'b00011000;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17166 = n17163 | n17165;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17168 = ir == 8'b00011001;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17169 = n17166 | n17168;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17171 = ir == 8'b00011010;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17172 = n17169 | n17171;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17174 = ir == 8'b00011011;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17175 = n17172 | n17174;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17177 = ir == 8'b00011100;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17178 = n17175 | n17177;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17180 = ir == 8'b00011101;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17181 = n17178 | n17180;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17183 = ir == 8'b00011110;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17184 = n17181 | n17183;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17186 = ir == 8'b00011111;
  // upstream/rtl/T80/T80_MCode:1577
  assign n17187 = n17184 | n17186;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17189 = ir == 8'b00100000;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17190 = n17187 | n17189;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17192 = ir == 8'b00100001;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17193 = n17190 | n17192;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17195 = ir == 8'b00100010;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17196 = n17193 | n17195;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17198 = ir == 8'b00100011;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17199 = n17196 | n17198;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17201 = ir == 8'b00100100;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17202 = n17199 | n17201;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17204 = ir == 8'b00100101;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17205 = n17202 | n17204;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17207 = ir == 8'b00100110;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17208 = n17205 | n17207;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17210 = ir == 8'b00100111;
  // upstream/rtl/T80/T80_MCode:1578
  assign n17211 = n17208 | n17210;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17213 = ir == 8'b00101000;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17214 = n17211 | n17213;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17216 = ir == 8'b00101001;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17217 = n17214 | n17216;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17219 = ir == 8'b00101010;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17220 = n17217 | n17219;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17222 = ir == 8'b00101011;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17223 = n17220 | n17222;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17225 = ir == 8'b00101100;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17226 = n17223 | n17225;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17228 = ir == 8'b00101101;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17229 = n17226 | n17228;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17231 = ir == 8'b00101110;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17232 = n17229 | n17231;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17234 = ir == 8'b00101111;
  // upstream/rtl/T80/T80_MCode:1579
  assign n17235 = n17232 | n17234;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17237 = ir == 8'b00110000;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17238 = n17235 | n17237;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17240 = ir == 8'b00110001;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17241 = n17238 | n17240;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17243 = ir == 8'b00110010;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17244 = n17241 | n17243;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17246 = ir == 8'b00110011;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17247 = n17244 | n17246;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17249 = ir == 8'b00110100;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17250 = n17247 | n17249;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17252 = ir == 8'b00110101;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17253 = n17250 | n17252;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17255 = ir == 8'b00110110;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17256 = n17253 | n17255;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17258 = ir == 8'b00110111;
  // upstream/rtl/T80/T80_MCode:1580
  assign n17259 = n17256 | n17258;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17261 = ir == 8'b00111000;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17262 = n17259 | n17261;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17264 = ir == 8'b00111001;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17265 = n17262 | n17264;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17267 = ir == 8'b00111010;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17268 = n17265 | n17267;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17270 = ir == 8'b00111011;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17271 = n17268 | n17270;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17273 = ir == 8'b00111100;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17274 = n17271 | n17273;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17276 = ir == 8'b00111101;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17277 = n17274 | n17276;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17279 = ir == 8'b00111110;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17280 = n17277 | n17279;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17282 = ir == 8'b00111111;
  // upstream/rtl/T80/T80_MCode:1581
  assign n17283 = n17280 | n17282;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17285 = ir == 8'b10000000;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17286 = n17283 | n17285;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17288 = ir == 8'b10000001;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17289 = n17286 | n17288;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17291 = ir == 8'b10000010;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17292 = n17289 | n17291;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17294 = ir == 8'b10000011;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17295 = n17292 | n17294;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17297 = ir == 8'b10000100;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17298 = n17295 | n17297;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17300 = ir == 8'b10000101;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17301 = n17298 | n17300;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17303 = ir == 8'b10000110;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17304 = n17301 | n17303;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17306 = ir == 8'b10000111;
  // upstream/rtl/T80/T80_MCode:1584
  assign n17307 = n17304 | n17306;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17309 = ir == 8'b10001000;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17310 = n17307 | n17309;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17312 = ir == 8'b10001001;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17313 = n17310 | n17312;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17315 = ir == 8'b10001010;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17316 = n17313 | n17315;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17318 = ir == 8'b10001011;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17319 = n17316 | n17318;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17321 = ir == 8'b10001100;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17322 = n17319 | n17321;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17324 = ir == 8'b10001101;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17325 = n17322 | n17324;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17327 = ir == 8'b10001110;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17328 = n17325 | n17327;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17330 = ir == 8'b10001111;
  // upstream/rtl/T80/T80_MCode:1585
  assign n17331 = n17328 | n17330;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17333 = ir == 8'b10010000;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17334 = n17331 | n17333;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17336 = ir == 8'b10010001;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17337 = n17334 | n17336;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17339 = ir == 8'b10010010;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17340 = n17337 | n17339;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17342 = ir == 8'b10010011;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17343 = n17340 | n17342;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17345 = ir == 8'b10010100;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17346 = n17343 | n17345;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17348 = ir == 8'b10010101;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17349 = n17346 | n17348;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17351 = ir == 8'b10010110;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17352 = n17349 | n17351;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17354 = ir == 8'b10010111;
  // upstream/rtl/T80/T80_MCode:1586
  assign n17355 = n17352 | n17354;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17357 = ir == 8'b10011000;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17358 = n17355 | n17357;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17360 = ir == 8'b10011001;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17361 = n17358 | n17360;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17363 = ir == 8'b10011010;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17364 = n17361 | n17363;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17366 = ir == 8'b10011011;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17367 = n17364 | n17366;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17369 = ir == 8'b10011100;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17370 = n17367 | n17369;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17372 = ir == 8'b10011101;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17373 = n17370 | n17372;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17375 = ir == 8'b10011110;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17376 = n17373 | n17375;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17378 = ir == 8'b10011111;
  // upstream/rtl/T80/T80_MCode:1587
  assign n17379 = n17376 | n17378;
  // upstream/rtl/T80/T80_MCode:1588
  assign n17381 = ir == 8'b10100100;
  // upstream/rtl/T80/T80_MCode:1588
  assign n17382 = n17379 | n17381;
  // upstream/rtl/T80/T80_MCode:1588
  assign n17384 = ir == 8'b10100101;
  // upstream/rtl/T80/T80_MCode:1588
  assign n17385 = n17382 | n17384;
  // upstream/rtl/T80/T80_MCode:1588
  assign n17387 = ir == 8'b10100110;
  // upstream/rtl/T80/T80_MCode:1588
  assign n17388 = n17385 | n17387;
  // upstream/rtl/T80/T80_MCode:1588
  assign n17390 = ir == 8'b10100111;
  // upstream/rtl/T80/T80_MCode:1588
  assign n17391 = n17388 | n17390;
  // upstream/rtl/T80/T80_MCode:1589
  assign n17393 = ir == 8'b10101100;
  // upstream/rtl/T80/T80_MCode:1589
  assign n17394 = n17391 | n17393;
  // upstream/rtl/T80/T80_MCode:1589
  assign n17396 = ir == 8'b10101101;
  // upstream/rtl/T80/T80_MCode:1589
  assign n17397 = n17394 | n17396;
  // upstream/rtl/T80/T80_MCode:1589
  assign n17399 = ir == 8'b10101110;
  // upstream/rtl/T80/T80_MCode:1589
  assign n17400 = n17397 | n17399;
  // upstream/rtl/T80/T80_MCode:1589
  assign n17402 = ir == 8'b10101111;
  // upstream/rtl/T80/T80_MCode:1589
  assign n17403 = n17400 | n17402;
  // upstream/rtl/T80/T80_MCode:1590
  assign n17405 = ir == 8'b10110100;
  // upstream/rtl/T80/T80_MCode:1590
  assign n17406 = n17403 | n17405;
  // upstream/rtl/T80/T80_MCode:1590
  assign n17408 = ir == 8'b10110101;
  // upstream/rtl/T80/T80_MCode:1590
  assign n17409 = n17406 | n17408;
  // upstream/rtl/T80/T80_MCode:1590
  assign n17411 = ir == 8'b10110110;
  // upstream/rtl/T80/T80_MCode:1590
  assign n17412 = n17409 | n17411;
  // upstream/rtl/T80/T80_MCode:1590
  assign n17414 = ir == 8'b10110111;
  // upstream/rtl/T80/T80_MCode:1590
  assign n17415 = n17412 | n17414;
  // upstream/rtl/T80/T80_MCode:1591
  assign n17417 = ir == 8'b10111100;
  // upstream/rtl/T80/T80_MCode:1591
  assign n17418 = n17415 | n17417;
  // upstream/rtl/T80/T80_MCode:1591
  assign n17420 = ir == 8'b10111101;
  // upstream/rtl/T80/T80_MCode:1591
  assign n17421 = n17418 | n17420;
  // upstream/rtl/T80/T80_MCode:1591
  assign n17423 = ir == 8'b10111110;
  // upstream/rtl/T80/T80_MCode:1591
  assign n17424 = n17421 | n17423;
  // upstream/rtl/T80/T80_MCode:1591
  assign n17426 = ir == 8'b10111111;
  // upstream/rtl/T80/T80_MCode:1591
  assign n17427 = n17424 | n17426;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17429 = ir == 8'b11000000;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17430 = n17427 | n17429;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17432 = ir == 8'b11000001;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17433 = n17430 | n17432;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17435 = ir == 8'b11000010;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17436 = n17433 | n17435;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17438 = ir == 8'b11000011;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17439 = n17436 | n17438;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17441 = ir == 8'b11000100;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17442 = n17439 | n17441;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17444 = ir == 8'b11000101;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17445 = n17442 | n17444;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17447 = ir == 8'b11000110;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17448 = n17445 | n17447;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17450 = ir == 8'b11000111;
  // upstream/rtl/T80/T80_MCode:1592
  assign n17451 = n17448 | n17450;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17453 = ir == 8'b11001000;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17454 = n17451 | n17453;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17456 = ir == 8'b11001001;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17457 = n17454 | n17456;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17459 = ir == 8'b11001010;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17460 = n17457 | n17459;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17462 = ir == 8'b11001011;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17463 = n17460 | n17462;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17465 = ir == 8'b11001100;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17466 = n17463 | n17465;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17468 = ir == 8'b11001101;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17469 = n17466 | n17468;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17471 = ir == 8'b11001110;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17472 = n17469 | n17471;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17474 = ir == 8'b11001111;
  // upstream/rtl/T80/T80_MCode:1593
  assign n17475 = n17472 | n17474;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17477 = ir == 8'b11010000;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17478 = n17475 | n17477;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17480 = ir == 8'b11010001;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17481 = n17478 | n17480;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17483 = ir == 8'b11010010;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17484 = n17481 | n17483;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17486 = ir == 8'b11010011;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17487 = n17484 | n17486;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17489 = ir == 8'b11010100;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17490 = n17487 | n17489;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17492 = ir == 8'b11010101;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17493 = n17490 | n17492;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17495 = ir == 8'b11010110;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17496 = n17493 | n17495;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17498 = ir == 8'b11010111;
  // upstream/rtl/T80/T80_MCode:1594
  assign n17499 = n17496 | n17498;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17501 = ir == 8'b11011000;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17502 = n17499 | n17501;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17504 = ir == 8'b11011001;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17505 = n17502 | n17504;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17507 = ir == 8'b11011010;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17508 = n17505 | n17507;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17510 = ir == 8'b11011011;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17511 = n17508 | n17510;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17513 = ir == 8'b11011100;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17514 = n17511 | n17513;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17516 = ir == 8'b11011101;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17517 = n17514 | n17516;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17519 = ir == 8'b11011110;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17520 = n17517 | n17519;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17522 = ir == 8'b11011111;
  // upstream/rtl/T80/T80_MCode:1595
  assign n17523 = n17520 | n17522;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17525 = ir == 8'b11100000;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17526 = n17523 | n17525;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17528 = ir == 8'b11100001;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17529 = n17526 | n17528;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17531 = ir == 8'b11100010;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17532 = n17529 | n17531;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17534 = ir == 8'b11100011;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17535 = n17532 | n17534;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17537 = ir == 8'b11100100;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17538 = n17535 | n17537;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17540 = ir == 8'b11100101;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17541 = n17538 | n17540;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17543 = ir == 8'b11100110;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17544 = n17541 | n17543;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17546 = ir == 8'b11100111;
  // upstream/rtl/T80/T80_MCode:1596
  assign n17547 = n17544 | n17546;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17549 = ir == 8'b11101000;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17550 = n17547 | n17549;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17552 = ir == 8'b11101001;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17553 = n17550 | n17552;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17555 = ir == 8'b11101010;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17556 = n17553 | n17555;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17558 = ir == 8'b11101011;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17559 = n17556 | n17558;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17561 = ir == 8'b11101100;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17562 = n17559 | n17561;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17564 = ir == 8'b11101101;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17565 = n17562 | n17564;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17567 = ir == 8'b11101110;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17568 = n17565 | n17567;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17570 = ir == 8'b11101111;
  // upstream/rtl/T80/T80_MCode:1597
  assign n17571 = n17568 | n17570;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17573 = ir == 8'b11110000;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17574 = n17571 | n17573;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17576 = ir == 8'b11110001;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17577 = n17574 | n17576;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17579 = ir == 8'b11110010;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17580 = n17577 | n17579;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17582 = ir == 8'b11110011;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17583 = n17580 | n17582;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17585 = ir == 8'b11110100;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17586 = n17583 | n17585;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17588 = ir == 8'b11110101;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17589 = n17586 | n17588;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17591 = ir == 8'b11110110;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17592 = n17589 | n17591;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17594 = ir == 8'b11110111;
  // upstream/rtl/T80/T80_MCode:1598
  assign n17595 = n17592 | n17594;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17597 = ir == 8'b11111000;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17598 = n17595 | n17597;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17600 = ir == 8'b11111001;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17601 = n17598 | n17600;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17603 = ir == 8'b11111010;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17604 = n17601 | n17603;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17606 = ir == 8'b11111011;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17607 = n17604 | n17606;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17609 = ir == 8'b11111100;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17610 = n17607 | n17609;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17612 = ir == 8'b11111101;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17613 = n17610 | n17612;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17615 = ir == 8'b11111110;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17616 = n17613 | n17615;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17618 = ir == 8'b11111111;
  // upstream/rtl/T80/T80_MCode:1599
  assign n17619 = n17616 | n17618;
  // upstream/rtl/T80/T80_MCode:1601
  assign n17621 = ir == 8'b01111110;
  // upstream/rtl/T80/T80_MCode:1601
  assign n17623 = ir == 8'b01111111;
  // upstream/rtl/T80/T80_MCode:1601
  assign n17624 = n17621 | n17623;
  // upstream/rtl/T80/T80_MCode:1605
  assign n17626 = ir == 8'b01010111;
  // upstream/rtl/T80/T80_MCode:1609
  assign n17628 = ir == 8'b01011111;
  // upstream/rtl/T80/T80_MCode:1613
  assign n17630 = ir == 8'b01000111;
  // upstream/rtl/T80/T80_MCode:1617
  assign n17632 = ir == 8'b01001111;
  // upstream/rtl/T80/T80_MCode:1625
  assign n17633 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1626
  assign n17635 = n17633 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1629
  assign n17637 = n17633 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1635
  assign n17638 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1635
  assign n17640 = n17638 == 2'b11;
  // upstream/rtl/T80/T80_MCode:1638
  assign n17641 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1635
  assign n17643 = {n17641, 1'b1};
  // upstream/rtl/T80/T80_MCode:1635
  assign n17645 = n17640 ? 3'b000 : n17643;
  // upstream/rtl/T80/T80_MCode:1635
  assign n17648 = n17640 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:1633
  assign n17650 = n17633 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:1645
  assign n17651 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1645
  assign n17653 = n17651 == 2'b11;
  // upstream/rtl/T80/T80_MCode:1648
  assign n17654 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1645
  assign n17656 = {n17654, 1'b0};
  // upstream/rtl/T80/T80_MCode:1645
  assign n17658 = n17653 ? 3'b001 : n17656;
  // upstream/rtl/T80/T80_MCode:1645
  assign n17661 = n17653 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:1643
  assign n17663 = n17633 == 31'b0000000000000000000000000000101;
  // upstream/rtl/T80/T80_MCode:1625
  assign n17664 = {n17663, n17650, n17637, n17635};
  // upstream/rtl/T80/T80_MCode:1625
  always @*
    case (n17664)
      4'b1000: n17668 = 1'b0;
      4'b0100: n17668 = 1'b0;
      4'b0010: n17668 = 1'b1;
      4'b0001: n17668 = 1'b1;
      default: n17668 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1625
  always @*
    case (n17664)
      4'b1000: n17671 = 1'b0;
      4'b0100: n17671 = 1'b1;
      4'b0010: n17671 = 1'b0;
      4'b0001: n17671 = 1'b0;
      default: n17671 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1625
  always @*
    case (n17664)
      4'b1000: n17675 = 1'b1;
      4'b0100: n17675 = 1'b1;
      4'b0010: n17675 = 1'b0;
      4'b0001: n17675 = 1'b0;
      default: n17675 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1625
  always @*
    case (n17664)
      4'b1000: n17677 = n17658;
      4'b0100: n17677 = n17645;
      4'b0010: n17677 = 3'b000;
      4'b0001: n17677 = 3'b000;
      default: n17677 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1625
  always @*
    case (n17664)
      4'b1000: n17679 = n17661;
      4'b0100: n17679 = n17648;
      4'b0010: n17679 = 1'b0;
      4'b0001: n17679 = 1'b0;
      default: n17679 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1625
  always @*
    case (n17664)
      4'b1000: n17683 = 3'b111;
      4'b0100: n17683 = 3'b110;
      4'b0010: n17683 = 3'b110;
      4'b0001: n17683 = 3'b111;
      default: n17683 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1625
  always @*
    case (n17664)
      4'b1000: n17686 = 1'b0;
      4'b0100: n17686 = 1'b0;
      4'b0010: n17686 = 1'b0;
      4'b0001: n17686 = 1'b1;
      default: n17686 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1625
  always @*
    case (n17664)
      4'b1000: n17689 = 1'b0;
      4'b0100: n17689 = 1'b0;
      4'b0010: n17689 = 1'b1;
      4'b0001: n17689 = 1'b0;
      default: n17689 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1622
  assign n17691 = ir == 8'b01001011;
  // upstream/rtl/T80/T80_MCode:1622
  assign n17693 = ir == 8'b01011011;
  // upstream/rtl/T80/T80_MCode:1622
  assign n17694 = n17691 | n17693;
  // upstream/rtl/T80/T80_MCode:1622
  assign n17696 = ir == 8'b01101011;
  // upstream/rtl/T80/T80_MCode:1622
  assign n17697 = n17694 | n17696;
  // upstream/rtl/T80/T80_MCode:1622
  assign n17699 = ir == 8'b01111011;
  // upstream/rtl/T80/T80_MCode:1622
  assign n17700 = n17697 | n17699;
  // upstream/rtl/T80/T80_MCode:1656
  assign n17701 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1657
  assign n17703 = n17701 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1664
  assign n17704 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1664
  assign n17706 = n17704 == 2'b11;
  // upstream/rtl/T80/T80_MCode:1667
  assign n17707 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1664
  assign n17710 = {1'b0, n17707, 1'b1};
  // upstream/rtl/T80/T80_MCode:1664
  assign n17712 = n17706 ? 4'b1000 : n17710;
  // upstream/rtl/T80/T80_MCode:1660
  assign n17714 = n17701 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1675
  assign n17715 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1675
  assign n17717 = n17715 == 2'b11;
  // upstream/rtl/T80/T80_MCode:1678
  assign n17718 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1675
  assign n17721 = {1'b0, n17718, 1'b0};
  // upstream/rtl/T80/T80_MCode:1675
  assign n17723 = n17717 ? 4'b1001 : n17721;
  // upstream/rtl/T80/T80_MCode:1671
  assign n17725 = n17701 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:1682
  assign n17727 = n17701 == 31'b0000000000000000000000000000101;
  // upstream/rtl/T80/T80_MCode:1656
  assign n17728 = {n17727, n17725, n17714, n17703};
  // upstream/rtl/T80/T80_MCode:1656
  always @*
    case (n17728)
      4'b1000: n17732 = 1'b0;
      4'b0100: n17732 = 1'b0;
      4'b0010: n17732 = 1'b1;
      4'b0001: n17732 = 1'b1;
      default: n17732 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1656
  always @*
    case (n17728)
      4'b1000: n17735 = 1'b0;
      4'b0100: n17735 = 1'b1;
      4'b0010: n17735 = 1'b0;
      4'b0001: n17735 = 1'b0;
      default: n17735 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1656
  always @*
    case (n17728)
      4'b1000: n17737 = 4'b0000;
      4'b0100: n17737 = n17723;
      4'b0010: n17737 = n17712;
      4'b0001: n17737 = 4'b0000;
      default: n17737 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1656
  always @*
    case (n17728)
      4'b1000: n17741 = 3'b111;
      4'b0100: n17741 = 3'b110;
      4'b0010: n17741 = 3'b110;
      4'b0001: n17741 = 3'b111;
      default: n17741 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1656
  always @*
    case (n17728)
      4'b1000: n17744 = 1'b0;
      4'b0100: n17744 = 1'b0;
      4'b0010: n17744 = 1'b0;
      4'b0001: n17744 = 1'b1;
      default: n17744 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1656
  always @*
    case (n17728)
      4'b1000: n17747 = 1'b0;
      4'b0100: n17747 = 1'b0;
      4'b0010: n17747 = 1'b1;
      4'b0001: n17747 = 1'b0;
      default: n17747 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1656
  always @*
    case (n17728)
      4'b1000: n17751 = 1'b1;
      4'b0100: n17751 = 1'b1;
      4'b0010: n17751 = 1'b0;
      4'b0001: n17751 = 1'b0;
      default: n17751 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1653
  assign n17753 = ir == 8'b01000011;
  // upstream/rtl/T80/T80_MCode:1653
  assign n17755 = ir == 8'b01010011;
  // upstream/rtl/T80/T80_MCode:1653
  assign n17756 = n17753 | n17755;
  // upstream/rtl/T80/T80_MCode:1653
  assign n17758 = ir == 8'b01100011;
  // upstream/rtl/T80/T80_MCode:1653
  assign n17759 = n17756 | n17758;
  // upstream/rtl/T80/T80_MCode:1653
  assign n17761 = ir == 8'b01110011;
  // upstream/rtl/T80/T80_MCode:1653
  assign n17762 = n17759 | n17761;
  // upstream/rtl/T80/T80_MCode:1689
  assign n17763 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1690
  assign n17765 = n17763 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1698
  assign n17767 = ir[3]; // extract
  // upstream/rtl/T80/T80_MCode:1698
  assign n17768 = ~n17767;
  // upstream/rtl/T80/T80_MCode:1698
  assign n17771 = n17768 ? 4'b0110 : 4'b1110;
  // upstream/rtl/T80/T80_MCode:1693
  assign n17773 = n17763 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1707
  assign n17774 = ir[3]; // extract
  // upstream/rtl/T80/T80_MCode:1707
  assign n17775 = ~n17774;
  // upstream/rtl/T80/T80_MCode:1707
  assign n17778 = n17775 ? 4'b0101 : 4'b1101;
  // upstream/rtl/T80/T80_MCode:1703
  assign n17780 = n17763 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1712
  assign n17782 = n17763 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:1689
  assign n17783 = {n17782, n17780, n17773, n17765};
  // upstream/rtl/T80/T80_MCode:1689
  always @*
    case (n17783)
      4'b1000: n17786 = 3'b101;
      4'b0100: n17786 = 3'b101;
      4'b0010: n17786 = n13810;
      4'b0001: n17786 = n13810;
      default: n17786 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1689
  always @*
    case (n17783)
      4'b1000: n17789 = 4'b0000;
      4'b0100: n17789 = n17778;
      4'b0010: n17789 = n17771;
      4'b0001: n17789 = 4'b1100;
      default: n17789 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1689
  always @*
    case (n17783)
      4'b1000: n17791 = 3'b000;
      4'b0100: n17791 = 3'b000;
      4'b0010: n17791 = 3'b111;
      4'b0001: n17791 = 3'b000;
      default: n17791 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1689
  always @*
    case (n17783)
      4'b1000: n17794 = 4'b0000;
      4'b0100: n17794 = 4'b0000;
      4'b0010: n17794 = 4'b0110;
      4'b0001: n17794 = 4'b0000;
      default: n17794 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1689
  always @*
    case (n17783)
      4'b1000: n17796 = n13813;
      4'b0100: n17796 = n13813;
      4'b0010: n17796 = 4'b0000;
      4'b0001: n17796 = n13813;
      default: n17796 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1689
  always @*
    case (n17783)
      4'b1000: n17800 = 3'b111;
      4'b0100: n17800 = 3'b111;
      4'b0010: n17800 = 3'b001;
      4'b0001: n17800 = 3'b010;
      default: n17800 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1689
  always @*
    case (n17783)
      4'b1000: n17803 = 1'b0;
      4'b0100: n17803 = 1'b1;
      4'b0010: n17803 = 1'b0;
      4'b0001: n17803 = 1'b0;
      default: n17803 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1689
  always @*
    case (n17783)
      4'b1000: n17806 = 1'b1;
      4'b0100: n17806 = 1'b0;
      4'b0010: n17806 = 1'b0;
      4'b0001: n17806 = 1'b0;
      default: n17806 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1689
  always @*
    case (n17783)
      4'b1000: n17809 = 1'b0;
      4'b0100: n17809 = 1'b1;
      4'b0010: n17809 = 1'b0;
      4'b0001: n17809 = 1'b0;
      default: n17809 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1686
  assign n17811 = ir == 8'b10100000;
  // upstream/rtl/T80/T80_MCode:1686
  assign n17813 = ir == 8'b10101000;
  // upstream/rtl/T80/T80_MCode:1686
  assign n17814 = n17811 | n17813;
  // upstream/rtl/T80/T80_MCode:1686
  assign n17816 = ir == 8'b10110000;
  // upstream/rtl/T80/T80_MCode:1686
  assign n17817 = n17814 | n17816;
  // upstream/rtl/T80/T80_MCode:1686
  assign n17819 = ir == 8'b10111000;
  // upstream/rtl/T80/T80_MCode:1686
  assign n17820 = n17817 | n17819;
  // upstream/rtl/T80/T80_MCode:1720
  assign n17821 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1721
  assign n17823 = n17821 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1730
  assign n17825 = ir[3]; // extract
  // upstream/rtl/T80/T80_MCode:1730
  assign n17826 = ~n17825;
  // upstream/rtl/T80/T80_MCode:1730
  assign n17829 = n17826 ? 4'b0110 : 4'b1110;
  // upstream/rtl/T80/T80_MCode:1724
  assign n17831 = n17821 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1735
  assign n17833 = n17821 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1739
  assign n17835 = n17821 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:1720
  assign n17836 = {n17835, n17833, n17831, n17823};
  // upstream/rtl/T80/T80_MCode:1720
  always @*
    case (n17836)
      4'b1000: n17839 = 3'b101;
      4'b0100: n17839 = 3'b101;
      4'b0010: n17839 = n13810;
      4'b0001: n17839 = n13810;
      default: n17839 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1720
  always @*
    case (n17836)
      4'b1000: n17842 = 4'b0000;
      4'b0100: n17842 = 4'b0000;
      4'b0010: n17842 = n17829;
      4'b0001: n17842 = 4'b1100;
      default: n17842 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1720
  always @*
    case (n17836)
      4'b1000: n17844 = 3'b000;
      4'b0100: n17844 = 3'b000;
      4'b0010: n17844 = 3'b111;
      4'b0001: n17844 = 3'b000;
      default: n17844 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1720
  always @*
    case (n17836)
      4'b1000: n17847 = 4'b0000;
      4'b0100: n17847 = 4'b0000;
      4'b0010: n17847 = 4'b0110;
      4'b0001: n17847 = 4'b0000;
      default: n17847 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1720
  always @*
    case (n17836)
      4'b1000: n17849 = n13813;
      4'b0100: n17849 = n13813;
      4'b0010: n17849 = 4'b0111;
      4'b0001: n17849 = n13813;
      default: n17849 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1720
  always @*
    case (n17836)
      4'b1000: n17852 = 1'b0;
      4'b0100: n17852 = 1'b0;
      4'b0010: n17852 = 1'b1;
      4'b0001: n17852 = 1'b0;
      default: n17852 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1720
  always @*
    case (n17836)
      4'b1000: n17855 = 1'b0;
      4'b0100: n17855 = 1'b0;
      4'b0010: n17855 = 1'b1;
      4'b0001: n17855 = 1'b0;
      default: n17855 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1720
  always @*
    case (n17836)
      4'b1000: n17858 = 3'b111;
      4'b0100: n17858 = 3'b111;
      4'b0010: n17858 = 3'b111;
      4'b0001: n17858 = 3'b010;
      default: n17858 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1720
  always @*
    case (n17836)
      4'b1000: n17861 = 1'b0;
      4'b0100: n17861 = 1'b1;
      4'b0010: n17861 = 1'b0;
      4'b0001: n17861 = 1'b0;
      default: n17861 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1720
  always @*
    case (n17836)
      4'b1000: n17865 = 1'b1;
      4'b0100: n17865 = 1'b1;
      4'b0010: n17865 = 1'b0;
      4'b0001: n17865 = 1'b0;
      default: n17865 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1717
  assign n17867 = ir == 8'b10100001;
  // upstream/rtl/T80/T80_MCode:1717
  assign n17869 = ir == 8'b10101001;
  // upstream/rtl/T80/T80_MCode:1717
  assign n17870 = n17867 | n17869;
  // upstream/rtl/T80/T80_MCode:1717
  assign n17872 = ir == 8'b10110001;
  // upstream/rtl/T80/T80_MCode:1717
  assign n17873 = n17870 | n17872;
  // upstream/rtl/T80/T80_MCode:1717
  assign n17875 = ir == 8'b10111001;
  // upstream/rtl/T80/T80_MCode:1717
  assign n17876 = n17873 | n17875;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17878 = ir == 8'b01000100;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17880 = ir == 8'b01001100;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17881 = n17878 | n17880;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17883 = ir == 8'b01010100;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17884 = n17881 | n17883;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17886 = ir == 8'b01011100;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17887 = n17884 | n17886;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17889 = ir == 8'b01100100;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17890 = n17887 | n17889;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17892 = ir == 8'b01101100;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17893 = n17890 | n17892;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17895 = ir == 8'b01110100;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17896 = n17893 | n17895;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17898 = ir == 8'b01111100;
  // upstream/rtl/T80/T80_MCode:1744
  assign n17899 = n17896 | n17898;
  // upstream/rtl/T80/T80_MCode:1751
  assign n17901 = ir == 8'b01000110;
  // upstream/rtl/T80/T80_MCode:1751
  assign n17903 = ir == 8'b01001110;
  // upstream/rtl/T80/T80_MCode:1751
  assign n17904 = n17901 | n17903;
  // upstream/rtl/T80/T80_MCode:1751
  assign n17906 = ir == 8'b01100110;
  // upstream/rtl/T80/T80_MCode:1751
  assign n17907 = n17904 | n17906;
  // upstream/rtl/T80/T80_MCode:1751
  assign n17909 = ir == 8'b01101110;
  // upstream/rtl/T80/T80_MCode:1751
  assign n17910 = n17907 | n17909;
  // upstream/rtl/T80/T80_MCode:1754
  assign n17912 = ir == 8'b01010110;
  // upstream/rtl/T80/T80_MCode:1754
  assign n17914 = ir == 8'b01110110;
  // upstream/rtl/T80/T80_MCode:1754
  assign n17915 = n17912 | n17914;
  // upstream/rtl/T80/T80_MCode:1757
  assign n17917 = ir == 8'b01011110;
  // upstream/rtl/T80/T80_MCode:1757
  assign n17919 = ir == 8'b01110111;
  // upstream/rtl/T80/T80_MCode:1757
  assign n17920 = n17917 | n17919;
  // upstream/rtl/T80/T80_MCode:1764
  assign n17921 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1771
  assign n17923 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1771
  assign n17924 = {29'b0, n17923};  // uext
  // upstream/rtl/T80/T80_MCode:1773
  assign n17925 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1772
  assign n17928 = n17924 == 31'b0000000000000000000000000000000;
  // upstream/rtl/T80/T80_MCode:1772
  assign n17930 = n17924 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1772
  assign n17931 = n17928 | n17930;
  // upstream/rtl/T80/T80_MCode:1772
  assign n17933 = n17924 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1772
  assign n17934 = n17931 | n17933;
  // upstream/rtl/T80/T80_MCode:1771
  always @*
    case (n17934)
      1'b1: n17936 = 1'b1;
      default: n17936 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1771
  always @*
    case (n17934)
      1'b1: n17938 = n17925;
      default: n17938 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1771
  always @*
    case (n17934)
      1'b1: n17941 = 1'b0;
      default: n17941 = 1'b1;
    endcase
  // upstream/rtl/T80/T80_MCode:1765
  assign n17943 = n17921 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1786
  assign n17945 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1786
  assign n17946 = {29'b0, n17945};  // uext
  // upstream/rtl/T80/T80_MCode:1788
  assign n17947 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1787
  assign n17950 = n17946 == 31'b0000000000000000000000000000000;
  // upstream/rtl/T80/T80_MCode:1787
  assign n17952 = n17946 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1787
  assign n17953 = n17950 | n17952;
  // upstream/rtl/T80/T80_MCode:1787
  assign n17955 = n17946 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1787
  assign n17956 = n17953 | n17955;
  // upstream/rtl/T80/T80_MCode:1786
  always @*
    case (n17956)
      1'b1: n17958 = 1'b0;
      default: n17958 = 1'b1;
    endcase
  // upstream/rtl/T80/T80_MCode:1786
  always @*
    case (n17956)
      1'b1: n17960 = n17947;
      default: n17960 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1786
  always @*
    case (n17956)
      1'b1: n17963 = 1'b0;
      default: n17963 = 1'b1;
    endcase
  // upstream/rtl/T80/T80_MCode:1780
  assign n17965 = n17921 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1764
  assign n17966 = {n17965, n17943};
  // upstream/rtl/T80/T80_MCode:1764
  always @*
    case (n17966)
      2'b10: n17968 = n13810;
      2'b01: n17968 = 3'b100;
      default: n17968 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1764
  always @*
    case (n17966)
      2'b10: n17972 = 1'b1;
      2'b01: n17972 = 1'b1;
      default: n17972 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1764
  always @*
    case (n17966)
      2'b10: n17974 = 3'b100;
      2'b01: n17974 = 3'b101;
      default: n17974 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1764
  always @*
    case (n17966)
      2'b10: n17976 = n17958;
      2'b01: n17976 = n17936;
      default: n17976 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1764
  always @*
    case (n17966)
      2'b10: n17978 = n17960;
      2'b01: n17978 = n17938;
      default: n17978 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1764
  always @*
    case (n17966)
      2'b10: n17980 = n17963;
      2'b01: n17980 = n17941;
      default: n17980 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1764
  always @*
    case (n17966)
      2'b10: n17983 = 4'b0001;
      2'b01: n17983 = 4'b0001;
      default: n17983 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1764
  always @*
    case (n17966)
      2'b10: n17987 = 1'b1;
      2'b01: n17987 = 1'b1;
      default: n17987 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1764
  always @*
    case (n17966)
      2'b10: n17990 = 2'b00;
      2'b01: n17990 = 2'b11;
      default: n17990 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1764
  always @*
    case (n17966)
      2'b10: n17994 = 1'b1;
      2'b01: n17994 = 1'b1;
      default: n17994 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1761
  assign n17996 = ir == 8'b01001010;
  // upstream/rtl/T80/T80_MCode:1761
  assign n17998 = ir == 8'b01011010;
  // upstream/rtl/T80/T80_MCode:1761
  assign n17999 = n17996 | n17998;
  // upstream/rtl/T80/T80_MCode:1761
  assign n18001 = ir == 8'b01101010;
  // upstream/rtl/T80/T80_MCode:1761
  assign n18002 = n17999 | n18001;
  // upstream/rtl/T80/T80_MCode:1761
  assign n18004 = ir == 8'b01111010;
  // upstream/rtl/T80/T80_MCode:1761
  assign n18005 = n18002 | n18004;
  // upstream/rtl/T80/T80_MCode:1798
  assign n18006 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1805
  assign n18008 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1805
  assign n18009 = {29'b0, n18008};  // uext
  // upstream/rtl/T80/T80_MCode:1807
  assign n18010 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1806
  assign n18013 = n18009 == 31'b0000000000000000000000000000000;
  // upstream/rtl/T80/T80_MCode:1806
  assign n18015 = n18009 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1806
  assign n18016 = n18013 | n18015;
  // upstream/rtl/T80/T80_MCode:1806
  assign n18018 = n18009 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1806
  assign n18019 = n18016 | n18018;
  // upstream/rtl/T80/T80_MCode:1805
  always @*
    case (n18019)
      1'b1: n18021 = 1'b1;
      default: n18021 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1805
  always @*
    case (n18019)
      1'b1: n18023 = n18010;
      default: n18023 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1805
  always @*
    case (n18019)
      1'b1: n18026 = 1'b0;
      default: n18026 = 1'b1;
    endcase
  // upstream/rtl/T80/T80_MCode:1799
  assign n18028 = n18006 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1820
  assign n18030 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1820
  assign n18031 = {29'b0, n18030};  // uext
  // upstream/rtl/T80/T80_MCode:1822
  assign n18032 = ir[5:4]; // extract
  // upstream/rtl/T80/T80_MCode:1821
  assign n18034 = n18031 == 31'b0000000000000000000000000000000;
  // upstream/rtl/T80/T80_MCode:1821
  assign n18036 = n18031 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1821
  assign n18037 = n18034 | n18036;
  // upstream/rtl/T80/T80_MCode:1821
  assign n18039 = n18031 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1821
  assign n18040 = n18037 | n18039;
  // upstream/rtl/T80/T80_MCode:1820
  always @*
    case (n18040)
      1'b1: n18043 = 1'b0;
      default: n18043 = 1'b1;
    endcase
  // upstream/rtl/T80/T80_MCode:1820
  always @*
    case (n18040)
      1'b1: n18045 = n18032;
      default: n18045 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1820
  always @*
    case (n18040)
      1'b1: n18048 = 1'b0;
      default: n18048 = 1'b1;
    endcase
  // upstream/rtl/T80/T80_MCode:1814
  assign n18050 = n18006 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1798
  assign n18051 = {n18050, n18028};
  // upstream/rtl/T80/T80_MCode:1798
  always @*
    case (n18051)
      2'b10: n18053 = n13810;
      2'b01: n18053 = 3'b100;
      default: n18053 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1798
  always @*
    case (n18051)
      2'b10: n18057 = 1'b1;
      2'b01: n18057 = 1'b1;
      default: n18057 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1798
  always @*
    case (n18051)
      2'b10: n18059 = 3'b100;
      2'b01: n18059 = 3'b101;
      default: n18059 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1798
  always @*
    case (n18051)
      2'b10: n18061 = n18043;
      2'b01: n18061 = n18021;
      default: n18061 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1798
  always @*
    case (n18051)
      2'b10: n18063 = n18045;
      2'b01: n18063 = n18023;
      default: n18063 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1798
  always @*
    case (n18051)
      2'b10: n18065 = n18048;
      2'b01: n18065 = n18026;
      default: n18065 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1798
  always @*
    case (n18051)
      2'b10: n18068 = 4'b0011;
      2'b01: n18068 = 4'b0011;
      default: n18068 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1798
  always @*
    case (n18051)
      2'b10: n18072 = 1'b1;
      2'b01: n18072 = 1'b1;
      default: n18072 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1798
  always @*
    case (n18051)
      2'b10: n18075 = 2'b00;
      2'b01: n18075 = 2'b11;
      default: n18075 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1798
  always @*
    case (n18051)
      2'b10: n18079 = 1'b1;
      2'b01: n18079 = 1'b1;
      default: n18079 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1795
  assign n18081 = ir == 8'b01000010;
  // upstream/rtl/T80/T80_MCode:1795
  assign n18083 = ir == 8'b01010010;
  // upstream/rtl/T80/T80_MCode:1795
  assign n18084 = n18081 | n18083;
  // upstream/rtl/T80/T80_MCode:1795
  assign n18086 = ir == 8'b01100010;
  // upstream/rtl/T80/T80_MCode:1795
  assign n18087 = n18084 | n18086;
  // upstream/rtl/T80/T80_MCode:1795
  assign n18089 = ir == 8'b01110010;
  // upstream/rtl/T80/T80_MCode:1795
  assign n18090 = n18087 | n18089;
  // upstream/rtl/T80/T80_MCode:1831
  assign n18091 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1832
  assign n18093 = n18091 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1834
  assign n18097 = n18091 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1840
  assign n18099 = n18091 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1845
  assign n18101 = n18091 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:1831
  assign n18102 = {n18101, n18099, n18097, n18093};
  // upstream/rtl/T80/T80_MCode:1831
  always @*
    case (n18102)
      4'b1000: n18104 = n13810;
      4'b0100: n18104 = 3'b100;
      4'b0010: n18104 = n13810;
      4'b0001: n18104 = n13810;
      default: n18104 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1831
  always @*
    case (n18102)
      4'b1000: n18107 = 1'b0;
      4'b0100: n18107 = 1'b0;
      4'b0010: n18107 = 1'b1;
      4'b0001: n18107 = 1'b0;
      default: n18107 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1831
  always @*
    case (n18102)
      4'b1000: n18109 = 3'b000;
      4'b0100: n18109 = 3'b000;
      4'b0010: n18109 = 3'b111;
      4'b0001: n18109 = 3'b000;
      default: n18109 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1831
  always @*
    case (n18102)
      4'b1000: n18111 = 3'b000;
      4'b0100: n18111 = 3'b000;
      4'b0010: n18111 = 3'b110;
      4'b0001: n18111 = 3'b000;
      default: n18111 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1831
  always @*
    case (n18102)
      4'b1000: n18113 = n13813;
      4'b0100: n18113 = n13813;
      4'b0010: n18113 = 4'b1101;
      4'b0001: n18113 = n13813;
      default: n18113 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1831
  always @*
    case (n18102)
      4'b1000: n18116 = 1'b0;
      4'b0100: n18116 = 1'b0;
      4'b0010: n18116 = 1'b1;
      4'b0001: n18116 = 1'b0;
      default: n18116 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1831
  always @*
    case (n18102)
      4'b1000: n18120 = 3'b111;
      4'b0100: n18120 = 3'b010;
      4'b0010: n18120 = 3'b111;
      4'b0001: n18120 = 3'b010;
      default: n18120 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1831
  always @*
    case (n18102)
      4'b1000: n18123 = 1'b0;
      4'b0100: n18123 = 1'b1;
      4'b0010: n18123 = 1'b0;
      4'b0001: n18123 = 1'b0;
      default: n18123 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1831
  always @*
    case (n18102)
      4'b1000: n18126 = 1'b0;
      4'b0100: n18126 = 1'b1;
      4'b0010: n18126 = 1'b0;
      4'b0001: n18126 = 1'b0;
      default: n18126 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1831
  always @*
    case (n18102)
      4'b1000: n18129 = 1'b1;
      4'b0100: n18129 = 1'b0;
      4'b0010: n18129 = 1'b0;
      4'b0001: n18129 = 1'b0;
      default: n18129 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1828
  assign n18131 = ir == 8'b01101111;
  // upstream/rtl/T80/T80_MCode:1852
  assign n18132 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1853
  assign n18134 = n18132 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1855
  assign n18138 = n18132 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1861
  assign n18140 = n18132 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1866
  assign n18142 = n18132 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:1852
  assign n18143 = {n18142, n18140, n18138, n18134};
  // upstream/rtl/T80/T80_MCode:1852
  always @*
    case (n18143)
      4'b1000: n18145 = n13810;
      4'b0100: n18145 = 3'b100;
      4'b0010: n18145 = n13810;
      4'b0001: n18145 = n13810;
      default: n18145 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1852
  always @*
    case (n18143)
      4'b1000: n18148 = 1'b0;
      4'b0100: n18148 = 1'b0;
      4'b0010: n18148 = 1'b1;
      4'b0001: n18148 = 1'b0;
      default: n18148 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1852
  always @*
    case (n18143)
      4'b1000: n18150 = 3'b000;
      4'b0100: n18150 = 3'b000;
      4'b0010: n18150 = 3'b111;
      4'b0001: n18150 = 3'b000;
      default: n18150 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1852
  always @*
    case (n18143)
      4'b1000: n18152 = 3'b000;
      4'b0100: n18152 = 3'b000;
      4'b0010: n18152 = 3'b110;
      4'b0001: n18152 = 3'b000;
      default: n18152 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1852
  always @*
    case (n18143)
      4'b1000: n18154 = n13813;
      4'b0100: n18154 = n13813;
      4'b0010: n18154 = 4'b1110;
      4'b0001: n18154 = n13813;
      default: n18154 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1852
  always @*
    case (n18143)
      4'b1000: n18157 = 1'b0;
      4'b0100: n18157 = 1'b0;
      4'b0010: n18157 = 1'b1;
      4'b0001: n18157 = 1'b0;
      default: n18157 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1852
  always @*
    case (n18143)
      4'b1000: n18161 = 3'b111;
      4'b0100: n18161 = 3'b010;
      4'b0010: n18161 = 3'b111;
      4'b0001: n18161 = 3'b010;
      default: n18161 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1852
  always @*
    case (n18143)
      4'b1000: n18164 = 1'b0;
      4'b0100: n18164 = 1'b1;
      4'b0010: n18164 = 1'b0;
      4'b0001: n18164 = 1'b0;
      default: n18164 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1852
  always @*
    case (n18143)
      4'b1000: n18167 = 1'b0;
      4'b0100: n18167 = 1'b1;
      4'b0010: n18167 = 1'b0;
      4'b0001: n18167 = 1'b0;
      default: n18167 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1852
  always @*
    case (n18143)
      4'b1000: n18170 = 1'b1;
      4'b0100: n18170 = 1'b0;
      4'b0010: n18170 = 1'b0;
      4'b0001: n18170 = 1'b0;
      default: n18170 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1849
  assign n18172 = ir == 8'b01100111;
  // upstream/rtl/T80/T80_MCode:1873
  assign n18173 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1874
  assign n18175 = n18173 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1876
  assign n18177 = n18173 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1880
  assign n18179 = n18173 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1873
  assign n18180 = {n18179, n18177, n18175};
  // upstream/rtl/T80/T80_MCode:1873
  always @*
    case (n18180)
      3'b100: n18184 = 4'b0111;
      3'b010: n18184 = 4'b0111;
      3'b001: n18184 = 4'b0000;
      default: n18184 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1873
  always @*
    case (n18180)
      3'b100: n18188 = 3'b111;
      3'b010: n18188 = 3'b101;
      3'b001: n18188 = 3'b101;
      default: n18188 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1873
  always @*
    case (n18180)
      3'b100: n18191 = 1'b1;
      3'b010: n18191 = 1'b0;
      3'b001: n18191 = 1'b0;
      default: n18191 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1873
  always @*
    case (n18180)
      3'b100: n18194 = 1'b0;
      3'b010: n18194 = 1'b1;
      3'b001: n18194 = 1'b0;
      default: n18194 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1873
  always @*
    case (n18180)
      3'b100: n18197 = 1'b1;
      3'b010: n18197 = 1'b0;
      3'b001: n18197 = 1'b0;
      default: n18197 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1873
  always @*
    case (n18180)
      3'b100: n18200 = 1'b1;
      3'b010: n18200 = 1'b0;
      3'b001: n18200 = 1'b0;
      default: n18200 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1870
  assign n18202 = ir == 8'b01000101;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18204 = ir == 8'b01001101;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18205 = n18202 | n18204;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18207 = ir == 8'b01010101;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18208 = n18205 | n18207;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18210 = ir == 8'b01011101;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18211 = n18208 | n18210;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18213 = ir == 8'b01100101;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18214 = n18211 | n18213;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18216 = ir == 8'b01101101;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18217 = n18214 | n18216;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18219 = ir == 8'b01110101;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18220 = n18217 | n18219;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18222 = ir == 8'b01111101;
  // upstream/rtl/T80/T80_MCode:1870
  assign n18223 = n18220 | n18222;
  // upstream/rtl/T80/T80_MCode:1890
  assign n18224 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1891
  assign n18226 = n18224 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1896
  assign n18227 = ir[5:3]; // extract
  // upstream/rtl/T80/T80_MCode:1896
  assign n18229 = n18227 != 3'b110;
  // upstream/rtl/T80/T80_MCode:1898
  assign n18230 = ir[5:3]; // extract
  // upstream/rtl/T80/T80_MCode:1896
  assign n18233 = n18229 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:1896
  assign n18235 = n18229 ? n18230 : 3'b000;
  // upstream/rtl/T80/T80_MCode:1894
  assign n18237 = n18224 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1890
  assign n18238 = {n18237, n18226};
  // upstream/rtl/T80/T80_MCode:1890
  always @*
    case (n18238)
      2'b10: n18240 = n18233;
      2'b01: n18240 = 1'b0;
      default: n18240 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1890
  always @*
    case (n18238)
      2'b10: n18242 = n18235;
      2'b01: n18242 = 3'b000;
      default: n18242 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1890
  always @*
    case (n18238)
      2'b10: n18245 = 3'b111;
      2'b01: n18245 = 3'b000;
      default: n18245 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1890
  always @*
    case (n18238)
      2'b10: n18248 = 1'b1;
      2'b01: n18248 = 1'b0;
      default: n18248 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1890
  always @*
    case (n18238)
      2'b10: n18251 = 1'b1;
      2'b01: n18251 = 1'b0;
      default: n18251 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1890
  always @*
    case (n18238)
      2'b10: n18254 = 2'b00;
      2'b01: n18254 = 2'b01;
      default: n18254 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1887
  assign n18256 = ir == 8'b01000000;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18258 = ir == 8'b01001000;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18259 = n18256 | n18258;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18261 = ir == 8'b01010000;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18262 = n18259 | n18261;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18264 = ir == 8'b01011000;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18265 = n18262 | n18264;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18267 = ir == 8'b01100000;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18268 = n18265 | n18267;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18270 = ir == 8'b01101000;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18271 = n18268 | n18270;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18273 = ir == 8'b01110000;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18274 = n18271 | n18273;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18276 = ir == 8'b01111000;
  // upstream/rtl/T80/T80_MCode:1887
  assign n18277 = n18274 | n18276;
  // upstream/rtl/T80/T80_MCode:1907
  assign n18278 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1911
  assign n18279 = ir[5:3]; // extract
  // upstream/rtl/T80/T80_MCode:1912
  assign n18280 = ir[5:3]; // extract
  // upstream/rtl/T80/T80_MCode:1912
  assign n18282 = n18280 == 3'b110;
  // upstream/rtl/T80/T80_MCode:1912
  assign n18285 = n18282 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_MCode:1908
  assign n18287 = n18278 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1915
  assign n18289 = n18278 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1907
  assign n18290 = {n18289, n18287};
  // upstream/rtl/T80/T80_MCode:1907
  always @*
    case (n18290)
      2'b10: n18292 = 3'b000;
      2'b01: n18292 = n18279;
      default: n18292 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1907
  always @*
    case (n18290)
      2'b10: n18294 = 1'b0;
      2'b01: n18294 = n18285;
      default: n18294 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1907
  always @*
    case (n18290)
      2'b10: n18297 = 3'b111;
      2'b01: n18297 = 3'b000;
      default: n18297 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1907
  always @*
    case (n18290)
      2'b10: n18300 = 1'b1;
      2'b01: n18300 = 1'b0;
      default: n18300 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1907
  always @*
    case (n18290)
      2'b10: n18303 = 2'b00;
      2'b01: n18303 = 2'b01;
      default: n18303 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1907
  always @*
    case (n18290)
      2'b10: n18306 = 1'b1;
      2'b01: n18306 = 1'b0;
      default: n18306 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1903
  assign n18308 = ir == 8'b01000001;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18310 = ir == 8'b01001001;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18311 = n18308 | n18310;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18313 = ir == 8'b01010001;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18314 = n18311 | n18313;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18316 = ir == 8'b01011001;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18317 = n18314 | n18316;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18319 = ir == 8'b01100001;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18320 = n18317 | n18319;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18322 = ir == 8'b01101001;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18323 = n18320 | n18322;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18325 = ir == 8'b01110001;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18326 = n18323 | n18325;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18328 = ir == 8'b01111001;
  // upstream/rtl/T80/T80_MCode:1903
  assign n18329 = n18326 | n18328;
  // upstream/rtl/T80/T80_MCode:1923
  assign n18330 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1933
  assign n18331 = ir[3]; // extract
  // upstream/rtl/T80/T80_MCode:1924
  assign n18333 = n18330 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1934
  assign n18335 = n18330 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1939
  assign n18336 = ir[3]; // extract
  // upstream/rtl/T80/T80_MCode:1939
  assign n18337 = ~n18336;
  // upstream/rtl/T80/T80_MCode:1939
  assign n18340 = n18337 ? 4'b0110 : 4'b1110;
  // upstream/rtl/T80/T80_MCode:1938
  assign n18342 = n18330 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1946
  assign n18344 = n18330 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:1923
  assign n18345 = {n18344, n18342, n18335, n18333};
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18348 = 3'b101;
      4'b0100: n18348 = n13810;
      4'b0010: n18348 = n13810;
      4'b0001: n18348 = 3'b101;
      default: n18348 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1939
  assign n18349 = n18340[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18351 = 3'b000;
      4'b0100: n18351 = n18349;
      4'b0010: n18351 = 3'b000;
      4'b0001: n18351 = 3'b000;
      default: n18351 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1939
  assign n18352 = n18340[3]; // extract
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18354 = 1'b0;
      4'b0100: n18354 = n18352;
      4'b0010: n18354 = 1'b0;
      4'b0001: n18354 = n18331;
      default: n18354 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18357 = 1'b0;
      4'b0100: n18357 = 1'b0;
      4'b0010: n18357 = 1'b0;
      4'b0001: n18357 = 1'b1;
      default: n18357 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18360 = 4'b0000;
      4'b0100: n18360 = 4'b0000;
      4'b0010: n18360 = 4'b0000;
      4'b0001: n18360 = 4'b0000;
      default: n18360 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18364 = 4'b0000;
      4'b0100: n18364 = 4'b0000;
      4'b0010: n18364 = 4'b0110;
      4'b0001: n18364 = 4'b1010;
      default: n18364 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18366 = n13813;
      4'b0100: n18366 = n13813;
      4'b0010: n18366 = n13813;
      4'b0001: n18366 = 4'b0010;
      default: n18366 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18369 = 1'b0;
      4'b0100: n18369 = 1'b0;
      4'b0010: n18369 = 1'b0;
      4'b0001: n18369 = 1'b1;
      default: n18369 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18373 = 3'b111;
      4'b0100: n18373 = 3'b111;
      4'b0010: n18373 = 3'b010;
      4'b0001: n18373 = 3'b000;
      default: n18373 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18376 = 1'b0;
      4'b0100: n18376 = 1'b0;
      4'b0010: n18376 = 1'b1;
      4'b0001: n18376 = 1'b0;
      default: n18376 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18379 = 1'b0;
      4'b0100: n18379 = 1'b1;
      4'b0010: n18379 = 1'b0;
      4'b0001: n18379 = 1'b0;
      default: n18379 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18382 = 2'b00;
      4'b0100: n18382 = 2'b00;
      4'b0010: n18382 = 2'b00;
      4'b0001: n18382 = 2'b11;
      default: n18382 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18385 = 1'b1;
      4'b0100: n18385 = 1'b0;
      4'b0010: n18385 = 1'b0;
      4'b0001: n18385 = 1'b0;
      default: n18385 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  always @*
    case (n18345)
      4'b1000: n18388 = 1'b0;
      4'b0100: n18388 = 1'b1;
      4'b0010: n18388 = 1'b0;
      4'b0001: n18388 = 1'b0;
      default: n18388 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1920
  assign n18390 = ir == 8'b10100010;
  // upstream/rtl/T80/T80_MCode:1920
  assign n18392 = ir == 8'b10101010;
  // upstream/rtl/T80/T80_MCode:1920
  assign n18393 = n18390 | n18392;
  // upstream/rtl/T80/T80_MCode:1920
  assign n18395 = ir == 8'b10110010;
  // upstream/rtl/T80/T80_MCode:1920
  assign n18396 = n18393 | n18395;
  // upstream/rtl/T80/T80_MCode:1920
  assign n18398 = ir == 8'b10111010;
  // upstream/rtl/T80/T80_MCode:1920
  assign n18399 = n18396 | n18398;
  // upstream/rtl/T80/T80_MCode:1954
  assign n18400 = {28'b0, mcycle};  // uext
  // upstream/rtl/T80/T80_MCode:1955
  assign n18402 = n18400 == 31'b0000000000000000000000000000001;
  // upstream/rtl/T80/T80_MCode:1967
  assign n18403 = ir[3]; // extract
  // upstream/rtl/T80/T80_MCode:1963
  assign n18405 = n18400 == 31'b0000000000000000000000000000010;
  // upstream/rtl/T80/T80_MCode:1969
  assign n18406 = ir[3]; // extract
  // upstream/rtl/T80/T80_MCode:1969
  assign n18407 = ~n18406;
  // upstream/rtl/T80/T80_MCode:1969
  assign n18410 = n18407 ? 4'b0110 : 4'b1110;
  // upstream/rtl/T80/T80_MCode:1968
  assign n18412 = n18400 == 31'b0000000000000000000000000000011;
  // upstream/rtl/T80/T80_MCode:1977
  assign n18414 = n18400 == 31'b0000000000000000000000000000100;
  // upstream/rtl/T80/T80_MCode:1954
  assign n18415 = {n18414, n18412, n18405, n18402};
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18418 = 3'b101;
      4'b0100: n18418 = n13810;
      4'b0010: n18418 = n13810;
      4'b0001: n18418 = 3'b101;
      default: n18418 = n13810;
    endcase
  // upstream/rtl/T80/T80_MCode:1969
  assign n18419 = n18410[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18421 = 3'b000;
      4'b0100: n18421 = n18419;
      4'b0010: n18421 = 3'b000;
      4'b0001: n18421 = 3'b000;
      default: n18421 = 3'b000;
    endcase
  // upstream/rtl/T80/T80_MCode:1969
  assign n18422 = n18410[3]; // extract
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18424 = 1'b0;
      4'b0100: n18424 = n18422;
      4'b0010: n18424 = n18403;
      4'b0001: n18424 = 1'b0;
      default: n18424 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18427 = 1'b0;
      4'b0100: n18427 = 1'b0;
      4'b0010: n18427 = 1'b0;
      4'b0001: n18427 = 1'b1;
      default: n18427 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18430 = 4'b0000;
      4'b0100: n18430 = 4'b0000;
      4'b0010: n18430 = 4'b0000;
      4'b0001: n18430 = 4'b0000;
      default: n18430 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18434 = 4'b0000;
      4'b0100: n18434 = 4'b0000;
      4'b0010: n18434 = 4'b0110;
      4'b0001: n18434 = 4'b1010;
      default: n18434 = 4'b0000;
    endcase
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18436 = n13813;
      4'b0100: n18436 = n13813;
      4'b0010: n18436 = n13813;
      4'b0001: n18436 = 4'b0010;
      default: n18436 = n13813;
    endcase
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18439 = 1'b0;
      4'b0100: n18439 = 1'b0;
      4'b0010: n18439 = 1'b0;
      4'b0001: n18439 = 1'b1;
      default: n18439 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18443 = 3'b111;
      4'b0100: n18443 = 3'b111;
      4'b0010: n18443 = 3'b000;
      4'b0001: n18443 = 3'b010;
      default: n18443 = 3'b111;
    endcase
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18446 = 1'b0;
      4'b0100: n18446 = 1'b1;
      4'b0010: n18446 = 1'b0;
      4'b0001: n18446 = 1'b0;
      default: n18446 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18449 = 1'b0;
      4'b0100: n18449 = 1'b1;
      4'b0010: n18449 = 1'b0;
      4'b0001: n18449 = 1'b0;
      default: n18449 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18452 = 2'b00;
      4'b0100: n18452 = 2'b00;
      4'b0010: n18452 = 2'b11;
      4'b0001: n18452 = 2'b00;
      default: n18452 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18455 = 1'b1;
      4'b0100: n18455 = 1'b0;
      4'b0010: n18455 = 1'b0;
      4'b0001: n18455 = 1'b0;
      default: n18455 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1954
  always @*
    case (n18415)
      4'b1000: n18458 = 1'b0;
      4'b0100: n18458 = 1'b1;
      4'b0010: n18458 = 1'b0;
      4'b0001: n18458 = 1'b0;
      default: n18458 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:1951
  assign n18460 = ir == 8'b10100011;
  // upstream/rtl/T80/T80_MCode:1951
  assign n18462 = ir == 8'b10101011;
  // upstream/rtl/T80/T80_MCode:1951
  assign n18463 = n18460 | n18462;
  // upstream/rtl/T80/T80_MCode:1951
  assign n18465 = ir == 8'b10110011;
  // upstream/rtl/T80/T80_MCode:1951
  assign n18466 = n18463 | n18465;
  // upstream/rtl/T80/T80_MCode:1951
  assign n18468 = ir == 8'b10111011;
  // upstream/rtl/T80/T80_MCode:1951
  assign n18469 = n18466 | n18468;
  // upstream/rtl/T80/T80_MCode:1573
  assign n18470 = {n18469, n18399, n18329, n18277, n18223, n18172, n18131, n18090, n18005, n17920, n17915, n17910, n17899, n17876, n17820, n17762, n17700, n17632, n17630, n17628, n17626, n17624, n17619};
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18486 = 3'b100;
      23'b01000000000000000000000: n18486 = 3'b100;
      23'b00100000000000000000000: n18486 = 3'b010;
      23'b00010000000000000000000: n18486 = 3'b010;
      23'b00001000000000000000000: n18486 = 3'b011;
      23'b00000100000000000000000: n18486 = 3'b100;
      23'b00000010000000000000000: n18486 = 3'b100;
      23'b00000001000000000000000: n18486 = 3'b011;
      23'b00000000100000000000000: n18486 = 3'b011;
      23'b00000000010000000000000: n18486 = 3'b001;
      23'b00000000001000000000000: n18486 = 3'b001;
      23'b00000000000100000000000: n18486 = 3'b001;
      23'b00000000000010000000000: n18486 = 3'b001;
      23'b00000000000001000000000: n18486 = 3'b100;
      23'b00000000000000100000000: n18486 = 3'b100;
      23'b00000000000000010000000: n18486 = 3'b101;
      23'b00000000000000001000000: n18486 = 3'b101;
      23'b00000000000000000100000: n18486 = 3'b001;
      23'b00000000000000000010000: n18486 = 3'b001;
      23'b00000000000000000001000: n18486 = 3'b001;
      23'b00000000000000000000100: n18486 = 3'b001;
      23'b00000000000000000000010: n18486 = 3'b001;
      23'b00000000000000000000001: n18486 = 3'b001;
      default: n18486 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18492 = n18418;
      23'b01000000000000000000000: n18492 = n18348;
      23'b00100000000000000000000: n18492 = n13810;
      23'b00010000000000000000000: n18492 = n13810;
      23'b00001000000000000000000: n18492 = n13810;
      23'b00000100000000000000000: n18492 = n18145;
      23'b00000010000000000000000: n18492 = n18104;
      23'b00000001000000000000000: n18492 = n18053;
      23'b00000000100000000000000: n18492 = n17968;
      23'b00000000010000000000000: n18492 = n13810;
      23'b00000000001000000000000: n18492 = n13810;
      23'b00000000000100000000000: n18492 = n13810;
      23'b00000000000010000000000: n18492 = n13810;
      23'b00000000000001000000000: n18492 = n17839;
      23'b00000000000000100000000: n18492 = n17786;
      23'b00000000000000010000000: n18492 = n13810;
      23'b00000000000000001000000: n18492 = n13810;
      23'b00000000000000000100000: n18492 = 3'b101;
      23'b00000000000000000010000: n18492 = 3'b101;
      23'b00000000000000000001000: n18492 = 3'b101;
      23'b00000000000000000000100: n18492 = 3'b101;
      23'b00000000000000000000010: n18492 = n13810;
      23'b00000000000000000000001: n18492 = n13810;
      default: n18492 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18495 = 1'b0;
      23'b01000000000000000000000: n18495 = 1'b0;
      23'b00100000000000000000000: n18495 = 1'b0;
      23'b00010000000000000000000: n18495 = 1'b0;
      23'b00001000000000000000000: n18495 = 1'b0;
      23'b00000100000000000000000: n18495 = 1'b0;
      23'b00000010000000000000000: n18495 = 1'b0;
      23'b00000001000000000000000: n18495 = 1'b0;
      23'b00000000100000000000000: n18495 = 1'b0;
      23'b00000000010000000000000: n18495 = 1'b0;
      23'b00000000001000000000000: n18495 = 1'b0;
      23'b00000000000100000000000: n18495 = 1'b0;
      23'b00000000000010000000000: n18495 = 1'b0;
      23'b00000000000001000000000: n18495 = 1'b0;
      23'b00000000000000100000000: n18495 = 1'b0;
      23'b00000000000000010000000: n18495 = n17732;
      23'b00000000000000001000000: n18495 = n17668;
      23'b00000000000000000100000: n18495 = 1'b0;
      23'b00000000000000000010000: n18495 = 1'b0;
      23'b00000000000000000001000: n18495 = 1'b0;
      23'b00000000000000000000100: n18495 = 1'b0;
      23'b00000000000000000000010: n18495 = 1'b0;
      23'b00000000000000000000001: n18495 = 1'b0;
      default: n18495 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18498 = 1'b0;
      23'b01000000000000000000000: n18498 = 1'b0;
      23'b00100000000000000000000: n18498 = 1'b0;
      23'b00010000000000000000000: n18498 = 1'b0;
      23'b00001000000000000000000: n18498 = 1'b0;
      23'b00000100000000000000000: n18498 = 1'b0;
      23'b00000010000000000000000: n18498 = 1'b0;
      23'b00000001000000000000000: n18498 = 1'b0;
      23'b00000000100000000000000: n18498 = 1'b0;
      23'b00000000010000000000000: n18498 = 1'b0;
      23'b00000000001000000000000: n18498 = 1'b0;
      23'b00000000000100000000000: n18498 = 1'b0;
      23'b00000000000010000000000: n18498 = 1'b0;
      23'b00000000000001000000000: n18498 = 1'b0;
      23'b00000000000000100000000: n18498 = 1'b0;
      23'b00000000000000010000000: n18498 = n17735;
      23'b00000000000000001000000: n18498 = n17671;
      23'b00000000000000000100000: n18498 = 1'b0;
      23'b00000000000000000010000: n18498 = 1'b0;
      23'b00000000000000000001000: n18498 = 1'b0;
      23'b00000000000000000000100: n18498 = 1'b0;
      23'b00000000000000000000010: n18498 = 1'b0;
      23'b00000000000000000000001: n18498 = 1'b0;
      default: n18498 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1689
  assign n18499 = n17789[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:1720
  assign n18500 = n17842[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:1873
  assign n18501 = n18184[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18504 = n18421;
      23'b01000000000000000000000: n18504 = n18351;
      23'b00100000000000000000000: n18504 = 3'b000;
      23'b00010000000000000000000: n18504 = 3'b000;
      23'b00001000000000000000000: n18504 = n18501;
      23'b00000100000000000000000: n18504 = 3'b000;
      23'b00000010000000000000000: n18504 = 3'b000;
      23'b00000001000000000000000: n18504 = 3'b000;
      23'b00000000100000000000000: n18504 = 3'b000;
      23'b00000000010000000000000: n18504 = 3'b000;
      23'b00000000001000000000000: n18504 = 3'b000;
      23'b00000000000100000000000: n18504 = 3'b000;
      23'b00000000000010000000000: n18504 = 3'b000;
      23'b00000000000001000000000: n18504 = n18500;
      23'b00000000000000100000000: n18504 = n18499;
      23'b00000000000000010000000: n18504 = 3'b000;
      23'b00000000000000001000000: n18504 = 3'b000;
      23'b00000000000000000100000: n18504 = 3'b000;
      23'b00000000000000000010000: n18504 = 3'b000;
      23'b00000000000000000001000: n18504 = 3'b000;
      23'b00000000000000000000100: n18504 = 3'b000;
      23'b00000000000000000000010: n18504 = 3'b000;
      23'b00000000000000000000001: n18504 = 3'b000;
      default: n18504 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1689
  assign n18505 = n17789[3]; // extract
  // upstream/rtl/T80/T80_MCode:1720
  assign n18506 = n17842[3]; // extract
  // upstream/rtl/T80/T80_MCode:1873
  assign n18507 = n18184[3]; // extract
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18510 = n18424;
      23'b01000000000000000000000: n18510 = n18354;
      23'b00100000000000000000000: n18510 = 1'b0;
      23'b00010000000000000000000: n18510 = 1'b0;
      23'b00001000000000000000000: n18510 = n18507;
      23'b00000100000000000000000: n18510 = 1'b0;
      23'b00000010000000000000000: n18510 = 1'b0;
      23'b00000001000000000000000: n18510 = 1'b0;
      23'b00000000100000000000000: n18510 = 1'b0;
      23'b00000000010000000000000: n18510 = 1'b0;
      23'b00000000001000000000000: n18510 = 1'b0;
      23'b00000000000100000000000: n18510 = 1'b0;
      23'b00000000000010000000000: n18510 = 1'b0;
      23'b00000000000001000000000: n18510 = n18506;
      23'b00000000000000100000000: n18510 = n18505;
      23'b00000000000000010000000: n18510 = 1'b0;
      23'b00000000000000001000000: n18510 = 1'b0;
      23'b00000000000000000100000: n18510 = 1'b0;
      23'b00000000000000000010000: n18510 = 1'b0;
      23'b00000000000000000001000: n18510 = 1'b0;
      23'b00000000000000000000100: n18510 = 1'b0;
      23'b00000000000000000000010: n18510 = 1'b0;
      23'b00000000000000000000001: n18510 = 1'b0;
      default: n18510 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18513 = n18427;
      23'b01000000000000000000000: n18513 = n18357;
      23'b00100000000000000000000: n18513 = 1'b0;
      23'b00010000000000000000000: n18513 = n18240;
      23'b00001000000000000000000: n18513 = 1'b0;
      23'b00000100000000000000000: n18513 = n18148;
      23'b00000010000000000000000: n18513 = n18107;
      23'b00000001000000000000000: n18513 = n18057;
      23'b00000000100000000000000: n18513 = n17972;
      23'b00000000010000000000000: n18513 = 1'b0;
      23'b00000000001000000000000: n18513 = 1'b0;
      23'b00000000000100000000000: n18513 = 1'b0;
      23'b00000000000010000000000: n18513 = 1'b0;
      23'b00000000000001000000000: n18513 = 1'b0;
      23'b00000000000000100000000: n18513 = 1'b0;
      23'b00000000000000010000000: n18513 = 1'b0;
      23'b00000000000000001000000: n18513 = n17675;
      23'b00000000000000000100000: n18513 = 1'b0;
      23'b00000000000000000010000: n18513 = 1'b0;
      23'b00000000000000000001000: n18513 = 1'b0;
      23'b00000000000000000000100: n18513 = 1'b0;
      23'b00000000000000000000010: n18513 = 1'b0;
      23'b00000000000000000000001: n18513 = 1'b0;
      default: n18513 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18517 = 1'b0;
      23'b01000000000000000000000: n18517 = 1'b0;
      23'b00100000000000000000000: n18517 = 1'b0;
      23'b00010000000000000000000: n18517 = 1'b0;
      23'b00001000000000000000000: n18517 = 1'b0;
      23'b00000100000000000000000: n18517 = 1'b0;
      23'b00000010000000000000000: n18517 = 1'b0;
      23'b00000001000000000000000: n18517 = 1'b0;
      23'b00000000100000000000000: n18517 = 1'b0;
      23'b00000000010000000000000: n18517 = 1'b0;
      23'b00000000001000000000000: n18517 = 1'b0;
      23'b00000000000100000000000: n18517 = 1'b0;
      23'b00000000000010000000000: n18517 = 1'b1;
      23'b00000000000001000000000: n18517 = 1'b0;
      23'b00000000000000100000000: n18517 = 1'b0;
      23'b00000000000000010000000: n18517 = 1'b0;
      23'b00000000000000001000000: n18517 = 1'b0;
      23'b00000000000000000100000: n18517 = 1'b0;
      23'b00000000000000000010000: n18517 = 1'b0;
      23'b00000000000000000001000: n18517 = 1'b0;
      23'b00000000000000000000100: n18517 = 1'b0;
      23'b00000000000000000000010: n18517 = 1'b0;
      23'b00000000000000000000001: n18517 = 1'b0;
      default: n18517 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  assign n18519 = n18360[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:1954
  assign n18520 = n18430[2:0]; // extract
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18523 = n18520;
      23'b01000000000000000000000: n18523 = n18519;
      23'b00100000000000000000000: n18523 = 3'b000;
      23'b00010000000000000000000: n18523 = n18242;
      23'b00001000000000000000000: n18523 = 3'b000;
      23'b00000100000000000000000: n18523 = n18150;
      23'b00000010000000000000000: n18523 = n18109;
      23'b00000001000000000000000: n18523 = n18059;
      23'b00000000100000000000000: n18523 = n17974;
      23'b00000000010000000000000: n18523 = 3'b000;
      23'b00000000001000000000000: n18523 = 3'b000;
      23'b00000000000100000000000: n18523 = 3'b000;
      23'b00000000000010000000000: n18523 = 3'b010;
      23'b00000000000001000000000: n18523 = n17844;
      23'b00000000000000100000000: n18523 = n17791;
      23'b00000000000000010000000: n18523 = 3'b000;
      23'b00000000000000001000000: n18523 = n17677;
      23'b00000000000000000100000: n18523 = 3'b000;
      23'b00000000000000000010000: n18523 = 3'b000;
      23'b00000000000000000001000: n18523 = 3'b000;
      23'b00000000000000000000100: n18523 = 3'b000;
      23'b00000000000000000000010: n18523 = 3'b000;
      23'b00000000000000000000001: n18523 = 3'b000;
      default: n18523 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1923
  assign n18525 = n18360[3]; // extract
  // upstream/rtl/T80/T80_MCode:1954
  assign n18526 = n18430[3]; // extract
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18529 = n18526;
      23'b01000000000000000000000: n18529 = n18525;
      23'b00100000000000000000000: n18529 = 1'b0;
      23'b00010000000000000000000: n18529 = 1'b0;
      23'b00001000000000000000000: n18529 = 1'b0;
      23'b00000100000000000000000: n18529 = 1'b0;
      23'b00000010000000000000000: n18529 = 1'b0;
      23'b00000001000000000000000: n18529 = 1'b0;
      23'b00000000100000000000000: n18529 = 1'b0;
      23'b00000000010000000000000: n18529 = 1'b0;
      23'b00000000001000000000000: n18529 = 1'b0;
      23'b00000000000100000000000: n18529 = 1'b0;
      23'b00000000000010000000000: n18529 = 1'b1;
      23'b00000000000001000000000: n18529 = 1'b0;
      23'b00000000000000100000000: n18529 = 1'b0;
      23'b00000000000000010000000: n18529 = 1'b0;
      23'b00000000000000001000000: n18529 = n17679;
      23'b00000000000000000100000: n18529 = 1'b0;
      23'b00000000000000000010000: n18529 = 1'b0;
      23'b00000000000000000001000: n18529 = 1'b0;
      23'b00000000000000000000100: n18529 = 1'b0;
      23'b00000000000000000000010: n18529 = 1'b0;
      23'b00000000000000000000001: n18529 = 1'b0;
      default: n18529 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1656
  assign n18530 = n17737[0]; // extract
  // upstream/rtl/T80/T80_MCode:1689
  assign n18531 = n17794[0]; // extract
  // upstream/rtl/T80/T80_MCode:1720
  assign n18532 = n17847[0]; // extract
  // upstream/rtl/T80/T80_MCode:1831
  assign n18534 = n18111[0]; // extract
  // upstream/rtl/T80/T80_MCode:1852
  assign n18535 = n18152[0]; // extract
  // upstream/rtl/T80/T80_MCode:1907
  assign n18536 = n18292[0]; // extract
  // upstream/rtl/T80/T80_MCode:1923
  assign n18537 = n18364[0]; // extract
  // upstream/rtl/T80/T80_MCode:1954
  assign n18538 = n18434[0]; // extract
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18541 = n18538;
      23'b01000000000000000000000: n18541 = n18537;
      23'b00100000000000000000000: n18541 = n18536;
      23'b00010000000000000000000: n18541 = 1'b0;
      23'b00001000000000000000000: n18541 = 1'b0;
      23'b00000100000000000000000: n18541 = n18535;
      23'b00000010000000000000000: n18541 = n18534;
      23'b00000001000000000000000: n18541 = n18061;
      23'b00000000100000000000000: n18541 = n17976;
      23'b00000000010000000000000: n18541 = 1'b0;
      23'b00000000001000000000000: n18541 = 1'b0;
      23'b00000000000100000000000: n18541 = 1'b0;
      23'b00000000000010000000000: n18541 = 1'b1;
      23'b00000000000001000000000: n18541 = n18532;
      23'b00000000000000100000000: n18541 = n18531;
      23'b00000000000000010000000: n18541 = n18530;
      23'b00000000000000001000000: n18541 = 1'b0;
      23'b00000000000000000100000: n18541 = 1'b0;
      23'b00000000000000000010000: n18541 = 1'b0;
      23'b00000000000000000001000: n18541 = 1'b0;
      23'b00000000000000000000100: n18541 = 1'b0;
      23'b00000000000000000000010: n18541 = 1'b0;
      23'b00000000000000000000001: n18541 = 1'b0;
      default: n18541 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1656
  assign n18542 = n17737[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1689
  assign n18543 = n17794[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1720
  assign n18544 = n17847[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1831
  assign n18546 = n18111[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1852
  assign n18547 = n18152[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1907
  assign n18548 = n18292[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1923
  assign n18549 = n18364[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1954
  assign n18550 = n18434[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18553 = n18550;
      23'b01000000000000000000000: n18553 = n18549;
      23'b00100000000000000000000: n18553 = n18548;
      23'b00010000000000000000000: n18553 = 2'b00;
      23'b00001000000000000000000: n18553 = 2'b00;
      23'b00000100000000000000000: n18553 = n18547;
      23'b00000010000000000000000: n18553 = n18546;
      23'b00000001000000000000000: n18553 = n18063;
      23'b00000000100000000000000: n18553 = n17978;
      23'b00000000010000000000000: n18553 = 2'b00;
      23'b00000000001000000000000: n18553 = 2'b00;
      23'b00000000000100000000000: n18553 = 2'b00;
      23'b00000000000010000000000: n18553 = 2'b11;
      23'b00000000000001000000000: n18553 = n18544;
      23'b00000000000000100000000: n18553 = n18543;
      23'b00000000000000010000000: n18553 = n18542;
      23'b00000000000000001000000: n18553 = 2'b00;
      23'b00000000000000000100000: n18553 = 2'b00;
      23'b00000000000000000010000: n18553 = 2'b00;
      23'b00000000000000000001000: n18553 = 2'b00;
      23'b00000000000000000000100: n18553 = 2'b00;
      23'b00000000000000000000010: n18553 = 2'b00;
      23'b00000000000000000000001: n18553 = 2'b00;
      default: n18553 = 2'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1656
  assign n18554 = n17737[3]; // extract
  // upstream/rtl/T80/T80_MCode:1689
  assign n18555 = n17794[3]; // extract
  // upstream/rtl/T80/T80_MCode:1720
  assign n18556 = n17847[3]; // extract
  // upstream/rtl/T80/T80_MCode:1923
  assign n18558 = n18364[3]; // extract
  // upstream/rtl/T80/T80_MCode:1954
  assign n18559 = n18434[3]; // extract
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18562 = n18559;
      23'b01000000000000000000000: n18562 = n18558;
      23'b00100000000000000000000: n18562 = n18294;
      23'b00010000000000000000000: n18562 = 1'b0;
      23'b00001000000000000000000: n18562 = 1'b0;
      23'b00000100000000000000000: n18562 = 1'b0;
      23'b00000010000000000000000: n18562 = 1'b0;
      23'b00000001000000000000000: n18562 = n18065;
      23'b00000000100000000000000: n18562 = n17980;
      23'b00000000010000000000000: n18562 = 1'b0;
      23'b00000000001000000000000: n18562 = 1'b0;
      23'b00000000000100000000000: n18562 = 1'b0;
      23'b00000000000010000000000: n18562 = 1'b0;
      23'b00000000000001000000000: n18562 = n18556;
      23'b00000000000000100000000: n18562 = n18555;
      23'b00000000000000010000000: n18562 = n18554;
      23'b00000000000000001000000: n18562 = 1'b0;
      23'b00000000000000000100000: n18562 = 1'b0;
      23'b00000000000000000010000: n18562 = 1'b0;
      23'b00000000000000000001000: n18562 = 1'b0;
      23'b00000000000000000000100: n18562 = 1'b0;
      23'b00000000000000000000010: n18562 = 1'b0;
      23'b00000000000000000000001: n18562 = 1'b0;
      default: n18562 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18565 = n18436;
      23'b01000000000000000000000: n18565 = n18366;
      23'b00100000000000000000000: n18565 = n13813;
      23'b00010000000000000000000: n18565 = n13813;
      23'b00001000000000000000000: n18565 = n13813;
      23'b00000100000000000000000: n18565 = n18154;
      23'b00000010000000000000000: n18565 = n18113;
      23'b00000001000000000000000: n18565 = n18068;
      23'b00000000100000000000000: n18565 = n17983;
      23'b00000000010000000000000: n18565 = n13813;
      23'b00000000001000000000000: n18565 = n13813;
      23'b00000000000100000000000: n18565 = n13813;
      23'b00000000000010000000000: n18565 = 4'b0010;
      23'b00000000000001000000000: n18565 = n17849;
      23'b00000000000000100000000: n18565 = n17796;
      23'b00000000000000010000000: n18565 = n13813;
      23'b00000000000000001000000: n18565 = n13813;
      23'b00000000000000000100000: n18565 = n13813;
      23'b00000000000000000010000: n18565 = n13813;
      23'b00000000000000000001000: n18565 = n13813;
      23'b00000000000000000000100: n18565 = n13813;
      23'b00000000000000000000010: n18565 = n13813;
      23'b00000000000000000000001: n18565 = n13813;
      default: n18565 = 4'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18569 = n18439;
      23'b01000000000000000000000: n18569 = n18369;
      23'b00100000000000000000000: n18569 = 1'b0;
      23'b00010000000000000000000: n18569 = 1'b0;
      23'b00001000000000000000000: n18569 = 1'b0;
      23'b00000100000000000000000: n18569 = n18157;
      23'b00000010000000000000000: n18569 = n18116;
      23'b00000001000000000000000: n18569 = n18072;
      23'b00000000100000000000000: n18569 = n17987;
      23'b00000000010000000000000: n18569 = 1'b0;
      23'b00000000001000000000000: n18569 = 1'b0;
      23'b00000000000100000000000: n18569 = 1'b0;
      23'b00000000000010000000000: n18569 = 1'b1;
      23'b00000000000001000000000: n18569 = n17852;
      23'b00000000000000100000000: n18569 = 1'b0;
      23'b00000000000000010000000: n18569 = 1'b0;
      23'b00000000000000001000000: n18569 = 1'b0;
      23'b00000000000000000100000: n18569 = 1'b0;
      23'b00000000000000000010000: n18569 = 1'b0;
      23'b00000000000000000001000: n18569 = 1'b0;
      23'b00000000000000000000100: n18569 = 1'b0;
      23'b00000000000000000000010: n18569 = 1'b0;
      23'b00000000000000000000001: n18569 = 1'b0;
      default: n18569 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18572 = 1'b0;
      23'b01000000000000000000000: n18572 = 1'b0;
      23'b00100000000000000000000: n18572 = 1'b0;
      23'b00010000000000000000000: n18572 = 1'b0;
      23'b00001000000000000000000: n18572 = 1'b0;
      23'b00000100000000000000000: n18572 = 1'b0;
      23'b00000010000000000000000: n18572 = 1'b0;
      23'b00000001000000000000000: n18572 = 1'b0;
      23'b00000000100000000000000: n18572 = 1'b0;
      23'b00000000010000000000000: n18572 = 1'b0;
      23'b00000000001000000000000: n18572 = 1'b0;
      23'b00000000000100000000000: n18572 = 1'b0;
      23'b00000000000010000000000: n18572 = 1'b0;
      23'b00000000000001000000000: n18572 = n17855;
      23'b00000000000000100000000: n18572 = 1'b0;
      23'b00000000000000010000000: n18572 = 1'b0;
      23'b00000000000000001000000: n18572 = 1'b0;
      23'b00000000000000000100000: n18572 = 1'b0;
      23'b00000000000000000010000: n18572 = 1'b0;
      23'b00000000000000000001000: n18572 = 1'b0;
      23'b00000000000000000000100: n18572 = 1'b0;
      23'b00000000000000000000010: n18572 = 1'b0;
      23'b00000000000000000000001: n18572 = 1'b0;
      default: n18572 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18575 = n18443;
      23'b01000000000000000000000: n18575 = n18373;
      23'b00100000000000000000000: n18575 = n18297;
      23'b00010000000000000000000: n18575 = n18245;
      23'b00001000000000000000000: n18575 = n18188;
      23'b00000100000000000000000: n18575 = n18161;
      23'b00000010000000000000000: n18575 = n18120;
      23'b00000001000000000000000: n18575 = 3'b111;
      23'b00000000100000000000000: n18575 = 3'b111;
      23'b00000000010000000000000: n18575 = 3'b111;
      23'b00000000001000000000000: n18575 = 3'b111;
      23'b00000000000100000000000: n18575 = 3'b111;
      23'b00000000000010000000000: n18575 = 3'b111;
      23'b00000000000001000000000: n18575 = n17858;
      23'b00000000000000100000000: n18575 = n17800;
      23'b00000000000000010000000: n18575 = n17741;
      23'b00000000000000001000000: n18575 = n17683;
      23'b00000000000000000100000: n18575 = 3'b111;
      23'b00000000000000000010000: n18575 = 3'b111;
      23'b00000000000000000001000: n18575 = 3'b111;
      23'b00000000000000000000100: n18575 = 3'b111;
      23'b00000000000000000000010: n18575 = 3'b111;
      23'b00000000000000000000001: n18575 = 3'b111;
      default: n18575 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18578 = n18446;
      23'b01000000000000000000000: n18578 = n18376;
      23'b00100000000000000000000: n18578 = n18300;
      23'b00010000000000000000000: n18578 = n18248;
      23'b00001000000000000000000: n18578 = 1'b0;
      23'b00000100000000000000000: n18578 = 1'b0;
      23'b00000010000000000000000: n18578 = 1'b0;
      23'b00000001000000000000000: n18578 = 1'b0;
      23'b00000000100000000000000: n18578 = 1'b0;
      23'b00000000010000000000000: n18578 = 1'b0;
      23'b00000000001000000000000: n18578 = 1'b0;
      23'b00000000000100000000000: n18578 = 1'b0;
      23'b00000000000010000000000: n18578 = 1'b0;
      23'b00000000000001000000000: n18578 = 1'b0;
      23'b00000000000000100000000: n18578 = 1'b0;
      23'b00000000000000010000000: n18578 = 1'b0;
      23'b00000000000000001000000: n18578 = 1'b0;
      23'b00000000000000000100000: n18578 = 1'b0;
      23'b00000000000000000010000: n18578 = 1'b0;
      23'b00000000000000000001000: n18578 = 1'b0;
      23'b00000000000000000000100: n18578 = 1'b0;
      23'b00000000000000000000010: n18578 = 1'b0;
      23'b00000000000000000000001: n18578 = 1'b0;
      default: n18578 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18581 = 1'b0;
      23'b01000000000000000000000: n18581 = 1'b0;
      23'b00100000000000000000000: n18581 = 1'b0;
      23'b00010000000000000000000: n18581 = 1'b0;
      23'b00001000000000000000000: n18581 = n18191;
      23'b00000100000000000000000: n18581 = 1'b0;
      23'b00000010000000000000000: n18581 = 1'b0;
      23'b00000001000000000000000: n18581 = 1'b0;
      23'b00000000100000000000000: n18581 = 1'b0;
      23'b00000000010000000000000: n18581 = 1'b0;
      23'b00000000001000000000000: n18581 = 1'b0;
      23'b00000000000100000000000: n18581 = 1'b0;
      23'b00000000000010000000000: n18581 = 1'b0;
      23'b00000000000001000000000: n18581 = 1'b0;
      23'b00000000000000100000000: n18581 = 1'b0;
      23'b00000000000000010000000: n18581 = 1'b0;
      23'b00000000000000001000000: n18581 = 1'b0;
      23'b00000000000000000100000: n18581 = 1'b0;
      23'b00000000000000000010000: n18581 = 1'b0;
      23'b00000000000000000001000: n18581 = 1'b0;
      23'b00000000000000000000100: n18581 = 1'b0;
      23'b00000000000000000000010: n18581 = 1'b0;
      23'b00000000000000000000001: n18581 = 1'b0;
      default: n18581 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18584 = 1'b0;
      23'b01000000000000000000000: n18584 = 1'b0;
      23'b00100000000000000000000: n18584 = 1'b0;
      23'b00010000000000000000000: n18584 = 1'b0;
      23'b00001000000000000000000: n18584 = n18194;
      23'b00000100000000000000000: n18584 = 1'b0;
      23'b00000010000000000000000: n18584 = 1'b0;
      23'b00000001000000000000000: n18584 = 1'b0;
      23'b00000000100000000000000: n18584 = 1'b0;
      23'b00000000010000000000000: n18584 = 1'b0;
      23'b00000000001000000000000: n18584 = 1'b0;
      23'b00000000000100000000000: n18584 = 1'b0;
      23'b00000000000010000000000: n18584 = 1'b0;
      23'b00000000000001000000000: n18584 = 1'b0;
      23'b00000000000000100000000: n18584 = 1'b0;
      23'b00000000000000010000000: n18584 = n17744;
      23'b00000000000000001000000: n18584 = n17686;
      23'b00000000000000000100000: n18584 = 1'b0;
      23'b00000000000000000010000: n18584 = 1'b0;
      23'b00000000000000000001000: n18584 = 1'b0;
      23'b00000000000000000000100: n18584 = 1'b0;
      23'b00000000000000000000010: n18584 = 1'b0;
      23'b00000000000000000000001: n18584 = 1'b0;
      default: n18584 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18587 = 1'b0;
      23'b01000000000000000000000: n18587 = 1'b0;
      23'b00100000000000000000000: n18587 = 1'b0;
      23'b00010000000000000000000: n18587 = 1'b0;
      23'b00001000000000000000000: n18587 = n18197;
      23'b00000100000000000000000: n18587 = 1'b0;
      23'b00000010000000000000000: n18587 = 1'b0;
      23'b00000001000000000000000: n18587 = 1'b0;
      23'b00000000100000000000000: n18587 = 1'b0;
      23'b00000000010000000000000: n18587 = 1'b0;
      23'b00000000001000000000000: n18587 = 1'b0;
      23'b00000000000100000000000: n18587 = 1'b0;
      23'b00000000000010000000000: n18587 = 1'b0;
      23'b00000000000001000000000: n18587 = 1'b0;
      23'b00000000000000100000000: n18587 = 1'b0;
      23'b00000000000000010000000: n18587 = n17747;
      23'b00000000000000001000000: n18587 = n17689;
      23'b00000000000000000100000: n18587 = 1'b0;
      23'b00000000000000000010000: n18587 = 1'b0;
      23'b00000000000000000001000: n18587 = 1'b0;
      23'b00000000000000000000100: n18587 = 1'b0;
      23'b00000000000000000000010: n18587 = 1'b0;
      23'b00000000000000000000001: n18587 = 1'b0;
      default: n18587 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18594 = 3'b000;
      23'b01000000000000000000000: n18594 = 3'b000;
      23'b00100000000000000000000: n18594 = 3'b000;
      23'b00010000000000000000000: n18594 = 3'b000;
      23'b00001000000000000000000: n18594 = 3'b000;
      23'b00000100000000000000000: n18594 = 3'b000;
      23'b00000010000000000000000: n18594 = 3'b000;
      23'b00000001000000000000000: n18594 = 3'b000;
      23'b00000000100000000000000: n18594 = 3'b000;
      23'b00000000010000000000000: n18594 = 3'b000;
      23'b00000000001000000000000: n18594 = 3'b000;
      23'b00000000000100000000000: n18594 = 3'b000;
      23'b00000000000010000000000: n18594 = 3'b000;
      23'b00000000000001000000000: n18594 = 3'b000;
      23'b00000000000000100000000: n18594 = 3'b000;
      23'b00000000000000010000000: n18594 = 3'b000;
      23'b00000000000000001000000: n18594 = 3'b000;
      23'b00000000000000000100000: n18594 = 3'b111;
      23'b00000000000000000010000: n18594 = 3'b110;
      23'b00000000000000000001000: n18594 = 3'b101;
      23'b00000000000000000000100: n18594 = 3'b100;
      23'b00000000000000000000010: n18594 = 3'b000;
      23'b00000000000000000000001: n18594 = 3'b000;
      default: n18594 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18597 = 1'b0;
      23'b01000000000000000000000: n18597 = 1'b0;
      23'b00100000000000000000000: n18597 = 1'b0;
      23'b00010000000000000000000: n18597 = 1'b0;
      23'b00001000000000000000000: n18597 = n18200;
      23'b00000100000000000000000: n18597 = 1'b0;
      23'b00000010000000000000000: n18597 = 1'b0;
      23'b00000001000000000000000: n18597 = 1'b0;
      23'b00000000100000000000000: n18597 = 1'b0;
      23'b00000000010000000000000: n18597 = 1'b0;
      23'b00000000001000000000000: n18597 = 1'b0;
      23'b00000000000100000000000: n18597 = 1'b0;
      23'b00000000000010000000000: n18597 = 1'b0;
      23'b00000000000001000000000: n18597 = 1'b0;
      23'b00000000000000100000000: n18597 = 1'b0;
      23'b00000000000000010000000: n18597 = 1'b0;
      23'b00000000000000001000000: n18597 = 1'b0;
      23'b00000000000000000100000: n18597 = 1'b0;
      23'b00000000000000000010000: n18597 = 1'b0;
      23'b00000000000000000001000: n18597 = 1'b0;
      23'b00000000000000000000100: n18597 = 1'b0;
      23'b00000000000000000000010: n18597 = 1'b0;
      23'b00000000000000000000001: n18597 = 1'b0;
      default: n18597 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18600 = 1'b0;
      23'b01000000000000000000000: n18600 = 1'b0;
      23'b00100000000000000000000: n18600 = 1'b0;
      23'b00010000000000000000000: n18600 = 1'b0;
      23'b00001000000000000000000: n18600 = 1'b0;
      23'b00000100000000000000000: n18600 = 1'b0;
      23'b00000010000000000000000: n18600 = 1'b0;
      23'b00000001000000000000000: n18600 = 1'b0;
      23'b00000000100000000000000: n18600 = 1'b0;
      23'b00000000010000000000000: n18600 = 1'b0;
      23'b00000000001000000000000: n18600 = 1'b0;
      23'b00000000000100000000000: n18600 = 1'b0;
      23'b00000000000010000000000: n18600 = 1'b0;
      23'b00000000000001000000000: n18600 = 1'b0;
      23'b00000000000000100000000: n18600 = n17803;
      23'b00000000000000010000000: n18600 = 1'b0;
      23'b00000000000000001000000: n18600 = 1'b0;
      23'b00000000000000000100000: n18600 = 1'b0;
      23'b00000000000000000010000: n18600 = 1'b0;
      23'b00000000000000000001000: n18600 = 1'b0;
      23'b00000000000000000000100: n18600 = 1'b0;
      23'b00000000000000000000010: n18600 = 1'b0;
      23'b00000000000000000000001: n18600 = 1'b0;
      default: n18600 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18603 = 1'b0;
      23'b01000000000000000000000: n18603 = 1'b0;
      23'b00100000000000000000000: n18603 = 1'b0;
      23'b00010000000000000000000: n18603 = 1'b0;
      23'b00001000000000000000000: n18603 = 1'b0;
      23'b00000100000000000000000: n18603 = 1'b0;
      23'b00000010000000000000000: n18603 = 1'b0;
      23'b00000001000000000000000: n18603 = 1'b0;
      23'b00000000100000000000000: n18603 = 1'b0;
      23'b00000000010000000000000: n18603 = 1'b0;
      23'b00000000001000000000000: n18603 = 1'b0;
      23'b00000000000100000000000: n18603 = 1'b0;
      23'b00000000000010000000000: n18603 = 1'b0;
      23'b00000000000001000000000: n18603 = n17861;
      23'b00000000000000100000000: n18603 = 1'b0;
      23'b00000000000000010000000: n18603 = 1'b0;
      23'b00000000000000001000000: n18603 = 1'b0;
      23'b00000000000000000100000: n18603 = 1'b0;
      23'b00000000000000000010000: n18603 = 1'b0;
      23'b00000000000000000001000: n18603 = 1'b0;
      23'b00000000000000000000100: n18603 = 1'b0;
      23'b00000000000000000000010: n18603 = 1'b0;
      23'b00000000000000000000001: n18603 = 1'b0;
      default: n18603 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18606 = n18449;
      23'b01000000000000000000000: n18606 = n18379;
      23'b00100000000000000000000: n18606 = 1'b0;
      23'b00010000000000000000000: n18606 = 1'b0;
      23'b00001000000000000000000: n18606 = 1'b0;
      23'b00000100000000000000000: n18606 = 1'b0;
      23'b00000010000000000000000: n18606 = 1'b0;
      23'b00000001000000000000000: n18606 = 1'b0;
      23'b00000000100000000000000: n18606 = 1'b0;
      23'b00000000010000000000000: n18606 = 1'b0;
      23'b00000000001000000000000: n18606 = 1'b0;
      23'b00000000000100000000000: n18606 = 1'b0;
      23'b00000000000010000000000: n18606 = 1'b0;
      23'b00000000000001000000000: n18606 = 1'b0;
      23'b00000000000000100000000: n18606 = 1'b0;
      23'b00000000000000010000000: n18606 = 1'b0;
      23'b00000000000000001000000: n18606 = 1'b0;
      23'b00000000000000000100000: n18606 = 1'b0;
      23'b00000000000000000010000: n18606 = 1'b0;
      23'b00000000000000000001000: n18606 = 1'b0;
      23'b00000000000000000000100: n18606 = 1'b0;
      23'b00000000000000000000010: n18606 = 1'b0;
      23'b00000000000000000000001: n18606 = 1'b0;
      default: n18606 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18609 = 1'b0;
      23'b01000000000000000000000: n18609 = 1'b0;
      23'b00100000000000000000000: n18609 = 1'b0;
      23'b00010000000000000000000: n18609 = 1'b0;
      23'b00001000000000000000000: n18609 = 1'b0;
      23'b00000100000000000000000: n18609 = 1'b0;
      23'b00000010000000000000000: n18609 = n18123;
      23'b00000001000000000000000: n18609 = 1'b0;
      23'b00000000100000000000000: n18609 = 1'b0;
      23'b00000000010000000000000: n18609 = 1'b0;
      23'b00000000001000000000000: n18609 = 1'b0;
      23'b00000000000100000000000: n18609 = 1'b0;
      23'b00000000000010000000000: n18609 = 1'b0;
      23'b00000000000001000000000: n18609 = 1'b0;
      23'b00000000000000100000000: n18609 = 1'b0;
      23'b00000000000000010000000: n18609 = 1'b0;
      23'b00000000000000001000000: n18609 = 1'b0;
      23'b00000000000000000100000: n18609 = 1'b0;
      23'b00000000000000000010000: n18609 = 1'b0;
      23'b00000000000000000001000: n18609 = 1'b0;
      23'b00000000000000000000100: n18609 = 1'b0;
      23'b00000000000000000000010: n18609 = 1'b0;
      23'b00000000000000000000001: n18609 = 1'b0;
      default: n18609 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18612 = 1'b0;
      23'b01000000000000000000000: n18612 = 1'b0;
      23'b00100000000000000000000: n18612 = 1'b0;
      23'b00010000000000000000000: n18612 = 1'b0;
      23'b00001000000000000000000: n18612 = 1'b0;
      23'b00000100000000000000000: n18612 = n18164;
      23'b00000010000000000000000: n18612 = 1'b0;
      23'b00000001000000000000000: n18612 = 1'b0;
      23'b00000000100000000000000: n18612 = 1'b0;
      23'b00000000010000000000000: n18612 = 1'b0;
      23'b00000000001000000000000: n18612 = 1'b0;
      23'b00000000000100000000000: n18612 = 1'b0;
      23'b00000000000010000000000: n18612 = 1'b0;
      23'b00000000000001000000000: n18612 = 1'b0;
      23'b00000000000000100000000: n18612 = 1'b0;
      23'b00000000000000010000000: n18612 = 1'b0;
      23'b00000000000000001000000: n18612 = 1'b0;
      23'b00000000000000000100000: n18612 = 1'b0;
      23'b00000000000000000010000: n18612 = 1'b0;
      23'b00000000000000000001000: n18612 = 1'b0;
      23'b00000000000000000000100: n18612 = 1'b0;
      23'b00000000000000000000010: n18612 = 1'b0;
      23'b00000000000000000000001: n18612 = 1'b0;
      default: n18612 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18615 = 1'b0;
      23'b01000000000000000000000: n18615 = 1'b0;
      23'b00100000000000000000000: n18615 = 1'b0;
      23'b00010000000000000000000: n18615 = n18251;
      23'b00001000000000000000000: n18615 = 1'b0;
      23'b00000100000000000000000: n18615 = 1'b0;
      23'b00000010000000000000000: n18615 = 1'b0;
      23'b00000001000000000000000: n18615 = 1'b0;
      23'b00000000100000000000000: n18615 = 1'b0;
      23'b00000000010000000000000: n18615 = 1'b0;
      23'b00000000001000000000000: n18615 = 1'b0;
      23'b00000000000100000000000: n18615 = 1'b0;
      23'b00000000000010000000000: n18615 = 1'b0;
      23'b00000000000001000000000: n18615 = 1'b0;
      23'b00000000000000100000000: n18615 = 1'b0;
      23'b00000000000000010000000: n18615 = 1'b0;
      23'b00000000000000001000000: n18615 = 1'b0;
      23'b00000000000000000100000: n18615 = 1'b0;
      23'b00000000000000000010000: n18615 = 1'b0;
      23'b00000000000000000001000: n18615 = 1'b0;
      23'b00000000000000000000100: n18615 = 1'b0;
      23'b00000000000000000000010: n18615 = 1'b0;
      23'b00000000000000000000001: n18615 = 1'b0;
      default: n18615 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18618 = n18452;
      23'b01000000000000000000000: n18618 = n18382;
      23'b00100000000000000000000: n18618 = n18303;
      23'b00010000000000000000000: n18618 = n18254;
      23'b00001000000000000000000: n18618 = 2'b00;
      23'b00000100000000000000000: n18618 = 2'b00;
      23'b00000010000000000000000: n18618 = 2'b00;
      23'b00000001000000000000000: n18618 = n18075;
      23'b00000000100000000000000: n18618 = n17990;
      23'b00000000010000000000000: n18618 = 2'b00;
      23'b00000000001000000000000: n18618 = 2'b00;
      23'b00000000000100000000000: n18618 = 2'b00;
      23'b00000000000010000000000: n18618 = 2'b00;
      23'b00000000000001000000000: n18618 = 2'b00;
      23'b00000000000000100000000: n18618 = 2'b00;
      23'b00000000000000010000000: n18618 = 2'b00;
      23'b00000000000000001000000: n18618 = 2'b00;
      23'b00000000000000000100000: n18618 = 2'b00;
      23'b00000000000000000010000: n18618 = 2'b00;
      23'b00000000000000000001000: n18618 = 2'b00;
      23'b00000000000000000000100: n18618 = 2'b00;
      23'b00000000000000000000010: n18618 = 2'b00;
      23'b00000000000000000000001: n18618 = 2'b00;
      default: n18618 = 2'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18624 = 2'b11;
      23'b01000000000000000000000: n18624 = 2'b11;
      23'b00100000000000000000000: n18624 = 2'b11;
      23'b00010000000000000000000: n18624 = 2'b11;
      23'b00001000000000000000000: n18624 = 2'b11;
      23'b00000100000000000000000: n18624 = 2'b11;
      23'b00000010000000000000000: n18624 = 2'b11;
      23'b00000001000000000000000: n18624 = 2'b11;
      23'b00000000100000000000000: n18624 = 2'b11;
      23'b00000000010000000000000: n18624 = 2'b10;
      23'b00000000001000000000000: n18624 = 2'b01;
      23'b00000000000100000000000: n18624 = 2'b00;
      23'b00000000000010000000000: n18624 = 2'b11;
      23'b00000000000001000000000: n18624 = 2'b11;
      23'b00000000000000100000000: n18624 = 2'b11;
      23'b00000000000000010000000: n18624 = 2'b11;
      23'b00000000000000001000000: n18624 = 2'b11;
      23'b00000000000000000100000: n18624 = 2'b11;
      23'b00000000000000000010000: n18624 = 2'b11;
      23'b00000000000000000001000: n18624 = 2'b11;
      23'b00000000000000000000100: n18624 = 2'b11;
      23'b00000000000000000000010: n18624 = 2'b11;
      23'b00000000000000000000001: n18624 = 2'b11;
      default: n18624 = 2'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18627 = n18455;
      23'b01000000000000000000000: n18627 = n18385;
      23'b00100000000000000000000: n18627 = 1'b0;
      23'b00010000000000000000000: n18627 = 1'b0;
      23'b00001000000000000000000: n18627 = 1'b0;
      23'b00000100000000000000000: n18627 = n18167;
      23'b00000010000000000000000: n18627 = n18126;
      23'b00000001000000000000000: n18627 = n18079;
      23'b00000000100000000000000: n18627 = n17994;
      23'b00000000010000000000000: n18627 = 1'b0;
      23'b00000000001000000000000: n18627 = 1'b0;
      23'b00000000000100000000000: n18627 = 1'b0;
      23'b00000000000010000000000: n18627 = 1'b0;
      23'b00000000000001000000000: n18627 = n17865;
      23'b00000000000000100000000: n18627 = n17806;
      23'b00000000000000010000000: n18627 = 1'b0;
      23'b00000000000000001000000: n18627 = 1'b0;
      23'b00000000000000000100000: n18627 = 1'b0;
      23'b00000000000000000010000: n18627 = 1'b0;
      23'b00000000000000000001000: n18627 = 1'b0;
      23'b00000000000000000000100: n18627 = 1'b0;
      23'b00000000000000000000010: n18627 = 1'b0;
      23'b00000000000000000000001: n18627 = 1'b0;
      default: n18627 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  always @*
    case (n18470)
      23'b10000000000000000000000: n18630 = n18458;
      23'b01000000000000000000000: n18630 = n18388;
      23'b00100000000000000000000: n18630 = n18306;
      23'b00010000000000000000000: n18630 = 1'b0;
      23'b00001000000000000000000: n18630 = 1'b0;
      23'b00000100000000000000000: n18630 = n18170;
      23'b00000010000000000000000: n18630 = n18129;
      23'b00000001000000000000000: n18630 = 1'b0;
      23'b00000000100000000000000: n18630 = 1'b0;
      23'b00000000010000000000000: n18630 = 1'b0;
      23'b00000000001000000000000: n18630 = 1'b0;
      23'b00000000000100000000000: n18630 = 1'b0;
      23'b00000000000010000000000: n18630 = 1'b0;
      23'b00000000000001000000000: n18630 = 1'b0;
      23'b00000000000000100000000: n18630 = n17809;
      23'b00000000000000010000000: n18630 = n17751;
      23'b00000000000000001000000: n18630 = 1'b0;
      23'b00000000000000000100000: n18630 = 1'b0;
      23'b00000000000000000010000: n18630 = 1'b0;
      23'b00000000000000000001000: n18630 = 1'b0;
      23'b00000000000000000000100: n18630 = 1'b0;
      23'b00000000000000000000010: n18630 = 1'b0;
      23'b00000000000000000000001: n18630 = 1'b0;
      default: n18630 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  assign n18631 = {n17092, n16004};
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18632 = n17070;
      2'b01: n18632 = n15766;
      default: n18632 = n18486;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18634 = n17072;
      2'b01: n18634 = n15771;
      default: n18634 = n18492;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18636 = 2'b00;
      2'b01: n18636 = n15777;
      default: n18636 = 2'b00;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18639 = 1'b0;
      2'b01: n18639 = n15780;
      default: n18639 = n18495;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18642 = 1'b0;
      2'b01: n18642 = n15783;
      default: n18642 = n18498;
    endcase
  // upstream/rtl/T80/T80_MCode:1573
  assign n18644 = n18504[1:0]; // extract
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18646 = 2'b00;
      2'b01: n18646 = n15795;
      default: n18646 = n18644;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  assign n18647 = n15807[0]; // extract
  // upstream/rtl/T80/T80_MCode:1573
  assign n18648 = n18504[2]; // extract
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18650 = 1'b0;
      2'b01: n18650 = n18647;
      default: n18650 = n18648;
    endcase
  // upstream/rtl/T80/T80_MCode:265
  assign n18651 = n15807[1]; // extract
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18653 = 1'b0;
      2'b01: n18653 = n18651;
      default: n18653 = n18510;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18657 = n17075;
      2'b01: n18657 = n15816;
      default: n18657 = n18513;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18660 = 1'b0;
      2'b01: n18660 = n15819;
      default: n18660 = n18517;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18662 = n16005;
      2'b01: n18662 = n15823;
      default: n18662 = n18523;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18664 = 1'b0;
      2'b01: n18664 = n15827;
      default: n18664 = n18529;
    endcase
  // upstream/rtl/T80/T80_MCode:1359
  assign n18667 = n17077[0]; // extract
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18668 = n18667;
      2'b01: n18668 = n15852;
      default: n18668 = n18541;
    endcase
  // upstream/rtl/T80/T80_MCode:1359
  assign n18669 = n17077[2:1]; // extract
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18670 = n18669;
      2'b01: n18670 = n15877;
      default: n18670 = n18553;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18672 = 1'b0;
      2'b01: n18672 = n15896;
      default: n18672 = n18562;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18676 = n17079;
      2'b01: n18676 = n15902;
      default: n18676 = n18565;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18677 = n17082;
      2'b01: n18677 = n15910;
      default: n18677 = n18569;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18680 = 1'b0;
      2'b01: n18680 = n15915;
      default: n18680 = n18572;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18683 = 1'b0;
      2'b01: n18683 = n15918;
      default: n18683 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18685 = n17084;
      2'b01: n18685 = n15921;
      default: n18685 = n18575;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18688 = 1'b0;
      2'b01: n18688 = n15924;
      default: n18688 = n18578;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18691 = 1'b0;
      2'b01: n18691 = n15927;
      default: n18691 = n18581;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18694 = 1'b0;
      2'b01: n18694 = n15930;
      default: n18694 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18697 = 1'b0;
      2'b01: n18697 = n15934;
      default: n18697 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18700 = 1'b0;
      2'b01: n18700 = n15937;
      default: n18700 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18703 = 1'b0;
      2'b01: n18703 = n15940;
      default: n18703 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18706 = 1'b0;
      2'b01: n18706 = n15943;
      default: n18706 = n18584;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18709 = 1'b0;
      2'b01: n18709 = n15946;
      default: n18709 = n18587;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18712 = 1'b0;
      2'b01: n18712 = n15950;
      default: n18712 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18715 = 3'b000;
      2'b01: n18715 = 3'b000;
      default: n18715 = n18594;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18718 = 1'b0;
      2'b01: n18718 = n15954;
      default: n18718 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18721 = 1'b0;
      2'b01: n18721 = n15958;
      default: n18721 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18724 = 1'b0;
      2'b01: n18724 = n15962;
      default: n18724 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18727 = 1'b0;
      2'b01: n18727 = n15966;
      default: n18727 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18730 = 1'b0;
      2'b01: n18730 = n15969;
      default: n18730 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18733 = 1'b0;
      2'b01: n18733 = n15973;
      default: n18733 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18736 = 1'b0;
      2'b01: n18736 = n15977;
      default: n18736 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18739 = 1'b0;
      2'b01: n18739 = n15981;
      default: n18739 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18742 = 1'b0;
      2'b01: n18742 = 1'b0;
      default: n18742 = n18597;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18745 = 1'b0;
      2'b01: n18745 = 1'b0;
      default: n18745 = n18600;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18748 = 1'b0;
      2'b01: n18748 = 1'b0;
      default: n18748 = n18603;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18751 = 1'b0;
      2'b01: n18751 = 1'b0;
      default: n18751 = n18606;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18754 = 1'b0;
      2'b01: n18754 = 1'b0;
      default: n18754 = n18609;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18757 = 1'b0;
      2'b01: n18757 = 1'b0;
      default: n18757 = n18612;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18760 = 1'b0;
      2'b01: n18760 = 1'b0;
      default: n18760 = n18615;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18763 = 2'b00;
      2'b01: n18763 = n15984;
      default: n18763 = n18618;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18766 = 1'b0;
      2'b01: n18766 = n15988;
      default: n18766 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18769 = 1'b0;
      2'b01: n18769 = n15992;
      default: n18769 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18772 = 2'b11;
      2'b01: n18772 = 2'b11;
      default: n18772 = n18624;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18775 = 1'b0;
      2'b01: n18775 = n15996;
      default: n18775 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18778 = 1'b0;
      2'b01: n18778 = n15999;
      default: n18778 = n18627;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18780 = n17087;
      2'b01: n18780 = n16002;
      default: n18780 = n18630;
    endcase
  // upstream/rtl/T80/T80_MCode:256
  always @*
    case (n18631)
      2'b10: n18783 = n17090;
      2'b01: n18783 = 1'b0;
      default: n18783 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_MCode:2003
  assign n18786 = mcycle == 3'b110;
  // upstream/rtl/T80/T80_MCode:2011
  assign n18788 = ir == 8'b00110110;
  // upstream/rtl/T80/T80_MCode:2011
  assign n18790 = ir == 8'b11001011;
  // upstream/rtl/T80/T80_MCode:2011
  assign n18791 = n18788 | n18790;
  // upstream/rtl/T80/T80_MCode:2003
  assign n18793 = n18796 ? 3'b111 : n18685;
  // upstream/rtl/T80/T80_MCode:2003
  assign n18795 = n18786 ? 1'b1 : n18639;
  // upstream/rtl/T80/T80_MCode:2003
  assign n18796 = n18791 & n18786;
  // upstream/rtl/T80/T80_MCode:2015
  assign n18798 = mcycle == 3'b111;
  // upstream/rtl/T80/T80_MCode:2019
  assign n18800 = iset != 2'b01;
  // upstream/rtl/T80/T80_MCode:2015
  assign n18802 = n18819 ? 3'b010 : n18793;
  // upstream/rtl/T80/T80_MCode:2024
  assign n18805 = ir == 8'b00110110;
  // upstream/rtl/T80/T80_MCode:2024
  assign n18807 = iset == 2'b01;
  // upstream/rtl/T80/T80_MCode:2024
  assign n18808 = n18805 | n18807;
  // upstream/rtl/T80/T80_MCode:2015
  assign n18810 = n18815 ? 1'b1 : n18795;
  // upstream/rtl/T80/T80_MCode:2024
  assign n18812 = n18808 ? n18778 : 1'b1;
  // upstream/rtl/T80/T80_MCode:2015
  assign n18814 = n18798 ? 3'b101 : n18634;
  // upstream/rtl/T80/T80_MCode:2015
  assign n18815 = n18808 & n18798;
  // upstream/rtl/T80/T80_MCode:2015
  assign n18816 = {1'b0, n13804};
  // upstream/rtl/T80/T80_MCode:107
  assign n18817 = {n18672, n18670, n18668};
  // upstream/rtl/T80/T80_MCode:2015
  assign n18818 = n18798 ? n18816 : n18817;
  // upstream/rtl/T80/T80_MCode:2015
  assign n18819 = n18800 & n18798;
  // upstream/rtl/T80/T80_MCode:2015
  assign n18820 = n18798 ? n18812 : n18778;
  // upstream/rtl/T80/T80_MCode:103
  assign n18822 = {n18653, n18650, n18646};
  // upstream/rtl/T80/T80_MCode:106
  assign n18823 = {n18664, n18662};
endmodule
