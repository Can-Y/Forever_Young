// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_gpu_fillvram
  (input wire clk2x,
   input wire clk2xindex,
   input wire ce,
   input wire reset,
   input wire reproduciblegputiming,
   input wire interlaceddrawing,
   input wire activelinelsb,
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
  reg [2:0] state;
  wire [14:0] color;
  wire [9:0] x1;
  wire [8:0] y1;
  wire [10:0] widt;
  wire [8:0] heig;
  wire [10:0] x;
  wire [8:0] y;
  wire [31:0] timer;
  wire [31:0] timecnt;
  wire n12;
  wire n14;
  wire n15;
  wire n16;
  wire n24;
  wire [7:0] n25;
  wire n27;
  wire n28;
  wire [4:0] n29;
  wire [4:0] n30;
  wire [4:0] n31;
  wire [2:0] n33;
  wire [14:0] n34;
  wire [14:0] n35;
  wire n37;
  wire [5:0] n38;
  wire [9:0] n40;
  wire [8:0] n41;
  wire [2:0] n43;
  wire [9:0] n44;
  wire [8:0] n45;
  wire n47;
  wire [9:0] n48;
  wire [10:0] n49;
  wire [10:0] n51;
  wire [6:0] n53;
  wire [8:0] n54;
  wire [9:0] n55;
  wire n57;
  wire [8:0] n58;
  wire n60;
  wire n61;
  wire n64;
  wire [2:0] n67;
  wire n70;
  wire n73;
  wire [2:0] n74;
  wire [10:0] n75;
  wire [10:0] n76;
  wire [8:0] n77;
  wire [10:0] n79;
  wire [8:0] n81;
  wire n83;
  wire [31:0] n85;
  wire [19:0] n86;
  wire [19:0] n87;
  wire [19:0] n88;
  wire [30:0] n89;
  wire [31:0] n90;
  wire [31:0] n92;
  wire n93;
  wire [8:0] n94;
  wire [10:0] n95;
  wire [10:0] n96;
  wire n97;
  wire n98;
  wire n99;
  wire n100;
  wire [9:0] n101;
  wire [18:0] n102;
  wire [19:0] n104;
  wire [15:0] n106;
  wire [10:0] n108;
  wire n109;
  wire [10:0] n111;
  wire [10:0] n112;
  wire n115;
  wire [15:0] n117;
  wire [19:0] n119;
  wire n122;
  wire n123;
  wire n125;
  wire [8:0] n128;
  wire n129;
  wire [8:0] n131;
  wire n134;
  wire [2:0] n137;
  wire n139;
  wire [2:0] n140;
  wire [8:0] n141;
  wire n143;
  wire [2:0] n144;
  wire [10:0] n146;
  wire n147;
  wire n149;
  wire [15:0] n151;
  wire [19:0] n153;
  wire n155;
  wire n156;
  wire [10:0] n157;
  wire n158;
  wire n163;
  wire [31:0] n165;
  wire [31:0] n167;
  wire n168;
  wire n171;
  wire [2:0] n173;
  wire n175;
  wire [4:0] n176;
  reg n179;
  reg n183;
  reg [15:0] n187;
  reg [19:0] n191;
  reg n195;
  reg [2:0] n198;
  reg [14:0] n200;
  reg [9:0] n202;
  reg [8:0] n204;
  reg [10:0] n206;
  reg [8:0] n208;
  reg [10:0] n210;
  reg [8:0] n212;
  reg [31:0] n215;
  reg [31:0] n217;
  wire n224;
  wire n225;
  wire [15:0] n226;
  wire [19:0] n227;
  wire n228;
  wire [2:0] n229;
  wire [14:0] n230;
  wire [9:0] n231;
  wire [8:0] n232;
  wire [10:0] n233;
  wire [8:0] n234;
  wire [10:0] n235;
  wire [8:0] n236;
  wire [31:0] n237;
  wire [31:0] n238;
  wire n242;
  wire n243;
  wire [15:0] n244;
  wire [19:0] n245;
  wire n246;
  wire [2:0] n248;
  wire [14:0] n249;
  wire [9:0] n250;
  wire [8:0] n251;
  wire [10:0] n252;
  wire [8:0] n253;
  wire [10:0] n254;
  wire [8:0] n255;
  wire [31:0] n256;
  wire [31:0] n257;
  reg n280;
  reg n281;
  reg [15:0] n282;
  reg [19:0] n283;
  reg n284;
  reg [2:0] n285;
  reg [14:0] n286;
  reg [9:0] n287;
  reg [8:0] n288;
  reg [10:0] n289;
  reg [8:0] n290;
  reg [10:0] n291;
  reg [8:0] n292;
  reg [31:0] n293;
  reg [31:0] n294;
  assign requestfifo = n16; //(module output)
  assign done = n280; //(module output)
  assign cmddone = n281; //(module output)
  assign pixelcolor = n282; //(module output)
  assign pixeladdr = n283; //(module output)
  assign pixelwrite = n284; //(module output)
  always @*
    state = n285; // (isignal)
  initial
    state = 3'b000;
  assign color = n286; // (signal)
  assign x1 = n287; // (signal)
  assign y1 = n288; // (signal)
  assign widt = n289; // (signal)
  assign heig = n290; // (signal)
  assign x = n291; // (signal)
  assign y = n292; // (signal)
  assign timer = n293; // (signal)
  assign timecnt = n294; // (signal)
  assign n12 = state == 3'b001;
  assign n14 = state == 3'b010;
  assign n15 = n12 | n14;
  assign n16 = n15 ? 1'b1 : 1'b0;
  assign n24 = fifo_valid & proc_idle;
  assign n25 = fifo_data[31:24]; // extract
  assign n27 = n25 == 8'b00000010;
  assign n28 = n27 & n24;
  assign n29 = fifo_data[7:3]; // extract
  assign n30 = fifo_data[15:11]; // extract
  assign n31 = fifo_data[23:19]; // extract
  assign n33 = n28 ? 3'b001 : state;
  assign n34 = {n31, n30, n29};
  assign n35 = n28 ? n34 : color;
  assign n37 = state == 3'b000;
  assign n38 = fifo_data[9:4]; // extract
  assign n40 = {n38, 4'b0000};
  assign n41 = fifo_data[24:16]; // extract
  assign n43 = fifo_valid ? 3'b010 : state;
  assign n44 = fifo_valid ? n40 : x1;
  assign n45 = fifo_valid ? n41 : y1;
  assign n47 = state == 3'b001;
  assign n48 = fifo_data[9:0]; // extract
  assign n49 = {1'b0, n48};  // uext
  assign n51 = n49 + 11'b00000001111;
  assign n53 = n51[10:4]; // extract
  assign n54 = fifo_data[24:16]; // extract
  assign n55 = fifo_data[9:0]; // extract
  assign n57 = n55 == 10'b0000000000;
  assign n58 = fifo_data[24:16]; // extract
  assign n60 = n58 == 9'b000000000;
  assign n61 = n57 | n60;
  assign n64 = n61 ? 1'b1 : 1'b0;
  assign n67 = n61 ? 3'b000 : 3'b011;
  assign n70 = fifo_valid ? n64 : 1'b0;
  assign n73 = fifo_valid ? 1'b1 : 1'b0;
  assign n74 = fifo_valid ? n67 : state;
  assign n75 = {n53, 4'b0000};
  assign n76 = fifo_valid ? n75 : widt;
  assign n77 = fifo_valid ? n54 : heig;
  assign n79 = fifo_valid ? 11'b00000000000 : x;
  assign n81 = fifo_valid ? 9'b000000000 : y;
  assign n83 = state == 3'b010;
  assign n85 = timer + 32'b00000000000000000000000000000001;
  assign n86 = {9'b0, widt};  // uext
  assign n87 = {11'b0, heig};  // uext
  assign n88 = n86 * n87; // umul
  assign n89 = {11'b0, n88};  // uext
  assign n90 = {1'b0, n89};  // uext
  assign n92 = 32'b00000000000000000000000000101110 + n90;
  assign n93 = ~pixelstall;
  assign n94 = y1 + y;
  assign n95 = {1'b0, x1};  // uext
  assign n96 = n95 + x;
  assign n97 = ~interlaceddrawing;
  assign n98 = n94[0]; // extract
  assign n99 = activelinelsb != n98;
  assign n100 = n97 | n99;
  assign n101 = n96[9:0]; // extract
  assign n102 = {n94, n101};
  assign n104 = {n102, 1'b0};
  assign n106 = {1'b0, color};
  assign n108 = x + 11'b00000000100;
  assign n109 = $unsigned(n108) < $unsigned(widt);
  assign n111 = x + 11'b00000000100;
  assign n112 = n123 ? n111 : x;
  assign n115 = n109 ? 1'b0 : 1'b1;
  assign n117 = n100 ? n106 : 16'b0000000000000000;
  assign n119 = n100 ? n104 : 20'b00000000000000000000;
  assign n122 = n100 ? 1'b1 : 1'b0;
  assign n123 = n109 & n100;
  assign n125 = n100 ? n115 : 1'b1;
  assign n128 = y + 9'b000000001;
  assign n129 = $unsigned(n128) < $unsigned(heig);
  assign n131 = y + 9'b000000001;
  assign n134 = reproduciblegputiming ? 1'b0 : 1'b1;
  assign n137 = reproduciblegputiming ? 3'b100 : 3'b000;
  assign n139 = n129 ? 1'b0 : n134;
  assign n140 = n129 ? state : n137;
  assign n141 = n158 ? n131 : y;
  assign n143 = n125 ? n139 : 1'b0;
  assign n144 = n156 ? n140 : state;
  assign n146 = n125 ? 11'b00000000000 : n112;
  assign n147 = n129 & n125;
  assign n149 = n93 ? n143 : 1'b0;
  assign n151 = n93 ? n117 : 16'b0000000000000000;
  assign n153 = n93 ? n119 : 20'b00000000000000000000;
  assign n155 = n93 ? n122 : 1'b0;
  assign n156 = n125 & n93;
  assign n157 = n93 ? n146 : x;
  assign n158 = n147 & n93;
  assign n163 = state == 3'b011;
  assign n165 = timer + 32'b00000000000000000000000000000001;
  assign n167 = timer + 32'b00000000000000000000000000000001;
  assign n168 = $signed(n167) >= $signed(timecnt);
  assign n171 = n168 ? 1'b1 : 1'b0;
  assign n173 = n168 ? 3'b000 : state;
  assign n175 = state == 3'b100;
  assign n176 = {n175, n163, n83, n47, n37};
  always @*
    case (n176)
      5'b10000: n179 = n171;
      5'b01000: n179 = n149;
      5'b00100: n179 = n70;
      5'b00010: n179 = 1'b0;
      5'b00001: n179 = 1'b0;
      default: n179 = 1'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n183 = 1'b0;
      5'b01000: n183 = 1'b0;
      5'b00100: n183 = n73;
      5'b00010: n183 = 1'b0;
      5'b00001: n183 = 1'b0;
      default: n183 = 1'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n187 = 16'b0000000000000000;
      5'b01000: n187 = n151;
      5'b00100: n187 = 16'b0000000000000000;
      5'b00010: n187 = 16'b0000000000000000;
      5'b00001: n187 = 16'b0000000000000000;
      default: n187 = 16'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n191 = 20'b00000000000000000000;
      5'b01000: n191 = n153;
      5'b00100: n191 = 20'b00000000000000000000;
      5'b00010: n191 = 20'b00000000000000000000;
      5'b00001: n191 = 20'b00000000000000000000;
      default: n191 = 20'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n195 = 1'b0;
      5'b01000: n195 = n155;
      5'b00100: n195 = 1'b0;
      5'b00010: n195 = 1'b0;
      5'b00001: n195 = 1'b0;
      default: n195 = 1'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n198 = n173;
      5'b01000: n198 = n144;
      5'b00100: n198 = n74;
      5'b00010: n198 = n43;
      5'b00001: n198 = n33;
      default: n198 = 3'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n200 = color;
      5'b01000: n200 = color;
      5'b00100: n200 = color;
      5'b00010: n200 = color;
      5'b00001: n200 = n35;
      default: n200 = 15'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n202 = x1;
      5'b01000: n202 = x1;
      5'b00100: n202 = x1;
      5'b00010: n202 = n44;
      5'b00001: n202 = x1;
      default: n202 = 10'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n204 = y1;
      5'b01000: n204 = y1;
      5'b00100: n204 = y1;
      5'b00010: n204 = n45;
      5'b00001: n204 = y1;
      default: n204 = 9'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n206 = widt;
      5'b01000: n206 = widt;
      5'b00100: n206 = n76;
      5'b00010: n206 = widt;
      5'b00001: n206 = widt;
      default: n206 = 11'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n208 = heig;
      5'b01000: n208 = heig;
      5'b00100: n208 = n77;
      5'b00010: n208 = heig;
      5'b00001: n208 = heig;
      default: n208 = 9'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n210 = x;
      5'b01000: n210 = n157;
      5'b00100: n210 = n79;
      5'b00010: n210 = x;
      5'b00001: n210 = x;
      default: n210 = 11'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n212 = y;
      5'b01000: n212 = n141;
      5'b00100: n212 = n81;
      5'b00010: n212 = y;
      5'b00001: n212 = y;
      default: n212 = 9'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n215 = n165;
      5'b01000: n215 = n85;
      5'b00100: n215 = timer;
      5'b00010: n215 = timer;
      5'b00001: n215 = 32'b00000000000000000000000000000000;
      default: n215 = 32'bX;
    endcase
  always @*
    case (n176)
      5'b10000: n217 = timecnt;
      5'b01000: n217 = n92;
      5'b00100: n217 = timecnt;
      5'b00010: n217 = timecnt;
      5'b00001: n217 = timecnt;
      default: n217 = 32'bX;
    endcase
  assign n224 = ce ? n179 : n280;
  assign n225 = ce ? n183 : n281;
  assign n226 = ce ? n187 : n282;
  assign n227 = ce ? n191 : n283;
  assign n228 = ce ? n195 : n284;
  assign n229 = ce ? n198 : state;
  assign n230 = ce ? n200 : color;
  assign n231 = ce ? n202 : x1;
  assign n232 = ce ? n204 : y1;
  assign n233 = ce ? n206 : widt;
  assign n234 = ce ? n208 : heig;
  assign n235 = ce ? n210 : x;
  assign n236 = ce ? n212 : y;
  assign n237 = ce ? n215 : timer;
  assign n238 = ce ? n217 : timecnt;
  assign n242 = reset ? n280 : n224;
  assign n243 = reset ? n281 : n225;
  assign n244 = reset ? n282 : n226;
  assign n245 = reset ? n283 : n227;
  assign n246 = reset ? n284 : n228;
  assign n248 = reset ? 3'b000 : n229;
  assign n249 = reset ? color : n230;
  assign n250 = reset ? x1 : n231;
  assign n251 = reset ? y1 : n232;
  assign n252 = reset ? widt : n233;
  assign n253 = reset ? heig : n234;
  assign n254 = reset ? x : n235;
  assign n255 = reset ? y : n236;
  assign n256 = reset ? timer : n237;
  assign n257 = reset ? timecnt : n238;
  always @(posedge clk2x)
    n280 <= n242;
  initial
    n280 = 1'b0;
  always @(posedge clk2x)
    n281 <= n243;
  initial
    n281 = 1'b0;
  always @(posedge clk2x)
    n282 <= n244;
  always @(posedge clk2x)
    n283 <= n245;
  always @(posedge clk2x)
    n284 <= n246;
  always @(posedge clk2x)
    n285 <= n248;
  initial
    n285 = 3'b000;
  always @(posedge clk2x)
    n286 <= n249;
  always @(posedge clk2x)
    n287 <= n250;
  always @(posedge clk2x)
    n288 <= n251;
  always @(posedge clk2x)
    n289 <= n252;
  always @(posedge clk2x)
    n290 <= n253;
  always @(posedge clk2x)
    n291 <= n254;
  always @(posedge clk2x)
    n292 <= n255;
  always @(posedge clk2x)
    n293 <= n256;
  always @(posedge clk2x)
    n294 <= n257;
endmodule
`default_nettype wire
