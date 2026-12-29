// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_gpu_crosshair
  (input wire clk,
   input wire ce,
   input wire vsync,
   input wire hblank,
   input wire [9:0] xpos_cross,
   input wire [9:0] ypos_cross,
   input wire [9:0] xpos_screen,
   input wire [9:0] ypos_screen,
   output wire out_ena);
  reg [2:0] state;
  wire [10:0] diff;
  wire [2:0] draw_count;
  wire n5;
  wire n6;
  wire [31:0] n8;
  wire [31:0] n9;
  wire [31:0] n10;
  wire [10:0] n11;
  wire n13;
  wire [10:0] n14;
  wire [31:0] n15;
  wire [31:0] n16;
  wire [31:0] n17;
  wire [10:0] n18;
  wire n22;
  wire [31:0] n23;
  wire n25;
  wire n26;
  wire [31:0] n27;
  wire n29;
  wire n30;
  wire [31:0] n31;
  wire n33;
  wire n34;
  wire [31:0] n35;
  wire n37;
  wire [2:0] n40;
  wire [2:0] n42;
  wire n44;
  wire [31:0] n45;
  wire n47;
  wire [31:0] n48;
  wire [31:0] n50;
  wire [2:0] n51;
  wire [2:0] n53;
  wire [31:0] n55;
  wire n57;
  wire [31:0] n58;
  wire n60;
  wire n61;
  wire [2:0] n63;
  wire n65;
  wire [31:0] n66;
  wire n68;
  wire [2:0] n70;
  wire n72;
  wire [31:0] n73;
  wire n75;
  wire [31:0] n76;
  wire [31:0] n78;
  wire [2:0] n79;
  wire [2:0] n81;
  wire [2:0] n82;
  wire [2:0] n83;
  wire n84;
  wire n86;
  wire [2:0] n88;
  wire n90;
  wire [4:0] n91;
  reg [2:0] n93;
  reg [2:0] n96;
  wire [2:0] n98;
  reg [2:0] n102;
  reg [2:0] n103;
  assign out_ena = n6; //(module output)
  always @*
    state = n102; // (isignal)
  initial
    state = 3'b000;
  assign diff = n14; // (signal)
  assign draw_count = n103; // (signal)
  assign n5 = state == 3'b011;
  assign n6 = n5 ? 1'b1 : 1'b0;
  assign n8 = {22'b0, ypos_screen};  // uext
  assign n9 = {22'b0, ypos_cross};  // uext
  assign n10 = n8 - n9;
  assign n11 = n10[10:0];  // trunc
  assign n13 = state == 3'b000;
  assign n14 = n13 ? n11 : n18;
  assign n15 = {22'b0, xpos_screen};  // uext
  assign n16 = {22'b0, xpos_cross};  // uext
  assign n17 = n15 - n16;
  assign n18 = n17[10:0];  // trunc
  assign n22 = ~hblank;
  assign n23 = {{21{diff[10]}}, diff}; // sext
  assign n25 = $signed(n23) >= $signed(32'b11111111111111111111111111111101);
  assign n26 = n25 & n22;
  assign n27 = {{21{diff[10]}}, diff}; // sext
  assign n29 = $signed(n27) <= $signed(32'b00000000000000000000000000000011);
  assign n30 = n29 & n26;
  assign n31 = {22'b0, xpos_cross};  // uext
  assign n33 = $signed(n31) > $signed(32'b00000000000000000000000000000000);
  assign n34 = n33 & n30;
  assign n35 = {{21{diff[10]}}, diff}; // sext
  assign n37 = n35 == 32'b00000000000000000000000000000000;
  assign n40 = n37 ? 3'b001 : 3'b010;
  assign n42 = n34 ? n40 : state;
  assign n44 = state == 3'b000;
  assign n45 = {22'b0, xpos_cross};  // uext
  assign n47 = $signed(n45) < $signed(32'b00000000000000000000000000000100);
  assign n48 = {22'b0, xpos_cross};  // uext
  assign n50 = 32'b00000000000000000000000000000010 + n48;
  assign n51 = n50[2:0];  // trunc
  assign n53 = n47 ? n51 : 3'b110;
  assign n55 = {{21{diff[10]}}, diff}; // sext
  assign n57 = $signed(n55) >= $signed(32'b11111111111111111111111111111101);
  assign n58 = {{21{diff[10]}}, diff}; // sext
  assign n60 = $signed(n58) <= $signed(32'b00000000000000000000000000000011);
  assign n61 = n60 & n57;
  assign n63 = n61 ? 3'b011 : state;
  assign n65 = state == 3'b001;
  assign n66 = {{21{diff[10]}}, diff}; // sext
  assign n68 = n66 == 32'b00000000000000000000000000000000;
  assign n70 = n68 ? 3'b011 : state;
  assign n72 = state == 3'b010;
  assign n73 = {29'b0, draw_count};  // uext
  assign n75 = $signed(n73) > $signed(32'b00000000000000000000000000000000);
  assign n76 = {29'b0, draw_count};  // uext
  assign n78 = n76 - 32'b00000000000000000000000000000001;
  assign n79 = n78[2:0];  // trunc
  assign n81 = n75 ? state : 3'b100;
  assign n82 = n84 ? n79 : draw_count;
  assign n83 = ce ? n81 : state;
  assign n84 = n75 & ce;
  assign n86 = state == 3'b011;
  assign n88 = hblank ? 3'b000 : state;
  assign n90 = state == 3'b100;
  assign n91 = {n90, n86, n72, n65, n44};
  always @*
    case (n91)
      5'b10000: n93 = n88;
      5'b01000: n93 = n83;
      5'b00100: n93 = n70;
      5'b00010: n93 = n63;
      5'b00001: n93 = n42;
      default: n93 = 3'bX;
    endcase
  always @*
    case (n91)
      5'b10000: n96 = draw_count;
      5'b01000: n96 = n82;
      5'b00100: n96 = 3'b000;
      5'b00010: n96 = n53;
      5'b00001: n96 = draw_count;
      default: n96 = 3'bX;
    endcase
  assign n98 = vsync ? 3'b000 : n93;
  always @(posedge clk)
    n102 <= n98;
  initial
    n102 = 3'b000;
  always @(posedge clk)
    n103 <= n96;
endmodule
`default_nettype wire
