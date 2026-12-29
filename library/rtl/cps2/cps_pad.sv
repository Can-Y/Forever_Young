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

module cps_pad(input wire [31:0] pad, output wire [9:0] joy,
               output wire start_n, coin_n);
    // USB split32 snapshot, active high -> JT active low, U D L R at bits 3:0.
    assign joy = ~{pad[10],pad[9],pad[12],pad[11],pad[1],pad[0],
                   pad[4],pad[5],pad[6],pad[7]};
    assign start_n = ~pad[3];
    assign coin_n = ~pad[2];
endmodule

