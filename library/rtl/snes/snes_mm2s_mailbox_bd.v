`timescale 1ns/1ps
// Both resets assert together only after all MM2S AXI traffic is drained.
module snes_mm2s_mailbox_bd(
(* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET ctrl_reset, FREQ_HZ 100000000" *) input wire ctrl_clk,
(* X_INTERFACE_PARAMETER="ASSOCIATED_RESET axi_reset" *) input wire mem_clk,
(* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire ctrl_reset,
(* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire axi_reset,
output wire mode_req,fence_req,fence_old1,return_safe,
input wire mode_ready,mode_active,fence_ready,fence_active,bridge_fault,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4LITE, DATA_WIDTH 32, ADDR_WIDTH 8" *) input wire [7:0] s_awaddr,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input wire s_awvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output wire s_awready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input wire [31:0] s_wdata,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input wire [3:0] s_wstrb,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input wire s_wvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output wire s_wready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output wire [1:0] s_bresp,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output wire s_bvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input wire s_bready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *) input wire [7:0] s_araddr,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input wire s_arvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output wire s_arready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output wire [31:0] s_rdata,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output wire [1:0] s_rresp,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output wire s_rvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input wire s_rready
);
wire cv,cr,reg_cv,mb_cr,sv,sr,busy,tout,mfault,tclear,dv,dr,dp,dpr;wire [7:0] op,rc,dop,drc;wire [15:0] seq,dseq,rseq;wire [31:0] addr,data,sdata,daddr,ddata;wire [3:0] strb,dstrb;wire unused_ack,reset_ready,reset_fault;
(* ASYNC_REG="TRUE" *) reg [1:0] bridge_fault_sync;always @(posedge ctrl_clk)if(ctrl_reset)bridge_fault_sync<=0;else bridge_fault_sync<={bridge_fault_sync[0],bridge_fault};
(* ASYNC_REG="TRUE" *) reg [1:0] mode_ready_sync,mode_active_sync;reg [1:0] return_stable;reg seen_mode1;always @(posedge ctrl_clk)if(ctrl_reset)begin mode_ready_sync<=0;mode_active_sync<=0;return_stable<=0;seen_mode1<=0;end else begin mode_ready_sync<={mode_ready_sync[0],mode_ready};mode_active_sync<={mode_active_sync[0],mode_active};if(mode_active_sync[1])seen_mode1<=1;if(!seen_mode1 || !reset_ready || bridge_fault_sync[1] || !mode_ready_sync[1] || mode_active_sync[1])return_stable<=0;else if(return_stable!=3)return_stable<=return_stable+1'b1;end
assign return_safe=seen_mode1 && return_stable==3 && reset_ready && !bridge_fault_sync[1] && mode_ready_sync[1] && !mode_active_sync[1];
snes_mailbox_reset_guard reset_guard(.clk(ctrl_clk),.ctrl_reset(ctrl_reset),.mem_reset(axi_reset),.ready(reset_ready),.fault(reset_fault));
assign cv=reg_cv & reset_ready & !bridge_fault_sync[1];assign cr=mb_cr & reset_ready & !bridge_fault_sync[1];
snes_mailbox_regs regs(.clk(ctrl_clk),.reset(ctrl_reset),.enabled(reset_ready && !bridge_fault_sync[1]),.external_status({28'b0,1'b1,bridge_fault_sync[1],reset_ready,reset_fault}),.return_ack(unused_ack),.s_awaddr(s_awaddr),.s_awvalid(s_awvalid),.s_awready(s_awready),.s_wdata(s_wdata),.s_wstrb(s_wstrb),.s_wvalid(s_wvalid),.s_wready(s_wready),.s_bresp(s_bresp),.s_bvalid(s_bvalid),.s_bready(s_bready),.s_araddr(s_araddr),.s_arvalid(s_arvalid),.s_arready(s_arready),.s_rdata(s_rdata),.s_rresp(s_rresp),.s_rvalid(s_rvalid),.s_rready(s_rready),.m_cmd_valid(reg_cv),.m_cmd_ready(cr),.m_cmd_opcode(op),.m_cmd_addr(addr),.m_cmd_data(data),.m_cmd_strb(strb),.m_rsp_valid(sv),.m_rsp_ready(sr),.m_rsp_seq(seq),.m_rsp_code(rc),.m_rsp_data(sdata),.m_busy(busy),.m_timeout(tout),.m_fault(mfault),.m_timeout_clear(tclear));
dfx_async_mailbox #(.TIMEOUT_CYCLES(10000000)) mb(.s_clk(ctrl_clk),.s_reset(ctrl_reset),.s_cmd_valid(cv),.s_cmd_ready(mb_cr),.s_cmd_opcode(op),.s_cmd_addr(addr),.s_cmd_data(data),.s_cmd_strb(strb),.s_rsp_valid(sv),.s_rsp_ready(sr),.s_rsp_seq(seq),.s_rsp_code(rc),.s_rsp_data(sdata),.s_timeout(tout),.s_timeout_clear(tclear),.s_busy(busy),.s_fault(mfault),.d_clk(mem_clk),.d_reset(axi_reset),.d_cmd_valid(dv),.d_cmd_ready(dr),.d_cmd_seq(dseq),.d_cmd_opcode(dop),.d_cmd_addr(daddr),.d_cmd_data(ddata),.d_cmd_strb(dstrb),.d_rsp_valid(dp),.d_rsp_ready(dpr),.d_rsp_seq(rseq),.d_rsp_code(drc),.d_rsp_data(32'b0));
snes_mm2s_ctrl_target target(.clk(mem_clk),.reset(axi_reset),.cmd_valid(dv),.cmd_ready(dr),.cmd_seq(dseq),.cmd_opcode(dop),.cmd_strb(dstrb),.cmd_addr(daddr),.cmd_data(ddata),.rsp_valid(dp),.rsp_ready(dpr),.rsp_seq(rseq),.rsp_code(drc),.mode_req(mode_req),.fence_req(fence_req),.fence_old1(fence_old1),.mode_ready(mode_ready),.fence_ready(fence_ready),.fence_active(fence_active),.bridge_fault(bridge_fault));
endmodule
