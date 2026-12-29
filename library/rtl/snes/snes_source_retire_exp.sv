`timescale 1ns/1ps
// Experimental source-domain scoreboard. Counts accepted addresses and
// delivered completed responses. No FIFO, physical isolation, clock health,
// reset ownership, AXI ID ordering, or burst-length validation is implied.
// cold_reset is permitted only after separately proven physical isolation.
module snes_source_retire_exp #(parameter integer MAX_OUTSTANDING=4, parameter integer WIDTH=3)(
 input wire clk,cold_reset,clear,freeze_request,clock_healthy,
 input wire ar_valid,ar_ready,r_valid,r_ready,r_last,
 input wire aw_valid,aw_ready,w_valid,b_valid,b_ready,
 output wire idle,output wire freeze_candidate,output reg fault,
 output reg [WIDTH-1:0] read_count,write_count
);
wire ar=ar_valid&&ar_ready, r=r_valid&&r_ready&&r_last;
wire aw=aw_valid&&aw_ready, b=b_valid&&b_ready;
// The cold reset is asynchronous to clk: assert immediately and release only
// after two source-clock edges. External isolation is still mandatory.
wire source_reset;
xpm_cdc_async_rst #(.DEST_SYNC_FF(2),.RST_ACTIVE_HIGH(1)) source_reset_sync(
 .src_arst(cold_reset),.dest_clk(clk),.dest_arst(source_reset));
assign idle=(read_count==0)&&(write_count==0)&&!fault;
// Candidate requires a separately sourced and timed health proof.
assign freeze_candidate=freeze_request&&clock_healthy&&idle&&!ar_valid&&!aw_valid&&!w_valid&&!source_reset;
always @(posedge clk or posedge source_reset) begin
 if(source_reset)begin read_count<=0;write_count<=0;fault<=0;end
 else begin
  if(clear && (read_count!=0 || write_count!=0 || ar_valid || aw_valid || w_valid || r_valid || b_valid))fault<=1;
  else if(clear)fault<=0;
  if(!fault && !clear) begin
   case({ar,r})
    2'b10:if(read_count==MAX_OUTSTANDING)fault<=1;else read_count<=read_count+1'b1;
    2'b01:if(read_count==0)fault<=1;else read_count<=read_count-1'b1;
    default:;
   endcase
   case({aw,b})
    2'b10:if(write_count==MAX_OUTSTANDING)fault<=1;else write_count<=write_count+1'b1;
    2'b01:if(write_count==0)fault<=1;else write_count<=write_count-1'b1;
    default:;
   endcase
  end
 end
end
endmodule
