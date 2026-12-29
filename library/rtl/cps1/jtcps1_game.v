`ifndef CPS_SCANWAIT
`define CPS_SCANWAIT
`endif
`ifndef CPS1
`define CPS1 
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

/* SPDX-FileCopyrightText: 2026 Jose Tejada Gomez
 * SPDX-FileCopyrightText: 2026 Andrea Bogazzi
 * SPDX-License-Identifier: GPL-3.0-or-later
 * Date: 28-1-2020 */

module jtcps1_game(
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

wire        main_ram_cs, main_vram_cs, vram_dma_cs;
wire [ 1:0] joymode;
wire [17:1] cpu_addr;
wire [15:0] main_ram_data, main_dout, mmr_dout;
wire        main_ram_ok;
wire        ppu1_cs, ppu2_cs, ppu_rstn;
// Video RAM interface
wire [15:0] vram_dma_data;
wire        vram_dma_ok;
wire        cpu_speed;

wire        main_rnw, busreq, busack;
wire [ 7:0] snd_latch0, snd_latch1;
wire [ 7:0] dipsw_a, dipsw_b, dipsw_c;

wire [ 8:0] hdump;
wire [ 8:0] vdump, vrender;

wire        cfg_we, pang3;
wire [ 7:0] cfg_data;

// EEPROM
wire        sclk, sdi, sdo, scs;

assign { dipsw_c, dipsw_b, dipsw_a } = dipsw[23:0];

wire [15:0] fave;
wire [ 1:0] dsn;
wire        cen10b;
wire        cpu_cen, cpu_cenb;
wire        charger;
wire        turbo, video_flip;

`ifdef JTCPS_TURBO
assign turbo = 1;
`else
    `ifdef MISTER
        assign turbo = status[13];
    `else
        assign turbo = status[5];
    `endif
`endif

// OKI filter by the OSD "PCB type" option (dipsw[24], 0 by default)
assign pcm_rcen     = dipsw[24] ? 2'b01 : 2'b10;
assign debug_view   = debug_bus[0] ? fave[7:0] : fave[15:8];
assign snd_addr[18:16] = 0;
assign star0_addr[22]  = 0;
assign star1_addr[22]  = 0;
assign {ram_we, ram_din, ram_dsn} = {~main_rnw, main_dout, dsn};

localparam REGSIZE=24;

// Turbo speed disables DMA
wire busreq_cpu = busreq & ~turbo;
wire busack_cpu;
assign busack = busack_cpu | turbo;
/* verilator tracing_on */
jtcps1_main u_main(
    .rst        ( rst               ),
    .clk        ( clk48             ),
    .cen10      ( cpu_cen           ),
    .cen10b     ( cpu_cenb          ),
    .cpu_cen    (                   ),
    .turbo      ( turbo             ),
    .joymode    ( joymode           ),
    .pang3      ( pang3             ),
    // Timing
    .V          ( vdump             ),
    .LVBL       ( LVBL              ),
    .LHBL       ( LHBL              ),
    // PPU
    .ppu1_cs    ( ppu1_cs           ),
    .ppu2_cs    ( ppu2_cs           ),
    .ppu_rstn   ( ppu_rstn          ),
    .mmr_dout   ( mmr_dout          ),
    // Sound
    .snd_latch0 ( snd_latch0        ),
    .snd_latch1 ( snd_latch1        ),
    .UDSWn      ( dsn[1]            ),
    .LDSWn      ( dsn[0]            ),
    // cabinet I/O
    // Cabinet input
    .charger     ( charger          ),
    .cab_1p      ( cab_1p[1:0]      ),
    .coin        ( coin[1:0]        ),
    .joystick1   ( joystick1        ),
    .joystick2   ( joystick2        ),
    .dial_x      ( dial_x           ),
    .dial_y      ( dial_y           ),
    .joyana_r1   ( joyana_r1        ),
    .joyana_r2   ( joyana_r2        ),
    .service     ( service          ),
    .tilt        ( 1'b1             ),
    // BUS sharing
    .busreq      ( busreq_cpu       ),
    .busack      ( busack_cpu       ),
    .RnW         ( main_rnw         ),
    // RAM/VRAM access
    .addr        ( cpu_addr         ),
    .cpu_dout    ( main_dout        ),
    .ram_cs      ( main_ram_cs      ),
    .vram_cs     ( main_vram_cs     ),
    .ram_data    ( main_ram_data    ),
    .ram_ok      ( main_ram_ok      ),
    // ROM access
    .rom_cs      ( main_cs          ),
    .rom_addr    ( main_addr        ),
    .rom_data    ( main_data        ),
    .rom_ok      ( main_ok          ),
    // DIP switches
    .dip_pause   ( dip_pause        ),
    .dip_test    ( dip_test         ),
    .dipsw_a     ( dipsw_a          ),
    .dipsw_b     ( dipsw_b          ),
    .dipsw_c     ( dipsw_c          ),
    .fave        ( fave             )
);

reg rst_video;

always @(posedge clk) begin
    rst_video <= rst96;
end

assign dip_flip = video_flip;
/* verilator tracing_off */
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
    .cpu_speed      ( cpu_speed     ),
    .charger        ( charger       ),
    .kabuki_en      (               ),
    .raster         (               ),
    .watch          (               ),
    .watch_vram_cs  (               ),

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

    // EEPROM
    .sclk           ( sclk          ),
    .sdi            ( sdi           ),
    .sdo            ( sdo           ),
    .scs            ( scs           ),

    // Extra inputs read through the C-Board
    .cab_1p   ( cab_1p  ),
    .coin     ( coin    ),
    .joystick1      ( joystick1     ),
    .joystick2      ( joystick2     ),
    .joystick3      ( joystick3     ),
    .joystick4      ( joystick4     ),

    // Video RAM interface
    .vram_dma_addr  ( vram_addr     ),
    .vram_dma_data  ( vram_dma_data ),
    .vram_dma_ok    ( vram_dma_ok   ),
    .vram_dma_cs    ( vram_dma_cs   ),

    // GFX ROM interface
    .rom1_addr      ( scr_addr      ),
    .rom1_data      ( scr_data      ),
    .rom1_cs        ( scr_cs        ),
    .rom1_ok        ( scr_ok        ),
    .rom0_addr      ( obj_addr      ),
    .rom0_bank      (               ),
    .rom0_data      ( obj_data      ),
    .rom0_cs        (               ),
    .rom0_ok        ( obj_ok        ),

    .star0_addr     ( star0_addr[21:2]),
    .star0_data     ( star0_data    ),
    .star0_ok       ( star0_ok      ),
    .star0_cs       ( star0_cs      ),

    .star1_addr     ( star1_addr[21:2]),
    .star1_data     ( star1_data    ),
    .star1_ok       ( star1_ok      ),
    .star1_cs       ( star1_cs      ),
    .debug_bus      ( debug_bus     )
);

`ifdef FAKE_LATCH
integer snd_frame_cnt=0;
reg [7:0] fake_latch0 = 8'h0, fake_latch1 = 8'h0;
assign snd_latch1 = fake_latch1;
assign snd_latch0 = fake_latch0;
localparam FAKE0=20;
localparam FAKE1=1000;
always @(negedge LVBL) begin
    snd_frame_cnt <= snd_frame_cnt+1;
    case( snd_frame_cnt )
        /* ffight
        FAKE0: fake_latch <= 8'hf0;
        FAKE0+5+2: fake_latch <= 8'hf7;
        FAKE0+5+4: fake_latch <= 8'hf2;
        FAKE0+5+6: fake_latch <= 8'h55;
        default: fake_latch <= 8'hff;
        */
        // Nemo
        //FAKE0: fake_latch <= 8'h2;
        //FAKE0+1: fake_latch <= 8'h2;
        //FAKE0+2: fake_latch <= 8'h0;
        // KOD
        FAKE0: fake_latch0 <= 8'h6;
        // Magic Sword
        //FAKE0: fake_latch <= 8'h1e;
        //FAKE1: fake_latch <= 8'h0;
        //FAKE1+1: fake_latch <= 8'h4;
        //FAKE1+2: fake_latch <= 8'h0;
        // SF2, Chun Li
        // FAKE0: begin
        //     fake_latch1 <= 8'h00;
        //     fake_latch0 <= 8'hf0;
        // end

        // FAKE0+10: begin
        //     fake_latch1 <= 8'h00;
        //     fake_latch0 <= 8'hff;
        // end
        // FAKE0+11: begin
        //     fake_latch1 <= 8'h00;
        //     fake_latch0 <= 8'hf7;
        // end
        // FAKE0+12: begin
        //     fake_latch1 <= 8'h00;
        //     fake_latch0 <= 8'hff;
        // end
        // FAKE0+13: begin
        //     fake_latch1 <= 8'h00;
        //     fake_latch0 <= 8'h06;
        // end
        // FAKE0+14: begin
        //     fake_latch1 <= 8'h00;
        //     fake_latch0 <= 8'hff;
        // end

        //default: fake_latch <= 8'hff;
    endcase
end
`endif

reg [3:0] rst_snd;
always @(posedge clk) begin
    rst_snd <= { rst_snd[2:0], rst };
end
/* verilator tracing_off */
jtcps1_sound u_sound(
    .rst            ( rst_snd[3]    ),
    .clk            ( clk48         ),
    .cen_fm         ( cen_fm        ),
    .cen_fm2        ( cen_fm2       ),
    .cen_oki        ( cen_oki       ),

    .dip_fxlevel    ( dip_fxlevel   ),
    // Interface with main CPU
    .snd_latch0     ( snd_latch0    ),
    .snd_latch1     ( snd_latch1    ),

    // ROM
    .rom_addr       ( snd_addr[15:0]),
    .rom_cs         ( snd_cs        ),
    .rom_data       ( snd_data      ),
    .rom_ok         ( snd_ok        ),

    // ADPCM ROM
    .adpcm_addr     ( pcm_addr      ),
    .adpcm_cs       ( pcm_cs        ),
    .adpcm_data     ( pcm_data      ),
    .adpcm_ok       ( pcm_ok        ),

    // Sound output
    .fm_l           ( fm_l          ),
    .fm_r           ( fm_r          ),
    .pcm            ( pcm           ),
    .debug_bus      ( debug_bus     )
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
    .key_we     (                 )
);

jtcps1_header u_header(
    .clk        ( clk             ),
    .header     ( header          ),
    .prog_we    ( ioctl_wr        ),
    .prog_addr  ( ioctl_addr[5:0] ),
    .prog_data  ( ioctl_dout      ),
    .joymode    ( joymode         ),
    .pang3      ( pang3           )
);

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

jtcps1_ram u_ram(
    .rst          ( rst96         ),
    .clk          ( clk           ),
    .clk_cpu      ( clk48         ),
    // 68000
    .main_ram_cs  ( main_ram_cs   ),
    .main_vram_cs ( main_vram_cs  ),
    .main_oram_cs ( 1'b0          ),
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

