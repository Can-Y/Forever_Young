`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module v9_gba_top_runtime_pause_flash
  (output [15:0] v9left,
   output [15:0] v9right,
   input  clk,
   input  gb_on,
   input  pause_req,
   input  cart_sram,
   input  flash_1m,
   input  force_sram,
   input  force_flash,
   output pause_held,
   output sram_write,
   output eeprom_write,
   output flash_write,
   output debug_hblank,
   output debug_vblank,
   output debug_fifo_write,
   output debug_fifo_b_write,
   output [31:0] debug_fifo_data,
   output [1:0] debug_sound_dma,
   output [3:0] debug_sound_fifo,
   input  [24:0] max_pak_addr,
   input  [9:0] buttons,
   input  [11:0] bios_addr,
   input  [31:0] bios_data,
   input  bios_wr,
   output rom_req,
   output [24:0] rom_addr,
   input  rom_done,
   input  [31:0] rom_first,
   input  [31:0] rom_second,
   output data_req,
   output data_rnw,
   output [25:0] data_addr,
   output [31:0] data_wdata,
   input  data_done,
   input  [31:0] data_rdata,
   output [15:0] pixel_addr,
   output [17:0] pixel_rgb,
   output pixel_we,
   output [31:0] pc_debug);
  // The mailbox initializes synchronously. On the first edge its outputs
  // are not valid yet. The normal boot path uploads BIOS before enabling.
  reg command_valid;
  initial command_valid = 0;
  always @(posedge clk) command_valid <= 1;
  wire [15:0] paddr;
  wire esc_u_pause_held ;
  wire esc_u_debug_hblank ;
  wire esc_u_debug_vblank ;
  wire [1:0] esc_u_debug_sound_dma ;
  wire [3:0] esc_u_debug_sound_fifo ;
  wire esc_u_debug_fifo_write ;
  wire esc_u_debug_fifo_b_write ;
  wire [31:0] esc_u_debug_fifo_data ;
  wire [31:0] esc_u_cyclesmissing ;
  wire [31:0] esc_u_cyclesvsyncspeed ;
  wire [31:0] esc_u_rtc_timestampout ;
  wire [41:0] esc_u_rtc_savedtimeout ;
  wire esc_u_rtc_inuse ;
  wire esc_u_cheats_active ;
  wire esc_u_sdram_read_ena ;
  wire [24:0] esc_u_sdram_read_addr ;
  wire [31:0] esc_u_bus_out_din ;
  wire [25:0] esc_u_bus_out_adr ;
  wire esc_u_bus_out_rnw ;
  wire esc_u_bus_out_ena ;
  wire [63:0] esc_u_save_out_din ;
  wire [25:0] esc_u_save_out_adr ;
  wire esc_u_save_out_rnw ;
  wire esc_u_save_out_ena ;
  wire esc_u_save_out_active ;
  wire [7:0] esc_u_save_out_be ;
  wire esc_u_save_eeprom ;
  wire esc_u_save_sram ;
  wire esc_u_save_flash ;
  wire esc_u_load_done ;
  wire esc_u_rumble ;
  wire [31:0] esc_u_gba_busreaddata ;
  wire [7:0] esc_u_pixel_out_x ;
  wire [7:0] esc_u_pixel_out_y ;
  wire [15:0] esc_u_pixel_out_addr ;
  wire [17:0] esc_u_pixel_out_data ;
  wire esc_u_pixel_out_we ;
  wire [31:0] esc_u_largeimg_out_base ;
  wire [25:0] esc_u_largeimg_out_addr ;
  wire [63:0] esc_u_largeimg_out_data ;
  wire esc_u_largeimg_out_req ;
  wire [15:0] esc_u_sound_out_left ;
  wire [15:0] esc_u_sound_out_right ;
  wire [31:0] esc_u_debug_cpu_pc ;
  wire [31:0] esc_u_debug_cpu_mixed ;
  wire [31:0] esc_u_debug_irq ;
  wire [31:0] esc_u_debug_dma ;
  wire [31:0] esc_u_debug_mem ;
  localparam n33 = 1'b1;
  localparam n34 = 1'b0;
  localparam [15:0] n35 = 16'b0000000001100100;
  localparam [1:0] n36 = 2'b00;
  localparam n37 = 1'b0;
  localparam n38 = 1'b0;
  localparam n39 = 1'b0;
  localparam n40 = 1'b0;
  localparam n41 = 1'b0;
  localparam [1:0] n42 = 2'b00;
  localparam n43 = 1'b0;
  localparam [2:0] n44 = 3'b000;
  localparam n45 = 1'b0;
  localparam n46 = 1'b0;
  localparam n47 = 1'b0;
  localparam [2:0] n48 = 3'b000;
  localparam n49 = 1'b0;
  localparam n50 = 1'b0;
  localparam n51 = 1'b0;
  localparam [31:0] n52 = 32'b00000000000000000000000000000000;
  localparam n53 = 1'b0;
  localparam [31:0] n54 = 32'b00000000000000000000000000000000;
  localparam [31:0] n55 = 32'b00000000000000000000000000000000;
  localparam [41:0] n56 = 42'b000000000000000000000000000000000000000000;
  localparam n57 = 1'b0;
  localparam n58 = 1'b0;
  localparam n59 = 1'b0;
  localparam n60 = 1'b0;
  localparam [127:0] n61 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  localparam [63:0] n68 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  localparam n69 = 1'b0;
  wire n73;
  wire n74;
  wire n75;
  wire n76;
  wire n77;
  wire n78;
  wire n79;
  wire n80;
  wire n81;
  wire n82;
  localparam [7:0] n83 = 8'b00000000;
  localparam [7:0] n84 = 8'b00000000;
  localparam [27:0] n85 = 28'b0000000000000000000000000000;
  localparam n86 = 1'b0;
  localparam [1:0] n87 = 2'b00;
  localparam [31:0] n88 = 32'b00000000000000000000000000000000;
  localparam n89 = 1'b0;
  localparam n93 = 1'b0;
  localparam n94 = 1'b0;
  localparam n95 = 1'b1;
  assign v9left = esc_u_sound_out_left ; //(module output)
  assign v9right = esc_u_sound_out_right ; //(module output)
  assign pause_held = esc_u_pause_held ; //(module output)
  assign sram_write = esc_u_save_sram ; //(module output)
  assign eeprom_write = esc_u_save_eeprom ; //(module output)
  assign flash_write = esc_u_save_flash ; //(module output)
  assign debug_hblank = esc_u_debug_hblank ; //(module output)
  assign debug_vblank = esc_u_debug_vblank ; //(module output)
  assign debug_fifo_write = esc_u_debug_fifo_write ; //(module output)
  assign debug_fifo_b_write = esc_u_debug_fifo_b_write ; //(module output)
  assign debug_fifo_data = esc_u_debug_fifo_data ; //(module output)
  assign debug_sound_dma = esc_u_debug_sound_dma ; //(module output)
  assign debug_sound_fifo = esc_u_debug_sound_fifo ; //(module output)
  assign rom_req = esc_u_sdram_read_ena ; //(module output)
  assign rom_addr = esc_u_sdram_read_addr ; //(module output)
  assign data_req = esc_u_bus_out_ena ; //(module output)
  assign data_rnw = esc_u_bus_out_rnw ; //(module output)
  assign data_addr = esc_u_bus_out_adr ; //(module output)
  assign data_wdata = esc_u_bus_out_din ; //(module output)
  assign pixel_addr = paddr; //(module output)
  assign pixel_rgb = esc_u_pixel_out_data ; //(module output)
  assign pixel_we = esc_u_pixel_out_we ; //(module output)
  assign pc_debug = esc_u_debug_cpu_pc ; //(module output)
  assign paddr = esc_u_pixel_out_addr;
  gba_top_flash_candidate_Barch_0_0_65536_196608_0_0_df9e7e9f6dc5365fbccfc282fe99c2f758d7dd4a u (
    .clk100(clk),
    .pause_req(pause_req & command_valid),
    .gba_on(gb_on & command_valid),
    .gba_lockspeed(1'b1),
    .gba_cputurbo(1'b0),
    .gba_flash_1m(flash_1m),
    .cycleprecalc(16'b0000000001100100),
    .underclock(2'b00),
    .maxpakaddr(max_pak_addr),
    .sramflashenable(cart_sram),
    .forcesram(force_sram),
    .forceflash(force_flash),
    .memory_remap(1'b0),
    .matrix_mapper(1'b0),
    .increasessheadercount(1'b0),
    .save_state(1'b0),
    .load_state(1'b0),
    .interframe_blend(2'b00),
    .maxpixels(1'b0),
    .shade_mode(3'b000),
    .hdmode2x_bg(1'b0),
    .hdmode2x_obj(1'b0),
    .specialmodule(1'b0),
    .solar_in(3'b000),
    .tilt(1'b0),
    .rewind_on(1'b0),
    .rewind_active(1'b0),
    .savestate_number(32'b00000000000000000000000000000000),
    .rtc_timestampnew(1'b0),
    .rtc_timestampin(32'b00000000000000000000000000000000),
    .rtc_timestampsaved(32'b00000000000000000000000000000000),
    .rtc_savedtimein(42'b000000000000000000000000000000000000000000),
    .rtc_saveloaded(1'b0),
    .cheat_clear(1'b0),
    .cheats_enabled(1'b0),
    .cheat_on(1'b0),
    .cheat_in(128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000),
    .sdram_read_done(rom_done),
    .sdram_read_data(rom_first),
    .sdram_second_dword(rom_second),
    .bus_out_dout(data_rdata),
    .bus_out_done(data_done),
    .save_out_dout(64'b0000000000000000000000000000000000000000000000000000000000000000),
    .save_out_done(1'b0),
    .bios_wraddr(bios_addr),
    .bios_wrdata(bios_data),
    .bios_wr(bios_wr),
    .keya(n73),
    .keyb(n74),
    .keyselect(n75),
    .keystart(n76),
    .keyright(n77),
    .keyleft(n78),
    .keyup(n79),
    .keydown(n80),
    .keyr(n81),
    .keyl(n82),
    .analogtiltx(8'b00000000),
    .analogtilty(8'b00000000),
    .gba_busaddr(28'b0000000000000000000000000000),
    .gba_busrnw(1'b0),
    .gba_busacc(2'b00),
    .gba_buswritedata(32'b00000000000000000000000000000000),
    .gba_bus_written(1'b0),
    .largeimg_out_done(1'b0),
    .largeimg_newframe(1'b0),
    .largeimg_singlebuf(1'b1),
    .pause_held(esc_u_pause_held ),
    .debug_hblank(esc_u_debug_hblank ),
    .debug_vblank(esc_u_debug_vblank ),
    .debug_sound_dma(esc_u_debug_sound_dma ),
    .debug_sound_fifo(esc_u_debug_sound_fifo ),
    .debug_fifo_write(esc_u_debug_fifo_write ),
    .debug_fifo_b_write(esc_u_debug_fifo_b_write ),
    .debug_fifo_data(esc_u_debug_fifo_data ),
    .cyclesmissing(),
    .cyclesvsyncspeed(),
    .rtc_timestampout(),
    .rtc_savedtimeout(),
    .rtc_inuse(),
    .cheats_active(),
    .sdram_read_ena(esc_u_sdram_read_ena ),
    .sdram_read_addr(esc_u_sdram_read_addr ),
    .bus_out_din(esc_u_bus_out_din ),
    .bus_out_adr(esc_u_bus_out_adr ),
    .bus_out_rnw(esc_u_bus_out_rnw ),
    .bus_out_ena(esc_u_bus_out_ena ),
    .save_out_din(),
    .save_out_adr(),
    .save_out_rnw(),
    .save_out_ena(),
    .save_out_active(),
    .save_out_be(),
    .save_eeprom(esc_u_save_eeprom ),
    .save_sram(esc_u_save_sram ),
    .save_flash(esc_u_save_flash ),
    .load_done(),
    .rumble(),
    .gba_busreaddata(),
    .pixel_out_x(),
    .pixel_out_y(),
    .pixel_out_addr(esc_u_pixel_out_addr ),
    .pixel_out_data(esc_u_pixel_out_data ),
    .pixel_out_we(esc_u_pixel_out_we ),
    .largeimg_out_base(),
    .largeimg_out_addr(),
    .largeimg_out_data(),
    .largeimg_out_req(),
    .sound_out_left(esc_u_sound_out_left ),
    .sound_out_right(esc_u_sound_out_right ),
    .debug_cpu_pc(esc_u_debug_cpu_pc ),
    .debug_cpu_mixed(),
    .debug_irq(),
    .debug_dma(),
    .debug_mem());
  assign n73 = buttons[0]; // extract
  assign n74 = buttons[1]; // extract
  assign n75 = buttons[2]; // extract
  assign n76 = buttons[3]; // extract
  assign n77 = buttons[7]; // extract
  assign n78 = buttons[6]; // extract
  assign n79 = buttons[4]; // extract
  assign n80 = buttons[5]; // extract
  assign n81 = buttons[8]; // extract
  assign n82 = buttons[9]; // extract
endmodule
