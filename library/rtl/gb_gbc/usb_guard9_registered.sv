`timescale 1ns/1ps
// Inputs are FCLK0 synchronous. Keep the merged result registered before CDC.
module usb_guard9_registered #(parameter integer TIMEOUT_CYCLES=50000000)(
 input wire clk,reset,input wire [8:0] base,usb_buttons,input wire usb_heartbeat,vio_enable,
 output reg [8:0] selected,output reg usb_alive
);
 localparam integer CW=(TIMEOUT_CYCLES<2)?1:$clog2(TIMEOUT_CYCLES+1);
 reg [CW-1:0] elapsed;reg last_heartbeat;
 always @(posedge clk) begin
  if(reset)begin elapsed<=0;last_heartbeat<=usb_heartbeat;usb_alive<=0;selected<=base;end
  else begin
   selected<=base|((!vio_enable&&usb_alive)?usb_buttons:9'b0);
   if(usb_heartbeat!=last_heartbeat)begin last_heartbeat<=usb_heartbeat;elapsed<=0;usb_alive<=1;end
   else if(usb_alive)begin
    if(elapsed==TIMEOUT_CYCLES-1)begin elapsed<=0;usb_alive<=0;end
    else elapsed<=elapsed+1'b1;
   end
  end
 end
endmodule
