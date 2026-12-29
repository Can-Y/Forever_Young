`timescale 1ns/1ps
// 256 KiB BSRAM placed in two 128 KiB windows of the existing WRAM bridge.
// Address and base must stay unchanged until the bridge accepts the request;
// external arbitration is required before sharing it with actual WRAM.
module snes_bsram_bridge_bank #(parameter [31:0] BSRAM_BASE=32'h12000000)(
 input wire [17:0] bsram_addr,output wire [31:0] bridge_base,output wire [16:0] bridge_addr
);
 assign bridge_base=BSRAM_BASE + (bsram_addr[17] ? 32'h00020000 : 32'h00000000);
 assign bridge_addr=bsram_addr[16:0];
endmodule
