`timescale 1ns/1ps
// Startup candidate: unhealthy until an edge is observed; runtime loss latches fault.
// Experimental clock-presence monitor. DIV_BIT and TIMEOUT require selection
// from actual minimum/maximum clock frequencies, synchronizer latency and
// metastability margin; not a frequency or phase correctness measurement.
module gba_clock_watchdog #(parameter DIV_BIT=4, TIMEOUT=64)(
 input wire ref_clk,source_clk,reset,clear_fault,output wire healthy,output reg fault
);
 localparam AGE_BITS=$clog2(TIMEOUT+1);
 reg [DIV_BIT:0] divider=0;
 always @(posedge source_clk) divider<=divider+1'b1;
 (* ASYNC_REG="TRUE" *) reg [1:0] sampled=0;
 reg last=0,seen=0;reg [AGE_BITS-1:0] age=0;
 assign healthy=seen && !fault;
 always @(posedge ref_clk) begin
  if(reset) begin sampled<=0;last<=0;seen<=0;age<=0;fault<=0;end
  else begin
   sampled<={sampled[0],divider[DIV_BIT]};
   if(sampled[1]!=last)begin last<=sampled[1];age<=0;seen<=1;end
   else if(age<TIMEOUT)age<=age+1'b1;
   if(seen && age==TIMEOUT-1 && sampled[1]==last)fault<=1;
   else if(clear_fault && seen && age<TIMEOUT-1)fault<=0;
  end
 end
endmodule
