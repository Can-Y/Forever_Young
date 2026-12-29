// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module video
  (input  clk,
   input  ce_pix,
   input  pal,
   input  border,
   input  ggres,
   input  mask_column,
   input  cut_mask,
   input  smode_M1,
   input  smode_M2,
   input  smode_M3,
   input  smode_M4,
   output [21:0] video_state_out,
   input  [21:0] video_state_in,
   input  video_state_set,
   output [8:0] x,
   output [8:0] y,
   output [7:0] vcounter_cpu,
   output hsync,
   output vsync,
   output hblank,
   output vblank);
  wire [8:0] hcount;
  wire [8:0] vcount;
  wire [8:0] vcounter_cpu_reg;
  wire hsync_reg;
  wire vsync_reg;
  wire hblank_reg;
  wire vblank_reg;
  wire [8:0] vbl_st;
  wire [8:0] vbl_end;
  wire [8:0] hbl_st;
  wire [8:0] hbl_end;
  wire [8:0] n18;
  wire [8:0] n19;
  wire n20;
  wire n21;
  wire [8:0] n22;
  wire n24;
  wire [8:0] n25;
  wire n27;
  wire n28;
  wire n29;
  wire [8:0] n30;
  wire n32;
  wire [8:0] n33;
  wire [8:0] n35;
  wire [8:0] n37;
  wire n38;
  wire [8:0] n39;
  wire n41;
  wire [8:0] n42;
  wire [8:0] n44;
  wire [8:0] n46;
  wire [8:0] n47;
  wire n49;
  wire [8:0] n50;
  wire [8:0] n52;
  wire [8:0] n54;
  wire [8:0] n55;
  wire [8:0] n56;
  wire n57;
  wire [8:0] n58;
  wire n60;
  wire [8:0] n61;
  wire [8:0] n63;
  wire [8:0] n65;
  wire n66;
  wire [8:0] n67;
  wire n69;
  wire [8:0] n70;
  wire [8:0] n72;
  wire [8:0] n74;
  wire [8:0] n75;
  wire n77;
  wire [8:0] n78;
  wire [8:0] n80;
  wire [8:0] n82;
  wire [8:0] n83;
  wire [8:0] n84;
  wire [8:0] n85;
  wire [8:0] n86;
  wire [8:0] n87;
  wire n89;
  wire n90;
  wire n92;
  wire [8:0] n94;
  wire [8:0] n96;
  wire n97;
  wire n99;
  wire [8:0] n101;
  wire [8:0] n103;
  wire n105;
  wire [8:0] n107;
  wire [8:0] n109;
  wire [8:0] n110;
  wire [8:0] n111;
  wire n112;
  wire n114;
  wire [8:0] n116;
  wire [8:0] n118;
  wire n119;
  wire n121;
  wire [8:0] n123;
  wire [8:0] n125;
  wire n127;
  wire [8:0] n129;
  wire [8:0] n131;
  wire [8:0] n132;
  wire [8:0] n133;
  wire [8:0] n134;
  wire [8:0] n135;
  wire n137;
  wire [8:0] n139;
  wire n140;
  wire n142;
  wire n144;
  wire n146;
  wire n148;
  wire n150;
  wire [8:0] n152;
  wire n153;
  wire n154;
  wire n156;
  wire n158;
  wire n160;
  wire n162;
  wire n164;
  wire [8:0] n166;
  wire n167;
  wire n169;
  wire n171;
  wire n173;
  wire n175;
  wire n177;
  wire [8:0] n179;
  wire n180;
  wire [8:0] n181;
  wire n182;
  wire [8:0] n183;
  wire n184;
  wire n185;
  wire n187;
  wire n189;
  wire n191;
  wire n193;
  wire n195;
  wire [8:0] n197;
  wire n198;
  wire n199;
  wire n201;
  wire n203;
  wire n205;
  wire n207;
  wire n209;
  wire [8:0] n211;
  wire n212;
  wire n214;
  wire n216;
  wire n218;
  wire n220;
  wire n222;
  wire [8:0] n224;
  wire n225;
  wire [8:0] n226;
  wire n227;
  wire [8:0] n228;
  wire n229;
  wire [8:0] n230;
  wire n231;
  wire [8:0] n232;
  wire n233;
  wire [8:0] n235;
  wire n237;
  wire [8:0] n239;
  wire n241;
  wire n243;
  wire n245;
  wire n247;
  wire [8:0] n248;
  wire n249;
  wire n250;
  wire n251;
  wire n252;
  wire [8:0] n253;
  wire [8:0] n254;
  wire [8:0] n255;
  wire n256;
  wire n257;
  wire [7:0] n264;
  wire [17:0] n265;
  wire [18:0] n266;
  wire [19:0] n267;
  wire [20:0] n268;
  wire [21:0] n269;
  wire n271;
  wire n272;
  wire [8:0] n273;
  wire n275;
  wire [8:0] n276;
  wire n278;
  wire [8:0] n279;
  wire n281;
  wire n282;
  wire [8:0] n283;
  wire [8:0] n285;
  wire n287;
  wire [8:0] n288;
  wire n291;
  wire [8:0] n292;
  wire n294;
  wire n295;
  wire n296;
  wire n297;
  wire n298;
  wire n299;
  wire n300;
  wire [8:0] n301;
  wire n303;
  wire n304;
  wire [8:0] n305;
  wire [8:0] n307;
  wire n310;
  wire n311;
  wire [8:0] n312;
  wire n314;
  wire n315;
  wire [8:0] n316;
  wire n319;
  wire n320;
  wire [8:0] n321;
  wire n323;
  wire n324;
  wire n325;
  wire n326;
  wire [8:0] n327;
  wire n329;
  wire n330;
  wire [8:0] n331;
  wire n336;
  wire n337;
  wire n338;
  wire n339;
  wire n341;
  wire n343;
  wire n344;
  wire n345;
  wire n347;
  wire n349;
  wire n350;
  wire n351;
  wire n352;
  wire n353;
  reg [8:0] n357;
  reg [8:0] n358;
  reg [8:0] n359;
  reg n360;
  reg n361;
  reg n362;
  reg n363;
  assign video_state_out = n269; //(module output)
  assign x = hcount; //(module output)
  assign y = vcount; //(module output)
  assign vcounter_cpu = n264; //(module output)
  assign hsync = hsync_reg; //(module output)
  assign vsync = vsync_reg; //(module output)
  assign hblank = hblank_reg; //(module output)
  assign vblank = vblank_reg; //(module output)
  // upstream/rtl/video:35
  assign hcount = n357;
  // upstream/rtl/video:36
  assign vcount = n358;
  // upstream/rtl/video:41
  assign vcounter_cpu_reg = n359;
  // upstream/rtl/video:43
  assign hsync_reg = n360;
  // upstream/rtl/video:44
  assign vsync_reg = n361;
  // upstream/rtl/video:45
  assign hblank_reg = n362;
  // upstream/rtl/video:46
  assign vblank_reg = n363;
  // upstream/rtl/video:48
  assign vbl_st = n273; // (signal)
  // upstream/rtl/video:48
  assign vbl_end = n292; // (signal)
  // upstream/rtl/video:49
  assign hbl_st = n312; // (signal)
  // upstream/rtl/video:49
  assign hbl_end = n321; // (signal)
  // upstream/rtl/video:56
  assign n18 = video_state_in[21:13]; // extract
  // upstream/rtl/video:57
  assign n19 = video_state_in[12:4]; // extract
  // upstream/rtl/video:58
  assign n20 = video_state_in[3]; // extract
  // upstream/rtl/video:59
  assign n21 = video_state_in[2]; // extract
  // upstream/rtl/video:62
  assign n22 = video_state_in[21:13]; // extract
  // upstream/rtl/video:62
  assign n24 = n22 == 9'b111100110;
  // upstream/rtl/video:63
  assign n25 = video_state_in[21:13]; // extract
  // upstream/rtl/video:63
  assign n27 = n25 == 9'b111100111;
  // upstream/rtl/video:62
  assign n28 = n24 | n27;
  // upstream/rtl/video:65
  assign n29 = smode_M2 & smode_M1;
  // upstream/rtl/video:66
  assign n30 = video_state_in[12:4]; // extract
  // upstream/rtl/video:66
  assign n32 = n30 == 9'b100000010;
  // upstream/rtl/video:69
  assign n33 = video_state_in[12:4]; // extract
  // upstream/rtl/video:69
  assign n35 = n33 + 9'b000000001;
  // upstream/rtl/video:66
  assign n37 = n32 ? 9'b111001010 : n35;
  // upstream/rtl/video:71
  assign n38 = smode_M2 & smode_M3;
  // upstream/rtl/video:72
  assign n39 = video_state_in[12:4]; // extract
  // upstream/rtl/video:72
  assign n41 = n39 == 9'b100001010;
  // upstream/rtl/video:75
  assign n42 = video_state_in[12:4]; // extract
  // upstream/rtl/video:75
  assign n44 = n42 + 9'b000000001;
  // upstream/rtl/video:72
  assign n46 = n41 ? 9'b111100010 : n44;
  // upstream/rtl/video:78
  assign n47 = video_state_in[12:4]; // extract
  // upstream/rtl/video:78
  assign n49 = n47 == 9'b011110010;
  // upstream/rtl/video:81
  assign n50 = video_state_in[12:4]; // extract
  // upstream/rtl/video:81
  assign n52 = n50 + 9'b000000001;
  // upstream/rtl/video:78
  assign n54 = n49 ? 9'b110111010 : n52;
  // upstream/rtl/video:71
  assign n55 = n38 ? n46 : n54;
  // upstream/rtl/video:65
  assign n56 = n29 ? n37 : n55;
  // upstream/rtl/video:85
  assign n57 = smode_M2 & smode_M1;
  // upstream/rtl/video:86
  assign n58 = video_state_in[12:4]; // extract
  // upstream/rtl/video:86
  assign n60 = n58 == 9'b011101010;
  // upstream/rtl/video:89
  assign n61 = video_state_in[12:4]; // extract
  // upstream/rtl/video:89
  assign n63 = n61 + 9'b000000001;
  // upstream/rtl/video:86
  assign n65 = n60 ? 9'b111100101 : n63;
  // upstream/rtl/video:91
  assign n66 = smode_M2 & smode_M3;
  // upstream/rtl/video:92
  assign n67 = video_state_in[12:4]; // extract
  // upstream/rtl/video:92
  assign n69 = n67 == 9'b100000101;
  // upstream/rtl/video:95
  assign n70 = video_state_in[12:4]; // extract
  // upstream/rtl/video:95
  assign n72 = n70 + 9'b000000001;
  // upstream/rtl/video:92
  assign n74 = n69 ? 9'b000000000 : n72;
  // upstream/rtl/video:98
  assign n75 = video_state_in[12:4]; // extract
  // upstream/rtl/video:98
  assign n77 = n75 == 9'b011011010;
  // upstream/rtl/video:101
  assign n78 = video_state_in[12:4]; // extract
  // upstream/rtl/video:101
  assign n80 = n78 + 9'b000000001;
  // upstream/rtl/video:98
  assign n82 = n77 ? 9'b111010101 : n80;
  // upstream/rtl/video:91
  assign n83 = n66 ? n74 : n82;
  // upstream/rtl/video:85
  assign n84 = n57 ? n65 : n83;
  // upstream/rtl/video:64
  assign n85 = pal ? n56 : n84;
  // upstream/rtl/video:106
  assign n86 = video_state_in[12:4]; // extract
  // upstream/rtl/video:62
  assign n87 = n28 ? n85 : n86;
  // upstream/rtl/video:110
  assign n89 = hcount == 9'b111100101;
  // upstream/rtl/video:112
  assign n90 = smode_M2 & smode_M1;
  // upstream/rtl/video:114
  assign n92 = vcount == 9'b100000010;
  // upstream/rtl/video:117
  assign n94 = vcount + 9'b000000001;
  // upstream/rtl/video:114
  assign n96 = n92 ? 9'b111001010 : n94;
  // upstream/rtl/video:120
  assign n97 = smode_M2 & smode_M3;
  // upstream/rtl/video:122
  assign n99 = vcount == 9'b100001010;
  // upstream/rtl/video:125
  assign n101 = vcount + 9'b000000001;
  // upstream/rtl/video:122
  assign n103 = n99 ? 9'b111100010 : n101;
  // upstream/rtl/video:130
  assign n105 = vcount == 9'b011110010;
  // upstream/rtl/video:133
  assign n107 = vcount + 9'b000000001;
  // upstream/rtl/video:130
  assign n109 = n105 ? 9'b110111010 : n107;
  // upstream/rtl/video:120
  assign n110 = n97 ? n103 : n109;
  // upstream/rtl/video:112
  assign n111 = n90 ? n96 : n110;
  // upstream/rtl/video:138
  assign n112 = smode_M2 & smode_M1;
  // upstream/rtl/video:140
  assign n114 = vcount == 9'b011101010;
  // upstream/rtl/video:143
  assign n116 = vcount + 9'b000000001;
  // upstream/rtl/video:140
  assign n118 = n114 ? 9'b111100101 : n116;
  // upstream/rtl/video:146
  assign n119 = smode_M2 & smode_M3;
  // upstream/rtl/video:148
  assign n121 = vcount == 9'b100000101;
  // upstream/rtl/video:151
  assign n123 = vcount + 9'b000000001;
  // upstream/rtl/video:148
  assign n125 = n121 ? 9'b000000000 : n123;
  // upstream/rtl/video:156
  assign n127 = vcount == 9'b011011010;
  // upstream/rtl/video:159
  assign n129 = vcount + 9'b000000001;
  // upstream/rtl/video:156
  assign n131 = n127 ? 9'b111010101 : n129;
  // upstream/rtl/video:146
  assign n132 = n119 ? n125 : n131;
  // upstream/rtl/video:138
  assign n133 = n112 ? n118 : n132;
  // upstream/rtl/video:111
  assign n134 = pal ? n111 : n133;
  // upstream/rtl/video:108
  assign n135 = n250 ? n134 : vcounter_cpu_reg;
  // upstream/rtl/video:165
  assign n137 = hcount == 9'b111100111;
  // upstream/rtl/video:166
  assign n139 = vcount + 9'b000000001;
  // upstream/rtl/video:169
  assign n140 = smode_M2 & smode_M1;
  // upstream/rtl/video:170
  assign n142 = vcount == 9'b100000010;
  // upstream/rtl/video:172
  assign n144 = vcount == 9'b111001101;
  // upstream/rtl/video:174
  assign n146 = vcount == 9'b111010000;
  // upstream/rtl/video:174
  assign n148 = n146 ? 1'b0 : vsync_reg;
  // upstream/rtl/video:172
  assign n150 = n144 ? 1'b1 : n148;
  // upstream/rtl/video:170
  assign n152 = n142 ? 9'b111001010 : n139;
  // upstream/rtl/video:170
  assign n153 = n142 ? vsync_reg : n150;
  // upstream/rtl/video:177
  assign n154 = smode_M2 & smode_M3;
  // upstream/rtl/video:178
  assign n156 = vcount == 9'b100001010;
  // upstream/rtl/video:180
  assign n158 = vcount == 9'b111100010;
  // upstream/rtl/video:182
  assign n160 = vcount == 9'b111100101;
  // upstream/rtl/video:182
  assign n162 = n160 ? 1'b0 : vsync_reg;
  // upstream/rtl/video:180
  assign n164 = n158 ? 1'b1 : n162;
  // upstream/rtl/video:178
  assign n166 = n156 ? 9'b111100010 : n139;
  // upstream/rtl/video:178
  assign n167 = n156 ? vsync_reg : n164;
  // upstream/rtl/video:187
  assign n169 = vcount == 9'b011110010;
  // upstream/rtl/video:189
  assign n171 = vcount == 9'b110111010;
  // upstream/rtl/video:191
  assign n173 = vcount == 9'b110111101;
  // upstream/rtl/video:191
  assign n175 = n173 ? 1'b0 : vsync_reg;
  // upstream/rtl/video:189
  assign n177 = n171 ? 1'b1 : n175;
  // upstream/rtl/video:187
  assign n179 = n169 ? 9'b110111010 : n139;
  // upstream/rtl/video:187
  assign n180 = n169 ? vsync_reg : n177;
  // upstream/rtl/video:177
  assign n181 = n154 ? n166 : n179;
  // upstream/rtl/video:177
  assign n182 = n154 ? n167 : n180;
  // upstream/rtl/video:169
  assign n183 = n140 ? n152 : n181;
  // upstream/rtl/video:169
  assign n184 = n140 ? n153 : n182;
  // upstream/rtl/video:197
  assign n185 = smode_M2 & smode_M1;
  // upstream/rtl/video:198
  assign n187 = vcount == 9'b011101010;
  // upstream/rtl/video:200
  assign n189 = vcount == 9'b111100111;
  // upstream/rtl/video:202
  assign n191 = vcount == 9'b111101010;
  // upstream/rtl/video:202
  assign n193 = n191 ? 1'b0 : vsync_reg;
  // upstream/rtl/video:200
  assign n195 = n189 ? 1'b1 : n193;
  // upstream/rtl/video:198
  assign n197 = n187 ? 9'b111100101 : n139;
  // upstream/rtl/video:198
  assign n198 = n187 ? vsync_reg : n195;
  // upstream/rtl/video:206
  assign n199 = smode_M2 & smode_M3;
  // upstream/rtl/video:207
  assign n201 = vcount == 9'b100000101;
  // upstream/rtl/video:209
  assign n203 = vcount == 9'b100000001;
  // upstream/rtl/video:211
  assign n205 = vcount == 9'b100000100;
  // upstream/rtl/video:211
  assign n207 = n205 ? 1'b0 : vsync_reg;
  // upstream/rtl/video:209
  assign n209 = n203 ? 1'b1 : n207;
  // upstream/rtl/video:207
  assign n211 = n201 ? 9'b000000000 : n139;
  // upstream/rtl/video:207
  assign n212 = n201 ? vsync_reg : n209;
  // upstream/rtl/video:216
  assign n214 = vcount == 9'b011011010;
  // upstream/rtl/video:218
  assign n216 = vcount == 9'b111010111;
  // upstream/rtl/video:220
  assign n218 = vcount == 9'b111011010;
  // upstream/rtl/video:220
  assign n220 = n218 ? 1'b0 : vsync_reg;
  // upstream/rtl/video:218
  assign n222 = n216 ? 1'b1 : n220;
  // upstream/rtl/video:216
  assign n224 = n214 ? 9'b111010101 : n139;
  // upstream/rtl/video:216
  assign n225 = n214 ? vsync_reg : n222;
  // upstream/rtl/video:206
  assign n226 = n199 ? n211 : n224;
  // upstream/rtl/video:206
  assign n227 = n199 ? n212 : n225;
  // upstream/rtl/video:197
  assign n228 = n185 ? n197 : n226;
  // upstream/rtl/video:197
  assign n229 = n185 ? n198 : n227;
  // upstream/rtl/video:167
  assign n230 = pal ? n183 : n228;
  // upstream/rtl/video:167
  assign n231 = pal ? n184 : n229;
  // upstream/rtl/video:108
  assign n232 = n249 ? n230 : vcount;
  // upstream/rtl/video:108
  assign n233 = n252 ? n231 : vsync_reg;
  // upstream/rtl/video:227
  assign n235 = hcount + 9'b000000001;
  // upstream/rtl/video:229
  assign n237 = hcount == 9'b100100111;
  // upstream/rtl/video:229
  assign n239 = n237 ? 9'b111010010 : n235;
  // upstream/rtl/video:232
  assign n241 = hcount == 9'b100011000;
  // upstream/rtl/video:234
  assign n243 = hcount == 9'b111011010;
  // upstream/rtl/video:234
  assign n245 = n243 ? 1'b0 : hsync_reg;
  // upstream/rtl/video:232
  assign n247 = n241 ? 1'b1 : n245;
  // upstream/rtl/video:108
  assign n248 = ce_pix ? n239 : hcount;
  // upstream/rtl/video:108
  assign n249 = n137 & ce_pix;
  // upstream/rtl/video:108
  assign n250 = n89 & ce_pix;
  // upstream/rtl/video:108
  assign n251 = ce_pix ? n247 : hsync_reg;
  // upstream/rtl/video:108
  assign n252 = n137 & ce_pix;
  // upstream/rtl/video:55
  assign n253 = video_state_set ? n18 : n248;
  // upstream/rtl/video:55
  assign n254 = video_state_set ? n19 : n232;
  // upstream/rtl/video:55
  assign n255 = video_state_set ? n87 : n135;
  // upstream/rtl/video:55
  assign n256 = video_state_set ? n20 : n251;
  // upstream/rtl/video:55
  assign n257 = video_state_set ? n21 : n233;
  // upstream/rtl/video:243
  assign n264 = vcounter_cpu_reg[7:0]; // extract
  // upstream/rtl/video:249
  assign n265 = {hcount, vcount};
  // upstream/rtl/video:249
  assign n266 = {n265, hsync_reg};
  // upstream/rtl/video:249
  assign n267 = {n266, vsync_reg};
  // upstream/rtl/video:249
  assign n268 = {n267, hblank_reg};
  // upstream/rtl/video:249
  assign n269 = {n268, vblank_reg};
  // upstream/rtl/video:251
  assign n271 = smode_M2 & smode_M1;
  // upstream/rtl/video:251
  assign n272 = ggres & n271;
  // upstream/rtl/video:251
  assign n273 = n272 ? 9'b010111000 : n276;
  // upstream/rtl/video:252
  assign n275 = smode_M2 & smode_M1;
  // upstream/rtl/video:252
  assign n276 = n275 ? 9'b011100000 : n279;
  // upstream/rtl/video:253
  assign n278 = smode_M2 & smode_M3;
  // upstream/rtl/video:253
  assign n279 = n278 ? 9'b011110000 : n283;
  // upstream/rtl/video:254
  assign n281 = ~pal;
  // upstream/rtl/video:254
  assign n282 = n281 & border;
  // upstream/rtl/video:254
  assign n283 = n282 ? 9'b011011000 : n285;
  // upstream/rtl/video:255
  assign n285 = border ? 9'b011110000 : n288;
  // upstream/rtl/video:256
  assign n287 = ~ggres;
  // upstream/rtl/video:256
  assign n288 = n287 ? 9'b011000000 : 9'b010101000;
  // upstream/rtl/video:259
  assign n291 = ggres & smode_M1;
  // upstream/rtl/video:259
  assign n292 = n291 ? 9'b000101000 : n301;
  // upstream/rtl/video:260
  assign n294 = smode_M2 & smode_M1;
  // upstream/rtl/video:260
  assign n295 = smode_M2 & smode_M3;
  // upstream/rtl/video:260
  assign n296 = n294 | n295;
  // upstream/rtl/video:260
  assign n297 = ~border;
  // upstream/rtl/video:260
  assign n298 = ~ggres;
  // upstream/rtl/video:260
  assign n299 = n298 & n297;
  // upstream/rtl/video:260
  assign n300 = n296 | n299;
  // upstream/rtl/video:260
  assign n301 = n300 ? 9'b000000000 : n305;
  // upstream/rtl/video:261
  assign n303 = ~pal;
  // upstream/rtl/video:261
  assign n304 = n303 & border;
  // upstream/rtl/video:261
  assign n305 = n304 ? 9'b111101000 : n307;
  // upstream/rtl/video:262
  assign n307 = border ? 9'b111001010 : 9'b000011000;
  // upstream/rtl/video:265
  assign n310 = ~ggres;
  // upstream/rtl/video:265
  assign n311 = n310 & border;
  // upstream/rtl/video:265
  assign n312 = n311 ? 9'b100001110 : n316;
  // upstream/rtl/video:266
  assign n314 = border ^ ggres;
  // upstream/rtl/video:266
  assign n315 = ~n314;
  // upstream/rtl/video:266
  assign n316 = n315 ? 9'b100000000 : 9'b011010000;
  // upstream/rtl/video:269
  assign n319 = ~ggres;
  // upstream/rtl/video:269
  assign n320 = n319 & border;
  // upstream/rtl/video:269
  assign n321 = n320 ? 9'b111110100 : n327;
  // upstream/rtl/video:270
  assign n323 = border ^ ggres;
  // upstream/rtl/video:270
  assign n324 = ~n323;
  // upstream/rtl/video:270
  assign n325 = mask_column & n324;
  // upstream/rtl/video:270
  assign n326 = cut_mask & n325;
  // upstream/rtl/video:270
  assign n327 = n326 ? 9'b000001000 : n331;
  // upstream/rtl/video:271
  assign n329 = border ^ ggres;
  // upstream/rtl/video:271
  assign n330 = ~n329;
  // upstream/rtl/video:271
  assign n331 = n330 ? 9'b000000000 : 9'b000110000;
  // upstream/rtl/video:278
  assign n336 = video_state_in[1]; // extract
  // upstream/rtl/video:279
  assign n337 = video_state_in[0]; // extract
  // upstream/rtl/video:281
  assign n338 = hcount == hbl_end;
  // upstream/rtl/video:283
  assign n339 = hcount == hbl_st;
  // upstream/rtl/video:283
  assign n341 = n339 ? 1'b1 : hblank_reg;
  // upstream/rtl/video:281
  assign n343 = n338 ? 1'b0 : n341;
  // upstream/rtl/video:287
  assign n344 = vcount == vbl_end;
  // upstream/rtl/video:289
  assign n345 = vcount == vbl_st;
  // upstream/rtl/video:289
  assign n347 = n345 ? 1'b1 : vblank_reg;
  // upstream/rtl/video:287
  assign n349 = n344 ? 1'b0 : n347;
  // upstream/rtl/video:280
  assign n350 = ce_pix ? n343 : hblank_reg;
  // upstream/rtl/video:280
  assign n351 = ce_pix ? n349 : vblank_reg;
  // upstream/rtl/video:277
  assign n352 = video_state_set ? n336 : n350;
  // upstream/rtl/video:277
  assign n353 = video_state_set ? n337 : n351;
  // upstream/rtl/video:54
  always @(posedge clk)
    n357 <= n253;
  initial
    n357 = 9'b000000000;
  // upstream/rtl/video:54
  always @(posedge clk)
    n358 <= n254;
  initial
    n358 = 9'b000000000;
  // upstream/rtl/video:54
  always @(posedge clk)
    n359 <= n255;
  initial
    n359 = 9'b000000000;
  // upstream/rtl/video:54
  always @(posedge clk)
    n360 <= n256;
  initial
    n360 = 1'b0;
  // upstream/rtl/video:54
  always @(posedge clk)
    n361 <= n257;
  initial
    n361 = 1'b0;
  // upstream/rtl/video:276
  always @(posedge clk)
    n362 <= n352;
  initial
    n362 = 1'b0;
  // upstream/rtl/video:276
  always @(posedge clk)
    n363 <= n353;
  initial
    n363 = 1'b0;
endmodule
