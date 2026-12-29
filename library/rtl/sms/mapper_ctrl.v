// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module mapper_ctrl_Brtl
  (input  reset_n,
   input  clk_sys,
   input  evolution_game_launch,
   input  mapper_set,
   input  mapper_evolution,
   input  [63:0] mapper_in,
   input  mapper_janggun,
   input  systeme,
   input  bootloader_n,
   input  mapper_wonderkid,
   input  mapper_lock,
   input  detect_codies_static,
   input  mapper_codies_force,
   input  mapper_eeprom,
   input  mapper_zemina_force,
   input  mapper_nemesis_auto,
   input  [7:0] rom_size_pages,
   input  ce_z80,
   input  wr_n,
   input  mreq_n,
   input  [15:0] a,
   input  ss_freeze,
   input  [7:0] d_in,
   input  sc3000_en,
   input  mapper_castle,
   input  mapper_linear,
   input  mapper_dahjee_a,
   input  mapper_sega_locked,
   input  use_zem,
   input  mapper_manual_force,
   input  sega_mapper_write_seen,
   output [7:0] bank0_out,
   output [7:0] bank1_out,
   output [7:0] bank2_out,
   output [7:0] bank3_out,
   output [5:0] jang_bank1_out,
   output [5:0] jang_bank2_out,
   output [5:0] jang_bank3_out,
   output [5:0] jang_bank4_out,
   output jang_rev1_out,
   output jang_rev2_out,
   output jang_rev3_out,
   output jang_rev4_out,
   output nvram_e_out,
   output nvram_ex_out,
   output nvram_p_out,
   output nvram_cme_out,
   output lock_mapper_b_out,
   output mapper_codies_out,
   output mapper_codies_lock_out,
   output mapper_4pak_out,
   output [7:0] pak4_reg2_out,
   output [7:0] nem_bank0_out,
   output eeprom_soft_reset_out);
  wire [7:0] bank0;
  wire [7:0] bank1;
  wire [7:0] bank2;
  wire [7:0] bank3;
  wire [5:0] jang_bank1;
  wire [5:0] jang_bank2;
  wire [5:0] jang_bank3;
  wire [5:0] jang_bank4;
  wire jang_rev1;
  wire jang_rev2;
  wire jang_rev3;
  wire jang_rev4;
  wire nvram_e;
  wire nvram_ex;
  wire nvram_p;
  wire nvram_cme;
  wire lock_mapper_b;
  wire mapper_codies;
  wire mapper_codies_lock;
  wire mapper_4pak;
  wire [7:0] pak4_reg0;
  wire [7:0] pak4_reg2;
  wire [7:0] nem_bank0;
  wire mapper_wonderkid_prev;
  wire reset_n_prev;
  wire bootloader_n_prev;
  wire eeprom_soft_reset;
  wire [15:0] last_read_addr;
  wire n6369;
  wire [7:0] n6372;
  wire [7:0] n6374;
  wire [7:0] n6376;
  wire [7:0] n6378;
  wire [7:0] n6379;
  wire [7:0] n6380;
  wire [7:0] n6381;
  wire [7:0] n6382;
  wire [5:0] n6383;
  wire n6384;
  wire [5:0] n6385;
  wire n6386;
  wire [5:0] n6387;
  wire n6388;
  wire [5:0] n6389;
  wire n6390;
  wire n6391;
  wire [7:0] n6392;
  wire [7:0] n6393;
  wire [7:0] n6394;
  wire [7:0] n6395;
  wire [7:0] n6396;
  wire n6397;
  wire [7:0] n6398;
  wire [7:0] n6399;
  wire [7:0] n6400;
  wire [7:0] n6401;
  wire n6402;
  wire n6403;
  wire n6404;
  wire n6405;
  wire n6406;
  wire n6407;
  wire n6408;
  wire n6409;
  wire [7:0] n6410;
  wire [7:0] n6411;
  wire [7:0] n6412;
  wire [7:0] n6413;
  wire [5:0] n6414;
  wire [5:0] n6415;
  wire [5:0] n6416;
  wire [5:0] n6417;
  wire n6418;
  wire n6419;
  wire n6420;
  wire n6421;
  wire n6422;
  wire n6423;
  wire n6424;
  wire n6425;
  wire n6426;
  wire n6427;
  wire n6428;
  wire n6429;
  wire [7:0] n6430;
  wire [7:0] n6431;
  wire [7:0] n6432;
  wire [7:0] n6433;
  wire [7:0] n6434;
  wire [7:0] n6435;
  wire [7:0] n6436;
  wire [5:0] n6437;
  wire [5:0] n6438;
  wire [5:0] n6439;
  wire [5:0] n6440;
  wire n6441;
  wire n6442;
  wire n6443;
  wire n6444;
  wire n6446;
  wire n6448;
  wire n6450;
  wire n6452;
  wire n6454;
  wire n6456;
  wire n6458;
  wire n6460;
  wire [7:0] n6461;
  wire [7:0] n6462;
  wire [7:0] n6463;
  wire n6464;
  wire n6465;
  wire n6466;
  wire n6468;
  wire n6470;
  wire n6472;
  wire n6473;
  wire n6474;
  wire n6475;
  wire n6476;
  wire n6477;
  wire n6478;
  wire n6479;
  wire [7:0] n6482;
  wire n6484;
  wire n6486;
  wire n6488;
  wire [7:0] n6491;
  wire [7:0] n6494;
  wire n6497;
  wire n6498;
  wire n6499;
  wire [7:0] n6501;
  wire [7:0] n6502;
  wire [7:0] n6503;
  wire [7:0] n6505;
  wire [5:0] n6507;
  wire [5:0] n6509;
  wire [5:0] n6511;
  wire [5:0] n6513;
  wire n6515;
  wire n6517;
  wire n6519;
  wire n6521;
  wire n6523;
  wire n6525;
  wire n6527;
  wire n6529;
  wire n6530;
  wire n6531;
  wire n6532;
  wire n6533;
  wire n6534;
  wire [5:0] n6536;
  wire [5:0] n6538;
  wire [5:0] n6540;
  wire [5:0] n6542;
  wire n6544;
  wire n6546;
  wire n6548;
  wire n6550;
  wire n6552;
  wire n6553;
  wire [7:0] n6555;
  wire [7:0] n6557;
  wire [7:0] n6559;
  wire n6560;
  wire n6561;
  wire n6562;
  wire n6563;
  wire n6564;
  wire [7:0] n6566;
  wire n6568;
  wire n6570;
  wire n6572;
  wire n6573;
  wire n6574;
  wire n6575;
  wire n6576;
  wire [7:0] n6578;
  wire [7:0] n6580;
  wire n6582;
  wire n6583;
  wire n6584;
  wire n6585;
  wire [7:0] n6586;
  wire n6587;
  wire n6588;
  wire n6589;
  wire n6590;
  wire n6591;
  wire n6592;
  wire n6593;
  wire n6594;
  wire n6595;
  wire n6596;
  wire n6597;
  wire [7:0] n6598;
  wire n6599;
  wire n6600;
  wire [7:0] n6602;
  wire [7:0] n6604;
  wire n6606;
  wire n6607;
  wire n6608;
  wire [15:0] n6609;
  wire n6610;
  wire n6611;
  wire n6612;
  wire n6613;
  wire n6614;
  wire n6615;
  wire n6616;
  wire [5:0] n6617;
  wire n6618;
  wire n6620;
  wire [5:0] n6621;
  wire n6622;
  wire n6624;
  wire [5:0] n6625;
  wire n6626;
  wire n6628;
  wire [5:0] n6629;
  wire n6630;
  wire n6632;
  wire [4:0] n6633;
  wire [5:0] n6635;
  wire [4:0] n6636;
  wire [5:0] n6638;
  wire n6639;
  wire n6640;
  wire n6641;
  wire n6642;
  wire n6643;
  wire n6644;
  wire n6646;
  wire [4:0] n6647;
  wire [5:0] n6649;
  wire [4:0] n6650;
  wire [5:0] n6652;
  wire n6653;
  wire n6654;
  wire n6655;
  wire n6656;
  wire n6657;
  wire n6658;
  wire n6660;
  wire [5:0] n6661;
  reg [5:0] n6662;
  reg [5:0] n6663;
  reg [5:0] n6664;
  reg [5:0] n6665;
  reg n6666;
  reg n6667;
  reg n6668;
  reg n6669;
  wire [5:0] n6670;
  wire [5:0] n6671;
  wire [5:0] n6672;
  wire [5:0] n6673;
  wire n6674;
  wire n6675;
  wire n6676;
  wire n6677;
  wire n6678;
  wire n6679;
  wire n6680;
  wire n6681;
  wire n6682;
  wire [13:0] n6683;
  wire n6685;
  wire n6686;
  wire [1:0] n6687;
  wire n6688;
  wire n6690;
  wire n6692;
  wire n6694;
  wire n6696;
  wire [3:0] n6697;
  reg [7:0] n6699;
  reg [7:0] n6701;
  reg [7:0] n6703;
  reg n6706;
  wire [7:0] n6707;
  wire [7:0] n6708;
  wire [7:0] n6709;
  wire n6711;
  wire n6712;
  wire n6713;
  wire n6714;
  wire n6715;
  wire n6716;
  wire n6717;
  wire n6718;
  wire n6719;
  wire n6720;
  wire n6721;
  wire n6723;
  wire [1:0] n6724;
  wire [5:0] n6726;
  wire [7:0] n6727;
  wire [7:0] n6728;
  wire n6730;
  wire n6732;
  wire [1:0] n6733;
  wire [5:0] n6735;
  wire [7:0] n6736;
  wire [7:0] n6737;
  wire [7:0] n6738;
  wire [7:0] n6739;
  wire [7:0] n6740;
  wire [7:0] n6741;
  wire [7:0] n6742;
  wire [7:0] n6743;
  wire [7:0] n6744;
  wire [7:0] n6745;
  wire [7:0] n6746;
  wire [7:0] n6747;
  wire n6748;
  wire [7:0] n6749;
  wire [7:0] n6750;
  wire n6751;
  wire [7:0] n6752;
  wire n6753;
  wire n6754;
  wire n6755;
  wire n6756;
  wire n6757;
  wire n6758;
  wire [13:0] n6759;
  wire n6761;
  wire n6762;
  wire [1:0] n6763;
  wire n6765;
  wire n6767;
  wire n6769;
  wire n6771;
  wire [3:0] n6772;
  reg [7:0] n6774;
  reg [7:0] n6776;
  reg [7:0] n6778;
  reg [7:0] n6780;
  wire [7:0] n6781;
  wire [7:0] n6782;
  wire [7:0] n6783;
  wire [7:0] n6784;
  wire n6785;
  wire n6786;
  wire n6787;
  wire n6788;
  wire n6789;
  wire n6790;
  wire n6791;
  wire n6792;
  wire n6794;
  wire n6795;
  wire n6796;
  wire n6797;
  wire [1:0] n6798;
  wire [3:0] n6800;
  wire [7:0] n6802;
  wire [7:0] n6804;
  wire n6805;
  wire n6806;
  wire n6807;
  wire n6808;
  wire n6809;
  wire [13:0] n6810;
  wire n6812;
  wire n6813;
  wire n6814;
  wire n6815;
  wire n6816;
  wire n6817;
  wire n6818;
  wire n6820;
  wire n6821;
  wire n6822;
  wire n6823;
  wire n6824;
  wire n6825;
  wire [1:0] n6826;
  wire n6827;
  wire n6828;
  wire n6829;
  wire n6831;
  wire n6833;
  wire n6835;
  wire n6837;
  wire [3:0] n6838;
  reg [7:0] n6840;
  reg [7:0] n6842;
  reg [7:0] n6844;
  reg n6846;
  reg n6848;
  reg n6850;
  wire [7:0] n6851;
  wire [7:0] n6852;
  wire [7:0] n6853;
  wire n6854;
  wire n6855;
  wire n6856;
  wire n6857;
  wire n6858;
  wire n6859;
  wire n6860;
  wire n6861;
  wire n6862;
  wire n6863;
  wire n6864;
  wire n6865;
  wire n6866;
  wire n6867;
  wire n6868;
  wire n6869;
  wire n6870;
  wire n6871;
  wire n6872;
  wire n6873;
  wire n6874;
  wire [7:0] n6875;
  wire n6877;
  wire n6878;
  wire n6879;
  wire [6:0] n6880;
  wire n6882;
  wire [7:0] n6883;
  wire [7:0] n6884;
  wire n6885;
  wire n6887;
  wire n6888;
  wire n6889;
  wire n6890;
  wire [7:0] n6891;
  wire n6893;
  wire n6895;
  wire n6896;
  wire [7:0] n6897;
  wire n6898;
  wire n6900;
  wire [3:0] n6901;
  reg [7:0] n6902;
  reg [7:0] n6903;
  reg [7:0] n6904;
  reg n6905;
  wire [7:0] n6906;
  wire [7:0] n6907;
  wire [7:0] n6908;
  wire n6909;
  wire [7:0] n6910;
  wire [7:0] n6912;
  wire [7:0] n6913;
  wire n6914;
  wire n6915;
  wire n6916;
  wire n6917;
  wire n6918;
  wire n6920;
  wire [7:0] n6921;
  wire [7:0] n6923;
  wire [7:0] n6924;
  wire [7:0] n6925;
  wire [7:0] n6926;
  wire n6927;
  wire n6928;
  wire n6929;
  wire n6930;
  wire n6931;
  wire n6932;
  wire n6933;
  wire [7:0] n6934;
  wire [7:0] n6935;
  wire [7:0] n6936;
  wire [7:0] n6937;
  wire [7:0] n6938;
  wire [7:0] n6939;
  wire n6940;
  wire n6941;
  wire n6942;
  wire n6943;
  wire n6944;
  wire n6945;
  wire [7:0] n6946;
  wire [7:0] n6947;
  wire [7:0] n6948;
  wire [7:0] n6949;
  wire [7:0] n6950;
  wire [7:0] n6951;
  wire n6952;
  wire n6953;
  wire n6954;
  wire n6955;
  wire n6956;
  wire n6957;
  wire [7:0] n6958;
  wire [7:0] n6959;
  wire [7:0] n6960;
  wire [7:0] n6961;
  wire [7:0] n6962;
  wire [7:0] n6963;
  wire n6964;
  wire n6965;
  wire n6966;
  wire n6967;
  wire n6968;
  wire n6969;
  wire [7:0] n6970;
  wire [7:0] n6971;
  wire n6973;
  wire [7:0] n6974;
  wire [7:0] n6975;
  wire [7:0] n6976;
  wire [7:0] n6977;
  wire n6978;
  wire n6979;
  wire n6980;
  wire n6981;
  wire n6982;
  wire n6983;
  wire n6984;
  wire n6985;
  wire n6986;
  wire n6987;
  wire n6988;
  wire n6989;
  wire n6990;
  wire n6991;
  wire [7:0] n6992;
  wire [7:0] n6993;
  wire n6995;
  wire [7:0] n6996;
  wire [7:0] n6997;
  wire [7:0] n6998;
  wire [7:0] n6999;
  wire [5:0] n7000;
  wire [5:0] n7001;
  wire [5:0] n7002;
  wire [5:0] n7003;
  wire n7004;
  wire n7005;
  wire n7006;
  wire n7007;
  wire n7008;
  wire n7009;
  wire n7010;
  wire n7011;
  wire n7012;
  wire n7013;
  wire n7014;
  wire n7015;
  wire [7:0] n7016;
  wire [7:0] n7017;
  wire [7:0] n7018;
  wire n7020;
  wire [15:0] n7022;
  reg [7:0] n7106;
  reg [7:0] n7107;
  reg [7:0] n7108;
  reg [7:0] n7109;
  reg [5:0] n7110;
  reg [5:0] n7111;
  reg [5:0] n7112;
  reg [5:0] n7113;
  reg n7114;
  reg n7115;
  reg n7116;
  reg n7117;
  reg n7118;
  reg n7119;
  reg n7120;
  reg n7121;
  reg n7122;
  reg n7123;
  reg n7124;
  reg n7125;
  reg [7:0] n7126;
  reg [7:0] n7127;
  reg [7:0] n7128;
  reg n7129;
  reg n7130;
  reg n7131;
  wire n7132;
  wire n7133;
  reg n7134;
  wire n7135;
  wire [15:0] n7136;
  reg [15:0] n7137;
  assign bank0_out = bank0; //(module output)
  assign bank1_out = bank1; //(module output)
  assign bank2_out = bank2; //(module output)
  assign bank3_out = bank3; //(module output)
  assign jang_bank1_out = jang_bank1; //(module output)
  assign jang_bank2_out = jang_bank2; //(module output)
  assign jang_bank3_out = jang_bank3; //(module output)
  assign jang_bank4_out = jang_bank4; //(module output)
  assign jang_rev1_out = jang_rev1; //(module output)
  assign jang_rev2_out = jang_rev2; //(module output)
  assign jang_rev3_out = jang_rev3; //(module output)
  assign jang_rev4_out = jang_rev4; //(module output)
  assign nvram_e_out = nvram_e; //(module output)
  assign nvram_ex_out = nvram_ex; //(module output)
  assign nvram_p_out = nvram_p; //(module output)
  assign nvram_cme_out = nvram_cme; //(module output)
  assign lock_mapper_b_out = lock_mapper_b; //(module output)
  assign mapper_codies_out = mapper_codies; //(module output)
  assign mapper_codies_lock_out = mapper_codies_lock; //(module output)
  assign mapper_4pak_out = mapper_4pak; //(module output)
  assign pak4_reg2_out = pak4_reg2; //(module output)
  assign nem_bank0_out = nem_bank0; //(module output)
  assign eeprom_soft_reset_out = eeprom_soft_reset; //(module output)
  // upstream/rtl/mapper_ctrl:66
  assign bank0 = n7106;
  initial
    n7106 = 8'b00000000;
  // upstream/rtl/mapper_ctrl:67
  assign bank1 = n7107;
  initial
    n7107 = 8'b00000001;
  // upstream/rtl/mapper_ctrl:68
  assign bank2 = n7108;
  initial
    n7108 = 8'b00000010;
  // upstream/rtl/mapper_ctrl:69
  assign bank3 = n7109;
  initial
    n7109 = 8'b00000011;
  // upstream/rtl/mapper_ctrl:70
  assign jang_bank1 = n7110;
  initial
    n7110 = 6'b000010;
  // upstream/rtl/mapper_ctrl:71
  assign jang_bank2 = n7111;
  initial
    n7111 = 6'b000010;
  // upstream/rtl/mapper_ctrl:72
  assign jang_bank3 = n7112;
  initial
    n7112 = 6'b000100;
  // upstream/rtl/mapper_ctrl:73
  assign jang_bank4 = n7113;
  initial
    n7113 = 6'b000100;
  // upstream/rtl/mapper_ctrl:74
  assign jang_rev1 = n7114;
  initial
    n7114 = 1'b0;
  // upstream/rtl/mapper_ctrl:75
  assign jang_rev2 = n7115;
  initial
    n7115 = 1'b0;
  // upstream/rtl/mapper_ctrl:76
  assign jang_rev3 = n7116;
  initial
    n7116 = 1'b0;
  // upstream/rtl/mapper_ctrl:77
  assign jang_rev4 = n7117;
  initial
    n7117 = 1'b0;
  // upstream/rtl/mapper_ctrl:78
  assign nvram_e = n7118;
  initial
    n7118 = 1'b0;
  // upstream/rtl/mapper_ctrl:79
  assign nvram_ex = n7119;
  initial
    n7119 = 1'b0;
  // upstream/rtl/mapper_ctrl:80
  assign nvram_p = n7120;
  initial
    n7120 = 1'b0;
  // upstream/rtl/mapper_ctrl:81
  assign nvram_cme = n7121;
  initial
    n7121 = 1'b0;
  // upstream/rtl/mapper_ctrl:82
  assign lock_mapper_b = n7122;
  initial
    n7122 = 1'b0;
  // upstream/rtl/mapper_ctrl:83
  assign mapper_codies = n7123;
  initial
    n7123 = 1'b0;
  // upstream/rtl/mapper_ctrl:84
  assign mapper_codies_lock = n7124;
  initial
    n7124 = 1'b0;
  // upstream/rtl/mapper_ctrl:85
  assign mapper_4pak = n7125;
  initial
    n7125 = 1'b0;
  // upstream/rtl/mapper_ctrl:86
  assign pak4_reg0 = n7126;
  initial
    n7126 = 8'b00000000;
  // upstream/rtl/mapper_ctrl:87
  assign pak4_reg2 = n7127;
  initial
    n7127 = 8'b00000000;
  // upstream/rtl/mapper_ctrl:88
  assign nem_bank0 = n7128;
  initial
    n7128 = 8'b00000000;
  // upstream/rtl/mapper_ctrl:89
  assign mapper_wonderkid_prev = n7129;
  initial
    n7129 = 1'b0;
  // upstream/rtl/mapper_ctrl:90
  assign reset_n_prev = n7130;
  initial
    n7130 = 1'b0;
  // upstream/rtl/mapper_ctrl:91
  assign bootloader_n_prev = n7131;
  initial
    n7131 = 1'b0;
  // upstream/rtl/mapper_ctrl:92
  assign eeprom_soft_reset = n7134;
  // upstream/rtl/mapper_ctrl:93
  assign last_read_addr = n7137; // (signal)
  // upstream/rtl/mapper_ctrl:122
  assign n6369 = ~reset_n;
  // upstream/rtl/mapper_ctrl:157
  assign n6372 = evolution_game_launch ? 8'b00000000 : bank0;
  // upstream/rtl/mapper_ctrl:157
  assign n6374 = evolution_game_launch ? 8'b00000001 : bank1;
  // upstream/rtl/mapper_ctrl:157
  assign n6376 = evolution_game_launch ? 8'b00000010 : bank2;
  // upstream/rtl/mapper_ctrl:157
  assign n6378 = evolution_game_launch ? 8'b00000011 : bank3;
  // upstream/rtl/mapper_ctrl:165
  assign n6379 = mapper_in[47:40]; // extract
  // upstream/rtl/mapper_ctrl:166
  assign n6380 = mapper_in[39:32]; // extract
  // upstream/rtl/mapper_ctrl:167
  assign n6381 = mapper_in[31:24]; // extract
  // upstream/rtl/mapper_ctrl:168
  assign n6382 = mapper_in[23:16]; // extract
  // upstream/rtl/mapper_ctrl:178
  assign n6383 = mapper_in[5:0]; // extract
  // upstream/rtl/mapper_ctrl:179
  assign n6384 = mapper_in[7]; // extract
  // upstream/rtl/mapper_ctrl:180
  assign n6385 = mapper_in[13:8]; // extract
  // upstream/rtl/mapper_ctrl:181
  assign n6386 = mapper_in[15]; // extract
  // upstream/rtl/mapper_ctrl:182
  assign n6387 = mapper_in[21:16]; // extract
  // upstream/rtl/mapper_ctrl:183
  assign n6388 = mapper_in[23]; // extract
  // upstream/rtl/mapper_ctrl:184
  assign n6389 = mapper_in[29:24]; // extract
  // upstream/rtl/mapper_ctrl:185
  assign n6390 = mapper_in[31]; // extract
  // upstream/rtl/mapper_ctrl:190
  assign n6391 = ~systeme;
  // upstream/rtl/mapper_ctrl:191
  assign n6392 = mapper_in[7:0]; // extract
  // upstream/rtl/mapper_ctrl:190
  assign n6393 = n6391 ? n6392 : n6372;
  // upstream/rtl/mapper_ctrl:193
  assign n6394 = mapper_in[15:8]; // extract
  // upstream/rtl/mapper_ctrl:194
  assign n6395 = mapper_in[23:16]; // extract
  // upstream/rtl/mapper_ctrl:195
  assign n6396 = mapper_in[31:24]; // extract
  // upstream/rtl/mapper_ctrl:196
  assign n6397 = ~systeme;
  // upstream/rtl/mapper_ctrl:197
  assign n6398 = mapper_in[7:0]; // extract
  // upstream/rtl/mapper_ctrl:196
  assign n6399 = n6397 ? n6398 : pak4_reg0;
  // upstream/rtl/mapper_ctrl:199
  assign n6400 = mapper_in[39:32]; // extract
  // upstream/rtl/mapper_ctrl:200
  assign n6401 = mapper_in[47:40]; // extract
  // upstream/rtl/mapper_ctrl:201
  assign n6402 = mapper_in[50]; // extract
  // upstream/rtl/mapper_ctrl:202
  assign n6403 = mapper_in[51]; // extract
  // upstream/rtl/mapper_ctrl:203
  assign n6404 = mapper_in[52]; // extract
  // upstream/rtl/mapper_ctrl:204
  assign n6405 = mapper_in[53]; // extract
  // upstream/rtl/mapper_ctrl:205
  assign n6406 = mapper_in[57]; // extract
  // upstream/rtl/mapper_ctrl:206
  assign n6407 = mapper_in[58]; // extract
  // upstream/rtl/mapper_ctrl:207
  assign n6408 = mapper_in[59]; // extract
  // upstream/rtl/mapper_ctrl:208
  assign n6409 = mapper_in[60]; // extract
  // upstream/rtl/mapper_ctrl:177
  assign n6410 = mapper_janggun ? n6372 : n6393;
  // upstream/rtl/mapper_ctrl:177
  assign n6411 = mapper_janggun ? n6374 : n6394;
  // upstream/rtl/mapper_ctrl:177
  assign n6412 = mapper_janggun ? n6376 : n6395;
  // upstream/rtl/mapper_ctrl:177
  assign n6413 = mapper_janggun ? n6378 : n6396;
  // upstream/rtl/mapper_ctrl:177
  assign n6414 = mapper_janggun ? n6383 : jang_bank1;
  // upstream/rtl/mapper_ctrl:177
  assign n6415 = mapper_janggun ? n6385 : jang_bank2;
  // upstream/rtl/mapper_ctrl:177
  assign n6416 = mapper_janggun ? n6387 : jang_bank3;
  // upstream/rtl/mapper_ctrl:177
  assign n6417 = mapper_janggun ? n6389 : jang_bank4;
  // upstream/rtl/mapper_ctrl:177
  assign n6418 = mapper_janggun ? n6384 : jang_rev1;
  // upstream/rtl/mapper_ctrl:177
  assign n6419 = mapper_janggun ? n6386 : jang_rev2;
  // upstream/rtl/mapper_ctrl:177
  assign n6420 = mapper_janggun ? n6388 : jang_rev3;
  // upstream/rtl/mapper_ctrl:177
  assign n6421 = mapper_janggun ? n6390 : jang_rev4;
  // upstream/rtl/mapper_ctrl:177
  assign n6422 = mapper_janggun ? nvram_e : n6402;
  // upstream/rtl/mapper_ctrl:177
  assign n6423 = mapper_janggun ? nvram_ex : n6403;
  // upstream/rtl/mapper_ctrl:177
  assign n6424 = mapper_janggun ? nvram_p : n6404;
  // upstream/rtl/mapper_ctrl:177
  assign n6425 = mapper_janggun ? nvram_cme : n6405;
  // upstream/rtl/mapper_ctrl:177
  assign n6426 = mapper_janggun ? lock_mapper_b : n6408;
  // upstream/rtl/mapper_ctrl:177
  assign n6427 = mapper_janggun ? mapper_codies : n6407;
  // upstream/rtl/mapper_ctrl:177
  assign n6428 = mapper_janggun ? mapper_codies_lock : n6409;
  // upstream/rtl/mapper_ctrl:177
  assign n6429 = mapper_janggun ? mapper_4pak : n6406;
  // upstream/rtl/mapper_ctrl:177
  assign n6430 = mapper_janggun ? pak4_reg0 : n6399;
  // upstream/rtl/mapper_ctrl:177
  assign n6431 = mapper_janggun ? pak4_reg2 : n6400;
  // upstream/rtl/mapper_ctrl:177
  assign n6432 = mapper_janggun ? nem_bank0 : n6401;
  // upstream/rtl/mapper_ctrl:164
  assign n6433 = mapper_evolution ? n6379 : n6410;
  // upstream/rtl/mapper_ctrl:164
  assign n6434 = mapper_evolution ? n6380 : n6411;
  // upstream/rtl/mapper_ctrl:164
  assign n6435 = mapper_evolution ? n6381 : n6412;
  // upstream/rtl/mapper_ctrl:164
  assign n6436 = mapper_evolution ? n6382 : n6413;
  // upstream/rtl/mapper_ctrl:164
  assign n6437 = mapper_evolution ? jang_bank1 : n6414;
  // upstream/rtl/mapper_ctrl:164
  assign n6438 = mapper_evolution ? jang_bank2 : n6415;
  // upstream/rtl/mapper_ctrl:164
  assign n6439 = mapper_evolution ? jang_bank3 : n6416;
  // upstream/rtl/mapper_ctrl:164
  assign n6440 = mapper_evolution ? jang_bank4 : n6417;
  // upstream/rtl/mapper_ctrl:164
  assign n6441 = mapper_evolution ? jang_rev1 : n6418;
  // upstream/rtl/mapper_ctrl:164
  assign n6442 = mapper_evolution ? jang_rev2 : n6419;
  // upstream/rtl/mapper_ctrl:164
  assign n6443 = mapper_evolution ? jang_rev3 : n6420;
  // upstream/rtl/mapper_ctrl:164
  assign n6444 = mapper_evolution ? jang_rev4 : n6421;
  // upstream/rtl/mapper_ctrl:164
  assign n6446 = mapper_evolution ? 1'b0 : n6422;
  // upstream/rtl/mapper_ctrl:164
  assign n6448 = mapper_evolution ? 1'b0 : n6423;
  // upstream/rtl/mapper_ctrl:164
  assign n6450 = mapper_evolution ? 1'b0 : n6424;
  // upstream/rtl/mapper_ctrl:164
  assign n6452 = mapper_evolution ? 1'b0 : n6425;
  // upstream/rtl/mapper_ctrl:164
  assign n6454 = mapper_evolution ? 1'b0 : n6426;
  // upstream/rtl/mapper_ctrl:164
  assign n6456 = mapper_evolution ? 1'b0 : n6427;
  // upstream/rtl/mapper_ctrl:164
  assign n6458 = mapper_evolution ? 1'b0 : n6428;
  // upstream/rtl/mapper_ctrl:164
  assign n6460 = mapper_evolution ? 1'b0 : n6429;
  // upstream/rtl/mapper_ctrl:164
  assign n6461 = mapper_evolution ? pak4_reg0 : n6430;
  // upstream/rtl/mapper_ctrl:164
  assign n6462 = mapper_evolution ? pak4_reg2 : n6431;
  // upstream/rtl/mapper_ctrl:164
  assign n6463 = mapper_evolution ? nem_bank0 : n6432;
  // upstream/rtl/mapper_ctrl:216
  assign n6464 = ~bootloader_n;
  // upstream/rtl/mapper_ctrl:216
  assign n6465 = ~mapper_lock;
  // upstream/rtl/mapper_ctrl:216
  assign n6466 = n6465 & n6464;
  // upstream/rtl/mapper_ctrl:216
  assign n6468 = n6466 ? 1'b0 : lock_mapper_b;
  // upstream/rtl/mapper_ctrl:216
  assign n6470 = n6466 ? 1'b0 : mapper_codies;
  // upstream/rtl/mapper_ctrl:216
  assign n6472 = n6466 ? 1'b0 : mapper_codies_lock;
  // upstream/rtl/mapper_ctrl:224
  assign n6473 = ~bootloader_n_prev;
  // upstream/rtl/mapper_ctrl:224
  assign n6474 = n6473 & bootloader_n;
  // upstream/rtl/mapper_ctrl:245
  assign n6475 = detect_codies_static | mapper_codies_force;
  // upstream/rtl/mapper_ctrl:245
  assign n6476 = ~mapper_lock;
  // upstream/rtl/mapper_ctrl:245
  assign n6477 = n6476 & n6475;
  // upstream/rtl/mapper_ctrl:245
  assign n6478 = ~mapper_eeprom;
  // upstream/rtl/mapper_ctrl:245
  assign n6479 = n6478 & n6477;
  // upstream/rtl/mapper_ctrl:245
  assign n6482 = n6479 ? 8'b00000000 : 8'b00000010;
  // upstream/rtl/mapper_ctrl:245
  assign n6484 = n6479 ? 1'b1 : n6468;
  // upstream/rtl/mapper_ctrl:245
  assign n6486 = n6479 ? 1'b1 : n6470;
  // upstream/rtl/mapper_ctrl:245
  assign n6488 = n6479 ? 1'b1 : n6472;
  // upstream/rtl/mapper_ctrl:241
  assign n6491 = mapper_wonderkid ? 8'b00000000 : 8'b00000001;
  // upstream/rtl/mapper_ctrl:241
  assign n6494 = mapper_wonderkid ? 8'b00000000 : n6482;
  // upstream/rtl/mapper_ctrl:241
  assign n6497 = mapper_wonderkid ? 1'b1 : n6484;
  // upstream/rtl/mapper_ctrl:241
  assign n6498 = mapper_wonderkid ? n6470 : n6486;
  // upstream/rtl/mapper_ctrl:241
  assign n6499 = mapper_wonderkid ? n6472 : n6488;
  // upstream/rtl/mapper_ctrl:224
  assign n6501 = n6474 ? 8'b00000000 : n6372;
  // upstream/rtl/mapper_ctrl:224
  assign n6502 = n6474 ? n6491 : n6374;
  // upstream/rtl/mapper_ctrl:224
  assign n6503 = n6474 ? n6494 : n6376;
  // upstream/rtl/mapper_ctrl:224
  assign n6505 = n6474 ? 8'b00000011 : n6378;
  // upstream/rtl/mapper_ctrl:224
  assign n6507 = n6474 ? 6'b000010 : jang_bank1;
  // upstream/rtl/mapper_ctrl:224
  assign n6509 = n6474 ? 6'b000011 : jang_bank2;
  // upstream/rtl/mapper_ctrl:224
  assign n6511 = n6474 ? 6'b000100 : jang_bank3;
  // upstream/rtl/mapper_ctrl:224
  assign n6513 = n6474 ? 6'b000101 : jang_bank4;
  // upstream/rtl/mapper_ctrl:224
  assign n6515 = n6474 ? 1'b0 : jang_rev1;
  // upstream/rtl/mapper_ctrl:224
  assign n6517 = n6474 ? 1'b0 : jang_rev2;
  // upstream/rtl/mapper_ctrl:224
  assign n6519 = n6474 ? 1'b0 : jang_rev3;
  // upstream/rtl/mapper_ctrl:224
  assign n6521 = n6474 ? 1'b0 : jang_rev4;
  // upstream/rtl/mapper_ctrl:224
  assign n6523 = n6474 ? 1'b0 : nvram_e;
  // upstream/rtl/mapper_ctrl:224
  assign n6525 = n6474 ? 1'b0 : nvram_ex;
  // upstream/rtl/mapper_ctrl:224
  assign n6527 = n6474 ? 1'b0 : nvram_p;
  // upstream/rtl/mapper_ctrl:224
  assign n6529 = n6474 ? 1'b0 : nvram_cme;
  // upstream/rtl/mapper_ctrl:224
  assign n6530 = n6474 ? n6497 : n6468;
  // upstream/rtl/mapper_ctrl:224
  assign n6531 = n6474 ? n6498 : n6470;
  // upstream/rtl/mapper_ctrl:224
  assign n6532 = n6474 ? n6499 : n6472;
  // upstream/rtl/mapper_ctrl:255
  assign n6533 = ~reset_n_prev;
  // upstream/rtl/mapper_ctrl:255
  assign n6534 = n6533 & reset_n;
  // upstream/rtl/mapper_ctrl:255
  assign n6536 = n6587 ? 6'b000010 : n6507;
  // upstream/rtl/mapper_ctrl:255
  assign n6538 = n6588 ? 6'b000011 : n6509;
  // upstream/rtl/mapper_ctrl:255
  assign n6540 = n6589 ? 6'b000100 : n6511;
  // upstream/rtl/mapper_ctrl:255
  assign n6542 = n6590 ? 6'b000101 : n6513;
  // upstream/rtl/mapper_ctrl:255
  assign n6544 = n6591 ? 1'b0 : n6515;
  // upstream/rtl/mapper_ctrl:255
  assign n6546 = n6592 ? 1'b0 : n6517;
  // upstream/rtl/mapper_ctrl:255
  assign n6548 = n6593 ? 1'b0 : n6519;
  // upstream/rtl/mapper_ctrl:255
  assign n6550 = n6594 ? 1'b0 : n6521;
  // upstream/rtl/mapper_ctrl:268
  assign n6552 = rom_size_pages != 8'b00000000;
  // upstream/rtl/mapper_ctrl:268
  assign n6553 = n6552 & mapper_nemesis_auto;
  // upstream/rtl/mapper_ctrl:270
  assign n6555 = rom_size_pages - 8'b00000001;
  // upstream/rtl/mapper_ctrl:268
  assign n6557 = n6553 ? n6555 : 8'b00000000;
  // upstream/rtl/mapper_ctrl:266
  assign n6559 = mapper_zemina_force ? 8'b00000000 : n6557;
  // upstream/rtl/mapper_ctrl:279
  assign n6560 = detect_codies_static | mapper_codies_force;
  // upstream/rtl/mapper_ctrl:279
  assign n6561 = ~mapper_lock;
  // upstream/rtl/mapper_ctrl:279
  assign n6562 = n6561 & n6560;
  // upstream/rtl/mapper_ctrl:279
  assign n6563 = ~mapper_eeprom;
  // upstream/rtl/mapper_ctrl:279
  assign n6564 = n6563 & n6562;
  // upstream/rtl/mapper_ctrl:279
  assign n6566 = n6573 ? 8'b00000000 : n6503;
  // upstream/rtl/mapper_ctrl:279
  assign n6568 = n6574 ? 1'b1 : n6530;
  // upstream/rtl/mapper_ctrl:279
  assign n6570 = n6575 ? 1'b1 : n6531;
  // upstream/rtl/mapper_ctrl:279
  assign n6572 = n6576 ? 1'b1 : n6532;
  // upstream/rtl/mapper_ctrl:279
  assign n6573 = bootloader_n & n6564;
  // upstream/rtl/mapper_ctrl:279
  assign n6574 = bootloader_n & n6564;
  // upstream/rtl/mapper_ctrl:279
  assign n6575 = bootloader_n & n6564;
  // upstream/rtl/mapper_ctrl:279
  assign n6576 = bootloader_n & n6564;
  // upstream/rtl/mapper_ctrl:255
  assign n6578 = n6585 ? 8'b00000000 : n6502;
  // upstream/rtl/mapper_ctrl:274
  assign n6580 = mapper_wonderkid ? 8'b00000000 : n6566;
  // upstream/rtl/mapper_ctrl:274
  assign n6582 = mapper_wonderkid ? 1'b1 : n6568;
  // upstream/rtl/mapper_ctrl:274
  assign n6583 = mapper_wonderkid ? n6531 : n6570;
  // upstream/rtl/mapper_ctrl:274
  assign n6584 = mapper_wonderkid ? n6532 : n6572;
  // upstream/rtl/mapper_ctrl:255
  assign n6585 = mapper_wonderkid & n6534;
  // upstream/rtl/mapper_ctrl:255
  assign n6586 = n6534 ? n6580 : n6503;
  // upstream/rtl/mapper_ctrl:255
  assign n6587 = mapper_janggun & n6534;
  // upstream/rtl/mapper_ctrl:255
  assign n6588 = mapper_janggun & n6534;
  // upstream/rtl/mapper_ctrl:255
  assign n6589 = mapper_janggun & n6534;
  // upstream/rtl/mapper_ctrl:255
  assign n6590 = mapper_janggun & n6534;
  // upstream/rtl/mapper_ctrl:255
  assign n6591 = mapper_janggun & n6534;
  // upstream/rtl/mapper_ctrl:255
  assign n6592 = mapper_janggun & n6534;
  // upstream/rtl/mapper_ctrl:255
  assign n6593 = mapper_janggun & n6534;
  // upstream/rtl/mapper_ctrl:255
  assign n6594 = mapper_janggun & n6534;
  // upstream/rtl/mapper_ctrl:255
  assign n6595 = n6534 ? n6582 : n6530;
  // upstream/rtl/mapper_ctrl:255
  assign n6596 = n6534 ? n6583 : n6531;
  // upstream/rtl/mapper_ctrl:255
  assign n6597 = n6534 ? n6584 : n6532;
  // upstream/rtl/mapper_ctrl:255
  assign n6598 = n6534 ? n6559 : nem_bank0;
  // upstream/rtl/mapper_ctrl:291
  assign n6599 = ~mapper_wonderkid_prev;
  // upstream/rtl/mapper_ctrl:291
  assign n6600 = n6599 & mapper_wonderkid;
  // upstream/rtl/mapper_ctrl:291
  assign n6602 = n6600 ? 8'b00000000 : n6578;
  // upstream/rtl/mapper_ctrl:291
  assign n6604 = n6600 ? 8'b00000000 : n6586;
  // upstream/rtl/mapper_ctrl:291
  assign n6606 = n6600 ? 1'b1 : n6595;
  // upstream/rtl/mapper_ctrl:300
  assign n6607 = ~mreq_n;
  // upstream/rtl/mapper_ctrl:300
  assign n6608 = n6607 & wr_n;
  // upstream/rtl/mapper_ctrl:299
  assign n6609 = n6610 ? a : last_read_addr;
  // upstream/rtl/mapper_ctrl:299
  assign n6610 = n6608 & ce_z80;
  // upstream/rtl/mapper_ctrl:305
  assign n6611 = bootloader_n & mapper_janggun;
  // upstream/rtl/mapper_ctrl:306
  assign n6612 = ~ss_freeze;
  // upstream/rtl/mapper_ctrl:306
  assign n6613 = ~wr_n;
  // upstream/rtl/mapper_ctrl:306
  assign n6614 = n6613 & n6612;
  // upstream/rtl/mapper_ctrl:306
  assign n6615 = ~mreq_n;
  // upstream/rtl/mapper_ctrl:306
  assign n6616 = n6615 & n6614;
  // upstream/rtl/mapper_ctrl:309
  assign n6617 = d_in[5:0]; // extract
  // upstream/rtl/mapper_ctrl:310
  assign n6618 = d_in[7]; // extract
  // upstream/rtl/mapper_ctrl:308
  assign n6620 = a == 16'b0100000000000000;
  // upstream/rtl/mapper_ctrl:313
  assign n6621 = d_in[5:0]; // extract
  // upstream/rtl/mapper_ctrl:314
  assign n6622 = d_in[7]; // extract
  // upstream/rtl/mapper_ctrl:312
  assign n6624 = a == 16'b0110000000000000;
  // upstream/rtl/mapper_ctrl:317
  assign n6625 = d_in[5:0]; // extract
  // upstream/rtl/mapper_ctrl:318
  assign n6626 = d_in[7]; // extract
  // upstream/rtl/mapper_ctrl:316
  assign n6628 = a == 16'b1000000000000000;
  // upstream/rtl/mapper_ctrl:321
  assign n6629 = d_in[5:0]; // extract
  // upstream/rtl/mapper_ctrl:322
  assign n6630 = d_in[7]; // extract
  // upstream/rtl/mapper_ctrl:320
  assign n6632 = a == 16'b1010000000000000;
  // upstream/rtl/mapper_ctrl:325
  assign n6633 = d_in[4:0]; // extract
  // upstream/rtl/mapper_ctrl:325
  assign n6635 = {n6633, 1'b0};
  // upstream/rtl/mapper_ctrl:326
  assign n6636 = d_in[4:0]; // extract
  // upstream/rtl/mapper_ctrl:326
  assign n6638 = {n6636, 1'b1};
  // upstream/rtl/mapper_ctrl:327
  assign n6639 = d_in[6]; // extract
  // upstream/rtl/mapper_ctrl:327
  assign n6640 = d_in[7]; // extract
  // upstream/rtl/mapper_ctrl:327
  assign n6641 = n6639 | n6640;
  // upstream/rtl/mapper_ctrl:328
  assign n6642 = d_in[6]; // extract
  // upstream/rtl/mapper_ctrl:328
  assign n6643 = d_in[7]; // extract
  // upstream/rtl/mapper_ctrl:328
  assign n6644 = n6642 | n6643;
  // upstream/rtl/mapper_ctrl:324
  assign n6646 = a == 16'b1111111111111110;
  // upstream/rtl/mapper_ctrl:331
  assign n6647 = d_in[4:0]; // extract
  // upstream/rtl/mapper_ctrl:331
  assign n6649 = {n6647, 1'b0};
  // upstream/rtl/mapper_ctrl:332
  assign n6650 = d_in[4:0]; // extract
  // upstream/rtl/mapper_ctrl:332
  assign n6652 = {n6650, 1'b1};
  // upstream/rtl/mapper_ctrl:333
  assign n6653 = d_in[6]; // extract
  // upstream/rtl/mapper_ctrl:333
  assign n6654 = d_in[7]; // extract
  // upstream/rtl/mapper_ctrl:333
  assign n6655 = n6653 | n6654;
  // upstream/rtl/mapper_ctrl:334
  assign n6656 = d_in[6]; // extract
  // upstream/rtl/mapper_ctrl:334
  assign n6657 = d_in[7]; // extract
  // upstream/rtl/mapper_ctrl:334
  assign n6658 = n6656 | n6657;
  // upstream/rtl/mapper_ctrl:330
  assign n6660 = a == 16'b1111111111111111;
  // upstream/rtl/mapper_ctrl:307
  assign n6661 = {n6660, n6646, n6632, n6628, n6624, n6620};
  // upstream/rtl/mapper_ctrl:307
  always @*
    case (n6661)
      6'b100000: n6662 = n6536;
      6'b010000: n6662 = n6635;
      6'b001000: n6662 = n6536;
      6'b000100: n6662 = n6536;
      6'b000010: n6662 = n6536;
      6'b000001: n6662 = n6617;
      default: n6662 = n6536;
    endcase
  // upstream/rtl/mapper_ctrl:307
  always @*
    case (n6661)
      6'b100000: n6663 = n6538;
      6'b010000: n6663 = n6638;
      6'b001000: n6663 = n6538;
      6'b000100: n6663 = n6538;
      6'b000010: n6663 = n6621;
      6'b000001: n6663 = n6538;
      default: n6663 = n6538;
    endcase
  // upstream/rtl/mapper_ctrl:307
  always @*
    case (n6661)
      6'b100000: n6664 = n6649;
      6'b010000: n6664 = n6540;
      6'b001000: n6664 = n6540;
      6'b000100: n6664 = n6625;
      6'b000010: n6664 = n6540;
      6'b000001: n6664 = n6540;
      default: n6664 = n6540;
    endcase
  // upstream/rtl/mapper_ctrl:307
  always @*
    case (n6661)
      6'b100000: n6665 = n6652;
      6'b010000: n6665 = n6542;
      6'b001000: n6665 = n6629;
      6'b000100: n6665 = n6542;
      6'b000010: n6665 = n6542;
      6'b000001: n6665 = n6542;
      default: n6665 = n6542;
    endcase
  // upstream/rtl/mapper_ctrl:307
  always @*
    case (n6661)
      6'b100000: n6666 = n6544;
      6'b010000: n6666 = n6641;
      6'b001000: n6666 = n6544;
      6'b000100: n6666 = n6544;
      6'b000010: n6666 = n6544;
      6'b000001: n6666 = n6618;
      default: n6666 = n6544;
    endcase
  // upstream/rtl/mapper_ctrl:307
  always @*
    case (n6661)
      6'b100000: n6667 = n6546;
      6'b010000: n6667 = n6644;
      6'b001000: n6667 = n6546;
      6'b000100: n6667 = n6546;
      6'b000010: n6667 = n6622;
      6'b000001: n6667 = n6546;
      default: n6667 = n6546;
    endcase
  // upstream/rtl/mapper_ctrl:307
  always @*
    case (n6661)
      6'b100000: n6668 = n6655;
      6'b010000: n6668 = n6548;
      6'b001000: n6668 = n6548;
      6'b000100: n6668 = n6626;
      6'b000010: n6668 = n6548;
      6'b000001: n6668 = n6548;
      default: n6668 = n6548;
    endcase
  // upstream/rtl/mapper_ctrl:307
  always @*
    case (n6661)
      6'b100000: n6669 = n6658;
      6'b010000: n6669 = n6550;
      6'b001000: n6669 = n6630;
      6'b000100: n6669 = n6550;
      6'b000010: n6669 = n6550;
      6'b000001: n6669 = n6550;
      default: n6669 = n6550;
    endcase
  // upstream/rtl/mapper_ctrl:305
  assign n6670 = n6978 ? n6662 : n6536;
  // upstream/rtl/mapper_ctrl:305
  assign n6671 = n6979 ? n6663 : n6538;
  // upstream/rtl/mapper_ctrl:305
  assign n6672 = n6980 ? n6664 : n6540;
  // upstream/rtl/mapper_ctrl:305
  assign n6673 = n6981 ? n6665 : n6542;
  // upstream/rtl/mapper_ctrl:305
  assign n6674 = n6982 ? n6666 : n6544;
  // upstream/rtl/mapper_ctrl:305
  assign n6675 = n6983 ? n6667 : n6546;
  // upstream/rtl/mapper_ctrl:305
  assign n6676 = n6984 ? n6668 : n6548;
  // upstream/rtl/mapper_ctrl:305
  assign n6677 = n6985 ? n6669 : n6550;
  // upstream/rtl/mapper_ctrl:345
  assign n6678 = ~ss_freeze;
  // upstream/rtl/mapper_ctrl:345
  assign n6679 = ~wr_n;
  // upstream/rtl/mapper_ctrl:345
  assign n6680 = n6679 & n6678;
  // upstream/rtl/mapper_ctrl:345
  assign n6681 = ~mreq_n;
  // upstream/rtl/mapper_ctrl:345
  assign n6682 = n6681 & n6680;
  // upstream/rtl/mapper_ctrl:345
  assign n6683 = a[15:2]; // extract
  // upstream/rtl/mapper_ctrl:345
  assign n6685 = n6683 == 14'b11111111111111;
  // upstream/rtl/mapper_ctrl:345
  assign n6686 = n6685 & n6682;
  // upstream/rtl/mapper_ctrl:346
  assign n6687 = a[1:0]; // extract
  // upstream/rtl/mapper_ctrl:348
  assign n6688 = d_in[7]; // extract
  // upstream/rtl/mapper_ctrl:347
  assign n6690 = n6687 == 2'b00;
  // upstream/rtl/mapper_ctrl:349
  assign n6692 = n6687 == 2'b01;
  // upstream/rtl/mapper_ctrl:350
  assign n6694 = n6687 == 2'b10;
  // upstream/rtl/mapper_ctrl:351
  assign n6696 = n6687 == 2'b11;
  // upstream/rtl/mapper_ctrl:346
  assign n6697 = {n6696, n6694, n6692, n6690};
  // upstream/rtl/mapper_ctrl:346
  always @*
    case (n6697)
      4'b1000: n6699 = n6501;
      4'b0100: n6699 = n6501;
      4'b0010: n6699 = d_in;
      4'b0001: n6699 = n6501;
      default: n6699 = 8'bX;
    endcase
  // upstream/rtl/mapper_ctrl:346
  always @*
    case (n6697)
      4'b1000: n6701 = n6602;
      4'b0100: n6701 = d_in;
      4'b0010: n6701 = n6602;
      4'b0001: n6701 = n6602;
      default: n6701 = 8'bX;
    endcase
  // upstream/rtl/mapper_ctrl:346
  always @*
    case (n6697)
      4'b1000: n6703 = d_in;
      4'b0100: n6703 = n6604;
      4'b0010: n6703 = n6604;
      4'b0001: n6703 = n6604;
      default: n6703 = 8'bX;
    endcase
  // upstream/rtl/mapper_ctrl:346
  always @*
    case (n6697)
      4'b1000: n6706 = 1'b0;
      4'b0100: n6706 = 1'b0;
      4'b0010: n6706 = 1'b0;
      4'b0001: n6706 = n6688;
      default: n6706 = 1'bX;
    endcase
  // upstream/rtl/mapper_ctrl:345
  assign n6707 = n6686 ? n6699 : n6501;
  // upstream/rtl/mapper_ctrl:345
  assign n6708 = n6686 ? n6701 : n6602;
  // upstream/rtl/mapper_ctrl:345
  assign n6709 = n6686 ? n6703 : n6604;
  // upstream/rtl/mapper_ctrl:345
  assign n6711 = n6686 ? n6706 : 1'b0;
  // upstream/rtl/mapper_ctrl:354
  assign n6712 = systeme | sc3000_en;
  // upstream/rtl/mapper_ctrl:354
  assign n6713 = n6712 | mapper_castle;
  // upstream/rtl/mapper_ctrl:354
  assign n6714 = n6713 | mapper_linear;
  // upstream/rtl/mapper_ctrl:354
  assign n6715 = n6714 | mapper_dahjee_a;
  // upstream/rtl/mapper_ctrl:354
  assign n6716 = n6715 | mapper_sega_locked;
  // upstream/rtl/mapper_ctrl:361
  assign n6717 = ~ss_freeze;
  // upstream/rtl/mapper_ctrl:361
  assign n6718 = ~wr_n;
  // upstream/rtl/mapper_ctrl:361
  assign n6719 = n6718 & n6717;
  // upstream/rtl/mapper_ctrl:361
  assign n6720 = ~mreq_n;
  // upstream/rtl/mapper_ctrl:361
  assign n6721 = n6720 & n6719;
  // upstream/rtl/mapper_ctrl:362
  assign n6723 = a == 16'b0011111111111110;
  // upstream/rtl/mapper_ctrl:366
  assign n6724 = d_in[5:4]; // extract
  // upstream/rtl/mapper_ctrl:366
  assign n6726 = {n6724, 4'b0000};
  // upstream/rtl/mapper_ctrl:366
  assign n6727 = {2'b0, n6726};  // uext
  // upstream/rtl/mapper_ctrl:366
  assign n6728 = n6727 + pak4_reg2;
  // upstream/rtl/mapper_ctrl:368
  assign n6730 = a == 16'b0111111111111111;
  // upstream/rtl/mapper_ctrl:370
  assign n6732 = a == 16'b1011111111111111;
  // upstream/rtl/mapper_ctrl:373
  assign n6733 = pak4_reg0[5:4]; // extract
  // upstream/rtl/mapper_ctrl:373
  assign n6735 = {n6733, 4'b0000};
  // upstream/rtl/mapper_ctrl:373
  assign n6736 = {2'b0, n6735};  // uext
  // upstream/rtl/mapper_ctrl:373
  assign n6737 = n6736 + d_in;
  // upstream/rtl/mapper_ctrl:370
  assign n6738 = n6732 ? n6737 : n6604;
  // upstream/rtl/mapper_ctrl:370
  assign n6739 = n6732 ? d_in : pak4_reg2;
  // upstream/rtl/mapper_ctrl:368
  assign n6740 = n6730 ? d_in : n6602;
  // upstream/rtl/mapper_ctrl:368
  assign n6741 = n6730 ? n6604 : n6738;
  // upstream/rtl/mapper_ctrl:368
  assign n6742 = n6730 ? pak4_reg2 : n6739;
  // upstream/rtl/mapper_ctrl:361
  assign n6743 = n6748 ? d_in : n6501;
  // upstream/rtl/mapper_ctrl:362
  assign n6744 = n6723 ? n6602 : n6740;
  // upstream/rtl/mapper_ctrl:362
  assign n6745 = n6723 ? n6728 : n6741;
  // upstream/rtl/mapper_ctrl:361
  assign n6746 = n6751 ? d_in : pak4_reg0;
  // upstream/rtl/mapper_ctrl:362
  assign n6747 = n6723 ? pak4_reg2 : n6742;
  // upstream/rtl/mapper_ctrl:361
  assign n6748 = n6723 & n6721;
  // upstream/rtl/mapper_ctrl:361
  assign n6749 = n6721 ? n6744 : n6602;
  // upstream/rtl/mapper_ctrl:361
  assign n6750 = n6721 ? n6745 : n6604;
  // upstream/rtl/mapper_ctrl:361
  assign n6751 = n6723 & n6721;
  // upstream/rtl/mapper_ctrl:361
  assign n6752 = n6721 ? n6747 : pak4_reg2;
  // upstream/rtl/mapper_ctrl:377
  assign n6753 = bootloader_n & use_zem;
  // upstream/rtl/mapper_ctrl:384
  assign n6754 = ~ss_freeze;
  // upstream/rtl/mapper_ctrl:384
  assign n6755 = ~wr_n;
  // upstream/rtl/mapper_ctrl:384
  assign n6756 = n6755 & n6754;
  // upstream/rtl/mapper_ctrl:384
  assign n6757 = ~mreq_n;
  // upstream/rtl/mapper_ctrl:384
  assign n6758 = n6757 & n6756;
  // upstream/rtl/mapper_ctrl:384
  assign n6759 = a[15:2]; // extract
  // upstream/rtl/mapper_ctrl:384
  assign n6761 = n6759 == 14'b00000000000000;
  // upstream/rtl/mapper_ctrl:384
  assign n6762 = n6761 & n6758;
  // upstream/rtl/mapper_ctrl:385
  assign n6763 = a[1:0]; // extract
  // upstream/rtl/mapper_ctrl:386
  assign n6765 = n6763 == 2'b00;
  // upstream/rtl/mapper_ctrl:387
  assign n6767 = n6763 == 2'b01;
  // upstream/rtl/mapper_ctrl:388
  assign n6769 = n6763 == 2'b10;
  // upstream/rtl/mapper_ctrl:389
  assign n6771 = n6763 == 2'b11;
  // upstream/rtl/mapper_ctrl:385
  assign n6772 = {n6771, n6769, n6767, n6765};
  // upstream/rtl/mapper_ctrl:385
  always @*
    case (n6772)
      4'b1000: n6774 = n6501;
      4'b0100: n6774 = d_in;
      4'b0010: n6774 = n6501;
      4'b0001: n6774 = n6501;
      default: n6774 = 8'bX;
    endcase
  // upstream/rtl/mapper_ctrl:385
  always @*
    case (n6772)
      4'b1000: n6776 = d_in;
      4'b0100: n6776 = n6602;
      4'b0010: n6776 = n6602;
      4'b0001: n6776 = n6602;
      default: n6776 = 8'bX;
    endcase
  // upstream/rtl/mapper_ctrl:385
  always @*
    case (n6772)
      4'b1000: n6778 = n6604;
      4'b0100: n6778 = n6604;
      4'b0010: n6778 = n6604;
      4'b0001: n6778 = d_in;
      default: n6778 = 8'bX;
    endcase
  // upstream/rtl/mapper_ctrl:385
  always @*
    case (n6772)
      4'b1000: n6780 = n6505;
      4'b0100: n6780 = n6505;
      4'b0010: n6780 = d_in;
      4'b0001: n6780 = n6505;
      default: n6780 = 8'bX;
    endcase
  // upstream/rtl/mapper_ctrl:384
  assign n6781 = n6762 ? n6774 : n6501;
  // upstream/rtl/mapper_ctrl:384
  assign n6782 = n6762 ? n6776 : n6602;
  // upstream/rtl/mapper_ctrl:384
  assign n6783 = n6762 ? n6778 : n6604;
  // upstream/rtl/mapper_ctrl:377
  assign n6784 = n6927 ? n6780 : n6505;
  // upstream/rtl/mapper_ctrl:392
  assign n6785 = ~ss_freeze;
  // upstream/rtl/mapper_ctrl:392
  assign n6786 = ~mapper_manual_force;
  // upstream/rtl/mapper_ctrl:392
  assign n6787 = n6786 & n6785;
  // upstream/rtl/mapper_ctrl:392
  assign n6788 = bootloader_n & n6787;
  // upstream/rtl/mapper_ctrl:392
  assign n6789 = ~wr_n;
  // upstream/rtl/mapper_ctrl:392
  assign n6790 = n6789 & n6788;
  // upstream/rtl/mapper_ctrl:392
  assign n6791 = ~mreq_n;
  // upstream/rtl/mapper_ctrl:392
  assign n6792 = n6791 & n6790;
  // upstream/rtl/mapper_ctrl:392
  assign n6794 = a == 16'b0011111111111110;
  // upstream/rtl/mapper_ctrl:392
  assign n6795 = n6794 & n6792;
  // upstream/rtl/mapper_ctrl:392
  assign n6796 = ~sega_mapper_write_seen;
  // upstream/rtl/mapper_ctrl:392
  assign n6797 = n6796 & n6795;
  // upstream/rtl/mapper_ctrl:400
  assign n6798 = d_in[5:4]; // extract
  // upstream/rtl/mapper_ctrl:400
  assign n6800 = {2'b00, n6798};
  // upstream/rtl/mapper_ctrl:400
  assign n6802 = {n6800, 4'b0000};
  // upstream/rtl/mapper_ctrl:400
  assign n6804 = n6802 + 8'b00000000;
  // upstream/rtl/mapper_ctrl:405
  assign n6805 = ~ss_freeze;
  // upstream/rtl/mapper_ctrl:405
  assign n6806 = ~wr_n;
  // upstream/rtl/mapper_ctrl:405
  assign n6807 = n6806 & n6805;
  // upstream/rtl/mapper_ctrl:405
  assign n6808 = ~mreq_n;
  // upstream/rtl/mapper_ctrl:405
  assign n6809 = n6808 & n6807;
  // upstream/rtl/mapper_ctrl:405
  assign n6810 = a[15:2]; // extract
  // upstream/rtl/mapper_ctrl:405
  assign n6812 = n6810 == 14'b11111111111111;
  // upstream/rtl/mapper_ctrl:405
  assign n6813 = n6812 & n6809;
  // upstream/rtl/mapper_ctrl:408
  assign n6814 = ~mapper_codies_force;
  // upstream/rtl/mapper_ctrl:408
  assign n6815 = ~mapper_codies_lock;
  // upstream/rtl/mapper_ctrl:408
  assign n6816 = n6815 & n6814;
  // upstream/rtl/mapper_ctrl:408
  assign n6817 = ~detect_codies_static;
  // upstream/rtl/mapper_ctrl:408
  assign n6818 = n6817 & n6816;
  // upstream/rtl/mapper_ctrl:405
  assign n6820 = n6863 ? 1'b0 : n6596;
  // upstream/rtl/mapper_ctrl:411
  assign n6821 = ~mapper_codies;
  // upstream/rtl/mapper_ctrl:411
  assign n6822 = ~detect_codies_static;
  // upstream/rtl/mapper_ctrl:411
  assign n6823 = ~bootloader_n;
  // upstream/rtl/mapper_ctrl:411
  assign n6824 = n6822 | n6823;
  // upstream/rtl/mapper_ctrl:411
  assign n6825 = n6824 & n6821;
  // upstream/rtl/mapper_ctrl:412
  assign n6826 = a[1:0]; // extract
  // upstream/rtl/mapper_ctrl:414
  assign n6827 = d_in[4]; // extract
  // upstream/rtl/mapper_ctrl:415
  assign n6828 = d_in[3]; // extract
  // upstream/rtl/mapper_ctrl:416
  assign n6829 = d_in[2]; // extract
  // upstream/rtl/mapper_ctrl:413
  assign n6831 = n6826 == 2'b00;
  // upstream/rtl/mapper_ctrl:417
  assign n6833 = n6826 == 2'b01;
  // upstream/rtl/mapper_ctrl:418
  assign n6835 = n6826 == 2'b10;
  // upstream/rtl/mapper_ctrl:419
  assign n6837 = n6826 == 2'b11;
  // upstream/rtl/mapper_ctrl:412
  assign n6838 = {n6837, n6835, n6833, n6831};
  // upstream/rtl/mapper_ctrl:412
  always @*
    case (n6838)
      4'b1000: n6840 = n6501;
      4'b0100: n6840 = n6501;
      4'b0010: n6840 = d_in;
      4'b0001: n6840 = n6501;
      default: n6840 = 8'bX;
    endcase
  // upstream/rtl/mapper_ctrl:412
  always @*
    case (n6838)
      4'b1000: n6842 = n6602;
      4'b0100: n6842 = d_in;
      4'b0010: n6842 = n6602;
      4'b0001: n6842 = n6602;
      default: n6842 = 8'bX;
    endcase
  // upstream/rtl/mapper_ctrl:412
  always @*
    case (n6838)
      4'b1000: n6844 = d_in;
      4'b0100: n6844 = n6604;
      4'b0010: n6844 = n6604;
      4'b0001: n6844 = n6604;
      default: n6844 = 8'bX;
    endcase
  // upstream/rtl/mapper_ctrl:412
  always @*
    case (n6838)
      4'b1000: n6846 = n6523;
      4'b0100: n6846 = n6523;
      4'b0010: n6846 = n6523;
      4'b0001: n6846 = n6828;
      default: n6846 = 1'bX;
    endcase
  // upstream/rtl/mapper_ctrl:412
  always @*
    case (n6838)
      4'b1000: n6848 = n6525;
      4'b0100: n6848 = n6525;
      4'b0010: n6848 = n6525;
      4'b0001: n6848 = n6827;
      default: n6848 = 1'bX;
    endcase
  // upstream/rtl/mapper_ctrl:412
  always @*
    case (n6838)
      4'b1000: n6850 = n6527;
      4'b0100: n6850 = n6527;
      4'b0010: n6850 = n6527;
      4'b0001: n6850 = n6829;
      default: n6850 = 1'bX;
    endcase
  // upstream/rtl/mapper_ctrl:405
  assign n6851 = n6857 ? n6840 : n6501;
  // upstream/rtl/mapper_ctrl:405
  assign n6852 = n6858 ? n6842 : n6602;
  // upstream/rtl/mapper_ctrl:405
  assign n6853 = n6859 ? n6844 : n6604;
  // upstream/rtl/mapper_ctrl:405
  assign n6854 = n6860 ? n6846 : n6523;
  // upstream/rtl/mapper_ctrl:405
  assign n6855 = n6861 ? n6848 : n6525;
  // upstream/rtl/mapper_ctrl:405
  assign n6856 = n6862 ? n6850 : n6527;
  // upstream/rtl/mapper_ctrl:405
  assign n6857 = n6825 & n6813;
  // upstream/rtl/mapper_ctrl:405
  assign n6858 = n6825 & n6813;
  // upstream/rtl/mapper_ctrl:405
  assign n6859 = n6825 & n6813;
  // upstream/rtl/mapper_ctrl:405
  assign n6860 = n6825 & n6813;
  // upstream/rtl/mapper_ctrl:405
  assign n6861 = n6825 & n6813;
  // upstream/rtl/mapper_ctrl:405
  assign n6862 = n6825 & n6813;
  // upstream/rtl/mapper_ctrl:405
  assign n6863 = n6818 & n6813;
  // upstream/rtl/mapper_ctrl:423
  assign n6864 = ~ss_freeze;
  // upstream/rtl/mapper_ctrl:423
  assign n6865 = ~wr_n;
  // upstream/rtl/mapper_ctrl:423
  assign n6866 = n6865 & n6864;
  // upstream/rtl/mapper_ctrl:423
  assign n6867 = ~mreq_n;
  // upstream/rtl/mapper_ctrl:423
  assign n6868 = n6867 & n6866;
  // upstream/rtl/mapper_ctrl:423
  assign n6869 = ~nvram_e;
  // upstream/rtl/mapper_ctrl:423
  assign n6870 = n6869 & n6868;
  // upstream/rtl/mapper_ctrl:423
  assign n6871 = ~mapper_lock;
  // upstream/rtl/mapper_ctrl:423
  assign n6872 = n6871 & n6870;
  // upstream/rtl/mapper_ctrl:427
  assign n6873 = mapper_codies | detect_codies_static;
  // upstream/rtl/mapper_ctrl:427
  assign n6874 = n6873 | mapper_codies_force;
  // upstream/rtl/mapper_ctrl:427
  assign n6875 = n6874 ? d_in : n6851;
  // upstream/rtl/mapper_ctrl:426
  assign n6877 = a == 16'b0000000000000000;
  // upstream/rtl/mapper_ctrl:431
  assign n6878 = mapper_codies | detect_codies_static;
  // upstream/rtl/mapper_ctrl:431
  assign n6879 = n6878 | mapper_codies_force;
  // upstream/rtl/mapper_ctrl:432
  assign n6880 = d_in[6:0]; // extract
  // upstream/rtl/mapper_ctrl:434
  assign n6882 = d_in[7]; // extract
  // upstream/rtl/mapper_ctrl:431
  assign n6883 = {1'b0, n6880};
  // upstream/rtl/mapper_ctrl:431
  assign n6884 = n6879 ? n6883 : n6852;
  // upstream/rtl/mapper_ctrl:431
  assign n6885 = n6879 ? n6882 : n6529;
  // upstream/rtl/mapper_ctrl:430
  assign n6887 = a == 16'b0100000000000000;
  // upstream/rtl/mapper_ctrl:437
  assign n6888 = mapper_codies | detect_codies_static;
  // upstream/rtl/mapper_ctrl:437
  assign n6889 = n6888 | mapper_codies_force;
  // upstream/rtl/mapper_ctrl:437
  assign n6890 = n6889 | mapper_wonderkid;
  // upstream/rtl/mapper_ctrl:437
  assign n6891 = n6890 ? d_in : n6853;
  // upstream/rtl/mapper_ctrl:436
  assign n6893 = a == 16'b1000000000000000;
  // upstream/rtl/mapper_ctrl:442
  assign n6895 = last_read_addr != 16'b1010000000000000;
  // upstream/rtl/mapper_ctrl:443
  assign n6896 = ~mapper_codies;
  // upstream/rtl/mapper_ctrl:442
  assign n6897 = n6898 ? d_in : n6853;
  // upstream/rtl/mapper_ctrl:442
  assign n6898 = n6896 & n6895;
  // upstream/rtl/mapper_ctrl:441
  assign n6900 = a == 16'b1010000000000000;
  // upstream/rtl/mapper_ctrl:424
  assign n6901 = {n6900, n6893, n6887, n6877};
  // upstream/rtl/mapper_ctrl:424
  always @*
    case (n6901)
      4'b1000: n6902 = n6851;
      4'b0100: n6902 = n6851;
      4'b0010: n6902 = n6851;
      4'b0001: n6902 = n6875;
      default: n6902 = n6851;
    endcase
  // upstream/rtl/mapper_ctrl:424
  always @*
    case (n6901)
      4'b1000: n6903 = n6852;
      4'b0100: n6903 = n6852;
      4'b0010: n6903 = n6884;
      4'b0001: n6903 = n6852;
      default: n6903 = n6852;
    endcase
  // upstream/rtl/mapper_ctrl:424
  always @*
    case (n6901)
      4'b1000: n6904 = n6897;
      4'b0100: n6904 = n6891;
      4'b0010: n6904 = n6853;
      4'b0001: n6904 = n6853;
      default: n6904 = n6853;
    endcase
  // upstream/rtl/mapper_ctrl:424
  always @*
    case (n6901)
      4'b1000: n6905 = n6529;
      4'b0100: n6905 = n6529;
      4'b0010: n6905 = n6885;
      4'b0001: n6905 = n6529;
      default: n6905 = n6529;
    endcase
  // upstream/rtl/mapper_ctrl:423
  assign n6906 = n6872 ? n6902 : n6851;
  // upstream/rtl/mapper_ctrl:423
  assign n6907 = n6872 ? n6903 : n6852;
  // upstream/rtl/mapper_ctrl:423
  assign n6908 = n6872 ? n6904 : n6853;
  // upstream/rtl/mapper_ctrl:423
  assign n6909 = n6872 ? n6905 : n6529;
  // upstream/rtl/mapper_ctrl:392
  assign n6910 = n6797 ? d_in : n6906;
  // upstream/rtl/mapper_ctrl:392
  assign n6912 = n6797 ? 8'b00000001 : n6907;
  // upstream/rtl/mapper_ctrl:392
  assign n6913 = n6797 ? n6804 : n6908;
  // upstream/rtl/mapper_ctrl:392
  assign n6914 = n6797 ? n6523 : n6854;
  // upstream/rtl/mapper_ctrl:392
  assign n6915 = n6797 ? n6525 : n6855;
  // upstream/rtl/mapper_ctrl:392
  assign n6916 = n6797 ? n6527 : n6856;
  // upstream/rtl/mapper_ctrl:392
  assign n6917 = n6797 ? n6529 : n6909;
  // upstream/rtl/mapper_ctrl:392
  assign n6918 = n6797 ? n6596 : n6820;
  // upstream/rtl/mapper_ctrl:392
  assign n6920 = n6797 ? 1'b1 : mapper_4pak;
  // upstream/rtl/mapper_ctrl:392
  assign n6921 = n6797 ? d_in : pak4_reg0;
  // upstream/rtl/mapper_ctrl:392
  assign n6923 = n6797 ? 8'b00000000 : pak4_reg2;
  // upstream/rtl/mapper_ctrl:377
  assign n6924 = n6753 ? n6781 : n6910;
  // upstream/rtl/mapper_ctrl:377
  assign n6925 = n6753 ? n6782 : n6912;
  // upstream/rtl/mapper_ctrl:377
  assign n6926 = n6753 ? n6783 : n6913;
  // upstream/rtl/mapper_ctrl:377
  assign n6927 = n6762 & n6753;
  // upstream/rtl/mapper_ctrl:377
  assign n6928 = n6753 ? n6523 : n6914;
  // upstream/rtl/mapper_ctrl:377
  assign n6929 = n6753 ? n6525 : n6915;
  // upstream/rtl/mapper_ctrl:377
  assign n6930 = n6753 ? n6527 : n6916;
  // upstream/rtl/mapper_ctrl:377
  assign n6931 = n6753 ? n6529 : n6917;
  // upstream/rtl/mapper_ctrl:377
  assign n6932 = n6753 ? n6596 : n6918;
  // upstream/rtl/mapper_ctrl:377
  assign n6933 = n6753 ? mapper_4pak : n6920;
  // upstream/rtl/mapper_ctrl:377
  assign n6934 = n6753 ? pak4_reg0 : n6921;
  // upstream/rtl/mapper_ctrl:377
  assign n6935 = n6753 ? pak4_reg2 : n6923;
  // upstream/rtl/mapper_ctrl:356
  assign n6936 = mapper_4pak ? n6743 : n6924;
  // upstream/rtl/mapper_ctrl:356
  assign n6937 = mapper_4pak ? n6749 : n6925;
  // upstream/rtl/mapper_ctrl:356
  assign n6938 = mapper_4pak ? n6750 : n6926;
  // upstream/rtl/mapper_ctrl:356
  assign n6939 = mapper_4pak ? n6505 : n6784;
  // upstream/rtl/mapper_ctrl:356
  assign n6940 = mapper_4pak ? n6523 : n6928;
  // upstream/rtl/mapper_ctrl:356
  assign n6941 = mapper_4pak ? n6525 : n6929;
  // upstream/rtl/mapper_ctrl:356
  assign n6942 = mapper_4pak ? n6527 : n6930;
  // upstream/rtl/mapper_ctrl:356
  assign n6943 = mapper_4pak ? n6529 : n6931;
  // upstream/rtl/mapper_ctrl:356
  assign n6944 = mapper_4pak ? n6596 : n6932;
  // upstream/rtl/mapper_ctrl:356
  assign n6945 = mapper_4pak ? mapper_4pak : n6933;
  // upstream/rtl/mapper_ctrl:356
  assign n6946 = mapper_4pak ? n6746 : n6934;
  // upstream/rtl/mapper_ctrl:356
  assign n6947 = mapper_4pak ? n6752 : n6935;
  // upstream/rtl/mapper_ctrl:354
  assign n6948 = n6716 ? n6501 : n6936;
  // upstream/rtl/mapper_ctrl:354
  assign n6949 = n6716 ? n6602 : n6937;
  // upstream/rtl/mapper_ctrl:354
  assign n6950 = n6716 ? n6604 : n6938;
  // upstream/rtl/mapper_ctrl:354
  assign n6951 = n6716 ? n6505 : n6939;
  // upstream/rtl/mapper_ctrl:354
  assign n6952 = n6716 ? n6523 : n6940;
  // upstream/rtl/mapper_ctrl:354
  assign n6953 = n6716 ? n6525 : n6941;
  // upstream/rtl/mapper_ctrl:354
  assign n6954 = n6716 ? n6527 : n6942;
  // upstream/rtl/mapper_ctrl:354
  assign n6955 = n6716 ? n6529 : n6943;
  // upstream/rtl/mapper_ctrl:354
  assign n6956 = n6716 ? n6596 : n6944;
  // upstream/rtl/mapper_ctrl:354
  assign n6957 = n6716 ? mapper_4pak : n6945;
  // upstream/rtl/mapper_ctrl:354
  assign n6958 = n6716 ? pak4_reg0 : n6946;
  // upstream/rtl/mapper_ctrl:354
  assign n6959 = n6716 ? pak4_reg2 : n6947;
  // upstream/rtl/mapper_ctrl:340
  assign n6960 = mapper_eeprom ? n6707 : n6948;
  // upstream/rtl/mapper_ctrl:340
  assign n6961 = mapper_eeprom ? n6708 : n6949;
  // upstream/rtl/mapper_ctrl:340
  assign n6962 = mapper_eeprom ? n6709 : n6950;
  // upstream/rtl/mapper_ctrl:340
  assign n6963 = mapper_eeprom ? n6505 : n6951;
  // upstream/rtl/mapper_ctrl:340
  assign n6964 = mapper_eeprom ? n6523 : n6952;
  // upstream/rtl/mapper_ctrl:340
  assign n6965 = mapper_eeprom ? n6525 : n6953;
  // upstream/rtl/mapper_ctrl:340
  assign n6966 = mapper_eeprom ? n6527 : n6954;
  // upstream/rtl/mapper_ctrl:340
  assign n6967 = mapper_eeprom ? n6529 : n6955;
  // upstream/rtl/mapper_ctrl:340
  assign n6968 = mapper_eeprom ? n6596 : n6956;
  // upstream/rtl/mapper_ctrl:340
  assign n6969 = mapper_eeprom ? mapper_4pak : n6957;
  // upstream/rtl/mapper_ctrl:340
  assign n6970 = mapper_eeprom ? pak4_reg0 : n6958;
  // upstream/rtl/mapper_ctrl:340
  assign n6971 = mapper_eeprom ? pak4_reg2 : n6959;
  // upstream/rtl/mapper_ctrl:340
  assign n6973 = mapper_eeprom ? n6711 : 1'b0;
  // upstream/rtl/mapper_ctrl:305
  assign n6974 = n6611 ? n6501 : n6960;
  // upstream/rtl/mapper_ctrl:305
  assign n6975 = n6611 ? n6602 : n6961;
  // upstream/rtl/mapper_ctrl:305
  assign n6976 = n6611 ? n6604 : n6962;
  // upstream/rtl/mapper_ctrl:305
  assign n6977 = n6611 ? n6505 : n6963;
  // upstream/rtl/mapper_ctrl:305
  assign n6978 = n6616 & n6611;
  // upstream/rtl/mapper_ctrl:305
  assign n6979 = n6616 & n6611;
  // upstream/rtl/mapper_ctrl:305
  assign n6980 = n6616 & n6611;
  // upstream/rtl/mapper_ctrl:305
  assign n6981 = n6616 & n6611;
  // upstream/rtl/mapper_ctrl:305
  assign n6982 = n6616 & n6611;
  // upstream/rtl/mapper_ctrl:305
  assign n6983 = n6616 & n6611;
  // upstream/rtl/mapper_ctrl:305
  assign n6984 = n6616 & n6611;
  // upstream/rtl/mapper_ctrl:305
  assign n6985 = n6616 & n6611;
  // upstream/rtl/mapper_ctrl:305
  assign n6986 = n6611 ? n6523 : n6964;
  // upstream/rtl/mapper_ctrl:305
  assign n6987 = n6611 ? n6525 : n6965;
  // upstream/rtl/mapper_ctrl:305
  assign n6988 = n6611 ? n6527 : n6966;
  // upstream/rtl/mapper_ctrl:305
  assign n6989 = n6611 ? n6529 : n6967;
  // upstream/rtl/mapper_ctrl:305
  assign n6990 = n6611 ? n6596 : n6968;
  // upstream/rtl/mapper_ctrl:305
  assign n6991 = n6611 ? mapper_4pak : n6969;
  // upstream/rtl/mapper_ctrl:305
  assign n6992 = n6611 ? pak4_reg0 : n6970;
  // upstream/rtl/mapper_ctrl:305
  assign n6993 = n6611 ? pak4_reg2 : n6971;
  // upstream/rtl/mapper_ctrl:305
  assign n6995 = n6611 ? 1'b0 : n6973;
  // upstream/rtl/mapper_ctrl:163
  assign n6996 = mapper_set ? n6433 : n6974;
  // upstream/rtl/mapper_ctrl:163
  assign n6997 = mapper_set ? n6434 : n6975;
  // upstream/rtl/mapper_ctrl:163
  assign n6998 = mapper_set ? n6435 : n6976;
  // upstream/rtl/mapper_ctrl:163
  assign n6999 = mapper_set ? n6436 : n6977;
  // upstream/rtl/mapper_ctrl:163
  assign n7000 = mapper_set ? n6437 : n6670;
  // upstream/rtl/mapper_ctrl:163
  assign n7001 = mapper_set ? n6438 : n6671;
  // upstream/rtl/mapper_ctrl:163
  assign n7002 = mapper_set ? n6439 : n6672;
  // upstream/rtl/mapper_ctrl:163
  assign n7003 = mapper_set ? n6440 : n6673;
  // upstream/rtl/mapper_ctrl:163
  assign n7004 = mapper_set ? n6441 : n6674;
  // upstream/rtl/mapper_ctrl:163
  assign n7005 = mapper_set ? n6442 : n6675;
  // upstream/rtl/mapper_ctrl:163
  assign n7006 = mapper_set ? n6443 : n6676;
  // upstream/rtl/mapper_ctrl:163
  assign n7007 = mapper_set ? n6444 : n6677;
  // upstream/rtl/mapper_ctrl:163
  assign n7008 = mapper_set ? n6446 : n6986;
  // upstream/rtl/mapper_ctrl:163
  assign n7009 = mapper_set ? n6448 : n6987;
  // upstream/rtl/mapper_ctrl:163
  assign n7010 = mapper_set ? n6450 : n6988;
  // upstream/rtl/mapper_ctrl:163
  assign n7011 = mapper_set ? n6452 : n6989;
  // upstream/rtl/mapper_ctrl:163
  assign n7012 = mapper_set ? n6454 : n6606;
  // upstream/rtl/mapper_ctrl:163
  assign n7013 = mapper_set ? n6456 : n6990;
  // upstream/rtl/mapper_ctrl:163
  assign n7014 = mapper_set ? n6458 : n6597;
  // upstream/rtl/mapper_ctrl:163
  assign n7015 = mapper_set ? n6460 : n6991;
  // upstream/rtl/mapper_ctrl:163
  assign n7016 = mapper_set ? n6461 : n6992;
  // upstream/rtl/mapper_ctrl:163
  assign n7017 = mapper_set ? n6462 : n6993;
  // upstream/rtl/mapper_ctrl:163
  assign n7018 = mapper_set ? n6463 : n6598;
  // upstream/rtl/mapper_ctrl:163
  assign n7020 = mapper_set ? 1'b0 : n6995;
  // upstream/rtl/mapper_ctrl:163
  assign n7022 = mapper_set ? last_read_addr : n6609;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7106 <= 8'b00000000;
    else
      n7106 <= n6996;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7107 <= 8'b00000001;
    else
      n7107 <= n6997;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7108 <= 8'b00000010;
    else
      n7108 <= n6998;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7109 <= 8'b00000011;
    else
      n7109 <= n6999;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7110 <= 6'b000010;
    else
      n7110 <= n7000;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7111 <= 6'b000011;
    else
      n7111 <= n7001;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7112 <= 6'b000100;
    else
      n7112 <= n7002;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7113 <= 6'b000101;
    else
      n7113 <= n7003;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7114 <= 1'b0;
    else
      n7114 <= n7004;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7115 <= 1'b0;
    else
      n7115 <= n7005;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7116 <= 1'b0;
    else
      n7116 <= n7006;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7117 <= 1'b0;
    else
      n7117 <= n7007;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7118 <= 1'b0;
    else
      n7118 <= n7008;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7119 <= 1'b0;
    else
      n7119 <= n7009;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7120 <= 1'b0;
    else
      n7120 <= n7010;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7121 <= 1'b0;
    else
      n7121 <= n7011;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7122 <= 1'b0;
    else
      n7122 <= n7012;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7123 <= 1'b0;
    else
      n7123 <= n7013;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7124 <= 1'b0;
    else
      n7124 <= n7014;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7125 <= 1'b0;
    else
      n7125 <= n7015;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7126 <= 8'b00000000;
    else
      n7126 <= n7016;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7127 <= 8'b00000000;
    else
      n7127 <= n7017;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7128 <= 8'b00000000;
    else
      n7128 <= n7018;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7129 <= 1'b0;
    else
      n7129 <= mapper_wonderkid;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7130 <= 1'b0;
    else
      n7130 <= reset_n;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys or posedge n6369)
    if (n6369)
      n7131 <= 1'b0;
    else
      n7131 <= bootloader_n;
  // upstream/rtl/mapper_ctrl:92
  assign n7132 = ~n6369;
  // upstream/rtl/mapper_ctrl:152
  assign n7133 = n7132 ? n7020 : eeprom_soft_reset;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys)
    n7134 <= n7133;
  initial
    n7134 = 1'b0;
  // upstream/rtl/mapper_ctrl:93
  assign n7135 = ~n6369;
  // upstream/rtl/mapper_ctrl:152
  assign n7136 = n7135 ? n7022 : last_read_addr;
  // upstream/rtl/mapper_ctrl:152
  always @(posedge clk_sys)
    n7137 <= n7136;
endmodule
