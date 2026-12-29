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
// PS has already restored the mutable DDR cart. Stream the BIOS into BRAM.
module ngp_boot(
    input wire clk, reset, start,
    input wire [31:0] cart_bytes, bios_bytes,
    input wire color,
    output reg [3:0] dev_type,
    output reg color_mode,
    output reg running, fault,
    output reg req,
    output wire [15:0] offset,
    input wire done, error,
    input wire [63:0] rdata,
    input wire [15:1] rom_addr,
    output wire [15:0] rom_data
);
    reg [63:0] bios [0:8191];
    reg [12:0] index;
    reg [63:0] line;
    reg [1:0] lane;
    assign offset = {index,3'd0};
    assign rom_data = line[lane*16+:16];

    always @(posedge clk) begin
        if (req && done && !error) bios[index] <= rdata;
        line <= bios[rom_addr[15:3]];
        lane <= rom_addr[2:1];
    end
    always @(posedge clk) begin
        if (reset) begin
            index <= 0;
            running <= 0;
            req <= 0;
            fault <= 0;
            dev_type <= 0;
            color_mode <= 0;
        end else if (req) begin
            if (done) begin
                if (error) begin
                    fault <= 1;
                    req <= 0;
                end else if (&index) begin
                    running <= 1;
                    req <= 0;
                end else index <= index + 1'b1;
            end
        end else if (start && !fault && !running) begin
            color_mode <= color;
            if (bios_bytes!=65536) fault <= 1;
            else case (cart_bytes)
                524288:  begin dev_type <= 1; req <= 1; end
                1048576: begin dev_type <= 2; req <= 1; end
                2097152: begin dev_type <= 4; req <= 1; end
                4194304: begin dev_type <= 8; req <= 1; end
                default: fault <= 1;
            endcase
        end
    end
endmodule
