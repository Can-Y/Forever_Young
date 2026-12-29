`timescale 1ns/1ps
// Experimental static capture transaction, generic geometry. Both reset inputs
// must assert from the same event; no runtime reset before writes retire.
// arm_req, frame_ack, abort_done are ctrl_clk levels held until their status
// handshake; arm_seen must first return low before issuing a new arm.
// Status levels are synchronized back to ctrl_clk. The PS/VDMA
// owner MUST assert frame_ack only after the actual S2MM frame completes and all
// DDR B responses retire; abort_done only after stopping/resetting S2MM, its
// FIFO, draining all writes and discarding the partial buffer. This module does
// not independently prove those external facts. Timeout/error -> system fault.
module gba_capture_transaction_registered #(parameter integer WIDTH=256,HEIGHT=224)(
 input wire ctrl_reset_in,cap_reset_in,ctrl_clk,cap_clk,
 input wire arm_req,frame_ack,abort_done,
 output wire arm_seen,frame_pending,abort_pending,capture_active,fault,
 input wire [23:0] s_data,input wire s_valid,s_sof,s_eol,output wire s_ready,
 input wire s_commit_valid,output wire s_commit_ready,input wire s_abort_req,output wire s_abort_ack,
 output wire [23:0] m_data,output wire m_valid,m_sof,m_eol,input wire m_ready
);
 localparam IDLE=0,WAIT_SOF=1,CAPTURE=2,WAIT_COMMIT=3,FRAME_HOLD=4,ABORT_HOLD=5,ABORT_RELEASE=6,END_MARKER=7;
 (* ASYNC_REG="TRUE" *) reg [1:0] ctrl_rst=2'b11,cap_rst=2'b11;
 (* ASYNC_REG="TRUE" *) reg [1:0] arms,acks,dones,seen_c,frame_c,abort_c,active_c,fault_c;
 reg [2:0] state;reg used,frame_latched,abort_latched,fault_latched;
 reg cap_active_registered=0;
 always @(posedge cap_clk or posedge cap_rst[1])
  if(cap_rst[1]) cap_active_registered<=0;
  else cap_active_registered <= (state==CAPTURE || state==WAIT_COMMIT);
 integer x,y;
 wire captured=(state==CAPTURE) || (state==WAIT_SOF && s_sof);
 wire data_xfer=s_valid && s_ready;
 // VDMA closes the current frame on the following SOF. The synthetic beat
 // must be accepted only with VDMA configured for one-frame stop; software
 // must verify it has halted and all writes retired before publishing.
 assign m_data=state==END_MARKER ? 24'b0 : s_data;assign m_sof=state==END_MARKER ? 1'b1 : s_sof;assign m_eol=state==END_MARKER ? 1'b0 : s_eol;
 // cap_rst asserts asynchronously and releases on cap_clk.  Do not feed the
 // control-domain combined reset directly into the cap-domain ready/valid path.
 assign m_valid=!cap_rst[1] && ((state==END_MARKER) || (!s_abort_req && captured && s_valid));
 assign s_ready=(cap_rst[1] || s_abort_req) ? 1'b0 : (state==IDLE ? 1'b1 : state==WAIT_SOF ? (s_sof?m_ready:1'b1) : state==CAPTURE ? m_ready : 1'b0);
 assign s_commit_ready=!cap_rst[1] && !s_abort_req && (state==IDLE || state==WAIT_SOF || state==WAIT_COMMIT);
 assign s_abort_ack=!cap_rst[1] && (state==ABORT_HOLD || state==ABORT_RELEASE) && dones[1] && s_abort_req;
 assign arm_seen=seen_c[1];assign frame_pending=frame_c[1];assign abort_pending=abort_c[1];assign capture_active=active_c[1];assign fault=fault_c[1];
 always @(posedge ctrl_clk or posedge ctrl_reset_in)if(ctrl_reset_in)ctrl_rst<=2'b11;else ctrl_rst<={ctrl_rst[0],1'b0};
 always @(posedge cap_clk or posedge cap_reset_in)if(cap_reset_in)cap_rst<=2'b11;else cap_rst<={cap_rst[0],1'b0};
 // Preserve asynchronous assertion while releasing each state register only
 // through its own domain's synchronized reset pipeline.
 always @(posedge ctrl_clk or posedge ctrl_rst[1])begin
  if(ctrl_rst[1])begin seen_c<=0;frame_c<=0;abort_c<=0;active_c<=0;fault_c<=0;end
  else begin seen_c<={seen_c[0],used};frame_c<={frame_c[0],frame_latched};abort_c<={abort_c[0],abort_latched};active_c<={active_c[0],cap_active_registered};fault_c<={fault_c[0],fault_latched};end
 end
 always @(posedge cap_clk or posedge cap_rst[1])begin
  if(cap_rst[1])begin arms<=0;acks<=0;dones<=0;state<=IDLE;used<=0;frame_latched<=0;abort_latched<=0;fault_latched<=0;x<=0;y<=0;end
  else begin
   arms<={arms[0],arm_req};acks<={acks[0],frame_ack};dones<={dones[0],abort_done};
   if(!arms[1] && state==IDLE)used<=0;
   case(state)
    IDLE:begin
     if(s_abort_req)begin abort_latched<=1;state<=ABORT_HOLD;end
     else if(arms[1] && !used && !acks[1] && !dones[1] && !fault_latched)begin used<=1;state<=WAIT_SOF;end
    end
    WAIT_SOF:begin
     if(s_abort_req)begin abort_latched<=1;state<=ABORT_HOLD;end
     else if(data_xfer && s_sof)begin
      if(s_eol!=(WIDTH==1))begin fault_latched<=1;abort_latched<=1;state<=ABORT_HOLD;end
      else if(WIDTH==1 && HEIGHT==1)state<=WAIT_COMMIT;
      else begin x<=WIDTH==1?0:1;y<=WIDTH==1?1:0;state<=CAPTURE;end
     end
    end
    CAPTURE:begin
     if(s_abort_req)begin abort_latched<=1;state<=ABORT_HOLD;end
     else if(data_xfer)begin
      if(s_sof || (s_eol!=(x==WIDTH-1)))begin fault_latched<=1;abort_latched<=1;state<=ABORT_HOLD;end
      else if(x==WIDTH-1)begin x<=0;if(y==HEIGHT-1)state<=WAIT_COMMIT;else y<=y+1;end
      else x<=x+1;
     end
    end
    WAIT_COMMIT:begin
     if(s_abort_req)begin abort_latched<=1;state<=ABORT_HOLD;end
     else if(s_valid)begin fault_latched<=1;abort_latched<=1;state<=ABORT_HOLD;end
     else if(s_commit_valid && s_commit_ready)state<=END_MARKER;
    end
    END_MARKER:if(m_ready)begin if(s_abort_req)begin abort_latched<=1;state<=ABORT_HOLD;end else begin frame_latched<=1;state<=FRAME_HOLD;end end
    FRAME_HOLD:if(s_abort_req)begin frame_latched<=0;abort_latched<=1;state<=ABORT_HOLD;end
               else if(acks[1])begin frame_latched<=0;state<=IDLE;end
    ABORT_HOLD:if(dones[1])state<=ABORT_RELEASE;
    ABORT_RELEASE:if(!s_abort_req)begin abort_latched<=0;if(!dones[1])state<=IDLE;end
    default:begin fault_latched<=1;abort_latched<=1;state<=ABORT_HOLD;end
   endcase
  end
 end
endmodule
