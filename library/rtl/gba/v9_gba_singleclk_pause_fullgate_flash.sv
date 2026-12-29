`timescale 1ns/1ps
// Experimental pause candidate, not a static AXI/VDMA drain proof. All
// inputs, AXI and AXIS use the SAME external 100 MHz clock. gb_on=0 resets
// the core and is NOT AXI transaction drain; do not reset with AXI in flight.
module v9_gba_singleclk_pause_fullgate_flash(
 output wire [15:0] v9left,v9right,

 input wire clk,bridge_reset,gb_on,pause_req,cart_sram,flash_1m,force_sram,force_flash,
 input wire capture_request,commit_valid,commit_ready,frame_fault,output wire capture_busy,capture_fault,
 input wire [9:0] buttons,input wire [11:0] bios_addr,input wire [31:0] bios_data,input wire bios_wr,
 input wire [31:0] rom_base,rom_window,rom_bytes,data_base,data_window,
 output wire memory_idle,memory_fault,video_idle,video_fault,video_abort_req,sram_write,eeprom_write,flash_write,save_bus_req,save_bus_rnw,output wire [25:0] sram_word_addr,input wire video_abort_ack,output wire pause_held,quiesced,
 output wire [31:0] pc_debug,output wire debug_hblank,debug_vblank,debug_fifo_write,debug_fifo_b_write,output wire [31:0] debug_fifo_data,output wire [1:0] debug_sound_dma,output wire [3:0] debug_sound_fifo,
 output wire [31:0] araddr,awaddr,output wire [7:0] arlen,awlen,
 output wire [2:0] arsize,awsize,output wire [1:0] arburst,awburst,
 output wire arvalid,input wire arready,input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
 output wire awvalid,input wire awready,output wire [63:0] wdata,output wire [7:0] wstrb,output wire wlast,wvalid,input wire wready,
 input wire [1:0] bresp,input wire bvalid,output wire bready,
 output wire [23:0] tdata,output wire tvalid,input wire tready,output wire tuser,tlast
);
 wire rom_req,rom_done,data_req,data_rnw,data_done;
 wire [24:0] rom_addr;wire [25:0] data_addr;wire [31:0] rom_first,rom_second,data_wdata,data_rdata;
 assign sram_word_addr=data_addr;
 assign save_bus_req=data_req;assign save_bus_rnw=data_rnw;
 wire [32:0] rom_bytes_rounded={1'b0,rom_bytes}+33'd3;
 assign quiesced = pause_req && pause_held && memory_idle && video_idle && !memory_fault && !video_fault;
 wire [15:0] pixel_addr;wire [17:0] pixel_rgb;wire pixel_we;
 v9_gba_top_runtime_pause_flash core(.v9left(v9left),.v9right(v9right),.clk(clk),.gb_on(gb_on),.pause_req(pause_req),.cart_sram(cart_sram),.flash_1m(flash_1m),.force_sram(force_sram),.force_flash(force_flash),.pause_held(pause_held),.sram_write(sram_write),.eeprom_write(eeprom_write),.flash_write(flash_write),.debug_hblank(debug_hblank),.debug_vblank(debug_vblank),.debug_sound_dma(debug_sound_dma),.debug_sound_fifo(debug_sound_fifo),.debug_fifo_write(debug_fifo_write),.debug_fifo_b_write(debug_fifo_b_write),.debug_fifo_data(debug_fifo_data),.max_pak_addr(rom_bytes_rounded[26:2]),.buttons(buttons),.bios_addr(bios_addr),.bios_data(bios_data),.bios_wr(bios_wr),
  .rom_req(rom_req),.rom_addr(rom_addr),.rom_done(rom_done),.rom_first(rom_first),.rom_second(rom_second),
  .data_req(data_req),.data_rnw(data_rnw),.data_addr(data_addr),.data_wdata(data_wdata),.data_done(data_done),.data_rdata(data_rdata),
  .pixel_addr(pixel_addr),.pixel_rgb(pixel_rgb),.pixel_we(pixel_we),.pc_debug(pc_debug));
 gba_memory_axi memory(.clk(clk),.reset(bridge_reset),.quiesce(pause_req && pause_held),.rom_request(rom_req),.rom_word_addr(rom_addr),
  .rom_base(rom_base),.rom_window(rom_window),.rom_done(rom_done),.rom_first(rom_first),.rom_second(rom_second),
  .data_request(data_req),.data_rnw(data_rnw),.data_word_addr(data_addr),.data_din(data_wdata),.data_base(data_base),.data_window(data_window),
  .data_done(data_done),.data_dout(data_rdata),.idle(memory_idle),.fault(memory_fault),
  .araddr(araddr),.arlen(arlen),.arsize(arsize),.arburst(arburst),.arvalid(arvalid),.arready(arready),
  .rdata(rdata),.rresp(rresp),.rlast(rlast),.rvalid(rvalid),.rready(rready),
  .awaddr(awaddr),.awlen(awlen),.awsize(awsize),.awburst(awburst),.awvalid(awvalid),.awready(awready),
  .wdata(wdata),.wstrb(wstrb),.wlast(wlast),.wvalid(wvalid),.wready(wready),.bresp(bresp),.bvalid(bvalid),.bready(bready));
 wire capture_enable;
 gba_capture_one_frame capture_gate(.clk(clk),.reset(bridge_reset),.request(capture_request),.pixel_we(pixel_we),.pixel_addr(pixel_addr),.commit_valid(commit_valid),.commit_ready(commit_ready),.abort_req(video_abort_req),.abort_ack(video_abort_ack),.source_fault(video_fault),.monitor_fault(frame_fault),.capture_enable(capture_enable),.busy(capture_busy),.fault(capture_fault));
 gba_video_axis video(.clk(clk),.reset(bridge_reset),.enable(gb_on && capture_enable),.quiesce(pause_req),.pixel_we(pixel_we),.pixel_addr(pixel_addr),.pixel_rgb(pixel_rgb),
  .source_ready(),.idle(video_idle),.fault(video_fault),.abort_req(video_abort_req),.abort_ack(video_abort_ack),
  .tdata(tdata),.tvalid(tvalid),.tready(tready),.tuser(tuser),.tlast(tlast));
endmodule
