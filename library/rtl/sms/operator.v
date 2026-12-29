// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module operator_Brtl
  (input  clk,
   input  reset,
   input  clkena,
   input  [4:0] slot,
   input  [1:0] stage,
   input  rhythm,
   input  wf,
   input  [2:0] fb,
   input  noise,
   input  [17:0] pgout,
   input  [12:0] egout,
   output [3:0] faddr,
   input  \fdata[sign] ,
   input  [8:0] \fdata[value] ,
   output [13:0] opout,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [9:0] n12406;
  wire [17:0] addr;
  wire [13:0] data;
  wire w_is_carrier;
  wire [19:0] w_modula_m;
  wire [19:0] w_modula_c;
  wire [19:0] w_modula;
  wire [12:0] ff_egout;
  wire [31:0] ss_local_data;
  wire [31:0] ss_u_sine_table_data;
  wire ss_u_sine_table_ready;
  wire [13:0] u_sine_table_n12411;
  wire [31:0] u_sine_table_n12412;
  wire u_sine_table_n12413;
  wire n12420;
  wire n12423;
  wire [19:0] n12424;
  wire [8:0] n12425;
  wire [9:0] n12427;
  wire [10:0] n12429;
  wire [19:0] n12431;
  wire [2:0] n12433;
  wire [19:0] n12434;
  wire [8:0] n12435;
  wire [10:0] n12437;
  wire [19:0] n12439;
  wire [19:0] n12440;
  wire n12450;
  wire n12451;
  wire [31:0] n12453;
  wire n12455;
  wire n12457;
  wire [1:0] n12458;
  wire [3:0] n12459;
  reg [3:0] n12461;
  wire [13:0] n12462;
  reg [13:0] n12464;
  reg [12:0] n12466;
  wire [30:0] n12467;
  wire [30:0] n12469;
  wire [31:0] n12470;
  wire [17:0] n12471;
  wire [12:0] n12472;
  wire n12474;
  wire [3:0] n12475;
  wire [13:0] n12477;
  wire n12479;
  wire [1:0] n12480;
  reg [3:0] n12481;
  reg [13:0] n12482;
  reg [17:0] n12483;
  reg [12:0] n12484;
  wire [3:0] n12489;
  wire [13:0] n12490;
  wire [17:0] n12491;
  wire [12:0] n12492;
  wire n12497;
  wire n12498;
  wire n12499;
  wire n12500;
  wire [30:0] n12506;
  localparam [31:0] n12507 = 32'b00000000000000000000000000000000;
  wire n12508;
  wire [31:0] n12509;
  wire n12510;
  wire n12512;
  wire n12514;
  wire n12516;
  wire n12517;
  wire n12518;
  wire n12519;
  wire [8:0] n12521;
  wire [17:0] n12523;
  wire n12525;
  wire n12526;
  wire n12527;
  wire n12528;
  wire [8:0] n12530;
  wire [17:0] n12532;
  wire n12534;
  wire n12535;
  wire n12536;
  wire n12537;
  wire [17:0] n12538;
  wire [17:0] n12539;
  wire [17:0] n12540;
  wire [17:0] n12541;
  wire [17:0] n12542;
  wire [17:0] n12543;
  wire [17:0] n12544;
  wire [17:0] n12545;
  wire n12547;
  wire n12549;
  wire n12550;
  wire [31:0] n12551;
  wire [31:0] n12553;
  wire n12555;
  wire [31:0] n12556;
  wire [31:0] n12558;
  wire [31:0] n12560;
  wire [3:0] n12561;
  wire [3:0] n12563;
  wire [3:0] n12564;
  wire n12566;
  wire [13:0] n12568;
  wire [12:0] n12569;
  wire [13:0] n12571;
  wire [13:0] n12572;
  wire n12574;
  wire n12575;
  wire [12:0] n12576;
  wire [12:0] n12577;
  wire [13:0] n12578;
  wire n12579;
  wire [13:0] n12581;
  wire [13:0] n12582;
  wire [13:0] n12583;
  wire n12585;
  wire [13:0] n12586;
  wire [12:0] n12587;
  wire [3:0] n12589;
  wire [13:0] n12590;
  wire [12:0] n12591;
  wire [3:0] n12593;
  wire [13:0] n12594;
  wire [17:0] n12595;
  wire [12:0] n12596;
  wire [3:0] n12598;
  wire [13:0] n12599;
  wire n12600;
  wire [12:0] n12601;
  wire n12603;
  wire n12604;
  wire n12605;
  wire n12606;
  wire [31:0] n12635;
  wire n12637;
  wire n12638;
  wire [3:0] n12639;
  reg [3:0] n12640;
  reg [13:0] n12641;
  wire n12642;
  wire [17:0] n12643;
  reg [17:0] n12644;
  reg [12:0] n12645;
  reg [31:0] n12646;
  assign faddr = n12640; //(module output)
  assign opout = n12641; //(module output)
  assign ss_rdata = n12635; //(module output)
  assign ss_initialized = n12637; //(module output)
  // upstream/rtl/VM2413/operator:42
  assign n12406 = {\fdata[value] , \fdata[sign] };
  // upstream/rtl/VM2413/operator:96
  assign addr = n12644; // (signal)
  // upstream/rtl/VM2413/operator:97
  assign data = u_sine_table_n12411; // (signal)
  // upstream/rtl/VM2413/operator:98
  assign w_is_carrier = n12420; // (signal)
  // upstream/rtl/VM2413/operator:99
  assign w_modula_m = n12424; // (signal)
  // upstream/rtl/VM2413/operator:100
  assign w_modula_c = n12439; // (signal)
  // upstream/rtl/VM2413/operator:101
  assign w_modula = n12440; // (signal)
  // upstream/rtl/VM2413/operator:102
  assign ff_egout = n12645; // (signal)
  // upstream/rtl/VM2413/operator:103
  assign ss_local_data = n12646;
  initial
    n12646 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/operator:104
  assign ss_u_sine_table_data = u_sine_table_n12412; // (signal)
  // upstream/rtl/VM2413/operator:105
  assign ss_u_sine_table_ready = u_sine_table_n12413; // (signal)
  // upstream/rtl/VM2413/operator:117
  sinetable_Brtl u_sine_table (
    .clk(clk),
    .clkena(clkena),
    .wf(wf),
    .addr(addr),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .data(u_sine_table_n12411),
    .ss_rdata(u_sine_table_n12412),
    .ss_initialized(u_sine_table_n12413));
  // upstream/rtl/VM2413/operator:127
  assign n12420 = slot[0]; // extract
  // upstream/rtl/VM2413/operator:128
  assign n12423 = fb == 3'b000;
  // upstream/rtl/VM2413/operator:128
  assign n12424 = n12423 ? 20'b00000000000000000000 : n12434;
  // upstream/rtl/VM2413/operator:129
  assign n12425 = n12406[9:1]; // extract
  // upstream/rtl/VM2413/operator:129
  assign n12427 = {1'b0, n12425};
  // upstream/rtl/VM2413/operator:129
  assign n12429 = {n12427, 1'b0};
  // upstream/rtl/VM2413/operator:129
  assign n12431 = {n12429, 9'b000000000};
  // upstream/rtl/VM2413/operator:129
  assign n12433 = 3'b111 ^ fb;
  // upstream/rtl/VM2413/operator:129
  assign n12434 = n12431 >> n12433;
  // upstream/rtl/VM2413/operator:130
  assign n12435 = n12406[9:1]; // extract
  // upstream/rtl/VM2413/operator:130
  assign n12437 = {n12435, 2'b00};
  // upstream/rtl/VM2413/operator:130
  assign n12439 = {n12437, 9'b000000000};
  // upstream/rtl/VM2413/operator:131
  assign n12440 = w_is_carrier ? w_modula_c : w_modula_m;
  // upstream/rtl/VM2413/operator:153
  assign n12450 = ss_read | ss_write;
  // upstream/rtl/VM2413/operator:153
  assign n12451 = n12450 & ss_hold;
  // upstream/rtl/VM2413/operator:160
  assign n12453 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/operator:161
  assign n12455 = n12453 == 32'b00000000000000000000000001100000;
  // upstream/rtl/VM2413/operator:164
  assign n12457 = n12453 == 32'b00000000000000000000000001100001;
  // upstream/rtl/VM2413/operator:160
  assign n12458 = {n12457, n12455};
  // upstream/rtl/VM2413/operator:96
  assign n12459 = addr[3:0]; // extract
  // upstream/rtl/VM2413/operator:160
  always @*
    case (n12458)
      2'b10: n12461 = n12640;
      2'b01: n12461 = n12459;
      default: n12461 = 4'b0000;
    endcase
  // upstream/rtl/VM2413/operator:96
  assign n12462 = addr[17:4]; // extract
  // upstream/rtl/VM2413/operator:160
  always @*
    case (n12458)
      2'b10: n12464 = n12641;
      2'b01: n12464 = n12462;
      default: n12464 = 14'b00000000000000;
    endcase
  // upstream/rtl/VM2413/operator:160
  always @*
    case (n12458)
      2'b10: n12466 = 13'b0000000000000;
      2'b01: n12466 = ff_egout;
      default: n12466 = 13'b0000000000000;
    endcase
  // upstream/rtl/VM2413/operator:159
  assign n12467 = {n12466, n12464, n12461};
  // upstream/rtl/VM2413/operator:159
  assign n12469 = ss_read ? n12467 : 31'b0000000000000000000000000000000;
  // upstream/rtl/VM2413/operator:170
  assign n12470 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/operator:172
  assign n12471 = ss_wdata[17:0]; // extract
  // upstream/rtl/VM2413/operator:174
  assign n12472 = ss_wdata[30:18]; // extract
  // upstream/rtl/VM2413/operator:171
  assign n12474 = n12470 == 32'b00000000000000000000000001100000;
  // upstream/rtl/VM2413/operator:177
  assign n12475 = ss_wdata[3:0]; // extract
  // upstream/rtl/VM2413/operator:179
  assign n12477 = ss_wdata[17:4]; // extract
  // upstream/rtl/VM2413/operator:176
  assign n12479 = n12470 == 32'b00000000000000000000000001100001;
  // upstream/rtl/VM2413/operator:170
  assign n12480 = {n12479, n12474};
  // upstream/rtl/VM2413/operator:170
  always @*
    case (n12480)
      2'b10: n12481 = n12475;
      2'b01: n12481 = n12640;
      default: n12481 = n12640;
    endcase
  // upstream/rtl/VM2413/operator:170
  always @*
    case (n12480)
      2'b10: n12482 = n12477;
      2'b01: n12482 = n12641;
      default: n12482 = n12641;
    endcase
  // upstream/rtl/VM2413/operator:170
  always @*
    case (n12480)
      2'b10: n12483 = addr;
      2'b01: n12483 = n12471;
      default: n12483 = addr;
    endcase
  // upstream/rtl/VM2413/operator:170
  always @*
    case (n12480)
      2'b10: n12484 = ff_egout;
      2'b01: n12484 = n12472;
      default: n12484 = ff_egout;
    endcase
  // upstream/rtl/VM2413/operator:153
  assign n12489 = n12497 ? n12481 : n12640;
  // upstream/rtl/VM2413/operator:153
  assign n12490 = n12498 ? n12482 : n12641;
  // upstream/rtl/VM2413/operator:153
  assign n12491 = n12499 ? n12483 : addr;
  // upstream/rtl/VM2413/operator:153
  assign n12492 = n12500 ? n12484 : ff_egout;
  // upstream/rtl/VM2413/operator:153
  assign n12497 = ss_write & n12451;
  // upstream/rtl/VM2413/operator:153
  assign n12498 = ss_write & n12451;
  // upstream/rtl/VM2413/operator:153
  assign n12499 = ss_write & n12451;
  // upstream/rtl/VM2413/operator:153
  assign n12500 = ss_write & n12451;
  // upstream/rtl/VM2413/operator:153
  assign n12506 = n12451 ? n12469 : 31'b0000000000000000000000000000000;
  // upstream/rtl/VM2413/operator:142
  assign n12508 = n12507[31]; // extract
  // upstream/rtl/VM2413/operator:142
  assign n12509 = {n12508, n12506};
  // upstream/rtl/VM2413/operator:186
  assign n12510 = ~ss_hold;
  // upstream/rtl/VM2413/operator:189
  assign n12512 = stage == 2'b00;
  // upstream/rtl/VM2413/operator:191
  assign n12514 = slot == 5'b01110;
  // upstream/rtl/VM2413/operator:191
  assign n12516 = slot == 5'b10001;
  // upstream/rtl/VM2413/operator:191
  assign n12517 = n12514 | n12516;
  // upstream/rtl/VM2413/operator:191
  assign n12518 = n12517 & rhythm;
  // upstream/rtl/VM2413/operator:192
  assign n12519 = ~noise;
  // upstream/rtl/VM2413/operator:192
  assign n12521 = {n12519, 8'b01111111};
  // upstream/rtl/VM2413/operator:192
  assign n12523 = {n12521, 9'b000000000};
  // upstream/rtl/VM2413/operator:193
  assign n12525 = slot == 5'b01111;
  // upstream/rtl/VM2413/operator:193
  assign n12526 = n12525 & rhythm;
  // upstream/rtl/VM2413/operator:194
  assign n12527 = pgout[17]; // extract
  // upstream/rtl/VM2413/operator:194
  assign n12528 = ~n12527;
  // upstream/rtl/VM2413/operator:194
  assign n12530 = {n12528, 8'b01111111};
  // upstream/rtl/VM2413/operator:194
  assign n12532 = {n12530, 9'b000000000};
  // upstream/rtl/VM2413/operator:195
  assign n12534 = slot == 5'b10000;
  // upstream/rtl/VM2413/operator:195
  assign n12535 = n12534 & rhythm;
  // upstream/rtl/VM2413/operator:198
  assign n12536 = n12406[0]; // extract
  // upstream/rtl/VM2413/operator:198
  assign n12537 = ~n12536;
  // upstream/rtl/VM2413/operator:199
  assign n12538 = w_modula[17:0]; // extract
  // upstream/rtl/VM2413/operator:199
  assign n12539 = pgout + n12538;
  // upstream/rtl/VM2413/operator:201
  assign n12540 = w_modula[17:0]; // extract
  // upstream/rtl/VM2413/operator:201
  assign n12541 = pgout - n12540;
  // upstream/rtl/VM2413/operator:198
  assign n12542 = n12537 ? n12539 : n12541;
  // upstream/rtl/VM2413/operator:195
  assign n12543 = n12535 ? pgout : n12542;
  // upstream/rtl/VM2413/operator:193
  assign n12544 = n12526 ? n12532 : n12543;
  // upstream/rtl/VM2413/operator:191
  assign n12545 = n12518 ? n12523 : n12544;
  // upstream/rtl/VM2413/operator:205
  assign n12547 = stage == 2'b01;
  // upstream/rtl/VM2413/operator:207
  assign n12549 = stage == 2'b10;
  // upstream/rtl/VM2413/operator:211
  assign n12550 = slot[0]; // extract
  // upstream/rtl/VM2413/operator:212
  assign n12551 = {27'b0, slot};  // uext
  // upstream/rtl/VM2413/operator:212
  assign n12553 = $signed(n12551) / $signed(32'b00000000000000000000000000000010); // sdiv
  // upstream/rtl/VM2413/operator:212
  assign n12555 = n12553 == 32'b00000000000000000000000000001000;
  // upstream/rtl/VM2413/operator:215
  assign n12556 = {27'b0, slot};  // uext
  // upstream/rtl/VM2413/operator:215
  assign n12558 = $signed(n12556) / $signed(32'b00000000000000000000000000000010); // sdiv
  // upstream/rtl/VM2413/operator:215
  assign n12560 = n12558 + 32'b00000000000000000000000000000001;
  // upstream/rtl/VM2413/operator:215
  assign n12561 = n12560[3:0];  // trunc
  // upstream/rtl/VM2413/operator:212
  assign n12563 = n12555 ? 4'b0000 : n12561;
  // upstream/rtl/VM2413/operator:207
  assign n12564 = n12585 ? n12563 : n12489;
  // upstream/rtl/VM2413/operator:218
  assign n12566 = stage == 2'b11;
  // upstream/rtl/VM2413/operator:220
  assign n12568 = {1'b0, ff_egout};
  // upstream/rtl/VM2413/operator:220
  assign n12569 = data[12:0]; // extract
  // upstream/rtl/VM2413/operator:220
  assign n12571 = {1'b0, n12569};
  // upstream/rtl/VM2413/operator:220
  assign n12572 = n12568 + n12571;
  // upstream/rtl/VM2413/operator:220
  assign n12574 = $unsigned(n12572) < $unsigned(14'b10000000000000);
  // upstream/rtl/VM2413/operator:221
  assign n12575 = data[13]; // extract
  // upstream/rtl/VM2413/operator:221
  assign n12576 = data[12:0]; // extract
  // upstream/rtl/VM2413/operator:221
  assign n12577 = ff_egout + n12576;
  // upstream/rtl/VM2413/operator:221
  assign n12578 = {n12575, n12577};
  // upstream/rtl/VM2413/operator:223
  assign n12579 = data[13]; // extract
  // upstream/rtl/VM2413/operator:223
  assign n12581 = {n12579, 13'b1111111111111};
  // upstream/rtl/VM2413/operator:220
  assign n12582 = n12574 ? n12578 : n12581;
  // upstream/rtl/VM2413/operator:218
  assign n12583 = n12566 ? n12582 : n12490;
  // upstream/rtl/VM2413/operator:207
  assign n12585 = n12550 & n12549;
  // upstream/rtl/VM2413/operator:207
  assign n12586 = n12549 ? n12490 : n12583;
  // upstream/rtl/VM2413/operator:207
  assign n12587 = n12549 ? egout : n12492;
  // upstream/rtl/VM2413/operator:205
  assign n12589 = n12547 ? n12489 : n12564;
  // upstream/rtl/VM2413/operator:205
  assign n12590 = n12547 ? n12490 : n12586;
  // upstream/rtl/VM2413/operator:205
  assign n12591 = n12547 ? n12492 : n12587;
  // upstream/rtl/VM2413/operator:189
  assign n12593 = n12512 ? n12489 : n12589;
  // upstream/rtl/VM2413/operator:189
  assign n12594 = n12512 ? n12490 : n12590;
  // upstream/rtl/VM2413/operator:186
  assign n12595 = n12605 ? n12545 : n12491;
  // upstream/rtl/VM2413/operator:189
  assign n12596 = n12512 ? n12492 : n12591;
  // upstream/rtl/VM2413/operator:186
  assign n12598 = n12603 ? n12593 : n12489;
  // upstream/rtl/VM2413/operator:186
  assign n12599 = n12604 ? n12594 : n12490;
  // upstream/rtl/VM2413/operator:188
  assign n12600 = n12512 & clkena;
  // upstream/rtl/VM2413/operator:186
  assign n12601 = n12606 ? n12596 : n12492;
  // upstream/rtl/VM2413/operator:186
  assign n12603 = clkena & n12510;
  // upstream/rtl/VM2413/operator:186
  assign n12604 = clkena & n12510;
  // upstream/rtl/VM2413/operator:186
  assign n12605 = n12600 & n12510;
  // upstream/rtl/VM2413/operator:186
  assign n12606 = clkena & n12510;
  // upstream/rtl/VM2413/operator:235
  assign n12635 = ss_local_data | ss_u_sine_table_data;
  // upstream/rtl/VM2413/operator:236
  assign n12637 = 1'b1 & ss_u_sine_table_ready;
  // upstream/rtl/VM2413/operator:59
  assign n12638 = ~reset;
  // upstream/rtl/VM2413/operator:150
  assign n12639 = n12638 ? n12598 : n12640;
  // upstream/rtl/VM2413/operator:150
  always @(posedge clk)
    n12640 <= n12639;
  // upstream/rtl/VM2413/operator:150
  always @(posedge clk or posedge reset)
    if (reset)
      n12641 <= 14'b00000000000000;
    else
      n12641 <= n12599;
  // upstream/rtl/VM2413/operator:96
  assign n12642 = ~reset;
  // upstream/rtl/VM2413/operator:150
  assign n12643 = n12642 ? n12595 : addr;
  // upstream/rtl/VM2413/operator:150
  always @(posedge clk)
    n12644 <= n12643;
  // upstream/rtl/VM2413/operator:150
  always @(posedge clk or posedge reset)
    if (reset)
      n12645 <= 13'b0000000000000;
    else
      n12645 <= n12601;
  // upstream/rtl/VM2413/operator:150
  always @(posedge clk or posedge reset)
    if (reset)
      n12646 <= 32'b00000000000000000000000000000000;
    else
      n12646 <= n12509;
endmodule
