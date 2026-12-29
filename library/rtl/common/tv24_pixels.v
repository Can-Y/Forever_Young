// Parallel RGB between Video Out and the TMDS encoder. 4 pixel clocks
// of delay for all four paths, including when the panel is disabled.
module tv24_pixels(
 input wire pclk,clear,
 input wire [49:0] pending,
 input wire [23:0] rgb, input wire de,hs,vs,
 output reg [23:0] data_o,output reg de_o,hs_o,vs_o
);
 function automatic [34:0] glyph(input [4:0] code);
  case(code)
   5'd0:glyph=35'b01110_10001_10011_10101_11001_10001_01110;
   5'd1:glyph=35'b00100_01100_00100_00100_00100_00100_01110;
   5'd2:glyph=35'b01110_10001_00001_00010_00100_01000_11111;
   5'd3:glyph=35'b11110_00001_00001_01110_00001_00001_11110;
   5'd4:glyph=35'b00010_00110_01010_10010_11111_00010_00010;
   5'd5:glyph=35'b11111_10000_10000_11110_00001_00001_11110;
   5'd6:glyph=35'b01110_10000_10000_11110_10001_10001_01110;
   5'd7:glyph=35'b11111_00001_00010_00100_01000_01000_01000;
   5'd8:glyph=35'b01110_10001_10001_01110_10001_10001_01110;
   5'd9:glyph=35'b01110_10001_10001_01111_00001_00001_01110;
   5'd10:glyph=35'b01111_10000_10000_10000_10000_10000_01111;
   5'd11:glyph=35'b01110_10001_10001_10001_10001_10001_01110;
   5'd12:glyph=35'b11110_10001_10001_11110_10100_10010_10001;
   5'd13:glyph=35'b11111_10000_10000_11110_10000_10000_11111;
   5'd14:glyph=35'b00000;
   5'd15:glyph=35'b11110_10001_10001_10001_10001_10001_11110;
   5'd16:glyph=35'b01110_00100_00100_00100_00100_00100_01110;
   5'd17:glyph=35'b01111_10000_10000_01110_00001_00001_11110;
   5'd18:glyph=35'b11110_10001_10001_11110_10000_10000_10000;
   5'd19:glyph=35'b11111_00100_00100_00100_00100_00100_00100;
   5'd20:glyph=35'b10001_11011_10101_10101_10001_10001_10001;
   5'd21:glyph=35'b00000_00000_00000_00000_00000_00110_00110;
   5'd22:glyph=35'b00000_00000_00000_11111_00000_00000_00000;
   5'd23:glyph=35'b00110_01001_01001_00110_00000_00000_00000;
   default:glyph=0;
  endcase
 endfunction
 function automatic [4:0] digit(input [3:0] b);
  if(b<10)digit={1'b0,b};else if(b==10)digit=22;else digit=14;
 endfunction
 function automatic [4:0] symbol(input [1:0] line,input [3:0] col,input [15:0] word);
  case(col)
   0:symbol=line==0?10:line==1?15:19; // C D T
   1:symbol=line==0?11:line==1?16:13; // O I E
   2:symbol=line==0?12:line==1?17:20; // R S M
   3:symbol=line==0?13:line==1?18:18; // E P P
   5:symbol=digit(word[15:12]);
   6:symbol=digit(word[11:8]);
   7:symbol=digit(word[7:4]);
   8:symbol=21;
   9:symbol=digit(word[3:0]);
   10:symbol=line==2?23:14;
   11:symbol=line==2?10:14;
   default:symbol=14;
  endcase
 endfunction
 reg [49:0] active=0;
 reg [12:0] x=0,width=0;
 reg [11:0] y=0;
 reg prev_de=0,prev_vs=0;
 always @(posedge pclk)begin
  if(clear)begin x<=0;y<=0;width<=0;prev_de<=0;prev_vs<=0;active<=0;end
  else begin
   prev_de<=de;prev_vs<=vs;
   if(de)x<=x+1'b1;else x<=0;
   if(prev_de&&!de)begin width<=x;y<=y+1'b1;end
   if(vs&&!prev_vs)begin y<=0;active<=pending;end
  end
 end
 wire small_mode=width<1024;
 wire [12:0] dx=x+(small_mode?13'd104:13'd208)-width;
 wire [11:0] dy=y-(small_mode?12'd8:12'd16);
 wire [12:0] u=small_mode?dx:dx>>1;
 wire [11:0] v=small_mode?dy:dy>>1;
 wire [1:0] line=active[48]?v[5:4]:2'd2;
 wire [5:0] rows=active[48]?(active[49]?48:32):(active[49]?16:0);
 reg [26:0] a0,a1,a2,a3;
 reg enable0,enable1,enable2,enable3;
 reg [1:0] line0,line1,line2,line3;
 reg [3:0] col0;
 reg [2:0] gx0,gx1,gx2,gy0,gy1,gy2;
 reg [15:0] value0;
 reg [4:0] code1;
 reg [34:0] bits2;
 reg dot3,bar3;
 reg stripe0,stripe1,stripe2;
 wire [23:0] tint=line3==0?24'h66ffff:line3==1?24'h88ccee:24'hffbbbb;
 always @(posedge pclk)begin
  if(clear)begin
   a0<=0;a1<=0;a2<=0;a3<=0;
   enable0<=0;enable1<=0;enable2<=0;enable3<=0;
   {vs_o,hs_o,de_o,data_o}<=0;
  end else begin
   a0<={vs,hs,de,rgb};a1<=a0;a2<=a1;a3<=a2;
   {vs_o,hs_o,de_o}<=a3[26:24];
   enable0<=de&&(|active[49:48])&&width>=104&&u<96&&v<{6'd0,rows};
   enable1<=enable0;enable2<=enable1;enable3<=enable2;
   data_o<=enable3?((dot3||bar3)?tint:24'h101822):a3[23:0];
  end
 end
 // Control bits above mask data while the pipeline fills after reset.
 always @(posedge pclk)begin
   line0<=line;line1<=line0;line2<=line1;line3<=line2;
   col0<=u[6:3];gx0<=u[2:0];gy0<=v[3:1];
   value0<=line==0?active[15:0]:line==1?active[31:16]:active[47:32];
   code1<=symbol(line0,col0,value0);gx1<=gx0;gy1<=gy0;
   bits2<=glyph(code1);gx2<=gx1;gy2<=gy1;
   dot3<=gx2>=2&&gx2<=6&&gy2<7&&bits2[34-(gy2*5+gx2-2)];
   bar3<=stripe2;
   stripe0<=u==0;stripe1<=stripe0;stripe2<=stripe1;
 end
endmodule
