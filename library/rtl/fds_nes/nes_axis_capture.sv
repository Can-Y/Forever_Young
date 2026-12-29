`timescale 1ns/1ps
// Non-stallable NES source to AXI4-Stream Video (24-bit RGB).
// A source overrun or coordinate discontinuity latches fault. The caller must
// discard the incomplete DDR frame, reset VDMA and this block together, then
// wait for the next source SOF. Pending AXI data stays stable under stall.
module nes_axis_capture #(parameter integer WIDTH=256, HEIGHT=240, END_MARKER=0)(
 input wire clk,reset,capture_enable,
 input wire pixel_valid,input wire [8:0] pixel_x,pixel_y,input wire [23:0] pixel_rgb,
 output reg [23:0] m_data,output reg m_valid,input wire m_ready,
 output reg m_user,m_last,output reg fault
);
 reg active,armed,closing;
 reg [8:0] next_x,next_y;
 wire source_sof=(pixel_x==0 && pixel_y==0);
 wire accept_source=pixel_valid && (active || (source_sof && capture_enable && armed));
 wire output_free=!m_valid || m_ready;
 always @(posedge clk) begin
  if(reset) begin
   m_data<=0;m_valid<=0;m_user<=0;m_last<=0;fault<=0;active<=0;armed<=1;closing<=0;next_x<=0;next_y<=0;
  end else begin
   if(m_valid && m_ready) m_valid<=0;
   if(!capture_enable && !active) begin armed<=1;closing<=0;end
   if(!fault && END_MARKER && closing && capture_enable && pixel_valid && source_sof) begin
    if(!output_free) begin fault<=1;closing<=0;end
    else begin m_data<=pixel_rgb;m_valid<=1;m_user<=1;m_last<=0;closing<=0;end
   end else if(!fault && accept_source) begin
    if(!output_free || (active && (pixel_x!=next_x || pixel_y!=next_y))) begin
     fault<=1;active<=0;
    end else begin
     m_data<=pixel_rgb;m_valid<=1;m_user<=source_sof;m_last<=(pixel_x==WIDTH-1);
     if(source_sof) armed<=0;
     if(pixel_x==WIDTH-1) begin
      next_x<=0;
      if(pixel_y==HEIGHT-1) begin next_y<=0;active<=0;closing<=END_MARKER;end
      else begin next_y<=pixel_y+1'b1;active<=1;end
     end else begin next_x<=pixel_x+1'b1;next_y<=pixel_y;active<=1;end
    end
   end
  end
 end
endmodule
