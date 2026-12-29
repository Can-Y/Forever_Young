`timescale 1ns/1ps
// 100 MHz -> 42.954545 MHz and 21.477273 MHz, from the same MMCM.
// The 2:1 relationship and BUFGCE path must be checked after integration.
// Lock-loss isolation and safe, drained reset are system responsibilities.
module snes_standalone_mmcm(
 (* X_INTERFACE_PARAMETER="FREQ_HZ 100000000" *) input wire ref_clk,
 input wire reset,enable_request,
 (* X_INTERFACE_PARAMETER="FREQ_HZ 42954545" *) output wire fast_clk,
 (* X_INTERFACE_PARAMETER="FREQ_HZ 21477273" *) output wire core_clk,
 (* X_INTERFACE_IGNORE="true" *) output wire clock_locked,
 output wire core_stopped,
 (* X_INTERFACE_IGNORE="true" *) output wire clock_fault,
 (* X_INTERFACE_IGNORE="true" *) output wire fast_reset_shared
);
 wire feedback_raw,feedback,fast_raw,slow_raw,locked;
 MMCME2_BASE #(.CLKIN1_PERIOD(10.0),.DIVCLK_DIVIDE(5),.CLKFBOUT_MULT_F(47.25),
  .CLKOUT0_DIVIDE_F(22.0),.CLKOUT1_DIVIDE(44),.CLKOUT0_PHASE(0.0),.CLKOUT1_PHASE(0.0),.STARTUP_WAIT("FALSE")) mmcm(
  .CLKIN1(ref_clk),.CLKFBIN(feedback),.CLKFBOUT(feedback_raw),.CLKOUT0(fast_raw),.CLKOUT1(slow_raw),
  .LOCKED(locked),.PWRDWN(1'b0),.RST(1'b0),.CLKFBOUTB(),.CLKOUT0B(),.CLKOUT1B(),
  .CLKOUT2(),.CLKOUT2B(),.CLKOUT3(),.CLKOUT3B(),.CLKOUT4(),.CLKOUT5(),.CLKOUT6());
 BUFG feedback_buf(.I(feedback_raw),.O(feedback));
 BUFG fast_buf(.I(fast_raw),.O(fast_clk));
 assign clock_locked=locked;
 snes_standalone_clock gate(.fast_clk(fast_clk),.slow_raw(slow_raw),.reset(reset),.clock_locked(locked),
  .enable_request(enable_request),.core_clk(core_clk),.stopped(core_stopped),.clock_fault(clock_fault),.fast_reset_shared(fast_reset_shared));
endmodule
