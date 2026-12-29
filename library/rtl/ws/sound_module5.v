// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_sound_module5
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  [7:0] sounddmavalue,
   input  sounddmavalid,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   output soundenable,
   output [12:0] soundoutl,
   output [12:0] soundoutr);
  wire [7:0] snd_hyper_ctrl;
  wire [6:0] snd_hyper_chan_ctrl;
  wire [7:0] snd_hypervoice;
  wire snd_hypervoice_written;
  wire [23:0] reg_wired_or;
  wire [7:0] sample;
  wire [3:0] volumemulti;
  wire [7:0] gh_ireg_snd_hyper_ctrl__bus_dout ;
  wire gh_ireg_snd_hyper_ctrl__written ;
  wire [7:0] gh_ireg_snd_hyper_chan_ctrl__bus_dout ;
  wire gh_ireg_snd_hyper_chan_ctrl__written ;
  wire [7:0] gh_ireg_snd_hypervoice__bus_dout ;
  wire n41054;
  wire [7:0] n41058;
  wire [7:0] n41059;
  wire [7:0] n41060;
  wire [7:0] n41061;
  wire [7:0] n41062;
  wire [1:0] n41068;
  wire n41070;
  wire n41072;
  wire n41074;
  wire n41076;
  wire [3:0] n41077;
  reg [3:0] n41082;
  wire [1:0] n41083;
  wire [30:0] n41084;
  wire [31:0] n41085;
  wire [31:0] n41086;
  wire [31:0] n41087;
  wire [12:0] n41088;
  wire n41090;
  wire [30:0] n41091;
  wire [31:0] n41092;
  wire [31:0] n41094;
  wire [31:0] n41095;
  wire [31:0] n41096;
  wire [12:0] n41097;
  wire n41099;
  wire [31:0] n41100;
  wire [31:0] n41101;
  wire [31:0] n41102;
  wire [12:0] n41103;
  wire n41105;
  wire [30:0] n41106;
  wire [12:0] n41108;
  wire n41110;
  wire [3:0] n41111;
  reg [12:0] n41113;
  wire n41115;
  wire [12:0] n41117;
  wire n41118;
  wire [12:0] n41120;
  wire [12:0] n41121;
  wire [12:0] n41122;
  wire [3:0] n41123;
  wire [12:0] n41126;
  wire [12:0] n41128;
  wire [7:0] n41130;
  wire [3:0] n41131;
  wire [7:0] n41133;
  wire [7:0] n41134;
  wire [23:0] n41151;
  wire [12:0] n41152;
  reg [12:0] n41153;
  wire [12:0] n41154;
  reg [12:0] n41155;
  wire [7:0] n41156;
  reg [7:0] n41157;
  wire [3:0] n41158;
  reg [3:0] n41159;
  assign regbus_dout = n41062;
  assign soundenable = n41054;
  assign soundoutl = n41153;
  assign soundoutr = n41155;
  assign reg_wired_or = n41151;
  assign sample = n41157;
  assign volumemulti = n41159;
  wsu_ereg_3 ireg_snd_hyper_ctrl (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_hyper_ctrl),
    .bus_dout(gh_ireg_snd_hyper_ctrl__bus_dout ),
    .dout(snd_hyper_ctrl),
    .written());
  wsu_ereg_2 ireg_snd_hyper_chan_ctrl (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_hyper_chan_ctrl),
    .bus_dout(gh_ireg_snd_hyper_chan_ctrl__bus_dout ),
    .dout(snd_hyper_chan_ctrl),
    .written());
  wsu_ereg_1 ireg_snd_hypervoice (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(snd_hypervoice),
    .bus_dout(gh_ireg_snd_hypervoice__bus_dout ),
    .dout(snd_hypervoice),
    .written(snd_hypervoice_written));
  assign n41054 = snd_hyper_ctrl[7];
  assign n41058 = reg_wired_or[23:16];
  assign n41059 = reg_wired_or[15:8];
  assign n41060 = n41058 | n41059;
  assign n41061 = reg_wired_or[7:0];
  assign n41062 = n41060 | n41061;
  assign n41068 = snd_hyper_ctrl[1:0];
  assign n41070 = n41068 == 2'b00;
  assign n41072 = n41068 == 2'b01;
  assign n41074 = n41068 == 2'b10;
  assign n41076 = n41068 == 2'b11;
  assign n41077 = {n41076, n41074, n41072, n41070};
  always @*
    case (n41077)
      4'b1000: n41082 = 4'b0001;
      4'b0100: n41082 = 4'b0010;
      4'b0010: n41082 = 4'b0100;
      4'b0001: n41082 = 4'b1000;
      default: n41082 = volumemulti;
    endcase
  assign n41083 = snd_hyper_ctrl[3:2];
  assign n41084 = {23'b0, sample};  // uext
  assign n41085 = {1'b0, n41084};  // uext
  assign n41086 = {28'b0, volumemulti};  // uext
  assign n41087 = $signed(n41085) * $signed(n41086); // smul
  assign n41088 = n41087[12:0];  // trunc
  assign n41090 = n41083 == 2'b00;
  assign n41091 = {23'b0, sample};  // uext
  assign n41092 = {1'b0, n41091};  // uext
  assign n41094 = n41092 - 32'b00000000000000000000000100000000;
  assign n41095 = {28'b0, volumemulti};  // uext
  assign n41096 = $signed(n41094) * $signed(n41095); // smul
  assign n41097 = n41096[12:0];  // trunc
  assign n41099 = n41083 == 2'b01;
  assign n41100 = {{24{sample[7]}}, sample}; // sext
  assign n41101 = {28'b0, volumemulti};  // uext
  assign n41102 = $signed(n41100) * $signed(n41101); // smul
  assign n41103 = n41102[12:0];  // trunc
  assign n41105 = n41083 == 2'b10;
  assign n41106 = {23'b0, sample};  // uext
  assign n41108 = n41106[12:0];  // trunc
  assign n41110 = n41083 == 2'b11;
  assign n41111 = {n41110, n41105, n41099, n41090};
  always @*
    case (n41111)
      4'b1000: n41113 = n41108;
      4'b0100: n41113 = n41103;
      4'b0010: n41113 = n41097;
      4'b0001: n41113 = n41088;
      default: n41113 = 13'b0000000000000;
    endcase
  assign n41115 = snd_hyper_chan_ctrl[5];
  assign n41117 = n41115 ? n41113 : 13'b0000000000000;
  assign n41118 = snd_hyper_chan_ctrl[6];
  assign n41120 = n41118 ? n41113 : 13'b0000000000000;
  assign n41121 = ce ? n41117 : n41153;
  assign n41122 = ce ? n41120 : n41155;
  assign n41123 = ce ? n41082 : volumemulti;
  assign n41126 = reset ? 13'b0000000000000 : n41121;
  assign n41128 = reset ? 13'b0000000000000 : n41122;
  assign n41130 = reset ? 8'b00000000 : sample;
  assign n41131 = reset ? volumemulti : n41123;
  assign n41133 = snd_hypervoice_written ? snd_hypervoice : n41130;
  assign n41134 = sounddmavalid ? sounddmavalue : n41133;
  assign n41151 = {gh_ireg_snd_hyper_ctrl__bus_dout , gh_ireg_snd_hyper_chan_ctrl__bus_dout , gh_ireg_snd_hypervoice__bus_dout };
  assign n41152 = ws_step ? n41126 : n41153;
  always @(posedge clk)
    n41153 <= n41152;
  initial
    n41153 = 13'b0000000000000;
  assign n41154 = ws_step ? n41128 : n41155;
  always @(posedge clk)
    n41155 <= n41154;
  initial
    n41155 = 13'b0000000000000;
  assign n41156 = ws_step ? n41134 : sample;
  always @(posedge clk)
    n41157 <= n41156;
  assign n41158 = ws_step ? n41131 : volumemulti;
  always @(posedge clk)
    n41159 <= n41158;
endmodule
