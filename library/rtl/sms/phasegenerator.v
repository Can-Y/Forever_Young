// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module phasegenerator_Brtl
  (input  clk,
   input  reset,
   input  clkena,
   input  [4:0] slot,
   input  [1:0] stage,
   input  rhythm,
   input  pm,
   input  [3:0] ml,
   input  [2:0] blk,
   input  [8:0] fnum,
   input  key,
   output noise,
   output [17:0] pgout,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire memwr;
  wire [17:0] memout;
  wire [17:0] memin;
  wire [12:0] pmcount;
  wire [31:0] ss_local_data;
  wire [31:0] ss_mem_data;
  wire ss_mem_ready;
  wire [17:0] n11993_lastkey;
  wire n11993_noise14;
  wire n11993_noise17;
  wire n12010;
  wire n12011;
  wire [31:0] n12012;
  wire n12014;
  wire n12016;
  wire n12018;
  wire [2:0] n12019;
  wire n12020;
  reg n12022;
  wire [16:0] n12023;
  wire [16:0] n12024;
  wire [16:0] n12025;
  reg [16:0] n12027;
  wire n12028;
  wire n12029;
  reg n12031;
  wire n12032;
  reg n12034;
  wire [11:0] n12035;
  reg [11:0] n12037;
  wire [31:0] n12038;
  wire [31:0] n12040;
  wire [31:0] n12041;
  wire n12042;
  wire [17:0] n12043;
  wire [12:0] n12044;
  wire n12046;
  wire n12047;
  wire [17:0] n12048;
  wire n12050;
  wire [17:0] n12051;
  wire n12052;
  wire n12053;
  wire n12055;
  wire [2:0] n12056;
  reg n12057;
  reg [17:0] n12058;
  reg n12059;
  reg [17:0] n12060;
  reg [12:0] n12061;
  reg [17:0] n12062;
  reg n12063;
  reg n12064;
  wire n12073;
  wire [17:0] n12074;
  wire n12075;
  wire [17:0] n12076;
  wire [12:0] n12077;
  wire [17:0] n12078;
  wire n12079;
  wire n12080;
  wire n12089;
  wire n12090;
  wire n12091;
  wire n12092;
  wire n12093;
  wire n12094;
  wire n12095;
  wire n12096;
  wire [31:0] n12106;
  wire n12108;
  wire n12109;
  wire n12111;
  wire n12113;
  wire n12115;
  wire n12117;
  wire [12:0] n12120;
  wire [12:0] n12121;
  wire [13:0] n12128;
  wire [13:0] n12129;
  wire [13:0] n12130;
  wire [21:0] n12132;
  wire [21:0] n12133;
  wire [17:0] n12134;
  wire [1:0] n12135;
  wire [17:0] n12137;
  wire [17:0] n12138;
  wire n12140;
  wire [17:0] n12142;
  wire [17:0] n12143;
  wire n12145;
  wire [1:0] n12146;
  reg [17:0] n12147;
  wire [17:0] n12148;
  wire n12152;
  wire n12153;
  wire n12154;
  wire n12156;
  wire n12158;
  wire n12159;
  wire n12160;
  wire n12161;
  wire [17:0] n12162;
  wire [17:0] n12164;
  wire n12169;
  wire [5:0] n12170;
  wire n12176;
  wire [2:0] n12177;
  wire n12182;
  wire n12183;
  wire n12184;
  wire n12186;
  wire n12188;
  wire [17:0] n12189;
  wire n12191;
  wire [17:0] n12192;
  wire n12193;
  wire [17:0] n12194;
  wire n12196;
  wire n12197;
  wire [17:0] n12199;
  wire n12200;
  wire [17:0] n12201;
  wire [12:0] n12202;
  wire [17:0] n12203;
  wire n12205;
  wire n12206;
  wire [17:0] n12208;
  wire n12210;
  wire [17:0] n12211;
  wire [12:0] n12212;
  wire [17:0] n12213;
  wire n12215;
  wire n12216;
  wire n12218;
  wire [17:0] n12219;
  wire n12220;
  wire [17:0] n12221;
  wire [12:0] n12222;
  wire [17:0] n12223;
  wire n12225;
  wire n12226;
  wire n12228;
  wire n12229;
  wire n12230;
  wire n12231;
  wire n12232;
  wire n12233;
  wire n12235;
  wire n12236;
  wire [17:0] mem_n12286;
  wire [31:0] mem_n12287;
  wire mem_n12288;
  wire [31:0] n12295;
  wire n12297;
  wire n12298;
  wire n12299;
  reg n12300;
  wire n12301;
  wire [17:0] n12302;
  reg [17:0] n12303;
  reg n12304;
  wire n12305;
  wire [17:0] n12306;
  reg [17:0] n12307;
  reg [12:0] n12308;
  reg [31:0] n12309;
  reg [17:0] n12310;
  reg n12311;
  reg n12312;
  wire [4:0] n12315; // mem_rd
  wire n12317; // mem_rd
  wire n12319; // mem_rd
  wire [31:0] n12321;
  wire n12322;
  wire n12323;
  wire n12324;
  wire n12325;
  wire n12326;
  wire n12327;
  wire n12328;
  wire n12329;
  wire n12330;
  wire n12331;
  wire n12332;
  wire n12333;
  wire n12334;
  wire n12335;
  wire n12336;
  wire n12337;
  wire n12338;
  wire n12339;
  wire n12340;
  wire n12341;
  wire n12342;
  wire n12343;
  wire n12344;
  wire n12345;
  wire n12346;
  wire n12347;
  wire n12348;
  wire n12349;
  wire n12350;
  wire n12351;
  wire n12352;
  wire n12353;
  wire n12354;
  wire n12355;
  wire n12356;
  wire n12357;
  wire n12358;
  wire n12359;
  wire n12360;
  wire n12361;
  wire n12362;
  wire n12363;
  wire n12364;
  wire n12365;
  wire n12366;
  wire n12367;
  wire n12368;
  wire n12369;
  wire n12370;
  wire n12371;
  wire n12372;
  wire n12373;
  wire n12374;
  wire n12375;
  wire n12376;
  wire n12377;
  wire n12378;
  wire n12379;
  wire n12380;
  wire n12381;
  wire n12382;
  wire n12383;
  wire n12384;
  wire n12385;
  wire n12386;
  wire n12387;
  wire n12388;
  wire n12389;
  wire n12390;
  wire n12391;
  wire n12392;
  wire n12393;
  wire n12394;
  wire n12395;
  wire n12396;
  wire n12397;
  wire n12398;
  wire n12399;
  wire n12400;
  wire n12401;
  wire n12402;
  wire n12403;
  wire [17:0] n12404;
  assign noise = n12300; //(module output)
  assign pgout = n12303; //(module output)
  assign ss_rdata = n12295; //(module output)
  assign ss_initialized = n12297; //(module output)
  // upstream/rtl/VM2413/phasegenerator:107
  assign memwr = n12304; // (signal)
  // upstream/rtl/VM2413/phasegenerator:108
  assign memout = mem_n12286; // (signal)
  // upstream/rtl/VM2413/phasegenerator:108
  assign memin = n12307; // (signal)
  // upstream/rtl/VM2413/phasegenerator:111
  assign pmcount = n12308; // (signal)
  // upstream/rtl/VM2413/phasegenerator:113
  assign ss_local_data = n12309;
  initial
    n12309 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/phasegenerator:114
  assign ss_mem_data = mem_n12287; // (signal)
  // upstream/rtl/VM2413/phasegenerator:115
  assign ss_mem_ready = mem_n12288; // (signal)
  // upstream/rtl/VM2413/phasegenerator:121
  assign n11993_lastkey = n12310;
  // upstream/rtl/VM2413/phasegenerator:123
  assign n11993_noise14 = n12311;
  // upstream/rtl/VM2413/phasegenerator:124
  assign n11993_noise17 = n12312;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12010 = ss_read | ss_write;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12011 = n12010 & ss_hold;
  // upstream/rtl/VM2413/phasegenerator:163
  assign n12012 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/phasegenerator:164
  assign n12014 = n12012 == 32'b00000000000000000000000001011101;
  // upstream/rtl/VM2413/phasegenerator:168
  assign n12016 = n12012 == 32'b00000000000000000000000001011110;
  // upstream/rtl/VM2413/phasegenerator:171
  assign n12018 = n12012 == 32'b00000000000000000000000001011111;
  // upstream/rtl/VM2413/phasegenerator:163
  assign n12019 = {n12018, n12016, n12014};
  // upstream/rtl/VM2413/phasegenerator:121
  assign n12020 = n11993_lastkey[0]; // extract
  // upstream/rtl/VM2413/phasegenerator:163
  always @*
    case (n12019)
      3'b100: n12022 = n12020;
      3'b010: n12022 = n12300;
      3'b001: n12022 = memwr;
      default: n12022 = 1'b0;
    endcase
  // upstream/rtl/VM2413/phasegenerator:108
  assign n12023 = memin[16:0]; // extract
  // upstream/rtl/VM2413/phasegenerator:58
  assign n12024 = n12303[16:0]; // extract
  // upstream/rtl/VM2413/phasegenerator:121
  assign n12025 = n11993_lastkey[17:1]; // extract
  // upstream/rtl/VM2413/phasegenerator:163
  always @*
    case (n12019)
      3'b100: n12027 = n12025;
      3'b010: n12027 = n12024;
      3'b001: n12027 = n12023;
      default: n12027 = 17'b00000000000000000;
    endcase
  // upstream/rtl/VM2413/phasegenerator:108
  assign n12028 = memin[17]; // extract
  // upstream/rtl/VM2413/phasegenerator:58
  assign n12029 = n12303[17]; // extract
  // upstream/rtl/VM2413/phasegenerator:163
  always @*
    case (n12019)
      3'b100: n12031 = n11993_noise14;
      3'b010: n12031 = n12029;
      3'b001: n12031 = n12028;
      default: n12031 = 1'b0;
    endcase
  // upstream/rtl/VM2413/phasegenerator:111
  assign n12032 = pmcount[0]; // extract
  // upstream/rtl/VM2413/phasegenerator:163
  always @*
    case (n12019)
      3'b100: n12034 = n11993_noise17;
      3'b010: n12034 = 1'b0;
      3'b001: n12034 = n12032;
      default: n12034 = 1'b0;
    endcase
  // upstream/rtl/VM2413/phasegenerator:111
  assign n12035 = pmcount[12:1]; // extract
  // upstream/rtl/VM2413/phasegenerator:163
  always @*
    case (n12019)
      3'b100: n12037 = 12'b000000000000;
      3'b010: n12037 = 12'b000000000000;
      3'b001: n12037 = n12035;
      default: n12037 = 12'b000000000000;
    endcase
  // upstream/rtl/VM2413/phasegenerator:162
  assign n12038 = {n12037, n12034, n12031, n12027, n12022};
  // upstream/rtl/VM2413/phasegenerator:162
  assign n12040 = ss_read ? n12038 : 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/phasegenerator:178
  assign n12041 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/phasegenerator:180
  assign n12042 = ss_wdata[0]; // extract
  // upstream/rtl/VM2413/phasegenerator:182
  assign n12043 = ss_wdata[18:1]; // extract
  // upstream/rtl/VM2413/phasegenerator:184
  assign n12044 = ss_wdata[31:19]; // extract
  // upstream/rtl/VM2413/phasegenerator:179
  assign n12046 = n12041 == 32'b00000000000000000000000001011101;
  // upstream/rtl/VM2413/phasegenerator:187
  assign n12047 = ss_wdata[0]; // extract
  // upstream/rtl/VM2413/phasegenerator:189
  assign n12048 = ss_wdata[18:1]; // extract
  // upstream/rtl/VM2413/phasegenerator:186
  assign n12050 = n12041 == 32'b00000000000000000000000001011110;
  // upstream/rtl/VM2413/phasegenerator:192
  assign n12051 = ss_wdata[17:0]; // extract
  // upstream/rtl/VM2413/phasegenerator:194
  assign n12052 = ss_wdata[18]; // extract
  // upstream/rtl/VM2413/phasegenerator:196
  assign n12053 = ss_wdata[19]; // extract
  // upstream/rtl/VM2413/phasegenerator:191
  assign n12055 = n12041 == 32'b00000000000000000000000001011111;
  // upstream/rtl/VM2413/phasegenerator:178
  assign n12056 = {n12055, n12050, n12046};
  // upstream/rtl/VM2413/phasegenerator:178
  always @*
    case (n12056)
      3'b100: n12057 = n12300;
      3'b010: n12057 = n12047;
      3'b001: n12057 = n12300;
      default: n12057 = n12300;
    endcase
  // upstream/rtl/VM2413/phasegenerator:178
  always @*
    case (n12056)
      3'b100: n12058 = n12303;
      3'b010: n12058 = n12048;
      3'b001: n12058 = n12303;
      default: n12058 = n12303;
    endcase
  // upstream/rtl/VM2413/phasegenerator:178
  always @*
    case (n12056)
      3'b100: n12059 = memwr;
      3'b010: n12059 = memwr;
      3'b001: n12059 = n12042;
      default: n12059 = memwr;
    endcase
  // upstream/rtl/VM2413/phasegenerator:178
  always @*
    case (n12056)
      3'b100: n12060 = memin;
      3'b010: n12060 = memin;
      3'b001: n12060 = n12043;
      default: n12060 = memin;
    endcase
  // upstream/rtl/VM2413/phasegenerator:178
  always @*
    case (n12056)
      3'b100: n12061 = pmcount;
      3'b010: n12061 = pmcount;
      3'b001: n12061 = n12044;
      default: n12061 = pmcount;
    endcase
  // upstream/rtl/VM2413/phasegenerator:178
  always @*
    case (n12056)
      3'b100: n12062 = n12051;
      3'b010: n12062 = n11993_lastkey;
      3'b001: n12062 = n11993_lastkey;
      default: n12062 = n11993_lastkey;
    endcase
  // upstream/rtl/VM2413/phasegenerator:178
  always @*
    case (n12056)
      3'b100: n12063 = n12052;
      3'b010: n12063 = n11993_noise14;
      3'b001: n12063 = n11993_noise14;
      default: n12063 = n11993_noise14;
    endcase
  // upstream/rtl/VM2413/phasegenerator:178
  always @*
    case (n12056)
      3'b100: n12064 = n12053;
      3'b010: n12064 = n11993_noise17;
      3'b001: n12064 = n11993_noise17;
      default: n12064 = n11993_noise17;
    endcase
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12073 = n12089 ? n12057 : n12300;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12074 = n12090 ? n12058 : n12303;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12075 = n12091 ? n12059 : memwr;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12076 = n12092 ? n12060 : memin;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12077 = n12093 ? n12061 : pmcount;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12078 = n12094 ? n12062 : n11993_lastkey;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12079 = n12095 ? n12063 : n11993_noise14;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12080 = n12096 ? n12064 : n11993_noise17;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12089 = ss_write & n12011;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12090 = ss_write & n12011;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12091 = ss_write & n12011;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12092 = ss_write & n12011;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12093 = ss_write & n12011;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12094 = ss_write & n12011;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12095 = ss_write & n12011;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12096 = ss_write & n12011;
  // upstream/rtl/VM2413/phasegenerator:152
  assign n12106 = n12011 ? n12040 : 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12108 = ~ss_hold;
  // upstream/rtl/VM2413/phasegenerator:206
  assign n12109 = n12079 ^ n12080;
  // upstream/rtl/VM2413/phasegenerator:208
  assign n12111 = stage == 2'b00;
  // upstream/rtl/VM2413/phasegenerator:212
  assign n12113 = stage == 2'b01;
  // upstream/rtl/VM2413/phasegenerator:216
  assign n12115 = stage == 2'b10;
  // upstream/rtl/VM2413/phasegenerator:219
  assign n12117 = slot == 5'b00000;
  // upstream/rtl/VM2413/phasegenerator:220
  assign n12120 = pmcount + 13'b0000000000001;
  // upstream/rtl/VM2413/phasegenerator:216
  assign n12121 = n12193 ? n12120 : n12077;
  // upstream/rtl/VM2413/phasegenerator:224
  assign n12128 = {5'b0, fnum};  // uext
  // upstream/rtl/VM2413/phasegenerator:224
  assign n12129 = {9'b0, n12315};  // uext
  // upstream/rtl/VM2413/phasegenerator:224
  assign n12130 = n12128 * n12129; // umul
  // upstream/rtl/VM2413/phasegenerator:224
  assign n12132 = {8'b00000000, n12130};
  // upstream/rtl/VM2413/phasegenerator:224
  assign n12133 = n12132 << blk;
  // upstream/rtl/VM2413/phasegenerator:224
  assign n12134 = n12133[19:2]; // extract
  // upstream/rtl/VM2413/phasegenerator:227
  assign n12135 = pmcount[12:11]; // extract
  // upstream/rtl/VM2413/phasegenerator:229
  assign n12137 = n12134 >> 3'b111;
  // upstream/rtl/VM2413/phasegenerator:229
  assign n12138 = n12134 + n12137;
  // upstream/rtl/VM2413/phasegenerator:228
  assign n12140 = n12135 == 2'b01;
  // upstream/rtl/VM2413/phasegenerator:231
  assign n12142 = n12134 >> 3'b111;
  // upstream/rtl/VM2413/phasegenerator:231
  assign n12143 = n12134 - n12142;
  // upstream/rtl/VM2413/phasegenerator:230
  assign n12145 = n12135 == 2'b11;
  // upstream/rtl/VM2413/phasegenerator:227
  assign n12146 = {n12145, n12140};
  // upstream/rtl/VM2413/phasegenerator:227
  always @*
    case (n12146)
      2'b10: n12147 = n12143;
      2'b01: n12147 = n12138;
      default: n12147 = n12134;
    endcase
  // upstream/rtl/VM2413/phasegenerator:226
  assign n12148 = pm ? n12147 : n12134;
  // upstream/rtl/VM2413/phasegenerator:237
  assign n12152 = ~n12322;
  // upstream/rtl/VM2413/phasegenerator:237
  assign n12153 = key & n12152;
  // upstream/rtl/VM2413/phasegenerator:237
  assign n12154 = ~rhythm;
  // upstream/rtl/VM2413/phasegenerator:237
  assign n12156 = slot != 5'b01110;
  // upstream/rtl/VM2413/phasegenerator:237
  assign n12158 = slot != 5'b10001;
  // upstream/rtl/VM2413/phasegenerator:237
  assign n12159 = n12158 & n12156;
  // upstream/rtl/VM2413/phasegenerator:237
  assign n12160 = n12154 | n12159;
  // upstream/rtl/VM2413/phasegenerator:237
  assign n12161 = n12160 & n12153;
  // upstream/rtl/VM2413/phasegenerator:240
  assign n12162 = memout + n12148;
  // upstream/rtl/VM2413/phasegenerator:237
  assign n12164 = n12161 ? 18'b000000000000000000 : n12162;
  // upstream/rtl/VM2413/phasegenerator:245
  assign n12169 = slot == 5'b01110;
  // upstream/rtl/VM2413/phasegenerator:246
  assign n12170 = memout[15:10]; // extract
  // upstream/rtl/VM2413/phasegenerator:247
  assign n12176 = slot == 5'b10001;
  // upstream/rtl/VM2413/phasegenerator:248
  assign n12177 = memout[13:11]; // extract
  // upstream/rtl/VM2413/phasegenerator:247
  assign n12182 = n12176 ? n12319 : n12080;
  // upstream/rtl/VM2413/phasegenerator:216
  assign n12183 = n12196 ? n12317 : n12079;
  // upstream/rtl/VM2413/phasegenerator:245
  assign n12184 = n12169 ? n12080 : n12182;
  // upstream/rtl/VM2413/phasegenerator:255
  assign n12186 = stage == 2'b11;
  // upstream/rtl/VM2413/phasegenerator:255
  assign n12188 = n12186 ? 1'b0 : n12075;
  // upstream/rtl/VM2413/phasegenerator:216
  assign n12189 = n12115 ? memout : n12074;
  // upstream/rtl/VM2413/phasegenerator:216
  assign n12191 = n12115 ? 1'b1 : n12188;
  // upstream/rtl/VM2413/phasegenerator:216
  assign n12192 = n12115 ? n12164 : n12076;
  // upstream/rtl/VM2413/phasegenerator:216
  assign n12193 = n12117 & n12115;
  // upstream/rtl/VM2413/phasegenerator:216
  assign n12194 = n12115 ? n12404 : n12078;
  // upstream/rtl/VM2413/phasegenerator:216
  assign n12196 = n12169 & n12115;
  // upstream/rtl/VM2413/phasegenerator:216
  assign n12197 = n12115 ? n12184 : n12080;
  // upstream/rtl/VM2413/phasegenerator:212
  assign n12199 = n12113 ? n12074 : n12189;
  // upstream/rtl/VM2413/phasegenerator:212
  assign n12200 = n12113 ? n12075 : n12191;
  // upstream/rtl/VM2413/phasegenerator:212
  assign n12201 = n12113 ? n12076 : n12192;
  // upstream/rtl/VM2413/phasegenerator:212
  assign n12202 = n12113 ? n12077 : n12121;
  // upstream/rtl/VM2413/phasegenerator:212
  assign n12203 = n12113 ? n12078 : n12194;
  // upstream/rtl/VM2413/phasegenerator:212
  assign n12205 = n12113 ? n12079 : n12183;
  // upstream/rtl/VM2413/phasegenerator:212
  assign n12206 = n12113 ? n12080 : n12197;
  // upstream/rtl/VM2413/phasegenerator:208
  assign n12208 = n12111 ? n12074 : n12199;
  // upstream/rtl/VM2413/phasegenerator:208
  assign n12210 = n12111 ? 1'b0 : n12200;
  // upstream/rtl/VM2413/phasegenerator:208
  assign n12211 = n12111 ? n12076 : n12201;
  // upstream/rtl/VM2413/phasegenerator:208
  assign n12212 = n12111 ? n12077 : n12202;
  // upstream/rtl/VM2413/phasegenerator:208
  assign n12213 = n12111 ? n12078 : n12203;
  // upstream/rtl/VM2413/phasegenerator:208
  assign n12215 = n12111 ? n12079 : n12205;
  // upstream/rtl/VM2413/phasegenerator:208
  assign n12216 = n12111 ? n12080 : n12206;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12218 = n12228 ? n12109 : n12073;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12219 = n12229 ? n12208 : n12074;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12220 = n12230 ? n12210 : n12075;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12221 = n12231 ? n12211 : n12076;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12222 = n12232 ? n12212 : n12077;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12223 = n12233 ? n12213 : n12078;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12225 = n12235 ? n12215 : n12079;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12226 = n12236 ? n12216 : n12080;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12228 = clkena & n12108;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12229 = clkena & n12108;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12230 = clkena & n12108;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12231 = clkena & n12108;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12232 = clkena & n12108;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12233 = clkena & n12108;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12235 = clkena & n12108;
  // upstream/rtl/VM2413/phasegenerator:203
  assign n12236 = clkena & n12108;
  // upstream/rtl/VM2413/phasegenerator:268
  phasememory_Brtl mem (
    .clk(clk),
    .reset(reset),
    .slot(slot),
    .memwr(memwr),
    .memin(memin),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .memout(mem_n12286),
    .ss_rdata(mem_n12287),
    .ss_initialized(mem_n12288));
  // upstream/rtl/VM2413/phasegenerator:271
  assign n12295 = ss_local_data | ss_mem_data;
  // upstream/rtl/VM2413/phasegenerator:272
  assign n12297 = 1'b1 & ss_mem_ready;
  // upstream/rtl/VM2413/phasegenerator:57
  assign n12298 = ~reset;
  // upstream/rtl/VM2413/phasegenerator:149
  assign n12299 = n12298 ? n12218 : n12300;
  // upstream/rtl/VM2413/phasegenerator:149
  always @(posedge clk)
    n12300 <= n12299;
  // upstream/rtl/VM2413/phasegenerator:58
  assign n12301 = ~reset;
  // upstream/rtl/VM2413/phasegenerator:149
  assign n12302 = n12301 ? n12219 : n12303;
  // upstream/rtl/VM2413/phasegenerator:149
  always @(posedge clk)
    n12303 <= n12302;
  // upstream/rtl/VM2413/phasegenerator:149
  always @(posedge clk or posedge reset)
    if (reset)
      n12304 <= 1'b0;
    else
      n12304 <= n12220;
  // upstream/rtl/VM2413/phasegenerator:108
  assign n12305 = ~reset;
  // upstream/rtl/VM2413/phasegenerator:149
  assign n12306 = n12305 ? n12221 : memin;
  // upstream/rtl/VM2413/phasegenerator:149
  always @(posedge clk)
    n12307 <= n12306;
  // upstream/rtl/VM2413/phasegenerator:149
  always @(posedge clk or posedge reset)
    if (reset)
      n12308 <= 13'b0000000000000;
    else
      n12308 <= n12222;
  // upstream/rtl/VM2413/phasegenerator:149
  always @(posedge clk or posedge reset)
    if (reset)
      n12309 <= 32'b00000000000000000000000000000000;
    else
      n12309 <= n12106;
  // upstream/rtl/VM2413/phasegenerator:149
  always @(posedge clk or posedge reset)
    if (reset)
      n12310 <= 18'b000000000000000000;
    else
      n12310 <= n12223;
  // upstream/rtl/VM2413/phasegenerator:149
  always @(posedge clk or posedge reset)
    if (reset)
      n12311 <= 1'b0;
    else
      n12311 <= n12225;
  // upstream/rtl/VM2413/phasegenerator:149
  always @(posedge clk or posedge reset)
    if (reset)
      n12312 <= 1'b0;
    else
      n12312 <= n12226;
  // upstream/rtl/VM2413/phasegenerator:224
  reg [4:0] n12313[15:0] ; // memory
  initial begin
    n12313[15] = 5'b11110;
    n12313[14] = 5'b11110;
    n12313[13] = 5'b11000;
    n12313[12] = 5'b11000;
    n12313[11] = 5'b10100;
    n12313[10] = 5'b10100;
    n12313[9] = 5'b10010;
    n12313[8] = 5'b10000;
    n12313[7] = 5'b01110;
    n12313[6] = 5'b01100;
    n12313[5] = 5'b01010;
    n12313[4] = 5'b01000;
    n12313[3] = 5'b00110;
    n12313[2] = 5'b00100;
    n12313[1] = 5'b00010;
    n12313[0] = 5'b00001;
    end
  assign n12315 = n12313[ml];
  // upstream/rtl/VM2413/phasegenerator:224
  // upstream/rtl/VM2413/phasegenerator:224
  reg n12316[63:0] ; // memory
  initial begin
    n12316[63] = 1'b1;
    n12316[62] = 1'b0;
    n12316[61] = 1'b0;
    n12316[60] = 1'b0;
    n12316[59] = 1'b1;
    n12316[58] = 1'b0;
    n12316[57] = 1'b0;
    n12316[56] = 1'b0;
    n12316[55] = 1'b1;
    n12316[54] = 1'b0;
    n12316[53] = 1'b0;
    n12316[52] = 1'b0;
    n12316[51] = 1'b1;
    n12316[50] = 1'b0;
    n12316[49] = 1'b0;
    n12316[48] = 1'b0;
    n12316[47] = 1'b1;
    n12316[46] = 1'b0;
    n12316[45] = 1'b0;
    n12316[44] = 1'b0;
    n12316[43] = 1'b1;
    n12316[42] = 1'b0;
    n12316[41] = 1'b0;
    n12316[40] = 1'b0;
    n12316[39] = 1'b1;
    n12316[38] = 1'b0;
    n12316[37] = 1'b0;
    n12316[36] = 1'b0;
    n12316[35] = 1'b1;
    n12316[34] = 1'b0;
    n12316[33] = 1'b0;
    n12316[32] = 1'b1;
    n12316[31] = 1'b0;
    n12316[30] = 1'b0;
    n12316[29] = 1'b0;
    n12316[28] = 1'b1;
    n12316[27] = 1'b0;
    n12316[26] = 1'b0;
    n12316[25] = 1'b0;
    n12316[24] = 1'b1;
    n12316[23] = 1'b0;
    n12316[22] = 1'b0;
    n12316[21] = 1'b0;
    n12316[20] = 1'b1;
    n12316[19] = 1'b0;
    n12316[18] = 1'b0;
    n12316[17] = 1'b0;
    n12316[16] = 1'b1;
    n12316[15] = 1'b0;
    n12316[14] = 1'b0;
    n12316[13] = 1'b0;
    n12316[12] = 1'b1;
    n12316[11] = 1'b0;
    n12316[10] = 1'b0;
    n12316[9] = 1'b0;
    n12316[8] = 1'b1;
    n12316[7] = 1'b0;
    n12316[6] = 1'b0;
    n12316[5] = 1'b0;
    n12316[4] = 1'b1;
    n12316[3] = 1'b0;
    n12316[2] = 1'b0;
    n12316[1] = 1'b0;
    n12316[0] = 1'b0;
    end
  assign n12317 = n12316[n12170];
  // upstream/rtl/VM2413/phasegenerator:246
  // upstream/rtl/VM2413/phasegenerator:246
  reg n12318[7:0] ; // memory
  initial begin
    n12318[7] = 1'b0;
    n12318[6] = 1'b0;
    n12318[5] = 1'b0;
    n12318[4] = 1'b0;
    n12318[3] = 1'b1;
    n12318[2] = 1'b0;
    n12318[1] = 1'b1;
    n12318[0] = 1'b0;
    end
  assign n12319 = n12318[n12177];
  // upstream/rtl/VM2413/phasegenerator:248
  // upstream/rtl/VM2413/phasegenerator:237
  assign n12321 = {14'bX, n12078};
  // upstream/rtl/VM2413/phasegenerator:237
  assign n12322 = n12321[slot * 1 +: 1]; //(Bmux)
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12323 = slot[4]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12324 = ~n12323;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12325 = slot[3]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12326 = ~n12325;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12327 = n12324 & n12326;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12328 = n12324 & n12325;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12329 = n12323 & n12326;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12330 = slot[2]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12331 = ~n12330;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12332 = n12327 & n12331;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12333 = n12327 & n12330;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12334 = n12328 & n12331;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12335 = n12328 & n12330;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12336 = n12329 & n12331;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12337 = slot[1]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12338 = ~n12337;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12339 = n12332 & n12338;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12340 = n12332 & n12337;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12341 = n12333 & n12338;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12342 = n12333 & n12337;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12343 = n12334 & n12338;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12344 = n12334 & n12337;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12345 = n12335 & n12338;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12346 = n12335 & n12337;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12347 = n12336 & n12338;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12348 = slot[0]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12349 = ~n12348;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12350 = n12339 & n12349;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12351 = n12339 & n12348;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12352 = n12340 & n12349;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12353 = n12340 & n12348;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12354 = n12341 & n12349;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12355 = n12341 & n12348;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12356 = n12342 & n12349;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12357 = n12342 & n12348;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12358 = n12343 & n12349;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12359 = n12343 & n12348;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12360 = n12344 & n12349;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12361 = n12344 & n12348;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12362 = n12345 & n12349;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12363 = n12345 & n12348;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12364 = n12346 & n12349;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12365 = n12346 & n12348;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12366 = n12347 & n12349;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12367 = n12347 & n12348;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12368 = n12078[0]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12369 = n12350 ? key : n12368;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12370 = n12078[1]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12371 = n12351 ? key : n12370;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12372 = n12078[2]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12373 = n12352 ? key : n12372;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12374 = n12078[3]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12375 = n12353 ? key : n12374;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12376 = n12078[4]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12377 = n12354 ? key : n12376;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12378 = n12078[5]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12379 = n12355 ? key : n12378;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12380 = n12078[6]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12381 = n12356 ? key : n12380;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12382 = n12078[7]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12383 = n12357 ? key : n12382;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12384 = n12078[8]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12385 = n12358 ? key : n12384;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12386 = n12078[9]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12387 = n12359 ? key : n12386;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12388 = n12078[10]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12389 = n12360 ? key : n12388;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12390 = n12078[11]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12391 = n12361 ? key : n12390;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12392 = n12078[12]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12393 = n12362 ? key : n12392;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12394 = n12078[13]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12395 = n12363 ? key : n12394;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12396 = n12078[14]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12397 = n12364 ? key : n12396;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12398 = n12078[15]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12399 = n12365 ? key : n12398;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12400 = n12078[16]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12401 = n12366 ? key : n12400;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12402 = n12078[17]; // extract
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12403 = n12367 ? key : n12402;
  // upstream/rtl/VM2413/phasegenerator:242
  assign n12404 = {n12403, n12401, n12399, n12397, n12395, n12393, n12391, n12389, n12387, n12385, n12383, n12381, n12379, n12377, n12375, n12373, n12371, n12369};
endmodule
