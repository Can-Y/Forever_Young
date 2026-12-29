`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_gpu_Barch_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e
  (input  clk100,
   input  gb_on,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  lockspeed,
   input  [1:0] interframe_blend,
   input  maxpixels,
   input  [2:0] shade_mode,
   input  hdmode2x_bg,
   input  hdmode2x_obj,
   output bitmapdrawmode,
   output [7:0] pixel_out_x,
   output [8:0] pixel_out_2x,
   output [7:0] pixel_out_y,
   output [15:0] pixel_out_addr,
   output [17:0] pixel_out_data,
   output pixel_out_we,
   output [8:0] pixel2_out_x,
   output [17:0] pixel2_out_data,
   output pixel2_out_we,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   output irp_hblank,
   output irp_vblank,
   output irp_lcdstat,
   output hblank_trigger,
   output vblank_trigger,
   output videodma_start,
   output videodma_stop,
   input  [13:0] vram_lo_addr,
   input  [31:0] vram_lo_datain,
   output [31:0] vram_lo_dataout,
   input  vram_lo_we,
   input  [3:0] vram_lo_be,
   input  [12:0] vram_hi_addr,
   input  [31:0] vram_hi_datain,
   output [31:0] vram_hi_dataout,
   input  vram_hi_we,
   input  [3:0] vram_hi_be,
   output vram_blocked,
   input  [7:0] oamram_proc_addr,
   input  [31:0] oamram_proc_datain,
   output [31:0] oamram_proc_dataout,
   input  [3:0] oamram_proc_we,
   input  [7:0] palette_bg_addr,
   input  [31:0] palette_bg_datain,
   output [31:0] palette_bg_dataout,
   input  [3:0] palette_bg_we,
   input  [7:0] palette_oam_addr,
   input  [31:0] palette_oam_datain,
   output [31:0] palette_oam_dataout,
   input  [3:0] palette_oam_we,
   output [31:0] dispstat_debug);
  wire [101:0] esc_n8386_o ;
  wire [31:0] n8387;
  wire [31:0] n8388;
  wire [27:0] n8389;
  wire n8390;
  wire n8391;
  wire n8392;
  wire [1:0] n8393;
  wire [3:0] n8394;
  wire n8395;
  wire [101:0] esc_n8397_o ;
  wire [31:0] n8398;
  wire [31:0] n8399;
  wire [27:0] n8400;
  wire n8401;
  wire n8402;
  wire n8403;
  wire [1:0] n8404;
  wire [3:0] n8405;
  wire n8406;
  wire drawline;
  wire line_trigger;
  wire refpoint_update;
  wire newline_invsync;
  wire [7:0] linecounter_drawer;
  wire [8:0] pixelpos;
  wire [7:0] pixel_x;
  wire [8:0] pixel_2x;
  wire [7:0] pixel_y;
  wire [15:0] pixel_addr;
  wire [14:0] pixel_data;
  wire pixel_we;
  wire [8:0] pixel2_2x;
  wire [14:0] pixel2_data;
  wire pixel2_we;
  wire vram_block_mode;
  wire esc_igba_gpu_timing_irp_hblank ;
  wire esc_igba_gpu_timing_irp_vblank ;
  wire esc_igba_gpu_timing_irp_lcdstat ;
  wire esc_igba_gpu_timing_vram_blocked ;
  wire esc_igba_gpu_timing_videodma_start ;
  wire esc_igba_gpu_timing_videodma_stop ;
  wire esc_igba_gpu_timing_hblank_trigger ;
  wire esc_igba_gpu_timing_vblank_trigger ;
  wire [31:0] esc_igba_gpu_timing_dispstat_debug ;
  wire [101:0] n8435;
  wire [101:0] n8437;
  wire esc_igba_gpu_drawer_bitmapdrawmode ;
  wire esc_igba_gpu_drawer_pixel_out_we ;
  wire esc_igba_gpu_drawer_pixel2_out_we ;
  wire [31:0] esc_igba_gpu_drawer_vram_lo_dataout ;
  wire [31:0] esc_igba_gpu_drawer_vram_hi_dataout ;
  wire [31:0] esc_igba_gpu_drawer_oamram_proc_dataout ;
  wire [31:0] esc_igba_gpu_drawer_palette_bg_dataout ;
  wire [31:0] esc_igba_gpu_drawer_palette_oam_dataout ;
  wire [101:0] n8454;
  wire [7:0] esc_igba_gpu_colorshade_pixel_out_x ;
  wire [8:0] esc_igba_gpu_colorshade_pixel_out_2x ;
  wire [7:0] esc_igba_gpu_colorshade_pixel_out_y ;
  wire [15:0] esc_igba_gpu_colorshade_pixel_out_addr ;
  wire [17:0] esc_igba_gpu_colorshade_pixel_out_data ;
  wire esc_igba_gpu_colorshade_pixel_out_we ;
  wire [7:0] esc_igba_gpu_colorshade2_pixel_out_x ;
  wire [8:0] esc_igba_gpu_colorshade2_pixel_out_2x ;
  wire [7:0] esc_igba_gpu_colorshade2_pixel_out_y ;
  wire [15:0] esc_igba_gpu_colorshade2_pixel_out_addr ;
  wire [17:0] esc_igba_gpu_colorshade2_pixel_out_data ;
  wire esc_igba_gpu_colorshade2_pixel_out_we ;
  localparam [7:0] n8478 = 8'b00000000;
  localparam [7:0] n8479 = 8'b00000000;
  localparam [15:0] n8480 = 16'b0000000000000000;
  wire [101:0] n8484;
  assign bitmapdrawmode = esc_igba_gpu_drawer_bitmapdrawmode ; //(module output)
  assign pixel_out_x = esc_igba_gpu_colorshade_pixel_out_x ; //(module output)
  assign pixel_out_2x = esc_igba_gpu_colorshade_pixel_out_2x ; //(module output)
  assign pixel_out_y = esc_igba_gpu_colorshade_pixel_out_y ; //(module output)
  assign pixel_out_addr = esc_igba_gpu_colorshade_pixel_out_addr ; //(module output)
  assign pixel_out_data = esc_igba_gpu_colorshade_pixel_out_data ; //(module output)
  assign pixel_out_we = esc_igba_gpu_colorshade_pixel_out_we ; //(module output)
  assign pixel2_out_x = esc_igba_gpu_colorshade2_pixel_out_2x ; //(module output)
  assign pixel2_out_data = esc_igba_gpu_colorshade2_pixel_out_data ; //(module output)
  assign pixel2_out_we = esc_igba_gpu_colorshade2_pixel_out_we ; //(module output)
  assign irp_hblank = esc_igba_gpu_timing_irp_hblank ; //(module output)
  assign irp_vblank = esc_igba_gpu_timing_irp_vblank ; //(module output)
  assign irp_lcdstat = esc_igba_gpu_timing_irp_lcdstat ; //(module output)
  assign hblank_trigger = esc_igba_gpu_timing_hblank_trigger ; //(module output)
  assign vblank_trigger = esc_igba_gpu_timing_vblank_trigger ; //(module output)
  assign videodma_start = esc_igba_gpu_timing_videodma_start ; //(module output)
  assign videodma_stop = esc_igba_gpu_timing_videodma_stop ; //(module output)
  assign vram_lo_dataout = esc_igba_gpu_drawer_vram_lo_dataout ; //(module output)
  assign vram_hi_dataout = esc_igba_gpu_drawer_vram_hi_dataout ; //(module output)
  assign vram_blocked = esc_igba_gpu_timing_vram_blocked ; //(module output)
  assign oamram_proc_dataout = esc_igba_gpu_drawer_oamram_proc_dataout ; //(module output)
  assign palette_bg_dataout = esc_igba_gpu_drawer_palette_bg_dataout ; //(module output)
  assign palette_oam_dataout = esc_igba_gpu_drawer_palette_oam_dataout ; //(module output)
  assign dispstat_debug = esc_igba_gpu_timing_dispstat_debug ; //(module output)
  assign tx_savestate_bus = n8435; // (inout - port)
  assign esc_n8386_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n8484; // (inout - port)
  assign esc_n8397_o  = rx_gb_bus; // (inout - read)
  assign pixel_we = esc_igba_gpu_drawer_pixel_out_we;
  assign pixel2_we = esc_igba_gpu_drawer_pixel2_out_we;
  gba_gpu_timing_Barch_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e igba_gpu_timing (
    .clk100(clk100),
    .gb_on(gb_on),
    .reset(reset),
    .lockspeed(lockspeed),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .vram_block_mode(vram_block_mode),
    .rx_savestate_bus(rx_savestate_bus), .tx_savestate_bus(n8435),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8437),
    .irp_hblank(esc_igba_gpu_timing_irp_hblank ),
    .irp_vblank(esc_igba_gpu_timing_irp_vblank ),
    .irp_lcdstat(esc_igba_gpu_timing_irp_lcdstat ),
    .vram_blocked(esc_igba_gpu_timing_vram_blocked ),
    .videodma_start(esc_igba_gpu_timing_videodma_start ),
    .videodma_stop(esc_igba_gpu_timing_videodma_stop ),
    .line_trigger(line_trigger),
    .hblank_trigger(esc_igba_gpu_timing_hblank_trigger ),
    .vblank_trigger(esc_igba_gpu_timing_vblank_trigger ),
    .drawline(drawline),
    .refpoint_update(refpoint_update),
    .newline_invsync(newline_invsync),
    .linecounter_drawer(linecounter_drawer),
    .pixelpos(pixelpos),
    .dispstat_debug(esc_igba_gpu_timing_dispstat_debug ));
  gba_gpu_drawer_Barch_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e igba_gpu_drawer (
    .clk100(clk100),
    .lockspeed(lockspeed),
    .interframe_blend(interframe_blend),
    .maxpixels(maxpixels),
    .hdmode2x_bg(hdmode2x_bg),
    .hdmode2x_obj(hdmode2x_obj),
    .linecounter(linecounter_drawer),
    .pixelpos(pixelpos),
    .drawline(drawline),
    .refpoint_update(refpoint_update),
    .hblank_trigger(esc_igba_gpu_timing_hblank_trigger ),
    .vblank_trigger(esc_igba_gpu_timing_vblank_trigger ),
    .line_trigger(line_trigger),
    .newline_invsync(newline_invsync),
    .vram_lo_addr(vram_lo_addr),
    .vram_lo_datain(vram_lo_datain),
    .vram_lo_we(vram_lo_we),
    .vram_lo_be(vram_lo_be),
    .vram_hi_addr(vram_hi_addr),
    .vram_hi_datain(vram_hi_datain),
    .vram_hi_we(vram_hi_we),
    .vram_hi_be(vram_hi_be),
    .oamram_proc_addr(oamram_proc_addr),
    .oamram_proc_datain(oamram_proc_datain),
    .oamram_proc_we(oamram_proc_we),
    .palette_bg_addr(palette_bg_addr),
    .palette_bg_datain(palette_bg_datain),
    .palette_bg_we(palette_bg_we),
    .palette_oam_addr(palette_oam_addr),
    .palette_oam_datain(palette_oam_datain),
    .palette_oam_we(palette_oam_we),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8454),
    .bitmapdrawmode(esc_igba_gpu_drawer_bitmapdrawmode ),
    .vram_block_mode(vram_block_mode),
    .pixel_out_x(pixel_x),
    .pixel_out_2x(pixel_2x),
    .pixel_out_y(pixel_y),
    .pixel_out_addr(pixel_addr),
    .pixel_out_data(pixel_data),
    .pixel_out_we(esc_igba_gpu_drawer_pixel_out_we ),
    .pixel2_out_x(pixel2_2x),
    .pixel2_out_data(pixel2_data),
    .pixel2_out_we(esc_igba_gpu_drawer_pixel2_out_we ),
    .vram_lo_dataout(esc_igba_gpu_drawer_vram_lo_dataout ),
    .vram_hi_dataout(esc_igba_gpu_drawer_vram_hi_dataout ),
    .oamram_proc_dataout(esc_igba_gpu_drawer_oamram_proc_dataout ),
    .palette_bg_dataout(esc_igba_gpu_drawer_palette_bg_dataout ),
    .palette_oam_dataout(esc_igba_gpu_drawer_palette_oam_dataout ));
  gba_gpu_colorshade_Barch igba_gpu_colorshade (
    .clk100(clk100),
    .shade_mode(shade_mode),
    .pixel_in_x(pixel_x),
    .pixel_in_2x(pixel_2x),
    .pixel_in_y(pixel_y),
    .pixel_in_addr(pixel_addr),
    .pixel_in_data(pixel_data),
    .pixel_in_we(pixel_we),
    .pixel_out_x(esc_igba_gpu_colorshade_pixel_out_x ),
    .pixel_out_2x(esc_igba_gpu_colorshade_pixel_out_2x ),
    .pixel_out_y(esc_igba_gpu_colorshade_pixel_out_y ),
    .pixel_out_addr(esc_igba_gpu_colorshade_pixel_out_addr ),
    .pixel_out_data(esc_igba_gpu_colorshade_pixel_out_data ),
    .pixel_out_we(esc_igba_gpu_colorshade_pixel_out_we ));
  gba_gpu_colorshade_Barch igba_gpu_colorshade2 (
    .clk100(clk100),
    .shade_mode(shade_mode),
    .pixel_in_x(8'b00000000),
    .pixel_in_2x(pixel2_2x),
    .pixel_in_y(8'b00000000),
    .pixel_in_addr(16'b0000000000000000),
    .pixel_in_data(pixel2_data),
    .pixel_in_we(pixel2_we),
    .pixel_out_x(),
    .pixel_out_2x(esc_igba_gpu_colorshade2_pixel_out_2x ),
    .pixel_out_y(),
    .pixel_out_addr(),
    .pixel_out_data(esc_igba_gpu_colorshade2_pixel_out_data ),
    .pixel_out_we(esc_igba_gpu_colorshade2_pixel_out_we ));
  assign n8484 = n8437 | n8454;
endmodule
