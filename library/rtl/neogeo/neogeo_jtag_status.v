`timescale 1ns/1ps
// Dedicated read-only AXI4-Lite status slave for the JTAG-to-AXI master.
// The JTAG master is wired straight to this block (no interconnect), which is
// how the NES project's JTAG status probe is built: the debug path must not
// depend on the crossbar's address decode or on the PS.
//
//   0x00 ID            0x4E454F02
//   0x04 STATUS        [0]halted [1]rom_loaded [2]capture [3]ddr_fault
//                      [4]video_fault [5]halt_req
//   0x08 DEBUG0        {pad[15:0], progress[15:0]}
//   0x0C ROM_READS
//   0x10 CPU_ADDR
//   0x14 VIDEO_COMMITS
//   0x18 ROM_BASE
//   0x1C PAD_IN
// Writes answer SLVERR and change nothing.
module neogeo_jtag_status_v2(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET reset" *) input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_LOW" *) input wire reset,
 input wire halted,rom_loaded,capture_on,ddr_fault,video_fault,halt_req,
 input wire [15:0] progress,pad_word,rom_reads,cpu_addr,
 input wire [31:0] video_commits,rom_base,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4LITE, DATA_WIDTH 32, ADDR_WIDTH 8" *) input wire [7:0] s_axi_araddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input wire s_axi_arvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output wire s_axi_arready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output reg [31:0] s_axi_rdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output reg [1:0] s_axi_rresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output reg s_axi_rvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input wire s_axi_rready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWADDR" *) input wire [7:0] s_axi_awaddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input wire s_axi_awvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output reg s_axi_awready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input wire [31:0] s_axi_wdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input wire [3:0] s_axi_wstrb,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input wire s_axi_wvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output reg s_axi_wready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output reg [1:0] s_axi_bresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output reg s_axi_bvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input wire s_axi_bready
);
 reg r_pend,w_pend;
 reg [7:0] ar_addr_q;
 assign s_axi_arready=!r_pend && !s_axi_rvalid;
 always @(posedge clk) begin
  if(!reset) begin
   r_pend<=0;s_axi_rvalid<=0;s_axi_rdata<=0;s_axi_rresp<=0;ar_addr_q<=0;
   w_pend<=0;s_axi_awready<=0;s_axi_wready<=0;s_axi_bvalid<=0;s_axi_bresp<=0;
  end else begin
   if(s_axi_arvalid && s_axi_arready) begin r_pend<=1;ar_addr_q<=s_axi_araddr;end
   if(r_pend && !s_axi_rvalid) begin
    r_pend<=0;s_axi_rvalid<=1;s_axi_rresp<=2'b00;
    case(ar_addr_q[7:2])
     6'h00:s_axi_rdata<=32'h4E454F02;
     6'h01:s_axi_rdata<={26'b0,halt_req,capture_on,video_fault,ddr_fault,rom_loaded,halted};
     6'h02:s_axi_rdata<={pad_word,progress};
     6'h03:s_axi_rdata<={16'b0,rom_reads};
     6'h04:s_axi_rdata<={8'b0,8'h0,cpu_addr};
     6'h05:s_axi_rdata<=video_commits;
     6'h06:s_axi_rdata<=rom_base;
     6'h07:s_axi_rdata<={16'b0,pad_word};
     default:s_axi_rdata<=32'hdead_beef;
    endcase
   end
   if(s_axi_rvalid && s_axi_rready) s_axi_rvalid<=0;
   // read-only: accept the write, answer SLVERR, change nothing
   if(s_axi_awvalid && !w_pend && !s_axi_bvalid) begin w_pend<=1;s_axi_awready<=1;end
   else s_axi_awready<=0;
   if(s_axi_wvalid && !s_axi_bvalid) begin s_axi_wready<=1;end
   else s_axi_wready<=0;
   if(w_pend && s_axi_wready && !s_axi_bvalid) begin
    w_pend<=0;s_axi_bvalid<=1;s_axi_bresp<=2'b10;
   end
   if(s_axi_bvalid && s_axi_bready) s_axi_bvalid<=0;
  end
 end
endmodule
