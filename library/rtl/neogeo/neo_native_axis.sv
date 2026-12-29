// Native 320 x 224 to AXI RGB888 640 x 480. Start at vertical blank,
// emit top border during blanking, then two copies of each captured line.
// A late sink raises a sticky fault before an unread line can be overwritten.
// Downstream must discard the interrupted frame and drain before reset.
module neo_native_axis(
 input wire clk,reset,ce,hblank,vblank,input wire [23:0] rgb,
 output reg [23:0] data,output reg valid,sof,last,input wire ready,output reg fault
);
 reg [23:0] lines[0:639];
 reg [1:0] full;
 reg bank,previous_blank,armed,capture;
 reg [8:0] x;
 reg [7:0] rows;
 reg [9:0] ox;
 reg [8:0] oy;
 reg emitting,pending;
 wire border=oy<16 || oy>=464;
 wire read_bank=oy[1];
 wire take=!valid || ready;
 always @(posedge clk)begin
  if(reset)begin
   fault<=0;full<=0;bank<=0;previous_blank<=1;armed<=0;capture<=0;x<=0;rows<=0;
   ox<=0;oy<=0;emitting<=0;pending<=0;valid<=0;sof<=0;last<=0;data<=0;
  end else begin
   if(take)valid<=0;
   if(!fault)begin
    if(pending && !emitting && take)begin
     pending<=0;emitting<=1;ox<=0;oy<=0;
    end
    if(ce)begin
     previous_blank<=vblank;
     if(vblank && !previous_blank)begin
      if(armed && (rows!=224 || x!=0 || pending))fault<=1;
      else begin armed<=1;capture<=0;rows<=0;bank<=0;pending<=1;end
     end
     if(armed && !vblank)begin
      if(pending)fault<=1;
      if(!hblank)begin
       capture<=1;
       if(x>=320 || full[bank] || rows>=224)fault<=1;
       else begin lines[(bank ? 320 : 0)+x]<=rgb;x<=x+1'b1;end
      end else if(capture)begin
       if(x!=320)fault<=1;
       else begin full[bank]<=1;bank<=~bank;rows<=rows+1'b1;end
       x<=0;capture<=0;
      end
     end
    end
    if(emitting && take && (border || full[read_bank]))begin
     valid<=1;sof<=ox==0 && oy==0;last<=ox==639;
     data<=border ? 24'b0 : lines[(read_bank ? 320 : 0)+ox[9:1]];
     if(ox==639)begin
      ox<=0;
      if(!border && oy[0])full[read_bank]<=0;
      if(oy==479)emitting<=0;else oy<=oy+1'b1;
     end else ox<=ox+1'b1;
    end
   end
  end
 end
endmodule
