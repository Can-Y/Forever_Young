// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module vdp_main_Bbehavioral_7
  (input  clk_sys,
   input  ce_vdp,
   input  ce_pix,
   input  ce_sp,
   input  ggres,
   input  sp64,
   input  legacy_ext_nt,
   output [13:0] vram_a,
   input  [7:0] vram_d,
   output [4:0] cram_a,
   input  [11:0] cram_d,
   input  [8:0] x,
   input  [8:0] y,
   output [11:0] color,
   input  palettemode,
   output y1,
   input  display_on,
   input  mask_column0,
   input  black_column,
   input  mode_m1_raw,
   input  mode_m2_raw,
   input  mode_m3_raw,
   input  smode_m1,
   input  smode_m3,
   input  smode_m4,
   input  ysj_quirk,
   input  [3:0] overscan,
   input  [3:0] text_fg_color,
   input  [3:0] bg_address,
   input  [2:0] m2mg_address,
   input  [7:0] m2ct_address,
   input  [7:0] bg_scroll_x,
   input  [7:0] bg_scroll_y,
   input  disable_hscroll,
   input  disable_vscroll,
   input  [6:0] spr_address,
   input  [2:0] spr_high_bits,
   input  spr_shift,
   input  spr_tall,
   input  spr_wide,
   output spr_collide,
   output spr_overflow,
   input  ss_regs_set);
  wire [7:0] bg_y;
  wire [13:0] bg_vram_a;
  wire [4:0] bg_color;
  wire bg_priority;
  wire [3:0] out_color;
  wire [13:0] spr_vram_a;
  wire [3:0] spr_color;
  wire text_mode;
  wire line_reset;
  wire n8853;
  wire n8854;
  wire n8855;
  wire n8856;
  wire n8857;
  wire n8858;
  wire n8859;
  wire n8864;
  wire [8:0] n8866;
  wire n8868;
  wire n8869;
  wire [8:0] n8871;
  wire [8:0] n8872;
  wire n8873;
  wire n8874;
  wire n8875;
  wire n8877;
  wire [8:0] n8879;
  wire [8:0] n8880;
  wire n8881;
  wire [7:0] n8882;
  wire [7:0] n8883;
  wire [7:0] n8884;
  wire n8889;
  wire n8890;
  wire n8892;
  wire \vdp_spr_inst.collide ;
  wire \vdp_spr_inst.overflow ;
  wire n8905;
  wire n8907;
  wire n8908;
  wire n8909;
  wire n8910;
  wire n8912;
  wire n8913;
  wire n8915;
  wire n8916;
  wire n8917;
  wire n8918;
  wire n8919;
  wire n8920;
  wire n8922;
  wire n8923;
  wire n8925;
  wire n8926;
  wire n8927;
  wire n8928;
  wire n8930;
  wire n8931;
  wire n8932;
  wire n8933;
  wire n8935;
  wire n8937;
  wire n8938;
  wire n8939;
  wire n8940;
  wire n8942;
  wire n8944;
  wire n8945;
  wire n8946;
  wire n8947;
  wire n8948;
  wire n8950;
  wire n8951;
  wire n8952;
  wire n8954;
  wire n8955;
  wire n8956;
  wire n8957;
  wire n8958;
  wire n8960;
  wire n8961;
  wire n8962;
  wire n8963;
  wire n8964;
  wire n8965;
  wire n8967;
  wire n8968;
  wire n8969;
  wire [3:0] n8970;
  wire n8972;
  wire n8973;
  wire n8974;
  wire n8975;
  wire n8976;
  wire n8977;
  wire [4:0] n8979;
  wire n8980;
  wire n8981;
  wire n8982;
  wire n8983;
  wire n8984;
  wire [4:0] n8986;
  wire [3:0] n8987;
  wire n8989;
  wire [3:0] n8990;
  wire [3:0] n8991;
  wire [4:0] n8992;
  wire [3:0] n8993;
  wire [4:0] n8994;
  wire n8997;
  wire [3:0] n8998;
  wire [4:0] n9000;
  wire [4:0] n9001;
  wire n9003;
  wire [3:0] n9004;
  wire [4:0] n9008;
  wire [4:0] n9009;
  wire n9011;
  wire n9013;
  wire n9018;
  wire n9020;
  wire n9021;
  wire [13:0] n9022;
  wire n9024;
  wire n9026;
  wire n9027;
  wire n9029;
  wire n9030;
  wire [11:0] n9031;
  wire [11:0] n9032;
  wire n9035;
  wire n9037;
  wire n9038;
  wire [11:0] n9039;
  wire n9042;
  wire n9043;
  wire n9044;
  wire [11:0] n9045;
  wire n9048;
  wire n9049;
  wire n9050;
  wire [11:0] n9051;
  wire n9054;
  wire n9055;
  wire n9056;
  wire [11:0] n9057;
  wire n9060;
  wire n9061;
  wire n9062;
  wire [11:0] n9063;
  wire n9066;
  wire n9067;
  wire n9068;
  wire [11:0] n9069;
  wire n9072;
  wire n9073;
  wire n9074;
  wire [11:0] n9075;
  wire n9078;
  wire n9079;
  wire n9080;
  wire [11:0] n9081;
  wire n9084;
  wire n9085;
  wire n9086;
  wire [11:0] n9087;
  wire n9090;
  wire n9091;
  wire n9092;
  wire [11:0] n9093;
  wire n9096;
  wire n9097;
  wire n9098;
  wire [11:0] n9099;
  wire n9102;
  wire n9103;
  wire n9104;
  wire [11:0] n9105;
  wire n9108;
  wire n9109;
  wire n9110;
  wire [11:0] n9111;
  wire n9114;
  wire n9115;
  wire n9116;
  wire [11:0] n9117;
  wire n9120;
  wire n9121;
  wire [11:0] n9122;
  wire n9125;
  wire n9126;
  wire [11:0] n9127;
  wire n9130;
  wire n9131;
  wire [11:0] n9132;
  wire n9135;
  wire n9136;
  wire [11:0] n9137;
  wire n9140;
  wire n9141;
  wire [11:0] n9142;
  wire n9145;
  wire n9146;
  wire [11:0] n9147;
  wire n9150;
  wire n9151;
  wire [11:0] n9152;
  wire n9155;
  wire n9156;
  wire [11:0] n9157;
  wire n9160;
  wire n9161;
  wire [11:0] n9162;
  wire n9165;
  wire n9166;
  wire [11:0] n9167;
  wire n9170;
  wire n9171;
  wire [11:0] n9172;
  wire n9175;
  wire n9176;
  wire [11:0] n9177;
  wire n9180;
  wire n9181;
  wire [11:0] n9182;
  assign vram_a = n9022; //(module output)
  assign cram_a = n9009; //(module output)
  assign color = n9031; //(module output)
  assign y1 = n9011; //(module output)
  assign spr_collide = \vdp_spr_inst.collide ; //(module output)
  assign spr_overflow = \vdp_spr_inst.overflow ; //(module output)
  // upstream/rtl/vdp_main:64
  assign bg_y = n8884; // (signal)
  // upstream/rtl/vdp_main:68
  assign out_color = n9004; // (signal)
  // upstream/rtl/vdp_main:71
  assign text_mode = n8859; // (signal)
  // upstream/rtl/vdp_main:73
  assign line_reset = n8890; // (signal)
  // upstream/rtl/vdp_main:78
  assign n8853 = ~smode_m4;
  // upstream/rtl/vdp_main:78
  assign n8854 = mode_m1_raw & n8853;
  // upstream/rtl/vdp_main:78
  assign n8855 = ~mode_m2_raw;
  // upstream/rtl/vdp_main:78
  assign n8856 = n8855 & n8854;
  // upstream/rtl/vdp_main:78
  assign n8857 = ~mode_m3_raw;
  // upstream/rtl/vdp_main:78
  assign n8858 = n8857 & n8856;
  // upstream/rtl/vdp_main:78
  assign n8859 = n8858 ? 1'b1 : 1'b0;
  // upstream/rtl/vdp_main:83
  assign n8864 = ~disable_vscroll;
  // upstream/rtl/vdp_main:83
  assign n8866 = x + 9'b000010000;
  // upstream/rtl/vdp_main:83
  assign n8868 = $unsigned(n8866) < $unsigned(9'b011001000);
  // upstream/rtl/vdp_main:83
  assign n8869 = n8864 | n8868;
  // upstream/rtl/vdp_main:84
  assign n8871 = {1'b0, bg_scroll_y};
  // upstream/rtl/vdp_main:84
  assign n8872 = y + n8871;
  // upstream/rtl/vdp_main:85
  assign n8873 = ~smode_m1;
  // upstream/rtl/vdp_main:85
  assign n8874 = ~smode_m3;
  // upstream/rtl/vdp_main:85
  assign n8875 = n8874 & n8873;
  // upstream/rtl/vdp_main:86
  assign n8877 = $unsigned(n8872) >= $unsigned(9'b011100000);
  // upstream/rtl/vdp_main:86
  assign n8879 = n8872 - 9'b011100000;
  // upstream/rtl/vdp_main:85
  assign n8880 = n8881 ? n8879 : n8872;
  // upstream/rtl/vdp_main:85
  assign n8881 = n8877 & n8875;
  // upstream/rtl/vdp_main:91
  assign n8882 = n8880[7:0]; // extract
  // upstream/rtl/vdp_main:93
  assign n8883 = y[7:0]; // extract
  // upstream/rtl/vdp_main:83
  assign n8884 = n8869 ? n8882 : n8883;
  // upstream/rtl/vdp_main:98
  assign n8889 = x == 9'b111101000;
  // upstream/rtl/vdp_main:98
  assign n8890 = n8889 ? 1'b1 : 1'b0;
  // upstream/rtl/vdp_main:100
  vdp_background_Brtl vdp_bg_inst (
    .clk_sys(clk_sys),
    .ce_pix(ce_pix),
    .reset(n8892),
    .screen_x(x),
    .table_address(bg_address),
    .pt_address(m2mg_address),
    .ct_address(m2ct_address),
    .scroll_x_latched(bg_scroll_x),
    .disable_hscroll(disable_hscroll),
    .mode_m1_raw(mode_m1_raw),
    .mode_m2_raw(mode_m2_raw),
    .mode_m3_raw(mode_m3_raw),
    .smode_m1(smode_m1),
    .smode_m3(smode_m3),
    .smode_m4(smode_m4),
    .ysj_quirk(ysj_quirk),
    .legacy_ext_nt(legacy_ext_nt),
    .y(bg_y),
    .screen_y(y),
    .text_fg_color(text_fg_color),
    .overscan(overscan),
    .ss_restore(ss_regs_set),
    .vram_d(vram_d),
    .vram_a(bg_vram_a),
    .color(bg_color),
    .bg_priority(bg_priority));
  // upstream/rtl/vdp_main:107
  assign n8892 = line_reset | ss_regs_set;
  // upstream/rtl/vdp_main:130
  vdp_sprites_Bbehavioral_7 vdp_spr_inst (
    .clk_sys(clk_sys),
    .ce_vdp(ce_vdp),
    .ce_pix(ce_pix),
    .ce_sp(ce_sp),
    .sp64(sp64),
    .table_address(spr_address),
    .char_high_bits(spr_high_bits),
    .tall(spr_tall),
    .wide(spr_wide),
    .shift(spr_shift),
    .smode_m1(smode_m1),
    .smode_m3(smode_m3),
    .smode_m4(smode_m4),
    .vram_d(vram_d),
    .x(x),
    .y(y),
    .ss_regs_set(ss_regs_set),
    .vram_a(spr_vram_a),
    .collide(\vdp_spr_inst.collide ),
    .overflow(\vdp_spr_inst.overflow ),
    .color(spr_color));
  // upstream/rtl/vdp_main:162
  assign n8905 = $unsigned(x) > $unsigned(9'b000110000);
  // upstream/rtl/vdp_main:162
  assign n8907 = $unsigned(x) <= $unsigned(9'b011010000);
  // upstream/rtl/vdp_main:162
  assign n8908 = n8907 & n8905;
  // upstream/rtl/vdp_main:163
  assign n8909 = ~ggres;
  // upstream/rtl/vdp_main:163
  assign n8910 = n8909 & text_mode;
  // upstream/rtl/vdp_main:163
  assign n8912 = $unsigned(x) > $unsigned(9'b000000111);
  // upstream/rtl/vdp_main:163
  assign n8913 = n8912 & n8910;
  // upstream/rtl/vdp_main:163
  assign n8915 = $unsigned(x) < $unsigned(9'b011111000);
  // upstream/rtl/vdp_main:163
  assign n8916 = n8915 & n8913;
  // upstream/rtl/vdp_main:162
  assign n8917 = n8908 | n8916;
  // upstream/rtl/vdp_main:164
  assign n8918 = ~text_mode;
  // upstream/rtl/vdp_main:164
  assign n8919 = ~ggres;
  // upstream/rtl/vdp_main:164
  assign n8920 = n8919 & n8918;
  // upstream/rtl/vdp_main:164
  assign n8922 = $unsigned(x) <= $unsigned(9'b100000000);
  // upstream/rtl/vdp_main:164
  assign n8923 = n8922 & n8920;
  // upstream/rtl/vdp_main:164
  assign n8925 = $unsigned(x) > $unsigned(9'b000000000);
  // upstream/rtl/vdp_main:164
  assign n8926 = n8925 & n8923;
  // upstream/rtl/vdp_main:163
  assign n8927 = n8917 | n8926;
  // upstream/rtl/vdp_main:165
  assign n8928 = ~mask_column0;
  // upstream/rtl/vdp_main:165
  assign n8930 = $unsigned(x) >= $unsigned(9'b000001001);
  // upstream/rtl/vdp_main:165
  assign n8931 = n8928 | n8930;
  // upstream/rtl/vdp_main:164
  assign n8932 = n8931 & n8927;
  // upstream/rtl/vdp_main:165
  assign n8933 = display_on & n8932;
  // upstream/rtl/vdp_main:166
  assign n8935 = $unsigned(y) >= $unsigned(9'b000011000);
  // upstream/rtl/vdp_main:166
  assign n8937 = $unsigned(y) < $unsigned(9'b010101000);
  // upstream/rtl/vdp_main:166
  assign n8938 = n8937 & n8935;
  // upstream/rtl/vdp_main:166
  assign n8939 = ~smode_m1;
  // upstream/rtl/vdp_main:166
  assign n8940 = n8939 & n8938;
  // upstream/rtl/vdp_main:167
  assign n8942 = $unsigned(y) >= $unsigned(9'b000101000);
  // upstream/rtl/vdp_main:167
  assign n8944 = $unsigned(y) < $unsigned(9'b010111000);
  // upstream/rtl/vdp_main:167
  assign n8945 = n8944 & n8942;
  // upstream/rtl/vdp_main:167
  assign n8946 = smode_m1 & n8945;
  // upstream/rtl/vdp_main:167
  assign n8947 = n8940 | n8946;
  // upstream/rtl/vdp_main:168
  assign n8948 = ~ggres;
  // upstream/rtl/vdp_main:168
  assign n8950 = $unsigned(y) < $unsigned(9'b011000000);
  // upstream/rtl/vdp_main:168
  assign n8951 = n8950 & n8948;
  // upstream/rtl/vdp_main:168
  assign n8952 = n8947 | n8951;
  // upstream/rtl/vdp_main:169
  assign n8954 = $unsigned(y) < $unsigned(9'b011100000);
  // upstream/rtl/vdp_main:169
  assign n8955 = n8954 & smode_m1;
  // upstream/rtl/vdp_main:169
  assign n8956 = ~ggres;
  // upstream/rtl/vdp_main:169
  assign n8957 = n8956 & n8955;
  // upstream/rtl/vdp_main:169
  assign n8958 = n8952 | n8957;
  // upstream/rtl/vdp_main:170
  assign n8960 = $unsigned(y) < $unsigned(9'b011110000);
  // upstream/rtl/vdp_main:170
  assign n8961 = n8960 & smode_m3;
  // upstream/rtl/vdp_main:170
  assign n8962 = ~ggres;
  // upstream/rtl/vdp_main:170
  assign n8963 = n8962 & n8961;
  // upstream/rtl/vdp_main:170
  assign n8964 = n8958 | n8963;
  // upstream/rtl/vdp_main:172
  assign n8965 = ~text_mode;
  // upstream/rtl/vdp_main:172
  assign n8967 = spr_color == 4'b0000;
  // upstream/rtl/vdp_main:172
  assign n8968 = ~n8967;
  // upstream/rtl/vdp_main:172
  assign n8969 = n8968 & n8965;
  // upstream/rtl/vdp_main:173
  assign n8970 = bg_color[3:0]; // extract
  // upstream/rtl/vdp_main:173
  assign n8972 = n8970 == 4'b0000;
  // upstream/rtl/vdp_main:173
  assign n8973 = ~n8972;
  // upstream/rtl/vdp_main:174
  assign n8974 = ~n8969;
  // upstream/rtl/vdp_main:174
  assign n8975 = ~n8973;
  // upstream/rtl/vdp_main:174
  assign n8976 = n8975 & n8974;
  // upstream/rtl/vdp_main:176
  assign n8977 = bg_color[4]; // extract
  // upstream/rtl/vdp_main:176
  assign n8979 = {n8977, 4'b0000};
  // upstream/rtl/vdp_main:178
  assign n8980 = ~bg_priority;
  // upstream/rtl/vdp_main:178
  assign n8981 = n8969 & n8980;
  // upstream/rtl/vdp_main:178
  assign n8982 = ~n8973;
  // upstream/rtl/vdp_main:178
  assign n8983 = n8982 & bg_priority;
  // upstream/rtl/vdp_main:178
  assign n8984 = n8981 | n8983;
  // upstream/rtl/vdp_main:180
  assign n8986 = {1'b1, spr_color};
  // upstream/rtl/vdp_main:183
  assign n8987 = bg_color[3:0]; // extract
  // upstream/rtl/vdp_main:183
  assign n8989 = n8987 == 4'b0000;
  // upstream/rtl/vdp_main:186
  assign n8990 = bg_color[3:0]; // extract
  // upstream/rtl/vdp_main:183
  assign n8991 = n8989 ? overscan : n8990;
  // upstream/rtl/vdp_main:178
  assign n8992 = n8984 ? n8986 : bg_color;
  // upstream/rtl/vdp_main:178
  assign n8993 = n8984 ? spr_color : n8991;
  // upstream/rtl/vdp_main:174
  assign n8994 = n8976 ? n8979 : n8992;
  // upstream/rtl/vdp_main:174
  assign n8997 = n8976 ? 1'b0 : 1'b1;
  // upstream/rtl/vdp_main:174
  assign n8998 = n8976 ? overscan : n8993;
  // upstream/rtl/vdp_main:190
  assign n9000 = {1'b1, overscan};
  // upstream/rtl/vdp_main:166
  assign n9001 = n8964 ? n8994 : n9000;
  // upstream/rtl/vdp_main:166
  assign n9003 = n8964 ? n8997 : 1'b1;
  // upstream/rtl/vdp_main:162
  assign n9004 = n9013 ? n8998 : overscan;
  // upstream/rtl/vdp_main:194
  assign n9008 = {1'b1, overscan};
  // upstream/rtl/vdp_main:162
  assign n9009 = n8933 ? n9001 : n9008;
  // upstream/rtl/vdp_main:162
  assign n9011 = n8933 ? n9003 : 1'b1;
  // upstream/rtl/vdp_main:162
  assign n9013 = n8964 & n8933;
  // upstream/rtl/vdp_main:199
  assign n9018 = $unsigned(x) >= $unsigned(9'b100000000);
  // upstream/rtl/vdp_main:199
  assign n9020 = $unsigned(x) < $unsigned(9'b111110000);
  // upstream/rtl/vdp_main:199
  assign n9021 = n9020 & n9018;
  // upstream/rtl/vdp_main:199
  assign n9022 = n9021 ? spr_vram_a : bg_vram_a;
  // upstream/rtl/vdp_main:200
  assign n9024 = mask_column0 & black_column;
  // upstream/rtl/vdp_main:200
  assign n9026 = $unsigned(x) > $unsigned(9'b000000000);
  // upstream/rtl/vdp_main:200
  assign n9027 = n9026 & n9024;
  // upstream/rtl/vdp_main:200
  assign n9029 = $unsigned(x) < $unsigned(9'b000001001);
  // upstream/rtl/vdp_main:200
  assign n9030 = n9029 & n9027;
  // upstream/rtl/vdp_main:200
  assign n9031 = n9030 ? 12'b000000000000 : n9032;
  // upstream/rtl/vdp_main:200
  assign n9032 = smode_m4 ? cram_d : n9039;
  // upstream/rtl/vdp_main:203
  assign n9035 = out_color == 4'b0000;
  // upstream/rtl/vdp_main:203
  assign n9037 = out_color == 4'b0001;
  // upstream/rtl/vdp_main:203
  assign n9038 = n9035 | n9037;
  // upstream/rtl/vdp_main:201
  assign n9039 = n9038 ? 12'b000000000000 : n9045;
  // upstream/rtl/vdp_main:204
  assign n9042 = out_color == 4'b0010;
  // upstream/rtl/vdp_main:204
  assign n9043 = ~palettemode;
  // upstream/rtl/vdp_main:204
  assign n9044 = n9043 & n9042;
  // upstream/rtl/vdp_main:203
  assign n9045 = n9044 ? 12'b010010100010 : n9051;
  // upstream/rtl/vdp_main:205
  assign n9048 = out_color == 4'b0011;
  // upstream/rtl/vdp_main:205
  assign n9049 = ~palettemode;
  // upstream/rtl/vdp_main:205
  assign n9050 = n9049 & n9048;
  // upstream/rtl/vdp_main:204
  assign n9051 = n9050 ? 12'b011111100110 : n9057;
  // upstream/rtl/vdp_main:206
  assign n9054 = out_color == 4'b0100;
  // upstream/rtl/vdp_main:206
  assign n9055 = ~palettemode;
  // upstream/rtl/vdp_main:206
  assign n9056 = n9055 & n9054;
  // upstream/rtl/vdp_main:205
  assign n9057 = n9056 ? 12'b111101010101 : n9063;
  // upstream/rtl/vdp_main:207
  assign n9060 = out_color == 4'b0101;
  // upstream/rtl/vdp_main:207
  assign n9061 = ~palettemode;
  // upstream/rtl/vdp_main:207
  assign n9062 = n9061 & n9060;
  // upstream/rtl/vdp_main:206
  assign n9063 = n9062 ? 12'b111110001000 : n9069;
  // upstream/rtl/vdp_main:208
  assign n9066 = out_color == 4'b0110;
  // upstream/rtl/vdp_main:208
  assign n9067 = ~palettemode;
  // upstream/rtl/vdp_main:208
  assign n9068 = n9067 & n9066;
  // upstream/rtl/vdp_main:207
  assign n9069 = n9068 ? 12'b010101011101 : n9075;
  // upstream/rtl/vdp_main:209
  assign n9072 = out_color == 4'b0111;
  // upstream/rtl/vdp_main:209
  assign n9073 = ~palettemode;
  // upstream/rtl/vdp_main:209
  assign n9074 = n9073 & n9072;
  // upstream/rtl/vdp_main:208
  assign n9075 = n9074 ? 12'b111111110100 : n9081;
  // upstream/rtl/vdp_main:210
  assign n9078 = out_color == 4'b1000;
  // upstream/rtl/vdp_main:210
  assign n9079 = ~palettemode;
  // upstream/rtl/vdp_main:210
  assign n9080 = n9079 & n9078;
  // upstream/rtl/vdp_main:209
  assign n9081 = n9080 ? 12'b010101011111 : n9087;
  // upstream/rtl/vdp_main:211
  assign n9084 = out_color == 4'b1001;
  // upstream/rtl/vdp_main:211
  assign n9085 = ~palettemode;
  // upstream/rtl/vdp_main:211
  assign n9086 = n9085 & n9084;
  // upstream/rtl/vdp_main:210
  assign n9087 = n9086 ? 12'b100010001111 : n9093;
  // upstream/rtl/vdp_main:212
  assign n9090 = out_color == 4'b1010;
  // upstream/rtl/vdp_main:212
  assign n9091 = ~palettemode;
  // upstream/rtl/vdp_main:212
  assign n9092 = n9091 & n9090;
  // upstream/rtl/vdp_main:211
  assign n9093 = n9092 ? 12'b010111011101 : n9099;
  // upstream/rtl/vdp_main:213
  assign n9096 = out_color == 4'b1011;
  // upstream/rtl/vdp_main:213
  assign n9097 = ~palettemode;
  // upstream/rtl/vdp_main:213
  assign n9098 = n9097 & n9096;
  // upstream/rtl/vdp_main:212
  assign n9099 = n9098 ? 12'b100011011110 : n9105;
  // upstream/rtl/vdp_main:214
  assign n9102 = out_color == 4'b1100;
  // upstream/rtl/vdp_main:214
  assign n9103 = ~palettemode;
  // upstream/rtl/vdp_main:214
  assign n9104 = n9103 & n9102;
  // upstream/rtl/vdp_main:213
  assign n9105 = n9104 ? 12'b010010110010 : n9111;
  // upstream/rtl/vdp_main:215
  assign n9108 = out_color == 4'b1101;
  // upstream/rtl/vdp_main:215
  assign n9109 = ~palettemode;
  // upstream/rtl/vdp_main:215
  assign n9110 = n9109 & n9108;
  // upstream/rtl/vdp_main:214
  assign n9111 = n9110 ? 12'b101001101011 : n9117;
  // upstream/rtl/vdp_main:216
  assign n9114 = out_color == 4'b1110;
  // upstream/rtl/vdp_main:216
  assign n9115 = ~palettemode;
  // upstream/rtl/vdp_main:216
  assign n9116 = n9115 & n9114;
  // upstream/rtl/vdp_main:215
  assign n9117 = n9116 ? 12'b101110111011 : n9122;
  // upstream/rtl/vdp_main:218
  assign n9120 = out_color == 4'b0010;
  // upstream/rtl/vdp_main:218
  assign n9121 = palettemode & n9120;
  // upstream/rtl/vdp_main:216
  assign n9122 = n9121 ? 12'b010011000010 : n9127;
  // upstream/rtl/vdp_main:219
  assign n9125 = out_color == 4'b0011;
  // upstream/rtl/vdp_main:219
  assign n9126 = palettemode & n9125;
  // upstream/rtl/vdp_main:218
  assign n9127 = n9126 ? 12'b011111010101 : n9132;
  // upstream/rtl/vdp_main:220
  assign n9130 = out_color == 4'b0100;
  // upstream/rtl/vdp_main:220
  assign n9131 = palettemode & n9130;
  // upstream/rtl/vdp_main:219
  assign n9132 = n9131 ? 12'b111001010101 : n9137;
  // upstream/rtl/vdp_main:221
  assign n9135 = out_color == 4'b0101;
  // upstream/rtl/vdp_main:221
  assign n9136 = palettemode & n9135;
  // upstream/rtl/vdp_main:220
  assign n9137 = n9136 ? 12'b111101110111 : n9142;
  // upstream/rtl/vdp_main:222
  assign n9140 = out_color == 4'b0110;
  // upstream/rtl/vdp_main:222
  assign n9141 = palettemode & n9140;
  // upstream/rtl/vdp_main:221
  assign n9142 = n9141 ? 12'b010001011101 : n9147;
  // upstream/rtl/vdp_main:223
  assign n9145 = out_color == 4'b0111;
  // upstream/rtl/vdp_main:223
  assign n9146 = palettemode & n9145;
  // upstream/rtl/vdp_main:222
  assign n9147 = n9146 ? 12'b111111100100 : n9152;
  // upstream/rtl/vdp_main:224
  assign n9150 = out_color == 4'b1000;
  // upstream/rtl/vdp_main:224
  assign n9151 = palettemode & n9150;
  // upstream/rtl/vdp_main:223
  assign n9152 = n9151 ? 12'b010101011111 : n9157;
  // upstream/rtl/vdp_main:225
  assign n9155 = out_color == 4'b1001;
  // upstream/rtl/vdp_main:225
  assign n9156 = palettemode & n9155;
  // upstream/rtl/vdp_main:224
  assign n9157 = n9156 ? 12'b011101111111 : n9162;
  // upstream/rtl/vdp_main:226
  assign n9160 = out_color == 4'b1010;
  // upstream/rtl/vdp_main:226
  assign n9161 = palettemode & n9160;
  // upstream/rtl/vdp_main:225
  assign n9162 = n9161 ? 12'b010111001101 : n9167;
  // upstream/rtl/vdp_main:227
  assign n9165 = out_color == 4'b1011;
  // upstream/rtl/vdp_main:227
  assign n9166 = palettemode & n9165;
  // upstream/rtl/vdp_main:226
  assign n9167 = n9166 ? 12'b100011001110 : n9172;
  // upstream/rtl/vdp_main:228
  assign n9170 = out_color == 4'b1100;
  // upstream/rtl/vdp_main:228
  assign n9171 = palettemode & n9170;
  // upstream/rtl/vdp_main:227
  assign n9172 = n9171 ? 12'b001110110010 : n9177;
  // upstream/rtl/vdp_main:229
  assign n9175 = out_color == 4'b1101;
  // upstream/rtl/vdp_main:229
  assign n9176 = palettemode & n9175;
  // upstream/rtl/vdp_main:228
  assign n9177 = n9176 ? 12'b101101011100 : n9182;
  // upstream/rtl/vdp_main:230
  assign n9180 = out_color == 4'b1110;
  // upstream/rtl/vdp_main:230
  assign n9181 = palettemode & n9180;
  // upstream/rtl/vdp_main:229
  assign n9182 = n9181 ? 12'b110011001100 : 12'b111111111111;
endmodule
