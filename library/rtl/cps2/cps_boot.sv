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

// Replay only the control bytes from a verified, immutable MRA index-0 image.
// DDR payload remains in place. All offsets below are relative to byte 64.
module cps_boot #(parameter QSOUND=0, CPS2_GFX=0)(
    input wire clk, reset, enable,
    input wire [31:0] size, input wire hit, input wire [7:0] value,
    output wire req, output wire [25:0] offset,
    output wire header, wr, prom_we,
    output reg [12:0] index,
    output reg [25:0] sound, samples, gfx, gfx_end,
    output wire running, output reg fault
);
    localparam HEAD=0, CHECK=1, FW=2, WAIT_END=3, RUN=4;
    reg [2:0] state;
    reg [2:0] gap;
    reg [63:0] table_bytes;
    wire [25:0] s0={table_bytes[15:0],10'b0};
    wire [25:0] s1={table_bytes[31:16],10'b0};
    wire [25:0] s2={table_bytes[47:32],10'b0};
    wire [25:0] s3=QSOUND ? {table_bytes[63:48],10'b0} : size-64;
    assign header = state==HEAD;
    assign req = enable && !fault && (header || state==FW) && gap==0;
    assign offset = header ? index : gfx_end+26'd64+index;
    assign wr = req && hit && header;
    assign prom_we = req && hit && !header;
    assign running = enable && !fault && state==RUN;

    always @(posedge clk) begin
        if (reset || !enable) begin
            state <= HEAD;
            index <= 0;
            gap <= 4;
            fault <= 0;
        end else if (!fault) begin
            if (gap!=0) gap <= gap-1'b1;
            case (state)
                HEAD, FW: if (req && hit) begin
                    gap <= 4;
                    if (header && index<8) table_bytes[index[2:0]*8+:8] <= value;
                    if (header ? index==63 : index==8191) begin
                        index <= 0;
                        state <= header ? CHECK : WAIT_END;
                    end else index <= index+1'b1;
                end
                CHECK: begin
                    if (size>67108864 || size<72 || size[2:0]!=0 ||
                        s0==0 || s0>4194304 || s1<=s0 || s1-s0>524288 ||
                        s2<=s1 || s2-s1>(QSOUND ? 8388608 : 262144) ||
                        s3<=s2 || s3-s2>(CPS2_GFX ? 33554432 : 8388608) ||
                        (QSOUND ? size!=s3+8256 : table_bytes[63:48]!=16'hffff))
                        fault <= 1;
                    else begin
                        sound <= s0;
                        samples <= s1;
                        gfx <= s2;
                        gfx_end <= s3;
                        state <= QSOUND ? FW : WAIT_END;
                    end
                end
                WAIT_END: if (gap==0) state <= RUN;
                RUN: state <= RUN;
                default: fault <= 1;
            endcase
        end
    end
endmodule

