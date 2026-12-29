`timescale 1ns/1ps
// Experimental AXI-stream 240x160 completeness monitor and commit barrier.
// Static receiver must wait for all prior writes to retire before publishing a
// frame and must drain an already asserted commit before acknowledging abort.
// The producer is not stallable: prolonged downstream backpressure may abort.
module gba_frame_commit(
 input wire clk,reset,abort_req,
 input wire in_valid,output wire in_ready,input wire [23:0] in_data,input wire in_sof,in_last,
 output wire out_valid,input wire out_ready,output wire [23:0] out_data,output wire out_sof,out_last,
 output reg commit_valid,input wire commit_ready,output reg fault
);
 reg [15:0] index;reg [7:0] column;
 wire enabled=!reset && !fault && !commit_valid;
 assign in_ready=enabled && out_ready;
 assign out_valid=enabled && in_valid;
 assign out_data=in_data;assign out_sof=in_sof;assign out_last=in_last;
 always @(posedge clk)begin
  if(reset)begin index<=0;column<=0;commit_valid<=0;fault<=0;end
  else begin
   if(commit_valid && commit_ready)commit_valid<=0;
   if(abort_req)begin index<=0;column<=0;end
   else if(in_valid && in_ready)begin
    if((in_sof != (index==0)) || (in_last != (column==239)))begin
     fault<=1;index<=0;column<=0;
    end else if(index==38399)begin
     index<=0;column<=0;commit_valid<=1;
    end else begin
     index<=index+1'b1;
     if(column==239)column<=0;else column<=column+1'b1;
    end
   end
  end
 end
endmodule
