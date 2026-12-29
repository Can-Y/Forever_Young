`timescale 1ns/1ps
// Experimental integration, NOT a frozen RP ABI or a validated bitstream.
// ctrl_reset and axi_reset must be coordinated only after all traffic drains.
// axi_clk must be the very same externally provided 100 MHz core clock.
module v9_gba_mailbox_rm_fullgate_flash #(parameter integer TIMEOUT_CYCLES=100000, parameter integer RP_SAFETY=0)(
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
 input wire rp_quiesce_req,rp_hold_game_reset,rp_reset_safe,output wire rp_core_idle,rp_video_idle,rp_reset_active
);
 wire dcmd_valid,dcmd_ready,drsp_valid,drsp_ready;wire [15:0] dcmd_seq,drsp_seq;
 wire [7:0] dcmd_opcode,drsp_code;wire [31:0] dcmd_addr,dcmd_data,drsp_data;wire [3:0] dcmd_strb;
 wire gb_on,pause_req,pause_held,memory_idle,video_idle,bios_wr,cart_sram,sram_dirty,sram_write;wire [9:0] buttons;
 wire [11:0] bios_addr;wire [31:0] bios_data,rom_base,rom_window,rom_bytes,data_base,data_window;
 wire [25:0] sram_word_addr;
 wire eeprom_write,flash_write,save_bus_req,save_bus_rnw,flash_1m;wire [1:0] save_kind;
 dfx_async_mailbox #(.TIMEOUT_CYCLES(TIMEOUT_CYCLES)) mailbox(
  .s_clk(ctrl_clk),.s_reset(ctrl_reset),.s_cmd_valid(cmd_valid),.s_cmd_ready(cmd_ready),.s_cmd_opcode(cmd_opcode),.s_cmd_addr(cmd_addr),.s_cmd_data(cmd_data),.s_cmd_strb(cmd_strb),
  .s_rsp_valid(rsp_valid),.s_rsp_ready(rsp_ready),.s_rsp_seq(rsp_seq),.s_rsp_code(rsp_code),.s_rsp_data(rsp_data),.s_timeout(cmd_timeout),.s_timeout_clear(timeout_clear),.s_busy(cmd_busy),.s_fault(cmd_fault),
  .d_clk(axi_clk),.d_reset(axi_reset),.d_cmd_valid(dcmd_valid),.d_cmd_ready(dcmd_ready),.d_cmd_seq(dcmd_seq),.d_cmd_opcode(dcmd_opcode),.d_cmd_addr(dcmd_addr),.d_cmd_data(dcmd_data),.d_cmd_strb(dcmd_strb),
  .d_rsp_valid(drsp_valid),.d_rsp_ready(drsp_ready),.d_rsp_seq(drsp_seq),.d_rsp_code(drsp_code),.d_rsp_data(drsp_data));
 gba_mailbox_control_flash control(.clk(axi_clk),.reset(axi_reset),.cmd_valid(dcmd_valid),.cmd_ready(dcmd_ready),.cmd_seq(dcmd_seq),.cmd_opcode(dcmd_opcode),.cmd_addr(dcmd_addr),.cmd_data(dcmd_data),.cmd_strb(dcmd_strb),
  .rsp_valid(drsp_valid),.rsp_ready(drsp_ready),.rsp_seq(drsp_seq),.rsp_code(drsp_code),.rsp_data(drsp_data),.gb_on(gb_on),.pause_req(pause_req),.buttons(buttons),.cart_sram(cart_sram),.sram_dirty(sram_dirty),.sram_write(sram_write),.eeprom_write(eeprom_write),.flash_write(flash_write),.bus_req(save_bus_req),.bus_rnw(save_bus_rnw),.sram_word_addr(sram_word_addr),.save_kind(save_kind),.flash_1m(flash_1m),
  .rom_base(rom_base),.rom_window(rom_window),.rom_bytes(rom_bytes),.data_base(data_base),.data_window(data_window),.bios_addr(bios_addr),.bios_data(bios_data),.bios_wr(bios_wr),
  .quiesced(local_quiesced),.memory_fault(memory_fault),.video_fault(video_fault));
 wire core_on_s,core_pause_s;
 generate if(RP_SAFETY) begin: safety
  gba_rp_safety guard(.clk(axi_clk),.reset(axi_reset),.quiesce_req(rp_quiesce_req),.hold_game_reset(rp_hold_game_reset),
   .command_on(gb_on),.command_pause(pause_req),.pause_held(pause_held),.memory_idle(memory_idle),.video_idle(video_idle),.fault(memory_fault || video_fault),.reset_safe(rp_reset_safe),
   .core_on(core_on_s),.pause(core_pause_s),.core_idle(rp_core_idle),.reset_active(rp_reset_active));
 end else begin: legacy
  assign core_on_s=gb_on;assign core_pause_s=pause_req;
  assign rp_core_idle=local_quiesced;assign rp_reset_active=1'b0;
 end endgenerate
 assign rp_video_idle=video_idle;
 v9_gba_singleclk_pause_fullgate_flash core(.v9left(v9left),.v9right(v9right),.capture_request(capture_request),.commit_valid(commit_valid),.commit_ready(commit_ready),.frame_fault(frame_fault),.capture_busy(capture_busy),.capture_fault(capture_fault),.clk(axi_clk),.bridge_reset(axi_reset),.gb_on(core_on_s),.pause_req(core_pause_s),.cart_sram(cart_sram),.flash_1m(flash_1m),.force_sram(save_kind==2'd1),.force_flash(save_kind==2'd3),.sram_write(sram_write),.eeprom_write(eeprom_write),.flash_write(flash_write),.save_bus_req(save_bus_req),.save_bus_rnw(save_bus_rnw),.sram_word_addr(sram_word_addr),.pause_held(pause_held),.quiesced(local_quiesced),
  .buttons(buttons),.bios_addr(bios_addr),.bios_data(bios_data),.bios_wr(bios_wr),.rom_base(rom_base),.rom_window(rom_window),.rom_bytes(rom_bytes),.data_base(data_base),.data_window(data_window),
  .memory_idle(memory_idle),.memory_fault(memory_fault),.video_idle(video_idle),.video_fault(video_fault),.video_abort_req(video_abort_req),.video_abort_ack(video_abort_ack),
  .pc_debug(),.debug_hblank(),.debug_vblank(),.debug_sound_dma(),.debug_sound_fifo(),.debug_fifo_write(),.debug_fifo_b_write(),.debug_fifo_data(),
  .araddr(araddr),.arlen(arlen),.arsize(arsize),.arburst(arburst),.arvalid(arvalid),.arready(arready),.rdata(rdata),.rresp(rresp),.rlast(rlast),.rvalid(rvalid),.rready(rready),
  .awaddr(awaddr),.awlen(awlen),.awsize(awsize),.awburst(awburst),.awvalid(awvalid),.awready(awready),.wdata(wdata),.wstrb(wstrb),.wlast(wlast),.wvalid(wvalid),.wready(wready),.bresp(bresp),.bvalid(bvalid),.bready(bready),
  .tdata(tdata),.tvalid(tvalid),.tready(tready),.tuser(tuser),.tlast(tlast));
endmodule
