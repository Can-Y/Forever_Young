`timescale 1ns/1ps
// Cold boot gate only. Later failed restore deasserts initialized but must not
// reset a paused live core; the transaction controller must prohibit RUN until
// initialization recovers. Full reset/reconfiguration requires external drain.
module snes_save_boot_guard(input wire clk,reset,input wire bs_initialized,output reg core_booted);
 always @(posedge clk)if(reset)core_booted<=0;else if(bs_initialized)core_booted<=1;
endmodule
