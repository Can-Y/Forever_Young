// The VDP has no ready input. Store a complete native frame, then read
// it out under AXIS flow control. Skip new frames while the buffer is busy.
module md_video(
 input wire clk,reset,ce,hblank,vblank,h40,
 input wire [11:0] rgb,
 output wire [23:0] data,output reg valid,sof,eol,input wire ready
);
 localparam WAIT_BLANK=0, ARMED=1, CAPTURE=2, SEND=3;
 reg [1:0] state;
 // Five independent banks keep each physical depth below a 7-series
 // RAMB36 cascade. The bank select must stall with the BRAM output.
 reg [11:0] bank_data[0:4];
 reg [2:0] read_bank;
 wire [11:0] pixel=bank_data[read_bank];
 reg [16:0] ptr;
 reg [8:0] x;
 reg [7:0] y;
 reg [2:0] phase;
 reg wide;
 wire [8:0] width=wide ? 320 : 256;
 // VBL changes at H_INT inside the previous visible line. Qualify
 // the entire following line with VBL sampled during HBL.
 reg active_line;
 always @(posedge clk)
   if(reset) active_line<=0;
   else if(ce && hblank) active_line<=!vblank;
 wire sample=ce && !hblank && active_line;
 wire store=sample && (state==ARMED || (state==CAPTURE && x<width));
 wire fetch=state==SEND && (!valid || ready);
 // Match the existing TV11 byte order (red at the low byte).
 assign data={{2{pixel[3:0]}},{2{pixel[7:4]}},{2{pixel[11:8]}}};
 for(genvar bank=0;bank<5;bank=bank+1)begin : banks
   (* ram_style="block" *) reg [11:0] pixels[0:16383];
   always @(posedge clk) begin
     if(store && ptr[16:14]==bank) pixels[ptr[13:0]]<=rgb;
     if(fetch) bank_data[bank]<=pixels[ptr[13:0]];
   end
 end
 always @(posedge clk) if(fetch) read_bank<=ptr[16:14];
 always @(posedge clk) begin
   if(reset) begin
     state<=WAIT_BLANK; valid<=0; sof<=0; eol<=0;
     ptr<=0; x<=0; y<=0; phase<=0; wide<=0;
   end else begin
     if(valid && ready) valid<=0;
     case(state)
       WAIT_BLANK: if(ce && vblank && !valid) begin
         state<=ARMED; ptr<=0; x<=0; y<=0;
       end
       ARMED: if(sample) begin
         wide<=h40; ptr<=1; x<=1; state<=CAPTURE;
       end
       CAPTURE: if(ce) begin
         if(hblank) begin
           if(x!=0) begin
             if(x!=width) state<=WAIT_BLANK;
             else if(y==223) begin
               state<=SEND; ptr<=0; y<=0; phase<=0;
             end else begin
               y<=y+1'b1;
               if(vblank) state<=WAIT_BLANK;
             end
             x<=0;
           end else if(vblank) state<=WAIT_BLANK;
         end else if(x>=width || wide!=h40) state<=WAIT_BLANK;
         else begin x<=x+1'b1; ptr<=ptr+1'b1; end
       end
       SEND: if(fetch) begin
         valid<=1; sof<=x==0 && y==0; eol<=x==319;
         // H32 nearest neighbour source index = floor(4 * x / 5).
         if(wide || phase!=0) ptr<=ptr+1'b1;
         phase<=phase==4 ? 0 : phase+1'b1;
         if(x==319) begin
           x<=0; y<=y+1'b1;
           if(y==223) state<=WAIT_BLANK;
         end else x<=x+1'b1;
       end
     endcase
   end
 end
endmodule
