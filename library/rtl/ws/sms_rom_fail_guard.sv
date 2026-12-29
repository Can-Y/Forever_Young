`timescale 1ns/1ps
// Always-running static AXI read guard; kill is synchronous to clk. After a
// fatal event it blocks new reads, retains a previously presented VALID, and
// lets an accepted response drain. If the source clock is lost, the response
// may never drain: external logic must not equate fault with safe reset.
module sms_rom_fail_guard(
 input wire clk,reset,kill,output reg fault,output wire drained,
 input wire [31:0] s_addr,input wire [7:0] s_len,input wire [2:0] s_size,input wire [1:0] s_burst,
 input wire s_valid,output wire s_ready,output wire [63:0] s_rdata,output wire [1:0] s_rresp,
 output wire s_rlast,s_rvalid,input wire s_rready,
 output wire [31:0] m_addr,output wire [7:0] m_len,output wire [2:0] m_size,output wire [1:0] m_burst,
 output wire m_valid,input wire m_ready,input wire [63:0] m_rdata,input wire [1:0] m_rresp,
 input wire m_rlast,m_rvalid,output wire m_rready
);
 reg active,presented;reg [44:0] held;reg [8:0] left;
 wire ar=m_valid&&m_ready,rh=m_rvalid&&m_rready;
 assign {m_addr,m_len,m_size,m_burst}=presented?held:{s_addr,s_len,s_size,s_burst};
 assign m_valid=(presented||(s_valid&&!kill&&!fault))&&!active;
 assign s_ready=m_ready&&(presented||(!kill&&!fault))&&!active;
 assign s_rdata=m_rdata;assign s_rresp=m_rresp;assign s_rlast=m_rlast;assign s_rvalid=m_rvalid&&active;
 assign m_rready=s_rready&&active;
 assign drained=fault&&!active&&!presented;
 always @(posedge clk)begin
  if(reset)begin fault<=0;active<=0;presented<=0;held<=0;left<=0;end
  else begin
   if(kill)fault<=1;
   if(m_valid&&!m_ready)begin if(!presented)held<={s_addr,s_len,s_size,s_burst};presented<=1;end
   else if(ar)presented<=0;
   if(presented&&(!s_valid||held!={s_addr,s_len,s_size,s_burst}))fault<=1;
   if(ar)begin active<=1;left<={1'b0,m_len}+1'b1;end
   if(rh)begin
    if(!active||!left||(m_rlast!=(left==1))||m_rresp!=0)fault<=1;
    if(left)left<=left-1'b1;
    if(m_rlast)active<=0;
   end
   if(m_rvalid&&!active&&!ar)fault<=1;
  end
 end
endmodule
