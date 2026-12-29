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

// Read-through cache for an immutable DDR image. The client already holds
// its own most recent word. This second level retains 8192 aligned words
// across successive tiles / frames. A new session scrubs the valid bits.
module cps_cache(
    input wire clk, reset, enable,
    input wire [31:0] s_addr, input wire s_valid, output wire s_ready,
    output wire [63:0] s_data, output wire [1:0] s_resp,
    output wire s_last, s_rvalid, input wire s_rready,
    output reg [31:0] araddr, output wire arvalid, input wire arready,
    input wire [63:0] rdata, input wire [1:0] rresp,
    input wire rlast, rvalid, output wire rready
);
    localparam IDLE=0, PIPE=1, CHECK=2, HIT=3, ISSUE=4, RETURN_DATA=5;
    reg [2:0] state;
    reg [13:0] scrub;
    reg [12:0] slot;
    reg [80:0] q, entry;
    reg [63:0] saved;
    (* ram_style="block" *) reg [80:0] lines[0:8191];
    wire [12:0] index = s_addr[15:3] ^ s_addr[28:16];
    wire clearing = !scrub[13];
    wire fill = enable && !clearing && state==RETURN_DATA && rvalid &&
                s_rready && rlast && rresp==0;
    always @(posedge clk) begin
        if (fill || clearing)
            lines[clearing ? scrub[12:0] : slot] <= clearing ? 81'b0 : {1'b1,araddr[31:16],rdata};
        q <= lines[index];
        entry <= q;
    end
    assign s_ready = state==IDLE && (!clearing || !enable);
    assign arvalid = state==ISSUE;
    assign rready = state==RETURN_DATA && s_rready;
    assign s_data = state==HIT ? saved : rdata;
    assign s_resp = state==HIT ? 2'b00 : rresp;
    assign s_last = state==HIT || rlast;
    assign s_rvalid = state==HIT || (state==RETURN_DATA && rvalid);
    always @(posedge clk) begin
        if(reset || !enable) scrub<=0;
        else if(clearing) scrub<=scrub+1'b1;
        if(reset) begin
            state<=IDLE;
            araddr<=0;
        end else case(state)
            IDLE: if(s_valid && s_ready) begin
                araddr<=s_addr;
                slot<=index;
                state<=enable ? PIPE : ISSUE;
            end
            PIPE: state<=CHECK;
            CHECK: begin
                saved<=entry[63:0];
                state<=entry[80] && entry[79:64]==araddr[31:16] ? HIT : ISSUE;
            end
            HIT: if(s_rready) state<=IDLE;
            ISSUE: if(arready) state<=RETURN_DATA;
            RETURN_DATA: if(rvalid && s_rready && rlast) state<=IDLE;
            default: state<=IDLE;
        endcase
    end
endmodule

