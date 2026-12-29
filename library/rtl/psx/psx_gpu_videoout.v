// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_gpu_videoout (
    input wire clk1x,
    input wire clk2x,
    input wire clkvid,
    input wire ce,
    input wire reset,
    input wire softreset,
    output wire allowunpause,
    input wire savestate_pause,
    input wire system_paused,
    input wire videoout_settings_gpustat_verres,
    input wire videoout_settings_gpustat_palvideomode,
    input wire videoout_settings_gpustat_vertinterlace,
    input wire videoout_settings_gpustat_horres2,
    input wire [1:0] videoout_settings_gpustat_horres1,
    input wire videoout_settings_gpustat_colordepth24,
    input wire videoout_settings_gpustat_displaydisable,
    input wire [18:0] videoout_settings_vramrange,
    input wire [23:0] videoout_settings_hdisplayrange,
    input wire [19:0] videoout_settings_vdisplayrange,
    input wire videoout_settings_pal60,
    input wire videoout_settings_syncinterlace,
    input wire videoout_settings_rotate180,
    input wire videoout_settings_fixedvblank,
    input wire [1:0] videoout_settings_vcrop,
    input wire videoout_settings_hcrop,
    input wire videoout_settings_dither24,
    input wire videoout_settings_render24,
    output wire videoout_reports_vsync,
    output wire videoout_reports_irq_vblank,
    output wire videoout_reports_hblank_tmr,
    output wire videoout_reports_gpustat_interlacefield,
    output wire videoout_reports_gpustat_drawingoddline,
    output wire videoout_reports_invsync,
    output wire videoout_reports_interlaceddisplayfield,
    output wire videoout_reports_activelinelsb,
    output wire videoout_reports_dotclock,
    input wire videoout_on,
    input wire syncvideoout,
    input wire debugmodeon,
    input wire fpscounton,
    input wire [7:0] fpscountbcd,
    input wire gun1crosshairon,
    input wire [7:0] gun1x,
    input wire [8:0] gun1y_scanlines,
    input wire gun1offscreen,
    output wire gun1irq10,
    input wire gun2crosshairon,
    input wire [7:0] gun2x,
    input wire [8:0] gun2y_scanlines,
    input wire gun2offscreen,
    output wire gun2irq10,
    input wire cdslow,
    input wire erroron,
    input wire errorena,
    input wire [3:0] errorcode,
    input wire lbaon,
    input wire [19:0] lbadisplay,
    output wire requestvramenable,
    output reg requestvrammirror,
    output wire [9:0] requestvramxpos,
    output wire [8:0] requestvramypos,
    output wire [10:0] requestvramsize,
    input wire requestvramidle,
    input wire requestvramdone,
    input wire [63:0] vram_dout,
    input wire vram_dout_ready,
    output wire videoout_out_hsync,
    output wire videoout_out_vsync,
    output wire videoout_out_hblank,
    output wire videoout_out_vblank,
    output wire [10:0] videoout_out_displaywidth,
    output wire [9:0] videoout_out_displayheight,
    output wire [10:0] videoout_out_displaywidthreal,
    output wire [9:0] videoout_out_displayheightreal,
    output wire [9:0] videoout_out_displayoffsetx,
    output wire [8:0] videoout_out_displayoffsety,
    output wire videoout_out_ce,
    output wire videoout_out_interlace,
    output wire [7:0] videoout_out_r,
    output wire [7:0] videoout_out_g,
    output wire [7:0] videoout_out_b,
    output wire videoout_out_ispal,
    output wire [2:0] videoout_out_hresmode,
    input wire videoout_ss_in_interlaceddisplayfield,
    input wire [11:0] videoout_ss_in_nexthcount,
    input wire [8:0] videoout_ss_in_vpos,
    input wire [8:0] videoout_ss_in_vdisp,
    input wire videoout_ss_in_invsync,
    input wire videoout_ss_in_activelinelsb,
    input wire videoout_ss_in_gpustat_interlacefield,
    input wire videoout_ss_in_gpustat_drawingoddline,
    output wire videoout_ss_out_interlaceddisplayfield,
    output wire [11:0] videoout_ss_out_nexthcount,
    output wire [8:0] videoout_ss_out_vpos,
    output wire [8:0] videoout_ss_out_vdisp,
    output wire videoout_ss_out_invsync,
    output wire videoout_ss_out_activelinelsb,
    output wire videoout_ss_out_gpustat_interlacefield,
    output wire videoout_ss_out_gpustat_drawingoddline
);
    localparam [2:0] S_WAITNEWLINE = 3'd0;
    localparam [2:0] S_WAITREQUEST = 3'd1;
    localparam [2:0] S_REQUEST = 3'd2;
    localparam [2:0] S_REQUEST2 = 3'd3;
    localparam [2:0] S_WAITREAD = 3'd4;
    localparam [2:0] S_WAITREAD2 = 3'd5;
    wire [9:0] g_displayoffsetx;
    reg [8:0] g_displayoffsety;
    wire [9:0] g_vdisplaystart;
    wire [9:0] g_vdisplayend;
    reg [9:0] g_displayadjusty;
    reg [10:0] g_displaylinecount;
    reg g_blankline;
    wire [63:0] g_lineram_din;
    wire g_videoout_reports_s_vsync;
    wire g_videoout_reports_s_irq_vblank;
    wire g_videoout_reports_s_hblank_tmr;
    wire g_videoout_reports_s_gpustat_interlacefield;
    wire g_videoout_reports_s_gpustat_drawingoddline;
    wire g_videoout_reports_s_invsync;
    wire g_videoout_reports_s_interlaceddisplayfield;
    wire g_videoout_reports_s_activelinelsb;
    wire g_videoout_reports_s_dotclock;
    wire g_videoout_reports_a_vsync;
    wire g_videoout_reports_a_irq_vblank;
    wire g_videoout_reports_a_hblank_tmr;
    wire g_videoout_reports_a_gpustat_interlacefield;
    wire g_videoout_reports_a_gpustat_drawingoddline;
    wire g_videoout_reports_a_invsync;
    wire g_videoout_reports_a_interlaceddisplayfield;
    wire g_videoout_reports_a_activelinelsb;
    wire g_videoout_reports_a_dotclock;
    wire g_videoout_out_s_hsync;
    wire g_videoout_out_s_vsync;
    wire g_videoout_out_s_hblank;
    wire g_videoout_out_s_vblank;
    wire [10:0] g_videoout_out_s_displaywidth;
    wire [9:0] g_videoout_out_s_displayheight;
    wire [10:0] g_videoout_out_s_displaywidthreal;
    wire [9:0] g_videoout_out_s_displayheightreal;
    wire [9:0] g_videoout_out_s_displayoffsetx;
    wire [8:0] g_videoout_out_s_displayoffsety;
    wire g_videoout_out_s_ce;
    wire g_videoout_out_s_interlace;
    wire [7:0] g_videoout_out_s_r;
    wire [7:0] g_videoout_out_s_g;
    wire [7:0] g_videoout_out_s_b;
    wire g_videoout_out_s_ispal;
    wire [2:0] g_videoout_out_s_hresmode;
    wire g_videoout_out_a_hsync;
    wire g_videoout_out_a_vsync;
    wire g_videoout_out_a_hblank;
    wire g_videoout_out_a_vblank;
    wire [10:0] g_videoout_out_a_displaywidth;
    wire [9:0] g_videoout_out_a_displayheight;
    wire [10:0] g_videoout_out_a_displaywidthreal;
    wire [9:0] g_videoout_out_a_displayheightreal;
    wire [9:0] g_videoout_out_a_displayoffsetx;
    wire [8:0] g_videoout_out_a_displayoffsety;
    wire g_videoout_out_a_ce;
    wire g_videoout_out_a_interlace;
    wire [7:0] g_videoout_out_a_r;
    wire [7:0] g_videoout_out_a_g;
    wire [7:0] g_videoout_out_a_b;
    wire g_videoout_out_a_ispal;
    wire [2:0] g_videoout_out_a_hresmode;
    wire g_videoout_ss_out_s_interlaceddisplayfield;
    wire [11:0] g_videoout_ss_out_s_nexthcount;
    wire [8:0] g_videoout_ss_out_s_vpos;
    wire [8:0] g_videoout_ss_out_s_vdisp;
    wire g_videoout_ss_out_s_invsync;
    wire g_videoout_ss_out_s_activelinelsb;
    wire g_videoout_ss_out_s_gpustat_interlacefield;
    wire g_videoout_ss_out_s_gpustat_drawingoddline;
    wire g_videoout_ss_out_a_interlaceddisplayfield;
    wire [11:0] g_videoout_ss_out_a_nexthcount;
    wire [8:0] g_videoout_ss_out_a_vpos;
    wire [8:0] g_videoout_ss_out_a_vdisp;
    wire g_videoout_ss_out_a_invsync;
    wire g_videoout_ss_out_a_activelinelsb;
    wire g_videoout_ss_out_a_gpustat_interlacefield;
    wire g_videoout_ss_out_a_gpustat_drawingoddline;
    wire g_videoout_request_s_fetch;
    wire [9:0] g_videoout_request_s_fetchsize;
    wire [8:0] g_videoout_request_s_lineinnext;
    wire [9:0] g_videoout_request_s_xpos;
    wire [8:0] g_videoout_request_s_linedisp;
    wire g_videoout_request_as_fetch;
    wire [9:0] g_videoout_request_as_fetchsize;
    wire [8:0] g_videoout_request_as_lineinnext;
    wire [9:0] g_videoout_request_as_xpos;
    wire [8:0] g_videoout_request_as_linedisp;
    wire g_videoout_request_aa_fetch;
    wire [9:0] g_videoout_request_aa_fetchsize;
    wire [8:0] g_videoout_request_aa_lineinnext;
    wire [9:0] g_videoout_request_aa_xpos;
    wire [8:0] g_videoout_request_aa_linedisp;
    wire [10:0] g_videoout_readaddr_s;
    wire [10:0] g_videoout_readaddr_a;
    wire g_allowunpause_a;
    wire g_videoout_request_clk2x_fetch;
    wire [9:0] g_videoout_request_clk2x_fetchsize;
    wire [8:0] g_videoout_request_clk2x_lineinnext;
    wire [9:0] g_videoout_request_clk2x_xpos;
    wire [8:0] g_videoout_request_clk2x_linedisp;
    wire g_videoout_request_clkvid_fetch;
    wire [9:0] g_videoout_request_clkvid_fetchsize;
    wire [8:0] g_videoout_request_clkvid_lineinnext;
    wire [9:0] g_videoout_request_clkvid_xpos;
    wire [8:0] g_videoout_request_clkvid_linedisp;
    wire [10:0] g_videoout_readaddr;
    wire [15:0] g_videoout_pixelread;
    wire [15:0] g_videoout_pixelread2;
    reg [2:0] g_state;
    reg [1:0] g_waitcnt;
    reg [9:0] g_reqposx;
    reg [8:0] g_reqposy;
    reg [10:0] g_reqsize;
    reg [8:0] g_lineact;
    reg [8:0] g_filladdr;
    reg [8:0] g_filladdr2;
    reg g_store;
    reg g_store2;
    wire [23:0] g_overlay_data;
    wire g_overlay_ena;
    wire [15:0] g_fpstext;
    wire [23:0] g_overlay_fps_data;
    wire g_overlay_fps_ena;
    wire [23:0] g_overlay_cd_data;
    wire g_overlay_cd_ena;
    wire [7:0] g_errortext;
    wire [23:0] g_overlay_error_data;
    wire g_overlay_error_ena;
    wire [39:0] g_lbatext;
    wire [23:0] g_overlay_lba_data;
    wire g_overlay_lba_ena;
    wire [23:0] g_debugtextdbg;
    wire [23:0] g_debugtextdbg_data;
    wire g_debugtextdbg_ena;
    wire g_overlay_gun1_ena;
    wire g_overlay_gun2_ena;
    reg [9:0] g_gun1x_screen;
    reg [9:0] g_gun2x_screen;
    reg [9:0] g_gun1y_screen;
    reg [9:0] g_gun2y_screen;
    function [9:0] u10;
        input [63:0] v;
        begin u10 = v[9:0]; end
    endfunction
    function [10:0] u11;
        input [63:0] v;
        begin u11 = v[10:0]; end
    endfunction
    function [17:0] u18;
        input [63:0] v;
        begin u18 = v[17:0]; end
    endfunction
    function [31:0] u32;
        input [63:0] v;
        begin u32 = v[31:0]; end
    endfunction
    function [7:0] u8;
        input [63:0] v;
        begin u8 = v[7:0]; end
    endfunction
    function [8:0] u9;
        input [63:0] v;
        begin u9 = v[8:0]; end
    endfunction
    initial begin
        requestvrammirror = 1'b0;
        g_displayoffsety = 0;
        g_displayadjusty = 0;
        g_displaylinecount = 0;
        g_blankline = 1'b0;
        g_state = S_WAITNEWLINE;
        g_reqposx = 0;
        g_reqposy = 0;
        g_reqsize = 0;
        g_lineact = 0;
        g_filladdr = 0;
        g_filladdr2 = 0;
        g_store = 1'b0;
        g_store2 = 1'b0;
    end
    assign videoout_reports_vsync = ((syncvideoout == 1'b1) ? g_videoout_reports_s_vsync : g_videoout_reports_a_vsync);
    assign videoout_reports_irq_vblank = ((syncvideoout == 1'b1) ? g_videoout_reports_s_irq_vblank : g_videoout_reports_a_irq_vblank);
    assign videoout_reports_hblank_tmr = ((syncvideoout == 1'b1) ? g_videoout_reports_s_hblank_tmr : g_videoout_reports_a_hblank_tmr);
    assign videoout_reports_gpustat_interlacefield = ((syncvideoout == 1'b1) ? g_videoout_reports_s_gpustat_interlacefield : g_videoout_reports_a_gpustat_interlacefield);
    assign videoout_reports_gpustat_drawingoddline = ((syncvideoout == 1'b1) ? g_videoout_reports_s_gpustat_drawingoddline : g_videoout_reports_a_gpustat_drawingoddline);
    assign videoout_reports_invsync = ((syncvideoout == 1'b1) ? g_videoout_reports_s_invsync : g_videoout_reports_a_invsync);
    assign videoout_reports_interlaceddisplayfield = ((syncvideoout == 1'b1) ? g_videoout_reports_s_interlaceddisplayfield : g_videoout_reports_a_interlaceddisplayfield);
    assign videoout_reports_activelinelsb = ((syncvideoout == 1'b1) ? g_videoout_reports_s_activelinelsb : g_videoout_reports_a_activelinelsb);
    assign videoout_reports_dotclock = ((syncvideoout == 1'b1) ? g_videoout_reports_s_dotclock : g_videoout_reports_a_dotclock);
    assign videoout_out_hsync = ((syncvideoout == 1'b1) ? g_videoout_out_s_hsync : g_videoout_out_a_hsync);
    assign videoout_out_vsync = ((syncvideoout == 1'b1) ? g_videoout_out_s_vsync : g_videoout_out_a_vsync);
    assign videoout_out_hblank = ((syncvideoout == 1'b1) ? g_videoout_out_s_hblank : g_videoout_out_a_hblank);
    assign videoout_out_vblank = ((syncvideoout == 1'b1) ? g_videoout_out_s_vblank : g_videoout_out_a_vblank);
    assign videoout_out_displaywidth = ((syncvideoout == 1'b1) ? g_videoout_out_s_displaywidth : g_videoout_out_a_displaywidth);
    assign videoout_out_displayheight = ((syncvideoout == 1'b1) ? g_videoout_out_s_displayheight : g_videoout_out_a_displayheight);
    assign videoout_out_displaywidthreal = ((syncvideoout == 1'b1) ? g_videoout_out_s_displaywidthreal : g_videoout_out_a_displaywidthreal);
    assign videoout_out_displayheightreal = ((syncvideoout == 1'b1) ? g_videoout_out_s_displayheightreal : g_videoout_out_a_displayheightreal);
    assign videoout_out_displayoffsetx = ((syncvideoout == 1'b1) ? g_videoout_out_s_displayoffsetx : g_videoout_out_a_displayoffsetx);
    assign videoout_out_displayoffsety = ((syncvideoout == 1'b1) ? g_videoout_out_s_displayoffsety : g_videoout_out_a_displayoffsety);
    assign videoout_out_ce = ((syncvideoout == 1'b1) ? g_videoout_out_s_ce : g_videoout_out_a_ce);
    assign videoout_out_interlace = ((syncvideoout == 1'b1) ? g_videoout_out_s_interlace : g_videoout_out_a_interlace);
    assign videoout_out_r = ((syncvideoout == 1'b1) ? g_videoout_out_s_r : g_videoout_out_a_r);
    assign videoout_out_g = ((syncvideoout == 1'b1) ? g_videoout_out_s_g : g_videoout_out_a_g);
    assign videoout_out_b = ((syncvideoout == 1'b1) ? g_videoout_out_s_b : g_videoout_out_a_b);
    assign videoout_out_ispal = ((syncvideoout == 1'b1) ? g_videoout_out_s_ispal : g_videoout_out_a_ispal);
    assign videoout_out_hresmode = ((syncvideoout == 1'b1) ? g_videoout_out_s_hresmode : g_videoout_out_a_hresmode);
    assign videoout_ss_out_interlaceddisplayfield = ((syncvideoout == 1'b1) ? g_videoout_ss_out_s_interlaceddisplayfield : g_videoout_ss_out_a_interlaceddisplayfield);
    assign videoout_ss_out_nexthcount = ((syncvideoout == 1'b1) ? g_videoout_ss_out_s_nexthcount : g_videoout_ss_out_a_nexthcount);
    assign videoout_ss_out_vpos = ((syncvideoout == 1'b1) ? g_videoout_ss_out_s_vpos : g_videoout_ss_out_a_vpos);
    assign videoout_ss_out_vdisp = ((syncvideoout == 1'b1) ? g_videoout_ss_out_s_vdisp : g_videoout_ss_out_a_vdisp);
    assign videoout_ss_out_invsync = ((syncvideoout == 1'b1) ? g_videoout_ss_out_s_invsync : g_videoout_ss_out_a_invsync);
    assign videoout_ss_out_activelinelsb = ((syncvideoout == 1'b1) ? g_videoout_ss_out_s_activelinelsb : g_videoout_ss_out_a_activelinelsb);
    assign videoout_ss_out_gpustat_interlacefield = ((syncvideoout == 1'b1) ? g_videoout_ss_out_s_gpustat_interlacefield : g_videoout_ss_out_a_gpustat_interlacefield);
    assign videoout_ss_out_gpustat_drawingoddline = ((syncvideoout == 1'b1) ? g_videoout_ss_out_s_gpustat_drawingoddline : g_videoout_ss_out_a_gpustat_drawingoddline);
    assign g_videoout_readaddr = ((syncvideoout == 1'b1) ? g_videoout_readaddr_s : g_videoout_readaddr_a);
    assign g_videoout_request_clk2x_fetch = ((syncvideoout == 1'b1) ? g_videoout_request_s_fetch : g_videoout_request_as_fetch);
    assign g_videoout_request_clk2x_fetchsize = ((syncvideoout == 1'b1) ? g_videoout_request_s_fetchsize : g_videoout_request_as_fetchsize);
    assign g_videoout_request_clk2x_lineinnext = ((syncvideoout == 1'b1) ? g_videoout_request_s_lineinnext : g_videoout_request_as_lineinnext);
    assign g_videoout_request_clk2x_xpos = ((syncvideoout == 1'b1) ? g_videoout_request_s_xpos : g_videoout_request_as_xpos);
    assign g_videoout_request_clk2x_linedisp = ((syncvideoout == 1'b1) ? g_videoout_request_s_linedisp : g_videoout_request_as_linedisp);
    assign g_videoout_request_clkvid_fetch = ((syncvideoout == 1'b1) ? g_videoout_request_s_fetch : g_videoout_request_aa_fetch);
    assign g_videoout_request_clkvid_fetchsize = ((syncvideoout == 1'b1) ? g_videoout_request_s_fetchsize : g_videoout_request_aa_fetchsize);
    assign g_videoout_request_clkvid_lineinnext = ((syncvideoout == 1'b1) ? g_videoout_request_s_lineinnext : g_videoout_request_aa_lineinnext);
    assign g_videoout_request_clkvid_xpos = ((syncvideoout == 1'b1) ? g_videoout_request_s_xpos : g_videoout_request_aa_xpos);
    assign g_videoout_request_clkvid_linedisp = ((syncvideoout == 1'b1) ? g_videoout_request_s_linedisp : g_videoout_request_aa_linedisp);
    assign allowunpause = ((syncvideoout == 1'b1) ? 1'b1 : g_allowunpause_a);

    psx_gpu_videoout_sync igpu_videoout_sync (
        .clk1x(clk1x),
        .clk2x(clk2x),
        .ce(ce),
        .reset(reset),
        .softreset(softreset),
        .videoout_settings_gpustat_verres(videoout_settings_gpustat_verres),
        .videoout_settings_gpustat_palvideomode(videoout_settings_gpustat_palvideomode),
        .videoout_settings_gpustat_vertinterlace(videoout_settings_gpustat_vertinterlace),
        .videoout_settings_gpustat_horres2(videoout_settings_gpustat_horres2),
        .videoout_settings_gpustat_horres1(videoout_settings_gpustat_horres1),
        .videoout_settings_gpustat_colordepth24(videoout_settings_gpustat_colordepth24),
        .videoout_settings_gpustat_displaydisable(videoout_settings_gpustat_displaydisable),
        .videoout_settings_vramrange(videoout_settings_vramrange),
        .videoout_settings_hdisplayrange(videoout_settings_hdisplayrange),
        .videoout_settings_vdisplayrange(videoout_settings_vdisplayrange),
        .videoout_settings_pal60(videoout_settings_pal60),
        .videoout_settings_syncinterlace(videoout_settings_syncinterlace),
        .videoout_settings_rotate180(videoout_settings_rotate180),
        .videoout_settings_fixedvblank(videoout_settings_fixedvblank),
        .videoout_settings_vcrop(videoout_settings_vcrop),
        .videoout_settings_hcrop(videoout_settings_hcrop),
        .videoout_settings_dither24(videoout_settings_dither24),
        .videoout_settings_render24(videoout_settings_render24),
        .videoout_reports_vsync(g_videoout_reports_s_vsync),
        .videoout_reports_irq_vblank(g_videoout_reports_s_irq_vblank),
        .videoout_reports_hblank_tmr(g_videoout_reports_s_hblank_tmr),
        .videoout_reports_gpustat_interlacefield(g_videoout_reports_s_gpustat_interlacefield),
        .videoout_reports_gpustat_drawingoddline(g_videoout_reports_s_gpustat_drawingoddline),
        .videoout_reports_invsync(g_videoout_reports_s_invsync),
        .videoout_reports_interlaceddisplayfield(g_videoout_reports_s_interlaceddisplayfield),
        .videoout_reports_activelinelsb(g_videoout_reports_s_activelinelsb),
        .videoout_reports_dotclock(g_videoout_reports_s_dotclock),
        .videoout_request_fetch(g_videoout_request_s_fetch),
        .videoout_request_fetchsize(g_videoout_request_s_fetchsize),
        .videoout_request_lineinnext(g_videoout_request_s_lineinnext),
        .videoout_request_xpos(g_videoout_request_s_xpos),
        .videoout_request_linedisp(g_videoout_request_s_linedisp),
        .videoout_readaddr(g_videoout_readaddr_s),
        .videoout_pixelread(g_videoout_pixelread),
        .overlay_data(g_overlay_data),
        .overlay_ena(g_overlay_ena),
        .videoout_out_hsync(g_videoout_out_s_hsync),
        .videoout_out_vsync(g_videoout_out_s_vsync),
        .videoout_out_hblank(g_videoout_out_s_hblank),
        .videoout_out_vblank(g_videoout_out_s_vblank),
        .videoout_out_displaywidth(g_videoout_out_s_displaywidth),
        .videoout_out_displayheight(g_videoout_out_s_displayheight),
        .videoout_out_displaywidthreal(g_videoout_out_s_displaywidthreal),
        .videoout_out_displayheightreal(g_videoout_out_s_displayheightreal),
        .videoout_out_displayoffsetx(g_videoout_out_s_displayoffsetx),
        .videoout_out_displayoffsety(g_videoout_out_s_displayoffsety),
        .videoout_out_ce(g_videoout_out_s_ce),
        .videoout_out_interlace(g_videoout_out_s_interlace),
        .videoout_out_r(g_videoout_out_s_r),
        .videoout_out_g(g_videoout_out_s_g),
        .videoout_out_b(g_videoout_out_s_b),
        .videoout_out_ispal(g_videoout_out_s_ispal),
        .videoout_out_hresmode(g_videoout_out_s_hresmode),
        .videoout_ss_in_interlaceddisplayfield(videoout_ss_in_interlaceddisplayfield),
        .videoout_ss_in_nexthcount(videoout_ss_in_nexthcount),
        .videoout_ss_in_vpos(videoout_ss_in_vpos),
        .videoout_ss_in_vdisp(videoout_ss_in_vdisp),
        .videoout_ss_in_invsync(videoout_ss_in_invsync),
        .videoout_ss_in_activelinelsb(videoout_ss_in_activelinelsb),
        .videoout_ss_in_gpustat_interlacefield(videoout_ss_in_gpustat_interlacefield),
        .videoout_ss_in_gpustat_drawingoddline(videoout_ss_in_gpustat_drawingoddline),
        .videoout_ss_out_interlaceddisplayfield(g_videoout_ss_out_s_interlaceddisplayfield),
        .videoout_ss_out_nexthcount(g_videoout_ss_out_s_nexthcount),
        .videoout_ss_out_vpos(g_videoout_ss_out_s_vpos),
        .videoout_ss_out_vdisp(g_videoout_ss_out_s_vdisp),
        .videoout_ss_out_invsync(g_videoout_ss_out_s_invsync),
        .videoout_ss_out_activelinelsb(g_videoout_ss_out_s_activelinelsb),
        .videoout_ss_out_gpustat_interlacefield(g_videoout_ss_out_s_gpustat_interlacefield),
        .videoout_ss_out_gpustat_drawingoddline(g_videoout_ss_out_s_gpustat_drawingoddline)
    );

    psx_gpu_videoout_async igpu_videoout_async (
        .clk1x(clk1x),
        .clk2x(clk2x),
        .clkvid(clkvid),
        .ce_1x(ce),
        .reset_1x(reset),
        .softreset_1x(softreset),
        .savestate_pause_1x(savestate_pause),
        .system_paused_1x(system_paused),
        .allowunpause1x(g_allowunpause_a),
        .videoout_settings_1x_gpustat_verres(videoout_settings_gpustat_verres),
        .videoout_settings_1x_gpustat_palvideomode(videoout_settings_gpustat_palvideomode),
        .videoout_settings_1x_gpustat_vertinterlace(videoout_settings_gpustat_vertinterlace),
        .videoout_settings_1x_gpustat_horres2(videoout_settings_gpustat_horres2),
        .videoout_settings_1x_gpustat_horres1(videoout_settings_gpustat_horres1),
        .videoout_settings_1x_gpustat_colordepth24(videoout_settings_gpustat_colordepth24),
        .videoout_settings_1x_gpustat_displaydisable(videoout_settings_gpustat_displaydisable),
        .videoout_settings_1x_vramrange(videoout_settings_vramrange),
        .videoout_settings_1x_hdisplayrange(videoout_settings_hdisplayrange),
        .videoout_settings_1x_vdisplayrange(videoout_settings_vdisplayrange),
        .videoout_settings_1x_pal60(videoout_settings_pal60),
        .videoout_settings_1x_syncinterlace(videoout_settings_syncinterlace),
        .videoout_settings_1x_rotate180(videoout_settings_rotate180),
        .videoout_settings_1x_fixedvblank(videoout_settings_fixedvblank),
        .videoout_settings_1x_vcrop(videoout_settings_vcrop),
        .videoout_settings_1x_hcrop(videoout_settings_hcrop),
        .videoout_settings_1x_dither24(videoout_settings_dither24),
        .videoout_settings_1x_render24(videoout_settings_render24),
        .videoout_reports_1x_vsync(g_videoout_reports_a_vsync),
        .videoout_reports_1x_irq_vblank(g_videoout_reports_a_irq_vblank),
        .videoout_reports_1x_hblank_tmr(g_videoout_reports_a_hblank_tmr),
        .videoout_reports_1x_gpustat_interlacefield(g_videoout_reports_a_gpustat_interlacefield),
        .videoout_reports_1x_gpustat_drawingoddline(g_videoout_reports_a_gpustat_drawingoddline),
        .videoout_reports_1x_invsync(g_videoout_reports_a_invsync),
        .videoout_reports_1x_interlaceddisplayfield(g_videoout_reports_a_interlaceddisplayfield),
        .videoout_reports_1x_activelinelsb(g_videoout_reports_a_activelinelsb),
        .videoout_reports_1x_dotclock(g_videoout_reports_a_dotclock),
        .videoout_request_2x_fetch(g_videoout_request_as_fetch),
        .videoout_request_2x_fetchsize(g_videoout_request_as_fetchsize),
        .videoout_request_2x_lineinnext(g_videoout_request_as_lineinnext),
        .videoout_request_2x_xpos(g_videoout_request_as_xpos),
        .videoout_request_2x_linedisp(g_videoout_request_as_linedisp),
        .videoout_request_vid_fetch(g_videoout_request_aa_fetch),
        .videoout_request_vid_fetchsize(g_videoout_request_aa_fetchsize),
        .videoout_request_vid_lineinnext(g_videoout_request_aa_lineinnext),
        .videoout_request_vid_xpos(g_videoout_request_aa_xpos),
        .videoout_request_vid_linedisp(g_videoout_request_aa_linedisp),
        .videoout_readaddr(g_videoout_readaddr_a),
        .videoout_pixelread(g_videoout_pixelread),
        .videoout_pixelread2(g_videoout_pixelread2),
        .overlay_data(g_overlay_data),
        .overlay_ena(g_overlay_ena),
        .videoout_out_hsync(g_videoout_out_a_hsync),
        .videoout_out_vsync(g_videoout_out_a_vsync),
        .videoout_out_hblank(g_videoout_out_a_hblank),
        .videoout_out_vblank(g_videoout_out_a_vblank),
        .videoout_out_displaywidth(g_videoout_out_a_displaywidth),
        .videoout_out_displayheight(g_videoout_out_a_displayheight),
        .videoout_out_displaywidthreal(g_videoout_out_a_displaywidthreal),
        .videoout_out_displayheightreal(g_videoout_out_a_displayheightreal),
        .videoout_out_displayoffsetx(g_videoout_out_a_displayoffsetx),
        .videoout_out_displayoffsety(g_videoout_out_a_displayoffsety),
        .videoout_out_ce(g_videoout_out_a_ce),
        .videoout_out_interlace(g_videoout_out_a_interlace),
        .videoout_out_r(g_videoout_out_a_r),
        .videoout_out_g(g_videoout_out_a_g),
        .videoout_out_b(g_videoout_out_a_b),
        .videoout_out_ispal(g_videoout_out_a_ispal),
        .videoout_out_hresmode(g_videoout_out_a_hresmode),
        .videoout_ss_in_interlaceddisplayfield(videoout_ss_in_interlaceddisplayfield),
        .videoout_ss_in_nexthcount(videoout_ss_in_nexthcount),
        .videoout_ss_in_vpos(videoout_ss_in_vpos),
        .videoout_ss_in_vdisp(videoout_ss_in_vdisp),
        .videoout_ss_in_invsync(videoout_ss_in_invsync),
        .videoout_ss_in_activelinelsb(videoout_ss_in_activelinelsb),
        .videoout_ss_in_gpustat_interlacefield(videoout_ss_in_gpustat_interlacefield),
        .videoout_ss_in_gpustat_drawingoddline(videoout_ss_in_gpustat_drawingoddline),
        .videoout_ss_out_interlaceddisplayfield(g_videoout_ss_out_a_interlaceddisplayfield),
        .videoout_ss_out_nexthcount(g_videoout_ss_out_a_nexthcount),
        .videoout_ss_out_vpos(g_videoout_ss_out_a_vpos),
        .videoout_ss_out_vdisp(g_videoout_ss_out_a_vdisp),
        .videoout_ss_out_invsync(g_videoout_ss_out_a_invsync),
        .videoout_ss_out_activelinelsb(g_videoout_ss_out_a_activelinelsb),
        .videoout_ss_out_gpustat_interlacefield(g_videoout_ss_out_a_gpustat_interlacefield),
        .videoout_ss_out_gpustat_drawingoddline(g_videoout_ss_out_a_gpustat_drawingoddline)
    );
    assign requestvramenable = ((((g_state == S_REQUEST) | (g_state == S_REQUEST2)) & (requestvramidle == 1'b1)) ? 1'b1 : 1'b0);
    assign requestvramxpos = ((((g_state == S_REQUEST) | (g_state == S_REQUEST2)) & (requestvramidle == 1'b1)) ? g_reqposx : 0);
    assign requestvramypos = ((((g_state == S_REQUEST) | (g_state == S_REQUEST2)) & (requestvramidle == 1'b1)) ? g_reqposy : 0);
    assign requestvramsize = ((((g_state == S_REQUEST) | (g_state == S_REQUEST2)) & (requestvramidle == 1'b1)) ? g_reqsize : 0);
    assign g_displayoffsetx = videoout_settings_vramrange[9:0];
    assign g_vdisplaystart = videoout_settings_vdisplayrange[9:0];
    assign g_vdisplayend = videoout_settings_vdisplayrange[19:10];
    assign g_lineram_din = ((g_blankline == 1'b1) ? 0 : vram_dout);

    always @(posedge clk2x) begin
        g_displayoffsety <= videoout_settings_vramrange[18:10];
        g_displayadjusty <= 0;
        if (((videoout_settings_gpustat_palvideomode == 1'b1) & (videoout_settings_pal60 == 1'b0))) begin
            if ((g_vdisplaystart < 19)) begin
                if (((videoout_settings_gpustat_verres == 1'b1) & (videoout_settings_gpustat_vertinterlace == 1'b1))) begin
                    g_displayoffsety <= u9((videoout_settings_vramrange[18:10] + ((19 - g_vdisplaystart) * 2)));
                    g_displayadjusty <= u10(((19 - g_vdisplaystart) * 2));
                end else begin
                    g_displayoffsety <= u9((videoout_settings_vramrange[18:10] + (19 - g_vdisplaystart)));
                    g_displayadjusty <= (19 - g_vdisplaystart);
                end
            end
        end else begin
            if ((g_vdisplaystart < 16)) begin
                if (((videoout_settings_gpustat_verres == 1'b1) & (videoout_settings_gpustat_vertinterlace == 1'b1))) begin
                    g_displayoffsety <= u9((videoout_settings_vramrange[18:10] + ((16 - g_vdisplaystart) * 2)));
                    g_displayadjusty <= u10(((16 - g_vdisplaystart) * 2));
                end else begin
                    g_displayoffsety <= u9((videoout_settings_vramrange[18:10] + (16 - g_vdisplaystart)));
                    g_displayadjusty <= (16 - g_vdisplaystart);
                end
            end
        end
        if ((g_vdisplayend > g_vdisplaystart)) begin
            if ((videoout_settings_gpustat_verres == 1'b1)) begin
                g_displaylinecount <= {u10((g_vdisplayend - g_vdisplaystart)), 1'b0};
            end else begin
                g_displaylinecount <= u11((g_vdisplayend - g_vdisplaystart));
            end
        end else begin
            g_displaylinecount <= -1;
        end
        if (((g_state == S_WAITREAD) | (g_state == S_WAITREAD2))) begin
            if ((vram_dout_ready == 1'b1)) begin
                if ((g_state == S_WAITREAD)) begin
                    g_filladdr <= (g_filladdr + 1);
                end else begin
                    g_filladdr2 <= (g_filladdr2 + 1);
                end
            end
            if ((requestvramdone == 1'b1)) begin
                g_store <= 1'b0;
                g_store2 <= 1'b0;
                if (((g_state == S_WAITREAD) & (videoout_settings_render24 == 1'b1))) begin
                    requestvrammirror <= 1'b1;
                    g_state <= S_REQUEST2;
                end else begin
                    g_state <= S_WAITNEWLINE;
                end
            end
        end
        if ((reset == 1'b1)) begin
            g_state <= S_WAITNEWLINE;
            g_lineact <= 0;
        end else if ((savestate_pause == 1'b0)) begin
            case (g_state)
                S_WAITNEWLINE: begin
                    requestvrammirror <= 1'b0;
                    if (((((videoout_on == 1'b1) & (g_videoout_request_clk2x_lineinnext != g_lineact)) & (g_videoout_request_clk2x_fetch == 1'b1)) & (videoout_settings_gpustat_displaydisable == 1'b0))) begin
                        g_waitcnt <= 3;
                        g_state <= S_WAITREQUEST;
                    end
                end
                S_WAITREQUEST: begin
                    if ((g_waitcnt > 0)) begin
                        g_waitcnt <= (g_waitcnt - 1);
                    end else begin
                        g_state <= S_REQUEST;
                        g_lineact <= g_videoout_request_clk2x_lineinnext;
                        g_reqposx <= g_displayoffsetx;
                        g_reqposy <= (g_videoout_request_clk2x_lineinnext + g_displayoffsety);
                        g_blankline <= 1'b0;
                        if (((g_displayadjusty > 0) & ((u11(g_videoout_request_clk2x_lineinnext) + u11(g_displayadjusty)) >= g_displaylinecount))) begin
                            g_blankline <= 1'b1;
                        end
                        g_filladdr <= {g_videoout_request_clk2x_lineinnext[0], 8'h00};
                        g_filladdr2 <= {g_videoout_request_clk2x_lineinnext[0], 8'h00};
                        if ((videoout_settings_gpustat_verres == 1'b1)) begin
                            g_filladdr[8] <= g_videoout_request_clk2x_lineinnext[1];
                            g_filladdr2[8] <= g_videoout_request_clk2x_lineinnext[1];
                        end
                        if ((videoout_settings_gpustat_colordepth24 == 1'b1)) begin
                            g_reqsize <= (u11(g_videoout_request_clk2x_fetchsize) + u11(g_videoout_request_clk2x_fetchsize[9:1]));
                        end else begin
                            g_reqsize <= {1'b0, g_videoout_request_clk2x_fetchsize};
                        end
                    end
                end
                S_REQUEST: begin
                    if ((requestvramidle == 1'b1)) begin
                        g_state <= S_WAITREAD;
                        g_store <= 1'b1;
                    end
                end
                S_WAITREAD: begin
                end
                S_REQUEST2: begin
                    if ((requestvramidle == 1'b1)) begin
                        g_state <= S_WAITREAD2;
                        g_store2 <= 1'b1;
                    end
                end
                S_WAITREAD2: begin
                end
            endcase
        end
    end


    psx_dpram_dif #(
        .addr_width_a(9),
        .data_width_a(64),
        .addr_width_b(11),
        .data_width_b(16)
    ) ilineram (
        .clock_a(clk2x),
        .address_a($unsigned(g_filladdr)),
        .data_a(g_lineram_din),
        .wren_a((vram_dout_ready & g_store)),
        .clock_b(clkvid),
        .address_b($unsigned(g_videoout_readaddr)),
        .data_b(16'h0000),
        .wren_b(1'b0),
        .q_b(g_videoout_pixelread),
        .cs_a(1'b1),
        .cs_b(1'b1),
        .clken_a(1'b1),
        .clken_b(1'b1)
    );

    psx_dpram_dif #(
        .addr_width_a(9),
        .data_width_a(64),
        .addr_width_b(11),
        .data_width_b(16)
    ) ilineram2 (
        .clock_a(clk2x),
        .address_a($unsigned(g_filladdr2)),
        .data_a(g_lineram_din),
        .wren_a((vram_dout_ready & g_store2)),
        .clock_b(clkvid),
        .address_b($unsigned(g_videoout_readaddr)),
        .data_b(16'h0000),
        .wren_b(1'b0),
        .q_b(g_videoout_pixelread2),
        .cs_a(1'b1),
        .cs_b(1'b1),
        .clken_a(1'b1),
        .clken_b(1'b1)
    );
    assign g_fpstext[7:0] = (u8(fpscountbcd[3:0]) + 48);
    assign g_fpstext[15:8] = (u8(fpscountbcd[7:4]) + 48);

    psx_gpu_overlay #(
        .cols(2),
        .backgroundon(1'b1),
        .rgb_back(24'hffffff),
        .rgb_front(24'h0000ff),
        .offsetx(4),
        .offsety(4)
    ) ioverlayfps (
        .clk(clkvid),
        .ce(videoout_out_ce),
        .ena(fpscounton),
        .i_pixel_out_x(u11(g_videoout_request_clkvid_xpos)),
        .i_pixel_out_y(u10($signed(u32(g_videoout_request_clkvid_linedisp)))),
        .o_pixel_out_data(g_overlay_fps_data),
        .o_pixel_out_ena(g_overlay_fps_ena),
        .textstring(g_fpstext)
    );

    psx_gpu_overlay #(
        .cols(2),
        .backgroundon(1'b1),
        .rgb_back(24'hffffff),
        .rgb_front(24'h0000ff),
        .offsetx(4),
        .offsety(24)
    ) ioverlaycd (
        .clk(clkvid),
        .ce(videoout_out_ce),
        .ena(cdslow),
        .i_pixel_out_x(u11(g_videoout_request_clkvid_xpos)),
        .i_pixel_out_y(u10($signed(u32(g_videoout_request_clkvid_linedisp)))),
        .o_pixel_out_data(g_overlay_cd_data),
        .o_pixel_out_ena(g_overlay_cd_ena),
        .textstring(16'h4344)
    );
    assign g_errortext = ((errorcode < 10) ? (u8(errorcode) + 48) : (u8(errorcode) + 55));

    psx_gpu_overlay #(
        .cols(2),
        .backgroundon(1'b1),
        .rgb_back(24'hffffff),
        .rgb_front(24'h0000ff),
        .offsetx(4),
        .offsety(44)
    ) ioverlayerror (
        .clk(clkvid),
        .ce(videoout_out_ce),
        .ena((erroron & errorena)),
        .i_pixel_out_x(u11(g_videoout_request_clkvid_xpos)),
        .i_pixel_out_y(u10($signed(u32(g_videoout_request_clkvid_linedisp)))),
        .o_pixel_out_data(g_overlay_error_data),
        .o_pixel_out_ena(g_overlay_error_ena),
        .textstring({8'h45, g_errortext})
    );
    assign g_lbatext[7:0] = ((lbadisplay[3:0] < 10) ? (u8(lbadisplay[3:0]) + 48) : (u8(lbadisplay[3:0]) + 55));
    assign g_lbatext[15:8] = ((lbadisplay[7:4] < 10) ? (u8(lbadisplay[7:4]) + 48) : (u8(lbadisplay[7:4]) + 55));
    assign g_lbatext[23:16] = ((lbadisplay[11:8] < 10) ? (u8(lbadisplay[11:8]) + 48) : (u8(lbadisplay[11:8]) + 55));
    assign g_lbatext[31:24] = ((lbadisplay[15:12] < 10) ? (u8(lbadisplay[15:12]) + 48) : (u8(lbadisplay[15:12]) + 55));
    assign g_lbatext[39:32] = ((lbadisplay[19:16] < 10) ? (u8(lbadisplay[19:16]) + 48) : (u8(lbadisplay[19:16]) + 55));

    psx_gpu_overlay #(
        .cols(5),
        .backgroundon(1'b1),
        .rgb_back(24'hffffff),
        .rgb_front(24'h0000ff),
        .offsetx(4),
        .offsety(24)
    ) ioverlaylba (
        .clk(clkvid),
        .ce(videoout_out_ce),
        .ena(lbaon),
        .i_pixel_out_x(u11(g_videoout_request_clkvid_xpos)),
        .i_pixel_out_y(u10($signed(u32(g_videoout_request_clkvid_linedisp)))),
        .o_pixel_out_data(g_overlay_lba_data),
        .o_pixel_out_ena(g_overlay_lba_ena),
        .textstring(g_lbatext)
    );

    psx_gpu_overlay #(
        .cols(3),
        .backgroundon(1'b1),
        .rgb_back(24'hffffff),
        .rgb_front(24'h0000ff),
        .offsetx(30),
        .offsety(4)
    ) idebugtext_dbg (
        .clk(clkvid),
        .ce(videoout_out_ce),
        .ena(debugmodeon),
        .i_pixel_out_x(u11(g_videoout_request_clkvid_xpos)),
        .i_pixel_out_y(u10($signed(u32(g_videoout_request_clkvid_linedisp)))),
        .o_pixel_out_data(g_debugtextdbg_data),
        .o_pixel_out_ena(g_debugtextdbg_ena),
        .textstring(24'h444247)
    );

    always @(posedge clkvid) begin
        g_gun1x_screen <= $signed(u32(u10(u18($signed(u32((videoout_out_displaywidth * gun1x)))) >> 8)));
        g_gun2x_screen <= $signed(u32(u10(u18($signed(u32((videoout_out_displaywidth * gun2x)))) >> 8)));
        if ((videoout_settings_gpustat_verres == 1'b1)) begin
            g_gun1y_screen <= {gun1y_scanlines, 1'b0};
            g_gun2y_screen <= {gun2y_scanlines, 1'b0};
        end else begin
            g_gun1y_screen <= {1'b0, gun1y_scanlines};
            g_gun2y_screen <= {1'b0, gun2y_scanlines};
        end
    end


    psx_gpu_crosshair gpu_crosshair1 (
        .clk(clkvid),
        .ce(videoout_out_ce),
        .vsync(videoout_out_vsync),
        .hblank(videoout_out_hblank),
        .xpos_cross(u10(g_gun1x_screen)),
        .ypos_cross(u10($signed(u32(g_gun1y_screen)))),
        .xpos_screen(u10(g_videoout_request_clkvid_xpos)),
        .ypos_screen(u10($signed(u32(g_videoout_request_clkvid_linedisp)))),
        .out_ena(g_overlay_gun1_ena)
    );

    psx_gpu_crosshair gpu_crosshair2 (
        .clk(clkvid),
        .ce(videoout_out_ce),
        .vsync(videoout_out_vsync),
        .hblank(videoout_out_hblank),
        .xpos_cross(u10(g_gun2x_screen)),
        .ypos_cross(u10($signed(u32(g_gun2y_screen)))),
        .xpos_screen(u10(g_videoout_request_clkvid_xpos)),
        .ypos_screen(u10($signed(u32(g_videoout_request_clkvid_linedisp)))),
        .out_ena(g_overlay_gun2_ena)
    );

    psx_justifier_sensor justifier_sensor1 (
        .clk(clk1x),
        .clkvid(clkvid),
        .ce(videoout_out_ce),
        .vsync(videoout_out_vsync),
        .hblank(videoout_out_hblank),
        .offscreen(gun1offscreen),
        .xpos_gun(u10(g_gun1x_screen)),
        .ypos_gun(u10($signed(u32(g_gun1y_screen)))),
        .xpos_screen(u10(g_videoout_request_clkvid_xpos)),
        .ypos_screen(u10($signed(u32(g_videoout_request_clkvid_linedisp)))),
        .out_irq10(gun1irq10)
    );

    psx_justifier_sensor justifier_sensor2 (
        .clk(clk1x),
        .clkvid(clkvid),
        .ce(videoout_out_ce),
        .vsync(videoout_out_vsync),
        .hblank(videoout_out_hblank),
        .offscreen(gun2offscreen),
        .xpos_gun(u10(g_gun2x_screen)),
        .ypos_gun(u10($signed(u32(g_gun2y_screen)))),
        .xpos_screen(u10(g_videoout_request_clkvid_xpos)),
        .ypos_screen(u10($signed(u32(g_videoout_request_clkvid_linedisp)))),
        .out_irq10(gun2irq10)
    );
    assign g_overlay_ena = ((((((g_overlay_error_ena | g_overlay_lba_ena) | g_overlay_cd_ena) | g_overlay_fps_ena) | g_debugtextdbg_ena) | (g_overlay_gun1_ena & gun1crosshairon)) | (g_overlay_gun2_ena & gun2crosshairon));
    assign g_overlay_data = ((g_overlay_error_ena == 1'b1) ? g_overlay_error_data : ((g_overlay_lba_ena == 1'b1) ? g_overlay_lba_data : ((g_overlay_cd_ena == 1'b1) ? g_overlay_cd_data : ((g_overlay_fps_ena == 1'b1) ? g_overlay_fps_data : ((g_debugtextdbg_ena == 1'b1) ? g_debugtextdbg_data : (((g_overlay_gun1_ena == 1'b1) & (gun1crosshairon == 1'b1)) ? 24'h0000ff : (((g_overlay_gun2_ena == 1'b1) & (gun2crosshairon == 1'b1)) ? 24'hffff00 : 0)))))));
endmodule
`default_nettype wire
