// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_joypad
  (input  ws_step,
   input  clk,
   input  vertical,
   input  keyy1,
   input  keyy2,
   input  keyy3,
   input  keyy4,
   input  keyx1,
   input  keyx2,
   input  keyx3,
   input  keyx4,
   input  keystart,
   input  keya,
   input  keyb,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout);
  wire [7:0] keypad;
  wire [7:0] keypad_read;
  wire gh_ireg_keypad__written ;
  wire [2:0] n14821;
  wire [3:0] n14823;
  wire [7:0] n14825;
  wire n14826;
  wire n14827;
  wire n14829;
  wire n14830;
  wire n14832;
  wire n14833;
  wire n14835;
  wire n14836;
  wire n14838;
  wire n14839;
  wire n14841;
  wire n14842;
  wire n14844;
  wire n14845;
  wire n14847;
  wire n14848;
  wire n14850;
  wire n14851;
  wire [3:0] n14852;
  wire [3:0] n14853;
  wire [3:0] n14854;
  wire n14855;
  wire n14856;
  wire n14858;
  wire n14859;
  wire n14861;
  wire n14862;
  wire n14864;
  wire n14865;
  wire n14867;
  wire n14868;
  wire n14870;
  wire n14871;
  wire n14873;
  wire n14874;
  wire n14876;
  wire n14877;
  wire n14879;
  wire n14880;
  wire [3:0] n14881;
  wire [3:0] n14882;
  wire [3:0] n14883;
  wire n14884;
  wire n14886;
  wire n14887;
  wire n14889;
  wire n14890;
  wire n14892;
  wire n14893;
  wire [2:0] n14894;
  wire [2:0] n14895;
  wire [2:0] n14896;
  wire n14897;
  wire n14898;
  wire n14899;
  wire [2:0] n14900;
  wire [2:0] n14901;
  wire [3:0] n14902;
  wire [3:0] n14903;
  wire [3:0] n14904;
  wire [7:0] n14906;
  assign keypad_read = n14906;
  wsu_ereg_107 ireg_keypad (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(keypad_read),
    .bus_dout(regbus_dout),
    .dout(keypad),
    .written());
  assign n14821 = keypad[6:4];
  assign n14823 = {1'b0, n14821};
  assign n14825 = {n14823, 4'b0000};
  assign n14826 = keypad[4];
  assign n14827 = ~vertical;
  assign n14829 = n14825[0];
  assign n14830 = keyy1 ? 1'b1 : n14829;
  assign n14832 = n14825[1];
  assign n14833 = keyy2 ? 1'b1 : n14832;
  assign n14835 = n14825[2];
  assign n14836 = keyy3 ? 1'b1 : n14835;
  assign n14838 = n14825[3];
  assign n14839 = keyy4 ? 1'b1 : n14838;
  assign n14841 = n14825[0];
  assign n14842 = keyx4 ? 1'b1 : n14841;
  assign n14844 = n14825[1];
  assign n14845 = keyx1 ? 1'b1 : n14844;
  assign n14847 = n14825[2];
  assign n14848 = keyx2 ? 1'b1 : n14847;
  assign n14850 = n14825[3];
  assign n14851 = keyx3 ? 1'b1 : n14850;
  assign n14852 = {n14851, n14848, n14845, n14842};
  assign n14853 = {n14839, n14836, n14833, n14830};
  assign n14854 = n14827 ? n14853 : n14852;
  assign n14855 = keypad[5];
  assign n14856 = ~vertical;
  assign n14858 = n14825[0];
  assign n14859 = keyx1 ? 1'b1 : n14858;
  assign n14861 = n14825[1];
  assign n14862 = keyx2 ? 1'b1 : n14861;
  assign n14864 = n14825[2];
  assign n14865 = keyx3 ? 1'b1 : n14864;
  assign n14867 = n14825[3];
  assign n14868 = keyx4 ? 1'b1 : n14867;
  assign n14870 = n14825[0];
  assign n14871 = keyy4 ? 1'b1 : n14870;
  assign n14873 = n14825[1];
  assign n14874 = keyy1 ? 1'b1 : n14873;
  assign n14876 = n14825[2];
  assign n14877 = keyy2 ? 1'b1 : n14876;
  assign n14879 = n14825[3];
  assign n14880 = keyy3 ? 1'b1 : n14879;
  assign n14881 = {n14880, n14877, n14874, n14871};
  assign n14882 = {n14868, n14865, n14862, n14859};
  assign n14883 = n14856 ? n14882 : n14881;
  assign n14884 = keypad[6];
  assign n14886 = n14825[1];
  assign n14887 = keystart ? 1'b1 : n14886;
  assign n14889 = n14825[2];
  assign n14890 = keya ? 1'b1 : n14889;
  assign n14892 = n14825[3];
  assign n14893 = keyb ? 1'b1 : n14892;
  assign n14894 = {n14893, n14890, n14887};
  assign n14895 = n14825[3:1];
  assign n14896 = n14884 ? n14894 : n14895;
  assign n14897 = n14883[0];
  assign n14898 = n14825[0];
  assign n14899 = n14855 ? n14897 : n14898;
  assign n14900 = n14883[3:1];
  assign n14901 = n14855 ? n14900 : n14896;
  assign n14902 = {n14901, n14899};
  assign n14903 = n14826 ? n14854 : n14902;
  assign n14904 = n14825[7:4];
  assign n14906 = {n14904, n14903};
endmodule
