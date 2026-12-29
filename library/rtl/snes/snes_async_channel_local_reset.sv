`timescale 1ns/1ps
// One ordered ready/valid channel across unrelated clocks. reset_async must
// assert together for both sides; never reset this channel while data or AXI
// transactions are live. The shell must independently block new requests,
// drain both sides, confirm isolation, then reset. Resetting does not drain.
module snes_async_channel #(parameter WIDTH=8, parameter DEPTH=16)(
 input wire reset_async,input wire s_clk,input wire [WIDTH-1:0] s_data,input wire s_valid,output wire s_ready,
 input wire m_clk,output wire [WIDTH-1:0] m_data,output wire m_valid,input wire m_ready,
 output wire s_live,m_live
);
 (* ASYNC_REG="TRUE" *) reg [1:0] srst_pipe,mrst_pipe,mup_s,sup_m;
 reg s_up,m_up;
 wire srst=srst_pipe[1],mrst=mrst_pipe[1];
 wire full,empty,wr_busy,rd_busy;
 always @(posedge s_clk or posedge reset_async)if(reset_async)srst_pipe<=2'b11;else srst_pipe<={srst_pipe[0],1'b0};
 always @(posedge m_clk or posedge reset_async)if(reset_async)mrst_pipe<=2'b11;else mrst_pipe<={mrst_pipe[0],1'b0};
 always @(posedge s_clk or posedge srst)if(srst)begin s_up<=0;mup_s<=0;end
  else begin s_up<=!srst && !wr_busy;mup_s<={mup_s[0],m_up};end
 always @(posedge m_clk or posedge mrst)if(mrst)begin m_up<=0;sup_m<=0;end
  else begin m_up<=!mrst && !rd_busy;sup_m<={sup_m[0],s_up};end
 assign s_live=!srst && !wr_busy && mup_s[1];
 assign m_live=!mrst && !rd_busy && sup_m[1];
 assign s_ready=s_live && !full;
 assign m_valid=m_live && !empty;
 xpm_fifo_async #(.FIFO_MEMORY_TYPE("distributed"),.FIFO_WRITE_DEPTH(DEPTH),
  .WRITE_DATA_WIDTH(WIDTH),.READ_DATA_WIDTH(WIDTH),.READ_MODE("fwft"),.FIFO_READ_LATENCY(0),
  .CDC_SYNC_STAGES(2),.USE_ADV_FEATURES("0000"),.PROG_FULL_THRESH(10),.PROG_EMPTY_THRESH(10),.SIM_ASSERT_CHK(1)) fifo(
  .rst(srst),.sleep(1'b0),.wr_clk(s_clk),.wr_en(s_valid && s_ready),.din(s_data),.full(full),.wr_rst_busy(wr_busy),
  .rd_clk(m_clk),.rd_en(m_valid && m_ready),.dout(m_data),.empty(empty),.rd_rst_busy(rd_busy),
  .injectsbiterr(1'b0),.injectdbiterr(1'b0),.prog_full(),.wr_data_count(),.overflow(),.almost_full(),.wr_ack(),.prog_empty(),.rd_data_count(),.underflow(),.almost_empty(),.data_valid(),.sbiterr(),.dbiterr());
endmodule
