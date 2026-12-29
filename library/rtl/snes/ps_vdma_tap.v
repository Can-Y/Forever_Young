`timescale 1ns/1ps
module ps_vdma_tap(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF MON, ASSOCIATED_RESET reset, FREQ_HZ 100000000" *) input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 input wire request,healthy,claim,output reg stopped,output wire fault,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON AWADDR", X_INTERFACE_MODE="monitor", X_INTERFACE_PARAMETER="PROTOCOL AXI4LITE, DATA_WIDTH 32, ADDR_WIDTH 9" *) input wire [8:0] awaddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON AWVALID" *) input wire awvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON AWREADY" *) input wire awready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON WDATA" *) input wire [31:0] wdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON WVALID" *) input wire wvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON WREADY" *) input wire wready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON BVALID" *) input wire bvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON BREADY" *) input wire bready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON BRESP" *) input wire [1:0] bresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON ARADDR" *) input wire [8:0] araddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON ARVALID" *) input wire arvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON ARREADY" *) input wire arready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON RVALID" *) input wire rvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON RREADY" *) input wire rready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON RRESP" *) input wire [1:0] rresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 MON RDATA" *) input wire [31:0] rdata
);
 wire observed;
 // Register before the existing two-flop synchronizer in the memory domain.
 always @(posedge clk) stopped <= !reset && observed;
 ps_vdma_observer observer(.clk(clk),.reset(reset),.request(request),.healthy(healthy),.claim(claim),.stopped(observed),.fault(fault),.awaddr(awaddr),.awvalid(awvalid),.awready(awready),.wdata(wdata),.wvalid(wvalid),.wready(wready),.bvalid(bvalid),.bready(bready),.bresp(bresp),.araddr(araddr),.arvalid(arvalid),.arready(arready),.rvalid(rvalid),.rready(rready),.rresp(rresp),.rdata(rdata));
endmodule
