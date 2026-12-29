`timescale 1ns/1ps
// Raw, same-domain observations only: no bit claims whole-platform safety.
// Software keeps request asserted until every independent lease is drained.
module sn24_quiesce_regs(
 input wire trace_rm,trace_cmd,trace_hp1,trace_hp1_healthy,
 input wire [2:0] trace_hp1_detail,
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET reset, FREQ_HZ 100000000" *) input wire clk,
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
 output reg request,input wire core_idle,video_idle,control_idle,cart_drained,
 input wire cap_active,cap_abort,cap_frame,cap_seen,cap_fault,system_hold,core_fault,ack_rejected,display_safe,
 output wire platform_fault_out,
 output reg id_request,input wire id_ack,id_heartbeat,input wire [31:0] id_core,id_abi
);
 reg af,wf,seen_ready,platform_fault;reg [7:0] addr;reg [31:0] data;reg [3:0] mask;
 assign awready=!reset&&!af&&!bvalid;assign wready=!reset&&!wf&&!bvalid;assign arready=!reset&&!rvalid;
 // Record the first cycle the original q[9] latch sees a fault.
 // These signals already terminate in the same 100 MHz control domain.
 // This register has no path back to request, release, or reset.
 reg [15:0] trace;
 reg [2:0] detail;
 wire [14:0] observation = {request,display_safe,cart_drained,control_idle,
   video_idle,core_idle,cap_abort,cap_active,cap_fault,ack_rejected,
   trace_hp1_healthy,system_hold,trace_hp1,trace_cmd,trace_rm};
 always @(posedge clk) begin
   if(reset) begin trace<=0; detail<=0; end
   else if(!trace[15] && (core_fault || (seen_ready && system_hold))) begin
     trace<={1'b1,observation};
     detail<=trace_hp1_detail;
   end
 end
 assign platform_fault_out=platform_fault || system_hold || core_fault;
 always @(posedge clk)begin
  if(reset)begin af<=0;wf<=0;addr<=0;data<=0;mask<=0;bresp<=0;bvalid<=0;rdata<=0;rresp<=0;rvalid<=0;request<=0;id_request<=0;seen_ready<=0;platform_fault<=0;end
  else begin
   if(!system_hold)seen_ready<=1;
   if(core_fault || (seen_ready && system_hold))platform_fault<=1;
   if(awvalid&&awready)begin addr<=awaddr;af<=1;end
   if(wvalid&&wready)begin data<=wdata;mask<=wstrb;wf<=1;end
   if(bvalid&&bready)bvalid<=0;
   if(af&&wf&&!bvalid)begin af<=0;wf<=0;bvalid<=1;
    if(addr==0 && (mask==1 || mask==15) && !(data&32'hfffffffe))begin request<=data[0];bresp<=0;end
    else if(addr==8'h10 && (mask==1 || mask==15) && !(data&32'hfffffffe))begin id_request<=data[0];bresp<=0;end
    else bresp<=2'b10;
   end
   if(rvalid&&rready)rvalid<=0;
   if(arvalid&&arready)begin rvalid<=1;rresp<=0;
    case(araddr)
     0:rdata<={31'b0,request};
     4:rdata<={20'b0,display_safe,ack_rejected,platform_fault_out,cap_fault,cap_seen,cap_frame,cap_abort,cap_active,cart_drained,control_idle,video_idle,core_idle};
     8:rdata<=32'h534e0003;
     8'h10:rdata<={29'b0,id_heartbeat,id_ack,id_request};
     8'h14:rdata<=id_ack ? id_core : 32'b0;
     8'h18:rdata<=id_ack ? id_abi : 32'b0;
     8'h1c:rdata<={16'h534e,trace};
     8'h20:rdata<={29'b0,detail};
     default:begin rdata<=0;rresp<=2'b10;end
    endcase
   end
  end
 end
endmodule
