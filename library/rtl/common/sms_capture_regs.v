`timescale 1ns/1ps
// Experimental PS capture control, all signals in ps_clk. The driver is
// responsible for VDMA completion, abort, and DDR write retirement before
// driving frame_ack or abort_done. Reset leaves capture disabled.
module sms_capture_regs(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET reset:local_reset, FREQ_HZ 100000000" *) input wire ps_clk,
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
 input wire mm_halt,mm_idle,mm_error,mm_ctrl_error,mm_ack,rom_ack,
 input wire clock_fault,live,locks_ok,rom_error,write_error,stop_safe,
 input wire core_tick,core_lock,static_lock,
 output reg mm_block,read_freeze,clear_after_drain,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output reg local_reset=1,
 input wire mm2s_idle,mm2s_fault,rom_idle,rom_fault,
 // Diagnostic only: no access isolation is implied by a sampled halt.
 input wire vdma_hw_halted,vdma_hw_observe_fault,
 input wire vdma_control_fence_idle,vdma_control_fence_fault,vdma_write_frozen,vdma_write_fence_fault,
 output reg vdma_freeze_writes,vdma_isolate_reads,vdma_freeze_memory
);

 // Recovery command register at +20. Only an isolated, retired system
 // may accept discard confirmation and enter the local reset phase.
 reg [2:0] phase;
 reg [9:0] stable;
 reg tick=0;
 always @(posedge core_tick) tick<=~tick;
 (* ASYNC_REG="TRUE" *) reg [1:0] ts=0,ma=0,ra=0;
 reg prev;
 reg [6:0] age;
 always @(posedge ps_clk) begin
   ts<={ts[0],tick};
   ma<={ma[0],mm_ack}; ra<={ra[0],rom_ack};
   prev<=ts[1];
   if(reset) age<=127;
   else if(prev!=ts[1]) age<=0;
   else if(age<127) age<=age+1'b1;
 end
 wire healthy=live && core_lock && static_lock && age<48;
 wire bad=mm_error||mm_ctrl_error||rom_error||write_error||mm2s_fault||rom_fault||
          vdma_hw_observe_fault||vdma_control_fence_fault||vdma_write_fence_fault;
 wire retired=mm_block && mm_halt && mm_idle && stop_safe && read_freeze &&
              ma[1] && ra[1] && !bad;
 reg af,wf;reg [7:0] a;reg [31:0] d;reg [3:0] st;
 wire start=af&&wf&&!bvalid&&a==20&&st==15;
 wire qualified=&stable;
 always @(posedge ps_clk) begin
   if(reset) begin
     phase<=0; stable<=0; mm_block<=0; read_freeze<=0;
     local_reset<=1; clear_after_drain<=0;
   end else begin
     if(!healthy || (phase==2 && !retired) || (phase==4 && !locks_ok)) stable<=0;
     else if(!qualified) stable<=stable+1'b1;
     case(phase)
       0:begin local_reset<=0;
         if(clock_fault) begin phase<=1; stable<=0; end
       end
       1:if(start && d==1 && qualified && mm_halt && stop_safe && !bad && !ma[1] && !ra[1]) begin
          mm_block<=1; read_freeze<=1; phase<=2; stable<=0;
       end
       2:if(start && d==2 && qualified && healthy && retired) begin
          local_reset<=1; phase<=3; stable<=0;
       end
       3:if(qualified && healthy) begin
          local_reset<=0; clear_after_drain<=1; phase<=4; stable<=0;
       end
       4:if(qualified && healthy && locks_ok && !clock_fault && !bad) begin
          clear_after_drain<=0; phase<=5;
       end
       5:if(start && d==4 && healthy && !clock_fault && !bad && retired && locks_ok) begin
          mm_block<=0; read_freeze<=0; phase<=6;
       end
       6:if(!ma[1]&&!ra[1]&&!vdma_write_frozen) phase<=0;
       default:phase<=7;
     endcase
   end
 end
 assign awready=!reset&&!af&&!bvalid;assign wready=!reset&&!wf&&!bvalid;assign arready=!reset&&!rvalid;
 always @(posedge ps_clk)begin
  if(reset)begin af<=0;wf<=0;a<=0;d<=0;st<=0;bresp<=0;bvalid<=0;rdata<=0;rresp<=0;rvalid<=0;arm_req<=0;frame_ack<=0;abort_done<=0;vdma_frame_done<=0;vdma_reset_done<=0;vdma_stopped<=0;discarded<=0;vdma_fault<=0;vdma_freeze_writes<=0;vdma_isolate_reads<=0;vdma_freeze_memory<=0;end
  else begin
   if(awvalid&&awready)begin a<=awaddr;af<=1;end
   if(wvalid&&wready)begin d<=wdata;st<=wstrb;wf<=1;end
   if(bvalid&&bready)bvalid<=0;
   if(af&&wf&&!bvalid)begin af<=0;wf<=0;bvalid<=1;
    if(start && (d==1||d==2||d==4)) bresp<=0;
    else if(a==0 && (phase==0 || d==0) && (st==1 || st==15) && (d&32'hffffff00)==0)begin arm_req<=d[0];frame_ack<=d[1];abort_done<=d[2];vdma_frame_done<=d[3];vdma_reset_done<=d[4];vdma_stopped<=d[5];discarded<=d[6];vdma_fault<=d[7];bresp<=0;end
    else if(a==16 && (phase<2 || phase==6) && (st==1 || st==15) && (d&32'hfffffff8)==0 &&
      (!abort_pending || !vdma_freeze_memory || d[2]) &&
      (!d[2] || (d[1:0]==2'b11 && vdma_freeze_writes && vdma_isolate_reads &&
       vdma_hw_halted && vdma_control_fence_idle && !vdma_hw_observe_fault &&
       !vdma_control_fence_fault && !vdma_write_fence_fault)))begin
      vdma_freeze_writes<=d[0];vdma_isolate_reads<=d[1];vdma_freeze_memory<=d[2];bresp<=0;end
    else bresp<=2'b10;
   end
   if(phase!=0) begin
     arm_req<=0;frame_ack<=0;abort_done<=0;vdma_frame_done<=0;
     vdma_reset_done<=0;vdma_stopped<=0;discarded<=0;vdma_fault<=0;
   end
   if(phase==5 && start && d==4 && healthy && !clock_fault && !bad && retired && locks_ok) begin
     vdma_freeze_memory<=0;vdma_freeze_writes<=0;vdma_isolate_reads<=0;
   end
   if(rvalid&&rready)rvalid<=0;
   if(arvalid&&arready)begin rvalid<=1;rresp<=0;
    case(araddr)
     0:rdata<={24'b0,vdma_fault,discarded,vdma_stopped,vdma_reset_done,vdma_frame_done,abort_done,frame_ack,arm_req};
     4:rdata<={27'b0,fault,capture_active,abort_pending,frame_pending,arm_seen};
     8:rdata<={28'b0,rom_fault,rom_idle,mm2s_fault,mm2s_idle};
     12:rdata<={26'b0,vdma_write_fence_fault,vdma_write_frozen,vdma_control_fence_fault,vdma_control_fence_idle,vdma_hw_observe_fault,vdma_hw_halted};
     20:rdata<={21'b0,clock_fault,ra[1],ma[1],mm_idle,mm_halt,bad,retired,qualified,phase};
     16:rdata<={29'b0,vdma_freeze_memory,vdma_isolate_reads,vdma_freeze_writes};
     default:begin rdata<=0;rresp<=2'b10;end
    endcase
   end
  end
 end
endmodule

