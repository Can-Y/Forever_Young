`ifndef TV80S
`define TV80S
`endif
`ifndef COLMIX
`define COLMIX jtngpc_colmix
`endif
`ifndef NGPC
`define NGPC
`endif
// SPDX-License-Identifier: GPL-3.0-or-later
// Single-beat AXI client. Descriptor is stable from start through drain.
// Tie AxLEN=0, AxSIZE=3, AxBURST=INCR, WLAST=1, IDs=0 at the board boundary.
module ngp_axi(
    input wire clk, reset,
    input wire [31:0] base, span, cart_bytes,
    input wire valid, firmware,
    input wire [21:0] offset,
    input wire [63:0] wdata,
    input wire [7:0] wstrb,
    output reg done, error,
    output reg [63:0] rdata,
    output reg [31:0] araddr, awaddr,
    output reg arvalid, awvalid, wvalid,
    input wire arready, awready, wready,
    output reg [63:0] m_wdata,
    output reg [7:0] m_wstrb,
    input wire [63:0] m_rdata,
    input wire [1:0] rresp, bresp,
    input wire rlast, rvalid, bvalid,
    output reg rready, bready
);
    wire [32:0] limit = {1'b0,base}+span;
    wire [31:0] address = base + (firmware ? 32'd0 : 32'h10000) + offset;
    wire invalid = (|base[2:0]) || (|offset[2:0]) || limit>33'h100000000 ||
        (33'h10000+cart_bytes > span) || (|cart_bytes[2:0]) ||
        (firmware ? ((|wstrb) || offset>=65536) : offset>=cart_bytes);
    wire busy = arvalid || awvalid || wvalid || rready || bready;
    always @(posedge clk) begin
        if (reset) begin
            arvalid <= 0;
            awvalid <= 0;
            wvalid <= 0;
            rready <= 0;
            bready <= 0;
            done <= 0;
            error <= 0;
        end else begin
            done <= 0;
            if (!busy && !done && valid) begin
                error <= invalid;
                if (invalid) done <= 1;
                else if (|wstrb) begin
                    awvalid <= 1;
                    wvalid <= 1;
                    awaddr <= address;
                    m_wdata <= wdata;
                    m_wstrb <= wstrb;
                end else begin
                    arvalid <= 1;
                    araddr <= address;
                end
            end
            if (arvalid && arready) begin
                arvalid <= 0;
                rready <= 1;
            end
            if (rready && rvalid) begin
                if (rresp!=0 || !rlast) error <= 1;
                if (rlast) begin
                    rready <= 0;
                    done <= 1;
                    rdata <= m_rdata;
                end
            end
            if (awvalid && awready) awvalid <= 0;
            if (wvalid && wready) wvalid <= 0;
            if ((awvalid || wvalid) && (!awvalid || awready) && (!wvalid || wready))
                bready <= 1;
            if (bready && bvalid) begin
                bready <= 0;
                error <= bresp!=0;
                done <= 1;
            end
        end
    end
endmodule
