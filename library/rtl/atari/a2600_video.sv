// The 2600 has no fixed vertical raster. Count lines from software VSYNC,
// blank pixels via VBLANK, and discard short/incomplete frames on resync.
// One 160x192 buffer is sufficient: sending takes ~18 NTSC lines at 43 MHz.
// If the sink is still busy at the next aperture skip that frame.
module a2600_video(
 input wire clk,reset,pixel_ce,hgap,vsync,vblank,input wire [6:0] color,
 output wire [23:0] data,output reg valid,sof,eol,input wire ready
);
 reg last_gap,last_sync,locked,capture,sending;
 reg [8:0] line;
 reg [7:0] x;
 reg [14:0] wr,rd;
 reg [7:0] ox,oy;
 reg [6:0] frame[0:30719];
 reg [6:0] pixel;
 wire start_line=last_gap && !hgap;
 wire store=pixel_ce && !hgap && (start_line || x<160) && !(vsync && !last_sync) &&
            ((start_line && line==40 && locked && !sending) || capture);
 wire fetch=sending && (!valid || ready);
 always @(posedge clk) begin
   if(store) frame[wr]<=vblank ? 7'd0 : color;
   if(fetch) pixel<=frame[rd];
 end
 a2600_palette palette(.pixel(pixel),.rgb(data));
 always @(posedge clk) begin
   if(reset) begin
     last_gap<=0; last_sync<=0; locked<=0; capture<=0; sending<=0;
     valid<=0; sof<=0; eol<=0; wr<=0; line<=0; x<=0; rd<=0; ox<=0; oy<=0;
   end else begin
     if(pixel_ce) begin
       last_gap<=hgap;
       last_sync<=vsync;
       if(vsync && !last_sync) begin
         line<=0; locked<=1; capture<=0; wr<=0;
       end else begin
         if(start_line) begin
           if(line!=511) line<=line+1'b1;
           x<=1;
           if(line==40 && locked && !sending) capture<=1;
         end else if(!hgap && x<160) x<=x+1'b1;
         if(store) wr<=wr+1'b1;
         if(hgap && !last_gap && capture) begin
           if(x!=160) capture<=0;
           else if(wr==30720) begin
             capture<=0; sending<=1; rd<=0; ox<=0; oy<=0;
           end
         end
       end
     end
     if(valid && ready) valid<=0;
     if(fetch) begin
       valid<=1; sof<=ox==0 && oy==0; eol<=ox==255;
       // Nearest neighbour floor(x * 5/8), including the line boundary.
       case(ox[2:0])
         1,3,4,6,7: rd<=rd+1'b1;
         default: ;
       endcase
       ox<=ox+1'b1;
       if(ox==255) begin
         oy<=oy+1'b1;
         if(oy==191) sending<=0;
       end
     end
   end
 end
endmodule
