// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_sound
  (input  clk,
   input  ce,
   input  reset,
   input  turbo,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  countup7,
   output [15:0] audio_l,
   output [15:0] audio_r,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [79:0] reg_wired_or;
  wire [7:0] reg_mstereo;
  wire [7:0] reg_atten_a;
  wire [7:0] reg_atten_b;
  wire [7:0] reg_atten_c;
  wire [7:0] reg_atten_d;
  wire [7:0] reg_mpan;
  wire [3:0] timerticks;
  wire [31:0] soundout;
  wire [47:0] span_l;
  wire [47:0] span_r;
  wire [255:0] ss_wired_or;
  wire [7:0] \ireg_mstereo.bus_dout ;
  wire [7:0] \ireg_mstereo.dout ;
  wire \ireg_mstereo.written ;
  wire [7:0] \ireg_atten_a.bus_dout ;
  wire [7:0] \ireg_atten_a.dout ;
  wire \ireg_atten_a.written ;
  wire [7:0] \ireg_atten_b.bus_dout ;
  wire [7:0] \ireg_atten_b.dout ;
  wire \ireg_atten_b.written ;
  wire [7:0] \ireg_atten_c.bus_dout ;
  wire [7:0] \ireg_atten_c.dout ;
  wire \ireg_atten_c.written ;
  wire [7:0] \ireg_atten_d.bus_dout ;
  wire [7:0] \ireg_atten_d.dout ;
  wire \ireg_atten_d.written ;
  wire [7:0] \ireg_mpan.bus_dout ;
  wire [7:0] \ireg_mpan.dout ;
  wire \ireg_mpan.written ;
  wire [7:0] n9183;
  wire [7:0] n9184;
  wire [7:0] n9185;
  wire [7:0] n9186;
  wire [7:0] n9187;
  wire [7:0] n9188;
  wire [7:0] n9189;
  wire [7:0] n9190;
  wire [7:0] n9191;
  wire [7:0] n9192;
  wire [7:0] n9193;
  wire [7:0] n9194;
  wire [7:0] n9195;
  wire [7:0] n9196;
  wire [7:0] n9197;
  wire [7:0] n9198;
  wire [7:0] n9199;
  wire [7:0] n9200;
  wire [7:0] n9201;
  wire [63:0] n9206;
  wire [63:0] n9207;
  wire [63:0] n9208;
  wire [63:0] n9209;
  wire [63:0] n9210;
  wire [63:0] n9211;
  wire [63:0] n9212;
  wire [7:0] \isound_module0.regbus_dout ;
  wire \isound_module0.tick ;
  wire [7:0] \isound_module0.soundout ;
  wire [63:0] \isound_module0.ssbus_dout ;
  wire [7:0] \isound_module1.regbus_dout ;
  wire \isound_module1.tick ;
  wire [7:0] \isound_module1.soundout ;
  wire [63:0] \isound_module1.ssbus_dout ;
  wire n9219;
  wire [7:0] \isound_module2.regbus_dout ;
  wire \isound_module2.tick ;
  wire [7:0] \isound_module2.soundout ;
  wire [63:0] \isound_module2.ssbus_dout ;
  wire n9224;
  wire [7:0] \isound_module3.regbus_dout ;
  wire \isound_module3.tick ;
  wire [7:0] \isound_module3.soundout ;
  wire [63:0] \isound_module3.ssbus_dout ;
  wire n9229;
  wire n9238;
  wire [7:0] n9239;
  wire [31:0] n9240;
  wire [3:0] n9241;
  wire [30:0] n9242;
  wire [31:0] n9243;
  wire [31:0] n9244;
  wire [11:0] n9245;
  wire [7:0] n9246;
  wire [31:0] n9247;
  wire [31:0] n9249;
  wire [11:0] n9250;
  wire [11:0] n9251;
  wire n9252;
  wire [7:0] n9253;
  wire [31:0] n9254;
  wire [3:0] n9255;
  wire [30:0] n9256;
  wire [31:0] n9257;
  wire [31:0] n9258;
  wire [11:0] n9259;
  wire [7:0] n9260;
  wire [31:0] n9261;
  wire [31:0] n9263;
  wire [11:0] n9264;
  wire [11:0] n9265;
  wire n9266;
  wire [7:0] n9267;
  wire [31:0] n9268;
  wire [3:0] n9269;
  wire [30:0] n9270;
  wire [31:0] n9271;
  wire [31:0] n9272;
  wire [11:0] n9273;
  wire [7:0] n9274;
  wire [31:0] n9275;
  wire [31:0] n9277;
  wire [11:0] n9278;
  wire [11:0] n9279;
  wire n9280;
  wire [7:0] n9281;
  wire [31:0] n9282;
  wire [3:0] n9283;
  wire [30:0] n9284;
  wire [31:0] n9285;
  wire [31:0] n9286;
  wire [11:0] n9287;
  wire [7:0] n9288;
  wire [31:0] n9289;
  wire [31:0] n9291;
  wire [11:0] n9292;
  wire [11:0] n9293;
  wire n9294;
  wire [7:0] n9295;
  wire [31:0] n9296;
  wire [3:0] n9297;
  wire [30:0] n9298;
  wire [31:0] n9299;
  wire [31:0] n9300;
  wire [11:0] n9301;
  wire [7:0] n9302;
  wire [31:0] n9303;
  wire [31:0] n9305;
  wire [11:0] n9306;
  wire [11:0] n9307;
  wire n9308;
  wire [7:0] n9309;
  wire [31:0] n9310;
  wire [3:0] n9311;
  wire [30:0] n9312;
  wire [31:0] n9313;
  wire [31:0] n9314;
  wire [11:0] n9315;
  wire [7:0] n9316;
  wire [31:0] n9317;
  wire [31:0] n9319;
  wire [11:0] n9320;
  wire [11:0] n9321;
  wire n9322;
  wire [7:0] n9323;
  wire [31:0] n9324;
  wire [3:0] n9325;
  wire [30:0] n9326;
  wire [31:0] n9327;
  wire [31:0] n9328;
  wire [11:0] n9329;
  wire [7:0] n9330;
  wire [31:0] n9331;
  wire [31:0] n9333;
  wire [11:0] n9334;
  wire [11:0] n9335;
  wire n9336;
  wire [7:0] n9337;
  wire [31:0] n9338;
  wire [3:0] n9339;
  wire [30:0] n9340;
  wire [31:0] n9341;
  wire [31:0] n9342;
  wire [11:0] n9343;
  wire [7:0] n9344;
  wire [31:0] n9345;
  wire [31:0] n9347;
  wire [11:0] n9348;
  wire [11:0] n9349;
  wire n9350;
  wire n9351;
  wire [11:0] n9352;
  wire [15:0] n9355;
  wire [15:0] n9356;
  wire [15:0] n9358;
  wire n9360;
  wire n9361;
  wire [11:0] n9362;
  wire [15:0] n9364;
  wire [15:0] n9365;
  wire [15:0] n9366;
  wire n9367;
  wire n9368;
  wire [11:0] n9369;
  wire [15:0] n9371;
  wire [15:0] n9372;
  wire [15:0] n9373;
  wire n9374;
  wire n9375;
  wire [11:0] n9376;
  wire [15:0] n9378;
  wire [15:0] n9379;
  wire [15:0] n9380;
  wire n9381;
  wire n9382;
  wire [11:0] n9383;
  wire [15:0] n9386;
  wire [15:0] n9387;
  wire [15:0] n9389;
  wire n9391;
  wire n9392;
  wire [11:0] n9393;
  wire [15:0] n9395;
  wire [15:0] n9396;
  wire [15:0] n9397;
  wire n9398;
  wire n9399;
  wire [11:0] n9400;
  wire [15:0] n9402;
  wire [15:0] n9403;
  wire [15:0] n9404;
  wire n9405;
  wire n9406;
  wire [11:0] n9407;
  wire [15:0] n9409;
  wire [15:0] n9410;
  wire [15:0] n9411;
  wire [31:0] n9412;
  wire [31:0] n9414;
  wire [15:0] n9415;
  wire [31:0] n9416;
  wire [31:0] n9418;
  wire [15:0] n9419;
  wire [15:0] n9420;
  wire [15:0] n9421;
  wire [47:0] n9422;
  wire [47:0] n9423;
  wire [47:0] n9424;
  wire [47:0] n9425;
  wire [15:0] n9429;
  wire [15:0] n9431;
  wire [47:0] n9433;
  wire [47:0] n9435;
  wire [79:0] n9445;
  wire [3:0] n9446;
  wire [31:0] n9447;
  wire [255:0] n9448;
  reg [15:0] n9449;
  reg [15:0] n9450;
  reg [47:0] n9451;
  reg [47:0] n9452;
  assign regbus_dout = n9201; //(module output)
  assign audio_l = n9449; //(module output)
  assign audio_r = n9450; //(module output)
  assign ssbus_dout = n9212; //(module output)
  // sound:43
  assign reg_wired_or = n9445;
  // sound:45
  assign reg_mstereo = \ireg_mstereo.dout ;
  // sound:46
  assign reg_atten_a = \ireg_atten_a.dout ;
  // sound:47
  assign reg_atten_b = \ireg_atten_b.dout ;
  // sound:48
  assign reg_atten_c = \ireg_atten_c.dout ;
  // sound:49
  assign reg_atten_d = \ireg_atten_d.dout ;
  // sound:50
  assign reg_mpan = \ireg_mpan.dout ;
  // sound:53
  assign timerticks = n9446;
  // sound:56
  assign soundout = n9447;
  // sound:59
  assign span_l = n9451;
  // sound:60
  assign span_r = n9452;
  // sound:64
  assign ss_wired_or = n9448;
  // sound:68
  lynx_ereg_0_c7193e5fe7 ireg_mstereo (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mstereo),
    .bus_dout(\ireg_mstereo.bus_dout ),
    .dout(\ireg_mstereo.dout ),
    .written());
  // sound:69
  lynx_ereg_0_e442952acd ireg_atten_a (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_atten_a),
    .bus_dout(\ireg_atten_a.bus_dout ),
    .dout(\ireg_atten_a.dout ),
    .written());
  // sound:70
  lynx_ereg_0_77a8b9c7d4 ireg_atten_b (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_atten_b),
    .bus_dout(\ireg_atten_b.bus_dout ),
    .dout(\ireg_atten_b.dout ),
    .written());
  // sound:71
  lynx_ereg_0_1afc4c7a31 ireg_atten_c (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_atten_c),
    .bus_dout(\ireg_atten_c.bus_dout ),
    .dout(\ireg_atten_c.dout ),
    .written());
  // sound:72
  lynx_ereg_0_a296b9c285 ireg_atten_d (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_atten_d),
    .bus_dout(\ireg_atten_d.bus_dout ),
    .dout(\ireg_atten_d.dout ),
    .written());
  // sound:73
  lynx_ereg_0_f11dc18a65 ireg_mpan (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mpan),
    .bus_dout(\ireg_mpan.bus_dout ),
    .dout(\ireg_mpan.dout ),
    .written());
  // sound:78
  assign n9183 = reg_wired_or[79:72];
  // sound:80
  assign n9184 = reg_wired_or[71:64];
  // sound:80
  assign n9185 = n9183 | n9184;
  // sound:80
  assign n9186 = reg_wired_or[63:56];
  // sound:80
  assign n9187 = n9185 | n9186;
  // sound:80
  assign n9188 = reg_wired_or[55:48];
  // sound:80
  assign n9189 = n9187 | n9188;
  // sound:80
  assign n9190 = reg_wired_or[47:40];
  // sound:80
  assign n9191 = n9189 | n9190;
  // sound:80
  assign n9192 = reg_wired_or[39:32];
  // sound:80
  assign n9193 = n9191 | n9192;
  // sound:80
  assign n9194 = reg_wired_or[31:24];
  // sound:80
  assign n9195 = n9193 | n9194;
  // sound:80
  assign n9196 = reg_wired_or[23:16];
  // sound:80
  assign n9197 = n9195 | n9196;
  // sound:80
  assign n9198 = reg_wired_or[15:8];
  // sound:80
  assign n9199 = n9197 | n9198;
  // sound:80
  assign n9200 = reg_wired_or[7:0];
  // sound:80
  assign n9201 = n9199 | n9200;
  // sound:88
  assign n9206 = ss_wired_or[255:192];
  // sound:90
  assign n9207 = ss_wired_or[191:128];
  // sound:90
  assign n9208 = n9206 | n9207;
  // sound:90
  assign n9209 = ss_wired_or[127:64];
  // sound:90
  assign n9210 = n9208 | n9209;
  // sound:90
  assign n9211 = ss_wired_or[63:0];
  // sound:90
  assign n9212 = n9210 | n9211;
  // sound:95
  lynx_sound_module_0_7effc293ac isound_module0 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(countup7),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\isound_module0.regbus_dout ),
    .tick(\isound_module0.tick ),
    .soundout(\isound_module0.soundout ),
    .ssbus_dout(\isound_module0.ssbus_dout ));
  // sound:133
  lynx_sound_module_1_7372202333 isound_module1 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(n9219),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\isound_module1.regbus_dout ),
    .tick(\isound_module1.tick ),
    .soundout(\isound_module1.soundout ),
    .ssbus_dout(\isound_module1.ssbus_dout ));
  // sound:159
  assign n9219 = timerticks[3];
  // sound:171
  lynx_sound_module_2_83661a8b80 isound_module2 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(n9224),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\isound_module2.regbus_dout ),
    .tick(\isound_module2.tick ),
    .soundout(\isound_module2.soundout ),
    .ssbus_dout(\isound_module2.ssbus_dout ));
  // sound:197
  assign n9224 = timerticks[2];
  // sound:209
  lynx_sound_module_3_0b8e6a2054 isound_module3 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(n9229),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\isound_module3.regbus_dout ),
    .tick(\isound_module3.tick ),
    .soundout(\isound_module3.soundout ),
    .ssbus_dout(\isound_module3.ssbus_dout ));
  // sound:235
  assign n9229 = timerticks[1];
  // sound:261
  assign n9238 = reg_mpan[4];
  // sound:261
  assign n9239 = soundout[31:24];
  // sound:261
  assign n9240 = {{24{n9239[7]}}, n9239}; // sext
  // sound:261
  assign n9241 = reg_atten_a[7:4];
  // sound:261
  assign n9242 = {27'b0, n9241};  // uext
  // sound:261
  assign n9243 = {1'b0, n9242};  // uext
  // sound:261
  assign n9244 = $signed(n9240) * $signed(n9243); // smul
  // sound:261
  assign n9245 = n9244[11:0];  // trunc
  // sound:261
  assign n9246 = soundout[31:24];
  // sound:261
  assign n9247 = {{24{n9246[7]}}, n9246}; // sext
  // sound:261
  assign n9249 = $signed(n9247) * $signed(32'b00000000000000000000000000010000); // smul
  // sound:261
  assign n9250 = n9249[11:0];  // trunc
  // sound:261
  assign n9251 = n9238 ? n9245 : n9250;
  // sound:262
  assign n9252 = reg_mpan[5];
  // sound:262
  assign n9253 = soundout[23:16];
  // sound:262
  assign n9254 = {{24{n9253[7]}}, n9253}; // sext
  // sound:262
  assign n9255 = reg_atten_b[7:4];
  // sound:262
  assign n9256 = {27'b0, n9255};  // uext
  // sound:262
  assign n9257 = {1'b0, n9256};  // uext
  // sound:262
  assign n9258 = $signed(n9254) * $signed(n9257); // smul
  // sound:262
  assign n9259 = n9258[11:0];  // trunc
  // sound:262
  assign n9260 = soundout[23:16];
  // sound:262
  assign n9261 = {{24{n9260[7]}}, n9260}; // sext
  // sound:262
  assign n9263 = $signed(n9261) * $signed(32'b00000000000000000000000000010000); // smul
  // sound:262
  assign n9264 = n9263[11:0];  // trunc
  // sound:262
  assign n9265 = n9252 ? n9259 : n9264;
  // sound:263
  assign n9266 = reg_mpan[6];
  // sound:263
  assign n9267 = soundout[15:8];
  // sound:263
  assign n9268 = {{24{n9267[7]}}, n9267}; // sext
  // sound:263
  assign n9269 = reg_atten_c[7:4];
  // sound:263
  assign n9270 = {27'b0, n9269};  // uext
  // sound:263
  assign n9271 = {1'b0, n9270};  // uext
  // sound:263
  assign n9272 = $signed(n9268) * $signed(n9271); // smul
  // sound:263
  assign n9273 = n9272[11:0];  // trunc
  // sound:263
  assign n9274 = soundout[15:8];
  // sound:263
  assign n9275 = {{24{n9274[7]}}, n9274}; // sext
  // sound:263
  assign n9277 = $signed(n9275) * $signed(32'b00000000000000000000000000010000); // smul
  // sound:263
  assign n9278 = n9277[11:0];  // trunc
  // sound:263
  assign n9279 = n9266 ? n9273 : n9278;
  // sound:264
  assign n9280 = reg_mpan[7];
  // sound:264
  assign n9281 = soundout[7:0];
  // sound:264
  assign n9282 = {{24{n9281[7]}}, n9281}; // sext
  // sound:264
  assign n9283 = reg_atten_d[7:4];
  // sound:264
  assign n9284 = {27'b0, n9283};  // uext
  // sound:264
  assign n9285 = {1'b0, n9284};  // uext
  // sound:264
  assign n9286 = $signed(n9282) * $signed(n9285); // smul
  // sound:264
  assign n9287 = n9286[11:0];  // trunc
  // sound:264
  assign n9288 = soundout[7:0];
  // sound:264
  assign n9289 = {{24{n9288[7]}}, n9288}; // sext
  // sound:264
  assign n9291 = $signed(n9289) * $signed(32'b00000000000000000000000000010000); // smul
  // sound:264
  assign n9292 = n9291[11:0];  // trunc
  // sound:264
  assign n9293 = n9280 ? n9287 : n9292;
  // sound:266
  assign n9294 = reg_mpan[0];
  // sound:266
  assign n9295 = soundout[31:24];
  // sound:266
  assign n9296 = {{24{n9295[7]}}, n9295}; // sext
  // sound:266
  assign n9297 = reg_atten_a[3:0];
  // sound:266
  assign n9298 = {27'b0, n9297};  // uext
  // sound:266
  assign n9299 = {1'b0, n9298};  // uext
  // sound:266
  assign n9300 = $signed(n9296) * $signed(n9299); // smul
  // sound:266
  assign n9301 = n9300[11:0];  // trunc
  // sound:266
  assign n9302 = soundout[31:24];
  // sound:266
  assign n9303 = {{24{n9302[7]}}, n9302}; // sext
  // sound:266
  assign n9305 = $signed(n9303) * $signed(32'b00000000000000000000000000010000); // smul
  // sound:266
  assign n9306 = n9305[11:0];  // trunc
  // sound:266
  assign n9307 = n9294 ? n9301 : n9306;
  // sound:267
  assign n9308 = reg_mpan[1];
  // sound:267
  assign n9309 = soundout[23:16];
  // sound:267
  assign n9310 = {{24{n9309[7]}}, n9309}; // sext
  // sound:267
  assign n9311 = reg_atten_b[3:0];
  // sound:267
  assign n9312 = {27'b0, n9311};  // uext
  // sound:267
  assign n9313 = {1'b0, n9312};  // uext
  // sound:267
  assign n9314 = $signed(n9310) * $signed(n9313); // smul
  // sound:267
  assign n9315 = n9314[11:0];  // trunc
  // sound:267
  assign n9316 = soundout[23:16];
  // sound:267
  assign n9317 = {{24{n9316[7]}}, n9316}; // sext
  // sound:267
  assign n9319 = $signed(n9317) * $signed(32'b00000000000000000000000000010000); // smul
  // sound:267
  assign n9320 = n9319[11:0];  // trunc
  // sound:267
  assign n9321 = n9308 ? n9315 : n9320;
  // sound:268
  assign n9322 = reg_mpan[2];
  // sound:268
  assign n9323 = soundout[15:8];
  // sound:268
  assign n9324 = {{24{n9323[7]}}, n9323}; // sext
  // sound:268
  assign n9325 = reg_atten_c[3:0];
  // sound:268
  assign n9326 = {27'b0, n9325};  // uext
  // sound:268
  assign n9327 = {1'b0, n9326};  // uext
  // sound:268
  assign n9328 = $signed(n9324) * $signed(n9327); // smul
  // sound:268
  assign n9329 = n9328[11:0];  // trunc
  // sound:268
  assign n9330 = soundout[15:8];
  // sound:268
  assign n9331 = {{24{n9330[7]}}, n9330}; // sext
  // sound:268
  assign n9333 = $signed(n9331) * $signed(32'b00000000000000000000000000010000); // smul
  // sound:268
  assign n9334 = n9333[11:0];  // trunc
  // sound:268
  assign n9335 = n9322 ? n9329 : n9334;
  // sound:269
  assign n9336 = reg_mpan[3];
  // sound:269
  assign n9337 = soundout[7:0];
  // sound:269
  assign n9338 = {{24{n9337[7]}}, n9337}; // sext
  // sound:269
  assign n9339 = reg_atten_d[3:0];
  // sound:269
  assign n9340 = {27'b0, n9339};  // uext
  // sound:269
  assign n9341 = {1'b0, n9340};  // uext
  // sound:269
  assign n9342 = $signed(n9338) * $signed(n9341); // smul
  // sound:269
  assign n9343 = n9342[11:0];  // trunc
  // sound:269
  assign n9344 = soundout[7:0];
  // sound:269
  assign n9345 = {{24{n9344[7]}}, n9344}; // sext
  // sound:269
  assign n9347 = $signed(n9345) * $signed(32'b00000000000000000000000000010000); // smul
  // sound:269
  assign n9348 = n9347[11:0];  // trunc
  // sound:269
  assign n9349 = n9336 ? n9343 : n9348;
  // sound:272
  assign n9350 = reg_mstereo[4];
  // sound:272
  assign n9351 = ~n9350;
  // sound:272
  assign n9352 = span_l[47:36];
  // sound:272
  assign n9355 = {{4{n9352[11]}}, n9352}; // sext
  // sound:272
  assign n9356 = 16'b0000000000000000 + n9355;
  // sound:272
  assign n9358 = n9351 ? n9356 : 16'b0000000000000000;
  // sound:273
  assign n9360 = reg_mstereo[5];
  // sound:273
  assign n9361 = ~n9360;
  // sound:273
  assign n9362 = span_l[35:24];
  // sound:273
  assign n9364 = {{4{n9362[11]}}, n9362}; // sext
  // sound:273
  assign n9365 = n9358 + n9364;
  // sound:273
  assign n9366 = n9361 ? n9365 : n9358;
  // sound:274
  assign n9367 = reg_mstereo[6];
  // sound:274
  assign n9368 = ~n9367;
  // sound:274
  assign n9369 = span_l[23:12];
  // sound:274
  assign n9371 = {{4{n9369[11]}}, n9369}; // sext
  // sound:274
  assign n9372 = n9366 + n9371;
  // sound:274
  assign n9373 = n9368 ? n9372 : n9366;
  // sound:275
  assign n9374 = reg_mstereo[7];
  // sound:275
  assign n9375 = ~n9374;
  // sound:275
  assign n9376 = span_l[11:0];
  // sound:275
  assign n9378 = {{4{n9376[11]}}, n9376}; // sext
  // sound:275
  assign n9379 = n9373 + n9378;
  // sound:275
  assign n9380 = n9375 ? n9379 : n9373;
  // sound:278
  assign n9381 = reg_mstereo[0];
  // sound:278
  assign n9382 = ~n9381;
  // sound:278
  assign n9383 = span_r[47:36];
  // sound:278
  assign n9386 = {{4{n9383[11]}}, n9383}; // sext
  // sound:278
  assign n9387 = 16'b0000000000000000 + n9386;
  // sound:278
  assign n9389 = n9382 ? n9387 : 16'b0000000000000000;
  // sound:279
  assign n9391 = reg_mstereo[1];
  // sound:279
  assign n9392 = ~n9391;
  // sound:279
  assign n9393 = span_r[35:24];
  // sound:279
  assign n9395 = {{4{n9393[11]}}, n9393}; // sext
  // sound:279
  assign n9396 = n9389 + n9395;
  // sound:279
  assign n9397 = n9392 ? n9396 : n9389;
  // sound:280
  assign n9398 = reg_mstereo[2];
  // sound:280
  assign n9399 = ~n9398;
  // sound:280
  assign n9400 = span_r[23:12];
  // sound:280
  assign n9402 = {{4{n9400[11]}}, n9400}; // sext
  // sound:280
  assign n9403 = n9397 + n9402;
  // sound:280
  assign n9404 = n9399 ? n9403 : n9397;
  // sound:281
  assign n9405 = reg_mstereo[3];
  // sound:281
  assign n9406 = ~n9405;
  // sound:281
  assign n9407 = span_r[11:0];
  // sound:281
  assign n9409 = {{4{n9407[11]}}, n9407}; // sext
  // sound:281
  assign n9410 = n9404 + n9409;
  // sound:281
  assign n9411 = n9406 ? n9410 : n9404;
  // sound:283
  assign n9412 = {{16{n9380[15]}}, n9380}; // sext
  // sound:283
  assign n9414 = $signed(n9412) * $signed(32'b00000000000000000000000000000010); // smul
  // sound:283
  assign n9415 = n9414[15:0];  // trunc
  // sound:284
  assign n9416 = {{16{n9411[15]}}, n9411}; // sext
  // sound:284
  assign n9418 = $signed(n9416) * $signed(32'b00000000000000000000000000000010); // smul
  // sound:284
  assign n9419 = n9418[15:0];  // trunc
  // sound:259
  assign n9420 = ce ? n9415 : n9449;
  // sound:259
  assign n9421 = ce ? n9419 : n9450;
  // sound:259
  assign n9422 = {n9251, n9265, n9279, n9293};
  // sound:259
  assign n9423 = ce ? n9422 : span_l;
  // sound:259
  assign n9424 = {n9307, n9321, n9335, n9349};
  // sound:259
  assign n9425 = ce ? n9424 : span_r;
  // sound:252
  assign n9429 = reset ? 16'b0000000000000000 : n9420;
  // sound:252
  assign n9431 = reset ? 16'b0000000000000000 : n9421;
  // sound:252
  assign n9433 = reset ? 48'b000000000000000000000000000000000000000000000000 : n9423;
  // sound:252
  assign n9435 = reset ? 48'b000000000000000000000000000000000000000000000000 : n9425;
  // sound:43
  assign n9445 = {\isound_module0.regbus_dout , \isound_module1.regbus_dout , \isound_module2.regbus_dout , \isound_module3.regbus_dout , \ireg_mstereo.bus_dout , \ireg_atten_a.bus_dout , \ireg_atten_b.bus_dout , \ireg_atten_c.bus_dout , \ireg_atten_d.bus_dout , \ireg_mpan.bus_dout };
  // sound:53
  assign n9446 = {\isound_module0.tick , \isound_module1.tick , \isound_module2.tick , \isound_module3.tick };
  // sound:56
  assign n9447 = {\isound_module0.soundout , \isound_module1.soundout , \isound_module2.soundout , \isound_module3.soundout };
  // sound:64
  assign n9448 = {\isound_module0.ssbus_dout , \isound_module1.ssbus_dout , \isound_module2.ssbus_dout , \isound_module3.ssbus_dout };
  // sound:251
  always @(posedge clk)
    n9449 <= n9429;
  // sound:251
  always @(posedge clk)
    n9450 <= n9431;
  // sound:251
  always @(posedge clk)
    n9451 <= n9433;
  // sound:251
  always @(posedge clk)
    n9452 <= n9435;
endmodule
