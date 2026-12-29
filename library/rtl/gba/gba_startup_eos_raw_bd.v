`timescale 1ns/1ps
// Expose the primitive directly for separate reset synchronization.  The
// guarded configured signal remains available to the policy controller.
module gba_startup_eos_raw_bd(input wire clk,reset,output wire configured,output wire eos_raw);
 STARTUPE2 startup(.CFGCLK(),.CFGMCLK(),.EOS(eos_raw),.PREQ(),.CLK(1'b0),.GSR(1'b0),.GTS(1'b0),.KEYCLEARB(1'b1),.PACK(1'b0),.USRCCLKO(1'b0),.USRCCLKTS(1'b1),.USRDONEO(1'b1),.USRDONETS(1'b1));
 gba_eos_guard guard(.clk(clk),.reset(reset),.eos(eos_raw),.configured(configured));
endmodule
