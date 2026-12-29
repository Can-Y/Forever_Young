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

// One outstanding 64-bit AXI read. Each client retains its last line.
// Requests are levels. A changed address can never consume a stale response.
module cps_reader #(parameter N=8)(
    input wire clk, reset, enable,
    input wire [31:0] base, size,
    input wire [N-1:0] req,
    input wire [N*26-1:0] offset,
    output wire [N-1:0] hit,
    output wire [N*32-1:0] data,
    output reg [31:0] araddr, output reg arvalid, input wire arready,
    input wire [63:0] rdata, input wire [1:0] rresp,
    input wire rlast, rvalid, output reg rready,
    output reg fault, output wire idle
);
    localparam W=$clog2(N);
    reg [N-1:0] valid;
    reg [22:0] tag[0:N-1];
    reg [63:0] line[0:N-1];
    reg [W-1:0] owner, turn, pick;
    // Snapshot misses independently before arbitration. The original
    // address and tag travel together even if the client changes address.
    reg [N-1:0] pending;
    reg [25:0] request_addr[0:N-1];
    reg issuing;
    reg [25:0] chosen;
    wire [N-1:0] misses = req & ~hit;
    reg found;
    integer i;
    wire [25:0] addr[0:N-1];
    assign idle = !(|pending) && !issuing && !arvalid && !rready;
    for (genvar k=0; k<N; k=k+1) begin : client
        assign addr[k] = offset[26*k+:26];
        assign hit[k] = enable && !fault && req[k] && valid[k] && tag[k]==addr[k][25:3];
        wire [63:0] cached = line[k];
        assign data[32*k+:32] = cached >> {addr[k][2:0],3'b0};
    end

    // N is a power of two. Round robin bounds starvation by other ports.
    always @* begin
        pick = turn;
        found = 0;
        for (i=N-1; i>=0; i=i-1)
            if (pending[(turn+i)%N]) begin
                found = 1;
                pick = turn+i;
            end
    end

    always @(posedge clk) begin
        if (reset) begin
            araddr <= 0;
            arvalid <= 0;
            rready <= 0;
            valid <= 0;
            fault <= 0;
            turn <= 0;
            pending <= 0;
            issuing <= 0;
        end else begin
            if (!enable) valid <= 0;
            if (enable && !fault && idle) begin
                pending <= misses;
                for (integer j=0;j<N;j=j+1)
                    request_addr[j] <= addr[j];
            end
            if (found) begin
                pending <= 0;
                chosen <= request_addr[pick];
                owner <= pick;
                issuing <= 1;
            end
            if (issuing) begin
                issuing <= 0;
                if (base[2:0]!=0 || size[2:0]!=0 || chosen >= size ||
                    {1'b0,base}+size > 33'h100000000) fault <= 1;
                else begin
                    araddr <= base + {chosen[25:3],3'b000};
                    arvalid <= 1;
                    tag[owner] <= chosen[25:3];
                    valid[owner] <= 0;
                    turn <= owner+1'b1;
                end
            end
            if (arvalid && arready) begin
                arvalid <= 0;
                rready <= 1;
            end
            if (rvalid && rready) begin
                if (rlast) rready <= 0;
                if (rresp!=0 || !rlast) fault <= 1;
                else if (enable && !fault) begin
                    valid[owner] <= 1;
                    line[owner] <= rdata;
                end
            end
        end
    end
endmodule


