`timescale 1ns/1ps
// Static 100 MHz AXI guard for a single read and a single write transaction.
// On kill it permanently blocks new AR/AW until full-system reset, but keeps
// accepted R/W/B transfers flowing. W is accepted only after its AW has been
// accepted, so there is no orphan W transaction when a kill arrives.
// drained means only this guard's accepted bus transfers are finished; it is
// NOT permission to reset the RM/FIFOs or erase unsent requests. If the
// source clock dies before producing accepted write data, drain can stall
// forever: PS must do a separately supervised full-system restart.
module snes_axi_fail_guard_idle_exp #(parameter ENFORCE_WINDOWS=0)(
 input wire clk,reset,kill,output reg fault,output wire drained,output wire idle,
 input wire [31:0] s_araddr,s_awaddr,input wire [7:0] s_arlen,s_awlen,input wire [2:0] s_arsize,s_awsize,input wire [1:0] s_arburst,s_awburst,
 input wire s_arvalid,output wire s_arready,output wire [63:0] s_rdata,output wire [1:0] s_rresp,output wire s_rlast,s_rvalid,input wire s_rready,
 input wire s_awvalid,output wire s_awready,input wire [63:0] s_wdata,input wire [7:0] s_wstrb,input wire s_wlast,s_wvalid,output wire s_wready,
 output wire [1:0] s_bresp,output wire s_bvalid,input wire s_bready,
 output wire [31:0] m_araddr,m_awaddr,output wire [7:0] m_arlen,m_awlen,output wire [2:0] m_arsize,m_awsize,output wire [1:0] m_arburst,m_awburst,
 output wire m_arvalid,input wire m_arready,input wire [63:0] m_rdata,input wire [1:0] m_rresp,input wire m_rlast,m_rvalid,output wire m_rready,
 output wire m_awvalid,input wire m_awready,output wire [63:0] m_wdata,output wire [7:0] m_wstrb,output wire m_wlast,m_wvalid,input wire m_wready,
 input wire [1:0] m_bresp,input wire m_bvalid,output wire m_bready
);
 reg read_active,write_active,write_data_done,ar_presented,aw_presented,w_presented,protocol_bad;reg [8:0] read_left,write_left;
 reg [44:0] held_ar,held_aw;
 reg [72:0] held_w;
 wire ar=m_arvalid && m_arready,aw=m_awvalid && m_awready;
 wire rh=m_rvalid && m_rready,wh=m_wvalid && m_wready,bh=m_bvalid && m_bready;
 assign {m_araddr,m_arlen,m_arsize,m_arburst}=ar_presented?held_ar:{s_araddr,s_arlen,s_arsize,s_arburst};
 assign {m_awaddr,m_awlen,m_awsize,m_awburst}=aw_presented?held_aw:{s_awaddr,s_awlen,s_awsize,s_awburst};
 wire [32:0] ar_end={1'b0,s_araddr}+(({25'b0,s_arlen}+33'd1)<<s_arsize);
 wire [32:0] aw_end={1'b0,s_awaddr}+(({25'b0,s_awlen}+33'd1)<<s_awsize);
 wire ar_region=(s_araddr>=32'h08000000 && ar_end<=33'h008800000) ||
                (s_araddr>=32'h0a100000 && ar_end<=33'h00a120000) ||
                (s_araddr>=32'h12000000 && ar_end<=33'h012040000);
 wire aw_region=(s_awaddr>=32'h0a100000 && aw_end<=33'h00a120000) ||
                (s_awaddr>=32'h12000000 && aw_end<=33'h012040000);
 wire ar_allowed=!ENFORCE_WINDOWS || (s_arlen<=3 && s_arsize==3 && s_arburst==1 && s_araddr[2:0]==0 && ar_region && s_araddr[11:0]+((s_arlen+1)*8)<=4096);
 wire aw_allowed=!ENFORCE_WINDOWS || (s_awlen<=3 && s_awsize==3 && s_awburst==1 && s_awaddr[2:0]==0 && aw_region && s_awaddr[11:0]+((s_awlen+1)*8)<=4096);
 // Once VALID was presented it cannot be retracted on kill, even if the
 // target has not yet accepted it. The upstream payload must stay stable.
 assign m_arvalid=(ar_presented || (s_arvalid && !kill && !fault && ar_allowed)) && !read_active;
 assign s_arready=m_arready && (ar_presented || (!kill && !fault && ar_allowed)) && !read_active;
 assign m_awvalid=(aw_presented || (s_awvalid && !kill && !fault && aw_allowed)) && !write_active;
 assign s_awready=m_awready && (aw_presented || (!kill && !fault && aw_allowed)) && !write_active;
 assign {m_wdata,m_wstrb,m_wlast}=w_presented?held_w:{s_wdata,s_wstrb,s_wlast};
 assign m_wvalid=(w_presented || s_wvalid) && write_active && !write_data_done;
 assign s_wready=m_wready && write_active && !write_data_done;
 assign s_rdata=m_rdata;assign s_rresp=m_rresp;assign s_rlast=m_rlast;assign s_rvalid=m_rvalid && read_active;
 assign m_rready=s_rready && read_active;
 assign s_bresp=m_bresp;assign s_bvalid=m_bvalid && write_active && write_data_done;
 assign m_bready=s_bready && write_active && write_data_done;
 // A malformed channel cannot establish that all beats/transactions retired.
 // Only a separately supervised full-system recovery may clear this latch.
 wire paths_empty=!protocol_bad && !read_active && !write_active && !ar_presented && !aw_presented && !w_presented && !m_rvalid && !m_bvalid;
 assign drained=fault && paths_empty;
 // Transient local observation only; a separate held source stop and CDC
 // barrier are needed before it can contribute to reset/DDR ownership.
 assign idle=!fault && !kill && paths_empty && !s_arvalid && !s_awvalid && !s_wvalid;
 always @(posedge clk)begin
  if(reset)begin fault<=0;protocol_bad<=0;read_active<=0;write_active<=0;write_data_done<=0;ar_presented<=0;aw_presented<=0;w_presented<=0;read_left<=0;write_left<=0;held_ar<=0;held_aw<=0;held_w<=0;end
  else begin
   if(kill)fault<=1;
   if(s_arvalid && !read_active && !ar_presented && !ar_allowed)fault<=1;
   if(s_awvalid && !write_active && !aw_presented && !aw_allowed)fault<=1;
   if(m_arvalid && !m_arready)begin if(!ar_presented)held_ar<={s_araddr,s_arlen,s_arsize,s_arburst};ar_presented<=1;end else if(ar)ar_presented<=0;
   if(m_awvalid && !m_awready)begin if(!aw_presented)held_aw<={s_awaddr,s_awlen,s_awsize,s_awburst};aw_presented<=1;end else if(aw)aw_presented<=0;
   if(m_wvalid && !m_wready)begin if(!w_presented)held_w<={s_wdata,s_wstrb,s_wlast};w_presented<=1;end else if(wh)w_presented<=0;
   if(ar_presented && (!s_arvalid || held_ar!={s_araddr,s_arlen,s_arsize,s_arburst}))begin fault<=1;protocol_bad<=1;end
   if(aw_presented && (!s_awvalid || held_aw!={s_awaddr,s_awlen,s_awsize,s_awburst}))begin fault<=1;protocol_bad<=1;end
   if(w_presented && (!s_wvalid || held_w!={s_wdata,s_wstrb,s_wlast}))begin fault<=1;protocol_bad<=1;end
   if(ar)begin read_active<=1;read_left<={1'b0,m_arlen}+1'b1;end
   if(aw)begin write_active<=1;write_data_done<=0;write_left<={1'b0,m_awlen}+1'b1;end
   if(rh)begin
    if(!read_active || !read_left || (m_rlast != (read_left==1)))begin fault<=1;protocol_bad<=1;end
    if(m_rresp!=0)fault<=1;
    if(read_left!=0)read_left<=read_left-1'b1;
    if(m_rlast)read_active<=0;
   end
   if(wh)begin
    if(!write_active || !write_left || (m_wlast != (write_left==1)))begin fault<=1;protocol_bad<=1;end
    if(write_left!=0)write_left<=write_left-1'b1;
    if(m_wlast)write_data_done<=1;
   end
   if(bh)begin if(m_bresp!=0)fault<=1;write_active<=0;write_data_done<=0;end
   if(m_rvalid && !read_active && !ar)begin fault<=1;protocol_bad<=1;end
   if(m_bvalid && (!write_active || !write_data_done))begin fault<=1;protocol_bad<=1;end
  end
 end
endmodule
