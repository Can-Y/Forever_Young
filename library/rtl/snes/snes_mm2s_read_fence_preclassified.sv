`timescale 1ns/1ps
// Experimental AR fence for an MM2S-only path. All controls/status are AXI
// clock synchronous. PS requests after a verified switch to the other frame.
// Activate only between AR transactions so a previously asserted stalled
// address is never withdrawn. Once active, a late old-buffer request is blocked
// and latches fault; safe reset/recovery is then needed. Before reusing the
// fenced buffer for display, clear request and observe active deasserted.
module snes_mm2s_read_fence #(parameter [31:0] BASE0=32'h0e800000,BASE1=32'h0e840000,
 parameter integer BYTES=172032)(
 input wire clk,reset,input wire fence_req,fence_old1,input wire idle0,idle1,tracker_fault,input wire hit0,hit1,
 input wire [31:0] s_araddr,input wire [7:0] s_arlen,input wire [2:0] s_arsize,input wire s_arvalid,output wire s_arready,
 output wire m_arvalid,input wire m_arready,output wire fence_ready,output reg active,output reg fault
);
 reg old1;
 wire blocked=active && (old1?hit1:hit0);
 assign m_arvalid=s_arvalid && !blocked;
 assign s_arready=m_arready && !blocked;
 assign fence_ready=active && !fault && !tracker_fault && (old1?idle1:idle0) && !s_arvalid;
 always @(posedge clk)begin
  if(reset)begin active<=0;old1<=0;fault<=0;end
  else begin
   if(tracker_fault || (blocked && s_arvalid))fault<=1;
   if(!fence_req && !fault)active<=0;
   else if(fence_req && !active && !s_arvalid && !fault && !tracker_fault)begin old1<=fence_old1;active<=1;end
  end
 end
endmodule
