// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_gpu_cpu2vram
  (input wire clk2x,
   input wire clk2xindex,
   input wire ce,
   input wire reset,
   input wire drawer_reset,
   input wire drawpixelsmask,
   input wire setmask,
   output wire errormask,
   input wire proc_idle,
   input wire fifo_valid,
   input wire [31:0] fifo_data,
   output wire requestfifo,
   output wire done,
   output wire cmddone,
   input wire pixelstall,
   output wire [15:0] pixelcolor,
   output wire [19:0] pixeladdr,
   output wire pixelwrite);
  reg [1:0] state;
  wire [9:0] copydstx;
  wire [8:0] copydsty;
  wire [10:0] copysizex;
  wire [9:0] copysizey;
  wire [10:0] x;
  wire [9:0] y;
  wire fifo_valid_1;
  wire [15:0] fifo_data_1;
  wire n13;
  wire n15;
  wire n16;
  wire n17;
  wire n20;
  wire n21;
  wire n22;
  wire n23;
  wire n24;
  wire [10:0] n26;
  wire n27;
  wire [9:0] n29;
  wire n30;
  wire n31;
  wire n32;
  wire n33;
  wire n34;
  wire n35;
  wire n43;
  wire n44;
  wire n47;
  wire n49;
  wire [2:0] n50;
  wire n52;
  wire n53;
  wire [1:0] n55;
  wire n57;
  wire [9:0] n58;
  wire [8:0] n59;
  wire [1:0] n61;
  wire [9:0] n62;
  wire [8:0] n63;
  wire n65;
  wire [9:0] n66;
  wire [10:0] n68;
  wire [8:0] n69;
  wire [9:0] n71;
  wire [9:0] n72;
  wire n74;
  wire [10:0] n76;
  wire [8:0] n77;
  wire n79;
  wire [9:0] n81;
  wire n84;
  wire [1:0] n86;
  wire [10:0] n87;
  wire [9:0] n88;
  wire [10:0] n90;
  wire [9:0] n92;
  wire n94;
  wire [15:0] n95;
  wire n97;
  wire [15:0] n98;
  wire n99;
  wire [8:0] n100;
  wire [8:0] n101;
  wire [9:0] n102;
  wire [9:0] n103;
  wire [18:0] n104;
  wire [19:0] n106;
  wire [15:0] n107;
  wire [15:0] n108;
  wire n110;
  wire n111;
  wire [14:0] n112;
  wire [10:0] n114;
  wire n115;
  wire [10:0] n117;
  wire [9:0] n119;
  wire n120;
  wire [9:0] n122;
  wire n125;
  wire [1:0] n127;
  wire [9:0] n128;
  wire n130;
  wire [1:0] n131;
  wire [10:0] n133;
  wire [9:0] n134;
  wire n136;
  wire [15:0] n137;
  wire [15:0] n139;
  wire [19:0] n141;
  wire n144;
  wire [1:0] n145;
  wire [10:0] n146;
  wire [9:0] n147;
  wire n151;
  wire [3:0] n152;
  reg n155;
  reg n159;
  reg [15:0] n163;
  reg [19:0] n167;
  reg n171;
  reg [1:0] n174;
  reg [9:0] n176;
  reg [8:0] n178;
  reg [10:0] n180;
  reg [9:0] n182;
  reg [10:0] n184;
  reg [9:0] n186;
  reg n189;
  reg [15:0] n192;
  wire n198;
  wire n200;
  wire n201;
  wire [1:0] n203;
  wire n204;
  wire n205;
  wire [15:0] n206;
  wire [19:0] n207;
  wire n208;
  wire [1:0] n209;
  wire [9:0] n210;
  wire [8:0] n211;
  wire [10:0] n212;
  wire [9:0] n213;
  wire [10:0] n214;
  wire [9:0] n215;
  wire n216;
  wire [15:0] n217;
  wire n220;
  wire n221;
  wire [15:0] n222;
  wire [19:0] n223;
  wire n224;
  wire [1:0] n226;
  wire [9:0] n227;
  wire [8:0] n228;
  wire [10:0] n229;
  wire [9:0] n230;
  wire [10:0] n231;
  wire [9:0] n232;
  wire n233;
  wire [15:0] n234;
  reg n255;
  reg n256;
  reg n257;
  reg [15:0] n258;
  reg [19:0] n259;
  reg n260;
  reg [1:0] n261;
  reg [9:0] n262;
  reg [8:0] n263;
  reg [10:0] n264;
  reg [9:0] n265;
  reg [10:0] n266;
  reg [9:0] n267;
  reg n268;
  reg [15:0] n269;
  assign errormask = n255; //(module output)
  assign requestfifo = n17; //(module output)
  assign done = n256; //(module output)
  assign cmddone = n257; //(module output)
  assign pixelcolor = n258; //(module output)
  assign pixeladdr = n259; //(module output)
  assign pixelwrite = n260; //(module output)
  always @*
    state = n261; // (isignal)
  initial
    state = 2'b00;
  assign copydstx = n262; // (signal)
  assign copydsty = n263; // (signal)
  assign copysizex = n264; // (signal)
  assign copysizey = n265; // (signal)
  assign x = n266; // (signal)
  assign y = n267; // (signal)
  assign fifo_valid_1 = n268; // (signal)
  assign fifo_data_1 = n269; // (signal)
  assign n13 = state == 2'b01;
  assign n15 = state == 2'b10;
  assign n16 = n13 | n15;
  assign n17 = n16 ? 1'b1 : n35;
  assign n20 = state == 2'b11;
  assign n21 = ~pixelstall;
  assign n22 = n21 & n20;
  assign n23 = ~fifo_valid;
  assign n24 = n23 & n22;
  assign n26 = x + 11'b00000000001;
  assign n27 = $unsigned(n26) < $unsigned(copysizex);
  assign n29 = y + 10'b0000000001;
  assign n30 = $unsigned(n29) < $unsigned(copysizey);
  assign n31 = n27 | n30;
  assign n32 = ~fifo_valid_1;
  assign n33 = n31 | n32;
  assign n34 = n33 & n24;
  assign n35 = n34 ? 1'b1 : 1'b0;
  assign n43 = state != 2'b00;
  assign n44 = drawpixelsmask & n43;
  assign n47 = n44 ? 1'b1 : 1'b0;
  assign n49 = fifo_valid & proc_idle;
  assign n50 = fifo_data[31:29]; // extract
  assign n52 = n50 == 3'b101;
  assign n53 = n52 & n49;
  assign n55 = n53 ? 2'b01 : state;
  assign n57 = state == 2'b00;
  assign n58 = fifo_data[9:0]; // extract
  assign n59 = fifo_data[24:16]; // extract
  assign n61 = fifo_valid ? 2'b10 : state;
  assign n62 = fifo_valid ? n58 : copydstx;
  assign n63 = fifo_valid ? n59 : copydsty;
  assign n65 = state == 2'b01;
  assign n66 = fifo_data[9:0]; // extract
  assign n68 = {1'b0, n66};
  assign n69 = fifo_data[24:16]; // extract
  assign n71 = {1'b0, n69};
  assign n72 = fifo_data[9:0]; // extract
  assign n74 = n72 == 10'b0000000000;
  assign n76 = n74 ? 11'b10000000000 : n68;
  assign n77 = fifo_data[24:16]; // extract
  assign n79 = n77 == 9'b000000000;
  assign n81 = n79 ? 10'b1000000000 : n71;
  assign n84 = fifo_valid ? 1'b1 : 1'b0;
  assign n86 = fifo_valid ? 2'b11 : state;
  assign n87 = fifo_valid ? n76 : copysizex;
  assign n88 = fifo_valid ? n81 : copysizey;
  assign n90 = fifo_valid ? 11'b00000000000 : x;
  assign n92 = fifo_valid ? 10'b0000000000 : y;
  assign n94 = state == 2'b10;
  assign n95 = fifo_data[31:16]; // extract
  assign n97 = fifo_valid ? fifo_valid : 1'b0;
  assign n98 = fifo_valid ? n95 : fifo_data_1;
  assign n99 = fifo_valid | fifo_valid_1;
  assign n100 = y[8:0]; // extract
  assign n101 = copydsty + n100;
  assign n102 = x[9:0]; // extract
  assign n103 = copydstx + n102;
  assign n104 = {n101, n103};
  assign n106 = {n104, 1'b0};
  assign n107 = fifo_data[15:0]; // extract
  assign n108 = fifo_valid ? n107 : fifo_data_1;
  assign n110 = n108[15]; // extract
  assign n111 = setmask ? 1'b1 : n110;
  assign n112 = n108[14:0]; // extract
  assign n114 = x + 11'b00000000001;
  assign n115 = $unsigned(n114) < $unsigned(copysizex);
  assign n117 = x + 11'b00000000001;
  assign n119 = y + 10'b0000000001;
  assign n120 = $unsigned(n119) < $unsigned(copysizey);
  assign n122 = y + 10'b0000000001;
  assign n125 = n120 ? 1'b0 : 1'b1;
  assign n127 = n120 ? state : 2'b00;
  assign n128 = n120 ? n122 : y;
  assign n130 = n115 ? 1'b0 : n125;
  assign n131 = n115 ? state : n127;
  assign n133 = n115 ? n117 : 11'b00000000000;
  assign n134 = n115 ? y : n128;
  assign n136 = n99 ? n130 : 1'b0;
  assign n137 = {n111, n112};
  assign n139 = n99 ? n137 : 16'b0000000000000000;
  assign n141 = n99 ? n106 : 20'b00000000000000000000;
  assign n144 = n99 ? 1'b1 : 1'b0;
  assign n145 = n99 ? n131 : state;
  assign n146 = n99 ? n133 : x;
  assign n147 = n99 ? n134 : y;
  assign n151 = state == 2'b11;
  assign n152 = {n151, n94, n65, n57};
  always @*
    case (n152)
      4'b1000: n155 = n136;
      4'b0100: n155 = 1'b0;
      4'b0010: n155 = 1'b0;
      4'b0001: n155 = 1'b0;
      default: n155 = 1'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n159 = 1'b0;
      4'b0100: n159 = n84;
      4'b0010: n159 = 1'b0;
      4'b0001: n159 = 1'b0;
      default: n159 = 1'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n163 = n139;
      4'b0100: n163 = 16'b0000000000000000;
      4'b0010: n163 = 16'b0000000000000000;
      4'b0001: n163 = 16'b0000000000000000;
      default: n163 = 16'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n167 = n141;
      4'b0100: n167 = 20'b00000000000000000000;
      4'b0010: n167 = 20'b00000000000000000000;
      4'b0001: n167 = 20'b00000000000000000000;
      default: n167 = 20'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n171 = n144;
      4'b0100: n171 = 1'b0;
      4'b0010: n171 = 1'b0;
      4'b0001: n171 = 1'b0;
      default: n171 = 1'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n174 = n145;
      4'b0100: n174 = n86;
      4'b0010: n174 = n61;
      4'b0001: n174 = n55;
      default: n174 = 2'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n176 = copydstx;
      4'b0100: n176 = copydstx;
      4'b0010: n176 = n62;
      4'b0001: n176 = copydstx;
      default: n176 = 10'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n178 = copydsty;
      4'b0100: n178 = copydsty;
      4'b0010: n178 = n63;
      4'b0001: n178 = copydsty;
      default: n178 = 9'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n180 = copysizex;
      4'b0100: n180 = n87;
      4'b0010: n180 = copysizex;
      4'b0001: n180 = copysizex;
      default: n180 = 11'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n182 = copysizey;
      4'b0100: n182 = n88;
      4'b0010: n182 = copysizey;
      4'b0001: n182 = copysizey;
      default: n182 = 10'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n184 = n146;
      4'b0100: n184 = n90;
      4'b0010: n184 = x;
      4'b0001: n184 = x;
      default: n184 = 11'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n186 = n147;
      4'b0100: n186 = n92;
      4'b0010: n186 = y;
      4'b0001: n186 = y;
      default: n186 = 10'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n189 = n97;
      4'b0100: n189 = 1'b0;
      4'b0010: n189 = 1'b0;
      4'b0001: n189 = 1'b0;
      default: n189 = 1'bX;
    endcase
  always @*
    case (n152)
      4'b1000: n192 = n98;
      4'b0100: n192 = fifo_data_1;
      4'b0010: n192 = fifo_data_1;
      4'b0001: n192 = fifo_data_1;
      default: n192 = 16'bX;
    endcase
  assign n198 = state != 2'b00;
  assign n200 = n201 ? 1'b1 : n155;
  assign n201 = n198 & drawer_reset;
  assign n203 = drawer_reset ? 2'b00 : n174;
  assign n204 = ce ? n200 : n256;
  assign n205 = ce ? n159 : n257;
  assign n206 = ce ? n163 : n258;
  assign n207 = ce ? n167 : n259;
  assign n208 = ce ? n171 : n260;
  assign n209 = ce ? n203 : state;
  assign n210 = ce ? n176 : copydstx;
  assign n211 = ce ? n178 : copydsty;
  assign n212 = ce ? n180 : copysizex;
  assign n213 = ce ? n182 : copysizey;
  assign n214 = ce ? n184 : x;
  assign n215 = ce ? n186 : y;
  assign n216 = ce ? n189 : fifo_valid_1;
  assign n217 = ce ? n192 : fifo_data_1;
  assign n220 = reset ? n256 : n204;
  assign n221 = reset ? n257 : n205;
  assign n222 = reset ? n258 : n206;
  assign n223 = reset ? n259 : n207;
  assign n224 = reset ? n260 : n208;
  assign n226 = reset ? 2'b00 : n209;
  assign n227 = reset ? copydstx : n210;
  assign n228 = reset ? copydsty : n211;
  assign n229 = reset ? copysizex : n212;
  assign n230 = reset ? copysizey : n213;
  assign n231 = reset ? x : n214;
  assign n232 = reset ? y : n215;
  assign n233 = reset ? fifo_valid_1 : n216;
  assign n234 = reset ? fifo_data_1 : n217;
  always @(posedge clk2x)
    n255 <= n47;
  always @(posedge clk2x)
    n256 <= n220;
  initial
    n256 = 1'b0;
  always @(posedge clk2x)
    n257 <= n221;
  initial
    n257 = 1'b0;
  always @(posedge clk2x)
    n258 <= n222;
  always @(posedge clk2x)
    n259 <= n223;
  always @(posedge clk2x)
    n260 <= n224;
  always @(posedge clk2x)
    n261 <= n226;
  initial
    n261 = 2'b00;
  always @(posedge clk2x)
    n262 <= n227;
  always @(posedge clk2x)
    n263 <= n228;
  always @(posedge clk2x)
    n264 <= n229;
  always @(posedge clk2x)
    n265 <= n230;
  always @(posedge clk2x)
    n266 <= n231;
  always @(posedge clk2x)
    n267 <= n232;
  always @(posedge clk2x)
    n268 <= n233;
  always @(posedge clk2x)
    n269 <= n234;
endmodule
`default_nettype wire
