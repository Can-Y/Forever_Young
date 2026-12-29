// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module gpu (
    input wire cd_boot_window,
    input wire clk1x,
    input wire clk2x,
    input wire clk2xIndex,
    input wire clkvid,
    input wire ce,
    input wire reset,
    output wire allowunpause,
    input wire savestate_busy,
    input wire system_paused,
    input wire ditherOff,
    input wire interlaced480pHack,
    input wire REPRODUCIBLEGPUTIMING,
    input wire videoout_on,
    input wire isPal,
    input wire pal60,
    input wire fpscountOn,
    input wire noTexture,
    input wire [1:0] textureFilter,
    input wire [1:0] textureFilterStrength,
    input wire textureFilter2DOff,
    input wire dither24,
    input wire render24,
    input wire drawSlow,
    input wire debugmodeOn,
    input wire syncVideoOut,
    input wire syncInterlace,
    input wire rotate180,
    input wire fixedVBlank,
    input wire [1:0] vCrop,
    input wire hCrop,
    input wire oldGPU,
    input wire Gun1CrosshairOn,
    input wire [7:0] Gun1X,
    input wire [8:0] Gun1Y_scanlines,
    input wire Gun1offscreen,
    output wire Gun1IRQ10,
    input wire Gun2CrosshairOn,
    input wire [7:0] Gun2X,
    input wire [8:0] Gun2Y_scanlines,
    input wire Gun2offscreen,
    output wire Gun2IRQ10,
    input wire cdSlow,
    input wire errorOn,
    input wire errorEna,
    input wire [3:0] errorCode,
    input wire LBAOn,
    input wire [19:0] LBAdisplay,
    output wire errorLINE,
    output wire errorRECT,
    output wire errorPOLY,
    output reg errorGPU,
    output wire errorMASK,
    output wire errorFIFO,
    input wire [3:0] bus_addr,
    input wire [31:0] bus_dataWrite,
    input wire bus_read,
    input wire bus_write,
    output reg [31:0] bus_dataRead,
    output reg bus_stall,
    input wire dmaOn,
    output wire gpu_dmaRequest,
    output wire gpu_dmaDrawActive,
    input wire DMA_GPU_waiting,
    input wire DMA_GPU_writeEna,
    input wire DMA_GPU_readEna,
    input wire [31:0] DMA_GPU_write,
    output wire [31:0] DMA_GPU_read,
    output wire irq_VBLANK,
    output reg irq_GPU,
    input wire vram_pause,
    output reg vram_paused,
    input wire vram_BUSY,
    input wire [63:0] vram_DOUT,
    input wire vram_DOUT_READY,
    output reg [7:0] vram_BURSTCNT,
    output reg [27:0] vram_ADDR,
    output reg [63:0] vram_DIN,
    output reg [7:0] vram_BE,
    output reg vram_WE,
    output reg vram_RD,
    output wire hblank_tmr,
    output reg vblank_tmr,
    output wire dotclock,
    output wire video_hsync,
    output wire video_vsync,
    output wire video_hblank,
    output wire video_vblank,
    output wire [10:0] video_DisplayWidth,
    output wire [9:0] video_DisplayHeight,
    output wire [9:0] video_DisplayOffsetX,
    output wire [8:0] video_DisplayOffsetY,
    output wire video_ce,
    output wire video_interlace,
    output wire [7:0] video_r,
    output wire [7:0] video_g,
    output wire [7:0] video_b,
    output wire video_isPal,
    output wire video_fbmode,
    output wire video_fb24,
    output wire [2:0] video_hResMode,
    output wire [3:0] video_frameindex,
    input wire loading_savestate,
    input wire SS_reset,
    input wire [31:0] SS_DataWrite,
    input wire [2:0] SS_Adr,
    input wire SS_wren_GPU,
    input wire SS_wren_Timing,
    input wire SS_rden_GPU,
    input wire SS_rden_Timing,
    output reg [31:0] SS_DataRead_GPU,
    output reg [31:0] SS_DataRead_Timing,
    output reg SS_Idle
);
    localparam [2:0] S_IDLE = 3'd0;
    localparam [2:0] S_WRITESECOND = 3'd1;
    localparam [2:0] S_READSECOND = 3'd2;
    localparam [2:0] S_READVRAM = 3'd3;
    localparam [2:0] S_CLEARLINESTART = 3'd4;
    localparam [2:0] S_CLEARLINE = 3'd5;
    reg g_softreset;
    reg g_softresetpal;
    reg g_drawer_reset;
    wire g_videoout_settings_gpustat_verres;
    wire g_videoout_settings_gpustat_palvideomode;
    wire g_videoout_settings_gpustat_vertinterlace;
    wire g_videoout_settings_gpustat_horres2;
    wire [1:0] g_videoout_settings_gpustat_horres1;
    wire g_videoout_settings_gpustat_colordepth24;
    wire g_videoout_settings_gpustat_displaydisable;
    wire [18:0] g_videoout_settings_vramrange;
    wire [23:0] g_videoout_settings_hdisplayrange;
    wire [19:0] g_videoout_settings_vdisplayrange;
    wire g_videoout_settings_pal60;
    wire g_videoout_settings_syncinterlace;
    wire g_videoout_settings_rotate180;
    wire g_videoout_settings_fixedvblank;
    wire [1:0] g_videoout_settings_vcrop;
    wire g_videoout_settings_hcrop;
    wire g_videoout_settings_dither24;
    wire g_videoout_settings_render24;
    wire g_videoout_reports_vsync;
    wire g_videoout_reports_irq_vblank;
    wire g_videoout_reports_hblank_tmr;
    wire g_videoout_reports_gpustat_interlacefield;
    wire g_videoout_reports_gpustat_drawingoddline;
    wire g_videoout_reports_invsync;
    wire g_videoout_reports_interlaceddisplayfield;
    wire g_videoout_reports_activelinelsb;
    wire g_videoout_reports_dotclock;
    wire g_videoout_out_hsync;
    wire g_videoout_out_vsync;
    wire g_videoout_out_hblank;
    wire g_videoout_out_vblank;
    wire [10:0] g_videoout_out_displaywidth;
    wire [9:0] g_videoout_out_displayheight;
    wire [10:0] g_videoout_out_displaywidthreal;
    wire [9:0] g_videoout_out_displayheightreal;
    wire [9:0] g_videoout_out_displayoffsetx;
    wire [8:0] g_videoout_out_displayoffsety;
    wire g_videoout_out_ce;
    wire g_videoout_out_interlace;
    wire [7:0] g_videoout_out_r;
    wire [7:0] g_videoout_out_g;
    wire [7:0] g_videoout_out_b;
    wire g_videoout_out_ispal;
    wire [2:0] g_videoout_out_hresmode;
    reg [31:0] g_gpuread;
    wire [31:0] g_gpustat;
    reg [3:0] g_gpustat_textpagex;
    reg g_gpustat_textpagey;
    reg [1:0] g_gpustat_transparency;
    reg [1:0] g_gpustat_textpagecolors;
    reg g_gpustat_dither;
    reg g_gpustat_drawtodisplay;
    reg g_gpustat_setmask;
    reg g_gpustat_drawpixelsmask;
    reg g_gpustat_reverseflag;
    reg g_gpustat_texturedisable;
    reg g_gpustat_horres2;
    reg [1:0] g_gpustat_horres1;
    reg g_gpustat_verres;
    reg g_gpustat_palvideomode;
    reg g_gpustat_colordepth24;
    reg g_gpustat_vertinterlace;
    reg g_gpustat_displaydisable;
    reg g_gpustat_irqrequest;
    wire g_gpustat_dmadatarequest;
    reg g_gpustat_readyreccmd;
    wire g_gpustat_readysendvram;
    reg g_gpustat_readyrecdma;
    reg g_gpustat_fifoready;
    reg [1:0] g_gpustat_dmadirection;
    reg [18:0] g_vramrange;
    reg [23:0] g_hdisplayrange;
    reg [19:0] g_vdisplayrange;
    reg [13:0] g_drawmode;
    reg [19:0] g_texturewindow;
    reg [7:0] g_texturewindow_and_x;
    reg [7:0] g_texturewindow_and_y;
    reg [7:0] g_texturewindow_or_x;
    reg [7:0] g_texturewindow_or_y;
    reg [9:0] g_drawingarealeft;
    reg [9:0] g_drawingarearight;
    reg [8:0] g_drawingareatop;
    reg [8:0] g_drawingareabottom;
    reg signed [10:0] g_drawingoffsetx;
    reg signed [10:0] g_drawingoffsety;
    reg g_interlaceddrawing;
    reg g_renderactivelinelsb;
    reg g_fifoin_reset;
    reg [31:0] g_fifoin_din;
    reg g_fifoin_wr;
    wire [31:0] g_fifoin_dout;
    // Record the field at the input FIFO write, before a long preceding draw.
    wire g_gp0_active_lsb;
    // One private qualifier in the existing synchronous GP0 FIFO. Store it
    // with the CPU word, then sample it only at a command boundary.
    (* ASYNC_REG = "TRUE" *) reg [1:0] boot_sync;
    reg cpu_boot_word, boot_poly;
    reg paired_quad_valid, paired_quad_lsb;
    reg has_opaque_layer;
    wire boot_quad;
    wire fifo_boot_word;
    always @(posedge clk2x) begin
        if (reset)
            boot_sync <= 0;
        else
            boot_sync <= {boot_sync[0], cd_boot_window};
    end
    wire g_fifoin_rd;
    wire g_fifoin_empty;
    wire g_fifoin_full;
    reg [7:0] g_fifoin_count;
    reg g_fifoin_valid;
    wire [8:0] g_fifoin_pending;
    reg g_proc_idle;
    wire g_proc_done;
    wire g_proc_requestfifo;
    reg [2:0] g_fifoin_lastwrclass;
    reg [2:0] g_proc_cmdclass;
    wire g_cmdqueued_dreqhold;
    reg [25:0] g_timeout;
    wire g_pixelstall;
    wire [15:0] g_pixelcolor;
    wire [15:0] g_pixelcolor2;
    wire [19:0] g_pixeladdr;
    wire g_pixelwrite;
    reg [63:0] g_pixel64data;
    reg [63:0] g_pixel64data2;
    reg [3:0] g_pixel64wordena;
    reg [16:0] g_pixel64addr;
    reg g_pixel64filled;
    reg g_pixel64source;
    reg [3:0] g_pixel64timeout;
    wire g_div_array_0_start;
    wire g_div_array_0_done;
    wire signed [44:0] g_div_array_0_dividend;
    wire signed [24:0] g_div_array_0_divisor;
    wire signed [44:0] g_div_array_0_quotient;
    wire signed [24:0] g_div_array_0_remainder;
    wire g_div_array_1_start;
    wire g_div_array_1_done;
    wire signed [44:0] g_div_array_1_dividend;
    wire signed [24:0] g_div_array_1_divisor;
    wire signed [44:0] g_div_array_1_quotient;
    wire signed [24:0] g_div_array_1_remainder;
    wire g_div_array_2_start;
    wire g_div_array_2_done;
    wire signed [44:0] g_div_array_2_dividend;
    wire signed [24:0] g_div_array_2_divisor;
    wire signed [44:0] g_div_array_2_quotient;
    wire signed [24:0] g_div_array_2_remainder;
    wire g_div_array_3_start;
    wire g_div_array_3_done;
    wire signed [44:0] g_div_array_3_dividend;
    wire signed [24:0] g_div_array_3_divisor;
    wire signed [44:0] g_div_array_3_quotient;
    wire signed [24:0] g_div_array_3_remainder;
    wire g_div_array_4_start;
    wire g_div_array_4_done;
    wire signed [44:0] g_div_array_4_dividend;
    wire signed [24:0] g_div_array_4_divisor;
    wire signed [44:0] g_div_array_4_quotient;
    wire signed [24:0] g_div_array_4_remainder;
    wire g_div_array_5_start;
    wire g_div_array_5_done;
    wire signed [44:0] g_div_array_5_dividend;
    wire signed [24:0] g_div_array_5_divisor;
    wire signed [44:0] g_div_array_5_quotient;
    wire signed [24:0] g_div_array_5_remainder;
    wire g_vramfill_requestfifo;
    wire g_vramfill_done;
    wire [15:0] g_vramfill_pixelcolor;
    wire [19:0] g_vramfill_pixeladdr;
    wire g_vramfill_pixelwrite;
    wire g_cpu2vram_requestfifo;
    wire g_cpu2vram_done;
    wire [15:0] g_cpu2vram_pixelcolor;
    wire [19:0] g_cpu2vram_pixeladdr;
    wire g_cpu2vram_pixelwrite;
    wire g_vram2vram_requestfifo;
    wire g_vram2vram_done;
    wire [15:0] g_vram2vram_pixelcolor;
    wire [19:0] g_vram2vram_pixeladdr;
    wire g_vram2vram_pixelwrite;
    wire g_vram2vram_reqvramenable;
    wire [9:0] g_vram2vram_reqvramxpos;
    wire [8:0] g_vram2vram_reqvramypos;
    wire [10:0] g_vram2vram_reqvramsize;
    wire g_vram2vram_vramlineena;
    wire [9:0] g_vram2vram_vramlineaddr;
    wire g_vram2cpu_requestfifo;
    wire g_vram2cpu_done;
    wire g_vram2cpu_reqvramenable;
    wire [9:0] g_vram2cpu_reqvramxpos;
    wire [8:0] g_vram2cpu_reqvramypos;
    wire [10:0] g_vram2cpu_reqvramsize;
    wire g_vram2cpu_vramlineena;
    wire [9:0] g_vram2cpu_vramlineaddr;
    wire [31:0] g_vram2cpu_fifo_dout;
    wire g_vram2cpu_fifo_rd;
    wire g_vram2cpu_fifo_empty;
    wire g_vram2cpu_fifo_ready;
    wire g_line_requestfifo;
    wire g_line_done;
    wire g_line_div_0_start;
    wire g_line_div_0_done;
    wire signed [44:0] g_line_div_0_dividend;
    wire signed [24:0] g_line_div_0_divisor;
    wire signed [44:0] g_line_div_0_quotient;
    wire signed [24:0] g_line_div_0_remainder;
    wire g_line_div_1_start;
    wire g_line_div_1_done;
    wire signed [44:0] g_line_div_1_dividend;
    wire signed [24:0] g_line_div_1_divisor;
    wire signed [44:0] g_line_div_1_quotient;
    wire signed [24:0] g_line_div_1_remainder;
    wire g_line_div_2_start;
    wire g_line_div_2_done;
    wire signed [44:0] g_line_div_2_dividend;
    wire signed [24:0] g_line_div_2_divisor;
    wire signed [44:0] g_line_div_2_quotient;
    wire signed [24:0] g_line_div_2_remainder;
    wire g_line_div_3_start;
    wire g_line_div_3_done;
    wire signed [44:0] g_line_div_3_dividend;
    wire signed [24:0] g_line_div_3_divisor;
    wire signed [44:0] g_line_div_3_quotient;
    wire signed [24:0] g_line_div_3_remainder;
    wire g_line_div_4_start;
    wire g_line_div_4_done;
    wire signed [44:0] g_line_div_4_dividend;
    wire signed [24:0] g_line_div_4_divisor;
    wire signed [44:0] g_line_div_4_quotient;
    wire signed [24:0] g_line_div_4_remainder;
    wire g_line_div_5_start;
    wire g_line_div_5_done;
    wire signed [44:0] g_line_div_5_dividend;
    wire signed [24:0] g_line_div_5_divisor;
    wire signed [44:0] g_line_div_5_quotient;
    wire signed [24:0] g_line_div_5_remainder;
    wire g_line_pipeline_new;
    wire g_line_pipeline_transparent;
    wire [9:0] g_line_pipeline_x;
    wire [8:0] g_line_pipeline_y;
    wire [7:0] g_line_pipeline_cr;
    wire [7:0] g_line_pipeline_cg;
    wire [7:0] g_line_pipeline_cb;
    wire g_line_reqvramenable;
    wire [9:0] g_line_reqvramxpos;
    wire [8:0] g_line_reqvramypos;
    wire [10:0] g_line_reqvramsize;
    wire g_line_vramlineena;
    wire [9:0] g_line_vramlineaddr;
    wire g_rect_requestfifo;
    wire g_rect_done;
    wire g_rect_pipeline_new;
    wire g_rect_pipeline_texture;
    wire g_rect_pipeline_transparent;
    wire g_rect_pipeline_rawtexture;
    wire [9:0] g_rect_pipeline_x;
    wire [8:0] g_rect_pipeline_y;
    wire [7:0] g_rect_pipeline_cr;
    wire [7:0] g_rect_pipeline_cg;
    wire [7:0] g_rect_pipeline_cb;
    wire [7:0] g_rect_pipeline_u;
    wire [7:0] g_rect_pipeline_v;
    wire g_rect_reqvramenable;
    wire [9:0] g_rect_reqvramxpos;
    wire [8:0] g_rect_reqvramypos;
    wire [10:0] g_rect_reqvramsize;
    wire g_rect_vramlineena;
    wire [9:0] g_rect_vramlineaddr;
    wire g_rect_textpalnew;
    wire [9:0] g_rect_textpalx;
    wire [8:0] g_rect_textpaly;
    wire g_poly_requestfifo;
    wire g_poly_dreqhold;
    wire g_poly_done;
    wire g_poly_div_0_start;
    wire g_poly_div_0_done;
    wire signed [44:0] g_poly_div_0_dividend;
    wire signed [24:0] g_poly_div_0_divisor;
    wire signed [44:0] g_poly_div_0_quotient;
    wire signed [24:0] g_poly_div_0_remainder;
    wire g_poly_div_1_start;
    wire g_poly_div_1_done;
    wire signed [44:0] g_poly_div_1_dividend;
    wire signed [24:0] g_poly_div_1_divisor;
    wire signed [44:0] g_poly_div_1_quotient;
    wire signed [24:0] g_poly_div_1_remainder;
    wire g_poly_div_2_start;
    wire g_poly_div_2_done;
    wire signed [44:0] g_poly_div_2_dividend;
    wire signed [24:0] g_poly_div_2_divisor;
    wire signed [44:0] g_poly_div_2_quotient;
    wire signed [24:0] g_poly_div_2_remainder;
    wire g_poly_div_3_start;
    wire g_poly_div_3_done;
    wire signed [44:0] g_poly_div_3_dividend;
    wire signed [24:0] g_poly_div_3_divisor;
    wire signed [44:0] g_poly_div_3_quotient;
    wire signed [24:0] g_poly_div_3_remainder;
    wire g_poly_div_4_start;
    wire g_poly_div_4_done;
    wire signed [44:0] g_poly_div_4_dividend;
    wire signed [24:0] g_poly_div_4_divisor;
    wire signed [44:0] g_poly_div_4_quotient;
    wire signed [24:0] g_poly_div_4_remainder;
    wire g_poly_div_5_start;
    wire g_poly_div_5_done;
    wire signed [44:0] g_poly_div_5_dividend;
    wire signed [24:0] g_poly_div_5_divisor;
    wire signed [44:0] g_poly_div_5_quotient;
    wire signed [24:0] g_poly_div_5_remainder;
    wire g_poly_pipeline_new;
    wire g_poly_pipeline_texture;
    wire g_poly_pipeline_transparent;
    wire g_poly_pipeline_rawtexture;
    wire g_poly_pipeline_dithering;
    wire [9:0] g_poly_pipeline_x;
    wire [8:0] g_poly_pipeline_y;
    wire [7:0] g_poly_pipeline_cr;
    wire [7:0] g_poly_pipeline_cg;
    wire [7:0] g_poly_pipeline_cb;
    wire [7:0] g_poly_pipeline_u;
    wire [7:0] g_poly_pipeline_v;
    wire [7:0] g_poly_pipeline_u11;
    wire [7:0] g_poly_pipeline_v11;
    wire g_poly_reqvramenable;
    wire [9:0] g_poly_reqvramxpos;
    wire [8:0] g_poly_reqvramypos;
    wire [10:0] g_poly_reqvramsize;
    wire g_poly_vramlineena;
    wire [9:0] g_poly_vramlineaddr;
    wire [11:0] g_poly_drawmoderec;
    wire g_poly_drawmodenew;
    wire g_poly_textpalnew;
    wire [9:0] g_poly_textpalx;
    wire [8:0] g_poly_textpaly;
    wire [15:0] g_pipeline_pixelcolor;
    wire [15:0] g_pipeline_pixelcolor2;
    wire [19:0] g_pipeline_pixeladdr;
    wire g_pipeline_pixelwrite;
    wire g_pipeline_reqvramenable;
    wire [9:0] g_pipeline_reqvramxpos;
    wire [8:0] g_pipeline_reqvramypos;
    wire [10:0] g_pipeline_reqvramsize;
    wire g_pipeline_busy;
    wire g_pipeline_stall;
    wire g_pipeline_new;
    wire g_pipeline_texture;
    wire g_pipeline_transparent;
    wire g_pipeline_rawtexture;
    wire g_pipeline_dithering;
    wire [9:0] g_pipeline_x;
    wire [8:0] g_pipeline_y;
    wire [7:0] g_pipeline_cr;
    wire [7:0] g_pipeline_cg;
    wire [7:0] g_pipeline_cb;
    wire [7:0] g_pipeline_u;
    wire [7:0] g_pipeline_v;
    wire g_pipeline_filter;
    wire [7:0] g_pipeline_u11;
    wire [7:0] g_pipeline_v11;
    wire [7:0] g_pipeline_uacc;
    wire [7:0] g_pipeline_vacc;
    reg g_pipeline_clearcachetexture;
    reg g_pipeline_clearcachepalette;
    wire g_pipeline_textpalnew;
    wire [9:0] g_pipeline_textpalx;
    wire [8:0] g_pipeline_textpaly;
    reg g_fifoout_reset;
    reg [85:0] g_fifoout_din;
    reg g_fifoout_wr;
    reg g_fifoout_wr_1;
    wire g_fifoout_nearfull;
    wire [85:0] g_fifoout_dout;
    wire g_fifoout_rd;
    wire g_fifoout_empty;
    wire g_fifoout_idle;
    reg [63:0] g_fifoout2_din;
    wire [63:0] g_fifoout2_dout;
    reg [63:0] g_fifoout2_dout_1;
    reg [2:0] g_vramstate;
    wire g_vramidle;
    wire g_reqvramidle;
    reg g_reqvramdone;
    reg [1:0] g_vram_pausecnt;
    wire g_reqvramenable;
    wire [9:0] g_reqvramxpos;
    wire [8:0] g_reqvramypos;
    wire [10:0] g_reqvramsize;
    reg [7:0] g_reqvramremain;
    reg [7:0] g_reqvramremain2;
    wire [7:0] g_reqvramwait;
    reg [7:0] g_reqvramwrap;
    reg [7:0] g_reqvramnext;
    reg [7:0] g_reqvramaddr;
    reg [7:0] g_reqvramaddr2;
    reg g_reqvramstore;
    reg g_reqvramstore2;
    reg g_reqvramtwice;
    wire [9:0] g_vramlineaddr;
    wire [15:0] g_vramlinedata;
    wire [15:0] g_vramlinedata2;
    wire g_videoout_reqvramenable;
    wire g_videoout_reqrammirror;
    wire [9:0] g_videoout_reqvramxpos;
    wire [8:0] g_videoout_reqvramypos;
    wire [10:0] g_videoout_reqvramsize;
    reg [1:0] g_frameindex_current;
    reg [1:0] g_frameindex_last;
    reg g_irq_vblank_1;
    reg g_poly_requestfifo_1;
    reg signed [31:0] g_framewritecount;
    reg [23:0] g_framepolycount;
    reg [1:0] g_framefastcount;
    reg g_framefastmode;
    reg g_framevramtype;
    reg [8:0] g_framefirstchangedline;
    reg [8:0] g_framelastchangedline;
    reg g_frameclearrequest;
    reg [8:0] g_frameclearypos;
    reg [8:0] g_frameclearcnt;
    reg [8:0] g_frameclearposlow;
    reg [8:0] g_frameclearposhigh;
    reg [9:0] g_frameclearxpos;
    reg [7:0] g_fpscountbcd;
    reg [7:0] g_fpscountbcd_next;
    reg [25:0] g_fps_secondcounter;
    reg [18:0] g_fps_vramrange_last;
    reg [31:0] g_ss_gpu_in [0:7];
    reg [31:0] g_ss_timing_in [0:7];
    wire [31:0] g_ss_gpu_out [0:7];
    wire [31:0] g_ss_timing_out [0:7];
    wire g_videoout_ss_in_interlaceddisplayfield;
    wire [11:0] g_videoout_ss_in_nexthcount;
    wire [8:0] g_videoout_ss_in_vpos;
    wire [8:0] g_videoout_ss_in_vdisp;
    wire g_videoout_ss_in_invsync;
    wire g_videoout_ss_in_activelinelsb;
    wire g_videoout_ss_in_gpustat_interlacefield;
    wire g_videoout_ss_in_gpustat_drawingoddline;
    wire g_videoout_ss_out_interlaceddisplayfield;
    wire [11:0] g_videoout_ss_out_nexthcount;
    wire [8:0] g_videoout_ss_out_vpos;
    wire [8:0] g_videoout_ss_out_vdisp;
    wire g_videoout_ss_out_invsync;
    wire g_videoout_ss_out_activelinelsb;
    wire g_videoout_ss_out_gpustat_interlacefield;
    wire g_videoout_ss_out_gpustat_drawingoddline;
    reg [7:0] tmp1_cmdnew;
    reg [8:0] tmp1_framewriteliney;
    reg [7:0] tmp5_cmdnew;
    reg [10:0] tmp7_reqvramsizerounded;
    reg [8:0] tmp7_reqvramwordstotal;
    reg [8:0] tmp7_reqvramwordsfirst;
    function [10:0] u11;
        input [63:0] v;
        begin u11 = v[10:0]; end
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
        bus_stall = 1'b0;
        irq_GPU = 1'b0;
        vram_paused = 1'b0;
        vram_BURSTCNT = 0;
        vram_ADDR = 0;
        vram_DIN = 0;
        vram_BE = 0;
        vram_WE = 1'b0;
        vram_RD = 1'b0;
        vblank_tmr = 1'b0;
        g_softreset = 1'b0;
        g_softresetpal = 1'b0;
        g_drawer_reset = 1'b0;
        g_gpuread = 0;
        g_gpustat_horres2 = 1'b0;
        g_gpustat_horres1 = 2'b00;
        g_gpustat_verres = 1'b0;
        g_gpustat_palvideomode = 1'b0;
        g_gpustat_colordepth24 = 1'b0;
        g_gpustat_vertinterlace = 1'b0;
        g_gpustat_displaydisable = 1'b1;
        g_gpustat_fifoready = 1'b1;
        g_vramrange = 0;
        g_hdisplayrange = 24'hc60260;
        g_vdisplayrange = 20'h3fc10;
        g_drawmode = 0;
        g_texturewindow = 0;
        g_texturewindow_and_x = 0;
        g_texturewindow_and_y = 0;
        g_texturewindow_or_x = 0;
        g_texturewindow_or_y = 0;
        g_drawingarealeft = 0;
        g_drawingarearight = 0;
        g_drawingareatop = 0;
        g_drawingareabottom = 0;
        g_drawingoffsetx = 0;
        g_drawingoffsety = 0;
        g_fifoin_count = 0;
        g_fifoin_lastwrclass = 3'b000;
        g_proc_cmdclass = 3'b000;
        g_timeout = 0;
        g_pixel64data = 0;
        g_pixel64data2 = 0;
        g_pixel64wordena = 0;
        g_pixel64addr = 0;
        g_pixel64filled = 1'b0;
        g_pixel64source = 1'b0;
        g_pipeline_clearcachetexture = 1'b0;
        g_pipeline_clearcachepalette = 1'b0;
        g_vramstate = S_IDLE;
        g_reqvramaddr = 0;
        g_reqvramaddr2 = 0;
        g_reqvramstore = 1'b0;
        g_reqvramstore2 = 1'b0;
        g_reqvramtwice = 1'b0;
        g_frameindex_current = 0;
        g_frameindex_last = 0;
        g_irq_vblank_1 = 1'b0;
        g_poly_requestfifo_1 = 1'b0;
        g_framewritecount = 0;
        g_framepolycount = 0;
        g_framefastcount = 0;
        g_framefastmode = 1'b0;
        g_framevramtype = 1'b0;
        g_framefirstchangedline = 0;
        g_framelastchangedline = 0;
        g_frameclearrequest = 1'b0;
        g_frameclearypos = 0;
        g_frameclearcnt = 0;
        g_frameclearposlow = 0;
        g_frameclearposhigh = 0;
        g_frameclearxpos = 0;
        g_fpscountbcd = 0;
        g_fpscountbcd_next = 0;
        g_fps_secondcounter = 0;
        g_fps_vramrange_last = 0;
        g_ss_gpu_in[0] = 0;
        g_ss_gpu_in[1] = 0;
        g_ss_gpu_in[2] = 0;
        g_ss_gpu_in[3] = 0;
        g_ss_gpu_in[4] = 0;
        g_ss_gpu_in[5] = 0;
        g_ss_gpu_in[6] = 0;
        g_ss_gpu_in[7] = 0;
        g_ss_timing_in[0] = 0;
        g_ss_timing_in[1] = 0;
        g_ss_timing_in[2] = 0;
        g_ss_timing_in[3] = 0;
        g_ss_timing_in[4] = 0;
        g_ss_timing_in[5] = 0;
        g_ss_timing_in[6] = 0;
        g_ss_timing_in[7] = 0;
    end
    assign gpu_dmaDrawActive = ~(g_proc_idle);
    assign gpu_dmaRequest = g_gpustat_dmadatarequest;
    assign g_gpustat[3:0] = g_gpustat_textpagex;
    assign g_gpustat[4] = g_gpustat_textpagey;
    assign g_gpustat[6:5] = g_gpustat_transparency;
    assign g_gpustat[8:7] = g_gpustat_textpagecolors;
    assign g_gpustat[9] = g_gpustat_dither;
    assign g_gpustat[10] = g_gpustat_drawtodisplay;
    assign g_gpustat[11] = g_gpustat_setmask;
    assign g_gpustat[12] = g_gpustat_drawpixelsmask;
    assign g_gpustat[13] = ~(g_videoout_reports_gpustat_interlacefield);
    assign g_gpustat[14] = g_gpustat_reverseflag;
    assign g_gpustat[15] = g_gpustat_texturedisable;
    assign g_gpustat[16] = g_gpustat_horres2;
    assign g_gpustat[18:17] = g_gpustat_horres1;
    assign g_gpustat[19] = g_gpustat_verres;
    assign g_gpustat[20] = g_gpustat_palvideomode;
    assign g_gpustat[21] = g_gpustat_colordepth24;
    assign g_gpustat[22] = g_gpustat_vertinterlace;
    assign g_gpustat[23] = g_gpustat_displaydisable;
    assign g_gpustat[24] = g_gpustat_irqrequest;
    assign g_gpustat[25] = g_gpustat_dmadatarequest;
    assign g_gpustat[26] = (g_gpustat_readyreccmd & g_fifoin_empty);
    assign g_gpustat[27] = g_gpustat_readysendvram;
    assign g_gpustat[28] = g_gpustat_readyrecdma;
    assign g_gpustat[30:29] = g_gpustat_dmadirection;
    assign g_gpustat[31] = g_videoout_reports_gpustat_drawingoddline;
    // Do not use the instantaneous GPUSTAT scanline bit for drawing.
    // Keep both triangles of a quad on the same destination field.
    // A GP0 operand must never replace its opcode's field selection.
    always @(posedge clk2x) begin
        if (reset || g_softreset || g_drawer_reset)
            g_renderactivelinelsb <= g_videoout_reports_activelinelsb;
        else if (ce && g_fifoin_valid && g_proc_idle)
            g_renderactivelinelsb <= (boot_quad && has_opaque_layer) ? !g_gp0_active_lsb :
                                     (boot_quad && paired_quad_valid) ? !paired_quad_lsb :
                                     g_gp0_active_lsb;
    end
    // During two-field boot updates, clear the outgoing page of rows only.
    // The next field must retain the previous layer until its redraw. The
    // first frame (and the preceding background fades) use normal pairing.
    always @(posedge clk2x) begin
        if (reset || g_softreset || g_drawer_reset || !boot_sync[1])
            has_opaque_layer <= 1'b0;
        else if (ce && !g_proc_idle && boot_poly && g_interlaceddrawing)
            has_opaque_layer <= 1'b1;
    end
    // During disc startup the CPU submits a background quad followed by
    // opaque triangles once per two fields. Alternate single-field quads
    // so both backgrounds refresh, without doubling a full-screen draw.
    // Only the small flat triangles visit both row parities.
    assign boot_quad = fifo_boot_word && boot_sync[1] && !loading_savestate &&
                       g_fifoin_dout[31:24] == 8'h28 && g_gpustat_vertinterlace &&
                       g_gpustat_verres && !g_gpustat_drawtodisplay;
    always @(posedge clk2x) begin
        if (reset || g_softreset || g_drawer_reset || !boot_sync[1]) begin
            paired_quad_valid <= 1'b0;
            paired_quad_lsb <= 1'b0;
        end else if (ce && g_fifoin_valid && g_proc_idle && boot_quad) begin
            paired_quad_valid <= 1'b1;
            paired_quad_lsb <= paired_quad_valid ? !paired_quad_lsb : g_gp0_active_lsb;
        end
    end
    // Sample the draw qualifier once per primitive, including a queued
    // primitive whose remaining arguments arrive after a field boundary.
    always @(posedge clk2x) begin
        if (reset || g_softreset || g_drawer_reset)
            boot_poly <= 1'b0;
        else if (ce && g_fifoin_valid && g_proc_idle)
            boot_poly <= fifo_boot_word && boot_sync[1] && !loading_savestate &&
                         g_fifoin_dout[31:24] == 8'h20;
    end
    assign g_gpustat_dmadatarequest = ((g_gpustat_dmadirection == 2'b00) ? 1'b0 : ((g_gpustat_dmadirection == 2'b01) ? g_gpustat_fifoready : ((g_gpustat_dmadirection == 2'b10) ? g_gpustat_readyrecdma : ~(g_vram2cpu_fifo_empty))));
    assign irq_VBLANK = g_videoout_reports_irq_vblank;
    assign hblank_tmr = g_videoout_reports_hblank_tmr;
    assign g_ss_gpu_out[0] = g_gpuread;
    assign g_ss_gpu_out[1] = g_gpustat;
    assign g_ss_timing_out[4][19] = g_videoout_ss_out_interlaceddisplayfield;
    assign g_ss_timing_out[2][18:0] = $unsigned(g_vramrange);
    assign g_ss_timing_out[1][23:0] = $unsigned(g_hdisplayrange);
    assign g_ss_timing_out[0][19:0] = $unsigned(g_vdisplayrange);
    assign g_ss_timing_out[4][11:0] = g_videoout_ss_out_nexthcount;
    assign g_ss_timing_out[3][24:16] = g_videoout_ss_out_vpos;
    assign g_ss_timing_out[4][17] = g_videoout_ss_out_invsync;
    assign g_ss_timing_out[4][20] = g_videoout_ss_out_activelinelsb;
    assign g_ss_timing_out[4][29:21] = g_videoout_ss_out_vdisp;

    always @(posedge clk1x) begin
        g_fifoin_reset <= 1'b0;
        g_fifoout_reset <= 1'b0;
        g_drawer_reset <= 1'b0;
        vblank_tmr <= g_videoout_reports_invsync;
        if ((reset == 1'b1)) begin
            g_softreset <= ~(loading_savestate);
            g_softresetpal <= isPal;
            bus_stall <= 1'b0;
            g_fifoin_reset <= 1'b1;
            g_fifoout_reset <= 1'b1;
            g_vramrange <= $unsigned(g_ss_timing_in[2][18:0]);
            g_hdisplayrange <= $unsigned(g_ss_timing_in[1][23:0]);
            g_vdisplayrange <= $unsigned(g_ss_timing_in[0][19:0]);
            g_gpustat_reverseflag <= g_ss_gpu_in[1][14];
            g_gpustat_horres2 <= g_ss_gpu_in[1][16];
            g_gpustat_horres1 <= g_ss_gpu_in[1][18:17];
            g_gpustat_verres <= g_ss_gpu_in[1][19];
            g_gpustat_palvideomode <= g_ss_gpu_in[1][20];
            g_gpustat_colordepth24 <= g_ss_gpu_in[1][21];
            g_gpustat_vertinterlace <= g_ss_gpu_in[1][22];
            g_gpustat_displaydisable <= g_ss_gpu_in[1][23];
            g_gpustat_irqrequest <= g_ss_gpu_in[1][24];
            g_gpustat_dmadirection <= g_ss_gpu_in[1][30:29];
            g_gpuread <= g_ss_gpu_in[0];
            g_fpscountbcd_next <= 0;
            g_framefastcount <= 0;
            g_framefastmode <= 1'b0;
        end else if ((ce == 1'b1)) begin
            bus_dataRead <= 0;
            g_softreset <= 1'b0;
            if ((bus_read == 1'b1)) begin
                if ((bus_addr[3:2] == 2'b00)) begin
                    if ((g_vram2cpu_fifo_empty == 1'b0)) begin
                        bus_dataRead <= g_vram2cpu_fifo_dout;
                        g_gpuread <= g_vram2cpu_fifo_dout;
                    end else begin
                        bus_dataRead <= g_gpuread;
                    end
                    if ((g_vram2cpu_fifo_ready == 1'b0)) begin
                        bus_stall <= 1'b1;
                    end
                end else if ((bus_addr[3:2] == 2'b01)) begin
                    bus_dataRead <= g_gpustat;
                end else begin
                    bus_dataRead <= 32'hffffffff;
                end
            end
            if (((bus_stall == 1'b1) & (g_vram2cpu_fifo_ready == 1'b1))) begin
                bus_dataRead <= g_vram2cpu_fifo_dout;
                g_gpuread <= g_vram2cpu_fifo_dout;
                bus_stall <= 1'b0;
            end
            if ((bus_write == 1'b1)) begin
                if ((bus_addr == 4)) begin
                    case ($signed(u32($unsigned(bus_dataWrite[29:24]))))
                        0: begin
                            g_softreset <= 1'b1;
                            g_softresetpal <= 1'b0;
                            g_fifoin_reset <= 1'b1;
                        end
                        1: begin
                            g_fifoin_reset <= 1'b1;
                            g_drawer_reset <= 1'b1;
                        end
                        2: begin
                            g_gpustat_irqrequest <= 1'b0;
                        end
                        3: begin
                            g_gpustat_displaydisable <= bus_dataWrite[0];
                        end
                        4: begin
                            g_gpustat_dmadirection <= bus_dataWrite[1:0];
                        end
                        5: begin
                            g_vramrange <= {$unsigned(bus_dataWrite[18:1]), 1'b0};
                        end
                        6: begin
                            g_hdisplayrange <= $unsigned(bus_dataWrite[23:0]);
                        end
                        7: begin
                            g_vdisplayrange <= $unsigned(bus_dataWrite[19:0]);
                        end
                        8: begin
                            g_gpustat_horres1 <= bus_dataWrite[1:0];
                            g_gpustat_verres <= bus_dataWrite[2];
                            g_gpustat_palvideomode <= bus_dataWrite[3];
                            g_gpustat_colordepth24 <= bus_dataWrite[4];
                            g_gpustat_vertinterlace <= bus_dataWrite[5];
                            g_gpustat_horres2 <= bus_dataWrite[6];
                            g_gpustat_reverseflag <= bus_dataWrite[7];
                        end
                        9: begin
                        end
                        16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31: begin
                            case ($signed(u32($unsigned(bus_dataWrite[2:0]))))
                                2: begin
                                    g_gpuread <= {12'h000, $unsigned(g_texturewindow)};
                                end
                                3: begin
                                    g_gpuread <= {{{12'h000, 1'b0}, $unsigned(g_drawingareatop)}, $unsigned(g_drawingarealeft)};
                                end
                                4: begin
                                    g_gpuread <= {{{12'h000, 1'b0}, $unsigned(g_drawingareabottom)}, $unsigned(g_drawingarearight)};
                                end
                                5: begin
                                    g_gpuread <= {{{8'h00, 2'b00}, $unsigned(g_drawingoffsety)}, $unsigned(g_drawingoffsetx)};
                                end
                                7: begin
                                    g_gpuread <= 32'h00000002;
                                end
                                default: begin
                                end
                            endcase
                        end
                        default: begin
                        end
                    endcase
                end
            end
            if ((irq_GPU == 1'b1)) begin
                g_gpustat_irqrequest <= 1'b1;
            end
            tmp1_framewriteliney = ($unsigned(vram_ADDR[19:11]) - g_videoout_out_displayoffsety);
            if (((vram_WE == 1'b1) & (g_framevramtype == 1'b1))) begin
                if (($unsigned(vram_ADDR[19:11]) >= g_videoout_out_displayoffsety)) begin
                    if (($unsigned(vram_ADDR[19:11]) < (g_videoout_out_displayoffsety + g_videoout_out_displayheightreal))) begin
                        if ((tmp1_framewriteliney < g_framefirstchangedline)) begin
                            g_framefirstchangedline <= tmp1_framewriteliney;
                        end
                        if ((tmp1_framewriteliney > g_framelastchangedline)) begin
                            g_framelastchangedline <= tmp1_framewriteliney;
                        end
                        if (($unsigned(vram_ADDR[10:1]) >= g_videoout_out_displayoffsetx)) begin
                            if (($unsigned(vram_ADDR[10:1]) < (g_videoout_out_displayoffsetx + g_videoout_out_displaywidthreal))) begin
                                g_framewritecount <= (g_framewritecount + 1);
                            end
                        end
                    end
                end
            end
            g_poly_requestfifo_1 <= g_poly_requestfifo;
            if (((g_poly_requestfifo_1 == 1'b0) & (g_poly_requestfifo == 1'b1))) begin
                g_framepolycount <= (g_framepolycount + 1);
            end
            g_irq_vblank_1 <= g_videoout_reports_irq_vblank;
            if (((g_videoout_reports_irq_vblank == 1'b1) & (g_irq_vblank_1 == 1'b0))) begin
                g_framefastmode <= 1'b0;
                g_framewritecount <= 0;
                g_framepolycount <= 0;
                g_framefirstchangedline <= -1;
                g_framelastchangedline <= 0;
                if (((g_gpustat_vertinterlace == 1'b1) & (g_gpustat_verres == 1'b1))) begin
                    if (((((g_framewritecount > 40000) & (g_framepolycount > 31)) & (g_framefirstchangedline < 40)) & ((g_videoout_out_displayheightreal - g_framelastchangedline) < 30))) begin
                        if ((g_framefastcount < 3)) begin
                            g_framefastcount <= (g_framefastcount + 1);
                        end else begin
                            g_framefastmode <= interlaced480pHack;
                        end
                        g_frameindex_last <= g_frameindex_current;
                        if ((g_frameindex_current == 2)) begin
                            g_frameindex_current <= 0;
                        end else begin
                            g_frameindex_current <= (g_frameindex_current + 1);
                        end
                    end
                end else begin
                    g_framefastcount <= 0;
                    g_framefastmode <= 1'b0;
                end
            end
            if ((g_videoout_reports_irq_vblank == 1'b1)) begin
                g_fps_vramrange_last <= g_vramrange;
                if ((g_vramrange != g_fps_vramrange_last)) begin
                    if ((g_fpscountbcd_next[3:0] == 4'h9)) begin
                        g_fpscountbcd_next[7:4] <= (g_fpscountbcd_next[7:4] + 1);
                        g_fpscountbcd_next[3:0] <= 4'h0;
                    end else begin
                        g_fpscountbcd_next[3:0] <= (g_fpscountbcd_next[3:0] + 1);
                    end
                end
            end
            if ((g_fps_secondcounter == 33868799)) begin
                g_fps_secondcounter <= 0;
                g_fpscountbcd <= g_fpscountbcd_next;
                g_fpscountbcd_next <= 0;
            end else begin
                g_fps_secondcounter <= (g_fps_secondcounter + 1);
            end
            if ((g_softreset == 1'b1)) begin
                g_vramrange <= 0;
                g_hdisplayrange <= 24'hc60260;
                g_vdisplayrange <= 20'h3fc10;
                g_gpustat_reverseflag <= 1'b0;
                g_gpustat_horres2 <= 1'b0;
                g_gpustat_horres1 <= 2'b00;
                g_gpustat_verres <= 1'b0;
                g_gpustat_palvideomode <= g_softresetpal;
                g_gpustat_colordepth24 <= 1'b0;
                g_gpustat_vertinterlace <= 1'b0;
                g_gpustat_displaydisable <= 1'b1;
                g_gpustat_irqrequest <= 1'b0;
                g_gpustat_dmadirection <= 2'b00;
            end
        end
    end

    assign video_fbmode = g_framefastmode;
    assign video_fb24 = (g_framefastmode & g_gpustat_colordepth24);

    psx_syncfifo #(
        .size(256),
        .datawidth(34),
        .nearfulldistance(16)
    ) isyncfifo_in (
        .clk(clk2x),
        .reset(g_fifoin_reset),
        .din({cpu_boot_word,g_videoout_reports_activelinelsb,g_fifoin_din}),
        .wr(g_fifoin_wr),
        .full(g_fifoin_full),
        .nearfull(),
        .dout({fifo_boot_word,g_gp0_active_lsb,g_fifoin_dout}),
        .rd(g_fifoin_rd),
        .empty(g_fifoin_empty)
    );
    assign errorFIFO = g_fifoin_full;

    always @(posedge clk2x) begin
        if ((g_fifoin_reset == 1'b1)) begin
            g_fifoin_count <= 0;
        end else if (((g_fifoin_wr == 1'b1) & (g_fifoin_full == 1'b0))) begin
            if (((g_fifoin_rd == 1'b0) | (g_fifoin_empty == 1'b1))) begin
                g_fifoin_count <= (g_fifoin_count + 1);
            end
        end else if (((g_fifoin_rd == 1'b1) & (g_fifoin_empty == 1'b0))) begin
            g_fifoin_count <= (g_fifoin_count - 1);
        end
    end

    assign g_fifoin_pending = ((g_fifoin_valid == 1'b1) ? (u9(g_fifoin_count) + 1) : u9(g_fifoin_count));

    always @(posedge clk2x) begin
        if (((g_fifoin_wr == 1'b1) & (g_fifoin_full == 1'b0))) begin
            g_fifoin_lastwrclass <= g_fifoin_din[31:29];
        end
    end

    assign g_cmdqueued_dreqhold = (((((g_fifoin_pending == 1) & (g_proc_requestfifo == 1'b0)) & ((g_fifoin_lastwrclass == 3'b001) | (g_fifoin_lastwrclass == 3'b010))) & ((((g_proc_idle == 1'b1) | (g_proc_cmdclass == 3'b001)) | (g_proc_cmdclass == 3'b010)) | (g_proc_cmdclass == 3'b011))) ? 1'b1 : 1'b0);
    assign g_fifoin_rd = (((((((ce == 1'b1) & ((g_proc_idle == 1'b1) | (g_proc_requestfifo == 1'b1))) & (g_pipeline_busy == 1'b0)) & (g_fifoin_empty == 1'b0)) & (g_fifoin_valid == 1'b0)) & ((clk2xIndex == 1'b0) | (REPRODUCIBLEGPUTIMING == 1'b0))) ? 1'b1 : 1'b0);

    always @(posedge clk2x) begin
        if ((reset == 1'b1)) begin
        end else if ((ce == 1'b1)) begin
            g_fifoin_wr <= 1'b0;
            if ((((clk2xIndex == 1'b1) & (bus_write == 1'b1)) & (bus_addr == 0))) begin
                g_fifoin_wr <= 1'b1;
                g_fifoin_din <= bus_dataWrite;
                cpu_boot_word <= boot_sync[1];
            end
            if (((clk2xIndex == 1'b1) & (DMA_GPU_writeEna == 1'b1))) begin
                g_fifoin_wr <= 1'b1;
                g_fifoin_din <= DMA_GPU_write;
                cpu_boot_word <= 1'b0;
            end
        end
    end

    assign g_ss_gpu_out[2][19:0] = $unsigned(g_texturewindow);
    assign g_ss_gpu_out[4][9:0] = $unsigned(g_drawingarealeft);
    assign g_ss_gpu_out[5][9:0] = $unsigned(g_drawingarearight);
    assign g_ss_gpu_out[4][24:16] = $unsigned(g_drawingareatop);
    assign g_ss_gpu_out[5][24:16] = $unsigned(g_drawingareabottom);
    assign g_ss_gpu_out[6][10:0] = $unsigned(g_drawingoffsetx);
    assign g_ss_gpu_out[6][26:16] = $unsigned(g_drawingoffsety);
    assign g_ss_gpu_out[3][13:0] = $unsigned(g_drawmode);
    assign g_ss_gpu_out[3][16] = g_gpustat_drawpixelsmask;
    assign g_ss_gpu_out[3][17] = g_gpustat_texturedisable;

    always @(posedge clk2x) begin
        g_texturewindow_and_x <= ~({g_texturewindow[4:0], 3'b000});
        g_texturewindow_and_y <= ~({g_texturewindow[9:5], 3'b000});
        g_texturewindow_or_x <= {(g_texturewindow[4:0] & g_texturewindow[14:10]), 3'b000};
        g_texturewindow_or_y <= {(g_texturewindow[9:5] & g_texturewindow[19:15]), 3'b000};
        errorGPU <= 1'b0;
        if ((g_proc_idle == 1'b1)) begin
            g_timeout <= 0;
        end else if ((g_timeout < 67108863)) begin
            g_timeout <= (g_timeout + 1);
        end else begin
            errorGPU <= 1'b1;
        end
        if ((reset == 1'b1)) begin
            g_proc_idle <= 1'b1;
            g_texturewindow <= $unsigned(g_ss_gpu_in[2][19:0]);
            g_drawingarealeft <= $unsigned(g_ss_gpu_in[4][9:0]);
            g_drawingarearight <= $unsigned(g_ss_gpu_in[5][9:0]);
            g_drawingareatop <= $unsigned(g_ss_gpu_in[4][24:16]);
            g_drawingareabottom <= $unsigned(g_ss_gpu_in[5][24:16]);
            g_drawingoffsetx <= $signed(g_ss_gpu_in[6][10:0]);
            g_drawingoffsety <= $signed(g_ss_gpu_in[6][26:16]);
            g_drawmode <= $unsigned(g_ss_gpu_in[3][13:0]);
            g_gpustat_textpagex <= g_ss_gpu_in[1][3:0];
            g_gpustat_textpagey <= g_ss_gpu_in[1][4];
            g_gpustat_transparency <= g_ss_gpu_in[1][6:5];
            g_gpustat_textpagecolors <= g_ss_gpu_in[1][8:7];
            g_gpustat_dither <= g_ss_gpu_in[1][9];
            g_gpustat_drawtodisplay <= g_ss_gpu_in[1][10];
            g_gpustat_setmask <= g_ss_gpu_in[1][11];
            g_gpustat_drawpixelsmask <= g_ss_gpu_in[1][12];
            g_gpustat_texturedisable <= g_ss_gpu_in[1][15];
            g_gpustat_readyreccmd <= 1'b1;
            g_gpustat_readyrecdma <= 1'b1;
            g_gpustat_fifoready <= 1'b1;
            g_fifoin_valid <= 1'b0;
        end else if ((ce == 1'b1)) begin
            g_fifoin_valid <= (g_fifoin_rd & ~(g_fifoin_reset));
            g_pipeline_clearcachetexture <= 1'b0;
            g_pipeline_clearcachepalette <= 1'b0;
            if ((g_poly_drawmodenew == 1'b1)) begin
                g_drawmode[8:0] <= g_poly_drawmoderec[8:0];
                g_drawmode[11] <= g_poly_drawmoderec[11];
            end
            if ((clk2xIndex == 1'b0)) begin
                irq_GPU <= 1'b0;
            end
            if (((g_fifoin_valid == 1'b1) & (g_proc_idle == 1'b1))) begin
                tmp5_cmdnew = $unsigned(g_fifoin_dout[31:24]);
                if ((((tmp5_cmdnew >= 32) & (tmp5_cmdnew <= 223)) | (tmp5_cmdnew == 2))) begin
                    g_proc_idle <= 1'b0;
                    g_gpustat_readyreccmd <= 1'b0;
                    g_proc_cmdclass <= g_fifoin_dout[31:29];
                end else if ((tmp5_cmdnew == 1)) begin
                    g_pipeline_clearcachetexture <= 1'b1;
                    g_pipeline_clearcachepalette <= 1'b1;
                end else if ((tmp5_cmdnew == 31)) begin
                    if ((g_gpustat_irqrequest == 1'b0)) begin
                        irq_GPU <= 1'b1;
                    end
                end else if ((tmp5_cmdnew == 225)) begin
                    g_gpustat_textpagex <= g_fifoin_dout[3:0];
                    g_gpustat_textpagey <= g_fifoin_dout[4];
                    g_gpustat_transparency <= g_fifoin_dout[6:5];
                    g_gpustat_textpagecolors <= g_fifoin_dout[8:7];
                    g_gpustat_dither <= g_fifoin_dout[9];
                    g_gpustat_drawtodisplay <= g_fifoin_dout[10];
                    g_gpustat_texturedisable <= g_fifoin_dout[11];
                    g_drawmode <= $unsigned(g_fifoin_dout[13:0]);
                end else if ((tmp5_cmdnew == 226)) begin
                    g_texturewindow <= $unsigned(g_fifoin_dout[19:0]);
                end else if ((tmp5_cmdnew == 227)) begin
                    g_drawingarealeft <= $unsigned(g_fifoin_dout[9:0]);
                    g_drawingareatop <= $unsigned(g_fifoin_dout[18:10]);
                end else if ((tmp5_cmdnew == 228)) begin
                    g_drawingarearight <= $unsigned(g_fifoin_dout[9:0]);
                    g_drawingareabottom <= $unsigned(g_fifoin_dout[18:10]);
                end else if ((tmp5_cmdnew == 229)) begin
                    g_drawingoffsetx <= $signed(g_fifoin_dout[10:0]);
                    g_drawingoffsety <= $signed(g_fifoin_dout[21:11]);
                end else if ((tmp5_cmdnew == 230)) begin
                    g_gpustat_setmask <= g_fifoin_dout[0];
                    g_gpustat_drawpixelsmask <= g_fifoin_dout[1];
                end
            end
            if ((g_proc_idle == 1'b1)) begin
                g_interlaceddrawing <= ((g_gpustat_vertinterlace & g_gpustat_verres) & ~(g_gpustat_drawtodisplay));
            end
            g_gpustat_fifoready <= g_fifoin_empty;
            if ((((g_fifoin_valid == 1'b1) & (g_proc_idle == 1'b1)) & ((g_fifoin_dout[31:29] == 3'b001) | (g_fifoin_dout[31:29] == 3'b010)))) begin
                g_gpustat_readyrecdma <= 1'b0;
            end else if (((g_gpustat_dmadirection == 2'b10) & (g_fifoin_pending <= 1))) begin
                g_gpustat_readyrecdma <= ~(((g_poly_dreqhold | g_line_requestfifo) | g_cmdqueued_dreqhold));
            end else begin
                g_gpustat_readyrecdma <= (g_fifoin_empty & ~((g_poly_dreqhold | g_line_requestfifo)));
            end
            if ((g_proc_done == 1'b1)) begin
                g_proc_idle <= 1'b1;
                g_gpustat_readyreccmd <= 1'b1;
            end
            if ((((g_vramfill_done == 1'b1) | (g_cpu2vram_done == 1'b1)) | (g_vram2vram_done == 1'b1))) begin
                g_pipeline_clearcachetexture <= 1'b1;
            end
            if ((g_softreset == 1'b1)) begin
                g_proc_idle <= 1'b1;
                g_drawmode <= 0;
                g_gpustat_textpagex <= 4'b0000;
                g_gpustat_textpagey <= 1'b0;
                g_gpustat_transparency <= 2'b00;
                g_gpustat_textpagecolors <= 2'b00;
                g_gpustat_dither <= 1'b0;
                g_gpustat_drawtodisplay <= 1'b0;
                g_gpustat_setmask <= 1'b0;
                g_gpustat_drawpixelsmask <= 1'b0;
                g_gpustat_texturedisable <= 1'b0;
                g_gpustat_readyreccmd <= 1'b1;
                g_gpustat_readyrecdma <= 1'b1;
                g_gpustat_fifoready <= 1'b1;
                g_drawingarealeft <= 0;
                g_drawingareatop <= 0;
                g_drawingarearight <= 0;
                g_drawingareabottom <= 0;
                g_drawingoffsetx <= 0;
                g_drawingoffsety <= 0;
            end
        end
    end

    assign g_proc_done = ((((((g_vramfill_done | g_cpu2vram_done) | g_vram2vram_done) | g_vram2cpu_done) | g_line_done) | g_rect_done) | g_poly_done);
    assign g_proc_requestfifo = ((((((g_vramfill_requestfifo | g_cpu2vram_requestfifo) | g_vram2vram_requestfifo) | g_vram2cpu_requestfifo) | g_line_requestfifo) | g_rect_requestfifo) | g_poly_requestfifo);
    assign g_pixelstall = g_fifoout_nearfull;

    psx_gpu_fillvram igpu_fillvram (
        .clk2x(clk2x),
        .clk2xindex(clk2xIndex),
        .ce(ce),
        .reset((g_softreset | SS_reset)),
        .reproduciblegputiming(REPRODUCIBLEGPUTIMING),
        .interlaceddrawing((g_interlaceddrawing & ~(interlaced480pHack))),
        .activelinelsb(g_renderactivelinelsb),
        .proc_idle(g_proc_idle),
        .fifo_valid(g_fifoin_valid),
        .fifo_data(g_fifoin_dout),
        .requestfifo(g_vramfill_requestfifo),
        .done(g_vramfill_done),
        .pixelstall(g_pixelstall),
        .pixelcolor(g_vramfill_pixelcolor),
        .pixeladdr(g_vramfill_pixeladdr),
        .pixelwrite(g_vramfill_pixelwrite)
    );

    psx_gpu_cpu2vram igpu_cpu2vram (
        .clk2x(clk2x),
        .clk2xindex(clk2xIndex),
        .ce(ce),
        .reset((g_softreset | SS_reset)),
        .drawer_reset(g_drawer_reset),
        .drawpixelsmask(g_gpustat_drawpixelsmask),
        .setmask(g_gpustat_setmask),
        .errormask(errorMASK),
        .proc_idle(g_proc_idle),
        .fifo_valid(g_fifoin_valid),
        .fifo_data(g_fifoin_dout),
        .requestfifo(g_cpu2vram_requestfifo),
        .done(g_cpu2vram_done),
        .pixelstall(g_pixelstall),
        .pixelcolor(g_cpu2vram_pixelcolor),
        .pixeladdr(g_cpu2vram_pixeladdr),
        .pixelwrite(g_cpu2vram_pixelwrite)
    );

    psx_gpu_vram2vram igpu_vram2vram (
        .clk2x(clk2x),
        .clk2xindex(clk2xIndex),
        .ce(ce),
        .reset((g_softreset | SS_reset)),
        .drawpixelsmask(g_gpustat_drawpixelsmask),
        .setmask(g_gpustat_setmask),
        .reproduciblegputiming(REPRODUCIBLEGPUTIMING),
        .proc_idle(g_proc_idle),
        .fifo_valid(g_fifoin_valid),
        .fifo_data(g_fifoin_dout),
        .requestfifo(g_vram2vram_requestfifo),
        .done(g_vram2vram_done),
        .pipeline_busy(g_pipeline_busy),
        .fifoout_idle(g_fifoout_idle),
        .requestvramenable(g_vram2vram_reqvramenable),
        .requestvramxpos(g_vram2vram_reqvramxpos),
        .requestvramypos(g_vram2vram_reqvramypos),
        .requestvramsize(g_vram2vram_reqvramsize),
        .requestvramidle(g_reqvramidle),
        .requestvramdone(g_reqvramdone),
        .vramlineena(g_vram2vram_vramlineena),
        .vramlineaddr(g_vram2vram_vramlineaddr),
        .vramlinedata(g_vramlinedata),
        .pixelempty(g_fifoout_empty),
        .pixelstall(g_pixelstall),
        .pixelcolor(g_vram2vram_pixelcolor),
        .pixeladdr(g_vram2vram_pixeladdr),
        .pixelwrite(g_vram2vram_pixelwrite)
    );
    assign g_vram2cpu_fifo_rd = ((((g_vram2cpu_fifo_empty == 1'b0) & (clk2xIndex == 1'b0)) & (DMA_GPU_readEna == 1'b1)) ? 1'b1 : (((((g_vram2cpu_fifo_empty == 1'b0) & (clk2xIndex == 1'b0)) & (bus_read == 1'b1)) & (bus_addr[3:2] == 2'b00)) ? 1'b1 : ((((g_vram2cpu_fifo_empty == 1'b0) & (clk2xIndex == 1'b0)) & (bus_stall == 1'b1)) ? 1'b1 : 1'b0)));
    assign DMA_GPU_read = ((g_vram2cpu_fifo_empty == 1'b0) ? g_vram2cpu_fifo_dout : -1);
    assign g_gpustat_readysendvram = ~(g_vram2cpu_fifo_empty);

    psx_gpu_vram2cpu igpu_vram2cpu (
        .clk2x(clk2x),
        .ce(ce),
        .reset((g_softreset | SS_reset)),
        .drawer_reset(g_drawer_reset),
        .reproduciblegputiming(REPRODUCIBLEGPUTIMING),
        .proc_idle(g_proc_idle),
        .fifo_valid(g_fifoin_valid),
        .fifo_data(g_fifoin_dout),
        .requestfifo(g_vram2cpu_requestfifo),
        .done(g_vram2cpu_done),
        .pipeline_busy(g_pipeline_busy),
        .fifoout_idle(g_fifoout_idle),
        .requestvramenable(g_vram2cpu_reqvramenable),
        .requestvramxpos(g_vram2cpu_reqvramxpos),
        .requestvramypos(g_vram2cpu_reqvramypos),
        .requestvramsize(g_vram2cpu_reqvramsize),
        .requestvramidle(g_reqvramidle),
        .requestvramdone(g_reqvramdone),
        .vramlineena(g_vram2cpu_vramlineena),
        .vramlineaddr(g_vram2cpu_vramlineaddr),
        .vramlinedata(g_vramlinedata),
        .fifo_dout(g_vram2cpu_fifo_dout),
        .fifo_rd(g_vram2cpu_fifo_rd),
        .fifo_empty(g_vram2cpu_fifo_empty),
        .fifo_ready(g_vram2cpu_fifo_ready)
    );

    psx_gpu_line igpu_line (
        .clk2x(clk2x),
        .clk2xindex(clk2xIndex),
        .ce(ce),
        .reset((g_softreset | SS_reset)),
        .drawer_reset(g_drawer_reset),
        .reproduciblegputiming(REPRODUCIBLEGPUTIMING),
        .error(errorLINE),
        .drawpixelsmask(g_gpustat_drawpixelsmask),
        .interlaceddrawing((g_interlaceddrawing & ~(interlaced480pHack))),
        .activelinelsb(g_renderactivelinelsb),
        .drawingoffsetx(g_drawingoffsetx),
        .drawingoffsety(g_drawingoffsety),
        .drawingarealeft(g_drawingarealeft),
        .drawingarearight(g_drawingarearight),
        .drawingareatop(g_drawingareatop),
        .drawingareabottom(g_drawingareabottom),
        .div1_start(g_line_div_0_start),
        .div1_done(g_line_div_0_done),
        .div1_dividend(g_line_div_0_dividend),
        .div1_divisor(g_line_div_0_divisor),
        .div1_quotient(g_line_div_0_quotient),
        .div1_remainder(g_line_div_0_remainder),
        .div2_start(g_line_div_1_start),
        .div2_done(g_line_div_1_done),
        .div2_dividend(g_line_div_1_dividend),
        .div2_divisor(g_line_div_1_divisor),
        .div2_quotient(g_line_div_1_quotient),
        .div2_remainder(g_line_div_1_remainder),
        .div3_start(g_line_div_2_start),
        .div3_done(g_line_div_2_done),
        .div3_dividend(g_line_div_2_dividend),
        .div3_divisor(g_line_div_2_divisor),
        .div3_quotient(g_line_div_2_quotient),
        .div3_remainder(g_line_div_2_remainder),
        .div4_start(g_line_div_3_start),
        .div4_done(g_line_div_3_done),
        .div4_dividend(g_line_div_3_dividend),
        .div4_divisor(g_line_div_3_divisor),
        .div4_quotient(g_line_div_3_quotient),
        .div4_remainder(g_line_div_3_remainder),
        .div5_start(g_line_div_4_start),
        .div5_done(g_line_div_4_done),
        .div5_dividend(g_line_div_4_dividend),
        .div5_divisor(g_line_div_4_divisor),
        .div5_quotient(g_line_div_4_quotient),
        .div5_remainder(g_line_div_4_remainder),
        .div6_start(g_line_div_5_start),
        .div6_done(g_line_div_5_done),
        .div6_dividend(g_line_div_5_dividend),
        .div6_divisor(g_line_div_5_divisor),
        .div6_quotient(g_line_div_5_quotient),
        .div6_remainder(g_line_div_5_remainder),
        .fifoout_idle(g_fifoout_idle),
        .pipeline_busy(g_pipeline_busy),
        .pipeline_stall(g_pipeline_stall),
        .pipeline_new(g_line_pipeline_new),
        .pipeline_transparent(g_line_pipeline_transparent),
        .pipeline_x(g_line_pipeline_x),
        .pipeline_y(g_line_pipeline_y),
        .pipeline_cr(g_line_pipeline_cr),
        .pipeline_cg(g_line_pipeline_cg),
        .pipeline_cb(g_line_pipeline_cb),
        .proc_idle(g_proc_idle),
        .fifo_valid(g_fifoin_valid),
        .fifo_data(g_fifoin_dout),
        .requestfifo(g_line_requestfifo),
        .done(g_line_done),
        .requestvramenable(g_line_reqvramenable),
        .requestvramxpos(g_line_reqvramxpos),
        .requestvramypos(g_line_reqvramypos),
        .requestvramsize(g_line_reqvramsize),
        .requestvramidle(g_reqvramidle),
        .requestvramdone(g_reqvramdone),
        .vramlineena(g_line_vramlineena),
        .vramlineaddr(g_line_vramlineaddr)
    );

    psx_gpu_rect igpu_rect (
        .clk2x(clk2x),
        .clk2xindex(clk2xIndex),
        .ce(ce),
        .reset((g_softreset | SS_reset)),
        .reproduciblegputiming(REPRODUCIBLEGPUTIMING),
        .error(errorRECT),
        .drawpixelsmask(g_gpustat_drawpixelsmask),
        .interlaceddrawing((g_interlaceddrawing & ~(interlaced480pHack))),
        .activelinelsb(g_renderactivelinelsb),
        .drawingoffsetx(g_drawingoffsetx),
        .drawingoffsety(g_drawingoffsety),
        .drawingarealeft(g_drawingarealeft),
        .drawingarearight(g_drawingarearight),
        .drawingareatop(g_drawingareatop),
        .drawingareabottom(g_drawingareabottom),
        .fifoout_idle(g_fifoout_idle),
        .pipeline_busy(g_pipeline_busy),
        .pipeline_stall(g_pipeline_stall),
        .pipeline_new(g_rect_pipeline_new),
        .pipeline_texture(g_rect_pipeline_texture),
        .pipeline_transparent(g_rect_pipeline_transparent),
        .pipeline_rawtexture(g_rect_pipeline_rawtexture),
        .pipeline_x(g_rect_pipeline_x),
        .pipeline_y(g_rect_pipeline_y),
        .pipeline_cr(g_rect_pipeline_cr),
        .pipeline_cg(g_rect_pipeline_cg),
        .pipeline_cb(g_rect_pipeline_cb),
        .pipeline_u(g_rect_pipeline_u),
        .pipeline_v(g_rect_pipeline_v),
        .proc_idle(g_proc_idle),
        .fifo_valid(g_fifoin_valid),
        .fifo_data(g_fifoin_dout),
        .requestfifo(g_rect_requestfifo),
        .done(g_rect_done),
        .requestvramenable(g_rect_reqvramenable),
        .requestvramxpos(g_rect_reqvramxpos),
        .requestvramypos(g_rect_reqvramypos),
        .requestvramsize(g_rect_reqvramsize),
        .requestvramidle(g_reqvramidle),
        .requestvramdone(g_reqvramdone),
        .textpalnew(g_rect_textpalnew),
        .textpalx(g_rect_textpalx),
        .textpaly(g_rect_textpaly),
        .vramlineena(g_rect_vramlineena),
        .vramlineaddr(g_rect_vramlineaddr)
    );

    psx_gpu_poly igpu_poly (
        .clk2x(clk2x),
        .clk2xindex(clk2xIndex),
        .ce(ce),
        .reset((g_softreset | SS_reset)),
        .reproduciblegputiming(REPRODUCIBLEGPUTIMING),
        .texturefilter(textureFilter),
        .texturefilterstrength(textureFilterStrength),
        .texturefilter2doff(textureFilter2DOff),
        .error(errorPOLY),
        .drawpixelsmask(g_gpustat_drawpixelsmask),
        .interlaceddrawing(g_interlaceddrawing && !interlaced480pHack && !boot_poly),
        .activelinelsb(g_renderactivelinelsb),
        .drawingoffsetx(g_drawingoffsetx),
        .drawingoffsety(g_drawingoffsety),
        .drawingarealeft(g_drawingarealeft),
        .drawingarearight(g_drawingarearight),
        .drawingareatop(g_drawingareatop),
        .drawingareabottom(g_drawingareabottom),
        .drawmoderec(g_poly_drawmoderec),
        .drawmodenew(g_poly_drawmodenew),
        .drawmode_dithering(g_drawmode[9]),
        .div1_start(g_poly_div_0_start),
        .div1_done(g_poly_div_0_done),
        .div1_dividend(g_poly_div_0_dividend),
        .div1_divisor(g_poly_div_0_divisor),
        .div1_quotient(g_poly_div_0_quotient),
        .div1_remainder(g_poly_div_0_remainder),
        .div2_start(g_poly_div_1_start),
        .div2_done(g_poly_div_1_done),
        .div2_dividend(g_poly_div_1_dividend),
        .div2_divisor(g_poly_div_1_divisor),
        .div2_quotient(g_poly_div_1_quotient),
        .div2_remainder(g_poly_div_1_remainder),
        .div3_start(g_poly_div_2_start),
        .div3_done(g_poly_div_2_done),
        .div3_dividend(g_poly_div_2_dividend),
        .div3_divisor(g_poly_div_2_divisor),
        .div3_quotient(g_poly_div_2_quotient),
        .div3_remainder(g_poly_div_2_remainder),
        .div4_start(g_poly_div_3_start),
        .div4_done(g_poly_div_3_done),
        .div4_dividend(g_poly_div_3_dividend),
        .div4_divisor(g_poly_div_3_divisor),
        .div4_quotient(g_poly_div_3_quotient),
        .div4_remainder(g_poly_div_3_remainder),
        .div5_start(g_poly_div_4_start),
        .div5_done(g_poly_div_4_done),
        .div5_dividend(g_poly_div_4_dividend),
        .div5_divisor(g_poly_div_4_divisor),
        .div5_quotient(g_poly_div_4_quotient),
        .div5_remainder(g_poly_div_4_remainder),
        .div6_start(g_poly_div_5_start),
        .div6_done(g_poly_div_5_done),
        .div6_dividend(g_poly_div_5_dividend),
        .div6_divisor(g_poly_div_5_divisor),
        .div6_quotient(g_poly_div_5_quotient),
        .div6_remainder(g_poly_div_5_remainder),
        .fifoout_idle(g_fifoout_idle),
        .pipeline_busy(g_pipeline_busy),
        .pipeline_stall(g_pipeline_stall),
        .pipeline_new(g_poly_pipeline_new),
        .pipeline_texture(g_poly_pipeline_texture),
        .pipeline_transparent(g_poly_pipeline_transparent),
        .pipeline_rawtexture(g_poly_pipeline_rawtexture),
        .pipeline_dithering(g_poly_pipeline_dithering),
        .pipeline_x(g_poly_pipeline_x),
        .pipeline_y(g_poly_pipeline_y),
        .pipeline_cr(g_poly_pipeline_cr),
        .pipeline_cg(g_poly_pipeline_cg),
        .pipeline_cb(g_poly_pipeline_cb),
        .pipeline_u(g_poly_pipeline_u),
        .pipeline_v(g_poly_pipeline_v),
        .pipeline_filter(g_pipeline_filter),
        .pipeline_u11(g_poly_pipeline_u11),
        .pipeline_v11(g_poly_pipeline_v11),
        .pipeline_uacc(g_pipeline_uacc),
        .pipeline_vacc(g_pipeline_vacc),
        .proc_idle(g_proc_idle),
        .fifo_valid(g_fifoin_valid),
        .fifo_data(g_fifoin_dout),
        .requestfifo(g_poly_requestfifo),
        .dreqhold(g_poly_dreqhold),
        .done(g_poly_done),
        .requestvramenable(g_poly_reqvramenable),
        .requestvramxpos(g_poly_reqvramxpos),
        .requestvramypos(g_poly_reqvramypos),
        .requestvramsize(g_poly_reqvramsize),
        .requestvramidle(g_reqvramidle),
        .requestvramdone(g_reqvramdone),
        .textpalnew(g_poly_textpalnew),
        .textpalx(g_poly_textpalx),
        .textpaly(g_poly_textpaly),
        .vramlineena(g_poly_vramlineena),
        .vramlineaddr(g_poly_vramlineaddr)
    );
    assign g_pipeline_new = ((g_line_pipeline_new | g_rect_pipeline_new) | g_poly_pipeline_new);
    assign g_pipeline_texture = ((1'b0 | g_rect_pipeline_texture) | g_poly_pipeline_texture);
    assign g_pipeline_transparent = ((g_line_pipeline_transparent | g_rect_pipeline_transparent) | g_poly_pipeline_transparent);
    assign g_pipeline_rawtexture = ((1'b0 | g_rect_pipeline_rawtexture) | g_poly_pipeline_rawtexture);
    assign g_pipeline_dithering = ((((g_line_pipeline_new | 1'b0) | g_poly_pipeline_dithering) & g_drawmode[9]) & ~(ditherOff));
    assign g_pipeline_x = ((g_line_pipeline_x | g_rect_pipeline_x) | g_poly_pipeline_x);
    assign g_pipeline_y = ((g_line_pipeline_y | g_rect_pipeline_y) | g_poly_pipeline_y);
    assign g_pipeline_cr = ((g_line_pipeline_cr | g_rect_pipeline_cr) | g_poly_pipeline_cr);
    assign g_pipeline_cg = ((g_line_pipeline_cg | g_rect_pipeline_cg) | g_poly_pipeline_cg);
    assign g_pipeline_cb = ((g_line_pipeline_cb | g_rect_pipeline_cb) | g_poly_pipeline_cb);
    assign g_pipeline_u = (((g_rect_pipeline_u | g_poly_pipeline_u) & g_texturewindow_and_x) | g_texturewindow_or_x);
    assign g_pipeline_v = (((g_rect_pipeline_v | g_poly_pipeline_v) & g_texturewindow_and_y) | g_texturewindow_or_y);
    assign g_pipeline_u11 = ((g_poly_pipeline_u11 & g_texturewindow_and_x) | g_texturewindow_or_x);
    assign g_pipeline_v11 = ((g_poly_pipeline_v11 & g_texturewindow_and_y) | g_texturewindow_or_y);
    assign g_pipeline_textpalnew = (g_rect_textpalnew | g_poly_textpalnew);
    assign g_pipeline_textpalx = (g_rect_textpalx | g_poly_textpalx);
    assign g_pipeline_textpaly = (g_rect_textpaly | g_poly_textpaly);

    psx_gpu_pixelpipeline igpu_pixelpipeline (
        .clk2x(clk2x),
        .clk2xindex(clk2xIndex),
        .ce(ce),
        .reset((g_softreset | SS_reset)),
        .notexture(noTexture),
        .render24(render24),
        .drawslow(drawSlow),
        .oldgpu(oldGPU),
        .drawmode_in(g_drawmode),
        .drawpixelsmask_in(g_gpustat_drawpixelsmask),
        .setmask_in(g_gpustat_setmask),
        .clearcachetexture(g_pipeline_clearcachetexture),
        .clearcachepalette(g_pipeline_clearcachepalette),
        .fifoout_idle(g_fifoout_idle),
        .pipeline_busy(g_pipeline_busy),
        .pipeline_stall(g_pipeline_stall),
        .pipeline_new(g_pipeline_new),
        .pipeline_texture(g_pipeline_texture),
        .pipeline_transparent(g_pipeline_transparent),
        .pipeline_rawtexture(g_pipeline_rawtexture),
        .pipeline_dithering(g_pipeline_dithering),
        .pipeline_x(g_pipeline_x),
        .pipeline_y(g_pipeline_y),
        .pipeline_cr(g_pipeline_cr),
        .pipeline_cg(g_pipeline_cg),
        .pipeline_cb(g_pipeline_cb),
        .pipeline_u(g_pipeline_u),
        .pipeline_v(g_pipeline_v),
        .pipeline_filter(g_pipeline_filter),
        .pipeline_u11(g_pipeline_u11),
        .pipeline_v11(g_pipeline_v11),
        .pipeline_uacc(g_pipeline_uacc),
        .pipeline_vacc(g_pipeline_vacc),
        .requestvramenable(g_pipeline_reqvramenable),
        .requestvramxpos(g_pipeline_reqvramxpos),
        .requestvramypos(g_pipeline_reqvramypos),
        .requestvramsize(g_pipeline_reqvramsize),
        .requestvramidle(g_reqvramidle),
        .requestvramdone(g_reqvramdone),
        .vram_dout(vram_DOUT),
        .vram_dout_ready(vram_DOUT_READY),
        .vramlinedata(g_vramlinedata),
        .vramlinedata2(g_vramlinedata2),
        .textpalinnew(g_pipeline_textpalnew),
        .textpalinx(g_pipeline_textpalx),
        .textpaliny(g_pipeline_textpaly),
        .pixelstall(g_pixelstall),
        .pixelcolor(g_pipeline_pixelcolor),
        .pixelcolor2(g_pipeline_pixelcolor2),
        .pixeladdr(g_pipeline_pixeladdr),
        .pixelwrite(g_pipeline_pixelwrite)
    );
    assign g_div_array_0_start = (g_line_div_0_start | g_poly_div_0_start);
    assign g_div_array_0_dividend = (g_line_div_0_dividend | g_poly_div_0_dividend);
    assign g_div_array_0_divisor = (g_line_div_0_divisor | g_poly_div_0_divisor);
    assign g_line_div_0_done = g_div_array_0_done;
    assign g_line_div_0_quotient = g_div_array_0_quotient;
    assign g_line_div_0_remainder = g_div_array_0_remainder;
    assign g_poly_div_0_done = g_div_array_0_done;
    assign g_poly_div_0_quotient = g_div_array_0_quotient;
    assign g_poly_div_0_remainder = g_div_array_0_remainder;

    psx_divider idivider0 (
        .clk(clk2x),
        .start(g_div_array_0_start),
        .done(g_div_array_0_done),
        .dividend(g_div_array_0_dividend),
        .divisor(g_div_array_0_divisor),
        .quotient(g_div_array_0_quotient),
        .remainder(g_div_array_0_remainder)
    );
    assign g_div_array_1_start = (g_line_div_1_start | g_poly_div_1_start);
    assign g_div_array_1_dividend = (g_line_div_1_dividend | g_poly_div_1_dividend);
    assign g_div_array_1_divisor = (g_line_div_1_divisor | g_poly_div_1_divisor);
    assign g_line_div_1_done = g_div_array_1_done;
    assign g_line_div_1_quotient = g_div_array_1_quotient;
    assign g_line_div_1_remainder = g_div_array_1_remainder;
    assign g_poly_div_1_done = g_div_array_1_done;
    assign g_poly_div_1_quotient = g_div_array_1_quotient;
    assign g_poly_div_1_remainder = g_div_array_1_remainder;

    psx_divider idivider1 (
        .clk(clk2x),
        .start(g_div_array_1_start),
        .done(g_div_array_1_done),
        .dividend(g_div_array_1_dividend),
        .divisor(g_div_array_1_divisor),
        .quotient(g_div_array_1_quotient),
        .remainder(g_div_array_1_remainder)
    );
    assign g_div_array_2_start = (g_line_div_2_start | g_poly_div_2_start);
    assign g_div_array_2_dividend = (g_line_div_2_dividend | g_poly_div_2_dividend);
    assign g_div_array_2_divisor = (g_line_div_2_divisor | g_poly_div_2_divisor);
    assign g_line_div_2_done = g_div_array_2_done;
    assign g_line_div_2_quotient = g_div_array_2_quotient;
    assign g_line_div_2_remainder = g_div_array_2_remainder;
    assign g_poly_div_2_done = g_div_array_2_done;
    assign g_poly_div_2_quotient = g_div_array_2_quotient;
    assign g_poly_div_2_remainder = g_div_array_2_remainder;

    psx_divider idivider2 (
        .clk(clk2x),
        .start(g_div_array_2_start),
        .done(g_div_array_2_done),
        .dividend(g_div_array_2_dividend),
        .divisor(g_div_array_2_divisor),
        .quotient(g_div_array_2_quotient),
        .remainder(g_div_array_2_remainder)
    );
    assign g_div_array_3_start = (g_line_div_3_start | g_poly_div_3_start);
    assign g_div_array_3_dividend = (g_line_div_3_dividend | g_poly_div_3_dividend);
    assign g_div_array_3_divisor = (g_line_div_3_divisor | g_poly_div_3_divisor);
    assign g_line_div_3_done = g_div_array_3_done;
    assign g_line_div_3_quotient = g_div_array_3_quotient;
    assign g_line_div_3_remainder = g_div_array_3_remainder;
    assign g_poly_div_3_done = g_div_array_3_done;
    assign g_poly_div_3_quotient = g_div_array_3_quotient;
    assign g_poly_div_3_remainder = g_div_array_3_remainder;

    psx_divider idivider3 (
        .clk(clk2x),
        .start(g_div_array_3_start),
        .done(g_div_array_3_done),
        .dividend(g_div_array_3_dividend),
        .divisor(g_div_array_3_divisor),
        .quotient(g_div_array_3_quotient),
        .remainder(g_div_array_3_remainder)
    );
    assign g_div_array_4_start = (g_line_div_4_start | g_poly_div_4_start);
    assign g_div_array_4_dividend = (g_line_div_4_dividend | g_poly_div_4_dividend);
    assign g_div_array_4_divisor = (g_line_div_4_divisor | g_poly_div_4_divisor);
    assign g_line_div_4_done = g_div_array_4_done;
    assign g_line_div_4_quotient = g_div_array_4_quotient;
    assign g_line_div_4_remainder = g_div_array_4_remainder;
    assign g_poly_div_4_done = g_div_array_4_done;
    assign g_poly_div_4_quotient = g_div_array_4_quotient;
    assign g_poly_div_4_remainder = g_div_array_4_remainder;

    psx_divider idivider4 (
        .clk(clk2x),
        .start(g_div_array_4_start),
        .done(g_div_array_4_done),
        .dividend(g_div_array_4_dividend),
        .divisor(g_div_array_4_divisor),
        .quotient(g_div_array_4_quotient),
        .remainder(g_div_array_4_remainder)
    );
    assign g_div_array_5_start = (g_line_div_5_start | g_poly_div_5_start);
    assign g_div_array_5_dividend = (g_line_div_5_dividend | g_poly_div_5_dividend);
    assign g_div_array_5_divisor = (g_line_div_5_divisor | g_poly_div_5_divisor);
    assign g_line_div_5_done = g_div_array_5_done;
    assign g_line_div_5_quotient = g_div_array_5_quotient;
    assign g_line_div_5_remainder = g_div_array_5_remainder;
    assign g_poly_div_5_done = g_div_array_5_done;
    assign g_poly_div_5_quotient = g_div_array_5_quotient;
    assign g_poly_div_5_remainder = g_div_array_5_remainder;

    psx_divider idivider5 (
        .clk(clk2x),
        .start(g_div_array_5_start),
        .done(g_div_array_5_done),
        .dividend(g_div_array_5_dividend),
        .divisor(g_div_array_5_divisor),
        .quotient(g_div_array_5_quotient),
        .remainder(g_div_array_5_remainder)
    );
    assign g_pixelcolor = ((g_cpu2vram_pixelcolor | g_vram2vram_pixelcolor) | g_pipeline_pixelcolor);
    assign g_pixelcolor2 = g_pipeline_pixelcolor2;
    assign g_pixeladdr = ((g_cpu2vram_pixeladdr | g_vram2vram_pixeladdr) | g_pipeline_pixeladdr);
    assign g_pixelwrite = ((g_cpu2vram_pixelwrite | g_vram2vram_pixelwrite) | g_pipeline_pixelwrite);

    psx_syncfifofallthrough #(
        .size(256),
        .datawidth((((64 + 17) + 4) + 1)),
        .nearfulldistance(250)
    ) isyncfifo_out (
        .clk(clk2x),
        .reset(g_fifoout_reset),
        .din(g_fifoout_din),
        .wr(g_fifoout_wr),
        .full(),
        .nearfull(g_fifoout_nearfull),
        .dout(g_fifoout_dout),
        .rd(g_fifoout_rd),
        .empty(g_fifoout_empty)
    );

    psx_syncfifofallthrough #(
        .size(256),
        .datawidth(64),
        .nearfulldistance(250)
    ) isyncfifo_out2 (
        .clk(clk2x),
        .reset(g_fifoout_reset),
        .din(g_fifoout2_din),
        .wr(g_fifoout_wr),
        .full(),
        .nearfull(),
        .dout(g_fifoout2_dout),
        .rd(g_fifoout_rd),
        .empty()
    );

    always @(posedge clk2x) begin
        g_fifoout_wr_1 <= g_fifoout_wr;
        g_fifoout_wr <= 1'b0;
        g_fifoout_din <= {{{g_pixel64source, g_pixel64wordena}, g_pixel64addr}, g_pixel64data};
        g_fifoout2_din <= g_pixel64data2;
        if ((reset == 1'b1)) begin
            g_pixel64filled <= 1'b0;
        end else if ((ce == 1'b1)) begin
            if ((g_vramfill_pixelwrite == 1'b1)) begin
                g_fifoout_wr <= 1'b1;
                g_fifoout_din <= {{{{{{1'b1, 4'b1111}, $unsigned(g_vramfill_pixeladdr[19:3])}, g_vramfill_pixelcolor}, g_vramfill_pixelcolor}, g_vramfill_pixelcolor}, g_vramfill_pixelcolor};
                g_pixel64filled <= 1'b0;
                g_fifoout2_din <= 64'h0000000000000000;
            end else if ((g_pixelwrite == 1'b1)) begin
                g_pixel64timeout <= 15;
                if (((g_pixel64filled == 1'b0) | (g_pixeladdr[19:3] != $unsigned(g_pixel64addr)))) begin
                    g_fifoout_wr <= g_pixel64filled;
                    g_pixel64addr <= $unsigned(g_pixeladdr[19:3]);
                    case (g_pixeladdr[2:1])
                        2'b00: begin
                            g_pixel64data[15:0] <= g_pixelcolor;
                            g_pixel64data2[15:0] <= g_pixelcolor2;
                            g_pixel64wordena <= 4'b0001;
                        end
                        2'b01: begin
                            g_pixel64data[31:16] <= g_pixelcolor;
                            g_pixel64data2[31:16] <= g_pixelcolor2;
                            g_pixel64wordena <= 4'b0010;
                        end
                        2'b10: begin
                            g_pixel64data[47:32] <= g_pixelcolor;
                            g_pixel64data2[47:32] <= g_pixelcolor2;
                            g_pixel64wordena <= 4'b0100;
                        end
                        2'b11: begin
                            g_pixel64data[63:48] <= g_pixelcolor;
                            g_pixel64data2[63:48] <= g_pixelcolor2;
                            g_pixel64wordena <= 4'b1000;
                        end
                        default: begin
                        end
                    endcase
                    g_pixel64filled <= 1'b1;
                end else begin
                    case (g_pixeladdr[2:1])
                        2'b00: begin
                            g_pixel64data[15:0] <= g_pixelcolor;
                            g_pixel64data2[15:0] <= g_pixelcolor2;
                            g_pixel64wordena[0] <= 1'b1;
                        end
                        2'b01: begin
                            g_pixel64data[31:16] <= g_pixelcolor;
                            g_pixel64data2[31:16] <= g_pixelcolor2;
                            g_pixel64wordena[1] <= 1'b1;
                        end
                        2'b10: begin
                            g_pixel64data[47:32] <= g_pixelcolor;
                            g_pixel64data2[47:32] <= g_pixelcolor2;
                            g_pixel64wordena[2] <= 1'b1;
                        end
                        2'b11: begin
                            g_pixel64data[63:48] <= g_pixelcolor;
                            g_pixel64data2[63:48] <= g_pixelcolor2;
                            g_pixel64wordena[3] <= 1'b1;
                        end
                        default: begin
                        end
                    endcase
                end
                g_pixel64source <= g_pipeline_pixelwrite;
            end else if ((g_pixel64timeout > 0)) begin
                g_pixel64timeout <= (g_pixel64timeout - 1);
                if (((g_pixel64timeout == 1) | (g_pipeline_busy == 1'b0))) begin
                    g_pixel64filled <= 1'b0;
                    g_fifoout_wr <= 1'b1;
                    g_pixel64timeout <= 0;
                end
            end
        end
    end

    assign g_fifoout_rd = (((((((ce == 1'b1) & (g_vramstate == S_IDLE)) & ((vram_WE == 1'b0) | (vram_BUSY == 1'b0))) & (g_fifoout_empty == 1'b0)) & (g_reqvramenable == 1'b0)) & (vram_pause == 1'b0)) ? 1'b1 : 1'b0);
    assign g_fifoout_idle = (((((g_fifoout_empty == 1'b1) & (g_fifoout_wr == 1'b0)) & (g_fifoout_wr_1 == 1'b0)) & (g_pixel64filled == 1'b0)) ? 1'b1 : 1'b0);
    assign g_vramidle = (((g_vramstate == S_IDLE) & ((vram_WE == 1'b0) | (vram_BUSY == 1'b0))) ? 1'b1 : 1'b0);
    assign g_reqvramidle = ((g_vramidle & ~(g_videoout_reqvramenable)) & ~(vram_pause));
    assign g_reqvramenable = ((((((g_vram2vram_reqvramenable | g_vram2cpu_reqvramenable) | g_line_reqvramenable) | g_rect_reqvramenable) | g_poly_reqvramenable) | g_pipeline_reqvramenable) | g_videoout_reqvramenable);
    assign g_reqvramxpos = ((((((g_vram2vram_reqvramxpos | g_vram2cpu_reqvramxpos) | g_line_reqvramxpos) | g_rect_reqvramxpos) | g_poly_reqvramxpos) | g_pipeline_reqvramxpos) | g_videoout_reqvramxpos);
    assign g_reqvramypos = ((((((g_vram2vram_reqvramypos | g_vram2cpu_reqvramypos) | g_line_reqvramypos) | g_rect_reqvramypos) | g_poly_reqvramypos) | g_pipeline_reqvramypos) | g_videoout_reqvramypos);
    assign g_reqvramsize = ((((((g_vram2vram_reqvramsize | g_vram2cpu_reqvramsize) | g_line_reqvramsize) | g_rect_reqvramsize) | g_poly_reqvramsize) | g_pipeline_reqvramsize) | g_videoout_reqvramsize);
    assign g_vramlineaddr = (g_vram2vram_vramlineena ? g_vram2vram_vramlineaddr : (g_vram2cpu_vramlineena ? g_vram2cpu_vramlineaddr : (g_line_vramlineena ? g_line_vramlineaddr : (g_rect_vramlineena ? g_rect_vramlineaddr : (g_poly_vramlineena ? g_poly_vramlineaddr : 0)))));
    assign video_frameindex = ((interlaced480pHack == 1'b1) ? {2'b01, $unsigned(g_frameindex_last)} : 4'h0);

    always @(posedge clk2x) begin
        if ((vram_BUSY == 1'b0)) begin
            vram_WE <= 1'b0;
            vram_RD <= 1'b0;
        end
        vram_paused <= 1'b0;
        if ((((g_vramidle == 1'b1) & (vram_pause == 1'b1)) & (vram_WE == 1'b0))) begin
            if ((g_vram_pausecnt == 3)) begin
                vram_paused <= 1'b1;
            end else begin
                g_vram_pausecnt <= (g_vram_pausecnt + 1);
            end
        end else begin
            g_vram_pausecnt <= 0;
        end
        if (((g_videoout_reports_irq_vblank == 1'b1) & (g_irq_vblank_1 == 1'b0))) begin
            if (((g_framefastcount > 0) & (interlaced480pHack == 1'b1))) begin
                g_frameclearrequest <= 1'b1;
                g_frameclearypos <= g_videoout_out_displayoffsety;
                g_frameclearcnt <= 0;
                g_frameclearposlow <= g_framefirstchangedline;
                g_frameclearposhigh <= g_framelastchangedline;
            end
        end
        if ((reset == 1'b1)) begin
            g_vramstate <= S_IDLE;
            g_reqvramdone <= 1'b0;
        end else begin
            g_reqvramdone <= 1'b0;
            case (g_vramstate)
                S_IDLE: begin
                    if (((((ce == 1'b1) | ((g_videoout_reqvramenable == 1'b1) & (savestate_busy == 1'b0))) & ((vram_WE == 1'b0) | (vram_BUSY == 1'b0))) & (vram_pause == 1'b0))) begin
                        if ((g_reqvramenable == 1'b1)) begin
                            g_reqvramstore <= (~(g_pipeline_reqvramenable) & ~(g_videoout_reqvramenable));
                            tmp7_reqvramsizerounded = g_reqvramsize;
                            if ((g_reqvramsize[1:0] != 2'b00)) begin
                                tmp7_reqvramsizerounded[10:2] = (tmp7_reqvramsizerounded[10:2] + 1);
                            end
                            if (((g_reqvramxpos[1:0] != 2'b00) & (($signed(u32(g_reqvramxpos[1:0])) + $signed(u32(g_reqvramsize))) > 4))) begin
                                tmp7_reqvramsizerounded[10:2] = (tmp7_reqvramsizerounded[10:2] + 1);
                            end
                            if ((tmp7_reqvramsizerounded > 1024)) begin
                                tmp7_reqvramsizerounded = u11(1024);
                            end
                            g_vramstate <= S_READVRAM;
                            vram_ADDR <= {{{8'h00, $unsigned(g_reqvramypos)}, $unsigned(g_reqvramxpos[9:2])}, 3'b000};
                            if (((g_videoout_reqvramenable == 1'b1) & (g_videoout_reqrammirror == 1'b1))) begin
                                vram_ADDR[27:20] <= 8'h04;
                            end
                            g_reqvramtwice <= 1'b0;
                            g_reqvramstore2 <= 1'b0;
                            if (((render24 == 1'b1) & (((g_line_reqvramenable == 1'b1) | (g_rect_reqvramenable == 1'b1)) | (g_poly_reqvramenable == 1'b1)))) begin
                                g_vramstate <= S_READSECOND;
                                g_reqvramstore2 <= 1'b1;
                                g_reqvramtwice <= 1'b1;
                                vram_ADDR[27:20] <= 8'h04;
                            end
                            vram_RD <= 1'b1;
                            g_reqvramaddr <= g_reqvramxpos[9:2];
                            g_reqvramaddr2 <= g_reqvramxpos[9:2];
                            if ((tmp7_reqvramsizerounded > 512)) begin
                                vram_BURSTCNT <= 8'h80;
                                g_reqvramremain <= (8'h80 - 1);
                                g_reqvramremain2 <= (8'h80 - 1);
                                g_reqvramnext <= u8(((tmp7_reqvramsizerounded - 512) / 4));
                            end else begin
                                vram_BURSTCNT <= $unsigned(tmp7_reqvramsizerounded[9:2]);
                                g_reqvramremain <= (tmp7_reqvramsizerounded[9:2] - 1);
                                g_reqvramremain2 <= (tmp7_reqvramsizerounded[9:2] - 1);
                                g_reqvramnext <= 0;
                            end
                            g_reqvramwrap <= 0;
                            if (((g_vram2vram_reqvramenable == 1'b1) | (g_vram2cpu_reqvramenable == 1'b1))) begin
                                if (((g_reqvramxpos + tmp7_reqvramsizerounded) > 1024)) begin
                                    g_reqvramwrap <= u8((((g_reqvramxpos + tmp7_reqvramsizerounded) - 1024) / 4));
                                end
                            end
                            if (((g_vram2vram_reqvramenable == 1'b0) & (g_vram2cpu_reqvramenable == 1'b0))) begin
                                tmp7_reqvramwordstotal = tmp7_reqvramsizerounded[10:2];
                                tmp7_reqvramwordsfirst = (u9(256) - u9(g_reqvramxpos[9:2]));
                                if ((tmp7_reqvramwordstotal > tmp7_reqvramwordsfirst)) begin
                                    g_reqvramwrap <= u8((tmp7_reqvramwordstotal - tmp7_reqvramwordsfirst));
                                    if ((tmp7_reqvramwordsfirst > 128)) begin
                                        vram_BURSTCNT <= 8'h80;
                                        g_reqvramremain <= (8'h80 - 1);
                                        g_reqvramremain2 <= (8'h80 - 1);
                                        g_reqvramnext <= u8((tmp7_reqvramwordsfirst - 128));
                                    end else begin
                                        vram_BURSTCNT <= $unsigned(tmp7_reqvramwordsfirst[7:0]);
                                        g_reqvramremain <= (tmp7_reqvramwordsfirst[7:0] - 1);
                                        g_reqvramremain2 <= (tmp7_reqvramwordsfirst[7:0] - 1);
                                        g_reqvramnext <= 0;
                                    end
                                end
                            end
                        end else if ((g_fifoout_empty == 1'b0)) begin
                            if (((render24 == 1'b1) | (interlaced480pHack == 1'b1))) begin
                                g_vramstate <= S_WRITESECOND;
                            end
                            vram_WE <= 1'b1;
                            vram_ADDR <= {{8'h00, g_fifoout_dout[80:64]}, 3'b000};
                            vram_BE <= {{{{{{{g_fifoout_dout[84], g_fifoout_dout[84]}, g_fifoout_dout[83]}, g_fifoout_dout[83]}, g_fifoout_dout[82]}, g_fifoout_dout[82]}, g_fifoout_dout[81]}, g_fifoout_dout[81]};
                            vram_DIN <= g_fifoout_dout[63:0];
                            vram_BURSTCNT <= 8'h01;
                            g_framevramtype <= g_fifoout_dout[85];
                            g_fifoout2_dout_1 <= g_fifoout2_dout;
                            if (((((g_interlaceddrawing == 1'b1) & (interlaced480pHack == 1'b1)) & (g_videoout_reports_activelinelsb == g_fifoout_dout[72])) & (g_fifoout_dout[85] == 1'b1))) begin
                                vram_WE <= 1'b0;
                            end
                        end else if (((g_frameclearrequest == 1'b1) & (SS_Idle == 1'b1))) begin
                            g_vramstate <= S_CLEARLINESTART;
                        end
                    end
                end
                S_WRITESECOND: begin
                    if ((vram_BUSY == 1'b0)) begin
                        g_vramstate <= S_IDLE;
                        vram_WE <= 1'b1;
                        if ((render24 == 1'b1)) begin
                            vram_ADDR[27:20] <= 8'h04;
                            vram_DIN <= g_fifoout2_dout_1;
                        end else if ((interlaced480pHack == 1'b1)) begin
                            vram_ADDR[27:20] <= {6'b000001, $unsigned(g_frameindex_current)};
                        end
                    end
                end
                S_READSECOND: begin
                    if ((vram_DOUT_READY == 1'b1)) begin
                        g_reqvramaddr2 <= (g_reqvramaddr2 + 1);
                        if ((g_reqvramremain2 > 0)) begin
                            g_reqvramremain2 <= (g_reqvramremain2 - 1);
                        end else begin
                            g_vramstate <= S_READVRAM;
                            g_reqvramstore2 <= 1'b0;
                            vram_RD <= 1'b1;
                            vram_ADDR[27:20] <= 8'h00;
                        end
                    end
                end
                S_READVRAM: begin
                    if ((vram_DOUT_READY == 1'b1)) begin
                        g_reqvramaddr <= (g_reqvramaddr + 1);
                        if ((g_reqvramremain > 0)) begin
                            g_reqvramremain <= (g_reqvramremain - 1);
                        end else begin
                            if ((g_reqvramtwice == 1'b1)) begin
                                g_vramstate <= S_READSECOND;
                                g_reqvramstore2 <= 1'b1;
                                vram_ADDR[27:20] <= 8'h04;
                            end
                            if ((g_reqvramnext > 0)) begin
                                vram_ADDR[10] <= 1'b1;
                                vram_RD <= 1'b1;
                                vram_BURSTCNT <= $unsigned(g_reqvramnext);
                                g_reqvramnext <= 0;
                                g_reqvramremain <= (g_reqvramnext - 1);
                                g_reqvramremain2 <= (g_reqvramnext - 1);
                            end else if ((g_reqvramwrap > 0)) begin
                                vram_ADDR[10:0] <= 0;
                                vram_RD <= 1'b1;
                                vram_BURSTCNT <= $unsigned(g_reqvramwrap);
                                g_reqvramwrap <= 0;
                                g_reqvramaddr <= 0;
                                g_reqvramremain <= (g_reqvramwrap - 1);
                                g_reqvramremain2 <= (g_reqvramwrap - 1);
                                if ((g_reqvramwrap > 128)) begin
                                    vram_BURSTCNT <= 8'h80;
                                    g_reqvramremain <= (8'h80 - 1);
                                    g_reqvramremain2 <= (8'h80 - 1);
                                    g_reqvramnext <= (g_reqvramwrap - 128);
                                end
                            end else begin
                                g_vramstate <= S_IDLE;
                                g_reqvramdone <= 1'b1;
                            end
                        end
                    end
                end
                S_CLEARLINESTART: begin
                    g_vramstate <= S_IDLE;
                    g_frameclearcnt <= (g_frameclearcnt + 1);
                    g_frameclearxpos <= {g_videoout_out_displayoffsetx[9:2], 2'b00};
                    if ((g_frameclearcnt == g_videoout_out_displayheightreal)) begin
                        g_frameclearrequest <= 1'b0;
                    end else if (((g_frameclearcnt < g_frameclearposlow) | (g_frameclearcnt > g_frameclearposhigh))) begin
                        g_vramstate <= S_CLEARLINE;
                    end else begin
                        g_frameclearypos <= (g_frameclearypos + 1);
                    end
                end
                S_CLEARLINE: begin
                    if ((g_frameclearxpos > (g_videoout_out_displaywidthreal + 3))) begin
                        g_vramstate <= S_IDLE;
                        g_frameclearypos <= (g_frameclearypos + 1);
                    end else if ((vram_BUSY == 1'b0)) begin
                        vram_WE <= 1'b1;
                        vram_ADDR <= {{{{6'b000001, $unsigned(g_frameindex_current)}, $unsigned(g_frameclearypos)}, $unsigned(g_frameclearxpos[9:2])}, 3'b000};
                        vram_BE <= 8'hff;
                        vram_DIN <= 0;
                        vram_BURSTCNT <= 8'h01;
                        g_frameclearxpos <= (g_frameclearxpos + 4);
                    end
                end
            endcase
        end
    end


    psx_dpram_dif #(
        .addr_width_a(8),
        .data_width_a(64),
        .addr_width_b(10),
        .data_width_b(16)
    ) ilineram (
        .clock_a(clk2x),
        .address_a($unsigned(g_reqvramaddr)),
        .data_a(vram_DOUT),
        .wren_a(((vram_DOUT_READY & g_reqvramstore) & ~(g_reqvramstore2))),
        .clock_b(clk2x),
        .address_b($unsigned(g_vramlineaddr)),
        .data_b(16'h0000),
        .wren_b(1'b0),
        .q_b(g_vramlinedata),
        .cs_a(1'b1),
        .cs_b(1'b1),
        .clken_a(1'b1),
        .clken_b(1'b1)
    );

    psx_dpram_dif #(
        .addr_width_a(8),
        .data_width_a(64),
        .addr_width_b(10),
        .data_width_b(16)
    ) ilineram2 (
        .clock_a(clk2x),
        .address_a($unsigned(g_reqvramaddr2)),
        .data_a(vram_DOUT),
        .wren_a((vram_DOUT_READY & g_reqvramstore2)),
        .clock_b(clk2x),
        .address_b($unsigned(g_vramlineaddr)),
        .data_b(16'h0000),
        .wren_b(1'b0),
        .q_b(g_vramlinedata2),
        .cs_a(1'b1),
        .cs_b(1'b1),
        .clken_a(1'b1),
        .clken_b(1'b1)
    );
    assign g_videoout_settings_gpustat_verres = g_gpustat_verres;
    assign g_videoout_settings_gpustat_palvideomode = g_gpustat_palvideomode;
    assign g_videoout_settings_gpustat_vertinterlace = g_gpustat_vertinterlace;
    assign g_videoout_settings_gpustat_horres2 = g_gpustat_horres2;
    assign g_videoout_settings_gpustat_horres1 = g_gpustat_horres1;
    assign g_videoout_settings_gpustat_colordepth24 = g_gpustat_colordepth24;
    assign g_videoout_settings_gpustat_displaydisable = g_gpustat_displaydisable;
    assign g_videoout_settings_vramrange = g_vramrange;
    assign g_videoout_settings_hdisplayrange = g_hdisplayrange;
    assign g_videoout_settings_vdisplayrange = g_vdisplayrange;
    assign g_videoout_settings_pal60 = pal60;
    assign g_videoout_settings_syncinterlace = syncInterlace;
    assign g_videoout_settings_rotate180 = rotate180;
    assign g_videoout_settings_fixedvblank = fixedVBlank;
    assign g_videoout_settings_vcrop = vCrop;
    assign g_videoout_settings_hcrop = hCrop;
    assign g_videoout_settings_dither24 = dither24;
    assign g_videoout_settings_render24 = render24;
    assign g_videoout_ss_in_interlaceddisplayfield = g_ss_timing_in[4][19];
    assign g_videoout_ss_in_nexthcount = g_ss_timing_in[4][11:0];
    assign g_videoout_ss_in_vpos = g_ss_timing_in[3][24:16];
    assign g_videoout_ss_in_vdisp = g_ss_timing_in[4][29:21];
    assign g_videoout_ss_in_invsync = g_ss_timing_in[4][17];
    assign g_videoout_ss_in_activelinelsb = g_ss_timing_in[4][20];
    assign g_videoout_ss_in_gpustat_interlacefield = g_ss_gpu_in[1][13];
    assign g_videoout_ss_in_gpustat_drawingoddline = g_ss_gpu_in[1][31];

    psx_gpu_videoout igpu_videoout (
        .clk1x(clk1x),
        .clk2x(clk2x),
        .clkvid(clkvid),
        .ce(ce),
        .reset(reset),
        .softreset(g_softreset),
        .allowunpause(allowunpause),
        .savestate_pause(savestate_busy),
        .system_paused(system_paused),
        .videoout_settings_gpustat_verres(g_videoout_settings_gpustat_verres),
        .videoout_settings_gpustat_palvideomode(g_videoout_settings_gpustat_palvideomode),
        .videoout_settings_gpustat_vertinterlace(g_videoout_settings_gpustat_vertinterlace),
        .videoout_settings_gpustat_horres2(g_videoout_settings_gpustat_horres2),
        .videoout_settings_gpustat_horres1(g_videoout_settings_gpustat_horres1),
        .videoout_settings_gpustat_colordepth24(g_videoout_settings_gpustat_colordepth24),
        .videoout_settings_gpustat_displaydisable(g_videoout_settings_gpustat_displaydisable),
        .videoout_settings_vramrange(g_videoout_settings_vramrange),
        .videoout_settings_hdisplayrange(g_videoout_settings_hdisplayrange),
        .videoout_settings_vdisplayrange(g_videoout_settings_vdisplayrange),
        .videoout_settings_pal60(g_videoout_settings_pal60),
        .videoout_settings_syncinterlace(g_videoout_settings_syncinterlace),
        .videoout_settings_rotate180(g_videoout_settings_rotate180),
        .videoout_settings_fixedvblank(g_videoout_settings_fixedvblank),
        .videoout_settings_vcrop(g_videoout_settings_vcrop),
        .videoout_settings_hcrop(g_videoout_settings_hcrop),
        .videoout_settings_dither24(g_videoout_settings_dither24),
        .videoout_settings_render24(g_videoout_settings_render24),
        .videoout_reports_vsync(g_videoout_reports_vsync),
        .videoout_reports_irq_vblank(g_videoout_reports_irq_vblank),
        .videoout_reports_hblank_tmr(g_videoout_reports_hblank_tmr),
        .videoout_reports_gpustat_interlacefield(g_videoout_reports_gpustat_interlacefield),
        .videoout_reports_gpustat_drawingoddline(g_videoout_reports_gpustat_drawingoddline),
        .videoout_reports_invsync(g_videoout_reports_invsync),
        .videoout_reports_interlaceddisplayfield(g_videoout_reports_interlaceddisplayfield),
        .videoout_reports_activelinelsb(g_videoout_reports_activelinelsb),
        .videoout_reports_dotclock(g_videoout_reports_dotclock),
        .videoout_on(videoout_on),
        .syncvideoout(syncVideoOut),
        .debugmodeon(debugmodeOn),
        .fpscounton(fpscountOn),
        .fpscountbcd(g_fpscountbcd),
        .gun1crosshairon(Gun1CrosshairOn),
        .gun1x(Gun1X),
        .gun1y_scanlines(Gun1Y_scanlines),
        .gun1offscreen(Gun1offscreen),
        .gun1irq10(Gun1IRQ10),
        .gun2crosshairon(Gun2CrosshairOn),
        .gun2x(Gun2X),
        .gun2y_scanlines(Gun2Y_scanlines),
        .gun2offscreen(Gun2offscreen),
        .gun2irq10(Gun2IRQ10),
        .cdslow(cdSlow),
        .erroron(errorOn),
        .errorena(errorEna),
        .errorcode(errorCode),
        .lbaon(LBAOn),
        .lbadisplay(LBAdisplay),
        .requestvramenable(g_videoout_reqvramenable),
        .requestvrammirror(g_videoout_reqrammirror),
        .requestvramxpos(g_videoout_reqvramxpos),
        .requestvramypos(g_videoout_reqvramypos),
        .requestvramsize(g_videoout_reqvramsize),
        .requestvramidle((g_vramidle & ~(vram_pause))),
        .requestvramdone(g_reqvramdone),
        .vram_dout(vram_DOUT),
        .vram_dout_ready(vram_DOUT_READY),
        .videoout_out_hsync(g_videoout_out_hsync),
        .videoout_out_vsync(g_videoout_out_vsync),
        .videoout_out_hblank(g_videoout_out_hblank),
        .videoout_out_vblank(g_videoout_out_vblank),
        .videoout_out_displaywidth(g_videoout_out_displaywidth),
        .videoout_out_displayheight(g_videoout_out_displayheight),
        .videoout_out_displaywidthreal(g_videoout_out_displaywidthreal),
        .videoout_out_displayheightreal(g_videoout_out_displayheightreal),
        .videoout_out_displayoffsetx(g_videoout_out_displayoffsetx),
        .videoout_out_displayoffsety(g_videoout_out_displayoffsety),
        .videoout_out_ce(g_videoout_out_ce),
        .videoout_out_interlace(g_videoout_out_interlace),
        .videoout_out_r(g_videoout_out_r),
        .videoout_out_g(g_videoout_out_g),
        .videoout_out_b(g_videoout_out_b),
        .videoout_out_ispal(g_videoout_out_ispal),
        .videoout_out_hresmode(g_videoout_out_hresmode),
        .videoout_ss_in_interlaceddisplayfield(g_videoout_ss_in_interlaceddisplayfield),
        .videoout_ss_in_nexthcount(g_videoout_ss_in_nexthcount),
        .videoout_ss_in_vpos(g_videoout_ss_in_vpos),
        .videoout_ss_in_vdisp(g_videoout_ss_in_vdisp),
        .videoout_ss_in_invsync(g_videoout_ss_in_invsync),
        .videoout_ss_in_activelinelsb(g_videoout_ss_in_activelinelsb),
        .videoout_ss_in_gpustat_interlacefield(g_videoout_ss_in_gpustat_interlacefield),
        .videoout_ss_in_gpustat_drawingoddline(g_videoout_ss_in_gpustat_drawingoddline),
        .videoout_ss_out_interlaceddisplayfield(g_videoout_ss_out_interlaceddisplayfield),
        .videoout_ss_out_nexthcount(g_videoout_ss_out_nexthcount),
        .videoout_ss_out_vpos(g_videoout_ss_out_vpos),
        .videoout_ss_out_vdisp(g_videoout_ss_out_vdisp),
        .videoout_ss_out_invsync(g_videoout_ss_out_invsync),
        .videoout_ss_out_activelinelsb(g_videoout_ss_out_activelinelsb),
        .videoout_ss_out_gpustat_interlacefield(g_videoout_ss_out_gpustat_interlacefield),
        .videoout_ss_out_gpustat_drawingoddline(g_videoout_ss_out_gpustat_drawingoddline)
    );
    assign video_hsync = g_videoout_out_hsync;
    assign video_vsync = g_videoout_out_vsync;
    assign video_hblank = g_videoout_out_hblank;
    assign video_vblank = g_videoout_out_vblank;
    assign video_DisplayOffsetX = g_videoout_out_displayoffsetx;
    assign video_DisplayOffsetY = g_videoout_out_displayoffsety;
    // Bit 10 carries the high-resolution field marker to the stream adapter.
    assign video_DisplayWidth = {g_videoout_out_displayheight[8], g_videoout_out_displaywidthreal[9:0]};
    assign video_DisplayHeight = g_videoout_out_displayheightreal;
    assign video_ce = g_videoout_out_ce;
    assign video_interlace = g_videoout_out_interlace;
    assign video_r = g_videoout_out_r;
    assign video_g = g_videoout_out_g;
    assign video_b = g_videoout_out_b;
    assign video_isPal = g_videoout_out_ispal;
    assign video_hResMode = g_videoout_out_hresmode;
    assign dotclock = g_videoout_reports_dotclock;

    always @(posedge clk1x) begin
        if ((SS_reset == 1'b1)) begin
            g_ss_gpu_in[0] <= 0;
            g_ss_timing_in[0] <= 0;
            g_ss_gpu_in[1] <= 0;
            g_ss_timing_in[1] <= 0;
            g_ss_gpu_in[2] <= 0;
            g_ss_timing_in[2] <= 0;
            g_ss_gpu_in[3] <= 0;
            g_ss_timing_in[3] <= 0;
            g_ss_gpu_in[4] <= 0;
            g_ss_timing_in[4] <= 0;
            g_ss_gpu_in[5] <= 0;
            g_ss_timing_in[5] <= 0;
            g_ss_gpu_in[6] <= 0;
            g_ss_timing_in[6] <= 0;
            g_ss_gpu_in[7] <= 0;
            g_ss_timing_in[7] <= 0;
            g_ss_timing_in[0] <= 32'h0003fc10;
            g_ss_timing_in[1] <= 32'h00c60260;
        end else begin
            if ((SS_wren_GPU == 1'b1)) begin
                g_ss_gpu_in[$signed(u32(SS_Adr))] <= SS_DataWrite;
            end
            if ((SS_wren_Timing == 1'b1)) begin
                g_ss_timing_in[$signed(u32(SS_Adr))] <= SS_DataWrite;
            end
        end
        SS_Idle <= 1'b0;
        if ((((((((g_proc_idle == 1'b1) & (g_fifoin_empty == 1'b1)) & (g_fifoout_empty == 1'b1)) & (g_vramstate == S_IDLE)) & (g_pipeline_busy == 1'b0)) & (g_fifoout_wr == 1'b0)) & (g_pixelwrite == 1'b0))) begin
            SS_Idle <= 1'b1;
        end
        if ((SS_rden_GPU == 1'b1)) begin
            SS_DataRead_GPU <= g_ss_gpu_out[$signed(u32(SS_Adr))];
        end
        if ((SS_rden_Timing == 1'b1)) begin
            SS_DataRead_Timing <= g_ss_timing_out[$signed(u32(SS_Adr))];
        end
    end

    assign g_ss_gpu_out[2][31:20] = 12'b0;
    assign g_ss_gpu_out[3][31:18] = 14'b0;
    assign g_ss_gpu_out[3][15:14] = 2'b0;
    assign g_ss_gpu_out[4][31:25] = 7'b0;
    assign g_ss_gpu_out[4][15:10] = 6'b0;
    assign g_ss_gpu_out[5][31:25] = 7'b0;
    assign g_ss_gpu_out[5][15:10] = 6'b0;
    assign g_ss_gpu_out[6][31:27] = 5'b0;
    assign g_ss_gpu_out[6][15:11] = 5'b0;
    assign g_ss_gpu_out[7][31:0] = 32'b0;
    assign g_ss_timing_out[0][31:20] = 12'b0;
    assign g_ss_timing_out[1][31:24] = 8'b0;
    assign g_ss_timing_out[2][31:19] = 13'b0;
    assign g_ss_timing_out[3][31:25] = 7'b0;
    assign g_ss_timing_out[3][15:0] = 16'b0;
    assign g_ss_timing_out[4][31:30] = 2'b0;
    assign g_ss_timing_out[4][18:18] = 1'b0;
    assign g_ss_timing_out[4][16:12] = 5'b0;
    assign g_ss_timing_out[5][31:0] = 32'b0;
    assign g_ss_timing_out[6][31:0] = 32'b0;
    assign g_ss_timing_out[7][31:0] = 32'b0;
endmodule
`default_nettype wire
