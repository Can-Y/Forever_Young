`ifndef CPS2
`define CPS2 
`endif
`ifndef JTFRAME_MCLK
`define JTFRAME_MCLK 96000000
`endif
`ifndef JTFRAME_MEMGEN
`define JTFRAME_MEMGEN 
`endif
`ifndef JTFRAME_CLK48
`define JTFRAME_CLK48 
`endif
`ifndef JTFRAME_SDRAM96
`define JTFRAME_SDRAM96 
`endif
`ifndef JTFRAME_PXLCLK
`define JTFRAME_PXLCLK 8
`endif
`ifndef JTFRAME_COLORW
`define JTFRAME_COLORW 8
`endif
`ifndef JTFRAME_BUTTONS
`define JTFRAME_BUTTONS 6
`endif
`ifndef CPS_VRAM
`define CPS_VRAM 
`endif
`ifndef JTFRAME_VZ80
`define JTFRAME_VZ80 
`endif
`ifndef CPS1_NOOBJ
`define CPS1_NOOBJ 
`endif
`ifndef CPS_SCANWAIT
`define CPS_SCANWAIT 
`endif
`ifndef CPS15_TV11
`define CPS15_TV11 
`endif

/* SPDX-FileCopyrightText: 2026 Jose Tejada Gomez
 * SPDX-License-Identifier: GPL-3.0-or-later
 * Date: 11-12-2026 */

module jtframe_dualwr_ram16 #(parameter AW=10,
    SIMFILE="",
    SIMHEXFILE_LO="", SIMHEXFILE_HI="",
    ENDIAN=0
)(
    input         clk0,
    input  [15:0] data0,
    input  [AW:1] addr0,
    input  [ 1:0] we0,
    input         clk1,
    input  [15:0] data1,
    input  [AW:1] addr1,
    input  [ 1:0] we1,
    output [15:0] q1
);

jtframe_dual_ram16 #(
    .AW             ( AW            ),
    .SIMFILE        ( SIMFILE       ),
    .SIMHEXFILE_LO  ( SIMHEXFILE_LO ),
    .SIMHEXFILE_HI  ( SIMHEXFILE_HI ),
    .ENDIAN         ( ENDIAN        )
) u_ram(
    .clk0           ( clk0          ),
    .data0          ( data0         ),
    .addr0          ( addr0         ),
    .we0            ( we0           ),
    .q0             (               ),
    .clk1           ( clk1          ),
    .data1          ( data1         ),
    .addr1          ( addr1         ),
    .we1            ( we1           ),
    .q1             ( q1            )
);

endmodule

