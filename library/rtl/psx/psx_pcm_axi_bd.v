`timescale 1ns/1ps
// BD wrapper around unmodified audio_v9/pcm_axi.sv (v9_pcm_axi) exposing a
// properly attributed AXI4-Lite slave interface at 0x41240000 for PSX.
// Keeps build_timestamp_source/timestamp read-only at +0x00 and exposes
// AU9 stereo PCM FIFO at +0x10..+0x1C (CORE=13, clk1x=33,873,457 Hz -> 48 kHz).
module psx_pcm_axi_bd (
   (* X_INTERFACE_PARAMETER="FREQ_HZ 33873457" *) input wire sample_clk,
   input  wire [15:0] left,
   input  wire [15:0] right,
   input  wire [31:0] gpio_io_i,
   (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET s_axi_aresetn" *) input wire s_axi_aclk,
   (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_LOW" *) input wire s_axi_aresetn,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4LITE, DATA_WIDTH 32, ADDR_WIDTH 9, READ_WRITE_MODE READ_WRITE" *) input wire [8:0] s_axi_awaddr,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input  wire        s_axi_awvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output wire        s_axi_awready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WDATA" *)   input  wire [31:0] s_axi_wdata,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *)   input  wire [3:0]  s_axi_wstrb,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WVALID" *)  input  wire        s_axi_wvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WREADY" *)  output wire        s_axi_wready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BRESP" *)   output wire [1:0]  s_axi_bresp,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BVALID" *)  output wire        s_axi_bvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BREADY" *)  input  wire        s_axi_bready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *)  input  wire [8:0]  s_axi_araddr,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input  wire        s_axi_arvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output wire        s_axi_arready,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RDATA" *)   output wire [31:0] s_axi_rdata,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RRESP" *)   output wire [1:0]  s_axi_rresp,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RVALID" *)  output wire        s_axi_rvalid,
   (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RREADY" *)  input  wire        s_axi_rready
);
   v9_pcm_axi #(
      .HZ(33873457),
      .CORE(13),
      .SHIFT(10)
   ) u_pcm (
      .sample_clk(sample_clk),
      .left(left),
      .right(right),
      .gpio_io_i(gpio_io_i),
      .s_axi_aclk(s_axi_aclk),
      .s_axi_aresetn(s_axi_aresetn),
      .s_axi_awaddr(s_axi_awaddr),
      .s_axi_araddr(s_axi_araddr),
      .s_axi_awvalid(s_axi_awvalid),
      .s_axi_wvalid(s_axi_wvalid),
      .s_axi_bready(s_axi_bready),
      .s_axi_arvalid(s_axi_arvalid),
      .s_axi_rready(s_axi_rready),
      .s_axi_wdata(s_axi_wdata),
      .s_axi_wstrb(s_axi_wstrb),
      .s_axi_arready(s_axi_arready),
      .s_axi_awready(s_axi_awready),
      .s_axi_wready(s_axi_wready),
      .s_axi_rvalid(s_axi_rvalid),
      .s_axi_bvalid(s_axi_bvalid),
      .s_axi_rdata(s_axi_rdata),
      .s_axi_rresp(s_axi_rresp),
      .s_axi_bresp(s_axi_bresp)
   );
endmodule
