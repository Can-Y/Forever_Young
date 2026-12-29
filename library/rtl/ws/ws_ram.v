// SPDX-License-Identifier: GPL-2.0-only
`timescale 1ns/1ps
// Both memory ports are clocked together on AX7020. CPU forwarding and
// GPU read-first collisions agree with the K1 RAM inference template.
module wsu_ram #(parameter AW=15, DW=8) (
    input ws_step, clock_a, input [AW-1:0] address_a, input [DW-1:0] data_a,
    input wren_a, output [DW-1:0] q_a,
    input clock_b, input [AW-1:0] address_b, input [DW-1:0] data_b,
    input wren_b, output reg [DW-1:0] q_b
);
    reg [DW-1:0] mem [0:(1<<AW)-1];
    reg [DW-1:0] old_a, new_a;
    reg bypass;
`ifdef WS_YOSYS_ZERO
    // Yosys 0.9 has quadratic loop elaboration for 32768 initial writes.
    // structure.sh supplies exactly the same zero contents in one read.
    initial $readmemh("build/zeros.hex",mem,0,(1<<AW)-1);
`else
    integer i;
    initial for (i=0; i<(1<<AW); i=i+1) mem[i]=0;
`endif
    assign q_a = bypass ? new_a : old_a;
    // Host EEPROM writes are disabled at the top, so B is read only.
    always @(posedge clock_a) if (ws_step) begin
        if (wren_a) mem[address_a] <= data_a;
        old_a <= mem[address_a];
        q_b <= mem[address_b];
        new_a <= data_a;
        bypass <= wren_a;
    end
endmodule

module wsu_boot #(parameter AW=11) (
    input ws_step, clk, input [AW-1:0] address, output reg [15:0] data,
    input [AW-1:0] bios_wraddr, input [15:0] bios_wrdata, input bios_wr
);
    reg [15:0] mem [0:(1<<AW)-1];
    always @(posedge clk) if (ws_step) begin
        if (bios_wr) mem[bios_wraddr] <= bios_wrdata;
        data <= mem[address];
    end
endmodule
