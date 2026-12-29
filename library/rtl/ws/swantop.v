// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_swantop
  (input  ws_step,
   input  clk,
   input  clk_ram,
   input  reset_in,
   input  pause_in,
   output extram_dorefresh,
   output extram_read,
   output extram_write,
   output [1:0] extram_be,
   output [24:0] extram_addr,
   output [15:0] extram_datawrite,
   input  [15:0] extram_dataread,
   output eepromwrite,
   input  [9:0] eeprom_addr,
   input  [15:0] eeprom_din,
   output [15:0] eeprom_dout,
   input  eeprom_req,
   input  eeprom_rnw,
   input  [23:0] maskaddr,
   input  [7:0] romtype,
   input  [7:0] ramtype,
   input  hasrtc,
   input  [12:0] bios_wraddr,
   input  [15:0] bios_wrdata,
   input  bios_wr,
   input  bios_wrcolor,
   output vertical,
   output [14:0] pixel_out_addr,
   output [11:0] pixel_out_data,
   output pixel_out_we,
   output [15:0] audio_l,
   output [15:0] audio_r,
   input  iscolor,
   input  fastforward,
   input  turbo,
   input  keyy1,
   input  keyy2,
   input  keyy3,
   input  keyy4,
   input  keyx1,
   input  keyx2,
   input  keyx3,
   input  keyx4,
   input  keystart,
   input  keya,
   input  keyb,
   input  link_enabled,
   input  serial_rx,
   output serial_tx,
   input  rtc_timestampnew,
   input  [31:0] rtc_timestampin,
   input  [31:0] rtc_timestampsaved,
   input  [41:0] rtc_savedtimein,
   input  rtc_saveloaded,
   output [31:0] rtc_timestampout,
   output [41:0] rtc_savedtimeout,
   input  increasessheadercount,
   input  save_state,
   input  load_state,
   input  [1:0] savestate_number,
   output state_loaded,
   output [63:0] save_out_din,
   input  [63:0] save_out_dout,
   output [25:0] save_out_adr,
   output save_out_rnw,
   output save_out_ena,
   output [7:0] save_out_be,
   input  save_out_done,
   input  rewind_on,
   input  rewind_active);
  wire [1:0] clockstate;
  wire [3:0] ce_counter;
  wire ce;
  wire ce_cpu;
  wire ce_4x;
  wire [6:0] refreshcnt;
  wire [2:0] refreshwait;
  wire normalrefresh;
  wire [1:0] startwait;
  wire extram_acc_1;
  wire extram_acc_2;
  wire [7:0] regbus_din;
  wire [7:0] regbus_adr;
  wire regbus_wren;
  wire regbus_rden;
  wire regbus_word;
  wire regbus_rst;
  wire [7:0] regbus_dout;
  wire [7:0] regbus_dout_mapped;
  wire regismapped;
  wire [7:0] cpu_regbus_din;
  wire [7:0] cpu_regbus_adr;
  wire cpu_regbus_wren;
  wire cpu_regbus_rden;
  wire cpu_regbus_word;
  wire [63:0] reg_wired_or;
  wire bus_read;
  wire bus_write;
  wire [1:0] bus_be;
  wire [19:0] bus_addr;
  wire [15:0] bus_datawrite;
  wire [15:0] bus_dataread;
  wire cpu_idle;
  wire cpu_halt;
  wire cpu_irqrequest;
  wire cpu_prefix;
  wire cpucanspeedup;
  wire cpu_bus_read;
  wire cpu_bus_write;
  wire [1:0] cpu_bus_be;
  wire [19:0] cpu_bus_addr;
  wire [15:0] cpu_bus_datawrite;
  wire [15:0] cpu_bus_dataread;
  wire dma_active;
  wire sdma_active;
  wire sdma_request;
  wire dma_bus_read;
  wire dma_bus_write;
  wire [1:0] dma_bus_be;
  wire [19:0] dma_bus_addr;
  wire [15:0] dma_bus_datawrite;
  wire [15:0] dma_bus_dataread;
  wire irqrequest;
  wire [9:0] irqvector;
  wire irq_linecomp;
  wire irq_vblanktmr;
  wire irq_vblank;
  wire irq_hblanktmr;
  wire irq_serialsend;
  wire irq_serialreceive;
  wire serial_active;
  wire serial_link_active;
  wire cpu_turbo;
  wire [15:0] gpu_addr;
  wire [15:0] gpu_dataread;
  wire [7:0] color_addr;
  wire [15:0] color_dataread;
  wire lcd_vertical;
  wire [15:0] sound_addr;
  wire [15:0] sound_dataread;
  wire sound_valid;
  wire [7:0] sounddmavalue;
  wire sounddmach2;
  wire sounddmach5;
  wire reset;
  wire sleep_savestate;
  wire sleep_rewind;
  wire system_idle;
  wire savestate_slow;
  wire [447:0] ss_wired_or;
  wire savestate_savestate;
  wire savestate_loadstate;
  wire [31:0] savestate_address;
  wire savestate_busy;
  wire [63:0] ssbus_din;
  wire [6:0] ssbus_adr;
  wire ssbus_wren;
  wire ssbus_rst;
  wire [63:0] ssbus_dout;
  wire ssmem_busy;
  wire [18:0] ssmem_addr;
  wire [2:0] ssmem_rden;
  wire [2:0] ssmem_wren;
  wire [15:0] ssmem_writedata;
  wire [7:0] ssmem_readdata_reg;
  wire [15:0] ssmem_readdata_ram;
  wire [15:0] ssmem_readdata_sram;
  wire [31:0] n2441;
  wire n2443;
  wire [31:0] n2444;
  wire [31:0] n2446;
  wire [6:0] n2447;
  wire [6:0] n2448;
  wire n2449;
  wire [31:0] n2450;
  wire n2452;
  wire [31:0] n2453;
  wire [31:0] n2455;
  wire [1:0] n2456;
  wire [1:0] n2457;
  wire n2458;
  wire n2459;
  wire n2460;
  wire [3:0] n2462;
  wire [31:0] n2463;
  wire n2465;
  wire [6:0] n2467;
  wire n2470;
  wire [31:0] n2471;
  wire n2473;
  wire [3:0] n2475;
  wire [30:0] n2476;
  wire n2478;
  wire n2479;
  wire [3:0] n2481;
  wire n2484;
  wire n2486;
  wire [30:0] n2487;
  wire n2489;
  wire [30:0] n2490;
  wire n2492;
  wire n2493;
  wire [30:0] n2494;
  wire n2496;
  wire n2497;
  wire [30:0] n2498;
  wire n2500;
  wire n2501;
  wire n2502;
  wire n2503;
  wire n2504;
  wire n2505;
  wire n2506;
  wire n2507;
  wire n2508;
  wire n2511;
  wire [1:0] n2512;
  wire [30:0] n2513;
  wire n2515;
  wire [30:0] n2516;
  wire n2518;
  wire n2519;
  wire [30:0] n2520;
  wire n2522;
  wire n2523;
  wire [30:0] n2524;
  wire n2526;
  wire n2527;
  wire n2530;
  wire n2531;
  wire n2532;
  wire n2533;
  wire n2534;
  wire n2535;
  wire n2536;
  wire n2537;
  wire n2538;
  wire [6:0] n2540;
  wire n2543;
  wire n2545;
  wire n2546;
  wire n2547;
  wire n2548;
  wire n2549;
  wire n2550;
  wire n2551;
  wire n2552;
  wire n2553;
  wire [30:0] n2554;
  wire n2556;
  wire [3:0] n2558;
  wire [3:0] n2560;
  wire [31:0] n2561;
  wire n2563;
  wire [3:0] n2565;
  wire [30:0] n2566;
  wire n2568;
  wire n2569;
  wire [3:0] n2571;
  wire n2574;
  wire n2576;
  wire [1:0] n2578;
  wire [3:0] n2579;
  wire n2581;
  wire n2583;
  wire n2586;
  wire [2:0] n2588;
  wire [1:0] n2590;
  wire [3:0] n2591;
  wire n2593;
  wire n2595;
  wire n2597;
  wire [2:0] n2598;
  wire n2600;
  wire n2601;
  wire n2602;
  wire n2603;
  wire n2604;
  wire n2605;
  wire n2606;
  wire n2607;
  wire [31:0] n2608;
  wire [31:0] n2610;
  wire [2:0] n2611;
  wire [31:0] n2612;
  wire n2614;
  wire n2617;
  wire [1:0] n2618;
  wire [6:0] n2620;
  wire [2:0] n2621;
  wire n2623;
  wire [2:0] n2624;
  reg [1:0] n2626;
  reg [3:0] n2628;
  reg n2631;
  reg n2634;
  reg n2637;
  reg [6:0] n2639;
  reg [2:0] n2641;
  reg n2644;
  wire [1:0] n2645;
  wire [3:0] n2646;
  wire n2648;
  wire n2650;
  wire n2652;
  wire [6:0] n2653;
  wire [2:0] n2654;
  wire n2656;
  wire [1:0] n2658;
  wire [3:0] n2659;
  wire n2661;
  wire n2664;
  wire n2667;
  wire [6:0] n2669;
  wire [2:0] n2670;
  wire n2671;
  wire [1:0] n2674;
  wire n2711;
  wire [31:0] n2712;
  wire n2714;
  wire n2715;
  wire n2716;
  wire n2717;
  wire [7:0] n2722;
  wire [7:0] n2723;
  wire [7:0] n2724;
  wire [7:0] n2725;
  wire [7:0] n2726;
  wire [7:0] n2727;
  wire [7:0] n2728;
  wire [7:0] n2729;
  wire [7:0] n2730;
  wire [7:0] n2731;
  wire [7:0] n2732;
  wire [7:0] n2733;
  wire [7:0] n2734;
  wire [7:0] n2735;
  wire [7:0] n2736;
  wire [30:0] n2739;
  wire n2741;
  wire [30:0] n2742;
  wire n2744;
  wire n2745;
  wire n2746;
  wire [30:0] n2748;
  wire n2750;
  wire [30:0] n2751;
  wire n2753;
  wire n2754;
  wire n2755;
  wire n2758;
  wire n2759;
  wire [30:0] n2761;
  wire n2763;
  wire [30:0] n2764;
  wire n2766;
  wire n2767;
  wire n2768;
  wire [30:0] n2770;
  wire n2772;
  wire [30:0] n2773;
  wire n2775;
  wire n2776;
  wire n2777;
  wire n2780;
  wire n2781;
  wire n2784;
  wire n2785;
  wire [30:0] n2787;
  wire n2789;
  wire [30:0] n2790;
  wire n2792;
  wire n2793;
  wire n2794;
  wire [30:0] n2796;
  wire n2798;
  wire [30:0] n2799;
  wire n2801;
  wire n2802;
  wire n2803;
  wire n2805;
  wire [7:0] n2806;
  wire [7:0] n2808;
  wire [7:0] n2809;
  wire [7:0] n2810;
  wire [7:0] n2811;
  wire n2812;
  wire n2813;
  wire n2815;
  wire n2817;
  wire [7:0] gh_iserial__regbus_dout ;
  wire [63:0] gh_iserial__ssbus_dout ;
  wire n2824;
  wire n2825;
  wire n2826;
  wire n2827;
  wire n2828;
  wire [1:0] n2829;
  wire n2830;
  wire [19:0] n2831;
  wire n2832;
  wire [15:0] n2833;
  wire [7:0] gh_imemorymux__regbus_dout ;
  wire gh_imemorymux__extram_read ;
  wire gh_imemorymux__extram_write ;
  wire [63:0] gh_imemorymux__ssbus_dout ;
  wire [15:0] gh_imemorymux__ssmem_readdata_reg ;
  wire gh_icpu__cpu_done ;
  wire [15:0] \icpu.cpu_export[reg_ax] ;
  wire [15:0] \icpu.cpu_export[reg_cx] ;
  wire [15:0] \icpu.cpu_export[reg_dx] ;
  wire [15:0] \icpu.cpu_export[reg_bx] ;
  wire [15:0] \icpu.cpu_export[reg_sp] ;
  wire [15:0] \icpu.cpu_export[reg_bp] ;
  wire [15:0] \icpu.cpu_export[reg_si] ;
  wire [15:0] \icpu.cpu_export[reg_di] ;
  wire [15:0] \icpu.cpu_export[reg_es] ;
  wire [15:0] \icpu.cpu_export[reg_cs] ;
  wire [15:0] \icpu.cpu_export[reg_ss] ;
  wire [15:0] \icpu.cpu_export[reg_ds] ;
  wire [15:0] \icpu.cpu_export[reg_ip] ;
  wire [15:0] \icpu.cpu_export[reg_f] ;
  wire [7:0] \icpu.cpu_export[opcodebyte_last] ;
  wire [63:0] gh_icpu__ssbus_dout ;
  localparam n2848 = 1'b0;
  wire [7:0] gh_idma__regbus_dout ;
  wire [63:0] gh_idma__ssbus_dout ;
  wire [9:0] gh_iirq__irqvector ;
  wire [7:0] gh_iirq__regbus_dout ;
  wire [7:0] gh_iirq__export_irq ;
  wire [63:0] gh_iirq__ssbus_dout ;
  wire n2883;
  wire n2884;
  wire n2885;
  wire [7:0] gh_ijoypad__regbus_dout ;
  wire [7:0] gh_igpu__regbus_dout ;
  wire [63:0] gh_igpu__ssbus_dout ;
  wire [7:0] gh_igpu__export_vtime ;
  wire [7:0] gh_isound__regbus_dout ;
  wire [15:0] gh_isound__ram_addr ;
  wire [63:0] gh_isound__ssbus_dout ;
  wire [7:0] gh_irtc__regbus_dout ;
  wire [63:0] n2912;
  wire [63:0] n2913;
  wire [63:0] n2914;
  wire [63:0] n2915;
  wire [63:0] n2916;
  wire [63:0] n2917;
  wire [63:0] n2918;
  wire [63:0] n2919;
  wire [63:0] n2920;
  wire [63:0] n2921;
  wire [63:0] n2922;
  wire [63:0] n2923;
  wire [63:0] n2924;
  wire n2927;
  wire n2928;
  wire n2929;
  wire n2930;
  wire n2931;
  wire n2932;
  wire n2933;
  wire n2934;
  wire n2935;
  wire n2936;
  wire n2937;
  wire gh_isavestates__bus_wren ;
  wire gh_isavestates__bus_rst ;
  wire gh_isavestates__loading_savestate ;
  wire gh_isavestates__saving_savestate ;
  wire [31:0] n2959;
  wire n2961;
  wire [31:0] n2962;
  wire n2964;
  wire n2965;
  wire n2966;
  wire [31:0] n2968;
  wire [63:0] n2973;
  wire [447:0] n2974;
  wire [1:0] n2975;
  reg [1:0] n2976;
  wire [3:0] n2977;
  reg [3:0] n2978;
  wire n2979;
  reg n2980;
  wire n2981;
  reg n2982;
  wire n2983;
  reg n2984;
  wire [6:0] n2985;
  reg [6:0] n2986;
  wire [2:0] n2987;
  reg [2:0] n2988;
  wire n2989;
  reg n2990;
  wire [1:0] n2991;
  reg [1:0] n2992;
  wire n2993;
  reg n2994;
  wire n2995;
  reg n2996;
  assign extram_dorefresh = n2717;
  assign extram_read = gh_imemorymux__extram_read ;
  assign extram_write = gh_imemorymux__extram_write ;
  assign vertical = lcd_vertical;
  // NORMAL is the first clock state, including before reset propagation.
  initial n2976 = 2'b00;
  assign clockstate = n2976;
  assign ce_counter = n2978;
  assign ce = n2980;
  assign ce_cpu = n2982;
  assign ce_4x = n2984;
  assign refreshcnt = n2986;
  assign refreshwait = n2988;
  assign normalrefresh = n2990;
  assign startwait = n2992;
  assign extram_acc_1 = n2994;
  assign extram_acc_2 = n2996;
  assign regbus_din = n2809;
  assign regbus_adr = n2811;
  assign regbus_wren = n2813;
  assign regbus_rden = n2815;
  assign regbus_word = n2817;
  assign regbus_dout = n2736;
  assign regbus_dout_mapped = n2806;
  assign regismapped = n2746;
  assign reg_wired_or = n2973;
  assign bus_read = n2825;
  assign bus_write = n2827;
  assign bus_be = n2829;
  assign bus_addr = n2831;
  assign bus_datawrite = n2833;
  assign cpu_bus_dataread = bus_dataread;
  assign dma_bus_dataread = bus_dataread;
  assign irqvector = gh_iirq__irqvector ;
  assign serial_link_active = n2883;
  assign cpu_turbo = n2885;
  assign sound_addr = gh_isound__ram_addr ;
  assign system_idle = n2937;
  assign ss_wired_or = n2974;
  assign ssbus_wren = gh_isavestates__bus_wren ;
  assign ssbus_rst = gh_isavestates__bus_rst ;
  assign ssbus_dout = n2924;
  assign ssmem_busy = n2966;
  assign ssmem_readdata_reg = regbus_dout;
  assign n2441 = {25'b0, refreshcnt};  // uext
  assign n2443 = $signed(n2441) < $signed(32'b00000000000000000000000001111111);
  assign n2444 = {25'b0, refreshcnt};  // uext
  assign n2446 = n2444 + 32'b00000000000000000000000000000001;
  assign n2447 = n2446[6:0];  // trunc
  assign n2448 = n2443 ? n2447 : refreshcnt;
  assign n2449 = gh_imemorymux__extram_read  | gh_imemorymux__extram_write ;
  assign n2450 = {30'b0, startwait};  // uext
  assign n2452 = $signed(n2450) > $signed(32'b00000000000000000000000000000000);
  assign n2453 = {30'b0, startwait};  // uext
  assign n2455 = n2453 - 32'b00000000000000000000000000000001;
  assign n2456 = n2455[1:0];  // trunc
  assign n2457 = n2452 ? n2456 : startwait;
  assign n2458 = reset | sleep_savestate;
  assign n2459 = n2458 | sleep_rewind;
  assign n2460 = n2459 | pause_in;
  assign n2462 = reset ? 4'b0000 : ce_counter;
  assign n2463 = {25'b0, refreshcnt};  // uext
  assign n2465 = n2463 == 32'b00000000000000000000000001111111;
  assign n2467 = n2465 ? 7'b0000000 : n2448;
  assign n2470 = n2465 ? 1'b1 : 1'b0;
  assign n2471 = {30'b0, startwait};  // uext
  assign n2473 = n2471 == 32'b00000000000000000000000000000000;
  assign n2475 = ce_counter + 4'b0001;
  assign n2476 = {27'b0, ce_counter};  // uext
  assign n2478 = n2476 == 31'b0000000000000000000000000001011;
  assign n2479 = ~dma_active;
  assign n2481 = n2478 ? 4'b0000 : n2475;
  assign n2484 = n2478 ? 1'b1 : 1'b0;
  assign n2486 = n2478 ? n2479 : 1'b0;
  assign n2487 = {27'b0, ce_counter};  // uext
  assign n2489 = n2487 == 31'b0000000000000000000000000000001;
  assign n2490 = {27'b0, ce_counter};  // uext
  assign n2492 = n2490 == 31'b0000000000000000000000000000100;
  assign n2493 = n2489 | n2492;
  assign n2494 = {27'b0, ce_counter};  // uext
  assign n2496 = n2494 == 31'b0000000000000000000000000000111;
  assign n2497 = n2493 | n2496;
  assign n2498 = {27'b0, ce_counter};  // uext
  assign n2500 = n2498 == 31'b0000000000000000000000000001010;
  assign n2501 = n2497 | n2500;
  assign n2502 = ~serial_link_active;
  assign n2503 = n2502 & fastforward;
  assign n2504 = ~savestate_slow;
  assign n2505 = n2504 & n2503;
  assign n2506 = ~rewind_active;
  assign n2507 = n2506 & n2505;
  assign n2508 = cpucanspeedup & n2507;
  assign n2511 = n2508 & n2501;
  assign n2512 = n2511 ? 2'b01 : clockstate;
  assign n2513 = {27'b0, ce_counter};  // uext
  assign n2515 = n2513 == 31'b0000000000000000000000000000010;
  assign n2516 = {27'b0, ce_counter};  // uext
  assign n2518 = n2516 == 31'b0000000000000000000000000000101;
  assign n2519 = n2515 | n2518;
  assign n2520 = {27'b0, ce_counter};  // uext
  assign n2522 = n2520 == 31'b0000000000000000000000000001000;
  assign n2523 = n2519 | n2522;
  assign n2524 = {27'b0, ce_counter};  // uext
  assign n2526 = n2524 == 31'b0000000000000000000000000001011;
  assign n2527 = n2523 | n2526;
  assign n2530 = n2527 ? 1'b1 : 1'b0;
  assign n2531 = ~gh_imemorymux__extram_read ;
  assign n2532 = n2531 & n2717;
  assign n2533 = ~gh_imemorymux__extram_write ;
  assign n2534 = n2533 & n2532;
  assign n2535 = ~extram_acc_1;
  assign n2536 = n2535 & n2534;
  assign n2537 = ~extram_acc_2;
  assign n2538 = n2537 & n2536;
  assign n2540 = n2538 ? 7'b0000000 : n2448;
  assign n2543 = ce_4x ? 1'b1 : 1'b0;
  assign n2545 = clockstate == 2'b00;
  assign n2546 = ~fastforward;
  assign n2547 = n2546 | serial_link_active;
  assign n2548 = n2547 | savestate_slow;
  assign n2549 = n2548 | rewind_active;
  assign n2550 = ~cpucanspeedup;
  assign n2551 = n2549 | n2550;
  assign n2552 = n2551 | gh_imemorymux__extram_read ;
  assign n2553 = n2552 | gh_imemorymux__extram_write ;
  assign n2554 = {27'b0, ce_counter};  // uext
  assign n2556 = $unsigned(n2554) >= $unsigned(31'b0000000000000000000000000000010);
  assign n2558 = ce_counter - 4'b0001;
  assign n2560 = n2556 ? n2558 : 4'b1010;
  assign n2561 = {25'b0, refreshcnt};  // uext
  assign n2563 = n2561 == 32'b00000000000000000000000001111111;
  assign n2565 = ce_counter + 4'b0011;
  assign n2566 = {27'b0, ce_counter};  // uext
  assign n2568 = n2566 == 31'b0000000000000000000000000001011;
  assign n2569 = ~dma_active;
  assign n2571 = n2568 ? 4'b0010 : n2565;
  assign n2574 = n2568 ? 1'b1 : 1'b0;
  assign n2576 = n2568 ? n2569 : 1'b0;
  assign n2578 = n2563 ? 2'b10 : clockstate;
  assign n2579 = n2563 ? ce_counter : n2571;
  assign n2581 = n2563 ? 1'b0 : n2574;
  assign n2583 = n2563 ? 1'b0 : n2576;
  assign n2586 = n2563 ? 1'b0 : 1'b1;
  assign n2588 = n2563 ? 3'b000 : refreshwait;
  assign n2590 = n2553 ? 2'b00 : n2578;
  assign n2591 = n2553 ? n2560 : n2579;
  assign n2593 = n2553 ? 1'b0 : n2581;
  assign n2595 = n2553 ? 1'b0 : n2583;
  assign n2597 = n2553 ? 1'b0 : n2586;
  assign n2598 = n2553 ? refreshwait : n2588;
  assign n2600 = clockstate == 2'b01;
  assign n2601 = ~gh_imemorymux__extram_read ;
  assign n2602 = ~gh_imemorymux__extram_write ;
  assign n2603 = n2602 & n2601;
  assign n2604 = ~extram_acc_1;
  assign n2605 = n2604 & n2603;
  assign n2606 = ~extram_acc_2;
  assign n2607 = n2606 & n2605;
  assign n2608 = {29'b0, refreshwait};  // uext
  assign n2610 = n2608 + 32'b00000000000000000000000000000001;
  assign n2611 = n2610[2:0];  // trunc
  assign n2612 = {29'b0, refreshwait};  // uext
  assign n2614 = n2612 == 32'b00000000000000000000000000000011;
  assign n2617 = n2614 & n2607;
  assign n2618 = n2617 ? 2'b01 : clockstate;
  assign n2620 = n2607 ? 7'b0000000 : n2448;
  assign n2621 = n2607 ? n2611 : refreshwait;
  assign n2623 = clockstate == 2'b10;
  assign n2624 = {n2623, n2600, n2545};
  always @*
    case (n2624)
      3'b100: n2626 = n2618;
      3'b010: n2626 = n2590;
      3'b001: n2626 = n2512;
      default: n2626 = 2'bX;
    endcase
  always @*
    case (n2624)
      3'b100: n2628 = ce_counter;
      3'b010: n2628 = n2591;
      3'b001: n2628 = n2481;
      default: n2628 = 4'bX;
    endcase
  always @*
    case (n2624)
      3'b100: n2631 = 1'b0;
      3'b010: n2631 = n2593;
      3'b001: n2631 = n2484;
      default: n2631 = 1'bX;
    endcase
  always @*
    case (n2624)
      3'b100: n2634 = 1'b0;
      3'b010: n2634 = n2595;
      3'b001: n2634 = n2486;
      default: n2634 = 1'bX;
    endcase
  always @*
    case (n2624)
      3'b100: n2637 = 1'b0;
      3'b010: n2637 = n2597;
      3'b001: n2637 = n2530;
      default: n2637 = 1'bX;
    endcase
  always @*
    case (n2624)
      3'b100: n2639 = n2620;
      3'b010: n2639 = n2448;
      3'b001: n2639 = n2540;
      default: n2639 = 7'bX;
    endcase
  always @*
    case (n2624)
      3'b100: n2641 = n2621;
      3'b010: n2641 = n2598;
      3'b001: n2641 = refreshwait;
      default: n2641 = 3'bX;
    endcase
  always @*
    case (n2624)
      3'b100: n2644 = 1'b0;
      3'b010: n2644 = 1'b0;
      3'b001: n2644 = n2543;
      default: n2644 = 1'bX;
    endcase
  assign n2645 = n2473 ? n2626 : clockstate;
  assign n2646 = n2473 ? n2628 : ce_counter;
  assign n2648 = n2473 ? n2631 : 1'b0;
  assign n2650 = n2473 ? n2634 : 1'b0;
  assign n2652 = n2473 ? n2637 : 1'b0;
  assign n2653 = n2473 ? n2639 : n2448;
  assign n2654 = n2473 ? n2641 : refreshwait;
  assign n2656 = n2473 ? n2644 : 1'b0;
  assign n2658 = n2460 ? 2'b00 : n2645;
  assign n2659 = n2460 ? n2462 : n2646;
  assign n2661 = n2460 ? 1'b0 : n2648;
  assign n2664 = n2460 ? 1'b0 : n2650;
  assign n2667 = n2460 ? 1'b0 : n2652;
  assign n2669 = n2460 ? n2467 : n2653;
  assign n2670 = n2460 ? refreshwait : n2654;
  assign n2671 = n2460 ? n2470 : n2656;
  assign n2674 = n2460 ? 2'b11 : n2457;
  assign n2711 = clockstate == 2'b10;
  assign n2712 = {29'b0, refreshwait};  // uext
  assign n2714 = n2712 == 32'b00000000000000000000000000000000;
  assign n2715 = n2714 & n2711;
  assign n2716 = normalrefresh | n2715;
  assign n2717 = n2716 ? 1'b1 : 1'b0;
  assign n2722 = reg_wired_or[63:56];
  assign n2723 = reg_wired_or[55:48];
  assign n2724 = n2722 | n2723;
  assign n2725 = reg_wired_or[47:40];
  assign n2726 = n2724 | n2725;
  assign n2727 = reg_wired_or[39:32];
  assign n2728 = n2726 | n2727;
  assign n2729 = reg_wired_or[31:24];
  assign n2730 = n2728 | n2729;
  assign n2731 = reg_wired_or[23:16];
  assign n2732 = n2730 | n2731;
  assign n2733 = reg_wired_or[15:8];
  assign n2734 = n2732 | n2733;
  assign n2735 = reg_wired_or[7:0];
  assign n2736 = n2734 | n2735;
  assign n2739 = {23'b0, regbus_adr};  // uext
  assign n2741 = $unsigned(n2739) >= $unsigned(31'b0000000000000000000000000011000);
  assign n2742 = {23'b0, regbus_adr};  // uext
  assign n2744 = $unsigned(n2742) <= $unsigned(31'b0000000000000000000000000011001);
  assign n2745 = n2744 & n2741;
  assign n2746 = n2745 ? 1'b0 : n2755;
  assign n2748 = {23'b0, regbus_adr};  // uext
  assign n2750 = $unsigned(n2748) >= $unsigned(31'b0000000000000000000000001000000);
  assign n2751 = {23'b0, regbus_adr};  // uext
  assign n2753 = $unsigned(n2751) <= $unsigned(31'b0000000000000000000000001011111);
  assign n2754 = n2753 & n2750;
  assign n2755 = n2754 ? 1'b0 : n2759;
  assign n2758 = regbus_adr == 8'b01100001;
  assign n2759 = n2758 ? 1'b0 : n2768;
  assign n2761 = {23'b0, regbus_adr};  // uext
  assign n2763 = $unsigned(n2761) >= $unsigned(31'b0000000000000000000000001100011);
  assign n2764 = {23'b0, regbus_adr};  // uext
  assign n2766 = $unsigned(n2764) <= $unsigned(31'b0000000000000000000000001101001);
  assign n2767 = n2766 & n2763;
  assign n2768 = n2767 ? 1'b0 : n2777;
  assign n2770 = {23'b0, regbus_adr};  // uext
  assign n2772 = $unsigned(n2770) >= $unsigned(31'b0000000000000000000000001101100);
  assign n2773 = {23'b0, regbus_adr};  // uext
  assign n2775 = $unsigned(n2773) <= $unsigned(31'b0000000000000000000000001111111);
  assign n2776 = n2775 & n2772;
  assign n2777 = n2776 ? 1'b0 : n2781;
  assign n2780 = regbus_adr == 8'b10011111;
  assign n2781 = n2780 ? 1'b0 : n2785;
  assign n2784 = regbus_adr == 8'b10100001;
  assign n2785 = n2784 ? 1'b0 : n2794;
  assign n2787 = {23'b0, regbus_adr};  // uext
  assign n2789 = $unsigned(n2787) >= $unsigned(31'b0000000000000000000000010101101);
  assign n2790 = {23'b0, regbus_adr};  // uext
  assign n2792 = $unsigned(n2790) <= $unsigned(31'b0000000000000000000000010101111);
  assign n2793 = n2792 & n2789;
  assign n2794 = n2793 ? 1'b0 : n2803;
  assign n2796 = {23'b0, regbus_adr};  // uext
  assign n2798 = $unsigned(n2796) >= $unsigned(31'b0000000000000000000000010111000);
  assign n2799 = {23'b0, regbus_adr};  // uext
  assign n2801 = $unsigned(n2799) <= $unsigned(31'b0000000000000000000000010111001);
  assign n2802 = n2801 & n2798;
  assign n2803 = n2802 ? 1'b0 : 1'b1;
  assign n2805 = iscolor | regismapped;
  assign n2806 = n2805 ? regbus_dout : 8'b10010000;
  assign n2808 = ssmem_writedata[7:0];
  assign n2809 = sleep_savestate ? n2808 : cpu_regbus_din;
  assign n2810 = ssmem_addr[7:0];
  assign n2811 = sleep_savestate ? n2810 : cpu_regbus_adr;
  assign n2812 = ssmem_wren[0];
  assign n2813 = sleep_savestate ? n2812 : cpu_regbus_wren;
  assign n2815 = sleep_savestate ? 1'b0 : cpu_regbus_rden;
  assign n2817 = sleep_savestate ? 1'b0 : cpu_regbus_word;
  wsu_ws_serial iserial (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .serial_rx(serial_rx),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rden(regbus_rden),
    .regbus_word(regbus_word),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .serial_tx(serial_tx),
    .active(serial_active),
    .irq_serialsend(irq_serialsend),
    .irq_serialreceive(irq_serialreceive),
    .regbus_dout(gh_iserial__regbus_dout ),
    .ssbus_dout(gh_iserial__ssbus_dout ));
  assign n2824 = dma_active | sdma_active;
  assign n2825 = n2824 ? dma_bus_read : cpu_bus_read;
  assign n2826 = dma_active | sdma_active;
  assign n2827 = n2826 ? dma_bus_write : cpu_bus_write;
  assign n2828 = dma_active | sdma_active;
  assign n2829 = n2828 ? dma_bus_be : cpu_bus_be;
  assign n2830 = dma_active | sdma_active;
  assign n2831 = n2830 ? dma_bus_addr : cpu_bus_addr;
  assign n2832 = dma_active | sdma_active;
  assign n2833 = n2832 ? dma_bus_datawrite : cpu_bus_datawrite;
  wsu_memorymux imemorymux (
    .ws_step(ws_step),
    .clk(clk),
    .clk_ram(clk_ram),
    .ce(ce),
    .reset(reset),
    .iscolor(iscolor),
    .maskaddr(maskaddr),
    .romtype(romtype),
    .ramtype(ramtype),
    .eeprom_addr(eeprom_addr),
    .eeprom_din(eeprom_din),
    .eeprom_req(eeprom_req),
    .eeprom_rnw(eeprom_rnw),
    .cpu_read(bus_read),
    .cpu_write(bus_write),
    .cpu_be(bus_be),
    .cpu_addr(bus_addr),
    .cpu_datawrite(bus_datawrite),
    .gpu_addr(gpu_addr),
    .color_addr(color_addr),
    .bios_wraddr(bios_wraddr),
    .bios_wrdata(bios_wrdata),
    .bios_wr(bios_wr),
    .bios_wrcolor(bios_wrcolor),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .extram_dataread(extram_dataread),
    .sleep_savestate(sleep_savestate),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .ssmem_addr(ssmem_addr),
    .ssmem_rden(ssmem_rden),
    .ssmem_wren(ssmem_wren),
    .ssmem_writedata(ssmem_writedata),
    .eepromwrite(eepromwrite),
    .eeprom_dout(eeprom_dout),
    .cpu_dataread(bus_dataread),
    .gpu_dataread(gpu_dataread),
    .color_dataread(color_dataread),
    .regbus_dout(gh_imemorymux__regbus_dout ),
    .extram_read(gh_imemorymux__extram_read ),
    .extram_write(gh_imemorymux__extram_write ),
    .extram_be(extram_be),
    .extram_addr(extram_addr),
    .extram_datawrite(extram_datawrite),
    .ssbus_dout(gh_imemorymux__ssbus_dout ),
    .ssmem_readdata_reg(),
    .ssmem_readdata_ram(ssmem_readdata_ram),
    .ssmem_readdata_sram(ssmem_readdata_sram));
  wsu_cpu icpu (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce_cpu),
    .ce_4x(ce_4x),
    .reset(reset),
    .turbo(cpu_turbo),
    .slowtiming(1'b0),
    .dma_active(dma_active),
    .sdma_request(sdma_request),
    .bus_dataread(cpu_bus_dataread),
    .irqrequest_in(irqrequest),
    .irqvector_in(irqvector),
    .load_savestate(sleep_savestate),
    .regbus_dout(regbus_dout_mapped),
    .sleep_savestate(sleep_savestate),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .cpu_idle(cpu_idle),
    .cpu_halt(cpu_halt),
    .cpu_irqrequest(cpu_irqrequest),
    .cpu_prefix(cpu_prefix),
    .canspeedup(cpucanspeedup),
    .bus_read(cpu_bus_read),
    .bus_write(cpu_bus_write),
    .bus_be(cpu_bus_be),
    .bus_addr(cpu_bus_addr),
    .bus_datawrite(cpu_bus_datawrite),
    .cpu_done(),
    .\cpu_export[reg_ax] (),
    .\cpu_export[reg_cx] (),
    .\cpu_export[reg_dx] (),
    .\cpu_export[reg_bx] (),
    .\cpu_export[reg_sp] (),
    .\cpu_export[reg_bp] (),
    .\cpu_export[reg_si] (),
    .\cpu_export[reg_di] (),
    .\cpu_export[reg_es] (),
    .\cpu_export[reg_cs] (),
    .\cpu_export[reg_ss] (),
    .\cpu_export[reg_ds] (),
    .\cpu_export[reg_ip] (),
    .\cpu_export[reg_f] (),
    .\cpu_export[opcodebyte_last] (),
    .regbus_din(cpu_regbus_din),
    .regbus_adr(cpu_regbus_adr),
    .regbus_wren(cpu_regbus_wren),
    .regbus_rden(cpu_regbus_rden),
    .regbus_word(cpu_regbus_word),
    .ssbus_dout(gh_icpu__ssbus_dout ));
  wsu_dma idma (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .iscolor(iscolor),
    .cpu_idle(cpu_idle),
    .bus_dataread(dma_bus_dataread),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .sleep_savestate(sleep_savestate),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .dma_active(dma_active),
    .sdma_active(sdma_active),
    .sdma_request(sdma_request),
    .bus_read(dma_bus_read),
    .bus_write(dma_bus_write),
    .bus_be(dma_bus_be),
    .bus_addr(dma_bus_addr),
    .bus_datawrite(dma_bus_datawrite),
    .sounddmavalue(sounddmavalue),
    .sounddmach2(sounddmach2),
    .sounddmach5(sounddmach5),
    .regbus_dout(gh_idma__regbus_dout ),
    .ssbus_dout(gh_idma__ssbus_dout ));
  wsu_irq iirq (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .iscolor(iscolor),
    .irq_linecomp(irq_linecomp),
    .irq_vblanktmr(irq_vblanktmr),
    .irq_vblank(irq_vblank),
    .irq_hblanktmr(irq_hblanktmr),
    .irq_serialsend(irq_serialsend),
    .irq_serialreceive(irq_serialreceive),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .irqrequest(irqrequest),
    .irqvector(gh_iirq__irqvector ),
    .regbus_dout(gh_iirq__regbus_dout ),
    .export_irq(),
    .ssbus_dout(gh_iirq__ssbus_dout ));
  assign n2883 = serial_active & link_enabled;
  assign n2884 = ~serial_link_active;
  assign n2885 = turbo & n2884;
  wsu_joypad ijoypad (
    .ws_step(ws_step),
    .clk(clk),
    .vertical(lcd_vertical),
    .keyy1(keyy1),
    .keyy2(keyy2),
    .keyy3(keyy3),
    .keyy4(keyy4),
    .keyx1(keyx1),
    .keyx2(keyx2),
    .keyx3(keyx3),
    .keyx4(keyx4),
    .keystart(keystart),
    .keya(keya),
    .keyb(keyb),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .regbus_dout(gh_ijoypad__regbus_dout ));
  wsu_gpu igpu (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .iscolor(iscolor),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .ram_dataread(gpu_dataread),
    .color_dataread(color_dataread),
    .sound_addr(sound_addr),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .irq_linecomp(irq_linecomp),
    .irq_vblanktmr(irq_vblanktmr),
    .irq_vblank(irq_vblank),
    .irq_hblanktmr(irq_hblanktmr),
    .vertical(lcd_vertical),
    .regbus_dout(gh_igpu__regbus_dout ),
    .ram_addr(gpu_addr),
    .color_addr(color_addr),
    .pixel_out_addr(pixel_out_addr),
    .pixel_out_data(pixel_out_data),
    .pixel_out_we(pixel_out_we),
    .sound_dataread(sound_dataread),
    .sound_valid(sound_valid),
    .ssbus_dout(gh_igpu__ssbus_dout ),
    .export_vtime());
  wsu_sound isound (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .ram_dataread(sound_dataread),
    .ram_valid(sound_valid),
    .sounddmavalue(sounddmavalue),
    .sounddmach2(sounddmach2),
    .sounddmach5(sounddmach5),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(gh_isound__regbus_dout ),
    .ram_addr(gh_isound__ram_addr ),
    .audio_l(audio_l),
    .audio_r(audio_r),
    .ssbus_dout(gh_isound__ssbus_dout ));
  wsu_rtc irtc (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .hasrtc(hasrtc),
    .rtc_timestampnew(rtc_timestampnew),
    .rtc_timestampin(rtc_timestampin),
    .rtc_timestampsaved(rtc_timestampsaved),
    .rtc_savedtimein(rtc_savedtimein),
    .rtc_saveloaded(rtc_saveloaded),
    .sleep_savestate(sleep_savestate),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rden(regbus_rden),
    .regbus_rst(regbus_rst),
    .rtc_timestampout(rtc_timestampout),
    .rtc_savedtimeout(rtc_savedtimeout),
    .regbus_dout(gh_irtc__regbus_dout ));
  assign n2912 = ss_wired_or[447:384];
  assign n2913 = ss_wired_or[383:320];
  assign n2914 = n2912 | n2913;
  assign n2915 = ss_wired_or[319:256];
  assign n2916 = n2914 | n2915;
  assign n2917 = ss_wired_or[255:192];
  assign n2918 = n2916 | n2917;
  assign n2919 = ss_wired_or[191:128];
  assign n2920 = n2918 | n2919;
  assign n2921 = ss_wired_or[127:64];
  assign n2922 = n2920 | n2921;
  assign n2923 = ss_wired_or[63:0];
  assign n2924 = n2922 | n2923;
  assign n2927 = ~cpu_halt;
  assign n2928 = n2927 & cpu_idle;
  assign n2929 = ~dma_active;
  assign n2930 = n2929 & n2928;
  assign n2931 = ~sdma_active;
  assign n2932 = n2931 & n2930;
  assign n2933 = ~cpu_irqrequest;
  assign n2934 = n2933 & n2932;
  assign n2935 = ~cpu_prefix;
  assign n2936 = n2935 & n2934;
  assign n2937 = n2936 ? 1'b1 : 1'b0;
  wsu_savestates isavestates (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset_in(reset_in),
    .ramtype(ramtype),
    .increasessheadercount(increasessheadercount),
    .save(savestate_savestate),
    .load(savestate_loadstate),
    .savestate_address(savestate_address),
    .system_idle(system_idle),
    .bus_dout(ssbus_dout),
    .save_busy(ssmem_busy),
    .save_ramreaddata_reg(ssmem_readdata_reg),
    .save_ramreaddata_ram(ssmem_readdata_ram),
    .save_ramreaddata_sram(ssmem_readdata_sram),
    .bus_out_dout(save_out_dout),
    .bus_out_done(save_out_done),
    .reset_out(reset),
    .regbus_rst(regbus_rst),
    .load_done(state_loaded),
    .savestate_busy(savestate_busy),
    .savestate_slow(savestate_slow),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(gh_isavestates__bus_wren ),
    .bus_rst(gh_isavestates__bus_rst ),
    .loading_savestate(),
    .saving_savestate(),
    .sleep_savestate(sleep_savestate),
    .save_ramaddr(ssmem_addr),
    .save_ramrden(ssmem_rden),
    .save_ramwren(ssmem_wren),
    .save_ramwritedata(ssmem_writedata),
    .bus_out_din(save_out_din),
    .bus_out_adr(save_out_adr),
    .bus_out_rnw(save_out_rnw),
    .bus_out_ena(save_out_ena),
    .bus_out_be(save_out_be));
  assign n2959 = {25'b0, refreshcnt};  // uext
  assign n2961 = $signed(n2959) > $signed(32'b00000000000000000000000001101001);
  assign n2962 = {25'b0, refreshcnt};  // uext
  assign n2964 = $signed(n2962) < $signed(32'b00000000000000000000000000000010);
  assign n2965 = n2961 | n2964;
  assign n2966 = n2965 ? 1'b1 : 1'b0;
  wsu_statemanager istatemanager (
    .ws_step(ws_step),
    .clk(clk),
    .ce(ce),
    .reset(reset_in),
    .rewind_on(rewind_on),
    .rewind_active(rewind_active),
    .savestate_number(n2968),
    .save(save_state),
    .load(load_state),
    .vsync(irq_vblank),
    .system_idle(system_idle),
    .request_busy(savestate_busy),
    .sleep_rewind(sleep_rewind),
    .request_savestate(savestate_savestate),
    .request_loadstate(savestate_loadstate),
    .request_address(savestate_address));
  assign n2968 = {30'b0, savestate_number};  // uext
  assign n2973 = {gh_iserial__regbus_dout , gh_ijoypad__regbus_dout , gh_imemorymux__regbus_dout , gh_igpu__regbus_dout , gh_iirq__regbus_dout , gh_idma__regbus_dout , gh_isound__regbus_dout , gh_irtc__regbus_dout };
  assign n2974 = {gh_imemorymux__ssbus_dout , gh_icpu__ssbus_dout , gh_idma__ssbus_dout , gh_iirq__ssbus_dout , gh_igpu__ssbus_dout , gh_isound__ssbus_dout , gh_iserial__ssbus_dout };
  assign n2975 = ws_step ? n2658 : clockstate;
  always @(posedge clk)
    n2976 <= n2975;
  assign n2977 = ws_step ? n2659 : ce_counter;
  always @(posedge clk)
    n2978 <= n2977;
  initial
    n2978 = 4'b0000;
  assign n2979 = ws_step ? n2661 : ce;
  always @(posedge clk)
    n2980 <= n2979;
  initial
    n2980 = 1'b0;
  assign n2981 = ws_step ? n2664 : ce_cpu;
  always @(posedge clk)
    n2982 <= n2981;
  initial
    n2982 = 1'b0;
  assign n2983 = ws_step ? n2667 : ce_4x;
  always @(posedge clk)
    n2984 <= n2983;
  initial
    n2984 = 1'b0;
  assign n2985 = ws_step ? n2669 : refreshcnt;
  always @(posedge clk)
    n2986 <= n2985;
  initial
    n2986 = 7'b0000000;
  assign n2987 = ws_step ? n2670 : refreshwait;
  always @(posedge clk)
    n2988 <= n2987;
  initial
    n2988 = 3'b000;
  assign n2989 = ws_step ? n2671 : normalrefresh;
  always @(posedge clk)
    n2990 <= n2989;
  initial
    n2990 = 1'b0;
  assign n2991 = ws_step ? n2674 : startwait;
  always @(posedge clk)
    n2992 <= n2991;
  initial
    n2992 = 2'b00;
  assign n2993 = ws_step ? n2449 : extram_acc_1;
  always @(posedge clk)
    n2994 <= n2993;
  initial
    n2994 = 1'b0;
  assign n2995 = ws_step ? extram_acc_1 : extram_acc_2;
  always @(posedge clk)
    n2996 <= n2995;
  initial
    n2996 = 1'b0;
endmodule
