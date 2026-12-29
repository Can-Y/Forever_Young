`timescale 1ns/1ps
module snes_ordered_stop_wide_repeat_v2 #(parameter integer DATA_WIDTH=8)(input reset_async,s_clk,m_clk,stop_request,s_valid,input[DATA_WIDTH-1:0] s_data,input m_ready,output s_ready,m_valid,output[DATA_WIDTH-1:0] m_data,output stop_ack,fault);
// Isolated ordering experiment. Producer must stop offering fresh work while
// request is held. ACK proves this channel's marker reached its consumer,
// not AXI response retirement or another channel's state.
localparam RUN=0,MARK=1,WAIT_ACK=2,HOLD=3,FAILED=4;
reg[2:0] state;reg ack_toggle,ack_base;(* ASYNC_REG="TRUE" *)reg[1:0] ack_sync;
(* ASYNC_REG="TRUE" *)reg[1:0] s_rst,m_rst;
always @(posedge s_clk or posedge reset_async)if(reset_async)s_rst<=2'b11;else s_rst<={s_rst[0],1'b0};
always @(posedge m_clk or posedge reset_async)if(reset_async)m_rst<=2'b11;else m_rst<={m_rst[0],1'b0};
wire fr,fv,marker,fifo_ready;wire[DATA_WIDTH:0] out_data;
snes_async_channel #(.WIDTH(DATA_WIDTH+1),.DEPTH(16)) fifo(.reset_async(reset_async),.s_clk(s_clk),.s_data(state==MARK?{1'b1,{DATA_WIDTH{1'b0}}}:{1'b0,s_data}),.s_valid(state==RUN?s_valid:state==MARK),.s_ready(fr),.m_clk(m_clk),.m_data(out_data),.m_valid(fv),.m_ready(fifo_ready),.s_live(),.m_live());
assign s_ready=state==RUN&&fr;
assign marker=fv&&out_data[DATA_WIDTH];
assign m_valid=fv&&!out_data[DATA_WIDTH];assign m_data=out_data[DATA_WIDTH-1:0];
assign fifo_ready=marker?1'b1:m_ready;
assign stop_ack=state==HOLD&&stop_request&&!s_valid;
assign fault=state==FAILED;
always @(posedge m_clk or posedge m_rst[1])if(m_rst[1])ack_toggle<=0;else if(marker&&fifo_ready)ack_toggle<=~ack_toggle;
always @(posedge s_clk or posedge s_rst[1])begin
 if(s_rst[1])begin state<=RUN;ack_sync<=0;ack_base<=0;end
 else begin
  ack_sync<={ack_sync[0],ack_toggle};
  case(state)
   RUN:if(stop_request&&!s_valid)begin ack_base<=ack_sync[1];state<=MARK;end
   MARK:if(!stop_request)state<=FAILED;else if(fr)state<=WAIT_ACK;
   WAIT_ACK:if(!stop_request)state<=FAILED;else if(ack_sync[1]!=ack_base)state<=HOLD;
   // Only a completed marker reaches HOLD. A normal release may rearm the
   // channel; revocation before the marker is acknowledged stays a fault.
   HOLD:if(!stop_request)state<=RUN;else if(s_valid)state<=FAILED;
   default:state<=FAILED;
  endcase
 end
end
endmodule
