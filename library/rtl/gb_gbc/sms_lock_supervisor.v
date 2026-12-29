`timescale 1ns/1ps
// PS-clock supervisor. The only reset input must be the coordinated full
// system reset. After initial stable lock, losing lock latches a fault and
// does not reset outstanding core/AXI state. PS must perform full recovery.
module sms_lock_supervisor(input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire locked,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire boot_reset,
 output wire ready,output reg fault);
 (* ASYNC_REG="TRUE" *) reg [1:0] locked_sync=0;
 reg initialized=0;reg [3:0] stable=0;
 always @(posedge clk or posedge reset)begin
  if(reset)begin locked_sync<=0;initialized<=0;stable<=0;fault<=0;end
  else begin
   locked_sync<={locked_sync[0],locked};
   if(!initialized)begin
    if(!locked_sync[1])stable<=0;
    else if(stable==15)initialized<=1;
    else stable<=stable+1'b1;
   end else if(!locked_sync[1])fault<=1;
  end
 end
 assign boot_reset=reset||!initialized;
 assign ready=initialized&&!fault&&locked_sync[1];
endmodule
