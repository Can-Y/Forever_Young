// Take the central 320 of ANTIC's 352 pixels or MARIA's 320-pixel aperture.
// Drop every fifth sample on each axis. Never interleave partial frames.
module atari_video(
 input wire clk,reset,xl,pix,hblank,vblank,input wire [7:0] color,
 output wire [23:0] data,output reg valid,sof,eol,input wire ready
);
 reg [8:0] x,y;
 reg [2:0] xp,yp;
 reg [15:0] ptr,rd;
 reg armed,sending;
 wire xs=xl ? (x>=16 && x<336) : x<320;
 wire ys=xl ? y<240 : (y>=1 && y<=240);
 wire sample=armed && pix && !hblank && !vblank && xs && ys && xp!=2 && yp!=2;
 // During vertical blank the sender typically reads ~36k pixels. Reuse
 // retired locations, dropping the new frame if it catches a stalled reader.
 wire store=sample && (!sending || ptr<rd);
 wire fetch=sending && (ready || !valid);
 reg [7:0] frame[0:49151];
 reg [7:0] pixel;
 always @(posedge clk) begin
   if(store) frame[ptr]<=color;
   if(fetch) pixel<=frame[rd];
 end
 wire [23:0] r52,r78;
 gtia_palette pal(.atari_colour(pixel),.pal(1'b0),.r_next(r52[23:16]),.g_next(r52[15:8]),.b_next(r52[7:0]));
 palette78 maria_pal(.pixel(pixel),.rgb(r78));
 assign data=xl ? r52 : r78;
 always @(posedge clk) begin
   if(reset) begin
     armed<=0; sending<=0; valid<=0; sof<=0; eol<=0;
     x<=0; y<=0; xp<=0; yp<=0; ptr<=0; rd<=0;
   end else begin
     if(valid && ready) valid<=0;
     if(fetch) begin
       valid<=1; sof<=rd==0; eol<=&rd[7:0]; rd<=rd+1'b1;
       if(rd==49151) sending<=0;
     end
     if(pix) begin
       if(vblank) begin
         armed<=1; x<=0; y<=0; xp<=0; yp<=0; ptr<=0;
       end else if(armed) begin
         if(!hblank) begin
           if(x!=511) x<=x+1'b1;
           if(xs) xp<=xp==4 ? 0 : xp+1'b1;
           if(sample && !store) armed<=0;
           if(store) begin
             ptr<=ptr+1'b1;
             if(ptr==49151) begin ptr<=0; rd<=0; sending<=1; armed<=0; end
           end
         end else if(x!=0) begin
           if(ys && x<(xl ? 336:320)) armed<=0;
           x<=0; xp<=0; y<=y+1'b1;
           if(ys) yp<=yp==4 ? 0 : yp+1'b1;
         end
       end
     end
   end
 end
endmodule
