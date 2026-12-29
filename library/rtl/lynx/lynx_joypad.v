// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_joypad
  (input  clk,
   input  joyup,
   input  joydown,
   input  joyleft,
   input  joyright,
   input  option1,
   input  option2,
   input  keyb,
   input  keya,
   input  keypause,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout);
  wire [7:0] reg_joystick;
  wire [7:0] reg_switches;
  wire [7:0] reg_sprsys;
  wire [15:0] reg_wired_or;
  wire [7:0] \ireg_joystick.bus_dout ;
  wire [7:0] \ireg_joystick.dout ;
  wire \ireg_joystick.written ;
  wire [7:0] \ireg_switches.bus_dout ;
  wire [7:0] \ireg_switches.dout ;
  wire \ireg_switches.written ;
  wire [7:0] \ireg_sprsys.bus_dout ;
  wire \ireg_sprsys.written ;
  wire [7:0] n4803;
  wire [7:0] n4804;
  wire [7:0] n4805;
  wire n4807;
  wire n4808;
  wire n4809;
  wire n4810;
  wire n4811;
  wire n4812;
  wire n4813;
  wire n4814;
  wire [7:0] n4816;
  wire [7:0] n4817;
  wire [15:0] n4818;
  assign regbus_dout = n4805; //(module output)
  // joypad:34
  assign reg_joystick = n4816;
  // joypad:35
  assign reg_switches = n4817;
  // joypad:39
  assign reg_wired_or = n4818;
  // joypad:43
  lynx_ereg_0_0136f08886 ireg_joystick (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_joystick),
    .bus_dout(\ireg_joystick.bus_dout ),
    .dout(),
    .written());
  // joypad:44
  lynx_ereg_0_76d00f8e37 ireg_switches (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_switches),
    .bus_dout(\ireg_switches.bus_dout ),
    .dout(),
    .written());
  // joypad:45
  lynx_ereg_0_6f7c37991e ireg_sprsys (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_sprsys),
    .bus_dout(),
    .dout(reg_sprsys),
    .written());
  // joypad:50
  assign n4803 = reg_wired_or[15:8];
  // joypad:52
  assign n4804 = reg_wired_or[7:0];
  // joypad:52
  assign n4805 = n4803 | n4804;
  // joypad:62
  assign n4807 = reg_sprsys[3];
  // joypad:62
  assign n4808 = n4807 ? joyleft : joyright;
  // joypad:63
  assign n4809 = reg_sprsys[3];
  // joypad:63
  assign n4810 = n4809 ? joyright : joyleft;
  // joypad:64
  assign n4811 = reg_sprsys[3];
  // joypad:64
  assign n4812 = n4811 ? joyup : joydown;
  // joypad:65
  assign n4813 = reg_sprsys[3];
  // joypad:65
  assign n4814 = n4813 ? joydown : joyup;
  // joypad:34
  assign n4816 = {n4814, n4812, n4810, n4808, option1, option2, keyb, keya};
  // joypad:35
  assign n4817 = {7'b0000000, keypause};
  // joypad:39
  assign n4818 = {\ireg_joystick.bus_dout , \ireg_switches.bus_dout };
endmodule
