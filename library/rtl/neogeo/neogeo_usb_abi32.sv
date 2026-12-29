`timescale 1ns/1ps
// ABI32 candidate: 32 button bits and an independent 8-bit control word.
// Logical low bits preserve the existing Neo Geo experimental mapping.
// Control[7:4]=2, [2]=valid, [1]=FULL, [0]=heartbeat.
// Inputs must be stable in clk domain; surrounding integration owns CDC.
module neogeo_usb_abi32 #(
 parameter integer TIMEOUT_CYCLES=50000000
)(
 input wire clk,reset,
 input wire [31:0] buttons,
 input wire [7:0] control,
 output wire [15:0] joystick
);
 wire valid=(control[7:4]==4'd2) && control[2];
 wire [15:0] decoded;
 neogeo_usb_buttons #(.TIMEOUT_CYCLES(TIMEOUT_CYCLES)) decode(
  .clk(clk),.reset(reset || !valid),
  .buttons({control[0],buttons[10:0]}),.joystick(decoded));
 assign joystick=valid ? decoded : 16'd0;
endmodule
