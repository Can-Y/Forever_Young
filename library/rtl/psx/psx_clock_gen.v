// AX7020, 100 MHz PS FCLK. Preserve the MMCM and BUFG instance names used by XDC.
`timescale 1ns/1ps
`default_nettype none
module psx_core_mmcm(
    input wire clk_in_100, input wire reset,
    output wire clk1x, output wire clk2x, output wire clk3x, output wire locked
);
    wire clkfb_raw, clkfb_buf, c3_raw, c2_raw, c1_raw;
    MMCME2_ADV #(
        .BANDWIDTH("OPTIMIZED"), .CLKIN1_PERIOD(10.000),
        .DIVCLK_DIVIDE(9), .CLKFBOUT_MULT_F(54.875), .CLKFBOUT_PHASE(0.0),
        .CLKOUT0_DIVIDE_F(6.000), .CLKOUT1_DIVIDE(9), .CLKOUT2_DIVIDE(18),
        .CLKOUT0_DUTY_CYCLE(0.5), .CLKOUT1_DUTY_CYCLE(0.5), .CLKOUT2_DUTY_CYCLE(0.5),
        .CLKOUT0_PHASE(0.0), .CLKOUT1_PHASE(0.0), .CLKOUT2_PHASE(0.0),
        .STARTUP_WAIT("FALSE")
    ) immcm (
        .CLKIN1(clk_in_100), .CLKIN2(1'b0), .CLKINSEL(1'b1),
        .CLKFBIN(clkfb_buf), .CLKFBOUT(clkfb_raw),
        .CLKOUT0(c3_raw), .CLKOUT1(c2_raw), .CLKOUT2(c1_raw),
        .DADDR(7'b0), .DCLK(1'b0), .DEN(1'b0), .DI(16'b0), .DWE(1'b0),
        .PSCLK(1'b0), .PSEN(1'b0), .PSINCDEC(1'b0),
        .PWRDWN(1'b0), .RST(reset), .LOCKED(locked)
    );
    BUFG ibuf_fb (.I(clkfb_raw), .O(clkfb_buf));
    BUFG ibuf_c3 (.I(c3_raw), .O(clk3x));
    BUFG ibuf_c2 (.I(c2_raw), .O(clk2x));
    BUFG ibuf_c1 (.I(c1_raw), .O(clk1x));
endmodule

module psx_vid_mmcm(
    input wire clk_in_100, input wire reset,
    output wire clkvid, output wire locked
);
    wire clkfb_raw, clkfb_buf, cv_raw;
    MMCME2_ADV #(
        .BANDWIDTH("OPTIMIZED"), .CLKIN1_PERIOD(10.000),
        .DIVCLK_DIVIDE(2), .CLKFBOUT_MULT_F(23.625), .CLKFBOUT_PHASE(0.0),
        .CLKOUT0_DIVIDE_F(22.000), .CLKOUT0_DUTY_CYCLE(0.5),
        .CLKOUT0_PHASE(0.0), .STARTUP_WAIT("FALSE")
    ) immcm (
        .CLKIN1(clk_in_100), .CLKIN2(1'b0), .CLKINSEL(1'b1),
        .CLKFBIN(clkfb_buf), .CLKFBOUT(clkfb_raw), .CLKOUT0(cv_raw),
        .DADDR(7'b0), .DCLK(1'b0), .DEN(1'b0), .DI(16'b0), .DWE(1'b0),
        .PSCLK(1'b0), .PSEN(1'b0), .PSINCDEC(1'b0),
        .PWRDWN(1'b0), .RST(reset), .LOCKED(locked)
    );
    BUFG ibuf_fb (.I(clkfb_raw), .O(clkfb_buf));
    BUFG ibuf_cv (.I(cv_raw), .O(clkvid));
endmodule
`default_nettype wire
