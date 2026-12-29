`timescale 1ns/1ps
module snes_joystick_combo_bd(
 (* X_INTERFACE_PARAMETER="FREQ_HZ 100000000" *) input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire [8:0] joystick,input wire return_ack,output wire return_pending,
 output wire [15:0] buttons_p1,buttons_p2
);
 snes_joystick_combo #(.DEBOUNCE_CYCLES(2000000),.SHORT_MAX_CYCLES(100000000)) impl(
 .clk(clk),.reset(reset),.joystick(joystick),.return_ack(return_ack),.return_pending(return_pending),.buttons_p1(buttons_p1),.buttons_p2(buttons_p2));
endmodule
