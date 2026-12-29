`timescale 1ns/1ps
module sms_axi_read_tap(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI:M_AXI, ASSOCIATED_RESET reset" *) input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire freeze_async, output reg frozen=0, output wire idle,
 output wire fault,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, READ_WRITE_MODE READ_ONLY, DATA_WIDTH 64, ADDR_WIDTH 32, NUM_READ_OUTSTANDING 16" *) input wire [31:0] s_araddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARLEN" *) input wire [7:0] s_arlen,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARSIZE" *) input wire [2:0] s_arsize,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARBURST" *) input wire [1:0] s_arburst,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARCACHE" *) input wire [3:0] s_arcache,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARPROT" *) input wire [2:0] s_arprot,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input wire s_arvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output wire s_arready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output wire [63:0] s_rdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output wire [1:0] s_rresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RLAST" *) output wire s_rlast,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output wire s_rvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input wire s_rready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, READ_WRITE_MODE READ_ONLY, DATA_WIDTH 64, ADDR_WIDTH 32, NUM_READ_OUTSTANDING 16" *) output wire [31:0] m_araddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARLEN" *) output wire [7:0] m_arlen,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARSIZE" *) output wire [2:0] m_arsize,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARBURST" *) output wire [1:0] m_arburst,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARCACHE" *) output wire [3:0] m_arcache,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARPROT" *) output wire [2:0] m_arprot,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARVALID" *) output wire m_arvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARREADY" *) input wire m_arready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RDATA" *) input wire [63:0] m_rdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RRESP" *) input wire [1:0] m_rresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RLAST" *) input wire m_rlast,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RVALID" *) input wire m_rvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RREADY" *) output wire m_rready
);
 assign m_araddr=s_araddr;
 assign m_arlen=s_arlen;
 assign m_arsize=s_arsize;
 assign m_arburst=s_arburst;
 assign m_arcache=s_arcache;
 assign m_arprot=s_arprot;

 (* ASYNC_REG="TRUE" *) reg [1:0] req=0;
 wire monitor_idle; reg offered=0;
 always @(posedge clk) req<={req[0],freeze_async};
 wire pass=offered || !req[1];
 assign m_arvalid=s_arvalid && pass;
 assign s_arready=m_arready && pass;
 always @(posedge clk) begin
   if(reset) begin offered<=0; frozen<=0; end
   else begin
     offered<=m_arvalid && !m_arready;
     frozen<=req[1] && !offered && monitor_idle;
   end
 end
 assign s_rdata=m_rdata;
 assign s_rresp=m_rresp;
 assign s_rlast=m_rlast;
 assign s_rvalid=m_rvalid;
 assign m_rready=s_rready;
 // The downstream CDC must sample a flop, not the monitor's combinational
 // decode. Its extra source-cycle latency is safe only after the producer is
 // stopped; it is not by itself a proof that new requests cannot appear.

 reg idle_registered;
 always @(posedge clk) if (reset) idle_registered <= 1'b0;
                       else idle_registered <= monitor_idle;
 assign idle = idle_registered;
 sms_axi_read_retire monitor(.clk(clk),.reset(reset),.arlen(s_arlen),.arvalid(m_arvalid),.arready(s_arready),.rvalid(s_rvalid),.rready(s_rready),.rlast(s_rlast),.rresp(s_rresp),.idle(monitor_idle),.fault(fault));
endmodule
