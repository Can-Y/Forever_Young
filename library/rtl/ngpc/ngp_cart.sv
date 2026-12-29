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
// JTNGP CPU side -> one in-order, 64-bit, byte-strobed DDR client.
// All offsets are relative to the mutable cart copy, never to the BIOS.
module ngp_cart(
    input wire clk, reset,
    input wire [3:0] dev_type,
    input wire [20:1] cpu_addr,
    input wire [1:0] cpu_cs, cpu_we,
    input wire [15:0] cpu_dout,
    output wire [15:0] data0, data1,
    output wire [1:0] ready,
    output reg valid,
    output reg [21:0] offset,
    output reg [63:0] wdata,
    output reg [7:0] wstrb,
    input wire done, error,
    input wire [63:0] rdata,
    output reg fault,
    output reg [63:0] dirty,
    input wire saved,
    output wire idle
);
    wire [1:0] req, wr, rdy;
    wire [20:1] addr [0:1];
    wire [15:0] din [0:1], dout [0:1];
    wire [1:0] dsn [0:1];
    reg [15:0] result [0:1];
    reg [1:0] lane;
    reg turn;
    wire pick = req[0] && req[1] ? turn : req[1];
    wire success = valid && done && !error;
    wire [15:0] reply = rdata[lane*16+:16];
    wire dual = dev_type[3];
    assign data0 = dout[0];
    assign data1 = dual ? dout[1] : 16'd0;
    assign ready = rdy & {2{!fault}};
    assign idle = !fault && !valid && !(|req) && (&rdy) && !(|cpu_cs);

    for (genvar chip=0; chip<2; chip=chip+1) begin : chips
        localparam integer i = chip;
        wire ack = success && offset[21]==i[0];
        jtngp_flash flash(
            .clk(clk), .rst(reset), .dev_type(dev_type),
            .cpu_cs(cpu_cs[i] && (i==0 || dual)), .cpu_addr(cpu_addr),
            .cpu_we(cpu_we), .cpu_dout(cpu_dout), .cpu_din(dout[i]),
            .rdy(rdy[i]), .cpu_ok(),
            .cart_addr(addr[i]), .cart_cs(req[i]), .cart_we(wr[i]),
            .cart_dsn(dsn[i]), .cart_din(din[i]), .cart_ok(ack),
            .cart_data(ack ? reply : result[i]),
            .cart(reset), .sav_addr(16'd0), .sav_dout(16'd0), .sav_wr(2'd0),
            .sav_ack(1'b0), .sav_din(), .sav_done(), .sav_wait(), .sav_change(),
            .gs_data(16'd0), .gs_ok(1'b0), .gs_din(), .gs_addr(),
            .gs_dsn(), .gs_we(), .gs_cs()
        );
    end

    always @(posedge clk) begin
        if (reset) begin
            valid <= 0;
            fault <= 0;
            dirty <= 0;
            turn <= 0;
            offset <= 0;
            wstrb <= 0;
            lane <= 0;
            result[0] <= 0;
            result[1] <= 0;
        end else if (!fault) begin
            if (saved && idle) dirty <= 0;
            if (valid) begin
                if (done) begin
                    valid <= 0;
                    if (error) fault <= 1;
                    else if (|wstrb) dirty[offset[21:16]] <= 1;
                    else result[offset[21]] <= reply;
                end
            end else if (|req) begin
                valid <= 1;
                turn <= !pick;
                offset <= {pick,addr[pick][20:3],3'b000};
                lane <= addr[pick][2:1];
                wdata <= {4{din[pick]}};
                wstrb <= wr[pick] ? ({6'b0,~dsn[pick]} << {addr[pick][2:1],1'b0}) : 0;
            end
        end
    end
endmodule
