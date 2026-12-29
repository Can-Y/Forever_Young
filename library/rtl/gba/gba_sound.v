`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_sound_Barch_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e
  (input  clk100,
   input  gb_on,
   input  reset,
   input  loading_savestate,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  lockspeed,
   input  [7:0] bus_cycles,
   input  bus_cycles_valid,
   input  timer0_tick,
   input  timer1_tick,
   output [1:0] sound_dma_req,
   output [15:0] sound_out_left,
   output [15:0] sound_out_right,
   output [31:0] debug_fifocount);
  wire [101:0] esc_n7899_o ;
  wire [31:0] n7900;
  wire [31:0] n7901;
  wire [27:0] n7902;
  wire n7903;
  wire n7904;
  wire n7905;
  wire [1:0] n7906;
  wire [3:0] n7907;
  wire n7908;
  wire [101:0] esc_n7910_o ;
  wire [31:0] n7911;
  wire [31:0] n7912;
  wire [27:0] n7913;
  wire n7914;
  wire n7915;
  wire n7916;
  wire [1:0] n7917;
  wire [3:0] n7918;
  wire n7919;
  wire [2:0] sound_1_4_master_volume_right;
  wire [2:0] sound_1_4_master_volume_left;
  wire sound_1_enable_flags_right;
  wire sound_2_enable_flags_right;
  wire sound_3_enable_flags_right;
  wire sound_4_enable_flags_right;
  wire sound_1_enable_flags_left;
  wire sound_2_enable_flags_left;
  wire sound_3_enable_flags_left;
  wire sound_4_enable_flags_left;
  wire [1:0] sound_1_4_volume;
  wire dma_sound_a_volume;
  wire dma_sound_b_volume;
  wire dma_sound_a_enable_right;
  wire dma_sound_a_enable_left;
  wire dma_sound_a_timer_select;
  wire dma_sound_a_reset_fifo;
  wire dma_sound_b_enable_right;
  wire dma_sound_b_enable_left;
  wire dma_sound_b_timer_select;
  wire dma_sound_b_reset_fifo;
  wire sound_1_on_flag;
  wire sound_2_on_flag;
  wire sound_3_on_flag;
  wire sound_4_on_flag;
  wire psg_fifo_master_enable;
  wire [15:0] reg_soundbias;
  wire soundcnt_h_dma_written;
  wire gbsound_on;
  wire [7:0] new_cycles_slow;
  wire new_cycles_valid;
  wire [7:0] bus_cycles_sum;
  wire [15:0] sound_out_ch1;
  wire [15:0] sound_out_ch2;
  wire [15:0] sound_out_ch3;
  wire [15:0] sound_out_ch4;
  wire [15:0] sound_out_dmaa_l;
  wire [15:0] sound_out_dmaa_r;
  wire [15:0] sound_out_dmab_l;
  wire [15:0] sound_out_dmab_r;
  wire sound_on_ch1;
  wire sound_on_ch2;
  wire sound_on_ch3;
  wire sound_on_ch4;
  wire sound_on_dmaa;
  wire sound_on_dmab;
  wire [15:0] soundmix1_l;
  wire [15:0] soundmix1_r;
  wire [15:0] soundmix2_l;
  wire [15:0] soundmix2_r;
  wire [15:0] soundmix3_l;
  wire [15:0] soundmix3_r;
  wire [15:0] soundmix4_l;
  wire [15:0] soundmix4_r;
  wire [15:0] soundmix14_l;
  wire [15:0] soundmix14_r;
  wire [15:0] soundmix5_l;
  wire [15:0] soundmix5_r;
  wire [15:0] soundmix6_l;
  wire [15:0] soundmix6_r;
  wire [15:0] soundmix7_l;
  wire [15:0] soundmix7_r;
  wire [15:0] soundmix8_l;
  wire [15:0] soundmix8_r;
  wire [3:0] savestate_soundon;
  wire [3:0] savestate_soundon_back;
  wire [2:0] esc_isound_1_4_master_volume_right_dout ;
  wire esc_isound_1_4_master_volume_right_written ;
  wire [3:0] esc_isound_1_4_master_volume_right_bena ;
  wire [101:0] n7976;
  wire [2:0] esc_isound_1_4_master_volume_left_dout ;
  wire esc_isound_1_4_master_volume_left_written ;
  wire [3:0] esc_isound_1_4_master_volume_left_bena ;
  wire [101:0] n7979;
  wire esc_isound_1_enable_flags_right_dout ;
  wire esc_isound_1_enable_flags_right_written ;
  wire [3:0] esc_isound_1_enable_flags_right_bena ;
  wire [101:0] n7982;
  wire esc_isound_2_enable_flags_right_dout ;
  wire esc_isound_2_enable_flags_right_written ;
  wire [3:0] esc_isound_2_enable_flags_right_bena ;
  wire [101:0] n7985;
  wire esc_isound_3_enable_flags_right_dout ;
  wire esc_isound_3_enable_flags_right_written ;
  wire [3:0] esc_isound_3_enable_flags_right_bena ;
  wire [101:0] n7988;
  wire esc_isound_4_enable_flags_right_dout ;
  wire esc_isound_4_enable_flags_right_written ;
  wire [3:0] esc_isound_4_enable_flags_right_bena ;
  wire [101:0] n7991;
  wire esc_isound_1_enable_flags_left_dout ;
  wire esc_isound_1_enable_flags_left_written ;
  wire [3:0] esc_isound_1_enable_flags_left_bena ;
  wire [101:0] n7994;
  wire esc_isound_2_enable_flags_left_dout ;
  wire esc_isound_2_enable_flags_left_written ;
  wire [3:0] esc_isound_2_enable_flags_left_bena ;
  wire [101:0] n7997;
  wire esc_isound_3_enable_flags_left_dout ;
  wire esc_isound_3_enable_flags_left_written ;
  wire [3:0] esc_isound_3_enable_flags_left_bena ;
  wire [101:0] n8000;
  wire esc_isound_4_enable_flags_left_dout ;
  wire esc_isound_4_enable_flags_left_written ;
  wire [3:0] esc_isound_4_enable_flags_left_bena ;
  wire [101:0] n8003;
  wire [1:0] esc_isound_1_4_volume_dout ;
  wire esc_isound_1_4_volume_written ;
  wire [3:0] esc_isound_1_4_volume_bena ;
  wire [101:0] n8006;
  wire esc_idma_sound_a_volume_dout ;
  wire esc_idma_sound_a_volume_written ;
  wire [3:0] esc_idma_sound_a_volume_bena ;
  wire [101:0] n8009;
  wire esc_idma_sound_b_volume_dout ;
  wire esc_idma_sound_b_volume_written ;
  wire [3:0] esc_idma_sound_b_volume_bena ;
  wire [101:0] n8012;
  wire esc_idma_sound_a_enable_right_dout ;
  wire [3:0] esc_idma_sound_a_enable_right_bena ;
  wire [101:0] n8015;
  wire esc_idma_sound_a_enable_left_dout ;
  wire esc_idma_sound_a_enable_left_written ;
  wire [3:0] esc_idma_sound_a_enable_left_bena ;
  wire [101:0] n8019;
  wire esc_idma_sound_a_timer_select_dout ;
  wire esc_idma_sound_a_timer_select_written ;
  wire [3:0] esc_idma_sound_a_timer_select_bena ;
  wire [101:0] n8022;
  wire esc_idma_sound_a_reset_fifo_dout ;
  wire esc_idma_sound_a_reset_fifo_written ;
  wire [3:0] esc_idma_sound_a_reset_fifo_bena ;
  wire [101:0] n8025;
  localparam n8027 = 1'b0;
  wire esc_idma_sound_b_enable_right_dout ;
  wire esc_idma_sound_b_enable_right_written ;
  wire [3:0] esc_idma_sound_b_enable_right_bena ;
  wire [101:0] n8029;
  wire esc_idma_sound_b_enable_left_dout ;
  wire esc_idma_sound_b_enable_left_written ;
  wire [3:0] esc_idma_sound_b_enable_left_bena ;
  wire [101:0] n8032;
  wire esc_idma_sound_b_timer_select_dout ;
  wire esc_idma_sound_b_timer_select_written ;
  wire [3:0] esc_idma_sound_b_timer_select_bena ;
  wire [101:0] n8035;
  wire esc_idma_sound_b_reset_fifo_dout ;
  wire esc_idma_sound_b_reset_fifo_written ;
  wire [3:0] esc_idma_sound_b_reset_fifo_bena ;
  wire [101:0] n8038;
  localparam n8040 = 1'b0;
  wire esc_isound_1_on_flag_dout ;
  wire esc_isound_1_on_flag_written ;
  wire [3:0] esc_isound_1_on_flag_bena ;
  wire [101:0] n8042;
  wire esc_isound_2_on_flag_dout ;
  wire esc_isound_2_on_flag_written ;
  wire [3:0] esc_isound_2_on_flag_bena ;
  wire [101:0] n8044;
  wire esc_isound_3_on_flag_dout ;
  wire esc_isound_3_on_flag_written ;
  wire [3:0] esc_isound_3_on_flag_bena ;
  wire [101:0] n8046;
  wire esc_isound_4_on_flag_dout ;
  wire esc_isound_4_on_flag_written ;
  wire [3:0] esc_isound_4_on_flag_bena ;
  wire [101:0] n8048;
  wire esc_ipsg_fifo_master_enable_dout ;
  wire esc_ipsg_fifo_master_enable_written ;
  wire [3:0] esc_ipsg_fifo_master_enable_bena ;
  wire [101:0] n8050;
  wire [15:0] esc_ireg_soundbias_dout ;
  wire esc_ireg_soundbias_written ;
  wire [3:0] esc_ireg_soundbias_bena ;
  wire [101:0] n8053;
  wire [15:0] esc_isoundcnt_xhighzero_dout ;
  wire esc_isoundcnt_xhighzero_written ;
  wire [3:0] esc_isoundcnt_xhighzero_bena ;
  wire [101:0] n8056;
  localparam [15:0] n8058 = 16'b0000000000000000;
  wire [15:0] esc_isoundbias_highzero_dout ;
  wire esc_isoundbias_highzero_written ;
  wire [3:0] esc_isoundbias_highzero_bena ;
  wire [101:0] n8059;
  localparam [15:0] n8061 = 16'b0000000000000000;
  wire n8064;
  wire n8066;
  wire n8067;
  wire n8068;
  wire n8069;
  wire n8073;
  wire n8075;
  wire n8076;
  wire n8077;
  wire n8078;
  wire n8082;
  wire n8084;
  wire n8085;
  wire n8086;
  wire n8087;
  wire n8091;
  wire n8093;
  wire n8094;
  wire n8095;
  wire n8096;
  wire esc_isavestate_soundon_written ;
  wire [3:0] esc_isavestate_soundon_bena ;
  wire [101:0] n8098;
  wire n8101;
  wire [101:0] n8102;
  wire n8106;
  wire [101:0] n8107;
  wire n8111;
  wire [101:0] n8112;
  wire n8116;
  wire [101:0] n8117;
  wire esc_igba_sound_dmaa_dma_req ;
  wire esc_igba_sound_dmaa_new_sample_out ;
  wire [31:0] esc_igba_sound_dmaa_debug_fifocount ;
  wire [101:0] n8121;
  wire [101:0] n8123;
  wire esc_igba_sound_dmab_dma_req ;
  wire esc_igba_sound_dmab_new_sample_out ;
  wire [31:0] esc_igba_sound_dmab_debug_fifocount ;
  wire [101:0] n8131;
  wire [101:0] n8133;
  wire n8142;
  wire [7:0] n8143;
  wire n8145;
  wire [7:0] n8147;
  wire n8150;
  wire [7:0] n8151;
  wire n8153;
  wire [7:0] n8154;
  wire n8156;
  wire [7:0] n8158;
  wire [7:0] n8160;
  wire n8163;
  wire [7:0] n8164;
  wire n8165;
  wire n8169;
  wire n8170;
  wire [15:0] n8172;
  wire n8174;
  wire n8175;
  wire [15:0] n8177;
  wire n8179;
  wire n8180;
  wire [15:0] n8181;
  wire [15:0] n8182;
  wire n8184;
  wire n8185;
  wire [15:0] n8186;
  wire [15:0] n8187;
  wire n8189;
  wire n8190;
  wire [15:0] n8191;
  wire [15:0] n8192;
  wire n8194;
  wire n8195;
  wire [15:0] n8196;
  wire [15:0] n8197;
  wire n8199;
  wire n8200;
  wire [15:0] n8201;
  wire [15:0] n8202;
  wire n8204;
  wire n8205;
  wire [15:0] n8206;
  wire [15:0] n8207;
  wire [30:0] n8208;
  wire [31:0] n8209;
  wire [31:0] n8210;
  wire [31:0] n8211;
  wire [15:0] n8212;
  wire [30:0] n8213;
  wire [31:0] n8214;
  wire [31:0] n8215;
  wire [31:0] n8216;
  wire [15:0] n8217;
  wire [30:0] n8218;
  wire [31:0] n8219;
  wire [31:0] n8221;
  wire [15:0] n8222;
  wire [31:0] n8223;
  wire [31:0] n8225;
  wire [15:0] n8226;
  wire n8228;
  wire [31:0] n8229;
  wire [31:0] n8231;
  wire [15:0] n8232;
  wire [31:0] n8233;
  wire [31:0] n8235;
  wire [15:0] n8236;
  wire n8238;
  wire n8240;
  wire n8242;
  wire [3:0] n8243;
  reg [15:0] n8245;
  reg [15:0] n8247;
  wire [15:0] n8248;
  wire [15:0] n8249;
  wire [15:0] n8250;
  wire [15:0] n8251;
  wire [15:0] n8252;
  wire [15:0] n8253;
  wire [15:0] n8254;
  wire [15:0] n8255;
  wire [31:0] n8289;
  wire [31:0] n8291;
  wire [15:0] n8292;
  wire n8294;
  wire n8295;
  wire [15:0] n8296;
  wire [31:0] n8297;
  wire [31:0] n8299;
  wire [15:0] n8300;
  wire n8302;
  wire n8303;
  wire n8304;
  wire [15:0] n8305;
  wire [31:0] n8307;
  wire [31:0] n8309;
  wire [15:0] n8310;
  wire n8312;
  wire n8313;
  wire [15:0] n8314;
  wire [31:0] n8315;
  wire [31:0] n8317;
  wire [15:0] n8318;
  wire n8320;
  wire n8321;
  wire n8322;
  wire [15:0] n8323;
  wire [3:0] n8325;
  wire [101:0] n8326;
  wire [101:0] n8327;
  wire [101:0] n8328;
  wire [101:0] n8329;
  wire [101:0] n8330;
  wire [101:0] n8331;
  wire [101:0] n8332;
  wire [101:0] n8333;
  wire [101:0] n8334;
  wire [101:0] n8335;
  wire [101:0] n8336;
  wire [101:0] n8337;
  wire [101:0] n8338;
  wire [101:0] n8339;
  wire [101:0] n8340;
  wire [101:0] n8341;
  wire [101:0] n8342;
  wire [101:0] n8343;
  wire [101:0] n8344;
  wire [101:0] n8345;
  wire [101:0] n8346;
  wire [101:0] n8347;
  wire [101:0] n8348;
  wire [101:0] n8349;
  wire [101:0] n8350;
  wire [101:0] n8351;
  wire [101:0] n8352;
  wire [101:0] n8353;
  wire [101:0] n8354;
  wire [101:0] n8355;
  wire [101:0] n8356;
  wire [101:0] n8357;
  wire [101:0] n8358;
  wire [101:0] n8359;
  wire [101:0] n8360;
  wire [101:0] n8361;
  wire [1:0] n8362;
  reg n8363;
  reg [7:0] n8364;
  reg n8365;
  wire [7:0] n8366;
  reg [7:0] n8367;
  reg [15:0] n8368;
  reg [15:0] n8369;
  reg [15:0] n8370;
  reg [15:0] n8371;
  reg [15:0] n8372;
  reg [15:0] n8373;
  reg [15:0] n8374;
  reg [15:0] n8375;
  reg [15:0] n8376;
  reg [15:0] n8377;
  reg [15:0] n8378;
  reg [15:0] n8379;
  reg [15:0] n8380;
  reg [15:0] n8381;
  reg [15:0] n8382;
  reg [15:0] n8383;
  reg [15:0] n8384;
  reg [15:0] n8385;
  assign sound_dma_req = n8362; //(module output)
  assign sound_out_left = n8296; //(module output)
  assign sound_out_right = n8314; //(module output)
  assign debug_fifocount = esc_igba_sound_dmaa_debug_fifocount ; //(module output)
  assign tx_savestate_bus = n8327; // (inout - port)
  assign esc_n7899_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n8361; // (inout - port)
  assign esc_n7910_o  = rx_gb_bus; // (inout - read)
  assign sound_1_4_master_volume_right = esc_isound_1_4_master_volume_right_dout;
  assign sound_1_4_master_volume_left = esc_isound_1_4_master_volume_left_dout;
  assign sound_1_enable_flags_right = esc_isound_1_enable_flags_right_dout;
  assign sound_2_enable_flags_right = esc_isound_2_enable_flags_right_dout;
  assign sound_3_enable_flags_right = esc_isound_3_enable_flags_right_dout;
  assign sound_4_enable_flags_right = esc_isound_4_enable_flags_right_dout;
  assign sound_1_enable_flags_left = esc_isound_1_enable_flags_left_dout;
  assign sound_2_enable_flags_left = esc_isound_2_enable_flags_left_dout;
  assign sound_3_enable_flags_left = esc_isound_3_enable_flags_left_dout;
  assign sound_4_enable_flags_left = esc_isound_4_enable_flags_left_dout;
  assign sound_1_4_volume = esc_isound_1_4_volume_dout;
  assign dma_sound_a_volume = esc_idma_sound_a_volume_dout;
  assign dma_sound_b_volume = esc_idma_sound_b_volume_dout;
  assign dma_sound_a_enable_right = esc_idma_sound_a_enable_right_dout;
  assign dma_sound_a_enable_left = esc_idma_sound_a_enable_left_dout;
  assign dma_sound_a_timer_select = esc_idma_sound_a_timer_select_dout;
  assign dma_sound_a_reset_fifo = esc_idma_sound_a_reset_fifo_dout;
  assign dma_sound_b_enable_right = esc_idma_sound_b_enable_right_dout;
  assign dma_sound_b_enable_left = esc_idma_sound_b_enable_left_dout;
  assign dma_sound_b_timer_select = esc_idma_sound_b_timer_select_dout;
  assign dma_sound_b_reset_fifo = esc_idma_sound_b_reset_fifo_dout;
  assign sound_1_on_flag = n8069;
  assign sound_2_on_flag = n8078;
  assign sound_3_on_flag = n8087;
  assign sound_4_on_flag = n8096;
  assign psg_fifo_master_enable = esc_ipsg_fifo_master_enable_dout;
  assign reg_soundbias = esc_ireg_soundbias_dout;
  assign gbsound_on = n8363;
  assign new_cycles_slow = n8364;
  assign new_cycles_valid = n8365;
  assign bus_cycles_sum = n8367;
  assign soundmix1_l = n8368;
  assign soundmix1_r = n8369;
  assign soundmix2_l = n8370;
  assign soundmix2_r = n8371;
  assign soundmix3_l = n8372;
  assign soundmix3_r = n8373;
  assign soundmix4_l = n8374;
  assign soundmix4_r = n8375;
  assign soundmix14_l = n8376;
  assign soundmix14_r = n8377;
  assign soundmix5_l = n8378;
  assign soundmix5_r = n8379;
  assign soundmix6_l = n8380;
  assign soundmix6_r = n8381;
  assign soundmix7_l = n8382;
  assign soundmix7_r = n8383;
  assign soundmix8_l = n8384;
  assign soundmix8_r = n8385;
  assign savestate_soundon_back = n8325; // (signal)
  eprocreg_gba_Barch_0_89f94cdf060721510a2d3be4e4ab3e9c4ff41005 isound_1_4_master_volume_right (
    .clk(clk100),
    .din(sound_1_4_master_volume_right),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n7976),
    .dout(esc_isound_1_4_master_volume_right_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_95dc2de097f21a634c77e0862939976febddc681 isound_1_4_master_volume_left (
    .clk(clk100),
    .din(sound_1_4_master_volume_left),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n7979),
    .dout(esc_isound_1_4_master_volume_left_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_d8ddf7b78d0aa8f5d57b750ebfe5f02ad0ccf8d5 isound_1_enable_flags_right (
    .clk(clk100),
    .din(sound_1_enable_flags_right),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n7982),
    .dout(esc_isound_1_enable_flags_right_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_b1eaff6604aaf0c98d452a3b86df69f67e12213d isound_2_enable_flags_right (
    .clk(clk100),
    .din(sound_2_enable_flags_right),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n7985),
    .dout(esc_isound_2_enable_flags_right_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_81fcbe0e1761a29f214740b39a5c7412ed268754 isound_3_enable_flags_right (
    .clk(clk100),
    .din(sound_3_enable_flags_right),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n7988),
    .dout(esc_isound_3_enable_flags_right_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_15599eff8eb86ce61cf8a19ec341aa626cdb61ce isound_4_enable_flags_right (
    .clk(clk100),
    .din(sound_4_enable_flags_right),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n7991),
    .dout(esc_isound_4_enable_flags_right_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_8d87a51a40979cabd8a2e96dc613c207a04a9a07 isound_1_enable_flags_left (
    .clk(clk100),
    .din(sound_1_enable_flags_left),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n7994),
    .dout(esc_isound_1_enable_flags_left_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_d63820b256dafcdc2aae5b79b7ad5ad27e7a97df isound_2_enable_flags_left (
    .clk(clk100),
    .din(sound_2_enable_flags_left),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n7997),
    .dout(esc_isound_2_enable_flags_left_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_1d255d31c2068164b8de4f3ead0f9acc50cf574b isound_3_enable_flags_left (
    .clk(clk100),
    .din(sound_3_enable_flags_left),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8000),
    .dout(esc_isound_3_enable_flags_left_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_5ef4f783ca50a45b92027c82502769e64464a5a7 isound_4_enable_flags_left (
    .clk(clk100),
    .din(sound_4_enable_flags_left),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8003),
    .dout(esc_isound_4_enable_flags_left_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_8467d0ed7d3f19a561407560bfa168bd4046d0d3 isound_1_4_volume (
    .clk(clk100),
    .din(sound_1_4_volume),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8006),
    .dout(esc_isound_1_4_volume_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_69d513eb33d7e6bb8a7d2f626b08ae87cfa24cf6 idma_sound_a_volume (
    .clk(clk100),
    .din(dma_sound_a_volume),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8009),
    .dout(esc_idma_sound_a_volume_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_b7c145d9c0c2876b7a91119484b38a1d52ea0b90 idma_sound_b_volume (
    .clk(clk100),
    .din(dma_sound_b_volume),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8012),
    .dout(esc_idma_sound_b_volume_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_331c66eef630fa1673d599b4165ed94880f14168 idma_sound_a_enable_right (
    .clk(clk100),
    .din(dma_sound_a_enable_right),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8015),
    .dout(esc_idma_sound_a_enable_right_dout ),
    .written(soundcnt_h_dma_written),
    .bena());
  eprocreg_gba_Barch_0_ee80412934a507e7cdd7e1e828cc8e1496ddfd21 idma_sound_a_enable_left (
    .clk(clk100),
    .din(dma_sound_a_enable_left),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8019),
    .dout(esc_idma_sound_a_enable_left_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_4572735433be9e7f53983781f79d4bb4d9a902cd idma_sound_a_timer_select (
    .clk(clk100),
    .din(dma_sound_a_timer_select),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8022),
    .dout(esc_idma_sound_a_timer_select_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_6d01fd7fd09cdd489079f8fb46a54cfdfa1afcdd idma_sound_a_reset_fifo (
    .clk(clk100),
    .din(1'b0),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8025),
    .dout(esc_idma_sound_a_reset_fifo_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_a2081333cd8b4f44b78216c13247f032f12745bd idma_sound_b_enable_right (
    .clk(clk100),
    .din(dma_sound_b_enable_right),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8029),
    .dout(esc_idma_sound_b_enable_right_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_963bc37e56c0fe146e435b4f756dabbd85ba3f18 idma_sound_b_enable_left (
    .clk(clk100),
    .din(dma_sound_b_enable_left),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8032),
    .dout(esc_idma_sound_b_enable_left_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_521ef6c2438724b5ae148cc726e37f83847f255d idma_sound_b_timer_select (
    .clk(clk100),
    .din(dma_sound_b_timer_select),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8035),
    .dout(esc_idma_sound_b_timer_select_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_960cb10c1495982e1dbb5c80a2ddb252941cad79 idma_sound_b_reset_fifo (
    .clk(clk100),
    .din(1'b0),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8038),
    .dout(esc_idma_sound_b_reset_fifo_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_12a8fc01c8acf3c78891897a18f1ee316bedf914 isound_1_on_flag (
    .clk(clk100),
    .din(sound_1_on_flag),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8042),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_73b119e95b2092e407aec1bab83ce85e66a8492f isound_2_on_flag (
    .clk(clk100),
    .din(sound_2_on_flag),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8044),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_2256024b13104d92bc24458cb5284e04f87c75c3 isound_3_on_flag (
    .clk(clk100),
    .din(sound_3_on_flag),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8046),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_a3aed866671c4429f52085e72cbf8a9a5059b527 isound_4_on_flag (
    .clk(clk100),
    .din(sound_4_on_flag),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8048),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_f17e0c072e564fd6db32a8dfda87f9c76cb49041 ipsg_fifo_master_enable (
    .clk(clk100),
    .din(psg_fifo_master_enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8050),
    .dout(esc_ipsg_fifo_master_enable_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_1038c9de6efbaeadae94a40fd72c09330bb3361f ireg_soundbias (
    .clk(clk100),
    .din(reg_soundbias),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8053),
    .dout(esc_ireg_soundbias_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_44d1cd412400b79e5a314b56bcf1fc753be7a55a isoundcnt_xhighzero (
    .clk(clk100),
    .din(16'b0000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8056),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_c3b9972ddda36a31e194e44eaa87e930e436f19c isoundbias_highzero (
    .clk(clk100),
    .din(16'b0000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n8059),
    .dout(),
    .written(),
    .bena());
  assign n8064 = sound_1_enable_flags_left == 1'b1;
  assign n8066 = sound_1_enable_flags_right == 1'b1;
  assign n8067 = n8064 | n8066;
  assign n8068 = n8067 & sound_on_ch1;
  assign n8069 = n8068 ? 1'b1 : 1'b0;
  assign n8073 = sound_2_enable_flags_left == 1'b1;
  assign n8075 = sound_2_enable_flags_right == 1'b1;
  assign n8076 = n8073 | n8075;
  assign n8077 = n8076 & sound_on_ch2;
  assign n8078 = n8077 ? 1'b1 : 1'b0;
  assign n8082 = sound_3_enable_flags_left == 1'b1;
  assign n8084 = sound_3_enable_flags_right == 1'b1;
  assign n8085 = n8082 | n8084;
  assign n8086 = n8085 & sound_on_ch3;
  assign n8087 = n8086 ? 1'b1 : 1'b0;
  assign n8091 = sound_4_enable_flags_left == 1'b1;
  assign n8093 = sound_4_enable_flags_right == 1'b1;
  assign n8094 = n8091 | n8093;
  assign n8095 = n8094 & sound_on_ch4;
  assign n8096 = n8095 ? 1'b1 : 1'b0;
  eprocreg_gba_Barch_0_214c9c1dc3fd9114b2e3eb3ff0a9cb4a37cb21e4 isavestate_soundon (
    .clk(clk100),
    .din(savestate_soundon_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8098),
    .dout(savestate_soundon),
    .written(),
    .bena());
  gba_sound_ch1_Barch_bf3c5d5d9e4bd1e97553ae21463a29e90ab8338d igba_sound_ch1 (
    .clk100(clk100),
    .reset(reset),
    .gb_on(gbsound_on),
    .ch_on_ss(n8101),
    .loading_savestate(loading_savestate),
    .new_cycles_valid(new_cycles_valid),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8102),
    .sound_out(sound_out_ch1),
    .sound_on(sound_on_ch1));
  assign n8101 = savestate_soundon[0]; // extract
  gba_sound_ch1_Barch_b68074a1cfd13b9b6b4ebf6482455b9383727b10 igba_sound_ch2 (
    .clk100(clk100),
    .reset(reset),
    .gb_on(gbsound_on),
    .ch_on_ss(n8106),
    .loading_savestate(loading_savestate),
    .new_cycles_valid(new_cycles_valid),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8107),
    .sound_out(sound_out_ch2),
    .sound_on(sound_on_ch2));
  assign n8106 = savestate_soundon[1]; // extract
  gba_sound_ch3_Barch igba_sound_ch3 (
    .clk100(clk100),
    .reset(reset),
    .gb_on(gbsound_on),
    .ch_on_ss(n8111),
    .loading_savestate(loading_savestate),
    .new_cycles_valid(new_cycles_valid),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8112),
    .sound_out(sound_out_ch3),
    .sound_on(sound_on_ch3));
  assign n8111 = savestate_soundon[2]; // extract
  gba_sound_ch4_Barch igba_sound_ch4 (
    .clk100(clk100),
    .reset(reset),
    .gb_on(gbsound_on),
    .ch_on_ss(n8116),
    .loading_savestate(loading_savestate),
    .new_cycles_valid(new_cycles_valid),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8117),
    .sound_out(sound_out_ch4),
    .sound_on(sound_on_ch4));
  assign n8116 = savestate_soundon[3]; // extract
  gba_sound_dma_Barch_d6854d04d565c92b9c54b909804c22419a7fbb35 igba_sound_dmaa (
    .clk100(clk100),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .settings_new(soundcnt_h_dma_written),
    .enable_right(dma_sound_a_enable_right),
    .enable_left(dma_sound_a_enable_left),
    .timer_select(dma_sound_a_timer_select),
    .reset_fifo(dma_sound_a_reset_fifo),
    .volume_high(dma_sound_a_volume),
    .timer0_tick(timer0_tick),
    .timer1_tick(timer1_tick),
    .rx_savestate_bus(rx_savestate_bus), .tx_savestate_bus(n8121),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8123),
    .dma_req(esc_igba_sound_dmaa_dma_req ),
    .sound_out_left(sound_out_dmaa_l),
    .sound_out_right(sound_out_dmaa_r),
    .sound_on(sound_on_dmaa),
    .new_sample_out(),
    .debug_fifocount(esc_igba_sound_dmaa_debug_fifocount ));
  gba_sound_dma_Barch_362a08ed7ffdab0a1e872b4c1d34d8c648b0c229 igba_sound_dmab (
    .clk100(clk100),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .settings_new(soundcnt_h_dma_written),
    .enable_right(dma_sound_b_enable_right),
    .enable_left(dma_sound_b_enable_left),
    .timer_select(dma_sound_b_timer_select),
    .reset_fifo(dma_sound_b_reset_fifo),
    .volume_high(dma_sound_b_volume),
    .timer0_tick(timer0_tick),
    .timer1_tick(timer1_tick),
    .rx_savestate_bus(rx_savestate_bus), .tx_savestate_bus(n8131),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n8133),
    .dma_req(esc_igba_sound_dmab_dma_req ),
    .sound_out_left(sound_out_dmab_l),
    .sound_out_right(sound_out_dmab_r),
    .sound_on(sound_on_dmab),
    .new_sample_out(),
    .debug_fifocount());
  assign n8142 = gb_on & psg_fifo_master_enable;
  assign n8143 = bus_cycles_sum + bus_cycles;
  assign n8145 = $unsigned(bus_cycles_sum) >= $unsigned(8'b00000100);
  assign n8147 = bus_cycles_sum - 8'b00000100;
  assign n8150 = n8145 ? 1'b1 : 1'b0;
  assign n8151 = n8145 ? n8147 : bus_cycles_sum;
  assign n8153 = bus_cycles_valid ? 1'b0 : n8150;
  assign n8154 = bus_cycles_valid ? n8143 : n8151;
  assign n8156 = $unsigned(new_cycles_slow) < $unsigned(8'b00011000);
  assign n8158 = new_cycles_slow + 8'b00000001;
  assign n8160 = n8156 ? n8158 : 8'b00000000;
  assign n8163 = n8156 ? 1'b0 : 1'b1;
  assign n8164 = lockspeed ? new_cycles_slow : n8160;
  assign n8165 = lockspeed ? n8153 : n8163;
  assign n8169 = sound_1_enable_flags_left == 1'b1;
  assign n8170 = n8169 & sound_on_ch1;
  assign n8172 = n8170 ? sound_out_ch1 : 16'b0000000000000000;
  assign n8174 = sound_1_enable_flags_right == 1'b1;
  assign n8175 = n8174 & sound_on_ch1;
  assign n8177 = n8175 ? sound_out_ch1 : 16'b0000000000000000;
  assign n8179 = sound_2_enable_flags_left == 1'b1;
  assign n8180 = n8179 & sound_on_ch2;
  assign n8181 = soundmix1_l + sound_out_ch2;
  assign n8182 = n8180 ? n8181 : soundmix1_l;
  assign n8184 = sound_2_enable_flags_right == 1'b1;
  assign n8185 = n8184 & sound_on_ch2;
  assign n8186 = soundmix1_r + sound_out_ch2;
  assign n8187 = n8185 ? n8186 : soundmix1_r;
  assign n8189 = sound_3_enable_flags_left == 1'b1;
  assign n8190 = n8189 & sound_on_ch3;
  assign n8191 = soundmix2_l + sound_out_ch3;
  assign n8192 = n8190 ? n8191 : soundmix2_l;
  assign n8194 = sound_3_enable_flags_right == 1'b1;
  assign n8195 = n8194 & sound_on_ch3;
  assign n8196 = soundmix2_r + sound_out_ch3;
  assign n8197 = n8195 ? n8196 : soundmix2_r;
  assign n8199 = sound_4_enable_flags_left == 1'b1;
  assign n8200 = n8199 & sound_on_ch4;
  assign n8201 = soundmix3_l + sound_out_ch4;
  assign n8202 = n8200 ? n8201 : soundmix3_l;
  assign n8204 = sound_4_enable_flags_right == 1'b1;
  assign n8205 = n8204 & sound_on_ch4;
  assign n8206 = soundmix3_r + sound_out_ch4;
  assign n8207 = n8205 ? n8206 : soundmix3_r;
  assign n8208 = {28'b0, sound_1_4_master_volume_left};  // uext
  assign n8209 = {1'b0, n8208};  // uext
  assign n8210 = {{16{soundmix4_l[15]}}, soundmix4_l}; // sext
  assign n8211 = $signed(n8210) * $signed(n8209); // smul
  assign n8212 = n8211[15:0];  // trunc
  assign n8213 = {28'b0, sound_1_4_master_volume_right};  // uext
  assign n8214 = {1'b0, n8213};  // uext
  assign n8215 = {{16{soundmix4_r[15]}}, soundmix4_r}; // sext
  assign n8216 = $signed(n8215) * $signed(n8214); // smul
  assign n8217 = n8216[15:0];  // trunc
  assign n8218 = {29'b0, sound_1_4_volume};  // uext
  assign n8219 = {{16{soundmix14_l[15]}}, soundmix14_l}; // sext
  assign n8221 = $signed(n8219) / $signed(32'b00000000000000000000000000000100); // sdiv
  assign n8222 = n8221[15:0];  // trunc
  assign n8223 = {{16{soundmix14_r[15]}}, soundmix14_r}; // sext
  assign n8225 = $signed(n8223) / $signed(32'b00000000000000000000000000000100); // sdiv
  assign n8226 = n8225[15:0];  // trunc
  assign n8228 = n8218 == 31'b0000000000000000000000000000000;
  assign n8229 = {{16{soundmix14_l[15]}}, soundmix14_l}; // sext
  assign n8231 = $signed(n8229) / $signed(32'b00000000000000000000000000000010); // sdiv
  assign n8232 = n8231[15:0];  // trunc
  assign n8233 = {{16{soundmix14_r[15]}}, soundmix14_r}; // sext
  assign n8235 = $signed(n8233) / $signed(32'b00000000000000000000000000000010); // sdiv
  assign n8236 = n8235[15:0];  // trunc
  assign n8238 = n8218 == 31'b0000000000000000000000000000001;
  assign n8240 = n8218 == 31'b0000000000000000000000000000010;
  assign n8242 = n8218 == 31'b0000000000000000000000000000011;
  assign n8243 = {n8242, n8240, n8238, n8228};
  always @*
    case (n8243)
      4'b1000: n8245 = 16'b0000000000000000;
      4'b0100: n8245 = soundmix14_l;
      4'b0010: n8245 = n8232;
      4'b0001: n8245 = n8222;
      default: n8245 = soundmix5_l;
    endcase
  always @*
    case (n8243)
      4'b1000: n8247 = 16'b0000000000000000;
      4'b0100: n8247 = soundmix14_r;
      4'b0010: n8247 = n8236;
      4'b0001: n8247 = n8226;
      default: n8247 = soundmix5_r;
    endcase
  assign n8248 = soundmix5_l - sound_out_dmaa_l;
  assign n8249 = soundmix5_r - sound_out_dmaa_r;
  assign n8250 = sound_on_dmaa ? n8248 : soundmix5_l;
  assign n8251 = sound_on_dmaa ? n8249 : soundmix5_r;
  assign n8252 = soundmix6_l - sound_out_dmab_l;
  assign n8253 = soundmix6_r - sound_out_dmab_r;
  assign n8254 = sound_on_dmab ? n8252 : soundmix6_l;
  assign n8255 = sound_on_dmab ? n8253 : soundmix6_r;
  assign n8289 = {{16{soundmix8_l[15]}}, soundmix8_l}; // sext
  assign n8291 = $signed(n8289) * $signed(32'b00000000000000000000000000010000); // smul
  assign n8292 = n8291[15:0];  // trunc
  assign n8294 = psg_fifo_master_enable == 1'b1;
  assign n8295 = lockspeed & n8294;
  assign n8296 = n8295 ? n8292 : n8305;
  assign n8297 = {{16{soundmix8_l[15]}}, soundmix8_l}; // sext
  assign n8299 = $signed(n8297) * $signed(32'b00000000000000000000000000000100); // smul
  assign n8300 = n8299[15:0];  // trunc
  assign n8302 = psg_fifo_master_enable == 1'b1;
  assign n8303 = ~lockspeed;
  assign n8304 = n8303 & n8302;
  assign n8305 = n8304 ? n8300 : 16'b0000000000000000;
  assign n8307 = {{16{soundmix8_r[15]}}, soundmix8_r}; // sext
  assign n8309 = $signed(n8307) * $signed(32'b00000000000000000000000000010000); // smul
  assign n8310 = n8309[15:0];  // trunc
  assign n8312 = psg_fifo_master_enable == 1'b1;
  assign n8313 = lockspeed & n8312;
  assign n8314 = n8313 ? n8310 : n8323;
  assign n8315 = {{16{soundmix8_r[15]}}, soundmix8_r}; // sext
  assign n8317 = $signed(n8315) * $signed(32'b00000000000000000000000000000100); // smul
  assign n8318 = n8317[15:0];  // trunc
  assign n8320 = psg_fifo_master_enable == 1'b1;
  assign n8321 = ~lockspeed;
  assign n8322 = n8321 & n8320;
  assign n8323 = n8322 ? n8318 : 16'b0000000000000000;
  assign n8325 = {sound_on_ch4, sound_on_ch3, sound_on_ch2, sound_on_ch1};
  assign n8326 = n8098 | n8121;
  assign n8327 = n8326 | n8131;
  assign n8328 = n7976 | n7979;
  assign n8329 = n8328 | n7982;
  assign n8330 = n8329 | n7985;
  assign n8331 = n8330 | n7988;
  assign n8332 = n8331 | n7991;
  assign n8333 = n8332 | n7994;
  assign n8334 = n8333 | n7997;
  assign n8335 = n8334 | n8000;
  assign n8336 = n8335 | n8003;
  assign n8337 = n8336 | n8006;
  assign n8338 = n8337 | n8009;
  assign n8339 = n8338 | n8012;
  assign n8340 = n8339 | n8015;
  assign n8341 = n8340 | n8019;
  assign n8342 = n8341 | n8022;
  assign n8343 = n8342 | n8025;
  assign n8344 = n8343 | n8029;
  assign n8345 = n8344 | n8032;
  assign n8346 = n8345 | n8035;
  assign n8347 = n8346 | n8038;
  assign n8348 = n8347 | n8042;
  assign n8349 = n8348 | n8044;
  assign n8350 = n8349 | n8046;
  assign n8351 = n8350 | n8048;
  assign n8352 = n8351 | n8050;
  assign n8353 = n8352 | n8053;
  assign n8354 = n8353 | n8056;
  assign n8355 = n8354 | n8059;
  assign n8356 = n8355 | n8102;
  assign n8357 = n8356 | n8107;
  assign n8358 = n8357 | n8112;
  assign n8359 = n8358 | n8117;
  assign n8360 = n8359 | n8123;
  assign n8361 = n8360 | n8133;
  assign n8362 = {esc_igba_sound_dmab_dma_req , esc_igba_sound_dmaa_dma_req };
  always @(posedge clk100)
    n8363 <= n8142;
  initial
    n8363 = 1'b0;
  always @(posedge clk100)
    n8364 <= n8164;
  initial
    n8364 = 8'b00000000;
  always @(posedge clk100)
    n8365 <= n8165;
  initial
    n8365 = 1'b0;
  assign n8366 = lockspeed ? n8154 : bus_cycles_sum;
  always @(posedge clk100)
    n8367 <= n8366;
  initial
    n8367 = 8'b00000000;
  always @(posedge clk100)
    n8368 <= n8172;
  initial
    n8368 = 16'b0000000000000000;
  always @(posedge clk100)
    n8369 <= n8177;
  initial
    n8369 = 16'b0000000000000000;
  always @(posedge clk100)
    n8370 <= n8182;
  initial
    n8370 = 16'b0000000000000000;
  always @(posedge clk100)
    n8371 <= n8187;
  initial
    n8371 = 16'b0000000000000000;
  always @(posedge clk100)
    n8372 <= n8192;
  initial
    n8372 = 16'b0000000000000000;
  always @(posedge clk100)
    n8373 <= n8197;
  initial
    n8373 = 16'b0000000000000000;
  always @(posedge clk100)
    n8374 <= n8202;
  initial
    n8374 = 16'b0000000000000000;
  always @(posedge clk100)
    n8375 <= n8207;
  initial
    n8375 = 16'b0000000000000000;
  always @(posedge clk100)
    n8376 <= n8212;
  initial
    n8376 = 16'b0000000000000000;
  always @(posedge clk100)
    n8377 <= n8217;
  initial
    n8377 = 16'b0000000000000000;
  always @(posedge clk100)
    n8378 <= n8245;
  initial
    n8378 = 16'b0000000000000000;
  always @(posedge clk100)
    n8379 <= n8247;
  initial
    n8379 = 16'b0000000000000000;
  always @(posedge clk100)
    n8380 <= n8250;
  initial
    n8380 = 16'b0000000000000000;
  always @(posedge clk100)
    n8381 <= n8251;
  initial
    n8381 = 16'b0000000000000000;
  always @(posedge clk100)
    n8382 <= n8254;
  initial
    n8382 = 16'b0000000000000000;
  always @(posedge clk100)
    n8383 <= n8255;
  initial
    n8383 = 16'b0000000000000000;
  always @(posedge clk100)
    n8384 <= soundmix7_l;
  initial
    n8384 = 16'b0000000000000000;
  always @(posedge clk100)
    n8385 <= soundmix7_r;
  initial
    n8385 = 16'b0000000000000000;
endmodule
