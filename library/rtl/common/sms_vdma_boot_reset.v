`timescale 1ns/1ps
// Startup/full-system-reset VDMA sequencer, NOT a live-transaction reset.
// Assumptions: 100 MHz ps_clk, 21.477 MHz stream_clk, 142.857 MHz mem_clk;
// all system masters/DDR transactions were coordinated before sys_resetn fell.
// Detect edges in PS domain (stream divide 1, mem divide 4), keep access shut,
// reassert reset after both clocks are active, count 24 stream and 24 divided
// memory transitions, then settle for the same interval before access opens.
// Runtime clock loss latches fault and leaves the running interface unchanged:
// software/system must stop, drain and coordinate a full reset separately.
module sms_vdma_boot_reset(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET sys_resetn:vdma_resetn:access_ready" *) input wire ps_clk,
 input wire stream_clk,mem_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_LOW" *) input wire sys_resetn,
 input wire clocks_ready,clear_after_drain, output wire live,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_LOW" *) output reg vdma_resetn=0,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_LOW" *) output reg access_ready=0,
 output reg fault=0);
 // Free-running event sources keep running across PS reset. They do not
 // carry transaction state and require no cross-domain reset release.
 reg stream_tick=0;reg [2:0] mem_div=0;
 always @(posedge stream_clk) stream_tick<=~stream_tick;
 always @(posedge mem_clk) mem_div<=mem_div+1'b1;
 (* ASYNC_REG="TRUE" *) reg [1:0] st_sync=0,mt_sync=0;
 reg st_prev=0,mt_prev=0;wire st_edge=st_sync[1]^st_prev,mt_edge=mt_sync[1]^mt_prev;
 reg [6:0] st_age=127,mt_age=127;reg [2:0] st_seen=0,mt_seen=0;
 reg [5:0] st_count=0,mt_count=0;reg [2:0] pulse_count=0;
 localparam WAIT_CLOCK=0,PULSE=1,RESET_COUNT=2,SETTLE=3,RUN=4;
 reg [2:0] state=WAIT_CLOCK;
 assign live=st_seen>=4 && mt_seen>=4 && st_age<48 && mt_age<48;
 wire clocks_live=clocks_ready && st_seen>=4 && mt_seen>=4 && st_age<48 && mt_age<48;
 always @(posedge ps_clk)begin
  if(!sys_resetn)begin
   st_sync<=0;mt_sync<=0;st_prev<=0;mt_prev<=0;st_age<=127;mt_age<=127;st_seen<=0;mt_seen<=0;
   st_count<=0;mt_count<=0;pulse_count<=0;state<=WAIT_CLOCK;vdma_resetn<=0;access_ready<=0;fault<=0;
  end else begin
   st_sync<={st_sync[0],stream_tick};mt_sync<={mt_sync[0],mem_div[2]};st_prev<=st_sync[1];mt_prev<=mt_sync[1];
   if(st_edge)begin st_age<=0;if(st_seen<4)st_seen<=st_seen+1'b1;end else if(st_age<127)st_age<=st_age+1'b1;
   if(mt_edge)begin mt_age<=0;if(mt_seen<4)mt_seen<=mt_seen+1'b1;end else if(mt_age<127)mt_age<=mt_age+1'b1;
   if(st_age>=48)st_seen<=0;if(mt_age>=48)mt_seen<=0;
   case(state)
    WAIT_CLOCK:begin vdma_resetn<=0;access_ready<=0;st_count<=0;mt_count<=0;pulse_count<=0;if(clocks_live)begin vdma_resetn<=1;state<=PULSE;end end
    PULSE:if(!clocks_live)begin vdma_resetn<=0;state<=WAIT_CLOCK;end else begin
      if(st_edge && st_count<10)st_count<=st_count+1'b1;if(mt_edge && mt_count<10)mt_count<=mt_count+1'b1;
      if(st_count>=10 && mt_count>=10)begin vdma_resetn<=0;st_count<=0;mt_count<=0;state<=RESET_COUNT;end end
    RESET_COUNT:if(!clocks_live)begin vdma_resetn<=0;state<=WAIT_CLOCK;end else begin
      if(st_edge && st_count<24)st_count<=st_count+1'b1;if(mt_edge && mt_count<24)mt_count<=mt_count+1'b1;
      if(st_count>=24 && mt_count>=24)begin vdma_resetn<=1;st_count<=0;mt_count<=0;state<=SETTLE;end end
    SETTLE:if(!clocks_live)begin vdma_resetn<=0;state<=WAIT_CLOCK;end else begin
      if(st_edge && st_count<24)st_count<=st_count+1'b1;if(mt_edge && mt_count<24)mt_count<=mt_count+1'b1;
      if(st_count>=24 && mt_count>=24)begin access_ready<=1;state<=RUN;end end
    RUN:if(!clocks_live)fault<=1;else if(clear_after_drain)fault<=0;
    default:begin state<=WAIT_CLOCK;vdma_resetn<=0;access_ready<=0;fault<=1;end
   endcase
  end
 end
endmodule
