// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module t80_Brtl_0_1_0_1_2_3_4_5_6_7
  (input  reset_n,
   input  clk_n,
   input  cen,
   input  wait_n,
   input  int_n,
   input  nmi_n,
   input  busrq_n,
   output m1_n,
   output iorq,
   output noread,
   output write,
   output rfsh_n,
   output halt_n,
   output busak_n,
   output [15:0] a,
   input  [7:0] dinst,
   input  [7:0] di,
   output [7:0] \do ,
   output [2:0] mc,
   output [2:0] ts,
   output intcycle_n,
   output inte,
   output stop,
   input  out0,
   output [229:0] \reg ,
   input  dirset,
   input  [229:0] dir,
   output [1:0] iset_out);
  wire [7:0] acc;
  wire [7:0] f;
  wire [7:0] ap;
  wire [7:0] fp;
  wire [7:0] i;
  wire [7:0] r;
  wire [15:0] sp;
  wire [15:0] pc;
  wire [7:0] regdih;
  wire [7:0] regdil;
  wire [15:0] regbusa;
  wire [15:0] regbusb;
  wire [15:0] regbusc;
  wire [2:0] regaddra_r;
  wire [2:0] regaddra;
  wire [2:0] regaddrb_r;
  wire [2:0] regaddrb;
  wire [2:0] regaddrc;
  wire regweh;
  wire regwel;
  wire alternate;
  wire [15:0] wz;
  wire [7:0] ir;
  wire [1:0] iset;
  wire [15:0] regbusa_r;
  wire [15:0] id16;
  wire [7:0] save_mux;
  wire [2:0] tstate;
  wire [2:0] mcycle;
  wire inte_ff1;
  wire inte_ff2;
  wire halt_ff;
  wire busreq_s;
  wire busack;
  wire clken;
  wire nmi_s;
  wire [1:0] istatus;
  wire [7:0] di_reg;
  wire t_res;
  wire [1:0] xy_state;
  wire [2:0] pre_xy_f_m;
  wire nextis_xy_fetch;
  wire xy_ind;
  wire no_btr;
  wire btr_r;
  wire auto_wait;
  wire auto_wait_t1;
  wire auto_wait_t2;
  wire incdecz;
  wire [7:0] busb;
  wire [7:0] busa;
  wire [7:0] alu_q;
  wire [7:0] f_out;
  wire [4:0] read_to_reg_r;
  wire arith16_r;
  wire z16_r;
  wire [3:0] alu_op_r;
  wire save_alu_r;
  wire preservec_r;
  wire [2:0] mcycles;
  wire [2:0] mcycles_d;
  wire [2:0] tstates;
  wire intcycle;
  wire nmicycle;
  wire inc_pc;
  wire inc_wz;
  wire [3:0] incdec_16;
  wire [1:0] prefix;
  wire read_to_acc;
  wire read_to_reg;
  wire [3:0] set_busb_to;
  wire [3:0] set_busa_to;
  wire [3:0] alu_op;
  wire save_alu;
  wire preservec;
  wire arith16;
  wire [2:0] set_addr_to;
  wire jump;
  wire jumpe;
  wire jumpxy;
  wire call;
  wire rstp;
  wire ldz;
  wire ldw;
  wire ldsphl;
  wire iorq_i;
  wire [2:0] special_ld;
  wire exchangedh;
  wire exchangerp;
  wire exchangeaf;
  wire exchangers;
  wire i_djnz;
  wire i_cpl;
  wire i_ccf;
  wire i_scf;
  wire i_retn;
  wire i_bt;
  wire i_bc;
  wire i_btr;
  wire i_rld;
  wire i_rrd;
  wire i_rxdd;
  wire i_inrc;
  wire [1:0] setwz;
  wire setdi;
  wire setei;
  wire [1:0] imode;
  wire halt;
  wire xybit_undoc;
  wire [127:0] dor;
  wire [127:0] regdir;
  wire [1:0] n7154;
  wire [17:0] n7155;
  wire [18:0] n7156;
  wire [19:0] n7157;
  wire [21:0] n7158;
  wire [149:0] n7159;
  wire [165:0] n7160;
  wire [181:0] n7161;
  wire [189:0] n7162;
  wire [197:0] n7163;
  wire [205:0] n7164;
  wire [213:0] n7165;
  wire [221:0] n7166;
  wire [229:0] n7167;
  wire n7168;
  wire [229:0] n7169;
  wire [1:0] n7170;
  wire [17:0] n7171;
  wire [18:0] n7172;
  wire [19:0] n7173;
  wire [21:0] n7174;
  wire [15:0] n7175;
  wire [37:0] n7176;
  wire [47:0] n7177;
  wire [85:0] n7178;
  wire [15:0] n7179;
  wire [101:0] n7180;
  wire [47:0] n7181;
  wire [149:0] n7182;
  wire [165:0] n7183;
  wire [181:0] n7184;
  wire [189:0] n7185;
  wire [197:0] n7186;
  wire [205:0] n7187;
  wire [213:0] n7188;
  wire [221:0] n7189;
  wire [229:0] n7190;
  wire [127:0] n7191;
  wire n7192;
  wire n7193;
  wire [127:0] n7194;
  wire [15:0] n7195;
  wire [15:0] n7196;
  wire [31:0] n7197;
  wire [15:0] n7198;
  wire [47:0] n7199;
  wire [15:0] n7200;
  wire [63:0] n7201;
  wire [15:0] n7202;
  wire [79:0] n7203;
  wire [15:0] n7204;
  wire [95:0] n7205;
  wire [15:0] n7206;
  wire [111:0] n7207;
  wire [15:0] n7208;
  wire [127:0] n7209;
  wire \mcode.noread ;
  wire \mcode.write ;
  wire [5:0] n7258;
  wire n7261;
  wire n7262;
  wire n7264;
  wire n7265;
  wire n7269;
  wire n7270;
  wire n7271;
  wire n7273;
  wire n7275;
  wire n7277;
  wire n7278;
  wire n7279;
  wire n7281;
  wire n7283;
  wire n7284;
  wire n7285;
  wire n7286;
  wire n7287;
  wire [7:0] n7289;
  wire n7290;
  wire [7:0] n7291;
  wire n7296;
  wire [7:0] n7298;
  wire [7:0] n7299;
  wire [7:0] n7300;
  wire [7:0] n7301;
  wire [7:0] n7302;
  wire [7:0] n7303;
  wire [15:0] n7304;
  wire [15:0] n7305;
  wire [15:0] n7306;
  wire [15:0] n7307;
  wire [1:0] n7308;
  wire n7309;
  wire n7311;
  wire [1:0] n7312;
  wire n7314;
  wire n7315;
  wire n7316;
  wire n7317;
  wire n7318;
  wire n7319;
  wire n7321;
  wire n7322;
  wire n7325;
  wire n7327;
  wire n7328;
  wire n7329;
  wire n7330;
  wire n7332;
  wire n7333;
  wire [6:0] n7334;
  wire [6:0] n7336;
  wire n7337;
  wire n7338;
  wire n7339;
  wire n7340;
  wire n7341;
  wire n7342;
  wire n7343;
  wire n7344;
  wire n7345;
  wire n7346;
  wire [15:0] n7348;
  wire [15:0] n7349;
  wire n7351;
  wire n7352;
  wire n7354;
  wire n7355;
  wire n7356;
  wire n7357;
  wire [7:0] n7359;
  wire [7:0] n7361;
  wire n7363;
  wire n7365;
  wire n7366;
  wire [1:0] n7369;
  wire n7371;
  wire [1:0] n7373;
  wire n7375;
  wire [1:0] n7377;
  wire [1:0] n7378;
  wire n7379;
  wire [1:0] n7381;
  wire [1:0] n7384;
  wire n7386;
  wire [15:0] n7387;
  wire [15:0] n7388;
  wire [6:0] n7389;
  wire [6:0] n7390;
  wire n7391;
  wire [7:0] n7392;
  wire [1:0] n7393;
  wire [1:0] n7394;
  wire n7395;
  wire n7397;
  wire n7399;
  wire [1:0] n7401;
  wire n7402;
  wire n7404;
  wire n7405;
  wire n7406;
  wire n7407;
  wire n7408;
  wire [7:0] n7409;
  wire [7:0] n7410;
  wire n7411;
  wire n7412;
  wire n7413;
  wire n7415;
  wire n7416;
  wire n7418;
  wire n7419;
  wire [7:0] n7420;
  wire [7:0] n7421;
  wire n7423;
  wire [15:0] n7424;
  wire [15:0] n7425;
  wire n7427;
  wire [15:0] n7428;
  wire [15:0] n7431;
  wire n7433;
  wire n7435;
  wire n7437;
  wire [15:0] n7440;
  wire [15:0] n7441;
  wire n7443;
  wire [7:0] n7444;
  wire [7:0] n7447;
  wire [15:0] n7448;
  wire [15:0] n7449;
  wire n7451;
  wire n7453;
  wire [7:0] n7454;
  wire [7:0] n7457;
  wire [15:0] n7458;
  wire [15:0] n7459;
  wire n7461;
  wire [15:0] n7463;
  wire [7:0] n7464;
  wire n7466;
  wire [7:0] n7467;
  wire [7:0] n7470;
  wire [15:0] n7471;
  wire [15:0] n7472;
  wire [15:0] n7473;
  wire [15:0] n7474;
  wire [15:0] n7475;
  wire n7477;
  wire [5:0] n7478;
  wire [7:0] n7479;
  wire [7:0] n7480;
  wire [7:0] n7481;
  wire [7:0] n7482;
  wire [7:0] n7483;
  wire [7:0] n7484;
  reg [7:0] n7485;
  wire [7:0] n7486;
  wire [7:0] n7487;
  wire [7:0] n7488;
  wire [7:0] n7489;
  wire [7:0] n7490;
  wire [7:0] n7491;
  reg [7:0] n7492;
  reg [15:0] n7493;
  wire [15:0] n7494;
  wire [15:0] n7495;
  wire [15:0] n7496;
  wire [15:0] n7497;
  wire [15:0] n7498;
  wire [15:0] n7499;
  wire [15:0] n7501;
  wire [15:0] n7503;
  wire [15:0] n7504;
  wire [15:0] n7505;
  wire [15:0] n7506;
  wire [15:0] n7507;
  wire [15:0] n7508;
  wire [15:0] n7509;
  wire [15:0] n7510;
  wire [15:0] n7511;
  wire [15:0] n7512;
  wire [15:0] n7513;
  wire [15:0] n7514;
  wire [15:0] n7515;
  wire n7517;
  wire [15:0] n7518;
  wire [7:0] n7519;
  wire n7520;
  wire n7521;
  wire n7523;
  wire n7524;
  wire [7:0] n7526;
  wire [2:0] n7527;
  wire n7528;
  wire n7529;
  wire [2:0] n7530;
  wire [2:0] n7531;
  wire n7532;
  wire n7533;
  wire n7534;
  wire n7535;
  wire n7536;
  wire [1:0] n7538;
  wire [2:0] n7539;
  wire n7540;
  wire [1:0] n7541;
  wire [1:0] n7542;
  wire [2:0] n7543;
  wire n7545;
  wire n7547;
  wire [1:0] n7549;
  wire [2:0] n7550;
  wire [1:0] n7551;
  wire [2:0] n7552;
  wire [15:0] n7553;
  wire n7554;
  wire [1:0] n7555;
  wire [1:0] n7556;
  wire [2:0] n7557;
  wire [2:0] n7558;
  wire [15:0] n7559;
  wire [15:0] n7560;
  wire n7561;
  wire [3:0] n7563;
  wire n7565;
  wire n7567;
  wire n7568;
  wire n7569;
  wire n7570;
  wire n7572;
  wire n7573;
  wire n7574;
  wire n7575;
  wire n7576;
  wire n7577;
  wire [8:0] n7579;
  wire [7:0] n7580;
  wire [8:0] n7582;
  wire [8:0] n7583;
  wire n7584;
  wire n7585;
  wire n7586;
  wire [8:0] n7588;
  wire [8:0] n7590;
  wire [8:0] n7591;
  wire n7592;
  wire n7593;
  wire n7594;
  wire n7595;
  wire n7596;
  wire n7597;
  wire n7598;
  wire n7599;
  wire n7600;
  wire n7601;
  wire n7602;
  wire n7603;
  wire n7604;
  wire n7605;
  wire n7606;
  wire n7607;
  wire [2:0] n7608;
  wire n7609;
  wire [2:0] n7610;
  wire [2:0] n7611;
  wire n7612;
  wire n7613;
  wire n7614;
  wire n7615;
  wire n7618;
  wire n7619;
  wire n7621;
  wire n7623;
  wire n7624;
  wire [7:0] n7625;
  wire [15:0] n7626;
  wire [15:0] n7627;
  wire [15:0] n7628;
  wire [15:0] n7629;
  wire [15:0] n7631;
  wire [15:0] n7632;
  wire [15:0] n7633;
  wire [15:0] n7634;
  wire [15:0] n7636;
  wire [15:0] n7637;
  wire [2:0] n7638;
  localparam [15:0] n7639 = 16'b0000000000000000;
  wire [9:0] n7640;
  wire [2:0] n7641;
  wire [15:0] n7642;
  wire [15:0] n7643;
  wire [15:0] n7644;
  wire [15:0] n7645;
  wire n7646;
  wire n7648;
  wire n7650;
  wire n7651;
  wire [15:0] n7652;
  wire [15:0] n7653;
  wire [15:0] n7654;
  wire n7656;
  wire n7658;
  wire n7659;
  wire n7660;
  wire n7661;
  wire n7662;
  wire [15:0] n7665;
  wire [15:0] n7666;
  wire n7667;
  wire n7669;
  wire n7670;
  wire n7672;
  wire n7674;
  wire n7675;
  wire n7676;
  wire [2:0] n7677;
  wire n7679;
  wire n7680;
  wire [15:0] n7682;
  wire [15:0] n7684;
  wire [15:0] n7685;
  wire [15:0] n7686;
  wire n7687;
  wire [15:0] n7688;
  wire [7:0] n7689;
  wire [1:0] n7690;
  wire [7:0] n7691;
  wire [7:0] n7692;
  wire [7:0] n7693;
  wire [7:0] n7694;
  wire n7695;
  wire n7696;
  wire [15:0] n7697;
  wire [7:0] n7698;
  wire [7:0] n7699;
  wire [7:0] n7700;
  wire [7:0] n7701;
  wire n7703;
  wire [15:0] n7704;
  wire [15:0] n7705;
  wire n7706;
  wire [15:0] n7707;
  wire [7:0] n7708;
  wire [1:0] n7709;
  wire n7710;
  wire n7711;
  wire n7712;
  wire [3:0] n7714;
  wire n7717;
  wire n7721;
  wire [7:0] n7722;
  wire [7:0] n7723;
  wire [7:0] n7724;
  wire [7:0] n7725;
  wire n7726;
  wire [1:0] n7727;
  wire n7728;
  wire n7730;
  wire n7733;
  wire n7734;
  wire n7736;
  wire n7739;
  wire n7740;
  wire n7742;
  wire n7745;
  wire n7746;
  wire n7748;
  wire n7751;
  wire n7753;
  wire [2:0] n7754;
  reg [7:0] n7755;
  wire n7756;
  reg n7757;
  wire n7758;
  reg n7759;
  wire n7760;
  reg n7761;
  wire n7762;
  reg n7763;
  wire n7764;
  reg n7765;
  wire n7766;
  reg n7767;
  wire n7768;
  reg n7769;
  reg [7:0] n7770;
  wire n7771;
  wire [7:0] n7772;
  reg [7:0] n7773;
  wire [7:0] n7774;
  wire [6:0] n7775;
  wire [6:0] n7776;
  wire [6:0] n7777;
  wire [7:0] n7778;
  wire n7779;
  wire [7:0] n7780;
  wire [7:0] n7781;
  wire n7782;
  wire n7784;
  wire n7785;
  wire n7786;
  wire n7787;
  wire [7:0] n7788;
  wire [7:0] n7789;
  wire [15:0] n7790;
  wire [15:0] n7791;
  wire n7792;
  wire n7793;
  wire n7795;
  wire n7796;
  wire [6:0] n7797;
  wire n7798;
  wire n7799;
  wire n7800;
  wire [7:0] n7801;
  wire [7:0] n7802;
  wire [7:0] n7803;
  wire n7804;
  wire n7807;
  wire n7808;
  wire n7810;
  wire n7813;
  wire n7814;
  wire n7815;
  wire n7816;
  wire n7817;
  wire n7818;
  wire n7819;
  wire n7820;
  wire n7821;
  wire n7822;
  wire n7823;
  wire n7824;
  wire n7825;
  wire n7826;
  wire n7827;
  wire n7828;
  wire n7829;
  wire n7830;
  wire [6:0] n7831;
  wire [6:0] n7832;
  wire [6:0] n7833;
  wire n7834;
  wire n7836;
  wire n7837;
  wire n7838;
  wire n7839;
  wire n7840;
  wire [7:0] n7841;
  wire [3:0] n7842;
  wire [3:0] n7843;
  wire [7:0] n7844;
  wire [7:0] n7845;
  wire [3:0] n7846;
  wire [3:0] n7847;
  wire [7:0] n7848;
  wire [7:0] n7849;
  wire [7:0] n7850;
  wire n7851;
  wire [4:0] n7854;
  wire [4:0] n7855;
  wire [4:0] n7856;
  wire [4:0] n7858;
  wire n7861;
  wire n7862;
  wire n7863;
  wire n7864;
  wire [2:0] n7867;
  wire n7868;
  wire n7869;
  wire [2:0] n7870;
  wire [2:0] n7871;
  wire [1:0] n7873;
  wire n7874;
  wire n7876;
  wire n7877;
  wire n7878;
  wire [7:0] n7880;
  wire [7:0] n7881;
  wire n7882;
  wire n7883;
  wire n7884;
  wire n7885;
  wire n7886;
  wire n7887;
  wire n7889;
  wire n7891;
  wire n7892;
  wire n7894;
  wire n7895;
  wire n7896;
  wire n7897;
  wire n7898;
  wire n7900;
  wire n7901;
  wire n7902;
  wire n7904;
  wire n7906;
  wire n7908;
  wire n7910;
  wire n7912;
  wire [4:0] n7913;
  reg [7:0] n7914;
  reg [7:0] n7915;
  wire [7:0] n7916;
  reg [7:0] n7917;
  wire [7:0] n7918;
  reg [7:0] n7919;
  wire [7:0] n7920;
  reg [7:0] n7921;
  wire [7:0] n7922;
  wire [7:0] n7923;
  wire [7:0] n7924;
  wire [7:0] n7925;
  wire [7:0] n7926;
  wire [15:0] n7927;
  wire [15:0] n7928;
  wire [15:0] n7929;
  wire [7:0] n7930;
  wire [7:0] n7931;
  wire [7:0] n7932;
  wire [7:0] n7933;
  wire [7:0] n7934;
  wire n7935;
  wire [7:0] n7936;
  wire [15:0] n7937;
  wire [15:0] n7938;
  wire n7939;
  wire [15:0] n7940;
  wire [7:0] n7941;
  wire [1:0] n7942;
  wire n7943;
  wire n7944;
  wire n7945;
  wire n7946;
  wire [4:0] n7947;
  wire n7948;
  wire n7949;
  wire [3:0] n7950;
  wire n7951;
  wire n7952;
  wire [2:0] n7953;
  wire n7954;
  wire [15:0] n7957;
  wire [7:0] n7959;
  wire [7:0] n7960;
  wire [7:0] n7961;
  wire [7:0] n7962;
  wire [7:0] n7963;
  wire [7:0] n7964;
  wire [7:0] n7965;
  wire [15:0] n7966;
  wire [15:0] n7967;
  wire n7968;
  wire [15:0] n7969;
  wire [7:0] n7971;
  wire [1:0] n7973;
  wire [1:0] n7974;
  wire [1:0] n7976;
  wire n7978;
  wire n7980;
  wire [4:0] n7982;
  wire n7984;
  wire n7986;
  wire [3:0] n7988;
  wire n7990;
  wire n7992;
  wire [2:0] n7994;
  wire n7996;
  wire [1:0] n8085;
  wire [2:0] n8086;
  wire n8087;
  wire n8089;
  wire n8090;
  wire [1:0] n8091;
  wire n8093;
  wire n8094;
  wire n8095;
  wire [2:0] n8097;
  wire [2:0] n8098;
  wire [1:0] n8099;
  wire [2:0] n8100;
  wire n8101;
  wire n8103;
  wire n8104;
  wire [1:0] n8105;
  wire n8107;
  wire n8108;
  wire n8109;
  wire [2:0] n8111;
  wire [2:0] n8112;
  wire [1:0] n8113;
  wire [2:0] n8114;
  wire n8115;
  wire [2:0] n8117;
  wire [2:0] n8118;
  wire n8119;
  wire n8121;
  wire n8122;
  wire n8124;
  wire n8125;
  wire n8126;
  wire [2:0] n8128;
  wire [2:0] n8129;
  wire n8130;
  wire n8132;
  wire n8133;
  wire n8134;
  wire n8136;
  wire n8138;
  wire n8140;
  wire n8141;
  wire n8142;
  wire [2:0] n8143;
  wire n8145;
  wire n8146;
  wire n8148;
  wire n8151;
  wire n8152;
  wire [1:0] n8164;
  wire [2:0] n8165;
  wire n8167;
  wire n8169;
  wire n8171;
  wire n8172;
  wire n8173;
  wire n8174;
  wire n8175;
  wire n8177;
  wire n8178;
  wire [2:0] n8179;
  wire n8180;
  wire [2:0] n8182;
  wire n8184;
  wire n8186;
  wire n8188;
  wire n8189;
  wire n8190;
  wire n8191;
  wire n8192;
  wire [1:0] n8193;
  wire n8195;
  wire n8196;
  wire [2:0] n8197;
  wire [2:0] n8199;
  wire n8201;
  wire n8202;
  wire [2:0] n8203;
  wire [2:0] n8205;
  wire n8207;
  wire n8208;
  wire [2:0] n8209;
  wire [2:0] n8211;
  wire n8213;
  wire n8214;
  wire [2:0] n8215;
  wire [15:0] n8217;
  wire n8218;
  wire [15:0] n8219;
  wire [15:0] n8221;
  wire n8225;
  wire n8226;
  wire n8227;
  wire n8228;
  wire n8229;
  wire n8231;
  wire n8232;
  wire n8233;
  wire n8234;
  wire n8235;
  wire n8236;
  wire n8238;
  wire n8240;
  wire n8241;
  wire n8243;
  wire n8244;
  wire n8246;
  wire n8247;
  wire n8249;
  wire n8250;
  wire n8252;
  wire n8253;
  reg n8255;
  reg n8257;
  wire n8259;
  wire n8262;
  wire n8265;
  wire n8267;
  wire n8268;
  wire n8269;
  wire n8271;
  wire n8273;
  wire n8274;
  wire n8276;
  wire n8277;
  wire n8279;
  wire n8280;
  wire n8282;
  wire n8284;
  wire n8285;
  wire n8286;
  wire n8287;
  wire [1:0] n8288;
  wire n8290;
  wire n8292;
  wire n8293;
  wire n8295;
  wire n8296;
  reg n8298;
  reg n8300;
  wire n8301;
  wire n8302;
  wire n8307;
  wire n8308;
  wire [7:0] n8309;
  wire [7:0] n8310;
  wire [7:0] n8311;
  wire [7:0] n8312;
  wire n8314;
  wire n8315;
  wire [7:0] n8316;
  wire [7:0] n8317;
  wire [7:0] n8318;
  wire [7:0] n8319;
  wire n8320;
  wire n8322;
  wire n8324;
  wire n8325;
  wire n8327;
  wire n8329;
  wire n8330;
  wire n8331;
  wire n8332;
  wire [7:0] n8333;
  wire [7:0] n8334;
  wire [7:0] n8335;
  wire [7:0] n8336;
  wire [7:0] \regs.doah ;
  wire [7:0] \regs.doal ;
  wire [7:0] \regs.dobh ;
  wire [7:0] \regs.dobl ;
  wire [7:0] \regs.doch ;
  wire [7:0] \regs.docl ;
  wire n8349;
  wire n8350;
  wire [7:0] n8351;
  wire [7:0] n8352;
  wire [7:0] n8353;
  wire n8355;
  wire n8357;
  wire n8358;
  wire n8360;
  wire n8361;
  wire n8363;
  wire n8364;
  wire n8366;
  wire n8367;
  wire n8369;
  wire n8370;
  wire n8372;
  wire [7:0] n8373;
  wire n8375;
  wire [7:0] n8376;
  wire n8378;
  wire n8380;
  wire n8382;
  wire [7:0] n8383;
  wire n8385;
  wire [7:0] n8386;
  wire n8388;
  wire n8390;
  wire n8391;
  wire [7:0] n8394;
  wire n8396;
  wire [9:0] n8397;
  reg [7:0] n8400;
  wire n8402;
  wire n8403;
  wire [7:0] n8404;
  wire [7:0] n8405;
  wire [7:0] n8406;
  wire n8408;
  wire n8410;
  wire n8411;
  wire n8413;
  wire n8414;
  wire n8416;
  wire n8417;
  wire n8419;
  wire n8420;
  wire n8422;
  wire n8423;
  wire n8425;
  wire [7:0] n8426;
  wire n8428;
  wire [7:0] n8429;
  wire n8431;
  wire n8433;
  wire [5:0] n8434;
  reg [7:0] n8437;
  wire [7:0] n8438;
  wire [7:0] n8439;
  wire n8447;
  wire n8449;
  wire n8450;
  wire n8452;
  wire n8454;
  wire n8455;
  wire n8457;
  wire n8458;
  wire n8459;
  wire n8462;
  wire n8468;
  wire n8469;
  wire n8470;
  wire n8471_oldnmi_n;
  wire n8474;
  wire n8476;
  wire n8477;
  wire n8478;
  wire n8479;
  wire n8480;
  wire n8482;
  wire n8483;
  wire n8484;
  wire n8486;
  wire n8488;
  wire n8489;
  wire n8490;
  wire n8491;
  wire n8492;
  wire n8493;
  wire n8494;
  wire n8495;
  wire n8496;
  wire n8497;
  wire n8498;
  wire n8499;
  wire n8500;
  wire n8501;
  wire n8502;
  wire n8503;
  wire n8504;
  wire n8505;
  wire n8506;
  wire n8507;
  wire n8508;
  wire n8509;
  wire n8511;
  wire n8513;
  wire n8515;
  wire n8516;
  wire n8517;
  wire n8518;
  wire n8520;
  wire n8522;
  wire n8524;
  wire n8525;
  wire n8526;
  wire n8527;
  wire n8529;
  wire n8531;
  wire n8533;
  wire n8534;
  wire n8535;
  wire n8537;
  wire n8538;
  wire n8540;
  wire n8541;
  wire n8542;
  wire n8544;
  wire n8546;
  wire n8548;
  wire [2:0] n8550;
  wire n8552;
  wire n8556;
  wire [2:0] n8558;
  wire n8559;
  wire n8560;
  wire n8562;
  wire n8563;
  wire n8564;
  wire n8565;
  wire n8567;
  wire n8568;
  wire n8569;
  wire n8570;
  wire n8572;
  wire n8573;
  wire n8574;
  wire n8575;
  wire n8577;
  wire n8579;
  wire n8582;
  wire n8584;
  wire n8585;
  wire n8587;
  wire n8589;
  wire n8593;
  wire [2:0] n8596;
  wire n8598;
  wire [2:0] n8600;
  wire n8601;
  wire n8602;
  wire n8603;
  wire n8604;
  wire n8605;
  wire n8606;
  wire [2:0] n8607;
  wire n8608;
  wire n8609;
  wire n8610;
  wire n8611;
  wire n8612;
  wire n8613;
  wire [2:0] n8615;
  wire n8616;
  wire n8617;
  wire n8618;
  wire [2:0] n8619;
  wire n8620;
  wire n8621;
  wire n8622;
  wire [2:0] n8624;
  wire [2:0] n8625;
  wire n8626;
  wire n8627;
  wire n8630;
  wire n8631;
  wire [2:0] n8632;
  wire n8633;
  wire n8634;
  wire n8635;
  wire n8636;
  wire n8638;
  wire n8639;
  wire n8640;
  wire n8641;
  wire n8642;
  wire [2:0] n8644;
  wire [2:0] n8645;
  wire n8646;
  wire [2:0] n8647;
  wire [2:0] n8648;
  wire n8649;
  wire n8650;
  wire n8651;
  wire n8653;
  wire n8654;
  wire [2:0] n8655;
  wire n8656;
  wire n8657;
  wire n8658;
  wire [2:0] n8659;
  wire [2:0] n8660;
  wire n8661;
  wire n8662;
  wire n8663;
  wire n8665;
  wire n8667;
  wire [2:0] n8668;
  wire n8669;
  wire n8670;
  wire n8671;
  wire [2:0] n8672;
  wire [2:0] n8673;
  wire n8674;
  wire n8675;
  wire n8676;
  wire n8677;
  wire n8678;
  wire [2:0] n8679;
  wire n8680;
  wire n8681;
  wire n8683;
  wire n8685;
  wire n8686;
  wire [2:0] n8687;
  wire [2:0] n8688;
  wire n8689;
  wire n8690;
  wire n8691;
  wire n8692;
  wire n8693;
  wire n8694;
  wire [2:0] n8695;
  wire n8696;
  wire n8697;
  wire n8698;
  wire n8699;
  wire n8700;
  wire n8702;
  wire [2:0] n8704;
  wire [2:0] n8706;
  wire n8707;
  wire n8708;
  wire n8709;
  wire n8711;
  wire n8713;
  wire n8715;
  wire [2:0] n8717;
  wire n8719;
  wire n8721;
  wire n8723;
  wire n8725;
  wire n8727;
  wire n8728;
  wire n8779;
  wire n8780;
  wire n8781;
  wire [15:0] n8783;
  wire [15:0] n8784;
  wire [15:0] n8785;
  reg n8786;
  wire n8787;
  reg n8788;
  reg [15:0] n8789;
  reg [7:0] n8790;
  reg [7:0] n8791;
  reg [7:0] n8792;
  reg [7:0] n8793;
  reg [7:0] n8794;
  reg [7:0] n8795;
  reg [7:0] n8796;
  reg [15:0] n8797;
  reg [15:0] n8798;
  wire [2:0] n8799;
  reg [2:0] n8800;
  wire [2:0] n8801;
  reg [2:0] n8802;
  wire [2:0] n8803;
  reg [2:0] n8804;
  reg n8805;
  reg [15:0] n8806;
  reg [7:0] n8807;
  reg [1:0] n8808;
  wire [15:0] n8809;
  reg [15:0] n8810;
  reg [2:0] n8811;
  reg [2:0] n8812;
  reg n8813;
  reg n8814;
  reg n8815;
  reg n8816;
  reg n8817;
  reg n8818;
  reg [1:0] n8819;
  reg [1:0] n8820;
  reg [2:0] n8821;
  reg n8822;
  reg n8823;
  reg n8824;
  reg n8825;
  reg n8826;
  wire n8827;
  reg n8828;
  wire [7:0] n8829;
  reg [7:0] n8830;
  wire [7:0] n8831;
  reg [7:0] n8832;
  reg [4:0] n8833;
  reg n8834;
  reg n8835;
  reg [3:0] n8836;
  reg n8837;
  reg n8838;
  reg [2:0] n8839;
  reg n8840;
  reg n8841;
  reg n8842;
  wire n8843;
  wire n8844;
  reg n8845;
  assign m1_n = n8786; //(module output)
  assign iorq = iorq_i; //(module output)
  assign noread = \mcode.noread ; //(module output)
  assign write = \mcode.write ; //(module output)
  assign rfsh_n = n8788; //(module output)
  assign halt_n = n8468; //(module output)
  assign busak_n = n8469; //(module output)
  assign a = n8789; //(module output)
  assign \do  = n8790; //(module output)
  assign mc = mcycle; //(module output)
  assign ts = tstate; //(module output)
  assign intcycle_n = n8470; //(module output)
  assign inte = inte_ff1; //(module output)
  assign stop = i_djnz; //(module output)
  assign \reg  = n7169; //(module output)
  assign iset_out = iset; //(module output)
  // port/rtl/T80/T80:141
  assign acc = n8791; // (signal)
  // port/rtl/T80/T80:141
  assign f = n8792; // (signal)
  // port/rtl/T80/T80:142
  assign ap = n8793; // (signal)
  // port/rtl/T80/T80:142
  assign fp = n8794; // (signal)
  // port/rtl/T80/T80:143
  assign i = n8795; // (signal)
  // port/rtl/T80/T80:144
  assign r = n8796; // (signal)
  // port/rtl/T80/T80:145
  assign sp = n8797; // (signal)
  // port/rtl/T80/T80:145
  assign pc = n8798; // (signal)
  // port/rtl/T80/T80:147
  assign regdih = n8335; // (signal)
  // port/rtl/T80/T80:148
  assign regdil = n8336; // (signal)
  // port/rtl/T80/T80:149
  assign regbusa = n8783; // (signal)
  // port/rtl/T80/T80:150
  assign regbusb = n8784; // (signal)
  // port/rtl/T80/T80:151
  assign regbusc = n8785; // (signal)
  // port/rtl/T80/T80:152
  assign regaddra_r = n8800; // (signal)
  // port/rtl/T80/T80:153
  assign regaddra = n8179; // (signal)
  // port/rtl/T80/T80:154
  assign regaddrb_r = n8802; // (signal)
  // port/rtl/T80/T80:155
  assign regaddrb = n8215; // (signal)
  // port/rtl/T80/T80:156
  assign regaddrc = n8804; // (signal)
  // port/rtl/T80/T80:157
  assign regweh = n8301; // (signal)
  // port/rtl/T80/T80:158
  assign regwel = n8302; // (signal)
  // port/rtl/T80/T80:159
  assign alternate = n8805; // (signal)
  // port/rtl/T80/T80:162
  assign wz = n8806; // (signal)
  // port/rtl/T80/T80:163
  assign ir = n8807; // (signal)
  // port/rtl/T80/T80:164
  assign iset = n8808; // (signal)
  // port/rtl/T80/T80:165
  assign regbusa_r = n8810; // (signal)
  // port/rtl/T80/T80:167
  assign id16 = n8219; // (signal)
  // port/rtl/T80/T80:168
  assign save_mux = n7289; // (signal)
  // port/rtl/T80/T80:170
  assign tstate = n8811; // (signal)
  // port/rtl/T80/T80:171
  assign mcycle = n8812; // (signal)
  // port/rtl/T80/T80:172
  assign inte_ff1 = n8813; // (signal)
  // port/rtl/T80/T80:173
  assign inte_ff2 = n8814; // (signal)
  // port/rtl/T80/T80:174
  assign halt_ff = n8815; // (signal)
  // port/rtl/T80/T80:175
  assign busreq_s = n8816; // (signal)
  // port/rtl/T80/T80:176
  assign busack = n8817; // (signal)
  // port/rtl/T80/T80:177
  assign clken = n7262; // (signal)
  // port/rtl/T80/T80:178
  assign nmi_s = n8818; // (signal)
  // port/rtl/T80/T80:179
  assign istatus = n8819; // (signal)
  // port/rtl/T80/T80:181
  assign di_reg = di; // (signal)
  // port/rtl/T80/T80:182
  assign t_res = n7265; // (signal)
  // port/rtl/T80/T80:183
  assign xy_state = n8820; // (signal)
  // port/rtl/T80/T80:184
  assign pre_xy_f_m = n8821; // (signal)
  // port/rtl/T80/T80:185
  assign nextis_xy_fetch = n7287; // (signal)
  // port/rtl/T80/T80:186
  assign xy_ind = n8822; // (signal)
  // port/rtl/T80/T80:187
  assign no_btr = n8823; // (signal)
  // port/rtl/T80/T80:188
  assign btr_r = n8824; // (signal)
  // port/rtl/T80/T80:189
  assign auto_wait = n8781; // (signal)
  // port/rtl/T80/T80:190
  assign auto_wait_t1 = n8825; // (signal)
  // port/rtl/T80/T80:191
  assign auto_wait_t2 = n8826; // (signal)
  // port/rtl/T80/T80:192
  assign incdecz = n8828; // (signal)
  // port/rtl/T80/T80:195
  assign busb = n8830; // (signal)
  // port/rtl/T80/T80:196
  assign busa = n8832; // (signal)
  // port/rtl/T80/T80:201
  assign read_to_reg_r = n8833; // (signal)
  // port/rtl/T80/T80:202
  assign arith16_r = n8834; // (signal)
  // port/rtl/T80/T80:203
  assign z16_r = n8835; // (signal)
  // port/rtl/T80/T80:204
  assign alu_op_r = n8836; // (signal)
  // port/rtl/T80/T80:205
  assign save_alu_r = n8837; // (signal)
  // port/rtl/T80/T80:206
  assign preservec_r = n8838; // (signal)
  // port/rtl/T80/T80:207
  assign mcycles = n8839; // (signal)
  // port/rtl/T80/T80:212
  assign intcycle = n8840; // (signal)
  // port/rtl/T80/T80:213
  assign nmicycle = n8841; // (signal)
  // port/rtl/T80/T80:251
  assign i_rxdd = n8842; // (signal)
  // port/rtl/T80/T80:260
  assign regdir = n7194; // (signal)
  // port/rtl/T80/T80:266
  assign n7154 = {halt_ff, alternate};
  // port/rtl/T80/T80:266
  assign n7155 = {n7154, wz};
  // port/rtl/T80/T80:266
  assign n7156 = {n7155, inte_ff2};
  // port/rtl/T80/T80:266
  assign n7157 = {n7156, inte_ff1};
  // port/rtl/T80/T80:266
  assign n7158 = {n7157, istatus};
  // port/rtl/T80/T80:266
  assign n7159 = {n7158, dor};
  // port/rtl/T80/T80:266
  assign n7160 = {n7159, pc};
  // port/rtl/T80/T80:266
  assign n7161 = {n7160, sp};
  // port/rtl/T80/T80:266
  assign n7162 = {n7161, r};
  // port/rtl/T80/T80:266
  assign n7163 = {n7162, i};
  // port/rtl/T80/T80:266
  assign n7164 = {n7163, fp};
  // port/rtl/T80/T80:266
  assign n7165 = {n7164, ap};
  // port/rtl/T80/T80:266
  assign n7166 = {n7165, f};
  // port/rtl/T80/T80:266
  assign n7167 = {n7166, acc};
  // port/rtl/T80/T80:266
  assign n7168 = ~alternate;
  // port/rtl/T80/T80:266
  assign n7169 = n7168 ? n7167 : n7190;
  // port/rtl/T80/T80:267
  assign n7170 = {halt_ff, alternate};
  // port/rtl/T80/T80:267
  assign n7171 = {n7170, wz};
  // port/rtl/T80/T80:267
  assign n7172 = {n7171, inte_ff2};
  // port/rtl/T80/T80:267
  assign n7173 = {n7172, inte_ff1};
  // port/rtl/T80/T80:267
  assign n7174 = {n7173, istatus};
  // port/rtl/T80/T80:267
  assign n7175 = dor[127:112]; // extract
  // port/rtl/T80/T80:267
  assign n7176 = {n7174, n7175};
  // port/rtl/T80/T80:267
  assign n7177 = dor[47:0]; // extract
  // port/rtl/T80/T80:267
  assign n7178 = {n7176, n7177};
  // port/rtl/T80/T80:267
  assign n7179 = dor[63:48]; // extract
  // port/rtl/T80/T80:267
  assign n7180 = {n7178, n7179};
  // port/rtl/T80/T80:267
  assign n7181 = dor[111:64]; // extract
  // port/rtl/T80/T80:267
  assign n7182 = {n7180, n7181};
  // port/rtl/T80/T80:267
  assign n7183 = {n7182, pc};
  // port/rtl/T80/T80:268
  assign n7184 = {n7183, sp};
  // port/rtl/T80/T80:268
  assign n7185 = {n7184, r};
  // port/rtl/T80/T80:268
  assign n7186 = {n7185, i};
  // port/rtl/T80/T80:268
  assign n7187 = {n7186, fp};
  // port/rtl/T80/T80:268
  assign n7188 = {n7187, ap};
  // port/rtl/T80/T80:268
  assign n7189 = {n7188, f};
  // port/rtl/T80/T80:268
  assign n7190 = {n7189, acc};
  // port/rtl/T80/T80:270
  assign n7191 = dir[207:80]; // extract
  // port/rtl/T80/T80:270
  assign n7192 = dir[228]; // extract
  // port/rtl/T80/T80:270
  assign n7193 = ~n7192;
  // port/rtl/T80/T80:270
  assign n7194 = n7193 ? n7191 : n7209;
  // port/rtl/T80/T80:271
  assign n7195 = dir[207:192]; // extract
  // port/rtl/T80/T80:272
  assign n7196 = dir[127:112]; // extract
  // port/rtl/T80/T80:271
  assign n7197 = {n7195, n7196};
  // port/rtl/T80/T80:273
  assign n7198 = dir[111:96]; // extract
  // port/rtl/T80/T80:272
  assign n7199 = {n7197, n7198};
  // port/rtl/T80/T80:274
  assign n7200 = dir[95:80]; // extract
  // port/rtl/T80/T80:273
  assign n7201 = {n7199, n7200};
  // port/rtl/T80/T80:275
  assign n7202 = dir[143:128]; // extract
  // port/rtl/T80/T80:274
  assign n7203 = {n7201, n7202};
  // port/rtl/T80/T80:276
  assign n7204 = dir[191:176]; // extract
  // port/rtl/T80/T80:275
  assign n7205 = {n7203, n7204};
  // port/rtl/T80/T80:277
  assign n7206 = dir[175:160]; // extract
  // port/rtl/T80/T80:276
  assign n7207 = {n7205, n7206};
  // port/rtl/T80/T80:278
  assign n7208 = dir[159:144]; // extract
  // port/rtl/T80/T80:277
  assign n7209 = {n7207, n7208};
  // port/rtl/T80/T80:280
  t80_mcode_Brtl_0_0_1_2_3_4_5_6_7 mcode (
    .ir(ir),
    .iset(iset),
    .mcycle(mcycle),
    .f(f),
    .nmicycle(nmicycle),
    .intcycle(intcycle),
    .xy_state(xy_state),
    .mcycles(mcycles_d),
    .tstates(tstates),
    .prefix(prefix),
    .inc_pc(inc_pc),
    .inc_wz(inc_wz),
    .incdec_16(incdec_16),
    .read_to_reg(read_to_reg),
    .read_to_acc(read_to_acc),
    .set_busa_to(set_busa_to),
    .set_busb_to(set_busb_to),
    .alu_op(alu_op),
    .save_alu(save_alu),
    .preservec(preservec),
    .arith16(arith16),
    .set_addr_to(set_addr_to),
    .iorq(iorq_i),
    .jump(jump),
    .jumpe(jumpe),
    .jumpxy(jumpxy),
    .call(call),
    .rstp(rstp),
    .ldz(ldz),
    .ldw(ldw),
    .ldsphl(ldsphl),
    .special_ld(special_ld),
    .exchangedh(exchangedh),
    .exchangerp(exchangerp),
    .exchangeaf(exchangeaf),
    .exchangers(exchangers),
    .i_djnz(i_djnz),
    .i_cpl(i_cpl),
    .i_ccf(i_ccf),
    .i_scf(i_scf),
    .i_retn(i_retn),
    .i_bt(i_bt),
    .i_bc(i_bc),
    .i_btr(i_btr),
    .i_rld(i_rld),
    .i_rrd(i_rrd),
    .i_inrc(i_inrc),
    .setwz(setwz),
    .setdi(setdi),
    .setei(setei),
    .imode(imode),
    .halt(halt),
    .noread(\mcode.noread ),
    .write(\mcode.write ),
    .xybit_undoc(xybit_undoc));
  // port/rtl/T80/T80:348
  t80_alu_Brtl_0_0_1_2_3_4_5_6_7 alu (
    .arith16(arith16_r),
    .z16(z16_r),
    .wz(wz),
    .xy_state(xy_state),
    .alu_op(alu_op_r),
    .ir(n7258),
    .iset(iset),
    .busa(busa),
    .busb(busb),
    .f_in(f),
    .q(alu_q),
    .f_out(f_out));
  // port/rtl/T80/T80:365
  assign n7258 = ir[5:0]; // extract
  // port/rtl/T80/T80:373
  assign n7261 = ~busack;
  // port/rtl/T80/T80:373
  assign n7262 = cen & n7261;
  // port/rtl/T80/T80:375
  assign n7264 = tstate == tstates;
  // port/rtl/T80/T80:375
  assign n7265 = n7264 ? 1'b1 : 1'b0;
  // port/rtl/T80/T80:377
  assign n7269 = xy_state != 2'b00;
  // port/rtl/T80/T80:377
  assign n7270 = ~xy_ind;
  // port/rtl/T80/T80:377
  assign n7271 = n7270 & n7269;
  // port/rtl/T80/T80:378
  assign n7273 = set_addr_to == 3'b010;
  // port/rtl/T80/T80:379
  assign n7275 = mcycle == 3'b001;
  // port/rtl/T80/T80:379
  assign n7277 = ir == 8'b11001011;
  // port/rtl/T80/T80:379
  assign n7278 = n7277 & n7275;
  // port/rtl/T80/T80:378
  assign n7279 = n7273 | n7278;
  // port/rtl/T80/T80:380
  assign n7281 = mcycle == 3'b001;
  // port/rtl/T80/T80:380
  assign n7283 = ir == 8'b00110110;
  // port/rtl/T80/T80:380
  assign n7284 = n7283 & n7281;
  // port/rtl/T80/T80:379
  assign n7285 = n7279 | n7284;
  // port/rtl/T80/T80:377
  assign n7286 = n7285 & n7271;
  // port/rtl/T80/T80:377
  assign n7287 = n7286 ? 1'b1 : 1'b0;
  // port/rtl/T80/T80:382
  assign n7289 = exchangerp ? busb : n7291;
  // port/rtl/T80/T80:383
  assign n7290 = ~save_alu_r;
  // port/rtl/T80/T80:382
  assign n7291 = n7290 ? di_reg : alu_q;
  // port/rtl/T80/T80:390
  assign n7296 = ~reset_n;
  // port/rtl/T80/T80:423
  assign n7298 = dir[7:0]; // extract
  // port/rtl/T80/T80:424
  assign n7299 = dir[15:8]; // extract
  // port/rtl/T80/T80:425
  assign n7300 = dir[23:16]; // extract
  // port/rtl/T80/T80:426
  assign n7301 = dir[31:24]; // extract
  // port/rtl/T80/T80:427
  assign n7302 = dir[39:32]; // extract
  // port/rtl/T80/T80:428
  assign n7303 = dir[47:40]; // extract
  // port/rtl/T80/T80:429
  assign n7304 = dir[63:48]; // extract
  // port/rtl/T80/T80:430
  assign n7305 = dir[79:64]; // extract
  // port/rtl/T80/T80:431
  assign n7306 = dir[79:64]; // extract
  // port/rtl/T80/T80:432
  assign n7307 = dir[227:212]; // extract
  // port/rtl/T80/T80:433
  assign n7308 = dir[209:208]; // extract
  // port/rtl/T80/T80:437
  assign n7309 = dir[228]; // extract
  // port/rtl/T80/T80:457
  assign n7311 = imode != 2'b11;
  // port/rtl/T80/T80:450
  assign n7312 = n7943 ? imode : istatus;
  // port/rtl/T80/T80:463
  assign n7314 = iset == 2'b10;
  // port/rtl/T80/T80:463
  assign n7315 = alu_op[2]; // extract
  // port/rtl/T80/T80:463
  assign n7316 = ~n7315;
  // port/rtl/T80/T80:463
  assign n7317 = n7316 & n7314;
  // port/rtl/T80/T80:463
  assign n7318 = alu_op[0]; // extract
  // port/rtl/T80/T80:463
  assign n7319 = n7318 & n7317;
  // port/rtl/T80/T80:463
  assign n7321 = mcycle == 3'b011;
  // port/rtl/T80/T80:463
  assign n7322 = n7321 & n7319;
  // port/rtl/T80/T80:463
  assign n7325 = n7322 ? 1'b1 : 1'b0;
  // port/rtl/T80/T80:469
  assign n7327 = mcycle == 3'b001;
  // port/rtl/T80/T80:469
  assign n7328 = tstate[2]; // extract
  // port/rtl/T80/T80:469
  assign n7329 = ~n7328;
  // port/rtl/T80/T80:469
  assign n7330 = n7329 & n7327;
  // port/rtl/T80/T80:472
  assign n7332 = tstate == 3'b010;
  // port/rtl/T80/T80:472
  assign n7333 = wait_n & n7332;
  // port/rtl/T80/T80:476
  assign n7334 = r[6:0]; // extract
  // port/rtl/T80/T80:476
  assign n7336 = n7334 + 7'b0000001;
  // port/rtl/T80/T80:479
  assign n7337 = ~jump;
  // port/rtl/T80/T80:479
  assign n7338 = ~call;
  // port/rtl/T80/T80:479
  assign n7339 = n7338 & n7337;
  // port/rtl/T80/T80:479
  assign n7340 = ~nmicycle;
  // port/rtl/T80/T80:479
  assign n7341 = n7340 & n7339;
  // port/rtl/T80/T80:479
  assign n7342 = ~intcycle;
  // port/rtl/T80/T80:479
  assign n7343 = n7342 & n7341;
  // port/rtl/T80/T80:479
  assign n7344 = halt_ff | halt;
  // port/rtl/T80/T80:479
  assign n7345 = ~n7344;
  // port/rtl/T80/T80:479
  assign n7346 = n7345 & n7343;
  // port/rtl/T80/T80:480
  assign n7348 = pc + 16'b0000000000000001;
  // port/rtl/T80/T80:472
  assign n7349 = n7391 ? n7348 : pc;
  // port/rtl/T80/T80:483
  assign n7351 = istatus == 2'b01;
  // port/rtl/T80/T80:483
  assign n7352 = n7351 & intcycle;
  // port/rtl/T80/T80:485
  assign n7354 = istatus == 2'b10;
  // port/rtl/T80/T80:485
  assign n7355 = n7354 & intcycle;
  // port/rtl/T80/T80:485
  assign n7356 = halt_ff | n7355;
  // port/rtl/T80/T80:485
  assign n7357 = n7356 | nmicycle;
  // port/rtl/T80/T80:485
  assign n7359 = n7357 ? 8'b00000000 : dinst;
  // port/rtl/T80/T80:483
  assign n7361 = n7352 ? 8'b11111111 : n7359;
  // port/rtl/T80/T80:492
  assign n7363 = prefix != 2'b00;
  // port/rtl/T80/T80:493
  assign n7365 = prefix == 2'b11;
  // port/rtl/T80/T80:494
  assign n7366 = ir[5]; // extract
  // port/rtl/T80/T80:494
  assign n7369 = n7366 ? 2'b10 : 2'b01;
  // port/rtl/T80/T80:500
  assign n7371 = prefix == 2'b10;
  // port/rtl/T80/T80:500
  assign n7373 = n7371 ? 2'b00 : xy_state;
  // port/rtl/T80/T80:500
  assign n7375 = n7371 ? 1'b0 : xy_ind;
  // port/rtl/T80/T80:493
  assign n7377 = n7365 ? 2'b00 : prefix;
  // port/rtl/T80/T80:493
  assign n7378 = n7365 ? n7369 : n7373;
  // port/rtl/T80/T80:493
  assign n7379 = n7365 ? xy_ind : n7375;
  // port/rtl/T80/T80:492
  assign n7381 = n7363 ? n7377 : 2'b00;
  // port/rtl/T80/T80:492
  assign n7384 = n7363 ? n7378 : 2'b00;
  // port/rtl/T80/T80:492
  assign n7386 = n7363 ? n7379 : 1'b0;
  // port/rtl/T80/T80:472
  assign n7387 = {i, r};
  // port/rtl/T80/T80:472
  assign n7388 = n7333 ? n7387 : n8789;
  // port/rtl/T80/T80:144
  assign n7389 = r[6:0]; // extract
  // port/rtl/T80/T80:469
  assign n7390 = n7703 ? n7336 : n7389;
  // port/rtl/T80/T80:472
  assign n7391 = n7346 & n7333;
  // port/rtl/T80/T80:472
  assign n7392 = n7333 ? n7361 : ir;
  // port/rtl/T80/T80:472
  assign n7393 = n7333 ? n7381 : iset;
  // port/rtl/T80/T80:450
  assign n7394 = n7944 ? n7384 : xy_state;
  // port/rtl/T80/T80:472
  assign n7395 = n7333 ? n7386 : xy_ind;
  // port/rtl/T80/T80:515
  assign n7397 = mcycle == 3'b110;
  // port/rtl/T80/T80:517
  assign n7399 = prefix == 2'b01;
  // port/rtl/T80/T80:515
  assign n7401 = n7402 ? 2'b01 : iset;
  // port/rtl/T80/T80:515
  assign n7402 = n7399 & n7397;
  // port/rtl/T80/T80:515
  assign n7404 = n7397 ? 1'b1 : xy_ind;
  // port/rtl/T80/T80:523
  assign n7405 = i_bt | i_bc;
  // port/rtl/T80/T80:523
  assign n7406 = n7405 | i_btr;
  // port/rtl/T80/T80:523
  assign n7407 = ~no_btr;
  // port/rtl/T80/T80:523
  assign n7408 = n7406 & n7407;
  // port/rtl/T80/T80:526
  assign n7409 = wz[7:0]; // extract
  // port/rtl/T80/T80:528
  assign n7410 = wz[7:0]; // extract
  // port/rtl/T80/T80:532
  assign n7411 = call | rstp;
  // port/rtl/T80/T80:535
  assign n7412 = mcycle == mcycles;
  // port/rtl/T80/T80:535
  assign n7413 = nmicycle & n7412;
  // port/rtl/T80/T80:538
  assign n7415 = mcycle == 3'b011;
  // port/rtl/T80/T80:538
  assign n7416 = intcycle & n7415;
  // port/rtl/T80/T80:538
  assign n7418 = istatus == 2'b10;
  // port/rtl/T80/T80:538
  assign n7419 = n7418 & n7416;
  // port/rtl/T80/T80:540
  assign n7420 = wz[7:0]; // extract
  // port/rtl/T80/T80:542
  assign n7421 = wz[7:0]; // extract
  // port/rtl/T80/T80:546
  assign n7423 = xy_state == 2'b00;
  // port/rtl/T80/T80:549
  assign n7424 = nextis_xy_fetch ? pc : wz;
  // port/rtl/T80/T80:546
  assign n7425 = n7423 ? regbusc : n7424;
  // port/rtl/T80/T80:545
  assign n7427 = set_addr_to == 3'b010;
  // port/rtl/T80/T80:566
  assign n7428 = {acc, di_reg};
  // port/rtl/T80/T80:566
  assign n7431 = n7428 + 16'b0000000000000001;
  // port/rtl/T80/T80:555
  assign n7433 = set_addr_to == 3'b100;
  // port/rtl/T80/T80:567
  assign n7435 = set_addr_to == 3'b101;
  // port/rtl/T80/T80:576
  assign n7437 = setwz == 2'b01;
  // port/rtl/T80/T80:577
  assign n7440 = regbusc + 16'b0000000000000001;
  // port/rtl/T80/T80:576
  assign n7441 = n7437 ? n7440 : wz;
  // port/rtl/T80/T80:579
  assign n7443 = setwz == 2'b10;
  // port/rtl/T80/T80:580
  assign n7444 = regbusc[7:0]; // extract
  // port/rtl/T80/T80:580
  assign n7447 = n7444 + 8'b00000001;
  // port/rtl/T80/T80:579
  assign n7448 = {acc, n7447};
  // port/rtl/T80/T80:579
  assign n7449 = n7443 ? n7448 : n7441;
  // port/rtl/T80/T80:569
  assign n7451 = set_addr_to == 3'b000;
  // port/rtl/T80/T80:586
  assign n7453 = setwz == 2'b10;
  // port/rtl/T80/T80:587
  assign n7454 = regbusc[7:0]; // extract
  // port/rtl/T80/T80:587
  assign n7457 = n7454 + 8'b00000001;
  // port/rtl/T80/T80:586
  assign n7458 = {acc, n7457};
  // port/rtl/T80/T80:586
  assign n7459 = n7453 ? n7458 : wz;
  // port/rtl/T80/T80:584
  assign n7461 = set_addr_to == 3'b001;
  // port/rtl/T80/T80:592
  assign n7463 = wz + 16'b0000000000000001;
  // port/rtl/T80/T80:595
  assign n7464 = wz[7:0]; // extract
  // port/rtl/T80/T80:596
  assign n7466 = setwz == 2'b10;
  // port/rtl/T80/T80:597
  assign n7467 = wz[7:0]; // extract
  // port/rtl/T80/T80:597
  assign n7470 = n7467 + 8'b00000001;
  // port/rtl/T80/T80:596
  assign n7471 = {acc, n7470};
  // port/rtl/T80/T80:596
  assign n7472 = n7466 ? n7471 : wz;
  // port/rtl/T80/T80:591
  assign n7473 = {di_reg, n7464};
  // port/rtl/T80/T80:591
  assign n7474 = inc_wz ? n7463 : n7473;
  // port/rtl/T80/T80:591
  assign n7475 = inc_wz ? wz : n7472;
  // port/rtl/T80/T80:590
  assign n7477 = set_addr_to == 3'b110;
  // port/rtl/T80/T80:544
  assign n7478 = {n7477, n7461, n7451, n7435, n7433, n7427};
  // port/rtl/T80/T80:546
  assign n7479 = n7425[7:0]; // extract
  // port/rtl/T80/T80:145
  assign n7480 = sp[7:0]; // extract
  // port/rtl/T80/T80:151
  assign n7481 = regbusc[7:0]; // extract
  // port/rtl/T80/T80:151
  assign n7482 = regbusc[7:0]; // extract
  // port/rtl/T80/T80:591
  assign n7483 = n7474[7:0]; // extract
  // port/rtl/T80/T80:145
  assign n7484 = pc[7:0]; // extract
  // port/rtl/T80/T80:544
  always @*
    case (n7478)
      6'b100000: n7485 = n7483;
      6'b010000: n7485 = n7482;
      6'b001000: n7485 = n7481;
      6'b000100: n7485 = n7480;
      6'b000010: n7485 = di_reg;
      6'b000001: n7485 = n7479;
      default: n7485 = n7484;
    endcase
  // port/rtl/T80/T80:546
  assign n7486 = n7425[15:8]; // extract
  // port/rtl/T80/T80:145
  assign n7487 = sp[15:8]; // extract
  // port/rtl/T80/T80:151
  assign n7488 = regbusc[15:8]; // extract
  // port/rtl/T80/T80:151
  assign n7489 = regbusc[15:8]; // extract
  // port/rtl/T80/T80:591
  assign n7490 = n7474[15:8]; // extract
  // port/rtl/T80/T80:145
  assign n7491 = pc[15:8]; // extract
  // port/rtl/T80/T80:544
  always @*
    case (n7478)
      6'b100000: n7492 = n7490;
      6'b010000: n7492 = n7489;
      6'b001000: n7492 = n7488;
      6'b000100: n7492 = n7487;
      6'b000010: n7492 = acc;
      6'b000001: n7492 = n7486;
      default: n7492 = n7491;
    endcase
  // port/rtl/T80/T80:544
  always @*
    case (n7478)
      6'b100000: n7493 = n7475;
      6'b010000: n7493 = n7459;
      6'b001000: n7493 = n7449;
      6'b000100: n7493 = wz;
      6'b000010: n7493 = n7431;
      6'b000001: n7493 = wz;
      default: n7493 = wz;
    endcase
  // port/rtl/T80/T80:538
  assign n7494 = {n7492, n7485};
  // port/rtl/T80/T80:538
  assign n7495 = {i, n7420};
  // port/rtl/T80/T80:538
  assign n7496 = n7419 ? n7495 : n7494;
  // port/rtl/T80/T80:538
  assign n7497 = {i, n7421};
  // port/rtl/T80/T80:538
  assign n7498 = n7419 ? n7497 : pc;
  // port/rtl/T80/T80:538
  assign n7499 = n7419 ? wz : n7493;
  // port/rtl/T80/T80:535
  assign n7501 = n7413 ? 16'b0000000001100110 : n7496;
  // port/rtl/T80/T80:535
  assign n7503 = n7413 ? 16'b0000000001100110 : n7498;
  // port/rtl/T80/T80:535
  assign n7504 = n7413 ? wz : n7499;
  // port/rtl/T80/T80:532
  assign n7505 = n7411 ? wz : n7501;
  // port/rtl/T80/T80:532
  assign n7506 = n7411 ? wz : n7503;
  // port/rtl/T80/T80:532
  assign n7507 = n7411 ? wz : n7504;
  // port/rtl/T80/T80:529
  assign n7508 = jumpxy ? regbusc : n7505;
  // port/rtl/T80/T80:529
  assign n7509 = jumpxy ? regbusc : n7506;
  // port/rtl/T80/T80:529
  assign n7510 = jumpxy ? wz : n7507;
  // port/rtl/T80/T80:524
  assign n7511 = {di_reg, n7409};
  // port/rtl/T80/T80:524
  assign n7512 = jump ? n7511 : n7508;
  // port/rtl/T80/T80:524
  assign n7513 = {di_reg, n7410};
  // port/rtl/T80/T80:524
  assign n7514 = jump ? n7513 : n7509;
  // port/rtl/T80/T80:524
  assign n7515 = jump ? wz : n7510;
  // port/rtl/T80/T80:606
  assign n7517 = setwz == 2'b11;
  // port/rtl/T80/T80:606
  assign n7518 = n7517 ? id16 : n7515;
  // port/rtl/T80/T80:615
  assign n7519 = ~acc;
  // port/rtl/T80/T80:616
  assign n7520 = acc[5]; // extract
  // port/rtl/T80/T80:616
  assign n7521 = ~n7520;
  // port/rtl/T80/T80:618
  assign n7523 = acc[3]; // extract
  // port/rtl/T80/T80:618
  assign n7524 = ~n7523;
  // port/rtl/T80/T80:522
  assign n7526 = n7554 ? n7519 : acc;
  // port/rtl/T80/T80:613
  assign n7527 = {n7521, 1'b1, n7524};
  // port/rtl/T80/T80:141
  assign n7528 = f[1]; // extract
  // port/rtl/T80/T80:613
  assign n7529 = i_cpl ? 1'b1 : n7528;
  // port/rtl/T80/T80:141
  assign n7530 = f[5:3]; // extract
  // port/rtl/T80/T80:613
  assign n7531 = i_cpl ? n7527 : n7530;
  // port/rtl/T80/T80:623
  assign n7532 = f[0]; // extract
  // port/rtl/T80/T80:623
  assign n7533 = ~n7532;
  // port/rtl/T80/T80:624
  assign n7534 = acc[5]; // extract
  // port/rtl/T80/T80:625
  assign n7535 = f[0]; // extract
  // port/rtl/T80/T80:626
  assign n7536 = acc[3]; // extract
  // port/rtl/T80/T80:621
  assign n7538 = {1'b0, n7533};
  // port/rtl/T80/T80:621
  assign n7539 = {n7534, n7535, n7536};
  // port/rtl/T80/T80:141
  assign n7540 = f[0]; // extract
  // port/rtl/T80/T80:141
  assign n7541 = {n7529, n7540};
  // port/rtl/T80/T80:621
  assign n7542 = i_ccf ? n7538 : n7541;
  // port/rtl/T80/T80:621
  assign n7543 = i_ccf ? n7539 : n7531;
  // port/rtl/T80/T80:632
  assign n7545 = acc[5]; // extract
  // port/rtl/T80/T80:634
  assign n7547 = acc[3]; // extract
  // port/rtl/T80/T80:629
  assign n7549 = {1'b0, 1'b1};
  // port/rtl/T80/T80:629
  assign n7550 = {n7545, 1'b0, n7547};
  // port/rtl/T80/T80:629
  assign n7551 = i_scf ? n7549 : n7542;
  // port/rtl/T80/T80:629
  assign n7552 = i_scf ? n7550 : n7543;
  // port/rtl/T80/T80:522
  assign n7553 = t_res ? n7512 : n8789;
  // port/rtl/T80/T80:522
  assign n7554 = i_cpl & t_res;
  // port/rtl/T80/T80:141
  assign n7555 = f[1:0]; // extract
  // port/rtl/T80/T80:522
  assign n7556 = t_res ? n7551 : n7555;
  // port/rtl/T80/T80:141
  assign n7557 = f[5:3]; // extract
  // port/rtl/T80/T80:522
  assign n7558 = t_res ? n7552 : n7557;
  // port/rtl/T80/T80:522
  assign n7559 = t_res ? n7514 : pc;
  // port/rtl/T80/T80:522
  assign n7560 = t_res ? n7518 : wz;
  // port/rtl/T80/T80:522
  assign n7561 = t_res ? n7408 : btr_r;
  // port/rtl/T80/T80:522
  assign n7563 = t_res ? alu_op : 4'b0000;
  // port/rtl/T80/T80:522
  assign n7565 = t_res ? save_alu : 1'b0;
  // port/rtl/T80/T80:639
  assign n7567 = tstate == 3'b010;
  // port/rtl/T80/T80:639
  assign n7568 = i_btr & n7567;
  // port/rtl/T80/T80:639
  assign n7569 = ir[0]; // extract
  // port/rtl/T80/T80:639
  assign n7570 = n7569 & n7568;
  // port/rtl/T80/T80:639
  assign n7572 = tstate == 3'b001;
  // port/rtl/T80/T80:639
  assign n7573 = i_btr & n7572;
  // port/rtl/T80/T80:639
  assign n7574 = ir[0]; // extract
  // port/rtl/T80/T80:639
  assign n7575 = ~n7574;
  // port/rtl/T80/T80:639
  assign n7576 = n7575 & n7573;
  // port/rtl/T80/T80:639
  assign n7577 = n7570 | n7576;
  // port/rtl/T80/T80:640
  assign n7579 = {1'b0, di_reg};
  // port/rtl/T80/T80:640
  assign n7580 = id16[7:0]; // extract
  // port/rtl/T80/T80:640
  assign n7582 = {1'b0, n7580};
  // port/rtl/T80/T80:640
  assign n7583 = n7579 + n7582;
  // port/rtl/T80/T80:641
  assign n7584 = di_reg[7]; // extract
  // port/rtl/T80/T80:642
  assign n7585 = n7583[8]; // extract
  // port/rtl/T80/T80:643
  assign n7586 = n7583[8]; // extract
  // port/rtl/T80/T80:644
  assign n7588 = n7583 & 9'b000000111;
  // port/rtl/T80/T80:644
  assign n7590 = {1'b0, busa};
  // port/rtl/T80/T80:644
  assign n7591 = n7588 ^ n7590;
  // port/rtl/T80/T80:645
  assign n7592 = n7591[0]; // extract
  // port/rtl/T80/T80:645
  assign n7593 = n7591[1]; // extract
  // port/rtl/T80/T80:645
  assign n7594 = n7592 ^ n7593;
  // port/rtl/T80/T80:645
  assign n7595 = n7591[2]; // extract
  // port/rtl/T80/T80:645
  assign n7596 = n7594 ^ n7595;
  // port/rtl/T80/T80:645
  assign n7597 = n7591[3]; // extract
  // port/rtl/T80/T80:645
  assign n7598 = n7596 ^ n7597;
  // port/rtl/T80/T80:645
  assign n7599 = n7591[4]; // extract
  // port/rtl/T80/T80:645
  assign n7600 = n7598 ^ n7599;
  // port/rtl/T80/T80:645
  assign n7601 = n7591[5]; // extract
  // port/rtl/T80/T80:645
  assign n7602 = n7600 ^ n7601;
  // port/rtl/T80/T80:645
  assign n7603 = n7591[6]; // extract
  // port/rtl/T80/T80:645
  assign n7604 = n7602 ^ n7603;
  // port/rtl/T80/T80:645
  assign n7605 = n7591[7]; // extract
  // port/rtl/T80/T80:645
  assign n7606 = n7604 ^ n7605;
  // port/rtl/T80/T80:645
  assign n7607 = ~n7606;
  // port/rtl/T80/T80:639
  assign n7608 = {n7607, n7584, n7585};
  // port/rtl/T80/T80:141
  assign n7609 = f[2]; // extract
  // port/rtl/T80/T80:141
  assign n7610 = {n7609, n7556};
  // port/rtl/T80/T80:639
  assign n7611 = n7577 ? n7608 : n7610;
  // port/rtl/T80/T80:141
  assign n7612 = n7558[1]; // extract
  // port/rtl/T80/T80:639
  assign n7613 = n7577 ? n7586 : n7612;
  // port/rtl/T80/T80:141
  assign n7614 = n7558[2]; // extract
  // port/rtl/T80/T80:141
  assign n7615 = n7558[0]; // extract
  // port/rtl/T80/T80:648
  assign n7618 = tstate == 3'b010;
  // port/rtl/T80/T80:648
  assign n7619 = wait_n & n7618;
  // port/rtl/T80/T80:649
  assign n7621 = iset == 2'b01;
  // port/rtl/T80/T80:649
  assign n7623 = mcycle == 3'b111;
  // port/rtl/T80/T80:649
  assign n7624 = n7623 & n7621;
  // port/rtl/T80/T80:648
  assign n7625 = n7646 ? dinst : ir;
  // port/rtl/T80/T80:653
  assign n7626 = {{8{di_reg[7]}}, di_reg}; // sext
  // port/rtl/T80/T80:653
  assign n7627 = pc + n7626;
  // port/rtl/T80/T80:654
  assign n7628 = {{8{di_reg[7]}}, di_reg}; // sext
  // port/rtl/T80/T80:654
  assign n7629 = pc + n7628;
  // port/rtl/T80/T80:656
  assign n7631 = pc + 16'b0000000000000001;
  // port/rtl/T80/T80:655
  assign n7632 = inc_pc ? n7631 : n7559;
  // port/rtl/T80/T80:652
  assign n7633 = jumpe ? n7627 : n7632;
  // port/rtl/T80/T80:652
  assign n7634 = jumpe ? n7629 : n7560;
  // port/rtl/T80/T80:659
  assign n7636 = pc - 16'b0000000000000010;
  // port/rtl/T80/T80:658
  assign n7637 = btr_r ? n7636 : n7633;
  // port/rtl/T80/T80:663
  assign n7638 = ir[5:3]; // extract
  // port/rtl/T80/T80:162
  assign n7640 = n7639[15:6]; // extract
  // port/rtl/T80/T80:162
  assign n7641 = n7639[2:0]; // extract
  // port/rtl/T80/T80:661
  assign n7642 = {n7640, n7638, n7641};
  // port/rtl/T80/T80:661
  assign n7643 = rstp ? n7642 : n7634;
  // port/rtl/T80/T80:648
  assign n7644 = n7619 ? n7637 : n7559;
  // port/rtl/T80/T80:648
  assign n7645 = n7619 ? n7643 : n7560;
  // port/rtl/T80/T80:648
  assign n7646 = n7624 & n7619;
  // port/rtl/T80/T80:666
  assign n7648 = tstate == 3'b011;
  // port/rtl/T80/T80:666
  assign n7650 = mcycle == 3'b110;
  // port/rtl/T80/T80:666
  assign n7651 = n7650 & n7648;
  // port/rtl/T80/T80:667
  assign n7652 = {{8{di_reg[7]}}, di_reg}; // sext
  // port/rtl/T80/T80:667
  assign n7653 = regbusc + n7652;
  // port/rtl/T80/T80:666
  assign n7654 = n7651 ? n7653 : n7645;
  // port/rtl/T80/T80:670
  assign n7656 = mcycle == 3'b011;
  // port/rtl/T80/T80:670
  assign n7658 = tstate == 3'b100;
  // port/rtl/T80/T80:670
  assign n7659 = n7658 & n7656;
  // port/rtl/T80/T80:670
  assign n7660 = ~no_btr;
  // port/rtl/T80/T80:670
  assign n7661 = n7660 & n7659;
  // port/rtl/T80/T80:671
  assign n7662 = i_bt | i_bc;
  // port/rtl/T80/T80:672
  assign n7665 = pc - 16'b0000000000000001;
  // port/rtl/T80/T80:670
  assign n7666 = n7667 ? n7665 : n7654;
  // port/rtl/T80/T80:670
  assign n7667 = n7662 & n7661;
  // port/rtl/T80/T80:676
  assign n7669 = tstate == 3'b010;
  // port/rtl/T80/T80:676
  assign n7670 = wait_n & n7669;
  // port/rtl/T80/T80:676
  assign n7672 = tstate == 3'b100;
  // port/rtl/T80/T80:676
  assign n7674 = mcycle == 3'b001;
  // port/rtl/T80/T80:676
  assign n7675 = n7674 & n7672;
  // port/rtl/T80/T80:676
  assign n7676 = n7670 | n7675;
  // port/rtl/T80/T80:677
  assign n7677 = incdec_16[2:0]; // extract
  // port/rtl/T80/T80:677
  assign n7679 = n7677 == 3'b111;
  // port/rtl/T80/T80:678
  assign n7680 = incdec_16[3]; // extract
  // port/rtl/T80/T80:679
  assign n7682 = sp - 16'b0000000000000001;
  // port/rtl/T80/T80:681
  assign n7684 = sp + 16'b0000000000000001;
  // port/rtl/T80/T80:678
  assign n7685 = n7680 ? n7682 : n7684;
  // port/rtl/T80/T80:676
  assign n7686 = n7687 ? n7685 : sp;
  // port/rtl/T80/T80:676
  assign n7687 = n7679 & n7676;
  // port/rtl/T80/T80:686
  assign n7688 = ldsphl ? regbusc : n7686;
  // port/rtl/T80/T80:689
  assign n7689 = exchangeaf ? ap : n7526;
  // port/rtl/T80/T80:141
  assign n7690 = f[7:6]; // extract
  // port/rtl/T80/T80:141
  assign n7691 = {n7690, n7614, n7613, n7615, n7611};
  // port/rtl/T80/T80:689
  assign n7692 = exchangeaf ? fp : n7691;
  // port/rtl/T80/T80:689
  assign n7693 = exchangeaf ? acc : ap;
  // port/rtl/T80/T80:689
  assign n7694 = exchangeaf ? f : fp;
  // port/rtl/T80/T80:696
  assign n7695 = ~alternate;
  // port/rtl/T80/T80:695
  assign n7696 = exchangers ? n7695 : alternate;
  // port/rtl/T80/T80:469
  assign n7697 = n7330 ? n7388 : n7553;
  // port/rtl/T80/T80:469
  assign n7698 = n7330 ? acc : n7689;
  // port/rtl/T80/T80:469
  assign n7699 = n7330 ? f : n7692;
  // port/rtl/T80/T80:469
  assign n7700 = n7330 ? ap : n7693;
  // port/rtl/T80/T80:469
  assign n7701 = n7330 ? fp : n7694;
  // port/rtl/T80/T80:469
  assign n7703 = n7333 & n7330;
  // port/rtl/T80/T80:469
  assign n7704 = n7330 ? sp : n7688;
  // port/rtl/T80/T80:469
  assign n7705 = n7330 ? n7349 : n7644;
  // port/rtl/T80/T80:469
  assign n7706 = n7330 ? alternate : n7696;
  // port/rtl/T80/T80:469
  assign n7707 = n7330 ? wz : n7666;
  // port/rtl/T80/T80:469
  assign n7708 = n7330 ? n7392 : n7625;
  // port/rtl/T80/T80:469
  assign n7709 = n7330 ? n7393 : n7401;
  // port/rtl/T80/T80:469
  assign n7710 = n7333 & n7330;
  // port/rtl/T80/T80:469
  assign n7711 = n7330 ? n7395 : n7404;
  // port/rtl/T80/T80:469
  assign n7712 = n7330 ? btr_r : n7561;
  // port/rtl/T80/T80:469
  assign n7714 = n7330 ? 4'b0000 : n7563;
  // port/rtl/T80/T80:469
  assign n7717 = n7330 ? 1'b0 : n7565;
  // port/rtl/T80/T80:700
  assign n7721 = tstate == 3'b011;
  // port/rtl/T80/T80:162
  assign n7722 = n7707[7:0]; // extract
  // port/rtl/T80/T80:701
  assign n7723 = ldz ? di_reg : n7722;
  // port/rtl/T80/T80:162
  assign n7724 = n7707[15:8]; // extract
  // port/rtl/T80/T80:704
  assign n7725 = ldw ? di_reg : n7724;
  // port/rtl/T80/T80:708
  assign n7726 = special_ld[2]; // extract
  // port/rtl/T80/T80:709
  assign n7727 = special_ld[1:0]; // extract
  // port/rtl/T80/T80:713
  assign n7728 = i[7]; // extract
  // port/rtl/T80/T80:715
  assign n7730 = i == 8'b00000000;
  // port/rtl/T80/T80:715
  assign n7733 = n7730 ? 1'b1 : 1'b0;
  // port/rtl/T80/T80:721
  assign n7734 = i[5]; // extract
  // port/rtl/T80/T80:723
  assign n7736 = i[3]; // extract
  // port/rtl/T80/T80:710
  assign n7739 = n7727 == 2'b00;
  // port/rtl/T80/T80:730
  assign n7740 = r[7]; // extract
  // port/rtl/T80/T80:732
  assign n7742 = r == 8'b00000000;
  // port/rtl/T80/T80:732
  assign n7745 = n7742 ? 1'b1 : 1'b0;
  // port/rtl/T80/T80:738
  assign n7746 = r[5]; // extract
  // port/rtl/T80/T80:740
  assign n7748 = r[3]; // extract
  // port/rtl/T80/T80:727
  assign n7751 = n7727 == 2'b01;
  // port/rtl/T80/T80:743
  assign n7753 = n7727 == 2'b10;
  // port/rtl/T80/T80:709
  assign n7754 = {n7753, n7751, n7739};
  // port/rtl/T80/T80:709
  always @*
    case (n7754)
      3'b100: n7755 = n7698;
      3'b010: n7755 = r;
      3'b001: n7755 = i;
      default: n7755 = n7698;
    endcase
  // port/rtl/T80/T80:141
  assign n7756 = n7699[1]; // extract
  // port/rtl/T80/T80:709
  always @*
    case (n7754)
      3'b100: n7757 = n7756;
      3'b010: n7757 = 1'b0;
      3'b001: n7757 = 1'b0;
      default: n7757 = n7756;
    endcase
  // port/rtl/T80/T80:141
  assign n7758 = n7699[2]; // extract
  // port/rtl/T80/T80:709
  always @*
    case (n7754)
      3'b100: n7759 = n7758;
      3'b010: n7759 = inte_ff2;
      3'b001: n7759 = inte_ff2;
      default: n7759 = n7758;
    endcase
  // port/rtl/T80/T80:141
  assign n7760 = n7699[3]; // extract
  // port/rtl/T80/T80:709
  always @*
    case (n7754)
      3'b100: n7761 = n7760;
      3'b010: n7761 = n7748;
      3'b001: n7761 = n7736;
      default: n7761 = n7760;
    endcase
  // port/rtl/T80/T80:141
  assign n7762 = n7699[4]; // extract
  // port/rtl/T80/T80:709
  always @*
    case (n7754)
      3'b100: n7763 = n7762;
      3'b010: n7763 = 1'b0;
      3'b001: n7763 = 1'b0;
      default: n7763 = n7762;
    endcase
  // port/rtl/T80/T80:141
  assign n7764 = n7699[5]; // extract
  // port/rtl/T80/T80:709
  always @*
    case (n7754)
      3'b100: n7765 = n7764;
      3'b010: n7765 = n7746;
      3'b001: n7765 = n7734;
      default: n7765 = n7764;
    endcase
  // port/rtl/T80/T80:141
  assign n7766 = n7699[6]; // extract
  // port/rtl/T80/T80:709
  always @*
    case (n7754)
      3'b100: n7767 = n7766;
      3'b010: n7767 = n7745;
      3'b001: n7767 = n7733;
      default: n7767 = n7766;
    endcase
  // port/rtl/T80/T80:141
  assign n7768 = n7699[7]; // extract
  // port/rtl/T80/T80:709
  always @*
    case (n7754)
      3'b100: n7769 = n7768;
      3'b010: n7769 = n7740;
      3'b001: n7769 = n7728;
      default: n7769 = n7768;
    endcase
  // port/rtl/T80/T80:709
  always @*
    case (n7754)
      3'b100: n7770 = acc;
      3'b010: n7770 = i;
      3'b001: n7770 = i;
      default: n7770 = i;
    endcase
  // port/rtl/T80/T80:144
  assign n7771 = r[7]; // extract
  // port/rtl/T80/T80:144
  assign n7772 = {n7771, n7390};
  // port/rtl/T80/T80:709
  always @*
    case (n7754)
      3'b100: n7773 = n7772;
      3'b010: n7773 = n7772;
      3'b001: n7773 = n7772;
      default: n7773 = acc;
    endcase
  // port/rtl/T80/T80:700
  assign n7774 = n7782 ? n7755 : n7698;
  // port/rtl/T80/T80:708
  assign n7775 = {n7769, n7767, n7765, n7763, n7761, n7759, n7757};
  // port/rtl/T80/T80:141
  assign n7776 = n7699[7:1]; // extract
  // port/rtl/T80/T80:700
  assign n7777 = n7784 ? n7775 : n7776;
  // port/rtl/T80/T80:450
  assign n7778 = n7935 ? n7770 : i;
  // port/rtl/T80/T80:144
  assign n7779 = r[7]; // extract
  // port/rtl/T80/T80:144
  assign n7780 = {n7779, n7390};
  // port/rtl/T80/T80:708
  assign n7781 = n7726 ? n7773 : n7780;
  // port/rtl/T80/T80:700
  assign n7782 = n7726 & n7721;
  // port/rtl/T80/T80:700
  assign n7784 = n7726 & n7721;
  // port/rtl/T80/T80:141
  assign n7785 = n7699[0]; // extract
  // port/rtl/T80/T80:700
  assign n7786 = n7726 & n7721;
  // port/rtl/T80/T80:144
  assign n7787 = r[7]; // extract
  // port/rtl/T80/T80:144
  assign n7788 = {n7787, n7390};
  // port/rtl/T80/T80:700
  assign n7789 = n7721 ? n7781 : n7788;
  // port/rtl/T80/T80:700
  assign n7790 = {n7725, n7723};
  // port/rtl/T80/T80:700
  assign n7791 = n7721 ? n7790 : n7707;
  // port/rtl/T80/T80:751
  assign n7792 = ~i_djnz;
  // port/rtl/T80/T80:751
  assign n7793 = save_alu_r & n7792;
  // port/rtl/T80/T80:751
  assign n7795 = alu_op_r == 4'b1001;
  // port/rtl/T80/T80:751
  assign n7796 = n7793 | n7795;
  // port/rtl/T80/T80:760
  assign n7797 = f_out[7:1]; // extract
  // port/rtl/T80/T80:761
  assign n7798 = ~preservec_r;
  // port/rtl/T80/T80:762
  assign n7799 = f_out[0]; // extract
  // port/rtl/T80/T80:761
  assign n7800 = n7798 ? n7799 : n7785;
  // port/rtl/T80/T80:751
  assign n7801 = {n7797, n7800};
  // port/rtl/T80/T80:141
  assign n7802 = {n7777, n7785};
  // port/rtl/T80/T80:751
  assign n7803 = n7796 ? n7801 : n7802;
  // port/rtl/T80/T80:766
  assign n7804 = i_inrc & t_res;
  // port/rtl/T80/T80:769
  assign n7807 = di_reg[3]; // extract
  // port/rtl/T80/T80:770
  assign n7808 = di_reg[5]; // extract
  // port/rtl/T80/T80:771
  assign n7810 = di_reg == 8'b00000000;
  // port/rtl/T80/T80:771
  assign n7813 = n7810 ? 1'b1 : 1'b0;
  // port/rtl/T80/T80:776
  assign n7814 = di_reg[7]; // extract
  // port/rtl/T80/T80:777
  assign n7815 = di_reg[0]; // extract
  // port/rtl/T80/T80:777
  assign n7816 = di_reg[1]; // extract
  // port/rtl/T80/T80:777
  assign n7817 = n7815 ^ n7816;
  // port/rtl/T80/T80:777
  assign n7818 = di_reg[2]; // extract
  // port/rtl/T80/T80:777
  assign n7819 = n7817 ^ n7818;
  // port/rtl/T80/T80:777
  assign n7820 = di_reg[3]; // extract
  // port/rtl/T80/T80:777
  assign n7821 = n7819 ^ n7820;
  // port/rtl/T80/T80:778
  assign n7822 = di_reg[4]; // extract
  // port/rtl/T80/T80:777
  assign n7823 = n7821 ^ n7822;
  // port/rtl/T80/T80:778
  assign n7824 = di_reg[5]; // extract
  // port/rtl/T80/T80:778
  assign n7825 = n7823 ^ n7824;
  // port/rtl/T80/T80:778
  assign n7826 = di_reg[6]; // extract
  // port/rtl/T80/T80:778
  assign n7827 = n7825 ^ n7826;
  // port/rtl/T80/T80:778
  assign n7828 = di_reg[7]; // extract
  // port/rtl/T80/T80:778
  assign n7829 = n7827 ^ n7828;
  // port/rtl/T80/T80:777
  assign n7830 = ~n7829;
  // port/rtl/T80/T80:766
  assign n7831 = {n7814, n7813, n7808, 1'b0, n7807, n7830, 1'b0};
  // port/rtl/T80/T80:141
  assign n7832 = n7803[7:1]; // extract
  // port/rtl/T80/T80:766
  assign n7833 = n7804 ? n7831 : n7832;
  // port/rtl/T80/T80:141
  assign n7834 = n7803[0]; // extract
  // port/rtl/T80/T80:781
  assign n7836 = tstate == 3'b001;
  // port/rtl/T80/T80:781
  assign n7837 = ~auto_wait_t1;
  // port/rtl/T80/T80:781
  assign n7838 = n7837 & n7836;
  // port/rtl/T80/T80:783
  assign n7839 = i_rld | i_rrd;
  // port/rtl/T80/T80:784
  assign n7840 = ~i_rxdd;
  // port/rtl/T80/T80:784
  assign n7841 = n7840 ? busb : n8790;
  // port/rtl/T80/T80:788
  assign n7842 = busa[3:0]; // extract
  // port/rtl/T80/T80:789
  assign n7843 = busb[3:0]; // extract
  // port/rtl/T80/T80:787
  assign n7844 = {n7843, n7842};
  // port/rtl/T80/T80:787
  assign n7845 = i_rld ? n7844 : n7841;
  // port/rtl/T80/T80:792
  assign n7846 = busb[7:4]; // extract
  // port/rtl/T80/T80:793
  assign n7847 = busa[3:0]; // extract
  // port/rtl/T80/T80:791
  assign n7848 = {n7847, n7846};
  // port/rtl/T80/T80:791
  assign n7849 = i_rrd ? n7848 : n7845;
  // port/rtl/T80/T80:781
  assign n7850 = n7838 ? n7849 : n8790;
  // port/rtl/T80/T80:450
  assign n7851 = n7954 ? n7839 : i_rxdd;
  // port/rtl/T80/T80:800
  assign n7854 = {1'b1, 4'b0111};
  // port/rtl/T80/T80:201
  assign n7855 = {read_to_reg, set_busa_to};
  // port/rtl/T80/T80:800
  assign n7856 = read_to_acc ? n7854 : n7855;
  // port/rtl/T80/T80:797
  assign n7858 = t_res ? n7856 : 5'b00000;
  // port/rtl/T80/T80:806
  assign n7861 = tstate == 3'b001;
  // port/rtl/T80/T80:806
  assign n7862 = i_bt & n7861;
  // port/rtl/T80/T80:807
  assign n7863 = alu_q[3]; // extract
  // port/rtl/T80/T80:808
  assign n7864 = alu_q[1]; // extract
  // port/rtl/T80/T80:806
  assign n7867 = {n7864, 1'b0, n7863};
  // port/rtl/T80/T80:141
  assign n7868 = n7833[0]; // extract
  // port/rtl/T80/T80:806
  assign n7869 = n7862 ? 1'b0 : n7868;
  // port/rtl/T80/T80:141
  assign n7870 = n7833[4:2]; // extract
  // port/rtl/T80/T80:806
  assign n7871 = n7862 ? n7867 : n7870;
  // port/rtl/T80/T80:141
  assign n7873 = n7833[6:5]; // extract
  // port/rtl/T80/T80:141
  assign n7874 = n7833[1]; // extract
  // port/rtl/T80/T80:812
  assign n7876 = tstate == 3'b001;
  // port/rtl/T80/T80:812
  assign n7877 = i_bc & n7876;
  // port/rtl/T80/T80:813
  assign n7878 = f_out[4]; // extract
  // port/rtl/T80/T80:813
  assign n7880 = {7'b0000000, n7878};
  // port/rtl/T80/T80:813
  assign n7881 = alu_q - n7880;
  // port/rtl/T80/T80:814
  assign n7882 = n7881[3]; // extract
  // port/rtl/T80/T80:815
  assign n7883 = n7881[1]; // extract
  // port/rtl/T80/T80:141
  assign n7884 = n7871[0]; // extract
  // port/rtl/T80/T80:812
  assign n7885 = n7877 ? n7882 : n7884;
  // port/rtl/T80/T80:141
  assign n7886 = n7871[2]; // extract
  // port/rtl/T80/T80:812
  assign n7887 = n7877 ? n7883 : n7886;
  // port/rtl/T80/T80:141
  assign n7889 = n7871[1]; // extract
  // port/rtl/T80/T80:817
  assign n7891 = i_bc | i_bt;
  // port/rtl/T80/T80:817
  assign n7892 = n7891 ? incdecz : n7874;
  // port/rtl/T80/T80:821
  assign n7894 = tstate == 3'b001;
  // port/rtl/T80/T80:821
  assign n7895 = ~save_alu_r;
  // port/rtl/T80/T80:821
  assign n7896 = n7895 & n7894;
  // port/rtl/T80/T80:821
  assign n7897 = ~auto_wait_t1;
  // port/rtl/T80/T80:821
  assign n7898 = n7897 & n7896;
  // port/rtl/T80/T80:822
  assign n7900 = alu_op_r != 4'b0111;
  // port/rtl/T80/T80:822
  assign n7901 = n7900 & save_alu_r;
  // port/rtl/T80/T80:821
  assign n7902 = n7898 | n7901;
  // port/rtl/T80/T80:824
  assign n7904 = read_to_reg_r == 5'b10111;
  // port/rtl/T80/T80:826
  assign n7906 = read_to_reg_r == 5'b10110;
  // port/rtl/T80/T80:828
  assign n7908 = read_to_reg_r == 5'b11000;
  // port/rtl/T80/T80:830
  assign n7910 = read_to_reg_r == 5'b11001;
  // port/rtl/T80/T80:832
  assign n7912 = read_to_reg_r == 5'b11011;
  // port/rtl/T80/T80:823
  assign n7913 = {n7912, n7910, n7908, n7906, n7904};
  // port/rtl/T80/T80:823
  always @*
    case (n7913)
      5'b10000: n7914 = n7850;
      5'b01000: n7914 = n7850;
      5'b00100: n7914 = n7850;
      5'b00010: n7914 = save_mux;
      5'b00001: n7914 = n7850;
      default: n7914 = n7850;
    endcase
  // port/rtl/T80/T80:823
  always @*
    case (n7913)
      5'b10000: n7915 = n7774;
      5'b01000: n7915 = n7774;
      5'b00100: n7915 = n7774;
      5'b00010: n7915 = n7774;
      5'b00001: n7915 = save_mux;
      default: n7915 = n7774;
    endcase
  // port/rtl/T80/T80:141
  assign n7916 = {n7873, n7887, n7889, n7885, n7892, n7869, n7834};
  // port/rtl/T80/T80:823
  always @*
    case (n7913)
      5'b10000: n7917 = save_mux;
      5'b01000: n7917 = n7916;
      5'b00100: n7917 = n7916;
      5'b00010: n7917 = n7916;
      5'b00001: n7917 = n7916;
      default: n7917 = n7916;
    endcase
  // port/rtl/T80/T80:145
  assign n7918 = n7704[7:0]; // extract
  // port/rtl/T80/T80:823
  always @*
    case (n7913)
      5'b10000: n7919 = n7918;
      5'b01000: n7919 = n7918;
      5'b00100: n7919 = save_mux;
      5'b00010: n7919 = n7918;
      5'b00001: n7919 = n7918;
      default: n7919 = n7918;
    endcase
  // port/rtl/T80/T80:145
  assign n7920 = n7704[15:8]; // extract
  // port/rtl/T80/T80:823
  always @*
    case (n7913)
      5'b10000: n7921 = n7920;
      5'b01000: n7921 = save_mux;
      5'b00100: n7921 = n7920;
      5'b00010: n7921 = n7920;
      5'b00001: n7921 = n7920;
      default: n7921 = n7920;
    endcase
  // port/rtl/T80/T80:836
  assign n7922 = xybit_undoc ? alu_q : n7914;
  // port/rtl/T80/T80:821
  assign n7923 = n7902 ? n7922 : n7850;
  // port/rtl/T80/T80:821
  assign n7924 = n7902 ? n7915 : n7774;
  // port/rtl/T80/T80:141
  assign n7925 = {n7873, n7887, n7889, n7885, n7892, n7869, n7834};
  // port/rtl/T80/T80:821
  assign n7926 = n7902 ? n7917 : n7925;
  // port/rtl/T80/T80:821
  assign n7927 = {n7921, n7919};
  // port/rtl/T80/T80:821
  assign n7928 = n7902 ? n7927 : n7704;
  // port/rtl/T80/T80:450
  assign n7929 = clken ? n7697 : n8789;
  // port/rtl/T80/T80:450
  assign n7930 = clken ? n7923 : n8790;
  // port/rtl/T80/T80:450
  assign n7931 = clken ? n7924 : acc;
  // port/rtl/T80/T80:450
  assign n7932 = clken ? n7926 : f;
  // port/rtl/T80/T80:450
  assign n7933 = clken ? n7700 : ap;
  // port/rtl/T80/T80:450
  assign n7934 = clken ? n7701 : fp;
  // port/rtl/T80/T80:450
  assign n7935 = n7786 & clken;
  // port/rtl/T80/T80:450
  assign n7936 = clken ? n7789 : r;
  // port/rtl/T80/T80:450
  assign n7937 = clken ? n7928 : sp;
  // port/rtl/T80/T80:450
  assign n7938 = clken ? n7705 : pc;
  // port/rtl/T80/T80:450
  assign n7939 = clken ? n7706 : alternate;
  // port/rtl/T80/T80:450
  assign n7940 = clken ? n7791 : wz;
  // port/rtl/T80/T80:450
  assign n7941 = clken ? n7708 : ir;
  // port/rtl/T80/T80:450
  assign n7942 = clken ? n7709 : iset;
  // port/rtl/T80/T80:450
  assign n7943 = n7311 & clken;
  // port/rtl/T80/T80:450
  assign n7944 = n7710 & clken;
  // port/rtl/T80/T80:450
  assign n7945 = clken ? n7711 : xy_ind;
  // port/rtl/T80/T80:450
  assign n7946 = clken ? n7712 : btr_r;
  // port/rtl/T80/T80:450
  assign n7947 = clken ? n7858 : read_to_reg_r;
  // port/rtl/T80/T80:450
  assign n7948 = clken ? arith16 : arith16_r;
  // port/rtl/T80/T80:450
  assign n7949 = clken ? n7325 : z16_r;
  // port/rtl/T80/T80:450
  assign n7950 = clken ? n7714 : alu_op_r;
  // port/rtl/T80/T80:450
  assign n7951 = clken ? n7717 : save_alu_r;
  // port/rtl/T80/T80:450
  assign n7952 = clken ? preservec : preservec_r;
  // port/rtl/T80/T80:450
  assign n7953 = clken ? mcycles_d : mcycles;
  // port/rtl/T80/T80:450
  assign n7954 = n7838 & clken;
  // port/rtl/T80/T80:422
  assign n7957 = dirset ? n7306 : n7929;
  // port/rtl/T80/T80:422
  assign n7959 = dirset ? 8'b00000000 : n7930;
  // port/rtl/T80/T80:422
  assign n7960 = dirset ? n7298 : n7931;
  // port/rtl/T80/T80:422
  assign n7961 = dirset ? n7299 : n7932;
  // port/rtl/T80/T80:422
  assign n7962 = dirset ? n7300 : n7933;
  // port/rtl/T80/T80:422
  assign n7963 = dirset ? n7301 : n7934;
  // port/rtl/T80/T80:422
  assign n7964 = dirset ? n7302 : n7778;
  // port/rtl/T80/T80:422
  assign n7965 = dirset ? n7303 : n7936;
  // port/rtl/T80/T80:422
  assign n7966 = dirset ? n7304 : n7937;
  // port/rtl/T80/T80:422
  assign n7967 = dirset ? n7305 : n7938;
  // port/rtl/T80/T80:422
  assign n7968 = dirset ? n7309 : n7939;
  // port/rtl/T80/T80:422
  assign n7969 = dirset ? n7307 : n7940;
  // port/rtl/T80/T80:422
  assign n7971 = dirset ? 8'b00000000 : n7941;
  // port/rtl/T80/T80:422
  assign n7973 = dirset ? 2'b00 : n7942;
  // port/rtl/T80/T80:422
  assign n7974 = dirset ? n7308 : n7312;
  // port/rtl/T80/T80:422
  assign n7976 = dirset ? 2'b00 : n7394;
  // port/rtl/T80/T80:422
  assign n7978 = dirset ? 1'b0 : n7945;
  // port/rtl/T80/T80:422
  assign n7980 = dirset ? 1'b0 : n7946;
  // port/rtl/T80/T80:422
  assign n7982 = dirset ? 5'b00000 : n7947;
  // port/rtl/T80/T80:422
  assign n7984 = dirset ? 1'b0 : n7948;
  // port/rtl/T80/T80:422
  assign n7986 = dirset ? 1'b0 : n7949;
  // port/rtl/T80/T80:422
  assign n7988 = dirset ? 4'b0000 : n7950;
  // port/rtl/T80/T80:422
  assign n7990 = dirset ? 1'b0 : n7951;
  // port/rtl/T80/T80:422
  assign n7992 = dirset ? 1'b0 : n7952;
  // port/rtl/T80/T80:422
  assign n7994 = dirset ? 3'b001 : n7953;
  // port/rtl/T80/T80:422
  assign n7996 = dirset ? 1'b0 : n7851;
  // port/rtl/T80/T80:854
  assign n8085 = set_busa_to[2:1]; // extract
  // port/rtl/T80/T80:854
  assign n8086 = {alternate, n8085};
  // port/rtl/T80/T80:855
  assign n8087 = ~xy_ind;
  // port/rtl/T80/T80:855
  assign n8089 = xy_state != 2'b00;
  // port/rtl/T80/T80:855
  assign n8090 = n8089 & n8087;
  // port/rtl/T80/T80:855
  assign n8091 = set_busa_to[2:1]; // extract
  // port/rtl/T80/T80:855
  assign n8093 = n8091 == 2'b10;
  // port/rtl/T80/T80:855
  assign n8094 = n8093 & n8090;
  // port/rtl/T80/T80:856
  assign n8095 = xy_state[1]; // extract
  // port/rtl/T80/T80:856
  assign n8097 = {n8095, 2'b11};
  // port/rtl/T80/T80:855
  assign n8098 = n8094 ? n8097 : n8086;
  // port/rtl/T80/T80:860
  assign n8099 = set_busb_to[2:1]; // extract
  // port/rtl/T80/T80:860
  assign n8100 = {alternate, n8099};
  // port/rtl/T80/T80:861
  assign n8101 = ~xy_ind;
  // port/rtl/T80/T80:861
  assign n8103 = xy_state != 2'b00;
  // port/rtl/T80/T80:861
  assign n8104 = n8103 & n8101;
  // port/rtl/T80/T80:861
  assign n8105 = set_busb_to[2:1]; // extract
  // port/rtl/T80/T80:861
  assign n8107 = n8105 == 2'b10;
  // port/rtl/T80/T80:861
  assign n8108 = n8107 & n8104;
  // port/rtl/T80/T80:862
  assign n8109 = xy_state[1]; // extract
  // port/rtl/T80/T80:862
  assign n8111 = {n8109, 2'b11};
  // port/rtl/T80/T80:861
  assign n8112 = n8108 ? n8111 : n8100;
  // port/rtl/T80/T80:866
  assign n8113 = set_addr_to[1:0]; // extract
  // port/rtl/T80/T80:866
  assign n8114 = {alternate, n8113};
  // port/rtl/T80/T80:868
  assign n8115 = jumpxy | ldsphl;
  // port/rtl/T80/T80:869
  assign n8117 = {alternate, 2'b10};
  // port/rtl/T80/T80:868
  assign n8118 = n8115 ? n8117 : n8114;
  // port/rtl/T80/T80:871
  assign n8119 = jumpxy | ldsphl;
  // port/rtl/T80/T80:871
  assign n8121 = xy_state != 2'b00;
  // port/rtl/T80/T80:871
  assign n8122 = n8121 & n8119;
  // port/rtl/T80/T80:871
  assign n8124 = mcycle == 3'b110;
  // port/rtl/T80/T80:871
  assign n8125 = n8122 | n8124;
  // port/rtl/T80/T80:872
  assign n8126 = xy_state[1]; // extract
  // port/rtl/T80/T80:872
  assign n8128 = {n8126, 2'b11};
  // port/rtl/T80/T80:871
  assign n8129 = n8125 ? n8128 : n8118;
  // port/rtl/T80/T80:875
  assign n8130 = save_alu_r & i_djnz;
  // port/rtl/T80/T80:875
  assign n8132 = 1'b1 & n8130;
  // port/rtl/T80/T80:876
  assign n8133 = f_out[6]; // extract
  // port/rtl/T80/T80:875
  assign n8134 = n8132 ? n8133 : incdecz;
  // port/rtl/T80/T80:878
  assign n8136 = tstate == 3'b010;
  // port/rtl/T80/T80:878
  assign n8138 = tstate == 3'b011;
  // port/rtl/T80/T80:878
  assign n8140 = mcycle == 3'b001;
  // port/rtl/T80/T80:878
  assign n8141 = n8140 & n8138;
  // port/rtl/T80/T80:878
  assign n8142 = n8136 | n8141;
  // port/rtl/T80/T80:878
  assign n8143 = incdec_16[2:0]; // extract
  // port/rtl/T80/T80:878
  assign n8145 = n8143 == 3'b100;
  // port/rtl/T80/T80:878
  assign n8146 = n8145 & n8142;
  // port/rtl/T80/T80:879
  assign n8148 = id16 == 16'b0000000000000000;
  // port/rtl/T80/T80:879
  assign n8151 = n8148 ? 1'b0 : 1'b1;
  // port/rtl/T80/T80:878
  assign n8152 = n8146 ? n8151 : n8134;
  // port/rtl/T80/T80:893
  assign n8164 = incdec_16[1:0]; // extract
  // port/rtl/T80/T80:893
  assign n8165 = {alternate, n8164};
  // port/rtl/T80/T80:893
  assign n8167 = tstate == 3'b010;
  // port/rtl/T80/T80:894
  assign n8169 = tstate == 3'b011;
  // port/rtl/T80/T80:894
  assign n8171 = mcycle == 3'b001;
  // port/rtl/T80/T80:894
  assign n8172 = n8171 & n8169;
  // port/rtl/T80/T80:894
  assign n8173 = incdec_16[2]; // extract
  // port/rtl/T80/T80:894
  assign n8174 = n8173 & n8172;
  // port/rtl/T80/T80:893
  assign n8175 = n8167 | n8174;
  // port/rtl/T80/T80:894
  assign n8177 = xy_state == 2'b00;
  // port/rtl/T80/T80:894
  assign n8178 = n8177 & n8175;
  // port/rtl/T80/T80:893
  assign n8179 = n8178 ? n8165 : n8197;
  // port/rtl/T80/T80:895
  assign n8180 = xy_state[1]; // extract
  // port/rtl/T80/T80:895
  assign n8182 = {n8180, 2'b11};
  // port/rtl/T80/T80:895
  assign n8184 = tstate == 3'b010;
  // port/rtl/T80/T80:896
  assign n8186 = tstate == 3'b011;
  // port/rtl/T80/T80:896
  assign n8188 = mcycle == 3'b001;
  // port/rtl/T80/T80:896
  assign n8189 = n8188 & n8186;
  // port/rtl/T80/T80:896
  assign n8190 = incdec_16[2]; // extract
  // port/rtl/T80/T80:896
  assign n8191 = n8190 & n8189;
  // port/rtl/T80/T80:895
  assign n8192 = n8184 | n8191;
  // port/rtl/T80/T80:896
  assign n8193 = incdec_16[1:0]; // extract
  // port/rtl/T80/T80:896
  assign n8195 = n8193 == 2'b10;
  // port/rtl/T80/T80:896
  assign n8196 = n8195 & n8192;
  // port/rtl/T80/T80:894
  assign n8197 = n8196 ? n8182 : n8203;
  // port/rtl/T80/T80:898
  assign n8199 = {alternate, 2'b10};
  // port/rtl/T80/T80:898
  assign n8201 = tstate == 3'b011;
  // port/rtl/T80/T80:898
  assign n8202 = n8201 & exchangedh;
  // port/rtl/T80/T80:896
  assign n8203 = n8202 ? n8199 : n8209;
  // port/rtl/T80/T80:899
  assign n8205 = {alternate, 2'b01};
  // port/rtl/T80/T80:899
  assign n8207 = tstate == 3'b100;
  // port/rtl/T80/T80:899
  assign n8208 = n8207 & exchangedh;
  // port/rtl/T80/T80:898
  assign n8209 = n8208 ? n8205 : regaddra_r;
  // port/rtl/T80/T80:905
  assign n8211 = {alternate, 2'b01};
  // port/rtl/T80/T80:905
  assign n8213 = tstate == 3'b011;
  // port/rtl/T80/T80:905
  assign n8214 = n8213 & exchangedh;
  // port/rtl/T80/T80:905
  assign n8215 = n8214 ? n8211 : regaddrb_r;
  // port/rtl/T80/T80:909
  assign n8217 = regbusa - 16'b0000000000000001;
  // port/rtl/T80/T80:909
  assign n8218 = incdec_16[3]; // extract
  // port/rtl/T80/T80:909
  assign n8219 = n8218 ? n8217 : n8221;
  // port/rtl/T80/T80:910
  assign n8221 = regbusa + 16'b0000000000000001;
  // port/rtl/T80/T80:917
  assign n8225 = tstate == 3'b001;
  // port/rtl/T80/T80:917
  assign n8226 = ~save_alu_r;
  // port/rtl/T80/T80:917
  assign n8227 = n8226 & n8225;
  // port/rtl/T80/T80:917
  assign n8228 = ~auto_wait_t1;
  // port/rtl/T80/T80:917
  assign n8229 = n8228 & n8227;
  // port/rtl/T80/T80:918
  assign n8231 = alu_op_r != 4'b0111;
  // port/rtl/T80/T80:918
  assign n8232 = n8231 & save_alu_r;
  // port/rtl/T80/T80:917
  assign n8233 = n8229 | n8232;
  // port/rtl/T80/T80:921
  assign n8234 = read_to_reg_r[0]; // extract
  // port/rtl/T80/T80:921
  assign n8235 = ~n8234;
  // port/rtl/T80/T80:922
  assign n8236 = read_to_reg_r[0]; // extract
  // port/rtl/T80/T80:920
  assign n8238 = read_to_reg_r == 5'b10000;
  // port/rtl/T80/T80:920
  assign n8240 = read_to_reg_r == 5'b10001;
  // port/rtl/T80/T80:920
  assign n8241 = n8238 | n8240;
  // port/rtl/T80/T80:920
  assign n8243 = read_to_reg_r == 5'b10010;
  // port/rtl/T80/T80:920
  assign n8244 = n8241 | n8243;
  // port/rtl/T80/T80:920
  assign n8246 = read_to_reg_r == 5'b10011;
  // port/rtl/T80/T80:920
  assign n8247 = n8244 | n8246;
  // port/rtl/T80/T80:920
  assign n8249 = read_to_reg_r == 5'b10100;
  // port/rtl/T80/T80:920
  assign n8250 = n8247 | n8249;
  // port/rtl/T80/T80:920
  assign n8252 = read_to_reg_r == 5'b10101;
  // port/rtl/T80/T80:920
  assign n8253 = n8250 | n8252;
  // port/rtl/T80/T80:919
  always @*
    case (n8253)
      1'b1: n8255 = n8235;
      default: n8255 = 1'b0;
    endcase
  // port/rtl/T80/T80:919
  always @*
    case (n8253)
      1'b1: n8257 = n8236;
      default: n8257 = 1'b0;
    endcase
  // port/rtl/T80/T80:917
  assign n8259 = n8233 ? n8255 : 1'b0;
  // port/rtl/T80/T80:917
  assign n8262 = n8233 ? n8257 : 1'b0;
  // port/rtl/T80/T80:927
  assign n8265 = tstate == 3'b011;
  // port/rtl/T80/T80:927
  assign n8267 = tstate == 3'b100;
  // port/rtl/T80/T80:927
  assign n8268 = n8265 | n8267;
  // port/rtl/T80/T80:927
  assign n8269 = n8268 & exchangedh;
  // port/rtl/T80/T80:927
  assign n8271 = n8269 ? 1'b1 : n8259;
  // port/rtl/T80/T80:927
  assign n8273 = n8269 ? 1'b1 : n8262;
  // port/rtl/T80/T80:932
  assign n8274 = incdec_16[2]; // extract
  // port/rtl/T80/T80:932
  assign n8276 = tstate == 3'b010;
  // port/rtl/T80/T80:932
  assign n8277 = wait_n & n8276;
  // port/rtl/T80/T80:932
  assign n8279 = mcycle != 3'b001;
  // port/rtl/T80/T80:932
  assign n8280 = n8279 & n8277;
  // port/rtl/T80/T80:932
  assign n8282 = tstate == 3'b011;
  // port/rtl/T80/T80:932
  assign n8284 = mcycle == 3'b001;
  // port/rtl/T80/T80:932
  assign n8285 = n8284 & n8282;
  // port/rtl/T80/T80:932
  assign n8286 = n8280 | n8285;
  // port/rtl/T80/T80:932
  assign n8287 = n8286 & n8274;
  // port/rtl/T80/T80:933
  assign n8288 = incdec_16[1:0]; // extract
  // port/rtl/T80/T80:934
  assign n8290 = n8288 == 2'b00;
  // port/rtl/T80/T80:934
  assign n8292 = n8288 == 2'b01;
  // port/rtl/T80/T80:934
  assign n8293 = n8290 | n8292;
  // port/rtl/T80/T80:934
  assign n8295 = n8288 == 2'b10;
  // port/rtl/T80/T80:934
  assign n8296 = n8293 | n8295;
  // port/rtl/T80/T80:933
  always @*
    case (n8296)
      1'b1: n8298 = 1'b1;
      default: n8298 = n8271;
    endcase
  // port/rtl/T80/T80:933
  always @*
    case (n8296)
      1'b1: n8300 = 1'b1;
      default: n8300 = n8273;
    endcase
  // port/rtl/T80/T80:932
  assign n8301 = n8287 ? n8298 : n8271;
  // port/rtl/T80/T80:932
  assign n8302 = n8287 ? n8300 : n8273;
  // port/rtl/T80/T80:948
  assign n8307 = tstate == 3'b011;
  // port/rtl/T80/T80:948
  assign n8308 = n8307 & exchangedh;
  // port/rtl/T80/T80:949
  assign n8309 = regbusb[15:8]; // extract
  // port/rtl/T80/T80:950
  assign n8310 = regbusb[7:0]; // extract
  // port/rtl/T80/T80:948
  assign n8311 = n8308 ? n8309 : save_mux;
  // port/rtl/T80/T80:948
  assign n8312 = n8308 ? n8310 : save_mux;
  // port/rtl/T80/T80:952
  assign n8314 = tstate == 3'b100;
  // port/rtl/T80/T80:952
  assign n8315 = n8314 & exchangedh;
  // port/rtl/T80/T80:953
  assign n8316 = regbusa_r[15:8]; // extract
  // port/rtl/T80/T80:954
  assign n8317 = regbusa_r[7:0]; // extract
  // port/rtl/T80/T80:952
  assign n8318 = n8315 ? n8316 : n8311;
  // port/rtl/T80/T80:952
  assign n8319 = n8315 ? n8317 : n8312;
  // port/rtl/T80/T80:957
  assign n8320 = incdec_16[2]; // extract
  // port/rtl/T80/T80:957
  assign n8322 = tstate == 3'b010;
  // port/rtl/T80/T80:957
  assign n8324 = mcycle != 3'b001;
  // port/rtl/T80/T80:957
  assign n8325 = n8324 & n8322;
  // port/rtl/T80/T80:957
  assign n8327 = tstate == 3'b011;
  // port/rtl/T80/T80:957
  assign n8329 = mcycle == 3'b001;
  // port/rtl/T80/T80:957
  assign n8330 = n8329 & n8327;
  // port/rtl/T80/T80:957
  assign n8331 = n8325 | n8330;
  // port/rtl/T80/T80:957
  assign n8332 = n8331 & n8320;
  // port/rtl/T80/T80:958
  assign n8333 = id16[15:8]; // extract
  // port/rtl/T80/T80:959
  assign n8334 = id16[7:0]; // extract
  // port/rtl/T80/T80:957
  assign n8335 = n8332 ? n8333 : n8318;
  // port/rtl/T80/T80:957
  assign n8336 = n8332 ? n8334 : n8319;
  // port/rtl/T80/T80:963
  t80_reg_Brtl regs (
    .clk(clk_n),
    .cen(clken),
    .weh(regweh),
    .wel(regwel),
    .addra(regaddra),
    .addrb(regaddrb),
    .addrc(regaddrc),
    .dih(regdih),
    .dil(regdil),
    .dirset(dirset),
    .dir(regdir),
    .doah(\regs.doah ),
    .doal(\regs.doal ),
    .dobh(\regs.dobh ),
    .dobl(\regs.dobl ),
    .doch(\regs.doch ),
    .docl(\regs.docl ),
    .dor(dor));
  // port/rtl/T80/T80:994
  assign n8349 = set_busb_to == 4'b0111;
  // port/rtl/T80/T80:997
  assign n8350 = set_busb_to[0]; // extract
  // port/rtl/T80/T80:998
  assign n8351 = regbusb[7:0]; // extract
  // port/rtl/T80/T80:1000
  assign n8352 = regbusb[15:8]; // extract
  // port/rtl/T80/T80:997
  assign n8353 = n8350 ? n8351 : n8352;
  // port/rtl/T80/T80:996
  assign n8355 = set_busb_to == 4'b0000;
  // port/rtl/T80/T80:996
  assign n8357 = set_busb_to == 4'b0001;
  // port/rtl/T80/T80:996
  assign n8358 = n8355 | n8357;
  // port/rtl/T80/T80:996
  assign n8360 = set_busb_to == 4'b0010;
  // port/rtl/T80/T80:996
  assign n8361 = n8358 | n8360;
  // port/rtl/T80/T80:996
  assign n8363 = set_busb_to == 4'b0011;
  // port/rtl/T80/T80:996
  assign n8364 = n8361 | n8363;
  // port/rtl/T80/T80:996
  assign n8366 = set_busb_to == 4'b0100;
  // port/rtl/T80/T80:996
  assign n8367 = n8364 | n8366;
  // port/rtl/T80/T80:996
  assign n8369 = set_busb_to == 4'b0101;
  // port/rtl/T80/T80:996
  assign n8370 = n8367 | n8369;
  // port/rtl/T80/T80:1002
  assign n8372 = set_busb_to == 4'b0110;
  // port/rtl/T80/T80:1005
  assign n8373 = sp[7:0]; // extract
  // port/rtl/T80/T80:1004
  assign n8375 = set_busb_to == 4'b1000;
  // port/rtl/T80/T80:1007
  assign n8376 = sp[15:8]; // extract
  // port/rtl/T80/T80:1006
  assign n8378 = set_busb_to == 4'b1001;
  // port/rtl/T80/T80:1008
  assign n8380 = set_busb_to == 4'b1010;
  // port/rtl/T80/T80:1010
  assign n8382 = set_busb_to == 4'b1011;
  // port/rtl/T80/T80:1013
  assign n8383 = pc[7:0]; // extract
  // port/rtl/T80/T80:1012
  assign n8385 = set_busb_to == 4'b1100;
  // port/rtl/T80/T80:1015
  assign n8386 = pc[15:8]; // extract
  // port/rtl/T80/T80:1014
  assign n8388 = set_busb_to == 4'b1101;
  // port/rtl/T80/T80:1017
  assign n8390 = ir == 8'b01110001;
  // port/rtl/T80/T80:1017
  assign n8391 = out0 & n8390;
  // port/rtl/T80/T80:1017
  assign n8394 = n8391 ? 8'b11111111 : 8'b00000000;
  // port/rtl/T80/T80:1016
  assign n8396 = set_busb_to == 4'b1110;
  // port/rtl/T80/T80:993
  assign n8397 = {n8396, n8388, n8385, n8382, n8380, n8378, n8375, n8372, n8370, n8349};
  // port/rtl/T80/T80:993
  always @*
    case (n8397)
      10'b1000000000: n8400 = n8394;
      10'b0100000000: n8400 = n8386;
      10'b0010000000: n8400 = n8383;
      10'b0001000000: n8400 = f;
      10'b0000100000: n8400 = 8'b00000001;
      10'b0000010000: n8400 = n8376;
      10'b0000001000: n8400 = n8373;
      10'b0000000100: n8400 = di_reg;
      10'b0000000010: n8400 = n8353;
      10'b0000000001: n8400 = acc;
      default: n8400 = 8'bX;
    endcase
  // port/rtl/T80/T80:1027
  assign n8402 = set_busa_to == 4'b0111;
  // port/rtl/T80/T80:1030
  assign n8403 = set_busa_to[0]; // extract
  // port/rtl/T80/T80:1031
  assign n8404 = regbusa[7:0]; // extract
  // port/rtl/T80/T80:1033
  assign n8405 = regbusa[15:8]; // extract
  // port/rtl/T80/T80:1030
  assign n8406 = n8403 ? n8404 : n8405;
  // port/rtl/T80/T80:1029
  assign n8408 = set_busa_to == 4'b0000;
  // port/rtl/T80/T80:1029
  assign n8410 = set_busa_to == 4'b0001;
  // port/rtl/T80/T80:1029
  assign n8411 = n8408 | n8410;
  // port/rtl/T80/T80:1029
  assign n8413 = set_busa_to == 4'b0010;
  // port/rtl/T80/T80:1029
  assign n8414 = n8411 | n8413;
  // port/rtl/T80/T80:1029
  assign n8416 = set_busa_to == 4'b0011;
  // port/rtl/T80/T80:1029
  assign n8417 = n8414 | n8416;
  // port/rtl/T80/T80:1029
  assign n8419 = set_busa_to == 4'b0100;
  // port/rtl/T80/T80:1029
  assign n8420 = n8417 | n8419;
  // port/rtl/T80/T80:1029
  assign n8422 = set_busa_to == 4'b0101;
  // port/rtl/T80/T80:1029
  assign n8423 = n8420 | n8422;
  // port/rtl/T80/T80:1035
  assign n8425 = set_busa_to == 4'b0110;
  // port/rtl/T80/T80:1038
  assign n8426 = sp[7:0]; // extract
  // port/rtl/T80/T80:1037
  assign n8428 = set_busa_to == 4'b1000;
  // port/rtl/T80/T80:1040
  assign n8429 = sp[15:8]; // extract
  // port/rtl/T80/T80:1039
  assign n8431 = set_busa_to == 4'b1001;
  // port/rtl/T80/T80:1041
  assign n8433 = set_busa_to == 4'b1010;
  // port/rtl/T80/T80:1026
  assign n8434 = {n8433, n8431, n8428, n8425, n8423, n8402};
  // port/rtl/T80/T80:1026
  always @*
    case (n8434)
      6'b100000: n8437 = 8'b00000000;
      6'b010000: n8437 = n8429;
      6'b001000: n8437 = n8426;
      6'b000100: n8437 = di_reg;
      6'b000010: n8437 = n8406;
      6'b000001: n8437 = acc;
      default: n8437 = 8'bX;
    endcase
  // port/rtl/T80/T80:1046
  assign n8438 = xybit_undoc ? di_reg : n8400;
  // port/rtl/T80/T80:1046
  assign n8439 = xybit_undoc ? di_reg : n8437;
  // port/rtl/T80/T80:1061
  assign n8447 = ~reset_n;
  // port/rtl/T80/T80:1064
  assign n8449 = ~dirset;
  // port/rtl/T80/T80:1064
  assign n8450 = cen & n8449;
  // port/rtl/T80/T80:1065
  assign n8452 = mcycle == 3'b001;
  // port/rtl/T80/T80:1065
  assign n8454 = tstate == 3'b010;
  // port/rtl/T80/T80:1065
  assign n8455 = wait_n & n8454;
  // port/rtl/T80/T80:1065
  assign n8457 = tstate == 3'b011;
  // port/rtl/T80/T80:1065
  assign n8458 = n8455 | n8457;
  // port/rtl/T80/T80:1065
  assign n8459 = n8458 & n8452;
  // port/rtl/T80/T80:1065
  assign n8462 = n8459 ? 1'b0 : 1'b1;
  // port/rtl/T80/T80:1077
  assign n8468 = ~halt_ff;
  // port/rtl/T80/T80:1078
  assign n8469 = ~busack;
  // port/rtl/T80/T80:1079
  assign n8470 = ~intcycle;
  // port/rtl/T80/T80:1090
  assign n8471_oldnmi_n = n8845;
  // port/rtl/T80/T80:1092
  assign n8474 = ~reset_n;
  // port/rtl/T80/T80:1111
  assign n8476 = dir[211]; // extract
  // port/rtl/T80/T80:1112
  assign n8477 = dir[210]; // extract
  // port/rtl/T80/T80:1113
  assign n8478 = dir[229]; // extract
  // port/rtl/T80/T80:1130
  assign n8479 = ~nmi_n;
  // port/rtl/T80/T80:1130
  assign n8480 = n8471_oldnmi_n & n8479;
  // port/rtl/T80/T80:1130
  assign n8482 = n8480 ? 1'b1 : nmi_s;
  // port/rtl/T80/T80:1136
  assign n8483 = ~busrq_n;
  // port/rtl/T80/T80:1142
  assign n8484 = auto_wait | iorq_i;
  // port/rtl/T80/T80:1138
  assign n8486 = t_res ? 1'b0 : n8484;
  // port/rtl/T80/T80:1138
  assign n8488 = t_res ? 1'b0 : auto_wait_t1;
  // port/rtl/T80/T80:1144
  assign n8489 = ir[4]; // extract
  // port/rtl/T80/T80:1144
  assign n8490 = ~n8489;
  // port/rtl/T80/T80:1144
  assign n8491 = f[2]; // extract
  // port/rtl/T80/T80:1144
  assign n8492 = ~n8491;
  // port/rtl/T80/T80:1144
  assign n8493 = n8490 | n8492;
  // port/rtl/T80/T80:1144
  assign n8494 = i_bt & n8493;
  // port/rtl/T80/T80:1145
  assign n8495 = ir[4]; // extract
  // port/rtl/T80/T80:1145
  assign n8496 = ~n8495;
  // port/rtl/T80/T80:1145
  assign n8497 = f[6]; // extract
  // port/rtl/T80/T80:1145
  assign n8498 = n8496 | n8497;
  // port/rtl/T80/T80:1145
  assign n8499 = f[2]; // extract
  // port/rtl/T80/T80:1145
  assign n8500 = ~n8499;
  // port/rtl/T80/T80:1145
  assign n8501 = n8498 | n8500;
  // port/rtl/T80/T80:1145
  assign n8502 = i_bc & n8501;
  // port/rtl/T80/T80:1144
  assign n8503 = n8494 | n8502;
  // port/rtl/T80/T80:1146
  assign n8504 = ir[4]; // extract
  // port/rtl/T80/T80:1146
  assign n8505 = ~n8504;
  // port/rtl/T80/T80:1146
  assign n8506 = f[6]; // extract
  // port/rtl/T80/T80:1146
  assign n8507 = n8505 | n8506;
  // port/rtl/T80/T80:1146
  assign n8508 = i_btr & n8507;
  // port/rtl/T80/T80:1145
  assign n8509 = n8503 | n8508;
  // port/rtl/T80/T80:1147
  assign n8511 = tstate == 3'b010;
  // port/rtl/T80/T80:1148
  assign n8513 = setei ? 1'b1 : inte_ff1;
  // port/rtl/T80/T80:1147
  assign n8515 = n8518 ? 1'b1 : inte_ff2;
  // port/rtl/T80/T80:1152
  assign n8516 = i_retn ? inte_ff2 : n8513;
  // port/rtl/T80/T80:1147
  assign n8517 = n8511 ? n8516 : inte_ff1;
  // port/rtl/T80/T80:1147
  assign n8518 = setei & n8511;
  // port/rtl/T80/T80:1156
  assign n8520 = tstate == 3'b011;
  // port/rtl/T80/T80:1156
  assign n8522 = n8525 ? 1'b0 : n8517;
  // port/rtl/T80/T80:1156
  assign n8524 = n8526 ? 1'b0 : n8515;
  // port/rtl/T80/T80:1156
  assign n8525 = setdi & n8520;
  // port/rtl/T80/T80:1156
  assign n8526 = setdi & n8520;
  // port/rtl/T80/T80:1162
  assign n8527 = intcycle | nmicycle;
  // port/rtl/T80/T80:1162
  assign n8529 = n8527 ? 1'b0 : halt_ff;
  // port/rtl/T80/T80:1165
  assign n8531 = mcycle == 3'b001;
  // port/rtl/T80/T80:1165
  assign n8533 = tstate == 3'b010;
  // port/rtl/T80/T80:1165
  assign n8534 = n8533 & n8531;
  // port/rtl/T80/T80:1165
  assign n8535 = wait_n & n8534;
  // port/rtl/T80/T80:1165
  assign n8537 = n8535 ? 1'b1 : n8786;
  // port/rtl/T80/T80:1168
  assign n8538 = busack & busreq_s;
  // port/rtl/T80/T80:1171
  assign n8540 = tstate == 3'b010;
  // port/rtl/T80/T80:1171
  assign n8541 = ~wait_n;
  // port/rtl/T80/T80:1171
  assign n8542 = n8541 & n8540;
  // port/rtl/T80/T80:1172
  assign n8544 = n8651 ? 1'b1 : n8529;
  // port/rtl/T80/T80:1183
  assign n8546 = ir == 8'b00110110;
  // port/rtl/T80/T80:1183
  assign n8548 = 1'b1 & n8546;
  // port/rtl/T80/T80:1183
  assign n8550 = n8548 ? 3'b010 : mcycle;
  // port/rtl/T80/T80:1186
  assign n8552 = mcycle == 3'b111;
  // port/rtl/T80/T80:1186
  assign n8556 = n8552 | 1'b0;
  // port/rtl/T80/T80:1187
  assign n8558 = pre_xy_f_m + 3'b001;
  // port/rtl/T80/T80:1188
  assign n8559 = mcycle == mcycles;
  // port/rtl/T80/T80:1188
  assign n8560 = n8559 | no_btr;
  // port/rtl/T80/T80:1188
  assign n8562 = mcycle == 3'b010;
  // port/rtl/T80/T80:1188
  assign n8563 = i_djnz & n8562;
  // port/rtl/T80/T80:1188
  assign n8564 = incdecz & n8563;
  // port/rtl/T80/T80:1188
  assign n8565 = n8560 | n8564;
  // port/rtl/T80/T80:1193
  assign n8567 = prefix == 2'b00;
  // port/rtl/T80/T80:1193
  assign n8568 = n8567 & nmi_s;
  // port/rtl/T80/T80:1197
  assign n8569 = ~int_n;
  // port/rtl/T80/T80:1197
  assign n8570 = n8569 & inte_ff1;
  // port/rtl/T80/T80:1197
  assign n8572 = prefix == 2'b00;
  // port/rtl/T80/T80:1197
  assign n8573 = n8572 & n8570;
  // port/rtl/T80/T80:1197
  assign n8574 = ~setei;
  // port/rtl/T80/T80:1197
  assign n8575 = n8574 & n8573;
  // port/rtl/T80/T80:1197
  assign n8577 = n8575 ? 1'b0 : n8522;
  // port/rtl/T80/T80:1197
  assign n8579 = n8575 ? 1'b0 : n8524;
  // port/rtl/T80/T80:1197
  assign n8582 = n8575 ? 1'b1 : 1'b0;
  // port/rtl/T80/T80:1193
  assign n8584 = n8568 ? 1'b0 : n8577;
  // port/rtl/T80/T80:1193
  assign n8585 = n8568 ? n8524 : n8579;
  // port/rtl/T80/T80:1188
  assign n8587 = n8603 ? 1'b0 : n8482;
  // port/rtl/T80/T80:1193
  assign n8589 = n8568 ? 1'b0 : n8582;
  // port/rtl/T80/T80:1193
  assign n8593 = n8568 ? 1'b1 : 1'b0;
  // port/rtl/T80/T80:1203
  assign n8596 = mcycle + 3'b001;
  // port/rtl/T80/T80:1188
  assign n8598 = n8565 ? 1'b0 : n8537;
  // port/rtl/T80/T80:1188
  assign n8600 = n8565 ? 3'b001 : n8596;
  // port/rtl/T80/T80:1188
  assign n8601 = n8565 ? n8584 : n8522;
  // port/rtl/T80/T80:1188
  assign n8602 = n8565 ? n8585 : n8524;
  // port/rtl/T80/T80:1188
  assign n8603 = n8568 & n8565;
  // port/rtl/T80/T80:1188
  assign n8604 = n8565 ? n8589 : intcycle;
  // port/rtl/T80/T80:1188
  assign n8605 = n8565 ? n8593 : nmicycle;
  // port/rtl/T80/T80:1186
  assign n8606 = n8556 ? n8537 : n8598;
  // port/rtl/T80/T80:1186
  assign n8607 = n8556 ? n8558 : n8600;
  // port/rtl/T80/T80:1186
  assign n8608 = n8556 ? n8522 : n8601;
  // port/rtl/T80/T80:1186
  assign n8609 = n8556 ? n8524 : n8602;
  // port/rtl/T80/T80:1186
  assign n8610 = n8556 ? n8482 : n8587;
  // port/rtl/T80/T80:1186
  assign n8611 = n8556 ? intcycle : n8604;
  // port/rtl/T80/T80:1186
  assign n8612 = n8556 ? nmicycle : n8605;
  // port/rtl/T80/T80:1180
  assign n8613 = nextis_xy_fetch ? n8537 : n8606;
  // port/rtl/T80/T80:1180
  assign n8615 = nextis_xy_fetch ? 3'b110 : n8607;
  // port/rtl/T80/T80:1180
  assign n8616 = nextis_xy_fetch ? n8522 : n8608;
  // port/rtl/T80/T80:1180
  assign n8617 = nextis_xy_fetch ? n8524 : n8609;
  // port/rtl/T80/T80:1180
  assign n8618 = nextis_xy_fetch ? n8482 : n8610;
  // port/rtl/T80/T80:1180
  assign n8619 = nextis_xy_fetch ? n8550 : pre_xy_f_m;
  // port/rtl/T80/T80:1180
  assign n8620 = nextis_xy_fetch ? intcycle : n8611;
  // port/rtl/T80/T80:1180
  assign n8621 = nextis_xy_fetch ? nmicycle : n8612;
  // port/rtl/T80/T80:1176
  assign n8622 = busreq_s ? n8537 : n8613;
  // port/rtl/T80/T80:1176
  assign n8624 = busreq_s ? tstate : 3'b001;
  // port/rtl/T80/T80:1176
  assign n8625 = busreq_s ? mcycle : n8615;
  // port/rtl/T80/T80:1176
  assign n8626 = busreq_s ? n8522 : n8616;
  // port/rtl/T80/T80:1176
  assign n8627 = busreq_s ? n8524 : n8617;
  // port/rtl/T80/T80:1176
  assign n8630 = busreq_s ? 1'b1 : 1'b0;
  // port/rtl/T80/T80:1176
  assign n8631 = busreq_s ? n8482 : n8618;
  // port/rtl/T80/T80:1176
  assign n8632 = busreq_s ? pre_xy_f_m : n8619;
  // port/rtl/T80/T80:1176
  assign n8633 = busreq_s ? intcycle : n8620;
  // port/rtl/T80/T80:1176
  assign n8634 = busreq_s ? nmicycle : n8621;
  // port/rtl/T80/T80:1207
  assign n8635 = ~auto_wait_t2;
  // port/rtl/T80/T80:1207
  assign n8636 = n8635 & auto_wait;
  // port/rtl/T80/T80:1208
  assign n8638 = iorq_i & 1'b1;
  // port/rtl/T80/T80:1208
  assign n8639 = ~auto_wait_t1;
  // port/rtl/T80/T80:1208
  assign n8640 = n8639 & n8638;
  // port/rtl/T80/T80:1207
  assign n8641 = n8636 | n8640;
  // port/rtl/T80/T80:1207
  assign n8642 = ~n8641;
  // port/rtl/T80/T80:1209
  assign n8644 = tstate + 3'b001;
  // port/rtl/T80/T80:1207
  assign n8645 = n8642 ? n8644 : tstate;
  // port/rtl/T80/T80:1172
  assign n8646 = t_res ? n8622 : n8537;
  // port/rtl/T80/T80:1172
  assign n8647 = t_res ? n8624 : n8645;
  // port/rtl/T80/T80:1172
  assign n8648 = t_res ? n8625 : mcycle;
  // port/rtl/T80/T80:1172
  assign n8649 = t_res ? n8626 : n8522;
  // port/rtl/T80/T80:1172
  assign n8650 = t_res ? n8627 : n8524;
  // port/rtl/T80/T80:1172
  assign n8651 = halt & t_res;
  // port/rtl/T80/T80:1172
  assign n8653 = t_res ? n8630 : 1'b0;
  // port/rtl/T80/T80:1172
  assign n8654 = t_res ? n8631 : n8482;
  // port/rtl/T80/T80:1172
  assign n8655 = t_res ? n8632 : pre_xy_f_m;
  // port/rtl/T80/T80:1172
  assign n8656 = t_res ? n8633 : intcycle;
  // port/rtl/T80/T80:1172
  assign n8657 = t_res ? n8634 : nmicycle;
  // port/rtl/T80/T80:1171
  assign n8658 = n8542 ? n8537 : n8646;
  // port/rtl/T80/T80:1171
  assign n8659 = n8542 ? tstate : n8647;
  // port/rtl/T80/T80:1171
  assign n8660 = n8542 ? mcycle : n8648;
  // port/rtl/T80/T80:1171
  assign n8661 = n8542 ? n8522 : n8649;
  // port/rtl/T80/T80:1171
  assign n8662 = n8542 ? n8524 : n8650;
  // port/rtl/T80/T80:1171
  assign n8663 = n8542 ? n8529 : n8544;
  // port/rtl/T80/T80:1171
  assign n8665 = n8542 ? 1'b0 : n8653;
  // port/rtl/T80/T80:1171
  assign n8667 = n8542 ? n8482 : n8654;
  // port/rtl/T80/T80:1171
  assign n8668 = n8542 ? pre_xy_f_m : n8655;
  // port/rtl/T80/T80:1171
  assign n8669 = n8542 ? intcycle : n8656;
  // port/rtl/T80/T80:1171
  assign n8670 = n8542 ? nmicycle : n8657;
  // port/rtl/T80/T80:1168
  assign n8671 = n8538 ? n8537 : n8658;
  // port/rtl/T80/T80:1168
  assign n8672 = n8538 ? tstate : n8659;
  // port/rtl/T80/T80:1168
  assign n8673 = n8538 ? mcycle : n8660;
  // port/rtl/T80/T80:1168
  assign n8674 = n8538 ? n8522 : n8661;
  // port/rtl/T80/T80:1168
  assign n8675 = n8538 ? n8524 : n8662;
  // port/rtl/T80/T80:1168
  assign n8676 = n8538 ? n8529 : n8663;
  // port/rtl/T80/T80:1168
  assign n8677 = n8538 ? busack : n8665;
  // port/rtl/T80/T80:1168
  assign n8678 = n8538 ? n8482 : n8667;
  // port/rtl/T80/T80:1168
  assign n8679 = n8538 ? pre_xy_f_m : n8668;
  // port/rtl/T80/T80:1168
  assign n8680 = n8538 ? intcycle : n8669;
  // port/rtl/T80/T80:1168
  assign n8681 = n8538 ? nmicycle : n8670;
  // port/rtl/T80/T80:1213
  assign n8683 = tstate == 3'b000;
  // port/rtl/T80/T80:1213
  assign n8685 = n8683 ? 1'b0 : n8671;
  // port/rtl/T80/T80:1135
  assign n8686 = cen ? n8685 : n8786;
  // port/rtl/T80/T80:1135
  assign n8687 = cen ? n8672 : tstate;
  // port/rtl/T80/T80:1135
  assign n8688 = cen ? n8673 : mcycle;
  // port/rtl/T80/T80:1135
  assign n8689 = cen ? n8674 : inte_ff1;
  // port/rtl/T80/T80:1135
  assign n8690 = cen ? n8675 : inte_ff2;
  // port/rtl/T80/T80:1135
  assign n8691 = cen ? n8676 : halt_ff;
  // port/rtl/T80/T80:1135
  assign n8692 = cen ? n8483 : busreq_s;
  // port/rtl/T80/T80:1135
  assign n8693 = cen ? n8677 : busack;
  // port/rtl/T80/T80:1135
  assign n8694 = cen ? n8678 : n8482;
  // port/rtl/T80/T80:1135
  assign n8695 = cen ? n8679 : pre_xy_f_m;
  // port/rtl/T80/T80:1135
  assign n8696 = cen ? n8509 : no_btr;
  // port/rtl/T80/T80:1135
  assign n8697 = cen ? n8486 : auto_wait_t1;
  // port/rtl/T80/T80:1135
  assign n8698 = cen ? n8488 : auto_wait_t2;
  // port/rtl/T80/T80:1135
  assign n8699 = cen ? n8680 : intcycle;
  // port/rtl/T80/T80:1135
  assign n8700 = cen ? n8681 : nmicycle;
  // port/rtl/T80/T80:1110
  assign n8702 = dirset ? 1'b0 : n8686;
  // port/rtl/T80/T80:1110
  assign n8704 = dirset ? 3'b001 : n8687;
  // port/rtl/T80/T80:1110
  assign n8706 = dirset ? 3'b001 : n8688;
  // port/rtl/T80/T80:1110
  assign n8707 = dirset ? n8477 : n8689;
  // port/rtl/T80/T80:1110
  assign n8708 = dirset ? n8476 : n8690;
  // port/rtl/T80/T80:1110
  assign n8709 = dirset ? n8478 : n8691;
  // port/rtl/T80/T80:1110
  assign n8711 = dirset ? 1'b0 : n8692;
  // port/rtl/T80/T80:1110
  assign n8713 = dirset ? 1'b0 : n8693;
  // port/rtl/T80/T80:1110
  assign n8715 = dirset ? 1'b0 : n8694;
  // port/rtl/T80/T80:1110
  assign n8717 = dirset ? 3'b000 : n8695;
  // port/rtl/T80/T80:1110
  assign n8719 = dirset ? 1'b0 : n8696;
  // port/rtl/T80/T80:1110
  assign n8721 = dirset ? 1'b0 : n8697;
  // port/rtl/T80/T80:1110
  assign n8723 = dirset ? 1'b0 : n8698;
  // port/rtl/T80/T80:1110
  assign n8725 = dirset ? 1'b0 : n8699;
  // port/rtl/T80/T80:1110
  assign n8727 = dirset ? 1'b0 : n8700;
  // port/rtl/T80/T80:1110
  assign n8728 = dirset ? n8471_oldnmi_n : nmi_n;
  // port/rtl/T80/T80:1221
  assign n8779 = mcycle == 3'b001;
  // port/rtl/T80/T80:1221
  assign n8780 = n8779 & intcycle;
  // port/rtl/T80/T80:1221
  assign n8781 = n8780 ? 1'b1 : 1'b0;
  // port/rtl/T80/T80:149
  assign n8783 = {\regs.doah , \regs.doal };
  // port/rtl/T80/T80:150
  assign n8784 = {\regs.dobh , \regs.dobl };
  // port/rtl/T80/T80:151
  assign n8785 = {\regs.doch , \regs.docl };
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8786 <= 1'b1;
    else
      n8786 <= n8702;
  // port/rtl/T80/T80:1063
  assign n8787 = n8450 ? n8462 : n8788;
  // port/rtl/T80/T80:1063
  always @(posedge clk_n or posedge n8447)
    if (n8447)
      n8788 <= 1'b1;
    else
      n8788 <= n8787;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8789 <= 16'b0000000000000000;
    else
      n8789 <= n7957;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8790 <= 8'b00000000;
    else
      n8790 <= n7959;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8791 <= 8'b11111111;
    else
      n8791 <= n7960;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8792 <= 8'b11111111;
    else
      n8792 <= n7961;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8793 <= 8'b11111111;
    else
      n8793 <= n7962;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8794 <= 8'b11111111;
    else
      n8794 <= n7963;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8795 <= 8'b00000000;
    else
      n8795 <= n7964;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8796 <= 8'b00000000;
    else
      n8796 <= n7965;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8797 <= 16'b1111111111111111;
    else
      n8797 <= n7966;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8798 <= 16'b0000000000000000;
    else
      n8798 <= n7967;
  // port/rtl/T80/T80:851
  assign n8799 = clken ? n8098 : regaddra_r;
  // port/rtl/T80/T80:851
  always @(posedge clk_n)
    n8800 <= n8799;
  // port/rtl/T80/T80:851
  assign n8801 = clken ? n8112 : regaddrb_r;
  // port/rtl/T80/T80:851
  always @(posedge clk_n)
    n8802 <= n8801;
  // port/rtl/T80/T80:851
  assign n8803 = clken ? n8129 : regaddrc;
  // port/rtl/T80/T80:851
  always @(posedge clk_n)
    n8804 <= n8803;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8805 <= 1'b0;
    else
      n8805 <= n7968;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8806 <= 16'b0000000000000000;
    else
      n8806 <= n7969;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8807 <= 8'b00000000;
    else
      n8807 <= n7971;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8808 <= 2'b00;
    else
      n8808 <= n7973;
  // port/rtl/T80/T80:851
  assign n8809 = clken ? regbusa : regbusa_r;
  // port/rtl/T80/T80:851
  always @(posedge clk_n)
    n8810 <= n8809;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8811 <= 3'b000;
    else
      n8811 <= n8704;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8812 <= 3'b001;
    else
      n8812 <= n8706;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8813 <= 1'b0;
    else
      n8813 <= n8707;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8814 <= 1'b0;
    else
      n8814 <= n8708;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8815 <= 1'b0;
    else
      n8815 <= n8709;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8816 <= 1'b0;
    else
      n8816 <= n8711;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8817 <= 1'b0;
    else
      n8817 <= n8713;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8818 <= 1'b0;
    else
      n8818 <= n8715;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8819 <= 2'b00;
    else
      n8819 <= n7974;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8820 <= 2'b00;
    else
      n8820 <= n7976;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8821 <= 3'b000;
    else
      n8821 <= n8717;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8822 <= 1'b0;
    else
      n8822 <= n7978;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8823 <= 1'b0;
    else
      n8823 <= n8719;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8824 <= 1'b0;
    else
      n8824 <= n7980;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8825 <= 1'b0;
    else
      n8825 <= n8721;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8826 <= 1'b0;
    else
      n8826 <= n8723;
  // port/rtl/T80/T80:851
  assign n8827 = clken ? n8152 : incdecz;
  // port/rtl/T80/T80:851
  always @(posedge clk_n)
    n8828 <= n8827;
  // port/rtl/T80/T80:991
  assign n8829 = clken ? n8438 : busb;
  // port/rtl/T80/T80:991
  always @(posedge clk_n)
    n8830 <= n8829;
  // port/rtl/T80/T80:991
  assign n8831 = clken ? n8439 : busa;
  // port/rtl/T80/T80:991
  always @(posedge clk_n)
    n8832 <= n8831;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8833 <= 5'b00000;
    else
      n8833 <= n7982;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8834 <= 1'b0;
    else
      n8834 <= n7984;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8835 <= 1'b0;
    else
      n8835 <= n7986;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8836 <= 4'b0000;
    else
      n8836 <= n7988;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8837 <= 1'b0;
    else
      n8837 <= n7990;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8838 <= 1'b0;
    else
      n8838 <= n7992;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8839 <= 3'b000;
    else
      n8839 <= n7994;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8840 <= 1'b0;
    else
      n8840 <= n8725;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n or posedge n8474)
    if (n8474)
      n8841 <= 1'b0;
    else
      n8841 <= n8727;
  // port/rtl/T80/T80:420
  always @(posedge clk_n or posedge n7296)
    if (n7296)
      n8842 <= 1'b0;
    else
      n8842 <= n7996;
  // port/rtl/T80/T80:1090
  assign n8843 = ~n8474;
  // port/rtl/T80/T80:1108
  assign n8844 = n8843 ? n8728 : n8471_oldnmi_n;
  // port/rtl/T80/T80:1108
  always @(posedge clk_n)
    n8845 <= n8844;
endmodule
