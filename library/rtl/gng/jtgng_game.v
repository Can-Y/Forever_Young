/* SPDX-FileCopyrightText: 2026 Jose Tejada Gomez
 * SPDX-License-Identifier: GPL-3.0-or-later
 * Date: 27-10-2017 */


module jtgng_game(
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

input cen6, cen3, cen1p5,
    input [7:0] prog_addr, input prog_we,
    output main_cs, snd_cs,
    output [16:0] main_addr, output [14:0] snd_addr,
    output [12:0] char_addr, output [14:0] scr_addr, output [15:0] obj_addr,
    input [7:0] main_data, snd_data,
    input [15:0] char_data, obj_data, input [31:0] scr_data,
    input main_ok, snd_ok, char_ok, scr_ok, obj_ok,
    output signed [15:0] fm0, fm1, output [9:0] psg0, psg1

 // see $JTFRAME/hdl/inc/jtframe_game_ports.inc
);

wire [15:0] sdram_din;
wire [12:0] wr_row, cpu_AB;
wire [ 8:0] V, H, wr_col;
wire [ 7:0] cpu_dout, char_dout, scr_dout, st_snd;
wire        char_cs, flip, HINIT;
wire        char_busy, scr_busy, block_flash, preLHBL, preLVBL;
wire        LHBL_obj, LVBL_obj,
            RnW, blue_cs, redgreen_cs, bus_ack, bus_req;
// OBJ
wire [ 8:0] obj_AB;
wire        OKOUT, blcnten;
wire [ 7:0] main_ram;
// sound
wire        sres_b;
wire [ 7:0] snd_latch;

wire        scr_cs;
wire [ 8:0] scr_hpos, scr_vpos;

assign block_flash = status[13];
assign dip_flip    = flip;
assign debug_view  = debug_bus[7] ? st_snd :
            { 3'd0, ~sres_b, 2'd0, blcnten, OKOUT };

jtgng_timer u_timer(
    .clk       ( clk      ),
    .cen6      ( pxl_cen  ),
    .V         ( V        ),
    .H         ( H        ),
    .Hinit     ( HINIT    ),
    .LHBL      ( preLHBL  ),
    .LVBL      ( preLVBL  ),
    .LHBL_obj  ( LHBL_obj ),
    .LVBL_obj  ( LVBL_obj ),
    .HS        ( HS       ),
    .VS        ( VS       ),
    .Vinit     (          )
);

jtgng_main u_main(
    .rst        ( rst           ),
    .clk        ( clk           ),
    .clk_dma    ( clk           ),
    .cen6       ( cen6          ),
    // Timing
    .flip       ( flip          ),
    .LVBL       ( LVBL          ),
    .block_flash( block_flash   ),

    // sound
    .sres_b     ( sres_b        ),
    .snd_latch  ( snd_latch     ),
    // CHAR
    .char_dout  ( char_dout     ),
    .cpu_dout   ( cpu_dout      ),
    .char_cs    ( char_cs       ),
    .char_busy  ( char_busy     ),
    // SCROLL
    .scr_dout   ( scr_dout      ),
    .scr_cs     ( scr_cs        ),
    .scr_busy   ( scr_busy      ),
    .scr_hpos   ( scr_hpos      ),
    .scr_vpos   ( scr_vpos      ),
    //.scr_holdn  ( gfx_en[2]     ), // hold scroll latches
    .scr_holdn  ( 1'b1          ), // hold scroll latches
    // OBJ - bus sharing
    .obj_AB     ( obj_AB        ),
    .cpu_AB     ( cpu_AB        ),
    .dma_dout   ( main_ram      ),
    .OKOUT      ( OKOUT         ),
    .blcnten    ( blcnten       ),
    .bus_req    ( bus_req       ),
    .bus_ack    ( bus_ack       ),
    // Palette RAM
    .blue_cs    ( blue_cs       ),
    .redgreen_cs( redgreen_cs   ),
    // ROM
    .rom_cs     ( main_cs       ),
    .rom_addr   ( main_addr     ),
    .rom_data   ( main_data     ),
    .rom_ok     ( main_ok       ),
    // Cabinet input
    .cab_1p     ( cab_1p[1:0]   ),
    .coin       ( coin[1:0]     ),
    .service    ( service       ),
    .joystick1  ( joystick1     ),
    .joystick2  ( joystick2     ),

    .RnW        ( RnW           ),
    // DIP switches
    .dip_pause  ( dip_pause     ),
    .dipsw_a    ( dipsw[ 7:0]   ),
    .dipsw_b    ( dipsw[15:8]   )
);

jtgng_sound u_sound (
    .rst            ( rst        ),
    .clk            ( clk        ),
    .cen3           ( cen3       ),
    .cen1p5         ( cen1p5     ),
    // Interface with main CPU
    .sres_b         ( sres_b     ),
    .snd_latch      ( snd_latch  ),
    .snd_int        ( V[5]       ),
    // ROM
    .rom_addr       ( snd_addr   ),
    .rom_data       ( snd_data   ),
    .rom_cs         ( snd_cs     ),
    .rom_ok         ( snd_ok     ),
    // sound output
    .fm0            ( fm0        ),
    .fm1            ( fm1        ),
    .psg0           ( psg0       ),
    .psg1           ( psg1       ),
    // debug
    .debug_bus      ( debug_bus  ),
    .debug_view     ( st_snd     ),
    // unused
    .mcu_sdin       ( 8'd0       ),
    .mcu_srd        (            ),
    .snd2_latch     (            )
);

/* verilator tracing_off */
jtgng_video #(.GNGPAL(1)) u_video(
    .rst        ( rst           ),
    .clk        ( clk           ),
    .cen12      ( pxl2_cen      ),
    .cen6       ( pxl_cen       ),
    .cpu_AB     ( cpu_AB[10:0]  ),
    .V          ( V[7:0]        ),
    .H          ( H             ),
    .RnW        ( RnW           ),
    .flip       ( flip          ),
    .cpu_dout   ( cpu_dout      ),
    // CHAR
    .char_cs    ( char_cs       ),
    .char_dout  ( char_dout     ),
    .char_addr  ( char_addr     ),
    .char_data  ( char_data     ),
    .char_busy  ( char_busy     ),
    .char_ok    ( char_ok       ),
    // SCROLL - ROM
    .scr_cs     ( scr_cs        ),
    .scr_dout   ( scr_dout      ),
    .scr_addr   ( scr_addr      ),
    .scr_data   ( scr_data[23:0]),
    .scr_busy   ( scr_busy      ),
    .scr_hpos   ( scr_hpos      ),
    .scr_vpos   ( scr_vpos      ),
    .scr_ok     ( scr_ok        ),
    // OBJ
    .HINIT      ( HINIT         ),
    .obj_AB     ( obj_AB        ),
    .main_ram   ( main_ram      ),
    .obj_addr   ( obj_addr      ),
    .obj_data   ( obj_data      ),
    .obj_ok     ( obj_ok        ),
    .OKOUT      ( OKOUT         ),
    .bus_req    ( bus_req       ), // Request bus
    .bus_ack    ( bus_ack       ), // bus acknowledge
    .blcnten    ( blcnten       ), // bus line counter enable
    // Color Mix
    .preLHBL    ( preLHBL       ),
    .preLVBL    ( preLVBL       ),
    .LHBL       ( LHBL          ),
    .LVBL       ( LVBL          ),
    .LHBL_obj   ( LHBL_obj      ),
    .LVBL_obj   ( LVBL_obj      ),
    .gfx_en     ( gfx_en        ),
    // Palette RAM
    .blue_cs    ( blue_cs       ),
    .redgreen_cs( redgreen_cs   ),
    // PROM ports used to assign a non-zero starting value to the palette RAM
    .prog_addr  ( prog_addr[7:0]),
    .prom_red_we( prog_we       ),
    // Pixel Output
    .red        ( red           ),
    .green      ( green         ),
    .blue       ( blue          ),
    // Unused
    .prom_green_we( 1'd0 ),
    .prom_blue_we ( 1'd0 ),
    .prom_din     ( 4'd0 )
);

endmodule
