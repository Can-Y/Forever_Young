// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module system_bios_ddr_experimental
  (input  clk_sys,
   input  [31:0] bios_ddr_base,
   input  bios_ddr_invalidate,
   input  bios_ddr_fault_clear,
   output bios_ddr_invalidate_ready,
   output bios_ddr_busy,
   output bios_ddr_freeze,
   output bios_ddr_fault,
   output bios_ddr_arvalid,
   input  bios_ddr_arready,
   output [31:0] bios_ddr_araddr,
   input  bios_ddr_rvalid,
   output bios_ddr_rready,
   input  [63:0] bios_ddr_rdata,
   input  [1:0] bios_ddr_rresp,
   input  bios_ddr_rlast,
   input  ce_cpu,
   input  ce_vdp,
   input  ce_pix,
   input  ce_sp,
   input  turbo,
   input  gg,
   input  ggres,
   input  systeme,
   input  bios_en,
   input  ext_bios_sel,
   input  ext_bios_loaded,
   input  gg_bios_en,
   input  ext_gg_bios_loaded,
   input  GG_BIOSWEN,
   input  GG_EN,
   input  [128:0] GG_CODE,
   input  GG_RESET,
   output GG_AVAIL,
   input  gg_link_en,
   input  [6:0] gg_link_in,
   output [6:0] gg_link_out,
   input  RESET_n,
   output rom_rd,
   output [23:0] rom_a,
   input  [7:0] rom_do,
   input  j1_up,
   input  j1_down,
   input  j1_left,
   input  j1_right,
   input  j1_tl,
   input  j1_tr,
   input  j1_th,
   input  j1_start,
   input  j1_coin,
   input  j1_a3,
   input  j2_up,
   input  j2_down,
   input  j2_left,
   input  j2_right,
   input  j2_tl,
   input  j2_tr,
   input  j2_th,
   input  j2_start,
   input  j2_coin,
   input  j2_a3,
   input  pause,
   input  soft_reset,
   input  [1:0] E0Type,
   input  E1Use,
   input  E2Use,
   input  [7:0] E0,
   input  [7:0] F2,
   input  [7:0] F3,
   input  has_paddle,
   input  has_pedal,
   input  [7:0] paddle,
   input  [7:0] paddle2,
   input  [7:0] pedal,
   input  sc3000_en,
   input  sc_multicart_en,
   input  sc_megacart_en,
   input  [1:0] sc_cart_ram,
   input  sk1100_en,
   output [2:0] sk1100_row_sel,
   input  [11:0] sk1100_row_data,
   output j1_tr_out,
   output j1_th_out,
   output j2_tr_out,
   output j2_th_out,
   input  [8:0] x,
   input  [8:0] y,
   input  [7:0] vcounter_cpu,
   output [11:0] color,
   input  palettemode,
   output mask_column,
   input  black_column,
   output smode_M1,
   output smode_M2,
   output smode_M3,
   output smode_M4,
   input  ysj_quirk,
   input  pal,
   input  region,
   input  mapper_lock,
   input  mapper_codies_force,
   input  mapper_dahjee_a_force,
   input  mapper_linear_force,
   input  mapper_zemina_force,
   input  mapper_evolution_force,
   output evolution_gg_active,
   output evolution_active,
   output mapper_eeprom_out,
   input  [1:0] vdp_enables,
   input  [1:0] psg_enables,
   output [15:0] audioL,
   output [15:0] audioR,
   input  fm_ena,
   input  dbr,
   input  sp64,
   output [13:0] ram_a,
   output [7:0] ram_d,
   output ram_we,
   input  [7:0] ram_q,
   output [14:0] nvram_a,
   output [7:0] nvram_d,
   output nvram_we,
   input  [7:0] nvram_q,
   input  [1:0] encrypt,
   output [12:0] key_a,
   input  [7:0] key_d,
   input  ROMCL,
   input  [24:0] ROMAD,
   input  [7:0] ROMDT,
   input  ROMEN,
   input  BIOSWEN,
   output [229:0] z80_reg_out,
   input  [229:0] z80_dir,
   input  z80_set,
   output [127:0] vdp_regs_out,
   input  [127:0] vdp_regs_in,
   input  vdp_regs_set,
   output [383:0] vdp_cram_out,
   input  ss_cram_wr,
   input  [4:0] ss_cram_A,
   input  [11:0] ss_cram_D,
   input  ss_vram_en,
   input  [14:0] ss_vram_A,
   output [7:0] ss_vram_D,
   input  ss_vram_WE,
   input  [14:0] ss_vram_WA,
   input  [7:0] ss_vram_WD,
   output [55:0] psg_out,
   input  [55:0] psg_in,
   input  psg_set,
   output [95:0] psg_ext_out,
   output [95:0] psg2_ext_out,
   input  [95:0] psg_ext_in,
   input  [95:0] psg2_ext_in,
   output [3:0] psg_div_out,
   input  [3:0] psg_div_in,
   output [10:0] audio_control_out,
   input  [10:0] audio_control_in,
   output audio_quiescent,
   output audio_phase_out,
   input  audio_phase_in,
   input  audio_phase_set,
   input  audio_ext_set,
   output [63:0] mapper_out,
   input  [63:0] mapper_in,
   input  mapper_set,
   output [159:0] evolution_ss_out,
   input  [95:0] evolution_ss_in,
   input  evolution_ss_set,
   output [63:0] eeprom_ss_out,
   input  [63:0] eeprom_ss_in,
   input  eeprom_ss_set,
   output z80_m1_n,
   output z80_mreq_n,
   output [1:0] z80_iset,
   output [127:0] vdp2_regs_out,
   input  [127:0] vdp2_regs_in,
   input  vdp2_regs_set,
   output [383:0] vdp2_cram_out,
   input  ss_cram2_wr,
   input  [4:0] ss_cram2_A,
   input  [11:0] ss_cram2_D,
   input  ss_vram2_en,
   input  [14:0] ss_vram2_A,
   output [7:0] ss_vram2_D,
   input  ss_vram2_WE,
   input  [14:0] ss_vram2_WA,
   input  [7:0] ss_vram2_WD,
   output [55:0] psg2_out,
   input  [55:0] psg2_in,
   input  psg2_set,
   output [31:0] io_state_out,
   input  [31:0] io_state_in,
   input  io_state_set,
   input  se_pause,
   input  [7:0] fm_state_addr,
   input  fm_state_read,
   input  fm_state_write,
   input  [31:0] fm_state_wdata,
   output [31:0] fm_state_rdata,
   output fm_initialized,
   input  fm_legacy_reset,
   input  fm_initialization_run,
   input  ss_freeze);
  wire [3:0] psg_div1;
  wire psg_quiet1;
  wire psg_quiet2;
  wire rd_n;
  wire wr_n;
  wire irq_n;
  wire iorq_n;
  wire m1_n;
  wire mreq_n;
  wire [1:0] z80_iset_int;
  wire [15:0] a;
  wire [7:0] d_in;
  wire [7:0] memory_d_out;
  wire [7:0] d_out;
  wire ce_z80;
  wire vdp_rd_n;
  wire vdp_wr_n;
  wire [7:0] vdp_d_out;
  wire vdp_irq_n;
  wire [11:0] vdp_color;
  wire vdp2_rd_n;
  wire vdp2_wr_n;
  wire [7:0] vdp2_d_out;
  wire vdp2_irq_n;
  wire [11:0] vdp2_color;
  wire vdp2_y1;
  wire ctl_wr_n;
  wire io_rd_n;
  wire io_wr_n;
  wire [7:0] io_d_out;
  wire ram_wr;
  wire [7:0] ram_d_out;
  wire vram_wr;
  wire vram2_wr;
  wire [7:0] boot_rom_d_out;
  wire [7:0] ext_bios_d_out;
  wire [7:0] active_bios_d_out;
  wire [7:0] ext_gg_bios_d_out;
  wire [13:0] ext_gg_bios_addr;
  wire ext_gg_bios_wren;
  wire [21:0] rom_a_i;
  wire [7:0] evolution_bank61;
  wire [7:0] evolution_bank62;
  wire [7:0] evolution_game_bank61;
  wire [7:0] evolution_game_bank62;
  wire [7:0] evolution_prev_game_bank61;
  wire [7:0] evolution_prev_game_bank62;
  wire [7:0] evolution_3ffe;
  wire [7:0] evolution_8c;
  wire [7:0] evolution_cd;
  wire [7:0] evolution_63;
  wire [7:0] evolution_88;
  wire [7:0] evolution_8d;
  wire [7:0] evolution_8e;
  wire [7:0] evolution_8f;
  wire evolution_game_launch;
  wire evolution_menu_mode;
  wire evolution_gg_mode;
  wire effective_vdp_gg;
  wire effective_gg;
  wire [15:0] evolution_launch_fetch_addr;
  wire mapper_evolution;
  wire bootloader_n;
  wire [2:0] media_control;
  wire cart_precedence;
  wire cart_memory_selected;
  wire dahjee_cart_access;
  wire [31:0] io_state_out_i;
  wire active_bios;
  wire [7:0] irom_d_out;
  wire [7:0] bank0;
  wire [7:0] bank1;
  wire [7:0] bank2;
  wire [7:0] bank3;
  wire vdp_se_bank;
  wire vdp2_se_bank;
  wire vdp_cpu_bank;
  wire [127:0] vdp2_regs_out_i;
  wire [383:0] vdp2_cram_out_i;
  wire [7:0] vdp2_vram_d_i;
  wire [55:0] psg2_out_i;
  wire [3:0] rom_bank;
  wire psg_disable;
  wire [10:0] psg_outl;
  wire [10:0] psg_outr;
  wire [7:0] psg_mux;
  wire psg_wr_n;
  wire bal_wr_n;
  wire [10:0] psg2_outl;
  wire [10:0] psg2_outr;
  wire psg2_wr_n;
  wire [13:0] fm_out;
  wire [12:0] fm_gated;
  wire fm_a;
  wire [7:0] fm_d;
  wire [31:0] fm_local_rdata;
  wire [31:0] fm_wrapper_rdata;
  wire fm_wr_n;
  wire [12:0] mix_inl;
  wire [12:0] mix_inr;
  wire [12:0] mix2_inl;
  wire [12:0] mix2_inr;
  wire [2:0] det_d;
  wire det_wr_n;
  wire hl;
  wire [6:0] sc_multicart_page;
  wire io_cycle;
  wire evolution_io_port;
  wire io_upper_port;
  wire io_sms_port;
  wire io_gg_port;
  wire io_gg_data_port;
  wire io_systeme_port;
  wire io_sc_mode;
  wire io_sc_ppi_port;
  wire io_sc_legacy_port;
  wire io_sc_mc_port;
  wire nvram_wr;
  wire nvram_e;
  wire nvram_ex;
  wire nvram_p;
  wire nvram_cme;
  wire [7:0] nvram_d_out;
  wire lock_mapper_b;
  wire mapper_codies;
  wire mapper_codies_lock;
  wire mapper_4pak;
  wire [7:0] pak4_reg2;
  wire mapper_manual_force;
  wire sega_mapper_write_seen;
  wire [7:0] rom_size_pages;
  wire [31:0] rom_crc32;
  wire detect_zemina_static;
  wire detect_codies_static;
  wire detect_castle;
  wire detect_linear;
  wire detect_wonderkid;
  wire detect_sega_locked;
  wire mapper_janggun;
  wire mapper_castle;
  wire mapper_nemesis_auto;
  wire mapper_wonderkid;
  wire mapper_linear;
  wire mapper_sega_locked;
  wire mapper_dahjee_a;
  wire mapper_eeprom;
  wire use_zem;
  wire [7:0] nem_bank0;
  wire eeprom_enabled;
  wire [7:0] eeprom_d_out;
  wire [6:0] eeprom_nvram_a;
  wire [7:0] eeprom_nvram_di;
  wire eeprom_nvram_we;
  wire eeprom_bus_active;
  wire eeprom_soft_reset;
  wire [63:0] eeprom_ss_out_i;
  wire [7:0] mc8123_d_out;
  wire [7:0] segadect2_d_out;
  wire genie;
  wire [7:0] genie_do;
  wire [7:0] genie_di;
  wire gg_link_nmi_n;
  wire [5:0] jang_bank1;
  wire [5:0] jang_bank2;
  wire [5:0] jang_bank3;
  wire [5:0] jang_bank4;
  wire jang_rev1;
  wire jang_rev2;
  wire jang_rev3;
  wire jang_rev4;
  wire janggun_reverse_active;
  wire \mapper_detect_inst.detect_dahjee_a_o ;
  wire n86;
  wire n87;
  wire n88;
  wire n89;
  wire n90;
  wire [31:0] n92;
  wire n94;
  wire [31:0] n96;
  wire n98;
  wire n99;
  wire n100;
  wire n101;
  wire n102;
  wire [159:0] \evolution_mapper_inst.ss_out ;
  wire \gamegenie.available ;
  wire n121;
  wire [7:0] n125;
  wire \z80_inst.rfsh_n ;
  wire \z80_inst.halt_n ;
  wire \z80_inst.busak_n ;
  localparam n126 = 1'b1;
  wire n127;
  wire n128;
  localparam n129 = 1'b1;
  localparam n135 = 1'b0;
  wire \vdp_inst.y1 ;
  wire \vdp_inst.mask_column ;
  wire \vdp_inst.smode_m1 ;
  wire \vdp_inst.smode_m2 ;
  wire \vdp_inst.smode_m3 ;
  wire \vdp_inst.smode_m4 ;
  wire [127:0] \vdp_inst.ss_regs_out ;
  wire [383:0] \vdp_inst.ss_cram_out ;
  wire [7:0] \vdp_inst.ss_vram_d ;
  wire n140;
  wire [5:0] n142;
  wire [7:0] n143;
  wire \vdp2_inst.mask_column ;
  wire \vdp2_inst.smode_m1 ;
  wire \vdp2_inst.smode_m2 ;
  wire \vdp2_inst.smode_m3 ;
  wire \vdp2_inst.smode_m4 ;
  localparam n154 = 1'b0;
  localparam n155 = 1'b0;
  localparam n156 = 1'b0;
  wire [5:0] n158;
  wire [7:0] n159;
  wire \psg_inst.ready ;
  wire [55:0] \psg_inst.ss_out ;
  wire [95:0] \psg_inst.ss_ext_out ;
  wire n166;
  wire \psg2_inst.ready ;
  wire [95:0] \psg2_inst.ss_ext_out ;
  wire [3:0] \psg2_inst.ss_div_out ;
  wire n173;
  wire n178;
  wire \fm.xout ;
  wire \fm.ss_initialized ;
  localparam n181 = 1'b0;
  localparam n182 = 1'b0;
  wire n183;
  wire n184;
  wire n186;
  wire n187;
  wire n193;
  wire n194;
  wire n195;
  wire n197;
  wire n198;
  wire n199;
  wire [7:0] n200;
  wire n201;
  wire n202;
  wire n203;
  wire n204;
  wire n205;
  wire [7:0] n206;
  wire n207;
  wire [7:0] n208;
  wire n210;
  wire [7:0] n212;
  wire [31:0] n216;
  wire n220;
  wire n222;
  wire n223;
  wire [30:0] n225;
  wire [31:0] n226;
  wire [31:0] n228;
  wire n233;
  wire n234;
  wire n235;
  wire n236;
  wire n237;
  wire [12:0] n238;
  wire [12:0] n239;
  wire n240;
  wire n241;
  wire n242;
  wire [12:0] n243;
  wire n244;
  wire n245;
  wire n246;
  wire n247;
  wire n248;
  wire n249;
  wire n250;
  wire n251;
  wire n252;
  wire n253;
  wire n254;
  wire n255;
  wire n256;
  wire [12:0] n257;
  wire n259;
  wire n260;
  wire n261;
  wire n262;
  wire n263;
  wire n264;
  wire n265;
  wire n266;
  wire n267;
  wire n268;
  wire n269;
  wire n270;
  wire n273;
  wire n274;
  wire [12:0] n275;
  wire n276;
  wire [11:0] n277;
  wire [12:0] n279;
  wire n281;
  wire n282;
  wire [12:0] n283;
  wire n284;
  wire [11:0] n285;
  wire [12:0] n287;
  wire n289;
  wire [12:0] n290;
  wire n291;
  wire [11:0] n292;
  wire [12:0] n294;
  wire [12:0] n295;
  wire n297;
  wire [12:0] n298;
  wire n299;
  wire [11:0] n300;
  wire [12:0] n302;
  wire [12:0] n303;
  wire [10:0] n304;
  wire n305;
  wire n306;
  wire n307;
  wire [15:0] \mix.audio_l ;
  wire [15:0] \mix.audio_r ;
  wire \mix.ss_phase_out ;
  wire [15:0] n309;
  wire [15:0] n311;
  wire [15:0] n313;
  wire [15:0] n315;
  wire \io_inst.vdp1_bank ;
  wire \io_inst.vdp2_bank ;
  wire \io_inst.vdp_cpu_bank ;
  wire [3:0] \io_inst.rom_bank ;
  wire \io_inst.j1_tr_out ;
  wire \io_inst.j1_th_out ;
  wire \io_inst.j2_tr_out ;
  wire \io_inst.j2_th_out ;
  wire [2:0] \io_inst.sk1100_row_sel ;
  wire [6:0] \io_inst.gg_link_out ;
  wire [7:0] n319;
  wire [7:0] n334;
  wire n337;
  wire n338;
  wire n339;
  wire n341;
  wire n342;
  wire n343;
  wire [7:0] n346;
  wire n348;
  wire [7:0] n349;
  wire n351;
  wire n352;
  wire [7:0] n353;
  wire n355;
  wire n356;
  wire [7:0] n357;
  wire n359;
  wire n360;
  wire [7:0] n361;
  wire n363;
  wire n364;
  wire [7:0] n365;
  wire n367;
  wire n368;
  wire [7:0] n369;
  wire n371;
  wire n372;
  wire [7:0] n373;
  wire n375;
  wire n376;
  wire [7:0] n377;
  wire n379;
  wire n380;
  wire n381;
  wire n382;
  wire [1:0] n385;
  wire n387;
  wire n388;
  wire [1:0] n391;
  wire n393;
  wire n394;
  wire [2:0] n395;
  wire n397;
  wire n398;
  wire n399;
  wire n400;
  wire n401;
  wire [4:0] n404;
  wire n406;
  wire n407;
  wire [1:0] n408;
  wire n410;
  wire n411;
  wire n412;
  wire [4:0] n415;
  wire n417;
  wire n418;
  wire [2:0] n419;
  wire n421;
  wire n422;
  wire n423;
  wire n426;
  wire n427;
  wire n430;
  wire n431;
  wire n432;
  wire n433;
  wire n434;
  wire n435;
  wire [2:0] n438;
  wire n440;
  wire n441;
  wire n442;
  wire [7:0] n445;
  wire n447;
  wire [7:0] n448;
  wire n450;
  wire n451;
  wire n452;
  wire n453;
  wire n454;
  wire n455;
  wire n456;
  wire n457;
  wire [2:0] n460;
  wire n462;
  wire n463;
  wire n464;
  wire n465;
  wire n466;
  wire n467;
  wire n468;
  wire [10:0] n470;
  wire [13:0] n472;
  wire [13:0] n473;
  wire [13:0] n474;
  wire [13:0] n475;
  wire [12:0] n476;
  wire [13:0] n478;
  wire [14:0] n480;
  wire [14:0] n481;
  wire [10:0] n482;
  wire [14:0] n484;
  wire n486;
  wire n487;
  wire [14:0] n488;
  wire [13:0] n489;
  wire [14:0] n491;
  wire n493;
  wire n494;
  wire [14:0] n495;
  wire [14:0] n496;
  wire n498;
  wire n499;
  wire n500;
  wire [14:0] n501;
  wire [12:0] n502;
  wire [14:0] n504;
  wire [14:0] n505;
  wire n506;
  wire n507;
  wire n508;
  wire [13:0] n509;
  wire [14:0] n510;
  wire n511;
  wire [7:0] n512;
  wire [13:0] n513;
  wire n517;
  wire n518;
  wire n520;
  wire n521;
  wire n523;
  wire n524;
  wire n525;
  wire n528;
  wire n529;
  wire n531;
  wire n532;
  wire n534;
  wire n535;
  wire n537;
  wire n538;
  wire n540;
  wire n541;
  wire n542;
  wire n544;
  wire n545;
  wire n546;
  wire n547;
  wire n548;
  wire n549;
  wire n550;
  wire n551;
  wire [23:0] \evolution_rom_address_inst.rom_a ;
  wire \ext_bios_inst.freeze ;
  wire \ext_bios_inst.valid ;
  wire \ext_bios_inst.fault ;
  wire \ext_bios_inst.invalidate_ready ;
  wire \ext_bios_inst.busy ;
  wire \ext_bios_inst.arvalid ;
  wire [31:0] \ext_bios_inst.araddr ;
  wire \ext_bios_inst.rready ;
  wire n556;
  wire [17:0] n557;
  wire [13:0] n566;
  wire [13:0] n567;
  wire [13:0] n568;
  wire [12:0] \mc8123_inst.key_a ;
  wire n570;
  wire [14:0] \segadect2_inst.rad ;
  wire n573;
  wire [14:0] n574;
  wire \memory_bus_inst.rom_rd ;
  wire n586;
  wire n587;
  wire [7:0] n588;
  wire n590;
  wire n591;
  wire n592;
  wire n593;
  wire n595;
  wire n596;
  wire n597;
  wire n598;
  wire [7:0] n599;
  wire n601;
  wire n602;
  wire n603;
  wire n604;
  wire [1:0] n605;
  wire n607;
  wire n608;
  wire n609;
  wire n610;
  wire n611;
  wire n612;
  wire n613;
  wire n614;
  wire n616;
  wire n617;
  wire [1:0] n618;
  wire n620;
  wire n621;
  wire n622;
  wire n623;
  wire n624;
  wire n625;
  wire n627;
  wire n628;
  wire n629;
  wire n630;
  wire [1:0] n631;
  wire n633;
  wire [1:0] n634;
  wire n636;
  wire n637;
  wire n638;
  wire n639;
  wire n640;
  wire n641;
  wire n642;
  wire n643;
  wire n644;
  wire n646;
  wire n647;
  wire [1:0] n648;
  wire n650;
  wire [1:0] n651;
  wire n653;
  wire n654;
  wire n655;
  wire n656;
  wire n657;
  wire n658;
  wire n659;
  wire n661;
  wire n662;
  wire n663;
  wire n664;
  wire [1:0] n665;
  wire n667;
  wire n668;
  wire n669;
  wire n670;
  wire n671;
  wire n672;
  wire n673;
  wire n674;
  wire n676;
  wire n677;
  wire [1:0] n678;
  wire n680;
  wire n681;
  wire n682;
  wire n683;
  wire n684;
  wire n685;
  wire n687;
  wire n688;
  wire [1:0] n689;
  wire n691;
  wire n692;
  wire n693;
  wire n694;
  wire n695;
  wire n696;
  wire n698;
  wire n699;
  wire n700;
  wire n701;
  wire n702;
  wire n703;
  wire n705;
  wire n706;
  wire n707;
  wire n708;
  wire n709;
  wire n710;
  wire n711;
  wire n713;
  wire n714;
  wire [6:0] n715;
  wire n717;
  wire n718;
  wire n719;
  wire n720;
  wire n721;
  wire n723;
  wire n724;
  wire [7:0] n725;
  wire n727;
  wire n728;
  wire n729;
  wire n730;
  wire n731;
  wire n733;
  wire n734;
  wire n735;
  wire n736;
  wire n737;
  wire n738;
  wire [1:0] n739;
  wire n741;
  wire n742;
  wire n743;
  wire n744;
  wire n745;
  wire n747;
  wire n748;
  wire n749;
  wire n750;
  wire [1:0] n751;
  wire n753;
  wire n754;
  wire n755;
  wire n756;
  wire n757;
  wire n758;
  wire n760;
  wire n761;
  wire n762;
  wire n763;
  wire [11:0] n764;
  wire n765;
  wire n766;
  wire [11:0] n767;
  wire n770;
  wire n771;
  wire n772;
  wire n773;
  wire n774;
  wire n775;
  wire n777;
  wire [30:0] n778;
  wire [31:0] n779;
  wire n783;
  wire n784;
  wire n785;
  wire n786;
  wire n787;
  wire [2:0] n790;
  wire n791;
  wire [1:0] n793;
  wire [2:0] n795;
  wire n796;
  wire n797;
  wire n798;
  wire [7:0] n799;
  wire n801;
  wire n802;
  wire [2:0] n803;
  wire [2:0] n804;
  wire [2:0] n805;
  wire [2:0] n807;
  wire [2:0] n808;
  wire n814;
  wire n815;
  wire [15:0] n816;
  wire n818;
  wire n819;
  wire n820;
  wire n822;
  wire n823;
  wire n824;
  wire n825;
  wire n826;
  wire n827;
  wire n828;
  wire [7:0] n829;
  wire n831;
  wire n832;
  wire n833;
  wire n834;
  wire n836;
  wire n837;
  wire n838;
  wire n839;
  wire n840;
  wire n843;
  wire [7:0] n844;
  wire n845;
  wire [2:0] n846;
  wire n848;
  wire n849;
  wire n850;
  wire n851;
  wire [2:0] n852;
  wire n854;
  wire n855;
  wire n856;
  wire n857;
  wire [2:0] n858;
  wire n860;
  wire n861;
  wire n862;
  wire n863;
  wire [2:0] n864;
  wire n866;
  wire n867;
  wire n868;
  wire n874;
  wire n875;
  wire n876;
  wire n877;
  wire [1:0] n878;
  wire n880;
  wire n881;
  wire [7:0] n882;
  wire n883;
  wire n884;
  wire n885;
  wire n886;
  wire n887;
  wire [1:0] n888;
  wire n890;
  wire n891;
  wire [7:0] n892;
  wire n893;
  wire n894;
  wire n895;
  wire n896;
  wire n897;
  wire [1:0] n898;
  wire n900;
  wire n901;
  wire [7:0] n902;
  wire n904;
  wire n905;
  wire [7:0] n906;
  wire n908;
  wire n909;
  wire n910;
  wire n911;
  wire [7:0] n912;
  wire n913;
  wire n914;
  wire n915;
  wire n916;
  wire n918;
  wire n919;
  wire n920;
  wire n921;
  wire n922;
  wire [7:0] n923;
  wire n929;
  wire n930;
  wire [1:0] n931;
  wire n932;
  wire [2:0] n933;
  wire n934;
  wire [3:0] n935;
  wire n936;
  wire [4:0] n937;
  wire n938;
  wire [5:0] n939;
  wire n940;
  wire [6:0] n941;
  wire n942;
  wire [7:0] n943;
  wire n944;
  wire n945;
  wire [7:0] n946;
  wire n950;
  wire [2:0] n951;
  wire [7:0] n952;
  wire n953;
  wire n954;
  wire n955;
  wire [2:0] n956;
  wire n957;
  wire n958;
  wire n959;
  wire [7:0] n960;
  wire [7:0] n961;
  wire [2:0] n962;
  wire [7:0] n963;
  wire [2:0] n964;
  wire [7:0] n966;
  wire [2:0] n968;
  wire n974;
  wire [7:0] n975;
  wire n977;
  wire n978;
  wire n979;
  wire n980;
  wire n981;
  wire n982;
  wire [7:0] n984;
  wire n985;
  wire [6:0] n986;
  wire n987;
  wire n988;
  wire n989;
  wire n990;
  wire n991;
  wire n992;
  wire n993;
  wire [7:0] n994;
  wire [7:0] n995;
  wire [7:0] n996;
  wire [7:0] n997;
  wire [7:0] n998;
  wire [7:0] n999;
  wire [23:0] n1024;
  wire [31:0] n1025;
  wire [39:0] n1026;
  wire [47:0] n1027;
  wire [55:0] n1028;
  wire [55:0] n1029;
  wire [1:0] n1030;
  wire [2:0] n1031;
  wire [3:0] n1032;
  wire [4:0] n1033;
  wire [5:0] n1034;
  wire [6:0] n1035;
  wire [7:0] n1037;
  wire [8:0] n1038;
  wire [9:0] n1039;
  wire [10:0] n1040;
  wire [11:0] n1041;
  wire [12:0] n1042;
  wire [13:0] n1043;
  wire [14:0] n1044;
  wire [15:0] n1045;
  wire [31:0] n1047;
  wire [32:0] n1048;
  wire [33:0] n1050;
  wire [39:0] n1051;
  wire [40:0] n1052;
  wire [41:0] n1054;
  wire [47:0] n1055;
  wire [48:0] n1056;
  wire [49:0] n1058;
  wire [55:0] n1059;
  wire [55:0] n1060;
  wire [1:0] n1061;
  wire [2:0] n1062;
  wire [3:0] n1063;
  wire [4:0] n1064;
  wire [5:0] n1065;
  wire [6:0] n1066;
  wire [7:0] n1068;
  wire [8:0] n1069;
  wire [9:0] n1070;
  wire [10:0] n1071;
  wire [11:0] n1072;
  wire [12:0] n1073;
  wire [13:0] n1074;
  wire [14:0] n1075;
  wire [15:0] n1076;
  wire [23:0] n1077;
  wire [31:0] n1078;
  wire [39:0] n1079;
  wire [47:0] n1080;
  wire [55:0] n1081;
  wire [7:0] n1082;
  wire [1:0] n1083;
  wire [2:0] n1084;
  wire [3:0] n1086;
  wire [7:0] n1087;
  wire [7:0] n1088;
  wire [1:0] n1090;
  wire [7:0] n1091;
  wire [7:0] n1092;
  wire [63:0] n1093;
  reg n1094;
  reg [2:0] n1095;
  reg [7:0] n1096;
  reg n1097;
  reg [7:0] n1098;
  reg [31:0] n1099;
  reg [2:0] n1100;
  wire [7:0] n25157;
  wire [229:0] n25158;
  assign bios_ddr_invalidate_ready = \ext_bios_inst.invalidate_ready ; //(module output)
  assign bios_ddr_busy = \ext_bios_inst.busy ; //(module output)
  assign bios_ddr_freeze = \ext_bios_inst.freeze ; //(module output)
  assign bios_ddr_fault = \ext_bios_inst.fault ; //(module output)
  assign bios_ddr_arvalid = \ext_bios_inst.arvalid ; //(module output)
  assign bios_ddr_araddr = \ext_bios_inst.araddr ; //(module output)
  assign bios_ddr_rready = \ext_bios_inst.rready ; //(module output)
  assign GG_AVAIL = \gamegenie.available ; //(module output)
  assign gg_link_out = \io_inst.gg_link_out ; //(module output)
  assign rom_rd = \memory_bus_inst.rom_rd ; //(module output)
  assign rom_a = \evolution_rom_address_inst.rom_a ; //(module output)
  assign sk1100_row_sel = \io_inst.sk1100_row_sel ; //(module output)
  assign j1_tr_out = \io_inst.j1_tr_out ; //(module output)
  assign j1_th_out = \io_inst.j1_th_out ; //(module output)
  assign j2_tr_out = \io_inst.j2_tr_out ; //(module output)
  assign j2_th_out = \io_inst.j2_th_out ; //(module output)
  assign color = n764; //(module output)
  assign mask_column = \vdp_inst.mask_column ; //(module output)
  assign smode_M1 = \vdp_inst.smode_m1 ; //(module output)
  assign smode_M2 = \vdp_inst.smode_m2 ; //(module output)
  assign smode_M3 = \vdp_inst.smode_m3 ; //(module output)
  assign smode_M4 = \vdp_inst.smode_m4 ; //(module output)
  assign evolution_gg_active = evolution_gg_mode; //(module output)
  assign evolution_active = mapper_evolution; //(module output)
  assign mapper_eeprom_out = mapper_eeprom; //(module output)
  assign audioL = \mix.audio_l ; //(module output)
  assign audioR = \mix.audio_r ; //(module output)
  assign ram_a = n473; //(module output)
  assign ram_d = d_in; //(module output)
  assign ram_we = ram_wr; //(module output)
  assign nvram_a = n481; //(module output)
  assign nvram_d = n512; //(module output)
  assign nvram_we = n511; //(module output)
  assign key_a = \mc8123_inst.key_a ; //(module output)
  assign z80_reg_out = n25158; //(module output)
  assign vdp_regs_out = \vdp_inst.ss_regs_out ; //(module output)
  assign vdp_cram_out = \vdp_inst.ss_cram_out ; //(module output)
  assign ss_vram_D = \vdp_inst.ss_vram_d ; //(module output)
  assign psg_out = \psg_inst.ss_out ; //(module output)
  assign psg_ext_out = \psg_inst.ss_ext_out ; //(module output)
  assign psg2_ext_out = \psg2_inst.ss_ext_out ; //(module output)
  assign psg_div_out = psg_div1; //(module output)
  assign audio_control_out = n304; //(module output)
  assign audio_quiescent = n307; //(module output)
  assign audio_phase_out = \mix.ss_phase_out ; //(module output)
  assign mapper_out = n1093; //(module output)
  assign evolution_ss_out = \evolution_mapper_inst.ss_out ; //(module output)
  assign eeprom_ss_out = eeprom_ss_out_i; //(module output)
  assign z80_m1_n = m1_n; //(module output)
  assign z80_mreq_n = mreq_n; //(module output)
  assign z80_iset = z80_iset_int; //(module output)
  assign vdp2_regs_out = vdp2_regs_out_i; //(module output)
  assign vdp2_cram_out = vdp2_cram_out_i; //(module output)
  assign ss_vram2_D = vdp2_vram_d_i; //(module output)
  assign psg2_out = psg2_out_i; //(module output)
  assign io_state_out = n779; //(module output)
  assign fm_state_rdata = n216; //(module output)
  assign fm_initialized = \fm.ss_initialized ; //(module output)
  // port/experimental/system_bios_ddr_experimental:241
  assign irq_n = n734; // (signal)
  // port/experimental/system_bios_ddr_experimental:247
  assign d_in = n25157; // (signal)
  // port/experimental/system_bios_ddr_experimental:249
  assign d_out = n999; // (signal)
  // port/experimental/system_bios_ddr_experimental:250
  assign ce_z80 = n337; // (signal)
  // port/experimental/system_bios_ddr_experimental:252
  assign vdp_rd_n = n644; // (signal)
  // port/experimental/system_bios_ddr_experimental:253
  assign vdp_wr_n = n614; // (signal)
  // port/experimental/system_bios_ddr_experimental:258
  assign vdp2_rd_n = n659; // (signal)
  // port/experimental/system_bios_ddr_experimental:259
  assign vdp2_wr_n = n625; // (signal)
  // port/experimental/system_bios_ddr_experimental:265
  assign ctl_wr_n = n696; // (signal)
  // port/experimental/system_bios_ddr_experimental:267
  assign io_rd_n = n711; // (signal)
  // port/experimental/system_bios_ddr_experimental:268
  assign io_wr_n = n703; // (signal)
  // port/experimental/system_bios_ddr_experimental:272
  assign ram_d_out = ram_q; // (signal)
  // port/experimental/system_bios_ddr_experimental:274
  assign vram_wr = n745; // (signal)
  // port/experimental/system_bios_ddr_experimental:275
  assign vram2_wr = n758; // (signal)
  // port/experimental/system_bios_ddr_experimental:279
  assign active_bios_d_out = n844; // (signal)
  // port/experimental/system_bios_ddr_experimental:283
  assign ext_gg_bios_addr = n567; // (signal)
  // port/experimental/system_bios_ddr_experimental:284
  assign ext_gg_bios_wren = GG_BIOSWEN; // (signal)
  // port/experimental/system_bios_ddr_experimental:298
  assign evolution_menu_mode = n525; // (signal)
  // port/experimental/system_bios_ddr_experimental:299
  assign evolution_gg_mode = n542; // (signal)
  // port/experimental/system_bios_ddr_experimental:300
  assign effective_vdp_gg = n550; // (signal)
  // port/experimental/system_bios_ddr_experimental:301
  assign effective_gg = n551; // (signal)
  // port/experimental/system_bios_ddr_experimental:303
  assign mapper_evolution = n102; // (signal)
  // port/experimental/system_bios_ddr_experimental:306
  assign bootloader_n = n1094;
  // port/experimental/system_bios_ddr_experimental:307
  assign media_control = n1095;
  // port/experimental/system_bios_ddr_experimental:312
  assign active_bios = n775; // (signal)
  // port/experimental/system_bios_ddr_experimental:313
  assign irom_d_out = n882; // (signal)
  // port/experimental/system_bios_ddr_experimental:320
  assign vdp_se_bank = \io_inst.vdp1_bank ;
  // port/experimental/system_bios_ddr_experimental:321
  assign vdp2_se_bank = \io_inst.vdp2_bank ;
  // port/experimental/system_bios_ddr_experimental:322
  assign vdp_cpu_bank = \io_inst.vdp_cpu_bank ;
  // port/experimental/system_bios_ddr_experimental:330
  assign rom_bank = \io_inst.rom_bank ;
  // port/experimental/system_bios_ddr_experimental:332
  assign psg_disable = n270; // (signal)
  // port/experimental/system_bios_ddr_experimental:335
  assign psg_mux = n1096; // (signal)
  // port/experimental/system_bios_ddr_experimental:336
  assign psg_wr_n = n674; // (signal)
  // port/experimental/system_bios_ddr_experimental:337
  assign bal_wr_n = n593; // (signal)
  // port/experimental/system_bios_ddr_experimental:340
  assign psg2_wr_n = n685; // (signal)
  // port/experimental/system_bios_ddr_experimental:343
  assign fm_gated = n238; // (signal)
  // port/experimental/system_bios_ddr_experimental:346
  assign fm_a = n1097; // (signal)
  // port/experimental/system_bios_ddr_experimental:347
  assign fm_d = n1098; // (signal)
  // port/experimental/system_bios_ddr_experimental:348
  assign fm_wrapper_rdata = n1099; // (signal)
  // port/experimental/system_bios_ddr_experimental:349
  assign fm_wr_n = n721; // (signal)
  // port/experimental/system_bios_ddr_experimental:351
  assign mix_inl = n275; // (signal)
  // port/experimental/system_bios_ddr_experimental:352
  assign mix_inr = n283; // (signal)
  // port/experimental/system_bios_ddr_experimental:353
  assign mix2_inl = n290; // (signal)
  // port/experimental/system_bios_ddr_experimental:354
  assign mix2_inr = n298; // (signal)
  // port/experimental/system_bios_ddr_experimental:356
  assign det_d = n1100; // (signal)
  // port/experimental/system_bios_ddr_experimental:357
  assign det_wr_n = n731; // (signal)
  // port/experimental/system_bios_ddr_experimental:361
  assign io_cycle = n343; // (signal)
  // port/experimental/system_bios_ddr_experimental:362
  assign evolution_io_port = n382; // (signal)
  // port/experimental/system_bios_ddr_experimental:363
  assign io_upper_port = n388; // (signal)
  // port/experimental/system_bios_ddr_experimental:364
  assign io_sms_port = n401; // (signal)
  // port/experimental/system_bios_ddr_experimental:365
  assign io_gg_port = n412; // (signal)
  // port/experimental/system_bios_ddr_experimental:366
  assign io_gg_data_port = n423; // (signal)
  // port/experimental/system_bios_ddr_experimental:367
  assign io_systeme_port = n427; // (signal)
  // port/experimental/system_bios_ddr_experimental:368
  assign io_sc_mode = n435; // (signal)
  // port/experimental/system_bios_ddr_experimental:369
  assign io_sc_ppi_port = n442; // (signal)
  // port/experimental/system_bios_ddr_experimental:370
  assign io_sc_legacy_port = n457; // (signal)
  // port/experimental/system_bios_ddr_experimental:371
  assign io_sc_mc_port = n468; // (signal)
  // port/experimental/system_bios_ddr_experimental:378
  assign nvram_d_out = nvram_q; // (signal)
  // port/experimental/system_bios_ddr_experimental:420
  assign eeprom_enabled = mapper_eeprom;
  // port/experimental/system_bios_ddr_experimental:435
  assign genie_di = n125; // (signal)
  // port/experimental/system_bios_ddr_experimental:448
  assign janggun_reverse_active = n850;
  // port/experimental/system_bios_ddr_experimental:511
  mapper_detect_Bbehavioral mapper_detect_inst (
    .clk_sys(clk_sys),
    .romcl(ROMCL),
    .romad(ROMAD),
    .romdt(ROMDT),
    .romen(ROMEN),
    .reset_n(RESET_n),
    .ss_freeze(ss_freeze),
    .bootloader_n(bootloader_n),
    .gg(gg),
    .a(a),
    .wr_n(wr_n),
    .mreq_n(mreq_n),
    .mapper_lock(mapper_lock),
    .mapper_codies_force(mapper_codies_force),
    .mapper_dahjee_a_force(mapper_dahjee_a_force),
    .mapper_linear_force(mapper_linear_force),
    .mapper_zemina_force(mapper_zemina_force),
    .mapper_evolution(mapper_evolution),
    .mapper_4pak(mapper_4pak),
    .mapper_codies(mapper_codies),
    .mapper_set(mapper_set),
    .mapper_in(mapper_in),
    .evolution_ss_in(evolution_ss_in),
    .mapper_manual_force_o(mapper_manual_force),
    .sega_mapper_write_seen_o(sega_mapper_write_seen),
    .rom_size_pages_o(rom_size_pages),
    .rom_crc32_o(rom_crc32),
    .detect_zemina_static_o(detect_zemina_static),
    .detect_codies_static_o(detect_codies_static),
    .detect_castle_o(detect_castle),
    .detect_dahjee_a_o(),
    .detect_linear_o(detect_linear),
    .detect_wonderkid_o(detect_wonderkid),
    .detect_sega_locked_o(detect_sega_locked),
    .mapper_janggun_o(mapper_janggun),
    .mapper_castle_o(mapper_castle),
    .mapper_nemesis_auto_o(mapper_nemesis_auto),
    .mapper_wonderkid_o(mapper_wonderkid),
    .mapper_linear_o(mapper_linear),
    .mapper_sega_locked_o(mapper_sega_locked),
    .mapper_dahjee_a_o(mapper_dahjee_a),
    .mapper_eeprom_o(mapper_eeprom),
    .use_zem_o(use_zem));
  // port/experimental/system_bios_ddr_experimental:563
  assign n86 = mapper_lock | mapper_codies_force;
  // port/experimental/system_bios_ddr_experimental:563
  assign n87 = n86 | mapper_dahjee_a_force;
  // port/experimental/system_bios_ddr_experimental:564
  assign n88 = n87 | mapper_linear_force;
  // port/experimental/system_bios_ddr_experimental:564
  assign n89 = n88 | mapper_zemina_force;
  // port/experimental/system_bios_ddr_experimental:565
  assign n90 = ~n89;
  // port/experimental/system_bios_ddr_experimental:566
  assign n92 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // port/experimental/system_bios_ddr_experimental:566
  assign n94 = n92 == 32'b00001100100100001010011011001010;
  // port/experimental/system_bios_ddr_experimental:567
  assign n96 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // port/experimental/system_bios_ddr_experimental:567
  assign n98 = n96 == 32'b11001011110101111111111110000010;
  // port/experimental/system_bios_ddr_experimental:566
  assign n99 = n94 | n98;
  // port/experimental/system_bios_ddr_experimental:565
  assign n100 = n99 & n90;
  // port/experimental/system_bios_ddr_experimental:562
  assign n101 = mapper_evolution_force | n100;
  // port/experimental/system_bios_ddr_experimental:562
  assign n102 = n101 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:573
  evolution_mapper_Brtl evolution_mapper_inst (
    .clk(clk_sys),
    .reset_n(RESET_n),
    .enable(mapper_evolution),
    .cpu_a(a),
    .mreq_n(mreq_n),
    .iorq_n(iorq_n),
    .rd_n(rd_n),
    .wr_n(wr_n),
    .d_in(d_in),
    .m1_n(m1_n),
    .ss_in(evolution_ss_in),
    .ss_mapper_in(mapper_in),
    .ss_set(evolution_ss_set),
    .bank61(evolution_bank61),
    .bank62(evolution_bank62),
    .game_bank61(evolution_game_bank61),
    .game_bank62(evolution_game_bank62),
    .prev_game_bank61(evolution_prev_game_bank61),
    .prev_game_bank62(evolution_prev_game_bank62),
    .reg3ffe(evolution_3ffe),
    .reg8c(evolution_8c),
    .regcd(evolution_cd),
    .reg63(evolution_63),
    .reg88(evolution_88),
    .reg8d(evolution_8d),
    .reg8e(evolution_8e),
    .reg8f(evolution_8f),
    .launch_fetch_addr(evolution_launch_fetch_addr),
    .game_launch(evolution_game_launch),
    .ss_out(\evolution_mapper_inst.ss_out ));
  // port/experimental/system_bios_ddr_experimental:608
  CODES #(
    .ADDR_WIDTH(16),
    .DATA_WIDTH(8))
    gamegenie (
    .clk(clk_sys),
    .reset(GG_RESET),
    .enable(n121),
    .addr_in(a),
    .data_in(d_out),
    .code(GG_CODE),
    .available(\gamegenie.available ),
    .genie_ovr(genie),
    .genie_data(genie_do));
  // port/experimental/system_bios_ddr_experimental:616
  assign n121 = ~GG_EN;
  // port/experimental/system_bios_ddr_experimental:625
  assign n125 = genie ? genie_do : d_out;
  // port/experimental/system_bios_ddr_experimental:627
  t80s_Brtl_0_0_1 z80_inst (
    .reset_n(RESET_n),
    .clk(clk_sys),
    .cen(ce_z80),
    .wait_n(1'b1),
    .int_n(irq_n),
    .nmi_n(n128),
    .busrq_n(1'b1),
    .out0(1'b0),
    .di(genie_di),
    .dirset(z80_set),
    .dir(z80_dir),
    .m1_n(m1_n),
    .mreq_n(mreq_n),
    .iorq_n(iorq_n),
    .rd_n(rd_n),
    .wr_n(wr_n),
    .rfsh_n(),
    .halt_n(),
    .busak_n(),
    .a(a),
    .\do (n25157),
    .\reg (n25158),
    .iset_out(z80_iset_int));
  // port/experimental/system_bios_ddr_experimental:637
  assign n127 = pause | effective_gg;
  // port/experimental/system_bios_ddr_experimental:637
  assign n128 = n127 & gg_link_nmi_n;
  // port/experimental/system_bios_ddr_experimental:652
  vdp_Bbehavioral_7 vdp_inst (
    .clk_sys(clk_sys),
    .ce_vdp(ce_vdp),
    .ce_pix(ce_pix),
    .ce_sp(ce_sp),
    .gg(effective_vdp_gg),
    .ggres(ggres),
    .se_bank(vdp_se_bank),
    .sp64(n140),
    .hl(hl),
    .mask_line_irq(evolution_menu_mode),
    .capture_cpu_edges(evolution_menu_mode),
    .legacy_ext_nt(mapper_evolution),
    .rd_n(vdp_rd_n),
    .wr_n(vdp_wr_n),
    .wr_direct(vram_wr),
    .a_direct(n142),
    .a(n143),
    .d_in(d_in),
    .x(x),
    .y(y),
    .vcounter_cpu(vcounter_cpu),
    .palettemode(palettemode),
    .black_column(black_column),
    .ysj_quirk(ysj_quirk),
    .reset_n(RESET_n),
    .ss_regs_in(vdp_regs_in),
    .ss_regs_set(vdp_regs_set),
    .ss_cram_wr(ss_cram_wr),
    .ss_cram_a(ss_cram_A),
    .ss_cram_d(ss_cram_D),
    .ss_vram_en(ss_vram_en),
    .ss_vram_a(ss_vram_A),
    .ss_vram_we(ss_vram_WE),
    .ss_vram_wa(ss_vram_WA),
    .ss_vram_wd(ss_vram_WD),
    .irq_n(vdp_irq_n),
    .d_out(vdp_d_out),
    .color(vdp_color),
    .y1(),
    .mask_column(\vdp_inst.mask_column ),
    .smode_m1(\vdp_inst.smode_m1 ),
    .smode_m2(\vdp_inst.smode_m2 ),
    .smode_m3(\vdp_inst.smode_m3 ),
    .smode_m4(\vdp_inst.smode_m4 ),
    .ss_regs_out(\vdp_inst.ss_regs_out ),
    .ss_cram_out(\vdp_inst.ss_cram_out ),
    .ss_vram_d(\vdp_inst.ss_vram_d ));
  // port/experimental/system_bios_ddr_experimental:665
  assign n140 = sp64 | mapper_evolution;
  // port/experimental/system_bios_ddr_experimental:685
  assign n142 = a[13:8]; // extract
  // port/experimental/system_bios_ddr_experimental:686
  assign n143 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:718
  vdp_Bbehavioral_7 vdp2_inst (
    .clk_sys(clk_sys),
    .ce_vdp(ce_vdp),
    .ce_pix(ce_pix),
    .ce_sp(ce_sp),
    .gg(effective_vdp_gg),
    .ggres(ggres),
    .se_bank(vdp2_se_bank),
    .sp64(sp64),
    .hl(hl),
    .mask_line_irq(1'b0),
    .capture_cpu_edges(1'b0),
    .legacy_ext_nt(1'b0),
    .rd_n(vdp2_rd_n),
    .wr_n(vdp2_wr_n),
    .wr_direct(vram2_wr),
    .a_direct(n158),
    .a(n159),
    .d_in(d_in),
    .x(x),
    .y(y),
    .vcounter_cpu(vcounter_cpu),
    .palettemode(palettemode),
    .black_column(black_column),
    .ysj_quirk(ysj_quirk),
    .reset_n(RESET_n),
    .ss_regs_in(vdp2_regs_in),
    .ss_regs_set(vdp2_regs_set),
    .ss_cram_wr(ss_cram2_wr),
    .ss_cram_a(ss_cram2_A),
    .ss_cram_d(ss_cram2_D),
    .ss_vram_en(ss_vram2_en),
    .ss_vram_a(ss_vram2_A),
    .ss_vram_we(ss_vram2_WE),
    .ss_vram_wa(ss_vram2_WA),
    .ss_vram_wd(ss_vram2_WD),
    .irq_n(vdp2_irq_n),
    .d_out(vdp2_d_out),
    .color(vdp2_color),
    .y1(vdp2_y1),
    .mask_column(),
    .smode_m1(),
    .smode_m2(),
    .smode_m3(),
    .smode_m4(),
    .ss_regs_out(vdp2_regs_out_i),
    .ss_cram_out(vdp2_cram_out_i),
    .ss_vram_d(vdp2_vram_d_i));
  // port/experimental/system_bios_ddr_experimental:741
  assign n158 = a[13:8]; // extract
  // port/experimental/system_bios_ddr_experimental:742
  assign n159 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:774
  jt89_psg psg_inst (
    .rst(n166),
    .clk(clk_sys),
    .clk_en(ce_cpu),
    .din(d_in),
    .wr_n(psg_wr_n),
    .mux(psg_mux),
    .ss_set(psg_set),
    .ss_in(psg_in),
    .ss_ext_in(psg_ext_in),
    .ss_ext_set(audio_ext_set),
    .ss_div_in(psg_div_in),
    .ready(),
    .soundL(psg_outl),
    .soundR(psg_outr),
    .ss_out(\psg_inst.ss_out ),
    .ss_ext_out(\psg_inst.ss_ext_out ),
    .ss_div_out(psg_div1),
    .ss_quiescent(psg_quiet1));
  // port/experimental/system_bios_ddr_experimental:786
  assign n166 = ~RESET_n;
  // port/experimental/system_bios_ddr_experimental:795
  jt89_psg psg2_inst (
    .rst(n173),
    .clk(clk_sys),
    .clk_en(ce_cpu),
    .din(d_in),
    .wr_n(psg2_wr_n),
    .mux(psg_mux),
    .ss_set(psg2_set),
    .ss_in(psg2_in),
    .ss_ext_in(psg2_ext_in),
    .ss_ext_set(n178),
    .ss_div_in(psg_div_in),
    .ready(),
    .soundL(psg2_outl),
    .soundR(psg2_outr),
    .ss_out(psg2_out_i),
    .ss_ext_out(\psg2_inst.ss_ext_out ),
    .ss_div_out(),
    .ss_quiescent(psg_quiet2));
  // port/experimental/system_bios_ddr_experimental:807
  assign n173 = ~RESET_n;
  // port/experimental/system_bios_ddr_experimental:812
  assign n178 = audio_ext_set & systeme;
  // port/experimental/system_bios_ddr_experimental:816
  opll_Brtl fm (
    .xin(clk_sys),
    .xena(ce_cpu),
    .d(fm_d),
    .a(fm_a),
    .cs_n(1'b0),
    .we_n(1'b0),
    .ic_n(n184),
    .ss_hold(n187),
    .ss_addr(fm_state_addr),
    .ss_read(fm_state_read),
    .ss_write(fm_state_write),
    .ss_wdata(fm_state_wdata),
    .xout(),
    .mixout(fm_out),
    .ss_rdata(fm_local_rdata),
    .ss_initialized(\fm.ss_initialized ));
  // port/experimental/system_bios_ddr_experimental:825
  assign n183 = ~fm_legacy_reset;
  // port/experimental/system_bios_ddr_experimental:825
  assign n184 = RESET_n & n183;
  // port/experimental/system_bios_ddr_experimental:827
  assign n186 = ~fm_initialization_run;
  // port/experimental/system_bios_ddr_experimental:827
  assign n187 = ss_freeze & n186;
  // port/experimental/system_bios_ddr_experimental:836
  assign n193 = ~RESET_n;
  // port/experimental/system_bios_ddr_experimental:836
  assign n194 = n193 | fm_legacy_reset;
  // port/experimental/system_bios_ddr_experimental:839
  assign n195 = fm_state_write & ss_freeze;
  // port/experimental/system_bios_ddr_experimental:839
  assign n197 = fm_state_addr == 8'b01001100;
  // port/experimental/system_bios_ddr_experimental:839
  assign n198 = n197 & n195;
  // port/experimental/system_bios_ddr_experimental:840
  assign n199 = fm_state_wdata[0]; // extract
  // port/experimental/system_bios_ddr_experimental:840
  assign n200 = fm_state_wdata[8:1]; // extract
  // port/experimental/system_bios_ddr_experimental:841
  assign n201 = ~ss_freeze;
  // port/experimental/system_bios_ddr_experimental:841
  assign n202 = ~fm_wr_n;
  // port/experimental/system_bios_ddr_experimental:841
  assign n203 = n202 & n201;
  // port/experimental/system_bios_ddr_experimental:843
  assign n204 = a[0]; // extract
  // port/experimental/system_bios_ddr_experimental:841
  assign n205 = n203 ? n204 : fm_a;
  // port/experimental/system_bios_ddr_experimental:841
  assign n206 = n203 ? d_in : fm_d;
  // port/experimental/system_bios_ddr_experimental:839
  assign n207 = n198 ? n199 : n205;
  // port/experimental/system_bios_ddr_experimental:839
  assign n208 = n198 ? n200 : n206;
  // port/experimental/system_bios_ddr_experimental:836
  assign n210 = n194 ? 1'b0 : n207;
  // port/experimental/system_bios_ddr_experimental:836
  assign n212 = n194 ? 8'b00000000 : n208;
  // port/experimental/system_bios_ddr_experimental:849
  assign n216 = fm_local_rdata | fm_wrapper_rdata;
  // port/experimental/system_bios_ddr_experimental:854
  assign n220 = fm_state_read & ss_freeze;
  // port/experimental/system_bios_ddr_experimental:854
  assign n222 = fm_state_addr == 8'b01001100;
  // port/experimental/system_bios_ddr_experimental:854
  assign n223 = n222 & n220;
  // port/experimental/system_bios_ddr_experimental:855
  assign n225 = {23'b00000000000000000000000, fm_d};
  // port/experimental/system_bios_ddr_experimental:855
  assign n226 = {n225, fm_a};
  // port/experimental/system_bios_ddr_experimental:854
  assign n228 = n223 ? n226 : 32'b00000000000000000000000000000000;
  // port/experimental/system_bios_ddr_experimental:863
  assign n233 = ~fm_ena;
  // port/experimental/system_bios_ddr_experimental:863
  assign n234 = n233 | mapper_evolution;
  // port/experimental/system_bios_ddr_experimental:863
  assign n235 = det_d[0]; // extract
  // port/experimental/system_bios_ddr_experimental:863
  assign n236 = ~n235;
  // port/experimental/system_bios_ddr_experimental:863
  assign n237 = n234 | n236;
  // port/experimental/system_bios_ddr_experimental:863
  assign n238 = n237 ? 13'b0000000000000 : n243;
  // port/experimental/system_bios_ddr_experimental:864
  assign n239 = fm_out[12:0]; // extract
  // port/experimental/system_bios_ddr_experimental:344
  assign n240 = fm_out[13]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n241 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:864
  assign n242 = n240 == n241;
  // port/experimental/system_bios_ddr_experimental:863
  assign n243 = n242 ? n239 : n257;
  // port/experimental/system_bios_ddr_experimental:344
  assign n244 = fm_out[13]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n245 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n246 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n247 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n248 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n249 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n250 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n251 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n252 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n253 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n254 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n255 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:345
  assign n256 = fm_out[12]; // extract
  // port/experimental/system_bios_ddr_experimental:865
  assign n257 = {n244, n245, n246, n247, n248, n249, n250, n251, n252, n253, n254, n255, n256};
  // port/experimental/system_bios_ddr_experimental:867
  assign n259 = ~systeme;
  // port/experimental/system_bios_ddr_experimental:867
  assign n260 = ~gg;
  // port/experimental/system_bios_ddr_experimental:867
  assign n261 = n260 & n259;
  // port/experimental/system_bios_ddr_experimental:867
  assign n262 = fm_ena & n261;
  // port/experimental/system_bios_ddr_experimental:867
  assign n263 = ~mapper_evolution;
  // port/experimental/system_bios_ddr_experimental:867
  assign n264 = n263 & n262;
  // port/experimental/system_bios_ddr_experimental:867
  assign n265 = det_d[1]; // extract
  // port/experimental/system_bios_ddr_experimental:867
  assign n266 = ~n265;
  // port/experimental/system_bios_ddr_experimental:867
  assign n267 = det_d[0]; // extract
  // port/experimental/system_bios_ddr_experimental:867
  assign n268 = n266 == n267;
  // port/experimental/system_bios_ddr_experimental:867
  assign n269 = n268 & n264;
  // port/experimental/system_bios_ddr_experimental:867
  assign n270 = n269 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:869
  assign n273 = psg_enables[0]; // extract
  // port/experimental/system_bios_ddr_experimental:869
  assign n274 = n273 | psg_disable;
  // port/experimental/system_bios_ddr_experimental:869
  assign n275 = n274 ? 13'b0000000000000 : n279;
  // port/experimental/system_bios_ddr_experimental:869
  assign n276 = psg_outl[10]; // extract
  // port/experimental/system_bios_ddr_experimental:869
  assign n277 = {n276, psg_outl};
  // port/experimental/system_bios_ddr_experimental:869
  assign n279 = {n277, 1'b0};
  // port/experimental/system_bios_ddr_experimental:870
  assign n281 = psg_enables[0]; // extract
  // port/experimental/system_bios_ddr_experimental:870
  assign n282 = n281 | psg_disable;
  // port/experimental/system_bios_ddr_experimental:870
  assign n283 = n282 ? 13'b0000000000000 : n287;
  // port/experimental/system_bios_ddr_experimental:870
  assign n284 = psg_outr[10]; // extract
  // port/experimental/system_bios_ddr_experimental:870
  assign n285 = {n284, psg_outr};
  // port/experimental/system_bios_ddr_experimental:870
  assign n287 = {n285, 1'b0};
  // port/experimental/system_bios_ddr_experimental:871
  assign n289 = psg_enables[1]; // extract
  // port/experimental/system_bios_ddr_experimental:871
  assign n290 = n289 ? 13'b0000000000000 : n295;
  // port/experimental/system_bios_ddr_experimental:871
  assign n291 = psg2_outl[10]; // extract
  // port/experimental/system_bios_ddr_experimental:871
  assign n292 = {n291, psg2_outl};
  // port/experimental/system_bios_ddr_experimental:871
  assign n294 = {n292, 1'b0};
  // port/experimental/system_bios_ddr_experimental:871
  assign n295 = systeme ? n294 : fm_gated;
  // port/experimental/system_bios_ddr_experimental:872
  assign n297 = psg_enables[1]; // extract
  // port/experimental/system_bios_ddr_experimental:872
  assign n298 = n297 ? 13'b0000000000000 : n303;
  // port/experimental/system_bios_ddr_experimental:872
  assign n299 = psg2_outr[10]; // extract
  // port/experimental/system_bios_ddr_experimental:872
  assign n300 = {n299, psg2_outr};
  // port/experimental/system_bios_ddr_experimental:872
  assign n302 = {n300, 1'b0};
  // port/experimental/system_bios_ddr_experimental:872
  assign n303 = systeme ? n302 : fm_gated;
  // port/experimental/system_bios_ddr_experimental:879
  assign n304 = {det_d, psg_mux};
  // port/experimental/system_bios_ddr_experimental:880
  assign n305 = ~systeme;
  // port/experimental/system_bios_ddr_experimental:880
  assign n306 = psg_quiet2 | n305;
  // port/experimental/system_bios_ddr_experimental:880
  assign n307 = psg_quiet1 & n306;
  // port/experimental/system_bios_ddr_experimental:889
  audiomix_Brtl mix (
    .clk(clk_sys),
    .audio_in_l1(n309),
    .audio_in_l2(n311),
    .audio_in_r1(n313),
    .audio_in_r2(n315),
    .ss_phase_in(audio_phase_in),
    .ss_phase_set(audio_phase_set),
    .audio_l(\mix.audio_l ),
    .audio_r(\mix.audio_r ),
    .ss_phase_out(\mix.ss_phase_out ));
  // port/experimental/system_bios_ddr_experimental:893
  assign n309 = {mix_inl, 3'b000};
  // port/experimental/system_bios_ddr_experimental:894
  assign n311 = {mix2_inl, 3'b000};
  // port/experimental/system_bios_ddr_experimental:895
  assign n313 = {mix_inr, 3'b000};
  // port/experimental/system_bios_ddr_experimental:896
  assign n315 = {mix2_inr, 3'b000};
  // port/experimental/system_bios_ddr_experimental:906
  io_Brtl io_inst (
    .clk(clk_sys),
    .ce_cpu(ce_cpu),
    .wr_n(io_wr_n),
    .rd_n(io_rd_n),
    .a(n319),
    .d_in(d_in),
    .j1_up(j1_up),
    .j1_down(j1_down),
    .j1_left(j1_left),
    .j1_right(j1_right),
    .j1_tl(j1_tl),
    .j1_tr(j1_tr),
    .j1_th(j1_th),
    .j1_start(j1_start),
    .j1_coin(j1_coin),
    .j1_a3(j1_a3),
    .j2_up(j2_up),
    .j2_down(j2_down),
    .j2_left(j2_left),
    .j2_right(j2_right),
    .j2_tl(j2_tl),
    .j2_tr(j2_tr),
    .j2_th(j2_th),
    .j2_start(j2_start),
    .j2_coin(j2_coin),
    .j2_a3(j2_a3),
    .pause(pause),
    .soft_reset(soft_reset),
    .e0type(E0Type),
    .e1use(E1Use),
    .e2use(E2Use),
    .e0(E0),
    .f2(F2),
    .f3(F3),
    .has_paddle(has_paddle),
    .has_pedal(has_pedal),
    .paddle(paddle),
    .paddle2(paddle2),
    .pedal(pedal),
    .palettemode(palettemode),
    .sc3000_en(sc3000_en),
    .sc_multicart_en(sc_multicart_en),
    .sc_megacart_en(sc_megacart_en),
    .sk1100_en(sk1100_en),
    .sk1100_row_data(sk1100_row_data),
    .pal(pal),
    .gg(effective_gg),
    .gg_link_en(gg_link_en),
    .gg_link_in(gg_link_in),
    .systeme(systeme),
    .region(region),
    .se_mapper_in(n334),
    .se_mapper_set(mapper_set),
    .vdp_enables(vdp_enables),
    .psg_enables(psg_enables),
    .io_state_in(io_state_in),
    .io_state_set(io_state_set),
    .mapper_evolution_force(mapper_evolution),
    .evolution_menu_io(evolution_io_port),
    .evolution_bank61(evolution_bank61),
    .evolution_bank62(evolution_bank62),
    .evolution_reg8c(evolution_8c),
    .evolution_regcd(evolution_cd),
    .evolution_reg63(evolution_63),
    .evolution_reg88(evolution_88),
    .evolution_reg8d(evolution_8d),
    .evolution_reg8e(evolution_8e),
    .evolution_reg8f(evolution_8f),
    .ss_freeze(ss_freeze),
    .reset_n(RESET_n),
    .d_out(io_d_out),
    .hl_out(hl),
    .vdp1_bank(\io_inst.vdp1_bank ),
    .vdp2_bank(\io_inst.vdp2_bank ),
    .vdp_cpu_bank(\io_inst.vdp_cpu_bank ),
    .rom_bank(\io_inst.rom_bank ),
    .j1_tr_out(\io_inst.j1_tr_out ),
    .j1_th_out(\io_inst.j1_th_out ),
    .j2_tr_out(\io_inst.j2_tr_out ),
    .j2_th_out(\io_inst.j2_th_out ),
    .sc_multicart_page(sc_multicart_page),
    .sk1100_row_sel(\io_inst.sk1100_row_sel ),
    .gg_link_out(\io_inst.gg_link_out ),
    .gg_link_nmi_n(gg_link_nmi_n),
    .io_state_out(io_state_out_i));
  // port/experimental/system_bios_ddr_experimental:913
  assign n319 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:976
  assign n334 = mapper_in[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:996
  assign n337 = se_pause ? 1'b0 : n339;
  // port/experimental/system_bios_ddr_experimental:997
  assign n338 = systeme | turbo;
  // port/experimental/system_bios_ddr_experimental:996
  assign n339 = n338 ? ce_pix : ce_cpu;
  // port/experimental/system_bios_ddr_experimental:998
  assign n341 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:998
  assign n342 = m1_n & n341;
  // port/experimental/system_bios_ddr_experimental:998
  assign n343 = n342 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1005
  assign n346 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1005
  assign n348 = n346 == 8'b01100001;
  // port/experimental/system_bios_ddr_experimental:1005
  assign n349 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1005
  assign n351 = n349 == 8'b01100010;
  // port/experimental/system_bios_ddr_experimental:1005
  assign n352 = n348 | n351;
  // port/experimental/system_bios_ddr_experimental:1005
  assign n353 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1005
  assign n355 = n353 == 8'b01100011;
  // port/experimental/system_bios_ddr_experimental:1005
  assign n356 = n352 | n355;
  // port/experimental/system_bios_ddr_experimental:1006
  assign n357 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1006
  assign n359 = n357 == 8'b10001000;
  // port/experimental/system_bios_ddr_experimental:1005
  assign n360 = n356 | n359;
  // port/experimental/system_bios_ddr_experimental:1006
  assign n361 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1006
  assign n363 = n361 == 8'b10001100;
  // port/experimental/system_bios_ddr_experimental:1006
  assign n364 = n360 | n363;
  // port/experimental/system_bios_ddr_experimental:1007
  assign n365 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1007
  assign n367 = n365 == 8'b10001101;
  // port/experimental/system_bios_ddr_experimental:1006
  assign n368 = n364 | n367;
  // port/experimental/system_bios_ddr_experimental:1007
  assign n369 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1007
  assign n371 = n369 == 8'b10001110;
  // port/experimental/system_bios_ddr_experimental:1007
  assign n372 = n368 | n371;
  // port/experimental/system_bios_ddr_experimental:1008
  assign n373 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1008
  assign n375 = n373 == 8'b10001111;
  // port/experimental/system_bios_ddr_experimental:1007
  assign n376 = n372 | n375;
  // port/experimental/system_bios_ddr_experimental:1008
  assign n377 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1008
  assign n379 = n377 == 8'b11001101;
  // port/experimental/system_bios_ddr_experimental:1008
  assign n380 = n376 | n379;
  // port/experimental/system_bios_ddr_experimental:1004
  assign n381 = n380 & evolution_menu_mode;
  // port/experimental/system_bios_ddr_experimental:1004
  assign n382 = n381 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1017
  assign n385 = a[7:6]; // extract
  // port/experimental/system_bios_ddr_experimental:1017
  assign n387 = n385 == 2'b11;
  // port/experimental/system_bios_ddr_experimental:1017
  assign n388 = n387 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1018
  assign n391 = a[7:6]; // extract
  // port/experimental/system_bios_ddr_experimental:1018
  assign n393 = n391 == 2'b00;
  // port/experimental/system_bios_ddr_experimental:1018
  assign n394 = a[0]; // extract
  // port/experimental/system_bios_ddr_experimental:1018
  assign n395 = a[5:3]; // extract
  // port/experimental/system_bios_ddr_experimental:1018
  assign n397 = n395 == 3'b000;
  // port/experimental/system_bios_ddr_experimental:1018
  assign n398 = n397 & effective_gg;
  // port/experimental/system_bios_ddr_experimental:1018
  assign n399 = n394 | n398;
  // port/experimental/system_bios_ddr_experimental:1018
  assign n400 = n399 & n393;
  // port/experimental/system_bios_ddr_experimental:1018
  assign n401 = n400 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1019
  assign n404 = a[7:3]; // extract
  // port/experimental/system_bios_ddr_experimental:1019
  assign n406 = n404 == 5'b00000;
  // port/experimental/system_bios_ddr_experimental:1019
  assign n407 = n406 & effective_gg;
  // port/experimental/system_bios_ddr_experimental:1019
  assign n408 = a[2:1]; // extract
  // port/experimental/system_bios_ddr_experimental:1019
  assign n410 = n408 != 2'b11;
  // port/experimental/system_bios_ddr_experimental:1019
  assign n411 = n410 & n407;
  // port/experimental/system_bios_ddr_experimental:1019
  assign n412 = n411 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1020
  assign n415 = a[7:3]; // extract
  // port/experimental/system_bios_ddr_experimental:1020
  assign n417 = n415 == 5'b00000;
  // port/experimental/system_bios_ddr_experimental:1020
  assign n418 = n417 & effective_gg;
  // port/experimental/system_bios_ddr_experimental:1020
  assign n419 = a[2:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1020
  assign n421 = n419 != 3'b111;
  // port/experimental/system_bios_ddr_experimental:1020
  assign n422 = n421 & n418;
  // port/experimental/system_bios_ddr_experimental:1020
  assign n423 = n422 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1021
  assign n426 = systeme & io_upper_port;
  // port/experimental/system_bios_ddr_experimental:1021
  assign n427 = n426 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1022
  assign n430 = ~gg;
  // port/experimental/system_bios_ddr_experimental:1022
  assign n431 = ~systeme;
  // port/experimental/system_bios_ddr_experimental:1022
  assign n432 = n431 & n430;
  // port/experimental/system_bios_ddr_experimental:1022
  assign n433 = sc3000_en | sk1100_en;
  // port/experimental/system_bios_ddr_experimental:1022
  assign n434 = n433 & n432;
  // port/experimental/system_bios_ddr_experimental:1022
  assign n435 = n434 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1023
  assign n438 = a[7:5]; // extract
  // port/experimental/system_bios_ddr_experimental:1023
  assign n440 = n438 == 3'b110;
  // port/experimental/system_bios_ddr_experimental:1023
  assign n441 = io_sc_mode & n440;
  // port/experimental/system_bios_ddr_experimental:1023
  assign n442 = n441 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1024
  assign n445 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1024
  assign n447 = n445 == 8'b11011110;
  // port/experimental/system_bios_ddr_experimental:1024
  assign n448 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1024
  assign n450 = n448 == 8'b11011111;
  // port/experimental/system_bios_ddr_experimental:1024
  assign n451 = n447 | n450;
  // port/experimental/system_bios_ddr_experimental:1024
  assign n452 = palettemode & n451;
  // port/experimental/system_bios_ddr_experimental:1024
  assign n453 = ~gg;
  // port/experimental/system_bios_ddr_experimental:1024
  assign n454 = n453 & n452;
  // port/experimental/system_bios_ddr_experimental:1024
  assign n455 = ~systeme;
  // port/experimental/system_bios_ddr_experimental:1024
  assign n456 = n455 & n454;
  // port/experimental/system_bios_ddr_experimental:1024
  assign n457 = n456 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1025
  assign n460 = a[7:5]; // extract
  // port/experimental/system_bios_ddr_experimental:1025
  assign n462 = n460 == 3'b111;
  // port/experimental/system_bios_ddr_experimental:1025
  assign n463 = sc_multicart_en & n462;
  // port/experimental/system_bios_ddr_experimental:1025
  assign n464 = ~gg;
  // port/experimental/system_bios_ddr_experimental:1025
  assign n465 = n464 & n463;
  // port/experimental/system_bios_ddr_experimental:1025
  assign n466 = ~systeme;
  // port/experimental/system_bios_ddr_experimental:1025
  assign n467 = n466 & n465;
  // port/experimental/system_bios_ddr_experimental:1025
  assign n468 = n467 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1027
  assign n470 = a[10:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1027
  assign n472 = {3'b000, n470};
  // port/experimental/system_bios_ddr_experimental:1027
  assign n473 = sc3000_en ? n472 : n475;
  // port/experimental/system_bios_ddr_experimental:1028
  assign n474 = a[13:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1027
  assign n475 = systeme ? n474 : n478;
  // port/experimental/system_bios_ddr_experimental:1029
  assign n476 = a[12:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1029
  assign n478 = {1'b0, n476};
  // port/experimental/system_bios_ddr_experimental:1039
  assign n480 = {8'b00000000, eeprom_nvram_a};
  // port/experimental/system_bios_ddr_experimental:1040
  assign n481 = eeprom_enabled ? n480 : n488;
  // port/experimental/system_bios_ddr_experimental:1041
  assign n482 = a[10:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1041
  assign n484 = {4'b0000, n482};
  // port/experimental/system_bios_ddr_experimental:1041
  assign n486 = sc_cart_ram == 2'b01;
  // port/experimental/system_bios_ddr_experimental:1041
  assign n487 = n486 & sc3000_en;
  // port/experimental/system_bios_ddr_experimental:1040
  assign n488 = n487 ? n484 : n495;
  // port/experimental/system_bios_ddr_experimental:1042
  assign n489 = a[13:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1042
  assign n491 = {1'b0, n489};
  // port/experimental/system_bios_ddr_experimental:1042
  assign n493 = sc_cart_ram == 2'b10;
  // port/experimental/system_bios_ddr_experimental:1042
  assign n494 = n493 & sc3000_en;
  // port/experimental/system_bios_ddr_experimental:1041
  assign n495 = n494 ? n491 : n501;
  // port/experimental/system_bios_ddr_experimental:1043
  assign n496 = a[14:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1043
  assign n498 = sc_cart_ram == 2'b11;
  // port/experimental/system_bios_ddr_experimental:1043
  assign n499 = n498 & sc3000_en;
  // port/experimental/system_bios_ddr_experimental:1043
  assign n500 = n499 | mapper_castle;
  // port/experimental/system_bios_ddr_experimental:1042
  assign n501 = n500 ? n496 : n505;
  // port/experimental/system_bios_ddr_experimental:1044
  assign n502 = a[12:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1044
  assign n504 = {2'b00, n502};
  // port/experimental/system_bios_ddr_experimental:1043
  assign n505 = dahjee_cart_access ? n504 : n510;
  // port/experimental/system_bios_ddr_experimental:1045
  assign n506 = a[14]; // extract
  // port/experimental/system_bios_ddr_experimental:1045
  assign n507 = ~n506;
  // port/experimental/system_bios_ddr_experimental:1045
  assign n508 = nvram_p & n507;
  // port/experimental/system_bios_ddr_experimental:1045
  assign n509 = a[13:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1045
  assign n510 = {n508, n509};
  // port/experimental/system_bios_ddr_experimental:1047
  assign n511 = eeprom_enabled ? eeprom_nvram_we : nvram_wr;
  // port/experimental/system_bios_ddr_experimental:1048
  assign n512 = eeprom_enabled ? eeprom_nvram_di : d_in;
  // port/experimental/system_bios_ddr_experimental:1051
  sprom_Brtl_14_8_4176bb1d137d5ed1ec3983889588837cfdfebd1c boot_rom_inst (
    .address(n513),
    .clock(clk_sys),
    .q(boot_rom_d_out));
  // port/experimental/system_bios_ddr_experimental:1060
  assign n513 = a[13:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1065
  assign n517 = evolution_3ffe != 8'b10000111;
  // port/experimental/system_bios_ddr_experimental:1064
  assign n518 = n517 & mapper_evolution;
  // port/experimental/system_bios_ddr_experimental:1066
  assign n520 = evolution_3ffe != 8'b10010111;
  // port/experimental/system_bios_ddr_experimental:1065
  assign n521 = n520 & n518;
  // port/experimental/system_bios_ddr_experimental:1067
  assign n523 = evolution_3ffe != 8'b11000111;
  // port/experimental/system_bios_ddr_experimental:1066
  assign n524 = n523 & n521;
  // port/experimental/system_bios_ddr_experimental:1064
  assign n525 = n524 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1072
  assign n528 = ~evolution_menu_mode;
  // port/experimental/system_bios_ddr_experimental:1071
  assign n529 = n528 & mapper_evolution;
  // port/experimental/system_bios_ddr_experimental:1073
  assign n531 = evolution_8d == 8'b01000111;
  // port/experimental/system_bios_ddr_experimental:1072
  assign n532 = n531 & n529;
  // port/experimental/system_bios_ddr_experimental:1074
  assign n534 = evolution_8e == 8'b00000000;
  // port/experimental/system_bios_ddr_experimental:1073
  assign n535 = n534 & n532;
  // port/experimental/system_bios_ddr_experimental:1075
  assign n537 = evolution_8f == 8'b00110110;
  // port/experimental/system_bios_ddr_experimental:1074
  assign n538 = n537 & n535;
  // port/experimental/system_bios_ddr_experimental:1076
  assign n540 = evolution_63 == 8'b00011000;
  // port/experimental/system_bios_ddr_experimental:1075
  assign n541 = n540 & n538;
  // port/experimental/system_bios_ddr_experimental:1071
  assign n542 = n541 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1082
  assign n544 = gg | evolution_gg_mode;
  // port/experimental/system_bios_ddr_experimental:1083
  assign n545 = bootloader_n | cart_precedence;
  // port/experimental/system_bios_ddr_experimental:1083
  assign n546 = mapper_evolution & n545;
  // port/experimental/system_bios_ddr_experimental:1084
  assign n547 = evolution_3ffe[1]; // extract
  // port/experimental/system_bios_ddr_experimental:1084
  assign n548 = ~n547;
  // port/experimental/system_bios_ddr_experimental:1083
  assign n549 = n546 & n548;
  // port/experimental/system_bios_ddr_experimental:1082
  assign n550 = n544 | n549;
  // port/experimental/system_bios_ddr_experimental:1085
  assign n551 = gg | evolution_gg_mode;
  // port/experimental/system_bios_ddr_experimental:1087
  evolution_rom_address_Brtl evolution_rom_address_inst (
    .evolution_game_bank61(evolution_game_bank61),
    .evolution_game_bank62(evolution_game_bank62),
    .evolution_prev_game_bank61(evolution_prev_game_bank61),
    .evolution_prev_game_bank62(evolution_prev_game_bank62),
    .evolution_launch_fetch_addr(evolution_launch_fetch_addr),
    .evolution_3ffe(evolution_3ffe),
    .mapper_evolution(mapper_evolution),
    .rom_a_i(rom_a_i),
    .rom_a(\evolution_rom_address_inst.rom_a ));
  // port/experimental/system_bios_ddr_experimental:1107
  sms_bios_ddr_adapter ext_bios_inst (
    .clk(clk_sys),
    .rst(n556),
    .cpu_a(a),
    .rom_a_i(n557),
    .mreq_n(mreq_n),
    .rd_n(rd_n),
    .bootloader_n(bootloader_n),
    .gg_bios_en(gg_bios_en),
    .cart_memory_selected(cart_memory_selected),
    .ext_bios_sel(ext_bios_sel),
    .ext_bios_loaded(ext_bios_loaded),
    .bioswen(BIOSWEN),
    .sc3000_en(sc3000_en),
    .sc_cart_ram(sc_cart_ram),
    .mapper_castle(mapper_castle),
    .sc_multicart_en(sc_multicart_en),
    .eeprom_bus_active(eeprom_bus_active),
    .nvram_e(nvram_e),
    .nvram_ex(nvram_ex),
    .nvram_cme(nvram_cme),
    .dahjee_cart_access(dahjee_cart_access),
    .core_ce(ce_z80),
    .fault_clear(bios_ddr_fault_clear),
    .base(bios_ddr_base),
    .invalidate(bios_ddr_invalidate),
    .arready(bios_ddr_arready),
    .rvalid(bios_ddr_rvalid),
    .rdata(bios_ddr_rdata),
    .rresp(bios_ddr_rresp),
    .rlast(bios_ddr_rlast),
    .freeze(\ext_bios_inst.freeze ),
    .valid(),
    .fault(\ext_bios_inst.fault ),
    .data(ext_bios_d_out),
    .invalidate_ready(\ext_bios_inst.invalidate_ready ),
    .busy(\ext_bios_inst.busy ),
    .arvalid(\ext_bios_inst.arvalid ),
    .araddr(\ext_bios_inst.araddr ),
    .rready(\ext_bios_inst.rready ));
  // port/experimental/system_bios_ddr_experimental:1108
  assign n556 = ~RESET_n;
  // port/experimental/system_bios_ddr_experimental:1108
  assign n557 = rom_a_i[17:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1122
  assign n566 = ROMAD[13:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1122
  assign n567 = GG_BIOSWEN ? n566 : n568;
  // port/experimental/system_bios_ddr_experimental:1122
  assign n568 = a[13:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1125
  spram_Brtl_14_8_41b67121d80451a1215f2cb3ab96d324e3c3d87d ext_gg_bios_inst (
    .address(ext_gg_bios_addr),
    .clock(clk_sys),
    .data(ROMDT),
    .wren(ext_gg_bios_wren),
    .q(ext_gg_bios_d_out));
  // port/experimental/system_bios_ddr_experimental:1138
  MC8123_rom_decrypt mc8123_inst (
    .clk(clk_sys),
    .m1(n570),
    .a(a),
    .prog_d(rom_do),
    .key_d(key_d),
    .d(mc8123_d_out),
    .key_a(\mc8123_inst.key_a ));
  // port/experimental/system_bios_ddr_experimental:1142
  assign n570 = ~m1_n;
  // port/experimental/system_bios_ddr_experimental:1150
  SEGASYS1_DECT2 segadect2_inst (
    .clk(clk_sys),
    .mrom_m1(n573),
    .mrom_ad(n574),
    .rdt(rom_do),
    .ROMCL(ROMCL),
    .ROMAD(ROMAD),
    .ROMDT(ROMDT),
    .ROMEN(ROMEN),
    .mrom_dt(segadect2_d_out),
    .rad());
  // port/experimental/system_bios_ddr_experimental:1154
  assign n573 = ~m1_n;
  // port/experimental/system_bios_ddr_experimental:1155
  assign n574 = a[14:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1168
  cart_eeprom_Brtl cart_eeprom_inst (
    .clk_sys(clk_sys),
    .ce_cpu(ce_cpu),
    .reset_n(RESET_n),
    .soft_reset(eeprom_soft_reset),
    .a(a),
    .d_in(d_in),
    .wr_n(wr_n),
    .mreq_n(mreq_n),
    .enabled(eeprom_enabled),
    .mapper_eeprom(mapper_eeprom),
    .nvram_do(nvram_q),
    .ss_in(eeprom_ss_in),
    .ss_set(eeprom_ss_set),
    .d_out(eeprom_d_out),
    .bus_active(eeprom_bus_active),
    .nvram_a(eeprom_nvram_a),
    .nvram_di(eeprom_nvram_di),
    .nvram_we(eeprom_nvram_we),
    .ss_out(eeprom_ss_out_i));
  // port/experimental/system_bios_ddr_experimental:1194
  memory_bus_Brtl memory_bus_inst (
    .a(a),
    .sc3000_en(sc3000_en),
    .sc_cart_ram(sc_cart_ram),
    .mapper_castle(mapper_castle),
    .sc_multicart_en(sc_multicart_en),
    .wr_n(wr_n),
    .rd_n(rd_n),
    .mreq_n(mreq_n),
    .ss_freeze(ss_freeze),
    .mapper_eeprom(mapper_eeprom),
    .nvram_e(nvram_e),
    .nvram_ex(nvram_ex),
    .nvram_cme(nvram_cme),
    .dahjee_cart_access(dahjee_cart_access),
    .eeprom_bus_active(eeprom_bus_active),
    .eeprom_d_out(eeprom_d_out),
    .nvram_d_out(nvram_d_out),
    .ram_d_out(ram_d_out),
    .irom_d_out(irom_d_out),
    .ram_wr(ram_wr),
    .nvram_wr(nvram_wr),
    .rom_rd(\memory_bus_inst.rom_rd ),
    .memory_d_out(memory_d_out));
  // port/experimental/system_bios_ddr_experimental:1222
  assign n586 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:1222
  assign n587 = m1_n & n586;
  // port/experimental/system_bios_ddr_experimental:1222
  assign n588 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1222
  assign n590 = n588 == 8'b00000110;
  // port/experimental/system_bios_ddr_experimental:1222
  assign n591 = n590 & n587;
  // port/experimental/system_bios_ddr_experimental:1222
  assign n592 = effective_gg & n591;
  // port/experimental/system_bios_ddr_experimental:1222
  assign n593 = n592 ? wr_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1223
  assign n595 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:1223
  assign n596 = m1_n & n595;
  // port/experimental/system_bios_ddr_experimental:1223
  assign n597 = ~evolution_io_port;
  // port/experimental/system_bios_ddr_experimental:1223
  assign n598 = n597 & n596;
  // port/experimental/system_bios_ddr_experimental:1224
  assign n599 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1224
  assign n601 = n599 == 8'b10001001;
  // port/experimental/system_bios_ddr_experimental:1224
  assign n602 = n601 & evolution_menu_mode;
  // port/experimental/system_bios_ddr_experimental:1224
  assign n603 = ~n602;
  // port/experimental/system_bios_ddr_experimental:1223
  assign n604 = n603 & n598;
  // port/experimental/system_bios_ddr_experimental:1225
  assign n605 = a[7:6]; // extract
  // port/experimental/system_bios_ddr_experimental:1225
  assign n607 = n605 == 2'b10;
  // port/experimental/system_bios_ddr_experimental:1224
  assign n608 = n607 & n604;
  // port/experimental/system_bios_ddr_experimental:1225
  assign n609 = a[2]; // extract
  // port/experimental/system_bios_ddr_experimental:1225
  assign n610 = ~n609;
  // port/experimental/system_bios_ddr_experimental:1225
  assign n611 = ~systeme;
  // port/experimental/system_bios_ddr_experimental:1225
  assign n612 = n610 | n611;
  // port/experimental/system_bios_ddr_experimental:1225
  assign n613 = n612 & n608;
  // port/experimental/system_bios_ddr_experimental:1223
  assign n614 = n613 ? wr_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1226
  assign n616 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:1226
  assign n617 = m1_n & n616;
  // port/experimental/system_bios_ddr_experimental:1226
  assign n618 = a[7:6]; // extract
  // port/experimental/system_bios_ddr_experimental:1226
  assign n620 = n618 == 2'b10;
  // port/experimental/system_bios_ddr_experimental:1226
  assign n621 = n620 & n617;
  // port/experimental/system_bios_ddr_experimental:1226
  assign n622 = a[2]; // extract
  // port/experimental/system_bios_ddr_experimental:1226
  assign n623 = systeme & n622;
  // port/experimental/system_bios_ddr_experimental:1226
  assign n624 = n623 & n621;
  // port/experimental/system_bios_ddr_experimental:1226
  assign n625 = n624 ? wr_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n627 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n628 = m1_n & n627;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n629 = ~evolution_io_port;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n630 = n629 & n628;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n631 = a[7:6]; // extract
  // port/experimental/system_bios_ddr_experimental:1227
  assign n633 = n631 == 2'b01;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n634 = a[7:6]; // extract
  // port/experimental/system_bios_ddr_experimental:1227
  assign n636 = n634 == 2'b10;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n637 = n633 | n636;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n638 = n637 & n630;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n639 = a[2]; // extract
  // port/experimental/system_bios_ddr_experimental:1227
  assign n640 = ~n639;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n641 = ~systeme;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n642 = n640 | n641;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n643 = n642 & n638;
  // port/experimental/system_bios_ddr_experimental:1227
  assign n644 = n643 ? rd_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1228
  assign n646 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:1228
  assign n647 = m1_n & n646;
  // port/experimental/system_bios_ddr_experimental:1228
  assign n648 = a[7:6]; // extract
  // port/experimental/system_bios_ddr_experimental:1228
  assign n650 = n648 == 2'b01;
  // port/experimental/system_bios_ddr_experimental:1228
  assign n651 = a[7:6]; // extract
  // port/experimental/system_bios_ddr_experimental:1228
  assign n653 = n651 == 2'b10;
  // port/experimental/system_bios_ddr_experimental:1228
  assign n654 = n650 | n653;
  // port/experimental/system_bios_ddr_experimental:1228
  assign n655 = n654 & n647;
  // port/experimental/system_bios_ddr_experimental:1228
  assign n656 = a[2]; // extract
  // port/experimental/system_bios_ddr_experimental:1228
  assign n657 = systeme & n656;
  // port/experimental/system_bios_ddr_experimental:1228
  assign n658 = n657 & n655;
  // port/experimental/system_bios_ddr_experimental:1228
  assign n659 = n658 ? rd_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1229
  assign n661 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:1229
  assign n662 = m1_n & n661;
  // port/experimental/system_bios_ddr_experimental:1229
  assign n663 = ~evolution_io_port;
  // port/experimental/system_bios_ddr_experimental:1229
  assign n664 = n663 & n662;
  // port/experimental/system_bios_ddr_experimental:1229
  assign n665 = a[7:6]; // extract
  // port/experimental/system_bios_ddr_experimental:1229
  assign n667 = n665 == 2'b01;
  // port/experimental/system_bios_ddr_experimental:1229
  assign n668 = n667 & n664;
  // port/experimental/system_bios_ddr_experimental:1229
  assign n669 = a[2]; // extract
  // port/experimental/system_bios_ddr_experimental:1229
  assign n670 = ~n669;
  // port/experimental/system_bios_ddr_experimental:1229
  assign n671 = ~systeme;
  // port/experimental/system_bios_ddr_experimental:1229
  assign n672 = n670 | n671;
  // port/experimental/system_bios_ddr_experimental:1229
  assign n673 = n672 & n668;
  // port/experimental/system_bios_ddr_experimental:1229
  assign n674 = n673 ? wr_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1230
  assign n676 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:1230
  assign n677 = m1_n & n676;
  // port/experimental/system_bios_ddr_experimental:1230
  assign n678 = a[7:6]; // extract
  // port/experimental/system_bios_ddr_experimental:1230
  assign n680 = n678 == 2'b01;
  // port/experimental/system_bios_ddr_experimental:1230
  assign n681 = n680 & n677;
  // port/experimental/system_bios_ddr_experimental:1230
  assign n682 = a[2]; // extract
  // port/experimental/system_bios_ddr_experimental:1230
  assign n683 = systeme & n682;
  // port/experimental/system_bios_ddr_experimental:1230
  assign n684 = n683 & n681;
  // port/experimental/system_bios_ddr_experimental:1230
  assign n685 = n684 ? wr_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1231
  assign n687 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:1231
  assign n688 = m1_n & n687;
  // port/experimental/system_bios_ddr_experimental:1231
  assign n689 = a[7:6]; // extract
  // port/experimental/system_bios_ddr_experimental:1231
  assign n691 = n689 == 2'b00;
  // port/experimental/system_bios_ddr_experimental:1231
  assign n692 = n691 & n688;
  // port/experimental/system_bios_ddr_experimental:1231
  assign n693 = a[0]; // extract
  // port/experimental/system_bios_ddr_experimental:1231
  assign n694 = ~n693;
  // port/experimental/system_bios_ddr_experimental:1231
  assign n695 = n694 & n692;
  // port/experimental/system_bios_ddr_experimental:1231
  assign n696 = n695 ? wr_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1234
  assign n698 = io_sms_port | io_systeme_port;
  // port/experimental/system_bios_ddr_experimental:1235
  assign n699 = n698 | io_sc_mc_port;
  // port/experimental/system_bios_ddr_experimental:1236
  assign n700 = n699 | io_sc_ppi_port;
  // port/experimental/system_bios_ddr_experimental:1237
  assign n701 = n700 | io_sc_legacy_port;
  // port/experimental/system_bios_ddr_experimental:1232
  assign n702 = n701 & io_cycle;
  // port/experimental/system_bios_ddr_experimental:1232
  assign n703 = n702 ? wr_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1243
  assign n705 = ~io_sc_mode;
  // port/experimental/system_bios_ddr_experimental:1243
  assign n706 = n705 & io_upper_port;
  // port/experimental/system_bios_ddr_experimental:1243
  assign n707 = n706 | io_sc_ppi_port;
  // port/experimental/system_bios_ddr_experimental:1244
  assign n708 = n707 | io_gg_port;
  // port/experimental/system_bios_ddr_experimental:1245
  assign n709 = n708 | evolution_io_port;
  // port/experimental/system_bios_ddr_experimental:1241
  assign n710 = n709 & io_cycle;
  // port/experimental/system_bios_ddr_experimental:1241
  assign n711 = n710 ? rd_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1249
  assign n713 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:1249
  assign n714 = m1_n & n713;
  // port/experimental/system_bios_ddr_experimental:1249
  assign n715 = a[7:1]; // extract
  // port/experimental/system_bios_ddr_experimental:1249
  assign n717 = n715 == 7'b1111000;
  // port/experimental/system_bios_ddr_experimental:1249
  assign n718 = n717 & n714;
  // port/experimental/system_bios_ddr_experimental:1249
  assign n719 = ~mapper_evolution;
  // port/experimental/system_bios_ddr_experimental:1249
  assign n720 = n719 & n718;
  // port/experimental/system_bios_ddr_experimental:1249
  assign n721 = n720 ? wr_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1250
  assign n723 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:1250
  assign n724 = m1_n & n723;
  // port/experimental/system_bios_ddr_experimental:1250
  assign n725 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1250
  assign n727 = n725 == 8'b11110010;
  // port/experimental/system_bios_ddr_experimental:1250
  assign n728 = n727 & n724;
  // port/experimental/system_bios_ddr_experimental:1250
  assign n729 = ~mapper_evolution;
  // port/experimental/system_bios_ddr_experimental:1250
  assign n730 = n729 & n728;
  // port/experimental/system_bios_ddr_experimental:1250
  assign n731 = n730 ? wr_n : 1'b1;
  // port/experimental/system_bios_ddr_experimental:1251
  assign n733 = ~systeme;
  // port/experimental/system_bios_ddr_experimental:1251
  assign n734 = n733 ? vdp_irq_n : vdp2_irq_n;
  // port/experimental/system_bios_ddr_experimental:1253
  assign n735 = ~wr_n;
  // port/experimental/system_bios_ddr_experimental:1253
  assign n736 = ~ss_freeze;
  // port/experimental/system_bios_ddr_experimental:1253
  assign n737 = ~mreq_n;
  // port/experimental/system_bios_ddr_experimental:1253
  assign n738 = n737 & n736;
  // port/experimental/system_bios_ddr_experimental:1253
  assign n739 = a[15:14]; // extract
  // port/experimental/system_bios_ddr_experimental:1253
  assign n741 = n739 == 2'b10;
  // port/experimental/system_bios_ddr_experimental:1253
  assign n742 = n741 & n738;
  // port/experimental/system_bios_ddr_experimental:1253
  assign n743 = vdp_cpu_bank & n742;
  // port/experimental/system_bios_ddr_experimental:1253
  assign n744 = systeme & n743;
  // port/experimental/system_bios_ddr_experimental:1253
  assign n745 = n744 ? n735 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1254
  assign n747 = ~wr_n;
  // port/experimental/system_bios_ddr_experimental:1254
  assign n748 = ~ss_freeze;
  // port/experimental/system_bios_ddr_experimental:1254
  assign n749 = ~mreq_n;
  // port/experimental/system_bios_ddr_experimental:1254
  assign n750 = n749 & n748;
  // port/experimental/system_bios_ddr_experimental:1254
  assign n751 = a[15:14]; // extract
  // port/experimental/system_bios_ddr_experimental:1254
  assign n753 = n751 == 2'b10;
  // port/experimental/system_bios_ddr_experimental:1254
  assign n754 = n753 & n750;
  // port/experimental/system_bios_ddr_experimental:1254
  assign n755 = ~vdp_cpu_bank;
  // port/experimental/system_bios_ddr_experimental:1254
  assign n756 = n755 & n754;
  // port/experimental/system_bios_ddr_experimental:1254
  assign n757 = systeme & n756;
  // port/experimental/system_bios_ddr_experimental:1254
  assign n758 = n757 ? n747 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1255
  assign n760 = systeme & vdp2_y1;
  // port/experimental/system_bios_ddr_experimental:1255
  assign n761 = vdp_enables[1]; // extract
  // port/experimental/system_bios_ddr_experimental:1255
  assign n762 = ~n761;
  // port/experimental/system_bios_ddr_experimental:1255
  assign n763 = n762 & n760;
  // port/experimental/system_bios_ddr_experimental:1255
  assign n764 = n763 ? vdp2_color : n767;
  // port/experimental/system_bios_ddr_experimental:1255
  assign n765 = vdp_enables[0]; // extract
  // port/experimental/system_bios_ddr_experimental:1255
  assign n766 = ~n765;
  // port/experimental/system_bios_ddr_experimental:1255
  assign n767 = n766 ? vdp_color : 12'b000000000000;
  // port/experimental/system_bios_ddr_experimental:1257
  assign n770 = ~ext_bios_sel;
  // port/experimental/system_bios_ddr_experimental:1257
  assign n771 = n770 | ext_bios_loaded;
  // port/experimental/system_bios_ddr_experimental:1257
  assign n772 = n771 & bios_en;
  // port/experimental/system_bios_ddr_experimental:1257
  assign n773 = ext_gg_bios_loaded & gg_bios_en;
  // port/experimental/system_bios_ddr_experimental:1257
  assign n774 = n772 | n773;
  // port/experimental/system_bios_ddr_experimental:1257
  assign n775 = n774 ? 1'b1 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1261
  assign n777 = media_control[1]; // extract
  // port/experimental/system_bios_ddr_experimental:1261
  assign n778 = io_state_out_i[30:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1261
  assign n779 = {n777, n778};
  // port/experimental/system_bios_ddr_experimental:1265
  assign n783 = ~RESET_n;
  // port/experimental/system_bios_ddr_experimental:1267
  assign n784 = ~gg;
  // port/experimental/system_bios_ddr_experimental:1267
  assign n785 = n784 & bios_en;
  // port/experimental/system_bios_ddr_experimental:1267
  assign n786 = ext_bios_sel & n785;
  // port/experimental/system_bios_ddr_experimental:1268
  assign n787 = ext_bios_loaded & n786;
  // port/experimental/system_bios_ddr_experimental:1267
  assign n790 = n787 ? 3'b111 : 3'b101;
  // port/experimental/system_bios_ddr_experimental:1278
  assign n791 = io_state_in[31]; // extract
  // port/experimental/system_bios_ddr_experimental:1278
  assign n793 = {1'b1, n791};
  // port/experimental/system_bios_ddr_experimental:1278
  assign n795 = {n793, 1'b1};
  // port/experimental/system_bios_ddr_experimental:1279
  assign n796 = ~ss_freeze;
  // port/experimental/system_bios_ddr_experimental:1279
  assign n797 = ~ctl_wr_n;
  // port/experimental/system_bios_ddr_experimental:1279
  assign n798 = n797 & n796;
  // port/experimental/system_bios_ddr_experimental:1279
  assign n799 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1279
  assign n801 = n799 == 8'b00111110;
  // port/experimental/system_bios_ddr_experimental:1279
  assign n802 = n801 & n798;
  // port/experimental/system_bios_ddr_experimental:1280
  assign n803 = d_in[7:5]; // extract
  // port/experimental/system_bios_ddr_experimental:1279
  assign n804 = n802 ? n803 : media_control;
  // port/experimental/system_bios_ddr_experimental:1276
  assign n805 = io_state_set ? n795 : n804;
  // port/experimental/system_bios_ddr_experimental:1273
  assign n807 = mapper_set ? 3'b101 : n805;
  // port/experimental/system_bios_ddr_experimental:1265
  assign n808 = n783 ? n790 : n807;
  // port/experimental/system_bios_ddr_experimental:1288
  assign n814 = ~RESET_n;
  // port/experimental/system_bios_ddr_experimental:1289
  assign n815 = ~active_bios;
  // port/experimental/system_bios_ddr_experimental:1296
  assign n816 = evolution_ss_in[31:16]; // extract
  // port/experimental/system_bios_ddr_experimental:1296
  assign n818 = n816 == 16'b1110000100110010;
  // port/experimental/system_bios_ddr_experimental:1295
  assign n819 = n818 & mapper_evolution;
  // port/experimental/system_bios_ddr_experimental:1301
  assign n820 = mapper_in[54]; // extract
  // port/experimental/system_bios_ddr_experimental:1295
  assign n822 = n819 ? 1'b1 : n820;
  // port/experimental/system_bios_ddr_experimental:1303
  assign n823 = ~ss_freeze;
  // port/experimental/system_bios_ddr_experimental:1303
  assign n824 = ~ctl_wr_n;
  // port/experimental/system_bios_ddr_experimental:1303
  assign n825 = n824 & n823;
  // port/experimental/system_bios_ddr_experimental:1304
  assign n826 = ext_bios_loaded & ext_bios_sel;
  // port/experimental/system_bios_ddr_experimental:1305
  assign n827 = ext_gg_bios_loaded & gg_bios_en;
  // port/experimental/system_bios_ddr_experimental:1304
  assign n828 = n826 | n827;
  // port/experimental/system_bios_ddr_experimental:1312
  assign n829 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1312
  assign n831 = n829 == 8'b00111110;
  // port/experimental/system_bios_ddr_experimental:1313
  assign n832 = d_in[3]; // extract
  // port/experimental/system_bios_ddr_experimental:1312
  assign n833 = n831 ? n832 : bootloader_n;
  // port/experimental/system_bios_ddr_experimental:1315
  assign n834 = ~bootloader_n;
  // port/experimental/system_bios_ddr_experimental:1315
  assign n836 = n834 ? 1'b1 : bootloader_n;
  // port/experimental/system_bios_ddr_experimental:1304
  assign n837 = n828 ? n833 : n836;
  // port/experimental/system_bios_ddr_experimental:1303
  assign n838 = n825 ? n837 : bootloader_n;
  // port/experimental/system_bios_ddr_experimental:1290
  assign n839 = mapper_set ? n822 : n838;
  // port/experimental/system_bios_ddr_experimental:1288
  assign n840 = n814 ? n815 : n839;
  // port/experimental/system_bios_ddr_experimental:1334
  assign n843 = ext_bios_loaded & ext_bios_sel;
  // port/experimental/system_bios_ddr_experimental:1334
  assign n844 = n843 ? ext_bios_d_out : boot_rom_d_out;
  // port/experimental/system_bios_ddr_experimental:1337
  assign n845 = bootloader_n & mapper_janggun;
  // port/experimental/system_bios_ddr_experimental:1337
  assign n846 = a[15:13]; // extract
  // port/experimental/system_bios_ddr_experimental:1337
  assign n848 = n846 == 3'b010;
  // port/experimental/system_bios_ddr_experimental:1337
  assign n849 = n848 & n845;
  // port/experimental/system_bios_ddr_experimental:1337
  assign n850 = n849 ? jang_rev1 : n856;
  // port/experimental/system_bios_ddr_experimental:1338
  assign n851 = bootloader_n & mapper_janggun;
  // port/experimental/system_bios_ddr_experimental:1338
  assign n852 = a[15:13]; // extract
  // port/experimental/system_bios_ddr_experimental:1338
  assign n854 = n852 == 3'b011;
  // port/experimental/system_bios_ddr_experimental:1338
  assign n855 = n854 & n851;
  // port/experimental/system_bios_ddr_experimental:1337
  assign n856 = n855 ? jang_rev2 : n862;
  // port/experimental/system_bios_ddr_experimental:1339
  assign n857 = bootloader_n & mapper_janggun;
  // port/experimental/system_bios_ddr_experimental:1339
  assign n858 = a[15:13]; // extract
  // port/experimental/system_bios_ddr_experimental:1339
  assign n860 = n858 == 3'b100;
  // port/experimental/system_bios_ddr_experimental:1339
  assign n861 = n860 & n857;
  // port/experimental/system_bios_ddr_experimental:1338
  assign n862 = n861 ? jang_rev3 : n868;
  // port/experimental/system_bios_ddr_experimental:1340
  assign n863 = bootloader_n & mapper_janggun;
  // port/experimental/system_bios_ddr_experimental:1340
  assign n864 = a[15:13]; // extract
  // port/experimental/system_bios_ddr_experimental:1340
  assign n866 = n864 == 3'b101;
  // port/experimental/system_bios_ddr_experimental:1340
  assign n867 = n866 & n863;
  // port/experimental/system_bios_ddr_experimental:1339
  assign n868 = n867 ? jang_rev4 : 1'b0;
  // port/experimental/system_bios_ddr_experimental:1343
  memory_decode_Brtl memory_decode_inst (
    .gg(gg),
    .mapper_evolution(mapper_evolution),
    .gg_bios_en(gg_bios_en),
    .bios_en(bios_en),
    .ext_bios_sel(ext_bios_sel),
    .ext_bios_loaded(ext_bios_loaded),
    .dbr(dbr),
    .bootloader_n(bootloader_n),
    .ext_gg_bios_loaded(ext_gg_bios_loaded),
    .mapper_dahjee_a(mapper_dahjee_a),
    .use_zem(use_zem),
    .mapper_4pak(mapper_4pak),
    .mapper_codies(mapper_codies),
    .systeme(systeme),
    .sc3000_en(sc3000_en),
    .sc_multicart_en(sc_multicart_en),
    .mapper_linear(mapper_linear),
    .mapper_janggun(mapper_janggun),
    .a(a),
    .media_control(media_control),
    .bank0(bank0),
    .bank1(bank1),
    .bank2(bank2),
    .bank3(bank3),
    .nem_bank0(nem_bank0),
    .rom_bank(rom_bank),
    .sc_multicart_page(sc_multicart_page),
    .jang_bank1(jang_bank1),
    .jang_bank2(jang_bank2),
    .jang_bank3(jang_bank3),
    .jang_bank4(jang_bank4),
    .cart_precedence_out(cart_precedence),
    .cart_memory_selected_out(cart_memory_selected),
    .dahjee_cart_access_out(dahjee_cart_access),
    .rom_a_i_out(rom_a_i));
  // port/experimental/system_bios_ddr_experimental:1381
  assign n874 = ~bootloader_n;
  // port/experimental/system_bios_ddr_experimental:1381
  assign n875 = gg_bios_en & n874;
  // port/experimental/system_bios_ddr_experimental:1381
  assign n876 = ~cart_memory_selected;
  // port/experimental/system_bios_ddr_experimental:1381
  assign n877 = n876 & n875;
  // port/experimental/system_bios_ddr_experimental:1381
  assign n878 = a[15:14]; // extract
  // port/experimental/system_bios_ddr_experimental:1381
  assign n880 = n878 == 2'b00;
  // port/experimental/system_bios_ddr_experimental:1381
  assign n881 = n880 & n877;
  // port/experimental/system_bios_ddr_experimental:1381
  assign n882 = n881 ? ext_gg_bios_d_out : n892;
  // port/experimental/system_bios_ddr_experimental:1382
  assign n883 = ~bootloader_n;
  // port/experimental/system_bios_ddr_experimental:1382
  assign n884 = ~gg_bios_en;
  // port/experimental/system_bios_ddr_experimental:1382
  assign n885 = n884 & n883;
  // port/experimental/system_bios_ddr_experimental:1382
  assign n886 = ~cart_memory_selected;
  // port/experimental/system_bios_ddr_experimental:1382
  assign n887 = n886 & n885;
  // port/experimental/system_bios_ddr_experimental:1382
  assign n888 = a[15:14]; // extract
  // port/experimental/system_bios_ddr_experimental:1382
  assign n890 = n888 == 2'b00;
  // port/experimental/system_bios_ddr_experimental:1382
  assign n891 = n890 & n887;
  // port/experimental/system_bios_ddr_experimental:1382
  assign n892 = n891 ? active_bios_d_out : n902;
  // port/experimental/system_bios_ddr_experimental:1383
  assign n893 = ~bootloader_n;
  // port/experimental/system_bios_ddr_experimental:1383
  assign n894 = ~gg_bios_en;
  // port/experimental/system_bios_ddr_experimental:1383
  assign n895 = n894 & n893;
  // port/experimental/system_bios_ddr_experimental:1383
  assign n896 = ~cart_memory_selected;
  // port/experimental/system_bios_ddr_experimental:1383
  assign n897 = n896 & n895;
  // port/experimental/system_bios_ddr_experimental:1383
  assign n898 = a[15:14]; // extract
  // port/experimental/system_bios_ddr_experimental:1383
  assign n900 = n898 != 2'b11;
  // port/experimental/system_bios_ddr_experimental:1383
  assign n901 = n900 & n897;
  // port/experimental/system_bios_ddr_experimental:1383
  assign n902 = n901 ? ext_bios_d_out : n906;
  // port/experimental/system_bios_ddr_experimental:1385
  assign n904 = ~cart_memory_selected;
  // port/experimental/system_bios_ddr_experimental:1385
  assign n905 = n904 & bootloader_n;
  // port/experimental/system_bios_ddr_experimental:1385
  assign n906 = n905 ? 8'b11111111 : n912;
  // port/experimental/system_bios_ddr_experimental:1386
  assign n908 = encrypt == 2'b10;
  // port/experimental/system_bios_ddr_experimental:1386
  assign n909 = a[15]; // extract
  // port/experimental/system_bios_ddr_experimental:1386
  assign n910 = ~n909;
  // port/experimental/system_bios_ddr_experimental:1386
  assign n911 = n910 & n908;
  // port/experimental/system_bios_ddr_experimental:1386
  assign n912 = n911 ? segadect2_d_out : n923;
  // port/experimental/system_bios_ddr_experimental:1387
  assign n913 = encrypt[0]; // extract
  // port/experimental/system_bios_ddr_experimental:1387
  assign n914 = a[15]; // extract
  // port/experimental/system_bios_ddr_experimental:1387
  assign n915 = ~n914;
  // port/experimental/system_bios_ddr_experimental:1387
  assign n916 = n915 & n913;
  // port/experimental/system_bios_ddr_experimental:1387
  assign n918 = encrypt == 2'b11;
  // port/experimental/system_bios_ddr_experimental:1387
  assign n919 = a[14]; // extract
  // port/experimental/system_bios_ddr_experimental:1387
  assign n920 = ~n919;
  // port/experimental/system_bios_ddr_experimental:1387
  assign n921 = n920 & n918;
  // port/experimental/system_bios_ddr_experimental:1387
  assign n922 = n916 | n921;
  // port/experimental/system_bios_ddr_experimental:1387
  assign n923 = n922 ? mc8123_d_out : n946;
  // port/experimental/system_bios_ddr_experimental:440
  assign n929 = rom_do[0]; // extract
  // port/experimental/system_bios_ddr_experimental:440
  assign n930 = rom_do[1]; // extract
  // port/experimental/system_bios_ddr_experimental:440
  assign n931 = {n929, n930};
  // port/experimental/system_bios_ddr_experimental:440
  assign n932 = rom_do[2]; // extract
  // port/experimental/system_bios_ddr_experimental:440
  assign n933 = {n931, n932};
  // port/experimental/system_bios_ddr_experimental:440
  assign n934 = rom_do[3]; // extract
  // port/experimental/system_bios_ddr_experimental:440
  assign n935 = {n933, n934};
  // port/experimental/system_bios_ddr_experimental:440
  assign n936 = rom_do[4]; // extract
  // port/experimental/system_bios_ddr_experimental:440
  assign n937 = {n935, n936};
  // port/experimental/system_bios_ddr_experimental:440
  assign n938 = rom_do[5]; // extract
  // port/experimental/system_bios_ddr_experimental:440
  assign n939 = {n937, n938};
  // port/experimental/system_bios_ddr_experimental:440
  assign n940 = rom_do[6]; // extract
  // port/experimental/system_bios_ddr_experimental:440
  assign n941 = {n939, n940};
  // port/experimental/system_bios_ddr_experimental:440
  assign n942 = rom_do[7]; // extract
  // port/experimental/system_bios_ddr_experimental:440
  assign n943 = {n941, n942};
  // port/experimental/system_bios_ddr_experimental:1388
  assign n944 = bootloader_n & mapper_janggun;
  // port/experimental/system_bios_ddr_experimental:1388
  assign n945 = janggun_reverse_active & n944;
  // port/experimental/system_bios_ddr_experimental:1388
  assign n946 = n945 ? n943 : rom_do;
  // port/experimental/system_bios_ddr_experimental:1394
  assign n950 = ~RESET_n;
  // port/experimental/system_bios_ddr_experimental:1398
  assign n951 = audio_control_in[10:8]; // extract
  // port/experimental/system_bios_ddr_experimental:1399
  assign n952 = audio_control_in[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1400
  assign n953 = ~ss_freeze;
  // port/experimental/system_bios_ddr_experimental:1400
  assign n954 = ~det_wr_n;
  // port/experimental/system_bios_ddr_experimental:1400
  assign n955 = n954 & n953;
  // port/experimental/system_bios_ddr_experimental:1401
  assign n956 = d_in[2:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1402
  assign n957 = ~ss_freeze;
  // port/experimental/system_bios_ddr_experimental:1402
  assign n958 = ~bal_wr_n;
  // port/experimental/system_bios_ddr_experimental:1402
  assign n959 = n958 & n957;
  // port/experimental/system_bios_ddr_experimental:1402
  assign n960 = n959 ? d_in : psg_mux;
  // port/experimental/system_bios_ddr_experimental:1400
  assign n961 = n955 ? psg_mux : n960;
  // port/experimental/system_bios_ddr_experimental:1400
  assign n962 = n955 ? n956 : det_d;
  // port/experimental/system_bios_ddr_experimental:1397
  assign n963 = audio_ext_set ? n952 : n961;
  // port/experimental/system_bios_ddr_experimental:1397
  assign n964 = audio_ext_set ? n951 : n962;
  // port/experimental/system_bios_ddr_experimental:1394
  assign n966 = n950 ? 8'b11111111 : n963;
  // port/experimental/system_bios_ddr_experimental:1394
  assign n968 = n950 ? 3'b111 : n964;
  // port/experimental/system_bios_ddr_experimental:1412
  assign n974 = ~iorq_n;
  // port/experimental/system_bios_ddr_experimental:1413
  assign n975 = a[7:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1413
  assign n977 = n975 == 8'b11110010;
  // port/experimental/system_bios_ddr_experimental:1413
  assign n978 = fm_ena & n977;
  // port/experimental/system_bios_ddr_experimental:1413
  assign n979 = ~systeme;
  // port/experimental/system_bios_ddr_experimental:1413
  assign n980 = n979 & n978;
  // port/experimental/system_bios_ddr_experimental:1413
  assign n981 = ~mapper_evolution;
  // port/experimental/system_bios_ddr_experimental:1413
  assign n982 = n981 & n980;
  // port/experimental/system_bios_ddr_experimental:1414
  assign n984 = {5'b11111, det_d};
  // port/experimental/system_bios_ddr_experimental:1417
  assign n985 = io_upper_port | io_gg_data_port;
  // port/experimental/system_bios_ddr_experimental:1418
  assign n986 = io_d_out[6:0]; // extract
  // port/experimental/system_bios_ddr_experimental:1425
  assign n987 = ~bootloader_n;
  // port/experimental/system_bios_ddr_experimental:1425
  assign n988 = ~cart_precedence;
  // port/experimental/system_bios_ddr_experimental:1425
  assign n989 = n988 & n987;
  // port/experimental/system_bios_ddr_experimental:1428
  assign n990 = io_d_out[7]; // extract
  // port/experimental/system_bios_ddr_experimental:1425
  assign n991 = n989 ? gg : n990;
  // port/experimental/system_bios_ddr_experimental:1430
  assign n992 = a[2]; // extract
  // port/experimental/system_bios_ddr_experimental:1430
  assign n993 = systeme & n992;
  // port/experimental/system_bios_ddr_experimental:1430
  assign n994 = n993 ? vdp2_d_out : vdp_d_out;
  // port/experimental/system_bios_ddr_experimental:1417
  assign n995 = {n991, n986};
  // port/experimental/system_bios_ddr_experimental:1417
  assign n996 = n985 ? n995 : n994;
  // port/experimental/system_bios_ddr_experimental:1415
  assign n997 = evolution_io_port ? io_d_out : n996;
  // port/experimental/system_bios_ddr_experimental:1413
  assign n998 = n982 ? n984 : n997;
  // port/experimental/system_bios_ddr_experimental:1412
  assign n999 = n974 ? n998 : memory_d_out;
  // port/experimental/system_bios_ddr_experimental:1440
  mapper_ctrl_Brtl mapper_banking (
    .reset_n(RESET_n),
    .clk_sys(clk_sys),
    .evolution_game_launch(evolution_game_launch),
    .mapper_set(mapper_set),
    .mapper_evolution(mapper_evolution),
    .mapper_in(mapper_in),
    .mapper_janggun(mapper_janggun),
    .systeme(systeme),
    .bootloader_n(bootloader_n),
    .mapper_wonderkid(mapper_wonderkid),
    .mapper_lock(mapper_lock),
    .detect_codies_static(detect_codies_static),
    .mapper_codies_force(mapper_codies_force),
    .mapper_eeprom(mapper_eeprom),
    .mapper_zemina_force(mapper_zemina_force),
    .mapper_nemesis_auto(mapper_nemesis_auto),
    .rom_size_pages(rom_size_pages),
    .ce_z80(ce_z80),
    .wr_n(wr_n),
    .mreq_n(mreq_n),
    .a(a),
    .ss_freeze(ss_freeze),
    .d_in(d_in),
    .sc3000_en(sc3000_en),
    .mapper_castle(mapper_castle),
    .mapper_linear(mapper_linear),
    .mapper_dahjee_a(dahjee_cart_access),
    .mapper_sega_locked(mapper_sega_locked),
    .use_zem(use_zem),
    .mapper_manual_force(mapper_manual_force),
    .sega_mapper_write_seen(sega_mapper_write_seen),
    .bank0_out(bank0),
    .bank1_out(bank1),
    .bank2_out(bank2),
    .bank3_out(bank3),
    .jang_bank1_out(jang_bank1),
    .jang_bank2_out(jang_bank2),
    .jang_bank3_out(jang_bank3),
    .jang_bank4_out(jang_bank4),
    .jang_rev1_out(jang_rev1),
    .jang_rev2_out(jang_rev2),
    .jang_rev3_out(jang_rev3),
    .jang_rev4_out(jang_rev4),
    .nvram_e_out(nvram_e),
    .nvram_ex_out(nvram_ex),
    .nvram_p_out(nvram_p),
    .nvram_cme_out(nvram_cme),
    .lock_mapper_b_out(lock_mapper_b),
    .mapper_codies_out(mapper_codies),
    .mapper_codies_lock_out(mapper_codies_lock),
    .mapper_4pak_out(mapper_4pak),
    .pak4_reg2_out(pak4_reg2),
    .nem_bank0_out(nem_bank0),
    .eeprom_soft_reset_out(eeprom_soft_reset));
  // port/experimental/system_bios_ddr_experimental:1513
  assign n1024 = {evolution_launch_fetch_addr, bank0};
  // port/experimental/system_bios_ddr_experimental:1513
  assign n1025 = {n1024, bank1};
  // port/experimental/system_bios_ddr_experimental:1513
  assign n1026 = {n1025, bank2};
  // port/experimental/system_bios_ddr_experimental:1513
  assign n1027 = {n1026, bank3};
  // port/experimental/system_bios_ddr_experimental:1513
  assign n1028 = {n1027, evolution_3ffe};
  // port/experimental/system_bios_ddr_experimental:1514
  assign n1029 = mapper_evolution ? n1028 : n1060;
  // port/experimental/system_bios_ddr_experimental:1515
  assign n1030 = {detect_linear, detect_wonderkid};
  // port/experimental/system_bios_ddr_experimental:1515
  assign n1031 = {n1030, detect_castle};
  // port/experimental/system_bios_ddr_experimental:1515
  assign n1032 = {n1031, mapper_codies_lock};
  // port/experimental/system_bios_ddr_experimental:1515
  assign n1033 = {n1032, lock_mapper_b};
  // port/experimental/system_bios_ddr_experimental:1516
  assign n1034 = {n1033, mapper_codies};
  // port/experimental/system_bios_ddr_experimental:1516
  assign n1035 = {n1034, mapper_4pak};
  // port/experimental/system_bios_ddr_experimental:1516
  assign n1037 = {n1035, 1'b0};
  // port/experimental/system_bios_ddr_experimental:1516
  assign n1038 = {n1037, detect_zemina_static};
  // port/experimental/system_bios_ddr_experimental:1517
  assign n1039 = {n1038, bootloader_n};
  // port/experimental/system_bios_ddr_experimental:1517
  assign n1040 = {n1039, nvram_cme};
  // port/experimental/system_bios_ddr_experimental:1517
  assign n1041 = {n1040, nvram_p};
  // port/experimental/system_bios_ddr_experimental:1517
  assign n1042 = {n1041, nvram_ex};
  // port/experimental/system_bios_ddr_experimental:1517
  assign n1043 = {n1042, nvram_e};
  // port/experimental/system_bios_ddr_experimental:1517
  assign n1044 = {n1043, detect_sega_locked};
  // port/experimental/system_bios_ddr_experimental:1518
  assign n1045 = {n1044, mapper_dahjee_a};
  // port/experimental/system_bios_ddr_experimental:1518
  assign n1047 = {n1045, 16'b0000000000000000};
  // port/experimental/system_bios_ddr_experimental:1519
  assign n1048 = {n1047, jang_rev4};
  // port/experimental/system_bios_ddr_experimental:1520
  assign n1050 = {n1048, 1'b0};
  // port/experimental/system_bios_ddr_experimental:1520
  assign n1051 = {n1050, jang_bank4};
  // port/experimental/system_bios_ddr_experimental:1520
  assign n1052 = {n1051, jang_rev3};
  // port/experimental/system_bios_ddr_experimental:1521
  assign n1054 = {n1052, 1'b0};
  // port/experimental/system_bios_ddr_experimental:1521
  assign n1055 = {n1054, jang_bank3};
  // port/experimental/system_bios_ddr_experimental:1521
  assign n1056 = {n1055, jang_rev2};
  // port/experimental/system_bios_ddr_experimental:1522
  assign n1058 = {n1056, 1'b0};
  // port/experimental/system_bios_ddr_experimental:1522
  assign n1059 = {n1058, jang_bank2};
  // port/experimental/system_bios_ddr_experimental:1514
  assign n1060 = mapper_janggun ? n1059 : n1081;
  // port/experimental/system_bios_ddr_experimental:1523
  assign n1061 = {detect_linear, detect_wonderkid};
  // port/experimental/system_bios_ddr_experimental:1523
  assign n1062 = {n1061, detect_castle};
  // port/experimental/system_bios_ddr_experimental:1523
  assign n1063 = {n1062, mapper_codies_lock};
  // port/experimental/system_bios_ddr_experimental:1523
  assign n1064 = {n1063, lock_mapper_b};
  // port/experimental/system_bios_ddr_experimental:1524
  assign n1065 = {n1064, mapper_codies};
  // port/experimental/system_bios_ddr_experimental:1524
  assign n1066 = {n1065, mapper_4pak};
  // port/experimental/system_bios_ddr_experimental:1524
  assign n1068 = {n1066, 1'b0};
  // port/experimental/system_bios_ddr_experimental:1524
  assign n1069 = {n1068, detect_zemina_static};
  // port/experimental/system_bios_ddr_experimental:1525
  assign n1070 = {n1069, bootloader_n};
  // port/experimental/system_bios_ddr_experimental:1525
  assign n1071 = {n1070, nvram_cme};
  // port/experimental/system_bios_ddr_experimental:1525
  assign n1072 = {n1071, nvram_p};
  // port/experimental/system_bios_ddr_experimental:1525
  assign n1073 = {n1072, nvram_ex};
  // port/experimental/system_bios_ddr_experimental:1525
  assign n1074 = {n1073, nvram_e};
  // port/experimental/system_bios_ddr_experimental:1525
  assign n1075 = {n1074, detect_sega_locked};
  // port/experimental/system_bios_ddr_experimental:1526
  assign n1076 = {n1075, mapper_dahjee_a};
  // port/experimental/system_bios_ddr_experimental:1526
  assign n1077 = {n1076, nem_bank0};
  // port/experimental/system_bios_ddr_experimental:1527
  assign n1078 = {n1077, pak4_reg2};
  // port/experimental/system_bios_ddr_experimental:1527
  assign n1079 = {n1078, bank3};
  // port/experimental/system_bios_ddr_experimental:1527
  assign n1080 = {n1079, bank2};
  // port/experimental/system_bios_ddr_experimental:1527
  assign n1081 = {n1080, bank1};
  // port/experimental/system_bios_ddr_experimental:1529
  assign n1082 = mapper_evolution ? evolution_bank61 : n1088;
  // port/experimental/system_bios_ddr_experimental:1530
  assign n1083 = {vdp_se_bank, vdp2_se_bank};
  // port/experimental/system_bios_ddr_experimental:1530
  assign n1084 = {n1083, vdp_cpu_bank};
  // port/experimental/system_bios_ddr_experimental:1530
  assign n1086 = {n1084, 1'b0};
  // port/experimental/system_bios_ddr_experimental:1530
  assign n1087 = {n1086, rom_bank};
  // port/experimental/system_bios_ddr_experimental:1529
  assign n1088 = systeme ? n1087 : n1092;
  // port/experimental/system_bios_ddr_experimental:1531
  assign n1090 = {jang_rev1, 1'b0};
  // port/experimental/system_bios_ddr_experimental:1531
  assign n1091 = {n1090, jang_bank1};
  // port/experimental/system_bios_ddr_experimental:1530
  assign n1092 = mapper_janggun ? n1091 : bank0;
  // port/experimental/system_bios_ddr_experimental:185
  assign n1093 = {n1029, n1082};
  // port/experimental/system_bios_ddr_experimental:1287
  always @(posedge clk_sys)
    n1094 <= n840;
  initial
    n1094 = 1'b0;
  // port/experimental/system_bios_ddr_experimental:1264
  always @(posedge clk_sys)
    n1095 <= n808;
  initial
    n1095 = 3'b101;
  // port/experimental/system_bios_ddr_experimental:1393
  always @(posedge clk_sys)
    n1096 <= n966;
  // port/experimental/system_bios_ddr_experimental:835
  always @(posedge clk_sys)
    n1097 <= n210;
  // port/experimental/system_bios_ddr_experimental:835
  always @(posedge clk_sys)
    n1098 <= n212;
  // port/experimental/system_bios_ddr_experimental:852
  always @(posedge clk_sys)
    n1099 <= n228;
  // port/experimental/system_bios_ddr_experimental:1393
  always @(posedge clk_sys)
    n1100 <= n968;
endmodule
