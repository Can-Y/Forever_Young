// Single-clock LCD pixel to AXI Stream experiment. The producer must freeze
// before its next pixel whenever hold is high; no CDC is performed here.
module gb_video_axis #(parameter WIDTH=160, HEIGHT=144)(
 input wire clk,reset,pixel_valid,frame_start,dmg_mode,
 input wire [14:0] pixel,
 input wire [1:0] dmg_pixel,
 output wire hold,
 output reg m_valid,
 input wire m_ready,
 output reg [23:0] m_data,
 output reg m_user,m_last
);
 localparam XBITS=(WIDTH<=2)?1:$clog2(WIDTH);
 localparam YBITS=(HEIGHT<=2)?1:$clog2(HEIGHT);
 reg [XBITS-1:0] x;
 reg [YBITS-1:0] y;
 reg armed;
 wire [7:0] gray=(dmg_pixel==0) ? 8'd252 : (dmg_pixel==1) ? 8'd168 : (dmg_pixel==2) ? 8'd96 : 8'd0;
 assign hold=m_valid && !m_ready;
 always @(posedge clk) begin
   if(reset) begin
     x<=0; y<=0; armed<=0; m_valid<=0; m_data<=0; m_user<=0; m_last<=0;
   end else begin
     if(m_valid && m_ready) m_valid<=0;
     if(frame_start) begin x<=0; y<=0; armed<=1; end
     if(pixel_valid && !hold && (armed || frame_start)) begin
       m_valid<=1;
       m_data<=dmg_mode ? {gray,gray,gray} : {{pixel[4:0],pixel[4:2]},{pixel[9:5],pixel[9:7]},{pixel[14:10],pixel[14:12]}};
       m_user<=frame_start || (x==0 && y==0);
       m_last<=!frame_start && (x==WIDTH-1);
       if(frame_start) begin
         if(WIDTH==1) begin x<=0; y<=1; end else x<=1;
       end else if(x==WIDTH-1) begin
         x<=0;
         if(y==HEIGHT-1) begin y<=0; armed<=0; end else y<=y+1'b1;
       end else x<=x+1'b1;
     end
   end
 end
endmodule
