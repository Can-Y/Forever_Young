// SPDX-License-Identifier: GPL-3.0-or-later
// Verilog-2001 port of MiSTer NES rtl/bus_savestates, eReg_SavestateV.
// Chained modules OR their read data. CPU state is read live from Din;
// restoration data written over the bus is held separately in Dout.
module eReg_SavestateV #(
    parameter [9:0] Adr = 10'd0,
    parameter [63:0] def = 64'd0
) (
    input  wire        clk,
    input  wire [63:0] BUS_Din,
    input  wire [9:0]  BUS_Adr,
    input  wire        BUS_wren,
    input  wire        BUS_rst,
    output wire [63:0] BUS_Dout,
    input  wire [63:0] Din,
    output reg  [63:0] Dout
);
    wire selected = BUS_Adr == Adr;
    assign BUS_Dout = selected ? Din : 64'd0;
    initial Dout = def;
    always @(posedge clk) begin
        if (BUS_rst)
            Dout <= def;
        else if (selected && BUS_wren)
            Dout <= BUS_Din;
    end
endmodule
