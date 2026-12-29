// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_gpu
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  iscolor,
   output irq_linecomp,
   output irq_vblanktmr,
   output irq_vblank,
   output irq_hblanktmr,
   output vertical,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   output [15:0] ram_addr,
   input  [15:0] ram_dataread,
   output [7:0] color_addr,
   input  [15:0] color_dataread,
   output [14:0] pixel_out_addr,
   output [11:0] pixel_out_data,
   output pixel_out_we,
   input  [15:0] sound_addr,
   output [15:0] sound_dataread,
   output sound_valid,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout,
   output [7:0] export_vtime);
  wire [7:0] disp_ctrl;
  wire [7:0] back_color;
  wire [7:0] line_cur;
  wire [7:0] line_cmp;
  wire [7:0] spr_base;
  wire [7:0] spr_first;
  wire [7:0] spr_count;
  wire [7:0] map_base;
  wire [7:0] scr2_win_x0;
  wire [7:0] scr2_win_y0;
  wire [7:0] scr2_win_x1;
  wire [7:0] scr2_win_y1;
  wire [7:0] spr_win_x0;
  wire [7:0] spr_win_y0;
  wire [7:0] spr_win_x1;
  wire [7:0] spr_win_y1;
  wire [7:0] scr1_x;
  wire [7:0] scr1_y;
  wire [7:0] scr2_x;
  wire [7:0] scr2_y;
  wire [7:0] lcd_ctrl;
  wire [7:0] lcd_icon;
  wire [7:0] lcd_vtotal;
  wire [7:0] lcd_vsync;
  wire lcd_icon_written;
  wire [7:0] disp_mode;
  wire [31:0] palettepool;
  wire [255:0] palette;
  wire [3:0] tmr_ctrl;
  wire [15:0] htmr_freq;
  wire [15:0] vtmr_freq;
  wire [15:0] htmr_ctr;
  wire [15:0] vtmr_ctr;
  wire tmr_ctrl_written;
  wire htmr_freq_h_written;
  wire htmr_freq_l_written;
  wire vtmr_freq_h_written;
  wire vtmr_freq_l_written;
  wire [559:0] reg_wired_or;
  wire [7:0] xcount;
  wire startline;
  wire newline;
  wire [7:0] liney;
  wire [7:0] lineynext;
  wire [7:0] displaycontrol;
  wire [7:0] backcolor;
  wire [7:0] screenmapbase;
  wire [7:0] scrollx1;
  wire [7:0] scrolly1;
  wire [7:0] scrollx2;
  wire [7:0] scrolly2;
  wire [7:0] scr2winx0;
  wire [7:0] scr2winy0;
  wire [7:0] scr2winx1;
  wire [7:0] scr2winy1;
  wire [7:0] spr2winx0;
  wire [7:0] spr2winy0;
  wire [7:0] spr2winx1;
  wire [7:0] spr2winy1;
  wire [2:0] memoryarbiter;
  wire spritedmaon;
  wire [6:0] spritedmacnt;
  wire [15:0] spritedmaaddr;
  wire [15:0] spritedmadata;
  wire [1:0] spritedmawait;
  wire [7:0] spritecount;
  wire [2:0] spritelinestate;
  wire [6:0] spritelinecounter;
  wire [4:0] spritesonline;
  wire [31:0] spritelinedata;
  wire [31:0] spritecolordata;
  wire spritesclearnext;
  wire spritesloadnext;
  wire [4:0] spritesloadindex;
  wire [31:0] spritesloaddata;
  wire depth2;
  wire isgray;
  wire [15:0] ram_address_bg0;
  wire [15:0] ram_address_bg1;
  wire [15:0] ram_address_spr;
  wire [15:0] ram_data_bg0;
  wire [15:0] ram_data_bg1;
  wire ram_valid_bg0;
  wire ram_valid_bg1;
  wire ram_valid_spr;
  wire tileactive_bg0;
  wire tileactive_bg1;
  wire tileactive_spr;
  wire tileactive_spr2;
  wire tileprio_spr;
  wire [3:0] tilepalette_bg0;
  wire [3:0] tilepalette_bg1;
  wire [3:0] tilepalette_spr;
  wire [3:0] tilepalette_spr2;
  wire [3:0] tilecolor_bg0;
  wire [3:0] tilecolor_bg1;
  wire [3:0] tilecolor_spr;
  wire [3:0] tilecolor_spr2;
  wire [2:0] palettecolor;
  wire [3:0] poolcolor;
  wire [11:0] colorall;
  wire [15:0] ss_gpu;
  wire [15:0] ss_gpu_back;
  wire [35:0] ss_timer;
  wire [35:0] ss_timer_back;
  wire ss_mixed;
  wire ss_mixed_back;
  wire [191:0] ss_wired_or;
  wire [7:0] gh_idisp_ctrl__bus_dout ;
  wire gh_idisp_ctrl__written ;
  wire [7:0] gh_iback_color__bus_dout ;
  wire gh_iback_color__written ;
  wire [7:0] gh_iline_cur__bus_dout ;
  wire [7:0] gh_iline_cur__dout ;
  wire gh_iline_cur__written ;
  wire [7:0] gh_iline_cmp__bus_dout ;
  wire gh_iline_cmp__written ;
  wire [7:0] gh_ispr_base__bus_dout ;
  wire gh_ispr_base__written ;
  wire [7:0] gh_ispr_first__bus_dout ;
  wire gh_ispr_first__written ;
  wire [7:0] gh_ispr_count__bus_dout ;
  wire gh_ispr_count__written ;
  wire [7:0] gh_imap_base__bus_dout ;
  wire gh_imap_base__written ;
  wire [7:0] gh_iscr2_win_x0__bus_dout ;
  wire gh_iscr2_win_x0__written ;
  wire [7:0] gh_iscr2_win_y0__bus_dout ;
  wire gh_iscr2_win_y0__written ;
  wire [7:0] gh_iscr2_win_x1__bus_dout ;
  wire gh_iscr2_win_x1__written ;
  wire [7:0] gh_iscr2_win_y1__bus_dout ;
  wire gh_iscr2_win_y1__written ;
  wire [7:0] gh_ispr_win_x0__bus_dout ;
  wire gh_ispr_win_x0__written ;
  wire [7:0] gh_ispr_win_y0__bus_dout ;
  wire gh_ispr_win_y0__written ;
  wire [7:0] gh_ispr_win_x1__bus_dout ;
  wire gh_ispr_win_x1__written ;
  wire [7:0] gh_ispr_win_y1__bus_dout ;
  wire gh_ispr_win_y1__written ;
  wire [7:0] gh_iscr1_x__bus_dout ;
  wire gh_iscr1_x__written ;
  wire [7:0] gh_iscr1_y__bus_dout ;
  wire gh_iscr1_y__written ;
  wire [7:0] gh_iscr2_x__bus_dout ;
  wire gh_iscr2_x__written ;
  wire [7:0] gh_iscr2_y__bus_dout ;
  wire gh_iscr2_y__written ;
  wire [7:0] gh_ilcd_ctrl__bus_dout ;
  wire gh_ilcd_ctrl__written ;
  wire [7:0] gh_ilcd_icon__bus_dout ;
  wire [7:0] gh_ilcd_vtotal__bus_dout ;
  wire gh_ilcd_vtotal__written ;
  wire [7:0] gh_ilcd_vsync__bus_dout ;
  wire gh_ilcd_vsync__written ;
  wire [7:0] gh_idisp_mode__bus_dout ;
  wire gh_idisp_mode__written ;
  wire [7:0] n15004;
  wire [7:0] \greg_palettepool[0]_ireg_palettepool.bus_dout ;
  wire [7:0] \greg_palettepool[0]_ireg_palettepool.dout ;
  wire \greg_palettepool[0]_ireg_palettepool.written ;
  wire [7:0] n15007;
  wire [7:0] \greg_palettepool[1]_ireg_palettepool.bus_dout ;
  wire [7:0] \greg_palettepool[1]_ireg_palettepool.dout ;
  wire \greg_palettepool[1]_ireg_palettepool.written ;
  wire [7:0] n15010;
  wire [7:0] \greg_palettepool[2]_ireg_palettepool.bus_dout ;
  wire [7:0] \greg_palettepool[2]_ireg_palettepool.dout ;
  wire \greg_palettepool[2]_ireg_palettepool.written ;
  wire [7:0] n15013;
  wire [7:0] \greg_palettepool[3]_ireg_palettepool.bus_dout ;
  wire [7:0] \greg_palettepool[3]_ireg_palettepool.dout ;
  wire \greg_palettepool[3]_ireg_palettepool.written ;
  wire [7:0] n15016;
  wire [7:0] \greg_palette[0]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[0]_ireg_palette.dout ;
  wire \greg_palette[0]_ireg_palette.written ;
  wire [2:0] n15019;
  wire [3:0] n15021;
  wire [4:0] n15023;
  wire [2:0] n15024;
  wire [7:0] n15025;
  wire [7:0] \greg_palette[1]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[1]_ireg_palette.dout ;
  wire \greg_palette[1]_ireg_palette.written ;
  wire [2:0] n15028;
  wire [3:0] n15030;
  wire [4:0] n15032;
  wire [2:0] n15033;
  wire [7:0] n15034;
  wire [7:0] \greg_palette[2]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[2]_ireg_palette.dout ;
  wire \greg_palette[2]_ireg_palette.written ;
  wire [2:0] n15037;
  wire [3:0] n15039;
  wire [4:0] n15041;
  wire [2:0] n15042;
  wire [7:0] n15043;
  wire [7:0] \greg_palette[3]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[3]_ireg_palette.dout ;
  wire \greg_palette[3]_ireg_palette.written ;
  wire [2:0] n15046;
  wire [3:0] n15048;
  wire [4:0] n15050;
  wire [2:0] n15051;
  wire [7:0] n15052;
  wire [7:0] \greg_palette[4]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[4]_ireg_palette.dout ;
  wire \greg_palette[4]_ireg_palette.written ;
  wire [2:0] n15055;
  wire [3:0] n15057;
  wire [4:0] n15059;
  wire [2:0] n15060;
  wire [7:0] n15061;
  wire [7:0] \greg_palette[5]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[5]_ireg_palette.dout ;
  wire \greg_palette[5]_ireg_palette.written ;
  wire [2:0] n15064;
  wire [3:0] n15066;
  wire [4:0] n15068;
  wire [2:0] n15069;
  wire [7:0] n15070;
  wire [7:0] \greg_palette[6]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[6]_ireg_palette.dout ;
  wire \greg_palette[6]_ireg_palette.written ;
  wire [2:0] n15073;
  wire [3:0] n15075;
  wire [4:0] n15077;
  wire [2:0] n15078;
  wire [7:0] n15079;
  wire [7:0] \greg_palette[7]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[7]_ireg_palette.dout ;
  wire \greg_palette[7]_ireg_palette.written ;
  wire [2:0] n15082;
  wire [3:0] n15084;
  wire [4:0] n15086;
  wire [2:0] n15087;
  wire [7:0] n15088;
  wire [7:0] \greg_palette[8]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[8]_ireg_palette.dout ;
  wire \greg_palette[8]_ireg_palette.written ;
  wire [2:0] n15091;
  wire [3:0] n15093;
  wire [4:0] n15095;
  wire [2:0] n15096;
  wire [7:0] n15097;
  wire [7:0] \greg_palette[9]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[9]_ireg_palette.dout ;
  wire \greg_palette[9]_ireg_palette.written ;
  wire [2:0] n15100;
  wire [3:0] n15102;
  wire [4:0] n15104;
  wire [2:0] n15105;
  wire [7:0] n15106;
  wire [7:0] \greg_palette[10]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[10]_ireg_palette.dout ;
  wire \greg_palette[10]_ireg_palette.written ;
  wire [2:0] n15109;
  wire [3:0] n15111;
  wire [4:0] n15113;
  wire [2:0] n15114;
  wire [7:0] n15115;
  wire [7:0] \greg_palette[11]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[11]_ireg_palette.dout ;
  wire \greg_palette[11]_ireg_palette.written ;
  wire [2:0] n15118;
  wire [3:0] n15120;
  wire [4:0] n15122;
  wire [2:0] n15123;
  wire [7:0] n15124;
  wire [7:0] \greg_palette[12]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[12]_ireg_palette.dout ;
  wire \greg_palette[12]_ireg_palette.written ;
  wire [2:0] n15127;
  wire [3:0] n15129;
  wire [4:0] n15131;
  wire [2:0] n15132;
  wire [7:0] n15133;
  wire [7:0] \greg_palette[13]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[13]_ireg_palette.dout ;
  wire \greg_palette[13]_ireg_palette.written ;
  wire [2:0] n15136;
  wire [3:0] n15138;
  wire [4:0] n15140;
  wire [2:0] n15141;
  wire [7:0] n15142;
  wire [7:0] \greg_palette[14]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[14]_ireg_palette.dout ;
  wire \greg_palette[14]_ireg_palette.written ;
  wire [2:0] n15145;
  wire [3:0] n15147;
  wire [4:0] n15149;
  wire [2:0] n15150;
  wire [7:0] n15151;
  wire [7:0] \greg_palette[15]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[15]_ireg_palette.dout ;
  wire \greg_palette[15]_ireg_palette.written ;
  wire [2:0] n15154;
  wire [3:0] n15156;
  wire [4:0] n15158;
  wire [2:0] n15159;
  wire [7:0] n15160;
  wire [7:0] \greg_palette[16]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[16]_ireg_palette.dout ;
  wire \greg_palette[16]_ireg_palette.written ;
  wire [2:0] n15163;
  wire [3:0] n15165;
  wire [4:0] n15167;
  wire [2:0] n15168;
  wire [7:0] n15169;
  wire [7:0] \greg_palette[17]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[17]_ireg_palette.dout ;
  wire \greg_palette[17]_ireg_palette.written ;
  wire [2:0] n15172;
  wire [3:0] n15174;
  wire [4:0] n15176;
  wire [2:0] n15177;
  wire [7:0] n15178;
  wire [7:0] \greg_palette[18]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[18]_ireg_palette.dout ;
  wire \greg_palette[18]_ireg_palette.written ;
  wire [2:0] n15181;
  wire [3:0] n15183;
  wire [4:0] n15185;
  wire [2:0] n15186;
  wire [7:0] n15187;
  wire [7:0] \greg_palette[19]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[19]_ireg_palette.dout ;
  wire \greg_palette[19]_ireg_palette.written ;
  wire [2:0] n15190;
  wire [3:0] n15192;
  wire [4:0] n15194;
  wire [2:0] n15195;
  wire [7:0] n15196;
  wire [7:0] \greg_palette[20]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[20]_ireg_palette.dout ;
  wire \greg_palette[20]_ireg_palette.written ;
  wire [2:0] n15199;
  wire [3:0] n15201;
  wire [4:0] n15203;
  wire [2:0] n15204;
  wire [7:0] n15205;
  wire [7:0] \greg_palette[21]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[21]_ireg_palette.dout ;
  wire \greg_palette[21]_ireg_palette.written ;
  wire [2:0] n15208;
  wire [3:0] n15210;
  wire [4:0] n15212;
  wire [2:0] n15213;
  wire [7:0] n15214;
  wire [7:0] \greg_palette[22]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[22]_ireg_palette.dout ;
  wire \greg_palette[22]_ireg_palette.written ;
  wire [2:0] n15217;
  wire [3:0] n15219;
  wire [4:0] n15221;
  wire [2:0] n15222;
  wire [7:0] n15223;
  wire [7:0] \greg_palette[23]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[23]_ireg_palette.dout ;
  wire \greg_palette[23]_ireg_palette.written ;
  wire [2:0] n15226;
  wire [3:0] n15228;
  wire [4:0] n15230;
  wire [2:0] n15231;
  wire [7:0] n15232;
  wire [7:0] \greg_palette[24]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[24]_ireg_palette.dout ;
  wire \greg_palette[24]_ireg_palette.written ;
  wire [2:0] n15235;
  wire [3:0] n15237;
  wire [4:0] n15239;
  wire [2:0] n15240;
  wire [7:0] n15241;
  wire [7:0] \greg_palette[25]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[25]_ireg_palette.dout ;
  wire \greg_palette[25]_ireg_palette.written ;
  wire [2:0] n15244;
  wire [3:0] n15246;
  wire [4:0] n15248;
  wire [2:0] n15249;
  wire [7:0] n15250;
  wire [7:0] \greg_palette[26]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[26]_ireg_palette.dout ;
  wire \greg_palette[26]_ireg_palette.written ;
  wire [2:0] n15253;
  wire [3:0] n15255;
  wire [4:0] n15257;
  wire [2:0] n15258;
  wire [7:0] n15259;
  wire [7:0] \greg_palette[27]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[27]_ireg_palette.dout ;
  wire \greg_palette[27]_ireg_palette.written ;
  wire [2:0] n15262;
  wire [3:0] n15264;
  wire [4:0] n15266;
  wire [2:0] n15267;
  wire [7:0] n15268;
  wire [7:0] \greg_palette[28]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[28]_ireg_palette.dout ;
  wire \greg_palette[28]_ireg_palette.written ;
  wire [2:0] n15271;
  wire [3:0] n15273;
  wire [4:0] n15275;
  wire [2:0] n15276;
  wire [7:0] n15277;
  wire [7:0] \greg_palette[29]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[29]_ireg_palette.dout ;
  wire \greg_palette[29]_ireg_palette.written ;
  wire [2:0] n15280;
  wire [3:0] n15282;
  wire [4:0] n15284;
  wire [2:0] n15285;
  wire [7:0] n15286;
  wire [7:0] \greg_palette[30]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[30]_ireg_palette.dout ;
  wire \greg_palette[30]_ireg_palette.written ;
  wire [2:0] n15289;
  wire [3:0] n15291;
  wire [4:0] n15293;
  wire [2:0] n15294;
  wire [7:0] n15295;
  wire [7:0] \greg_palette[31]_ireg_palette.bus_dout ;
  wire [7:0] \greg_palette[31]_ireg_palette.dout ;
  wire \greg_palette[31]_ireg_palette.written ;
  wire [2:0] n15298;
  wire [3:0] n15300;
  wire [4:0] n15302;
  wire [2:0] n15303;
  wire [7:0] n15304;
  wire [7:0] gh_itmr_ctrl__bus_dout ;
  wire [3:0] gh_itmr_ctrl__dout ;
  wire [7:0] gh_ihtmr_freq_h__bus_dout ;
  wire [7:0] gh_ihtmr_freq_h__dout ;
  wire [7:0] n15309;
  wire [7:0] gh_ihtmr_freq_l__bus_dout ;
  wire [7:0] gh_ihtmr_freq_l__dout ;
  wire [7:0] n15313;
  wire [7:0] gh_ivtmr_freq_h__bus_dout ;
  wire [7:0] gh_ivtmr_freq_h__dout ;
  wire [7:0] n15317;
  wire [7:0] gh_ivtmr_freq_l__bus_dout ;
  wire [7:0] gh_ivtmr_freq_l__dout ;
  wire [7:0] n15321;
  wire [7:0] gh_ihtmr_ctr_h__bus_dout ;
  wire [7:0] gh_ihtmr_ctr_h__dout ;
  wire gh_ihtmr_ctr_h__written ;
  wire [7:0] n15325;
  wire [7:0] gh_ihtmr_ctr_l__bus_dout ;
  wire [7:0] gh_ihtmr_ctr_l__dout ;
  wire gh_ihtmr_ctr_l__written ;
  wire [7:0] n15327;
  wire [7:0] gh_ivtmr_ctr_h__bus_dout ;
  wire [7:0] gh_ivtmr_ctr_h__dout ;
  wire gh_ivtmr_ctr_h__written ;
  wire [7:0] n15329;
  wire [7:0] gh_ivtmr_ctr_l__bus_dout ;
  wire [7:0] gh_ivtmr_ctr_l__dout ;
  wire gh_ivtmr_ctr_l__written ;
  wire [7:0] n15331;
  wire [7:0] n15335;
  wire [7:0] n15336;
  wire [7:0] n15337;
  wire [7:0] n15338;
  wire [7:0] n15339;
  wire [7:0] n15340;
  wire [7:0] n15341;
  wire [7:0] n15342;
  wire [7:0] n15343;
  wire [7:0] n15344;
  wire [7:0] n15345;
  wire [7:0] n15346;
  wire [7:0] n15347;
  wire [7:0] n15348;
  wire [7:0] n15349;
  wire [7:0] n15350;
  wire [7:0] n15351;
  wire [7:0] n15352;
  wire [7:0] n15353;
  wire [7:0] n15354;
  wire [7:0] n15355;
  wire [7:0] n15356;
  wire [7:0] n15357;
  wire [7:0] n15358;
  wire [7:0] n15359;
  wire [7:0] n15360;
  wire [7:0] n15361;
  wire [7:0] n15362;
  wire [7:0] n15363;
  wire [7:0] n15364;
  wire [7:0] n15365;
  wire [7:0] n15366;
  wire [7:0] n15367;
  wire [7:0] n15368;
  wire [7:0] n15369;
  wire [7:0] n15370;
  wire [7:0] n15371;
  wire [7:0] n15372;
  wire [7:0] n15373;
  wire [7:0] n15374;
  wire [7:0] n15375;
  wire [7:0] n15376;
  wire [7:0] n15377;
  wire [7:0] n15378;
  wire [7:0] n15379;
  wire [7:0] n15380;
  wire [7:0] n15381;
  wire [7:0] n15382;
  wire [7:0] n15383;
  wire [7:0] n15384;
  wire [7:0] n15385;
  wire [7:0] n15386;
  wire [7:0] n15387;
  wire [7:0] n15388;
  wire [7:0] n15389;
  wire [7:0] n15390;
  wire [7:0] n15391;
  wire [7:0] n15392;
  wire [7:0] n15393;
  wire [7:0] n15394;
  wire [7:0] n15395;
  wire [7:0] n15396;
  wire [7:0] n15397;
  wire [7:0] n15398;
  wire [7:0] n15399;
  wire [7:0] n15400;
  wire [7:0] n15401;
  wire [7:0] n15402;
  wire [7:0] n15403;
  wire [7:0] n15404;
  wire [7:0] n15405;
  wire [7:0] n15406;
  wire [7:0] n15407;
  wire [7:0] n15408;
  wire [7:0] n15409;
  wire [7:0] n15410;
  wire [7:0] n15411;
  wire [7:0] n15412;
  wire [7:0] n15413;
  wire [7:0] n15414;
  wire [7:0] n15415;
  wire [7:0] n15416;
  wire [7:0] n15417;
  wire [7:0] n15418;
  wire [7:0] n15419;
  wire [7:0] n15420;
  wire [7:0] n15421;
  wire [7:0] n15422;
  wire [7:0] n15423;
  wire [7:0] n15424;
  wire [7:0] n15425;
  wire [7:0] n15426;
  wire [7:0] n15427;
  wire [7:0] n15428;
  wire [7:0] n15429;
  wire [7:0] n15430;
  wire [7:0] n15431;
  wire [7:0] n15432;
  wire [7:0] n15433;
  wire [7:0] n15434;
  wire [7:0] n15435;
  wire [7:0] n15436;
  wire [7:0] n15437;
  wire [7:0] n15438;
  wire [7:0] n15439;
  wire [7:0] n15440;
  wire [7:0] n15441;
  wire [7:0] n15442;
  wire [7:0] n15443;
  wire [7:0] n15444;
  wire [7:0] n15445;
  wire [7:0] n15446;
  wire [7:0] n15447;
  wire [7:0] n15448;
  wire [7:0] n15449;
  wire [7:0] n15450;
  wire [7:0] n15451;
  wire [7:0] n15452;
  wire [7:0] n15453;
  wire [7:0] n15454;
  wire [7:0] n15455;
  wire [7:0] n15456;
  wire [7:0] n15457;
  wire [7:0] n15458;
  wire [7:0] n15459;
  wire [7:0] n15460;
  wire [7:0] n15461;
  wire [7:0] n15462;
  wire [7:0] n15463;
  wire [7:0] n15464;
  wire [7:0] n15465;
  wire [7:0] n15466;
  wire [7:0] n15467;
  wire [7:0] n15468;
  wire [7:0] n15469;
  wire [7:0] n15470;
  wire [7:0] n15471;
  wire [7:0] n15472;
  wire [7:0] n15473;
  wire [30:0] n15476;
  wire n15478;
  wire [30:0] n15479;
  wire n15481;
  wire n15482;
  wire n15483;
  wire n15484;
  wire [30:0] n15485;
  wire n15487;
  wire n15488;
  wire n15489;
  wire [30:0] n15492;
  wire n15494;
  wire [7:0] n15496;
  wire n15497;
  wire [30:0] n15498;
  wire n15500;
  wire [30:0] n15501;
  wire n15503;
  wire n15504;
  wire n15505;
  wire n15506;
  wire n15507;
  wire [30:0] n15510;
  wire n15512;
  wire [30:0] n15513;
  wire n15515;
  wire n15516;
  wire n15517;
  wire [30:0] n15520;
  wire n15522;
  wire n15523;
  wire n15524;
  wire [30:0] n15525;
  wire n15527;
  wire n15528;
  wire n15529;
  wire [63:0] gh_iss_gpu__bus_dout ;
  wire [63:0] gh_iss_timer__bus_dout ;
  wire [63:0] gh_iss_mixed__bus_dout ;
  wire [63:0] n15540;
  wire [63:0] n15541;
  wire [63:0] n15542;
  wire [63:0] n15543;
  wire [63:0] n15544;
  wire [7:0] n15549;
  wire [7:0] n15550;
  wire [15:0] n15551;
  wire [15:0] n15552;
  wire [3:0] n15553;
  wire [3:0] n15554;
  wire n15555;
  wire n15557;
  wire [3:0] n15559;
  wire n15560;
  wire [15:0] n15561;
  wire n15562;
  wire [15:0] n15563;
  wire n15564;
  wire [7:0] n15566;
  wire [15:0] n15567;
  wire [15:0] n15568;
  wire [7:0] n15569;
  wire [15:0] n15570;
  wire [15:0] n15571;
  wire [1:0] n15572;
  wire [1:0] n15573;
  wire [1:0] n15574;
  wire [15:0] n15575;
  wire n15576;
  wire [7:0] n15578;
  wire [15:0] n15579;
  wire [15:0] n15580;
  wire [7:0] n15581;
  wire [15:0] n15582;
  wire [15:0] n15583;
  wire [1:0] n15584;
  wire [15:0] n15585;
  wire [7:0] n15587;
  wire [30:0] n15588;
  wire n15590;
  wire [30:0] n15591;
  wire n15593;
  wire n15594;
  wire [7:0] n15596;
  wire [7:0] n15598;
  wire [7:0] n15600;
  wire [30:0] n15601;
  wire n15603;
  wire [7:0] n15605;
  wire [7:0] n15607;
  wire [30:0] n15608;
  wire n15610;
  wire n15611;
  wire [30:0] n15612;
  wire n15614;
  wire n15615;
  wire [15:0] n15617;
  wire [30:0] n15618;
  wire n15620;
  wire n15621;
  wire n15623;
  wire n15624;
  wire n15628;
  wire [15:0] n15629;
  wire n15631;
  wire n15635;
  wire n15637;
  wire n15639;
  wire [30:0] n15640;
  wire n15642;
  wire n15643;
  wire [15:0] n15645;
  wire [30:0] n15646;
  wire n15648;
  wire n15649;
  wire n15651;
  wire n15652;
  wire n15656;
  wire [15:0] n15657;
  wire n15659;
  wire n15663;
  wire n15664;
  wire n15665;
  wire n15666;
  wire n15667;
  wire n15668;
  wire n15669;
  wire n15670;
  wire n15671;
  wire [15:0] n15672;
  wire n15673;
  wire [15:0] n15674;
  wire n15692;
  wire [7:0] n15693;
  wire [3:0] n15694;
  wire [3:0] n15695;
  wire [15:0] n15696;
  wire [15:0] n15697;
  wire [7:0] n15698;
  wire n15699;
  wire [7:0] n15700;
  wire n15701;
  wire [7:0] n15702;
  wire n15703;
  wire [7:0] n15704;
  wire n15705;
  wire [7:0] n15706;
  wire n15707;
  wire [7:0] n15708;
  wire n15709;
  wire [7:0] n15710;
  wire n15711;
  wire [7:0] n15712;
  wire n15713;
  wire [7:0] n15714;
  wire n15715;
  wire [7:0] n15716;
  wire n15717;
  wire [7:0] n15718;
  wire n15719;
  wire [7:0] n15720;
  wire n15721;
  wire [7:0] n15722;
  wire n15723;
  wire [7:0] n15724;
  wire n15725;
  wire [7:0] n15726;
  wire n15727;
  wire [7:0] n15728;
  wire n15729;
  wire [7:0] n15730;
  wire n15731;
  wire [7:0] n15732;
  wire [7:0] n15733;
  wire [3:0] n15734;
  wire [15:0] n15735;
  wire [15:0] n15736;
  wire [7:0] n15737;
  wire [7:0] n15739;
  wire [7:0] n15741;
  wire [7:0] n15742;
  wire [7:0] n15743;
  wire [7:0] n15744;
  wire [7:0] n15745;
  wire [7:0] n15746;
  wire [7:0] n15747;
  wire [7:0] n15748;
  wire [7:0] n15749;
  wire [7:0] n15750;
  wire [7:0] n15751;
  wire [7:0] n15752;
  wire [7:0] n15753;
  wire [7:0] n15754;
  wire [7:0] n15755;
  wire [7:0] n15756;
  wire [30:0] n15825;
  wire n15827;
  wire [30:0] n15828;
  wire n15830;
  wire n15831;
  wire n15832;
  wire [30:0] n15835;
  wire n15837;
  wire n15838;
  wire [1:0] n15841;
  wire n15843;
  wire n15844;
  wire [1:0] n15847;
  wire n15849;
  wire n15850;
  wire n15855;
  wire n15857;
  wire n15858;
  wire n15860;
  wire n15861;
  wire n15862;
  wire [2:0] n15871;
  wire [30:0] n15872;
  wire n15874;
  wire n15876;
  wire n15878;
  wire n15880;
  wire n15882;
  wire n15884;
  wire n15886;
  wire n15888;
  wire [7:0] n15889;
  reg [15:0] n15890;
  wire [30:0] n15891;
  wire n15893;
  wire n15895;
  wire n15897;
  wire n15899;
  wire n15901;
  wire n15903;
  wire n15905;
  wire n15907;
  wire [7:0] n15908;
  reg [15:0] n15909;
  reg n15913;
  reg [15:0] n15915;
  reg [15:0] n15916;
  reg n15919;
  reg n15923;
  wire [30:0] n15951;
  wire [31:0] n15952;
  wire n15954;
  wire [30:0] n15955;
  wire [31:0] n15956;
  wire n15958;
  wire n15959;
  wire n15960;
  wire [30:0] n15967;
  wire n15969;
  wire n15970;
  wire [30:0] n15971;
  wire n15973;
  wire [7:0] n15976;
  wire [1:0] n15977;
  wire n15979;
  wire [4:0] n15980;
  wire [6:0] n15982;
  wire [6:0] n15983;
  wire [13:0] n15984;
  wire [15:0] n15986;
  wire [5:0] n15987;
  wire [6:0] n15989;
  wire [6:0] n15990;
  wire [13:0] n15991;
  wire [15:0] n15993;
  wire [15:0] n15994;
  wire n15996;
  wire [6:0] n15998;
  wire [15:0] n15999;
  wire [1:0] n16001;
  wire [31:0] n16003;
  wire n16005;
  wire [31:0] n16006;
  wire [31:0] n16008;
  wire [1:0] n16009;
  wire [30:0] n16010;
  wire [31:0] n16011;
  wire n16013;
  wire [30:0] n16014;
  wire [31:0] n16015;
  wire n16017;
  wire n16018;
  wire n16019;
  wire [15:0] n16021;
  wire n16022;
  wire [31:0] n16026;
  wire [31:0] n16028;
  wire [31:0] n16030;
  wire [31:0] n16031;
  wire n16032;
  wire [31:0] n16033;
  wire [31:0] n16035;
  wire [6:0] n16036;
  wire n16038;
  wire n16041;
  wire [15:0] n16043;
  wire n16045;
  wire n16046;
  wire n16047;
  wire [6:0] n16048;
  wire [15:0] n16049;
  wire [15:0] n16050;
  wire n16051;
  wire n16053;
  wire [6:0] n16054;
  wire [15:0] n16055;
  wire [15:0] n16056;
  wire [1:0] n16057;
  wire [30:0] n16059;
  wire n16061;
  wire [30:0] n16062;
  wire n16064;
  wire [30:0] n16065;
  wire n16067;
  wire n16068;
  wire n16069;
  wire [31:0] n16070;
  wire n16072;
  wire n16075;
  wire [2:0] n16076;
  wire [6:0] n16078;
  wire [4:0] n16080;
  wire n16083;
  wire n16085;
  wire n16091;
  wire [7:0] n16092;
  wire [7:0] n16093;
  wire [30:0] n16094;
  wire n16096;
  wire [7:0] n16097;
  wire [7:0] n16098;
  wire n16099;
  wire [2:0] n16100;
  wire [2:0] n16102;
  wire [2:0] n16103;
  wire [2:0] n16104;
  wire n16105;
  wire n16106;
  wire n16107;
  wire [8:0] n16108;
  wire [11:0] n16109;
  wire [12:0] n16111;
  wire [15:0] n16113;
  wire [15:0] n16114;
  wire [15:0] n16115;
  wire n16116;
  wire n16117;
  wire n16118;
  wire n16119;
  wire [8:0] n16120;
  wire [11:0] n16121;
  wire [12:0] n16123;
  wire [13:0] n16125;
  wire [15:0] n16127;
  wire [15:0] n16128;
  wire [15:0] n16129;
  wire n16130;
  wire n16131;
  wire [8:0] n16132;
  wire [11:0] n16133;
  wire [12:0] n16135;
  wire [15:0] n16137;
  wire [15:0] n16138;
  wire [15:0] n16139;
  wire n16140;
  wire n16141;
  wire n16142;
  wire [8:0] n16143;
  wire [11:0] n16144;
  wire [12:0] n16146;
  wire [13:0] n16148;
  wire [15:0] n16150;
  wire [15:0] n16151;
  wire [15:0] n16152;
  wire [2:0] n16154;
  wire [31:0] n16158;
  wire [31:0] n16160;
  wire [31:0] n16161;
  wire n16162;
  wire [31:0] n16163;
  wire [31:0] n16165;
  wire [6:0] n16166;
  wire [2:0] n16169;
  wire [6:0] n16170;
  wire [2:0] n16171;
  wire [6:0] n16172;
  wire n16173;
  wire [15:0] n16174;
  wire n16180;
  wire [2:0] n16183;
  wire [15:0] n16184;
  wire [15:0] n16185;
  wire n16186;
  wire n16187;
  wire n16189;
  wire [31:0] n16190;
  wire [31:0] n16192;
  wire [31:0] n16193;
  wire n16194;
  wire [31:0] n16195;
  wire [31:0] n16197;
  wire [6:0] n16198;
  wire [2:0] n16201;
  wire [31:0] n16203;
  wire n16205;
  wire [31:0] n16206;
  wire [31:0] n16208;
  wire [4:0] n16209;
  wire [2:0] n16211;
  wire [2:0] n16213;
  wire n16214;
  wire [6:0] n16215;
  wire n16216;
  wire [4:0] n16217;
  wire [15:0] n16218;
  wire [15:0] n16219;
  wire n16222;
  wire [4:0] n16223;
  wire [31:0] n16224;
  wire n16226;
  wire [4:0] n16227;
  reg [2:0] n16230;
  reg [6:0] n16232;
  reg [4:0] n16234;
  reg [31:0] n16236;
  wire [15:0] n16237;
  reg [15:0] n16239;
  wire [15:0] n16240;
  reg [15:0] n16242;
  reg n16245;
  reg n16249;
  reg [4:0] n16252;
  reg [31:0] n16254;
  wire n16255;
  wire n16256;
  reg n16258;
  wire n16259;
  wire n16260;
  reg n16262;
  wire [13:0] n16263;
  wire [13:0] n16264;
  reg [13:0] n16266;
  wire n16276;
  wire [31:0] n16283;
  wire [15:0] n16289;
  wire n16332;
  wire n16333;
  wire n16334;
  wire [3:0] n16335;
  localparam n16336 = 1'b0;
  localparam n16337 = 1'b0;
  localparam [7:0] n16338 = 8'b00000000;
  localparam [7:0] n16339 = 8'b00000000;
  localparam [7:0] n16340 = 8'b00000000;
  localparam [7:0] n16341 = 8'b00000000;
  wire n16346;
  wire n16347;
  wire n16348;
  wire [3:0] n16349;
  wire n16350;
  wire n16351;
  wire n16356;
  wire n16357;
  wire n16358;
  wire [31:0] n16373;
  wire n16375;
  wire n16376;
  wire [31:0] n16377;
  wire [31:0] n16379;
  wire [14:0] n16380;
  wire [14:0] n16381;
  wire [30:0] n16382;
  wire n16384;
  wire n16385;
  wire [30:0] n16386;
  wire [31:0] n16387;
  wire [31:0] n16389;
  wire [14:0] n16390;
  wire [30:0] n16392;
  wire n16394;
  wire [30:0] n16395;
  wire n16397;
  wire n16398;
  wire [30:0] n16399;
  wire n16401;
  wire n16402;
  wire n16405;
  wire n16407;
  wire n16408;
  wire n16409;
  wire n16410;
  wire n16411;
  wire n16412;
  wire n16415;
  wire n16418;
  wire n16419;
  wire n16420;
  wire n16421;
  wire n16422;
  wire n16423;
  wire n16426;
  wire n16429;
  wire n16430;
  wire n16431;
  wire n16432;
  wire n16433;
  wire n16434;
  wire n16437;
  wire n16440;
  wire n16441;
  wire n16442;
  wire n16443;
  wire n16444;
  wire n16445;
  wire n16448;
  wire n16450;
  wire n16451;
  wire n16452;
  wire [1:0] n16453;
  wire [30:0] n16454;
  wire [31:0] n16455;
  wire [31:0] n16457;
  wire [31:0] n16459;
  wire [4:0] n16460;
  wire [4:0] n16462;
  wire n16466;
  wire [30:0] n16467;
  wire [31:0] n16468;
  wire [31:0] n16470;
  wire [31:0] n16472;
  wire [4:0] n16473;
  wire [4:0] n16475;
  wire n16479;
  wire [30:0] n16480;
  wire [31:0] n16481;
  wire [31:0] n16483;
  wire [31:0] n16485;
  wire [4:0] n16486;
  wire [4:0] n16488;
  wire n16492;
  wire [30:0] n16493;
  wire [31:0] n16494;
  wire [31:0] n16496;
  wire [31:0] n16498;
  wire [4:0] n16499;
  wire [4:0] n16501;
  wire n16505;
  wire [3:0] n16506;
  reg [2:0] n16507;
  wire [1:0] n16508;
  wire [30:0] n16509;
  wire [31:0] n16510;
  wire [31:0] n16512;
  wire [31:0] n16514;
  wire [4:0] n16515;
  wire [4:0] n16517;
  wire n16521;
  wire [30:0] n16522;
  wire [31:0] n16523;
  wire [31:0] n16525;
  wire [31:0] n16527;
  wire [4:0] n16528;
  wire [4:0] n16530;
  wire n16534;
  wire [30:0] n16535;
  wire [31:0] n16536;
  wire [31:0] n16538;
  wire [31:0] n16540;
  wire [4:0] n16541;
  wire [4:0] n16543;
  wire n16547;
  wire [30:0] n16548;
  wire [31:0] n16549;
  wire [31:0] n16551;
  wire [31:0] n16553;
  wire [4:0] n16554;
  wire [4:0] n16556;
  wire n16560;
  wire [3:0] n16561;
  reg [2:0] n16562;
  wire [1:0] n16563;
  wire [30:0] n16564;
  wire [31:0] n16565;
  wire [31:0] n16567;
  wire [31:0] n16569;
  wire [4:0] n16570;
  wire [4:0] n16572;
  wire n16576;
  wire [30:0] n16577;
  wire [31:0] n16578;
  wire [31:0] n16580;
  wire [31:0] n16582;
  wire [4:0] n16583;
  wire [4:0] n16585;
  wire n16589;
  wire [30:0] n16590;
  wire [31:0] n16591;
  wire [31:0] n16593;
  wire [31:0] n16595;
  wire [4:0] n16596;
  wire [4:0] n16598;
  wire n16602;
  wire [30:0] n16603;
  wire [31:0] n16604;
  wire [31:0] n16606;
  wire [31:0] n16608;
  wire [4:0] n16609;
  wire [4:0] n16611;
  wire n16615;
  wire [3:0] n16616;
  reg [2:0] n16617;
  wire [1:0] n16618;
  wire [30:0] n16619;
  wire [31:0] n16620;
  wire [31:0] n16622;
  wire [31:0] n16624;
  wire [4:0] n16625;
  wire [4:0] n16627;
  wire n16631;
  wire [30:0] n16632;
  wire [31:0] n16633;
  wire [31:0] n16635;
  wire [31:0] n16637;
  wire [4:0] n16638;
  wire [4:0] n16640;
  wire n16644;
  wire [30:0] n16645;
  wire [31:0] n16646;
  wire [31:0] n16648;
  wire [31:0] n16650;
  wire [4:0] n16651;
  wire [4:0] n16653;
  wire n16657;
  wire [30:0] n16658;
  wire [31:0] n16659;
  wire [31:0] n16661;
  wire [31:0] n16663;
  wire [4:0] n16664;
  wire [4:0] n16666;
  wire n16670;
  wire [3:0] n16671;
  reg [2:0] n16672;
  wire [2:0] n16673;
  wire [2:0] n16674;
  wire [2:0] n16675;
  wire [2:0] n16676;
  wire [2:0] n16677;
  wire n16678;
  wire [1:0] n16679;
  wire [1:0] n16682;
  wire [3:0] n16686;
  wire [1:0] n16687;
  wire [1:0] n16690;
  wire [3:0] n16694;
  wire [3:0] n16695;
  wire [7:0] n16696;
  wire [11:0] n16697;
  wire n16698;
  wire n16699;
  wire n16700;
  wire [7:0] n16701;
  wire [7:0] n16702;
  wire [7:0] n16703;
  wire [7:0] n16704;
  wire [7:0] n16705;
  wire [7:0] n16706;
  wire [11:0] n16707;
  wire [7:0] n16708;
  wire [11:0] n16709;
  wire [11:0] n16712;
  wire n16714;
  wire [14:0] n16715;
  wire n16718;
  wire n16720;
  wire n16722;
  wire n16729;
  wire n16732;
  wire n16735;
  wire n16737;
  wire n16739;
  wire [31:0] n16772;
  wire [255:0] n16773;
  wire [15:0] n16774;
  wire [15:0] n16775;
  wire [559:0] n16776;
  wire [15:0] n16777;
  wire [35:0] n16778;
  wire [191:0] n16779;
  wire n16780;
  reg n16781;
  wire [15:0] n16782;
  reg [15:0] n16783;
  wire [7:0] n16784;
  reg [7:0] n16785;
  wire [14:0] n16786;
  reg [14:0] n16787;
  wire [11:0] n16788;
  reg [11:0] n16789;
  wire n16790;
  reg n16791;
  wire [15:0] n16792;
  reg [15:0] n16793;
  wire n16794;
  reg n16795;
  wire [7:0] n16796;
  reg [7:0] n16797;
  wire [3:0] n16798;
  reg [3:0] n16799;
  wire [15:0] n16800;
  reg [15:0] n16801;
  wire [15:0] n16802;
  reg [15:0] n16803;
  wire [7:0] n16804;
  reg [7:0] n16805;
  wire [7:0] n16806;
  reg [7:0] n16807;
  wire [7:0] n16808;
  reg [7:0] n16809;
  wire [7:0] n16810;
  reg [7:0] n16811;
  wire [7:0] n16812;
  reg [7:0] n16813;
  wire [7:0] n16814;
  reg [7:0] n16815;
  wire [7:0] n16816;
  reg [7:0] n16817;
  wire [7:0] n16818;
  reg [7:0] n16819;
  wire [7:0] n16820;
  reg [7:0] n16821;
  wire [7:0] n16822;
  reg [7:0] n16823;
  wire [7:0] n16824;
  reg [7:0] n16825;
  wire [7:0] n16826;
  reg [7:0] n16827;
  wire [7:0] n16828;
  reg [7:0] n16829;
  wire [7:0] n16830;
  reg [7:0] n16831;
  wire [7:0] n16832;
  reg [7:0] n16833;
  wire [7:0] n16834;
  reg [7:0] n16835;
  wire [7:0] n16836;
  reg [7:0] n16837;
  wire [7:0] n16838;
  reg [7:0] n16839;
  wire [2:0] n16840;
  reg [2:0] n16841;
  wire n16842;
  reg n16843;
  wire [6:0] n16844;
  reg [6:0] n16845;
  wire [15:0] n16846;
  reg [15:0] n16847;
  wire [15:0] n16848;
  reg [15:0] n16849;
  wire [1:0] n16850;
  reg [1:0] n16851;
  wire [7:0] n16852;
  reg [7:0] n16853;
  wire n16854;
  wire n16855;
  wire n16856;
  wire [2:0] n16859;
  reg [2:0] n16860;
  wire [6:0] n16861;
  reg [6:0] n16862;
  wire [4:0] n16863;
  reg [4:0] n16864;
  wire [31:0] n16865;
  reg [31:0] n16866;
  wire [31:0] n16867;
  reg [31:0] n16868;
  wire n16869;
  reg n16870;
  wire n16871;
  reg n16872;
  wire [4:0] n16873;
  reg [4:0] n16874;
  wire [31:0] n16875;
  reg [31:0] n16876;
  wire [15:0] n16877;
  reg [15:0] n16878;
  wire [15:0] n16879;
  reg [15:0] n16880;
  wire [15:0] n16881;
  reg [15:0] n16882;
  wire n16883;
  reg n16884;
  wire n16885;
  reg n16886;
  wire [2:0] n16887;
  reg [2:0] n16888;
  wire [3:0] n16889;
  reg [3:0] n16890;
  wire [11:0] n16891;
  reg [11:0] n16892;
  wire [31:0] n16893; // mem_rd
  wire [7:0] n16895;
  wire [2:0] n16896;
  wire [251:0] n16897;
  wire [255:0] n16899;
  wire [7:0] n16900;
  wire [2:0] n16901;
  wire [7:0] n16902;
  wire [2:0] n16903;
  wire [251:0] n16904;
  wire [255:0] n16906;
  wire [7:0] n16907;
  wire [2:0] n16908;
  wire [7:0] n16909;
  wire [2:0] n16910;
  wire [251:0] n16911;
  wire [255:0] n16913;
  wire [7:0] n16914;
  wire [2:0] n16915;
  wire [7:0] n16916;
  wire [2:0] n16917;
  wire [251:0] n16918;
  wire [255:0] n16920;
  wire [7:0] n16921;
  wire [2:0] n16922;
  wire [7:0] n16923;
  wire [2:0] n16924;
  wire [251:0] n16925;
  wire [255:0] n16927;
  wire [7:0] n16928;
  wire [2:0] n16929;
  wire [7:0] n16930;
  wire [2:0] n16931;
  wire [251:0] n16932;
  wire [255:0] n16934;
  wire [7:0] n16935;
  wire [2:0] n16936;
  wire [7:0] n16937;
  wire [2:0] n16938;
  wire [251:0] n16939;
  wire [255:0] n16941;
  wire [7:0] n16942;
  wire [2:0] n16943;
  wire [7:0] n16944;
  wire [2:0] n16945;
  wire [251:0] n16946;
  wire [255:0] n16948;
  wire [7:0] n16949;
  wire [2:0] n16950;
  wire [27:0] n16951;
  wire [31:0] n16953;
  wire [7:0] n16954;
  wire [3:0] n16955;
  wire [7:0] n16956;
  wire [3:0] n16957;
  assign irq_linecomp = n15507;
  assign irq_vblanktmr = n15489;
  assign irq_vblank = n15517;
  assign irq_hblanktmr = n15529;
  assign vertical = n16781;
  assign regbus_dout = n15473;
  assign ram_addr = n16783;
  assign color_addr = n16785;
  assign pixel_out_addr = n16787;
  assign pixel_out_data = n16789;
  assign pixel_out_we = n16791;
  assign sound_dataread = n16793;
  assign sound_valid = n16795;
  assign ssbus_dout = n15544;
  assign export_vtime = line_cur;
  assign line_cur = n16797;
  assign palettepool = n16772;
  assign palette = n16773;
  assign tmr_ctrl = n16799;
  assign htmr_freq = n16774;
  assign vtmr_freq = n16775;
  assign htmr_ctr = n16801;
  assign vtmr_ctr = n16803;
  assign reg_wired_or = n16776;
  assign xcount = n16805;
  assign startline = n15832;
  assign newline = n15838;
  assign liney = n16807;
  assign lineynext = n16809;
  assign displaycontrol = n16811;
  assign backcolor = n16813;
  assign screenmapbase = n16815;
  assign scrollx1 = n16817;
  assign scrolly1 = n16819;
  assign scrollx2 = n16821;
  assign scrolly2 = n16823;
  assign scr2winx0 = n16825;
  assign scr2winy0 = n16827;
  assign scr2winx1 = n16829;
  assign scr2winy1 = n16831;
  assign spr2winx0 = n16833;
  assign spr2winy0 = n16835;
  assign spr2winx1 = n16837;
  assign spr2winy1 = n16839;
  assign memoryarbiter = n16841;
  assign spritedmaon = n16843;
  assign spritedmacnt = n16845;
  assign spritedmaaddr = n16847;
  assign spritedmadata = n16849;
  assign spritedmawait = n16851;
  assign spritecount = n16853;
  assign spritelinestate = n16860;
  assign spritelinecounter = n16862;
  assign spritesonline = n16864;
  assign spritelinedata = n16866;
  assign spritecolordata = n16868;
  assign spritesclearnext = n16870;
  assign spritesloadnext = n16872;
  assign spritesloadindex = n16874;
  assign spritesloaddata = n16876;
  assign depth2 = n15844;
  assign isgray = n15850;
  assign ram_address_spr = n16878;
  assign ram_data_bg0 = n16880;
  assign ram_data_bg1 = n16882;
  // No RAM response is pending at power-on, before the first pixel fetch.
  initial begin n16884 = 0; n16886 = 0; end
  assign ram_valid_bg0 = n16884;
  assign ram_valid_bg1 = n16886;
  assign ram_valid_spr = n15960;
  assign palettecolor = n16888;
  assign poolcolor = n16890;
  assign colorall = n16892;
  assign ss_gpu_back = n16777;
  assign ss_timer_back = n16778;
  assign ss_mixed_back = n16781;
  assign ss_wired_or = n16779;
  wsu_ereg_106 idisp_ctrl (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(disp_ctrl),
    .bus_dout(gh_idisp_ctrl__bus_dout ),
    .dout(disp_ctrl),
    .written());
  wsu_ereg_105 iback_color (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(back_color),
    .bus_dout(gh_iback_color__bus_dout ),
    .dout(back_color),
    .written());
  wsu_ereg_104 iline_cur (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(line_cur),
    .bus_dout(gh_iline_cur__bus_dout ),
    .dout(),
    .written());
  wsu_ereg_103 iline_cmp (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(line_cmp),
    .bus_dout(gh_iline_cmp__bus_dout ),
    .dout(line_cmp),
    .written());
  wsu_ereg_102 ispr_base (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(spr_base),
    .bus_dout(gh_ispr_base__bus_dout ),
    .dout(spr_base),
    .written());
  wsu_ereg_101 ispr_first (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(spr_first),
    .bus_dout(gh_ispr_first__bus_dout ),
    .dout(spr_first),
    .written());
  wsu_ereg_100 ispr_count (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(spr_count),
    .bus_dout(gh_ispr_count__bus_dout ),
    .dout(spr_count),
    .written());
  wsu_ereg_99 imap_base (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(map_base),
    .bus_dout(gh_imap_base__bus_dout ),
    .dout(map_base),
    .written());
  wsu_ereg_98 iscr2_win_x0 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(scr2_win_x0),
    .bus_dout(gh_iscr2_win_x0__bus_dout ),
    .dout(scr2_win_x0),
    .written());
  wsu_ereg_97 iscr2_win_y0 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(scr2_win_y0),
    .bus_dout(gh_iscr2_win_y0__bus_dout ),
    .dout(scr2_win_y0),
    .written());
  wsu_ereg_96 iscr2_win_x1 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(scr2_win_x1),
    .bus_dout(gh_iscr2_win_x1__bus_dout ),
    .dout(scr2_win_x1),
    .written());
  wsu_ereg_95 iscr2_win_y1 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(scr2_win_y1),
    .bus_dout(gh_iscr2_win_y1__bus_dout ),
    .dout(scr2_win_y1),
    .written());
  wsu_ereg_94 ispr_win_x0 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(spr_win_x0),
    .bus_dout(gh_ispr_win_x0__bus_dout ),
    .dout(spr_win_x0),
    .written());
  wsu_ereg_93 ispr_win_y0 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(spr_win_y0),
    .bus_dout(gh_ispr_win_y0__bus_dout ),
    .dout(spr_win_y0),
    .written());
  wsu_ereg_92 ispr_win_x1 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(spr_win_x1),
    .bus_dout(gh_ispr_win_x1__bus_dout ),
    .dout(spr_win_x1),
    .written());
  wsu_ereg_91 ispr_win_y1 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(spr_win_y1),
    .bus_dout(gh_ispr_win_y1__bus_dout ),
    .dout(spr_win_y1),
    .written());
  wsu_ereg_90 iscr1_x (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(scr1_x),
    .bus_dout(gh_iscr1_x__bus_dout ),
    .dout(scr1_x),
    .written());
  wsu_ereg_89 iscr1_y (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(scr1_y),
    .bus_dout(gh_iscr1_y__bus_dout ),
    .dout(scr1_y),
    .written());
  wsu_ereg_88 iscr2_x (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(scr2_x),
    .bus_dout(gh_iscr2_x__bus_dout ),
    .dout(scr2_x),
    .written());
  wsu_ereg_87 iscr2_y (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(scr2_y),
    .bus_dout(gh_iscr2_y__bus_dout ),
    .dout(scr2_y),
    .written());
  wsu_ereg_86 ilcd_ctrl (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(lcd_ctrl),
    .bus_dout(gh_ilcd_ctrl__bus_dout ),
    .dout(lcd_ctrl),
    .written());
  wsu_ereg_85 ilcd_icon (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(lcd_icon),
    .bus_dout(gh_ilcd_icon__bus_dout ),
    .dout(lcd_icon),
    .written(lcd_icon_written));
  wsu_ereg_84 ilcd_vtotal (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(lcd_vtotal),
    .bus_dout(gh_ilcd_vtotal__bus_dout ),
    .dout(lcd_vtotal),
    .written());
  wsu_ereg_83 ilcd_vsync (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(lcd_vsync),
    .bus_dout(gh_ilcd_vsync__bus_dout ),
    .dout(lcd_vsync),
    .written());
  wsu_ereg_82 idisp_mode (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15004),
    .bus_dout(gh_idisp_mode__bus_dout ),
    .dout(disp_mode),
    .written());
  assign n15004 = disp_mode & 8'b11101011;
  wsu_ereg_81 \greg_palettepool[0]_ireg_palettepool  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15007),
    .bus_dout(\greg_palettepool[0]_ireg_palettepool.bus_dout ),
    .dout(\greg_palettepool[0]_ireg_palettepool.dout ),
    .written());
  assign n15007 = palettepool[31:24];
  wsu_ereg_80 \greg_palettepool[1]_ireg_palettepool  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15010),
    .bus_dout(\greg_palettepool[1]_ireg_palettepool.bus_dout ),
    .dout(\greg_palettepool[1]_ireg_palettepool.dout ),
    .written());
  assign n15010 = palettepool[23:16];
  wsu_ereg_79 \greg_palettepool[2]_ireg_palettepool  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15013),
    .bus_dout(\greg_palettepool[2]_ireg_palettepool.bus_dout ),
    .dout(\greg_palettepool[2]_ireg_palettepool.dout ),
    .written());
  assign n15013 = palettepool[15:8];
  wsu_ereg_78 \greg_palettepool[3]_ireg_palettepool  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15016),
    .bus_dout(\greg_palettepool[3]_ireg_palettepool.bus_dout ),
    .dout(\greg_palettepool[3]_ireg_palettepool.dout ),
    .written());
  assign n15016 = palettepool[7:0];
  wsu_ereg_77 \greg_palette[0]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15025),
    .bus_dout(\greg_palette[0]_ireg_palette.bus_dout ),
    .dout(\greg_palette[0]_ireg_palette.dout ),
    .written());
  assign n15019 = palette[254:252];
  assign n15021 = {1'b0, n15019};
  assign n15023 = {n15021, 1'b0};
  assign n15024 = palette[250:248];
  assign n15025 = {n15023, n15024};
  wsu_ereg_76 \greg_palette[1]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15034),
    .bus_dout(\greg_palette[1]_ireg_palette.bus_dout ),
    .dout(\greg_palette[1]_ireg_palette.dout ),
    .written());
  assign n15028 = palette[246:244];
  assign n15030 = {1'b0, n15028};
  assign n15032 = {n15030, 1'b0};
  assign n15033 = palette[242:240];
  assign n15034 = {n15032, n15033};
  wsu_ereg_75 \greg_palette[2]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15043),
    .bus_dout(\greg_palette[2]_ireg_palette.bus_dout ),
    .dout(\greg_palette[2]_ireg_palette.dout ),
    .written());
  assign n15037 = palette[238:236];
  assign n15039 = {1'b0, n15037};
  assign n15041 = {n15039, 1'b0};
  assign n15042 = palette[234:232];
  assign n15043 = {n15041, n15042};
  wsu_ereg_74 \greg_palette[3]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15052),
    .bus_dout(\greg_palette[3]_ireg_palette.bus_dout ),
    .dout(\greg_palette[3]_ireg_palette.dout ),
    .written());
  assign n15046 = palette[230:228];
  assign n15048 = {1'b0, n15046};
  assign n15050 = {n15048, 1'b0};
  assign n15051 = palette[226:224];
  assign n15052 = {n15050, n15051};
  wsu_ereg_73 \greg_palette[4]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15061),
    .bus_dout(\greg_palette[4]_ireg_palette.bus_dout ),
    .dout(\greg_palette[4]_ireg_palette.dout ),
    .written());
  assign n15055 = palette[222:220];
  assign n15057 = {1'b0, n15055};
  assign n15059 = {n15057, 1'b0};
  assign n15060 = palette[218:216];
  assign n15061 = {n15059, n15060};
  wsu_ereg_72 \greg_palette[5]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15070),
    .bus_dout(\greg_palette[5]_ireg_palette.bus_dout ),
    .dout(\greg_palette[5]_ireg_palette.dout ),
    .written());
  assign n15064 = palette[214:212];
  assign n15066 = {1'b0, n15064};
  assign n15068 = {n15066, 1'b0};
  assign n15069 = palette[210:208];
  assign n15070 = {n15068, n15069};
  wsu_ereg_71 \greg_palette[6]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15079),
    .bus_dout(\greg_palette[6]_ireg_palette.bus_dout ),
    .dout(\greg_palette[6]_ireg_palette.dout ),
    .written());
  assign n15073 = palette[206:204];
  assign n15075 = {1'b0, n15073};
  assign n15077 = {n15075, 1'b0};
  assign n15078 = palette[202:200];
  assign n15079 = {n15077, n15078};
  wsu_ereg_70 \greg_palette[7]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15088),
    .bus_dout(\greg_palette[7]_ireg_palette.bus_dout ),
    .dout(\greg_palette[7]_ireg_palette.dout ),
    .written());
  assign n15082 = palette[198:196];
  assign n15084 = {1'b0, n15082};
  assign n15086 = {n15084, 1'b0};
  assign n15087 = palette[194:192];
  assign n15088 = {n15086, n15087};
  wsu_ereg_69 \greg_palette[8]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15097),
    .bus_dout(\greg_palette[8]_ireg_palette.bus_dout ),
    .dout(\greg_palette[8]_ireg_palette.dout ),
    .written());
  assign n15091 = palette[190:188];
  assign n15093 = {1'b0, n15091};
  assign n15095 = {n15093, 1'b0};
  assign n15096 = palette[186:184];
  assign n15097 = {n15095, n15096};
  wsu_ereg_68 \greg_palette[9]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15106),
    .bus_dout(\greg_palette[9]_ireg_palette.bus_dout ),
    .dout(\greg_palette[9]_ireg_palette.dout ),
    .written());
  assign n15100 = palette[182:180];
  assign n15102 = {1'b0, n15100};
  assign n15104 = {n15102, 1'b0};
  assign n15105 = palette[178:176];
  assign n15106 = {n15104, n15105};
  wsu_ereg_67 \greg_palette[10]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15115),
    .bus_dout(\greg_palette[10]_ireg_palette.bus_dout ),
    .dout(\greg_palette[10]_ireg_palette.dout ),
    .written());
  assign n15109 = palette[174:172];
  assign n15111 = {1'b0, n15109};
  assign n15113 = {n15111, 1'b0};
  assign n15114 = palette[170:168];
  assign n15115 = {n15113, n15114};
  wsu_ereg_66 \greg_palette[11]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15124),
    .bus_dout(\greg_palette[11]_ireg_palette.bus_dout ),
    .dout(\greg_palette[11]_ireg_palette.dout ),
    .written());
  assign n15118 = palette[166:164];
  assign n15120 = {1'b0, n15118};
  assign n15122 = {n15120, 1'b0};
  assign n15123 = palette[162:160];
  assign n15124 = {n15122, n15123};
  wsu_ereg_65 \greg_palette[12]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15133),
    .bus_dout(\greg_palette[12]_ireg_palette.bus_dout ),
    .dout(\greg_palette[12]_ireg_palette.dout ),
    .written());
  assign n15127 = palette[158:156];
  assign n15129 = {1'b0, n15127};
  assign n15131 = {n15129, 1'b0};
  assign n15132 = palette[154:152];
  assign n15133 = {n15131, n15132};
  wsu_ereg_64 \greg_palette[13]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15142),
    .bus_dout(\greg_palette[13]_ireg_palette.bus_dout ),
    .dout(\greg_palette[13]_ireg_palette.dout ),
    .written());
  assign n15136 = palette[150:148];
  assign n15138 = {1'b0, n15136};
  assign n15140 = {n15138, 1'b0};
  assign n15141 = palette[146:144];
  assign n15142 = {n15140, n15141};
  wsu_ereg_63 \greg_palette[14]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15151),
    .bus_dout(\greg_palette[14]_ireg_palette.bus_dout ),
    .dout(\greg_palette[14]_ireg_palette.dout ),
    .written());
  assign n15145 = palette[142:140];
  assign n15147 = {1'b0, n15145};
  assign n15149 = {n15147, 1'b0};
  assign n15150 = palette[138:136];
  assign n15151 = {n15149, n15150};
  wsu_ereg_62 \greg_palette[15]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15160),
    .bus_dout(\greg_palette[15]_ireg_palette.bus_dout ),
    .dout(\greg_palette[15]_ireg_palette.dout ),
    .written());
  assign n15154 = palette[134:132];
  assign n15156 = {1'b0, n15154};
  assign n15158 = {n15156, 1'b0};
  assign n15159 = palette[130:128];
  assign n15160 = {n15158, n15159};
  wsu_ereg_61 \greg_palette[16]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15169),
    .bus_dout(\greg_palette[16]_ireg_palette.bus_dout ),
    .dout(\greg_palette[16]_ireg_palette.dout ),
    .written());
  assign n15163 = palette[126:124];
  assign n15165 = {1'b0, n15163};
  assign n15167 = {n15165, 1'b0};
  assign n15168 = palette[122:120];
  assign n15169 = {n15167, n15168};
  wsu_ereg_60 \greg_palette[17]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15178),
    .bus_dout(\greg_palette[17]_ireg_palette.bus_dout ),
    .dout(\greg_palette[17]_ireg_palette.dout ),
    .written());
  assign n15172 = palette[118:116];
  assign n15174 = {1'b0, n15172};
  assign n15176 = {n15174, 1'b0};
  assign n15177 = palette[114:112];
  assign n15178 = {n15176, n15177};
  wsu_ereg_59 \greg_palette[18]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15187),
    .bus_dout(\greg_palette[18]_ireg_palette.bus_dout ),
    .dout(\greg_palette[18]_ireg_palette.dout ),
    .written());
  assign n15181 = palette[110:108];
  assign n15183 = {1'b0, n15181};
  assign n15185 = {n15183, 1'b0};
  assign n15186 = palette[106:104];
  assign n15187 = {n15185, n15186};
  wsu_ereg_58 \greg_palette[19]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15196),
    .bus_dout(\greg_palette[19]_ireg_palette.bus_dout ),
    .dout(\greg_palette[19]_ireg_palette.dout ),
    .written());
  assign n15190 = palette[102:100];
  assign n15192 = {1'b0, n15190};
  assign n15194 = {n15192, 1'b0};
  assign n15195 = palette[98:96];
  assign n15196 = {n15194, n15195};
  wsu_ereg_57 \greg_palette[20]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15205),
    .bus_dout(\greg_palette[20]_ireg_palette.bus_dout ),
    .dout(\greg_palette[20]_ireg_palette.dout ),
    .written());
  assign n15199 = palette[94:92];
  assign n15201 = {1'b0, n15199};
  assign n15203 = {n15201, 1'b0};
  assign n15204 = palette[90:88];
  assign n15205 = {n15203, n15204};
  wsu_ereg_56 \greg_palette[21]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15214),
    .bus_dout(\greg_palette[21]_ireg_palette.bus_dout ),
    .dout(\greg_palette[21]_ireg_palette.dout ),
    .written());
  assign n15208 = palette[86:84];
  assign n15210 = {1'b0, n15208};
  assign n15212 = {n15210, 1'b0};
  assign n15213 = palette[82:80];
  assign n15214 = {n15212, n15213};
  wsu_ereg_55 \greg_palette[22]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15223),
    .bus_dout(\greg_palette[22]_ireg_palette.bus_dout ),
    .dout(\greg_palette[22]_ireg_palette.dout ),
    .written());
  assign n15217 = palette[78:76];
  assign n15219 = {1'b0, n15217};
  assign n15221 = {n15219, 1'b0};
  assign n15222 = palette[74:72];
  assign n15223 = {n15221, n15222};
  wsu_ereg_54 \greg_palette[23]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15232),
    .bus_dout(\greg_palette[23]_ireg_palette.bus_dout ),
    .dout(\greg_palette[23]_ireg_palette.dout ),
    .written());
  assign n15226 = palette[70:68];
  assign n15228 = {1'b0, n15226};
  assign n15230 = {n15228, 1'b0};
  assign n15231 = palette[66:64];
  assign n15232 = {n15230, n15231};
  wsu_ereg_53 \greg_palette[24]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15241),
    .bus_dout(\greg_palette[24]_ireg_palette.bus_dout ),
    .dout(\greg_palette[24]_ireg_palette.dout ),
    .written());
  assign n15235 = palette[62:60];
  assign n15237 = {1'b0, n15235};
  assign n15239 = {n15237, 1'b0};
  assign n15240 = palette[58:56];
  assign n15241 = {n15239, n15240};
  wsu_ereg_52 \greg_palette[25]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15250),
    .bus_dout(\greg_palette[25]_ireg_palette.bus_dout ),
    .dout(\greg_palette[25]_ireg_palette.dout ),
    .written());
  assign n15244 = palette[54:52];
  assign n15246 = {1'b0, n15244};
  assign n15248 = {n15246, 1'b0};
  assign n15249 = palette[50:48];
  assign n15250 = {n15248, n15249};
  wsu_ereg_51 \greg_palette[26]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15259),
    .bus_dout(\greg_palette[26]_ireg_palette.bus_dout ),
    .dout(\greg_palette[26]_ireg_palette.dout ),
    .written());
  assign n15253 = palette[46:44];
  assign n15255 = {1'b0, n15253};
  assign n15257 = {n15255, 1'b0};
  assign n15258 = palette[42:40];
  assign n15259 = {n15257, n15258};
  wsu_ereg_50 \greg_palette[27]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15268),
    .bus_dout(\greg_palette[27]_ireg_palette.bus_dout ),
    .dout(\greg_palette[27]_ireg_palette.dout ),
    .written());
  assign n15262 = palette[38:36];
  assign n15264 = {1'b0, n15262};
  assign n15266 = {n15264, 1'b0};
  assign n15267 = palette[34:32];
  assign n15268 = {n15266, n15267};
  wsu_ereg_49 \greg_palette[28]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15277),
    .bus_dout(\greg_palette[28]_ireg_palette.bus_dout ),
    .dout(\greg_palette[28]_ireg_palette.dout ),
    .written());
  assign n15271 = palette[30:28];
  assign n15273 = {1'b0, n15271};
  assign n15275 = {n15273, 1'b0};
  assign n15276 = palette[26:24];
  assign n15277 = {n15275, n15276};
  wsu_ereg_48 \greg_palette[29]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15286),
    .bus_dout(\greg_palette[29]_ireg_palette.bus_dout ),
    .dout(\greg_palette[29]_ireg_palette.dout ),
    .written());
  assign n15280 = palette[22:20];
  assign n15282 = {1'b0, n15280};
  assign n15284 = {n15282, 1'b0};
  assign n15285 = palette[18:16];
  assign n15286 = {n15284, n15285};
  wsu_ereg_47 \greg_palette[30]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15295),
    .bus_dout(\greg_palette[30]_ireg_palette.bus_dout ),
    .dout(\greg_palette[30]_ireg_palette.dout ),
    .written());
  assign n15289 = palette[14:12];
  assign n15291 = {1'b0, n15289};
  assign n15293 = {n15291, 1'b0};
  assign n15294 = palette[10:8];
  assign n15295 = {n15293, n15294};
  wsu_ereg_46 \greg_palette[31]_ireg_palette  (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15304),
    .bus_dout(\greg_palette[31]_ireg_palette.bus_dout ),
    .dout(\greg_palette[31]_ireg_palette.dout ),
    .written());
  assign n15298 = palette[6:4];
  assign n15300 = {1'b0, n15298};
  assign n15302 = {n15300, 1'b0};
  assign n15303 = palette[2:0];
  assign n15304 = {n15302, n15303};
  wsu_ereg_45 itmr_ctrl (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(tmr_ctrl),
    .bus_dout(gh_itmr_ctrl__bus_dout ),
    .dout(),
    .written(tmr_ctrl_written));
  wsu_ereg_44 ihtmr_freq_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15309),
    .bus_dout(gh_ihtmr_freq_h__bus_dout ),
    .dout(gh_ihtmr_freq_h__dout ),
    .written(htmr_freq_l_written));
  assign n15309 = htmr_freq[7:0];
  wsu_ereg_43 ihtmr_freq_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15313),
    .bus_dout(gh_ihtmr_freq_l__bus_dout ),
    .dout(gh_ihtmr_freq_l__dout ),
    .written(htmr_freq_h_written));
  assign n15313 = htmr_freq[15:8];
  wsu_ereg_42 ivtmr_freq_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15317),
    .bus_dout(gh_ivtmr_freq_h__bus_dout ),
    .dout(gh_ivtmr_freq_h__dout ),
    .written(vtmr_freq_l_written));
  assign n15317 = vtmr_freq[7:0];
  wsu_ereg_41 ivtmr_freq_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15321),
    .bus_dout(gh_ivtmr_freq_l__bus_dout ),
    .dout(gh_ivtmr_freq_l__dout ),
    .written(vtmr_freq_h_written));
  assign n15321 = vtmr_freq[15:8];
  wsu_ereg_40 ihtmr_ctr_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15325),
    .bus_dout(gh_ihtmr_ctr_h__bus_dout ),
    .dout(),
    .written());
  assign n15325 = htmr_ctr[7:0];
  wsu_ereg_39 ihtmr_ctr_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15327),
    .bus_dout(gh_ihtmr_ctr_l__bus_dout ),
    .dout(),
    .written());
  assign n15327 = htmr_ctr[15:8];
  wsu_ereg_38 ivtmr_ctr_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15329),
    .bus_dout(gh_ivtmr_ctr_h__bus_dout ),
    .dout(),
    .written());
  assign n15329 = vtmr_ctr[7:0];
  wsu_ereg_37 ivtmr_ctr_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n15331),
    .bus_dout(gh_ivtmr_ctr_l__bus_dout ),
    .dout(),
    .written());
  assign n15331 = vtmr_ctr[15:8];
  assign n15335 = reg_wired_or[559:552];
  assign n15336 = reg_wired_or[551:544];
  assign n15337 = n15335 | n15336;
  assign n15338 = reg_wired_or[543:536];
  assign n15339 = n15337 | n15338;
  assign n15340 = reg_wired_or[535:528];
  assign n15341 = n15339 | n15340;
  assign n15342 = reg_wired_or[527:520];
  assign n15343 = n15341 | n15342;
  assign n15344 = reg_wired_or[519:512];
  assign n15345 = n15343 | n15344;
  assign n15346 = reg_wired_or[511:504];
  assign n15347 = n15345 | n15346;
  assign n15348 = reg_wired_or[503:496];
  assign n15349 = n15347 | n15348;
  assign n15350 = reg_wired_or[495:488];
  assign n15351 = n15349 | n15350;
  assign n15352 = reg_wired_or[487:480];
  assign n15353 = n15351 | n15352;
  assign n15354 = reg_wired_or[479:472];
  assign n15355 = n15353 | n15354;
  assign n15356 = reg_wired_or[471:464];
  assign n15357 = n15355 | n15356;
  assign n15358 = reg_wired_or[463:456];
  assign n15359 = n15357 | n15358;
  assign n15360 = reg_wired_or[455:448];
  assign n15361 = n15359 | n15360;
  assign n15362 = reg_wired_or[447:440];
  assign n15363 = n15361 | n15362;
  assign n15364 = reg_wired_or[439:432];
  assign n15365 = n15363 | n15364;
  assign n15366 = reg_wired_or[431:424];
  assign n15367 = n15365 | n15366;
  assign n15368 = reg_wired_or[423:416];
  assign n15369 = n15367 | n15368;
  assign n15370 = reg_wired_or[415:408];
  assign n15371 = n15369 | n15370;
  assign n15372 = reg_wired_or[407:400];
  assign n15373 = n15371 | n15372;
  assign n15374 = reg_wired_or[399:392];
  assign n15375 = n15373 | n15374;
  assign n15376 = reg_wired_or[391:384];
  assign n15377 = n15375 | n15376;
  assign n15378 = reg_wired_or[383:376];
  assign n15379 = n15377 | n15378;
  assign n15380 = reg_wired_or[375:368];
  assign n15381 = n15379 | n15380;
  assign n15382 = reg_wired_or[367:360];
  assign n15383 = n15381 | n15382;
  assign n15384 = reg_wired_or[359:352];
  assign n15385 = n15383 | n15384;
  assign n15386 = reg_wired_or[351:344];
  assign n15387 = n15385 | n15386;
  assign n15388 = reg_wired_or[343:336];
  assign n15389 = n15387 | n15388;
  assign n15390 = reg_wired_or[335:328];
  assign n15391 = n15389 | n15390;
  assign n15392 = reg_wired_or[327:320];
  assign n15393 = n15391 | n15392;
  assign n15394 = reg_wired_or[319:312];
  assign n15395 = n15393 | n15394;
  assign n15396 = reg_wired_or[311:304];
  assign n15397 = n15395 | n15396;
  assign n15398 = reg_wired_or[303:296];
  assign n15399 = n15397 | n15398;
  assign n15400 = reg_wired_or[295:288];
  assign n15401 = n15399 | n15400;
  assign n15402 = reg_wired_or[287:280];
  assign n15403 = n15401 | n15402;
  assign n15404 = reg_wired_or[279:272];
  assign n15405 = n15403 | n15404;
  assign n15406 = reg_wired_or[271:264];
  assign n15407 = n15405 | n15406;
  assign n15408 = reg_wired_or[263:256];
  assign n15409 = n15407 | n15408;
  assign n15410 = reg_wired_or[255:248];
  assign n15411 = n15409 | n15410;
  assign n15412 = reg_wired_or[247:240];
  assign n15413 = n15411 | n15412;
  assign n15414 = reg_wired_or[239:232];
  assign n15415 = n15413 | n15414;
  assign n15416 = reg_wired_or[231:224];
  assign n15417 = n15415 | n15416;
  assign n15418 = reg_wired_or[223:216];
  assign n15419 = n15417 | n15418;
  assign n15420 = reg_wired_or[215:208];
  assign n15421 = n15419 | n15420;
  assign n15422 = reg_wired_or[207:200];
  assign n15423 = n15421 | n15422;
  assign n15424 = reg_wired_or[199:192];
  assign n15425 = n15423 | n15424;
  assign n15426 = reg_wired_or[191:184];
  assign n15427 = n15425 | n15426;
  assign n15428 = reg_wired_or[183:176];
  assign n15429 = n15427 | n15428;
  assign n15430 = reg_wired_or[175:168];
  assign n15431 = n15429 | n15430;
  assign n15432 = reg_wired_or[167:160];
  assign n15433 = n15431 | n15432;
  assign n15434 = reg_wired_or[159:152];
  assign n15435 = n15433 | n15434;
  assign n15436 = reg_wired_or[151:144];
  assign n15437 = n15435 | n15436;
  assign n15438 = reg_wired_or[143:136];
  assign n15439 = n15437 | n15438;
  assign n15440 = reg_wired_or[135:128];
  assign n15441 = n15439 | n15440;
  assign n15442 = reg_wired_or[127:120];
  assign n15443 = n15441 | n15442;
  assign n15444 = reg_wired_or[119:112];
  assign n15445 = n15443 | n15444;
  assign n15446 = reg_wired_or[111:104];
  assign n15447 = n15445 | n15446;
  assign n15448 = reg_wired_or[103:96];
  assign n15449 = n15447 | n15448;
  assign n15450 = reg_wired_or[95:88];
  assign n15451 = n15449 | n15450;
  assign n15452 = reg_wired_or[87:80];
  assign n15453 = n15451 | n15452;
  assign n15454 = reg_wired_or[79:72];
  assign n15455 = n15453 | n15454;
  assign n15456 = reg_wired_or[71:64];
  assign n15457 = n15455 | n15456;
  assign n15458 = reg_wired_or[63:56];
  assign n15459 = n15457 | n15458;
  assign n15460 = reg_wired_or[55:48];
  assign n15461 = n15459 | n15460;
  assign n15462 = reg_wired_or[47:40];
  assign n15463 = n15461 | n15462;
  assign n15464 = reg_wired_or[39:32];
  assign n15465 = n15463 | n15464;
  assign n15466 = reg_wired_or[31:24];
  assign n15467 = n15465 | n15466;
  assign n15468 = reg_wired_or[23:16];
  assign n15469 = n15467 | n15468;
  assign n15470 = reg_wired_or[15:8];
  assign n15471 = n15469 | n15470;
  assign n15472 = reg_wired_or[7:0];
  assign n15473 = n15471 | n15472;
  assign n15476 = {23'b0, xcount};  // uext
  assign n15478 = n15476 == 31'b0000000000000000000000011111111;
  assign n15479 = {23'b0, line_cur};  // uext
  assign n15481 = n15479 == 31'b0000000000000000000000010001111;
  assign n15482 = n15481 & n15478;
  assign n15483 = tmr_ctrl[2];
  assign n15484 = n15483 & n15482;
  assign n15485 = {15'b0, vtmr_ctr};  // uext
  assign n15487 = n15485 == 31'b0000000000000000000000000000001;
  assign n15488 = n15487 & n15484;
  assign n15489 = n15488 ? 1'b1 : 1'b0;
  assign n15492 = {23'b0, xcount};  // uext
  assign n15494 = n15492 == 31'b0000000000000000000000011111111;
  assign n15496 = line_cur + 8'b00000001;
  assign n15497 = n15496 == line_cmp;
  assign n15498 = {23'b0, line_cur};  // uext
  assign n15500 = n15498 == 31'b0000000000000000000000010011110;
  assign n15501 = {23'b0, line_cmp};  // uext
  assign n15503 = n15501 == 31'b0000000000000000000000000000000;
  assign n15504 = n15503 & n15500;
  assign n15505 = n15497 | n15504;
  assign n15506 = n15505 & n15494;
  assign n15507 = n15506 ? 1'b1 : 1'b0;
  assign n15510 = {23'b0, xcount};  // uext
  assign n15512 = n15510 == 31'b0000000000000000000000011111111;
  assign n15513 = {23'b0, line_cur};  // uext
  assign n15515 = n15513 == 31'b0000000000000000000000010001111;
  assign n15516 = n15515 & n15512;
  assign n15517 = n15516 ? 1'b1 : 1'b0;
  assign n15520 = {23'b0, xcount};  // uext
  assign n15522 = n15520 == 31'b0000000000000000000000011111111;
  assign n15523 = tmr_ctrl[0];
  assign n15524 = n15523 & n15522;
  assign n15525 = {15'b0, htmr_ctr};  // uext
  assign n15527 = n15525 == 31'b0000000000000000000000000000001;
  assign n15528 = n15527 & n15524;
  assign n15529 = n15528 ? 1'b1 : 1'b0;
  wsu_ereg_ss_7 iss_gpu (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_gpu_back),
    .bus_dout(gh_iss_gpu__bus_dout ),
    .dout(ss_gpu));
  wsu_ereg_ss_6 iss_timer (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_timer_back),
    .bus_dout(gh_iss_timer__bus_dout ),
    .dout(ss_timer));
  wsu_ereg_ss_5 iss_mixed (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_mixed_back),
    .bus_dout(gh_iss_mixed__bus_dout ),
    .dout(ss_mixed));
  assign n15540 = ss_wired_or[191:128];
  assign n15541 = ss_wired_or[127:64];
  assign n15542 = n15540 | n15541;
  assign n15543 = ss_wired_or[63:0];
  assign n15544 = n15542 | n15543;
  assign n15549 = ss_gpu[7:0];
  assign n15550 = ss_gpu[15:8];
  assign n15551 = ss_timer[15:0];
  assign n15552 = ss_timer[31:16];
  assign n15553 = ss_timer[35:32];
  assign n15554 = regbus_din[3:0];
  assign n15555 = regbus_din[0];
  assign n15557 = regbus_din[2];
  assign n15559 = tmr_ctrl_written ? n15554 : tmr_ctrl;
  assign n15560 = n15555 & tmr_ctrl_written;
  assign n15561 = n15560 ? htmr_freq : htmr_ctr;
  assign n15562 = n15557 & tmr_ctrl_written;
  assign n15563 = n15562 ? vtmr_freq : vtmr_ctr;
  assign n15564 = htmr_freq_h_written | htmr_freq_l_written;
  assign n15566 = htmr_freq[15:8];
  assign n15567 = {n15566, regbus_din};
  assign n15568 = htmr_freq_l_written ? n15567 : n15561;
  assign n15569 = htmr_freq[7:0];
  assign n15570 = {regbus_din, n15569};
  assign n15571 = htmr_freq_h_written ? n15570 : n15568;
  assign n15572 = n15559[1:0];
  assign n15573 = n15564 ? 2'b11 : n15572;
  assign n15574 = n15559[3:2];
  assign n15575 = n15564 ? n15571 : n15561;
  assign n15576 = vtmr_freq_h_written | vtmr_freq_l_written;
  assign n15578 = vtmr_freq[15:8];
  assign n15579 = {n15578, regbus_din};
  assign n15580 = vtmr_freq_l_written ? n15579 : n15563;
  assign n15581 = vtmr_freq[7:0];
  assign n15582 = {regbus_din, n15581};
  assign n15583 = vtmr_freq_h_written ? n15582 : n15580;
  assign n15584 = n15576 ? 2'b11 : n15574;
  assign n15585 = n15576 ? n15583 : n15563;
  assign n15587 = xcount + 8'b00000001;
  assign n15588 = {23'b0, xcount};  // uext
  assign n15590 = n15588 == 31'b0000000000000000000000011111111;
  assign n15591 = {23'b0, line_cur};  // uext
  assign n15593 = n15591 == 31'b0000000000000000000000010011101;
  assign n15594 = lineynext == lcd_vtotal;
  assign n15596 = lineynext + 8'b00000001;
  assign n15598 = n15594 ? 8'b00000000 : n15596;
  assign n15600 = n15593 ? 8'b00000000 : n15598;
  assign n15601 = {23'b0, line_cur};  // uext
  assign n15603 = $unsigned(n15601) < $unsigned(31'b0000000000000000000000010011110);
  assign n15605 = line_cur + 8'b00000001;
  assign n15607 = n15603 ? n15605 : 8'b00000000;
  assign n15608 = {23'b0, line_cur};  // uext
  assign n15610 = n15608 == 31'b0000000000000000000000010001111;
  assign n15611 = tmr_ctrl[2];
  assign n15612 = {15'b0, vtmr_ctr};  // uext
  assign n15614 = $unsigned(n15612) > $unsigned(31'b0000000000000000000000000000000);
  assign n15615 = n15614 & n15611;
  assign n15617 = vtmr_ctr - 16'b0000000000000001;
  assign n15618 = {15'b0, vtmr_ctr};  // uext
  assign n15620 = n15618 == 31'b0000000000000000000000000000001;
  assign n15621 = tmr_ctrl[3];
  assign n15623 = n15584[0];
  assign n15624 = n15621 ? n15623 : 1'b0;
  assign n15628 = n15621 & n15620;
  assign n15629 = n15628 ? vtmr_freq : n15617;
  assign n15631 = n15620 & n15615;
  assign n15635 = n15631 & n15610;
  assign n15637 = n15615 & n15610;
  assign n15639 = tmr_ctrl[0];
  assign n15640 = {15'b0, htmr_ctr};  // uext
  assign n15642 = $unsigned(n15640) > $unsigned(31'b0000000000000000000000000000000);
  assign n15643 = n15642 & n15639;
  assign n15645 = htmr_ctr - 16'b0000000000000001;
  assign n15646 = {15'b0, htmr_ctr};  // uext
  assign n15648 = n15646 == 31'b0000000000000000000000000000001;
  assign n15649 = tmr_ctrl[1];
  assign n15651 = n15573[0];
  assign n15652 = n15649 ? n15651 : 1'b0;
  assign n15656 = n15649 & n15648;
  assign n15657 = n15656 ? htmr_freq : n15645;
  assign n15659 = n15648 & n15643;
  assign n15663 = n15573[0];
  assign n15664 = n15659 & n15590;
  assign n15665 = n15664 ? n15652 : n15663;
  assign n15666 = n15584[0];
  assign n15667 = n15635 & n15590;
  assign n15668 = n15667 ? n15624 : n15666;
  assign n15669 = n15573[1];
  assign n15670 = n15584[1];
  assign n15671 = n15643 & n15590;
  assign n15672 = n15671 ? n15657 : n15575;
  assign n15673 = n15637 & n15590;
  assign n15674 = n15673 ? n15629 : n15585;
  assign n15692 = n15590 & ce;
  assign n15693 = n15692 ? n15607 : line_cur;
  assign n15694 = {n15670, n15668, n15669, n15665};
  assign n15695 = ce ? n15694 : tmr_ctrl;
  assign n15696 = ce ? n15672 : htmr_ctr;
  assign n15697 = ce ? n15674 : vtmr_ctr;
  assign n15698 = ce ? n15587 : xcount;
  assign n15699 = n15590 & ce;
  assign n15700 = n15699 ? lineynext : liney;
  assign n15701 = n15590 & ce;
  assign n15702 = n15701 ? n15600 : lineynext;
  assign n15703 = n15590 & ce;
  assign n15704 = n15703 ? disp_ctrl : displaycontrol;
  assign n15705 = n15590 & ce;
  assign n15706 = n15705 ? back_color : backcolor;
  assign n15707 = n15590 & ce;
  assign n15708 = n15707 ? map_base : screenmapbase;
  assign n15709 = n15590 & ce;
  assign n15710 = n15709 ? scr1_x : scrollx1;
  assign n15711 = n15590 & ce;
  assign n15712 = n15711 ? scr1_y : scrolly1;
  assign n15713 = n15590 & ce;
  assign n15714 = n15713 ? scr2_x : scrollx2;
  assign n15715 = n15590 & ce;
  assign n15716 = n15715 ? scr2_y : scrolly2;
  assign n15717 = n15590 & ce;
  assign n15718 = n15717 ? scr2_win_x0 : scr2winx0;
  assign n15719 = n15590 & ce;
  assign n15720 = n15719 ? scr2_win_y0 : scr2winy0;
  assign n15721 = n15590 & ce;
  assign n15722 = n15721 ? scr2_win_x1 : scr2winx1;
  assign n15723 = n15590 & ce;
  assign n15724 = n15723 ? scr2_win_y1 : scr2winy1;
  assign n15725 = n15590 & ce;
  assign n15726 = n15725 ? spr_win_x0 : spr2winx0;
  assign n15727 = n15590 & ce;
  assign n15728 = n15727 ? spr_win_y0 : spr2winy0;
  assign n15729 = n15590 & ce;
  assign n15730 = n15729 ? spr_win_x1 : spr2winx1;
  assign n15731 = n15590 & ce;
  assign n15732 = n15731 ? spr_win_y1 : spr2winy1;
  assign n15733 = reset ? n15550 : n15693;
  assign n15734 = reset ? n15553 : n15695;
  assign n15735 = reset ? n15551 : n15696;
  assign n15736 = reset ? n15552 : n15697;
  assign n15737 = reset ? n15549 : n15698;
  assign n15739 = reset ? 8'b00000000 : n15700;
  assign n15741 = reset ? 8'b00000000 : n15702;
  assign n15742 = reset ? displaycontrol : n15704;
  assign n15743 = reset ? backcolor : n15706;
  assign n15744 = reset ? screenmapbase : n15708;
  assign n15745 = reset ? scrollx1 : n15710;
  assign n15746 = reset ? scrolly1 : n15712;
  assign n15747 = reset ? scrollx2 : n15714;
  assign n15748 = reset ? scrolly2 : n15716;
  assign n15749 = reset ? scr2winx0 : n15718;
  assign n15750 = reset ? scr2winy0 : n15720;
  assign n15751 = reset ? scr2winx1 : n15722;
  assign n15752 = reset ? scr2winy1 : n15724;
  assign n15753 = reset ? spr2winx0 : n15726;
  assign n15754 = reset ? spr2winy0 : n15728;
  assign n15755 = reset ? spr2winx1 : n15730;
  assign n15756 = reset ? spr2winy1 : n15732;
  assign n15825 = {23'b0, xcount};  // uext
  assign n15827 = n15825 == 31'b0000000000000000000000000000000;
  assign n15828 = {23'b0, line_cur};  // uext
  assign n15830 = $unsigned(n15828) < $unsigned(31'b0000000000000000000000010010000);
  assign n15831 = n15830 & n15827;
  assign n15832 = n15831 ? 1'b1 : 1'b0;
  assign n15835 = {23'b0, xcount};  // uext
  assign n15837 = n15835 == 31'b0000000000000000000000000000000;
  assign n15838 = n15837 ? 1'b1 : 1'b0;
  assign n15841 = disp_mode[7:6];
  assign n15843 = n15841 != 2'b11;
  assign n15844 = n15843 ? 1'b1 : 1'b0;
  assign n15847 = disp_mode[7:6];
  assign n15849 = n15847 == 2'b00;
  assign n15850 = n15849 ? 1'b1 : 1'b0;
  assign n15855 = lcd_icon[1];
  assign n15857 = n15855 ? 1'b1 : n16781;
  assign n15858 = lcd_icon[2];
  assign n15860 = n15858 ? 1'b0 : n15857;
  assign n15861 = lcd_icon_written ? n15860 : n16781;
  assign n15862 = reset ? ss_mixed : n15861;
  assign n15871 = memoryarbiter + 3'b001;
  assign n15872 = {28'b0, memoryarbiter};  // uext
  assign n15874 = n15872 == 31'b0000000000000000000000000000000;
  assign n15876 = n15872 == 31'b0000000000000000000000000000001;
  assign n15878 = n15872 == 31'b0000000000000000000000000000010;
  assign n15880 = n15872 == 31'b0000000000000000000000000000011;
  assign n15882 = n15872 == 31'b0000000000000000000000000000100;
  assign n15884 = n15872 == 31'b0000000000000000000000000000101;
  assign n15886 = n15872 == 31'b0000000000000000000000000000110;
  assign n15888 = n15872 == 31'b0000000000000000000000000000111;
  assign n15889 = {n15888, n15886, n15884, n15882, n15880, n15878, n15876, n15874};
  always @*
    case (n15889)
      8'b10000000: n15890 = sound_addr;
      8'b01000000: n15890 = ram_address_spr;
      8'b00100000: n15890 = spritedmaaddr;
      8'b00010000: n15890 = ram_address_bg1;
      8'b00001000: n15890 = sound_addr;
      8'b00000100: n15890 = ram_address_spr;
      8'b00000010: n15890 = spritedmaaddr;
      8'b00000001: n15890 = ram_address_bg0;
      default: n15890 = n16783;
    endcase
  assign n15891 = {28'b0, memoryarbiter};  // uext
  assign n15893 = n15891 == 31'b0000000000000000000000000000010;
  assign n15895 = n15891 == 31'b0000000000000000000000000000011;
  assign n15897 = n15891 == 31'b0000000000000000000000000000100;
  assign n15899 = n15891 == 31'b0000000000000000000000000000101;
  assign n15901 = n15891 == 31'b0000000000000000000000000000110;
  assign n15903 = n15891 == 31'b0000000000000000000000000000111;
  assign n15905 = n15891 == 31'b0000000000000000000000000000000;
  assign n15907 = n15891 == 31'b0000000000000000000000000000001;
  assign n15908 = {n15907, n15905, n15903, n15901, n15899, n15897, n15895, n15893};
  always @*
    case (n15908)
      8'b10000000: n15909 = ram_dataread;
      8'b01000000: n15909 = n16793;
      8'b00100000: n15909 = n16793;
      8'b00010000: n15909 = n16793;
      8'b00001000: n15909 = ram_dataread;
      8'b00000100: n15909 = n16793;
      8'b00000010: n15909 = n16793;
      8'b00000001: n15909 = n16793;
      default: n15909 = n16793;
    endcase
  always @*
    case (n15908)
      8'b10000000: n15913 = 1'b1;
      8'b01000000: n15913 = 1'b0;
      8'b00100000: n15913 = 1'b0;
      8'b00010000: n15913 = 1'b0;
      8'b00001000: n15913 = 1'b1;
      8'b00000100: n15913 = 1'b0;
      8'b00000010: n15913 = 1'b0;
      8'b00000001: n15913 = 1'b0;
      default: n15913 = 1'b0;
    endcase
  always @*
    case (n15908)
      8'b10000000: n15915 = ram_data_bg0;
      8'b01000000: n15915 = ram_data_bg0;
      8'b00100000: n15915 = ram_data_bg0;
      8'b00010000: n15915 = ram_data_bg0;
      8'b00001000: n15915 = ram_data_bg0;
      8'b00000100: n15915 = ram_data_bg0;
      8'b00000010: n15915 = ram_data_bg0;
      8'b00000001: n15915 = ram_dataread;
      default: n15915 = ram_data_bg0;
    endcase
  always @*
    case (n15908)
      8'b10000000: n15916 = ram_data_bg1;
      8'b01000000: n15916 = ram_data_bg1;
      8'b00100000: n15916 = ram_data_bg1;
      8'b00010000: n15916 = ram_dataread;
      8'b00001000: n15916 = ram_data_bg1;
      8'b00000100: n15916 = ram_data_bg1;
      8'b00000010: n15916 = ram_data_bg1;
      8'b00000001: n15916 = ram_data_bg1;
      default: n15916 = ram_data_bg1;
    endcase
  always @*
    case (n15908)
      8'b10000000: n15919 = 1'b0;
      8'b01000000: n15919 = 1'b0;
      8'b00100000: n15919 = 1'b0;
      8'b00010000: n15919 = 1'b0;
      8'b00001000: n15919 = 1'b0;
      8'b00000100: n15919 = 1'b0;
      8'b00000010: n15919 = 1'b0;
      8'b00000001: n15919 = 1'b1;
      default: n15919 = 1'b0;
    endcase
  always @*
    case (n15908)
      8'b10000000: n15923 = 1'b0;
      8'b01000000: n15923 = 1'b0;
      8'b00100000: n15923 = 1'b0;
      8'b00010000: n15923 = 1'b1;
      8'b00001000: n15923 = 1'b0;
      8'b00000100: n15923 = 1'b0;
      8'b00000010: n15923 = 1'b0;
      8'b00000001: n15923 = 1'b0;
      default: n15923 = 1'b0;
    endcase
  assign n15951 = {28'b0, memoryarbiter};  // uext
  assign n15952 = {1'b0, n15951};  // uext
  assign n15954 = n15952 == 32'b00000000000000000000000000000100;
  assign n15955 = {28'b0, memoryarbiter};  // uext
  assign n15956 = {1'b0, n15955};  // uext
  assign n15958 = n15956 == 32'b00000000000000000000000000000000;
  assign n15959 = n15954 | n15958;
  assign n15960 = n15959 ? 1'b1 : 1'b0;
  assign n15967 = {23'b0, line_cur};  // uext
  assign n15969 = n15967 == 31'b0000000000000000000000010001110;
  assign n15970 = n15969 & newline;
  assign n15971 = {23'b0, spr_count};  // uext
  assign n15973 = $unsigned(n15971) > $unsigned(31'b0000000000000000000000010000000);
  assign n15976 = n15973 ? 8'b10000000 : spr_count;
  assign n15977 = disp_mode[7:6];
  assign n15979 = n15977 != 2'b11;
  assign n15980 = spr_base[4:0];
  assign n15982 = {2'b00, n15980};
  assign n15983 = spr_first[6:0];
  assign n15984 = {n15982, n15983};
  assign n15986 = {n15984, 2'b00};
  assign n15987 = spr_base[5:0];
  assign n15989 = {1'b0, n15987};
  assign n15990 = spr_first[6:0];
  assign n15991 = {n15989, n15990};
  assign n15993 = {n15991, 2'b00};
  assign n15994 = n15979 ? n15986 : n15993;
  assign n15996 = n15970 ? 1'b1 : spritedmaon;
  assign n15998 = n15970 ? 7'b0000000 : spritedmacnt;
  assign n15999 = n15970 ? n15994 : spritedmaaddr;
  assign n16001 = n15970 ? 2'b10 : spritedmawait;
  assign n16003 = {30'b0, spritedmawait};  // uext
  assign n16005 = $signed(n16003) > $signed(32'b00000000000000000000000000000000);
  assign n16006 = {30'b0, spritedmawait};  // uext
  assign n16008 = n16006 - 32'b00000000000000000000000000000001;
  assign n16009 = n16008[1:0];  // trunc
  assign n16010 = {28'b0, memoryarbiter};  // uext
  assign n16011 = {1'b0, n16010};  // uext
  assign n16013 = n16011 == 32'b00000000000000000000000000000011;
  assign n16014 = {28'b0, memoryarbiter};  // uext
  assign n16015 = {1'b0, n16014};  // uext
  assign n16017 = n16015 == 32'b00000000000000000000000000000111;
  assign n16018 = n16013 | n16017;
  assign n16019 = n16018 & spritedmaon;
  assign n16021 = spritedmaaddr + 16'b0000000000000010;
  assign n16022 = spritedmaaddr[1];
  assign n16026 = {ram_dataread, spritedmadata};
  assign n16028 = {25'b0, spritedmacnt};  // uext
  assign n16030 = n16028 + 32'b00000000000000000000000000000001;
  assign n16031 = {24'b0, spritecount};  // uext
  assign n16032 = $signed(n16030) < $signed(n16031);
  assign n16033 = {25'b0, spritedmacnt};  // uext
  assign n16035 = n16033 + 32'b00000000000000000000000000000001;
  assign n16036 = n16035[6:0];  // trunc
  assign n16038 = n16032 ? n15996 : 1'b0;
  assign n16041 = n16032 & n16022;
  assign n16043 = n16022 ? spritedmadata : ram_dataread;
  assign n16045 = n16022 & n16019;
  assign n16046 = n16045 ? n16038 : n15996;
  assign n16047 = n16041 & n16019;
  assign n16048 = n16047 ? n16036 : n15998;
  assign n16049 = n16019 ? n16021 : n15999;
  assign n16050 = n16019 ? n16043 : spritedmadata;
  assign n16051 = n16022 & n16019;
  assign n16053 = n16005 ? n15996 : n16046;
  assign n16054 = n16005 ? n15998 : n16048;
  assign n16055 = n16005 ? n15999 : n16049;
  assign n16056 = n16005 ? spritedmadata : n16050;
  assign n16057 = n16005 ? n16009 : n16001;
  assign n16059 = {23'b0, xcount};  // uext
  assign n16061 = n16059 == 31'b0000000000000000000000000100000;
  assign n16062 = {23'b0, line_cur};  // uext
  assign n16064 = $unsigned(n16062) < $unsigned(31'b0000000000000000000000010001111);
  assign n16065 = {23'b0, line_cur};  // uext
  assign n16067 = n16065 == 31'b0000000000000000000000010011110;
  assign n16068 = n16064 | n16067;
  assign n16069 = n16068 & n16061;
  assign n16070 = {24'b0, spritecount};  // uext
  assign n16072 = $signed(n16070) > $signed(32'b00000000000000000000000000000000);
  assign n16075 = n16072 & n16069;
  assign n16076 = n16075 ? 3'b001 : spritelinestate;
  assign n16078 = n16069 ? 7'b0000000 : spritelinecounter;
  assign n16080 = n16069 ? 5'b00000 : spritesonline;
  assign n16083 = n16069 ? 1'b1 : 1'b0;
  assign n16085 = spritelinestate == 3'b000;
  assign n16091 = spritelinestate == 3'b001;
  assign n16092 = spritelinedata[23:16];
  assign n16093 = lineynext - n16092;
  assign n16094 = {23'b0, n16093};  // uext
  assign n16096 = $unsigned(n16094) < $unsigned(31'b0000000000000000000000000001000);
  assign n16097 = spritelinedata[23:16];
  assign n16098 = lineynext - n16097;
  assign n16099 = spritelinedata[15];
  assign n16100 = n16098[2:0];
  assign n16102 = 3'b111 - n16100;
  assign n16103 = n16098[2:0];
  assign n16104 = n16099 ? n16102 : n16103;
  assign n16105 = disp_mode[5];
  assign n16106 = ~n16105;
  assign n16107 = n16106 & depth2;
  assign n16108 = spritelinedata[8:0];
  assign n16109 = {n16108, n16104};
  assign n16111 = {n16109, 1'b0};
  assign n16113 = {3'b0, n16111};  // uext
  assign n16114 = 16'b0010000000000000 + n16113;
  assign n16115 = n16107 ? n16114 : ram_address_spr;
  assign n16116 = ~depth2;
  assign n16117 = disp_mode[5];
  assign n16118 = ~n16117;
  assign n16119 = n16118 & n16116;
  assign n16120 = spritelinedata[8:0];
  assign n16121 = {n16120, n16104};
  assign n16123 = {n16121, 1'b0};
  assign n16125 = {n16123, 1'b0};
  assign n16127 = {2'b0, n16125};  // uext
  assign n16128 = 16'b0100000000000000 + n16127;
  assign n16129 = n16119 ? n16128 : n16115;
  assign n16130 = disp_mode[5];
  assign n16131 = n16130 & depth2;
  assign n16132 = spritelinedata[8:0];
  assign n16133 = {n16132, n16104};
  assign n16135 = {n16133, 1'b0};
  assign n16137 = {3'b0, n16135};  // uext
  assign n16138 = 16'b0010000000000000 + n16137;
  assign n16139 = n16131 ? n16138 : n16129;
  assign n16140 = ~depth2;
  assign n16141 = disp_mode[5];
  assign n16142 = n16141 & n16140;
  assign n16143 = spritelinedata[8:0];
  assign n16144 = {n16143, n16104};
  assign n16146 = {n16144, 1'b0};
  assign n16148 = {n16146, 1'b0};
  assign n16150 = {2'b0, n16148};  // uext
  assign n16151 = 16'b0100000000000000 + n16150;
  assign n16152 = n16142 ? n16151 : n16139;
  assign n16154 = ram_valid_spr ? 3'b011 : spritelinestate;
  assign n16158 = {25'b0, spritelinecounter};  // uext
  assign n16160 = n16158 + 32'b00000000000000000000000000000001;
  assign n16161 = {24'b0, spritecount};  // uext
  assign n16162 = $signed(n16160) < $signed(n16161);
  assign n16163 = {25'b0, spritelinecounter};  // uext
  assign n16165 = n16163 + 32'b00000000000000000000000000000001;
  assign n16166 = n16165[6:0];  // trunc
  assign n16169 = n16162 ? 3'b001 : 3'b000;
  assign n16170 = n16162 ? n16166 : spritelinecounter;
  assign n16171 = n16096 ? n16154 : n16169;
  assign n16172 = n16096 ? spritelinecounter : n16170;
  assign n16173 = ram_valid_spr & n16096;
  assign n16174 = n16173 ? n16152 : ram_address_spr;
  assign n16180 = spritelinestate == 3'b010;
  assign n16183 = ram_valid_spr ? 3'b100 : spritelinestate;
  assign n16184 = spritecolordata[15:0];
  assign n16185 = ram_valid_spr ? ram_dataread : n16184;
  assign n16186 = ram_address_spr[1];
  assign n16187 = ram_valid_spr ? 1'b1 : n16186;
  assign n16189 = spritelinestate == 3'b011;
  assign n16190 = {25'b0, spritelinecounter};  // uext
  assign n16192 = n16190 + 32'b00000000000000000000000000000001;
  assign n16193 = {24'b0, spritecount};  // uext
  assign n16194 = $signed(n16192) < $signed(n16193);
  assign n16195 = {25'b0, spritelinecounter};  // uext
  assign n16197 = n16195 + 32'b00000000000000000000000000000001;
  assign n16198 = n16197[6:0];  // trunc
  assign n16201 = n16194 ? 3'b001 : 3'b000;
  assign n16203 = {27'b0, spritesonline};  // uext
  assign n16205 = $signed(n16203) < $signed(32'b00000000000000000000000000011111);
  assign n16206 = {27'b0, spritesonline};  // uext
  assign n16208 = n16206 + 32'b00000000000000000000000000000001;
  assign n16209 = n16208[4:0];  // trunc
  assign n16211 = n16205 ? n16201 : 3'b000;
  assign n16213 = ram_valid_spr ? n16211 : spritelinestate;
  assign n16214 = n16194 & ram_valid_spr;
  assign n16215 = n16214 ? n16198 : spritelinecounter;
  assign n16216 = n16205 & ram_valid_spr;
  assign n16217 = n16216 ? n16209 : spritesonline;
  assign n16218 = spritecolordata[31:16];
  assign n16219 = ram_valid_spr ? ram_dataread : n16218;
  assign n16222 = ram_valid_spr ? 1'b1 : 1'b0;
  assign n16223 = ram_valid_spr ? spritesonline : spritesloadindex;
  assign n16224 = ram_valid_spr ? spritelinedata : spritesloaddata;
  assign n16226 = spritelinestate == 3'b100;
  assign n16227 = {n16226, n16189, n16180, n16091, n16085};
  always @*
    case (n16227)
      5'b10000: n16230 = n16213;
      5'b01000: n16230 = n16183;
      5'b00100: n16230 = n16171;
      5'b00010: n16230 = 3'b010;
      5'b00001: n16230 = n16076;
      default: n16230 = 3'bX;
    endcase
  always @*
    case (n16227)
      5'b10000: n16232 = n16215;
      5'b01000: n16232 = spritelinecounter;
      5'b00100: n16232 = n16172;
      5'b00010: n16232 = spritelinecounter;
      5'b00001: n16232 = n16078;
      default: n16232 = 7'bX;
    endcase
  always @*
    case (n16227)
      5'b10000: n16234 = n16217;
      5'b01000: n16234 = spritesonline;
      5'b00100: n16234 = spritesonline;
      5'b00010: n16234 = spritesonline;
      5'b00001: n16234 = n16080;
      default: n16234 = 5'bX;
    endcase
  always @*
    case (n16227)
      5'b10000: n16236 = spritelinedata;
      5'b01000: n16236 = spritelinedata;
      5'b00100: n16236 = spritelinedata;
      5'b00010: n16236 = n16893;
      5'b00001: n16236 = spritelinedata;
      default: n16236 = 32'bX;
    endcase
  assign n16237 = spritecolordata[15:0];
  always @*
    case (n16227)
      5'b10000: n16239 = n16237;
      5'b01000: n16239 = n16185;
      5'b00100: n16239 = n16237;
      5'b00010: n16239 = n16237;
      5'b00001: n16239 = n16237;
      default: n16239 = 16'bX;
    endcase
  assign n16240 = spritecolordata[31:16];
  always @*
    case (n16227)
      5'b10000: n16242 = n16219;
      5'b01000: n16242 = n16240;
      5'b00100: n16242 = n16240;
      5'b00010: n16242 = n16240;
      5'b00001: n16242 = n16240;
      default: n16242 = 16'bX;
    endcase
  always @*
    case (n16227)
      5'b10000: n16245 = 1'b0;
      5'b01000: n16245 = 1'b0;
      5'b00100: n16245 = 1'b0;
      5'b00010: n16245 = 1'b0;
      5'b00001: n16245 = n16083;
      default: n16245 = 1'bX;
    endcase
  always @*
    case (n16227)
      5'b10000: n16249 = n16222;
      5'b01000: n16249 = 1'b0;
      5'b00100: n16249 = 1'b0;
      5'b00010: n16249 = 1'b0;
      5'b00001: n16249 = 1'b0;
      default: n16249 = 1'bX;
    endcase
  always @*
    case (n16227)
      5'b10000: n16252 = n16223;
      5'b01000: n16252 = spritesloadindex;
      5'b00100: n16252 = spritesloadindex;
      5'b00010: n16252 = spritesloadindex;
      5'b00001: n16252 = spritesloadindex;
      default: n16252 = 5'bX;
    endcase
  always @*
    case (n16227)
      5'b10000: n16254 = n16224;
      5'b01000: n16254 = spritesloaddata;
      5'b00100: n16254 = spritesloaddata;
      5'b00010: n16254 = spritesloaddata;
      5'b00001: n16254 = spritesloaddata;
      default: n16254 = 32'bX;
    endcase
  assign n16255 = n16174[0];
  assign n16256 = ram_address_spr[0];
  always @*
    case (n16227)
      5'b10000: n16258 = n16256;
      5'b01000: n16258 = n16256;
      5'b00100: n16258 = n16255;
      5'b00010: n16258 = n16256;
      5'b00001: n16258 = n16256;
      default: n16258 = 1'bX;
    endcase
  assign n16259 = n16174[1];
  assign n16260 = ram_address_spr[1];
  always @*
    case (n16227)
      5'b10000: n16262 = n16260;
      5'b01000: n16262 = n16187;
      5'b00100: n16262 = n16259;
      5'b00010: n16262 = n16260;
      5'b00001: n16262 = n16260;
      default: n16262 = 1'bX;
    endcase
  assign n16263 = n16174[15:2];
  assign n16264 = ram_address_spr[15:2];
  always @*
    case (n16227)
      5'b10000: n16266 = n16264;
      5'b01000: n16266 = n16264;
      5'b00100: n16266 = n16263;
      5'b00010: n16266 = n16264;
      5'b00001: n16266 = n16264;
      default: n16266 = 14'bX;
    endcase
  assign n16276 = n15970 & ws_step;
  assign n16283 = {n16242, n16239};
  assign n16289 = {n16266, n16262, n16258};
  wsu_gpu_bg igpu_bg0 (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .iscolor(iscolor),
    .startline(startline),
    .liney(liney),
    .enable(n16332),
    .depth2(depth2),
    .ws_packed(n16333),
    .tilemapsize(n16334),
    .screenbase(n16335),
    .scrollx(scrollx1),
    .scrolly(scrolly1),
    .usewindow(1'b0),
    .windowoutside(1'b0),
    .winx0(8'b00000000),
    .winy0(8'b00000000),
    .winx1(8'b00000000),
    .winy1(8'b00000000),
    .ram_data(ram_data_bg0),
    .ram_valid(ram_valid_bg0),
    .ram_address(ram_address_bg0),
    .tileactive(tileactive_bg0),
    .tilepalette(tilepalette_bg0),
    .tilecolor(tilecolor_bg0));
  assign n16332 = displaycontrol[0];
  assign n16333 = disp_mode[5];
  assign n16334 = disp_mode[7];
  assign n16335 = screenmapbase[3:0];
  wsu_gpu_bg igpu_bg1 (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .iscolor(iscolor),
    .startline(startline),
    .liney(liney),
    .enable(n16346),
    .depth2(depth2),
    .ws_packed(n16347),
    .tilemapsize(n16348),
    .screenbase(n16349),
    .scrollx(scrollx2),
    .scrolly(scrolly2),
    .usewindow(n16350),
    .windowoutside(n16351),
    .winx0(scr2winx0),
    .winy0(scr2winy0),
    .winx1(scr2winx1),
    .winy1(scr2winy1),
    .ram_data(ram_data_bg1),
    .ram_valid(ram_valid_bg1),
    .ram_address(ram_address_bg1),
    .tileactive(tileactive_bg1),
    .tilepalette(tilepalette_bg1),
    .tilecolor(tilecolor_bg1));
  assign n16346 = displaycontrol[1];
  assign n16347 = disp_mode[5];
  assign n16348 = disp_mode[7];
  assign n16349 = screenmapbase[7:4];
  assign n16350 = displaycontrol[5];
  assign n16351 = displaycontrol[4];
  wsu_sprites isprites (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .startline(startline),
    .liney(liney),
    .enable(n16356),
    .depth2(depth2),
    .ws_packed(n16357),
    .usewindow(n16358),
    .winx0(spr2winx0),
    .winy0(spr2winy0),
    .winx1(spr2winx1),
    .winy1(spr2winy1),
    .clearnext(spritesclearnext),
    .loadnext(spritesloadnext),
    .loadindex(spritesloadindex),
    .loaddata(spritesloaddata),
    .loadcolor(spritecolordata),
    .tileactive(tileactive_spr),
    .tileprio(tileprio_spr),
    .tilepalette(tilepalette_spr),
    .tilecolor(tilecolor_spr),
    .tileactive2(tileactive_spr2),
    .tilepalette2(tilepalette_spr2),
    .tilecolor2(tilecolor_spr2));
  assign n16356 = displaycontrol[2];
  assign n16357 = disp_mode[5];
  assign n16358 = displaycontrol[3];
  assign n16373 = {17'b0, n16787};  // uext
  assign n16375 = $signed(n16373) < $signed(32'b00000000000000000111110111111111);
  assign n16376 = n16375 & n16791;
  assign n16377 = {17'b0, n16787};  // uext
  assign n16379 = n16377 + 32'b00000000000000000000000000000001;
  assign n16380 = n16379[14:0];  // trunc
  assign n16381 = n16376 ? n16380 : n16787;
  assign n16382 = {23'b0, liney};  // uext
  assign n16384 = $unsigned(n16382) < $unsigned(31'b0000000000000000000000010010000);
  assign n16385 = n16384 & startline;
  assign n16386 = {23'b0, liney};  // uext
  assign n16387 = {1'b0, n16386};  // uext
  assign n16389 = $signed(n16387) * $signed(32'b00000000000000000000000011100000); // smul
  assign n16390 = n16389[14:0];  // trunc
  assign n16392 = {23'b0, xcount};  // uext
  assign n16394 = $unsigned(n16392) >= $unsigned(31'b0000000000000000000000000010100);
  assign n16395 = {23'b0, xcount};  // uext
  assign n16397 = $unsigned(n16395) < $unsigned(31'b0000000000000000000000011110100);
  assign n16398 = n16397 & n16394;
  assign n16399 = {23'b0, liney};  // uext
  assign n16401 = $unsigned(n16399) < $unsigned(31'b0000000000000000000000010010000);
  assign n16402 = n16401 & n16398;
  assign n16405 = n16402 ? 1'b1 : 1'b0;
  assign n16407 = tilecolor_bg0 != 4'b0000;
  assign n16408 = tilepalette_bg0[2];
  assign n16409 = ~n16408;
  assign n16410 = n16409 & depth2;
  assign n16411 = n16407 | n16410;
  assign n16412 = n16411 & tileactive_bg0;
  assign n16415 = n16412 ? 1'b1 : 1'b0;
  assign n16418 = tilecolor_bg1 != 4'b0000;
  assign n16419 = tilepalette_bg1[2];
  assign n16420 = ~n16419;
  assign n16421 = n16420 & depth2;
  assign n16422 = n16418 | n16421;
  assign n16423 = n16422 & tileactive_bg1;
  assign n16426 = n16423 ? 1'b1 : 1'b0;
  assign n16429 = tilecolor_spr != 4'b0000;
  assign n16430 = tilepalette_spr[2];
  assign n16431 = ~n16430;
  assign n16432 = n16431 & depth2;
  assign n16433 = n16429 | n16432;
  assign n16434 = n16433 & tileactive_spr;
  assign n16437 = n16434 ? 1'b1 : 1'b0;
  assign n16440 = tilecolor_spr2 != 4'b0000;
  assign n16441 = tilepalette_spr2[2];
  assign n16442 = ~n16441;
  assign n16443 = n16442 & depth2;
  assign n16444 = n16440 | n16443;
  assign n16445 = n16444 & tileactive_spr2;
  assign n16448 = n16445 ? 1'b1 : 1'b0;
  assign n16450 = ~n16426;
  assign n16451 = tileprio_spr | n16450;
  assign n16452 = n16451 & n16437;
  assign n16453 = tilecolor_spr[1:0];
  assign n16454 = {27'b0, tilepalette_spr};  // uext
  assign n16455 = {1'b0, n16454};  // uext
  assign n16457 = $signed(n16455) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16459 = n16457 + 32'b00000000000000000000000000000000;
  assign n16460 = n16459[4:0];  // trunc
  assign n16462 = 5'b11111 - n16460;
  assign n16466 = n16453 == 2'b00;
  assign n16467 = {27'b0, tilepalette_spr};  // uext
  assign n16468 = {1'b0, n16467};  // uext
  assign n16470 = $signed(n16468) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16472 = n16470 + 32'b00000000000000000000000000000000;
  assign n16473 = n16472[4:0];  // trunc
  assign n16475 = 5'b11111 - n16473;
  assign n16479 = n16453 == 2'b01;
  assign n16480 = {27'b0, tilepalette_spr};  // uext
  assign n16481 = {1'b0, n16480};  // uext
  assign n16483 = $signed(n16481) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16485 = n16483 + 32'b00000000000000000000000000000001;
  assign n16486 = n16485[4:0];  // trunc
  assign n16488 = 5'b11111 - n16486;
  assign n16492 = n16453 == 2'b10;
  assign n16493 = {27'b0, tilepalette_spr};  // uext
  assign n16494 = {1'b0, n16493};  // uext
  assign n16496 = $signed(n16494) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16498 = n16496 + 32'b00000000000000000000000000000001;
  assign n16499 = n16498[4:0];  // trunc
  assign n16501 = 5'b11111 - n16499;
  assign n16505 = n16453 == 2'b11;
  assign n16506 = {n16505, n16492, n16479, n16466};
  always @*
    case (n16506)
      4'b1000: n16507 = n16908;
      4'b0100: n16507 = n16903;
      4'b0010: n16507 = n16901;
      4'b0001: n16507 = n16896;
      default: n16507 = palettecolor;
    endcase
  assign n16508 = tilecolor_spr2[1:0];
  assign n16509 = {27'b0, tilepalette_spr2};  // uext
  assign n16510 = {1'b0, n16509};  // uext
  assign n16512 = $signed(n16510) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16514 = n16512 + 32'b00000000000000000000000000000000;
  assign n16515 = n16514[4:0];  // trunc
  assign n16517 = 5'b11111 - n16515;
  assign n16521 = n16508 == 2'b00;
  assign n16522 = {27'b0, tilepalette_spr2};  // uext
  assign n16523 = {1'b0, n16522};  // uext
  assign n16525 = $signed(n16523) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16527 = n16525 + 32'b00000000000000000000000000000000;
  assign n16528 = n16527[4:0];  // trunc
  assign n16530 = 5'b11111 - n16528;
  assign n16534 = n16508 == 2'b01;
  assign n16535 = {27'b0, tilepalette_spr2};  // uext
  assign n16536 = {1'b0, n16535};  // uext
  assign n16538 = $signed(n16536) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16540 = n16538 + 32'b00000000000000000000000000000001;
  assign n16541 = n16540[4:0];  // trunc
  assign n16543 = 5'b11111 - n16541;
  assign n16547 = n16508 == 2'b10;
  assign n16548 = {27'b0, tilepalette_spr2};  // uext
  assign n16549 = {1'b0, n16548};  // uext
  assign n16551 = $signed(n16549) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16553 = n16551 + 32'b00000000000000000000000000000001;
  assign n16554 = n16553[4:0];  // trunc
  assign n16556 = 5'b11111 - n16554;
  assign n16560 = n16508 == 2'b11;
  assign n16561 = {n16560, n16547, n16534, n16521};
  always @*
    case (n16561)
      4'b1000: n16562 = n16922;
      4'b0100: n16562 = n16917;
      4'b0010: n16562 = n16915;
      4'b0001: n16562 = n16910;
      default: n16562 = palettecolor;
    endcase
  assign n16563 = tilecolor_bg1[1:0];
  assign n16564 = {27'b0, tilepalette_bg1};  // uext
  assign n16565 = {1'b0, n16564};  // uext
  assign n16567 = $signed(n16565) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16569 = n16567 + 32'b00000000000000000000000000000000;
  assign n16570 = n16569[4:0];  // trunc
  assign n16572 = 5'b11111 - n16570;
  assign n16576 = n16563 == 2'b00;
  assign n16577 = {27'b0, tilepalette_bg1};  // uext
  assign n16578 = {1'b0, n16577};  // uext
  assign n16580 = $signed(n16578) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16582 = n16580 + 32'b00000000000000000000000000000000;
  assign n16583 = n16582[4:0];  // trunc
  assign n16585 = 5'b11111 - n16583;
  assign n16589 = n16563 == 2'b01;
  assign n16590 = {27'b0, tilepalette_bg1};  // uext
  assign n16591 = {1'b0, n16590};  // uext
  assign n16593 = $signed(n16591) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16595 = n16593 + 32'b00000000000000000000000000000001;
  assign n16596 = n16595[4:0];  // trunc
  assign n16598 = 5'b11111 - n16596;
  assign n16602 = n16563 == 2'b10;
  assign n16603 = {27'b0, tilepalette_bg1};  // uext
  assign n16604 = {1'b0, n16603};  // uext
  assign n16606 = $signed(n16604) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16608 = n16606 + 32'b00000000000000000000000000000001;
  assign n16609 = n16608[4:0];  // trunc
  assign n16611 = 5'b11111 - n16609;
  assign n16615 = n16563 == 2'b11;
  assign n16616 = {n16615, n16602, n16589, n16576};
  always @*
    case (n16616)
      4'b1000: n16617 = n16936;
      4'b0100: n16617 = n16931;
      4'b0010: n16617 = n16929;
      4'b0001: n16617 = n16924;
      default: n16617 = palettecolor;
    endcase
  assign n16618 = tilecolor_bg0[1:0];
  assign n16619 = {27'b0, tilepalette_bg0};  // uext
  assign n16620 = {1'b0, n16619};  // uext
  assign n16622 = $signed(n16620) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16624 = n16622 + 32'b00000000000000000000000000000000;
  assign n16625 = n16624[4:0];  // trunc
  assign n16627 = 5'b11111 - n16625;
  assign n16631 = n16618 == 2'b00;
  assign n16632 = {27'b0, tilepalette_bg0};  // uext
  assign n16633 = {1'b0, n16632};  // uext
  assign n16635 = $signed(n16633) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16637 = n16635 + 32'b00000000000000000000000000000000;
  assign n16638 = n16637[4:0];  // trunc
  assign n16640 = 5'b11111 - n16638;
  assign n16644 = n16618 == 2'b01;
  assign n16645 = {27'b0, tilepalette_bg0};  // uext
  assign n16646 = {1'b0, n16645};  // uext
  assign n16648 = $signed(n16646) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16650 = n16648 + 32'b00000000000000000000000000000001;
  assign n16651 = n16650[4:0];  // trunc
  assign n16653 = 5'b11111 - n16651;
  assign n16657 = n16618 == 2'b10;
  assign n16658 = {27'b0, tilepalette_bg0};  // uext
  assign n16659 = {1'b0, n16658};  // uext
  assign n16661 = $signed(n16659) * $signed(32'b00000000000000000000000000000010); // smul
  assign n16663 = n16661 + 32'b00000000000000000000000000000001;
  assign n16664 = n16663[4:0];  // trunc
  assign n16666 = 5'b11111 - n16664;
  assign n16670 = n16618 == 2'b11;
  assign n16671 = {n16670, n16657, n16644, n16631};
  always @*
    case (n16671)
      4'b1000: n16672 = n16950;
      4'b0100: n16672 = n16945;
      4'b0010: n16672 = n16943;
      4'b0001: n16672 = n16938;
      default: n16672 = palettecolor;
    endcase
  assign n16673 = backcolor[2:0];
  assign n16674 = n16415 ? n16672 : n16673;
  assign n16675 = n16426 ? n16617 : n16674;
  assign n16676 = n16448 ? n16562 : n16675;
  assign n16677 = n16452 ? n16507 : n16676;
  assign n16678 = palettecolor[0];
  assign n16679 = palettecolor[2:1];
  assign n16682 = 2'b11 - n16679;
  assign n16686 = 4'b1111 - n16955;
  assign n16687 = palettecolor[2:1];
  assign n16690 = 2'b11 - n16687;
  assign n16694 = 4'b1111 - n16957;
  assign n16695 = n16678 ? n16686 : n16694;
  assign n16696 = {poolcolor, poolcolor};
  assign n16697 = {n16696, poolcolor};
  assign n16698 = ~n16426;
  assign n16699 = tileprio_spr | n16698;
  assign n16700 = n16699 & n16437;
  assign n16701 = {tilepalette_spr, tilecolor_spr};
  assign n16702 = {tilepalette_bg1, tilecolor_bg1};
  assign n16703 = {tilepalette_bg0, tilecolor_bg0};
  assign n16704 = n16415 ? n16703 : backcolor;
  assign n16705 = n16426 ? n16702 : n16704;
  assign n16706 = n16700 ? n16701 : n16705;
  assign n16707 = color_dataread[11:0];
  assign n16708 = isgray ? n16785 : n16706;
  assign n16709 = isgray ? n16697 : colorall;
  assign n16712 = isgray ? colorall : n16707;
  assign n16714 = n16385 & ce;
  assign n16715 = n16714 ? n16390 : n16381;
  assign n16718 = ce ? n16405 : 1'b0;
  assign n16720 = isgray & ce;
  assign n16722 = isgray & ce;
  assign n16729 = ce & ws_step;
  assign n16732 = ce & ws_step;
  assign n16735 = n16720 & ws_step;
  assign n16737 = n16722 & ws_step;
  assign n16739 = ce & ws_step;
  assign n16772 = {\greg_palettepool[0]_ireg_palettepool.dout , \greg_palettepool[1]_ireg_palettepool.dout , \greg_palettepool[2]_ireg_palettepool.dout , \greg_palettepool[3]_ireg_palettepool.dout };
  assign n16773 = {\greg_palette[0]_ireg_palette.dout , \greg_palette[1]_ireg_palette.dout , \greg_palette[2]_ireg_palette.dout , \greg_palette[3]_ireg_palette.dout , \greg_palette[4]_ireg_palette.dout , \greg_palette[5]_ireg_palette.dout , \greg_palette[6]_ireg_palette.dout , \greg_palette[7]_ireg_palette.dout , \greg_palette[8]_ireg_palette.dout , \greg_palette[9]_ireg_palette.dout , \greg_palette[10]_ireg_palette.dout , \greg_palette[11]_ireg_palette.dout , \greg_palette[12]_ireg_palette.dout , \greg_palette[13]_ireg_palette.dout , \greg_palette[14]_ireg_palette.dout , \greg_palette[15]_ireg_palette.dout , \greg_palette[16]_ireg_palette.dout , \greg_palette[17]_ireg_palette.dout , \greg_palette[18]_ireg_palette.dout , \greg_palette[19]_ireg_palette.dout , \greg_palette[20]_ireg_palette.dout , \greg_palette[21]_ireg_palette.dout , \greg_palette[22]_ireg_palette.dout , \greg_palette[23]_ireg_palette.dout , \greg_palette[24]_ireg_palette.dout , \greg_palette[25]_ireg_palette.dout , \greg_palette[26]_ireg_palette.dout , \greg_palette[27]_ireg_palette.dout , \greg_palette[28]_ireg_palette.dout , \greg_palette[29]_ireg_palette.dout , \greg_palette[30]_ireg_palette.dout , \greg_palette[31]_ireg_palette.dout };
  assign n16774 = {gh_ihtmr_freq_l__dout , gh_ihtmr_freq_h__dout };
  assign n16775 = {gh_ivtmr_freq_l__dout , gh_ivtmr_freq_h__dout };
  assign n16776 = {gh_idisp_ctrl__bus_dout , gh_iback_color__bus_dout , gh_iline_cur__bus_dout , gh_iline_cmp__bus_dout , gh_ispr_base__bus_dout , gh_ispr_first__bus_dout , gh_ispr_count__bus_dout , gh_imap_base__bus_dout , gh_iscr2_win_x0__bus_dout , gh_iscr2_win_y0__bus_dout , gh_iscr2_win_x1__bus_dout , gh_iscr2_win_y1__bus_dout , gh_ispr_win_x0__bus_dout , gh_ispr_win_y0__bus_dout , gh_ispr_win_x1__bus_dout , gh_ispr_win_y1__bus_dout , gh_iscr1_x__bus_dout , gh_iscr1_y__bus_dout , gh_iscr2_x__bus_dout , gh_iscr2_y__bus_dout , gh_ilcd_ctrl__bus_dout , gh_ilcd_icon__bus_dout , gh_ilcd_vtotal__bus_dout , gh_ilcd_vsync__bus_dout , gh_idisp_mode__bus_dout , \greg_palettepool[0]_ireg_palettepool.bus_dout , \greg_palettepool[1]_ireg_palettepool.bus_dout , \greg_palettepool[2]_ireg_palettepool.bus_dout , \greg_palettepool[3]_ireg_palettepool.bus_dout , \greg_palette[0]_ireg_palette.bus_dout , \greg_palette[1]_ireg_palette.bus_dout , \greg_palette[2]_ireg_palette.bus_dout , \greg_palette[3]_ireg_palette.bus_dout , \greg_palette[4]_ireg_palette.bus_dout , \greg_palette[5]_ireg_palette.bus_dout , \greg_palette[6]_ireg_palette.bus_dout , \greg_palette[7]_ireg_palette.bus_dout , \greg_palette[8]_ireg_palette.bus_dout , \greg_palette[9]_ireg_palette.bus_dout , \greg_palette[10]_ireg_palette.bus_dout , \greg_palette[11]_ireg_palette.bus_dout , \greg_palette[12]_ireg_palette.bus_dout , \greg_palette[13]_ireg_palette.bus_dout , \greg_palette[14]_ireg_palette.bus_dout , \greg_palette[15]_ireg_palette.bus_dout , \greg_palette[16]_ireg_palette.bus_dout , \greg_palette[17]_ireg_palette.bus_dout , \greg_palette[18]_ireg_palette.bus_dout , \greg_palette[19]_ireg_palette.bus_dout , \greg_palette[20]_ireg_palette.bus_dout , \greg_palette[21]_ireg_palette.bus_dout , \greg_palette[22]_ireg_palette.bus_dout , \greg_palette[23]_ireg_palette.bus_dout , \greg_palette[24]_ireg_palette.bus_dout , \greg_palette[25]_ireg_palette.bus_dout , \greg_palette[26]_ireg_palette.bus_dout , \greg_palette[27]_ireg_palette.bus_dout , \greg_palette[28]_ireg_palette.bus_dout , \greg_palette[29]_ireg_palette.bus_dout , \greg_palette[30]_ireg_palette.bus_dout , \greg_palette[31]_ireg_palette.bus_dout , gh_itmr_ctrl__bus_dout , gh_ihtmr_freq_h__bus_dout , gh_ihtmr_freq_l__bus_dout , gh_ivtmr_freq_h__bus_dout , gh_ivtmr_freq_l__bus_dout , gh_ihtmr_ctr_h__bus_dout , gh_ihtmr_ctr_l__bus_dout , gh_ivtmr_ctr_h__bus_dout , gh_ivtmr_ctr_l__bus_dout };
  assign n16777 = {line_cur, xcount};
  assign n16778 = {tmr_ctrl, vtmr_ctr, htmr_ctr};
  assign n16779 = {gh_iss_gpu__bus_dout , gh_iss_timer__bus_dout , gh_iss_mixed__bus_dout };
  assign n16780 = ws_step ? n15862 : n16781;
  always @(posedge clk)
    n16781 <= n16780;
  initial
    n16781 = 1'b0;
  assign n16782 = ws_step ? n15890 : n16783;
  always @(posedge clk)
    n16783 <= n16782;
  initial
    n16783 = 16'b0000000000000000;
  assign n16784 = n16729 ? n16708 : n16785;
  always @(posedge clk)
    n16785 <= n16784;
  initial
    n16785 = 8'b00000000;
  assign n16786 = ws_step ? n16715 : n16787;
  always @(posedge clk)
    n16787 <= n16786;
  assign n16788 = n16732 ? n16709 : n16789;
  always @(posedge clk)
    n16789 <= n16788;
  assign n16790 = ws_step ? n16718 : n16791;
  always @(posedge clk)
    n16791 <= n16790;
  initial
    n16791 = 1'b0;
  assign n16792 = ws_step ? n15909 : n16793;
  always @(posedge clk)
    n16793 <= n16792;
  assign n16794 = ws_step ? n15913 : n16795;
  always @(posedge clk)
    n16795 <= n16794;
  assign n16796 = ws_step ? n15733 : line_cur;
  always @(posedge clk)
    n16797 <= n16796;
  initial
    n16797 = 8'b00000000;
  assign n16798 = ws_step ? n15734 : tmr_ctrl;
  always @(posedge clk)
    n16799 <= n16798;
  assign n16800 = ws_step ? n15735 : htmr_ctr;
  always @(posedge clk)
    n16801 <= n16800;
  assign n16802 = ws_step ? n15736 : vtmr_ctr;
  always @(posedge clk)
    n16803 <= n16802;
  assign n16804 = ws_step ? n15737 : xcount;
  always @(posedge clk)
    n16805 <= n16804;
  initial
    n16805 = 8'b00000000;
  assign n16806 = ws_step ? n15739 : liney;
  always @(posedge clk)
    n16807 <= n16806;
  initial
    n16807 = 8'b00000000;
  assign n16808 = ws_step ? n15741 : lineynext;
  always @(posedge clk)
    n16809 <= n16808;
  initial
    n16809 = 8'b00000000;
  assign n16810 = ws_step ? n15742 : displaycontrol;
  always @(posedge clk)
    n16811 <= n16810;
  initial
    n16811 = 8'b00000000;
  assign n16812 = ws_step ? n15743 : backcolor;
  always @(posedge clk)
    n16813 <= n16812;
  initial
    n16813 = 8'b00000000;
  assign n16814 = ws_step ? n15744 : screenmapbase;
  always @(posedge clk)
    n16815 <= n16814;
  initial
    n16815 = 8'b00000000;
  assign n16816 = ws_step ? n15745 : scrollx1;
  always @(posedge clk)
    n16817 <= n16816;
  initial
    n16817 = 8'b00000000;
  assign n16818 = ws_step ? n15746 : scrolly1;
  always @(posedge clk)
    n16819 <= n16818;
  initial
    n16819 = 8'b00000000;
  assign n16820 = ws_step ? n15747 : scrollx2;
  always @(posedge clk)
    n16821 <= n16820;
  initial
    n16821 = 8'b00000000;
  assign n16822 = ws_step ? n15748 : scrolly2;
  always @(posedge clk)
    n16823 <= n16822;
  initial
    n16823 = 8'b00000000;
  assign n16824 = ws_step ? n15749 : scr2winx0;
  always @(posedge clk)
    n16825 <= n16824;
  initial
    n16825 = 8'b00000000;
  assign n16826 = ws_step ? n15750 : scr2winy0;
  always @(posedge clk)
    n16827 <= n16826;
  initial
    n16827 = 8'b00000000;
  assign n16828 = ws_step ? n15751 : scr2winx1;
  always @(posedge clk)
    n16829 <= n16828;
  initial
    n16829 = 8'b00000000;
  assign n16830 = ws_step ? n15752 : scr2winy1;
  always @(posedge clk)
    n16831 <= n16830;
  initial
    n16831 = 8'b00000000;
  assign n16832 = ws_step ? n15753 : spr2winx0;
  always @(posedge clk)
    n16833 <= n16832;
  initial
    n16833 = 8'b00000000;
  assign n16834 = ws_step ? n15754 : spr2winy0;
  always @(posedge clk)
    n16835 <= n16834;
  initial
    n16835 = 8'b00000000;
  assign n16836 = ws_step ? n15755 : spr2winx1;
  always @(posedge clk)
    n16837 <= n16836;
  initial
    n16837 = 8'b00000000;
  assign n16838 = ws_step ? n15756 : spr2winy1;
  always @(posedge clk)
    n16839 <= n16838;
  initial
    n16839 = 8'b00000000;
  assign n16840 = ws_step ? n15871 : memoryarbiter;
  always @(posedge clk)
    n16841 <= n16840;
  initial
    n16841 = 3'b000;
  assign n16842 = ws_step ? n16053 : spritedmaon;
  always @(posedge clk)
    n16843 <= n16842;
  initial
    n16843 = 1'b0;
  assign n16844 = ws_step ? n16054 : spritedmacnt;
  always @(posedge clk)
    n16845 <= n16844;
  assign n16846 = ws_step ? n16055 : spritedmaaddr;
  always @(posedge clk)
    n16847 <= n16846;
  initial
    n16847 = 16'b0000000000000000;
  assign n16848 = ws_step ? n16056 : spritedmadata;
  always @(posedge clk)
    n16849 <= n16848;
  initial
    n16849 = 16'b0000000000000000;
  assign n16850 = ws_step ? n16057 : spritedmawait;
  always @(posedge clk)
    n16851 <= n16850;
  assign n16852 = n16276 ? n15976 : spritecount;
  always @(posedge clk)
    n16853 <= n16852;
  assign n16854 = ~n16005;
  assign n16855 = ws_step & n16854;
  assign n16856 = n16855 & n16051;
  assign n16859 = ws_step ? n16230 : spritelinestate;
  always @(posedge clk)
    n16860 <= n16859;
  initial
    n16860 = 3'b000;
  assign n16861 = ws_step ? n16232 : spritelinecounter;
  always @(posedge clk)
    n16862 <= n16861;
  assign n16863 = ws_step ? n16234 : spritesonline;
  always @(posedge clk)
    n16864 <= n16863;
  assign n16865 = ws_step ? n16236 : spritelinedata;
  always @(posedge clk)
    n16866 <= n16865;
  assign n16867 = ws_step ? n16283 : spritecolordata;
  always @(posedge clk)
    n16868 <= n16867;
  assign n16869 = ws_step ? n16245 : spritesclearnext;
  always @(posedge clk)
    n16870 <= n16869;
  initial
    n16870 = 1'b0;
  assign n16871 = ws_step ? n16249 : spritesloadnext;
  always @(posedge clk)
    n16872 <= n16871;
  initial
    n16872 = 1'b0;
  assign n16873 = ws_step ? n16252 : spritesloadindex;
  always @(posedge clk)
    n16874 <= n16873;
  assign n16875 = ws_step ? n16254 : spritesloaddata;
  always @(posedge clk)
    n16876 <= n16875;
  assign n16877 = ws_step ? n16289 : ram_address_spr;
  always @(posedge clk)
    n16878 <= n16877;
  initial
    n16878 = 16'b0000000000000000;
  assign n16879 = ws_step ? n15915 : ram_data_bg0;
  always @(posedge clk)
    n16880 <= n16879;
  assign n16881 = ws_step ? n15916 : ram_data_bg1;
  always @(posedge clk)
    n16882 <= n16881;
  assign n16883 = ws_step ? n15919 : ram_valid_bg0;
  always @(posedge clk)
    n16884 <= n16883;
  assign n16885 = ws_step ? n15923 : ram_valid_bg1;
  always @(posedge clk)
    n16886 <= n16885;
  assign n16887 = n16735 ? n16677 : palettecolor;
  always @(posedge clk)
    n16888 <= n16887;
  initial
    n16888 = 3'b000;
  assign n16889 = n16737 ? n16695 : poolcolor;
  always @(posedge clk)
    n16890 <= n16889;
  assign n16891 = n16739 ? n16712 : colorall;
  always @(posedge clk)
    n16892 <= n16891;
  reg [31:0] spriteram[127:0] ; // memory
  assign n16893 = spriteram[spritelinecounter];
  always @(posedge clk)
    begin
      if (n16856)
        spriteram[spritedmacnt] = n16026;
    end
  assign n16895 = palette[n16462 * 8 +: 8]; //(Bmux)
  assign n16896 = n16895[2:0];
  assign n16897 = palette[255:4];
  assign n16899 = {4'bX, n16897};
  assign n16900 = n16899[n16475 * 8 +: 8]; //(Bmux)
  assign n16901 = n16900[2:0];
  assign n16902 = palette[n16488 * 8 +: 8]; //(Bmux)
  assign n16903 = n16902[2:0];
  assign n16904 = palette[255:4];
  assign n16906 = {4'bX, n16904};
  assign n16907 = n16906[n16501 * 8 +: 8]; //(Bmux)
  assign n16908 = n16907[2:0];
  assign n16909 = palette[n16517 * 8 +: 8]; //(Bmux)
  assign n16910 = n16909[2:0];
  assign n16911 = palette[255:4];
  assign n16913 = {4'bX, n16911};
  assign n16914 = n16913[n16530 * 8 +: 8]; //(Bmux)
  assign n16915 = n16914[2:0];
  assign n16916 = palette[n16543 * 8 +: 8]; //(Bmux)
  assign n16917 = n16916[2:0];
  assign n16918 = palette[255:4];
  assign n16920 = {4'bX, n16918};
  assign n16921 = n16920[n16556 * 8 +: 8]; //(Bmux)
  assign n16922 = n16921[2:0];
  assign n16923 = palette[n16572 * 8 +: 8]; //(Bmux)
  assign n16924 = n16923[2:0];
  assign n16925 = palette[255:4];
  assign n16927 = {4'bX, n16925};
  assign n16928 = n16927[n16585 * 8 +: 8]; //(Bmux)
  assign n16929 = n16928[2:0];
  assign n16930 = palette[n16598 * 8 +: 8]; //(Bmux)
  assign n16931 = n16930[2:0];
  assign n16932 = palette[255:4];
  assign n16934 = {4'bX, n16932};
  assign n16935 = n16934[n16611 * 8 +: 8]; //(Bmux)
  assign n16936 = n16935[2:0];
  assign n16937 = palette[n16627 * 8 +: 8]; //(Bmux)
  assign n16938 = n16937[2:0];
  assign n16939 = palette[255:4];
  assign n16941 = {4'bX, n16939};
  assign n16942 = n16941[n16640 * 8 +: 8]; //(Bmux)
  assign n16943 = n16942[2:0];
  assign n16944 = palette[n16653 * 8 +: 8]; //(Bmux)
  assign n16945 = n16944[2:0];
  assign n16946 = palette[255:4];
  assign n16948 = {4'bX, n16946};
  assign n16949 = n16948[n16666 * 8 +: 8]; //(Bmux)
  assign n16950 = n16949[2:0];
  assign n16951 = palettepool[31:4];
  assign n16953 = {4'bX, n16951};
  assign n16954 = n16953[n16682 * 8 +: 8]; //(Bmux)
  assign n16955 = n16954[3:0];
  assign n16956 = palettepool[n16690 * 8 +: 8]; //(Bmux)
  assign n16957 = n16956[3:0];
endmodule
