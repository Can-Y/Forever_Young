`timescale 1ns/1ps
// Active-high timing inputs for AXI4-Stream to Video Out (PG044).
// reset must already be synchronized to pix_clk.
module neo_hdmi_timing #(
 parameter integer H_ACTIVE=640,H_FP=16,H_SYNC=96,H_BP=48,
 parameter integer V_ACTIVE=480,V_FP=10,V_SYNC=2,V_BP=33
)(
 input wire pix_clk,reset,
 output wire hs,vs,hblank,vblank,active
);
 localparam integer H_TOTAL=H_ACTIVE+H_FP+H_SYNC+H_BP;
 localparam integer V_TOTAL=V_ACTIVE+V_FP+V_SYNC+V_BP;
 localparam integer HW=(H_TOTAL<=1)?1:$clog2(H_TOTAL);
 localparam integer VW=(V_TOTAL<=1)?1:$clog2(V_TOTAL);
 reg [HW-1:0] x;
 reg [VW-1:0] y;
 assign hblank=(x>=H_ACTIVE);
 assign vblank=(y>=V_ACTIVE);
 assign active=!hblank && !vblank;
 assign hs=(x>=H_ACTIVE+H_FP)&&(x<H_ACTIVE+H_FP+H_SYNC);
 assign vs=(y>=V_ACTIVE+V_FP)&&(y<V_ACTIVE+V_FP+V_SYNC);
 always @(posedge pix_clk) begin
  if(reset) begin x<=0; y<=0; end
  else if(x==H_TOTAL-1) begin
   x<=0;
   if(y==V_TOTAL-1) y<=0; else y<=y+1'b1;
  end else x<=x+1'b1;
 end
endmodule
