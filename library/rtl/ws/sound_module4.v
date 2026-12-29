// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_sound_module4
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  usenoise,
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
  wire [4:0] snd_noise;
  wire [14:0] snd_random;
  wire noisewrite;
  wire randomwritel;
  wire randomwriteh;
  wire [47:0] reg_wired_or;
  wire [10:0] pitchcount;
  wire [3:0] nextdata;
  wire lfsrout;
  wire [19:0] ss_sound4;
  wire [19:0] ss_sound4_back;
  wire [7:0] gh_ireg_snd_ch_pitch_l__bus_dout ;
  wire [7:0] gh_ireg_snd_ch_pitch_l__dout ;
  wire gh_ireg_snd_ch_pitch_l__written ;
  wire [7:0] n40788;
  wire [7:0] gh_ireg_snd_ch_pitch_h__bus_dout ;
  wire [2:0] gh_ireg_snd_ch_pitch_h__dout ;
  wire gh_ireg_snd_ch_pitch_h__written ;
  wire [2:0] n40791;
  wire [7:0] gh_ireg_snd_ch_vol__bus_dout ;
  wire gh_ireg_snd_ch_vol__written ;
  wire [7:0] gh_ireg_snd_noise__bus_dout ;
  wire [4:0] gh_ireg_snd_noise__dout ;
  wire [7:0] gh_ireg_snd_random_h__bus_dout ;
  wire [7:0] gh_ireg_snd_random_h__dout ;
  wire [7:0] n40798;
  wire [7:0] gh_ireg_snd_random_l__bus_dout ;
  wire [6:0] gh_ireg_snd_random_l__dout ;
  wire [6:0] n40801;
  wire [7:0] n40806;
  wire [7:0] n40807;
  wire [7:0] n40808;
  wire [7:0] n40809;
  wire [7:0] n40810;
  wire [7:0] n40811;
  wire [7:0] n40812;
  wire [7:0] n40813;
  wire [7:0] n40814;
  wire [7:0] n40815;
  wire [7:0] n40816;
  wire [4:0] n40826;
  wire [14:0] n40827;
  wire [10:0] n40829;
  wire n40830;
  wire [3:0] n40831;
  wire [7:0] n40833;
  wire [7:0] n40834;
  wire [8:0] n40836;
  wire [3:0] n40837;
  wire [7:0] n40839;
  wire [7:0] n40840;
  wire [8:0] n40842;
  wire [8:0] n40844;
  wire [8:0] n40846;
  wire [4:0] n40848;
  wire [3:0] n40849;
  wire [7:0] n40850;
  wire [7:0] n40851;
  wire [7:0] n40852;
  wire [8:0] n40854;
  wire [3:0] n40855;
  wire [7:0] n40856;
  wire [7:0] n40857;
  wire [7:0] n40858;
  wire [8:0] n40860;
  wire n40862;
  wire [4:0] n40863;
  wire [8:0] n40864;
  wire [8:0] n40865;
  wire n40866;
  wire [2:0] n40867;
  wire [30:0] n40868;
  wire n40869;
  wire n40871;
  wire n40872;
  wire n40874;
  wire n40875;
  wire n40877;
  wire n40878;
  wire n40880;
  wire n40881;
  wire n40883;
  wire n40884;
  wire n40886;
  wire n40887;
  wire n40889;
  wire n40890;
  wire n40892;
  wire [7:0] n40893;
  reg n40895;
  wire n40897;
  wire n40899;
  wire n40900;
  wire [13:0] n40901;
  wire [14:0] n40902;
  wire n40907;
  wire n40911;
  wire [14:0] n40912;
  wire [10:0] n40914;
  wire n40915;
  wire n40916;
  wire n40922;
  wire n40924;
  wire [1:0] n40926;
  wire [2:0] n40927;
  wire [4:0] n40928;
  wire n40929;
  wire n40935;
  wire [14:0] n40936;
  wire n40937;
  wire n40938;
  wire [7:0] n40939;
  wire [7:0] n40940;
  wire [6:0] n40941;
  wire [6:0] n40942;
  wire [6:0] n40943;
  wire n40944;
  wire n40945;
  wire [4:0] n40946;
  wire n40947;
  wire [8:0] n40948;
  wire n40949;
  wire [8:0] n40950;
  wire n40951;
  wire [4:0] n40952;
  wire [14:0] n40953;
  wire [14:0] n40954;
  wire [10:0] n40955;
  wire n40956;
  wire [3:0] n40957;
  wire n40958;
  wire n40965;
  wire [4:0] n40967;
  wire [8:0] n40969;
  wire [8:0] n40971;
  wire [4:0] n40972;
  wire [14:0] n40973;
  wire [10:0] n40975;
  wire [3:0] n40977;
  wire n40979;
  wire [10:0] n41020;
  wire [47:0] n41021;
  wire [19:0] n41022;
  wire n41023;
  reg n41024;
  wire [4:0] n41025;
  reg [4:0] n41026;
  wire [8:0] n41027;
  reg [8:0] n41028;
  wire [8:0] n41029;
  reg [8:0] n41030;
  wire [4:0] n41031;
  reg [4:0] n41032;
  wire [14:0] n41033;
  reg [14:0] n41034;
  wire [10:0] n41035;
  reg [10:0] n41036;
  wire [3:0] n41037;
  reg [3:0] n41038;
  wire n41039;
  reg n41040;
  assign regbus_dout = n40816;
  assign samplerequest = n41024;
  assign sampleposreq = n41026;
  assign soundoutl = n41028;
  assign soundoutr = n41030;
  assign snd_ch_pitch = n41020;
  assign snd_noise = n41032;
  assign snd_random = n41034;
  assign reg_wired_or = n41021;
  assign pitchcount = n41036;
  assign nextdata = n41038;
  assign lfsrout = n41040;
  assign ss_sound4_back = n41022;
  wsu_ereg_9 ireg_snd_ch_pitch_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n40788),
    .bus_dout(gh_ireg_snd_ch_pitch_l__bus_dout ),
    .dout(gh_ireg_snd_ch_pitch_l__dout ),
    .written());
  assign n40788 = snd_ch_pitch[7:0];
  wsu_ereg_8 ireg_snd_ch_pitch_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n40791),
    .bus_dout(gh_ireg_snd_ch_pitch_h__bus_dout ),
    .dout(gh_ireg_snd_ch_pitch_h__dout ),
    .written());
  assign n40791 = snd_ch_pitch[10:8];
  wsu_ereg_7 ireg_snd_ch_vol (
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
  wsu_ereg_6 ireg_snd_noise (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_noise),
    .bus_dout(gh_ireg_snd_noise__bus_dout ),
    .dout(),
    .written(noisewrite));
  wsu_ereg_5 ireg_snd_random_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n40798),
    .bus_dout(gh_ireg_snd_random_h__bus_dout ),
    .dout(),
    .written(randomwritel));
  assign n40798 = snd_random[7:0];
  wsu_ereg_4 ireg_snd_random_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n40801),
    .bus_dout(gh_ireg_snd_random_l__bus_dout ),
    .dout(),
    .written(randomwriteh));
  assign n40801 = snd_random[14:8];
  assign n40806 = reg_wired_or[47:40];
  assign n40807 = reg_wired_or[39:32];
  assign n40808 = n40806 | n40807;
  assign n40809 = reg_wired_or[31:24];
  assign n40810 = n40808 | n40809;
  assign n40811 = reg_wired_or[23:16];
  assign n40812 = n40810 | n40811;
  assign n40813 = reg_wired_or[15:8];
  assign n40814 = n40812 | n40813;
  assign n40815 = reg_wired_or[7:0];
  assign n40816 = n40814 | n40815;
  wsu_ereg_ss_1 iss_sound4 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_sound4_back),
    .bus_dout(ssbus_dout),
    .dout(ss_sound4));
  assign n40826 = ss_sound4[19:15];
  assign n40827 = ss_sound4[14:0];
  assign n40829 = pitchcount - 11'b00000000001;
  assign n40830 = n40829 == snd_ch_pitch;
  assign n40831 = snd_ch_vol[7:4];
  assign n40833 = {4'b0, n40831};  // uext
  assign n40834 = $signed(8'b00001111) * $signed(n40833); // smul
  assign n40836 = {1'b0, n40834};
  assign n40837 = snd_ch_vol[3:0];
  assign n40839 = {4'b0, n40837};  // uext
  assign n40840 = $signed(8'b00001111) * $signed(n40839); // smul
  assign n40842 = {1'b0, n40840};
  assign n40844 = lfsrout ? n40836 : 9'b000000000;
  assign n40846 = lfsrout ? n40842 : 9'b000000000;
  assign n40848 = n41026 + 5'b00001;
  assign n40849 = snd_ch_vol[7:4];
  assign n40850 = {4'b0, nextdata};  // uext
  assign n40851 = {4'b0, n40849};  // uext
  assign n40852 = n40850 * n40851; // umul
  assign n40854 = {1'b0, n40852};
  assign n40855 = snd_ch_vol[3:0];
  assign n40856 = {4'b0, nextdata};  // uext
  assign n40857 = {4'b0, n40855};  // uext
  assign n40858 = n40856 * n40857; // umul
  assign n40860 = {1'b0, n40858};
  assign n40862 = usenoise ? n41024 : 1'b1;
  assign n40863 = usenoise ? n41026 : n40848;
  assign n40864 = usenoise ? n40844 : n40854;
  assign n40865 = usenoise ? n40846 : n40860;
  assign n40866 = snd_noise[4];
  assign n40867 = snd_noise[2:0];
  assign n40868 = {28'b0, n40867};  // uext
  assign n40869 = snd_random[14];
  assign n40871 = n40868 == 31'b0000000000000000000000000000000;
  assign n40872 = snd_random[10];
  assign n40874 = n40868 == 31'b0000000000000000000000000000001;
  assign n40875 = snd_random[13];
  assign n40877 = n40868 == 31'b0000000000000000000000000000010;
  assign n40878 = snd_random[4];
  assign n40880 = n40868 == 31'b0000000000000000000000000000011;
  assign n40881 = snd_random[8];
  assign n40883 = n40868 == 31'b0000000000000000000000000000100;
  assign n40884 = snd_random[6];
  assign n40886 = n40868 == 31'b0000000000000000000000000000101;
  assign n40887 = snd_random[9];
  assign n40889 = n40868 == 31'b0000000000000000000000000000110;
  assign n40890 = snd_random[11];
  assign n40892 = n40868 == 31'b0000000000000000000000000000111;
  assign n40893 = {n40892, n40889, n40886, n40883, n40880, n40877, n40874, n40871};
  always @*
    case (n40893)
      8'b10000000: n40895 = n40890;
      8'b01000000: n40895 = n40887;
      8'b00100000: n40895 = n40884;
      8'b00010000: n40895 = n40881;
      8'b00001000: n40895 = n40878;
      8'b00000100: n40895 = n40875;
      8'b00000010: n40895 = n40872;
      8'b00000001: n40895 = n40869;
      default: n40895 = 1'b0;
    endcase
  assign n40897 = snd_random[7];
  assign n40899 = 1'b1 ^ n40897;
  assign n40900 = n40899 ^ n40895;
  assign n40901 = snd_random[13:0];
  assign n40902 = {n40901, n40900};
  assign n40907 = n40830 ? n40862 : n41024;
  assign n40911 = n40866 & n40830;
  assign n40912 = n40911 ? n40902 : snd_random;
  assign n40914 = n40830 ? 11'b00000000000 : n40829;
  assign n40915 = n40866 & n40830;
  assign n40916 = n40915 ? n40900 : lfsrout;
  assign n40922 = channelvalid ? 1'b0 : n40907;
  assign n40924 = regbus_din[4];
  assign n40926 = {n40924, 1'b0};
  assign n40927 = regbus_din[2:0];
  assign n40928 = {n40926, n40927};
  assign n40929 = regbus_din[3];
  assign n40935 = n40929 & noisewrite;
  assign n40936 = n40935 ? 15'b000000000000000 : n40912;
  assign n40937 = n40929 & noisewrite;
  assign n40938 = n40937 ? 1'b0 : n40916;
  assign n40939 = n40936[7:0];
  assign n40940 = randomwritel ? regbus_din : n40939;
  assign n40941 = n40936[14:8];
  assign n40942 = regbus_din[6:0];
  assign n40943 = randomwriteh ? n40942 : n40941;
  assign n40944 = ce ? n40922 : n41024;
  assign n40945 = n40830 & ce;
  assign n40946 = n40945 ? n40863 : n41026;
  assign n40947 = n40830 & ce;
  assign n40948 = n40947 ? n40864 : n41028;
  assign n40949 = n40830 & ce;
  assign n40950 = n40949 ? n40865 : n41030;
  assign n40951 = noisewrite & ce;
  assign n40952 = n40951 ? n40928 : snd_noise;
  assign n40953 = {n40943, n40940};
  assign n40954 = ce ? n40953 : snd_random;
  assign n40955 = ce ? n40914 : pitchcount;
  assign n40956 = channelvalid & ce;
  assign n40957 = n40956 ? channeldata : nextdata;
  assign n40958 = ce ? n40938 : lfsrout;
  assign n40965 = reset ? 1'b1 : n40944;
  assign n40967 = reset ? 5'b00000 : n40946;
  assign n40969 = reset ? 9'b000000000 : n40948;
  assign n40971 = reset ? 9'b000000000 : n40950;
  assign n40972 = reset ? n40826 : n40952;
  assign n40973 = reset ? n40827 : n40954;
  assign n40975 = reset ? 11'b00000000000 : n40955;
  assign n40977 = reset ? 4'b0000 : n40957;
  assign n40979 = reset ? 1'b0 : n40958;
  assign n41020 = {gh_ireg_snd_ch_pitch_h__dout , gh_ireg_snd_ch_pitch_l__dout };
  assign n41021 = {gh_ireg_snd_ch_pitch_l__bus_dout , gh_ireg_snd_ch_pitch_h__bus_dout , gh_ireg_snd_ch_vol__bus_dout , gh_ireg_snd_noise__bus_dout , gh_ireg_snd_random_h__bus_dout , gh_ireg_snd_random_l__bus_dout };
  assign n41022 = {snd_noise, snd_random};
  assign n41023 = ws_step ? n40965 : n41024;
  always @(posedge clk)
    n41024 <= n41023;
  initial
    n41024 = 1'b0;
  assign n41025 = ws_step ? n40967 : n41026;
  always @(posedge clk)
    n41026 <= n41025;
  initial
    n41026 = 5'b00000;
  assign n41027 = ws_step ? n40969 : n41028;
  always @(posedge clk)
    n41028 <= n41027;
  initial
    n41028 = 9'b000000000;
  assign n41029 = ws_step ? n40971 : n41030;
  always @(posedge clk)
    n41030 <= n41029;
  initial
    n41030 = 9'b000000000;
  assign n41031 = ws_step ? n40972 : snd_noise;
  always @(posedge clk)
    n41032 <= n41031;
  assign n41033 = ws_step ? n40973 : snd_random;
  always @(posedge clk)
    n41034 <= n41033;
  assign n41035 = ws_step ? n40975 : pitchcount;
  always @(posedge clk)
    n41036 <= n41035;
  assign n41037 = ws_step ? n40977 : nextdata;
  always @(posedge clk)
    n41038 <= n41037;
  assign n41039 = ws_step ? n40979 : lfsrout;
  always @(posedge clk)
    n41040 <= n41039;
endmodule
