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
 * Date: 27-10-2017 */

module jtframe_sh #(parameter W=5, L=24 )(
    // do not change port order
    input          clk,
    input          clk_en,
    input  [W-1:0] din,
    output [W-1:0] drop
);

reg [L-1:0] bits[W-1:0];

// This makes the argument L=1 valid:
localparam WM = L>1 ? L-2 : 0;

// The tool Verilator is troubled when L==1
/* verilator lint_off WIDTH */
generate
    genvar i;
    for (i=0; i < W; i=i+1) begin: bit_shifter
        always @(posedge clk) if(clk_en) begin
                bits[i]    <= bits[i]<<1;
                bits[i][0] <= din[i];
            end
        assign drop[i] = bits[i][L-1];
    end
endgenerate
/* verilator lint_on WIDTH */

endmodule

