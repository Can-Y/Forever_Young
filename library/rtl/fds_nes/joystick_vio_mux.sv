`timescale 1ns/1ps
// All inputs and the output belong to the PS GPIO / joystick clock domain.
// Debug override is exclusive, so physical inputs cannot disturb scripted tests.
// VIO must be configured with zero initial enable and button values.
module joystick_vio_mux(
 input wire reset,
 input wire [8:0] physical,
 input wire vio_enable,
 input wire [8:0] vio_buttons,
 output wire [8:0] selected
);
 assign selected = (!reset && vio_enable) ? vio_buttons : physical;
endmodule
