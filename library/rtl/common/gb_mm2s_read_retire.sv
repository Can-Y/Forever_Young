`timescale 1ns/1ps
// Experimental 2-buffer MM2S read tracker. All signals in AXI clock domain.
// Reset only when no read can be in flight. Fixed buffer bounds are half-open;
// AR outside either window, crossing a boundary, overflow or bad R response
// latches fault. AXI IDs are absent, so responses must preserve AR order.
// DEPTH must be a power of two and at least two.
module gb_mm2s_read_retire #(parameter [31:0] BASE0=32'h0e800000,BASE1=32'h0e840000,
 parameter integer BYTES=172032,DEPTH=16)(
 input wire clk,reset,input wire [31:0] araddr,input wire [7:0] arlen,input wire [2:0] arsize,
 input wire [1:0] arburst,input wire arvalid,arready,
 input wire rvalid,rready,rlast,input wire [1:0] rresp,
 output wire idle0,idle1,output reg fault
);
 localparam PTR=$clog2(DEPTH);
 reg [PTR-1:0] head,tail;reg [PTR:0] count,n0,n1;reg tags[0:DEPTH-1];reg [8:0] beats[0:DEPTH-1];
 wire push=arvalid&&arready,pop=rvalid&&rready&&rlast;
 wire [32:0] last={1'b0,araddr}+(({25'b0,arlen}+1)<<arsize);
 wire fit0=araddr>=BASE0 && last<=({1'b0,BASE0}+BYTES);
 wire fit1=araddr>=BASE1 && last<=({1'b0,BASE1}+BYTES);
 wire bad_ar=push && (arburst!=2'b01 || arsize>3 || fit0==fit1 || last[32]);
 wire bad_r=rvalid&&rready&&(rresp!=0 || count==0 || (rlast!=(beats[head]==1)));
 assign idle0=!fault && n0==0 && !arvalid;
 assign idle1=!fault && n1==0 && !arvalid;
 always @(posedge clk)begin
  if(reset)begin head<=0;tail<=0;count<=0;n0<=0;n1<=0;fault<=0;end
  else begin
   // Payload RAM is irrelevant after fault: allow its write on the detecting
   // cycle so address/length bounds logic is not on every RAM write enable.
   // Fault remains sticky and prevents any idle proof until coordinated reset.
   if(!fault)begin
    if(push)begin tags[tail]<=fit1;beats[tail]<={1'b0,arlen}+1'b1;end
    if(rvalid && rready && !rlast)beats[head]<=beats[head]-1'b1;
   end
   if(bad_ar || bad_r || (push && count==DEPTH && !pop))fault<=1;
   else if(!fault)begin
   if(push)tail<=tail+1'b1;
   if(pop)head<=head+1'b1;
   case({push,pop}) 2'b10:count<=count+1'b1;2'b01:count<=count-1'b1;default:count<=count;endcase
   case({push&&fit0,pop&&!tags[head]}) 2'b10:n0<=n0+1'b1;2'b01:n0<=n0-1'b1;default:n0<=n0;endcase
   case({push&&fit1,pop&&tags[head]}) 2'b10:n1<=n1+1'b1;2'b01:n1<=n1-1'b1;default:n1<=n1;endcase
   end
  end
 end
endmodule
