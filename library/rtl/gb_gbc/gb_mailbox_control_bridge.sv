`timescale 1ns/1ps
// Experimental single-outstanding PS-to-GB command bridge. Both resets must
// be jointly asserted only after all memory and video traffic has drained.
// Bundled-data paths require implementation constraints and CDC review.
module gb_mailbox_control_bridge #(parameter MAIL_TIMEOUT=20000000,CORE_TIMEOUT=2000000)(
 input wire ps_clk,ps_reset,core_clk,core_sys_reset,
 input wire cmd_valid,output wire cmd_ready,input wire [7:0] cmd_opcode,
 input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output wire rsp_valid,input wire rsp_ready,output wire [15:0] rsp_seq,
 output wire [7:0] rsp_code,output wire [31:0] rsp_data,
 output wire timeout,busy,mail_fault,mail_dst_up,
 output wire core_reset,quiesce,download,boot_wr,cart_wr,
 output wire [24:0] download_addr,output wire [15:0] download_data,
 input wire cart_commit,cart_wait,cart_ready,core_idle,video_drained,capture_ready,
 output wire core_fault,output wire rom_cfg_valid,output wire [24:0] rom_cfg_size,
 input wire rom_cfg_ready,rom_cfg_ok
);
 wire dv,dr,rv,rr;wire [15:0] dseq;reg [15:0] result_seq;
 wire [7:0] dop,rc;wire [31:0] da,dd;wire [3:0] ds;
 wire invalid=(|da[31:25]) || (|dd[31:16]) || ds!=4'hf;
 always @(posedge core_clk)if(core_sys_reset)result_seq<=0;else if(dv&&dr)result_seq<=dseq;
 dfx_async_mailbox #(.TIMEOUT_CYCLES(MAIL_TIMEOUT)) mailbox(
 .s_clk(ps_clk),.s_reset(ps_reset),.s_cmd_valid(cmd_valid),.s_cmd_ready(cmd_ready),
 .s_cmd_opcode(cmd_opcode),.s_cmd_addr(cmd_addr),.s_cmd_data(cmd_data),.s_cmd_strb(cmd_strb),
 .s_rsp_valid(rsp_valid),.s_rsp_ready(rsp_ready),.s_rsp_seq(rsp_seq),.s_rsp_code(rsp_code),.s_rsp_data(rsp_data),
 .s_timeout(timeout),.s_timeout_clear(1'b0),.s_busy(busy),.s_fault(mail_fault),.s_dst_up(mail_dst_up),
 .d_clk(core_clk),.d_reset(core_sys_reset),.d_cmd_valid(dv),.d_cmd_ready(dr),
 .d_cmd_seq(dseq),.d_cmd_opcode(dop),.d_cmd_addr(da),.d_cmd_data(dd),.d_cmd_strb(ds),
 .d_rsp_valid(rv),.d_rsp_ready(rr),.d_rsp_seq(result_seq),.d_rsp_code(rc),.d_rsp_data(32'b0));
 gb_loader_control #(.TIMEOUT(CORE_TIMEOUT)) control(
 .clk(core_clk),.reset(core_sys_reset),.cmd_valid(dv),.cmd_ready(dr),
 .cmd_op(invalid ? 8'hff : dop),.cmd_addr(da[24:0]),.cmd_data(dd[15:0]),
 .rsp_valid(rv),.rsp_ready(rr),.rsp_code(rc),.core_reset(core_reset),.quiesce(quiesce),
 .download(download),.boot_wr(boot_wr),.cart_wr(cart_wr),.download_addr(download_addr),.download_data(download_data),
 .cart_commit(cart_commit),.cart_wait(cart_wait),.cart_ready(cart_ready),.core_idle(core_idle),
 .video_drained(video_drained),.capture_ready(capture_ready),.fault(core_fault),
 .rom_cfg_valid(rom_cfg_valid),.rom_cfg_size(rom_cfg_size),.rom_cfg_ready(rom_cfg_ready),.rom_cfg_ok(rom_cfg_ok));
endmodule
