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

// CPS_VRAM keeps the three video banks inside JT. Work RAM is 64 KiB.
// CPS2 adds a separate 16 KiB object store read by the frame scanner.
module cps_ram #(parameter OBJECTS=0)(
    input wire clk, reset, cs, we, input wire [20:1] addr,
    input wire [1:0] dsn, input wire [15:0] din,
    output reg [15:0] dout, output reg ok,
    input wire ocs, input wire [12:0] oaddr, output reg [15:0] odata,
    output reg ook, output reg clearing
);
    reg [15:0] work[0:32767], obj[0:8191];
    reg [14:0] count;
    wire [14:0] a = clearing ? count : addr[15:1];
    wire [1:0] mask = clearing ? 2'b11 : ({2{cs && we}} & ~dsn);
    wire [15:0] d = clearing ? 16'd0 : din;
    wire is_work = addr[19];
    reg [15:0] wout, oout;
    reg work_sel;
    always @* dout = work_sel ? wout : oout;
    always @(posedge clk) begin
        if (reset) begin
            count <= 0;
            clearing <= 1;
        end else if (clearing) begin
            count <= count+1'b1;
            if (&count) clearing <= 0;
        end
        ok <= !reset && !clearing && cs;
        ook <= !reset && !clearing && ocs;
        work_sel <= is_work;
        wout <= work[a];
        if (OBJECTS) begin
            odata <= obj[oaddr];
            oout <= obj[a[12:0]];
        end else begin
            // No object RAM socket on CPS1 or CPS1.5.
            odata <= 16'hffff;
            oout <= 16'hffff;
        end
        for (integer k=0;k<2;k=k+1) begin
            if (mask[k] && (clearing || is_work)) work[a][k*8+:8] <= d[k*8+:8];
            if (OBJECTS && mask[k] && (clearing || !is_work)) obj[a[12:0]][k*8+:8] <= d[k*8+:8];
        end
    end
endmodule

