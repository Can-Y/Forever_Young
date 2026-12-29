`timescale 1ns/1ps
// PS-domain registration before the GB core-domain status synchronizers.
// The platform keeps these levels stable for the corresponding handshake.
module gb_core_safety_src(input wire clk,reset,ready,retired,fault,
 output reg qready, qretired, qfault);
 always @(posedge clk) begin
  if(reset) begin qready<=0;qretired<=0;qfault<=0;end
  else begin qready<=ready;qretired<=retired;qfault<=fault;end
 end
endmodule
