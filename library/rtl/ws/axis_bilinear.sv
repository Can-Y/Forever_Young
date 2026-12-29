`timescale 1ns/1ps
// Two-line streaming bilinear scaler. The downstream may stall arbitrarily.
// Source and destination share clk. Reset whenever the stream format changes.
module axis_bilinear #(
 parameter integer IN_WIDTH=256, IN_HEIGHT=240, OUT_WIDTH=1920, OUT_HEIGHT=1080
)(
 input wire clk,reset,
 input wire [23:0] s_data,input wire s_user,s_last,s_valid,output wire s_ready,
 output wire [23:0] m_data,output wire m_user,m_last,m_valid,input wire m_ready,
 output reg fault
);
 localparam integer XW=$clog2(IN_WIDTH+1), YW=$clog2(IN_HEIGHT+1);
 localparam integer OXW=$clog2(OUT_WIDTH+1), OYW=$clog2(OUT_HEIGHT+1);
 localparam integer XPW=$clog2(OUT_WIDTH+1), YPW=$clog2(OUT_HEIGHT+1);
 localparam integer XSTEP=((IN_WIDTH-1)*256)/(OUT_WIDTH-1), XREM=((IN_WIDTH-1)*256)%(OUT_WIDTH-1);
 localparam integer YSTEP=((IN_HEIGHT-1)*256)/(OUT_HEIGHT-1), YREM=((IN_HEIGHT-1)*256)%(OUT_HEIGHT-1);
 localparam [1:0] LOAD0=0,LOAD1=1,EMIT=2,LOADNEXT=3;
 (* ram_style="distributed" *) reg [23:0] line0[0:IN_WIDTH-1],line1[0:IN_WIDTH-1];
 reg [1:0] state;
 reg [XW-1:0] load_x,ix;
 reg [YW-1:0] load_y,iy;
 reg [OXW-1:0] ox;
 reg [OYW-1:0] oy;
 reg [XPW-1:0] xr;
 reg [YPW-1:0] yr;
 reg [XW+7:0] xq;
 reg [YW+7:0] yq;
 reg low_bank;
 reg v0,v1,v2,v3,v4,u0,l0,u1,l1,u2,l2,u3,l3,u4,l4;
 reg [23:0] pa0,pb0,pa1,pb1;
 reg [7:0] wx0,wy0,wy1,wy2;
 (* use_dsp="yes" *) reg [16:0] ha0[0:2],hb0[0:2],ha1[0:2],hb1[0:2],va[0:2],vb[0:2];
 reg [23:0] h0,h1,out_pixel;
 integer c;
 wire advance=!v4||m_ready;
 wire [7:0] wx=xq[7:0];
 wire [7:0] wy=yq[7:0];
 wire [YW+7:0] next_yq=yq+YSTEP+((yr+YREM)>=OUT_HEIGHT-1);
 wire [XW-1:0] ix1=(ix==IN_WIDTH-1)?ix:ix+1'b1;
 wire [23:0] a0=low_bank?line1[ix]:line0[ix];
 wire [23:0] b0=low_bank?line1[ix1]:line0[ix1];
 wire [23:0] a1=low_bank?line0[ix]:line1[ix];
 wire [23:0] b1=low_bank?line0[ix1]:line1[ix1];
 assign s_ready=!fault && state!=EMIT;
 assign m_valid=v4&&!fault;
 assign m_data=out_pixel;assign m_user=u4;assign m_last=l4;
 always @(posedge clk) begin
  if(reset) begin
   state<=LOAD0;load_x<=0;load_y<=0;ix<=0;iy<=0;ox<=0;oy<=0;xr<=0;yr<=0;xq<=0;yq<=0;
   low_bank<=0;v0<=0;v1<=0;v2<=0;v3<=0;v4<=0;u0<=0;l0<=0;u1<=0;l1<=0;u2<=0;l2<=0;u3<=0;l3<=0;u4<=0;l4<=0;wy0<=0;wx0<=0;wy1<=0;wy2<=0;h0<=0;h1<=0;out_pixel<=0;fault<=0;
  end else begin
   if(advance) begin
    v4<=v3;u4<=u3;l4<=l3;
    if(v3)for(c=0;c<3;c=c+1)out_pixel[c*8+:8]<=(va[c]+vb[c]+17'd128)>>8;
    v3<=v2;u3<=u2;l3<=l2;
    if(v2)for(c=0;c<3;c=c+1)begin
     va[c]<=h0[c*8+:8]*(9'd256-{1'b0,wy2});vb[c]<=h1[c*8+:8]*wy2;
    end
    v2<=v1;u2<=u1;l2<=l1;wy2<=wy1;
    if(v1)for(c=0;c<3;c=c+1)begin
     h0[c*8+:8]<=(ha0[c]+hb0[c]+17'd128)>>8;
     h1[c*8+:8]<=(ha1[c]+hb1[c]+17'd128)>>8;
    end
    v1<=v0;u1<=u0;l1<=l0;
    if(v0)begin
     for(c=0;c<3;c=c+1)begin
      ha0[c]<=pa0[c*8+:8]*(9'd256-{1'b0,wx0});hb0[c]<=pb0[c*8+:8]*wx0;
      ha1[c]<=pa1[c*8+:8]*(9'd256-{1'b0,wx0});hb1[c]<=pb1[c*8+:8]*wx0;
     end
     wy1<=wy0;
    end
    v0<=0;
    if(state==EMIT && !fault) begin
     v0<=1;u0<=(ox==0 && oy==0);l0<=(ox==OUT_WIDTH-1);
     pa0<=a0;pb0<=b0;pa1<=a1;pb1<=b1;wx0<=wx;wy0<=wy;
     if(ox==OUT_WIDTH-1) begin
      ox<=0;ix<=0;xr<=0;xq<=0;
      if(oy==OUT_HEIGHT-1) begin
       oy<=0;iy<=0;yr<=0;yq<=0;load_y<=0;load_x<=0;low_bank<=0;state<=LOAD0;
      end else begin
       oy<=oy+1'b1;yq<=next_yq;
       if(yr+YREM>=OUT_HEIGHT-1)yr<=yr+YREM-(OUT_HEIGHT-1);else yr<=yr+YREM;
       if((next_yq>>8)!=iy) begin
        iy<=iy+1'b1;low_bank<=!low_bank;
        if(iy+1<IN_HEIGHT-1) begin load_y<=iy+2;load_x<=0;state<=LOADNEXT;end
       end
      end
     end else begin
      ox<=ox+1'b1;xq<=xq+XSTEP+((xr+XREM)>=OUT_WIDTH-1);
      if(xr+XREM>=OUT_WIDTH-1)xr<=xr+XREM-(OUT_WIDTH-1);else xr<=xr+XREM;
      if(((xq+XSTEP+((xr+XREM)>=OUT_WIDTH-1))>>8)!=ix)ix<=ix+1'b1;
     end
    end
   end
   if(s_valid && s_ready) begin
    if(s_user!=(load_x==0 && load_y==0) || s_last!=(load_x==IN_WIDTH-1))fault<=1;
    else begin
     if(state==LOAD0 || (state==LOADNEXT && low_bank))line0[load_x]<=s_data;
     else line1[load_x]<=s_data;
     if(load_x==IN_WIDTH-1) begin
      load_x<=0;
      if(state==LOAD0) begin state<=LOAD1;load_y<=1;end
      else state<=EMIT;
     end else load_x<=load_x+1'b1;
    end
   end
  end
 end
endmodule
