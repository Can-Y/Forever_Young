`timescale 1ns/1ps
// PS-clock supervisor. The only reset input must be the coordinated full
// system reset. After initial stable lock, losing lock latches a fault and
// does not reset outstanding core/AXI state. PS must perform full recovery.
module sms_lock_supervisor(input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire locked,output wire lock_live,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output reg boot_reset=1,
 output wire ready,output reg fault);
 (* ASYNC_REG="TRUE" *) reg [1:0] locked_sync=0;
 reg [3:0] stable=0;
 always @(posedge clk) locked_sync<={locked_sync[0],locked};
 assign lock_live=locked_sync[1];
 always @(posedge clk or posedge reset)begin
  if(reset)begin boot_reset<=1;stable<=0;fault<=0;end
  else begin
   if(boot_reset)begin
    if(!locked_sync[1])stable<=0;
    else if(stable==15)boot_reset<=0;
    else stable<=stable+1'b1;
   end else if(!locked_sync[1])fault<=1;
  end
 end
 assign ready=!boot_reset&&!fault&&locked_sync[1];
endmodule
