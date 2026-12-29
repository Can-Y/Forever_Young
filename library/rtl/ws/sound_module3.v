// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_sound_module3
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  usesweep,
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
   output [8:0] soundoutr,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [10:0] snd_ch_pitch;
  wire [7:0] snd_ch_vol;
  wire [7:0] snd_sweep_value;
  wire [4:0] snd_sweep_time;
  wire pitchwritel;
  wire pitchwriteh;
  wire [39:0] reg_wired_or;
  wire [10:0] pitchcount;
  wire [3:0] nextdata;
  wire [12:0] sweepslow;
  wire [4:0] sweepcounter;
  wire [10:0] ss_sound3;
  wire [10:0] ss_sound3_back;
  wire [7:0] gh_ireg_snd_ch_pitch_l__bus_dout ;
  wire [7:0] gh_ireg_snd_ch_pitch_l__dout ;
  wire [7:0] n40605;
  wire [7:0] gh_ireg_snd_ch_pitch_h__bus_dout ;
  wire [2:0] gh_ireg_snd_ch_pitch_h__dout ;
  wire [2:0] n40608;
  wire [7:0] gh_ireg_snd_ch_vol__bus_dout ;
  wire gh_ireg_snd_ch_vol__written ;
  wire [7:0] gh_ireg_snd_sweep_value__bus_dout ;
  wire gh_ireg_snd_sweep_value__written ;
  wire [7:0] gh_ireg_snd_sweep_time__bus_dout ;
  wire gh_ireg_snd_sweep_time__written ;
  wire [7:0] n40619;
  wire [7:0] n40620;
  wire [7:0] n40621;
  wire [7:0] n40622;
  wire [7:0] n40623;
  wire [7:0] n40624;
  wire [7:0] n40625;
  wire [7:0] n40626;
  wire [7:0] n40627;
  wire [10:0] n40636;
  wire n40637;
  wire [4:0] n40639;
  wire [3:0] n40640;
  wire [7:0] n40641;
  wire [7:0] n40642;
  wire [7:0] n40643;
  wire [8:0] n40645;
  wire [3:0] n40646;
  wire [7:0] n40647;
  wire [7:0] n40648;
  wire [7:0] n40649;
  wire [8:0] n40651;
  wire n40653;
  wire [10:0] n40658;
  wire n40660;
  wire [31:0] n40662;
  wire n40664;
  wire [30:0] n40665;
  wire n40667;
  wire n40668;
  wire [30:0] n40669;
  wire [31:0] n40670;
  wire [31:0] n40671;
  wire [31:0] n40672;
  wire [30:0] n40673;
  wire [10:0] n40674;
  wire [4:0] n40676;
  wire [4:0] n40678;
  wire [31:0] n40679;
  wire [31:0] n40681;
  wire [12:0] n40682;
  wire n40683;
  wire [10:0] n40684;
  wire [12:0] n40686;
  wire [7:0] n40688;
  wire [7:0] n40689;
  wire [2:0] n40690;
  wire [2:0] n40691;
  wire [2:0] n40692;
  wire n40693;
  wire n40694;
  wire [4:0] n40695;
  wire n40696;
  wire [8:0] n40697;
  wire n40698;
  wire [8:0] n40699;
  wire [10:0] n40700;
  wire [10:0] n40701;
  wire [10:0] n40702;
  wire n40703;
  wire [3:0] n40704;
  wire [12:0] n40705;
  wire n40706;
  wire [4:0] n40707;
  wire n40710;
  wire [4:0] n40712;
  wire [8:0] n40714;
  wire [8:0] n40716;
  wire [10:0] n40717;
  wire [10:0] n40719;
  wire [3:0] n40721;
  wire [12:0] n40723;
  wire [4:0] n40725;
  wire [39:0] n40758;
  wire n40759;
  reg n40760;
  wire [4:0] n40761;
  reg [4:0] n40762;
  wire [8:0] n40763;
  reg [8:0] n40764;
  wire [8:0] n40765;
  reg [8:0] n40766;
  wire [10:0] n40767;
  reg [10:0] n40768;
  wire [10:0] n40769;
  reg [10:0] n40770;
  wire [3:0] n40771;
  reg [3:0] n40772;
  wire [12:0] n40773;
  reg [12:0] n40774;
  wire [4:0] n40775;
  reg [4:0] n40776;
  assign regbus_dout = n40627;
  assign samplerequest = n40760;
  assign sampleposreq = n40762;
  assign soundoutl = n40764;
  assign soundoutr = n40766;
  assign snd_ch_pitch = n40768;
  assign reg_wired_or = n40758;
  assign pitchcount = n40770;
  assign nextdata = n40772;
  assign sweepslow = n40774;
  assign sweepcounter = n40776;
  assign ss_sound3_back = snd_ch_pitch;
  wsu_ereg_14 ireg_snd_ch_pitch_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n40605),
    .bus_dout(gh_ireg_snd_ch_pitch_l__bus_dout ),
    .dout(),
    .written(pitchwritel));
  assign n40605 = snd_ch_pitch[7:0];
  wsu_ereg_13 ireg_snd_ch_pitch_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n40608),
    .bus_dout(gh_ireg_snd_ch_pitch_h__bus_dout ),
    .dout(),
    .written(pitchwriteh));
  assign n40608 = snd_ch_pitch[10:8];
  wsu_ereg_12 ireg_snd_ch_vol (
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
  wsu_ereg_11 ireg_snd_sweep_value (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_sweep_value),
    .bus_dout(gh_ireg_snd_sweep_value__bus_dout ),
    .dout(snd_sweep_value),
    .written());
  wsu_ereg_10 ireg_snd_sweep_time (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_sweep_time),
    .bus_dout(gh_ireg_snd_sweep_time__bus_dout ),
    .dout(snd_sweep_time),
    .written());
  assign n40619 = reg_wired_or[39:32];
  assign n40620 = reg_wired_or[31:24];
  assign n40621 = n40619 | n40620;
  assign n40622 = reg_wired_or[23:16];
  assign n40623 = n40621 | n40622;
  assign n40624 = reg_wired_or[15:8];
  assign n40625 = n40623 | n40624;
  assign n40626 = reg_wired_or[7:0];
  assign n40627 = n40625 | n40626;
  wsu_ereg_ss_2 iss_sound3 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_sound3_back),
    .bus_dout(ssbus_dout),
    .dout(ss_sound3));
  assign n40636 = pitchcount - 11'b00000000001;
  assign n40637 = n40636 == snd_ch_pitch;
  assign n40639 = n40762 + 5'b00001;
  assign n40640 = snd_ch_vol[7:4];
  assign n40641 = {4'b0, nextdata};  // uext
  assign n40642 = {4'b0, n40640};  // uext
  assign n40643 = n40641 * n40642; // umul
  assign n40645 = {1'b0, n40643};
  assign n40646 = snd_ch_vol[3:0];
  assign n40647 = {4'b0, nextdata};  // uext
  assign n40648 = {4'b0, n40646};  // uext
  assign n40649 = n40647 * n40648; // umul
  assign n40651 = {1'b0, n40649};
  assign n40653 = n40637 ? 1'b1 : n40760;
  assign n40658 = n40637 ? 11'b00000000000 : n40636;
  assign n40660 = channelvalid ? 1'b0 : n40653;
  assign n40662 = {19'b0, sweepslow};  // uext
  assign n40664 = n40662 == 32'b00000000000000000001111111111111;
  assign n40665 = {26'b0, sweepcounter};  // uext
  assign n40667 = n40665 == 31'b0000000000000000000000000000000;
  assign n40668 = n40667 & usesweep;
  assign n40669 = {20'b0, snd_ch_pitch};  // uext
  assign n40670 = {1'b0, n40669};  // uext
  assign n40671 = {{24{snd_sweep_value[7]}}, snd_sweep_value}; // sext
  assign n40672 = n40670 + n40671;
  assign n40673 = n40672[30:0];  // trunc
  assign n40674 = n40673[10:0];  // trunc
  assign n40676 = sweepcounter - 5'b00001;
  assign n40678 = n40668 ? snd_sweep_time : n40676;
  assign n40679 = {19'b0, sweepslow};  // uext
  assign n40681 = n40679 + 32'b00000000000000000000000000000001;
  assign n40682 = n40681[12:0];  // trunc
  assign n40683 = n40668 & n40664;
  assign n40684 = n40683 ? n40674 : snd_ch_pitch;
  assign n40686 = n40664 ? 13'b0000000000000 : n40682;
  assign n40688 = n40684[7:0];
  assign n40689 = pitchwritel ? regbus_din : n40688;
  assign n40690 = n40684[10:8];
  assign n40691 = regbus_din[2:0];
  assign n40692 = pitchwriteh ? n40691 : n40690;
  assign n40693 = ce ? n40660 : n40760;
  assign n40694 = n40637 & ce;
  assign n40695 = n40694 ? n40639 : n40762;
  assign n40696 = n40637 & ce;
  assign n40697 = n40696 ? n40645 : n40764;
  assign n40698 = n40637 & ce;
  assign n40699 = n40698 ? n40651 : n40766;
  assign n40700 = {n40692, n40689};
  assign n40701 = ce ? n40700 : snd_ch_pitch;
  assign n40702 = ce ? n40658 : pitchcount;
  assign n40703 = channelvalid & ce;
  assign n40704 = n40703 ? channeldata : nextdata;
  assign n40705 = ce ? n40686 : sweepslow;
  assign n40706 = n40664 & ce;
  assign n40707 = n40706 ? n40678 : sweepcounter;
  assign n40710 = reset ? 1'b1 : n40693;
  assign n40712 = reset ? 5'b00000 : n40695;
  assign n40714 = reset ? 9'b000000000 : n40697;
  assign n40716 = reset ? 9'b000000000 : n40699;
  assign n40717 = reset ? ss_sound3 : n40701;
  assign n40719 = reset ? 11'b00000000000 : n40702;
  assign n40721 = reset ? 4'b0000 : n40704;
  assign n40723 = reset ? 13'b0000000000000 : n40705;
  assign n40725 = reset ? 5'b00000 : n40707;
  assign n40758 = {gh_ireg_snd_ch_pitch_l__bus_dout , gh_ireg_snd_ch_pitch_h__bus_dout , gh_ireg_snd_ch_vol__bus_dout , gh_ireg_snd_sweep_value__bus_dout , gh_ireg_snd_sweep_time__bus_dout };
  assign n40759 = ws_step ? n40710 : n40760;
  always @(posedge clk)
    n40760 <= n40759;
  initial
    n40760 = 1'b0;
  assign n40761 = ws_step ? n40712 : n40762;
  always @(posedge clk)
    n40762 <= n40761;
  initial
    n40762 = 5'b00000;
  assign n40763 = ws_step ? n40714 : n40764;
  always @(posedge clk)
    n40764 <= n40763;
  initial
    n40764 = 9'b000000000;
  assign n40765 = ws_step ? n40716 : n40766;
  always @(posedge clk)
    n40766 <= n40765;
  initial
    n40766 = 9'b000000000;
  assign n40767 = ws_step ? n40717 : snd_ch_pitch;
  always @(posedge clk)
    n40768 <= n40767;
  assign n40769 = ws_step ? n40719 : pitchcount;
  always @(posedge clk)
    n40770 <= n40769;
  assign n40771 = ws_step ? n40721 : nextdata;
  always @(posedge clk)
    n40772 <= n40771;
  assign n40773 = ws_step ? n40723 : sweepslow;
  always @(posedge clk)
    n40774 <= n40773;
  assign n40775 = ws_step ? n40725 : sweepcounter;
  always @(posedge clk)
    n40776 <= n40775;
endmodule
