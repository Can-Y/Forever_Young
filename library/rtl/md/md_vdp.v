// Derived from _md_v8_rc2/md. See origin.csv and licenses/ for notices.
module md17_vdp_core
  (input  RST_N,
   input  CLK,
   input  SEL,
   input  [4:0] A,
   input  RNW,
   input  [15:0] DI,
   output [15:0] DO,
   output DTACK_N,
   output vram_req,
   input  vram_ack,
   output vram_we,
   output [14:0] vram_a,
   output [15:0] vram_d,
   input  [15:0] vram_q,
   output vram_u_n,
   output vram_l_n,
   output vram32_req,
   input  vram32_ack,
   output [14:0] vram32_a,
   input  [31:0] vram32_q,
   output EXINT,
   input  HL,
   output HINT,
   output VINT_TG68,
   output VINT_T80,
   input  INTACK,
   output BR_N,
   input  BG_N,
   output BGACK_N,
   output [22:0] VBUS_ADDR,
   input  [15:0] VBUS_DATA,
   output VBUS_SEL,
   input  VBUS_DTACK_N,
   input  PAL,
   output CE_PIX,
   output FIELD_OUT,
   output INTERLACE,
   output [1:0] RESOLUTION,
   output HBL,
   output VBL,
   output [3:0] R,
   output [3:0] G,
   output [3:0] B,
   output HS,
   output VS,
   input  SVP_QUIRK,
   input  VRAM_SPEED,
   input  VSCROLL_BUG,
   input  BORDER_EN,
   input  CRAM_DOTS,
   input  OBJ_LIMIT_HIGH_EN,
   output TRANSP_DETECT,
   input  BGA_EN,
   input  BGB_EN,
   input  SPR_EN);
  wire [15:0] vram_a_reg;
  wire [14:0] vram32_a_reg;
  wire [14:0] vram32_a_next;
  wire vram32_req_reg;
  wire [5:0] cram_addr_a;
  wire [5:0] cram_addr_b;
  wire [8:0] cram_d_a;
  wire cram_we_a;
  wire cram_we_b;
  wire [8:0] cram_q_a;
  wire [8:0] cram_q_b;
  wire [8:0] cram_data;
  wire [4:0] vsram0_addr_a;
  wire [4:0] vsram0_addr_b;
  wire [10:0] vsram0_d_a;
  wire vsram0_we_a;
  wire vsram0_we_b;
  wire [10:0] vsram0_q_a;
  wire [10:0] vsram0_q_b;
  wire [4:0] vsram1_addr_a;
  wire [4:0] vsram1_addr_b;
  wire [10:0] vsram1_d_a;
  wire vsram1_we_a;
  wire vsram1_we_b;
  wire [10:0] vsram1_q_a;
  wire [10:0] vsram1_q_b;
  wire ff_dtack_n;
  wire [15:0] ff_do;
  wire [255:0] \reg ;
  wire pending;
  wire [5:0] code;
  wire [67:0] fifo_addr;
  wire [63:0] fifo_data;
  wire [15:0] fifo_code;
  wire [7:0] fifo_delay;
  wire [1:0] fifo_wr_pos;
  wire [1:0] fifo_rd_pos;
  wire [2:0] fifo_queue;
  wire fifo_empty;
  wire fifo_full;
  wire refresh_slot;
  wire refresh_flag;
  wire refresh_en;
  wire fifo_en;
  wire fifo_partial;
  wire slot_en;
  wire in_dma;
  wire in_hbl;
  wire m_hbl;
  wire in_vbl;
  wire vbl_area;
  wire sovr;
  wire sovr_set;
  wire sovr_clr;
  wire scol;
  wire scol_set;
  wire scol_clr;
  wire exint_pending;
  wire exint_pending_set;
  wire exint_ff;
  wire [7:0] hint_count;
  wire hint_en;
  wire hint_pending;
  wire hint_pending_set;
  wire hint_ff;
  wire vint_tg68_pending;
  wire vint_tg68_pending_set;
  wire vint_tg68_ff;
  wire vint_t80_set;
  wire vint_t80_clr;
  wire vint_t80_ff;
  wire [11:0] vint_t80_wait;
  wire intack_d;
  wire rs0;
  wire h40;
  wire v30;
  wire shi;
  wire [7:0] addr_step;
  wire [1:0] hscr;
  wire [1:0] hsize;
  wire [1:0] vsize;
  wire vscr;
  wire [4:0] wvp;
  wire wdown;
  wire [4:0] whp;
  wire [4:0] whp_latch;
  wire wrigt;
  wire wrigt_latch;
  wire [5:0] bgcol;
  wire [7:0] hit;
  wire ie2;
  wire ie1;
  wire ie0;
  wire old_hl;
  wire m3;
  wire de;
  wire m5;
  wire m128;
  wire dma;
  wire [1:0] lsm;
  wire odd;
  wire [15:0] hv;
  wire [15:0] status;
  wire [15:0] dbg;
  wire [5:0] hscb;
  wire [2:0] ntbb;
  wire [4:0] ntwb;
  wire [2:0] ntab;
  wire [7:0] satb;
  wire [3:0] dtc;
  wire [4:0] dmac;
  wire dt_vram_sel;
  wire dt_vram_sel_d;
  wire [15:0] dt_vram_addr;
  wire [15:0] dt_vram_di;
  wire [15:0] dt_vram_do;
  wire dt_vram_rnw;
  wire dt_vram_uds_n;
  wire dt_vram_lds_n;
  wire [16:0] dt_wr_addr;
  wire [15:0] dt_wr_data;
  wire [15:0] dt_rd_data;
  wire [3:0] dt_rd_code;
  wire dt_rd_sel;
  wire dt_rd_dtack_n;
  wire [16:0] addr;
  wire [15:0] dt_dmaf_data;
  wire [15:0] dt_dmav_data;
  wire dmaf_set_req;
  wire [22:0] ff_vbus_addr;
  wire ff_vbus_sel;
  wire dma_vbus;
  wire dma_fill;
  wire dma_copy;
  wire [15:0] dma_length;
  wire [15:0] dma_source;
  wire [1:0] dma_vbus_timer;
  wire bgack_n_reg;
  wire v_active;
  wire v_active_disp;
  wire [7:0] y;
  wire [8:0] bg_y;
  wire pre_v_active;
  wire [8:0] pre_y;
  wire field;
  wire field_latch;
  wire [3:0] hv_pixdiv;
  wire [8:0] hv_hcnt;
  wire [8:0] hv_vcnt;
  wire [8:0] hv_vcnt_ext;
  wire hv8;
  wire [8:0] h_disp_start;
  wire [8:0] h_disp_width;
  wire [8:0] h_total_width;
  wire [8:0] h_int_pos;
  wire [8:0] hsync_start;
  wire [8:0] hsync_end;
  wire [8:0] hblank_start;
  wire [8:0] hblank_end;
  wire [8:0] hscroll_read;
  wire [8:0] v_disp_start;
  wire [8:0] v_disp_height;
  wire [8:0] vsync_hstart;
  wire [8:0] vsync_start;
  wire [8:0] vborder_start;
  wire [8:0] vborder_end;
  wire [8:0] v_total_height;
  wire [8:0] v_int_pos;
  wire [8:0] v_disp_height_r;
  wire v30_r;
  wire early_ack_dt;
  reg [2:0] vmc32;
  reg [2:0] vmc32_next;
  wire ram_req_progress;
  wire [14:0] hsc_vram_addr;
  wire [31:0] hsc_vram32_do;
  wire [31:0] hsc_vram32_do_reg;
  wire hsc_vram32_ack;
  wire hsc_sel;
  wire bgen_activate;
  wire [3:0] bgbc;
  wire [8:0] bgb_colinfo_addr_a;
  wire [8:0] bgb_colinfo_addr_b;
  wire [7:0] bgb_colinfo_d_a;
  wire bgb_colinfo_we_a;
  wire bgb_colinfo_we_b;
  wire [7:0] bgb_colinfo_q_b;
  wire [9:0] bgb_x;
  wire [9:0] bgb_pos;
  wire [6:0] bgb_col;
  wire [10:0] bgb_y;
  wire t_bgb_pri;
  wire [1:0] t_bgb_pal;
  wire bgb_hf;
  wire bgb_transp0;
  wire bgb_transp1;
  wire bgb_transp2;
  wire bgb_transp3;
  wire [31:0] bgb_nametable_items;
  wire [14:0] bgb_vram_addr;
  wire [31:0] bgb_vram32_do;
  wire [31:0] bgb_vram32_do_reg;
  wire bgb_vram32_ack;
  wire bgb_vram32_ack_reg;
  wire bgb_sel;
  wire [10:0] bgb_vsram1_latch;
  wire [10:0] bgb_vsram1_last_read;
  wire bgb_mapping_en;
  wire bgb_enable;
  wire [3:0] bgac;
  wire [8:0] bga_colinfo_addr_a;
  wire [8:0] bga_colinfo_addr_b;
  wire [7:0] bga_colinfo_d_a;
  wire bga_colinfo_we_a;
  wire bga_colinfo_we_b;
  wire [7:0] bga_colinfo_q_b;
  wire [9:0] bga_x;
  wire [9:0] bga_pos;
  wire [6:0] bga_col;
  wire [10:0] bga_y;
  wire t_bga_pri;
  wire [1:0] t_bga_pal;
  wire bga_hf;
  wire bga_transp0;
  wire bga_transp1;
  wire bga_transp2;
  wire bga_transp3;
  wire [31:0] bga_nametable_items;
  wire [14:0] bga_vram_addr;
  wire [31:0] bga_vram32_do;
  wire [31:0] bga_vram32_do_reg;
  wire bga_vram32_ack;
  wire bga_vram32_ack_reg;
  wire bga_sel;
  wire [10:0] bga_vsram0_latch;
  wire [10:0] bga_vsram0_last_read;
  wire win_v;
  wire win_h;
  wire bga_mapping_en;
  wire bga_enable;
  wire [6:0] obj_max_frame;
  wire [5:0] obj_max_line;
  wire [6:0] obj_cache_addr_rd;
  wire [6:0] obj_cache_addr_wr;
  wire [31:0] obj_cache_d;
  wire [31:0] obj_cache_q;
  wire [3:0] obj_cache_be;
  wire [1:0] obj_cache_we;
  wire [5:0] obj_visinfo_addr_rd;
  wire [5:0] obj_visinfo_addr_wr;
  wire [6:0] obj_visinfo_d;
  wire obj_visinfo_we;
  wire [6:0] obj_visinfo_q;
  wire [5:0] obj_spinfo_addr_rd;
  wire [5:0] obj_spinfo_addr_wr;
  wire [34:0] obj_spinfo_d;
  wire obj_spinfo_we;
  wire [34:0] obj_spinfo_q;
  wire obj_colinfo_clk;
  wire [8:0] obj_colinfo_addr_a;
  wire [8:0] obj_colinfo_addr_b;
  wire [6:0] obj_colinfo_d_b;
  wire obj_colinfo_we_a;
  wire obj_colinfo_we_b;
  wire [6:0] obj_colinfo_q_a;
  wire [8:0] obj_colinfo_addr_rd_sp3;
  wire [8:0] obj_colinfo_addr_rd_rend;
  wire [8:0] obj_colinfo_addr_wr_sp3;
  wire [8:0] obj_colinfo_addr_wr_rend;
  wire obj_colinfo_we_sp3;
  wire obj_colinfo_we_rend;
  wire [6:0] obj_colinfo_d_sp3;
  wire [6:0] obj_colinfo_d_rend;
  wire [8:0] obj_colinfo2_addr_rd;
  wire [8:0] obj_colinfo2_addr_wr;
  wire [6:0] obj_colinfo2_d;
  wire obj_colinfo2_we;
  wire [6:0] obj_colinfo2_q;
  wire sp1e_activate;
  wire [2:0] sp1c;
  wire [8:0] sp1_y;
  wire sp1_en;
  wire [6:0] sp1_steps;
  wire [6:0] obj_tot;
  wire [6:0] obj_next;
  wire [5:0] obj_nb;
  wire [8:0] obj_y_ofs;
  wire [1:0] obj_vs1;
  wire [6:0] obj_cache_addr_rd_sp1;
  wire sp2e_activate;
  wire [2:0] sp2c;
  wire [8:0] sp2_y;
  wire sp2_en;
  wire [14:0] sp2_vram_addr;
  wire [31:0] sp2_vram32_do;
  wire [31:0] sp2_vram32_do_reg;
  wire sp2_vram32_ack;
  wire sp2_sel;
  wire [5:0] obj_idx;
  wire [6:0] obj_cache_addr_rd_sp2;
  wire sp3e_activate;
  wire [2:0] sp3c;
  wire [14:0] sp3_vram_addr;
  wire [31:0] sp3_vram32_do;
  wire [31:0] sp3_vram32_do_reg;
  wire sp3_vram32_ack;
  wire sp3_vram32_ack_reg;
  wire sp3_sel;
  wire [8:0] obj_pix;
  wire [5:0] obj_no;
  wire [6:0] obj_link;
  wire [1:0] obj_hs;
  wire [1:0] obj_vs;
  wire obj_masked;
  wire obj_valid_x;
  wire obj_dot_overflow;
  wire [4:0] obj_x_ofs;
  wire obj_pri;
  wire [1:0] obj_pal;
  wire obj_hf;
  wire [8:0] obj_pos;
  wire [14:0] obj_tilebase;
  wire [1:0] pix_mode;
  wire [3:0] ff_r;
  wire [3:0] ff_g;
  wire [3:0] ff_b;
  wire ff_vs;
  wire ff_hs;
  wire [7:0] \bgb_ci.q_a ;
  localparam [7:0] n32 = 8'b00000000;
  wire [7:0] \bga_ci.q_a ;
  localparam [7:0] n35 = 8'b00000000;
  wire [6:0] \obj_ci.q_b ;
  localparam [6:0] n38 = 7'b0000000;
  wire n40;
  wire n42;
  wire [8:0] n43;
  wire n45;
  wire [8:0] n46;
  wire n49;
  wire n50;
  wire n52;
  wire [6:0] n53;
  wire [6:0] \obj_ci2.q_b ;
  localparam [6:0] n54 = 7'b0000000;
  localparam n55 = 1'b0;
  wire n57;
  wire n60;
  wire [6:0] n61;
  wire [6:0] \obj_visinfo.q_b ;
  localparam [6:0] n62 = 7'b0000000;
  localparam n63 = 1'b0;
  wire [34:0] \obj_spinfo.q_b ;
  localparam [34:0] n65 = 35'b00000000000000000000000000000000000;
  localparam n66 = 1'b0;
  localparam [8:0] n69 = 9'b000000000;
  wire n72;
  wire [8:0] n73;
  localparam [10:0] n75 = 11'b00000000000;
  localparam [10:0] n79 = 11'b00000000000;
  wire [7:0] n82;
  wire n83;
  wire n84;
  wire n85;
  wire n86;
  wire [1:0] n87;
  wire [1:0] n88;
  wire [1:0] n90;
  wire n92;
  wire n94;
  wire n95;
  wire [1:0] n96;
  wire n99;
  wire [1:0] n100;
  wire [1:0] n101;
  wire n102;
  wire [4:0] n103;
  wire n104;
  wire [4:0] n105;
  wire n106;
  wire [5:0] n107;
  wire [7:0] n108;
  wire n109;
  wire n110;
  wire n111;
  wire n112;
  wire n113;
  wire n114;
  wire [1:0] n115;
  wire n116;
  wire n117;
  wire [5:0] n118;
  wire [2:0] n119;
  wire [3:0] n120;
  wire n121;
  wire n122;
  wire n123;
  wire [4:0] n124;
  wire [2:0] n125;
  wire [6:0] n126;
  wire n127;
  wire n128;
  wire n129;
  wire [7:0] n130;
  wire n131;
  wire n132;
  wire n134;
  wire n135;
  wire [6:0] n137;
  wire [7:0] n138;
  wire [8:0] n139;
  wire [9:0] n140;
  wire [10:0] n141;
  wire [11:0] n142;
  wire n143;
  wire n144;
  wire [12:0] n145;
  wire [13:0] n146;
  wire [14:0] n147;
  wire [15:0] n148;
  wire n149;
  wire n151;
  wire n152;
  wire n153;
  wire n154;
  wire n155;
  wire n156;
  wire n158;
  wire n159;
  wire n160;
  wire n161;
  wire n162;
  wire [14:0] n163;
  wire n165;
  wire [31:0] n166;
  wire n168;
  wire [31:0] n169;
  wire n171;
  wire [31:0] n172;
  wire n174;
  wire [31:0] n175;
  wire n177;
  wire [31:0] n178;
  wire n181;
  wire n182;
  wire n183;
  wire n184;
  wire n185;
  wire n189;
  wire n190;
  wire n191;
  wire n192;
  wire n193;
  wire n196;
  wire n197;
  wire n198;
  wire n199;
  wire n200;
  wire n204;
  wire n205;
  wire n206;
  wire n207;
  wire n208;
  wire n211;
  wire n212;
  wire n213;
  wire n214;
  wire n215;
  wire n217;
  wire n218;
  wire [2:0] n219;
  wire [2:0] n221;
  wire [2:0] n223;
  wire n225;
  wire n226;
  wire [2:0] n227;
  wire n229;
  wire n230;
  wire [2:0] n231;
  wire n235;
  wire n236;
  wire n237;
  wire n239;
  wire n241;
  wire n243;
  wire n245;
  wire n247;
  wire n249;
  wire [5:0] n250;
  reg [14:0] n253;
  wire [14:0] n255;
  wire n257;
  wire n259;
  wire n261;
  wire n262;
  wire n264;
  wire n265;
  wire n267;
  wire n268;
  wire n269;
  wire n271;
  wire n272;
  wire n276;
  wire n278;
  wire n280;
  wire n282;
  wire n284;
  wire n286;
  wire n288;
  wire [5:0] n289;
  reg [31:0] n291;
  reg [31:0] n293;
  reg n296;
  reg [31:0] n298;
  reg n301;
  reg [31:0] n303;
  reg [31:0] n305;
  reg n308;
  wire n309;
  wire n310;
  wire n313;
  wire [31:0] n314;
  wire [31:0] n315;
  wire n316;
  wire [31:0] n317;
  wire n318;
  wire [31:0] n319;
  wire [31:0] n320;
  wire n321;
  wire n322;
  wire n323;
  wire n324;
  wire n328;
  wire n330;
  wire n333;
  wire n365;
  wire [15:0] n366;
  wire [7:0] n367;
  wire [7:0] n368;
  wire [15:0] n369;
  wire n370;
  wire n371;
  wire n372;
  wire n373;
  wire n374;
  wire n375;
  wire n376;
  wire n377;
  wire n378;
  wire n379;
  wire n380;
  wire n381;
  wire [14:0] n382;
  wire n383;
  wire [14:0] n384;
  wire [5:0] n385;
  wire [7:0] n386;
  wire [13:0] n387;
  wire n388;
  wire [14:0] n389;
  wire n391;
  wire n392;
  wire n396;
  wire n398;
  wire n399;
  wire n401;
  wire n402;
  wire [14:0] n404;
  wire n406;
  wire [10:0] n408;
  wire [2:0] n409;
  wire [13:0] n410;
  wire [14:0] n412;
  wire n414;
  wire [4:0] n415;
  wire [10:0] n416;
  wire [14:0] n418;
  wire n420;
  wire [13:0] n421;
  wire [14:0] n423;
  wire n425;
  wire [3:0] n426;
  reg [14:0] n427;
  wire n429;
  wire n432;
  wire [3:0] n440;
  wire [3:0] n441;
  wire [3:0] n442;
  wire n444;
  wire n445;
  wire [3:0] n448;
  wire [3:0] n449;
  wire [3:0] n450;
  wire n452;
  wire n453;
  wire [3:0] n456;
  wire [3:0] n457;
  wire [3:0] n458;
  wire n460;
  wire n461;
  wire [3:0] n464;
  wire [3:0] n465;
  wire [3:0] n466;
  wire n468;
  wire n469;
  reg [15:0] n471_v_bgb_base;
  reg [10:0] n471_vscroll_mask;
  reg [9:0] n471_hscroll_mask;
  wire n481;
  wire n483;
  wire n485;
  wire n486;
  wire n487;
  wire n488;
  wire [10:0] n489;
  wire [10:0] n490;
  wire [3:0] n492;
  wire n494;
  wire n496;
  wire [9:0] n498;
  wire [9:0] n500;
  wire [10:0] n502;
  wire [10:0] n504;
  wire [9:0] n506;
  wire n508;
  wire [9:0] n509;
  wire [10:0] n511;
  wire [10:0] n512;
  wire [9:0] n513;
  wire [9:0] n515;
  wire [3:0] n516;
  wire n518;
  wire [9:0] n520;
  wire [3:0] n521;
  wire [9:0] n523;
  wire [9:0] n525;
  wire [9:0] n527;
  wire [9:0] n528;
  wire [5:0] n529;
  wire [9:0] n531;
  wire [9:0] n532;
  wire n534;
  wire [4:0] n535;
  wire n537;
  wire [4:0] n538;
  wire [4:0] n540;
  wire n542;
  wire n544;
  wire [4:0] n545;
  wire n547;
  wire n548;
  wire [10:0] n549;
  wire [10:0] n550;
  wire [10:0] n552;
  wire [10:0] n553;
  wire [10:0] n554;
  wire [10:0] n555;
  wire n556;
  wire n558;
  wire n560;
  wire [9:0] n561;
  wire [10:0] n563;
  wire [10:0] n564;
  wire [10:0] n565;
  wire [10:0] n566;
  wire [10:0] n567;
  wire n569;
  wire n571;
  wire [6:0] n572;
  wire [6:0] n573;
  wire [6:0] n574;
  wire [15:0] n576;
  wire [6:0] n577;
  wire [7:0] n579;
  wire [15:0] n580;
  wire [15:0] n581;
  wire [11:0] n583;
  wire [12:0] n585;
  wire [15:0] n586;
  wire [15:0] n587;
  wire n589;
  wire n591;
  wire n592;
  wire [15:0] n594;
  wire [6:0] n595;
  wire [7:0] n597;
  wire [15:0] n598;
  wire [15:0] n599;
  wire [12:0] n601;
  wire [13:0] n603;
  wire [15:0] n604;
  wire [15:0] n605;
  wire n607;
  wire [15:0] n609;
  wire [6:0] n610;
  wire [7:0] n612;
  wire [15:0] n613;
  wire [15:0] n614;
  wire [13:0] n616;
  wire [14:0] n618;
  wire [15:0] n619;
  wire [15:0] n620;
  wire n622;
  wire [2:0] n623;
  reg [15:0] n624;
  wire [14:0] n625;
  wire [3:0] n628;
  wire n630;
  wire [3:0] n631;
  wire [14:0] n632;
  wire n633;
  wire n634;
  wire [15:0] n635;
  wire n638;
  wire [3:0] n640;
  wire [31:0] n641;
  wire n643;
  wire n645;
  wire n646;
  wire n647;
  wire [15:0] n648;
  wire [15:0] n649;
  wire [15:0] n650;
  wire n651;
  wire [1:0] n652;
  wire n653;
  wire n655;
  wire n656;
  wire [9:0] n657;
  wire [3:0] n658;
  wire [3:0] n659;
  wire [13:0] n660;
  wire [14:0] n662;
  wire [9:0] n663;
  wire [3:0] n664;
  wire [13:0] n665;
  wire [14:0] n667;
  wire [14:0] n668;
  wire n669;
  wire [10:0] n670;
  wire [2:0] n671;
  wire [2:0] n672;
  wire [13:0] n673;
  wire [14:0] n675;
  wire [10:0] n676;
  wire [2:0] n677;
  wire [13:0] n678;
  wire [14:0] n680;
  wire [14:0] n681;
  wire [14:0] n682;
  wire n684;
  wire n686;
  wire n687;
  wire n688;
  wire n689;
  wire n690;
  wire [8:0] n691;
  wire [2:0] n692;
  wire n693;
  wire [1:0] n694;
  wire [3:0] n695;
  wire [3:0] n696;
  wire [7:0] n697;
  wire n698;
  wire [1:0] n699;
  wire [3:0] n700;
  wire [3:0] n701;
  wire [7:0] n702;
  wire [7:0] n703;
  wire n705;
  wire n706;
  wire [1:0] n707;
  wire [3:0] n708;
  wire [3:0] n709;
  wire [7:0] n710;
  wire n711;
  wire [1:0] n712;
  wire [3:0] n713;
  wire [3:0] n714;
  wire [7:0] n715;
  wire [7:0] n716;
  wire n718;
  wire n719;
  wire [1:0] n720;
  wire [3:0] n721;
  wire [3:0] n722;
  wire [7:0] n723;
  wire n724;
  wire [1:0] n725;
  wire [3:0] n726;
  wire [3:0] n727;
  wire [7:0] n728;
  wire [7:0] n729;
  wire n731;
  wire n732;
  wire [1:0] n733;
  wire [3:0] n734;
  wire [3:0] n735;
  wire [7:0] n736;
  wire n737;
  wire [1:0] n738;
  wire [3:0] n739;
  wire [3:0] n740;
  wire [7:0] n741;
  wire [7:0] n742;
  wire n744;
  wire n745;
  wire [1:0] n746;
  wire [3:0] n747;
  wire [3:0] n748;
  wire [7:0] n749;
  wire n750;
  wire [1:0] n751;
  wire [3:0] n752;
  wire [3:0] n753;
  wire [7:0] n754;
  wire [7:0] n755;
  wire n757;
  wire n758;
  wire [1:0] n759;
  wire [3:0] n760;
  wire [3:0] n761;
  wire [7:0] n762;
  wire n763;
  wire [1:0] n764;
  wire [3:0] n765;
  wire [3:0] n766;
  wire [7:0] n767;
  wire [7:0] n768;
  wire n770;
  wire n771;
  wire [1:0] n772;
  wire [3:0] n773;
  wire [3:0] n774;
  wire [7:0] n775;
  wire n776;
  wire [1:0] n777;
  wire [3:0] n778;
  wire [3:0] n779;
  wire [7:0] n780;
  wire [7:0] n781;
  wire n783;
  wire n784;
  wire [1:0] n785;
  wire [3:0] n786;
  wire [3:0] n787;
  wire [7:0] n788;
  wire n789;
  wire [1:0] n790;
  wire [3:0] n791;
  wire [3:0] n792;
  wire [7:0] n793;
  wire [7:0] n794;
  wire n796;
  wire [7:0] n797;
  reg [7:0] n798;
  wire n799;
  wire n800;
  wire n801;
  wire [7:0] n803;
  wire [7:0] n804;
  wire [9:0] n806;
  wire [9:0] n807;
  wire [9:0] n809;
  wire [2:0] n810;
  wire n812;
  wire [6:0] n814;
  wire n815;
  wire n817;
  wire n818;
  wire n820;
  wire n821;
  wire n822;
  wire n823;
  wire n824;
  wire [3:0] n827;
  wire [3:0] n829;
  wire [3:0] n831;
  wire [6:0] n832;
  wire [3:0] n833;
  wire [8:0] n834;
  wire [7:0] n835;
  wire n837;
  wire [9:0] n838;
  wire [9:0] n839;
  wire n840;
  wire n842;
  wire n844;
  wire [9:0] n845;
  reg [4:0] n847;
  reg [3:0] n854;
  reg [8:0] n856;
  reg [7:0] n857;
  reg n862;
  reg [9:0] n863;
  reg [9:0] n864;
  reg [6:0] n866;
  reg [10:0] n867;
  reg n868;
  reg [1:0] n869;
  reg n870;
  reg [31:0] n871;
  reg [14:0] n872;
  reg n875;
  reg [10:0] n876;
  reg [10:0] n877;
  reg n878;
  reg [15:0] n880;
  reg [10:0] n882;
  reg [9:0] n883;
  wire [3:0] n941;
  wire [3:0] n942;
  wire [3:0] n943;
  wire n945;
  wire n946;
  wire [3:0] n949;
  wire [3:0] n950;
  wire [3:0] n951;
  wire n953;
  wire n954;
  wire [3:0] n957;
  wire [3:0] n958;
  wire [3:0] n959;
  wire n961;
  wire n962;
  wire [3:0] n965;
  wire [3:0] n966;
  wire [3:0] n967;
  wire n969;
  wire n970;
  reg [15:0] n972_v_bga_base;
  reg [10:0] n972_vscroll_mask;
  reg [9:0] n972_hscroll_mask;
  wire n985;
  wire n987;
  wire n989;
  wire n990;
  wire n991;
  wire [10:0] n992;
  wire [10:0] n993;
  wire [4:0] n994;
  wire n995;
  wire n996;
  wire n997;
  wire [3:0] n999;
  wire n1001;
  wire n1003;
  wire [9:0] n1005;
  wire [9:0] n1007;
  wire [10:0] n1009;
  wire [10:0] n1011;
  wire [9:0] n1013;
  wire n1015;
  wire [9:0] n1016;
  wire [10:0] n1018;
  wire [10:0] n1019;
  wire [4:0] n1020;
  wire n1021;
  wire n1022;
  wire n1023;
  wire n1025;
  wire n1026;
  wire n1027;
  wire [9:0] n1028;
  wire [9:0] n1030;
  wire [3:0] n1031;
  wire n1033;
  wire [9:0] n1035;
  wire [3:0] n1036;
  wire [9:0] n1038;
  wire [9:0] n1040;
  wire [9:0] n1042;
  wire [9:0] n1043;
  wire [5:0] n1044;
  wire [9:0] n1046;
  wire [9:0] n1047;
  wire n1049;
  wire [4:0] n1050;
  wire n1052;
  wire [4:0] n1053;
  wire [4:0] n1055;
  wire n1057;
  wire n1059;
  wire [4:0] n1060;
  wire n1062;
  wire n1063;
  wire [10:0] n1064;
  wire [10:0] n1065;
  wire [10:0] n1067;
  wire [10:0] n1068;
  wire [10:0] n1069;
  wire [10:0] n1070;
  wire n1071;
  wire n1073;
  wire n1074;
  wire [10:0] n1076;
  wire n1078;
  wire [9:0] n1079;
  wire [10:0] n1081;
  wire [10:0] n1082;
  wire [10:0] n1083;
  wire [10:0] n1084;
  wire [10:0] n1085;
  wire [10:0] n1086;
  wire n1089;
  wire n1091;
  wire [6:0] n1092;
  wire [6:0] n1093;
  wire [6:0] n1094;
  wire n1095;
  wire [15:0] n1097;
  wire [6:0] n1098;
  wire [7:0] n1100;
  wire [15:0] n1101;
  wire [15:0] n1102;
  wire n1103;
  wire [11:0] n1105;
  wire [12:0] n1107;
  wire [15:0] n1108;
  wire [15:0] n1109;
  wire [12:0] n1111;
  wire [13:0] n1113;
  wire [15:0] n1114;
  wire [15:0] n1115;
  wire [15:0] n1116;
  wire [15:0] n1118;
  wire [6:0] n1119;
  wire [7:0] n1121;
  wire [15:0] n1122;
  wire [15:0] n1123;
  wire [11:0] n1125;
  wire [12:0] n1127;
  wire [15:0] n1128;
  wire [15:0] n1129;
  wire n1131;
  wire n1133;
  wire n1134;
  wire [12:0] n1136;
  wire [13:0] n1138;
  wire [15:0] n1139;
  wire [15:0] n1140;
  wire n1142;
  wire [13:0] n1144;
  wire [14:0] n1146;
  wire [15:0] n1147;
  wire [15:0] n1148;
  wire n1150;
  wire [2:0] n1151;
  reg [15:0] n1152;
  wire [15:0] n1154;
  wire [14:0] n1155;
  wire [3:0] n1158;
  wire n1160;
  wire [3:0] n1161;
  wire [14:0] n1162;
  wire n1163;
  wire n1164;
  wire [15:0] n1166;
  wire n1169;
  wire [3:0] n1171;
  wire [31:0] n1172;
  wire n1174;
  wire n1176;
  wire n1177;
  wire n1178;
  wire n1179;
  wire n1180;
  wire n1181;
  wire n1182;
  wire n1183;
  wire n1184;
  wire n1185;
  wire n1186;
  wire n1187;
  wire [15:0] n1188;
  wire [15:0] n1189;
  wire [15:0] n1190;
  wire n1191;
  wire [1:0] n1192;
  wire n1193;
  wire n1195;
  wire n1196;
  wire [9:0] n1197;
  wire [3:0] n1198;
  wire [3:0] n1199;
  wire [13:0] n1200;
  wire [14:0] n1202;
  wire [9:0] n1203;
  wire [3:0] n1204;
  wire [13:0] n1205;
  wire [14:0] n1207;
  wire [14:0] n1208;
  wire n1209;
  wire [10:0] n1210;
  wire [2:0] n1211;
  wire [2:0] n1212;
  wire [13:0] n1213;
  wire [14:0] n1215;
  wire [10:0] n1216;
  wire [2:0] n1217;
  wire [13:0] n1218;
  wire [14:0] n1220;
  wire [14:0] n1221;
  wire [14:0] n1222;
  wire n1224;
  wire n1226;
  wire n1227;
  wire n1228;
  wire n1229;
  wire n1230;
  wire n1231;
  wire [9:0] n1232;
  wire n1234;
  wire n1235;
  wire n1237;
  wire [8:0] n1238;
  wire n1239;
  wire [3:0] n1240;
  wire [3:0] n1241;
  wire [3:0] n1242;
  wire [2:0] n1243;
  wire n1244;
  wire [1:0] n1245;
  wire [3:0] n1246;
  wire [3:0] n1247;
  wire [7:0] n1248;
  wire n1249;
  wire [1:0] n1250;
  wire [3:0] n1251;
  wire [3:0] n1252;
  wire [7:0] n1253;
  wire [7:0] n1254;
  wire n1256;
  wire n1257;
  wire [1:0] n1258;
  wire [3:0] n1259;
  wire [3:0] n1260;
  wire [7:0] n1261;
  wire n1262;
  wire [1:0] n1263;
  wire [3:0] n1264;
  wire [3:0] n1265;
  wire [7:0] n1266;
  wire [7:0] n1267;
  wire n1269;
  wire n1270;
  wire [1:0] n1271;
  wire [3:0] n1272;
  wire [3:0] n1273;
  wire [7:0] n1274;
  wire n1275;
  wire [1:0] n1276;
  wire [3:0] n1277;
  wire [3:0] n1278;
  wire [7:0] n1279;
  wire [7:0] n1280;
  wire n1282;
  wire n1283;
  wire [1:0] n1284;
  wire [3:0] n1285;
  wire [3:0] n1286;
  wire [7:0] n1287;
  wire n1288;
  wire [1:0] n1289;
  wire [3:0] n1290;
  wire [3:0] n1291;
  wire [7:0] n1292;
  wire [7:0] n1293;
  wire n1295;
  wire n1296;
  wire [1:0] n1297;
  wire [3:0] n1298;
  wire [3:0] n1299;
  wire [7:0] n1300;
  wire n1301;
  wire [1:0] n1302;
  wire [3:0] n1303;
  wire [3:0] n1304;
  wire [7:0] n1305;
  wire [7:0] n1306;
  wire n1308;
  wire n1309;
  wire [1:0] n1310;
  wire [3:0] n1311;
  wire [3:0] n1312;
  wire [7:0] n1313;
  wire n1314;
  wire [1:0] n1315;
  wire [3:0] n1316;
  wire [3:0] n1317;
  wire [7:0] n1318;
  wire [7:0] n1319;
  wire n1321;
  wire n1322;
  wire [1:0] n1323;
  wire [3:0] n1324;
  wire [3:0] n1325;
  wire [7:0] n1326;
  wire n1327;
  wire [1:0] n1328;
  wire [3:0] n1329;
  wire [3:0] n1330;
  wire [7:0] n1331;
  wire [7:0] n1332;
  wire n1334;
  wire n1335;
  wire [1:0] n1336;
  wire [3:0] n1337;
  wire [3:0] n1338;
  wire [7:0] n1339;
  wire n1340;
  wire [1:0] n1341;
  wire [3:0] n1342;
  wire [3:0] n1343;
  wire [7:0] n1344;
  wire [7:0] n1345;
  wire n1347;
  wire [7:0] n1348;
  reg [7:0] n1349;
  wire n1350;
  wire n1351;
  wire n1352;
  wire [7:0] n1354;
  wire [7:0] n1355;
  wire [9:0] n1357;
  wire [9:0] n1358;
  wire [9:0] n1360;
  wire [2:0] n1361;
  wire n1363;
  wire n1364;
  wire n1365;
  wire [3:0] n1368;
  wire [3:0] n1370;
  wire n1371;
  wire n1372;
  wire [3:0] n1373;
  wire n1375;
  wire n1376;
  wire [4:0] n1377;
  wire n1378;
  wire n1379;
  wire n1380;
  wire [3:0] n1381;
  wire n1383;
  wire n1384;
  wire [3:0] n1386;
  wire n1387;
  wire n1388;
  wire [3:0] n1389;
  wire n1391;
  wire n1392;
  wire [4:0] n1393;
  wire n1394;
  wire n1395;
  wire [3:0] n1397;
  wire n1399;
  wire [3:0] n1400;
  wire n1402;
  wire [2:0] n1403;
  wire n1405;
  wire [6:0] n1407;
  wire n1408;
  wire n1410;
  wire n1411;
  wire n1413;
  wire n1414;
  wire n1415;
  wire [3:0] n1417;
  wire n1418;
  wire [6:0] n1419;
  wire [3:0] n1420;
  wire [8:0] n1421;
  wire [7:0] n1422;
  wire n1423;
  wire [9:0] n1424;
  wire [9:0] n1425;
  wire n1426;
  wire n1428;
  wire n1429;
  wire n1433;
  wire [9:0] n1434;
  reg [4:0] n1436;
  reg [4:0] n1437;
  reg n1438;
  reg [3:0] n1445;
  reg [8:0] n1447;
  reg [7:0] n1448;
  reg n1453;
  reg [9:0] n1454;
  reg [9:0] n1455;
  reg [6:0] n1457;
  reg [10:0] n1458;
  reg n1459;
  reg [1:0] n1460;
  reg n1461;
  reg [31:0] n1462;
  reg [14:0] n1463;
  reg n1466;
  reg [10:0] n1467;
  reg [10:0] n1468;
  reg n1469;
  reg n1470;
  reg n1471;
  reg [15:0] n1474;
  reg [10:0] n1478;
  reg [9:0] n1479;
  wire [6:0] n1551;
  wire n1554;
  wire n1555;
  wire [5:0] n1556;
  wire n1558;
  wire [5:0] n1559;
  wire n1561;
  wire n1562;
  wire n1563;
  wire [5:0] n1564;
  wire n1566;
  wire n1567;
  wire n1572;
  wire n1574;
  wire [1:0] n1576;
  wire [13:0] n1577;
  wire [13:0] n1579;
  wire [13:0] n1580;
  wire n1581;
  wire n1582;
  wire n1583;
  wire n1584;
  wire n1585;
  wire n1586;
  wire [13:0] n1587;
  wire n1588;
  wire n1589;
  wire [6:0] n1590;
  wire [31:0] n1591;
  wire n1592;
  wire n1593;
  wire n1594;
  wire n1595;
  wire n1596;
  wire n1597;
  wire n1598;
  wire n1599;
  wire n1600;
  wire n1601;
  wire n1602;
  wire n1603;
  wire n1604;
  wire n1605;
  wire [3:0] n1608;
  wire [1:0] n1611;
  wire n1630;
  wire n1633;
  wire n1634;
  wire [2:0] n1636;
  wire [6:0] n1637;
  wire [6:0] n1639;
  wire [6:0] n1640;
  wire n1641;
  wire [2:0] n1643;
  wire n1645;
  wire n1647;
  wire n1649;
  wire [9:0] n1651;
  wire [9:0] n1652;
  wire [9:0] n1653;
  wire [9:0] n1654;
  wire [8:0] n1655;
  wire [9:0] n1657;
  wire [9:0] n1658;
  wire [8:0] n1659;
  wire [9:0] n1661;
  wire [9:0] n1662;
  wire [8:0] n1663;
  wire [8:0] n1664;
  wire [1:0] n1666;
  wire [6:0] n1667;
  wire n1669;
  wire n1671;
  wire [5:0] n1672;
  wire n1674;
  wire n1675;
  wire n1677;
  wire [4:0] n1678;
  wire n1680;
  wire n1681;
  wire n1682;
  wire n1684;
  wire [3:0] n1685;
  wire n1687;
  wire n1688;
  wire n1689;
  wire n1691;
  wire [3:0] n1692;
  wire n1694;
  wire n1695;
  wire [1:0] n1696;
  wire n1698;
  wire n1699;
  wire n1700;
  wire [2:0] n1703;
  wire n1706;
  wire [5:0] n1708;
  wire n1710;
  wire [6:0] n1712;
  wire n1713;
  wire [6:0] n1715;
  wire n1716;
  wire n1717;
  wire n1718;
  wire n1720;
  wire n1721;
  wire [2:0] n1724;
  wire [2:0] n1726;
  wire n1728;
  wire [2:0] n1730;
  wire [6:0] n1731;
  reg [5:0] n1733;
  reg [6:0] n1734;
  reg n1739;
  reg [2:0] n1744;
  reg [8:0] n1745;
  reg [6:0] n1747;
  reg [6:0] n1749;
  reg [6:0] n1751;
  reg [5:0] n1753;
  reg [8:0] n1754;
  reg [1:0] n1755;
  reg [6:0] n1756;
  reg [6:0] n1757;
  wire n1794;
  wire n1796;
  wire [5:0] n1798;
  wire [5:0] n1800;
  wire n1802;
  wire n1803;
  wire [2:0] n1806;
  wire [2:0] n1807;
  wire n1809;
  wire n1811;
  wire n1813;
  wire n1815;
  wire [9:0] n1817;
  wire [9:0] n1818;
  wire [9:0] n1819;
  wire [9:0] n1820;
  wire [9:0] n1822;
  wire [9:0] n1823;
  wire [8:0] n1824;
  wire [9:0] n1826;
  wire [9:0] n1827;
  wire [9:0] n1828;
  wire [5:0] n1829;
  wire [1:0] n1830;
  wire [1:0] n1831;
  wire [6:0] n1832;
  wire [14:0] n1834;
  wire [8:0] n1836;
  wire [14:0] n1837;
  wire [14:0] n1838;
  wire n1840;
  wire n1841;
  wire [1:0] n1842;
  wire n1843;
  wire n1844;
  wire [10:0] n1845;
  wire [8:0] n1846;
  wire [5:0] n1847;
  wire [24:0] n1848;
  wire [24:0] n1849;
  wire [24:0] n1850;
  wire n1852;
  wire [2:0] n1854;
  wire n1856;
  wire n1858;
  wire [5:0] n1860;
  wire n1861;
  wire n1863;
  wire n1864;
  wire n1865;
  wire [5:0] n1867;
  wire [2:0] n1870;
  wire [5:0] n1872;
  wire [5:0] n1874;
  wire n1875;
  wire [5:0] n1877;
  wire [5:0] n1879;
  wire [5:0] n1880;
  wire [2:0] n1883;
  wire [5:0] n1884;
  wire [5:0] n1885;
  wire [2:0] n1886;
  wire [5:0] n1888;
  wire n1890;
  wire [2:0] n1892;
  wire [6:0] n1893;
  reg [5:0] n1894;
  reg [5:0] n1895;
  wire [5:0] n1896;
  reg [5:0] n1897;
  wire [1:0] n1898;
  reg [1:0] n1899;
  wire [1:0] n1900;
  reg [1:0] n1901;
  wire [24:0] n1902;
  reg [24:0] n1903;
  reg n1905;
  reg [2:0] n1910;
  reg [8:0] n1911;
  reg [14:0] n1912;
  reg n1915;
  reg [5:0] n1916;
  reg [6:0] n1917;
  wire [34:0] n1921;
  reg [3:0] n1948_obj_color;
  wire n1958;
  wire n1961;
  wire n1962;
  wire [2:0] n1965;
  wire [1:0] n1967;
  wire [1:0] n1968;
  wire [8:0] n1969;
  wire n1971;
  wire [9:0] n1972;
  wire [10:0] n1974;
  wire [5:0] n1975;
  wire [10:0] n1976;
  wire [4:0] n1977;
  wire [5:0] n1979;
  wire [5:0] n1980;
  wire [10:0] n1981;
  wire n1982;
  wire n1983;
  wire [1:0] n1984;
  wire n1985;
  wire [5:0] n1987;
  wire [5:0] n1989;
  wire n1991;
  wire n1992;
  wire n1994;
  wire n1996;
  wire n1998;
  wire n2000;
  wire n2002;
  wire n2004;
  wire [2:0] n2005;
  reg [4:0] n2010;
  wire [4:0] n2012;
  wire n2015;
  wire n2016;
  wire [3:0] n2017;
  wire [3:0] n2018;
  wire [5:0] n2020;
  wire n2022;
  wire [4:0] n2023;
  wire [4:0] n2024;
  wire [5:0] n2026;
  wire n2028;
  wire [5:0] n2029;
  wire n2031;
  wire [5:0] n2033;
  wire [2:0] n2034;
  reg [5:0] n2035;
  wire [5:0] n2036;
  wire n2038;
  wire n2039;
  wire [2:0] n2040;
  wire [2:0] n2041;
  wire [5:0] n2043;
  wire n2045;
  wire [3:0] n2046;
  wire [3:0] n2047;
  wire [5:0] n2049;
  wire n2051;
  wire [4:0] n2052;
  wire [4:0] n2053;
  wire [5:0] n2055;
  wire n2057;
  wire [4:0] n2058;
  wire [5:0] n2060;
  wire [5:0] n2061;
  wire [2:0] n2062;
  reg [5:0] n2063;
  wire [5:0] n2064;
  wire [8:0] n2066;
  wire [14:0] n2068;
  wire [8:0] n2070;
  wire [9:0] n2072;
  wire [14:0] n2073;
  wire [14:0] n2074;
  wire n2076;
  wire n2078;
  wire [1:0] n2079;
  wire [6:0] n2081;
  wire [14:0] n2082;
  wire [14:0] n2083;
  wire n2085;
  wire [1:0] n2086;
  wire [7:0] n2088;
  wire [14:0] n2089;
  wire [14:0] n2090;
  wire n2092;
  wire [1:0] n2093;
  wire [8:0] n2095;
  wire [14:0] n2096;
  wire [14:0] n2097;
  wire n2099;
  wire [1:0] n2100;
  wire n2102;
  wire [14:0] n2105;
  wire n2107;
  wire [14:0] n2110;
  wire n2112;
  wire [14:0] n2115;
  wire [2:0] n2116;
  reg [14:0] n2117;
  wire [2:0] n2118;
  reg [14:0] n2119;
  wire [1:0] n2120;
  wire [5:0] n2122;
  wire [14:0] n2123;
  wire [14:0] n2124;
  wire n2126;
  wire [1:0] n2127;
  wire [6:0] n2129;
  wire [14:0] n2130;
  wire [14:0] n2131;
  wire n2133;
  wire [1:0] n2134;
  wire [7:0] n2136;
  wire [14:0] n2137;
  wire [14:0] n2138;
  wire n2140;
  wire [1:0] n2141;
  wire n2143;
  wire [14:0] n2146;
  wire n2148;
  wire [14:0] n2151;
  wire n2153;
  wire [14:0] n2156;
  wire [2:0] n2157;
  reg [14:0] n2158;
  wire [2:0] n2159;
  reg [14:0] n2160;
  wire [14:0] n2161;
  wire n2163;
  wire [2:0] n2165;
  wire n2167;
  wire n2169;
  wire [2:0] n2170;
  wire [3:0] n2171;
  wire n2173;
  wire [3:0] n2174;
  wire n2176;
  wire [3:0] n2177;
  wire n2179;
  wire [3:0] n2180;
  wire n2182;
  wire [3:0] n2183;
  wire n2185;
  wire [3:0] n2186;
  wire n2188;
  wire [3:0] n2189;
  wire n2191;
  wire [3:0] n2192;
  wire n2194;
  wire [7:0] n2195;
  reg [3:0] n2196;
  wire n2198;
  wire [3:0] n2199;
  wire n2201;
  wire n2202;
  wire [2:0] n2203;
  wire [6:0] n2204;
  wire [8:0] n2205;
  wire n2208;
  wire [6:0] n2209;
  wire n2211;
  wire n2214;
  wire n2216;
  wire n2217;
  wire n2219;
  wire n2220;
  wire n2222;
  wire n2223;
  wire n2225;
  wire n2227;
  wire [8:0] n2229;
  wire [8:0] n2231;
  wire [8:0] n2233;
  wire n2235;
  wire [4:0] n2237;
  wire [2:0] n2238;
  wire n2240;
  wire [2:0] n2243;
  wire [2:0] n2245;
  wire [4:0] n2246;
  wire n2248;
  wire n2250;
  wire n2251;
  wire n2253;
  wire n2255;
  wire n2256;
  wire n2257;
  wire n2259;
  wire n2261;
  wire n2262;
  wire n2263;
  wire n2265;
  wire n2267;
  wire n2268;
  wire n2269;
  wire [4:0] n2271;
  wire [2:0] n2272;
  wire n2274;
  wire [2:0] n2277;
  wire [2:0] n2279;
  wire [4:0] n2280;
  wire [2:0] n2281;
  wire [4:0] n2282;
  wire n2283;
  wire n2284;
  wire n2285;
  wire n2286;
  wire n2287;
  wire n2288;
  wire n2291;
  wire [2:0] n2293;
  wire n2295;
  wire n2297;
  wire [2:0] n2299;
  wire [4:0] n2300;
  reg n2302;
  reg n2305;
  reg [5:0] n2309;
  reg [8:0] n2311;
  reg [8:0] n2313;
  reg n2317;
  reg [6:0] n2318;
  reg [2:0] n2321;
  reg [14:0] n2322;
  reg n2325;
  reg [8:0] n2327;
  reg [5:0] n2329;
  reg [1:0] n2330;
  reg [1:0] n2331;
  reg n2333;
  reg n2334;
  reg n2336;
  reg [4:0] n2337;
  reg n2338;
  reg [1:0] n2339;
  reg n2340;
  reg [8:0] n2341;
  reg [14:0] n2342;
  reg [3:0] n2350;
  wire [8:0] n2420;
  wire [8:0] n2423;
  wire [8:0] n2426;
  wire [8:0] n2429;
  wire [8:0] n2432;
  wire [8:0] n2435;
  wire [8:0] n2438;
  wire [8:0] n2441;
  wire [8:0] n2444;
  wire [8:0] n2447;
  wire n2450;
  wire [8:0] n2451;
  wire n2453;
  wire n2454;
  wire [8:0] n2455;
  wire n2457;
  wire n2458;
  wire [8:0] n2459;
  wire n2462;
  wire [8:0] n2463;
  wire n2465;
  wire n2466;
  wire [8:0] n2467;
  wire n2469;
  wire n2470;
  wire [8:0] n2471;
  wire n2474;
  wire [8:0] n2475;
  wire n2477;
  wire n2478;
  wire [8:0] n2479;
  wire n2481;
  wire n2482;
  wire [8:0] n2483;
  wire [8:0] n2486;
  wire [8:0] n2488;
  wire [8:0] n2491;
  wire [8:0] n2494;
  wire [8:0] n2497;
  wire [7:0] n2499;
  wire [8:0] n2500;
  wire n2502;
  wire [8:0] n2503;
  wire [7:0] n2505;
  wire [8:0] n2506;
  wire n2508;
  wire [8:0] n2509;
  wire [8:0] n2511;
  wire [8:0] n2512;
  wire n2514;
  wire [8:0] n2515;
  wire n2516;
  wire n2518;
  wire n2519;
  wire n2520;
  wire [9:0] n2522;
  wire n2524;
  wire n2525;
  wire [9:0] n2526;
  wire n2528;
  wire n2529;
  wire [9:0] n2530;
  wire n2532;
  wire n2533;
  wire [9:0] n2534;
  wire n2536;
  wire n2537;
  wire [9:0] n2538;
  wire n2540;
  wire n2541;
  wire [9:0] n2542;
  wire n2544;
  wire n2545;
  wire n2546;
  wire [9:0] n2547;
  wire n2549;
  wire n2550;
  wire [9:0] n2551;
  wire n2553;
  wire n2554;
  wire [9:0] n2555;
  wire n2557;
  wire n2558;
  wire [9:0] n2559;
  wire n2561;
  wire n2562;
  wire [9:0] n2563;
  wire n2565;
  wire n2566;
  wire n2567;
  wire n2568;
  wire n2572;
  wire n2574;
  wire n2575;
  wire [6:0] n2576;
  wire [7:0] n2577;
  wire [7:0] n2578;
  wire [15:0] n2579;
  wire n2582;
  wire [15:0] n2584;
  wire n2585;
  wire [6:0] n2586;
  wire [7:0] n2587;
  wire [7:0] n2588;
  wire [15:0] n2589;
  wire [15:0] n2590;
  wire [3:0] n2592;
  wire n2593;
  wire n2595;
  wire n2597;
  wire n2599;
  wire n2600;
  wire n2602;
  wire n2603;
  wire n2604;
  wire n2606;
  wire n2608;
  wire n2610;
  wire n2611;
  wire n2613;
  wire n2614;
  wire n2616;
  wire n2617;
  wire n2618;
  wire n2619;
  wire n2621;
  wire n2622;
  wire n2623;
  wire n2624;
  wire n2625;
  wire n2627;
  wire n2628;
  wire n2629;
  wire n2630;
  wire n2631;
  wire n2632;
  wire n2634;
  wire n2635;
  wire n2636;
  wire n2637;
  wire n2638;
  wire n2640;
  wire n2641;
  wire n2642;
  wire [8:0] n2643;
  wire [8:0] n2645;
  wire n2646;
  wire [8:0] n2648;
  wire [8:0] n2649;
  wire n2650;
  wire [8:0] n2651;
  wire [8:0] n2653;
  wire n2654;
  wire n2655;
  wire n2656;
  wire n2657;
  wire [8:0] n2659;
  wire [8:0] n2660;
  wire n2662;
  wire n2665;
  wire [8:0] n2667;
  wire n2668;
  wire n2670;
  wire n2672;
  wire n2673;
  wire n2675;
  wire [7:0] n2677;
  wire [7:0] n2678;
  wire n2681;
  wire [7:0] n2682;
  wire n2684;
  wire n2686;
  wire n2688;
  wire [8:0] n2690;
  wire n2691;
  wire [8:0] n2693;
  wire n2694;
  wire n2696;
  wire n2697;
  wire n2699;
  wire n2701;
  wire n2702;
  wire n2703;
  wire n2705;
  wire n2709;
  wire n2712;
  wire n2714;
  wire n2716;
  wire n2717;
  wire n2719;
  wire n2721;
  wire n2722;
  wire n2724;
  wire n2725;
  wire n2727;
  wire [8:0] n2731;
  wire n2732;
  wire n2734;
  wire n2735;
  wire n2737;
  wire n2739;
  wire n2741;
  wire n2743;
  wire n2745;
  wire n2746;
  wire n2748;
  wire [8:0] n2750;
  wire n2751;
  wire n2753;
  wire n2755;
  wire n2756;
  wire n2757;
  wire n2760;
  wire n2763;
  wire [11:0] n2765;
  wire n2768;
  wire n2770;
  wire n2771;
  wire n2772;
  wire n2773;
  wire n2774;
  wire n2775;
  wire n2776;
  wire n2777;
  wire n2779;
  wire [3:0] n2780;
  wire n2782;
  wire [1:0] n2783;
  wire n2785;
  wire n2786;
  wire n2787;
  wire n2788;
  wire n2790;
  wire n2792;
  wire n2793;
  wire n2795;
  wire n2796;
  wire n2797;
  wire n2798;
  wire n2799;
  wire n2801;
  wire n2803;
  wire n2804;
  wire n2806;
  wire n2807;
  wire n2809;
  wire n2810;
  wire n2811;
  wire n2812;
  wire n2815;
  wire n2816;
  wire [3:0] n2817;
  wire n2819;
  wire n2821;
  wire n2823;
  wire n2825;
  wire n2828;
  wire n2830;
  wire [4:0] n2831;
  reg n2834;
  reg n2837;
  reg n2840;
  wire n2841;
  wire n2842;
  wire n2843;
  wire n2844;
  wire n2845;
  wire n2848;
  wire n2850;
  wire n2853;
  wire n2856;
  wire n2860;
  wire n2861;
  wire n2862;
  wire n2863;
  wire n2865;
  wire n2868;
  wire n2871;
  wire n2873;
  wire n2874;
  wire n2875;
  wire n2876;
  wire n2877;
  wire n2878;
  wire [3:0] n2880;
  wire n2882;
  wire n2884;
  wire n2887;
  wire n2891;
  wire n2894;
  wire [12:0] n2896;
  wire n2898;
  wire n2901;
  wire [11:0] n2903;
  wire n2905;
  wire [11:0] n2907;
  wire [8:0] n2991;
  wire n2992;
  wire n2993;
  wire n2994;
  wire [8:0] n2998;
  wire n2999;
  wire n3000;
  wire n3001;
  wire n3005;
  wire n3006;
  wire n3007;
  wire [8:0] n3011;
  wire n3012;
  wire n3013;
  wire n3014;
  wire n3020;
  wire n3022;
  wire [6:0] n3024;
  wire [6:0] n3025;
  wire n3027;
  wire n3029;
  wire [2:0] n3030;
  reg [8:0] n3031;
  reg [8:0] n3032;
  reg n3036;
  reg [8:0] n3037;
  reg [6:0] n3038;
  reg n3041;
  reg [5:0] n3059_cold;
  reg [8:0] n3059_x;
  wire n3065;
  wire n3067;
  wire [3:0] n3069;
  wire [3:0] n3071;
  wire [3:0] n3073;
  wire [8:0] n3074;
  wire [8:0] n3076;
  wire n3078;
  wire n3079;
  wire n3080;
  wire n3081;
  wire n3082;
  wire n3083;
  wire n3084;
  wire [1:0] n3087;
  wire n3089;
  wire n3090;
  wire n3091;
  wire n3092;
  wire [3:0] n3093;
  wire n3095;
  wire n3096;
  wire n3097;
  wire n3098;
  wire [3:0] n3099;
  wire n3101;
  wire n3102;
  wire n3103;
  wire n3104;
  wire n3105;
  wire [5:0] n3106;
  wire n3108;
  wire n3110;
  wire [1:0] n3113;
  wire [5:0] n3114;
  wire n3116;
  wire n3117;
  wire [3:0] n3118;
  wire n3120;
  wire n3121;
  wire [3:0] n3122;
  wire n3124;
  wire n3125;
  wire [1:0] n3127;
  wire [1:0] n3129;
  wire [1:0] n3130;
  wire [1:0] n3131;
  wire [3:0] n3132;
  wire n3134;
  wire n3135;
  wire n3136;
  wire n3137;
  wire [4:0] n3138;
  wire n3140;
  wire n3141;
  wire n3142;
  wire n3143;
  wire [5:0] n3144;
  wire [3:0] n3145;
  wire n3147;
  wire n3148;
  wire n3149;
  wire n3150;
  wire [5:0] n3151;
  wire [3:0] n3152;
  wire n3154;
  wire n3155;
  wire n3156;
  wire n3157;
  wire [5:0] n3158;
  wire [3:0] n3159;
  wire n3161;
  wire n3162;
  wire [4:0] n3163;
  wire n3165;
  wire n3166;
  wire n3167;
  wire n3168;
  wire [5:0] n3169;
  wire [3:0] n3170;
  wire n3172;
  wire n3173;
  wire [5:0] n3174;
  wire [3:0] n3175;
  wire n3177;
  wire n3178;
  wire [5:0] n3179;
  wire [5:0] n3180;
  wire [5:0] n3181;
  wire [5:0] n3182;
  wire [5:0] n3183;
  wire [5:0] n3184;
  wire [5:0] n3185;
  wire [3:0] n3186;
  wire n3188;
  wire n3189;
  wire n3190;
  wire n3191;
  wire [4:0] n3192;
  wire n3194;
  wire n3195;
  wire n3196;
  wire n3197;
  wire n3198;
  wire n3199;
  wire n3200;
  wire n3201;
  wire n3202;
  wire [3:0] n3203;
  wire n3205;
  wire n3206;
  wire [4:0] n3207;
  wire n3209;
  wire n3210;
  wire n3211;
  wire n3212;
  wire n3214;
  wire n3216;
  wire n3218;
  wire n3220;
  wire [1:0] n3221;
  wire n3223;
  wire [5:0] n3224;
  wire n3226;
  wire [5:0] n3227;
  wire n3229;
  wire [5:0] n3230;
  wire n3232;
  wire [3:0] n3233;
  reg [5:0] n3234;
  wire n3235;
  wire [1:0] n3236;
  wire n3238;
  wire [5:0] n3239;
  wire [5:0] n3240;
  wire [5:0] n3241;
  wire n3242;
  wire n3243;
  wire n3244;
  wire [1:0] n3246;
  wire [5:0] n3247;
  wire n3249;
  wire n3250;
  wire n3251;
  wire n3252;
  wire n3253;
  wire [1:0] n3254;
  wire n3256;
  wire n3257;
  wire n3258;
  wire [2:0] n3259;
  wire [3:0] n3261;
  wire [2:0] n3262;
  wire [3:0] n3264;
  wire [2:0] n3265;
  wire [3:0] n3267;
  wire n3269;
  wire [2:0] n3270;
  wire [3:0] n3272;
  wire [2:0] n3273;
  wire [3:0] n3275;
  wire [2:0] n3276;
  wire [3:0] n3278;
  wire n3280;
  wire [2:0] n3281;
  wire [3:0] n3283;
  wire [3:0] n3285;
  wire [2:0] n3286;
  wire [3:0] n3288;
  wire [3:0] n3290;
  wire [2:0] n3291;
  wire [3:0] n3293;
  wire [3:0] n3295;
  wire n3297;
  wire [2:0] n3298;
  reg [3:0] n3300;
  reg [3:0] n3302;
  reg [3:0] n3304;
  wire [3:0] n3306;
  wire [3:0] n3308;
  wire [3:0] n3310;
  wire n3312;
  wire [3:0] n3313;
  reg n3314;
  reg [5:0] n3315;
  reg [8:0] n3316;
  reg [8:0] n3317;
  reg [8:0] n3318;
  reg [1:0] n3319;
  reg [3:0] n3320;
  reg [3:0] n3321;
  reg [3:0] n3322;
  reg [5:0] n3324;
  reg [8:0] n3325;
  wire n3326;
  wire [5:0] n3327;
  wire [8:0] n3329;
  wire [8:0] n3331;
  wire [8:0] n3332;
  wire [1:0] n3333;
  wire [3:0] n3334;
  wire [3:0] n3335;
  wire [3:0] n3336;
  wire [5:0] n3338;
  wire [8:0] n3339;
  wire n3355;
  wire n3357;
  wire n3358;
  wire n3360;
  wire n3362;
  wire n3363;
  wire n3364;
  wire n3366;
  wire [8:0] n3368;
  wire [8:0] n3370;
  wire n3371;
  wire n3373;
  reg [10:0] n3382_vs_start_delay;
  reg [10:0] n3382_vs_end_delay;
  reg n3382_vs_delay_active;
  wire n3388;
  wire n3389;
  wire n3390;
  wire n3391;
  wire n3392;
  wire n3393;
  wire n3394;
  wire [10:0] n3396;
  wire n3398;
  wire [31:0] n3399;
  wire n3401;
  wire [31:0] n3402;
  wire [31:0] n3404;
  wire [10:0] n3405;
  wire n3407;
  wire [10:0] n3408;
  wire [10:0] n3410;
  wire n3412;
  wire [31:0] n3413;
  wire n3415;
  wire [31:0] n3416;
  wire [31:0] n3418;
  wire [10:0] n3419;
  wire n3421;
  wire [10:0] n3422;
  wire n3423;
  wire [10:0] n3424;
  wire [10:0] n3425;
  wire n3426;
  wire n3433;
  wire n3434;
  wire n3435;
  wire [1:0] n3436;
  wire [8:0] n3438;
  reg n3440_v30prev;
  wire n3445;
  wire n3446;
  wire n3447;
  wire n3448;
  wire n3449;
  wire n3450;
  wire n3451;
  wire n3452;
  wire n3453;
  wire n3455;
  wire n3456;
  wire n3458;
  wire n3459;
  wire n3462;
  wire n3463;
  wire [8:0] n3464;
  wire [8:0] n3466;
  wire n3467;
  wire n3470;
  wire n3471;
  wire n3474;
  wire n3475;
  wire n3476;
  wire n3479;
  wire n3481;
  wire n3484;
  wire n3495;
  wire n3496;
  wire n3497;
  wire n3498;
  wire n3501;
  wire n3503;
  wire n3504;
  wire n3505;
  wire n3506;
  wire n3510;
  wire n3512;
  wire n3514;
  wire [1:0] n3515;
  wire n3517;
  wire [1:0] n3518;
  wire [1:0] n3520;
  wire [1:0] n3521;
  wire [1:0] n3522;
  wire [1:0] n3523;
  wire n3525;
  wire [1:0] n3526;
  wire [1:0] n3528;
  wire [1:0] n3529;
  wire [1:0] n3530;
  wire [1:0] n3531;
  wire n3533;
  wire [1:0] n3534;
  wire [1:0] n3536;
  wire [1:0] n3537;
  wire [1:0] n3538;
  wire [1:0] n3539;
  wire n3541;
  wire [1:0] n3542;
  wire [1:0] n3544;
  wire [1:0] n3545;
  wire [1:0] n3546;
  wire [7:0] n3547;
  wire [7:0] n3548;
  wire n3550;
  wire n3551;
  wire n3552;
  wire n3553;
  wire [2:0] n3554;
  wire n3556;
  wire n3557;
  wire n3559;
  wire n3560;
  wire n3561;
  wire [1:0] n3564;
  wire [1:0] n3569;
  wire [1:0] n3574;
  wire [3:0] n3576;
  wire [1:0] n3580;
  wire [1:0] n3585;
  wire [2:0] n3587;
  wire [16:0] n3588;
  wire [16:0] n3589;
  wire n3591;
  wire [67:0] n3592;
  wire [63:0] n3593;
  wire [15:0] n3594;
  wire [7:0] n3595;
  wire [1:0] n3596;
  wire [2:0] n3597;
  wire [16:0] n3598;
  wire [2:0] n3599;
  wire n3601;
  wire [2:0] n3602;
  wire [2:0] n3603;
  wire [13:0] n3604;
  wire [16:0] n3605;
  wire n3606;
  wire n3607;
  wire n3608;
  wire n3609;
  wire n3610;
  wire n3611;
  wire n3613;
  wire n3615;
  wire n3617;
  wire n3619;
  wire n3620;
  wire n3621;
  wire n3622;
  wire n3623;
  wire n3624;
  wire n3625;
  wire n3626;
  wire n3627;
  wire n3628;
  wire n3629;
  wire n3630;
  wire n3631;
  wire [1:0] n3632;
  wire [1:0] n3633;
  wire n3635;
  wire [4:0] n3636;
  wire n3638;
  wire n3639;
  wire [4:0] n3640;
  wire [4:0] n3643;
  wire [7:0] n3645;
  wire [255:0] n3647;
  wire [13:0] n3648;
  wire n3650;
  wire n3652;
  wire [1:0] n3653;
  wire [1:0] n3654;
  wire [13:0] n3655;
  wire [13:0] n3656;
  wire n3657;
  wire [255:0] n3658;
  wire n3660;
  wire [3:0] n3661;
  wire [1:0] n3662;
  wire [1:0] n3663;
  wire [1:0] n3664;
  wire [1:0] n3665;
  wire [1:0] n3666;
  wire [1:0] n3667;
  wire [1:0] n3668;
  wire [13:0] n3669;
  wire [13:0] n3670;
  wire [2:0] n3671;
  wire [2:0] n3672;
  wire [2:0] n3673;
  wire n3674;
  wire n3675;
  wire n3676;
  wire [2:0] n3677;
  wire n3679;
  wire [15:0] n3683;
  wire n3684;
  wire [255:0] n3685;
  wire n3686;
  wire [5:0] n3687;
  wire [5:0] n3688;
  wire [15:0] n3689;
  wire [16:0] n3690;
  wire [16:0] n3691;
  wire n3692;
  wire n3693;
  wire n3694;
  wire n3695;
  wire n3697;
  wire [255:0] n3698;
  wire n3700;
  wire [5:0] n3701;
  wire n3702;
  wire n3703;
  wire n3704;
  wire n3705;
  wire n3706;
  wire n3707;
  wire [15:0] n3708;
  wire [16:0] n3709;
  wire n3710;
  wire n3711;
  wire n3712;
  wire [2:0] n3713;
  wire n3715;
  wire n3717;
  wire n3719;
  wire n3720;
  wire n3722;
  wire n3723;
  wire n3725;
  wire n3726;
  wire [3:0] n3727;
  wire n3729;
  wire [15:0] n3730;
  wire [3:0] n3731;
  wire n3734;
  wire n3736;
  wire [15:0] n3737;
  wire n3738;
  wire n3739;
  wire [2:0] n3740;
  wire n3742;
  wire [1:0] n3743;
  wire n3745;
  wire n3746;
  wire n3748;
  wire [15:0] n3750;
  wire n3752;
  wire [15:0] n3753;
  wire n3755;
  wire [15:0] n3756;
  wire n3758;
  wire n3761;
  wire n3764;
  wire n3765;
  wire [15:0] n3766;
  wire n3768;
  wire n3770;
  wire n3772;
  wire n3773;
  wire n3774;
  wire n3775;
  wire n3776;
  wire [15:0] n3777;
  wire [255:0] n3778;
  wire n3779;
  wire [5:0] n3780;
  wire n3781;
  wire n3782;
  wire n3783;
  wire n3784;
  wire n3785;
  wire n3786;
  wire n3788;
  wire n3790;
  wire [15:0] n3791;
  wire [3:0] n3792;
  wire n3793;
  wire [16:0] n3794;
  wire n3795;
  wire n3796;
  wire n3797;
  wire n3798;
  wire n3799;
  wire [15:0] n3800;
  wire n3801;
  wire n3802;
  wire n3803;
  wire n3804;
  wire n3805;
  wire n3806;
  wire n3807;
  wire n3808;
  wire n3809;
  wire n3811;
  wire n3813;
  wire n3814;
  wire [3:0] n3815;
  wire n3816;
  wire n3817;
  wire n3818;
  wire n3819;
  wire n3820;
  wire n3821;
  wire n3823;
  wire [15:0] n3824;
  wire [255:0] n3825;
  wire n3826;
  wire [5:0] n3827;
  wire [67:0] n3828;
  wire [63:0] n3829;
  wire [15:0] n3830;
  wire [7:0] n3831;
  wire [1:0] n3832;
  wire [2:0] n3833;
  wire n3835;
  wire n3838;
  wire [15:0] n3840;
  wire [3:0] n3841;
  wire n3842;
  wire [16:0] n3843;
  wire n3844;
  wire n3845;
  wire n3846;
  wire n3847;
  wire [3:0] n3848;
  wire n3850;
  wire n3851;
  wire n3854;
  wire n3857;
  wire n3858;
  wire n3859;
  wire n3860;
  wire n3861;
  wire n3862;
  wire n3863;
  wire n3864;
  wire [1:0] n3867;
  wire n3871;
  wire n3872;
  wire n3873;
  wire n3875;
  wire n3877;
  wire [1:0] n3878;
  reg [3:0] n3882;
  wire [3:0] n3883;
  wire [3:0] n3885;
  wire [3:0] n3886;
  wire n3888;
  wire [1:0] n3891;
  wire [1:0] n3896;
  wire [1:0] n3900;
  wire [2:0] n3902;
  wire [1:0] n3905;
  wire n3909;
  wire n3911;
  wire n3912;
  wire n3914;
  wire n3916;
  wire [2:0] n3917;
  reg n3918;
  reg [3:0] n3923;
  wire n3925;
  wire n3926;
  wire [15:0] n3927;
  wire n3928;
  wire n3929;
  wire n3930;
  wire [7:0] n3931;
  wire [7:0] n3932;
  wire [15:0] n3933;
  wire [15:0] n3934;
  wire n3936;
  wire n3937;
  wire [3:0] n3939;
  wire n3941;
  wire [5:0] n3942;
  wire [2:0] n3943;
  wire [2:0] n3944;
  wire [5:0] n3945;
  wire [2:0] n3946;
  wire [8:0] n3947;
  wire n3949;
  wire [5:0] n3950;
  wire n3952;
  wire n3953;
  wire n3954;
  wire [4:0] n3955;
  wire [10:0] n3956;
  wire [4:0] n3957;
  wire [10:0] n3958;
  wire [4:0] n3959;
  wire [10:0] n3960;
  wire n3962;
  wire [4:0] n3963;
  wire [10:0] n3964;
  wire n3966;
  wire n3967;
  wire n3968;
  wire n3969;
  wire [4:0] n3970;
  wire [10:0] n3971;
  wire n3972;
  wire n3974;
  wire n3976;
  wire n3978;
  wire n3979;
  wire [14:0] n3980;
  wire [15:0] n3982;
  wire n3984;
  wire n3985;
  wire n3987;
  wire n3988;
  wire n3989;
  wire [1:0] n3992;
  wire [7:0] n3995;
  wire [15:0] n3996;
  wire [1:0] n3999;
  wire [7:0] n4002;
  wire [15:0] n4003;
  wire [15:0] n4004;
  wire [15:0] n4005;
  wire [16:0] n4006;
  wire [16:0] n4007;
  wire [3:0] n4009;
  wire [15:0] n4010;
  wire n4012;
  wire [16:0] n4013;
  wire n4015;
  wire [5:0] n4016;
  wire n4018;
  wire n4020;
  wire [2:0] n4021;
  wire [2:0] n4022;
  wire [2:0] n4023;
  wire [1:0] n4026;
  wire [1:0] n4031;
  wire [1:0] n4036;
  wire [1:0] n4041;
  wire [16:0] n4044;
  wire [16:0] n4045;
  wire n4047;
  wire [4:0] n4048;
  wire [4:0] n4049;
  wire n4051;
  wire n4053;
  wire [5:0] n4054;
  wire n4056;
  wire n4057;
  wire n4058;
  wire [1:0] n4061;
  wire [15:0] n4064;
  wire [1:0] n4067;
  wire [15:0] n4070;
  wire [15:0] n4071;
  wire n4072;
  wire n4073;
  wire [1:0] n4076;
  wire [15:0] n4079;
  wire [1:0] n4082;
  wire [15:0] n4085;
  wire [15:0] n4086;
  wire [15:0] n4087;
  wire [16:0] n4088;
  wire [16:0] n4089;
  wire n4091;
  wire [14:0] n4092;
  reg [5:0] n4093;
  reg [8:0] n4094;
  reg n4096;
  reg [4:0] n4097;
  reg [10:0] n4098;
  reg n4100;
  reg [4:0] n4101;
  reg [10:0] n4102;
  reg n4104;
  reg [1:0] n4105;
  reg [2:0] n4106;
  reg n4107;
  reg [3:0] n4119;
  reg n4120;
  reg [15:0] n4121;
  reg [15:0] n4122;
  reg n4125;
  reg n4128;
  reg n4131;
  reg [16:0] n4132;
  reg [15:0] n4133;
  wire n4134;
  wire n4135;
  wire n4136;
  reg n4137;
  wire [2:0] n4138;
  wire [2:0] n4139;
  wire [2:0] n4140;
  reg [2:0] n4141;
  wire n4142;
  wire n4143;
  wire n4144;
  reg n4145;
  wire [2:0] n4146;
  wire [2:0] n4147;
  wire [2:0] n4148;
  reg [2:0] n4149;
  wire n4150;
  wire n4151;
  wire n4152;
  reg n4153;
  wire [2:0] n4154;
  wire [2:0] n4155;
  wire [2:0] n4156;
  reg [2:0] n4157;
  wire [3:0] n4158;
  wire [3:0] n4159;
  wire [3:0] n4160;
  reg [3:0] n4161;
  reg n4164;
  reg [16:0] n4165;
  reg n4166;
  wire n4167;
  wire n4168;
  wire [3:0] n4169;
  wire n4171;
  wire [3:0] n4172;
  wire n4174;
  wire n4175;
  wire [1:0] n4178;
  wire [15:0] n4181;
  wire n4184;
  wire n4185;
  wire [4:0] n4187;
  wire [4:0] n4189;
  wire [4:0] n4191;
  wire n4193;
  wire [7:0] n4194;
  wire [7:0] n4195;
  wire [15:0] n4196;
  wire [7:0] n4197;
  wire [7:0] n4198;
  wire [15:0] n4199;
  wire n4201;
  wire n4203;
  wire n4204;
  wire n4205;
  wire n4206;
  wire [3:0] n4207;
  wire n4209;
  wire n4211;
  wire n4213;
  wire [2:0] n4214;
  reg [4:0] n4219;
  wire [4:0] n4220;
  wire n4222;
  wire n4223;
  wire n4224;
  wire [5:0] n4225;
  wire [2:0] n4226;
  wire [2:0] n4227;
  wire [5:0] n4228;
  wire [2:0] n4229;
  wire [8:0] n4230;
  wire [5:0] n4231;
  wire [8:0] n4232;
  wire n4234;
  wire [4:0] n4236;
  wire n4238;
  wire n4239;
  wire n4240;
  wire [5:0] n4241;
  wire n4243;
  wire n4244;
  wire n4245;
  wire [4:0] n4246;
  wire [10:0] n4247;
  wire [4:0] n4248;
  wire [10:0] n4249;
  wire [4:0] n4250;
  wire [10:0] n4251;
  wire n4253;
  wire [4:0] n4254;
  wire [10:0] n4255;
  wire n4257;
  wire n4258;
  wire n4259;
  wire n4260;
  wire [4:0] n4261;
  wire [10:0] n4262;
  wire n4263;
  wire n4264;
  wire n4265;
  wire n4266;
  wire n4267;
  wire n4268;
  wire n4269;
  wire [4:0] n4271;
  wire n4273;
  wire n4274;
  wire n4275;
  wire n4276;
  wire [14:0] n4277;
  wire [15:0] n4279;
  wire [7:0] n4280;
  wire [7:0] n4281;
  wire [15:0] n4282;
  wire n4283;
  wire n4284;
  wire n4287;
  wire n4290;
  wire [4:0] n4292;
  wire n4293;
  wire [15:0] n4294;
  wire [15:0] n4295;
  wire n4297;
  wire n4298;
  wire n4299;
  wire n4301;
  wire n4302;
  wire [4:0] n4304;
  wire n4306;
  wire [16:0] n4307;
  wire [16:0] n4308;
  wire [15:0] n4309;
  wire [15:0] n4310;
  wire [15:0] n4312;
  wire n4314;
  wire [7:0] n4315;
  wire [7:0] n4316;
  wire [7:0] n4317;
  wire [7:0] n4318;
  wire n4320;
  wire [4:0] n4323;
  wire n4325;
  wire n4327;
  wire [7:0] n4328;
  wire [7:0] n4329;
  wire [15:0] n4330;
  wire [7:0] n4331;
  wire [7:0] n4332;
  wire [15:0] n4333;
  wire n4335;
  wire n4336;
  wire [14:0] n4337;
  wire [15:0] n4339;
  wire n4341;
  wire n4342;
  wire [4:0] n4344;
  wire n4346;
  wire n4347;
  wire [14:0] n4348;
  wire [15:0] n4350;
  wire n4351;
  wire n4352;
  wire [7:0] n4353;
  wire [7:0] n4354;
  wire [15:0] n4355;
  wire [7:0] n4356;
  wire [7:0] n4357;
  wire [15:0] n4358;
  wire [15:0] n4359;
  wire n4360;
  wire n4361;
  wire n4364;
  wire n4367;
  wire n4369;
  wire n4370;
  wire [16:0] n4371;
  wire [16:0] n4372;
  wire [15:0] n4374;
  wire [15:0] n4376;
  wire [4:0] n4378;
  wire [16:0] n4379;
  wire [15:0] n4380;
  wire [15:0] n4381;
  wire n4383;
  wire [7:0] n4384;
  wire [7:0] n4385;
  wire [7:0] n4386;
  wire [7:0] n4387;
  wire n4389;
  wire [4:0] n4392;
  wire n4394;
  wire n4396;
  wire [7:0] n4397;
  wire [7:0] n4398;
  wire [15:0] n4399;
  wire [7:0] n4400;
  wire [7:0] n4401;
  wire [15:0] n4402;
  wire n4404;
  wire n4405;
  wire n4407;
  wire n4409;
  wire n4411;
  wire n4412;
  wire [6:0] n4413;
  wire [22:0] n4414;
  wire [4:0] n4416;
  wire [22:0] n4417;
  wire n4419;
  wire [1:0] n4421;
  wire n4422;
  wire n4423;
  wire n4424;
  wire [1:0] n4425;
  wire n4426;
  wire n4427;
  wire n4428;
  wire [1:0] n4429;
  wire n4431;
  wire n4432;
  wire n4433;
  wire n4434;
  wire [15:0] n4435;
  wire n4436;
  wire n4438;
  wire n4439;
  wire [1:0] n4442;
  wire [1:0] n4447;
  wire [1:0] n4452;
  wire [63:0] n4455;
  wire [1:0] n4458;
  wire [3:0] n4460;
  wire [1:0] n4464;
  wire [1:0] n4469;
  wire [2:0] n4471;
  wire [16:0] n4472;
  wire [16:0] n4473;
  wire [15:0] n4475;
  wire [15:0] n4477;
  wire [67:0] n4478;
  wire [63:0] n4479;
  wire [15:0] n4480;
  wire [7:0] n4481;
  wire [1:0] n4482;
  wire [2:0] n4483;
  wire [4:0] n4485;
  wire [16:0] n4486;
  wire [15:0] n4487;
  wire [15:0] n4488;
  wire n4489;
  wire n4490;
  wire n4491;
  wire n4492;
  wire n4493;
  wire n4494;
  wire n4495;
  wire n4496;
  wire n4497;
  wire n4499;
  wire n4500;
  wire n4501;
  wire n4503;
  wire [7:0] n4504;
  wire [7:0] n4505;
  wire [7:0] n4506;
  wire [7:0] n4507;
  wire n4509;
  wire [6:0] n4510;
  wire [22:0] n4511;
  wire [4:0] n4513;
  wire [22:0] n4514;
  wire n4516;
  wire [4:0] n4518;
  wire [22:0] n4519;
  wire n4520;
  wire [1:0] n4522;
  wire n4524;
  wire [1:0] n4526;
  wire n4528;
  wire [4:0] n4530;
  wire n4532;
  wire n4534;
  wire n4535;
  wire n4536;
  wire [1:0] n4537;
  wire n4538;
  wire n4540;
  wire [19:0] n4541;
  reg n4542;
  reg [5:0] n4543;
  reg [8:0] n4544;
  reg n4545;
  reg [4:0] n4546;
  reg [10:0] n4547;
  reg n4549;
  reg [4:0] n4550;
  reg [10:0] n4551;
  reg n4553;
  wire [7:0] n4554;
  reg [7:0] n4555;
  wire [7:0] n4556;
  reg [7:0] n4557;
  wire [7:0] n4558;
  reg [7:0] n4559;
  wire [7:0] n4560;
  reg [7:0] n4561;
  wire [71:0] n4563;
  wire [151:0] n4566;
  reg [67:0] n4567;
  reg [63:0] n4568;
  reg [15:0] n4569;
  reg [7:0] n4570;
  reg [1:0] n4571;
  reg [2:0] n4572;
  reg [4:0] n4579;
  reg n4580;
  reg [15:0] n4581;
  reg [15:0] n4582;
  reg n4585;
  reg n4587;
  reg n4589;
  reg [16:0] n4590;
  reg [15:0] n4591;
  reg [22:0] n4592;
  reg n4593;
  reg n4594;
  reg n4595;
  reg n4596;
  reg [15:0] n4597;
  reg [15:0] n4598;
  reg [1:0] n4600;
  reg n4601;
  wire [255:0] n4614;
  wire [15:0] n4640;
  wire n4744;
  wire n4746;
  wire n4747;
  wire n4749;
  wire n4750;
  wire n4752;
  wire n4753;
  wire n4754;
  wire n4756;
  wire n4757;
  wire n4758;
  wire n4759;
  wire n4761;
  wire n4763;
  wire n4765;
  wire n4780;
  wire n4782;
  wire n4785;
  wire n4792;
  wire n4794;
  wire n4797;
  wire n4804;
  wire n4806;
  wire n4809;
  wire n4816;
  wire n4819;
  wire n4821;
  wire n4828;
  wire n4831;
  wire n4833;
  wire n4840;
  wire n4843;
  wire n4845;
  reg n4859;
  reg n4860;
  wire n4861;
  reg n4862;
  wire n4863;
  reg n4864;
  wire n4865;
  reg n4866;
  reg n4867;
  reg n4868;
  reg n4869;
  wire n4870;
  wire n4871;
  wire [14:0] n4872;
  reg [14:0] n4873;
  wire n4874;
  reg n4875;
  wire n4876;
  wire [5:0] n4877;
  reg [5:0] n4878;
  reg [5:0] n4879;
  wire n4880;
  wire [8:0] n4881;
  reg [8:0] n4882;
  wire n4883;
  wire n4884;
  reg n4885;
  wire n4886;
  wire [4:0] n4887;
  reg [4:0] n4888;
  wire n4889;
  wire [4:0] n4890;
  reg [4:0] n4891;
  wire n4892;
  wire [10:0] n4893;
  reg [10:0] n4894;
  wire n4895;
  wire n4896;
  reg n4897;
  wire n4898;
  wire [4:0] n4899;
  reg [4:0] n4900;
  wire n4901;
  wire [4:0] n4902;
  reg [4:0] n4903;
  wire n4904;
  wire [10:0] n4905;
  reg [10:0] n4906;
  wire n4907;
  wire n4908;
  reg n4909;
  reg n4910;
  reg [15:0] n4911;
  reg [255:0] n4912;
  reg n4913;
  reg [5:0] n4914;
  wire n4915;
  wire [67:0] n4916;
  reg [67:0] n4917;
  wire n4918;
  wire [63:0] n4919;
  reg [63:0] n4920;
  wire n4921;
  wire [15:0] n4922;
  reg [15:0] n4923;
  wire n4924;
  wire [7:0] n4925;
  reg [7:0] n4926;
  reg [1:0] n4927;
  reg [1:0] n4928;
  reg [2:0] n4929;
  wire n4930;
  reg n4931;
  reg n4932;
  reg n4933;
  reg n4934;
  reg n4935;
  wire n4936;
  reg n4937;
  wire n4938;
  reg n4939;
  wire n4940;
  reg n4941;
  wire n4942;
  reg n4943;
  reg n4944;
  reg n4945;
  reg n4946;
  reg n4947;
  reg n4948;
  reg n4949;
  reg n4950;
  reg n4951;
  reg n4952;
  wire n4953;
  wire n4954;
  wire [7:0] n4955;
  reg [7:0] n4956;
  wire n4957;
  reg n4958;
  reg n4959;
  reg n4960;
  reg n4961;
  reg n4962;
  reg n4963;
  reg n4964;
  reg n4965;
  reg n4966;
  reg n4967;
  wire n4968;
  wire [11:0] n4969;
  reg [11:0] n4970;
  wire n4971;
  wire n4972;
  reg n4973;
  wire n4974;
  wire [4:0] n4975;
  reg [4:0] n4976;
  wire n4977;
  wire n4978;
  reg n4979;
  wire n4980;
  wire n4981;
  reg n4982;
  wire n4983;
  wire [15:0] n4984;
  reg [15:0] n4985;
  reg [15:0] n4986;
  reg [3:0] n4987;
  reg [4:0] n4988;
  reg n4989;
  wire n4990;
  wire n4991;
  reg n4992;
  wire n4993;
  wire [15:0] n4994;
  reg [15:0] n4995;
  wire n4996;
  wire [15:0] n4997;
  reg [15:0] n4998;
  wire n4999;
  wire n5000;
  reg n5001;
  wire n5002;
  wire n5003;
  reg n5004;
  wire n5005;
  wire n5006;
  reg n5007;
  wire n5008;
  wire [16:0] n5009;
  reg [16:0] n5010;
  wire n5011;
  wire [15:0] n5012;
  reg [15:0] n5013;
  wire n5014;
  wire [15:0] n5015;
  reg [15:0] n5016;
  wire n5017;
  wire [3:0] n5018;
  reg [3:0] n5019;
  reg n5020;
  reg n5021;
  reg [16:0] n5022;
  wire n5023;
  wire n5024;
  wire [15:0] n5025;
  reg [15:0] n5026;
  wire n5027;
  wire [15:0] n5028;
  reg [15:0] n5029;
  reg n5030;
  reg [22:0] n5031;
  reg n5032;
  reg n5033;
  reg n5034;
  reg n5035;
  reg [15:0] n5036;
  reg [15:0] n5037;
  wire n5038;
  wire [1:0] n5039;
  reg [1:0] n5040;
  reg n5041;
  wire n5042;
  reg n5043;
  wire n5044;
  reg n5045;
  wire n5046;
  reg n5047;
  wire n5048;
  reg n5049;
  wire n5050;
  wire n5051;
  wire n5052;
  reg n5053;
  reg [3:0] n5054;
  wire [8:0] n5055;
  reg [8:0] n5056;
  wire [8:0] n5057;
  reg [8:0] n5058;
  wire n5059;
  reg n5060;
  wire [2:0] n5061;
  reg [2:0] n5062;
  wire n5063;
  reg n5064;
  wire n5065;
  wire n5066;
  wire [14:0] n5067;
  reg [14:0] n5068;
  wire n5069;
  wire n5070;
  wire [31:0] n5071;
  reg [31:0] n5072;
  reg n5073;
  reg [3:0] n5074;
  wire n5075;
  wire [8:0] n5076;
  reg [8:0] n5077;
  reg [8:0] n5078;
  wire n5079;
  wire [7:0] n5080;
  reg [7:0] n5081;
  wire n5082;
  wire n5083;
  reg n5084;
  wire n5085;
  wire [9:0] n5086;
  reg [9:0] n5087;
  wire n5088;
  wire [9:0] n5089;
  reg [9:0] n5090;
  wire n5091;
  wire [6:0] n5092;
  reg [6:0] n5093;
  wire n5094;
  wire [10:0] n5095;
  reg [10:0] n5096;
  wire n5097;
  wire n5098;
  reg n5099;
  wire n5100;
  wire [1:0] n5101;
  reg [1:0] n5102;
  wire n5103;
  wire n5104;
  reg n5105;
  wire n5106;
  wire [31:0] n5107;
  reg [31:0] n5108;
  wire n5109;
  wire [14:0] n5110;
  reg [14:0] n5111;
  wire n5112;
  wire n5113;
  wire [31:0] n5114;
  reg [31:0] n5115;
  reg n5116;
  reg n5117;
  wire n5118;
  wire [10:0] n5119;
  reg [10:0] n5120;
  wire n5121;
  wire [10:0] n5122;
  reg [10:0] n5123;
  wire n5124;
  wire n5125;
  reg n5126;
  reg n5127;
  reg [3:0] n5128;
  wire n5129;
  wire [8:0] n5130;
  reg [8:0] n5131;
  reg [8:0] n5132;
  wire n5133;
  wire [7:0] n5134;
  reg [7:0] n5135;
  wire n5136;
  wire n5137;
  reg n5138;
  wire n5139;
  wire [9:0] n5140;
  reg [9:0] n5141;
  wire n5142;
  wire [9:0] n5143;
  reg [9:0] n5144;
  wire n5145;
  wire [6:0] n5146;
  reg [6:0] n5147;
  wire n5148;
  wire [10:0] n5149;
  reg [10:0] n5150;
  wire n5151;
  wire n5152;
  reg n5153;
  wire n5154;
  wire [1:0] n5155;
  reg [1:0] n5156;
  wire n5157;
  wire n5158;
  reg n5159;
  wire n5160;
  wire [31:0] n5161;
  reg [31:0] n5162;
  wire n5163;
  wire [14:0] n5164;
  reg [14:0] n5165;
  wire n5166;
  wire n5167;
  wire [31:0] n5168;
  reg [31:0] n5169;
  reg n5170;
  reg n5171;
  wire n5172;
  wire [10:0] n5173;
  reg [10:0] n5174;
  wire n5175;
  wire [10:0] n5176;
  reg [10:0] n5177;
  wire n5178;
  wire n5179;
  reg n5180;
  wire n5181;
  wire n5182;
  reg n5183;
  wire n5184;
  wire n5185;
  reg n5186;
  reg n5187;
  wire n5188;
  wire n5189;
  wire n5190;

  wire [6:0] n5192;
  reg [6:0] n5193;
  wire n5194;
  wire n5195;
  wire [31:0] n5196;
  reg [31:0] n5197;
  wire n5198;
  wire n5199;
  wire [3:0] n5200;
  reg [3:0] n5201;
  reg [1:0] n5202;
  wire n5203;
  wire [5:0] n5204;
  reg [5:0] n5205;
  reg [5:0] n5206;
  wire n5207;
  wire [6:0] n5208;
  reg [6:0] n5209;
  wire n5210;
  wire n5211;
  reg n5212;
  wire n5213;
  wire [5:0] n5214;
  reg [5:0] n5215;
  reg [5:0] n5216;
  wire n5217;
  wire [34:0] n5218;
  reg [34:0] n5219;
  reg n5220;
  wire n5221;
  wire [8:0] n5222;
  reg [8:0] n5223;
  wire [8:0] n5224;
  reg [8:0] n5225;
  wire n5226;
  wire [8:0] n5227;
  reg [8:0] n5228;
  wire [8:0] n5229;
  reg [8:0] n5230;
  wire n5231;
  wire n5232;
  reg n5233;
  wire n5234;
  reg n5235;
  wire n5236;
  wire [6:0] n5237;
  reg [6:0] n5238;
  reg [8:0] n5239;
  wire [8:0] n5240;
  reg [8:0] n5241;
  wire [6:0] n5242;
  reg [6:0] n5243;
  wire n5244;
  reg n5245;
  reg [2:0] n5246;
  wire n5247;
  wire [8:0] n5248;
  reg [8:0] n5249;
  reg n5250;
  wire n5251;
  wire [6:0] n5252;
  reg [6:0] n5253;
  wire n5254;
  wire [6:0] n5255;
  reg [6:0] n5256;
  wire n5257;
  wire [6:0] n5258;
  reg [6:0] n5259;
  wire n5260;
  wire [5:0] n5261;
  reg [5:0] n5262;
  wire n5263;
  wire [8:0] n5264;
  reg [8:0] n5265;
  wire n5266;
  wire [1:0] n5267;
  reg [1:0] n5268;
  reg [6:0] n5269;
  reg [2:0] n5270;
  wire n5271;
  wire [8:0] n5272;
  reg [8:0] n5273;
  reg n5274;
  wire n5275;
  wire [14:0] n5276;
  reg [14:0] n5277;
  wire n5278;
  wire n5279;
  wire [31:0] n5280;
  reg [31:0] n5281;
  reg n5282;
  wire n5283;
  wire [5:0] n5284;
  reg [5:0] n5285;
  reg [6:0] n5286;
  reg [2:0] n5287;
  wire n5288;
  wire [14:0] n5289;
  reg [14:0] n5290;
  wire n5291;
  wire n5292;
  wire [31:0] n5293;
  reg [31:0] n5294;
  reg n5295;
  reg n5296;
  wire n5297;
  wire [8:0] n5298;
  reg [8:0] n5299;
  wire n5300;
  wire [5:0] n5301;
  reg [5:0] n5302;
  wire n5303;
  wire [6:0] n5304;
  reg [6:0] n5305;
  wire n5306;
  wire [1:0] n5307;
  reg [1:0] n5308;
  wire n5309;
  wire [1:0] n5310;
  reg [1:0] n5311;
  wire n5312;
  wire n5313;
  reg n5314;
  wire n5315;
  wire n5316;
  reg n5317;
  reg n5318;
  wire n5319;
  wire [4:0] n5320;
  reg [4:0] n5321;
  wire n5322;
  wire n5323;
  reg n5324;
  wire n5325;
  wire [1:0] n5326;
  reg [1:0] n5327;
  wire n5328;
  wire n5329;
  reg n5330;
  wire n5331;
  wire [8:0] n5332;
  reg [8:0] n5333;
  wire n5334;
  wire [14:0] n5335;
  reg [14:0] n5336;
  reg [1:0] n5337;
  reg [3:0] n5338;
  reg [3:0] n5339;
  reg [3:0] n5340;
  wire n5341;
  reg n5342;
  reg n5343;
  wire n5344;
  wire [15:0] n5345;
  reg [15:0] n5346;
  wire n5347;
  wire [10:0] n5348;
  reg [10:0] n5349;
  wire n5350;
  wire [9:0] n5351;
  reg [9:0] n5352;
  wire n5353;
  wire [15:0] n5354;
  reg [15:0] n5355;
  wire n5356;
  wire [10:0] n5357;
  reg [10:0] n5358;
  wire n5359;
  wire [9:0] n5360;
  reg [9:0] n5361;
  wire n5362;
  wire [3:0] n5363;
  reg [3:0] n5364;
  reg [5:0] n5365;
  reg [8:0] n5366;
  reg [10:0] n5367;
  reg [10:0] n5368;
  reg n5369;
  wire n5370;
  reg n5371;
  wire n5372;
  wire n5373;
  wire n5374;
  wire n5375;
  wire n5376;
  wire n5377;
  wire n5378;
  wire n5379;
  wire [16:0] n5380;
  wire [16:0] n5381;
  wire [16:0] n5382;
  wire [16:0] n5383;
  wire [16:0] n5384;
  wire [16:0] n5385;
  wire [16:0] n5386;
  wire [16:0] n5387;
  wire [67:0] n5388;
  wire n5389;
  wire n5390;
  wire n5391;
  wire n5392;
  wire n5393;
  wire n5394;
  wire n5395;
  wire n5396;
  wire [15:0] n5397;
  wire [15:0] n5398;
  wire [15:0] n5399;
  wire [15:0] n5400;
  wire [15:0] n5401;
  wire [15:0] n5402;
  wire [15:0] n5403;
  wire [15:0] n5404;
  wire [63:0] n5405;
  wire n5406;
  wire n5407;
  wire n5408;
  wire n5409;
  wire n5410;
  wire n5411;
  wire n5412;
  wire n5413;
  wire [3:0] n5414;
  wire [3:0] n5415;
  wire [3:0] n5416;
  wire [3:0] n5417;
  wire [3:0] n5418;
  wire [3:0] n5419;
  wire [3:0] n5420;
  wire [3:0] n5421;
  wire [15:0] n5422;
  wire n5423;
  wire n5424;
  wire n5425;
  wire n5426;
  wire n5427;
  wire n5428;
  wire n5429;
  wire n5430;
  wire [1:0] n5431;
  wire [1:0] n5432;
  wire [1:0] n5433;
  wire [1:0] n5434;
  wire [1:0] n5435;
  wire [1:0] n5436;
  wire [1:0] n5437;
  wire [1:0] n5438;
  wire [7:0] n5439;
  wire n5440;
  wire n5441;
  wire n5442;
  wire n5443;
  wire n5444;
  wire n5445;
  wire n5446;
  wire n5447;
  wire n5448;
  wire n5449;
  wire n5450;
  wire n5451;
  wire n5452;
  wire n5453;
  wire n5454;
  wire n5455;
  wire n5456;
  wire n5457;
  wire n5458;
  wire n5459;
  wire n5460;
  wire n5461;
  wire n5462;
  wire n5463;
  wire n5464;
  wire n5465;
  wire n5466;
  wire n5467;
  wire n5468;
  wire n5469;
  wire n5470;
  wire n5471;
  wire n5472;
  wire n5473;
  wire n5474;
  wire n5475;
  wire n5476;
  wire n5477;
  wire n5478;
  wire n5479;
  wire n5480;
  wire n5481;
  wire n5482;
  wire n5483;
  wire n5484;
  wire n5485;
  wire n5486;
  wire n5487;
  wire n5488;
  wire n5489;
  wire n5490;
  wire n5491;
  wire n5492;
  wire n5493;
  wire n5494;
  wire n5495;
  wire n5496;
  wire n5497;
  wire n5498;
  wire n5499;
  wire n5500;
  wire n5501;
  wire n5502;
  wire n5503;
  wire n5504;
  wire n5505;
  wire n5506;
  wire n5507;
  wire n5508;
  wire n5509;
  wire [7:0] n5510;
  wire [7:0] n5511;
  wire [7:0] n5512;
  wire [7:0] n5513;
  wire [7:0] n5514;
  wire [7:0] n5515;
  wire [7:0] n5516;
  wire [7:0] n5517;
  wire [7:0] n5518;
  wire [7:0] n5519;
  wire [7:0] n5520;
  wire [7:0] n5521;
  wire [7:0] n5522;
  wire [7:0] n5523;
  wire [7:0] n5524;
  wire [7:0] n5525;
  wire [7:0] n5526;
  wire [7:0] n5527;
  wire [7:0] n5528;
  wire [7:0] n5529;
  wire [7:0] n5530;
  wire [7:0] n5531;
  wire [7:0] n5532;
  wire [7:0] n5533;
  wire [7:0] n5534;
  wire [7:0] n5535;
  wire [7:0] n5536;
  wire [7:0] n5537;
  wire [7:0] n5538;
  wire [7:0] n5539;
  wire [7:0] n5540;
  wire [7:0] n5541;
  wire [7:0] n5542;
  wire [7:0] n5543;
  wire [7:0] n5544;
  wire [7:0] n5545;
  wire [7:0] n5546;
  wire [7:0] n5547;
  wire [7:0] n5548;
  wire [7:0] n5549;
  wire [7:0] n5550;
  wire [7:0] n5551;
  wire [7:0] n5552;
  wire [7:0] n5553;
  wire [7:0] n5554;
  wire [7:0] n5555;
  wire [7:0] n5556;
  wire [7:0] n5557;
  wire [7:0] n5558;
  wire [7:0] n5559;
  wire [7:0] n5560;
  wire [7:0] n5561;
  wire [7:0] n5562;
  wire [7:0] n5563;
  wire [7:0] n5564;
  wire [7:0] n5565;
  wire [7:0] n5566;
  wire [7:0] n5567;
  wire [7:0] n5568;
  wire [7:0] n5569;
  wire [7:0] n5570;
  wire [7:0] n5571;
  wire [7:0] n5572;
  wire [7:0] n5573;
  wire [255:0] n5574;
  wire [1:0] n5575;
  wire [16:0] n5576;
  wire [15:0] n5577;
  wire [3:0] n5578;
  wire [55:0] n5579;
  wire [63:0] n5581;
  wire [15:0] n5582;
  wire [7:0] n5583;
  wire [55:0] n5584;
  wire [63:0] n5586;
  wire [15:0] n5587;
  wire [7:0] n5588;
  wire [51:0] n5589;
  wire [63:0] n5591;
  wire [15:0] n5592;
  wire [3:0] n5593;
  wire [55:0] n5594;
  wire [63:0] n5596;
  wire [15:0] n5597;
  wire n5598;
  wire [59:0] n5599;
  wire [63:0] n5601;
  wire [15:0] n5602;
  wire n5603;
  wire [15:0] n5604;
  wire n5605;
  wire [52:0] n5606;
  wire [63:0] n5608;
  wire [15:0] n5609;
  wire [4:0] n5610;
  wire [52:0] n5611;
  wire [63:0] n5613;
  wire [15:0] n5614;
  wire [4:0] n5615;
  wire [52:0] n5616;
  wire [63:0] n5618;
  wire [15:0] n5619;
  wire [4:0] n5620;
  wire [52:0] n5621;
  wire [63:0] n5623;
  wire [15:0] n5624;
  wire [4:0] n5625;
  wire [15:0] n5626;
  wire n5627;
  wire n5628;
  wire n5629;
  wire n5630;
  wire n5631;
  wire n5632;
  wire n5633;
  wire n5634;
  wire [16:0] n5635;
  wire [16:0] n5636;
  wire [16:0] n5637;
  wire [16:0] n5638;
  wire [16:0] n5639;
  wire [16:0] n5640;
  wire [16:0] n5641;
  wire [16:0] n5642;
  wire [67:0] n5643;
  wire n5644;
  wire n5645;
  wire n5646;
  wire n5647;
  wire n5648;
  wire n5649;
  wire n5650;
  wire n5651;
  wire [15:0] n5652;
  wire [15:0] n5653;
  wire [15:0] n5654;
  wire [15:0] n5655;
  wire [15:0] n5656;
  wire [15:0] n5657;
  wire [15:0] n5658;
  wire [15:0] n5659;
  wire [63:0] n5660;
  wire n5661;
  wire n5662;
  wire n5663;
  wire n5664;
  wire n5665;
  wire n5666;
  wire n5667;
  wire n5668;
  wire [15:0] n5669;
  wire [15:0] n5670;
  wire [15:0] n5671;
  wire [15:0] n5672;
  wire [15:0] n5673;
  wire [15:0] n5674;
  wire [15:0] n5675;
  wire [15:0] n5676;
  wire [63:0] n5677;
  wire n5678;
  wire n5679;
  wire n5680;
  wire n5681;
  wire n5682;
  wire n5683;
  wire n5684;
  wire n5685;
  wire [3:0] n5686;
  wire [3:0] n5687;
  wire [3:0] n5688;
  wire [3:0] n5689;
  wire [3:0] n5690;
  wire [3:0] n5691;
  wire [3:0] n5692;
  wire [3:0] n5693;
  wire [15:0] n5694;
  wire n5695;
  wire n5696;
  wire n5697;
  wire n5698;
  wire n5699;
  wire n5700;
  wire n5701;
  wire n5702;
  wire [1:0] n5703;
  wire [1:0] n5704;
  wire [1:0] n5705;
  wire [1:0] n5706;
  wire [1:0] n5707;
  wire [1:0] n5708;
  wire [1:0] n5709;
  wire [1:0] n5710;
  wire [7:0] n5711;
  assign DO = ff_do; //(module output)
  assign DTACK_N = ff_dtack_n; //(module output)
  assign vram_req = dt_vram_sel; //(module output)
  assign vram_we = n370; //(module output)
  assign vram_a = n384; //(module output)
  assign vram_d = n366; //(module output)
  assign vram_u_n = n376; //(module output)
  assign vram_l_n = n381; //(module output)
  assign vram32_req = n156; //(module output)
  assign vram32_a = n163; //(module output)
  assign EXINT = exint_ff; //(module output)
  assign HINT = hint_ff; //(module output)
  assign VINT_TG68 = vint_tg68_ff; //(module output)
  assign VINT_T80 = vint_t80_ff; //(module output)
  assign BR_N = n4859; //(module output)
  assign BGACK_N = bgack_n_reg; //(module output)
  assign VBUS_ADDR = ff_vbus_addr; //(module output)
  assign VBUS_SEL = ff_vbus_sel; //(module output)
  assign CE_PIX = n4860; //(module output)
  assign FIELD_OUT = n4862; //(module output)
  assign INTERLACE = n3435; //(module output)
  assign RESOLUTION = n3436; //(module output)
  assign HBL = n4864; //(module output)
  assign VBL = n4866; //(module output)
  assign R = ff_r; //(module output)
  assign G = ff_g; //(module output)
  assign B = ff_b; //(module output)
  assign HS = n4867; //(module output)
  assign VS = n4868; //(module output)
  assign TRANSP_DETECT = n4869; //(module output)
  /*# vdp:125:8 */
  assign vram_a_reg = dt_vram_addr; // (signal)
  /*# vdp:126:8 */
  assign vram32_a_reg = n4873; // (signal)
  /*# vdp:127:8 */
  assign vram32_a_next = n255; // (signal)
  /*# vdp:129:8 */
  assign vram32_req_reg = n4875; // (signal)
  /*# vdp:133:8 */
  assign cram_addr_a = n4878; // (signal)
  /*# vdp:134:8 */
  assign cram_addr_b = n4879; // (signal)
  /*# vdp:135:8 */
  assign cram_d_a = n4882; // (signal)
  /*# vdp:136:8 */
  assign cram_we_a = n4885; // (signal)
  /*# vdp:137:8 */
  assign cram_we_b = 1'b0; // (signal)
  /*# vdp:140:8 */
  assign cram_data = n73; // (signal)
  /*# vdp:142:8 */
  assign vsram0_addr_a = n4888; // (signal)
  /*# vdp:143:8 */
  assign vsram0_addr_b = n4891; // (signal)
  /*# vdp:144:8 */
  assign vsram0_d_a = n4894; // (signal)
  /*# vdp:145:8 */
  assign vsram0_we_a = n4897; // (signal)
  /*# vdp:146:8 */
  assign vsram0_we_b = 1'b0; // (signal)
  /*# vdp:150:8 */
  assign vsram1_addr_a = n4900; // (signal)
  /*# vdp:151:8 */
  assign vsram1_addr_b = n4903; // (signal)
  /*# vdp:152:8 */
  assign vsram1_d_a = n4906; // (signal)
  /*# vdp:153:8 */
  assign vsram1_we_a = n4909; // (signal)
  /*# vdp:154:8 */
  assign vsram1_we_b = 1'b0; // (signal)
  /*# vdp:161:8 */
  assign ff_dtack_n = n4910; // (signal)
  /*# vdp:162:8 */
  assign ff_do = n4911; // (signal)
  /*# vdp:165:8 */
  assign \reg  = n4912; // (signal)
  /*# vdp:166:8 */
  assign pending = n4913; // (signal)
  /*# vdp:167:8 */
  assign code = n4914; // (signal)
  /*# vdp:170:8 */
  assign fifo_addr = n4917; // (signal)
  /*# vdp:172:8 */
  assign fifo_data = n4920; // (signal)
  /*# vdp:174:8 */
  assign fifo_code = n4923; // (signal)
  /*# vdp:176:8 */
  assign fifo_delay = n4926; // (signal)
  /*# vdp:177:8 */
  assign fifo_wr_pos = n4927; // (signal)
  /*# vdp:178:8 */
  assign fifo_rd_pos = n4928; // (signal)
  /*# vdp:179:8 */
  assign fifo_queue = n4929; // (signal)
  /*# vdp:180:8 */
  assign fifo_empty = n3498; // (signal)
  /*# vdp:181:8 */
  assign fifo_full = n3506; // (signal)
  /*# vdp:182:8 */
  assign refresh_slot = n2568; // (signal)
  /*# vdp:183:8 */
  assign refresh_flag = n4931; // (signal)
  /*# vdp:184:8 */
  assign refresh_en = n4932; // (signal)
  /*# vdp:185:8 */
  assign fifo_en = n4933; // (signal)
  /*# vdp:186:8 */
  assign fifo_partial = n4934; // (signal)
  /*# vdp:187:8 */
  assign slot_en = n4935; // (signal)
  /*# vdp:189:8 */
  assign in_dma = n135; // (signal)
  /*# vdp:190:8 */
  assign in_hbl = n4937; // (signal)
  /*# vdp:191:8 */
  assign m_hbl = n4939; // (signal)
  /*# vdp:192:8 */
  assign in_vbl = n4941; // (signal)
  /*# vdp:193:8 */
  assign vbl_area = n4943; // (signal)
  /*# vdp:195:8 */
  assign sovr = n4944; // (signal)
  /*# vdp:196:8 */
  assign sovr_set = n4945; // (signal)
  /*# vdp:197:8 */
  assign sovr_clr = n4946; // (signal)
  /*# vdp:199:8 */
  assign scol = n4947; // (signal)
  /*# vdp:200:8 */
  assign scol_set = n4948; // (signal)
  /*# vdp:201:8 */
  assign scol_clr = n4949; // (signal)
  /*# vdp:206:8 */
  assign exint_pending = n4950; // (signal)
  /*# vdp:207:8 */
  assign exint_pending_set = n4951; // (signal)
  /*# vdp:208:8 */
  assign exint_ff = n4952; // (signal)
  /*# vdp:210:8 */
  assign hint_count = n4956; // (signal)
  /*# vdp:211:8 */
  assign hint_en = n4958; // (signal)
  /*# vdp:212:8 */
  assign hint_pending = n4959; // (signal)
  /*# vdp:213:8 */
  assign hint_pending_set = n4960; // (signal)
  /*# vdp:214:8 */
  assign hint_ff = n4961; // (signal)
  /*# vdp:216:8 */
  assign vint_tg68_pending = n4962; // (signal)
  /*# vdp:217:8 */
  assign vint_tg68_pending_set = n4963; // (signal)
  /*# vdp:218:8 */
  assign vint_tg68_ff = n4964; // (signal)
  /*# vdp:220:8 */
  assign vint_t80_set = n4965; // (signal)
  /*# vdp:221:8 */
  assign vint_t80_clr = n4966; // (signal)
  /*# vdp:222:8 */
  assign vint_t80_ff = n4967; // (signal)
  /*# vdp:223:8 */
  assign vint_t80_wait = n4970; // (signal)
  /*# vdp:225:8 */
  assign intack_d = n4973; // (signal)
  /*# vdp:229:8 */
  assign rs0 = n84; // (signal)
  /*# vdp:230:8 */
  assign h40 = n83; // (signal)
  /*# vdp:231:8 */
  assign v30 = n86; // (signal)
  /*# vdp:232:8 */
  assign shi = n85; // (signal)
  /*# vdp:234:8 */
  assign addr_step = n82; // (signal)
  /*# vdp:236:8 */
  assign hscr = n87; // (signal)
  /*# vdp:237:8 */
  assign hsize = n88; // (signal)
  /*# vdp:238:8 */
  assign vsize = n96; // (signal)
  /*# vdp:239:8 */
  assign vscr = n102; // (signal)
  /*# vdp:241:8 */
  assign wvp = n103; // (signal)
  /*# vdp:242:8 */
  assign wdown = n104; // (signal)
  /*# vdp:243:8 */
  assign whp = n105; // (signal)
  /*# vdp:244:8 */
  assign whp_latch = n4976; // (signal)
  /*# vdp:245:8 */
  assign wrigt = n106; // (signal)
  /*# vdp:246:8 */
  assign wrigt_latch = n4979; // (signal)
  /*# vdp:248:8 */
  assign bgcol = n107; // (signal)
  /*# vdp:250:8 */
  assign hit = n108; // (signal)
  /*# vdp:251:8 */
  assign ie2 = n109; // (signal)
  /*# vdp:252:8 */
  assign ie1 = n110; // (signal)
  /*# vdp:253:8 */
  assign ie0 = n111; // (signal)
  /*# vdp:255:8 */
  assign old_hl = n4982; // (signal)
  /*# vdp:256:8 */
  assign m3 = n112; // (signal)
  /*# vdp:257:8 */
  assign de = n116; // (signal)
  /*# vdp:258:8 */
  assign m5 = n117; // (signal)
  /*# vdp:260:8 */
  assign m128 = n114; // (signal)
  /*# vdp:261:8 */
  assign dma = n113; // (signal)
  /*# vdp:263:8 */
  assign lsm = n115; // (signal)
  /*# vdp:264:8 */
  assign odd = n132; // (signal)
  /*# vdp:266:8 */
  assign hv = n4985; // (signal)
  /*# vdp:267:8 */
  assign status = n148; // (signal)
  /*# vdp:268:8 */
  assign dbg = n4986; // (signal)
  /*# vdp:271:8 */
  assign hscb = n118; // (signal)
  /*# vdp:272:8 */
  assign ntbb = n119; // (signal)
  /*# vdp:273:8 */
  assign ntwb = n124; // (signal)
  /*# vdp:274:8 */
  assign ntab = n125; // (signal)
  /*# vdp:275:8 */
  assign satb = n130; // (signal)
  /*# vdp:299:8 */
  assign dtc = n4987; // (signal)
  /*# vdp:323:8 */
  assign dmac = n4988; // (signal)
  /*# vdp:325:8 */
  assign dt_vram_sel = n4989; // (signal)
  /*# vdp:326:8 */
  assign dt_vram_sel_d = n4992; // (signal)
  /*# vdp:327:8 */
  assign dt_vram_addr = n4995; // (signal)
  /*# vdp:328:8 */
  assign dt_vram_di = n4998; // (signal)
  /*# vdp:329:8 */
  assign dt_vram_do = vram_q; // (signal)
  /*# vdp:330:8 */
  assign dt_vram_rnw = n5001; // (signal)
  /*# vdp:331:8 */
  assign dt_vram_uds_n = n5004; // (signal)
  /*# vdp:332:8 */
  assign dt_vram_lds_n = n5007; // (signal)
  /*# vdp:334:8 */
  assign dt_wr_addr = n5010; // (signal)
  /*# vdp:335:8 */
  assign dt_wr_data = n5013; // (signal)
  /*# vdp:337:8 */
  assign dt_rd_data = n5016; // (signal)
  /*# vdp:338:8 */
  assign dt_rd_code = n5019; // (signal)
  /*# vdp:339:8 */
  assign dt_rd_sel = n5020; // (signal)
  /*# vdp:340:8 */
  assign dt_rd_dtack_n = n5021; // (signal)
  /*# vdp:342:8 */
  assign addr = n5022; // (signal)
  /*# vdp:344:8 */
  assign dt_dmaf_data = n5026; // (signal)
  /*# vdp:345:8 */
  assign dt_dmav_data = n5029; // (signal)
  /*# vdp:346:8 */
  assign dmaf_set_req = n5030; // (signal)
  /*# vdp:348:8 */
  assign ff_vbus_addr = n5031; // (signal)
  /*# vdp:349:8 */
  assign ff_vbus_sel = n5032; // (signal)
  /*# vdp:351:8 */
  assign dma_vbus = n5033; // (signal)
  /*# vdp:352:8 */
  assign dma_fill = n5034; // (signal)
  /*# vdp:353:8 */
  assign dma_copy = n5035; // (signal)
  /*# vdp:355:8 */
  assign dma_length = n5036; // (signal)
  /*# vdp:356:8 */
  assign dma_source = n5037; // (signal)
  /*# vdp:358:8 */
  assign dma_vbus_timer = n5040; // (signal)
  /*# vdp:359:8 */
  assign bgack_n_reg = n5041; // (signal)
  /*# vdp:364:8 */
  assign v_active = n5043; // (signal)
  /*# vdp:365:8 */
  assign v_active_disp = n5045; // (signal)
  /*# vdp:366:8 */
  assign y = n2499; // (signal)
  /*# vdp:367:8 */
  assign bg_y = n2503; // (signal)
  /*# vdp:369:8 */
  assign pre_v_active = n5047; // (signal)
  /*# vdp:370:8 */
  assign pre_y = n2509; // (signal)
  /*# vdp:372:8 */
  assign field = n5049; // (signal)
  /*# vdp:373:8 */
  assign field_latch = n5053; // (signal)
  /*# vdp:376:8 */
  assign hv_pixdiv = n5054; // (signal)
  /*# vdp:377:8 */
  assign hv_hcnt = n5056; // (signal)
  /*# vdp:378:8 */
  assign hv_vcnt = n5058; // (signal)
  /*# vdp:379:8 */
  assign hv_vcnt_ext = n2515; // (signal)
  /*# vdp:380:8 */
  assign hv8 = n2519; // (signal)
  /*# vdp:383:8 */
  assign h_disp_start = n2420; // (signal)
  /*# vdp:384:8 */
  assign h_disp_width = n2423; // (signal)
  /*# vdp:385:8 */
  assign h_total_width = n2426; // (signal)
  /*# vdp:387:8 */
  assign h_int_pos = n2429; // (signal)
  /*# vdp:388:8 */
  assign hsync_start = n2432; // (signal)
  /*# vdp:389:8 */
  assign hsync_end = n2435; // (signal)
  /*# vdp:390:8 */
  assign hblank_start = n2438; // (signal)
  /*# vdp:391:8 */
  assign hblank_end = n2441; // (signal)
  /*# vdp:392:8 */
  assign hscroll_read = n2444; // (signal)
  /*# vdp:393:8 */
  assign v_disp_start = n2486; // (signal)
  /*# vdp:394:8 */
  assign v_disp_height = n2491; // (signal)
  /*# vdp:395:8 */
  assign vsync_hstart = n2447; // (signal)
  /*# vdp:396:8 */
  assign vsync_start = n2451; // (signal)
  /*# vdp:397:8 */
  assign vborder_start = n2463; // (signal)
  /*# vdp:398:8 */
  assign vborder_end = n2475; // (signal)
  /*# vdp:399:8 */
  assign v_total_height = n2494; // (signal)
  /*# vdp:400:8 */
  assign v_int_pos = n2497; // (signal)
  /*# vdp:402:8 */
  assign v_disp_height_r = n3438; // (signal)
  /*# vdp:403:8 */
  assign v30_r = n5060; // (signal)
  /*# vdp:409:8 */
  assign early_ack_dt = n392; // (signal)
  /*# vdp:419:8 */
  always @*
    vmc32 = n5062; // (isignal)
  initial
    vmc32 = 3'b000;
  /*# vdp:420:8 */
  always @*
    vmc32_next = n219; // (isignal)
  initial
    vmc32_next = 3'b000;
  /*# vdp:421:8 */
  assign ram_req_progress = n5064; // (signal)
  /*# vdp:427:8 */
  assign hsc_vram_addr = n5068; // (signal)
  /*# vdp:428:8 */
  assign hsc_vram32_do = n172; // (signal)
  /*# vdp:429:8 */
  assign hsc_vram32_do_reg = n5072; // (signal)
  /*# vdp:430:8 */
  assign hsc_vram32_ack = n200; // (signal)
  /*# vdp:431:8 */
  assign hsc_sel = n5073; // (signal)
  /*# vdp:437:8 */
  assign bgen_activate = n2994; // (signal)
  /*# vdp:452:8 */
  assign bgbc = n5074; // (signal)
  /*# vdp:455:8 */
  assign bgb_colinfo_addr_a = n5077; // (signal)
  /*# vdp:456:8 */
  assign bgb_colinfo_addr_b = n5078; // (signal)
  /*# vdp:457:8 */
  assign bgb_colinfo_d_a = n5081; // (signal)
  /*# vdp:458:8 */
  assign bgb_colinfo_we_a = n5084; // (signal)
  /*# vdp:459:8 */
  assign bgb_colinfo_we_b = 1'b0; // (signal)
  /*# vdp:463:8 */
  assign bgb_x = n5087; // (signal)
  /*# vdp:464:8 */
  assign bgb_pos = n5090; // (signal)
  /*# vdp:465:8 */
  assign bgb_col = n5093; // (signal)
  /*# vdp:466:8 */
  assign bgb_y = n5096; // (signal)
  /*# vdp:467:8 */
  assign t_bgb_pri = n5099; // (signal)
  /*# vdp:468:8 */
  assign t_bgb_pal = n5102; // (signal)
  /*# vdp:471:8 */
  assign bgb_hf = n5105; // (signal)
  /*# vdp:472:8 */
  assign bgb_transp0 = n445; // (signal)
  /*# vdp:473:8 */
  assign bgb_transp1 = n453; // (signal)
  /*# vdp:474:8 */
  assign bgb_transp2 = n461; // (signal)
  /*# vdp:475:8 */
  assign bgb_transp3 = n469; // (signal)
  /*# vdp:477:8 */
  assign bgb_nametable_items = n5108; // (signal)
  /*# vdp:478:8 */
  assign bgb_vram_addr = n5111; // (signal)
  /*# vdp:479:8 */
  assign bgb_vram32_do = n175; // (signal)
  /*# vdp:480:8 */
  assign bgb_vram32_do_reg = n5115; // (signal)
  /*# vdp:481:8 */
  assign bgb_vram32_ack = n208; // (signal)
  /*# vdp:482:8 */
  assign bgb_vram32_ack_reg = n5116; // (signal)
  /*# vdp:483:8 */
  assign bgb_sel = n5117; // (signal)
  /*# vdp:484:8 */
  assign bgb_vsram1_latch = n5120; // (signal)
  /*# vdp:485:8 */
  assign bgb_vsram1_last_read = n5123; // (signal)
  /*# vdp:487:8 */
  assign bgb_mapping_en = n5126; // (signal)
  /*# vdp:489:8 */
  assign bgb_enable = n5127; // (signal)
  /*# vdp:504:8 */
  assign bgac = n5128; // (signal)
  /*# vdp:507:8 */
  assign bga_colinfo_addr_a = n5131; // (signal)
  /*# vdp:508:8 */
  assign bga_colinfo_addr_b = n5132; // (signal)
  /*# vdp:509:8 */
  assign bga_colinfo_d_a = n5135; // (signal)
  /*# vdp:510:8 */
  assign bga_colinfo_we_a = n5138; // (signal)
  /*# vdp:511:8 */
  assign bga_colinfo_we_b = 1'b0; // (signal)
  /*# vdp:514:8 */
  assign bga_x = n5141; // (signal)
  /*# vdp:515:8 */
  assign bga_pos = n5144; // (signal)
  /*# vdp:516:8 */
  assign bga_col = n5147; // (signal)
  /*# vdp:517:8 */
  assign bga_y = n5150; // (signal)
  /*# vdp:518:8 */
  assign t_bga_pri = n5153; // (signal)
  /*# vdp:519:8 */
  assign t_bga_pal = n5156; // (signal)
  /*# vdp:523:8 */
  assign bga_hf = n5159; // (signal)
  /*# vdp:524:8 */
  assign bga_transp0 = n946; // (signal)
  /*# vdp:525:8 */
  assign bga_transp1 = n954; // (signal)
  /*# vdp:526:8 */
  assign bga_transp2 = n962; // (signal)
  /*# vdp:527:8 */
  assign bga_transp3 = n970; // (signal)
  /*# vdp:529:8 */
  assign bga_nametable_items = n5162; // (signal)
  /*# vdp:530:8 */
  assign bga_vram_addr = n5165; // (signal)
  /*# vdp:531:8 */
  assign bga_vram32_do = n178; // (signal)
  /*# vdp:532:8 */
  assign bga_vram32_do_reg = n5169; // (signal)
  /*# vdp:533:8 */
  assign bga_vram32_ack = n215; // (signal)
  /*# vdp:534:8 */
  assign bga_vram32_ack_reg = n5170; // (signal)
  /*# vdp:535:8 */
  assign bga_sel = n5171; // (signal)
  /*# vdp:536:8 */
  assign bga_vsram0_latch = n5174; // (signal)
  /*# vdp:537:8 */
  assign bga_vsram0_last_read = n5177; // (signal)
  /*# vdp:539:8 */
  assign win_v = n5180; // (signal)
  /*# vdp:540:8 */
  assign win_h = n5183; // (signal)
  /*# vdp:542:8 */
  assign bga_mapping_en = n5186; // (signal)
  /*# vdp:544:8 */
  assign bga_enable = n5187; // (signal)
  /*# vdp:548:8 */
  assign obj_max_frame = n1551; // (signal)
  /*# vdp:549:8 */
  // Complete binary decode (32/40 columns, normal/extended sprite limit).
  assign obj_max_line = h40 ? (OBJ_LIMIT_HIGH_EN ? 6'd40 : 6'd20)
                            : (OBJ_LIMIT_HIGH_EN ? 6'd32 : 6'd16);
  /*# vdp:551:8 */
  assign obj_cache_addr_rd = n61; // (signal)
  /*# vdp:552:8 */
  assign obj_cache_addr_wr = n5193; // (signal)
  /*# vdp:553:8 */
  assign obj_cache_d = n5197; // (signal)
  /*# vdp:555:8 */
  assign obj_cache_be = n5201; // (signal)
  /*# vdp:556:8 */
  assign obj_cache_we = n5202; // (signal)
  /*# vdp:558:8 */
  assign obj_visinfo_addr_rd = n5205; // (signal)
  /*# vdp:559:8 */
  assign obj_visinfo_addr_wr = n5206; // (signal)
  /*# vdp:560:8 */
  assign obj_visinfo_d = n5209; // (signal)
  /*# vdp:561:8 */
  assign obj_visinfo_we = n5212; // (signal)
  /*# vdp:564:8 */
  assign obj_spinfo_addr_rd = n5215; // (signal)
  /*# vdp:565:8 */
  assign obj_spinfo_addr_wr = n5216; // (signal)
  /*# vdp:566:8 */
  assign obj_spinfo_d = n5219; // (signal)
  /*# vdp:567:8 */
  assign obj_spinfo_we = n5220; // (signal)
  /*# vdp:570:8 */
  assign obj_colinfo_clk = n40; // (signal)
  /*# vdp:571:8 */
  assign obj_colinfo_addr_a = n43; // (signal)
  /*# vdp:572:8 */
  assign obj_colinfo_addr_b = n46; // (signal)
  /*# vdp:573:8 */
  assign obj_colinfo_d_b = n53; // (signal)
  /*# vdp:574:8 */
  assign obj_colinfo_we_a = 1'b0; // (signal)
  /*# vdp:575:8 */
  assign obj_colinfo_we_b = n50; // (signal)
  /*# vdp:577:8 */
  assign obj_colinfo_addr_rd_sp3 = n5223; // (signal)
  /*# vdp:578:8 */
  assign obj_colinfo_addr_rd_rend = n5225; // (signal)
  /*# vdp:579:8 */
  assign obj_colinfo_addr_wr_sp3 = n5228; // (signal)
  /*# vdp:580:8 */
  assign obj_colinfo_addr_wr_rend = n5230; // (signal)
  /*# vdp:581:8 */
  assign obj_colinfo_we_sp3 = n5233; // (signal)
  /*# vdp:582:8 */
  assign obj_colinfo_we_rend = n5235; // (signal)
  /*# vdp:583:8 */
  assign obj_colinfo_d_sp3 = n5238; // (signal)
  /*# vdp:584:8 */
  assign obj_colinfo_d_rend = 7'b0000000; // (signal)
  /*# vdp:586:8 */
  assign obj_colinfo2_addr_rd = n5239; // (signal)
  /*# vdp:587:8 */
  assign obj_colinfo2_addr_wr = n5241; // (signal)
  /*# vdp:588:8 */
  assign obj_colinfo2_d = n5243; // (signal)
  /*# vdp:589:8 */
  assign obj_colinfo2_we = n5245; // (signal)
  /*# vdp:593:8 */
  assign sp1e_activate = n3001; // (signal)
  /*# vdp:605:8 */
  assign sp1c = n5246; // (signal)
  /*# vdp:606:8 */
  assign sp1_y = n5249; // (signal)
  /*# vdp:607:8 */
  assign sp1_en = n5250; // (signal)
  /*# vdp:608:8 */
  assign sp1_steps = n5253; // (signal)
  /*# vdp:610:8 */
  assign obj_tot = n5256; // (signal)
  /*# vdp:611:8 */
  assign obj_next = n5259; // (signal)
  /*# vdp:612:8 */
  assign obj_nb = n5262; // (signal)
  /*# vdp:613:8 */
  assign obj_y_ofs = n5265; // (signal)
  /*# vdp:615:8 */
  assign obj_vs1 = n5268; // (signal)
  /*# vdp:617:8 */
  assign obj_cache_addr_rd_sp1 = n5269; // (signal)
  /*# vdp:620:8 */
  assign sp2e_activate = n3007; // (signal)
  /*# vdp:632:8 */
  assign sp2c = n5270; // (signal)
  /*# vdp:633:8 */
  assign sp2_y = n5273; // (signal)
  /*# vdp:634:8 */
  assign sp2_en = n5274; // (signal)
  /*# vdp:635:8 */
  assign sp2_vram_addr = n5277; // (signal)
  /*# vdp:636:8 */
  assign sp2_vram32_do = n166; // (signal)
  /*# vdp:637:8 */
  assign sp2_vram32_do_reg = n5281; // (signal)
  /*# vdp:638:8 */
  assign sp2_vram32_ack = n185; // (signal)
  /*# vdp:639:8 */
  assign sp2_sel = n5282; // (signal)
  /*# vdp:641:8 */
  assign obj_idx = n5285; // (signal)
  /*# vdp:643:8 */
  assign obj_cache_addr_rd_sp2 = n5286; // (signal)
  /*# vdp:646:8 */
  assign sp3e_activate = n3014; // (signal)
  /*# vdp:656:8 */
  assign sp3c = n5287; // (signal)
  /*# vdp:658:8 */
  assign sp3_vram_addr = n5290; // (signal)
  /*# vdp:659:8 */
  assign sp3_vram32_do = n169; // (signal)
  /*# vdp:660:8 */
  assign sp3_vram32_do_reg = n5294; // (signal)
  /*# vdp:661:8 */
  assign sp3_vram32_ack = n193; // (signal)
  /*# vdp:662:8 */
  assign sp3_vram32_ack_reg = n5295; // (signal)
  /*# vdp:663:8 */
  assign sp3_sel = n5296; // (signal)
  /*# vdp:665:8 */
  assign obj_pix = n5299; // (signal)
  /*# vdp:666:8 */
  assign obj_no = n5302; // (signal)
  /*# vdp:668:8 */
  assign obj_link = n5305; // (signal)
  /*# vdp:670:8 */
  assign obj_hs = n5308; // (signal)
  /*# vdp:671:8 */
  assign obj_vs = n5311; // (signal)
  /*# vdp:672:8 */
  assign obj_masked = n5314; // (signal)
  /*# vdp:673:8 */
  assign obj_valid_x = n5317; // (signal)
  /*# vdp:674:8 */
  assign obj_dot_overflow = n5318; // (signal)
  /*# vdp:675:8 */
  assign obj_x_ofs = n5321; // (signal)
  /*# vdp:676:8 */
  assign obj_pri = n5324; // (signal)
  /*# vdp:677:8 */
  assign obj_pal = n5327; // (signal)
  /*# vdp:678:8 */
  assign obj_hf = n5330; // (signal)
  /*# vdp:679:8 */
  assign obj_pos = n5333; // (signal)
  /*# vdp:680:8 */
  assign obj_tilebase = n5336; // (signal)
  /*# vdp:690:8 */
  assign pix_mode = n5337; // (signal)
  /*# vdp:693:8 */
  assign ff_r = n5338; // (signal)
  /*# vdp:694:8 */
  assign ff_g = n5339; // (signal)
  /*# vdp:695:8 */
  assign ff_b = n5340; // (signal)
  /*# vdp:696:8 */
  assign ff_vs = n5342; // (signal)
  /*# vdp:697:8 */
  assign ff_hs = n5343; // (signal)
  /*# vdp:701:1 */
  md17_ram #(9,8) bgb_ci (
    .clock(CLK),
    .address_a(bgb_colinfo_addr_a),
    .data_a(bgb_colinfo_d_a),
    .wren_a(bgb_colinfo_we_a),
    .address_b(bgb_colinfo_addr_b),
    .data_b(8'b00000000),
    .wren_b(bgb_colinfo_we_b),
    .q_a(),
    .q_b(bgb_colinfo_q_b));
  /*# vdp:719:1 */
  md17_ram #(9,8) bga_ci (
    .clock(CLK),
    .address_a(bga_colinfo_addr_a),
    .data_a(bga_colinfo_d_a),
    .wren_a(bga_colinfo_we_a),
    .address_b(bga_colinfo_addr_b),
    .data_b(8'b00000000),
    .wren_b(bga_colinfo_we_b),
    .q_a(),
    .q_b(bga_colinfo_q_b));
  /*# vdp:737:1 */
  md17_ram #(9,7) obj_ci (
    .clock(obj_colinfo_clk),
    .address_a(obj_colinfo_addr_a),
    .data_a(7'b0000000),
    .wren_a(obj_colinfo_we_a),
    .address_b(obj_colinfo_addr_b),
    .data_b(obj_colinfo_d_b),
    .wren_b(obj_colinfo_we_b),
    .q_a(obj_colinfo_q_a),
    .q_b());
  /*# vdp:753:20 */
  assign n40 = ~CLK;
  /*# vdp:754:57 */
  assign n42 = sp3c != 3'b101;
  /*# vdp:754:47 */
  assign n43 = n42 ? obj_colinfo_addr_rd_sp3 : obj_colinfo_addr_rd_rend;
  /*# vdp:755:57 */
  assign n45 = sp3c != 3'b101;
  /*# vdp:755:47 */
  assign n46 = n45 ? obj_colinfo_addr_wr_sp3 : obj_colinfo_addr_wr_rend;
  /*# vdp:757:50 */
  assign n49 = sp3c != 3'b101;
  /*# vdp:757:40 */
  assign n50 = n49 ? obj_colinfo_we_sp3 : obj_colinfo_we_rend;
  /*# vdp:758:48 */
  assign n52 = sp3c != 3'b101;
  /*# vdp:758:38 */
  assign n53 = n52 ? obj_colinfo_d_sp3 : obj_colinfo_d_rend;
  /*# vdp:760:1 */
  md17_ram #(9,7) obj_ci2 (
    .clock(CLK),
    .address_a(obj_colinfo2_addr_rd),
    .data_a(7'b0000000),
    .wren_a(1'b0),
    .address_b(obj_colinfo2_addr_wr),
    .data_b(obj_colinfo2_d),
    .wren_b(obj_colinfo2_we),
    .q_a(obj_colinfo2_q),
    .q_b());
  /*# vdp:777:1 */
  md17_obj_cache obj_cache (
    .byteena_a(obj_cache_be),
    .clock(CLK),
    .data(obj_cache_d),
    .rdaddress(obj_cache_addr_rd),
    .wraddress(obj_cache_addr_wr),
    .wren(n57),
    .q(obj_cache_q));
  /*# vdp:784:36 */
  assign n57 = obj_cache_we[1]; // extract
  /*# vdp:788:54 */
  assign n60 = sp1c != 3'b111;
  /*# vdp:788:44 */
  assign n61 = n60 ? obj_cache_addr_rd_sp1 : obj_cache_addr_rd_sp2;
  /*# vdp:790:1 */
  md17_ram #(6,7) obj_visinfo (
    .clock(CLK),
    .address_a(obj_visinfo_addr_rd),
    .data_a(7'b0000000),
    .wren_a(1'b0),
    .address_b(obj_visinfo_addr_wr),
    .data_b(obj_visinfo_d),
    .wren_b(obj_visinfo_we),
    .q_a(obj_visinfo_q),
    .q_b());
  /*# vdp:807:1 */
  md17_ram #(6,35) obj_spinfo (
    .clock(CLK),
    .address_a(obj_spinfo_addr_rd),
    .data_a(35'b00000000000000000000000000000000000),
    .wren_a(1'b0),
    .address_b(obj_spinfo_addr_wr),
    .data_b(obj_spinfo_d),
    .wren_b(obj_spinfo_we),
    .q_a(obj_spinfo_q),
    .q_b());
  /*# vdp:824:1 */
  md17_ram #(6,9) cram (
    .clock(CLK),
    .address_a(cram_addr_a),
    .data_a(cram_d_a),
    .wren_a(cram_we_a),
    .address_b(cram_addr_b),
    .data_b(9'b000000000),
    .wren_b(cram_we_b),
    .q_a(cram_q_a),
    .q_b(cram_q_b));
  /*# vdp:841:44 */
  assign n72 = CRAM_DOTS & cram_we_a;
  /*# vdp:841:23 */
  assign n73 = n72 ? cram_d_a : cram_q_b;
  /*# vdp:843:1 */
  md17_ram #(5,11) vsram0 (
    .clock(CLK),
    .address_a(vsram0_addr_a),
    .data_a(vsram0_d_a),
    .wren_a(vsram0_we_a),
    .address_b(vsram0_addr_b),
    .data_b(11'b00000000000),
    .wren_b(vsram0_we_b),
    .q_a(vsram0_q_a),
    .q_b(vsram0_q_b));
  /*# vdp:861:1 */
  md17_ram #(5,11) vsram1 (
    .clock(CLK),
    .address_a(vsram1_addr_a),
    .data_a(vsram1_d_a),
    .wren_a(vsram1_we_a),
    .address_b(vsram1_addr_b),
    .data_b(11'b00000000000),
    .wren_b(vsram1_we_b),
    .q_a(vsram1_q_a),
    .q_b(vsram1_q_b));
  /*# vdp:882:17 */
  assign n82 = \reg [135:128]; // extract
  /*# vdp:883:15 */
  assign n83 = \reg [152]; // extract
  /*# vdp:884:15 */
  assign n84 = \reg [159]; // extract
  /*# vdp:886:15 */
  assign n85 = \reg [155]; // extract
  /*# vdp:889:14 */
  assign n86 = \reg [243]; // extract
  /*# vdp:891:16 */
  assign n87 = \reg [161:160]; // extract
  /*# vdp:892:17 */
  assign n88 = \reg [121:120]; // extract
  /*# vdp:894:27 */
  assign n90 = \reg [125:124]; // extract
  /*# vdp:894:40 */
  assign n92 = n90 == 2'b11;
  /*# vdp:894:57 */
  assign n94 = hsize == 2'b01;
  /*# vdp:894:47 */
  assign n95 = n94 & n92;
  /*# vdp:894:15 */
  assign n96 = n95 ? 2'b01 : n100;
  /*# vdp:895:41 */
  assign n99 = hsize == 2'b11;
  /*# vdp:894:64 */
  assign n100 = n99 ? 2'b00 : n101;
  /*# vdp:896:32 */
  assign n101 = \reg [125:124]; // extract
  /*# vdp:897:16 */
  assign n102 = \reg [162]; // extract
  /*# vdp:899:15 */
  assign n103 = \reg [108:104]; // extract
  /*# vdp:900:17 */
  assign n104 = \reg [111]; // extract
  /*# vdp:901:15 */
  assign n105 = \reg [116:112]; // extract
  /*# vdp:902:17 */
  assign n106 = \reg [119]; // extract
  /*# vdp:904:16 */
  assign n107 = \reg [197:192]; // extract
  /*# vdp:906:11 */
  assign n108 = \reg [175:168]; // extract
  /*# vdp:907:15 */
  assign n109 = \reg [163]; // extract
  /*# vdp:908:14 */
  assign n110 = \reg [252]; // extract
  /*# vdp:909:14 */
  assign n111 = \reg [245]; // extract
  /*# vdp:911:13 */
  assign n112 = \reg [249]; // extract
  /*# vdp:913:14 */
  assign n113 = \reg [244]; // extract
  /*# vdp:914:15 */
  assign n114 = \reg [247]; // extract
  /*# vdp:916:15 */
  assign n115 = \reg [154:153]; // extract
  /*# vdp:918:13 */
  assign n116 = \reg [246]; // extract
  /*# vdp:919:13 */
  assign n117 = \reg [242]; // extract
  /*# vdp:922:16 */
  assign n118 = \reg [149:144]; // extract
  /*# vdp:923:15 */
  assign n119 = \reg [218:216]; // extract
  /*# vdp:924:15 */
  assign n120 = \reg [229:226]; // extract
  /*# vdp:924:35 */
  assign n121 = \reg [225]; // extract
  /*# vdp:924:43 */
  assign n122 = ~h40;
  /*# vdp:924:39 */
  assign n123 = n121 & n122;
  /*# vdp:924:27 */
  assign n124 = {n120, n123};
  /*# vdp:925:15 */
  assign n125 = \reg [237:235]; // extract
  /*# vdp:926:15 */
  assign n126 = \reg [215:209]; // extract
  /*# vdp:926:35 */
  assign n127 = \reg [208]; // extract
  /*# vdp:926:43 */
  assign n128 = ~h40;
  /*# vdp:926:39 */
  assign n129 = n127 & n128;
  /*# vdp:926:27 */
  assign n130 = {n126, n129};
  /*# vdp:929:22 */
  assign n131 = lsm[0]; // extract
  /*# vdp:929:14 */
  assign n132 = n131 ? field : 1'b0;
  /*# vdp:930:20 */
  assign n134 = dma_fill | dma_copy;
  /*# vdp:930:32 */
  assign n135 = n134 | dma_vbus;
  /*# vdp:932:20 */
  assign n137 = {6'b111111, fifo_empty};
  /*# vdp:932:33 */
  assign n138 = {n137, fifo_full};
  /*# vdp:932:45 */
  assign n139 = {n138, vint_tg68_pending};
  /*# vdp:932:65 */
  assign n140 = {n139, sovr};
  /*# vdp:932:72 */
  assign n141 = {n140, scol};
  /*# vdp:932:79 */
  assign n142 = {n141, odd};
  /*# vdp:932:98 */
  assign n143 = ~de;
  /*# vdp:932:95 */
  assign n144 = in_vbl | n143;
  /*# vdp:932:85 */
  assign n145 = {n142, n144};
  /*# vdp:932:106 */
  assign n146 = {n145, in_hbl};
  /*# vdp:932:115 */
  assign n147 = {n146, in_dma};
  /*# vdp:932:124 */
  assign n148 = {n147, PAL};
  /*# vdp:943:15 */
  assign n149 = ~vram32_req_reg;
  /*# vdp:943:50 */
  assign n151 = vmc32_next != 3'b000;
  /*# vdp:943:85 */
  assign n152 = ~ram_req_progress;
  /*# vdp:943:64 */
  assign n153 = n152 & n151;
  /*# vdp:943:110 */
  assign n154 = vram32_req_reg == vram32_ack;
  /*# vdp:943:91 */
  assign n155 = n154 & n153;
  /*# vdp:943:34 */
  assign n156 = n155 ? n149 : vram32_req_reg;
  /*# vdp:944:43 */
  assign n158 = vmc32_next != 3'b000;
  /*# vdp:944:78 */
  assign n159 = ~ram_req_progress;
  /*# vdp:944:57 */
  assign n160 = n159 & n158;
  /*# vdp:944:103 */
  assign n161 = vram32_req_reg == vram32_ack;
  /*# vdp:944:84 */
  assign n162 = n161 & n160;
  /*# vdp:944:27 */
  assign n163 = n162 ? vram32_a_next : vram32_a_reg;
  /*# vdp:947:38 */
  assign n165 = vmc32 == 3'b100;
  /*# vdp:947:27 */
  assign n166 = n165 ? vram32_q : sp2_vram32_do_reg;
  /*# vdp:948:38 */
  assign n168 = vmc32 == 3'b101;
  /*# vdp:948:27 */
  assign n169 = n168 ? vram32_q : sp3_vram32_do_reg;
  /*# vdp:949:38 */
  assign n171 = vmc32 == 3'b001;
  /*# vdp:949:27 */
  assign n172 = n171 ? vram32_q : hsc_vram32_do_reg;
  /*# vdp:950:38 */
  assign n174 = vmc32 == 3'b010;
  /*# vdp:950:27 */
  assign n175 = n174 ? vram32_q : bgb_vram32_do_reg;
  /*# vdp:951:38 */
  assign n177 = vmc32 == 3'b011;
  /*# vdp:951:27 */
  assign n178 = n177 ? vram32_q : bga_vram32_do_reg;
  /*# vdp:953:34 */
  assign n181 = vmc32 == 3'b100;
  /*# vdp:953:65 */
  assign n182 = vram32_req_reg == vram32_ack;
  /*# vdp:953:46 */
  assign n183 = n182 & n181;
  /*# vdp:953:78 */
  assign n184 = ram_req_progress & n183;
  /*# vdp:953:23 */
  assign n185 = n184 ? 1'b1 : 1'b0;
  /*# vdp:954:34 */
  assign n189 = vmc32 == 3'b101;
  /*# vdp:954:65 */
  assign n190 = vram32_req_reg == vram32_ack;
  /*# vdp:954:46 */
  assign n191 = n190 & n189;
  /*# vdp:954:78 */
  assign n192 = ram_req_progress & n191;
  /*# vdp:954:23 */
  assign n193 = n192 ? 1'b1 : sp3_vram32_ack_reg;
  /*# vdp:955:34 */
  assign n196 = vmc32 == 3'b001;
  /*# vdp:955:65 */
  assign n197 = vram32_req_reg == vram32_ack;
  /*# vdp:955:46 */
  assign n198 = n197 & n196;
  /*# vdp:955:78 */
  assign n199 = ram_req_progress & n198;
  /*# vdp:955:23 */
  assign n200 = n199 ? 1'b1 : 1'b0;
  /*# vdp:956:34 */
  assign n204 = vmc32 == 3'b010;
  /*# vdp:956:65 */
  assign n205 = vram32_req_reg == vram32_ack;
  /*# vdp:956:46 */
  assign n206 = n205 & n204;
  /*# vdp:956:78 */
  assign n207 = ram_req_progress & n206;
  /*# vdp:956:23 */
  assign n208 = n207 ? 1'b1 : bgb_vram32_ack_reg;
  /*# vdp:957:34 */
  assign n211 = vmc32 == 3'b011;
  /*# vdp:957:65 */
  assign n212 = vram32_req_reg == vram32_ack;
  /*# vdp:957:46 */
  assign n213 = n212 & n211;
  /*# vdp:957:78 */
  assign n214 = ram_req_progress & n213;
  /*# vdp:957:23 */
  assign n215 = n214 ? 1'b1 : bga_vram32_ack_reg;
  /*# vdp:959:67 */
  assign n217 = ~sp3_vram32_ack_reg;
  /*# vdp:959:44 */
  assign n218 = n217 & sp3_sel;
  /*# vdp:959:25 */
  assign n219 = n218 ? 3'b101 : n221;
  /*# vdp:959:73 */
  assign n221 = sp2_sel ? 3'b100 : n223;
  /*# vdp:960:44 */
  assign n223 = hsc_sel ? 3'b001 : n227;
  /*# vdp:962:67 */
  assign n225 = ~bga_vram32_ack_reg;
  /*# vdp:962:44 */
  assign n226 = n225 & bga_sel;
  /*# vdp:961:44 */
  assign n227 = n226 ? 3'b011 : n231;
  /*# vdp:963:67 */
  assign n229 = ~bgb_vram32_ack_reg;
  /*# vdp:963:44 */
  assign n230 = n229 & bgb_sel;
  /*# vdp:962:73 */
  assign n231 = n230 ? 3'b010 : 3'b000;
  /*# vdp:972:27 */
  assign n235 = vram32_req_reg == vram32_ack;
  /*# vdp:972:61 */
  assign n236 = ~ram_req_progress;
  /*# vdp:972:40 */
  assign n237 = n236 & n235;
  /*# vdp:974:17 */
  assign n239 = vmc32_next == 3'b000;
  /*# vdp:976:17 */
  assign n241 = vmc32_next == 3'b100;
  /*# vdp:978:17 */
  assign n243 = vmc32_next == 3'b101;
  /*# vdp:980:17 */
  assign n245 = vmc32_next == 3'b001;
  /*# vdp:982:17 */
  assign n247 = vmc32_next == 3'b010;
  /*# vdp:984:17 */
  assign n249 = vmc32_next == 3'b011;
  /*# vdp:973:17 */
  assign n250 = {n249, n247, n245, n243, n241, n239};
  /*# vdp:973:17 */
  always @*
    case (n250)
      6'b100000: n253 = bga_vram_addr;
      6'b010000: n253 = bgb_vram_addr;
      6'b001000: n253 = hsc_vram_addr;
      6'b000100: n253 = sp3_vram_addr;
      6'b000010: n253 = sp2_vram_addr;
      6'b000001: n253 = 15'b000000000000000;
      default: n253 = 15'bX;
    endcase
  /*# vdp:972:9 */
  assign n255 = n237 ? n253 : 15'b000000000000000;
  /*# vdp:989:18 */
  assign n257 = ~RST_N;
  /*# vdp:1000:28 */
  assign n259 = ~sp3_sel;
  /*# vdp:1000:17 */
  assign n261 = n259 ? 1'b0 : sp3_vram32_ack_reg;
  /*# vdp:1003:28 */
  assign n262 = ~bga_sel;
  /*# vdp:1003:17 */
  assign n264 = n262 ? 1'b0 : bga_vram32_ack_reg;
  /*# vdp:1006:28 */
  assign n265 = ~bgb_sel;
  /*# vdp:1006:17 */
  assign n267 = n265 ? 1'b0 : bgb_vram32_ack_reg;
  /*# vdp:1010:35 */
  assign n268 = vram32_req_reg == vram32_ack;
  /*# vdp:1011:45 */
  assign n269 = ~ram_req_progress;
  /*# vdp:1013:47 */
  assign n271 = vmc32_next != 3'b000;
  /*# vdp:1015:59 */
  assign n272 = ~vram32_req_reg;
  /*# vdp:1013:33 */
  assign n276 = n271 ? 1'b1 : ram_req_progress;
  /*# vdp:1020:33 */
  assign n278 = vmc32 == 3'b000;
  /*# vdp:1022:33 */
  assign n280 = vmc32 == 3'b100;
  /*# vdp:1024:33 */
  assign n282 = vmc32 == 3'b101;
  /*# vdp:1027:33 */
  assign n284 = vmc32 == 3'b001;
  /*# vdp:1029:33 */
  assign n286 = vmc32 == 3'b010;
  /*# vdp:1032:33 */
  assign n288 = vmc32 == 3'b011;
  /*# vdp:1019:33 */
  assign n289 = {n288, n286, n284, n282, n280, n278};
  /*# vdp:1019:33 */
  always @*
    case (n289)
      6'b100000: n291 = hsc_vram32_do_reg;
      6'b010000: n291 = hsc_vram32_do_reg;
      6'b001000: n291 = vram32_q;
      6'b000100: n291 = hsc_vram32_do_reg;
      6'b000010: n291 = hsc_vram32_do_reg;
      6'b000001: n291 = hsc_vram32_do_reg;
      default: n291 = 32'bX;
    endcase
  /*# vdp:1019:33 */
  always @*
    case (n289)
      6'b100000: n293 = bgb_vram32_do_reg;
      6'b010000: n293 = vram32_q;
      6'b001000: n293 = bgb_vram32_do_reg;
      6'b000100: n293 = bgb_vram32_do_reg;
      6'b000010: n293 = bgb_vram32_do_reg;
      6'b000001: n293 = bgb_vram32_do_reg;
      default: n293 = 32'bX;
    endcase
  /*# vdp:1019:33 */
  always @*
    case (n289)
      6'b100000: n296 = n267;
      6'b010000: n296 = 1'b1;
      6'b001000: n296 = n267;
      6'b000100: n296 = n267;
      6'b000010: n296 = n267;
      6'b000001: n296 = n267;
      default: n296 = 1'bX;
    endcase
  /*# vdp:1019:33 */
  always @*
    case (n289)
      6'b100000: n298 = vram32_q;
      6'b010000: n298 = bga_vram32_do_reg;
      6'b001000: n298 = bga_vram32_do_reg;
      6'b000100: n298 = bga_vram32_do_reg;
      6'b000010: n298 = bga_vram32_do_reg;
      6'b000001: n298 = bga_vram32_do_reg;
      default: n298 = 32'bX;
    endcase
  /*# vdp:1019:33 */
  always @*
    case (n289)
      6'b100000: n301 = 1'b1;
      6'b010000: n301 = n264;
      6'b001000: n301 = n264;
      6'b000100: n301 = n264;
      6'b000010: n301 = n264;
      6'b000001: n301 = n264;
      default: n301 = 1'bX;
    endcase
  /*# vdp:1019:33 */
  always @*
    case (n289)
      6'b100000: n303 = sp2_vram32_do_reg;
      6'b010000: n303 = sp2_vram32_do_reg;
      6'b001000: n303 = sp2_vram32_do_reg;
      6'b000100: n303 = sp2_vram32_do_reg;
      6'b000010: n303 = vram32_q;
      6'b000001: n303 = sp2_vram32_do_reg;
      default: n303 = 32'bX;
    endcase
  /*# vdp:1019:33 */
  always @*
    case (n289)
      6'b100000: n305 = sp3_vram32_do_reg;
      6'b010000: n305 = sp3_vram32_do_reg;
      6'b001000: n305 = sp3_vram32_do_reg;
      6'b000100: n305 = vram32_q;
      6'b000010: n305 = sp3_vram32_do_reg;
      6'b000001: n305 = sp3_vram32_do_reg;
      default: n305 = 32'bX;
    endcase
  /*# vdp:1019:33 */
  always @*
    case (n289)
      6'b100000: n308 = n261;
      6'b010000: n308 = n261;
      6'b001000: n308 = n261;
      6'b000100: n308 = 1'b1;
      6'b000010: n308 = n261;
      6'b000001: n308 = n261;
      default: n308 = 1'bX;
    endcase
  /*# vdp:1011:25 */
  assign n309 = n271 & n269;
  /*# vdp:1011:25 */
  assign n310 = n271 & n269;
  /*# vdp:1011:25 */
  assign n313 = n269 ? n276 : 1'b0;
  /*# vdp:1011:25 */
  assign n314 = n269 ? hsc_vram32_do_reg : n291;
  /*# vdp:1011:25 */
  assign n315 = n269 ? bgb_vram32_do_reg : n293;
  /*# vdp:1011:25 */
  assign n316 = n269 ? n267 : n296;
  /*# vdp:1011:25 */
  assign n317 = n269 ? bga_vram32_do_reg : n298;
  /*# vdp:1011:25 */
  assign n318 = n269 ? n264 : n301;
  /*# vdp:1011:25 */
  assign n319 = n269 ? sp2_vram32_do_reg : n303;
  /*# vdp:1011:25 */
  assign n320 = n269 ? sp3_vram32_do_reg : n305;
  /*# vdp:1011:25 */
  assign n321 = n269 ? n261 : n308;
  /*# vdp:1010:17 */
  assign n322 = n309 & n268;
  /*# vdp:1010:17 */
  assign n323 = n310 & n268;
  /*# vdp:1010:17 */
  assign n324 = n269 & n268;
  /*# vdp:1010:17 */
  assign n328 = n268 ? n316 : n267;
  /*# vdp:1010:17 */
  assign n330 = n268 ? n318 : n264;
  /*# vdp:1010:17 */
  assign n333 = n268 ? n321 : n261;
  /*# vdp:1045:32 */
  assign n365 = ~m128;
  /*# vdp:1045:22 */
  assign n366 = n365 ? dt_vram_di : n369;
  /*# vdp:1045:53 */
  assign n367 = dt_vram_di[7:0]; // extract
  /*# vdp:1045:78 */
  assign n368 = dt_vram_di[7:0]; // extract
  /*# vdp:1045:66 */
  assign n369 = {n367, n368};
  /*# vdp:1046:12 */
  assign n370 = ~dt_vram_rnw;
  /*# vdp:1047:28 */
  assign n371 = dt_vram_uds_n | m128;
  /*# vdp:1047:56 */
  assign n372 = vram_a_reg[0]; // extract
  /*# vdp:1047:42 */
  assign n373 = ~n372;
  /*# vdp:1047:63 */
  assign n374 = ~m128;
  /*# vdp:1047:60 */
  assign n375 = n373 | n374;
  /*# vdp:1047:37 */
  assign n376 = n371 & n375;
  /*# vdp:1048:28 */
  assign n377 = dt_vram_lds_n | m128;
  /*# vdp:1048:52 */
  assign n378 = vram_a_reg[0]; // extract
  /*# vdp:1048:59 */
  assign n379 = ~m128;
  /*# vdp:1048:56 */
  assign n380 = n378 | n379;
  /*# vdp:1048:37 */
  assign n381 = n377 & n380;
  /*# vdp:1049:21 */
  assign n382 = vram_a_reg[14:0]; // extract
  /*# vdp:1049:45 */
  assign n383 = ~m128;
  /*# vdp:1049:35 */
  assign n384 = n383 ? n382 : n389;
  /*# vdp:1049:66 */
  assign n385 = vram_a_reg[15:10]; // extract
  /*# vdp:1049:93 */
  assign n386 = vram_a_reg[8:1]; // extract
  /*# vdp:1049:81 */
  assign n387 = {n385, n386};
  /*# vdp:1049:118 */
  assign n388 = vram_a_reg[9]; // extract
  /*# vdp:1049:106 */
  assign n389 = {n387, n388};
  /*# vdp:1051:37 */
  assign n391 = dt_vram_sel == vram_ack;
  /*# vdp:1051:21 */
  assign n392 = n391 ? 1'b0 : 1'b1;
  /*# vdp:1058:18 */
  assign n396 = ~RST_N;
  /*# vdp:1061:47 */
  assign n398 = hv_hcnt == hscroll_read;
  /*# vdp:1061:35 */
  assign n399 = n398 & v_active;
  /*# vdp:1061:76 */
  assign n401 = hv_pixdiv == 4'b0000;
  /*# vdp:1061:62 */
  assign n402 = n401 & n399;
  /*# vdp:1065:63 */
  assign n404 = {hscb, 9'b000000000};
  /*# vdp:1064:33 */
  assign n406 = hscr == 2'b00;
  /*# vdp:1067:63 */
  assign n408 = {hscb, 5'b00000};
  /*# vdp:1067:76 */
  assign n409 = y[2:0]; // extract
  /*# vdp:1067:73 */
  assign n410 = {n408, n409};
  /*# vdp:1067:89 */
  assign n412 = {n410, 1'b0};
  /*# vdp:1066:33 */
  assign n414 = hscr == 2'b01;
  /*# vdp:1069:66 */
  assign n415 = y[7:3]; // extract
  /*# vdp:1069:63 */
  assign n416 = {hscb, n415};
  /*# vdp:1069:79 */
  assign n418 = {n416, 4'b0000};
  /*# vdp:1068:33 */
  assign n420 = hscr == 2'b10;
  /*# vdp:1071:63 */
  assign n421 = {hscb, y};
  /*# vdp:1071:67 */
  assign n423 = {n421, 1'b0};
  /*# vdp:1070:33 */
  assign n425 = hscr == 2'b11;
  /*# vdp:1063:25 */
  assign n426 = {n425, n420, n414, n406};
  /*# vdp:1063:25 */
  always @*
    case (n426)
      4'b1000: n427 = n423;
      4'b0100: n427 = n418;
      4'b0010: n427 = n412;
      4'b0001: n427 = n404;
      default: n427 = hsc_vram_addr;
    endcase
  /*# vdp:1075:17 */
  assign n429 = hsc_vram32_ack ? 1'b0 : hsc_sel;
  /*# vdp:1061:17 */
  assign n432 = n402 ? 1'b1 : n429;
  /*# vdp:1084:39 */
  assign n440 = bgb_vram32_do[3:0]; // extract
  /*# vdp:1084:70 */
  assign n441 = bgb_vram32_do[11:8]; // extract
  /*# vdp:1084:54 */
  assign n442 = n440 | n441;
  /*# vdp:1084:86 */
  assign n444 = n442 == 4'b0000;
  /*# vdp:1084:20 */
  assign n445 = n444 ? 1'b1 : 1'b0;
  /*# vdp:1085:39 */
  assign n448 = bgb_vram32_do[7:4]; // extract
  /*# vdp:1085:70 */
  assign n449 = bgb_vram32_do[15:12]; // extract
  /*# vdp:1085:54 */
  assign n450 = n448 | n449;
  /*# vdp:1085:86 */
  assign n452 = n450 == 4'b0000;
  /*# vdp:1085:20 */
  assign n453 = n452 ? 1'b1 : 1'b0;
  /*# vdp:1086:39 */
  assign n456 = bgb_vram32_do[19:16]; // extract
  /*# vdp:1086:70 */
  assign n457 = bgb_vram32_do[27:24]; // extract
  /*# vdp:1086:54 */
  assign n458 = n456 | n457;
  /*# vdp:1086:86 */
  assign n460 = n458 == 4'b0000;
  /*# vdp:1086:20 */
  assign n461 = n460 ? 1'b1 : 1'b0;
  /*# vdp:1087:39 */
  assign n464 = bgb_vram32_do[23:20]; // extract
  /*# vdp:1087:70 */
  assign n465 = bgb_vram32_do[31:28]; // extract
  /*# vdp:1087:54 */
  assign n466 = n464 | n465;
  /*# vdp:1087:86 */
  assign n468 = n466 == 4'b0000;
  /*# vdp:1087:20 */
  assign n469 = n468 ? 1'b1 : 1'b0;
  /*# vdp:1091:10 */
  always @*
    n471_v_bgb_base = n5346; // (isignal)
  initial
    n471_v_bgb_base = 16'bX;
  /*# vdp:1093:10 */
  always @*
    n471_vscroll_mask = n5349; // (isignal)
  initial
    n471_vscroll_mask = 11'bX;
  /*# vdp:1094:10 */
  always @*
    n471_hscroll_mask = n5352; // (isignal)
  initial
    n471_hscroll_mask = 10'bX;
  /*# vdp:1104:18 */
  assign n481 = ~RST_N;
  /*# vdp:1112:44 */
  assign n483 = hv_hcnt == h_int_pos;
  /*# vdp:1112:70 */
  assign n485 = hv_pixdiv == 4'b0000;
  /*# vdp:1112:56 */
  assign n486 = n485 & n483;
  /*# vdp:1112:83 */
  assign n487 = ~vscr;
  /*# vdp:1112:74 */
  assign n488 = n487 & n486;
  /*# vdp:1112:33 */
  assign n489 = n488 ? vsram1_q_b : bgb_vsram1_latch;
  /*# vdp:1112:33 */
  assign n490 = n488 ? vsram1_q_b : bgb_vsram1_last_read;
  /*# vdp:1119:33 */
  assign n492 = bgen_activate ? 4'b0000 : bgbc;
  /*# vdp:1110:25 */
  assign n494 = bgbc == 4'b1001;
  /*# vdp:1124:42 */
  assign n496 = hsize == 2'b10;
  /*# vdp:1129:64 */
  assign n498 = {hsize, 8'b11111111};
  /*# vdp:1130:70 */
  assign n500 = {vsize, 8'b11111111};
  /*# vdp:1130:61 */
  assign n502 = {1'b0, n500};
  /*# vdp:1124:33 */
  assign n504 = n496 ? 11'b00000000111 : n502;
  /*# vdp:1124:33 */
  assign n506 = n496 ? 10'b0011111111 : n498;
  /*# vdp:1133:40 */
  assign n508 = lsm == 2'b11;
  /*# vdp:1134:69 */
  assign n509 = n504[9:0]; // extract
  /*# vdp:1134:82 */
  assign n511 = {n509, 1'b1};
  /*# vdp:1133:33 */
  assign n512 = n508 ? n511 : n504;
  /*# vdp:1137:77 */
  assign n513 = hsc_vram32_do[25:16]; // extract
  /*# vdp:1137:62 */
  assign n515 = 10'b0000000000 - n513;
  /*# vdp:1138:48 */
  assign n516 = n515[3:0]; // extract
  /*# vdp:1138:61 */
  assign n518 = n516 == 4'b0000;
  /*# vdp:1139:70 */
  assign n520 = n515 - 10'b0000010000;
  /*# vdp:1142:92 */
  assign n521 = n515[3:0]; // extract
  /*# vdp:1142:78 */
  assign n523 = {6'b000000, n521};
  /*# vdp:1142:65 */
  assign n525 = 10'b0000000000 - n523;
  /*# vdp:1138:33 */
  assign n527 = n518 ? 10'b1111110000 : n525;
  /*# vdp:1138:33 */
  assign n528 = n518 ? n520 : n515;
  /*# vdp:1144:56 */
  assign n529 = n528[9:4]; // extract
  /*# vdp:1144:69 */
  assign n531 = {n529, 4'b0000};
  /*# vdp:1144:80 */
  assign n532 = n531 & n506;
  /*# vdp:1123:25 */
  assign n534 = bgbc == 4'b0000;
  /*# vdp:1150:43 */
  assign n535 = bgb_col[5:1]; // extract
  /*# vdp:1150:56 */
  assign n537 = $unsigned(n535) <= $unsigned(5'b10011);
  /*# vdp:1151:65 */
  assign n538 = bgb_col[5:1]; // extract
  /*# vdp:1150:33 */
  assign n540 = n537 ? n538 : 5'b00000;
  /*# vdp:1148:25 */
  assign n542 = bgbc == 4'b0001;
  /*# vdp:1157:25 */
  assign n544 = bgbc == 4'b0010;
  /*# vdp:1162:51 */
  assign n545 = bgb_col[5:1]; // extract
  /*# vdp:1162:64 */
  assign n547 = $unsigned(n545) <= $unsigned(5'b10011);
  /*# vdp:1165:51 */
  assign n548 = ~h40;
  /*# vdp:1169:90 */
  assign n549 = bgb_vsram1_last_read & bga_vsram0_last_read;
  /*# vdp:1167:41 */
  assign n550 = VSCROLL_BUG ? n549 : vsram1_q_b;
  /*# vdp:1165:41 */
  assign n552 = n548 ? 11'b00000000000 : n550;
  /*# vdp:1162:41 */
  assign n553 = n547 ? vsram1_q_b : n552;
  /*# vdp:1161:33 */
  assign n554 = n556 ? vsram1_q_b : bgb_vsram1_last_read;
  /*# vdp:1161:33 */
  assign n555 = vscr ? n553 : bgb_vsram1_latch;
  /*# vdp:1161:33 */
  assign n556 = n547 & vscr;
  /*# vdp:1160:25 */
  assign n558 = bgbc == 4'b0011;
  /*# vdp:1187:40 */
  assign n560 = lsm == 2'b11;
  /*# vdp:1190:78 */
  assign n561 = bgb_vsram1_latch[9:0]; // extract
  /*# vdp:1190:60 */
  assign n563 = {1'b0, n561};
  /*# vdp:1187:33 */
  assign n564 = n560 ? bgb_vsram1_latch : n563;
  /*# vdp:1192:48 */
  assign n565 = {2'b0, bg_y};  // uext
  /*# vdp:1192:48 */
  assign n566 = n565 + n564;
  /*# vdp:1192:63 */
  assign n567 = n566 & n471_vscroll_mask;
  /*# vdp:1177:25 */
  assign n569 = bgbc == 4'b0100;
  /*# vdp:1198:48 */
  assign n571 = lsm == 2'b11;
  /*# vdp:1199:65 */
  assign n572 = bgb_y[10:4]; // extract
  /*# vdp:1201:65 */
  assign n573 = bgb_y[9:3]; // extract
  /*# vdp:1198:41 */
  assign n574 = n571 ? n572 : n573;
  /*# vdp:1205:69 */
  assign n576 = {ntbb, 13'b0000000000000};
  /*# vdp:1205:96 */
  assign n577 = bgb_x[9:3]; // extract
  /*# vdp:1205:109 */
  assign n579 = {n577, 1'b0};
  /*# vdp:1205:88 */
  assign n580 = {8'b0, n579};  // uext
  /*# vdp:1205:88 */
  assign n581 = n576 + n580;
  /*# vdp:1205:127 */
  assign n583 = {n574, 5'b00000};
  /*# vdp:1205:137 */
  assign n585 = {n583, 1'b0};
  /*# vdp:1205:116 */
  assign n586 = {3'b0, n585};  // uext
  /*# vdp:1205:116 */
  assign n587 = n581 + n586;
  /*# vdp:1204:41 */
  assign n589 = hsize == 2'b00;
  /*# vdp:1204:50 */
  assign n591 = hsize == 2'b10;
  /*# vdp:1204:50 */
  assign n592 = n589 | n591;
  /*# vdp:1207:69 */
  assign n594 = {ntbb, 13'b0000000000000};
  /*# vdp:1207:96 */
  assign n595 = bgb_x[9:3]; // extract
  /*# vdp:1207:109 */
  assign n597 = {n595, 1'b0};
  /*# vdp:1207:88 */
  assign n598 = {8'b0, n597};  // uext
  /*# vdp:1207:88 */
  assign n599 = n594 + n598;
  /*# vdp:1207:127 */
  assign n601 = {n574, 6'b000000};
  /*# vdp:1207:138 */
  assign n603 = {n601, 1'b0};
  /*# vdp:1207:116 */
  assign n604 = {2'b0, n603};  // uext
  /*# vdp:1207:116 */
  assign n605 = n599 + n604;
  /*# vdp:1206:41 */
  assign n607 = hsize == 2'b01;
  /*# vdp:1209:69 */
  assign n609 = {ntbb, 13'b0000000000000};
  /*# vdp:1209:96 */
  assign n610 = bgb_x[9:3]; // extract
  /*# vdp:1209:109 */
  assign n612 = {n610, 1'b0};
  /*# vdp:1209:88 */
  assign n613 = {8'b0, n612};  // uext
  /*# vdp:1209:88 */
  assign n614 = n609 + n613;
  /*# vdp:1209:127 */
  assign n616 = {n574, 7'b0000000};
  /*# vdp:1209:139 */
  assign n618 = {n616, 1'b0};
  /*# vdp:1209:116 */
  assign n619 = {1'b0, n618};  // uext
  /*# vdp:1209:116 */
  assign n620 = n614 + n619;
  /*# vdp:1208:41 */
  assign n622 = hsize == 2'b11;
  /*# vdp:1203:41 */
  assign n623 = {n622, n607, n592};
  /*# vdp:1203:41 */
  always @*
    case (n623)
      3'b100: n624 = n620;
      3'b010: n624 = n605;
      3'b001: n624 = n587;
      default: n624 = n471_v_bgb_base;
    endcase
  /*# vdp:1212:68 */
  assign n625 = n624[15:1]; // extract
  /*# vdp:1214:41 */
  assign n628 = de ? 4'b0110 : 4'b1000;
  /*# vdp:1196:33 */
  assign n630 = n633 ? 1'b1 : bgb_sel;
  /*# vdp:1196:33 */
  assign n631 = bgb_mapping_en ? n628 : bgbc;
  /*# vdp:1196:33 */
  assign n632 = bgb_mapping_en ? n625 : bgb_vram_addr;
  /*# vdp:1196:33 */
  assign n633 = de & bgb_mapping_en;
  /*# vdp:1196:33 */
  assign n634 = bgb_mapping_en ? de : bgb_enable;
  /*# vdp:1196:33 */
  assign n635 = bgb_mapping_en ? n624 : n471_v_bgb_base;
  /*# vdp:1195:25 */
  assign n638 = bgbc == 4'b0101;
  /*# vdp:1223:33 */
  assign n640 = bgb_vram32_ack ? 4'b0111 : bgbc;
  /*# vdp:1223:33 */
  assign n641 = bgb_vram32_ack ? bgb_vram32_do : bgb_nametable_items;
  /*# vdp:1223:33 */
  assign n643 = bgb_vram32_ack ? 1'b0 : bgb_sel;
  /*# vdp:1222:25 */
  assign n645 = bgbc == 4'b0110;
  /*# vdp:1247:41 */
  assign n646 = bgb_x[3]; // extract
  /*# vdp:1247:45 */
  assign n647 = ~n646;
  /*# vdp:1248:82 */
  assign n648 = bgb_nametable_items[15:0]; // extract
  /*# vdp:1250:82 */
  assign n649 = bgb_nametable_items[31:16]; // extract
  /*# vdp:1247:33 */
  assign n650 = n647 ? n648 : n649;
  /*# vdp:1252:64 */
  assign n651 = n650[15]; // extract
  /*# vdp:1253:64 */
  assign n652 = n650[14:13]; // extract
  /*# vdp:1254:61 */
  assign n653 = n650[11]; // extract
  /*# vdp:1255:40 */
  assign n655 = lsm == 2'b11;
  /*# vdp:1256:62 */
  assign n656 = n650[12]; // extract
  /*# vdp:1257:84 */
  assign n657 = n650[9:0]; // extract
  /*# vdp:1257:108 */
  assign n658 = bgb_y[3:0]; // extract
  /*# vdp:1257:99 */
  assign n659 = ~n658;
  /*# vdp:1257:97 */
  assign n660 = {n657, n659};
  /*# vdp:1257:122 */
  assign n662 = {n660, 1'b0};
  /*# vdp:1259:84 */
  assign n663 = n650[9:0]; // extract
  /*# vdp:1259:104 */
  assign n664 = bgb_y[3:0]; // extract
  /*# vdp:1259:97 */
  assign n665 = {n663, n664};
  /*# vdp:1259:117 */
  assign n667 = {n665, 1'b0};
  /*# vdp:1256:41 */
  assign n668 = n656 ? n662 : n667;
  /*# vdp:1262:62 */
  assign n669 = n650[12]; // extract
  /*# vdp:1263:84 */
  assign n670 = n650[10:0]; // extract
  /*# vdp:1263:109 */
  assign n671 = bgb_y[2:0]; // extract
  /*# vdp:1263:100 */
  assign n672 = ~n671;
  /*# vdp:1263:98 */
  assign n673 = {n670, n672};
  /*# vdp:1263:123 */
  assign n675 = {n673, 1'b0};
  /*# vdp:1265:84 */
  assign n676 = n650[10:0]; // extract
  /*# vdp:1265:105 */
  assign n677 = bgb_y[2:0]; // extract
  /*# vdp:1265:98 */
  assign n678 = {n676, n677};
  /*# vdp:1265:118 */
  assign n680 = {n678, 1'b0};
  /*# vdp:1262:41 */
  assign n681 = n669 ? n675 : n680;
  /*# vdp:1255:33 */
  assign n682 = n655 ? n668 : n681;
  /*# vdp:1269:33 */
  assign n684 = bgb_enable ? 1'b1 : bgb_sel;
  /*# vdp:1243:25 */
  assign n686 = bgbc == 4'b0111;
  /*# vdp:1275:68 */
  assign n687 = ~bgb_sel;
  /*# vdp:1275:57 */
  assign n688 = bgb_vram32_ack | n687;
  /*# vdp:1275:88 */
  assign n689 = ~bgb_enable;
  /*# vdp:1275:74 */
  assign n690 = n688 | n689;
  /*# vdp:1278:70 */
  assign n691 = bgb_pos[8:0]; // extract
  /*# vdp:1280:51 */
  assign n692 = bgb_x[2:0]; // extract
  /*# vdp:1283:89 */
  assign n693 = bgb_transp0 ^ bgb_transp1;
  /*# vdp:1283:106 */
  assign n694 = {n693, t_bgb_pri};
  /*# vdp:1283:118 */
  assign n695 = {n694, t_bgb_pal};
  /*# vdp:1283:145 */
  assign n696 = bgb_vram32_do[3:0]; // extract
  /*# vdp:1283:130 */
  assign n697 = {n695, n696};
  /*# vdp:1285:89 */
  assign n698 = bgb_transp2 ^ bgb_transp3;
  /*# vdp:1285:106 */
  assign n699 = {n698, t_bgb_pri};
  /*# vdp:1285:118 */
  assign n700 = {n699, t_bgb_pal};
  /*# vdp:1285:145 */
  assign n701 = bgb_vram32_do[31:28]; // extract
  /*# vdp:1285:130 */
  assign n702 = {n700, n701};
  /*# vdp:1282:49 */
  assign n703 = bgb_hf ? n697 : n702;
  /*# vdp:1281:41 */
  assign n705 = n692 == 3'b100;
  /*# vdp:1289:89 */
  assign n706 = bgb_transp0 ^ bgb_transp1;
  /*# vdp:1289:106 */
  assign n707 = {n706, t_bgb_pri};
  /*# vdp:1289:118 */
  assign n708 = {n707, t_bgb_pal};
  /*# vdp:1289:145 */
  assign n709 = bgb_vram32_do[7:4]; // extract
  /*# vdp:1289:130 */
  assign n710 = {n708, n709};
  /*# vdp:1291:89 */
  assign n711 = bgb_transp2 ^ bgb_transp3;
  /*# vdp:1291:106 */
  assign n712 = {n711, t_bgb_pri};
  /*# vdp:1291:118 */
  assign n713 = {n712, t_bgb_pal};
  /*# vdp:1291:145 */
  assign n714 = bgb_vram32_do[27:24]; // extract
  /*# vdp:1291:130 */
  assign n715 = {n713, n714};
  /*# vdp:1288:49 */
  assign n716 = bgb_hf ? n710 : n715;
  /*# vdp:1287:41 */
  assign n718 = n692 == 3'b101;
  /*# vdp:1295:89 */
  assign n719 = bgb_transp0 ^ bgb_transp1;
  /*# vdp:1295:106 */
  assign n720 = {n719, t_bgb_pri};
  /*# vdp:1295:118 */
  assign n721 = {n720, t_bgb_pal};
  /*# vdp:1295:145 */
  assign n722 = bgb_vram32_do[11:8]; // extract
  /*# vdp:1295:130 */
  assign n723 = {n721, n722};
  /*# vdp:1297:89 */
  assign n724 = bgb_transp2 ^ bgb_transp3;
  /*# vdp:1297:106 */
  assign n725 = {n724, t_bgb_pri};
  /*# vdp:1297:118 */
  assign n726 = {n725, t_bgb_pal};
  /*# vdp:1297:145 */
  assign n727 = bgb_vram32_do[23:20]; // extract
  /*# vdp:1297:130 */
  assign n728 = {n726, n727};
  /*# vdp:1294:49 */
  assign n729 = bgb_hf ? n723 : n728;
  /*# vdp:1293:41 */
  assign n731 = n692 == 3'b110;
  /*# vdp:1301:89 */
  assign n732 = bgb_transp0 ^ bgb_transp1;
  /*# vdp:1301:106 */
  assign n733 = {n732, t_bgb_pri};
  /*# vdp:1301:118 */
  assign n734 = {n733, t_bgb_pal};
  /*# vdp:1301:145 */
  assign n735 = bgb_vram32_do[15:12]; // extract
  /*# vdp:1301:130 */
  assign n736 = {n734, n735};
  /*# vdp:1303:89 */
  assign n737 = bgb_transp2 ^ bgb_transp3;
  /*# vdp:1303:106 */
  assign n738 = {n737, t_bgb_pri};
  /*# vdp:1303:118 */
  assign n739 = {n738, t_bgb_pal};
  /*# vdp:1303:145 */
  assign n740 = bgb_vram32_do[19:16]; // extract
  /*# vdp:1303:130 */
  assign n741 = {n739, n740};
  /*# vdp:1300:49 */
  assign n742 = bgb_hf ? n736 : n741;
  /*# vdp:1299:41 */
  assign n744 = n692 == 3'b111;
  /*# vdp:1307:89 */
  assign n745 = bgb_transp2 ^ bgb_transp3;
  /*# vdp:1307:106 */
  assign n746 = {n745, t_bgb_pri};
  /*# vdp:1307:118 */
  assign n747 = {n746, t_bgb_pal};
  /*# vdp:1307:145 */
  assign n748 = bgb_vram32_do[19:16]; // extract
  /*# vdp:1307:130 */
  assign n749 = {n747, n748};
  /*# vdp:1309:89 */
  assign n750 = bgb_transp0 ^ bgb_transp1;
  /*# vdp:1309:106 */
  assign n751 = {n750, t_bgb_pri};
  /*# vdp:1309:118 */
  assign n752 = {n751, t_bgb_pal};
  /*# vdp:1309:145 */
  assign n753 = bgb_vram32_do[15:12]; // extract
  /*# vdp:1309:130 */
  assign n754 = {n752, n753};
  /*# vdp:1306:49 */
  assign n755 = bgb_hf ? n749 : n754;
  /*# vdp:1305:41 */
  assign n757 = n692 == 3'b000;
  /*# vdp:1313:89 */
  assign n758 = bgb_transp2 ^ bgb_transp3;
  /*# vdp:1313:106 */
  assign n759 = {n758, t_bgb_pri};
  /*# vdp:1313:118 */
  assign n760 = {n759, t_bgb_pal};
  /*# vdp:1313:145 */
  assign n761 = bgb_vram32_do[23:20]; // extract
  /*# vdp:1313:130 */
  assign n762 = {n760, n761};
  /*# vdp:1315:89 */
  assign n763 = bgb_transp0 ^ bgb_transp1;
  /*# vdp:1315:106 */
  assign n764 = {n763, t_bgb_pri};
  /*# vdp:1315:118 */
  assign n765 = {n764, t_bgb_pal};
  /*# vdp:1315:145 */
  assign n766 = bgb_vram32_do[11:8]; // extract
  /*# vdp:1315:130 */
  assign n767 = {n765, n766};
  /*# vdp:1312:49 */
  assign n768 = bgb_hf ? n762 : n767;
  /*# vdp:1311:41 */
  assign n770 = n692 == 3'b001;
  /*# vdp:1319:89 */
  assign n771 = bgb_transp2 ^ bgb_transp3;
  /*# vdp:1319:106 */
  assign n772 = {n771, t_bgb_pri};
  /*# vdp:1319:118 */
  assign n773 = {n772, t_bgb_pal};
  /*# vdp:1319:145 */
  assign n774 = bgb_vram32_do[27:24]; // extract
  /*# vdp:1319:130 */
  assign n775 = {n773, n774};
  /*# vdp:1321:89 */
  assign n776 = bgb_transp0 ^ bgb_transp1;
  /*# vdp:1321:106 */
  assign n777 = {n776, t_bgb_pri};
  /*# vdp:1321:118 */
  assign n778 = {n777, t_bgb_pal};
  /*# vdp:1321:145 */
  assign n779 = bgb_vram32_do[7:4]; // extract
  /*# vdp:1321:130 */
  assign n780 = {n778, n779};
  /*# vdp:1318:49 */
  assign n781 = bgb_hf ? n775 : n780;
  /*# vdp:1317:41 */
  assign n783 = n692 == 3'b010;
  /*# vdp:1325:89 */
  assign n784 = bgb_transp2 ^ bgb_transp3;
  /*# vdp:1325:106 */
  assign n785 = {n784, t_bgb_pri};
  /*# vdp:1325:118 */
  assign n786 = {n785, t_bgb_pal};
  /*# vdp:1325:145 */
  assign n787 = bgb_vram32_do[31:28]; // extract
  /*# vdp:1325:130 */
  assign n788 = {n786, n787};
  /*# vdp:1327:89 */
  assign n789 = bgb_transp0 ^ bgb_transp1;
  /*# vdp:1327:106 */
  assign n790 = {n789, t_bgb_pri};
  /*# vdp:1327:118 */
  assign n791 = {n790, t_bgb_pal};
  /*# vdp:1327:145 */
  assign n792 = bgb_vram32_do[3:0]; // extract
  /*# vdp:1327:130 */
  assign n793 = {n791, n792};
  /*# vdp:1324:49 */
  assign n794 = bgb_hf ? n788 : n793;
  /*# vdp:1323:41 */
  assign n796 = n692 == 3'b011;
  /*# vdp:1280:41 */
  assign n797 = {n796, n783, n770, n757, n744, n731, n718, n705};
  /*# vdp:1280:41 */
  always @*
    case (n797)
      8'b10000000: n798 = n794;
      8'b01000000: n798 = n781;
      8'b00100000: n798 = n768;
      8'b00010000: n798 = n755;
      8'b00001000: n798 = n742;
      8'b00000100: n798 = n729;
      8'b00000010: n798 = n716;
      8'b00000001: n798 = n703;
      default: n798 = bgb_colinfo_d_a;
    endcase
  /*# vdp:1332:55 */
  assign n799 = ~bgb_enable;
  /*# vdp:1332:67 */
  assign n800 = ~de;
  /*# vdp:1332:61 */
  assign n801 = n799 | n800;
  /*# vdp:1333:73 */
  assign n803 = {2'b00, bgcol};
  /*# vdp:1332:41 */
  assign n804 = n801 ? n803 : n798;
  /*# vdp:1336:57 */
  assign n806 = bgb_x + 10'b0000000001;
  /*# vdp:1336:62 */
  assign n807 = n806 & n471_hscroll_mask;
  /*# vdp:1337:60 */
  assign n809 = bgb_pos + 10'b0000000001;
  /*# vdp:1338:49 */
  assign n810 = bgb_x[2:0]; // extract
  /*# vdp:1338:62 */
  assign n812 = n810 == 3'b111;
  /*# vdp:1339:68 */
  assign n814 = bgb_col + 7'b0000001;
  /*# vdp:1340:57 */
  assign n815 = ~h40;
  /*# vdp:1340:75 */
  assign n817 = bgb_col == 7'b0011111;
  /*# vdp:1340:63 */
  assign n818 = n817 & n815;
  /*# vdp:1340:107 */
  assign n820 = bgb_col == 7'b0100111;
  /*# vdp:1340:95 */
  assign n821 = n820 & h40;
  /*# vdp:1340:81 */
  assign n822 = n818 | n821;
  /*# vdp:1342:60 */
  assign n823 = bgb_x[3]; // extract
  /*# vdp:1342:64 */
  assign n824 = ~n823;
  /*# vdp:1342:49 */
  assign n827 = n824 ? 4'b0111 : 4'b0001;
  /*# vdp:1340:49 */
  assign n829 = n822 ? 4'b1001 : n827;
  /*# vdp:1338:41 */
  assign n831 = n812 ? n829 : 4'b1000;
  /*# vdp:1275:33 */
  assign n832 = n840 ? n814 : bgb_col;
  /*# vdp:1275:33 */
  assign n833 = n690 ? n831 : bgbc;
  /*# vdp:1275:33 */
  assign n834 = n690 ? n691 : bgb_colinfo_addr_a;
  /*# vdp:1275:33 */
  assign n835 = n690 ? n804 : bgb_colinfo_d_a;
  /*# vdp:1275:33 */
  assign n837 = n690 ? 1'b1 : bgb_colinfo_we_a;
  /*# vdp:1275:33 */
  assign n838 = n690 ? n807 : bgb_x;
  /*# vdp:1275:33 */
  assign n839 = n690 ? n809 : bgb_pos;
  /*# vdp:1275:33 */
  assign n840 = n812 & n690;
  /*# vdp:1275:33 */
  assign n842 = n690 ? 1'b0 : bgb_sel;
  /*# vdp:1274:25 */
  assign n844 = bgbc == 4'b1000;
  /*# vdp:1109:25 */
  assign n845 = {n844, n686, n645, n638, n569, n558, n544, n542, n534, n494};
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n847 = vsram1_addr_b;
      10'b0100000000: n847 = vsram1_addr_b;
      10'b0010000000: n847 = vsram1_addr_b;
      10'b0001000000: n847 = vsram1_addr_b;
      10'b0000100000: n847 = vsram1_addr_b;
      10'b0000010000: n847 = vsram1_addr_b;
      10'b0000001000: n847 = vsram1_addr_b;
      10'b0000000100: n847 = n540;
      10'b0000000010: n847 = vsram1_addr_b;
      10'b0000000001: n847 = 5'b00000;
      default: n847 = vsram1_addr_b;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n854 = n833;
      10'b0100000000: n854 = 4'b1000;
      10'b0010000000: n854 = n640;
      10'b0001000000: n854 = n631;
      10'b0000100000: n854 = 4'b0101;
      10'b0000010000: n854 = 4'b0100;
      10'b0000001000: n854 = 4'b0011;
      10'b0000000100: n854 = 4'b0010;
      10'b0000000010: n854 = 4'b0001;
      10'b0000000001: n854 = n492;
      default: n854 = bgbc;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n856 = n834;
      10'b0100000000: n856 = bgb_colinfo_addr_a;
      10'b0010000000: n856 = bgb_colinfo_addr_a;
      10'b0001000000: n856 = bgb_colinfo_addr_a;
      10'b0000100000: n856 = bgb_colinfo_addr_a;
      10'b0000010000: n856 = bgb_colinfo_addr_a;
      10'b0000001000: n856 = bgb_colinfo_addr_a;
      10'b0000000100: n856 = bgb_colinfo_addr_a;
      10'b0000000010: n856 = bgb_colinfo_addr_a;
      10'b0000000001: n856 = 9'b000000000;
      default: n856 = bgb_colinfo_addr_a;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n857 = n835;
      10'b0100000000: n857 = bgb_colinfo_d_a;
      10'b0010000000: n857 = bgb_colinfo_d_a;
      10'b0001000000: n857 = bgb_colinfo_d_a;
      10'b0000100000: n857 = bgb_colinfo_d_a;
      10'b0000010000: n857 = bgb_colinfo_d_a;
      10'b0000001000: n857 = bgb_colinfo_d_a;
      10'b0000000100: n857 = bgb_colinfo_d_a;
      10'b0000000010: n857 = bgb_colinfo_d_a;
      10'b0000000001: n857 = bgb_colinfo_d_a;
      default: n857 = bgb_colinfo_d_a;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n862 = n837;
      10'b0100000000: n862 = 1'b0;
      10'b0010000000: n862 = bgb_colinfo_we_a;
      10'b0001000000: n862 = bgb_colinfo_we_a;
      10'b0000100000: n862 = bgb_colinfo_we_a;
      10'b0000010000: n862 = bgb_colinfo_we_a;
      10'b0000001000: n862 = bgb_colinfo_we_a;
      10'b0000000100: n862 = 1'b0;
      10'b0000000010: n862 = bgb_colinfo_we_a;
      10'b0000000001: n862 = 1'b0;
      default: n862 = 1'b0;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n863 = n838;
      10'b0100000000: n863 = bgb_x;
      10'b0010000000: n863 = bgb_x;
      10'b0001000000: n863 = bgb_x;
      10'b0000100000: n863 = bgb_x;
      10'b0000010000: n863 = bgb_x;
      10'b0000001000: n863 = bgb_x;
      10'b0000000100: n863 = bgb_x;
      10'b0000000010: n863 = n532;
      10'b0000000001: n863 = bgb_x;
      default: n863 = bgb_x;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n864 = n839;
      10'b0100000000: n864 = bgb_pos;
      10'b0010000000: n864 = bgb_pos;
      10'b0001000000: n864 = bgb_pos;
      10'b0000100000: n864 = bgb_pos;
      10'b0000010000: n864 = bgb_pos;
      10'b0000001000: n864 = bgb_pos;
      10'b0000000100: n864 = bgb_pos;
      10'b0000000010: n864 = n527;
      10'b0000000001: n864 = bgb_pos;
      default: n864 = bgb_pos;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n866 = n832;
      10'b0100000000: n866 = bgb_col;
      10'b0010000000: n866 = bgb_col;
      10'b0001000000: n866 = bgb_col;
      10'b0000100000: n866 = bgb_col;
      10'b0000010000: n866 = bgb_col;
      10'b0000001000: n866 = bgb_col;
      10'b0000000100: n866 = bgb_col;
      10'b0000000010: n866 = 7'b1111110;
      10'b0000000001: n866 = bgb_col;
      default: n866 = bgb_col;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n867 = bgb_y;
      10'b0100000000: n867 = bgb_y;
      10'b0010000000: n867 = bgb_y;
      10'b0001000000: n867 = bgb_y;
      10'b0000100000: n867 = n567;
      10'b0000010000: n867 = bgb_y;
      10'b0000001000: n867 = bgb_y;
      10'b0000000100: n867 = bgb_y;
      10'b0000000010: n867 = bgb_y;
      10'b0000000001: n867 = bgb_y;
      default: n867 = bgb_y;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n868 = t_bgb_pri;
      10'b0100000000: n868 = n651;
      10'b0010000000: n868 = t_bgb_pri;
      10'b0001000000: n868 = t_bgb_pri;
      10'b0000100000: n868 = t_bgb_pri;
      10'b0000010000: n868 = t_bgb_pri;
      10'b0000001000: n868 = t_bgb_pri;
      10'b0000000100: n868 = t_bgb_pri;
      10'b0000000010: n868 = t_bgb_pri;
      10'b0000000001: n868 = t_bgb_pri;
      default: n868 = t_bgb_pri;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n869 = t_bgb_pal;
      10'b0100000000: n869 = n652;
      10'b0010000000: n869 = t_bgb_pal;
      10'b0001000000: n869 = t_bgb_pal;
      10'b0000100000: n869 = t_bgb_pal;
      10'b0000010000: n869 = t_bgb_pal;
      10'b0000001000: n869 = t_bgb_pal;
      10'b0000000100: n869 = t_bgb_pal;
      10'b0000000010: n869 = t_bgb_pal;
      10'b0000000001: n869 = t_bgb_pal;
      default: n869 = t_bgb_pal;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n870 = bgb_hf;
      10'b0100000000: n870 = n653;
      10'b0010000000: n870 = bgb_hf;
      10'b0001000000: n870 = bgb_hf;
      10'b0000100000: n870 = bgb_hf;
      10'b0000010000: n870 = bgb_hf;
      10'b0000001000: n870 = bgb_hf;
      10'b0000000100: n870 = bgb_hf;
      10'b0000000010: n870 = bgb_hf;
      10'b0000000001: n870 = bgb_hf;
      default: n870 = bgb_hf;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n871 = bgb_nametable_items;
      10'b0100000000: n871 = bgb_nametable_items;
      10'b0010000000: n871 = n641;
      10'b0001000000: n871 = bgb_nametable_items;
      10'b0000100000: n871 = bgb_nametable_items;
      10'b0000010000: n871 = bgb_nametable_items;
      10'b0000001000: n871 = bgb_nametable_items;
      10'b0000000100: n871 = bgb_nametable_items;
      10'b0000000010: n871 = bgb_nametable_items;
      10'b0000000001: n871 = bgb_nametable_items;
      default: n871 = bgb_nametable_items;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n872 = bgb_vram_addr;
      10'b0100000000: n872 = n682;
      10'b0010000000: n872 = bgb_vram_addr;
      10'b0001000000: n872 = n632;
      10'b0000100000: n872 = bgb_vram_addr;
      10'b0000010000: n872 = bgb_vram_addr;
      10'b0000001000: n872 = bgb_vram_addr;
      10'b0000000100: n872 = bgb_vram_addr;
      10'b0000000010: n872 = bgb_vram_addr;
      10'b0000000001: n872 = bgb_vram_addr;
      default: n872 = bgb_vram_addr;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n875 = n842;
      10'b0100000000: n875 = n684;
      10'b0010000000: n875 = n643;
      10'b0001000000: n875 = n630;
      10'b0000100000: n875 = bgb_sel;
      10'b0000010000: n875 = bgb_sel;
      10'b0000001000: n875 = bgb_sel;
      10'b0000000100: n875 = bgb_sel;
      10'b0000000010: n875 = bgb_sel;
      10'b0000000001: n875 = 1'b0;
      default: n875 = 1'b0;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n876 = bgb_vsram1_latch;
      10'b0100000000: n876 = bgb_vsram1_latch;
      10'b0010000000: n876 = bgb_vsram1_latch;
      10'b0001000000: n876 = bgb_vsram1_latch;
      10'b0000100000: n876 = bgb_vsram1_latch;
      10'b0000010000: n876 = n555;
      10'b0000001000: n876 = bgb_vsram1_latch;
      10'b0000000100: n876 = bgb_vsram1_latch;
      10'b0000000010: n876 = bgb_vsram1_latch;
      10'b0000000001: n876 = n489;
      default: n876 = bgb_vsram1_latch;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n877 = bgb_vsram1_last_read;
      10'b0100000000: n877 = bgb_vsram1_last_read;
      10'b0010000000: n877 = bgb_vsram1_last_read;
      10'b0001000000: n877 = bgb_vsram1_last_read;
      10'b0000100000: n877 = bgb_vsram1_last_read;
      10'b0000010000: n877 = n554;
      10'b0000001000: n877 = bgb_vsram1_last_read;
      10'b0000000100: n877 = bgb_vsram1_last_read;
      10'b0000000010: n877 = bgb_vsram1_last_read;
      10'b0000000001: n877 = n490;
      default: n877 = bgb_vsram1_last_read;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n878 = bgb_enable;
      10'b0100000000: n878 = bgb_enable;
      10'b0010000000: n878 = bgb_enable;
      10'b0001000000: n878 = n634;
      10'b0000100000: n878 = bgb_enable;
      10'b0000010000: n878 = bgb_enable;
      10'b0000001000: n878 = bgb_enable;
      10'b0000000100: n878 = bgb_enable;
      10'b0000000010: n878 = bgb_enable;
      10'b0000000001: n878 = bgb_enable;
      default: n878 = bgb_enable;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n880 = n471_v_bgb_base;
      10'b0100000000: n880 = n471_v_bgb_base;
      10'b0010000000: n880 = n471_v_bgb_base;
      10'b0001000000: n880 = n635;
      10'b0000100000: n880 = n471_v_bgb_base;
      10'b0000010000: n880 = n471_v_bgb_base;
      10'b0000001000: n880 = n471_v_bgb_base;
      10'b0000000100: n880 = n471_v_bgb_base;
      10'b0000000010: n880 = n471_v_bgb_base;
      10'b0000000001: n880 = n471_v_bgb_base;
      default: n880 = n471_v_bgb_base;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n882 = n471_vscroll_mask;
      10'b0100000000: n882 = n471_vscroll_mask;
      10'b0010000000: n882 = n471_vscroll_mask;
      10'b0001000000: n882 = n471_vscroll_mask;
      10'b0000100000: n882 = n471_vscroll_mask;
      10'b0000010000: n882 = n471_vscroll_mask;
      10'b0000001000: n882 = n471_vscroll_mask;
      10'b0000000100: n882 = n471_vscroll_mask;
      10'b0000000010: n882 = n512;
      10'b0000000001: n882 = n471_vscroll_mask;
      default: n882 = n471_vscroll_mask;
    endcase
  /*# vdp:1109:25 */
  always @*
    case (n845)
      10'b1000000000: n883 = n471_hscroll_mask;
      10'b0100000000: n883 = n471_hscroll_mask;
      10'b0010000000: n883 = n471_hscroll_mask;
      10'b0001000000: n883 = n471_hscroll_mask;
      10'b0000100000: n883 = n471_hscroll_mask;
      10'b0000010000: n883 = n471_hscroll_mask;
      10'b0000001000: n883 = n471_hscroll_mask;
      10'b0000000100: n883 = n471_hscroll_mask;
      10'b0000000010: n883 = n506;
      10'b0000000001: n883 = n471_hscroll_mask;
      default: n883 = n471_hscroll_mask;
    endcase
  /*# vdp:1362:39 */
  assign n941 = bga_vram32_do[3:0]; // extract
  /*# vdp:1362:70 */
  assign n942 = bga_vram32_do[11:8]; // extract
  /*# vdp:1362:54 */
  assign n943 = n941 | n942;
  /*# vdp:1362:86 */
  assign n945 = n943 == 4'b0000;
  /*# vdp:1362:20 */
  assign n946 = n945 ? 1'b1 : 1'b0;
  /*# vdp:1363:39 */
  assign n949 = bga_vram32_do[7:4]; // extract
  /*# vdp:1363:70 */
  assign n950 = bga_vram32_do[15:12]; // extract
  /*# vdp:1363:54 */
  assign n951 = n949 | n950;
  /*# vdp:1363:86 */
  assign n953 = n951 == 4'b0000;
  /*# vdp:1363:20 */
  assign n954 = n953 ? 1'b1 : 1'b0;
  /*# vdp:1364:39 */
  assign n957 = bga_vram32_do[19:16]; // extract
  /*# vdp:1364:70 */
  assign n958 = bga_vram32_do[27:24]; // extract
  /*# vdp:1364:54 */
  assign n959 = n957 | n958;
  /*# vdp:1364:86 */
  assign n961 = n959 == 4'b0000;
  /*# vdp:1364:20 */
  assign n962 = n961 ? 1'b1 : 1'b0;
  /*# vdp:1365:39 */
  assign n965 = bga_vram32_do[23:20]; // extract
  /*# vdp:1365:70 */
  assign n966 = bga_vram32_do[31:28]; // extract
  /*# vdp:1365:54 */
  assign n967 = n965 | n966;
  /*# vdp:1365:86 */
  assign n969 = n967 == 4'b0000;
  /*# vdp:1365:20 */
  assign n970 = n969 ? 1'b1 : 1'b0;
  /*# vdp:1370:10 */
  always @*
    n972_v_bga_base = n5355; // (isignal)
  initial
    n972_v_bga_base = 16'bX;
  /*# vdp:1374:10 */
  always @*
    n972_vscroll_mask = n5358; // (isignal)
  initial
    n972_vscroll_mask = 11'bX;
  /*# vdp:1375:10 */
  always @*
    n972_hscroll_mask = n5361; // (isignal)
  initial
    n972_hscroll_mask = 10'bX;
  /*# vdp:1384:18 */
  assign n985 = ~RST_N;
  /*# vdp:1392:44 */
  assign n987 = hv_hcnt == h_int_pos;
  /*# vdp:1392:70 */
  assign n989 = hv_pixdiv == 4'b0000;
  /*# vdp:1392:56 */
  assign n990 = n989 & n987;
  /*# vdp:1393:49 */
  assign n991 = ~vscr;
  /*# vdp:1392:33 */
  assign n992 = n996 ? vsram0_q_b : bga_vsram0_latch;
  /*# vdp:1392:33 */
  assign n993 = n997 ? vsram0_q_b : bga_vsram0_last_read;
  /*# vdp:1392:33 */
  assign n994 = n990 ? whp : whp_latch;
  /*# vdp:1392:33 */
  assign n995 = n990 ? wrigt : wrigt_latch;
  /*# vdp:1392:33 */
  assign n996 = n991 & n990;
  /*# vdp:1392:33 */
  assign n997 = n991 & n990;
  /*# vdp:1403:33 */
  assign n999 = bgen_activate ? 4'b0000 : bgac;
  /*# vdp:1390:25 */
  assign n1001 = bgac == 4'b1001;
  /*# vdp:1407:42 */
  assign n1003 = hsize == 2'b10;
  /*# vdp:1412:64 */
  assign n1005 = {hsize, 8'b11111111};
  /*# vdp:1413:70 */
  assign n1007 = {vsize, 8'b11111111};
  /*# vdp:1413:61 */
  assign n1009 = {1'b0, n1007};
  /*# vdp:1407:33 */
  assign n1011 = n1003 ? 11'b00000000111 : n1009;
  /*# vdp:1407:33 */
  assign n1013 = n1003 ? 10'b0011111111 : n1005;
  /*# vdp:1416:40 */
  assign n1015 = lsm == 2'b11;
  /*# vdp:1417:69 */
  assign n1016 = n1011[9:0]; // extract
  /*# vdp:1417:82 */
  assign n1018 = {n1016, 1'b1};
  /*# vdp:1416:33 */
  assign n1019 = n1015 ? n1018 : n1011;
  /*# vdp:1420:37 */
  assign n1020 = y[7:3]; // extract
  /*# vdp:1420:50 */
  assign n1021 = $unsigned(n1020) < $unsigned(wvp);
  /*# vdp:1421:50 */
  assign n1022 = ~wdown;
  /*# vdp:1420:33 */
  assign n1023 = n1021 ? n1022 : wdown;
  /*# vdp:1426:46 */
  assign n1025 = whp_latch == 5'b00000;
  /*# vdp:1429:50 */
  assign n1026 = ~wrigt_latch;
  /*# vdp:1426:33 */
  assign n1027 = n1025 ? wrigt_latch : n1026;
  /*# vdp:1432:77 */
  assign n1028 = hsc_vram32_do[9:0]; // extract
  /*# vdp:1432:62 */
  assign n1030 = 10'b0000000000 - n1028;
  /*# vdp:1433:48 */
  assign n1031 = n1030[3:0]; // extract
  /*# vdp:1433:61 */
  assign n1033 = n1031 == 4'b0000;
  /*# vdp:1434:70 */
  assign n1035 = n1030 - 10'b0000010000;
  /*# vdp:1437:92 */
  assign n1036 = n1030[3:0]; // extract
  /*# vdp:1437:78 */
  assign n1038 = {6'b000000, n1036};
  /*# vdp:1437:65 */
  assign n1040 = 10'b0000000000 - n1038;
  /*# vdp:1433:33 */
  assign n1042 = n1033 ? 10'b1111110000 : n1040;
  /*# vdp:1433:33 */
  assign n1043 = n1033 ? n1035 : n1030;
  /*# vdp:1440:56 */
  assign n1044 = n1043[9:4]; // extract
  /*# vdp:1440:69 */
  assign n1046 = {n1044, 4'b0000};
  /*# vdp:1440:80 */
  assign n1047 = n1046 & n1013;
  /*# vdp:1406:25 */
  assign n1049 = bgac == 4'b0000;
  /*# vdp:1447:43 */
  assign n1050 = bga_col[5:1]; // extract
  /*# vdp:1447:56 */
  assign n1052 = $unsigned(n1050) <= $unsigned(5'b10011);
  /*# vdp:1448:65 */
  assign n1053 = bga_col[5:1]; // extract
  /*# vdp:1447:33 */
  assign n1055 = n1052 ? n1053 : 5'b00000;
  /*# vdp:1444:25 */
  assign n1057 = bgac == 4'b0001;
  /*# vdp:1454:25 */
  assign n1059 = bgac == 4'b0010;
  /*# vdp:1459:51 */
  assign n1060 = bga_col[5:1]; // extract
  /*# vdp:1459:64 */
  assign n1062 = $unsigned(n1060) <= $unsigned(5'b10011);
  /*# vdp:1462:51 */
  assign n1063 = ~h40;
  /*# vdp:1466:90 */
  assign n1064 = bga_vsram0_last_read & bgb_vsram1_last_read;
  /*# vdp:1464:41 */
  assign n1065 = VSCROLL_BUG ? n1064 : vsram0_q_b;
  /*# vdp:1462:41 */
  assign n1067 = n1063 ? 11'b00000000000 : n1065;
  /*# vdp:1459:41 */
  assign n1068 = n1062 ? vsram0_q_b : n1067;
  /*# vdp:1458:33 */
  assign n1069 = n1071 ? vsram0_q_b : bga_vsram0_last_read;
  /*# vdp:1458:33 */
  assign n1070 = vscr ? n1068 : bga_vsram0_latch;
  /*# vdp:1458:33 */
  assign n1071 = n1062 & vscr;
  /*# vdp:1457:25 */
  assign n1073 = bgac == 4'b0011;
  /*# vdp:1475:48 */
  assign n1074 = win_h | win_v;
  /*# vdp:1476:55 */
  assign n1076 = {2'b00, bg_y};
  /*# vdp:1478:48 */
  assign n1078 = lsm == 2'b11;
  /*# vdp:1481:86 */
  assign n1079 = bga_vsram0_latch[9:0]; // extract
  /*# vdp:1481:68 */
  assign n1081 = {1'b0, n1079};
  /*# vdp:1478:41 */
  assign n1082 = n1078 ? bga_vsram0_latch : n1081;
  /*# vdp:1483:56 */
  assign n1083 = {2'b0, bg_y};  // uext
  /*# vdp:1483:56 */
  assign n1084 = n1083 + n1082;
  /*# vdp:1483:71 */
  assign n1085 = n1084 & n972_vscroll_mask;
  /*# vdp:1475:33 */
  assign n1086 = n1074 ? n1076 : n1085;
  /*# vdp:1474:25 */
  assign n1089 = bgac == 4'b0100;
  /*# vdp:1490:48 */
  assign n1091 = lsm == 2'b11;
  /*# vdp:1491:65 */
  assign n1092 = bga_y[10:4]; // extract
  /*# vdp:1493:65 */
  assign n1093 = bga_y[9:3]; // extract
  /*# vdp:1490:41 */
  assign n1094 = n1091 ? n1092 : n1093;
  /*# vdp:1496:56 */
  assign n1095 = win_h | win_v;
  /*# vdp:1497:70 */
  assign n1097 = {ntwb, 11'b00000000000};
  /*# vdp:1497:97 */
  assign n1098 = bga_pos[9:3]; // extract
  /*# vdp:1497:110 */
  assign n1100 = {n1098, 1'b0};
  /*# vdp:1497:87 */
  assign n1101 = {8'b0, n1100};  // uext
  /*# vdp:1497:87 */
  assign n1102 = n1097 + n1101;
  /*# vdp:1498:56 */
  assign n1103 = ~h40;
  /*# vdp:1499:94 */
  assign n1105 = {n1094, 5'b00000};
  /*# vdp:1499:104 */
  assign n1107 = {n1105, 1'b0};
  /*# vdp:1499:83 */
  assign n1108 = {3'b0, n1107};  // uext
  /*# vdp:1499:83 */
  assign n1109 = n1102 + n1108;
  /*# vdp:1501:94 */
  assign n1111 = {n1094, 6'b000000};
  /*# vdp:1501:105 */
  assign n1113 = {n1111, 1'b0};
  /*# vdp:1501:83 */
  assign n1114 = {2'b0, n1113};  // uext
  /*# vdp:1501:83 */
  assign n1115 = n1102 + n1114;
  /*# vdp:1498:49 */
  assign n1116 = n1103 ? n1109 : n1115;
  /*# vdp:1504:70 */
  assign n1118 = {ntab, 13'b0000000000000};
  /*# vdp:1504:97 */
  assign n1119 = bga_x[9:3]; // extract
  /*# vdp:1504:110 */
  assign n1121 = {n1119, 1'b0};
  /*# vdp:1504:89 */
  assign n1122 = {8'b0, n1121};  // uext
  /*# vdp:1504:89 */
  assign n1123 = n1118 + n1122;
  /*# vdp:1507:94 */
  assign n1125 = {n1094, 5'b00000};
  /*# vdp:1507:104 */
  assign n1127 = {n1125, 1'b0};
  /*# vdp:1507:83 */
  assign n1128 = {3'b0, n1127};  // uext
  /*# vdp:1507:83 */
  assign n1129 = n1123 + n1128;
  /*# vdp:1506:49 */
  assign n1131 = hsize == 2'b00;
  /*# vdp:1506:58 */
  assign n1133 = hsize == 2'b10;
  /*# vdp:1506:58 */
  assign n1134 = n1131 | n1133;
  /*# vdp:1509:94 */
  assign n1136 = {n1094, 6'b000000};
  /*# vdp:1509:105 */
  assign n1138 = {n1136, 1'b0};
  /*# vdp:1509:83 */
  assign n1139 = {2'b0, n1138};  // uext
  /*# vdp:1509:83 */
  assign n1140 = n1123 + n1139;
  /*# vdp:1508:49 */
  assign n1142 = hsize == 2'b01;
  /*# vdp:1511:94 */
  assign n1144 = {n1094, 7'b0000000};
  /*# vdp:1511:106 */
  assign n1146 = {n1144, 1'b0};
  /*# vdp:1511:83 */
  assign n1147 = {1'b0, n1146};  // uext
  /*# vdp:1511:83 */
  assign n1148 = n1123 + n1147;
  /*# vdp:1510:49 */
  assign n1150 = hsize == 2'b11;
  /*# vdp:1505:49 */
  assign n1151 = {n1150, n1142, n1134};
  /*# vdp:1505:49 */
  always @*
    case (n1151)
      3'b100: n1152 = n1148;
      3'b010: n1152 = n1140;
      3'b001: n1152 = n1129;
      default: n1152 = n972_v_bga_base;
    endcase
  /*# vdp:1496:41 */
  assign n1154 = n1095 ? n1116 : n1152;
  /*# vdp:1516:68 */
  assign n1155 = n1154[15:1]; // extract
  /*# vdp:1518:41 */
  assign n1158 = de ? 4'b0110 : 4'b1000;
  /*# vdp:1488:33 */
  assign n1160 = n1163 ? 1'b1 : bga_sel;
  /*# vdp:1488:33 */
  assign n1161 = bga_mapping_en ? n1158 : bgac;
  /*# vdp:1488:33 */
  assign n1162 = bga_mapping_en ? n1155 : bga_vram_addr;
  /*# vdp:1488:33 */
  assign n1163 = de & bga_mapping_en;
  /*# vdp:1488:33 */
  assign n1164 = bga_mapping_en ? de : bga_enable;
  /*# vdp:1488:33 */
  assign n1166 = bga_mapping_en ? n1154 : n972_v_bga_base;
  /*# vdp:1487:25 */
  assign n1169 = bgac == 4'b0101;
  /*# vdp:1527:33 */
  assign n1171 = bga_vram32_ack ? 4'b0111 : bgac;
  /*# vdp:1527:33 */
  assign n1172 = bga_vram32_ack ? bga_vram32_do : bga_nametable_items;
  /*# vdp:1527:33 */
  assign n1174 = bga_vram32_ack ? 1'b0 : bga_sel;
  /*# vdp:1526:25 */
  assign n1176 = bgac == 4'b0110;
  /*# vdp:1551:50 */
  assign n1177 = win_h | win_v;
  /*# vdp:1551:77 */
  assign n1178 = bga_pos[3]; // extract
  /*# vdp:1551:81 */
  assign n1179 = ~n1178;
  /*# vdp:1551:66 */
  assign n1180 = n1179 & n1177;
  /*# vdp:1552:43 */
  assign n1181 = ~win_h;
  /*# vdp:1552:59 */
  assign n1182 = ~win_v;
  /*# vdp:1552:49 */
  assign n1183 = n1182 & n1181;
  /*# vdp:1552:74 */
  assign n1184 = bga_x[3]; // extract
  /*# vdp:1552:78 */
  assign n1185 = ~n1184;
  /*# vdp:1552:65 */
  assign n1186 = n1185 & n1183;
  /*# vdp:1551:88 */
  assign n1187 = n1180 | n1186;
  /*# vdp:1553:82 */
  assign n1188 = bga_nametable_items[15:0]; // extract
  /*# vdp:1555:82 */
  assign n1189 = bga_nametable_items[31:16]; // extract
  /*# vdp:1551:33 */
  assign n1190 = n1187 ? n1188 : n1189;
  /*# vdp:1558:64 */
  assign n1191 = n1190[15]; // extract
  /*# vdp:1559:64 */
  assign n1192 = n1190[14:13]; // extract
  /*# vdp:1560:61 */
  assign n1193 = n1190[11]; // extract
  /*# vdp:1561:40 */
  assign n1195 = lsm == 2'b11;
  /*# vdp:1562:62 */
  assign n1196 = n1190[12]; // extract
  /*# vdp:1563:84 */
  assign n1197 = n1190[9:0]; // extract
  /*# vdp:1563:108 */
  assign n1198 = bga_y[3:0]; // extract
  /*# vdp:1563:99 */
  assign n1199 = ~n1198;
  /*# vdp:1563:97 */
  assign n1200 = {n1197, n1199};
  /*# vdp:1563:122 */
  assign n1202 = {n1200, 1'b0};
  /*# vdp:1565:84 */
  assign n1203 = n1190[9:0]; // extract
  /*# vdp:1565:104 */
  assign n1204 = bga_y[3:0]; // extract
  /*# vdp:1565:97 */
  assign n1205 = {n1203, n1204};
  /*# vdp:1565:117 */
  assign n1207 = {n1205, 1'b0};
  /*# vdp:1562:41 */
  assign n1208 = n1196 ? n1202 : n1207;
  /*# vdp:1568:62 */
  assign n1209 = n1190[12]; // extract
  /*# vdp:1569:84 */
  assign n1210 = n1190[10:0]; // extract
  /*# vdp:1569:109 */
  assign n1211 = bga_y[2:0]; // extract
  /*# vdp:1569:100 */
  assign n1212 = ~n1211;
  /*# vdp:1569:98 */
  assign n1213 = {n1210, n1212};
  /*# vdp:1569:123 */
  assign n1215 = {n1213, 1'b0};
  /*# vdp:1571:84 */
  assign n1216 = n1190[10:0]; // extract
  /*# vdp:1571:105 */
  assign n1217 = bga_y[2:0]; // extract
  /*# vdp:1571:98 */
  assign n1218 = {n1216, n1217};
  /*# vdp:1571:118 */
  assign n1220 = {n1218, 1'b0};
  /*# vdp:1568:41 */
  assign n1221 = n1209 ? n1215 : n1220;
  /*# vdp:1561:33 */
  assign n1222 = n1195 ? n1208 : n1221;
  /*# vdp:1575:33 */
  assign n1224 = bga_enable ? 1'b1 : bga_sel;
  /*# vdp:1547:25 */
  assign n1226 = bgac == 4'b0111;
  /*# vdp:1581:68 */
  assign n1227 = ~bga_sel;
  /*# vdp:1581:57 */
  assign n1228 = bga_vram32_ack | n1227;
  /*# vdp:1581:88 */
  assign n1229 = ~bga_enable;
  /*# vdp:1581:74 */
  assign n1230 = n1228 | n1229;
  /*# vdp:1584:54 */
  assign n1231 = ~SVP_QUIRK;
  /*# vdp:1584:68 */
  assign n1232 = {1'b0, bg_y};  // uext
  /*# vdp:1584:68 */
  assign n1234 = n1232 != 10'b0011011111;
  /*# vdp:1584:60 */
  assign n1235 = n1231 | n1234;
  /*# vdp:1581:33 */
  assign n1237 = n1423 ? 1'b1 : bga_colinfo_we_a;
  /*# vdp:1588:70 */
  assign n1238 = bga_pos[8:0]; // extract
  /*# vdp:1589:56 */
  assign n1239 = win_h | win_v;
  /*# vdp:1590:68 */
  assign n1240 = bga_pos[3:0]; // extract
  /*# vdp:1592:66 */
  assign n1241 = bga_x[3:0]; // extract
  /*# vdp:1589:41 */
  assign n1242 = n1239 ? n1240 : n1241;
  /*# vdp:1594:54 */
  assign n1243 = n1242[2:0]; // extract
  /*# vdp:1597:97 */
  assign n1244 = bga_transp0 ^ bga_transp1;
  /*# vdp:1597:114 */
  assign n1245 = {n1244, t_bga_pri};
  /*# vdp:1597:126 */
  assign n1246 = {n1245, t_bga_pal};
  /*# vdp:1597:153 */
  assign n1247 = bga_vram32_do[3:0]; // extract
  /*# vdp:1597:138 */
  assign n1248 = {n1246, n1247};
  /*# vdp:1599:97 */
  assign n1249 = bga_transp2 ^ bga_transp3;
  /*# vdp:1599:114 */
  assign n1250 = {n1249, t_bga_pri};
  /*# vdp:1599:126 */
  assign n1251 = {n1250, t_bga_pal};
  /*# vdp:1599:153 */
  assign n1252 = bga_vram32_do[31:28]; // extract
  /*# vdp:1599:138 */
  assign n1253 = {n1251, n1252};
  /*# vdp:1596:57 */
  assign n1254 = bga_hf ? n1248 : n1253;
  /*# vdp:1595:49 */
  assign n1256 = n1243 == 3'b100;
  /*# vdp:1603:97 */
  assign n1257 = bga_transp0 ^ bga_transp1;
  /*# vdp:1603:114 */
  assign n1258 = {n1257, t_bga_pri};
  /*# vdp:1603:126 */
  assign n1259 = {n1258, t_bga_pal};
  /*# vdp:1603:153 */
  assign n1260 = bga_vram32_do[7:4]; // extract
  /*# vdp:1603:138 */
  assign n1261 = {n1259, n1260};
  /*# vdp:1605:97 */
  assign n1262 = bga_transp2 ^ bga_transp3;
  /*# vdp:1605:114 */
  assign n1263 = {n1262, t_bga_pri};
  /*# vdp:1605:126 */
  assign n1264 = {n1263, t_bga_pal};
  /*# vdp:1605:153 */
  assign n1265 = bga_vram32_do[27:24]; // extract
  /*# vdp:1605:138 */
  assign n1266 = {n1264, n1265};
  /*# vdp:1602:57 */
  assign n1267 = bga_hf ? n1261 : n1266;
  /*# vdp:1601:49 */
  assign n1269 = n1243 == 3'b101;
  /*# vdp:1609:97 */
  assign n1270 = bga_transp0 ^ bga_transp1;
  /*# vdp:1609:114 */
  assign n1271 = {n1270, t_bga_pri};
  /*# vdp:1609:126 */
  assign n1272 = {n1271, t_bga_pal};
  /*# vdp:1609:153 */
  assign n1273 = bga_vram32_do[11:8]; // extract
  /*# vdp:1609:138 */
  assign n1274 = {n1272, n1273};
  /*# vdp:1611:97 */
  assign n1275 = bga_transp2 ^ bga_transp3;
  /*# vdp:1611:114 */
  assign n1276 = {n1275, t_bga_pri};
  /*# vdp:1611:126 */
  assign n1277 = {n1276, t_bga_pal};
  /*# vdp:1611:153 */
  assign n1278 = bga_vram32_do[23:20]; // extract
  /*# vdp:1611:138 */
  assign n1279 = {n1277, n1278};
  /*# vdp:1608:57 */
  assign n1280 = bga_hf ? n1274 : n1279;
  /*# vdp:1607:49 */
  assign n1282 = n1243 == 3'b110;
  /*# vdp:1615:97 */
  assign n1283 = bga_transp0 ^ bga_transp1;
  /*# vdp:1615:114 */
  assign n1284 = {n1283, t_bga_pri};
  /*# vdp:1615:126 */
  assign n1285 = {n1284, t_bga_pal};
  /*# vdp:1615:153 */
  assign n1286 = bga_vram32_do[15:12]; // extract
  /*# vdp:1615:138 */
  assign n1287 = {n1285, n1286};
  /*# vdp:1617:97 */
  assign n1288 = bga_transp2 ^ bga_transp3;
  /*# vdp:1617:114 */
  assign n1289 = {n1288, t_bga_pri};
  /*# vdp:1617:126 */
  assign n1290 = {n1289, t_bga_pal};
  /*# vdp:1617:153 */
  assign n1291 = bga_vram32_do[19:16]; // extract
  /*# vdp:1617:138 */
  assign n1292 = {n1290, n1291};
  /*# vdp:1614:57 */
  assign n1293 = bga_hf ? n1287 : n1292;
  /*# vdp:1613:49 */
  assign n1295 = n1243 == 3'b111;
  /*# vdp:1621:97 */
  assign n1296 = bga_transp2 ^ bga_transp3;
  /*# vdp:1621:114 */
  assign n1297 = {n1296, t_bga_pri};
  /*# vdp:1621:126 */
  assign n1298 = {n1297, t_bga_pal};
  /*# vdp:1621:153 */
  assign n1299 = bga_vram32_do[19:16]; // extract
  /*# vdp:1621:138 */
  assign n1300 = {n1298, n1299};
  /*# vdp:1623:97 */
  assign n1301 = bga_transp0 ^ bga_transp1;
  /*# vdp:1623:114 */
  assign n1302 = {n1301, t_bga_pri};
  /*# vdp:1623:126 */
  assign n1303 = {n1302, t_bga_pal};
  /*# vdp:1623:153 */
  assign n1304 = bga_vram32_do[15:12]; // extract
  /*# vdp:1623:138 */
  assign n1305 = {n1303, n1304};
  /*# vdp:1620:57 */
  assign n1306 = bga_hf ? n1300 : n1305;
  /*# vdp:1619:49 */
  assign n1308 = n1243 == 3'b000;
  /*# vdp:1627:97 */
  assign n1309 = bga_transp2 ^ bga_transp3;
  /*# vdp:1627:114 */
  assign n1310 = {n1309, t_bga_pri};
  /*# vdp:1627:126 */
  assign n1311 = {n1310, t_bga_pal};
  /*# vdp:1627:153 */
  assign n1312 = bga_vram32_do[23:20]; // extract
  /*# vdp:1627:138 */
  assign n1313 = {n1311, n1312};
  /*# vdp:1629:97 */
  assign n1314 = bga_transp0 ^ bga_transp1;
  /*# vdp:1629:114 */
  assign n1315 = {n1314, t_bga_pri};
  /*# vdp:1629:126 */
  assign n1316 = {n1315, t_bga_pal};
  /*# vdp:1629:153 */
  assign n1317 = bga_vram32_do[11:8]; // extract
  /*# vdp:1629:138 */
  assign n1318 = {n1316, n1317};
  /*# vdp:1626:57 */
  assign n1319 = bga_hf ? n1313 : n1318;
  /*# vdp:1625:49 */
  assign n1321 = n1243 == 3'b001;
  /*# vdp:1633:97 */
  assign n1322 = bga_transp2 ^ bga_transp3;
  /*# vdp:1633:114 */
  assign n1323 = {n1322, t_bga_pri};
  /*# vdp:1633:126 */
  assign n1324 = {n1323, t_bga_pal};
  /*# vdp:1633:153 */
  assign n1325 = bga_vram32_do[27:24]; // extract
  /*# vdp:1633:138 */
  assign n1326 = {n1324, n1325};
  /*# vdp:1635:97 */
  assign n1327 = bga_transp0 ^ bga_transp1;
  /*# vdp:1635:114 */
  assign n1328 = {n1327, t_bga_pri};
  /*# vdp:1635:126 */
  assign n1329 = {n1328, t_bga_pal};
  /*# vdp:1635:153 */
  assign n1330 = bga_vram32_do[7:4]; // extract
  /*# vdp:1635:138 */
  assign n1331 = {n1329, n1330};
  /*# vdp:1632:57 */
  assign n1332 = bga_hf ? n1326 : n1331;
  /*# vdp:1631:49 */
  assign n1334 = n1243 == 3'b010;
  /*# vdp:1639:97 */
  assign n1335 = bga_transp2 ^ bga_transp3;
  /*# vdp:1639:114 */
  assign n1336 = {n1335, t_bga_pri};
  /*# vdp:1639:126 */
  assign n1337 = {n1336, t_bga_pal};
  /*# vdp:1639:153 */
  assign n1338 = bga_vram32_do[31:28]; // extract
  /*# vdp:1639:138 */
  assign n1339 = {n1337, n1338};
  /*# vdp:1641:97 */
  assign n1340 = bga_transp0 ^ bga_transp1;
  /*# vdp:1641:114 */
  assign n1341 = {n1340, t_bga_pri};
  /*# vdp:1641:126 */
  assign n1342 = {n1341, t_bga_pal};
  /*# vdp:1641:153 */
  assign n1343 = bga_vram32_do[3:0]; // extract
  /*# vdp:1641:138 */
  assign n1344 = {n1342, n1343};
  /*# vdp:1638:57 */
  assign n1345 = bga_hf ? n1339 : n1344;
  /*# vdp:1637:49 */
  assign n1347 = n1243 == 3'b011;
  /*# vdp:1594:41 */
  assign n1348 = {n1347, n1334, n1321, n1308, n1295, n1282, n1269, n1256};
  /*# vdp:1594:41 */
  always @*
    case (n1348)
      8'b10000000: n1349 = n1345;
      8'b01000000: n1349 = n1332;
      8'b00100000: n1349 = n1319;
      8'b00010000: n1349 = n1306;
      8'b00001000: n1349 = n1293;
      8'b00000100: n1349 = n1280;
      8'b00000010: n1349 = n1267;
      8'b00000001: n1349 = n1254;
      default: n1349 = bga_colinfo_d_a;
    endcase
  /*# vdp:1646:55 */
  assign n1350 = ~bga_enable;
  /*# vdp:1646:67 */
  assign n1351 = ~de;
  /*# vdp:1646:61 */
  assign n1352 = n1350 | n1351;
  /*# vdp:1647:73 */
  assign n1354 = {2'b00, bgcol};
  /*# vdp:1646:41 */
  assign n1355 = n1352 ? n1354 : n1349;
  /*# vdp:1650:57 */
  assign n1357 = bga_x + 10'b0000000001;
  /*# vdp:1650:62 */
  assign n1358 = n1357 & n972_hscroll_mask;
  /*# vdp:1651:65 */
  assign n1360 = bga_pos + 10'b0000000001;
  /*# vdp:1653:52 */
  assign n1361 = n1242[2:0]; // extract
  /*# vdp:1653:65 */
  assign n1363 = n1361 == 3'b111;
  /*# vdp:1654:60 */
  assign n1364 = n1242[3]; // extract
  /*# vdp:1654:64 */
  assign n1365 = ~n1364;
  /*# vdp:1654:49 */
  assign n1368 = n1365 ? 4'b0111 : 4'b0001;
  /*# vdp:1653:41 */
  assign n1370 = n1363 ? n1368 : 4'b1000;
  /*# vdp:1663:72 */
  assign n1371 = ~wrigt_latch;
  /*# vdp:1663:56 */
  assign n1372 = n1371 & win_h;
  /*# vdp:1663:89 */
  assign n1373 = bga_pos[3:0]; // extract
  /*# vdp:1663:102 */
  assign n1375 = n1373 == 4'b1111;
  /*# vdp:1663:78 */
  assign n1376 = n1375 & n1372;
  /*# vdp:1663:127 */
  assign n1377 = n1360[8:4]; // extract
  /*# vdp:1663:140 */
  assign n1378 = n1377 == whp_latch;
  /*# vdp:1663:111 */
  assign n1379 = n1378 & n1376;
  /*# vdp:1668:58 */
  assign n1380 = ~win_v;
  /*# vdp:1668:73 */
  assign n1381 = bga_x[3:0]; // extract
  /*# vdp:1668:86 */
  assign n1383 = n1381 != 4'b1111;
  /*# vdp:1668:64 */
  assign n1384 = n1383 & n1380;
  /*# vdp:1668:49 */
  assign n1386 = n1384 ? 4'b1000 : n1370;
  /*# vdp:1671:53 */
  assign n1387 = ~win_h;
  /*# vdp:1671:59 */
  assign n1388 = wrigt_latch & n1387;
  /*# vdp:1671:92 */
  assign n1389 = bga_pos[3:0]; // extract
  /*# vdp:1671:105 */
  assign n1391 = n1389 == 4'b1111;
  /*# vdp:1671:81 */
  assign n1392 = n1391 & n1388;
  /*# vdp:1671:130 */
  assign n1393 = n1360[8:4]; // extract
  /*# vdp:1671:143 */
  assign n1394 = n1393 == whp_latch;
  /*# vdp:1671:114 */
  assign n1395 = n1394 & n1392;
  /*# vdp:1671:41 */
  assign n1397 = n1395 ? 4'b0001 : n1370;
  /*# vdp:1671:41 */
  assign n1399 = n1395 ? 1'b1 : win_h;
  /*# vdp:1663:41 */
  assign n1400 = n1379 ? n1386 : n1397;
  /*# vdp:1663:41 */
  assign n1402 = n1379 ? 1'b0 : n1399;
  /*# vdp:1678:49 */
  assign n1403 = bga_x[2:0]; // extract
  /*# vdp:1678:62 */
  assign n1405 = n1403 == 3'b111;
  /*# vdp:1679:68 */
  assign n1407 = bga_col + 7'b0000001;
  /*# vdp:1680:57 */
  assign n1408 = ~h40;
  /*# vdp:1680:75 */
  assign n1410 = bga_col == 7'b0011111;
  /*# vdp:1680:63 */
  assign n1411 = n1410 & n1408;
  /*# vdp:1680:107 */
  assign n1413 = bga_col == 7'b0100111;
  /*# vdp:1680:95 */
  assign n1414 = n1413 & h40;
  /*# vdp:1680:81 */
  assign n1415 = n1411 | n1414;
  /*# vdp:1678:41 */
  assign n1417 = n1418 ? 4'b1001 : n1400;
  /*# vdp:1678:41 */
  assign n1418 = n1415 & n1405;
  /*# vdp:1581:33 */
  assign n1419 = n1426 ? n1407 : bga_col;
  /*# vdp:1581:33 */
  assign n1420 = n1230 ? n1417 : bgac;
  /*# vdp:1581:33 */
  assign n1421 = n1230 ? n1238 : bga_colinfo_addr_a;
  /*# vdp:1581:33 */
  assign n1422 = n1230 ? n1355 : bga_colinfo_d_a;
  /*# vdp:1581:33 */
  assign n1423 = n1235 & n1230;
  /*# vdp:1581:33 */
  assign n1424 = n1230 ? n1358 : bga_x;
  /*# vdp:1581:33 */
  assign n1425 = n1230 ? n1360 : bga_pos;
  /*# vdp:1581:33 */
  assign n1426 = n1405 & n1230;
  /*# vdp:1581:33 */
  assign n1428 = n1230 ? 1'b0 : bga_sel;
  /*# vdp:1581:33 */
  assign n1429 = n1230 ? n1402 : win_h;
  /*# vdp:1580:25 */
  assign n1433 = bgac == 4'b1000;
  /*# vdp:1389:25 */
  assign n1434 = {n1433, n1226, n1176, n1169, n1089, n1073, n1059, n1057, n1049, n1001};
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1436 = vsram0_addr_b;
      10'b0100000000: n1436 = vsram0_addr_b;
      10'b0010000000: n1436 = vsram0_addr_b;
      10'b0001000000: n1436 = vsram0_addr_b;
      10'b0000100000: n1436 = vsram0_addr_b;
      10'b0000010000: n1436 = vsram0_addr_b;
      10'b0000001000: n1436 = vsram0_addr_b;
      10'b0000000100: n1436 = n1055;
      10'b0000000010: n1436 = vsram0_addr_b;
      10'b0000000001: n1436 = 5'b00000;
      default: n1436 = vsram0_addr_b;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1437 = whp_latch;
      10'b0100000000: n1437 = whp_latch;
      10'b0010000000: n1437 = whp_latch;
      10'b0001000000: n1437 = whp_latch;
      10'b0000100000: n1437 = whp_latch;
      10'b0000010000: n1437 = whp_latch;
      10'b0000001000: n1437 = whp_latch;
      10'b0000000100: n1437 = whp_latch;
      10'b0000000010: n1437 = whp_latch;
      10'b0000000001: n1437 = n994;
      default: n1437 = whp_latch;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1438 = wrigt_latch;
      10'b0100000000: n1438 = wrigt_latch;
      10'b0010000000: n1438 = wrigt_latch;
      10'b0001000000: n1438 = wrigt_latch;
      10'b0000100000: n1438 = wrigt_latch;
      10'b0000010000: n1438 = wrigt_latch;
      10'b0000001000: n1438 = wrigt_latch;
      10'b0000000100: n1438 = wrigt_latch;
      10'b0000000010: n1438 = wrigt_latch;
      10'b0000000001: n1438 = n995;
      default: n1438 = wrigt_latch;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1445 = n1420;
      10'b0100000000: n1445 = 4'b1000;
      10'b0010000000: n1445 = n1171;
      10'b0001000000: n1445 = n1161;
      10'b0000100000: n1445 = 4'b0101;
      10'b0000010000: n1445 = 4'b0100;
      10'b0000001000: n1445 = 4'b0011;
      10'b0000000100: n1445 = 4'b0010;
      10'b0000000010: n1445 = 4'b0001;
      10'b0000000001: n1445 = n999;
      default: n1445 = bgac;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1447 = n1421;
      10'b0100000000: n1447 = bga_colinfo_addr_a;
      10'b0010000000: n1447 = bga_colinfo_addr_a;
      10'b0001000000: n1447 = bga_colinfo_addr_a;
      10'b0000100000: n1447 = bga_colinfo_addr_a;
      10'b0000010000: n1447 = bga_colinfo_addr_a;
      10'b0000001000: n1447 = bga_colinfo_addr_a;
      10'b0000000100: n1447 = bga_colinfo_addr_a;
      10'b0000000010: n1447 = bga_colinfo_addr_a;
      10'b0000000001: n1447 = 9'b000000000;
      default: n1447 = bga_colinfo_addr_a;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1448 = n1422;
      10'b0100000000: n1448 = bga_colinfo_d_a;
      10'b0010000000: n1448 = bga_colinfo_d_a;
      10'b0001000000: n1448 = bga_colinfo_d_a;
      10'b0000100000: n1448 = bga_colinfo_d_a;
      10'b0000010000: n1448 = bga_colinfo_d_a;
      10'b0000001000: n1448 = bga_colinfo_d_a;
      10'b0000000100: n1448 = bga_colinfo_d_a;
      10'b0000000010: n1448 = bga_colinfo_d_a;
      10'b0000000001: n1448 = bga_colinfo_d_a;
      default: n1448 = bga_colinfo_d_a;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1453 = n1237;
      10'b0100000000: n1453 = 1'b0;
      10'b0010000000: n1453 = bga_colinfo_we_a;
      10'b0001000000: n1453 = bga_colinfo_we_a;
      10'b0000100000: n1453 = bga_colinfo_we_a;
      10'b0000010000: n1453 = bga_colinfo_we_a;
      10'b0000001000: n1453 = bga_colinfo_we_a;
      10'b0000000100: n1453 = 1'b0;
      10'b0000000010: n1453 = bga_colinfo_we_a;
      10'b0000000001: n1453 = 1'b0;
      default: n1453 = 1'b0;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1454 = n1424;
      10'b0100000000: n1454 = bga_x;
      10'b0010000000: n1454 = bga_x;
      10'b0001000000: n1454 = bga_x;
      10'b0000100000: n1454 = bga_x;
      10'b0000010000: n1454 = bga_x;
      10'b0000001000: n1454 = bga_x;
      10'b0000000100: n1454 = bga_x;
      10'b0000000010: n1454 = n1047;
      10'b0000000001: n1454 = bga_x;
      default: n1454 = bga_x;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1455 = n1425;
      10'b0100000000: n1455 = bga_pos;
      10'b0010000000: n1455 = bga_pos;
      10'b0001000000: n1455 = bga_pos;
      10'b0000100000: n1455 = bga_pos;
      10'b0000010000: n1455 = bga_pos;
      10'b0000001000: n1455 = bga_pos;
      10'b0000000100: n1455 = bga_pos;
      10'b0000000010: n1455 = n1042;
      10'b0000000001: n1455 = bga_pos;
      default: n1455 = bga_pos;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1457 = n1419;
      10'b0100000000: n1457 = bga_col;
      10'b0010000000: n1457 = bga_col;
      10'b0001000000: n1457 = bga_col;
      10'b0000100000: n1457 = bga_col;
      10'b0000010000: n1457 = bga_col;
      10'b0000001000: n1457 = bga_col;
      10'b0000000100: n1457 = bga_col;
      10'b0000000010: n1457 = 7'b1111110;
      10'b0000000001: n1457 = bga_col;
      default: n1457 = bga_col;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1458 = bga_y;
      10'b0100000000: n1458 = bga_y;
      10'b0010000000: n1458 = bga_y;
      10'b0001000000: n1458 = bga_y;
      10'b0000100000: n1458 = n1086;
      10'b0000010000: n1458 = bga_y;
      10'b0000001000: n1458 = bga_y;
      10'b0000000100: n1458 = bga_y;
      10'b0000000010: n1458 = bga_y;
      10'b0000000001: n1458 = bga_y;
      default: n1458 = bga_y;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1459 = t_bga_pri;
      10'b0100000000: n1459 = n1191;
      10'b0010000000: n1459 = t_bga_pri;
      10'b0001000000: n1459 = t_bga_pri;
      10'b0000100000: n1459 = t_bga_pri;
      10'b0000010000: n1459 = t_bga_pri;
      10'b0000001000: n1459 = t_bga_pri;
      10'b0000000100: n1459 = t_bga_pri;
      10'b0000000010: n1459 = t_bga_pri;
      10'b0000000001: n1459 = t_bga_pri;
      default: n1459 = t_bga_pri;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1460 = t_bga_pal;
      10'b0100000000: n1460 = n1192;
      10'b0010000000: n1460 = t_bga_pal;
      10'b0001000000: n1460 = t_bga_pal;
      10'b0000100000: n1460 = t_bga_pal;
      10'b0000010000: n1460 = t_bga_pal;
      10'b0000001000: n1460 = t_bga_pal;
      10'b0000000100: n1460 = t_bga_pal;
      10'b0000000010: n1460 = t_bga_pal;
      10'b0000000001: n1460 = t_bga_pal;
      default: n1460 = t_bga_pal;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1461 = bga_hf;
      10'b0100000000: n1461 = n1193;
      10'b0010000000: n1461 = bga_hf;
      10'b0001000000: n1461 = bga_hf;
      10'b0000100000: n1461 = bga_hf;
      10'b0000010000: n1461 = bga_hf;
      10'b0000001000: n1461 = bga_hf;
      10'b0000000100: n1461 = bga_hf;
      10'b0000000010: n1461 = bga_hf;
      10'b0000000001: n1461 = bga_hf;
      default: n1461 = bga_hf;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1462 = bga_nametable_items;
      10'b0100000000: n1462 = bga_nametable_items;
      10'b0010000000: n1462 = n1172;
      10'b0001000000: n1462 = bga_nametable_items;
      10'b0000100000: n1462 = bga_nametable_items;
      10'b0000010000: n1462 = bga_nametable_items;
      10'b0000001000: n1462 = bga_nametable_items;
      10'b0000000100: n1462 = bga_nametable_items;
      10'b0000000010: n1462 = bga_nametable_items;
      10'b0000000001: n1462 = bga_nametable_items;
      default: n1462 = bga_nametable_items;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1463 = bga_vram_addr;
      10'b0100000000: n1463 = n1222;
      10'b0010000000: n1463 = bga_vram_addr;
      10'b0001000000: n1463 = n1162;
      10'b0000100000: n1463 = bga_vram_addr;
      10'b0000010000: n1463 = bga_vram_addr;
      10'b0000001000: n1463 = bga_vram_addr;
      10'b0000000100: n1463 = bga_vram_addr;
      10'b0000000010: n1463 = bga_vram_addr;
      10'b0000000001: n1463 = bga_vram_addr;
      default: n1463 = bga_vram_addr;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1466 = n1428;
      10'b0100000000: n1466 = n1224;
      10'b0010000000: n1466 = n1174;
      10'b0001000000: n1466 = n1160;
      10'b0000100000: n1466 = bga_sel;
      10'b0000010000: n1466 = bga_sel;
      10'b0000001000: n1466 = bga_sel;
      10'b0000000100: n1466 = bga_sel;
      10'b0000000010: n1466 = bga_sel;
      10'b0000000001: n1466 = 1'b0;
      default: n1466 = 1'b0;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1467 = bga_vsram0_latch;
      10'b0100000000: n1467 = bga_vsram0_latch;
      10'b0010000000: n1467 = bga_vsram0_latch;
      10'b0001000000: n1467 = bga_vsram0_latch;
      10'b0000100000: n1467 = bga_vsram0_latch;
      10'b0000010000: n1467 = n1070;
      10'b0000001000: n1467 = bga_vsram0_latch;
      10'b0000000100: n1467 = bga_vsram0_latch;
      10'b0000000010: n1467 = bga_vsram0_latch;
      10'b0000000001: n1467 = n992;
      default: n1467 = bga_vsram0_latch;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1468 = bga_vsram0_last_read;
      10'b0100000000: n1468 = bga_vsram0_last_read;
      10'b0010000000: n1468 = bga_vsram0_last_read;
      10'b0001000000: n1468 = bga_vsram0_last_read;
      10'b0000100000: n1468 = bga_vsram0_last_read;
      10'b0000010000: n1468 = n1069;
      10'b0000001000: n1468 = bga_vsram0_last_read;
      10'b0000000100: n1468 = bga_vsram0_last_read;
      10'b0000000010: n1468 = bga_vsram0_last_read;
      10'b0000000001: n1468 = n993;
      default: n1468 = bga_vsram0_last_read;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1469 = win_v;
      10'b0100000000: n1469 = win_v;
      10'b0010000000: n1469 = win_v;
      10'b0001000000: n1469 = win_v;
      10'b0000100000: n1469 = win_v;
      10'b0000010000: n1469 = win_v;
      10'b0000001000: n1469 = win_v;
      10'b0000000100: n1469 = win_v;
      10'b0000000010: n1469 = n1023;
      10'b0000000001: n1469 = win_v;
      default: n1469 = win_v;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1470 = n1429;
      10'b0100000000: n1470 = win_h;
      10'b0010000000: n1470 = win_h;
      10'b0001000000: n1470 = win_h;
      10'b0000100000: n1470 = win_h;
      10'b0000010000: n1470 = win_h;
      10'b0000001000: n1470 = win_h;
      10'b0000000100: n1470 = win_h;
      10'b0000000010: n1470 = n1027;
      10'b0000000001: n1470 = win_h;
      default: n1470 = win_h;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1471 = bga_enable;
      10'b0100000000: n1471 = bga_enable;
      10'b0010000000: n1471 = bga_enable;
      10'b0001000000: n1471 = n1164;
      10'b0000100000: n1471 = bga_enable;
      10'b0000010000: n1471 = bga_enable;
      10'b0000001000: n1471 = bga_enable;
      10'b0000000100: n1471 = bga_enable;
      10'b0000000010: n1471 = bga_enable;
      10'b0000000001: n1471 = bga_enable;
      default: n1471 = bga_enable;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1474 = n972_v_bga_base;
      10'b0100000000: n1474 = n972_v_bga_base;
      10'b0010000000: n1474 = n972_v_bga_base;
      10'b0001000000: n1474 = n1166;
      10'b0000100000: n1474 = n972_v_bga_base;
      10'b0000010000: n1474 = n972_v_bga_base;
      10'b0000001000: n1474 = n972_v_bga_base;
      10'b0000000100: n1474 = n972_v_bga_base;
      10'b0000000010: n1474 = n972_v_bga_base;
      10'b0000000001: n1474 = n972_v_bga_base;
      default: n1474 = n972_v_bga_base;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1478 = n972_vscroll_mask;
      10'b0100000000: n1478 = n972_vscroll_mask;
      10'b0010000000: n1478 = n972_vscroll_mask;
      10'b0001000000: n1478 = n972_vscroll_mask;
      10'b0000100000: n1478 = n972_vscroll_mask;
      10'b0000010000: n1478 = n972_vscroll_mask;
      10'b0000001000: n1478 = n972_vscroll_mask;
      10'b0000000100: n1478 = n972_vscroll_mask;
      10'b0000000010: n1478 = n1019;
      10'b0000000001: n1478 = n972_vscroll_mask;
      default: n1478 = n972_vscroll_mask;
    endcase
  /*# vdp:1389:25 */
  always @*
    case (n1434)
      10'b1000000000: n1479 = n972_hscroll_mask;
      10'b0100000000: n1479 = n972_hscroll_mask;
      10'b0010000000: n1479 = n972_hscroll_mask;
      10'b0001000000: n1479 = n972_hscroll_mask;
      10'b0000100000: n1479 = n972_hscroll_mask;
      10'b0000010000: n1479 = n972_hscroll_mask;
      10'b0000001000: n1479 = n972_hscroll_mask;
      10'b0000000100: n1479 = n972_hscroll_mask;
      10'b0000000010: n1479 = n1013;
      10'b0000000001: n1479 = n972_hscroll_mask;
      default: n1479 = n972_hscroll_mask;
    endcase
  /*# vdp:1696:62 */
  assign n1551 = h40 ? 7'b1010000 : 7'b1000000;
  /*# vdp:1699:98 */
  assign n1554 = ~OBJ_LIMIT_HIGH_EN;
  /*# vdp:1699:76 */
  assign n1555 = n1554 & h40;
  /*# vdp:1699:61 */
  assign n1556 = n1555 ? 6'b010100 : n1559;
  /*# vdp:1700:97 */
  assign n1558 = OBJ_LIMIT_HIGH_EN & h40;
  /*# vdp:1699:104 */
  assign n1559 = n1558 ? 6'b101000 : n1564;
  /*# vdp:1701:86 */
  assign n1561 = ~h40;
  /*# vdp:1701:114 */
  assign n1562 = ~OBJ_LIMIT_HIGH_EN;
  /*# vdp:1701:92 */
  assign n1563 = n1562 & n1561;
  /*# vdp:1700:125 */
  assign n1564 = n1563 ? 6'b010000 : 6'b100000;
  /*# vdp:1702:91 */
  assign n1566 = ~h40;
  /*# vdp:1702:97 */
  assign n1567 = OBJ_LIMIT_HIGH_EN & n1566;
  /*# vdp:1708:18 */
  assign n1572 = ~RST_N;
  /*# vdp:1715:45 */
  assign n1574 = obj_cache_we[0]; // extract
  /*# vdp:1715:49 */
  assign n1576 = {n1574, 1'b0};
  /*# vdp:1717:43 */
  assign n1577 = dt_vram_addr[15:2]; // extract
  /*# vdp:1717:65 */
  assign n1579 = {satb, 6'b000000};
  /*# vdp:1717:57 */
  assign n1580 = n1577 - n1579;
  /*# vdp:1719:34 */
  assign n1581 = dt_vram_sel_d != dt_vram_sel;
  /*# vdp:1719:65 */
  assign n1582 = ~dt_vram_rnw;
  /*# vdp:1719:49 */
  assign n1583 = n1582 & n1581;
  /*# vdp:1720:32 */
  assign n1584 = dt_vram_addr[1]; // extract
  /*# vdp:1720:36 */
  assign n1585 = ~n1584;
  /*# vdp:1719:71 */
  assign n1586 = n1585 & n1583;
  /*# vdp:1720:57 */
  assign n1587 = {7'b0, obj_max_frame};  // uext
  /*# vdp:1720:57 */
  assign n1588 = $unsigned(n1580) < $unsigned(n1587);
  /*# vdp:1720:42 */
  assign n1589 = n1588 & n1586;
  /*# vdp:1722:56 */
  assign n1590 = n1580[6:0]; // extract
  /*# vdp:1723:51 */
  assign n1591 = {dt_vram_di, dt_vram_di};
  /*# vdp:1724:56 */
  assign n1592 = dt_vram_addr[0]; // extract
  /*# vdp:1724:64 */
  assign n1593 = ~dt_vram_uds_n;
  /*# vdp:1724:60 */
  assign n1594 = n1592 & n1593;
  /*# vdp:1725:56 */
  assign n1595 = dt_vram_addr[0]; // extract
  /*# vdp:1725:64 */
  assign n1596 = ~dt_vram_lds_n;
  /*# vdp:1725:60 */
  assign n1597 = n1595 & n1596;
  /*# vdp:1726:60 */
  assign n1598 = dt_vram_addr[0]; // extract
  /*# vdp:1726:44 */
  assign n1599 = ~n1598;
  /*# vdp:1726:68 */
  assign n1600 = ~dt_vram_uds_n;
  /*# vdp:1726:64 */
  assign n1601 = n1599 & n1600;
  /*# vdp:1727:60 */
  assign n1602 = dt_vram_addr[0]; // extract
  /*# vdp:1727:44 */
  assign n1603 = ~n1602;
  /*# vdp:1727:68 */
  assign n1604 = ~dt_vram_lds_n;
  /*# vdp:1727:64 */
  assign n1605 = n1603 & n1604;
  /*# vdp:1719:17 */
  assign n1608 = {n1594, n1597, n1601, n1605};
  /*# vdp:1719:17 */
  assign n1611 = n1589 ? 2'b01 : n1576;
  /*# vdp:1744:18 */
  assign n1630 = ~RST_N;
  /*# vdp:1753:25 */
  assign n1633 = sp1c == 3'b000;
  /*# vdp:1763:49 */
  assign n1634 = de & sp1_en;
  /*# vdp:1763:33 */
  assign n1636 = n1634 ? 3'b010 : sp1c;
  /*# vdp:1763:33 */
  assign n1637 = n1634 ? obj_next : obj_cache_addr_rd_sp1;
  /*# vdp:1769:64 */
  assign n1639 = sp1_steps + 7'b0000001;
  /*# vdp:1768:33 */
  assign n1640 = sp1_en ? n1639 : sp1_steps;
  /*# vdp:1771:46 */
  assign n1641 = sp1_steps == obj_max_frame;
  /*# vdp:1771:33 */
  assign n1643 = n1641 ? 3'b111 : n1636;
  /*# vdp:1762:25 */
  assign n1645 = sp1c == 3'b001;
  /*# vdp:1775:25 */
  assign n1647 = sp1c == 3'b010;
  /*# vdp:1779:40 */
  assign n1649 = lsm == 2'b11;
  /*# vdp:1780:66 */
  assign n1651 = {1'b0, sp1_y};  // uext
  /*# vdp:1780:66 */
  assign n1652 = 10'b0100000000 + n1651;
  /*# vdp:1780:87 */
  assign n1653 = obj_cache_q[9:0]; // extract
  /*# vdp:1780:74 */
  assign n1654 = n1652 - n1653;
  /*# vdp:1781:62 */
  assign n1655 = n1654[9:1]; // extract
  /*# vdp:1783:66 */
  assign n1657 = {1'b0, sp1_y};  // uext
  /*# vdp:1783:66 */
  assign n1658 = 10'b0010000000 + n1657;
  /*# vdp:1783:94 */
  assign n1659 = obj_cache_q[8:0]; // extract
  /*# vdp:1783:81 */
  assign n1661 = {1'b0, n1659};
  /*# vdp:1783:74 */
  assign n1662 = n1658 - n1661;
  /*# vdp:1784:62 */
  assign n1663 = n1662[8:0]; // extract
  /*# vdp:1779:33 */
  assign n1664 = n1649 ? n1655 : n1663;
  /*# vdp:1786:55 */
  assign n1666 = obj_cache_q[25:24]; // extract
  /*# vdp:1787:56 */
  assign n1667 = obj_cache_q[22:16]; // extract
  /*# vdp:1778:25 */
  assign n1669 = sp1c == 3'b011;
  /*# vdp:1792:45 */
  assign n1671 = obj_vs1 == 2'b00;
  /*# vdp:1792:65 */
  assign n1672 = obj_y_ofs[8:3]; // extract
  /*# vdp:1792:78 */
  assign n1674 = n1672 == 6'b000000;
  /*# vdp:1792:52 */
  assign n1675 = n1674 & n1671;
  /*# vdp:1793:45 */
  assign n1677 = obj_vs1 == 2'b01;
  /*# vdp:1793:65 */
  assign n1678 = obj_y_ofs[8:4]; // extract
  /*# vdp:1793:78 */
  assign n1680 = n1678 == 5'b00000;
  /*# vdp:1793:52 */
  assign n1681 = n1680 & n1677;
  /*# vdp:1792:90 */
  assign n1682 = n1675 | n1681;
  /*# vdp:1794:45 */
  assign n1684 = obj_vs1 == 2'b11;
  /*# vdp:1794:65 */
  assign n1685 = obj_y_ofs[8:5]; // extract
  /*# vdp:1794:78 */
  assign n1687 = n1685 == 4'b0000;
  /*# vdp:1794:52 */
  assign n1688 = n1687 & n1684;
  /*# vdp:1793:89 */
  assign n1689 = n1682 | n1688;
  /*# vdp:1795:45 */
  assign n1691 = obj_vs1 == 2'b10;
  /*# vdp:1795:65 */
  assign n1692 = obj_y_ofs[8:5]; // extract
  /*# vdp:1795:78 */
  assign n1694 = n1692 == 4'b0000;
  /*# vdp:1795:52 */
  assign n1695 = n1694 & n1691;
  /*# vdp:1795:100 */
  assign n1696 = obj_y_ofs[4:3]; // extract
  /*# vdp:1795:113 */
  assign n1698 = n1696 != 2'b11;
  /*# vdp:1795:87 */
  assign n1699 = n1698 & n1695;
  /*# vdp:1794:88 */
  assign n1700 = n1689 | n1699;
  /*# vdp:1792:33 */
  assign n1703 = n1700 ? 3'b101 : 3'b110;
  /*# vdp:1790:25 */
  assign n1706 = sp1c == 3'b100;
  /*# vdp:1820:50 */
  assign n1708 = obj_nb + 6'b000001;
  /*# vdp:1800:25 */
  assign n1710 = sp1c == 3'b101;
  /*# vdp:1828:52 */
  assign n1712 = obj_tot + 7'b0000001;
  /*# vdp:1832:43 */
  assign n1713 = obj_nb == obj_max_line;
  /*# vdp:1835:63 */
  assign n1715 = obj_max_frame - 7'b0000001;
  /*# vdp:1835:47 */
  assign n1716 = obj_tot == n1715;
  /*# vdp:1837:58 */
  assign n1717 = $unsigned(obj_link) >= $unsigned(obj_max_frame);
  /*# vdp:1835:68 */
  assign n1718 = n1716 | n1717;
  /*# vdp:1838:58 */
  assign n1720 = obj_link == 7'b0000000;
  /*# vdp:1837:75 */
  assign n1721 = n1718 | n1720;
  /*# vdp:1835:33 */
  assign n1724 = n1721 ? 3'b111 : 3'b001;
  /*# vdp:1832:33 */
  assign n1726 = n1713 ? 3'b111 : n1724;
  /*# vdp:1826:25 */
  assign n1728 = sp1c == 3'b110;
  /*# vdp:1849:33 */
  assign n1730 = sp1e_activate ? 3'b000 : sp1c;
  /*# vdp:1752:17 */
  assign n1731 = {n1728, n1710, n1706, n1669, n1647, n1645, n1633};
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1733 = obj_visinfo_addr_wr;
      7'b0100000: n1733 = obj_nb;
      7'b0010000: n1733 = obj_visinfo_addr_wr;
      7'b0001000: n1733 = obj_visinfo_addr_wr;
      7'b0000100: n1733 = obj_visinfo_addr_wr;
      7'b0000010: n1733 = obj_visinfo_addr_wr;
      7'b0000001: n1733 = obj_visinfo_addr_wr;
      default: n1733 = 6'b000000;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1734 = obj_visinfo_d;
      7'b0100000: n1734 = obj_next;
      7'b0010000: n1734 = obj_visinfo_d;
      7'b0001000: n1734 = obj_visinfo_d;
      7'b0000100: n1734 = obj_visinfo_d;
      7'b0000010: n1734 = obj_visinfo_d;
      7'b0000001: n1734 = obj_visinfo_d;
      default: n1734 = obj_visinfo_d;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1739 = 1'b0;
      7'b0100000: n1739 = 1'b1;
      7'b0010000: n1739 = obj_visinfo_we;
      7'b0001000: n1739 = obj_visinfo_we;
      7'b0000100: n1739 = obj_visinfo_we;
      7'b0000010: n1739 = obj_visinfo_we;
      7'b0000001: n1739 = 1'b0;
      default: n1739 = 1'b0;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1744 = n1726;
      7'b0100000: n1744 = 3'b110;
      7'b0010000: n1744 = n1703;
      7'b0001000: n1744 = 3'b100;
      7'b0000100: n1744 = 3'b011;
      7'b0000010: n1744 = n1643;
      7'b0000001: n1744 = 3'b001;
      default: n1744 = n1730;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1745 = sp1_y;
      7'b0100000: n1745 = sp1_y;
      7'b0010000: n1745 = sp1_y;
      7'b0001000: n1745 = sp1_y;
      7'b0000100: n1745 = sp1_y;
      7'b0000010: n1745 = sp1_y;
      7'b0000001: n1745 = pre_y;
      default: n1745 = sp1_y;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1747 = sp1_steps;
      7'b0100000: n1747 = sp1_steps;
      7'b0010000: n1747 = sp1_steps;
      7'b0001000: n1747 = sp1_steps;
      7'b0000100: n1747 = sp1_steps;
      7'b0000010: n1747 = n1640;
      7'b0000001: n1747 = 7'b0000000;
      default: n1747 = sp1_steps;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1749 = n1712;
      7'b0100000: n1749 = obj_tot;
      7'b0010000: n1749 = obj_tot;
      7'b0001000: n1749 = obj_tot;
      7'b0000100: n1749 = obj_tot;
      7'b0000010: n1749 = obj_tot;
      7'b0000001: n1749 = 7'b0000000;
      default: n1749 = obj_tot;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1751 = obj_link;
      7'b0100000: n1751 = obj_next;
      7'b0010000: n1751 = obj_next;
      7'b0001000: n1751 = obj_next;
      7'b0000100: n1751 = obj_next;
      7'b0000010: n1751 = obj_next;
      7'b0000001: n1751 = 7'b0000000;
      default: n1751 = obj_next;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1753 = obj_nb;
      7'b0100000: n1753 = n1708;
      7'b0010000: n1753 = obj_nb;
      7'b0001000: n1753 = obj_nb;
      7'b0000100: n1753 = obj_nb;
      7'b0000010: n1753 = obj_nb;
      7'b0000001: n1753 = 6'b000000;
      default: n1753 = obj_nb;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1754 = obj_y_ofs;
      7'b0100000: n1754 = obj_y_ofs;
      7'b0010000: n1754 = obj_y_ofs;
      7'b0001000: n1754 = n1664;
      7'b0000100: n1754 = obj_y_ofs;
      7'b0000010: n1754 = obj_y_ofs;
      7'b0000001: n1754 = obj_y_ofs;
      default: n1754 = obj_y_ofs;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1755 = obj_vs1;
      7'b0100000: n1755 = obj_vs1;
      7'b0010000: n1755 = obj_vs1;
      7'b0001000: n1755 = n1666;
      7'b0000100: n1755 = obj_vs1;
      7'b0000010: n1755 = obj_vs1;
      7'b0000001: n1755 = obj_vs1;
      default: n1755 = obj_vs1;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1756 = obj_cache_addr_rd_sp1;
      7'b0100000: n1756 = obj_cache_addr_rd_sp1;
      7'b0010000: n1756 = obj_cache_addr_rd_sp1;
      7'b0001000: n1756 = obj_cache_addr_rd_sp1;
      7'b0000100: n1756 = obj_cache_addr_rd_sp1;
      7'b0000010: n1756 = n1637;
      7'b0000001: n1756 = obj_cache_addr_rd_sp1;
      default: n1756 = obj_cache_addr_rd_sp1;
    endcase
  /*# vdp:1752:17 */
  always @*
    case (n1731)
      7'b1000000: n1757 = obj_link;
      7'b0100000: n1757 = obj_link;
      7'b0010000: n1757 = obj_link;
      7'b0001000: n1757 = n1667;
      7'b0000100: n1757 = obj_link;
      7'b0000010: n1757 = obj_link;
      7'b0000001: n1757 = obj_link;
      default: n1757 = obj_link;
    endcase
  /*# vdp:1863:18 */
  assign n1794 = ~RST_N;
  /*# vdp:1879:43 */
  assign n1796 = obj_nb == obj_max_line;
  /*# vdp:1879:33 */
  assign n1798 = n1796 ? 6'b000000 : obj_nb;
  /*# vdp:1879:33 */
  assign n1800 = n1796 ? 6'b000000 : obj_nb;
  /*# vdp:1873:25 */
  assign n1802 = sp2c == 3'b000;
  /*# vdp:1892:52 */
  assign n1803 = $unsigned(obj_idx) < $unsigned(obj_nb);
  /*# vdp:1892:41 */
  assign n1806 = n1803 ? 3'b010 : 3'b110;
  /*# vdp:1891:33 */
  assign n1807 = sp2_en ? n1806 : sp2c;
  /*# vdp:1890:25 */
  assign n1809 = sp2c == 3'b001;
  /*# vdp:1899:25 */
  assign n1811 = sp2c == 3'b010;
  /*# vdp:1902:25 */
  assign n1813 = sp2c == 3'b011;
  /*# vdp:1905:40 */
  assign n1815 = lsm == 2'b11;
  /*# vdp:1906:66 */
  assign n1817 = {1'b0, sp2_y};  // uext
  /*# vdp:1906:66 */
  assign n1818 = 10'b0100000000 + n1817;
  /*# vdp:1906:87 */
  assign n1819 = obj_cache_q[9:0]; // extract
  /*# vdp:1906:74 */
  assign n1820 = n1818 - n1819;
  /*# vdp:1908:66 */
  assign n1822 = {1'b0, sp2_y};  // uext
  /*# vdp:1908:66 */
  assign n1823 = 10'b0010000000 + n1822;
  /*# vdp:1908:94 */
  assign n1824 = obj_cache_q[8:0]; // extract
  /*# vdp:1908:81 */
  assign n1826 = {1'b0, n1824};
  /*# vdp:1908:74 */
  assign n1827 = n1823 - n1826;
  /*# vdp:1905:33 */
  assign n1828 = n1815 ? n1820 : n1827;
  /*# vdp:1912:69 */
  assign n1829 = n1828[5:0]; // extract
  /*# vdp:1913:72 */
  assign n1830 = obj_cache_q[25:24]; // extract
  /*# vdp:1914:72 */
  assign n1831 = obj_cache_q[27:26]; // extract
  /*# vdp:1916:55 */
  assign n1832 = satb[6:0]; // extract
  /*# vdp:1916:68 */
  assign n1834 = {n1832, 8'b00000000};
  /*# vdp:1916:111 */
  assign n1836 = {obj_visinfo_q, 2'b10};
  /*# vdp:1916:82 */
  assign n1837 = {6'b0, n1836};  // uext
  /*# vdp:1916:82 */
  assign n1838 = n1834 + n1837;
  /*# vdp:1904:25 */
  assign n1840 = sp2c == 3'b100;
  /*# vdp:1924:74 */
  assign n1841 = sp2_vram32_do[15]; // extract
  /*# vdp:1925:84 */
  assign n1842 = sp2_vram32_do[14:13]; // extract
  /*# vdp:1926:74 */
  assign n1843 = sp2_vram32_do[12]; // extract
  /*# vdp:1927:74 */
  assign n1844 = sp2_vram32_do[11]; // extract
  /*# vdp:1928:84 */
  assign n1845 = sp2_vram32_do[10:0]; // extract
  /*# vdp:1929:84 */
  assign n1846 = sp2_vram32_do[24:16]; // extract
  /*# vdp:1922:33 */
  assign n1847 = sp2_vram32_ack ? obj_idx : obj_spinfo_addr_wr;
  /*# vdp:1922:33 */
  assign n1848 = {n1841, n1842, n1843, n1844, n1845, n1846};
  /*# vdp:566:8 */
  assign n1849 = obj_spinfo_d[34:10]; // extract
  /*# vdp:1922:33 */
  assign n1850 = sp2_vram32_ack ? n1848 : n1849;
  /*# vdp:1922:33 */
  assign n1852 = sp2_vram32_ack ? 1'b1 : obj_spinfo_we;
  /*# vdp:1922:33 */
  assign n1854 = sp2_vram32_ack ? 3'b110 : sp2c;
  /*# vdp:1922:33 */
  assign n1856 = sp2_vram32_ack ? 1'b0 : sp2_sel;
  /*# vdp:1921:25 */
  assign n1858 = sp2c == 3'b101;
  /*# vdp:1938:59 */
  assign n1860 = obj_max_line - 6'b000001;
  /*# vdp:1938:44 */
  assign n1861 = obj_idx == n1860;
  /*# vdp:1940:51 */
  assign n1863 = obj_nb == 6'b000000;
  /*# vdp:1940:65 */
  assign n1864 = obj_nb == obj_max_line;
  /*# vdp:1940:55 */
  assign n1865 = n1863 | n1864;
  /*# vdp:1940:41 */
  assign n1867 = n1865 ? obj_visinfo_addr_rd : 6'b000000;
  /*# vdp:1940:41 */
  assign n1870 = n1865 ? 3'b111 : 3'b001;
  /*# vdp:1940:41 */
  assign n1872 = n1865 ? obj_nb : 6'b000000;
  /*# vdp:1949:61 */
  assign n1874 = obj_idx + 6'b000001;
  /*# vdp:1949:51 */
  assign n1875 = obj_nb == n1874;
  /*# vdp:1953:68 */
  assign n1877 = obj_idx + 6'b000001;
  /*# vdp:1954:80 */
  assign n1879 = obj_idx + 6'b000001;
  /*# vdp:1949:41 */
  assign n1880 = n1875 ? obj_visinfo_addr_rd : n1879;
  /*# vdp:1949:41 */
  assign n1883 = n1875 ? 3'b111 : 3'b001;
  /*# vdp:1949:41 */
  assign n1884 = n1875 ? obj_nb : n1877;
  /*# vdp:1938:33 */
  assign n1885 = n1861 ? n1867 : n1880;
  /*# vdp:1938:33 */
  assign n1886 = n1861 ? n1870 : n1883;
  /*# vdp:1938:33 */
  assign n1888 = n1861 ? n1872 : n1884;
  /*# vdp:1935:25 */
  assign n1890 = sp2c == 3'b110;
  /*# vdp:1961:33 */
  assign n1892 = sp2e_activate ? 3'b000 : sp2c;
  /*# vdp:1872:17 */
  assign n1893 = {n1890, n1858, n1840, n1813, n1811, n1809, n1802};
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1894 = n1885;
      7'b0100000: n1894 = obj_visinfo_addr_rd;
      7'b0010000: n1894 = obj_visinfo_addr_rd;
      7'b0001000: n1894 = obj_visinfo_addr_rd;
      7'b0000100: n1894 = obj_visinfo_addr_rd;
      7'b0000010: n1894 = obj_visinfo_addr_rd;
      7'b0000001: n1894 = n1798;
      default: n1894 = obj_visinfo_addr_rd;
    endcase
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1895 = obj_spinfo_addr_wr;
      7'b0100000: n1895 = n1847;
      7'b0010000: n1895 = obj_spinfo_addr_wr;
      7'b0001000: n1895 = obj_spinfo_addr_wr;
      7'b0000100: n1895 = obj_spinfo_addr_wr;
      7'b0000010: n1895 = obj_spinfo_addr_wr;
      7'b0000001: n1895 = obj_spinfo_addr_wr;
      default: n1895 = obj_spinfo_addr_wr;
    endcase
  /*# vdp:566:8 */
  assign n1896 = obj_spinfo_d[5:0]; // extract
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1897 = n1896;
      7'b0100000: n1897 = n1896;
      7'b0010000: n1897 = n1829;
      7'b0001000: n1897 = n1896;
      7'b0000100: n1897 = n1896;
      7'b0000010: n1897 = n1896;
      7'b0000001: n1897 = n1896;
      default: n1897 = n1896;
    endcase
  /*# vdp:566:8 */
  assign n1898 = obj_spinfo_d[7:6]; // extract
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1899 = n1898;
      7'b0100000: n1899 = n1898;
      7'b0010000: n1899 = n1830;
      7'b0001000: n1899 = n1898;
      7'b0000100: n1899 = n1898;
      7'b0000010: n1899 = n1898;
      7'b0000001: n1899 = n1898;
      default: n1899 = n1898;
    endcase
  /*# vdp:566:8 */
  assign n1900 = obj_spinfo_d[9:8]; // extract
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1901 = n1900;
      7'b0100000: n1901 = n1900;
      7'b0010000: n1901 = n1831;
      7'b0001000: n1901 = n1900;
      7'b0000100: n1901 = n1900;
      7'b0000010: n1901 = n1900;
      7'b0000001: n1901 = n1900;
      default: n1901 = n1900;
    endcase
  /*# vdp:566:8 */
  assign n1902 = obj_spinfo_d[34:10]; // extract
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1903 = n1902;
      7'b0100000: n1903 = n1850;
      7'b0010000: n1903 = n1902;
      7'b0001000: n1903 = n1902;
      7'b0000100: n1903 = n1902;
      7'b0000010: n1903 = n1902;
      7'b0000001: n1903 = n1902;
      default: n1903 = n1902;
    endcase
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1905 = 1'b0;
      7'b0100000: n1905 = n1852;
      7'b0010000: n1905 = obj_spinfo_we;
      7'b0001000: n1905 = obj_spinfo_we;
      7'b0000100: n1905 = obj_spinfo_we;
      7'b0000010: n1905 = obj_spinfo_we;
      7'b0000001: n1905 = obj_spinfo_we;
      default: n1905 = obj_spinfo_we;
    endcase
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1910 = n1886;
      7'b0100000: n1910 = n1854;
      7'b0010000: n1910 = 3'b101;
      7'b0001000: n1910 = 3'b100;
      7'b0000100: n1910 = 3'b011;
      7'b0000010: n1910 = n1807;
      7'b0000001: n1910 = 3'b001;
      default: n1910 = n1892;
    endcase
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1911 = sp2_y;
      7'b0100000: n1911 = sp2_y;
      7'b0010000: n1911 = sp2_y;
      7'b0001000: n1911 = sp2_y;
      7'b0000100: n1911 = sp2_y;
      7'b0000010: n1911 = sp2_y;
      7'b0000001: n1911 = pre_y;
      default: n1911 = sp2_y;
    endcase
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1912 = sp2_vram_addr;
      7'b0100000: n1912 = sp2_vram_addr;
      7'b0010000: n1912 = n1838;
      7'b0001000: n1912 = sp2_vram_addr;
      7'b0000100: n1912 = sp2_vram_addr;
      7'b0000010: n1912 = sp2_vram_addr;
      7'b0000001: n1912 = sp2_vram_addr;
      default: n1912 = sp2_vram_addr;
    endcase
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1915 = sp2_sel;
      7'b0100000: n1915 = n1856;
      7'b0010000: n1915 = 1'b1;
      7'b0001000: n1915 = sp2_sel;
      7'b0000100: n1915 = sp2_sel;
      7'b0000010: n1915 = sp2_sel;
      7'b0000001: n1915 = sp2_sel;
      default: n1915 = 1'b0;
    endcase
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1916 = n1888;
      7'b0100000: n1916 = obj_idx;
      7'b0010000: n1916 = obj_idx;
      7'b0001000: n1916 = obj_idx;
      7'b0000100: n1916 = obj_idx;
      7'b0000010: n1916 = obj_idx;
      7'b0000001: n1916 = n1800;
      default: n1916 = obj_idx;
    endcase
  /*# vdp:1872:17 */
  always @*
    case (n1893)
      7'b1000000: n1917 = obj_cache_addr_rd_sp2;
      7'b0100000: n1917 = obj_cache_addr_rd_sp2;
      7'b0010000: n1917 = obj_cache_addr_rd_sp2;
      7'b0001000: n1917 = obj_cache_addr_rd_sp2;
      7'b0000100: n1917 = obj_visinfo_q;
      7'b0000010: n1917 = obj_cache_addr_rd_sp2;
      7'b0000001: n1917 = obj_cache_addr_rd_sp2;
      default: n1917 = obj_cache_addr_rd_sp2;
    endcase
  /*# vdp:1870:9 */
  assign n1921 = {n1903, n1901, n1899, n1897};
  /*# vdp:1979:10 */
  always @*
    n1948_obj_color = n5364; // (isignal)
  initial
    n1948_obj_color = 4'bX;
  /*# vdp:1986:18 */
  assign n1958 = ~RST_N;
  /*# vdp:2001:25 */
  assign n1961 = sp3c == 3'b000;
  /*# vdp:2015:43 */
  assign n1962 = obj_no == obj_idx;
  /*# vdp:2015:33 */
  assign n1965 = n1962 ? 3'b101 : 3'b011;
  /*# vdp:2019:59 */
  assign n1967 = obj_spinfo_q[7:6]; // extract
  /*# vdp:2021:59 */
  assign n1968 = obj_spinfo_q[9:8]; // extract
  /*# vdp:2023:58 */
  assign n1969 = obj_spinfo_q[18:10]; // extract
  /*# vdp:2024:40 */
  assign n1971 = lsm == 2'b11;
  /*# vdp:2025:68 */
  assign n1972 = obj_spinfo_q[28:19]; // extract
  /*# vdp:2025:83 */
  assign n1974 = {n1972, 1'b0};
  /*# vdp:2026:70 */
  assign n1975 = obj_spinfo_q[5:0]; // extract
  /*# vdp:2028:68 */
  assign n1976 = obj_spinfo_q[29:19]; // extract
  /*# vdp:2029:76 */
  assign n1977 = obj_spinfo_q[4:0]; // extract
  /*# vdp:2029:62 */
  assign n1979 = {1'b0, n1977};
  /*# vdp:2024:33 */
  assign n1980 = n1971 ? n1975 : n1979;
  /*# vdp:2024:33 */
  assign n1981 = n1971 ? n1974 : n1976;
  /*# vdp:2031:59 */
  assign n1982 = obj_spinfo_q[30]; // extract
  /*# vdp:2033:59 */
  assign n1983 = obj_spinfo_q[31]; // extract
  /*# vdp:2034:56 */
  assign n1984 = obj_spinfo_q[33:32]; // extract
  /*# vdp:2035:56 */
  assign n1985 = obj_spinfo_q[34]; // extract
  /*# vdp:2037:62 */
  assign n1987 = obj_no + 6'b000001;
  /*# vdp:2038:50 */
  assign n1989 = obj_no + 6'b000001;
  /*# vdp:2041:46 */
  assign n1991 = n1969 == 9'b000000000;
  /*# vdp:2041:60 */
  assign n1992 = obj_valid_x & n1991;
  /*# vdp:2041:33 */
  assign n1994 = n1992 ? 1'b1 : obj_masked;
  /*# vdp:2045:46 */
  assign n1996 = n1969 != 9'b000000000;
  /*# vdp:2045:33 */
  assign n1998 = n1996 ? 1'b1 : obj_valid_x;
  /*# vdp:2052:41 */
  assign n2000 = n1968 == 2'b00;
  /*# vdp:2054:41 */
  assign n2002 = n1968 == 2'b01;
  /*# vdp:2056:41 */
  assign n2004 = n1968 == 2'b11;
  /*# vdp:2051:41 */
  assign n2005 = {n2004, n2002, n2000};
  /*# vdp:2051:41 */
  always @*
    case (n2005)
      3'b100: n2010 = 5'b11111;
      3'b010: n2010 = 5'b01111;
      3'b001: n2010 = 5'b00111;
      default: n2010 = 5'b10111;
    endcase
  /*# vdp:2050:33 */
  assign n2012 = n1982 ? n2010 : 5'b00000;
  /*# vdp:2063:40 */
  assign n2015 = lsm == 2'b11;
  /*# vdp:2063:47 */
  assign n2016 = n1983 & n2015;
  /*# vdp:2066:90 */
  assign n2017 = n1980[3:0]; // extract
  /*# vdp:2066:73 */
  assign n2018 = ~n2017;
  /*# vdp:2066:71 */
  assign n2020 = {2'b00, n2018};
  /*# vdp:2065:41 */
  assign n2022 = n1967 == 2'b00;
  /*# vdp:2068:89 */
  assign n2023 = n1980[4:0]; // extract
  /*# vdp:2068:72 */
  assign n2024 = ~n2023;
  /*# vdp:2068:70 */
  assign n2026 = {1'b0, n2024};
  /*# vdp:2067:41 */
  assign n2028 = n1967 == 2'b01;
  /*# vdp:2070:66 */
  assign n2029 = ~n1980;
  /*# vdp:2069:41 */
  assign n2031 = n1967 == 2'b11;
  /*# vdp:2072:75 */
  assign n2033 = 6'b101111 - n1980;
  /*# vdp:2064:41 */
  assign n2034 = {n2031, n2028, n2022};
  /*# vdp:2064:41 */
  always @*
    case (n2034)
      3'b100: n2035 = n2029;
      3'b010: n2035 = n2026;
      3'b001: n2035 = n2020;
      default: n2035 = n2033;
    endcase
  /*# vdp:2063:33 */
  assign n2036 = n2016 ? n2035 : n1980;
  /*# vdp:2076:40 */
  assign n2038 = lsm != 2'b11;
  /*# vdp:2076:48 */
  assign n2039 = n1983 & n2038;
  /*# vdp:2079:91 */
  assign n2040 = n2036[2:0]; // extract
  /*# vdp:2079:74 */
  assign n2041 = ~n2040;
  /*# vdp:2079:72 */
  assign n2043 = {3'b000, n2041};
  /*# vdp:2078:41 */
  assign n2045 = n1967 == 2'b00;
  /*# vdp:2081:90 */
  assign n2046 = n2036[3:0]; // extract
  /*# vdp:2081:73 */
  assign n2047 = ~n2046;
  /*# vdp:2081:71 */
  assign n2049 = {2'b00, n2047};
  /*# vdp:2080:41 */
  assign n2051 = n1967 == 2'b01;
  /*# vdp:2083:89 */
  assign n2052 = n2036[4:0]; // extract
  /*# vdp:2083:72 */
  assign n2053 = ~n2052;
  /*# vdp:2083:70 */
  assign n2055 = {1'b0, n2053};
  /*# vdp:2082:41 */
  assign n2057 = n1967 == 2'b11;
  /*# vdp:2085:90 */
  assign n2058 = n2036[4:0]; // extract
  /*# vdp:2085:75 */
  assign n2060 = {1'b0, n2058};  // uext
  /*# vdp:2085:75 */
  assign n2061 = 6'b010111 - n2060;
  /*# vdp:2077:41 */
  assign n2062 = {n2057, n2051, n2045};
  /*# vdp:2077:41 */
  always @*
    case (n2062)
      3'b100: n2063 = n2055;
      3'b010: n2063 = n2049;
      3'b001: n2063 = n2043;
      default: n2063 = n2061;
    endcase
  /*# vdp:2076:33 */
  assign n2064 = n2039 ? n2063 : n2036;
  /*# vdp:2089:54 */
  assign n2066 = n1969 - 9'b010000000;
  /*# vdp:2090:62 */
  assign n2068 = {n1981, 4'b0000};
  /*# vdp:2090:81 */
  assign n2070 = {3'b000, n2064};
  /*# vdp:2090:97 */
  assign n2072 = {n2070, 1'b0};
  /*# vdp:2090:72 */
  assign n2073 = {5'b0, n2072};  // uext
  /*# vdp:2090:72 */
  assign n2074 = n2068 + n2073;
  /*# vdp:2010:25 */
  assign n2076 = sp3c == 3'b001;
  /*# vdp:2097:40 */
  assign n2078 = lsm == 2'b11;
  /*# vdp:2100:91 */
  assign n2079 = obj_x_ofs[4:3]; // extract
  /*# vdp:2100:104 */
  assign n2081 = {n2079, 5'b00000};
  /*# vdp:2100:79 */
  assign n2082 = {8'b0, n2081};  // uext
  /*# vdp:2100:79 */
  assign n2083 = obj_tilebase + n2082;
  /*# vdp:2099:41 */
  assign n2085 = obj_vs == 2'b00;
  /*# vdp:2102:91 */
  assign n2086 = obj_x_ofs[4:3]; // extract
  /*# vdp:2102:104 */
  assign n2088 = {n2086, 6'b000000};
  /*# vdp:2102:79 */
  assign n2089 = {7'b0, n2088};  // uext
  /*# vdp:2102:79 */
  assign n2090 = obj_tilebase + n2089;
  /*# vdp:2101:41 */
  assign n2092 = obj_vs == 2'b01;
  /*# vdp:2104:91 */
  assign n2093 = obj_x_ofs[4:3]; // extract
  /*# vdp:2104:104 */
  assign n2095 = {n2093, 7'b0000000};
  /*# vdp:2104:79 */
  assign n2096 = {6'b0, n2095};  // uext
  /*# vdp:2104:79 */
  assign n2097 = obj_tilebase + n2096;
  /*# vdp:2103:41 */
  assign n2099 = obj_vs == 2'b11;
  /*# vdp:2106:63 */
  assign n2100 = obj_x_ofs[4:3]; // extract
  /*# vdp:2107:49 */
  assign n2102 = n2100 == 2'b00;
  /*# vdp:2110:87 */
  assign n2105 = obj_tilebase + 15'b000000001100000;
  /*# vdp:2109:49 */
  assign n2107 = n2100 == 2'b01;
  /*# vdp:2112:87 */
  assign n2110 = obj_tilebase + 15'b000000100100000;
  /*# vdp:2111:49 */
  assign n2112 = n2100 == 2'b11;
  /*# vdp:2114:87 */
  assign n2115 = obj_tilebase + 15'b000000011000000;
  /*# vdp:2106:49 */
  assign n2116 = {n2112, n2107, n2102};
  /*# vdp:2106:49 */
  always @*
    case (n2116)
      3'b100: n2117 = n2110;
      3'b010: n2117 = n2105;
      3'b001: n2117 = obj_tilebase;
      default: n2117 = n2115;
    endcase
  /*# vdp:2098:41 */
  assign n2118 = {n2099, n2092, n2085};
  /*# vdp:2098:41 */
  always @*
    case (n2118)
      3'b100: n2119 = n2097;
      3'b010: n2119 = n2090;
      3'b001: n2119 = n2083;
      default: n2119 = n2117;
    endcase
  /*# vdp:2120:91 */
  assign n2120 = obj_x_ofs[4:3]; // extract
  /*# vdp:2120:104 */
  assign n2122 = {n2120, 4'b0000};
  /*# vdp:2120:79 */
  assign n2123 = {9'b0, n2122};  // uext
  /*# vdp:2120:79 */
  assign n2124 = obj_tilebase + n2123;
  /*# vdp:2119:41 */
  assign n2126 = obj_vs == 2'b00;
  /*# vdp:2122:91 */
  assign n2127 = obj_x_ofs[4:3]; // extract
  /*# vdp:2122:104 */
  assign n2129 = {n2127, 5'b00000};
  /*# vdp:2122:79 */
  assign n2130 = {8'b0, n2129};  // uext
  /*# vdp:2122:79 */
  assign n2131 = obj_tilebase + n2130;
  /*# vdp:2121:41 */
  assign n2133 = obj_vs == 2'b01;
  /*# vdp:2124:91 */
  assign n2134 = obj_x_ofs[4:3]; // extract
  /*# vdp:2124:104 */
  assign n2136 = {n2134, 6'b000000};
  /*# vdp:2124:79 */
  assign n2137 = {7'b0, n2136};  // uext
  /*# vdp:2124:79 */
  assign n2138 = obj_tilebase + n2137;
  /*# vdp:2123:41 */
  assign n2140 = obj_vs == 2'b11;
  /*# vdp:2126:63 */
  assign n2141 = obj_x_ofs[4:3]; // extract
  /*# vdp:2127:49 */
  assign n2143 = n2141 == 2'b00;
  /*# vdp:2130:87 */
  assign n2146 = obj_tilebase + 15'b000000000110000;
  /*# vdp:2129:49 */
  assign n2148 = n2141 == 2'b01;
  /*# vdp:2132:87 */
  assign n2151 = obj_tilebase + 15'b000000010010000;
  /*# vdp:2131:49 */
  assign n2153 = n2141 == 2'b11;
  /*# vdp:2134:87 */
  assign n2156 = obj_tilebase + 15'b000000001100000;
  /*# vdp:2126:49 */
  assign n2157 = {n2153, n2148, n2143};
  /*# vdp:2126:49 */
  always @*
    case (n2157)
      3'b100: n2158 = n2151;
      3'b010: n2158 = n2146;
      3'b001: n2158 = obj_tilebase;
      default: n2158 = n2156;
    endcase
  /*# vdp:2118:41 */
  assign n2159 = {n2140, n2133, n2126};
  /*# vdp:2118:41 */
  always @*
    case (n2159)
      3'b100: n2160 = n2138;
      3'b010: n2160 = n2131;
      3'b001: n2160 = n2124;
      default: n2160 = n2158;
    endcase
  /*# vdp:2097:33 */
  assign n2161 = n2078 ? n2119 : n2160;
  /*# vdp:2093:25 */
  assign n2163 = sp3c == 3'b011;
  /*# vdp:2143:33 */
  assign n2165 = sp3_vram32_ack ? 3'b100 : sp3c;
  /*# vdp:2143:33 */
  assign n2167 = sp3_vram32_ack ? 1'b0 : sp3_sel;
  /*# vdp:2142:25 */
  assign n2169 = sp3c == 3'b010;
  /*# vdp:2150:47 */
  assign n2170 = obj_x_ofs[2:0]; // extract
  /*# vdp:2152:67 */
  assign n2171 = sp3_vram32_do[31:28]; // extract
  /*# vdp:2151:33 */
  assign n2173 = n2170 == 3'b100;
  /*# vdp:2154:67 */
  assign n2174 = sp3_vram32_do[27:24]; // extract
  /*# vdp:2153:33 */
  assign n2176 = n2170 == 3'b101;
  /*# vdp:2156:67 */
  assign n2177 = sp3_vram32_do[23:20]; // extract
  /*# vdp:2155:33 */
  assign n2179 = n2170 == 3'b110;
  /*# vdp:2158:67 */
  assign n2180 = sp3_vram32_do[19:16]; // extract
  /*# vdp:2157:33 */
  assign n2182 = n2170 == 3'b111;
  /*# vdp:2160:67 */
  assign n2183 = sp3_vram32_do[15:12]; // extract
  /*# vdp:2159:33 */
  assign n2185 = n2170 == 3'b000;
  /*# vdp:2162:67 */
  assign n2186 = sp3_vram32_do[11:8]; // extract
  /*# vdp:2161:33 */
  assign n2188 = n2170 == 3'b001;
  /*# vdp:2164:67 */
  assign n2189 = sp3_vram32_do[7:4]; // extract
  /*# vdp:2163:33 */
  assign n2191 = n2170 == 3'b010;
  /*# vdp:2166:67 */
  assign n2192 = sp3_vram32_do[3:0]; // extract
  /*# vdp:2165:33 */
  assign n2194 = n2170 == 3'b011;
  /*# vdp:2150:33 */
  assign n2195 = {n2194, n2191, n2188, n2185, n2182, n2179, n2176, n2173};
  /*# vdp:2150:33 */
  always @*
    case (n2195)
      8'b10000000: n2196 = n2192;
      8'b01000000: n2196 = n2189;
      8'b00100000: n2196 = n2186;
      8'b00010000: n2196 = n2183;
      8'b00001000: n2196 = n2180;
      8'b00000100: n2196 = n2177;
      8'b00000010: n2196 = n2174;
      8'b00000001: n2196 = n2171;
      default: n2196 = n1948_obj_color;
    endcase
  /*# vdp:2171:44 */
  assign n2198 = $unsigned(obj_pos) < $unsigned(9'b101000000);
  /*# vdp:2172:59 */
  assign n2199 = obj_colinfo_q_a[3:0]; // extract
  /*# vdp:2172:72 */
  assign n2201 = n2199 == 4'b0000;
  /*# vdp:2173:63 */
  assign n2202 = ~obj_masked;
  /*# vdp:2176:86 */
  assign n2203 = {obj_pri, obj_pal};
  /*# vdp:2176:96 */
  assign n2204 = {n2203, n2196};
  /*# vdp:2171:33 */
  assign n2205 = n2223 ? obj_pos : obj_colinfo_addr_wr_sp3;
  /*# vdp:2173:49 */
  assign n2208 = n2202 ? 1'b1 : 1'b0;
  /*# vdp:2171:33 */
  assign n2209 = n2227 ? n2204 : obj_colinfo_d_sp3;
  /*# vdp:2179:62 */
  assign n2211 = n2196 != 4'b0000;
  /*# vdp:2179:49 */
  assign n2214 = n2211 ? 1'b1 : 1'b0;
  /*# vdp:2172:41 */
  assign n2216 = n2201 ? 1'b0 : n2214;
  /*# vdp:2172:41 */
  assign n2217 = n2202 & n2201;
  /*# vdp:2172:41 */
  assign n2219 = n2201 ? n2208 : 1'b0;
  /*# vdp:2172:41 */
  assign n2220 = n2202 & n2201;
  /*# vdp:2171:33 */
  assign n2222 = n2198 ? n2216 : 1'b0;
  /*# vdp:2171:33 */
  assign n2223 = n2217 & n2198;
  /*# vdp:2171:33 */
  assign n2225 = n2198 ? n2219 : 1'b0;
  /*# vdp:2171:33 */
  assign n2227 = n2220 & n2198;
  /*# vdp:2185:52 */
  assign n2229 = obj_pos + 9'b000000001;
  /*# vdp:2186:52 */
  assign n2231 = obj_pix + 9'b000000001;
  /*# vdp:2187:68 */
  assign n2233 = obj_pos + 9'b000000001;
  /*# vdp:2189:54 */
  assign n2235 = obj_x_ofs == 5'b00000;
  /*# vdp:2192:72 */
  assign n2237 = obj_x_ofs - 5'b00001;
  /*# vdp:2193:61 */
  assign n2238 = obj_x_ofs[2:0]; // extract
  /*# vdp:2193:74 */
  assign n2240 = n2238 == 3'b000;
  /*# vdp:2193:49 */
  assign n2243 = n2240 ? 3'b011 : 3'b100;
  /*# vdp:2189:41 */
  assign n2245 = n2235 ? 3'b001 : n2243;
  /*# vdp:2189:41 */
  assign n2246 = n2235 ? obj_x_ofs : n2237;
  /*# vdp:2200:55 */
  assign n2248 = obj_x_ofs == 5'b00111;
  /*# vdp:2200:76 */
  assign n2250 = obj_hs == 2'b00;
  /*# vdp:2200:65 */
  assign n2251 = n2250 & n2248;
  /*# vdp:2201:55 */
  assign n2253 = obj_x_ofs == 5'b01111;
  /*# vdp:2201:76 */
  assign n2255 = obj_hs == 2'b01;
  /*# vdp:2201:65 */
  assign n2256 = n2255 & n2253;
  /*# vdp:2201:41 */
  assign n2257 = n2251 | n2256;
  /*# vdp:2202:55 */
  assign n2259 = obj_x_ofs == 5'b11111;
  /*# vdp:2202:76 */
  assign n2261 = obj_hs == 2'b11;
  /*# vdp:2202:65 */
  assign n2262 = n2261 & n2259;
  /*# vdp:2202:41 */
  assign n2263 = n2257 | n2262;
  /*# vdp:2203:55 */
  assign n2265 = obj_x_ofs == 5'b10111;
  /*# vdp:2203:76 */
  assign n2267 = obj_hs == 2'b10;
  /*# vdp:2203:65 */
  assign n2268 = n2267 & n2265;
  /*# vdp:2203:41 */
  assign n2269 = n2263 | n2268;
  /*# vdp:2207:72 */
  assign n2271 = obj_x_ofs + 5'b00001;
  /*# vdp:2208:61 */
  assign n2272 = obj_x_ofs[2:0]; // extract
  /*# vdp:2208:74 */
  assign n2274 = n2272 == 3'b111;
  /*# vdp:2208:49 */
  assign n2277 = n2274 ? 3'b011 : 3'b100;
  /*# vdp:2200:41 */
  assign n2279 = n2269 ? 3'b001 : n2277;
  /*# vdp:2200:41 */
  assign n2280 = n2269 ? obj_x_ofs : n2271;
  /*# vdp:2188:33 */
  assign n2281 = obj_hf ? n2245 : n2279;
  /*# vdp:2188:33 */
  assign n2282 = obj_hf ? n2246 : n2280;
  /*# vdp:2217:45 */
  assign n2283 = obj_pix == h_disp_width;
  /*# vdp:2217:82 */
  assign n2284 = ~OBJ_LIMIT_HIGH_EN;
  /*# vdp:2217:60 */
  assign n2285 = n2284 & n2283;
  /*# vdp:2217:101 */
  assign n2286 = obj_pix == h_total_width;
  /*# vdp:2217:117 */
  assign n2287 = OBJ_LIMIT_HIGH_EN & n2286;
  /*# vdp:2217:89 */
  assign n2288 = n2285 | n2287;
  /*# vdp:2217:33 */
  assign n2291 = n2288 ? 1'b1 : 1'b0;
  /*# vdp:2217:33 */
  assign n2293 = n2288 ? 3'b101 : n2281;
  /*# vdp:2217:33 */
  assign n2295 = n2288 ? 1'b1 : obj_dot_overflow;
  /*# vdp:2149:25 */
  assign n2297 = sp3c == 3'b100;
  /*# vdp:2232:33 */
  assign n2299 = sp3e_activate ? 3'b000 : sp3c;
  /*# vdp:2000:17 */
  assign n2300 = {n2297, n2169, n2163, n2076, n1961};
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2302 = n2291;
      5'b01000: n2302 = 1'b0;
      5'b00100: n2302 = 1'b0;
      5'b00010: n2302 = 1'b0;
      5'b00001: n2302 = 1'b0;
      default: n2302 = 1'b0;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2305 = n2222;
      5'b01000: n2305 = 1'b0;
      5'b00100: n2305 = 1'b0;
      5'b00010: n2305 = 1'b0;
      5'b00001: n2305 = 1'b0;
      default: n2305 = 1'b0;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2309 = obj_spinfo_addr_rd;
      5'b01000: n2309 = obj_spinfo_addr_rd;
      5'b00100: n2309 = obj_spinfo_addr_rd;
      5'b00010: n2309 = n1987;
      5'b00001: n2309 = 6'b000000;
      default: n2309 = 6'b000000;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2311 = n2233;
      5'b01000: n2311 = obj_colinfo_addr_rd_sp3;
      5'b00100: n2311 = obj_pos;
      5'b00010: n2311 = obj_colinfo_addr_rd_sp3;
      5'b00001: n2311 = obj_colinfo_addr_rd_sp3;
      default: n2311 = 9'b000000000;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2313 = n2205;
      5'b01000: n2313 = obj_colinfo_addr_wr_sp3;
      5'b00100: n2313 = obj_colinfo_addr_wr_sp3;
      5'b00010: n2313 = obj_colinfo_addr_wr_sp3;
      5'b00001: n2313 = obj_colinfo_addr_wr_sp3;
      default: n2313 = 9'b000000000;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2317 = n2225;
      5'b01000: n2317 = obj_colinfo_we_sp3;
      5'b00100: n2317 = 1'b0;
      5'b00010: n2317 = 1'b0;
      5'b00001: n2317 = obj_colinfo_we_sp3;
      default: n2317 = 1'b0;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2318 = n2209;
      5'b01000: n2318 = obj_colinfo_d_sp3;
      5'b00100: n2318 = obj_colinfo_d_sp3;
      5'b00010: n2318 = obj_colinfo_d_sp3;
      5'b00001: n2318 = obj_colinfo_d_sp3;
      default: n2318 = obj_colinfo_d_sp3;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2321 = n2293;
      5'b01000: n2321 = n2165;
      5'b00100: n2321 = 3'b010;
      5'b00010: n2321 = n1965;
      5'b00001: n2321 = 3'b001;
      default: n2321 = n2299;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2322 = sp3_vram_addr;
      5'b01000: n2322 = sp3_vram_addr;
      5'b00100: n2322 = n2161;
      5'b00010: n2322 = sp3_vram_addr;
      5'b00001: n2322 = sp3_vram_addr;
      default: n2322 = sp3_vram_addr;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2325 = sp3_sel;
      5'b01000: n2325 = n2167;
      5'b00100: n2325 = 1'b1;
      5'b00010: n2325 = sp3_sel;
      5'b00001: n2325 = sp3_sel;
      default: n2325 = 1'b0;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2327 = n2231;
      5'b01000: n2327 = obj_pix;
      5'b00100: n2327 = obj_pix;
      5'b00010: n2327 = obj_pix;
      5'b00001: n2327 = 9'b000000000;
      default: n2327 = obj_pix;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2329 = obj_no;
      5'b01000: n2329 = obj_no;
      5'b00100: n2329 = obj_no;
      5'b00010: n2329 = n1989;
      5'b00001: n2329 = 6'b000000;
      default: n2329 = obj_no;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2330 = obj_hs;
      5'b01000: n2330 = obj_hs;
      5'b00100: n2330 = obj_hs;
      5'b00010: n2330 = n1968;
      5'b00001: n2330 = obj_hs;
      default: n2330 = obj_hs;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2331 = obj_vs;
      5'b01000: n2331 = obj_vs;
      5'b00100: n2331 = obj_vs;
      5'b00010: n2331 = n1967;
      5'b00001: n2331 = obj_vs;
      default: n2331 = obj_vs;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2333 = obj_masked;
      5'b01000: n2333 = obj_masked;
      5'b00100: n2333 = obj_masked;
      5'b00010: n2333 = n1994;
      5'b00001: n2333 = 1'b0;
      default: n2333 = obj_masked;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2334 = obj_valid_x;
      5'b01000: n2334 = obj_valid_x;
      5'b00100: n2334 = obj_valid_x;
      5'b00010: n2334 = n1998;
      5'b00001: n2334 = obj_dot_overflow;
      default: n2334 = obj_valid_x;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2336 = n2295;
      5'b01000: n2336 = obj_dot_overflow;
      5'b00100: n2336 = obj_dot_overflow;
      5'b00010: n2336 = obj_dot_overflow;
      5'b00001: n2336 = 1'b0;
      default: n2336 = obj_dot_overflow;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2337 = n2282;
      5'b01000: n2337 = obj_x_ofs;
      5'b00100: n2337 = obj_x_ofs;
      5'b00010: n2337 = n2012;
      5'b00001: n2337 = obj_x_ofs;
      default: n2337 = obj_x_ofs;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2338 = obj_pri;
      5'b01000: n2338 = obj_pri;
      5'b00100: n2338 = obj_pri;
      5'b00010: n2338 = n1985;
      5'b00001: n2338 = obj_pri;
      default: n2338 = obj_pri;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2339 = obj_pal;
      5'b01000: n2339 = obj_pal;
      5'b00100: n2339 = obj_pal;
      5'b00010: n2339 = n1984;
      5'b00001: n2339 = obj_pal;
      default: n2339 = obj_pal;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2340 = obj_hf;
      5'b01000: n2340 = obj_hf;
      5'b00100: n2340 = obj_hf;
      5'b00010: n2340 = n1982;
      5'b00001: n2340 = obj_hf;
      default: n2340 = obj_hf;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2341 = n2229;
      5'b01000: n2341 = obj_pos;
      5'b00100: n2341 = obj_pos;
      5'b00010: n2341 = n2066;
      5'b00001: n2341 = obj_pos;
      default: n2341 = obj_pos;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2342 = obj_tilebase;
      5'b01000: n2342 = obj_tilebase;
      5'b00100: n2342 = obj_tilebase;
      5'b00010: n2342 = n2074;
      5'b00001: n2342 = obj_tilebase;
      default: n2342 = obj_tilebase;
    endcase
  /*# vdp:2000:17 */
  always @*
    case (n2300)
      5'b10000: n2350 = n2196;
      5'b01000: n2350 = n1948_obj_color;
      5'b00100: n2350 = n1948_obj_color;
      5'b00010: n2350 = n1948_obj_color;
      5'b00001: n2350 = n1948_obj_color;
      default: n2350 = n1948_obj_color;
    endcase
  /*# vdp:2243:63 */
  assign n2420 = h40 ? 9'b111001010 : 9'b111010010;
  /*# vdp:2245:63 */
  assign n2423 = h40 ? 9'b101000000 : 9'b100000000;
  /*# vdp:2247:64 */
  assign n2426 = h40 ? 9'b110100100 : 9'b101010110;
  /*# vdp:2249:56 */
  assign n2429 = h40 ? 9'b101001001 : 9'b100001001;
  /*# vdp:2251:62 */
  assign n2432 = h40 ? 9'b111010001 : 9'b111010010;
  /*# vdp:2253:60 */
  assign n2435 = h40 ? 9'b111100110 : 9'b111101001;
  /*# vdp:2255:63 */
  assign n2438 = h40 ? 9'b101100110 : 9'b100011111;
  /*# vdp:2257:61 */
  assign n2441 = h40 ? 9'b000001011 : 9'b000000100;
  /*# vdp:2259:63 */
  assign n2444 = h40 ? 9'b111101000 : 9'b111101000;
  /*# vdp:2261:63 */
  assign n2447 = h40 ? 9'b111010001 : 9'b111010010;
  /*# vdp:2263:79 */
  assign n2450 = PAL & v30;
  /*# vdp:2263:66 */
  assign n2451 = n2450 ? 9'b111010010 : n2455;
  /*# vdp:2264:74 */
  assign n2453 = ~v30;
  /*# vdp:2264:79 */
  assign n2454 = PAL & n2453;
  /*# vdp:2264:15 */
  assign n2455 = n2454 ? 9'b111001010 : n2459;
  /*# vdp:2265:87 */
  assign n2457 = ~PAL;
  /*# vdp:2265:80 */
  assign n2458 = n2457 & v30;
  /*# vdp:2265:15 */
  assign n2459 = n2458 ? 9'b111010010 : 9'b111100101;
  /*# vdp:2267:81 */
  assign n2462 = PAL & v30;
  /*# vdp:2267:68 */
  assign n2463 = n2462 ? 9'b111100010 : n2467;
  /*# vdp:2268:76 */
  assign n2465 = ~v30;
  /*# vdp:2268:81 */
  assign n2466 = PAL & n2465;
  /*# vdp:2268:15 */
  assign n2467 = n2466 ? 9'b111100000 : n2471;
  /*# vdp:2269:89 */
  assign n2469 = ~PAL;
  /*# vdp:2269:82 */
  assign n2470 = n2469 & v30;
  /*# vdp:2269:15 */
  assign n2471 = n2470 ? 9'b111101101 : 9'b111110101;
  /*# vdp:2271:79 */
  assign n2474 = PAL & v30;
  /*# vdp:2271:66 */
  assign n2475 = n2474 ? 9'b100001000 : n2479;
  /*# vdp:2272:74 */
  assign n2477 = ~v30;
  /*# vdp:2272:79 */
  assign n2478 = PAL & n2477;
  /*# vdp:2272:15 */
  assign n2479 = n2478 ? 9'b100000000 : n2483;
  /*# vdp:2273:87 */
  assign n2481 = ~PAL;
  /*# vdp:2273:80 */
  assign n2482 = n2481 & v30;
  /*# vdp:2273:15 */
  assign n2483 = n2482 ? 9'b011110000 : 9'b011101000;
  /*# vdp:2275:63 */
  assign n2486 = v30 ? 9'b111010010 : n2488;
  /*# vdp:2276:15 */
  assign n2488 = PAL ? 9'b111001010 : 9'b111100101;
  /*# vdp:2278:64 */
  assign n2491 = v30 ? 9'b011110000 : 9'b011100000;
  /*# vdp:2280:56 */
  assign n2494 = PAL ? 9'b100111001 : 9'b100000110;
  /*# vdp:2282:56 */
  assign n2497 = v30 ? 9'b011110000 : 9'b011100000;
  /*# vdp:2287:13 */
  assign n2499 = hv_vcnt[7:0]; // extract
  /*# vdp:2288:11 */
  assign n2500 = {y, field};
  /*# vdp:2288:28 */
  assign n2502 = lsm == 2'b11;
  /*# vdp:2288:19 */
  assign n2503 = n2502 ? n2500 : hv_vcnt;
  /*# vdp:2289:13 */
  assign n2505 = y + 8'b00000001;
  /*# vdp:2289:18 */
  assign n2506 = {n2505, field};
  /*# vdp:2289:35 */
  assign n2508 = lsm == 2'b11;
  /*# vdp:2289:26 */
  assign n2509 = n2508 ? n2506 : n2511;
  /*# vdp:2289:55 */
  assign n2511 = hv_vcnt + 9'b000000001;
  /*# vdp:2291:18 */
  assign n2512 = {y, field_latch};
  /*# vdp:2291:41 */
  assign n2514 = lsm == 2'b11;
  /*# vdp:2291:32 */
  assign n2515 = n2514 ? n2512 : hv_vcnt;
  /*# vdp:2292:19 */
  assign n2516 = hv_vcnt_ext[8]; // extract
  /*# vdp:2292:32 */
  assign n2518 = lsm == 2'b11;
  /*# vdp:2292:23 */
  assign n2519 = n2518 ? n2516 : n2520;
  /*# vdp:2292:55 */
  assign n2520 = hv_vcnt_ext[0]; // extract
  /*# vdp:2298:32 */
  assign n2522 = {1'b0, hv_hcnt};  // uext
  /*# vdp:2298:32 */
  assign n2524 = n2522 != 10'b0111110100;
  /*# vdp:2298:20 */
  assign n2525 = n2524 & h40;
  /*# vdp:2298:51 */
  assign n2526 = {1'b0, hv_hcnt};  // uext
  /*# vdp:2298:51 */
  assign n2528 = n2526 != 10'b0000110100;
  /*# vdp:2298:39 */
  assign n2529 = n2528 & n2525;
  /*# vdp:2298:69 */
  assign n2530 = {1'b0, hv_hcnt};  // uext
  /*# vdp:2298:69 */
  assign n2532 = n2530 != 10'b0001110110;
  /*# vdp:2298:57 */
  assign n2533 = n2532 & n2529;
  /*# vdp:2298:88 */
  assign n2534 = {1'b0, hv_hcnt};  // uext
  /*# vdp:2298:88 */
  assign n2536 = n2534 != 10'b0010110100;
  /*# vdp:2298:76 */
  assign n2537 = n2536 & n2533;
  /*# vdp:2298:107 */
  assign n2538 = {1'b0, hv_hcnt};  // uext
  /*# vdp:2298:107 */
  assign n2540 = n2538 != 10'b0011110100;
  /*# vdp:2298:95 */
  assign n2541 = n2540 & n2537;
  /*# vdp:2298:126 */
  assign n2542 = {1'b0, hv_hcnt};  // uext
  /*# vdp:2298:126 */
  assign n2544 = n2542 != 10'b0100110100;
  /*# vdp:2298:114 */
  assign n2545 = n2544 & n2541;
  /*# vdp:2299:14 */
  assign n2546 = ~h40;
  /*# vdp:2299:32 */
  assign n2547 = {1'b0, hv_hcnt};  // uext
  /*# vdp:2299:32 */
  assign n2549 = n2547 != 10'b0111100110;
  /*# vdp:2299:20 */
  assign n2550 = n2549 & n2546;
  /*# vdp:2299:51 */
  assign n2551 = {1'b0, hv_hcnt};  // uext
  /*# vdp:2299:51 */
  assign n2553 = n2551 != 10'b0000100110;
  /*# vdp:2299:39 */
  assign n2554 = n2553 & n2550;
  /*# vdp:2299:69 */
  assign n2555 = {1'b0, hv_hcnt};  // uext
  /*# vdp:2299:69 */
  assign n2557 = n2555 != 10'b0001100110;
  /*# vdp:2299:57 */
  assign n2558 = n2557 & n2554;
  /*# vdp:2299:88 */
  assign n2559 = {1'b0, hv_hcnt};  // uext
  /*# vdp:2299:88 */
  assign n2561 = n2559 != 10'b0010100110;
  /*# vdp:2299:76 */
  assign n2562 = n2561 & n2558;
  /*# vdp:2299:107 */
  assign n2563 = {1'b0, hv_hcnt};  // uext
  /*# vdp:2299:107 */
  assign n2565 = n2563 != 10'b0011100110;
  /*# vdp:2299:95 */
  assign n2566 = n2565 & n2562;
  /*# vdp:2298:134 */
  assign n2567 = n2545 | n2566;
  /*# vdp:2297:13 */
  assign n2568 = n2567 ? 1'b0 : 1'b1;
  /*# vdp:2304:18 */
  assign n2572 = ~RST_N;
  /*# vdp:2355:40 */
  assign n2574 = ~HL;
  /*# vdp:2355:33 */
  assign n2575 = n2574 & old_hl;
  /*# vdp:2356:42 */
  assign n2576 = hv_vcnt_ext[7:1]; // extract
  /*# vdp:2356:55 */
  assign n2577 = {n2576, hv8};
  /*# vdp:2356:70 */
  assign n2578 = hv_hcnt[8:1]; // extract
  /*# vdp:2356:61 */
  assign n2579 = {n2577, n2578};
  /*# vdp:2355:17 */
  assign n2582 = n2575 ? 1'b1 : 1'b0;
  /*# vdp:2355:17 */
  assign n2584 = n2575 ? n2579 : hv;
  /*# vdp:2360:23 */
  assign n2585 = ~m3;
  /*# vdp:2361:42 */
  assign n2586 = hv_vcnt_ext[7:1]; // extract
  /*# vdp:2361:55 */
  assign n2587 = {n2586, hv8};
  /*# vdp:2361:70 */
  assign n2588 = hv_hcnt[8:1]; // extract
  /*# vdp:2361:61 */
  assign n2589 = {n2587, n2588};
  /*# vdp:2360:17 */
  assign n2590 = n2585 ? n2589 : n2584;
  /*# vdp:2368:40 */
  assign n2592 = hv_pixdiv + 4'b0001;
  /*# vdp:2369:31 */
  assign n2593 = h40 & rs0;
  /*# vdp:2370:37 */
  assign n2595 = hv_pixdiv == 4'b0111;
  /*# vdp:2370:56 */
  assign n2597 = $unsigned(hv_hcnt) <= $unsigned(9'b111001100);
  /*# vdp:2370:74 */
  assign n2599 = $unsigned(hv_hcnt) > $unsigned(9'b111101101);
  /*# vdp:2370:63 */
  assign n2600 = n2597 | n2599;
  /*# vdp:2370:91 */
  assign n2602 = hv_hcnt == 9'b111011101;
  /*# vdp:2370:80 */
  assign n2603 = n2600 | n2602;
  /*# vdp:2370:43 */
  assign n2604 = n2603 & n2595;
  /*# vdp:2371:37 */
  assign n2606 = hv_pixdiv == 4'b1000;
  /*# vdp:2371:56 */
  assign n2608 = hv_hcnt == 9'b111010100;
  /*# vdp:2371:73 */
  assign n2610 = hv_hcnt == 9'b111010101;
  /*# vdp:2371:62 */
  assign n2611 = n2608 | n2610;
  /*# vdp:2371:90 */
  assign n2613 = hv_hcnt == 9'b111100101;
  /*# vdp:2371:79 */
  assign n2614 = n2611 | n2613;
  /*# vdp:2371:107 */
  assign n2616 = hv_hcnt == 9'b111100110;
  /*# vdp:2371:96 */
  assign n2617 = n2614 | n2616;
  /*# vdp:2371:43 */
  assign n2618 = n2617 & n2606;
  /*# vdp:2370:99 */
  assign n2619 = n2604 | n2618;
  /*# vdp:2372:36 */
  assign n2621 = hv_pixdiv == 4'b1001;
  /*# vdp:2371:116 */
  assign n2622 = n2619 | n2621;
  /*# vdp:2369:45 */
  assign n2623 = n2622 & n2593;
  /*# vdp:2373:25 */
  assign n2624 = ~rs0;
  /*# vdp:2373:31 */
  assign n2625 = h40 & n2624;
  /*# vdp:2373:59 */
  assign n2627 = hv_pixdiv == 4'b0111;
  /*# vdp:2373:45 */
  assign n2628 = n2627 & n2625;
  /*# vdp:2372:46 */
  assign n2629 = n2623 | n2628;
  /*# vdp:2374:25 */
  assign n2630 = ~rs0;
  /*# vdp:2374:39 */
  assign n2631 = ~h40;
  /*# vdp:2374:31 */
  assign n2632 = n2631 & n2630;
  /*# vdp:2374:59 */
  assign n2634 = hv_pixdiv == 4'b1001;
  /*# vdp:2374:45 */
  assign n2635 = n2634 & n2632;
  /*# vdp:2373:66 */
  assign n2636 = n2629 | n2635;
  /*# vdp:2375:39 */
  assign n2637 = ~h40;
  /*# vdp:2375:31 */
  assign n2638 = n2637 & rs0;
  /*# vdp:2375:59 */
  assign n2640 = hv_pixdiv == 4'b0111;
  /*# vdp:2375:45 */
  assign n2641 = n2640 & n2638;
  /*# vdp:2374:67 */
  assign n2642 = n2636 | n2641;
  /*# vdp:2377:51 */
  assign n2643 = h_disp_start + h_total_width;
  /*# vdp:2377:67 */
  assign n2645 = n2643 - 9'b000000001;
  /*# vdp:2377:36 */
  assign n2646 = hv_hcnt == n2645;
  /*# vdp:2381:52 */
  assign n2648 = hv_hcnt + 9'b000000001;
  /*# vdp:2377:25 */
  assign n2649 = n2646 ? h_disp_start : n2648;
  /*# vdp:2384:36 */
  assign n2650 = hv_hcnt == h_int_pos;
  /*# vdp:2385:59 */
  assign n2651 = v_disp_start + v_total_height;
  /*# vdp:2385:76 */
  assign n2653 = n2651 - 9'b000000001;
  /*# vdp:2385:44 */
  assign n2654 = hv_vcnt == n2653;
  /*# vdp:2386:41 */
  assign n2655 = ~v30;
  /*# vdp:2386:47 */
  assign n2656 = n2655 | PAL;
  /*# vdp:2385:80 */
  assign n2657 = n2656 & n2654;
  /*# vdp:2390:60 */
  assign n2659 = hv_vcnt + 9'b000000001;
  /*# vdp:2385:33 */
  assign n2660 = n2657 ? v_disp_start : n2659;
  /*# vdp:2393:44 */
  assign n2662 = hv_vcnt == 9'b111111111;
  /*# vdp:2399:44 */
  assign n2665 = hv_vcnt == 9'b111111110;
  /*# vdp:2401:63 */
  assign n2667 = v_disp_height - 9'b000000001;
  /*# vdp:2401:47 */
  assign n2668 = hv_vcnt == n2667;
  /*# vdp:2401:33 */
  assign n2670 = n2668 ? 1'b0 : hint_en;
  /*# vdp:2399:33 */
  assign n2672 = n2665 ? 1'b1 : n2670;
  /*# vdp:2405:44 */
  assign n2673 = ~hint_en;
  /*# vdp:2408:55 */
  assign n2675 = hint_count == 8'b00000000;
  /*# vdp:2412:74 */
  assign n2677 = hint_count - 8'b00000001;
  /*# vdp:2408:41 */
  assign n2678 = n2675 ? hit : n2677;
  /*# vdp:2408:41 */
  assign n2681 = n2675 ? 1'b1 : 1'b0;
  /*# vdp:2405:33 */
  assign n2682 = n2673 ? hit : n2678;
  /*# vdp:2405:33 */
  assign n2684 = n2673 ? 1'b0 : n2681;
  /*# vdp:2416:44 */
  assign n2686 = hv_vcnt == 9'b111111110;
  /*# vdp:2418:47 */
  assign n2688 = hv_vcnt == 9'b111111111;
  /*# vdp:2420:63 */
  assign n2690 = v_disp_height - 9'b000000010;
  /*# vdp:2420:47 */
  assign n2691 = hv_vcnt == n2690;
  /*# vdp:2422:63 */
  assign n2693 = v_disp_height - 9'b000000001;
  /*# vdp:2422:47 */
  assign n2694 = hv_vcnt == n2693;
  /*# vdp:2422:33 */
  assign n2696 = n2694 ? 1'b0 : v_active;
  /*# vdp:2420:33 */
  assign n2697 = n2691 ? v_active : n2696;
  /*# vdp:2420:33 */
  assign n2699 = n2691 ? 1'b0 : pre_v_active;
  /*# vdp:2418:33 */
  assign n2701 = n2688 ? 1'b1 : n2697;
  /*# vdp:2418:33 */
  assign n2702 = n2688 ? pre_v_active : n2699;
  /*# vdp:2416:33 */
  assign n2703 = n2686 ? v_active : n2701;
  /*# vdp:2416:33 */
  assign n2705 = n2686 ? 1'b1 : n2702;
  /*# vdp:2384:25 */
  assign n2709 = n2650 ? n2684 : 1'b0;
  /*# vdp:2384:25 */
  assign n2712 = n2662 & n2650;
  /*# vdp:2427:36 */
  assign n2714 = hv_hcnt == hblank_start;
  /*# vdp:2428:44 */
  assign n2716 = hv_vcnt == 9'b000000000;
  /*# vdp:2430:47 */
  assign n2717 = hv_vcnt == v_disp_height;
  /*# vdp:2430:33 */
  assign n2719 = n2717 ? 1'b0 : v_active_disp;
  /*# vdp:2428:33 */
  assign n2721 = n2716 ? 1'b1 : n2719;
  /*# vdp:2434:44 */
  assign n2722 = hv_vcnt == vborder_start;
  /*# vdp:2434:33 */
  assign n2724 = n2722 ? 1'b0 : vbl_area;
  /*# vdp:2437:44 */
  assign n2725 = hv_vcnt == vborder_end;
  /*# vdp:2437:33 */
  assign n2727 = n2725 ? 1'b1 : n2724;
  /*# vdp:2442:48 */
  assign n2731 = h_int_pos + 9'b000000100;
  /*# vdp:2442:36 */
  assign n2732 = hv_hcnt == n2731;
  /*# vdp:2443:44 */
  assign n2734 = hv_vcnt == 9'b111111111;
  /*# vdp:2445:47 */
  assign n2735 = hv_vcnt == v_disp_height;
  /*# vdp:2445:33 */
  assign n2737 = n2735 ? 1'b1 : in_vbl;
  /*# vdp:2443:33 */
  assign n2739 = n2734 ? 1'b0 : n2737;
  /*# vdp:2450:36 */
  assign n2741 = hv_hcnt == hblank_end;
  /*# vdp:2450:25 */
  assign n2743 = n2741 ? 1'b0 : in_hbl;
  /*# vdp:2450:25 */
  assign n2745 = n2741 ? 1'b0 : m_hbl;
  /*# vdp:2455:36 */
  assign n2746 = hv_hcnt == hblank_start;
  /*# vdp:2455:25 */
  assign n2748 = n2746 ? 1'b1 : n2743;
  /*# vdp:2459:50 */
  assign n2750 = hblank_start - 9'b000000011;
  /*# vdp:2459:36 */
  assign n2751 = hv_hcnt == n2750;
  /*# vdp:2459:25 */
  assign n2753 = n2751 ? 1'b1 : n2745;
  /*# vdp:2463:36 */
  assign n2755 = hv_hcnt == 9'b000000000;
  /*# vdp:2464:44 */
  assign n2756 = hv_vcnt == v_int_pos;
  /*# vdp:2466:50 */
  assign n2757 = ~field;
  /*# vdp:2464:33 */
  assign n2760 = n2756 ? 1'b1 : 1'b0;
  /*# vdp:2464:33 */
  assign n2763 = n2756 ? 1'b1 : 1'b0;
  /*# vdp:2369:17 */
  assign n2765 = n2873 ? 12'b100101110101 : vint_t80_wait;
  /*# vdp:2463:25 */
  assign n2768 = n2755 ? n2760 : 1'b0;
  /*# vdp:2463:25 */
  assign n2770 = n2755 ? n2763 : 1'b0;
  /*# vdp:2463:25 */
  assign n2771 = n2756 & n2755;
  /*# vdp:2463:25 */
  assign n2772 = n2756 & n2755;
  /*# vdp:2475:47 */
  assign n2773 = ~de;
  /*# vdp:2475:41 */
  assign n2774 = in_vbl | n2773;
  /*# vdp:2477:49 */
  assign n2775 = ~refresh_slot;
  /*# vdp:2479:63 */
  assign n2776 = hv_hcnt[0]; // extract
  /*# vdp:2479:52 */
  assign n2777 = ~n2776;
  /*# vdp:2477:33 */
  assign n2779 = n2775 ? n2777 : 1'b0;
  /*# vdp:2482:44 */
  assign n2780 = hv_hcnt[3:0]; // extract
  /*# vdp:2482:57 */
  assign n2782 = n2780 == 4'b0100;
  /*# vdp:2482:77 */
  assign n2783 = hv_hcnt[5:4]; // extract
  /*# vdp:2482:90 */
  assign n2785 = n2783 != 2'b11;
  /*# vdp:2482:66 */
  assign n2786 = n2785 & n2782;
  /*# vdp:2482:110 */
  assign n2787 = $unsigned(hv_hcnt) < $unsigned(h_disp_width);
  /*# vdp:2482:98 */
  assign n2788 = n2787 & n2786;
  /*# vdp:2483:65 */
  assign n2790 = hv_hcnt == 9'b101000010;
  /*# vdp:2483:82 */
  assign n2792 = hv_hcnt == 9'b101000100;
  /*# vdp:2483:71 */
  assign n2793 = n2790 | n2792;
  /*# vdp:2483:99 */
  assign n2795 = hv_hcnt == 9'b111010000;
  /*# vdp:2483:88 */
  assign n2796 = n2793 | n2795;
  /*# vdp:2483:52 */
  assign n2797 = n2796 & h40;
  /*# vdp:2482:126 */
  assign n2798 = n2788 | n2797;
  /*# vdp:2484:46 */
  assign n2799 = ~h40;
  /*# vdp:2484:65 */
  assign n2801 = hv_hcnt == 9'b100100010;
  /*# vdp:2484:82 */
  assign n2803 = hv_hcnt == 9'b111100110;
  /*# vdp:2484:71 */
  assign n2804 = n2801 | n2803;
  /*# vdp:2484:99 */
  assign n2806 = hv_hcnt == 9'b100000010;
  /*# vdp:2484:88 */
  assign n2807 = n2804 | n2806;
  /*# vdp:2484:116 */
  assign n2809 = hv_hcnt == 9'b100000100;
  /*# vdp:2484:105 */
  assign n2810 = n2807 | n2809;
  /*# vdp:2484:52 */
  assign n2811 = n2810 & n2799;
  /*# vdp:2483:107 */
  assign n2812 = n2798 | n2811;
  /*# vdp:2482:33 */
  assign n2815 = n2812 ? 1'b1 : 1'b0;
  /*# vdp:2475:25 */
  assign n2816 = n2774 ? n2779 : n2815;
  /*# vdp:2492:37 */
  assign n2817 = hv_hcnt[3:0]; // extract
  /*# vdp:2493:33 */
  assign n2819 = n2817 == 4'b0010;
  /*# vdp:2494:33 */
  assign n2821 = n2817 == 4'b0100;
  /*# vdp:2497:33 */
  assign n2823 = n2817 == 4'b1010;
  /*# vdp:2498:33 */
  assign n2825 = n2817 == 4'b1100;
  /*# vdp:2502:41 */
  assign n2828 = OBJ_LIMIT_HIGH_EN ? 1'b1 : 1'b0;
  /*# vdp:2500:33 */
  assign n2830 = n2817 == 4'b0000;
  /*# vdp:2492:25 */
  assign n2831 = {n2830, n2825, n2823, n2821, n2819};
  /*# vdp:2492:25 */
  always @*
    case (n2831)
      5'b10000: n2834 = 1'b0;
      5'b01000: n2834 = 1'b0;
      5'b00100: n2834 = 1'b1;
      5'b00010: n2834 = 1'b0;
      5'b00001: n2834 = 1'b0;
      default: n2834 = 1'b0;
    endcase
  /*# vdp:2492:25 */
  always @*
    case (n2831)
      5'b10000: n2837 = 1'b0;
      5'b01000: n2837 = 1'b0;
      5'b00100: n2837 = 1'b0;
      5'b00010: n2837 = 1'b0;
      5'b00001: n2837 = 1'b1;
      default: n2837 = 1'b0;
    endcase
  /*# vdp:2492:25 */
  always @*
    case (n2831)
      5'b10000: n2840 = n2828;
      5'b01000: n2840 = 1'b1;
      5'b00100: n2840 = 1'b0;
      5'b00010: n2840 = 1'b0;
      5'b00001: n2840 = 1'b0;
      default: n2840 = 1'b0;
    endcase
  /*# vdp:2508:47 */
  assign n2841 = hv_hcnt[0]; // extract
  /*# vdp:2508:36 */
  assign n2842 = ~n2841;
  /*# vdp:2509:48 */
  assign n2843 = ~de;
  /*# vdp:2509:42 */
  assign n2844 = in_vbl | n2843;
  /*# vdp:2509:55 */
  assign n2845 = refresh_slot & n2844;
  /*# vdp:2509:25 */
  assign n2848 = n2845 ? 1'b1 : 1'b0;
  /*# vdp:2369:17 */
  assign n2850 = n2642 ? n2848 : 1'b0;
  /*# vdp:2369:17 */
  assign n2853 = n2642 ? n2816 : 1'b0;
  /*# vdp:2369:17 */
  assign n2856 = n2642 ? n2842 : 1'b0;
  /*# vdp:2369:17 */
  assign n2860 = n2732 & n2642;
  /*# vdp:2369:17 */
  assign n2861 = n2714 & n2642;
  /*# vdp:2369:17 */
  assign n2862 = n2650 & n2642;
  /*# vdp:2369:17 */
  assign n2863 = n2650 & n2642;
  /*# vdp:2369:17 */
  assign n2865 = n2642 ? n2709 : 1'b0;
  /*# vdp:2369:17 */
  assign n2868 = n2642 ? n2768 : 1'b0;
  /*# vdp:2369:17 */
  assign n2871 = n2642 ? n2770 : 1'b0;
  /*# vdp:2369:17 */
  assign n2873 = n2771 & n2642;
  /*# vdp:2369:17 */
  assign n2874 = n2650 & n2642;
  /*# vdp:2369:17 */
  assign n2875 = n2714 & n2642;
  /*# vdp:2369:17 */
  assign n2876 = n2650 & n2642;
  /*# vdp:2369:17 */
  assign n2877 = n2772 & n2642;
  /*# vdp:2369:17 */
  assign n2878 = n2712 & n2642;
  /*# vdp:2369:17 */
  assign n2880 = n2642 ? 4'b0000 : n2592;
  /*# vdp:2369:17 */
  assign n2882 = n2650 & n2642;
  /*# vdp:2369:17 */
  assign n2884 = n2642 ? n2834 : 1'b0;
  /*# vdp:2369:17 */
  assign n2887 = n2642 ? n2837 : 1'b0;
  /*# vdp:2369:17 */
  assign n2891 = n2642 ? 1'b1 : 1'b0;
  /*# vdp:2369:17 */
  assign n2894 = n2642 ? n2840 : 1'b0;
  /*# vdp:2515:34 */
  assign n2896 = {1'b0, vint_t80_wait};  // uext
  /*# vdp:2515:34 */
  assign n2898 = n2896 == 13'b0000000000000;
  /*# vdp:2516:25 */
  assign n2901 = vint_t80_ff ? 1'b1 : 1'b0;
  /*# vdp:2520:56 */
  assign n2903 = vint_t80_wait - 12'b000000000001;
  /*# vdp:2515:17 */
  assign n2905 = n2898 ? n2901 : 1'b0;
  /*# vdp:2515:17 */
  assign n2907 = n2898 ? n2765 : n2903;
  /*# vdp:2528:69 */
  assign n2991 = hscroll_read + 9'b000001000;
  /*# vdp:2528:54 */
  assign n2992 = hv_hcnt == n2991;
  /*# vdp:2528:42 */
  assign n2993 = n2992 & v_active;
  /*# vdp:2528:22 */
  assign n2994 = n2993 ? 1'b1 : 1'b0;
  /*# vdp:2533:70 */
  assign n2998 = h_int_pos + 9'b000000001;
  /*# vdp:2533:58 */
  assign n2999 = hv_hcnt == n2998;
  /*# vdp:2533:46 */
  assign n3000 = n2999 & pre_v_active;
  /*# vdp:2533:22 */
  assign n3001 = n3000 ? 1'b1 : 1'b0;
  /*# vdp:2535:58 */
  assign n3005 = hv_hcnt == 9'b000000000;
  /*# vdp:2535:46 */
  assign n3006 = n3005 & pre_v_active;
  /*# vdp:2535:22 */
  assign n3007 = n3006 ? 1'b1 : 1'b0;
  /*# vdp:2537:73 */
  assign n3011 = h_disp_width + 9'b000000101;
  /*# vdp:2537:58 */
  assign n3012 = hv_hcnt == n3011;
  /*# vdp:2537:46 */
  assign n3013 = n3012 & pre_v_active;
  /*# vdp:2537:22 */
  assign n3014 = n3013 ? 1'b1 : 1'b0;
  /*# vdp:2545:29 */
  assign n3020 = ~vbl_area;
  /*# vdp:2555:25 */
  assign n3022 = hv_pixdiv == 4'b0000;
  /*# vdp:2566:63 */
  assign n3024 = {1'b0, bgcol};
  /*# vdp:2563:33 */
  assign n3025 = de ? obj_colinfo_q_a : n3024;
  /*# vdp:2561:25 */
  assign n3027 = hv_pixdiv == 4'b0010;
  /*# vdp:2570:25 */
  assign n3029 = hv_pixdiv == 4'b0011;
  /*# vdp:2554:25 */
  assign n3030 = {n3029, n3027, n3022};
  /*# vdp:2554:25 */
  always @*
    case (n3030)
      3'b100: n3031 = obj_colinfo_addr_rd_rend;
      3'b010: n3031 = obj_colinfo_addr_rd_rend;
      3'b001: n3031 = hv_hcnt;
      default: n3031 = obj_colinfo_addr_rd_rend;
    endcase
  /*# vdp:2554:25 */
  always @*
    case (n3030)
      3'b100: n3032 = obj_colinfo_addr_wr_rend;
      3'b010: n3032 = obj_colinfo_addr_wr_rend;
      3'b001: n3032 = hv_hcnt;
      default: n3032 = obj_colinfo_addr_wr_rend;
    endcase
  /*# vdp:2554:25 */
  always @*
    case (n3030)
      3'b100: n3036 = 1'b0;
      3'b010: n3036 = 1'b1;
      3'b001: n3036 = 1'b0;
      default: n3036 = obj_colinfo_we_rend;
    endcase
  /*# vdp:2554:25 */
  always @*
    case (n3030)
      3'b100: n3037 = obj_colinfo2_addr_wr;
      3'b010: n3037 = obj_colinfo2_addr_wr;
      3'b001: n3037 = hv_hcnt;
      default: n3037 = obj_colinfo2_addr_wr;
    endcase
  /*# vdp:2554:25 */
  always @*
    case (n3030)
      3'b100: n3038 = obj_colinfo2_d;
      3'b010: n3038 = n3025;
      3'b001: n3038 = obj_colinfo2_d;
      default: n3038 = obj_colinfo2_d;
    endcase
  /*# vdp:2554:25 */
  always @*
    case (n3030)
      3'b100: n3041 = 1'b0;
      3'b010: n3041 = 1'b1;
      3'b001: n3041 = obj_colinfo2_we;
      default: n3041 = obj_colinfo2_we;
    endcase
  /*# vdp:2582:18 */
  always @*
    n3059_cold = n5365; // (isignal)
  initial
    n3059_cold = 6'bX;
  /*# vdp:2583:18 */
  always @*
    n3059_x = n5366; // (isignal)
  initial
    n3059_x = 9'bX;
  /*# vdp:2587:33 */
  assign n3065 = in_hbl | vbl_area;
  /*# vdp:2590:46 */
  assign n3067 = hv_pixdiv == 4'b0101;
  /*# vdp:2590:33 */
  assign n3069 = n3067 ? 4'b0000 : ff_r;
  /*# vdp:2590:33 */
  assign n3071 = n3067 ? 4'b0000 : ff_g;
  /*# vdp:2590:33 */
  assign n3073 = n3067 ? 4'b0000 : ff_b;
  /*# vdp:2598:46 */
  assign n3074 = hv_hcnt - hblank_end;
  /*# vdp:2598:59 */
  assign n3076 = n3074 - 9'b000001101;
  /*# vdp:2597:25 */
  assign n3078 = hv_pixdiv == 4'b0000;
  /*# vdp:2604:65 */
  assign n3079 = bga_colinfo_q_b[6]; // extract
  /*# vdp:2604:69 */
  assign n3080 = ~n3079;
  /*# vdp:2604:46 */
  assign n3081 = n3080 & shi;
  /*# vdp:2604:94 */
  assign n3082 = bgb_colinfo_q_b[6]; // extract
  /*# vdp:2604:98 */
  assign n3083 = ~n3082;
  /*# vdp:2604:75 */
  assign n3084 = n3083 & n3081;
  /*# vdp:2604:33 */
  assign n3087 = n3084 ? 2'b00 : 2'b01;
  /*# vdp:2603:25 */
  assign n3089 = hv_pixdiv == 4'b0010;
  /*# vdp:2612:65 */
  assign n3090 = obj_colinfo2_q[6]; // extract
  /*# vdp:2613:58 */
  assign n3091 = bga_colinfo_q_b[6]; // extract
  /*# vdp:2613:62 */
  assign n3092 = ~n3091;
  /*# vdp:2613:86 */
  assign n3093 = bga_colinfo_q_b[3:0]; // extract
  /*# vdp:2613:99 */
  assign n3095 = n3093 == 4'b0000;
  /*# vdp:2613:68 */
  assign n3096 = n3092 | n3095;
  /*# vdp:2614:58 */
  assign n3097 = bgb_colinfo_q_b[6]; // extract
  /*# vdp:2614:62 */
  assign n3098 = ~n3097;
  /*# vdp:2614:86 */
  assign n3099 = bgb_colinfo_q_b[3:0]; // extract
  /*# vdp:2614:99 */
  assign n3101 = n3099 == 4'b0000;
  /*# vdp:2614:68 */
  assign n3102 = n3098 | n3101;
  /*# vdp:2613:109 */
  assign n3103 = n3102 & n3096;
  /*# vdp:2612:75 */
  assign n3104 = n3090 | n3103;
  /*# vdp:2612:46 */
  assign n3105 = n3104 & shi;
  /*# vdp:2616:58 */
  assign n3106 = obj_colinfo2_q[5:0]; // extract
  /*# vdp:2616:71 */
  assign n3108 = n3106 == 6'b111110;
  /*# vdp:2618:61 */
  assign n3110 = pix_mode == 2'b00;
  /*# vdp:2618:49 */
  assign n3113 = n3110 ? 2'b01 : 2'b10;
  /*# vdp:2623:61 */
  assign n3114 = obj_colinfo2_q[5:0]; // extract
  /*# vdp:2623:74 */
  assign n3116 = n3114 == 6'b111111;
  /*# vdp:2626:62 */
  assign n3117 = obj_colinfo2_q[6]; // extract
  /*# vdp:2626:90 */
  assign n3118 = obj_colinfo2_q[3:0]; // extract
  /*# vdp:2626:103 */
  assign n3120 = n3118 != 4'b0000;
  /*# vdp:2626:72 */
  assign n3121 = n3120 & n3117;
  /*# vdp:2627:62 */
  assign n3122 = obj_colinfo2_q[3:0]; // extract
  /*# vdp:2627:75 */
  assign n3124 = n3122 == 4'b1110;
  /*# vdp:2626:114 */
  assign n3125 = n3121 | n3124;
  /*# vdp:2626:41 */
  assign n3127 = n3125 ? 2'b01 : pix_mode;
  /*# vdp:2623:41 */
  assign n3129 = n3116 ? 2'b00 : n3127;
  /*# vdp:2616:41 */
  assign n3130 = n3108 ? n3113 : n3129;
  /*# vdp:2612:33 */
  assign n3131 = n3105 ? n3130 : pix_mode;
  /*# vdp:2633:50 */
  assign n3132 = obj_colinfo2_q[3:0]; // extract
  /*# vdp:2633:63 */
  assign n3134 = n3132 != 4'b0000;
  /*# vdp:2633:91 */
  assign n3135 = obj_colinfo2_q[6]; // extract
  /*# vdp:2633:73 */
  assign n3136 = n3135 & n3134;
  /*# vdp:2634:45 */
  assign n3137 = ~shi;
  /*# vdp:2634:67 */
  assign n3138 = obj_colinfo2_q[5:1]; // extract
  /*# vdp:2634:80 */
  assign n3140 = n3138 != 5'b11111;
  /*# vdp:2634:50 */
  assign n3141 = n3137 | n3140;
  /*# vdp:2633:101 */
  assign n3142 = n3141 & n3136;
  /*# vdp:2634:92 */
  assign n3143 = SPR_EN & n3142;
  /*# vdp:2635:62 */
  assign n3144 = obj_colinfo2_q[5:0]; // extract
  /*# vdp:2636:54 */
  assign n3145 = bga_colinfo_q_b[3:0]; // extract
  /*# vdp:2636:67 */
  assign n3147 = n3145 != 4'b0000;
  /*# vdp:2636:96 */
  assign n3148 = bga_colinfo_q_b[6]; // extract
  /*# vdp:2636:77 */
  assign n3149 = n3148 & n3147;
  /*# vdp:2636:106 */
  assign n3150 = BGA_EN & n3149;
  /*# vdp:2637:63 */
  assign n3151 = bga_colinfo_q_b[5:0]; // extract
  /*# vdp:2638:54 */
  assign n3152 = bgb_colinfo_q_b[3:0]; // extract
  /*# vdp:2638:67 */
  assign n3154 = n3152 != 4'b0000;
  /*# vdp:2638:96 */
  assign n3155 = bgb_colinfo_q_b[6]; // extract
  /*# vdp:2638:77 */
  assign n3156 = n3155 & n3154;
  /*# vdp:2638:106 */
  assign n3157 = BGB_EN & n3156;
  /*# vdp:2639:63 */
  assign n3158 = bgb_colinfo_q_b[5:0]; // extract
  /*# vdp:2640:53 */
  assign n3159 = obj_colinfo2_q[3:0]; // extract
  /*# vdp:2640:66 */
  assign n3161 = n3159 != 4'b0000;
  /*# vdp:2641:45 */
  assign n3162 = ~shi;
  /*# vdp:2641:67 */
  assign n3163 = obj_colinfo2_q[5:1]; // extract
  /*# vdp:2641:80 */
  assign n3165 = n3163 != 5'b11111;
  /*# vdp:2641:50 */
  assign n3166 = n3162 | n3165;
  /*# vdp:2640:76 */
  assign n3167 = n3166 & n3161;
  /*# vdp:2641:92 */
  assign n3168 = SPR_EN & n3167;
  /*# vdp:2642:62 */
  assign n3169 = obj_colinfo2_q[5:0]; // extract
  /*# vdp:2643:54 */
  assign n3170 = bga_colinfo_q_b[3:0]; // extract
  /*# vdp:2643:67 */
  assign n3172 = n3170 != 4'b0000;
  /*# vdp:2643:77 */
  assign n3173 = BGA_EN & n3172;
  /*# vdp:2644:63 */
  assign n3174 = bga_colinfo_q_b[5:0]; // extract
  /*# vdp:2645:54 */
  assign n3175 = bgb_colinfo_q_b[3:0]; // extract
  /*# vdp:2645:67 */
  assign n3177 = n3175 != 4'b0000;
  /*# vdp:2645:77 */
  assign n3178 = BGB_EN & n3177;
  /*# vdp:2646:63 */
  assign n3179 = bgb_colinfo_q_b[5:0]; // extract
  /*# vdp:2645:33 */
  assign n3180 = n3178 ? n3179 : bgcol;
  /*# vdp:2643:33 */
  assign n3181 = n3173 ? n3174 : n3180;
  /*# vdp:2640:33 */
  assign n3182 = n3168 ? n3169 : n3181;
  /*# vdp:2638:33 */
  assign n3183 = n3157 ? n3158 : n3182;
  /*# vdp:2636:33 */
  assign n3184 = n3150 ? n3151 : n3183;
  /*# vdp:2633:33 */
  assign n3185 = n3143 ? n3144 : n3184;
  /*# vdp:2651:50 */
  assign n3186 = obj_colinfo2_q[3:0]; // extract
  /*# vdp:2651:63 */
  assign n3188 = n3186 != 4'b0000;
  /*# vdp:2651:91 */
  assign n3189 = obj_colinfo2_q[6]; // extract
  /*# vdp:2651:73 */
  assign n3190 = n3189 & n3188;
  /*# vdp:2651:109 */
  assign n3191 = ~shi;
  /*# vdp:2651:131 */
  assign n3192 = obj_colinfo2_q[5:1]; // extract
  /*# vdp:2651:144 */
  assign n3194 = n3192 != 5'b11111;
  /*# vdp:2651:114 */
  assign n3195 = n3191 | n3194;
  /*# vdp:2651:101 */
  assign n3196 = n3195 & n3190;
  /*# vdp:2653:54 */
  assign n3197 = bga_colinfo_q_b[6]; // extract
  /*# vdp:2653:83 */
  assign n3198 = bga_colinfo_q_b[7]; // extract
  /*# vdp:2653:64 */
  assign n3199 = n3198 & n3197;
  /*# vdp:2655:54 */
  assign n3200 = bgb_colinfo_q_b[6]; // extract
  /*# vdp:2655:83 */
  assign n3201 = bgb_colinfo_q_b[7]; // extract
  /*# vdp:2655:64 */
  assign n3202 = n3201 & n3200;
  /*# vdp:2657:53 */
  assign n3203 = obj_colinfo2_q[3:0]; // extract
  /*# vdp:2657:66 */
  assign n3205 = n3203 != 4'b0000;
  /*# vdp:2657:84 */
  assign n3206 = ~shi;
  /*# vdp:2657:106 */
  assign n3207 = obj_colinfo2_q[5:1]; // extract
  /*# vdp:2657:119 */
  assign n3209 = n3207 != 5'b11111;
  /*# vdp:2657:89 */
  assign n3210 = n3206 | n3209;
  /*# vdp:2657:76 */
  assign n3211 = n3210 & n3205;
  /*# vdp:2660:73 */
  assign n3212 = bga_colinfo_q_b[7]; // extract
  /*# vdp:2657:33 */
  assign n3214 = n3211 ? 1'b0 : n3212;
  /*# vdp:2655:33 */
  assign n3216 = n3202 ? 1'b1 : n3214;
  /*# vdp:2653:33 */
  assign n3218 = n3199 ? 1'b1 : n3216;
  /*# vdp:2651:33 */
  assign n3220 = n3196 ? 1'b0 : n3218;
  /*# vdp:2663:41 */
  assign n3221 = dbg[8:7]; // extract
  /*# vdp:2664:41 */
  assign n3223 = n3221 == 2'b00;
  /*# vdp:2665:76 */
  assign n3224 = obj_colinfo2_q[5:0]; // extract
  /*# vdp:2665:41 */
  assign n3226 = n3221 == 2'b01;
  /*# vdp:2666:77 */
  assign n3227 = bga_colinfo_q_b[5:0]; // extract
  /*# vdp:2666:41 */
  assign n3229 = n3221 == 2'b10;
  /*# vdp:2667:77 */
  assign n3230 = bgb_colinfo_q_b[5:0]; // extract
  /*# vdp:2667:41 */
  assign n3232 = n3221 == 2'b11;
  /*# vdp:2663:33 */
  assign n3233 = {n3232, n3229, n3226, n3223};
  /*# vdp:2663:33 */
  always @*
    case (n3233)
      4'b1000: n3234 = n3230;
      4'b0100: n3234 = n3227;
      4'b0010: n3234 = n3224;
      4'b0001: n3234 = bgcol;
      default: n3234 = n3059_cold;
    endcase
  /*# vdp:2671:39 */
  assign n3235 = dbg[6]; // extract
  /*# vdp:2673:42 */
  assign n3236 = dbg[8:7]; // extract
  /*# vdp:2673:55 */
  assign n3238 = n3236 != 2'b00;
  /*# vdp:2674:52 */
  assign n3239 = n3185 & n3234;
  /*# vdp:2673:33 */
  assign n3240 = n3238 ? n3239 : n3185;
  /*# vdp:2671:33 */
  assign n3241 = n3235 ? n3234 : n3240;
  /*# vdp:2677:38 */
  assign n3242 = $unsigned(n3059_x) >= $unsigned(h_disp_width);
  /*# vdp:2677:71 */
  assign n3243 = ~v_active_disp;
  /*# vdp:2677:54 */
  assign n3244 = n3242 | n3243;
  /*# vdp:2677:33 */
  assign n3246 = n3244 ? 2'b01 : n3131;
  /*# vdp:2677:33 */
  assign n3247 = n3244 ? bgcol : n3241;
  /*# vdp:2611:25 */
  assign n3249 = hv_pixdiv == 4'b0011;
  /*# vdp:2686:39 */
  assign n3250 = $unsigned(n3059_x) >= $unsigned(h_disp_width);
  /*# vdp:2686:72 */
  assign n3251 = ~v_active_disp;
  /*# vdp:2686:55 */
  assign n3252 = n3250 | n3251;
  /*# vdp:2686:94 */
  assign n3253 = ~BORDER_EN;
  /*# vdp:2686:106 */
  assign n3254 = dbg[8:7]; // extract
  /*# vdp:2686:119 */
  assign n3256 = n3254 != 2'b00;
  /*# vdp:2686:100 */
  assign n3257 = n3253 | n3256;
  /*# vdp:2686:79 */
  assign n3258 = n3257 & n3252;
  /*# vdp:2694:72 */
  assign n3259 = cram_data[8:6]; // extract
  /*# vdp:2694:61 */
  assign n3261 = {1'b0, n3259};
  /*# vdp:2695:72 */
  assign n3262 = cram_data[5:3]; // extract
  /*# vdp:2695:61 */
  assign n3264 = {1'b0, n3262};
  /*# vdp:2696:72 */
  assign n3265 = cram_data[2:0]; // extract
  /*# vdp:2696:61 */
  assign n3267 = {1'b0, n3265};
  /*# vdp:2692:41 */
  assign n3269 = pix_mode == 2'b00;
  /*# vdp:2700:66 */
  assign n3270 = cram_data[8:6]; // extract
  /*# vdp:2700:79 */
  assign n3272 = {n3270, 1'b0};
  /*# vdp:2701:66 */
  assign n3273 = cram_data[5:3]; // extract
  /*# vdp:2701:79 */
  assign n3275 = {n3273, 1'b0};
  /*# vdp:2702:66 */
  assign n3276 = cram_data[2:0]; // extract
  /*# vdp:2702:79 */
  assign n3278 = {n3276, 1'b0};
  /*# vdp:2698:41 */
  assign n3280 = pix_mode == 2'b01;
  /*# vdp:2706:72 */
  assign n3281 = cram_data[8:6]; // extract
  /*# vdp:2706:61 */
  assign n3283 = {1'b0, n3281};
  /*# vdp:2706:85 */
  assign n3285 = n3283 + 4'b0111;
  /*# vdp:2707:72 */
  assign n3286 = cram_data[5:3]; // extract
  /*# vdp:2707:61 */
  assign n3288 = {1'b0, n3286};
  /*# vdp:2707:85 */
  assign n3290 = n3288 + 4'b0111;
  /*# vdp:2708:72 */
  assign n3291 = cram_data[2:0]; // extract
  /*# vdp:2708:61 */
  assign n3293 = {1'b0, n3291};
  /*# vdp:2708:85 */
  assign n3295 = n3293 + 4'b0111;
  /*# vdp:2704:41 */
  assign n3297 = pix_mode == 2'b10;
  /*# vdp:2691:38 */
  assign n3298 = {n3297, n3280, n3269};
  /*# vdp:2691:38 */
  always @*
    case (n3298)
      3'b100: n3300 = n3295;
      3'b010: n3300 = n3278;
      3'b001: n3300 = n3267;
      default: n3300 = 4'bX;
    endcase
  /*# vdp:2691:38 */
  always @*
    case (n3298)
      3'b100: n3302 = n3290;
      3'b010: n3302 = n3275;
      3'b001: n3302 = n3264;
      default: n3302 = 4'bX;
    endcase
  /*# vdp:2691:38 */
  always @*
    case (n3298)
      3'b100: n3304 = n3285;
      3'b010: n3304 = n3272;
      3'b001: n3304 = n3261;
      default: n3304 = 4'bX;
    endcase
  /*# vdp:2686:33 */
  assign n3306 = n3258 ? 4'b0000 : n3300;
  /*# vdp:2686:33 */
  assign n3308 = n3258 ? 4'b0000 : n3302;
  /*# vdp:2686:33 */
  assign n3310 = n3258 ? 4'b0000 : n3304;
  /*# vdp:2685:25 */
  assign n3312 = hv_pixdiv == 4'b0101;
  /*# vdp:2596:25 */
  assign n3313 = {n3312, n3249, n3089, n3078};
  /*# vdp:2596:25 */
  always @*
    case (n3313)
      4'b1000: n3314 = n4869;
      4'b0100: n3314 = n3220;
      4'b0010: n3314 = n4869;
      4'b0001: n3314 = n4869;
      default: n3314 = n4869;
    endcase
  /*# vdp:2596:25 */
  always @*
    case (n3313)
      4'b1000: n3315 = cram_addr_b;
      4'b0100: n3315 = n3247;
      4'b0010: n3315 = cram_addr_b;
      4'b0001: n3315 = cram_addr_b;
      default: n3315 = cram_addr_b;
    endcase
  /*# vdp:2596:25 */
  always @*
    case (n3313)
      4'b1000: n3316 = bgb_colinfo_addr_b;
      4'b0100: n3316 = bgb_colinfo_addr_b;
      4'b0010: n3316 = bgb_colinfo_addr_b;
      4'b0001: n3316 = n3076;
      default: n3316 = bgb_colinfo_addr_b;
    endcase
  /*# vdp:2596:25 */
  always @*
    case (n3313)
      4'b1000: n3317 = bga_colinfo_addr_b;
      4'b0100: n3317 = bga_colinfo_addr_b;
      4'b0010: n3317 = bga_colinfo_addr_b;
      4'b0001: n3317 = n3076;
      default: n3317 = bga_colinfo_addr_b;
    endcase
  /*# vdp:2596:25 */
  always @*
    case (n3313)
      4'b1000: n3318 = obj_colinfo2_addr_rd;
      4'b0100: n3318 = obj_colinfo2_addr_rd;
      4'b0010: n3318 = obj_colinfo2_addr_rd;
      4'b0001: n3318 = n3076;
      default: n3318 = obj_colinfo2_addr_rd;
    endcase
  /*# vdp:2596:25 */
  always @*
    case (n3313)
      4'b1000: n3319 = pix_mode;
      4'b0100: n3319 = n3246;
      4'b0010: n3319 = n3087;
      4'b0001: n3319 = pix_mode;
      default: n3319 = pix_mode;
    endcase
  /*# vdp:2596:25 */
  always @*
    case (n3313)
      4'b1000: n3320 = n3306;
      4'b0100: n3320 = ff_r;
      4'b0010: n3320 = ff_r;
      4'b0001: n3320 = ff_r;
      default: n3320 = ff_r;
    endcase
  /*# vdp:2596:25 */
  always @*
    case (n3313)
      4'b1000: n3321 = n3308;
      4'b0100: n3321 = ff_g;
      4'b0010: n3321 = ff_g;
      4'b0001: n3321 = ff_g;
      default: n3321 = ff_g;
    endcase
  /*# vdp:2596:25 */
  always @*
    case (n3313)
      4'b1000: n3322 = n3310;
      4'b0100: n3322 = ff_b;
      4'b0010: n3322 = ff_b;
      4'b0001: n3322 = ff_b;
      default: n3322 = ff_b;
    endcase
  /*# vdp:2596:25 */
  always @*
    case (n3313)
      4'b1000: n3324 = n3059_cold;
      4'b0100: n3324 = n3234;
      4'b0010: n3324 = n3059_cold;
      4'b0001: n3324 = n3059_cold;
      default: n3324 = n3059_cold;
    endcase
  /*# vdp:2596:25 */
  always @*
    case (n3313)
      4'b1000: n3325 = n3059_x;
      4'b0100: n3325 = n3059_x;
      4'b0010: n3325 = n3059_x;
      4'b0001: n3325 = n3076;
      default: n3325 = n3059_x;
    endcase
  /*# vdp:2587:17 */
  assign n3326 = n3065 ? n4869 : n3314;
  /*# vdp:2587:17 */
  assign n3327 = n3065 ? cram_addr_b : n3315;
  /*# vdp:2587:17 */
  assign n3329 = n3065 ? 9'b000000000 : n3316;
  /*# vdp:2587:17 */
  assign n3331 = n3065 ? 9'b000000000 : n3317;
  /*# vdp:2587:17 */
  assign n3332 = n3065 ? obj_colinfo2_addr_rd : n3318;
  /*# vdp:2587:17 */
  assign n3333 = n3065 ? pix_mode : n3319;
  /*# vdp:2587:17 */
  assign n3334 = n3065 ? n3069 : n3320;
  /*# vdp:2587:17 */
  assign n3335 = n3065 ? n3071 : n3321;
  /*# vdp:2587:17 */
  assign n3336 = n3065 ? n3073 : n3322;
  /*# vdp:2587:17 */
  assign n3338 = n3065 ? n3059_cold : n3324;
  /*# vdp:2587:17 */
  assign n3339 = n3065 ? n3059_x : n3325;
  /*# vdp:2726:18 */
  assign n3355 = ~RST_N;
  /*# vdp:2732:28 */
  assign n3357 = hv_hcnt == hsync_start;
  /*# vdp:2734:31 */
  assign n3358 = hv_hcnt == hsync_end;
  /*# vdp:2734:17 */
  assign n3360 = n3358 ? 1'b1 : ff_hs;
  /*# vdp:2732:17 */
  assign n3362 = n3357 ? 1'b0 : n3360;
  /*# vdp:2738:28 */
  assign n3363 = hv_hcnt == vsync_hstart;
  /*# vdp:2739:36 */
  assign n3364 = hv_vcnt == vsync_start;
  /*# vdp:2739:25 */
  assign n3366 = n3364 ? 1'b0 : ff_vs;
  /*# vdp:2742:50 */
  assign n3368 = vsync_start + 9'b000000100;
  /*# vdp:2742:61 */
  assign n3370 = n3368 - 9'b000000001;
  /*# vdp:2742:36 */
  assign n3371 = hv_vcnt == n3370;
  /*# vdp:2742:25 */
  assign n3373 = n3371 ? 1'b1 : n3366;
  /*# vdp:2752:12 */
  always @*
    n3382_vs_start_delay = n5367; // (isignal)
  initial
    n3382_vs_start_delay = 11'b00000000000;
  /*# vdp:2753:12 */
  always @*
    n3382_vs_end_delay = n5368; // (isignal)
  initial
    n3382_vs_end_delay = 11'b00000000000;
  /*# vdp:2754:12 */
  always @*
    n3382_vs_delay_active = n5369; // (isignal)
  initial
    n3382_vs_delay_active = 1'b0;
  /*# vdp:2759:18 */
  assign n3388 = hv_hcnt == vsync_hstart;
  /*# vdp:2759:45 */
  assign n3389 = hv_vcnt == vsync_start;
  /*# vdp:2759:33 */
  assign n3390 = n3389 & n3388;
  /*# vdp:2759:66 */
  assign n3391 = lsm[0]; // extract
  /*# vdp:2759:59 */
  assign n3392 = n3391 & n3390;
  /*# vdp:2759:86 */
  assign n3393 = ~field;
  /*# vdp:2759:76 */
  assign n3394 = n3393 & n3392;
  /*# vdp:2759:7 */
  assign n3396 = n3394 ? 11'b11010101110 : n3382_vs_start_delay;
  /*# vdp:2759:7 */
  assign n3398 = n3394 ? 1'b1 : n3382_vs_delay_active;
  /*# vdp:2765:23 */
  assign n3399 = {21'b0, n3382_vs_end_delay};  // uext
  /*# vdp:2765:23 */
  assign n3401 = n3399 != 32'b00000000000000000000000000000000;
  /*# vdp:2766:38 */
  assign n3402 = {21'b0, n3382_vs_end_delay};  // uext
  /*# vdp:2766:38 */
  assign n3404 = n3402 - 32'b00000000000000000000000000000001;
  /*# vdp:2766:9 */
  assign n3405 = n3404[10:0];  // trunc
  /*# vdp:2765:7 */
  assign n3407 = n3401 ? n4868 : 1'b1;
  /*# vdp:2765:7 */
  assign n3408 = n3401 ? n3405 : n3382_vs_end_delay;
  /*# vdp:2773:7 */
  assign n3410 = n3382_vs_delay_active ? 11'b11010101110 : n3382_vs_end_delay;
  /*# vdp:2773:7 */
  assign n3412 = n3382_vs_delay_active ? 1'b0 : n3382_vs_delay_active;
  /*# vdp:2779:25 */
  assign n3413 = {21'b0, n3382_vs_start_delay};  // uext
  /*# vdp:2779:25 */
  assign n3415 = n3413 != 32'b00000000000000000000000000000000;
  /*# vdp:2780:42 */
  assign n3416 = {21'b0, n3382_vs_start_delay};  // uext
  /*# vdp:2780:42 */
  assign n3418 = n3416 - 32'b00000000000000000000000000000001;
  /*# vdp:2780:9 */
  assign n3419 = n3418[10:0];  // trunc
  /*# vdp:2779:7 */
  assign n3421 = n3415 ? n4868 : 1'b0;
  /*# vdp:2779:7 */
  assign n3422 = n3415 ? n3419 : n3382_vs_start_delay;
  /*# vdp:2757:5 */
  assign n3423 = ff_vs ? n3407 : n3421;
  /*# vdp:2757:5 */
  assign n3424 = ff_vs ? n3396 : n3422;
  /*# vdp:2757:5 */
  assign n3425 = ff_vs ? n3408 : n3410;
  /*# vdp:2757:5 */
  assign n3426 = ff_vs ? n3398 : n3412;
  /*# vdp:2793:17 */
  assign n3433 = lsm[1]; // extract
  /*# vdp:2793:28 */
  assign n3434 = lsm[0]; // extract
  /*# vdp:2793:21 */
  assign n3435 = n3433 & n3434;
  /*# vdp:2794:18 */
  assign n3436 = {v30, h40};
  /*# vdp:2796:64 */
  assign n3438 = v30_r ? 9'b011110000 : 9'b011100000;
  /*# vdp:2800:18 */
  always @*
    n3440_v30prev = n5371; // (isignal)
  initial
    n3440_v30prev = 1'bX;
  /*# vdp:2804:30 */
  assign n3445 = hv_pixdiv == 4'b0101;
  /*# vdp:2806:36 */
  assign n3446 = hv_hcnt == vsync_hstart;
  /*# vdp:2806:63 */
  assign n3447 = hv_vcnt == vsync_start;
  /*# vdp:2806:51 */
  assign n3448 = n3447 & n3446;
  /*# vdp:2807:49 */
  assign n3449 = lsm[1]; // extract
  /*# vdp:2807:60 */
  assign n3450 = lsm[0]; // extract
  /*# vdp:2807:53 */
  assign n3451 = n3449 & n3450;
  /*# vdp:2807:68 */
  assign n3452 = ~field_latch;
  /*# vdp:2807:64 */
  assign n3453 = n3451 & n3452;
  /*# vdp:2810:44 */
  assign n3455 = n3440_v30prev & v30;
  /*# vdp:2811:36 */
  assign n3456 = hv_hcnt == h_int_pos;
  /*# vdp:2811:60 */
  assign n3458 = hv_vcnt == 9'b000000000;
  /*# vdp:2811:48 */
  assign n3459 = n3458 & n3456;
  /*# vdp:2811:25 */
  assign n3462 = n3459 ? 1'b1 : n3455;
  /*# vdp:2817:38 */
  assign n3463 = ~BORDER_EN;
  /*# vdp:2818:46 */
  assign n3464 = hv_hcnt - hblank_end;
  /*# vdp:2818:59 */
  assign n3466 = n3464 - 9'b000001101;
  /*# vdp:2818:75 */
  assign n3467 = $unsigned(n3466) >= $unsigned(h_disp_width);
  /*# vdp:2818:33 */
  assign n3470 = n3467 ? 1'b1 : 1'b0;
  /*# vdp:2824:44 */
  assign n3471 = $unsigned(hv_vcnt) < $unsigned(v_disp_height_r);
  /*# vdp:2824:33 */
  assign n3474 = n3471 ? 1'b0 : 1'b1;
  /*# vdp:2817:25 */
  assign n3475 = n3463 ? n3470 : m_hbl;
  /*# vdp:2817:25 */
  assign n3476 = n3463 ? n3474 : vbl_area;
  /*# vdp:2804:17 */
  assign n3479 = n3445 ? 1'b1 : 1'b0;
  /*# vdp:2804:17 */
  assign n3481 = n3448 & n3445;
  /*# vdp:2804:17 */
  assign n3484 = n3459 & n3445;
  /*# vdp:2861:35 */
  assign n3495 = fifo_queue == 3'b000;
  /*# vdp:2861:56 */
  assign n3496 = ~fifo_partial;
  /*# vdp:2861:39 */
  assign n3497 = n3496 & n3495;
  /*# vdp:2861:19 */
  assign n3498 = n3497 ? 1'b1 : 1'b0;
  /*# vdp:2862:34 */
  assign n3501 = fifo_queue[2]; // extract
  /*# vdp:2862:60 */
  assign n3503 = fifo_queue == 3'b011;
  /*# vdp:2862:64 */
  assign n3504 = fifo_partial & n3503;
  /*# vdp:2862:45 */
  assign n3505 = n3501 | n3504;
  /*# vdp:2862:18 */
  assign n3506 = n3505 ? 1'b1 : 1'b0;
  /*# vdp:2870:18 */
  assign n3510 = ~RST_N;
  /*# vdp:2917:30 */
  assign n3512 = ~dt_rd_sel;
  /*# vdp:2917:17 */
  assign n3514 = n3512 ? 1'b1 : dt_rd_dtack_n;
  /*# vdp:2922:38 */
  assign n3515 = fifo_delay[7:6]; // extract
  /*# vdp:2922:42 */
  assign n3517 = n3515 != 2'b00;
  /*# vdp:2922:82 */
  assign n3518 = fifo_delay[7:6]; // extract
  /*# vdp:2922:86 */
  assign n3520 = n3518 - 2'b01;
  /*# vdp:176:8 */
  assign n3521 = fifo_delay[7:6]; // extract
  /*# vdp:2922:25 */
  assign n3522 = n3517 ? n3520 : n3521;
  /*# vdp:2923:38 */
  assign n3523 = fifo_delay[5:4]; // extract
  /*# vdp:2923:42 */
  assign n3525 = n3523 != 2'b00;
  /*# vdp:2923:82 */
  assign n3526 = fifo_delay[5:4]; // extract
  /*# vdp:2923:86 */
  assign n3528 = n3526 - 2'b01;
  /*# vdp:176:8 */
  assign n3529 = fifo_delay[5:4]; // extract
  /*# vdp:2923:25 */
  assign n3530 = n3525 ? n3528 : n3529;
  /*# vdp:2924:38 */
  assign n3531 = fifo_delay[3:2]; // extract
  /*# vdp:2924:42 */
  assign n3533 = n3531 != 2'b00;
  /*# vdp:2924:82 */
  assign n3534 = fifo_delay[3:2]; // extract
  /*# vdp:2924:86 */
  assign n3536 = n3534 - 2'b01;
  /*# vdp:176:8 */
  assign n3537 = fifo_delay[3:2]; // extract
  /*# vdp:2924:25 */
  assign n3538 = n3533 ? n3536 : n3537;
  /*# vdp:2925:38 */
  assign n3539 = fifo_delay[1:0]; // extract
  /*# vdp:2925:42 */
  assign n3541 = n3539 != 2'b00;
  /*# vdp:2925:82 */
  assign n3542 = fifo_delay[1:0]; // extract
  /*# vdp:2925:86 */
  assign n3544 = n3542 - 2'b01;
  /*# vdp:176:8 */
  assign n3545 = fifo_delay[1:0]; // extract
  /*# vdp:2925:25 */
  assign n3546 = n3541 ? n3544 : n3545;
  /*# vdp:2921:17 */
  assign n3547 = {n3522, n3530, n3538, n3546};
  /*# vdp:2921:17 */
  assign n3548 = slot_en ? n3547 : fifo_delay;
  /*# vdp:2929:17 */
  assign n3550 = n4860 ? 1'b0 : cram_we_a;
  /*# vdp:2936:24 */
  assign n3551 = ~SEL;
  /*# vdp:2938:33 */
  assign n3552 = ff_dtack_n & SEL;
  /*# vdp:2939:32 */
  assign n3553 = ~RNW;
  /*# vdp:2940:37 */
  assign n3554 = A[4:2]; // extract
  /*# vdp:2940:50 */
  assign n3556 = n3554 == 3'b000;
  /*# vdp:2944:54 */
  assign n3557 = ~fifo_full;
  /*# vdp:2944:68 */
  assign n3559 = dtc != 4'b0001;
  /*# vdp:2944:60 */
  assign n3560 = n3559 & n3557;
  /*# vdp:2944:83 */
  assign n3561 = ff_dtack_n & n3560;
  /*# vdp:2945:60 */
  assign n3564 = 2'b11 - fifo_wr_pos;
  /*# vdp:2946:60 */
  assign n3569 = 2'b11 - fifo_wr_pos;
  /*# vdp:2947:60 */
  assign n3574 = 2'b11 - fifo_wr_pos;
  /*# vdp:2947:97 */
  assign n3576 = code[3:0]; // extract
  /*# vdp:2948:61 */
  assign n3580 = 2'b11 - fifo_wr_pos;
  /*# vdp:2949:76 */
  assign n3585 = fifo_wr_pos + 2'b01;
  /*# vdp:2950:74 */
  assign n3587 = fifo_queue + 3'b001;
  /*# vdp:2951:62 */
  assign n3588 = {9'b0, addr_step};  // uext
  /*# vdp:2951:62 */
  assign n3589 = addr + n3588;
  /*# vdp:2944:41 */
  assign n3591 = n3561 ? 1'b0 : ff_dtack_n;
  /*# vdp:2938:17 */
  assign n3592 = n3804 ? n5388 : fifo_addr;
  /*# vdp:2938:17 */
  assign n3593 = n3805 ? n5405 : fifo_data;
  /*# vdp:2938:17 */
  assign n3594 = n3806 ? n5422 : fifo_code;
  /*# vdp:2938:17 */
  assign n3595 = n3807 ? n5439 : n3548;
  /*# vdp:2938:17 */
  assign n3596 = n3808 ? n3585 : fifo_wr_pos;
  /*# vdp:2938:17 */
  assign n3597 = n3809 ? n3587 : fifo_queue;
  /*# vdp:2944:41 */
  assign n3598 = n3561 ? n3589 : addr;
  /*# vdp:2955:40 */
  assign n3599 = A[4:2]; // extract
  /*# vdp:2955:53 */
  assign n3601 = n3599 == 3'b001;
  /*# vdp:2958:71 */
  assign n3602 = DI[6:4]; // extract
  /*# vdp:2959:59 */
  assign n3603 = DI[2:0]; // extract
  /*# vdp:2959:78 */
  assign n3604 = addr[13:0]; // extract
  /*# vdp:2959:72 */
  assign n3605 = {n3603, n3604};
  /*# vdp:2962:70 */
  assign n3606 = DI[7]; // extract
  /*# vdp:2963:62 */
  assign n3607 = DI[7]; // extract
  /*# vdp:2964:75 */
  assign n3608 = \reg [71]; // extract
  /*# vdp:2964:79 */
  assign n3609 = ~n3608;
  /*# vdp:2968:83 */
  assign n3610 = \reg [70]; // extract
  /*# vdp:2968:87 */
  assign n3611 = ~n3610;
  /*# vdp:2968:73 */
  assign n3613 = n3611 ? 1'b1 : dma_fill;
  /*# vdp:2968:73 */
  assign n3615 = n3611 ? dma_copy : 1'b1;
  /*# vdp:2955:33 */
  assign n3617 = n3684 ? 1'b0 : n4859;
  /*# vdp:2955:33 */
  assign n3619 = n3692 ? 1'b1 : dma_vbus;
  /*# vdp:2964:65 */
  assign n3620 = n3609 ? dma_fill : n3613;
  /*# vdp:2964:65 */
  assign n3621 = n3609 ? dma_copy : n3615;
  /*# vdp:2963:57 */
  assign n3622 = n3609 & n3607;
  /*# vdp:2963:57 */
  assign n3623 = n3609 & n3607;
  /*# vdp:2955:33 */
  assign n3624 = n3693 ? n3620 : dma_fill;
  /*# vdp:2955:33 */
  assign n3625 = n3694 ? n3621 : dma_copy;
  /*# vdp:2961:49 */
  assign n3626 = n3622 & dma;
  /*# vdp:167:8 */
  assign n3627 = code[5]; // extract
  /*# vdp:2961:49 */
  assign n3628 = dma ? n3606 : n3627;
  /*# vdp:2961:49 */
  assign n3629 = n3623 & dma;
  /*# vdp:2961:49 */
  assign n3630 = n3607 & dma;
  /*# vdp:2961:49 */
  assign n3631 = n3607 & dma;
  /*# vdp:2979:71 */
  assign n3632 = DI[15:14]; // extract
  /*# vdp:2980:54 */
  assign n3633 = DI[15:14]; // extract
  /*# vdp:2980:69 */
  assign n3635 = n3633 == 2'b10;
  /*# vdp:2982:75 */
  assign n3636 = DI[12:8]; // extract
  /*# vdp:2982:89 */
  assign n3638 = $unsigned(n3636) <= $unsigned(5'b01010);
  /*# vdp:2982:70 */
  assign n3639 = m5 | n3638;
  /*# vdp:2984:86 */
  assign n3640 = DI[12:8]; // extract
  /*# vdp:2984:70 */
  assign n3643 = 5'b11111 - n3640;
  /*# vdp:2984:108 */
  assign n3645 = DI[7:0]; // extract
  /*# vdp:2980:49 */
  assign n3647 = n3650 ? n5574 : \reg ;
  /*# vdp:2989:80 */
  assign n3648 = DI[13:0]; // extract
  /*# vdp:2980:49 */
  assign n3650 = n3639 & n3635;
  /*# vdp:2980:49 */
  assign n3652 = n3635 ? pending : 1'b1;
  /*# vdp:167:8 */
  assign n3653 = code[5:4]; // extract
  /*# vdp:2980:49 */
  assign n3654 = n3635 ? n3653 : 2'b00;
  /*# vdp:342:8 */
  assign n3655 = addr[13:0]; // extract
  /*# vdp:2980:49 */
  assign n3656 = n3635 ? n3655 : n3648;
  /*# vdp:2957:41 */
  assign n3657 = n3626 & pending;
  /*# vdp:2957:41 */
  assign n3658 = pending ? \reg  : n3647;
  /*# vdp:2957:41 */
  assign n3660 = pending ? 1'b0 : n3652;
  /*# vdp:2957:41 */
  assign n3661 = {n3628, n3602};
  /*# vdp:167:8 */
  assign n3662 = code[1:0]; // extract
  /*# vdp:2957:41 */
  assign n3663 = pending ? n3662 : n3632;
  /*# vdp:2957:41 */
  assign n3664 = n3661[1:0]; // extract
  /*# vdp:167:8 */
  assign n3665 = code[3:2]; // extract
  /*# vdp:2957:41 */
  assign n3666 = pending ? n3664 : n3665;
  /*# vdp:2957:41 */
  assign n3667 = n3661[3:2]; // extract
  /*# vdp:2957:41 */
  assign n3668 = pending ? n3667 : n3654;
  /*# vdp:2959:72 */
  assign n3669 = n3605[13:0]; // extract
  /*# vdp:2957:41 */
  assign n3670 = pending ? n3669 : n3656;
  /*# vdp:2959:72 */
  assign n3671 = n3605[16:14]; // extract
  /*# vdp:342:8 */
  assign n3672 = addr[16:14]; // extract
  /*# vdp:2957:41 */
  assign n3673 = pending ? n3671 : n3672;
  /*# vdp:2957:41 */
  assign n3674 = n3629 & pending;
  /*# vdp:2957:41 */
  assign n3675 = n3630 & pending;
  /*# vdp:2957:41 */
  assign n3676 = n3631 & pending;
  /*# vdp:2997:40 */
  assign n3677 = A[4:2]; // extract
  /*# vdp:2997:53 */
  assign n3679 = n3677 == 3'b111;
  /*# vdp:2997:33 */
  assign n3683 = n3679 ? DI : dbg;
  /*# vdp:2955:33 */
  assign n3684 = n3657 & n3601;
  /*# vdp:2955:33 */
  assign n3685 = n3601 ? n3658 : \reg ;
  /*# vdp:2955:33 */
  assign n3686 = n3601 ? n3660 : pending;
  /*# vdp:2955:33 */
  assign n3687 = {n3668, n3666, n3663};
  /*# vdp:2955:33 */
  assign n3688 = n3601 ? n3687 : code;
  /*# vdp:2955:33 */
  assign n3689 = n3601 ? dbg : n3683;
  /*# vdp:2955:33 */
  assign n3690 = {n3673, n3670};
  /*# vdp:2955:33 */
  assign n3691 = n3601 ? n3690 : addr;
  /*# vdp:2955:33 */
  assign n3692 = n3674 & n3601;
  /*# vdp:2955:33 */
  assign n3693 = n3675 & n3601;
  /*# vdp:2955:33 */
  assign n3694 = n3676 & n3601;
  /*# vdp:2940:33 */
  assign n3695 = n3556 ? n4859 : n3617;
  /*# vdp:2940:33 */
  assign n3697 = n3556 ? n3591 : 1'b0;
  /*# vdp:2940:33 */
  assign n3698 = n3556 ? \reg  : n3685;
  /*# vdp:2940:33 */
  assign n3700 = n3556 ? 1'b0 : n3686;
  /*# vdp:2940:33 */
  assign n3701 = n3556 ? code : n3688;
  /*# vdp:2940:33 */
  assign n3702 = n3561 & n3556;
  /*# vdp:2940:33 */
  assign n3703 = n3561 & n3556;
  /*# vdp:2940:33 */
  assign n3704 = n3561 & n3556;
  /*# vdp:2940:33 */
  assign n3705 = n3561 & n3556;
  /*# vdp:2940:33 */
  assign n3706 = n3561 & n3556;
  /*# vdp:2940:33 */
  assign n3707 = n3561 & n3556;
  /*# vdp:2940:33 */
  assign n3708 = n3556 ? dbg : n3689;
  /*# vdp:2940:33 */
  assign n3709 = n3556 ? n3598 : n3691;
  /*# vdp:2940:33 */
  assign n3710 = n3556 ? dma_vbus : n3619;
  /*# vdp:2940:33 */
  assign n3711 = n3556 ? dma_fill : n3624;
  /*# vdp:2940:33 */
  assign n3712 = n3556 ? dma_copy : n3625;
  /*# vdp:3008:37 */
  assign n3713 = A[4:2]; // extract
  /*# vdp:3008:50 */
  assign n3715 = n3713 == 3'b000;
  /*# vdp:3011:49 */
  assign n3717 = code == 6'b001000;
  /*# vdp:3012:49 */
  assign n3719 = code == 6'b000100;
  /*# vdp:3012:41 */
  assign n3720 = n3717 | n3719;
  /*# vdp:3013:49 */
  assign n3722 = code == 6'b000000;
  /*# vdp:3013:41 */
  assign n3723 = n3720 | n3722;
  /*# vdp:3014:49 */
  assign n3725 = code == 6'b001100;
  /*# vdp:3014:41 */
  assign n3726 = n3723 | n3725;
  /*# vdp:3018:75 */
  assign n3727 = code[3:0]; // extract
  /*# vdp:3016:49 */
  assign n3729 = dt_rd_dtack_n ? ff_dtack_n : 1'b0;
  /*# vdp:3016:49 */
  assign n3730 = dt_rd_dtack_n ? ff_do : dt_rd_data;
  /*# vdp:3008:33 */
  assign n3731 = n3773 ? n3727 : dt_rd_code;
  /*# vdp:3016:49 */
  assign n3734 = dt_rd_dtack_n ? 1'b1 : 1'b0;
  /*# vdp:3011:41 */
  assign n3736 = n3726 ? n3729 : 1'b0;
  /*# vdp:3011:41 */
  assign n3737 = n3726 ? n3730 : ff_do;
  /*# vdp:3011:41 */
  assign n3738 = dt_rd_dtack_n & n3726;
  /*# vdp:3008:33 */
  assign n3739 = n3774 ? n3734 : dt_rd_sel;
  /*# vdp:3027:40 */
  assign n3740 = A[4:2]; // extract
  /*# vdp:3027:53 */
  assign n3742 = n3740 == 3'b001;
  /*# vdp:3034:40 */
  assign n3743 = A[4:3]; // extract
  /*# vdp:3034:53 */
  assign n3745 = n3743 == 2'b01;
  /*# vdp:3038:40 */
  assign n3746 = A[4]; // extract
  /*# vdp:3038:33 */
  assign n3748 = n3746 ? 1'b0 : ff_dtack_n;
  /*# vdp:3038:33 */
  assign n3750 = n3746 ? 16'b1111111111111111 : ff_do;
  /*# vdp:3034:33 */
  assign n3752 = n3745 ? 1'b0 : n3748;
  /*# vdp:3034:33 */
  assign n3753 = n3745 ? hv : n3750;
  /*# vdp:3027:33 */
  assign n3755 = n3742 ? 1'b0 : n3752;
  /*# vdp:3027:33 */
  assign n3756 = n3742 ? status : n3753;
  /*# vdp:3027:33 */
  assign n3758 = n3742 ? 1'b0 : pending;
  /*# vdp:3027:33 */
  assign n3761 = n3742 ? 1'b1 : 1'b0;
  /*# vdp:3027:33 */
  assign n3764 = n3742 ? 1'b1 : 1'b0;
  /*# vdp:3008:33 */
  assign n3765 = n3715 ? n3736 : n3755;
  /*# vdp:3008:33 */
  assign n3766 = n3715 ? n3737 : n3756;
  /*# vdp:3008:33 */
  assign n3768 = n3715 ? 1'b0 : n3758;
  /*# vdp:3008:33 */
  assign n3770 = n3715 ? 1'b0 : n3761;
  /*# vdp:3008:33 */
  assign n3772 = n3715 ? 1'b0 : n3764;
  /*# vdp:3008:33 */
  assign n3773 = n3738 & n3715;
  /*# vdp:3008:33 */
  assign n3774 = n3726 & n3715;
  /*# vdp:2938:17 */
  assign n3775 = n3798 ? n3695 : n4859;
  /*# vdp:2939:25 */
  assign n3776 = n3553 ? n3697 : n3765;
  /*# vdp:2939:25 */
  assign n3777 = n3553 ? ff_do : n3766;
  /*# vdp:2938:17 */
  assign n3778 = n3801 ? n3698 : \reg ;
  /*# vdp:2939:25 */
  assign n3779 = n3553 ? n3700 : n3768;
  /*# vdp:2938:17 */
  assign n3780 = n3803 ? n3701 : code;
  /*# vdp:2939:25 */
  assign n3781 = n3702 & n3553;
  /*# vdp:2939:25 */
  assign n3782 = n3703 & n3553;
  /*# vdp:2939:25 */
  assign n3783 = n3704 & n3553;
  /*# vdp:2939:25 */
  assign n3784 = n3705 & n3553;
  /*# vdp:2939:25 */
  assign n3785 = n3706 & n3553;
  /*# vdp:2939:25 */
  assign n3786 = n3707 & n3553;
  /*# vdp:2939:25 */
  assign n3788 = n3553 ? 1'b0 : n3770;
  /*# vdp:2939:25 */
  assign n3790 = n3553 ? 1'b0 : n3772;
  /*# vdp:2938:17 */
  assign n3791 = n3814 ? n3708 : dbg;
  /*# vdp:2939:25 */
  assign n3792 = n3553 ? dt_rd_code : n3731;
  /*# vdp:2939:25 */
  assign n3793 = n3553 ? dt_rd_sel : n3739;
  /*# vdp:2938:17 */
  assign n3794 = n3817 ? n3709 : addr;
  /*# vdp:2938:17 */
  assign n3795 = n3818 ? n3710 : dma_vbus;
  /*# vdp:2938:17 */
  assign n3796 = n3819 ? n3711 : dma_fill;
  /*# vdp:2938:17 */
  assign n3797 = n3820 ? n3712 : dma_copy;
  /*# vdp:2938:17 */
  assign n3798 = n3553 & n3552;
  /*# vdp:2938:17 */
  assign n3799 = n3552 ? n3776 : ff_dtack_n;
  /*# vdp:2938:17 */
  assign n3800 = n3552 ? n3777 : ff_do;
  /*# vdp:2938:17 */
  assign n3801 = n3553 & n3552;
  /*# vdp:2938:17 */
  assign n3802 = n3552 ? n3779 : pending;
  /*# vdp:2938:17 */
  assign n3803 = n3553 & n3552;
  /*# vdp:2938:17 */
  assign n3804 = n3781 & n3552;
  /*# vdp:2938:17 */
  assign n3805 = n3782 & n3552;
  /*# vdp:2938:17 */
  assign n3806 = n3783 & n3552;
  /*# vdp:2938:17 */
  assign n3807 = n3784 & n3552;
  /*# vdp:2938:17 */
  assign n3808 = n3785 & n3552;
  /*# vdp:2938:17 */
  assign n3809 = n3786 & n3552;
  /*# vdp:2938:17 */
  assign n3811 = n3552 ? n3788 : 1'b0;
  /*# vdp:2938:17 */
  assign n3813 = n3552 ? n3790 : 1'b0;
  /*# vdp:2938:17 */
  assign n3814 = n3553 & n3552;
  /*# vdp:2938:17 */
  assign n3815 = n3552 ? n3792 : dt_rd_code;
  /*# vdp:2938:17 */
  assign n3816 = n3552 ? n3793 : dt_rd_sel;
  /*# vdp:2938:17 */
  assign n3817 = n3553 & n3552;
  /*# vdp:2938:17 */
  assign n3818 = n3553 & n3552;
  /*# vdp:2938:17 */
  assign n3819 = n3553 & n3552;
  /*# vdp:2938:17 */
  assign n3820 = n3553 & n3552;
  /*# vdp:2936:17 */
  assign n3821 = n3551 ? n4859 : n3775;
  /*# vdp:2936:17 */
  assign n3823 = n3551 ? 1'b1 : n3799;
  /*# vdp:2936:17 */
  assign n3824 = n3551 ? ff_do : n3800;
  /*# vdp:2936:17 */
  assign n3825 = n3551 ? \reg  : n3778;
  /*# vdp:2936:17 */
  assign n3826 = n3551 ? pending : n3802;
  /*# vdp:2936:17 */
  assign n3827 = n3551 ? code : n3780;
  /*# vdp:2936:17 */
  assign n3828 = n3551 ? fifo_addr : n3592;
  /*# vdp:2936:17 */
  assign n3829 = n3551 ? fifo_data : n3593;
  /*# vdp:2936:17 */
  assign n3830 = n3551 ? fifo_code : n3594;
  /*# vdp:2936:17 */
  assign n3831 = n3551 ? n3548 : n3595;
  /*# vdp:2936:17 */
  assign n3832 = n3551 ? fifo_wr_pos : n3596;
  /*# vdp:2936:17 */
  assign n3833 = n3551 ? fifo_queue : n3597;
  /*# vdp:2936:17 */
  assign n3835 = n3551 ? 1'b0 : n3811;
  /*# vdp:2936:17 */
  assign n3838 = n3551 ? 1'b0 : n3813;
  /*# vdp:2936:17 */
  assign n3840 = n3551 ? dbg : n3791;
  /*# vdp:2936:17 */
  assign n3841 = n3551 ? dt_rd_code : n3815;
  /*# vdp:2936:17 */
  assign n3842 = n3551 ? dt_rd_sel : n3816;
  /*# vdp:2936:17 */
  assign n3843 = n3551 ? addr : n3794;
  /*# vdp:2936:17 */
  assign n3844 = n3551 ? dma_vbus : n3795;
  /*# vdp:2936:17 */
  assign n3845 = n3551 ? dma_fill : n3796;
  /*# vdp:2936:17 */
  assign n3846 = n3551 ? dma_copy : n3797;
  /*# vdp:3047:45 */
  assign n3847 = dma_vbus & refresh_en;
  /*# vdp:3047:72 */
  assign n3848 = code[3:0]; // extract
  /*# vdp:3047:85 */
  assign n3850 = n3848 != 4'b0001;
  /*# vdp:3047:64 */
  assign n3851 = n3850 & n3847;
  /*# vdp:3047:25 */
  assign n3854 = n3851 ? 1'b1 : 1'b0;
  /*# vdp:3057:33 */
  assign n3857 = fifo_en ? 1'b0 : fifo_partial;
  /*# vdp:3061:47 */
  assign n3858 = ~VRAM_SPEED;
  /*# vdp:3061:88 */
  assign n3859 = ~fifo_partial;
  /*# vdp:3061:71 */
  assign n3860 = n3859 & fifo_en;
  /*# vdp:3061:111 */
  assign n3861 = ~refresh_flag;
  /*# vdp:3061:94 */
  assign n3862 = n3861 & n3860;
  /*# vdp:3061:53 */
  assign n3863 = n3858 | n3862;
  /*# vdp:3062:55 */
  assign n3864 = ~fifo_empty;
  /*# vdp:3062:77 */
  assign n3867 = 2'b11 - fifo_rd_pos;
  /*# vdp:3062:107 */
  assign n3871 = n5575 == 2'b00;
  /*# vdp:3062:61 */
  assign n3872 = n3871 & n3864;
  /*# vdp:3064:63 */
  assign n3873 = dt_rd_dtack_n & dt_rd_sel;
  /*# vdp:3066:49 */
  assign n3875 = dt_rd_code == 4'b1000;
  /*# vdp:3068:49 */
  assign n3877 = dt_rd_code == 4'b0100;
  /*# vdp:3065:49 */
  assign n3878 = {n3877, n3875};
  /*# vdp:3065:49 */
  always @*
    case (n3878)
      2'b10: n3882 = 4'b1100;
      2'b01: n3882 = 4'b1001;
      default: n3882 = 4'b0111;
    endcase
  /*# vdp:3064:41 */
  assign n3883 = n3873 ? n3882 : dtc;
  /*# vdp:3062:41 */
  assign n3885 = n3872 ? 4'b0001 : n3883;
  /*# vdp:3061:33 */
  assign n3886 = n3863 ? n3885 : dtc;
  /*# vdp:3056:25 */
  assign n3888 = dtc == 4'b0000;
  /*# vdp:3077:58 */
  assign n3891 = 2'b11 - fifo_rd_pos;
  /*# vdp:3078:58 */
  assign n3896 = 2'b11 - fifo_rd_pos;
  /*# vdp:3079:60 */
  assign n3900 = fifo_rd_pos + 2'b01;
  /*# vdp:3080:58 */
  assign n3902 = fifo_queue - 3'b001;
  /*# vdp:3081:49 */
  assign n3905 = 2'b11 - fifo_rd_pos;
  /*# vdp:3082:33 */
  assign n3909 = n5578 == 4'b0011;
  /*# vdp:3084:33 */
  assign n3911 = n5578 == 4'b0101;
  /*# vdp:3087:49 */
  assign n3912 = ~m128;
  /*# vdp:3087:41 */
  assign n3914 = n3912 ? 1'b1 : fifo_partial;
  /*# vdp:3086:33 */
  assign n3916 = n5578 == 4'b0001;
  /*# vdp:3081:33 */
  assign n3917 = {n3916, n3911, n3909};
  /*# vdp:3081:33 */
  always @*
    case (n3917)
      3'b100: n3918 = n3914;
      3'b010: n3918 = fifo_partial;
      3'b001: n3918 = fifo_partial;
      default: n3918 = fifo_partial;
    endcase
  /*# vdp:3081:33 */
  always @*
    case (n3917)
      3'b100: n3923 = 4'b0010;
      3'b010: n3923 = 4'b0101;
      3'b001: n3923 = 4'b0100;
      default: n3923 = 4'b0110;
    endcase
  /*# vdp:3076:25 */
  assign n3925 = dtc == 4'b0001;
  /*# vdp:3109:48 */
  assign n3926 = ~dt_vram_sel;
  /*# vdp:3111:59 */
  assign n3927 = dt_wr_addr[16:1]; // extract
  /*# vdp:3114:46 */
  assign n3928 = dt_wr_addr[0]; // extract
  /*# vdp:3114:50 */
  assign n3929 = ~n3928;
  /*# vdp:3114:56 */
  assign n3930 = n3929 | m128;
  /*# vdp:3117:65 */
  assign n3931 = dt_wr_data[7:0]; // extract
  /*# vdp:3117:90 */
  assign n3932 = dt_wr_data[15:8]; // extract
  /*# vdp:3117:78 */
  assign n3933 = {n3931, n3932};
  /*# vdp:3114:33 */
  assign n3934 = n3930 ? dt_wr_data : n3933;
  /*# vdp:3096:25 */
  assign n3936 = dtc == 4'b0010;
  /*# vdp:3123:48 */
  assign n3937 = ~early_ack_dt;
  /*# vdp:3123:33 */
  assign n3939 = n3937 ? 4'b0110 : dtc;
  /*# vdp:3122:25 */
  assign n3941 = dtc == 4'b0011;
  /*# vdp:3137:58 */
  assign n3942 = dt_wr_addr[6:1]; // extract
  /*# vdp:3138:55 */
  assign n3943 = dt_wr_data[11:9]; // extract
  /*# vdp:3138:81 */
  assign n3944 = dt_wr_data[7:5]; // extract
  /*# vdp:3138:69 */
  assign n3945 = {n3943, n3944};
  /*# vdp:3138:106 */
  assign n3946 = dt_wr_data[3:1]; // extract
  /*# vdp:3138:94 */
  assign n3947 = {n3945, n3946};
  /*# vdp:3127:25 */
  assign n3949 = dtc == 4'b0100;
  /*# vdp:3150:46 */
  assign n3950 = dt_wr_addr[6:1]; // extract
  /*# vdp:3150:59 */
  assign n3952 = $unsigned(n3950) < $unsigned(6'b101000);
  /*# vdp:3151:54 */
  assign n3953 = dt_wr_addr[1]; // extract
  /*# vdp:3151:58 */
  assign n3954 = ~n3953;
  /*# vdp:3153:76 */
  assign n3955 = dt_wr_addr[6:2]; // extract
  /*# vdp:3154:73 */
  assign n3956 = dt_wr_data[10:0]; // extract
  /*# vdp:3157:76 */
  assign n3957 = dt_wr_addr[6:2]; // extract
  /*# vdp:3158:73 */
  assign n3958 = dt_wr_data[10:0]; // extract
  /*# vdp:3150:33 */
  assign n3959 = n3967 ? n3955 : vsram0_addr_a;
  /*# vdp:3150:33 */
  assign n3960 = n3968 ? n3956 : vsram0_d_a;
  /*# vdp:3150:33 */
  assign n3962 = n3969 ? 1'b1 : vsram0_we_a;
  /*# vdp:3151:41 */
  assign n3963 = n3954 ? vsram1_addr_a : n3957;
  /*# vdp:3151:41 */
  assign n3964 = n3954 ? vsram1_d_a : n3958;
  /*# vdp:3151:41 */
  assign n3966 = n3954 ? vsram1_we_a : 1'b1;
  /*# vdp:3150:33 */
  assign n3967 = n3954 & n3952;
  /*# vdp:3150:33 */
  assign n3968 = n3954 & n3952;
  /*# vdp:3150:33 */
  assign n3969 = n3954 & n3952;
  /*# vdp:3150:33 */
  assign n3970 = n3952 ? n3963 : vsram1_addr_a;
  /*# vdp:3150:33 */
  assign n3971 = n3952 ? n3964 : vsram1_d_a;
  /*# vdp:3150:33 */
  assign n3972 = n3952 ? n3966 : vsram1_we_a;
  /*# vdp:3141:25 */
  assign n3974 = dtc == 4'b0101;
  /*# vdp:3166:33 */
  assign n3976 = dma_fill ? 1'b1 : dmaf_set_req;
  /*# vdp:3163:25 */
  assign n3978 = dtc == 4'b0110;
  /*# vdp:3172:48 */
  assign n3979 = ~dt_vram_sel;
  /*# vdp:3173:57 */
  assign n3980 = addr[15:1]; // extract
  /*# vdp:3173:52 */
  assign n3982 = {1'b0, n3980};
  /*# vdp:3171:25 */
  assign n3984 = dtc == 4'b0111;
  /*# vdp:3180:48 */
  assign n3985 = ~early_ack_dt;
  /*# vdp:3181:55 */
  assign n3987 = dt_rd_code == 4'b1100;
  /*# vdp:3183:56 */
  assign n3988 = addr[0]; // extract
  /*# vdp:3183:60 */
  assign n3989 = ~n3988;
  /*# vdp:3184:82 */
  assign n3992 = 2'b11 - fifo_rd_pos;
  /*# vdp:3184:137 */
  assign n3995 = dt_vram_do[7:0]; // extract
  /*# vdp:3184:125 */
  assign n3996 = {n5583, n3995};
  /*# vdp:3186:82 */
  assign n3999 = 2'b11 - fifo_rd_pos;
  /*# vdp:3186:137 */
  assign n4002 = dt_vram_do[15:8]; // extract
  /*# vdp:3186:125 */
  assign n4003 = {n5588, n4002};
  /*# vdp:3183:49 */
  assign n4004 = n3989 ? n3996 : n4003;
  /*# vdp:3181:41 */
  assign n4005 = n3987 ? n4004 : dt_vram_do;
  /*# vdp:3192:54 */
  assign n4006 = {9'b0, addr_step};  // uext
  /*# vdp:3192:54 */
  assign n4007 = addr + n4006;
  /*# vdp:3180:33 */
  assign n4009 = n3985 ? 4'b0000 : dtc;
  /*# vdp:3180:33 */
  assign n4010 = n3985 ? n4005 : dt_rd_data;
  /*# vdp:3180:33 */
  assign n4012 = n3985 ? 1'b0 : n3514;
  /*# vdp:3180:33 */
  assign n4013 = n3985 ? n4007 : n3843;
  /*# vdp:3179:25 */
  assign n4015 = dtc == 4'b1000;
  /*# vdp:3197:52 */
  assign n4016 = addr[6:1]; // extract
  /*# vdp:3196:25 */
  assign n4018 = dtc == 4'b1001;
  /*# vdp:3200:25 */
  assign n4020 = dtc == 4'b1010;
  /*# vdp:3205:68 */
  assign n4021 = cram_q_a[8:6]; // extract
  /*# vdp:3206:67 */
  assign n4022 = cram_q_a[5:3]; // extract
  /*# vdp:3207:67 */
  assign n4023 = cram_q_a[2:0]; // extract
  /*# vdp:3209:72 */
  assign n4026 = 2'b11 - fifo_rd_pos;
  /*# vdp:3210:61 */
  assign n4031 = 2'b11 - fifo_rd_pos;
  /*# vdp:3211:61 */
  assign n4036 = 2'b11 - fifo_rd_pos;
  /*# vdp:3212:61 */
  assign n4041 = 2'b11 - fifo_rd_pos;
  /*# vdp:3214:46 */
  assign n4044 = {9'b0, addr_step};  // uext
  /*# vdp:3214:46 */
  assign n4045 = addr + n4044;
  /*# vdp:3204:25 */
  assign n4047 = dtc == 4'b1011;
  /*# vdp:3218:54 */
  assign n4048 = addr[6:2]; // extract
  /*# vdp:3219:54 */
  assign n4049 = addr[6:2]; // extract
  /*# vdp:3217:25 */
  assign n4051 = dtc == 4'b1100;
  /*# vdp:3222:25 */
  assign n4053 = dtc == 4'b1101;
  /*# vdp:3226:40 */
  assign n4054 = addr[6:1]; // extract
  /*# vdp:3226:53 */
  assign n4056 = $unsigned(n4054) < $unsigned(6'b101000);
  /*# vdp:3227:48 */
  assign n4057 = addr[1]; // extract
  /*# vdp:3227:52 */
  assign n4058 = ~n4057;
  /*# vdp:3228:74 */
  assign n4061 = 2'b11 - fifo_rd_pos;
  /*# vdp:3228:118 */
  assign n4064 = {n5610, vsram0_q_a};
  /*# vdp:3230:74 */
  assign n4067 = 2'b11 - fifo_rd_pos;
  /*# vdp:3230:118 */
  assign n4070 = {n5615, vsram1_q_a};
  /*# vdp:3227:41 */
  assign n4071 = n4058 ? n4064 : n4070;
  /*# vdp:3232:43 */
  assign n4072 = addr[1]; // extract
  /*# vdp:3232:47 */
  assign n4073 = ~n4072;
  /*# vdp:3233:66 */
  assign n4076 = 2'b11 - fifo_rd_pos;
  /*# vdp:3233:110 */
  assign n4079 = {n5620, bga_vsram0_latch};
  /*# vdp:3235:66 */
  assign n4082 = 2'b11 - fifo_rd_pos;
  /*# vdp:3235:110 */
  assign n4085 = {n5625, bgb_vsram1_latch};
  /*# vdp:3232:33 */
  assign n4086 = n4073 ? n4079 : n4085;
  /*# vdp:3226:33 */
  assign n4087 = n4056 ? n4071 : n4086;
  /*# vdp:3238:46 */
  assign n4088 = {9'b0, addr_step};  // uext
  /*# vdp:3238:46 */
  assign n4089 = addr + n4088;
  /*# vdp:3225:25 */
  assign n4091 = dtc == 4'b1110;
  /*# vdp:3055:17 */
  assign n4092 = {n4091, n4053, n4051, n4047, n4020, n4018, n4015, n3984, n3978, n3974, n3949, n3941, n3936, n3925, n3888};
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4093 = cram_addr_a;
      15'b010000000000000: n4093 = cram_addr_a;
      15'b001000000000000: n4093 = cram_addr_a;
      15'b000100000000000: n4093 = cram_addr_a;
      15'b000010000000000: n4093 = cram_addr_a;
      15'b000001000000000: n4093 = n4016;
      15'b000000100000000: n4093 = cram_addr_a;
      15'b000000010000000: n4093 = cram_addr_a;
      15'b000000001000000: n4093 = cram_addr_a;
      15'b000000000100000: n4093 = cram_addr_a;
      15'b000000000010000: n4093 = n3942;
      15'b000000000001000: n4093 = cram_addr_a;
      15'b000000000000100: n4093 = cram_addr_a;
      15'b000000000000010: n4093 = cram_addr_a;
      15'b000000000000001: n4093 = cram_addr_a;
      default: n4093 = cram_addr_a;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4094 = cram_d_a;
      15'b010000000000000: n4094 = cram_d_a;
      15'b001000000000000: n4094 = cram_d_a;
      15'b000100000000000: n4094 = cram_d_a;
      15'b000010000000000: n4094 = cram_d_a;
      15'b000001000000000: n4094 = cram_d_a;
      15'b000000100000000: n4094 = cram_d_a;
      15'b000000010000000: n4094 = cram_d_a;
      15'b000000001000000: n4094 = cram_d_a;
      15'b000000000100000: n4094 = cram_d_a;
      15'b000000000010000: n4094 = n3947;
      15'b000000000001000: n4094 = cram_d_a;
      15'b000000000000100: n4094 = cram_d_a;
      15'b000000000000010: n4094 = cram_d_a;
      15'b000000000000001: n4094 = cram_d_a;
      default: n4094 = cram_d_a;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4096 = n3550;
      15'b010000000000000: n4096 = n3550;
      15'b001000000000000: n4096 = n3550;
      15'b000100000000000: n4096 = n3550;
      15'b000010000000000: n4096 = n3550;
      15'b000001000000000: n4096 = n3550;
      15'b000000100000000: n4096 = n3550;
      15'b000000010000000: n4096 = n3550;
      15'b000000001000000: n4096 = n3550;
      15'b000000000100000: n4096 = n3550;
      15'b000000000010000: n4096 = 1'b1;
      15'b000000000001000: n4096 = n3550;
      15'b000000000000100: n4096 = n3550;
      15'b000000000000010: n4096 = n3550;
      15'b000000000000001: n4096 = n3550;
      default: n4096 = n3550;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4097 = vsram0_addr_a;
      15'b010000000000000: n4097 = vsram0_addr_a;
      15'b001000000000000: n4097 = n4048;
      15'b000100000000000: n4097 = vsram0_addr_a;
      15'b000010000000000: n4097 = vsram0_addr_a;
      15'b000001000000000: n4097 = vsram0_addr_a;
      15'b000000100000000: n4097 = vsram0_addr_a;
      15'b000000010000000: n4097 = vsram0_addr_a;
      15'b000000001000000: n4097 = vsram0_addr_a;
      15'b000000000100000: n4097 = n3959;
      15'b000000000010000: n4097 = vsram0_addr_a;
      15'b000000000001000: n4097 = vsram0_addr_a;
      15'b000000000000100: n4097 = vsram0_addr_a;
      15'b000000000000010: n4097 = vsram0_addr_a;
      15'b000000000000001: n4097 = vsram0_addr_a;
      default: n4097 = vsram0_addr_a;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4098 = vsram0_d_a;
      15'b010000000000000: n4098 = vsram0_d_a;
      15'b001000000000000: n4098 = vsram0_d_a;
      15'b000100000000000: n4098 = vsram0_d_a;
      15'b000010000000000: n4098 = vsram0_d_a;
      15'b000001000000000: n4098 = vsram0_d_a;
      15'b000000100000000: n4098 = vsram0_d_a;
      15'b000000010000000: n4098 = vsram0_d_a;
      15'b000000001000000: n4098 = vsram0_d_a;
      15'b000000000100000: n4098 = n3960;
      15'b000000000010000: n4098 = vsram0_d_a;
      15'b000000000001000: n4098 = vsram0_d_a;
      15'b000000000000100: n4098 = vsram0_d_a;
      15'b000000000000010: n4098 = vsram0_d_a;
      15'b000000000000001: n4098 = vsram0_d_a;
      default: n4098 = vsram0_d_a;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4100 = vsram0_we_a;
      15'b010000000000000: n4100 = vsram0_we_a;
      15'b001000000000000: n4100 = vsram0_we_a;
      15'b000100000000000: n4100 = vsram0_we_a;
      15'b000010000000000: n4100 = vsram0_we_a;
      15'b000001000000000: n4100 = vsram0_we_a;
      15'b000000100000000: n4100 = vsram0_we_a;
      15'b000000010000000: n4100 = vsram0_we_a;
      15'b000000001000000: n4100 = 1'b0;
      15'b000000000100000: n4100 = n3962;
      15'b000000000010000: n4100 = vsram0_we_a;
      15'b000000000001000: n4100 = vsram0_we_a;
      15'b000000000000100: n4100 = vsram0_we_a;
      15'b000000000000010: n4100 = vsram0_we_a;
      15'b000000000000001: n4100 = vsram0_we_a;
      default: n4100 = vsram0_we_a;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4101 = vsram1_addr_a;
      15'b010000000000000: n4101 = vsram1_addr_a;
      15'b001000000000000: n4101 = n4049;
      15'b000100000000000: n4101 = vsram1_addr_a;
      15'b000010000000000: n4101 = vsram1_addr_a;
      15'b000001000000000: n4101 = vsram1_addr_a;
      15'b000000100000000: n4101 = vsram1_addr_a;
      15'b000000010000000: n4101 = vsram1_addr_a;
      15'b000000001000000: n4101 = vsram1_addr_a;
      15'b000000000100000: n4101 = n3970;
      15'b000000000010000: n4101 = vsram1_addr_a;
      15'b000000000001000: n4101 = vsram1_addr_a;
      15'b000000000000100: n4101 = vsram1_addr_a;
      15'b000000000000010: n4101 = vsram1_addr_a;
      15'b000000000000001: n4101 = vsram1_addr_a;
      default: n4101 = vsram1_addr_a;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4102 = vsram1_d_a;
      15'b010000000000000: n4102 = vsram1_d_a;
      15'b001000000000000: n4102 = vsram1_d_a;
      15'b000100000000000: n4102 = vsram1_d_a;
      15'b000010000000000: n4102 = vsram1_d_a;
      15'b000001000000000: n4102 = vsram1_d_a;
      15'b000000100000000: n4102 = vsram1_d_a;
      15'b000000010000000: n4102 = vsram1_d_a;
      15'b000000001000000: n4102 = vsram1_d_a;
      15'b000000000100000: n4102 = n3971;
      15'b000000000010000: n4102 = vsram1_d_a;
      15'b000000000001000: n4102 = vsram1_d_a;
      15'b000000000000100: n4102 = vsram1_d_a;
      15'b000000000000010: n4102 = vsram1_d_a;
      15'b000000000000001: n4102 = vsram1_d_a;
      default: n4102 = vsram1_d_a;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4104 = vsram1_we_a;
      15'b010000000000000: n4104 = vsram1_we_a;
      15'b001000000000000: n4104 = vsram1_we_a;
      15'b000100000000000: n4104 = vsram1_we_a;
      15'b000010000000000: n4104 = vsram1_we_a;
      15'b000001000000000: n4104 = vsram1_we_a;
      15'b000000100000000: n4104 = vsram1_we_a;
      15'b000000010000000: n4104 = vsram1_we_a;
      15'b000000001000000: n4104 = 1'b0;
      15'b000000000100000: n4104 = n3972;
      15'b000000000010000: n4104 = vsram1_we_a;
      15'b000000000001000: n4104 = vsram1_we_a;
      15'b000000000000100: n4104 = vsram1_we_a;
      15'b000000000000010: n4104 = vsram1_we_a;
      15'b000000000000001: n4104 = vsram1_we_a;
      default: n4104 = vsram1_we_a;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4105 = fifo_rd_pos;
      15'b010000000000000: n4105 = fifo_rd_pos;
      15'b001000000000000: n4105 = fifo_rd_pos;
      15'b000100000000000: n4105 = fifo_rd_pos;
      15'b000010000000000: n4105 = fifo_rd_pos;
      15'b000001000000000: n4105 = fifo_rd_pos;
      15'b000000100000000: n4105 = fifo_rd_pos;
      15'b000000010000000: n4105 = fifo_rd_pos;
      15'b000000001000000: n4105 = fifo_rd_pos;
      15'b000000000100000: n4105 = fifo_rd_pos;
      15'b000000000010000: n4105 = fifo_rd_pos;
      15'b000000000001000: n4105 = fifo_rd_pos;
      15'b000000000000100: n4105 = fifo_rd_pos;
      15'b000000000000010: n4105 = n3900;
      15'b000000000000001: n4105 = fifo_rd_pos;
      default: n4105 = fifo_rd_pos;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4106 = n3833;
      15'b010000000000000: n4106 = n3833;
      15'b001000000000000: n4106 = n3833;
      15'b000100000000000: n4106 = n3833;
      15'b000010000000000: n4106 = n3833;
      15'b000001000000000: n4106 = n3833;
      15'b000000100000000: n4106 = n3833;
      15'b000000010000000: n4106 = n3833;
      15'b000000001000000: n4106 = n3833;
      15'b000000000100000: n4106 = n3833;
      15'b000000000010000: n4106 = n3833;
      15'b000000000001000: n4106 = n3833;
      15'b000000000000100: n4106 = n3833;
      15'b000000000000010: n4106 = n3902;
      15'b000000000000001: n4106 = n3833;
      default: n4106 = n3833;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4107 = fifo_partial;
      15'b010000000000000: n4107 = fifo_partial;
      15'b001000000000000: n4107 = fifo_partial;
      15'b000100000000000: n4107 = fifo_partial;
      15'b000010000000000: n4107 = fifo_partial;
      15'b000001000000000: n4107 = fifo_partial;
      15'b000000100000000: n4107 = fifo_partial;
      15'b000000010000000: n4107 = fifo_partial;
      15'b000000001000000: n4107 = fifo_partial;
      15'b000000000100000: n4107 = fifo_partial;
      15'b000000000010000: n4107 = fifo_partial;
      15'b000000000001000: n4107 = fifo_partial;
      15'b000000000000100: n4107 = fifo_partial;
      15'b000000000000010: n4107 = n3918;
      15'b000000000000001: n4107 = n3857;
      default: n4107 = fifo_partial;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4119 = 4'b0000;
      15'b010000000000000: n4119 = 4'b1110;
      15'b001000000000000: n4119 = 4'b1101;
      15'b000100000000000: n4119 = 4'b0000;
      15'b000010000000000: n4119 = 4'b1011;
      15'b000001000000000: n4119 = 4'b1010;
      15'b000000100000000: n4119 = n4009;
      15'b000000010000000: n4119 = 4'b1000;
      15'b000000001000000: n4119 = 4'b0000;
      15'b000000000100000: n4119 = 4'b0110;
      15'b000000000010000: n4119 = 4'b0110;
      15'b000000000001000: n4119 = n3939;
      15'b000000000000100: n4119 = 4'b0011;
      15'b000000000000010: n4119 = n3923;
      15'b000000000000001: n4119 = n3886;
      default: n4119 = dtc;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4120 = dt_vram_sel;
      15'b010000000000000: n4120 = dt_vram_sel;
      15'b001000000000000: n4120 = dt_vram_sel;
      15'b000100000000000: n4120 = dt_vram_sel;
      15'b000010000000000: n4120 = dt_vram_sel;
      15'b000001000000000: n4120 = dt_vram_sel;
      15'b000000100000000: n4120 = dt_vram_sel;
      15'b000000010000000: n4120 = n3979;
      15'b000000001000000: n4120 = dt_vram_sel;
      15'b000000000100000: n4120 = dt_vram_sel;
      15'b000000000010000: n4120 = dt_vram_sel;
      15'b000000000001000: n4120 = dt_vram_sel;
      15'b000000000000100: n4120 = n3926;
      15'b000000000000010: n4120 = dt_vram_sel;
      15'b000000000000001: n4120 = dt_vram_sel;
      default: n4120 = dt_vram_sel;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4121 = dt_vram_addr;
      15'b010000000000000: n4121 = dt_vram_addr;
      15'b001000000000000: n4121 = dt_vram_addr;
      15'b000100000000000: n4121 = dt_vram_addr;
      15'b000010000000000: n4121 = dt_vram_addr;
      15'b000001000000000: n4121 = dt_vram_addr;
      15'b000000100000000: n4121 = dt_vram_addr;
      15'b000000010000000: n4121 = n3982;
      15'b000000001000000: n4121 = dt_vram_addr;
      15'b000000000100000: n4121 = dt_vram_addr;
      15'b000000000010000: n4121 = dt_vram_addr;
      15'b000000000001000: n4121 = dt_vram_addr;
      15'b000000000000100: n4121 = n3927;
      15'b000000000000010: n4121 = dt_vram_addr;
      15'b000000000000001: n4121 = dt_vram_addr;
      default: n4121 = dt_vram_addr;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4122 = dt_vram_di;
      15'b010000000000000: n4122 = dt_vram_di;
      15'b001000000000000: n4122 = dt_vram_di;
      15'b000100000000000: n4122 = dt_vram_di;
      15'b000010000000000: n4122 = dt_vram_di;
      15'b000001000000000: n4122 = dt_vram_di;
      15'b000000100000000: n4122 = dt_vram_di;
      15'b000000010000000: n4122 = dt_vram_di;
      15'b000000001000000: n4122 = dt_vram_di;
      15'b000000000100000: n4122 = dt_vram_di;
      15'b000000000010000: n4122 = dt_vram_di;
      15'b000000000001000: n4122 = dt_vram_di;
      15'b000000000000100: n4122 = n3934;
      15'b000000000000010: n4122 = dt_vram_di;
      15'b000000000000001: n4122 = dt_vram_di;
      default: n4122 = dt_vram_di;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4125 = dt_vram_rnw;
      15'b010000000000000: n4125 = dt_vram_rnw;
      15'b001000000000000: n4125 = dt_vram_rnw;
      15'b000100000000000: n4125 = dt_vram_rnw;
      15'b000010000000000: n4125 = dt_vram_rnw;
      15'b000001000000000: n4125 = dt_vram_rnw;
      15'b000000100000000: n4125 = dt_vram_rnw;
      15'b000000010000000: n4125 = 1'b1;
      15'b000000001000000: n4125 = dt_vram_rnw;
      15'b000000000100000: n4125 = dt_vram_rnw;
      15'b000000000010000: n4125 = dt_vram_rnw;
      15'b000000000001000: n4125 = dt_vram_rnw;
      15'b000000000000100: n4125 = 1'b0;
      15'b000000000000010: n4125 = dt_vram_rnw;
      15'b000000000000001: n4125 = dt_vram_rnw;
      default: n4125 = dt_vram_rnw;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4128 = dt_vram_uds_n;
      15'b010000000000000: n4128 = dt_vram_uds_n;
      15'b001000000000000: n4128 = dt_vram_uds_n;
      15'b000100000000000: n4128 = dt_vram_uds_n;
      15'b000010000000000: n4128 = dt_vram_uds_n;
      15'b000001000000000: n4128 = dt_vram_uds_n;
      15'b000000100000000: n4128 = dt_vram_uds_n;
      15'b000000010000000: n4128 = 1'b0;
      15'b000000001000000: n4128 = dt_vram_uds_n;
      15'b000000000100000: n4128 = dt_vram_uds_n;
      15'b000000000010000: n4128 = dt_vram_uds_n;
      15'b000000000001000: n4128 = dt_vram_uds_n;
      15'b000000000000100: n4128 = 1'b0;
      15'b000000000000010: n4128 = dt_vram_uds_n;
      15'b000000000000001: n4128 = dt_vram_uds_n;
      default: n4128 = dt_vram_uds_n;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4131 = dt_vram_lds_n;
      15'b010000000000000: n4131 = dt_vram_lds_n;
      15'b001000000000000: n4131 = dt_vram_lds_n;
      15'b000100000000000: n4131 = dt_vram_lds_n;
      15'b000010000000000: n4131 = dt_vram_lds_n;
      15'b000001000000000: n4131 = dt_vram_lds_n;
      15'b000000100000000: n4131 = dt_vram_lds_n;
      15'b000000010000000: n4131 = 1'b0;
      15'b000000001000000: n4131 = dt_vram_lds_n;
      15'b000000000100000: n4131 = dt_vram_lds_n;
      15'b000000000010000: n4131 = dt_vram_lds_n;
      15'b000000000001000: n4131 = dt_vram_lds_n;
      15'b000000000000100: n4131 = 1'b0;
      15'b000000000000010: n4131 = dt_vram_lds_n;
      15'b000000000000001: n4131 = dt_vram_lds_n;
      default: n4131 = dt_vram_lds_n;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4132 = dt_wr_addr;
      15'b010000000000000: n4132 = dt_wr_addr;
      15'b001000000000000: n4132 = dt_wr_addr;
      15'b000100000000000: n4132 = dt_wr_addr;
      15'b000010000000000: n4132 = dt_wr_addr;
      15'b000001000000000: n4132 = dt_wr_addr;
      15'b000000100000000: n4132 = dt_wr_addr;
      15'b000000010000000: n4132 = dt_wr_addr;
      15'b000000001000000: n4132 = dt_wr_addr;
      15'b000000000100000: n4132 = dt_wr_addr;
      15'b000000000010000: n4132 = dt_wr_addr;
      15'b000000000001000: n4132 = dt_wr_addr;
      15'b000000000000100: n4132 = dt_wr_addr;
      15'b000000000000010: n4132 = n5576;
      15'b000000000000001: n4132 = dt_wr_addr;
      default: n4132 = dt_wr_addr;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4133 = dt_wr_data;
      15'b010000000000000: n4133 = dt_wr_data;
      15'b001000000000000: n4133 = dt_wr_data;
      15'b000100000000000: n4133 = dt_wr_data;
      15'b000010000000000: n4133 = dt_wr_data;
      15'b000001000000000: n4133 = dt_wr_data;
      15'b000000100000000: n4133 = dt_wr_data;
      15'b000000010000000: n4133 = dt_wr_data;
      15'b000000001000000: n4133 = dt_wr_data;
      15'b000000000100000: n4133 = dt_wr_data;
      15'b000000000010000: n4133 = dt_wr_data;
      15'b000000000001000: n4133 = dt_wr_data;
      15'b000000000000100: n4133 = dt_wr_data;
      15'b000000000000010: n4133 = n5577;
      15'b000000000000001: n4133 = dt_wr_data;
      default: n4133 = dt_wr_data;
    endcase
  /*# vdp:3180:33 */
  assign n4134 = n4010[0]; // extract
  /*# vdp:3226:33 */
  assign n4135 = n4087[0]; // extract
  /*# vdp:337:8 */
  assign n4136 = dt_rd_data[0]; // extract
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4137 = n4135;
      15'b010000000000000: n4137 = n4136;
      15'b001000000000000: n4137 = n4136;
      15'b000100000000000: n4137 = n5605;
      15'b000010000000000: n4137 = n4136;
      15'b000001000000000: n4137 = n4136;
      15'b000000100000000: n4137 = n4134;
      15'b000000010000000: n4137 = n4136;
      15'b000000001000000: n4137 = n4136;
      15'b000000000100000: n4137 = n4136;
      15'b000000000010000: n4137 = n4136;
      15'b000000000001000: n4137 = n4136;
      15'b000000000000100: n4137 = n4136;
      15'b000000000000010: n4137 = n4136;
      15'b000000000000001: n4137 = n4136;
      default: n4137 = n4136;
    endcase
  /*# vdp:3180:33 */
  assign n4138 = n4010[3:1]; // extract
  /*# vdp:3226:33 */
  assign n4139 = n4087[3:1]; // extract
  /*# vdp:337:8 */
  assign n4140 = dt_rd_data[3:1]; // extract
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4141 = n4139;
      15'b010000000000000: n4141 = n4140;
      15'b001000000000000: n4141 = n4140;
      15'b000100000000000: n4141 = n4023;
      15'b000010000000000: n4141 = n4140;
      15'b000001000000000: n4141 = n4140;
      15'b000000100000000: n4141 = n4138;
      15'b000000010000000: n4141 = n4140;
      15'b000000001000000: n4141 = n4140;
      15'b000000000100000: n4141 = n4140;
      15'b000000000010000: n4141 = n4140;
      15'b000000000001000: n4141 = n4140;
      15'b000000000000100: n4141 = n4140;
      15'b000000000000010: n4141 = n4140;
      15'b000000000000001: n4141 = n4140;
      default: n4141 = n4140;
    endcase
  /*# vdp:3180:33 */
  assign n4142 = n4010[4]; // extract
  /*# vdp:3226:33 */
  assign n4143 = n4087[4]; // extract
  /*# vdp:337:8 */
  assign n4144 = dt_rd_data[4]; // extract
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4145 = n4143;
      15'b010000000000000: n4145 = n4144;
      15'b001000000000000: n4145 = n4144;
      15'b000100000000000: n4145 = n5603;
      15'b000010000000000: n4145 = n4144;
      15'b000001000000000: n4145 = n4144;
      15'b000000100000000: n4145 = n4142;
      15'b000000010000000: n4145 = n4144;
      15'b000000001000000: n4145 = n4144;
      15'b000000000100000: n4145 = n4144;
      15'b000000000010000: n4145 = n4144;
      15'b000000000001000: n4145 = n4144;
      15'b000000000000100: n4145 = n4144;
      15'b000000000000010: n4145 = n4144;
      15'b000000000000001: n4145 = n4144;
      default: n4145 = n4144;
    endcase
  /*# vdp:3180:33 */
  assign n4146 = n4010[7:5]; // extract
  /*# vdp:3226:33 */
  assign n4147 = n4087[7:5]; // extract
  /*# vdp:337:8 */
  assign n4148 = dt_rd_data[7:5]; // extract
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4149 = n4147;
      15'b010000000000000: n4149 = n4148;
      15'b001000000000000: n4149 = n4148;
      15'b000100000000000: n4149 = n4022;
      15'b000010000000000: n4149 = n4148;
      15'b000001000000000: n4149 = n4148;
      15'b000000100000000: n4149 = n4146;
      15'b000000010000000: n4149 = n4148;
      15'b000000001000000: n4149 = n4148;
      15'b000000000100000: n4149 = n4148;
      15'b000000000010000: n4149 = n4148;
      15'b000000000001000: n4149 = n4148;
      15'b000000000000100: n4149 = n4148;
      15'b000000000000010: n4149 = n4148;
      15'b000000000000001: n4149 = n4148;
      default: n4149 = n4148;
    endcase
  /*# vdp:3180:33 */
  assign n4150 = n4010[8]; // extract
  /*# vdp:3226:33 */
  assign n4151 = n4087[8]; // extract
  /*# vdp:337:8 */
  assign n4152 = dt_rd_data[8]; // extract
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4153 = n4151;
      15'b010000000000000: n4153 = n4152;
      15'b001000000000000: n4153 = n4152;
      15'b000100000000000: n4153 = n5598;
      15'b000010000000000: n4153 = n4152;
      15'b000001000000000: n4153 = n4152;
      15'b000000100000000: n4153 = n4150;
      15'b000000010000000: n4153 = n4152;
      15'b000000001000000: n4153 = n4152;
      15'b000000000100000: n4153 = n4152;
      15'b000000000010000: n4153 = n4152;
      15'b000000000001000: n4153 = n4152;
      15'b000000000000100: n4153 = n4152;
      15'b000000000000010: n4153 = n4152;
      15'b000000000000001: n4153 = n4152;
      default: n4153 = n4152;
    endcase
  /*# vdp:3180:33 */
  assign n4154 = n4010[11:9]; // extract
  /*# vdp:3226:33 */
  assign n4155 = n4087[11:9]; // extract
  /*# vdp:337:8 */
  assign n4156 = dt_rd_data[11:9]; // extract
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4157 = n4155;
      15'b010000000000000: n4157 = n4156;
      15'b001000000000000: n4157 = n4156;
      15'b000100000000000: n4157 = n4021;
      15'b000010000000000: n4157 = n4156;
      15'b000001000000000: n4157 = n4156;
      15'b000000100000000: n4157 = n4154;
      15'b000000010000000: n4157 = n4156;
      15'b000000001000000: n4157 = n4156;
      15'b000000000100000: n4157 = n4156;
      15'b000000000010000: n4157 = n4156;
      15'b000000000001000: n4157 = n4156;
      15'b000000000000100: n4157 = n4156;
      15'b000000000000010: n4157 = n4156;
      15'b000000000000001: n4157 = n4156;
      default: n4157 = n4156;
    endcase
  /*# vdp:3180:33 */
  assign n4158 = n4010[15:12]; // extract
  /*# vdp:3226:33 */
  assign n4159 = n4087[15:12]; // extract
  /*# vdp:337:8 */
  assign n4160 = dt_rd_data[15:12]; // extract
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4161 = n4159;
      15'b010000000000000: n4161 = n4160;
      15'b001000000000000: n4161 = n4160;
      15'b000100000000000: n4161 = n5593;
      15'b000010000000000: n4161 = n4160;
      15'b000001000000000: n4161 = n4160;
      15'b000000100000000: n4161 = n4158;
      15'b000000010000000: n4161 = n4160;
      15'b000000001000000: n4161 = n4160;
      15'b000000000100000: n4161 = n4160;
      15'b000000000010000: n4161 = n4160;
      15'b000000000001000: n4161 = n4160;
      15'b000000000000100: n4161 = n4160;
      15'b000000000000010: n4161 = n4160;
      15'b000000000000001: n4161 = n4160;
      default: n4161 = n4160;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4164 = 1'b0;
      15'b010000000000000: n4164 = n3514;
      15'b001000000000000: n4164 = n3514;
      15'b000100000000000: n4164 = 1'b0;
      15'b000010000000000: n4164 = n3514;
      15'b000001000000000: n4164 = n3514;
      15'b000000100000000: n4164 = n4012;
      15'b000000010000000: n4164 = n3514;
      15'b000000001000000: n4164 = n3514;
      15'b000000000100000: n4164 = n3514;
      15'b000000000010000: n4164 = n3514;
      15'b000000000001000: n4164 = n3514;
      15'b000000000000100: n4164 = n3514;
      15'b000000000000010: n4164 = n3514;
      15'b000000000000001: n4164 = n3514;
      default: n4164 = n3514;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4165 = n4089;
      15'b010000000000000: n4165 = n3843;
      15'b001000000000000: n4165 = n3843;
      15'b000100000000000: n4165 = n4045;
      15'b000010000000000: n4165 = n3843;
      15'b000001000000000: n4165 = n3843;
      15'b000000100000000: n4165 = n4013;
      15'b000000010000000: n4165 = n3843;
      15'b000000001000000: n4165 = n3843;
      15'b000000000100000: n4165 = n3843;
      15'b000000000010000: n4165 = n3843;
      15'b000000000001000: n4165 = n3843;
      15'b000000000000100: n4165 = n3843;
      15'b000000000000010: n4165 = n3843;
      15'b000000000000001: n4165 = n3843;
      default: n4165 = n3843;
    endcase
  /*# vdp:3055:17 */
  always @*
    case (n4092)
      15'b100000000000000: n4166 = dmaf_set_req;
      15'b010000000000000: n4166 = dmaf_set_req;
      15'b001000000000000: n4166 = dmaf_set_req;
      15'b000100000000000: n4166 = dmaf_set_req;
      15'b000010000000000: n4166 = dmaf_set_req;
      15'b000001000000000: n4166 = dmaf_set_req;
      15'b000000100000000: n4166 = dmaf_set_req;
      15'b000000010000000: n4166 = dmaf_set_req;
      15'b000000001000000: n4166 = n3976;
      15'b000000000100000: n4166 = dmaf_set_req;
      15'b000000000010000: n4166 = dmaf_set_req;
      15'b000000000001000: n4166 = dmaf_set_req;
      15'b000000000000100: n4166 = dmaf_set_req;
      15'b000000000000010: n4166 = dmaf_set_req;
      15'b000000000000001: n4166 = dmaf_set_req;
      default: n4166 = dmaf_set_req;
    endcase
  /*# vdp:3247:45 */
  assign n4167 = dma_fill & fifo_empty;
  /*# vdp:3247:64 */
  assign n4168 = dmaf_set_req & n4167;
  /*# vdp:3248:40 */
  assign n4169 = code[3:0]; // extract
  /*# vdp:3248:53 */
  assign n4171 = n4169 == 4'b0011;
  /*# vdp:3248:69 */
  assign n4172 = code[3:0]; // extract
  /*# vdp:3248:82 */
  assign n4174 = n4172 == 4'b0101;
  /*# vdp:3248:62 */
  assign n4175 = n4171 | n4174;
  /*# vdp:3250:68 */
  assign n4178 = 2'b11 - fifo_wr_pos;
  /*# vdp:3248:33 */
  assign n4181 = n4175 ? n5626 : dt_wr_data;
  /*# vdp:3247:25 */
  assign n4184 = n4168 ? 1'b0 : n4166;
  /*# vdp:3261:54 */
  assign n4185 = dmaf_set_req & dma_fill;
  /*# vdp:3263:33 */
  assign n4187 = dma_copy ? 5'b01001 : dmac;
  /*# vdp:3261:33 */
  assign n4189 = n4185 ? 5'b00001 : n4187;
  /*# vdp:3259:33 */
  assign n4191 = dma_vbus ? 5'b01111 : n4189;
  /*# vdp:3258:25 */
  assign n4193 = dmac == 5'b00000;
  /*# vdp:3281:50 */
  assign n4194 = \reg [79:72]; // extract
  /*# vdp:3281:60 */
  assign n4195 = \reg [87:80]; // extract
  /*# vdp:3281:55 */
  assign n4196 = {n4194, n4195};
  /*# vdp:3282:50 */
  assign n4197 = \reg [95:88]; // extract
  /*# vdp:3282:60 */
  assign n4198 = \reg [103:96]; // extract
  /*# vdp:3282:55 */
  assign n4199 = {n4197, n4198};
  /*# vdp:3270:25 */
  assign n4201 = dmac == 5'b00001;
  /*# vdp:3286:61 */
  assign n4203 = dtc == 4'b0000;
  /*# vdp:3286:53 */
  assign n4204 = n4203 & fifo_empty;
  /*# vdp:3286:89 */
  assign n4205 = ~dmaf_set_req;
  /*# vdp:3286:72 */
  assign n4206 = n4205 & n4204;
  /*# vdp:3288:50 */
  assign n4207 = code[3:0]; // extract
  /*# vdp:3289:41 */
  assign n4209 = n4207 == 4'b0011;
  /*# vdp:3291:41 */
  assign n4211 = n4207 == 4'b0101;
  /*# vdp:3293:41 */
  assign n4213 = n4207 == 4'b0001;
  /*# vdp:3288:41 */
  assign n4214 = {n4213, n4211, n4209};
  /*# vdp:3288:41 */
  always @*
    case (n4214)
      3'b100: n4219 = 5'b00101;
      3'b010: n4219 = 5'b00100;
      3'b001: n4219 = 5'b00011;
      default: n4219 = 5'b00111;
    endcase
  /*# vdp:3286:33 */
  assign n4220 = n4206 ? n4219 : dmac;
  /*# vdp:3285:25 */
  assign n4222 = dmac == 5'b00010;
  /*# vdp:3301:47 */
  assign n4223 = ~VRAM_SPEED;
  /*# vdp:3301:53 */
  assign n4224 = n4223 | fifo_en;
  /*# vdp:3303:60 */
  assign n4225 = addr[6:1]; // extract
  /*# vdp:3304:65 */
  assign n4226 = dt_dmaf_data[11:9]; // extract
  /*# vdp:3304:93 */
  assign n4227 = dt_dmaf_data[7:5]; // extract
  /*# vdp:3304:79 */
  assign n4228 = {n4226, n4227};
  /*# vdp:3304:120 */
  assign n4229 = dt_dmaf_data[3:1]; // extract
  /*# vdp:3304:106 */
  assign n4230 = {n4228, n4229};
  /*# vdp:3301:33 */
  assign n4231 = n4224 ? n4225 : n4093;
  /*# vdp:3301:33 */
  assign n4232 = n4224 ? n4230 : n4094;
  /*# vdp:3301:33 */
  assign n4234 = n4224 ? 1'b1 : n4096;
  /*# vdp:3301:33 */
  assign n4236 = n4224 ? 5'b00111 : dmac;
  /*# vdp:3300:25 */
  assign n4238 = dmac == 5'b00011;
  /*# vdp:3309:47 */
  assign n4239 = ~VRAM_SPEED;
  /*# vdp:3309:53 */
  assign n4240 = n4239 | fifo_en;
  /*# vdp:3310:48 */
  assign n4241 = addr[6:1]; // extract
  /*# vdp:3310:61 */
  assign n4243 = $unsigned(n4241) < $unsigned(6'b101000);
  /*# vdp:3311:56 */
  assign n4244 = addr[1]; // extract
  /*# vdp:3311:60 */
  assign n4245 = ~n4244;
  /*# vdp:3313:78 */
  assign n4246 = addr[6:2]; // extract
  /*# vdp:3314:83 */
  assign n4247 = dt_dmaf_data[10:0]; // extract
  /*# vdp:3317:78 */
  assign n4248 = addr[6:2]; // extract
  /*# vdp:3318:83 */
  assign n4249 = dt_dmaf_data[10:0]; // extract
  /*# vdp:3309:33 */
  assign n4250 = n4264 ? n4246 : n4097;
  /*# vdp:3309:33 */
  assign n4251 = n4265 ? n4247 : n4098;
  /*# vdp:3309:33 */
  assign n4253 = n4266 ? 1'b1 : n4100;
  /*# vdp:3311:49 */
  assign n4254 = n4245 ? n4101 : n4248;
  /*# vdp:3311:49 */
  assign n4255 = n4245 ? n4102 : n4249;
  /*# vdp:3311:49 */
  assign n4257 = n4245 ? n4104 : 1'b1;
  /*# vdp:3310:41 */
  assign n4258 = n4245 & n4243;
  /*# vdp:3310:41 */
  assign n4259 = n4245 & n4243;
  /*# vdp:3310:41 */
  assign n4260 = n4245 & n4243;
  /*# vdp:3309:33 */
  assign n4261 = n4267 ? n4254 : n4101;
  /*# vdp:3309:33 */
  assign n4262 = n4268 ? n4255 : n4102;
  /*# vdp:3309:33 */
  assign n4263 = n4269 ? n4257 : n4104;
  /*# vdp:3309:33 */
  assign n4264 = n4258 & n4240;
  /*# vdp:3309:33 */
  assign n4265 = n4259 & n4240;
  /*# vdp:3309:33 */
  assign n4266 = n4260 & n4240;
  /*# vdp:3309:33 */
  assign n4267 = n4243 & n4240;
  /*# vdp:3309:33 */
  assign n4268 = n4243 & n4240;
  /*# vdp:3309:33 */
  assign n4269 = n4243 & n4240;
  /*# vdp:3309:33 */
  assign n4271 = n4240 ? 5'b00111 : dmac;
  /*# vdp:3308:25 */
  assign n4273 = dmac == 5'b00100;
  /*# vdp:3325:47 */
  assign n4274 = ~VRAM_SPEED;
  /*# vdp:3325:53 */
  assign n4275 = n4274 | fifo_en;
  /*# vdp:3340:56 */
  assign n4276 = ~dt_vram_sel;
  /*# vdp:3341:65 */
  assign n4277 = addr[15:1]; // extract
  /*# vdp:3341:60 */
  assign n4279 = {1'b0, n4277};
  /*# vdp:3343:67 */
  assign n4280 = dt_dmaf_data[15:8]; // extract
  /*# vdp:3343:95 */
  assign n4281 = dt_dmaf_data[15:8]; // extract
  /*# vdp:3343:81 */
  assign n4282 = {n4280, n4281};
  /*# vdp:3344:48 */
  assign n4283 = addr[0]; // extract
  /*# vdp:3344:52 */
  assign n4284 = ~n4283;
  /*# vdp:3344:41 */
  assign n4287 = n4284 ? 1'b1 : 1'b0;
  /*# vdp:3344:41 */
  assign n4290 = n4284 ? 1'b0 : 1'b1;
  /*# vdp:3325:33 */
  assign n4292 = n4275 ? 5'b00110 : dmac;
  /*# vdp:3325:33 */
  assign n4293 = n4275 ? n4276 : n4120;
  /*# vdp:3325:33 */
  assign n4294 = n4275 ? n4279 : n4121;
  /*# vdp:3325:33 */
  assign n4295 = n4275 ? n4282 : n4122;
  /*# vdp:3325:33 */
  assign n4297 = n4275 ? 1'b0 : n4125;
  /*# vdp:3325:33 */
  assign n4298 = n4275 ? n4287 : n4128;
  /*# vdp:3325:33 */
  assign n4299 = n4275 ? n4290 : n4131;
  /*# vdp:3324:25 */
  assign n4301 = dmac == 5'b00101;
  /*# vdp:3355:48 */
  assign n4302 = ~early_ack_dt;
  /*# vdp:3355:33 */
  assign n4304 = n4302 ? 5'b00111 : dmac;
  /*# vdp:3354:25 */
  assign n4306 = dmac == 5'b00110;
  /*# vdp:3362:46 */
  assign n4307 = {9'b0, addr_step};  // uext
  /*# vdp:3362:46 */
  assign n4308 = addr + n4307;
  /*# vdp:3363:58 */
  assign n4309 = {8'b0, addr_step};  // uext
  /*# vdp:3363:58 */
  assign n4310 = dma_source + n4309;
  /*# vdp:3364:58 */
  assign n4312 = dma_length - 16'b0000000000000001;
  /*# vdp:3359:25 */
  assign n4314 = dmac == 5'b00111;
  /*# vdp:3368:54 */
  assign n4315 = dma_length[15:8]; // extract
  /*# vdp:3369:54 */
  assign n4316 = dma_length[7:0]; // extract
  /*# vdp:3370:54 */
  assign n4317 = dma_source[15:8]; // extract
  /*# vdp:3371:54 */
  assign n4318 = dma_source[7:0]; // extract
  /*# vdp:3372:47 */
  assign n4320 = dma_length == 16'b0000000000000000;
  /*# vdp:3372:33 */
  assign n4323 = n4320 ? 5'b00000 : 5'b00010;
  /*# vdp:3372:33 */
  assign n4325 = n4320 ? 1'b0 : n3845;
  /*# vdp:3367:25 */
  assign n4327 = dmac == 5'b01000;
  /*# vdp:3398:50 */
  assign n4328 = \reg [95:88]; // extract
  /*# vdp:3398:60 */
  assign n4329 = \reg [103:96]; // extract
  /*# vdp:3398:55 */
  assign n4330 = {n4328, n4329};
  /*# vdp:3399:50 */
  assign n4331 = \reg [79:72]; // extract
  /*# vdp:3399:60 */
  assign n4332 = \reg [87:80]; // extract
  /*# vdp:3399:55 */
  assign n4333 = {n4331, n4332};
  /*# vdp:3387:25 */
  assign n4335 = dmac == 5'b01001;
  /*# vdp:3403:48 */
  assign n4336 = ~dt_vram_sel;
  /*# vdp:3404:63 */
  assign n4337 = dma_source[15:1]; // extract
  /*# vdp:3404:52 */
  assign n4339 = {1'b0, n4337};
  /*# vdp:3402:25 */
  assign n4341 = dmac == 5'b01010;
  /*# vdp:3411:48 */
  assign n4342 = ~early_ack_dt;
  /*# vdp:3411:33 */
  assign n4344 = n4342 ? 5'b01100 : dmac;
  /*# vdp:3410:25 */
  assign n4346 = dmac == 5'b01011;
  /*# vdp:3444:48 */
  assign n4347 = ~dt_vram_sel;
  /*# vdp:3445:57 */
  assign n4348 = addr[15:1]; // extract
  /*# vdp:3445:52 */
  assign n4350 = {1'b0, n4348};
  /*# vdp:3447:46 */
  assign n4351 = dma_source[0]; // extract
  /*# vdp:3447:50 */
  assign n4352 = ~n4351;
  /*# vdp:3448:65 */
  assign n4353 = dt_vram_do[7:0]; // extract
  /*# vdp:3448:90 */
  assign n4354 = dt_vram_do[7:0]; // extract
  /*# vdp:3448:78 */
  assign n4355 = {n4353, n4354};
  /*# vdp:3450:65 */
  assign n4356 = dt_vram_do[15:8]; // extract
  /*# vdp:3450:91 */
  assign n4357 = dt_vram_do[15:8]; // extract
  /*# vdp:3450:79 */
  assign n4358 = {n4356, n4357};
  /*# vdp:3447:33 */
  assign n4359 = n4352 ? n4355 : n4358;
  /*# vdp:3452:40 */
  assign n4360 = addr[0]; // extract
  /*# vdp:3452:44 */
  assign n4361 = ~n4360;
  /*# vdp:3452:33 */
  assign n4364 = n4361 ? 1'b1 : 1'b0;
  /*# vdp:3452:33 */
  assign n4367 = n4361 ? 1'b0 : 1'b1;
  /*# vdp:3429:25 */
  assign n4369 = dmac == 5'b01100;
  /*# vdp:3462:48 */
  assign n4370 = ~early_ack_dt;
  /*# vdp:3463:54 */
  assign n4371 = {9'b0, addr_step};  // uext
  /*# vdp:3463:54 */
  assign n4372 = addr + n4371;
  /*# vdp:3464:66 */
  assign n4374 = dma_length - 16'b0000000000000001;
  /*# vdp:3465:66 */
  assign n4376 = dma_source + 16'b0000000000000001;
  /*# vdp:3462:33 */
  assign n4378 = n4370 ? 5'b01110 : dmac;
  /*# vdp:3462:33 */
  assign n4379 = n4370 ? n4372 : n4165;
  /*# vdp:3462:33 */
  assign n4380 = n4370 ? n4374 : dma_length;
  /*# vdp:3462:33 */
  assign n4381 = n4370 ? n4376 : dma_source;
  /*# vdp:3461:25 */
  assign n4383 = dmac == 5'b01101;
  /*# vdp:3470:54 */
  assign n4384 = dma_length[15:8]; // extract
  /*# vdp:3471:54 */
  assign n4385 = dma_length[7:0]; // extract
  /*# vdp:3472:54 */
  assign n4386 = dma_source[15:8]; // extract
  /*# vdp:3473:54 */
  assign n4387 = dma_source[7:0]; // extract
  /*# vdp:3474:47 */
  assign n4389 = dma_length == 16'b0000000000000000;
  /*# vdp:3474:33 */
  assign n4392 = n4389 ? 5'b00000 : 5'b01010;
  /*# vdp:3474:33 */
  assign n4394 = n4389 ? 1'b0 : n3846;
  /*# vdp:3469:25 */
  assign n4396 = dmac == 5'b01110;
  /*# vdp:3500:50 */
  assign n4397 = \reg [95:88]; // extract
  /*# vdp:3500:60 */
  assign n4398 = \reg [103:96]; // extract
  /*# vdp:3500:55 */
  assign n4399 = {n4397, n4398};
  /*# vdp:3501:50 */
  assign n4400 = \reg [79:72]; // extract
  /*# vdp:3501:60 */
  assign n4401 = \reg [87:80]; // extract
  /*# vdp:3501:55 */
  assign n4402 = {n4400, n4401};
  /*# vdp:3489:25 */
  assign n4404 = dmac == 5'b01111;
  /*# vdp:3506:41 */
  assign n4405 = ~BG_N;
  /*# vdp:3506:33 */
  assign n4407 = n4405 ? 1'b1 : n3821;
  /*# vdp:3506:33 */
  assign n4409 = n4405 ? 1'b0 : bgack_n_reg;
  /*# vdp:3511:59 */
  assign n4411 = dma_vbus_timer == 2'b00;
  /*# vdp:3512:64 */
  assign n4412 = ~bgack_n_reg;
  /*# vdp:3515:80 */
  assign n4413 = \reg [70:64]; // extract
  /*# vdp:3515:93 */
  assign n4414 = {n4413, dma_source};
  /*# vdp:3510:33 */
  assign n4416 = n4426 ? 5'b10001 : dmac;
  /*# vdp:3510:33 */
  assign n4417 = n4427 ? n4414 : ff_vbus_addr;
  /*# vdp:3510:33 */
  assign n4419 = n4428 ? 1'b1 : ff_vbus_sel;
  /*# vdp:3518:82 */
  assign n4421 = dma_vbus_timer - 2'b01;
  /*# vdp:3511:41 */
  assign n4422 = n4412 & n4411;
  /*# vdp:3511:41 */
  assign n4423 = n4412 & n4411;
  /*# vdp:3511:41 */
  assign n4424 = n4412 & n4411;
  /*# vdp:3511:41 */
  assign n4425 = n4411 ? dma_vbus_timer : n4421;
  /*# vdp:3510:33 */
  assign n4426 = n4422 & slot_en;
  /*# vdp:3510:33 */
  assign n4427 = n4423 & slot_en;
  /*# vdp:3510:33 */
  assign n4428 = n4424 & slot_en;
  /*# vdp:3510:33 */
  assign n4429 = slot_en ? n4425 : dma_vbus_timer;
  /*# vdp:3505:25 */
  assign n4431 = dmac == 5'b10000;
  /*# vdp:3523:49 */
  assign n4432 = ~VBUS_DTACK_N;
  /*# vdp:3523:70 */
  assign n4433 = ~ff_vbus_sel;
  /*# vdp:3523:55 */
  assign n4434 = n4432 | n4433;
  /*# vdp:3523:33 */
  assign n4435 = n4497 ? VBUS_DATA : dt_dmav_data;
  /*# vdp:3528:54 */
  assign n4436 = ~fifo_full;
  /*# vdp:3528:68 */
  assign n4438 = dtc != 4'b0001;
  /*# vdp:3528:60 */
  assign n4439 = n4438 & n4436;
  /*# vdp:3529:60 */
  assign n4442 = 2'b11 - fifo_wr_pos;
  /*# vdp:3531:68 */
  assign n4447 = 2'b11 - fifo_wr_pos;
  /*# vdp:3533:68 */
  assign n4452 = 2'b11 - fifo_wr_pos;
  /*# vdp:3530:49 */
  assign n4455 = ff_vbus_sel ? n5660 : n5677;
  /*# vdp:3535:60 */
  assign n4458 = 2'b11 - fifo_wr_pos;
  /*# vdp:3535:97 */
  assign n4460 = code[3:0]; // extract
  /*# vdp:3536:61 */
  assign n4464 = 2'b11 - fifo_wr_pos;
  /*# vdp:3537:76 */
  assign n4469 = fifo_wr_pos + 2'b01;
  /*# vdp:3538:74 */
  assign n4471 = fifo_queue + 3'b001;
  /*# vdp:3539:62 */
  assign n4472 = {9'b0, addr_step};  // uext
  /*# vdp:3539:62 */
  assign n4473 = addr + n4472;
  /*# vdp:3541:74 */
  assign n4475 = dma_length - 16'b0000000000000001;
  /*# vdp:3542:74 */
  assign n4477 = dma_source + 16'b0000000000000001;
  /*# vdp:3523:33 */
  assign n4478 = n4489 ? n5643 : n3828;
  /*# vdp:3523:33 */
  assign n4479 = n4490 ? n4455 : n3829;
  /*# vdp:3523:33 */
  assign n4480 = n4491 ? n5694 : n3830;
  /*# vdp:3523:33 */
  assign n4481 = n4492 ? n5711 : n3831;
  /*# vdp:3523:33 */
  assign n4482 = n4493 ? n4469 : n3832;
  /*# vdp:3523:33 */
  assign n4483 = n4494 ? n4471 : n4106;
  /*# vdp:3523:33 */
  assign n4485 = n4495 ? 5'b10010 : dmac;
  /*# vdp:3523:33 */
  assign n4486 = n4496 ? n4473 : n4165;
  /*# vdp:3523:33 */
  assign n4487 = n4500 ? n4475 : dma_length;
  /*# vdp:3523:33 */
  assign n4488 = n4501 ? n4477 : dma_source;
  /*# vdp:3523:33 */
  assign n4489 = n4439 & n4434;
  /*# vdp:3523:33 */
  assign n4490 = n4439 & n4434;
  /*# vdp:3523:33 */
  assign n4491 = n4439 & n4434;
  /*# vdp:3523:33 */
  assign n4492 = n4439 & n4434;
  /*# vdp:3523:33 */
  assign n4493 = n4439 & n4434;
  /*# vdp:3523:33 */
  assign n4494 = n4439 & n4434;
  /*# vdp:3523:33 */
  assign n4495 = n4439 & n4434;
  /*# vdp:3523:33 */
  assign n4496 = n4439 & n4434;
  /*# vdp:3523:33 */
  assign n4497 = ff_vbus_sel & n4434;
  /*# vdp:3523:33 */
  assign n4499 = n4434 ? 1'b0 : ff_vbus_sel;
  /*# vdp:3523:33 */
  assign n4500 = n4439 & n4434;
  /*# vdp:3523:33 */
  assign n4501 = n4439 & n4434;
  /*# vdp:3522:25 */
  assign n4503 = dmac == 5'b10001;
  /*# vdp:3548:54 */
  assign n4504 = dma_length[15:8]; // extract
  /*# vdp:3549:54 */
  assign n4505 = dma_length[7:0]; // extract
  /*# vdp:3550:54 */
  assign n4506 = dma_source[15:8]; // extract
  /*# vdp:3551:54 */
  assign n4507 = dma_source[7:0]; // extract
  /*# vdp:3552:47 */
  assign n4509 = dma_length == 16'b0000000000000000;
  /*# vdp:3561:64 */
  assign n4510 = \reg [70:64]; // extract
  /*# vdp:3561:77 */
  assign n4511 = {n4510, dma_source};
  /*# vdp:3559:33 */
  assign n4513 = slot_en ? 5'b10001 : dmac;
  /*# vdp:3559:33 */
  assign n4514 = slot_en ? n4511 : ff_vbus_addr;
  /*# vdp:3559:33 */
  assign n4516 = slot_en ? 1'b1 : ff_vbus_sel;
  /*# vdp:3552:33 */
  assign n4518 = n4509 ? 5'b10011 : n4513;
  /*# vdp:3552:33 */
  assign n4519 = n4509 ? ff_vbus_addr : n4514;
  /*# vdp:3552:33 */
  assign n4520 = n4509 ? ff_vbus_sel : n4516;
  /*# vdp:3552:33 */
  assign n4522 = n4509 ? 2'b01 : dma_vbus_timer;
  /*# vdp:3547:25 */
  assign n4524 = dmac == 5'b10010;
  /*# vdp:3567:74 */
  assign n4526 = dma_vbus_timer - 2'b01;
  /*# vdp:3568:59 */
  assign n4528 = dma_vbus_timer == 2'b00;
  /*# vdp:3566:33 */
  assign n4530 = n4535 ? 5'b00000 : dmac;
  /*# vdp:3566:33 */
  assign n4532 = n4536 ? 1'b0 : n3844;
  /*# vdp:3566:33 */
  assign n4534 = n4538 ? 1'b1 : bgack_n_reg;
  /*# vdp:3566:33 */
  assign n4535 = n4528 & slot_en;
  /*# vdp:3566:33 */
  assign n4536 = n4528 & slot_en;
  /*# vdp:3566:33 */
  assign n4537 = slot_en ? n4526 : dma_vbus_timer;
  /*# vdp:3566:33 */
  assign n4538 = n4528 & slot_en;
  /*# vdp:3565:25 */
  assign n4540 = dmac == 5'b10011;
  /*# vdp:3257:17 */
  assign n4541 = {n4540, n4524, n4503, n4431, n4404, n4396, n4383, n4369, n4346, n4341, n4335, n4327, n4314, n4306, n4301, n4273, n4238, n4222, n4201, n4193};
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4542 = n3821;
      20'b01000000000000000000: n4542 = n3821;
      20'b00100000000000000000: n4542 = n3821;
      20'b00010000000000000000: n4542 = n4407;
      20'b00001000000000000000: n4542 = n3821;
      20'b00000100000000000000: n4542 = n3821;
      20'b00000010000000000000: n4542 = n3821;
      20'b00000001000000000000: n4542 = n3821;
      20'b00000000100000000000: n4542 = n3821;
      20'b00000000010000000000: n4542 = n3821;
      20'b00000000001000000000: n4542 = n3821;
      20'b00000000000100000000: n4542 = n3821;
      20'b00000000000010000000: n4542 = n3821;
      20'b00000000000001000000: n4542 = n3821;
      20'b00000000000000100000: n4542 = n3821;
      20'b00000000000000010000: n4542 = n3821;
      20'b00000000000000001000: n4542 = n3821;
      20'b00000000000000000100: n4542 = n3821;
      20'b00000000000000000010: n4542 = n3821;
      20'b00000000000000000001: n4542 = n3821;
      default: n4542 = n3821;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4543 = n4093;
      20'b01000000000000000000: n4543 = n4093;
      20'b00100000000000000000: n4543 = n4093;
      20'b00010000000000000000: n4543 = n4093;
      20'b00001000000000000000: n4543 = n4093;
      20'b00000100000000000000: n4543 = n4093;
      20'b00000010000000000000: n4543 = n4093;
      20'b00000001000000000000: n4543 = n4093;
      20'b00000000100000000000: n4543 = n4093;
      20'b00000000010000000000: n4543 = n4093;
      20'b00000000001000000000: n4543 = n4093;
      20'b00000000000100000000: n4543 = n4093;
      20'b00000000000010000000: n4543 = n4093;
      20'b00000000000001000000: n4543 = n4093;
      20'b00000000000000100000: n4543 = n4093;
      20'b00000000000000010000: n4543 = n4093;
      20'b00000000000000001000: n4543 = n4231;
      20'b00000000000000000100: n4543 = n4093;
      20'b00000000000000000010: n4543 = n4093;
      20'b00000000000000000001: n4543 = n4093;
      default: n4543 = n4093;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4544 = n4094;
      20'b01000000000000000000: n4544 = n4094;
      20'b00100000000000000000: n4544 = n4094;
      20'b00010000000000000000: n4544 = n4094;
      20'b00001000000000000000: n4544 = n4094;
      20'b00000100000000000000: n4544 = n4094;
      20'b00000010000000000000: n4544 = n4094;
      20'b00000001000000000000: n4544 = n4094;
      20'b00000000100000000000: n4544 = n4094;
      20'b00000000010000000000: n4544 = n4094;
      20'b00000000001000000000: n4544 = n4094;
      20'b00000000000100000000: n4544 = n4094;
      20'b00000000000010000000: n4544 = n4094;
      20'b00000000000001000000: n4544 = n4094;
      20'b00000000000000100000: n4544 = n4094;
      20'b00000000000000010000: n4544 = n4094;
      20'b00000000000000001000: n4544 = n4232;
      20'b00000000000000000100: n4544 = n4094;
      20'b00000000000000000010: n4544 = n4094;
      20'b00000000000000000001: n4544 = n4094;
      default: n4544 = n4094;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4545 = n4096;
      20'b01000000000000000000: n4545 = n4096;
      20'b00100000000000000000: n4545 = n4096;
      20'b00010000000000000000: n4545 = n4096;
      20'b00001000000000000000: n4545 = n4096;
      20'b00000100000000000000: n4545 = n4096;
      20'b00000010000000000000: n4545 = n4096;
      20'b00000001000000000000: n4545 = n4096;
      20'b00000000100000000000: n4545 = n4096;
      20'b00000000010000000000: n4545 = n4096;
      20'b00000000001000000000: n4545 = n4096;
      20'b00000000000100000000: n4545 = n4096;
      20'b00000000000010000000: n4545 = n4096;
      20'b00000000000001000000: n4545 = n4096;
      20'b00000000000000100000: n4545 = n4096;
      20'b00000000000000010000: n4545 = n4096;
      20'b00000000000000001000: n4545 = n4234;
      20'b00000000000000000100: n4545 = n4096;
      20'b00000000000000000010: n4545 = n4096;
      20'b00000000000000000001: n4545 = n4096;
      default: n4545 = n4096;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4546 = n4097;
      20'b01000000000000000000: n4546 = n4097;
      20'b00100000000000000000: n4546 = n4097;
      20'b00010000000000000000: n4546 = n4097;
      20'b00001000000000000000: n4546 = n4097;
      20'b00000100000000000000: n4546 = n4097;
      20'b00000010000000000000: n4546 = n4097;
      20'b00000001000000000000: n4546 = n4097;
      20'b00000000100000000000: n4546 = n4097;
      20'b00000000010000000000: n4546 = n4097;
      20'b00000000001000000000: n4546 = n4097;
      20'b00000000000100000000: n4546 = n4097;
      20'b00000000000010000000: n4546 = n4097;
      20'b00000000000001000000: n4546 = n4097;
      20'b00000000000000100000: n4546 = n4097;
      20'b00000000000000010000: n4546 = n4250;
      20'b00000000000000001000: n4546 = n4097;
      20'b00000000000000000100: n4546 = n4097;
      20'b00000000000000000010: n4546 = n4097;
      20'b00000000000000000001: n4546 = n4097;
      default: n4546 = n4097;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4547 = n4098;
      20'b01000000000000000000: n4547 = n4098;
      20'b00100000000000000000: n4547 = n4098;
      20'b00010000000000000000: n4547 = n4098;
      20'b00001000000000000000: n4547 = n4098;
      20'b00000100000000000000: n4547 = n4098;
      20'b00000010000000000000: n4547 = n4098;
      20'b00000001000000000000: n4547 = n4098;
      20'b00000000100000000000: n4547 = n4098;
      20'b00000000010000000000: n4547 = n4098;
      20'b00000000001000000000: n4547 = n4098;
      20'b00000000000100000000: n4547 = n4098;
      20'b00000000000010000000: n4547 = n4098;
      20'b00000000000001000000: n4547 = n4098;
      20'b00000000000000100000: n4547 = n4098;
      20'b00000000000000010000: n4547 = n4251;
      20'b00000000000000001000: n4547 = n4098;
      20'b00000000000000000100: n4547 = n4098;
      20'b00000000000000000010: n4547 = n4098;
      20'b00000000000000000001: n4547 = n4098;
      default: n4547 = n4098;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4549 = n4100;
      20'b01000000000000000000: n4549 = n4100;
      20'b00100000000000000000: n4549 = n4100;
      20'b00010000000000000000: n4549 = n4100;
      20'b00001000000000000000: n4549 = n4100;
      20'b00000100000000000000: n4549 = n4100;
      20'b00000010000000000000: n4549 = n4100;
      20'b00000001000000000000: n4549 = n4100;
      20'b00000000100000000000: n4549 = n4100;
      20'b00000000010000000000: n4549 = n4100;
      20'b00000000001000000000: n4549 = n4100;
      20'b00000000000100000000: n4549 = n4100;
      20'b00000000000010000000: n4549 = 1'b0;
      20'b00000000000001000000: n4549 = n4100;
      20'b00000000000000100000: n4549 = n4100;
      20'b00000000000000010000: n4549 = n4253;
      20'b00000000000000001000: n4549 = n4100;
      20'b00000000000000000100: n4549 = n4100;
      20'b00000000000000000010: n4549 = n4100;
      20'b00000000000000000001: n4549 = n4100;
      default: n4549 = n4100;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4550 = n4101;
      20'b01000000000000000000: n4550 = n4101;
      20'b00100000000000000000: n4550 = n4101;
      20'b00010000000000000000: n4550 = n4101;
      20'b00001000000000000000: n4550 = n4101;
      20'b00000100000000000000: n4550 = n4101;
      20'b00000010000000000000: n4550 = n4101;
      20'b00000001000000000000: n4550 = n4101;
      20'b00000000100000000000: n4550 = n4101;
      20'b00000000010000000000: n4550 = n4101;
      20'b00000000001000000000: n4550 = n4101;
      20'b00000000000100000000: n4550 = n4101;
      20'b00000000000010000000: n4550 = n4101;
      20'b00000000000001000000: n4550 = n4101;
      20'b00000000000000100000: n4550 = n4101;
      20'b00000000000000010000: n4550 = n4261;
      20'b00000000000000001000: n4550 = n4101;
      20'b00000000000000000100: n4550 = n4101;
      20'b00000000000000000010: n4550 = n4101;
      20'b00000000000000000001: n4550 = n4101;
      default: n4550 = n4101;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4551 = n4102;
      20'b01000000000000000000: n4551 = n4102;
      20'b00100000000000000000: n4551 = n4102;
      20'b00010000000000000000: n4551 = n4102;
      20'b00001000000000000000: n4551 = n4102;
      20'b00000100000000000000: n4551 = n4102;
      20'b00000010000000000000: n4551 = n4102;
      20'b00000001000000000000: n4551 = n4102;
      20'b00000000100000000000: n4551 = n4102;
      20'b00000000010000000000: n4551 = n4102;
      20'b00000000001000000000: n4551 = n4102;
      20'b00000000000100000000: n4551 = n4102;
      20'b00000000000010000000: n4551 = n4102;
      20'b00000000000001000000: n4551 = n4102;
      20'b00000000000000100000: n4551 = n4102;
      20'b00000000000000010000: n4551 = n4262;
      20'b00000000000000001000: n4551 = n4102;
      20'b00000000000000000100: n4551 = n4102;
      20'b00000000000000000010: n4551 = n4102;
      20'b00000000000000000001: n4551 = n4102;
      default: n4551 = n4102;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4553 = n4104;
      20'b01000000000000000000: n4553 = n4104;
      20'b00100000000000000000: n4553 = n4104;
      20'b00010000000000000000: n4553 = n4104;
      20'b00001000000000000000: n4553 = n4104;
      20'b00000100000000000000: n4553 = n4104;
      20'b00000010000000000000: n4553 = n4104;
      20'b00000001000000000000: n4553 = n4104;
      20'b00000000100000000000: n4553 = n4104;
      20'b00000000010000000000: n4553 = n4104;
      20'b00000000001000000000: n4553 = n4104;
      20'b00000000000100000000: n4553 = n4104;
      20'b00000000000010000000: n4553 = 1'b0;
      20'b00000000000001000000: n4553 = n4104;
      20'b00000000000000100000: n4553 = n4104;
      20'b00000000000000010000: n4553 = n4263;
      20'b00000000000000001000: n4553 = n4104;
      20'b00000000000000000100: n4553 = n4104;
      20'b00000000000000000010: n4553 = n4104;
      20'b00000000000000000001: n4553 = n4104;
      default: n4553 = n4104;
    endcase
  /*# vdp:165:8 */
  assign n4554 = n3825[79:72]; // extract
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4555 = n4554;
      20'b01000000000000000000: n4555 = n4506;
      20'b00100000000000000000: n4555 = n4554;
      20'b00010000000000000000: n4555 = n4554;
      20'b00001000000000000000: n4555 = n4554;
      20'b00000100000000000000: n4555 = n4386;
      20'b00000010000000000000: n4555 = n4554;
      20'b00000001000000000000: n4555 = n4554;
      20'b00000000100000000000: n4555 = n4554;
      20'b00000000010000000000: n4555 = n4554;
      20'b00000000001000000000: n4555 = n4554;
      20'b00000000000100000000: n4555 = n4317;
      20'b00000000000010000000: n4555 = n4554;
      20'b00000000000001000000: n4555 = n4554;
      20'b00000000000000100000: n4555 = n4554;
      20'b00000000000000010000: n4555 = n4554;
      20'b00000000000000001000: n4555 = n4554;
      20'b00000000000000000100: n4555 = n4554;
      20'b00000000000000000010: n4555 = n4554;
      20'b00000000000000000001: n4555 = n4554;
      default: n4555 = n4554;
    endcase
  /*# vdp:165:8 */
  assign n4556 = n3825[87:80]; // extract
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4557 = n4556;
      20'b01000000000000000000: n4557 = n4507;
      20'b00100000000000000000: n4557 = n4556;
      20'b00010000000000000000: n4557 = n4556;
      20'b00001000000000000000: n4557 = n4556;
      20'b00000100000000000000: n4557 = n4387;
      20'b00000010000000000000: n4557 = n4556;
      20'b00000001000000000000: n4557 = n4556;
      20'b00000000100000000000: n4557 = n4556;
      20'b00000000010000000000: n4557 = n4556;
      20'b00000000001000000000: n4557 = n4556;
      20'b00000000000100000000: n4557 = n4318;
      20'b00000000000010000000: n4557 = n4556;
      20'b00000000000001000000: n4557 = n4556;
      20'b00000000000000100000: n4557 = n4556;
      20'b00000000000000010000: n4557 = n4556;
      20'b00000000000000001000: n4557 = n4556;
      20'b00000000000000000100: n4557 = n4556;
      20'b00000000000000000010: n4557 = n4556;
      20'b00000000000000000001: n4557 = n4556;
      default: n4557 = n4556;
    endcase
  /*# vdp:165:8 */
  assign n4558 = n3825[95:88]; // extract
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4559 = n4558;
      20'b01000000000000000000: n4559 = n4504;
      20'b00100000000000000000: n4559 = n4558;
      20'b00010000000000000000: n4559 = n4558;
      20'b00001000000000000000: n4559 = n4558;
      20'b00000100000000000000: n4559 = n4384;
      20'b00000010000000000000: n4559 = n4558;
      20'b00000001000000000000: n4559 = n4558;
      20'b00000000100000000000: n4559 = n4558;
      20'b00000000010000000000: n4559 = n4558;
      20'b00000000001000000000: n4559 = n4558;
      20'b00000000000100000000: n4559 = n4315;
      20'b00000000000010000000: n4559 = n4558;
      20'b00000000000001000000: n4559 = n4558;
      20'b00000000000000100000: n4559 = n4558;
      20'b00000000000000010000: n4559 = n4558;
      20'b00000000000000001000: n4559 = n4558;
      20'b00000000000000000100: n4559 = n4558;
      20'b00000000000000000010: n4559 = n4558;
      20'b00000000000000000001: n4559 = n4558;
      default: n4559 = n4558;
    endcase
  /*# vdp:165:8 */
  assign n4560 = n3825[103:96]; // extract
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4561 = n4560;
      20'b01000000000000000000: n4561 = n4505;
      20'b00100000000000000000: n4561 = n4560;
      20'b00010000000000000000: n4561 = n4560;
      20'b00001000000000000000: n4561 = n4560;
      20'b00000100000000000000: n4561 = n4385;
      20'b00000010000000000000: n4561 = n4560;
      20'b00000001000000000000: n4561 = n4560;
      20'b00000000100000000000: n4561 = n4560;
      20'b00000000010000000000: n4561 = n4560;
      20'b00000000001000000000: n4561 = n4560;
      20'b00000000000100000000: n4561 = n4316;
      20'b00000000000010000000: n4561 = n4560;
      20'b00000000000001000000: n4561 = n4560;
      20'b00000000000000100000: n4561 = n4560;
      20'b00000000000000010000: n4561 = n4560;
      20'b00000000000000001000: n4561 = n4560;
      20'b00000000000000000100: n4561 = n4560;
      20'b00000000000000000010: n4561 = n4560;
      20'b00000000000000000001: n4561 = n4560;
      default: n4561 = n4560;
    endcase
  /*# vdp:165:8 */
  assign n4563 = n3825[71:0]; // extract
  /*# vdp:165:8 */
  assign n4566 = n3825[255:104]; // extract
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4567 = n3828;
      20'b01000000000000000000: n4567 = n3828;
      20'b00100000000000000000: n4567 = n4478;
      20'b00010000000000000000: n4567 = n3828;
      20'b00001000000000000000: n4567 = n3828;
      20'b00000100000000000000: n4567 = n3828;
      20'b00000010000000000000: n4567 = n3828;
      20'b00000001000000000000: n4567 = n3828;
      20'b00000000100000000000: n4567 = n3828;
      20'b00000000010000000000: n4567 = n3828;
      20'b00000000001000000000: n4567 = n3828;
      20'b00000000000100000000: n4567 = n3828;
      20'b00000000000010000000: n4567 = n3828;
      20'b00000000000001000000: n4567 = n3828;
      20'b00000000000000100000: n4567 = n3828;
      20'b00000000000000010000: n4567 = n3828;
      20'b00000000000000001000: n4567 = n3828;
      20'b00000000000000000100: n4567 = n3828;
      20'b00000000000000000010: n4567 = n3828;
      20'b00000000000000000001: n4567 = n3828;
      default: n4567 = n3828;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4568 = n3829;
      20'b01000000000000000000: n4568 = n3829;
      20'b00100000000000000000: n4568 = n4479;
      20'b00010000000000000000: n4568 = n3829;
      20'b00001000000000000000: n4568 = n3829;
      20'b00000100000000000000: n4568 = n3829;
      20'b00000010000000000000: n4568 = n3829;
      20'b00000001000000000000: n4568 = n3829;
      20'b00000000100000000000: n4568 = n3829;
      20'b00000000010000000000: n4568 = n3829;
      20'b00000000001000000000: n4568 = n3829;
      20'b00000000000100000000: n4568 = n3829;
      20'b00000000000010000000: n4568 = n3829;
      20'b00000000000001000000: n4568 = n3829;
      20'b00000000000000100000: n4568 = n3829;
      20'b00000000000000010000: n4568 = n3829;
      20'b00000000000000001000: n4568 = n3829;
      20'b00000000000000000100: n4568 = n3829;
      20'b00000000000000000010: n4568 = n3829;
      20'b00000000000000000001: n4568 = n3829;
      default: n4568 = n3829;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4569 = n3830;
      20'b01000000000000000000: n4569 = n3830;
      20'b00100000000000000000: n4569 = n4480;
      20'b00010000000000000000: n4569 = n3830;
      20'b00001000000000000000: n4569 = n3830;
      20'b00000100000000000000: n4569 = n3830;
      20'b00000010000000000000: n4569 = n3830;
      20'b00000001000000000000: n4569 = n3830;
      20'b00000000100000000000: n4569 = n3830;
      20'b00000000010000000000: n4569 = n3830;
      20'b00000000001000000000: n4569 = n3830;
      20'b00000000000100000000: n4569 = n3830;
      20'b00000000000010000000: n4569 = n3830;
      20'b00000000000001000000: n4569 = n3830;
      20'b00000000000000100000: n4569 = n3830;
      20'b00000000000000010000: n4569 = n3830;
      20'b00000000000000001000: n4569 = n3830;
      20'b00000000000000000100: n4569 = n3830;
      20'b00000000000000000010: n4569 = n3830;
      20'b00000000000000000001: n4569 = n3830;
      default: n4569 = n3830;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4570 = n3831;
      20'b01000000000000000000: n4570 = n3831;
      20'b00100000000000000000: n4570 = n4481;
      20'b00010000000000000000: n4570 = n3831;
      20'b00001000000000000000: n4570 = n3831;
      20'b00000100000000000000: n4570 = n3831;
      20'b00000010000000000000: n4570 = n3831;
      20'b00000001000000000000: n4570 = n3831;
      20'b00000000100000000000: n4570 = n3831;
      20'b00000000010000000000: n4570 = n3831;
      20'b00000000001000000000: n4570 = n3831;
      20'b00000000000100000000: n4570 = n3831;
      20'b00000000000010000000: n4570 = n3831;
      20'b00000000000001000000: n4570 = n3831;
      20'b00000000000000100000: n4570 = n3831;
      20'b00000000000000010000: n4570 = n3831;
      20'b00000000000000001000: n4570 = n3831;
      20'b00000000000000000100: n4570 = n3831;
      20'b00000000000000000010: n4570 = n3831;
      20'b00000000000000000001: n4570 = n3831;
      default: n4570 = n3831;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4571 = n3832;
      20'b01000000000000000000: n4571 = n3832;
      20'b00100000000000000000: n4571 = n4482;
      20'b00010000000000000000: n4571 = n3832;
      20'b00001000000000000000: n4571 = n3832;
      20'b00000100000000000000: n4571 = n3832;
      20'b00000010000000000000: n4571 = n3832;
      20'b00000001000000000000: n4571 = n3832;
      20'b00000000100000000000: n4571 = n3832;
      20'b00000000010000000000: n4571 = n3832;
      20'b00000000001000000000: n4571 = n3832;
      20'b00000000000100000000: n4571 = n3832;
      20'b00000000000010000000: n4571 = n3832;
      20'b00000000000001000000: n4571 = n3832;
      20'b00000000000000100000: n4571 = n3832;
      20'b00000000000000010000: n4571 = n3832;
      20'b00000000000000001000: n4571 = n3832;
      20'b00000000000000000100: n4571 = n3832;
      20'b00000000000000000010: n4571 = n3832;
      20'b00000000000000000001: n4571 = n3832;
      default: n4571 = n3832;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4572 = n4106;
      20'b01000000000000000000: n4572 = n4106;
      20'b00100000000000000000: n4572 = n4483;
      20'b00010000000000000000: n4572 = n4106;
      20'b00001000000000000000: n4572 = n4106;
      20'b00000100000000000000: n4572 = n4106;
      20'b00000010000000000000: n4572 = n4106;
      20'b00000001000000000000: n4572 = n4106;
      20'b00000000100000000000: n4572 = n4106;
      20'b00000000010000000000: n4572 = n4106;
      20'b00000000001000000000: n4572 = n4106;
      20'b00000000000100000000: n4572 = n4106;
      20'b00000000000010000000: n4572 = n4106;
      20'b00000000000001000000: n4572 = n4106;
      20'b00000000000000100000: n4572 = n4106;
      20'b00000000000000010000: n4572 = n4106;
      20'b00000000000000001000: n4572 = n4106;
      20'b00000000000000000100: n4572 = n4106;
      20'b00000000000000000010: n4572 = n4106;
      20'b00000000000000000001: n4572 = n4106;
      default: n4572 = n4106;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4579 = n4530;
      20'b01000000000000000000: n4579 = n4518;
      20'b00100000000000000000: n4579 = n4485;
      20'b00010000000000000000: n4579 = n4416;
      20'b00001000000000000000: n4579 = 5'b10000;
      20'b00000100000000000000: n4579 = n4392;
      20'b00000010000000000000: n4579 = n4378;
      20'b00000001000000000000: n4579 = 5'b01101;
      20'b00000000100000000000: n4579 = n4344;
      20'b00000000010000000000: n4579 = 5'b01011;
      20'b00000000001000000000: n4579 = 5'b01010;
      20'b00000000000100000000: n4579 = n4323;
      20'b00000000000010000000: n4579 = 5'b01000;
      20'b00000000000001000000: n4579 = n4304;
      20'b00000000000000100000: n4579 = n4292;
      20'b00000000000000010000: n4579 = n4271;
      20'b00000000000000001000: n4579 = n4236;
      20'b00000000000000000100: n4579 = n4220;
      20'b00000000000000000010: n4579 = 5'b00010;
      20'b00000000000000000001: n4579 = n4191;
      default: n4579 = dmac;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4580 = n4120;
      20'b01000000000000000000: n4580 = n4120;
      20'b00100000000000000000: n4580 = n4120;
      20'b00010000000000000000: n4580 = n4120;
      20'b00001000000000000000: n4580 = n4120;
      20'b00000100000000000000: n4580 = n4120;
      20'b00000010000000000000: n4580 = n4120;
      20'b00000001000000000000: n4580 = n4347;
      20'b00000000100000000000: n4580 = n4120;
      20'b00000000010000000000: n4580 = n4336;
      20'b00000000001000000000: n4580 = n4120;
      20'b00000000000100000000: n4580 = n4120;
      20'b00000000000010000000: n4580 = n4120;
      20'b00000000000001000000: n4580 = n4120;
      20'b00000000000000100000: n4580 = n4293;
      20'b00000000000000010000: n4580 = n4120;
      20'b00000000000000001000: n4580 = n4120;
      20'b00000000000000000100: n4580 = n4120;
      20'b00000000000000000010: n4580 = n4120;
      20'b00000000000000000001: n4580 = n4120;
      default: n4580 = n4120;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4581 = n4121;
      20'b01000000000000000000: n4581 = n4121;
      20'b00100000000000000000: n4581 = n4121;
      20'b00010000000000000000: n4581 = n4121;
      20'b00001000000000000000: n4581 = n4121;
      20'b00000100000000000000: n4581 = n4121;
      20'b00000010000000000000: n4581 = n4121;
      20'b00000001000000000000: n4581 = n4350;
      20'b00000000100000000000: n4581 = n4121;
      20'b00000000010000000000: n4581 = n4339;
      20'b00000000001000000000: n4581 = n4121;
      20'b00000000000100000000: n4581 = n4121;
      20'b00000000000010000000: n4581 = n4121;
      20'b00000000000001000000: n4581 = n4121;
      20'b00000000000000100000: n4581 = n4294;
      20'b00000000000000010000: n4581 = n4121;
      20'b00000000000000001000: n4581 = n4121;
      20'b00000000000000000100: n4581 = n4121;
      20'b00000000000000000010: n4581 = n4121;
      20'b00000000000000000001: n4581 = n4121;
      default: n4581 = n4121;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4582 = n4122;
      20'b01000000000000000000: n4582 = n4122;
      20'b00100000000000000000: n4582 = n4122;
      20'b00010000000000000000: n4582 = n4122;
      20'b00001000000000000000: n4582 = n4122;
      20'b00000100000000000000: n4582 = n4122;
      20'b00000010000000000000: n4582 = n4122;
      20'b00000001000000000000: n4582 = n4359;
      20'b00000000100000000000: n4582 = n4122;
      20'b00000000010000000000: n4582 = n4122;
      20'b00000000001000000000: n4582 = n4122;
      20'b00000000000100000000: n4582 = n4122;
      20'b00000000000010000000: n4582 = n4122;
      20'b00000000000001000000: n4582 = n4122;
      20'b00000000000000100000: n4582 = n4295;
      20'b00000000000000010000: n4582 = n4122;
      20'b00000000000000001000: n4582 = n4122;
      20'b00000000000000000100: n4582 = n4122;
      20'b00000000000000000010: n4582 = n4122;
      20'b00000000000000000001: n4582 = n4122;
      default: n4582 = n4122;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4585 = n4125;
      20'b01000000000000000000: n4585 = n4125;
      20'b00100000000000000000: n4585 = n4125;
      20'b00010000000000000000: n4585 = n4125;
      20'b00001000000000000000: n4585 = n4125;
      20'b00000100000000000000: n4585 = n4125;
      20'b00000010000000000000: n4585 = n4125;
      20'b00000001000000000000: n4585 = 1'b0;
      20'b00000000100000000000: n4585 = n4125;
      20'b00000000010000000000: n4585 = 1'b1;
      20'b00000000001000000000: n4585 = n4125;
      20'b00000000000100000000: n4585 = n4125;
      20'b00000000000010000000: n4585 = n4125;
      20'b00000000000001000000: n4585 = n4125;
      20'b00000000000000100000: n4585 = n4297;
      20'b00000000000000010000: n4585 = n4125;
      20'b00000000000000001000: n4585 = n4125;
      20'b00000000000000000100: n4585 = n4125;
      20'b00000000000000000010: n4585 = n4125;
      20'b00000000000000000001: n4585 = n4125;
      default: n4585 = n4125;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4587 = n4128;
      20'b01000000000000000000: n4587 = n4128;
      20'b00100000000000000000: n4587 = n4128;
      20'b00010000000000000000: n4587 = n4128;
      20'b00001000000000000000: n4587 = n4128;
      20'b00000100000000000000: n4587 = n4128;
      20'b00000010000000000000: n4587 = n4128;
      20'b00000001000000000000: n4587 = n4364;
      20'b00000000100000000000: n4587 = n4128;
      20'b00000000010000000000: n4587 = 1'b0;
      20'b00000000001000000000: n4587 = n4128;
      20'b00000000000100000000: n4587 = n4128;
      20'b00000000000010000000: n4587 = n4128;
      20'b00000000000001000000: n4587 = n4128;
      20'b00000000000000100000: n4587 = n4298;
      20'b00000000000000010000: n4587 = n4128;
      20'b00000000000000001000: n4587 = n4128;
      20'b00000000000000000100: n4587 = n4128;
      20'b00000000000000000010: n4587 = n4128;
      20'b00000000000000000001: n4587 = n4128;
      default: n4587 = n4128;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4589 = n4131;
      20'b01000000000000000000: n4589 = n4131;
      20'b00100000000000000000: n4589 = n4131;
      20'b00010000000000000000: n4589 = n4131;
      20'b00001000000000000000: n4589 = n4131;
      20'b00000100000000000000: n4589 = n4131;
      20'b00000010000000000000: n4589 = n4131;
      20'b00000001000000000000: n4589 = n4367;
      20'b00000000100000000000: n4589 = n4131;
      20'b00000000010000000000: n4589 = 1'b0;
      20'b00000000001000000000: n4589 = n4131;
      20'b00000000000100000000: n4589 = n4131;
      20'b00000000000010000000: n4589 = n4131;
      20'b00000000000001000000: n4589 = n4131;
      20'b00000000000000100000: n4589 = n4299;
      20'b00000000000000010000: n4589 = n4131;
      20'b00000000000000001000: n4589 = n4131;
      20'b00000000000000000100: n4589 = n4131;
      20'b00000000000000000010: n4589 = n4131;
      20'b00000000000000000001: n4589 = n4131;
      default: n4589 = n4131;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4590 = n4165;
      20'b01000000000000000000: n4590 = n4165;
      20'b00100000000000000000: n4590 = n4486;
      20'b00010000000000000000: n4590 = n4165;
      20'b00001000000000000000: n4590 = n4165;
      20'b00000100000000000000: n4590 = n4165;
      20'b00000010000000000000: n4590 = n4379;
      20'b00000001000000000000: n4590 = n4165;
      20'b00000000100000000000: n4590 = n4165;
      20'b00000000010000000000: n4590 = n4165;
      20'b00000000001000000000: n4590 = n4165;
      20'b00000000000100000000: n4590 = n4165;
      20'b00000000000010000000: n4590 = n4308;
      20'b00000000000001000000: n4590 = n4165;
      20'b00000000000000100000: n4590 = n4165;
      20'b00000000000000010000: n4590 = n4165;
      20'b00000000000000001000: n4590 = n4165;
      20'b00000000000000000100: n4590 = n4165;
      20'b00000000000000000010: n4590 = n4165;
      20'b00000000000000000001: n4590 = n4165;
      default: n4590 = n4165;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4591 = dt_dmav_data;
      20'b01000000000000000000: n4591 = dt_dmav_data;
      20'b00100000000000000000: n4591 = n4435;
      20'b00010000000000000000: n4591 = dt_dmav_data;
      20'b00001000000000000000: n4591 = dt_dmav_data;
      20'b00000100000000000000: n4591 = dt_dmav_data;
      20'b00000010000000000000: n4591 = dt_dmav_data;
      20'b00000001000000000000: n4591 = dt_dmav_data;
      20'b00000000100000000000: n4591 = dt_dmav_data;
      20'b00000000010000000000: n4591 = dt_dmav_data;
      20'b00000000001000000000: n4591 = dt_dmav_data;
      20'b00000000000100000000: n4591 = dt_dmav_data;
      20'b00000000000010000000: n4591 = dt_dmav_data;
      20'b00000000000001000000: n4591 = dt_dmav_data;
      20'b00000000000000100000: n4591 = dt_dmav_data;
      20'b00000000000000010000: n4591 = dt_dmav_data;
      20'b00000000000000001000: n4591 = dt_dmav_data;
      20'b00000000000000000100: n4591 = dt_dmav_data;
      20'b00000000000000000010: n4591 = dt_dmav_data;
      20'b00000000000000000001: n4591 = dt_dmav_data;
      default: n4591 = dt_dmav_data;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4592 = ff_vbus_addr;
      20'b01000000000000000000: n4592 = n4519;
      20'b00100000000000000000: n4592 = ff_vbus_addr;
      20'b00010000000000000000: n4592 = n4417;
      20'b00001000000000000000: n4592 = ff_vbus_addr;
      20'b00000100000000000000: n4592 = ff_vbus_addr;
      20'b00000010000000000000: n4592 = ff_vbus_addr;
      20'b00000001000000000000: n4592 = ff_vbus_addr;
      20'b00000000100000000000: n4592 = ff_vbus_addr;
      20'b00000000010000000000: n4592 = ff_vbus_addr;
      20'b00000000001000000000: n4592 = ff_vbus_addr;
      20'b00000000000100000000: n4592 = ff_vbus_addr;
      20'b00000000000010000000: n4592 = ff_vbus_addr;
      20'b00000000000001000000: n4592 = ff_vbus_addr;
      20'b00000000000000100000: n4592 = ff_vbus_addr;
      20'b00000000000000010000: n4592 = ff_vbus_addr;
      20'b00000000000000001000: n4592 = ff_vbus_addr;
      20'b00000000000000000100: n4592 = ff_vbus_addr;
      20'b00000000000000000010: n4592 = ff_vbus_addr;
      20'b00000000000000000001: n4592 = ff_vbus_addr;
      default: n4592 = ff_vbus_addr;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4593 = ff_vbus_sel;
      20'b01000000000000000000: n4593 = n4520;
      20'b00100000000000000000: n4593 = n4499;
      20'b00010000000000000000: n4593 = n4419;
      20'b00001000000000000000: n4593 = ff_vbus_sel;
      20'b00000100000000000000: n4593 = ff_vbus_sel;
      20'b00000010000000000000: n4593 = ff_vbus_sel;
      20'b00000001000000000000: n4593 = ff_vbus_sel;
      20'b00000000100000000000: n4593 = ff_vbus_sel;
      20'b00000000010000000000: n4593 = ff_vbus_sel;
      20'b00000000001000000000: n4593 = ff_vbus_sel;
      20'b00000000000100000000: n4593 = ff_vbus_sel;
      20'b00000000000010000000: n4593 = ff_vbus_sel;
      20'b00000000000001000000: n4593 = ff_vbus_sel;
      20'b00000000000000100000: n4593 = ff_vbus_sel;
      20'b00000000000000010000: n4593 = ff_vbus_sel;
      20'b00000000000000001000: n4593 = ff_vbus_sel;
      20'b00000000000000000100: n4593 = ff_vbus_sel;
      20'b00000000000000000010: n4593 = ff_vbus_sel;
      20'b00000000000000000001: n4593 = ff_vbus_sel;
      default: n4593 = ff_vbus_sel;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4594 = n4532;
      20'b01000000000000000000: n4594 = n3844;
      20'b00100000000000000000: n4594 = n3844;
      20'b00010000000000000000: n4594 = n3844;
      20'b00001000000000000000: n4594 = n3844;
      20'b00000100000000000000: n4594 = n3844;
      20'b00000010000000000000: n4594 = n3844;
      20'b00000001000000000000: n4594 = n3844;
      20'b00000000100000000000: n4594 = n3844;
      20'b00000000010000000000: n4594 = n3844;
      20'b00000000001000000000: n4594 = n3844;
      20'b00000000000100000000: n4594 = n3844;
      20'b00000000000010000000: n4594 = n3844;
      20'b00000000000001000000: n4594 = n3844;
      20'b00000000000000100000: n4594 = n3844;
      20'b00000000000000010000: n4594 = n3844;
      20'b00000000000000001000: n4594 = n3844;
      20'b00000000000000000100: n4594 = n3844;
      20'b00000000000000000010: n4594 = n3844;
      20'b00000000000000000001: n4594 = n3844;
      default: n4594 = n3844;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4595 = n3845;
      20'b01000000000000000000: n4595 = n3845;
      20'b00100000000000000000: n4595 = n3845;
      20'b00010000000000000000: n4595 = n3845;
      20'b00001000000000000000: n4595 = n3845;
      20'b00000100000000000000: n4595 = n3845;
      20'b00000010000000000000: n4595 = n3845;
      20'b00000001000000000000: n4595 = n3845;
      20'b00000000100000000000: n4595 = n3845;
      20'b00000000010000000000: n4595 = n3845;
      20'b00000000001000000000: n4595 = n3845;
      20'b00000000000100000000: n4595 = n4325;
      20'b00000000000010000000: n4595 = n3845;
      20'b00000000000001000000: n4595 = n3845;
      20'b00000000000000100000: n4595 = n3845;
      20'b00000000000000010000: n4595 = n3845;
      20'b00000000000000001000: n4595 = n3845;
      20'b00000000000000000100: n4595 = n3845;
      20'b00000000000000000010: n4595 = n3845;
      20'b00000000000000000001: n4595 = n3845;
      default: n4595 = n3845;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4596 = n3846;
      20'b01000000000000000000: n4596 = n3846;
      20'b00100000000000000000: n4596 = n3846;
      20'b00010000000000000000: n4596 = n3846;
      20'b00001000000000000000: n4596 = n3846;
      20'b00000100000000000000: n4596 = n4394;
      20'b00000010000000000000: n4596 = n3846;
      20'b00000001000000000000: n4596 = n3846;
      20'b00000000100000000000: n4596 = n3846;
      20'b00000000010000000000: n4596 = n3846;
      20'b00000000001000000000: n4596 = n3846;
      20'b00000000000100000000: n4596 = n3846;
      20'b00000000000010000000: n4596 = n3846;
      20'b00000000000001000000: n4596 = n3846;
      20'b00000000000000100000: n4596 = n3846;
      20'b00000000000000010000: n4596 = n3846;
      20'b00000000000000001000: n4596 = n3846;
      20'b00000000000000000100: n4596 = n3846;
      20'b00000000000000000010: n4596 = n3846;
      20'b00000000000000000001: n4596 = n3846;
      default: n4596 = n3846;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4597 = dma_length;
      20'b01000000000000000000: n4597 = dma_length;
      20'b00100000000000000000: n4597 = n4487;
      20'b00010000000000000000: n4597 = dma_length;
      20'b00001000000000000000: n4597 = n4399;
      20'b00000100000000000000: n4597 = dma_length;
      20'b00000010000000000000: n4597 = n4380;
      20'b00000001000000000000: n4597 = dma_length;
      20'b00000000100000000000: n4597 = dma_length;
      20'b00000000010000000000: n4597 = dma_length;
      20'b00000000001000000000: n4597 = n4330;
      20'b00000000000100000000: n4597 = dma_length;
      20'b00000000000010000000: n4597 = n4312;
      20'b00000000000001000000: n4597 = dma_length;
      20'b00000000000000100000: n4597 = dma_length;
      20'b00000000000000010000: n4597 = dma_length;
      20'b00000000000000001000: n4597 = dma_length;
      20'b00000000000000000100: n4597 = dma_length;
      20'b00000000000000000010: n4597 = n4199;
      20'b00000000000000000001: n4597 = dma_length;
      default: n4597 = dma_length;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4598 = dma_source;
      20'b01000000000000000000: n4598 = dma_source;
      20'b00100000000000000000: n4598 = n4488;
      20'b00010000000000000000: n4598 = dma_source;
      20'b00001000000000000000: n4598 = n4402;
      20'b00000100000000000000: n4598 = dma_source;
      20'b00000010000000000000: n4598 = n4381;
      20'b00000001000000000000: n4598 = dma_source;
      20'b00000000100000000000: n4598 = dma_source;
      20'b00000000010000000000: n4598 = dma_source;
      20'b00000000001000000000: n4598 = n4333;
      20'b00000000000100000000: n4598 = dma_source;
      20'b00000000000010000000: n4598 = n4310;
      20'b00000000000001000000: n4598 = dma_source;
      20'b00000000000000100000: n4598 = dma_source;
      20'b00000000000000010000: n4598 = dma_source;
      20'b00000000000000001000: n4598 = dma_source;
      20'b00000000000000000100: n4598 = dma_source;
      20'b00000000000000000010: n4598 = n4196;
      20'b00000000000000000001: n4598 = dma_source;
      default: n4598 = dma_source;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4600 = n4537;
      20'b01000000000000000000: n4600 = n4522;
      20'b00100000000000000000: n4600 = dma_vbus_timer;
      20'b00010000000000000000: n4600 = n4429;
      20'b00001000000000000000: n4600 = 2'b10;
      20'b00000100000000000000: n4600 = dma_vbus_timer;
      20'b00000010000000000000: n4600 = dma_vbus_timer;
      20'b00000001000000000000: n4600 = dma_vbus_timer;
      20'b00000000100000000000: n4600 = dma_vbus_timer;
      20'b00000000010000000000: n4600 = dma_vbus_timer;
      20'b00000000001000000000: n4600 = dma_vbus_timer;
      20'b00000000000100000000: n4600 = dma_vbus_timer;
      20'b00000000000010000000: n4600 = dma_vbus_timer;
      20'b00000000000001000000: n4600 = dma_vbus_timer;
      20'b00000000000000100000: n4600 = dma_vbus_timer;
      20'b00000000000000010000: n4600 = dma_vbus_timer;
      20'b00000000000000001000: n4600 = dma_vbus_timer;
      20'b00000000000000000100: n4600 = dma_vbus_timer;
      20'b00000000000000000010: n4600 = dma_vbus_timer;
      20'b00000000000000000001: n4600 = dma_vbus_timer;
      default: n4600 = dma_vbus_timer;
    endcase
  /*# vdp:3257:17 */
  always @*
    case (n4541)
      20'b10000000000000000000: n4601 = n4534;
      20'b01000000000000000000: n4601 = bgack_n_reg;
      20'b00100000000000000000: n4601 = bgack_n_reg;
      20'b00010000000000000000: n4601 = n4409;
      20'b00001000000000000000: n4601 = bgack_n_reg;
      20'b00000100000000000000: n4601 = bgack_n_reg;
      20'b00000010000000000000: n4601 = bgack_n_reg;
      20'b00000001000000000000: n4601 = bgack_n_reg;
      20'b00000000100000000000: n4601 = bgack_n_reg;
      20'b00000000010000000000: n4601 = bgack_n_reg;
      20'b00000000001000000000: n4601 = bgack_n_reg;
      20'b00000000000100000000: n4601 = bgack_n_reg;
      20'b00000000000010000000: n4601 = bgack_n_reg;
      20'b00000000000001000000: n4601 = bgack_n_reg;
      20'b00000000000000100000: n4601 = bgack_n_reg;
      20'b00000000000000010000: n4601 = bgack_n_reg;
      20'b00000000000000001000: n4601 = bgack_n_reg;
      20'b00000000000000000100: n4601 = bgack_n_reg;
      20'b00000000000000000010: n4601 = bgack_n_reg;
      20'b00000000000000000001: n4601 = bgack_n_reg;
      default: n4601 = bgack_n_reg;
    endcase
  /*# vdp:2915:9 */
  assign n4614 = {n4566, n4561, n4559, n4557, n4555, n4563};
  /*# vdp:2915:9 */
  assign n4640 = {n4161, n4157, n4153, n4149, n4145, n4141, n4137};
  /*# vdp:3587:18 */
  assign n4744 = ~RST_N;
  /*# vdp:3594:29 */
  assign n4746 = ~intack_d;
  /*# vdp:3594:35 */
  assign n4747 = INTACK & n4746;
  /*# vdp:3599:25 */
  assign n4749 = exint_ff ? 1'b0 : exint_pending;
  /*# vdp:3597:25 */
  assign n4750 = hint_ff ? exint_pending : n4749;
  /*# vdp:3597:25 */
  assign n4752 = hint_ff ? 1'b0 : hint_pending;
  /*# vdp:3595:25 */
  assign n4753 = vint_tg68_ff ? exint_pending : n4750;
  /*# vdp:3595:25 */
  assign n4754 = vint_tg68_ff ? hint_pending : n4752;
  /*# vdp:3594:17 */
  assign n4756 = n4759 ? 1'b0 : vint_tg68_pending;
  /*# vdp:3594:17 */
  assign n4757 = n4747 ? n4753 : exint_pending;
  /*# vdp:3594:17 */
  assign n4758 = n4747 ? n4754 : hint_pending;
  /*# vdp:3594:17 */
  assign n4759 = vint_tg68_ff & n4747;
  /*# vdp:3603:17 */
  assign n4761 = exint_pending_set ? 1'b1 : n4757;
  /*# vdp:3606:17 */
  assign n4763 = hint_pending_set ? 1'b1 : n4758;
  /*# vdp:3609:17 */
  assign n4765 = vint_tg68_pending_set ? 1'b1 : n4756;
  /*# vdp:3619:18 */
  assign n4780 = ~RST_N;
  /*# vdp:3622:40 */
  assign n4782 = ie2 & exint_pending;
  /*# vdp:3622:17 */
  assign n4785 = n4782 ? 1'b1 : 1'b0;
  /*# vdp:3634:18 */
  assign n4792 = ~RST_N;
  /*# vdp:3637:39 */
  assign n4794 = ie1 & hint_pending;
  /*# vdp:3637:17 */
  assign n4797 = n4794 ? 1'b1 : 1'b0;
  /*# vdp:3649:18 */
  assign n4804 = ~RST_N;
  /*# vdp:3652:44 */
  assign n4806 = ie0 & vint_tg68_pending;
  /*# vdp:3652:17 */
  assign n4809 = n4806 ? 1'b1 : 1'b0;
  /*# vdp:3664:18 */
  assign n4816 = ~RST_N;
  /*# vdp:3669:17 */
  assign n4819 = vint_t80_clr ? 1'b0 : vint_t80_ff;
  /*# vdp:3667:17 */
  assign n4821 = vint_t80_set ? 1'b1 : n4819;
  /*# vdp:3678:18 */
  assign n4828 = ~RST_N;
  /*# vdp:3683:17 */
  assign n4831 = scol_clr ? 1'b0 : scol;
  /*# vdp:3681:17 */
  assign n4833 = scol_set ? 1'b1 : n4831;
  /*# vdp:3692:18 */
  assign n4840 = ~RST_N;
  /*# vdp:3697:17 */
  assign n4843 = sovr_clr ? 1'b0 : sovr;
  /*# vdp:3695:17 */
  assign n4845 = sovr_set ? 1'b1 : n4843;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4859 <= 1'b1;
    else
      n4859 <= n4542;
  /*# vdp:2802:9 */
  always @(posedge CLK)
    n4860 <= n3479;
  /*# vdp:2802:9 */
  assign n4861 = n3481 ? n3453 : n4862;
  /*# vdp:2802:9 */
  always @(posedge CLK)
    n4862 <= n4861;
  /*# vdp:2802:9 */
  assign n4863 = n3445 ? n3475 : n4864;
  /*# vdp:2802:9 */
  always @(posedge CLK)
    n4864 <= n4863;
  /*# vdp:2802:9 */
  assign n4865 = n3445 ? n3476 : n4866;
  /*# vdp:2802:9 */
  always @(posedge CLK)
    n4866 <= n4865;
  /*# vdp:2756:3 */
  always @(posedge CLK)
    n4867 <= ff_hs;
  /*# vdp:2756:3 */
  always @(posedge CLK)
    n4868 <= n3423;
  /*# vdp:2585:9 */
  always @(posedge CLK)
    n4869 <= n3326;
  /*# vdp:126:8 */
  assign n4870 = ~n257;
  /*# vdp:126:8 */
  assign n4871 = n322 & n4870;
  /*# vdp:999:9 */
  assign n4872 = n4871 ? vram32_a_next : vram32_a_reg;
  /*# vdp:999:9 */
  always @(posedge CLK)
    n4873 <= n4872;
  /*# vdp:999:9 */
  assign n4874 = n323 ? n272 : vram32_req_reg;
  /*# vdp:999:9 */
  always @(posedge CLK or posedge n257)
    if (n257)
      n4875 <= 1'b0;
    else
      n4875 <= n4874;
  /*# vdp:133:8 */
  assign n4876 = ~n3510;
  /*# vdp:2915:9 */
  assign n4877 = n4876 ? n4543 : cram_addr_a;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4878 <= n4877;
  /*# vdp:2585:9 */
  always @(posedge CLK)
    n4879 <= n3327;
  /*# vdp:135:8 */
  assign n4880 = ~n3510;
  /*# vdp:2915:9 */
  assign n4881 = n4880 ? n4544 : cram_d_a;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4882 <= n4881;
  /*# vdp:136:8 */
  assign n4883 = ~n3510;
  /*# vdp:2915:9 */
  assign n4884 = n4883 ? n4545 : cram_we_a;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4885 <= n4884;
  /*# vdp:142:8 */
  assign n4886 = ~n3510;
  /*# vdp:2915:9 */
  assign n4887 = n4886 ? n4546 : vsram0_addr_a;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4888 <= n4887;
  /*# vdp:143:8 */
  assign n4889 = ~n985;
  /*# vdp:1388:9 */
  assign n4890 = n4889 ? n1436 : vsram0_addr_b;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n4891 <= n4890;
  /*# vdp:144:8 */
  assign n4892 = ~n3510;
  /*# vdp:2915:9 */
  assign n4893 = n4892 ? n4547 : vsram0_d_a;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4894 <= n4893;
  /*# vdp:145:8 */
  assign n4895 = ~n3510;
  /*# vdp:2915:9 */
  assign n4896 = n4895 ? n4549 : vsram0_we_a;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4897 <= n4896;
  /*# vdp:150:8 */
  assign n4898 = ~n3510;
  /*# vdp:2915:9 */
  assign n4899 = n4898 ? n4550 : vsram1_addr_a;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4900 <= n4899;
  /*# vdp:151:8 */
  assign n4901 = ~n481;
  /*# vdp:1108:9 */
  assign n4902 = n4901 ? n847 : vsram1_addr_b;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n4903 <= n4902;
  /*# vdp:152:8 */
  assign n4904 = ~n3510;
  /*# vdp:2915:9 */
  assign n4905 = n4904 ? n4551 : vsram1_d_a;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4906 <= n4905;
  /*# vdp:153:8 */
  assign n4907 = ~n3510;
  /*# vdp:2915:9 */
  assign n4908 = n4907 ? n4553 : vsram1_we_a;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4909 <= n4908;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4910 <= 1'b1;
    else
      n4910 <= n3823;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4911 <= 16'b1111111111111111;
    else
      n4911 <= n3824;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4912 <= 256'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n4912 <= n4614;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4913 <= 1'b0;
    else
      n4913 <= n3826;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4914 <= 6'b000000;
    else
      n4914 <= n3827;
  /*# vdp:170:8 */
  assign n4915 = ~n3510;
  /*# vdp:2915:9 */
  assign n4916 = n4915 ? n4567 : fifo_addr;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4917 <= n4916;
  /*# vdp:172:8 */
  assign n4918 = ~n3510;
  /*# vdp:2915:9 */
  assign n4919 = n4918 ? n4568 : fifo_data;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4920 <= n4919;
  /*# vdp:174:8 */
  assign n4921 = ~n3510;
  /*# vdp:2915:9 */
  assign n4922 = n4921 ? n4569 : fifo_code;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4923 <= n4922;
  /*# vdp:176:8 */
  assign n4924 = ~n3510;
  /*# vdp:2915:9 */
  assign n4925 = n4924 ? n4570 : fifo_delay;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4926 <= n4925;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4927 <= 2'b00;
    else
      n4927 <= n4571;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4928 <= 2'b00;
    else
      n4928 <= n4105;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4929 <= 3'b000;
    else
      n4929 <= n4572;
  /*# vdp:2915:9 */
  assign n4930 = slot_en ? n3854 : refresh_flag;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4931 <= 1'b0;
    else
      n4931 <= n4930;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4932 <= 1'b0;
    else
      n4932 <= n2850;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4933 <= 1'b0;
    else
      n4933 <= n2853;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4934 <= 1'b0;
    else
      n4934 <= n4107;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4935 <= 1'b0;
    else
      n4935 <= n2856;
  /*# vdp:2336:9 */
  assign n4936 = n2642 ? n2748 : in_hbl;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4937 <= 1'b0;
    else
      n4937 <= n4936;
  /*# vdp:2336:9 */
  assign n4938 = n2642 ? n2753 : m_hbl;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4939 <= 1'b0;
    else
      n4939 <= n4938;
  /*# vdp:2336:9 */
  assign n4940 = n2860 ? n2739 : in_vbl;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4941 <= 1'b1;
    else
      n4941 <= n4940;
  /*# vdp:2336:9 */
  assign n4942 = n2861 ? n2727 : vbl_area;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4943 <= 1'b1;
    else
      n4943 <= n4942;
  /*# vdp:3694:9 */
  always @(posedge CLK or posedge n4840)
    if (n4840)
      n4944 <= 1'b0;
    else
      n4944 <= n4845;
  /*# vdp:1995:9 */
  always @(posedge CLK or posedge n1958)
    if (n1958)
      n4945 <= 1'b0;
    else
      n4945 <= n2302;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4946 <= 1'b0;
    else
      n4946 <= n3835;
  /*# vdp:3680:9 */
  always @(posedge CLK or posedge n4828)
    if (n4828)
      n4947 <= 1'b0;
    else
      n4947 <= n4833;
  /*# vdp:1995:9 */
  always @(posedge CLK or posedge n1958)
    if (n1958)
      n4948 <= 1'b0;
    else
      n4948 <= n2305;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4949 <= 1'b0;
    else
      n4949 <= n3838;
  /*# vdp:3591:9 */
  always @(posedge CLK or posedge n4744)
    if (n4744)
      n4950 <= 1'b0;
    else
      n4950 <= n4761;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4951 <= 1'b0;
    else
      n4951 <= n2582;
  /*# vdp:3621:9 */
  always @(posedge CLK or posedge n4780)
    if (n4780)
      n4952 <= 1'b0;
    else
      n4952 <= n4785;
  /*# vdp:210:8 */
  assign n4953 = ~n2572;
  /*# vdp:210:8 */
  assign n4954 = n2862 & n4953;
  /*# vdp:2336:9 */
  assign n4955 = n4954 ? n2682 : hint_count;
  /*# vdp:2336:9 */
  always @(posedge CLK)
    n4956 <= n4955;
  /*# vdp:2336:9 */
  assign n4957 = n2863 ? n2672 : hint_en;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4958 <= 1'b0;
    else
      n4958 <= n4957;
  /*# vdp:3591:9 */
  always @(posedge CLK or posedge n4744)
    if (n4744)
      n4959 <= 1'b0;
    else
      n4959 <= n4763;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4960 <= 1'b0;
    else
      n4960 <= n2865;
  /*# vdp:3636:9 */
  always @(posedge CLK or posedge n4792)
    if (n4792)
      n4961 <= 1'b0;
    else
      n4961 <= n4797;
  /*# vdp:3591:9 */
  always @(posedge CLK or posedge n4744)
    if (n4744)
      n4962 <= 1'b0;
    else
      n4962 <= n4765;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4963 <= 1'b0;
    else
      n4963 <= n2868;
  /*# vdp:3651:9 */
  always @(posedge CLK or posedge n4804)
    if (n4804)
      n4964 <= 1'b0;
    else
      n4964 <= n4809;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4965 <= 1'b0;
    else
      n4965 <= n2871;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n4966 <= 1'b0;
    else
      n4966 <= n2905;
  /*# vdp:3666:9 */
  always @(posedge CLK or posedge n4816)
    if (n4816)
      n4967 <= 1'b0;
    else
      n4967 <= n4821;
  /*# vdp:223:8 */
  assign n4968 = ~n2572;
  /*# vdp:2336:9 */
  assign n4969 = n4968 ? n2907 : vint_t80_wait;
  /*# vdp:2336:9 */
  always @(posedge CLK)
    n4970 <= n4969;
  /*# vdp:225:8 */
  assign n4971 = ~n4744;
  /*# vdp:3591:9 */
  assign n4972 = n4971 ? INTACK : intack_d;
  /*# vdp:3591:9 */
  always @(posedge CLK)
    n4973 <= n4972;
  /*# vdp:244:8 */
  assign n4974 = ~n985;
  /*# vdp:1388:9 */
  assign n4975 = n4974 ? n1437 : whp_latch;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n4976 <= n4975;
  /*# vdp:246:8 */
  assign n4977 = ~n985;
  /*# vdp:1388:9 */
  assign n4978 = n4977 ? n1438 : wrigt_latch;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n4979 <= n4978;
  /*# vdp:255:8 */
  assign n4980 = ~n2572;
  /*# vdp:2336:9 */
  assign n4981 = n4980 ? HL : old_hl;
  /*# vdp:2336:9 */
  always @(posedge CLK)
    n4982 <= n4981;
  /*# vdp:266:8 */
  assign n4983 = ~n2572;
  /*# vdp:2336:9 */
  assign n4984 = n4983 ? n2590 : hv;
  /*# vdp:2336:9 */
  always @(posedge CLK)
    n4985 <= n4984;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4986 <= 16'b0000000000000000;
    else
      n4986 <= n3840;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4987 <= 4'b0000;
    else
      n4987 <= n4119;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4988 <= 5'b00000;
    else
      n4988 <= n4579;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n4989 <= 1'b0;
    else
      n4989 <= n4580;
  /*# vdp:326:8 */
  assign n4990 = ~n1572;
  /*# vdp:1713:9 */
  assign n4991 = n4990 ? dt_vram_sel : dt_vram_sel_d;
  /*# vdp:1713:9 */
  always @(posedge CLK)
    n4992 <= n4991;
  /*# vdp:327:8 */
  assign n4993 = ~n3510;
  /*# vdp:2915:9 */
  assign n4994 = n4993 ? n4581 : dt_vram_addr;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4995 <= n4994;
  /*# vdp:328:8 */
  assign n4996 = ~n3510;
  /*# vdp:2915:9 */
  assign n4997 = n4996 ? n4582 : dt_vram_di;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n4998 <= n4997;
  /*# vdp:330:8 */
  assign n4999 = ~n3510;
  /*# vdp:2915:9 */
  assign n5000 = n4999 ? n4585 : dt_vram_rnw;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n5001 <= n5000;
  /*# vdp:331:8 */
  assign n5002 = ~n3510;
  /*# vdp:2915:9 */
  assign n5003 = n5002 ? n4587 : dt_vram_uds_n;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n5004 <= n5003;
  /*# vdp:332:8 */
  assign n5005 = ~n3510;
  /*# vdp:2915:9 */
  assign n5006 = n5005 ? n4589 : dt_vram_lds_n;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n5007 <= n5006;
  /*# vdp:334:8 */
  assign n5008 = ~n3510;
  /*# vdp:2915:9 */
  assign n5009 = n5008 ? n4132 : dt_wr_addr;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n5010 <= n5009;
  /*# vdp:335:8 */
  assign n5011 = ~n3510;
  /*# vdp:2915:9 */
  assign n5012 = n5011 ? n4133 : dt_wr_data;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n5013 <= n5012;
  /*# vdp:337:8 */
  assign n5014 = ~n3510;
  /*# vdp:2915:9 */
  assign n5015 = n5014 ? n4640 : dt_rd_data;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n5016 <= n5015;
  /*# vdp:338:8 */
  assign n5017 = ~n3510;
  /*# vdp:2915:9 */
  assign n5018 = n5017 ? n3841 : dt_rd_code;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n5019 <= n5018;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5020 <= 1'b0;
    else
      n5020 <= n3842;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5021 <= 1'b1;
    else
      n5021 <= n4164;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5022 <= 17'b00000000000000000;
    else
      n5022 <= n4590;
  /*# vdp:344:8 */
  assign n5023 = ~n3510;
  /*# vdp:344:8 */
  assign n5024 = n4168 & n5023;
  /*# vdp:2915:9 */
  assign n5025 = n5024 ? n4181 : dt_dmaf_data;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n5026 <= n5025;
  /*# vdp:345:8 */
  assign n5027 = ~n3510;
  /*# vdp:2915:9 */
  assign n5028 = n5027 ? n4591 : dt_dmav_data;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n5029 <= n5028;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5030 <= 1'b0;
    else
      n5030 <= n4184;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5031 <= 23'b00000000000000000000000;
    else
      n5031 <= n4592;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5032 <= 1'b0;
    else
      n5032 <= n4593;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5033 <= 1'b0;
    else
      n5033 <= n4594;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5034 <= 1'b0;
    else
      n5034 <= n4595;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5035 <= 1'b0;
    else
      n5035 <= n4596;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5036 <= 16'b0000000000000000;
    else
      n5036 <= n4597;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5037 <= 16'b0000000000000000;
    else
      n5037 <= n4598;
  /*# vdp:358:8 */
  assign n5038 = ~n3510;
  /*# vdp:2915:9 */
  assign n5039 = n5038 ? n4600 : dma_vbus_timer;
  /*# vdp:2915:9 */
  always @(posedge CLK)
    n5040 <= n5039;
  /*# vdp:2915:9 */
  always @(posedge CLK or posedge n3510)
    if (n3510)
      n5041 <= 1'b1;
    else
      n5041 <= n4601;
  /*# vdp:2336:9 */
  assign n5042 = n2874 ? n2703 : v_active;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n5043 <= 1'b0;
    else
      n5043 <= n5042;
  /*# vdp:2336:9 */
  assign n5044 = n2875 ? n2721 : v_active_disp;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n5045 <= 1'b0;
    else
      n5045 <= n5044;
  /*# vdp:2336:9 */
  assign n5046 = n2876 ? n2705 : pre_v_active;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n5047 <= 1'b0;
    else
      n5047 <= n5046;
  /*# vdp:2336:9 */
  assign n5048 = n2877 ? n2757 : field;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n5049 <= 1'b0;
    else
      n5049 <= n5048;
  /*# vdp:373:8 */
  assign n5050 = ~n2572;
  /*# vdp:373:8 */
  assign n5051 = n2878 & n5050;
  /*# vdp:2336:9 */
  assign n5052 = n5051 ? field : field_latch;
  /*# vdp:2336:9 */
  always @(posedge CLK)
    n5053 <= n5052;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n5054 <= 4'b0000;
    else
      n5054 <= n2880;
  /*# vdp:2336:9 */
  assign n5055 = n2642 ? n2649 : hv_hcnt;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n5056 <= 9'b000000000;
    else
      n5056 <= n5055;
  /*# vdp:2336:9 */
  assign n5057 = n2882 ? n2660 : hv_vcnt;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n5058 <= 9'b111100101;
    else
      n5058 <= n5057;
  /*# vdp:2802:9 */
  assign n5059 = n3484 ? n3455 : v30_r;
  /*# vdp:2802:9 */
  always @(posedge CLK)
    n5060 <= n5059;
  /*# vdp:999:9 */
  assign n5061 = n324 ? vmc32_next : vmc32;
  /*# vdp:999:9 */
  always @(posedge CLK or posedge n257)
    if (n257)
      n5062 <= 3'b000;
    else
      n5062 <= n5061;
  /*# vdp:999:9 */
  assign n5063 = n268 ? n313 : ram_req_progress;
  /*# vdp:999:9 */
  always @(posedge CLK or posedge n257)
    if (n257)
      n5064 <= 1'b0;
    else
      n5064 <= n5063;
  /*# vdp:427:8 */
  assign n5065 = ~n396;
  /*# vdp:427:8 */
  assign n5066 = n402 & n5065;
  /*# vdp:1060:9 */
  assign n5067 = n5066 ? n427 : hsc_vram_addr;
  /*# vdp:1060:9 */
  always @(posedge CLK)
    n5068 <= n5067;
  /*# vdp:429:8 */
  assign n5069 = ~n257;
  /*# vdp:429:8 */
  assign n5070 = n268 & n5069;
  /*# vdp:999:9 */
  assign n5071 = n5070 ? n314 : hsc_vram32_do_reg;
  /*# vdp:999:9 */
  always @(posedge CLK)
    n5072 <= n5071;
  /*# vdp:1060:9 */
  always @(posedge CLK or posedge n396)
    if (n396)
      n5073 <= 1'b0;
    else
      n5073 <= n432;
  /*# vdp:1108:9 */
  always @(posedge CLK or posedge n481)
    if (n481)
      n5074 <= 4'b1001;
    else
      n5074 <= n854;
  /*# vdp:455:8 */
  assign n5075 = ~n481;
  /*# vdp:1108:9 */
  assign n5076 = n5075 ? n856 : bgb_colinfo_addr_a;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5077 <= n5076;
  /*# vdp:2585:9 */
  always @(posedge CLK)
    n5078 <= n3329;
  /*# vdp:457:8 */
  assign n5079 = ~n481;
  /*# vdp:1108:9 */
  assign n5080 = n5079 ? n857 : bgb_colinfo_d_a;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5081 <= n5080;
  /*# vdp:458:8 */
  assign n5082 = ~n481;
  /*# vdp:1108:9 */
  assign n5083 = n5082 ? n862 : bgb_colinfo_we_a;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5084 <= n5083;
  /*# vdp:463:8 */
  assign n5085 = ~n481;
  /*# vdp:1108:9 */
  assign n5086 = n5085 ? n863 : bgb_x;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5087 <= n5086;
  /*# vdp:464:8 */
  assign n5088 = ~n481;
  /*# vdp:1108:9 */
  assign n5089 = n5088 ? n864 : bgb_pos;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5090 <= n5089;
  /*# vdp:465:8 */
  assign n5091 = ~n481;
  /*# vdp:1108:9 */
  assign n5092 = n5091 ? n866 : bgb_col;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5093 <= n5092;
  /*# vdp:466:8 */
  assign n5094 = ~n481;
  /*# vdp:1108:9 */
  assign n5095 = n5094 ? n867 : bgb_y;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5096 <= n5095;
  /*# vdp:467:8 */
  assign n5097 = ~n481;
  /*# vdp:1108:9 */
  assign n5098 = n5097 ? n868 : t_bgb_pri;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5099 <= n5098;
  /*# vdp:468:8 */
  assign n5100 = ~n481;
  /*# vdp:1108:9 */
  assign n5101 = n5100 ? n869 : t_bgb_pal;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5102 <= n5101;
  /*# vdp:471:8 */
  assign n5103 = ~n481;
  /*# vdp:1108:9 */
  assign n5104 = n5103 ? n870 : bgb_hf;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5105 <= n5104;
  /*# vdp:477:8 */
  assign n5106 = ~n481;
  /*# vdp:1108:9 */
  assign n5107 = n5106 ? n871 : bgb_nametable_items;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5108 <= n5107;
  /*# vdp:478:8 */
  assign n5109 = ~n481;
  /*# vdp:1108:9 */
  assign n5110 = n5109 ? n872 : bgb_vram_addr;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5111 <= n5110;
  /*# vdp:480:8 */
  assign n5112 = ~n257;
  /*# vdp:480:8 */
  assign n5113 = n268 & n5112;
  /*# vdp:999:9 */
  assign n5114 = n5113 ? n315 : bgb_vram32_do_reg;
  /*# vdp:999:9 */
  always @(posedge CLK)
    n5115 <= n5114;
  /*# vdp:999:9 */
  always @(posedge CLK or posedge n257)
    if (n257)
      n5116 <= 1'b0;
    else
      n5116 <= n328;
  /*# vdp:1108:9 */
  always @(posedge CLK or posedge n481)
    if (n481)
      n5117 <= 1'b0;
    else
      n5117 <= n875;
  /*# vdp:484:8 */
  assign n5118 = ~n481;
  /*# vdp:1108:9 */
  assign n5119 = n5118 ? n876 : bgb_vsram1_latch;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5120 <= n5119;
  /*# vdp:485:8 */
  assign n5121 = ~n481;
  /*# vdp:1108:9 */
  assign n5122 = n5121 ? n877 : bgb_vsram1_last_read;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5123 <= n5122;
  /*# vdp:487:8 */
  assign n5124 = ~n2572;
  /*# vdp:2336:9 */
  assign n5125 = n5124 ? n2884 : bgb_mapping_en;
  /*# vdp:2336:9 */
  always @(posedge CLK)
    n5126 <= n5125;
  /*# vdp:1108:9 */
  always @(posedge CLK or posedge n481)
    if (n481)
      n5127 <= 1'b1;
    else
      n5127 <= n878;
  /*# vdp:1388:9 */
  always @(posedge CLK or posedge n985)
    if (n985)
      n5128 <= 4'b1001;
    else
      n5128 <= n1445;
  /*# vdp:507:8 */
  assign n5129 = ~n985;
  /*# vdp:1388:9 */
  assign n5130 = n5129 ? n1447 : bga_colinfo_addr_a;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5131 <= n5130;
  /*# vdp:2585:9 */
  always @(posedge CLK)
    n5132 <= n3331;
  /*# vdp:509:8 */
  assign n5133 = ~n985;
  /*# vdp:1388:9 */
  assign n5134 = n5133 ? n1448 : bga_colinfo_d_a;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5135 <= n5134;
  /*# vdp:510:8 */
  assign n5136 = ~n985;
  /*# vdp:1388:9 */
  assign n5137 = n5136 ? n1453 : bga_colinfo_we_a;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5138 <= n5137;
  /*# vdp:514:8 */
  assign n5139 = ~n985;
  /*# vdp:1388:9 */
  assign n5140 = n5139 ? n1454 : bga_x;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5141 <= n5140;
  /*# vdp:515:8 */
  assign n5142 = ~n985;
  /*# vdp:1388:9 */
  assign n5143 = n5142 ? n1455 : bga_pos;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5144 <= n5143;
  /*# vdp:516:8 */
  assign n5145 = ~n985;
  /*# vdp:1388:9 */
  assign n5146 = n5145 ? n1457 : bga_col;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5147 <= n5146;
  /*# vdp:517:8 */
  assign n5148 = ~n985;
  /*# vdp:1388:9 */
  assign n5149 = n5148 ? n1458 : bga_y;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5150 <= n5149;
  /*# vdp:518:8 */
  assign n5151 = ~n985;
  /*# vdp:1388:9 */
  assign n5152 = n5151 ? n1459 : t_bga_pri;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5153 <= n5152;
  /*# vdp:519:8 */
  assign n5154 = ~n985;
  /*# vdp:1388:9 */
  assign n5155 = n5154 ? n1460 : t_bga_pal;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5156 <= n5155;
  /*# vdp:523:8 */
  assign n5157 = ~n985;
  /*# vdp:1388:9 */
  assign n5158 = n5157 ? n1461 : bga_hf;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5159 <= n5158;
  /*# vdp:529:8 */
  assign n5160 = ~n985;
  /*# vdp:1388:9 */
  assign n5161 = n5160 ? n1462 : bga_nametable_items;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5162 <= n5161;
  /*# vdp:530:8 */
  assign n5163 = ~n985;
  /*# vdp:1388:9 */
  assign n5164 = n5163 ? n1463 : bga_vram_addr;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5165 <= n5164;
  /*# vdp:532:8 */
  assign n5166 = ~n257;
  /*# vdp:532:8 */
  assign n5167 = n268 & n5166;
  /*# vdp:999:9 */
  assign n5168 = n5167 ? n317 : bga_vram32_do_reg;
  /*# vdp:999:9 */
  always @(posedge CLK)
    n5169 <= n5168;
  /*# vdp:999:9 */
  always @(posedge CLK or posedge n257)
    if (n257)
      n5170 <= 1'b0;
    else
      n5170 <= n330;
  /*# vdp:1388:9 */
  always @(posedge CLK or posedge n985)
    if (n985)
      n5171 <= 1'b0;
    else
      n5171 <= n1466;
  /*# vdp:536:8 */
  assign n5172 = ~n985;
  /*# vdp:1388:9 */
  assign n5173 = n5172 ? n1467 : bga_vsram0_latch;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5174 <= n5173;
  /*# vdp:537:8 */
  assign n5175 = ~n985;
  /*# vdp:1388:9 */
  assign n5176 = n5175 ? n1468 : bga_vsram0_last_read;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5177 <= n5176;
  /*# vdp:539:8 */
  assign n5178 = ~n985;
  /*# vdp:1388:9 */
  assign n5179 = n5178 ? n1469 : win_v;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5180 <= n5179;
  /*# vdp:540:8 */
  assign n5181 = ~n985;
  /*# vdp:1388:9 */
  assign n5182 = n5181 ? n1470 : win_h;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5183 <= n5182;
  /*# vdp:542:8 */
  assign n5184 = ~n2572;
  /*# vdp:2336:9 */
  assign n5185 = n5184 ? n2887 : bga_mapping_en;
  /*# vdp:2336:9 */
  always @(posedge CLK)
    n5186 <= n5185;
  /*# vdp:1388:9 */
  always @(posedge CLK or posedge n985)
    if (n985)
      n5187 <= 1'b1;
    else
      n5187 <= n1471;
  /*# vdp:549:8 */
  assign n5188 = n1567 | n1563;
  /*# vdp:549:8 */
  assign n5189 = n5188 | n1558;
  /*# vdp:549:8 */
  assign n5190 = n5189 | n1555;
  /*# vdp:549:8 */

  /*# vdp:1713:9 */
  assign n5192 = n1589 ? n1590 : obj_cache_addr_wr;
  /*# vdp:1713:9 */
  always @(posedge CLK or posedge n1572)
    if (n1572)
      n5193 <= 7'b0000000;
    else
      n5193 <= n5192;
  /*# vdp:553:8 */
  assign n5194 = ~n1572;
  /*# vdp:553:8 */
  assign n5195 = n1589 & n5194;
  /*# vdp:1713:9 */
  assign n5196 = n5195 ? n1591 : obj_cache_d;
  /*# vdp:1713:9 */
  always @(posedge CLK)
    n5197 <= n5196;
  /*# vdp:555:8 */
  assign n5198 = ~n1572;
  /*# vdp:555:8 */
  assign n5199 = n1589 & n5198;
  /*# vdp:1713:9 */
  assign n5200 = n5199 ? n1608 : obj_cache_be;
  /*# vdp:1713:9 */
  always @(posedge CLK)
    n5201 <= n5200;
  /*# vdp:1713:9 */
  always @(posedge CLK or posedge n1572)
    if (n1572)
      n5202 <= 2'b00;
    else
      n5202 <= n1611;
  /*# vdp:558:8 */
  assign n5203 = ~n1794;
  /*# vdp:1870:9 */
  assign n5204 = n5203 ? n1894 : obj_visinfo_addr_rd;
  /*# vdp:1870:9 */
  always @(posedge CLK)
    n5205 <= n5204;
  /*# vdp:1750:9 */
  always @(posedge CLK or posedge n1630)
    if (n1630)
      n5206 <= 6'b000000;
    else
      n5206 <= n1733;
  /*# vdp:560:8 */
  assign n5207 = ~n1630;
  /*# vdp:1750:9 */
  assign n5208 = n5207 ? n1734 : obj_visinfo_d;
  /*# vdp:1750:9 */
  always @(posedge CLK)
    n5209 <= n5208;
  /*# vdp:561:8 */
  assign n5210 = ~n1630;
  /*# vdp:1750:9 */
  assign n5211 = n5210 ? n1739 : obj_visinfo_we;
  /*# vdp:1750:9 */
  always @(posedge CLK)
    n5212 <= n5211;
  /*# vdp:564:8 */
  assign n5213 = ~n1958;
  /*# vdp:1995:9 */
  assign n5214 = n5213 ? n2309 : obj_spinfo_addr_rd;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5215 <= n5214;
  /*# vdp:1870:9 */
  always @(posedge CLK or posedge n1794)
    if (n1794)
      n5216 <= 6'b000000;
    else
      n5216 <= n1895;
  /*# vdp:566:8 */
  assign n5217 = ~n1794;
  /*# vdp:1870:9 */
  assign n5218 = n5217 ? n1921 : obj_spinfo_d;
  /*# vdp:1870:9 */
  always @(posedge CLK)
    n5219 <= n5218;
  /*# vdp:1870:9 */
  always @(posedge CLK or posedge n1794)
    if (n1794)
      n5220 <= 1'b0;
    else
      n5220 <= n1905;
  /*# vdp:577:8 */
  assign n5221 = ~n1958;
  /*# vdp:1995:9 */
  assign n5222 = n5221 ? n2311 : obj_colinfo_addr_rd_sp3;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5223 <= n5222;
  /*# vdp:2543:9 */
  assign n5224 = n3020 ? n3031 : obj_colinfo_addr_rd_rend;
  /*# vdp:2543:9 */
  always @(posedge CLK)
    n5225 <= n5224;
  /*# vdp:579:8 */
  assign n5226 = ~n1958;
  /*# vdp:1995:9 */
  assign n5227 = n5226 ? n2313 : obj_colinfo_addr_wr_sp3;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5228 <= n5227;
  /*# vdp:2543:9 */
  assign n5229 = n3020 ? n3032 : obj_colinfo_addr_wr_rend;
  /*# vdp:2543:9 */
  always @(posedge CLK)
    n5230 <= n5229;
  /*# vdp:581:8 */
  assign n5231 = ~n1958;
  /*# vdp:1995:9 */
  assign n5232 = n5231 ? n2317 : obj_colinfo_we_sp3;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5233 <= n5232;
  /*# vdp:2543:9 */
  assign n5234 = n3020 ? n3036 : obj_colinfo_we_rend;
  /*# vdp:2543:9 */
  always @(posedge CLK)
    n5235 <= n5234;
  /*# vdp:583:8 */
  assign n5236 = ~n1958;
  /*# vdp:1995:9 */
  assign n5237 = n5236 ? n2318 : obj_colinfo_d_sp3;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5238 <= n5237;
  /*# vdp:2585:9 */
  always @(posedge CLK)
    n5239 <= n3332;
  /*# vdp:2543:9 */
  assign n5240 = n3020 ? n3037 : obj_colinfo2_addr_wr;
  /*# vdp:2543:9 */
  always @(posedge CLK)
    n5241 <= n5240;
  /*# vdp:2543:9 */
  assign n5242 = n3020 ? n3038 : obj_colinfo2_d;
  /*# vdp:2543:9 */
  always @(posedge CLK)
    n5243 <= n5242;
  /*# vdp:2543:9 */
  assign n5244 = n3020 ? n3041 : obj_colinfo2_we;
  /*# vdp:2543:9 */
  always @(posedge CLK)
    n5245 <= n5244;
  /*# vdp:1750:9 */
  always @(posedge CLK or posedge n1630)
    if (n1630)
      n5246 <= 3'b111;
    else
      n5246 <= n1744;
  /*# vdp:606:8 */
  assign n5247 = ~n1630;
  /*# vdp:1750:9 */
  assign n5248 = n5247 ? n1745 : sp1_y;
  /*# vdp:1750:9 */
  always @(posedge CLK)
    n5249 <= n5248;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n5250 <= 1'b0;
    else
      n5250 <= n2891;
  /*# vdp:608:8 */
  assign n5251 = ~n1630;
  /*# vdp:1750:9 */
  assign n5252 = n5251 ? n1747 : sp1_steps;
  /*# vdp:1750:9 */
  always @(posedge CLK)
    n5253 <= n5252;
  /*# vdp:610:8 */
  assign n5254 = ~n1630;
  /*# vdp:1750:9 */
  assign n5255 = n5254 ? n1749 : obj_tot;
  /*# vdp:1750:9 */
  always @(posedge CLK)
    n5256 <= n5255;
  /*# vdp:611:8 */
  assign n5257 = ~n1630;
  /*# vdp:1750:9 */
  assign n5258 = n5257 ? n1751 : obj_next;
  /*# vdp:1750:9 */
  always @(posedge CLK)
    n5259 <= n5258;
  /*# vdp:612:8 */
  assign n5260 = ~n1630;
  /*# vdp:1750:9 */
  assign n5261 = n5260 ? n1753 : obj_nb;
  /*# vdp:1750:9 */
  always @(posedge CLK)
    n5262 <= n5261;
  /*# vdp:613:8 */
  assign n5263 = ~n1630;
  /*# vdp:1750:9 */
  assign n5264 = n5263 ? n1754 : obj_y_ofs;
  /*# vdp:1750:9 */
  always @(posedge CLK)
    n5265 <= n5264;
  /*# vdp:615:8 */
  assign n5266 = ~n1630;
  /*# vdp:1750:9 */
  assign n5267 = n5266 ? n1755 : obj_vs1;
  /*# vdp:1750:9 */
  always @(posedge CLK)
    n5268 <= n5267;
  /*# vdp:1750:9 */
  always @(posedge CLK or posedge n1630)
    if (n1630)
      n5269 <= 7'b0000000;
    else
      n5269 <= n1756;
  /*# vdp:1870:9 */
  always @(posedge CLK or posedge n1794)
    if (n1794)
      n5270 <= 3'b111;
    else
      n5270 <= n1910;
  /*# vdp:633:8 */
  assign n5271 = ~n1794;
  /*# vdp:1870:9 */
  assign n5272 = n5271 ? n1911 : sp2_y;
  /*# vdp:1870:9 */
  always @(posedge CLK)
    n5273 <= n5272;
  /*# vdp:2336:9 */
  always @(posedge CLK or posedge n2572)
    if (n2572)
      n5274 <= 1'b0;
    else
      n5274 <= n2894;
  /*# vdp:635:8 */
  assign n5275 = ~n1794;
  /*# vdp:1870:9 */
  assign n5276 = n5275 ? n1912 : sp2_vram_addr;
  /*# vdp:1870:9 */
  always @(posedge CLK)
    n5277 <= n5276;
  /*# vdp:637:8 */
  assign n5278 = ~n257;
  /*# vdp:637:8 */
  assign n5279 = n268 & n5278;
  /*# vdp:999:9 */
  assign n5280 = n5279 ? n319 : sp2_vram32_do_reg;
  /*# vdp:999:9 */
  always @(posedge CLK)
    n5281 <= n5280;
  /*# vdp:1870:9 */
  always @(posedge CLK or posedge n1794)
    if (n1794)
      n5282 <= 1'b0;
    else
      n5282 <= n1915;
  /*# vdp:641:8 */
  assign n5283 = ~n1794;
  /*# vdp:1870:9 */
  assign n5284 = n5283 ? n1916 : obj_idx;
  /*# vdp:1870:9 */
  always @(posedge CLK)
    n5285 <= n5284;
  /*# vdp:1870:9 */
  always @(posedge CLK or posedge n1794)
    if (n1794)
      n5286 <= 7'b0000000;
    else
      n5286 <= n1917;
  /*# vdp:1995:9 */
  always @(posedge CLK or posedge n1958)
    if (n1958)
      n5287 <= 3'b101;
    else
      n5287 <= n2321;
  /*# vdp:658:8 */
  assign n5288 = ~n1958;
  /*# vdp:1995:9 */
  assign n5289 = n5288 ? n2322 : sp3_vram_addr;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5290 <= n5289;
  /*# vdp:660:8 */
  assign n5291 = ~n257;
  /*# vdp:660:8 */
  assign n5292 = n268 & n5291;
  /*# vdp:999:9 */
  assign n5293 = n5292 ? n320 : sp3_vram32_do_reg;
  /*# vdp:999:9 */
  always @(posedge CLK)
    n5294 <= n5293;
  /*# vdp:999:9 */
  always @(posedge CLK or posedge n257)
    if (n257)
      n5295 <= 1'b0;
    else
      n5295 <= n333;
  /*# vdp:1995:9 */
  always @(posedge CLK or posedge n1958)
    if (n1958)
      n5296 <= 1'b0;
    else
      n5296 <= n2325;
  /*# vdp:665:8 */
  assign n5297 = ~n1958;
  /*# vdp:1995:9 */
  assign n5298 = n5297 ? n2327 : obj_pix;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5299 <= n5298;
  /*# vdp:666:8 */
  assign n5300 = ~n1958;
  /*# vdp:1995:9 */
  assign n5301 = n5300 ? n2329 : obj_no;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5302 <= n5301;
  /*# vdp:668:8 */
  assign n5303 = ~n1630;
  /*# vdp:1750:9 */
  assign n5304 = n5303 ? n1757 : obj_link;
  /*# vdp:1750:9 */
  always @(posedge CLK)
    n5305 <= n5304;
  /*# vdp:670:8 */
  assign n5306 = ~n1958;
  /*# vdp:1995:9 */
  assign n5307 = n5306 ? n2330 : obj_hs;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5308 <= n5307;
  /*# vdp:671:8 */
  assign n5309 = ~n1958;
  /*# vdp:1995:9 */
  assign n5310 = n5309 ? n2331 : obj_vs;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5311 <= n5310;
  /*# vdp:672:8 */
  assign n5312 = ~n1958;
  /*# vdp:1995:9 */
  assign n5313 = n5312 ? n2333 : obj_masked;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5314 <= n5313;
  /*# vdp:673:8 */
  assign n5315 = ~n1958;
  /*# vdp:1995:9 */
  assign n5316 = n5315 ? n2334 : obj_valid_x;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5317 <= n5316;
  /*# vdp:1995:9 */
  always @(posedge CLK or posedge n1958)
    if (n1958)
      n5318 <= 1'b0;
    else
      n5318 <= n2336;
  /*# vdp:675:8 */
  assign n5319 = ~n1958;
  /*# vdp:1995:9 */
  assign n5320 = n5319 ? n2337 : obj_x_ofs;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5321 <= n5320;
  /*# vdp:676:8 */
  assign n5322 = ~n1958;
  /*# vdp:1995:9 */
  assign n5323 = n5322 ? n2338 : obj_pri;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5324 <= n5323;
  /*# vdp:677:8 */
  assign n5325 = ~n1958;
  /*# vdp:1995:9 */
  assign n5326 = n5325 ? n2339 : obj_pal;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5327 <= n5326;
  /*# vdp:678:8 */
  assign n5328 = ~n1958;
  /*# vdp:1995:9 */
  assign n5329 = n5328 ? n2340 : obj_hf;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5330 <= n5329;
  /*# vdp:679:8 */
  assign n5331 = ~n1958;
  /*# vdp:1995:9 */
  assign n5332 = n5331 ? n2341 : obj_pos;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5333 <= n5332;
  /*# vdp:680:8 */
  assign n5334 = ~n1958;
  /*# vdp:1995:9 */
  assign n5335 = n5334 ? n2342 : obj_tilebase;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5336 <= n5335;
  /*# vdp:2585:9 */
  always @(posedge CLK)
    n5337 <= n3333;
  /*# vdp:2585:9 */
  always @(posedge CLK)
    n5338 <= n3334;
  /*# vdp:2585:9 */
  always @(posedge CLK)
    n5339 <= n3335;
  /*# vdp:2585:9 */
  always @(posedge CLK)
    n5340 <= n3336;
  /*# vdp:2729:9 */
  assign n5341 = n3363 ? n3373 : ff_vs;
  /*# vdp:2729:9 */
  always @(posedge CLK or posedge n3355)
    if (n3355)
      n5342 <= 1'b1;
    else
      n5342 <= n5341;
  /*# vdp:2729:9 */
  always @(posedge CLK or posedge n3355)
    if (n3355)
      n5343 <= 1'b1;
    else
      n5343 <= n3362;
  /*# vdp:1091:10 */
  assign n5344 = ~n481;
  /*# vdp:1108:9 */
  assign n5345 = n5344 ? n880 : n471_v_bgb_base;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5346 <= n5345;
  /*# vdp:1093:10 */
  assign n5347 = ~n481;
  /*# vdp:1108:9 */
  assign n5348 = n5347 ? n882 : n471_vscroll_mask;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5349 <= n5348;
  /*# vdp:1094:10 */
  assign n5350 = ~n481;
  /*# vdp:1108:9 */
  assign n5351 = n5350 ? n883 : n471_hscroll_mask;
  /*# vdp:1108:9 */
  always @(posedge CLK)
    n5352 <= n5351;
  /*# vdp:1370:10 */
  assign n5353 = ~n985;
  /*# vdp:1388:9 */
  assign n5354 = n5353 ? n1474 : n972_v_bga_base;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5355 <= n5354;
  /*# vdp:1374:10 */
  assign n5356 = ~n985;
  /*# vdp:1388:9 */
  assign n5357 = n5356 ? n1478 : n972_vscroll_mask;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5358 <= n5357;
  /*# vdp:1375:10 */
  assign n5359 = ~n985;
  /*# vdp:1388:9 */
  assign n5360 = n5359 ? n1479 : n972_hscroll_mask;
  /*# vdp:1388:9 */
  always @(posedge CLK)
    n5361 <= n5360;
  /*# vdp:1979:10 */
  assign n5362 = ~n1958;
  /*# vdp:1995:9 */
  assign n5363 = n5362 ? n2350 : n1948_obj_color;
  /*# vdp:1995:9 */
  always @(posedge CLK)
    n5364 <= n5363;
  /*# vdp:2585:9 */
  always @(posedge CLK)
    n5365 <= n3338;
  /*# vdp:2585:9 */
  always @(posedge CLK)
    n5366 <= n3339;
  /*# vdp:2756:3 */
  always @(posedge CLK)
    n5367 <= n3424;
  initial
    n5367 = 11'b00000000000;
  /*# vdp:2756:3 */
  always @(posedge CLK)
    n5368 <= n3425;
  initial
    n5368 = 11'b00000000000;
  /*# vdp:2756:3 */
  always @(posedge CLK)
    n5369 <= n3426;
  initial
    n5369 = 1'b0;
  /*# vdp:2802:9 */
  assign n5370 = n3445 ? n3462 : n3440_v30prev;
  /*# vdp:2802:9 */
  always @(posedge CLK)
    n5371 <= n5370;
  /*# vdp:2945:49 */
  assign n5372 = n3564[1]; // extract
  /*# vdp:2945:49 */
  assign n5373 = ~n5372;
  /*# vdp:2945:49 */
  assign n5374 = n3564[0]; // extract
  /*# vdp:2945:49 */
  assign n5375 = ~n5374;
  /*# vdp:2945:49 */
  assign n5376 = n5373 & n5375;
  /*# vdp:2945:49 */
  assign n5377 = n5373 & n5374;
  /*# vdp:2945:49 */
  assign n5378 = n5372 & n5375;
  /*# vdp:2945:49 */
  assign n5379 = n5372 & n5374;
  /*# vdp:2945:49 */
  assign n5380 = fifo_addr[16:0]; // extract
  /*# vdp:2945:49 */
  assign n5381 = n5376 ? addr : n5380;
  /*# vdp:2945:49 */
  assign n5382 = fifo_addr[33:17]; // extract
  /*# vdp:2945:49 */
  assign n5383 = n5377 ? addr : n5382;
  /*# vdp:2945:49 */
  assign n5384 = fifo_addr[50:34]; // extract
  /*# vdp:2945:49 */
  assign n5385 = n5378 ? addr : n5384;
  /*# vdp:2945:49 */
  assign n5386 = fifo_addr[67:51]; // extract
  /*# vdp:2945:49 */
  assign n5387 = n5379 ? addr : n5386;
  /*# vdp:2945:49 */
  assign n5388 = {n5387, n5385, n5383, n5381};
  /*# vdp:2946:49 */
  assign n5389 = n3569[1]; // extract
  /*# vdp:2946:49 */
  assign n5390 = ~n5389;
  /*# vdp:2946:49 */
  assign n5391 = n3569[0]; // extract
  /*# vdp:2946:49 */
  assign n5392 = ~n5391;
  /*# vdp:2946:49 */
  assign n5393 = n5390 & n5392;
  /*# vdp:2946:49 */
  assign n5394 = n5390 & n5391;
  /*# vdp:2946:49 */
  assign n5395 = n5389 & n5392;
  /*# vdp:2946:49 */
  assign n5396 = n5389 & n5391;
  /*# vdp:2946:49 */
  assign n5397 = fifo_data[15:0]; // extract
  /*# vdp:2946:49 */
  assign n5398 = n5393 ? DI : n5397;
  /*# vdp:2946:49 */
  assign n5399 = fifo_data[31:16]; // extract
  /*# vdp:2946:49 */
  assign n5400 = n5394 ? DI : n5399;
  /*# vdp:2946:49 */
  assign n5401 = fifo_data[47:32]; // extract
  /*# vdp:2946:49 */
  assign n5402 = n5395 ? DI : n5401;
  /*# vdp:2946:49 */
  assign n5403 = fifo_data[63:48]; // extract
  /*# vdp:2946:49 */
  assign n5404 = n5396 ? DI : n5403;
  /*# vdp:2946:49 */
  assign n5405 = {n5404, n5402, n5400, n5398};
  /*# vdp:2947:49 */
  assign n5406 = n3574[1]; // extract
  /*# vdp:2947:49 */
  assign n5407 = ~n5406;
  /*# vdp:2947:49 */
  assign n5408 = n3574[0]; // extract
  /*# vdp:2947:49 */
  assign n5409 = ~n5408;
  /*# vdp:2947:49 */
  assign n5410 = n5407 & n5409;
  /*# vdp:2947:49 */
  assign n5411 = n5407 & n5408;
  /*# vdp:2947:49 */
  assign n5412 = n5406 & n5409;
  /*# vdp:2947:49 */
  assign n5413 = n5406 & n5408;
  /*# vdp:2947:49 */
  assign n5414 = fifo_code[3:0]; // extract
  /*# vdp:2947:49 */
  assign n5415 = n5410 ? n3576 : n5414;
  /*# vdp:2947:49 */
  assign n5416 = fifo_code[7:4]; // extract
  /*# vdp:2947:49 */
  assign n5417 = n5411 ? n3576 : n5416;
  /*# vdp:2947:49 */
  assign n5418 = fifo_code[11:8]; // extract
  /*# vdp:2947:49 */
  assign n5419 = n5412 ? n3576 : n5418;
  /*# vdp:2947:49 */
  assign n5420 = fifo_code[15:12]; // extract
  /*# vdp:2947:49 */
  assign n5421 = n5413 ? n3576 : n5420;
  /*# vdp:2947:49 */
  assign n5422 = {n5421, n5419, n5417, n5415};
  /*# vdp:2948:49 */
  assign n5423 = n3580[1]; // extract
  /*# vdp:2948:49 */
  assign n5424 = ~n5423;
  /*# vdp:2948:49 */
  assign n5425 = n3580[0]; // extract
  /*# vdp:2948:49 */
  assign n5426 = ~n5425;
  /*# vdp:2948:49 */
  assign n5427 = n5424 & n5426;
  /*# vdp:2948:49 */
  assign n5428 = n5424 & n5425;
  /*# vdp:2948:49 */
  assign n5429 = n5423 & n5426;
  /*# vdp:2948:49 */
  assign n5430 = n5423 & n5425;
  /*# vdp:2948:49 */
  assign n5431 = n3548[1:0]; // extract
  /*# vdp:2948:49 */
  assign n5432 = n5427 ? 2'b00 : n5431;
  /*# vdp:2948:49 */
  assign n5433 = n3548[3:2]; // extract
  /*# vdp:2948:49 */
  assign n5434 = n5428 ? 2'b00 : n5433;
  /*# vdp:2948:49 */
  assign n5435 = n3548[5:4]; // extract
  /*# vdp:2948:49 */
  assign n5436 = n5429 ? 2'b00 : n5435;
  /*# vdp:2948:49 */
  assign n5437 = n3548[7:6]; // extract
  /*# vdp:2948:49 */
  assign n5438 = n5430 ? 2'b00 : n5437;
  /*# vdp:2948:49 */
  assign n5439 = {n5438, n5436, n5434, n5432};
  /*# vdp:2984:65 */
  assign n5440 = n3643[4]; // extract
  /*# vdp:2984:65 */
  assign n5441 = ~n5440;
  /*# vdp:2984:65 */
  assign n5442 = n3643[3]; // extract
  /*# vdp:2984:65 */
  assign n5443 = ~n5442;
  /*# vdp:2984:65 */
  assign n5444 = n5441 & n5443;
  /*# vdp:2984:65 */
  assign n5445 = n5441 & n5442;
  /*# vdp:2984:65 */
  assign n5446 = n5440 & n5443;
  /*# vdp:2984:65 */
  assign n5447 = n5440 & n5442;
  /*# vdp:2984:65 */
  assign n5448 = n3643[2]; // extract
  /*# vdp:2984:65 */
  assign n5449 = ~n5448;
  /*# vdp:2984:65 */
  assign n5450 = n5444 & n5449;
  /*# vdp:2984:65 */
  assign n5451 = n5444 & n5448;
  /*# vdp:2984:65 */
  assign n5452 = n5445 & n5449;
  /*# vdp:2984:65 */
  assign n5453 = n5445 & n5448;
  /*# vdp:2984:65 */
  assign n5454 = n5446 & n5449;
  /*# vdp:2984:65 */
  assign n5455 = n5446 & n5448;
  /*# vdp:2984:65 */
  assign n5456 = n5447 & n5449;
  /*# vdp:2984:65 */
  assign n5457 = n5447 & n5448;
  /*# vdp:2984:65 */
  assign n5458 = n3643[1]; // extract
  /*# vdp:2984:65 */
  assign n5459 = ~n5458;
  /*# vdp:2984:65 */
  assign n5460 = n5450 & n5459;
  /*# vdp:2984:65 */
  assign n5461 = n5450 & n5458;
  /*# vdp:2984:65 */
  assign n5462 = n5451 & n5459;
  /*# vdp:2984:65 */
  assign n5463 = n5451 & n5458;
  /*# vdp:2984:65 */
  assign n5464 = n5452 & n5459;
  /*# vdp:2984:65 */
  assign n5465 = n5452 & n5458;
  /*# vdp:2984:65 */
  assign n5466 = n5453 & n5459;
  /*# vdp:2984:65 */
  assign n5467 = n5453 & n5458;
  /*# vdp:2984:65 */
  assign n5468 = n5454 & n5459;
  /*# vdp:2984:65 */
  assign n5469 = n5454 & n5458;
  /*# vdp:2984:65 */
  assign n5470 = n5455 & n5459;
  /*# vdp:2984:65 */
  assign n5471 = n5455 & n5458;
  /*# vdp:2984:65 */
  assign n5472 = n5456 & n5459;
  /*# vdp:2984:65 */
  assign n5473 = n5456 & n5458;
  /*# vdp:2984:65 */
  assign n5474 = n5457 & n5459;
  /*# vdp:2984:65 */
  assign n5475 = n5457 & n5458;
  /*# vdp:2984:65 */
  assign n5476 = n3643[0]; // extract
  /*# vdp:2984:65 */
  assign n5477 = ~n5476;
  /*# vdp:2984:65 */
  assign n5478 = n5460 & n5477;
  /*# vdp:2984:65 */
  assign n5479 = n5460 & n5476;
  /*# vdp:2984:65 */
  assign n5480 = n5461 & n5477;
  /*# vdp:2984:65 */
  assign n5481 = n5461 & n5476;
  /*# vdp:2984:65 */
  assign n5482 = n5462 & n5477;
  /*# vdp:2984:65 */
  assign n5483 = n5462 & n5476;
  /*# vdp:2984:65 */
  assign n5484 = n5463 & n5477;
  /*# vdp:2984:65 */
  assign n5485 = n5463 & n5476;
  /*# vdp:2984:65 */
  assign n5486 = n5464 & n5477;
  /*# vdp:2984:65 */
  assign n5487 = n5464 & n5476;
  /*# vdp:2984:65 */
  assign n5488 = n5465 & n5477;
  /*# vdp:2984:65 */
  assign n5489 = n5465 & n5476;
  /*# vdp:2984:65 */
  assign n5490 = n5466 & n5477;
  /*# vdp:2984:65 */
  assign n5491 = n5466 & n5476;
  /*# vdp:2984:65 */
  assign n5492 = n5467 & n5477;
  /*# vdp:2984:65 */
  assign n5493 = n5467 & n5476;
  /*# vdp:2984:65 */
  assign n5494 = n5468 & n5477;
  /*# vdp:2984:65 */
  assign n5495 = n5468 & n5476;
  /*# vdp:2984:65 */
  assign n5496 = n5469 & n5477;
  /*# vdp:2984:65 */
  assign n5497 = n5469 & n5476;
  /*# vdp:2984:65 */
  assign n5498 = n5470 & n5477;
  /*# vdp:2984:65 */
  assign n5499 = n5470 & n5476;
  /*# vdp:2984:65 */
  assign n5500 = n5471 & n5477;
  /*# vdp:2984:65 */
  assign n5501 = n5471 & n5476;
  /*# vdp:2984:65 */
  assign n5502 = n5472 & n5477;
  /*# vdp:2984:65 */
  assign n5503 = n5472 & n5476;
  /*# vdp:2984:65 */
  assign n5504 = n5473 & n5477;
  /*# vdp:2984:65 */
  assign n5505 = n5473 & n5476;
  /*# vdp:2984:65 */
  assign n5506 = n5474 & n5477;
  /*# vdp:2984:65 */
  assign n5507 = n5474 & n5476;
  /*# vdp:2984:65 */
  assign n5508 = n5475 & n5477;
  /*# vdp:2984:65 */
  assign n5509 = n5475 & n5476;
  /*# vdp:2984:65 */
  assign n5510 = \reg [7:0]; // extract
  /*# vdp:2984:65 */
  assign n5511 = n5478 ? n3645 : n5510;
  /*# vdp:2984:65 */
  assign n5512 = \reg [15:8]; // extract
  /*# vdp:2984:65 */
  assign n5513 = n5479 ? n3645 : n5512;
  /*# vdp:2984:65 */
  assign n5514 = \reg [23:16]; // extract
  /*# vdp:2984:65 */
  assign n5515 = n5480 ? n3645 : n5514;
  /*# vdp:2984:65 */
  assign n5516 = \reg [31:24]; // extract
  /*# vdp:2984:65 */
  assign n5517 = n5481 ? n3645 : n5516;
  /*# vdp:2984:65 */
  assign n5518 = \reg [39:32]; // extract
  /*# vdp:2984:65 */
  assign n5519 = n5482 ? n3645 : n5518;
  /*# vdp:2984:65 */
  assign n5520 = \reg [47:40]; // extract
  /*# vdp:2984:65 */
  assign n5521 = n5483 ? n3645 : n5520;
  /*# vdp:2984:65 */
  assign n5522 = \reg [55:48]; // extract
  /*# vdp:2984:65 */
  assign n5523 = n5484 ? n3645 : n5522;
  /*# vdp:2984:65 */
  assign n5524 = \reg [63:56]; // extract
  /*# vdp:2984:65 */
  assign n5525 = n5485 ? n3645 : n5524;
  /*# vdp:2984:65 */
  assign n5526 = \reg [71:64]; // extract
  /*# vdp:2984:65 */
  assign n5527 = n5486 ? n3645 : n5526;
  /*# vdp:2984:65 */
  assign n5528 = \reg [79:72]; // extract
  /*# vdp:2984:65 */
  assign n5529 = n5487 ? n3645 : n5528;
  /*# vdp:2984:65 */
  assign n5530 = \reg [87:80]; // extract
  /*# vdp:2984:65 */
  assign n5531 = n5488 ? n3645 : n5530;
  /*# vdp:2984:65 */
  assign n5532 = \reg [95:88]; // extract
  /*# vdp:2984:65 */
  assign n5533 = n5489 ? n3645 : n5532;
  /*# vdp:2984:65 */
  assign n5534 = \reg [103:96]; // extract
  /*# vdp:2984:65 */
  assign n5535 = n5490 ? n3645 : n5534;
  /*# vdp:2984:65 */
  assign n5536 = \reg [111:104]; // extract
  /*# vdp:2984:65 */
  assign n5537 = n5491 ? n3645 : n5536;
  /*# vdp:2984:65 */
  assign n5538 = \reg [119:112]; // extract
  /*# vdp:2984:65 */
  assign n5539 = n5492 ? n3645 : n5538;
  /*# vdp:2984:65 */
  assign n5540 = \reg [127:120]; // extract
  /*# vdp:2984:65 */
  assign n5541 = n5493 ? n3645 : n5540;
  /*# vdp:2984:65 */
  assign n5542 = \reg [135:128]; // extract
  /*# vdp:2984:65 */
  assign n5543 = n5494 ? n3645 : n5542;
  /*# vdp:2984:65 */
  assign n5544 = \reg [143:136]; // extract
  /*# vdp:2984:65 */
  assign n5545 = n5495 ? n3645 : n5544;
  /*# vdp:2984:65 */
  assign n5546 = \reg [151:144]; // extract
  /*# vdp:2984:65 */
  assign n5547 = n5496 ? n3645 : n5546;
  /*# vdp:2984:65 */
  assign n5548 = \reg [159:152]; // extract
  /*# vdp:2984:65 */
  assign n5549 = n5497 ? n3645 : n5548;
  /*# vdp:2984:65 */
  assign n5550 = \reg [167:160]; // extract
  /*# vdp:2984:65 */
  assign n5551 = n5498 ? n3645 : n5550;
  /*# vdp:2984:65 */
  assign n5552 = \reg [175:168]; // extract
  /*# vdp:2984:65 */
  assign n5553 = n5499 ? n3645 : n5552;
  /*# vdp:2984:65 */
  assign n5554 = \reg [183:176]; // extract
  /*# vdp:2984:65 */
  assign n5555 = n5500 ? n3645 : n5554;
  /*# vdp:2984:65 */
  assign n5556 = \reg [191:184]; // extract
  /*# vdp:2984:65 */
  assign n5557 = n5501 ? n3645 : n5556;
  /*# vdp:2984:65 */
  assign n5558 = \reg [199:192]; // extract
  /*# vdp:2984:65 */
  assign n5559 = n5502 ? n3645 : n5558;
  /*# vdp:2984:65 */
  assign n5560 = \reg [207:200]; // extract
  /*# vdp:2984:65 */
  assign n5561 = n5503 ? n3645 : n5560;
  /*# vdp:2984:65 */
  assign n5562 = \reg [215:208]; // extract
  /*# vdp:2984:65 */
  assign n5563 = n5504 ? n3645 : n5562;
  /*# vdp:2984:65 */
  assign n5564 = \reg [223:216]; // extract
  /*# vdp:2984:65 */
  assign n5565 = n5505 ? n3645 : n5564;
  /*# vdp:2984:65 */
  assign n5566 = \reg [231:224]; // extract
  /*# vdp:2984:65 */
  assign n5567 = n5506 ? n3645 : n5566;
  /*# vdp:2984:65 */
  assign n5568 = \reg [239:232]; // extract
  /*# vdp:2984:65 */
  assign n5569 = n5507 ? n3645 : n5568;
  /*# vdp:2984:65 */
  assign n5570 = \reg [247:240]; // extract
  /*# vdp:2984:65 */
  assign n5571 = n5508 ? n3645 : n5570;
  /*# vdp:2984:65 */
  assign n5572 = \reg [255:248]; // extract
  /*# vdp:2984:65 */
  assign n5573 = n5509 ? n3645 : n5572;
  /*# vdp:2984:65 */
  assign n5574 = {n5573, n5571, n5569, n5567, n5565, n5563, n5561, n5559, n5557, n5555, n5553, n5551, n5549, n5547, n5545, n5543, n5541, n5539, n5537, n5535, n5533, n5531, n5529, n5527, n5525, n5523, n5521, n5519, n5517, n5515, n5513, n5511};
  /*# vdp:3062:77 */
  assign n5575 = fifo_delay[n3867 * 2 +: 2]; //(Bmux)
  /*# vdp:3077:58 */
  assign n5576 = fifo_addr[n3891 * 17 +: 17]; //(Bmux)
  /*# vdp:3078:58 */
  assign n5577 = fifo_data[n3896 * 16 +: 16]; //(Bmux)
  /*# vdp:3081:49 */
  assign n5578 = fifo_code[n3905 * 4 +: 4]; //(Bmux)
  /*# vdp:3184:111 */
  assign n5579 = fifo_data[63:8]; // extract
  /*# vdp:3184:82 */
  assign n5581 = {8'bX, n5579};
  /*# vdp:3184:82 */
  assign n5582 = n5581[n3992 * 16 +: 16]; //(Bmux)
  /*# vdp:3184:111 */
  assign n5583 = n5582[7:0]; // extract
  /*# vdp:3186:111 */
  assign n5584 = fifo_data[63:8]; // extract
  /*# vdp:3186:82 */
  assign n5586 = {8'bX, n5584};
  /*# vdp:3186:82 */
  assign n5587 = n5586[n3999 * 16 +: 16]; //(Bmux)
  /*# vdp:3186:111 */
  assign n5588 = n5587[7:0]; // extract
  /*# vdp:3209:101 */
  assign n5589 = fifo_data[63:12]; // extract
  /*# vdp:3209:72 */
  assign n5591 = {12'bX, n5589};
  /*# vdp:3209:72 */
  assign n5592 = n5591[n4026 * 16 +: 16]; //(Bmux)
  /*# vdp:3209:101 */
  assign n5593 = n5592[3:0]; // extract
  /*# vdp:3210:90 */
  assign n5594 = fifo_data[63:8]; // extract
  /*# vdp:3210:61 */
  assign n5596 = {8'bX, n5594};
  /*# vdp:3210:61 */
  assign n5597 = n5596[n4031 * 16 +: 16]; //(Bmux)
  /*# vdp:3210:90 */
  assign n5598 = n5597[0]; // extract
  /*# vdp:3211:90 */
  assign n5599 = fifo_data[63:4]; // extract
  /*# vdp:3211:61 */
  assign n5601 = {4'bX, n5599};
  /*# vdp:3211:61 */
  assign n5602 = n5601[n4036 * 16 +: 16]; //(Bmux)
  /*# vdp:3211:90 */
  assign n5603 = n5602[0]; // extract
  /*# vdp:3212:61 */
  assign n5604 = fifo_data[n4041 * 16 +: 16]; //(Bmux)
  /*# vdp:3212:90 */
  assign n5605 = n5604[0]; // extract
  /*# vdp:3228:103 */
  assign n5606 = fifo_data[63:11]; // extract
  /*# vdp:3228:74 */
  assign n5608 = {11'bX, n5606};
  /*# vdp:3228:74 */
  assign n5609 = n5608[n4061 * 16 +: 16]; //(Bmux)
  /*# vdp:3228:103 */
  assign n5610 = n5609[4:0]; // extract
  /*# vdp:3230:103 */
  assign n5611 = fifo_data[63:11]; // extract
  /*# vdp:3230:74 */
  assign n5613 = {11'bX, n5611};
  /*# vdp:3230:74 */
  assign n5614 = n5613[n4067 * 16 +: 16]; //(Bmux)
  /*# vdp:3230:103 */
  assign n5615 = n5614[4:0]; // extract
  /*# vdp:3233:95 */
  assign n5616 = fifo_data[63:11]; // extract
  /*# vdp:3233:66 */
  assign n5618 = {11'bX, n5616};
  /*# vdp:3233:66 */
  assign n5619 = n5618[n4076 * 16 +: 16]; //(Bmux)
  /*# vdp:3233:95 */
  assign n5620 = n5619[4:0]; // extract
  /*# vdp:3235:95 */
  assign n5621 = fifo_data[63:11]; // extract
  /*# vdp:3235:66 */
  assign n5623 = {11'bX, n5621};
  /*# vdp:3235:66 */
  assign n5624 = n5623[n4082 * 16 +: 16]; //(Bmux)
  /*# vdp:3235:95 */
  assign n5625 = n5624[4:0]; // extract
  /*# vdp:3250:68 */
  assign n5626 = fifo_data[n4178 * 16 +: 16]; //(Bmux)
  /*# vdp:3529:49 */
  assign n5627 = n4442[1]; // extract
  /*# vdp:3529:49 */
  assign n5628 = ~n5627;
  /*# vdp:3529:49 */
  assign n5629 = n4442[0]; // extract
  /*# vdp:3529:49 */
  assign n5630 = ~n5629;
  /*# vdp:3529:49 */
  assign n5631 = n5628 & n5630;
  /*# vdp:3529:49 */
  assign n5632 = n5628 & n5629;
  /*# vdp:3529:49 */
  assign n5633 = n5627 & n5630;
  /*# vdp:3529:49 */
  assign n5634 = n5627 & n5629;
  /*# vdp:3529:49 */
  assign n5635 = n3828[16:0]; // extract
  /*# vdp:3529:49 */
  assign n5636 = n5631 ? addr : n5635;
  /*# vdp:3529:49 */
  assign n5637 = n3828[33:17]; // extract
  /*# vdp:3529:49 */
  assign n5638 = n5632 ? addr : n5637;
  /*# vdp:3529:49 */
  assign n5639 = n3828[50:34]; // extract
  /*# vdp:3529:49 */
  assign n5640 = n5633 ? addr : n5639;
  /*# vdp:3529:49 */
  assign n5641 = n3828[67:51]; // extract
  /*# vdp:3529:49 */
  assign n5642 = n5634 ? addr : n5641;
  /*# vdp:3529:49 */
  assign n5643 = {n5642, n5640, n5638, n5636};
  /*# vdp:3531:57 */
  assign n5644 = n4447[1]; // extract
  /*# vdp:3531:57 */
  assign n5645 = ~n5644;
  /*# vdp:3531:57 */
  assign n5646 = n4447[0]; // extract
  /*# vdp:3531:57 */
  assign n5647 = ~n5646;
  /*# vdp:3531:57 */
  assign n5648 = n5645 & n5647;
  /*# vdp:3531:57 */
  assign n5649 = n5645 & n5646;
  /*# vdp:3531:57 */
  assign n5650 = n5644 & n5647;
  /*# vdp:3531:57 */
  assign n5651 = n5644 & n5646;
  /*# vdp:3531:57 */
  assign n5652 = n3829[15:0]; // extract
  /*# vdp:3531:57 */
  assign n5653 = n5648 ? VBUS_DATA : n5652;
  /*# vdp:3531:57 */
  assign n5654 = n3829[31:16]; // extract
  /*# vdp:3531:57 */
  assign n5655 = n5649 ? VBUS_DATA : n5654;
  /*# vdp:3531:57 */
  assign n5656 = n3829[47:32]; // extract
  /*# vdp:3531:57 */
  assign n5657 = n5650 ? VBUS_DATA : n5656;
  /*# vdp:3531:57 */
  assign n5658 = n3829[63:48]; // extract
  /*# vdp:3531:57 */
  assign n5659 = n5651 ? VBUS_DATA : n5658;
  /*# vdp:3531:57 */
  assign n5660 = {n5659, n5657, n5655, n5653};
  /*# vdp:3533:57 */
  assign n5661 = n4452[1]; // extract
  /*# vdp:3533:57 */
  assign n5662 = ~n5661;
  /*# vdp:3533:57 */
  assign n5663 = n4452[0]; // extract
  /*# vdp:3533:57 */
  assign n5664 = ~n5663;
  /*# vdp:3533:57 */
  assign n5665 = n5662 & n5664;
  /*# vdp:3533:57 */
  assign n5666 = n5662 & n5663;
  /*# vdp:3533:57 */
  assign n5667 = n5661 & n5664;
  /*# vdp:3533:57 */
  assign n5668 = n5661 & n5663;
  /*# vdp:3533:57 */
  assign n5669 = n3829[15:0]; // extract
  /*# vdp:3533:57 */
  assign n5670 = n5665 ? dt_dmav_data : n5669;
  /*# vdp:3533:57 */
  assign n5671 = n3829[31:16]; // extract
  /*# vdp:3533:57 */
  assign n5672 = n5666 ? dt_dmav_data : n5671;
  /*# vdp:3533:57 */
  assign n5673 = n3829[47:32]; // extract
  /*# vdp:3533:57 */
  assign n5674 = n5667 ? dt_dmav_data : n5673;
  /*# vdp:3533:57 */
  assign n5675 = n3829[63:48]; // extract
  /*# vdp:3533:57 */
  assign n5676 = n5668 ? dt_dmav_data : n5675;
  /*# vdp:3533:57 */
  assign n5677 = {n5676, n5674, n5672, n5670};
  /*# vdp:3535:49 */
  assign n5678 = n4458[1]; // extract
  /*# vdp:3535:49 */
  assign n5679 = ~n5678;
  /*# vdp:3535:49 */
  assign n5680 = n4458[0]; // extract
  /*# vdp:3535:49 */
  assign n5681 = ~n5680;
  /*# vdp:3535:49 */
  assign n5682 = n5679 & n5681;
  /*# vdp:3535:49 */
  assign n5683 = n5679 & n5680;
  /*# vdp:3535:49 */
  assign n5684 = n5678 & n5681;
  /*# vdp:3535:49 */
  assign n5685 = n5678 & n5680;
  /*# vdp:3535:49 */
  assign n5686 = n3830[3:0]; // extract
  /*# vdp:3535:49 */
  assign n5687 = n5682 ? n4460 : n5686;
  /*# vdp:3535:49 */
  assign n5688 = n3830[7:4]; // extract
  /*# vdp:3535:49 */
  assign n5689 = n5683 ? n4460 : n5688;
  /*# vdp:3535:49 */
  assign n5690 = n3830[11:8]; // extract
  /*# vdp:3535:49 */
  assign n5691 = n5684 ? n4460 : n5690;
  /*# vdp:3535:49 */
  assign n5692 = n3830[15:12]; // extract
  /*# vdp:3535:49 */
  assign n5693 = n5685 ? n4460 : n5692;
  /*# vdp:3535:49 */
  assign n5694 = {n5693, n5691, n5689, n5687};
  /*# vdp:3536:49 */
  assign n5695 = n4464[1]; // extract
  /*# vdp:3536:49 */
  assign n5696 = ~n5695;
  /*# vdp:3536:49 */
  assign n5697 = n4464[0]; // extract
  /*# vdp:3536:49 */
  assign n5698 = ~n5697;
  /*# vdp:3536:49 */
  assign n5699 = n5696 & n5698;
  /*# vdp:3536:49 */
  assign n5700 = n5696 & n5697;
  /*# vdp:3536:49 */
  assign n5701 = n5695 & n5698;
  /*# vdp:3536:49 */
  assign n5702 = n5695 & n5697;
  /*# vdp:3536:49 */
  assign n5703 = n3831[1:0]; // extract
  /*# vdp:3536:49 */
  assign n5704 = n5699 ? 2'b10 : n5703;
  /*# vdp:3536:49 */
  assign n5705 = n3831[3:2]; // extract
  /*# vdp:3536:49 */
  assign n5706 = n5700 ? 2'b10 : n5705;
  /*# vdp:3536:49 */
  assign n5707 = n3831[5:4]; // extract
  /*# vdp:3536:49 */
  assign n5708 = n5701 ? 2'b10 : n5707;
  /*# vdp:3536:49 */
  assign n5709 = n3831[7:6]; // extract
  /*# vdp:3536:49 */
  assign n5710 = n5702 ? 2'b10 : n5709;
  /*# vdp:3536:49 */
  assign n5711 = {n5710, n5708, n5706, n5704};
endmodule

