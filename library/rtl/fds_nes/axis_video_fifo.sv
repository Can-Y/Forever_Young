`timescale 1ns/1ps
// Same-clock AXI4-Stream video FIFO. Use a separate clock converter when the
// capture and VDMA clocks differ. DEPTH must be at least two.
module axis_video_fifo #(parameter integer DEPTH=64)(
 input wire clk,reset,
 input wire [23:0] s_data,input wire s_user,s_last,s_valid,output wire s_ready,
 output wire [23:0] m_data,output wire m_user,m_last,m_valid,input wire m_ready
);
 localparam integer PTR_BITS=$clog2(DEPTH);
 localparam integer COUNT_BITS=$clog2(DEPTH+1);
 (* ram_style="distributed" *) reg [25:0] memory[0:DEPTH-1];
 reg [PTR_BITS-1:0] rd,wr;
 reg [COUNT_BITS-1:0] count;
 wire push=s_valid && s_ready;
 wire pop=m_valid && m_ready;
 assign s_ready=(count<DEPTH);
 assign m_valid=(count!=0);
 assign {m_user,m_last,m_data}=memory[rd];
 always @(posedge clk) begin
  if(reset) begin rd<=0;wr<=0;count<=0;end
  else begin
   if(push) begin memory[wr]<={s_user,s_last,s_data};wr<=(wr==DEPTH-1)?0:wr+1'b1;end
   if(pop) rd<=(rd==DEPTH-1)?0:rd+1'b1;
   case({push,pop})
    2'b10:count<=count+1'b1;
    2'b01:count<=count-1'b1;
    default:count<=count;
   endcase
  end
 end
endmodule
