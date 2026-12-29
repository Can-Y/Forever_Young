// Derived from MiSTer NES T65(b), GHDL 6.0.0 conversion to Verilog-2001.
// Original notices, upstream revision and limitations in ORIGINS.txt.
// Copyright (c) 2002...2015
//               Daniel Wallner (jesus <at> opencores <dot> org)
//               Mike Johnson   (mikej <at> fpgaarcade <dot> com)
//               Wolfgang Scherr (WoS <at> pin4 <dot> at>
//               Morten Leikvoll ()
//
// All rights reserved
//
// Redistribution and use in source and synthezised forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// Redistributions of source code must retain the above copyright notice,
// this list of conditions and the following disclaimer.
//
// Redistributions in synthesized form must reproduce the above copyright
// notice, this list of conditions and the following disclaimer in the
// documentation and/or other materials provided with the distribution.
//
// Neither the name of the author nor the names of other contributors may
// be used to endorse or promote products derived from this software without
// specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
// THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
// PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE AUTHOR OR CONTRIBUTORS BE
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
// INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
// CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
// ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
// POSSIBILITY OF SUCH DAMAGE.
//

module T65_ALU
  (input  [1:0] mode,
   input  bcd_en,
   input  [4:0] op,
   input  [7:0] busa,
   input  [7:0] busb,
   input  [7:0] p_in,
   output [7:0] p_out,
   output [7:0] q);
  wire adc_z;
  wire adc_c;
  wire adc_v;
  wire adc_n;
  wire [7:0] adc_q;
  wire sbc_z;
  wire sbc_c;
  wire sbc_v;
  wire sbc_n;
  wire [7:0] sbc_q;
  wire [7:0] sbx_q;
  wire [3:0] n4199;
  wire n4200;
  wire [4:0] n4201;
  wire [6:0] n4202;
  wire [3:0] n4203;
  wire [4:0] n4205;
  wire [6:0] n4206;
  wire [6:0] n4207;
  wire [3:0] n4208;
  wire n4209;
  wire [4:0] n4210;
  wire [6:0] n4211;
  wire [3:0] n4212;
  wire [4:0] n4214;
  wire [6:0] n4215;
  wire [6:0] n4216;
  wire [3:0] n4217;
  wire n4219;
  wire [3:0] n4220;
  wire n4222;
  wire n4223;
  wire n4226;
  wire [4:0] n4227;
  wire n4229;
  wire n4230;
  wire n4231;
  wire n4232;
  wire [5:0] n4233;
  wire [5:0] n4235;
  wire [5:0] n4236;
  wire [5:0] n4237;
  wire n4238;
  wire [6:0] n4239;
  wire n4240;
  wire [6:0] n4241;
  wire n4242;
  wire n4243;
  wire [3:0] n4244;
  wire [4:0] n4245;
  wire [6:0] n4246;
  wire [3:0] n4247;
  wire [4:0] n4249;
  wire [6:0] n4250;
  wire [6:0] n4251;
  wire n4252;
  wire n4253;
  wire n4254;
  wire n4255;
  wire n4256;
  wire n4257;
  wire n4258;
  wire n4259;
  wire n4260;
  wire [4:0] n4261;
  wire n4263;
  wire n4264;
  wire n4265;
  wire n4266;
  wire [5:0] n4267;
  wire [5:0] n4269;
  wire [5:0] n4270;
  wire [5:0] n4271;
  wire n4272;
  wire [6:0] n4273;
  wire n4274;
  wire [6:0] n4275;
  wire n4276;
  wire n4277;
  wire [6:0] n4278;
  wire [3:0] n4279;
  wire [6:0] n4280;
  wire [3:0] n4281;
  wire [7:0] n4282;
  wire n4293;
  wire n4295;
  wire n4296;
  wire n4298;
  wire n4299;
  wire n4301;
  wire n4302;
  wire n4304;
  wire n4305;
  wire n4307;
  wire n4308;
  wire n4310;
  wire n4311;
  wire n4314;
  wire n4316;
  wire n4317;
  wire n4318;
  wire [3:0] n4319;
  wire [4:0] n4320;
  wire [6:0] n4321;
  wire [3:0] n4322;
  wire [4:0] n4324;
  wire [5:0] n4325;
  wire [6:0] n4326;
  wire [6:0] n4327;
  wire [3:0] n4328;
  wire [4:0] n4330;
  wire [5:0] n4331;
  wire [3:0] n4332;
  wire n4333;
  wire [4:0] n4334;
  wire [5:0] n4335;
  wire [5:0] n4336;
  wire [3:0] n4337;
  wire n4339;
  wire [3:0] n4340;
  wire n4342;
  wire n4343;
  wire n4346;
  wire n4347;
  wire n4348;
  wire n4349;
  wire n4350;
  wire n4351;
  wire n4352;
  wire n4353;
  wire n4354;
  wire n4355;
  wire n4356;
  wire [3:0] n4357;
  wire [3:0] n4358;
  wire [7:0] n4359;
  wire n4360;
  wire n4361;
  wire n4362;
  wire [4:0] n4363;
  wire [4:0] n4365;
  wire [4:0] n4366;
  wire [4:0] n4367;
  wire [3:0] n4368;
  wire [4:0] n4370;
  wire [5:0] n4371;
  wire [3:0] n4372;
  wire n4373;
  wire n4374;
  wire [6:0] n4375;
  wire n4376;
  wire [4:0] n4377;
  wire [5:0] n4378;
  wire [5:0] n4379;
  wire n4380;
  wire [4:0] n4381;
  wire [4:0] n4383;
  wire [4:0] n4384;
  wire [4:0] n4385;
  wire n4386;
  wire [4:0] n4387;
  wire [4:0] n4388;
  wire n4389;
  wire n4390;
  wire [5:0] n4391;
  wire [5:0] n4392;
  wire [3:0] n4393;
  wire [6:0] n4394;
  wire [3:0] n4395;
  wire [7:0] n4396;
  wire [7:0] n4403;
  wire n4405;
  wire [7:0] n4406;
  wire n4408;
  wire [7:0] n4409;
  wire n4411;
  wire n4413;
  wire n4415;
  wire n4417;
  wire n4419;
  wire [6:0] n4420;
  wire [7:0] n4422;
  wire n4423;
  wire n4425;
  wire [6:0] n4426;
  wire n4427;
  wire [7:0] n4428;
  wire n4429;
  wire n4431;
  wire [6:0] n4432;
  wire [7:0] n4434;
  wire n4435;
  wire n4437;
  wire n4438;
  wire [6:0] n4439;
  wire [7:0] n4440;
  wire n4441;
  wire n4443;
  wire n4444;
  wire [6:0] n4445;
  wire [6:0] n4446;
  wire [6:0] n4447;
  wire [7:0] n4448;
  wire n4449;
  wire n4450;
  wire n4451;
  wire n4452;
  wire n4453;
  wire [3:0] n4454;
  wire [3:0] n4455;
  wire [3:0] n4456;
  wire n4458;
  wire [3:0] n4459;
  wire [3:0] n4461;
  wire [3:0] n4462;
  wire [3:0] n4463;
  wire [3:0] n4464;
  wire [3:0] n4465;
  wire [3:0] n4466;
  wire n4468;
  wire [3:0] n4469;
  wire [3:0] n4471;
  wire n4474;
  wire [3:0] n4475;
  wire [3:0] n4476;
  wire n4477;
  wire n4478;
  wire [7:0] n4479;
  wire [7:0] n4480;
  wire n4482;
  wire n4483;
  wire n4485;
  wire [7:0] n4487;
  wire n4489;
  wire [7:0] n4491;
  wire n4493;
  wire [14:0] n4494;
  wire n4495;
  reg n4496;
  wire n4497;
  reg n4498;
  wire n4500;
  reg [7:0] n4502;
  reg [7:0] n4503;
  wire n4505;
  wire n4507;
  wire n4509;
  wire n4510;
  wire n4512;
  wire n4513;
  wire n4515;
  wire n4516;
  wire [7:0] n4517;
  wire n4519;
  wire n4522;
  wire n4524;
  wire n4525;
  wire n4526;
  wire n4528;
  wire n4531;
  wire n4533;
  wire n4534;
  wire n4536;
  wire n4539;
  wire [4:0] n4540;
  reg n4541;
  wire n4542;
  reg n4543;
  reg n4544;
  wire [3:0] n4545;
  wire n4547;
  wire [7:0] n4548;
  wire [7:0] n4550;
  assign p_out = n4550;
  assign q = n4548;
  // T65_ALU L73
  assign adc_z = n4226;
  // T65_ALU L74
  assign adc_c = n4277;
  // T65_ALU L75
  assign adc_v = n4260;
  // T65_ALU L76
  assign adc_n = n4252;
  // T65_ALU L77
  assign adc_q = n4282;
  // T65_ALU L78
  assign sbc_z = n4346;
  // T65_ALU L79
  assign sbc_c = n4348;
  // T65_ALU L80
  assign sbc_v = n4355;
  // T65_ALU L81
  assign sbc_n = n4356;
  // T65_ALU L82
  assign sbc_q = n4396;
  // T65_ALU L83
  assign sbx_q = n4359;
  assign n4199 = busa[3:0];
  assign n4200 = p_in[0];
  // T65_ALU L92
  assign n4201 = {n4199, n4200};
  // T65_ALU L92
  assign n4202 = {2'b0, n4201};  // uext
  assign n4203 = busb[3:0];
  // T65_ALU L92
  assign n4205 = {n4203, 1'b1};
  // T65_ALU L92
  assign n4206 = {2'b0, n4205};  // uext
  // T65_ALU L92
  assign n4207 = n4202 + n4206;
  assign n4208 = busa[7:4];
  assign n4209 = n4207[5];
  // T65_ALU L93
  assign n4210 = {n4208, n4209};
  // T65_ALU L93
  assign n4211 = {2'b0, n4210};  // uext
  assign n4212 = busb[7:4];
  // T65_ALU L93
  assign n4214 = {n4212, 1'b1};
  // T65_ALU L93
  assign n4215 = {2'b0, n4214};  // uext
  // T65_ALU L93
  assign n4216 = n4211 + n4215;
  assign n4217 = n4207[4:1];
  // T65_ALU L100
  assign n4219 = n4217 == 4'b0000;
  assign n4220 = n4216[4:1];
  // T65_ALU L100
  assign n4222 = n4220 == 4'b0000;
  // T65_ALU L100
  assign n4223 = n4222 & n4219;
  // T65_ALU L100
  assign n4226 = n4223 ? 1'b1 : 1'b0;
  assign n4227 = n4207[5:1];
  // T65_ALU L106
  assign n4229 = $unsigned(n4227) > $unsigned(5'b01001);
  assign n4230 = p_in[3];
  // T65_ALU L106
  assign n4231 = n4230 & n4229;
  // T65_ALU L106
  assign n4232 = bcd_en & n4231;
  assign n4233 = n4207[6:1];
  // T65_ALU L107
  assign n4235 = n4233 + 6'b000110;
  assign n4236 = n4207[6:1];
  // T65_ALU L106
  assign n4237 = n4232 ? n4235 : n4236;
  assign n4238 = n4207[0];
  // T65_ALU L88
  assign n4239 = {n4237, n4238};
  assign n4240 = n4239[6];
  // T65_ALU L88
  assign n4241 = {n4237, n4238};
  assign n4242 = n4241[5];
  // T65_ALU L110
  assign n4243 = n4240 | n4242;
  assign n4244 = busa[7:4];
  // T65_ALU L111
  assign n4245 = {n4244, n4243};
  // T65_ALU L111
  assign n4246 = {2'b0, n4245};  // uext
  assign n4247 = busb[7:4];
  // T65_ALU L111
  assign n4249 = {n4247, 1'b1};
  // T65_ALU L111
  assign n4250 = {2'b0, n4249};  // uext
  // T65_ALU L111
  assign n4251 = n4246 + n4250;
  assign n4252 = n4251[4];
  assign n4253 = n4251[4];
  assign n4254 = busa[7];
  // T65_ALU L114
  assign n4255 = n4253 ^ n4254;
  assign n4256 = busa[7];
  assign n4257 = busb[7];
  // T65_ALU L114
  assign n4258 = n4256 ^ n4257;
  // T65_ALU L114
  assign n4259 = ~n4258;
  // T65_ALU L114
  assign n4260 = n4255 & n4259;
  assign n4261 = n4251[5:1];
  // T65_ALU L120
  assign n4263 = $unsigned(n4261) > $unsigned(5'b01001);
  assign n4264 = p_in[3];
  // T65_ALU L120
  assign n4265 = n4264 & n4263;
  // T65_ALU L120
  assign n4266 = bcd_en & n4265;
  assign n4267 = n4251[6:1];
  // T65_ALU L121
  assign n4269 = n4267 + 6'b000110;
  assign n4270 = n4251[6:1];
  // T65_ALU L120
  assign n4271 = n4266 ? n4269 : n4270;
  assign n4272 = n4251[0];
  // T65_ALU L89
  assign n4273 = {n4271, n4272};
  assign n4274 = n4273[6];
  // T65_ALU L89
  assign n4275 = {n4271, n4272};
  assign n4276 = n4275[5];
  // T65_ALU L124
  assign n4277 = n4274 | n4276;
  // T65_ALU L89
  assign n4278 = {n4271, n4272};
  assign n4279 = n4278[4:1];
  // T65_ALU L88
  assign n4280 = {n4237, n4238};
  assign n4281 = n4280[4:1];
  // T65_ALU L126
  assign n4282 = {n4279, n4281};
  // T65_ALU L136
  assign n4293 = op == 5'b00001;
  // T65_ALU L137
  assign n4295 = op == 5'b00011;
  // T65_ALU L136
  assign n4296 = n4293 | n4295;
  // T65_ALU L138
  assign n4298 = op == 5'b00101;
  // T65_ALU L137
  assign n4299 = n4296 | n4298;
  // T65_ALU L139
  assign n4301 = op == 5'b00111;
  // T65_ALU L138
  assign n4302 = n4299 | n4301;
  // T65_ALU L140
  assign n4304 = op == 5'b01001;
  // T65_ALU L139
  assign n4305 = n4302 | n4304;
  // T65_ALU L141
  assign n4307 = op == 5'b01011;
  // T65_ALU L140
  assign n4308 = n4305 | n4307;
  // T65_ALU L143
  assign n4310 = op == 5'b01110;
  // T65_ALU L141
  assign n4311 = n4308 | n4310;
  // T65_ALU L136
  assign n4314 = n4311 ? 1'b1 : 1'b0;
  assign n4316 = p_in[0];
  // T65_ALU L148
  assign n4317 = ~n4314;
  // T65_ALU L148
  assign n4318 = n4316 | n4317;
  assign n4319 = busa[3:0];
  // T65_ALU L149
  assign n4320 = {n4319, n4318};
  // T65_ALU L149
  assign n4321 = {2'b0, n4320};  // uext
  assign n4322 = busb[3:0];
  // T65_ALU L149
  assign n4324 = {n4322, 1'b1};
  // T65_ALU L149
  assign n4325 = {1'b0, n4324};  // uext
  // T65_ALU L149
  assign n4326 = {1'b0, n4325};  // uext
  // T65_ALU L149
  assign n4327 = n4321 - n4326;
  assign n4328 = busa[7:4];
  // T65_ALU L150
  assign n4330 = {n4328, 1'b0};
  // T65_ALU L150
  assign n4331 = {1'b0, n4330};  // uext
  assign n4332 = busb[7:4];
  assign n4333 = n4327[5];
  // T65_ALU L150
  assign n4334 = {n4332, n4333};
  // T65_ALU L150
  assign n4335 = {1'b0, n4334};  // uext
  // T65_ALU L150
  assign n4336 = n4331 - n4335;
  assign n4337 = n4327[4:1];
  // T65_ALU L157
  assign n4339 = n4337 == 4'b0000;
  assign n4340 = n4336[4:1];
  // T65_ALU L157
  assign n4342 = n4340 == 4'b0000;
  // T65_ALU L157
  assign n4343 = n4342 & n4339;
  // T65_ALU L157
  assign n4346 = n4343 ? 1'b1 : 1'b0;
  assign n4347 = n4336[5];
  // T65_ALU L163
  assign n4348 = ~n4347;
  assign n4349 = n4336[4];
  assign n4350 = busa[7];
  // T65_ALU L164
  assign n4351 = n4349 ^ n4350;
  assign n4352 = busa[7];
  assign n4353 = busb[7];
  // T65_ALU L164
  assign n4354 = n4352 ^ n4353;
  // T65_ALU L164
  assign n4355 = n4351 & n4354;
  assign n4356 = n4336[4];
  assign n4357 = n4336[4:1];
  assign n4358 = n4327[4:1];
  // T65_ALU L167
  assign n4359 = {n4357, n4358};
  assign n4360 = p_in[3];
  // T65_ALU L169
  assign n4361 = bcd_en & n4360;
  assign n4362 = n4327[5];
  assign n4363 = n4327[5:1];
  // T65_ALU L171
  assign n4365 = n4363 - 5'b00110;
  assign n4366 = n4327[5:1];
  // T65_ALU L170
  assign n4367 = n4362 ? n4365 : n4366;
  assign n4368 = busa[7:4];
  // T65_ALU L173
  assign n4370 = {n4368, 1'b0};
  // T65_ALU L173
  assign n4371 = {1'b0, n4370};  // uext
  assign n4372 = busb[7:4];
  assign n4373 = n4327[0];
  assign n4374 = n4327[6];
  // T65_ALU L130
  assign n4375 = {n4374, n4367, n4373};
  assign n4376 = n4375[6];
  // T65_ALU L173
  assign n4377 = {n4372, n4376};
  // T65_ALU L173
  assign n4378 = {1'b0, n4377};  // uext
  // T65_ALU L173
  assign n4379 = n4371 - n4378;
  assign n4380 = n4379[5];
  assign n4381 = n4379[5:1];
  // T65_ALU L175
  assign n4383 = n4381 - 5'b00110;
  assign n4384 = n4379[5:1];
  // T65_ALU L174
  assign n4385 = n4380 ? n4383 : n4384;
  assign n4386 = n4379[0];
  assign n4387 = n4327[5:1];
  // T65_ALU L169
  assign n4388 = n4361 ? n4367 : n4387;
  assign n4389 = n4327[6];
  assign n4390 = n4327[0];
  // T65_ALU L169
  assign n4391 = {n4385, n4386};
  // T65_ALU L169
  assign n4392 = n4361 ? n4391 : n4336;
  assign n4393 = n4392[4:1];
  // T65_ALU L130
  assign n4394 = {n4389, n4388, n4390};
  assign n4395 = n4394[4:1];
  // T65_ALU L179
  assign n4396 = {n4393, n4395};
  // T65_ALU L196
  assign n4403 = busa | busb;
  // T65_ALU L195
  assign n4405 = op == 5'b00000;
  // T65_ALU L198
  assign n4406 = busa & busb;
  // T65_ALU L197
  assign n4408 = op == 5'b00001;
  // T65_ALU L200
  assign n4409 = busa ^ busb;
  // T65_ALU L199
  assign n4411 = op == 5'b00010;
  // T65_ALU L201
  assign n4413 = op == 5'b00011;
  // T65_ALU L205
  assign n4415 = op == 5'b00110;
  // T65_ALU L207
  assign n4417 = op == 5'b10001;
  // T65_ALU L210
  assign n4419 = op == 5'b00111;
  assign n4420 = busa[6:0];
  // T65_ALU L215
  assign n4422 = {n4420, 1'b0};
  assign n4423 = busa[7];
  // T65_ALU L214
  assign n4425 = op == 5'b01000;
  assign n4426 = busa[6:0];
  assign n4427 = p_in[0];
  // T65_ALU L218
  assign n4428 = {n4426, n4427};
  assign n4429 = busa[7];
  // T65_ALU L217
  assign n4431 = op == 5'b01001;
  assign n4432 = busa[7:1];
  // T65_ALU L221
  assign n4434 = {1'b0, n4432};
  assign n4435 = busa[0];
  // T65_ALU L220
  assign n4437 = op == 5'b01010;
  assign n4438 = p_in[0];
  assign n4439 = busa[7:1];
  // T65_ALU L224
  assign n4440 = {n4438, n4439};
  assign n4441 = busa[0];
  // T65_ALU L223
  assign n4443 = op == 5'b01011;
  assign n4444 = p_in[0];
  assign n4445 = busa[7:1];
  assign n4446 = busb[7:1];
  // T65_ALU L227
  assign n4447 = n4445 & n4446;
  // T65_ALU L227
  assign n4448 = {n4444, n4447};
  assign n4449 = n4448[5];
  assign n4450 = n4448[6];
  // T65_ALU L228
  assign n4451 = n4449 ^ n4450;
  assign n4452 = p_in[3];
  // T65_ALU L230
  assign n4453 = bcd_en & n4452;
  assign n4454 = busa[3:0];
  assign n4455 = busb[3:0];
  // T65_ALU L231
  assign n4456 = n4454 & n4455;
  // T65_ALU L231
  assign n4458 = $unsigned(n4456) > $unsigned(4'b0100);
  assign n4459 = n4448[3:0];
  // T65_ALU L232
  assign n4461 = n4459 + 4'b0110;
  assign n4462 = n4448[3:0];
  // T65_ALU L231
  assign n4463 = n4458 ? n4461 : n4462;
  assign n4464 = busa[7:4];
  assign n4465 = busb[7:4];
  // T65_ALU L234
  assign n4466 = n4464 & n4465;
  // T65_ALU L234
  assign n4468 = $unsigned(n4466) > $unsigned(4'b0100);
  assign n4469 = n4448[7:4];
  // T65_ALU L235
  assign n4471 = n4469 + 4'b0110;
  // T65_ALU L234
  assign n4474 = n4468 ? 1'b1 : 1'b0;
  assign n4475 = n4448[7:4];
  // T65_ALU L234
  assign n4476 = n4468 ? n4471 : n4475;
  assign n4477 = n4448[6];
  // T65_ALU L230
  assign n4478 = n4453 ? n4474 : n4477;
  // T65_ALU L230
  assign n4479 = {n4476, n4463};
  // T65_ALU L230
  assign n4480 = n4453 ? n4479 : n4448;
  // T65_ALU L226
  assign n4482 = op == 5'b01111;
  assign n4483 = busb[6];
  // T65_ALU L243
  assign n4485 = op == 5'b01100;
  // T65_ALU L246
  assign n4487 = busa - 8'b00000001;
  // T65_ALU L245
  assign n4489 = op == 5'b01101;
  // T65_ALU L248
  assign n4491 = busa + 8'b00000001;
  // T65_ALU L247
  assign n4493 = op == 5'b01110;
  // T65_ALU L194
  assign n4494 = {n4493, n4489, n4485, n4482, n4443, n4437, n4431, n4425, n4419, n4417, n4415, n4413, n4411, n4408, n4405};
  assign n4495 = p_in[0];
  // T65_ALU L194
  always @*
    case (n4494)
      15'b100000000000000: n4496 = n4495;
      15'b010000000000000: n4496 = n4495;
      15'b001000000000000: n4496 = n4495;
      15'b000100000000000: n4496 = n4478;
      15'b000010000000000: n4496 = n4441;
      15'b000001000000000: n4496 = n4435;
      15'b000000100000000: n4496 = n4429;
      15'b000000010000000: n4496 = n4423;
      15'b000000001000000: n4496 = sbc_c;
      15'b000000000100000: n4496 = sbc_c;
      15'b000000000010000: n4496 = sbc_c;
      15'b000000000001000: n4496 = adc_c;
      15'b000000000000100: n4496 = n4495;
      15'b000000000000010: n4496 = n4495;
      15'b000000000000001: n4496 = n4495;
      default: n4496 = n4495;
    endcase
  assign n4497 = p_in[6];
  // T65_ALU L194
  always @*
    case (n4494)
      15'b100000000000000: n4498 = n4497;
      15'b010000000000000: n4498 = n4497;
      15'b001000000000000: n4498 = n4483;
      15'b000100000000000: n4498 = n4451;
      15'b000010000000000: n4498 = n4497;
      15'b000001000000000: n4498 = n4497;
      15'b000000100000000: n4498 = n4497;
      15'b000000010000000: n4498 = n4497;
      15'b000000001000000: n4498 = sbc_v;
      15'b000000000100000: n4498 = n4497;
      15'b000000000010000: n4498 = n4497;
      15'b000000000001000: n4498 = adc_v;
      15'b000000000000100: n4498 = n4497;
      15'b000000000000010: n4498 = n4497;
      15'b000000000000001: n4498 = n4497;
      default: n4498 = n4497;
    endcase
  assign n4500 = p_in[7];
  // T65_ALU L194
  always @*
    case (n4494)
      15'b100000000000000: n4502 = n4491;
      15'b010000000000000: n4502 = n4487;
      15'b001000000000000: n4502 = busa;
      15'b000100000000000: n4502 = n4448;
      15'b000010000000000: n4502 = n4440;
      15'b000001000000000: n4502 = n4434;
      15'b000000100000000: n4502 = n4428;
      15'b000000010000000: n4502 = n4422;
      15'b000000001000000: n4502 = sbc_q;
      15'b000000000100000: n4502 = sbx_q;
      15'b000000000010000: n4502 = busa;
      15'b000000000001000: n4502 = adc_q;
      15'b000000000000100: n4502 = n4409;
      15'b000000000000010: n4502 = n4406;
      15'b000000000000001: n4502 = n4403;
      default: n4502 = busa;
    endcase
  // T65_ALU L194
  always @*
    case (n4494)
      15'b100000000000000: n4503 = busa;
      15'b010000000000000: n4503 = busa;
      15'b001000000000000: n4503 = busa;
      15'b000100000000000: n4503 = n4480;
      15'b000010000000000: n4503 = busa;
      15'b000001000000000: n4503 = busa;
      15'b000000100000000: n4503 = busa;
      15'b000000010000000: n4503 = busa;
      15'b000000001000000: n4503 = busa;
      15'b000000000100000: n4503 = busa;
      15'b000000000010000: n4503 = busa;
      15'b000000000001000: n4503 = busa;
      15'b000000000000100: n4503 = busa;
      15'b000000000000010: n4503 = busa;
      15'b000000000000001: n4503 = busa;
      default: n4503 = busa;
    endcase
  // T65_ALU L255
  assign n4505 = op == 5'b00011;
  // T65_ALU L258
  assign n4507 = op == 5'b00110;
  // T65_ALU L258
  assign n4509 = op == 5'b00111;
  // T65_ALU L258
  assign n4510 = n4507 | n4509;
  // T65_ALU L258
  assign n4512 = op == 5'b10001;
  // T65_ALU L258
  assign n4513 = n4510 | n4512;
  // T65_ALU L261
  assign n4515 = op == 5'b00100;
  assign n4516 = busb[7];
  // T65_ALU L264
  assign n4517 = busa & busb;
  // T65_ALU L264
  assign n4519 = n4517 == 8'b00000000;
  // T65_ALU L264
  assign n4522 = n4519 ? 1'b1 : 1'b0;
  // T65_ALU L262
  assign n4524 = op == 5'b01100;
  assign n4525 = n4502[7];
  assign n4526 = n4502[7];
  // T65_ALU L272
  assign n4528 = n4502 == 8'b00000000;
  // T65_ALU L272
  assign n4531 = n4528 ? 1'b1 : 1'b0;
  // T65_ALU L269
  assign n4533 = op == 5'b10000;
  assign n4534 = n4502[7];
  // T65_ALU L279
  assign n4536 = n4502 == 8'b00000000;
  // T65_ALU L279
  assign n4539 = n4536 ? 1'b1 : 1'b0;
  // T65_ALU L254
  assign n4540 = {n4533, n4524, n4515, n4513, n4505};
  // T65_ALU L254
  always @*
    case (n4540)
      5'b10000: n4541 = n4526;
      5'b01000: n4541 = n4496;
      5'b00100: n4541 = n4496;
      5'b00010: n4541 = n4496;
      5'b00001: n4541 = n4496;
      default: n4541 = n4496;
    endcase
  assign n4542 = p_in[1];
  // T65_ALU L254
  always @*
    case (n4540)
      5'b10000: n4543 = n4531;
      5'b01000: n4543 = n4522;
      5'b00100: n4543 = n4542;
      5'b00010: n4543 = sbc_z;
      5'b00001: n4543 = adc_z;
      default: n4543 = n4539;
    endcase
  // T65_ALU L254
  always @*
    case (n4540)
      5'b10000: n4544 = n4525;
      5'b01000: n4544 = n4516;
      5'b00100: n4544 = n4500;
      5'b00010: n4544 = sbc_n;
      5'b00001: n4544 = adc_n;
      default: n4544 = n4534;
    endcase
  assign n4545 = p_in[5:2];
  // T65_ALU L286
  assign n4547 = op == 5'b01111;
  // T65_ALU L286
  assign n4548 = n4547 ? n4503 : n4502;
  // T65_ALU L65
  assign n4550 = {n4544, n4498, n4545, n4543, n4541};
endmodule
