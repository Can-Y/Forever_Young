`timescale 1ns/1ps
// Experimental synchronous adapter. Pixel source is not backpressurable.
// abort_req remains asserted until abort_ack from the consumer;
// consumer must ignore all pixels until a subsequent accepted SOF, and must
// only publish a frame after validating its exact geometry. Not a CDC bridge.
module snes_video_axis(
 input wire clk,reset,
 input wire pixel_valid,input wire [23:0] pixel_rgb,input wire pixel_sof,pixel_eol,input wire frame_abort,
 output reg [23:0] m_data,output reg m_valid,output reg m_sof,m_eol,input wire m_ready,
 output reg abort_req,input wire abort_ack,output reg dropping
);
 wire slot_free=!m_valid || m_ready;
 always @(posedge clk) begin
  if(reset) begin m_data<=0;m_valid<=0;m_sof<=0;m_eol<=0;abort_req<=0;dropping<=1;end
  else begin
   if(abort_req && abort_ack)abort_req<=0;
   if(m_valid && m_ready)m_valid<=0;
   if(frame_abort) begin
    if(!dropping) begin dropping<=1;abort_req<=1;end
   end else if(pixel_valid) begin
    if(dropping) begin
     if(pixel_sof && slot_free && !abort_req && !abort_ack) begin
      dropping<=0;m_data<=pixel_rgb;m_valid<=1;m_sof<=1;m_eol<=pixel_eol;
     end
    end else if(slot_free) begin
     m_data<=pixel_rgb;m_valid<=1;m_sof<=pixel_sof;m_eol<=pixel_eol;
    end else begin
     dropping<=1;abort_req<=1;
    end
   end
  end
 end
endmodule
