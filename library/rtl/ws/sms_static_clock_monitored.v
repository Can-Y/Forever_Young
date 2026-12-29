// Experimental static capture clock. Lock is exposed to an always-running domain.
// Do not derive an asynchronous transaction reset from loss of LOCKED: the
// supervisor must latch a fault and require coordinated system recovery.
module sms_static_clock_monitored(input wire clk100, reset_in,
 (* X_INTERFACE_PARAMETER="FREQ_HZ 21477273" *) output wire core_clk,
 (* X_INTERFACE_IGNORE="true" *) output wire clock_locked);
 wire feedback, feedback_buf, clk_raw;
 MMCME2_BASE #(.BANDWIDTH("OPTIMIZED"), .CLKIN1_PERIOD(10.0),
  .DIVCLK_DIVIDE(2), .CLKFBOUT_MULT_F(23.625), .CLKOUT0_DIVIDE_F(55.0),
  .STARTUP_WAIT("FALSE")) mmcm(
  .CLKIN1(clk100), .RST(reset_in), .PWRDWN(1'b0), .CLKFBIN(feedback_buf),
  .CLKFBOUT(feedback), .CLKOUT0(clk_raw), .LOCKED(clock_locked),
  .CLKFBOUTB(), .CLKOUT0B(), .CLKOUT1(), .CLKOUT1B(), .CLKOUT2(),
  .CLKOUT2B(), .CLKOUT3(), .CLKOUT3B(), .CLKOUT4(), .CLKOUT5(), .CLKOUT6());
 BUFG fb_buf(.I(feedback), .O(feedback_buf));
 BUFG clk_buf(.I(clk_raw), .O(core_clk));
endmodule

