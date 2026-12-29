// Shared fabric clock for the candidate. Keep the original 100 MHz reference
// on the independent video clock wizard.
module neo_clock48(
 (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 ref_clk CLK", X_INTERFACE_PARAMETER="FREQ_HZ 100000000" *) input wire ref_clk,
 (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 clk48 CLK", X_INTERFACE_PARAMETER="FREQ_HZ 48000000" *) output wire clk48,
 output wire locked);
 wire fb,fb_buf,raw;
 PLLE2_BASE #(.CLKIN1_PERIOD(10.0),.CLKFBOUT_MULT(12),.DIVCLK_DIVIDE(1),.CLKOUT0_DIVIDE(25))
 pll(.CLKIN1(ref_clk),.CLKFBIN(fb_buf),.CLKFBOUT(fb),.CLKOUT0(raw),.LOCKED(locked),.PWRDWN(1'b0),.RST(1'b0));
 BUFG feedback(.I(fb),.O(fb_buf));
 BUFG fabric(.I(raw),.O(clk48));
endmodule
