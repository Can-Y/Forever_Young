`timescale 1ns/1ps
module snes_capture_inhibit_v2(input wire req,fault,boot_reset,output wire allowed);
 assign allowed=req && !fault && !boot_reset;
endmodule
