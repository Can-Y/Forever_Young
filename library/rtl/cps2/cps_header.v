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

// The two used fields in the register descriptions in cfg/mame2mra.toml.
`ifdef CPS1
module jtcps1_header(
    input clk, header, prog_we, input [5:0] prog_addr, input [7:0] prog_data,
    output reg [1:0] joymode, output reg pang3
);
    always @(posedge clk) if (header && prog_we) begin
        if (prog_addr == 39) pang3 <= prog_data[7];
        if (prog_addr == 40) joymode <= prog_data[1:0];
    end
endmodule
`elsif CPS2
module jtcps2_header(
    input clk, header, prog_we, input [5:0] prog_addr, input [7:0] prog_data,
    output reg [1:0] joymode
);
    always @(posedge clk) if (header && prog_we && prog_addr == 40)
        joymode <= prog_data[1:0];
endmodule
`endif

