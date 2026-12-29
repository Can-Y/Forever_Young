`timescale 1ns/1ps
// 100 MHz input -> 33.554502 MHz nominal (2.1 ppm from 33.554432 MHz).
// Do not use LOCKED to directly reset any unretired AXI transaction. A PS-clock
// sticky lock supervisor and drained recovery are mandatory in the board design.
module gb_clock_mmcm(
 (* X_INTERFACE_PARAMETER="FREQ_HZ 100000000" *) input wire ref_clk,
 (* X_INTERFACE_PARAMETER="FREQ_HZ 33554502" *) output wire core_clk,
 (* X_INTERFACE_IGNORE="true" *) output wire locked);
 wire fb_raw,fb,clk_raw;
 MMCME2_BASE #(.CLKIN1_PERIOD(10.0),.DIVCLK_DIVIDE(5),.CLKFBOUT_MULT_F(44.25),
  .CLKOUT0_DIVIDE_F(26.375),.STARTUP_WAIT("FALSE")) mmcm(
  .CLKIN1(ref_clk),.CLKFBIN(fb),.CLKFBOUT(fb_raw),.CLKOUT0(clk_raw),.LOCKED(locked),
  .PWRDWN(1'b0),.RST(1'b0),.CLKFBOUTB(),.CLKOUT0B(),.CLKOUT1(),.CLKOUT1B(),
  .CLKOUT2(),.CLKOUT2B(),.CLKOUT3(),.CLKOUT3B(),.CLKOUT4(),.CLKOUT5(),.CLKOUT6());
 BUFG fbbuf(.I(fb_raw),.O(fb));BUFG outbuf(.I(clk_raw),.O(core_clk));
endmodule
