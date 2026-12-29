// Both physical pad and USB GPIO run in the control clock domain.
module snes_usb32_merge #(parameter integer TIMEOUT_CYCLES=50000000)(
 input wire clk, reset,
 input wire [31:0] buttons32,
 input wire [7:0] control,
 input wire [15:0] physical_p1,physical_p2,
 output wire [15:0] buttons_p1,buttons_p2,
 output wire usb_alive
);
 wire [31:0] guarded;
 wire [15:0] usb_p1,usb_p2;
 snes_abi32_guard #(.TIMEOUT_CYCLES(TIMEOUT_CYCLES)) guard(
  .clk(clk),.reset(reset),.buttons(buttons32),.control(control),
  .guarded(guarded),.alive(usb_alive));
 snes_abi32_buttons map(.buttons(guarded),.buttons_p1(usb_p1),.buttons_p2(usb_p2));
 assign buttons_p1=physical_p1|usb_p1;
 assign buttons_p2=physical_p2|usb_p2;
endmodule
