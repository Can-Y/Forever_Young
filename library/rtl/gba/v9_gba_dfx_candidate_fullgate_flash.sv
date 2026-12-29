`timescale 1ns/1ps
// Experimental physical boundary. ID constants do not imply shell compatibility.
module v9_gba_dfx_candidate_fullgate_flash #(parameter integer TIMEOUT_CYCLES=100000)(
 output wire [15:0] v9left,v9right,

 input wire ctrl_clk,ctrl_reset,axi_clk,axi_reset,
 input wire capture_request,commit_valid,commit_ready,frame_fault,output wire capture_busy,capture_fault,
 input wire cmd_valid,output wire cmd_ready,input wire [7:0] cmd_opcode,input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output wire rsp_valid,input wire rsp_ready,output wire [15:0] rsp_seq,output wire [7:0] rsp_code,output wire [31:0] rsp_data,
 output wire cmd_busy,cmd_timeout,cmd_fault,input wire timeout_clear,
 output wire local_quiesced,memory_fault,video_fault,video_abort_req,input wire video_abort_ack,
 output wire [31:0] araddr,awaddr,output wire [7:0] arlen,awlen,output wire [2:0] arsize,awsize,output wire [1:0] arburst,awburst,
 output wire arvalid,input wire arready,input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
 output wire awvalid,input wire awready,output wire [63:0] wdata,output wire [7:0] wstrb,output wire wlast,wvalid,input wire wready,
 input wire [1:0] bresp,input wire bvalid,output wire bready,
 output wire [23:0] tdata,output wire tvalid,input wire tready,output wire tuser,tlast,
 input wire rp_quiesce_req,rp_hold_game_reset,rp_reset_safe,output wire rp_core_idle,rp_video_idle,rp_reset_active,
 output wire [31:0] rp_core_id,rp_abi_id
);
 assign rp_core_id=32'h47424120; // "GBA "
 assign rp_abi_id=32'h47420004; // private experimental boundary revision 1
 v9_gba_mailbox_rm_fullgate_flash #(.TIMEOUT_CYCLES(TIMEOUT_CYCLES),.RP_SAFETY(1)) inner(.*);
endmodule
