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

// clk48 is a phase-related divide by two of clk96, supplied by the shell.
module cps_clocks(
    input wire clk96, clk48, reset,
    output wire ce, ce2, cen8, cen_fm, cen_fm2, cen_oki
);
    reg [3:0] pixel;
    reg [5:0] slow;
    reg [25:0] phase;
    reg half;
    assign ce = pixel==11;
    assign ce2 = pixel==5 || ce;
    assign cen8 = (slow % 6)==5;
    assign cen_oki = slow==47;
    assign cen_fm = phase>=26'd44420455;
    assign cen_fm2 = cen_fm && half;
    always @(posedge clk96) pixel <= reset || ce ? 0 : pixel+1'b1;
    always @(posedge clk48) begin
        if (reset) begin
            slow<=0; phase<=0; half<=0;
        end else begin
            slow<=cen_oki ? 0 : slow+1'b1;
            phase<=cen_fm ? phase-26'd44420455 : phase+26'd3579545;
            if (cen_fm) half<=~half;
        end
    end
endmodule

