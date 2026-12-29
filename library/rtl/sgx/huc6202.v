// SPDX-License-Identifier: GPL-2.0-or-later
// HuC6202, Copyright (C) 2018 Sorgelig. TV24 Verilog-2001 port.
// Original TurboGrafx16_MiSTer 604c8c7. See NOTICE.md.
`default_nettype none
module huc6202 (
    input wire CLK, CLKEN, RESET_N,
    input wire [2:0] A,
    input wire WR_N,
    input wire [7:0] DI,
    output reg [7:0] DO,
    input wire HS_F,
    input wire [8:0] VDC0_IN, VDC1_IN,
    output reg [8:0] VDC_OUT,
    input wire SGX,  // compatibility pin. Bypass is at the system mux.
    output reg VDCNUM
);
    reg [7:0] pri0, pri1;
    reg [9:0] win1, win2, x;
    wire past1 = (win1 <= 10'd64) || (x >= win1);
    wire past2 = (win2 <= 10'd64) || (x >= win2);
    wire [7:0] pair = past2 ? pri1 : pri0;
    wire [3:0] rule = past1 ? pair[7:4] : pair[3:0];
    wire sprite_over_bg = rule[3:2] == 2'b01 && VDC1_IN[8] && !VDC0_IN[8];
    wire bg_over_sprite = rule[3:2] == 2'b10 && !VDC1_IN[8] && VDC0_IN[8];
    wire take1 = !(|VDC0_IN[3:0]) ||
                 ((|VDC1_IN[3:0]) && (sprite_over_bg || bg_over_sprite));

    // Registered pixel, computed with the pre-increment count. Horizontal
    // sync restarts the count only at a dot enable, independent of CPU reset.
    always @(posedge CLK) begin
        if (CLKEN) begin
            x <= HS_F ? 10'd0 : x + 10'd1;
            case (rule[1:0])
                2'b00: VDC_OUT <= 9'd0;
                2'b01: VDC_OUT <= VDC0_IN;
                2'b10: VDC_OUT <= VDC1_IN;
                default: VDC_OUT <= take1 ? VDC1_IN : VDC0_IN;
            endcase
        end
    end

    always @(posedge CLK) begin
        if (!RESET_N) begin
            pri0 <= 8'h11;
            pri1 <= 8'h11;
            win1 <= 10'd0;
            win2 <= 10'd0;
            VDCNUM <= 1'b0;
            DO <= 8'hff;
        end else begin
            if (!WR_N) begin
                case (A)
                    0: pri0 <= DI;
                    1: pri1 <= DI;
                    2: win1[7:0] <= DI;
                    3: win1[9:8] <= DI[1:0];
                    4: win2[7:0] <= DI;
                    5: win2[9:8] <= DI[1:0];
                    6: VDCNUM <= DI[0];
                    default: ;
                endcase
            end
            case (A)
                0: DO <= pri0;
                1: DO <= pri1;
                2: DO <= win1[7:0];
                3: DO <= {6'd0,win1[9:8]};
                4: DO <= win2[7:0];
                5: DO <= {6'd0,win2[9:8]};
                default: DO <= 8'd0;
            endcase
        end
    end
endmodule
`default_nettype wire
