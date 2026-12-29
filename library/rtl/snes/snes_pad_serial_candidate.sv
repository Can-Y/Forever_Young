`timescale 1ns/1ps
// Experimental dual standard-pad adapter. buttons_p1/p2 are coherent,
// active-high snapshots already transferred into clk; this module is NOT a
// CDC. Bits [11:0] follow serial order B,Y,Select,Start,Up,Down,Left,Right,
// A,X,L,R, with B at bit 0. Bits [15:12] are reserved. Matching upstream
// ioport.sv, low data means pressed, shift is on rising joy_clk, and zeros
// shift in after the first 16 bits. The second data line is tied inactive.
module snes_pad_serial_candidate(
 input wire clk,reset,input wire [15:0] buttons_p1,buttons_p2,
 input wire joy_strobe,joy1_clk,joy2_clk,
 output wire [1:0] joy1_di,joy2_di
);
 reg [15:0] shift1,shift2;reg old1,old2;
 function automatic [15:0] load_pad(input [15:0] b);
  load_pad=~{b[0],b[1],b[2],b[3],b[4],b[5],b[6],b[7],b[8],b[9],b[10],b[11],4'b0000};
 endfunction
 assign joy1_di={1'b1,shift1[15]};assign joy2_di={1'b1,shift2[15]};
 always @(posedge clk)begin
  if(reset)begin shift1<=16'hffff;shift2<=16'hffff;old1<=0;old2<=0;end
  else begin
   old1<=joy1_clk;old2<=joy2_clk;
   if(joy_strobe)begin shift1<=load_pad(buttons_p1);shift2<=load_pad(buttons_p2);end
   else begin
    if(!old1 && joy1_clk)shift1<=shift1<<1;
    if(!old2 && joy2_clk)shift2<=shift2<<1;
   end
  end
 end
endmodule
