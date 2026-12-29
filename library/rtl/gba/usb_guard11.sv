`timescale 1ns/1ps
// 11 button bits plus independent heartbeat; all inputs synchronous to clk.
module usb_guard11 #(parameter integer TIMEOUT_CYCLES=50000000)(
 input wire clk,reset,input wire [10:0] physical,usb_buttons,
 input wire usb_heartbeat,debug_enable,input wire [10:0] debug_buttons,
 output wire [10:0] selected,output reg usb_alive
);
 localparam integer CW=(TIMEOUT_CYCLES<2)?1:$clog2(TIMEOUT_CYCLES+1);
 reg [CW-1:0] elapsed;reg last_heartbeat;
 always @(posedge clk) begin
  if(reset)begin elapsed<=0;last_heartbeat<=usb_heartbeat;usb_alive<=0;end
  else if(usb_heartbeat!=last_heartbeat)begin last_heartbeat<=usb_heartbeat;elapsed<=0;usb_alive<=1;end
  else if(usb_alive)begin
   if(elapsed==TIMEOUT_CYCLES-1)begin elapsed<=0;usb_alive<=0;end
   else elapsed<=elapsed+1'b1;
  end
 end
 assign selected=(!reset && debug_enable)?debug_buttons:
                 physical | ((!reset && usb_alive)?usb_buttons:11'b0);
endmodule
