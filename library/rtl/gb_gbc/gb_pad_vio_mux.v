`timescale 1ns/1ps
// Both sources and this selection register are in FCLK0. Registering the
// mux result prevents a combinational source from feeding GB CDC synchronizers.
module gb_pad_vio_mux(input wire clk,reset,input wire [8:0] physical_state,input wire vio_enable,input wire [8:0] vio_state,output reg [8:0] selected_state=0);
 reg armed=0;
 always @(posedge clk) begin
  if(reset)begin armed<=0;selected_state<=physical_state;end
  else begin
   if(!vio_enable)armed<=1;
   selected_state<=(armed && vio_enable) ? vio_state : physical_state;
  end
 end
endmodule
