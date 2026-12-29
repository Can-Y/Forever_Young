// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_mul9s
  (input wire [8:0] mul1,
   input wire [12:0] mul2,
   output wire [21:0] result);
  wire [21:0] n1;
  wire [21:0] n2;
  wire [21:0] n3;
  assign result = n3; //(module output)
  assign n1 = {{13{mul1[8]}}, mul1}; // sext
  assign n2 = {{9{mul2[12]}}, mul2}; // sext
  assign n3 = $signed(n1) * $signed(n2); // smul
endmodule
`default_nettype wire
