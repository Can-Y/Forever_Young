// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module t80_reg_Brtl
  (input  clk,
   input  cen,
   input  weh,
   input  wel,
   input  [2:0] addra,
   input  [2:0] addrb,
   input  [2:0] addrc,
   input  [7:0] dih,
   input  [7:0] dil,
   output [7:0] doah,
   output [7:0] doal,
   output [7:0] dobh,
   output [7:0] dobl,
   output [7:0] doch,
   output [7:0] docl,
   output [127:0] dor,
   input  dirset,
   input  [127:0] dir);
  wire [63:0] regsh;
  wire [63:0] regsl;
  wire [7:0] n19414;
  wire [7:0] n19415;
  wire [7:0] n19416;
  wire [7:0] n19417;
  wire [7:0] n19418;
  wire [7:0] n19419;
  wire [7:0] n19420;
  wire [7:0] n19421;
  wire [7:0] n19422;
  wire [7:0] n19423;
  wire [7:0] n19424;
  wire [7:0] n19425;
  wire [7:0] n19426;
  wire [7:0] n19427;
  wire [7:0] n19428;
  wire [7:0] n19429;
  wire [2:0] n19432;
  wire [63:0] n19435;
  wire [2:0] n19438;
  wire [63:0] n19441;
  wire n19442;
  wire n19443;
  wire [63:0] n19444;
  wire [63:0] n19445;
  wire [63:0] n19446;
  wire [63:0] n19447;
  wire [2:0] n19453;
  wire [2:0] n19458;
  wire [2:0] n19463;
  wire [2:0] n19468;
  wire [2:0] n19473;
  wire [2:0] n19478;
  wire [7:0] n19481;
  wire [7:0] n19482;
  wire [15:0] n19483;
  wire [7:0] n19484;
  wire [23:0] n19485;
  wire [7:0] n19486;
  wire [31:0] n19487;
  wire [7:0] n19488;
  wire [39:0] n19489;
  wire [7:0] n19490;
  wire [47:0] n19491;
  wire [7:0] n19492;
  wire [55:0] n19493;
  wire [7:0] n19494;
  wire [63:0] n19495;
  wire [7:0] n19496;
  wire [71:0] n19497;
  wire [7:0] n19498;
  wire [79:0] n19499;
  wire [7:0] n19500;
  wire [87:0] n19501;
  wire [7:0] n19502;
  wire [95:0] n19503;
  wire [7:0] n19504;
  wire [103:0] n19505;
  wire [7:0] n19506;
  wire [111:0] n19507;
  wire [7:0] n19508;
  wire [119:0] n19509;
  wire [7:0] n19510;
  wire [127:0] n19511;
  reg [63:0] n19512;
  reg [63:0] n19513;
  wire n19514;
  wire n19515;
  wire n19516;
  wire n19517;
  wire n19518;
  wire n19519;
  wire n19520;
  wire n19521;
  wire n19522;
  wire n19523;
  wire n19524;
  wire n19525;
  wire n19526;
  wire n19527;
  wire n19528;
  wire n19529;
  wire n19530;
  wire n19531;
  wire [7:0] n19532;
  wire [7:0] n19533;
  wire [7:0] n19534;
  wire [7:0] n19535;
  wire [7:0] n19536;
  wire [7:0] n19537;
  wire [7:0] n19538;
  wire [7:0] n19539;
  wire [7:0] n19540;
  wire [7:0] n19541;
  wire [7:0] n19542;
  wire [7:0] n19543;
  wire [7:0] n19544;
  wire [7:0] n19545;
  wire [7:0] n19546;
  wire [7:0] n19547;
  wire [63:0] n19548;
  wire n19549;
  wire n19550;
  wire n19551;
  wire n19552;
  wire n19553;
  wire n19554;
  wire n19555;
  wire n19556;
  wire n19557;
  wire n19558;
  wire n19559;
  wire n19560;
  wire n19561;
  wire n19562;
  wire n19563;
  wire n19564;
  wire n19565;
  wire n19566;
  wire [7:0] n19567;
  wire [7:0] n19568;
  wire [7:0] n19569;
  wire [7:0] n19570;
  wire [7:0] n19571;
  wire [7:0] n19572;
  wire [7:0] n19573;
  wire [7:0] n19574;
  wire [7:0] n19575;
  wire [7:0] n19576;
  wire [7:0] n19577;
  wire [7:0] n19578;
  wire [7:0] n19579;
  wire [7:0] n19580;
  wire [7:0] n19581;
  wire [7:0] n19582;
  wire [63:0] n19583;
  wire [7:0] n19584;
  wire [7:0] n19585;
  wire [7:0] n19586;
  wire [7:0] n19587;
  wire [7:0] n19588;
  wire [7:0] n19589;
  assign doah = n19584; //(module output)
  assign doal = n19585; //(module output)
  assign dobh = n19586; //(module output)
  assign dobl = n19587; //(module output)
  assign doch = n19588; //(module output)
  assign docl = n19589; //(module output)
  assign dor = n19511; //(module output)
  // upstream/rtl/T80/T80_Reg:101
  assign regsh = n19512; // (signal)
  // upstream/rtl/T80/T80_Reg:102
  assign regsl = n19513; // (signal)
  // upstream/rtl/T80/T80_Reg:110
  assign n19414 = dir[7:0]; // extract
  // upstream/rtl/T80/T80_Reg:111
  assign n19415 = dir[15:8]; // extract
  // upstream/rtl/T80/T80_Reg:113
  assign n19416 = dir[23:16]; // extract
  // upstream/rtl/T80/T80_Reg:114
  assign n19417 = dir[31:24]; // extract
  // upstream/rtl/T80/T80_Reg:116
  assign n19418 = dir[39:32]; // extract
  // upstream/rtl/T80/T80_Reg:117
  assign n19419 = dir[47:40]; // extract
  // upstream/rtl/T80/T80_Reg:119
  assign n19420 = dir[55:48]; // extract
  // upstream/rtl/T80/T80_Reg:120
  assign n19421 = dir[63:56]; // extract
  // upstream/rtl/T80/T80_Reg:122
  assign n19422 = dir[71:64]; // extract
  // upstream/rtl/T80/T80_Reg:123
  assign n19423 = dir[79:72]; // extract
  // upstream/rtl/T80/T80_Reg:125
  assign n19424 = dir[87:80]; // extract
  // upstream/rtl/T80/T80_Reg:126
  assign n19425 = dir[95:88]; // extract
  // upstream/rtl/T80/T80_Reg:128
  assign n19426 = dir[103:96]; // extract
  // upstream/rtl/T80/T80_Reg:129
  assign n19427 = dir[111:104]; // extract
  // upstream/rtl/T80/T80_Reg:131
  assign n19428 = dir[119:112]; // extract
  // upstream/rtl/T80/T80_Reg:132
  assign n19429 = dir[127:120]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19432 = 3'b111 - addra;
  // upstream/rtl/T80/T80_Reg:133
  assign n19435 = n19442 ? n19548 : regsh;
  // upstream/rtl/T80/T80_Reg:138
  assign n19438 = 3'b111 - addra;
  // upstream/rtl/T80/T80_Reg:133
  assign n19441 = n19443 ? n19583 : regsl;
  // upstream/rtl/T80/T80_Reg:133
  assign n19442 = weh & cen;
  // upstream/rtl/T80/T80_Reg:133
  assign n19443 = wel & cen;
  // upstream/rtl/T80/T80_Reg:109
  assign n19444 = {n19415, n19417, n19419, n19421, n19423, n19425, n19427, n19429};
  // upstream/rtl/T80/T80_Reg:109
  assign n19445 = dirset ? n19444 : n19435;
  // upstream/rtl/T80/T80_Reg:109
  assign n19446 = {n19414, n19416, n19418, n19420, n19422, n19424, n19426, n19428};
  // upstream/rtl/T80/T80_Reg:109
  assign n19447 = dirset ? n19446 : n19441;
  // upstream/rtl/T80/T80_Reg:144
  assign n19453 = 3'b111 - addra;
  // upstream/rtl/T80/T80_Reg:145
  assign n19458 = 3'b111 - addra;
  // upstream/rtl/T80/T80_Reg:146
  assign n19463 = 3'b111 - addrb;
  // upstream/rtl/T80/T80_Reg:147
  assign n19468 = 3'b111 - addrb;
  // upstream/rtl/T80/T80_Reg:148
  assign n19473 = 3'b111 - addrc;
  // upstream/rtl/T80/T80_Reg:149
  assign n19478 = 3'b111 - addrc;
  // upstream/rtl/T80/T80_Reg:150
  assign n19481 = regsh[7:0]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19482 = regsl[7:0]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19483 = {n19481, n19482};
  // upstream/rtl/T80/T80_Reg:150
  assign n19484 = regsh[15:8]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19485 = {n19483, n19484};
  // upstream/rtl/T80/T80_Reg:150
  assign n19486 = regsl[15:8]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19487 = {n19485, n19486};
  // upstream/rtl/T80/T80_Reg:150
  assign n19488 = regsh[23:16]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19489 = {n19487, n19488};
  // upstream/rtl/T80/T80_Reg:150
  assign n19490 = regsl[23:16]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19491 = {n19489, n19490};
  // upstream/rtl/T80/T80_Reg:150
  assign n19492 = regsh[31:24]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19493 = {n19491, n19492};
  // upstream/rtl/T80/T80_Reg:150
  assign n19494 = regsl[31:24]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19495 = {n19493, n19494};
  // upstream/rtl/T80/T80_Reg:150
  assign n19496 = regsh[39:32]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19497 = {n19495, n19496};
  // upstream/rtl/T80/T80_Reg:150
  assign n19498 = regsl[39:32]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19499 = {n19497, n19498};
  // upstream/rtl/T80/T80_Reg:150
  assign n19500 = regsh[47:40]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19501 = {n19499, n19500};
  // upstream/rtl/T80/T80_Reg:150
  assign n19502 = regsl[47:40]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19503 = {n19501, n19502};
  // upstream/rtl/T80/T80_Reg:150
  assign n19504 = regsh[55:48]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19505 = {n19503, n19504};
  // upstream/rtl/T80/T80_Reg:150
  assign n19506 = regsl[55:48]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19507 = {n19505, n19506};
  // upstream/rtl/T80/T80_Reg:150
  assign n19508 = regsh[63:56]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19509 = {n19507, n19508};
  // upstream/rtl/T80/T80_Reg:150
  assign n19510 = regsl[63:56]; // extract
  // upstream/rtl/T80/T80_Reg:150
  assign n19511 = {n19509, n19510};
  // upstream/rtl/T80/T80_Reg:108
  always @(posedge clk)
    n19512 <= n19445;
  // upstream/rtl/T80/T80_Reg:108
  always @(posedge clk)
    n19513 <= n19447;
  // upstream/rtl/T80/T80_Reg:135
  assign n19514 = n19432[2]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19515 = ~n19514;
  // upstream/rtl/T80/T80_Reg:135
  assign n19516 = n19432[1]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19517 = ~n19516;
  // upstream/rtl/T80/T80_Reg:135
  assign n19518 = n19515 & n19517;
  // upstream/rtl/T80/T80_Reg:135
  assign n19519 = n19515 & n19516;
  // upstream/rtl/T80/T80_Reg:135
  assign n19520 = n19514 & n19517;
  // upstream/rtl/T80/T80_Reg:135
  assign n19521 = n19514 & n19516;
  // upstream/rtl/T80/T80_Reg:135
  assign n19522 = n19432[0]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19523 = ~n19522;
  // upstream/rtl/T80/T80_Reg:135
  assign n19524 = n19518 & n19523;
  // upstream/rtl/T80/T80_Reg:135
  assign n19525 = n19518 & n19522;
  // upstream/rtl/T80/T80_Reg:135
  assign n19526 = n19519 & n19523;
  // upstream/rtl/T80/T80_Reg:135
  assign n19527 = n19519 & n19522;
  // upstream/rtl/T80/T80_Reg:135
  assign n19528 = n19520 & n19523;
  // upstream/rtl/T80/T80_Reg:135
  assign n19529 = n19520 & n19522;
  // upstream/rtl/T80/T80_Reg:135
  assign n19530 = n19521 & n19523;
  // upstream/rtl/T80/T80_Reg:135
  assign n19531 = n19521 & n19522;
  // upstream/rtl/T80/T80_Reg:135
  assign n19532 = regsh[7:0]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19533 = n19524 ? dih : n19532;
  // upstream/rtl/T80/T80_Reg:135
  assign n19534 = regsh[15:8]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19535 = n19525 ? dih : n19534;
  // upstream/rtl/T80/T80_Reg:135
  assign n19536 = regsh[23:16]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19537 = n19526 ? dih : n19536;
  // upstream/rtl/T80/T80_Reg:135
  assign n19538 = regsh[31:24]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19539 = n19527 ? dih : n19538;
  // upstream/rtl/T80/T80_Reg:135
  assign n19540 = regsh[39:32]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19541 = n19528 ? dih : n19540;
  // upstream/rtl/T80/T80_Reg:135
  assign n19542 = regsh[47:40]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19543 = n19529 ? dih : n19542;
  // upstream/rtl/T80/T80_Reg:135
  assign n19544 = regsh[55:48]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19545 = n19530 ? dih : n19544;
  // upstream/rtl/T80/T80_Reg:135
  assign n19546 = regsh[63:56]; // extract
  // upstream/rtl/T80/T80_Reg:135
  assign n19547 = n19531 ? dih : n19546;
  // upstream/rtl/T80/T80_Reg:135
  assign n19548 = {n19547, n19545, n19543, n19541, n19539, n19537, n19535, n19533};
  // upstream/rtl/T80/T80_Reg:138
  assign n19549 = n19438[2]; // extract
  // upstream/rtl/T80/T80_Reg:138
  assign n19550 = ~n19549;
  // upstream/rtl/T80/T80_Reg:138
  assign n19551 = n19438[1]; // extract
  // upstream/rtl/T80/T80_Reg:138
  assign n19552 = ~n19551;
  // upstream/rtl/T80/T80_Reg:138
  assign n19553 = n19550 & n19552;
  // upstream/rtl/T80/T80_Reg:138
  assign n19554 = n19550 & n19551;
  // upstream/rtl/T80/T80_Reg:138
  assign n19555 = n19549 & n19552;
  // upstream/rtl/T80/T80_Reg:138
  assign n19556 = n19549 & n19551;
  // upstream/rtl/T80/T80_Reg:138
  assign n19557 = n19438[0]; // extract
  // upstream/rtl/T80/T80_Reg:138
  assign n19558 = ~n19557;
  // upstream/rtl/T80/T80_Reg:138
  assign n19559 = n19553 & n19558;
  // upstream/rtl/T80/T80_Reg:138
  assign n19560 = n19553 & n19557;
  // upstream/rtl/T80/T80_Reg:138
  assign n19561 = n19554 & n19558;
  // upstream/rtl/T80/T80_Reg:138
  assign n19562 = n19554 & n19557;
  // upstream/rtl/T80/T80_Reg:138
  assign n19563 = n19555 & n19558;
  // upstream/rtl/T80/T80_Reg:138
  assign n19564 = n19555 & n19557;
  // upstream/rtl/T80/T80_Reg:138
  assign n19565 = n19556 & n19558;
  // upstream/rtl/T80/T80_Reg:138
  assign n19566 = n19556 & n19557;
  // upstream/rtl/T80/T80_Reg:138
  assign n19567 = regsl[7:0]; // extract
  // upstream/rtl/T80/T80_Reg:138
  assign n19568 = n19559 ? dil : n19567;
  // upstream/rtl/T80/T80_Reg:138
  assign n19569 = regsl[15:8]; // extract
  // upstream/rtl/T80/T80_Reg:138
  assign n19570 = n19560 ? dil : n19569;
  // upstream/rtl/T80/T80_Reg:138
  assign n19571 = regsl[23:16]; // extract
  // upstream/rtl/T80/T80_Reg:138
  assign n19572 = n19561 ? dil : n19571;
  // upstream/rtl/T80/T80_Reg:138
  assign n19573 = regsl[31:24]; // extract
  // upstream/rtl/T80/T80_Reg:138
  assign n19574 = n19562 ? dil : n19573;
  // upstream/rtl/T80/T80_Reg:138
  assign n19575 = regsl[39:32]; // extract
  // upstream/rtl/T80/T80_Reg:138
  assign n19576 = n19563 ? dil : n19575;
  // upstream/rtl/T80/T80_Reg:138
  assign n19577 = regsl[47:40]; // extract
  // upstream/rtl/T80/T80_Reg:138
  assign n19578 = n19564 ? dil : n19577;
  // upstream/rtl/T80/T80_Reg:138
  assign n19579 = regsl[55:48]; // extract
  // upstream/rtl/T80/T80_Reg:138
  assign n19580 = n19565 ? dil : n19579;
  // upstream/rtl/T80/T80_Reg:138
  assign n19581 = regsl[63:56]; // extract
  // upstream/rtl/T80/T80_Reg:138
  assign n19582 = n19566 ? dil : n19581;
  // upstream/rtl/T80/T80_Reg:138
  assign n19583 = {n19582, n19580, n19578, n19576, n19574, n19572, n19570, n19568};
  // upstream/rtl/T80/T80_Reg:144
  assign n19584 = regsh[n19453 * 8 +: 8]; //(Bmux)
  // upstream/rtl/T80/T80_Reg:145
  assign n19585 = regsl[n19458 * 8 +: 8]; //(Bmux)
  // upstream/rtl/T80/T80_Reg:146
  assign n19586 = regsh[n19463 * 8 +: 8]; //(Bmux)
  // upstream/rtl/T80/T80_Reg:147
  assign n19587 = regsl[n19468 * 8 +: 8]; //(Bmux)
  // upstream/rtl/T80/T80_Reg:148
  assign n19588 = regsh[n19473 * 8 +: 8]; //(Bmux)
  // upstream/rtl/T80/T80_Reg:149
  assign n19589 = regsl[n19478 * 8 +: 8]; //(Bmux)
endmodule
