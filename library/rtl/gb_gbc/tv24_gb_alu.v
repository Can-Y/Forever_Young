// ****
// T80(b) core. In an effort to merge and maintain bug fixes ....
//
//
// Ver 301 parity flag is just parity for 8080, also overflow for Z80, by Sean Riddle
// Ver 300 started tidyup
// MikeJ March 2005
// Latest version from www.fpgaarcade.com (original www.opencores.org)
//
// ****
//
// Z80 compatible microprocessor core
//
// Version : 0247
//
// Copyright (c) 2001-2002 Daniel Wallner (jesus@opencores.org)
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
// Please report bugs to the author, but before you do so, please
// make sure that this is not a derivative work and that
// you have the latest version of this file.
//
// The latest version of this file can be found at:
//      http://www.opencores.org/cvsweb.shtml/t80/
//
// Limitations :
//
// File history :
//
//      0214 : Fixed mostly flags, only the block instructions now fail the zex regression test
//
//      0238 : Fixed zero flag for 16 bit SBC and ADC
//
//      0240 : Added GB operations
//
//      0242 : Cleanup
//
//      0247 : Cleanup
//
// TV24 Game Boy. Derived from T80_ALU via GHDL 6; see STATUS.md for provenance.
module tv24_gb_alu
  (input  arith16,
   input  z16,
   input  [3:0] alu_op,
   input  rot_akku,
   input  [5:0] ir,
   input  [1:0] iset,
   input  [7:0] busa,
   input  [7:0] busb,
   input  [7:0] f_in,
   output [7:0] q,
   output [7:0] f_out);
  wire usecarry;
  wire carry7_v;
  wire halfcarry_v;
  wire carry_v;
  wire [7:0] q_v;
  wire [7:0] bitmask;
  wire [2:0] n7131;
  wire n7134;
  wire n7137;
  wire n7140;
  wire n7143;
  wire n7146;
  wire n7149;
  wire n7152;
  wire [6:0] n7154;
  reg [7:0] n7155;
  wire n7156;
  wire n7157;
  wire n7158;
  wire n7159;
  wire [3:0] n7161;
  wire [3:0] n7162;
  wire n7163;
  wire n7164;
  wire n7165;
  wire n7166;
  wire n7167;
  wire [3:0] n7172;
  wire [3:0] n7173;
  wire [4:0] n7176;
  wire [5:0] n7177;
  wire [4:0] n7179;
  wire [5:0] n7181;
  wire [5:0] n7182;
  wire n7184;
  wire [3:0] n7185;
  wire [2:0] n7187;
  wire [2:0] n7188;
  wire n7189;
  wire [2:0] n7194;
  wire [2:0] n7195;
  wire [3:0] n7198;
  wire [4:0] n7199;
  wire [3:0] n7201;
  wire [4:0] n7203;
  wire [4:0] n7204;
  wire n7206;
  wire [2:0] n7207;
  wire n7209;
  wire n7210;
  wire n7211;
  wire n7216;
  wire n7217;
  wire [1:0] n7220;
  wire [2:0] n7221;
  wire [1:0] n7223;
  wire [2:0] n7225;
  wire [2:0] n7226;
  wire n7228;
  wire n7229;
  wire [2:0] n7240;
  wire n7242;
  wire n7244;
  wire n7245;
  wire n7247;
  wire n7248;
  wire n7250;
  wire n7252;
  wire n7253;
  wire n7255;
  wire n7256;
  wire [7:0] n7257;
  wire n7260;
  wire [7:0] n7261;
  wire n7264;
  wire [7:0] n7265;
  wire [3:0] n7267;
  reg n7270;
  reg n7271;
  reg n7272;
  reg [7:0] n7273;
  wire n7283;
  wire n7285;
  wire n7286;
  wire n7288;
  wire n7289;
  wire [2:0] n7290;
  wire n7292;
  wire n7294;
  wire n7295;
  wire n7297;
  wire n7298;
  wire n7300;
  wire n7301;
  wire n7303;
  wire n7304;
  wire n7305;
  wire n7306;
  wire n7307;
  wire n7308;
  wire n7309;
  wire n7310;
  wire n7311;
  wire n7312;
  wire n7313;
  wire n7314;
  wire n7315;
  wire n7316;
  wire n7317;
  wire n7318;
  wire n7319;
  wire n7320;
  reg n7321;
  wire n7323;
  wire n7324;
  wire n7325;
  wire n7326;
  wire n7328;
  wire n7330;
  wire n7331;
  wire n7333;
  wire n7334;
  wire n7336;
  wire n7337;
  wire n7339;
  wire n7340;
  wire n7342;
  wire n7343;
  wire n7345;
  wire n7346;
  wire n7348;
  wire n7349;
  wire n7353;
  wire n7354;
  wire [8:0] n7355;
  wire [3:0] n7356;
  wire n7358;
  wire n7359;
  wire n7360;
  wire [8:0] n7361;
  wire [8:0] n7363;
  wire [8:0] n7364;
  wire [8:0] n7365;
  wire [4:0] n7366;
  wire n7368;
  wire n7369;
  wire n7370;
  wire [8:0] n7372;
  wire [8:0] n7373;
  wire n7374;
  wire [8:0] n7375;
  wire [8:0] n7377;
  wire n7378;
  wire n7379;
  wire n7381;
  wire n7382;
  wire [7:0] n7383;
  wire [8:0] n7384;
  wire [8:0] n7385;
  wire [8:0] n7386;
  wire n7387;
  wire [8:0] n7389;
  wire [8:0] n7390;
  wire [8:0] n7391;
  wire n7394;
  wire n7395;
  wire n7396;
  wire [7:0] n7397;
  wire [7:0] n7398;
  wire n7400;
  wire n7403;
  wire n7405;
  wire n7406;
  wire n7407;
  wire n7408;
  wire n7409;
  wire n7410;
  wire n7411;
  wire n7412;
  wire n7413;
  wire n7414;
  wire n7415;
  wire n7416;
  wire n7417;
  wire n7418;
  wire n7419;
  wire n7420;
  wire n7422;
  wire [3:0] n7423;
  wire n7424;
  wire [3:0] n7425;
  wire [3:0] n7426;
  wire [3:0] n7427;
  wire [7:0] n7435;
  wire n7436;
  wire n7439;
  wire [7:0] n7442;
  wire n7443;
  wire [7:0] n7444;
  wire n7445;
  wire n7446;
  wire [7:0] n7447;
  wire n7448;
  wire n7449;
  wire [7:0] n7450;
  wire n7451;
  wire n7452;
  wire [7:0] n7453;
  wire n7454;
  wire n7455;
  wire [7:0] n7456;
  wire n7457;
  wire n7458;
  wire [7:0] n7459;
  wire n7460;
  wire n7461;
  wire [7:0] n7462;
  wire n7463;
  wire n7464;
  wire n7465;
  wire n7467;
  wire n7469;
  wire n7470;
  wire [7:0] n7471;
  wire n7474;
  wire n7480;
  wire [2:0] n7485;
  wire n7487;
  wire n7489;
  wire n7490;
  wire n7492;
  wire [7:0] n7493;
  wire n7495;
  wire [7:0] n7496;
  wire [7:0] n7497;
  wire n7499;
  wire [2:0] n7500;
  wire [6:0] n7501;
  wire n7502;
  wire n7503;
  wire n7505;
  wire [6:0] n7506;
  wire n7507;
  wire n7508;
  wire n7510;
  wire [6:0] n7511;
  wire n7512;
  wire n7513;
  wire n7515;
  wire [6:0] n7516;
  wire n7517;
  wire n7518;
  wire n7520;
  wire [6:0] n7521;
  wire n7523;
  wire n7525;
  wire [3:0] n7526;
  wire [3:0] n7527;
  wire n7530;
  wire [6:0] n7531;
  wire n7532;
  wire n7533;
  wire n7535;
  wire [6:0] n7536;
  wire n7538;
  wire [6:0] n7539;
  reg n7540;
  wire n7541;
  wire n7542;
  wire n7543;
  wire n7544;
  wire n7545;
  reg n7546;
  wire [2:0] n7547;
  wire [2:0] n7548;
  wire [2:0] n7549;
  wire [2:0] n7550;
  wire [2:0] n7551;
  wire [2:0] n7552;
  wire [2:0] n7553;
  wire [2:0] n7554;
  reg [2:0] n7555;
  wire [2:0] n7556;
  wire [2:0] n7557;
  wire [2:0] n7558;
  wire [2:0] n7559;
  wire [2:0] n7560;
  wire [2:0] n7561;
  wire [2:0] n7562;
  wire [2:0] n7563;
  reg [2:0] n7564;
  wire n7565;
  wire n7566;
  wire n7567;
  wire n7568;
  reg n7569;
  wire [7:0] n7579;
  wire n7580;
  wire n7583;
  wire [7:0] n7584;
  wire n7585;
  wire [7:0] n7586;
  wire n7587;
  wire n7588;
  wire [7:0] n7589;
  wire n7590;
  wire n7591;
  wire [7:0] n7592;
  wire n7593;
  wire n7594;
  wire [7:0] n7595;
  wire n7596;
  wire n7597;
  wire [7:0] n7598;
  wire n7599;
  wire n7600;
  wire [7:0] n7601;
  wire n7602;
  wire n7603;
  wire [7:0] n7604;
  wire n7605;
  wire n7606;
  wire n7607;
  wire n7609;
  wire n7611;
  wire n7612;
  wire n7613;
  wire n7614;
  wire n7616;
  wire n7618;
  wire n7620;
  wire [6:0] n7621;
  wire n7622;
  reg n7623;
  wire n7624;
  reg n7625;
  wire n7626;
  reg n7627;
  wire n7628;
  reg n7629;
  wire n7630;
  reg n7631;
  wire [2:0] n7634;
  wire n7637;
  wire n7638;
  wire n7639;
  wire n7640;
  wire n7641;
  wire n7642;
  reg n7644;
  wire [2:0] n7645;
  wire [2:0] n7646;
  wire [2:0] n7647;
  wire [2:0] n7648;
  wire [2:0] n7649;
  wire [2:0] n7650;
  reg [2:0] n7652;
  wire [2:0] n7653;
  wire [2:0] n7654;
  wire [2:0] n7655;
  wire [2:0] n7656;
  wire [2:0] n7657;
  wire [2:0] n7658;
  reg [2:0] n7660;
  wire n7661;
  wire n7662;
  wire n7663;
  wire n7664;
  wire n7665;
  wire n7666;
  reg n7668;
  wire [7:0] n7676;
  wire [7:0] n7679;
  wire [7:0] n7680;
  assign q = n7676; //(module output)
  assign f_out = n7680; //(module output)
  assign usecarry = n7159; // (signal)
  assign carry7_v = n7206; // (signal)
  assign halfcarry_v = n7184; // (signal)
  assign carry_v = n7228; // (signal)
  assign q_v = n7679; // (signal)
  assign bitmask = n7155; // (signal)
  assign n7131 = ir[5:3]; // extract
  assign n7134 = n7131 == 3'b000;
  assign n7137 = n7131 == 3'b001;
  assign n7140 = n7131 == 3'b010;
  assign n7143 = n7131 == 3'b011;
  assign n7146 = n7131 == 3'b100;
  assign n7149 = n7131 == 3'b101;
  assign n7152 = n7131 == 3'b110;
  assign n7154 = {n7152, n7149, n7146, n7143, n7140, n7137, n7134};
  always @*
    case (n7154)
      7'b1000000: n7155 = 8'b01000000;
      7'b0100000: n7155 = 8'b00100000;
      7'b0010000: n7155 = 8'b00010000;
      7'b0001000: n7155 = 8'b00001000;
      7'b0000100: n7155 = 8'b00000100;
      7'b0000010: n7155 = 8'b00000010;
      7'b0000001: n7155 = 8'b00000001;
      default: n7155 = 8'b10000000;
    endcase
  assign n7156 = alu_op[2]; // extract
  assign n7157 = ~n7156;
  assign n7158 = alu_op[0]; // extract
  assign n7159 = n7157 & n7158;
  assign n7161 = busa[3:0]; // extract
  assign n7162 = busb[3:0]; // extract
  assign n7163 = alu_op[1]; // extract
  assign n7164 = alu_op[1]; // extract
  assign n7165 = f_in[4]; // extract
  assign n7166 = usecarry & n7165;
  assign n7167 = n7164 ^ n7166;
  assign n7172 = ~n7162;
  assign n7173 = n7163 ? n7172 : n7162;
  assign n7176 = {1'b0, n7161};
  assign n7177 = {n7176, n7167};
  assign n7179 = {1'b0, n7173};
  assign n7181 = {n7179, 1'b1};
  assign n7182 = n7177 + n7181;
  assign n7184 = n7182[5]; // extract
  assign n7185 = n7182[4:1]; // extract
  assign n7187 = busa[6:4]; // extract
  assign n7188 = busb[6:4]; // extract
  assign n7189 = alu_op[1]; // extract
  assign n7194 = ~n7188;
  assign n7195 = n7189 ? n7194 : n7188;
  assign n7198 = {1'b0, n7187};
  assign n7199 = {n7198, halfcarry_v};
  assign n7201 = {1'b0, n7195};
  assign n7203 = {n7201, 1'b1};
  assign n7204 = n7199 + n7203;
  assign n7206 = n7204[4]; // extract
  assign n7207 = n7204[3:1]; // extract
  assign n7209 = busa[7]; // extract
  assign n7210 = busb[7]; // extract
  assign n7211 = alu_op[1]; // extract
  assign n7216 = ~n7210;
  assign n7217 = n7211 ? n7216 : n7210;
  assign n7220 = {1'b0, n7209};
  assign n7221 = {n7220, carry7_v};
  assign n7223 = {1'b0, n7217};
  assign n7225 = {n7223, 1'b1};
  assign n7226 = n7221 + n7225;
  assign n7228 = n7226[2]; // extract
  assign n7229 = n7226[1]; // extract
  assign n7240 = alu_op[2:0]; // extract
  assign n7242 = n7240 == 3'b000;
  assign n7244 = n7240 == 3'b001;
  assign n7245 = n7242 | n7244;
  assign n7247 = ~carry_v;
  assign n7248 = ~halfcarry_v;
  assign n7250 = n7240 == 3'b010;
  assign n7252 = n7240 == 3'b011;
  assign n7253 = n7250 | n7252;
  assign n7255 = n7240 == 3'b111;
  assign n7256 = n7253 | n7255;
  assign n7257 = busa & busb;
  assign n7260 = n7240 == 3'b100;
  assign n7261 = busa ^ busb;
  assign n7264 = n7240 == 3'b101;
  assign n7265 = busa | busb;
  assign n7267 = {n7264, n7260, n7256, n7245};
  always @*
    case (n7267)
      4'b1000: n7270 = 1'b0;
      4'b0100: n7270 = 1'b0;
      4'b0010: n7270 = n7247;
      4'b0001: n7270 = carry_v;
      default: n7270 = 1'b0;
    endcase
  always @*
    case (n7267)
      4'b1000: n7271 = 1'b0;
      4'b0100: n7271 = 1'b1;
      4'b0010: n7271 = n7248;
      4'b0001: n7271 = halfcarry_v;
      default: n7271 = 1'b0;
    endcase
  always @*
    case (n7267)
      4'b1000: n7272 = 1'b0;
      4'b0100: n7272 = 1'b0;
      4'b0010: n7272 = 1'b1;
      4'b0001: n7272 = 1'b0;
      default: n7272 = 1'b0;
    endcase
  always @*
    case (n7267)
      4'b1000: n7273 = n7261;
      4'b0100: n7273 = n7257;
      4'b0010: n7273 = q_v;
      4'b0001: n7273 = q_v;
      default: n7273 = n7265;
    endcase
  assign n7283 = n7273 == 8'b00000000;
  assign n7285 = f_in[7]; // extract
  assign n7286 = z16 ? n7285 : 1'b1;
  assign n7288 = n7283 ? n7286 : 1'b0;
  assign n7289 = n7273[7]; // extract
  assign n7290 = alu_op[2:0]; // extract
  assign n7292 = n7290 == 3'b000;
  assign n7294 = n7290 == 3'b001;
  assign n7295 = n7292 | n7294;
  assign n7297 = n7290 == 3'b010;
  assign n7298 = n7295 | n7297;
  assign n7300 = n7290 == 3'b011;
  assign n7301 = n7298 | n7300;
  assign n7303 = n7290 == 3'b111;
  assign n7304 = n7301 | n7303;
  assign n7305 = n7273[0]; // extract
  assign n7306 = n7273[1]; // extract
  assign n7307 = n7305 ^ n7306;
  assign n7308 = n7273[2]; // extract
  assign n7309 = n7307 ^ n7308;
  assign n7310 = n7273[3]; // extract
  assign n7311 = n7309 ^ n7310;
  assign n7312 = n7273[4]; // extract
  assign n7313 = n7311 ^ n7312;
  assign n7314 = n7273[5]; // extract
  assign n7315 = n7313 ^ n7314;
  assign n7316 = n7273[6]; // extract
  assign n7317 = n7315 ^ n7316;
  assign n7318 = n7273[7]; // extract
  assign n7319 = n7317 ^ n7318;
  assign n7320 = ~n7319;
  always @*
    case (n7304)
      1'b1: n7321 = n7289;
      default: n7321 = n7320;
    endcase
  assign n7323 = f_in[7]; // extract
  assign n7324 = f_in[0]; // extract
  assign n7325 = arith16 ? n7324 : n7321;
  assign n7326 = arith16 ? n7323 : n7288;
  assign n7328 = alu_op == 4'b0000;
  assign n7330 = alu_op == 4'b0001;
  assign n7331 = n7328 | n7330;
  assign n7333 = alu_op == 4'b0010;
  assign n7334 = n7331 | n7333;
  assign n7336 = alu_op == 4'b0011;
  assign n7337 = n7334 | n7336;
  assign n7339 = alu_op == 4'b0100;
  assign n7340 = n7337 | n7339;
  assign n7342 = alu_op == 4'b0101;
  assign n7343 = n7340 | n7342;
  assign n7345 = alu_op == 4'b0110;
  assign n7346 = n7343 | n7345;
  assign n7348 = alu_op == 4'b0111;
  assign n7349 = n7346 | n7348;
  assign n7353 = f_in[6]; // extract
  assign n7354 = ~n7353;
  assign n7355 = {1'b0, busa};
  assign n7356 = n7355[3:0]; // extract
  assign n7358 = $unsigned(n7356) > $unsigned(4'b1001);
  assign n7359 = f_in[5]; // extract
  assign n7360 = n7358 | n7359;
  assign n7361 = {1'b0, busa};
  assign n7363 = n7361 + 9'b000000110;
  assign n7364 = {1'b0, busa};
  assign n7365 = n7360 ? n7363 : n7364;
  assign n7366 = n7365[8:4]; // extract
  assign n7368 = $unsigned(n7366) > $unsigned(5'b01001);
  assign n7369 = f_in[4]; // extract
  assign n7370 = n7368 | n7369;
  assign n7372 = n7365 + 9'b001100000;
  assign n7373 = n7370 ? n7372 : n7365;
  assign n7374 = f_in[5]; // extract
  assign n7375 = {1'b0, busa};
  assign n7377 = n7375 - 9'b000000110;
  assign n7378 = f_in[4]; // extract
  assign n7379 = ~n7378;
  assign n7381 = n7377[8]; // extract
  assign n7382 = n7379 ? 1'b0 : n7381;
  assign n7383 = n7377[7:0]; // extract
  assign n7384 = {n7382, n7383};
  assign n7385 = {1'b0, busa};
  assign n7386 = n7374 ? n7384 : n7385;
  assign n7387 = f_in[4]; // extract
  assign n7389 = n7386 - 9'b001100000;
  assign n7390 = n7387 ? n7389 : n7386;
  assign n7391 = n7354 ? n7373 : n7390;
  assign n7394 = f_in[4]; // extract
  assign n7395 = n7391[8]; // extract
  assign n7396 = n7394 | n7395;
  assign n7397 = n7391[7:0]; // extract
  assign n7398 = n7391[7:0]; // extract
  assign n7400 = n7398 == 8'b00000000;
  assign n7403 = n7400 ? 1'b1 : 1'b0;
  assign n7405 = n7391[0]; // extract
  assign n7406 = n7391[1]; // extract
  assign n7407 = n7405 ^ n7406;
  assign n7408 = n7391[2]; // extract
  assign n7409 = n7407 ^ n7408;
  assign n7410 = n7391[3]; // extract
  assign n7411 = n7409 ^ n7410;
  assign n7412 = n7391[4]; // extract
  assign n7413 = n7411 ^ n7412;
  assign n7414 = n7391[5]; // extract
  assign n7415 = n7413 ^ n7414;
  assign n7416 = n7391[6]; // extract
  assign n7417 = n7415 ^ n7416;
  assign n7418 = n7391[7]; // extract
  assign n7419 = n7417 ^ n7418;
  assign n7420 = ~n7419;
  assign n7422 = alu_op == 4'b1100;
  assign n7423 = busa[7:4]; // extract
  assign n7424 = alu_op[0]; // extract
  assign n7425 = busb[7:4]; // extract
  assign n7426 = busb[3:0]; // extract
  assign n7427 = n7424 ? n7425 : n7426;
  assign n7435 = {n7423, n7427};
  assign n7436 = n7435 == 8'b00000000;
  assign n7439 = n7436 ? 1'b1 : 1'b0;
  assign n7442 = {n7423, n7427};
  assign n7443 = n7442[0]; // extract
  assign n7444 = {n7423, n7427};
  assign n7445 = n7444[1]; // extract
  assign n7446 = n7443 ^ n7445;
  assign n7447 = {n7423, n7427};
  assign n7448 = n7447[2]; // extract
  assign n7449 = n7446 ^ n7448;
  assign n7450 = {n7423, n7427};
  assign n7451 = n7450[3]; // extract
  assign n7452 = n7449 ^ n7451;
  assign n7453 = {n7423, n7427};
  assign n7454 = n7453[4]; // extract
  assign n7455 = n7452 ^ n7454;
  assign n7456 = {n7423, n7427};
  assign n7457 = n7456[5]; // extract
  assign n7458 = n7455 ^ n7457;
  assign n7459 = {n7423, n7427};
  assign n7460 = n7459[6]; // extract
  assign n7461 = n7458 ^ n7460;
  assign n7462 = {n7423, n7427};
  assign n7463 = n7462[7]; // extract
  assign n7464 = n7461 ^ n7463;
  assign n7465 = ~n7464;
  assign n7467 = alu_op == 4'b1101;
  assign n7469 = alu_op == 4'b1110;
  assign n7470 = n7467 | n7469;
  assign n7471 = busb & bitmask;
  assign n7474 = n7471 == 8'b00000000;
  assign n7480 = n7474 ? 1'b1 : 1'b0;
  assign n7485 = ir[2:0]; // extract
  assign n7487 = n7485 != 3'b110;
  assign n7489 = busb[5]; // extract
  assign n7490 = n7487 ? n7489 : 1'b0;
  assign n7492 = alu_op == 4'b1001;
  assign n7493 = busb | bitmask;
  assign n7495 = alu_op == 4'b1010;
  assign n7496 = ~bitmask;
  assign n7497 = busb & n7496;
  assign n7499 = alu_op == 4'b1011;
  assign n7500 = ir[5:3]; // extract
  assign n7501 = busa[6:0]; // extract
  assign n7502 = busa[7]; // extract
  assign n7503 = busa[7]; // extract
  assign n7505 = n7500 == 3'b000;
  assign n7506 = busa[6:0]; // extract
  assign n7507 = f_in[4]; // extract
  assign n7508 = busa[7]; // extract
  assign n7510 = n7500 == 3'b010;
  assign n7511 = busa[7:1]; // extract
  assign n7512 = busa[0]; // extract
  assign n7513 = busa[0]; // extract
  assign n7515 = n7500 == 3'b001;
  assign n7516 = busa[7:1]; // extract
  assign n7517 = f_in[4]; // extract
  assign n7518 = busa[0]; // extract
  assign n7520 = n7500 == 3'b011;
  assign n7521 = busa[6:0]; // extract
  assign n7523 = busa[7]; // extract
  assign n7525 = n7500 == 3'b100;
  assign n7526 = busa[3:0]; // extract
  assign n7527 = busa[7:4]; // extract
  assign n7530 = n7500 == 3'b110;
  assign n7531 = busa[7:1]; // extract
  assign n7532 = busa[7]; // extract
  assign n7533 = busa[0]; // extract
  assign n7535 = n7500 == 3'b101;
  assign n7536 = busa[7:1]; // extract
  assign n7538 = busa[0]; // extract
  assign n7539 = {n7535, n7530, n7525, n7520, n7515, n7510, n7505};
  always @*
    case (n7539)
      7'b1000000: n7540 = n7533;
      7'b0100000: n7540 = 1'b0;
      7'b0010000: n7540 = n7523;
      7'b0001000: n7540 = n7518;
      7'b0000100: n7540 = n7513;
      7'b0000010: n7540 = n7508;
      7'b0000001: n7540 = n7503;
      default: n7540 = n7538;
    endcase
  assign n7541 = n7511[0]; // extract
  assign n7542 = n7516[0]; // extract
  assign n7543 = n7527[0]; // extract
  assign n7544 = n7531[0]; // extract
  assign n7545 = n7536[0]; // extract
  always @*
    case (n7539)
      7'b1000000: n7546 = n7544;
      7'b0100000: n7546 = n7543;
      7'b0010000: n7546 = 1'b0;
      7'b0001000: n7546 = n7542;
      7'b0000100: n7546 = n7541;
      7'b0000010: n7546 = n7507;
      7'b0000001: n7546 = n7502;
      default: n7546 = n7545;
    endcase
  assign n7547 = n7501[2:0]; // extract
  assign n7548 = n7506[2:0]; // extract
  assign n7549 = n7511[3:1]; // extract
  assign n7550 = n7516[3:1]; // extract
  assign n7551 = n7521[2:0]; // extract
  assign n7552 = n7527[3:1]; // extract
  assign n7553 = n7531[3:1]; // extract
  assign n7554 = n7536[3:1]; // extract
  always @*
    case (n7539)
      7'b1000000: n7555 = n7553;
      7'b0100000: n7555 = n7552;
      7'b0010000: n7555 = n7551;
      7'b0001000: n7555 = n7550;
      7'b0000100: n7555 = n7549;
      7'b0000010: n7555 = n7548;
      7'b0000001: n7555 = n7547;
      default: n7555 = n7554;
    endcase
  assign n7556 = n7501[5:3]; // extract
  assign n7557 = n7506[5:3]; // extract
  assign n7558 = n7511[6:4]; // extract
  assign n7559 = n7516[6:4]; // extract
  assign n7560 = n7521[5:3]; // extract
  assign n7561 = n7526[2:0]; // extract
  assign n7562 = n7531[6:4]; // extract
  assign n7563 = n7536[6:4]; // extract
  always @*
    case (n7539)
      7'b1000000: n7564 = n7562;
      7'b0100000: n7564 = n7561;
      7'b0010000: n7564 = n7560;
      7'b0001000: n7564 = n7559;
      7'b0000100: n7564 = n7558;
      7'b0000010: n7564 = n7557;
      7'b0000001: n7564 = n7556;
      default: n7564 = n7563;
    endcase
  assign n7565 = n7501[6]; // extract
  assign n7566 = n7506[6]; // extract
  assign n7567 = n7521[6]; // extract
  assign n7568 = n7526[3]; // extract
  always @*
    case (n7539)
      7'b1000000: n7569 = n7532;
      7'b0100000: n7569 = n7568;
      7'b0010000: n7569 = n7567;
      7'b0001000: n7569 = n7517;
      7'b0000100: n7569 = n7512;
      7'b0000010: n7569 = n7566;
      7'b0000001: n7569 = n7565;
      default: n7569 = 1'b0;
    endcase
  assign n7579 = {n7569, n7564, n7555, n7546};
  assign n7580 = n7579 == 8'b00000000;
  assign n7583 = n7580 ? 1'b1 : 1'b0;
  assign n7584 = {n7569, n7564, n7555, n7546};
  assign n7585 = n7584[0]; // extract
  assign n7586 = {n7569, n7564, n7555, n7546};
  assign n7587 = n7586[1]; // extract
  assign n7588 = n7585 ^ n7587;
  assign n7589 = {n7569, n7564, n7555, n7546};
  assign n7590 = n7589[2]; // extract
  assign n7591 = n7588 ^ n7590;
  assign n7592 = {n7569, n7564, n7555, n7546};
  assign n7593 = n7592[3]; // extract
  assign n7594 = n7591 ^ n7593;
  assign n7595 = {n7569, n7564, n7555, n7546};
  assign n7596 = n7595[4]; // extract
  assign n7597 = n7594 ^ n7596;
  assign n7598 = {n7569, n7564, n7555, n7546};
  assign n7599 = n7598[5]; // extract
  assign n7600 = n7597 ^ n7599;
  assign n7601 = {n7569, n7564, n7555, n7546};
  assign n7602 = n7601[6]; // extract
  assign n7603 = n7600 ^ n7602;
  assign n7604 = {n7569, n7564, n7555, n7546};
  assign n7605 = n7604[7]; // extract
  assign n7606 = n7603 ^ n7605;
  assign n7607 = ~n7606;
  assign n7609 = iset == 2'b00;
  assign n7611 = f_in[0]; // extract
  assign n7612 = f_in[7]; // extract
  assign n7613 = n7609 ? n7611 : n7607;
  assign n7614 = n7609 ? n7612 : n7583;
  assign n7616 = rot_akku & 1'b1;
  assign n7618 = n7616 ? 1'b0 : n7614;
  assign n7620 = alu_op == 4'b1000;
  assign n7621 = {n7620, n7499, n7495, n7492, n7470, n7422, n7349};
  assign n7622 = f_in[0]; // extract
  always @*
    case (n7621)
      7'b1000000: n7623 = n7613;
      7'b0100000: n7623 = n7622;
      7'b0010000: n7623 = n7622;
      7'b0001000: n7623 = n7490;
      7'b0000100: n7623 = n7465;
      7'b0000010: n7623 = n7420;
      7'b0000001: n7623 = n7325;
      default: n7623 = n7622;
    endcase
  assign n7624 = f_in[4]; // extract
  always @*
    case (n7621)
      7'b1000000: n7625 = n7540;
      7'b0100000: n7625 = n7624;
      7'b0010000: n7625 = n7624;
      7'b0001000: n7625 = n7624;
      7'b0000100: n7625 = n7624;
      7'b0000010: n7625 = n7396;
      7'b0000001: n7625 = n7270;
      default: n7625 = n7624;
    endcase
  assign n7626 = f_in[5]; // extract
  always @*
    case (n7621)
      7'b1000000: n7627 = 1'b0;
      7'b0100000: n7627 = n7626;
      7'b0010000: n7627 = n7626;
      7'b0001000: n7627 = 1'b1;
      7'b0000100: n7627 = 1'b0;
      7'b0000010: n7627 = 1'b0;
      7'b0000001: n7627 = n7271;
      default: n7627 = n7626;
    endcase
  assign n7628 = f_in[6]; // extract
  always @*
    case (n7621)
      7'b1000000: n7629 = 1'b0;
      7'b0100000: n7629 = n7628;
      7'b0010000: n7629 = n7628;
      7'b0001000: n7629 = 1'b0;
      7'b0000100: n7629 = 1'b0;
      7'b0000010: n7629 = n7628;
      7'b0000001: n7629 = n7272;
      default: n7629 = n7628;
    endcase
  assign n7630 = f_in[7]; // extract
  always @*
    case (n7621)
      7'b1000000: n7631 = n7618;
      7'b0100000: n7631 = n7630;
      7'b0010000: n7631 = n7630;
      7'b0001000: n7631 = n7480;
      7'b0000100: n7631 = n7439;
      7'b0000010: n7631 = n7403;
      7'b0000001: n7631 = n7326;
      default: n7631 = n7630;
    endcase
  assign n7634 = f_in[3:1]; // extract
  assign n7637 = n7273[0]; // extract
  assign n7638 = n7397[0]; // extract
  assign n7639 = n7427[0]; // extract
  assign n7640 = n7471[0]; // extract
  assign n7641 = n7493[0]; // extract
  assign n7642 = n7497[0]; // extract
  always @*
    case (n7621)
      7'b1000000: n7644 = n7546;
      7'b0100000: n7644 = n7642;
      7'b0010000: n7644 = n7641;
      7'b0001000: n7644 = n7640;
      7'b0000100: n7644 = n7639;
      7'b0000010: n7644 = n7638;
      7'b0000001: n7644 = n7637;
      default: n7644 = 1'bX;
    endcase
  assign n7645 = n7273[3:1]; // extract
  assign n7646 = n7397[3:1]; // extract
  assign n7647 = n7427[3:1]; // extract
  assign n7648 = n7471[3:1]; // extract
  assign n7649 = n7493[3:1]; // extract
  assign n7650 = n7497[3:1]; // extract
  always @*
    case (n7621)
      7'b1000000: n7652 = n7555;
      7'b0100000: n7652 = n7650;
      7'b0010000: n7652 = n7649;
      7'b0001000: n7652 = n7648;
      7'b0000100: n7652 = n7647;
      7'b0000010: n7652 = n7646;
      7'b0000001: n7652 = n7645;
      default: n7652 = 3'bX;
    endcase
  assign n7653 = n7273[6:4]; // extract
  assign n7654 = n7397[6:4]; // extract
  assign n7655 = n7423[2:0]; // extract
  assign n7656 = n7471[6:4]; // extract
  assign n7657 = n7493[6:4]; // extract
  assign n7658 = n7497[6:4]; // extract
  always @*
    case (n7621)
      7'b1000000: n7660 = n7564;
      7'b0100000: n7660 = n7658;
      7'b0010000: n7660 = n7657;
      7'b0001000: n7660 = n7656;
      7'b0000100: n7660 = n7655;
      7'b0000010: n7660 = n7654;
      7'b0000001: n7660 = n7653;
      default: n7660 = 3'bX;
    endcase
  assign n7661 = n7273[7]; // extract
  assign n7662 = n7397[7]; // extract
  assign n7663 = n7423[3]; // extract
  assign n7664 = n7471[7]; // extract
  assign n7665 = n7493[7]; // extract
  assign n7666 = n7497[7]; // extract
  always @*
    case (n7621)
      7'b1000000: n7668 = n7569;
      7'b0100000: n7668 = n7666;
      7'b0010000: n7668 = n7665;
      7'b0001000: n7668 = n7664;
      7'b0000100: n7668 = n7663;
      7'b0000010: n7668 = n7662;
      7'b0000001: n7668 = n7661;
      default: n7668 = 1'bX;
    endcase
  assign n7676 = {n7668, n7660, n7652, n7644};
  assign n7679 = {n7229, n7207, n7185};
  assign n7680 = {n7631, n7629, n7627, n7625, n7634, n7623};
endmodule
