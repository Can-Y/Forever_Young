`timescale 1ns/1ps
// Experimental native SMS 256x192 capture (no border). One-entry elastic
// register: hold must gate the entire emulated system and pixel-divider phase,
// never this interface clock. pixel_ce must already be suppressed while held.
// After enable, discard partial images until coordinate (0,0). Disable only
// stops accepting pixels; a pending output remains valid until consumed.
module sms_video_axis #(parameter integer WIDTH=256,HEIGHT=192)(
 input wire clk,rst,enable,pixel_ce,input wire [8:0] x,y,input wire [11:0] color,
 output wire hold,output reg tvalid,output reg [23:0] tdata,output reg tuser,tlast,input wire tready
);
 reg armed;
 wire active=({23'b0,x}<WIDTH && {23'b0,y}<HEIGHT);
 wire start=(x==0 && y==0);
 assign hold=tvalid && !tready;
 always @(posedge clk) begin
  if(rst) begin tvalid<=0;tdata<=0;tuser<=0;tlast<=0;armed<=0;end
  else begin
   if(!enable) armed<=0;
   if(!hold) begin
    if(tvalid && tready) tvalid<=0;
    if(enable && pixel_ce && active && (armed || start)) begin
     armed<=1;tvalid<=1;tuser<=start;tlast<=({23'b0,x}==WIDTH-1);
     tdata<={{2{color[11:8]}},{2{color[7:4]}},{2{color[3:0]}}};
    end
   end
  end
 end
endmodule
