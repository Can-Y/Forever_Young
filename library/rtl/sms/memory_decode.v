// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module memory_decode_Brtl
  (input  gg,
   input  mapper_evolution,
   input  gg_bios_en,
   input  bios_en,
   input  ext_bios_sel,
   input  ext_bios_loaded,
   input  dbr,
   input  bootloader_n,
   input  ext_gg_bios_loaded,
   input  mapper_dahjee_a,
   input  use_zem,
   input  mapper_4pak,
   input  mapper_codies,
   input  systeme,
   input  sc3000_en,
   input  sc_multicart_en,
   input  mapper_linear,
   input  mapper_janggun,
   input  [15:0] a,
   input  [2:0] media_control,
   input  [7:0] bank0,
   input  [7:0] bank1,
   input  [7:0] bank2,
   input  [7:0] bank3,
   input  [7:0] nem_bank0,
   input  [3:0] rom_bank,
   input  [6:0] sc_multicart_page,
   input  [5:0] jang_bank1,
   input  [5:0] jang_bank2,
   input  [5:0] jang_bank3,
   input  [5:0] jang_bank4,
   output cart_precedence_out,
   output cart_memory_selected_out,
   output dahjee_cart_access_out,
   output [21:0] rom_a_i_out);
  wire cart_precedence;
  wire cart_memory_selected;
  wire dahjee_cart_access;
  wire [21:0] rom_a_i;
  wire n6148;
  wire n6149;
  wire n6150;
  wire n6151;
  wire n6152;
  wire n6153;
  wire n6154;
  wire n6155;
  wire n6156;
  wire n6157;
  wire n6158;
  wire n6159;
  wire n6160;
  wire n6163;
  wire n6164;
  wire [1:0] n6165;
  wire n6167;
  wire n6168;
  wire n6169;
  wire n6170;
  wire n6171;
  wire [1:0] n6172;
  wire n6174;
  wire n6175;
  wire n6176;
  wire n6177;
  wire n6178;
  wire n6179;
  wire n6180;
  wire n6182;
  wire n6183;
  wire n6184;
  wire n6185;
  wire n6186;
  wire n6187;
  wire n6188;
  wire n6189;
  wire n6190;
  wire n6191;
  wire n6192;
  wire n6193;
  wire n6194;
  wire n6195;
  wire n6196;
  wire n6197;
  wire n6198;
  wire n6199;
  wire n6201;
  wire [12:0] n6202;
  wire [1:0] n6205;
  wire [7:0] n6207;
  wire n6208;
  wire [8:0] n6209;
  wire n6211;
  wire [2:0] n6212;
  wire [8:0] n6214;
  reg [8:0] n6215;
  wire [1:0] n6216;
  wire n6217;
  wire n6218;
  wire [2:0] n6220;
  wire n6221;
  wire [2:0] n6222;
  wire [2:0] n6223;
  wire [8:0] n6225;
  wire n6227;
  wire n6229;
  wire n6230;
  wire [8:0] n6232;
  wire n6234;
  wire [8:0] n6236;
  wire n6238;
  wire [8:0] n6240;
  wire n6242;
  wire [8:0] n6244;
  wire n6246;
  wire [2:0] n6247;
  wire [8:0] n6249;
  wire [4:0] n6250;
  reg [8:0] n6251;
  wire n6252;
  wire [2:0] n6253;
  wire [8:0] n6255;
  wire n6257;
  wire n6260;
  wire [8:0] n6262;
  wire n6264;
  wire [8:0] n6266;
  wire n6268;
  wire [8:0] n6270;
  wire n6272;
  wire [8:0] n6274;
  wire n6276;
  wire [2:0] n6277;
  wire [8:0] n6279;
  wire [5:0] n6280;
  reg [8:0] n6281;
  wire n6282;
  wire [1:0] n6283;
  wire n6285;
  wire n6287;
  wire [1:0] n6288;
  reg [7:0] n6289;
  wire n6290;
  wire [1:0] n6291;
  wire [3:0] n6292;
  wire n6294;
  wire n6295;
  wire n6296;
  wire [7:0] n6298;
  wire n6300;
  wire n6302;
  wire [1:0] n6303;
  reg [7:0] n6304;
  wire [8:0] n6305;
  wire [8:0] n6306;
  wire [8:0] n6307;
  wire [8:0] n6308;
  wire [8:0] n6309;
  wire [8:0] n6310;
  wire [8:0] n6311;
  wire [8:0] n6312;
  wire [8:0] n6313;
  wire [8:0] n6314;
  wire [21:0] n6316;
  assign cart_precedence_out = cart_precedence; //(module output)
  assign cart_memory_selected_out = cart_memory_selected; //(module output)
  assign dahjee_cart_access_out = dahjee_cart_access; //(module output)
  assign rom_a_i_out = rom_a_i; //(module output)
  // upstream/rtl/memory_decode:46
  assign cart_precedence = n6160; // (signal)
  // upstream/rtl/memory_decode:47
  assign cart_memory_selected = n6180; // (signal)
  // upstream/rtl/memory_decode:48
  assign dahjee_cart_access = n6201; // (signal)
  // upstream/rtl/memory_decode:49
  assign rom_a_i = n6316; // (signal)
  // upstream/rtl/memory_decode:59
  assign n6148 = ~gg;
  // upstream/rtl/memory_decode:59
  assign n6149 = ~gg_bios_en;
  // upstream/rtl/memory_decode:59
  assign n6150 = n6149 & n6148;
  // upstream/rtl/memory_decode:59
  assign n6151 = bios_en & n6150;
  // upstream/rtl/memory_decode:60
  assign n6152 = ext_bios_sel & n6151;
  // upstream/rtl/memory_decode:60
  assign n6153 = ext_bios_loaded & n6152;
  // upstream/rtl/memory_decode:60
  assign n6154 = dbr & n6153;
  // upstream/rtl/memory_decode:61
  assign n6155 = ~bootloader_n;
  // upstream/rtl/memory_decode:61
  assign n6156 = n6155 & n6154;
  // upstream/rtl/memory_decode:61
  assign n6157 = media_control[1]; // extract
  // upstream/rtl/memory_decode:61
  assign n6158 = ~n6157;
  // upstream/rtl/memory_decode:61
  assign n6159 = n6158 & n6156;
  // upstream/rtl/memory_decode:59
  assign n6160 = n6159 ? 1'b1 : 1'b0;
  // upstream/rtl/memory_decode:69
  assign n6163 = ~bootloader_n;
  // upstream/rtl/memory_decode:70
  assign n6164 = ext_gg_bios_loaded & gg_bios_en;
  // upstream/rtl/memory_decode:70
  assign n6165 = a[15:14]; // extract
  // upstream/rtl/memory_decode:70
  assign n6167 = n6165 == 2'b00;
  // upstream/rtl/memory_decode:70
  assign n6168 = n6167 & n6164;
  // upstream/rtl/memory_decode:71
  assign n6169 = ~gg_bios_en;
  // upstream/rtl/memory_decode:71
  assign n6170 = ~cart_precedence;
  // upstream/rtl/memory_decode:71
  assign n6171 = n6170 & n6169;
  // upstream/rtl/memory_decode:72
  assign n6172 = a[15:14]; // extract
  // upstream/rtl/memory_decode:72
  assign n6174 = n6172 == 2'b00;
  // upstream/rtl/memory_decode:72
  assign n6175 = ext_bios_loaded & ext_bios_sel;
  // upstream/rtl/memory_decode:72
  assign n6176 = n6174 | n6175;
  // upstream/rtl/memory_decode:71
  assign n6177 = n6176 & n6171;
  // upstream/rtl/memory_decode:70
  assign n6178 = n6168 | n6177;
  // upstream/rtl/memory_decode:69
  assign n6179 = n6178 & n6163;
  // upstream/rtl/memory_decode:69
  assign n6180 = n6179 ? 1'b0 : n6199;
  // upstream/rtl/memory_decode:74
  assign n6182 = ~dbr;
  // upstream/rtl/memory_decode:74
  assign n6183 = ~gg;
  // upstream/rtl/memory_decode:74
  assign n6184 = ~gg_bios_en;
  // upstream/rtl/memory_decode:74
  assign n6185 = n6184 & n6183;
  // upstream/rtl/memory_decode:74
  assign n6186 = media_control[1]; // extract
  // upstream/rtl/memory_decode:74
  assign n6187 = n6186 & n6185;
  // upstream/rtl/memory_decode:75
  assign n6188 = ~mapper_evolution;
  // upstream/rtl/memory_decode:75
  assign n6189 = ~systeme;
  // upstream/rtl/memory_decode:75
  assign n6190 = n6189 & n6188;
  // upstream/rtl/memory_decode:75
  assign n6191 = ~sc3000_en;
  // upstream/rtl/memory_decode:75
  assign n6192 = n6191 & n6190;
  // upstream/rtl/memory_decode:76
  assign n6193 = ext_bios_sel & bios_en;
  // upstream/rtl/memory_decode:76
  assign n6194 = ext_bios_loaded & n6193;
  // upstream/rtl/memory_decode:75
  assign n6195 = n6192 | n6194;
  // upstream/rtl/memory_decode:74
  assign n6196 = n6195 & n6187;
  // upstream/rtl/memory_decode:74
  assign n6197 = n6182 | n6196;
  // upstream/rtl/memory_decode:73
  assign n6198 = n6197 & bootloader_n;
  // upstream/rtl/memory_decode:72
  assign n6199 = n6198 ? 1'b0 : 1'b1;
  // upstream/rtl/memory_decode:78
  assign n6201 = mapper_dahjee_a & cart_memory_selected;
  // upstream/rtl/memory_decode:81
  assign n6202 = a[12:0]; // extract
  // upstream/rtl/memory_decode:86
  assign n6205 = a[15:14]; // extract
  // upstream/rtl/memory_decode:88
  assign n6207 = {4'b0000, rom_bank};
  // upstream/rtl/memory_decode:88
  assign n6208 = a[13]; // extract
  // upstream/rtl/memory_decode:88
  assign n6209 = {n6207, n6208};
  // upstream/rtl/memory_decode:87
  assign n6211 = n6205 == 2'b10;
  // upstream/rtl/memory_decode:90
  assign n6212 = a[15:13]; // extract
  // upstream/rtl/memory_decode:90
  assign n6214 = {6'b000100, n6212};
  // upstream/rtl/memory_decode:86
  always @*
    case (n6211)
      1'b1: n6215 = n6209;
      default: n6215 = n6214;
    endcase
  // upstream/rtl/memory_decode:94
  assign n6216 = a[14:13]; // extract
  // upstream/rtl/memory_decode:95
  assign n6217 = sc3000_en | mapper_linear;
  // upstream/rtl/memory_decode:95
  assign n6218 = n6217 | dahjee_cart_access;
  // upstream/rtl/memory_decode:99
  assign n6220 = a[15:13]; // extract
  // upstream/rtl/memory_decode:100
  assign n6221 = bootloader_n & mapper_janggun;
  // upstream/rtl/memory_decode:101
  assign n6222 = a[15:13]; // extract
  // upstream/rtl/memory_decode:104
  assign n6223 = a[15:13]; // extract
  // upstream/rtl/memory_decode:104
  assign n6225 = {6'b000000, n6223};
  // upstream/rtl/memory_decode:102
  assign n6227 = n6222 == 3'b000;
  // upstream/rtl/memory_decode:102
  assign n6229 = n6222 == 3'b001;
  // upstream/rtl/memory_decode:102
  assign n6230 = n6227 | n6229;
  // upstream/rtl/memory_decode:106
  assign n6232 = {3'b000, jang_bank1};
  // upstream/rtl/memory_decode:105
  assign n6234 = n6222 == 3'b010;
  // upstream/rtl/memory_decode:108
  assign n6236 = {3'b000, jang_bank2};
  // upstream/rtl/memory_decode:107
  assign n6238 = n6222 == 3'b011;
  // upstream/rtl/memory_decode:110
  assign n6240 = {3'b000, jang_bank3};
  // upstream/rtl/memory_decode:109
  assign n6242 = n6222 == 3'b100;
  // upstream/rtl/memory_decode:112
  assign n6244 = {3'b000, jang_bank4};
  // upstream/rtl/memory_decode:111
  assign n6246 = n6222 == 3'b101;
  // upstream/rtl/memory_decode:114
  assign n6247 = a[15:13]; // extract
  // upstream/rtl/memory_decode:114
  assign n6249 = {6'b000000, n6247};
  // upstream/rtl/memory_decode:101
  assign n6250 = {n6246, n6242, n6238, n6234, n6230};
  // upstream/rtl/memory_decode:101
  always @*
    case (n6250)
      5'b10000: n6251 = n6244;
      5'b01000: n6251 = n6240;
      5'b00100: n6251 = n6236;
      5'b00010: n6251 = n6232;
      5'b00001: n6251 = n6225;
      default: n6251 = n6249;
    endcase
  // upstream/rtl/memory_decode:119
  assign n6252 = bootloader_n & use_zem;
  // upstream/rtl/memory_decode:120
  assign n6253 = a[15:13]; // extract
  // upstream/rtl/memory_decode:123
  assign n6255 = {1'b0, nem_bank0};
  // upstream/rtl/memory_decode:121
  assign n6257 = n6253 == 3'b000;
  // upstream/rtl/memory_decode:124
  assign n6260 = n6253 == 3'b001;
  // upstream/rtl/memory_decode:128
  assign n6262 = {1'b0, bank0};
  // upstream/rtl/memory_decode:127
  assign n6264 = n6253 == 3'b010;
  // upstream/rtl/memory_decode:130
  assign n6266 = {1'b0, bank1};
  // upstream/rtl/memory_decode:129
  assign n6268 = n6253 == 3'b011;
  // upstream/rtl/memory_decode:132
  assign n6270 = {1'b0, bank2};
  // upstream/rtl/memory_decode:131
  assign n6272 = n6253 == 3'b100;
  // upstream/rtl/memory_decode:134
  assign n6274 = {1'b0, bank3};
  // upstream/rtl/memory_decode:133
  assign n6276 = n6253 == 3'b101;
  // upstream/rtl/memory_decode:136
  assign n6277 = a[15:13]; // extract
  // upstream/rtl/memory_decode:136
  assign n6279 = {6'b000000, n6277};
  // upstream/rtl/memory_decode:120
  assign n6280 = {n6276, n6272, n6268, n6264, n6260, n6257};
  // upstream/rtl/memory_decode:120
  always @*
    case (n6280)
      6'b100000: n6281 = n6274;
      6'b010000: n6281 = n6270;
      6'b001000: n6281 = n6266;
      6'b000100: n6281 = n6262;
      6'b000010: n6281 = 9'b000000001;
      6'b000001: n6281 = n6255;
      default: n6281 = n6279;
    endcase
  // upstream/rtl/memory_decode:143
  assign n6282 = a[13]; // extract
  // upstream/rtl/memory_decode:144
  assign n6283 = a[15:14]; // extract
  // upstream/rtl/memory_decode:145
  assign n6285 = n6283 == 2'b00;
  // upstream/rtl/memory_decode:146
  assign n6287 = n6283 == 2'b01;
  // upstream/rtl/memory_decode:144
  assign n6288 = {n6287, n6285};
  // upstream/rtl/memory_decode:144
  always @*
    case (n6288)
      2'b10: n6289 = bank1;
      2'b01: n6289 = bank0;
      default: n6289 = bank2;
    endcase
  // upstream/rtl/memory_decode:150
  assign n6290 = a[13]; // extract
  // upstream/rtl/memory_decode:151
  assign n6291 = a[15:14]; // extract
  // upstream/rtl/memory_decode:154
  assign n6292 = a[13:10]; // extract
  // upstream/rtl/memory_decode:154
  assign n6294 = n6292 == 4'b0000;
  // upstream/rtl/memory_decode:154
  assign n6295 = ~mapper_codies;
  // upstream/rtl/memory_decode:154
  assign n6296 = n6295 & n6294;
  // upstream/rtl/memory_decode:154
  assign n6298 = n6296 ? 8'b00000000 : bank0;
  // upstream/rtl/memory_decode:152
  assign n6300 = n6291 == 2'b00;
  // upstream/rtl/memory_decode:160
  assign n6302 = n6291 == 2'b01;
  // upstream/rtl/memory_decode:151
  assign n6303 = {n6302, n6300};
  // upstream/rtl/memory_decode:151
  always @*
    case (n6303)
      2'b10: n6304 = bank1;
      2'b01: n6304 = n6298;
      default: n6304 = bank2;
    endcase
  // upstream/rtl/memory_decode:138
  assign n6305 = {n6304, n6290};
  // upstream/rtl/memory_decode:138
  assign n6306 = {n6289, n6282};
  // upstream/rtl/memory_decode:138
  assign n6307 = mapper_4pak ? n6306 : n6305;
  // upstream/rtl/memory_decode:119
  assign n6308 = n6252 ? n6281 : n6307;
  // upstream/rtl/memory_decode:100
  assign n6309 = n6221 ? n6251 : n6308;
  // upstream/rtl/memory_decode:95
  assign n6310 = {6'b000000, n6220};
  // upstream/rtl/memory_decode:95
  assign n6311 = n6218 ? n6310 : n6309;
  // upstream/rtl/memory_decode:92
  assign n6312 = {sc_multicart_page, n6216};
  // upstream/rtl/memory_decode:92
  assign n6313 = sc_multicart_en ? n6312 : n6311;
  // upstream/rtl/memory_decode:85
  assign n6314 = systeme ? n6215 : n6313;
  // upstream/rtl/memory_decode:49
  assign n6316 = {n6314, n6202};
endmodule
