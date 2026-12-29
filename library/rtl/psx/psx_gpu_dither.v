// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_gpu_dither
  (input wire clk,
   input wire ce,
   input wire [9:0] x,
   input wire firstline,
   input wire [7:0] din_r,
   input wire [7:0] din_g,
   input wire [7:0] din_b,
   output wire [7:0] dout_r,
   output wire [7:0] dout_g,
   output wire [7:0] dout_b);
  reg [5:0] dither_buffer_next;
  reg [5:0] dither_buffer_newline;
  reg [8:0] dither_buffer_toram;
  reg [8:0] dither_buffer_fromram;
  reg [9:0] index;
  reg [9:0] addra;
  reg wea;
  wire [8:0] datab;
  wire [8:0] ilineram_q_a;
  localparam n13 = 1'b1;
  wire [2:0] n15;
  wire [2:0] n16;
  wire [5:0] n17;
  wire [2:0] n18;
  wire [8:0] n19;
  localparam n20 = 1'b1;
  localparam [8:0] n22 = 9'b000000000;
  localparam n23 = 1'b0;
  wire [2:0] n25;
  wire [2:0] n26;
  wire [2:0] n27;
  wire [8:0] n33;
  wire [8:0] n35;
  wire [8:0] n37;
  wire [31:0] n38;
  wire n40;
  wire [26:0] n41;
  wire [8:0] n42;
  wire [1:0] n43;
  wire [8:0] n44;
  wire [8:0] n45;
  wire [26:0] n46;
  wire [8:0] n47;
  wire [1:0] n48;
  wire [8:0] n49;
  wire [8:0] n50;
  wire [26:0] n51;
  wire [8:0] n52;
  wire [1:0] n53;
  wire [8:0] n54;
  wire [8:0] n55;
  wire [26:0] n56;
  wire [26:0] n57;
  wire [26:0] n58;
  wire n59;
  wire [8:0] n60;
  wire [2:0] n61;
  wire [8:0] n62;
  wire [8:0] n63;
  wire [17:0] n64;
  wire [26:0] n65;
  wire [8:0] n66;
  wire [2:0] n67;
  wire [8:0] n68;
  wire [8:0] n69;
  wire [8:0] n70;
  wire [26:0] n71;
  wire [8:0] n72;
  wire [2:0] n73;
  wire [8:0] n74;
  wire [8:0] n75;
  wire [26:0] n76;
  wire [26:0] n77;
  wire n78;
  wire [8:0] n80;
  wire [8:0] n81;
  wire [17:0] n82;
  wire [26:0] n83;
  wire n84;
  wire [1:0] n86;
  wire [26:0] n87;
  wire [1:0] n88;
  wire [26:0] n89;
  wire [1:0] n90;
  wire [2:0] n92;
  wire [1:0] n93;
  wire [2:0] n94;
  wire [2:0] n95;
  wire [26:0] n96;
  wire n97;
  wire [8:0] n99;
  wire [8:0] n100;
  wire [8:0] n101;
  wire [26:0] n102;
  wire n103;
  wire [1:0] n105;
  wire [26:0] n106;
  wire [1:0] n107;
  wire [26:0] n108;
  wire [1:0] n109;
  wire [2:0] n111;
  wire [1:0] n112;
  wire [2:0] n113;
  wire [2:0] n114;
  wire [26:0] n115;
  wire n116;
  wire [8:0] n118;
  wire [26:0] n119;
  wire n120;
  wire [1:0] n122;
  wire [26:0] n123;
  wire [1:0] n124;
  wire [26:0] n125;
  wire [1:0] n126;
  wire [2:0] n128;
  wire [1:0] n129;
  wire [2:0] n130;
  wire [2:0] n131;
  wire [26:0] n132;
  wire [7:0] n133;
  wire [26:0] n134;
  wire [7:0] n135;
  wire [26:0] n136;
  wire [7:0] n137;
  wire [5:0] n141;
  wire [5:0] n143;
  wire [8:0] n145;
  wire n151;
  wire [8:0] n166;
  wire [7:0] n167;
  reg [7:0] n168;
  wire [7:0] n169;
  reg [7:0] n170;
  wire [7:0] n171;
  reg [7:0] n172;
  wire [5:0] n173;
  reg [5:0] n174;
  wire [5:0] n175;
  reg [5:0] n176;
  wire [8:0] n177;
  reg [8:0] n178;
  wire [9:0] n179;
  reg [9:0] n180;
  wire [9:0] n181;
  reg [9:0] n182;
  reg n183;
  assign dout_r = n168; //(module output)
  assign dout_g = n170; //(module output)
  assign dout_b = n172; //(module output)
  always @*
    dither_buffer_next = n174; // (isignal)
  initial
    dither_buffer_next = 6'b000000;
  always @*
    dither_buffer_newline = n176; // (isignal)
  initial
    dither_buffer_newline = 6'b000000;
  always @*
    dither_buffer_toram = n178; // (isignal)
  initial
    dither_buffer_toram = 9'b000000000;
  always @*
    dither_buffer_fromram = n166; // (isignal)
  initial
    dither_buffer_fromram = 9'b000000000;
  always @*
    index = n180; // (isignal)
  initial
    index = 10'b0000000000;
  always @*
    addra = n182; // (isignal)
  initial
    addra = 10'b0000000000;
  always @*
    wea = n183; // (isignal)
  initial
    wea = 1'b0;
  psx_dpram #(
    .addr_width(10),
    .data_width(9))
    ilineram (
    .clock_a(clk),
    .clken_a(1'b1),
    .address_a(addra),
    .data_a(n19),
    .wren_a(wea),
    .clock_b(clk),
    .clken_b(1'b1),
    .address_b(x),
    .data_b(9'b000000000),
    .wren_b(1'b0),
    .q_a(),
    .q_b(datab));
  assign n15 = dither_buffer_toram[8:6]; // extract
  assign n16 = dither_buffer_toram[5:3]; // extract
  assign n17 = {n15, n16};
  assign n18 = dither_buffer_toram[2:0]; // extract
  assign n19 = {n17, n18};
  assign n25 = datab[8:6]; // extract
  assign n26 = datab[5:3]; // extract
  assign n27 = datab[2:0]; // extract
  assign n33 = {1'b0, din_r};
  assign n35 = {1'b0, din_g};
  assign n37 = {1'b0, din_b};
  assign n38 = {22'b0, x};  // uext
  assign n40 = $signed(n38) > $signed(32'b00000000000000000000000000000000);
  assign n41 = {n33, n35, n37};
  assign n42 = n41[26:18]; // extract
  assign n43 = dither_buffer_next[5:4]; // extract
  assign n44 = {7'b0, n43};  // uext
  assign n45 = n42 + n44;
  assign n46 = {n45, n35, n37};
  assign n47 = n46[17:9]; // extract
  assign n48 = dither_buffer_next[3:2]; // extract
  assign n49 = {7'b0, n48};  // uext
  assign n50 = n47 + n49;
  assign n51 = {n45, n50, n37};
  assign n52 = n51[8:0]; // extract
  assign n53 = dither_buffer_next[1:0]; // extract
  assign n54 = {7'b0, n53};  // uext
  assign n55 = n52 + n54;
  assign n56 = {n45, n50, n55};
  assign n57 = {n33, n35, n37};
  assign n58 = n40 ? n56 : n57;
  assign n59 = ~firstline;
  assign n60 = n58[26:18]; // extract
  assign n61 = dither_buffer_fromram[8:6]; // extract
  assign n62 = {6'b0, n61};  // uext
  assign n63 = n60 + n62;
  assign n64 = n58[17:0]; // extract
  assign n65 = {n63, n64};
  assign n66 = n65[17:9]; // extract
  assign n67 = dither_buffer_fromram[5:3]; // extract
  assign n68 = {6'b0, n67};  // uext
  assign n69 = n66 + n68;
  assign n70 = n58[8:0]; // extract
  assign n71 = {n63, n69, n70};
  assign n72 = n71[8:0]; // extract
  assign n73 = dither_buffer_fromram[2:0]; // extract
  assign n74 = {6'b0, n73};  // uext
  assign n75 = n72 + n74;
  assign n76 = {n63, n69, n75};
  assign n77 = n59 ? n76 : n58;
  assign n78 = n77[26]; // extract
  assign n80 = n77[26:18]; // extract
  assign n81 = n78 ? 9'b011111111 : n80;
  assign n82 = n77[17:0]; // extract
  assign n83 = {n81, n82};
  assign n84 = n83[18]; // extract
  assign n86 = {1'b0, n84};
  assign n87 = {n81, n82};
  assign n88 = n87[19:18]; // extract
  assign n89 = {n81, n82};
  assign n90 = n89[19:18]; // extract
  assign n92 = {1'b0, n90};
  assign n93 = dither_buffer_newline[5:4]; // extract
  assign n94 = {1'b0, n93};  // uext
  assign n95 = n92 + n94;
  assign n96 = {n81, n82};
  assign n97 = n96[17]; // extract
  assign n99 = n77[17:9]; // extract
  assign n100 = n97 ? 9'b011111111 : n99;
  assign n101 = n77[8:0]; // extract
  assign n102 = {n81, n100, n101};
  assign n103 = n102[9]; // extract
  assign n105 = {1'b0, n103};
  assign n106 = {n81, n100, n101};
  assign n107 = n106[10:9]; // extract
  assign n108 = {n81, n100, n101};
  assign n109 = n108[10:9]; // extract
  assign n111 = {1'b0, n109};
  assign n112 = dither_buffer_newline[3:2]; // extract
  assign n113 = {1'b0, n112};  // uext
  assign n114 = n111 + n113;
  assign n115 = {n81, n100, n101};
  assign n116 = n115[8]; // extract
  assign n118 = n116 ? 9'b011111111 : n101;
  assign n119 = {n81, n100, n118};
  assign n120 = n119[0]; // extract
  assign n122 = {1'b0, n120};
  assign n123 = {n81, n100, n118};
  assign n124 = n123[1:0]; // extract
  assign n125 = {n81, n100, n118};
  assign n126 = n125[1:0]; // extract
  assign n128 = {1'b0, n126};
  assign n129 = dither_buffer_newline[1:0]; // extract
  assign n130 = {1'b0, n129};  // uext
  assign n131 = n128 + n130;
  assign n132 = {n81, n100, n118};
  assign n133 = n132[25:18]; // extract
  assign n134 = {n81, n100, n118};
  assign n135 = n134[16:9]; // extract
  assign n136 = {n81, n100, n118};
  assign n137 = n136[7:0]; // extract
  assign n141 = {n86, n105, n122};
  assign n143 = {n88, n107, n124};
  assign n145 = {n95, n114, n131};
  assign n151 = ce ? 1'b1 : 1'b0;
  assign n166 = {n25, n26, n27};
  assign n167 = ce ? n133 : n168;
  always @(posedge clk)
    n168 <= n167;
  initial
    n168 = 8'b00000000;
  assign n169 = ce ? n135 : n170;
  always @(posedge clk)
    n170 <= n169;
  initial
    n170 = 8'b00000000;
  assign n171 = ce ? n137 : n172;
  always @(posedge clk)
    n172 <= n171;
  initial
    n172 = 8'b00000000;
  assign n173 = ce ? n141 : dither_buffer_next;
  always @(posedge clk)
    n174 <= n173;
  initial
    n174 = 6'b000000;
  assign n175 = ce ? n143 : dither_buffer_newline;
  always @(posedge clk)
    n176 <= n175;
  initial
    n176 = 6'b000000;
  assign n177 = ce ? n145 : dither_buffer_toram;
  always @(posedge clk)
    n178 <= n177;
  initial
    n178 = 9'b000000000;
  assign n179 = ce ? x : index;
  always @(posedge clk)
    n180 <= n179;
  initial
    n180 = 10'b0000000000;
  assign n181 = ce ? index : addra;
  always @(posedge clk)
    n182 <= n181;
  initial
    n182 = 10'b0000000000;
  always @(posedge clk)
    n183 <= n151;
  initial
    n183 = 1'b0;
endmodule
`default_nettype wire
