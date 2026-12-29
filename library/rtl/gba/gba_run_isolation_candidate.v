`timescale 1ns/1ps
// Model only. All evidence inputs must come from independently synchronized,
// stable hardware. This controller is not a PCAP authorization or a complete
// system drain proof. Never reset an AXI fence with transactions outstanding.
module gba_run_isolation_candidate #(parameter integer TIMEOUT=32)(
 input wire clk,reset,start_req,stop_req,id_ok,clock_ok,
 input wire core_idle,control_idle,vdma_stopped,cart_frozen,fault,
 output wire hold,quiesce,freeze,stop_vdma,running,stop_safe,failed
);
 localparam LOCKED=0, THAW=1, RUN=2, STOP=3, DRAIN=4, HELD=5, FAILED=6;
 reg [2:0] state=LOCKED;
 integer count=0;
 wire live=id_ok && clock_ok && !fault;
 wire ready=core_idle && control_idle && vdma_stopped;
 assign running=(state==RUN)&&!reset&&live;
 assign hold=reset || state!=RUN || !live;
 assign quiesce=hold;
 assign freeze=reset || state==LOCKED || state==DRAIN || state==HELD || state==FAILED || !live;
 assign stop_vdma=hold;
 assign stop_safe=!reset && state==HELD && ready && cart_frozen && live;
 assign failed=state==FAILED;
 always @(posedge clk) begin
  if(reset) begin state<=LOCKED;count<=0;end
  else case(state)
   LOCKED: begin count<=0; if(start_req && live && ready && cart_frozen) state<=THAW;end
   THAW: if(!live || !ready || stop_req) begin state<=FAILED;count<=0;end
         else if(!cart_frozen) begin state<=RUN;count<=0;end
         else if(count>=TIMEOUT-1) begin state<=FAILED;count<=0;end
         else count<=count+1;
   RUN: if(!live) begin state<=FAILED;count<=0;end
        else if(stop_req) begin state<=STOP;count<=0;end
   STOP: if(!live) begin state<=FAILED;count<=0;end
         else if(ready) begin state<=DRAIN;count<=0;end
         else if(count>=TIMEOUT-1) begin state<=FAILED;count<=0;end
         else count<=count+1;
   DRAIN: if(!live || !ready) begin state<=FAILED;count<=0;end
          else if(cart_frozen) begin state<=HELD;count<=0;end
          else if(count>=TIMEOUT-1) begin state<=FAILED;count<=0;end
          else count<=count+1;
   HELD: if(!live || !ready || !cart_frozen) begin state<=FAILED;count<=0;end
         else if(start_req) begin state<=THAW;count<=0;end
   FAILED: state<=FAILED;
   default: state<=FAILED;
  endcase
 end
endmodule
