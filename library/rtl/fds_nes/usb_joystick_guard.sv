`timescale 1ns/1ps
// All ports are synchronous to the static PS/GPIO clock. Cross-domain game
// inputs still require the destination core's existing CDC. The GPIO source
// must toggle heartbeat periodically; reset or a missed deadline releases
// all software buttons. TIMEOUT_CYCLES must be at least two.
module usb_joystick_guard #(parameter integer TIMEOUT_CYCLES=50000000)(
 input wire clk,reset,input wire [8:0] physical,usb_buttons,
 input wire usb_heartbeat,debug_enable,input wire [8:0] debug_buttons,
 output wire [8:0] selected,output reg usb_alive
);
 localparam integer CW=(TIMEOUT_CYCLES<2)?1:$clog2(TIMEOUT_CYCLES+1);
 reg [CW-1:0] elapsed;reg last_heartbeat;
 always @(posedge clk) begin
  if(reset)begin elapsed<=0;last_heartbeat<=usb_heartbeat;usb_alive<=0;end
  else if(usb_heartbeat!=last_heartbeat)begin
   last_heartbeat<=usb_heartbeat;elapsed<=0;usb_alive<=1;
  end else if(usb_alive)begin
   if(elapsed==TIMEOUT_CYCLES-1)begin elapsed<=0;usb_alive<=0;end
   else elapsed<=elapsed+1'b1;
  end
 end
 assign selected=(!reset && debug_enable)?debug_buttons:
                 physical | ((!reset && usb_alive)?usb_buttons:9'b0);
endmodule
