`timescale 1ns/1ps
// Coherent bundled 32-bit snapshot with one in-flight toggle handshake.
// Both clocks run through common reset and until in-flight traffic drains.
// hold stops new submissions; idle confirms already submitted snapshot ack.
// In production constrain and sign off payload stability and synchronizers.
module snes_buttons_cdc_candidate(
 input wire reset_async,s_clk,m_clk,hold,
 input wire [15:0] buttons_p1,buttons_p2,
 output wire idle,output reg [15:0] m_buttons_p1,m_buttons_p2
);
 reg [31:0] snapshot,last_sent;reg req,ack;reg busy;
 (* ASYNC_REG="TRUE" *)reg [1:0] req_m,ack_s,srst,mrst;
 always @(posedge s_clk or posedge reset_async)if(reset_async)srst<=2'b11;else srst<={srst[0],1'b0};
 always @(posedge m_clk or posedge reset_async)if(reset_async)mrst<=2'b11;else mrst<={mrst[0],1'b0};
 assign idle=hold && !busy && !srst[1];
 always @(posedge s_clk or posedge srst[1])begin
  if(srst[1])begin snapshot<=0;last_sent<=0;req<=0;ack_s<=0;busy<=0;end
  else begin
   ack_s<={ack_s[0],ack};
   if(busy && ack_s[1]==req)begin busy<=0;last_sent<=snapshot;end
   else if(!busy && !hold && {buttons_p2,buttons_p1}!=last_sent)begin snapshot<={buttons_p2,buttons_p1};req<=~req;busy<=1;end
  end
 end
 always @(posedge m_clk or posedge mrst[1])begin
  if(mrst[1])begin req_m<=0;ack<=0;m_buttons_p1<=0;m_buttons_p2<=0;end
  else begin
   req_m<={req_m[0],req};
   if(req_m[1]!=ack)begin {m_buttons_p2,m_buttons_p1}<=snapshot;ack<=req_m[1];end
  end
 end
endmodule
