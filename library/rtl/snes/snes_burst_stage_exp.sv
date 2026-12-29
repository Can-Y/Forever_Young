`timescale 1ns/1ps
module snes_burst_stage_exp(input clk,cold_reset,runtime_reset,s_awvalid,input[31:0] s_awaddr,input[7:0] s_awlen,input[2:0] s_awsize,s_awprot,input[1:0] s_awburst,input[3:0] s_awcache,input s_wvalid,input[63:0] s_wdata,input[7:0] s_wstrb,input s_wlast,s_bready,m_awready,m_wready,m_bvalid,input[1:0] m_bresp,output s_awready,s_wready,s_bvalid,m_awvalid,m_wvalid,m_wlast,m_bready,idle,fault,output[31:0] m_awaddr,output[7:0] m_awlen,m_wstrb,output[2:0] m_awsize,m_awprot,output[1:0] m_awburst,s_bresp,output[3:0] m_awcache,output[63:0] m_wdata);
// Experimental ID-less staging model. Not a complete AXI implementation:
// no other sidebands, isolation, CDC or reset recovery.
localparam SCAN=0,SEND_AW=1,SEND_W=2;
reg [1:0] state;reg [51:0] aq[0:1];reg[72:0] wq[0:15];reg ap,ac;reg[3:0] wp,wc;reg[2:0] an,active,completed;reg[4:0] wn;reg[3:0] scan,send;reg bad,local_error;
wire ai=s_awvalid&&s_awready,ao=m_awvalid&&m_awready,wi=s_wvalid&&s_wready,wo=m_wvalid&&m_wready,b=m_bvalid&&m_bready,last_sent=wo&&m_wlast;
wire [3:0] scan_addr=wc+scan;
assign s_awready=!cold_reset&&!bad&&!runtime_reset&&an<2&&active<2;
assign s_wready=!cold_reset&&!bad&&!runtime_reset&&wn<16;
assign m_awvalid=state==SEND_AW;assign {m_awsize,m_awburst,m_awcache,m_awprot,m_awlen,m_awaddr}=aq[ac];
assign m_wvalid=state==SEND_W;assign {m_wlast,m_wstrb,m_wdata}=wq[wc];
wire local_selected=local_error&&completed==0;
assign s_bvalid=local_selected||m_bvalid;assign s_bresp=local_selected?2'b10:m_bresp;assign m_bready=s_bready&&!local_selected;
assign fault=bad||runtime_reset;
assign idle=!fault&&active==0&&an==0&&wn==0&&state==SCAN&&!m_bvalid;
always @(posedge clk)begin
 if(cold_reset)begin state<=SCAN;ap<=0;ac<=0;wp<=0;wc<=0;an<=0;wn<=0;active<=0;completed<=0;scan<=0;send<=0;bad<=0;local_error<=0;end
 else begin
  if(runtime_reset)bad<=1;
  if(ai)begin aq[ap]<={s_awsize,s_awburst,s_awcache,s_awprot,s_awlen,s_awaddr};ap<=~ap;if(s_awlen>7)bad<=1;end
  if(local_selected&&s_bready)local_error<=0;
  if(ao)ac<=~ac;
  if(wi)begin wq[wp]<={s_wlast,s_wstrb,s_wdata};wp<=wp+1'b1;end
  if(wo)wc<=wc+1'b1;
  if(b && (completed==0 || active==0 || m_bresp!=0))bad<=1;
  case({ai,ao}) 2'b10:an<=an+1'b1;2'b01:an<=an-1'b1;default:;endcase
  case({wi,wo}) 2'b10:wn<=wn+1'b1;2'b01:wn<=wn-1'b1;default:;endcase
  case({ai,b}) 2'b10:active<=active+1'b1;2'b01:active<=active-1'b1;default:;endcase
  case({last_sent,b}) 2'b10:completed<=completed+1'b1;2'b01:completed<=completed-1'b1;default:;endcase
  case(state)
   SCAN:if(!bad&&!runtime_reset&&an!=0 && wn>scan)begin
    // An error response is safe to offer only after an actual WLAST was
    // accepted; a missing WLAST quarantines indefinitely pending recovery.
    if(wq[scan_addr][72] != (scan==m_awlen[3:0]))begin bad<=1;if(wq[scan_addr][72])local_error<=1;end
    else if(scan==m_awlen[3:0])begin state<=SEND_AW;scan<=0;end
    else scan<=scan+1'b1;
   end
   SEND_AW:if(ao)begin state<=SEND_W;send<=0;end
   SEND_W:if(wo)begin if(m_wlast)begin state<=SCAN;send<=0;end else send<=send+1'b1;end
   default:bad<=1;
  endcase
 end
end
endmodule
