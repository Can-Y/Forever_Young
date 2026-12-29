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

// Two 384-pixel line buffers. Map 3 input pixels to 5 output pixels
// and double each line, with 16 black lines above and below.
module cps_axis(
    input wire clk, reset, ce, hactive, vactive, input wire [23:0] rgb,
    output reg [23:0] data, output reg valid, sof, last, input wire ready,
    output reg fault
);
    reg [23:0] line[0:767];
    reg [1:0] full;
    reg prev_v, armed, writing, emitting, pending;
    reg [8:0] x, y, src;
    reg [9:0] ox;
    reg [8:0] oy;
    reg [2:0] phase;
    wire border = oy<16 || oy>=464;
    wire take = !valid || ready;
    always @(posedge clk) begin
        if (reset) begin
            full<=0; prev_v<=0; armed<=0; writing<=0; emitting<=0; pending<=0;
            x<=0; y<=0; src<=0; phase<=0; ox<=0; oy<=0;
            fault<=0; valid<=0; sof<=0; last<=0; data<=0;
        end else begin
            if (take) valid<=0;
            if (!fault) begin
                if (ce) begin
                    prev_v<=vactive;
                    if (prev_v && !vactive) begin
                        if (armed && (y!=224 || x!=0 || pending)) fault<=1;
                        armed<=1; pending<=1; y<=0; x<=0; writing<=0;
                    end
                    if (armed && vactive) begin
                        if (pending) fault<=1;
                        if (hactive) begin
                            if (x>=384 || y>=224 || full[y[0]]) fault<=1;
                            else begin
                                line[(y[0] ? 384 : 0)+x]<=rgb;
                                x<=x+1'b1; writing<=1;
                            end
                        end else if (writing) begin
                            if (x!=384) fault<=1;
                            full[y[0]]<=1; x<=0; y<=y+1'b1; writing<=0;
                        end
                    end
                end
                if (pending && !emitting && take) begin
                    emitting<=1; pending<=0; oy<=0;
                end
                if (emitting && take && (border || full[oy[1]])) begin
                    data<=border ? 24'd0 : line[(oy[1] ? 384 : 0)+src];
                    valid<=1; sof<=ox==0 && oy==0; last<=ox==639;
                    if (ox==639) begin
                        ox<=0; phase<=0; src<=0;
                        if (!border && oy[0]) full[oy[1]]<=0;
                        if (oy==479) emitting<=0;
                        else oy<=oy+1'b1;
                    end else begin
                        ox<=ox+1'b1;
                        phase<=phase>=2 ? phase-2 : phase+3;
                        if (phase>=2) src<=src+1'b1;
                    end
                end
            end
        end
    end
endmodule

