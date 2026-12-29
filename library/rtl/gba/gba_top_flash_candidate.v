`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_top_flash_candidate_Barch_0_0_65536_196608_0_0_df9e7e9f6dc5365fbccfc282fe99c2f758d7dd4a
  (input  clk100,
   input  pause_req,
   output pause_held,
   output debug_hblank,
   output debug_vblank,
   output [1:0] debug_sound_dma,
   output [3:0] debug_sound_fifo,
   output debug_fifo_write,
   output debug_fifo_b_write,
   output [31:0] debug_fifo_data,
   input  gba_on,
   input  gba_lockspeed,
   input  gba_cputurbo,
   input  gba_flash_1m,
   input  [15:0] cycleprecalc,
   input  [1:0] underclock,
   input  [24:0] maxpakaddr,
   output [31:0] cyclesmissing,
   output [31:0] cyclesvsyncspeed,
   input  sramflashenable,
   input  forcesram,
   input  forceflash,
   input  memory_remap,
   input  matrix_mapper,
   input  increasessheadercount,
   input  save_state,
   input  load_state,
   input  [1:0] interframe_blend,
   input  maxpixels,
   input  [2:0] shade_mode,
   input  hdmode2x_bg,
   input  hdmode2x_obj,
   input  specialmodule,
   input  [2:0] solar_in,
   input  tilt,
   input  rewind_on,
   input  rewind_active,
   input  [31:0] savestate_number,
   input  rtc_timestampnew,
   input  [31:0] rtc_timestampin,
   input  [31:0] rtc_timestampsaved,
   input  [41:0] rtc_savedtimein,
   input  rtc_saveloaded,
   output [31:0] rtc_timestampout,
   output [41:0] rtc_savedtimeout,
   output rtc_inuse,
   input  cheat_clear,
   input  cheats_enabled,
   input  cheat_on,
   input  [127:0] cheat_in,
   output cheats_active,
   output sdram_read_ena,
   input  sdram_read_done,
   output [24:0] sdram_read_addr,
   input  [31:0] sdram_read_data,
   input  [31:0] sdram_second_dword,
   output [31:0] bus_out_din,
   input  [31:0] bus_out_dout,
   output [25:0] bus_out_adr,
   output bus_out_rnw,
   output bus_out_ena,
   input  bus_out_done,
   output [63:0] save_out_din,
   input  [63:0] save_out_dout,
   output [25:0] save_out_adr,
   output save_out_rnw,
   output save_out_ena,
   output save_out_active,
   output [7:0] save_out_be,
   input  save_out_done,
   input  [11:0] bios_wraddr,
   input  [31:0] bios_wrdata,
   input  bios_wr,
   output save_eeprom,
   output save_sram,
   output save_flash,
   output load_done,
   input  keya,
   input  keyb,
   input  keyselect,
   input  keystart,
   input  keyright,
   input  keyleft,
   input  keyup,
   input  keydown,
   input  keyr,
   input  keyl,
   input  [7:0] analogtiltx,
   input  [7:0] analogtilty,
   output rumble,
   input  [27:0] gba_busaddr,
   input  gba_busrnw,
   input  [1:0] gba_busacc,
   input  [31:0] gba_buswritedata,
   output [31:0] gba_busreaddata,
   input  gba_bus_written,
   output [7:0] pixel_out_x,
   output [7:0] pixel_out_y,
   output [15:0] pixel_out_addr,
   output [17:0] pixel_out_data,
   output pixel_out_we,
   output [31:0] largeimg_out_base,
   output [25:0] largeimg_out_addr,
   output [63:0] largeimg_out_data,
   output largeimg_out_req,
   input  largeimg_out_done,
   input  largeimg_newframe,
   input  largeimg_singlebuf,
   output [15:0] sound_out_left,
   output [15:0] sound_out_right,
   output [31:0] debug_cpu_pc,
   output [31:0] debug_cpu_mixed,
   output [31:0] debug_irq,
   output [31:0] debug_dma,
   output [31:0] debug_mem);
  wire debug_bus_active;
  wire [27:0] debug_bus_adr;
  wire debug_bus_rnw;
  wire debug_bus_ena;
  wire [1:0] debug_bus_acc;
  wire [31:0] debug_bus_dout;
  wire [27:0] save_busaddr;
  wire save_busrnw;
  wire [1:0] save_busacc;
  wire [31:0] save_buswritedata;
  wire save_bus_ena;
  wire reset;
  wire [10:0] ax_cache_init_count;
  wire loading_savestate;
  wire sleep_savestate;
  wire cpu_jump;
  wire savestate_savestate;
  wire savestate_loadstate;
  wire [31:0] savestate_address;
  wire savestate_busy;
  wire sleep_rewind;
  wire [27:0] cheats_busaddr;
  wire cheats_busrnw;
  wire [1:0] cheats_busacc;
  wire [31:0] cheats_buswritedata;
  wire cheats_bus_ena;
  wire sleep_cheats;
  wire [31:0] cpu_bus_adr;
  wire cpu_bus_rnw;
  wire cpu_bus_ena;
  wire [1:0] cpu_bus_acc;
  wire [31:0] cpu_bus_dout;
  wire [31:0] cpu_bus_din;
  wire cpu_bus_done;
  wire [27:0] dma_bus_adr;
  wire dma_bus_rnw;
  wire dma_bus_ena;
  wire [1:0] dma_bus_acc;
  wire [31:0] dma_bus_dout;
  wire [31:0] dma_bus_din;
  wire dma_bus_done;
  wire dma_bus_unread;
  wire [31:0] mem_bus_adr;
  wire mem_bus_rnw;
  wire mem_bus_ena;
  wire [1:0] mem_bus_acc;
  wire [31:0] mem_bus_dout;
  wire [31:0] mem_bus_din;
  wire mem_bus_done;
  wire mem_bus_unread;
  wire [1:0] bus_lowbits;
  wire settle;
  wire bitmapdrawmode;
  wire [13:0] vram_lo_addr;
  wire [31:0] vram_lo_datain;
  wire [31:0] vram_lo_dataout;
  wire vram_lo_we;
  wire [3:0] vram_lo_be;
  wire [12:0] vram_hi_addr;
  wire [31:0] vram_hi_datain;
  wire [31:0] vram_hi_dataout;
  wire vram_hi_we;
  wire [3:0] vram_hi_be;
  wire vram_blocked;
  wire vram_cycle;
  wire [7:0] oamram_proc_addr;
  wire [31:0] oamram_proc_datain;
  wire [31:0] oamram_proc_dataout;
  wire [3:0] oamram_proc_we;
  wire [7:0] palette_bg_addr;
  wire [31:0] palette_bg_datain;
  wire [31:0] palette_bg_dataout;
  wire [3:0] palette_bg_we;
  wire [7:0] palette_oam_addr;
  wire [31:0] palette_oam_datain;
  wire [31:0] palette_oam_dataout;
  wire [3:0] palette_oam_we;
  wire gpio_done;
  wire gpio_readena;
  wire [3:0] gpio_din;
  wire [3:0] gpio_dout;
  wire gpio_writeena;
  wire [1:0] gpio_addr;
  wire gbaon;
  wire dma_on;
  wire cpu_bus_idle;
  wire dma_soon;
  wire dma_new_cycles;
  wire dma_first_cycles;
  wire dma_dword_cycles;
  wire dma_torom;
  wire dma_init_cycles;
  wire [3:0] dma_cycles_adrup;
  wire gba_step;
  wire cpu_pause_safe;
  wire pause_latched;
  wire step_qualified;
  wire pause_boundary;
  wire [2:0] pause_stable_cycles;
  wire dma_hblank;
  wire dma_vblank;
  wire dma_video_start;
  wire dma_video_stop;
  wire [1:0] dma_sound_req;
  wire cpu_done;
  wire cpu_irp;
  wire new_halt;
  wire pc_in_bios;
  wire [31:0] lastread;
  wire [31:0] lastread_dma;
  wire last_access_dma;
  wire [7:0] new_cycles;
  wire new_cycles_valid;
  wire [7:0] new_cycles_cpu;
  wire new_cycles_valid_cpu;
  wire hblank_trigger;
  wire vblank_trigger;
  wire videodma_start;
  wire videodma_stop;
  wire timer0_tick;
  wire timer1_tick;
  wire [1:0] sound_dma_req;
  wire [16:0] dma_eepromcount;
  wire [24:0] maxpakaddr_modified;
  wire [31:0] dispstat_debug;
  wire [31:0] debug_fifocount;
  wire [31:0] timerdebug0;
  wire [31:0] timerdebug1;
  wire [31:0] timerdebug2;
  wire [31:0] timerdebug3;
  wire [101:0] gb_bus;
  wire [101:0] ss_drive_0, ss_drive_1, ss_drive_2, ss_drive_3, ss_drive_4, ss_drive_5, ss_drive_6, ss_drive_7, ss_drive_8;
  wire [101:0] ss_bus = ss_drive_0 | ss_drive_1 | ss_drive_2 | ss_drive_3 | ss_drive_4 | ss_drive_5 | ss_drive_6 | ss_drive_7 | ss_drive_8;
  wire [15:0] reg_irp_ie;
  wire [15:0] reg_irp_if;
  wire [14:0] reg_waitcnt;
  wire [31:0] reg_ime;
  wire [7:0] reg_postflg;
  wire [7:0] reg_haltcnt;
  wire reg_haltcnt_written;
  wire waitcnt_written;
  wire [15:0] savestate_irp;
  wire [15:0] irpflags;
  wire if_written;
  wire irp_hblank;
  wire irp_vblank;
  wire irp_lcdstat;
  wire [3:0] irp_timer;
  wire [3:0] irp_dma;
  wire irp_serial;
  wire irp_joypad;
  wire [16:0] cycles_ahead;
  wire [2:0] cycles_16_100;
  wire new_missing;
  wire new_exact_cycle;
  wire [31:0] cyclesvsync;
  wire [20:0] bench_slow;
  wire [8:0] pixel_out_2x;
  wire [8:0] pixel2_out_x;
  wire [17:0] pixel2_out_data;
  wire pixel2_out_we;
  wire [7:0] pixel_write_addr;
  wire [35:0] pixel_write_data;
  wire pixel_write_ena;
  wire [7:0] pixel2_write_addr;
  wire [35:0] pixel2_write_data;
  wire pixel2_write_ena;
  wire [1:0] state;
  wire [7:0] pixel_out_y_1;
  wire [7:0] pixelpos;
  wire [7:0] pixelpos2;
  wire [1:0] pixelcnt;
  wire firstpixel;
  wire [35:0] linebuffer_data;
  wire [35:0] linebuffer2_data;
  wire [17:0] pixeladdress;
  wire [2:0] newframe_sreg;
  wire [1:0] current_frame;
  wire [1:0] frameoffset;
  wire [101:0] n196;
  wire [101:0] n198;
  wire [101:0] n201;
  wire [31:0] n205;
  wire [31:0] n206;
  wire [31:0] n207;
  wire [31:0] n209;
  wire n210;
  wire n211;
  wire n212;
  wire n213;
  wire [1:0] n214;
  wire [1:0] n215;
  wire [31:0] n216;
  wire [31:0] n217;
  wire n222;
  wire n224;
  wire n231;
  wire [27:0] n232;
  wire n233;
  wire n236;
  wire [1:0] n237;
  wire [31:0] n238;
  wire n240;
  wire [27:0] n241;
  wire n242;
  wire n244;
  wire [1:0] n245;
  wire [31:0] n246;
  wire n248;
  wire [27:0] n249;
  wire n250;
  wire n252;
  wire [1:0] n254;
  wire [31:0] n255;
  wire n256;
  wire n259;
  wire esc_igba_savestates_load_done ;
  wire esc_igba_savestates_saving_savestate ;
  wire [63:0] esc_igba_savestates_bus_out_din ;
  wire [25:0] esc_igba_savestates_bus_out_adr ;
  wire esc_igba_savestates_bus_out_rnw ;
  wire esc_igba_savestates_bus_out_ena ;
  wire esc_igba_savestates_bus_out_active ;
  wire [7:0] esc_igba_savestates_bus_out_be ;
  wire [101:0] n275;
  wire esc_igba_statemanager_request_savestate ;
  wire esc_igba_statemanager_request_loadstate ;
  wire esc_igba_cheats_cheats_active ;
  wire esc_igba_cheats_bus_ena ;
  wire [31:0] esc_igba_gpiortcsolargyro_rtc_timestampout ;
  wire [41:0] esc_igba_gpiortcsolargyro_rtc_savedtimeout ;
  wire esc_igba_gpiortcsolargyro_rtc_inuse ;
  wire esc_igba_gpiortcsolargyro_rumble ;
  wire [24:0] n311;
  wire esc_igba_memorymux_sdram_read_ena ;
  wire [24:0] esc_igba_memorymux_sdram_read_addr ;
  wire [31:0] esc_igba_memorymux_bus_out_din ;
  wire [25:0] esc_igba_memorymux_bus_out_adr ;
  wire esc_igba_memorymux_bus_out_rnw ;
  wire esc_igba_memorymux_bus_out_ena ;
  wire esc_igba_memorymux_save_eeprom ;
  wire esc_igba_memorymux_save_sram ;
  wire esc_igba_memorymux_save_flash ;
  wire [31:0] esc_igba_memorymux_debug_mem ;
  wire [101:0] n322;
  wire [31:0] esc_igba_dma_debug_dma ;
  wire [101:0] n356;
  wire [15:0] esc_igba_sound_sound_out_left ;
  wire [15:0] esc_igba_sound_sound_out_right ;
  wire [101:0] n377;
  wire [7:0] esc_igba_gpu_pixel_out_x ;
  wire [7:0] esc_igba_gpu_pixel_out_y ;
  wire [15:0] esc_igba_gpu_pixel_out_addr ;
  wire [17:0] esc_igba_gpu_pixel_out_data ;
  wire esc_igba_gpu_pixel_out_we ;
  wire [101:0] n385;
  wire [101:0] n413;
  wire esc_igba_cpu_pause_safe ;
  wire [31:0] esc_igba_cpu_debug_cpu_pc ;
  wire [31:0] esc_igba_cpu_debug_cpu_mixed ;
  wire n442;
  wire n443;
  wire [7:0] n444;
  wire n446;
  wire n447;
  wire n448;
  wire [15:0] esc_ireg_irp_ie_dout ;
  wire esc_ireg_irp_ie_written ;
  wire [3:0] esc_ireg_irp_ie_bena ;
  wire [101:0] n449;
  wire [15:0] esc_ireg_irp_if_dout ;
  wire [3:0] esc_ireg_irp_if_bena ;
  wire [101:0] n452;
  wire [14:0] esc_ireg_waitcnt_dout ;
  wire [3:0] esc_ireg_waitcnt_bena ;
  wire [101:0] n456;
  wire esc_ireg_iscgb_dout ;
  wire esc_ireg_iscgb_written ;
  wire [3:0] esc_ireg_iscgb_bena ;
  wire [101:0] n460;
  localparam n462 = 1'b0;
  wire [31:0] esc_ireg_ime_dout ;
  wire esc_ireg_ime_written ;
  wire [3:0] esc_ireg_ime_bena ;
  wire [101:0] n463;
  wire [7:0] esc_ireg_postflg_dout ;
  wire esc_ireg_postflg_written ;
  wire [3:0] esc_ireg_postflg_bena ;
  wire [101:0] n466;
  wire [7:0] esc_ireg_haltcnt_dout ;
  wire [3:0] esc_ireg_haltcnt_bena ;
  wire [101:0] n469;
  localparam [7:0] n471 = 8'b00000000;
  wire [15:0] esc_isavestate_irp_dout ;
  wire esc_isavestate_irp_written ;
  wire [3:0] esc_isavestate_irp_bena ;
  wire n477;
  wire [15:0] n482;
  wire [15:0] n483;
  wire [15:0] n484;
  wire n486;
  wire n487;
  wire n490;
  wire n491;
  wire n494;
  wire n495;
  wire n497;
  wire n499;
  wire n500;
  wire n502;
  wire n504;
  wire n505;
  wire n507;
  wire n509;
  wire n510;
  wire n512;
  wire n514;
  wire n515;
  wire n518;
  wire n519;
  wire n521;
  wire n523;
  wire n524;
  wire n526;
  wire n528;
  wire n529;
  wire n531;
  wire n533;
  wire n534;
  wire n536;
  wire n538;
  wire n539;
  wire n542;
  wire n543;
  wire [2:0] n544;
  wire [15:0] n545;
  wire n547;
  wire n548;
  wire n549;
  wire n552;
  wire n554;
  wire n555;
  wire n556;
  wire n557;
  wire n560;
  wire n562;
  wire n564;
  wire n565;
  wire [15:0] n566;
  wire [15:0] n567;
  wire n568;
  wire n569;
  wire [15:0] n570;
  wire n576;
  wire n577;
  wire n578;
  wire n579;
  wire n580;
  wire n581;
  wire n582;
  wire n583;
  wire n584;
  wire [1:0] n585;
  wire n588;
  wire n589;
  wire n590;
  wire n591;
  wire n592;
  wire n593;
  wire n594;
  wire n596;
  wire n597;
  wire n598;
  wire n599;
  wire n600;
  wire n601;
  wire n602;
  wire n603;
  wire n604;
  wire n606;
  wire n607;
  wire n608;
  wire n609;
  wire n610;
  wire n611;
  wire [30:0] n612;
  wire [3:0] n613;
  wire n615;
  wire n616;
  wire n617;
  wire n618;
  wire [27:0] n619;
  wire n621;
  wire n622;
  wire n623;
  wire n626;
  wire n627;
  wire n628;
  wire n629;
  wire [27:0] n630;
  wire n632;
  wire n633;
  wire n634;
  wire [31:0] n636;
  wire n640;
  wire n641;
  wire n642;
  wire n643;
  wire [31:0] n644;
  wire n646;
  wire [31:0] n647;
  wire [31:0] n649;
  wire [2:0] n650;
  wire n652;
  wire [2:0] n653;
  wire n655;
  wire [2:0] n657;
  wire n659;
  wire [2:0] n661;
  wire [9:0] n669;
  wire [31:0] n670;
  wire [30:0] n671;
  wire [31:0] n672;
  wire [31:0] n673;
  wire [9:0] n674;
  wire [9:0] n675;
  wire [31:0] n676;
  wire n678;
  wire [31:0] n679;
  wire [31:0] n681;
  wire [2:0] n682;
  wire [31:0] n683;
  wire n685;
  wire [31:0] n686;
  wire [31:0] n688;
  wire [9:0] n689;
  wire n692;
  wire [9:0] n693;
  wire [2:0] n695;
  wire n697;
  wire n701;
  wire [9:0] n703;
  wire [16:0] n704;
  wire [16:0] n706;
  wire n707;
  wire [31:0] n708;
  wire n710;
  wire [31:0] n711;
  wire [31:0] n713;
  wire [10:0] n714;
  wire [10:0] n715;
  wire [10:0] n717;
  wire [31:0] n718;
  wire n720;
  wire n722;
  wire n723;
  wire n724;
  wire n725;
  wire n726;
  wire n727;
  wire n728;
  wire n729;
  wire n730;
  wire [15:0] n732;
  wire n733;
  wire n734;
  wire n735;
  wire n738;
  wire n740;
  wire n741;
  wire n742;
  wire [31:0] n744;
  wire [31:0] n745;
  wire [31:0] n747;
  wire [31:0] n748;
  wire n750;
  wire [31:0] n751;
  wire [31:0] n753;
  wire [20:0] n754;
  wire [20:0] n755;
  wire [31:0] n756;
  wire n758;
  wire [31:0] n759;
  wire [31:0] n760;
  wire [31:0] n761;
  wire [31:0] n764;
  wire [20:0] n766;
  wire [31:0] n782;
  wire [31:0] n784;
  wire [7:0] n785;
  wire [31:0] n786;
  wire n787;
  wire [31:0] n788;
  wire n790;
  wire [17:0] n791;
  wire [17:0] n792;
  wire [17:0] n793;
  wire [17:0] n794;
  wire n797;
  wire [35:0] n799;
  wire n802;
  wire [31:0] n804;
  wire [31:0] n806;
  wire [7:0] n807;
  wire [31:0] n808;
  wire n809;
  wire [31:0] n810;
  wire n812;
  wire [17:0] n813;
  wire [17:0] n814;
  wire [17:0] n815;
  wire [17:0] n816;
  wire n819;
  wire [35:0] n821;
  wire n824;
  wire [35:0] esc_ilinebuffer_hd0_dataout_a ;
  localparam n833 = 1'b0;
  localparam [35:0] n834 = 36'b000000000000000000000000000000000000;
  localparam n836 = 1'b0;
  localparam n837 = 1'b1;
  wire [35:0] esc_ilinebuffer_hd1_dataout_a ;
  localparam n838 = 1'b0;
  localparam [35:0] n839 = 36'b000000000000000000000000000000000000;
  localparam n841 = 1'b0;
  localparam n842 = 1'b1;
  wire [1:0] n846;
  wire [2:0] n847;
  wire [1:0] n848;
  wire n850;
  wire [31:0] n851;
  wire [31:0] n853;
  wire [31:0] n855;
  wire [30:0] n856;
  wire [31:0] n857;
  wire [31:0] n859;
  wire [31:0] n860;
  wire n861;
  wire n862;
  wire n863;
  wire n864;
  wire [31:0] n865;
  wire [31:0] n867;
  wire [17:0] n868;
  wire [31:0] n869;
  wire n871;
  wire [31:0] n872;
  wire n874;
  wire [31:0] n875;
  wire [31:0] n877;
  wire [1:0] n878;
  wire [1:0] n880;
  wire [1:0] n881;
  wire [1:0] n882;
  wire [1:0] n884;
  wire [7:0] n885;
  wire [7:0] n887;
  wire [7:0] n889;
  wire [17:0] n890;
  wire n891;
  wire n892;
  wire n894;
  wire n896;
  wire n897;
  wire [31:0] n898;
  wire n900;
  wire [31:0] n901;
  wire [31:0] n903;
  wire [7:0] n904;
  wire [31:0] n905;
  wire [31:0] n907;
  wire [7:0] n908;
  wire [31:0] n909;
  wire n911;
  wire [31:0] n912;
  wire [31:0] n914;
  wire [17:0] n915;
  wire [1:0] n917;
  wire [17:0] n918;
  wire [1:0] n919;
  wire [7:0] n920;
  wire [7:0] n921;
  wire [1:0] n924;
  wire [17:0] n925;
  wire [31:0] n926;
  wire [31:0] n927;
  wire [31:0] n929;
  wire [31:0] n930;
  wire [30:0] n931;
  wire [24:0] n932;
  wire [25:0] n934;
  wire [5:0] n935;
  wire [13:0] n937;
  wire [1:0] n938;
  wire [15:0] n939;
  wire [5:0] n940;
  wire [21:0] n941;
  wire [1:0] n942;
  wire [23:0] n943;
  wire [5:0] n944;
  wire [29:0] n945;
  wire [1:0] n946;
  wire [31:0] n947;
  wire [5:0] n948;
  wire [13:0] n950;
  wire [1:0] n951;
  wire [15:0] n952;
  wire [5:0] n953;
  wire [21:0] n954;
  wire [1:0] n955;
  wire [23:0] n956;
  wire [5:0] n957;
  wire [29:0] n958;
  wire [1:0] n959;
  wire [31:0] n960;
  wire n962;
  wire [31:0] n963;
  wire [31:0] n965;
  wire [31:0] n966;
  wire [31:0] n968;
  wire [31:0] n969;
  wire [30:0] n970;
  wire [24:0] n971;
  wire [25:0] n973;
  wire [5:0] n974;
  wire [13:0] n976;
  wire [1:0] n977;
  wire [15:0] n978;
  wire [5:0] n979;
  wire [21:0] n980;
  wire [1:0] n981;
  wire [23:0] n982;
  wire [5:0] n983;
  wire [29:0] n984;
  wire [1:0] n985;
  wire [31:0] n986;
  wire [5:0] n987;
  wire [13:0] n989;
  wire [1:0] n990;
  wire [15:0] n991;
  wire [5:0] n992;
  wire [21:0] n993;
  wire [1:0] n994;
  wire [23:0] n995;
  wire [5:0] n996;
  wire [29:0] n997;
  wire [1:0] n998;
  wire [31:0] n999;
  wire n1001;
  wire [1:0] n1002;
  reg [25:0] n1003;
  wire [31:0] n1004;
  reg [31:0] n1005;
  wire [31:0] n1006;
  reg [31:0] n1007;
  wire [25:0] n1008;
  wire [63:0] n1009;
  wire [63:0] n1010;
  wire n1013;
  wire [1:0] n1014;
  wire n1015;
  wire [7:0] n1016;
  wire [1:0] n1017;
  wire [17:0] n1018;
  wire n1020;
  wire [2:0] n1021;
  reg [25:0] n1023;
  reg [63:0] n1025;
  reg n1028;
  reg [1:0] n1032;
  reg [7:0] n1034;
  reg [7:0] n1036;
  reg [7:0] n1038;
  reg [1:0] n1040;
  reg n1044;
  reg [17:0] n1046;
  reg [1:0] n1048;
  reg [1:0] n1050;
  wire [101:0] n1078;
  wire [101:0] n1079;
  wire [101:0] n1080;
  wire [101:0] n1081;
  wire [101:0] n1082;
  wire [101:0] n1083;
  wire [101:0] n1084;
  wire [101:0] n1085;
  wire [101:0] n1086;
  wire [101:0] n1087;
  wire [101:0] n1088;
  wire [101:0] n1089;
  wire [101:0] n1090;
  wire [101:0] n1091;
  wire [101:0] n1092;
  wire [31:0] n1094;
  reg [31:0] n1095;
  wire [31:0] n1096;
  reg [31:0] n1097;
  wire [31:0] n1098;
  reg [31:0] n1099;
  wire [31:0] n1100;
  reg [31:0] n1101;
  reg [25:0] n1102;
  reg [63:0] n1103;
  reg n1104;
  reg n1105;
  reg [27:0] n1106;
  reg n1107;
  reg n1108;
  reg [1:0] n1109;
  reg [31:0] n1110;
  reg [10:0] n1111;
  reg n1112;
  reg n1113;
  reg n1114;
  reg [2:0] n1115;
  reg n1116;
  reg n1117;
  reg n1118;
  reg [24:0] n1119;
  reg [15:0] n1120;
  reg [16:0] n1121;
  reg [2:0] n1122;
  reg n1123;
  reg n1124;
  reg [31:0] n1125;
  reg [20:0] n1126;
  wire [7:0] n1127;
  reg [7:0] n1128;
  wire [35:0] n1129;
  reg [35:0] n1130;
  reg n1131;
  wire [7:0] n1132;
  reg [7:0] n1133;
  wire [35:0] n1134;
  reg [35:0] n1135;
  reg n1136;
  reg [1:0] n1137;
  reg [7:0] n1138;
  reg [7:0] n1139;
  reg [7:0] n1140;
  reg [1:0] n1141;
  reg n1142;
  reg [17:0] n1143;
  reg [2:0] n1144;
  reg [1:0] n1145;
  reg [1:0] n1146;
  assign pause_held = n611; //(module output)
  assign debug_hblank = hblank_trigger; //(module output)
  assign debug_vblank = vblank_trigger; //(module output)
  assign debug_sound_dma = sound_dma_req; //(module output)
  assign debug_sound_fifo = n613; //(module output)
  assign debug_fifo_write = n623; //(module output)
  assign debug_fifo_b_write = n634; //(module output)
  assign debug_fifo_data = n636; //(module output)
  assign cyclesmissing = n1095; //(module output)
  assign cyclesvsyncspeed = n1097; //(module output)
  assign rtc_timestampout = esc_igba_gpiortcsolargyro_rtc_timestampout ; //(module output)
  assign rtc_savedtimeout = esc_igba_gpiortcsolargyro_rtc_savedtimeout ; //(module output)
  assign rtc_inuse = esc_igba_gpiortcsolargyro_rtc_inuse ; //(module output)
  assign cheats_active = esc_igba_cheats_cheats_active ; //(module output)
  assign sdram_read_ena = esc_igba_memorymux_sdram_read_ena ; //(module output)
  assign sdram_read_addr = esc_igba_memorymux_sdram_read_addr ; //(module output)
  assign bus_out_din = esc_igba_memorymux_bus_out_din ; //(module output)
  assign bus_out_adr = esc_igba_memorymux_bus_out_adr ; //(module output)
  assign bus_out_rnw = esc_igba_memorymux_bus_out_rnw ; //(module output)
  assign bus_out_ena = esc_igba_memorymux_bus_out_ena ; //(module output)
  assign save_out_din = esc_igba_savestates_bus_out_din ; //(module output)
  assign save_out_adr = esc_igba_savestates_bus_out_adr ; //(module output)
  assign save_out_rnw = esc_igba_savestates_bus_out_rnw ; //(module output)
  assign save_out_ena = esc_igba_savestates_bus_out_ena ; //(module output)
  assign save_out_active = esc_igba_savestates_bus_out_active ; //(module output)
  assign save_out_be = esc_igba_savestates_bus_out_be ; //(module output)
  assign save_eeprom = esc_igba_memorymux_save_eeprom ; //(module output)
  assign save_sram = esc_igba_memorymux_save_sram ; //(module output)
  assign save_flash = esc_igba_memorymux_save_flash ; //(module output)
  assign load_done = esc_igba_savestates_load_done ; //(module output)
  assign rumble = esc_igba_gpiortcsolargyro_rumble ; //(module output)
  assign gba_busreaddata = n1099; //(module output)
  assign pixel_out_x = esc_igba_gpu_pixel_out_x ; //(module output)
  assign pixel_out_y = esc_igba_gpu_pixel_out_y ; //(module output)
  assign pixel_out_addr = esc_igba_gpu_pixel_out_addr ; //(module output)
  assign pixel_out_data = esc_igba_gpu_pixel_out_data ; //(module output)
  assign pixel_out_we = esc_igba_gpu_pixel_out_we ; //(module output)
  assign largeimg_out_base = n1101; //(module output)
  assign largeimg_out_addr = n1102; //(module output)
  assign largeimg_out_data = n1103; //(module output)
  assign largeimg_out_req = n1104; //(module output)
  assign sound_out_left = esc_igba_sound_sound_out_left ; //(module output)
  assign sound_out_right = esc_igba_sound_sound_out_right ; //(module output)
  assign debug_cpu_pc = esc_igba_cpu_debug_cpu_pc ; //(module output)
  assign debug_cpu_mixed = esc_igba_cpu_debug_cpu_mixed ; //(module output)
  assign debug_irq = n1094; //(module output)
  assign debug_dma = esc_igba_dma_debug_dma ; //(module output)
  assign debug_mem = esc_igba_memorymux_debug_mem ; //(module output)
  assign debug_bus_active = n1105;
  assign debug_bus_adr = n1106; // (signal)
  assign debug_bus_rnw = n1107; // (signal)
  assign debug_bus_ena = n1108; // (signal)
  assign debug_bus_acc = n1109; // (signal)
  assign debug_bus_dout = n1110; // (signal)
  assign ax_cache_init_count = n1111;
  assign savestate_savestate = esc_igba_statemanager_request_savestate;
  assign savestate_loadstate = esc_igba_statemanager_request_loadstate;
  assign cheats_bus_ena = esc_igba_cheats_bus_ena;
  assign cpu_bus_din = mem_bus_din; // (signal)
  assign cpu_bus_done = mem_bus_done; // (signal)
  assign dma_bus_din = mem_bus_din; // (signal)
  assign dma_bus_done = mem_bus_done; // (signal)
  assign dma_bus_unread = mem_bus_unread; // (signal)
  assign mem_bus_adr = n206; // (signal)
  assign mem_bus_rnw = n210; // (signal)
  assign mem_bus_ena = n212; // (signal)
  assign mem_bus_acc = n214; // (signal)
  assign mem_bus_dout = n216; // (signal)
  assign gbaon = n1112;
  assign gba_step = n1113;
  assign cpu_pause_safe = esc_igba_cpu_pause_safe;
  assign pause_latched = n1114;
  assign step_qualified = n610;
  assign pause_boundary = n604;
  assign pause_stable_cycles = n1115;
  assign dma_hblank = n577; // (signal)
  assign dma_vblank = n579; // (signal)
  assign dma_video_start = n581; // (signal)
  assign dma_video_stop = n583; // (signal)
  assign dma_sound_req = n585; // (signal)
  assign cpu_irp = n1116;
  assign new_halt = n1117;
  assign last_access_dma = n1118;
  assign new_cycles = n444; // (signal)
  assign new_cycles_valid = n448; // (signal)
  assign maxpakaddr_modified = n1119; // (signal)
  assign gb_bus = n1092; // (signal)
  assign reg_irp_ie = esc_ireg_irp_ie_dout;
  assign reg_irp_if = esc_ireg_irp_if_dout;
  assign reg_waitcnt = esc_ireg_waitcnt_dout;
  assign reg_ime = esc_ireg_ime_dout;
  assign reg_postflg = esc_ireg_postflg_dout;
  assign reg_haltcnt = esc_ireg_haltcnt_dout;
  assign savestate_irp = esc_isavestate_irp_dout;
  assign irpflags = n1120;
  assign cycles_ahead = n1121;
  assign cycles_16_100 = n1122;
  assign new_missing = n1123;
  assign new_exact_cycle = n1124;
  assign cyclesvsync = n1125;
  assign bench_slow = n1126;
  assign pixel_write_addr = n1128; // (signal)
  assign pixel_write_data = n1130; // (signal)
  assign pixel_write_ena = n1131;
  assign pixel2_write_addr = n1133; // (signal)
  assign pixel2_write_data = n1135; // (signal)
  assign pixel2_write_ena = n1136;
  assign state = n1137;
  assign pixel_out_y_1 = n1138;
  assign pixelpos = n1139;
  assign pixelpos2 = n1140;
  assign pixelcnt = n1141;
  assign firstpixel = n1142;
  assign pixeladdress = n1143; // (signal)
  assign newframe_sreg = n1144;
  assign current_frame = n1145;
  assign frameoffset = n1146;
  gba_reservedregs_Barch igba_reservedregs (
    .clk100(clk100),
    .rx_gb_bus(gb_bus), .tx_gb_bus(n196));
  gba_serial_Barch igba_serial (
    .clk100(clk100),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .rx_gb_bus(gb_bus), .tx_gb_bus(n198),
    .irp_serial(irp_serial));
  gba_joypad_Barch igba_joypad (
    .clk100(clk100),
    .keya(keya),
    .keyb(keyb),
    .keyselect(keyselect),
    .keystart(keystart),
    .keyright(keyright),
    .keyleft(keyleft),
    .keyup(keyup),
    .keydown(keydown),
    .keyr(keyr),
    .keyl(keyl),
    .cpu_done(cpu_done),
    .rx_gb_bus(gb_bus), .tx_gb_bus(n201),
    .irp_joypad(irp_joypad));
  assign n205 = {4'b0000, debug_bus_adr};
  assign n206 = debug_bus_active ? n205 : n207;
  assign n207 = cpu_bus_ena ? cpu_bus_adr : n209;
  assign n209 = {4'b0000, dma_bus_adr};
  assign n210 = debug_bus_active ? debug_bus_rnw : n211;
  assign n211 = cpu_bus_ena ? cpu_bus_rnw : dma_bus_rnw;
  assign n212 = debug_bus_active ? debug_bus_ena : n213;
  assign n213 = cpu_bus_ena ? cpu_bus_ena : dma_bus_ena;
  assign n214 = debug_bus_active ? debug_bus_acc : n215;
  assign n215 = cpu_bus_ena ? cpu_bus_acc : dma_bus_acc;
  assign n216 = debug_bus_active ? debug_bus_dout : n217;
  assign n217 = cpu_bus_ena ? cpu_bus_dout : dma_bus_dout;
  assign n222 = dma_bus_ena ? 1'b1 : last_access_dma;
  assign n224 = cpu_done ? 1'b0 : n222;
  assign n231 = cheats_bus_ena ? 1'b1 : debug_bus_active;
  assign n232 = cheats_bus_ena ? cheats_busaddr : debug_bus_adr;
  assign n233 = cheats_bus_ena ? cheats_busrnw : debug_bus_rnw;
  assign n236 = cheats_bus_ena ? 1'b1 : 1'b0;
  assign n237 = cheats_bus_ena ? cheats_busacc : debug_bus_acc;
  assign n238 = cheats_bus_ena ? cheats_buswritedata : debug_bus_dout;
  assign n240 = save_bus_ena ? 1'b1 : n231;
  assign n241 = save_bus_ena ? save_busaddr : n232;
  assign n242 = save_bus_ena ? save_busrnw : n233;
  assign n244 = save_bus_ena ? 1'b1 : n236;
  assign n245 = save_bus_ena ? save_busacc : n237;
  assign n246 = save_bus_ena ? save_buswritedata : n238;
  assign n248 = gba_bus_written ? 1'b1 : n240;
  assign n249 = gba_bus_written ? gba_busaddr : n241;
  assign n250 = gba_bus_written ? gba_busrnw : n242;
  assign n252 = gba_bus_written ? 1'b1 : n244;
  assign n254 = gba_bus_written ? gba_busacc : n245;
  assign n255 = gba_bus_written ? gba_buswritedata : n246;
  assign n256 = mem_bus_done & debug_bus_active;
  assign n259 = n256 ? 1'b0 : n248;
  gba_savestates_Barch_0_65536_196608_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e igba_savestates (
    .clk100(clk100),
    .gb_on(gbaon),
    .increasessheadercount(increasessheadercount),
    .save(savestate_savestate),
    .load(savestate_loadstate),
    .savestate_address(savestate_address),
    .cpu_jump(cpu_jump),
    .bus_ena_in(mem_bus_ena),
    .save_busreaddata(mem_bus_din),
    .save_busreaddone(mem_bus_done),
    .bus_out_dout(save_out_dout),
    .bus_out_done(save_out_done),
    .reset(reset),
    .load_done(esc_igba_savestates_load_done ),
    .savestate_busy(savestate_busy),
    .rx_internal_bus_out(ss_bus), .tx_internal_bus_out(ss_drive_0),
    .loading_savestate(loading_savestate),
    .saving_savestate(),
    .sleep_savestate(sleep_savestate),
    .rx_gb_bus(gb_bus), .tx_gb_bus(n275),
    .save_busaddr(save_busaddr),
    .save_busrnw(save_busrnw),
    .save_busacc(save_busacc),
    .save_buswritedata(save_buswritedata),
    .save_bus_ena(save_bus_ena),
    .bus_out_din(esc_igba_savestates_bus_out_din ),
    .bus_out_adr(esc_igba_savestates_bus_out_adr ),
    .bus_out_rnw(esc_igba_savestates_bus_out_rnw ),
    .bus_out_ena(esc_igba_savestates_bus_out_ena ),
    .bus_out_active(esc_igba_savestates_bus_out_active ),
    .bus_out_be(esc_igba_savestates_bus_out_be ));
  gba_statemanager_Barch_0_0 igba_statemanager (
    .clk100(clk100),
    .gb_on(gbaon),
    .rewind_on(rewind_on),
    .rewind_active(rewind_active),
    .savestate_number(savestate_number),
    .save(save_state),
    .load(load_state),
    .vsync(vblank_trigger),
    .request_busy(savestate_busy),
    .sleep_rewind(sleep_rewind),
    .request_savestate(esc_igba_statemanager_request_savestate ),
    .request_loadstate(esc_igba_statemanager_request_loadstate ),
    .request_address(savestate_address));
  gba_cheats_Barch igba_cheats (
    .clk100(clk100),
    .gb_on(gba_on),
    .cheat_clear(cheat_clear),
    .cheats_enabled(cheats_enabled),
    .cheat_on(cheat_on),
    .cheat_in(cheat_in),
    .vsync(vblank_trigger),
    .bus_ena_in(mem_bus_ena),
    .busreaddata(mem_bus_din),
    .busdone(mem_bus_done),
    .cheats_active(esc_igba_cheats_cheats_active ),
    .sleep_cheats(sleep_cheats),
    .busaddr(cheats_busaddr),
    .busrnw(cheats_busrnw),
    .busacc(cheats_busacc),
    .buswritedata(cheats_buswritedata),
    .bus_ena(esc_igba_cheats_bus_ena ));
  gba_gpiortcsolargyro_Barch igba_gpiortcsolargyro (
    .clk100(clk100),
    .reset(reset),
    .gba_on(gba_on),
    .gpio_readena(gpio_readena),
    .gpio_dout(gpio_dout),
    .gpio_writeena(gpio_writeena),
    .gpio_addr(gpio_addr),
    .vblank_trigger(vblank_trigger),
    .rtc_timestampnew(rtc_timestampnew),
    .rtc_timestampin(rtc_timestampin),
    .rtc_timestampsaved(rtc_timestampsaved),
    .rtc_savedtimein(rtc_savedtimein),
    .rtc_saveloaded(rtc_saveloaded),
    .analogx(analogtiltx),
    .solar_in(solar_in),
    .rx_savestate_bus(ss_bus), .tx_savestate_bus(ss_drive_1),
    .gpio_done(gpio_done),
    .gpio_din(gpio_din),
    .rtc_timestampout(esc_igba_gpiortcsolargyro_rtc_timestampout ),
    .rtc_savedtimeout(esc_igba_gpiortcsolargyro_rtc_savedtimeout ),
    .rtc_inuse(esc_igba_gpiortcsolargyro_rtc_inuse ),
    .rumble(esc_igba_gpiortcsolargyro_rumble ));
  assign n311 = memory_remap ? 25'b1111111111111111111111111 : maxpakaddr;
  gba_memorymux_Barch_0_0_65536_196608_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e igba_memorymux (
    .clk100(clk100),
    .gb_on(gbaon),
    .reset(reset),
    .sdram_read_done(sdram_read_done),
    .sdram_read_data(sdram_read_data),
    .sdram_second_dword(sdram_second_dword),
    .bus_out_dout(bus_out_dout),
    .bus_out_done(bus_out_done),
    .mem_bus_adr(mem_bus_adr),
    .mem_bus_rnw(mem_bus_rnw),
    .mem_bus_ena(mem_bus_ena),
    .mem_bus_acc(mem_bus_acc),
    .mem_bus_dout(mem_bus_dout),
    .bios_wraddr(bios_wraddr),
    .bios_wrdata(bios_wrdata),
    .bios_wr(bios_wr),
    .bus_lowbits(bus_lowbits),
    .dma_soon(dma_soon),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .pc_in_bios(pc_in_bios),
    .lastread(lastread),
    .lastread_dma(lastread_dma),
    .last_access_dma(last_access_dma),
    .dma_eepromcount(dma_eepromcount),
    .flash_1m(gba_flash_1m),
    .maxpakaddr(maxpakaddr_modified),
    .sramflashenable(sramflashenable),
    .force_sram(forcesram),
    .force_flash(forceflash),
    .memory_remap(memory_remap),
    .matrix_mapper(matrix_mapper),
    .bitmapdrawmode(bitmapdrawmode),
    .vram_lo_dataout(vram_lo_dataout),
    .vram_hi_dataout(vram_hi_dataout),
    .vram_blocked(vram_blocked),
    .oamram_proc_dataout(oamram_proc_dataout),
    .palette_bg_dataout(palette_bg_dataout),
    .palette_oam_dataout(palette_oam_dataout),
    .specialmodule(specialmodule),
    .gpio_done(gpio_done),
    .gpio_din(gpio_din),
    .tilt(tilt),
    .analogtiltx(analogtiltx),
    .analogtilty(analogtilty),
    .rx_savestate_bus(ss_bus), .tx_savestate_bus(ss_drive_2),
    .sdram_read_ena(esc_igba_memorymux_sdram_read_ena ),
    .sdram_read_addr(esc_igba_memorymux_sdram_read_addr ),
    .bus_out_din(esc_igba_memorymux_bus_out_din ),
    .bus_out_adr(esc_igba_memorymux_bus_out_adr ),
    .bus_out_rnw(esc_igba_memorymux_bus_out_rnw ),
    .bus_out_ena(esc_igba_memorymux_bus_out_ena ),
    .rx_gb_bus_out(gb_bus), .tx_gb_bus_out(n322),
    .mem_bus_din(mem_bus_din),
    .mem_bus_done(mem_bus_done),
    .mem_bus_unread(mem_bus_unread),
    .settle(settle),
    .save_eeprom(esc_igba_memorymux_save_eeprom ),
    .save_sram(esc_igba_memorymux_save_sram ),
    .save_flash(esc_igba_memorymux_save_flash ),
    .vram_lo_addr(vram_lo_addr),
    .vram_lo_datain(vram_lo_datain),
    .vram_lo_we(vram_lo_we),
    .vram_lo_be(vram_lo_be),
    .vram_hi_addr(vram_hi_addr),
    .vram_hi_datain(vram_hi_datain),
    .vram_hi_we(vram_hi_we),
    .vram_hi_be(vram_hi_be),
    .vram_cycle(vram_cycle),
    .oamram_proc_addr(oamram_proc_addr),
    .oamram_proc_datain(oamram_proc_datain),
    .oamram_proc_we(oamram_proc_we),
    .palette_bg_addr(palette_bg_addr),
    .palette_bg_datain(palette_bg_datain),
    .palette_bg_we(palette_bg_we),
    .palette_oam_addr(palette_oam_addr),
    .palette_oam_datain(palette_oam_datain),
    .palette_oam_we(palette_oam_we),
    .gpio_readena(gpio_readena),
    .gpio_dout(gpio_dout),
    .gpio_writeena(gpio_writeena),
    .gpio_addr(gpio_addr),
    .debug_mem(esc_igba_memorymux_debug_mem ));
  gba_dma_Barch igba_dma (
    .clk100(clk100),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .cpu_bus_idle(cpu_bus_idle),
    .do_step(step_qualified),
    .sound_dma_req(dma_sound_req),
    .hblank_trigger(dma_hblank),
    .vblank_trigger(dma_vblank),
    .videodma_start(dma_video_start),
    .videodma_stop(dma_video_stop),
    .dma_bus_din(dma_bus_din),
    .dma_bus_done(dma_bus_done),
    .dma_bus_unread(dma_bus_unread),
    .rx_savestate_bus(ss_bus), .tx_savestate_bus(ss_drive_3),
    .rx_gb_bus(gb_bus), .tx_gb_bus(n356),
    .irp_dma(irp_dma),
    .lastread_dma(lastread_dma),
    .dma_on(dma_on),
    .dma_soon(dma_soon),
    .dma_new_cycles(dma_new_cycles),
    .dma_first_cycles(dma_first_cycles),
    .dma_dword_cycles(dma_dword_cycles),
    .dma_torom(dma_torom),
    .dma_init_cycles(dma_init_cycles),
    .dma_cycles_adrup(dma_cycles_adrup),
    .dma_eepromcount(dma_eepromcount),
    .dma_bus_adr(dma_bus_adr),
    .dma_bus_rnw(dma_bus_rnw),
    .dma_bus_ena(dma_bus_ena),
    .dma_bus_acc(dma_bus_acc),
    .dma_bus_dout(dma_bus_dout),
    .debug_dma(esc_igba_dma_debug_dma ));
  gba_sound_Barch_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e igba_sound (
    .clk100(clk100),
    .gb_on(gbaon),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .lockspeed(gba_lockspeed),
    .bus_cycles(new_cycles),
    .bus_cycles_valid(new_cycles_valid),
    .timer0_tick(timer0_tick),
    .timer1_tick(timer1_tick),
    .rx_savestate_bus(ss_bus), .tx_savestate_bus(ss_drive_4),
    .rx_gb_bus(gb_bus), .tx_gb_bus(n377),
    .sound_dma_req(sound_dma_req),
    .sound_out_left(esc_igba_sound_sound_out_left ),
    .sound_out_right(esc_igba_sound_sound_out_right ),
    .debug_fifocount(debug_fifocount));
  gba_gpu_Barch_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e igba_gpu (
    .clk100(clk100),
    .gb_on(gbaon),
    .reset(reset),
    .lockspeed(gba_lockspeed),
    .interframe_blend(interframe_blend),
    .maxpixels(maxpixels),
    .shade_mode(shade_mode),
    .hdmode2x_bg(hdmode2x_bg),
    .hdmode2x_obj(hdmode2x_obj),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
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
    .rx_savestate_bus(ss_bus), .tx_savestate_bus(ss_drive_5),
    .rx_gb_bus(gb_bus), .tx_gb_bus(n385),
    .bitmapdrawmode(bitmapdrawmode),
    .pixel_out_x(esc_igba_gpu_pixel_out_x ),
    .pixel_out_2x(pixel_out_2x),
    .pixel_out_y(esc_igba_gpu_pixel_out_y ),
    .pixel_out_addr(esc_igba_gpu_pixel_out_addr ),
    .pixel_out_data(esc_igba_gpu_pixel_out_data ),
    .pixel_out_we(esc_igba_gpu_pixel_out_we ),
    .pixel2_out_x(pixel2_out_x),
    .pixel2_out_data(pixel2_out_data),
    .pixel2_out_we(pixel2_out_we),
    .irp_hblank(irp_hblank),
    .irp_vblank(irp_vblank),
    .irp_lcdstat(irp_lcdstat),
    .hblank_trigger(hblank_trigger),
    .vblank_trigger(vblank_trigger),
    .videodma_start(videodma_start),
    .videodma_stop(videodma_stop),
    .vram_lo_dataout(vram_lo_dataout),
    .vram_hi_dataout(vram_hi_dataout),
    .vram_blocked(vram_blocked),
    .oamram_proc_dataout(oamram_proc_dataout),
    .palette_bg_dataout(palette_bg_dataout),
    .palette_oam_dataout(palette_oam_dataout),
    .dispstat_debug(dispstat_debug));
  gba_timer_Barch_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e igba_timer (
    .clk100(clk100),
    .gb_on(gbaon),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .rx_savestate_bus(ss_bus), .tx_savestate_bus(ss_drive_6),
    .rx_gb_bus(gb_bus), .tx_gb_bus(n413),
    .irp_timer(irp_timer),
    .timer0_tick(timer0_tick),
    .timer1_tick(timer1_tick),
    .debugout0(timerdebug0),
    .debugout1(timerdebug1),
    .debugout2(timerdebug2),
    .debugout3(timerdebug3));
  gba_cpu_Barch_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e igba_cpu (
    .clk100(clk100),
    .gb_on(gbaon),
    .reset(reset),
    .gb_bus_din(cpu_bus_din),
    .gb_bus_done(cpu_bus_done),
    .wait_cnt_value(reg_waitcnt),
    .wait_cnt_update(waitcnt_written),
    .underclock(underclock),
    .settle(settle),
    .dma_on(dma_on),
    .do_step(step_qualified),
    .dma_new_cycles(dma_new_cycles),
    .dma_first_cycles(dma_first_cycles),
    .dma_dword_cycles(dma_dword_cycles),
    .dma_torom(dma_torom),
    .dma_init_cycles(dma_init_cycles),
    .dma_cycles_adrup(dma_cycles_adrup),
    .irp_in(irpflags),
    .cpu_irp(cpu_irp),
    .new_halt(new_halt),
    .dispstat_debug(dispstat_debug),
    .debug_fifocount(debug_fifocount),
    .timerdebug0(timerdebug0),
    .timerdebug1(timerdebug1),
    .timerdebug2(timerdebug2),
    .timerdebug3(timerdebug3),
    .rx_savestate_bus(ss_bus), .tx_savestate_bus(ss_drive_7),
    .gb_bus_adr(cpu_bus_adr),
    .gb_bus_rnw(cpu_bus_rnw),
    .gb_bus_ena(cpu_bus_ena),
    .gb_bus_acc(cpu_bus_acc),
    .gb_bus_dout(cpu_bus_dout),
    .bus_lowbits(bus_lowbits),
    .pause_safe(esc_igba_cpu_pause_safe ),
    .done(cpu_done),
    .cpu_bus_idle(cpu_bus_idle),
    .pc_in_bios(pc_in_bios),
    .lastread(lastread),
    .jump_out(cpu_jump),
    .new_cycles_out(new_cycles_cpu),
    .new_cycles_valid(new_cycles_valid_cpu),
    .debug_cpu_pc(esc_igba_cpu_debug_cpu_pc ),
    .debug_cpu_mixed(esc_igba_cpu_debug_cpu_mixed ));
  assign n442 = gba_cputurbo | 1'b0;
  assign n443 = n442 | vram_cycle;
  assign n444 = n443 ? 8'b00000001 : new_cycles_cpu;
  assign n446 = gba_cputurbo | 1'b0;
  assign n447 = n446 | vram_cycle;
  assign n448 = n447 ? new_exact_cycle : new_cycles_valid_cpu;
  eprocreg_gba_Barch_0_02d31840e83a19c9c66c10bf0352fcb7140d4722 ireg_irp_ie (
    .clk(clk100),
    .din(reg_irp_ie),
    .rx_proc_bus(gb_bus), .tx_proc_bus(n449),
    .dout(esc_ireg_irp_ie_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_d23319f4b1dea01751c289983544d67d116797a6 ireg_irp_if (
    .clk(clk100),
    .din(irpflags),
    .rx_proc_bus(gb_bus), .tx_proc_bus(n452),
    .dout(esc_ireg_irp_if_dout ),
    .written(if_written),
    .bena());
  eprocreg_gba_Barch_0_5ebd8e44e009e66ade5274adf44da33818f3dc04 ireg_waitcnt (
    .clk(clk100),
    .din(reg_waitcnt),
    .rx_proc_bus(gb_bus), .tx_proc_bus(n456),
    .dout(esc_ireg_waitcnt_dout ),
    .written(waitcnt_written),
    .bena());
  eprocreg_gba_Barch_0_d9c964b5ece6d6c9a43739eb448ac6fca541d399 ireg_iscgb (
    .clk(clk100),
    .din(1'b0),
    .rx_proc_bus(gb_bus), .tx_proc_bus(n460),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_e95e0515ddd47e2ddf308ee866ceb431855271e5 ireg_ime (
    .clk(clk100),
    .din(reg_ime),
    .rx_proc_bus(gb_bus), .tx_proc_bus(n463),
    .dout(esc_ireg_ime_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_d2aa29486c6323c56e76e6e540448a71ce5d3702 ireg_postflg (
    .clk(clk100),
    .din(reg_postflg),
    .rx_proc_bus(gb_bus), .tx_proc_bus(n466),
    .dout(esc_ireg_postflg_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_95fb1901c85367ac6a042960381e385a54833f46 ireg_haltcnt (
    .clk(clk100),
    .din(8'b00000000),
    .rx_proc_bus(gb_bus), .tx_proc_bus(n469),
    .dout(esc_ireg_haltcnt_dout ),
    .written(reg_haltcnt_written),
    .bena());
  eprocreg_gba_Barch_0_29a007425a649abe8949af435dfa2982752db2ac isavestate_irp (
    .clk(clk100),
    .din(irpflags),
    .rx_proc_bus(ss_bus), .tx_proc_bus(ss_drive_8),
    .dout(esc_isavestate_irp_dout ),
    .written(),
    .bena());
  assign n477 = reg_ime[0]; // extract
  assign n482 = ~reg_irp_if;
  assign n483 = irpflags & n482;
  assign n484 = if_written ? n483 : irpflags;
  assign n486 = n484[0]; // extract
  assign n487 = irp_vblank ? 1'b1 : n486;
  assign n490 = n484[1]; // extract
  assign n491 = irp_hblank ? 1'b1 : n490;
  assign n494 = n484[2]; // extract
  assign n495 = irp_lcdstat ? 1'b1 : n494;
  assign n497 = irp_timer[0]; // extract
  assign n499 = n484[3]; // extract
  assign n500 = n497 ? 1'b1 : n499;
  assign n502 = irp_timer[1]; // extract
  assign n504 = n484[4]; // extract
  assign n505 = n502 ? 1'b1 : n504;
  assign n507 = irp_timer[2]; // extract
  assign n509 = n484[5]; // extract
  assign n510 = n507 ? 1'b1 : n509;
  assign n512 = irp_timer[3]; // extract
  assign n514 = n484[6]; // extract
  assign n515 = n512 ? 1'b1 : n514;
  assign n518 = n484[7]; // extract
  assign n519 = irp_serial ? 1'b1 : n518;
  assign n521 = irp_dma[0]; // extract
  assign n523 = n484[8]; // extract
  assign n524 = n521 ? 1'b1 : n523;
  assign n526 = irp_dma[1]; // extract
  assign n528 = n484[9]; // extract
  assign n529 = n526 ? 1'b1 : n528;
  assign n531 = irp_dma[2]; // extract
  assign n533 = n484[10]; // extract
  assign n534 = n531 ? 1'b1 : n533;
  assign n536 = irp_dma[3]; // extract
  assign n538 = n484[11]; // extract
  assign n539 = n536 ? 1'b1 : n538;
  assign n542 = n484[12]; // extract
  assign n543 = irp_joypad ? 1'b1 : n542;
  assign n544 = n484[15:13]; // extract
  assign n545 = irpflags & reg_irp_ie;
  assign n547 = n545 != 16'b0000000000000000;
  assign n548 = reg_ime[0]; // extract
  assign n549 = n548 & n547;
  assign n552 = n549 ? 1'b1 : 1'b0;
  assign n554 = ~loading_savestate;
  assign n555 = n554 & reg_haltcnt_written;
  assign n556 = reg_haltcnt[7]; // extract
  assign n557 = ~n556;
  assign n560 = n557 ? 1'b1 : 1'b0;
  assign n562 = n555 ? n560 : 1'b0;
  assign n564 = gbaon ? n552 : cpu_irp;
  assign n565 = gbaon ? n562 : new_halt;
  assign n566 = {n544, n543, n539, n534, n529, n524, n519, n515, n510, n505, n500, n495, n491, n487};
  assign n567 = gbaon ? n566 : irpflags;
  assign n568 = reset ? cpu_irp : n564;
  assign n569 = reset ? new_halt : n565;
  assign n570 = reset ? savestate_irp : n567;
  assign n576 = ~pause_latched;
  assign n577 = hblank_trigger & n576;
  assign n578 = ~pause_latched;
  assign n579 = vblank_trigger & n578;
  assign n580 = ~pause_latched;
  assign n581 = videodma_start & n580;
  assign n582 = ~pause_latched;
  assign n583 = videodma_stop & n582;
  assign n584 = ~pause_latched;
  assign n585 = n584 ? sound_dma_req : 2'b00;
  assign n588 = ~dma_soon;
  assign n589 = n588 & cpu_pause_safe;
  assign n590 = ~hblank_trigger;
  assign n591 = ~vblank_trigger;
  assign n592 = n591 & n590;
  assign n593 = ~videodma_start;
  assign n594 = n593 & n592;
  assign n596 = sound_dma_req == 2'b00;
  assign n597 = n596 & n594;
  assign n598 = pause_latched | n597;
  assign n599 = n598 & n589;
  assign n600 = ~new_cycles_valid;
  assign n601 = n600 & n599;
  assign n602 = ~new_cycles_valid_cpu;
  assign n603 = n602 & n601;
  assign n604 = n603 ? 1'b1 : 1'b0;
  assign n606 = ~pause_latched;
  assign n607 = gba_step & n606;
  assign n608 = pause_req & pause_boundary;
  assign n609 = ~n608;
  assign n610 = n607 & n609;
  assign n611 = pause_latched & pause_boundary;
  assign n612 = debug_fifocount[30:0];  // trunc
  assign n613 = n612[3:0];  // trunc
  assign n615 = gb_bus[93]; // extract
  assign n616 = gb_bus[92]; // extract
  assign n617 = ~n616;
  assign n618 = n617 & n615;
  assign n619 = gb_bus[91:64]; // extract
  assign n621 = n619 == 28'b0000000000000000000010100000;
  assign n622 = n621 & n618;
  assign n623 = n622 ? 1'b1 : 1'b0;
  assign n626 = gb_bus[93]; // extract
  assign n627 = gb_bus[92]; // extract
  assign n628 = ~n627;
  assign n629 = n628 & n626;
  assign n630 = gb_bus[91:64]; // extract
  assign n632 = n630 == 28'b0000000000000000000010100100;
  assign n633 = n632 & n629;
  assign n634 = n633 ? 1'b1 : 1'b0;
  assign n636 = gb_bus[31:0]; // extract
  assign n640 = ~gba_on;
  assign n641 = ~pause_req;
  assign n642 = n640 | n641;
  assign n643 = ~pause_boundary;
  assign n644 = {29'b0, pause_stable_cycles};  // uext
  assign n646 = $signed(n644) < $signed(32'b00000000000000000000000000000100);
  assign n647 = {29'b0, pause_stable_cycles};  // uext
  assign n649 = n647 + 32'b00000000000000000000000000000001;
  assign n650 = n649[2:0];  // trunc
  assign n652 = n646 ? pause_latched : 1'b1;
  assign n653 = n646 ? n650 : pause_stable_cycles;
  assign n655 = n643 ? 1'b0 : n652;
  assign n657 = n643 ? 3'b000 : n653;
  assign n659 = n642 ? 1'b0 : n655;
  assign n661 = n642 ? 3'b000 : n657;
  assign n669 = cycles_ahead[9:0];  // trunc
  assign n670 = {22'b0, n669};  // uext
  assign n671 = {23'b0, new_cycles};  // uext
  assign n672 = {1'b0, n671};  // uext
  assign n673 = n670 + n672;
  assign n674 = n673[9:0];  // trunc
  assign n675 = new_cycles_valid ? n674 : n669;
  assign n676 = {29'b0, cycles_16_100};  // uext
  assign n678 = $signed(n676) < $signed(32'b00000000000000000000000000000101);
  assign n679 = {29'b0, cycles_16_100};  // uext
  assign n681 = n679 + 32'b00000000000000000000000000000001;
  assign n682 = n681[2:0];  // trunc
  assign n683 = {22'b0, n675};  // uext
  assign n685 = $signed(n683) > $signed(32'b00000000000000000000000000000000);
  assign n686 = {22'b0, n675};  // uext
  assign n688 = n686 - 32'b00000000000000000000000000000001;
  assign n689 = n688[9:0];  // trunc
  assign n692 = n685 ? 1'b0 : 1'b1;
  assign n693 = n685 ? n689 : n675;
  assign n695 = n678 ? n682 : 3'b000;
  assign n697 = n678 ? 1'b0 : n692;
  assign n701 = n678 ? 1'b0 : 1'b1;
  assign n703 = n678 ? n675 : n693;
  assign n704 = {7'b0, n703};  // uext
  assign n706 = gba_lockspeed ? n704 : 17'b00000000000000000;
  assign n707 = ~gbaon;
  assign n708 = {21'b0, ax_cache_init_count};  // uext
  assign n710 = $signed(n708) < $signed(32'b00000000000000000000010000000010);
  assign n711 = {21'b0, ax_cache_init_count};  // uext
  assign n713 = n711 + 32'b00000000000000000000000000000001;
  assign n714 = n713[10:0];  // trunc
  assign n715 = n710 ? n714 : ax_cache_init_count;
  assign n717 = n707 ? 11'b00000000000 : n715;
  assign n718 = {21'b0, ax_cache_init_count};  // uext
  assign n720 = n718 == 32'b00000000000000000000010000000010;
  assign n722 = 1'b1 & n720;
  assign n723 = ~sleep_savestate;
  assign n724 = n723 & n722;
  assign n725 = ~sleep_cheats;
  assign n726 = n725 & n724;
  assign n727 = ~sleep_rewind;
  assign n728 = n727 & n726;
  assign n729 = ~gba_lockspeed;
  assign n730 = n729 | gba_cputurbo;
  assign n732 = cycles_ahead[15:0];  // trunc
  assign n733 = $unsigned(n732) < $unsigned(cycleprecalc);
  assign n734 = n730 | n733;
  assign n735 = n734 & n728;
  assign n738 = n735 ? 1'b1 : 1'b0;
  assign n740 = ~gba_lockspeed;
  assign n741 = ~gbaon;
  assign n742 = n740 | n741;
  assign n744 = n1095 + 32'b00000000000000000000000000000001;
  assign n745 = new_missing ? n744 : n1095;
  assign n747 = n742 ? 32'b00000000000000000000000000000000 : n745;
  assign n748 = {11'b0, bench_slow};  // uext
  assign n750 = $signed(n748) < $signed(32'b00000000000110011011011101111111);
  assign n751 = {11'b0, bench_slow};  // uext
  assign n753 = n751 + 32'b00000000000000000000000000000001;
  assign n754 = n753[20:0];  // trunc
  assign n755 = n750 ? n754 : bench_slow;
  assign n756 = {11'b0, bench_slow};  // uext
  assign n758 = n756 == 32'b00000000000110011011011101111111;
  assign n759 = {24'b0, new_cycles};  // uext
  assign n760 = cyclesvsync + n759;
  assign n761 = new_cycles_valid ? n760 : cyclesvsync;
  assign n764 = n758 ? 32'b00000000000000000000000000000000 : n761;
  assign n766 = n758 ? 21'b000000000000000000000 : n755;
  assign n782 = {23'b0, pixel_out_2x};  // uext
  assign n784 = $signed(n782) / $signed(32'b00000000000000000000000000000010); // sdiv
  assign n785 = n784[7:0];  // trunc
  assign n786 = {23'b0, pixel_out_2x};  // uext
  assign n787 = n786[0]; // extract
  assign n788 = {31'b0, n787};  // uext
  assign n790 = n788 == 32'b00000000000000000000000000000000;
  assign n791 = pixel_write_data[17:0]; // extract
  assign n792 = n790 ? esc_igba_gpu_pixel_out_data  : n791;
  assign n793 = pixel_write_data[35:18]; // extract
  assign n794 = n790 ? n793 : esc_igba_gpu_pixel_out_data ;
  assign n797 = n790 ? 1'b0 : 1'b1;
  assign n799 = {n794, n792};
  assign n802 = esc_igba_gpu_pixel_out_we  ? n797 : 1'b0;
  assign n804 = {23'b0, pixel2_out_x};  // uext
  assign n806 = $signed(n804) / $signed(32'b00000000000000000000000000000010); // sdiv
  assign n807 = n806[7:0];  // trunc
  assign n808 = {23'b0, pixel2_out_x};  // uext
  assign n809 = n808[0]; // extract
  assign n810 = {31'b0, n809};  // uext
  assign n812 = n810 == 32'b00000000000000000000000000000000;
  assign n813 = pixel2_write_data[17:0]; // extract
  assign n814 = n812 ? pixel2_out_data : n813;
  assign n815 = pixel2_write_data[35:18]; // extract
  assign n816 = n812 ? n815 : pixel2_out_data;
  assign n819 = n812 ? 1'b0 : 1'b1;
  assign n821 = {n816, n814};
  assign n824 = pixel2_out_we ? n819 : 1'b0;
  syncramdual_Brtl_Lmem_36_8 ilinebuffer_hd0 (
    .clk(clk100),
    .addr_a(pixel_write_addr),
    .datain_a(pixel_write_data),
    .we_a(pixel_write_ena),
    .re_a(1'b0),
    .addr_b(pixelpos),
    .datain_b(36'b000000000000000000000000000000000000),
    .we_b(1'b0),
    .re_b(1'b1),
    .dataout_a(),
    .dataout_b(linebuffer_data));
  syncramdual_Brtl_Lmem_36_8 ilinebuffer_hd1 (
    .clk(clk100),
    .addr_a(pixel2_write_addr),
    .datain_a(pixel2_write_data),
    .we_a(pixel2_write_ena),
    .re_a(1'b0),
    .addr_b(pixelpos2),
    .datain_b(36'b000000000000000000000000000000000000),
    .we_b(1'b0),
    .re_b(1'b1),
    .dataout_a(),
    .dataout_b(linebuffer2_data));
  assign n846 = newframe_sreg[1:0]; // extract
  assign n847 = {n846, largeimg_newframe};
  assign n848 = newframe_sreg[2:1]; // extract
  assign n850 = n848 == 2'b01;
  assign n851 = {30'b0, frameoffset};  // uext
  assign n853 = $signed(n851) * $signed(32'b00000000010000000000000000000000); // smul
  assign n855 = 32'b00111000000000000000000000000000 + n853;
  assign n856 = n855[30:0];  // trunc
  assign n857 = {1'b0, n856};  // uext
  assign n859 = {24'b0, pixel_out_y_1};  // uext
  assign n860 = {24'b0, esc_igba_gpu_pixel_out_y };  // uext
  assign n861 = n859 != n860;
  assign n862 = pixel_write_ena & n861;
  assign n863 = hdmode2x_bg | hdmode2x_obj;
  assign n864 = n863 & n862;
  assign n865 = {24'b0, esc_igba_gpu_pixel_out_y };  // uext
  assign n867 = $signed(n865) * $signed(32'b00000000000000000000010000000000); // smul
  assign n868 = n867[17:0];  // trunc
  assign n869 = {24'b0, esc_igba_gpu_pixel_out_y };  // uext
  assign n871 = n869 == 32'b00000000000000000000000000000000;
  assign n872 = {30'b0, current_frame};  // uext
  assign n874 = $signed(n872) < $signed(32'b00000000000000000000000000000010);
  assign n875 = {30'b0, current_frame};  // uext
  assign n877 = n875 + 32'b00000000000000000000000000000001;
  assign n878 = n877[1:0];  // trunc
  assign n880 = n874 ? n878 : 2'b00;
  assign n881 = n891 ? n880 : current_frame;
  assign n882 = n892 ? current_frame : frameoffset;
  assign n884 = n864 ? 2'b01 : state;
  assign n885 = n864 ? esc_igba_gpu_pixel_out_y  : pixel_out_y_1;
  assign n887 = n864 ? 8'b00000000 : pixelpos;
  assign n889 = n864 ? 8'b00000000 : pixelpos2;
  assign n890 = n864 ? n868 : pixeladdress;
  assign n891 = n871 & n864;
  assign n892 = n871 & n864;
  assign n894 = state == 2'b00;
  assign n896 = state == 2'b01;
  assign n897 = largeimg_out_done | firstpixel;
  assign n898 = {30'b0, pixelcnt};  // uext
  assign n900 = n898 == 32'b00000000000000000000000000000000;
  assign n901 = {24'b0, pixelpos};  // uext
  assign n903 = n901 + 32'b00000000000000000000000000000001;
  assign n904 = n903[7:0];  // trunc
  assign n905 = {24'b0, pixelpos2};  // uext
  assign n907 = n905 + 32'b00000000000000000000000000000001;
  assign n908 = n907[7:0];  // trunc
  assign n909 = {24'b0, pixelpos2};  // uext
  assign n911 = $signed(n909) < $signed(32'b00000000000000000000000011101111);
  assign n912 = {14'b0, pixeladdress};  // uext
  assign n914 = n912 + 32'b00000000000000000000000000000010;
  assign n915 = n914[17:0];  // trunc
  assign n917 = n911 ? state : 2'b00;
  assign n918 = n911 ? n915 : pixeladdress;
  assign n919 = n900 ? state : n917;
  assign n920 = n1015 ? n904 : pixelpos;
  assign n921 = n900 ? pixelpos2 : n908;
  assign n924 = n900 ? 2'b01 : 2'b00;
  assign n925 = n900 ? pixeladdress : n918;
  assign n926 = {14'b0, pixeladdress};  // uext
  assign n927 = {30'b0, current_frame};  // uext
  assign n929 = $signed(n927) * $signed(32'b00000000000100000000000000000000); // smul
  assign n930 = n926 + n929;
  assign n931 = n930[30:0];  // trunc
  assign n932 = n931[24:0];  // trunc
  assign n934 = {1'b1, n932};
  assign n935 = linebuffer_data[5:0]; // extract
  assign n937 = {8'b00000000, n935};
  assign n938 = linebuffer_data[5:4]; // extract
  assign n939 = {n937, n938};
  assign n940 = linebuffer_data[11:6]; // extract
  assign n941 = {n939, n940};
  assign n942 = linebuffer_data[11:10]; // extract
  assign n943 = {n941, n942};
  assign n944 = linebuffer_data[17:12]; // extract
  assign n945 = {n943, n944};
  assign n946 = linebuffer_data[17:16]; // extract
  assign n947 = {n945, n946};
  assign n948 = linebuffer_data[23:18]; // extract
  assign n950 = {8'b00000000, n948};
  assign n951 = linebuffer_data[23:22]; // extract
  assign n952 = {n950, n951};
  assign n953 = linebuffer_data[29:24]; // extract
  assign n954 = {n952, n953};
  assign n955 = linebuffer_data[29:28]; // extract
  assign n956 = {n954, n955};
  assign n957 = linebuffer_data[35:30]; // extract
  assign n958 = {n956, n957};
  assign n959 = linebuffer_data[35:34]; // extract
  assign n960 = {n958, n959};
  assign n962 = pixelcnt == 2'b00;
  assign n963 = {14'b0, pixeladdress};  // uext
  assign n965 = n963 + 32'b00000000000000000000001000000000;
  assign n966 = {30'b0, current_frame};  // uext
  assign n968 = $signed(n966) * $signed(32'b00000000000100000000000000000000); // smul
  assign n969 = n965 + n968;
  assign n970 = n969[30:0];  // trunc
  assign n971 = n970[24:0];  // trunc
  assign n973 = {1'b1, n971};
  assign n974 = linebuffer2_data[5:0]; // extract
  assign n976 = {8'b00000000, n974};
  assign n977 = linebuffer2_data[5:4]; // extract
  assign n978 = {n976, n977};
  assign n979 = linebuffer2_data[11:6]; // extract
  assign n980 = {n978, n979};
  assign n981 = linebuffer2_data[11:10]; // extract
  assign n982 = {n980, n981};
  assign n983 = linebuffer2_data[17:12]; // extract
  assign n984 = {n982, n983};
  assign n985 = linebuffer2_data[17:16]; // extract
  assign n986 = {n984, n985};
  assign n987 = linebuffer2_data[23:18]; // extract
  assign n989 = {8'b00000000, n987};
  assign n990 = linebuffer2_data[23:22]; // extract
  assign n991 = {n989, n990};
  assign n992 = linebuffer2_data[29:24]; // extract
  assign n993 = {n991, n992};
  assign n994 = linebuffer2_data[29:28]; // extract
  assign n995 = {n993, n994};
  assign n996 = linebuffer2_data[35:30]; // extract
  assign n997 = {n995, n996};
  assign n998 = linebuffer2_data[35:34]; // extract
  assign n999 = {n997, n998};
  assign n1001 = pixelcnt == 2'b01;
  assign n1002 = {n1001, n962};
  always @*
    case (n1002)
      2'b10: n1003 = n973;
      2'b01: n1003 = n934;
      default: n1003 = n1102;
    endcase
  assign n1004 = n1103[31:0]; // extract
  always @*
    case (n1002)
      2'b10: n1005 = n986;
      2'b01: n1005 = n947;
      default: n1005 = n1004;
    endcase
  assign n1006 = n1103[63:32]; // extract
  always @*
    case (n1002)
      2'b10: n1007 = n999;
      2'b01: n1007 = n960;
      default: n1007 = n1006;
    endcase
  assign n1008 = n897 ? n1003 : n1102;
  assign n1009 = {n1007, n1005};
  assign n1010 = n897 ? n1009 : n1103;
  assign n1013 = n897 ? 1'b1 : 1'b0;
  assign n1014 = n897 ? n919 : state;
  assign n1015 = n900 & n897;
  assign n1016 = n897 ? n921 : pixelpos2;
  assign n1017 = n897 ? n924 : pixelcnt;
  assign n1018 = n897 ? n925 : pixeladdress;
  assign n1020 = state == 2'b10;
  assign n1021 = {n1020, n896, n894};
  always @*
    case (n1021)
      3'b100: n1023 = n1008;
      3'b010: n1023 = n1102;
      3'b001: n1023 = n1102;
      default: n1023 = 26'bX;
    endcase
  always @*
    case (n1021)
      3'b100: n1025 = n1010;
      3'b010: n1025 = n1103;
      3'b001: n1025 = n1103;
      default: n1025 = 64'bX;
    endcase
  always @*
    case (n1021)
      3'b100: n1028 = n1013;
      3'b010: n1028 = 1'b0;
      3'b001: n1028 = 1'b0;
      default: n1028 = 1'bX;
    endcase
  always @*
    case (n1021)
      3'b100: n1032 = n1014;
      3'b010: n1032 = 2'b10;
      3'b001: n1032 = n884;
      default: n1032 = 2'bX;
    endcase
  always @*
    case (n1021)
      3'b100: n1034 = pixel_out_y_1;
      3'b010: n1034 = pixel_out_y_1;
      3'b001: n1034 = n885;
      default: n1034 = 8'bX;
    endcase
  always @*
    case (n1021)
      3'b100: n1036 = n920;
      3'b010: n1036 = pixelpos;
      3'b001: n1036 = n887;
      default: n1036 = 8'bX;
    endcase
  always @*
    case (n1021)
      3'b100: n1038 = n1016;
      3'b010: n1038 = pixelpos2;
      3'b001: n1038 = n889;
      default: n1038 = 8'bX;
    endcase
  always @*
    case (n1021)
      3'b100: n1040 = n1017;
      3'b010: n1040 = pixelcnt;
      3'b001: n1040 = pixelcnt;
      default: n1040 = 2'bX;
    endcase
  always @*
    case (n1021)
      3'b100: n1044 = 1'b0;
      3'b010: n1044 = 1'b1;
      3'b001: n1044 = firstpixel;
      default: n1044 = 1'bX;
    endcase
  always @*
    case (n1021)
      3'b100: n1046 = n1018;
      3'b010: n1046 = pixeladdress;
      3'b001: n1046 = n890;
      default: n1046 = 18'bX;
    endcase
  always @*
    case (n1021)
      3'b100: n1048 = current_frame;
      3'b010: n1048 = current_frame;
      3'b001: n1048 = n881;
      default: n1048 = 2'bX;
    endcase
  always @*
    case (n1021)
      3'b100: n1050 = frameoffset;
      3'b010: n1050 = frameoffset;
      3'b001: n1050 = n882;
      default: n1050 = 2'bX;
    endcase
  assign n1078 = n196 | n198;
  assign n1079 = n1078 | n201;
  assign n1080 = n1079 | n275;
  assign n1081 = n1080 | n322;
  assign n1082 = n1081 | n356;
  assign n1083 = n1082 | n377;
  assign n1084 = n1083 | n385;
  assign n1085 = n1084 | n413;
  assign n1086 = n1085 | n449;
  assign n1087 = n1086 | n452;
  assign n1088 = n1087 | n456;
  assign n1089 = n1088 | n460;
  assign n1090 = n1089 | n463;
  assign n1091 = n1090 | n466;
  assign n1092 = n1091 | n469;
  assign n1094 = {15'b000000000000000, n477, irpflags};
  always @(posedge clk100)
    n1095 <= n747;
  assign n1096 = n758 ? cyclesvsync : n1097;
  always @(posedge clk100)
    n1097 <= n1096;
  assign n1098 = n256 ? mem_bus_din : n1099;
  always @(posedge clk100)
    n1099 <= n1098;
  assign n1100 = n850 ? n857 : n1101;
  always @(posedge clk100)
    n1101 <= n1100;
  initial
    n1101 = 32'b00111000000000000000000000000000;
  always @(posedge clk100)
    n1102 <= n1023;
  initial
    n1102 = 26'b00000000000000000000000000;
  always @(posedge clk100)
    n1103 <= n1025;
  always @(posedge clk100)
    n1104 <= n1028;
  initial
    n1104 = 1'b0;
  always @(posedge clk100)
    n1105 <= n259;
  initial
    n1105 = 1'b0;
  always @(posedge clk100)
    n1106 <= n249;
  always @(posedge clk100)
    n1107 <= n250;
  always @(posedge clk100)
    n1108 <= n252;
  always @(posedge clk100)
    n1109 <= n254;
  always @(posedge clk100)
    n1110 <= n255;
  always @(posedge clk100)
    n1111 <= n717;
  initial
    n1111 = 11'b00000000000;
  always @(posedge clk100)
    n1112 <= gba_on;
  initial
    n1112 = 1'b0;
  always @(posedge clk100)
    n1113 <= n738;
  initial
    n1113 = 1'b0;
  always @(posedge clk100)
    n1114 <= n659;
  initial
    n1114 = 1'b0;
  always @(posedge clk100)
    n1115 <= n661;
  initial
    n1115 = 3'b000;
  always @(posedge clk100)
    n1116 <= n568;
  initial
    n1116 = 1'b0;
  always @(posedge clk100)
    n1117 <= n569;
  initial
    n1117 = 1'b0;
  always @(posedge clk100)
    n1118 <= n224;
  initial
    n1118 = 1'b0;
  always @(posedge clk100)
    n1119 <= n311;
  always @(posedge clk100)
    n1120 <= n570;
  initial
    n1120 = 16'b0000000000000000;
  always @(posedge clk100)
    n1121 <= n706;
  initial
    n1121 = 17'b00000000000000000;
  always @(posedge clk100)
    n1122 <= n695;
  initial
    n1122 = 3'b000;
  always @(posedge clk100)
    n1123 <= n697;
  initial
    n1123 = 1'b0;
  always @(posedge clk100)
    n1124 <= n701;
  initial
    n1124 = 1'b0;
  always @(posedge clk100)
    n1125 <= n764;
  initial
    n1125 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n1126 <= n766;
  initial
    n1126 = 21'b000000000000000000000;
  assign n1127 = esc_igba_gpu_pixel_out_we  ? n785 : pixel_write_addr;
  always @(posedge clk100)
    n1128 <= n1127;
  assign n1129 = esc_igba_gpu_pixel_out_we  ? n799 : pixel_write_data;
  always @(posedge clk100)
    n1130 <= n1129;
  always @(posedge clk100)
    n1131 <= n802;
  initial
    n1131 = 1'b0;
  assign n1132 = pixel2_out_we ? n807 : pixel2_write_addr;
  always @(posedge clk100)
    n1133 <= n1132;
  assign n1134 = pixel2_out_we ? n821 : pixel2_write_data;
  always @(posedge clk100)
    n1135 <= n1134;
  always @(posedge clk100)
    n1136 <= n824;
  initial
    n1136 = 1'b0;
  always @(posedge clk100)
    n1137 <= n1032;
  initial
    n1137 = 2'b00;
  always @(posedge clk100)
    n1138 <= n1034;
  initial
    n1138 = 8'b00000000;
  always @(posedge clk100)
    n1139 <= n1036;
  initial
    n1139 = 8'b00000000;
  always @(posedge clk100)
    n1140 <= n1038;
  initial
    n1140 = 8'b00000000;
  always @(posedge clk100)
    n1141 <= n1040;
  initial
    n1141 = 2'b00;
  always @(posedge clk100)
    n1142 <= n1044;
  initial
    n1142 = 1'b0;
  always @(posedge clk100)
    n1143 <= n1046;
  always @(posedge clk100)
    n1144 <= n847;
  initial
    n1144 = 3'b000;
  always @(posedge clk100)
    n1145 <= n1048;
  initial
    n1145 = 2'b00;
  always @(posedge clk100)
    n1146 <= n1050;
  initial
    n1146 = 2'b00;
  initial n1095 = 0;
  initial n1097 = 0;
  initial n1099 = 0;
  initial n1103 = 0;
  initial n1106 = 0;
  initial n1107 = 0;
  initial n1108 = 0;
  initial n1109 = 0;
  initial n1110 = 0;
  initial n1119 = 0;
  initial n1128 = 0;
  initial n1130 = 0;
  initial n1133 = 0;
  initial n1135 = 0;
  initial n1143 = 0;
endmodule
