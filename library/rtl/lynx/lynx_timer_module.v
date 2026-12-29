// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_timer_module_7_cdb75054ef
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
   input  countup_in,
   output tick,
   output irq_out,
   output irq_onbit,
   output [7:0] debugout,
   output [15:0] debugout_pre,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_bkup;
  wire [7:0] reg_ctla;
  wire [7:0] reg_cnt;
  wire [7:0] reg_ctlb;
  wire reg_ctla_written;
  wire reg_cnt_written;
  wire reg_ctlb_written;
  wire [2:0] reg_ctla_written_delay;
  wire [7:0] reg_cnt_readback;
  wire [7:0] reg_ctlb_readback;
  wire [31:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire timer_enairq;
  wire [7:0] counter;
  wire [13:0] prescalecounter;
  wire [12:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire [26:0] ss_timer;
  wire [26:0] ss_timer_back;
  wire [63:0] \iss_timer.bus_dout ;
  wire [7:0] \ireg_bkup.bus_dout ;
  wire [7:0] \ireg_bkup.dout ;
  wire \ireg_bkup.written ;
  wire [7:0] \ireg_ctla.bus_dout ;
  wire [7:0] \ireg_ctla.dout ;
  wire [7:0] \ireg_cnt.bus_dout ;
  wire [7:0] \ireg_cnt.dout ;
  wire [7:0] \ireg_ctlb.bus_dout ;
  wire [7:0] \ireg_ctlb.dout ;
  wire [7:0] n11532;
  wire [7:0] n11533;
  wire [7:0] n11534;
  wire [7:0] n11535;
  wire [7:0] n11536;
  wire [7:0] n11537;
  wire [7:0] n11538;
  wire [3:0] n11540;
  wire [4:0] n11541;
  wire n11542;
  wire [5:0] n11543;
  wire [6:0] n11544;
  wire [7:0] n11545;
  wire [15:0] n11547;
  wire n11548;
  wire n11549;
  wire [15:0] n11551;
  wire [2:0] n11556;
  wire [30:0] n11557;
  wire n11559;
  wire n11561;
  wire n11563;
  wire n11565;
  wire n11567;
  wire n11569;
  wire n11571;
  wire [6:0] n11572;
  reg [12:0] n11580;
  wire [13:0] n11581;
  wire [7:0] n11582;
  wire n11583;
  wire n11584;
  wire n11585;
  wire n11586;
  wire [2:0] n11588;
  wire [1:0] n11589;
  wire [2:0] n11591;
  wire [2:0] n11592;
  wire [1:0] n11593;
  wire [2:0] n11595;
  wire [2:0] n11596;
  wire [1:0] n11598;
  wire n11599;
  wire n11601;
  wire n11602;
  wire [13:0] n11604;
  wire n11605;
  wire [2:0] n11606;
  wire n11608;
  wire n11611;
  wire [13:0] n11613;
  wire [13:0] n11615;
  wire n11617;
  wire [13:0] n11618;
  wire n11620;
  wire n11621;
  wire n11623;
  wire n11625;
  wire n11626;
  wire n11627;
  wire [2:0] n11628;
  wire n11630;
  wire n11631;
  wire n11633;
  wire [7:0] n11635;
  wire n11637;
  wire [7:0] n11639;
  wire n11641;
  wire n11644;
  wire n11646;
  wire [7:0] n11647;
  wire n11649;
  wire n11652;
  wire n11654;
  wire [7:0] n11655;
  wire n11656;
  wire n11658;
  wire n11660;
  wire n11662;
  wire n11663;
  wire n11665;
  wire n11668;
  wire n11669;
  wire n11670;
  wire n11672;
  wire n11673;
  wire n11674;
  wire n11675;
  wire [13:0] n11677;
  wire n11678;
  wire n11679;
  wire n11680;
  wire n11681;
  wire n11682;
  wire [7:0] n11683;
  wire n11684;
  wire [2:0] n11685;
  wire n11686;
  wire [7:0] n11687;
  wire [13:0] n11688;
  wire n11689;
  wire n11690;
  wire [1:0] n11691;
  wire n11693;
  wire [2:0] n11694;
  wire n11695;
  wire [7:0] n11696;
  wire [13:0] n11697;
  wire n11698;
  wire n11699;
  wire [1:0] n11700;
  wire [31:0] n11713;
  wire [26:0] n11714;
  reg n11715;
  reg [2:0] n11716;
  reg n11717;
  reg [7:0] n11718;
  reg [13:0] n11719;
  reg [12:0] n11720;
  reg n11721;
  reg n11722;
  reg [1:0] n11723;
  assign regbus_dout = n11538; //(module output)
  assign tick = borrow_out; //(module output)
  assign irq_out = n11715; //(module output)
  assign irq_onbit = timer_enairq; //(module output)
  assign debugout = reg_cnt_readback; //(module output)
  assign debugout_pre = n11547; //(module output)
  assign ssbus_dout = \iss_timer.bus_dout ; //(module output)
  // timer_module:51
  assign reg_bkup = \ireg_bkup.dout ;
  // timer_module:52
  assign reg_ctla = \ireg_ctla.dout ;
  // timer_module:53
  assign reg_cnt = \ireg_cnt.dout ;
  // timer_module:54
  assign reg_ctlb = \ireg_ctlb.dout ;
  // timer_module:60
  assign reg_ctla_written_delay = n11716;
  // timer_module:62
  assign reg_cnt_readback = counter;
  // timer_module:63
  assign reg_ctlb_readback = n11545;
  // timer_module:66
  assign reg_wired_or = n11713;
  // timer_module:68
  assign timer_on = n11717;
  // timer_module:69
  assign timer_reload = n11548;
  // timer_module:70
  assign timer_enairq = n11549;
  // timer_module:73
  assign counter = n11718;
  // timer_module:74
  assign prescalecounter = n11719;
  // timer_module:75
  assign prescaleborder = n11720;
  // timer_module:76
  assign timer_done = n11721;
  // timer_module:77
  assign borrow_out = n11722;
  // timer_module:78
  assign turbocnt = n11723;
  // timer_module:82
  assign ss_timer_back = n11714;
  // timer_module:86
  lynx_ereg_ss_7_f02025db7b iss_timer (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_timer_back),
    .bus_dout(\iss_timer.bus_dout ),
    .dout(ss_timer));
  // timer_module:89
  lynx_ereg_0_3134c87256 ireg_bkup (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_bkup),
    .bus_dout(\ireg_bkup.bus_dout ),
    .dout(\ireg_bkup.dout ),
    .written());
  // timer_module:90
  lynx_ereg_0_5a90baffbc ireg_ctla (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctla),
    .bus_dout(\ireg_ctla.bus_dout ),
    .dout(\ireg_ctla.dout ),
    .written(reg_ctla_written));
  // timer_module:91
  lynx_ereg_0_d92d8fd9ba ireg_cnt (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_cnt_readback),
    .bus_dout(\ireg_cnt.bus_dout ),
    .dout(\ireg_cnt.dout ),
    .written(reg_cnt_written));
  // timer_module:92
  lynx_ereg_0_30fd63e7b9 ireg_ctlb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctlb_readback),
    .bus_dout(\ireg_ctlb.bus_dout ),
    .dout(\ireg_ctlb.dout ),
    .written(reg_ctlb_written));
  // timer_module:97
  assign n11532 = reg_wired_or[31:24];
  // timer_module:99
  assign n11533 = reg_wired_or[23:16];
  // timer_module:99
  assign n11534 = n11532 | n11533;
  // timer_module:99
  assign n11535 = reg_wired_or[15:8];
  // timer_module:99
  assign n11536 = n11534 | n11535;
  // timer_module:99
  assign n11537 = reg_wired_or[7:0];
  // timer_module:99
  assign n11538 = n11536 | n11537;
  // timer_module:104
  assign n11540 = reg_ctlb[7:4];
  // timer_module:104
  assign n11541 = {n11540, timer_done};
  // timer_module:104
  assign n11542 = reg_ctlb[2];
  // timer_module:104
  assign n11543 = {n11541, n11542};
  // timer_module:104
  assign n11544 = {n11543, countup_in};
  // timer_module:104
  assign n11545 = {n11544, borrow_out};
  // timer_module:108
  assign n11547 = {2'b00, prescalecounter};
  // timer_module:112
  assign n11548 = reg_ctla[4];
  // timer_module:113
  assign n11549 = reg_ctla[7];
  // timer_module:117
  assign n11551 = {2'b00, prescalecounter};
  // timer_module:128
  assign n11556 = reg_ctla[2:0];
  // timer_module:128
  assign n11557 = {28'b0, n11556};  // uext
  // timer_module:129
  assign n11559 = n11557 == 31'b0000000000000000000000000000000;
  // timer_module:130
  assign n11561 = n11557 == 31'b0000000000000000000000000000001;
  // timer_module:131
  assign n11563 = n11557 == 31'b0000000000000000000000000000010;
  // timer_module:132
  assign n11565 = n11557 == 31'b0000000000000000000000000000011;
  // timer_module:133
  assign n11567 = n11557 == 31'b0000000000000000000000000000100;
  // timer_module:134
  assign n11569 = n11557 == 31'b0000000000000000000000000000101;
  // timer_module:135
  assign n11571 = n11557 == 31'b0000000000000000000000000000110;
  // timer_module:128
  assign n11572 = {n11571, n11569, n11567, n11565, n11563, n11561, n11559};
  // timer_module:128
  always @*
    case (n11572)
      7'b1000000: n11580 = 13'b0001111111111;
      7'b0100000: n11580 = 13'b0000111111111;
      7'b0010000: n11580 = 13'b0000011111111;
      7'b0001000: n11580 = 13'b0000001111111;
      7'b0000100: n11580 = 13'b0000000111111;
      7'b0000010: n11580 = 13'b0000000011111;
      7'b0000001: n11580 = 13'b0000000001111;
      default: n11580 = prescaleborder;
    endcase
  // timer_module:141
  assign n11581 = ss_timer[13:0];
  // timer_module:142
  assign n11582 = ss_timer[23:16];
  // timer_module:143
  assign n11583 = ss_timer[24];
  // timer_module:144
  assign n11584 = ss_timer[25];
  // timer_module:145
  assign n11585 = ss_timer[26];
  // timer_module:151
  assign n11586 = reg_ctla_written_delay[1];
  // timer_module:151
  assign n11588 = {2'b01, n11586};
  // timer_module:153
  assign n11589 = reg_ctla_written_delay[2:1];
  // timer_module:153
  assign n11591 = {1'b1, n11589};
  // timer_module:150
  assign n11592 = fastforward ? n11588 : n11591;
  // timer_module:156
  assign n11593 = reg_ctla_written_delay[2:1];
  // timer_module:156
  assign n11595 = {1'b0, n11593};
  // timer_module:149
  assign n11596 = reg_ctla_written ? n11592 : n11595;
  // timer_module:161
  assign n11598 = turbocnt + 2'b01;
  // timer_module:164
  assign n11599 = ~turbo;
  // timer_module:164
  assign n11601 = turbocnt == 2'b00;
  // timer_module:164
  assign n11602 = n11599 | n11601;
  // timer_module:165
  assign n11604 = {1'b0, prescaleborder};  // uext
  // timer_module:165
  assign n11605 = $unsigned(prescalecounter) >= $unsigned(n11604);
  // timer_module:167
  assign n11606 = reg_ctla[2:0];
  // timer_module:167
  assign n11608 = n11606 != 3'b111;
  // timer_module:167
  assign n11611 = n11608 ? 1'b1 : 1'b0;
  // timer_module:171
  assign n11613 = prescalecounter + 14'b00000000000001;
  // timer_module:165
  assign n11615 = n11605 ? 14'b00000000000000 : n11613;
  // timer_module:165
  assign n11617 = n11605 ? n11611 : 1'b0;
  // timer_module:163
  assign n11618 = n11621 ? n11615 : prescalecounter;
  // timer_module:164
  assign n11620 = n11602 ? n11617 : 1'b0;
  // timer_module:163
  assign n11621 = n11602 & timer_on;
  // timer_module:163
  assign n11623 = timer_on ? n11620 : 1'b0;
  // timer_module:179
  assign n11625 = ~timer_done;
  // timer_module:179
  assign n11626 = timer_reload | n11625;
  // timer_module:179
  assign n11627 = n11626 & timer_on;
  // timer_module:181
  assign n11628 = reg_ctla[2:0];
  // timer_module:181
  assign n11630 = n11628 == 3'b111;
  // timer_module:181
  assign n11631 = countup_in & n11630;
  // timer_module:181
  assign n11633 = n11631 ? 1'b1 : n11623;
  // timer_module:186
  assign n11635 = counter - 8'b00000001;
  // timer_module:187
  assign n11637 = counter == 8'b00000000;
  // timer_module:192
  assign n11639 = timer_reload ? reg_bkup : 8'b00000000;
  // timer_module:198
  assign n11641 = 1'b1 & timer_enairq;
  // timer_module:198
  assign n11644 = n11641 ? 1'b1 : 1'b0;
  // timer_module:187
  assign n11646 = n11637 ? n11644 : 1'b0;
  // timer_module:187
  assign n11647 = n11637 ? n11639 : n11635;
  // timer_module:179
  assign n11649 = n11663 ? 1'b1 : timer_done;
  // timer_module:187
  assign n11652 = n11637 ? 1'b1 : 1'b0;
  // timer_module:185
  assign n11654 = n11633 ? n11646 : 1'b0;
  // timer_module:179
  assign n11655 = n11662 ? n11647 : counter;
  // timer_module:185
  assign n11656 = n11637 & n11633;
  // timer_module:185
  assign n11658 = n11633 ? n11652 : 1'b0;
  // timer_module:179
  assign n11660 = n11627 ? n11654 : 1'b0;
  // timer_module:179
  assign n11662 = n11633 & n11627;
  // timer_module:179
  assign n11663 = n11656 & n11627;
  // timer_module:179
  assign n11665 = n11627 ? n11658 : 1'b0;
  // timer_module:206
  assign n11668 = reg_ctla_written_delay[0];
  // timer_module:207
  assign n11669 = reg_ctla[3];
  // timer_module:208
  assign n11670 = reg_ctla[6];
  // timer_module:206
  assign n11672 = n11680 ? 1'b0 : n11649;
  // timer_module:212
  assign n11673 = reg_ctla[6];
  // timer_module:212
  assign n11674 = reg_ctla[3];
  // timer_module:212
  assign n11675 = n11673 | n11674;
  // timer_module:206
  assign n11677 = n11679 ? 14'b00000000000000 : n11618;
  // timer_module:147
  assign n11678 = n11686 ? n11669 : timer_on;
  // timer_module:206
  assign n11679 = n11675 & n11668;
  // timer_module:206
  assign n11680 = n11670 & n11668;
  // timer_module:218
  assign n11681 = reg_ctlb[3];
  // timer_module:217
  assign n11682 = reg_ctlb_written ? n11681 : n11672;
  // timer_module:221
  assign n11683 = reg_cnt_written ? reg_cnt : n11655;
  // timer_module:147
  assign n11684 = ce ? n11660 : n11715;
  // timer_module:147
  assign n11685 = ce ? n11596 : reg_ctla_written_delay;
  // timer_module:147
  assign n11686 = n11668 & ce;
  // timer_module:147
  assign n11687 = ce ? n11683 : counter;
  // timer_module:147
  assign n11688 = ce ? n11677 : prescalecounter;
  // timer_module:147
  assign n11689 = ce ? n11682 : timer_done;
  // timer_module:147
  assign n11690 = ce ? n11665 : borrow_out;
  // timer_module:147
  assign n11691 = ce ? n11598 : turbocnt;
  // timer_module:139
  assign n11693 = reset ? n11715 : n11684;
  // timer_module:139
  assign n11694 = reset ? reg_ctla_written_delay : n11685;
  // timer_module:139
  assign n11695 = reset ? n11583 : n11678;
  // timer_module:139
  assign n11696 = reset ? n11582 : n11687;
  // timer_module:139
  assign n11697 = reset ? n11581 : n11688;
  // timer_module:139
  assign n11698 = reset ? n11584 : n11689;
  // timer_module:139
  assign n11699 = reset ? n11585 : n11690;
  // timer_module:139
  assign n11700 = reset ? turbocnt : n11691;
  // timer_module:66
  assign n11713 = {\ireg_bkup.bus_dout , \ireg_ctla.bus_dout , \ireg_cnt.bus_dout , \ireg_ctlb.bus_dout };
  // timer_module:82
  assign n11714 = {borrow_out, timer_done, timer_on, counter, n11551};
  // timer_module:126
  always @(posedge clk)
    n11715 <= n11693;
  initial
    n11715 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11716 <= n11694;
  // timer_module:126
  always @(posedge clk)
    n11717 <= n11695;
  // timer_module:126
  always @(posedge clk)
    n11718 <= n11696;
  initial
    n11718 = 8'b00000000;
  // timer_module:126
  always @(posedge clk)
    n11719 <= n11697;
  initial
    n11719 = 14'b00000000000000;
  // timer_module:126
  always @(posedge clk)
    n11720 <= n11580;
  initial
    n11720 = 13'b0000000001111;
  // timer_module:126
  always @(posedge clk)
    n11721 <= n11698;
  initial
    n11721 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11722 <= n11699;
  initial
    n11722 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11723 <= n11700;
  initial
    n11723 = 2'b00;
endmodule

module lynx_timer_module_6_c8e2e2c86f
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
   input  countup_in,
   output tick,
   output irq_out,
   output irq_onbit,
   output [7:0] debugout,
   output [15:0] debugout_pre,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_bkup;
  wire [7:0] reg_ctla;
  wire [7:0] reg_cnt;
  wire [7:0] reg_ctlb;
  wire reg_ctla_written;
  wire reg_cnt_written;
  wire reg_ctlb_written;
  wire [2:0] reg_ctla_written_delay;
  wire [7:0] reg_cnt_readback;
  wire [7:0] reg_ctlb_readback;
  wire [31:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire timer_enairq;
  wire [7:0] counter;
  wire [13:0] prescalecounter;
  wire [12:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire [26:0] ss_timer;
  wire [26:0] ss_timer_back;
  wire [63:0] \iss_timer.bus_dout ;
  wire [7:0] \ireg_bkup.bus_dout ;
  wire [7:0] \ireg_bkup.dout ;
  wire \ireg_bkup.written ;
  wire [7:0] \ireg_ctla.bus_dout ;
  wire [7:0] \ireg_ctla.dout ;
  wire [7:0] \ireg_cnt.bus_dout ;
  wire [7:0] \ireg_cnt.dout ;
  wire [7:0] \ireg_ctlb.bus_dout ;
  wire [7:0] \ireg_ctlb.dout ;
  wire [7:0] n11304;
  wire [7:0] n11305;
  wire [7:0] n11306;
  wire [7:0] n11307;
  wire [7:0] n11308;
  wire [7:0] n11309;
  wire [7:0] n11310;
  wire [3:0] n11312;
  wire [4:0] n11313;
  wire n11314;
  wire [5:0] n11315;
  wire [6:0] n11316;
  wire [7:0] n11317;
  wire [15:0] n11319;
  wire n11320;
  wire n11321;
  wire [15:0] n11323;
  wire [2:0] n11328;
  wire [30:0] n11329;
  wire n11331;
  wire n11333;
  wire n11335;
  wire n11337;
  wire n11339;
  wire n11341;
  wire n11343;
  wire [6:0] n11344;
  reg [12:0] n11352;
  wire [13:0] n11353;
  wire [7:0] n11354;
  wire n11355;
  wire n11356;
  wire n11357;
  wire n11358;
  wire [2:0] n11360;
  wire [1:0] n11361;
  wire [2:0] n11363;
  wire [2:0] n11364;
  wire [1:0] n11365;
  wire [2:0] n11367;
  wire [2:0] n11368;
  wire [1:0] n11370;
  wire n11371;
  wire n11373;
  wire n11374;
  wire [13:0] n11376;
  wire n11377;
  wire [2:0] n11378;
  wire n11380;
  wire n11383;
  wire [13:0] n11385;
  wire [13:0] n11387;
  wire n11389;
  wire [13:0] n11390;
  wire n11392;
  wire n11393;
  wire n11395;
  wire n11397;
  wire n11398;
  wire n11399;
  wire [2:0] n11400;
  wire n11402;
  wire n11403;
  wire n11405;
  wire [7:0] n11407;
  wire n11409;
  wire [7:0] n11410;
  wire n11412;
  wire n11415;
  wire n11417;
  wire n11418;
  wire n11420;
  wire n11423;
  wire n11425;
  wire [7:0] n11426;
  wire n11427;
  wire n11429;
  wire n11431;
  wire n11433;
  wire n11434;
  wire n11436;
  wire n11439;
  wire n11440;
  wire n11441;
  wire n11443;
  wire n11444;
  wire n11445;
  wire n11446;
  wire [13:0] n11448;
  wire n11449;
  wire n11450;
  wire n11451;
  wire n11452;
  wire n11453;
  wire [7:0] n11454;
  wire n11455;
  wire [2:0] n11456;
  wire n11457;
  wire [7:0] n11458;
  wire [13:0] n11459;
  wire n11460;
  wire n11461;
  wire [1:0] n11462;
  wire n11464;
  wire [2:0] n11465;
  wire n11466;
  wire [7:0] n11467;
  wire [13:0] n11468;
  wire n11469;
  wire n11470;
  wire [1:0] n11471;
  wire [31:0] n11484;
  wire [26:0] n11485;
  reg n11486;
  reg [2:0] n11487;
  reg n11488;
  reg [7:0] n11489;
  reg [13:0] n11490;
  reg [12:0] n11491;
  reg n11492;
  reg n11493;
  reg [1:0] n11494;
  assign regbus_dout = n11310; //(module output)
  assign tick = borrow_out; //(module output)
  assign irq_out = n11486; //(module output)
  assign irq_onbit = timer_enairq; //(module output)
  assign debugout = reg_cnt_readback; //(module output)
  assign debugout_pre = n11319; //(module output)
  assign ssbus_dout = \iss_timer.bus_dout ; //(module output)
  // timer_module:51
  assign reg_bkup = \ireg_bkup.dout ;
  // timer_module:52
  assign reg_ctla = \ireg_ctla.dout ;
  // timer_module:53
  assign reg_cnt = \ireg_cnt.dout ;
  // timer_module:54
  assign reg_ctlb = \ireg_ctlb.dout ;
  // timer_module:60
  assign reg_ctla_written_delay = n11487;
  // timer_module:62
  assign reg_cnt_readback = counter;
  // timer_module:63
  assign reg_ctlb_readback = n11317;
  // timer_module:66
  assign reg_wired_or = n11484;
  // timer_module:68
  assign timer_on = n11488;
  // timer_module:69
  assign timer_reload = n11320;
  // timer_module:70
  assign timer_enairq = n11321;
  // timer_module:73
  assign counter = n11489;
  // timer_module:74
  assign prescalecounter = n11490;
  // timer_module:75
  assign prescaleborder = n11491;
  // timer_module:76
  assign timer_done = n11492;
  // timer_module:77
  assign borrow_out = n11493;
  // timer_module:78
  assign turbocnt = n11494;
  // timer_module:82
  assign ss_timer_back = n11485;
  // timer_module:86
  lynx_ereg_ss_6_f02025db7b iss_timer (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_timer_back),
    .bus_dout(\iss_timer.bus_dout ),
    .dout(ss_timer));
  // timer_module:89
  lynx_ereg_0_ab2a54bea7 ireg_bkup (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_bkup),
    .bus_dout(\ireg_bkup.bus_dout ),
    .dout(\ireg_bkup.dout ),
    .written());
  // timer_module:90
  lynx_ereg_0_df81158667 ireg_ctla (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctla),
    .bus_dout(\ireg_ctla.bus_dout ),
    .dout(\ireg_ctla.dout ),
    .written(reg_ctla_written));
  // timer_module:91
  lynx_ereg_0_1acafc817a ireg_cnt (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_cnt_readback),
    .bus_dout(\ireg_cnt.bus_dout ),
    .dout(\ireg_cnt.dout ),
    .written(reg_cnt_written));
  // timer_module:92
  lynx_ereg_0_6b1bbda068 ireg_ctlb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctlb_readback),
    .bus_dout(\ireg_ctlb.bus_dout ),
    .dout(\ireg_ctlb.dout ),
    .written(reg_ctlb_written));
  // timer_module:97
  assign n11304 = reg_wired_or[31:24];
  // timer_module:99
  assign n11305 = reg_wired_or[23:16];
  // timer_module:99
  assign n11306 = n11304 | n11305;
  // timer_module:99
  assign n11307 = reg_wired_or[15:8];
  // timer_module:99
  assign n11308 = n11306 | n11307;
  // timer_module:99
  assign n11309 = reg_wired_or[7:0];
  // timer_module:99
  assign n11310 = n11308 | n11309;
  // timer_module:104
  assign n11312 = reg_ctlb[7:4];
  // timer_module:104
  assign n11313 = {n11312, timer_done};
  // timer_module:104
  assign n11314 = reg_ctlb[2];
  // timer_module:104
  assign n11315 = {n11313, n11314};
  // timer_module:104
  assign n11316 = {n11315, countup_in};
  // timer_module:104
  assign n11317 = {n11316, borrow_out};
  // timer_module:108
  assign n11319 = {2'b00, prescalecounter};
  // timer_module:112
  assign n11320 = reg_ctla[4];
  // timer_module:113
  assign n11321 = reg_ctla[7];
  // timer_module:117
  assign n11323 = {2'b00, prescalecounter};
  // timer_module:128
  assign n11328 = reg_ctla[2:0];
  // timer_module:128
  assign n11329 = {28'b0, n11328};  // uext
  // timer_module:129
  assign n11331 = n11329 == 31'b0000000000000000000000000000000;
  // timer_module:130
  assign n11333 = n11329 == 31'b0000000000000000000000000000001;
  // timer_module:131
  assign n11335 = n11329 == 31'b0000000000000000000000000000010;
  // timer_module:132
  assign n11337 = n11329 == 31'b0000000000000000000000000000011;
  // timer_module:133
  assign n11339 = n11329 == 31'b0000000000000000000000000000100;
  // timer_module:134
  assign n11341 = n11329 == 31'b0000000000000000000000000000101;
  // timer_module:135
  assign n11343 = n11329 == 31'b0000000000000000000000000000110;
  // timer_module:128
  assign n11344 = {n11343, n11341, n11339, n11337, n11335, n11333, n11331};
  // timer_module:128
  always @*
    case (n11344)
      7'b1000000: n11352 = 13'b0001111111111;
      7'b0100000: n11352 = 13'b0000111111111;
      7'b0010000: n11352 = 13'b0000011111111;
      7'b0001000: n11352 = 13'b0000001111111;
      7'b0000100: n11352 = 13'b0000000111111;
      7'b0000010: n11352 = 13'b0000000011111;
      7'b0000001: n11352 = 13'b0000000001111;
      default: n11352 = prescaleborder;
    endcase
  // timer_module:141
  assign n11353 = ss_timer[13:0];
  // timer_module:142
  assign n11354 = ss_timer[23:16];
  // timer_module:143
  assign n11355 = ss_timer[24];
  // timer_module:144
  assign n11356 = ss_timer[25];
  // timer_module:145
  assign n11357 = ss_timer[26];
  // timer_module:151
  assign n11358 = reg_ctla_written_delay[1];
  // timer_module:151
  assign n11360 = {2'b01, n11358};
  // timer_module:153
  assign n11361 = reg_ctla_written_delay[2:1];
  // timer_module:153
  assign n11363 = {1'b1, n11361};
  // timer_module:150
  assign n11364 = fastforward ? n11360 : n11363;
  // timer_module:156
  assign n11365 = reg_ctla_written_delay[2:1];
  // timer_module:156
  assign n11367 = {1'b0, n11365};
  // timer_module:149
  assign n11368 = reg_ctla_written ? n11364 : n11367;
  // timer_module:161
  assign n11370 = turbocnt + 2'b01;
  // timer_module:164
  assign n11371 = ~turbo;
  // timer_module:164
  assign n11373 = turbocnt == 2'b00;
  // timer_module:164
  assign n11374 = n11371 | n11373;
  // timer_module:165
  assign n11376 = {1'b0, prescaleborder};  // uext
  // timer_module:165
  assign n11377 = $unsigned(prescalecounter) >= $unsigned(n11376);
  // timer_module:167
  assign n11378 = reg_ctla[2:0];
  // timer_module:167
  assign n11380 = n11378 != 3'b111;
  // timer_module:167
  assign n11383 = n11380 ? 1'b1 : 1'b0;
  // timer_module:171
  assign n11385 = prescalecounter + 14'b00000000000001;
  // timer_module:165
  assign n11387 = n11377 ? 14'b00000000000000 : n11385;
  // timer_module:165
  assign n11389 = n11377 ? n11383 : 1'b0;
  // timer_module:163
  assign n11390 = n11393 ? n11387 : prescalecounter;
  // timer_module:164
  assign n11392 = n11374 ? n11389 : 1'b0;
  // timer_module:163
  assign n11393 = n11374 & timer_on;
  // timer_module:163
  assign n11395 = timer_on ? n11392 : 1'b0;
  // timer_module:179
  assign n11397 = ~timer_done;
  // timer_module:179
  assign n11398 = timer_reload | n11397;
  // timer_module:179
  assign n11399 = n11398 & timer_on;
  // timer_module:181
  assign n11400 = reg_ctla[2:0];
  // timer_module:181
  assign n11402 = n11400 == 3'b111;
  // timer_module:181
  assign n11403 = countup_in & n11402;
  // timer_module:181
  assign n11405 = n11403 ? 1'b1 : n11395;
  // timer_module:186
  assign n11407 = counter - 8'b00000001;
  // timer_module:187
  assign n11409 = counter == 8'b00000000;
  // timer_module:187
  assign n11410 = n11418 ? reg_bkup : n11407;
  // timer_module:198
  assign n11412 = 1'b1 & timer_enairq;
  // timer_module:198
  assign n11415 = n11412 ? 1'b1 : 1'b0;
  // timer_module:187
  assign n11417 = n11409 ? n11415 : 1'b0;
  // timer_module:187
  assign n11418 = timer_reload & n11409;
  // timer_module:179
  assign n11420 = n11434 ? 1'b1 : timer_done;
  // timer_module:187
  assign n11423 = n11409 ? 1'b1 : 1'b0;
  // timer_module:185
  assign n11425 = n11405 ? n11417 : 1'b0;
  // timer_module:179
  assign n11426 = n11433 ? n11410 : counter;
  // timer_module:185
  assign n11427 = n11409 & n11405;
  // timer_module:185
  assign n11429 = n11405 ? n11423 : 1'b0;
  // timer_module:179
  assign n11431 = n11399 ? n11425 : 1'b0;
  // timer_module:179
  assign n11433 = n11405 & n11399;
  // timer_module:179
  assign n11434 = n11427 & n11399;
  // timer_module:179
  assign n11436 = n11399 ? n11429 : 1'b0;
  // timer_module:206
  assign n11439 = reg_ctla_written_delay[0];
  // timer_module:207
  assign n11440 = reg_ctla[3];
  // timer_module:208
  assign n11441 = reg_ctla[6];
  // timer_module:206
  assign n11443 = n11451 ? 1'b0 : n11420;
  // timer_module:212
  assign n11444 = reg_ctla[6];
  // timer_module:212
  assign n11445 = reg_ctla[3];
  // timer_module:212
  assign n11446 = n11444 | n11445;
  // timer_module:206
  assign n11448 = n11450 ? 14'b00000000000000 : n11390;
  // timer_module:147
  assign n11449 = n11457 ? n11440 : timer_on;
  // timer_module:206
  assign n11450 = n11446 & n11439;
  // timer_module:206
  assign n11451 = n11441 & n11439;
  // timer_module:218
  assign n11452 = reg_ctlb[3];
  // timer_module:217
  assign n11453 = reg_ctlb_written ? n11452 : n11443;
  // timer_module:221
  assign n11454 = reg_cnt_written ? reg_cnt : n11426;
  // timer_module:147
  assign n11455 = ce ? n11431 : n11486;
  // timer_module:147
  assign n11456 = ce ? n11368 : reg_ctla_written_delay;
  // timer_module:147
  assign n11457 = n11439 & ce;
  // timer_module:147
  assign n11458 = ce ? n11454 : counter;
  // timer_module:147
  assign n11459 = ce ? n11448 : prescalecounter;
  // timer_module:147
  assign n11460 = ce ? n11453 : timer_done;
  // timer_module:147
  assign n11461 = ce ? n11436 : borrow_out;
  // timer_module:147
  assign n11462 = ce ? n11370 : turbocnt;
  // timer_module:139
  assign n11464 = reset ? n11486 : n11455;
  // timer_module:139
  assign n11465 = reset ? reg_ctla_written_delay : n11456;
  // timer_module:139
  assign n11466 = reset ? n11355 : n11449;
  // timer_module:139
  assign n11467 = reset ? n11354 : n11458;
  // timer_module:139
  assign n11468 = reset ? n11353 : n11459;
  // timer_module:139
  assign n11469 = reset ? n11356 : n11460;
  // timer_module:139
  assign n11470 = reset ? n11357 : n11461;
  // timer_module:139
  assign n11471 = reset ? turbocnt : n11462;
  // timer_module:66
  assign n11484 = {\ireg_bkup.bus_dout , \ireg_ctla.bus_dout , \ireg_cnt.bus_dout , \ireg_ctlb.bus_dout };
  // timer_module:82
  assign n11485 = {borrow_out, timer_done, timer_on, counter, n11323};
  // timer_module:126
  always @(posedge clk)
    n11486 <= n11464;
  initial
    n11486 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11487 <= n11465;
  // timer_module:126
  always @(posedge clk)
    n11488 <= n11466;
  // timer_module:126
  always @(posedge clk)
    n11489 <= n11467;
  initial
    n11489 = 8'b00000000;
  // timer_module:126
  always @(posedge clk)
    n11490 <= n11468;
  initial
    n11490 = 14'b00000000000000;
  // timer_module:126
  always @(posedge clk)
    n11491 <= n11352;
  initial
    n11491 = 13'b0000000001111;
  // timer_module:126
  always @(posedge clk)
    n11492 <= n11469;
  initial
    n11492 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11493 <= n11470;
  initial
    n11493 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11494 <= n11471;
  initial
    n11494 = 2'b00;
endmodule

module lynx_timer_module_5_ff6ad5724a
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
   input  countup_in,
   output tick,
   output irq_out,
   output irq_onbit,
   output [7:0] debugout,
   output [15:0] debugout_pre,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_bkup;
  wire [7:0] reg_ctla;
  wire [7:0] reg_cnt;
  wire [7:0] reg_ctlb;
  wire reg_ctla_written;
  wire reg_cnt_written;
  wire reg_ctlb_written;
  wire [2:0] reg_ctla_written_delay;
  wire [7:0] reg_cnt_readback;
  wire [7:0] reg_ctlb_readback;
  wire [31:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire timer_enairq;
  wire [7:0] counter;
  wire [13:0] prescalecounter;
  wire [12:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire [26:0] ss_timer;
  wire [26:0] ss_timer_back;
  wire [63:0] \iss_timer.bus_dout ;
  wire [7:0] \ireg_bkup.bus_dout ;
  wire [7:0] \ireg_bkup.dout ;
  wire \ireg_bkup.written ;
  wire [7:0] \ireg_ctla.bus_dout ;
  wire [7:0] \ireg_ctla.dout ;
  wire [7:0] \ireg_cnt.bus_dout ;
  wire [7:0] \ireg_cnt.dout ;
  wire [7:0] \ireg_ctlb.bus_dout ;
  wire [7:0] \ireg_ctlb.dout ;
  wire [7:0] n11075;
  wire [7:0] n11076;
  wire [7:0] n11077;
  wire [7:0] n11078;
  wire [7:0] n11079;
  wire [7:0] n11080;
  wire [7:0] n11081;
  wire [3:0] n11083;
  wire [4:0] n11084;
  wire n11085;
  wire [5:0] n11086;
  wire [6:0] n11087;
  wire [7:0] n11088;
  wire [15:0] n11090;
  wire n11091;
  wire n11092;
  wire [15:0] n11094;
  wire [2:0] n11099;
  wire [30:0] n11100;
  wire n11102;
  wire n11104;
  wire n11106;
  wire n11108;
  wire n11110;
  wire n11112;
  wire n11114;
  wire [6:0] n11115;
  reg [12:0] n11123;
  wire [13:0] n11124;
  wire [7:0] n11125;
  wire n11126;
  wire n11127;
  wire n11128;
  wire n11129;
  wire [2:0] n11131;
  wire [1:0] n11132;
  wire [2:0] n11134;
  wire [2:0] n11135;
  wire [1:0] n11136;
  wire [2:0] n11138;
  wire [2:0] n11139;
  wire [1:0] n11141;
  wire n11142;
  wire n11144;
  wire n11145;
  wire [13:0] n11147;
  wire n11148;
  wire [2:0] n11149;
  wire n11151;
  wire n11154;
  wire [13:0] n11156;
  wire [13:0] n11158;
  wire n11160;
  wire [13:0] n11161;
  wire n11163;
  wire n11164;
  wire n11166;
  wire n11168;
  wire n11169;
  wire n11170;
  wire [2:0] n11171;
  wire n11173;
  wire n11174;
  wire n11176;
  wire [7:0] n11178;
  wire n11180;
  wire [7:0] n11182;
  wire n11184;
  wire n11187;
  wire n11189;
  wire [7:0] n11190;
  wire n11192;
  wire n11195;
  wire n11197;
  wire [7:0] n11198;
  wire n11199;
  wire n11201;
  wire n11203;
  wire n11205;
  wire n11206;
  wire n11208;
  wire n11211;
  wire n11212;
  wire n11213;
  wire n11215;
  wire n11216;
  wire n11217;
  wire n11218;
  wire [13:0] n11220;
  wire n11221;
  wire n11222;
  wire n11223;
  wire n11224;
  wire n11225;
  wire [7:0] n11226;
  wire n11227;
  wire [2:0] n11228;
  wire n11229;
  wire [7:0] n11230;
  wire [13:0] n11231;
  wire n11232;
  wire n11233;
  wire [1:0] n11234;
  wire n11236;
  wire [2:0] n11237;
  wire n11238;
  wire [7:0] n11239;
  wire [13:0] n11240;
  wire n11241;
  wire n11242;
  wire [1:0] n11243;
  wire [31:0] n11256;
  wire [26:0] n11257;
  reg n11258;
  reg [2:0] n11259;
  reg n11260;
  reg [7:0] n11261;
  reg [13:0] n11262;
  reg [12:0] n11263;
  reg n11264;
  reg n11265;
  reg [1:0] n11266;
  assign regbus_dout = n11081; //(module output)
  assign tick = borrow_out; //(module output)
  assign irq_out = n11258; //(module output)
  assign irq_onbit = timer_enairq; //(module output)
  assign debugout = reg_cnt_readback; //(module output)
  assign debugout_pre = n11090; //(module output)
  assign ssbus_dout = \iss_timer.bus_dout ; //(module output)
  // timer_module:51
  assign reg_bkup = \ireg_bkup.dout ;
  // timer_module:52
  assign reg_ctla = \ireg_ctla.dout ;
  // timer_module:53
  assign reg_cnt = \ireg_cnt.dout ;
  // timer_module:54
  assign reg_ctlb = \ireg_ctlb.dout ;
  // timer_module:60
  assign reg_ctla_written_delay = n11259;
  // timer_module:62
  assign reg_cnt_readback = counter;
  // timer_module:63
  assign reg_ctlb_readback = n11088;
  // timer_module:66
  assign reg_wired_or = n11256;
  // timer_module:68
  assign timer_on = n11260;
  // timer_module:69
  assign timer_reload = n11091;
  // timer_module:70
  assign timer_enairq = n11092;
  // timer_module:73
  assign counter = n11261;
  // timer_module:74
  assign prescalecounter = n11262;
  // timer_module:75
  assign prescaleborder = n11263;
  // timer_module:76
  assign timer_done = n11264;
  // timer_module:77
  assign borrow_out = n11265;
  // timer_module:78
  assign turbocnt = n11266;
  // timer_module:82
  assign ss_timer_back = n11257;
  // timer_module:86
  lynx_ereg_ss_5_f02025db7b iss_timer (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_timer_back),
    .bus_dout(\iss_timer.bus_dout ),
    .dout(ss_timer));
  // timer_module:89
  lynx_ereg_0_da5eeb1a47 ireg_bkup (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_bkup),
    .bus_dout(\ireg_bkup.bus_dout ),
    .dout(\ireg_bkup.dout ),
    .written());
  // timer_module:90
  lynx_ereg_0_749fc36e14 ireg_ctla (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctla),
    .bus_dout(\ireg_ctla.bus_dout ),
    .dout(\ireg_ctla.dout ),
    .written(reg_ctla_written));
  // timer_module:91
  lynx_ereg_0_8b67a582ba ireg_cnt (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_cnt_readback),
    .bus_dout(\ireg_cnt.bus_dout ),
    .dout(\ireg_cnt.dout ),
    .written(reg_cnt_written));
  // timer_module:92
  lynx_ereg_0_fd054950df ireg_ctlb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctlb_readback),
    .bus_dout(\ireg_ctlb.bus_dout ),
    .dout(\ireg_ctlb.dout ),
    .written(reg_ctlb_written));
  // timer_module:97
  assign n11075 = reg_wired_or[31:24];
  // timer_module:99
  assign n11076 = reg_wired_or[23:16];
  // timer_module:99
  assign n11077 = n11075 | n11076;
  // timer_module:99
  assign n11078 = reg_wired_or[15:8];
  // timer_module:99
  assign n11079 = n11077 | n11078;
  // timer_module:99
  assign n11080 = reg_wired_or[7:0];
  // timer_module:99
  assign n11081 = n11079 | n11080;
  // timer_module:104
  assign n11083 = reg_ctlb[7:4];
  // timer_module:104
  assign n11084 = {n11083, timer_done};
  // timer_module:104
  assign n11085 = reg_ctlb[2];
  // timer_module:104
  assign n11086 = {n11084, n11085};
  // timer_module:104
  assign n11087 = {n11086, countup_in};
  // timer_module:104
  assign n11088 = {n11087, borrow_out};
  // timer_module:108
  assign n11090 = {2'b00, prescalecounter};
  // timer_module:112
  assign n11091 = reg_ctla[4];
  // timer_module:113
  assign n11092 = reg_ctla[7];
  // timer_module:117
  assign n11094 = {2'b00, prescalecounter};
  // timer_module:128
  assign n11099 = reg_ctla[2:0];
  // timer_module:128
  assign n11100 = {28'b0, n11099};  // uext
  // timer_module:129
  assign n11102 = n11100 == 31'b0000000000000000000000000000000;
  // timer_module:130
  assign n11104 = n11100 == 31'b0000000000000000000000000000001;
  // timer_module:131
  assign n11106 = n11100 == 31'b0000000000000000000000000000010;
  // timer_module:132
  assign n11108 = n11100 == 31'b0000000000000000000000000000011;
  // timer_module:133
  assign n11110 = n11100 == 31'b0000000000000000000000000000100;
  // timer_module:134
  assign n11112 = n11100 == 31'b0000000000000000000000000000101;
  // timer_module:135
  assign n11114 = n11100 == 31'b0000000000000000000000000000110;
  // timer_module:128
  assign n11115 = {n11114, n11112, n11110, n11108, n11106, n11104, n11102};
  // timer_module:128
  always @*
    case (n11115)
      7'b1000000: n11123 = 13'b0001111111111;
      7'b0100000: n11123 = 13'b0000111111111;
      7'b0010000: n11123 = 13'b0000011111111;
      7'b0001000: n11123 = 13'b0000001111111;
      7'b0000100: n11123 = 13'b0000000111111;
      7'b0000010: n11123 = 13'b0000000011111;
      7'b0000001: n11123 = 13'b0000000001111;
      default: n11123 = prescaleborder;
    endcase
  // timer_module:141
  assign n11124 = ss_timer[13:0];
  // timer_module:142
  assign n11125 = ss_timer[23:16];
  // timer_module:143
  assign n11126 = ss_timer[24];
  // timer_module:144
  assign n11127 = ss_timer[25];
  // timer_module:145
  assign n11128 = ss_timer[26];
  // timer_module:151
  assign n11129 = reg_ctla_written_delay[1];
  // timer_module:151
  assign n11131 = {2'b01, n11129};
  // timer_module:153
  assign n11132 = reg_ctla_written_delay[2:1];
  // timer_module:153
  assign n11134 = {1'b1, n11132};
  // timer_module:150
  assign n11135 = fastforward ? n11131 : n11134;
  // timer_module:156
  assign n11136 = reg_ctla_written_delay[2:1];
  // timer_module:156
  assign n11138 = {1'b0, n11136};
  // timer_module:149
  assign n11139 = reg_ctla_written ? n11135 : n11138;
  // timer_module:161
  assign n11141 = turbocnt + 2'b01;
  // timer_module:164
  assign n11142 = ~turbo;
  // timer_module:164
  assign n11144 = turbocnt == 2'b00;
  // timer_module:164
  assign n11145 = n11142 | n11144;
  // timer_module:165
  assign n11147 = {1'b0, prescaleborder};  // uext
  // timer_module:165
  assign n11148 = $unsigned(prescalecounter) >= $unsigned(n11147);
  // timer_module:167
  assign n11149 = reg_ctla[2:0];
  // timer_module:167
  assign n11151 = n11149 != 3'b111;
  // timer_module:167
  assign n11154 = n11151 ? 1'b1 : 1'b0;
  // timer_module:171
  assign n11156 = prescalecounter + 14'b00000000000001;
  // timer_module:165
  assign n11158 = n11148 ? 14'b00000000000000 : n11156;
  // timer_module:165
  assign n11160 = n11148 ? n11154 : 1'b0;
  // timer_module:163
  assign n11161 = n11164 ? n11158 : prescalecounter;
  // timer_module:164
  assign n11163 = n11145 ? n11160 : 1'b0;
  // timer_module:163
  assign n11164 = n11145 & timer_on;
  // timer_module:163
  assign n11166 = timer_on ? n11163 : 1'b0;
  // timer_module:179
  assign n11168 = ~timer_done;
  // timer_module:179
  assign n11169 = timer_reload | n11168;
  // timer_module:179
  assign n11170 = n11169 & timer_on;
  // timer_module:181
  assign n11171 = reg_ctla[2:0];
  // timer_module:181
  assign n11173 = n11171 == 3'b111;
  // timer_module:181
  assign n11174 = countup_in & n11173;
  // timer_module:181
  assign n11176 = n11174 ? 1'b1 : n11166;
  // timer_module:186
  assign n11178 = counter - 8'b00000001;
  // timer_module:187
  assign n11180 = counter == 8'b00000000;
  // timer_module:192
  assign n11182 = timer_reload ? reg_bkup : 8'b00000000;
  // timer_module:198
  assign n11184 = 1'b1 & timer_enairq;
  // timer_module:198
  assign n11187 = n11184 ? 1'b1 : 1'b0;
  // timer_module:187
  assign n11189 = n11180 ? n11187 : 1'b0;
  // timer_module:187
  assign n11190 = n11180 ? n11182 : n11178;
  // timer_module:179
  assign n11192 = n11206 ? 1'b1 : timer_done;
  // timer_module:187
  assign n11195 = n11180 ? 1'b1 : 1'b0;
  // timer_module:185
  assign n11197 = n11176 ? n11189 : 1'b0;
  // timer_module:179
  assign n11198 = n11205 ? n11190 : counter;
  // timer_module:185
  assign n11199 = n11180 & n11176;
  // timer_module:185
  assign n11201 = n11176 ? n11195 : 1'b0;
  // timer_module:179
  assign n11203 = n11170 ? n11197 : 1'b0;
  // timer_module:179
  assign n11205 = n11176 & n11170;
  // timer_module:179
  assign n11206 = n11199 & n11170;
  // timer_module:179
  assign n11208 = n11170 ? n11201 : 1'b0;
  // timer_module:206
  assign n11211 = reg_ctla_written_delay[0];
  // timer_module:207
  assign n11212 = reg_ctla[3];
  // timer_module:208
  assign n11213 = reg_ctla[6];
  // timer_module:206
  assign n11215 = n11223 ? 1'b0 : n11192;
  // timer_module:212
  assign n11216 = reg_ctla[6];
  // timer_module:212
  assign n11217 = reg_ctla[3];
  // timer_module:212
  assign n11218 = n11216 | n11217;
  // timer_module:206
  assign n11220 = n11222 ? 14'b00000000000000 : n11161;
  // timer_module:147
  assign n11221 = n11229 ? n11212 : timer_on;
  // timer_module:206
  assign n11222 = n11218 & n11211;
  // timer_module:206
  assign n11223 = n11213 & n11211;
  // timer_module:218
  assign n11224 = reg_ctlb[3];
  // timer_module:217
  assign n11225 = reg_ctlb_written ? n11224 : n11215;
  // timer_module:221
  assign n11226 = reg_cnt_written ? reg_cnt : n11198;
  // timer_module:147
  assign n11227 = ce ? n11203 : n11258;
  // timer_module:147
  assign n11228 = ce ? n11139 : reg_ctla_written_delay;
  // timer_module:147
  assign n11229 = n11211 & ce;
  // timer_module:147
  assign n11230 = ce ? n11226 : counter;
  // timer_module:147
  assign n11231 = ce ? n11220 : prescalecounter;
  // timer_module:147
  assign n11232 = ce ? n11225 : timer_done;
  // timer_module:147
  assign n11233 = ce ? n11208 : borrow_out;
  // timer_module:147
  assign n11234 = ce ? n11141 : turbocnt;
  // timer_module:139
  assign n11236 = reset ? n11258 : n11227;
  // timer_module:139
  assign n11237 = reset ? reg_ctla_written_delay : n11228;
  // timer_module:139
  assign n11238 = reset ? n11126 : n11221;
  // timer_module:139
  assign n11239 = reset ? n11125 : n11230;
  // timer_module:139
  assign n11240 = reset ? n11124 : n11231;
  // timer_module:139
  assign n11241 = reset ? n11127 : n11232;
  // timer_module:139
  assign n11242 = reset ? n11128 : n11233;
  // timer_module:139
  assign n11243 = reset ? turbocnt : n11234;
  // timer_module:66
  assign n11256 = {\ireg_bkup.bus_dout , \ireg_ctla.bus_dout , \ireg_cnt.bus_dout , \ireg_ctlb.bus_dout };
  // timer_module:82
  assign n11257 = {borrow_out, timer_done, timer_on, counter, n11094};
  // timer_module:126
  always @(posedge clk)
    n11258 <= n11236;
  initial
    n11258 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11259 <= n11237;
  // timer_module:126
  always @(posedge clk)
    n11260 <= n11238;
  // timer_module:126
  always @(posedge clk)
    n11261 <= n11239;
  initial
    n11261 = 8'b00000000;
  // timer_module:126
  always @(posedge clk)
    n11262 <= n11240;
  initial
    n11262 = 14'b00000000000000;
  // timer_module:126
  always @(posedge clk)
    n11263 <= n11123;
  initial
    n11263 = 13'b0000000001111;
  // timer_module:126
  always @(posedge clk)
    n11264 <= n11241;
  initial
    n11264 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11265 <= n11242;
  initial
    n11265 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11266 <= n11243;
  initial
    n11266 = 2'b00;
endmodule

module lynx_timer_module_4_dbcd0c1bc1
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
   input  countup_in,
   output tick,
   output irq_out,
   output irq_onbit,
   output [7:0] debugout,
   output [15:0] debugout_pre,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_bkup;
  wire [7:0] reg_ctla;
  wire [7:0] reg_cnt;
  wire [7:0] reg_ctlb;
  wire reg_ctla_written;
  wire reg_cnt_written;
  wire reg_ctlb_written;
  wire [2:0] reg_ctla_written_delay;
  wire [7:0] reg_cnt_readback;
  wire [7:0] reg_ctlb_readback;
  wire [31:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire timer_enairq;
  wire [7:0] counter;
  wire [13:0] prescalecounter;
  wire [12:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire [26:0] ss_timer;
  wire [26:0] ss_timer_back;
  wire [63:0] \iss_timer.bus_dout ;
  wire [7:0] \ireg_bkup.bus_dout ;
  wire [7:0] \ireg_bkup.dout ;
  wire \ireg_bkup.written ;
  wire [7:0] \ireg_ctla.bus_dout ;
  wire [7:0] \ireg_ctla.dout ;
  wire [7:0] \ireg_cnt.bus_dout ;
  wire [7:0] \ireg_cnt.dout ;
  wire [7:0] \ireg_ctlb.bus_dout ;
  wire [7:0] \ireg_ctlb.dout ;
  wire [7:0] n10858;
  wire [7:0] n10859;
  wire [7:0] n10860;
  wire [7:0] n10861;
  wire [7:0] n10862;
  wire [7:0] n10863;
  wire [7:0] n10864;
  wire [3:0] n10866;
  wire [4:0] n10867;
  wire n10868;
  wire [5:0] n10869;
  wire [6:0] n10870;
  wire [7:0] n10871;
  wire [15:0] n10873;
  wire n10874;
  wire n10875;
  wire [15:0] n10877;
  wire [2:0] n10882;
  wire [30:0] n10883;
  wire n10885;
  wire n10887;
  wire n10889;
  wire n10891;
  wire n10893;
  wire n10895;
  wire n10897;
  wire [6:0] n10898;
  reg [12:0] n10906;
  wire [13:0] n10907;
  wire [7:0] n10908;
  wire n10909;
  wire n10910;
  wire n10911;
  wire n10912;
  wire [2:0] n10914;
  wire [1:0] n10915;
  wire [2:0] n10917;
  wire [2:0] n10918;
  wire [1:0] n10919;
  wire [2:0] n10921;
  wire [2:0] n10922;
  wire [1:0] n10924;
  wire n10925;
  wire n10927;
  wire n10928;
  wire [13:0] n10930;
  wire n10931;
  wire [2:0] n10932;
  wire n10934;
  wire n10937;
  wire [13:0] n10939;
  wire [13:0] n10941;
  wire n10943;
  wire [13:0] n10944;
  wire n10946;
  wire n10947;
  wire n10949;
  wire n10951;
  wire n10952;
  wire n10953;
  wire [2:0] n10954;
  wire n10956;
  wire n10957;
  wire n10959;
  wire [7:0] n10961;
  wire n10963;
  wire [7:0] n10964;
  wire n10965;
  wire n10967;
  wire n10970;
  wire [7:0] n10971;
  wire n10972;
  wire n10974;
  wire n10975;
  wire n10976;
  wire n10978;
  wire n10981;
  wire n10982;
  wire n10983;
  wire n10985;
  wire n10986;
  wire n10987;
  wire n10988;
  wire [13:0] n10990;
  wire n10991;
  wire n10992;
  wire n10993;
  wire n10994;
  wire n10995;
  wire [7:0] n10996;
  wire n10998;
  wire [2:0] n10999;
  wire n11000;
  wire [7:0] n11001;
  wire [13:0] n11002;
  wire n11003;
  wire n11004;
  wire [1:0] n11005;
  wire n11007;
  wire [2:0] n11008;
  wire n11009;
  wire [7:0] n11010;
  wire [13:0] n11011;
  wire n11012;
  wire n11013;
  wire [1:0] n11014;
  wire [31:0] n11027;
  wire [26:0] n11028;
  reg n11029;
  reg [2:0] n11030;
  reg n11031;
  reg [7:0] n11032;
  reg [13:0] n11033;
  reg [12:0] n11034;
  reg n11035;
  reg n11036;
  reg [1:0] n11037;
  assign regbus_dout = n10864; //(module output)
  assign tick = borrow_out; //(module output)
  assign irq_out = n11029; //(module output)
  assign irq_onbit = timer_enairq; //(module output)
  assign debugout = reg_cnt_readback; //(module output)
  assign debugout_pre = n10873; //(module output)
  assign ssbus_dout = \iss_timer.bus_dout ; //(module output)
  // timer_module:51
  assign reg_bkup = \ireg_bkup.dout ;
  // timer_module:52
  assign reg_ctla = \ireg_ctla.dout ;
  // timer_module:53
  assign reg_cnt = \ireg_cnt.dout ;
  // timer_module:54
  assign reg_ctlb = \ireg_ctlb.dout ;
  // timer_module:60
  assign reg_ctla_written_delay = n11030;
  // timer_module:62
  assign reg_cnt_readback = counter;
  // timer_module:63
  assign reg_ctlb_readback = n10871;
  // timer_module:66
  assign reg_wired_or = n11027;
  // timer_module:68
  assign timer_on = n11031;
  // timer_module:69
  assign timer_reload = n10874;
  // timer_module:70
  assign timer_enairq = n10875;
  // timer_module:73
  assign counter = n11032;
  // timer_module:74
  assign prescalecounter = n11033;
  // timer_module:75
  assign prescaleborder = n11034;
  // timer_module:76
  assign timer_done = n11035;
  // timer_module:77
  assign borrow_out = n11036;
  // timer_module:78
  assign turbocnt = n11037;
  // timer_module:82
  assign ss_timer_back = n11028;
  // timer_module:86
  lynx_ereg_ss_4_f02025db7b iss_timer (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_timer_back),
    .bus_dout(\iss_timer.bus_dout ),
    .dout(ss_timer));
  // timer_module:89
  lynx_ereg_0_a9f7b22d5e ireg_bkup (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_bkup),
    .bus_dout(\ireg_bkup.bus_dout ),
    .dout(\ireg_bkup.dout ),
    .written());
  // timer_module:90
  lynx_ereg_0_101ef7c5aa ireg_ctla (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctla),
    .bus_dout(\ireg_ctla.bus_dout ),
    .dout(\ireg_ctla.dout ),
    .written(reg_ctla_written));
  // timer_module:91
  lynx_ereg_0_314abd4e15 ireg_cnt (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_cnt_readback),
    .bus_dout(\ireg_cnt.bus_dout ),
    .dout(\ireg_cnt.dout ),
    .written(reg_cnt_written));
  // timer_module:92
  lynx_ereg_0_444e02109c ireg_ctlb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctlb_readback),
    .bus_dout(\ireg_ctlb.bus_dout ),
    .dout(\ireg_ctlb.dout ),
    .written(reg_ctlb_written));
  // timer_module:97
  assign n10858 = reg_wired_or[31:24];
  // timer_module:99
  assign n10859 = reg_wired_or[23:16];
  // timer_module:99
  assign n10860 = n10858 | n10859;
  // timer_module:99
  assign n10861 = reg_wired_or[15:8];
  // timer_module:99
  assign n10862 = n10860 | n10861;
  // timer_module:99
  assign n10863 = reg_wired_or[7:0];
  // timer_module:99
  assign n10864 = n10862 | n10863;
  // timer_module:104
  assign n10866 = reg_ctlb[7:4];
  // timer_module:104
  assign n10867 = {n10866, timer_done};
  // timer_module:104
  assign n10868 = reg_ctlb[2];
  // timer_module:104
  assign n10869 = {n10867, n10868};
  // timer_module:104
  assign n10870 = {n10869, countup_in};
  // timer_module:104
  assign n10871 = {n10870, borrow_out};
  // timer_module:108
  assign n10873 = {2'b00, prescalecounter};
  // timer_module:112
  assign n10874 = reg_ctla[4];
  // timer_module:113
  assign n10875 = reg_ctla[7];
  // timer_module:117
  assign n10877 = {2'b00, prescalecounter};
  // timer_module:128
  assign n10882 = reg_ctla[2:0];
  // timer_module:128
  assign n10883 = {28'b0, n10882};  // uext
  // timer_module:129
  assign n10885 = n10883 == 31'b0000000000000000000000000000000;
  // timer_module:130
  assign n10887 = n10883 == 31'b0000000000000000000000000000001;
  // timer_module:131
  assign n10889 = n10883 == 31'b0000000000000000000000000000010;
  // timer_module:132
  assign n10891 = n10883 == 31'b0000000000000000000000000000011;
  // timer_module:133
  assign n10893 = n10883 == 31'b0000000000000000000000000000100;
  // timer_module:134
  assign n10895 = n10883 == 31'b0000000000000000000000000000101;
  // timer_module:135
  assign n10897 = n10883 == 31'b0000000000000000000000000000110;
  // timer_module:128
  assign n10898 = {n10897, n10895, n10893, n10891, n10889, n10887, n10885};
  // timer_module:128
  always @*
    case (n10898)
      7'b1000000: n10906 = 13'b0001111111111;
      7'b0100000: n10906 = 13'b0000111111111;
      7'b0010000: n10906 = 13'b0000011111111;
      7'b0001000: n10906 = 13'b0000001111111;
      7'b0000100: n10906 = 13'b0000000111111;
      7'b0000010: n10906 = 13'b0000000011111;
      7'b0000001: n10906 = 13'b0000000001111;
      default: n10906 = prescaleborder;
    endcase
  // timer_module:141
  assign n10907 = ss_timer[13:0];
  // timer_module:142
  assign n10908 = ss_timer[23:16];
  // timer_module:143
  assign n10909 = ss_timer[24];
  // timer_module:144
  assign n10910 = ss_timer[25];
  // timer_module:145
  assign n10911 = ss_timer[26];
  // timer_module:151
  assign n10912 = reg_ctla_written_delay[1];
  // timer_module:151
  assign n10914 = {2'b01, n10912};
  // timer_module:153
  assign n10915 = reg_ctla_written_delay[2:1];
  // timer_module:153
  assign n10917 = {1'b1, n10915};
  // timer_module:150
  assign n10918 = fastforward ? n10914 : n10917;
  // timer_module:156
  assign n10919 = reg_ctla_written_delay[2:1];
  // timer_module:156
  assign n10921 = {1'b0, n10919};
  // timer_module:149
  assign n10922 = reg_ctla_written ? n10918 : n10921;
  // timer_module:161
  assign n10924 = turbocnt + 2'b01;
  // timer_module:164
  assign n10925 = ~turbo;
  // timer_module:164
  assign n10927 = turbocnt == 2'b00;
  // timer_module:164
  assign n10928 = n10925 | n10927;
  // timer_module:165
  assign n10930 = {1'b0, prescaleborder};  // uext
  // timer_module:165
  assign n10931 = $unsigned(prescalecounter) >= $unsigned(n10930);
  // timer_module:167
  assign n10932 = reg_ctla[2:0];
  // timer_module:167
  assign n10934 = n10932 != 3'b111;
  // timer_module:167
  assign n10937 = n10934 ? 1'b1 : 1'b0;
  // timer_module:171
  assign n10939 = prescalecounter + 14'b00000000000001;
  // timer_module:165
  assign n10941 = n10931 ? 14'b00000000000000 : n10939;
  // timer_module:165
  assign n10943 = n10931 ? n10937 : 1'b0;
  // timer_module:163
  assign n10944 = n10947 ? n10941 : prescalecounter;
  // timer_module:164
  assign n10946 = n10928 ? n10943 : 1'b0;
  // timer_module:163
  assign n10947 = n10928 & timer_on;
  // timer_module:163
  assign n10949 = timer_on ? n10946 : 1'b0;
  // timer_module:179
  assign n10951 = ~timer_done;
  // timer_module:179
  assign n10952 = timer_reload | n10951;
  // timer_module:179
  assign n10953 = n10952 & timer_on;
  // timer_module:181
  assign n10954 = reg_ctla[2:0];
  // timer_module:181
  assign n10956 = n10954 == 3'b111;
  // timer_module:181
  assign n10957 = countup_in & n10956;
  // timer_module:181
  assign n10959 = n10957 ? 1'b1 : n10949;
  // timer_module:186
  assign n10961 = counter - 8'b00000001;
  // timer_module:187
  assign n10963 = counter == 8'b00000000;
  // timer_module:187
  assign n10964 = n10965 ? reg_bkup : n10961;
  // timer_module:187
  assign n10965 = timer_reload & n10963;
  // timer_module:179
  assign n10967 = n10976 ? 1'b1 : timer_done;
  // timer_module:187
  assign n10970 = n10963 ? 1'b1 : 1'b0;
  // timer_module:179
  assign n10971 = n10975 ? n10964 : counter;
  // timer_module:185
  assign n10972 = n10963 & n10959;
  // timer_module:185
  assign n10974 = n10959 ? n10970 : 1'b0;
  // timer_module:179
  assign n10975 = n10959 & n10953;
  // timer_module:179
  assign n10976 = n10972 & n10953;
  // timer_module:179
  assign n10978 = n10953 ? n10974 : 1'b0;
  // timer_module:206
  assign n10981 = reg_ctla_written_delay[0];
  // timer_module:207
  assign n10982 = reg_ctla[3];
  // timer_module:208
  assign n10983 = reg_ctla[6];
  // timer_module:206
  assign n10985 = n10993 ? 1'b0 : n10967;
  // timer_module:212
  assign n10986 = reg_ctla[6];
  // timer_module:212
  assign n10987 = reg_ctla[3];
  // timer_module:212
  assign n10988 = n10986 | n10987;
  // timer_module:206
  assign n10990 = n10992 ? 14'b00000000000000 : n10944;
  // timer_module:147
  assign n10991 = n11000 ? n10982 : timer_on;
  // timer_module:206
  assign n10992 = n10988 & n10981;
  // timer_module:206
  assign n10993 = n10983 & n10981;
  // timer_module:218
  assign n10994 = reg_ctlb[3];
  // timer_module:217
  assign n10995 = reg_ctlb_written ? n10994 : n10985;
  // timer_module:221
  assign n10996 = reg_cnt_written ? reg_cnt : n10971;
  // timer_module:147
  assign n10998 = ce ? 1'b0 : n11029;
  // timer_module:147
  assign n10999 = ce ? n10922 : reg_ctla_written_delay;
  // timer_module:147
  assign n11000 = n10981 & ce;
  // timer_module:147
  assign n11001 = ce ? n10996 : counter;
  // timer_module:147
  assign n11002 = ce ? n10990 : prescalecounter;
  // timer_module:147
  assign n11003 = ce ? n10995 : timer_done;
  // timer_module:147
  assign n11004 = ce ? n10978 : borrow_out;
  // timer_module:147
  assign n11005 = ce ? n10924 : turbocnt;
  // timer_module:139
  assign n11007 = reset ? n11029 : n10998;
  // timer_module:139
  assign n11008 = reset ? reg_ctla_written_delay : n10999;
  // timer_module:139
  assign n11009 = reset ? n10909 : n10991;
  // timer_module:139
  assign n11010 = reset ? n10908 : n11001;
  // timer_module:139
  assign n11011 = reset ? n10907 : n11002;
  // timer_module:139
  assign n11012 = reset ? n10910 : n11003;
  // timer_module:139
  assign n11013 = reset ? n10911 : n11004;
  // timer_module:139
  assign n11014 = reset ? turbocnt : n11005;
  // timer_module:66
  assign n11027 = {\ireg_bkup.bus_dout , \ireg_ctla.bus_dout , \ireg_cnt.bus_dout , \ireg_ctlb.bus_dout };
  // timer_module:82
  assign n11028 = {borrow_out, timer_done, timer_on, counter, n10877};
  // timer_module:126
  always @(posedge clk)
    n11029 <= n11007;
  initial
    n11029 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11030 <= n11008;
  // timer_module:126
  always @(posedge clk)
    n11031 <= n11009;
  // timer_module:126
  always @(posedge clk)
    n11032 <= n11010;
  initial
    n11032 = 8'b00000000;
  // timer_module:126
  always @(posedge clk)
    n11033 <= n11011;
  initial
    n11033 = 14'b00000000000000;
  // timer_module:126
  always @(posedge clk)
    n11034 <= n10906;
  initial
    n11034 = 13'b0000000001111;
  // timer_module:126
  always @(posedge clk)
    n11035 <= n11012;
  initial
    n11035 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11036 <= n11013;
  initial
    n11036 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n11037 <= n11014;
  initial
    n11037 = 2'b00;
endmodule

module lynx_timer_module_3_723a001074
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
   input  countup_in,
   output tick,
   output irq_out,
   output irq_onbit,
   output [7:0] debugout,
   output [15:0] debugout_pre,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_bkup;
  wire [7:0] reg_ctla;
  wire [7:0] reg_cnt;
  wire [7:0] reg_ctlb;
  wire reg_ctla_written;
  wire reg_cnt_written;
  wire reg_ctlb_written;
  wire [2:0] reg_ctla_written_delay;
  wire [7:0] reg_cnt_readback;
  wire [7:0] reg_ctlb_readback;
  wire [31:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire timer_enairq;
  wire [7:0] counter;
  wire [13:0] prescalecounter;
  wire [12:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire [26:0] ss_timer;
  wire [26:0] ss_timer_back;
  wire [63:0] \iss_timer.bus_dout ;
  wire [7:0] \ireg_bkup.bus_dout ;
  wire [7:0] \ireg_bkup.dout ;
  wire \ireg_bkup.written ;
  wire [7:0] \ireg_ctla.bus_dout ;
  wire [7:0] \ireg_ctla.dout ;
  wire [7:0] \ireg_cnt.bus_dout ;
  wire [7:0] \ireg_cnt.dout ;
  wire [7:0] \ireg_ctlb.bus_dout ;
  wire [7:0] \ireg_ctlb.dout ;
  wire [7:0] n10629;
  wire [7:0] n10630;
  wire [7:0] n10631;
  wire [7:0] n10632;
  wire [7:0] n10633;
  wire [7:0] n10634;
  wire [7:0] n10635;
  wire [3:0] n10637;
  wire [4:0] n10638;
  wire n10639;
  wire [5:0] n10640;
  wire [6:0] n10641;
  wire [7:0] n10642;
  wire [15:0] n10644;
  wire n10645;
  wire n10646;
  wire [15:0] n10648;
  wire [2:0] n10653;
  wire [30:0] n10654;
  wire n10656;
  wire n10658;
  wire n10660;
  wire n10662;
  wire n10664;
  wire n10666;
  wire n10668;
  wire [6:0] n10669;
  reg [12:0] n10677;
  wire [13:0] n10678;
  wire [7:0] n10679;
  wire n10680;
  wire n10681;
  wire n10682;
  wire n10683;
  wire [2:0] n10685;
  wire [1:0] n10686;
  wire [2:0] n10688;
  wire [2:0] n10689;
  wire [1:0] n10690;
  wire [2:0] n10692;
  wire [2:0] n10693;
  wire [1:0] n10695;
  wire n10696;
  wire n10698;
  wire n10699;
  wire [13:0] n10701;
  wire n10702;
  wire [2:0] n10703;
  wire n10705;
  wire n10708;
  wire [13:0] n10710;
  wire [13:0] n10712;
  wire n10714;
  wire [13:0] n10715;
  wire n10717;
  wire n10718;
  wire n10720;
  wire n10722;
  wire n10723;
  wire n10724;
  wire [2:0] n10725;
  wire n10727;
  wire n10728;
  wire n10730;
  wire [7:0] n10732;
  wire n10734;
  wire [7:0] n10736;
  wire n10738;
  wire n10741;
  wire n10743;
  wire [7:0] n10744;
  wire n10746;
  wire n10749;
  wire n10751;
  wire [7:0] n10752;
  wire n10753;
  wire n10755;
  wire n10757;
  wire n10759;
  wire n10760;
  wire n10762;
  wire n10765;
  wire n10766;
  wire n10767;
  wire n10769;
  wire n10770;
  wire n10771;
  wire n10772;
  wire [13:0] n10774;
  wire n10775;
  wire n10776;
  wire n10777;
  wire n10778;
  wire n10779;
  wire [7:0] n10780;
  wire n10781;
  wire [2:0] n10782;
  wire n10783;
  wire [7:0] n10784;
  wire [13:0] n10785;
  wire n10786;
  wire n10787;
  wire [1:0] n10788;
  wire n10790;
  wire [2:0] n10791;
  wire n10792;
  wire [7:0] n10793;
  wire [13:0] n10794;
  wire n10795;
  wire n10796;
  wire [1:0] n10797;
  wire [31:0] n10810;
  wire [26:0] n10811;
  reg n10812;
  reg [2:0] n10813;
  reg n10814;
  reg [7:0] n10815;
  reg [13:0] n10816;
  reg [12:0] n10817;
  reg n10818;
  reg n10819;
  reg [1:0] n10820;
  assign regbus_dout = n10635; //(module output)
  assign tick = borrow_out; //(module output)
  assign irq_out = n10812; //(module output)
  assign irq_onbit = timer_enairq; //(module output)
  assign debugout = reg_cnt_readback; //(module output)
  assign debugout_pre = n10644; //(module output)
  assign ssbus_dout = \iss_timer.bus_dout ; //(module output)
  // timer_module:51
  assign reg_bkup = \ireg_bkup.dout ;
  // timer_module:52
  assign reg_ctla = \ireg_ctla.dout ;
  // timer_module:53
  assign reg_cnt = \ireg_cnt.dout ;
  // timer_module:54
  assign reg_ctlb = \ireg_ctlb.dout ;
  // timer_module:60
  assign reg_ctla_written_delay = n10813;
  // timer_module:62
  assign reg_cnt_readback = counter;
  // timer_module:63
  assign reg_ctlb_readback = n10642;
  // timer_module:66
  assign reg_wired_or = n10810;
  // timer_module:68
  assign timer_on = n10814;
  // timer_module:69
  assign timer_reload = n10645;
  // timer_module:70
  assign timer_enairq = n10646;
  // timer_module:73
  assign counter = n10815;
  // timer_module:74
  assign prescalecounter = n10816;
  // timer_module:75
  assign prescaleborder = n10817;
  // timer_module:76
  assign timer_done = n10818;
  // timer_module:77
  assign borrow_out = n10819;
  // timer_module:78
  assign turbocnt = n10820;
  // timer_module:82
  assign ss_timer_back = n10811;
  // timer_module:86
  lynx_ereg_ss_3_f02025db7b iss_timer (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_timer_back),
    .bus_dout(\iss_timer.bus_dout ),
    .dout(ss_timer));
  // timer_module:89
  lynx_ereg_0_a64e8f2b79 ireg_bkup (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_bkup),
    .bus_dout(\ireg_bkup.bus_dout ),
    .dout(\ireg_bkup.dout ),
    .written());
  // timer_module:90
  lynx_ereg_0_7a34f2d251 ireg_ctla (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctla),
    .bus_dout(\ireg_ctla.bus_dout ),
    .dout(\ireg_ctla.dout ),
    .written(reg_ctla_written));
  // timer_module:91
  lynx_ereg_0_4eb48676c6 ireg_cnt (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_cnt_readback),
    .bus_dout(\ireg_cnt.bus_dout ),
    .dout(\ireg_cnt.dout ),
    .written(reg_cnt_written));
  // timer_module:92
  lynx_ereg_0_ea77e0dec1 ireg_ctlb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctlb_readback),
    .bus_dout(\ireg_ctlb.bus_dout ),
    .dout(\ireg_ctlb.dout ),
    .written(reg_ctlb_written));
  // timer_module:97
  assign n10629 = reg_wired_or[31:24];
  // timer_module:99
  assign n10630 = reg_wired_or[23:16];
  // timer_module:99
  assign n10631 = n10629 | n10630;
  // timer_module:99
  assign n10632 = reg_wired_or[15:8];
  // timer_module:99
  assign n10633 = n10631 | n10632;
  // timer_module:99
  assign n10634 = reg_wired_or[7:0];
  // timer_module:99
  assign n10635 = n10633 | n10634;
  // timer_module:104
  assign n10637 = reg_ctlb[7:4];
  // timer_module:104
  assign n10638 = {n10637, timer_done};
  // timer_module:104
  assign n10639 = reg_ctlb[2];
  // timer_module:104
  assign n10640 = {n10638, n10639};
  // timer_module:104
  assign n10641 = {n10640, countup_in};
  // timer_module:104
  assign n10642 = {n10641, borrow_out};
  // timer_module:108
  assign n10644 = {2'b00, prescalecounter};
  // timer_module:112
  assign n10645 = reg_ctla[4];
  // timer_module:113
  assign n10646 = reg_ctla[7];
  // timer_module:117
  assign n10648 = {2'b00, prescalecounter};
  // timer_module:128
  assign n10653 = reg_ctla[2:0];
  // timer_module:128
  assign n10654 = {28'b0, n10653};  // uext
  // timer_module:129
  assign n10656 = n10654 == 31'b0000000000000000000000000000000;
  // timer_module:130
  assign n10658 = n10654 == 31'b0000000000000000000000000000001;
  // timer_module:131
  assign n10660 = n10654 == 31'b0000000000000000000000000000010;
  // timer_module:132
  assign n10662 = n10654 == 31'b0000000000000000000000000000011;
  // timer_module:133
  assign n10664 = n10654 == 31'b0000000000000000000000000000100;
  // timer_module:134
  assign n10666 = n10654 == 31'b0000000000000000000000000000101;
  // timer_module:135
  assign n10668 = n10654 == 31'b0000000000000000000000000000110;
  // timer_module:128
  assign n10669 = {n10668, n10666, n10664, n10662, n10660, n10658, n10656};
  // timer_module:128
  always @*
    case (n10669)
      7'b1000000: n10677 = 13'b0001111111111;
      7'b0100000: n10677 = 13'b0000111111111;
      7'b0010000: n10677 = 13'b0000011111111;
      7'b0001000: n10677 = 13'b0000001111111;
      7'b0000100: n10677 = 13'b0000000111111;
      7'b0000010: n10677 = 13'b0000000011111;
      7'b0000001: n10677 = 13'b0000000001111;
      default: n10677 = prescaleborder;
    endcase
  // timer_module:141
  assign n10678 = ss_timer[13:0];
  // timer_module:142
  assign n10679 = ss_timer[23:16];
  // timer_module:143
  assign n10680 = ss_timer[24];
  // timer_module:144
  assign n10681 = ss_timer[25];
  // timer_module:145
  assign n10682 = ss_timer[26];
  // timer_module:151
  assign n10683 = reg_ctla_written_delay[1];
  // timer_module:151
  assign n10685 = {2'b01, n10683};
  // timer_module:153
  assign n10686 = reg_ctla_written_delay[2:1];
  // timer_module:153
  assign n10688 = {1'b1, n10686};
  // timer_module:150
  assign n10689 = fastforward ? n10685 : n10688;
  // timer_module:156
  assign n10690 = reg_ctla_written_delay[2:1];
  // timer_module:156
  assign n10692 = {1'b0, n10690};
  // timer_module:149
  assign n10693 = reg_ctla_written ? n10689 : n10692;
  // timer_module:161
  assign n10695 = turbocnt + 2'b01;
  // timer_module:164
  assign n10696 = ~turbo;
  // timer_module:164
  assign n10698 = turbocnt == 2'b00;
  // timer_module:164
  assign n10699 = n10696 | n10698;
  // timer_module:165
  assign n10701 = {1'b0, prescaleborder};  // uext
  // timer_module:165
  assign n10702 = $unsigned(prescalecounter) >= $unsigned(n10701);
  // timer_module:167
  assign n10703 = reg_ctla[2:0];
  // timer_module:167
  assign n10705 = n10703 != 3'b111;
  // timer_module:167
  assign n10708 = n10705 ? 1'b1 : 1'b0;
  // timer_module:171
  assign n10710 = prescalecounter + 14'b00000000000001;
  // timer_module:165
  assign n10712 = n10702 ? 14'b00000000000000 : n10710;
  // timer_module:165
  assign n10714 = n10702 ? n10708 : 1'b0;
  // timer_module:163
  assign n10715 = n10718 ? n10712 : prescalecounter;
  // timer_module:164
  assign n10717 = n10699 ? n10714 : 1'b0;
  // timer_module:163
  assign n10718 = n10699 & timer_on;
  // timer_module:163
  assign n10720 = timer_on ? n10717 : 1'b0;
  // timer_module:179
  assign n10722 = ~timer_done;
  // timer_module:179
  assign n10723 = timer_reload | n10722;
  // timer_module:179
  assign n10724 = n10723 & timer_on;
  // timer_module:181
  assign n10725 = reg_ctla[2:0];
  // timer_module:181
  assign n10727 = n10725 == 3'b111;
  // timer_module:181
  assign n10728 = countup_in & n10727;
  // timer_module:181
  assign n10730 = n10728 ? 1'b1 : n10720;
  // timer_module:186
  assign n10732 = counter - 8'b00000001;
  // timer_module:187
  assign n10734 = counter == 8'b00000000;
  // timer_module:192
  assign n10736 = timer_reload ? reg_bkup : 8'b00000000;
  // timer_module:198
  assign n10738 = 1'b1 & timer_enairq;
  // timer_module:198
  assign n10741 = n10738 ? 1'b1 : 1'b0;
  // timer_module:187
  assign n10743 = n10734 ? n10741 : 1'b0;
  // timer_module:187
  assign n10744 = n10734 ? n10736 : n10732;
  // timer_module:179
  assign n10746 = n10760 ? 1'b1 : timer_done;
  // timer_module:187
  assign n10749 = n10734 ? 1'b1 : 1'b0;
  // timer_module:185
  assign n10751 = n10730 ? n10743 : 1'b0;
  // timer_module:179
  assign n10752 = n10759 ? n10744 : counter;
  // timer_module:185
  assign n10753 = n10734 & n10730;
  // timer_module:185
  assign n10755 = n10730 ? n10749 : 1'b0;
  // timer_module:179
  assign n10757 = n10724 ? n10751 : 1'b0;
  // timer_module:179
  assign n10759 = n10730 & n10724;
  // timer_module:179
  assign n10760 = n10753 & n10724;
  // timer_module:179
  assign n10762 = n10724 ? n10755 : 1'b0;
  // timer_module:206
  assign n10765 = reg_ctla_written_delay[0];
  // timer_module:207
  assign n10766 = reg_ctla[3];
  // timer_module:208
  assign n10767 = reg_ctla[6];
  // timer_module:206
  assign n10769 = n10777 ? 1'b0 : n10746;
  // timer_module:212
  assign n10770 = reg_ctla[6];
  // timer_module:212
  assign n10771 = reg_ctla[3];
  // timer_module:212
  assign n10772 = n10770 | n10771;
  // timer_module:206
  assign n10774 = n10776 ? 14'b00000000000000 : n10715;
  // timer_module:147
  assign n10775 = n10783 ? n10766 : timer_on;
  // timer_module:206
  assign n10776 = n10772 & n10765;
  // timer_module:206
  assign n10777 = n10767 & n10765;
  // timer_module:218
  assign n10778 = reg_ctlb[3];
  // timer_module:217
  assign n10779 = reg_ctlb_written ? n10778 : n10769;
  // timer_module:221
  assign n10780 = reg_cnt_written ? reg_cnt : n10752;
  // timer_module:147
  assign n10781 = ce ? n10757 : n10812;
  // timer_module:147
  assign n10782 = ce ? n10693 : reg_ctla_written_delay;
  // timer_module:147
  assign n10783 = n10765 & ce;
  // timer_module:147
  assign n10784 = ce ? n10780 : counter;
  // timer_module:147
  assign n10785 = ce ? n10774 : prescalecounter;
  // timer_module:147
  assign n10786 = ce ? n10779 : timer_done;
  // timer_module:147
  assign n10787 = ce ? n10762 : borrow_out;
  // timer_module:147
  assign n10788 = ce ? n10695 : turbocnt;
  // timer_module:139
  assign n10790 = reset ? n10812 : n10781;
  // timer_module:139
  assign n10791 = reset ? reg_ctla_written_delay : n10782;
  // timer_module:139
  assign n10792 = reset ? n10680 : n10775;
  // timer_module:139
  assign n10793 = reset ? n10679 : n10784;
  // timer_module:139
  assign n10794 = reset ? n10678 : n10785;
  // timer_module:139
  assign n10795 = reset ? n10681 : n10786;
  // timer_module:139
  assign n10796 = reset ? n10682 : n10787;
  // timer_module:139
  assign n10797 = reset ? turbocnt : n10788;
  // timer_module:66
  assign n10810 = {\ireg_bkup.bus_dout , \ireg_ctla.bus_dout , \ireg_cnt.bus_dout , \ireg_ctlb.bus_dout };
  // timer_module:82
  assign n10811 = {borrow_out, timer_done, timer_on, counter, n10648};
  // timer_module:126
  always @(posedge clk)
    n10812 <= n10790;
  initial
    n10812 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10813 <= n10791;
  // timer_module:126
  always @(posedge clk)
    n10814 <= n10792;
  // timer_module:126
  always @(posedge clk)
    n10815 <= n10793;
  initial
    n10815 = 8'b00000000;
  // timer_module:126
  always @(posedge clk)
    n10816 <= n10794;
  initial
    n10816 = 14'b00000000000000;
  // timer_module:126
  always @(posedge clk)
    n10817 <= n10677;
  initial
    n10817 = 13'b0000000001111;
  // timer_module:126
  always @(posedge clk)
    n10818 <= n10795;
  initial
    n10818 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10819 <= n10796;
  initial
    n10819 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10820 <= n10797;
  initial
    n10820 = 2'b00;
endmodule

module lynx_timer_module_2_fa81b2f45b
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
   input  countup_in,
   output tick,
   output irq_out,
   output irq_onbit,
   output [7:0] debugout,
   output [15:0] debugout_pre,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_bkup;
  wire [7:0] reg_ctla;
  wire [7:0] reg_cnt;
  wire [7:0] reg_ctlb;
  wire reg_ctla_written;
  wire reg_cnt_written;
  wire reg_ctlb_written;
  wire [2:0] reg_ctla_written_delay;
  wire [7:0] reg_cnt_readback;
  wire [7:0] reg_ctlb_readback;
  wire [31:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire timer_enairq;
  wire [7:0] counter;
  wire [13:0] prescalecounter;
  wire [12:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire [26:0] ss_timer;
  wire [26:0] ss_timer_back;
  wire [63:0] \iss_timer.bus_dout ;
  wire [7:0] \ireg_bkup.bus_dout ;
  wire [7:0] \ireg_bkup.dout ;
  wire \ireg_bkup.written ;
  wire [7:0] \ireg_ctla.bus_dout ;
  wire [7:0] \ireg_ctla.dout ;
  wire [7:0] \ireg_cnt.bus_dout ;
  wire [7:0] \ireg_cnt.dout ;
  wire [7:0] \ireg_ctlb.bus_dout ;
  wire [7:0] \ireg_ctlb.dout ;
  wire [7:0] n10401;
  wire [7:0] n10402;
  wire [7:0] n10403;
  wire [7:0] n10404;
  wire [7:0] n10405;
  wire [7:0] n10406;
  wire [7:0] n10407;
  wire [3:0] n10409;
  wire [4:0] n10410;
  wire n10411;
  wire [5:0] n10412;
  wire [6:0] n10413;
  wire [7:0] n10414;
  wire [15:0] n10416;
  wire n10417;
  wire n10418;
  wire [15:0] n10420;
  wire [2:0] n10425;
  wire [30:0] n10426;
  wire n10428;
  wire n10430;
  wire n10432;
  wire n10434;
  wire n10436;
  wire n10438;
  wire n10440;
  wire [6:0] n10441;
  reg [12:0] n10449;
  wire [13:0] n10450;
  wire [7:0] n10451;
  wire n10452;
  wire n10453;
  wire n10454;
  wire n10455;
  wire [2:0] n10457;
  wire [1:0] n10458;
  wire [2:0] n10460;
  wire [2:0] n10461;
  wire [1:0] n10462;
  wire [2:0] n10464;
  wire [2:0] n10465;
  wire [1:0] n10467;
  wire n10468;
  wire n10470;
  wire n10471;
  wire [13:0] n10473;
  wire n10474;
  wire [2:0] n10475;
  wire n10477;
  wire n10480;
  wire [13:0] n10482;
  wire [13:0] n10484;
  wire n10486;
  wire [13:0] n10487;
  wire n10489;
  wire n10490;
  wire n10492;
  wire n10494;
  wire n10495;
  wire n10496;
  wire [2:0] n10497;
  wire n10499;
  wire n10500;
  wire n10502;
  wire [7:0] n10504;
  wire n10506;
  wire [7:0] n10507;
  wire n10509;
  wire n10512;
  wire n10514;
  wire n10515;
  wire n10517;
  wire n10520;
  wire n10522;
  wire [7:0] n10523;
  wire n10524;
  wire n10526;
  wire n10528;
  wire n10530;
  wire n10531;
  wire n10533;
  wire n10536;
  wire n10537;
  wire n10538;
  wire n10540;
  wire n10541;
  wire n10542;
  wire n10543;
  wire [13:0] n10545;
  wire n10546;
  wire n10547;
  wire n10548;
  wire n10549;
  wire n10550;
  wire [7:0] n10551;
  wire n10552;
  wire [2:0] n10553;
  wire n10554;
  wire [7:0] n10555;
  wire [13:0] n10556;
  wire n10557;
  wire n10558;
  wire [1:0] n10559;
  wire n10561;
  wire [2:0] n10562;
  wire n10563;
  wire [7:0] n10564;
  wire [13:0] n10565;
  wire n10566;
  wire n10567;
  wire [1:0] n10568;
  wire [31:0] n10581;
  wire [26:0] n10582;
  reg n10583;
  reg [2:0] n10584;
  reg n10585;
  reg [7:0] n10586;
  reg [13:0] n10587;
  reg [12:0] n10588;
  reg n10589;
  reg n10590;
  reg [1:0] n10591;
  assign regbus_dout = n10407; //(module output)
  assign tick = borrow_out; //(module output)
  assign irq_out = n10583; //(module output)
  assign irq_onbit = timer_enairq; //(module output)
  assign debugout = reg_cnt_readback; //(module output)
  assign debugout_pre = n10416; //(module output)
  assign ssbus_dout = \iss_timer.bus_dout ; //(module output)
  // timer_module:51
  assign reg_bkup = \ireg_bkup.dout ;
  // timer_module:52
  assign reg_ctla = \ireg_ctla.dout ;
  // timer_module:53
  assign reg_cnt = \ireg_cnt.dout ;
  // timer_module:54
  assign reg_ctlb = \ireg_ctlb.dout ;
  // timer_module:60
  assign reg_ctla_written_delay = n10584;
  // timer_module:62
  assign reg_cnt_readback = counter;
  // timer_module:63
  assign reg_ctlb_readback = n10414;
  // timer_module:66
  assign reg_wired_or = n10581;
  // timer_module:68
  assign timer_on = n10585;
  // timer_module:69
  assign timer_reload = n10417;
  // timer_module:70
  assign timer_enairq = n10418;
  // timer_module:73
  assign counter = n10586;
  // timer_module:74
  assign prescalecounter = n10587;
  // timer_module:75
  assign prescaleborder = n10588;
  // timer_module:76
  assign timer_done = n10589;
  // timer_module:77
  assign borrow_out = n10590;
  // timer_module:78
  assign turbocnt = n10591;
  // timer_module:82
  assign ss_timer_back = n10582;
  // timer_module:86
  lynx_ereg_ss_2_f02025db7b iss_timer (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_timer_back),
    .bus_dout(\iss_timer.bus_dout ),
    .dout(ss_timer));
  // timer_module:89
  lynx_ereg_0_a2d5c604cb ireg_bkup (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_bkup),
    .bus_dout(\ireg_bkup.bus_dout ),
    .dout(\ireg_bkup.dout ),
    .written());
  // timer_module:90
  lynx_ereg_0_72abddb71c ireg_ctla (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctla),
    .bus_dout(\ireg_ctla.bus_dout ),
    .dout(\ireg_ctla.dout ),
    .written(reg_ctla_written));
  // timer_module:91
  lynx_ereg_0_99fcd40e0d ireg_cnt (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_cnt_readback),
    .bus_dout(\ireg_cnt.bus_dout ),
    .dout(\ireg_cnt.dout ),
    .written(reg_cnt_written));
  // timer_module:92
  lynx_ereg_0_aca9222e72 ireg_ctlb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctlb_readback),
    .bus_dout(\ireg_ctlb.bus_dout ),
    .dout(\ireg_ctlb.dout ),
    .written(reg_ctlb_written));
  // timer_module:97
  assign n10401 = reg_wired_or[31:24];
  // timer_module:99
  assign n10402 = reg_wired_or[23:16];
  // timer_module:99
  assign n10403 = n10401 | n10402;
  // timer_module:99
  assign n10404 = reg_wired_or[15:8];
  // timer_module:99
  assign n10405 = n10403 | n10404;
  // timer_module:99
  assign n10406 = reg_wired_or[7:0];
  // timer_module:99
  assign n10407 = n10405 | n10406;
  // timer_module:104
  assign n10409 = reg_ctlb[7:4];
  // timer_module:104
  assign n10410 = {n10409, timer_done};
  // timer_module:104
  assign n10411 = reg_ctlb[2];
  // timer_module:104
  assign n10412 = {n10410, n10411};
  // timer_module:104
  assign n10413 = {n10412, countup_in};
  // timer_module:104
  assign n10414 = {n10413, borrow_out};
  // timer_module:108
  assign n10416 = {2'b00, prescalecounter};
  // timer_module:112
  assign n10417 = reg_ctla[4];
  // timer_module:113
  assign n10418 = reg_ctla[7];
  // timer_module:117
  assign n10420 = {2'b00, prescalecounter};
  // timer_module:128
  assign n10425 = reg_ctla[2:0];
  // timer_module:128
  assign n10426 = {28'b0, n10425};  // uext
  // timer_module:129
  assign n10428 = n10426 == 31'b0000000000000000000000000000000;
  // timer_module:130
  assign n10430 = n10426 == 31'b0000000000000000000000000000001;
  // timer_module:131
  assign n10432 = n10426 == 31'b0000000000000000000000000000010;
  // timer_module:132
  assign n10434 = n10426 == 31'b0000000000000000000000000000011;
  // timer_module:133
  assign n10436 = n10426 == 31'b0000000000000000000000000000100;
  // timer_module:134
  assign n10438 = n10426 == 31'b0000000000000000000000000000101;
  // timer_module:135
  assign n10440 = n10426 == 31'b0000000000000000000000000000110;
  // timer_module:128
  assign n10441 = {n10440, n10438, n10436, n10434, n10432, n10430, n10428};
  // timer_module:128
  always @*
    case (n10441)
      7'b1000000: n10449 = 13'b0001111111111;
      7'b0100000: n10449 = 13'b0000111111111;
      7'b0010000: n10449 = 13'b0000011111111;
      7'b0001000: n10449 = 13'b0000001111111;
      7'b0000100: n10449 = 13'b0000000111111;
      7'b0000010: n10449 = 13'b0000000011111;
      7'b0000001: n10449 = 13'b0000000001111;
      default: n10449 = prescaleborder;
    endcase
  // timer_module:141
  assign n10450 = ss_timer[13:0];
  // timer_module:142
  assign n10451 = ss_timer[23:16];
  // timer_module:143
  assign n10452 = ss_timer[24];
  // timer_module:144
  assign n10453 = ss_timer[25];
  // timer_module:145
  assign n10454 = ss_timer[26];
  // timer_module:151
  assign n10455 = reg_ctla_written_delay[1];
  // timer_module:151
  assign n10457 = {2'b01, n10455};
  // timer_module:153
  assign n10458 = reg_ctla_written_delay[2:1];
  // timer_module:153
  assign n10460 = {1'b1, n10458};
  // timer_module:150
  assign n10461 = fastforward ? n10457 : n10460;
  // timer_module:156
  assign n10462 = reg_ctla_written_delay[2:1];
  // timer_module:156
  assign n10464 = {1'b0, n10462};
  // timer_module:149
  assign n10465 = reg_ctla_written ? n10461 : n10464;
  // timer_module:161
  assign n10467 = turbocnt + 2'b01;
  // timer_module:164
  assign n10468 = ~turbo;
  // timer_module:164
  assign n10470 = turbocnt == 2'b00;
  // timer_module:164
  assign n10471 = n10468 | n10470;
  // timer_module:165
  assign n10473 = {1'b0, prescaleborder};  // uext
  // timer_module:165
  assign n10474 = $unsigned(prescalecounter) >= $unsigned(n10473);
  // timer_module:167
  assign n10475 = reg_ctla[2:0];
  // timer_module:167
  assign n10477 = n10475 != 3'b111;
  // timer_module:167
  assign n10480 = n10477 ? 1'b1 : 1'b0;
  // timer_module:171
  assign n10482 = prescalecounter + 14'b00000000000001;
  // timer_module:165
  assign n10484 = n10474 ? 14'b00000000000000 : n10482;
  // timer_module:165
  assign n10486 = n10474 ? n10480 : 1'b0;
  // timer_module:163
  assign n10487 = n10490 ? n10484 : prescalecounter;
  // timer_module:164
  assign n10489 = n10471 ? n10486 : 1'b0;
  // timer_module:163
  assign n10490 = n10471 & timer_on;
  // timer_module:163
  assign n10492 = timer_on ? n10489 : 1'b0;
  // timer_module:179
  assign n10494 = ~timer_done;
  // timer_module:179
  assign n10495 = timer_reload | n10494;
  // timer_module:179
  assign n10496 = n10495 & timer_on;
  // timer_module:181
  assign n10497 = reg_ctla[2:0];
  // timer_module:181
  assign n10499 = n10497 == 3'b111;
  // timer_module:181
  assign n10500 = countup_in & n10499;
  // timer_module:181
  assign n10502 = n10500 ? 1'b1 : n10492;
  // timer_module:186
  assign n10504 = counter - 8'b00000001;
  // timer_module:187
  assign n10506 = counter == 8'b00000000;
  // timer_module:187
  assign n10507 = n10515 ? reg_bkup : n10504;
  // timer_module:198
  assign n10509 = 1'b1 & timer_enairq;
  // timer_module:198
  assign n10512 = n10509 ? 1'b1 : 1'b0;
  // timer_module:187
  assign n10514 = n10506 ? n10512 : 1'b0;
  // timer_module:187
  assign n10515 = timer_reload & n10506;
  // timer_module:179
  assign n10517 = n10531 ? 1'b1 : timer_done;
  // timer_module:187
  assign n10520 = n10506 ? 1'b1 : 1'b0;
  // timer_module:185
  assign n10522 = n10502 ? n10514 : 1'b0;
  // timer_module:179
  assign n10523 = n10530 ? n10507 : counter;
  // timer_module:185
  assign n10524 = n10506 & n10502;
  // timer_module:185
  assign n10526 = n10502 ? n10520 : 1'b0;
  // timer_module:179
  assign n10528 = n10496 ? n10522 : 1'b0;
  // timer_module:179
  assign n10530 = n10502 & n10496;
  // timer_module:179
  assign n10531 = n10524 & n10496;
  // timer_module:179
  assign n10533 = n10496 ? n10526 : 1'b0;
  // timer_module:206
  assign n10536 = reg_ctla_written_delay[0];
  // timer_module:207
  assign n10537 = reg_ctla[3];
  // timer_module:208
  assign n10538 = reg_ctla[6];
  // timer_module:206
  assign n10540 = n10548 ? 1'b0 : n10517;
  // timer_module:212
  assign n10541 = reg_ctla[6];
  // timer_module:212
  assign n10542 = reg_ctla[3];
  // timer_module:212
  assign n10543 = n10541 | n10542;
  // timer_module:206
  assign n10545 = n10547 ? 14'b00000000000000 : n10487;
  // timer_module:147
  assign n10546 = n10554 ? n10537 : timer_on;
  // timer_module:206
  assign n10547 = n10543 & n10536;
  // timer_module:206
  assign n10548 = n10538 & n10536;
  // timer_module:218
  assign n10549 = reg_ctlb[3];
  // timer_module:217
  assign n10550 = reg_ctlb_written ? n10549 : n10540;
  // timer_module:221
  assign n10551 = reg_cnt_written ? reg_cnt : n10523;
  // timer_module:147
  assign n10552 = ce ? n10528 : n10583;
  // timer_module:147
  assign n10553 = ce ? n10465 : reg_ctla_written_delay;
  // timer_module:147
  assign n10554 = n10536 & ce;
  // timer_module:147
  assign n10555 = ce ? n10551 : counter;
  // timer_module:147
  assign n10556 = ce ? n10545 : prescalecounter;
  // timer_module:147
  assign n10557 = ce ? n10550 : timer_done;
  // timer_module:147
  assign n10558 = ce ? n10533 : borrow_out;
  // timer_module:147
  assign n10559 = ce ? n10467 : turbocnt;
  // timer_module:139
  assign n10561 = reset ? n10583 : n10552;
  // timer_module:139
  assign n10562 = reset ? reg_ctla_written_delay : n10553;
  // timer_module:139
  assign n10563 = reset ? n10452 : n10546;
  // timer_module:139
  assign n10564 = reset ? n10451 : n10555;
  // timer_module:139
  assign n10565 = reset ? n10450 : n10556;
  // timer_module:139
  assign n10566 = reset ? n10453 : n10557;
  // timer_module:139
  assign n10567 = reset ? n10454 : n10558;
  // timer_module:139
  assign n10568 = reset ? turbocnt : n10559;
  // timer_module:66
  assign n10581 = {\ireg_bkup.bus_dout , \ireg_ctla.bus_dout , \ireg_cnt.bus_dout , \ireg_ctlb.bus_dout };
  // timer_module:82
  assign n10582 = {borrow_out, timer_done, timer_on, counter, n10420};
  // timer_module:126
  always @(posedge clk)
    n10583 <= n10561;
  initial
    n10583 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10584 <= n10562;
  // timer_module:126
  always @(posedge clk)
    n10585 <= n10563;
  // timer_module:126
  always @(posedge clk)
    n10586 <= n10564;
  initial
    n10586 = 8'b00000000;
  // timer_module:126
  always @(posedge clk)
    n10587 <= n10565;
  initial
    n10587 = 14'b00000000000000;
  // timer_module:126
  always @(posedge clk)
    n10588 <= n10449;
  initial
    n10588 = 13'b0000000001111;
  // timer_module:126
  always @(posedge clk)
    n10589 <= n10566;
  initial
    n10589 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10590 <= n10567;
  initial
    n10590 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10591 <= n10568;
  initial
    n10591 = 2'b00;
endmodule

module lynx_timer_module_1_40d5a922e5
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
   input  countup_in,
   output tick,
   output irq_out,
   output irq_onbit,
   output [7:0] debugout,
   output [15:0] debugout_pre,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_bkup;
  wire [7:0] reg_ctla;
  wire [7:0] reg_cnt;
  wire [7:0] reg_ctlb;
  wire reg_ctla_written;
  wire reg_cnt_written;
  wire reg_ctlb_written;
  wire [2:0] reg_ctla_written_delay;
  wire [7:0] reg_cnt_readback;
  wire [7:0] reg_ctlb_readback;
  wire [31:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire timer_enairq;
  wire [7:0] counter;
  wire [13:0] prescalecounter;
  wire [12:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire [26:0] ss_timer;
  wire [26:0] ss_timer_back;
  wire [63:0] \iss_timer.bus_dout ;
  wire [7:0] \ireg_bkup.bus_dout ;
  wire [7:0] \ireg_bkup.dout ;
  wire \ireg_bkup.written ;
  wire [7:0] \ireg_ctla.bus_dout ;
  wire [7:0] \ireg_ctla.dout ;
  wire [7:0] \ireg_cnt.bus_dout ;
  wire [7:0] \ireg_cnt.dout ;
  wire [7:0] \ireg_ctlb.bus_dout ;
  wire [7:0] \ireg_ctlb.dout ;
  wire [7:0] n10172;
  wire [7:0] n10173;
  wire [7:0] n10174;
  wire [7:0] n10175;
  wire [7:0] n10176;
  wire [7:0] n10177;
  wire [7:0] n10178;
  wire [3:0] n10180;
  wire [4:0] n10181;
  wire n10182;
  wire [5:0] n10183;
  wire [6:0] n10184;
  wire [7:0] n10185;
  wire [15:0] n10187;
  wire n10188;
  wire n10189;
  wire [15:0] n10191;
  wire [2:0] n10196;
  wire [30:0] n10197;
  wire n10199;
  wire n10201;
  wire n10203;
  wire n10205;
  wire n10207;
  wire n10209;
  wire n10211;
  wire [6:0] n10212;
  reg [12:0] n10220;
  wire [13:0] n10221;
  wire [7:0] n10222;
  wire n10223;
  wire n10224;
  wire n10225;
  wire n10226;
  wire [2:0] n10228;
  wire [1:0] n10229;
  wire [2:0] n10231;
  wire [2:0] n10232;
  wire [1:0] n10233;
  wire [2:0] n10235;
  wire [2:0] n10236;
  wire [1:0] n10238;
  wire n10239;
  wire n10241;
  wire n10242;
  wire [13:0] n10244;
  wire n10245;
  wire [2:0] n10246;
  wire n10248;
  wire n10251;
  wire [13:0] n10253;
  wire [13:0] n10255;
  wire n10257;
  wire [13:0] n10258;
  wire n10260;
  wire n10261;
  wire n10263;
  wire n10265;
  wire n10266;
  wire n10267;
  wire [2:0] n10268;
  wire n10270;
  wire n10271;
  wire n10273;
  wire [7:0] n10275;
  wire n10277;
  wire [7:0] n10279;
  wire n10281;
  wire n10284;
  wire n10286;
  wire [7:0] n10287;
  wire n10289;
  wire n10292;
  wire n10294;
  wire [7:0] n10295;
  wire n10296;
  wire n10298;
  wire n10300;
  wire n10302;
  wire n10303;
  wire n10305;
  wire n10308;
  wire n10309;
  wire n10310;
  wire n10312;
  wire n10313;
  wire n10314;
  wire n10315;
  wire [13:0] n10317;
  wire n10318;
  wire n10319;
  wire n10320;
  wire n10321;
  wire n10322;
  wire [7:0] n10323;
  wire n10324;
  wire [2:0] n10325;
  wire n10326;
  wire [7:0] n10327;
  wire [13:0] n10328;
  wire n10329;
  wire n10330;
  wire [1:0] n10331;
  wire n10333;
  wire [2:0] n10334;
  wire n10335;
  wire [7:0] n10336;
  wire [13:0] n10337;
  wire n10338;
  wire n10339;
  wire [1:0] n10340;
  wire [31:0] n10353;
  wire [26:0] n10354;
  reg n10355;
  reg [2:0] n10356;
  reg n10357;
  reg [7:0] n10358;
  reg [13:0] n10359;
  reg [12:0] n10360;
  reg n10361;
  reg n10362;
  reg [1:0] n10363;
  assign regbus_dout = n10178; //(module output)
  assign tick = borrow_out; //(module output)
  assign irq_out = n10355; //(module output)
  assign irq_onbit = timer_enairq; //(module output)
  assign debugout = reg_cnt_readback; //(module output)
  assign debugout_pre = n10187; //(module output)
  assign ssbus_dout = \iss_timer.bus_dout ; //(module output)
  // timer_module:51
  assign reg_bkup = \ireg_bkup.dout ;
  // timer_module:52
  assign reg_ctla = \ireg_ctla.dout ;
  // timer_module:53
  assign reg_cnt = \ireg_cnt.dout ;
  // timer_module:54
  assign reg_ctlb = \ireg_ctlb.dout ;
  // timer_module:60
  assign reg_ctla_written_delay = n10356;
  // timer_module:62
  assign reg_cnt_readback = counter;
  // timer_module:63
  assign reg_ctlb_readback = n10185;
  // timer_module:66
  assign reg_wired_or = n10353;
  // timer_module:68
  assign timer_on = n10357;
  // timer_module:69
  assign timer_reload = n10188;
  // timer_module:70
  assign timer_enairq = n10189;
  // timer_module:73
  assign counter = n10358;
  // timer_module:74
  assign prescalecounter = n10359;
  // timer_module:75
  assign prescaleborder = n10360;
  // timer_module:76
  assign timer_done = n10361;
  // timer_module:77
  assign borrow_out = n10362;
  // timer_module:78
  assign turbocnt = n10363;
  // timer_module:82
  assign ss_timer_back = n10354;
  // timer_module:86
  lynx_ereg_ss_1_f02025db7b iss_timer (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_timer_back),
    .bus_dout(\iss_timer.bus_dout ),
    .dout(ss_timer));
  // timer_module:89
  lynx_ereg_0_64d8158e97 ireg_bkup (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_bkup),
    .bus_dout(\ireg_bkup.bus_dout ),
    .dout(\ireg_bkup.dout ),
    .written());
  // timer_module:90
  lynx_ereg_0_51bd0e1c9c ireg_ctla (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctla),
    .bus_dout(\ireg_ctla.bus_dout ),
    .dout(\ireg_ctla.dout ),
    .written(reg_ctla_written));
  // timer_module:91
  lynx_ereg_0_3b1b3c5bf2 ireg_cnt (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_cnt_readback),
    .bus_dout(\ireg_cnt.bus_dout ),
    .dout(\ireg_cnt.dout ),
    .written(reg_cnt_written));
  // timer_module:92
  lynx_ereg_0_32e16d165e ireg_ctlb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctlb_readback),
    .bus_dout(\ireg_ctlb.bus_dout ),
    .dout(\ireg_ctlb.dout ),
    .written(reg_ctlb_written));
  // timer_module:97
  assign n10172 = reg_wired_or[31:24];
  // timer_module:99
  assign n10173 = reg_wired_or[23:16];
  // timer_module:99
  assign n10174 = n10172 | n10173;
  // timer_module:99
  assign n10175 = reg_wired_or[15:8];
  // timer_module:99
  assign n10176 = n10174 | n10175;
  // timer_module:99
  assign n10177 = reg_wired_or[7:0];
  // timer_module:99
  assign n10178 = n10176 | n10177;
  // timer_module:104
  assign n10180 = reg_ctlb[7:4];
  // timer_module:104
  assign n10181 = {n10180, timer_done};
  // timer_module:104
  assign n10182 = reg_ctlb[2];
  // timer_module:104
  assign n10183 = {n10181, n10182};
  // timer_module:104
  assign n10184 = {n10183, countup_in};
  // timer_module:104
  assign n10185 = {n10184, borrow_out};
  // timer_module:108
  assign n10187 = {2'b00, prescalecounter};
  // timer_module:112
  assign n10188 = reg_ctla[4];
  // timer_module:113
  assign n10189 = reg_ctla[7];
  // timer_module:117
  assign n10191 = {2'b00, prescalecounter};
  // timer_module:128
  assign n10196 = reg_ctla[2:0];
  // timer_module:128
  assign n10197 = {28'b0, n10196};  // uext
  // timer_module:129
  assign n10199 = n10197 == 31'b0000000000000000000000000000000;
  // timer_module:130
  assign n10201 = n10197 == 31'b0000000000000000000000000000001;
  // timer_module:131
  assign n10203 = n10197 == 31'b0000000000000000000000000000010;
  // timer_module:132
  assign n10205 = n10197 == 31'b0000000000000000000000000000011;
  // timer_module:133
  assign n10207 = n10197 == 31'b0000000000000000000000000000100;
  // timer_module:134
  assign n10209 = n10197 == 31'b0000000000000000000000000000101;
  // timer_module:135
  assign n10211 = n10197 == 31'b0000000000000000000000000000110;
  // timer_module:128
  assign n10212 = {n10211, n10209, n10207, n10205, n10203, n10201, n10199};
  // timer_module:128
  always @*
    case (n10212)
      7'b1000000: n10220 = 13'b0001111111111;
      7'b0100000: n10220 = 13'b0000111111111;
      7'b0010000: n10220 = 13'b0000011111111;
      7'b0001000: n10220 = 13'b0000001111111;
      7'b0000100: n10220 = 13'b0000000111111;
      7'b0000010: n10220 = 13'b0000000011111;
      7'b0000001: n10220 = 13'b0000000001111;
      default: n10220 = prescaleborder;
    endcase
  // timer_module:141
  assign n10221 = ss_timer[13:0];
  // timer_module:142
  assign n10222 = ss_timer[23:16];
  // timer_module:143
  assign n10223 = ss_timer[24];
  // timer_module:144
  assign n10224 = ss_timer[25];
  // timer_module:145
  assign n10225 = ss_timer[26];
  // timer_module:151
  assign n10226 = reg_ctla_written_delay[1];
  // timer_module:151
  assign n10228 = {2'b01, n10226};
  // timer_module:153
  assign n10229 = reg_ctla_written_delay[2:1];
  // timer_module:153
  assign n10231 = {1'b1, n10229};
  // timer_module:150
  assign n10232 = fastforward ? n10228 : n10231;
  // timer_module:156
  assign n10233 = reg_ctla_written_delay[2:1];
  // timer_module:156
  assign n10235 = {1'b0, n10233};
  // timer_module:149
  assign n10236 = reg_ctla_written ? n10232 : n10235;
  // timer_module:161
  assign n10238 = turbocnt + 2'b01;
  // timer_module:164
  assign n10239 = ~turbo;
  // timer_module:164
  assign n10241 = turbocnt == 2'b00;
  // timer_module:164
  assign n10242 = n10239 | n10241;
  // timer_module:165
  assign n10244 = {1'b0, prescaleborder};  // uext
  // timer_module:165
  assign n10245 = $unsigned(prescalecounter) >= $unsigned(n10244);
  // timer_module:167
  assign n10246 = reg_ctla[2:0];
  // timer_module:167
  assign n10248 = n10246 != 3'b111;
  // timer_module:167
  assign n10251 = n10248 ? 1'b1 : 1'b0;
  // timer_module:171
  assign n10253 = prescalecounter + 14'b00000000000001;
  // timer_module:165
  assign n10255 = n10245 ? 14'b00000000000000 : n10253;
  // timer_module:165
  assign n10257 = n10245 ? n10251 : 1'b0;
  // timer_module:163
  assign n10258 = n10261 ? n10255 : prescalecounter;
  // timer_module:164
  assign n10260 = n10242 ? n10257 : 1'b0;
  // timer_module:163
  assign n10261 = n10242 & timer_on;
  // timer_module:163
  assign n10263 = timer_on ? n10260 : 1'b0;
  // timer_module:179
  assign n10265 = ~timer_done;
  // timer_module:179
  assign n10266 = timer_reload | n10265;
  // timer_module:179
  assign n10267 = n10266 & timer_on;
  // timer_module:181
  assign n10268 = reg_ctla[2:0];
  // timer_module:181
  assign n10270 = n10268 == 3'b111;
  // timer_module:181
  assign n10271 = countup_in & n10270;
  // timer_module:181
  assign n10273 = n10271 ? 1'b1 : n10263;
  // timer_module:186
  assign n10275 = counter - 8'b00000001;
  // timer_module:187
  assign n10277 = counter == 8'b00000000;
  // timer_module:192
  assign n10279 = timer_reload ? reg_bkup : 8'b00000000;
  // timer_module:198
  assign n10281 = 1'b1 & timer_enairq;
  // timer_module:198
  assign n10284 = n10281 ? 1'b1 : 1'b0;
  // timer_module:187
  assign n10286 = n10277 ? n10284 : 1'b0;
  // timer_module:187
  assign n10287 = n10277 ? n10279 : n10275;
  // timer_module:179
  assign n10289 = n10303 ? 1'b1 : timer_done;
  // timer_module:187
  assign n10292 = n10277 ? 1'b1 : 1'b0;
  // timer_module:185
  assign n10294 = n10273 ? n10286 : 1'b0;
  // timer_module:179
  assign n10295 = n10302 ? n10287 : counter;
  // timer_module:185
  assign n10296 = n10277 & n10273;
  // timer_module:185
  assign n10298 = n10273 ? n10292 : 1'b0;
  // timer_module:179
  assign n10300 = n10267 ? n10294 : 1'b0;
  // timer_module:179
  assign n10302 = n10273 & n10267;
  // timer_module:179
  assign n10303 = n10296 & n10267;
  // timer_module:179
  assign n10305 = n10267 ? n10298 : 1'b0;
  // timer_module:206
  assign n10308 = reg_ctla_written_delay[0];
  // timer_module:207
  assign n10309 = reg_ctla[3];
  // timer_module:208
  assign n10310 = reg_ctla[6];
  // timer_module:206
  assign n10312 = n10320 ? 1'b0 : n10289;
  // timer_module:212
  assign n10313 = reg_ctla[6];
  // timer_module:212
  assign n10314 = reg_ctla[3];
  // timer_module:212
  assign n10315 = n10313 | n10314;
  // timer_module:206
  assign n10317 = n10319 ? 14'b00000000000000 : n10258;
  // timer_module:147
  assign n10318 = n10326 ? n10309 : timer_on;
  // timer_module:206
  assign n10319 = n10315 & n10308;
  // timer_module:206
  assign n10320 = n10310 & n10308;
  // timer_module:218
  assign n10321 = reg_ctlb[3];
  // timer_module:217
  assign n10322 = reg_ctlb_written ? n10321 : n10312;
  // timer_module:221
  assign n10323 = reg_cnt_written ? reg_cnt : n10295;
  // timer_module:147
  assign n10324 = ce ? n10300 : n10355;
  // timer_module:147
  assign n10325 = ce ? n10236 : reg_ctla_written_delay;
  // timer_module:147
  assign n10326 = n10308 & ce;
  // timer_module:147
  assign n10327 = ce ? n10323 : counter;
  // timer_module:147
  assign n10328 = ce ? n10317 : prescalecounter;
  // timer_module:147
  assign n10329 = ce ? n10322 : timer_done;
  // timer_module:147
  assign n10330 = ce ? n10305 : borrow_out;
  // timer_module:147
  assign n10331 = ce ? n10238 : turbocnt;
  // timer_module:139
  assign n10333 = reset ? n10355 : n10324;
  // timer_module:139
  assign n10334 = reset ? reg_ctla_written_delay : n10325;
  // timer_module:139
  assign n10335 = reset ? n10223 : n10318;
  // timer_module:139
  assign n10336 = reset ? n10222 : n10327;
  // timer_module:139
  assign n10337 = reset ? n10221 : n10328;
  // timer_module:139
  assign n10338 = reset ? n10224 : n10329;
  // timer_module:139
  assign n10339 = reset ? n10225 : n10330;
  // timer_module:139
  assign n10340 = reset ? turbocnt : n10331;
  // timer_module:66
  assign n10353 = {\ireg_bkup.bus_dout , \ireg_ctla.bus_dout , \ireg_cnt.bus_dout , \ireg_ctlb.bus_dout };
  // timer_module:82
  assign n10354 = {borrow_out, timer_done, timer_on, counter, n10191};
  // timer_module:126
  always @(posedge clk)
    n10355 <= n10333;
  initial
    n10355 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10356 <= n10334;
  // timer_module:126
  always @(posedge clk)
    n10357 <= n10335;
  // timer_module:126
  always @(posedge clk)
    n10358 <= n10336;
  initial
    n10358 = 8'b00000000;
  // timer_module:126
  always @(posedge clk)
    n10359 <= n10337;
  initial
    n10359 = 14'b00000000000000;
  // timer_module:126
  always @(posedge clk)
    n10360 <= n10220;
  initial
    n10360 = 13'b0000000001111;
  // timer_module:126
  always @(posedge clk)
    n10361 <= n10338;
  initial
    n10361 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10362 <= n10339;
  initial
    n10362 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10363 <= n10340;
  initial
    n10363 = 2'b00;
endmodule

module lynx_timer_module_0_96dc6172e6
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
   input  countup_in,
   output tick,
   output irq_out,
   output irq_onbit,
   output [7:0] debugout,
   output [15:0] debugout_pre,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_bkup;
  wire [7:0] reg_ctla;
  wire [7:0] reg_cnt;
  wire [7:0] reg_ctlb;
  wire reg_ctla_written;
  wire reg_cnt_written;
  wire reg_ctlb_written;
  wire [2:0] reg_ctla_written_delay;
  wire [7:0] reg_cnt_readback;
  wire [7:0] reg_ctlb_readback;
  wire [31:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire timer_enairq;
  wire [7:0] counter;
  wire [13:0] prescalecounter;
  wire [12:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire [26:0] ss_timer;
  wire [26:0] ss_timer_back;
  wire [63:0] \iss_timer.bus_dout ;
  wire [7:0] \ireg_bkup.bus_dout ;
  wire [7:0] \ireg_bkup.dout ;
  wire \ireg_bkup.written ;
  wire [7:0] \ireg_ctla.bus_dout ;
  wire [7:0] \ireg_ctla.dout ;
  wire [7:0] \ireg_cnt.bus_dout ;
  wire [7:0] \ireg_cnt.dout ;
  wire [7:0] \ireg_ctlb.bus_dout ;
  wire [7:0] \ireg_ctlb.dout ;
  wire [7:0] n9944;
  wire [7:0] n9945;
  wire [7:0] n9946;
  wire [7:0] n9947;
  wire [7:0] n9948;
  wire [7:0] n9949;
  wire [7:0] n9950;
  wire [3:0] n9952;
  wire [4:0] n9953;
  wire n9954;
  wire [5:0] n9955;
  wire [6:0] n9956;
  wire [7:0] n9957;
  wire [15:0] n9959;
  wire n9960;
  wire n9961;
  wire [15:0] n9963;
  wire [2:0] n9968;
  wire [30:0] n9969;
  wire n9971;
  wire n9973;
  wire n9975;
  wire n9977;
  wire n9979;
  wire n9981;
  wire n9983;
  wire [6:0] n9984;
  reg [12:0] n9992;
  wire [13:0] n9993;
  wire [7:0] n9994;
  wire n9995;
  wire n9996;
  wire n9997;
  wire n9998;
  wire [2:0] n10000;
  wire [1:0] n10001;
  wire [2:0] n10003;
  wire [2:0] n10004;
  wire [1:0] n10005;
  wire [2:0] n10007;
  wire [2:0] n10008;
  wire [1:0] n10010;
  wire n10011;
  wire n10013;
  wire n10014;
  wire [13:0] n10016;
  wire n10017;
  wire [2:0] n10018;
  wire n10020;
  wire n10023;
  wire [13:0] n10025;
  wire [13:0] n10027;
  wire n10029;
  wire [13:0] n10030;
  wire n10032;
  wire n10033;
  wire n10035;
  wire n10037;
  wire n10038;
  wire n10039;
  wire [2:0] n10040;
  wire n10042;
  wire n10043;
  wire n10045;
  wire [7:0] n10047;
  wire n10049;
  wire [7:0] n10050;
  wire n10052;
  wire n10055;
  wire n10057;
  wire n10058;
  wire n10060;
  wire n10063;
  wire n10065;
  wire [7:0] n10066;
  wire n10067;
  wire n10069;
  wire n10071;
  wire n10073;
  wire n10074;
  wire n10076;
  wire n10079;
  wire n10080;
  wire n10081;
  wire n10083;
  wire n10084;
  wire n10085;
  wire n10086;
  wire [13:0] n10088;
  wire n10089;
  wire n10090;
  wire n10091;
  wire n10092;
  wire n10093;
  wire [7:0] n10094;
  wire n10095;
  wire [2:0] n10096;
  wire n10097;
  wire [7:0] n10098;
  wire [13:0] n10099;
  wire n10100;
  wire n10101;
  wire [1:0] n10102;
  wire n10104;
  wire [2:0] n10105;
  wire n10106;
  wire [7:0] n10107;
  wire [13:0] n10108;
  wire n10109;
  wire n10110;
  wire [1:0] n10111;
  wire [31:0] n10124;
  wire [26:0] n10125;
  reg n10126;
  reg [2:0] n10127;
  reg n10128;
  reg [7:0] n10129;
  reg [13:0] n10130;
  reg [12:0] n10131;
  reg n10132;
  reg n10133;
  reg [1:0] n10134;
  assign regbus_dout = n9950; //(module output)
  assign tick = borrow_out; //(module output)
  assign irq_out = n10126; //(module output)
  assign irq_onbit = timer_enairq; //(module output)
  assign debugout = reg_cnt_readback; //(module output)
  assign debugout_pre = n9959; //(module output)
  assign ssbus_dout = \iss_timer.bus_dout ; //(module output)
  // timer_module:51
  assign reg_bkup = \ireg_bkup.dout ;
  // timer_module:52
  assign reg_ctla = \ireg_ctla.dout ;
  // timer_module:53
  assign reg_cnt = \ireg_cnt.dout ;
  // timer_module:54
  assign reg_ctlb = \ireg_ctlb.dout ;
  // timer_module:60
  assign reg_ctla_written_delay = n10127;
  // timer_module:62
  assign reg_cnt_readback = counter;
  // timer_module:63
  assign reg_ctlb_readback = n9957;
  // timer_module:66
  assign reg_wired_or = n10124;
  // timer_module:68
  assign timer_on = n10128;
  // timer_module:69
  assign timer_reload = n9960;
  // timer_module:70
  assign timer_enairq = n9961;
  // timer_module:73
  assign counter = n10129;
  // timer_module:74
  assign prescalecounter = n10130;
  // timer_module:75
  assign prescaleborder = n10131;
  // timer_module:76
  assign timer_done = n10132;
  // timer_module:77
  assign borrow_out = n10133;
  // timer_module:78
  assign turbocnt = n10134;
  // timer_module:82
  assign ss_timer_back = n10125;
  // timer_module:86
  lynx_ereg_ss_0_f02025db7b iss_timer (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_timer_back),
    .bus_dout(\iss_timer.bus_dout ),
    .dout(ss_timer));
  // timer_module:89
  lynx_ereg_0_4a7c35a179 ireg_bkup (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_bkup),
    .bus_dout(\ireg_bkup.bus_dout ),
    .dout(\ireg_bkup.dout ),
    .written());
  // timer_module:90
  lynx_ereg_0_441a67e7d5 ireg_ctla (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctla),
    .bus_dout(\ireg_ctla.bus_dout ),
    .dout(\ireg_ctla.dout ),
    .written(reg_ctla_written));
  // timer_module:91
  lynx_ereg_0_d28463caf2 ireg_cnt (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_cnt_readback),
    .bus_dout(\ireg_cnt.bus_dout ),
    .dout(\ireg_cnt.dout ),
    .written(reg_cnt_written));
  // timer_module:92
  lynx_ereg_0_4be601c1f4 ireg_ctlb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctlb_readback),
    .bus_dout(\ireg_ctlb.bus_dout ),
    .dout(\ireg_ctlb.dout ),
    .written(reg_ctlb_written));
  // timer_module:97
  assign n9944 = reg_wired_or[31:24];
  // timer_module:99
  assign n9945 = reg_wired_or[23:16];
  // timer_module:99
  assign n9946 = n9944 | n9945;
  // timer_module:99
  assign n9947 = reg_wired_or[15:8];
  // timer_module:99
  assign n9948 = n9946 | n9947;
  // timer_module:99
  assign n9949 = reg_wired_or[7:0];
  // timer_module:99
  assign n9950 = n9948 | n9949;
  // timer_module:104
  assign n9952 = reg_ctlb[7:4];
  // timer_module:104
  assign n9953 = {n9952, timer_done};
  // timer_module:104
  assign n9954 = reg_ctlb[2];
  // timer_module:104
  assign n9955 = {n9953, n9954};
  // timer_module:104
  assign n9956 = {n9955, countup_in};
  // timer_module:104
  assign n9957 = {n9956, borrow_out};
  // timer_module:108
  assign n9959 = {2'b00, prescalecounter};
  // timer_module:112
  assign n9960 = reg_ctla[4];
  // timer_module:113
  assign n9961 = reg_ctla[7];
  // timer_module:117
  assign n9963 = {2'b00, prescalecounter};
  // timer_module:128
  assign n9968 = reg_ctla[2:0];
  // timer_module:128
  assign n9969 = {28'b0, n9968};  // uext
  // timer_module:129
  assign n9971 = n9969 == 31'b0000000000000000000000000000000;
  // timer_module:130
  assign n9973 = n9969 == 31'b0000000000000000000000000000001;
  // timer_module:131
  assign n9975 = n9969 == 31'b0000000000000000000000000000010;
  // timer_module:132
  assign n9977 = n9969 == 31'b0000000000000000000000000000011;
  // timer_module:133
  assign n9979 = n9969 == 31'b0000000000000000000000000000100;
  // timer_module:134
  assign n9981 = n9969 == 31'b0000000000000000000000000000101;
  // timer_module:135
  assign n9983 = n9969 == 31'b0000000000000000000000000000110;
  // timer_module:128
  assign n9984 = {n9983, n9981, n9979, n9977, n9975, n9973, n9971};
  // timer_module:128
  always @*
    case (n9984)
      7'b1000000: n9992 = 13'b0001111111111;
      7'b0100000: n9992 = 13'b0000111111111;
      7'b0010000: n9992 = 13'b0000011111111;
      7'b0001000: n9992 = 13'b0000001111111;
      7'b0000100: n9992 = 13'b0000000111111;
      7'b0000010: n9992 = 13'b0000000011111;
      7'b0000001: n9992 = 13'b0000000001111;
      default: n9992 = prescaleborder;
    endcase
  // timer_module:141
  assign n9993 = ss_timer[13:0];
  // timer_module:142
  assign n9994 = ss_timer[23:16];
  // timer_module:143
  assign n9995 = ss_timer[24];
  // timer_module:144
  assign n9996 = ss_timer[25];
  // timer_module:145
  assign n9997 = ss_timer[26];
  // timer_module:151
  assign n9998 = reg_ctla_written_delay[1];
  // timer_module:151
  assign n10000 = {2'b01, n9998};
  // timer_module:153
  assign n10001 = reg_ctla_written_delay[2:1];
  // timer_module:153
  assign n10003 = {1'b1, n10001};
  // timer_module:150
  assign n10004 = fastforward ? n10000 : n10003;
  // timer_module:156
  assign n10005 = reg_ctla_written_delay[2:1];
  // timer_module:156
  assign n10007 = {1'b0, n10005};
  // timer_module:149
  assign n10008 = reg_ctla_written ? n10004 : n10007;
  // timer_module:161
  assign n10010 = turbocnt + 2'b01;
  // timer_module:164
  assign n10011 = ~turbo;
  // timer_module:164
  assign n10013 = turbocnt == 2'b00;
  // timer_module:164
  assign n10014 = n10011 | n10013;
  // timer_module:165
  assign n10016 = {1'b0, prescaleborder};  // uext
  // timer_module:165
  assign n10017 = $unsigned(prescalecounter) >= $unsigned(n10016);
  // timer_module:167
  assign n10018 = reg_ctla[2:0];
  // timer_module:167
  assign n10020 = n10018 != 3'b111;
  // timer_module:167
  assign n10023 = n10020 ? 1'b1 : 1'b0;
  // timer_module:171
  assign n10025 = prescalecounter + 14'b00000000000001;
  // timer_module:165
  assign n10027 = n10017 ? 14'b00000000000000 : n10025;
  // timer_module:165
  assign n10029 = n10017 ? n10023 : 1'b0;
  // timer_module:163
  assign n10030 = n10033 ? n10027 : prescalecounter;
  // timer_module:164
  assign n10032 = n10014 ? n10029 : 1'b0;
  // timer_module:163
  assign n10033 = n10014 & timer_on;
  // timer_module:163
  assign n10035 = timer_on ? n10032 : 1'b0;
  // timer_module:179
  assign n10037 = ~timer_done;
  // timer_module:179
  assign n10038 = timer_reload | n10037;
  // timer_module:179
  assign n10039 = n10038 & timer_on;
  // timer_module:181
  assign n10040 = reg_ctla[2:0];
  // timer_module:181
  assign n10042 = n10040 == 3'b111;
  // timer_module:181
  assign n10043 = countup_in & n10042;
  // timer_module:181
  assign n10045 = n10043 ? 1'b1 : n10035;
  // timer_module:186
  assign n10047 = counter - 8'b00000001;
  // timer_module:187
  assign n10049 = counter == 8'b00000000;
  // timer_module:187
  assign n10050 = n10058 ? reg_bkup : n10047;
  // timer_module:198
  assign n10052 = 1'b1 & timer_enairq;
  // timer_module:198
  assign n10055 = n10052 ? 1'b1 : 1'b0;
  // timer_module:187
  assign n10057 = n10049 ? n10055 : 1'b0;
  // timer_module:187
  assign n10058 = timer_reload & n10049;
  // timer_module:179
  assign n10060 = n10074 ? 1'b1 : timer_done;
  // timer_module:187
  assign n10063 = n10049 ? 1'b1 : 1'b0;
  // timer_module:185
  assign n10065 = n10045 ? n10057 : 1'b0;
  // timer_module:179
  assign n10066 = n10073 ? n10050 : counter;
  // timer_module:185
  assign n10067 = n10049 & n10045;
  // timer_module:185
  assign n10069 = n10045 ? n10063 : 1'b0;
  // timer_module:179
  assign n10071 = n10039 ? n10065 : 1'b0;
  // timer_module:179
  assign n10073 = n10045 & n10039;
  // timer_module:179
  assign n10074 = n10067 & n10039;
  // timer_module:179
  assign n10076 = n10039 ? n10069 : 1'b0;
  // timer_module:206
  assign n10079 = reg_ctla_written_delay[0];
  // timer_module:207
  assign n10080 = reg_ctla[3];
  // timer_module:208
  assign n10081 = reg_ctla[6];
  // timer_module:206
  assign n10083 = n10091 ? 1'b0 : n10060;
  // timer_module:212
  assign n10084 = reg_ctla[6];
  // timer_module:212
  assign n10085 = reg_ctla[3];
  // timer_module:212
  assign n10086 = n10084 | n10085;
  // timer_module:206
  assign n10088 = n10090 ? 14'b00000000000000 : n10030;
  // timer_module:147
  assign n10089 = n10097 ? n10080 : timer_on;
  // timer_module:206
  assign n10090 = n10086 & n10079;
  // timer_module:206
  assign n10091 = n10081 & n10079;
  // timer_module:218
  assign n10092 = reg_ctlb[3];
  // timer_module:217
  assign n10093 = reg_ctlb_written ? n10092 : n10083;
  // timer_module:221
  assign n10094 = reg_cnt_written ? reg_cnt : n10066;
  // timer_module:147
  assign n10095 = ce ? n10071 : n10126;
  // timer_module:147
  assign n10096 = ce ? n10008 : reg_ctla_written_delay;
  // timer_module:147
  assign n10097 = n10079 & ce;
  // timer_module:147
  assign n10098 = ce ? n10094 : counter;
  // timer_module:147
  assign n10099 = ce ? n10088 : prescalecounter;
  // timer_module:147
  assign n10100 = ce ? n10093 : timer_done;
  // timer_module:147
  assign n10101 = ce ? n10076 : borrow_out;
  // timer_module:147
  assign n10102 = ce ? n10010 : turbocnt;
  // timer_module:139
  assign n10104 = reset ? n10126 : n10095;
  // timer_module:139
  assign n10105 = reset ? reg_ctla_written_delay : n10096;
  // timer_module:139
  assign n10106 = reset ? n9995 : n10089;
  // timer_module:139
  assign n10107 = reset ? n9994 : n10098;
  // timer_module:139
  assign n10108 = reset ? n9993 : n10099;
  // timer_module:139
  assign n10109 = reset ? n9996 : n10100;
  // timer_module:139
  assign n10110 = reset ? n9997 : n10101;
  // timer_module:139
  assign n10111 = reset ? turbocnt : n10102;
  // timer_module:66
  assign n10124 = {\ireg_bkup.bus_dout , \ireg_ctla.bus_dout , \ireg_cnt.bus_dout , \ireg_ctlb.bus_dout };
  // timer_module:82
  assign n10125 = {borrow_out, timer_done, timer_on, counter, n9963};
  // timer_module:126
  always @(posedge clk)
    n10126 <= n10104;
  initial
    n10126 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10127 <= n10105;
  // timer_module:126
  always @(posedge clk)
    n10128 <= n10106;
  // timer_module:126
  always @(posedge clk)
    n10129 <= n10107;
  initial
    n10129 = 8'b00000000;
  // timer_module:126
  always @(posedge clk)
    n10130 <= n10108;
  initial
    n10130 = 14'b00000000000000;
  // timer_module:126
  always @(posedge clk)
    n10131 <= n9992;
  initial
    n10131 = 13'b0000000001111;
  // timer_module:126
  always @(posedge clk)
    n10132 <= n10109;
  initial
    n10132 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10133 <= n10110;
  initial
    n10133 = 1'b0;
  // timer_module:126
  always @(posedge clk)
    n10134 <= n10111;
  initial
    n10134 = 2'b00;
endmodule
