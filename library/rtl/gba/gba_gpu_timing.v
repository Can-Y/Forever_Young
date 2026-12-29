`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_gpu_timing_Barch_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e
  (input  clk100,
   input  gb_on,
   input  reset,
   input  lockspeed,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   output irp_hblank,
   output irp_vblank,
   output irp_lcdstat,
   input  vram_block_mode,
   output vram_blocked,
   output videodma_start,
   output videodma_stop,
   output line_trigger,
   output hblank_trigger,
   output vblank_trigger,
   output drawline,
   output refpoint_update,
   output newline_invsync,
   output [7:0] linecounter_drawer,
   output [8:0] pixelpos,
   output [31:0] dispstat_debug);
  wire [101:0] esc_n39204_o ;
  wire [31:0] n39205;
  wire [31:0] n39206;
  wire [27:0] n39207;
  wire n39208;
  wire n39209;
  wire n39210;
  wire [1:0] n39211;
  wire [3:0] n39212;
  wire n39213;
  wire [101:0] esc_n39215_o ;
  wire [31:0] n39216;
  wire [31:0] n39217;
  wire [27:0] n39218;
  wire n39219;
  wire n39220;
  wire n39221;
  wire [1:0] n39222;
  wire [3:0] n39223;
  wire n39224;
  wire reg_dispstat_v_blank_flag;
  wire reg_dispstat_h_blank_flag;
  wire reg_dispstat_v_counter_flag;
  wire reg_dispstat_v_blank_irq_enable;
  wire reg_dispstat_h_blank_irq_enable;
  wire reg_dispstat_v_counter_irq_enable;
  wire [7:0] reg_dispstat_v_count_setting;
  localparam [15:0] n39259 = 16'b0000000000000000;
  wire [15:0] reg_vcount;
  wire [1:0] gpustate;
  wire [7:0] linecounter;
  wire [11:0] cycles;
  wire drawsoon;
  wire [24:0] savestate_gpu;
  wire [24:0] savestate_gpu_back;
  wire esc_isavestate_gpu_written ;
  wire [3:0] esc_isavestate_gpu_bena ;
  wire [101:0] n39265;
  wire esc_ireg_dispstat_v_blank_flag_dout ;
  wire esc_ireg_dispstat_v_blank_flag_written ;
  wire [3:0] esc_ireg_dispstat_v_blank_flag_bena ;
  wire [101:0] n39268;
  wire esc_ireg_dispstat_h_blank_flag_dout ;
  wire esc_ireg_dispstat_h_blank_flag_written ;
  wire [3:0] esc_ireg_dispstat_h_blank_flag_bena ;
  wire [101:0] n39270;
  wire esc_ireg_dispstat_v_counter_flag_dout ;
  wire esc_ireg_dispstat_v_counter_flag_written ;
  wire [3:0] esc_ireg_dispstat_v_counter_flag_bena ;
  wire [101:0] n39272;
  wire esc_ireg_dispstat_v_blank_irq_enable_dout ;
  wire esc_ireg_dispstat_v_blank_irq_enable_written ;
  wire [3:0] esc_ireg_dispstat_v_blank_irq_enable_bena ;
  wire [101:0] n39274;
  wire esc_ireg_dispstat_h_blank_irq_enable_dout ;
  wire esc_ireg_dispstat_h_blank_irq_enable_written ;
  wire [3:0] esc_ireg_dispstat_h_blank_irq_enable_bena ;
  wire [101:0] n39277;
  wire esc_ireg_dispstat_v_counter_irq_enable_dout ;
  wire esc_ireg_dispstat_v_counter_irq_enable_written ;
  wire [3:0] esc_ireg_dispstat_v_counter_irq_enable_bena ;
  wire [101:0] n39280;
  wire [7:0] esc_ireg_dispstat_v_count_setting_dout ;
  wire esc_ireg_dispstat_v_count_setting_written ;
  wire [3:0] esc_ireg_dispstat_v_count_setting_bena ;
  wire [101:0] n39283;
  wire [15:0] esc_ireg_vcount_dout ;
  wire esc_ireg_vcount_written ;
  wire [3:0] esc_ireg_vcount_bena ;
  wire [101:0] n39286;
  wire [23:0] n39288;
  wire [25:0] n39290;
  wire [26:0] n39291;
  wire [27:0] n39292;
  wire [28:0] n39293;
  wire [29:0] n39294;
  wire [30:0] n39295;
  wire [31:0] n39296;
  wire n39301;
  wire n39302;
  wire n39304;
  wire n39305;
  wire n39308;
  wire [1:0] n39310;
  wire [11:0] n39312;
  wire [7:0] n39313;
  wire n39314;
  wire n39315;
  wire n39316;
  wire [11:0] n39317;
  wire [11:0] n39318;
  wire n39319;
  wire n39321;
  wire n39322;
  wire [30:0] n39323;
  wire [31:0] n39324;
  wire [31:0] n39326;
  wire [31:0] n39328;
  wire [8:0] n39329;
  wire [8:0] n39330;
  wire n39333;
  wire n39335;
  wire n39337;
  wire n39338;
  wire n39339;
  wire n39341;
  wire [11:0] n39343;
  wire n39345;
  wire n39348;
  wire n39350;
  wire n39353;
  wire n39355;
  wire n39357;
  wire n39360;
  wire [8:0] n39362;
  wire n39364;
  wire [1:0] n39366;
  wire [11:0] n39367;
  wire n39369;
  wire n39371;
  wire [11:0] n39373;
  wire [7:0] n39375;
  wire [7:0] n39377;
  wire n39378;
  wire n39380;
  wire n39383;
  wire n39385;
  wire n39388;
  wire [7:0] n39390;
  wire n39392;
  wire n39394;
  wire n39397;
  wire n39399;
  wire n39402;
  wire n39405;
  wire n39408;
  wire [8:0] n39410;
  wire n39412;
  wire [1:0] n39415;
  wire n39417;
  wire n39419;
  wire n39421;
  wire n39423;
  wire n39425;
  wire n39427;
  wire n39428;
  wire n39429;
  wire n39431;
  wire n39432;
  wire [1:0] n39433;
  wire [7:0] n39434;
  wire [11:0] n39435;
  wire n39436;
  wire n39438;
  wire n39440;
  wire [11:0] n39442;
  wire n39444;
  wire n39447;
  wire n39449;
  wire n39452;
  wire n39454;
  wire n39457;
  wire n39459;
  wire n39461;
  wire n39463;
  wire n39466;
  wire n39468;
  wire [1:0] n39470;
  wire [11:0] n39471;
  wire n39473;
  wire n39475;
  wire [11:0] n39477;
  wire [7:0] n39479;
  wire [7:0] n39481;
  wire n39482;
  wire [7:0] n39484;
  wire n39486;
  wire n39488;
  wire n39489;
  wire n39490;
  wire n39492;
  wire n39495;
  wire n39497;
  wire n39500;
  wire [7:0] n39502;
  wire n39504;
  wire [7:0] n39506;
  wire n39508;
  wire n39510;
  wire [8:0] n39512;
  wire n39513;
  wire [1:0] n39516;
  wire [7:0] n39518;
  wire n39520;
  wire n39522;
  wire n39525;
  wire n39526;
  wire n39527;
  wire n39529;
  wire n39530;
  wire [1:0] n39531;
  wire [7:0] n39532;
  wire [11:0] n39533;
  wire n39534;
  wire n39536;
  wire [3:0] n39537;
  reg n39540;
  reg n39543;
  reg n39546;
  reg n39549;
  reg n39552;
  reg n39555;
  reg n39558;
  reg n39561;
  reg n39564;
  reg n39567;
  reg n39570;
  reg [8:0] n39572;
  reg n39574;
  reg n39576;
  reg n39578;
  reg [1:0] n39580;
  reg [7:0] n39582;
  reg [11:0] n39584;
  reg n39586;
  wire n39588;
  wire n39590;
  wire n39592;
  wire n39594;
  wire n39596;
  wire n39598;
  wire n39600;
  wire n39602;
  wire n39604;
  wire n39606;
  wire n39608;
  wire [8:0] n39609;
  wire n39610;
  wire n39611;
  wire n39612;
  wire [1:0] n39613;
  wire [7:0] n39614;
  wire [11:0] n39615;
  wire n39616;
  wire n39618;
  wire n39620;
  wire n39622;
  wire n39624;
  wire n39626;
  wire n39628;
  wire n39630;
  wire n39632;
  wire n39634;
  wire n39636;
  wire n39638;
  wire [8:0] n39639;
  wire n39640;
  wire n39641;
  wire n39642;
  wire [1:0] n39643;
  wire [7:0] n39644;
  wire [11:0] n39645;
  wire n39646;
  wire n39648;
  wire n39651;
  wire n39654;
  wire n39657;
  wire n39660;
  wire n39663;
  wire n39666;
  wire n39669;
  wire n39672;
  wire n39675;
  wire n39678;
  wire [8:0] n39680;
  wire n39681;
  wire n39682;
  wire n39683;
  wire [1:0] n39684;
  wire [7:0] n39685;
  wire [11:0] n39686;
  wire n39687;
  wire [7:0] n39709;
  wire [15:0] n39710;
  wire [24:0] n39711;
  wire [101:0] n39712;
  wire [101:0] n39713;
  wire [101:0] n39714;
  wire [101:0] n39715;
  wire [101:0] n39716;
  wire [101:0] n39717;
  wire [101:0] n39718;
  reg n39719;
  reg n39720;
  reg n39721;
  reg n39722;
  reg n39723;
  reg n39724;
  reg n39725;
  reg n39726;
  reg n39727;
  reg n39728;
  reg n39729;
  reg n39730;
  reg [8:0] n39731;
  reg n39732;
  reg n39733;
  reg n39734;
  reg [1:0] n39735;
  reg [7:0] n39736;
  reg [11:0] n39737;
  reg n39738;
  assign irp_hblank = n39719; //(module output)
  assign irp_vblank = n39720; //(module output)
  assign irp_lcdstat = n39721; //(module output)
  assign vram_blocked = n39722; //(module output)
  assign videodma_start = n39723; //(module output)
  assign videodma_stop = n39724; //(module output)
  assign line_trigger = n39725; //(module output)
  assign hblank_trigger = n39726; //(module output)
  assign vblank_trigger = n39727; //(module output)
  assign drawline = n39728; //(module output)
  assign refpoint_update = n39729; //(module output)
  assign newline_invsync = n39730; //(module output)
  assign linecounter_drawer = linecounter; //(module output)
  assign pixelpos = n39731; //(module output)
  assign dispstat_debug = n39296; //(module output)
  assign tx_savestate_bus = n39265; // (inout - port)
  assign esc_n39204_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n39718; // (inout - port)
  assign esc_n39215_o  = rx_gb_bus; // (inout - read)
  assign reg_dispstat_v_blank_flag = n39732;
  assign reg_dispstat_h_blank_flag = n39733;
  assign reg_dispstat_v_counter_flag = n39734;
  assign reg_dispstat_v_blank_irq_enable = esc_ireg_dispstat_v_blank_irq_enable_dout;
  assign reg_dispstat_h_blank_irq_enable = esc_ireg_dispstat_h_blank_irq_enable_dout;
  assign reg_dispstat_v_counter_irq_enable = esc_ireg_dispstat_v_counter_irq_enable_dout;
  assign reg_dispstat_v_count_setting = esc_ireg_dispstat_v_count_setting_dout;
  assign reg_vcount = n39710;
  assign gpustate = n39735; // (signal)
  assign linecounter = n39736;
  assign cycles = n39737;
  assign drawsoon = n39738;
  assign savestate_gpu_back = n39711; // (signal)
  eprocreg_gba_Barch_0_afe390e2a3e6e4c1e237a5bb80a3db9f6c92896f isavestate_gpu (
    .clk(clk100),
    .din(savestate_gpu_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n39265),
    .dout(savestate_gpu),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_4f6f18c8f8cf6d1604b0fd16c21104ef0febd722 ireg_dispstat_v_blank_flag (
    .clk(clk100),
    .din(reg_dispstat_v_blank_flag),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n39268),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_6e7bacaf863ec222a80fe4d0a83ddb3892f82f56 ireg_dispstat_h_blank_flag (
    .clk(clk100),
    .din(reg_dispstat_h_blank_flag),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n39270),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_94f80bb7577fd1dac76713d97bec29c7287f1b53 ireg_dispstat_v_counter_flag (
    .clk(clk100),
    .din(reg_dispstat_v_counter_flag),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n39272),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_4844be59d764c88ac0bb235dc73f71b02b452ddc ireg_dispstat_v_blank_irq_enable (
    .clk(clk100),
    .din(reg_dispstat_v_blank_irq_enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n39274),
    .dout(esc_ireg_dispstat_v_blank_irq_enable_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_15e2e25678bc90bfb5d5488fde07a5edf345161a ireg_dispstat_h_blank_irq_enable (
    .clk(clk100),
    .din(reg_dispstat_h_blank_irq_enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n39277),
    .dout(esc_ireg_dispstat_h_blank_irq_enable_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_e60e8133318aaea36df665f2048cc4de140f3edd ireg_dispstat_v_counter_irq_enable (
    .clk(clk100),
    .din(reg_dispstat_v_counter_irq_enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n39280),
    .dout(esc_ireg_dispstat_v_counter_irq_enable_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_221f7a31bfa7d7cb7fdd104f8875a18b1f24dd4d ireg_dispstat_v_count_setting (
    .clk(clk100),
    .din(reg_dispstat_v_count_setting),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n39283),
    .dout(esc_ireg_dispstat_v_count_setting_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_5355651b871c5ab3a82ee05eeb4dabae2ebb55d6 ireg_vcount (
    .clk(clk100),
    .din(reg_vcount),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n39286),
    .dout(),
    .written(),
    .bena());
  assign n39288 = {reg_vcount, reg_dispstat_v_count_setting};
  assign n39290 = {n39288, 2'b00};
  assign n39291 = {n39290, reg_dispstat_v_counter_irq_enable};
  assign n39292 = {n39291, reg_dispstat_h_blank_irq_enable};
  assign n39293 = {n39292, reg_dispstat_v_blank_irq_enable};
  assign n39294 = {n39293, reg_dispstat_v_counter_flag};
  assign n39295 = {n39294, reg_dispstat_h_blank_flag};
  assign n39296 = {n39295, reg_dispstat_v_blank_flag};
  assign n39301 = gpustate == 2'b00;
  assign n39302 = vram_block_mode & n39301;
  assign n39304 = $unsigned(cycles) < $unsigned(12'b001111010100);
  assign n39305 = n39304 & n39302;
  assign n39308 = n39305 ? 1'b1 : 1'b0;
  assign n39310 = savestate_gpu[21:20]; // extract
  assign n39312 = savestate_gpu[11:0]; // extract
  assign n39313 = savestate_gpu[19:12]; // extract
  assign n39314 = savestate_gpu[22]; // extract
  assign n39315 = savestate_gpu[23]; // extract
  assign n39316 = savestate_gpu[24]; // extract
  assign n39317 = {4'b0, new_cycles};  // uext
  assign n39318 = cycles + n39317;
  assign n39319 = ~lockspeed;
  assign n39321 = $unsigned(cycles) >= $unsigned(12'b000010100000);
  assign n39322 = n39319 | n39321;
  assign n39323 = {19'b0, cycles};  // uext
  assign n39324 = {1'b0, n39323};  // uext
  assign n39326 = $signed(n39324) / $signed(32'b00000000000000000000000000000010); // sdiv
  assign n39328 = n39326 - 32'b00000000000000000000000001010000;
  assign n39329 = n39328[8:0];  // trunc
  assign n39330 = n39338 ? n39329 : n39731;
  assign n39333 = drawsoon ? 1'b1 : 1'b0;
  assign n39335 = n39339 ? 1'b0 : drawsoon;
  assign n39337 = n39322 ? n39333 : 1'b0;
  assign n39338 = lockspeed & n39322;
  assign n39339 = drawsoon & n39322;
  assign n39341 = $unsigned(cycles) >= $unsigned(12'b001111110000);
  assign n39343 = cycles - 12'b001111110000;
  assign n39345 = $unsigned(linecounter) >= $unsigned(8'b00000010);
  assign n39348 = n39345 ? 1'b1 : 1'b0;
  assign n39350 = reg_dispstat_h_blank_irq_enable == 1'b1;
  assign n39353 = n39350 ? 1'b1 : 1'b0;
  assign n39355 = n39341 ? n39353 : 1'b0;
  assign n39357 = n39341 ? n39348 : 1'b0;
  assign n39360 = n39341 ? 1'b1 : 1'b0;
  assign n39362 = n39341 ? 9'b011110000 : n39330;
  assign n39364 = n39341 ? 1'b1 : reg_dispstat_h_blank_flag;
  assign n39366 = n39341 ? 2'b01 : gpustate;
  assign n39367 = n39341 ? n39343 : cycles;
  assign n39369 = gpustate == 2'b00;
  assign n39371 = $unsigned(cycles) >= $unsigned(12'b000011100000);
  assign n39373 = cycles - 12'b000011100000;
  assign n39375 = linecounter + 8'b00000001;
  assign n39377 = linecounter + 8'b00000001;
  assign n39378 = n39377 == reg_dispstat_v_count_setting;
  assign n39380 = reg_dispstat_v_counter_irq_enable == 1'b1;
  assign n39383 = n39380 ? 1'b1 : 1'b0;
  assign n39385 = n39378 ? n39383 : 1'b0;
  assign n39388 = n39378 ? 1'b1 : 1'b0;
  assign n39390 = linecounter + 8'b00000001;
  assign n39392 = $unsigned(n39390) < $unsigned(8'b10100000);
  assign n39394 = reg_dispstat_v_blank_irq_enable == 1'b1;
  assign n39397 = n39394 ? 1'b1 : 1'b0;
  assign n39399 = n39392 ? 1'b0 : n39397;
  assign n39402 = n39392 ? 1'b1 : 1'b0;
  assign n39405 = n39392 ? 1'b0 : 1'b1;
  assign n39408 = n39392 ? 1'b0 : 1'b1;
  assign n39410 = n39428 ? 9'b000000000 : n39731;
  assign n39412 = n39392 ? reg_dispstat_v_blank_flag : 1'b1;
  assign n39415 = n39392 ? 2'b00 : 2'b10;
  assign n39417 = n39436 ? 1'b1 : drawsoon;
  assign n39419 = n39371 ? n39399 : 1'b0;
  assign n39421 = n39371 ? n39385 : 1'b0;
  assign n39423 = n39371 ? n39402 : 1'b0;
  assign n39425 = n39371 ? n39405 : 1'b0;
  assign n39427 = n39371 ? n39408 : 1'b0;
  assign n39428 = n39392 & n39371;
  assign n39429 = n39371 ? n39412 : reg_dispstat_v_blank_flag;
  assign n39431 = n39371 ? 1'b0 : reg_dispstat_h_blank_flag;
  assign n39432 = n39371 ? n39388 : reg_dispstat_v_counter_flag;
  assign n39433 = n39371 ? n39415 : gpustate;
  assign n39434 = n39371 ? n39375 : linecounter;
  assign n39435 = n39371 ? n39373 : cycles;
  assign n39436 = n39392 & n39371;
  assign n39438 = gpustate == 2'b01;
  assign n39440 = $unsigned(cycles) >= $unsigned(12'b001111110000);
  assign n39442 = cycles - 12'b001111110000;
  assign n39444 = reg_dispstat_h_blank_irq_enable == 1'b1;
  assign n39447 = n39444 ? 1'b1 : 1'b0;
  assign n39449 = $unsigned(linecounter) < $unsigned(8'b10100010);
  assign n39452 = n39449 ? 1'b1 : 1'b0;
  assign n39454 = linecounter == 8'b10100010;
  assign n39457 = n39454 ? 1'b1 : 1'b0;
  assign n39459 = n39440 ? n39447 : 1'b0;
  assign n39461 = n39440 ? n39452 : 1'b0;
  assign n39463 = n39440 ? n39457 : 1'b0;
  assign n39466 = n39440 ? 1'b1 : 1'b0;
  assign n39468 = n39440 ? 1'b1 : reg_dispstat_h_blank_flag;
  assign n39470 = n39440 ? 2'b11 : gpustate;
  assign n39471 = n39440 ? n39442 : cycles;
  assign n39473 = gpustate == 2'b10;
  assign n39475 = $unsigned(cycles) >= $unsigned(12'b000011100000);
  assign n39477 = cycles - 12'b000011100000;
  assign n39479 = linecounter + 8'b00000001;
  assign n39481 = linecounter + 8'b00000001;
  assign n39482 = n39481 == reg_dispstat_v_count_setting;
  assign n39484 = linecounter + 8'b00000001;
  assign n39486 = n39484 == 8'b11100100;
  assign n39488 = reg_dispstat_v_count_setting == 8'b00000000;
  assign n39489 = n39488 & n39486;
  assign n39490 = n39482 | n39489;
  assign n39492 = reg_dispstat_v_counter_irq_enable == 1'b1;
  assign n39495 = n39492 ? 1'b1 : 1'b0;
  assign n39497 = n39490 ? n39495 : 1'b0;
  assign n39500 = n39490 ? 1'b1 : 1'b0;
  assign n39502 = linecounter + 8'b00000001;
  assign n39504 = n39502 == 8'b11100100;
  assign n39506 = linecounter + 8'b00000001;
  assign n39508 = n39506 == 8'b11100011;
  assign n39510 = n39508 ? 1'b0 : reg_dispstat_v_blank_flag;
  assign n39512 = n39526 ? 9'b000000000 : n39731;
  assign n39513 = n39504 ? reg_dispstat_v_blank_flag : n39510;
  assign n39516 = n39504 ? 2'b00 : 2'b10;
  assign n39518 = n39504 ? 8'b00000000 : n39479;
  assign n39520 = n39534 ? 1'b1 : drawsoon;
  assign n39522 = n39475 ? n39497 : 1'b0;
  assign n39525 = n39475 ? 1'b1 : 1'b0;
  assign n39526 = n39504 & n39475;
  assign n39527 = n39475 ? n39513 : reg_dispstat_v_blank_flag;
  assign n39529 = n39475 ? 1'b0 : reg_dispstat_h_blank_flag;
  assign n39530 = n39475 ? n39500 : reg_dispstat_v_counter_flag;
  assign n39531 = n39475 ? n39516 : gpustate;
  assign n39532 = n39475 ? n39518 : linecounter;
  assign n39533 = n39475 ? n39477 : cycles;
  assign n39534 = n39504 & n39475;
  assign n39536 = gpustate == 2'b11;
  assign n39537 = {n39536, n39473, n39438, n39369};
  always @*
    case (n39537)
      4'b1000: n39540 = 1'b0;
      4'b0100: n39540 = n39459;
      4'b0010: n39540 = 1'b0;
      4'b0001: n39540 = n39355;
      default: n39540 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39543 = 1'b0;
      4'b0100: n39543 = 1'b0;
      4'b0010: n39543 = n39419;
      4'b0001: n39543 = 1'b0;
      default: n39543 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39546 = n39522;
      4'b0100: n39546 = 1'b0;
      4'b0010: n39546 = n39421;
      4'b0001: n39546 = 1'b0;
      default: n39546 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39549 = 1'b0;
      4'b0100: n39549 = n39461;
      4'b0010: n39549 = 1'b0;
      4'b0001: n39549 = n39357;
      default: n39549 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39552 = 1'b0;
      4'b0100: n39552 = n39463;
      4'b0010: n39552 = 1'b0;
      4'b0001: n39552 = 1'b0;
      default: n39552 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39555 = n39525;
      4'b0100: n39555 = 1'b0;
      4'b0010: n39555 = n39423;
      4'b0001: n39555 = 1'b0;
      default: n39555 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39558 = 1'b0;
      4'b0100: n39558 = 1'b0;
      4'b0010: n39558 = 1'b0;
      4'b0001: n39558 = n39360;
      default: n39558 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39561 = 1'b0;
      4'b0100: n39561 = 1'b0;
      4'b0010: n39561 = n39425;
      4'b0001: n39561 = 1'b0;
      default: n39561 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39564 = 1'b0;
      4'b0100: n39564 = 1'b0;
      4'b0010: n39564 = 1'b0;
      4'b0001: n39564 = n39337;
      default: n39564 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39567 = 1'b0;
      4'b0100: n39567 = 1'b0;
      4'b0010: n39567 = n39427;
      4'b0001: n39567 = 1'b0;
      default: n39567 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39570 = 1'b0;
      4'b0100: n39570 = n39466;
      4'b0010: n39570 = 1'b0;
      4'b0001: n39570 = 1'b0;
      default: n39570 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39572 = n39512;
      4'b0100: n39572 = n39731;
      4'b0010: n39572 = n39410;
      4'b0001: n39572 = n39362;
      default: n39572 = 9'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39574 = n39527;
      4'b0100: n39574 = reg_dispstat_v_blank_flag;
      4'b0010: n39574 = n39429;
      4'b0001: n39574 = reg_dispstat_v_blank_flag;
      default: n39574 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39576 = n39529;
      4'b0100: n39576 = n39468;
      4'b0010: n39576 = n39431;
      4'b0001: n39576 = n39364;
      default: n39576 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39578 = n39530;
      4'b0100: n39578 = reg_dispstat_v_counter_flag;
      4'b0010: n39578 = n39432;
      4'b0001: n39578 = reg_dispstat_v_counter_flag;
      default: n39578 = 1'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39580 = n39531;
      4'b0100: n39580 = n39470;
      4'b0010: n39580 = n39433;
      4'b0001: n39580 = n39366;
      default: n39580 = 2'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39582 = n39532;
      4'b0100: n39582 = linecounter;
      4'b0010: n39582 = n39434;
      4'b0001: n39582 = linecounter;
      default: n39582 = 8'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39584 = n39533;
      4'b0100: n39584 = n39471;
      4'b0010: n39584 = n39435;
      4'b0001: n39584 = n39367;
      default: n39584 = 12'bX;
    endcase
  always @*
    case (n39537)
      4'b1000: n39586 = n39520;
      4'b0100: n39586 = drawsoon;
      4'b0010: n39586 = n39417;
      4'b0001: n39586 = n39335;
      default: n39586 = 1'bX;
    endcase
  assign n39588 = new_cycles_valid ? 1'b0 : n39540;
  assign n39590 = new_cycles_valid ? 1'b0 : n39543;
  assign n39592 = new_cycles_valid ? 1'b0 : n39546;
  assign n39594 = new_cycles_valid ? 1'b0 : n39549;
  assign n39596 = new_cycles_valid ? 1'b0 : n39552;
  assign n39598 = new_cycles_valid ? 1'b0 : n39555;
  assign n39600 = new_cycles_valid ? 1'b0 : n39558;
  assign n39602 = new_cycles_valid ? 1'b0 : n39561;
  assign n39604 = new_cycles_valid ? 1'b0 : n39564;
  assign n39606 = new_cycles_valid ? 1'b0 : n39567;
  assign n39608 = new_cycles_valid ? 1'b0 : n39570;
  assign n39609 = new_cycles_valid ? n39731 : n39572;
  assign n39610 = new_cycles_valid ? reg_dispstat_v_blank_flag : n39574;
  assign n39611 = new_cycles_valid ? reg_dispstat_h_blank_flag : n39576;
  assign n39612 = new_cycles_valid ? reg_dispstat_v_counter_flag : n39578;
  assign n39613 = new_cycles_valid ? gpustate : n39580;
  assign n39614 = new_cycles_valid ? linecounter : n39582;
  assign n39615 = new_cycles_valid ? n39318 : n39584;
  assign n39616 = new_cycles_valid ? drawsoon : n39586;
  assign n39618 = gb_on ? n39588 : 1'b0;
  assign n39620 = gb_on ? n39590 : 1'b0;
  assign n39622 = gb_on ? n39592 : 1'b0;
  assign n39624 = gb_on ? n39594 : 1'b0;
  assign n39626 = gb_on ? n39596 : 1'b0;
  assign n39628 = gb_on ? n39598 : 1'b0;
  assign n39630 = gb_on ? n39600 : 1'b0;
  assign n39632 = gb_on ? n39602 : 1'b0;
  assign n39634 = gb_on ? n39604 : 1'b0;
  assign n39636 = gb_on ? n39606 : 1'b0;
  assign n39638 = gb_on ? n39608 : 1'b0;
  assign n39639 = gb_on ? n39609 : n39731;
  assign n39640 = gb_on ? n39610 : reg_dispstat_v_blank_flag;
  assign n39641 = gb_on ? n39611 : reg_dispstat_h_blank_flag;
  assign n39642 = gb_on ? n39612 : reg_dispstat_v_counter_flag;
  assign n39643 = gb_on ? n39613 : gpustate;
  assign n39644 = gb_on ? n39614 : linecounter;
  assign n39645 = gb_on ? n39615 : cycles;
  assign n39646 = gb_on ? n39616 : drawsoon;
  assign n39648 = reset ? 1'b0 : n39618;
  assign n39651 = reset ? 1'b0 : n39620;
  assign n39654 = reset ? 1'b0 : n39622;
  assign n39657 = reset ? 1'b0 : n39624;
  assign n39660 = reset ? 1'b0 : n39626;
  assign n39663 = reset ? 1'b0 : n39628;
  assign n39666 = reset ? 1'b0 : n39630;
  assign n39669 = reset ? 1'b0 : n39632;
  assign n39672 = reset ? 1'b0 : n39634;
  assign n39675 = reset ? 1'b0 : n39636;
  assign n39678 = reset ? 1'b0 : n39638;
  assign n39680 = reset ? n39731 : n39639;
  assign n39681 = reset ? n39316 : n39640;
  assign n39682 = reset ? n39315 : n39641;
  assign n39683 = reset ? n39314 : n39642;
  assign n39684 = reset ? n39310 : n39643;
  assign n39685 = reset ? n39313 : n39644;
  assign n39686 = reset ? n39312 : n39645;
  assign n39687 = reset ? drawsoon : n39646;
  assign n39709 = n39259[15:8]; // extract
  assign n39710 = {n39709, linecounter};
  assign n39711 = {reg_dispstat_v_blank_flag, reg_dispstat_h_blank_flag, reg_dispstat_v_counter_flag, gpustate, linecounter, cycles};
  assign n39712 = n39268 | n39270;
  assign n39713 = n39712 | n39272;
  assign n39714 = n39713 | n39274;
  assign n39715 = n39714 | n39277;
  assign n39716 = n39715 | n39280;
  assign n39717 = n39716 | n39283;
  assign n39718 = n39717 | n39286;
  always @(posedge clk100)
    n39719 <= n39648;
  initial
    n39719 = 1'b0;
  always @(posedge clk100)
    n39720 <= n39651;
  initial
    n39720 = 1'b0;
  always @(posedge clk100)
    n39721 <= n39654;
  initial
    n39721 = 1'b0;
  always @(posedge clk100)
    n39722 <= n39308;
  initial
    n39722 = 1'b0;
  always @(posedge clk100)
    n39723 <= n39657;
  initial
    n39723 = 1'b0;
  always @(posedge clk100)
    n39724 <= n39660;
  initial
    n39724 = 1'b0;
  always @(posedge clk100)
    n39725 <= n39663;
  initial
    n39725 = 1'b0;
  always @(posedge clk100)
    n39726 <= n39666;
  initial
    n39726 = 1'b0;
  always @(posedge clk100)
    n39727 <= n39669;
  initial
    n39727 = 1'b0;
  always @(posedge clk100)
    n39728 <= n39672;
  initial
    n39728 = 1'b0;
  always @(posedge clk100)
    n39729 <= n39675;
  initial
    n39729 = 1'b0;
  always @(posedge clk100)
    n39730 <= n39678;
  initial
    n39730 = 1'b0;
  always @(posedge clk100)
    n39731 <= n39680;
  always @(posedge clk100)
    n39732 <= n39681;
  initial
    n39732 = 1'b0;
  always @(posedge clk100)
    n39733 <= n39682;
  initial
    n39733 = 1'b0;
  always @(posedge clk100)
    n39734 <= n39683;
  initial
    n39734 = 1'b0;
  always @(posedge clk100)
    n39735 <= n39684;
  always @(posedge clk100)
    n39736 <= n39685;
  initial
    n39736 = 8'b00000000;
  always @(posedge clk100)
    n39737 <= n39686;
  initial
    n39737 = 12'b000000000000;
  always @(posedge clk100)
    n39738 <= n39687;
  initial
    n39738 = 1'b0;
  initial n39731 = 0;
  initial n39735 = 0;
endmodule
