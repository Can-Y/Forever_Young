`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_sound_ch4_Barch
  (input  clk100,
   input  reset,
   input  gb_on,
   input  ch_on_ss,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  new_cycles_valid,
   output [15:0] sound_out,
   output sound_on);
  wire [101:0] esc_n38263_o ;
  wire [31:0] n38264;
  wire [31:0] n38265;
  wire [27:0] n38266;
  wire n38267;
  wire n38268;
  wire n38269;
  wire [1:0] n38270;
  wire [3:0] n38271;
  wire n38272;
  wire [5:0] reg_sound_length;
  wire [2:0] reg_envelope_step_time;
  wire reg_envelope_direction;
  wire [3:0] reg_initial_volume_of_envelope;
  wire [2:0] reg_dividing_ratio_of_freq;
  wire reg_counter_step_width;
  wire [3:0] reg_shift_clock_frequency;
  wire reg_length_flag;
  wire reg_initial;
  wire sound_length_written;
  wire initial_volume_of_envelope_written;
  wire dividing_ratio_of_freq_written;
  wire initial_written;
  wire [6:0] length_left;
  wire [5:0] envelope_cnt;
  wire [5:0] envelope_add;
  wire [3:0] volume;
  wire wave_on;
  wire [23:0] freq_divider;
  wire length_on;
  wire ch_on;
  wire lfsr7bit;
  wire [14:0] lfsr;
  wire [23:0] soundcycles_freq;
  wire [17:0] soundcycles_envelope;
  wire [16:0] soundcycles_length;
  wire [5:0] esc_ireg_sound_length_dout ;
  wire [3:0] esc_ireg_sound_length_bena ;
  wire [101:0] n38299;
  localparam [5:0] n38301 = 6'b000000;
  wire [2:0] esc_ireg_envelope_step_time_dout ;
  wire esc_ireg_envelope_step_time_written ;
  wire [3:0] esc_ireg_envelope_step_time_bena ;
  wire [101:0] n38304;
  wire esc_ireg_envelope_direction_dout ;
  wire esc_ireg_envelope_direction_written ;
  wire [3:0] esc_ireg_envelope_direction_bena ;
  wire [101:0] n38307;
  wire [3:0] esc_ireg_initial_volume_of_envelope_dout ;
  wire [3:0] esc_ireg_initial_volume_of_envelope_bena ;
  wire [101:0] n38310;
  wire [2:0] esc_ireg_dividing_ratio_of_freq_dout ;
  wire [3:0] esc_ireg_dividing_ratio_of_freq_bena ;
  wire [101:0] n38314;
  wire esc_ireg_counter_step_width_dout ;
  wire esc_ireg_counter_step_width_written ;
  wire [3:0] esc_ireg_counter_step_width_bena ;
  wire [101:0] n38318;
  wire [3:0] esc_ireg_shift_clock_frequency_dout ;
  wire esc_ireg_shift_clock_frequency_written ;
  wire [3:0] esc_ireg_shift_clock_frequency_bena ;
  wire [101:0] n38321;
  wire esc_ireg_length_flag_dout ;
  wire esc_ireg_length_flag_written ;
  wire [3:0] esc_ireg_length_flag_bena ;
  wire [101:0] n38324;
  wire esc_ireg_initial_dout ;
  wire [3:0] esc_ireg_initial_bena ;
  wire [101:0] n38327;
  localparam n38329 = 1'b0;
  wire [15:0] esc_isound4cnt_lhighzero_dout ;
  wire esc_isound4cnt_lhighzero_written ;
  wire [3:0] esc_isound4cnt_lhighzero_bena ;
  wire [101:0] n38332;
  localparam [15:0] n38334 = 16'b0000000000000000;
  wire [15:0] esc_isound4cnt_hhighzero_dout ;
  wire esc_isound4cnt_hhighzero_written ;
  wire [3:0] esc_isound4cnt_hhighzero_bena ;
  wire [101:0] n38335;
  localparam [15:0] n38337 = 16'b0000000000000000;
  wire n38342;
  wire [6:0] n38344;
  wire [6:0] n38345;
  wire [6:0] n38346;
  wire [5:0] n38349;
  wire [5:0] n38351;
  wire [3:0] n38352;
  wire [30:0] n38353;
  wire n38355;
  wire n38357;
  wire n38359;
  wire n38361;
  wire n38363;
  wire n38365;
  wire n38367;
  wire n38369;
  wire [7:0] n38370;
  reg [23:0] n38380;
  wire [30:0] n38382;
  wire [31:0] n38383;
  wire [23:0] n38384;
  wire [23:0] n38385;
  wire n38386;
  wire n38389;
  wire n38390;
  wire n38392;
  wire [7:0] n38395;
  localparam [14:0] n38396 = 15'b111111111111111;
  wire [6:0] n38397;
  wire [5:0] n38399;
  wire [5:0] n38401;
  wire n38403;
  wire n38404;
  wire [14:0] n38405;
  wire [14:0] n38406;
  wire n38407;
  wire n38408;
  wire n38409;
  wire n38410;
  wire n38411;
  wire n38412;
  wire [23:0] n38414;
  wire [17:0] n38416;
  wire [16:0] n38418;
  wire [23:0] n38419;
  wire [17:0] n38420;
  wire [16:0] n38421;
  wire n38422;
  wire n38423;
  wire n38424;
  wire n38425;
  wire n38426;
  wire [23:0] n38427;
  wire n38428;
  wire n38429;
  wire n38430;
  wire [8:0] n38432;
  wire [5:0] n38433;
  wire [14:0] n38434;
  wire n38435;
  wire n38436;
  wire n38437;
  wire [13:0] n38438;
  wire [14:0] n38439;
  wire [14:0] n38440;
  wire [14:0] n38441;
  wire [23:0] n38442;
  wire n38443;
  wire n38445;
  wire n38446;
  wire [17:0] n38448;
  wire n38450;
  wire [5:0] n38452;
  wire [5:0] n38453;
  wire n38454;
  wire [17:0] n38455;
  wire n38457;
  wire [5:0] n38458;
  wire n38459;
  wire n38461;
  wire [5:0] n38463;
  wire [5:0] n38464;
  wire [5:0] n38466;
  wire n38467;
  wire n38469;
  wire [5:0] n38470;
  wire n38471;
  wire [30:0] n38472;
  wire [31:0] n38473;
  wire [30:0] n38474;
  wire [31:0] n38475;
  wire [31:0] n38476;
  wire [3:0] n38477;
  wire [3:0] n38479;
  wire [5:0] n38480;
  wire [5:0] n38481;
  wire n38483;
  wire [30:0] n38484;
  wire [31:0] n38485;
  wire [30:0] n38486;
  wire [31:0] n38487;
  wire [31:0] n38488;
  wire [3:0] n38489;
  wire [3:0] n38491;
  wire [3:0] n38492;
  wire n38493;
  wire n38494;
  wire [3:0] n38495;
  wire n38496;
  wire n38498;
  wire n38499;
  wire [16:0] n38501;
  wire n38503;
  wire n38504;
  wire [6:0] n38506;
  wire n38508;
  wire n38510;
  wire [6:0] n38511;
  wire n38512;
  wire n38513;
  wire n38514;
  wire [16:0] n38515;
  wire [31:0] n38516;
  wire [31:0] n38518;
  wire [15:0] n38519;
  wire [31:0] n38520;
  wire [31:0] n38522;
  wire [31:0] n38523;
  wire [15:0] n38524;
  wire [15:0] n38525;
  wire [15:0] n38527;
  wire n38528;
  wire [5:0] n38529;
  wire n38530;
  wire n38531;
  wire n38532;
  wire n38533;
  wire n38534;
  wire [23:0] n38535;
  wire [17:0] n38536;
  wire [16:0] n38537;
  wire [15:0] n38539;
  wire n38540;
  wire [6:0] n38541;
  wire [5:0] n38542;
  wire [5:0] n38543;
  wire [3:0] n38544;
  wire n38545;
  wire [23:0] n38546;
  wire n38547;
  wire n38548;
  wire n38549;
  wire [14:0] n38550;
  wire [23:0] n38551;
  wire [17:0] n38552;
  wire [16:0] n38553;
  wire [15:0] n38556;
  wire n38558;
  wire [6:0] n38560;
  wire [5:0] n38562;
  wire [5:0] n38564;
  wire [3:0] n38566;
  wire n38568;
  wire [23:0] n38570;
  wire n38572;
  wire n38574;
  wire n38576;
  wire [14:0] n38578;
  wire [23:0] n38580;
  wire [17:0] n38582;
  wire [16:0] n38584;
  wire [101:0] n38603;
  wire [101:0] n38604;
  wire [101:0] n38605;
  wire [101:0] n38606;
  wire [101:0] n38607;
  wire [101:0] n38608;
  wire [101:0] n38609;
  wire [101:0] n38610;
  wire [101:0] n38611;
  wire [101:0] n38612;
  reg [15:0] n38613;
  reg n38614;
  reg [6:0] n38615;
  reg [5:0] n38616;
  reg [5:0] n38617;
  reg [3:0] n38618;
  reg n38619;
  reg [23:0] n38620;
  reg n38621;
  reg n38622;
  reg n38623;
  reg [14:0] n38624;
  reg [23:0] n38625;
  reg [17:0] n38626;
  reg [16:0] n38627;
  assign sound_out = n38613; //(module output)
  assign sound_on = n38614; //(module output)
  assign tx_gb_bus = n38612; // (inout - port)
  assign esc_n38263_o  = rx_gb_bus; // (inout - read)
  assign reg_sound_length = esc_ireg_sound_length_dout;
  assign reg_envelope_step_time = esc_ireg_envelope_step_time_dout;
  assign reg_envelope_direction = esc_ireg_envelope_direction_dout;
  assign reg_initial_volume_of_envelope = esc_ireg_initial_volume_of_envelope_dout;
  assign reg_dividing_ratio_of_freq = esc_ireg_dividing_ratio_of_freq_dout;
  assign reg_counter_step_width = esc_ireg_counter_step_width_dout;
  assign reg_shift_clock_frequency = esc_ireg_shift_clock_frequency_dout;
  assign reg_length_flag = esc_ireg_length_flag_dout;
  assign reg_initial = esc_ireg_initial_dout;
  assign length_left = n38615;
  assign envelope_cnt = n38616;
  assign envelope_add = n38617;
  assign volume = n38618;
  assign wave_on = n38619;
  assign freq_divider = n38620;
  assign length_on = n38621;
  assign ch_on = n38622;
  assign lfsr7bit = n38623;
  assign lfsr = n38624;
  assign soundcycles_freq = n38625;
  assign soundcycles_envelope = n38626;
  assign soundcycles_length = n38627;
  eprocreg_gba_Barch_0_e2dcb22f60086f9177d4c2621b14d52bdadb2bd1 ireg_sound_length (
    .clk(clk100),
    .din(6'b000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38299),
    .dout(esc_ireg_sound_length_dout ),
    .written(sound_length_written),
    .bena());
  eprocreg_gba_Barch_0_eb6af479be4c73f61098f2ce138b856c602e6549 ireg_envelope_step_time (
    .clk(clk100),
    .din(reg_envelope_step_time),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38304),
    .dout(esc_ireg_envelope_step_time_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_230cca86328e6fa20891e8c98117a048b8919449 ireg_envelope_direction (
    .clk(clk100),
    .din(reg_envelope_direction),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38307),
    .dout(esc_ireg_envelope_direction_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_34557a432c6973ee43c15f1d5cc49a7334a903ad ireg_initial_volume_of_envelope (
    .clk(clk100),
    .din(reg_initial_volume_of_envelope),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38310),
    .dout(esc_ireg_initial_volume_of_envelope_dout ),
    .written(initial_volume_of_envelope_written),
    .bena());
  eprocreg_gba_Barch_0_ad748c8cbe48e0f44b367d7ee11dc061d73f3d03 ireg_dividing_ratio_of_freq (
    .clk(clk100),
    .din(reg_dividing_ratio_of_freq),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38314),
    .dout(esc_ireg_dividing_ratio_of_freq_dout ),
    .written(dividing_ratio_of_freq_written),
    .bena());
  eprocreg_gba_Barch_0_7be32559194fe67a2b5d79641da4569607ddd11a ireg_counter_step_width (
    .clk(clk100),
    .din(reg_counter_step_width),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38318),
    .dout(esc_ireg_counter_step_width_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_11d3839a6bc1cd94ed4446912d2254b4152c7bfb ireg_shift_clock_frequency (
    .clk(clk100),
    .din(reg_shift_clock_frequency),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38321),
    .dout(esc_ireg_shift_clock_frequency_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_5446a791a2e60cadf3ea7e0bf050172e2ad376a2 ireg_length_flag (
    .clk(clk100),
    .din(reg_length_flag),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38324),
    .dout(esc_ireg_length_flag_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_41afd4afed8b96a95f3b9a1bd7b557d1f015e12a ireg_initial (
    .clk(clk100),
    .din(1'b0),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38327),
    .dout(esc_ireg_initial_dout ),
    .written(initial_written),
    .bena());
  eprocreg_gba_Barch_0_610a6bfb8ba9ac860df3ca69fc17aaa402ddb618 isound4cnt_lhighzero (
    .clk(clk100),
    .din(16'b0000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38332),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_30d8ba5033810dbb85d41a87cf5e6161b00b242c isound4cnt_hhighzero (
    .clk(clk100),
    .din(16'b0000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38335),
    .dout(),
    .written(),
    .bena());
  assign n38342 = ~gb_on;
  assign n38344 = {1'b0, reg_sound_length};  // uext
  assign n38345 = 7'b1000000 - n38344;
  assign n38346 = sound_length_written ? n38345 : length_left;
  assign n38349 = initial_volume_of_envelope_written ? 6'b000000 : envelope_cnt;
  assign n38351 = initial_volume_of_envelope_written ? 6'b000000 : envelope_add;
  assign n38352 = initial_volume_of_envelope_written ? reg_initial_volume_of_envelope : volume;
  assign n38353 = {28'b0, reg_dividing_ratio_of_freq};  // uext
  assign n38355 = n38353 == 31'b0000000000000000000000000000000;
  assign n38357 = n38353 == 31'b0000000000000000000000000000001;
  assign n38359 = n38353 == 31'b0000000000000000000000000000010;
  assign n38361 = n38353 == 31'b0000000000000000000000000000011;
  assign n38363 = n38353 == 31'b0000000000000000000000000000100;
  assign n38365 = n38353 == 31'b0000000000000000000000000000101;
  assign n38367 = n38353 == 31'b0000000000000000000000000000110;
  assign n38369 = n38353 == 31'b0000000000000000000000000000111;
  assign n38370 = {n38369, n38367, n38365, n38363, n38361, n38359, n38357, n38355};
  always @*
    case (n38370)
      8'b10000000: n38380 = 24'b000000000000000001110000;
      8'b01000000: n38380 = 24'b000000000000000001100000;
      8'b00100000: n38380 = 24'b000000000000000001010000;
      8'b00010000: n38380 = 24'b000000000000000001000000;
      8'b00001000: n38380 = 24'b000000000000000000110000;
      8'b00000100: n38380 = 24'b000000000000000000100000;
      8'b00000010: n38380 = 24'b000000000000000000010000;
      8'b00000001: n38380 = 24'b000000000000000000001000;
      default: n38380 = 24'b000000000000000000001000;
    endcase
  assign n38382 = {27'b0, reg_shift_clock_frequency};  // uext
  assign n38383 = {1'b0, n38382};  // uext
  assign n38384 = n38380 << n38383;
  assign n38385 = dividing_ratio_of_freq_written ? n38384 : freq_divider;
  assign n38386 = dividing_ratio_of_freq_written ? reg_counter_step_width : lfsr7bit;
  assign n38389 = reg_initial == 1'b1;
  assign n38390 = ~loading_savestate;
  assign n38392 = reg_counter_step_width == 1'b1;
  assign n38395 = n38392 ? 8'b00000000 : 8'b11111111;
  assign n38397 = n38396[6:0]; // extract
  assign n38399 = n38407 ? 6'b000000 : n38349;
  assign n38401 = n38408 ? 6'b000000 : n38351;
  assign n38403 = n38409 ? 1'b1 : wave_on;
  assign n38404 = n38411 ? n38390 : ch_on;
  assign n38405 = {n38395, n38397};
  assign n38406 = n38412 ? n38405 : lfsr;
  assign n38407 = n38389 & initial_written;
  assign n38408 = n38389 & initial_written;
  assign n38409 = n38389 & initial_written;
  assign n38410 = initial_written ? reg_length_flag : length_on;
  assign n38411 = n38389 & initial_written;
  assign n38412 = n38389 & initial_written;
  assign n38414 = soundcycles_freq + 24'b000000000000000000000001;
  assign n38416 = soundcycles_envelope + 18'b000000000000000001;
  assign n38418 = soundcycles_length + 17'b00000000000000001;
  assign n38419 = new_cycles_valid ? n38414 : soundcycles_freq;
  assign n38420 = new_cycles_valid ? n38416 : soundcycles_envelope;
  assign n38421 = new_cycles_valid ? n38418 : soundcycles_length;
  assign n38422 = lfsr[0]; // extract
  assign n38423 = ~n38422;
  assign n38424 = ~new_cycles_valid;
  assign n38425 = $unsigned(soundcycles_freq) >= $unsigned(freq_divider);
  assign n38426 = n38425 & n38424;
  assign n38427 = soundcycles_freq - freq_divider;
  assign n38428 = lfsr[1]; // extract
  assign n38429 = lfsr[0]; // extract
  assign n38430 = n38428 ^ n38429;
  assign n38432 = {8'b00000000, n38430};
  assign n38433 = lfsr[6:1]; // extract
  assign n38434 = {n38432, n38433};
  assign n38435 = lfsr[1]; // extract
  assign n38436 = lfsr[0]; // extract
  assign n38437 = n38435 ^ n38436;
  assign n38438 = lfsr[14:1]; // extract
  assign n38439 = {n38437, n38438};
  assign n38440 = lfsr7bit ? n38434 : n38439;
  assign n38441 = n38534 ? n38440 : n38406;
  assign n38442 = n38426 ? n38427 : n38419;
  assign n38443 = ~new_cycles_valid;
  assign n38445 = $unsigned(soundcycles_envelope) >= $unsigned(18'b010000000000000000);
  assign n38446 = n38445 & n38443;
  assign n38448 = soundcycles_envelope - 18'b010000000000000000;
  assign n38450 = reg_envelope_step_time != 3'b000;
  assign n38452 = envelope_cnt + 6'b000001;
  assign n38453 = n38454 ? n38452 : n38399;
  assign n38454 = n38450 & n38446;
  assign n38455 = n38446 ? n38448 : n38420;
  assign n38457 = reg_envelope_step_time != 3'b000;
  assign n38458 = {3'b0, reg_envelope_step_time};  // uext
  assign n38459 = $unsigned(envelope_cnt) >= $unsigned(n38458);
  assign n38461 = $unsigned(envelope_add) < $unsigned(6'b001111);
  assign n38463 = envelope_add + 6'b000001;
  assign n38464 = n38530 ? n38463 : n38401;
  assign n38466 = n38493 ? 6'b000000 : n38453;
  assign n38467 = n38461 & n38459;
  assign n38469 = reg_envelope_direction == 1'b0;
  assign n38470 = {2'b0, reg_initial_volume_of_envelope};  // uext
  assign n38471 = $unsigned(n38470) >= $unsigned(envelope_add);
  assign n38472 = {27'b0, reg_initial_volume_of_envelope};  // uext
  assign n38473 = {1'b0, n38472};  // uext
  assign n38474 = {25'b0, envelope_add};  // uext
  assign n38475 = {1'b0, n38474};  // uext
  assign n38476 = n38473 - n38475;
  assign n38477 = n38476[3:0];  // trunc
  assign n38479 = n38471 ? n38477 : 4'b0000;
  assign n38480 = {2'b0, reg_initial_volume_of_envelope};  // uext
  assign n38481 = n38480 + envelope_add;
  assign n38483 = $unsigned(n38481) <= $unsigned(6'b001111);
  assign n38484 = {27'b0, reg_initial_volume_of_envelope};  // uext
  assign n38485 = {1'b0, n38484};  // uext
  assign n38486 = {25'b0, envelope_add};  // uext
  assign n38487 = {1'b0, n38486};  // uext
  assign n38488 = n38485 + n38487;
  assign n38489 = n38488[3:0];  // trunc
  assign n38491 = n38483 ? n38489 : 4'b1111;
  assign n38492 = n38469 ? n38479 : n38491;
  assign n38493 = n38459 & n38457;
  assign n38494 = n38467 & n38457;
  assign n38495 = n38531 ? n38492 : n38352;
  assign n38496 = ~new_cycles_valid;
  assign n38498 = $unsigned(soundcycles_length) >= $unsigned(17'b00100000000000000);
  assign n38499 = n38498 & n38496;
  assign n38501 = soundcycles_length - 17'b00100000000000000;
  assign n38503 = $unsigned(length_left) > $unsigned(7'b0000000);
  assign n38504 = length_on & n38503;
  assign n38506 = length_left - 7'b0000001;
  assign n38508 = length_left == 7'b0000001;
  assign n38510 = n38533 ? 1'b0 : n38404;
  assign n38511 = n38528 ? n38506 : n38346;
  assign n38512 = n38508 & n38504;
  assign n38513 = n38504 & n38499;
  assign n38514 = n38512 & n38499;
  assign n38515 = n38499 ? n38501 : n38421;
  assign n38516 = {28'b0, volume};  // uext
  assign n38518 = $signed(32'b00000000000000000000000000000001) * $signed(n38516); // smul
  assign n38519 = n38518[15:0];  // trunc
  assign n38520 = {28'b0, volume};  // uext
  assign n38522 = $signed(32'b00000000000000000000000000000001) * $signed(n38520); // smul
  assign n38523 = -n38522;
  assign n38524 = n38523[15:0];  // trunc
  assign n38525 = wave_on ? n38519 : n38524;
  assign n38527 = ch_on ? n38525 : 16'b0000000000000000;
  assign n38528 = n38513 & ch_on;
  assign n38529 = ch_on ? n38466 : n38399;
  assign n38530 = n38494 & ch_on;
  assign n38531 = n38457 & ch_on;
  assign n38532 = ch_on ? n38423 : n38403;
  assign n38533 = n38514 & ch_on;
  assign n38534 = n38426 & ch_on;
  assign n38535 = ch_on ? n38442 : soundcycles_freq;
  assign n38536 = ch_on ? n38455 : soundcycles_envelope;
  assign n38537 = ch_on ? n38515 : soundcycles_length;
  assign n38539 = reset ? 16'b0000000000000000 : n38527;
  assign n38540 = reset ? n38614 : ch_on;
  assign n38541 = reset ? length_left : n38511;
  assign n38542 = reset ? envelope_cnt : n38529;
  assign n38543 = reset ? envelope_add : n38464;
  assign n38544 = reset ? volume : n38495;
  assign n38545 = reset ? wave_on : n38532;
  assign n38546 = reset ? freq_divider : n38385;
  assign n38547 = reset ? length_on : n38410;
  assign n38548 = reset ? ch_on_ss : n38510;
  assign n38549 = reset ? lfsr7bit : n38386;
  assign n38550 = reset ? lfsr : n38441;
  assign n38551 = reset ? soundcycles_freq : n38535;
  assign n38552 = reset ? soundcycles_envelope : n38536;
  assign n38553 = reset ? soundcycles_length : n38537;
  assign n38556 = n38342 ? 16'b0000000000000000 : n38539;
  assign n38558 = n38342 ? 1'b0 : n38540;
  assign n38560 = n38342 ? 7'b0000000 : n38541;
  assign n38562 = n38342 ? 6'b000000 : n38542;
  assign n38564 = n38342 ? 6'b000000 : n38543;
  assign n38566 = n38342 ? 4'b0000 : n38544;
  assign n38568 = n38342 ? 1'b0 : n38545;
  assign n38570 = n38342 ? 24'b000000000000000000000000 : n38546;
  assign n38572 = n38342 ? 1'b0 : n38547;
  assign n38574 = n38342 ? 1'b0 : n38548;
  assign n38576 = n38342 ? 1'b0 : n38549;
  assign n38578 = n38342 ? 15'b000000000000000 : n38550;
  assign n38580 = n38342 ? 24'b000000000000000000000000 : n38551;
  assign n38582 = n38342 ? 18'b000000000000000000 : n38552;
  assign n38584 = n38342 ? 17'b00000000000000000 : n38553;
  assign n38603 = n38299 | n38304;
  assign n38604 = n38603 | n38307;
  assign n38605 = n38604 | n38310;
  assign n38606 = n38605 | n38314;
  assign n38607 = n38606 | n38318;
  assign n38608 = n38607 | n38321;
  assign n38609 = n38608 | n38324;
  assign n38610 = n38609 | n38327;
  assign n38611 = n38610 | n38332;
  assign n38612 = n38611 | n38335;
  always @(posedge clk100)
    n38613 <= n38556;
  initial
    n38613 = 16'b0000000000000000;
  always @(posedge clk100)
    n38614 <= n38558;
  initial
    n38614 = 1'b0;
  always @(posedge clk100)
    n38615 <= n38560;
  initial
    n38615 = 7'b0000000;
  always @(posedge clk100)
    n38616 <= n38562;
  initial
    n38616 = 6'b000000;
  always @(posedge clk100)
    n38617 <= n38564;
  initial
    n38617 = 6'b000000;
  always @(posedge clk100)
    n38618 <= n38566;
  initial
    n38618 = 4'b0000;
  always @(posedge clk100)
    n38619 <= n38568;
  initial
    n38619 = 1'b0;
  always @(posedge clk100)
    n38620 <= n38570;
  initial
    n38620 = 24'b000000000000000000000000;
  always @(posedge clk100)
    n38621 <= n38572;
  initial
    n38621 = 1'b0;
  always @(posedge clk100)
    n38622 <= n38574;
  initial
    n38622 = 1'b0;
  always @(posedge clk100)
    n38623 <= n38576;
  initial
    n38623 = 1'b0;
  always @(posedge clk100)
    n38624 <= n38578;
  initial
    n38624 = 15'b000000000000000;
  always @(posedge clk100)
    n38625 <= n38580;
  initial
    n38625 = 24'b000000000000000000000000;
  always @(posedge clk100)
    n38626 <= n38582;
  initial
    n38626 = 18'b000000000000000000;
  always @(posedge clk100)
    n38627 <= n38584;
  initial
    n38627 = 17'b00000000000000000;
endmodule
