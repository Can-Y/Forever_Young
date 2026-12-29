// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_sound_module1
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   output samplerequest,
   output [4:0] sampleposreq,
   input  [3:0] channeldata,
   input  channelvalid,
   output [8:0] soundoutl,
   output [8:0] soundoutr);
  wire [10:0] snd_ch_pitch;
  wire [7:0] snd_ch_vol;
  wire [23:0] reg_wired_or;
  wire [10:0] pitchcount;
  wire [3:0] nextdata;
  wire [7:0] gh_ireg_snd_ch_pitch_l__bus_dout ;
  wire [7:0] gh_ireg_snd_ch_pitch_l__dout ;
  wire gh_ireg_snd_ch_pitch_l__written ;
  wire [7:0] n40326;
  wire [7:0] gh_ireg_snd_ch_pitch_h__bus_dout ;
  wire [2:0] gh_ireg_snd_ch_pitch_h__dout ;
  wire gh_ireg_snd_ch_pitch_h__written ;
  wire [2:0] n40329;
  wire [7:0] gh_ireg_snd_ch_vol__bus_dout ;
  wire gh_ireg_snd_ch_vol__written ;
  wire [7:0] n40336;
  wire [7:0] n40337;
  wire [7:0] n40338;
  wire [7:0] n40339;
  wire [7:0] n40340;
  wire [10:0] n40347;
  wire n40348;
  wire [4:0] n40350;
  wire [3:0] n40351;
  wire [7:0] n40352;
  wire [7:0] n40353;
  wire [7:0] n40354;
  wire [8:0] n40356;
  wire [3:0] n40357;
  wire [7:0] n40358;
  wire [7:0] n40359;
  wire [7:0] n40360;
  wire [8:0] n40362;
  wire n40364;
  wire [10:0] n40369;
  wire n40371;
  wire n40373;
  wire n40374;
  wire [4:0] n40375;
  wire n40376;
  wire [8:0] n40377;
  wire n40378;
  wire [8:0] n40379;
  wire [10:0] n40380;
  wire n40381;
  wire [3:0] n40382;
  wire n40385;
  wire [4:0] n40387;
  wire [8:0] n40389;
  wire [8:0] n40391;
  wire [10:0] n40393;
  wire [3:0] n40395;
  wire [10:0] n40419;
  wire [23:0] n40420;
  wire n40421;
  reg n40422;
  wire [4:0] n40423;
  reg [4:0] n40424;
  wire [8:0] n40425;
  reg [8:0] n40426;
  wire [8:0] n40427;
  reg [8:0] n40428;
  wire [10:0] n40429;
  reg [10:0] n40430;
  wire [3:0] n40431;
  reg [3:0] n40432;
  assign regbus_dout = n40340;
  assign samplerequest = n40422;
  assign sampleposreq = n40424;
  assign soundoutl = n40426;
  assign soundoutr = n40428;
  assign snd_ch_pitch = n40419;
  assign reg_wired_or = n40420;
  assign pitchcount = n40430;
  assign nextdata = n40432;
  wsu_ereg_21 ireg_snd_ch_pitch_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n40326),
    .bus_dout(gh_ireg_snd_ch_pitch_l__bus_dout ),
    .dout(gh_ireg_snd_ch_pitch_l__dout ),
    .written());
  assign n40326 = snd_ch_pitch[7:0];
  wsu_ereg_20 ireg_snd_ch_pitch_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n40329),
    .bus_dout(gh_ireg_snd_ch_pitch_h__bus_dout ),
    .dout(gh_ireg_snd_ch_pitch_h__dout ),
    .written());
  assign n40329 = snd_ch_pitch[10:8];
  wsu_ereg_19 ireg_snd_ch_vol (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_ch_vol),
    .bus_dout(gh_ireg_snd_ch_vol__bus_dout ),
    .dout(snd_ch_vol),
    .written());
  assign n40336 = reg_wired_or[23:16];
  assign n40337 = reg_wired_or[15:8];
  assign n40338 = n40336 | n40337;
  assign n40339 = reg_wired_or[7:0];
  assign n40340 = n40338 | n40339;
  assign n40347 = pitchcount - 11'b00000000001;
  assign n40348 = n40347 == snd_ch_pitch;
  assign n40350 = n40424 + 5'b00001;
  assign n40351 = snd_ch_vol[7:4];
  assign n40352 = {4'b0, nextdata};  // uext
  assign n40353 = {4'b0, n40351};  // uext
  assign n40354 = n40352 * n40353; // umul
  assign n40356 = {1'b0, n40354};
  assign n40357 = snd_ch_vol[3:0];
  assign n40358 = {4'b0, nextdata};  // uext
  assign n40359 = {4'b0, n40357};  // uext
  assign n40360 = n40358 * n40359; // umul
  assign n40362 = {1'b0, n40360};
  assign n40364 = n40348 ? 1'b1 : n40422;
  assign n40369 = n40348 ? 11'b00000000000 : n40347;
  assign n40371 = channelvalid ? 1'b0 : n40364;
  assign n40373 = ce ? n40371 : n40422;
  assign n40374 = n40348 & ce;
  assign n40375 = n40374 ? n40350 : n40424;
  assign n40376 = n40348 & ce;
  assign n40377 = n40376 ? n40356 : n40426;
  assign n40378 = n40348 & ce;
  assign n40379 = n40378 ? n40362 : n40428;
  assign n40380 = ce ? n40369 : pitchcount;
  assign n40381 = channelvalid & ce;
  assign n40382 = n40381 ? channeldata : nextdata;
  assign n40385 = reset ? 1'b1 : n40373;
  assign n40387 = reset ? 5'b00000 : n40375;
  assign n40389 = reset ? 9'b000000000 : n40377;
  assign n40391 = reset ? 9'b000000000 : n40379;
  assign n40393 = reset ? 11'b00000000000 : n40380;
  assign n40395 = reset ? 4'b0000 : n40382;
  assign n40419 = {gh_ireg_snd_ch_pitch_h__dout , gh_ireg_snd_ch_pitch_l__dout };
  assign n40420 = {gh_ireg_snd_ch_pitch_l__bus_dout , gh_ireg_snd_ch_pitch_h__bus_dout , gh_ireg_snd_ch_vol__bus_dout };
  assign n40421 = ws_step ? n40385 : n40422;
  always @(posedge clk)
    n40422 <= n40421;
  initial
    n40422 = 1'b0;
  assign n40423 = ws_step ? n40387 : n40424;
  always @(posedge clk)
    n40424 <= n40423;
  initial
    n40424 = 5'b00000;
  assign n40425 = ws_step ? n40389 : n40426;
  always @(posedge clk)
    n40426 <= n40425;
  initial
    n40426 = 9'b000000000;
  assign n40427 = ws_step ? n40391 : n40428;
  always @(posedge clk)
    n40428 <= n40427;
  initial
    n40428 = 9'b000000000;
  assign n40429 = ws_step ? n40393 : pitchcount;
  always @(posedge clk)
    n40430 <= n40429;
  assign n40431 = ws_step ? n40395 : nextdata;
  always @(posedge clk)
    n40432 <= n40431;
endmodule
