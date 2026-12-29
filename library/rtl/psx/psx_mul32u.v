// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_mul32u
  (input wire [31:0] mul1,
   input wire [31:0] mul2,
   output wire [31:0] result);
  wire [63:0] n1;
  wire [63:0] n2;
  wire [63:0] n3;
  wire [31:0] n4;
  assign result = n4; //(module output)
  assign n1 = {32'b0, mul1};  // uext
  assign n2 = {32'b0, mul2};  // uext
  assign n3 = n1 * n2; // umul
  assign n4 = n3[31:0];  // trunc
endmodule
`default_nettype wire
