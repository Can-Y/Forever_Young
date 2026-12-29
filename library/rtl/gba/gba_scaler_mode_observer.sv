`timescale 1ns/1ps
// Candidate status for a scaler whose pix_mode/pix_ready are registered in the
// pixel domain. The mode bus is held until ready drops and new mode settles.
// A changed request requires a witnessed not-ready->ready transition and a
// live pixel heartbeat; synchronization alone does not prove clock integrity.
module gba_scaler_mode_observer #(
 parameter integer HEARTBEAT_BITS=8,
 parameter integer TIMEOUT_CYCLES=10000
)(
 input wire pix_clk, pix_resetn, input wire [1:0] pix_mode, input wire pix_ready,
 input wire ctrl_clk, ctrl_reset, input wire [1:0] request,
 output wire [31:0] status
);
 localparam integer CW=(TIMEOUT_CYCLES<2)?1:$clog2(TIMEOUT_CYCLES+1);
 reg [HEARTBEAT_BITS-1:0] hb_count=0;reg hb=0;
 always @(posedge pix_clk)begin
  if(!pix_resetn)begin hb_count<=0;hb<=0;end
  else begin hb_count<=hb_count+1'b1;if(&hb_count)hb<=~hb;end
 end
 (* ASYNC_REG="TRUE" *) reg [1:0] hb_sync=0,ready_sync=0;
 (* ASYNC_REG="TRUE" *) reg [1:0] mode_meta=0,mode_sync=0;
 // Assertion must invalidate the status even if the pixel clock is stopped;
 // release requires two control-clock edges.
 (* ASYNC_REG="TRUE" *) reg [1:0] pix_reset_released=0;
 always @(posedge ctrl_clk or negedge pix_resetn)
  if(!pix_resetn)pix_reset_released<=0;
  else pix_reset_released<={pix_reset_released[0],1'b1};
 reg hb_last=0,alive=0,wait_low=1,ack=0;reg [1:0] requested=0;
 reg [CW-1:0] age=0;
 always @(posedge ctrl_clk)begin
  if(ctrl_reset||!pix_reset_released[1])begin hb_sync<=0;ready_sync<=0;mode_meta<=0;mode_sync<=0;hb_last<=0;alive<=0;wait_low<=1;ack<=0;requested<=0;age<=0;end
  else begin
   hb_sync<={hb_sync[0],hb};ready_sync<={ready_sync[0],pix_ready};mode_meta<=pix_mode;mode_sync<=mode_meta;
   if(hb_sync[1]!=hb_last)begin hb_last<=hb_sync[1];age<=0;alive<=1;end
   else if(age<TIMEOUT_CYCLES)begin age<=age+1'b1;if(age==TIMEOUT_CYCLES-1)alive<=0;end
   if(request!=requested)begin requested<=request;wait_low<=1;ack<=0;end
   else if(!alive)begin wait_low<=1;ack<=0;end
   else if(!ready_sync[1])begin wait_low<=0;ack<=0;end
   else if(!wait_low && mode_sync==requested)ack<=1;
   else ack<=0;
  end
 end
 assign status={16'h4753,12'b0,(alive && pix_reset_released[1]),mode_sync,(ack && pix_reset_released[1])};
endmodule
