`timescale 1ns/1ps
// Guard status crosses into PS domain. Idle is informative only: PS must stop
// the producer before using it as a drain observation.
module gb_ps_status(input wire clk,reset,input wire guard_fault_async,guard_idle_async,
 output wire guard_fault,guard_idle);
 (* ASYNC_REG="TRUE" *) reg [1:0] faults=0,idles=0;
 always @(posedge clk or posedge reset)begin
  if(reset)begin faults<=0;idles<=0;end
  else begin faults<={faults[0],guard_fault_async};idles<={idles[0],guard_idle_async};end
 end
 assign guard_fault=faults[1];assign guard_idle=idles[1];
endmodule
