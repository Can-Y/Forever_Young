`timescale 1ns/1ps
// Observe a divided heartbeat from another clock domain. Loss of heartbeat is
// sticky until coordinated system reset. It never implies a transaction drain.
module sms_clock_watchdog #(parameter DIV_BITS=8, TIMEOUT_CYCLES=4095)(
 input wire ps_clk,mon_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 output reg fault,output wire ready);
 reg [DIV_BITS-1:0] divider;
 // Assert even when the monitored clock is stopped; release only after two
 // monitored-clock edges so all divider flops leave reset coherently.
 (* ASYNC_REG="TRUE" *) reg [1:0] mon_reset_sync;
 always @(posedge mon_clk or posedge reset)
  if(reset) mon_reset_sync<=2'b11;
  else mon_reset_sync<={mon_reset_sync[0],1'b0};
 (* ASYNC_REG="TRUE" *) reg [1:0] hb_sync;
 reg prev,seen;
 reg [31:0] age;
 always @(posedge mon_clk or posedge mon_reset_sync[1])
  if(mon_reset_sync[1])divider<=0;else divider<=divider+1'b1;
 always @(posedge ps_clk or posedge reset)begin
  if(reset)begin hb_sync<=0;prev<=0;seen<=0;age<=0;fault<=0;end
  else begin
   hb_sync<={hb_sync[0],divider[DIV_BITS-1]};
   if(hb_sync[1]!=prev)begin prev<=hb_sync[1];seen<=1;age<=0;end
   else if(age<TIMEOUT_CYCLES)age<=age+1'b1;
   else fault<=1;
  end
 end
 assign ready=seen&&!fault;
endmodule
