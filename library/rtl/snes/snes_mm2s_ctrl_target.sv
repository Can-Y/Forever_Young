`timescale 1ns/1ps
// Destination of a single-outstanding atomic CDC mailbox, in MM2S AXI clock.
// Command data bits: mode, fence request, fenced buffer index. Software must
// await the response before changing fields. This is not a PS register block.
module snes_mm2s_ctrl_target(
 input wire clk,reset,input wire cmd_valid,output wire cmd_ready,
 input wire [15:0] cmd_seq,input wire [7:0] cmd_opcode,input wire [3:0] cmd_strb,input wire [31:0] cmd_addr,cmd_data,
 output reg rsp_valid,input wire rsp_ready,output reg [15:0] rsp_seq,
 output reg [7:0] rsp_code,
 output reg mode_req,fence_req,fence_old1,
 input wire mode_ready,fence_ready,fence_active,bridge_fault
);
 reg waiting,settle;
 assign cmd_ready=!reset && !waiting && !rsp_valid;
 always @(posedge clk)begin
  if(reset)begin mode_req<=0;fence_req<=0;fence_old1<=0;waiting<=0;settle<=0;rsp_valid<=0;rsp_seq<=0;rsp_code<=0;end
  else begin
   if(rsp_valid && rsp_ready)rsp_valid<=0;
   if(cmd_valid && cmd_ready)begin
    rsp_seq<=cmd_seq;
    if(bridge_fault || cmd_opcode!=0 || cmd_strb!=4'hf || cmd_addr!=0 || |cmd_data[31:3] || (!cmd_data[0] && cmd_data[1]) || (cmd_data[1] && cmd_data[0]!=mode_req) ||
       ((fence_req || fence_active) && ((cmd_data[0]!=mode_req) || (cmd_data[1] && cmd_data[2]!=fence_old1))))begin
     rsp_code<=8'h01;rsp_valid<=1;
    end else begin
     mode_req<=cmd_data[0];fence_req<=cmd_data[1];fence_old1<=cmd_data[2];waiting<=1;settle<=1;
    end
   end
   if(waiting)begin
    if(bridge_fault)begin waiting<=0;rsp_code<=8'h02;rsp_valid<=1;end
    // snes_mm2s_status_registered samples the previous mode on the
    // command edge. Ignore that sample while still honoring faults.
    else if(settle)settle<=0;
    else if(mode_ready && (fence_req?fence_ready:!fence_active))begin waiting<=0;rsp_code<=0;rsp_valid<=1;end
   end
  end
 end
endmodule
