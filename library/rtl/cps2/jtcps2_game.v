`ifndef CPS2
`define CPS2 
`endif
`ifndef JTFRAME_MCLK
`define JTFRAME_MCLK 96000000
`endif
`ifndef JTFRAME_MEMGEN
`define JTFRAME_MEMGEN 
`endif
`ifndef JTFRAME_CLK48
`define JTFRAME_CLK48 
`endif
`ifndef JTFRAME_SDRAM96
`define JTFRAME_SDRAM96 
`endif
`ifndef JTFRAME_PXLCLK
`define JTFRAME_PXLCLK 8
`endif
`ifndef JTFRAME_COLORW
`define JTFRAME_COLORW 8
`endif
`ifndef JTFRAME_BUTTONS
`define JTFRAME_BUTTONS 6
`endif
`ifndef CPS_VRAM
`define CPS_VRAM 
`endif
`ifndef JTFRAME_VZ80
`define JTFRAME_VZ80 
`endif
`ifndef CPS1_NOOBJ
`define CPS1_NOOBJ 
`endif
`ifndef CPS_SCANWAIT
`define CPS_SCANWAIT 
`endif
`ifndef CPS15_TV11
`define CPS15_TV11 
`endif

/* SPDX-FileCopyrightText: 2026 Jose Tejada Gomez
 * SPDX-License-Identifier: GPL-3.0-or-later
 * Date: 18-9-2021 */

module jtcps2_game(
    output render_wait,
    // standard game interface for JTFRAME based
// games. The different configurations are
// enabled via macros defined in cfg/macros.def
    input           rst,
    input           clk,        // always matched to the SDRAM clock
    input           rst24, clk24,
`ifdef JTFRAME_CLK48
    input           rst48, clk48,
`endif
    input           rst96, clk96,
`ifdef JTFRAME_PXLCLK
    input           pxl2_cen, pxl_cen,
`else
    output          pxl2_cen, pxl_cen,
`endif
    output   [`JTFRAME_COLORW-1:0]  red, green, blue,
    output          LHBL, LVBL, HS, VS,
    // cabinet I/O
    input   [ 3:0]  cab_1p, coin,
    input   [`JTFRAME_BUTTONS+3:0] joystick1, joystick2, joystick3, joystick4,
`ifdef JTFRAME_PADDLE
    input   [ 7:0]  paddle_0, paddle_1, paddle_2, paddle_3,
`endif
    input   [ 1:0]  dial_x, dial_y,
`ifdef JTFRAME_MOUSE
    input   [15:0]  mouse_1p, mouse_2p,
    input   [ 1:0]  mouse_strobe,
`endif
`ifdef JTFRAME_LIGHTGUN
    input   [ 8:0]  gun_1p_x, gun_1p_y, gun_2p_x, gun_2p_y,
`endif
`ifdef JTFRAME_SPINNER
    input   [ 7:0]  spinner_1p, spinner_2p,
`endif
    input   [15:0]  joyana_l1, joyana_l2, joyana_l3, joyana_l4,
    input   [15:0]  joyana_r1, joyana_r2, joyana_r3, joyana_r4,
    // Sound control
    input   [ 5:0]  snd_en,
    input   [ 7:0]  snd_vol,
    // DIP switches
    input   [31:0]  status, dipsw,
    input           dip_pause, dip_test, service, tilt,
`ifdef JTFRAME_OSD_FLIP // splits the declaration because verilator doesn't handle the inout well
    input           dip_flip,
`else
    output           dip_flip,
`endif
    input   [ 1:0]  dip_fxlevel,
`ifdef JTFRAME_GAME_UART
    output          uart_tx,
    input           uart_rx,
`endif
    // Debug
`ifdef JTFRAME_STATUS
    input      [7:0] st_addr,
    output     [7:0] st_dout,
`endif
    input   [3:0]   gfx_en,
    input      [7:0] debug_bus,
    output     [7:0] debug_view,
    // Line-frame buffer. It can be used for object drawing (random access)
    // or for full line dump.
    // The memory holding the frame buffer depends on the target FPGA platform
`ifdef JTFRAME_LF_BUFFER
    output   [`JTFRAME_LF_VW-1:0] game_vrender,
    output   [`JTFRAME_LF_HW-1:0] game_hdump,
    output   [`JTFRAME_LF_HW-1:0] ln_addr,
    output   [15:0] ln_data,
    output          ln_done,
    output          ln_we,
    output          fb_keep,
    input           ln_hs, ln_vs, ln_lvbl,
    input    [15:0] ln_dout,
    input    [15:0] ln_pxl,
    input    [`JTFRAME_LF_VW-1:0] ln_v,
`endif
`ifdef JTFRAME_MR_GAME_DDR
    // DDR3 for the game logic (MiSTer only), on clk
    output   [ 7:0] ddr_burstcnt,
    output   [28:0] ddr_addr,
    output          ddr_rd,
    output          ddr_we,
    output   [ 7:0] ddr_be,
    output   [63:0] ddr_din,
    input           ddr_busy,
    input    [63:0] ddr_dout,
    input           ddr_dout_ready,
`endif
`ifdef JTFRAME_LF_ZOOM
    output   [ 8:0] h_step,
    output   [ 8:0] v_step,
`endif
`ifdef JTFRAME_SAVEGAME
    output            sav_change,
    output            sav_wait,
    output            sav_done,
    input      [ 1:0] sav_wr,
    input             sav_ack,
    output    [15:0]  sav_din,
    input     [15:0]  sav_dout,
    input     [15:0]  sav_addr,
`endif

    // Memory ports
`ifndef JTFRAME_MEMGEN // If the game does not use mem.yaml
    `include "jtframe_mem_ports.inc"
`else
    // Direct game-side ports for JTFRAME_MEMGEN. Addresses retain native units.
    input header, ioctl_wr, ioctl_ram,
    input [26:0] ioctl_addr,
    input [7:0] ioctl_dout,
    output [7:0] ioctl_din,
    output [20:1] ram_addr,
    output [15:0] ram_din,
    output [1:0] ram_dsn,
    output ram_cs, ram_we,
    input [15:0] ram_data, vram_data, main_data,
    input ram_ok, vram_ok, main_ok, snd_ok, scr_ok,
    output [17:1] vram_addr,
    output [21:1] main_addr,
    output [18:0] snd_addr,
    output [22:2] scr_addr,
    output main_cs, snd_cs, scr_cs, vram_cs,
    input [7:0] snd_data,
    input [31:0] scr_data,
`ifdef CPS1
    input cen_fm, cen_fm2, cen_oki,
    output signed [15:0] fm_l, fm_r,
    output signed [13:0] pcm,
    output [1:0] pcm_rcen,
    output [17:0] pcm_addr,
    output pcm_cs,
    input [7:0] pcm_data,
    input pcm_ok,
    output [22:2] star0_addr, star1_addr,
    output star0_cs, star1_cs,
    input [31:0] star0_data, star1_data,
    input star0_ok, star1_ok,
`else
    input cen8, prom_we,
    input [12:0] prog_addr,
    input [7:0] prog_data,
    output signed [15:0] qsnd_l, qsnd_r,
    output [22:0] qsnd_addr,
    output qsnd_cs,
    input [7:0] qsnd_data,
    input qsnd_ok,
`endif
`ifdef CPS2
    output [13:1] oram_addr,
    output oram_cs,
    input [15:0] oram_data,
    input oram_ok,
    output [23:2] obj0_addr, obj1_addr,
    output obj0_cs, obj1_cs,
    input [31:0] obj0_data, obj1_data,
    input obj0_ok, obj1_ok
`else
    output [22:2] obj_addr,
    input [31:0] obj_data,
    input obj_ok
`endif

`endif // see $JTFRAME/hdl/inc/jtframe_game_ports.inc
);

wire        main_ram_cs, main_vram_cs, main_oram_cs,
            rom0_cs, vram_dma_cs;
wire        obank;  // OBJ bank
wire [17:1] cpu_addr;
wire [15:0] main_ram_data, main_dout, mmr_dout;
wire        main_ram_ok;
wire        ppu1_cs, ppu2_cs, ppu_rstn, objcfg_cs;
wire        raster;
wire [20:0] rom1_addr, rom0_addr, obj_addr;
wire [ 1:0] rom0_bank;
wire [31:0] rom0_data;
// Video RAM interface
wire [15:0] vram_dma_data;
wire        vram_dma_ok, rom0_ok;
wire        cpu_speed;
wire        z80_rstn;

wire        main_rnw, busreq, busack;

wire [ 8:0] hdump;
wire [ 8:0] vdump, vrender;

wire        cfg_we, key_we;
wire [ 7:0] cfg_data;
wire [ 1:0] joymode;

// M68k - Sound subsystem communication
wire [ 7:0] main2qs_din;
wire [23:1] main2qs_addr;
wire        main2qs_cs, main_busakn, main_waitn;
wire [12:0] volume;

// EEPROM
wire        sclk, sdi, sdo, scs;
`ifdef MISTER
wire        short_eeprom, eeprom_dump_we;
wire [11:0] eeprom_dump_addr;

// Optional score-code PROM, separate from the QSound DSP firmware
wire        qsound_prog_we;
wire [11:1] score_cpu_addr;
wire        score_present;

assign short_eeprom    = !score_present;
assign eeprom_dump_we  = ioctl_wr && ioctl_ram;
assign eeprom_dump_addr= {(ioctl_addr >> 11)!=0,ioctl_addr[10:0]};
`endif

wire [ 1:0] dsn;
wire        cpu_cen;
wire        turbo, skip_en, video_flip;

`ifdef JTCPS_TURBO
assign turbo = 1;
`else
    `ifdef MISTER
        assign turbo = status[13];
    `else
        assign turbo = status[5];
    `endif
`endif

assign skip_en  = status[7];
assign {ram_we, ram_din, ram_dsn} = {~main_rnw, main_dout, dsn};

// Graphics are stored in dump order. MAME's unshuffle moves address bit 3
// to bit 20. On {row,half} addresses, that is row bit 0 to row bit 17
assign obj_addr = { rom0_addr[20:19], rom0_addr[17:1], rom0_addr[18], rom0_addr[0] };
assign scr_addr = { rom1_addr[20:19], rom1_addr[17:1], rom1_addr[18], rom1_addr[0] };
// 8 MB pieces of the graphics alternate between banks 2 and 3
assign obj0_addr = { rom0_bank[1], obj_addr };
assign obj1_addr = obj0_addr;
assign obj0_cs   = rom0_cs & ~rom0_bank[0];
assign obj1_cs   = rom0_cs &  rom0_bank[0];
assign rom0_ok   = rom0_bank[0] ? obj1_ok   : obj0_ok;
assign rom0_data = rom0_bank[0] ? obj1_data : obj0_data;
/* verilator tracing_off */

localparam REGSIZE=24;

// Turbo speed disables DMA
wire busreq_cpu = busreq & ~turbo;
wire busack_cpu;
assign busack = busack_cpu | turbo;

jtcps2_main u_main(
    .rst        ( rst               ),
    .clk_rom    ( clk               ),
    .clk        ( clk48             ),
    .cpu_cen    ( cpu_cen           ),
    // Timing
    .V          ( vdump             ),
    .LVBL       ( LVBL              ),
    .LHBL       ( LHBL              ),
    .skip_en    ( skip_en           ),
    // PPU
    .ppu1_cs    ( ppu1_cs           ),
    .ppu2_cs    ( ppu2_cs           ),
    .objcfg_cs  ( objcfg_cs         ),
    .ppu_rstn   ( ppu_rstn          ),
    .mmr_dout   ( mmr_dout          ),
    .raster     ( raster            ),
    //.raster     ( 1'b0            ),
    // Keys
    .prog_din   ( cfg_data          ),
    .key_we     ( key_we            ),
    // Sound
    .z80_rstn    ( z80_rstn         ),
    .main2qs_din ( main2qs_din      ),
    .main2qs_addr( main2qs_addr     ),
    .main2qs_cs  ( main2qs_cs       ),
    .main2qs_busakn( main_busakn    ),
    .main2qs_waitn( main_waitn      ),
    .UDSWn      ( dsn[1]            ),
    .LDSWn      ( dsn[0]            ),
    .volume     ( volume            ),
    // cabinet I/O
    // Cabinet input
    .cab_1p      ( cab_1p           ),
    .coin        ( coin             ),
    .joymode     ( joymode          ),
    .joystick1   ( joystick1        ),
    .joystick2   ( joystick2        ),
    .joystick3   ( joystick3        ),
    .joystick4   ( joystick4        ),
    .service     ( service          ),
    .tilt        ( 1'b1             ),
    .dipsw       ( dipsw            ),
    .dial_x      ( dial_x           ),
    .dial_y      ( dial_y           ),
    // BUS sharing
    .busreq      ( busreq_cpu       ),
    .busack      ( busack_cpu       ),
    .RnW         ( main_rnw         ),
    // RAM/VRAM access
    .addr        ( cpu_addr         ),
    .cpu_dout    ( main_dout        ),
    .ram_cs      ( main_ram_cs      ),
    .vram_cs     ( main_vram_cs     ),
    .oram_cs     ( main_oram_cs     ),
    .obank       ( obank            ),
    .ram_data    ( main_ram_data    ),
    .ram_ok      ( main_ram_ok      ),
    // ROM access
    .rom_cs      ( main_cs          ),
    .rom_addr    ( main_addr        ),
    .rom_data    ( main_data        ),
    .rom_ok      ( main_ok          ),
`ifdef MISTER
    .score_present ( score_present  ),
    .score_data    ( score_dout     ),
    .score_cpu_addr( score_cpu_addr ),
`endif
    // DIP switches
    .dip_pause   ( dip_pause        ),
    .dip_test    ( dip_test         ),
    // EEPROM
    .eeprom_sclk ( sclk             ),
    .eeprom_sdi  ( sdi              ),
    .eeprom_sdo  ( sdo              ),
    .eeprom_scs  ( scs              ),
    // Debug
    .debug_bus   ( debug_bus        ),
    .st_dout     ( debug_view       )
);

reg rst_video;

always @(negedge clk) begin
    rst_video <= rst96;
end

assign dip_flip = video_flip;

jtcps1_video #(REGSIZE) u_video(
    .render_wait(render_wait),
    .rst            ( rst_video     ),
    .clk            ( clk           ),
    .clk_cpu        ( clk48         ),
    .pxl2_cen       ( pxl2_cen      ),
    .pxl_cen        ( pxl_cen       ),

    .hdump          ( hdump         ),
    .vdump          ( vdump         ),
    .vrender        ( vrender       ),
    .gfx_en         ( gfx_en        ),
    .debug_bus      ( debug_bus     ),
    .cpu_speed      ( cpu_speed     ),
    .charger        (               ),
    .kabuki_en      (               ),
    .raster         ( raster        ),

    // CPU interface
    .ppu_rstn       ( ppu_rstn      ),
    .ppu1_cs        ( ppu1_cs       ),
    .ppu2_cs        ( ppu2_cs       ),
    .addr           ( cpu_addr[12:1]),
    .dsn            ( dsn           ),      // data select, active low
    .cpu_dout       ( main_dout     ),
    .mmr_dout       ( mmr_dout      ),
    // BUS sharing
    .busreq         ( busreq        ),
    .busack         ( busack        ),

    // Object RAM
    .obank          ( obank         ),
    .oram_addr      ( oram_addr     ),
    .oram_ok        ( oram_ok       ),
    .oram_data      ( oram_data     ),
    .oram_cs        ( oram_cs       ),
    .objcfg_cs      ( objcfg_cs     ),

    // Video signal
    .HS             ( HS            ),
    .VS             ( VS            ),
    .LHBL           ( LHBL          ),
    .LVBL           ( LVBL          ),
    .red            ( red           ),
    .green          ( green         ),
    .blue           ( blue          ),
    .flip           ( video_flip    ),

    // CPS-B Registers
    .cfg_we         ( cfg_we        ),
    .cfg_data       ( cfg_data      ),

    // Extra inputs read through the C-Board
    .cab_1p   ( cab_1p  ),
    .coin     ( coin    ),
    .joystick1      ( 10'h3ff       ),
    .joystick2      ( 10'h3ff       ),
    .joystick3      ( 10'h3ff       ),
    .joystick4      ( 10'h3ff       ),

    // Video RAM interface
    .vram_dma_addr  ( vram_addr     ),
    .vram_dma_data  ( vram_dma_data ),
    .vram_dma_ok    ( vram_dma_ok   ),
    .vram_dma_cs    ( vram_dma_cs   ),

    // GFX ROM interface
    .rom1_addr      ( rom1_addr     ),
    .rom1_data      ( scr_data      ),
    .rom1_cs        ( scr_cs        ),
    .rom1_ok        ( scr_ok        ),
    .rom0_addr      ( rom0_addr     ),
    .rom0_bank      ( rom0_bank     ),
    .rom0_data      ( rom0_data     ),
    .rom0_cs        ( rom0_cs       ),
    .rom0_ok        ( rom0_ok       ),

    .star0_addr     (               ),
    .star0_data     ( 0             ),
    .star0_cs       (               ),
    .star0_ok       ( 1'b1          ),

    .star1_addr     (               ),
    .star1_data     ( 0             ),
    .star1_cs       (               ),
    .star1_ok       ( 1'b1          ),

    // Watched signals
    .watch_vram_cs  ( main_vram_cs  ),
    .watch          (               )
);

// Sound CPU cannot be disabled as there is
// interaction between both CPUs at power up
reg qsnd_rst;

always @(posedge clk48, posedge rst96) begin
    if( rst96 )
        qsnd_rst  <= 1;
    else
        qsnd_rst  <= ~z80_rstn;
end

wire vol_up   = ~(coin[0] | joystick1[3]);
wire vol_down = ~(coin[0] | joystick1[2]);

jtcps15_sound u_sound(
    .rst        ( qsnd_rst          ),
    .clk48      ( clk48             ),
    .clk96      ( clk               ),
    .cen8       ( cen8              ),
    .vol_up     ( vol_up            ),
    .vol_down   ( vol_down          ),
    .volume     ( volume            ),
    // Decode keys
    .kabuki_we  ( 1'b0              ),
    .kabuki_en  ( 1'b0              ),

    // Interface with main CPU
    .main_addr  ( main2qs_addr      ),
    .main_dout  ( main_dout[7:0]    ),
    .main_din   ( main2qs_din       ),
    .main_ldswn ( dsn[0]            ),
    .main_buse_n( ~main2qs_cs       ),
    .main_busakn( main_busakn       ),
    .main_waitn ( main_waitn        ),

    // ROM
    .rom_addr   ( snd_addr          ),
    .rom_cs     ( snd_cs            ),
    .rom_data   ( snd_data          ),
    .rom_ok     ( snd_ok            ),

    // QSound sample ROM
    .qsnd_addr  ( qsnd_addr         ), // max 8 MB.
    .qsnd_cs    ( qsnd_cs           ),
    .qsnd_data  ( qsnd_data         ),
    .qsnd_ok    ( qsnd_ok           ),

    // ROM programming interface
    .prog_addr  ( prog_addr[12:0]   ),
    .prog_data  ( prog_data[7:0]    ),
`ifdef MISTER
    .prog_we    ( qsound_prog_we    ),
`else
    .prog_we    ( prom_we           ),
`endif

    // Sound output
    .qsnd_l     ( qsnd_l            ),
    .qsnd_r     ( qsnd_r            )
);
/* verilator tracing_on */
jtcps1_romcfg u_romcfg(
    .clk        ( clk             ),
    .header     ( header          ),
    .prog_we    ( ioctl_wr        ),
    .prog_addr  ( ioctl_addr[5:0] ),
    .prog_data  ( ioctl_dout      ),
    .cfg_data   ( cfg_data        ),
    .cfg_we     ( cfg_we          ),
    .kabuki_we  (                 ),
    .key_we     ( key_we          )
);

jtcps2_header u_header(
    .clk        ( clk             ),
    .header     ( header          ),
    .prog_we    ( ioctl_wr        ),
    .prog_addr  ( ioctl_addr[5:0] ),
    .prog_data  ( ioctl_dout      ),
    .joymode    ( joymode         )
);

`ifdef MISTER
jtcps2_scoreprom u_scoreprom(
    .clk           ( clk            ),
    .header        ( header         ),
    .ioctl_wr      ( ioctl_wr       ),
    .ioctl_addr    ( ioctl_addr[5:0] ),
    .ioctl_dout    ( ioctl_dout     ),
    .prom_we       ( prom_we        ),
    .prog_addr     ( prog_addr[15:0] ),
    .prog_data     ( prog_data[7:0]  ),
    .qsound_prog_we( qsound_prog_we ),
    .score_cpu_addr( score_cpu_addr ),
    .score_addr    ( score_addr     ),
    .score_din     ( score_din      ),
    .score_we      ( score_we       ),
    .score_present ( score_present  )
);

jt9346_16b8b_configurable #(.AW(10),.CW_SHORT(6),.DW(16)) u_eeprom(
    .rst        ( rst96                  ),
    .clk        ( clk                    ),
    // chip interface
    .sclk       ( sclk                   ),
    .sdi        ( sdi                    ),
    .sdo        ( sdo                    ),
    .scs        ( scs                    ),
    .short_cmd  ( short_eeprom           ),
    // The host can load NVRAM before the ROM header selects the serial mode.
    .dump_clk   ( clk                    ),
    .dump_addr  ( eeprom_dump_addr       ),
    .dump_we    ( eeprom_dump_we         ),
    .dump_din   ( ioctl_dout              ),
    .dump_dout  ( ioctl_din               ),
    .dump_flag  (                        ),
    .dump_clr   ( ioctl_ram               )
);
`else
jtcps1_eeprom u_eeprom(
    .rst        ( rst96           ),
    .clk        ( clk             ),
    .sclk       ( sclk            ),
    .sdi        ( sdi             ),
    .sdo        ( sdo             ),
    .scs        ( scs             ),
    .ioctl_addr ( ioctl_addr[7:0] ),
    .ioctl_dout ( ioctl_dout      ),
    .ioctl_din  ( ioctl_din       ),
    .ioctl_wr   ( ioctl_wr        ),
    .ioctl_ram  ( ioctl_ram       )
);
`endif

jtcps1_ram u_ram(
    .rst          ( rst96         ),
    .clk          ( clk           ),
    .clk_cpu      ( clk48         ),
    // 68000
    .main_ram_cs  ( main_ram_cs   ),
    .main_vram_cs ( main_vram_cs  ),
    .main_oram_cs ( main_oram_cs  ),
    .main_addr    ( cpu_addr      ),
    .main_rnw     ( main_rnw      ),
    .main_dout    ( main_dout     ),
    .main_dsn     ( dsn           ),
    .main_data    ( main_ram_data ),
    .main_ok      ( main_ram_ok   ),
    // DMA
    .dma_cs       ( vram_dma_cs   ),
    .dma_addr     ( vram_addr     ),
    .dma_data     ( vram_dma_data ),
    .dma_ok       ( vram_dma_ok   ),
    // SDRAM
    .ram_cs       ( ram_cs        ),
    .ram_addr     ( ram_addr      ),
    .ram_data     ( ram_data      ),
    .ram_ok       ( ram_ok        ),
    .vram_cs      ( vram_cs       ),
    .vram_data    ( vram_data     ),
    .vram_ok      ( vram_ok       )
);

endmodule

