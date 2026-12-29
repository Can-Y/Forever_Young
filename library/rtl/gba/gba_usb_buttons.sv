`timescale 1ns/1ps
// Input ABI: legacy A/B/select/start/directions/OK [8:0], USB L/R [10:9].
// Inputs must already be synchronized to clk by the static controller logic.
module gba_usb_buttons #(parameter integer DEBOUNCE_CYCLES=2000000,SHORT_MAX_CYCLES=100000000)(
 input wire clk,reset,input wire [10:0] buttons,input wire return_ack,
 output wire return_pending,output wire [15:0] buttons_p1,buttons_p2
);
 wire [15:0] base;
 gba_joystick_combo #(.DEBOUNCE_CYCLES(DEBOUNCE_CYCLES),.SHORT_MAX_CYCLES(SHORT_MAX_CYCLES)) legacy(
  .clk(clk),.reset(reset),.joystick(buttons[8:0]),.return_ack(return_ack),
  .return_pending(return_pending),.buttons_p1(base),.buttons_p2(buttons_p2));
 assign buttons_p1=base | {4'b0,buttons[10],buttons[9],10'b0};
endmodule
