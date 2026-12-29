`timescale 1ns/1ps
// Experimental single-clock adapter, GBA framebuffer writes -> RGB24 AXIS.
// GBA's pixel_out_we has NO ready input. source_ready only reports capacity;
// it must not be wired as a pause without proving the producer freezes safely.
// Unexpected backpressure overflow or nonsequential pixels latch fault and
// preserve any in-flight AXIS beat; the platform must discard the partial
// frame and recover the capture path before clearing fault via reset.
module gba_video_axis(
 input wire clk,reset,enable,quiesce,pixel_we,input wire [15:0] pixel_addr,input wire [17:0] pixel_rgb,
 output wire source_ready,idle,output reg fault,output reg abort_req,input wire abort_ack,
 output reg [23:0] tdata,output reg tvalid,input wire tready,output reg tuser,tlast
);
 reg active;reg [15:0] expected;reg [7:0] column;
 assign source_ready=enable && !quiesce && !fault && !abort_req && (!tvalid || tready);
 assign idle=!tvalid && !abort_req;
 always @(posedge clk) begin
  if(reset)begin active<=0;expected<=0;column<=0;fault<=0;abort_req<=0;tdata<=0;tvalid<=0;tuser<=0;tlast<=0;end
  else begin
   if(tvalid && tready)tvalid<=0;
   if(abort_req) begin
    // Ack means the receiver has stopped and discarded the partial buffer;
    // keep waiting while an older AXIS beat is still in flight.
    if(abort_ack && !tvalid)abort_req<=0;
   end
   else if(!enable || quiesce) begin
    if(active)abort_req<=1;
    active<=0;expected<=0;column<=0;
   end
   else if(pixel_we && !fault) begin
    if(!source_ready)begin fault<=1;abort_req<=1;end
    else if(active && pixel_addr==0 && expected!=0)begin
     // Early next frame: do not emit it until downstream discards the old
     // partial frame and acknowledges; the current frame must also be skipped.
     active<=0;expected<=0;column<=0;abort_req<=1;
    end
    else if(!active && pixel_addr!=0)begin active<=0;expected<=0;end
    else if((!active && pixel_addr==0) || (active && pixel_addr==expected))begin
     tdata<={pixel_rgb[17:12],pixel_rgb[17:16],pixel_rgb[11:6],pixel_rgb[11:10],pixel_rgb[5:0],pixel_rgb[5:4]};
     tuser<=pixel_addr==0;tlast<=column==239;tvalid<=1;
     if(column==239)column<=0;else column<=column+1'b1;
     if(pixel_addr==38399)begin active<=0;expected<=0;end
     else begin active<=1;expected<=pixel_addr+1'b1;end
    end else begin fault<=1;abort_req<=1;end
   end
  end
 end
endmodule
