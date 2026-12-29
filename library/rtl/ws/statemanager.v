// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_statemanager
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  rewind_on,
   input  rewind_active,
   input  [31:0] savestate_number,
   input  save,
   input  load,
   output sleep_rewind,
   input  vsync,
   input  system_idle,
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
  wire [24:0] timer_rewind;
  wire [23:0] rewind_slow;
  wire [5:0] savestatecount;
  wire [4:0] savestatepos;
  wire [1:0] vsync_counter;
  wire vsync_1;
  wire n19286;
  wire n19287;
  wire n19289;
  wire n19290;
  wire n19291;
  wire n19293;
  wire n19294;
  wire n19295;
  wire n19297;
  wire n19298;
  wire [31:0] n19299;
  wire n19301;
  wire [31:0] n19302;
  wire [31:0] n19304;
  wire [23:0] n19305;
  wire [23:0] n19306;
  wire [23:0] n19308;
  wire [31:0] n19309;
  wire n19311;
  wire [31:0] n19312;
  wire [31:0] n19314;
  wire [24:0] n19315;
  wire [24:0] n19316;
  wire [24:0] n19318;
  wire [31:0] n19319;
  wire n19321;
  wire n19322;
  wire n19323;
  wire n19324;
  wire [31:0] n19325;
  wire [31:0] n19327;
  wire [1:0] n19328;
  wire [1:0] n19329;
  wire [31:0] n19330;
  wire n19332;
  wire n19333;
  wire n19334;
  wire n19335;
  wire n19336;
  wire n19339;
  wire n19341;
  wire n19342;
  wire n19343;
  wire [31:0] n19345;
  wire [31:0] n19347;
  wire [31:0] n19349;
  wire [31:0] n19351;
  wire n19352;
  wire n19353;
  wire [31:0] n19354;
  wire n19356;
  wire n19357;
  wire [31:0] n19358;
  wire [31:0] n19360;
  wire [31:0] n19362;
  wire [31:0] n19363;
  wire n19365;
  wire [31:0] n19366;
  wire [31:0] n19368;
  wire [5:0] n19369;
  wire [5:0] n19370;
  wire [31:0] n19371;
  wire n19373;
  wire [31:0] n19374;
  wire [31:0] n19376;
  wire [4:0] n19377;
  wire [4:0] n19379;
  wire [31:0] n19380;
  wire n19382;
  wire n19383;
  wire [31:0] n19384;
  wire n19386;
  wire [31:0] n19387;
  wire [31:0] n19389;
  wire [5:0] n19390;
  wire [31:0] n19391;
  wire n19393;
  wire [31:0] n19394;
  wire [31:0] n19396;
  wire [4:0] n19397;
  wire [4:0] n19399;
  wire n19402;
  wire [31:0] n19405;
  wire [31:0] n19407;
  wire [31:0] n19409;
  wire n19412;
  wire [31:0] n19413;
  wire [1:0] n19415;
  wire n19417;
  wire [31:0] n19418;
  wire n19420;
  wire [23:0] n19422;
  wire n19423;
  wire [5:0] n19424;
  wire n19425;
  wire [4:0] n19426;
  wire [1:0] n19427;
  wire n19430;
  wire n19432;
  wire [31:0] n19433;
  wire n19435;
  wire [24:0] n19437;
  wire [23:0] n19438;
  wire [5:0] n19439;
  wire [4:0] n19440;
  wire [1:0] n19441;
  wire n19443;
  wire n19445;
  wire [31:0] n19447;
  wire n19449;
  wire n19451;
  wire [24:0] n19453;
  wire [23:0] n19454;
  wire [5:0] n19456;
  wire [4:0] n19458;
  wire [1:0] n19459;
  wire n19461;
  wire n19463;
  wire [31:0] n19464;
  wire n19466;
  wire n19467;
  wire n19469;
  wire [24:0] n19470;
  wire [23:0] n19471;
  wire [5:0] n19472;
  wire [4:0] n19473;
  wire [1:0] n19474;
  wire n19476;
  wire n19478;
  wire [31:0] n19479;
  wire n19482;
  wire n19483;
  wire n19485;
  wire [24:0] n19486;
  wire [23:0] n19487;
  wire [5:0] n19488;
  wire [4:0] n19489;
  wire [1:0] n19490;
  wire n19492;
  wire n19495;
  wire n19498;
  wire n19499;
  wire n19500;
  wire n19501;
  wire n19503;
  wire [24:0] n19505;
  wire [23:0] n19506;
  wire [1:0] n19509;
  wire n19513;
  wire n19523;
  wire n19525;
  wire n19562;
  reg n19563;
  wire n19564;
  reg n19565;
  wire n19566;
  reg n19567;
  wire [31:0] n19568;
  reg [31:0] n19569;
  wire n19570;
  reg n19571;
  wire n19572;
  reg n19573;
  wire n19574;
  reg n19575;
  wire n19576;
  reg n19577;
  wire n19578;
  reg n19579;
  wire n19580;
  reg n19581;
  wire [24:0] n19582;
  reg [24:0] n19583;
  wire [23:0] n19584;
  reg [23:0] n19585;
  wire [5:0] n19586;
  reg [5:0] n19587;
  wire [4:0] n19588;
  reg [4:0] n19589;
  wire [1:0] n19590;
  reg [1:0] n19591;
  wire n19592;
  reg n19593;
  assign sleep_rewind = n19563;
  assign request_savestate = n19565;
  assign request_loadstate = n19567;
  assign request_address = n19569;
  assign save_1 = n19571;
  assign load_1 = n19573;
  assign save_buffer = n19575;
  assign load_buffer = n19577;
  assign rewind_enabled = n19579;
  assign rewind_load_next = n19581;
  assign timer_rewind = n19583;
  assign rewind_slow = n19585;
  assign savestatecount = n19587;
  assign savestatepos = n19589;
  assign vsync_counter = n19591;
  assign vsync_1 = n19593;
  assign n19286 = ~save_1;
  assign n19287 = n19286 & save;
  assign n19289 = n19287 ? 1'b1 : save_buffer;
  assign n19290 = ~load_1;
  assign n19291 = n19290 & load;
  assign n19293 = n19291 ? 1'b1 : load_buffer;
  assign n19294 = ~rewind_on;
  assign n19295 = n19294 | reset;
  assign n19297 = n19295 ? 1'b0 : rewind_enabled;
  assign n19298 = ~rewind_active;
  assign n19299 = {8'b0, rewind_slow};  // uext
  assign n19301 = $signed(n19299) < $signed(32'b00000000100110001001011010000000);
  assign n19302 = {8'b0, rewind_slow};  // uext
  assign n19304 = n19302 + 32'b00000000000000000000000000000001;
  assign n19305 = n19304[23:0];  // trunc
  assign n19306 = n19301 ? n19305 : rewind_slow;
  assign n19308 = n19298 ? 24'b000000000000000000000000 : n19306;
  assign n19309 = {7'b0, timer_rewind};  // uext
  assign n19311 = $signed(n19309) < $signed(32'b00000001001100010010110100000000);
  assign n19312 = {7'b0, timer_rewind};  // uext
  assign n19314 = n19312 + 32'b00000000000000000000000000000001;
  assign n19315 = n19314[24:0];  // trunc
  assign n19316 = n19311 ? n19315 : timer_rewind;
  assign n19318 = rewind_active ? 25'b0000000000000000000000000 : n19316;
  assign n19319 = {30'b0, vsync_counter};  // uext
  assign n19321 = $signed(n19319) < $signed(32'b00000000000000000000000000000010);
  assign n19322 = vsync & n19321;
  assign n19323 = ~vsync_1;
  assign n19324 = n19323 & n19322;
  assign n19325 = {30'b0, vsync_counter};  // uext
  assign n19327 = n19325 + 32'b00000000000000000000000000000001;
  assign n19328 = n19327[1:0];  // trunc
  assign n19329 = n19324 ? n19328 : vsync_counter;
  assign n19330 = {30'b0, vsync_counter};  // uext
  assign n19332 = n19330 == 32'b00000000000000000000000000000010;
  assign n19333 = rewind_active & n19332;
  assign n19334 = system_idle & n19333;
  assign n19335 = ~ce;
  assign n19336 = n19335 & n19334;
  assign n19339 = n19336 ? 1'b1 : 1'b0;
  assign n19341 = ~reset;
  assign n19342 = ~request_busy;
  assign n19343 = n19342 & n19341;
  assign n19345 = $signed(savestate_number) * $signed(32'b00000000000001000000000000000000); // smul
  assign n19347 = 32'b00000011100000000000000000000000 + n19345;
  assign n19349 = $signed(savestate_number) * $signed(32'b00000000000001000000000000000000); // smul
  assign n19351 = 32'b00000011100000000000000000000000 + n19349;
  assign n19352 = ~rewind_enabled;
  assign n19353 = rewind_on & n19352;
  assign n19354 = {7'b0, timer_rewind};  // uext
  assign n19356 = n19354 == 32'b00000001001100010010110100000000;
  assign n19357 = n19356 & rewind_enabled;
  assign n19358 = {27'b0, savestatepos};  // uext
  assign n19360 = $signed(n19358) * $signed(32'b00000000000001000000000000000000); // smul
  assign n19362 = 32'b00000010000000000000000000000000 + n19360;
  assign n19363 = {26'b0, savestatecount};  // uext
  assign n19365 = $signed(n19363) < $signed(32'b00000000000000000000000000100000);
  assign n19366 = {26'b0, savestatecount};  // uext
  assign n19368 = n19366 + 32'b00000000000000000000000000000001;
  assign n19369 = n19368[5:0];  // trunc
  assign n19370 = n19365 ? n19369 : savestatecount;
  assign n19371 = {27'b0, savestatepos};  // uext
  assign n19373 = $signed(n19371) < $signed(32'b00000000000000000000000000011111);
  assign n19374 = {27'b0, savestatepos};  // uext
  assign n19376 = n19374 + 32'b00000000000000000000000000000001;
  assign n19377 = n19376[4:0];  // trunc
  assign n19379 = n19373 ? n19377 : 5'b00000;
  assign n19380 = {8'b0, rewind_slow};  // uext
  assign n19382 = n19380 == 32'b00000000100110001001011010000000;
  assign n19383 = n19382 & rewind_enabled;
  assign n19384 = {26'b0, savestatecount};  // uext
  assign n19386 = $signed(n19384) > $signed(32'b00000000000000000000000000000001);
  assign n19387 = {26'b0, savestatecount};  // uext
  assign n19389 = n19387 - 32'b00000000000000000000000000000001;
  assign n19390 = n19389[5:0];  // trunc
  assign n19391 = {27'b0, savestatepos};  // uext
  assign n19393 = $signed(n19391) > $signed(32'b00000000000000000000000000000000);
  assign n19394 = {27'b0, savestatepos};  // uext
  assign n19396 = n19394 - 32'b00000000000000000000000000000001;
  assign n19397 = n19396[4:0];  // trunc
  assign n19399 = n19393 ? n19397 : 5'b11111;
  assign n19402 = n19386 ? 1'b1 : 1'b0;
  assign n19405 = {27'b0, savestatepos};  // uext
  assign n19407 = $signed(n19405) * $signed(32'b00000000000001000000000000000000); // smul
  assign n19409 = 32'b00000010000000000000000000000000 + n19407;
  assign n19412 = rewind_load_next ? 1'b1 : 1'b0;
  assign n19413 = rewind_load_next ? n19409 : n19569;
  assign n19415 = rewind_load_next ? 2'b00 : n19329;
  assign n19417 = n19383 ? 1'b0 : n19412;
  assign n19418 = n19383 ? n19569 : n19413;
  assign n19420 = n19383 ? n19402 : 1'b0;
  assign n19422 = n19383 ? 24'b000000000000000000000000 : n19308;
  assign n19423 = n19386 & n19383;
  assign n19424 = n19423 ? n19390 : savestatecount;
  assign n19425 = n19386 & n19383;
  assign n19426 = n19425 ? n19399 : savestatepos;
  assign n19427 = n19383 ? n19329 : n19415;
  assign n19430 = n19357 ? 1'b1 : 1'b0;
  assign n19432 = n19357 ? 1'b0 : n19417;
  assign n19433 = n19357 ? n19362 : n19418;
  assign n19435 = n19357 ? 1'b0 : n19420;
  assign n19437 = n19357 ? 25'b0000000000000000000000000 : n19318;
  assign n19438 = n19357 ? n19308 : n19422;
  assign n19439 = n19357 ? n19370 : n19424;
  assign n19440 = n19357 ? n19379 : n19426;
  assign n19441 = n19357 ? n19329 : n19427;
  assign n19443 = n19353 ? 1'b1 : n19430;
  assign n19445 = n19353 ? 1'b0 : n19432;
  assign n19447 = n19353 ? 32'b00000010000000000000000000000000 : n19433;
  assign n19449 = n19353 ? 1'b1 : n19297;
  assign n19451 = n19353 ? 1'b0 : n19435;
  assign n19453 = n19353 ? 25'b0000000000000000000000000 : n19437;
  assign n19454 = n19353 ? n19308 : n19438;
  assign n19456 = n19353 ? 6'b000001 : n19439;
  assign n19458 = n19353 ? 5'b00001 : n19440;
  assign n19459 = n19353 ? n19329 : n19441;
  assign n19461 = load_buffer ? 1'b0 : n19443;
  assign n19463 = load_buffer ? 1'b1 : n19445;
  assign n19464 = load_buffer ? n19351 : n19447;
  assign n19466 = load_buffer ? 1'b0 : n19293;
  assign n19467 = load_buffer ? n19297 : n19449;
  assign n19469 = load_buffer ? 1'b0 : n19451;
  assign n19470 = load_buffer ? n19318 : n19453;
  assign n19471 = load_buffer ? n19308 : n19454;
  assign n19472 = load_buffer ? savestatecount : n19456;
  assign n19473 = load_buffer ? savestatepos : n19458;
  assign n19474 = load_buffer ? n19329 : n19459;
  assign n19476 = save_buffer ? 1'b1 : n19461;
  assign n19478 = save_buffer ? 1'b0 : n19463;
  assign n19479 = save_buffer ? n19347 : n19464;
  assign n19482 = save_buffer ? n19293 : n19466;
  assign n19483 = save_buffer ? n19297 : n19467;
  assign n19485 = save_buffer ? 1'b0 : n19469;
  assign n19486 = save_buffer ? n19318 : n19470;
  assign n19487 = save_buffer ? n19308 : n19471;
  assign n19488 = save_buffer ? savestatecount : n19472;
  assign n19489 = save_buffer ? savestatepos : n19473;
  assign n19490 = save_buffer ? n19329 : n19474;
  assign n19492 = n19343 ? n19476 : 1'b0;
  assign n19495 = n19343 ? n19478 : 1'b0;
  assign n19498 = save_buffer & n19343;
  assign n19499 = n19498 ? 1'b0 : n19289;
  assign n19500 = n19343 ? n19482 : n19293;
  assign n19501 = n19343 ? n19483 : n19297;
  assign n19503 = n19343 ? n19485 : 1'b0;
  assign n19505 = n19343 ? n19486 : n19318;
  assign n19506 = n19343 ? n19487 : n19308;
  assign n19509 = n19343 ? n19490 : n19329;
  assign n19513 = n19343 & ws_step;
  assign n19523 = n19343 & ws_step;
  assign n19525 = n19343 & ws_step;
  assign n19562 = ws_step ? n19339 : n19563;
  always @(posedge clk)
    n19563 <= n19562;
  initial
    n19563 = 1'b0;
  assign n19564 = ws_step ? n19492 : n19565;
  always @(posedge clk)
    n19565 <= n19564;
  initial
    n19565 = 1'b0;
  assign n19566 = ws_step ? n19495 : n19567;
  always @(posedge clk)
    n19567 <= n19566;
  initial
    n19567 = 1'b0;
  assign n19568 = n19513 ? n19479 : n19569;
  always @(posedge clk)
    n19569 <= n19568;
  assign n19570 = ws_step ? save : save_1;
  always @(posedge clk)
    n19571 <= n19570;
  initial
    n19571 = 1'b0;
  assign n19572 = ws_step ? load : load_1;
  always @(posedge clk)
    n19573 <= n19572;
  initial
    n19573 = 1'b0;
  assign n19574 = ws_step ? n19499 : save_buffer;
  always @(posedge clk)
    n19575 <= n19574;
  initial
    n19575 = 1'b0;
  assign n19576 = ws_step ? n19500 : load_buffer;
  always @(posedge clk)
    n19577 <= n19576;
  initial
    n19577 = 1'b0;
  assign n19578 = ws_step ? n19501 : rewind_enabled;
  always @(posedge clk)
    n19579 <= n19578;
  initial
    n19579 = 1'b0;
  assign n19580 = ws_step ? n19503 : rewind_load_next;
  always @(posedge clk)
    n19581 <= n19580;
  initial
    n19581 = 1'b0;
  assign n19582 = ws_step ? n19505 : timer_rewind;
  always @(posedge clk)
    n19583 <= n19582;
  initial
    n19583 = 25'b0000000000000000000000000;
  assign n19584 = ws_step ? n19506 : rewind_slow;
  always @(posedge clk)
    n19585 <= n19584;
  initial
    n19585 = 24'b000000000000000000000000;
  assign n19586 = n19523 ? n19488 : savestatecount;
  always @(posedge clk)
    n19587 <= n19586;
  initial
    n19587 = 6'b000000;
  assign n19588 = n19525 ? n19489 : savestatepos;
  always @(posedge clk)
    n19589 <= n19588;
  initial
    n19589 = 5'b00000;
  assign n19590 = ws_step ? n19509 : vsync_counter;
  always @(posedge clk)
    n19591 <= n19590;
  initial
    n19591 = 2'b00;
  assign n19592 = ws_step ? vsync : vsync_1;
  always @(posedge clk)
    n19593 <= n19592;
endmodule
