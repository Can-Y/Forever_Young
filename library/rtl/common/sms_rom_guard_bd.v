module sms_rom_guard_bd(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI:M_AXI, ASSOCIATED_RESET reset" *) input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire kill_async,
 output wire fault,
 output wire drained,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, READ_WRITE_MODE READ_ONLY, DATA_WIDTH 64, ADDR_WIDTH 32, MAX_BURST_LENGTH 256, NUM_READ_OUTSTANDING 1" *) input wire [31:0] s_araddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARLEN" *) input wire [7:0] s_arlen,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARSIZE" *) input wire [2:0] s_arsize,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARBURST" *) input wire [1:0] s_arburst,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input wire s_arvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output wire s_arready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output wire [63:0] s_rdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output wire [1:0] s_rresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RLAST" *) output wire s_rlast,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output wire s_rvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input wire s_rready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, READ_WRITE_MODE READ_ONLY, DATA_WIDTH 64, ADDR_WIDTH 32, MAX_BURST_LENGTH 256, NUM_READ_OUTSTANDING 1" *) output wire [31:0] m_araddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARLEN" *) output wire [7:0] m_arlen,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARSIZE" *) output wire [2:0] m_arsize,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARBURST" *) output wire [1:0] m_arburst,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARVALID" *) output wire m_arvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARREADY" *) input wire m_arready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RDATA" *) input wire [63:0] m_rdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RRESP" *) input wire [1:0] m_rresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RLAST" *) input wire m_rlast,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RVALID" *) input wire m_rvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RREADY" *) output wire m_rready
);
 (* ASYNC_REG="TRUE" *) reg [1:0] kill_sync;
 always @(posedge clk or posedge reset) if(reset) kill_sync<=0; else kill_sync<={kill_sync[0],kill_async};
 wire drained_raw;
 reg drained_registered;
 always @(posedge clk) if(reset) drained_registered<=0; else drained_registered<=drained_raw;
 assign drained=drained_registered;
 sms_rom_fail_guard impl(.clk(clk),.reset(reset),.kill(kill_sync[1]),.fault(fault),.drained(drained_raw),
 .s_addr(s_araddr),
 .s_len(s_arlen),
 .s_size(s_arsize),
 .s_burst(s_arburst),
 .s_valid(s_arvalid),
 .s_ready(s_arready),
 .s_rdata(s_rdata),
 .s_rresp(s_rresp),
 .s_rlast(s_rlast),
 .s_rvalid(s_rvalid),
 .s_rready(s_rready),
 .m_addr(m_araddr),
 .m_len(m_arlen),
 .m_size(m_arsize),
 .m_burst(m_arburst),
 .m_valid(m_arvalid),
 .m_ready(m_arready),
 .m_rdata(m_rdata),
 .m_rresp(m_rresp),
 .m_rlast(m_rlast),
 .m_rvalid(m_rvalid),
 .m_rready(m_rready));
endmodule
