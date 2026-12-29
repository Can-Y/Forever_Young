`timescale 1ns/1ps
// AXI-Lite register interface to the independently clocked core mailbox.
// Enabling it does not prove reset, DDR ownership, or frame safety.
module sms_mailbox_bd(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET reset, FREQ_HZ 100000000" *) input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire enabled,boot_fault,axi_fault,axi_drained,platform_ready,return_pending,
 output wire return_ack,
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
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input wire s_rready,
 output wire m_cmd_valid,input wire m_cmd_ready,output wire [7:0] m_cmd_opcode,
 output wire [31:0] m_cmd_addr,m_cmd_data,output wire [3:0] m_cmd_strb,
 input wire m_rsp_valid,output wire m_rsp_ready,input wire [15:0] m_rsp_seq,
 input wire [7:0] m_rsp_code,input wire [31:0] m_rsp_data,
 input wire m_busy,m_timeout,m_fault,output wire m_timeout_clear
);
 snes_mailbox_regs regs(.clk(clk),.reset(reset),.enabled(enabled),.external_status({27'b0,return_pending,platform_ready,axi_drained,axi_fault,boot_fault}),.return_ack(return_ack),
  .s_awaddr(s_awaddr),.s_awvalid(s_awvalid),.s_awready(s_awready),.s_wdata(s_wdata),.s_wstrb(s_wstrb),.s_wvalid(s_wvalid),.s_wready(s_wready),
  .s_bresp(s_bresp),.s_bvalid(s_bvalid),.s_bready(s_bready),.s_araddr(s_araddr),.s_arvalid(s_arvalid),.s_arready(s_arready),
  .s_rdata(s_rdata),.s_rresp(s_rresp),.s_rvalid(s_rvalid),.s_rready(s_rready),.m_cmd_valid(m_cmd_valid),.m_cmd_ready(m_cmd_ready),
  .m_cmd_opcode(m_cmd_opcode),.m_cmd_addr(m_cmd_addr),.m_cmd_data(m_cmd_data),.m_cmd_strb(m_cmd_strb),
  .m_rsp_valid(m_rsp_valid),.m_rsp_ready(m_rsp_ready),.m_rsp_seq(m_rsp_seq),.m_rsp_code(m_rsp_code),.m_rsp_data(m_rsp_data),
  .m_busy(m_busy),.m_timeout(m_timeout),.m_fault(m_fault),.m_timeout_clear(m_timeout_clear));
endmodule
