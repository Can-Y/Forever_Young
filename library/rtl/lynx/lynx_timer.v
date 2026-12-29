// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_timer
  (input  clk,
   input  ce,
   input  reset,
   input  fastforward,
   input  turbo,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  irq_serial,
   output irq_out,
   output irq_clr,
   output displayline,
   output frameend,
   output serialnewtx,
   output countup7,
   output [63:0] debugout,
   output [15:0] debugout16,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [79:0] reg_wired_or;
  wire [7:0] reg_intrst;
  wire [7:0] reg_intset;
  wire reg_intrst_written;
  wire reg_intset_written;
  wire [7:0] timerticks;
  wire [7:0] irq_single;
  wire [7:0] irq_status;
  wire [7:0] newstatus;
  wire [7:0] irq_onbits;
  wire [575:0] ss_wired_or;
  wire [7:0] ss_irq;
  wire [7:0] ss_irq_back;
  wire [63:0] \iss_irq.bus_dout ;
  wire [7:0] \ireg_intrst.bus_dout ;
  wire [7:0] \ireg_intrst.dout ;
  wire [7:0] \ireg_intset.bus_dout ;
  wire [7:0] \ireg_intset.dout ;
  wire n371;
  wire n372;
  wire n373;
  wire [7:0] n377;
  wire [7:0] n378;
  wire [7:0] n379;
  wire [7:0] n380;
  wire [7:0] n381;
  wire [7:0] n382;
  wire [7:0] n383;
  wire [7:0] n384;
  wire [7:0] n385;
  wire [7:0] n386;
  wire [7:0] n387;
  wire [7:0] n388;
  wire [7:0] n389;
  wire [7:0] n390;
  wire [7:0] n391;
  wire [7:0] n392;
  wire [7:0] n393;
  wire [7:0] n394;
  wire [7:0] n395;
  wire [63:0] n400;
  wire [63:0] n401;
  wire [63:0] n402;
  wire [63:0] n403;
  wire [63:0] n404;
  wire [63:0] n405;
  wire [63:0] n406;
  wire [63:0] n407;
  wire [63:0] n408;
  wire [63:0] n409;
  wire [63:0] n410;
  wire [63:0] n411;
  wire [63:0] n412;
  wire [63:0] n413;
  wire [63:0] n414;
  wire [63:0] n415;
  wire [63:0] n416;
  wire [7:0] \itimer_module0.regbus_dout ;
  wire \itimer_module0.tick ;
  wire \itimer_module0.irq_out ;
  wire \itimer_module0.irq_onbit ;
  wire [7:0] \itimer_module0.debugout ;
  wire [15:0] \itimer_module0.debugout_pre ;
  wire [63:0] \itimer_module0.ssbus_dout ;
  localparam n419 = 1'b0;
  wire [7:0] \itimer_module1.regbus_dout ;
  wire \itimer_module1.tick ;
  wire \itimer_module1.irq_out ;
  wire \itimer_module1.irq_onbit ;
  wire [7:0] \itimer_module1.debugout ;
  wire [15:0] \itimer_module1.debugout_pre ;
  wire [63:0] \itimer_module1.ssbus_dout ;
  localparam n427 = 1'b0;
  wire [7:0] \itimer_module2.regbus_dout ;
  wire \itimer_module2.tick ;
  wire \itimer_module2.irq_out ;
  wire \itimer_module2.irq_onbit ;
  wire [7:0] \itimer_module2.debugout ;
  wire [15:0] \itimer_module2.debugout_pre ;
  wire [63:0] \itimer_module2.ssbus_dout ;
  wire n434;
  wire [7:0] \itimer_module3.regbus_dout ;
  wire \itimer_module3.tick ;
  wire \itimer_module3.irq_out ;
  wire \itimer_module3.irq_onbit ;
  wire [7:0] \itimer_module3.debugout ;
  wire [15:0] \itimer_module3.debugout_pre ;
  wire [63:0] \itimer_module3.ssbus_dout ;
  wire n441;
  wire [7:0] \itimer_module4.regbus_dout ;
  wire \itimer_module4.tick ;
  wire \itimer_module4.irq_out ;
  wire \itimer_module4.irq_onbit ;
  wire [7:0] \itimer_module4.debugout ;
  wire [15:0] \itimer_module4.debugout_pre ;
  wire [63:0] \itimer_module4.ssbus_dout ;
  wire n448;
  wire n453;
  wire n454;
  wire [7:0] \itimer_module5.regbus_dout ;
  wire \itimer_module5.tick ;
  wire \itimer_module5.irq_out ;
  wire \itimer_module5.irq_onbit ;
  wire [7:0] \itimer_module5.debugout ;
  wire [15:0] \itimer_module5.debugout_pre ;
  wire [63:0] \itimer_module5.ssbus_dout ;
  wire n456;
  wire [7:0] \itimer_module6.regbus_dout ;
  wire \itimer_module6.tick ;
  wire \itimer_module6.irq_out ;
  wire \itimer_module6.irq_onbit ;
  wire [7:0] \itimer_module6.debugout ;
  wire [15:0] \itimer_module6.debugout_pre ;
  wire [63:0] \itimer_module6.ssbus_dout ;
  localparam n463 = 1'b0;
  wire [7:0] \itimer_module7.regbus_dout ;
  wire \itimer_module7.tick ;
  wire \itimer_module7.irq_out ;
  wire \itimer_module7.irq_onbit ;
  wire [7:0] \itimer_module7.debugout ;
  wire [15:0] \itimer_module7.debugout_pre ;
  wire [63:0] \itimer_module7.ssbus_dout ;
  wire n470;
  wire [7:0] n476;
  wire [7:0] n477;
  wire [7:0] n480;
  wire n482;
  wire n483;
  wire n485;
  wire n486;
  wire [7:0] n488;
  wire n490;
  wire n491;
  wire n492;
  wire n494;
  wire [7:0] n498;
  wire [7:0] n499;
  wire [7:0] n500;
  wire [7:0] n501;
  wire [7:0] n502;
  wire [7:0] n503;
  wire [7:0] n504;
  wire [7:0] n505;
  wire [79:0] n508;
  wire [7:0] n509;
  wire [7:0] n510;
  wire [7:0] n511;
  wire [575:0] n512;
  wire [63:0] n513;
  reg [7:0] n514;
  assign regbus_dout = n395; //(module output)
  assign irq_out = n483; //(module output)
  assign irq_clr = reg_intrst_written; //(module output)
  assign displayline = n371; //(module output)
  assign frameend = n372; //(module output)
  assign serialnewtx = n373; //(module output)
  assign countup7 = n494; //(module output)
  assign debugout = n513; //(module output)
  assign debugout16 = \itimer_module0.debugout_pre ; //(module output)
  assign ssbus_dout = n416; //(module output)
  // timer:51
  assign reg_wired_or = n508;
  // timer:53
  assign reg_intrst = \ireg_intrst.dout ;
  // timer:54
  assign reg_intset = \ireg_intset.dout ;
  // timer:60
  assign timerticks = n509;
  // timer:61
  assign irq_single = n510;
  // timer:63
  assign irq_status = n514;
  // timer:64
  assign newstatus = n477;
  // timer:65
  assign irq_onbits = n511;
  // timer:69
  assign ss_wired_or = n512;
  // timer:72
  assign ss_irq_back = irq_status;
  // timer:76
  lynx_ereg_ss_0_ddf1195bd4 iss_irq (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_irq_back),
    .bus_dout(\iss_irq.bus_dout ),
    .dout(ss_irq));
  // timer:78
  lynx_ereg_0_e99c6f2f87 ireg_intrst (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(irq_status),
    .bus_dout(\ireg_intrst.bus_dout ),
    .dout(\ireg_intrst.dout ),
    .written(reg_intrst_written));
  // timer:79
  lynx_ereg_0_0292df7a7c ireg_intset (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(irq_status),
    .bus_dout(\ireg_intset.bus_dout ),
    .dout(\ireg_intset.dout ),
    .written(reg_intset_written));
  // timer:81
  assign n371 = timerticks[7];
  // timer:82
  assign n372 = timerticks[5];
  // timer:83
  assign n373 = timerticks[3];
  // timer:88
  assign n377 = reg_wired_or[79:72];
  // timer:90
  assign n378 = reg_wired_or[71:64];
  // timer:90
  assign n379 = n377 | n378;
  // timer:90
  assign n380 = reg_wired_or[63:56];
  // timer:90
  assign n381 = n379 | n380;
  // timer:90
  assign n382 = reg_wired_or[55:48];
  // timer:90
  assign n383 = n381 | n382;
  // timer:90
  assign n384 = reg_wired_or[47:40];
  // timer:90
  assign n385 = n383 | n384;
  // timer:90
  assign n386 = reg_wired_or[39:32];
  // timer:90
  assign n387 = n385 | n386;
  // timer:90
  assign n388 = reg_wired_or[31:24];
  // timer:90
  assign n389 = n387 | n388;
  // timer:90
  assign n390 = reg_wired_or[23:16];
  // timer:90
  assign n391 = n389 | n390;
  // timer:90
  assign n392 = reg_wired_or[15:8];
  // timer:90
  assign n393 = n391 | n392;
  // timer:90
  assign n394 = reg_wired_or[7:0];
  // timer:90
  assign n395 = n393 | n394;
  // timer:98
  assign n400 = ss_wired_or[575:512];
  // timer:100
  assign n401 = ss_wired_or[511:448];
  // timer:100
  assign n402 = n400 | n401;
  // timer:100
  assign n403 = ss_wired_or[447:384];
  // timer:100
  assign n404 = n402 | n403;
  // timer:100
  assign n405 = ss_wired_or[383:320];
  // timer:100
  assign n406 = n404 | n405;
  // timer:100
  assign n407 = ss_wired_or[319:256];
  // timer:100
  assign n408 = n406 | n407;
  // timer:100
  assign n409 = ss_wired_or[255:192];
  // timer:100
  assign n410 = n408 | n409;
  // timer:100
  assign n411 = ss_wired_or[191:128];
  // timer:100
  assign n412 = n410 | n411;
  // timer:100
  assign n413 = ss_wired_or[127:64];
  // timer:100
  assign n414 = n412 | n413;
  // timer:100
  assign n415 = ss_wired_or[63:0];
  // timer:100
  assign n416 = n414 | n415;
  // timer:105
  lynx_timer_module_0_96dc6172e6 itimer_module0 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .fastforward(fastforward),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(1'b0),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\itimer_module0.regbus_dout ),
    .tick(\itimer_module0.tick ),
    .irq_out(\itimer_module0.irq_out ),
    .irq_onbit(\itimer_module0.irq_onbit ),
    .debugout(\itimer_module0.debugout ),
    .debugout_pre(\itimer_module0.debugout_pre ),
    .ssbus_dout(\itimer_module0.ssbus_dout ));
  // timer:137
  lynx_timer_module_1_40d5a922e5 itimer_module1 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .fastforward(fastforward),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(1'b0),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\itimer_module1.regbus_dout ),
    .tick(\itimer_module1.tick ),
    .irq_out(\itimer_module1.irq_out ),
    .irq_onbit(\itimer_module1.irq_onbit ),
    .debugout(\itimer_module1.debugout ),
    .debugout_pre(),
    .ssbus_dout(\itimer_module1.ssbus_dout ));
  // timer:168
  lynx_timer_module_2_fa81b2f45b itimer_module2 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .fastforward(fastforward),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(n434),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\itimer_module2.regbus_dout ),
    .tick(\itimer_module2.tick ),
    .irq_out(\itimer_module2.irq_out ),
    .irq_onbit(\itimer_module2.irq_onbit ),
    .debugout(\itimer_module2.debugout ),
    .debugout_pre(),
    .ssbus_dout(\itimer_module2.ssbus_dout ));
  // timer:186
  assign n434 = timerticks[7];
  // timer:199
  lynx_timer_module_3_723a001074 itimer_module3 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .fastforward(fastforward),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(n441),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\itimer_module3.regbus_dout ),
    .tick(\itimer_module3.tick ),
    .irq_out(\itimer_module3.irq_out ),
    .irq_onbit(\itimer_module3.irq_onbit ),
    .debugout(\itimer_module3.debugout ),
    .debugout_pre(),
    .ssbus_dout(\itimer_module3.ssbus_dout ));
  // timer:217
  assign n441 = timerticks[6];
  // timer:230
  lynx_timer_module_4_dbcd0c1bc1 itimer_module4 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .fastforward(fastforward),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(n448),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\itimer_module4.regbus_dout ),
    .tick(\itimer_module4.tick ),
    .irq_out(),
    .irq_onbit(\itimer_module4.irq_onbit ),
    .debugout(\itimer_module4.debugout ),
    .debugout_pre(),
    .ssbus_dout(\itimer_module4.ssbus_dout ));
  // timer:248
  assign n448 = timerticks[5];
  // timer:261
  assign n453 = timerticks[3];
  // timer:261
  assign n454 = irq_serial & n453;
  // timer:264
  lynx_timer_module_5_ff6ad5724a itimer_module5 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .fastforward(fastforward),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(n456),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\itimer_module5.regbus_dout ),
    .tick(\itimer_module5.tick ),
    .irq_out(\itimer_module5.irq_out ),
    .irq_onbit(\itimer_module5.irq_onbit ),
    .debugout(\itimer_module5.debugout ),
    .debugout_pre(),
    .ssbus_dout(\itimer_module5.ssbus_dout ));
  // timer:282
  assign n456 = timerticks[4];
  // timer:295
  lynx_timer_module_6_c8e2e2c86f itimer_module6 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .fastforward(fastforward),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(1'b0),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\itimer_module6.regbus_dout ),
    .tick(\itimer_module6.tick ),
    .irq_out(\itimer_module6.irq_out ),
    .irq_onbit(\itimer_module6.irq_onbit ),
    .debugout(\itimer_module6.debugout ),
    .debugout_pre(),
    .ssbus_dout(\itimer_module6.ssbus_dout ));
  // timer:326
  lynx_timer_module_7_cdb75054ef itimer_module7 (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .fastforward(fastforward),
    .turbo(turbo),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup_in(n470),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\itimer_module7.regbus_dout ),
    .tick(\itimer_module7.tick ),
    .irq_out(\itimer_module7.irq_out ),
    .irq_onbit(\itimer_module7.irq_onbit ),
    .debugout(\itimer_module7.debugout ),
    .debugout_pre(),
    .ssbus_dout(\itimer_module7.ssbus_dout ));
  // timer:344
  assign n470 = timerticks[2];
  // timer:359
  assign n476 = ~reg_intrst;
  // timer:359
  assign n477 = irq_status & n476;
  // timer:361
  assign n480 = irq_single & 8'b11101111;
  // timer:361
  assign n482 = n480 != 8'b00000000;
  // timer:361
  assign n483 = n482 ? 1'b1 : n486;
  // timer:362
  assign n485 = irq_status[4];
  // timer:361
  assign n486 = n485 ? 1'b1 : n492;
  // timer:363
  assign n488 = newstatus & irq_onbits;
  // timer:363
  assign n490 = n488 != 8'b00000000;
  // timer:363
  assign n491 = n490 & reg_intrst_written;
  // timer:362
  assign n492 = n491 ? 1'b1 : 1'b0;
  // timer:367
  assign n494 = timerticks[0];
  // timer:378
  assign n498 = irq_status | irq_single;
  // timer:381
  assign n499 = newstatus | irq_single;
  // timer:380
  assign n500 = reg_intrst_written ? n499 : n498;
  // timer:385
  assign n501 = irq_status | reg_intset;
  // timer:385
  assign n502 = n501 | irq_single;
  // timer:384
  assign n503 = reg_intset_written ? n502 : n500;
  // timer:376
  assign n504 = ce ? n503 : irq_status;
  // timer:372
  assign n505 = reset ? ss_irq : n504;
  // timer:51
  assign n508 = {\itimer_module0.regbus_dout , \itimer_module1.regbus_dout , \itimer_module2.regbus_dout , \itimer_module3.regbus_dout , \itimer_module4.regbus_dout , \itimer_module5.regbus_dout , \itimer_module6.regbus_dout , \itimer_module7.regbus_dout , \ireg_intrst.bus_dout , \ireg_intset.bus_dout };
  // timer:60
  assign n509 = {\itimer_module0.tick , \itimer_module1.tick , \itimer_module2.tick , \itimer_module3.tick , \itimer_module4.tick , \itimer_module5.tick , \itimer_module6.tick , \itimer_module7.tick };
  // timer:61
  assign n510 = {\itimer_module7.irq_out , \itimer_module6.irq_out , \itimer_module5.irq_out , n454, \itimer_module3.irq_out , \itimer_module2.irq_out , \itimer_module1.irq_out , \itimer_module0.irq_out };
  // timer:65
  assign n511 = {\itimer_module7.irq_onbit , \itimer_module6.irq_onbit , \itimer_module5.irq_onbit , \itimer_module4.irq_onbit , \itimer_module3.irq_onbit , \itimer_module2.irq_onbit , \itimer_module1.irq_onbit , \itimer_module0.irq_onbit };
  // timer:69
  assign n512 = {\itimer_module0.ssbus_dout , \itimer_module1.ssbus_dout , \itimer_module2.ssbus_dout , \itimer_module3.ssbus_dout , \itimer_module4.ssbus_dout , \itimer_module5.ssbus_dout , \itimer_module6.ssbus_dout , \itimer_module7.ssbus_dout , \iss_irq.bus_dout };
  // timer:35
  assign n513 = {\itimer_module0.debugout , \itimer_module1.debugout , \itimer_module2.debugout , \itimer_module3.debugout , \itimer_module4.debugout , \itimer_module5.debugout , \itimer_module6.debugout , \itimer_module7.debugout };
  // timer:371
  always @(posedge clk)
    n514 <= n505;
endmodule
