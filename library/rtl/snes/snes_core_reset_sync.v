`timescale 1ns/1ps
// Common async assertion, four gated-core edges before deassertion. System
// must hold the BUFGCE on during reset so those edges can occur, and must
// never assert reset against live AXI transactions outside full recovery.
module snes_core_reset_sync(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET core_reset, FREQ_HZ 21477273" *) input wire core_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire async_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire core_reset
);
 xpm_cdc_async_rst #(.DEST_SYNC_FF(4),.INIT_SYNC_FF(1),.RST_ACTIVE_HIGH(1)) reset_sync(
  .src_arst(async_reset),.dest_clk(core_clk),.dest_arst(core_reset));
endmodule
