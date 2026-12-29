`timescale 1ns/1ps
// Center an integer nearest-neighbor enlargement in a complete output frame.
// Input may stall arbitrarily; output, SOF and EOL hold while backpressured.
module gb_axis_integer_center #(
 parameter integer IN_WIDTH=160, IN_HEIGHT=144, SCALE=4,
 parameter integer OUT_WIDTH=1920, OUT_HEIGHT=1080
)(input wire clk,reset,input wire [23:0] s_data,input wire s_user,s_last,s_valid,output wire s_ready,
 output wire [23:0] m_data,output wire m_user,m_last,m_valid,input wire m_ready,output reg fault);
 localparam integer LEFT=(OUT_WIDTH-IN_WIDTH*SCALE)/2;
 localparam integer TOP=(OUT_HEIGHT-IN_HEIGHT*SCALE)/2;
 localparam integer XW=$clog2(OUT_WIDTH+1),YW=$clog2(OUT_HEIGHT+1);
 localparam integer IXW=$clog2(IN_WIDTH+1),IYW=$clog2(IN_HEIGHT+1),RW=$clog2(SCALE+1);
 localparam [1:0] TOP_PAD=0,LOAD=1,DRAW=2,BOTTOM_PAD=3;
 (* ram_style="distributed" *) reg [23:0] line[0:IN_WIDTH-1];
 reg [1:0] state;reg [XW-1:0] x;reg [YW-1:0] y;
 reg [IXW-1:0] ix;reg [IYW-1:0] iy;reg [RW-1:0] repeat_row;
 wire in_image=(state==DRAW && x>=LEFT && x<LEFT+IN_WIDTH*SCALE);
 assign s_ready=!reset && !fault && state==LOAD;
 assign m_valid=!reset && !fault && state!=LOAD;
 assign m_data=in_image ? line[(x-LEFT)/SCALE] : 24'b0;
 assign m_user=(x==0 && y==0);
 assign m_last=(x==OUT_WIDTH-1);
 always @(posedge clk) begin
  if(reset)begin state<=TOP_PAD;x<=0;y<=0;ix<=0;iy<=0;repeat_row<=0;fault<=0;end
  else begin
   if(s_valid && s_ready)begin
    if(s_user!=(ix==0 && iy==0) || s_last!=(ix==IN_WIDTH-1))fault<=1;
    else begin
     line[ix]<=s_data;
     if(ix==IN_WIDTH-1)begin ix<=0;repeat_row<=0;state<=DRAW;end
     else ix<=ix+1'b1;
    end
   end
   if(m_valid && m_ready)begin
    if(x==OUT_WIDTH-1)begin
     x<=0;
     if(state==TOP_PAD)begin y<=y+1'b1;if(y==TOP-1)state<=LOAD;end
     else if(state==DRAW)begin
      y<=y+1'b1;
      if(repeat_row==SCALE-1)begin
       repeat_row<=0;
       if(iy==IN_HEIGHT-1)begin iy<=0;state<=BOTTOM_PAD;end
       else begin iy<=iy+1'b1;state<=LOAD;end
      end else repeat_row<=repeat_row+1'b1;
     end else if(y==OUT_HEIGHT-1)begin y<=0;state<=TOP_PAD;end
     else y<=y+1'b1;
    end else x<=x+1'b1;
   end
  end
 end
endmodule
