// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_justifier_sensor
  (input wire clk,
   input wire clkvid,
   input wire ce,
   input wire vsync,
   input wire hblank,
   input wire offscreen,
   input wire [9:0] xpos_gun,
   input wire [9:0] ypos_gun,
   input wire [9:0] xpos_screen,
   input wire [9:0] ypos_screen,
   output wire out_irq10);
  reg [1:0] state;
  wire [10:0] diff;
  wire [1:0] draw_count;
  reg irq10;
  reg irq10_1;
  reg irq10_2;
  wire n8;
  wire n9;
  wire [31:0] n11;
  wire [31:0] n12;
  wire [31:0] n13;
  wire [10:0] n14;
  wire n16;
  wire [10:0] n17;
  wire [31:0] n18;
  wire [31:0] n19;
  wire [31:0] n20;
  wire [10:0] n21;
  wire n32;
  wire n33;
  wire n34;
  wire [31:0] n35;
  wire n37;
  wire n38;
  wire [31:0] n39;
  wire n41;
  wire n42;
  wire [1:0] n44;
  wire n46;
  wire [31:0] n47;
  wire n49;
  wire [1:0] n51;
  wire n53;
  wire [31:0] n54;
  wire n56;
  wire [31:0] n57;
  wire [31:0] n59;
  wire [1:0] n60;
  wire [1:0] n62;
  wire [1:0] n63;
  wire [1:0] n64;
  wire n65;
  wire n67;
  wire [1:0] n69;
  wire n71;
  wire [3:0] n72;
  reg [1:0] n74;
  reg [1:0] n77;
  wire [1:0] n79;
  reg n83;
  reg [1:0] n84;
  reg [1:0] n85;
  reg n86;
  reg n87;
  assign out_irq10 = n83; //(module output)
  always @*
    state = n84; // (isignal)
  initial
    state = 2'b00;
  assign diff = n17; // (signal)
  assign draw_count = n85; // (signal)
  always @*
    irq10 = n9; // (isignal)
  initial
    irq10 = 1'b0;
  always @*
    irq10_1 = n86; // (isignal)
  initial
    irq10_1 = 1'b0;
  always @*
    irq10_2 = n87; // (isignal)
  initial
    irq10_2 = 1'b0;
  assign n8 = state == 2'b10;
  assign n9 = n8 ? 1'b1 : 1'b0;
  assign n11 = {22'b0, ypos_screen};  // uext
  assign n12 = {22'b0, ypos_gun};  // uext
  assign n13 = n11 - n12;
  assign n14 = n13[10:0];  // trunc
  assign n16 = state == 2'b00;
  assign n17 = n16 ? n14 : n21;
  assign n18 = {22'b0, xpos_screen};  // uext
  assign n19 = {22'b0, xpos_gun};  // uext
  assign n20 = n18 - n19;
  assign n21 = n20[10:0];  // trunc
  assign n32 = ~offscreen;
  assign n33 = ~hblank;
  assign n34 = n33 & n32;
  assign n35 = {{21{diff[10]}}, diff}; // sext
  assign n37 = $signed(n35) >= $signed(32'b11111111111111111111111111110011);
  assign n38 = n37 & n34;
  assign n39 = {{21{diff[10]}}, diff}; // sext
  assign n41 = $signed(n39) <= $signed(32'b11111111111111111111111111111001);
  assign n42 = n41 & n38;
  assign n44 = n42 ? 2'b01 : state;
  assign n46 = state == 2'b00;
  assign n47 = {{21{diff[10]}}, diff}; // sext
  assign n49 = n47 == 32'b00000000000000000000000000001010;
  assign n51 = n49 ? 2'b10 : state;
  assign n53 = state == 2'b01;
  assign n54 = {30'b0, draw_count};  // uext
  assign n56 = $signed(n54) > $signed(32'b00000000000000000000000000000000);
  assign n57 = {30'b0, draw_count};  // uext
  assign n59 = n57 - 32'b00000000000000000000000000000001;
  assign n60 = n59[1:0];  // trunc
  assign n62 = n56 ? state : 2'b11;
  assign n63 = n65 ? n60 : draw_count;
  assign n64 = ce ? n62 : state;
  assign n65 = n56 & ce;
  assign n67 = state == 2'b10;
  assign n69 = hblank ? 2'b00 : state;
  assign n71 = state == 2'b11;
  assign n72 = {n71, n67, n53, n46};
  always @*
    case (n72)
      4'b1000: n74 = n69;
      4'b0100: n74 = n64;
      4'b0010: n74 = n51;
      4'b0001: n74 = n44;
      default: n74 = 2'bX;
    endcase
  always @*
    case (n72)
      4'b1000: n77 = draw_count;
      4'b0100: n77 = n63;
      4'b0010: n77 = 2'b11;
      4'b0001: n77 = draw_count;
      default: n77 = 2'bX;
    endcase
  assign n79 = vsync ? 2'b00 : n74;
  always @(posedge clk)
    n83 <= irq10_2;
  initial
    n83 = 1'b0;
  always @(posedge clkvid)
    n84 <= n79;
  initial
    n84 = 2'b00;
  always @(posedge clkvid)
    n85 <= n77;
  always @(posedge clk)
    n86 <= irq10;
  initial
    n86 = 1'b0;
  always @(posedge clk)
    n87 <= irq10_1;
  initial
    n87 = 1'b0;
endmodule
`default_nettype wire
