`timescale 1ns/1ps
// Experiment only: game_enable and full_select must remain stable while the
// display DMA is running. Stop and drain DMA before changing either control.
// They must originate from separately allocated, documented control signals.
module nes_scaler_modes_candidate #(
 parameter integer IN_WIDTH=256,IN_HEIGHT=240,SCALE=4,
 parameter integer OUT_WIDTH=1920,OUT_HEIGHT=1080
)(input wire clk,resetn,game_enable,full_select,
 input wire [23:0] s_tdata,input wire s_tuser,s_tlast,s_tvalid,output wire s_tready,
 output wire [23:0] m_tdata,output wire m_tuser,m_tlast,m_tvalid,input wire m_tready,
 output wire fault,video_resetn);
 (* ASYNC_REG="TRUE" *) reg [1:0] meta,sync;
 reg [1:0] old;reg [5:0] reset_count;
 wire enabled=sync[1],full=sync[0];
 wire [23:0] full_data,center_data;
 wire full_user,full_last,full_valid,full_ready,full_fault;
 wire center_user,center_last,center_valid,center_ready,center_fault;
 always @(posedge clk) begin
  if(!resetn) begin meta<=0;sync<=0;old<=0;reset_count<=0;end
  else begin
   meta<={game_enable,full_select};sync<=meta;old<=sync;
   if(sync!=old)reset_count<=6'd32;
   else if(reset_count!=0)reset_count<=reset_count-1'b1;
  end
 end
 assign video_resetn=resetn && reset_count==0 && sync==old;
 axis_bilinear #(.IN_WIDTH(IN_WIDTH),.IN_HEIGHT(IN_HEIGHT),.OUT_WIDTH(OUT_WIDTH),.OUT_HEIGHT(OUT_HEIGHT)) full_scaler(
  clk,!video_resetn,s_tdata,s_tuser,s_tlast,s_tvalid&&enabled&&full,full_ready,
  full_data,full_user,full_last,full_valid,m_tready&&enabled&&full,full_fault);
 gb_axis_integer_center #(.IN_WIDTH(IN_WIDTH),.IN_HEIGHT(IN_HEIGHT),.SCALE(SCALE),.OUT_WIDTH(OUT_WIDTH),.OUT_HEIGHT(OUT_HEIGHT)) center_scaler(
  clk,!video_resetn,s_tdata,s_tuser,s_tlast,s_tvalid&&enabled&&!full,center_ready,
  center_data,center_user,center_last,center_valid,m_tready&&enabled&&!full,center_fault);
 assign s_tready=video_resetn&&(enabled?(full?full_ready:center_ready):m_tready);
 assign m_tdata=enabled?(full?full_data:center_data):s_tdata;
 assign m_tuser=enabled?(full?full_user:center_user):s_tuser;
 assign m_tlast=enabled?(full?full_last:center_last):s_tlast;
 assign m_tvalid=video_resetn&&(enabled?(full?full_valid:center_valid):s_tvalid);
 assign fault=enabled&&(full?full_fault:center_fault);
endmodule
