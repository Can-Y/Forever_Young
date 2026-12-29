// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
// Six instances shared by the polygon and line engines. One trial per
// clock, including the leading zero bit. Done follows the final trial.
module psx_divider(input wire clk, input wire start, output reg done, output reg busy,
    input wire signed [44:0] dividend, input wire signed [24:0] divisor,
    output reg signed [44:0] quotient, output reg signed [24:0] remainder);
    reg [44:0] numerator, q;
    reg [25:0] denominator, acc;
    reg [5:0] pos;
    reg neg_q, neg_r, pending;
    wire [25:0] diff = acc - denominator;
    wire [25:0] next_acc = diff[25] ? acc : diff;
    initial begin
        busy=0; done=0; pending=0; q=0; neg_q=0; neg_r=0;
        pos=0; acc=0; numerator=0; denominator=0;
    end
    always @(posedge clk) begin
        pending <= 0;
        done <= pending;
        quotient <= neg_q ? -q : q;
        remainder <= neg_r ? -acc[25:1] : acc[25:1];
        if (start) begin
            busy <= 1;
            neg_q <= dividend[44] ^ divisor[24];
            neg_r <= dividend[44];
            numerator <= dividend[44] ? -dividend : dividend;
            denominator <= {1'b0, divisor[24] ? -divisor : divisor};
            pos <= 45;
            acc <= 0;
        end else if (busy) begin
            acc <= {next_acc[24:0],numerator[44]};
            numerator <= {numerator[43:0],1'b0};
            // The slope product samples the partial quotient before done.
            if (pos < 45) q[pos] <= ~diff[25];
            if (pos == 0) begin
                pending <= 1;
                busy <= 0;
            end else pos <= pos-1'b1;
        end
    end
endmodule
`default_nettype wire
