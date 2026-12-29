`timescale 1ns/1ps
// Experimental menu/game tracking-mode transition. AXI clock domain only.
// Upstream MM2S must be stopped before mode change for bounded progress.
// A mode change starts only on an ARVALID gap; afterwards new AR is held
// until every accepted read has responded with RLAST. R traffic is never gated.
module gb_mm2s_mode_guard(
 input wire clk,reset,mode_req,input wire [7:0] s_arlen,input wire s_arvalid,output wire s_arready,
 output wire m_arvalid,input wire m_arready,
 input wire rvalid,rready,rlast,input wire [1:0] rresp,
 output reg mode_active,output wire mode_ready,output reg fault
);
 reg draining,target;reg [4:0] pending;reg [3:0] head,tail;reg [8:0] beats[0:15];
 wire push=m_arvalid && m_arready,pop=rvalid && rready && rlast;
 assign m_arvalid=s_arvalid && !draining;
 assign s_arready=m_arready && !draining;
 assign mode_ready=!fault && !draining && mode_req==mode_active;
 always @(posedge clk) begin
  if(reset)begin mode_active<=0;draining<=0;target<=0;pending<=0;head<=0;tail<=0;fault<=0;end
  else begin
   if((rvalid && rready && (rresp!=0 || pending==0 || rlast!=(beats[head]==1))) || (push && pending==16 && !pop))fault<=1;
   else begin
    if(push)begin beats[tail]<={1'b0,s_arlen}+1'b1;tail<=tail+1'b1;end
    if(rvalid && rready && !rlast)beats[head]<=beats[head]-1'b1;
    if(pop)head<=head+1'b1;
    case({push,pop}) 2'b10:pending<=pending+1'b1;2'b01:pending<=pending-1'b1;default:pending<=pending;endcase
   end
   if(!fault)begin
    if(!draining && mode_req!=mode_active && !s_arvalid)begin draining<=1;target<=mode_req;end
    else if(draining && pending==0 && !rvalid)begin mode_active<=target;draining<=0;end
   end
  end
 end
endmodule
