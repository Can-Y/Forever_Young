// Experimental normal-speed CE phase generator, matching speedcontrol.vhd
// when hold=0. It intentionally does not implement fast-forward, SDRAM
// refresh or MiSTer's savestate pause state machine. hold must be synchronous
// and stable around the falling edge. Request timing relative to the real GB
// CPU read phase has not yet been verified.
module gb_phase_stall(
 input wire clk, input wire reset, input wire hold,
 output reg ce=0, output reg ce_n=0, output reg ce_2x=0,
 output reg [2:0] phase=0
);
 always @(negedge clk) begin
   if(reset) begin ce<=0;ce_n<=0;ce_2x<=0;phase<=0;end
   else begin
     ce<=0;ce_n<=0;ce_2x<=0;
     if(!hold) begin
       phase<=phase+1'b1;
       if(phase==0) ce<=1;
       if(phase==4) ce_n<=1;
       if(phase[1:0]==0) ce_2x<=1;
     end
   end
 end
endmodule
