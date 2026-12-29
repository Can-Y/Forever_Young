// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_sound_module2
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  usevoice,
   input  [7:0] sounddmavalue,
   input  sounddmavalid,
   input  ssbus_rst,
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
  wire [3:0] snd_voice_ctrl;
  wire snd_ch_vol_written;
  wire [31:0] reg_wired_or;
  wire [10:0] pitchcount;
  wire [3:0] nextdata;
  wire [7:0] gh_ireg_snd_ch_pitch_l__bus_dout ;
  wire [7:0] gh_ireg_snd_ch_pitch_l__dout ;
  wire gh_ireg_snd_ch_pitch_l__written ;
  wire [7:0] n40443;
  wire [7:0] gh_ireg_snd_ch_pitch_h__bus_dout ;
  wire [2:0] gh_ireg_snd_ch_pitch_h__dout ;
  wire gh_ireg_snd_ch_pitch_h__written ;
  wire [2:0] n40446;
  wire [7:0] gh_ireg_snd_ch_vol__bus_dout ;
  wire [7:0] gh_ireg_snd_ch_vol__dout ;
  wire [7:0] gh_ireg_snd_voice_ctrl__bus_dout ;
  wire gh_ireg_snd_voice_ctrl__written ;
  wire [7:0] n40455;
  wire [7:0] n40456;
  wire [7:0] n40457;
  wire [7:0] n40458;
  wire [7:0] n40459;
  wire [7:0] n40460;
  wire [7:0] n40461;
  wire n40467;
  wire n40468;
  wire [6:0] n40469;
  wire [6:0] n40471;
  wire [6:0] n40472;
  wire [6:0] n40473;
  wire n40474;
  wire n40476;
  localparam [8:0] n40477 = 9'b000000000;
  wire n40479;
  wire n40480;
  wire n40481;
  wire [6:0] n40482;
  wire [6:0] n40484;
  wire [6:0] n40485;
  wire [6:0] n40486;
  wire n40487;
  wire n40489;
  localparam [8:0] n40490 = 9'b000000000;
  wire n40492;
  wire [10:0] n40494;
  wire n40495;
  wire [4:0] n40497;
  wire [3:0] n40498;
  wire [7:0] n40499;
  wire [7:0] n40500;
  wire [7:0] n40501;
  wire [8:0] n40503;
  wire [3:0] n40504;
  wire [7:0] n40505;
  wire [7:0] n40506;
  wire [7:0] n40507;
  wire [8:0] n40509;
  wire n40511;
  wire [4:0] n40512;
  wire [8:0] n40513;
  wire [8:0] n40514;
  wire [10:0] n40516;
  wire n40518;
  wire [3:0] n40519;
  wire n40520;
  wire [4:0] n40521;
  wire [8:0] n40522;
  wire [8:0] n40523;
  wire [8:0] n40524;
  wire [8:0] n40525;
  wire [10:0] n40526;
  wire [3:0] n40527;
  wire n40529;
  wire [4:0] n40530;
  wire [8:0] n40531;
  wire [8:0] n40532;
  wire [10:0] n40533;
  wire [3:0] n40534;
  wire n40537;
  wire [4:0] n40539;
  wire [8:0] n40541;
  wire [8:0] n40543;
  wire [10:0] n40545;
  wire [3:0] n40547;
  wire [7:0] n40549;
  wire [7:0] n40550;
  wire [7:0] n40552;
  wire [10:0] n40578;
  wire [31:0] n40579;
  wire n40580;
  reg n40581;
  wire [4:0] n40582;
  reg [4:0] n40583;
  wire [8:0] n40584;
  reg [8:0] n40585;
  wire [8:0] n40586;
  reg [8:0] n40587;
  wire [7:0] n40588;
  reg [7:0] n40589;
  wire [10:0] n40590;
  reg [10:0] n40591;
  wire [3:0] n40592;
  reg [3:0] n40593;
  assign regbus_dout = n40461;
  assign samplerequest = n40581;
  assign sampleposreq = n40583;
  assign soundoutl = n40585;
  assign soundoutr = n40587;
  assign snd_ch_pitch = n40578;
  assign snd_ch_vol = n40589;
  assign reg_wired_or = n40579;
  assign pitchcount = n40591;
  assign nextdata = n40593;
  wsu_ereg_18 ireg_snd_ch_pitch_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n40443),
    .bus_dout(gh_ireg_snd_ch_pitch_l__bus_dout ),
    .dout(gh_ireg_snd_ch_pitch_l__dout ),
    .written());
  assign n40443 = snd_ch_pitch[7:0];
  wsu_ereg_17 ireg_snd_ch_pitch_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n40446),
    .bus_dout(gh_ireg_snd_ch_pitch_h__bus_dout ),
    .dout(gh_ireg_snd_ch_pitch_h__dout ),
    .written());
  assign n40446 = snd_ch_pitch[10:8];
  wsu_ereg_16 ireg_snd_ch_vol (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_ch_vol),
    .bus_dout(gh_ireg_snd_ch_vol__bus_dout ),
    .dout(),
    .written(snd_ch_vol_written));
  wsu_ereg_15 ireg_snd_voice_ctrl (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_voice_ctrl),
    .bus_dout(gh_ireg_snd_voice_ctrl__bus_dout ),
    .dout(snd_voice_ctrl),
    .written());
  assign n40455 = reg_wired_or[31:24];
  assign n40456 = reg_wired_or[23:16];
  assign n40457 = n40455 | n40456;
  assign n40458 = reg_wired_or[15:8];
  assign n40459 = n40457 | n40458;
  assign n40460 = reg_wired_or[7:0];
  assign n40461 = n40459 | n40460;
  assign n40467 = snd_voice_ctrl[2];
  assign n40468 = snd_voice_ctrl[3];
  assign n40469 = snd_ch_vol[7:1];
  assign n40471 = n40468 ? n40469 : 7'b0000000;
  assign n40472 = snd_ch_vol[6:0];
  assign n40473 = n40467 ? n40472 : n40471;
  assign n40474 = snd_ch_vol[7];
  assign n40476 = n40467 ? n40474 : 1'b0;
  assign n40479 = n40477[8];
  assign n40480 = snd_voice_ctrl[0];
  assign n40481 = snd_voice_ctrl[1];
  assign n40482 = snd_ch_vol[7:1];
  assign n40484 = n40481 ? n40482 : 7'b0000000;
  assign n40485 = snd_ch_vol[6:0];
  assign n40486 = n40480 ? n40485 : n40484;
  assign n40487 = snd_ch_vol[7];
  assign n40489 = n40480 ? n40487 : 1'b0;
  assign n40492 = n40490[8];
  assign n40494 = pitchcount - 11'b00000000001;
  assign n40495 = n40494 == snd_ch_pitch;
  assign n40497 = n40583 + 5'b00001;
  assign n40498 = snd_ch_vol[7:4];
  assign n40499 = {4'b0, nextdata};  // uext
  assign n40500 = {4'b0, n40498};  // uext
  assign n40501 = n40499 * n40500; // umul
  assign n40503 = {1'b0, n40501};
  assign n40504 = snd_ch_vol[3:0];
  assign n40505 = {4'b0, nextdata};  // uext
  assign n40506 = {4'b0, n40504};  // uext
  assign n40507 = n40505 * n40506; // umul
  assign n40509 = {1'b0, n40507};
  assign n40511 = n40495 ? 1'b1 : n40581;
  assign n40512 = n40495 ? n40497 : n40583;
  assign n40513 = n40495 ? n40503 : n40585;
  assign n40514 = n40495 ? n40509 : n40587;
  assign n40516 = n40495 ? 11'b00000000000 : n40494;
  assign n40518 = channelvalid ? 1'b0 : n40511;
  assign n40519 = channelvalid ? channeldata : nextdata;
  assign n40520 = usevoice ? n40581 : n40518;
  assign n40521 = usevoice ? n40583 : n40512;
  assign n40522 = {n40479, n40476, n40473};
  assign n40523 = usevoice ? n40522 : n40513;
  assign n40524 = {n40492, n40489, n40486};
  assign n40525 = usevoice ? n40524 : n40514;
  assign n40526 = usevoice ? pitchcount : n40516;
  assign n40527 = usevoice ? nextdata : n40519;
  assign n40529 = ce ? n40520 : n40581;
  assign n40530 = ce ? n40521 : n40583;
  assign n40531 = ce ? n40523 : n40585;
  assign n40532 = ce ? n40525 : n40587;
  assign n40533 = ce ? n40526 : pitchcount;
  assign n40534 = ce ? n40527 : nextdata;
  assign n40537 = reset ? 1'b1 : n40529;
  assign n40539 = reset ? 5'b00000 : n40530;
  assign n40541 = reset ? 9'b000000000 : n40531;
  assign n40543 = reset ? 9'b000000000 : n40532;
  assign n40545 = reset ? 11'b00000000000 : n40533;
  assign n40547 = reset ? 4'b0000 : n40534;
  assign n40549 = snd_ch_vol_written ? regbus_din : snd_ch_vol;
  assign n40550 = sounddmavalid ? sounddmavalue : n40549;
  assign n40552 = ssbus_rst ? 8'b00000000 : n40550;
  assign n40578 = {gh_ireg_snd_ch_pitch_h__dout , gh_ireg_snd_ch_pitch_l__dout };
  assign n40579 = {gh_ireg_snd_ch_pitch_l__bus_dout , gh_ireg_snd_ch_pitch_h__bus_dout , gh_ireg_snd_ch_vol__bus_dout , gh_ireg_snd_voice_ctrl__bus_dout };
  assign n40580 = ws_step ? n40537 : n40581;
  always @(posedge clk)
    n40581 <= n40580;
  initial
    n40581 = 1'b0;
  assign n40582 = ws_step ? n40539 : n40583;
  always @(posedge clk)
    n40583 <= n40582;
  initial
    n40583 = 5'b00000;
  assign n40584 = ws_step ? n40541 : n40585;
  always @(posedge clk)
    n40585 <= n40584;
  initial
    n40585 = 9'b000000000;
  assign n40586 = ws_step ? n40543 : n40587;
  always @(posedge clk)
    n40587 <= n40586;
  initial
    n40587 = 9'b000000000;
  assign n40588 = ws_step ? n40552 : snd_ch_vol;
  always @(posedge clk)
    n40589 <= n40588;
  assign n40590 = ws_step ? n40545 : pitchcount;
  always @(posedge clk)
    n40591 <= n40590;
  assign n40592 = ws_step ? n40547 : nextdata;
  always @(posedge clk)
    n40593 <= n40592;
endmodule
