`timescale 1ns/1ps
// Experimental frame-transaction CDC. One common async reset MUST assert to
// both domains; unilateral reset and use before both domains rejoin are unsafe.
// Consumer writes pixels to an unpublished buffer and publishes ONLY on COMMIT.
// ABORT is an ordered FIFO token: ack means consumer discarded that buffer.
// The producer must issue COMMIT only after geometry validation, and must hold
// AXIS/commit payload stable until ready. This is not an existing shell ABI.
module sms_video_cdc_xpm #(parameter ADDR_BITS=4)(
 input wire reset_async,input wire s_clk,m_clk,
 input wire [23:0] s_data,input wire s_sof,s_eol,s_valid,output wire s_ready,
 input wire s_commit_valid,output wire s_commit_ready,
 input wire s_abort_req,output wire s_abort_ack,
 output wire [23:0] m_data,output wire m_sof,m_eol,m_valid,input wire m_ready,
 output wire m_commit_valid,input wire m_commit_ready,
 output reg m_abort_req,input wire m_abort_ack,output wire m_discard_reset
);
 localparam DEPTH=(1<<ADDR_BITS);
 localparam [1:0] DATA=0,COMMIT=1,ABORT=2;
 (* ASYNC_REG="TRUE" *) reg [1:0] srst_pipe,mrst_pipe,mup_s,sup_m,ack_s;
 reg s_up,m_up,ack_toggle;
 wire srst=srst_pipe[1],mrst=mrst_pipe[1];
 wire full,empty,wr_busy,rd_busy;wire [27:0] word_out;wire push,pop;wire [27:0] word_in;
 always @(posedge s_clk or posedge reset_async) if(reset_async)srst_pipe<=2'b11;else srst_pipe<={srst_pipe[0],1'b0};
 always @(posedge m_clk or posedge reset_async) if(reset_async)mrst_pipe<=2'b11;else mrst_pipe<={mrst_pipe[0],1'b0};
 always @(posedge s_clk or posedge srst)if(srst)begin s_up<=0;mup_s<=0;ack_s<=0;end else begin s_up<=!wr_busy;mup_s<={mup_s[0],m_up};ack_s<={ack_s[0],ack_toggle};end
 always @(posedge m_clk or posedge mrst)if(mrst)begin m_up<=0;sup_m<=0;end else begin m_up<=!rd_busy;sup_m<={sup_m[0],s_up};end
 wire s_live=!srst && !wr_busy && mup_s[1],m_live=!mrst && !rd_busy && sup_m[1];
 xpm_fifo_async #(.FIFO_MEMORY_TYPE("distributed"),.FIFO_WRITE_DEPTH(DEPTH),.WRITE_DATA_WIDTH(28),.READ_DATA_WIDTH(28),.READ_MODE("fwft"),.FIFO_READ_LATENCY(0),.CDC_SYNC_STAGES(2),.USE_ADV_FEATURES("0000"),.PROG_FULL_THRESH(10),.PROG_EMPTY_THRESH(10),.SIM_ASSERT_CHK(1)) fifo_inst(
 .rst(srst),.sleep(1'b0),.wr_clk(s_clk),.wr_en(push),.din(word_in),.full(full),.wr_rst_busy(wr_busy),.rd_clk(m_clk),.rd_en(pop),.dout(word_out),.empty(empty),.rd_rst_busy(rd_busy),.injectsbiterr(1'b0),.injectdbiterr(1'b0),.prog_full(),.wr_data_count(),.overflow(),.almost_full(),.wr_ack(),.prog_empty(),.rd_data_count(),.underflow(),.almost_empty(),.data_valid(),.sbiterr(),.dbiterr());
 reg [1:0] state;localparam RUN=0,MARK=1,WAIT_ACK=2,WAIT_RELEASE=3;reg ack_base;
 // During an abort, consume/discard any beat already held by the producer.
 assign s_ready=s_live && ((state==WAIT_RELEASE && !s_abort_req) ? 1'b0 : ((state!=RUN || s_abort_req) ? 1'b1 : !full));
 assign s_commit_ready=s_live && state==RUN && !s_abort_req && !s_valid && !full;
 assign s_abort_ack=(state==WAIT_RELEASE) && s_abort_req;
 wire data_push=state==RUN && !s_abort_req && s_valid && s_ready;
 wire commit_push=s_commit_valid && s_commit_ready;
 wire abort_push=state==MARK && !full && s_live;
 assign push=data_push || commit_push || abort_push;
 assign word_in=abort_push ? {ABORT,26'b0} : commit_push ? {COMMIT,26'b0} : {DATA,s_sof,s_eol,s_data};
 always @(posedge s_clk or posedge srst)begin
  if(srst)begin state<=RUN;ack_base<=0;end
  else begin
   case(state)
    RUN:if(s_live && s_abort_req)begin ack_base<=ack_s[1];state<=MARK;end
    MARK:if(abort_push)state<=WAIT_ACK;
    WAIT_ACK:if(ack_s[1]!=ack_base)state<=WAIT_RELEASE;
    WAIT_RELEASE:if(!s_abort_req)state<=RUN;
   endcase
  end
 end
 wire available=m_live && !empty && !m_abort_req;
 assign m_data=word_out[23:0];assign m_eol=word_out[24];assign m_sof=word_out[25];
 assign m_valid=available && word_out[27:26]==DATA;
 assign m_commit_valid=available && word_out[27:26]==COMMIT;
 assign m_discard_reset=reset_async || mrst || rd_busy || !sup_m[1];
 wire token_abort=available && word_out[27:26]==ABORT;
 assign pop=(m_valid && m_ready)||(m_commit_valid && m_commit_ready)||token_abort;
 always @(posedge m_clk or posedge mrst)begin
  if(mrst)begin m_abort_req<=0;ack_toggle<=0;end
  else begin
   if(token_abort)m_abort_req<=1;
   if(m_abort_req && m_abort_ack)begin m_abort_req<=0;ack_toggle<=~ack_toggle;end
  end
 end
endmodule
