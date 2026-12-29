`timescale 1ns/1ps
// Candidate: sampler clock is free-running; advance is synchronous and true
// exactly on source edges at which the PPU advances. 256x224 NTSC only.
module snes_ppu_sampler_commit #(parameter WIDTH=256,HEIGHT=224)(
 input wire clk,reset,mask_prev_vde,advance,dot,hde,vde,input wire [23:0] ppu_bgr,
 input wire pal,high_res,interlace,v224,
 output wire pixel_valid,output wire [23:0] pixel_rgb,output wire pixel_sof,pixel_eol,
 output reg frame_abort,frame_commit,output wire mode_rejected
);
 wire old_vde=raw_vde || mask_prev_vde;
 reg old_dot,raw_vde,old_hde,active,new_frame;reg [9:0] column,lines;
 wire supported=!pal && !high_res && !interlace && v224;
 assign mode_rejected=!supported;
 assign pixel_valid=advance && active && supported && hde && vde && dot && !old_dot && column<WIDTH;
 assign pixel_sof=new_frame;assign pixel_eol=column==WIDTH-1;
 assign pixel_rgb={ppu_bgr[7:0],ppu_bgr[15:8],ppu_bgr[23:16]};
 always @(posedge clk)begin
  if(reset)begin old_dot<=0;raw_vde<=0;old_hde<=0;active<=0;new_frame<=0;column<=0;lines<=0;frame_abort<=0;frame_commit<=0;end
  else begin
   frame_abort<=0;frame_commit<=0;
   if(advance)begin
    old_dot<=dot;raw_vde<=vde;old_hde<=hde;
    if(!supported && active)begin active<=0;frame_abort<=1;end
    else if(supported)begin
     if(vde && !old_vde)begin active<=1;new_frame<=1;column<=0;lines<=0;end
     else if(active)begin
      if(hde && vde && dot && !old_dot && column>=WIDTH)begin active<=0;frame_abort<=1;end
      else if(pixel_valid)begin column<=column+1;new_frame<=0;end
      if(old_hde && !hde && vde)begin
       if(column!=WIDTH)begin active<=0;frame_abort<=1;end
       column<=0;lines<=lines+1;
      end
      if(old_vde && !vde)begin active<=0;if(lines!=HEIGHT)frame_abort<=1;else frame_commit<=1;end
     end
    end
   end
  end
 end
endmodule
