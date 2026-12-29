`timescale 1ns/1ps
// Passive VDMA AXI monitor only. bit0 says local handshakes are currently
// quiet; it is NOT a stop/reset authorization. Software must independently
// stop source and both DMA channels and ensure all other masters are drained.
// bit1 is a sticky monitor fault. Reset only under common fabric reset or
// independently established drain; never reset to hide in-flight traffic.
module neo_vdma_status_bd(
 input wire clk,resetn,
 input wire obs_awvalid,obs_awready,obs_wvalid,obs_wready,obs_wlast,
 input wire obs_bvalid,obs_bready,input wire [1:0] obs_bresp,
 input wire obs_arvalid,obs_arready,input wire [7:0] obs_arlen,
 input wire obs_rvalid,obs_rready,obs_rlast,input wire [1:0] obs_rresp,
 output wire [31:0] status
);
 wire quiet,fault;
 neo_vdma_retire #(.DEPTH(16)) monitor(
  .clk(clk),.reset(~resetn),.stop_request(1'b1),.admission_closed(1'b1),
  .awvalid(obs_awvalid),.awready(obs_awready),.wvalid(obs_wvalid),.wready(obs_wready),
  .wlast(obs_wlast),.bvalid(obs_bvalid),.bready(obs_bready),.bresp(obs_bresp),
  .arvalid(obs_arvalid),.arready(obs_arready),.arlen(obs_arlen),.rvalid(obs_rvalid),
  .rready(obs_rready),.rlast(obs_rlast),.rresp(obs_rresp),.retired(quiet),.fault(fault));
 // Cold-start witness for 640x480 RGB888, three aligned frame transfers
 // at 64 bits/beat. The VDMA configuration guarantees full strobes.
 // Count data handshakes, then wait until all outstanding responses
 // have retired. This does not indicate which buffer is safe to map.
 // The sticky bit is only valid for a single capture since global reset.
 localparam [18:0] THREE_FRAMES=19'd345600;
 reg [18:0] written;
 reg complete;
 always @(posedge clk)begin
  if(!resetn)begin written<=0;complete<=0;end
  else if(!fault)begin
   if(written!=THREE_FRAMES && obs_wvalid && obs_wready)
    written<=written+1'b1;
   if(written==THREE_FRAMES && quiet)complete<=1;
  end
 end
 assign status={16'h4e56,13'b0,complete,fault,quiet};
endmodule
