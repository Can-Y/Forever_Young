`timescale 1ns/1ps
// Experimental PS capture control, all signals in ps_clk. The driver is
// responsible for VDMA completion, abort, and DDR write retirement before
// driving frame_ack or abort_done. Reset leaves capture disabled.
module gba_capture_control_regs(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET reset, FREQ_HZ 100000000" *) input wire ps_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire reset,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWADDR", X_INTERFACE_PARAMETER="PROTOCOL AXI4LITE, DATA_WIDTH 32, ADDR_WIDTH 8" *) input wire [7:0] awaddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input wire awvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output wire awready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input wire [31:0] wdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input wire [3:0] wstrb,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input wire wvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output wire wready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output reg [1:0] bresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output reg bvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input wire bready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *) input wire [7:0] araddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input wire arvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output wire arready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output reg [31:0] rdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output reg [1:0] rresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output reg rvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input wire rready,
 output reg arm_req,frame_ack,abort_done,vdma_frame_done,vdma_reset_done,vdma_stopped,discarded,vdma_fault,input wire arm_seen,frame_pending,abort_pending,capture_active,fault,
 output reg verify_request,start_request,stop_request,input wire [8:0] control_status
);
 reg af,wf;reg [7:0] a;reg [31:0] d;reg [3:0] st;
 assign awready=!reset&&!af&&!bvalid;assign wready=!reset&&!wf&&!bvalid;assign arready=!reset&&!rvalid;
 always @(posedge ps_clk)begin
  if(reset)begin af<=0;wf<=0;a<=0;d<=0;st<=0;bresp<=0;bvalid<=0;rdata<=0;rresp<=0;rvalid<=0;arm_req<=0;frame_ack<=0;abort_done<=0;vdma_frame_done<=0;vdma_reset_done<=0;vdma_stopped<=0;discarded<=0;vdma_fault<=0;verify_request<=0;start_request<=0;stop_request<=0;end
  else begin
   if(awvalid&&awready)begin a<=awaddr;af<=1;end
   if(wvalid&&wready)begin d<=wdata;st<=wstrb;wf<=1;end
   if(bvalid&&bready)bvalid<=0;
   if(af&&wf&&!bvalid)begin af<=0;wf<=0;bvalid<=1;
    if(a==0 && st==1)begin arm_req<=d[0];frame_ack<=d[1];abort_done<=d[2];vdma_frame_done<=d[3];vdma_reset_done<=d[4];vdma_stopped<=d[5];discarded<=d[6];vdma_fault<=d[7];bresp<=0;end
    else if(a==8 && st==4'hf && (d & 32'hfffffff8)==32'h47ba0000 && !(d[1] && d[2]))begin verify_request<=d[0];start_request<=d[1];stop_request<=d[2];bresp<=0;end
    else bresp<=2'b10;
   end
   if(rvalid&&rready)rvalid<=0;
   if(arvalid&&arready)begin rvalid<=1;rresp<=0;
    case(araddr)
     0:rdata<={24'b0,vdma_fault,discarded,vdma_stopped,vdma_reset_done,vdma_frame_done,abort_done,frame_ack,arm_req};
     4:rdata<={27'b0,fault,capture_active,abort_pending,frame_pending,arm_seen};
     8:rdata<=32'h47ba0000 | {29'b0,stop_request,start_request,verify_request};
     12:rdata<={23'b0,control_status};
     default:begin rdata<=0;rresp<=2'b10;end
    endcase
   end
  end
 end
endmodule
