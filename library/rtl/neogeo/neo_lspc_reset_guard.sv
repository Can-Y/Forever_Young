`timescale 1ns/1ps
// Experimental synchronous LSPC reset sequencer. All inputs must already be
// synchronous to clk. stop_req must prevent new CPU VRAM accesses; cpu_stopped
// is an independent acknowledgement, not merely an echo of stop_req.
// power_resetn is an unconditional startup/emergency reset and is NOT a drain
// guarantee. Hold it through a rising clk edge and release it synchronously to
// clk. The system must define its own recovery for emergency resets.
// ram_write_permit may gate both RAM write enables in this same clock domain.
// Drain timeout fails closed without resetting the core; CPU stop remains held.
module neo_lspc_reset_guard #(
 parameter integer HOLD_CYCLES=16,
 parameter integer TIMEOUT_CYCLES=65536
)(
 input wire clk,power_resetn,reset_req,cpu_stopped,vram_req_n,slow_we_n,fast_we_n,
 output wire stop_req,core_resetn,ram_write_permit,fault
);
 localparam [2:0] IDLE=0,DRAIN=1,RESETTING=2,FAILED_DRAIN=3,FAILED_RESET=4;
 reg [2:0] state;
 reg quiet_seen;
 reg [31:0] elapsed,held;
 wire quiet=cpu_stopped && vram_req_n && slow_we_n && fast_we_n;
 assign stop_req=(state!=IDLE);
 assign core_resetn=power_resetn && state!=RESETTING && state!=FAILED_RESET;
 assign ram_write_permit=core_resetn;
 assign fault=(state==FAILED_DRAIN || state==FAILED_RESET);
 always @(posedge clk) begin
  if(!power_resetn) begin state<=IDLE;quiet_seen<=0;elapsed<=0;held<=0;end
  else case(state)
   IDLE: begin
    quiet_seen<=0;elapsed<=0;held<=0;
    if(reset_req)state<=DRAIN;
   end
   DRAIN: begin
    if(quiet && quiet_seen) begin state<=RESETTING;held<=0;end
    else if(TIMEOUT_CYCLES<2 || elapsed>=TIMEOUT_CYCLES-1)state<=FAILED_DRAIN;
    else begin elapsed<=elapsed+1'b1;quiet_seen<=quiet;end
   end
   RESETTING: begin
    if(!quiet)state<=FAILED_RESET;
    else if(held>=HOLD_CYCLES-1 && !reset_req)begin state<=IDLE;held<=0;end
    else if(held<HOLD_CYCLES)held<=held+1'b1;
   end
   FAILED_DRAIN: state<=FAILED_DRAIN;
   FAILED_RESET: state<=FAILED_RESET;
   default: state<=FAILED_RESET;
  endcase
 end
endmodule
