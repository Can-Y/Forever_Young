`timescale 1ns/1ps
// Experiment only: one outstanding write and one outstanding read. VALID
// payloads are passed through externally, so the upstream must obey AXI.
// Freeze must stay asserted until outstanding traffic and responses retire.
// reset cannot be asserted while either interface has a transaction in flight.
module sms_axil_fence_ctrl(
 input wire clk,reset,freeze_writes,isolate_reads,
 input wire s_awvalid,m_awready,s_wvalid,m_wready,m_bvalid,s_bready,
 input wire s_arvalid,m_arready,m_rvalid,s_rready,
 output wire m_awvalid,s_awready,m_wvalid,s_wready,m_arvalid,s_arready,
 output wire idle,output reg fault=0
);
 reg aw_seen=0,w_seen=0,ar_seen=0,aw_offered=0,w_offered=0,ar_offered=0;
 wire allow_aw=!reset&&!aw_seen&&(aw_offered||w_seen||w_offered||(!freeze_writes&&!fault));
 wire allow_w=!reset&&!w_seen&&(w_offered||aw_seen||aw_offered||(!freeze_writes&&!fault));
 wire allow_ar=!reset&&!ar_seen&&(ar_offered||(!isolate_reads&&!fault));
 assign m_awvalid=s_awvalid&&allow_aw;assign s_awready=m_awready&&allow_aw;
 assign m_wvalid=s_wvalid&&allow_w;assign s_wready=m_wready&&allow_w;
 assign m_arvalid=s_arvalid&&allow_ar;assign s_arready=m_arready&&allow_ar;
 wire aw=m_awvalid&&m_awready,w=m_wvalid&&m_wready,b=m_bvalid&&s_bready;
 wire ar=m_arvalid&&m_arready,r=m_rvalid&&s_rready;
 assign idle=freeze_writes&&isolate_reads&&!reset&&!fault&&
             !aw_seen&&!w_seen&&!ar_seen&&!aw_offered&&!w_offered&&!ar_offered&&
             !m_awvalid&&!m_wvalid&&!m_arvalid&&!m_bvalid&&!m_rvalid;
 always @(posedge clk)begin
  if(reset)begin aw_seen<=0;w_seen<=0;ar_seen<=0;aw_offered<=0;w_offered<=0;ar_offered<=0;fault<=0;end
  else begin
   if(m_awvalid&&!m_awready)aw_offered<=1;else if(aw)aw_offered<=0;
   if(m_wvalid&&!m_wready)w_offered<=1;else if(w)w_offered<=0;
   if(m_arvalid&&!m_arready)ar_offered<=1;else if(ar)ar_offered<=0;
   if(aw)aw_seen<=1;
   if(w)w_seen<=1;
   if(b)begin if(!(aw_seen||aw)||!(w_seen||w))fault<=1;aw_seen<=0;w_seen<=0;end
   if(ar)ar_seen<=1;
   if(r)begin if(!(ar_seen||ar))fault<=1;ar_seen<=0;end
  end
 end
endmodule
