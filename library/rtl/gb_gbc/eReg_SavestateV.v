// Shared parallel 64-bit save bus. Din is live state; Dout feeds restore.
// Original eReg_Savestate record generics are expanded at each call site.
module eReg_SavestateV #(
    parameter integer index=0, Adr=0, upper=63, lower=0,
    parameter [63:0] def=0
)(
    input clk, input [63:0] BUS_Din, input [9:0] BUS_Adr,
    input BUS_wren, BUS_rst, output [63:0] BUS_Dout,
    input [upper:lower] Din, output reg [upper:lower] Dout
);
    localparam [9:0] address=Adr+index;
    wire hit=BUS_Adr==address;
    initial Dout=def[upper:lower];
    always @(posedge clk) begin
        if (BUS_rst) Dout <= def[upper:lower];
        else if (hit && BUS_wren) Dout <= BUS_Din[upper:lower];
    end
    assign BUS_Dout=hit ? ({{(63-upper+lower){1'b0}},Din} << lower) : 64'b0;
endmodule
