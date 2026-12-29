`timescale 1ns/1ps
// PS status crosses to core; return safety also requires the core's separate
// ordered abort ACK and core AXI idle. No signal here proves MM2S retired.
module gb_core_safety(input wire clk,reset,input wire guard_fault,
 input wire capture_ready_ps,capture_retired_ps,capture_fault_ps,
 output wire capture_ready,capture_retired,external_fault);
 (* ASYNC_REG="TRUE" *) reg [1:0] ready=0,retired=0,failed=0;
 reg sticky=0;
 always @(posedge clk)begin
  if(reset)begin ready<=0;retired<=0;failed<=0;sticky<=0;end
  else begin ready<={ready[0],capture_ready_ps};retired<={retired[0],capture_retired_ps};
   failed<={failed[0],capture_fault_ps};if(failed[1])sticky<=1;
  end
 end
 assign external_fault=sticky|guard_fault;
 assign capture_ready=ready[1]&&!external_fault;
 assign capture_retired=retired[1];
endmodule
