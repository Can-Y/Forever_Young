`timescale 1ns/1ps
module snes_reset_not(input wire reset_in,output wire ready);
 assign ready=~reset_in;
endmodule
