// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_syncfifofallthrough_8_45_4
  (input  clk,
   input  ce,
   input  reset,
   input  [44:0] din,
   input  wr,
   output full,
   output nearfull,
   output [44:0] dout,
   input  rd,
   output empty);
  wire [2:0] wrcnt;
  wire [2:0] rdcnt;
  wire [2:0] fifocnt;
  wire full_wire;
  wire empty_wire;
  wire [2:0] n22409;
  wire n22410;
  wire n22411;
  wire n22414;
  wire n22415;
  wire n22420;
  wire n22421;
  wire n22422;
  wire n22423;
  wire [2:0] n22425;
  wire [2:0] n22426;
  wire n22427;
  wire n22428;
  wire [2:0] n22430;
  wire [2:0] n22431;
  wire [2:0] n22432;
  wire n22434;
  wire n22437;
  wire n22438;
  wire n22439;
  wire [2:0] n22446;
  wire [2:0] n22448;
  wire n22449;
  wire n22450;
  wire [2:0] n22452;
  wire [2:0] n22453;
  wire n22454;
  wire n22455;
  wire n22456;
  wire n22457;
  wire [2:0] n22458;
  wire n22459;
  wire [2:0] n22462;
  wire [2:0] n22464;
  wire [2:0] n22466;
  reg n22478;
  wire n22479;
  wire n22480;
  reg [2:0] n22483;
  reg [2:0] n22484;
  reg [2:0] n22485;
  wire [44:0] n22486; // mem_rd
  assign full = full_wire; //(module output)
  assign nearfull = n22478; //(module output)
  assign dout = n22486; //(module output)
  assign empty = empty_wire; //(module output)
  // SyncFifoFallThrough:39
  assign wrcnt = n22483;
  // SyncFifoFallThrough:40
  assign rdcnt = n22484;
  // SyncFifoFallThrough:42
  assign fifocnt = n22485;
  // SyncFifoFallThrough:44
  assign full_wire = n22411;
  // SyncFifoFallThrough:45
  assign empty_wire = n22415;
  // SyncFifoFallThrough:49
  assign n22409 = wrcnt + 3'b001;
  // SyncFifoFallThrough:49
  assign n22410 = rdcnt == n22409;
  // SyncFifoFallThrough:49
  assign n22411 = n22410 ? 1'b1 : 1'b0;
  // SyncFifoFallThrough:50
  assign n22414 = rdcnt == wrcnt;
  // SyncFifoFallThrough:50
  assign n22415 = n22414 ? 1'b1 : 1'b0;
  // SyncFifoFallThrough:60
  assign n22420 = ~full_wire;
  // SyncFifoFallThrough:60
  assign n22421 = n22420 & wr;
  // SyncFifoFallThrough:61
  assign n22422 = ~rd;
  // SyncFifoFallThrough:61
  assign n22423 = n22422 | empty_wire;
  // SyncFifoFallThrough:62
  assign n22425 = fifocnt + 3'b001;
  // SyncFifoFallThrough:61
  assign n22426 = n22423 ? n22425 : fifocnt;
  // SyncFifoFallThrough:64
  assign n22427 = ~empty_wire;
  // SyncFifoFallThrough:64
  assign n22428 = n22427 & rd;
  // SyncFifoFallThrough:65
  assign n22430 = fifocnt - 3'b001;
  // SyncFifoFallThrough:64
  assign n22431 = n22428 ? n22430 : fifocnt;
  // SyncFifoFallThrough:60
  assign n22432 = n22421 ? n22426 : n22431;
  // SyncFifoFallThrough:68
  assign n22434 = $unsigned(fifocnt) < $unsigned(3'b100);
  // SyncFifoFallThrough:68
  assign n22437 = n22434 ? 1'b0 : 1'b1;
  // SyncFifoFallThrough:74
  assign n22438 = ~full_wire;
  // SyncFifoFallThrough:74
  assign n22439 = n22438 & wr;
  // SyncFifoFallThrough:76
  assign n22446 = wrcnt + 3'b001;
  // SyncFifoFallThrough:59
  assign n22448 = n22456 ? n22446 : wrcnt;
  // SyncFifoFallThrough:79
  assign n22449 = ~empty_wire;
  // SyncFifoFallThrough:79
  assign n22450 = n22449 & rd;
  // SyncFifoFallThrough:80
  assign n22452 = rdcnt + 3'b001;
  // SyncFifoFallThrough:59
  assign n22453 = n22457 ? n22452 : rdcnt;
  // SyncFifoFallThrough:59
  assign n22454 = ce ? n22437 : n22478;
  // SyncFifoFallThrough:59
  assign n22455 = n22439 & ce;
  // SyncFifoFallThrough:59
  assign n22456 = n22439 & ce;
  // SyncFifoFallThrough:59
  assign n22457 = n22450 & ce;
  // SyncFifoFallThrough:59
  assign n22458 = ce ? n22432 : fifocnt;
  // SyncFifoFallThrough:55
  assign n22459 = reset ? n22478 : n22454;
  // SyncFifoFallThrough:55
  assign n22462 = reset ? 3'b000 : n22448;
  // SyncFifoFallThrough:55
  assign n22464 = reset ? 3'b000 : n22453;
  // SyncFifoFallThrough:55
  assign n22466 = reset ? 3'b000 : n22458;
  // SyncFifoFallThrough:54
  always @(posedge clk)
    n22478 <= n22459;
  // SyncFifoFallThrough:55
  assign n22479 = ~reset;
  // SyncFifoFallThrough:55
  assign n22480 = n22479 & n22455;
  // SyncFifoFallThrough:54
  always @(posedge clk)
    n22483 <= n22462;
  initial
    n22483 = 3'b000;
  // SyncFifoFallThrough:54
  always @(posedge clk)
    n22484 <= n22464;
  initial
    n22484 = 3'b000;
  // SyncFifoFallThrough:54
  always @(posedge clk)
    n22485 <= n22466;
  initial
    n22485 = 3'b000;
  // SyncFifoFallThrough:86
  (* ramstyle="logic" *) reg [44:0] memory[7:0] ; // memory
  assign n22486 = memory[rdcnt];
  always @(posedge clk)
    if (n22480)
      memory[wrcnt] <= din;
  // SyncFifoFallThrough:75
endmodule

module lynx_syncfifofallthrough_16_8_4
  (input  clk,
   input  ce,
   input  reset,
   input  [7:0] din,
   input  wr,
   output full,
   output nearfull,
   output [7:0] dout,
   input  rd,
   output empty);
  wire [3:0] wrcnt;
  wire [3:0] rdcnt;
  wire [3:0] fifocnt;
  wire full_wire;
  wire empty_wire;
  wire [3:0] n22321;
  wire n22322;
  wire n22323;
  wire n22326;
  wire n22327;
  wire n22332;
  wire n22333;
  wire n22334;
  wire n22335;
  wire [3:0] n22337;
  wire [3:0] n22338;
  wire n22339;
  wire n22340;
  wire [3:0] n22342;
  wire [3:0] n22343;
  wire [3:0] n22344;
  wire n22346;
  wire n22349;
  wire n22350;
  wire n22351;
  wire [3:0] n22358;
  wire [3:0] n22360;
  wire n22361;
  wire n22362;
  wire [3:0] n22364;
  wire [3:0] n22365;
  wire n22366;
  wire n22367;
  wire n22368;
  wire n22369;
  wire [3:0] n22370;
  wire n22371;
  wire [3:0] n22374;
  wire [3:0] n22376;
  wire [3:0] n22378;
  reg n22390;
  wire n22391;
  wire n22392;
  reg [3:0] n22395;
  reg [3:0] n22396;
  reg [3:0] n22397;
  wire [7:0] n22398; // mem_rd
  assign full = full_wire; //(module output)
  assign nearfull = n22390; //(module output)
  assign dout = n22398; //(module output)
  assign empty = empty_wire; //(module output)
  // SyncFifoFallThrough:39
  assign wrcnt = n22395;
  // SyncFifoFallThrough:40
  assign rdcnt = n22396;
  // SyncFifoFallThrough:42
  assign fifocnt = n22397;
  // SyncFifoFallThrough:44
  assign full_wire = n22323;
  // SyncFifoFallThrough:45
  assign empty_wire = n22327;
  // SyncFifoFallThrough:49
  assign n22321 = wrcnt + 4'b0001;
  // SyncFifoFallThrough:49
  assign n22322 = rdcnt == n22321;
  // SyncFifoFallThrough:49
  assign n22323 = n22322 ? 1'b1 : 1'b0;
  // SyncFifoFallThrough:50
  assign n22326 = rdcnt == wrcnt;
  // SyncFifoFallThrough:50
  assign n22327 = n22326 ? 1'b1 : 1'b0;
  // SyncFifoFallThrough:60
  assign n22332 = ~full_wire;
  // SyncFifoFallThrough:60
  assign n22333 = n22332 & wr;
  // SyncFifoFallThrough:61
  assign n22334 = ~rd;
  // SyncFifoFallThrough:61
  assign n22335 = n22334 | empty_wire;
  // SyncFifoFallThrough:62
  assign n22337 = fifocnt + 4'b0001;
  // SyncFifoFallThrough:61
  assign n22338 = n22335 ? n22337 : fifocnt;
  // SyncFifoFallThrough:64
  assign n22339 = ~empty_wire;
  // SyncFifoFallThrough:64
  assign n22340 = n22339 & rd;
  // SyncFifoFallThrough:65
  assign n22342 = fifocnt - 4'b0001;
  // SyncFifoFallThrough:64
  assign n22343 = n22340 ? n22342 : fifocnt;
  // SyncFifoFallThrough:60
  assign n22344 = n22333 ? n22338 : n22343;
  // SyncFifoFallThrough:68
  assign n22346 = $unsigned(fifocnt) < $unsigned(4'b0100);
  // SyncFifoFallThrough:68
  assign n22349 = n22346 ? 1'b0 : 1'b1;
  // SyncFifoFallThrough:74
  assign n22350 = ~full_wire;
  // SyncFifoFallThrough:74
  assign n22351 = n22350 & wr;
  // SyncFifoFallThrough:76
  assign n22358 = wrcnt + 4'b0001;
  // SyncFifoFallThrough:59
  assign n22360 = n22368 ? n22358 : wrcnt;
  // SyncFifoFallThrough:79
  assign n22361 = ~empty_wire;
  // SyncFifoFallThrough:79
  assign n22362 = n22361 & rd;
  // SyncFifoFallThrough:80
  assign n22364 = rdcnt + 4'b0001;
  // SyncFifoFallThrough:59
  assign n22365 = n22369 ? n22364 : rdcnt;
  // SyncFifoFallThrough:59
  assign n22366 = ce ? n22349 : n22390;
  // SyncFifoFallThrough:59
  assign n22367 = n22351 & ce;
  // SyncFifoFallThrough:59
  assign n22368 = n22351 & ce;
  // SyncFifoFallThrough:59
  assign n22369 = n22362 & ce;
  // SyncFifoFallThrough:59
  assign n22370 = ce ? n22344 : fifocnt;
  // SyncFifoFallThrough:55
  assign n22371 = reset ? n22390 : n22366;
  // SyncFifoFallThrough:55
  assign n22374 = reset ? 4'b0000 : n22360;
  // SyncFifoFallThrough:55
  assign n22376 = reset ? 4'b0000 : n22365;
  // SyncFifoFallThrough:55
  assign n22378 = reset ? 4'b0000 : n22370;
  // SyncFifoFallThrough:54
  always @(posedge clk)
    n22390 <= n22371;
  // SyncFifoFallThrough:55
  assign n22391 = ~reset;
  // SyncFifoFallThrough:55
  assign n22392 = n22391 & n22367;
  // SyncFifoFallThrough:54
  always @(posedge clk)
    n22395 <= n22374;
  initial
    n22395 = 4'b0000;
  // SyncFifoFallThrough:54
  always @(posedge clk)
    n22396 <= n22376;
  initial
    n22396 = 4'b0000;
  // SyncFifoFallThrough:54
  always @(posedge clk)
    n22397 <= n22378;
  initial
    n22397 = 4'b0000;
  // SyncFifoFallThrough:86
  (* ramstyle="logic" *) reg [7:0] memory[15:0] ; // memory
  assign n22398 = memory[rdcnt];
  always @(posedge clk)
    if (n22392)
      memory[wrcnt] <= din;
  // SyncFifoFallThrough:75
endmodule
