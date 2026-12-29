// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module vdp_cram_Bbehavioral
  (input  cpu_clk,
   input  cpu_we,
   input  [4:0] cpu_a,
   input  [11:0] cpu_d,
   input  vdp_clk,
   input  [4:0] vdp_a,
   output [11:0] vdp_d,
   output [383:0] ss_d,
   input  ss_wr,
   input  [4:0] ss_a,
   input  [11:0] ss_wd);
  wire [383:0] ram;
  wire [4:0] n9197;
  wire [4:0] n9202;
  wire [383:0] n9205;
  wire [383:0] n9207;
  wire [11:0] n9212;
  wire [11:0] n9213;
  wire [11:0] n9214;
  wire [11:0] n9215;
  wire [11:0] n9216;
  wire [11:0] n9217;
  wire [11:0] n9218;
  wire [11:0] n9219;
  wire [11:0] n9220;
  wire [11:0] n9221;
  wire [11:0] n9222;
  wire [11:0] n9223;
  wire [11:0] n9224;
  wire [11:0] n9225;
  wire [11:0] n9226;
  wire [11:0] n9227;
  wire [11:0] n9228;
  wire [11:0] n9229;
  wire [11:0] n9230;
  wire [11:0] n9231;
  wire [11:0] n9232;
  wire [11:0] n9233;
  wire [11:0] n9234;
  wire [11:0] n9235;
  wire [11:0] n9236;
  wire [11:0] n9237;
  wire [11:0] n9238;
  wire [11:0] n9239;
  wire [11:0] n9240;
  wire [11:0] n9241;
  wire [11:0] n9242;
  wire [11:0] n9243;
  wire [4:0] n9250;
  wire [383:0] n9256;
  reg [11:0] n9257;
  reg [383:0] n9258;
  wire n9259;
  wire n9260;
  wire n9261;
  wire n9262;
  wire n9263;
  wire n9264;
  wire n9265;
  wire n9266;
  wire n9267;
  wire n9268;
  wire n9269;
  wire n9270;
  wire n9271;
  wire n9272;
  wire n9273;
  wire n9274;
  wire n9275;
  wire n9276;
  wire n9277;
  wire n9278;
  wire n9279;
  wire n9280;
  wire n9281;
  wire n9282;
  wire n9283;
  wire n9284;
  wire n9285;
  wire n9286;
  wire n9287;
  wire n9288;
  wire n9289;
  wire n9290;
  wire n9291;
  wire n9292;
  wire n9293;
  wire n9294;
  wire n9295;
  wire n9296;
  wire n9297;
  wire n9298;
  wire n9299;
  wire n9300;
  wire n9301;
  wire n9302;
  wire n9303;
  wire n9304;
  wire n9305;
  wire n9306;
  wire n9307;
  wire n9308;
  wire n9309;
  wire n9310;
  wire n9311;
  wire n9312;
  wire n9313;
  wire n9314;
  wire n9315;
  wire n9316;
  wire n9317;
  wire n9318;
  wire n9319;
  wire n9320;
  wire n9321;
  wire n9322;
  wire n9323;
  wire n9324;
  wire n9325;
  wire n9326;
  wire n9327;
  wire n9328;
  wire [11:0] n9329;
  wire [11:0] n9330;
  wire [11:0] n9331;
  wire [11:0] n9332;
  wire [11:0] n9333;
  wire [11:0] n9334;
  wire [11:0] n9335;
  wire [11:0] n9336;
  wire [11:0] n9337;
  wire [11:0] n9338;
  wire [11:0] n9339;
  wire [11:0] n9340;
  wire [11:0] n9341;
  wire [11:0] n9342;
  wire [11:0] n9343;
  wire [11:0] n9344;
  wire [11:0] n9345;
  wire [11:0] n9346;
  wire [11:0] n9347;
  wire [11:0] n9348;
  wire [11:0] n9349;
  wire [11:0] n9350;
  wire [11:0] n9351;
  wire [11:0] n9352;
  wire [11:0] n9353;
  wire [11:0] n9354;
  wire [11:0] n9355;
  wire [11:0] n9356;
  wire [11:0] n9357;
  wire [11:0] n9358;
  wire [11:0] n9359;
  wire [11:0] n9360;
  wire [11:0] n9361;
  wire [11:0] n9362;
  wire [11:0] n9363;
  wire [11:0] n9364;
  wire [11:0] n9365;
  wire [11:0] n9366;
  wire [11:0] n9367;
  wire [11:0] n9368;
  wire [11:0] n9369;
  wire [11:0] n9370;
  wire [11:0] n9371;
  wire [11:0] n9372;
  wire [11:0] n9373;
  wire [11:0] n9374;
  wire [11:0] n9375;
  wire [11:0] n9376;
  wire [11:0] n9377;
  wire [11:0] n9378;
  wire [11:0] n9379;
  wire [11:0] n9380;
  wire [11:0] n9381;
  wire [11:0] n9382;
  wire [11:0] n9383;
  wire [11:0] n9384;
  wire [11:0] n9385;
  wire [11:0] n9386;
  wire [11:0] n9387;
  wire [11:0] n9388;
  wire [11:0] n9389;
  wire [11:0] n9390;
  wire [11:0] n9391;
  wire [11:0] n9392;
  wire [383:0] n9393;
  wire n9394;
  wire n9395;
  wire n9396;
  wire n9397;
  wire n9398;
  wire n9399;
  wire n9400;
  wire n9401;
  wire n9402;
  wire n9403;
  wire n9404;
  wire n9405;
  wire n9406;
  wire n9407;
  wire n9408;
  wire n9409;
  wire n9410;
  wire n9411;
  wire n9412;
  wire n9413;
  wire n9414;
  wire n9415;
  wire n9416;
  wire n9417;
  wire n9418;
  wire n9419;
  wire n9420;
  wire n9421;
  wire n9422;
  wire n9423;
  wire n9424;
  wire n9425;
  wire n9426;
  wire n9427;
  wire n9428;
  wire n9429;
  wire n9430;
  wire n9431;
  wire n9432;
  wire n9433;
  wire n9434;
  wire n9435;
  wire n9436;
  wire n9437;
  wire n9438;
  wire n9439;
  wire n9440;
  wire n9441;
  wire n9442;
  wire n9443;
  wire n9444;
  wire n9445;
  wire n9446;
  wire n9447;
  wire n9448;
  wire n9449;
  wire n9450;
  wire n9451;
  wire n9452;
  wire n9453;
  wire n9454;
  wire n9455;
  wire n9456;
  wire n9457;
  wire n9458;
  wire n9459;
  wire n9460;
  wire n9461;
  wire n9462;
  wire n9463;
  wire [11:0] n9464;
  wire [11:0] n9465;
  wire [11:0] n9466;
  wire [11:0] n9467;
  wire [11:0] n9468;
  wire [11:0] n9469;
  wire [11:0] n9470;
  wire [11:0] n9471;
  wire [11:0] n9472;
  wire [11:0] n9473;
  wire [11:0] n9474;
  wire [11:0] n9475;
  wire [11:0] n9476;
  wire [11:0] n9477;
  wire [11:0] n9478;
  wire [11:0] n9479;
  wire [11:0] n9480;
  wire [11:0] n9481;
  wire [11:0] n9482;
  wire [11:0] n9483;
  wire [11:0] n9484;
  wire [11:0] n9485;
  wire [11:0] n9486;
  wire [11:0] n9487;
  wire [11:0] n9488;
  wire [11:0] n9489;
  wire [11:0] n9490;
  wire [11:0] n9491;
  wire [11:0] n9492;
  wire [11:0] n9493;
  wire [11:0] n9494;
  wire [11:0] n9495;
  wire [11:0] n9496;
  wire [11:0] n9497;
  wire [11:0] n9498;
  wire [11:0] n9499;
  wire [11:0] n9500;
  wire [11:0] n9501;
  wire [11:0] n9502;
  wire [11:0] n9503;
  wire [11:0] n9504;
  wire [11:0] n9505;
  wire [11:0] n9506;
  wire [11:0] n9507;
  wire [11:0] n9508;
  wire [11:0] n9509;
  wire [11:0] n9510;
  wire [11:0] n9511;
  wire [11:0] n9512;
  wire [11:0] n9513;
  wire [11:0] n9514;
  wire [11:0] n9515;
  wire [11:0] n9516;
  wire [11:0] n9517;
  wire [11:0] n9518;
  wire [11:0] n9519;
  wire [11:0] n9520;
  wire [11:0] n9521;
  wire [11:0] n9522;
  wire [11:0] n9523;
  wire [11:0] n9524;
  wire [11:0] n9525;
  wire [11:0] n9526;
  wire [11:0] n9527;
  wire [383:0] n9528;
  wire [11:0] n9529;
  assign vdp_d = n9257; //(module output)
  assign ss_d = n9256; //(module output)
  // upstream/rtl/vdp_cram:26
  assign ram = n9258;
  // upstream/rtl/vdp_cram:36
  assign n9197 = 5'b11111 - ss_a;
  // upstream/rtl/vdp_cram:39
  assign n9202 = 5'b11111 - cpu_a;
  // upstream/rtl/vdp_cram:37
  assign n9205 = cpu_we ? n9528 : ram;
  // upstream/rtl/vdp_cram:34
  assign n9207 = ss_wr ? n9393 : n9205;
  // upstream/rtl/vdp_cram:46
  assign n9212 = ram[383:372]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9213 = ram[371:360]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9214 = ram[359:348]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9215 = ram[347:336]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9216 = ram[335:324]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9217 = ram[323:312]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9218 = ram[311:300]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9219 = ram[299:288]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9220 = ram[287:276]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9221 = ram[275:264]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9222 = ram[263:252]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9223 = ram[251:240]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9224 = ram[239:228]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9225 = ram[227:216]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9226 = ram[215:204]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9227 = ram[203:192]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9228 = ram[191:180]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9229 = ram[179:168]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9230 = ram[167:156]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9231 = ram[155:144]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9232 = ram[143:132]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9233 = ram[131:120]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9234 = ram[119:108]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9235 = ram[107:96]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9236 = ram[95:84]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9237 = ram[83:72]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9238 = ram[71:60]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9239 = ram[59:48]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9240 = ram[47:36]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9241 = ram[35:24]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9242 = ram[23:12]; // extract
  // upstream/rtl/vdp_cram:46
  assign n9243 = ram[11:0]; // extract
  // upstream/rtl/vdp_cram:54
  assign n9250 = 5'b11111 - vdp_a;
  // upstream/rtl/vdp_cram:15
  assign n9256 = {n9243, n9242, n9241, n9240, n9239, n9238, n9237, n9236, n9235, n9234, n9233, n9232, n9231, n9230, n9229, n9228, n9227, n9226, n9225, n9224, n9223, n9222, n9221, n9220, n9219, n9218, n9217, n9216, n9215, n9214, n9213, n9212};
  // upstream/rtl/vdp_cram:52
  always @(posedge vdp_clk)
    n9257 <= n9529;
  // upstream/rtl/vdp_cram:33
  always @(posedge cpu_clk)
    n9258 <= n9207;
  initial
    n9258 = 384'b111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111;
  // upstream/rtl/vdp_cram:36
  assign n9259 = n9197[4]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9260 = ~n9259;
  // upstream/rtl/vdp_cram:36
  assign n9261 = n9197[3]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9262 = ~n9261;
  // upstream/rtl/vdp_cram:36
  assign n9263 = n9260 & n9262;
  // upstream/rtl/vdp_cram:36
  assign n9264 = n9260 & n9261;
  // upstream/rtl/vdp_cram:36
  assign n9265 = n9259 & n9262;
  // upstream/rtl/vdp_cram:36
  assign n9266 = n9259 & n9261;
  // upstream/rtl/vdp_cram:36
  assign n9267 = n9197[2]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9268 = ~n9267;
  // upstream/rtl/vdp_cram:36
  assign n9269 = n9263 & n9268;
  // upstream/rtl/vdp_cram:36
  assign n9270 = n9263 & n9267;
  // upstream/rtl/vdp_cram:36
  assign n9271 = n9264 & n9268;
  // upstream/rtl/vdp_cram:36
  assign n9272 = n9264 & n9267;
  // upstream/rtl/vdp_cram:36
  assign n9273 = n9265 & n9268;
  // upstream/rtl/vdp_cram:36
  assign n9274 = n9265 & n9267;
  // upstream/rtl/vdp_cram:36
  assign n9275 = n9266 & n9268;
  // upstream/rtl/vdp_cram:36
  assign n9276 = n9266 & n9267;
  // upstream/rtl/vdp_cram:36
  assign n9277 = n9197[1]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9278 = ~n9277;
  // upstream/rtl/vdp_cram:36
  assign n9279 = n9269 & n9278;
  // upstream/rtl/vdp_cram:36
  assign n9280 = n9269 & n9277;
  // upstream/rtl/vdp_cram:36
  assign n9281 = n9270 & n9278;
  // upstream/rtl/vdp_cram:36
  assign n9282 = n9270 & n9277;
  // upstream/rtl/vdp_cram:36
  assign n9283 = n9271 & n9278;
  // upstream/rtl/vdp_cram:36
  assign n9284 = n9271 & n9277;
  // upstream/rtl/vdp_cram:36
  assign n9285 = n9272 & n9278;
  // upstream/rtl/vdp_cram:36
  assign n9286 = n9272 & n9277;
  // upstream/rtl/vdp_cram:36
  assign n9287 = n9273 & n9278;
  // upstream/rtl/vdp_cram:36
  assign n9288 = n9273 & n9277;
  // upstream/rtl/vdp_cram:36
  assign n9289 = n9274 & n9278;
  // upstream/rtl/vdp_cram:36
  assign n9290 = n9274 & n9277;
  // upstream/rtl/vdp_cram:36
  assign n9291 = n9275 & n9278;
  // upstream/rtl/vdp_cram:36
  assign n9292 = n9275 & n9277;
  // upstream/rtl/vdp_cram:36
  assign n9293 = n9276 & n9278;
  // upstream/rtl/vdp_cram:36
  assign n9294 = n9276 & n9277;
  // upstream/rtl/vdp_cram:36
  assign n9295 = n9197[0]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9296 = ~n9295;
  // upstream/rtl/vdp_cram:36
  assign n9297 = n9279 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9298 = n9279 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9299 = n9280 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9300 = n9280 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9301 = n9281 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9302 = n9281 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9303 = n9282 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9304 = n9282 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9305 = n9283 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9306 = n9283 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9307 = n9284 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9308 = n9284 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9309 = n9285 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9310 = n9285 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9311 = n9286 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9312 = n9286 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9313 = n9287 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9314 = n9287 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9315 = n9288 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9316 = n9288 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9317 = n9289 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9318 = n9289 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9319 = n9290 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9320 = n9290 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9321 = n9291 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9322 = n9291 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9323 = n9292 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9324 = n9292 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9325 = n9293 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9326 = n9293 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9327 = n9294 & n9296;
  // upstream/rtl/vdp_cram:36
  assign n9328 = n9294 & n9295;
  // upstream/rtl/vdp_cram:36
  assign n9329 = ram[11:0]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9330 = n9297 ? ss_wd : n9329;
  // upstream/rtl/vdp_cram:36
  assign n9331 = ram[23:12]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9332 = n9298 ? ss_wd : n9331;
  // upstream/rtl/vdp_cram:36
  assign n9333 = ram[35:24]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9334 = n9299 ? ss_wd : n9333;
  // upstream/rtl/vdp_cram:36
  assign n9335 = ram[47:36]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9336 = n9300 ? ss_wd : n9335;
  // upstream/rtl/vdp_cram:36
  assign n9337 = ram[59:48]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9338 = n9301 ? ss_wd : n9337;
  // upstream/rtl/vdp_cram:36
  assign n9339 = ram[71:60]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9340 = n9302 ? ss_wd : n9339;
  // upstream/rtl/vdp_cram:36
  assign n9341 = ram[83:72]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9342 = n9303 ? ss_wd : n9341;
  // upstream/rtl/vdp_cram:36
  assign n9343 = ram[95:84]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9344 = n9304 ? ss_wd : n9343;
  // upstream/rtl/vdp_cram:36
  assign n9345 = ram[107:96]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9346 = n9305 ? ss_wd : n9345;
  // upstream/rtl/vdp_cram:36
  assign n9347 = ram[119:108]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9348 = n9306 ? ss_wd : n9347;
  // upstream/rtl/vdp_cram:36
  assign n9349 = ram[131:120]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9350 = n9307 ? ss_wd : n9349;
  // upstream/rtl/vdp_cram:36
  assign n9351 = ram[143:132]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9352 = n9308 ? ss_wd : n9351;
  // upstream/rtl/vdp_cram:36
  assign n9353 = ram[155:144]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9354 = n9309 ? ss_wd : n9353;
  // upstream/rtl/vdp_cram:36
  assign n9355 = ram[167:156]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9356 = n9310 ? ss_wd : n9355;
  // upstream/rtl/vdp_cram:36
  assign n9357 = ram[179:168]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9358 = n9311 ? ss_wd : n9357;
  // upstream/rtl/vdp_cram:36
  assign n9359 = ram[191:180]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9360 = n9312 ? ss_wd : n9359;
  // upstream/rtl/vdp_cram:36
  assign n9361 = ram[203:192]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9362 = n9313 ? ss_wd : n9361;
  // upstream/rtl/vdp_cram:36
  assign n9363 = ram[215:204]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9364 = n9314 ? ss_wd : n9363;
  // upstream/rtl/vdp_cram:36
  assign n9365 = ram[227:216]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9366 = n9315 ? ss_wd : n9365;
  // upstream/rtl/vdp_cram:36
  assign n9367 = ram[239:228]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9368 = n9316 ? ss_wd : n9367;
  // upstream/rtl/vdp_cram:36
  assign n9369 = ram[251:240]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9370 = n9317 ? ss_wd : n9369;
  // upstream/rtl/vdp_cram:36
  assign n9371 = ram[263:252]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9372 = n9318 ? ss_wd : n9371;
  // upstream/rtl/vdp_cram:36
  assign n9373 = ram[275:264]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9374 = n9319 ? ss_wd : n9373;
  // upstream/rtl/vdp_cram:36
  assign n9375 = ram[287:276]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9376 = n9320 ? ss_wd : n9375;
  // upstream/rtl/vdp_cram:36
  assign n9377 = ram[299:288]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9378 = n9321 ? ss_wd : n9377;
  // upstream/rtl/vdp_cram:36
  assign n9379 = ram[311:300]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9380 = n9322 ? ss_wd : n9379;
  // upstream/rtl/vdp_cram:36
  assign n9381 = ram[323:312]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9382 = n9323 ? ss_wd : n9381;
  // upstream/rtl/vdp_cram:36
  assign n9383 = ram[335:324]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9384 = n9324 ? ss_wd : n9383;
  // upstream/rtl/vdp_cram:36
  assign n9385 = ram[347:336]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9386 = n9325 ? ss_wd : n9385;
  // upstream/rtl/vdp_cram:36
  assign n9387 = ram[359:348]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9388 = n9326 ? ss_wd : n9387;
  // upstream/rtl/vdp_cram:36
  assign n9389 = ram[371:360]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9390 = n9327 ? ss_wd : n9389;
  // upstream/rtl/vdp_cram:36
  assign n9391 = ram[383:372]; // extract
  // upstream/rtl/vdp_cram:36
  assign n9392 = n9328 ? ss_wd : n9391;
  // upstream/rtl/vdp_cram:36
  assign n9393 = {n9392, n9390, n9388, n9386, n9384, n9382, n9380, n9378, n9376, n9374, n9372, n9370, n9368, n9366, n9364, n9362, n9360, n9358, n9356, n9354, n9352, n9350, n9348, n9346, n9344, n9342, n9340, n9338, n9336, n9334, n9332, n9330};
  // upstream/rtl/vdp_cram:39
  assign n9394 = n9202[4]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9395 = ~n9394;
  // upstream/rtl/vdp_cram:39
  assign n9396 = n9202[3]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9397 = ~n9396;
  // upstream/rtl/vdp_cram:39
  assign n9398 = n9395 & n9397;
  // upstream/rtl/vdp_cram:39
  assign n9399 = n9395 & n9396;
  // upstream/rtl/vdp_cram:39
  assign n9400 = n9394 & n9397;
  // upstream/rtl/vdp_cram:39
  assign n9401 = n9394 & n9396;
  // upstream/rtl/vdp_cram:39
  assign n9402 = n9202[2]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9403 = ~n9402;
  // upstream/rtl/vdp_cram:39
  assign n9404 = n9398 & n9403;
  // upstream/rtl/vdp_cram:39
  assign n9405 = n9398 & n9402;
  // upstream/rtl/vdp_cram:39
  assign n9406 = n9399 & n9403;
  // upstream/rtl/vdp_cram:39
  assign n9407 = n9399 & n9402;
  // upstream/rtl/vdp_cram:39
  assign n9408 = n9400 & n9403;
  // upstream/rtl/vdp_cram:39
  assign n9409 = n9400 & n9402;
  // upstream/rtl/vdp_cram:39
  assign n9410 = n9401 & n9403;
  // upstream/rtl/vdp_cram:39
  assign n9411 = n9401 & n9402;
  // upstream/rtl/vdp_cram:39
  assign n9412 = n9202[1]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9413 = ~n9412;
  // upstream/rtl/vdp_cram:39
  assign n9414 = n9404 & n9413;
  // upstream/rtl/vdp_cram:39
  assign n9415 = n9404 & n9412;
  // upstream/rtl/vdp_cram:39
  assign n9416 = n9405 & n9413;
  // upstream/rtl/vdp_cram:39
  assign n9417 = n9405 & n9412;
  // upstream/rtl/vdp_cram:39
  assign n9418 = n9406 & n9413;
  // upstream/rtl/vdp_cram:39
  assign n9419 = n9406 & n9412;
  // upstream/rtl/vdp_cram:39
  assign n9420 = n9407 & n9413;
  // upstream/rtl/vdp_cram:39
  assign n9421 = n9407 & n9412;
  // upstream/rtl/vdp_cram:39
  assign n9422 = n9408 & n9413;
  // upstream/rtl/vdp_cram:39
  assign n9423 = n9408 & n9412;
  // upstream/rtl/vdp_cram:39
  assign n9424 = n9409 & n9413;
  // upstream/rtl/vdp_cram:39
  assign n9425 = n9409 & n9412;
  // upstream/rtl/vdp_cram:39
  assign n9426 = n9410 & n9413;
  // upstream/rtl/vdp_cram:39
  assign n9427 = n9410 & n9412;
  // upstream/rtl/vdp_cram:39
  assign n9428 = n9411 & n9413;
  // upstream/rtl/vdp_cram:39
  assign n9429 = n9411 & n9412;
  // upstream/rtl/vdp_cram:39
  assign n9430 = n9202[0]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9431 = ~n9430;
  // upstream/rtl/vdp_cram:39
  assign n9432 = n9414 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9433 = n9414 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9434 = n9415 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9435 = n9415 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9436 = n9416 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9437 = n9416 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9438 = n9417 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9439 = n9417 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9440 = n9418 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9441 = n9418 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9442 = n9419 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9443 = n9419 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9444 = n9420 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9445 = n9420 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9446 = n9421 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9447 = n9421 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9448 = n9422 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9449 = n9422 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9450 = n9423 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9451 = n9423 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9452 = n9424 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9453 = n9424 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9454 = n9425 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9455 = n9425 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9456 = n9426 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9457 = n9426 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9458 = n9427 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9459 = n9427 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9460 = n9428 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9461 = n9428 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9462 = n9429 & n9431;
  // upstream/rtl/vdp_cram:39
  assign n9463 = n9429 & n9430;
  // upstream/rtl/vdp_cram:39
  assign n9464 = ram[11:0]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9465 = n9432 ? cpu_d : n9464;
  // upstream/rtl/vdp_cram:39
  assign n9466 = ram[23:12]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9467 = n9433 ? cpu_d : n9466;
  // upstream/rtl/vdp_cram:39
  assign n9468 = ram[35:24]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9469 = n9434 ? cpu_d : n9468;
  // upstream/rtl/vdp_cram:39
  assign n9470 = ram[47:36]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9471 = n9435 ? cpu_d : n9470;
  // upstream/rtl/vdp_cram:39
  assign n9472 = ram[59:48]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9473 = n9436 ? cpu_d : n9472;
  // upstream/rtl/vdp_cram:39
  assign n9474 = ram[71:60]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9475 = n9437 ? cpu_d : n9474;
  // upstream/rtl/vdp_cram:39
  assign n9476 = ram[83:72]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9477 = n9438 ? cpu_d : n9476;
  // upstream/rtl/vdp_cram:39
  assign n9478 = ram[95:84]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9479 = n9439 ? cpu_d : n9478;
  // upstream/rtl/vdp_cram:39
  assign n9480 = ram[107:96]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9481 = n9440 ? cpu_d : n9480;
  // upstream/rtl/vdp_cram:39
  assign n9482 = ram[119:108]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9483 = n9441 ? cpu_d : n9482;
  // upstream/rtl/vdp_cram:39
  assign n9484 = ram[131:120]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9485 = n9442 ? cpu_d : n9484;
  // upstream/rtl/vdp_cram:39
  assign n9486 = ram[143:132]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9487 = n9443 ? cpu_d : n9486;
  // upstream/rtl/vdp_cram:39
  assign n9488 = ram[155:144]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9489 = n9444 ? cpu_d : n9488;
  // upstream/rtl/vdp_cram:39
  assign n9490 = ram[167:156]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9491 = n9445 ? cpu_d : n9490;
  // upstream/rtl/vdp_cram:39
  assign n9492 = ram[179:168]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9493 = n9446 ? cpu_d : n9492;
  // upstream/rtl/vdp_cram:39
  assign n9494 = ram[191:180]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9495 = n9447 ? cpu_d : n9494;
  // upstream/rtl/vdp_cram:39
  assign n9496 = ram[203:192]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9497 = n9448 ? cpu_d : n9496;
  // upstream/rtl/vdp_cram:39
  assign n9498 = ram[215:204]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9499 = n9449 ? cpu_d : n9498;
  // upstream/rtl/vdp_cram:39
  assign n9500 = ram[227:216]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9501 = n9450 ? cpu_d : n9500;
  // upstream/rtl/vdp_cram:39
  assign n9502 = ram[239:228]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9503 = n9451 ? cpu_d : n9502;
  // upstream/rtl/vdp_cram:39
  assign n9504 = ram[251:240]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9505 = n9452 ? cpu_d : n9504;
  // upstream/rtl/vdp_cram:39
  assign n9506 = ram[263:252]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9507 = n9453 ? cpu_d : n9506;
  // upstream/rtl/vdp_cram:39
  assign n9508 = ram[275:264]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9509 = n9454 ? cpu_d : n9508;
  // upstream/rtl/vdp_cram:39
  assign n9510 = ram[287:276]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9511 = n9455 ? cpu_d : n9510;
  // upstream/rtl/vdp_cram:39
  assign n9512 = ram[299:288]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9513 = n9456 ? cpu_d : n9512;
  // upstream/rtl/vdp_cram:39
  assign n9514 = ram[311:300]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9515 = n9457 ? cpu_d : n9514;
  // upstream/rtl/vdp_cram:39
  assign n9516 = ram[323:312]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9517 = n9458 ? cpu_d : n9516;
  // upstream/rtl/vdp_cram:39
  assign n9518 = ram[335:324]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9519 = n9459 ? cpu_d : n9518;
  // upstream/rtl/vdp_cram:39
  assign n9520 = ram[347:336]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9521 = n9460 ? cpu_d : n9520;
  // upstream/rtl/vdp_cram:39
  assign n9522 = ram[359:348]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9523 = n9461 ? cpu_d : n9522;
  // upstream/rtl/vdp_cram:39
  assign n9524 = ram[371:360]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9525 = n9462 ? cpu_d : n9524;
  // upstream/rtl/vdp_cram:39
  assign n9526 = ram[383:372]; // extract
  // upstream/rtl/vdp_cram:39
  assign n9527 = n9463 ? cpu_d : n9526;
  // upstream/rtl/vdp_cram:39
  assign n9528 = {n9527, n9525, n9523, n9521, n9519, n9517, n9515, n9513, n9511, n9509, n9507, n9505, n9503, n9501, n9499, n9497, n9495, n9493, n9491, n9489, n9487, n9485, n9483, n9481, n9479, n9477, n9475, n9473, n9471, n9469, n9467, n9465};
  // upstream/rtl/vdp_cram:54
  assign n9529 = ram[n9250 * 12 +: 12]; //(Bmux)
endmodule
