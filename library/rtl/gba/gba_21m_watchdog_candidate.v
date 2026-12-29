`timescale 1ns/1ps
// Nominal 100 MHz reference, 21.477 MHz source: bit 2 toggles every
// four source edges (~186 ns), timeout is 128 reference cycles (~1.28 us).
// Clock stoppage is detected after a bounded delay, not instantaneously.
module gba_21m_watchdog_candidate(input wire refclk,capclk,reset,clear,
 output wire healthy,fault);
 gba_clock_watchdog #(.DIV_BIT(2),.TIMEOUT(128)) monitor(
  .ref_clk(refclk),.source_clk(capclk),.reset(reset),.clear_fault(clear),.healthy(healthy),.fault(fault));
endmodule
