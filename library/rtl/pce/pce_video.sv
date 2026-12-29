// The VCE's 2160-clock aperture is independent of the variable dot rate.
// Sample its middle 2048 clocks, dropping one in five of 240 interior
// lines. Buffer a whole frame because AXIS stalls cannot pause the VCE.
module pce_video(
 input wire clk,reset,hblank,vblank,input wire [8:0] rgb,
 output wire [23:0] data,output reg valid,sof,eol,input wire ready
);
 localparam WAIT_BLANK=0,ARMED=1,CAPTURE=2,SEND=3;
 reg [1:0] state;
 reg [11:0] x;
 reg [7:0] y;
 reg [2:0] phase;
 reg [15:0] ptr;
 wire active=!hblank && !vblank;
 wire store=state==CAPTURE && active && y>=1 && y<=240 && phase!=2 &&
            x>=60 && x<2108 && x[2:0]==4;
 wire fetch=state==SEND && (!valid || ready);
 reg [8:0] bank_data[0:2];
 reg [1:0] bank;
 for(genvar i=0;i<3;i=i+1) begin: frame
   reg [8:0] buffer[0:16383];
   always @(posedge clk) begin
     if(store && ptr[15:14]==i) buffer[ptr[13:0]]<=rgb;
     if(fetch) bank_data[i]<=buffer[ptr[13:0]];
   end
 end
 wire [8:0] pixel=bank_data[bank];
 function automatic [7:0] expand(input [2:0] c);
   expand={c,c,c[2:1]};
 endfunction
 // TV11 packs 0xRRGGBB into little-endian DDR (B,G,R). The resident
 // linear-v1 upscaler copies triplets unchanged into the display buffer.
 assign data={expand(pixel[8:6]),expand(pixel[5:3]),expand(pixel[2:0])};
 always @(posedge clk) begin
   if(reset) begin
     state<=WAIT_BLANK; valid<=0; sof<=0; eol<=0;
     ptr<=0; x<=0; y<=0; phase<=0;
   end else begin
     if(valid && ready) valid<=0;
     case(state)
       WAIT_BLANK: if(vblank && !valid) begin
         state<=ARMED; ptr<=0; x<=0; y<=0; phase<=0;
       end
       ARMED: if(active) begin x<=1; state<=CAPTURE; end
       CAPTURE: if(vblank) state<=WAIT_BLANK;
         else if(!hblank) begin
           x<=x+1'b1;
           if(store) ptr<=ptr+1'b1;
         end else if(x!=0) begin
           x<=0; y<=y+1'b1;
           if(y!=0) phase<=phase==4 ? 0 : phase+1'b1;
           if(x<2108) state<=WAIT_BLANK;
           else if(y==240) begin
             state<=ptr==49152 ? SEND : WAIT_BLANK; ptr<=0;
           end
         end
       SEND: if(fetch) begin
         bank<=ptr[15:14]; valid<=1; sof<=ptr==0; eol<=&ptr[7:0];
         ptr<=ptr+1'b1;
         if(ptr==49151) state<=WAIT_BLANK;
       end
     endcase
   end
 end
endmodule
