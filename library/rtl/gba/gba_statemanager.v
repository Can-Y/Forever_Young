`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_statemanager_Barch_0_0
  (input  clk100,
   input  gb_on,
   input  rewind_on,
   input  rewind_active,
   input  [31:0] savestate_number,
   input  save,
   input  load,
   output sleep_rewind,
   input  vsync,
   output request_savestate,
   output request_loadstate,
   output [31:0] request_address,
   input  request_busy);
  wire save_1;
  wire load_1;
  wire save_buffer;
  wire load_buffer;
  wire rewind_enabled;
  wire rewind_load_next;
  wire [26:0] timer_rewind;
  wire [25:0] rewind_slow;
  wire [6:0] savestatecount;
  wire [5:0] savestatepos;
  wire [1:0] vsync_counter;
  wire n2479;
  wire n2480;
  wire n2482;
  wire n2483;
  wire n2484;
  wire n2486;
  wire n2487;
  wire n2488;
  wire n2489;
  wire n2491;
  wire n2492;
  wire [31:0] n2493;
  wire n2495;
  wire [31:0] n2496;
  wire [31:0] n2498;
  wire [25:0] n2499;
  wire [25:0] n2500;
  wire [25:0] n2502;
  wire [31:0] n2503;
  wire n2505;
  wire [31:0] n2506;
  wire [31:0] n2508;
  wire [26:0] n2509;
  wire [26:0] n2510;
  wire [26:0] n2512;
  wire [31:0] n2513;
  wire n2515;
  wire n2516;
  wire [31:0] n2517;
  wire [31:0] n2519;
  wire [1:0] n2520;
  wire [1:0] n2521;
  wire [31:0] n2522;
  wire n2524;
  wire n2525;
  wire n2528;
  wire n2530;
  wire n2531;
  wire [31:0] n2533;
  wire [31:0] n2535;
  wire [31:0] n2537;
  wire [31:0] n2539;
  wire n2540;
  wire n2541;
  wire [31:0] n2542;
  wire n2544;
  wire n2545;
  wire [31:0] n2546;
  wire [31:0] n2548;
  wire [31:0] n2550;
  wire [31:0] n2551;
  wire n2553;
  wire [31:0] n2554;
  wire [31:0] n2556;
  wire [6:0] n2557;
  wire [6:0] n2558;
  wire [31:0] n2559;
  wire n2561;
  wire [31:0] n2562;
  wire [31:0] n2564;
  wire [5:0] n2565;
  wire [5:0] n2567;
  wire [31:0] n2568;
  wire n2570;
  wire n2571;
  wire [31:0] n2572;
  wire n2574;
  wire [31:0] n2575;
  wire [31:0] n2577;
  wire [6:0] n2578;
  wire [31:0] n2579;
  wire n2581;
  wire [31:0] n2582;
  wire [31:0] n2584;
  wire [5:0] n2585;
  wire [5:0] n2587;
  wire n2590;
  wire [6:0] n2591;
  wire [5:0] n2592;
  wire [31:0] n2593;
  wire [31:0] n2595;
  wire [31:0] n2597;
  wire n2600;
  wire [31:0] n2601;
  wire [1:0] n2603;
  wire n2605;
  wire [31:0] n2606;
  wire n2608;
  wire [25:0] n2610;
  wire n2611;
  wire n2612;
  wire [1:0] n2613;
  wire n2616;
  wire n2618;
  wire [31:0] n2619;
  wire n2621;
  wire [26:0] n2623;
  wire [25:0] n2624;
  wire [6:0] n2625;
  wire [5:0] n2626;
  wire [1:0] n2627;
  wire n2629;
  wire n2631;
  wire [31:0] n2633;
  wire n2635;
  wire n2637;
  wire [26:0] n2639;
  wire [25:0] n2640;
  wire [6:0] n2642;
  wire [5:0] n2644;
  wire [1:0] n2645;
  wire n2647;
  wire n2649;
  wire [31:0] n2650;
  wire n2652;
  wire n2653;
  wire n2655;
  wire [26:0] n2656;
  wire [25:0] n2657;
  wire [6:0] n2658;
  wire [5:0] n2659;
  wire [1:0] n2660;
  wire n2662;
  wire n2664;
  wire [31:0] n2665;
  wire n2667;
  wire n2668;
  wire n2669;
  wire n2671;
  wire [26:0] n2672;
  wire [25:0] n2673;
  wire [6:0] n2674;
  wire [5:0] n2675;
  wire [1:0] n2676;
  wire n2678;
  wire n2681;
  wire n2684;
  wire n2685;
  wire n2686;
  wire n2688;
  wire [26:0] n2690;
  wire [25:0] n2691;
  wire [1:0] n2694;
  reg n2711;
  reg n2712;
  reg n2713;
  wire [31:0] n2714;
  reg [31:0] n2715;
  reg n2716;
  reg n2717;
  reg n2718;
  reg n2719;
  reg n2720;
  reg n2721;
  reg [26:0] n2722;
  reg [25:0] n2723;
  wire [6:0] n2724;
  reg [6:0] n2725;
  wire [5:0] n2726;
  reg [5:0] n2727;
  reg [1:0] n2728;
  assign sleep_rewind = n2711; //(module output)
  assign request_savestate = n2712; //(module output)
  assign request_loadstate = n2713; //(module output)
  assign request_address = n2715; //(module output)
  assign save_1 = n2716;
  assign load_1 = n2717;
  assign save_buffer = n2718;
  assign load_buffer = n2719;
  assign rewind_enabled = n2720;
  assign rewind_load_next = n2721;
  assign timer_rewind = n2722;
  assign rewind_slow = n2723;
  assign savestatecount = n2725;
  assign savestatepos = n2727;
  assign vsync_counter = n2728;
  assign n2479 = ~save_1;
  assign n2480 = n2479 & save;
  assign n2482 = n2480 ? 1'b1 : save_buffer;
  assign n2483 = ~load_1;
  assign n2484 = n2483 & load;
  assign n2486 = n2484 ? 1'b1 : load_buffer;
  assign n2487 = ~rewind_on;
  assign n2488 = ~gb_on;
  assign n2489 = n2487 | n2488;
  assign n2491 = n2489 ? 1'b0 : rewind_enabled;
  assign n2492 = ~rewind_active;
  assign n2493 = {6'b0, rewind_slow};  // uext
  assign n2495 = $signed(n2493) < $signed(32'b00000010111110101111000010000000);
  assign n2496 = {6'b0, rewind_slow};  // uext
  assign n2498 = n2496 + 32'b00000000000000000000000000000001;
  assign n2499 = n2498[25:0];  // trunc
  assign n2500 = n2495 ? n2499 : rewind_slow;
  assign n2502 = n2492 ? 26'b00000000000000000000000000 : n2500;
  assign n2503 = {5'b0, timer_rewind};  // uext
  assign n2505 = $signed(n2503) < $signed(32'b00000101111101011110000100000000);
  assign n2506 = {5'b0, timer_rewind};  // uext
  assign n2508 = n2506 + 32'b00000000000000000000000000000001;
  assign n2509 = n2508[26:0];  // trunc
  assign n2510 = n2505 ? n2509 : timer_rewind;
  assign n2512 = rewind_active ? 27'b000000000000000000000000000 : n2510;
  assign n2513 = {30'b0, vsync_counter};  // uext
  assign n2515 = $signed(n2513) < $signed(32'b00000000000000000000000000000010);
  assign n2516 = vsync & n2515;
  assign n2517 = {30'b0, vsync_counter};  // uext
  assign n2519 = n2517 + 32'b00000000000000000000000000000001;
  assign n2520 = n2519[1:0];  // trunc
  assign n2521 = n2516 ? n2520 : vsync_counter;
  assign n2522 = {30'b0, vsync_counter};  // uext
  assign n2524 = n2522 == 32'b00000000000000000000000000000010;
  assign n2525 = rewind_active & n2524;
  assign n2528 = n2525 ? 1'b1 : 1'b0;
  assign n2530 = ~request_busy;
  assign n2531 = n2530 & gb_on;
  assign n2533 = $signed(savestate_number) * $signed(32'b00000000000000100000000000000000); // smul
  assign n2535 = 32'b00000000000000000000000000000000 + n2533;
  assign n2537 = $signed(savestate_number) * $signed(32'b00000000000000100000000000000000); // smul
  assign n2539 = 32'b00000000000000000000000000000000 + n2537;
  assign n2540 = ~rewind_enabled;
  assign n2541 = rewind_on & n2540;
  assign n2542 = {5'b0, timer_rewind};  // uext
  assign n2544 = n2542 == 32'b00000101111101011110000100000000;
  assign n2545 = n2544 & rewind_enabled;
  assign n2546 = {26'b0, savestatepos};  // uext
  assign n2548 = $signed(n2546) * $signed(32'b00000000000000100000000000000000); // smul
  assign n2550 = 32'b00000000000000000000000000000000 + n2548;
  assign n2551 = {25'b0, savestatecount};  // uext
  assign n2553 = $signed(n2551) < $signed(32'b00000000000000000000000001000000);
  assign n2554 = {25'b0, savestatecount};  // uext
  assign n2556 = n2554 + 32'b00000000000000000000000000000001;
  assign n2557 = n2556[6:0];  // trunc
  assign n2558 = n2553 ? n2557 : savestatecount;
  assign n2559 = {26'b0, savestatepos};  // uext
  assign n2561 = $signed(n2559) < $signed(32'b00000000000000000000000000111111);
  assign n2562 = {26'b0, savestatepos};  // uext
  assign n2564 = n2562 + 32'b00000000000000000000000000000001;
  assign n2565 = n2564[5:0];  // trunc
  assign n2567 = n2561 ? n2565 : 6'b000000;
  assign n2568 = {6'b0, rewind_slow};  // uext
  assign n2570 = n2568 == 32'b00000010111110101111000010000000;
  assign n2571 = n2570 & rewind_enabled;
  assign n2572 = {25'b0, savestatecount};  // uext
  assign n2574 = $signed(n2572) > $signed(32'b00000000000000000000000000000001);
  assign n2575 = {25'b0, savestatecount};  // uext
  assign n2577 = n2575 - 32'b00000000000000000000000000000001;
  assign n2578 = n2577[6:0];  // trunc
  assign n2579 = {26'b0, savestatepos};  // uext
  assign n2581 = $signed(n2579) > $signed(32'b00000000000000000000000000000000);
  assign n2582 = {26'b0, savestatepos};  // uext
  assign n2584 = n2582 - 32'b00000000000000000000000000000001;
  assign n2585 = n2584[5:0];  // trunc
  assign n2587 = n2581 ? n2585 : 6'b111111;
  assign n2590 = n2574 ? 1'b1 : 1'b0;
  assign n2591 = n2611 ? n2578 : savestatecount;
  assign n2592 = n2612 ? n2587 : savestatepos;
  assign n2593 = {26'b0, savestatepos};  // uext
  assign n2595 = $signed(n2593) * $signed(32'b00000000000000100000000000000000); // smul
  assign n2597 = 32'b00000000000000000000000000000000 + n2595;
  assign n2600 = rewind_load_next ? 1'b1 : 1'b0;
  assign n2601 = rewind_load_next ? n2597 : n2715;
  assign n2603 = rewind_load_next ? 2'b00 : n2521;
  assign n2605 = n2571 ? 1'b0 : n2600;
  assign n2606 = n2571 ? n2715 : n2601;
  assign n2608 = n2571 ? n2590 : 1'b0;
  assign n2610 = n2571 ? 26'b00000000000000000000000000 : n2502;
  assign n2611 = n2574 & n2571;
  assign n2612 = n2574 & n2571;
  assign n2613 = n2571 ? n2521 : n2603;
  assign n2616 = n2545 ? 1'b1 : 1'b0;
  assign n2618 = n2545 ? 1'b0 : n2605;
  assign n2619 = n2545 ? n2550 : n2606;
  assign n2621 = n2545 ? 1'b0 : n2608;
  assign n2623 = n2545 ? 27'b000000000000000000000000000 : n2512;
  assign n2624 = n2545 ? n2502 : n2610;
  assign n2625 = n2545 ? n2558 : n2591;
  assign n2626 = n2545 ? n2567 : n2592;
  assign n2627 = n2545 ? n2521 : n2613;
  assign n2629 = n2541 ? 1'b1 : n2616;
  assign n2631 = n2541 ? 1'b0 : n2618;
  assign n2633 = n2541 ? 32'b00000000000000000000000000000000 : n2619;
  assign n2635 = n2541 ? 1'b1 : n2491;
  assign n2637 = n2541 ? 1'b0 : n2621;
  assign n2639 = n2541 ? 27'b000000000000000000000000000 : n2623;
  assign n2640 = n2541 ? n2502 : n2624;
  assign n2642 = n2541 ? 7'b0000001 : n2625;
  assign n2644 = n2541 ? 6'b000001 : n2626;
  assign n2645 = n2541 ? n2521 : n2627;
  assign n2647 = load_buffer ? 1'b0 : n2629;
  assign n2649 = load_buffer ? 1'b1 : n2631;
  assign n2650 = load_buffer ? n2539 : n2633;
  assign n2652 = load_buffer ? 1'b0 : n2486;
  assign n2653 = load_buffer ? n2491 : n2635;
  assign n2655 = load_buffer ? 1'b0 : n2637;
  assign n2656 = load_buffer ? n2512 : n2639;
  assign n2657 = load_buffer ? n2502 : n2640;
  assign n2658 = load_buffer ? savestatecount : n2642;
  assign n2659 = load_buffer ? savestatepos : n2644;
  assign n2660 = load_buffer ? n2521 : n2645;
  assign n2662 = save_buffer ? 1'b1 : n2647;
  assign n2664 = save_buffer ? 1'b0 : n2649;
  assign n2665 = save_buffer ? n2535 : n2650;
  assign n2667 = n2684 ? 1'b0 : n2482;
  assign n2668 = save_buffer ? n2486 : n2652;
  assign n2669 = save_buffer ? n2491 : n2653;
  assign n2671 = save_buffer ? 1'b0 : n2655;
  assign n2672 = save_buffer ? n2512 : n2656;
  assign n2673 = save_buffer ? n2502 : n2657;
  assign n2674 = save_buffer ? savestatecount : n2658;
  assign n2675 = save_buffer ? savestatepos : n2659;
  assign n2676 = save_buffer ? n2521 : n2660;
  assign n2678 = n2531 ? n2662 : 1'b0;
  assign n2681 = n2531 ? n2664 : 1'b0;
  assign n2684 = save_buffer & n2531;
  assign n2685 = n2531 ? n2668 : n2486;
  assign n2686 = n2531 ? n2669 : n2491;
  assign n2688 = n2531 ? n2671 : 1'b0;
  assign n2690 = n2531 ? n2672 : n2512;
  assign n2691 = n2531 ? n2673 : n2502;
  assign n2694 = n2531 ? n2676 : n2521;
  always @(posedge clk100)
    n2711 <= n2528;
  initial
    n2711 = 1'b0;
  always @(posedge clk100)
    n2712 <= n2678;
  initial
    n2712 = 1'b0;
  always @(posedge clk100)
    n2713 <= n2681;
  initial
    n2713 = 1'b0;
  assign n2714 = n2531 ? n2665 : n2715;
  always @(posedge clk100)
    n2715 <= n2714;
  always @(posedge clk100)
    n2716 <= save;
  initial
    n2716 = 1'b0;
  always @(posedge clk100)
    n2717 <= load;
  initial
    n2717 = 1'b0;
  always @(posedge clk100)
    n2718 <= n2667;
  initial
    n2718 = 1'b0;
  always @(posedge clk100)
    n2719 <= n2685;
  initial
    n2719 = 1'b0;
  always @(posedge clk100)
    n2720 <= n2686;
  initial
    n2720 = 1'b0;
  always @(posedge clk100)
    n2721 <= n2688;
  initial
    n2721 = 1'b0;
  always @(posedge clk100)
    n2722 <= n2690;
  initial
    n2722 = 27'b000000000000000000000000000;
  always @(posedge clk100)
    n2723 <= n2691;
  initial
    n2723 = 26'b00000000000000000000000000;
  assign n2724 = n2531 ? n2674 : savestatecount;
  always @(posedge clk100)
    n2725 <= n2724;
  initial
    n2725 = 7'b0000000;
  assign n2726 = n2531 ? n2675 : savestatepos;
  always @(posedge clk100)
    n2727 <= n2726;
  initial
    n2727 = 6'b000000;
  always @(posedge clk100)
    n2728 <= n2694;
  initial
    n2728 = 2'b00;
  initial n2715 = 0;
endmodule
