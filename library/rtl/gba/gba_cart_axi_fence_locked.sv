`timescale 1ns/1ps
// Isolated single-beat, single-in-order-read GBA cart fence experiment.
// Payloads pass through externally and must obey AXI stability. No WID/ARID
// support; read ARLEN must be zero. The upstream must first quiesce and hold
// all responses ready. A frozen result is not upstream stopped or global idle.
// reset_async must never clear an in-flight or presented transfer.
module gba_cart_axi_fence_locked(
 input wire mem_clk,ctrl_clk,reset_async,freeze_req,
 input wire s_arvalid,input wire [7:0] s_arlen,output wire s_arready,output wire m_arvalid,input wire m_arready,
 input wire m_rvalid,input wire m_rlast,input wire [1:0] m_rresp,output wire m_rready,output wire s_rvalid,input wire s_rready,
 input wire s_awvalid,output wire s_awready,output wire m_awvalid,input wire m_awready,
 input wire s_wvalid,output wire s_wready,input wire s_wlast,output wire m_wvalid,input wire m_wready,
 input wire m_bvalid,input wire [1:0] m_bresp,output wire m_bready,output wire s_bvalid,input wire s_bready,
 output wire frozen,fault
);
 wire wfrozen,wfault;
 gba_cart_axi_write_fence_locked w(.mem_clk(mem_clk),.ctrl_clk(ctrl_clk),.reset_async(reset_async),.freeze_req(freeze_req),
  .s_awvalid(s_awvalid),.s_awready(s_awready),.m_awvalid(m_awvalid),.m_awready(m_awready),
  .s_wvalid(s_wvalid),.s_wready(s_wready),.s_wlast(s_wlast),.m_wvalid(m_wvalid),.m_wready(m_wready),
  .m_bvalid(m_bvalid),.m_bresp(m_bresp),.m_bready(m_bready),.s_bvalid(s_bvalid),.s_bready(s_bready),.frozen(wfrozen),.fault(wfault));
 (* ASYNC_REG="TRUE" *) reg [1:0] mrst=2'b11,crst=2'b11,req=2'b11,acks=0,faults=0;
 reg pending=0,offered=0,read_fault=0,ack=0;
 always @(posedge mem_clk or posedge reset_async)if(reset_async)mrst<=2'b11;else mrst<={mrst[0],1'b0};
 always @(posedge ctrl_clk or posedge reset_async)if(reset_async)crst<=2'b11;else crst<={crst[0],1'b0};
 always @(posedge mem_clk or posedge mrst[1])if(mrst[1])req<=2'b11;else req<={req[0],freeze_req};
 always @(posedge ctrl_clk or posedge crst[1])if(crst[1])begin acks<=0;faults<=0;end
  else begin acks<={acks[0],ack};faults<={faults[0],read_fault};end
 wire admit=!mrst[1] && !req[1] && !read_fault && !pending && s_arlen==0;
 wire allow=admit || offered;
 assign m_arvalid=s_arvalid && allow;assign s_arready=m_arready && allow;
 assign s_rvalid=m_rvalid;assign m_rready=s_rready;
 wire ar=m_arvalid && m_arready;wire r=m_rvalid && m_rready;
 wire bad_r=r && (!pending || !m_rlast || m_rresp!=0);
 wire bad_len=s_arvalid && s_arlen!=0 && !req[1] && !offered;
 always @(posedge mem_clk or posedge mrst[1])begin
  if(mrst[1])begin pending<=0;offered<=0;read_fault<=0;ack<=0;end
  else begin
   if(m_arvalid && !m_arready)offered<=1;else if(ar)offered<=0;
   if(ar)pending<=1;else if(r && pending && m_rlast)pending<=0;
   if(bad_r || bad_len)read_fault<=1;
   ack<=req[1] && !read_fault && !bad_r && !bad_len && !pending && !offered && !m_arvalid && !m_rvalid;
  end
 end
 assign fault=wfault || faults[1];
 assign frozen=wfrozen && acks[1] && !fault;
endmodule
