`timescale 1ns/1ps
// Source-domain frame checker for an ordered DATA/COMMIT/ABORT video CDC.
// A static consumer must not publish a buffer until the COMMIT is accepted
// and all of its DDR writes have retired. abort_ack belongs to that consumer.
module sms_frame_token #(parameter integer WIDTH=256, HEIGHT=192)(
 input wire clk,reset,abort_req,
 input wire [23:0] in_data,input wire in_valid,in_sof,in_eol,output wire in_ready,
 output wire [23:0] out_data,output wire out_valid,out_sof,out_eol,input wire out_ready,
 output wire commit_valid,input wire commit_ready,output reg geometry_fault
);
 function integer sms_log2;
   input integer count;
   begin
     sms_log2=0;
     count=count-1;
     while (count>0) begin count=count>>1; sms_log2=sms_log2+1; end
   end
 endfunction
 localparam integer XW=(WIDTH<=1)?1:sms_log2(WIDTH);
 localparam integer YW=(HEIGHT<=1)?1:sms_log2(HEIGHT);
 reg [XW-1:0] x;reg [YW-1:0] y;reg active,pending;
 wire dropping=!active && !in_sof;
 assign in_ready = !geometry_fault && !pending && (abort_req || dropping || out_ready);
 assign out_valid = in_valid && !geometry_fault && !pending && !abort_req && !dropping;
 assign out_data=in_data;assign out_sof=in_sof;assign out_eol=in_eol;
 assign commit_valid=pending && !abort_req && !geometry_fault;
 always @(posedge clk) begin
  if(reset) begin x<=0;y<=0;active<=0;pending<=0;geometry_fault<=0;end
  else if(abort_req) begin x<=0;y<=0;active<=0;pending<=0;end
  else begin
   if(commit_valid && commit_ready)begin pending<=0;active<=0;x<=0;y<=0;end
   if(out_valid && out_ready) begin
    if((in_sof != (!active)) || (in_eol != (x==WIDTH-1))) geometry_fault<=1;
    else begin
     active<=1;
     if(x==WIDTH-1) begin
      x<=0;
      if(y==HEIGHT-1)begin y<=0;pending<=1;end else y<=y+1'b1;
     end else x<=x+1'b1;
    end
   end
  end
 end
endmodule
