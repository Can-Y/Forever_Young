`timescale 1ns/1ps
// Bounded missing-clock indicator only. An independently observed PLL lock,
// reset lifetime, watchdog latency and both clock domains still need proof.
module snes_capture_clock_watchdog_bd #(parameter integer SHARED_SRC_RESET=0)(
 input wire reset_async,source_clk,monitor_clk,pll_locked,
 (* X_INTERFACE_IGNORE="true" *) input wire source_reset_shared,
 output wire healthy,fault
);
snes_fast_clock_watchdog #(.DIV_BITS(4),.TIMEOUT_CYCLES(256),.SHARED_SRC_RESET(SHARED_SRC_RESET)) watch(
 .reset_async(reset_async),.source_clk(source_clk),.monitor_clk(monitor_clk),
 .pll_locked(pll_locked),.source_reset_shared(source_reset_shared),.healthy(healthy),.fault(fault));
endmodule
