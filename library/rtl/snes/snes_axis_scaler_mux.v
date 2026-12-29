`timescale 1ns/1ps
// Verilog wrapper for Vivado module-reference support. Bit 30 enables scaling.
module snes_axis_scaler_mux(
 input wire clk,resetn,input wire [31:0] cart_ctl,
 input wire [23:0] s_tdata,input wire s_tuser,s_tlast,s_tvalid,output wire s_tready,
 output wire [23:0] m_tdata,output wire m_tuser,m_tlast,m_tvalid,input wire m_tready,
 output wire fault,video_resetn
);
 (* ASYNC_REG="TRUE" *) reg mode_meta,mode_sync;
 reg mode_old;
 reg [5:0] reset_count;
 wire [23:0] scaled_data;wire scaled_user,scaled_last,scaled_valid,scaled_ready,scaled_fault;
 always @(posedge clk)begin
  if(!resetn)begin mode_meta<=0;mode_sync<=0;mode_old<=0;reset_count<=0;end
  else begin
   mode_meta<=cart_ctl[30];mode_sync<=mode_meta;mode_old<=mode_sync;
   if(mode_sync!=mode_old)reset_count<=6'd32;
   else if(reset_count!=0)reset_count<=reset_count-1'b1;
  end
 end
 assign video_resetn=resetn && reset_count==0 && mode_sync==mode_old;
 axis_bilinear #(.IN_WIDTH(256),.IN_HEIGHT(224)) scaler(clk,!video_resetn,s_tdata,s_tuser,s_tlast,
                      s_tvalid && mode_sync,scaled_ready,scaled_data,scaled_user,
                      scaled_last,scaled_valid,m_tready && mode_sync,scaled_fault);
 assign s_tready=video_resetn && (mode_sync?scaled_ready:m_tready);
 assign m_tdata=mode_sync?scaled_data:s_tdata;
 assign m_tuser=mode_sync?scaled_user:s_tuser;
 assign m_tlast=mode_sync?scaled_last:s_tlast;
 assign m_tvalid=video_resetn && (mode_sync?scaled_valid:s_tvalid);
 assign fault=mode_sync && scaled_fault;
endmodule
