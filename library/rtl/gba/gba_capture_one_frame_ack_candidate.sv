`timescale 1ns/1ps
// Independent experiment. All signals are synchronous to clk. request is a
// level held throughout a desired capture; it must go low before rearming.
// commit_ack means the ordered COMMIT token was accepted by the CDC, NOT
// that VDMA writes completed or the frame may be displayed.
module gba_capture_one_frame(
 input wire clk,reset,request,pixel_we,input wire [15:0] pixel_addr,
 input wire commit_valid,commit_ready,abort_req,abort_ack,source_fault,monitor_fault,
 output reg capture_enable,output wire busy,output reg fault
);
 localparam IDLE=0,WAIT_SOF=1,ACTIVE=2,WAIT_COMMIT=3,WAIT_ABORT=4,FAILED=5;
 reg [2:0] state;reg armed,seen_abort,startup_abort_used,startup_complete;
 assign busy=state!=IDLE;
 always @(posedge clk) begin
  if(reset)begin state<=IDLE;armed<=0;seen_abort<=0;capture_enable<=0;fault<=0;startup_abort_used<=0;startup_complete<=0;end
  else begin
   if(!request)armed<=1;
   if(source_fault || monitor_fault)begin capture_enable<=0;fault<=1;state<=FAILED;end
   else case(state)
    IDLE:begin capture_enable<=0;seen_abort<=0;if(request && armed)begin armed<=0;capture_enable<=1;state<=WAIT_SOF;end end
    WAIT_SOF:if(pixel_we && pixel_addr==0)state<=ACTIVE;
             else if(!request)begin capture_enable<=0;state<=IDLE;end
    ACTIVE:if(abort_req)begin
            capture_enable<=0;seen_abort<=1;
            if(startup_complete || startup_abort_used)begin fault<=1;state<=FAILED;end
            else begin
             startup_abort_used<=1;
             // ACK may coincide with the first observed abort.  In that
             // cycle the producer can legally retire its request, so the
             // gate must not wait for that already-consumed event.
             if(abort_ack)begin seen_abort<=0;state<=IDLE;end
             else state<=WAIT_ABORT;
            end
           end
           else if(pixel_we && pixel_addr==38399)begin capture_enable<=0;state<=WAIT_COMMIT;end
           else if(!request)begin capture_enable<=0;seen_abort<=0;state<=WAIT_ABORT;end
    WAIT_COMMIT:begin
       if(abort_req)begin
        if(abort_ack)begin seen_abort<=0;state<=IDLE;end
        else begin seen_abort<=1;state<=WAIT_ABORT;end
       end
       else if(commit_valid && commit_ready)begin startup_complete<=1;state<=IDLE;end
    end
    WAIT_ABORT:begin
       if(abort_req)seen_abort<=1;
       if((seen_abort || abort_req) && abort_req && abort_ack)begin seen_abort<=0;state<=IDLE;end
    end
    default:begin capture_enable<=0;fault<=1;state<=FAILED;end
   endcase
  end
 end
endmodule
