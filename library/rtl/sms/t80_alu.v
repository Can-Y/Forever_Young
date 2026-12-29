// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module t80_alu_Brtl_0_0_1_2_3_4_5_6_7
  (input  arith16,
   input  z16,
   input  [15:0] wz,
   input  [1:0] xy_state,
   input  [3:0] alu_op,
   input  [5:0] ir,
   input  [1:0] iset,
   input  [7:0] busa,
   input  [7:0] busb,
   input  [7:0] f_in,
   output [7:0] q,
   output [7:0] f_out);
  wire usecarry;
  wire carry7_v;
  wire overflow_v;
  wire halfcarry_v;
  wire carry_v;
  wire [7:0] q_v;
  wire [7:0] bitmask;
  wire [2:0] n18826;
  wire n18829;
  wire n18832;
  wire n18835;
  wire n18838;
  wire n18841;
  wire n18844;
  wire n18847;
  wire [6:0] n18849;
  reg [7:0] n18850;
  wire n18851;
  wire n18852;
  wire n18853;
  wire n18854;
  wire [3:0] n18856;
  wire [3:0] n18857;
  wire n18858;
  wire n18859;
  wire n18860;
  wire n18861;
  wire n18862;
  wire [3:0] n18867;
  wire [3:0] n18868;
  wire [4:0] n18871;
  wire [5:0] n18872;
  wire [4:0] n18874;
  wire [5:0] n18876;
  wire [5:0] n18877;
  wire n18879;
  wire [3:0] n18880;
  wire [2:0] n18882;
  wire [2:0] n18883;
  wire n18884;
  wire [2:0] n18889;
  wire [2:0] n18890;
  wire [3:0] n18893;
  wire [4:0] n18894;
  wire [3:0] n18896;
  wire [4:0] n18898;
  wire [4:0] n18899;
  wire n18901;
  wire [2:0] n18902;
  wire n18904;
  wire n18905;
  wire n18906;
  wire n18911;
  wire n18912;
  wire [1:0] n18915;
  wire [2:0] n18916;
  wire [1:0] n18918;
  wire [2:0] n18920;
  wire [2:0] n18921;
  wire n18923;
  wire n18924;
  wire n18927;
  wire [2:0] n18935;
  wire n18937;
  wire n18939;
  wire n18940;
  wire n18942;
  wire n18943;
  wire n18945;
  wire n18947;
  wire n18948;
  wire n18950;
  wire n18951;
  wire [7:0] n18952;
  wire n18955;
  wire [7:0] n18956;
  wire n18959;
  wire [7:0] n18960;
  wire [3:0] n18962;
  reg n18963;
  reg n18964;
  wire n18965;
  reg n18966;
  reg n18967;
  reg [7:0] n18968;
  wire [2:0] n18969;
  wire n18971;
  wire n18972;
  wire n18973;
  wire n18974;
  wire n18975;
  wire n18976;
  wire n18977;
  wire n18979;
  wire n18981;
  wire n18982;
  wire n18984;
  wire n18985;
  wire [2:0] n18986;
  wire n18988;
  wire n18990;
  wire n18991;
  wire n18993;
  wire n18994;
  wire n18996;
  wire n18997;
  wire n18999;
  wire n19000;
  wire n19001;
  wire n19002;
  wire n19003;
  wire n19004;
  wire n19005;
  wire n19006;
  wire n19007;
  wire n19008;
  wire n19009;
  wire n19010;
  wire n19011;
  wire n19012;
  wire n19013;
  wire n19014;
  wire n19015;
  wire n19016;
  reg n19017;
  wire n19018;
  wire n19019;
  wire n19020;
  wire [1:0] n19021;
  wire n19022;
  wire [1:0] n19023;
  wire [1:0] n19024;
  wire n19026;
  wire n19028;
  wire n19029;
  wire n19031;
  wire n19032;
  wire n19034;
  wire n19035;
  wire n19037;
  wire n19038;
  wire n19040;
  wire n19041;
  wire n19043;
  wire n19044;
  wire n19046;
  wire n19047;
  wire n19048;
  wire n19051;
  wire n19052;
  wire [8:0] n19053;
  wire [3:0] n19054;
  wire n19056;
  wire n19057;
  wire n19058;
  wire [8:0] n19059;
  wire [3:0] n19060;
  wire n19062;
  wire n19065;
  wire [8:0] n19066;
  wire [8:0] n19068;
  wire n19069;
  wire [8:0] n19070;
  wire [8:0] n19071;
  wire [4:0] n19072;
  wire n19074;
  wire n19075;
  wire n19076;
  wire [8:0] n19078;
  wire [8:0] n19079;
  wire [8:0] n19080;
  wire [3:0] n19081;
  wire n19083;
  wire n19084;
  wire n19085;
  wire [8:0] n19086;
  wire [3:0] n19087;
  wire n19089;
  wire n19091;
  wire [8:0] n19092;
  wire [7:0] n19093;
  wire [7:0] n19095;
  wire n19096;
  wire [7:0] n19097;
  wire n19099;
  wire n19100;
  wire n19101;
  wire [8:0] n19102;
  wire [8:0] n19104;
  wire [8:0] n19105;
  wire [8:0] n19106;
  wire n19107;
  wire [8:0] n19108;
  wire n19109;
  wire n19110;
  wire n19111;
  wire n19112;
  wire n19113;
  wire [7:0] n19114;
  wire [7:0] n19115;
  wire n19117;
  wire n19120;
  wire n19121;
  wire n19122;
  wire n19123;
  wire n19124;
  wire n19125;
  wire n19126;
  wire n19127;
  wire n19128;
  wire n19129;
  wire n19130;
  wire n19131;
  wire n19132;
  wire n19133;
  wire n19134;
  wire n19135;
  wire n19136;
  wire n19137;
  wire n19139;
  wire [3:0] n19140;
  wire n19141;
  wire [3:0] n19142;
  wire [3:0] n19143;
  wire [3:0] n19144;
  wire [7:0] n19147;
  wire n19148;
  wire [7:0] n19149;
  wire n19150;
  wire [7:0] n19152;
  wire n19153;
  wire n19156;
  wire [7:0] n19157;
  wire n19158;
  wire [7:0] n19159;
  wire n19160;
  wire [7:0] n19161;
  wire n19162;
  wire n19163;
  wire [7:0] n19164;
  wire n19165;
  wire n19166;
  wire [7:0] n19167;
  wire n19168;
  wire n19169;
  wire [7:0] n19170;
  wire n19171;
  wire n19172;
  wire [7:0] n19173;
  wire n19174;
  wire n19175;
  wire [7:0] n19176;
  wire n19177;
  wire n19178;
  wire [7:0] n19179;
  wire n19180;
  wire n19181;
  wire n19182;
  wire n19184;
  wire n19186;
  wire n19187;
  wire [7:0] n19188;
  wire n19189;
  wire n19191;
  wire n19196;
  wire n19197;
  wire [2:0] n19200;
  wire n19202;
  wire n19204;
  wire n19205;
  wire n19206;
  wire n19207;
  wire n19208;
  wire n19209;
  wire n19210;
  wire n19211;
  wire n19213;
  wire [7:0] n19214;
  wire n19216;
  wire [7:0] n19217;
  wire [7:0] n19218;
  wire n19220;
  wire [2:0] n19221;
  wire [6:0] n19222;
  wire n19223;
  wire n19224;
  wire n19226;
  wire [6:0] n19227;
  wire n19228;
  wire n19229;
  wire n19231;
  wire [6:0] n19232;
  wire n19233;
  wire n19234;
  wire n19236;
  wire [6:0] n19237;
  wire n19238;
  wire n19239;
  wire n19241;
  wire [6:0] n19242;
  wire n19244;
  wire n19246;
  wire [6:0] n19247;
  wire n19249;
  wire n19251;
  wire [6:0] n19252;
  wire n19253;
  wire n19254;
  wire n19256;
  wire [6:0] n19257;
  wire n19259;
  wire [6:0] n19260;
  reg n19261;
  wire n19262;
  wire n19263;
  wire n19264;
  wire n19265;
  reg n19266;
  wire [5:0] n19267;
  wire [5:0] n19268;
  wire [5:0] n19269;
  wire [5:0] n19270;
  wire [5:0] n19271;
  wire [5:0] n19272;
  wire [5:0] n19273;
  wire [5:0] n19274;
  reg [5:0] n19275;
  wire n19276;
  wire n19277;
  wire n19278;
  wire n19279;
  reg n19280;
  wire [7:0] n19283;
  wire n19284;
  wire [7:0] n19285;
  wire n19286;
  wire [7:0] n19287;
  wire n19288;
  wire [7:0] n19290;
  wire n19291;
  wire n19294;
  wire [7:0] n19295;
  wire n19296;
  wire [7:0] n19297;
  wire n19298;
  wire n19299;
  wire [7:0] n19300;
  wire n19301;
  wire n19302;
  wire [7:0] n19303;
  wire n19304;
  wire n19305;
  wire [7:0] n19306;
  wire n19307;
  wire n19308;
  wire [7:0] n19309;
  wire n19310;
  wire n19311;
  wire [7:0] n19312;
  wire n19313;
  wire n19314;
  wire [7:0] n19315;
  wire n19316;
  wire n19317;
  wire n19318;
  wire n19320;
  wire n19321;
  wire n19322;
  wire n19323;
  wire [1:0] n19324;
  wire n19325;
  wire [1:0] n19326;
  wire [1:0] n19327;
  wire n19329;
  wire [6:0] n19330;
  wire n19331;
  reg n19332;
  wire n19333;
  reg n19334;
  wire n19335;
  reg n19336;
  wire n19337;
  reg n19338;
  wire n19339;
  reg n19340;
  wire n19341;
  reg n19342;
  wire n19343;
  wire n19344;
  wire n19345;
  reg n19346;
  wire n19347;
  wire n19348;
  wire n19349;
  reg n19350;
  wire n19358;
  wire n19359;
  wire n19360;
  wire n19361;
  wire n19362;
  wire n19363;
  reg n19365;
  wire [2:0] n19366;
  wire [2:0] n19367;
  wire [2:0] n19368;
  wire [2:0] n19369;
  wire [2:0] n19370;
  wire [2:0] n19371;
  wire [2:0] n19372;
  reg [2:0] n19374;
  wire [2:0] n19375;
  wire [2:0] n19376;
  wire [2:0] n19377;
  wire [2:0] n19378;
  wire [2:0] n19379;
  wire [2:0] n19380;
  wire [2:0] n19381;
  reg [2:0] n19383;
  wire n19384;
  wire n19385;
  wire n19386;
  wire n19387;
  wire n19388;
  wire n19389;
  reg n19391;
  wire [7:0] n19399;
  wire [7:0] n19402;
  wire [7:0] n19403;
  assign q = n19399; //(module output)
  assign f_out = n19403; //(module output)
  // upstream/rtl/T80/T80_ALU:126
  assign usecarry = n18854; // (signal)
  // upstream/rtl/T80/T80_ALU:127
  assign carry7_v = n18901; // (signal)
  // upstream/rtl/T80/T80_ALU:128
  assign overflow_v = n18927; // (signal)
  // upstream/rtl/T80/T80_ALU:129
  assign halfcarry_v = n18879; // (signal)
  // upstream/rtl/T80/T80_ALU:130
  assign carry_v = n18923; // (signal)
  // upstream/rtl/T80/T80_ALU:131
  assign q_v = n19402; // (signal)
  // upstream/rtl/T80/T80_ALU:133
  assign bitmask = n18850; // (signal)
  // upstream/rtl/T80/T80_ALU:137
  assign n18826 = ir[5:3]; // extract
  // upstream/rtl/T80/T80_ALU:137
  assign n18829 = n18826 == 3'b000;
  // upstream/rtl/T80/T80_ALU:138
  assign n18832 = n18826 == 3'b001;
  // upstream/rtl/T80/T80_ALU:139
  assign n18835 = n18826 == 3'b010;
  // upstream/rtl/T80/T80_ALU:140
  assign n18838 = n18826 == 3'b011;
  // upstream/rtl/T80/T80_ALU:141
  assign n18841 = n18826 == 3'b100;
  // upstream/rtl/T80/T80_ALU:142
  assign n18844 = n18826 == 3'b101;
  // upstream/rtl/T80/T80_ALU:143
  assign n18847 = n18826 == 3'b110;
  // upstream/rtl/T80/T80_ALU:137
  assign n18849 = {n18847, n18844, n18841, n18838, n18835, n18832, n18829};
  // upstream/rtl/T80/T80_ALU:137
  always @*
    case (n18849)
      7'b1000000: n18850 = 8'b01000000;
      7'b0100000: n18850 = 8'b00100000;
      7'b0010000: n18850 = 8'b00010000;
      7'b0001000: n18850 = 8'b00001000;
      7'b0000100: n18850 = 8'b00000100;
      7'b0000010: n18850 = 8'b00000010;
      7'b0000001: n18850 = 8'b00000001;
      default: n18850 = 8'b10000000;
    endcase
  // upstream/rtl/T80/T80_ALU:146
  assign n18851 = alu_op[2]; // extract
  // upstream/rtl/T80/T80_ALU:146
  assign n18852 = ~n18851;
  // upstream/rtl/T80/T80_ALU:146
  assign n18853 = alu_op[0]; // extract
  // upstream/rtl/T80/T80_ALU:146
  assign n18854 = n18852 & n18853;
  // upstream/rtl/T80/T80_ALU:147
  assign n18856 = busa[3:0]; // extract
  // upstream/rtl/T80/T80_ALU:147
  assign n18857 = busb[3:0]; // extract
  // upstream/rtl/T80/T80_ALU:147
  assign n18858 = alu_op[1]; // extract
  // upstream/rtl/T80/T80_ALU:147
  assign n18859 = alu_op[1]; // extract
  // upstream/rtl/T80/T80_ALU:147
  assign n18860 = f_in[0]; // extract
  // upstream/rtl/T80/T80_ALU:147
  assign n18861 = usecarry & n18860;
  // upstream/rtl/T80/T80_ALU:147
  assign n18862 = n18859 ^ n18861;
  // upstream/rtl/T80/T80_ALU:115
  assign n18867 = ~n18857;
  // upstream/rtl/T80/T80_ALU:114
  assign n18868 = n18858 ? n18867 : n18857;
  // upstream/rtl/T80/T80_ALU:120
  assign n18871 = {1'b0, n18856};
  // upstream/rtl/T80/T80_ALU:120
  assign n18872 = {n18871, n18862};
  // upstream/rtl/T80/T80_ALU:120
  assign n18874 = {1'b0, n18868};
  // upstream/rtl/T80/T80_ALU:120
  assign n18876 = {n18874, 1'b1};
  // upstream/rtl/T80/T80_ALU:120
  assign n18877 = n18872 + n18876;
  // upstream/rtl/T80/T80_ALU:121
  assign n18879 = n18877[5]; // extract
  // upstream/rtl/T80/T80_ALU:122
  assign n18880 = n18877[4:1]; // extract
  // upstream/rtl/T80/T80_ALU:148
  assign n18882 = busa[6:4]; // extract
  // upstream/rtl/T80/T80_ALU:148
  assign n18883 = busb[6:4]; // extract
  // upstream/rtl/T80/T80_ALU:148
  assign n18884 = alu_op[1]; // extract
  // upstream/rtl/T80/T80_ALU:115
  assign n18889 = ~n18883;
  // upstream/rtl/T80/T80_ALU:114
  assign n18890 = n18884 ? n18889 : n18883;
  // upstream/rtl/T80/T80_ALU:120
  assign n18893 = {1'b0, n18882};
  // upstream/rtl/T80/T80_ALU:120
  assign n18894 = {n18893, halfcarry_v};
  // upstream/rtl/T80/T80_ALU:120
  assign n18896 = {1'b0, n18890};
  // upstream/rtl/T80/T80_ALU:120
  assign n18898 = {n18896, 1'b1};
  // upstream/rtl/T80/T80_ALU:120
  assign n18899 = n18894 + n18898;
  // upstream/rtl/T80/T80_ALU:121
  assign n18901 = n18899[4]; // extract
  // upstream/rtl/T80/T80_ALU:122
  assign n18902 = n18899[3:1]; // extract
  // upstream/rtl/T80/T80_ALU:149
  assign n18904 = busa[7]; // extract
  // upstream/rtl/T80/T80_ALU:149
  assign n18905 = busb[7]; // extract
  // upstream/rtl/T80/T80_ALU:149
  assign n18906 = alu_op[1]; // extract
  // upstream/rtl/T80/T80_ALU:115
  assign n18911 = ~n18905;
  // upstream/rtl/T80/T80_ALU:114
  assign n18912 = n18906 ? n18911 : n18905;
  // upstream/rtl/T80/T80_ALU:120
  assign n18915 = {1'b0, n18904};
  // upstream/rtl/T80/T80_ALU:120
  assign n18916 = {n18915, carry7_v};
  // upstream/rtl/T80/T80_ALU:120
  assign n18918 = {1'b0, n18912};
  // upstream/rtl/T80/T80_ALU:120
  assign n18920 = {n18918, 1'b1};
  // upstream/rtl/T80/T80_ALU:120
  assign n18921 = n18916 + n18920;
  // upstream/rtl/T80/T80_ALU:121
  assign n18923 = n18921[2]; // extract
  // upstream/rtl/T80/T80_ALU:122
  assign n18924 = n18921[1]; // extract
  // upstream/rtl/T80/T80_ALU:157
  assign n18927 = carry_v ^ carry7_v;
  // upstream/rtl/T80/T80_ALU:172
  assign n18935 = alu_op[2:0]; // extract
  // upstream/rtl/T80/T80_ALU:173
  assign n18937 = n18935 == 3'b000;
  // upstream/rtl/T80/T80_ALU:173
  assign n18939 = n18935 == 3'b001;
  // upstream/rtl/T80/T80_ALU:173
  assign n18940 = n18937 | n18939;
  // upstream/rtl/T80/T80_ALU:181
  assign n18942 = ~carry_v;
  // upstream/rtl/T80/T80_ALU:182
  assign n18943 = ~halfcarry_v;
  // upstream/rtl/T80/T80_ALU:178
  assign n18945 = n18935 == 3'b010;
  // upstream/rtl/T80/T80_ALU:178
  assign n18947 = n18935 == 3'b011;
  // upstream/rtl/T80/T80_ALU:178
  assign n18948 = n18945 | n18947;
  // upstream/rtl/T80/T80_ALU:178
  assign n18950 = n18935 == 3'b111;
  // upstream/rtl/T80/T80_ALU:178
  assign n18951 = n18948 | n18950;
  // upstream/rtl/T80/T80_ALU:185
  assign n18952 = busa & busb;
  // upstream/rtl/T80/T80_ALU:184
  assign n18955 = n18935 == 3'b100;
  // upstream/rtl/T80/T80_ALU:188
  assign n18956 = busa ^ busb;
  // upstream/rtl/T80/T80_ALU:187
  assign n18959 = n18935 == 3'b101;
  // upstream/rtl/T80/T80_ALU:191
  assign n18960 = busa | busb;
  // upstream/rtl/T80/T80_ALU:172
  assign n18962 = {n18959, n18955, n18951, n18940};
  // upstream/rtl/T80/T80_ALU:172
  always @*
    case (n18962)
      4'b1000: n18963 = 1'b0;
      4'b0100: n18963 = 1'b0;
      4'b0010: n18963 = n18942;
      4'b0001: n18963 = carry_v;
      default: n18963 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_ALU:172
  always @*
    case (n18962)
      4'b1000: n18964 = 1'b0;
      4'b0100: n18964 = 1'b0;
      4'b0010: n18964 = 1'b1;
      4'b0001: n18964 = 1'b0;
      default: n18964 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_ALU:98
  assign n18965 = f_in[2]; // extract
  // upstream/rtl/T80/T80_ALU:172
  always @*
    case (n18962)
      4'b1000: n18966 = n18965;
      4'b0100: n18966 = n18965;
      4'b0010: n18966 = overflow_v;
      4'b0001: n18966 = overflow_v;
      default: n18966 = n18965;
    endcase
  // upstream/rtl/T80/T80_ALU:172
  always @*
    case (n18962)
      4'b1000: n18967 = 1'b0;
      4'b0100: n18967 = 1'b1;
      4'b0010: n18967 = n18943;
      4'b0001: n18967 = halfcarry_v;
      default: n18967 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_ALU:172
  always @*
    case (n18962)
      4'b1000: n18968 = n18956;
      4'b0100: n18968 = n18952;
      4'b0010: n18968 = q_v;
      4'b0001: n18968 = q_v;
      default: n18968 = n18960;
    endcase
  // upstream/rtl/T80/T80_ALU:194
  assign n18969 = alu_op[2:0]; // extract
  // upstream/rtl/T80/T80_ALU:194
  assign n18971 = n18969 == 3'b111;
  // upstream/rtl/T80/T80_ALU:195
  assign n18972 = busb[3]; // extract
  // upstream/rtl/T80/T80_ALU:196
  assign n18973 = busb[5]; // extract
  // upstream/rtl/T80/T80_ALU:198
  assign n18974 = n18968[3]; // extract
  // upstream/rtl/T80/T80_ALU:199
  assign n18975 = n18968[5]; // extract
  // upstream/rtl/T80/T80_ALU:194
  assign n18976 = n18971 ? n18972 : n18974;
  // upstream/rtl/T80/T80_ALU:194
  assign n18977 = n18971 ? n18973 : n18975;
  // upstream/rtl/T80/T80_ALU:201
  assign n18979 = n18968 == 8'b00000000;
  // upstream/rtl/T80/T80_ALU:204
  assign n18981 = f_in[6]; // extract
  // upstream/rtl/T80/T80_ALU:203
  assign n18982 = z16 ? n18981 : 1'b1;
  // upstream/rtl/T80/T80_ALU:201
  assign n18984 = n18979 ? n18982 : 1'b0;
  // upstream/rtl/T80/T80_ALU:209
  assign n18985 = n18968[7]; // extract
  // upstream/rtl/T80/T80_ALU:210
  assign n18986 = alu_op[2:0]; // extract
  // upstream/rtl/T80/T80_ALU:211
  assign n18988 = n18986 == 3'b000;
  // upstream/rtl/T80/T80_ALU:211
  assign n18990 = n18986 == 3'b001;
  // upstream/rtl/T80/T80_ALU:211
  assign n18991 = n18988 | n18990;
  // upstream/rtl/T80/T80_ALU:211
  assign n18993 = n18986 == 3'b010;
  // upstream/rtl/T80/T80_ALU:211
  assign n18994 = n18991 | n18993;
  // upstream/rtl/T80/T80_ALU:211
  assign n18996 = n18986 == 3'b011;
  // upstream/rtl/T80/T80_ALU:211
  assign n18997 = n18994 | n18996;
  // upstream/rtl/T80/T80_ALU:211
  assign n18999 = n18986 == 3'b111;
  // upstream/rtl/T80/T80_ALU:211
  assign n19000 = n18997 | n18999;
  // upstream/rtl/T80/T80_ALU:213
  assign n19001 = n18968[0]; // extract
  // upstream/rtl/T80/T80_ALU:213
  assign n19002 = n18968[1]; // extract
  // upstream/rtl/T80/T80_ALU:213
  assign n19003 = n19001 ^ n19002;
  // upstream/rtl/T80/T80_ALU:213
  assign n19004 = n18968[2]; // extract
  // upstream/rtl/T80/T80_ALU:213
  assign n19005 = n19003 ^ n19004;
  // upstream/rtl/T80/T80_ALU:213
  assign n19006 = n18968[3]; // extract
  // upstream/rtl/T80/T80_ALU:213
  assign n19007 = n19005 ^ n19006;
  // upstream/rtl/T80/T80_ALU:214
  assign n19008 = n18968[4]; // extract
  // upstream/rtl/T80/T80_ALU:213
  assign n19009 = n19007 ^ n19008;
  // upstream/rtl/T80/T80_ALU:214
  assign n19010 = n18968[5]; // extract
  // upstream/rtl/T80/T80_ALU:214
  assign n19011 = n19009 ^ n19010;
  // upstream/rtl/T80/T80_ALU:214
  assign n19012 = n18968[6]; // extract
  // upstream/rtl/T80/T80_ALU:214
  assign n19013 = n19011 ^ n19012;
  // upstream/rtl/T80/T80_ALU:214
  assign n19014 = n18968[7]; // extract
  // upstream/rtl/T80/T80_ALU:214
  assign n19015 = n19013 ^ n19014;
  // upstream/rtl/T80/T80_ALU:213
  assign n19016 = ~n19015;
  // upstream/rtl/T80/T80_ALU:210
  always @*
    case (n19000)
      1'b1: n19017 = n18966;
      default: n19017 = n19016;
    endcase
  // upstream/rtl/T80/T80_ALU:217
  assign n19018 = f_in[7]; // extract
  // upstream/rtl/T80/T80_ALU:218
  assign n19019 = f_in[6]; // extract
  // upstream/rtl/T80/T80_ALU:219
  assign n19020 = f_in[2]; // extract
  // upstream/rtl/T80/T80_ALU:216
  assign n19021 = {n19018, n19019};
  // upstream/rtl/T80/T80_ALU:216
  assign n19022 = arith16 ? n19020 : n19017;
  // upstream/rtl/T80/T80_ALU:98
  assign n19023 = {n18985, n18984};
  // upstream/rtl/T80/T80_ALU:216
  assign n19024 = arith16 ? n19021 : n19023;
  // upstream/rtl/T80/T80_ALU:169
  assign n19026 = alu_op == 4'b0000;
  // upstream/rtl/T80/T80_ALU:169
  assign n19028 = alu_op == 4'b0001;
  // upstream/rtl/T80/T80_ALU:169
  assign n19029 = n19026 | n19028;
  // upstream/rtl/T80/T80_ALU:169
  assign n19031 = alu_op == 4'b0010;
  // upstream/rtl/T80/T80_ALU:169
  assign n19032 = n19029 | n19031;
  // upstream/rtl/T80/T80_ALU:169
  assign n19034 = alu_op == 4'b0011;
  // upstream/rtl/T80/T80_ALU:169
  assign n19035 = n19032 | n19034;
  // upstream/rtl/T80/T80_ALU:169
  assign n19037 = alu_op == 4'b0100;
  // upstream/rtl/T80/T80_ALU:169
  assign n19038 = n19035 | n19037;
  // upstream/rtl/T80/T80_ALU:169
  assign n19040 = alu_op == 4'b0101;
  // upstream/rtl/T80/T80_ALU:169
  assign n19041 = n19038 | n19040;
  // upstream/rtl/T80/T80_ALU:169
  assign n19043 = alu_op == 4'b0110;
  // upstream/rtl/T80/T80_ALU:169
  assign n19044 = n19041 | n19043;
  // upstream/rtl/T80/T80_ALU:169
  assign n19046 = alu_op == 4'b0111;
  // upstream/rtl/T80/T80_ALU:169
  assign n19047 = n19044 | n19046;
  // upstream/rtl/T80/T80_ALU:223
  assign n19048 = f_in[4]; // extract
  // upstream/rtl/T80/T80_ALU:227
  assign n19051 = f_in[1]; // extract
  // upstream/rtl/T80/T80_ALU:227
  assign n19052 = ~n19051;
  // upstream/rtl/T80/T80_ALU:163
  assign n19053 = {1'b0, busa};
  // upstream/rtl/T80/T80_ALU:230
  assign n19054 = n19053[3:0]; // extract
  // upstream/rtl/T80/T80_ALU:230
  assign n19056 = $unsigned(n19054) > $unsigned(4'b1001);
  // upstream/rtl/T80/T80_ALU:230
  assign n19057 = f_in[4]; // extract
  // upstream/rtl/T80/T80_ALU:230
  assign n19058 = n19056 | n19057;
  // upstream/rtl/T80/T80_ALU:163
  assign n19059 = {1'b0, busa};
  // upstream/rtl/T80/T80_ALU:231
  assign n19060 = n19059[3:0]; // extract
  // upstream/rtl/T80/T80_ALU:231
  assign n19062 = $unsigned(n19060) > $unsigned(4'b1001);
  // upstream/rtl/T80/T80_ALU:231
  assign n19065 = n19062 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_ALU:163
  assign n19066 = {1'b0, busa};
  // upstream/rtl/T80/T80_ALU:236
  assign n19068 = n19066 + 9'b000000110;
  // upstream/rtl/T80/T80_ALU:230
  assign n19069 = n19058 ? n19065 : n19048;
  // upstream/rtl/T80/T80_ALU:163
  assign n19070 = {1'b0, busa};
  // upstream/rtl/T80/T80_ALU:230
  assign n19071 = n19058 ? n19068 : n19070;
  // upstream/rtl/T80/T80_ALU:239
  assign n19072 = n19071[8:4]; // extract
  // upstream/rtl/T80/T80_ALU:239
  assign n19074 = $unsigned(n19072) > $unsigned(5'b01001);
  // upstream/rtl/T80/T80_ALU:239
  assign n19075 = f_in[0]; // extract
  // upstream/rtl/T80/T80_ALU:239
  assign n19076 = n19074 | n19075;
  // upstream/rtl/T80/T80_ALU:240
  assign n19078 = n19071 + 9'b001100000;
  // upstream/rtl/T80/T80_ALU:239
  assign n19079 = n19076 ? n19078 : n19071;
  // upstream/rtl/T80/T80_ALU:163
  assign n19080 = {1'b0, busa};
  // upstream/rtl/T80/T80_ALU:244
  assign n19081 = n19080[3:0]; // extract
  // upstream/rtl/T80/T80_ALU:244
  assign n19083 = $unsigned(n19081) > $unsigned(4'b1001);
  // upstream/rtl/T80/T80_ALU:244
  assign n19084 = f_in[4]; // extract
  // upstream/rtl/T80/T80_ALU:244
  assign n19085 = n19083 | n19084;
  // upstream/rtl/T80/T80_ALU:163
  assign n19086 = {1'b0, busa};
  // upstream/rtl/T80/T80_ALU:245
  assign n19087 = n19086[3:0]; // extract
  // upstream/rtl/T80/T80_ALU:245
  assign n19089 = $unsigned(n19087) > $unsigned(4'b0101);
  // upstream/rtl/T80/T80_ALU:244
  assign n19091 = n19096 ? 1'b0 : n19048;
  // upstream/rtl/T80/T80_ALU:163
  assign n19092 = {1'b0, busa};
  // upstream/rtl/T80/T80_ALU:248
  assign n19093 = n19092[7:0]; // extract
  // upstream/rtl/T80/T80_ALU:248
  assign n19095 = n19093 - 8'b00000110;
  // upstream/rtl/T80/T80_ALU:244
  assign n19096 = n19089 & n19085;
  // upstream/rtl/T80/T80_ALU:244
  assign n19097 = n19085 ? n19095 : busa;
  // upstream/rtl/T80/T80_ALU:250
  assign n19099 = $unsigned(busa) > $unsigned(8'b10011001);
  // upstream/rtl/T80/T80_ALU:250
  assign n19100 = f_in[0]; // extract
  // upstream/rtl/T80/T80_ALU:250
  assign n19101 = n19099 | n19100;
  // upstream/rtl/T80/T80_ALU:163
  assign n19102 = {1'b0, n19097};
  // upstream/rtl/T80/T80_ALU:251
  assign n19104 = n19102 - 9'b101100000;
  // upstream/rtl/T80/T80_ALU:163
  assign n19105 = {1'b0, n19097};
  // upstream/rtl/T80/T80_ALU:250
  assign n19106 = n19101 ? n19104 : n19105;
  // upstream/rtl/T80/T80_ALU:227
  assign n19107 = n19052 ? n19069 : n19091;
  // upstream/rtl/T80/T80_ALU:227
  assign n19108 = n19052 ? n19079 : n19106;
  // upstream/rtl/T80/T80_ALU:254
  assign n19109 = n19108[3]; // extract
  // upstream/rtl/T80/T80_ALU:255
  assign n19110 = n19108[5]; // extract
  // upstream/rtl/T80/T80_ALU:256
  assign n19111 = f_in[0]; // extract
  // upstream/rtl/T80/T80_ALU:256
  assign n19112 = n19108[8]; // extract
  // upstream/rtl/T80/T80_ALU:256
  assign n19113 = n19111 | n19112;
  // upstream/rtl/T80/T80_ALU:257
  assign n19114 = n19108[7:0]; // extract
  // upstream/rtl/T80/T80_ALU:258
  assign n19115 = n19108[7:0]; // extract
  // upstream/rtl/T80/T80_ALU:258
  assign n19117 = n19115 == 8'b00000000;
  // upstream/rtl/T80/T80_ALU:258
  assign n19120 = n19117 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_ALU:263
  assign n19121 = n19108[7]; // extract
  // upstream/rtl/T80/T80_ALU:264
  assign n19122 = n19108[0]; // extract
  // upstream/rtl/T80/T80_ALU:264
  assign n19123 = n19108[1]; // extract
  // upstream/rtl/T80/T80_ALU:264
  assign n19124 = n19122 ^ n19123;
  // upstream/rtl/T80/T80_ALU:264
  assign n19125 = n19108[2]; // extract
  // upstream/rtl/T80/T80_ALU:264
  assign n19126 = n19124 ^ n19125;
  // upstream/rtl/T80/T80_ALU:264
  assign n19127 = n19108[3]; // extract
  // upstream/rtl/T80/T80_ALU:264
  assign n19128 = n19126 ^ n19127;
  // upstream/rtl/T80/T80_ALU:265
  assign n19129 = n19108[4]; // extract
  // upstream/rtl/T80/T80_ALU:264
  assign n19130 = n19128 ^ n19129;
  // upstream/rtl/T80/T80_ALU:265
  assign n19131 = n19108[5]; // extract
  // upstream/rtl/T80/T80_ALU:265
  assign n19132 = n19130 ^ n19131;
  // upstream/rtl/T80/T80_ALU:265
  assign n19133 = n19108[6]; // extract
  // upstream/rtl/T80/T80_ALU:265
  assign n19134 = n19132 ^ n19133;
  // upstream/rtl/T80/T80_ALU:265
  assign n19135 = n19108[7]; // extract
  // upstream/rtl/T80/T80_ALU:265
  assign n19136 = n19134 ^ n19135;
  // upstream/rtl/T80/T80_ALU:264
  assign n19137 = ~n19136;
  // upstream/rtl/T80/T80_ALU:221
  assign n19139 = alu_op == 4'b1100;
  // upstream/rtl/T80/T80_ALU:268
  assign n19140 = busa[7:4]; // extract
  // upstream/rtl/T80/T80_ALU:269
  assign n19141 = alu_op[0]; // extract
  // upstream/rtl/T80/T80_ALU:270
  assign n19142 = busb[7:4]; // extract
  // upstream/rtl/T80/T80_ALU:272
  assign n19143 = busb[3:0]; // extract
  // upstream/rtl/T80/T80_ALU:269
  assign n19144 = n19141 ? n19142 : n19143;
  // upstream/rtl/T80/T80_ALU:162
  assign n19147 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:276
  assign n19148 = n19147[3]; // extract
  // upstream/rtl/T80/T80_ALU:162
  assign n19149 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:277
  assign n19150 = n19149[5]; // extract
  // upstream/rtl/T80/T80_ALU:162
  assign n19152 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:278
  assign n19153 = n19152 == 8'b00000000;
  // upstream/rtl/T80/T80_ALU:278
  assign n19156 = n19153 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_ALU:162
  assign n19157 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:283
  assign n19158 = n19157[7]; // extract
  // upstream/rtl/T80/T80_ALU:162
  assign n19159 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:284
  assign n19160 = n19159[0]; // extract
  // upstream/rtl/T80/T80_ALU:162
  assign n19161 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:284
  assign n19162 = n19161[1]; // extract
  // upstream/rtl/T80/T80_ALU:284
  assign n19163 = n19160 ^ n19162;
  // upstream/rtl/T80/T80_ALU:162
  assign n19164 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:284
  assign n19165 = n19164[2]; // extract
  // upstream/rtl/T80/T80_ALU:284
  assign n19166 = n19163 ^ n19165;
  // upstream/rtl/T80/T80_ALU:162
  assign n19167 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:284
  assign n19168 = n19167[3]; // extract
  // upstream/rtl/T80/T80_ALU:284
  assign n19169 = n19166 ^ n19168;
  // upstream/rtl/T80/T80_ALU:162
  assign n19170 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:285
  assign n19171 = n19170[4]; // extract
  // upstream/rtl/T80/T80_ALU:284
  assign n19172 = n19169 ^ n19171;
  // upstream/rtl/T80/T80_ALU:162
  assign n19173 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:285
  assign n19174 = n19173[5]; // extract
  // upstream/rtl/T80/T80_ALU:285
  assign n19175 = n19172 ^ n19174;
  // upstream/rtl/T80/T80_ALU:162
  assign n19176 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:285
  assign n19177 = n19176[6]; // extract
  // upstream/rtl/T80/T80_ALU:285
  assign n19178 = n19175 ^ n19177;
  // upstream/rtl/T80/T80_ALU:162
  assign n19179 = {n19140, n19144};
  // upstream/rtl/T80/T80_ALU:285
  assign n19180 = n19179[7]; // extract
  // upstream/rtl/T80/T80_ALU:285
  assign n19181 = n19178 ^ n19180;
  // upstream/rtl/T80/T80_ALU:284
  assign n19182 = ~n19181;
  // upstream/rtl/T80/T80_ALU:266
  assign n19184 = alu_op == 4'b1101;
  // upstream/rtl/T80/T80_ALU:266
  assign n19186 = alu_op == 4'b1110;
  // upstream/rtl/T80/T80_ALU:266
  assign n19187 = n19184 | n19186;
  // upstream/rtl/T80/T80_ALU:288
  assign n19188 = busb & bitmask;
  // upstream/rtl/T80/T80_ALU:289
  assign n19189 = n19188[7]; // extract
  // upstream/rtl/T80/T80_ALU:290
  assign n19191 = n19188 == 8'b00000000;
  // upstream/rtl/T80/T80_ALU:290
  assign n19196 = n19191 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_ALU:290
  assign n19197 = n19191 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_ALU:299
  assign n19200 = ir[2:0]; // extract
  // upstream/rtl/T80/T80_ALU:299
  assign n19202 = n19200 == 3'b110;
  // upstream/rtl/T80/T80_ALU:299
  assign n19204 = xy_state != 2'b00;
  // upstream/rtl/T80/T80_ALU:299
  assign n19205 = n19202 | n19204;
  // upstream/rtl/T80/T80_ALU:300
  assign n19206 = wz[11]; // extract
  // upstream/rtl/T80/T80_ALU:301
  assign n19207 = wz[13]; // extract
  // upstream/rtl/T80/T80_ALU:303
  assign n19208 = busb[3]; // extract
  // upstream/rtl/T80/T80_ALU:304
  assign n19209 = busb[5]; // extract
  // upstream/rtl/T80/T80_ALU:299
  assign n19210 = n19205 ? n19206 : n19208;
  // upstream/rtl/T80/T80_ALU:299
  assign n19211 = n19205 ? n19207 : n19209;
  // upstream/rtl/T80/T80_ALU:286
  assign n19213 = alu_op == 4'b1001;
  // upstream/rtl/T80/T80_ALU:308
  assign n19214 = busb | bitmask;
  // upstream/rtl/T80/T80_ALU:306
  assign n19216 = alu_op == 4'b1010;
  // upstream/rtl/T80/T80_ALU:311
  assign n19217 = ~bitmask;
  // upstream/rtl/T80/T80_ALU:311
  assign n19218 = busb & n19217;
  // upstream/rtl/T80/T80_ALU:309
  assign n19220 = alu_op == 4'b1011;
  // upstream/rtl/T80/T80_ALU:314
  assign n19221 = ir[5:3]; // extract
  // upstream/rtl/T80/T80_ALU:316
  assign n19222 = busa[6:0]; // extract
  // upstream/rtl/T80/T80_ALU:317
  assign n19223 = busa[7]; // extract
  // upstream/rtl/T80/T80_ALU:318
  assign n19224 = busa[7]; // extract
  // upstream/rtl/T80/T80_ALU:315
  assign n19226 = n19221 == 3'b000;
  // upstream/rtl/T80/T80_ALU:320
  assign n19227 = busa[6:0]; // extract
  // upstream/rtl/T80/T80_ALU:321
  assign n19228 = f_in[0]; // extract
  // upstream/rtl/T80/T80_ALU:322
  assign n19229 = busa[7]; // extract
  // upstream/rtl/T80/T80_ALU:319
  assign n19231 = n19221 == 3'b010;
  // upstream/rtl/T80/T80_ALU:324
  assign n19232 = busa[7:1]; // extract
  // upstream/rtl/T80/T80_ALU:325
  assign n19233 = busa[0]; // extract
  // upstream/rtl/T80/T80_ALU:326
  assign n19234 = busa[0]; // extract
  // upstream/rtl/T80/T80_ALU:323
  assign n19236 = n19221 == 3'b001;
  // upstream/rtl/T80/T80_ALU:328
  assign n19237 = busa[7:1]; // extract
  // upstream/rtl/T80/T80_ALU:329
  assign n19238 = f_in[0]; // extract
  // upstream/rtl/T80/T80_ALU:330
  assign n19239 = busa[0]; // extract
  // upstream/rtl/T80/T80_ALU:327
  assign n19241 = n19221 == 3'b011;
  // upstream/rtl/T80/T80_ALU:332
  assign n19242 = busa[6:0]; // extract
  // upstream/rtl/T80/T80_ALU:334
  assign n19244 = busa[7]; // extract
  // upstream/rtl/T80/T80_ALU:331
  assign n19246 = n19221 == 3'b100;
  // upstream/rtl/T80/T80_ALU:341
  assign n19247 = busa[6:0]; // extract
  // upstream/rtl/T80/T80_ALU:343
  assign n19249 = busa[7]; // extract
  // upstream/rtl/T80/T80_ALU:335
  assign n19251 = n19221 == 3'b110;
  // upstream/rtl/T80/T80_ALU:346
  assign n19252 = busa[7:1]; // extract
  // upstream/rtl/T80/T80_ALU:347
  assign n19253 = busa[7]; // extract
  // upstream/rtl/T80/T80_ALU:348
  assign n19254 = busa[0]; // extract
  // upstream/rtl/T80/T80_ALU:345
  assign n19256 = n19221 == 3'b101;
  // upstream/rtl/T80/T80_ALU:350
  assign n19257 = busa[7:1]; // extract
  // upstream/rtl/T80/T80_ALU:352
  assign n19259 = busa[0]; // extract
  // upstream/rtl/T80/T80_ALU:314
  assign n19260 = {n19256, n19251, n19246, n19241, n19236, n19231, n19226};
  // upstream/rtl/T80/T80_ALU:314
  always @*
    case (n19260)
      7'b1000000: n19261 = n19254;
      7'b0100000: n19261 = n19249;
      7'b0010000: n19261 = n19244;
      7'b0001000: n19261 = n19239;
      7'b0000100: n19261 = n19234;
      7'b0000010: n19261 = n19229;
      7'b0000001: n19261 = n19224;
      default: n19261 = n19259;
    endcase
  // upstream/rtl/T80/T80_ALU:324
  assign n19262 = n19232[0]; // extract
  // upstream/rtl/T80/T80_ALU:328
  assign n19263 = n19237[0]; // extract
  // upstream/rtl/T80/T80_ALU:346
  assign n19264 = n19252[0]; // extract
  // upstream/rtl/T80/T80_ALU:350
  assign n19265 = n19257[0]; // extract
  // upstream/rtl/T80/T80_ALU:314
  always @*
    case (n19260)
      7'b1000000: n19266 = n19264;
      7'b0100000: n19266 = 1'b1;
      7'b0010000: n19266 = 1'b0;
      7'b0001000: n19266 = n19263;
      7'b0000100: n19266 = n19262;
      7'b0000010: n19266 = n19228;
      7'b0000001: n19266 = n19223;
      default: n19266 = n19265;
    endcase
  // upstream/rtl/T80/T80_ALU:316
  assign n19267 = n19222[5:0]; // extract
  // upstream/rtl/T80/T80_ALU:320
  assign n19268 = n19227[5:0]; // extract
  // upstream/rtl/T80/T80_ALU:324
  assign n19269 = n19232[6:1]; // extract
  // upstream/rtl/T80/T80_ALU:328
  assign n19270 = n19237[6:1]; // extract
  // upstream/rtl/T80/T80_ALU:332
  assign n19271 = n19242[5:0]; // extract
  // upstream/rtl/T80/T80_ALU:341
  assign n19272 = n19247[5:0]; // extract
  // upstream/rtl/T80/T80_ALU:346
  assign n19273 = n19252[6:1]; // extract
  // upstream/rtl/T80/T80_ALU:350
  assign n19274 = n19257[6:1]; // extract
  // upstream/rtl/T80/T80_ALU:314
  always @*
    case (n19260)
      7'b1000000: n19275 = n19273;
      7'b0100000: n19275 = n19272;
      7'b0010000: n19275 = n19271;
      7'b0001000: n19275 = n19270;
      7'b0000100: n19275 = n19269;
      7'b0000010: n19275 = n19268;
      7'b0000001: n19275 = n19267;
      default: n19275 = n19274;
    endcase
  // upstream/rtl/T80/T80_ALU:316
  assign n19276 = n19222[6]; // extract
  // upstream/rtl/T80/T80_ALU:320
  assign n19277 = n19227[6]; // extract
  // upstream/rtl/T80/T80_ALU:332
  assign n19278 = n19242[6]; // extract
  // upstream/rtl/T80/T80_ALU:341
  assign n19279 = n19247[6]; // extract
  // upstream/rtl/T80/T80_ALU:314
  always @*
    case (n19260)
      7'b1000000: n19280 = n19253;
      7'b0100000: n19280 = n19279;
      7'b0010000: n19280 = n19278;
      7'b0001000: n19280 = n19238;
      7'b0000100: n19280 = n19233;
      7'b0000010: n19280 = n19277;
      7'b0000001: n19280 = n19276;
      default: n19280 = 1'b0;
    endcase
  // upstream/rtl/T80/T80_ALU:162
  assign n19283 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:356
  assign n19284 = n19283[3]; // extract
  // upstream/rtl/T80/T80_ALU:162
  assign n19285 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:357
  assign n19286 = n19285[5]; // extract
  // upstream/rtl/T80/T80_ALU:162
  assign n19287 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:358
  assign n19288 = n19287[7]; // extract
  // upstream/rtl/T80/T80_ALU:162
  assign n19290 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:359
  assign n19291 = n19290 == 8'b00000000;
  // upstream/rtl/T80/T80_ALU:359
  assign n19294 = n19291 ? 1'b1 : 1'b0;
  // upstream/rtl/T80/T80_ALU:162
  assign n19295 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:364
  assign n19296 = n19295[0]; // extract
  // upstream/rtl/T80/T80_ALU:162
  assign n19297 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:364
  assign n19298 = n19297[1]; // extract
  // upstream/rtl/T80/T80_ALU:364
  assign n19299 = n19296 ^ n19298;
  // upstream/rtl/T80/T80_ALU:162
  assign n19300 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:364
  assign n19301 = n19300[2]; // extract
  // upstream/rtl/T80/T80_ALU:364
  assign n19302 = n19299 ^ n19301;
  // upstream/rtl/T80/T80_ALU:162
  assign n19303 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:364
  assign n19304 = n19303[3]; // extract
  // upstream/rtl/T80/T80_ALU:364
  assign n19305 = n19302 ^ n19304;
  // upstream/rtl/T80/T80_ALU:162
  assign n19306 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:365
  assign n19307 = n19306[4]; // extract
  // upstream/rtl/T80/T80_ALU:364
  assign n19308 = n19305 ^ n19307;
  // upstream/rtl/T80/T80_ALU:162
  assign n19309 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:365
  assign n19310 = n19309[5]; // extract
  // upstream/rtl/T80/T80_ALU:365
  assign n19311 = n19308 ^ n19310;
  // upstream/rtl/T80/T80_ALU:162
  assign n19312 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:365
  assign n19313 = n19312[6]; // extract
  // upstream/rtl/T80/T80_ALU:365
  assign n19314 = n19311 ^ n19313;
  // upstream/rtl/T80/T80_ALU:162
  assign n19315 = {n19280, n19275, n19266};
  // upstream/rtl/T80/T80_ALU:365
  assign n19316 = n19315[7]; // extract
  // upstream/rtl/T80/T80_ALU:365
  assign n19317 = n19314 ^ n19316;
  // upstream/rtl/T80/T80_ALU:364
  assign n19318 = ~n19317;
  // upstream/rtl/T80/T80_ALU:366
  assign n19320 = iset == 2'b00;
  // upstream/rtl/T80/T80_ALU:367
  assign n19321 = f_in[2]; // extract
  // upstream/rtl/T80/T80_ALU:368
  assign n19322 = f_in[7]; // extract
  // upstream/rtl/T80/T80_ALU:369
  assign n19323 = f_in[6]; // extract
  // upstream/rtl/T80/T80_ALU:366
  assign n19324 = {n19322, n19323};
  // upstream/rtl/T80/T80_ALU:366
  assign n19325 = n19320 ? n19321 : n19318;
  // upstream/rtl/T80/T80_ALU:98
  assign n19326 = {n19288, n19294};
  // upstream/rtl/T80/T80_ALU:366
  assign n19327 = n19320 ? n19324 : n19326;
  // upstream/rtl/T80/T80_ALU:312
  assign n19329 = alu_op == 4'b1000;
  // upstream/rtl/T80/T80_ALU:168
  assign n19330 = {n19329, n19220, n19216, n19213, n19187, n19139, n19047};
  // upstream/rtl/T80/T80_ALU:98
  assign n19331 = f_in[0]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19332 = n19261;
      7'b0100000: n19332 = n19331;
      7'b0010000: n19332 = n19331;
      7'b0001000: n19332 = n19331;
      7'b0000100: n19332 = n19331;
      7'b0000010: n19332 = n19113;
      7'b0000001: n19332 = n18963;
      default: n19332 = n19331;
    endcase
  // upstream/rtl/T80/T80_ALU:98
  assign n19333 = f_in[1]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19334 = 1'b0;
      7'b0100000: n19334 = n19333;
      7'b0010000: n19334 = n19333;
      7'b0001000: n19334 = 1'b0;
      7'b0000100: n19334 = 1'b0;
      7'b0000010: n19334 = n19333;
      7'b0000001: n19334 = n18964;
      default: n19334 = n19333;
    endcase
  // upstream/rtl/T80/T80_ALU:98
  assign n19335 = f_in[2]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19336 = n19325;
      7'b0100000: n19336 = n19335;
      7'b0010000: n19336 = n19335;
      7'b0001000: n19336 = n19196;
      7'b0000100: n19336 = n19182;
      7'b0000010: n19336 = n19137;
      7'b0000001: n19336 = n19022;
      default: n19336 = n19335;
    endcase
  // upstream/rtl/T80/T80_ALU:98
  assign n19337 = f_in[3]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19338 = n19284;
      7'b0100000: n19338 = n19337;
      7'b0010000: n19338 = n19337;
      7'b0001000: n19338 = n19210;
      7'b0000100: n19338 = n19148;
      7'b0000010: n19338 = n19109;
      7'b0000001: n19338 = n18976;
      default: n19338 = n19337;
    endcase
  // upstream/rtl/T80/T80_ALU:98
  assign n19339 = f_in[4]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19340 = 1'b0;
      7'b0100000: n19340 = n19339;
      7'b0010000: n19340 = n19339;
      7'b0001000: n19340 = 1'b1;
      7'b0000100: n19340 = 1'b0;
      7'b0000010: n19340 = n19107;
      7'b0000001: n19340 = n18967;
      default: n19340 = n19339;
    endcase
  // upstream/rtl/T80/T80_ALU:98
  assign n19341 = f_in[5]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19342 = n19286;
      7'b0100000: n19342 = n19341;
      7'b0010000: n19342 = n19341;
      7'b0001000: n19342 = n19211;
      7'b0000100: n19342 = n19150;
      7'b0000010: n19342 = n19110;
      7'b0000001: n19342 = n18977;
      default: n19342 = n19341;
    endcase
  // upstream/rtl/T80/T80_ALU:216
  assign n19343 = n19024[0]; // extract
  // upstream/rtl/T80/T80_ALU:366
  assign n19344 = n19327[0]; // extract
  // upstream/rtl/T80/T80_ALU:98
  assign n19345 = f_in[6]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19346 = n19344;
      7'b0100000: n19346 = n19345;
      7'b0010000: n19346 = n19345;
      7'b0001000: n19346 = n19197;
      7'b0000100: n19346 = n19156;
      7'b0000010: n19346 = n19120;
      7'b0000001: n19346 = n19343;
      default: n19346 = n19345;
    endcase
  // upstream/rtl/T80/T80_ALU:216
  assign n19347 = n19024[1]; // extract
  // upstream/rtl/T80/T80_ALU:366
  assign n19348 = n19327[1]; // extract
  // upstream/rtl/T80/T80_ALU:98
  assign n19349 = f_in[7]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19350 = n19348;
      7'b0100000: n19350 = n19349;
      7'b0010000: n19350 = n19349;
      7'b0001000: n19350 = n19189;
      7'b0000100: n19350 = n19158;
      7'b0000010: n19350 = n19121;
      7'b0000001: n19350 = n19347;
      default: n19350 = n19349;
    endcase
  // upstream/rtl/T80/T80_ALU:172
  assign n19358 = n18968[0]; // extract
  // upstream/rtl/T80/T80_ALU:257
  assign n19359 = n19114[0]; // extract
  // upstream/rtl/T80/T80_ALU:269
  assign n19360 = n19144[0]; // extract
  // upstream/rtl/T80/T80_ALU:288
  assign n19361 = n19188[0]; // extract
  // upstream/rtl/T80/T80_ALU:308
  assign n19362 = n19214[0]; // extract
  // upstream/rtl/T80/T80_ALU:311
  assign n19363 = n19218[0]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19365 = n19266;
      7'b0100000: n19365 = n19363;
      7'b0010000: n19365 = n19362;
      7'b0001000: n19365 = n19361;
      7'b0000100: n19365 = n19360;
      7'b0000010: n19365 = n19359;
      7'b0000001: n19365 = n19358;
      default: n19365 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_ALU:172
  assign n19366 = n18968[3:1]; // extract
  // upstream/rtl/T80/T80_ALU:257
  assign n19367 = n19114[3:1]; // extract
  // upstream/rtl/T80/T80_ALU:269
  assign n19368 = n19144[3:1]; // extract
  // upstream/rtl/T80/T80_ALU:288
  assign n19369 = n19188[3:1]; // extract
  // upstream/rtl/T80/T80_ALU:308
  assign n19370 = n19214[3:1]; // extract
  // upstream/rtl/T80/T80_ALU:311
  assign n19371 = n19218[3:1]; // extract
  // upstream/rtl/T80/T80_ALU:314
  assign n19372 = n19275[2:0]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19374 = n19372;
      7'b0100000: n19374 = n19371;
      7'b0010000: n19374 = n19370;
      7'b0001000: n19374 = n19369;
      7'b0000100: n19374 = n19368;
      7'b0000010: n19374 = n19367;
      7'b0000001: n19374 = n19366;
      default: n19374 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_ALU:172
  assign n19375 = n18968[6:4]; // extract
  // upstream/rtl/T80/T80_ALU:257
  assign n19376 = n19114[6:4]; // extract
  // upstream/rtl/T80/T80_ALU:268
  assign n19377 = n19140[2:0]; // extract
  // upstream/rtl/T80/T80_ALU:288
  assign n19378 = n19188[6:4]; // extract
  // upstream/rtl/T80/T80_ALU:308
  assign n19379 = n19214[6:4]; // extract
  // upstream/rtl/T80/T80_ALU:311
  assign n19380 = n19218[6:4]; // extract
  // upstream/rtl/T80/T80_ALU:314
  assign n19381 = n19275[5:3]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19383 = n19381;
      7'b0100000: n19383 = n19380;
      7'b0010000: n19383 = n19379;
      7'b0001000: n19383 = n19378;
      7'b0000100: n19383 = n19377;
      7'b0000010: n19383 = n19376;
      7'b0000001: n19383 = n19375;
      default: n19383 = 3'bX;
    endcase
  // upstream/rtl/T80/T80_ALU:172
  assign n19384 = n18968[7]; // extract
  // upstream/rtl/T80/T80_ALU:257
  assign n19385 = n19114[7]; // extract
  // upstream/rtl/T80/T80_ALU:268
  assign n19386 = n19140[3]; // extract
  // upstream/rtl/T80/T80_ALU:288
  assign n19387 = n19188[7]; // extract
  // upstream/rtl/T80/T80_ALU:308
  assign n19388 = n19214[7]; // extract
  // upstream/rtl/T80/T80_ALU:311
  assign n19389 = n19218[7]; // extract
  // upstream/rtl/T80/T80_ALU:168
  always @*
    case (n19330)
      7'b1000000: n19391 = n19280;
      7'b0100000: n19391 = n19389;
      7'b0010000: n19391 = n19388;
      7'b0001000: n19391 = n19387;
      7'b0000100: n19391 = n19386;
      7'b0000010: n19391 = n19385;
      7'b0000001: n19391 = n19384;
      default: n19391 = 1'bX;
    endcase
  // upstream/rtl/T80/T80_ALU:162
  assign n19399 = {n19391, n19383, n19374, n19365};
  // upstream/rtl/T80/T80_ALU:131
  assign n19402 = {n18924, n18902, n18880};
  // upstream/rtl/T80/T80_ALU:98
  assign n19403 = {n19350, n19346, n19342, n19340, n19338, n19336, n19334, n19332};
endmodule
