`timescale 1ns/1ps
// Experimental AXI4 write-channel isolation. Address/data payloads bypass
// this control block unchanged; VALID and READY must be wired through it.
// Source and destination resets are common: do not reset with transfers in
// flight. AXI4 W belongs to AW order (no WID): data is backpressured until an
// address has been accepted, then may finish while new addresses are fenced.
// A frozen acknowledgement is a registered memory-domain fact: the freeze
// request is active, no accepted address or completed data burst awaits B,
// no response is currently asserted, and no protocol/response error latched.
// The requester must hold freeze_req until frozen=1, and must wait for frozen
// to return low after releasing it before requesting another transaction.
module gba_cart_axi_write_fence_locked(
 input wire mem_clk,ctrl_clk,reset_async,freeze_req,
 input wire s_awvalid,output wire s_awready,output wire m_awvalid,input wire m_awready,
 input wire s_wvalid,output wire s_wready,input wire s_wlast,output wire m_wvalid,input wire m_wready,
 input wire m_bvalid,input wire [1:0] m_bresp,output wire m_bready,output wire s_bvalid,input wire s_bready,
 output wire frozen,fault
);
 (* ASYNC_REG="TRUE" *) reg [1:0] mrst=2'b11,crst=2'b11,req_sync=2'b11,ack_sync=0,fault_sync=0;
 reg [7:0] aw_wait_b=0,aw_wait_w=0,w_wait_b=0;
 reg fault_mem=0,ack_mem=0,aw_offered=0;
 always @(posedge mem_clk or posedge reset_async) if(reset_async)mrst<=2'b11;else mrst<={mrst[0],1'b0};
 always @(posedge ctrl_clk or posedge reset_async) if(reset_async)crst<=2'b11;else crst<={crst[0],1'b0};
 always @(posedge mem_clk or posedge mrst[1]) if(mrst[1])req_sync<=2'b11;else req_sync<={req_sync[0],freeze_req};
 always @(posedge ctrl_clk or posedge crst[1]) begin
  if(crst[1])begin ack_sync<=0;fault_sync<=0;end
  else begin ack_sync<={ack_sync[0],ack_mem};fault_sync<={fault_sync[0],fault_mem};end
 end
 assign frozen=ack_sync[1] && !fault_sync[1];
 assign fault=fault_sync[1];
 wire admit_aw=!mrst[1] && !req_sync[1] && !fault_mem && aw_wait_b!=8'hff && aw_wait_w!=8'hff;
 wire admit_w=!mrst[1] && aw_wait_w!=0 && w_wait_b!=8'hff;
 // AXI VALID may not be withdrawn when READY is low. Once AW has been
 // presented downstream, finish that exact offer even if freeze arrives.
 wire allow_aw=admit_aw || aw_offered;
 assign m_awvalid=s_awvalid && allow_aw;assign s_awready=m_awready && allow_aw;
 assign m_wvalid=s_wvalid && admit_w;assign s_wready=m_wready && admit_w;
 assign s_bvalid=m_bvalid;assign m_bready=s_bready;
 wire aw=m_awvalid && m_awready;
 wire wlast=m_wvalid && m_wready && s_wlast;
 wire b=m_bvalid && m_bready;
 wire bad_b=b && (aw_wait_b==0 || w_wait_b==0 || m_bresp!=0);
 always @(posedge mem_clk or posedge mrst[1]) begin
  if(mrst[1])begin aw_wait_b<=0;aw_wait_w<=0;w_wait_b<=0;fault_mem<=0;ack_mem<=0;aw_offered<=0;end
  else begin
   if(m_awvalid && !m_awready)aw_offered<=1;
   else if(aw)aw_offered<=0;
   if(bad_b) fault_mem<=1;
   case ({aw,(b && aw_wait_b!=0)})
    2'b10:aw_wait_b<=aw_wait_b+1'b1;
    2'b01:aw_wait_b<=aw_wait_b-1'b1;
    default:aw_wait_b<=aw_wait_b;
   endcase
   case ({aw,wlast})
    2'b10:aw_wait_w<=aw_wait_w+1'b1;
    2'b01:aw_wait_w<=aw_wait_w-1'b1;
    default:aw_wait_w<=aw_wait_w;
   endcase
   case ({wlast,(b && w_wait_b!=0)})
    2'b10:w_wait_b<=w_wait_b+1'b1;
    2'b01:w_wait_b<=w_wait_b-1'b1;
    default:w_wait_b<=w_wait_b;
   endcase
   ack_mem<=req_sync[1] && !fault_mem && !bad_b && !m_bvalid && !aw_offered && !m_awvalid &&
            aw_wait_b==0 && aw_wait_w==0 && w_wait_b==0;
  end
 end
endmodule
