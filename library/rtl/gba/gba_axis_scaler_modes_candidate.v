`timescale 1ns/1ps
// Diagnostic candidate: bit30 selects GBA video; bit29 selects full stretch.
// Otherwise the GBA frame is integer-scaled and centered in the 1080p raster.
module gba_axis_scaler_mux(
 input wire clk,resetn,input wire [31:0] cart_ctl,
 input wire [23:0] s_tdata,input wire s_tuser,s_tlast,s_tvalid,output wire s_tready,
 output wire [23:0] m_tdata,output wire m_tuser,m_tlast,m_tvalid,input wire m_tready,
 output wire fault,video_resetn,
 output reg [1:0] status_mode,output reg status_ready
);
 (* ASYNC_REG="TRUE" *) reg [1:0] mode_meta,mode_sync;
 reg [1:0] mode_old;reg [5:0] reset_count;
 wire [23:0] full_data,center_data;
 wire full_user,full_last,full_valid,full_ready,full_fault;
 wire center_user,center_last,center_valid,center_ready,center_fault;
 wire enabled=mode_sync[1],full=mode_sync[0];
 always @(posedge clk)begin
  if(!resetn)begin mode_meta<=0;mode_sync<=0;mode_old<=0;reset_count<=0;end
  else begin
   mode_meta<=cart_ctl[30:29];mode_sync<=mode_meta;mode_old<=mode_sync;
   if(mode_sync!=mode_old)reset_count<=6'd32;
   else if(reset_count!=0)reset_count<=reset_count-1'b1;
  end
 end
 assign video_resetn=resetn && reset_count==0 && mode_sync==mode_old;
 // These status signals originate in the pixel domain; mode is held stable
 // until reset completes so a separate CDC observer can acknowledge it.
 always @(posedge clk)begin
  if(!resetn)begin status_mode<=0;status_ready<=0;end
  else begin status_ready<=video_resetn;if(video_resetn)status_mode<=mode_sync;end
 end
 axis_bilinear #(.IN_WIDTH(240),.IN_HEIGHT(160)) scaler(clk,!video_resetn,s_tdata,s_tuser,s_tlast,
  s_tvalid && enabled && full,full_ready,full_data,full_user,full_last,full_valid,m_tready && enabled && full,full_fault);
 gb_axis_integer_center #(.IN_WIDTH(240),.IN_HEIGHT(160),.SCALE(6)) centered(clk,!video_resetn,s_tdata,s_tuser,s_tlast,
  s_tvalid && enabled && !full,center_ready,center_data,center_user,center_last,center_valid,m_tready && enabled && !full,center_fault);
 assign s_tready=video_resetn && (enabled?(full?full_ready:center_ready):m_tready);
 assign m_tdata=enabled?(full?full_data:center_data):s_tdata;
 assign m_tuser=enabled?(full?full_user:center_user):s_tuser;
 assign m_tlast=enabled?(full?full_last:center_last):s_tlast;
 assign m_tvalid=video_resetn && (enabled?(full?full_valid:center_valid):s_tvalid);
 assign fault=enabled && (full?full_fault:center_fault);
endmodule

