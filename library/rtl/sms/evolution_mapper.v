// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module evolution_mapper_Brtl
  (input  clk,
   input  reset_n,
   input  enable,
   input  [15:0] cpu_a,
   input  mreq_n,
   input  iorq_n,
   input  rd_n,
   input  wr_n,
   input  [7:0] d_in,
   input  m1_n,
   output [7:0] bank61,
   output [7:0] bank62,
   output [7:0] game_bank61,
   output [7:0] game_bank62,
   output [7:0] prev_game_bank61,
   output [7:0] prev_game_bank62,
   output [7:0] reg3ffe,
   output [7:0] reg8c,
   output [7:0] regcd,
   output [7:0] reg63,
   output [7:0] reg88,
   output [7:0] reg8d,
   output [7:0] reg8e,
   output [7:0] reg8f,
   output [15:0] launch_fetch_addr,
   output game_launch,
   output [159:0] ss_out,
   input  [95:0] ss_in,
   input  [63:0] ss_mapper_in,
   input  ss_set);
  wire [7:0] bank61_r;
  wire [7:0] bank62_r;
  wire [7:0] game_bank61_r;
  wire [7:0] game_bank62_r;
  wire [7:0] prev_game_bank61_r;
  wire [7:0] prev_game_bank62_r;
  wire [7:0] candidate_bank61_r;
  wire [7:0] candidate_bank62_r;
  wire [7:0] prior_candidate_bank61_r;
  wire [7:0] prior_candidate_bank62_r;
  wire [7:0] reg3ffe_r;
  wire [7:0] reg8c_r;
  wire [7:0] regcd_r;
  wire [7:0] reg63_r;
  wire [7:0] reg88_r;
  wire [7:0] reg8d_r;
  wire [7:0] reg8e_r;
  wire [7:0] reg8f_r;
  wire [7:0] reg3ffe_pending;
  wire switch_pending;
  wire switch_armed;
  wire old_m1_n;
  wire game_started;
  wire game_launch_r;
  wire [15:0] launch_fetch_addr_r;
  wire record_read_pending_r;
  wire menu_launch_armed_r;
  wire n2405;
  wire n2406;
  wire [15:0] n2407;
  wire n2409;
  wire n2410;
  wire [15:0] n2411;
  wire [7:0] n2412;
  wire [7:0] n2413;
  wire [7:0] n2414;
  wire [7:0] n2415;
  wire [7:0] n2416;
  wire [7:0] n2417;
  wire [7:0] n2418;
  wire [7:0] n2419;
  wire [7:0] n2420;
  wire [7:0] n2421;
  wire [7:0] n2422;
  wire [7:0] n2423;
  wire [7:0] n2424;
  wire [7:0] n2425;
  wire [7:0] n2426;
  wire n2427;
  wire n2428;
  wire n2429;
  wire n2430;
  wire n2431;
  wire n2433;
  wire n2435;
  wire n2436;
  wire n2438;
  wire n2439;
  wire n2441;
  wire n2442;
  wire n2444;
  wire n2446;
  wire n2448;
  wire n2449;
  wire n2451;
  wire n2452;
  wire n2454;
  wire n2455;
  wire n2457;
  wire n2459;
  wire n2460;
  wire n2462;
  wire n2463;
  wire n2464;
  wire n2465;
  wire n2466;
  wire n2468;
  wire n2471;
  wire n2473;
  wire n2475;
  wire n2477;
  wire n2478;
  wire n2480;
  wire n2481;
  wire [7:0] n2482;
  wire [7:0] n2483;
  wire [7:0] n2484;
  wire [7:0] n2485;
  wire n2486;
  wire n2487;
  wire n2488;
  wire n2489;
  wire [7:0] n2490;
  wire n2491;
  wire n2493;
  wire n2494;
  wire n2496;
  wire n2498;
  wire n2499;
  wire n2500;
  wire n2501;
  wire n2502;
  wire n2503;
  wire n2504;
  wire n2506;
  wire n2507;
  wire n2509;
  wire n2510;
  wire n2511;
  wire n2512;
  wire n2513;
  wire n2514;
  wire n2515;
  wire n2516;
  wire n2517;
  wire n2518;
  wire n2520;
  wire n2521;
  wire n2522;
  wire n2523;
  wire n2524;
  wire n2525;
  wire n2526;
  wire n2527;
  wire [15:0] n2528;
  wire n2530;
  wire n2532;
  wire n2533;
  wire n2534;
  wire n2535;
  wire [7:0] n2536;
  wire n2538;
  wire n2539;
  wire n2540;
  wire n2541;
  wire [7:0] n2542;
  wire [7:0] n2543;
  wire [7:0] n2544;
  wire [7:0] n2545;
  wire n2547;
  wire n2549;
  wire n2551;
  wire n2553;
  wire n2555;
  wire n2557;
  wire n2559;
  wire n2561;
  wire [8:0] n2562;
  reg [7:0] n2563;
  reg [7:0] n2564;
  reg [7:0] n2565;
  reg [7:0] n2566;
  reg [7:0] n2567;
  reg [7:0] n2568;
  reg [7:0] n2569;
  reg [7:0] n2570;
  reg [7:0] n2571;
  reg [7:0] n2572;
  reg [7:0] n2573;
  reg [7:0] n2574;
  reg [7:0] n2575;
  wire n2576;
  wire n2577;
  wire n2578;
  wire n2580;
  wire n2581;
  wire [7:0] n2582;
  wire n2584;
  wire n2586;
  wire [7:0] n2587;
  wire [7:0] n2588;
  wire [7:0] n2589;
  wire [7:0] n2590;
  wire [7:0] n2591;
  wire [7:0] n2592;
  wire [7:0] n2593;
  wire [7:0] n2594;
  wire [7:0] n2595;
  wire [7:0] n2596;
  wire [7:0] n2597;
  wire [7:0] n2598;
  wire [7:0] n2599;
  wire [7:0] n2600;
  wire n2601;
  wire n2602;
  wire n2603;
  wire n2604;
  wire n2605;
  wire n2606;
  wire n2607;
  wire n2608;
  wire n2609;
  wire n2610;
  wire n2611;
  wire n2612;
  wire n2613;
  wire n2614;
  wire n2615;
  wire n2616;
  wire n2617;
  wire n2618;
  wire n2619;
  wire n2620;
  wire [7:0] n2621;
  wire n2622;
  wire n2623;
  wire n2624;
  wire n2625;
  wire n2627;
  wire n2628;
  wire n2629;
  wire n2630;
  wire [7:0] n2631;
  wire [7:0] n2632;
  wire [7:0] n2633;
  wire [7:0] n2634;
  wire [7:0] n2636;
  wire [7:0] n2638;
  wire [7:0] n2639;
  wire [7:0] n2640;
  wire [7:0] n2642;
  wire [7:0] n2644;
  wire [7:0] n2645;
  wire [7:0] n2646;
  wire [7:0] n2647;
  wire [7:0] n2648;
  wire [7:0] n2649;
  wire [7:0] n2650;
  wire [7:0] n2651;
  wire [7:0] n2652;
  wire [7:0] n2653;
  wire n2655;
  wire n2657;
  wire n2658;
  wire n2659;
  wire n2661;
  wire [15:0] n2662;
  wire n2664;
  wire n2666;
  wire [7:0] n2668;
  wire [7:0] n2670;
  wire [7:0] n2672;
  wire [7:0] n2674;
  wire [7:0] n2676;
  wire [7:0] n2678;
  wire [7:0] n2680;
  wire [7:0] n2682;
  wire [7:0] n2684;
  wire [7:0] n2686;
  wire [7:0] n2688;
  wire [7:0] n2690;
  wire [7:0] n2692;
  wire [7:0] n2694;
  wire [7:0] n2696;
  wire [7:0] n2698;
  wire [7:0] n2700;
  wire [7:0] n2702;
  wire [7:0] n2704;
  wire n2706;
  wire n2708;
  wire n2710;
  wire n2712;
  wire n2714;
  wire [15:0] n2717;
  wire n2719;
  wire n2721;
  wire [71:0] n2751;
  wire [79:0] n2752;
  wire [87:0] n2753;
  wire [95:0] n2754;
  wire [103:0] n2755;
  wire [111:0] n2756;
  wire [119:0] n2757;
  wire [127:0] n2758;
  wire [143:0] n2760;
  wire [151:0] n2761;
  wire [159:0] n2762;
  wire [159:0] n2763;
  reg [7:0] n2765;
  reg [7:0] n2766;
  reg [7:0] n2767;
  reg [7:0] n2768;
  reg [7:0] n2769;
  reg [7:0] n2770;
  reg [7:0] n2771;
  reg [7:0] n2772;
  reg [7:0] n2773;
  reg [7:0] n2774;
  reg [7:0] n2775;
  reg [7:0] n2776;
  reg [7:0] n2777;
  reg [7:0] n2778;
  reg [7:0] n2779;
  reg [7:0] n2780;
  reg [7:0] n2781;
  reg [7:0] n2782;
  reg [7:0] n2783;
  reg n2784;
  reg n2785;
  reg n2786;
  reg n2787;
  reg n2788;
  reg [15:0] n2789;
  reg n2790;
  reg n2791;
  assign bank61 = bank61_r; //(module output)
  assign bank62 = bank62_r; //(module output)
  assign game_bank61 = game_bank61_r; //(module output)
  assign game_bank62 = game_bank62_r; //(module output)
  assign prev_game_bank61 = prev_game_bank61_r; //(module output)
  assign prev_game_bank62 = prev_game_bank62_r; //(module output)
  assign reg3ffe = reg3ffe_r; //(module output)
  assign reg8c = reg8c_r; //(module output)
  assign regcd = regcd_r; //(module output)
  assign reg63 = reg63_r; //(module output)
  assign reg88 = reg88_r; //(module output)
  assign reg8d = reg8d_r; //(module output)
  assign reg8e = reg8e_r; //(module output)
  assign reg8f = reg8f_r; //(module output)
  assign launch_fetch_addr = launch_fetch_addr_r; //(module output)
  assign game_launch = game_launch_r; //(module output)
  assign ss_out = n2763; //(module output)
  // upstream/rtl/evolution_mapper:56
  assign bank61_r = n2765;
  // upstream/rtl/evolution_mapper:57
  assign bank62_r = n2766;
  // upstream/rtl/evolution_mapper:58
  assign game_bank61_r = n2767;
  // upstream/rtl/evolution_mapper:59
  assign game_bank62_r = n2768;
  // upstream/rtl/evolution_mapper:60
  assign prev_game_bank61_r = n2769;
  // upstream/rtl/evolution_mapper:61
  assign prev_game_bank62_r = n2770;
  // upstream/rtl/evolution_mapper:62
  assign candidate_bank61_r = n2771;
  // upstream/rtl/evolution_mapper:63
  assign candidate_bank62_r = n2772;
  // upstream/rtl/evolution_mapper:64
  assign prior_candidate_bank61_r = n2773;
  // upstream/rtl/evolution_mapper:65
  assign prior_candidate_bank62_r = n2774;
  // upstream/rtl/evolution_mapper:66
  assign reg3ffe_r = n2775;
  // upstream/rtl/evolution_mapper:67
  assign reg8c_r = n2776;
  // upstream/rtl/evolution_mapper:68
  assign regcd_r = n2777;
  // upstream/rtl/evolution_mapper:69
  assign reg63_r = n2778;
  // upstream/rtl/evolution_mapper:70
  assign reg88_r = n2779;
  // upstream/rtl/evolution_mapper:71
  assign reg8d_r = n2780;
  // upstream/rtl/evolution_mapper:72
  assign reg8e_r = n2781;
  // upstream/rtl/evolution_mapper:73
  assign reg8f_r = n2782;
  // upstream/rtl/evolution_mapper:74
  assign reg3ffe_pending = n2783;
  // upstream/rtl/evolution_mapper:75
  assign switch_pending = n2784;
  // upstream/rtl/evolution_mapper:76
  assign switch_armed = n2785;
  // upstream/rtl/evolution_mapper:77
  assign old_m1_n = n2786;
  // upstream/rtl/evolution_mapper:78
  assign game_started = n2787;
  // upstream/rtl/evolution_mapper:79
  assign game_launch_r = n2788;
  // upstream/rtl/evolution_mapper:80
  assign launch_fetch_addr_r = n2789;
  // upstream/rtl/evolution_mapper:81
  assign record_read_pending_r = n2790;
  // upstream/rtl/evolution_mapper:82
  assign menu_launch_armed_r = n2791;
  // upstream/rtl/evolution_mapper:89
  assign n2405 = ~reset_n;
  // upstream/rtl/evolution_mapper:116
  assign n2406 = enable & ss_set;
  // upstream/rtl/evolution_mapper:117
  assign n2407 = ss_in[31:16]; // extract
  // upstream/rtl/evolution_mapper:117
  assign n2409 = n2407 == 16'b1110000100110010;
  // upstream/rtl/evolution_mapper:116
  assign n2410 = n2409 & n2406;
  // upstream/rtl/evolution_mapper:118
  assign n2411 = ss_mapper_in[63:48]; // extract
  // upstream/rtl/evolution_mapper:119
  assign n2412 = ss_in[15:8]; // extract
  // upstream/rtl/evolution_mapper:120
  assign n2413 = ss_in[7:0]; // extract
  // upstream/rtl/evolution_mapper:121
  assign n2414 = ss_in[15:8]; // extract
  // upstream/rtl/evolution_mapper:122
  assign n2415 = ss_in[7:0]; // extract
  // upstream/rtl/evolution_mapper:125
  assign n2416 = ss_in[15:8]; // extract
  // upstream/rtl/evolution_mapper:126
  assign n2417 = ss_in[7:0]; // extract
  // upstream/rtl/evolution_mapper:129
  assign n2418 = ss_mapper_in[15:8]; // extract
  // upstream/rtl/evolution_mapper:130
  assign n2419 = ss_in[95:88]; // extract
  // upstream/rtl/evolution_mapper:131
  assign n2420 = ss_in[39:32]; // extract
  // upstream/rtl/evolution_mapper:132
  assign n2421 = ss_in[47:40]; // extract
  // upstream/rtl/evolution_mapper:133
  assign n2422 = ss_in[55:48]; // extract
  // upstream/rtl/evolution_mapper:134
  assign n2423 = ss_in[63:56]; // extract
  // upstream/rtl/evolution_mapper:135
  assign n2424 = ss_in[71:64]; // extract
  // upstream/rtl/evolution_mapper:136
  assign n2425 = ss_in[79:72]; // extract
  // upstream/rtl/evolution_mapper:137
  assign n2426 = ss_in[87:80]; // extract
  // upstream/rtl/evolution_mapper:141
  assign n2427 = ss_mapper_in[15]; // extract
  // upstream/rtl/evolution_mapper:141
  assign n2428 = ss_mapper_in[14]; // extract
  // upstream/rtl/evolution_mapper:141
  assign n2429 = n2427 | n2428;
  // upstream/rtl/evolution_mapper:149
  assign n2430 = ~m1_n;
  // upstream/rtl/evolution_mapper:149
  assign n2431 = n2430 & old_m1_n;
  // upstream/rtl/evolution_mapper:159
  assign n2433 = cpu_a == 16'b0001001110000000;
  // upstream/rtl/evolution_mapper:160
  assign n2435 = reg3ffe_r != 8'b10000111;
  // upstream/rtl/evolution_mapper:159
  assign n2436 = n2435 & n2433;
  // upstream/rtl/evolution_mapper:160
  assign n2438 = reg3ffe_r != 8'b10010111;
  // upstream/rtl/evolution_mapper:160
  assign n2439 = n2438 & n2436;
  // upstream/rtl/evolution_mapper:161
  assign n2441 = reg3ffe_r != 8'b11000111;
  // upstream/rtl/evolution_mapper:160
  assign n2442 = n2441 & n2439;
  // upstream/rtl/evolution_mapper:149
  assign n2444 = n2521 ? 1'b1 : record_read_pending_r;
  // upstream/rtl/evolution_mapper:167
  assign n2446 = reg3ffe_pending == 8'b10000101;
  // upstream/rtl/evolution_mapper:167
  assign n2448 = reg3ffe_pending == 8'b10000111;
  // upstream/rtl/evolution_mapper:167
  assign n2449 = n2446 | n2448;
  // upstream/rtl/evolution_mapper:168
  assign n2451 = reg3ffe_pending == 8'b10010111;
  // upstream/rtl/evolution_mapper:167
  assign n2452 = n2449 | n2451;
  // upstream/rtl/evolution_mapper:168
  assign n2454 = reg3ffe_pending == 8'b11000111;
  // upstream/rtl/evolution_mapper:168
  assign n2455 = n2452 | n2454;
  // upstream/rtl/evolution_mapper:175
  assign n2457 = reg3ffe_pending == 8'b10000111;
  // upstream/rtl/evolution_mapper:175
  assign n2459 = reg3ffe_pending == 8'b10010111;
  // upstream/rtl/evolution_mapper:175
  assign n2460 = n2457 | n2459;
  // upstream/rtl/evolution_mapper:176
  assign n2462 = reg3ffe_pending == 8'b11000111;
  // upstream/rtl/evolution_mapper:175
  assign n2463 = n2460 | n2462;
  // upstream/rtl/evolution_mapper:177
  assign n2464 = ~game_started;
  // upstream/rtl/evolution_mapper:177
  assign n2465 = n2464 | menu_launch_armed_r;
  // upstream/rtl/evolution_mapper:176
  assign n2466 = n2465 & n2463;
  // upstream/rtl/evolution_mapper:144
  assign n2468 = n2625 ? 1'b1 : game_started;
  // upstream/rtl/evolution_mapper:175
  assign n2471 = n2466 ? 1'b1 : 1'b0;
  // upstream/rtl/evolution_mapper:149
  assign n2473 = n2522 ? 1'b0 : menu_launch_armed_r;
  // upstream/rtl/evolution_mapper:182
  assign n2475 = reg3ffe_pending == 8'b10000111;
  // upstream/rtl/evolution_mapper:182
  assign n2477 = reg3ffe_pending == 8'b10010111;
  // upstream/rtl/evolution_mapper:182
  assign n2478 = n2475 | n2477;
  // upstream/rtl/evolution_mapper:183
  assign n2480 = reg3ffe_pending == 8'b11000111;
  // upstream/rtl/evolution_mapper:182
  assign n2481 = n2478 | n2480;
  // upstream/rtl/evolution_mapper:144
  assign n2482 = n2605 ? bank61_r : game_bank61_r;
  // upstream/rtl/evolution_mapper:144
  assign n2483 = n2606 ? bank62_r : game_bank62_r;
  // upstream/rtl/evolution_mapper:144
  assign n2484 = n2607 ? prior_candidate_bank61_r : prev_game_bank61_r;
  // upstream/rtl/evolution_mapper:144
  assign n2485 = n2608 ? prior_candidate_bank62_r : prev_game_bank62_r;
  // upstream/rtl/evolution_mapper:167
  assign n2486 = n2481 & n2455;
  // upstream/rtl/evolution_mapper:167
  assign n2487 = n2481 & n2455;
  // upstream/rtl/evolution_mapper:167
  assign n2488 = n2481 & n2455;
  // upstream/rtl/evolution_mapper:167
  assign n2489 = n2481 & n2455;
  // upstream/rtl/evolution_mapper:144
  assign n2490 = n2613 ? reg3ffe_pending : reg3ffe_r;
  // upstream/rtl/evolution_mapper:167
  assign n2491 = n2466 & n2455;
  // upstream/rtl/evolution_mapper:167
  assign n2493 = n2455 ? n2471 : 1'b0;
  // upstream/rtl/evolution_mapper:167
  assign n2494 = n2466 & n2455;
  // upstream/rtl/evolution_mapper:191
  assign n2496 = switch_pending ? 1'b0 : switch_pending;
  // upstream/rtl/evolution_mapper:191
  assign n2498 = switch_pending ? 1'b1 : switch_armed;
  // upstream/rtl/evolution_mapper:164
  assign n2499 = n2486 & switch_armed;
  // upstream/rtl/evolution_mapper:164
  assign n2500 = n2487 & switch_armed;
  // upstream/rtl/evolution_mapper:164
  assign n2501 = n2488 & switch_armed;
  // upstream/rtl/evolution_mapper:164
  assign n2502 = n2489 & switch_armed;
  // upstream/rtl/evolution_mapper:164
  assign n2503 = n2455 & switch_armed;
  // upstream/rtl/evolution_mapper:164
  assign n2504 = switch_armed ? switch_pending : n2496;
  // upstream/rtl/evolution_mapper:164
  assign n2506 = switch_armed ? 1'b0 : n2498;
  // upstream/rtl/evolution_mapper:164
  assign n2507 = n2491 & switch_armed;
  // upstream/rtl/evolution_mapper:164
  assign n2509 = switch_armed ? n2493 : 1'b0;
  // upstream/rtl/evolution_mapper:164
  assign n2510 = n2494 & switch_armed;
  // upstream/rtl/evolution_mapper:149
  assign n2511 = n2499 & n2431;
  // upstream/rtl/evolution_mapper:149
  assign n2512 = n2500 & n2431;
  // upstream/rtl/evolution_mapper:149
  assign n2513 = n2501 & n2431;
  // upstream/rtl/evolution_mapper:149
  assign n2514 = n2502 & n2431;
  // upstream/rtl/evolution_mapper:149
  assign n2515 = n2503 & n2431;
  // upstream/rtl/evolution_mapper:149
  assign n2516 = n2431 ? n2504 : switch_pending;
  // upstream/rtl/evolution_mapper:149
  assign n2517 = n2431 ? n2506 : switch_armed;
  // upstream/rtl/evolution_mapper:149
  assign n2518 = n2507 & n2431;
  // upstream/rtl/evolution_mapper:149
  assign n2520 = n2431 ? n2509 : 1'b0;
  // upstream/rtl/evolution_mapper:149
  assign n2521 = n2442 & n2431;
  // upstream/rtl/evolution_mapper:149
  assign n2522 = n2510 & n2431;
  // upstream/rtl/evolution_mapper:199
  assign n2523 = ~mreq_n;
  // upstream/rtl/evolution_mapper:199
  assign n2524 = n2523 & record_read_pending_r;
  // upstream/rtl/evolution_mapper:199
  assign n2525 = m1_n & n2524;
  // upstream/rtl/evolution_mapper:200
  assign n2526 = ~rd_n;
  // upstream/rtl/evolution_mapper:200
  assign n2527 = n2526 & n2525;
  // upstream/rtl/evolution_mapper:144
  assign n2528 = n2628 ? cpu_a : launch_fetch_addr_r;
  // upstream/rtl/evolution_mapper:199
  assign n2530 = n2527 ? 1'b0 : n2444;
  // upstream/rtl/evolution_mapper:199
  assign n2532 = n2527 ? 1'b1 : n2473;
  // upstream/rtl/evolution_mapper:207
  assign n2533 = ~wr_n;
  // upstream/rtl/evolution_mapper:207
  assign n2534 = ~iorq_n;
  // upstream/rtl/evolution_mapper:207
  assign n2535 = n2534 & n2533;
  // upstream/rtl/evolution_mapper:208
  assign n2536 = cpu_a[7:0]; // extract
  // upstream/rtl/evolution_mapper:209
  assign n2538 = n2536 == 8'b01100001;
  // upstream/rtl/evolution_mapper:212
  assign n2539 = bank61_r != candidate_bank61_r;
  // upstream/rtl/evolution_mapper:212
  assign n2540 = d_in != candidate_bank62_r;
  // upstream/rtl/evolution_mapper:212
  assign n2541 = n2539 | n2540;
  // upstream/rtl/evolution_mapper:212
  assign n2542 = n2541 ? bank61_r : candidate_bank61_r;
  // upstream/rtl/evolution_mapper:212
  assign n2543 = n2541 ? d_in : candidate_bank62_r;
  // upstream/rtl/evolution_mapper:212
  assign n2544 = n2541 ? candidate_bank61_r : prior_candidate_bank61_r;
  // upstream/rtl/evolution_mapper:212
  assign n2545 = n2541 ? candidate_bank62_r : prior_candidate_bank62_r;
  // upstream/rtl/evolution_mapper:210
  assign n2547 = n2536 == 8'b01100010;
  // upstream/rtl/evolution_mapper:218
  assign n2549 = n2536 == 8'b10001100;
  // upstream/rtl/evolution_mapper:219
  assign n2551 = n2536 == 8'b11001101;
  // upstream/rtl/evolution_mapper:220
  assign n2553 = n2536 == 8'b01100011;
  // upstream/rtl/evolution_mapper:221
  assign n2555 = n2536 == 8'b10001000;
  // upstream/rtl/evolution_mapper:222
  assign n2557 = n2536 == 8'b10001101;
  // upstream/rtl/evolution_mapper:223
  assign n2559 = n2536 == 8'b10001110;
  // upstream/rtl/evolution_mapper:224
  assign n2561 = n2536 == 8'b10001111;
  // upstream/rtl/evolution_mapper:208
  assign n2562 = {n2561, n2559, n2557, n2555, n2553, n2551, n2549, n2547, n2538};
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2563 = bank61_r;
      9'b010000000: n2563 = bank61_r;
      9'b001000000: n2563 = bank61_r;
      9'b000100000: n2563 = bank61_r;
      9'b000010000: n2563 = bank61_r;
      9'b000001000: n2563 = bank61_r;
      9'b000000100: n2563 = bank61_r;
      9'b000000010: n2563 = bank61_r;
      9'b000000001: n2563 = d_in;
      default: n2563 = bank61_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2564 = bank62_r;
      9'b010000000: n2564 = bank62_r;
      9'b001000000: n2564 = bank62_r;
      9'b000100000: n2564 = bank62_r;
      9'b000010000: n2564 = bank62_r;
      9'b000001000: n2564 = bank62_r;
      9'b000000100: n2564 = bank62_r;
      9'b000000010: n2564 = d_in;
      9'b000000001: n2564 = bank62_r;
      default: n2564 = bank62_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2565 = candidate_bank61_r;
      9'b010000000: n2565 = candidate_bank61_r;
      9'b001000000: n2565 = candidate_bank61_r;
      9'b000100000: n2565 = candidate_bank61_r;
      9'b000010000: n2565 = candidate_bank61_r;
      9'b000001000: n2565 = candidate_bank61_r;
      9'b000000100: n2565 = candidate_bank61_r;
      9'b000000010: n2565 = n2542;
      9'b000000001: n2565 = candidate_bank61_r;
      default: n2565 = candidate_bank61_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2566 = candidate_bank62_r;
      9'b010000000: n2566 = candidate_bank62_r;
      9'b001000000: n2566 = candidate_bank62_r;
      9'b000100000: n2566 = candidate_bank62_r;
      9'b000010000: n2566 = candidate_bank62_r;
      9'b000001000: n2566 = candidate_bank62_r;
      9'b000000100: n2566 = candidate_bank62_r;
      9'b000000010: n2566 = n2543;
      9'b000000001: n2566 = candidate_bank62_r;
      default: n2566 = candidate_bank62_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2567 = prior_candidate_bank61_r;
      9'b010000000: n2567 = prior_candidate_bank61_r;
      9'b001000000: n2567 = prior_candidate_bank61_r;
      9'b000100000: n2567 = prior_candidate_bank61_r;
      9'b000010000: n2567 = prior_candidate_bank61_r;
      9'b000001000: n2567 = prior_candidate_bank61_r;
      9'b000000100: n2567 = prior_candidate_bank61_r;
      9'b000000010: n2567 = n2544;
      9'b000000001: n2567 = prior_candidate_bank61_r;
      default: n2567 = prior_candidate_bank61_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2568 = prior_candidate_bank62_r;
      9'b010000000: n2568 = prior_candidate_bank62_r;
      9'b001000000: n2568 = prior_candidate_bank62_r;
      9'b000100000: n2568 = prior_candidate_bank62_r;
      9'b000010000: n2568 = prior_candidate_bank62_r;
      9'b000001000: n2568 = prior_candidate_bank62_r;
      9'b000000100: n2568 = prior_candidate_bank62_r;
      9'b000000010: n2568 = n2545;
      9'b000000001: n2568 = prior_candidate_bank62_r;
      default: n2568 = prior_candidate_bank62_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2569 = reg8c_r;
      9'b010000000: n2569 = reg8c_r;
      9'b001000000: n2569 = reg8c_r;
      9'b000100000: n2569 = reg8c_r;
      9'b000010000: n2569 = reg8c_r;
      9'b000001000: n2569 = reg8c_r;
      9'b000000100: n2569 = d_in;
      9'b000000010: n2569 = reg8c_r;
      9'b000000001: n2569 = reg8c_r;
      default: n2569 = reg8c_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2570 = regcd_r;
      9'b010000000: n2570 = regcd_r;
      9'b001000000: n2570 = regcd_r;
      9'b000100000: n2570 = regcd_r;
      9'b000010000: n2570 = regcd_r;
      9'b000001000: n2570 = d_in;
      9'b000000100: n2570 = regcd_r;
      9'b000000010: n2570 = regcd_r;
      9'b000000001: n2570 = regcd_r;
      default: n2570 = regcd_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2571 = reg63_r;
      9'b010000000: n2571 = reg63_r;
      9'b001000000: n2571 = reg63_r;
      9'b000100000: n2571 = reg63_r;
      9'b000010000: n2571 = d_in;
      9'b000001000: n2571 = reg63_r;
      9'b000000100: n2571 = reg63_r;
      9'b000000010: n2571 = reg63_r;
      9'b000000001: n2571 = reg63_r;
      default: n2571 = reg63_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2572 = reg88_r;
      9'b010000000: n2572 = reg88_r;
      9'b001000000: n2572 = reg88_r;
      9'b000100000: n2572 = d_in;
      9'b000010000: n2572 = reg88_r;
      9'b000001000: n2572 = reg88_r;
      9'b000000100: n2572 = reg88_r;
      9'b000000010: n2572 = reg88_r;
      9'b000000001: n2572 = reg88_r;
      default: n2572 = reg88_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2573 = reg8d_r;
      9'b010000000: n2573 = reg8d_r;
      9'b001000000: n2573 = d_in;
      9'b000100000: n2573 = reg8d_r;
      9'b000010000: n2573 = reg8d_r;
      9'b000001000: n2573 = reg8d_r;
      9'b000000100: n2573 = reg8d_r;
      9'b000000010: n2573 = reg8d_r;
      9'b000000001: n2573 = reg8d_r;
      default: n2573 = reg8d_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2574 = reg8e_r;
      9'b010000000: n2574 = d_in;
      9'b001000000: n2574 = reg8e_r;
      9'b000100000: n2574 = reg8e_r;
      9'b000010000: n2574 = reg8e_r;
      9'b000001000: n2574 = reg8e_r;
      9'b000000100: n2574 = reg8e_r;
      9'b000000010: n2574 = reg8e_r;
      9'b000000001: n2574 = reg8e_r;
      default: n2574 = reg8e_r;
    endcase
  // upstream/rtl/evolution_mapper:208
  always @*
    case (n2562)
      9'b100000000: n2575 = d_in;
      9'b010000000: n2575 = reg8f_r;
      9'b001000000: n2575 = reg8f_r;
      9'b000100000: n2575 = reg8f_r;
      9'b000010000: n2575 = reg8f_r;
      9'b000001000: n2575 = reg8f_r;
      9'b000000100: n2575 = reg8f_r;
      9'b000000010: n2575 = reg8f_r;
      9'b000000001: n2575 = reg8f_r;
      default: n2575 = reg8f_r;
    endcase
  // upstream/rtl/evolution_mapper:228
  assign n2576 = ~wr_n;
  // upstream/rtl/evolution_mapper:228
  assign n2577 = ~mreq_n;
  // upstream/rtl/evolution_mapper:228
  assign n2578 = n2577 & n2576;
  // upstream/rtl/evolution_mapper:228
  assign n2580 = cpu_a == 16'b0011111111111110;
  // upstream/rtl/evolution_mapper:228
  assign n2581 = n2580 & n2578;
  // upstream/rtl/evolution_mapper:228
  assign n2582 = n2581 ? d_in : reg3ffe_pending;
  // upstream/rtl/evolution_mapper:228
  assign n2584 = n2581 ? 1'b1 : n2516;
  // upstream/rtl/evolution_mapper:228
  assign n2586 = n2581 ? 1'b0 : n2517;
  // upstream/rtl/evolution_mapper:144
  assign n2587 = n2603 ? n2563 : bank61_r;
  // upstream/rtl/evolution_mapper:144
  assign n2588 = n2604 ? n2564 : bank62_r;
  // upstream/rtl/evolution_mapper:144
  assign n2589 = n2609 ? n2565 : candidate_bank61_r;
  // upstream/rtl/evolution_mapper:144
  assign n2590 = n2610 ? n2566 : candidate_bank62_r;
  // upstream/rtl/evolution_mapper:144
  assign n2591 = n2611 ? n2567 : prior_candidate_bank61_r;
  // upstream/rtl/evolution_mapper:144
  assign n2592 = n2612 ? n2568 : prior_candidate_bank62_r;
  // upstream/rtl/evolution_mapper:144
  assign n2593 = n2614 ? n2569 : reg8c_r;
  // upstream/rtl/evolution_mapper:144
  assign n2594 = n2615 ? n2570 : regcd_r;
  // upstream/rtl/evolution_mapper:144
  assign n2595 = n2616 ? n2571 : reg63_r;
  // upstream/rtl/evolution_mapper:144
  assign n2596 = n2617 ? n2572 : reg88_r;
  // upstream/rtl/evolution_mapper:144
  assign n2597 = n2618 ? n2573 : reg8d_r;
  // upstream/rtl/evolution_mapper:144
  assign n2598 = n2619 ? n2574 : reg8e_r;
  // upstream/rtl/evolution_mapper:144
  assign n2599 = n2620 ? n2575 : reg8f_r;
  // upstream/rtl/evolution_mapper:207
  assign n2600 = n2535 ? reg3ffe_pending : n2582;
  // upstream/rtl/evolution_mapper:207
  assign n2601 = n2535 ? n2516 : n2584;
  // upstream/rtl/evolution_mapper:207
  assign n2602 = n2535 ? n2517 : n2586;
  // upstream/rtl/evolution_mapper:144
  assign n2603 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2604 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2605 = n2511 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2606 = n2512 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2607 = n2513 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2608 = n2514 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2609 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2610 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2611 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2612 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2613 = n2515 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2614 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2615 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2616 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2617 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2618 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2619 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2620 = n2535 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2621 = enable ? n2600 : reg3ffe_pending;
  // upstream/rtl/evolution_mapper:144
  assign n2622 = enable ? n2601 : switch_pending;
  // upstream/rtl/evolution_mapper:144
  assign n2623 = enable ? n2602 : switch_armed;
  // upstream/rtl/evolution_mapper:144
  assign n2624 = enable ? m1_n : old_m1_n;
  // upstream/rtl/evolution_mapper:144
  assign n2625 = n2518 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2627 = enable ? n2520 : 1'b0;
  // upstream/rtl/evolution_mapper:144
  assign n2628 = n2527 & enable;
  // upstream/rtl/evolution_mapper:144
  assign n2629 = enable ? n2530 : record_read_pending_r;
  // upstream/rtl/evolution_mapper:144
  assign n2630 = enable ? n2532 : menu_launch_armed_r;
  // upstream/rtl/evolution_mapper:116
  assign n2631 = n2410 ? n2412 : n2587;
  // upstream/rtl/evolution_mapper:116
  assign n2632 = n2410 ? n2413 : n2588;
  // upstream/rtl/evolution_mapper:116
  assign n2633 = n2410 ? n2414 : n2482;
  // upstream/rtl/evolution_mapper:116
  assign n2634 = n2410 ? n2415 : n2483;
  // upstream/rtl/evolution_mapper:116
  assign n2636 = n2410 ? 8'b00000000 : n2484;
  // upstream/rtl/evolution_mapper:116
  assign n2638 = n2410 ? 8'b00000000 : n2485;
  // upstream/rtl/evolution_mapper:116
  assign n2639 = n2410 ? n2416 : n2589;
  // upstream/rtl/evolution_mapper:116
  assign n2640 = n2410 ? n2417 : n2590;
  // upstream/rtl/evolution_mapper:116
  assign n2642 = n2410 ? 8'b00000000 : n2591;
  // upstream/rtl/evolution_mapper:116
  assign n2644 = n2410 ? 8'b00000000 : n2592;
  // upstream/rtl/evolution_mapper:116
  assign n2645 = n2410 ? n2418 : n2490;
  // upstream/rtl/evolution_mapper:116
  assign n2646 = n2410 ? n2420 : n2593;
  // upstream/rtl/evolution_mapper:116
  assign n2647 = n2410 ? n2421 : n2594;
  // upstream/rtl/evolution_mapper:116
  assign n2648 = n2410 ? n2422 : n2595;
  // upstream/rtl/evolution_mapper:116
  assign n2649 = n2410 ? n2423 : n2596;
  // upstream/rtl/evolution_mapper:116
  assign n2650 = n2410 ? n2424 : n2597;
  // upstream/rtl/evolution_mapper:116
  assign n2651 = n2410 ? n2425 : n2598;
  // upstream/rtl/evolution_mapper:116
  assign n2652 = n2410 ? n2426 : n2599;
  // upstream/rtl/evolution_mapper:116
  assign n2653 = n2410 ? n2419 : n2621;
  // upstream/rtl/evolution_mapper:116
  assign n2655 = n2410 ? 1'b0 : n2622;
  // upstream/rtl/evolution_mapper:116
  assign n2657 = n2410 ? 1'b0 : n2623;
  // upstream/rtl/evolution_mapper:116
  assign n2658 = n2410 ? m1_n : n2624;
  // upstream/rtl/evolution_mapper:116
  assign n2659 = n2410 ? n2429 : n2468;
  // upstream/rtl/evolution_mapper:116
  assign n2661 = n2410 ? 1'b0 : n2627;
  // upstream/rtl/evolution_mapper:116
  assign n2662 = n2410 ? n2411 : n2528;
  // upstream/rtl/evolution_mapper:116
  assign n2664 = n2410 ? 1'b0 : n2629;
  // upstream/rtl/evolution_mapper:116
  assign n2666 = n2410 ? 1'b0 : n2630;
  // upstream/rtl/evolution_mapper:89
  assign n2668 = n2405 ? 8'b00000000 : n2631;
  // upstream/rtl/evolution_mapper:89
  assign n2670 = n2405 ? 8'b00000000 : n2632;
  // upstream/rtl/evolution_mapper:89
  assign n2672 = n2405 ? 8'b00000000 : n2633;
  // upstream/rtl/evolution_mapper:89
  assign n2674 = n2405 ? 8'b00000000 : n2634;
  // upstream/rtl/evolution_mapper:89
  assign n2676 = n2405 ? 8'b00000000 : n2636;
  // upstream/rtl/evolution_mapper:89
  assign n2678 = n2405 ? 8'b00000000 : n2638;
  // upstream/rtl/evolution_mapper:89
  assign n2680 = n2405 ? 8'b00000000 : n2639;
  // upstream/rtl/evolution_mapper:89
  assign n2682 = n2405 ? 8'b00000000 : n2640;
  // upstream/rtl/evolution_mapper:89
  assign n2684 = n2405 ? 8'b00000000 : n2642;
  // upstream/rtl/evolution_mapper:89
  assign n2686 = n2405 ? 8'b00000000 : n2644;
  // upstream/rtl/evolution_mapper:89
  assign n2688 = n2405 ? 8'b00000000 : n2645;
  // upstream/rtl/evolution_mapper:89
  assign n2690 = n2405 ? 8'b00000000 : n2646;
  // upstream/rtl/evolution_mapper:89
  assign n2692 = n2405 ? 8'b00000000 : n2647;
  // upstream/rtl/evolution_mapper:89
  assign n2694 = n2405 ? 8'b00000000 : n2648;
  // upstream/rtl/evolution_mapper:89
  assign n2696 = n2405 ? 8'b00000000 : n2649;
  // upstream/rtl/evolution_mapper:89
  assign n2698 = n2405 ? 8'b00000000 : n2650;
  // upstream/rtl/evolution_mapper:89
  assign n2700 = n2405 ? 8'b00000000 : n2651;
  // upstream/rtl/evolution_mapper:89
  assign n2702 = n2405 ? 8'b00000000 : n2652;
  // upstream/rtl/evolution_mapper:89
  assign n2704 = n2405 ? 8'b00000000 : n2653;
  // upstream/rtl/evolution_mapper:89
  assign n2706 = n2405 ? 1'b0 : n2655;
  // upstream/rtl/evolution_mapper:89
  assign n2708 = n2405 ? 1'b0 : n2657;
  // upstream/rtl/evolution_mapper:89
  assign n2710 = n2405 ? 1'b1 : n2658;
  // upstream/rtl/evolution_mapper:89
  assign n2712 = n2405 ? 1'b0 : n2659;
  // upstream/rtl/evolution_mapper:89
  assign n2714 = n2405 ? 1'b0 : n2661;
  // upstream/rtl/evolution_mapper:89
  assign n2717 = n2405 ? 16'b0000000000000000 : n2662;
  // upstream/rtl/evolution_mapper:89
  assign n2719 = n2405 ? 1'b0 : n2664;
  // upstream/rtl/evolution_mapper:89
  assign n2721 = n2405 ? 1'b0 : n2666;
  // upstream/rtl/evolution_mapper:259
  assign n2751 = {64'b0000000000000000000000000000000000000000000000000000000000000000, reg3ffe_pending};
  // upstream/rtl/evolution_mapper:259
  assign n2752 = {n2751, reg8f_r};
  // upstream/rtl/evolution_mapper:259
  assign n2753 = {n2752, reg8e_r};
  // upstream/rtl/evolution_mapper:259
  assign n2754 = {n2753, reg8d_r};
  // upstream/rtl/evolution_mapper:259
  assign n2755 = {n2754, reg88_r};
  // upstream/rtl/evolution_mapper:259
  assign n2756 = {n2755, reg63_r};
  // upstream/rtl/evolution_mapper:260
  assign n2757 = {n2756, regcd_r};
  // upstream/rtl/evolution_mapper:260
  assign n2758 = {n2757, reg8c_r};
  // upstream/rtl/evolution_mapper:260
  assign n2760 = {n2758, 16'b1110000100110010};
  // upstream/rtl/evolution_mapper:260
  assign n2761 = {n2760, bank61_r};
  // upstream/rtl/evolution_mapper:260
  assign n2762 = {n2761, bank62_r};
  // upstream/rtl/evolution_mapper:261
  assign n2763 = enable ? n2762 : 160'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2765 <= n2668;
  initial
    n2765 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2766 <= n2670;
  initial
    n2766 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2767 <= n2672;
  initial
    n2767 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2768 <= n2674;
  initial
    n2768 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2769 <= n2676;
  initial
    n2769 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2770 <= n2678;
  initial
    n2770 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2771 <= n2680;
  initial
    n2771 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2772 <= n2682;
  initial
    n2772 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2773 <= n2684;
  initial
    n2773 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2774 <= n2686;
  initial
    n2774 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2775 <= n2688;
  initial
    n2775 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2776 <= n2690;
  initial
    n2776 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2777 <= n2692;
  initial
    n2777 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2778 <= n2694;
  initial
    n2778 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2779 <= n2696;
  initial
    n2779 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2780 <= n2698;
  initial
    n2780 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2781 <= n2700;
  initial
    n2781 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2782 <= n2702;
  initial
    n2782 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2783 <= n2704;
  initial
    n2783 = 8'b00000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2784 <= n2706;
  initial
    n2784 = 1'b0;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2785 <= n2708;
  initial
    n2785 = 1'b0;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2786 <= n2710;
  initial
    n2786 = 1'b1;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2787 <= n2712;
  initial
    n2787 = 1'b0;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2788 <= n2714;
  initial
    n2788 = 1'b0;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2789 <= n2717;
  initial
    n2789 = 16'b0000000000000000;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2790 <= n2719;
  initial
    n2790 = 1'b0;
  // upstream/rtl/evolution_mapper:87
  always @(posedge clk)
    n2791 <= n2721;
  initial
    n2791 = 1'b0;
endmodule
