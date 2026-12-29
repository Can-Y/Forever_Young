`timescale 1ns/1ps
// Controls and outputs must be synchronized to/from the AXI clock domain.
module gb_mm2s_bridge_bd #(parameter [31:0] BASE0=32'h0e800000, BASE1=32'h0e840000, parameter integer BYTES=69120)(
(* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI:M_AXI, ASSOCIATED_RESET reset" *) input wire clk,
(* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
input wire mode_req,fence_req,fence_old1,
output wire mode_active,mode_ready,fence_active,fence_ready,fault,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, DATA_WIDTH 64, ADDR_WIDTH 32, READ_WRITE_MODE READ_ONLY, MAX_BURST_LENGTH 256" *) input wire [31:0] s_axi_araddr,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARLEN" *) input wire [7:0] s_axi_arlen,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARSIZE" *) input wire [2:0] s_axi_arsize,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARBURST" *) input wire [1:0] s_axi_arburst,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARCACHE" *) input wire [3:0] s_axi_arcache,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARPROT" *) input wire [2:0] s_axi_arprot,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input wire s_axi_arvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output wire s_axi_arready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output wire [63:0] s_axi_rdata,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output wire [1:0] s_axi_rresp,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RLAST" *) output wire s_axi_rlast,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output wire s_axi_rvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input wire s_axi_rready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4, DATA_WIDTH 64, ADDR_WIDTH 32, READ_WRITE_MODE READ_ONLY, MAX_BURST_LENGTH 256" *) output wire [31:0] m_axi_araddr,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARLEN" *) output wire [7:0] m_axi_arlen,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARSIZE" *) output wire [2:0] m_axi_arsize,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARBURST" *) output wire [1:0] m_axi_arburst,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARCACHE" *) output wire [3:0] m_axi_arcache,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARPROT" *) output wire [2:0] m_axi_arprot,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARVALID" *) output wire m_axi_arvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARREADY" *) input wire m_axi_arready,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RDATA" *) input wire [63:0] m_axi_rdata,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RRESP" *) input wire [1:0] m_axi_rresp,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RLAST" *) input wire m_axi_rlast,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RVALID" *) input wire m_axi_rvalid,
(* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RREADY" *) output wire m_axi_rready
);
wire [31:0] ar_addr;wire [7:0] ar_len;wire [2:0] ar_size,ar_prot;
wire [1:0] ar_burst;wire [3:0] ar_cache;wire ar_valid,ar_ready,ar_hit0,ar_hit1;
gb_mm2s_ar_stage #(.BASE0(BASE0),.BASE1(BASE1),.BYTES(BYTES)) ar_stage(.clk(clk),.reset(reset),.s_addr(s_axi_araddr),.s_len(s_axi_arlen),
 .s_size(s_axi_arsize),.s_burst(s_axi_arburst),.s_cache(s_axi_arcache),.s_prot(s_axi_arprot),
 .s_valid(s_axi_arvalid),.s_ready(s_axi_arready),.m_addr(ar_addr),.m_len(ar_len),
 .m_size(ar_size),.m_burst(ar_burst),.m_cache(ar_cache),.m_prot(ar_prot),
 .m_valid(ar_valid),.m_ready(ar_ready),.m_hit0(ar_hit0),.m_hit1(ar_hit1));
assign m_axi_araddr=ar_addr;assign m_axi_arlen=ar_len;assign m_axi_arsize=ar_size;
assign m_axi_arburst=ar_burst;assign m_axi_arcache=ar_cache;assign m_axi_arprot=ar_prot;
assign s_axi_rdata=m_axi_rdata;
assign s_axi_rresp=m_axi_rresp;
assign s_axi_rlast=m_axi_rlast;
assign s_axi_rvalid=m_axi_rvalid;
assign m_axi_rready=s_axi_rready;
wire guarded_valid,guarded_ready,mode_fault,fence_fault,track_fault,idle0,idle1,mode_ready_int,fence_ready_int;reg fault_latched;
always @(posedge clk)if(reset)fault_latched<=0;else if(mode_fault||fence_fault||track_fault)fault_latched<=1;
gb_mm2s_mode_guard mode_guard(.clk(clk),.reset(reset),.mode_req((fault||fence_active||fence_req||s_axi_arvalid||ar_valid)?mode_active:mode_req),.s_arlen(ar_len),.s_arvalid(ar_valid),.s_arready(ar_ready),.m_arvalid(guarded_valid),.m_arready(guarded_ready),.rvalid(m_axi_rvalid),.rready(s_axi_rready),.rlast(m_axi_rlast),.rresp(m_axi_rresp),.mode_active(mode_active),.mode_ready(mode_ready_int),.fault(mode_fault));
gb_mm2s_read_fence #(.BASE0(BASE0),.BASE1(BASE1),.BYTES(BYTES)) fence(.hit0(ar_hit0),.hit1(ar_hit1),.clk(clk),.reset(reset||!mode_active),.fence_req(fault_latched||(fence_req&&(fence_active||(!s_axi_arvalid&&!ar_valid)))),.fence_old1(fence_old1),.idle0(idle0),.idle1(idle1),.tracker_fault(track_fault),.s_araddr(ar_addr),.s_arlen(ar_len),.s_arsize(ar_size),.s_arvalid(guarded_valid),.s_arready(guarded_ready),.m_arvalid(m_axi_arvalid),.m_arready(m_axi_arready),.fence_ready(fence_ready_int),.active(fence_active),.fault(fence_fault));
gb_mm2s_read_retire #(.BASE0(BASE0),.BASE1(BASE1),.BYTES(BYTES)) tracker(.clk(clk),.reset(reset||!mode_active),.araddr(ar_addr),.arlen(ar_len),.arsize(ar_size),.arburst(ar_burst),.arvalid(m_axi_arvalid&&mode_active),.arready(m_axi_arready),.rvalid(m_axi_rvalid&&mode_active),.rready(s_axi_rready),.rlast(m_axi_rlast),.rresp(m_axi_rresp),.idle0(idle0),.idle1(idle1),.fault(track_fault));
assign fault=fault_latched|mode_fault|fence_fault|track_fault;
assign mode_ready=mode_ready_int && !fault && mode_active==mode_req;assign fence_ready=fence_ready_int && !fault && !s_axi_arvalid && !ar_valid;
endmodule
