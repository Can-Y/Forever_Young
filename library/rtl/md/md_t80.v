// Derived from _md_v8_rc2/md. See origin.csv and licenses/ for notices.
module md17_t80_reg_Brtl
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
  wire [7:0] n7450;
  wire [7:0] n7451;
  wire [7:0] n7452;
  wire [7:0] n7453;
  wire [7:0] n7454;
  wire [7:0] n7455;
  wire [7:0] n7456;
  wire [7:0] n7457;
  wire [7:0] n7458;
  wire [7:0] n7459;
  wire [7:0] n7460;
  wire [7:0] n7461;
  wire [7:0] n7462;
  wire [7:0] n7463;
  wire [7:0] n7464;
  wire [7:0] n7465;
  wire [2:0] n7468;
  wire [63:0] n7471;
  wire [2:0] n7474;
  wire [63:0] n7477;
  wire n7478;
  wire n7479;
  wire [63:0] n7480;
  wire [63:0] n7481;
  wire [63:0] n7482;
  wire [63:0] n7483;
  wire [2:0] n7489;
  wire [2:0] n7494;
  wire [2:0] n7499;
  wire [2:0] n7504;
  wire [2:0] n7509;
  wire [2:0] n7514;
  wire [7:0] n7517;
  wire [7:0] n7518;
  wire [15:0] n7519;
  wire [7:0] n7520;
  wire [23:0] n7521;
  wire [7:0] n7522;
  wire [31:0] n7523;
  wire [7:0] n7524;
  wire [39:0] n7525;
  wire [7:0] n7526;
  wire [47:0] n7527;
  wire [7:0] n7528;
  wire [55:0] n7529;
  wire [7:0] n7530;
  wire [63:0] n7531;
  wire [7:0] n7532;
  wire [71:0] n7533;
  wire [7:0] n7534;
  wire [79:0] n7535;
  wire [7:0] n7536;
  wire [87:0] n7537;
  wire [7:0] n7538;
  wire [95:0] n7539;
  wire [7:0] n7540;
  wire [103:0] n7541;
  wire [7:0] n7542;
  wire [111:0] n7543;
  wire [7:0] n7544;
  wire [119:0] n7545;
  wire [7:0] n7546;
  wire [127:0] n7547;
  reg [63:0] n7548;
  reg [63:0] n7549;
  wire n7550;
  wire n7551;
  wire n7552;
  wire n7553;
  wire n7554;
  wire n7555;
  wire n7556;
  wire n7557;
  wire n7558;
  wire n7559;
  wire n7560;
  wire n7561;
  wire n7562;
  wire n7563;
  wire n7564;
  wire n7565;
  wire n7566;
  wire n7567;
  wire [7:0] n7568;
  wire [7:0] n7569;
  wire [7:0] n7570;
  wire [7:0] n7571;
  wire [7:0] n7572;
  wire [7:0] n7573;
  wire [7:0] n7574;
  wire [7:0] n7575;
  wire [7:0] n7576;
  wire [7:0] n7577;
  wire [7:0] n7578;
  wire [7:0] n7579;
  wire [7:0] n7580;
  wire [7:0] n7581;
  wire [7:0] n7582;
  wire [7:0] n7583;
  wire [63:0] n7584;
  wire n7585;
  wire n7586;
  wire n7587;
  wire n7588;
  wire n7589;
  wire n7590;
  wire n7591;
  wire n7592;
  wire n7593;
  wire n7594;
  wire n7595;
  wire n7596;
  wire n7597;
  wire n7598;
  wire n7599;
  wire n7600;
  wire n7601;
  wire n7602;
  wire [7:0] n7603;
  wire [7:0] n7604;
  wire [7:0] n7605;
  wire [7:0] n7606;
  wire [7:0] n7607;
  wire [7:0] n7608;
  wire [7:0] n7609;
  wire [7:0] n7610;
  wire [7:0] n7611;
  wire [7:0] n7612;
  wire [7:0] n7613;
  wire [7:0] n7614;
  wire [7:0] n7615;
  wire [7:0] n7616;
  wire [7:0] n7617;
  wire [7:0] n7618;
  wire [63:0] n7619;
  wire [7:0] n7620;
  wire [7:0] n7621;
  wire [7:0] n7622;
  wire [7:0] n7623;
  wire [7:0] n7624;
  wire [7:0] n7625;
  assign doah = n7620; //(module output)
  assign doal = n7621; //(module output)
  assign dobh = n7622; //(module output)
  assign dobl = n7623; //(module output)
  assign doch = n7624; //(module output)
  assign docl = n7625; //(module output)
  assign dor = n7547; //(module output)
  /*# T80_Reg:101:16 */
  assign regsh = n7548; // (signal)
  /*# T80_Reg:102:16 */
  assign regsl = n7549; // (signal)
  /*# T80_Reg:110:48 */
  assign n7450 = dir[7:0]; // extract
  /*# T80_Reg:111:48 */
  assign n7451 = dir[15:8]; // extract
  /*# T80_Reg:113:48 */
  assign n7452 = dir[23:16]; // extract
  /*# T80_Reg:114:48 */
  assign n7453 = dir[31:24]; // extract
  /*# T80_Reg:116:48 */
  assign n7454 = dir[39:32]; // extract
  /*# T80_Reg:117:48 */
  assign n7455 = dir[47:40]; // extract
  /*# T80_Reg:119:48 */
  assign n7456 = dir[55:48]; // extract
  /*# T80_Reg:120:48 */
  assign n7457 = dir[63:56]; // extract
  /*# T80_Reg:122:48 */
  assign n7458 = dir[71:64]; // extract
  /*# T80_Reg:123:48 */
  assign n7459 = dir[79:72]; // extract
  /*# T80_Reg:125:48 */
  assign n7460 = dir[87:80]; // extract
  /*# T80_Reg:126:48 */
  assign n7461 = dir[95:88]; // extract
  /*# T80_Reg:128:48 */
  assign n7462 = dir[103:96]; // extract
  /*# T80_Reg:129:48 */
  assign n7463 = dir[111:104]; // extract
  /*# T80_Reg:131:48 */
  assign n7464 = dir[119:112]; // extract
  /*# T80_Reg:132:48 */
  assign n7465 = dir[127:120]; // extract
  /*# T80_Reg:135:47 */
  assign n7468 = 3'b111 - addra;
  /*# T80_Reg:133:25 */
  assign n7471 = n7478 ? n7584 : regsh;
  /*# T80_Reg:138:47 */
  assign n7474 = 3'b111 - addra;
  /*# T80_Reg:133:25 */
  assign n7477 = n7479 ? n7619 : regsl;
  /*# T80_Reg:133:25 */
  assign n7478 = weh & cen;
  /*# T80_Reg:133:25 */
  assign n7479 = wel & cen;
  /*# T80_Reg:109:25 */
  assign n7480 = {n7451, n7453, n7455, n7457, n7459, n7461, n7463, n7465};
  /*# T80_Reg:109:25 */
  assign n7481 = dirset ? n7480 : n7471;
  /*# T80_Reg:109:25 */
  assign n7482 = {n7450, n7452, n7454, n7456, n7458, n7460, n7462, n7464};
  /*# T80_Reg:109:25 */
  assign n7483 = dirset ? n7482 : n7477;
  /*# T80_Reg:144:23 */
  assign n7489 = 3'b111 - addra;
  /*# T80_Reg:145:23 */
  assign n7494 = 3'b111 - addra;
  /*# T80_Reg:146:23 */
  assign n7499 = 3'b111 - addrb;
  /*# T80_Reg:147:23 */
  assign n7504 = 3'b111 - addrb;
  /*# T80_Reg:148:23 */
  assign n7509 = 3'b111 - addrc;
  /*# T80_Reg:149:23 */
  assign n7514 = 3'b111 - addrc;
  /*# T80_Reg:150:22 */
  assign n7517 = regsh[7:0]; // extract
  /*# T80_Reg:150:33 */
  assign n7518 = regsl[7:0]; // extract
  /*# T80_Reg:150:26 */
  assign n7519 = {n7517, n7518};
  /*# T80_Reg:150:44 */
  assign n7520 = regsh[15:8]; // extract
  /*# T80_Reg:150:37 */
  assign n7521 = {n7519, n7520};
  /*# T80_Reg:150:55 */
  assign n7522 = regsl[15:8]; // extract
  /*# T80_Reg:150:48 */
  assign n7523 = {n7521, n7522};
  /*# T80_Reg:150:66 */
  assign n7524 = regsh[23:16]; // extract
  /*# T80_Reg:150:59 */
  assign n7525 = {n7523, n7524};
  /*# T80_Reg:150:77 */
  assign n7526 = regsl[23:16]; // extract
  /*# T80_Reg:150:70 */
  assign n7527 = {n7525, n7526};
  /*# T80_Reg:150:88 */
  assign n7528 = regsh[31:24]; // extract
  /*# T80_Reg:150:81 */
  assign n7529 = {n7527, n7528};
  /*# T80_Reg:150:99 */
  assign n7530 = regsl[31:24]; // extract
  /*# T80_Reg:150:92 */
  assign n7531 = {n7529, n7530};
  /*# T80_Reg:150:110 */
  assign n7532 = regsh[39:32]; // extract
  /*# T80_Reg:150:103 */
  assign n7533 = {n7531, n7532};
  /*# T80_Reg:150:121 */
  assign n7534 = regsl[39:32]; // extract
  /*# T80_Reg:150:114 */
  assign n7535 = {n7533, n7534};
  /*# T80_Reg:150:132 */
  assign n7536 = regsh[47:40]; // extract
  /*# T80_Reg:150:125 */
  assign n7537 = {n7535, n7536};
  /*# T80_Reg:150:143 */
  assign n7538 = regsl[47:40]; // extract
  /*# T80_Reg:150:136 */
  assign n7539 = {n7537, n7538};
  /*# T80_Reg:150:154 */
  assign n7540 = regsh[55:48]; // extract
  /*# T80_Reg:150:147 */
  assign n7541 = {n7539, n7540};
  /*# T80_Reg:150:165 */
  assign n7542 = regsl[55:48]; // extract
  /*# T80_Reg:150:158 */
  assign n7543 = {n7541, n7542};
  /*# T80_Reg:150:176 */
  assign n7544 = regsh[63:56]; // extract
  /*# T80_Reg:150:169 */
  assign n7545 = {n7543, n7544};
  /*# T80_Reg:150:187 */
  assign n7546 = regsl[63:56]; // extract
  /*# T80_Reg:150:180 */
  assign n7547 = {n7545, n7546};
  /*# T80_Reg:108:17 */
  always @(posedge clk)
    n7548 <= n7481;
  /*# T80_Reg:108:17 */
  always @(posedge clk)
    n7549 <= n7483;
  /*# T80_Reg:135:41 */
  assign n7550 = n7468[2]; // extract
  /*# T80_Reg:135:41 */
  assign n7551 = ~n7550;
  /*# T80_Reg:135:41 */
  assign n7552 = n7468[1]; // extract
  /*# T80_Reg:135:41 */
  assign n7553 = ~n7552;
  /*# T80_Reg:135:41 */
  assign n7554 = n7551 & n7553;
  /*# T80_Reg:135:41 */
  assign n7555 = n7551 & n7552;
  /*# T80_Reg:135:41 */
  assign n7556 = n7550 & n7553;
  /*# T80_Reg:135:41 */
  assign n7557 = n7550 & n7552;
  /*# T80_Reg:135:41 */
  assign n7558 = n7468[0]; // extract
  /*# T80_Reg:135:41 */
  assign n7559 = ~n7558;
  /*# T80_Reg:135:41 */
  assign n7560 = n7554 & n7559;
  /*# T80_Reg:135:41 */
  assign n7561 = n7554 & n7558;
  /*# T80_Reg:135:41 */
  assign n7562 = n7555 & n7559;
  /*# T80_Reg:135:41 */
  assign n7563 = n7555 & n7558;
  /*# T80_Reg:135:41 */
  assign n7564 = n7556 & n7559;
  /*# T80_Reg:135:41 */
  assign n7565 = n7556 & n7558;
  /*# T80_Reg:135:41 */
  assign n7566 = n7557 & n7559;
  /*# T80_Reg:135:41 */
  assign n7567 = n7557 & n7558;
  /*# T80_Reg:135:41 */
  assign n7568 = regsh[7:0]; // extract
  /*# T80_Reg:135:41 */
  assign n7569 = n7560 ? dih : n7568;
  /*# T80_Reg:135:41 */
  assign n7570 = regsh[15:8]; // extract
  /*# T80_Reg:135:41 */
  assign n7571 = n7561 ? dih : n7570;
  /*# T80_Reg:135:41 */
  assign n7572 = regsh[23:16]; // extract
  /*# T80_Reg:135:41 */
  assign n7573 = n7562 ? dih : n7572;
  /*# T80_Reg:135:41 */
  assign n7574 = regsh[31:24]; // extract
  /*# T80_Reg:135:41 */
  assign n7575 = n7563 ? dih : n7574;
  /*# T80_Reg:135:41 */
  assign n7576 = regsh[39:32]; // extract
  /*# T80_Reg:135:41 */
  assign n7577 = n7564 ? dih : n7576;
  /*# T80_Reg:135:41 */
  assign n7578 = regsh[47:40]; // extract
  /*# T80_Reg:135:41 */
  assign n7579 = n7565 ? dih : n7578;
  /*# T80_Reg:135:41 */
  assign n7580 = regsh[55:48]; // extract
  /*# T80_Reg:135:41 */
  assign n7581 = n7566 ? dih : n7580;
  /*# T80_Reg:135:41 */
  assign n7582 = regsh[63:56]; // extract
  /*# T80_Reg:135:41 */
  assign n7583 = n7567 ? dih : n7582;
  /*# T80_Reg:135:41 */
  assign n7584 = {n7583, n7581, n7579, n7577, n7575, n7573, n7571, n7569};
  /*# T80_Reg:138:41 */
  assign n7585 = n7474[2]; // extract
  /*# T80_Reg:138:41 */
  assign n7586 = ~n7585;
  /*# T80_Reg:138:41 */
  assign n7587 = n7474[1]; // extract
  /*# T80_Reg:138:41 */
  assign n7588 = ~n7587;
  /*# T80_Reg:138:41 */
  assign n7589 = n7586 & n7588;
  /*# T80_Reg:138:41 */
  assign n7590 = n7586 & n7587;
  /*# T80_Reg:138:41 */
  assign n7591 = n7585 & n7588;
  /*# T80_Reg:138:41 */
  assign n7592 = n7585 & n7587;
  /*# T80_Reg:138:41 */
  assign n7593 = n7474[0]; // extract
  /*# T80_Reg:138:41 */
  assign n7594 = ~n7593;
  /*# T80_Reg:138:41 */
  assign n7595 = n7589 & n7594;
  /*# T80_Reg:138:41 */
  assign n7596 = n7589 & n7593;
  /*# T80_Reg:138:41 */
  assign n7597 = n7590 & n7594;
  /*# T80_Reg:138:41 */
  assign n7598 = n7590 & n7593;
  /*# T80_Reg:138:41 */
  assign n7599 = n7591 & n7594;
  /*# T80_Reg:138:41 */
  assign n7600 = n7591 & n7593;
  /*# T80_Reg:138:41 */
  assign n7601 = n7592 & n7594;
  /*# T80_Reg:138:41 */
  assign n7602 = n7592 & n7593;
  /*# T80_Reg:138:41 */
  assign n7603 = regsl[7:0]; // extract
  /*# T80_Reg:138:41 */
  assign n7604 = n7595 ? dil : n7603;
  /*# T80_Reg:138:41 */
  assign n7605 = regsl[15:8]; // extract
  /*# T80_Reg:138:41 */
  assign n7606 = n7596 ? dil : n7605;
  /*# T80_Reg:138:41 */
  assign n7607 = regsl[23:16]; // extract
  /*# T80_Reg:138:41 */
  assign n7608 = n7597 ? dil : n7607;
  /*# T80_Reg:138:41 */
  assign n7609 = regsl[31:24]; // extract
  /*# T80_Reg:138:41 */
  assign n7610 = n7598 ? dil : n7609;
  /*# T80_Reg:138:41 */
  assign n7611 = regsl[39:32]; // extract
  /*# T80_Reg:138:41 */
  assign n7612 = n7599 ? dil : n7611;
  /*# T80_Reg:138:41 */
  assign n7613 = regsl[47:40]; // extract
  /*# T80_Reg:138:41 */
  assign n7614 = n7600 ? dil : n7613;
  /*# T80_Reg:138:41 */
  assign n7615 = regsl[55:48]; // extract
  /*# T80_Reg:138:41 */
  assign n7616 = n7601 ? dil : n7615;
  /*# T80_Reg:138:41 */
  assign n7617 = regsl[63:56]; // extract
  /*# T80_Reg:138:41 */
  assign n7618 = n7602 ? dil : n7617;
  /*# T80_Reg:138:41 */
  assign n7619 = {n7618, n7616, n7614, n7612, n7610, n7608, n7606, n7604};
  /*# T80_Reg:144:23 */
  assign n7620 = regsh[n7489 * 8 +: 8]; //(Bmux)
  /*# T80_Reg:145:23 */
  assign n7621 = regsl[n7494 * 8 +: 8]; //(Bmux)
  /*# T80_Reg:146:23 */
  assign n7622 = regsh[n7499 * 8 +: 8]; //(Bmux)
  /*# T80_Reg:147:23 */
  assign n7623 = regsl[n7504 * 8 +: 8]; //(Bmux)
  /*# T80_Reg:148:23 */
  assign n7624 = regsh[n7509 * 8 +: 8]; //(Bmux)
  /*# T80_Reg:149:23 */
  assign n7625 = regsl[n7514 * 8 +: 8]; //(Bmux)
endmodule

module md17_t80_alu_Brtl_0_0_1_2_3_4_5_6_7
  (input  arith16,
   input  z16,
   input  [15:0] wz,
   input  [1:0] xy_state,
   input  [3:0] alu_op,
   input  [5:0] ir,
   input  [1:0] iset,
   input  [7:0] busa,
   input  [7:0] busb,
   input  [7:0] f_in,
   output [7:0] q,
   output [7:0] f_out);
  wire usecarry;
  wire carry7_v;
  wire overflow_v;
  wire halfcarry_v;
  wire carry_v;
  wire [7:0] q_v;
  wire [7:0] bitmask;
  wire [2:0] n6862;
  wire n6865;
  wire n6868;
  wire n6871;
  wire n6874;
  wire n6877;
  wire n6880;
  wire n6883;
  wire [6:0] n6885;
  reg [7:0] n6886;
  wire n6887;
  wire n6888;
  wire n6889;
  wire n6890;
  wire [3:0] n6892;
  wire [3:0] n6893;
  wire n6894;
  wire n6895;
  wire n6896;
  wire n6897;
  wire n6898;
  wire [3:0] n6903;
  wire [3:0] n6904;
  wire [4:0] n6907;
  wire [5:0] n6908;
  wire [4:0] n6910;
  wire [5:0] n6912;
  wire [5:0] n6913;
  wire n6915;
  wire [3:0] n6916;
  wire [2:0] n6918;
  wire [2:0] n6919;
  wire n6920;
  wire [2:0] n6925;
  wire [2:0] n6926;
  wire [3:0] n6929;
  wire [4:0] n6930;
  wire [3:0] n6932;
  wire [4:0] n6934;
  wire [4:0] n6935;
  wire n6937;
  wire [2:0] n6938;
  wire n6940;
  wire n6941;
  wire n6942;
  wire n6947;
  wire n6948;
  wire [1:0] n6951;
  wire [2:0] n6952;
  wire [1:0] n6954;
  wire [2:0] n6956;
  wire [2:0] n6957;
  wire n6959;
  wire n6960;
  wire n6963;
  wire [2:0] n6971;
  wire n6973;
  wire n6975;
  wire n6976;
  wire n6978;
  wire n6979;
  wire n6981;
  wire n6983;
  wire n6984;
  wire n6986;
  wire n6987;
  wire [7:0] n6988;
  wire n6991;
  wire [7:0] n6992;
  wire n6995;
  wire [7:0] n6996;
  wire [3:0] n6998;
  reg n6999;
  reg n7000;
  wire n7001;
  reg n7002;
  reg n7003;
  reg [7:0] n7004;
  wire [2:0] n7005;
  wire n7007;
  wire n7008;
  wire n7009;
  wire n7010;
  wire n7011;
  wire n7012;
  wire n7013;
  wire n7015;
  wire n7017;
  wire n7018;
  wire n7020;
  wire n7021;
  wire [2:0] n7022;
  wire n7024;
  wire n7026;
  wire n7027;
  wire n7029;
  wire n7030;
  wire n7032;
  wire n7033;
  wire n7035;
  wire n7036;
  wire n7037;
  wire n7038;
  wire n7039;
  wire n7040;
  wire n7041;
  wire n7042;
  wire n7043;
  wire n7044;
  wire n7045;
  wire n7046;
  wire n7047;
  wire n7048;
  wire n7049;
  wire n7050;
  wire n7051;
  wire n7052;
  reg n7053;
  wire n7054;
  wire n7055;
  wire n7056;
  wire [1:0] n7057;
  wire n7058;
  wire [1:0] n7059;
  wire [1:0] n7060;
  wire n7062;
  wire n7064;
  wire n7065;
  wire n7067;
  wire n7068;
  wire n7070;
  wire n7071;
  wire n7073;
  wire n7074;
  wire n7076;
  wire n7077;
  wire n7079;
  wire n7080;
  wire n7082;
  wire n7083;
  wire n7084;
  wire n7087;
  wire n7088;
  wire [8:0] n7089;
  wire [3:0] n7090;
  wire n7092;
  wire n7093;
  wire n7094;
  wire [8:0] n7095;
  wire [3:0] n7096;
  wire n7098;
  wire n7101;
  wire [8:0] n7102;
  wire [8:0] n7104;
  wire n7105;
  wire [8:0] n7106;
  wire [8:0] n7107;
  wire [4:0] n7108;
  wire n7110;
  wire n7111;
  wire n7112;
  wire [8:0] n7114;
  wire [8:0] n7115;
  wire [8:0] n7116;
  wire [3:0] n7117;
  wire n7119;
  wire n7120;
  wire n7121;
  wire [8:0] n7122;
  wire [3:0] n7123;
  wire n7125;
  wire n7127;
  wire [8:0] n7128;
  wire [7:0] n7129;
  wire [7:0] n7131;
  wire n7132;
  wire [7:0] n7133;
  wire n7135;
  wire n7136;
  wire n7137;
  wire [8:0] n7138;
  wire [8:0] n7140;
  wire [8:0] n7141;
  wire [8:0] n7142;
  wire n7143;
  wire [8:0] n7144;
  wire n7145;
  wire n7146;
  wire n7147;
  wire n7148;
  wire n7149;
  wire [7:0] n7150;
  wire [7:0] n7151;
  wire n7153;
  wire n7156;
  wire n7157;
  wire n7158;
  wire n7159;
  wire n7160;
  wire n7161;
  wire n7162;
  wire n7163;
  wire n7164;
  wire n7165;
  wire n7166;
  wire n7167;
  wire n7168;
  wire n7169;
  wire n7170;
  wire n7171;
  wire n7172;
  wire n7173;
  wire n7175;
  wire [3:0] n7176;
  wire n7177;
  wire [3:0] n7178;
  wire [3:0] n7179;
  wire [3:0] n7180;
  wire [7:0] n7183;
  wire n7184;
  wire [7:0] n7185;
  wire n7186;
  wire [7:0] n7188;
  wire n7189;
  wire n7192;
  wire [7:0] n7193;
  wire n7194;
  wire [7:0] n7195;
  wire n7196;
  wire [7:0] n7197;
  wire n7198;
  wire n7199;
  wire [7:0] n7200;
  wire n7201;
  wire n7202;
  wire [7:0] n7203;
  wire n7204;
  wire n7205;
  wire [7:0] n7206;
  wire n7207;
  wire n7208;
  wire [7:0] n7209;
  wire n7210;
  wire n7211;
  wire [7:0] n7212;
  wire n7213;
  wire n7214;
  wire [7:0] n7215;
  wire n7216;
  wire n7217;
  wire n7218;
  wire n7220;
  wire n7222;
  wire n7223;
  wire [7:0] n7224;
  wire n7225;
  wire n7227;
  wire n7232;
  wire n7233;
  wire [2:0] n7236;
  wire n7238;
  wire n7240;
  wire n7241;
  wire n7242;
  wire n7243;
  wire n7244;
  wire n7245;
  wire n7246;
  wire n7247;
  wire n7249;
  wire [7:0] n7250;
  wire n7252;
  wire [7:0] n7253;
  wire [7:0] n7254;
  wire n7256;
  wire [2:0] n7257;
  wire [6:0] n7258;
  wire n7259;
  wire n7260;
  wire n7262;
  wire [6:0] n7263;
  wire n7264;
  wire n7265;
  wire n7267;
  wire [6:0] n7268;
  wire n7269;
  wire n7270;
  wire n7272;
  wire [6:0] n7273;
  wire n7274;
  wire n7275;
  wire n7277;
  wire [6:0] n7278;
  wire n7280;
  wire n7282;
  wire [6:0] n7283;
  wire n7285;
  wire n7287;
  wire [6:0] n7288;
  wire n7289;
  wire n7290;
  wire n7292;
  wire [6:0] n7293;
  wire n7295;
  wire [6:0] n7296;
  reg n7297;
  wire n7298;
  wire n7299;
  wire n7300;
  wire n7301;
  reg n7302;
  wire [5:0] n7303;
  wire [5:0] n7304;
  wire [5:0] n7305;
  wire [5:0] n7306;
  wire [5:0] n7307;
  wire [5:0] n7308;
  wire [5:0] n7309;
  wire [5:0] n7310;
  reg [5:0] n7311;
  wire n7312;
  wire n7313;
  wire n7314;
  wire n7315;
  reg n7316;
  wire [7:0] n7319;
  wire n7320;
  wire [7:0] n7321;
  wire n7322;
  wire [7:0] n7323;
  wire n7324;
  wire [7:0] n7326;
  wire n7327;
  wire n7330;
  wire [7:0] n7331;
  wire n7332;
  wire [7:0] n7333;
  wire n7334;
  wire n7335;
  wire [7:0] n7336;
  wire n7337;
  wire n7338;
  wire [7:0] n7339;
  wire n7340;
  wire n7341;
  wire [7:0] n7342;
  wire n7343;
  wire n7344;
  wire [7:0] n7345;
  wire n7346;
  wire n7347;
  wire [7:0] n7348;
  wire n7349;
  wire n7350;
  wire [7:0] n7351;
  wire n7352;
  wire n7353;
  wire n7354;
  wire n7356;
  wire n7357;
  wire n7358;
  wire n7359;
  wire [1:0] n7360;
  wire n7361;
  wire [1:0] n7362;
  wire [1:0] n7363;
  wire n7365;
  wire [6:0] n7366;
  wire n7367;
  reg n7368;
  wire n7369;
  reg n7370;
  wire n7371;
  reg n7372;
  wire n7373;
  reg n7374;
  wire n7375;
  reg n7376;
  wire n7377;
  reg n7378;
  wire n7379;
  wire n7380;
  wire n7381;
  reg n7382;
  wire n7383;
  wire n7384;
  wire n7385;
  reg n7386;
  wire n7394;
  wire n7395;
  wire n7396;
  wire n7397;
  wire n7398;
  wire n7399;
  reg n7401;
  wire [2:0] n7402;
  wire [2:0] n7403;
  wire [2:0] n7404;
  wire [2:0] n7405;
  wire [2:0] n7406;
  wire [2:0] n7407;
  wire [2:0] n7408;
  reg [2:0] n7410;
  wire [2:0] n7411;
  wire [2:0] n7412;
  wire [2:0] n7413;
  wire [2:0] n7414;
  wire [2:0] n7415;
  wire [2:0] n7416;
  wire [2:0] n7417;
  reg [2:0] n7419;
  wire n7420;
  wire n7421;
  wire n7422;
  wire n7423;
  wire n7424;
  wire n7425;
  reg n7427;
  wire [7:0] n7435;
  wire [7:0] n7438;
  wire [7:0] n7439;
  assign q = n7435; //(module output)
  assign f_out = n7439; //(module output)
  /*# T80_ALU:126:16 */
  assign usecarry = n6890; // (signal)
  /*# T80_ALU:127:16 */
  assign carry7_v = n6937; // (signal)
  /*# T80_ALU:128:16 */
  assign overflow_v = n6963; // (signal)
  /*# T80_ALU:129:16 */
  assign halfcarry_v = n6915; // (signal)
  /*# T80_ALU:130:16 */
  assign carry_v = n6959; // (signal)
  /*# T80_ALU:131:16 */
  assign q_v = n7438; // (signal)
  /*# T80_ALU:133:16 */
  assign bitmask = n6886; // (signal)
  /*# T80_ALU:137:16 */
  assign n6862 = ir[5:3]; // extract
  /*# T80_ALU:137:58 */
  assign n6865 = n6862 == 3'b000;
  /*# T80_ALU:138:94 */
  assign n6868 = n6862 == 3'b001;
  /*# T80_ALU:139:94 */
  assign n6871 = n6862 == 3'b010;
  /*# T80_ALU:140:94 */
  assign n6874 = n6862 == 3'b011;
  /*# T80_ALU:141:94 */
  assign n6877 = n6862 == 3'b100;
  /*# T80_ALU:142:94 */
  assign n6880 = n6862 == 3'b101;
  /*# T80_ALU:143:94 */
  assign n6883 = n6862 == 3'b110;
  /*# T80_ALU:137:9 */
  assign n6885 = {n6883, n6880, n6877, n6874, n6871, n6868, n6865};
  /*# T80_ALU:137:9 */
  always @*
    case (n6885)
      7'b1000000: n6886 = 8'b01000000;
      7'b0100000: n6886 = 8'b00100000;
      7'b0010000: n6886 = 8'b00010000;
      7'b0001000: n6886 = 8'b00001000;
      7'b0000100: n6886 = 8'b00000100;
      7'b0000010: n6886 = 8'b00000010;
      7'b0000001: n6886 = 8'b00000001;
      default: n6886 = 8'b10000000;
    endcase
  /*# T80_ALU:146:31 */
  assign n6887 = alu_op[2]; // extract
  /*# T80_ALU:146:21 */
  assign n6888 = ~n6887;
  /*# T80_ALU:146:45 */
  assign n6889 = alu_op[0]; // extract
  /*# T80_ALU:146:35 */
  assign n6890 = n6888 & n6889;
  /*# T80_ALU:147:20 */
  assign n6892 = busa[3:0]; // extract
  /*# T80_ALU:147:38 */
  assign n6893 = busb[3:0]; // extract
  /*# T80_ALU:147:58 */
  assign n6894 = alu_op[1]; // extract
  /*# T80_ALU:147:69 */
  assign n6895 = alu_op[1]; // extract
  /*# T80_ALU:147:95 */
  assign n6896 = f_in[0]; // extract
  /*# T80_ALU:147:87 */
  assign n6897 = usecarry & n6896;
  /*# T80_ALU:147:73 */
  assign n6898 = n6895 ^ n6897;
  /*# T80_ALU:115:32 */
  assign n6903 = ~n6893;
  /*# T80_ALU:114:17 */
  assign n6904 = n6894 ? n6903 : n6893;
  /*# T80_ALU:120:39 */
  assign n6907 = {1'b0, n6892};
  /*# T80_ALU:120:43 */
  assign n6908 = {n6907, n6898};
  /*# T80_ALU:120:70 */
  assign n6910 = {1'b0, n6904};
  /*# T80_ALU:120:76 */
  assign n6912 = {n6910, 1'b1};
  /*# T80_ALU:120:55 */
  assign n6913 = n6908 + n6912;
  /*# T80_ALU:121:31 */
  assign n6915 = n6913[5]; // extract
  /*# T80_ALU:122:46 */
  assign n6916 = n6913[4:1]; // extract
  /*# T80_ALU:148:20 */
  assign n6918 = busa[6:4]; // extract
  /*# T80_ALU:148:38 */
  assign n6919 = busb[6:4]; // extract
  /*# T80_ALU:148:58 */
  assign n6920 = alu_op[1]; // extract
  /*# T80_ALU:115:32 */
  assign n6925 = ~n6919;
  /*# T80_ALU:114:17 */
  assign n6926 = n6920 ? n6925 : n6919;
  /*# T80_ALU:120:39 */
  assign n6929 = {1'b0, n6918};
  /*# T80_ALU:120:43 */
  assign n6930 = {n6929, halfcarry_v};
  /*# T80_ALU:120:70 */
  assign n6932 = {1'b0, n6926};
  /*# T80_ALU:120:76 */
  assign n6934 = {n6932, 1'b1};
  /*# T80_ALU:120:55 */
  assign n6935 = n6930 + n6934;
  /*# T80_ALU:121:31 */
  assign n6937 = n6935[4]; // extract
  /*# T80_ALU:122:46 */
  assign n6938 = n6935[3:1]; // extract
  /*# T80_ALU:149:20 */
  assign n6940 = busa[7]; // extract
  /*# T80_ALU:149:38 */
  assign n6941 = busb[7]; // extract
  /*# T80_ALU:149:58 */
  assign n6942 = alu_op[1]; // extract
  /*# T80_ALU:115:32 */
  assign n6947 = ~n6941;
  /*# T80_ALU:114:17 */
  assign n6948 = n6942 ? n6947 : n6941;
  /*# T80_ALU:120:39 */
  assign n6951 = {1'b0, n6940};
  /*# T80_ALU:120:43 */
  assign n6952 = {n6951, carry7_v};
  /*# T80_ALU:120:70 */
  assign n6954 = {1'b0, n6948};
  /*# T80_ALU:120:76 */
  assign n6956 = {n6954, 1'b1};
  /*# T80_ALU:120:55 */
  assign n6957 = n6952 + n6956;
  /*# T80_ALU:121:31 */
  assign n6959 = n6957[2]; // extract
  /*# T80_ALU:122:46 */
  assign n6960 = n6957[1]; // extract
  /*# T80_ALU:157:47 */
  assign n6963 = carry_v ^ carry7_v;
  /*# T80_ALU:172:36 */
  assign n6971 = alu_op[2:0]; // extract
  /*# T80_ALU:173:25 */
  assign n6973 = n6971 == 3'b000;
  /*# T80_ALU:173:36 */
  assign n6975 = n6971 == 3'b001;
  /*# T80_ALU:173:36 */
  assign n6976 = n6973 | n6975;
  /*# T80_ALU:181:50 */
  assign n6978 = ~carry_v;
  /*# T80_ALU:182:50 */
  assign n6979 = ~halfcarry_v;
  /*# T80_ALU:178:25 */
  assign n6981 = n6971 == 3'b010;
  /*# T80_ALU:178:36 */
  assign n6983 = n6971 == 3'b011;
  /*# T80_ALU:178:36 */
  assign n6984 = n6981 | n6983;
  /*# T80_ALU:178:44 */
  assign n6986 = n6971 == 3'b111;
  /*# T80_ALU:178:44 */
  assign n6987 = n6984 | n6986;
  /*# T80_ALU:185:57 */
  assign n6988 = busa & busb;
  /*# T80_ALU:184:25 */
  assign n6991 = n6971 == 3'b100;
  /*# T80_ALU:188:57 */
  assign n6992 = busa ^ busb;
  /*# T80_ALU:187:25 */
  assign n6995 = n6971 == 3'b101;
  /*# T80_ALU:191:57 */
  assign n6996 = busa | busb;
  /*# T80_ALU:172:25 */
  assign n6998 = {n6995, n6991, n6987, n6976};
  /*# T80_ALU:172:25 */
  always @*
    case (n6998)
      4'b1000: n6999 = 1'b0;
      4'b0100: n6999 = 1'b0;
      4'b0010: n6999 = n6978;
      4'b0001: n6999 = carry_v;
      default: n6999 = 1'b0;
    endcase
  /*# T80_ALU:172:25 */
  always @*
    case (n6998)
      4'b1000: n7000 = 1'b0;
      4'b0100: n7000 = 1'b0;
      4'b0010: n7000 = 1'b1;
      4'b0001: n7000 = 1'b0;
      default: n7000 = 1'b0;
    endcase
  /*# T80_ALU:98:17 */
  assign n7001 = f_in[2]; // extract
  /*# T80_ALU:172:25 */
  always @*
    case (n6998)
      4'b1000: n7002 = n7001;
      4'b0100: n7002 = n7001;
      4'b0010: n7002 = overflow_v;
      4'b0001: n7002 = overflow_v;
      default: n7002 = n7001;
    endcase
  /*# T80_ALU:172:25 */
  always @*
    case (n6998)
      4'b1000: n7003 = 1'b0;
      4'b0100: n7003 = 1'b1;
      4'b0010: n7003 = n6979;
      4'b0001: n7003 = halfcarry_v;
      default: n7003 = 1'b0;
    endcase
  /*# T80_ALU:172:25 */
  always @*
    case (n6998)
      4'b1000: n7004 = n6992;
      4'b0100: n7004 = n6988;
      4'b0010: n7004 = q_v;
      4'b0001: n7004 = q_v;
      default: n7004 = n6996;
    endcase
  /*# T80_ALU:194:34 */
  assign n7005 = alu_op[2:0]; // extract
  /*# T80_ALU:194:47 */
  assign n7007 = n7005 == 3'b111;
  /*# T80_ALU:195:54 */
  assign n7008 = busb[3]; // extract
  /*# T80_ALU:196:54 */
  assign n7009 = busb[5]; // extract
  /*# T80_ALU:198:53 */
  assign n7010 = n7004[3]; // extract
  /*# T80_ALU:199:53 */
  assign n7011 = n7004[5]; // extract
  /*# T80_ALU:194:25 */
  assign n7012 = n7007 ? n7008 : n7010;
  /*# T80_ALU:194:25 */
  assign n7013 = n7007 ? n7009 : n7011;
  /*# T80_ALU:201:44 */
  assign n7015 = n7004 == 8'b00000000;
  /*# T80_ALU:204:62 */
  assign n7017 = f_in[6]; // extract
  /*# T80_ALU:203:33 */
  assign n7018 = z16 ? n7017 : 1'b1;
  /*# T80_ALU:201:25 */
  assign n7020 = n7015 ? n7018 : 1'b0;
  /*# T80_ALU:209:45 */
  assign n7021 = n7004[7]; // extract
  /*# T80_ALU:210:36 */
  assign n7022 = alu_op[2:0]; // extract
  /*# T80_ALU:211:25 */
  assign n7024 = n7022 == 3'b000;
  /*# T80_ALU:211:36 */
  assign n7026 = n7022 == 3'b001;
  /*# T80_ALU:211:36 */
  assign n7027 = n7024 | n7026;
  /*# T80_ALU:211:44 */
  assign n7029 = n7022 == 3'b010;
  /*# T80_ALU:211:44 */
  assign n7030 = n7027 | n7029;
  /*# T80_ALU:211:52 */
  assign n7032 = n7022 == 3'b011;
  /*# T80_ALU:211:52 */
  assign n7033 = n7030 | n7032;
  /*# T80_ALU:211:60 */
  assign n7035 = n7022 == 3'b111;
  /*# T80_ALU:211:60 */
  assign n7036 = n7033 | n7035;
  /*# T80_ALU:213:58 */
  assign n7037 = n7004[0]; // extract
  /*# T80_ALU:213:69 */
  assign n7038 = n7004[1]; // extract
  /*# T80_ALU:213:62 */
  assign n7039 = n7037 ^ n7038;
  /*# T80_ALU:213:80 */
  assign n7040 = n7004[2]; // extract
  /*# T80_ALU:213:73 */
  assign n7041 = n7039 ^ n7040;
  /*# T80_ALU:213:91 */
  assign n7042 = n7004[3]; // extract
  /*# T80_ALU:213:84 */
  assign n7043 = n7041 ^ n7042;
  /*# T80_ALU:214:44 */
  assign n7044 = n7004[4]; // extract
  /*# T80_ALU:213:95 */
  assign n7045 = n7043 ^ n7044;
  /*# T80_ALU:214:55 */
  assign n7046 = n7004[5]; // extract
  /*# T80_ALU:214:48 */
  assign n7047 = n7045 ^ n7046;
  /*# T80_ALU:214:66 */
  assign n7048 = n7004[6]; // extract
  /*# T80_ALU:214:59 */
  assign n7049 = n7047 ^ n7048;
  /*# T80_ALU:214:77 */
  assign n7050 = n7004[7]; // extract
  /*# T80_ALU:214:70 */
  assign n7051 = n7049 ^ n7050;
  /*# T80_ALU:213:50 */
  assign n7052 = ~n7051;
  /*# T80_ALU:210:25 */
  always @*
    case (n7036)
      1'b1: n7053 = n7002;
      default: n7053 = n7052;
    endcase
  /*# T80_ALU:217:54 */
  assign n7054 = f_in[7]; // extract
  /*# T80_ALU:218:54 */
  assign n7055 = f_in[6]; // extract
  /*# T80_ALU:219:54 */
  assign n7056 = f_in[2]; // extract
  /*# T80_ALU:216:25 */
  assign n7057 = {n7054, n7055};
  /*# T80_ALU:216:25 */
  assign n7058 = arith16 ? n7056 : n7053;
  /*# T80_ALU:98:17 */
  assign n7059 = {n7021, n7020};
  /*# T80_ALU:216:25 */
  assign n7060 = arith16 ? n7057 : n7059;
  /*# T80_ALU:169:17 */
  assign n7062 = alu_op == 4'b0000;
  /*# T80_ALU:169:29 */
  assign n7064 = alu_op == 4'b0001;
  /*# T80_ALU:169:29 */
  assign n7065 = n7062 | n7064;
  /*# T80_ALU:169:38 */
  assign n7067 = alu_op == 4'b0010;
  /*# T80_ALU:169:38 */
  assign n7068 = n7065 | n7067;
  /*# T80_ALU:169:48 */
  assign n7070 = alu_op == 4'b0011;
  /*# T80_ALU:169:48 */
  assign n7071 = n7068 | n7070;
  /*# T80_ALU:169:57 */
  assign n7073 = alu_op == 4'b0100;
  /*# T80_ALU:169:57 */
  assign n7074 = n7071 | n7073;
  /*# T80_ALU:169:66 */
  assign n7076 = alu_op == 4'b0101;
  /*# T80_ALU:169:66 */
  assign n7077 = n7074 | n7076;
  /*# T80_ALU:169:75 */
  assign n7079 = alu_op == 4'b0110;
  /*# T80_ALU:169:75 */
  assign n7080 = n7077 | n7079;
  /*# T80_ALU:169:84 */
  assign n7082 = alu_op == 4'b0111;
  /*# T80_ALU:169:84 */
  assign n7083 = n7080 | n7082;
  /*# T80_ALU:223:46 */
  assign n7084 = f_in[4]; // extract
  /*# T80_ALU:227:32 */
  assign n7087 = f_in[1]; // extract
  /*# T80_ALU:227:41 */
  assign n7088 = ~n7087;
  /*# T80_ALU:163:26 */
  assign n7089 = {1'b0, busa};
  /*# T80_ALU:230:41 */
  assign n7090 = n7089[3:0]; // extract
  /*# T80_ALU:230:54 */
  assign n7092 = $unsigned(n7090) > $unsigned(4'b1001);
  /*# T80_ALU:230:65 */
  assign n7093 = f_in[4]; // extract
  /*# T80_ALU:230:58 */
  assign n7094 = n7092 | n7093;
  /*# T80_ALU:163:26 */
  assign n7095 = {1'b0, busa};
  /*# T80_ALU:231:50 */
  assign n7096 = n7095[3:0]; // extract
  /*# T80_ALU:231:63 */
  assign n7098 = $unsigned(n7096) > $unsigned(4'b1001);
  /*# T80_ALU:231:41 */
  assign n7101 = n7098 ? 1'b1 : 1'b0;
  /*# T80_ALU:163:26 */
  assign n7102 = {1'b0, busa};
  /*# T80_ALU:236:56 */
  assign n7104 = n7102 + 9'b000000110;
  /*# T80_ALU:230:33 */
  assign n7105 = n7094 ? n7101 : n7084;
  /*# T80_ALU:163:26 */
  assign n7106 = {1'b0, busa};
  /*# T80_ALU:230:33 */
  assign n7107 = n7094 ? n7104 : n7106;
  /*# T80_ALU:239:41 */
  assign n7108 = n7107[8:4]; // extract
  /*# T80_ALU:239:54 */
  assign n7110 = $unsigned(n7108) > $unsigned(5'b01001);
  /*# T80_ALU:239:65 */
  assign n7111 = f_in[0]; // extract
  /*# T80_ALU:239:58 */
  assign n7112 = n7110 | n7111;
  /*# T80_ALU:240:56 */
  assign n7114 = n7107 + 9'b001100000;
  /*# T80_ALU:239:33 */
  assign n7115 = n7112 ? n7114 : n7107;
  /*# T80_ALU:163:26 */
  assign n7116 = {1'b0, busa};
  /*# T80_ALU:244:41 */
  assign n7117 = n7116[3:0]; // extract
  /*# T80_ALU:244:54 */
  assign n7119 = $unsigned(n7117) > $unsigned(4'b1001);
  /*# T80_ALU:244:65 */
  assign n7120 = f_in[4]; // extract
  /*# T80_ALU:244:58 */
  assign n7121 = n7119 | n7120;
  /*# T80_ALU:163:26 */
  assign n7122 = {1'b0, busa};
  /*# T80_ALU:245:49 */
  assign n7123 = n7122[3:0]; // extract
  /*# T80_ALU:245:62 */
  assign n7125 = $unsigned(n7123) > $unsigned(4'b0101);
  /*# T80_ALU:244:33 */
  assign n7127 = n7132 ? 1'b0 : n7084;
  /*# T80_ALU:163:26 */
  assign n7128 = {1'b0, busa};
  /*# T80_ALU:248:67 */
  assign n7129 = n7128[7:0]; // extract
  /*# T80_ALU:248:80 */
  assign n7131 = n7129 - 8'b00000110;
  /*# T80_ALU:244:33 */
  assign n7132 = n7125 & n7121;
  /*# T80_ALU:244:33 */
  assign n7133 = n7121 ? n7131 : busa;
  /*# T80_ALU:250:51 */
  assign n7135 = $unsigned(busa) > $unsigned(8'b10011001);
  /*# T80_ALU:250:64 */
  assign n7136 = f_in[0]; // extract
  /*# T80_ALU:250:57 */
  assign n7137 = n7135 | n7136;
  /*# T80_ALU:163:26 */
  assign n7138 = {1'b0, n7133};
  /*# T80_ALU:251:56 */
  assign n7140 = n7138 - 9'b101100000;
  /*# T80_ALU:163:26 */
  assign n7141 = {1'b0, n7133};
  /*# T80_ALU:250:33 */
  assign n7142 = n7137 ? n7140 : n7141;
  /*# T80_ALU:227:25 */
  assign n7143 = n7088 ? n7105 : n7127;
  /*# T80_ALU:227:25 */
  assign n7144 = n7088 ? n7115 : n7142;
  /*# T80_ALU:254:47 */
  assign n7145 = n7144[3]; // extract
  /*# T80_ALU:255:47 */
  assign n7146 = n7144[5]; // extract
  /*# T80_ALU:256:46 */
  assign n7147 = f_in[0]; // extract
  /*# T80_ALU:256:63 */
  assign n7148 = n7144[8]; // extract
  /*# T80_ALU:256:55 */
  assign n7149 = n7147 | n7148;
  /*# T80_ALU:257:54 */
  assign n7150 = n7144[7:0]; // extract
  /*# T80_ALU:258:33 */
  assign n7151 = n7144[7:0]; // extract
  /*# T80_ALU:258:46 */
  assign n7153 = n7151 == 8'b00000000;
  /*# T80_ALU:258:25 */
  assign n7156 = n7153 ? 1'b1 : 1'b0;
  /*# T80_ALU:263:47 */
  assign n7157 = n7144[7]; // extract
  /*# T80_ALU:264:52 */
  assign n7158 = n7144[0]; // extract
  /*# T80_ALU:264:65 */
  assign n7159 = n7144[1]; // extract
  /*# T80_ALU:264:56 */
  assign n7160 = n7158 ^ n7159;
  /*# T80_ALU:264:78 */
  assign n7161 = n7144[2]; // extract
  /*# T80_ALU:264:69 */
  assign n7162 = n7160 ^ n7161;
  /*# T80_ALU:264:91 */
  assign n7163 = n7144[3]; // extract
  /*# T80_ALU:264:82 */
  assign n7164 = n7162 ^ n7163;
  /*# T80_ALU:265:38 */
  assign n7165 = n7144[4]; // extract
  /*# T80_ALU:264:95 */
  assign n7166 = n7164 ^ n7165;
  /*# T80_ALU:265:51 */
  assign n7167 = n7144[5]; // extract
  /*# T80_ALU:265:42 */
  assign n7168 = n7166 ^ n7167;
  /*# T80_ALU:265:64 */
  assign n7169 = n7144[6]; // extract
  /*# T80_ALU:265:55 */
  assign n7170 = n7168 ^ n7169;
  /*# T80_ALU:265:77 */
  assign n7171 = n7144[7]; // extract
  /*# T80_ALU:265:68 */
  assign n7172 = n7170 ^ n7171;
  /*# T80_ALU:264:42 */
  assign n7173 = ~n7172;
  /*# T80_ALU:221:17 */
  assign n7175 = alu_op == 4'b1100;
  /*# T80_ALU:268:48 */
  assign n7176 = busa[7:4]; // extract
  /*# T80_ALU:269:34 */
  assign n7177 = alu_op[0]; // extract
  /*# T80_ALU:270:56 */
  assign n7178 = busb[7:4]; // extract
  /*# T80_ALU:272:56 */
  assign n7179 = busb[3:0]; // extract
  /*# T80_ALU:269:25 */
  assign n7180 = n7177 ? n7178 : n7179;
  /*# T80_ALU:162:26 */
  assign n7183 = {n7176, n7180};
  /*# T80_ALU:276:45 */
  assign n7184 = n7183[3]; // extract
  /*# T80_ALU:162:26 */
  assign n7185 = {n7176, n7180};
  /*# T80_ALU:277:45 */
  assign n7186 = n7185[5]; // extract
  /*# T80_ALU:162:26 */
  assign n7188 = {n7176, n7180};
  /*# T80_ALU:278:44 */
  assign n7189 = n7188 == 8'b00000000;
  /*# T80_ALU:278:25 */
  assign n7192 = n7189 ? 1'b1 : 1'b0;
  /*# T80_ALU:162:26 */
  assign n7193 = {n7176, n7180};
  /*# T80_ALU:283:45 */
  assign n7194 = n7193[7]; // extract
  /*# T80_ALU:162:26 */
  assign n7195 = {n7176, n7180};
  /*# T80_ALU:284:50 */
  assign n7196 = n7195[0]; // extract
  /*# T80_ALU:162:26 */
  assign n7197 = {n7176, n7180};
  /*# T80_ALU:284:61 */
  assign n7198 = n7197[1]; // extract
  /*# T80_ALU:284:54 */
  assign n7199 = n7196 ^ n7198;
  /*# T80_ALU:162:26 */
  assign n7200 = {n7176, n7180};
  /*# T80_ALU:284:72 */
  assign n7201 = n7200[2]; // extract
  /*# T80_ALU:284:65 */
  assign n7202 = n7199 ^ n7201;
  /*# T80_ALU:162:26 */
  assign n7203 = {n7176, n7180};
  /*# T80_ALU:284:83 */
  assign n7204 = n7203[3]; // extract
  /*# T80_ALU:284:76 */
  assign n7205 = n7202 ^ n7204;
  /*# T80_ALU:162:26 */
  assign n7206 = {n7176, n7180};
  /*# T80_ALU:285:36 */
  assign n7207 = n7206[4]; // extract
  /*# T80_ALU:284:87 */
  assign n7208 = n7205 ^ n7207;
  /*# T80_ALU:162:26 */
  assign n7209 = {n7176, n7180};
  /*# T80_ALU:285:47 */
  assign n7210 = n7209[5]; // extract
  /*# T80_ALU:285:40 */
  assign n7211 = n7208 ^ n7210;
  /*# T80_ALU:162:26 */
  assign n7212 = {n7176, n7180};
  /*# T80_ALU:285:58 */
  assign n7213 = n7212[6]; // extract
  /*# T80_ALU:285:51 */
  assign n7214 = n7211 ^ n7213;
  /*# T80_ALU:162:26 */
  assign n7215 = {n7176, n7180};
  /*# T80_ALU:285:69 */
  assign n7216 = n7215[7]; // extract
  /*# T80_ALU:285:62 */
  assign n7217 = n7214 ^ n7216;
  /*# T80_ALU:284:42 */
  assign n7218 = ~n7217;
  /*# T80_ALU:266:17 */
  assign n7220 = alu_op == 4'b1101;
  /*# T80_ALU:266:29 */
  assign n7222 = alu_op == 4'b1110;
  /*# T80_ALU:266:29 */
  assign n7223 = n7220 | n7222;
  /*# T80_ALU:288:49 */
  assign n7224 = busb & bitmask;
  /*# T80_ALU:289:45 */
  assign n7225 = n7224[7]; // extract
  /*# T80_ALU:290:44 */
  assign n7227 = n7224 == 8'b00000000;
  /*# T80_ALU:290:25 */
  assign n7232 = n7227 ? 1'b1 : 1'b0;
  /*# T80_ALU:290:25 */
  assign n7233 = n7227 ? 1'b1 : 1'b0;
  /*# T80_ALU:299:30 */
  assign n7236 = ir[2:0]; // extract
  /*# T80_ALU:299:43 */
  assign n7238 = n7236 == 3'b110;
  /*# T80_ALU:299:63 */
  assign n7240 = xy_state != 2'b00;
  /*# T80_ALU:299:51 */
  assign n7241 = n7238 | n7240;
  /*# T80_ALU:300:52 */
  assign n7242 = wz[11]; // extract
  /*# T80_ALU:301:52 */
  assign n7243 = wz[13]; // extract
  /*# T80_ALU:303:54 */
  assign n7244 = busb[3]; // extract
  /*# T80_ALU:304:54 */
  assign n7245 = busb[5]; // extract
  /*# T80_ALU:299:25 */
  assign n7246 = n7241 ? n7242 : n7244;
  /*# T80_ALU:299:25 */
  assign n7247 = n7241 ? n7243 : n7245;
  /*# T80_ALU:286:17 */
  assign n7249 = alu_op == 4'b1001;
  /*# T80_ALU:308:49 */
  assign n7250 = busb | bitmask;
  /*# T80_ALU:306:17 */
  assign n7252 = alu_op == 4'b1010;
  /*# T80_ALU:311:53 */
  assign n7253 = ~bitmask;
  /*# T80_ALU:311:49 */
  assign n7254 = busb & n7253;
  /*# T80_ALU:309:17 */
  assign n7256 = alu_op == 4'b1011;
  /*# T80_ALU:314:32 */
  assign n7257 = ir[5:3]; // extract
  /*# T80_ALU:316:56 */
  assign n7258 = busa[6:0]; // extract
  /*# T80_ALU:317:47 */
  assign n7259 = busa[7]; // extract
  /*# T80_ALU:318:54 */
  assign n7260 = busa[7]; // extract
  /*# T80_ALU:315:25 */
  assign n7262 = n7257 == 3'b000;
  /*# T80_ALU:320:56 */
  assign n7263 = busa[6:0]; // extract
  /*# T80_ALU:321:47 */
  assign n7264 = f_in[0]; // extract
  /*# T80_ALU:322:54 */
  assign n7265 = busa[7]; // extract
  /*# T80_ALU:319:25 */
  assign n7267 = n7257 == 3'b010;
  /*# T80_ALU:324:56 */
  assign n7268 = busa[7:1]; // extract
  /*# T80_ALU:325:47 */
  assign n7269 = busa[0]; // extract
  /*# T80_ALU:326:54 */
  assign n7270 = busa[0]; // extract
  /*# T80_ALU:323:25 */
  assign n7272 = n7257 == 3'b001;
  /*# T80_ALU:328:56 */
  assign n7273 = busa[7:1]; // extract
  /*# T80_ALU:329:47 */
  assign n7274 = f_in[0]; // extract
  /*# T80_ALU:330:54 */
  assign n7275 = busa[0]; // extract
  /*# T80_ALU:327:25 */
  assign n7277 = n7257 == 3'b011;
  /*# T80_ALU:332:56 */
  assign n7278 = busa[6:0]; // extract
  /*# T80_ALU:334:54 */
  assign n7280 = busa[7]; // extract
  /*# T80_ALU:331:25 */
  assign n7282 = n7257 == 3'b100;
  /*# T80_ALU:341:64 */
  assign n7283 = busa[6:0]; // extract
  /*# T80_ALU:343:62 */
  assign n7285 = busa[7]; // extract
  /*# T80_ALU:335:25 */
  assign n7287 = n7257 == 3'b110;
  /*# T80_ALU:346:56 */
  assign n7288 = busa[7:1]; // extract
  /*# T80_ALU:347:47 */
  assign n7289 = busa[7]; // extract
  /*# T80_ALU:348:54 */
  assign n7290 = busa[0]; // extract
  /*# T80_ALU:345:25 */
  assign n7292 = n7257 == 3'b101;
  /*# T80_ALU:350:56 */
  assign n7293 = busa[7:1]; // extract
  /*# T80_ALU:352:54 */
  assign n7295 = busa[0]; // extract
  /*# T80_ALU:314:25 */
  assign n7296 = {n7292, n7287, n7282, n7277, n7272, n7267, n7262};
  /*# T80_ALU:314:25 */
  always @*
    case (n7296)
      7'b1000000: n7297 = n7290;
      7'b0100000: n7297 = n7285;
      7'b0010000: n7297 = n7280;
      7'b0001000: n7297 = n7275;
      7'b0000100: n7297 = n7270;
      7'b0000010: n7297 = n7265;
      7'b0000001: n7297 = n7260;
      default: n7297 = n7295;
    endcase
  /*# T80_ALU:324:56 */
  assign n7298 = n7268[0]; // extract
  /*# T80_ALU:328:56 */
  assign n7299 = n7273[0]; // extract
  /*# T80_ALU:346:56 */
  assign n7300 = n7288[0]; // extract
  /*# T80_ALU:350:56 */
  assign n7301 = n7293[0]; // extract
  /*# T80_ALU:314:25 */
  always @*
    case (n7296)
      7'b1000000: n7302 = n7300;
      7'b0100000: n7302 = 1'b1;
      7'b0010000: n7302 = 1'b0;
      7'b0001000: n7302 = n7299;
      7'b0000100: n7302 = n7298;
      7'b0000010: n7302 = n7264;
      7'b0000001: n7302 = n7259;
      default: n7302 = n7301;
    endcase
  /*# T80_ALU:316:56 */
  assign n7303 = n7258[5:0]; // extract
  /*# T80_ALU:320:56 */
  assign n7304 = n7263[5:0]; // extract
  /*# T80_ALU:324:56 */
  assign n7305 = n7268[6:1]; // extract
  /*# T80_ALU:328:56 */
  assign n7306 = n7273[6:1]; // extract
  /*# T80_ALU:332:56 */
  assign n7307 = n7278[5:0]; // extract
  /*# T80_ALU:341:64 */
  assign n7308 = n7283[5:0]; // extract
  /*# T80_ALU:346:56 */
  assign n7309 = n7288[6:1]; // extract
  /*# T80_ALU:350:56 */
  assign n7310 = n7293[6:1]; // extract
  /*# T80_ALU:314:25 */
  always @*
    case (n7296)
      7'b1000000: n7311 = n7309;
      7'b0100000: n7311 = n7308;
      7'b0010000: n7311 = n7307;
      7'b0001000: n7311 = n7306;
      7'b0000100: n7311 = n7305;
      7'b0000010: n7311 = n7304;
      7'b0000001: n7311 = n7303;
      default: n7311 = n7310;
    endcase
  /*# T80_ALU:316:56 */
  assign n7312 = n7258[6]; // extract
  /*# T80_ALU:320:56 */
  assign n7313 = n7263[6]; // extract
  /*# T80_ALU:332:56 */
  assign n7314 = n7278[6]; // extract
  /*# T80_ALU:341:64 */
  assign n7315 = n7283[6]; // extract
  /*# T80_ALU:314:25 */
  always @*
    case (n7296)
      7'b1000000: n7316 = n7289;
      7'b0100000: n7316 = n7315;
      7'b0010000: n7316 = n7314;
      7'b0001000: n7316 = n7274;
      7'b0000100: n7316 = n7269;
      7'b0000010: n7316 = n7313;
      7'b0000001: n7316 = n7312;
      default: n7316 = 1'b0;
    endcase
  /*# T80_ALU:162:26 */
  assign n7319 = {n7316, n7311, n7302};
  /*# T80_ALU:356:45 */
  assign n7320 = n7319[3]; // extract
  /*# T80_ALU:162:26 */
  assign n7321 = {n7316, n7311, n7302};
  /*# T80_ALU:357:45 */
  assign n7322 = n7321[5]; // extract
  /*# T80_ALU:162:26 */
  assign n7323 = {n7316, n7311, n7302};
  /*# T80_ALU:358:45 */
  assign n7324 = n7323[7]; // extract
  /*# T80_ALU:162:26 */
  assign n7326 = {n7316, n7311, n7302};
  /*# T80_ALU:359:44 */
  assign n7327 = n7326 == 8'b00000000;
  /*# T80_ALU:359:25 */
  assign n7330 = n7327 ? 1'b1 : 1'b0;
  /*# T80_ALU:162:26 */
  assign n7331 = {n7316, n7311, n7302};
  /*# T80_ALU:364:50 */
  assign n7332 = n7331[0]; // extract
  /*# T80_ALU:162:26 */
  assign n7333 = {n7316, n7311, n7302};
  /*# T80_ALU:364:61 */
  assign n7334 = n7333[1]; // extract
  /*# T80_ALU:364:54 */
  assign n7335 = n7332 ^ n7334;
  /*# T80_ALU:162:26 */
  assign n7336 = {n7316, n7311, n7302};
  /*# T80_ALU:364:72 */
  assign n7337 = n7336[2]; // extract
  /*# T80_ALU:364:65 */
  assign n7338 = n7335 ^ n7337;
  /*# T80_ALU:162:26 */
  assign n7339 = {n7316, n7311, n7302};
  /*# T80_ALU:364:83 */
  assign n7340 = n7339[3]; // extract
  /*# T80_ALU:364:76 */
  assign n7341 = n7338 ^ n7340;
  /*# T80_ALU:162:26 */
  assign n7342 = {n7316, n7311, n7302};
  /*# T80_ALU:365:36 */
  assign n7343 = n7342[4]; // extract
  /*# T80_ALU:364:87 */
  assign n7344 = n7341 ^ n7343;
  /*# T80_ALU:162:26 */
  assign n7345 = {n7316, n7311, n7302};
  /*# T80_ALU:365:47 */
  assign n7346 = n7345[5]; // extract
  /*# T80_ALU:365:40 */
  assign n7347 = n7344 ^ n7346;
  /*# T80_ALU:162:26 */
  assign n7348 = {n7316, n7311, n7302};
  /*# T80_ALU:365:58 */
  assign n7349 = n7348[6]; // extract
  /*# T80_ALU:365:51 */
  assign n7350 = n7347 ^ n7349;
  /*# T80_ALU:162:26 */
  assign n7351 = {n7316, n7311, n7302};
  /*# T80_ALU:365:69 */
  assign n7352 = n7351[7]; // extract
  /*# T80_ALU:365:62 */
  assign n7353 = n7350 ^ n7352;
  /*# T80_ALU:364:42 */
  assign n7354 = ~n7353;
  /*# T80_ALU:366:33 */
  assign n7356 = iset == 2'b00;
  /*# T80_ALU:367:54 */
  assign n7357 = f_in[2]; // extract
  /*# T80_ALU:368:54 */
  assign n7358 = f_in[7]; // extract
  /*# T80_ALU:369:54 */
  assign n7359 = f_in[6]; // extract
  /*# T80_ALU:366:25 */
  assign n7360 = {n7358, n7359};
  /*# T80_ALU:366:25 */
  assign n7361 = n7356 ? n7357 : n7354;
  /*# T80_ALU:98:17 */
  assign n7362 = {n7324, n7330};
  /*# T80_ALU:366:25 */
  assign n7363 = n7356 ? n7360 : n7362;
  /*# T80_ALU:312:17 */
  assign n7365 = alu_op == 4'b1000;
  /*# T80_ALU:168:17 */
  assign n7366 = {n7365, n7256, n7252, n7249, n7223, n7175, n7083};
  /*# T80_ALU:98:17 */
  assign n7367 = f_in[0]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7368 = n7297;
      7'b0100000: n7368 = n7367;
      7'b0010000: n7368 = n7367;
      7'b0001000: n7368 = n7367;
      7'b0000100: n7368 = n7367;
      7'b0000010: n7368 = n7149;
      7'b0000001: n7368 = n6999;
      default: n7368 = n7367;
    endcase
  /*# T80_ALU:98:17 */
  assign n7369 = f_in[1]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7370 = 1'b0;
      7'b0100000: n7370 = n7369;
      7'b0010000: n7370 = n7369;
      7'b0001000: n7370 = 1'b0;
      7'b0000100: n7370 = 1'b0;
      7'b0000010: n7370 = n7369;
      7'b0000001: n7370 = n7000;
      default: n7370 = n7369;
    endcase
  /*# T80_ALU:98:17 */
  assign n7371 = f_in[2]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7372 = n7361;
      7'b0100000: n7372 = n7371;
      7'b0010000: n7372 = n7371;
      7'b0001000: n7372 = n7232;
      7'b0000100: n7372 = n7218;
      7'b0000010: n7372 = n7173;
      7'b0000001: n7372 = n7058;
      default: n7372 = n7371;
    endcase
  /*# T80_ALU:98:17 */
  assign n7373 = f_in[3]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7374 = n7320;
      7'b0100000: n7374 = n7373;
      7'b0010000: n7374 = n7373;
      7'b0001000: n7374 = n7246;
      7'b0000100: n7374 = n7184;
      7'b0000010: n7374 = n7145;
      7'b0000001: n7374 = n7012;
      default: n7374 = n7373;
    endcase
  /*# T80_ALU:98:17 */
  assign n7375 = f_in[4]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7376 = 1'b0;
      7'b0100000: n7376 = n7375;
      7'b0010000: n7376 = n7375;
      7'b0001000: n7376 = 1'b1;
      7'b0000100: n7376 = 1'b0;
      7'b0000010: n7376 = n7143;
      7'b0000001: n7376 = n7003;
      default: n7376 = n7375;
    endcase
  /*# T80_ALU:98:17 */
  assign n7377 = f_in[5]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7378 = n7322;
      7'b0100000: n7378 = n7377;
      7'b0010000: n7378 = n7377;
      7'b0001000: n7378 = n7247;
      7'b0000100: n7378 = n7186;
      7'b0000010: n7378 = n7146;
      7'b0000001: n7378 = n7013;
      default: n7378 = n7377;
    endcase
  /*# T80_ALU:216:25 */
  assign n7379 = n7060[0]; // extract
  /*# T80_ALU:366:25 */
  assign n7380 = n7363[0]; // extract
  /*# T80_ALU:98:17 */
  assign n7381 = f_in[6]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7382 = n7380;
      7'b0100000: n7382 = n7381;
      7'b0010000: n7382 = n7381;
      7'b0001000: n7382 = n7233;
      7'b0000100: n7382 = n7192;
      7'b0000010: n7382 = n7156;
      7'b0000001: n7382 = n7379;
      default: n7382 = n7381;
    endcase
  /*# T80_ALU:216:25 */
  assign n7383 = n7060[1]; // extract
  /*# T80_ALU:366:25 */
  assign n7384 = n7363[1]; // extract
  /*# T80_ALU:98:17 */
  assign n7385 = f_in[7]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7386 = n7384;
      7'b0100000: n7386 = n7385;
      7'b0010000: n7386 = n7385;
      7'b0001000: n7386 = n7225;
      7'b0000100: n7386 = n7194;
      7'b0000010: n7386 = n7157;
      7'b0000001: n7386 = n7383;
      default: n7386 = n7385;
    endcase
  /*# T80_ALU:172:25 */
  assign n7394 = n7004[0]; // extract
  /*# T80_ALU:257:54 */
  assign n7395 = n7150[0]; // extract
  /*# T80_ALU:269:25 */
  assign n7396 = n7180[0]; // extract
  /*# T80_ALU:288:49 */
  assign n7397 = n7224[0]; // extract
  /*# T80_ALU:308:49 */
  assign n7398 = n7250[0]; // extract
  /*# T80_ALU:311:49 */
  assign n7399 = n7254[0]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7401 = n7302;
      7'b0100000: n7401 = n7399;
      7'b0010000: n7401 = n7398;
      7'b0001000: n7401 = n7397;
      7'b0000100: n7401 = n7396;
      7'b0000010: n7401 = n7395;
      7'b0000001: n7401 = n7394;
      default: n7401 = 1'bX;
    endcase
  /*# T80_ALU:172:25 */
  assign n7402 = n7004[3:1]; // extract
  /*# T80_ALU:257:54 */
  assign n7403 = n7150[3:1]; // extract
  /*# T80_ALU:269:25 */
  assign n7404 = n7180[3:1]; // extract
  /*# T80_ALU:288:49 */
  assign n7405 = n7224[3:1]; // extract
  /*# T80_ALU:308:49 */
  assign n7406 = n7250[3:1]; // extract
  /*# T80_ALU:311:49 */
  assign n7407 = n7254[3:1]; // extract
  /*# T80_ALU:314:25 */
  assign n7408 = n7311[2:0]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7410 = n7408;
      7'b0100000: n7410 = n7407;
      7'b0010000: n7410 = n7406;
      7'b0001000: n7410 = n7405;
      7'b0000100: n7410 = n7404;
      7'b0000010: n7410 = n7403;
      7'b0000001: n7410 = n7402;
      default: n7410 = 3'bX;
    endcase
  /*# T80_ALU:172:25 */
  assign n7411 = n7004[6:4]; // extract
  /*# T80_ALU:257:54 */
  assign n7412 = n7150[6:4]; // extract
  /*# T80_ALU:268:48 */
  assign n7413 = n7176[2:0]; // extract
  /*# T80_ALU:288:49 */
  assign n7414 = n7224[6:4]; // extract
  /*# T80_ALU:308:49 */
  assign n7415 = n7250[6:4]; // extract
  /*# T80_ALU:311:49 */
  assign n7416 = n7254[6:4]; // extract
  /*# T80_ALU:314:25 */
  assign n7417 = n7311[5:3]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7419 = n7417;
      7'b0100000: n7419 = n7416;
      7'b0010000: n7419 = n7415;
      7'b0001000: n7419 = n7414;
      7'b0000100: n7419 = n7413;
      7'b0000010: n7419 = n7412;
      7'b0000001: n7419 = n7411;
      default: n7419 = 3'bX;
    endcase
  /*# T80_ALU:172:25 */
  assign n7420 = n7004[7]; // extract
  /*# T80_ALU:257:54 */
  assign n7421 = n7150[7]; // extract
  /*# T80_ALU:268:48 */
  assign n7422 = n7176[3]; // extract
  /*# T80_ALU:288:49 */
  assign n7423 = n7224[7]; // extract
  /*# T80_ALU:308:49 */
  assign n7424 = n7250[7]; // extract
  /*# T80_ALU:311:49 */
  assign n7425 = n7254[7]; // extract
  /*# T80_ALU:168:17 */
  always @*
    case (n7366)
      7'b1000000: n7427 = n7316;
      7'b0100000: n7427 = n7425;
      7'b0010000: n7427 = n7424;
      7'b0001000: n7427 = n7423;
      7'b0000100: n7427 = n7422;
      7'b0000010: n7427 = n7421;
      7'b0000001: n7427 = n7420;
      default: n7427 = 1'bX;
    endcase
  /*# T80_ALU:162:26 */
  assign n7435 = {n7427, n7419, n7410, n7401};
  /*# T80_ALU:131:16 */
  assign n7438 = {n6960, n6938, n6916};
  /*# T80_ALU:98:17 */
  assign n7439 = {n7386, n7382, n7378, n7376, n7374, n7372, n7370, n7368};
endmodule

module md17_t80_mcode_Brtl_0_0_1_2_3_4_5_6_7
  (input  [7:0] ir,
   input  [1:0] iset,
   input  [2:0] mcycle,
   input  [7:0] f,
   input  nmicycle,
   input  intcycle,
   input  [1:0] xy_state,
   output [2:0] mcycles,
   output [2:0] tstates,
   output [1:0] prefix,
   output inc_pc,
   output inc_wz,
   output [3:0] incdec_16,
   output read_to_reg,
   output read_to_acc,
   output [3:0] set_busa_to,
   output [3:0] set_busb_to,
   output [3:0] alu_op,
   output save_alu,
   output preservec,
   output arith16,
   output [2:0] set_addr_to,
   output iorq,
   output jump,
   output jumpe,
   output jumpxy,
   output call,
   output rstp,
   output ldz,
   output ldw,
   output ldsphl,
   output [2:0] special_ld,
   output exchangedh,
   output exchangerp,
   output exchangeaf,
   output exchangers,
   output i_djnz,
   output i_cpl,
   output i_ccf,
   output i_scf,
   output i_retn,
   output i_bt,
   output i_bc,
   output i_btr,
   output i_rld,
   output i_rrd,
   output i_inrc,
   output [1:0] setwz,
   output setdi,
   output setei,
   output [1:0] imode,
   output halt,
   output noread,
   output write,
   output xybit_undoc);
  wire [2:0] n1839;
  wire [2:0] n1840;
  wire [1:0] n1841;
  wire n1843;
  wire [2:0] n1846;
  wire [2:0] n1847;
  wire [3:0] n1849;
  wire n1851;
  wire n1853;
  wire n1854;
  wire n1856;
  wire n1857;
  wire n1859;
  wire n1860;
  wire n1862;
  wire n1863;
  wire n1865;
  wire n1866;
  wire n1868;
  wire n1869;
  wire n1871;
  wire n1872;
  wire n1874;
  wire n1875;
  wire n1877;
  wire n1878;
  wire n1880;
  wire n1881;
  wire n1883;
  wire n1884;
  wire n1886;
  wire n1887;
  wire n1889;
  wire n1890;
  wire n1892;
  wire n1893;
  wire n1895;
  wire n1896;
  wire n1898;
  wire n1899;
  wire n1901;
  wire n1902;
  wire n1904;
  wire n1905;
  wire n1907;
  wire n1908;
  wire n1910;
  wire n1911;
  wire n1913;
  wire n1914;
  wire n1916;
  wire n1917;
  wire n1919;
  wire n1920;
  wire n1922;
  wire n1923;
  wire n1925;
  wire n1926;
  wire n1928;
  wire n1929;
  wire n1931;
  wire n1932;
  wire n1934;
  wire n1935;
  wire n1937;
  wire n1938;
  wire n1940;
  wire n1941;
  wire n1943;
  wire n1944;
  wire n1946;
  wire n1947;
  wire n1949;
  wire n1950;
  wire n1952;
  wire n1953;
  wire n1955;
  wire n1956;
  wire n1958;
  wire n1959;
  wire n1961;
  wire n1962;
  wire n1964;
  wire n1965;
  wire n1967;
  wire n1968;
  wire n1970;
  wire n1971;
  wire n1973;
  wire n1974;
  wire n1976;
  wire n1977;
  wire n1979;
  wire n1980;
  wire n1982;
  wire n1983;
  wire n1985;
  wire n1986;
  wire n1988;
  wire n1989;
  wire n1991;
  wire n1992;
  wire n1994;
  wire n1995;
  wire [30:0] n1996;
  wire n1998;
  reg n2001;
  reg n2004;
  reg [2:0] n2006;
  wire n2008;
  wire n2010;
  wire n2011;
  wire n2013;
  wire n2014;
  wire n2016;
  wire n2017;
  wire n2019;
  wire n2020;
  wire n2022;
  wire n2023;
  wire n2025;
  wire n2026;
  wire [30:0] n2027;
  wire n2029;
  wire n2031;
  wire [1:0] n2032;
  reg n2035;
  reg [2:0] n2037;
  reg [2:0] n2040;
  wire n2042;
  wire n2044;
  wire n2045;
  wire n2047;
  wire n2048;
  wire n2050;
  wire n2051;
  wire n2053;
  wire n2054;
  wire n2056;
  wire n2057;
  wire n2059;
  wire n2060;
  wire [30:0] n2061;
  wire n2064;
  wire n2066;
  wire [1:0] n2067;
  reg [2:0] n2069;
  reg n2071;
  reg [2:0] n2074;
  reg n2077;
  wire n2079;
  wire n2081;
  wire n2082;
  wire n2084;
  wire n2085;
  wire n2087;
  wire n2088;
  wire n2090;
  wire n2091;
  wire n2093;
  wire n2094;
  wire n2096;
  wire n2097;
  wire [30:0] n2098;
  wire n2101;
  wire n2103;
  wire [1:0] n2104;
  reg n2107;
  reg [2:0] n2109;
  reg n2111;
  reg [2:0] n2114;
  reg n2117;
  wire n2119;
  wire [30:0] n2120;
  wire n2122;
  wire n2124;
  wire [1:0] n2125;
  reg n2128;
  reg [2:0] n2131;
  wire n2133;
  wire [30:0] n2134;
  wire n2136;
  wire n2138;
  wire [1:0] n2139;
  reg n2142;
  reg [2:0] n2145;
  wire n2147;
  wire [30:0] n2148;
  wire n2150;
  wire n2152;
  wire n2154;
  wire [2:0] n2155;
  reg n2159;
  reg n2162;
  reg [2:0] n2165;
  reg n2168;
  wire n2170;
  wire [30:0] n2171;
  wire n2173;
  wire n2175;
  wire [1:0] n2176;
  reg [3:0] n2179;
  reg [2:0] n2182;
  reg [1:0] n2185;
  reg n2188;
  wire n2190;
  wire [30:0] n2191;
  wire n2193;
  wire n2195;
  wire [1:0] n2196;
  reg [3:0] n2199;
  reg [2:0] n2202;
  reg [1:0] n2205;
  reg n2208;
  wire n2210;
  wire [30:0] n2211;
  wire n2213;
  wire n2215;
  wire n2217;
  wire [2:0] n2218;
  reg n2222;
  reg [3:0] n2225;
  reg [2:0] n2228;
  reg n2231;
  reg [1:0] n2234;
  reg n2237;
  wire n2239;
  wire [30:0] n2240;
  wire n2242;
  wire [2:0] n2244;
  wire [2:0] n2246;
  wire n2249;
  wire n2251;
  wire n2253;
  wire [2:0] n2255;
  wire [2:0] n2257;
  wire n2260;
  wire n2262;
  wire [1:0] n2263;
  reg n2267;
  reg n2271;
  reg [2:0] n2273;
  reg n2275;
  wire n2277;
  wire n2279;
  wire n2280;
  wire n2282;
  wire n2283;
  wire n2285;
  wire n2286;
  wire [30:0] n2287;
  wire n2289;
  wire n2291;
  wire n2294;
  wire n2297;
  wire [3:0] n2298;
  reg n2302;
  reg n2305;
  reg n2309;
  reg [2:0] n2311;
  reg [2:0] n2315;
  reg n2318;
  reg n2321;
  wire n2323;
  wire [30:0] n2324;
  wire n2326;
  wire n2328;
  wire n2330;
  wire n2332;
  wire [3:0] n2333;
  reg n2337;
  reg n2340;
  reg [3:0] n2344;
  reg [2:0] n2348;
  reg n2351;
  reg n2354;
  reg n2358;
  wire n2360;
  wire n2362;
  wire [30:0] n2363;
  wire n2365;
  wire [3:0] n2368;
  wire [3:0] n2370;
  wire n2372;
  wire n2374;
  wire [3:0] n2377;
  wire [3:0] n2379;
  wire n2381;
  wire n2383;
  wire [2:0] n2384;
  reg [2:0] n2386;
  reg [3:0] n2390;
  reg [3:0] n2392;
  reg [2:0] n2396;
  reg n2400;
  wire n2402;
  wire n2404;
  wire n2405;
  wire n2407;
  wire n2408;
  wire n2410;
  wire n2411;
  wire [30:0] n2412;
  wire n2414;
  wire n2416;
  wire [2:0] n2418;
  wire [2:0] n2420;
  wire n2423;
  wire n2425;
  wire n2427;
  wire [2:0] n2429;
  wire [2:0] n2431;
  wire n2434;
  wire n2436;
  wire [2:0] n2437;
  reg [3:0] n2441;
  reg n2445;
  reg [2:0] n2447;
  reg n2449;
  reg [2:0] n2453;
  wire n2455;
  wire n2457;
  wire n2458;
  wire n2460;
  wire n2461;
  wire n2463;
  wire n2464;
  wire n2466;
  wire n2468;
  wire n2470;
  wire [30:0] n2471;
  wire n2473;
  wire n2475;
  wire n2477;
  wire n2479;
  wire n2481;
  wire [4:0] n2482;
  reg [2:0] n2485;
  reg [3:0] n2489;
  reg n2493;
  reg [3:0] n2497;
  reg [3:0] n2501;
  reg [2:0] n2507;
  reg n2510;
  reg n2513;
  reg n2517;
  wire n2519;
  wire n2522;
  wire n2524;
  wire n2525;
  wire n2527;
  wire n2528;
  wire n2530;
  wire n2531;
  wire n2533;
  wire n2534;
  wire n2536;
  wire n2537;
  wire n2539;
  wire n2540;
  wire n2542;
  wire n2543;
  wire n2545;
  wire n2546;
  wire n2548;
  wire n2549;
  wire n2551;
  wire n2552;
  wire n2554;
  wire n2555;
  wire n2557;
  wire n2558;
  wire n2560;
  wire n2561;
  wire n2563;
  wire n2564;
  wire n2566;
  wire n2567;
  wire n2569;
  wire n2570;
  wire n2572;
  wire n2573;
  wire n2575;
  wire n2576;
  wire n2578;
  wire n2579;
  wire n2581;
  wire n2582;
  wire n2584;
  wire n2585;
  wire n2587;
  wire n2588;
  wire n2590;
  wire n2591;
  wire n2593;
  wire n2594;
  wire n2596;
  wire n2597;
  wire n2599;
  wire n2600;
  wire n2602;
  wire n2603;
  wire n2605;
  wire n2606;
  wire n2608;
  wire n2609;
  wire n2611;
  wire n2612;
  wire n2614;
  wire n2615;
  wire n2617;
  wire n2618;
  wire n2620;
  wire n2621;
  wire n2623;
  wire n2624;
  wire n2626;
  wire n2627;
  wire n2629;
  wire n2630;
  wire n2632;
  wire n2633;
  wire n2635;
  wire n2636;
  wire n2638;
  wire n2639;
  wire n2641;
  wire n2642;
  wire n2644;
  wire n2645;
  wire n2647;
  wire n2648;
  wire n2650;
  wire n2651;
  wire n2653;
  wire n2654;
  wire n2656;
  wire n2657;
  wire n2659;
  wire n2660;
  wire n2662;
  wire n2663;
  wire n2665;
  wire n2666;
  wire n2668;
  wire n2669;
  wire n2671;
  wire n2672;
  wire n2674;
  wire n2675;
  wire n2677;
  wire n2678;
  wire n2680;
  wire n2681;
  wire n2683;
  wire n2684;
  wire n2686;
  wire n2687;
  wire [30:0] n2688;
  wire n2690;
  wire n2693;
  wire [1:0] n2694;
  reg n2697;
  reg [2:0] n2699;
  reg [2:0] n2701;
  reg n2704;
  reg [2:0] n2707;
  wire n2709;
  wire n2711;
  wire n2712;
  wire n2714;
  wire n2715;
  wire n2717;
  wire n2718;
  wire n2720;
  wire n2721;
  wire n2723;
  wire n2724;
  wire n2726;
  wire n2727;
  wire n2729;
  wire n2730;
  wire n2732;
  wire n2736;
  wire n2739;
  wire [2:0] n2741;
  wire [2:0] n2743;
  wire n2746;
  wire n2748;
  wire n2750;
  wire n2751;
  wire n2753;
  wire n2754;
  wire n2756;
  wire n2757;
  wire n2759;
  wire n2760;
  wire n2762;
  wire n2763;
  wire n2765;
  wire n2766;
  wire n2768;
  wire n2769;
  wire n2771;
  wire n2773;
  wire n2774;
  wire n2776;
  wire n2777;
  wire n2779;
  wire n2780;
  wire n2782;
  wire n2783;
  wire n2785;
  wire n2786;
  wire n2788;
  wire n2789;
  wire [30:0] n2790;
  wire n2792;
  wire n2794;
  wire n2796;
  wire [2:0] n2797;
  reg [2:0] n2799;
  reg n2802;
  reg [2:0] n2804;
  reg [3:0] n2807;
  reg [3:0] n2809;
  reg n2812;
  reg n2815;
  reg [2:0] n2819;
  reg n2822;
  wire n2824;
  wire n2826;
  wire n2828;
  wire n2829;
  wire n2831;
  wire n2832;
  wire n2834;
  wire n2835;
  wire n2837;
  wire n2838;
  wire n2840;
  wire n2841;
  wire n2843;
  wire n2844;
  wire [30:0] n2845;
  wire n2847;
  wire n2849;
  wire n2851;
  wire [2:0] n2852;
  reg [2:0] n2854;
  reg n2857;
  reg [2:0] n2859;
  reg [3:0] n2862;
  reg [3:0] n2864;
  reg n2867;
  reg n2870;
  reg [2:0] n2874;
  reg n2877;
  wire n2879;
  wire n2882;
  wire n2884;
  wire n2886;
  wire n2888;
  wire [30:0] n2889;
  wire n2891;
  wire n2893;
  wire n2895;
  wire [2:0] n2896;
  reg [2:0] n2898;
  reg [3:0] n2902;
  reg [3:0] n2906;
  reg [2:0] n2910;
  reg n2914;
  wire [30:0] n2915;
  wire n2917;
  wire n2919;
  wire n2921;
  wire n2923;
  wire n2925;
  wire [4:0] n2926;
  reg [2:0] n2928;
  reg n2931;
  reg [3:0] n2935;
  reg [3:0] n2939;
  reg [2:0] n2943;
  reg n2946;
  reg n2950;
  reg n2954;
  wire [2:0] n2957;
  wire [2:0] n2958;
  wire n2960;
  wire [3:0] n2962;
  wire [3:0] n2964;
  wire [2:0] n2966;
  wire n2968;
  wire n2970;
  wire n2972;
  wire [2:0] n2974;
  wire [2:0] n2975;
  wire n2977;
  wire [3:0] n2978;
  wire [3:0] n2979;
  wire [2:0] n2980;
  wire n2982;
  wire n2984;
  wire n2985;
  wire n2987;
  wire n2989;
  wire n2991;
  wire n2993;
  wire [30:0] n2994;
  wire [1:0] n2996;
  wire [30:0] n2997;
  wire [1:0] n2998;
  wire n3001;
  wire n3003;
  wire n3004;
  wire n3006;
  wire n3007;
  reg n3009;
  reg [1:0] n3011;
  reg n3014;
  wire n3016;
  wire [1:0] n3018;
  wire [30:0] n3019;
  wire [1:0] n3020;
  wire n3022;
  wire n3024;
  wire n3025;
  wire n3027;
  wire n3028;
  reg n3031;
  reg [1:0] n3033;
  reg n3036;
  wire n3038;
  wire [1:0] n3039;
  reg [2:0] n3041;
  reg n3045;
  reg [2:0] n3047;
  reg n3049;
  reg [1:0] n3051;
  reg n3053;
  reg [3:0] n3056;
  reg n3060;
  reg n3064;
  reg [1:0] n3067;
  reg n3071;
  wire n3073;
  wire n3075;
  wire n3076;
  wire n3078;
  wire n3079;
  wire n3081;
  wire n3082;
  wire n3085;
  wire n3087;
  wire n3088;
  wire n3090;
  wire n3091;
  wire n3093;
  wire n3094;
  wire n3097;
  wire n3099;
  wire n3100;
  wire n3102;
  wire n3103;
  wire n3105;
  wire n3106;
  wire n3109;
  wire n3111;
  wire n3112;
  wire n3114;
  wire n3115;
  wire n3117;
  wire n3118;
  wire [30:0] n3119;
  wire n3121;
  wire n3123;
  wire [1:0] n3124;
  reg n3128;
  reg n3131;
  reg n3134;
  reg n3137;
  wire n3139;
  wire [30:0] n3141;
  wire n3143;
  wire [2:0] n3145;
  wire n3150;
  wire n3151;
  wire n3153;
  wire n3154;
  wire n3156;
  wire n3157;
  wire n3158;
  wire n3160;
  wire n3161;
  wire n3163;
  wire n3164;
  wire n3165;
  wire n3167;
  wire n3168;
  wire n3170;
  wire n3171;
  wire n3172;
  wire n3174;
  wire n3175;
  wire n3177;
  wire [7:0] n3178;
  reg n3180;
  wire n3183;
  wire n3185;
  wire [1:0] n3186;
  reg n3190;
  reg n3192;
  reg n3195;
  reg n3198;
  wire n3200;
  wire n3202;
  wire n3203;
  wire n3205;
  wire n3206;
  wire n3208;
  wire n3209;
  wire n3211;
  wire n3212;
  wire n3214;
  wire n3215;
  wire n3217;
  wire n3218;
  wire n3220;
  wire n3221;
  wire [30:0] n3222;
  wire n3224;
  wire n3226;
  wire [1:0] n3227;
  reg [2:0] n3229;
  reg n3232;
  reg n3235;
  reg n3238;
  wire n3240;
  wire [30:0] n3241;
  wire n3242;
  wire n3243;
  wire [2:0] n3246;
  wire n3248;
  wire n3250;
  wire [1:0] n3251;
  reg [2:0] n3253;
  reg [2:0] n3256;
  reg n3259;
  reg n3262;
  reg n3265;
  wire n3267;
  wire [30:0] n3268;
  wire n3269;
  wire [2:0] n3272;
  wire n3274;
  wire n3276;
  wire [1:0] n3277;
  reg [2:0] n3279;
  reg [2:0] n3282;
  reg n3285;
  reg n3288;
  reg n3291;
  wire n3293;
  wire [30:0] n3294;
  wire n3295;
  wire n3296;
  wire [2:0] n3299;
  wire n3301;
  wire n3303;
  wire [1:0] n3304;
  reg [2:0] n3306;
  reg [2:0] n3309;
  reg n3312;
  reg n3315;
  reg n3318;
  wire n3320;
  wire [30:0] n3321;
  wire n3322;
  wire [2:0] n3325;
  wire n3327;
  wire n3329;
  wire [1:0] n3330;
  reg [2:0] n3332;
  reg [2:0] n3335;
  reg n3338;
  reg n3341;
  reg n3344;
  wire n3346;
  wire n3348;
  wire [30:0] n3349;
  wire n3352;
  wire n3354;
  wire n3356;
  wire [2:0] n3357;
  reg [2:0] n3360;
  reg n3363;
  reg n3366;
  reg [2:0] n3368;
  reg [3:0] n3371;
  reg [3:0] n3373;
  reg n3376;
  reg n3379;
  reg n3383;
  reg n3386;
  wire n3388;
  wire [30:0] n3389;
  wire n3391;
  wire n3393;
  wire n3395;
  wire n3397;
  wire [3:0] n3398;
  reg [2:0] n3400;
  reg n3404;
  reg [3:0] n3408;
  reg [3:0] n3412;
  reg [2:0] n3416;
  reg n3419;
  reg n3422;
  reg n3425;
  reg n3429;
  wire n3431;
  wire [30:0] n3434;
  wire n3436;
  wire [2:0] n3438;
  wire n3443;
  wire n3444;
  wire n3446;
  wire n3447;
  wire n3449;
  wire n3450;
  wire n3451;
  wire n3453;
  wire n3454;
  wire n3456;
  wire n3457;
  wire n3458;
  wire n3460;
  wire n3461;
  wire n3463;
  wire n3464;
  wire n3465;
  wire n3467;
  wire n3468;
  wire n3470;
  wire [7:0] n3471;
  reg n3473;
  wire [2:0] n3476;
  wire [2:0] n3478;
  wire [3:0] n3481;
  wire [3:0] n3484;
  wire [2:0] n3487;
  wire n3489;
  wire n3491;
  wire n3493;
  wire [3:0] n3494;
  reg [2:0] n3496;
  reg [2:0] n3498;
  reg n3502;
  reg [3:0] n3505;
  reg [3:0] n3508;
  reg [2:0] n3511;
  reg n3514;
  reg n3517;
  reg n3520;
  reg n3524;
  wire n3526;
  wire n3528;
  wire n3529;
  wire n3531;
  wire n3532;
  wire n3534;
  wire n3535;
  wire n3537;
  wire n3538;
  wire n3540;
  wire n3541;
  wire n3543;
  wire n3544;
  wire n3546;
  wire n3547;
  wire [30:0] n3548;
  wire n3550;
  wire n3552;
  wire n3554;
  wire [2:0] n3555;
  reg [3:0] n3559;
  reg [2:0] n3563;
  reg n3566;
  reg n3569;
  wire n3571;
  wire [30:0] n3573;
  wire [2:0] n3575;
  wire n3580;
  wire n3581;
  wire n3583;
  wire n3584;
  wire n3586;
  wire n3587;
  wire n3588;
  wire n3590;
  wire n3591;
  wire n3593;
  wire n3594;
  wire n3595;
  wire n3597;
  wire n3598;
  wire n3600;
  wire n3601;
  wire n3602;
  wire n3604;
  wire n3605;
  wire n3607;
  wire [7:0] n3608;
  reg n3610;
  wire [2:0] n3613;
  wire [2:0] n3616;
  wire n3618;
  wire n3620;
  wire n3622;
  wire [2:0] n3623;
  reg [2:0] n3625;
  reg [2:0] n3628;
  reg [3:0] n3632;
  reg [2:0] n3635;
  reg n3638;
  reg n3641;
  wire n3643;
  wire n3645;
  wire n3646;
  wire n3648;
  wire n3649;
  wire n3651;
  wire n3652;
  wire n3654;
  wire n3655;
  wire n3657;
  wire n3658;
  wire n3660;
  wire n3661;
  wire n3663;
  wire n3664;
  wire [30:0] n3665;
  wire n3667;
  wire n3669;
  wire n3671;
  wire [2:0] n3672;
  reg [2:0] n3674;
  reg [3:0] n3678;
  reg [3:0] n3682;
  reg [2:0] n3686;
  reg n3689;
  reg n3693;
  wire n3695;
  wire n3697;
  wire n3698;
  wire n3700;
  wire n3701;
  wire n3703;
  wire n3704;
  wire n3706;
  wire n3707;
  wire n3709;
  wire n3710;
  wire n3712;
  wire n3713;
  wire n3715;
  wire n3716;
  wire [30:0] n3717;
  wire n3719;
  wire n3721;
  wire [1:0] n3722;
  reg n3725;
  reg n3728;
  reg [2:0] n3731;
  reg n3734;
  wire n3736;
  wire [30:0] n3737;
  wire n3739;
  wire n3741;
  wire [1:0] n3742;
  reg n3745;
  reg [3:0] n3748;
  reg [2:0] n3751;
  reg n3754;
  reg n3757;
  wire n3759;
  wire n3761;
  wire n3763;
  wire n3765;
  wire n3767;
  wire n3768;
  wire [58:0] n3769;
  reg [2:0] n3802;
  reg [2:0] n3807;
  reg [1:0] n3813;
  reg n3816;
  reg n3819;
  wire [1:0] n3820;
  wire [1:0] n3821;
  wire [1:0] n3822;
  wire [1:0] n3823;
  wire [1:0] n3824;
  wire [1:0] n3825;
  wire [1:0] n3826;
  wire [1:0] n3827;
  wire [1:0] n3828;
  reg [1:0] n3831;
  wire [1:0] n3832;
  wire [1:0] n3833;
  wire [1:0] n3834;
  wire [1:0] n3835;
  wire [1:0] n3836;
  wire [1:0] n3837;
  wire [1:0] n3838;
  wire [1:0] n3839;
  wire [1:0] n3840;
  reg [1:0] n3843;
  reg n3852;
  reg n3855;
  wire [2:0] n3856;
  reg [2:0] n3859;
  wire n3860;
  reg n3863;
  wire n3864;
  wire n3865;
  wire n3866;
  wire n3867;
  wire n3868;
  wire n3869;
  wire n3870;
  wire n3871;
  wire n3872;
  wire n3873;
  wire n3874;
  wire n3875;
  wire n3877;
  wire n3879;
  wire n3880;
  wire n3881;
  wire n3882;
  wire n3883;
  wire n3884;
  wire n3885;
  reg n3888;
  wire [1:0] n3889;
  wire [1:0] n3890;
  wire [1:0] n3891;
  wire [1:0] n3892;
  wire [1:0] n3893;
  wire [1:0] n3894;
  wire [1:0] n3895;
  wire [1:0] n3896;
  wire [1:0] n3897;
  wire [1:0] n3898;
  wire [1:0] n3899;
  wire [1:0] n3900;
  wire [1:0] n3902;
  wire [1:0] n3904;
  wire [1:0] n3905;
  wire [1:0] n3906;
  wire [1:0] n3907;
  wire [1:0] n3908;
  wire [1:0] n3909;
  wire [1:0] n3910;
  reg [1:0] n3913;
  wire n3914;
  wire n3915;
  wire n3916;
  wire n3917;
  wire n3918;
  wire n3919;
  wire n3921;
  wire n3923;
  wire n3924;
  wire n3925;
  wire n3926;
  wire n3927;
  wire n3928;
  wire n3929;
  reg n3932;
  reg [3:0] n3938;
  reg n3946;
  reg n3951;
  reg n3954;
  reg [2:0] n3957;
  reg n3960;
  reg n3963;
  reg n3966;
  reg n3970;
  reg n3973;
  reg n3976;
  reg n3979;
  reg n3982;
  reg n3986;
  reg n3990;
  reg n3994;
  reg n3998;
  reg n4002;
  reg n4005;
  reg n4009;
  reg n4013;
  reg n4017;
  reg [1:0] n4020;
  reg n4024;
  reg n4028;
  reg n4032;
  reg n4035;
  reg n4038;
  wire n4040;
  wire [2:0] n4041;
  wire [2:0] n4042;
  wire n4044;
  wire n4046;
  wire n4049;
  wire [3:0] n4051;
  wire n4054;
  wire [30:0] n4055;
  wire n4057;
  wire n4059;
  wire n4060;
  wire n4062;
  wire n4064;
  wire [2:0] n4065;
  reg [2:0] n4067;
  reg n4070;
  reg [3:0] n4072;
  reg n4075;
  reg [2:0] n4079;
  reg n4082;
  wire [2:0] n4085;
  wire [2:0] n4086;
  wire n4087;
  wire [3:0] n4088;
  wire n4089;
  wire [2:0] n4091;
  wire n4093;
  wire n4096;
  wire n4098;
  wire n4100;
  wire n4101;
  wire n4103;
  wire n4104;
  wire n4106;
  wire n4107;
  wire n4109;
  wire n4110;
  wire n4112;
  wire n4113;
  wire n4115;
  wire n4116;
  wire n4118;
  wire n4119;
  wire n4121;
  wire n4122;
  wire n4124;
  wire n4125;
  wire n4127;
  wire n4128;
  wire n4130;
  wire n4131;
  wire n4133;
  wire n4134;
  wire n4136;
  wire n4137;
  wire n4139;
  wire n4140;
  wire n4142;
  wire n4143;
  wire n4145;
  wire n4146;
  wire n4148;
  wire n4149;
  wire n4151;
  wire n4152;
  wire n4154;
  wire n4155;
  wire n4157;
  wire n4158;
  wire n4160;
  wire n4161;
  wire n4163;
  wire n4164;
  wire n4166;
  wire n4167;
  wire n4169;
  wire n4170;
  wire n4172;
  wire n4173;
  wire n4175;
  wire n4176;
  wire n4178;
  wire n4179;
  wire n4181;
  wire n4182;
  wire n4184;
  wire n4185;
  wire n4187;
  wire n4188;
  wire n4190;
  wire n4191;
  wire n4193;
  wire n4194;
  wire n4196;
  wire n4197;
  wire n4199;
  wire n4200;
  wire n4202;
  wire n4203;
  wire n4205;
  wire n4206;
  wire n4208;
  wire n4209;
  wire n4211;
  wire n4212;
  wire n4214;
  wire n4215;
  wire n4217;
  wire n4218;
  wire n4220;
  wire n4221;
  wire n4223;
  wire n4224;
  wire n4226;
  wire n4227;
  wire n4229;
  wire n4230;
  wire n4232;
  wire n4233;
  wire n4235;
  wire n4236;
  wire n4238;
  wire n4239;
  wire n4241;
  wire n4242;
  wire n4244;
  wire n4245;
  wire n4247;
  wire n4248;
  wire n4250;
  wire n4251;
  wire n4253;
  wire n4254;
  wire n4256;
  wire n4257;
  wire n4259;
  wire n4260;
  wire n4262;
  wire n4263;
  wire [30:0] n4264;
  wire n4266;
  wire n4268;
  wire n4269;
  wire n4271;
  wire n4273;
  wire [2:0] n4274;
  reg [2:0] n4276;
  reg n4279;
  reg [3:0] n4281;
  reg n4284;
  reg [2:0] n4288;
  reg n4291;
  wire n4293;
  wire n4295;
  wire n4296;
  wire n4298;
  wire n4299;
  wire n4301;
  wire n4302;
  wire n4304;
  wire n4305;
  wire n4307;
  wire n4308;
  wire n4310;
  wire n4311;
  wire n4313;
  wire n4314;
  wire n4316;
  wire n4318;
  wire [2:0] n4319;
  wire [2:0] n4320;
  wire [3:0] n4322;
  wire [30:0] n4323;
  wire n4325;
  wire n4327;
  wire n4328;
  wire n4330;
  wire [1:0] n4331;
  reg [2:0] n4333;
  reg [3:0] n4335;
  reg [2:0] n4338;
  wire [2:0] n4341;
  wire [2:0] n4342;
  wire n4343;
  wire [3:0] n4344;
  wire [2:0] n4346;
  wire n4349;
  wire n4351;
  wire n4353;
  wire n4354;
  wire n4356;
  wire n4357;
  wire n4359;
  wire n4360;
  wire n4362;
  wire n4363;
  wire n4365;
  wire n4366;
  wire n4368;
  wire n4369;
  wire n4371;
  wire n4372;
  wire n4374;
  wire n4375;
  wire n4377;
  wire n4378;
  wire n4380;
  wire n4381;
  wire n4383;
  wire n4384;
  wire n4386;
  wire n4387;
  wire n4389;
  wire n4390;
  wire n4392;
  wire n4393;
  wire n4395;
  wire n4396;
  wire n4398;
  wire n4399;
  wire n4401;
  wire n4402;
  wire n4404;
  wire n4405;
  wire n4407;
  wire n4408;
  wire n4410;
  wire n4411;
  wire n4413;
  wire n4414;
  wire n4416;
  wire n4417;
  wire n4419;
  wire n4420;
  wire n4422;
  wire n4423;
  wire n4425;
  wire n4426;
  wire n4428;
  wire n4429;
  wire n4431;
  wire n4432;
  wire n4434;
  wire n4435;
  wire n4437;
  wire n4438;
  wire n4440;
  wire n4441;
  wire n4443;
  wire n4444;
  wire n4446;
  wire n4447;
  wire n4449;
  wire n4450;
  wire n4452;
  wire n4453;
  wire n4455;
  wire n4456;
  wire n4458;
  wire n4459;
  wire n4461;
  wire n4462;
  wire n4464;
  wire n4465;
  wire n4467;
  wire n4468;
  wire n4470;
  wire n4471;
  wire n4473;
  wire n4474;
  wire n4476;
  wire n4477;
  wire n4479;
  wire n4480;
  wire n4482;
  wire n4483;
  wire n4485;
  wire n4486;
  wire n4488;
  wire n4489;
  wire n4491;
  wire n4492;
  wire n4494;
  wire n4495;
  wire n4497;
  wire n4498;
  wire n4500;
  wire n4501;
  wire n4503;
  wire n4504;
  wire n4506;
  wire n4507;
  wire n4509;
  wire n4510;
  wire n4512;
  wire n4513;
  wire n4515;
  wire n4516;
  wire [30:0] n4517;
  wire n4519;
  wire n4521;
  wire n4522;
  wire n4524;
  wire [1:0] n4525;
  reg [2:0] n4527;
  reg [3:0] n4529;
  reg [2:0] n4532;
  wire n4534;
  wire n4536;
  wire n4537;
  wire n4539;
  wire n4540;
  wire n4542;
  wire n4543;
  wire n4545;
  wire n4546;
  wire n4548;
  wire n4549;
  wire n4551;
  wire n4552;
  wire n4554;
  wire n4555;
  wire n4557;
  wire n4559;
  wire n4562;
  wire [3:0] n4564;
  wire n4567;
  wire [30:0] n4568;
  wire n4570;
  wire n4572;
  wire n4573;
  wire n4575;
  wire n4577;
  wire [2:0] n4578;
  reg [2:0] n4580;
  reg n4583;
  reg [3:0] n4585;
  reg n4588;
  reg [2:0] n4592;
  reg n4595;
  wire [2:0] n4598;
  wire [2:0] n4599;
  wire n4600;
  wire [3:0] n4601;
  wire n4602;
  wire [2:0] n4604;
  wire n4606;
  wire n4609;
  wire n4611;
  wire n4613;
  wire n4614;
  wire n4616;
  wire n4617;
  wire n4619;
  wire n4620;
  wire n4622;
  wire n4623;
  wire n4625;
  wire n4626;
  wire n4628;
  wire n4629;
  wire n4631;
  wire n4632;
  wire n4634;
  wire n4635;
  wire n4637;
  wire n4638;
  wire n4640;
  wire n4641;
  wire n4643;
  wire n4644;
  wire n4646;
  wire n4647;
  wire n4649;
  wire n4650;
  wire n4652;
  wire n4653;
  wire n4655;
  wire n4656;
  wire n4658;
  wire n4659;
  wire n4661;
  wire n4662;
  wire n4664;
  wire n4665;
  wire n4667;
  wire n4668;
  wire n4670;
  wire n4671;
  wire n4673;
  wire n4674;
  wire n4676;
  wire n4677;
  wire n4679;
  wire n4680;
  wire n4682;
  wire n4683;
  wire n4685;
  wire n4686;
  wire n4688;
  wire n4689;
  wire n4691;
  wire n4692;
  wire n4694;
  wire n4695;
  wire n4697;
  wire n4698;
  wire n4700;
  wire n4701;
  wire n4703;
  wire n4704;
  wire n4706;
  wire n4707;
  wire n4709;
  wire n4710;
  wire n4712;
  wire n4713;
  wire n4715;
  wire n4716;
  wire n4718;
  wire n4719;
  wire n4721;
  wire n4722;
  wire n4724;
  wire n4725;
  wire n4727;
  wire n4728;
  wire n4730;
  wire n4731;
  wire n4733;
  wire n4734;
  wire n4736;
  wire n4737;
  wire n4739;
  wire n4740;
  wire n4742;
  wire n4743;
  wire n4745;
  wire n4746;
  wire n4748;
  wire n4749;
  wire n4751;
  wire n4752;
  wire n4754;
  wire n4755;
  wire n4757;
  wire n4758;
  wire n4760;
  wire n4761;
  wire n4763;
  wire n4764;
  wire n4766;
  wire n4767;
  wire n4769;
  wire n4770;
  wire n4772;
  wire n4773;
  wire n4775;
  wire n4776;
  wire [30:0] n4777;
  wire n4779;
  wire n4781;
  wire n4782;
  wire n4784;
  wire n4786;
  wire [2:0] n4787;
  reg [2:0] n4789;
  reg n4792;
  reg [3:0] n4794;
  reg n4797;
  reg [2:0] n4801;
  reg n4804;
  wire n4806;
  wire n4808;
  wire n4809;
  wire n4811;
  wire n4812;
  wire n4814;
  wire n4815;
  wire n4817;
  wire n4818;
  wire n4820;
  wire n4821;
  wire n4823;
  wire n4824;
  wire n4826;
  wire n4827;
  wire n4829;
  wire n4831;
  wire n4834;
  wire [3:0] n4836;
  wire n4839;
  wire [30:0] n4840;
  wire n4842;
  wire n4844;
  wire n4845;
  wire n4847;
  wire n4849;
  wire [2:0] n4850;
  reg [2:0] n4852;
  reg n4855;
  reg [3:0] n4857;
  reg n4860;
  reg [2:0] n4864;
  reg n4867;
  wire [2:0] n4870;
  wire [2:0] n4871;
  wire n4872;
  wire [3:0] n4873;
  wire n4874;
  wire [2:0] n4876;
  wire n4878;
  wire n4881;
  wire n4883;
  wire n4885;
  wire n4886;
  wire n4888;
  wire n4889;
  wire n4891;
  wire n4892;
  wire n4894;
  wire n4895;
  wire n4897;
  wire n4898;
  wire n4900;
  wire n4901;
  wire n4903;
  wire n4904;
  wire n4906;
  wire n4907;
  wire n4909;
  wire n4910;
  wire n4912;
  wire n4913;
  wire n4915;
  wire n4916;
  wire n4918;
  wire n4919;
  wire n4921;
  wire n4922;
  wire n4924;
  wire n4925;
  wire n4927;
  wire n4928;
  wire n4930;
  wire n4931;
  wire n4933;
  wire n4934;
  wire n4936;
  wire n4937;
  wire n4939;
  wire n4940;
  wire n4942;
  wire n4943;
  wire n4945;
  wire n4946;
  wire n4948;
  wire n4949;
  wire n4951;
  wire n4952;
  wire n4954;
  wire n4955;
  wire n4957;
  wire n4958;
  wire n4960;
  wire n4961;
  wire n4963;
  wire n4964;
  wire n4966;
  wire n4967;
  wire n4969;
  wire n4970;
  wire n4972;
  wire n4973;
  wire n4975;
  wire n4976;
  wire n4978;
  wire n4979;
  wire n4981;
  wire n4982;
  wire n4984;
  wire n4985;
  wire n4987;
  wire n4988;
  wire n4990;
  wire n4991;
  wire n4993;
  wire n4994;
  wire n4996;
  wire n4997;
  wire n4999;
  wire n5000;
  wire n5002;
  wire n5003;
  wire n5005;
  wire n5006;
  wire n5008;
  wire n5009;
  wire n5011;
  wire n5012;
  wire n5014;
  wire n5015;
  wire n5017;
  wire n5018;
  wire n5020;
  wire n5021;
  wire n5023;
  wire n5024;
  wire n5026;
  wire n5027;
  wire n5029;
  wire n5030;
  wire n5032;
  wire n5033;
  wire n5035;
  wire n5036;
  wire n5038;
  wire n5039;
  wire n5041;
  wire n5042;
  wire n5044;
  wire n5045;
  wire n5047;
  wire n5048;
  wire [30:0] n5049;
  wire n5051;
  wire n5053;
  wire n5054;
  wire n5056;
  wire n5058;
  wire [2:0] n5059;
  reg [2:0] n5061;
  reg n5064;
  reg [3:0] n5066;
  reg n5069;
  reg [2:0] n5073;
  reg n5076;
  wire n5078;
  wire n5080;
  wire n5081;
  wire n5083;
  wire n5084;
  wire n5086;
  wire n5087;
  wire n5089;
  wire n5090;
  wire n5092;
  wire n5093;
  wire n5095;
  wire n5096;
  wire n5098;
  wire n5099;
  wire [7:0] n5100;
  reg [2:0] n5106;
  reg [2:0] n5108;
  reg n5111;
  reg [2:0] n5113;
  reg [3:0] n5115;
  reg n5118;
  reg [2:0] n5120;
  reg n5123;
  reg n5126;
  wire n5128;
  wire n5130;
  wire n5132;
  wire n5133;
  wire n5135;
  wire n5136;
  wire n5138;
  wire n5139;
  wire n5141;
  wire n5142;
  wire n5144;
  wire n5145;
  wire n5147;
  wire n5148;
  wire n5150;
  wire n5151;
  wire n5153;
  wire n5154;
  wire n5156;
  wire n5157;
  wire n5159;
  wire n5160;
  wire n5162;
  wire n5163;
  wire n5165;
  wire n5166;
  wire n5168;
  wire n5169;
  wire n5171;
  wire n5172;
  wire n5174;
  wire n5175;
  wire n5177;
  wire n5178;
  wire n5180;
  wire n5181;
  wire n5183;
  wire n5184;
  wire n5186;
  wire n5187;
  wire n5189;
  wire n5190;
  wire n5192;
  wire n5193;
  wire n5195;
  wire n5196;
  wire n5198;
  wire n5199;
  wire n5201;
  wire n5202;
  wire n5204;
  wire n5205;
  wire n5207;
  wire n5208;
  wire n5210;
  wire n5211;
  wire n5213;
  wire n5214;
  wire n5216;
  wire n5217;
  wire n5219;
  wire n5220;
  wire n5222;
  wire n5223;
  wire n5225;
  wire n5226;
  wire n5228;
  wire n5229;
  wire n5231;
  wire n5232;
  wire n5234;
  wire n5235;
  wire n5237;
  wire n5238;
  wire n5240;
  wire n5241;
  wire n5243;
  wire n5244;
  wire n5246;
  wire n5247;
  wire n5249;
  wire n5250;
  wire n5252;
  wire n5253;
  wire n5255;
  wire n5256;
  wire n5258;
  wire n5259;
  wire n5261;
  wire n5262;
  wire n5264;
  wire n5265;
  wire n5267;
  wire n5268;
  wire n5270;
  wire n5271;
  wire n5273;
  wire n5274;
  wire n5276;
  wire n5277;
  wire n5279;
  wire n5280;
  wire n5282;
  wire n5283;
  wire n5285;
  wire n5286;
  wire n5288;
  wire n5289;
  wire n5291;
  wire n5292;
  wire n5294;
  wire n5295;
  wire n5297;
  wire n5298;
  wire n5300;
  wire n5301;
  wire n5303;
  wire n5304;
  wire n5306;
  wire n5307;
  wire n5309;
  wire n5310;
  wire n5312;
  wire n5313;
  wire n5315;
  wire n5316;
  wire n5318;
  wire n5319;
  wire n5321;
  wire n5322;
  wire n5324;
  wire n5325;
  wire n5327;
  wire n5328;
  wire n5330;
  wire n5331;
  wire n5333;
  wire n5334;
  wire n5336;
  wire n5337;
  wire n5339;
  wire n5340;
  wire n5342;
  wire n5343;
  wire n5345;
  wire n5346;
  wire n5348;
  wire n5349;
  wire n5351;
  wire n5352;
  wire n5354;
  wire n5355;
  wire n5357;
  wire n5358;
  wire n5360;
  wire n5361;
  wire n5363;
  wire n5364;
  wire n5366;
  wire n5367;
  wire n5369;
  wire n5370;
  wire n5372;
  wire n5373;
  wire n5375;
  wire n5376;
  wire n5378;
  wire n5379;
  wire n5381;
  wire n5382;
  wire n5384;
  wire n5385;
  wire n5387;
  wire n5388;
  wire n5390;
  wire n5391;
  wire n5393;
  wire n5394;
  wire n5396;
  wire n5397;
  wire n5399;
  wire n5400;
  wire n5402;
  wire n5403;
  wire n5405;
  wire n5406;
  wire n5408;
  wire n5409;
  wire n5411;
  wire n5412;
  wire n5414;
  wire n5415;
  wire n5417;
  wire n5418;
  wire n5420;
  wire n5421;
  wire n5423;
  wire n5424;
  wire n5426;
  wire n5427;
  wire n5429;
  wire n5430;
  wire n5432;
  wire n5433;
  wire n5435;
  wire n5436;
  wire n5438;
  wire n5439;
  wire n5441;
  wire n5442;
  wire n5444;
  wire n5445;
  wire n5447;
  wire n5448;
  wire n5450;
  wire n5451;
  wire n5453;
  wire n5454;
  wire n5456;
  wire n5457;
  wire n5459;
  wire n5460;
  wire n5462;
  wire n5463;
  wire n5465;
  wire n5466;
  wire n5468;
  wire n5469;
  wire n5471;
  wire n5472;
  wire n5474;
  wire n5475;
  wire n5477;
  wire n5478;
  wire n5480;
  wire n5481;
  wire n5483;
  wire n5484;
  wire n5486;
  wire n5487;
  wire n5489;
  wire n5490;
  wire n5492;
  wire n5493;
  wire n5495;
  wire n5496;
  wire n5498;
  wire n5499;
  wire n5501;
  wire n5502;
  wire n5504;
  wire n5505;
  wire n5507;
  wire n5508;
  wire n5510;
  wire n5511;
  wire n5513;
  wire n5514;
  wire n5516;
  wire n5517;
  wire n5519;
  wire n5520;
  wire n5522;
  wire n5523;
  wire n5525;
  wire n5526;
  wire n5528;
  wire n5529;
  wire n5531;
  wire n5532;
  wire n5534;
  wire n5535;
  wire n5537;
  wire n5538;
  wire n5540;
  wire n5541;
  wire n5543;
  wire n5544;
  wire n5546;
  wire n5547;
  wire n5549;
  wire n5550;
  wire n5552;
  wire n5553;
  wire n5555;
  wire n5556;
  wire n5558;
  wire n5559;
  wire n5561;
  wire n5562;
  wire n5564;
  wire n5565;
  wire n5567;
  wire n5568;
  wire n5570;
  wire n5571;
  wire n5573;
  wire n5574;
  wire n5576;
  wire n5577;
  wire n5579;
  wire n5580;
  wire n5582;
  wire n5583;
  wire n5585;
  wire n5586;
  wire n5588;
  wire n5589;
  wire n5591;
  wire n5592;
  wire n5594;
  wire n5595;
  wire n5597;
  wire n5598;
  wire n5600;
  wire n5601;
  wire n5603;
  wire n5604;
  wire n5606;
  wire n5607;
  wire n5609;
  wire n5610;
  wire n5612;
  wire n5613;
  wire n5615;
  wire n5616;
  wire n5618;
  wire n5619;
  wire n5621;
  wire n5622;
  wire n5624;
  wire n5625;
  wire n5627;
  wire n5628;
  wire n5630;
  wire n5631;
  wire n5633;
  wire n5634;
  wire n5636;
  wire n5637;
  wire n5639;
  wire n5640;
  wire n5642;
  wire n5643;
  wire n5645;
  wire n5646;
  wire n5648;
  wire n5649;
  wire n5651;
  wire n5652;
  wire n5654;
  wire n5655;
  wire n5657;
  wire n5659;
  wire n5660;
  wire n5662;
  wire n5664;
  wire n5666;
  wire n5668;
  wire [30:0] n5669;
  wire n5671;
  wire n5673;
  wire [1:0] n5674;
  wire n5676;
  wire [1:0] n5677;
  wire [2:0] n5679;
  wire [2:0] n5681;
  wire n5684;
  wire n5686;
  wire [1:0] n5687;
  wire n5689;
  wire [1:0] n5690;
  wire [2:0] n5692;
  wire [2:0] n5694;
  wire n5697;
  wire n5699;
  wire [3:0] n5700;
  reg n5704;
  reg n5707;
  reg n5711;
  reg [2:0] n5713;
  reg n5715;
  reg [2:0] n5719;
  reg n5722;
  reg n5725;
  wire n5727;
  wire n5729;
  wire n5730;
  wire n5732;
  wire n5733;
  wire n5735;
  wire n5736;
  wire [30:0] n5737;
  wire n5739;
  wire [1:0] n5740;
  wire n5742;
  wire [1:0] n5743;
  wire [3:0] n5746;
  wire [3:0] n5748;
  wire n5750;
  wire [1:0] n5751;
  wire n5753;
  wire [1:0] n5754;
  wire [3:0] n5757;
  wire [3:0] n5759;
  wire n5761;
  wire n5763;
  wire [3:0] n5764;
  reg n5768;
  reg n5771;
  reg [3:0] n5773;
  reg [2:0] n5777;
  reg n5780;
  reg n5783;
  reg n5787;
  wire n5789;
  wire n5791;
  wire n5792;
  wire n5794;
  wire n5795;
  wire n5797;
  wire n5798;
  wire [30:0] n5799;
  wire n5801;
  wire n5803;
  wire n5804;
  wire [3:0] n5807;
  wire n5809;
  wire n5810;
  wire n5811;
  wire [3:0] n5814;
  wire n5816;
  wire n5818;
  wire [3:0] n5819;
  reg [2:0] n5822;
  reg [3:0] n5825;
  reg [2:0] n5827;
  reg [3:0] n5830;
  reg [3:0] n5832;
  reg [2:0] n5836;
  reg n5839;
  reg n5842;
  reg n5845;
  wire n5847;
  wire n5849;
  wire n5850;
  wire n5852;
  wire n5853;
  wire n5855;
  wire n5856;
  wire [30:0] n5857;
  wire n5859;
  wire n5861;
  wire n5862;
  wire [3:0] n5865;
  wire n5867;
  wire n5869;
  wire n5871;
  wire [3:0] n5872;
  reg [2:0] n5875;
  reg [3:0] n5878;
  reg [2:0] n5880;
  reg [3:0] n5883;
  reg [3:0] n5885;
  reg n5888;
  reg n5891;
  reg [2:0] n5894;
  reg n5897;
  reg n5901;
  wire n5903;
  wire n5905;
  wire n5906;
  wire n5908;
  wire n5909;
  wire n5911;
  wire n5912;
  wire n5914;
  wire n5916;
  wire n5917;
  wire n5919;
  wire n5920;
  wire n5922;
  wire n5923;
  wire n5925;
  wire n5926;
  wire n5928;
  wire n5929;
  wire n5931;
  wire n5932;
  wire n5934;
  wire n5935;
  wire n5937;
  wire n5939;
  wire n5940;
  wire n5942;
  wire n5943;
  wire n5945;
  wire n5946;
  wire n5948;
  wire n5950;
  wire n5951;
  wire n5953;
  wire n5955;
  wire n5956;
  wire [30:0] n5957;
  wire [1:0] n5959;
  wire [30:0] n5960;
  wire [1:0] n5961;
  wire n5964;
  wire n5966;
  wire n5967;
  wire n5969;
  wire n5970;
  reg n5972;
  reg [1:0] n5974;
  reg n5977;
  wire n5979;
  wire [1:0] n5981;
  wire [30:0] n5982;
  wire [1:0] n5983;
  wire n5986;
  wire n5988;
  wire n5989;
  wire n5991;
  wire n5992;
  reg n5994;
  reg [1:0] n5996;
  reg n5999;
  wire n6001;
  wire [1:0] n6002;
  reg [2:0] n6004;
  reg n6008;
  reg [2:0] n6010;
  reg n6012;
  reg [1:0] n6014;
  reg n6016;
  reg [3:0] n6019;
  reg n6023;
  reg [1:0] n6026;
  reg n6030;
  wire n6032;
  wire n6034;
  wire n6035;
  wire n6037;
  wire n6038;
  wire n6040;
  wire n6041;
  wire [30:0] n6042;
  wire [1:0] n6044;
  wire [30:0] n6045;
  wire [1:0] n6046;
  wire n6049;
  wire n6051;
  wire n6052;
  wire n6054;
  wire n6055;
  reg n6057;
  reg [1:0] n6059;
  reg n6062;
  wire n6064;
  wire [1:0] n6066;
  wire [30:0] n6067;
  wire [1:0] n6068;
  wire n6070;
  wire n6072;
  wire n6073;
  wire n6075;
  wire n6076;
  reg n6079;
  reg [1:0] n6081;
  reg n6084;
  wire n6086;
  wire [1:0] n6087;
  reg [2:0] n6089;
  reg n6093;
  reg [2:0] n6095;
  reg n6097;
  reg [1:0] n6099;
  reg n6101;
  reg [3:0] n6104;
  reg n6108;
  reg [1:0] n6111;
  reg n6115;
  wire n6117;
  wire n6119;
  wire n6120;
  wire n6122;
  wire n6123;
  wire n6125;
  wire n6126;
  wire [30:0] n6127;
  wire n6129;
  wire n6133;
  wire n6135;
  wire n6137;
  wire [3:0] n6138;
  reg [2:0] n6140;
  reg n6143;
  reg [2:0] n6145;
  reg [2:0] n6147;
  reg [3:0] n6149;
  reg n6152;
  reg [2:0] n6156;
  reg n6159;
  reg n6162;
  reg n6165;
  wire n6167;
  wire [30:0] n6168;
  wire n6170;
  wire n6174;
  wire n6176;
  wire n6178;
  wire [3:0] n6179;
  reg [2:0] n6181;
  reg n6184;
  reg [2:0] n6186;
  reg [2:0] n6188;
  reg [3:0] n6190;
  reg n6193;
  reg [2:0] n6197;
  reg n6200;
  reg n6203;
  reg n6206;
  wire n6208;
  wire [30:0] n6209;
  wire n6211;
  wire n6213;
  wire n6215;
  wire [2:0] n6216;
  reg [3:0] n6220;
  reg [2:0] n6224;
  reg n6227;
  reg n6230;
  reg n6233;
  reg n6236;
  wire n6238;
  wire n6240;
  wire n6241;
  wire n6243;
  wire n6244;
  wire n6246;
  wire n6247;
  wire n6249;
  wire n6250;
  wire n6252;
  wire n6253;
  wire n6255;
  wire n6256;
  wire n6258;
  wire n6259;
  wire [30:0] n6260;
  wire n6262;
  wire [2:0] n6263;
  wire n6265;
  wire [2:0] n6266;
  wire n6269;
  wire [2:0] n6271;
  wire n6273;
  wire [1:0] n6274;
  reg n6276;
  reg [2:0] n6278;
  reg [2:0] n6281;
  reg n6284;
  reg n6287;
  reg [1:0] n6290;
  wire n6292;
  wire n6294;
  wire n6295;
  wire n6297;
  wire n6298;
  wire n6300;
  wire n6301;
  wire n6303;
  wire n6304;
  wire n6306;
  wire n6307;
  wire n6309;
  wire n6310;
  wire n6312;
  wire n6313;
  wire [30:0] n6314;
  wire [2:0] n6315;
  wire [2:0] n6316;
  wire n6318;
  wire n6321;
  wire n6323;
  wire n6325;
  wire [1:0] n6326;
  reg [2:0] n6328;
  reg n6330;
  reg [2:0] n6333;
  reg n6336;
  reg [1:0] n6339;
  reg n6342;
  wire n6344;
  wire n6346;
  wire n6347;
  wire n6349;
  wire n6350;
  wire n6352;
  wire n6353;
  wire n6355;
  wire n6356;
  wire n6358;
  wire n6359;
  wire n6361;
  wire n6362;
  wire n6364;
  wire n6365;
  wire [30:0] n6366;
  wire n6367;
  wire n6369;
  wire n6371;
  wire n6372;
  wire n6373;
  wire [3:0] n6376;
  wire n6378;
  wire n6380;
  wire [3:0] n6381;
  reg [2:0] n6384;
  wire [2:0] n6385;
  reg [2:0] n6387;
  wire n6388;
  reg n6390;
  reg n6393;
  reg [3:0] n6396;
  reg [3:0] n6400;
  reg [3:0] n6402;
  reg n6405;
  reg [2:0] n6409;
  reg n6412;
  reg n6415;
  reg [1:0] n6418;
  reg n6421;
  reg n6424;
  wire n6426;
  wire n6428;
  wire n6429;
  wire n6431;
  wire n6432;
  wire n6434;
  wire n6435;
  wire [30:0] n6436;
  wire n6438;
  wire n6439;
  wire n6441;
  wire n6442;
  wire n6443;
  wire [3:0] n6446;
  wire n6448;
  wire n6450;
  wire [3:0] n6451;
  reg [2:0] n6454;
  wire [2:0] n6455;
  reg [2:0] n6457;
  wire n6458;
  reg n6460;
  reg n6463;
  reg [3:0] n6466;
  reg [3:0] n6470;
  reg [3:0] n6472;
  reg n6475;
  reg [2:0] n6479;
  reg n6482;
  reg n6485;
  reg [1:0] n6488;
  reg n6491;
  reg n6494;
  wire n6496;
  wire n6498;
  wire n6499;
  wire n6501;
  wire n6502;
  wire n6504;
  wire n6505;
  wire [22:0] n6506;
  reg [2:0] n6522;
  reg [2:0] n6528;
  reg n6531;
  reg n6534;
  wire [2:0] n6535;
  wire [2:0] n6536;
  wire [2:0] n6537;
  reg [2:0] n6540;
  wire n6541;
  wire n6542;
  wire n6543;
  reg n6546;
  reg n6549;
  reg n6553;
  wire [2:0] n6555;
  wire [2:0] n6556;
  reg [2:0] n6559;
  wire n6561;
  wire n6562;
  reg n6565;
  wire n6566;
  wire n6567;
  wire n6568;
  wire n6570;
  wire n6571;
  wire n6572;
  wire n6573;
  wire n6574;
  reg n6577;
  wire [1:0] n6578;
  wire [1:0] n6579;
  wire [1:0] n6580;
  wire [1:0] n6582;
  wire [1:0] n6583;
  wire [1:0] n6584;
  wire [1:0] n6585;
  wire [1:0] n6586;
  reg [1:0] n6589;
  wire n6590;
  wire n6591;
  wire n6592;
  wire n6594;
  wire n6595;
  reg n6598;
  reg [3:0] n6601;
  reg n6605;
  reg n6608;
  reg [2:0] n6611;
  reg n6614;
  reg n6617;
  reg n6620;
  reg n6623;
  reg [2:0] n6630;
  reg n6633;
  reg n6636;
  reg n6639;
  reg n6642;
  reg n6645;
  reg n6648;
  reg n6651;
  reg [1:0] n6654;
  reg [1:0] n6660;
  reg n6663;
  reg n6666;
  wire [1:0] n6667;
  reg [2:0] n6668;
  reg [2:0] n6670;
  reg [1:0] n6672;
  reg n6675;
  reg n6678;
  wire [1:0] n6680;
  reg [1:0] n6682;
  wire n6683;
  wire n6684;
  reg n6686;
  wire n6687;
  reg n6689;
  reg n6693;
  reg n6696;
  reg [2:0] n6698;
  reg n6700;
  wire n6703;
  reg n6704;
  wire [1:0] n6705;
  reg [1:0] n6706;
  reg n6708;
  reg [3:0] n6712;
  reg n6713;
  reg n6716;
  reg n6719;
  reg [2:0] n6721;
  reg n6724;
  reg n6727;
  reg n6730;
  reg n6733;
  reg n6736;
  reg n6739;
  reg n6742;
  reg n6745;
  reg n6748;
  reg [2:0] n6751;
  reg n6754;
  reg n6757;
  reg n6760;
  reg n6763;
  reg n6766;
  reg n6769;
  reg n6772;
  reg n6775;
  reg n6778;
  reg n6781;
  reg n6784;
  reg n6787;
  reg n6790;
  reg n6793;
  reg n6796;
  reg [1:0] n6799;
  reg n6802;
  reg n6805;
  reg [1:0] n6808;
  reg n6811;
  reg n6814;
  reg n6816;
  reg n6819;
  wire n6822;
  wire n6824;
  wire n6826;
  wire n6827;
  wire [2:0] n6829;
  wire n6831;
  wire n6832;
  wire n6834;
  wire n6836;
  wire [2:0] n6838;
  wire n6841;
  wire n6843;
  wire n6844;
  wire n6846;
  wire n6848;
  wire [2:0] n6850;
  wire n6851;
  wire [3:0] n6852;
  wire [3:0] n6853;
  wire [3:0] n6854;
  wire n6855;
  wire n6856;
  wire [3:0] n6858;
  wire [3:0] n6859;
  assign mcycles = n6668; //(module output)
  assign tstates = n6850; //(module output)
  assign prefix = n6672; //(module output)
  assign inc_pc = n6846; //(module output)
  assign inc_wz = n6678; //(module output)
  assign incdec_16 = n6858; //(module output)
  assign read_to_reg = n6693; //(module output)
  assign read_to_acc = n6696; //(module output)
  assign set_busa_to = n6859; //(module output)
  assign set_busb_to = n6854; //(module output)
  assign alu_op = n6712; //(module output)
  assign save_alu = n6713; //(module output)
  assign preservec = n6716; //(module output)
  assign arith16 = n6719; //(module output)
  assign set_addr_to = n6838; //(module output)
  assign iorq = n6724; //(module output)
  assign jump = n6727; //(module output)
  assign jumpe = n6730; //(module output)
  assign jumpxy = n6733; //(module output)
  assign call = n6736; //(module output)
  assign rstp = n6739; //(module output)
  assign ldz = n6742; //(module output)
  assign ldw = n6745; //(module output)
  assign ldsphl = n6748; //(module output)
  assign special_ld = n6751; //(module output)
  assign exchangedh = n6754; //(module output)
  assign exchangerp = n6757; //(module output)
  assign exchangeaf = n6760; //(module output)
  assign exchangers = n6763; //(module output)
  assign i_djnz = n6766; //(module output)
  assign i_cpl = n6769; //(module output)
  assign i_ccf = n6772; //(module output)
  assign i_scf = n6775; //(module output)
  assign i_retn = n6778; //(module output)
  assign i_bt = n6781; //(module output)
  assign i_bc = n6784; //(module output)
  assign i_btr = n6787; //(module output)
  assign i_rld = n6790; //(module output)
  assign i_rrd = n6793; //(module output)
  assign i_inrc = n6796; //(module output)
  assign setwz = n6799; //(module output)
  assign setdi = n6802; //(module output)
  assign setei = n6805; //(module output)
  assign imode = n6808; //(module output)
  assign halt = n6811; //(module output)
  assign noread = n6856; //(module output)
  assign write = n6816; //(module output)
  assign xybit_undoc = n6819; //(module output)
  /*# T80_MCode:198:26 */
  assign n1839 = ir[5:3]; // extract
  /*# T80_MCode:199:26 */
  assign n1840 = ir[2:0]; // extract
  /*# T80_MCode:200:28 */
  assign n1841 = ir[5:4]; // extract
  /*# T80_MCode:204:27 */
  assign n1843 = mcycle == 3'b001;
  /*# T80_MCode:204:17 */
  assign n1846 = n1843 ? 3'b100 : 3'b011;
  /*# T80_MCode:217:35 */
  assign n1847 = ir[5:3]; // extract
  /*# T80_MCode:217:31 */
  assign n1849 = {1'b0, n1847};
  /*# T80_MCode:267:17 */
  assign n1851 = ir == 8'b01000000;
  /*# T80_MCode:267:32 */
  assign n1853 = ir == 8'b01000001;
  /*# T80_MCode:267:32 */
  assign n1854 = n1851 | n1853;
  /*# T80_MCode:267:43 */
  assign n1856 = ir == 8'b01000010;
  /*# T80_MCode:267:43 */
  assign n1857 = n1854 | n1856;
  /*# T80_MCode:267:54 */
  assign n1859 = ir == 8'b01000011;
  /*# T80_MCode:267:54 */
  assign n1860 = n1857 | n1859;
  /*# T80_MCode:267:65 */
  assign n1862 = ir == 8'b01000100;
  /*# T80_MCode:267:65 */
  assign n1863 = n1860 | n1862;
  /*# T80_MCode:267:76 */
  assign n1865 = ir == 8'b01000101;
  /*# T80_MCode:267:76 */
  assign n1866 = n1863 | n1865;
  /*# T80_MCode:267:87 */
  assign n1868 = ir == 8'b01000111;
  /*# T80_MCode:267:87 */
  assign n1869 = n1866 | n1868;
  /*# T80_MCode:268:25 */
  assign n1871 = ir == 8'b01001000;
  /*# T80_MCode:268:25 */
  assign n1872 = n1869 | n1871;
  /*# T80_MCode:268:36 */
  assign n1874 = ir == 8'b01001001;
  /*# T80_MCode:268:36 */
  assign n1875 = n1872 | n1874;
  /*# T80_MCode:268:47 */
  assign n1877 = ir == 8'b01001010;
  /*# T80_MCode:268:47 */
  assign n1878 = n1875 | n1877;
  /*# T80_MCode:268:58 */
  assign n1880 = ir == 8'b01001011;
  /*# T80_MCode:268:58 */
  assign n1881 = n1878 | n1880;
  /*# T80_MCode:268:69 */
  assign n1883 = ir == 8'b01001100;
  /*# T80_MCode:268:69 */
  assign n1884 = n1881 | n1883;
  /*# T80_MCode:268:80 */
  assign n1886 = ir == 8'b01001101;
  /*# T80_MCode:268:80 */
  assign n1887 = n1884 | n1886;
  /*# T80_MCode:268:91 */
  assign n1889 = ir == 8'b01001111;
  /*# T80_MCode:268:91 */
  assign n1890 = n1887 | n1889;
  /*# T80_MCode:269:25 */
  assign n1892 = ir == 8'b01010000;
  /*# T80_MCode:269:25 */
  assign n1893 = n1890 | n1892;
  /*# T80_MCode:269:36 */
  assign n1895 = ir == 8'b01010001;
  /*# T80_MCode:269:36 */
  assign n1896 = n1893 | n1895;
  /*# T80_MCode:269:47 */
  assign n1898 = ir == 8'b01010010;
  /*# T80_MCode:269:47 */
  assign n1899 = n1896 | n1898;
  /*# T80_MCode:269:58 */
  assign n1901 = ir == 8'b01010011;
  /*# T80_MCode:269:58 */
  assign n1902 = n1899 | n1901;
  /*# T80_MCode:269:69 */
  assign n1904 = ir == 8'b01010100;
  /*# T80_MCode:269:69 */
  assign n1905 = n1902 | n1904;
  /*# T80_MCode:269:80 */
  assign n1907 = ir == 8'b01010101;
  /*# T80_MCode:269:80 */
  assign n1908 = n1905 | n1907;
  /*# T80_MCode:269:91 */
  assign n1910 = ir == 8'b01010111;
  /*# T80_MCode:269:91 */
  assign n1911 = n1908 | n1910;
  /*# T80_MCode:270:25 */
  assign n1913 = ir == 8'b01011000;
  /*# T80_MCode:270:25 */
  assign n1914 = n1911 | n1913;
  /*# T80_MCode:270:36 */
  assign n1916 = ir == 8'b01011001;
  /*# T80_MCode:270:36 */
  assign n1917 = n1914 | n1916;
  /*# T80_MCode:270:47 */
  assign n1919 = ir == 8'b01011010;
  /*# T80_MCode:270:47 */
  assign n1920 = n1917 | n1919;
  /*# T80_MCode:270:58 */
  assign n1922 = ir == 8'b01011011;
  /*# T80_MCode:270:58 */
  assign n1923 = n1920 | n1922;
  /*# T80_MCode:270:69 */
  assign n1925 = ir == 8'b01011100;
  /*# T80_MCode:270:69 */
  assign n1926 = n1923 | n1925;
  /*# T80_MCode:270:80 */
  assign n1928 = ir == 8'b01011101;
  /*# T80_MCode:270:80 */
  assign n1929 = n1926 | n1928;
  /*# T80_MCode:270:91 */
  assign n1931 = ir == 8'b01011111;
  /*# T80_MCode:270:91 */
  assign n1932 = n1929 | n1931;
  /*# T80_MCode:271:25 */
  assign n1934 = ir == 8'b01100000;
  /*# T80_MCode:271:25 */
  assign n1935 = n1932 | n1934;
  /*# T80_MCode:271:36 */
  assign n1937 = ir == 8'b01100001;
  /*# T80_MCode:271:36 */
  assign n1938 = n1935 | n1937;
  /*# T80_MCode:271:47 */
  assign n1940 = ir == 8'b01100010;
  /*# T80_MCode:271:47 */
  assign n1941 = n1938 | n1940;
  /*# T80_MCode:271:58 */
  assign n1943 = ir == 8'b01100011;
  /*# T80_MCode:271:58 */
  assign n1944 = n1941 | n1943;
  /*# T80_MCode:271:69 */
  assign n1946 = ir == 8'b01100100;
  /*# T80_MCode:271:69 */
  assign n1947 = n1944 | n1946;
  /*# T80_MCode:271:80 */
  assign n1949 = ir == 8'b01100101;
  /*# T80_MCode:271:80 */
  assign n1950 = n1947 | n1949;
  /*# T80_MCode:271:91 */
  assign n1952 = ir == 8'b01100111;
  /*# T80_MCode:271:91 */
  assign n1953 = n1950 | n1952;
  /*# T80_MCode:272:25 */
  assign n1955 = ir == 8'b01101000;
  /*# T80_MCode:272:25 */
  assign n1956 = n1953 | n1955;
  /*# T80_MCode:272:36 */
  assign n1958 = ir == 8'b01101001;
  /*# T80_MCode:272:36 */
  assign n1959 = n1956 | n1958;
  /*# T80_MCode:272:47 */
  assign n1961 = ir == 8'b01101010;
  /*# T80_MCode:272:47 */
  assign n1962 = n1959 | n1961;
  /*# T80_MCode:272:58 */
  assign n1964 = ir == 8'b01101011;
  /*# T80_MCode:272:58 */
  assign n1965 = n1962 | n1964;
  /*# T80_MCode:272:69 */
  assign n1967 = ir == 8'b01101100;
  /*# T80_MCode:272:69 */
  assign n1968 = n1965 | n1967;
  /*# T80_MCode:272:80 */
  assign n1970 = ir == 8'b01101101;
  /*# T80_MCode:272:80 */
  assign n1971 = n1968 | n1970;
  /*# T80_MCode:272:91 */
  assign n1973 = ir == 8'b01101111;
  /*# T80_MCode:272:91 */
  assign n1974 = n1971 | n1973;
  /*# T80_MCode:273:25 */
  assign n1976 = ir == 8'b01111000;
  /*# T80_MCode:273:25 */
  assign n1977 = n1974 | n1976;
  /*# T80_MCode:273:36 */
  assign n1979 = ir == 8'b01111001;
  /*# T80_MCode:273:36 */
  assign n1980 = n1977 | n1979;
  /*# T80_MCode:273:47 */
  assign n1982 = ir == 8'b01111010;
  /*# T80_MCode:273:47 */
  assign n1983 = n1980 | n1982;
  /*# T80_MCode:273:58 */
  assign n1985 = ir == 8'b01111011;
  /*# T80_MCode:273:58 */
  assign n1986 = n1983 | n1985;
  /*# T80_MCode:273:69 */
  assign n1988 = ir == 8'b01111100;
  /*# T80_MCode:273:69 */
  assign n1989 = n1986 | n1988;
  /*# T80_MCode:273:80 */
  assign n1991 = ir == 8'b01111101;
  /*# T80_MCode:273:80 */
  assign n1992 = n1989 | n1991;
  /*# T80_MCode:273:91 */
  assign n1994 = ir == 8'b01111111;
  /*# T80_MCode:273:91 */
  assign n1995 = n1992 | n1994;
  /*# T80_MCode:282:30 */
  assign n1996 = {28'b0, mcycle};  // uext
  /*# T80_MCode:283:25 */
  assign n1998 = n1996 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:282:25 */
  always @*
    case (n1998)
      1'b1: n2001 = 1'b1;
      default: n2001 = 1'b0;
    endcase
  /*# T80_MCode:282:25 */
  always @*
    case (n1998)
      1'b1: n2004 = 1'b1;
      default: n2004 = 1'b0;
    endcase
  /*# T80_MCode:282:25 */
  always @*
    case (n1998)
      1'b1: n2006 = n1839;
      default: n2006 = 3'b000;
    endcase
  /*# T80_MCode:279:17 */
  assign n2008 = ir == 8'b00000110;
  /*# T80_MCode:279:32 */
  assign n2010 = ir == 8'b00001110;
  /*# T80_MCode:279:32 */
  assign n2011 = n2008 | n2010;
  /*# T80_MCode:279:43 */
  assign n2013 = ir == 8'b00010110;
  /*# T80_MCode:279:43 */
  assign n2014 = n2011 | n2013;
  /*# T80_MCode:279:54 */
  assign n2016 = ir == 8'b00011110;
  /*# T80_MCode:279:54 */
  assign n2017 = n2014 | n2016;
  /*# T80_MCode:279:65 */
  assign n2019 = ir == 8'b00100110;
  /*# T80_MCode:279:65 */
  assign n2020 = n2017 | n2019;
  /*# T80_MCode:279:76 */
  assign n2022 = ir == 8'b00101110;
  /*# T80_MCode:279:76 */
  assign n2023 = n2020 | n2022;
  /*# T80_MCode:279:87 */
  assign n2025 = ir == 8'b00111110;
  /*# T80_MCode:279:87 */
  assign n2026 = n2023 | n2025;
  /*# T80_MCode:292:30 */
  assign n2027 = {28'b0, mcycle};  // uext
  /*# T80_MCode:293:25 */
  assign n2029 = n2027 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:295:25 */
  assign n2031 = n2027 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:292:25 */
  assign n2032 = {n2031, n2029};
  /*# T80_MCode:292:25 */
  always @*
    case (n2032)
      2'b10: n2035 = 1'b1;
      2'b01: n2035 = 1'b0;
      default: n2035 = 1'b0;
    endcase
  /*# T80_MCode:292:25 */
  always @*
    case (n2032)
      2'b10: n2037 = n1839;
      2'b01: n2037 = 3'b000;
      default: n2037 = 3'b000;
    endcase
  /*# T80_MCode:292:25 */
  always @*
    case (n2032)
      2'b10: n2040 = 3'b111;
      2'b01: n2040 = 3'b010;
      default: n2040 = 3'b111;
    endcase
  /*# T80_MCode:289:17 */
  assign n2042 = ir == 8'b01000110;
  /*# T80_MCode:289:32 */
  assign n2044 = ir == 8'b01001110;
  /*# T80_MCode:289:32 */
  assign n2045 = n2042 | n2044;
  /*# T80_MCode:289:43 */
  assign n2047 = ir == 8'b01010110;
  /*# T80_MCode:289:43 */
  assign n2048 = n2045 | n2047;
  /*# T80_MCode:289:54 */
  assign n2050 = ir == 8'b01011110;
  /*# T80_MCode:289:54 */
  assign n2051 = n2048 | n2050;
  /*# T80_MCode:289:65 */
  assign n2053 = ir == 8'b01100110;
  /*# T80_MCode:289:65 */
  assign n2054 = n2051 | n2053;
  /*# T80_MCode:289:76 */
  assign n2056 = ir == 8'b01101110;
  /*# T80_MCode:289:76 */
  assign n2057 = n2054 | n2056;
  /*# T80_MCode:289:87 */
  assign n2059 = ir == 8'b01111110;
  /*# T80_MCode:289:87 */
  assign n2060 = n2057 | n2059;
  /*# T80_MCode:303:30 */
  assign n2061 = {28'b0, mcycle};  // uext
  /*# T80_MCode:304:25 */
  assign n2064 = n2061 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:308:25 */
  assign n2066 = n2061 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:303:25 */
  assign n2067 = {n2066, n2064};
  /*# T80_MCode:303:25 */
  always @*
    case (n2067)
      2'b10: n2069 = 3'b000;
      2'b01: n2069 = n1840;
      default: n2069 = 3'b000;
    endcase
  /*# T80_MCode:303:25 */
  always @*
    case (n2067)
      2'b10: n2071 = 1'b0;
      2'b01: n2071 = 1'b0;
      default: n2071 = 1'b0;
    endcase
  /*# T80_MCode:303:25 */
  always @*
    case (n2067)
      2'b10: n2074 = 3'b111;
      2'b01: n2074 = 3'b010;
      default: n2074 = 3'b111;
    endcase
  /*# T80_MCode:303:25 */
  always @*
    case (n2067)
      2'b10: n2077 = 1'b1;
      2'b01: n2077 = 1'b0;
      default: n2077 = 1'b0;
    endcase
  /*# T80_MCode:300:17 */
  assign n2079 = ir == 8'b01110000;
  /*# T80_MCode:300:32 */
  assign n2081 = ir == 8'b01110001;
  /*# T80_MCode:300:32 */
  assign n2082 = n2079 | n2081;
  /*# T80_MCode:300:43 */
  assign n2084 = ir == 8'b01110010;
  /*# T80_MCode:300:43 */
  assign n2085 = n2082 | n2084;
  /*# T80_MCode:300:54 */
  assign n2087 = ir == 8'b01110011;
  /*# T80_MCode:300:54 */
  assign n2088 = n2085 | n2087;
  /*# T80_MCode:300:65 */
  assign n2090 = ir == 8'b01110100;
  /*# T80_MCode:300:65 */
  assign n2091 = n2088 | n2090;
  /*# T80_MCode:300:76 */
  assign n2093 = ir == 8'b01110101;
  /*# T80_MCode:300:76 */
  assign n2094 = n2091 | n2093;
  /*# T80_MCode:300:87 */
  assign n2096 = ir == 8'b01110111;
  /*# T80_MCode:300:87 */
  assign n2097 = n2094 | n2096;
  /*# T80_MCode:315:30 */
  assign n2098 = {28'b0, mcycle};  // uext
  /*# T80_MCode:316:25 */
  assign n2101 = n2098 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:321:25 */
  assign n2103 = n2098 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:315:25 */
  assign n2104 = {n2103, n2101};
  /*# T80_MCode:315:25 */
  always @*
    case (n2104)
      2'b10: n2107 = 1'b0;
      2'b01: n2107 = 1'b1;
      default: n2107 = 1'b0;
    endcase
  /*# T80_MCode:315:25 */
  always @*
    case (n2104)
      2'b10: n2109 = 3'b000;
      2'b01: n2109 = n1840;
      default: n2109 = 3'b000;
    endcase
  /*# T80_MCode:315:25 */
  always @*
    case (n2104)
      2'b10: n2111 = 1'b0;
      2'b01: n2111 = 1'b0;
      default: n2111 = 1'b0;
    endcase
  /*# T80_MCode:315:25 */
  always @*
    case (n2104)
      2'b10: n2114 = 3'b111;
      2'b01: n2114 = 3'b010;
      default: n2114 = 3'b111;
    endcase
  /*# T80_MCode:315:25 */
  always @*
    case (n2104)
      2'b10: n2117 = 1'b1;
      2'b01: n2117 = 1'b0;
      default: n2117 = 1'b0;
    endcase
  /*# T80_MCode:312:17 */
  assign n2119 = ir == 8'b00110110;
  /*# T80_MCode:328:30 */
  assign n2120 = {28'b0, mcycle};  // uext
  /*# T80_MCode:329:25 */
  assign n2122 = n2120 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:331:25 */
  assign n2124 = n2120 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:328:25 */
  assign n2125 = {n2124, n2122};
  /*# T80_MCode:328:25 */
  always @*
    case (n2125)
      2'b10: n2128 = 1'b1;
      2'b01: n2128 = 1'b0;
      default: n2128 = 1'b0;
    endcase
  /*# T80_MCode:328:25 */
  always @*
    case (n2125)
      2'b10: n2131 = 3'b111;
      2'b01: n2131 = 3'b000;
      default: n2131 = 3'b111;
    endcase
  /*# T80_MCode:325:17 */
  assign n2133 = ir == 8'b00001010;
  /*# T80_MCode:338:30 */
  assign n2134 = {28'b0, mcycle};  // uext
  /*# T80_MCode:339:25 */
  assign n2136 = n2134 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:341:25 */
  assign n2138 = n2134 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:338:25 */
  assign n2139 = {n2138, n2136};
  /*# T80_MCode:338:25 */
  always @*
    case (n2139)
      2'b10: n2142 = 1'b1;
      2'b01: n2142 = 1'b0;
      default: n2142 = 1'b0;
    endcase
  /*# T80_MCode:338:25 */
  always @*
    case (n2139)
      2'b10: n2145 = 3'b111;
      2'b01: n2145 = 3'b001;
      default: n2145 = 3'b111;
    endcase
  /*# T80_MCode:335:17 */
  assign n2147 = ir == 8'b00011010;
  /*# T80_MCode:360:38 */
  assign n2148 = {28'b0, mcycle};  // uext
  /*# T80_MCode:361:33 */
  assign n2150 = n2148 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:364:33 */
  assign n2152 = n2148 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:367:33 */
  assign n2154 = n2148 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:360:33 */
  assign n2155 = {n2154, n2152, n2150};
  /*# T80_MCode:360:33 */
  always @*
    case (n2155)
      3'b100: n2159 = 1'b0;
      3'b010: n2159 = 1'b1;
      3'b001: n2159 = 1'b1;
      default: n2159 = 1'b0;
    endcase
  /*# T80_MCode:360:33 */
  always @*
    case (n2155)
      3'b100: n2162 = 1'b1;
      3'b010: n2162 = 1'b0;
      3'b001: n2162 = 1'b0;
      default: n2162 = 1'b0;
    endcase
  /*# T80_MCode:360:33 */
  always @*
    case (n2155)
      3'b100: n2165 = 3'b111;
      3'b010: n2165 = 3'b110;
      3'b001: n2165 = 3'b111;
      default: n2165 = 3'b111;
    endcase
  /*# T80_MCode:360:33 */
  always @*
    case (n2155)
      3'b100: n2168 = 1'b0;
      3'b010: n2168 = 1'b0;
      3'b001: n2168 = 1'b1;
      default: n2168 = 1'b0;
    endcase
  /*# T80_MCode:345:17 */
  assign n2170 = ir == 8'b00111010;
  /*# T80_MCode:375:30 */
  assign n2171 = {28'b0, mcycle};  // uext
  /*# T80_MCode:376:25 */
  assign n2173 = n2171 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:380:25 */
  assign n2175 = n2171 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:375:25 */
  assign n2176 = {n2175, n2173};
  /*# T80_MCode:375:25 */
  always @*
    case (n2176)
      2'b10: n2179 = 4'b0000;
      2'b01: n2179 = 4'b0111;
      default: n2179 = 4'b0000;
    endcase
  /*# T80_MCode:375:25 */
  always @*
    case (n2176)
      2'b10: n2182 = 3'b111;
      2'b01: n2182 = 3'b000;
      default: n2182 = 3'b111;
    endcase
  /*# T80_MCode:375:25 */
  always @*
    case (n2176)
      2'b10: n2185 = 2'b00;
      2'b01: n2185 = 2'b10;
      default: n2185 = 2'b00;
    endcase
  /*# T80_MCode:375:25 */
  always @*
    case (n2176)
      2'b10: n2188 = 1'b1;
      2'b01: n2188 = 1'b0;
      default: n2188 = 1'b0;
    endcase
  /*# T80_MCode:372:17 */
  assign n2190 = ir == 8'b00000010;
  /*# T80_MCode:387:30 */
  assign n2191 = {28'b0, mcycle};  // uext
  /*# T80_MCode:388:25 */
  assign n2193 = n2191 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:392:25 */
  assign n2195 = n2191 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:387:25 */
  assign n2196 = {n2195, n2193};
  /*# T80_MCode:387:25 */
  always @*
    case (n2196)
      2'b10: n2199 = 4'b0000;
      2'b01: n2199 = 4'b0111;
      default: n2199 = 4'b0000;
    endcase
  /*# T80_MCode:387:25 */
  always @*
    case (n2196)
      2'b10: n2202 = 3'b111;
      2'b01: n2202 = 3'b001;
      default: n2202 = 3'b111;
    endcase
  /*# T80_MCode:387:25 */
  always @*
    case (n2196)
      2'b10: n2205 = 2'b00;
      2'b01: n2205 = 2'b10;
      default: n2205 = 2'b00;
    endcase
  /*# T80_MCode:387:25 */
  always @*
    case (n2196)
      2'b10: n2208 = 1'b1;
      2'b01: n2208 = 1'b0;
      default: n2208 = 1'b0;
    endcase
  /*# T80_MCode:384:17 */
  assign n2210 = ir == 8'b00010010;
  /*# T80_MCode:412:38 */
  assign n2211 = {28'b0, mcycle};  // uext
  /*# T80_MCode:413:33 */
  assign n2213 = n2211 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:416:33 */
  assign n2215 = n2211 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:421:33 */
  assign n2217 = n2211 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:412:33 */
  assign n2218 = {n2217, n2215, n2213};
  /*# T80_MCode:412:33 */
  always @*
    case (n2218)
      3'b100: n2222 = 1'b0;
      3'b010: n2222 = 1'b1;
      3'b001: n2222 = 1'b1;
      default: n2222 = 1'b0;
    endcase
  /*# T80_MCode:412:33 */
  always @*
    case (n2218)
      3'b100: n2225 = 4'b0000;
      3'b010: n2225 = 4'b0111;
      3'b001: n2225 = 4'b0000;
      default: n2225 = 4'b0000;
    endcase
  /*# T80_MCode:412:33 */
  always @*
    case (n2218)
      3'b100: n2228 = 3'b111;
      3'b010: n2228 = 3'b110;
      3'b001: n2228 = 3'b111;
      default: n2228 = 3'b111;
    endcase
  /*# T80_MCode:412:33 */
  always @*
    case (n2218)
      3'b100: n2231 = 1'b0;
      3'b010: n2231 = 1'b0;
      3'b001: n2231 = 1'b1;
      default: n2231 = 1'b0;
    endcase
  /*# T80_MCode:412:33 */
  always @*
    case (n2218)
      3'b100: n2234 = 2'b00;
      3'b010: n2234 = 2'b10;
      3'b001: n2234 = 2'b00;
      default: n2234 = 2'b00;
    endcase
  /*# T80_MCode:412:33 */
  always @*
    case (n2218)
      3'b100: n2237 = 1'b1;
      3'b010: n2237 = 1'b0;
      3'b001: n2237 = 1'b0;
      default: n2237 = 1'b0;
    endcase
  /*# T80_MCode:396:17 */
  assign n2239 = ir == 8'b00110010;
  /*# T80_MCode:431:30 */
  assign n2240 = {28'b0, mcycle};  // uext
  /*# T80_MCode:435:42 */
  assign n2242 = n1841 == 2'b11;
  /*# T80_MCode:435:33 */
  assign n2244 = {n1841, 1'b1};
  /*# T80_MCode:435:33 */
  assign n2246 = n2242 ? 3'b000 : n2244;
  /*# T80_MCode:435:33 */
  assign n2249 = n2242 ? 1'b1 : 1'b0;
  /*# T80_MCode:432:25 */
  assign n2251 = n2240 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:444:42 */
  assign n2253 = n1841 == 2'b11;
  /*# T80_MCode:444:33 */
  assign n2255 = {n1841, 1'b0};
  /*# T80_MCode:444:33 */
  assign n2257 = n2253 ? 3'b001 : n2255;
  /*# T80_MCode:444:33 */
  assign n2260 = n2253 ? 1'b1 : 1'b0;
  /*# T80_MCode:441:25 */
  assign n2262 = n2240 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:431:25 */
  assign n2263 = {n2262, n2251};
  /*# T80_MCode:431:25 */
  always @*
    case (n2263)
      2'b10: n2267 = 1'b1;
      2'b01: n2267 = 1'b1;
      default: n2267 = 1'b0;
    endcase
  /*# T80_MCode:431:25 */
  always @*
    case (n2263)
      2'b10: n2271 = 1'b1;
      2'b01: n2271 = 1'b1;
      default: n2271 = 1'b0;
    endcase
  /*# T80_MCode:431:25 */
  always @*
    case (n2263)
      2'b10: n2273 = n2257;
      2'b01: n2273 = n2246;
      default: n2273 = 3'b000;
    endcase
  /*# T80_MCode:431:25 */
  always @*
    case (n2263)
      2'b10: n2275 = n2260;
      2'b01: n2275 = n2249;
      default: n2275 = 1'b0;
    endcase
  /*# T80_MCode:428:17 */
  assign n2277 = ir == 8'b00000001;
  /*# T80_MCode:428:32 */
  assign n2279 = ir == 8'b00010001;
  /*# T80_MCode:428:32 */
  assign n2280 = n2277 | n2279;
  /*# T80_MCode:428:43 */
  assign n2282 = ir == 8'b00100001;
  /*# T80_MCode:428:43 */
  assign n2283 = n2280 | n2282;
  /*# T80_MCode:428:54 */
  assign n2285 = ir == 8'b00110001;
  /*# T80_MCode:428:54 */
  assign n2286 = n2283 | n2285;
  /*# T80_MCode:467:38 */
  assign n2287 = {28'b0, mcycle};  // uext
  /*# T80_MCode:468:33 */
  assign n2289 = n2287 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:471:33 */
  assign n2291 = n2287 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:475:33 */
  assign n2294 = n2287 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:480:33 */
  assign n2297 = n2287 == 31'b0000000000000000000000000000101;
  /*# T80_MCode:467:33 */
  assign n2298 = {n2297, n2294, n2291, n2289};
  /*# T80_MCode:467:33 */
  always @*
    case (n2298)
      4'b1000: n2302 = 1'b0;
      4'b0100: n2302 = 1'b0;
      4'b0010: n2302 = 1'b1;
      4'b0001: n2302 = 1'b1;
      default: n2302 = 1'b0;
    endcase
  /*# T80_MCode:467:33 */
  always @*
    case (n2298)
      4'b1000: n2305 = 1'b0;
      4'b0100: n2305 = 1'b1;
      4'b0010: n2305 = 1'b0;
      4'b0001: n2305 = 1'b0;
      default: n2305 = 1'b0;
    endcase
  /*# T80_MCode:467:33 */
  always @*
    case (n2298)
      4'b1000: n2309 = 1'b1;
      4'b0100: n2309 = 1'b1;
      4'b0010: n2309 = 1'b0;
      4'b0001: n2309 = 1'b0;
      default: n2309 = 1'b0;
    endcase
  /*# T80_MCode:467:33 */
  always @*
    case (n2298)
      4'b1000: n2311 = 3'b100;
      4'b0100: n2311 = 3'b101;
      4'b0010: n2311 = 3'b000;
      4'b0001: n2311 = 3'b000;
      default: n2311 = 3'b000;
    endcase
  /*# T80_MCode:467:33 */
  always @*
    case (n2298)
      4'b1000: n2315 = 3'b111;
      4'b0100: n2315 = 3'b110;
      4'b0010: n2315 = 3'b110;
      4'b0001: n2315 = 3'b111;
      default: n2315 = 3'b111;
    endcase
  /*# T80_MCode:467:33 */
  always @*
    case (n2298)
      4'b1000: n2318 = 1'b0;
      4'b0100: n2318 = 1'b0;
      4'b0010: n2318 = 1'b0;
      4'b0001: n2318 = 1'b1;
      default: n2318 = 1'b0;
    endcase
  /*# T80_MCode:467:33 */
  always @*
    case (n2298)
      4'b1000: n2321 = 1'b0;
      4'b0100: n2321 = 1'b0;
      4'b0010: n2321 = 1'b1;
      4'b0001: n2321 = 1'b0;
      default: n2321 = 1'b0;
    endcase
  /*# T80_MCode:452:17 */
  assign n2323 = ir == 8'b00101010;
  /*# T80_MCode:502:38 */
  assign n2324 = {28'b0, mcycle};  // uext
  /*# T80_MCode:503:33 */
  assign n2326 = n2324 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:506:33 */
  assign n2328 = n2324 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:511:33 */
  assign n2330 = n2324 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:516:33 */
  assign n2332 = n2324 == 31'b0000000000000000000000000000101;
  /*# T80_MCode:502:33 */
  assign n2333 = {n2332, n2330, n2328, n2326};
  /*# T80_MCode:502:33 */
  always @*
    case (n2333)
      4'b1000: n2337 = 1'b0;
      4'b0100: n2337 = 1'b0;
      4'b0010: n2337 = 1'b1;
      4'b0001: n2337 = 1'b1;
      default: n2337 = 1'b0;
    endcase
  /*# T80_MCode:502:33 */
  always @*
    case (n2333)
      4'b1000: n2340 = 1'b0;
      4'b0100: n2340 = 1'b1;
      4'b0010: n2340 = 1'b0;
      4'b0001: n2340 = 1'b0;
      default: n2340 = 1'b0;
    endcase
  /*# T80_MCode:502:33 */
  always @*
    case (n2333)
      4'b1000: n2344 = 4'b0000;
      4'b0100: n2344 = 4'b0100;
      4'b0010: n2344 = 4'b0101;
      4'b0001: n2344 = 4'b0000;
      default: n2344 = 4'b0000;
    endcase
  /*# T80_MCode:502:33 */
  always @*
    case (n2333)
      4'b1000: n2348 = 3'b111;
      4'b0100: n2348 = 3'b110;
      4'b0010: n2348 = 3'b110;
      4'b0001: n2348 = 3'b111;
      default: n2348 = 3'b111;
    endcase
  /*# T80_MCode:502:33 */
  always @*
    case (n2333)
      4'b1000: n2351 = 1'b0;
      4'b0100: n2351 = 1'b0;
      4'b0010: n2351 = 1'b0;
      4'b0001: n2351 = 1'b1;
      default: n2351 = 1'b0;
    endcase
  /*# T80_MCode:502:33 */
  always @*
    case (n2333)
      4'b1000: n2354 = 1'b0;
      4'b0100: n2354 = 1'b0;
      4'b0010: n2354 = 1'b1;
      4'b0001: n2354 = 1'b0;
      default: n2354 = 1'b0;
    endcase
  /*# T80_MCode:502:33 */
  always @*
    case (n2333)
      4'b1000: n2358 = 1'b1;
      4'b0100: n2358 = 1'b1;
      4'b0010: n2358 = 1'b0;
      4'b0001: n2358 = 1'b0;
      default: n2358 = 1'b0;
    endcase
  /*# T80_MCode:486:17 */
  assign n2360 = ir == 8'b00100010;
  /*# T80_MCode:521:17 */
  assign n2362 = ir == 8'b11111001;
  /*# T80_MCode:528:30 */
  assign n2363 = {28'b0, mcycle};  // uext
  /*# T80_MCode:533:42 */
  assign n2365 = n1841 == 2'b11;
  /*# T80_MCode:533:33 */
  assign n2368 = {1'b0, n1841, 1'b0};
  /*# T80_MCode:533:33 */
  assign n2370 = n2365 ? 4'b0111 : n2368;
  /*# T80_MCode:529:25 */
  assign n2372 = n2363 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:543:42 */
  assign n2374 = n1841 == 2'b11;
  /*# T80_MCode:543:33 */
  assign n2377 = {1'b0, n1841, 1'b1};
  /*# T80_MCode:543:33 */
  assign n2379 = n2374 ? 4'b1011 : n2377;
  /*# T80_MCode:540:25 */
  assign n2381 = n2363 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:551:25 */
  assign n2383 = n2363 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:528:25 */
  assign n2384 = {n2383, n2381, n2372};
  /*# T80_MCode:528:25 */
  always @*
    case (n2384)
      3'b100: n2386 = n1846;
      3'b010: n2386 = n1846;
      3'b001: n2386 = 3'b101;
      default: n2386 = n1846;
    endcase
  /*# T80_MCode:528:25 */
  always @*
    case (n2384)
      3'b100: n2390 = 4'b0000;
      3'b010: n2390 = 4'b1111;
      3'b001: n2390 = 4'b1111;
      default: n2390 = 4'b0000;
    endcase
  /*# T80_MCode:528:25 */
  always @*
    case (n2384)
      3'b100: n2392 = 4'b0000;
      3'b010: n2392 = n2379;
      3'b001: n2392 = n2370;
      default: n2392 = 4'b0000;
    endcase
  /*# T80_MCode:528:25 */
  always @*
    case (n2384)
      3'b100: n2396 = 3'b111;
      3'b010: n2396 = 3'b101;
      3'b001: n2396 = 3'b101;
      default: n2396 = 3'b111;
    endcase
  /*# T80_MCode:528:25 */
  always @*
    case (n2384)
      3'b100: n2400 = 1'b1;
      3'b010: n2400 = 1'b1;
      3'b001: n2400 = 1'b0;
      default: n2400 = 1'b0;
    endcase
  /*# T80_MCode:525:17 */
  assign n2402 = ir == 8'b11000101;
  /*# T80_MCode:525:32 */
  assign n2404 = ir == 8'b11010101;
  /*# T80_MCode:525:32 */
  assign n2405 = n2402 | n2404;
  /*# T80_MCode:525:43 */
  assign n2407 = ir == 8'b11100101;
  /*# T80_MCode:525:43 */
  assign n2408 = n2405 | n2407;
  /*# T80_MCode:525:54 */
  assign n2410 = ir == 8'b11110101;
  /*# T80_MCode:525:54 */
  assign n2411 = n2408 | n2410;
  /*# T80_MCode:558:30 */
  assign n2412 = {28'b0, mcycle};  // uext
  /*# T80_MCode:559:25 */
  assign n2414 = n2412 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:565:42 */
  assign n2416 = n1841 == 2'b11;
  /*# T80_MCode:565:33 */
  assign n2418 = {n1841, 1'b1};
  /*# T80_MCode:565:33 */
  assign n2420 = n2416 ? 3'b011 : n2418;
  /*# T80_MCode:565:33 */
  assign n2423 = n2416 ? 1'b1 : 1'b0;
  /*# T80_MCode:561:25 */
  assign n2425 = n2412 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:574:42 */
  assign n2427 = n1841 == 2'b11;
  /*# T80_MCode:574:33 */
  assign n2429 = {n1841, 1'b0};
  /*# T80_MCode:574:33 */
  assign n2431 = n2427 ? 3'b111 : n2429;
  /*# T80_MCode:574:33 */
  assign n2434 = n2427 ? 1'b0 : 1'b0;
  /*# T80_MCode:571:25 */
  assign n2436 = n2412 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:558:25 */
  assign n2437 = {n2436, n2425, n2414};
  /*# T80_MCode:558:25 */
  always @*
    case (n2437)
      3'b100: n2441 = 4'b0111;
      3'b010: n2441 = 4'b0111;
      3'b001: n2441 = 4'b0000;
      default: n2441 = 4'b0000;
    endcase
  /*# T80_MCode:558:25 */
  always @*
    case (n2437)
      3'b100: n2445 = 1'b1;
      3'b010: n2445 = 1'b1;
      3'b001: n2445 = 1'b0;
      default: n2445 = 1'b0;
    endcase
  /*# T80_MCode:558:25 */
  always @*
    case (n2437)
      3'b100: n2447 = n2431;
      3'b010: n2447 = n2420;
      3'b001: n2447 = 3'b000;
      default: n2447 = 3'b000;
    endcase
  /*# T80_MCode:558:25 */
  always @*
    case (n2437)
      3'b100: n2449 = n2434;
      3'b010: n2449 = n2423;
      3'b001: n2449 = 1'b0;
      default: n2449 = 1'b0;
    endcase
  /*# T80_MCode:558:25 */
  always @*
    case (n2437)
      3'b100: n2453 = 3'b111;
      3'b010: n2453 = 3'b101;
      3'b001: n2453 = 3'b101;
      default: n2453 = 3'b111;
    endcase
  /*# T80_MCode:555:17 */
  assign n2455 = ir == 8'b11000001;
  /*# T80_MCode:555:32 */
  assign n2457 = ir == 8'b11010001;
  /*# T80_MCode:555:32 */
  assign n2458 = n2455 | n2457;
  /*# T80_MCode:555:43 */
  assign n2460 = ir == 8'b11100001;
  /*# T80_MCode:555:43 */
  assign n2461 = n2458 | n2460;
  /*# T80_MCode:555:54 */
  assign n2463 = ir == 8'b11110001;
  /*# T80_MCode:555:54 */
  assign n2464 = n2461 | n2463;
  /*# T80_MCode:584:17 */
  assign n2466 = ir == 8'b11101011;
  /*# T80_MCode:589:17 */
  assign n2468 = ir == 8'b00001000;
  /*# T80_MCode:615:17 */
  assign n2470 = ir == 8'b11011001;
  /*# T80_MCode:641:38 */
  assign n2471 = {28'b0, mcycle};  // uext
  /*# T80_MCode:642:33 */
  assign n2473 = n2471 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:644:33 */
  assign n2475 = n2471 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:650:33 */
  assign n2477 = n2471 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:655:33 */
  assign n2479 = n2471 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:661:33 */
  assign n2481 = n2471 == 31'b0000000000000000000000000000101;
  /*# T80_MCode:641:33 */
  assign n2482 = {n2481, n2479, n2477, n2475, n2473};
  /*# T80_MCode:641:33 */
  always @*
    case (n2482)
      5'b10000: n2485 = 3'b101;
      5'b01000: n2485 = n1846;
      5'b00100: n2485 = 3'b100;
      5'b00010: n2485 = n1846;
      5'b00001: n2485 = n1846;
      default: n2485 = n1846;
    endcase
  /*# T80_MCode:641:33 */
  always @*
    case (n2482)
      5'b10000: n2489 = 4'b1111;
      5'b01000: n2489 = 4'b0000;
      5'b00100: n2489 = 4'b0111;
      5'b00010: n2489 = 4'b0000;
      5'b00001: n2489 = 4'b0000;
      default: n2489 = 4'b0000;
    endcase
  /*# T80_MCode:641:33 */
  always @*
    case (n2482)
      5'b10000: n2493 = 1'b0;
      5'b01000: n2493 = 1'b1;
      5'b00100: n2493 = 1'b0;
      5'b00010: n2493 = 1'b1;
      5'b00001: n2493 = 1'b0;
      default: n2493 = 1'b0;
    endcase
  /*# T80_MCode:641:33 */
  always @*
    case (n2482)
      5'b10000: n2497 = 4'b0000;
      5'b01000: n2497 = 4'b0100;
      5'b00100: n2497 = 4'b0000;
      5'b00010: n2497 = 4'b0101;
      5'b00001: n2497 = 4'b0000;
      default: n2497 = 4'b0000;
    endcase
  /*# T80_MCode:641:33 */
  always @*
    case (n2482)
      5'b10000: n2501 = 4'b0000;
      5'b01000: n2501 = 4'b0100;
      5'b00100: n2501 = 4'b0000;
      5'b00010: n2501 = 4'b0101;
      5'b00001: n2501 = 4'b0000;
      default: n2501 = 4'b0000;
    endcase
  /*# T80_MCode:641:33 */
  always @*
    case (n2482)
      5'b10000: n2507 = 3'b111;
      5'b01000: n2507 = 3'b101;
      5'b00100: n2507 = 3'b101;
      5'b00010: n2507 = 3'b101;
      5'b00001: n2507 = 3'b101;
      default: n2507 = 3'b111;
    endcase
  /*# T80_MCode:641:33 */
  always @*
    case (n2482)
      5'b10000: n2510 = 1'b0;
      5'b01000: n2510 = 1'b0;
      5'b00100: n2510 = 1'b0;
      5'b00010: n2510 = 1'b1;
      5'b00001: n2510 = 1'b0;
      default: n2510 = 1'b0;
    endcase
  /*# T80_MCode:641:33 */
  always @*
    case (n2482)
      5'b10000: n2513 = 1'b0;
      5'b01000: n2513 = 1'b1;
      5'b00100: n2513 = 1'b0;
      5'b00010: n2513 = 1'b0;
      5'b00001: n2513 = 1'b0;
      default: n2513 = 1'b0;
    endcase
  /*# T80_MCode:641:33 */
  always @*
    case (n2482)
      5'b10000: n2517 = 1'b1;
      5'b01000: n2517 = 1'b0;
      5'b00100: n2517 = 1'b1;
      5'b00010: n2517 = 1'b0;
      5'b00001: n2517 = 1'b0;
      default: n2517 = 1'b0;
    endcase
  /*# T80_MCode:637:17 */
  assign n2519 = ir == 8'b11100011;
  /*# T80_MCode:670:17 */
  assign n2522 = ir == 8'b10000000;
  /*# T80_MCode:670:32 */
  assign n2524 = ir == 8'b10000001;
  /*# T80_MCode:670:32 */
  assign n2525 = n2522 | n2524;
  /*# T80_MCode:670:43 */
  assign n2527 = ir == 8'b10000010;
  /*# T80_MCode:670:43 */
  assign n2528 = n2525 | n2527;
  /*# T80_MCode:670:54 */
  assign n2530 = ir == 8'b10000011;
  /*# T80_MCode:670:54 */
  assign n2531 = n2528 | n2530;
  /*# T80_MCode:670:65 */
  assign n2533 = ir == 8'b10000100;
  /*# T80_MCode:670:65 */
  assign n2534 = n2531 | n2533;
  /*# T80_MCode:670:76 */
  assign n2536 = ir == 8'b10000101;
  /*# T80_MCode:670:76 */
  assign n2537 = n2534 | n2536;
  /*# T80_MCode:670:87 */
  assign n2539 = ir == 8'b10000111;
  /*# T80_MCode:670:87 */
  assign n2540 = n2537 | n2539;
  /*# T80_MCode:671:25 */
  assign n2542 = ir == 8'b10001000;
  /*# T80_MCode:671:25 */
  assign n2543 = n2540 | n2542;
  /*# T80_MCode:671:36 */
  assign n2545 = ir == 8'b10001001;
  /*# T80_MCode:671:36 */
  assign n2546 = n2543 | n2545;
  /*# T80_MCode:671:47 */
  assign n2548 = ir == 8'b10001010;
  /*# T80_MCode:671:47 */
  assign n2549 = n2546 | n2548;
  /*# T80_MCode:671:58 */
  assign n2551 = ir == 8'b10001011;
  /*# T80_MCode:671:58 */
  assign n2552 = n2549 | n2551;
  /*# T80_MCode:671:69 */
  assign n2554 = ir == 8'b10001100;
  /*# T80_MCode:671:69 */
  assign n2555 = n2552 | n2554;
  /*# T80_MCode:671:80 */
  assign n2557 = ir == 8'b10001101;
  /*# T80_MCode:671:80 */
  assign n2558 = n2555 | n2557;
  /*# T80_MCode:671:91 */
  assign n2560 = ir == 8'b10001111;
  /*# T80_MCode:671:91 */
  assign n2561 = n2558 | n2560;
  /*# T80_MCode:672:25 */
  assign n2563 = ir == 8'b10010000;
  /*# T80_MCode:672:25 */
  assign n2564 = n2561 | n2563;
  /*# T80_MCode:672:36 */
  assign n2566 = ir == 8'b10010001;
  /*# T80_MCode:672:36 */
  assign n2567 = n2564 | n2566;
  /*# T80_MCode:672:47 */
  assign n2569 = ir == 8'b10010010;
  /*# T80_MCode:672:47 */
  assign n2570 = n2567 | n2569;
  /*# T80_MCode:672:58 */
  assign n2572 = ir == 8'b10010011;
  /*# T80_MCode:672:58 */
  assign n2573 = n2570 | n2572;
  /*# T80_MCode:672:69 */
  assign n2575 = ir == 8'b10010100;
  /*# T80_MCode:672:69 */
  assign n2576 = n2573 | n2575;
  /*# T80_MCode:672:80 */
  assign n2578 = ir == 8'b10010101;
  /*# T80_MCode:672:80 */
  assign n2579 = n2576 | n2578;
  /*# T80_MCode:672:91 */
  assign n2581 = ir == 8'b10010111;
  /*# T80_MCode:672:91 */
  assign n2582 = n2579 | n2581;
  /*# T80_MCode:673:25 */
  assign n2584 = ir == 8'b10011000;
  /*# T80_MCode:673:25 */
  assign n2585 = n2582 | n2584;
  /*# T80_MCode:673:36 */
  assign n2587 = ir == 8'b10011001;
  /*# T80_MCode:673:36 */
  assign n2588 = n2585 | n2587;
  /*# T80_MCode:673:47 */
  assign n2590 = ir == 8'b10011010;
  /*# T80_MCode:673:47 */
  assign n2591 = n2588 | n2590;
  /*# T80_MCode:673:58 */
  assign n2593 = ir == 8'b10011011;
  /*# T80_MCode:673:58 */
  assign n2594 = n2591 | n2593;
  /*# T80_MCode:673:69 */
  assign n2596 = ir == 8'b10011100;
  /*# T80_MCode:673:69 */
  assign n2597 = n2594 | n2596;
  /*# T80_MCode:673:80 */
  assign n2599 = ir == 8'b10011101;
  /*# T80_MCode:673:80 */
  assign n2600 = n2597 | n2599;
  /*# T80_MCode:673:91 */
  assign n2602 = ir == 8'b10011111;
  /*# T80_MCode:673:91 */
  assign n2603 = n2600 | n2602;
  /*# T80_MCode:674:25 */
  assign n2605 = ir == 8'b10100000;
  /*# T80_MCode:674:25 */
  assign n2606 = n2603 | n2605;
  /*# T80_MCode:674:36 */
  assign n2608 = ir == 8'b10100001;
  /*# T80_MCode:674:36 */
  assign n2609 = n2606 | n2608;
  /*# T80_MCode:674:47 */
  assign n2611 = ir == 8'b10100010;
  /*# T80_MCode:674:47 */
  assign n2612 = n2609 | n2611;
  /*# T80_MCode:674:58 */
  assign n2614 = ir == 8'b10100011;
  /*# T80_MCode:674:58 */
  assign n2615 = n2612 | n2614;
  /*# T80_MCode:674:69 */
  assign n2617 = ir == 8'b10100100;
  /*# T80_MCode:674:69 */
  assign n2618 = n2615 | n2617;
  /*# T80_MCode:674:80 */
  assign n2620 = ir == 8'b10100101;
  /*# T80_MCode:674:80 */
  assign n2621 = n2618 | n2620;
  /*# T80_MCode:674:91 */
  assign n2623 = ir == 8'b10100111;
  /*# T80_MCode:674:91 */
  assign n2624 = n2621 | n2623;
  /*# T80_MCode:675:25 */
  assign n2626 = ir == 8'b10101000;
  /*# T80_MCode:675:25 */
  assign n2627 = n2624 | n2626;
  /*# T80_MCode:675:36 */
  assign n2629 = ir == 8'b10101001;
  /*# T80_MCode:675:36 */
  assign n2630 = n2627 | n2629;
  /*# T80_MCode:675:47 */
  assign n2632 = ir == 8'b10101010;
  /*# T80_MCode:675:47 */
  assign n2633 = n2630 | n2632;
  /*# T80_MCode:675:58 */
  assign n2635 = ir == 8'b10101011;
  /*# T80_MCode:675:58 */
  assign n2636 = n2633 | n2635;
  /*# T80_MCode:675:69 */
  assign n2638 = ir == 8'b10101100;
  /*# T80_MCode:675:69 */
  assign n2639 = n2636 | n2638;
  /*# T80_MCode:675:80 */
  assign n2641 = ir == 8'b10101101;
  /*# T80_MCode:675:80 */
  assign n2642 = n2639 | n2641;
  /*# T80_MCode:675:91 */
  assign n2644 = ir == 8'b10101111;
  /*# T80_MCode:675:91 */
  assign n2645 = n2642 | n2644;
  /*# T80_MCode:676:25 */
  assign n2647 = ir == 8'b10110000;
  /*# T80_MCode:676:25 */
  assign n2648 = n2645 | n2647;
  /*# T80_MCode:676:36 */
  assign n2650 = ir == 8'b10110001;
  /*# T80_MCode:676:36 */
  assign n2651 = n2648 | n2650;
  /*# T80_MCode:676:47 */
  assign n2653 = ir == 8'b10110010;
  /*# T80_MCode:676:47 */
  assign n2654 = n2651 | n2653;
  /*# T80_MCode:676:58 */
  assign n2656 = ir == 8'b10110011;
  /*# T80_MCode:676:58 */
  assign n2657 = n2654 | n2656;
  /*# T80_MCode:676:69 */
  assign n2659 = ir == 8'b10110100;
  /*# T80_MCode:676:69 */
  assign n2660 = n2657 | n2659;
  /*# T80_MCode:676:80 */
  assign n2662 = ir == 8'b10110101;
  /*# T80_MCode:676:80 */
  assign n2663 = n2660 | n2662;
  /*# T80_MCode:676:91 */
  assign n2665 = ir == 8'b10110111;
  /*# T80_MCode:676:91 */
  assign n2666 = n2663 | n2665;
  /*# T80_MCode:677:25 */
  assign n2668 = ir == 8'b10111000;
  /*# T80_MCode:677:25 */
  assign n2669 = n2666 | n2668;
  /*# T80_MCode:677:36 */
  assign n2671 = ir == 8'b10111001;
  /*# T80_MCode:677:36 */
  assign n2672 = n2669 | n2671;
  /*# T80_MCode:677:47 */
  assign n2674 = ir == 8'b10111010;
  /*# T80_MCode:677:47 */
  assign n2675 = n2672 | n2674;
  /*# T80_MCode:677:58 */
  assign n2677 = ir == 8'b10111011;
  /*# T80_MCode:677:58 */
  assign n2678 = n2675 | n2677;
  /*# T80_MCode:677:69 */
  assign n2680 = ir == 8'b10111100;
  /*# T80_MCode:677:69 */
  assign n2681 = n2678 | n2680;
  /*# T80_MCode:677:80 */
  assign n2683 = ir == 8'b10111101;
  /*# T80_MCode:677:80 */
  assign n2684 = n2681 | n2683;
  /*# T80_MCode:677:91 */
  assign n2686 = ir == 8'b10111111;
  /*# T80_MCode:677:91 */
  assign n2687 = n2684 | n2686;
  /*# T80_MCode:700:30 */
  assign n2688 = {28'b0, mcycle};  // uext
  /*# T80_MCode:701:25 */
  assign n2690 = n2688 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:703:25 */
  assign n2693 = n2688 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:700:25 */
  assign n2694 = {n2693, n2690};
  /*# T80_MCode:700:25 */
  always @*
    case (n2694)
      2'b10: n2697 = 1'b1;
      2'b01: n2697 = 1'b0;
      default: n2697 = 1'b0;
    endcase
  /*# T80_MCode:700:25 */
  always @*
    case (n2694)
      2'b10: n2699 = 3'b111;
      2'b01: n2699 = 3'b000;
      default: n2699 = 3'b000;
    endcase
  /*# T80_MCode:700:25 */
  always @*
    case (n2694)
      2'b10: n2701 = n1840;
      2'b01: n2701 = 3'b000;
      default: n2701 = 3'b000;
    endcase
  /*# T80_MCode:700:25 */
  always @*
    case (n2694)
      2'b10: n2704 = 1'b1;
      2'b01: n2704 = 1'b0;
      default: n2704 = 1'b0;
    endcase
  /*# T80_MCode:700:25 */
  always @*
    case (n2694)
      2'b10: n2707 = 3'b111;
      2'b01: n2707 = 3'b010;
      default: n2707 = 3'b111;
    endcase
  /*# T80_MCode:690:17 */
  assign n2709 = ir == 8'b10000110;
  /*# T80_MCode:690:32 */
  assign n2711 = ir == 8'b10001110;
  /*# T80_MCode:690:32 */
  assign n2712 = n2709 | n2711;
  /*# T80_MCode:690:43 */
  assign n2714 = ir == 8'b10010110;
  /*# T80_MCode:690:43 */
  assign n2715 = n2712 | n2714;
  /*# T80_MCode:690:54 */
  assign n2717 = ir == 8'b10011110;
  /*# T80_MCode:690:54 */
  assign n2718 = n2715 | n2717;
  /*# T80_MCode:690:65 */
  assign n2720 = ir == 8'b10100110;
  /*# T80_MCode:690:65 */
  assign n2721 = n2718 | n2720;
  /*# T80_MCode:690:76 */
  assign n2723 = ir == 8'b10101110;
  /*# T80_MCode:690:76 */
  assign n2724 = n2721 | n2723;
  /*# T80_MCode:690:87 */
  assign n2726 = ir == 8'b10110110;
  /*# T80_MCode:690:87 */
  assign n2727 = n2724 | n2726;
  /*# T80_MCode:690:98 */
  assign n2729 = ir == 8'b10111110;
  /*# T80_MCode:690:98 */
  assign n2730 = n2727 | n2729;
  /*# T80_MCode:720:35 */
  assign n2732 = mcycle == 3'b010;
  /*# T80_MCode:720:25 */
  assign n2736 = n2732 ? 1'b1 : 1'b0;
  /*# T80_MCode:720:25 */
  assign n2739 = n2732 ? 1'b1 : 1'b0;
  /*# T80_MCode:720:25 */
  assign n2741 = n2732 ? 3'b111 : 3'b000;
  /*# T80_MCode:720:25 */
  assign n2743 = n2732 ? n1840 : 3'b000;
  /*# T80_MCode:720:25 */
  assign n2746 = n2732 ? 1'b1 : 1'b0;
  /*# T80_MCode:710:17 */
  assign n2748 = ir == 8'b11000110;
  /*# T80_MCode:710:32 */
  assign n2750 = ir == 8'b11001110;
  /*# T80_MCode:710:32 */
  assign n2751 = n2748 | n2750;
  /*# T80_MCode:710:43 */
  assign n2753 = ir == 8'b11010110;
  /*# T80_MCode:710:43 */
  assign n2754 = n2751 | n2753;
  /*# T80_MCode:710:54 */
  assign n2756 = ir == 8'b11011110;
  /*# T80_MCode:710:54 */
  assign n2757 = n2754 | n2756;
  /*# T80_MCode:710:65 */
  assign n2759 = ir == 8'b11100110;
  /*# T80_MCode:710:65 */
  assign n2760 = n2757 | n2759;
  /*# T80_MCode:710:76 */
  assign n2762 = ir == 8'b11101110;
  /*# T80_MCode:710:76 */
  assign n2763 = n2760 | n2762;
  /*# T80_MCode:710:87 */
  assign n2765 = ir == 8'b11110110;
  /*# T80_MCode:710:87 */
  assign n2766 = n2763 | n2765;
  /*# T80_MCode:710:98 */
  assign n2768 = ir == 8'b11111110;
  /*# T80_MCode:710:98 */
  assign n2769 = n2766 | n2768;
  /*# T80_MCode:727:17 */
  assign n2771 = ir == 8'b00000100;
  /*# T80_MCode:727:32 */
  assign n2773 = ir == 8'b00001100;
  /*# T80_MCode:727:32 */
  assign n2774 = n2771 | n2773;
  /*# T80_MCode:727:43 */
  assign n2776 = ir == 8'b00010100;
  /*# T80_MCode:727:43 */
  assign n2777 = n2774 | n2776;
  /*# T80_MCode:727:54 */
  assign n2779 = ir == 8'b00011100;
  /*# T80_MCode:727:54 */
  assign n2780 = n2777 | n2779;
  /*# T80_MCode:727:65 */
  assign n2782 = ir == 8'b00100100;
  /*# T80_MCode:727:65 */
  assign n2783 = n2780 | n2782;
  /*# T80_MCode:727:76 */
  assign n2785 = ir == 8'b00101100;
  /*# T80_MCode:727:76 */
  assign n2786 = n2783 | n2785;
  /*# T80_MCode:727:87 */
  assign n2788 = ir == 8'b00111100;
  /*# T80_MCode:727:87 */
  assign n2789 = n2786 | n2788;
  /*# T80_MCode:738:30 */
  assign n2790 = {28'b0, mcycle};  // uext
  /*# T80_MCode:739:25 */
  assign n2792 = n2790 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:741:25 */
  assign n2794 = n2790 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:750:25 */
  assign n2796 = n2790 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:738:25 */
  assign n2797 = {n2796, n2794, n2792};
  /*# T80_MCode:738:25 */
  always @*
    case (n2797)
      3'b100: n2799 = n1846;
      3'b010: n2799 = 3'b100;
      3'b001: n2799 = n1846;
      default: n2799 = n1846;
    endcase
  /*# T80_MCode:738:25 */
  always @*
    case (n2797)
      3'b100: n2802 = 1'b0;
      3'b010: n2802 = 1'b1;
      3'b001: n2802 = 1'b0;
      default: n2802 = 1'b0;
    endcase
  /*# T80_MCode:738:25 */
  always @*
    case (n2797)
      3'b100: n2804 = 3'b000;
      3'b010: n2804 = n1839;
      3'b001: n2804 = 3'b000;
      default: n2804 = 3'b000;
    endcase
  /*# T80_MCode:738:25 */
  always @*
    case (n2797)
      3'b100: n2807 = 4'b0000;
      3'b010: n2807 = 4'b1010;
      3'b001: n2807 = 4'b0000;
      default: n2807 = 4'b0000;
    endcase
  /*# T80_MCode:738:25 */
  always @*
    case (n2797)
      3'b100: n2809 = n1849;
      3'b010: n2809 = 4'b0000;
      3'b001: n2809 = n1849;
      default: n2809 = n1849;
    endcase
  /*# T80_MCode:738:25 */
  always @*
    case (n2797)
      3'b100: n2812 = 1'b0;
      3'b010: n2812 = 1'b1;
      3'b001: n2812 = 1'b0;
      default: n2812 = 1'b0;
    endcase
  /*# T80_MCode:738:25 */
  always @*
    case (n2797)
      3'b100: n2815 = 1'b0;
      3'b010: n2815 = 1'b1;
      3'b001: n2815 = 1'b0;
      default: n2815 = 1'b0;
    endcase
  /*# T80_MCode:738:25 */
  always @*
    case (n2797)
      3'b100: n2819 = 3'b111;
      3'b010: n2819 = 3'b010;
      3'b001: n2819 = 3'b010;
      default: n2819 = 3'b111;
    endcase
  /*# T80_MCode:738:25 */
  always @*
    case (n2797)
      3'b100: n2822 = 1'b1;
      3'b010: n2822 = 1'b0;
      3'b001: n2822 = 1'b0;
      default: n2822 = 1'b0;
    endcase
  /*# T80_MCode:735:17 */
  assign n2824 = ir == 8'b00110100;
  /*# T80_MCode:754:17 */
  assign n2826 = ir == 8'b00000101;
  /*# T80_MCode:754:32 */
  assign n2828 = ir == 8'b00001101;
  /*# T80_MCode:754:32 */
  assign n2829 = n2826 | n2828;
  /*# T80_MCode:754:43 */
  assign n2831 = ir == 8'b00010101;
  /*# T80_MCode:754:43 */
  assign n2832 = n2829 | n2831;
  /*# T80_MCode:754:54 */
  assign n2834 = ir == 8'b00011101;
  /*# T80_MCode:754:54 */
  assign n2835 = n2832 | n2834;
  /*# T80_MCode:754:65 */
  assign n2837 = ir == 8'b00100101;
  /*# T80_MCode:754:65 */
  assign n2838 = n2835 | n2837;
  /*# T80_MCode:754:76 */
  assign n2840 = ir == 8'b00101101;
  /*# T80_MCode:754:76 */
  assign n2841 = n2838 | n2840;
  /*# T80_MCode:754:87 */
  assign n2843 = ir == 8'b00111101;
  /*# T80_MCode:754:87 */
  assign n2844 = n2841 | n2843;
  /*# T80_MCode:765:30 */
  assign n2845 = {28'b0, mcycle};  // uext
  /*# T80_MCode:766:25 */
  assign n2847 = n2845 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:768:25 */
  assign n2849 = n2845 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:777:25 */
  assign n2851 = n2845 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:765:25 */
  assign n2852 = {n2851, n2849, n2847};
  /*# T80_MCode:765:25 */
  always @*
    case (n2852)
      3'b100: n2854 = n1846;
      3'b010: n2854 = 3'b100;
      3'b001: n2854 = n1846;
      default: n2854 = n1846;
    endcase
  /*# T80_MCode:765:25 */
  always @*
    case (n2852)
      3'b100: n2857 = 1'b0;
      3'b010: n2857 = 1'b1;
      3'b001: n2857 = 1'b0;
      default: n2857 = 1'b0;
    endcase
  /*# T80_MCode:765:25 */
  always @*
    case (n2852)
      3'b100: n2859 = 3'b000;
      3'b010: n2859 = n1839;
      3'b001: n2859 = 3'b000;
      default: n2859 = 3'b000;
    endcase
  /*# T80_MCode:765:25 */
  always @*
    case (n2852)
      3'b100: n2862 = 4'b0000;
      3'b010: n2862 = 4'b1010;
      3'b001: n2862 = 4'b0000;
      default: n2862 = 4'b0000;
    endcase
  /*# T80_MCode:765:25 */
  always @*
    case (n2852)
      3'b100: n2864 = n1849;
      3'b010: n2864 = 4'b0010;
      3'b001: n2864 = n1849;
      default: n2864 = n1849;
    endcase
  /*# T80_MCode:765:25 */
  always @*
    case (n2852)
      3'b100: n2867 = 1'b0;
      3'b010: n2867 = 1'b1;
      3'b001: n2867 = 1'b0;
      default: n2867 = 1'b0;
    endcase
  /*# T80_MCode:765:25 */
  always @*
    case (n2852)
      3'b100: n2870 = 1'b0;
      3'b010: n2870 = 1'b1;
      3'b001: n2870 = 1'b0;
      default: n2870 = 1'b0;
    endcase
  /*# T80_MCode:765:25 */
  always @*
    case (n2852)
      3'b100: n2874 = 3'b111;
      3'b010: n2874 = 3'b010;
      3'b001: n2874 = 3'b010;
      default: n2874 = 3'b111;
    endcase
  /*# T80_MCode:765:25 */
  always @*
    case (n2852)
      3'b100: n2877 = 1'b1;
      3'b010: n2877 = 1'b0;
      3'b001: n2877 = 1'b0;
      default: n2877 = 1'b0;
    endcase
  /*# T80_MCode:762:17 */
  assign n2879 = ir == 8'b00110101;
  /*# T80_MCode:783:17 */
  assign n2882 = ir == 8'b00100111;
  /*# T80_MCode:789:17 */
  assign n2884 = ir == 8'b00101111;
  /*# T80_MCode:792:17 */
  assign n2886 = ir == 8'b00111111;
  /*# T80_MCode:795:17 */
  assign n2888 = ir == 8'b00110111;
  /*# T80_MCode:802:38 */
  assign n2889 = {28'b0, mcycle};  // uext
  /*# T80_MCode:803:33 */
  assign n2891 = n2889 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:808:33 */
  assign n2893 = n2889 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:813:33 */
  assign n2895 = n2889 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:802:33 */
  assign n2896 = {n2895, n2893, n2891};
  /*# T80_MCode:802:33 */
  always @*
    case (n2896)
      3'b100: n2898 = n1846;
      3'b010: n2898 = n1846;
      3'b001: n2898 = 3'b101;
      default: n2898 = n1846;
    endcase
  /*# T80_MCode:802:33 */
  always @*
    case (n2896)
      3'b100: n2902 = 4'b0000;
      3'b010: n2902 = 4'b1111;
      3'b001: n2902 = 4'b1111;
      default: n2902 = 4'b0000;
    endcase
  /*# T80_MCode:802:33 */
  always @*
    case (n2896)
      3'b100: n2906 = 4'b0000;
      3'b010: n2906 = 4'b1100;
      3'b001: n2906 = 4'b1101;
      default: n2906 = 4'b0000;
    endcase
  /*# T80_MCode:802:33 */
  always @*
    case (n2896)
      3'b100: n2910 = 3'b111;
      3'b010: n2910 = 3'b101;
      3'b001: n2910 = 3'b101;
      default: n2910 = 3'b111;
    endcase
  /*# T80_MCode:802:33 */
  always @*
    case (n2896)
      3'b100: n2914 = 1'b1;
      3'b010: n2914 = 1'b1;
      3'b001: n2914 = 1'b0;
      default: n2914 = 1'b0;
    endcase
  /*# T80_MCode:820:38 */
  assign n2915 = {28'b0, mcycle};  // uext
  /*# T80_MCode:821:33 */
  assign n2917 = n2915 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:827:33 */
  assign n2919 = n2915 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:833:33 */
  assign n2921 = n2915 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:836:33 */
  assign n2923 = n2915 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:839:33 */
  assign n2925 = n2915 == 31'b0000000000000000000000000000101;
  /*# T80_MCode:820:33 */
  assign n2926 = {n2925, n2923, n2921, n2919, n2917};
  /*# T80_MCode:820:33 */
  always @*
    case (n2926)
      5'b10000: n2928 = n1846;
      5'b01000: n2928 = n1846;
      5'b00100: n2928 = n1846;
      5'b00010: n2928 = n1846;
      5'b00001: n2928 = 3'b101;
      default: n2928 = n1846;
    endcase
  /*# T80_MCode:820:33 */
  always @*
    case (n2926)
      5'b10000: n2931 = 1'b0;
      5'b01000: n2931 = 1'b1;
      5'b00100: n2931 = 1'b0;
      5'b00010: n2931 = 1'b0;
      5'b00001: n2931 = 1'b0;
      default: n2931 = 1'b0;
    endcase
  /*# T80_MCode:820:33 */
  always @*
    case (n2926)
      5'b10000: n2935 = 4'b0000;
      5'b01000: n2935 = 4'b0000;
      5'b00100: n2935 = 4'b0000;
      5'b00010: n2935 = 4'b1111;
      5'b00001: n2935 = 4'b1111;
      default: n2935 = 4'b0000;
    endcase
  /*# T80_MCode:820:33 */
  always @*
    case (n2926)
      5'b10000: n2939 = 4'b0000;
      5'b01000: n2939 = 4'b0000;
      5'b00100: n2939 = 4'b0000;
      5'b00010: n2939 = 4'b1100;
      5'b00001: n2939 = 4'b1101;
      default: n2939 = 4'b0000;
    endcase
  /*# T80_MCode:820:33 */
  always @*
    case (n2926)
      5'b10000: n2943 = 3'b111;
      5'b01000: n2943 = 3'b111;
      5'b00100: n2943 = 3'b111;
      5'b00010: n2943 = 3'b101;
      5'b00001: n2943 = 3'b101;
      default: n2943 = 3'b111;
    endcase
  /*# T80_MCode:820:33 */
  always @*
    case (n2926)
      5'b10000: n2946 = 1'b1;
      5'b01000: n2946 = 1'b0;
      5'b00100: n2946 = 1'b0;
      5'b00010: n2946 = 1'b0;
      5'b00001: n2946 = 1'b0;
      default: n2946 = 1'b0;
    endcase
  /*# T80_MCode:820:33 */
  always @*
    case (n2926)
      5'b10000: n2950 = 1'b0;
      5'b01000: n2950 = 1'b1;
      5'b00100: n2950 = 1'b0;
      5'b00010: n2950 = 1'b0;
      5'b00001: n2950 = 1'b1;
      default: n2950 = 1'b0;
    endcase
  /*# T80_MCode:820:33 */
  always @*
    case (n2926)
      5'b10000: n2954 = 1'b0;
      5'b01000: n2954 = 1'b0;
      5'b00100: n2954 = 1'b1;
      5'b00010: n2954 = 1'b1;
      5'b00001: n2954 = 1'b0;
      default: n2954 = 1'b0;
    endcase
  /*# T80_MCode:817:25 */
  assign n2957 = intcycle ? 3'b101 : 3'b001;
  /*# T80_MCode:817:25 */
  assign n2958 = intcycle ? n2928 : n1846;
  /*# T80_MCode:817:25 */
  assign n2960 = intcycle ? n2931 : 1'b0;
  /*# T80_MCode:817:25 */
  assign n2962 = intcycle ? n2935 : 4'b0000;
  /*# T80_MCode:817:25 */
  assign n2964 = intcycle ? n2939 : 4'b0000;
  /*# T80_MCode:817:25 */
  assign n2966 = intcycle ? n2943 : 3'b111;
  /*# T80_MCode:817:25 */
  assign n2968 = intcycle ? n2946 : 1'b0;
  /*# T80_MCode:817:25 */
  assign n2970 = intcycle ? n2950 : 1'b0;
  /*# T80_MCode:817:25 */
  assign n2972 = intcycle ? n2954 : 1'b0;
  /*# T80_MCode:799:25 */
  assign n2974 = nmicycle ? 3'b011 : n2957;
  /*# T80_MCode:799:25 */
  assign n2975 = nmicycle ? n2898 : n2958;
  /*# T80_MCode:799:25 */
  assign n2977 = nmicycle ? 1'b0 : n2960;
  /*# T80_MCode:799:25 */
  assign n2978 = nmicycle ? n2902 : n2962;
  /*# T80_MCode:799:25 */
  assign n2979 = nmicycle ? n2906 : n2964;
  /*# T80_MCode:799:25 */
  assign n2980 = nmicycle ? n2910 : n2966;
  /*# T80_MCode:799:25 */
  assign n2982 = nmicycle ? 1'b0 : n2968;
  /*# T80_MCode:799:25 */
  assign n2984 = nmicycle ? 1'b0 : n2970;
  /*# T80_MCode:799:25 */
  assign n2985 = nmicycle ? n2914 : n2972;
  /*# T80_MCode:798:17 */
  assign n2987 = ir == 8'b00000000;
  /*# T80_MCode:846:17 */
  assign n2989 = ir == 8'b01110110;
  /*# T80_MCode:849:17 */
  assign n2991 = ir == 8'b11110011;
  /*# T80_MCode:852:17 */
  assign n2993 = ir == 8'b11111011;
  /*# T80_MCode:860:30 */
  assign n2994 = {28'b0, mcycle};  // uext
  /*# T80_MCode:867:60 */
  assign n2996 = ir[5:4]; // extract
  /*# T80_MCode:867:38 */
  assign n2997 = {29'b0, n2996};  // uext
  /*# T80_MCode:869:70 */
  assign n2998 = ir[5:4]; // extract
  /*# T80_MCode:868:33 */
  assign n3001 = n2997 == 31'b0000000000000000000000000000000;
  /*# T80_MCode:868:39 */
  assign n3003 = n2997 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:868:39 */
  assign n3004 = n3001 | n3003;
  /*# T80_MCode:868:41 */
  assign n3006 = n2997 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:868:41 */
  assign n3007 = n3004 | n3006;
  /*# T80_MCode:867:33 */
  always @*
    case (n3007)
      1'b1: n3009 = 1'b1;
      default: n3009 = 1'b0;
    endcase
  /*# T80_MCode:867:33 */
  always @*
    case (n3007)
      1'b1: n3011 = n2998;
      default: n3011 = 2'b00;
    endcase
  /*# T80_MCode:867:33 */
  always @*
    case (n3007)
      1'b1: n3014 = 1'b0;
      default: n3014 = 1'b1;
    endcase
  /*# T80_MCode:861:25 */
  assign n3016 = n2994 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:883:60 */
  assign n3018 = ir[5:4]; // extract
  /*# T80_MCode:883:38 */
  assign n3019 = {29'b0, n3018};  // uext
  /*# T80_MCode:885:70 */
  assign n3020 = ir[5:4]; // extract
  /*# T80_MCode:884:33 */
  assign n3022 = n3019 == 31'b0000000000000000000000000000000;
  /*# T80_MCode:884:39 */
  assign n3024 = n3019 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:884:39 */
  assign n3025 = n3022 | n3024;
  /*# T80_MCode:884:41 */
  assign n3027 = n3019 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:884:41 */
  assign n3028 = n3025 | n3027;
  /*# T80_MCode:883:33 */
  always @*
    case (n3028)
      1'b1: n3031 = 1'b0;
      default: n3031 = 1'b1;
    endcase
  /*# T80_MCode:883:33 */
  always @*
    case (n3028)
      1'b1: n3033 = n3020;
      default: n3033 = 2'b00;
    endcase
  /*# T80_MCode:883:33 */
  always @*
    case (n3028)
      1'b1: n3036 = 1'b0;
      default: n3036 = 1'b1;
    endcase
  /*# T80_MCode:877:25 */
  assign n3038 = n2994 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:860:25 */
  assign n3039 = {n3038, n3016};
  /*# T80_MCode:860:25 */
  always @*
    case (n3039)
      2'b10: n3041 = n1846;
      2'b01: n3041 = 3'b100;
      default: n3041 = n1846;
    endcase
  /*# T80_MCode:860:25 */
  always @*
    case (n3039)
      2'b10: n3045 = 1'b1;
      2'b01: n3045 = 1'b1;
      default: n3045 = 1'b0;
    endcase
  /*# T80_MCode:860:25 */
  always @*
    case (n3039)
      2'b10: n3047 = 3'b100;
      2'b01: n3047 = 3'b101;
      default: n3047 = 3'b000;
    endcase
  /*# T80_MCode:860:25 */
  always @*
    case (n3039)
      2'b10: n3049 = n3031;
      2'b01: n3049 = n3009;
      default: n3049 = 1'b0;
    endcase
  /*# T80_MCode:860:25 */
  always @*
    case (n3039)
      2'b10: n3051 = n3033;
      2'b01: n3051 = n3011;
      default: n3051 = 2'b00;
    endcase
  /*# T80_MCode:860:25 */
  always @*
    case (n3039)
      2'b10: n3053 = n3036;
      2'b01: n3053 = n3014;
      default: n3053 = 1'b0;
    endcase
  /*# T80_MCode:860:25 */
  always @*
    case (n3039)
      2'b10: n3056 = 4'b0001;
      2'b01: n3056 = 4'b0000;
      default: n3056 = n1849;
    endcase
  /*# T80_MCode:860:25 */
  always @*
    case (n3039)
      2'b10: n3060 = 1'b1;
      2'b01: n3060 = 1'b1;
      default: n3060 = 1'b0;
    endcase
  /*# T80_MCode:860:25 */
  always @*
    case (n3039)
      2'b10: n3064 = 1'b1;
      2'b01: n3064 = 1'b1;
      default: n3064 = 1'b0;
    endcase
  /*# T80_MCode:860:25 */
  always @*
    case (n3039)
      2'b10: n3067 = 2'b00;
      2'b01: n3067 = 2'b11;
      default: n3067 = 2'b00;
    endcase
  /*# T80_MCode:860:25 */
  always @*
    case (n3039)
      2'b10: n3071 = 1'b1;
      2'b01: n3071 = 1'b1;
      default: n3071 = 1'b0;
    endcase
  /*# T80_MCode:857:17 */
  assign n3073 = ir == 8'b00001001;
  /*# T80_MCode:857:32 */
  assign n3075 = ir == 8'b00011001;
  /*# T80_MCode:857:32 */
  assign n3076 = n3073 | n3075;
  /*# T80_MCode:857:43 */
  assign n3078 = ir == 8'b00101001;
  /*# T80_MCode:857:43 */
  assign n3079 = n3076 | n3078;
  /*# T80_MCode:857:54 */
  assign n3081 = ir == 8'b00111001;
  /*# T80_MCode:857:54 */
  assign n3082 = n3079 | n3081;
  /*# T80_MCode:892:17 */
  assign n3085 = ir == 8'b00000011;
  /*# T80_MCode:892:32 */
  assign n3087 = ir == 8'b00010011;
  /*# T80_MCode:892:32 */
  assign n3088 = n3085 | n3087;
  /*# T80_MCode:892:43 */
  assign n3090 = ir == 8'b00100011;
  /*# T80_MCode:892:43 */
  assign n3091 = n3088 | n3090;
  /*# T80_MCode:892:54 */
  assign n3093 = ir == 8'b00110011;
  /*# T80_MCode:892:54 */
  assign n3094 = n3091 | n3093;
  /*# T80_MCode:897:17 */
  assign n3097 = ir == 8'b00001011;
  /*# T80_MCode:897:32 */
  assign n3099 = ir == 8'b00011011;
  /*# T80_MCode:897:32 */
  assign n3100 = n3097 | n3099;
  /*# T80_MCode:897:43 */
  assign n3102 = ir == 8'b00101011;
  /*# T80_MCode:897:43 */
  assign n3103 = n3100 | n3102;
  /*# T80_MCode:897:54 */
  assign n3105 = ir == 8'b00111011;
  /*# T80_MCode:897:54 */
  assign n3106 = n3103 | n3105;
  /*# T80_MCode:904:17 */
  assign n3109 = ir == 8'b00000111;
  /*# T80_MCode:906:25 */
  assign n3111 = ir == 8'b00010111;
  /*# T80_MCode:906:25 */
  assign n3112 = n3109 | n3111;
  /*# T80_MCode:908:25 */
  assign n3114 = ir == 8'b00001111;
  /*# T80_MCode:908:25 */
  assign n3115 = n3112 | n3114;
  /*# T80_MCode:910:25 */
  assign n3117 = ir == 8'b00011111;
  /*# T80_MCode:910:25 */
  assign n3118 = n3115 | n3117;
  /*# T80_MCode:921:30 */
  assign n3119 = {28'b0, mcycle};  // uext
  /*# T80_MCode:922:25 */
  assign n3121 = n3119 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:925:25 */
  assign n3123 = n3119 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:921:25 */
  assign n3124 = {n3123, n3121};
  /*# T80_MCode:921:25 */
  always @*
    case (n3124)
      2'b10: n3128 = 1'b1;
      2'b01: n3128 = 1'b1;
      default: n3128 = 1'b0;
    endcase
  /*# T80_MCode:921:25 */
  always @*
    case (n3124)
      2'b10: n3131 = 1'b1;
      2'b01: n3131 = 1'b0;
      default: n3131 = 1'b0;
    endcase
  /*# T80_MCode:921:25 */
  always @*
    case (n3124)
      2'b10: n3134 = 1'b0;
      2'b01: n3134 = 1'b1;
      default: n3134 = 1'b0;
    endcase
  /*# T80_MCode:921:25 */
  always @*
    case (n3124)
      2'b10: n3137 = 1'b1;
      2'b01: n3137 = 1'b0;
      default: n3137 = 1'b0;
    endcase
  /*# T80_MCode:918:17 */
  assign n3139 = ir == 8'b11000011;
  /*# T80_MCode:990:38 */
  assign n3141 = {28'b0, mcycle};  // uext
  /*# T80_MCode:991:33 */
  assign n3143 = n3141 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:997:73 */
  assign n3145 = ir[5:3]; // extract
  /*# T80_MCode:178:47 */
  assign n3150 = f[6]; // extract
  /*# T80_MCode:178:56 */
  assign n3151 = ~n3150;
  /*# T80_MCode:178:25 */
  assign n3153 = n3145 == 3'b000;
  /*# T80_MCode:179:47 */
  assign n3154 = f[6]; // extract
  /*# T80_MCode:179:25 */
  assign n3156 = n3145 == 3'b001;
  /*# T80_MCode:180:47 */
  assign n3157 = f[0]; // extract
  /*# T80_MCode:180:56 */
  assign n3158 = ~n3157;
  /*# T80_MCode:180:25 */
  assign n3160 = n3145 == 3'b010;
  /*# T80_MCode:181:47 */
  assign n3161 = f[0]; // extract
  /*# T80_MCode:181:25 */
  assign n3163 = n3145 == 3'b011;
  /*# T80_MCode:182:47 */
  assign n3164 = f[2]; // extract
  /*# T80_MCode:182:56 */
  assign n3165 = ~n3164;
  /*# T80_MCode:182:25 */
  assign n3167 = n3145 == 3'b100;
  /*# T80_MCode:183:47 */
  assign n3168 = f[2]; // extract
  /*# T80_MCode:183:25 */
  assign n3170 = n3145 == 3'b101;
  /*# T80_MCode:184:47 */
  assign n3171 = f[7]; // extract
  /*# T80_MCode:184:56 */
  assign n3172 = ~n3171;
  /*# T80_MCode:184:25 */
  assign n3174 = n3145 == 3'b110;
  /*# T80_MCode:185:47 */
  assign n3175 = f[7]; // extract
  /*# T80_MCode:185:25 */
  assign n3177 = n3145 == 3'b111;
  /*# T80_MCode:177:25 */
  assign n3178 = {n3177, n3174, n3170, n3167, n3163, n3160, n3156, n3153};
  /*# T80_MCode:177:25 */
  always @*
    case (n3178)
      8'b10000000: n3180 = n3175;
      8'b01000000: n3180 = n3172;
      8'b00100000: n3180 = n3168;
      8'b00010000: n3180 = n3165;
      8'b00001000: n3180 = n3161;
      8'b00000100: n3180 = n3158;
      8'b00000010: n3180 = n3154;
      8'b00000001: n3180 = n3151;
      default: n3180 = 1'bX;
    endcase
  /*# T80_MCode:997:41 */
  assign n3183 = n3180 ? 1'b1 : 1'b0;
  /*# T80_MCode:994:33 */
  assign n3185 = n3141 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:990:33 */
  assign n3186 = {n3185, n3143};
  /*# T80_MCode:990:33 */
  always @*
    case (n3186)
      2'b10: n3190 = 1'b1;
      2'b01: n3190 = 1'b1;
      default: n3190 = 1'b0;
    endcase
  /*# T80_MCode:990:33 */
  always @*
    case (n3186)
      2'b10: n3192 = n3183;
      2'b01: n3192 = 1'b0;
      default: n3192 = 1'b0;
    endcase
  /*# T80_MCode:990:33 */
  always @*
    case (n3186)
      2'b10: n3195 = 1'b0;
      2'b01: n3195 = 1'b1;
      default: n3195 = 1'b0;
    endcase
  /*# T80_MCode:990:33 */
  always @*
    case (n3186)
      2'b10: n3198 = 1'b1;
      2'b01: n3198 = 1'b0;
      default: n3198 = 1'b0;
    endcase
  /*# T80_MCode:931:17 */
  assign n3200 = ir == 8'b11000010;
  /*# T80_MCode:931:32 */
  assign n3202 = ir == 8'b11001010;
  /*# T80_MCode:931:32 */
  assign n3203 = n3200 | n3202;
  /*# T80_MCode:931:43 */
  assign n3205 = ir == 8'b11010010;
  /*# T80_MCode:931:43 */
  assign n3206 = n3203 | n3205;
  /*# T80_MCode:931:54 */
  assign n3208 = ir == 8'b11011010;
  /*# T80_MCode:931:54 */
  assign n3209 = n3206 | n3208;
  /*# T80_MCode:931:65 */
  assign n3211 = ir == 8'b11100010;
  /*# T80_MCode:931:65 */
  assign n3212 = n3209 | n3211;
  /*# T80_MCode:931:76 */
  assign n3214 = ir == 8'b11101010;
  /*# T80_MCode:931:76 */
  assign n3215 = n3212 | n3214;
  /*# T80_MCode:931:87 */
  assign n3217 = ir == 8'b11110010;
  /*# T80_MCode:931:87 */
  assign n3218 = n3215 | n3217;
  /*# T80_MCode:931:98 */
  assign n3220 = ir == 8'b11111010;
  /*# T80_MCode:931:98 */
  assign n3221 = n3218 | n3220;
  /*# T80_MCode:1007:38 */
  assign n3222 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1008:33 */
  assign n3224 = n3222 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1010:33 */
  assign n3226 = n3222 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1007:33 */
  assign n3227 = {n3226, n3224};
  /*# T80_MCode:1007:33 */
  always @*
    case (n3227)
      2'b10: n3229 = 3'b101;
      2'b01: n3229 = n1846;
      default: n3229 = n1846;
    endcase
  /*# T80_MCode:1007:33 */
  always @*
    case (n3227)
      2'b10: n3232 = 1'b0;
      2'b01: n3232 = 1'b1;
      default: n3232 = 1'b0;
    endcase
  /*# T80_MCode:1007:33 */
  always @*
    case (n3227)
      2'b10: n3235 = 1'b1;
      2'b01: n3235 = 1'b0;
      default: n3235 = 1'b0;
    endcase
  /*# T80_MCode:1007:33 */
  always @*
    case (n3227)
      2'b10: n3238 = 1'b1;
      2'b01: n3238 = 1'b0;
      default: n3238 = 1'b0;
    endcase
  /*# T80_MCode:1003:17 */
  assign n3240 = ir == 8'b00011000;
  /*# T80_MCode:1021:38 */
  assign n3241 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1024:45 */
  assign n3242 = f[0]; // extract
  /*# T80_MCode:1024:54 */
  assign n3243 = ~n3242;
  /*# T80_MCode:1024:41 */
  assign n3246 = n3243 ? 3'b010 : 3'b011;
  /*# T80_MCode:1022:33 */
  assign n3248 = n3241 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1027:33 */
  assign n3250 = n3241 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1021:33 */
  assign n3251 = {n3250, n3248};
  /*# T80_MCode:1021:33 */
  always @*
    case (n3251)
      2'b10: n3253 = 3'b011;
      2'b01: n3253 = n3246;
      default: n3253 = 3'b011;
    endcase
  /*# T80_MCode:1021:33 */
  always @*
    case (n3251)
      2'b10: n3256 = 3'b101;
      2'b01: n3256 = n1846;
      default: n3256 = n1846;
    endcase
  /*# T80_MCode:1021:33 */
  always @*
    case (n3251)
      2'b10: n3259 = 1'b0;
      2'b01: n3259 = 1'b1;
      default: n3259 = 1'b0;
    endcase
  /*# T80_MCode:1021:33 */
  always @*
    case (n3251)
      2'b10: n3262 = 1'b1;
      2'b01: n3262 = 1'b0;
      default: n3262 = 1'b0;
    endcase
  /*# T80_MCode:1021:33 */
  always @*
    case (n3251)
      2'b10: n3265 = 1'b1;
      2'b01: n3265 = 1'b0;
      default: n3265 = 1'b0;
    endcase
  /*# T80_MCode:1017:17 */
  assign n3267 = ir == 8'b00111000;
  /*# T80_MCode:1038:38 */
  assign n3268 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1041:45 */
  assign n3269 = f[0]; // extract
  /*# T80_MCode:1041:41 */
  assign n3272 = n3269 ? 3'b010 : 3'b011;
  /*# T80_MCode:1039:33 */
  assign n3274 = n3268 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1044:33 */
  assign n3276 = n3268 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1038:33 */
  assign n3277 = {n3276, n3274};
  /*# T80_MCode:1038:33 */
  always @*
    case (n3277)
      2'b10: n3279 = 3'b011;
      2'b01: n3279 = n3272;
      default: n3279 = 3'b011;
    endcase
  /*# T80_MCode:1038:33 */
  always @*
    case (n3277)
      2'b10: n3282 = 3'b101;
      2'b01: n3282 = n1846;
      default: n3282 = n1846;
    endcase
  /*# T80_MCode:1038:33 */
  always @*
    case (n3277)
      2'b10: n3285 = 1'b0;
      2'b01: n3285 = 1'b1;
      default: n3285 = 1'b0;
    endcase
  /*# T80_MCode:1038:33 */
  always @*
    case (n3277)
      2'b10: n3288 = 1'b1;
      2'b01: n3288 = 1'b0;
      default: n3288 = 1'b0;
    endcase
  /*# T80_MCode:1038:33 */
  always @*
    case (n3277)
      2'b10: n3291 = 1'b1;
      2'b01: n3291 = 1'b0;
      default: n3291 = 1'b0;
    endcase
  /*# T80_MCode:1034:17 */
  assign n3293 = ir == 8'b00110000;
  /*# T80_MCode:1055:38 */
  assign n3294 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1058:45 */
  assign n3295 = f[6]; // extract
  /*# T80_MCode:1058:54 */
  assign n3296 = ~n3295;
  /*# T80_MCode:1058:41 */
  assign n3299 = n3296 ? 3'b010 : 3'b011;
  /*# T80_MCode:1056:33 */
  assign n3301 = n3294 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1061:33 */
  assign n3303 = n3294 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1055:33 */
  assign n3304 = {n3303, n3301};
  /*# T80_MCode:1055:33 */
  always @*
    case (n3304)
      2'b10: n3306 = 3'b011;
      2'b01: n3306 = n3299;
      default: n3306 = 3'b011;
    endcase
  /*# T80_MCode:1055:33 */
  always @*
    case (n3304)
      2'b10: n3309 = 3'b101;
      2'b01: n3309 = n1846;
      default: n3309 = n1846;
    endcase
  /*# T80_MCode:1055:33 */
  always @*
    case (n3304)
      2'b10: n3312 = 1'b0;
      2'b01: n3312 = 1'b1;
      default: n3312 = 1'b0;
    endcase
  /*# T80_MCode:1055:33 */
  always @*
    case (n3304)
      2'b10: n3315 = 1'b1;
      2'b01: n3315 = 1'b0;
      default: n3315 = 1'b0;
    endcase
  /*# T80_MCode:1055:33 */
  always @*
    case (n3304)
      2'b10: n3318 = 1'b1;
      2'b01: n3318 = 1'b0;
      default: n3318 = 1'b0;
    endcase
  /*# T80_MCode:1051:17 */
  assign n3320 = ir == 8'b00101000;
  /*# T80_MCode:1072:38 */
  assign n3321 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1075:45 */
  assign n3322 = f[6]; // extract
  /*# T80_MCode:1075:41 */
  assign n3325 = n3322 ? 3'b010 : 3'b011;
  /*# T80_MCode:1073:33 */
  assign n3327 = n3321 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1078:33 */
  assign n3329 = n3321 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1072:33 */
  assign n3330 = {n3329, n3327};
  /*# T80_MCode:1072:33 */
  always @*
    case (n3330)
      2'b10: n3332 = 3'b011;
      2'b01: n3332 = n3325;
      default: n3332 = 3'b011;
    endcase
  /*# T80_MCode:1072:33 */
  always @*
    case (n3330)
      2'b10: n3335 = 3'b101;
      2'b01: n3335 = n1846;
      default: n3335 = n1846;
    endcase
  /*# T80_MCode:1072:33 */
  always @*
    case (n3330)
      2'b10: n3338 = 1'b0;
      2'b01: n3338 = 1'b1;
      default: n3338 = 1'b0;
    endcase
  /*# T80_MCode:1072:33 */
  always @*
    case (n3330)
      2'b10: n3341 = 1'b1;
      2'b01: n3341 = 1'b0;
      default: n3341 = 1'b0;
    endcase
  /*# T80_MCode:1072:33 */
  always @*
    case (n3330)
      2'b10: n3344 = 1'b1;
      2'b01: n3344 = 1'b0;
      default: n3344 = 1'b0;
    endcase
  /*# T80_MCode:1068:17 */
  assign n3346 = ir == 8'b00100000;
  /*# T80_MCode:1085:17 */
  assign n3348 = ir == 8'b11101001;
  /*# T80_MCode:1094:38 */
  assign n3349 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1095:33 */
  assign n3352 = n3349 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1103:33 */
  assign n3354 = n3349 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1106:33 */
  assign n3356 = n3349 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1094:33 */
  assign n3357 = {n3356, n3354, n3352};
  /*# T80_MCode:1094:33 */
  always @*
    case (n3357)
      3'b100: n3360 = 3'b101;
      3'b010: n3360 = n1846;
      3'b001: n3360 = 3'b101;
      default: n3360 = n1846;
    endcase
  /*# T80_MCode:1094:33 */
  always @*
    case (n3357)
      3'b100: n3363 = 1'b0;
      3'b010: n3363 = 1'b1;
      3'b001: n3363 = 1'b0;
      default: n3363 = 1'b0;
    endcase
  /*# T80_MCode:1094:33 */
  always @*
    case (n3357)
      3'b100: n3366 = 1'b0;
      3'b010: n3366 = 1'b0;
      3'b001: n3366 = 1'b1;
      default: n3366 = 1'b0;
    endcase
  /*# T80_MCode:1094:33 */
  always @*
    case (n3357)
      3'b100: n3368 = 3'b000;
      3'b010: n3368 = 3'b000;
      3'b001: n3368 = 3'b000;
      default: n3368 = 3'b000;
    endcase
  /*# T80_MCode:1094:33 */
  always @*
    case (n3357)
      3'b100: n3371 = 4'b0000;
      3'b010: n3371 = 4'b0000;
      3'b001: n3371 = 4'b1010;
      default: n3371 = 4'b0000;
    endcase
  /*# T80_MCode:1094:33 */
  always @*
    case (n3357)
      3'b100: n3373 = n1849;
      3'b010: n3373 = n1849;
      3'b001: n3373 = 4'b0010;
      default: n3373 = n1849;
    endcase
  /*# T80_MCode:1094:33 */
  always @*
    case (n3357)
      3'b100: n3376 = 1'b0;
      3'b010: n3376 = 1'b0;
      3'b001: n3376 = 1'b1;
      default: n3376 = 1'b0;
    endcase
  /*# T80_MCode:1094:33 */
  always @*
    case (n3357)
      3'b100: n3379 = 1'b1;
      3'b010: n3379 = 1'b0;
      3'b001: n3379 = 1'b0;
      default: n3379 = 1'b0;
    endcase
  /*# T80_MCode:1094:33 */
  always @*
    case (n3357)
      3'b100: n3383 = 1'b0;
      3'b010: n3383 = 1'b1;
      3'b001: n3383 = 1'b1;
      default: n3383 = 1'b0;
    endcase
  /*# T80_MCode:1094:33 */
  always @*
    case (n3357)
      3'b100: n3386 = 1'b1;
      3'b010: n3386 = 1'b0;
      3'b001: n3386 = 1'b0;
      default: n3386 = 1'b0;
    endcase
  /*# T80_MCode:1088:17 */
  assign n3388 = ir == 8'b00010000;
  /*# T80_MCode:1118:30 */
  assign n3389 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1119:25 */
  assign n3391 = n3389 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1122:25 */
  assign n3393 = n3389 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1129:25 */
  assign n3395 = n3389 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:1134:25 */
  assign n3397 = n3389 == 31'b0000000000000000000000000000101;
  /*# T80_MCode:1118:25 */
  assign n3398 = {n3397, n3395, n3393, n3391};
  /*# T80_MCode:1118:25 */
  always @*
    case (n3398)
      4'b1000: n3400 = n1846;
      4'b0100: n3400 = n1846;
      4'b0010: n3400 = 3'b100;
      4'b0001: n3400 = n1846;
      default: n3400 = n1846;
    endcase
  /*# T80_MCode:1118:25 */
  always @*
    case (n3398)
      4'b1000: n3404 = 1'b0;
      4'b0100: n3404 = 1'b0;
      4'b0010: n3404 = 1'b1;
      4'b0001: n3404 = 1'b1;
      default: n3404 = 1'b0;
    endcase
  /*# T80_MCode:1118:25 */
  always @*
    case (n3398)
      4'b1000: n3408 = 4'b0000;
      4'b0100: n3408 = 4'b1111;
      4'b0010: n3408 = 4'b1111;
      4'b0001: n3408 = 4'b0000;
      default: n3408 = 4'b0000;
    endcase
  /*# T80_MCode:1118:25 */
  always @*
    case (n3398)
      4'b1000: n3412 = 4'b0000;
      4'b0100: n3412 = 4'b1100;
      4'b0010: n3412 = 4'b1101;
      4'b0001: n3412 = 4'b0000;
      default: n3412 = 4'b0000;
    endcase
  /*# T80_MCode:1118:25 */
  always @*
    case (n3398)
      4'b1000: n3416 = 3'b111;
      4'b0100: n3416 = 3'b101;
      4'b0010: n3416 = 3'b101;
      4'b0001: n3416 = 3'b111;
      default: n3416 = 3'b111;
    endcase
  /*# T80_MCode:1118:25 */
  always @*
    case (n3398)
      4'b1000: n3419 = 1'b1;
      4'b0100: n3419 = 1'b0;
      4'b0010: n3419 = 1'b0;
      4'b0001: n3419 = 1'b0;
      default: n3419 = 1'b0;
    endcase
  /*# T80_MCode:1118:25 */
  always @*
    case (n3398)
      4'b1000: n3422 = 1'b0;
      4'b0100: n3422 = 1'b0;
      4'b0010: n3422 = 1'b0;
      4'b0001: n3422 = 1'b1;
      default: n3422 = 1'b0;
    endcase
  /*# T80_MCode:1118:25 */
  always @*
    case (n3398)
      4'b1000: n3425 = 1'b0;
      4'b0100: n3425 = 1'b0;
      4'b0010: n3425 = 1'b1;
      4'b0001: n3425 = 1'b0;
      default: n3425 = 1'b0;
    endcase
  /*# T80_MCode:1118:25 */
  always @*
    case (n3398)
      4'b1000: n3429 = 1'b1;
      4'b0100: n3429 = 1'b1;
      4'b0010: n3429 = 1'b0;
      4'b0001: n3429 = 1'b0;
      default: n3429 = 1'b0;
    endcase
  /*# T80_MCode:1115:17 */
  assign n3431 = ir == 8'b11001101;
  /*# T80_MCode:1143:38 */
  assign n3434 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1144:33 */
  assign n3436 = n3434 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1150:73 */
  assign n3438 = ir[5:3]; // extract
  /*# T80_MCode:178:47 */
  assign n3443 = f[6]; // extract
  /*# T80_MCode:178:56 */
  assign n3444 = ~n3443;
  /*# T80_MCode:178:25 */
  assign n3446 = n3438 == 3'b000;
  /*# T80_MCode:179:47 */
  assign n3447 = f[6]; // extract
  /*# T80_MCode:179:25 */
  assign n3449 = n3438 == 3'b001;
  /*# T80_MCode:180:47 */
  assign n3450 = f[0]; // extract
  /*# T80_MCode:180:56 */
  assign n3451 = ~n3450;
  /*# T80_MCode:180:25 */
  assign n3453 = n3438 == 3'b010;
  /*# T80_MCode:181:47 */
  assign n3454 = f[0]; // extract
  /*# T80_MCode:181:25 */
  assign n3456 = n3438 == 3'b011;
  /*# T80_MCode:182:47 */
  assign n3457 = f[2]; // extract
  /*# T80_MCode:182:56 */
  assign n3458 = ~n3457;
  /*# T80_MCode:182:25 */
  assign n3460 = n3438 == 3'b100;
  /*# T80_MCode:183:47 */
  assign n3461 = f[2]; // extract
  /*# T80_MCode:183:25 */
  assign n3463 = n3438 == 3'b101;
  /*# T80_MCode:184:47 */
  assign n3464 = f[7]; // extract
  /*# T80_MCode:184:56 */
  assign n3465 = ~n3464;
  /*# T80_MCode:184:25 */
  assign n3467 = n3438 == 3'b110;
  /*# T80_MCode:185:47 */
  assign n3468 = f[7]; // extract
  /*# T80_MCode:185:25 */
  assign n3470 = n3438 == 3'b111;
  /*# T80_MCode:177:25 */
  assign n3471 = {n3470, n3467, n3463, n3460, n3456, n3453, n3449, n3446};
  /*# T80_MCode:177:25 */
  always @*
    case (n3471)
      8'b10000000: n3473 = n3468;
      8'b01000000: n3473 = n3465;
      8'b00100000: n3473 = n3461;
      8'b00010000: n3473 = n3458;
      8'b00001000: n3473 = n3454;
      8'b00000100: n3473 = n3451;
      8'b00000010: n3473 = n3447;
      8'b00000001: n3473 = n3444;
      default: n3473 = 1'bX;
    endcase
  /*# T80_MCode:1150:41 */
  assign n3476 = n3473 ? 3'b101 : 3'b011;
  /*# T80_MCode:1150:41 */
  assign n3478 = n3473 ? 3'b100 : n1846;
  /*# T80_MCode:1150:41 */
  assign n3481 = n3473 ? 4'b1111 : 4'b0000;
  /*# T80_MCode:1150:41 */
  assign n3484 = n3473 ? 4'b1101 : 4'b0000;
  /*# T80_MCode:1150:41 */
  assign n3487 = n3473 ? 3'b101 : 3'b111;
  /*# T80_MCode:1147:33 */
  assign n3489 = n3434 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1158:33 */
  assign n3491 = n3434 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:1163:33 */
  assign n3493 = n3434 == 31'b0000000000000000000000000000101;
  /*# T80_MCode:1143:33 */
  assign n3494 = {n3493, n3491, n3489, n3436};
  /*# T80_MCode:1143:33 */
  always @*
    case (n3494)
      4'b1000: n3496 = 3'b101;
      4'b0100: n3496 = 3'b101;
      4'b0010: n3496 = n3476;
      4'b0001: n3496 = 3'b101;
      default: n3496 = 3'b101;
    endcase
  /*# T80_MCode:1143:33 */
  always @*
    case (n3494)
      4'b1000: n3498 = n1846;
      4'b0100: n3498 = n1846;
      4'b0010: n3498 = n3478;
      4'b0001: n3498 = n1846;
      default: n3498 = n1846;
    endcase
  /*# T80_MCode:1143:33 */
  always @*
    case (n3494)
      4'b1000: n3502 = 1'b0;
      4'b0100: n3502 = 1'b0;
      4'b0010: n3502 = 1'b1;
      4'b0001: n3502 = 1'b1;
      default: n3502 = 1'b0;
    endcase
  /*# T80_MCode:1143:33 */
  always @*
    case (n3494)
      4'b1000: n3505 = 4'b0000;
      4'b0100: n3505 = 4'b1111;
      4'b0010: n3505 = n3481;
      4'b0001: n3505 = 4'b0000;
      default: n3505 = 4'b0000;
    endcase
  /*# T80_MCode:1143:33 */
  always @*
    case (n3494)
      4'b1000: n3508 = 4'b0000;
      4'b0100: n3508 = 4'b1100;
      4'b0010: n3508 = n3484;
      4'b0001: n3508 = 4'b0000;
      default: n3508 = 4'b0000;
    endcase
  /*# T80_MCode:1143:33 */
  always @*
    case (n3494)
      4'b1000: n3511 = 3'b111;
      4'b0100: n3511 = 3'b101;
      4'b0010: n3511 = n3487;
      4'b0001: n3511 = 3'b111;
      default: n3511 = 3'b111;
    endcase
  /*# T80_MCode:1143:33 */
  always @*
    case (n3494)
      4'b1000: n3514 = 1'b1;
      4'b0100: n3514 = 1'b0;
      4'b0010: n3514 = 1'b0;
      4'b0001: n3514 = 1'b0;
      default: n3514 = 1'b0;
    endcase
  /*# T80_MCode:1143:33 */
  always @*
    case (n3494)
      4'b1000: n3517 = 1'b0;
      4'b0100: n3517 = 1'b0;
      4'b0010: n3517 = 1'b0;
      4'b0001: n3517 = 1'b1;
      default: n3517 = 1'b0;
    endcase
  /*# T80_MCode:1143:33 */
  always @*
    case (n3494)
      4'b1000: n3520 = 1'b0;
      4'b0100: n3520 = 1'b0;
      4'b0010: n3520 = 1'b1;
      4'b0001: n3520 = 1'b0;
      default: n3520 = 1'b0;
    endcase
  /*# T80_MCode:1143:33 */
  always @*
    case (n3494)
      4'b1000: n3524 = 1'b1;
      4'b0100: n3524 = 1'b1;
      4'b0010: n3524 = 1'b0;
      4'b0001: n3524 = 1'b0;
      default: n3524 = 1'b0;
    endcase
  /*# T80_MCode:1139:17 */
  assign n3526 = ir == 8'b11000100;
  /*# T80_MCode:1139:32 */
  assign n3528 = ir == 8'b11001100;
  /*# T80_MCode:1139:32 */
  assign n3529 = n3526 | n3528;
  /*# T80_MCode:1139:43 */
  assign n3531 = ir == 8'b11010100;
  /*# T80_MCode:1139:43 */
  assign n3532 = n3529 | n3531;
  /*# T80_MCode:1139:54 */
  assign n3534 = ir == 8'b11011100;
  /*# T80_MCode:1139:54 */
  assign n3535 = n3532 | n3534;
  /*# T80_MCode:1139:65 */
  assign n3537 = ir == 8'b11100100;
  /*# T80_MCode:1139:65 */
  assign n3538 = n3535 | n3537;
  /*# T80_MCode:1139:76 */
  assign n3540 = ir == 8'b11101100;
  /*# T80_MCode:1139:76 */
  assign n3541 = n3538 | n3540;
  /*# T80_MCode:1139:87 */
  assign n3543 = ir == 8'b11110100;
  /*# T80_MCode:1139:87 */
  assign n3544 = n3541 | n3543;
  /*# T80_MCode:1139:98 */
  assign n3546 = ir == 8'b11111100;
  /*# T80_MCode:1139:98 */
  assign n3547 = n3544 | n3546;
  /*# T80_MCode:1172:30 */
  assign n3548 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1173:25 */
  assign n3550 = n3548 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1176:25 */
  assign n3552 = n3548 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1180:25 */
  assign n3554 = n3548 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1172:25 */
  assign n3555 = {n3554, n3552, n3550};
  /*# T80_MCode:1172:25 */
  always @*
    case (n3555)
      3'b100: n3559 = 4'b0111;
      3'b010: n3559 = 4'b0111;
      3'b001: n3559 = 4'b0000;
      default: n3559 = 4'b0000;
    endcase
  /*# T80_MCode:1172:25 */
  always @*
    case (n3555)
      3'b100: n3563 = 3'b111;
      3'b010: n3563 = 3'b101;
      3'b001: n3563 = 3'b101;
      default: n3563 = 3'b111;
    endcase
  /*# T80_MCode:1172:25 */
  always @*
    case (n3555)
      3'b100: n3566 = 1'b1;
      3'b010: n3566 = 1'b0;
      3'b001: n3566 = 1'b0;
      default: n3566 = 1'b0;
    endcase
  /*# T80_MCode:1172:25 */
  always @*
    case (n3555)
      3'b100: n3569 = 1'b0;
      3'b010: n3569 = 1'b1;
      3'b001: n3569 = 1'b0;
      default: n3569 = 1'b0;
    endcase
  /*# T80_MCode:1169:17 */
  assign n3571 = ir == 8'b11001001;
  /*# T80_MCode:1256:38 */
  assign n3573 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1258:73 */
  assign n3575 = ir[5:3]; // extract
  /*# T80_MCode:178:47 */
  assign n3580 = f[6]; // extract
  /*# T80_MCode:178:56 */
  assign n3581 = ~n3580;
  /*# T80_MCode:178:25 */
  assign n3583 = n3575 == 3'b000;
  /*# T80_MCode:179:47 */
  assign n3584 = f[6]; // extract
  /*# T80_MCode:179:25 */
  assign n3586 = n3575 == 3'b001;
  /*# T80_MCode:180:47 */
  assign n3587 = f[0]; // extract
  /*# T80_MCode:180:56 */
  assign n3588 = ~n3587;
  /*# T80_MCode:180:25 */
  assign n3590 = n3575 == 3'b010;
  /*# T80_MCode:181:47 */
  assign n3591 = f[0]; // extract
  /*# T80_MCode:181:25 */
  assign n3593 = n3575 == 3'b011;
  /*# T80_MCode:182:47 */
  assign n3594 = f[2]; // extract
  /*# T80_MCode:182:56 */
  assign n3595 = ~n3594;
  /*# T80_MCode:182:25 */
  assign n3597 = n3575 == 3'b100;
  /*# T80_MCode:183:47 */
  assign n3598 = f[2]; // extract
  /*# T80_MCode:183:25 */
  assign n3600 = n3575 == 3'b101;
  /*# T80_MCode:184:47 */
  assign n3601 = f[7]; // extract
  /*# T80_MCode:184:56 */
  assign n3602 = ~n3601;
  /*# T80_MCode:184:25 */
  assign n3604 = n3575 == 3'b110;
  /*# T80_MCode:185:47 */
  assign n3605 = f[7]; // extract
  /*# T80_MCode:185:25 */
  assign n3607 = n3575 == 3'b111;
  /*# T80_MCode:177:25 */
  assign n3608 = {n3607, n3604, n3600, n3597, n3593, n3590, n3586, n3583};
  /*# T80_MCode:177:25 */
  always @*
    case (n3608)
      8'b10000000: n3610 = n3605;
      8'b01000000: n3610 = n3602;
      8'b00100000: n3610 = n3598;
      8'b00010000: n3610 = n3595;
      8'b00001000: n3610 = n3591;
      8'b00000100: n3610 = n3588;
      8'b00000010: n3610 = n3584;
      8'b00000001: n3610 = n3581;
      default: n3610 = 1'bX;
    endcase
  /*# T80_MCode:1258:41 */
  assign n3613 = n3610 ? 3'b011 : 3'b001;
  /*# T80_MCode:1258:41 */
  assign n3616 = n3610 ? 3'b101 : 3'b111;
  /*# T80_MCode:1257:33 */
  assign n3618 = n3573 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1264:33 */
  assign n3620 = n3573 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1268:33 */
  assign n3622 = n3573 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1256:33 */
  assign n3623 = {n3622, n3620, n3618};
  /*# T80_MCode:1256:33 */
  always @*
    case (n3623)
      3'b100: n3625 = 3'b011;
      3'b010: n3625 = 3'b011;
      3'b001: n3625 = n3613;
      default: n3625 = 3'b011;
    endcase
  /*# T80_MCode:1256:33 */
  always @*
    case (n3623)
      3'b100: n3628 = n1846;
      3'b010: n3628 = n1846;
      3'b001: n3628 = 3'b101;
      default: n3628 = n1846;
    endcase
  /*# T80_MCode:1256:33 */
  always @*
    case (n3623)
      3'b100: n3632 = 4'b0111;
      3'b010: n3632 = 4'b0111;
      3'b001: n3632 = 4'b0000;
      default: n3632 = 4'b0000;
    endcase
  /*# T80_MCode:1256:33 */
  always @*
    case (n3623)
      3'b100: n3635 = 3'b111;
      3'b010: n3635 = 3'b101;
      3'b001: n3635 = n3616;
      default: n3635 = 3'b111;
    endcase
  /*# T80_MCode:1256:33 */
  always @*
    case (n3623)
      3'b100: n3638 = 1'b1;
      3'b010: n3638 = 1'b0;
      3'b001: n3638 = 1'b0;
      default: n3638 = 1'b0;
    endcase
  /*# T80_MCode:1256:33 */
  always @*
    case (n3623)
      3'b100: n3641 = 1'b0;
      3'b010: n3641 = 1'b1;
      3'b001: n3641 = 1'b0;
      default: n3641 = 1'b0;
    endcase
  /*# T80_MCode:1185:17 */
  assign n3643 = ir == 8'b11000000;
  /*# T80_MCode:1185:32 */
  assign n3645 = ir == 8'b11001000;
  /*# T80_MCode:1185:32 */
  assign n3646 = n3643 | n3645;
  /*# T80_MCode:1185:43 */
  assign n3648 = ir == 8'b11010000;
  /*# T80_MCode:1185:43 */
  assign n3649 = n3646 | n3648;
  /*# T80_MCode:1185:54 */
  assign n3651 = ir == 8'b11011000;
  /*# T80_MCode:1185:54 */
  assign n3652 = n3649 | n3651;
  /*# T80_MCode:1185:65 */
  assign n3654 = ir == 8'b11100000;
  /*# T80_MCode:1185:65 */
  assign n3655 = n3652 | n3654;
  /*# T80_MCode:1185:76 */
  assign n3657 = ir == 8'b11101000;
  /*# T80_MCode:1185:76 */
  assign n3658 = n3655 | n3657;
  /*# T80_MCode:1185:87 */
  assign n3660 = ir == 8'b11110000;
  /*# T80_MCode:1185:87 */
  assign n3661 = n3658 | n3660;
  /*# T80_MCode:1185:98 */
  assign n3663 = ir == 8'b11111000;
  /*# T80_MCode:1185:98 */
  assign n3664 = n3661 | n3663;
  /*# T80_MCode:1277:30 */
  assign n3665 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1278:25 */
  assign n3667 = n3665 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1283:25 */
  assign n3669 = n3665 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1288:25 */
  assign n3671 = n3665 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1277:25 */
  assign n3672 = {n3671, n3669, n3667};
  /*# T80_MCode:1277:25 */
  always @*
    case (n3672)
      3'b100: n3674 = n1846;
      3'b010: n3674 = n1846;
      3'b001: n3674 = 3'b101;
      default: n3674 = n1846;
    endcase
  /*# T80_MCode:1277:25 */
  always @*
    case (n3672)
      3'b100: n3678 = 4'b0000;
      3'b010: n3678 = 4'b1111;
      3'b001: n3678 = 4'b1111;
      default: n3678 = 4'b0000;
    endcase
  /*# T80_MCode:1277:25 */
  always @*
    case (n3672)
      3'b100: n3682 = 4'b0000;
      3'b010: n3682 = 4'b1100;
      3'b001: n3682 = 4'b1101;
      default: n3682 = 4'b0000;
    endcase
  /*# T80_MCode:1277:25 */
  always @*
    case (n3672)
      3'b100: n3686 = 3'b111;
      3'b010: n3686 = 3'b101;
      3'b001: n3686 = 3'b101;
      default: n3686 = 3'b111;
    endcase
  /*# T80_MCode:1277:25 */
  always @*
    case (n3672)
      3'b100: n3689 = 1'b1;
      3'b010: n3689 = 1'b0;
      3'b001: n3689 = 1'b0;
      default: n3689 = 1'b0;
    endcase
  /*# T80_MCode:1277:25 */
  always @*
    case (n3672)
      3'b100: n3693 = 1'b1;
      3'b010: n3693 = 1'b1;
      3'b001: n3693 = 1'b0;
      default: n3693 = 1'b0;
    endcase
  /*# T80_MCode:1274:17 */
  assign n3695 = ir == 8'b11000111;
  /*# T80_MCode:1274:32 */
  assign n3697 = ir == 8'b11001111;
  /*# T80_MCode:1274:32 */
  assign n3698 = n3695 | n3697;
  /*# T80_MCode:1274:43 */
  assign n3700 = ir == 8'b11010111;
  /*# T80_MCode:1274:43 */
  assign n3701 = n3698 | n3700;
  /*# T80_MCode:1274:54 */
  assign n3703 = ir == 8'b11011111;
  /*# T80_MCode:1274:54 */
  assign n3704 = n3701 | n3703;
  /*# T80_MCode:1274:65 */
  assign n3706 = ir == 8'b11100111;
  /*# T80_MCode:1274:65 */
  assign n3707 = n3704 | n3706;
  /*# T80_MCode:1274:76 */
  assign n3709 = ir == 8'b11101111;
  /*# T80_MCode:1274:76 */
  assign n3710 = n3707 | n3709;
  /*# T80_MCode:1274:87 */
  assign n3712 = ir == 8'b11110111;
  /*# T80_MCode:1274:87 */
  assign n3713 = n3710 | n3712;
  /*# T80_MCode:1274:98 */
  assign n3715 = ir == 8'b11111111;
  /*# T80_MCode:1274:98 */
  assign n3716 = n3713 | n3715;
  /*# T80_MCode:1299:38 */
  assign n3717 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1300:33 */
  assign n3719 = n3717 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1303:33 */
  assign n3721 = n3717 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1299:33 */
  assign n3722 = {n3721, n3719};
  /*# T80_MCode:1299:33 */
  always @*
    case (n3722)
      2'b10: n3725 = 1'b0;
      2'b01: n3725 = 1'b1;
      default: n3725 = 1'b0;
    endcase
  /*# T80_MCode:1299:33 */
  always @*
    case (n3722)
      2'b10: n3728 = 1'b1;
      2'b01: n3728 = 1'b0;
      default: n3728 = 1'b0;
    endcase
  /*# T80_MCode:1299:33 */
  always @*
    case (n3722)
      2'b10: n3731 = 3'b111;
      2'b01: n3731 = 3'b100;
      default: n3731 = 3'b111;
    endcase
  /*# T80_MCode:1299:33 */
  always @*
    case (n3722)
      2'b10: n3734 = 1'b1;
      2'b01: n3734 = 1'b0;
      default: n3734 = 1'b0;
    endcase
  /*# T80_MCode:1295:17 */
  assign n3736 = ir == 8'b11011011;
  /*# T80_MCode:1313:38 */
  assign n3737 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1314:33 */
  assign n3739 = n3737 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1318:33 */
  assign n3741 = n3737 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1313:33 */
  assign n3742 = {n3741, n3739};
  /*# T80_MCode:1313:33 */
  always @*
    case (n3742)
      2'b10: n3745 = 1'b0;
      2'b01: n3745 = 1'b1;
      default: n3745 = 1'b0;
    endcase
  /*# T80_MCode:1313:33 */
  always @*
    case (n3742)
      2'b10: n3748 = 4'b0000;
      2'b01: n3748 = 4'b0111;
      default: n3748 = 4'b0000;
    endcase
  /*# T80_MCode:1313:33 */
  always @*
    case (n3742)
      2'b10: n3751 = 3'b111;
      2'b01: n3751 = 3'b100;
      default: n3751 = 3'b111;
    endcase
  /*# T80_MCode:1313:33 */
  always @*
    case (n3742)
      2'b10: n3754 = 1'b1;
      2'b01: n3754 = 1'b0;
      default: n3754 = 1'b0;
    endcase
  /*# T80_MCode:1313:33 */
  always @*
    case (n3742)
      2'b10: n3757 = 1'b1;
      2'b01: n3757 = 1'b0;
      default: n3757 = 1'b0;
    endcase
  /*# T80_MCode:1309:17 */
  assign n3759 = ir == 8'b11010011;
  /*# T80_MCode:1331:17 */
  assign n3761 = ir == 8'b11001011;
  /*# T80_MCode:1336:17 */
  assign n3763 = ir == 8'b11101101;
  /*# T80_MCode:1341:17 */
  assign n3765 = ir == 8'b11011101;
  /*# T80_MCode:1341:32 */
  assign n3767 = ir == 8'b11111101;
  /*# T80_MCode:1341:32 */
  assign n3768 = n3765 | n3767;
  /*# T80_MCode:265:17 */
  assign n3769 = {n3768, n3763, n3761, n3759, n3736, n3716, n3664, n3571, n3547, n3431, n3388, n3348, n3346, n3320, n3293, n3267, n3240, n3221, n3139, n3118, n3106, n3094, n3082, n2993, n2991, n2989, n2987, n2888, n2886, n2884, n2882, n2879, n2844, n2824, n2789, n2769, n2730, n2687, n2519, n2470, n2468, n2466, n2464, n2411, n2362, n2360, n2323, n2286, n2239, n2210, n2190, n2170, n2147, n2133, n2119, n2097, n2060, n2026, n1995};
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3802 = 3'b001;
      59'b01000000000000000000000000000000000000000000000000000000000: n3802 = 3'b001;
      59'b00100000000000000000000000000000000000000000000000000000000: n3802 = 3'b001;
      59'b00010000000000000000000000000000000000000000000000000000000: n3802 = 3'b011;
      59'b00001000000000000000000000000000000000000000000000000000000: n3802 = 3'b011;
      59'b00000100000000000000000000000000000000000000000000000000000: n3802 = 3'b011;
      59'b00000010000000000000000000000000000000000000000000000000000: n3802 = n3625;
      59'b00000001000000000000000000000000000000000000000000000000000: n3802 = 3'b011;
      59'b00000000100000000000000000000000000000000000000000000000000: n3802 = n3496;
      59'b00000000010000000000000000000000000000000000000000000000000: n3802 = 3'b101;
      59'b00000000001000000000000000000000000000000000000000000000000: n3802 = 3'b011;
      59'b00000000000100000000000000000000000000000000000000000000000: n3802 = 3'b001;
      59'b00000000000010000000000000000000000000000000000000000000000: n3802 = n3332;
      59'b00000000000001000000000000000000000000000000000000000000000: n3802 = n3306;
      59'b00000000000000100000000000000000000000000000000000000000000: n3802 = n3279;
      59'b00000000000000010000000000000000000000000000000000000000000: n3802 = n3253;
      59'b00000000000000001000000000000000000000000000000000000000000: n3802 = 3'b011;
      59'b00000000000000000100000000000000000000000000000000000000000: n3802 = 3'b011;
      59'b00000000000000000010000000000000000000000000000000000000000: n3802 = 3'b011;
      59'b00000000000000000001000000000000000000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000100000000000000000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000010000000000000000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000001000000000000000000000000000000000000: n3802 = 3'b011;
      59'b00000000000000000000000100000000000000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000010000000000000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000001000000000000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000100000000000000000000000000000000: n3802 = n2974;
      59'b00000000000000000000000000010000000000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000001000000000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000000100000000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000000010000000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000000001000000000000000000000000000: n3802 = 3'b011;
      59'b00000000000000000000000000000000100000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000000000010000000000000000000000000: n3802 = 3'b011;
      59'b00000000000000000000000000000000001000000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000000000000100000000000000000000000: n3802 = 3'b010;
      59'b00000000000000000000000000000000000010000000000000000000000: n3802 = 3'b010;
      59'b00000000000000000000000000000000000001000000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000000000000000100000000000000000000: n3802 = 3'b101;
      59'b00000000000000000000000000000000000000010000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000000000000000001000000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000000000000000000100000000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000000000000000000010000000000000000: n3802 = 3'b011;
      59'b00000000000000000000000000000000000000000001000000000000000: n3802 = 3'b011;
      59'b00000000000000000000000000000000000000000000100000000000000: n3802 = 3'b001;
      59'b00000000000000000000000000000000000000000000010000000000000: n3802 = 3'b101;
      59'b00000000000000000000000000000000000000000000001000000000000: n3802 = 3'b101;
      59'b00000000000000000000000000000000000000000000000100000000000: n3802 = 3'b011;
      59'b00000000000000000000000000000000000000000000000010000000000: n3802 = 3'b100;
      59'b00000000000000000000000000000000000000000000000001000000000: n3802 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000100000000: n3802 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000010000000: n3802 = 3'b100;
      59'b00000000000000000000000000000000000000000000000000001000000: n3802 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000100000: n3802 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000010000: n3802 = 3'b011;
      59'b00000000000000000000000000000000000000000000000000000001000: n3802 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000100: n3802 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000010: n3802 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000001: n3802 = 3'b001;
      default: n3802 = 3'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3807 = n1846;
      59'b01000000000000000000000000000000000000000000000000000000000: n3807 = n1846;
      59'b00100000000000000000000000000000000000000000000000000000000: n3807 = n1846;
      59'b00010000000000000000000000000000000000000000000000000000000: n3807 = n1846;
      59'b00001000000000000000000000000000000000000000000000000000000: n3807 = n1846;
      59'b00000100000000000000000000000000000000000000000000000000000: n3807 = n3674;
      59'b00000010000000000000000000000000000000000000000000000000000: n3807 = n3628;
      59'b00000001000000000000000000000000000000000000000000000000000: n3807 = n1846;
      59'b00000000100000000000000000000000000000000000000000000000000: n3807 = n3498;
      59'b00000000010000000000000000000000000000000000000000000000000: n3807 = n3400;
      59'b00000000001000000000000000000000000000000000000000000000000: n3807 = n3360;
      59'b00000000000100000000000000000000000000000000000000000000000: n3807 = n1846;
      59'b00000000000010000000000000000000000000000000000000000000000: n3807 = n3335;
      59'b00000000000001000000000000000000000000000000000000000000000: n3807 = n3309;
      59'b00000000000000100000000000000000000000000000000000000000000: n3807 = n3282;
      59'b00000000000000010000000000000000000000000000000000000000000: n3807 = n3256;
      59'b00000000000000001000000000000000000000000000000000000000000: n3807 = n3229;
      59'b00000000000000000100000000000000000000000000000000000000000: n3807 = n1846;
      59'b00000000000000000010000000000000000000000000000000000000000: n3807 = n1846;
      59'b00000000000000000001000000000000000000000000000000000000000: n3807 = n1846;
      59'b00000000000000000000100000000000000000000000000000000000000: n3807 = 3'b110;
      59'b00000000000000000000010000000000000000000000000000000000000: n3807 = 3'b110;
      59'b00000000000000000000001000000000000000000000000000000000000: n3807 = n3041;
      59'b00000000000000000000000100000000000000000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000010000000000000000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000001000000000000000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000100000000000000000000000000000000: n3807 = n2975;
      59'b00000000000000000000000000010000000000000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000001000000000000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000100000000000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000010000000000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000001000000000000000000000000000: n3807 = n2854;
      59'b00000000000000000000000000000000100000000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000000010000000000000000000000000: n3807 = n2799;
      59'b00000000000000000000000000000000001000000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000100000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000010000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000001000000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000100000000000000000000: n3807 = n2485;
      59'b00000000000000000000000000000000000000010000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000001000000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000100000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000010000000000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000001000000000000000: n3807 = n2386;
      59'b00000000000000000000000000000000000000000000100000000000000: n3807 = 3'b110;
      59'b00000000000000000000000000000000000000000000010000000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000001000000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000100000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000010000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000001000000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000000100000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000000010000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000000001000000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000000000100000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000000000010000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000000000001000: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000000000000100: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000000000000010: n3807 = n1846;
      59'b00000000000000000000000000000000000000000000000000000000001: n3807 = n1846;
      default: n3807 = 3'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3813 = 2'b11;
      59'b01000000000000000000000000000000000000000000000000000000000: n3813 = 2'b10;
      59'b00100000000000000000000000000000000000000000000000000000000: n3813 = 2'b01;
      59'b00010000000000000000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n3813 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n3813 = 2'b00;
      default: n3813 = 2'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3816 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3816 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3816 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3816 = n3745;
      59'b00001000000000000000000000000000000000000000000000000000000: n3816 = n3725;
      59'b00000100000000000000000000000000000000000000000000000000000: n3816 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3816 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3816 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3816 = n3502;
      59'b00000000010000000000000000000000000000000000000000000000000: n3816 = n3404;
      59'b00000000001000000000000000000000000000000000000000000000000: n3816 = n3363;
      59'b00000000000100000000000000000000000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3816 = n3338;
      59'b00000000000001000000000000000000000000000000000000000000000: n3816 = n3312;
      59'b00000000000000100000000000000000000000000000000000000000000: n3816 = n3285;
      59'b00000000000000010000000000000000000000000000000000000000000: n3816 = n3259;
      59'b00000000000000001000000000000000000000000000000000000000000: n3816 = n3232;
      59'b00000000000000000100000000000000000000000000000000000000000: n3816 = n3190;
      59'b00000000000000000010000000000000000000000000000000000000000: n3816 = n3128;
      59'b00000000000000000001000000000000000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3816 = n2977;
      59'b00000000000000000000000000010000000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3816 = n2736;
      59'b00000000000000000000000000000000000010000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3816 = n2337;
      59'b00000000000000000000000000000000000000000000001000000000000: n3816 = n2302;
      59'b00000000000000000000000000000000000000000000000100000000000: n3816 = n2267;
      59'b00000000000000000000000000000000000000000000000010000000000: n3816 = n2222;
      59'b00000000000000000000000000000000000000000000000001000000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3816 = n2159;
      59'b00000000000000000000000000000000000000000000000000001000000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3816 = n2107;
      59'b00000000000000000000000000000000000000000000000000000001000: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3816 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3816 = n2001;
      59'b00000000000000000000000000000000000000000000000000000000001: n3816 = 1'b0;
      default: n3816 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3819 = n2340;
      59'b00000000000000000000000000000000000000000000001000000000000: n3819 = n2305;
      59'b00000000000000000000000000000000000000000000000100000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3819 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3819 = 1'b0;
      default: n3819 = 1'bX;
    endcase
  /*# T80_MCode:528:25 */
  assign n3820 = n2390[1:0]; // extract
  /*# T80_MCode:558:25 */
  assign n3821 = n2441[1:0]; // extract
  /*# T80_MCode:641:33 */
  assign n3822 = n2489[1:0]; // extract
  /*# T80_MCode:799:25 */
  assign n3823 = n2978[1:0]; // extract
  /*# T80_MCode:1118:25 */
  assign n3824 = n3408[1:0]; // extract
  /*# T80_MCode:1143:33 */
  assign n3825 = n3505[1:0]; // extract
  /*# T80_MCode:1172:25 */
  assign n3826 = n3559[1:0]; // extract
  /*# T80_MCode:1256:33 */
  assign n3827 = n3632[1:0]; // extract
  /*# T80_MCode:1277:25 */
  assign n3828 = n3678[1:0]; // extract
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n3831 = n3828;
      59'b00000010000000000000000000000000000000000000000000000000000: n3831 = n3827;
      59'b00000001000000000000000000000000000000000000000000000000000: n3831 = n3826;
      59'b00000000100000000000000000000000000000000000000000000000000: n3831 = n3825;
      59'b00000000010000000000000000000000000000000000000000000000000: n3831 = n3824;
      59'b00000000001000000000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n3831 = n1841;
      59'b00000000000000000000010000000000000000000000000000000000000: n3831 = n1841;
      59'b00000000000000000000001000000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n3831 = n3823;
      59'b00000000000000000000000000010000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n3831 = n3822;
      59'b00000000000000000000000000000000000000010000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n3831 = n3821;
      59'b00000000000000000000000000000000000000000001000000000000000: n3831 = n3820;
      59'b00000000000000000000000000000000000000000000100000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n3831 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n3831 = 2'b00;
      default: n3831 = 2'bX;
    endcase
  /*# T80_MCode:528:25 */
  assign n3832 = n2390[3:2]; // extract
  /*# T80_MCode:558:25 */
  assign n3833 = n2441[3:2]; // extract
  /*# T80_MCode:641:33 */
  assign n3834 = n2489[3:2]; // extract
  /*# T80_MCode:799:25 */
  assign n3835 = n2978[3:2]; // extract
  /*# T80_MCode:1118:25 */
  assign n3836 = n3408[3:2]; // extract
  /*# T80_MCode:1143:33 */
  assign n3837 = n3505[3:2]; // extract
  /*# T80_MCode:1172:25 */
  assign n3838 = n3559[3:2]; // extract
  /*# T80_MCode:1256:33 */
  assign n3839 = n3632[3:2]; // extract
  /*# T80_MCode:1277:25 */
  assign n3840 = n3678[3:2]; // extract
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n3843 = n3840;
      59'b00000010000000000000000000000000000000000000000000000000000: n3843 = n3839;
      59'b00000001000000000000000000000000000000000000000000000000000: n3843 = n3838;
      59'b00000000100000000000000000000000000000000000000000000000000: n3843 = n3837;
      59'b00000000010000000000000000000000000000000000000000000000000: n3843 = n3836;
      59'b00000000001000000000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n3843 = 2'b11;
      59'b00000000000000000000010000000000000000000000000000000000000: n3843 = 2'b01;
      59'b00000000000000000000001000000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n3843 = n3835;
      59'b00000000000000000000000000010000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n3843 = n3834;
      59'b00000000000000000000000000000000000000010000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n3843 = n3833;
      59'b00000000000000000000000000000000000000000001000000000000000: n3843 = n3832;
      59'b00000000000000000000000000000000000000000000100000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n3843 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n3843 = 2'b00;
      default: n3843 = 2'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3852 = n3366;
      59'b00000000000100000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3852 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3852 = n3045;
      59'b00000000000000000000000100000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3852 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3852 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n3852 = n2857;
      59'b00000000000000000000000000000000100000000000000000000000000: n3852 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n3852 = n2802;
      59'b00000000000000000000000000000000001000000000000000000000000: n3852 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n3852 = n2739;
      59'b00000000000000000000000000000000000010000000000000000000000: n3852 = n2697;
      59'b00000000000000000000000000000000000001000000000000000000000: n3852 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n3852 = n2493;
      59'b00000000000000000000000000000000000000010000000000000000000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3852 = n2445;
      59'b00000000000000000000000000000000000000000001000000000000000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3852 = n2309;
      59'b00000000000000000000000000000000000000000000000100000000000: n3852 = n2271;
      59'b00000000000000000000000000000000000000000000000010000000000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3852 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3852 = n2035;
      59'b00000000000000000000000000000000000000000000000000000000010: n3852 = n2004;
      59'b00000000000000000000000000000000000000000000000000000000001: n3852 = 1'b1;
      default: n3852 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3855 = n3728;
      59'b00000100000000000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3855 = n2162;
      59'b00000000000000000000000000000000000000000000000000001000000: n3855 = n2142;
      59'b00000000000000000000000000000000000000000000000000000100000: n3855 = n2128;
      59'b00000000000000000000000000000000000000000000000000000010000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3855 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3855 = 1'b0;
      default: n3855 = 1'bX;
    endcase
  /*# T80_MCode:641:33 */
  assign n3856 = n2497[2:0]; // extract
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b01000000000000000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00100000000000000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00010000000000000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00001000000000000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000100000000000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000010000000000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000001000000000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000100000000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000010000000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000001000000000000000000000000000000000000000000000000: n3859 = n3368;
      59'b00000000000100000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000010000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000001000000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000100000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000010000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000001000000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000100000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000010000000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000001000000000000000000000000000000000000000: n3859 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000000010000000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000000001000000000000000000000000000000000000: n3859 = n3047;
      59'b00000000000000000000000100000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000000000010000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000000000001000000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000000000000100000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000000000000010000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000000000000001000000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000000000000000100000000000000000000000000000: n3859 = 3'b000;
      59'b00000000000000000000000000000010000000000000000000000000000: n3859 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n3859 = n2859;
      59'b00000000000000000000000000000000100000000000000000000000000: n3859 = n1839;
      59'b00000000000000000000000000000000010000000000000000000000000: n3859 = n2804;
      59'b00000000000000000000000000000000001000000000000000000000000: n3859 = n1839;
      59'b00000000000000000000000000000000000100000000000000000000000: n3859 = n2741;
      59'b00000000000000000000000000000000000010000000000000000000000: n3859 = n2699;
      59'b00000000000000000000000000000000000001000000000000000000000: n3859 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n3859 = n3856;
      59'b00000000000000000000000000000000000000010000000000000000000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000001000000000000000000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000100000000000000000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000010000000000000000: n3859 = n2447;
      59'b00000000000000000000000000000000000000000001000000000000000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000000100000000000000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000000010000000000000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000000001000000000000: n3859 = n2311;
      59'b00000000000000000000000000000000000000000000000100000000000: n3859 = n2273;
      59'b00000000000000000000000000000000000000000000000010000000000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000000000001000000000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000100000000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000010000000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000001000000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000100000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000010000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000001000: n3859 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000000100: n3859 = n2037;
      59'b00000000000000000000000000000000000000000000000000000000010: n3859 = n2006;
      59'b00000000000000000000000000000000000000000000000000000000001: n3859 = n1839;
      default: n3859 = 3'bX;
    endcase
  /*# T80_MCode:641:33 */
  assign n3860 = n2497[3]; // extract
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3863 = n3860;
      59'b00000000000000000000000000000000000000010000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3863 = n2449;
      59'b00000000000000000000000000000000000000000001000000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3863 = n2275;
      59'b00000000000000000000000000000000000000000000000010000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3863 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3863 = 1'b0;
      default: n3863 = 1'bX;
    endcase
  /*# T80_MCode:199:26 */
  assign n3864 = n1840[0]; // extract
  /*# T80_MCode:303:25 */
  assign n3865 = n2069[0]; // extract
  /*# T80_MCode:315:25 */
  assign n3866 = n2109[0]; // extract
  /*# T80_MCode:375:25 */
  assign n3867 = n2179[0]; // extract
  /*# T80_MCode:387:25 */
  assign n3868 = n2199[0]; // extract
  /*# T80_MCode:412:33 */
  assign n3869 = n2225[0]; // extract
  /*# T80_MCode:502:33 */
  assign n3870 = n2344[0]; // extract
  /*# T80_MCode:528:25 */
  assign n3871 = n2392[0]; // extract
  /*# T80_MCode:641:33 */
  assign n3872 = n2501[0]; // extract
  /*# T80_MCode:199:26 */
  assign n3873 = n1840[0]; // extract
  /*# T80_MCode:700:25 */
  assign n3874 = n2701[0]; // extract
  /*# T80_MCode:720:25 */
  assign n3875 = n2743[0]; // extract
  /*# T80_MCode:738:25 */
  assign n3877 = n2807[0]; // extract
  /*# T80_MCode:765:25 */
  assign n3879 = n2862[0]; // extract
  /*# T80_MCode:799:25 */
  assign n3880 = n2979[0]; // extract
  /*# T80_MCode:1094:33 */
  assign n3881 = n3371[0]; // extract
  /*# T80_MCode:1118:25 */
  assign n3882 = n3412[0]; // extract
  /*# T80_MCode:1143:33 */
  assign n3883 = n3508[0]; // extract
  /*# T80_MCode:1277:25 */
  assign n3884 = n3682[0]; // extract
  /*# T80_MCode:1313:33 */
  assign n3885 = n3748[0]; // extract
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3888 = n3885;
      59'b00001000000000000000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3888 = n3884;
      59'b00000010000000000000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3888 = n3883;
      59'b00000000010000000000000000000000000000000000000000000000000: n3888 = n3882;
      59'b00000000001000000000000000000000000000000000000000000000000: n3888 = n3881;
      59'b00000000000100000000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3888 = n3049;
      59'b00000000000000000000000100000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3888 = n3880;
      59'b00000000000000000000000000010000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3888 = n3879;
      59'b00000000000000000000000000000000100000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3888 = n3877;
      59'b00000000000000000000000000000000001000000000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3888 = n3875;
      59'b00000000000000000000000000000000000010000000000000000000000: n3888 = n3874;
      59'b00000000000000000000000000000000000001000000000000000000000: n3888 = n3873;
      59'b00000000000000000000000000000000000000100000000000000000000: n3888 = n3872;
      59'b00000000000000000000000000000000000000010000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3888 = n3871;
      59'b00000000000000000000000000000000000000000000100000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3888 = n3870;
      59'b00000000000000000000000000000000000000000000001000000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3888 = n3869;
      59'b00000000000000000000000000000000000000000000000001000000000: n3888 = n3868;
      59'b00000000000000000000000000000000000000000000000000100000000: n3888 = n3867;
      59'b00000000000000000000000000000000000000000000000000010000000: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3888 = n3866;
      59'b00000000000000000000000000000000000000000000000000000001000: n3888 = n3865;
      59'b00000000000000000000000000000000000000000000000000000000100: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3888 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3888 = n3864;
      default: n3888 = 1'bX;
    endcase
  /*# T80_MCode:199:26 */
  assign n3889 = n1840[2:1]; // extract
  /*# T80_MCode:303:25 */
  assign n3890 = n2069[2:1]; // extract
  /*# T80_MCode:315:25 */
  assign n3891 = n2109[2:1]; // extract
  /*# T80_MCode:375:25 */
  assign n3892 = n2179[2:1]; // extract
  /*# T80_MCode:387:25 */
  assign n3893 = n2199[2:1]; // extract
  /*# T80_MCode:412:33 */
  assign n3894 = n2225[2:1]; // extract
  /*# T80_MCode:502:33 */
  assign n3895 = n2344[2:1]; // extract
  /*# T80_MCode:528:25 */
  assign n3896 = n2392[2:1]; // extract
  /*# T80_MCode:641:33 */
  assign n3897 = n2501[2:1]; // extract
  /*# T80_MCode:199:26 */
  assign n3898 = n1840[2:1]; // extract
  /*# T80_MCode:700:25 */
  assign n3899 = n2701[2:1]; // extract
  /*# T80_MCode:720:25 */
  assign n3900 = n2743[2:1]; // extract
  /*# T80_MCode:738:25 */
  assign n3902 = n2807[2:1]; // extract
  /*# T80_MCode:765:25 */
  assign n3904 = n2862[2:1]; // extract
  /*# T80_MCode:799:25 */
  assign n3905 = n2979[2:1]; // extract
  /*# T80_MCode:1094:33 */
  assign n3906 = n3371[2:1]; // extract
  /*# T80_MCode:1118:25 */
  assign n3907 = n3412[2:1]; // extract
  /*# T80_MCode:1143:33 */
  assign n3908 = n3508[2:1]; // extract
  /*# T80_MCode:1277:25 */
  assign n3909 = n3682[2:1]; // extract
  /*# T80_MCode:1313:33 */
  assign n3910 = n3748[2:1]; // extract
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n3913 = n3910;
      59'b00001000000000000000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n3913 = n3909;
      59'b00000010000000000000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n3913 = n3908;
      59'b00000000010000000000000000000000000000000000000000000000000: n3913 = n3907;
      59'b00000000001000000000000000000000000000000000000000000000000: n3913 = n3906;
      59'b00000000000100000000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n3913 = n3051;
      59'b00000000000000000000000100000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n3913 = n3905;
      59'b00000000000000000000000000010000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n3913 = n3904;
      59'b00000000000000000000000000000000100000000000000000000000000: n3913 = 2'b01;
      59'b00000000000000000000000000000000010000000000000000000000000: n3913 = n3902;
      59'b00000000000000000000000000000000001000000000000000000000000: n3913 = 2'b01;
      59'b00000000000000000000000000000000000100000000000000000000000: n3913 = n3900;
      59'b00000000000000000000000000000000000010000000000000000000000: n3913 = n3899;
      59'b00000000000000000000000000000000000001000000000000000000000: n3913 = n3898;
      59'b00000000000000000000000000000000000000100000000000000000000: n3913 = n3897;
      59'b00000000000000000000000000000000000000010000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n3913 = n3896;
      59'b00000000000000000000000000000000000000000000100000000000000: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n3913 = n3895;
      59'b00000000000000000000000000000000000000000000001000000000000: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n3913 = n3894;
      59'b00000000000000000000000000000000000000000000000001000000000: n3913 = n3893;
      59'b00000000000000000000000000000000000000000000000000100000000: n3913 = n3892;
      59'b00000000000000000000000000000000000000000000000000010000000: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n3913 = n3891;
      59'b00000000000000000000000000000000000000000000000000000001000: n3913 = n3890;
      59'b00000000000000000000000000000000000000000000000000000000100: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n3913 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n3913 = n3889;
      default: n3913 = 2'bX;
    endcase
  /*# T80_MCode:375:25 */
  assign n3914 = n2179[3]; // extract
  /*# T80_MCode:387:25 */
  assign n3915 = n2199[3]; // extract
  /*# T80_MCode:412:33 */
  assign n3916 = n2225[3]; // extract
  /*# T80_MCode:502:33 */
  assign n3917 = n2344[3]; // extract
  /*# T80_MCode:528:25 */
  assign n3918 = n2392[3]; // extract
  /*# T80_MCode:641:33 */
  assign n3919 = n2501[3]; // extract
  /*# T80_MCode:738:25 */
  assign n3921 = n2807[3]; // extract
  /*# T80_MCode:765:25 */
  assign n3923 = n2862[3]; // extract
  /*# T80_MCode:799:25 */
  assign n3924 = n2979[3]; // extract
  /*# T80_MCode:1094:33 */
  assign n3925 = n3371[3]; // extract
  /*# T80_MCode:1118:25 */
  assign n3926 = n3412[3]; // extract
  /*# T80_MCode:1143:33 */
  assign n3927 = n3508[3]; // extract
  /*# T80_MCode:1277:25 */
  assign n3928 = n3682[3]; // extract
  /*# T80_MCode:1313:33 */
  assign n3929 = n3748[3]; // extract
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3932 = n3929;
      59'b00001000000000000000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3932 = n3928;
      59'b00000010000000000000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3932 = n3927;
      59'b00000000010000000000000000000000000000000000000000000000000: n3932 = n3926;
      59'b00000000001000000000000000000000000000000000000000000000000: n3932 = n3925;
      59'b00000000000100000000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3932 = n3053;
      59'b00000000000000000000000100000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3932 = n3924;
      59'b00000000000000000000000000010000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3932 = n3923;
      59'b00000000000000000000000000000000100000000000000000000000000: n3932 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n3932 = n3921;
      59'b00000000000000000000000000000000001000000000000000000000000: n3932 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3932 = n3919;
      59'b00000000000000000000000000000000000000010000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3932 = n3918;
      59'b00000000000000000000000000000000000000000000100000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3932 = n3917;
      59'b00000000000000000000000000000000000000000000001000000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3932 = n3916;
      59'b00000000000000000000000000000000000000000000000001000000000: n3932 = n3915;
      59'b00000000000000000000000000000000000000000000000000100000000: n3932 = n3914;
      59'b00000000000000000000000000000000000000000000000000010000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3932 = n2111;
      59'b00000000000000000000000000000000000000000000000000000001000: n3932 = n2071;
      59'b00000000000000000000000000000000000000000000000000000000100: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3932 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3932 = 1'b0;
      default: n3932 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b01000000000000000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00100000000000000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00010000000000000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00001000000000000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000100000000000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000010000000000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000001000000000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000100000000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000010000000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000001000000000000000000000000000000000000000000000000: n3938 = n3373;
      59'b00000000000100000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000010000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000001000000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000100000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000010000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000001000000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000100000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000010000000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000001000000000000000000000000000000000000000: n3938 = 4'b1000;
      59'b00000000000000000000100000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000000010000000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000000001000000000000000000000000000000000000: n3938 = n3056;
      59'b00000000000000000000000100000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000000000010000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000000000001000000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000000000000100000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000000000000010000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000000000000001000000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000000000000000100000000000000000000000000000: n3938 = n1849;
      59'b00000000000000000000000000000010000000000000000000000000000: n3938 = 4'b1100;
      59'b00000000000000000000000000000001000000000000000000000000000: n3938 = n2864;
      59'b00000000000000000000000000000000100000000000000000000000000: n3938 = 4'b0010;
      59'b00000000000000000000000000000000010000000000000000000000000: n3938 = n2809;
      59'b00000000000000000000000000000000001000000000000000000000000: n3938 = 4'b0000;
      59'b00000000000000000000000000000000000100000000000000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000010000000000000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000001000000000000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000100000000000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000010000000000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000001000000000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000100000000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000010000000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000001000000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000100000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000010000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000001000000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000100000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000010000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000001000000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000000100000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000000010000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000000001000000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000000000100000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000000000010000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000000000001000: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000000000000100: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000000000000010: n3938 = n1849;
      59'b00000000000000000000000000000000000000000000000000000000001: n3938 = n1849;
      default: n3938 = 4'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3946 = n3376;
      59'b00000000000100000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3946 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3946 = n3060;
      59'b00000000000000000000000100000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3946 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n3946 = n2867;
      59'b00000000000000000000000000000000100000000000000000000000000: n3946 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n3946 = n2812;
      59'b00000000000000000000000000000000001000000000000000000000000: n3946 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n3946 = n2746;
      59'b00000000000000000000000000000000000010000000000000000000000: n3946 = n2704;
      59'b00000000000000000000000000000000000001000000000000000000000: n3946 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3946 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3946 = 1'b0;
      default: n3946 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3951 = n2870;
      59'b00000000000000000000000000000000100000000000000000000000000: n3951 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n3951 = n2815;
      59'b00000000000000000000000000000000001000000000000000000000000: n3951 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3951 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3951 = 1'b0;
      default: n3951 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3954 = n3064;
      59'b00000000000000000000000100000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3954 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3954 = 1'b0;
      default: n3954 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b01000000000000000000000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00100000000000000000000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00010000000000000000000000000000000000000000000000000000000: n3957 = n3751;
      59'b00001000000000000000000000000000000000000000000000000000000: n3957 = n3731;
      59'b00000100000000000000000000000000000000000000000000000000000: n3957 = n3686;
      59'b00000010000000000000000000000000000000000000000000000000000: n3957 = n3635;
      59'b00000001000000000000000000000000000000000000000000000000000: n3957 = n3563;
      59'b00000000100000000000000000000000000000000000000000000000000: n3957 = n3511;
      59'b00000000010000000000000000000000000000000000000000000000000: n3957 = n3416;
      59'b00000000001000000000000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000100000000000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000010000000000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000001000000000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000100000000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000010000000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000001000000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000100000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000010000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000001000000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000010000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000001000000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000100000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000010000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000001000000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000100000000000000000000000000000000: n3957 = n2980;
      59'b00000000000000000000000000010000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000001000000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000100000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000010000000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n3957 = n2874;
      59'b00000000000000000000000000000000100000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000000010000000000000000000000000: n3957 = n2819;
      59'b00000000000000000000000000000000001000000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000000000100000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000000000010000000000000000000000: n3957 = n2707;
      59'b00000000000000000000000000000000000001000000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n3957 = n2507;
      59'b00000000000000000000000000000000000000010000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000000000000001000000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000000000000000100000000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000000000000000010000000000000000: n3957 = n2453;
      59'b00000000000000000000000000000000000000000001000000000000000: n3957 = n2396;
      59'b00000000000000000000000000000000000000000000100000000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000000000000000000010000000000000: n3957 = n2348;
      59'b00000000000000000000000000000000000000000000001000000000000: n3957 = n2315;
      59'b00000000000000000000000000000000000000000000000100000000000: n3957 = 3'b111;
      59'b00000000000000000000000000000000000000000000000010000000000: n3957 = n2228;
      59'b00000000000000000000000000000000000000000000000001000000000: n3957 = n2202;
      59'b00000000000000000000000000000000000000000000000000100000000: n3957 = n2182;
      59'b00000000000000000000000000000000000000000000000000010000000: n3957 = n2165;
      59'b00000000000000000000000000000000000000000000000000001000000: n3957 = n2145;
      59'b00000000000000000000000000000000000000000000000000000100000: n3957 = n2131;
      59'b00000000000000000000000000000000000000000000000000000010000: n3957 = n2114;
      59'b00000000000000000000000000000000000000000000000000000001000: n3957 = n2074;
      59'b00000000000000000000000000000000000000000000000000000000100: n3957 = n2040;
      59'b00000000000000000000000000000000000000000000000000000000010: n3957 = 3'b111;
      59'b00000000000000000000000000000000000000000000000000000000001: n3957 = 3'b111;
      default: n3957 = 3'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3960 = n3754;
      59'b00001000000000000000000000000000000000000000000000000000000: n3960 = n3734;
      59'b00000100000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3960 = 1'b0;
      default: n3960 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3963 = n3638;
      59'b00000001000000000000000000000000000000000000000000000000000: n3963 = n3566;
      59'b00000000100000000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3963 = n3192;
      59'b00000000000000000010000000000000000000000000000000000000000: n3963 = n3131;
      59'b00000000000000000001000000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3963 = n2982;
      59'b00000000000000000000000000010000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3963 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3963 = 1'b0;
      default: n3963 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3966 = n3379;
      59'b00000000000100000000000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3966 = n3341;
      59'b00000000000001000000000000000000000000000000000000000000000: n3966 = n3315;
      59'b00000000000000100000000000000000000000000000000000000000000: n3966 = n3288;
      59'b00000000000000010000000000000000000000000000000000000000000: n3966 = n3262;
      59'b00000000000000001000000000000000000000000000000000000000000: n3966 = n3235;
      59'b00000000000000000100000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3966 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3966 = 1'b0;
      default: n3966 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3970 = 1'b1;
      59'b00000000000010000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3970 = 1'b0;
      default: n3970 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3973 = n3514;
      59'b00000000010000000000000000000000000000000000000000000000000: n3973 = n3419;
      59'b00000000001000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3973 = 1'b0;
      default: n3973 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3976 = n3689;
      59'b00000010000000000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3976 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3976 = 1'b0;
      default: n3976 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3979 = n3641;
      59'b00000001000000000000000000000000000000000000000000000000000: n3979 = n3569;
      59'b00000000100000000000000000000000000000000000000000000000000: n3979 = n3517;
      59'b00000000010000000000000000000000000000000000000000000000000: n3979 = n3422;
      59'b00000000001000000000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3979 = n3195;
      59'b00000000000000000010000000000000000000000000000000000000000: n3979 = n3134;
      59'b00000000000000000001000000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3979 = n2984;
      59'b00000000000000000000000000010000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3979 = n2510;
      59'b00000000000000000000000000000000000000010000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3979 = n2351;
      59'b00000000000000000000000000000000000000000000001000000000000: n3979 = n2318;
      59'b00000000000000000000000000000000000000000000000100000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3979 = n2231;
      59'b00000000000000000000000000000000000000000000000001000000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3979 = n2168;
      59'b00000000000000000000000000000000000000000000000000001000000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3979 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3979 = 1'b0;
      default: n3979 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3982 = n3520;
      59'b00000000010000000000000000000000000000000000000000000000000: n3982 = n3425;
      59'b00000000001000000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3982 = n3198;
      59'b00000000000000000010000000000000000000000000000000000000000: n3982 = n3137;
      59'b00000000000000000001000000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3982 = n2513;
      59'b00000000000000000000000000000000000000010000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3982 = n2354;
      59'b00000000000000000000000000000000000000000000001000000000000: n3982 = n2321;
      59'b00000000000000000000000000000000000000000000000100000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3982 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3982 = 1'b0;
      default: n3982 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3986 = 1'b1;
      59'b00000000000000000000000000000000000000000000010000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3986 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3986 = 1'b0;
      default: n3986 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3990 = 1'b1;
      59'b00000000000000000000000000000000000000000010000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3990 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3990 = 1'b0;
      default: n3990 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3994 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3994 = 1'b1;
      default: n3994 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3998 = 1'b1;
      59'b00000000000000000000000000000000000000000100000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3998 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3998 = 1'b0;
      default: n3998 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4002 = 1'b1;
      59'b00000000000000000000000000000000000000001000000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4002 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4002 = 1'b0;
      default: n4002 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4005 = n3383;
      59'b00000000000100000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4005 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4005 = 1'b0;
      default: n4005 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4009 = 1'b1;
      59'b00000000000000000000000000000010000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4009 = 1'b0;
      default: n4009 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4013 = 1'b1;
      59'b00000000000000000000000000000100000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4013 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4013 = 1'b0;
      default: n4013 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4017 = 1'b1;
      59'b00000000000000000000000000001000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4017 = 1'b0;
      default: n4017 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4020 = n3067;
      59'b00000000000000000000000100000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4020 = n2234;
      59'b00000000000000000000000000000000000000000000000001000000000: n4020 = n2205;
      59'b00000000000000000000000000000000000000000000000000100000000: n4020 = n2185;
      59'b00000000000000000000000000000000000000000000000000010000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4020 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4020 = 2'b00;
      default: n4020 = 2'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4024 = 1'b1;
      59'b00000000000000000000000001000000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4024 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4024 = 1'b0;
      default: n4024 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4028 = 1'b1;
      59'b00000000000000000000000010000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4028 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4028 = 1'b0;
      default: n4028 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4032 = 1'b1;
      59'b00000000000000000000000000100000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4032 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4032 = 1'b0;
      default: n4032 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4035 = n3386;
      59'b00000000000100000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4035 = n3344;
      59'b00000000000001000000000000000000000000000000000000000000000: n4035 = n3318;
      59'b00000000000000100000000000000000000000000000000000000000000: n4035 = n3291;
      59'b00000000000000010000000000000000000000000000000000000000000: n4035 = n3265;
      59'b00000000000000001000000000000000000000000000000000000000000: n4035 = n3238;
      59'b00000000000000000100000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4035 = n3071;
      59'b00000000000000000000000100000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4035 = 1'b0;
      default: n4035 = 1'bX;
    endcase
  /*# T80_MCode:265:17 */
  always @*
    case (n3769)
      59'b10000000000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4038 = n3757;
      59'b00001000000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4038 = n3693;
      59'b00000010000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4038 = n3524;
      59'b00000000010000000000000000000000000000000000000000000000000: n4038 = n3429;
      59'b00000000001000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4038 = n2985;
      59'b00000000000000000000000000010000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4038 = n2877;
      59'b00000000000000000000000000000000100000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4038 = n2822;
      59'b00000000000000000000000000000000001000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4038 = n2517;
      59'b00000000000000000000000000000000000000010000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4038 = n2400;
      59'b00000000000000000000000000000000000000000000100000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4038 = n2358;
      59'b00000000000000000000000000000000000000000000001000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4038 = n2237;
      59'b00000000000000000000000000000000000000000000000001000000000: n4038 = n2208;
      59'b00000000000000000000000000000000000000000000000000100000000: n4038 = n2188;
      59'b00000000000000000000000000000000000000000000000000010000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4038 = n2117;
      59'b00000000000000000000000000000000000000000000000000000001000: n4038 = n2077;
      59'b00000000000000000000000000000000000000000000000000000000100: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4038 = 1'b0;
      default: n4038 = 1'bX;
    endcase
  /*# T80_MCode:257:17 */
  assign n4040 = iset == 2'b00;
  /*# T80_MCode:1356:54 */
  assign n4041 = ir[2:0]; // extract
  /*# T80_MCode:1357:54 */
  assign n4042 = ir[2:0]; // extract
  /*# T80_MCode:1376:44 */
  assign n4044 = xy_state == 2'b00;
  /*# T80_MCode:1377:51 */
  assign n4046 = mcycle == 3'b001;
  /*# T80_MCode:1377:41 */
  assign n4049 = n4046 ? 1'b1 : 1'b0;
  /*# T80_MCode:1377:41 */
  assign n4051 = n4046 ? 4'b1000 : n1849;
  /*# T80_MCode:1377:41 */
  assign n4054 = n4046 ? 1'b1 : 1'b0;
  /*# T80_MCode:1386:46 */
  assign n4055 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1387:41 */
  assign n4057 = n4055 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1387:48 */
  assign n4059 = n4055 == 31'b0000000000000000000000000000111;
  /*# T80_MCode:1387:48 */
  assign n4060 = n4057 | n4059;
  /*# T80_MCode:1389:41 */
  assign n4062 = n4055 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1395:41 */
  assign n4064 = n4055 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1386:41 */
  assign n4065 = {n4064, n4062, n4060};
  /*# T80_MCode:1386:41 */
  always @*
    case (n4065)
      3'b100: n4067 = n1846;
      3'b010: n4067 = 3'b100;
      3'b001: n4067 = n1846;
      default: n4067 = n1846;
    endcase
  /*# T80_MCode:1386:41 */
  always @*
    case (n4065)
      3'b100: n4070 = 1'b0;
      3'b010: n4070 = 1'b1;
      3'b001: n4070 = 1'b0;
      default: n4070 = 1'b0;
    endcase
  /*# T80_MCode:1386:41 */
  always @*
    case (n4065)
      3'b100: n4072 = n1849;
      3'b010: n4072 = 4'b1000;
      3'b001: n4072 = n1849;
      default: n4072 = n1849;
    endcase
  /*# T80_MCode:1386:41 */
  always @*
    case (n4065)
      3'b100: n4075 = 1'b0;
      3'b010: n4075 = 1'b1;
      3'b001: n4075 = 1'b0;
      default: n4075 = 1'b0;
    endcase
  /*# T80_MCode:1386:41 */
  always @*
    case (n4065)
      3'b100: n4079 = 3'b111;
      3'b010: n4079 = 3'b010;
      3'b001: n4079 = 3'b010;
      default: n4079 = 3'b111;
    endcase
  /*# T80_MCode:1386:41 */
  always @*
    case (n4065)
      3'b100: n4082 = 1'b1;
      3'b010: n4082 = 1'b0;
      3'b001: n4082 = 1'b0;
      default: n4082 = 1'b0;
    endcase
  /*# T80_MCode:1376:33 */
  assign n4085 = n4044 ? 3'b001 : 3'b011;
  /*# T80_MCode:1376:33 */
  assign n4086 = n4044 ? n1846 : n4067;
  /*# T80_MCode:1376:33 */
  assign n4087 = n4044 ? n4049 : n4070;
  /*# T80_MCode:1376:33 */
  assign n4088 = n4044 ? n4051 : n4072;
  /*# T80_MCode:1376:33 */
  assign n4089 = n4044 ? n4054 : n4075;
  /*# T80_MCode:1376:33 */
  assign n4091 = n4044 ? 3'b111 : n4079;
  /*# T80_MCode:1376:33 */
  assign n4093 = n4044 ? 1'b0 : n4082;
  /*# T80_MCode:1376:33 */
  assign n4096 = n4044 ? 1'b0 : 1'b1;
  /*# T80_MCode:1360:25 */
  assign n4098 = ir == 8'b00000000;
  /*# T80_MCode:1360:40 */
  assign n4100 = ir == 8'b00000001;
  /*# T80_MCode:1360:40 */
  assign n4101 = n4098 | n4100;
  /*# T80_MCode:1360:51 */
  assign n4103 = ir == 8'b00000010;
  /*# T80_MCode:1360:51 */
  assign n4104 = n4101 | n4103;
  /*# T80_MCode:1360:62 */
  assign n4106 = ir == 8'b00000011;
  /*# T80_MCode:1360:62 */
  assign n4107 = n4104 | n4106;
  /*# T80_MCode:1360:73 */
  assign n4109 = ir == 8'b00000100;
  /*# T80_MCode:1360:73 */
  assign n4110 = n4107 | n4109;
  /*# T80_MCode:1360:84 */
  assign n4112 = ir == 8'b00000101;
  /*# T80_MCode:1360:84 */
  assign n4113 = n4110 | n4112;
  /*# T80_MCode:1360:95 */
  assign n4115 = ir == 8'b00000111;
  /*# T80_MCode:1360:95 */
  assign n4116 = n4113 | n4115;
  /*# T80_MCode:1361:33 */
  assign n4118 = ir == 8'b00010000;
  /*# T80_MCode:1361:33 */
  assign n4119 = n4116 | n4118;
  /*# T80_MCode:1361:44 */
  assign n4121 = ir == 8'b00010001;
  /*# T80_MCode:1361:44 */
  assign n4122 = n4119 | n4121;
  /*# T80_MCode:1361:55 */
  assign n4124 = ir == 8'b00010010;
  /*# T80_MCode:1361:55 */
  assign n4125 = n4122 | n4124;
  /*# T80_MCode:1361:66 */
  assign n4127 = ir == 8'b00010011;
  /*# T80_MCode:1361:66 */
  assign n4128 = n4125 | n4127;
  /*# T80_MCode:1361:77 */
  assign n4130 = ir == 8'b00010100;
  /*# T80_MCode:1361:77 */
  assign n4131 = n4128 | n4130;
  /*# T80_MCode:1361:88 */
  assign n4133 = ir == 8'b00010101;
  /*# T80_MCode:1361:88 */
  assign n4134 = n4131 | n4133;
  /*# T80_MCode:1361:99 */
  assign n4136 = ir == 8'b00010111;
  /*# T80_MCode:1361:99 */
  assign n4137 = n4134 | n4136;
  /*# T80_MCode:1362:33 */
  assign n4139 = ir == 8'b00001000;
  /*# T80_MCode:1362:33 */
  assign n4140 = n4137 | n4139;
  /*# T80_MCode:1362:44 */
  assign n4142 = ir == 8'b00001001;
  /*# T80_MCode:1362:44 */
  assign n4143 = n4140 | n4142;
  /*# T80_MCode:1362:55 */
  assign n4145 = ir == 8'b00001010;
  /*# T80_MCode:1362:55 */
  assign n4146 = n4143 | n4145;
  /*# T80_MCode:1362:66 */
  assign n4148 = ir == 8'b00001011;
  /*# T80_MCode:1362:66 */
  assign n4149 = n4146 | n4148;
  /*# T80_MCode:1362:77 */
  assign n4151 = ir == 8'b00001100;
  /*# T80_MCode:1362:77 */
  assign n4152 = n4149 | n4151;
  /*# T80_MCode:1362:88 */
  assign n4154 = ir == 8'b00001101;
  /*# T80_MCode:1362:88 */
  assign n4155 = n4152 | n4154;
  /*# T80_MCode:1362:99 */
  assign n4157 = ir == 8'b00001111;
  /*# T80_MCode:1362:99 */
  assign n4158 = n4155 | n4157;
  /*# T80_MCode:1363:33 */
  assign n4160 = ir == 8'b00011000;
  /*# T80_MCode:1363:33 */
  assign n4161 = n4158 | n4160;
  /*# T80_MCode:1363:44 */
  assign n4163 = ir == 8'b00011001;
  /*# T80_MCode:1363:44 */
  assign n4164 = n4161 | n4163;
  /*# T80_MCode:1363:55 */
  assign n4166 = ir == 8'b00011010;
  /*# T80_MCode:1363:55 */
  assign n4167 = n4164 | n4166;
  /*# T80_MCode:1363:66 */
  assign n4169 = ir == 8'b00011011;
  /*# T80_MCode:1363:66 */
  assign n4170 = n4167 | n4169;
  /*# T80_MCode:1363:77 */
  assign n4172 = ir == 8'b00011100;
  /*# T80_MCode:1363:77 */
  assign n4173 = n4170 | n4172;
  /*# T80_MCode:1363:88 */
  assign n4175 = ir == 8'b00011101;
  /*# T80_MCode:1363:88 */
  assign n4176 = n4173 | n4175;
  /*# T80_MCode:1363:99 */
  assign n4178 = ir == 8'b00011111;
  /*# T80_MCode:1363:99 */
  assign n4179 = n4176 | n4178;
  /*# T80_MCode:1364:33 */
  assign n4181 = ir == 8'b00100000;
  /*# T80_MCode:1364:33 */
  assign n4182 = n4179 | n4181;
  /*# T80_MCode:1364:44 */
  assign n4184 = ir == 8'b00100001;
  /*# T80_MCode:1364:44 */
  assign n4185 = n4182 | n4184;
  /*# T80_MCode:1364:55 */
  assign n4187 = ir == 8'b00100010;
  /*# T80_MCode:1364:55 */
  assign n4188 = n4185 | n4187;
  /*# T80_MCode:1364:66 */
  assign n4190 = ir == 8'b00100011;
  /*# T80_MCode:1364:66 */
  assign n4191 = n4188 | n4190;
  /*# T80_MCode:1364:77 */
  assign n4193 = ir == 8'b00100100;
  /*# T80_MCode:1364:77 */
  assign n4194 = n4191 | n4193;
  /*# T80_MCode:1364:88 */
  assign n4196 = ir == 8'b00100101;
  /*# T80_MCode:1364:88 */
  assign n4197 = n4194 | n4196;
  /*# T80_MCode:1364:99 */
  assign n4199 = ir == 8'b00100111;
  /*# T80_MCode:1364:99 */
  assign n4200 = n4197 | n4199;
  /*# T80_MCode:1365:33 */
  assign n4202 = ir == 8'b00101000;
  /*# T80_MCode:1365:33 */
  assign n4203 = n4200 | n4202;
  /*# T80_MCode:1365:44 */
  assign n4205 = ir == 8'b00101001;
  /*# T80_MCode:1365:44 */
  assign n4206 = n4203 | n4205;
  /*# T80_MCode:1365:55 */
  assign n4208 = ir == 8'b00101010;
  /*# T80_MCode:1365:55 */
  assign n4209 = n4206 | n4208;
  /*# T80_MCode:1365:66 */
  assign n4211 = ir == 8'b00101011;
  /*# T80_MCode:1365:66 */
  assign n4212 = n4209 | n4211;
  /*# T80_MCode:1365:77 */
  assign n4214 = ir == 8'b00101100;
  /*# T80_MCode:1365:77 */
  assign n4215 = n4212 | n4214;
  /*# T80_MCode:1365:88 */
  assign n4217 = ir == 8'b00101101;
  /*# T80_MCode:1365:88 */
  assign n4218 = n4215 | n4217;
  /*# T80_MCode:1365:99 */
  assign n4220 = ir == 8'b00101111;
  /*# T80_MCode:1365:99 */
  assign n4221 = n4218 | n4220;
  /*# T80_MCode:1366:33 */
  assign n4223 = ir == 8'b00110000;
  /*# T80_MCode:1366:33 */
  assign n4224 = n4221 | n4223;
  /*# T80_MCode:1366:44 */
  assign n4226 = ir == 8'b00110001;
  /*# T80_MCode:1366:44 */
  assign n4227 = n4224 | n4226;
  /*# T80_MCode:1366:55 */
  assign n4229 = ir == 8'b00110010;
  /*# T80_MCode:1366:55 */
  assign n4230 = n4227 | n4229;
  /*# T80_MCode:1366:66 */
  assign n4232 = ir == 8'b00110011;
  /*# T80_MCode:1366:66 */
  assign n4233 = n4230 | n4232;
  /*# T80_MCode:1366:77 */
  assign n4235 = ir == 8'b00110100;
  /*# T80_MCode:1366:77 */
  assign n4236 = n4233 | n4235;
  /*# T80_MCode:1366:88 */
  assign n4238 = ir == 8'b00110101;
  /*# T80_MCode:1366:88 */
  assign n4239 = n4236 | n4238;
  /*# T80_MCode:1366:99 */
  assign n4241 = ir == 8'b00110111;
  /*# T80_MCode:1366:99 */
  assign n4242 = n4239 | n4241;
  /*# T80_MCode:1367:33 */
  assign n4244 = ir == 8'b00111000;
  /*# T80_MCode:1367:33 */
  assign n4245 = n4242 | n4244;
  /*# T80_MCode:1367:44 */
  assign n4247 = ir == 8'b00111001;
  /*# T80_MCode:1367:44 */
  assign n4248 = n4245 | n4247;
  /*# T80_MCode:1367:55 */
  assign n4250 = ir == 8'b00111010;
  /*# T80_MCode:1367:55 */
  assign n4251 = n4248 | n4250;
  /*# T80_MCode:1367:66 */
  assign n4253 = ir == 8'b00111011;
  /*# T80_MCode:1367:66 */
  assign n4254 = n4251 | n4253;
  /*# T80_MCode:1367:77 */
  assign n4256 = ir == 8'b00111100;
  /*# T80_MCode:1367:77 */
  assign n4257 = n4254 | n4256;
  /*# T80_MCode:1367:88 */
  assign n4259 = ir == 8'b00111101;
  /*# T80_MCode:1367:88 */
  assign n4260 = n4257 | n4259;
  /*# T80_MCode:1367:99 */
  assign n4262 = ir == 8'b00111111;
  /*# T80_MCode:1367:99 */
  assign n4263 = n4260 | n4262;
  /*# T80_MCode:1411:38 */
  assign n4264 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1412:33 */
  assign n4266 = n4264 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1412:40 */
  assign n4268 = n4264 == 31'b0000000000000000000000000000111;
  /*# T80_MCode:1412:40 */
  assign n4269 = n4266 | n4268;
  /*# T80_MCode:1414:33 */
  assign n4271 = n4264 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1420:33 */
  assign n4273 = n4264 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1411:33 */
  assign n4274 = {n4273, n4271, n4269};
  /*# T80_MCode:1411:33 */
  always @*
    case (n4274)
      3'b100: n4276 = n1846;
      3'b010: n4276 = 3'b100;
      3'b001: n4276 = n1846;
      default: n4276 = n1846;
    endcase
  /*# T80_MCode:1411:33 */
  always @*
    case (n4274)
      3'b100: n4279 = 1'b0;
      3'b010: n4279 = 1'b1;
      3'b001: n4279 = 1'b0;
      default: n4279 = 1'b0;
    endcase
  /*# T80_MCode:1411:33 */
  always @*
    case (n4274)
      3'b100: n4281 = n1849;
      3'b010: n4281 = 4'b1000;
      3'b001: n4281 = n1849;
      default: n4281 = n1849;
    endcase
  /*# T80_MCode:1411:33 */
  always @*
    case (n4274)
      3'b100: n4284 = 1'b0;
      3'b010: n4284 = 1'b1;
      3'b001: n4284 = 1'b0;
      default: n4284 = 1'b0;
    endcase
  /*# T80_MCode:1411:33 */
  always @*
    case (n4274)
      3'b100: n4288 = 3'b111;
      3'b010: n4288 = 3'b010;
      3'b001: n4288 = 3'b010;
      default: n4288 = 3'b111;
    endcase
  /*# T80_MCode:1411:33 */
  always @*
    case (n4274)
      3'b100: n4291 = 1'b1;
      3'b010: n4291 = 1'b0;
      3'b001: n4291 = 1'b0;
      default: n4291 = 1'b0;
    endcase
  /*# T80_MCode:1401:25 */
  assign n4293 = ir == 8'b00000110;
  /*# T80_MCode:1401:40 */
  assign n4295 = ir == 8'b00010110;
  /*# T80_MCode:1401:40 */
  assign n4296 = n4293 | n4295;
  /*# T80_MCode:1401:51 */
  assign n4298 = ir == 8'b00001110;
  /*# T80_MCode:1401:51 */
  assign n4299 = n4296 | n4298;
  /*# T80_MCode:1401:62 */
  assign n4301 = ir == 8'b00011110;
  /*# T80_MCode:1401:62 */
  assign n4302 = n4299 | n4301;
  /*# T80_MCode:1401:73 */
  assign n4304 = ir == 8'b00101110;
  /*# T80_MCode:1401:73 */
  assign n4305 = n4302 | n4304;
  /*# T80_MCode:1401:84 */
  assign n4307 = ir == 8'b00111110;
  /*# T80_MCode:1401:84 */
  assign n4308 = n4305 | n4307;
  /*# T80_MCode:1401:95 */
  assign n4310 = ir == 8'b00100110;
  /*# T80_MCode:1401:95 */
  assign n4311 = n4308 | n4310;
  /*# T80_MCode:1401:106 */
  assign n4313 = ir == 8'b00110110;
  /*# T80_MCode:1401:106 */
  assign n4314 = n4311 | n4313;
  /*# T80_MCode:1433:44 */
  assign n4316 = xy_state == 2'b00;
  /*# T80_MCode:1434:51 */
  assign n4318 = mcycle == 3'b001;
  /*# T80_MCode:1435:72 */
  assign n4319 = ir[2:0]; // extract
  /*# T80_MCode:1433:33 */
  assign n4320 = n4343 ? n4319 : n4042;
  /*# T80_MCode:1434:41 */
  assign n4322 = n4318 ? 4'b1001 : n1849;
  /*# T80_MCode:1442:46 */
  assign n4323 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1443:41 */
  assign n4325 = n4323 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1443:48 */
  assign n4327 = n4323 == 31'b0000000000000000000000000000111;
  /*# T80_MCode:1443:48 */
  assign n4328 = n4325 | n4327;
  /*# T80_MCode:1445:41 */
  assign n4330 = n4323 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1442:41 */
  assign n4331 = {n4330, n4328};
  /*# T80_MCode:1442:41 */
  always @*
    case (n4331)
      2'b10: n4333 = 3'b100;
      2'b01: n4333 = n1846;
      default: n4333 = n1846;
    endcase
  /*# T80_MCode:1442:41 */
  always @*
    case (n4331)
      2'b10: n4335 = 4'b1001;
      2'b01: n4335 = n1849;
      default: n4335 = n1849;
    endcase
  /*# T80_MCode:1442:41 */
  always @*
    case (n4331)
      2'b10: n4338 = 3'b111;
      2'b01: n4338 = 3'b010;
      default: n4338 = 3'b111;
    endcase
  /*# T80_MCode:1433:33 */
  assign n4341 = n4316 ? 3'b001 : 3'b010;
  /*# T80_MCode:1433:33 */
  assign n4342 = n4316 ? n1846 : n4333;
  /*# T80_MCode:1433:33 */
  assign n4343 = n4318 & n4316;
  /*# T80_MCode:1433:33 */
  assign n4344 = n4316 ? n4322 : n4335;
  /*# T80_MCode:1433:33 */
  assign n4346 = n4316 ? 3'b111 : n4338;
  /*# T80_MCode:1433:33 */
  assign n4349 = n4316 ? 1'b0 : 1'b1;
  /*# T80_MCode:1424:25 */
  assign n4351 = ir == 8'b01000000;
  /*# T80_MCode:1424:40 */
  assign n4353 = ir == 8'b01000001;
  /*# T80_MCode:1424:40 */
  assign n4354 = n4351 | n4353;
  /*# T80_MCode:1424:51 */
  assign n4356 = ir == 8'b01000010;
  /*# T80_MCode:1424:51 */
  assign n4357 = n4354 | n4356;
  /*# T80_MCode:1424:62 */
  assign n4359 = ir == 8'b01000011;
  /*# T80_MCode:1424:62 */
  assign n4360 = n4357 | n4359;
  /*# T80_MCode:1424:73 */
  assign n4362 = ir == 8'b01000100;
  /*# T80_MCode:1424:73 */
  assign n4363 = n4360 | n4362;
  /*# T80_MCode:1424:84 */
  assign n4365 = ir == 8'b01000101;
  /*# T80_MCode:1424:84 */
  assign n4366 = n4363 | n4365;
  /*# T80_MCode:1424:95 */
  assign n4368 = ir == 8'b01000111;
  /*# T80_MCode:1424:95 */
  assign n4369 = n4366 | n4368;
  /*# T80_MCode:1425:33 */
  assign n4371 = ir == 8'b01001000;
  /*# T80_MCode:1425:33 */
  assign n4372 = n4369 | n4371;
  /*# T80_MCode:1425:44 */
  assign n4374 = ir == 8'b01001001;
  /*# T80_MCode:1425:44 */
  assign n4375 = n4372 | n4374;
  /*# T80_MCode:1425:55 */
  assign n4377 = ir == 8'b01001010;
  /*# T80_MCode:1425:55 */
  assign n4378 = n4375 | n4377;
  /*# T80_MCode:1425:66 */
  assign n4380 = ir == 8'b01001011;
  /*# T80_MCode:1425:66 */
  assign n4381 = n4378 | n4380;
  /*# T80_MCode:1425:77 */
  assign n4383 = ir == 8'b01001100;
  /*# T80_MCode:1425:77 */
  assign n4384 = n4381 | n4383;
  /*# T80_MCode:1425:88 */
  assign n4386 = ir == 8'b01001101;
  /*# T80_MCode:1425:88 */
  assign n4387 = n4384 | n4386;
  /*# T80_MCode:1425:99 */
  assign n4389 = ir == 8'b01001111;
  /*# T80_MCode:1425:99 */
  assign n4390 = n4387 | n4389;
  /*# T80_MCode:1426:33 */
  assign n4392 = ir == 8'b01010000;
  /*# T80_MCode:1426:33 */
  assign n4393 = n4390 | n4392;
  /*# T80_MCode:1426:44 */
  assign n4395 = ir == 8'b01010001;
  /*# T80_MCode:1426:44 */
  assign n4396 = n4393 | n4395;
  /*# T80_MCode:1426:55 */
  assign n4398 = ir == 8'b01010010;
  /*# T80_MCode:1426:55 */
  assign n4399 = n4396 | n4398;
  /*# T80_MCode:1426:66 */
  assign n4401 = ir == 8'b01010011;
  /*# T80_MCode:1426:66 */
  assign n4402 = n4399 | n4401;
  /*# T80_MCode:1426:77 */
  assign n4404 = ir == 8'b01010100;
  /*# T80_MCode:1426:77 */
  assign n4405 = n4402 | n4404;
  /*# T80_MCode:1426:88 */
  assign n4407 = ir == 8'b01010101;
  /*# T80_MCode:1426:88 */
  assign n4408 = n4405 | n4407;
  /*# T80_MCode:1426:99 */
  assign n4410 = ir == 8'b01010111;
  /*# T80_MCode:1426:99 */
  assign n4411 = n4408 | n4410;
  /*# T80_MCode:1427:33 */
  assign n4413 = ir == 8'b01011000;
  /*# T80_MCode:1427:33 */
  assign n4414 = n4411 | n4413;
  /*# T80_MCode:1427:44 */
  assign n4416 = ir == 8'b01011001;
  /*# T80_MCode:1427:44 */
  assign n4417 = n4414 | n4416;
  /*# T80_MCode:1427:55 */
  assign n4419 = ir == 8'b01011010;
  /*# T80_MCode:1427:55 */
  assign n4420 = n4417 | n4419;
  /*# T80_MCode:1427:66 */
  assign n4422 = ir == 8'b01011011;
  /*# T80_MCode:1427:66 */
  assign n4423 = n4420 | n4422;
  /*# T80_MCode:1427:77 */
  assign n4425 = ir == 8'b01011100;
  /*# T80_MCode:1427:77 */
  assign n4426 = n4423 | n4425;
  /*# T80_MCode:1427:88 */
  assign n4428 = ir == 8'b01011101;
  /*# T80_MCode:1427:88 */
  assign n4429 = n4426 | n4428;
  /*# T80_MCode:1427:99 */
  assign n4431 = ir == 8'b01011111;
  /*# T80_MCode:1427:99 */
  assign n4432 = n4429 | n4431;
  /*# T80_MCode:1428:33 */
  assign n4434 = ir == 8'b01100000;
  /*# T80_MCode:1428:33 */
  assign n4435 = n4432 | n4434;
  /*# T80_MCode:1428:44 */
  assign n4437 = ir == 8'b01100001;
  /*# T80_MCode:1428:44 */
  assign n4438 = n4435 | n4437;
  /*# T80_MCode:1428:55 */
  assign n4440 = ir == 8'b01100010;
  /*# T80_MCode:1428:55 */
  assign n4441 = n4438 | n4440;
  /*# T80_MCode:1428:66 */
  assign n4443 = ir == 8'b01100011;
  /*# T80_MCode:1428:66 */
  assign n4444 = n4441 | n4443;
  /*# T80_MCode:1428:77 */
  assign n4446 = ir == 8'b01100100;
  /*# T80_MCode:1428:77 */
  assign n4447 = n4444 | n4446;
  /*# T80_MCode:1428:88 */
  assign n4449 = ir == 8'b01100101;
  /*# T80_MCode:1428:88 */
  assign n4450 = n4447 | n4449;
  /*# T80_MCode:1428:99 */
  assign n4452 = ir == 8'b01100111;
  /*# T80_MCode:1428:99 */
  assign n4453 = n4450 | n4452;
  /*# T80_MCode:1429:33 */
  assign n4455 = ir == 8'b01101000;
  /*# T80_MCode:1429:33 */
  assign n4456 = n4453 | n4455;
  /*# T80_MCode:1429:44 */
  assign n4458 = ir == 8'b01101001;
  /*# T80_MCode:1429:44 */
  assign n4459 = n4456 | n4458;
  /*# T80_MCode:1429:55 */
  assign n4461 = ir == 8'b01101010;
  /*# T80_MCode:1429:55 */
  assign n4462 = n4459 | n4461;
  /*# T80_MCode:1429:66 */
  assign n4464 = ir == 8'b01101011;
  /*# T80_MCode:1429:66 */
  assign n4465 = n4462 | n4464;
  /*# T80_MCode:1429:77 */
  assign n4467 = ir == 8'b01101100;
  /*# T80_MCode:1429:77 */
  assign n4468 = n4465 | n4467;
  /*# T80_MCode:1429:88 */
  assign n4470 = ir == 8'b01101101;
  /*# T80_MCode:1429:88 */
  assign n4471 = n4468 | n4470;
  /*# T80_MCode:1429:99 */
  assign n4473 = ir == 8'b01101111;
  /*# T80_MCode:1429:99 */
  assign n4474 = n4471 | n4473;
  /*# T80_MCode:1430:33 */
  assign n4476 = ir == 8'b01110000;
  /*# T80_MCode:1430:33 */
  assign n4477 = n4474 | n4476;
  /*# T80_MCode:1430:44 */
  assign n4479 = ir == 8'b01110001;
  /*# T80_MCode:1430:44 */
  assign n4480 = n4477 | n4479;
  /*# T80_MCode:1430:55 */
  assign n4482 = ir == 8'b01110010;
  /*# T80_MCode:1430:55 */
  assign n4483 = n4480 | n4482;
  /*# T80_MCode:1430:66 */
  assign n4485 = ir == 8'b01110011;
  /*# T80_MCode:1430:66 */
  assign n4486 = n4483 | n4485;
  /*# T80_MCode:1430:77 */
  assign n4488 = ir == 8'b01110100;
  /*# T80_MCode:1430:77 */
  assign n4489 = n4486 | n4488;
  /*# T80_MCode:1430:88 */
  assign n4491 = ir == 8'b01110101;
  /*# T80_MCode:1430:88 */
  assign n4492 = n4489 | n4491;
  /*# T80_MCode:1430:99 */
  assign n4494 = ir == 8'b01110111;
  /*# T80_MCode:1430:99 */
  assign n4495 = n4492 | n4494;
  /*# T80_MCode:1431:33 */
  assign n4497 = ir == 8'b01111000;
  /*# T80_MCode:1431:33 */
  assign n4498 = n4495 | n4497;
  /*# T80_MCode:1431:44 */
  assign n4500 = ir == 8'b01111001;
  /*# T80_MCode:1431:44 */
  assign n4501 = n4498 | n4500;
  /*# T80_MCode:1431:55 */
  assign n4503 = ir == 8'b01111010;
  /*# T80_MCode:1431:55 */
  assign n4504 = n4501 | n4503;
  /*# T80_MCode:1431:66 */
  assign n4506 = ir == 8'b01111011;
  /*# T80_MCode:1431:66 */
  assign n4507 = n4504 | n4506;
  /*# T80_MCode:1431:77 */
  assign n4509 = ir == 8'b01111100;
  /*# T80_MCode:1431:77 */
  assign n4510 = n4507 | n4509;
  /*# T80_MCode:1431:88 */
  assign n4512 = ir == 8'b01111101;
  /*# T80_MCode:1431:88 */
  assign n4513 = n4510 | n4512;
  /*# T80_MCode:1431:99 */
  assign n4515 = ir == 8'b01111111;
  /*# T80_MCode:1431:99 */
  assign n4516 = n4513 | n4515;
  /*# T80_MCode:1455:38 */
  assign n4517 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1456:33 */
  assign n4519 = n4517 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1456:40 */
  assign n4521 = n4517 == 31'b0000000000000000000000000000111;
  /*# T80_MCode:1456:40 */
  assign n4522 = n4519 | n4521;
  /*# T80_MCode:1458:33 */
  assign n4524 = n4517 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1455:33 */
  assign n4525 = {n4524, n4522};
  /*# T80_MCode:1455:33 */
  always @*
    case (n4525)
      2'b10: n4527 = 3'b100;
      2'b01: n4527 = n1846;
      default: n4527 = n1846;
    endcase
  /*# T80_MCode:1455:33 */
  always @*
    case (n4525)
      2'b10: n4529 = 4'b1001;
      2'b01: n4529 = n1849;
      default: n4529 = n1849;
    endcase
  /*# T80_MCode:1455:33 */
  always @*
    case (n4525)
      2'b10: n4532 = 3'b111;
      2'b01: n4532 = 3'b010;
      default: n4532 = 3'b111;
    endcase
  /*# T80_MCode:1452:25 */
  assign n4534 = ir == 8'b01000110;
  /*# T80_MCode:1452:40 */
  assign n4536 = ir == 8'b01001110;
  /*# T80_MCode:1452:40 */
  assign n4537 = n4534 | n4536;
  /*# T80_MCode:1452:51 */
  assign n4539 = ir == 8'b01010110;
  /*# T80_MCode:1452:51 */
  assign n4540 = n4537 | n4539;
  /*# T80_MCode:1452:62 */
  assign n4542 = ir == 8'b01011110;
  /*# T80_MCode:1452:62 */
  assign n4543 = n4540 | n4542;
  /*# T80_MCode:1452:73 */
  assign n4545 = ir == 8'b01100110;
  /*# T80_MCode:1452:73 */
  assign n4546 = n4543 | n4545;
  /*# T80_MCode:1452:84 */
  assign n4548 = ir == 8'b01101110;
  /*# T80_MCode:1452:84 */
  assign n4549 = n4546 | n4548;
  /*# T80_MCode:1452:95 */
  assign n4551 = ir == 8'b01110110;
  /*# T80_MCode:1452:95 */
  assign n4552 = n4549 | n4551;
  /*# T80_MCode:1452:106 */
  assign n4554 = ir == 8'b01111110;
  /*# T80_MCode:1452:106 */
  assign n4555 = n4552 | n4554;
  /*# T80_MCode:1472:44 */
  assign n4557 = xy_state == 2'b00;
  /*# T80_MCode:1473:51 */
  assign n4559 = mcycle == 3'b001;
  /*# T80_MCode:1473:41 */
  assign n4562 = n4559 ? 1'b1 : 1'b0;
  /*# T80_MCode:1473:41 */
  assign n4564 = n4559 ? 4'b1010 : n1849;
  /*# T80_MCode:1473:41 */
  assign n4567 = n4559 ? 1'b1 : 1'b0;
  /*# T80_MCode:1482:46 */
  assign n4568 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1483:41 */
  assign n4570 = n4568 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1483:48 */
  assign n4572 = n4568 == 31'b0000000000000000000000000000111;
  /*# T80_MCode:1483:48 */
  assign n4573 = n4570 | n4572;
  /*# T80_MCode:1485:41 */
  assign n4575 = n4568 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1491:41 */
  assign n4577 = n4568 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1482:41 */
  assign n4578 = {n4577, n4575, n4573};
  /*# T80_MCode:1482:41 */
  always @*
    case (n4578)
      3'b100: n4580 = n1846;
      3'b010: n4580 = 3'b100;
      3'b001: n4580 = n1846;
      default: n4580 = n1846;
    endcase
  /*# T80_MCode:1482:41 */
  always @*
    case (n4578)
      3'b100: n4583 = 1'b0;
      3'b010: n4583 = 1'b1;
      3'b001: n4583 = 1'b0;
      default: n4583 = 1'b0;
    endcase
  /*# T80_MCode:1482:41 */
  always @*
    case (n4578)
      3'b100: n4585 = n1849;
      3'b010: n4585 = 4'b1010;
      3'b001: n4585 = n1849;
      default: n4585 = n1849;
    endcase
  /*# T80_MCode:1482:41 */
  always @*
    case (n4578)
      3'b100: n4588 = 1'b0;
      3'b010: n4588 = 1'b1;
      3'b001: n4588 = 1'b0;
      default: n4588 = 1'b0;
    endcase
  /*# T80_MCode:1482:41 */
  always @*
    case (n4578)
      3'b100: n4592 = 3'b111;
      3'b010: n4592 = 3'b010;
      3'b001: n4592 = 3'b010;
      default: n4592 = 3'b111;
    endcase
  /*# T80_MCode:1482:41 */
  always @*
    case (n4578)
      3'b100: n4595 = 1'b1;
      3'b010: n4595 = 1'b0;
      3'b001: n4595 = 1'b0;
      default: n4595 = 1'b0;
    endcase
  /*# T80_MCode:1472:33 */
  assign n4598 = n4557 ? 3'b001 : 3'b011;
  /*# T80_MCode:1472:33 */
  assign n4599 = n4557 ? n1846 : n4580;
  /*# T80_MCode:1472:33 */
  assign n4600 = n4557 ? n4562 : n4583;
  /*# T80_MCode:1472:33 */
  assign n4601 = n4557 ? n4564 : n4585;
  /*# T80_MCode:1472:33 */
  assign n4602 = n4557 ? n4567 : n4588;
  /*# T80_MCode:1472:33 */
  assign n4604 = n4557 ? 3'b111 : n4592;
  /*# T80_MCode:1472:33 */
  assign n4606 = n4557 ? 1'b0 : n4595;
  /*# T80_MCode:1472:33 */
  assign n4609 = n4557 ? 1'b0 : 1'b1;
  /*# T80_MCode:1463:25 */
  assign n4611 = ir == 8'b11000000;
  /*# T80_MCode:1463:40 */
  assign n4613 = ir == 8'b11000001;
  /*# T80_MCode:1463:40 */
  assign n4614 = n4611 | n4613;
  /*# T80_MCode:1463:51 */
  assign n4616 = ir == 8'b11000010;
  /*# T80_MCode:1463:51 */
  assign n4617 = n4614 | n4616;
  /*# T80_MCode:1463:62 */
  assign n4619 = ir == 8'b11000011;
  /*# T80_MCode:1463:62 */
  assign n4620 = n4617 | n4619;
  /*# T80_MCode:1463:73 */
  assign n4622 = ir == 8'b11000100;
  /*# T80_MCode:1463:73 */
  assign n4623 = n4620 | n4622;
  /*# T80_MCode:1463:84 */
  assign n4625 = ir == 8'b11000101;
  /*# T80_MCode:1463:84 */
  assign n4626 = n4623 | n4625;
  /*# T80_MCode:1463:95 */
  assign n4628 = ir == 8'b11000111;
  /*# T80_MCode:1463:95 */
  assign n4629 = n4626 | n4628;
  /*# T80_MCode:1464:33 */
  assign n4631 = ir == 8'b11001000;
  /*# T80_MCode:1464:33 */
  assign n4632 = n4629 | n4631;
  /*# T80_MCode:1464:44 */
  assign n4634 = ir == 8'b11001001;
  /*# T80_MCode:1464:44 */
  assign n4635 = n4632 | n4634;
  /*# T80_MCode:1464:55 */
  assign n4637 = ir == 8'b11001010;
  /*# T80_MCode:1464:55 */
  assign n4638 = n4635 | n4637;
  /*# T80_MCode:1464:66 */
  assign n4640 = ir == 8'b11001011;
  /*# T80_MCode:1464:66 */
  assign n4641 = n4638 | n4640;
  /*# T80_MCode:1464:77 */
  assign n4643 = ir == 8'b11001100;
  /*# T80_MCode:1464:77 */
  assign n4644 = n4641 | n4643;
  /*# T80_MCode:1464:88 */
  assign n4646 = ir == 8'b11001101;
  /*# T80_MCode:1464:88 */
  assign n4647 = n4644 | n4646;
  /*# T80_MCode:1464:99 */
  assign n4649 = ir == 8'b11001111;
  /*# T80_MCode:1464:99 */
  assign n4650 = n4647 | n4649;
  /*# T80_MCode:1465:33 */
  assign n4652 = ir == 8'b11010000;
  /*# T80_MCode:1465:33 */
  assign n4653 = n4650 | n4652;
  /*# T80_MCode:1465:44 */
  assign n4655 = ir == 8'b11010001;
  /*# T80_MCode:1465:44 */
  assign n4656 = n4653 | n4655;
  /*# T80_MCode:1465:55 */
  assign n4658 = ir == 8'b11010010;
  /*# T80_MCode:1465:55 */
  assign n4659 = n4656 | n4658;
  /*# T80_MCode:1465:66 */
  assign n4661 = ir == 8'b11010011;
  /*# T80_MCode:1465:66 */
  assign n4662 = n4659 | n4661;
  /*# T80_MCode:1465:77 */
  assign n4664 = ir == 8'b11010100;
  /*# T80_MCode:1465:77 */
  assign n4665 = n4662 | n4664;
  /*# T80_MCode:1465:88 */
  assign n4667 = ir == 8'b11010101;
  /*# T80_MCode:1465:88 */
  assign n4668 = n4665 | n4667;
  /*# T80_MCode:1465:99 */
  assign n4670 = ir == 8'b11010111;
  /*# T80_MCode:1465:99 */
  assign n4671 = n4668 | n4670;
  /*# T80_MCode:1466:33 */
  assign n4673 = ir == 8'b11011000;
  /*# T80_MCode:1466:33 */
  assign n4674 = n4671 | n4673;
  /*# T80_MCode:1466:44 */
  assign n4676 = ir == 8'b11011001;
  /*# T80_MCode:1466:44 */
  assign n4677 = n4674 | n4676;
  /*# T80_MCode:1466:55 */
  assign n4679 = ir == 8'b11011010;
  /*# T80_MCode:1466:55 */
  assign n4680 = n4677 | n4679;
  /*# T80_MCode:1466:66 */
  assign n4682 = ir == 8'b11011011;
  /*# T80_MCode:1466:66 */
  assign n4683 = n4680 | n4682;
  /*# T80_MCode:1466:77 */
  assign n4685 = ir == 8'b11011100;
  /*# T80_MCode:1466:77 */
  assign n4686 = n4683 | n4685;
  /*# T80_MCode:1466:88 */
  assign n4688 = ir == 8'b11011101;
  /*# T80_MCode:1466:88 */
  assign n4689 = n4686 | n4688;
  /*# T80_MCode:1466:99 */
  assign n4691 = ir == 8'b11011111;
  /*# T80_MCode:1466:99 */
  assign n4692 = n4689 | n4691;
  /*# T80_MCode:1467:33 */
  assign n4694 = ir == 8'b11100000;
  /*# T80_MCode:1467:33 */
  assign n4695 = n4692 | n4694;
  /*# T80_MCode:1467:44 */
  assign n4697 = ir == 8'b11100001;
  /*# T80_MCode:1467:44 */
  assign n4698 = n4695 | n4697;
  /*# T80_MCode:1467:55 */
  assign n4700 = ir == 8'b11100010;
  /*# T80_MCode:1467:55 */
  assign n4701 = n4698 | n4700;
  /*# T80_MCode:1467:66 */
  assign n4703 = ir == 8'b11100011;
  /*# T80_MCode:1467:66 */
  assign n4704 = n4701 | n4703;
  /*# T80_MCode:1467:77 */
  assign n4706 = ir == 8'b11100100;
  /*# T80_MCode:1467:77 */
  assign n4707 = n4704 | n4706;
  /*# T80_MCode:1467:88 */
  assign n4709 = ir == 8'b11100101;
  /*# T80_MCode:1467:88 */
  assign n4710 = n4707 | n4709;
  /*# T80_MCode:1467:99 */
  assign n4712 = ir == 8'b11100111;
  /*# T80_MCode:1467:99 */
  assign n4713 = n4710 | n4712;
  /*# T80_MCode:1468:33 */
  assign n4715 = ir == 8'b11101000;
  /*# T80_MCode:1468:33 */
  assign n4716 = n4713 | n4715;
  /*# T80_MCode:1468:44 */
  assign n4718 = ir == 8'b11101001;
  /*# T80_MCode:1468:44 */
  assign n4719 = n4716 | n4718;
  /*# T80_MCode:1468:55 */
  assign n4721 = ir == 8'b11101010;
  /*# T80_MCode:1468:55 */
  assign n4722 = n4719 | n4721;
  /*# T80_MCode:1468:66 */
  assign n4724 = ir == 8'b11101011;
  /*# T80_MCode:1468:66 */
  assign n4725 = n4722 | n4724;
  /*# T80_MCode:1468:77 */
  assign n4727 = ir == 8'b11101100;
  /*# T80_MCode:1468:77 */
  assign n4728 = n4725 | n4727;
  /*# T80_MCode:1468:88 */
  assign n4730 = ir == 8'b11101101;
  /*# T80_MCode:1468:88 */
  assign n4731 = n4728 | n4730;
  /*# T80_MCode:1468:99 */
  assign n4733 = ir == 8'b11101111;
  /*# T80_MCode:1468:99 */
  assign n4734 = n4731 | n4733;
  /*# T80_MCode:1469:33 */
  assign n4736 = ir == 8'b11110000;
  /*# T80_MCode:1469:33 */
  assign n4737 = n4734 | n4736;
  /*# T80_MCode:1469:44 */
  assign n4739 = ir == 8'b11110001;
  /*# T80_MCode:1469:44 */
  assign n4740 = n4737 | n4739;
  /*# T80_MCode:1469:55 */
  assign n4742 = ir == 8'b11110010;
  /*# T80_MCode:1469:55 */
  assign n4743 = n4740 | n4742;
  /*# T80_MCode:1469:66 */
  assign n4745 = ir == 8'b11110011;
  /*# T80_MCode:1469:66 */
  assign n4746 = n4743 | n4745;
  /*# T80_MCode:1469:77 */
  assign n4748 = ir == 8'b11110100;
  /*# T80_MCode:1469:77 */
  assign n4749 = n4746 | n4748;
  /*# T80_MCode:1469:88 */
  assign n4751 = ir == 8'b11110101;
  /*# T80_MCode:1469:88 */
  assign n4752 = n4749 | n4751;
  /*# T80_MCode:1469:99 */
  assign n4754 = ir == 8'b11110111;
  /*# T80_MCode:1469:99 */
  assign n4755 = n4752 | n4754;
  /*# T80_MCode:1470:33 */
  assign n4757 = ir == 8'b11111000;
  /*# T80_MCode:1470:33 */
  assign n4758 = n4755 | n4757;
  /*# T80_MCode:1470:44 */
  assign n4760 = ir == 8'b11111001;
  /*# T80_MCode:1470:44 */
  assign n4761 = n4758 | n4760;
  /*# T80_MCode:1470:55 */
  assign n4763 = ir == 8'b11111010;
  /*# T80_MCode:1470:55 */
  assign n4764 = n4761 | n4763;
  /*# T80_MCode:1470:66 */
  assign n4766 = ir == 8'b11111011;
  /*# T80_MCode:1470:66 */
  assign n4767 = n4764 | n4766;
  /*# T80_MCode:1470:77 */
  assign n4769 = ir == 8'b11111100;
  /*# T80_MCode:1470:77 */
  assign n4770 = n4767 | n4769;
  /*# T80_MCode:1470:88 */
  assign n4772 = ir == 8'b11111101;
  /*# T80_MCode:1470:88 */
  assign n4773 = n4770 | n4772;
  /*# T80_MCode:1470:99 */
  assign n4775 = ir == 8'b11111111;
  /*# T80_MCode:1470:99 */
  assign n4776 = n4773 | n4775;
  /*# T80_MCode:1500:38 */
  assign n4777 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1501:33 */
  assign n4779 = n4777 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1501:40 */
  assign n4781 = n4777 == 31'b0000000000000000000000000000111;
  /*# T80_MCode:1501:40 */
  assign n4782 = n4779 | n4781;
  /*# T80_MCode:1503:33 */
  assign n4784 = n4777 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1509:33 */
  assign n4786 = n4777 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1500:33 */
  assign n4787 = {n4786, n4784, n4782};
  /*# T80_MCode:1500:33 */
  always @*
    case (n4787)
      3'b100: n4789 = n1846;
      3'b010: n4789 = 3'b100;
      3'b001: n4789 = n1846;
      default: n4789 = n1846;
    endcase
  /*# T80_MCode:1500:33 */
  always @*
    case (n4787)
      3'b100: n4792 = 1'b0;
      3'b010: n4792 = 1'b1;
      3'b001: n4792 = 1'b0;
      default: n4792 = 1'b0;
    endcase
  /*# T80_MCode:1500:33 */
  always @*
    case (n4787)
      3'b100: n4794 = n1849;
      3'b010: n4794 = 4'b1010;
      3'b001: n4794 = n1849;
      default: n4794 = n1849;
    endcase
  /*# T80_MCode:1500:33 */
  always @*
    case (n4787)
      3'b100: n4797 = 1'b0;
      3'b010: n4797 = 1'b1;
      3'b001: n4797 = 1'b0;
      default: n4797 = 1'b0;
    endcase
  /*# T80_MCode:1500:33 */
  always @*
    case (n4787)
      3'b100: n4801 = 3'b111;
      3'b010: n4801 = 3'b010;
      3'b001: n4801 = 3'b010;
      default: n4801 = 3'b111;
    endcase
  /*# T80_MCode:1500:33 */
  always @*
    case (n4787)
      3'b100: n4804 = 1'b1;
      3'b010: n4804 = 1'b0;
      3'b001: n4804 = 1'b0;
      default: n4804 = 1'b0;
    endcase
  /*# T80_MCode:1497:25 */
  assign n4806 = ir == 8'b11000110;
  /*# T80_MCode:1497:40 */
  assign n4808 = ir == 8'b11001110;
  /*# T80_MCode:1497:40 */
  assign n4809 = n4806 | n4808;
  /*# T80_MCode:1497:51 */
  assign n4811 = ir == 8'b11010110;
  /*# T80_MCode:1497:51 */
  assign n4812 = n4809 | n4811;
  /*# T80_MCode:1497:62 */
  assign n4814 = ir == 8'b11011110;
  /*# T80_MCode:1497:62 */
  assign n4815 = n4812 | n4814;
  /*# T80_MCode:1497:73 */
  assign n4817 = ir == 8'b11100110;
  /*# T80_MCode:1497:73 */
  assign n4818 = n4815 | n4817;
  /*# T80_MCode:1497:84 */
  assign n4820 = ir == 8'b11101110;
  /*# T80_MCode:1497:84 */
  assign n4821 = n4818 | n4820;
  /*# T80_MCode:1497:95 */
  assign n4823 = ir == 8'b11110110;
  /*# T80_MCode:1497:95 */
  assign n4824 = n4821 | n4823;
  /*# T80_MCode:1497:106 */
  assign n4826 = ir == 8'b11111110;
  /*# T80_MCode:1497:106 */
  assign n4827 = n4824 | n4826;
  /*# T80_MCode:1522:44 */
  assign n4829 = xy_state == 2'b00;
  /*# T80_MCode:1523:51 */
  assign n4831 = mcycle == 3'b001;
  /*# T80_MCode:1523:41 */
  assign n4834 = n4831 ? 1'b1 : 1'b0;
  /*# T80_MCode:1523:41 */
  assign n4836 = n4831 ? 4'b1011 : n1849;
  /*# T80_MCode:1523:41 */
  assign n4839 = n4831 ? 1'b1 : 1'b0;
  /*# T80_MCode:1532:46 */
  assign n4840 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1533:41 */
  assign n4842 = n4840 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1533:48 */
  assign n4844 = n4840 == 31'b0000000000000000000000000000111;
  /*# T80_MCode:1533:48 */
  assign n4845 = n4842 | n4844;
  /*# T80_MCode:1535:41 */
  assign n4847 = n4840 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1541:41 */
  assign n4849 = n4840 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1532:41 */
  assign n4850 = {n4849, n4847, n4845};
  /*# T80_MCode:1532:41 */
  always @*
    case (n4850)
      3'b100: n4852 = n1846;
      3'b010: n4852 = 3'b100;
      3'b001: n4852 = n1846;
      default: n4852 = n1846;
    endcase
  /*# T80_MCode:1532:41 */
  always @*
    case (n4850)
      3'b100: n4855 = 1'b0;
      3'b010: n4855 = 1'b1;
      3'b001: n4855 = 1'b0;
      default: n4855 = 1'b0;
    endcase
  /*# T80_MCode:1532:41 */
  always @*
    case (n4850)
      3'b100: n4857 = n1849;
      3'b010: n4857 = 4'b1011;
      3'b001: n4857 = n1849;
      default: n4857 = n1849;
    endcase
  /*# T80_MCode:1532:41 */
  always @*
    case (n4850)
      3'b100: n4860 = 1'b0;
      3'b010: n4860 = 1'b1;
      3'b001: n4860 = 1'b0;
      default: n4860 = 1'b0;
    endcase
  /*# T80_MCode:1532:41 */
  always @*
    case (n4850)
      3'b100: n4864 = 3'b111;
      3'b010: n4864 = 3'b010;
      3'b001: n4864 = 3'b010;
      default: n4864 = 3'b111;
    endcase
  /*# T80_MCode:1532:41 */
  always @*
    case (n4850)
      3'b100: n4867 = 1'b1;
      3'b010: n4867 = 1'b0;
      3'b001: n4867 = 1'b0;
      default: n4867 = 1'b0;
    endcase
  /*# T80_MCode:1522:33 */
  assign n4870 = n4829 ? 3'b001 : 3'b011;
  /*# T80_MCode:1522:33 */
  assign n4871 = n4829 ? n1846 : n4852;
  /*# T80_MCode:1522:33 */
  assign n4872 = n4829 ? n4834 : n4855;
  /*# T80_MCode:1522:33 */
  assign n4873 = n4829 ? n4836 : n4857;
  /*# T80_MCode:1522:33 */
  assign n4874 = n4829 ? n4839 : n4860;
  /*# T80_MCode:1522:33 */
  assign n4876 = n4829 ? 3'b111 : n4864;
  /*# T80_MCode:1522:33 */
  assign n4878 = n4829 ? 1'b0 : n4867;
  /*# T80_MCode:1522:33 */
  assign n4881 = n4829 ? 1'b0 : 1'b1;
  /*# T80_MCode:1513:25 */
  assign n4883 = ir == 8'b10000000;
  /*# T80_MCode:1513:40 */
  assign n4885 = ir == 8'b10000001;
  /*# T80_MCode:1513:40 */
  assign n4886 = n4883 | n4885;
  /*# T80_MCode:1513:51 */
  assign n4888 = ir == 8'b10000010;
  /*# T80_MCode:1513:51 */
  assign n4889 = n4886 | n4888;
  /*# T80_MCode:1513:62 */
  assign n4891 = ir == 8'b10000011;
  /*# T80_MCode:1513:62 */
  assign n4892 = n4889 | n4891;
  /*# T80_MCode:1513:73 */
  assign n4894 = ir == 8'b10000100;
  /*# T80_MCode:1513:73 */
  assign n4895 = n4892 | n4894;
  /*# T80_MCode:1513:84 */
  assign n4897 = ir == 8'b10000101;
  /*# T80_MCode:1513:84 */
  assign n4898 = n4895 | n4897;
  /*# T80_MCode:1513:95 */
  assign n4900 = ir == 8'b10000111;
  /*# T80_MCode:1513:95 */
  assign n4901 = n4898 | n4900;
  /*# T80_MCode:1514:33 */
  assign n4903 = ir == 8'b10001000;
  /*# T80_MCode:1514:33 */
  assign n4904 = n4901 | n4903;
  /*# T80_MCode:1514:44 */
  assign n4906 = ir == 8'b10001001;
  /*# T80_MCode:1514:44 */
  assign n4907 = n4904 | n4906;
  /*# T80_MCode:1514:55 */
  assign n4909 = ir == 8'b10001010;
  /*# T80_MCode:1514:55 */
  assign n4910 = n4907 | n4909;
  /*# T80_MCode:1514:66 */
  assign n4912 = ir == 8'b10001011;
  /*# T80_MCode:1514:66 */
  assign n4913 = n4910 | n4912;
  /*# T80_MCode:1514:77 */
  assign n4915 = ir == 8'b10001100;
  /*# T80_MCode:1514:77 */
  assign n4916 = n4913 | n4915;
  /*# T80_MCode:1514:88 */
  assign n4918 = ir == 8'b10001101;
  /*# T80_MCode:1514:88 */
  assign n4919 = n4916 | n4918;
  /*# T80_MCode:1514:99 */
  assign n4921 = ir == 8'b10001111;
  /*# T80_MCode:1514:99 */
  assign n4922 = n4919 | n4921;
  /*# T80_MCode:1515:33 */
  assign n4924 = ir == 8'b10010000;
  /*# T80_MCode:1515:33 */
  assign n4925 = n4922 | n4924;
  /*# T80_MCode:1515:44 */
  assign n4927 = ir == 8'b10010001;
  /*# T80_MCode:1515:44 */
  assign n4928 = n4925 | n4927;
  /*# T80_MCode:1515:55 */
  assign n4930 = ir == 8'b10010010;
  /*# T80_MCode:1515:55 */
  assign n4931 = n4928 | n4930;
  /*# T80_MCode:1515:66 */
  assign n4933 = ir == 8'b10010011;
  /*# T80_MCode:1515:66 */
  assign n4934 = n4931 | n4933;
  /*# T80_MCode:1515:77 */
  assign n4936 = ir == 8'b10010100;
  /*# T80_MCode:1515:77 */
  assign n4937 = n4934 | n4936;
  /*# T80_MCode:1515:88 */
  assign n4939 = ir == 8'b10010101;
  /*# T80_MCode:1515:88 */
  assign n4940 = n4937 | n4939;
  /*# T80_MCode:1515:99 */
  assign n4942 = ir == 8'b10010111;
  /*# T80_MCode:1515:99 */
  assign n4943 = n4940 | n4942;
  /*# T80_MCode:1516:33 */
  assign n4945 = ir == 8'b10011000;
  /*# T80_MCode:1516:33 */
  assign n4946 = n4943 | n4945;
  /*# T80_MCode:1516:44 */
  assign n4948 = ir == 8'b10011001;
  /*# T80_MCode:1516:44 */
  assign n4949 = n4946 | n4948;
  /*# T80_MCode:1516:55 */
  assign n4951 = ir == 8'b10011010;
  /*# T80_MCode:1516:55 */
  assign n4952 = n4949 | n4951;
  /*# T80_MCode:1516:66 */
  assign n4954 = ir == 8'b10011011;
  /*# T80_MCode:1516:66 */
  assign n4955 = n4952 | n4954;
  /*# T80_MCode:1516:77 */
  assign n4957 = ir == 8'b10011100;
  /*# T80_MCode:1516:77 */
  assign n4958 = n4955 | n4957;
  /*# T80_MCode:1516:88 */
  assign n4960 = ir == 8'b10011101;
  /*# T80_MCode:1516:88 */
  assign n4961 = n4958 | n4960;
  /*# T80_MCode:1516:99 */
  assign n4963 = ir == 8'b10011111;
  /*# T80_MCode:1516:99 */
  assign n4964 = n4961 | n4963;
  /*# T80_MCode:1517:33 */
  assign n4966 = ir == 8'b10100000;
  /*# T80_MCode:1517:33 */
  assign n4967 = n4964 | n4966;
  /*# T80_MCode:1517:44 */
  assign n4969 = ir == 8'b10100001;
  /*# T80_MCode:1517:44 */
  assign n4970 = n4967 | n4969;
  /*# T80_MCode:1517:55 */
  assign n4972 = ir == 8'b10100010;
  /*# T80_MCode:1517:55 */
  assign n4973 = n4970 | n4972;
  /*# T80_MCode:1517:66 */
  assign n4975 = ir == 8'b10100011;
  /*# T80_MCode:1517:66 */
  assign n4976 = n4973 | n4975;
  /*# T80_MCode:1517:77 */
  assign n4978 = ir == 8'b10100100;
  /*# T80_MCode:1517:77 */
  assign n4979 = n4976 | n4978;
  /*# T80_MCode:1517:88 */
  assign n4981 = ir == 8'b10100101;
  /*# T80_MCode:1517:88 */
  assign n4982 = n4979 | n4981;
  /*# T80_MCode:1517:99 */
  assign n4984 = ir == 8'b10100111;
  /*# T80_MCode:1517:99 */
  assign n4985 = n4982 | n4984;
  /*# T80_MCode:1518:33 */
  assign n4987 = ir == 8'b10101000;
  /*# T80_MCode:1518:33 */
  assign n4988 = n4985 | n4987;
  /*# T80_MCode:1518:44 */
  assign n4990 = ir == 8'b10101001;
  /*# T80_MCode:1518:44 */
  assign n4991 = n4988 | n4990;
  /*# T80_MCode:1518:55 */
  assign n4993 = ir == 8'b10101010;
  /*# T80_MCode:1518:55 */
  assign n4994 = n4991 | n4993;
  /*# T80_MCode:1518:66 */
  assign n4996 = ir == 8'b10101011;
  /*# T80_MCode:1518:66 */
  assign n4997 = n4994 | n4996;
  /*# T80_MCode:1518:77 */
  assign n4999 = ir == 8'b10101100;
  /*# T80_MCode:1518:77 */
  assign n5000 = n4997 | n4999;
  /*# T80_MCode:1518:88 */
  assign n5002 = ir == 8'b10101101;
  /*# T80_MCode:1518:88 */
  assign n5003 = n5000 | n5002;
  /*# T80_MCode:1518:99 */
  assign n5005 = ir == 8'b10101111;
  /*# T80_MCode:1518:99 */
  assign n5006 = n5003 | n5005;
  /*# T80_MCode:1519:33 */
  assign n5008 = ir == 8'b10110000;
  /*# T80_MCode:1519:33 */
  assign n5009 = n5006 | n5008;
  /*# T80_MCode:1519:44 */
  assign n5011 = ir == 8'b10110001;
  /*# T80_MCode:1519:44 */
  assign n5012 = n5009 | n5011;
  /*# T80_MCode:1519:55 */
  assign n5014 = ir == 8'b10110010;
  /*# T80_MCode:1519:55 */
  assign n5015 = n5012 | n5014;
  /*# T80_MCode:1519:66 */
  assign n5017 = ir == 8'b10110011;
  /*# T80_MCode:1519:66 */
  assign n5018 = n5015 | n5017;
  /*# T80_MCode:1519:77 */
  assign n5020 = ir == 8'b10110100;
  /*# T80_MCode:1519:77 */
  assign n5021 = n5018 | n5020;
  /*# T80_MCode:1519:88 */
  assign n5023 = ir == 8'b10110101;
  /*# T80_MCode:1519:88 */
  assign n5024 = n5021 | n5023;
  /*# T80_MCode:1519:99 */
  assign n5026 = ir == 8'b10110111;
  /*# T80_MCode:1519:99 */
  assign n5027 = n5024 | n5026;
  /*# T80_MCode:1520:33 */
  assign n5029 = ir == 8'b10111000;
  /*# T80_MCode:1520:33 */
  assign n5030 = n5027 | n5029;
  /*# T80_MCode:1520:44 */
  assign n5032 = ir == 8'b10111001;
  /*# T80_MCode:1520:44 */
  assign n5033 = n5030 | n5032;
  /*# T80_MCode:1520:55 */
  assign n5035 = ir == 8'b10111010;
  /*# T80_MCode:1520:55 */
  assign n5036 = n5033 | n5035;
  /*# T80_MCode:1520:66 */
  assign n5038 = ir == 8'b10111011;
  /*# T80_MCode:1520:66 */
  assign n5039 = n5036 | n5038;
  /*# T80_MCode:1520:77 */
  assign n5041 = ir == 8'b10111100;
  /*# T80_MCode:1520:77 */
  assign n5042 = n5039 | n5041;
  /*# T80_MCode:1520:88 */
  assign n5044 = ir == 8'b10111101;
  /*# T80_MCode:1520:88 */
  assign n5045 = n5042 | n5044;
  /*# T80_MCode:1520:99 */
  assign n5047 = ir == 8'b10111111;
  /*# T80_MCode:1520:99 */
  assign n5048 = n5045 | n5047;
  /*# T80_MCode:1550:38 */
  assign n5049 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1551:33 */
  assign n5051 = n5049 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1551:40 */
  assign n5053 = n5049 == 31'b0000000000000000000000000000111;
  /*# T80_MCode:1551:40 */
  assign n5054 = n5051 | n5053;
  /*# T80_MCode:1553:33 */
  assign n5056 = n5049 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1559:33 */
  assign n5058 = n5049 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1550:33 */
  assign n5059 = {n5058, n5056, n5054};
  /*# T80_MCode:1550:33 */
  always @*
    case (n5059)
      3'b100: n5061 = n1846;
      3'b010: n5061 = 3'b100;
      3'b001: n5061 = n1846;
      default: n5061 = n1846;
    endcase
  /*# T80_MCode:1550:33 */
  always @*
    case (n5059)
      3'b100: n5064 = 1'b0;
      3'b010: n5064 = 1'b1;
      3'b001: n5064 = 1'b0;
      default: n5064 = 1'b0;
    endcase
  /*# T80_MCode:1550:33 */
  always @*
    case (n5059)
      3'b100: n5066 = n1849;
      3'b010: n5066 = 4'b1011;
      3'b001: n5066 = n1849;
      default: n5066 = n1849;
    endcase
  /*# T80_MCode:1550:33 */
  always @*
    case (n5059)
      3'b100: n5069 = 1'b0;
      3'b010: n5069 = 1'b1;
      3'b001: n5069 = 1'b0;
      default: n5069 = 1'b0;
    endcase
  /*# T80_MCode:1550:33 */
  always @*
    case (n5059)
      3'b100: n5073 = 3'b111;
      3'b010: n5073 = 3'b010;
      3'b001: n5073 = 3'b010;
      default: n5073 = 3'b111;
    endcase
  /*# T80_MCode:1550:33 */
  always @*
    case (n5059)
      3'b100: n5076 = 1'b1;
      3'b010: n5076 = 1'b0;
      3'b001: n5076 = 1'b0;
      default: n5076 = 1'b0;
    endcase
  /*# T80_MCode:1547:25 */
  assign n5078 = ir == 8'b10000110;
  /*# T80_MCode:1547:40 */
  assign n5080 = ir == 8'b10001110;
  /*# T80_MCode:1547:40 */
  assign n5081 = n5078 | n5080;
  /*# T80_MCode:1547:51 */
  assign n5083 = ir == 8'b10010110;
  /*# T80_MCode:1547:51 */
  assign n5084 = n5081 | n5083;
  /*# T80_MCode:1547:62 */
  assign n5086 = ir == 8'b10011110;
  /*# T80_MCode:1547:62 */
  assign n5087 = n5084 | n5086;
  /*# T80_MCode:1547:73 */
  assign n5089 = ir == 8'b10100110;
  /*# T80_MCode:1547:73 */
  assign n5090 = n5087 | n5089;
  /*# T80_MCode:1547:84 */
  assign n5092 = ir == 8'b10101110;
  /*# T80_MCode:1547:84 */
  assign n5093 = n5090 | n5092;
  /*# T80_MCode:1547:95 */
  assign n5095 = ir == 8'b10110110;
  /*# T80_MCode:1547:95 */
  assign n5096 = n5093 | n5095;
  /*# T80_MCode:1547:106 */
  assign n5098 = ir == 8'b10111110;
  /*# T80_MCode:1547:106 */
  assign n5099 = n5096 | n5098;
  /*# T80_MCode:1359:25 */
  assign n5100 = {n5099, n5048, n4827, n4776, n4555, n4516, n4314, n4263};
  /*# T80_MCode:1359:25 */
  always @*
    case (n5100)
      8'b10000000: n5106 = 3'b011;
      8'b01000000: n5106 = n4870;
      8'b00100000: n5106 = 3'b011;
      8'b00010000: n5106 = n4598;
      8'b00001000: n5106 = 3'b010;
      8'b00000100: n5106 = n4341;
      8'b00000010: n5106 = 3'b011;
      8'b00000001: n5106 = n4085;
      default: n5106 = 3'bX;
    endcase
  /*# T80_MCode:1359:25 */
  always @*
    case (n5100)
      8'b10000000: n5108 = n5061;
      8'b01000000: n5108 = n4871;
      8'b00100000: n5108 = n4789;
      8'b00010000: n5108 = n4599;
      8'b00001000: n5108 = n4527;
      8'b00000100: n5108 = n4342;
      8'b00000010: n5108 = n4276;
      8'b00000001: n5108 = n4086;
      default: n5108 = 3'bX;
    endcase
  /*# T80_MCode:1359:25 */
  always @*
    case (n5100)
      8'b10000000: n5111 = n5064;
      8'b01000000: n5111 = n4872;
      8'b00100000: n5111 = n4792;
      8'b00010000: n5111 = n4600;
      8'b00001000: n5111 = 1'b0;
      8'b00000100: n5111 = 1'b0;
      8'b00000010: n5111 = n4279;
      8'b00000001: n5111 = n4087;
      default: n5111 = 1'bX;
    endcase
  /*# T80_MCode:1359:25 */
  always @*
    case (n5100)
      8'b10000000: n5113 = n4042;
      8'b01000000: n5113 = n4042;
      8'b00100000: n5113 = n4042;
      8'b00010000: n5113 = n4042;
      8'b00001000: n5113 = n4042;
      8'b00000100: n5113 = n4320;
      8'b00000010: n5113 = n4042;
      8'b00000001: n5113 = n4042;
      default: n5113 = 3'bX;
    endcase
  /*# T80_MCode:1359:25 */
  always @*
    case (n5100)
      8'b10000000: n5115 = n5066;
      8'b01000000: n5115 = n4873;
      8'b00100000: n5115 = n4794;
      8'b00010000: n5115 = n4601;
      8'b00001000: n5115 = n4529;
      8'b00000100: n5115 = n4344;
      8'b00000010: n5115 = n4281;
      8'b00000001: n5115 = n4088;
      default: n5115 = 4'bX;
    endcase
  /*# T80_MCode:1359:25 */
  always @*
    case (n5100)
      8'b10000000: n5118 = n5069;
      8'b01000000: n5118 = n4874;
      8'b00100000: n5118 = n4797;
      8'b00010000: n5118 = n4602;
      8'b00001000: n5118 = 1'b0;
      8'b00000100: n5118 = 1'b0;
      8'b00000010: n5118 = n4284;
      8'b00000001: n5118 = n4089;
      default: n5118 = 1'bX;
    endcase
  /*# T80_MCode:1359:25 */
  always @*
    case (n5100)
      8'b10000000: n5120 = n5073;
      8'b01000000: n5120 = n4876;
      8'b00100000: n5120 = n4801;
      8'b00010000: n5120 = n4604;
      8'b00001000: n5120 = n4532;
      8'b00000100: n5120 = n4346;
      8'b00000010: n5120 = n4288;
      8'b00000001: n5120 = n4091;
      default: n5120 = 3'bX;
    endcase
  /*# T80_MCode:1359:25 */
  always @*
    case (n5100)
      8'b10000000: n5123 = n5076;
      8'b01000000: n5123 = n4878;
      8'b00100000: n5123 = n4804;
      8'b00010000: n5123 = n4606;
      8'b00001000: n5123 = 1'b0;
      8'b00000100: n5123 = 1'b0;
      8'b00000010: n5123 = n4291;
      8'b00000001: n5123 = n4093;
      default: n5123 = 1'bX;
    endcase
  /*# T80_MCode:1359:25 */
  always @*
    case (n5100)
      8'b10000000: n5126 = 1'b0;
      8'b01000000: n5126 = n4881;
      8'b00100000: n5126 = 1'b0;
      8'b00010000: n5126 = n4609;
      8'b00001000: n5126 = 1'b0;
      8'b00000100: n5126 = n4349;
      8'b00000010: n5126 = 1'b0;
      8'b00000001: n5126 = n4096;
      default: n5126 = 1'bX;
    endcase
  /*# T80_MCode:1348:17 */
  assign n5128 = iset == 2'b01;
  /*# T80_MCode:1574:25 */
  assign n5130 = ir == 8'b00000000;
  /*# T80_MCode:1574:40 */
  assign n5132 = ir == 8'b00000001;
  /*# T80_MCode:1574:40 */
  assign n5133 = n5130 | n5132;
  /*# T80_MCode:1574:51 */
  assign n5135 = ir == 8'b00000010;
  /*# T80_MCode:1574:51 */
  assign n5136 = n5133 | n5135;
  /*# T80_MCode:1574:62 */
  assign n5138 = ir == 8'b00000011;
  /*# T80_MCode:1574:62 */
  assign n5139 = n5136 | n5138;
  /*# T80_MCode:1574:73 */
  assign n5141 = ir == 8'b00000100;
  /*# T80_MCode:1574:73 */
  assign n5142 = n5139 | n5141;
  /*# T80_MCode:1574:84 */
  assign n5144 = ir == 8'b00000101;
  /*# T80_MCode:1574:84 */
  assign n5145 = n5142 | n5144;
  /*# T80_MCode:1574:95 */
  assign n5147 = ir == 8'b00000110;
  /*# T80_MCode:1574:95 */
  assign n5148 = n5145 | n5147;
  /*# T80_MCode:1574:106 */
  assign n5150 = ir == 8'b00000111;
  /*# T80_MCode:1574:106 */
  assign n5151 = n5148 | n5150;
  /*# T80_MCode:1575:33 */
  assign n5153 = ir == 8'b00001000;
  /*# T80_MCode:1575:33 */
  assign n5154 = n5151 | n5153;
  /*# T80_MCode:1575:44 */
  assign n5156 = ir == 8'b00001001;
  /*# T80_MCode:1575:44 */
  assign n5157 = n5154 | n5156;
  /*# T80_MCode:1575:55 */
  assign n5159 = ir == 8'b00001010;
  /*# T80_MCode:1575:55 */
  assign n5160 = n5157 | n5159;
  /*# T80_MCode:1575:66 */
  assign n5162 = ir == 8'b00001011;
  /*# T80_MCode:1575:66 */
  assign n5163 = n5160 | n5162;
  /*# T80_MCode:1575:77 */
  assign n5165 = ir == 8'b00001100;
  /*# T80_MCode:1575:77 */
  assign n5166 = n5163 | n5165;
  /*# T80_MCode:1575:88 */
  assign n5168 = ir == 8'b00001101;
  /*# T80_MCode:1575:88 */
  assign n5169 = n5166 | n5168;
  /*# T80_MCode:1575:99 */
  assign n5171 = ir == 8'b00001110;
  /*# T80_MCode:1575:99 */
  assign n5172 = n5169 | n5171;
  /*# T80_MCode:1575:110 */
  assign n5174 = ir == 8'b00001111;
  /*# T80_MCode:1575:110 */
  assign n5175 = n5172 | n5174;
  /*# T80_MCode:1576:33 */
  assign n5177 = ir == 8'b00010000;
  /*# T80_MCode:1576:33 */
  assign n5178 = n5175 | n5177;
  /*# T80_MCode:1576:44 */
  assign n5180 = ir == 8'b00010001;
  /*# T80_MCode:1576:44 */
  assign n5181 = n5178 | n5180;
  /*# T80_MCode:1576:55 */
  assign n5183 = ir == 8'b00010010;
  /*# T80_MCode:1576:55 */
  assign n5184 = n5181 | n5183;
  /*# T80_MCode:1576:66 */
  assign n5186 = ir == 8'b00010011;
  /*# T80_MCode:1576:66 */
  assign n5187 = n5184 | n5186;
  /*# T80_MCode:1576:77 */
  assign n5189 = ir == 8'b00010100;
  /*# T80_MCode:1576:77 */
  assign n5190 = n5187 | n5189;
  /*# T80_MCode:1576:88 */
  assign n5192 = ir == 8'b00010101;
  /*# T80_MCode:1576:88 */
  assign n5193 = n5190 | n5192;
  /*# T80_MCode:1576:99 */
  assign n5195 = ir == 8'b00010110;
  /*# T80_MCode:1576:99 */
  assign n5196 = n5193 | n5195;
  /*# T80_MCode:1576:110 */
  assign n5198 = ir == 8'b00010111;
  /*# T80_MCode:1576:110 */
  assign n5199 = n5196 | n5198;
  /*# T80_MCode:1577:33 */
  assign n5201 = ir == 8'b00011000;
  /*# T80_MCode:1577:33 */
  assign n5202 = n5199 | n5201;
  /*# T80_MCode:1577:44 */
  assign n5204 = ir == 8'b00011001;
  /*# T80_MCode:1577:44 */
  assign n5205 = n5202 | n5204;
  /*# T80_MCode:1577:55 */
  assign n5207 = ir == 8'b00011010;
  /*# T80_MCode:1577:55 */
  assign n5208 = n5205 | n5207;
  /*# T80_MCode:1577:66 */
  assign n5210 = ir == 8'b00011011;
  /*# T80_MCode:1577:66 */
  assign n5211 = n5208 | n5210;
  /*# T80_MCode:1577:77 */
  assign n5213 = ir == 8'b00011100;
  /*# T80_MCode:1577:77 */
  assign n5214 = n5211 | n5213;
  /*# T80_MCode:1577:88 */
  assign n5216 = ir == 8'b00011101;
  /*# T80_MCode:1577:88 */
  assign n5217 = n5214 | n5216;
  /*# T80_MCode:1577:99 */
  assign n5219 = ir == 8'b00011110;
  /*# T80_MCode:1577:99 */
  assign n5220 = n5217 | n5219;
  /*# T80_MCode:1577:110 */
  assign n5222 = ir == 8'b00011111;
  /*# T80_MCode:1577:110 */
  assign n5223 = n5220 | n5222;
  /*# T80_MCode:1578:33 */
  assign n5225 = ir == 8'b00100000;
  /*# T80_MCode:1578:33 */
  assign n5226 = n5223 | n5225;
  /*# T80_MCode:1578:44 */
  assign n5228 = ir == 8'b00100001;
  /*# T80_MCode:1578:44 */
  assign n5229 = n5226 | n5228;
  /*# T80_MCode:1578:55 */
  assign n5231 = ir == 8'b00100010;
  /*# T80_MCode:1578:55 */
  assign n5232 = n5229 | n5231;
  /*# T80_MCode:1578:66 */
  assign n5234 = ir == 8'b00100011;
  /*# T80_MCode:1578:66 */
  assign n5235 = n5232 | n5234;
  /*# T80_MCode:1578:77 */
  assign n5237 = ir == 8'b00100100;
  /*# T80_MCode:1578:77 */
  assign n5238 = n5235 | n5237;
  /*# T80_MCode:1578:88 */
  assign n5240 = ir == 8'b00100101;
  /*# T80_MCode:1578:88 */
  assign n5241 = n5238 | n5240;
  /*# T80_MCode:1578:99 */
  assign n5243 = ir == 8'b00100110;
  /*# T80_MCode:1578:99 */
  assign n5244 = n5241 | n5243;
  /*# T80_MCode:1578:110 */
  assign n5246 = ir == 8'b00100111;
  /*# T80_MCode:1578:110 */
  assign n5247 = n5244 | n5246;
  /*# T80_MCode:1579:33 */
  assign n5249 = ir == 8'b00101000;
  /*# T80_MCode:1579:33 */
  assign n5250 = n5247 | n5249;
  /*# T80_MCode:1579:44 */
  assign n5252 = ir == 8'b00101001;
  /*# T80_MCode:1579:44 */
  assign n5253 = n5250 | n5252;
  /*# T80_MCode:1579:55 */
  assign n5255 = ir == 8'b00101010;
  /*# T80_MCode:1579:55 */
  assign n5256 = n5253 | n5255;
  /*# T80_MCode:1579:66 */
  assign n5258 = ir == 8'b00101011;
  /*# T80_MCode:1579:66 */
  assign n5259 = n5256 | n5258;
  /*# T80_MCode:1579:77 */
  assign n5261 = ir == 8'b00101100;
  /*# T80_MCode:1579:77 */
  assign n5262 = n5259 | n5261;
  /*# T80_MCode:1579:88 */
  assign n5264 = ir == 8'b00101101;
  /*# T80_MCode:1579:88 */
  assign n5265 = n5262 | n5264;
  /*# T80_MCode:1579:99 */
  assign n5267 = ir == 8'b00101110;
  /*# T80_MCode:1579:99 */
  assign n5268 = n5265 | n5267;
  /*# T80_MCode:1579:110 */
  assign n5270 = ir == 8'b00101111;
  /*# T80_MCode:1579:110 */
  assign n5271 = n5268 | n5270;
  /*# T80_MCode:1580:33 */
  assign n5273 = ir == 8'b00110000;
  /*# T80_MCode:1580:33 */
  assign n5274 = n5271 | n5273;
  /*# T80_MCode:1580:44 */
  assign n5276 = ir == 8'b00110001;
  /*# T80_MCode:1580:44 */
  assign n5277 = n5274 | n5276;
  /*# T80_MCode:1580:55 */
  assign n5279 = ir == 8'b00110010;
  /*# T80_MCode:1580:55 */
  assign n5280 = n5277 | n5279;
  /*# T80_MCode:1580:66 */
  assign n5282 = ir == 8'b00110011;
  /*# T80_MCode:1580:66 */
  assign n5283 = n5280 | n5282;
  /*# T80_MCode:1580:77 */
  assign n5285 = ir == 8'b00110100;
  /*# T80_MCode:1580:77 */
  assign n5286 = n5283 | n5285;
  /*# T80_MCode:1580:88 */
  assign n5288 = ir == 8'b00110101;
  /*# T80_MCode:1580:88 */
  assign n5289 = n5286 | n5288;
  /*# T80_MCode:1580:99 */
  assign n5291 = ir == 8'b00110110;
  /*# T80_MCode:1580:99 */
  assign n5292 = n5289 | n5291;
  /*# T80_MCode:1580:110 */
  assign n5294 = ir == 8'b00110111;
  /*# T80_MCode:1580:110 */
  assign n5295 = n5292 | n5294;
  /*# T80_MCode:1581:33 */
  assign n5297 = ir == 8'b00111000;
  /*# T80_MCode:1581:33 */
  assign n5298 = n5295 | n5297;
  /*# T80_MCode:1581:44 */
  assign n5300 = ir == 8'b00111001;
  /*# T80_MCode:1581:44 */
  assign n5301 = n5298 | n5300;
  /*# T80_MCode:1581:55 */
  assign n5303 = ir == 8'b00111010;
  /*# T80_MCode:1581:55 */
  assign n5304 = n5301 | n5303;
  /*# T80_MCode:1581:66 */
  assign n5306 = ir == 8'b00111011;
  /*# T80_MCode:1581:66 */
  assign n5307 = n5304 | n5306;
  /*# T80_MCode:1581:77 */
  assign n5309 = ir == 8'b00111100;
  /*# T80_MCode:1581:77 */
  assign n5310 = n5307 | n5309;
  /*# T80_MCode:1581:88 */
  assign n5312 = ir == 8'b00111101;
  /*# T80_MCode:1581:88 */
  assign n5313 = n5310 | n5312;
  /*# T80_MCode:1581:99 */
  assign n5315 = ir == 8'b00111110;
  /*# T80_MCode:1581:99 */
  assign n5316 = n5313 | n5315;
  /*# T80_MCode:1581:110 */
  assign n5318 = ir == 8'b00111111;
  /*# T80_MCode:1581:110 */
  assign n5319 = n5316 | n5318;
  /*# T80_MCode:1584:33 */
  assign n5321 = ir == 8'b10000000;
  /*# T80_MCode:1584:33 */
  assign n5322 = n5319 | n5321;
  /*# T80_MCode:1584:44 */
  assign n5324 = ir == 8'b10000001;
  /*# T80_MCode:1584:44 */
  assign n5325 = n5322 | n5324;
  /*# T80_MCode:1584:55 */
  assign n5327 = ir == 8'b10000010;
  /*# T80_MCode:1584:55 */
  assign n5328 = n5325 | n5327;
  /*# T80_MCode:1584:66 */
  assign n5330 = ir == 8'b10000011;
  /*# T80_MCode:1584:66 */
  assign n5331 = n5328 | n5330;
  /*# T80_MCode:1584:77 */
  assign n5333 = ir == 8'b10000100;
  /*# T80_MCode:1584:77 */
  assign n5334 = n5331 | n5333;
  /*# T80_MCode:1584:88 */
  assign n5336 = ir == 8'b10000101;
  /*# T80_MCode:1584:88 */
  assign n5337 = n5334 | n5336;
  /*# T80_MCode:1584:99 */
  assign n5339 = ir == 8'b10000110;
  /*# T80_MCode:1584:99 */
  assign n5340 = n5337 | n5339;
  /*# T80_MCode:1584:110 */
  assign n5342 = ir == 8'b10000111;
  /*# T80_MCode:1584:110 */
  assign n5343 = n5340 | n5342;
  /*# T80_MCode:1585:33 */
  assign n5345 = ir == 8'b10001000;
  /*# T80_MCode:1585:33 */
  assign n5346 = n5343 | n5345;
  /*# T80_MCode:1585:44 */
  assign n5348 = ir == 8'b10001001;
  /*# T80_MCode:1585:44 */
  assign n5349 = n5346 | n5348;
  /*# T80_MCode:1585:55 */
  assign n5351 = ir == 8'b10001010;
  /*# T80_MCode:1585:55 */
  assign n5352 = n5349 | n5351;
  /*# T80_MCode:1585:66 */
  assign n5354 = ir == 8'b10001011;
  /*# T80_MCode:1585:66 */
  assign n5355 = n5352 | n5354;
  /*# T80_MCode:1585:77 */
  assign n5357 = ir == 8'b10001100;
  /*# T80_MCode:1585:77 */
  assign n5358 = n5355 | n5357;
  /*# T80_MCode:1585:88 */
  assign n5360 = ir == 8'b10001101;
  /*# T80_MCode:1585:88 */
  assign n5361 = n5358 | n5360;
  /*# T80_MCode:1585:99 */
  assign n5363 = ir == 8'b10001110;
  /*# T80_MCode:1585:99 */
  assign n5364 = n5361 | n5363;
  /*# T80_MCode:1585:110 */
  assign n5366 = ir == 8'b10001111;
  /*# T80_MCode:1585:110 */
  assign n5367 = n5364 | n5366;
  /*# T80_MCode:1586:33 */
  assign n5369 = ir == 8'b10010000;
  /*# T80_MCode:1586:33 */
  assign n5370 = n5367 | n5369;
  /*# T80_MCode:1586:44 */
  assign n5372 = ir == 8'b10010001;
  /*# T80_MCode:1586:44 */
  assign n5373 = n5370 | n5372;
  /*# T80_MCode:1586:55 */
  assign n5375 = ir == 8'b10010010;
  /*# T80_MCode:1586:55 */
  assign n5376 = n5373 | n5375;
  /*# T80_MCode:1586:66 */
  assign n5378 = ir == 8'b10010011;
  /*# T80_MCode:1586:66 */
  assign n5379 = n5376 | n5378;
  /*# T80_MCode:1586:77 */
  assign n5381 = ir == 8'b10010100;
  /*# T80_MCode:1586:77 */
  assign n5382 = n5379 | n5381;
  /*# T80_MCode:1586:88 */
  assign n5384 = ir == 8'b10010101;
  /*# T80_MCode:1586:88 */
  assign n5385 = n5382 | n5384;
  /*# T80_MCode:1586:99 */
  assign n5387 = ir == 8'b10010110;
  /*# T80_MCode:1586:99 */
  assign n5388 = n5385 | n5387;
  /*# T80_MCode:1586:110 */
  assign n5390 = ir == 8'b10010111;
  /*# T80_MCode:1586:110 */
  assign n5391 = n5388 | n5390;
  /*# T80_MCode:1587:33 */
  assign n5393 = ir == 8'b10011000;
  /*# T80_MCode:1587:33 */
  assign n5394 = n5391 | n5393;
  /*# T80_MCode:1587:44 */
  assign n5396 = ir == 8'b10011001;
  /*# T80_MCode:1587:44 */
  assign n5397 = n5394 | n5396;
  /*# T80_MCode:1587:55 */
  assign n5399 = ir == 8'b10011010;
  /*# T80_MCode:1587:55 */
  assign n5400 = n5397 | n5399;
  /*# T80_MCode:1587:66 */
  assign n5402 = ir == 8'b10011011;
  /*# T80_MCode:1587:66 */
  assign n5403 = n5400 | n5402;
  /*# T80_MCode:1587:77 */
  assign n5405 = ir == 8'b10011100;
  /*# T80_MCode:1587:77 */
  assign n5406 = n5403 | n5405;
  /*# T80_MCode:1587:88 */
  assign n5408 = ir == 8'b10011101;
  /*# T80_MCode:1587:88 */
  assign n5409 = n5406 | n5408;
  /*# T80_MCode:1587:99 */
  assign n5411 = ir == 8'b10011110;
  /*# T80_MCode:1587:99 */
  assign n5412 = n5409 | n5411;
  /*# T80_MCode:1587:110 */
  assign n5414 = ir == 8'b10011111;
  /*# T80_MCode:1587:110 */
  assign n5415 = n5412 | n5414;
  /*# T80_MCode:1588:33 */
  assign n5417 = ir == 8'b10100100;
  /*# T80_MCode:1588:33 */
  assign n5418 = n5415 | n5417;
  /*# T80_MCode:1588:88 */
  assign n5420 = ir == 8'b10100101;
  /*# T80_MCode:1588:88 */
  assign n5421 = n5418 | n5420;
  /*# T80_MCode:1588:99 */
  assign n5423 = ir == 8'b10100110;
  /*# T80_MCode:1588:99 */
  assign n5424 = n5421 | n5423;
  /*# T80_MCode:1588:110 */
  assign n5426 = ir == 8'b10100111;
  /*# T80_MCode:1588:110 */
  assign n5427 = n5424 | n5426;
  /*# T80_MCode:1589:33 */
  assign n5429 = ir == 8'b10101100;
  /*# T80_MCode:1589:33 */
  assign n5430 = n5427 | n5429;
  /*# T80_MCode:1589:88 */
  assign n5432 = ir == 8'b10101101;
  /*# T80_MCode:1589:88 */
  assign n5433 = n5430 | n5432;
  /*# T80_MCode:1589:99 */
  assign n5435 = ir == 8'b10101110;
  /*# T80_MCode:1589:99 */
  assign n5436 = n5433 | n5435;
  /*# T80_MCode:1589:110 */
  assign n5438 = ir == 8'b10101111;
  /*# T80_MCode:1589:110 */
  assign n5439 = n5436 | n5438;
  /*# T80_MCode:1590:33 */
  assign n5441 = ir == 8'b10110100;
  /*# T80_MCode:1590:33 */
  assign n5442 = n5439 | n5441;
  /*# T80_MCode:1590:88 */
  assign n5444 = ir == 8'b10110101;
  /*# T80_MCode:1590:88 */
  assign n5445 = n5442 | n5444;
  /*# T80_MCode:1590:99 */
  assign n5447 = ir == 8'b10110110;
  /*# T80_MCode:1590:99 */
  assign n5448 = n5445 | n5447;
  /*# T80_MCode:1590:110 */
  assign n5450 = ir == 8'b10110111;
  /*# T80_MCode:1590:110 */
  assign n5451 = n5448 | n5450;
  /*# T80_MCode:1591:33 */
  assign n5453 = ir == 8'b10111100;
  /*# T80_MCode:1591:33 */
  assign n5454 = n5451 | n5453;
  /*# T80_MCode:1591:88 */
  assign n5456 = ir == 8'b10111101;
  /*# T80_MCode:1591:88 */
  assign n5457 = n5454 | n5456;
  /*# T80_MCode:1591:99 */
  assign n5459 = ir == 8'b10111110;
  /*# T80_MCode:1591:99 */
  assign n5460 = n5457 | n5459;
  /*# T80_MCode:1591:110 */
  assign n5462 = ir == 8'b10111111;
  /*# T80_MCode:1591:110 */
  assign n5463 = n5460 | n5462;
  /*# T80_MCode:1592:33 */
  assign n5465 = ir == 8'b11000000;
  /*# T80_MCode:1592:33 */
  assign n5466 = n5463 | n5465;
  /*# T80_MCode:1592:44 */
  assign n5468 = ir == 8'b11000001;
  /*# T80_MCode:1592:44 */
  assign n5469 = n5466 | n5468;
  /*# T80_MCode:1592:55 */
  assign n5471 = ir == 8'b11000010;
  /*# T80_MCode:1592:55 */
  assign n5472 = n5469 | n5471;
  /*# T80_MCode:1592:66 */
  assign n5474 = ir == 8'b11000011;
  /*# T80_MCode:1592:66 */
  assign n5475 = n5472 | n5474;
  /*# T80_MCode:1592:77 */
  assign n5477 = ir == 8'b11000100;
  /*# T80_MCode:1592:77 */
  assign n5478 = n5475 | n5477;
  /*# T80_MCode:1592:88 */
  assign n5480 = ir == 8'b11000101;
  /*# T80_MCode:1592:88 */
  assign n5481 = n5478 | n5480;
  /*# T80_MCode:1592:99 */
  assign n5483 = ir == 8'b11000110;
  /*# T80_MCode:1592:99 */
  assign n5484 = n5481 | n5483;
  /*# T80_MCode:1592:110 */
  assign n5486 = ir == 8'b11000111;
  /*# T80_MCode:1592:110 */
  assign n5487 = n5484 | n5486;
  /*# T80_MCode:1593:33 */
  assign n5489 = ir == 8'b11001000;
  /*# T80_MCode:1593:33 */
  assign n5490 = n5487 | n5489;
  /*# T80_MCode:1593:44 */
  assign n5492 = ir == 8'b11001001;
  /*# T80_MCode:1593:44 */
  assign n5493 = n5490 | n5492;
  /*# T80_MCode:1593:55 */
  assign n5495 = ir == 8'b11001010;
  /*# T80_MCode:1593:55 */
  assign n5496 = n5493 | n5495;
  /*# T80_MCode:1593:66 */
  assign n5498 = ir == 8'b11001011;
  /*# T80_MCode:1593:66 */
  assign n5499 = n5496 | n5498;
  /*# T80_MCode:1593:77 */
  assign n5501 = ir == 8'b11001100;
  /*# T80_MCode:1593:77 */
  assign n5502 = n5499 | n5501;
  /*# T80_MCode:1593:88 */
  assign n5504 = ir == 8'b11001101;
  /*# T80_MCode:1593:88 */
  assign n5505 = n5502 | n5504;
  /*# T80_MCode:1593:99 */
  assign n5507 = ir == 8'b11001110;
  /*# T80_MCode:1593:99 */
  assign n5508 = n5505 | n5507;
  /*# T80_MCode:1593:110 */
  assign n5510 = ir == 8'b11001111;
  /*# T80_MCode:1593:110 */
  assign n5511 = n5508 | n5510;
  /*# T80_MCode:1594:33 */
  assign n5513 = ir == 8'b11010000;
  /*# T80_MCode:1594:33 */
  assign n5514 = n5511 | n5513;
  /*# T80_MCode:1594:44 */
  assign n5516 = ir == 8'b11010001;
  /*# T80_MCode:1594:44 */
  assign n5517 = n5514 | n5516;
  /*# T80_MCode:1594:55 */
  assign n5519 = ir == 8'b11010010;
  /*# T80_MCode:1594:55 */
  assign n5520 = n5517 | n5519;
  /*# T80_MCode:1594:66 */
  assign n5522 = ir == 8'b11010011;
  /*# T80_MCode:1594:66 */
  assign n5523 = n5520 | n5522;
  /*# T80_MCode:1594:77 */
  assign n5525 = ir == 8'b11010100;
  /*# T80_MCode:1594:77 */
  assign n5526 = n5523 | n5525;
  /*# T80_MCode:1594:88 */
  assign n5528 = ir == 8'b11010101;
  /*# T80_MCode:1594:88 */
  assign n5529 = n5526 | n5528;
  /*# T80_MCode:1594:99 */
  assign n5531 = ir == 8'b11010110;
  /*# T80_MCode:1594:99 */
  assign n5532 = n5529 | n5531;
  /*# T80_MCode:1594:110 */
  assign n5534 = ir == 8'b11010111;
  /*# T80_MCode:1594:110 */
  assign n5535 = n5532 | n5534;
  /*# T80_MCode:1595:33 */
  assign n5537 = ir == 8'b11011000;
  /*# T80_MCode:1595:33 */
  assign n5538 = n5535 | n5537;
  /*# T80_MCode:1595:44 */
  assign n5540 = ir == 8'b11011001;
  /*# T80_MCode:1595:44 */
  assign n5541 = n5538 | n5540;
  /*# T80_MCode:1595:55 */
  assign n5543 = ir == 8'b11011010;
  /*# T80_MCode:1595:55 */
  assign n5544 = n5541 | n5543;
  /*# T80_MCode:1595:66 */
  assign n5546 = ir == 8'b11011011;
  /*# T80_MCode:1595:66 */
  assign n5547 = n5544 | n5546;
  /*# T80_MCode:1595:77 */
  assign n5549 = ir == 8'b11011100;
  /*# T80_MCode:1595:77 */
  assign n5550 = n5547 | n5549;
  /*# T80_MCode:1595:88 */
  assign n5552 = ir == 8'b11011101;
  /*# T80_MCode:1595:88 */
  assign n5553 = n5550 | n5552;
  /*# T80_MCode:1595:99 */
  assign n5555 = ir == 8'b11011110;
  /*# T80_MCode:1595:99 */
  assign n5556 = n5553 | n5555;
  /*# T80_MCode:1595:110 */
  assign n5558 = ir == 8'b11011111;
  /*# T80_MCode:1595:110 */
  assign n5559 = n5556 | n5558;
  /*# T80_MCode:1596:33 */
  assign n5561 = ir == 8'b11100000;
  /*# T80_MCode:1596:33 */
  assign n5562 = n5559 | n5561;
  /*# T80_MCode:1596:44 */
  assign n5564 = ir == 8'b11100001;
  /*# T80_MCode:1596:44 */
  assign n5565 = n5562 | n5564;
  /*# T80_MCode:1596:55 */
  assign n5567 = ir == 8'b11100010;
  /*# T80_MCode:1596:55 */
  assign n5568 = n5565 | n5567;
  /*# T80_MCode:1596:66 */
  assign n5570 = ir == 8'b11100011;
  /*# T80_MCode:1596:66 */
  assign n5571 = n5568 | n5570;
  /*# T80_MCode:1596:77 */
  assign n5573 = ir == 8'b11100100;
  /*# T80_MCode:1596:77 */
  assign n5574 = n5571 | n5573;
  /*# T80_MCode:1596:88 */
  assign n5576 = ir == 8'b11100101;
  /*# T80_MCode:1596:88 */
  assign n5577 = n5574 | n5576;
  /*# T80_MCode:1596:99 */
  assign n5579 = ir == 8'b11100110;
  /*# T80_MCode:1596:99 */
  assign n5580 = n5577 | n5579;
  /*# T80_MCode:1596:110 */
  assign n5582 = ir == 8'b11100111;
  /*# T80_MCode:1596:110 */
  assign n5583 = n5580 | n5582;
  /*# T80_MCode:1597:33 */
  assign n5585 = ir == 8'b11101000;
  /*# T80_MCode:1597:33 */
  assign n5586 = n5583 | n5585;
  /*# T80_MCode:1597:44 */
  assign n5588 = ir == 8'b11101001;
  /*# T80_MCode:1597:44 */
  assign n5589 = n5586 | n5588;
  /*# T80_MCode:1597:55 */
  assign n5591 = ir == 8'b11101010;
  /*# T80_MCode:1597:55 */
  assign n5592 = n5589 | n5591;
  /*# T80_MCode:1597:66 */
  assign n5594 = ir == 8'b11101011;
  /*# T80_MCode:1597:66 */
  assign n5595 = n5592 | n5594;
  /*# T80_MCode:1597:77 */
  assign n5597 = ir == 8'b11101100;
  /*# T80_MCode:1597:77 */
  assign n5598 = n5595 | n5597;
  /*# T80_MCode:1597:88 */
  assign n5600 = ir == 8'b11101101;
  /*# T80_MCode:1597:88 */
  assign n5601 = n5598 | n5600;
  /*# T80_MCode:1597:99 */
  assign n5603 = ir == 8'b11101110;
  /*# T80_MCode:1597:99 */
  assign n5604 = n5601 | n5603;
  /*# T80_MCode:1597:110 */
  assign n5606 = ir == 8'b11101111;
  /*# T80_MCode:1597:110 */
  assign n5607 = n5604 | n5606;
  /*# T80_MCode:1598:33 */
  assign n5609 = ir == 8'b11110000;
  /*# T80_MCode:1598:33 */
  assign n5610 = n5607 | n5609;
  /*# T80_MCode:1598:44 */
  assign n5612 = ir == 8'b11110001;
  /*# T80_MCode:1598:44 */
  assign n5613 = n5610 | n5612;
  /*# T80_MCode:1598:55 */
  assign n5615 = ir == 8'b11110010;
  /*# T80_MCode:1598:55 */
  assign n5616 = n5613 | n5615;
  /*# T80_MCode:1598:66 */
  assign n5618 = ir == 8'b11110011;
  /*# T80_MCode:1598:66 */
  assign n5619 = n5616 | n5618;
  /*# T80_MCode:1598:77 */
  assign n5621 = ir == 8'b11110100;
  /*# T80_MCode:1598:77 */
  assign n5622 = n5619 | n5621;
  /*# T80_MCode:1598:88 */
  assign n5624 = ir == 8'b11110101;
  /*# T80_MCode:1598:88 */
  assign n5625 = n5622 | n5624;
  /*# T80_MCode:1598:99 */
  assign n5627 = ir == 8'b11110110;
  /*# T80_MCode:1598:99 */
  assign n5628 = n5625 | n5627;
  /*# T80_MCode:1598:110 */
  assign n5630 = ir == 8'b11110111;
  /*# T80_MCode:1598:110 */
  assign n5631 = n5628 | n5630;
  /*# T80_MCode:1599:33 */
  assign n5633 = ir == 8'b11111000;
  /*# T80_MCode:1599:33 */
  assign n5634 = n5631 | n5633;
  /*# T80_MCode:1599:44 */
  assign n5636 = ir == 8'b11111001;
  /*# T80_MCode:1599:44 */
  assign n5637 = n5634 | n5636;
  /*# T80_MCode:1599:55 */
  assign n5639 = ir == 8'b11111010;
  /*# T80_MCode:1599:55 */
  assign n5640 = n5637 | n5639;
  /*# T80_MCode:1599:66 */
  assign n5642 = ir == 8'b11111011;
  /*# T80_MCode:1599:66 */
  assign n5643 = n5640 | n5642;
  /*# T80_MCode:1599:77 */
  assign n5645 = ir == 8'b11111100;
  /*# T80_MCode:1599:77 */
  assign n5646 = n5643 | n5645;
  /*# T80_MCode:1599:88 */
  assign n5648 = ir == 8'b11111101;
  /*# T80_MCode:1599:88 */
  assign n5649 = n5646 | n5648;
  /*# T80_MCode:1599:99 */
  assign n5651 = ir == 8'b11111110;
  /*# T80_MCode:1599:99 */
  assign n5652 = n5649 | n5651;
  /*# T80_MCode:1599:110 */
  assign n5654 = ir == 8'b11111111;
  /*# T80_MCode:1599:110 */
  assign n5655 = n5652 | n5654;
  /*# T80_MCode:1601:25 */
  assign n5657 = ir == 8'b01111110;
  /*# T80_MCode:1601:40 */
  assign n5659 = ir == 8'b01111111;
  /*# T80_MCode:1601:40 */
  assign n5660 = n5657 | n5659;
  /*# T80_MCode:1605:25 */
  assign n5662 = ir == 8'b01010111;
  /*# T80_MCode:1609:25 */
  assign n5664 = ir == 8'b01011111;
  /*# T80_MCode:1613:25 */
  assign n5666 = ir == 8'b01000111;
  /*# T80_MCode:1617:25 */
  assign n5668 = ir == 8'b01001111;
  /*# T80_MCode:1625:38 */
  assign n5669 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1626:33 */
  assign n5671 = n5669 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1629:33 */
  assign n5673 = n5669 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1635:46 */
  assign n5674 = ir[5:4]; // extract
  /*# T80_MCode:1635:59 */
  assign n5676 = n5674 == 2'b11;
  /*# T80_MCode:1638:78 */
  assign n5677 = ir[5:4]; // extract
  /*# T80_MCode:1635:41 */
  assign n5679 = {n5677, 1'b1};
  /*# T80_MCode:1635:41 */
  assign n5681 = n5676 ? 3'b000 : n5679;
  /*# T80_MCode:1635:41 */
  assign n5684 = n5676 ? 1'b1 : 1'b0;
  /*# T80_MCode:1633:33 */
  assign n5686 = n5669 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:1645:46 */
  assign n5687 = ir[5:4]; // extract
  /*# T80_MCode:1645:59 */
  assign n5689 = n5687 == 2'b11;
  /*# T80_MCode:1648:78 */
  assign n5690 = ir[5:4]; // extract
  /*# T80_MCode:1645:41 */
  assign n5692 = {n5690, 1'b0};
  /*# T80_MCode:1645:41 */
  assign n5694 = n5689 ? 3'b001 : n5692;
  /*# T80_MCode:1645:41 */
  assign n5697 = n5689 ? 1'b1 : 1'b0;
  /*# T80_MCode:1643:33 */
  assign n5699 = n5669 == 31'b0000000000000000000000000000101;
  /*# T80_MCode:1625:33 */
  assign n5700 = {n5699, n5686, n5673, n5671};
  /*# T80_MCode:1625:33 */
  always @*
    case (n5700)
      4'b1000: n5704 = 1'b0;
      4'b0100: n5704 = 1'b0;
      4'b0010: n5704 = 1'b1;
      4'b0001: n5704 = 1'b1;
      default: n5704 = 1'b0;
    endcase
  /*# T80_MCode:1625:33 */
  always @*
    case (n5700)
      4'b1000: n5707 = 1'b0;
      4'b0100: n5707 = 1'b1;
      4'b0010: n5707 = 1'b0;
      4'b0001: n5707 = 1'b0;
      default: n5707 = 1'b0;
    endcase
  /*# T80_MCode:1625:33 */
  always @*
    case (n5700)
      4'b1000: n5711 = 1'b1;
      4'b0100: n5711 = 1'b1;
      4'b0010: n5711 = 1'b0;
      4'b0001: n5711 = 1'b0;
      default: n5711 = 1'b0;
    endcase
  /*# T80_MCode:1625:33 */
  always @*
    case (n5700)
      4'b1000: n5713 = n5694;
      4'b0100: n5713 = n5681;
      4'b0010: n5713 = 3'b000;
      4'b0001: n5713 = 3'b000;
      default: n5713 = 3'b000;
    endcase
  /*# T80_MCode:1625:33 */
  always @*
    case (n5700)
      4'b1000: n5715 = n5697;
      4'b0100: n5715 = n5684;
      4'b0010: n5715 = 1'b0;
      4'b0001: n5715 = 1'b0;
      default: n5715 = 1'b0;
    endcase
  /*# T80_MCode:1625:33 */
  always @*
    case (n5700)
      4'b1000: n5719 = 3'b111;
      4'b0100: n5719 = 3'b110;
      4'b0010: n5719 = 3'b110;
      4'b0001: n5719 = 3'b111;
      default: n5719 = 3'b111;
    endcase
  /*# T80_MCode:1625:33 */
  always @*
    case (n5700)
      4'b1000: n5722 = 1'b0;
      4'b0100: n5722 = 1'b0;
      4'b0010: n5722 = 1'b0;
      4'b0001: n5722 = 1'b1;
      default: n5722 = 1'b0;
    endcase
  /*# T80_MCode:1625:33 */
  always @*
    case (n5700)
      4'b1000: n5725 = 1'b0;
      4'b0100: n5725 = 1'b0;
      4'b0010: n5725 = 1'b1;
      4'b0001: n5725 = 1'b0;
      default: n5725 = 1'b0;
    endcase
  /*# T80_MCode:1622:25 */
  assign n5727 = ir == 8'b01001011;
  /*# T80_MCode:1622:40 */
  assign n5729 = ir == 8'b01011011;
  /*# T80_MCode:1622:40 */
  assign n5730 = n5727 | n5729;
  /*# T80_MCode:1622:51 */
  assign n5732 = ir == 8'b01101011;
  /*# T80_MCode:1622:51 */
  assign n5733 = n5730 | n5732;
  /*# T80_MCode:1622:62 */
  assign n5735 = ir == 8'b01111011;
  /*# T80_MCode:1622:62 */
  assign n5736 = n5733 | n5735;
  /*# T80_MCode:1656:38 */
  assign n5737 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1657:33 */
  assign n5739 = n5737 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1664:46 */
  assign n5740 = ir[5:4]; // extract
  /*# T80_MCode:1664:59 */
  assign n5742 = n5740 == 2'b11;
  /*# T80_MCode:1667:78 */
  assign n5743 = ir[5:4]; // extract
  /*# T80_MCode:1664:41 */
  assign n5746 = {1'b0, n5743, 1'b1};
  /*# T80_MCode:1664:41 */
  assign n5748 = n5742 ? 4'b1000 : n5746;
  /*# T80_MCode:1660:33 */
  assign n5750 = n5737 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1675:46 */
  assign n5751 = ir[5:4]; // extract
  /*# T80_MCode:1675:59 */
  assign n5753 = n5751 == 2'b11;
  /*# T80_MCode:1678:78 */
  assign n5754 = ir[5:4]; // extract
  /*# T80_MCode:1675:41 */
  assign n5757 = {1'b0, n5754, 1'b0};
  /*# T80_MCode:1675:41 */
  assign n5759 = n5753 ? 4'b1001 : n5757;
  /*# T80_MCode:1671:33 */
  assign n5761 = n5737 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:1682:33 */
  assign n5763 = n5737 == 31'b0000000000000000000000000000101;
  /*# T80_MCode:1656:33 */
  assign n5764 = {n5763, n5761, n5750, n5739};
  /*# T80_MCode:1656:33 */
  always @*
    case (n5764)
      4'b1000: n5768 = 1'b0;
      4'b0100: n5768 = 1'b0;
      4'b0010: n5768 = 1'b1;
      4'b0001: n5768 = 1'b1;
      default: n5768 = 1'b0;
    endcase
  /*# T80_MCode:1656:33 */
  always @*
    case (n5764)
      4'b1000: n5771 = 1'b0;
      4'b0100: n5771 = 1'b1;
      4'b0010: n5771 = 1'b0;
      4'b0001: n5771 = 1'b0;
      default: n5771 = 1'b0;
    endcase
  /*# T80_MCode:1656:33 */
  always @*
    case (n5764)
      4'b1000: n5773 = 4'b0000;
      4'b0100: n5773 = n5759;
      4'b0010: n5773 = n5748;
      4'b0001: n5773 = 4'b0000;
      default: n5773 = 4'b0000;
    endcase
  /*# T80_MCode:1656:33 */
  always @*
    case (n5764)
      4'b1000: n5777 = 3'b111;
      4'b0100: n5777 = 3'b110;
      4'b0010: n5777 = 3'b110;
      4'b0001: n5777 = 3'b111;
      default: n5777 = 3'b111;
    endcase
  /*# T80_MCode:1656:33 */
  always @*
    case (n5764)
      4'b1000: n5780 = 1'b0;
      4'b0100: n5780 = 1'b0;
      4'b0010: n5780 = 1'b0;
      4'b0001: n5780 = 1'b1;
      default: n5780 = 1'b0;
    endcase
  /*# T80_MCode:1656:33 */
  always @*
    case (n5764)
      4'b1000: n5783 = 1'b0;
      4'b0100: n5783 = 1'b0;
      4'b0010: n5783 = 1'b1;
      4'b0001: n5783 = 1'b0;
      default: n5783 = 1'b0;
    endcase
  /*# T80_MCode:1656:33 */
  always @*
    case (n5764)
      4'b1000: n5787 = 1'b1;
      4'b0100: n5787 = 1'b1;
      4'b0010: n5787 = 1'b0;
      4'b0001: n5787 = 1'b0;
      default: n5787 = 1'b0;
    endcase
  /*# T80_MCode:1653:25 */
  assign n5789 = ir == 8'b01000011;
  /*# T80_MCode:1653:40 */
  assign n5791 = ir == 8'b01010011;
  /*# T80_MCode:1653:40 */
  assign n5792 = n5789 | n5791;
  /*# T80_MCode:1653:51 */
  assign n5794 = ir == 8'b01100011;
  /*# T80_MCode:1653:51 */
  assign n5795 = n5792 | n5794;
  /*# T80_MCode:1653:62 */
  assign n5797 = ir == 8'b01110011;
  /*# T80_MCode:1653:62 */
  assign n5798 = n5795 | n5797;
  /*# T80_MCode:1689:38 */
  assign n5799 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1690:33 */
  assign n5801 = n5799 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1698:46 */
  assign n5803 = ir[3]; // extract
  /*# T80_MCode:1698:50 */
  assign n5804 = ~n5803;
  /*# T80_MCode:1698:41 */
  assign n5807 = n5804 ? 4'b0110 : 4'b1110;
  /*# T80_MCode:1693:33 */
  assign n5809 = n5799 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1707:46 */
  assign n5810 = ir[3]; // extract
  /*# T80_MCode:1707:50 */
  assign n5811 = ~n5810;
  /*# T80_MCode:1707:41 */
  assign n5814 = n5811 ? 4'b0101 : 4'b1101;
  /*# T80_MCode:1703:33 */
  assign n5816 = n5799 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1712:33 */
  assign n5818 = n5799 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:1689:33 */
  assign n5819 = {n5818, n5816, n5809, n5801};
  /*# T80_MCode:1689:33 */
  always @*
    case (n5819)
      4'b1000: n5822 = 3'b101;
      4'b0100: n5822 = 3'b101;
      4'b0010: n5822 = n1846;
      4'b0001: n5822 = n1846;
      default: n5822 = n1846;
    endcase
  /*# T80_MCode:1689:33 */
  always @*
    case (n5819)
      4'b1000: n5825 = 4'b0000;
      4'b0100: n5825 = n5814;
      4'b0010: n5825 = n5807;
      4'b0001: n5825 = 4'b1100;
      default: n5825 = 4'b0000;
    endcase
  /*# T80_MCode:1689:33 */
  always @*
    case (n5819)
      4'b1000: n5827 = 3'b000;
      4'b0100: n5827 = 3'b000;
      4'b0010: n5827 = 3'b111;
      4'b0001: n5827 = 3'b000;
      default: n5827 = 3'b000;
    endcase
  /*# T80_MCode:1689:33 */
  always @*
    case (n5819)
      4'b1000: n5830 = 4'b0000;
      4'b0100: n5830 = 4'b0000;
      4'b0010: n5830 = 4'b0110;
      4'b0001: n5830 = 4'b0000;
      default: n5830 = 4'b0000;
    endcase
  /*# T80_MCode:1689:33 */
  always @*
    case (n5819)
      4'b1000: n5832 = n1849;
      4'b0100: n5832 = n1849;
      4'b0010: n5832 = 4'b0000;
      4'b0001: n5832 = n1849;
      default: n5832 = n1849;
    endcase
  /*# T80_MCode:1689:33 */
  always @*
    case (n5819)
      4'b1000: n5836 = 3'b111;
      4'b0100: n5836 = 3'b111;
      4'b0010: n5836 = 3'b001;
      4'b0001: n5836 = 3'b010;
      default: n5836 = 3'b111;
    endcase
  /*# T80_MCode:1689:33 */
  always @*
    case (n5819)
      4'b1000: n5839 = 1'b0;
      4'b0100: n5839 = 1'b1;
      4'b0010: n5839 = 1'b0;
      4'b0001: n5839 = 1'b0;
      default: n5839 = 1'b0;
    endcase
  /*# T80_MCode:1689:33 */
  always @*
    case (n5819)
      4'b1000: n5842 = 1'b1;
      4'b0100: n5842 = 1'b0;
      4'b0010: n5842 = 1'b0;
      4'b0001: n5842 = 1'b0;
      default: n5842 = 1'b0;
    endcase
  /*# T80_MCode:1689:33 */
  always @*
    case (n5819)
      4'b1000: n5845 = 1'b0;
      4'b0100: n5845 = 1'b1;
      4'b0010: n5845 = 1'b0;
      4'b0001: n5845 = 1'b0;
      default: n5845 = 1'b0;
    endcase
  /*# T80_MCode:1686:25 */
  assign n5847 = ir == 8'b10100000;
  /*# T80_MCode:1686:41 */
  assign n5849 = ir == 8'b10101000;
  /*# T80_MCode:1686:41 */
  assign n5850 = n5847 | n5849;
  /*# T80_MCode:1686:54 */
  assign n5852 = ir == 8'b10110000;
  /*# T80_MCode:1686:54 */
  assign n5853 = n5850 | n5852;
  /*# T80_MCode:1686:67 */
  assign n5855 = ir == 8'b10111000;
  /*# T80_MCode:1686:67 */
  assign n5856 = n5853 | n5855;
  /*# T80_MCode:1720:38 */
  assign n5857 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1721:33 */
  assign n5859 = n5857 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1730:46 */
  assign n5861 = ir[3]; // extract
  /*# T80_MCode:1730:50 */
  assign n5862 = ~n5861;
  /*# T80_MCode:1730:41 */
  assign n5865 = n5862 ? 4'b0110 : 4'b1110;
  /*# T80_MCode:1724:33 */
  assign n5867 = n5857 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1735:33 */
  assign n5869 = n5857 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1739:33 */
  assign n5871 = n5857 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:1720:33 */
  assign n5872 = {n5871, n5869, n5867, n5859};
  /*# T80_MCode:1720:33 */
  always @*
    case (n5872)
      4'b1000: n5875 = 3'b101;
      4'b0100: n5875 = 3'b101;
      4'b0010: n5875 = n1846;
      4'b0001: n5875 = n1846;
      default: n5875 = n1846;
    endcase
  /*# T80_MCode:1720:33 */
  always @*
    case (n5872)
      4'b1000: n5878 = 4'b0000;
      4'b0100: n5878 = 4'b0000;
      4'b0010: n5878 = n5865;
      4'b0001: n5878 = 4'b1100;
      default: n5878 = 4'b0000;
    endcase
  /*# T80_MCode:1720:33 */
  always @*
    case (n5872)
      4'b1000: n5880 = 3'b000;
      4'b0100: n5880 = 3'b000;
      4'b0010: n5880 = 3'b111;
      4'b0001: n5880 = 3'b000;
      default: n5880 = 3'b000;
    endcase
  /*# T80_MCode:1720:33 */
  always @*
    case (n5872)
      4'b1000: n5883 = 4'b0000;
      4'b0100: n5883 = 4'b0000;
      4'b0010: n5883 = 4'b0110;
      4'b0001: n5883 = 4'b0000;
      default: n5883 = 4'b0000;
    endcase
  /*# T80_MCode:1720:33 */
  always @*
    case (n5872)
      4'b1000: n5885 = n1849;
      4'b0100: n5885 = n1849;
      4'b0010: n5885 = 4'b0111;
      4'b0001: n5885 = n1849;
      default: n5885 = n1849;
    endcase
  /*# T80_MCode:1720:33 */
  always @*
    case (n5872)
      4'b1000: n5888 = 1'b0;
      4'b0100: n5888 = 1'b0;
      4'b0010: n5888 = 1'b1;
      4'b0001: n5888 = 1'b0;
      default: n5888 = 1'b0;
    endcase
  /*# T80_MCode:1720:33 */
  always @*
    case (n5872)
      4'b1000: n5891 = 1'b0;
      4'b0100: n5891 = 1'b0;
      4'b0010: n5891 = 1'b1;
      4'b0001: n5891 = 1'b0;
      default: n5891 = 1'b0;
    endcase
  /*# T80_MCode:1720:33 */
  always @*
    case (n5872)
      4'b1000: n5894 = 3'b111;
      4'b0100: n5894 = 3'b111;
      4'b0010: n5894 = 3'b111;
      4'b0001: n5894 = 3'b010;
      default: n5894 = 3'b111;
    endcase
  /*# T80_MCode:1720:33 */
  always @*
    case (n5872)
      4'b1000: n5897 = 1'b0;
      4'b0100: n5897 = 1'b1;
      4'b0010: n5897 = 1'b0;
      4'b0001: n5897 = 1'b0;
      default: n5897 = 1'b0;
    endcase
  /*# T80_MCode:1720:33 */
  always @*
    case (n5872)
      4'b1000: n5901 = 1'b1;
      4'b0100: n5901 = 1'b1;
      4'b0010: n5901 = 1'b0;
      4'b0001: n5901 = 1'b0;
      default: n5901 = 1'b0;
    endcase
  /*# T80_MCode:1717:25 */
  assign n5903 = ir == 8'b10100001;
  /*# T80_MCode:1717:41 */
  assign n5905 = ir == 8'b10101001;
  /*# T80_MCode:1717:41 */
  assign n5906 = n5903 | n5905;
  /*# T80_MCode:1717:54 */
  assign n5908 = ir == 8'b10110001;
  /*# T80_MCode:1717:54 */
  assign n5909 = n5906 | n5908;
  /*# T80_MCode:1717:67 */
  assign n5911 = ir == 8'b10111001;
  /*# T80_MCode:1717:67 */
  assign n5912 = n5909 | n5911;
  /*# T80_MCode:1744:25 */
  assign n5914 = ir == 8'b01000100;
  /*# T80_MCode:1744:40 */
  assign n5916 = ir == 8'b01001100;
  /*# T80_MCode:1744:40 */
  assign n5917 = n5914 | n5916;
  /*# T80_MCode:1744:51 */
  assign n5919 = ir == 8'b01010100;
  /*# T80_MCode:1744:51 */
  assign n5920 = n5917 | n5919;
  /*# T80_MCode:1744:62 */
  assign n5922 = ir == 8'b01011100;
  /*# T80_MCode:1744:62 */
  assign n5923 = n5920 | n5922;
  /*# T80_MCode:1744:73 */
  assign n5925 = ir == 8'b01100100;
  /*# T80_MCode:1744:73 */
  assign n5926 = n5923 | n5925;
  /*# T80_MCode:1744:84 */
  assign n5928 = ir == 8'b01101100;
  /*# T80_MCode:1744:84 */
  assign n5929 = n5926 | n5928;
  /*# T80_MCode:1744:95 */
  assign n5931 = ir == 8'b01110100;
  /*# T80_MCode:1744:95 */
  assign n5932 = n5929 | n5931;
  /*# T80_MCode:1744:106 */
  assign n5934 = ir == 8'b01111100;
  /*# T80_MCode:1744:106 */
  assign n5935 = n5932 | n5934;
  /*# T80_MCode:1751:25 */
  assign n5937 = ir == 8'b01000110;
  /*# T80_MCode:1751:40 */
  assign n5939 = ir == 8'b01001110;
  /*# T80_MCode:1751:40 */
  assign n5940 = n5937 | n5939;
  /*# T80_MCode:1751:51 */
  assign n5942 = ir == 8'b01100110;
  /*# T80_MCode:1751:51 */
  assign n5943 = n5940 | n5942;
  /*# T80_MCode:1751:62 */
  assign n5945 = ir == 8'b01101110;
  /*# T80_MCode:1751:62 */
  assign n5946 = n5943 | n5945;
  /*# T80_MCode:1754:25 */
  assign n5948 = ir == 8'b01010110;
  /*# T80_MCode:1754:40 */
  assign n5950 = ir == 8'b01110110;
  /*# T80_MCode:1754:40 */
  assign n5951 = n5948 | n5950;
  /*# T80_MCode:1757:25 */
  assign n5953 = ir == 8'b01011110;
  /*# T80_MCode:1757:40 */
  assign n5955 = ir == 8'b01110111;
  /*# T80_MCode:1757:40 */
  assign n5956 = n5953 | n5955;
  /*# T80_MCode:1764:38 */
  assign n5957 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1771:68 */
  assign n5959 = ir[5:4]; // extract
  /*# T80_MCode:1771:46 */
  assign n5960 = {29'b0, n5959};  // uext
  /*# T80_MCode:1773:78 */
  assign n5961 = ir[5:4]; // extract
  /*# T80_MCode:1772:41 */
  assign n5964 = n5960 == 31'b0000000000000000000000000000000;
  /*# T80_MCode:1772:47 */
  assign n5966 = n5960 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1772:47 */
  assign n5967 = n5964 | n5966;
  /*# T80_MCode:1772:49 */
  assign n5969 = n5960 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1772:49 */
  assign n5970 = n5967 | n5969;
  /*# T80_MCode:1771:41 */
  always @*
    case (n5970)
      1'b1: n5972 = 1'b1;
      default: n5972 = 1'b0;
    endcase
  /*# T80_MCode:1771:41 */
  always @*
    case (n5970)
      1'b1: n5974 = n5961;
      default: n5974 = 2'b00;
    endcase
  /*# T80_MCode:1771:41 */
  always @*
    case (n5970)
      1'b1: n5977 = 1'b0;
      default: n5977 = 1'b1;
    endcase
  /*# T80_MCode:1765:33 */
  assign n5979 = n5957 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1786:68 */
  assign n5981 = ir[5:4]; // extract
  /*# T80_MCode:1786:46 */
  assign n5982 = {29'b0, n5981};  // uext
  /*# T80_MCode:1788:78 */
  assign n5983 = ir[5:4]; // extract
  /*# T80_MCode:1787:41 */
  assign n5986 = n5982 == 31'b0000000000000000000000000000000;
  /*# T80_MCode:1787:47 */
  assign n5988 = n5982 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1787:47 */
  assign n5989 = n5986 | n5988;
  /*# T80_MCode:1787:49 */
  assign n5991 = n5982 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1787:49 */
  assign n5992 = n5989 | n5991;
  /*# T80_MCode:1786:41 */
  always @*
    case (n5992)
      1'b1: n5994 = 1'b0;
      default: n5994 = 1'b1;
    endcase
  /*# T80_MCode:1786:41 */
  always @*
    case (n5992)
      1'b1: n5996 = n5983;
      default: n5996 = 2'b00;
    endcase
  /*# T80_MCode:1786:41 */
  always @*
    case (n5992)
      1'b1: n5999 = 1'b0;
      default: n5999 = 1'b1;
    endcase
  /*# T80_MCode:1780:33 */
  assign n6001 = n5957 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1764:33 */
  assign n6002 = {n6001, n5979};
  /*# T80_MCode:1764:33 */
  always @*
    case (n6002)
      2'b10: n6004 = n1846;
      2'b01: n6004 = 3'b100;
      default: n6004 = n1846;
    endcase
  /*# T80_MCode:1764:33 */
  always @*
    case (n6002)
      2'b10: n6008 = 1'b1;
      2'b01: n6008 = 1'b1;
      default: n6008 = 1'b0;
    endcase
  /*# T80_MCode:1764:33 */
  always @*
    case (n6002)
      2'b10: n6010 = 3'b100;
      2'b01: n6010 = 3'b101;
      default: n6010 = 3'b000;
    endcase
  /*# T80_MCode:1764:33 */
  always @*
    case (n6002)
      2'b10: n6012 = n5994;
      2'b01: n6012 = n5972;
      default: n6012 = 1'b0;
    endcase
  /*# T80_MCode:1764:33 */
  always @*
    case (n6002)
      2'b10: n6014 = n5996;
      2'b01: n6014 = n5974;
      default: n6014 = 2'b00;
    endcase
  /*# T80_MCode:1764:33 */
  always @*
    case (n6002)
      2'b10: n6016 = n5999;
      2'b01: n6016 = n5977;
      default: n6016 = 1'b0;
    endcase
  /*# T80_MCode:1764:33 */
  always @*
    case (n6002)
      2'b10: n6019 = 4'b0001;
      2'b01: n6019 = 4'b0001;
      default: n6019 = n1849;
    endcase
  /*# T80_MCode:1764:33 */
  always @*
    case (n6002)
      2'b10: n6023 = 1'b1;
      2'b01: n6023 = 1'b1;
      default: n6023 = 1'b0;
    endcase
  /*# T80_MCode:1764:33 */
  always @*
    case (n6002)
      2'b10: n6026 = 2'b00;
      2'b01: n6026 = 2'b11;
      default: n6026 = 2'b00;
    endcase
  /*# T80_MCode:1764:33 */
  always @*
    case (n6002)
      2'b10: n6030 = 1'b1;
      2'b01: n6030 = 1'b1;
      default: n6030 = 1'b0;
    endcase
  /*# T80_MCode:1761:25 */
  assign n6032 = ir == 8'b01001010;
  /*# T80_MCode:1761:40 */
  assign n6034 = ir == 8'b01011010;
  /*# T80_MCode:1761:40 */
  assign n6035 = n6032 | n6034;
  /*# T80_MCode:1761:51 */
  assign n6037 = ir == 8'b01101010;
  /*# T80_MCode:1761:51 */
  assign n6038 = n6035 | n6037;
  /*# T80_MCode:1761:62 */
  assign n6040 = ir == 8'b01111010;
  /*# T80_MCode:1761:62 */
  assign n6041 = n6038 | n6040;
  /*# T80_MCode:1798:38 */
  assign n6042 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1805:68 */
  assign n6044 = ir[5:4]; // extract
  /*# T80_MCode:1805:46 */
  assign n6045 = {29'b0, n6044};  // uext
  /*# T80_MCode:1807:78 */
  assign n6046 = ir[5:4]; // extract
  /*# T80_MCode:1806:41 */
  assign n6049 = n6045 == 31'b0000000000000000000000000000000;
  /*# T80_MCode:1806:47 */
  assign n6051 = n6045 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1806:47 */
  assign n6052 = n6049 | n6051;
  /*# T80_MCode:1806:49 */
  assign n6054 = n6045 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1806:49 */
  assign n6055 = n6052 | n6054;
  /*# T80_MCode:1805:41 */
  always @*
    case (n6055)
      1'b1: n6057 = 1'b1;
      default: n6057 = 1'b0;
    endcase
  /*# T80_MCode:1805:41 */
  always @*
    case (n6055)
      1'b1: n6059 = n6046;
      default: n6059 = 2'b00;
    endcase
  /*# T80_MCode:1805:41 */
  always @*
    case (n6055)
      1'b1: n6062 = 1'b0;
      default: n6062 = 1'b1;
    endcase
  /*# T80_MCode:1799:33 */
  assign n6064 = n6042 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1820:68 */
  assign n6066 = ir[5:4]; // extract
  /*# T80_MCode:1820:46 */
  assign n6067 = {29'b0, n6066};  // uext
  /*# T80_MCode:1822:78 */
  assign n6068 = ir[5:4]; // extract
  /*# T80_MCode:1821:41 */
  assign n6070 = n6067 == 31'b0000000000000000000000000000000;
  /*# T80_MCode:1821:47 */
  assign n6072 = n6067 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1821:47 */
  assign n6073 = n6070 | n6072;
  /*# T80_MCode:1821:49 */
  assign n6075 = n6067 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1821:49 */
  assign n6076 = n6073 | n6075;
  /*# T80_MCode:1820:41 */
  always @*
    case (n6076)
      1'b1: n6079 = 1'b0;
      default: n6079 = 1'b1;
    endcase
  /*# T80_MCode:1820:41 */
  always @*
    case (n6076)
      1'b1: n6081 = n6068;
      default: n6081 = 2'b00;
    endcase
  /*# T80_MCode:1820:41 */
  always @*
    case (n6076)
      1'b1: n6084 = 1'b0;
      default: n6084 = 1'b1;
    endcase
  /*# T80_MCode:1814:33 */
  assign n6086 = n6042 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1798:33 */
  assign n6087 = {n6086, n6064};
  /*# T80_MCode:1798:33 */
  always @*
    case (n6087)
      2'b10: n6089 = n1846;
      2'b01: n6089 = 3'b100;
      default: n6089 = n1846;
    endcase
  /*# T80_MCode:1798:33 */
  always @*
    case (n6087)
      2'b10: n6093 = 1'b1;
      2'b01: n6093 = 1'b1;
      default: n6093 = 1'b0;
    endcase
  /*# T80_MCode:1798:33 */
  always @*
    case (n6087)
      2'b10: n6095 = 3'b100;
      2'b01: n6095 = 3'b101;
      default: n6095 = 3'b000;
    endcase
  /*# T80_MCode:1798:33 */
  always @*
    case (n6087)
      2'b10: n6097 = n6079;
      2'b01: n6097 = n6057;
      default: n6097 = 1'b0;
    endcase
  /*# T80_MCode:1798:33 */
  always @*
    case (n6087)
      2'b10: n6099 = n6081;
      2'b01: n6099 = n6059;
      default: n6099 = 2'b00;
    endcase
  /*# T80_MCode:1798:33 */
  always @*
    case (n6087)
      2'b10: n6101 = n6084;
      2'b01: n6101 = n6062;
      default: n6101 = 1'b0;
    endcase
  /*# T80_MCode:1798:33 */
  always @*
    case (n6087)
      2'b10: n6104 = 4'b0011;
      2'b01: n6104 = 4'b0011;
      default: n6104 = n1849;
    endcase
  /*# T80_MCode:1798:33 */
  always @*
    case (n6087)
      2'b10: n6108 = 1'b1;
      2'b01: n6108 = 1'b1;
      default: n6108 = 1'b0;
    endcase
  /*# T80_MCode:1798:33 */
  always @*
    case (n6087)
      2'b10: n6111 = 2'b00;
      2'b01: n6111 = 2'b11;
      default: n6111 = 2'b00;
    endcase
  /*# T80_MCode:1798:33 */
  always @*
    case (n6087)
      2'b10: n6115 = 1'b1;
      2'b01: n6115 = 1'b1;
      default: n6115 = 1'b0;
    endcase
  /*# T80_MCode:1795:25 */
  assign n6117 = ir == 8'b01000010;
  /*# T80_MCode:1795:40 */
  assign n6119 = ir == 8'b01010010;
  /*# T80_MCode:1795:40 */
  assign n6120 = n6117 | n6119;
  /*# T80_MCode:1795:51 */
  assign n6122 = ir == 8'b01100010;
  /*# T80_MCode:1795:51 */
  assign n6123 = n6120 | n6122;
  /*# T80_MCode:1795:62 */
  assign n6125 = ir == 8'b01110010;
  /*# T80_MCode:1795:62 */
  assign n6126 = n6123 | n6125;
  /*# T80_MCode:1831:38 */
  assign n6127 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1832:33 */
  assign n6129 = n6127 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1834:33 */
  assign n6133 = n6127 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1840:33 */
  assign n6135 = n6127 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1845:33 */
  assign n6137 = n6127 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:1831:33 */
  assign n6138 = {n6137, n6135, n6133, n6129};
  /*# T80_MCode:1831:33 */
  always @*
    case (n6138)
      4'b1000: n6140 = n1846;
      4'b0100: n6140 = 3'b100;
      4'b0010: n6140 = n1846;
      4'b0001: n6140 = n1846;
      default: n6140 = n1846;
    endcase
  /*# T80_MCode:1831:33 */
  always @*
    case (n6138)
      4'b1000: n6143 = 1'b0;
      4'b0100: n6143 = 1'b0;
      4'b0010: n6143 = 1'b1;
      4'b0001: n6143 = 1'b0;
      default: n6143 = 1'b0;
    endcase
  /*# T80_MCode:1831:33 */
  always @*
    case (n6138)
      4'b1000: n6145 = 3'b000;
      4'b0100: n6145 = 3'b000;
      4'b0010: n6145 = 3'b111;
      4'b0001: n6145 = 3'b000;
      default: n6145 = 3'b000;
    endcase
  /*# T80_MCode:1831:33 */
  always @*
    case (n6138)
      4'b1000: n6147 = 3'b000;
      4'b0100: n6147 = 3'b000;
      4'b0010: n6147 = 3'b110;
      4'b0001: n6147 = 3'b000;
      default: n6147 = 3'b000;
    endcase
  /*# T80_MCode:1831:33 */
  always @*
    case (n6138)
      4'b1000: n6149 = n1849;
      4'b0100: n6149 = n1849;
      4'b0010: n6149 = 4'b1101;
      4'b0001: n6149 = n1849;
      default: n6149 = n1849;
    endcase
  /*# T80_MCode:1831:33 */
  always @*
    case (n6138)
      4'b1000: n6152 = 1'b0;
      4'b0100: n6152 = 1'b0;
      4'b0010: n6152 = 1'b1;
      4'b0001: n6152 = 1'b0;
      default: n6152 = 1'b0;
    endcase
  /*# T80_MCode:1831:33 */
  always @*
    case (n6138)
      4'b1000: n6156 = 3'b111;
      4'b0100: n6156 = 3'b010;
      4'b0010: n6156 = 3'b111;
      4'b0001: n6156 = 3'b010;
      default: n6156 = 3'b111;
    endcase
  /*# T80_MCode:1831:33 */
  always @*
    case (n6138)
      4'b1000: n6159 = 1'b0;
      4'b0100: n6159 = 1'b1;
      4'b0010: n6159 = 1'b0;
      4'b0001: n6159 = 1'b0;
      default: n6159 = 1'b0;
    endcase
  /*# T80_MCode:1831:33 */
  always @*
    case (n6138)
      4'b1000: n6162 = 1'b0;
      4'b0100: n6162 = 1'b1;
      4'b0010: n6162 = 1'b0;
      4'b0001: n6162 = 1'b0;
      default: n6162 = 1'b0;
    endcase
  /*# T80_MCode:1831:33 */
  always @*
    case (n6138)
      4'b1000: n6165 = 1'b1;
      4'b0100: n6165 = 1'b0;
      4'b0010: n6165 = 1'b0;
      4'b0001: n6165 = 1'b0;
      default: n6165 = 1'b0;
    endcase
  /*# T80_MCode:1828:25 */
  assign n6167 = ir == 8'b01101111;
  /*# T80_MCode:1852:38 */
  assign n6168 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1853:33 */
  assign n6170 = n6168 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1855:33 */
  assign n6174 = n6168 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1861:33 */
  assign n6176 = n6168 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1866:33 */
  assign n6178 = n6168 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:1852:33 */
  assign n6179 = {n6178, n6176, n6174, n6170};
  /*# T80_MCode:1852:33 */
  always @*
    case (n6179)
      4'b1000: n6181 = n1846;
      4'b0100: n6181 = 3'b100;
      4'b0010: n6181 = n1846;
      4'b0001: n6181 = n1846;
      default: n6181 = n1846;
    endcase
  /*# T80_MCode:1852:33 */
  always @*
    case (n6179)
      4'b1000: n6184 = 1'b0;
      4'b0100: n6184 = 1'b0;
      4'b0010: n6184 = 1'b1;
      4'b0001: n6184 = 1'b0;
      default: n6184 = 1'b0;
    endcase
  /*# T80_MCode:1852:33 */
  always @*
    case (n6179)
      4'b1000: n6186 = 3'b000;
      4'b0100: n6186 = 3'b000;
      4'b0010: n6186 = 3'b111;
      4'b0001: n6186 = 3'b000;
      default: n6186 = 3'b000;
    endcase
  /*# T80_MCode:1852:33 */
  always @*
    case (n6179)
      4'b1000: n6188 = 3'b000;
      4'b0100: n6188 = 3'b000;
      4'b0010: n6188 = 3'b110;
      4'b0001: n6188 = 3'b000;
      default: n6188 = 3'b000;
    endcase
  /*# T80_MCode:1852:33 */
  always @*
    case (n6179)
      4'b1000: n6190 = n1849;
      4'b0100: n6190 = n1849;
      4'b0010: n6190 = 4'b1110;
      4'b0001: n6190 = n1849;
      default: n6190 = n1849;
    endcase
  /*# T80_MCode:1852:33 */
  always @*
    case (n6179)
      4'b1000: n6193 = 1'b0;
      4'b0100: n6193 = 1'b0;
      4'b0010: n6193 = 1'b1;
      4'b0001: n6193 = 1'b0;
      default: n6193 = 1'b0;
    endcase
  /*# T80_MCode:1852:33 */
  always @*
    case (n6179)
      4'b1000: n6197 = 3'b111;
      4'b0100: n6197 = 3'b010;
      4'b0010: n6197 = 3'b111;
      4'b0001: n6197 = 3'b010;
      default: n6197 = 3'b111;
    endcase
  /*# T80_MCode:1852:33 */
  always @*
    case (n6179)
      4'b1000: n6200 = 1'b0;
      4'b0100: n6200 = 1'b1;
      4'b0010: n6200 = 1'b0;
      4'b0001: n6200 = 1'b0;
      default: n6200 = 1'b0;
    endcase
  /*# T80_MCode:1852:33 */
  always @*
    case (n6179)
      4'b1000: n6203 = 1'b0;
      4'b0100: n6203 = 1'b1;
      4'b0010: n6203 = 1'b0;
      4'b0001: n6203 = 1'b0;
      default: n6203 = 1'b0;
    endcase
  /*# T80_MCode:1852:33 */
  always @*
    case (n6179)
      4'b1000: n6206 = 1'b1;
      4'b0100: n6206 = 1'b0;
      4'b0010: n6206 = 1'b0;
      4'b0001: n6206 = 1'b0;
      default: n6206 = 1'b0;
    endcase
  /*# T80_MCode:1849:25 */
  assign n6208 = ir == 8'b01100111;
  /*# T80_MCode:1873:38 */
  assign n6209 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1874:33 */
  assign n6211 = n6209 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1876:33 */
  assign n6213 = n6209 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1880:33 */
  assign n6215 = n6209 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1873:33 */
  assign n6216 = {n6215, n6213, n6211};
  /*# T80_MCode:1873:33 */
  always @*
    case (n6216)
      3'b100: n6220 = 4'b0111;
      3'b010: n6220 = 4'b0111;
      3'b001: n6220 = 4'b0000;
      default: n6220 = 4'b0000;
    endcase
  /*# T80_MCode:1873:33 */
  always @*
    case (n6216)
      3'b100: n6224 = 3'b111;
      3'b010: n6224 = 3'b101;
      3'b001: n6224 = 3'b101;
      default: n6224 = 3'b111;
    endcase
  /*# T80_MCode:1873:33 */
  always @*
    case (n6216)
      3'b100: n6227 = 1'b1;
      3'b010: n6227 = 1'b0;
      3'b001: n6227 = 1'b0;
      default: n6227 = 1'b0;
    endcase
  /*# T80_MCode:1873:33 */
  always @*
    case (n6216)
      3'b100: n6230 = 1'b0;
      3'b010: n6230 = 1'b1;
      3'b001: n6230 = 1'b0;
      default: n6230 = 1'b0;
    endcase
  /*# T80_MCode:1873:33 */
  always @*
    case (n6216)
      3'b100: n6233 = 1'b1;
      3'b010: n6233 = 1'b0;
      3'b001: n6233 = 1'b0;
      default: n6233 = 1'b0;
    endcase
  /*# T80_MCode:1873:33 */
  always @*
    case (n6216)
      3'b100: n6236 = 1'b1;
      3'b010: n6236 = 1'b0;
      3'b001: n6236 = 1'b0;
      default: n6236 = 1'b0;
    endcase
  /*# T80_MCode:1870:25 */
  assign n6238 = ir == 8'b01000101;
  /*# T80_MCode:1870:40 */
  assign n6240 = ir == 8'b01001101;
  /*# T80_MCode:1870:40 */
  assign n6241 = n6238 | n6240;
  /*# T80_MCode:1870:51 */
  assign n6243 = ir == 8'b01010101;
  /*# T80_MCode:1870:51 */
  assign n6244 = n6241 | n6243;
  /*# T80_MCode:1870:62 */
  assign n6246 = ir == 8'b01011101;
  /*# T80_MCode:1870:62 */
  assign n6247 = n6244 | n6246;
  /*# T80_MCode:1870:73 */
  assign n6249 = ir == 8'b01100101;
  /*# T80_MCode:1870:73 */
  assign n6250 = n6247 | n6249;
  /*# T80_MCode:1870:84 */
  assign n6252 = ir == 8'b01101101;
  /*# T80_MCode:1870:84 */
  assign n6253 = n6250 | n6252;
  /*# T80_MCode:1870:95 */
  assign n6255 = ir == 8'b01110101;
  /*# T80_MCode:1870:95 */
  assign n6256 = n6253 | n6255;
  /*# T80_MCode:1870:106 */
  assign n6258 = ir == 8'b01111101;
  /*# T80_MCode:1870:106 */
  assign n6259 = n6256 | n6258;
  /*# T80_MCode:1890:38 */
  assign n6260 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1891:33 */
  assign n6262 = n6260 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1896:46 */
  assign n6263 = ir[5:3]; // extract
  /*# T80_MCode:1896:59 */
  assign n6265 = n6263 != 3'b110;
  /*# T80_MCode:1898:78 */
  assign n6266 = ir[5:3]; // extract
  /*# T80_MCode:1896:41 */
  assign n6269 = n6265 ? 1'b1 : 1'b0;
  /*# T80_MCode:1896:41 */
  assign n6271 = n6265 ? n6266 : 3'b000;
  /*# T80_MCode:1894:33 */
  assign n6273 = n6260 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1890:33 */
  assign n6274 = {n6273, n6262};
  /*# T80_MCode:1890:33 */
  always @*
    case (n6274)
      2'b10: n6276 = n6269;
      2'b01: n6276 = 1'b0;
      default: n6276 = 1'b0;
    endcase
  /*# T80_MCode:1890:33 */
  always @*
    case (n6274)
      2'b10: n6278 = n6271;
      2'b01: n6278 = 3'b000;
      default: n6278 = 3'b000;
    endcase
  /*# T80_MCode:1890:33 */
  always @*
    case (n6274)
      2'b10: n6281 = 3'b111;
      2'b01: n6281 = 3'b000;
      default: n6281 = 3'b111;
    endcase
  /*# T80_MCode:1890:33 */
  always @*
    case (n6274)
      2'b10: n6284 = 1'b1;
      2'b01: n6284 = 1'b0;
      default: n6284 = 1'b0;
    endcase
  /*# T80_MCode:1890:33 */
  always @*
    case (n6274)
      2'b10: n6287 = 1'b1;
      2'b01: n6287 = 1'b0;
      default: n6287 = 1'b0;
    endcase
  /*# T80_MCode:1890:33 */
  always @*
    case (n6274)
      2'b10: n6290 = 2'b00;
      2'b01: n6290 = 2'b01;
      default: n6290 = 2'b00;
    endcase
  /*# T80_MCode:1887:25 */
  assign n6292 = ir == 8'b01000000;
  /*# T80_MCode:1887:40 */
  assign n6294 = ir == 8'b01001000;
  /*# T80_MCode:1887:40 */
  assign n6295 = n6292 | n6294;
  /*# T80_MCode:1887:51 */
  assign n6297 = ir == 8'b01010000;
  /*# T80_MCode:1887:51 */
  assign n6298 = n6295 | n6297;
  /*# T80_MCode:1887:62 */
  assign n6300 = ir == 8'b01011000;
  /*# T80_MCode:1887:62 */
  assign n6301 = n6298 | n6300;
  /*# T80_MCode:1887:73 */
  assign n6303 = ir == 8'b01100000;
  /*# T80_MCode:1887:73 */
  assign n6304 = n6301 | n6303;
  /*# T80_MCode:1887:84 */
  assign n6306 = ir == 8'b01101000;
  /*# T80_MCode:1887:84 */
  assign n6307 = n6304 | n6306;
  /*# T80_MCode:1887:95 */
  assign n6309 = ir == 8'b01110000;
  /*# T80_MCode:1887:95 */
  assign n6310 = n6307 | n6309;
  /*# T80_MCode:1887:106 */
  assign n6312 = ir == 8'b01111000;
  /*# T80_MCode:1887:106 */
  assign n6313 = n6310 | n6312;
  /*# T80_MCode:1907:38 */
  assign n6314 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1911:78 */
  assign n6315 = ir[5:3]; // extract
  /*# T80_MCode:1912:46 */
  assign n6316 = ir[5:3]; // extract
  /*# T80_MCode:1912:59 */
  assign n6318 = n6316 == 3'b110;
  /*# T80_MCode:1912:41 */
  assign n6321 = n6318 ? 1'b1 : 1'b0;
  /*# T80_MCode:1908:33 */
  assign n6323 = n6314 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1915:33 */
  assign n6325 = n6314 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1907:33 */
  assign n6326 = {n6325, n6323};
  /*# T80_MCode:1907:33 */
  always @*
    case (n6326)
      2'b10: n6328 = 3'b000;
      2'b01: n6328 = n6315;
      default: n6328 = 3'b000;
    endcase
  /*# T80_MCode:1907:33 */
  always @*
    case (n6326)
      2'b10: n6330 = 1'b0;
      2'b01: n6330 = n6321;
      default: n6330 = 1'b0;
    endcase
  /*# T80_MCode:1907:33 */
  always @*
    case (n6326)
      2'b10: n6333 = 3'b111;
      2'b01: n6333 = 3'b000;
      default: n6333 = 3'b111;
    endcase
  /*# T80_MCode:1907:33 */
  always @*
    case (n6326)
      2'b10: n6336 = 1'b1;
      2'b01: n6336 = 1'b0;
      default: n6336 = 1'b0;
    endcase
  /*# T80_MCode:1907:33 */
  always @*
    case (n6326)
      2'b10: n6339 = 2'b00;
      2'b01: n6339 = 2'b01;
      default: n6339 = 2'b00;
    endcase
  /*# T80_MCode:1907:33 */
  always @*
    case (n6326)
      2'b10: n6342 = 1'b1;
      2'b01: n6342 = 1'b0;
      default: n6342 = 1'b0;
    endcase
  /*# T80_MCode:1903:25 */
  assign n6344 = ir == 8'b01000001;
  /*# T80_MCode:1903:40 */
  assign n6346 = ir == 8'b01001001;
  /*# T80_MCode:1903:40 */
  assign n6347 = n6344 | n6346;
  /*# T80_MCode:1903:51 */
  assign n6349 = ir == 8'b01010001;
  /*# T80_MCode:1903:51 */
  assign n6350 = n6347 | n6349;
  /*# T80_MCode:1903:62 */
  assign n6352 = ir == 8'b01011001;
  /*# T80_MCode:1903:62 */
  assign n6353 = n6350 | n6352;
  /*# T80_MCode:1903:73 */
  assign n6355 = ir == 8'b01100001;
  /*# T80_MCode:1903:73 */
  assign n6356 = n6353 | n6355;
  /*# T80_MCode:1903:84 */
  assign n6358 = ir == 8'b01101001;
  /*# T80_MCode:1903:84 */
  assign n6359 = n6356 | n6358;
  /*# T80_MCode:1903:95 */
  assign n6361 = ir == 8'b01110001;
  /*# T80_MCode:1903:95 */
  assign n6362 = n6359 | n6361;
  /*# T80_MCode:1903:106 */
  assign n6364 = ir == 8'b01111001;
  /*# T80_MCode:1903:106 */
  assign n6365 = n6362 | n6364;
  /*# T80_MCode:1923:38 */
  assign n6366 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1933:59 */
  assign n6367 = ir[3]; // extract
  /*# T80_MCode:1924:33 */
  assign n6369 = n6366 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1934:33 */
  assign n6371 = n6366 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1939:46 */
  assign n6372 = ir[3]; // extract
  /*# T80_MCode:1939:50 */
  assign n6373 = ~n6372;
  /*# T80_MCode:1939:41 */
  assign n6376 = n6373 ? 4'b0110 : 4'b1110;
  /*# T80_MCode:1938:33 */
  assign n6378 = n6366 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1946:33 */
  assign n6380 = n6366 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:1923:33 */
  assign n6381 = {n6380, n6378, n6371, n6369};
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6384 = 3'b101;
      4'b0100: n6384 = n1846;
      4'b0010: n6384 = n1846;
      4'b0001: n6384 = 3'b101;
      default: n6384 = n1846;
    endcase
  /*# T80_MCode:1939:41 */
  assign n6385 = n6376[2:0]; // extract
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6387 = 3'b000;
      4'b0100: n6387 = n6385;
      4'b0010: n6387 = 3'b000;
      4'b0001: n6387 = 3'b000;
      default: n6387 = 3'b000;
    endcase
  /*# T80_MCode:1939:41 */
  assign n6388 = n6376[3]; // extract
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6390 = 1'b0;
      4'b0100: n6390 = n6388;
      4'b0010: n6390 = 1'b0;
      4'b0001: n6390 = n6367;
      default: n6390 = 1'b0;
    endcase
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6393 = 1'b0;
      4'b0100: n6393 = 1'b0;
      4'b0010: n6393 = 1'b0;
      4'b0001: n6393 = 1'b1;
      default: n6393 = 1'b0;
    endcase
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6396 = 4'b0000;
      4'b0100: n6396 = 4'b0000;
      4'b0010: n6396 = 4'b0000;
      4'b0001: n6396 = 4'b0000;
      default: n6396 = 4'b0000;
    endcase
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6400 = 4'b0000;
      4'b0100: n6400 = 4'b0000;
      4'b0010: n6400 = 4'b0110;
      4'b0001: n6400 = 4'b1010;
      default: n6400 = 4'b0000;
    endcase
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6402 = n1849;
      4'b0100: n6402 = n1849;
      4'b0010: n6402 = n1849;
      4'b0001: n6402 = 4'b0010;
      default: n6402 = n1849;
    endcase
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6405 = 1'b0;
      4'b0100: n6405 = 1'b0;
      4'b0010: n6405 = 1'b0;
      4'b0001: n6405 = 1'b1;
      default: n6405 = 1'b0;
    endcase
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6409 = 3'b111;
      4'b0100: n6409 = 3'b111;
      4'b0010: n6409 = 3'b010;
      4'b0001: n6409 = 3'b000;
      default: n6409 = 3'b111;
    endcase
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6412 = 1'b0;
      4'b0100: n6412 = 1'b0;
      4'b0010: n6412 = 1'b1;
      4'b0001: n6412 = 1'b0;
      default: n6412 = 1'b0;
    endcase
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6415 = 1'b0;
      4'b0100: n6415 = 1'b1;
      4'b0010: n6415 = 1'b0;
      4'b0001: n6415 = 1'b0;
      default: n6415 = 1'b0;
    endcase
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6418 = 2'b00;
      4'b0100: n6418 = 2'b00;
      4'b0010: n6418 = 2'b00;
      4'b0001: n6418 = 2'b11;
      default: n6418 = 2'b00;
    endcase
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6421 = 1'b1;
      4'b0100: n6421 = 1'b0;
      4'b0010: n6421 = 1'b0;
      4'b0001: n6421 = 1'b0;
      default: n6421 = 1'b0;
    endcase
  /*# T80_MCode:1923:33 */
  always @*
    case (n6381)
      4'b1000: n6424 = 1'b0;
      4'b0100: n6424 = 1'b1;
      4'b0010: n6424 = 1'b0;
      4'b0001: n6424 = 1'b0;
      default: n6424 = 1'b0;
    endcase
  /*# T80_MCode:1920:25 */
  assign n6426 = ir == 8'b10100010;
  /*# T80_MCode:1920:41 */
  assign n6428 = ir == 8'b10101010;
  /*# T80_MCode:1920:41 */
  assign n6429 = n6426 | n6428;
  /*# T80_MCode:1920:54 */
  assign n6431 = ir == 8'b10110010;
  /*# T80_MCode:1920:54 */
  assign n6432 = n6429 | n6431;
  /*# T80_MCode:1920:67 */
  assign n6434 = ir == 8'b10111010;
  /*# T80_MCode:1920:67 */
  assign n6435 = n6432 | n6434;
  /*# T80_MCode:1954:38 */
  assign n6436 = {28'b0, mcycle};  // uext
  /*# T80_MCode:1955:33 */
  assign n6438 = n6436 == 31'b0000000000000000000000000000001;
  /*# T80_MCode:1967:59 */
  assign n6439 = ir[3]; // extract
  /*# T80_MCode:1963:33 */
  assign n6441 = n6436 == 31'b0000000000000000000000000000010;
  /*# T80_MCode:1969:46 */
  assign n6442 = ir[3]; // extract
  /*# T80_MCode:1969:50 */
  assign n6443 = ~n6442;
  /*# T80_MCode:1969:41 */
  assign n6446 = n6443 ? 4'b0110 : 4'b1110;
  /*# T80_MCode:1968:33 */
  assign n6448 = n6436 == 31'b0000000000000000000000000000011;
  /*# T80_MCode:1977:33 */
  assign n6450 = n6436 == 31'b0000000000000000000000000000100;
  /*# T80_MCode:1954:33 */
  assign n6451 = {n6450, n6448, n6441, n6438};
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6454 = 3'b101;
      4'b0100: n6454 = n1846;
      4'b0010: n6454 = n1846;
      4'b0001: n6454 = 3'b101;
      default: n6454 = n1846;
    endcase
  /*# T80_MCode:1969:41 */
  assign n6455 = n6446[2:0]; // extract
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6457 = 3'b000;
      4'b0100: n6457 = n6455;
      4'b0010: n6457 = 3'b000;
      4'b0001: n6457 = 3'b000;
      default: n6457 = 3'b000;
    endcase
  /*# T80_MCode:1969:41 */
  assign n6458 = n6446[3]; // extract
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6460 = 1'b0;
      4'b0100: n6460 = n6458;
      4'b0010: n6460 = n6439;
      4'b0001: n6460 = 1'b0;
      default: n6460 = 1'b0;
    endcase
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6463 = 1'b0;
      4'b0100: n6463 = 1'b0;
      4'b0010: n6463 = 1'b0;
      4'b0001: n6463 = 1'b1;
      default: n6463 = 1'b0;
    endcase
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6466 = 4'b0000;
      4'b0100: n6466 = 4'b0000;
      4'b0010: n6466 = 4'b0000;
      4'b0001: n6466 = 4'b0000;
      default: n6466 = 4'b0000;
    endcase
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6470 = 4'b0000;
      4'b0100: n6470 = 4'b0000;
      4'b0010: n6470 = 4'b0110;
      4'b0001: n6470 = 4'b1010;
      default: n6470 = 4'b0000;
    endcase
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6472 = n1849;
      4'b0100: n6472 = n1849;
      4'b0010: n6472 = n1849;
      4'b0001: n6472 = 4'b0010;
      default: n6472 = n1849;
    endcase
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6475 = 1'b0;
      4'b0100: n6475 = 1'b0;
      4'b0010: n6475 = 1'b0;
      4'b0001: n6475 = 1'b1;
      default: n6475 = 1'b0;
    endcase
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6479 = 3'b111;
      4'b0100: n6479 = 3'b111;
      4'b0010: n6479 = 3'b000;
      4'b0001: n6479 = 3'b010;
      default: n6479 = 3'b111;
    endcase
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6482 = 1'b0;
      4'b0100: n6482 = 1'b1;
      4'b0010: n6482 = 1'b0;
      4'b0001: n6482 = 1'b0;
      default: n6482 = 1'b0;
    endcase
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6485 = 1'b0;
      4'b0100: n6485 = 1'b1;
      4'b0010: n6485 = 1'b0;
      4'b0001: n6485 = 1'b0;
      default: n6485 = 1'b0;
    endcase
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6488 = 2'b00;
      4'b0100: n6488 = 2'b00;
      4'b0010: n6488 = 2'b11;
      4'b0001: n6488 = 2'b00;
      default: n6488 = 2'b00;
    endcase
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6491 = 1'b1;
      4'b0100: n6491 = 1'b0;
      4'b0010: n6491 = 1'b0;
      4'b0001: n6491 = 1'b0;
      default: n6491 = 1'b0;
    endcase
  /*# T80_MCode:1954:33 */
  always @*
    case (n6451)
      4'b1000: n6494 = 1'b0;
      4'b0100: n6494 = 1'b1;
      4'b0010: n6494 = 1'b0;
      4'b0001: n6494 = 1'b0;
      default: n6494 = 1'b0;
    endcase
  /*# T80_MCode:1951:25 */
  assign n6496 = ir == 8'b10100011;
  /*# T80_MCode:1951:41 */
  assign n6498 = ir == 8'b10101011;
  /*# T80_MCode:1951:41 */
  assign n6499 = n6496 | n6498;
  /*# T80_MCode:1951:54 */
  assign n6501 = ir == 8'b10110011;
  /*# T80_MCode:1951:54 */
  assign n6502 = n6499 | n6501;
  /*# T80_MCode:1951:67 */
  assign n6504 = ir == 8'b10111011;
  /*# T80_MCode:1951:67 */
  assign n6505 = n6502 | n6504;
  /*# T80_MCode:1573:25 */
  assign n6506 = {n6505, n6435, n6365, n6313, n6259, n6208, n6167, n6126, n6041, n5956, n5951, n5946, n5935, n5912, n5856, n5798, n5736, n5668, n5666, n5664, n5662, n5660, n5655};
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6522 = 3'b100;
      23'b01000000000000000000000: n6522 = 3'b100;
      23'b00100000000000000000000: n6522 = 3'b010;
      23'b00010000000000000000000: n6522 = 3'b010;
      23'b00001000000000000000000: n6522 = 3'b011;
      23'b00000100000000000000000: n6522 = 3'b100;
      23'b00000010000000000000000: n6522 = 3'b100;
      23'b00000001000000000000000: n6522 = 3'b011;
      23'b00000000100000000000000: n6522 = 3'b011;
      23'b00000000010000000000000: n6522 = 3'b001;
      23'b00000000001000000000000: n6522 = 3'b001;
      23'b00000000000100000000000: n6522 = 3'b001;
      23'b00000000000010000000000: n6522 = 3'b001;
      23'b00000000000001000000000: n6522 = 3'b100;
      23'b00000000000000100000000: n6522 = 3'b100;
      23'b00000000000000010000000: n6522 = 3'b101;
      23'b00000000000000001000000: n6522 = 3'b101;
      23'b00000000000000000100000: n6522 = 3'b001;
      23'b00000000000000000010000: n6522 = 3'b001;
      23'b00000000000000000001000: n6522 = 3'b001;
      23'b00000000000000000000100: n6522 = 3'b001;
      23'b00000000000000000000010: n6522 = 3'b001;
      23'b00000000000000000000001: n6522 = 3'b001;
      default: n6522 = 3'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6528 = n6454;
      23'b01000000000000000000000: n6528 = n6384;
      23'b00100000000000000000000: n6528 = n1846;
      23'b00010000000000000000000: n6528 = n1846;
      23'b00001000000000000000000: n6528 = n1846;
      23'b00000100000000000000000: n6528 = n6181;
      23'b00000010000000000000000: n6528 = n6140;
      23'b00000001000000000000000: n6528 = n6089;
      23'b00000000100000000000000: n6528 = n6004;
      23'b00000000010000000000000: n6528 = n1846;
      23'b00000000001000000000000: n6528 = n1846;
      23'b00000000000100000000000: n6528 = n1846;
      23'b00000000000010000000000: n6528 = n1846;
      23'b00000000000001000000000: n6528 = n5875;
      23'b00000000000000100000000: n6528 = n5822;
      23'b00000000000000010000000: n6528 = n1846;
      23'b00000000000000001000000: n6528 = n1846;
      23'b00000000000000000100000: n6528 = 3'b101;
      23'b00000000000000000010000: n6528 = 3'b101;
      23'b00000000000000000001000: n6528 = 3'b101;
      23'b00000000000000000000100: n6528 = 3'b101;
      23'b00000000000000000000010: n6528 = n1846;
      23'b00000000000000000000001: n6528 = n1846;
      default: n6528 = 3'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6531 = 1'b0;
      23'b01000000000000000000000: n6531 = 1'b0;
      23'b00100000000000000000000: n6531 = 1'b0;
      23'b00010000000000000000000: n6531 = 1'b0;
      23'b00001000000000000000000: n6531 = 1'b0;
      23'b00000100000000000000000: n6531 = 1'b0;
      23'b00000010000000000000000: n6531 = 1'b0;
      23'b00000001000000000000000: n6531 = 1'b0;
      23'b00000000100000000000000: n6531 = 1'b0;
      23'b00000000010000000000000: n6531 = 1'b0;
      23'b00000000001000000000000: n6531 = 1'b0;
      23'b00000000000100000000000: n6531 = 1'b0;
      23'b00000000000010000000000: n6531 = 1'b0;
      23'b00000000000001000000000: n6531 = 1'b0;
      23'b00000000000000100000000: n6531 = 1'b0;
      23'b00000000000000010000000: n6531 = n5768;
      23'b00000000000000001000000: n6531 = n5704;
      23'b00000000000000000100000: n6531 = 1'b0;
      23'b00000000000000000010000: n6531 = 1'b0;
      23'b00000000000000000001000: n6531 = 1'b0;
      23'b00000000000000000000100: n6531 = 1'b0;
      23'b00000000000000000000010: n6531 = 1'b0;
      23'b00000000000000000000001: n6531 = 1'b0;
      default: n6531 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6534 = 1'b0;
      23'b01000000000000000000000: n6534 = 1'b0;
      23'b00100000000000000000000: n6534 = 1'b0;
      23'b00010000000000000000000: n6534 = 1'b0;
      23'b00001000000000000000000: n6534 = 1'b0;
      23'b00000100000000000000000: n6534 = 1'b0;
      23'b00000010000000000000000: n6534 = 1'b0;
      23'b00000001000000000000000: n6534 = 1'b0;
      23'b00000000100000000000000: n6534 = 1'b0;
      23'b00000000010000000000000: n6534 = 1'b0;
      23'b00000000001000000000000: n6534 = 1'b0;
      23'b00000000000100000000000: n6534 = 1'b0;
      23'b00000000000010000000000: n6534 = 1'b0;
      23'b00000000000001000000000: n6534 = 1'b0;
      23'b00000000000000100000000: n6534 = 1'b0;
      23'b00000000000000010000000: n6534 = n5771;
      23'b00000000000000001000000: n6534 = n5707;
      23'b00000000000000000100000: n6534 = 1'b0;
      23'b00000000000000000010000: n6534 = 1'b0;
      23'b00000000000000000001000: n6534 = 1'b0;
      23'b00000000000000000000100: n6534 = 1'b0;
      23'b00000000000000000000010: n6534 = 1'b0;
      23'b00000000000000000000001: n6534 = 1'b0;
      default: n6534 = 1'bX;
    endcase
  /*# T80_MCode:1689:33 */
  assign n6535 = n5825[2:0]; // extract
  /*# T80_MCode:1720:33 */
  assign n6536 = n5878[2:0]; // extract
  /*# T80_MCode:1873:33 */
  assign n6537 = n6220[2:0]; // extract
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6540 = n6457;
      23'b01000000000000000000000: n6540 = n6387;
      23'b00100000000000000000000: n6540 = 3'b000;
      23'b00010000000000000000000: n6540 = 3'b000;
      23'b00001000000000000000000: n6540 = n6537;
      23'b00000100000000000000000: n6540 = 3'b000;
      23'b00000010000000000000000: n6540 = 3'b000;
      23'b00000001000000000000000: n6540 = 3'b000;
      23'b00000000100000000000000: n6540 = 3'b000;
      23'b00000000010000000000000: n6540 = 3'b000;
      23'b00000000001000000000000: n6540 = 3'b000;
      23'b00000000000100000000000: n6540 = 3'b000;
      23'b00000000000010000000000: n6540 = 3'b000;
      23'b00000000000001000000000: n6540 = n6536;
      23'b00000000000000100000000: n6540 = n6535;
      23'b00000000000000010000000: n6540 = 3'b000;
      23'b00000000000000001000000: n6540 = 3'b000;
      23'b00000000000000000100000: n6540 = 3'b000;
      23'b00000000000000000010000: n6540 = 3'b000;
      23'b00000000000000000001000: n6540 = 3'b000;
      23'b00000000000000000000100: n6540 = 3'b000;
      23'b00000000000000000000010: n6540 = 3'b000;
      23'b00000000000000000000001: n6540 = 3'b000;
      default: n6540 = 3'bX;
    endcase
  /*# T80_MCode:1689:33 */
  assign n6541 = n5825[3]; // extract
  /*# T80_MCode:1720:33 */
  assign n6542 = n5878[3]; // extract
  /*# T80_MCode:1873:33 */
  assign n6543 = n6220[3]; // extract
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6546 = n6460;
      23'b01000000000000000000000: n6546 = n6390;
      23'b00100000000000000000000: n6546 = 1'b0;
      23'b00010000000000000000000: n6546 = 1'b0;
      23'b00001000000000000000000: n6546 = n6543;
      23'b00000100000000000000000: n6546 = 1'b0;
      23'b00000010000000000000000: n6546 = 1'b0;
      23'b00000001000000000000000: n6546 = 1'b0;
      23'b00000000100000000000000: n6546 = 1'b0;
      23'b00000000010000000000000: n6546 = 1'b0;
      23'b00000000001000000000000: n6546 = 1'b0;
      23'b00000000000100000000000: n6546 = 1'b0;
      23'b00000000000010000000000: n6546 = 1'b0;
      23'b00000000000001000000000: n6546 = n6542;
      23'b00000000000000100000000: n6546 = n6541;
      23'b00000000000000010000000: n6546 = 1'b0;
      23'b00000000000000001000000: n6546 = 1'b0;
      23'b00000000000000000100000: n6546 = 1'b0;
      23'b00000000000000000010000: n6546 = 1'b0;
      23'b00000000000000000001000: n6546 = 1'b0;
      23'b00000000000000000000100: n6546 = 1'b0;
      23'b00000000000000000000010: n6546 = 1'b0;
      23'b00000000000000000000001: n6546 = 1'b0;
      default: n6546 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6549 = n6463;
      23'b01000000000000000000000: n6549 = n6393;
      23'b00100000000000000000000: n6549 = 1'b0;
      23'b00010000000000000000000: n6549 = n6276;
      23'b00001000000000000000000: n6549 = 1'b0;
      23'b00000100000000000000000: n6549 = n6184;
      23'b00000010000000000000000: n6549 = n6143;
      23'b00000001000000000000000: n6549 = n6093;
      23'b00000000100000000000000: n6549 = n6008;
      23'b00000000010000000000000: n6549 = 1'b0;
      23'b00000000001000000000000: n6549 = 1'b0;
      23'b00000000000100000000000: n6549 = 1'b0;
      23'b00000000000010000000000: n6549 = 1'b0;
      23'b00000000000001000000000: n6549 = 1'b0;
      23'b00000000000000100000000: n6549 = 1'b0;
      23'b00000000000000010000000: n6549 = 1'b0;
      23'b00000000000000001000000: n6549 = n5711;
      23'b00000000000000000100000: n6549 = 1'b0;
      23'b00000000000000000010000: n6549 = 1'b0;
      23'b00000000000000000001000: n6549 = 1'b0;
      23'b00000000000000000000100: n6549 = 1'b0;
      23'b00000000000000000000010: n6549 = 1'b0;
      23'b00000000000000000000001: n6549 = 1'b0;
      default: n6549 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6553 = 1'b0;
      23'b01000000000000000000000: n6553 = 1'b0;
      23'b00100000000000000000000: n6553 = 1'b0;
      23'b00010000000000000000000: n6553 = 1'b0;
      23'b00001000000000000000000: n6553 = 1'b0;
      23'b00000100000000000000000: n6553 = 1'b0;
      23'b00000010000000000000000: n6553 = 1'b0;
      23'b00000001000000000000000: n6553 = 1'b0;
      23'b00000000100000000000000: n6553 = 1'b0;
      23'b00000000010000000000000: n6553 = 1'b0;
      23'b00000000001000000000000: n6553 = 1'b0;
      23'b00000000000100000000000: n6553 = 1'b0;
      23'b00000000000010000000000: n6553 = 1'b1;
      23'b00000000000001000000000: n6553 = 1'b0;
      23'b00000000000000100000000: n6553 = 1'b0;
      23'b00000000000000010000000: n6553 = 1'b0;
      23'b00000000000000001000000: n6553 = 1'b0;
      23'b00000000000000000100000: n6553 = 1'b0;
      23'b00000000000000000010000: n6553 = 1'b0;
      23'b00000000000000000001000: n6553 = 1'b0;
      23'b00000000000000000000100: n6553 = 1'b0;
      23'b00000000000000000000010: n6553 = 1'b0;
      23'b00000000000000000000001: n6553 = 1'b0;
      default: n6553 = 1'bX;
    endcase
  /*# T80_MCode:1923:33 */
  assign n6555 = n6396[2:0]; // extract
  /*# T80_MCode:1954:33 */
  assign n6556 = n6466[2:0]; // extract
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6559 = n6556;
      23'b01000000000000000000000: n6559 = n6555;
      23'b00100000000000000000000: n6559 = 3'b000;
      23'b00010000000000000000000: n6559 = n6278;
      23'b00001000000000000000000: n6559 = 3'b000;
      23'b00000100000000000000000: n6559 = n6186;
      23'b00000010000000000000000: n6559 = n6145;
      23'b00000001000000000000000: n6559 = n6095;
      23'b00000000100000000000000: n6559 = n6010;
      23'b00000000010000000000000: n6559 = 3'b000;
      23'b00000000001000000000000: n6559 = 3'b000;
      23'b00000000000100000000000: n6559 = 3'b000;
      23'b00000000000010000000000: n6559 = 3'b010;
      23'b00000000000001000000000: n6559 = n5880;
      23'b00000000000000100000000: n6559 = n5827;
      23'b00000000000000010000000: n6559 = 3'b000;
      23'b00000000000000001000000: n6559 = n5713;
      23'b00000000000000000100000: n6559 = 3'b000;
      23'b00000000000000000010000: n6559 = 3'b000;
      23'b00000000000000000001000: n6559 = 3'b000;
      23'b00000000000000000000100: n6559 = 3'b000;
      23'b00000000000000000000010: n6559 = 3'b000;
      23'b00000000000000000000001: n6559 = 3'b000;
      default: n6559 = 3'bX;
    endcase
  /*# T80_MCode:1923:33 */
  assign n6561 = n6396[3]; // extract
  /*# T80_MCode:1954:33 */
  assign n6562 = n6466[3]; // extract
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6565 = n6562;
      23'b01000000000000000000000: n6565 = n6561;
      23'b00100000000000000000000: n6565 = 1'b0;
      23'b00010000000000000000000: n6565 = 1'b0;
      23'b00001000000000000000000: n6565 = 1'b0;
      23'b00000100000000000000000: n6565 = 1'b0;
      23'b00000010000000000000000: n6565 = 1'b0;
      23'b00000001000000000000000: n6565 = 1'b0;
      23'b00000000100000000000000: n6565 = 1'b0;
      23'b00000000010000000000000: n6565 = 1'b0;
      23'b00000000001000000000000: n6565 = 1'b0;
      23'b00000000000100000000000: n6565 = 1'b0;
      23'b00000000000010000000000: n6565 = 1'b1;
      23'b00000000000001000000000: n6565 = 1'b0;
      23'b00000000000000100000000: n6565 = 1'b0;
      23'b00000000000000010000000: n6565 = 1'b0;
      23'b00000000000000001000000: n6565 = n5715;
      23'b00000000000000000100000: n6565 = 1'b0;
      23'b00000000000000000010000: n6565 = 1'b0;
      23'b00000000000000000001000: n6565 = 1'b0;
      23'b00000000000000000000100: n6565 = 1'b0;
      23'b00000000000000000000010: n6565 = 1'b0;
      23'b00000000000000000000001: n6565 = 1'b0;
      default: n6565 = 1'bX;
    endcase
  /*# T80_MCode:1656:33 */
  assign n6566 = n5773[0]; // extract
  /*# T80_MCode:1689:33 */
  assign n6567 = n5830[0]; // extract
  /*# T80_MCode:1720:33 */
  assign n6568 = n5883[0]; // extract
  /*# T80_MCode:1831:33 */
  assign n6570 = n6147[0]; // extract
  /*# T80_MCode:1852:33 */
  assign n6571 = n6188[0]; // extract
  /*# T80_MCode:1907:33 */
  assign n6572 = n6328[0]; // extract
  /*# T80_MCode:1923:33 */
  assign n6573 = n6400[0]; // extract
  /*# T80_MCode:1954:33 */
  assign n6574 = n6470[0]; // extract
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6577 = n6574;
      23'b01000000000000000000000: n6577 = n6573;
      23'b00100000000000000000000: n6577 = n6572;
      23'b00010000000000000000000: n6577 = 1'b0;
      23'b00001000000000000000000: n6577 = 1'b0;
      23'b00000100000000000000000: n6577 = n6571;
      23'b00000010000000000000000: n6577 = n6570;
      23'b00000001000000000000000: n6577 = n6097;
      23'b00000000100000000000000: n6577 = n6012;
      23'b00000000010000000000000: n6577 = 1'b0;
      23'b00000000001000000000000: n6577 = 1'b0;
      23'b00000000000100000000000: n6577 = 1'b0;
      23'b00000000000010000000000: n6577 = 1'b1;
      23'b00000000000001000000000: n6577 = n6568;
      23'b00000000000000100000000: n6577 = n6567;
      23'b00000000000000010000000: n6577 = n6566;
      23'b00000000000000001000000: n6577 = 1'b0;
      23'b00000000000000000100000: n6577 = 1'b0;
      23'b00000000000000000010000: n6577 = 1'b0;
      23'b00000000000000000001000: n6577 = 1'b0;
      23'b00000000000000000000100: n6577 = 1'b0;
      23'b00000000000000000000010: n6577 = 1'b0;
      23'b00000000000000000000001: n6577 = 1'b0;
      default: n6577 = 1'bX;
    endcase
  /*# T80_MCode:1656:33 */
  assign n6578 = n5773[2:1]; // extract
  /*# T80_MCode:1689:33 */
  assign n6579 = n5830[2:1]; // extract
  /*# T80_MCode:1720:33 */
  assign n6580 = n5883[2:1]; // extract
  /*# T80_MCode:1831:33 */
  assign n6582 = n6147[2:1]; // extract
  /*# T80_MCode:1852:33 */
  assign n6583 = n6188[2:1]; // extract
  /*# T80_MCode:1907:33 */
  assign n6584 = n6328[2:1]; // extract
  /*# T80_MCode:1923:33 */
  assign n6585 = n6400[2:1]; // extract
  /*# T80_MCode:1954:33 */
  assign n6586 = n6470[2:1]; // extract
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6589 = n6586;
      23'b01000000000000000000000: n6589 = n6585;
      23'b00100000000000000000000: n6589 = n6584;
      23'b00010000000000000000000: n6589 = 2'b00;
      23'b00001000000000000000000: n6589 = 2'b00;
      23'b00000100000000000000000: n6589 = n6583;
      23'b00000010000000000000000: n6589 = n6582;
      23'b00000001000000000000000: n6589 = n6099;
      23'b00000000100000000000000: n6589 = n6014;
      23'b00000000010000000000000: n6589 = 2'b00;
      23'b00000000001000000000000: n6589 = 2'b00;
      23'b00000000000100000000000: n6589 = 2'b00;
      23'b00000000000010000000000: n6589 = 2'b11;
      23'b00000000000001000000000: n6589 = n6580;
      23'b00000000000000100000000: n6589 = n6579;
      23'b00000000000000010000000: n6589 = n6578;
      23'b00000000000000001000000: n6589 = 2'b00;
      23'b00000000000000000100000: n6589 = 2'b00;
      23'b00000000000000000010000: n6589 = 2'b00;
      23'b00000000000000000001000: n6589 = 2'b00;
      23'b00000000000000000000100: n6589 = 2'b00;
      23'b00000000000000000000010: n6589 = 2'b00;
      23'b00000000000000000000001: n6589 = 2'b00;
      default: n6589 = 2'bX;
    endcase
  /*# T80_MCode:1656:33 */
  assign n6590 = n5773[3]; // extract
  /*# T80_MCode:1689:33 */
  assign n6591 = n5830[3]; // extract
  /*# T80_MCode:1720:33 */
  assign n6592 = n5883[3]; // extract
  /*# T80_MCode:1923:33 */
  assign n6594 = n6400[3]; // extract
  /*# T80_MCode:1954:33 */
  assign n6595 = n6470[3]; // extract
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6598 = n6595;
      23'b01000000000000000000000: n6598 = n6594;
      23'b00100000000000000000000: n6598 = n6330;
      23'b00010000000000000000000: n6598 = 1'b0;
      23'b00001000000000000000000: n6598 = 1'b0;
      23'b00000100000000000000000: n6598 = 1'b0;
      23'b00000010000000000000000: n6598 = 1'b0;
      23'b00000001000000000000000: n6598 = n6101;
      23'b00000000100000000000000: n6598 = n6016;
      23'b00000000010000000000000: n6598 = 1'b0;
      23'b00000000001000000000000: n6598 = 1'b0;
      23'b00000000000100000000000: n6598 = 1'b0;
      23'b00000000000010000000000: n6598 = 1'b0;
      23'b00000000000001000000000: n6598 = n6592;
      23'b00000000000000100000000: n6598 = n6591;
      23'b00000000000000010000000: n6598 = n6590;
      23'b00000000000000001000000: n6598 = 1'b0;
      23'b00000000000000000100000: n6598 = 1'b0;
      23'b00000000000000000010000: n6598 = 1'b0;
      23'b00000000000000000001000: n6598 = 1'b0;
      23'b00000000000000000000100: n6598 = 1'b0;
      23'b00000000000000000000010: n6598 = 1'b0;
      23'b00000000000000000000001: n6598 = 1'b0;
      default: n6598 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6601 = n6472;
      23'b01000000000000000000000: n6601 = n6402;
      23'b00100000000000000000000: n6601 = n1849;
      23'b00010000000000000000000: n6601 = n1849;
      23'b00001000000000000000000: n6601 = n1849;
      23'b00000100000000000000000: n6601 = n6190;
      23'b00000010000000000000000: n6601 = n6149;
      23'b00000001000000000000000: n6601 = n6104;
      23'b00000000100000000000000: n6601 = n6019;
      23'b00000000010000000000000: n6601 = n1849;
      23'b00000000001000000000000: n6601 = n1849;
      23'b00000000000100000000000: n6601 = n1849;
      23'b00000000000010000000000: n6601 = 4'b0010;
      23'b00000000000001000000000: n6601 = n5885;
      23'b00000000000000100000000: n6601 = n5832;
      23'b00000000000000010000000: n6601 = n1849;
      23'b00000000000000001000000: n6601 = n1849;
      23'b00000000000000000100000: n6601 = n1849;
      23'b00000000000000000010000: n6601 = n1849;
      23'b00000000000000000001000: n6601 = n1849;
      23'b00000000000000000000100: n6601 = n1849;
      23'b00000000000000000000010: n6601 = n1849;
      23'b00000000000000000000001: n6601 = n1849;
      default: n6601 = 4'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6605 = n6475;
      23'b01000000000000000000000: n6605 = n6405;
      23'b00100000000000000000000: n6605 = 1'b0;
      23'b00010000000000000000000: n6605 = 1'b0;
      23'b00001000000000000000000: n6605 = 1'b0;
      23'b00000100000000000000000: n6605 = n6193;
      23'b00000010000000000000000: n6605 = n6152;
      23'b00000001000000000000000: n6605 = n6108;
      23'b00000000100000000000000: n6605 = n6023;
      23'b00000000010000000000000: n6605 = 1'b0;
      23'b00000000001000000000000: n6605 = 1'b0;
      23'b00000000000100000000000: n6605 = 1'b0;
      23'b00000000000010000000000: n6605 = 1'b1;
      23'b00000000000001000000000: n6605 = n5888;
      23'b00000000000000100000000: n6605 = 1'b0;
      23'b00000000000000010000000: n6605 = 1'b0;
      23'b00000000000000001000000: n6605 = 1'b0;
      23'b00000000000000000100000: n6605 = 1'b0;
      23'b00000000000000000010000: n6605 = 1'b0;
      23'b00000000000000000001000: n6605 = 1'b0;
      23'b00000000000000000000100: n6605 = 1'b0;
      23'b00000000000000000000010: n6605 = 1'b0;
      23'b00000000000000000000001: n6605 = 1'b0;
      default: n6605 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6608 = 1'b0;
      23'b01000000000000000000000: n6608 = 1'b0;
      23'b00100000000000000000000: n6608 = 1'b0;
      23'b00010000000000000000000: n6608 = 1'b0;
      23'b00001000000000000000000: n6608 = 1'b0;
      23'b00000100000000000000000: n6608 = 1'b0;
      23'b00000010000000000000000: n6608 = 1'b0;
      23'b00000001000000000000000: n6608 = 1'b0;
      23'b00000000100000000000000: n6608 = 1'b0;
      23'b00000000010000000000000: n6608 = 1'b0;
      23'b00000000001000000000000: n6608 = 1'b0;
      23'b00000000000100000000000: n6608 = 1'b0;
      23'b00000000000010000000000: n6608 = 1'b0;
      23'b00000000000001000000000: n6608 = n5891;
      23'b00000000000000100000000: n6608 = 1'b0;
      23'b00000000000000010000000: n6608 = 1'b0;
      23'b00000000000000001000000: n6608 = 1'b0;
      23'b00000000000000000100000: n6608 = 1'b0;
      23'b00000000000000000010000: n6608 = 1'b0;
      23'b00000000000000000001000: n6608 = 1'b0;
      23'b00000000000000000000100: n6608 = 1'b0;
      23'b00000000000000000000010: n6608 = 1'b0;
      23'b00000000000000000000001: n6608 = 1'b0;
      default: n6608 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6611 = n6479;
      23'b01000000000000000000000: n6611 = n6409;
      23'b00100000000000000000000: n6611 = n6333;
      23'b00010000000000000000000: n6611 = n6281;
      23'b00001000000000000000000: n6611 = n6224;
      23'b00000100000000000000000: n6611 = n6197;
      23'b00000010000000000000000: n6611 = n6156;
      23'b00000001000000000000000: n6611 = 3'b111;
      23'b00000000100000000000000: n6611 = 3'b111;
      23'b00000000010000000000000: n6611 = 3'b111;
      23'b00000000001000000000000: n6611 = 3'b111;
      23'b00000000000100000000000: n6611 = 3'b111;
      23'b00000000000010000000000: n6611 = 3'b111;
      23'b00000000000001000000000: n6611 = n5894;
      23'b00000000000000100000000: n6611 = n5836;
      23'b00000000000000010000000: n6611 = n5777;
      23'b00000000000000001000000: n6611 = n5719;
      23'b00000000000000000100000: n6611 = 3'b111;
      23'b00000000000000000010000: n6611 = 3'b111;
      23'b00000000000000000001000: n6611 = 3'b111;
      23'b00000000000000000000100: n6611 = 3'b111;
      23'b00000000000000000000010: n6611 = 3'b111;
      23'b00000000000000000000001: n6611 = 3'b111;
      default: n6611 = 3'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6614 = n6482;
      23'b01000000000000000000000: n6614 = n6412;
      23'b00100000000000000000000: n6614 = n6336;
      23'b00010000000000000000000: n6614 = n6284;
      23'b00001000000000000000000: n6614 = 1'b0;
      23'b00000100000000000000000: n6614 = 1'b0;
      23'b00000010000000000000000: n6614 = 1'b0;
      23'b00000001000000000000000: n6614 = 1'b0;
      23'b00000000100000000000000: n6614 = 1'b0;
      23'b00000000010000000000000: n6614 = 1'b0;
      23'b00000000001000000000000: n6614 = 1'b0;
      23'b00000000000100000000000: n6614 = 1'b0;
      23'b00000000000010000000000: n6614 = 1'b0;
      23'b00000000000001000000000: n6614 = 1'b0;
      23'b00000000000000100000000: n6614 = 1'b0;
      23'b00000000000000010000000: n6614 = 1'b0;
      23'b00000000000000001000000: n6614 = 1'b0;
      23'b00000000000000000100000: n6614 = 1'b0;
      23'b00000000000000000010000: n6614 = 1'b0;
      23'b00000000000000000001000: n6614 = 1'b0;
      23'b00000000000000000000100: n6614 = 1'b0;
      23'b00000000000000000000010: n6614 = 1'b0;
      23'b00000000000000000000001: n6614 = 1'b0;
      default: n6614 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6617 = 1'b0;
      23'b01000000000000000000000: n6617 = 1'b0;
      23'b00100000000000000000000: n6617 = 1'b0;
      23'b00010000000000000000000: n6617 = 1'b0;
      23'b00001000000000000000000: n6617 = n6227;
      23'b00000100000000000000000: n6617 = 1'b0;
      23'b00000010000000000000000: n6617 = 1'b0;
      23'b00000001000000000000000: n6617 = 1'b0;
      23'b00000000100000000000000: n6617 = 1'b0;
      23'b00000000010000000000000: n6617 = 1'b0;
      23'b00000000001000000000000: n6617 = 1'b0;
      23'b00000000000100000000000: n6617 = 1'b0;
      23'b00000000000010000000000: n6617 = 1'b0;
      23'b00000000000001000000000: n6617 = 1'b0;
      23'b00000000000000100000000: n6617 = 1'b0;
      23'b00000000000000010000000: n6617 = 1'b0;
      23'b00000000000000001000000: n6617 = 1'b0;
      23'b00000000000000000100000: n6617 = 1'b0;
      23'b00000000000000000010000: n6617 = 1'b0;
      23'b00000000000000000001000: n6617 = 1'b0;
      23'b00000000000000000000100: n6617 = 1'b0;
      23'b00000000000000000000010: n6617 = 1'b0;
      23'b00000000000000000000001: n6617 = 1'b0;
      default: n6617 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6620 = 1'b0;
      23'b01000000000000000000000: n6620 = 1'b0;
      23'b00100000000000000000000: n6620 = 1'b0;
      23'b00010000000000000000000: n6620 = 1'b0;
      23'b00001000000000000000000: n6620 = n6230;
      23'b00000100000000000000000: n6620 = 1'b0;
      23'b00000010000000000000000: n6620 = 1'b0;
      23'b00000001000000000000000: n6620 = 1'b0;
      23'b00000000100000000000000: n6620 = 1'b0;
      23'b00000000010000000000000: n6620 = 1'b0;
      23'b00000000001000000000000: n6620 = 1'b0;
      23'b00000000000100000000000: n6620 = 1'b0;
      23'b00000000000010000000000: n6620 = 1'b0;
      23'b00000000000001000000000: n6620 = 1'b0;
      23'b00000000000000100000000: n6620 = 1'b0;
      23'b00000000000000010000000: n6620 = n5780;
      23'b00000000000000001000000: n6620 = n5722;
      23'b00000000000000000100000: n6620 = 1'b0;
      23'b00000000000000000010000: n6620 = 1'b0;
      23'b00000000000000000001000: n6620 = 1'b0;
      23'b00000000000000000000100: n6620 = 1'b0;
      23'b00000000000000000000010: n6620 = 1'b0;
      23'b00000000000000000000001: n6620 = 1'b0;
      default: n6620 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6623 = 1'b0;
      23'b01000000000000000000000: n6623 = 1'b0;
      23'b00100000000000000000000: n6623 = 1'b0;
      23'b00010000000000000000000: n6623 = 1'b0;
      23'b00001000000000000000000: n6623 = n6233;
      23'b00000100000000000000000: n6623 = 1'b0;
      23'b00000010000000000000000: n6623 = 1'b0;
      23'b00000001000000000000000: n6623 = 1'b0;
      23'b00000000100000000000000: n6623 = 1'b0;
      23'b00000000010000000000000: n6623 = 1'b0;
      23'b00000000001000000000000: n6623 = 1'b0;
      23'b00000000000100000000000: n6623 = 1'b0;
      23'b00000000000010000000000: n6623 = 1'b0;
      23'b00000000000001000000000: n6623 = 1'b0;
      23'b00000000000000100000000: n6623 = 1'b0;
      23'b00000000000000010000000: n6623 = n5783;
      23'b00000000000000001000000: n6623 = n5725;
      23'b00000000000000000100000: n6623 = 1'b0;
      23'b00000000000000000010000: n6623 = 1'b0;
      23'b00000000000000000001000: n6623 = 1'b0;
      23'b00000000000000000000100: n6623 = 1'b0;
      23'b00000000000000000000010: n6623 = 1'b0;
      23'b00000000000000000000001: n6623 = 1'b0;
      default: n6623 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6630 = 3'b000;
      23'b01000000000000000000000: n6630 = 3'b000;
      23'b00100000000000000000000: n6630 = 3'b000;
      23'b00010000000000000000000: n6630 = 3'b000;
      23'b00001000000000000000000: n6630 = 3'b000;
      23'b00000100000000000000000: n6630 = 3'b000;
      23'b00000010000000000000000: n6630 = 3'b000;
      23'b00000001000000000000000: n6630 = 3'b000;
      23'b00000000100000000000000: n6630 = 3'b000;
      23'b00000000010000000000000: n6630 = 3'b000;
      23'b00000000001000000000000: n6630 = 3'b000;
      23'b00000000000100000000000: n6630 = 3'b000;
      23'b00000000000010000000000: n6630 = 3'b000;
      23'b00000000000001000000000: n6630 = 3'b000;
      23'b00000000000000100000000: n6630 = 3'b000;
      23'b00000000000000010000000: n6630 = 3'b000;
      23'b00000000000000001000000: n6630 = 3'b000;
      23'b00000000000000000100000: n6630 = 3'b111;
      23'b00000000000000000010000: n6630 = 3'b110;
      23'b00000000000000000001000: n6630 = 3'b101;
      23'b00000000000000000000100: n6630 = 3'b100;
      23'b00000000000000000000010: n6630 = 3'b000;
      23'b00000000000000000000001: n6630 = 3'b000;
      default: n6630 = 3'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6633 = 1'b0;
      23'b01000000000000000000000: n6633 = 1'b0;
      23'b00100000000000000000000: n6633 = 1'b0;
      23'b00010000000000000000000: n6633 = 1'b0;
      23'b00001000000000000000000: n6633 = n6236;
      23'b00000100000000000000000: n6633 = 1'b0;
      23'b00000010000000000000000: n6633 = 1'b0;
      23'b00000001000000000000000: n6633 = 1'b0;
      23'b00000000100000000000000: n6633 = 1'b0;
      23'b00000000010000000000000: n6633 = 1'b0;
      23'b00000000001000000000000: n6633 = 1'b0;
      23'b00000000000100000000000: n6633 = 1'b0;
      23'b00000000000010000000000: n6633 = 1'b0;
      23'b00000000000001000000000: n6633 = 1'b0;
      23'b00000000000000100000000: n6633 = 1'b0;
      23'b00000000000000010000000: n6633 = 1'b0;
      23'b00000000000000001000000: n6633 = 1'b0;
      23'b00000000000000000100000: n6633 = 1'b0;
      23'b00000000000000000010000: n6633 = 1'b0;
      23'b00000000000000000001000: n6633 = 1'b0;
      23'b00000000000000000000100: n6633 = 1'b0;
      23'b00000000000000000000010: n6633 = 1'b0;
      23'b00000000000000000000001: n6633 = 1'b0;
      default: n6633 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6636 = 1'b0;
      23'b01000000000000000000000: n6636 = 1'b0;
      23'b00100000000000000000000: n6636 = 1'b0;
      23'b00010000000000000000000: n6636 = 1'b0;
      23'b00001000000000000000000: n6636 = 1'b0;
      23'b00000100000000000000000: n6636 = 1'b0;
      23'b00000010000000000000000: n6636 = 1'b0;
      23'b00000001000000000000000: n6636 = 1'b0;
      23'b00000000100000000000000: n6636 = 1'b0;
      23'b00000000010000000000000: n6636 = 1'b0;
      23'b00000000001000000000000: n6636 = 1'b0;
      23'b00000000000100000000000: n6636 = 1'b0;
      23'b00000000000010000000000: n6636 = 1'b0;
      23'b00000000000001000000000: n6636 = 1'b0;
      23'b00000000000000100000000: n6636 = n5839;
      23'b00000000000000010000000: n6636 = 1'b0;
      23'b00000000000000001000000: n6636 = 1'b0;
      23'b00000000000000000100000: n6636 = 1'b0;
      23'b00000000000000000010000: n6636 = 1'b0;
      23'b00000000000000000001000: n6636 = 1'b0;
      23'b00000000000000000000100: n6636 = 1'b0;
      23'b00000000000000000000010: n6636 = 1'b0;
      23'b00000000000000000000001: n6636 = 1'b0;
      default: n6636 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6639 = 1'b0;
      23'b01000000000000000000000: n6639 = 1'b0;
      23'b00100000000000000000000: n6639 = 1'b0;
      23'b00010000000000000000000: n6639 = 1'b0;
      23'b00001000000000000000000: n6639 = 1'b0;
      23'b00000100000000000000000: n6639 = 1'b0;
      23'b00000010000000000000000: n6639 = 1'b0;
      23'b00000001000000000000000: n6639 = 1'b0;
      23'b00000000100000000000000: n6639 = 1'b0;
      23'b00000000010000000000000: n6639 = 1'b0;
      23'b00000000001000000000000: n6639 = 1'b0;
      23'b00000000000100000000000: n6639 = 1'b0;
      23'b00000000000010000000000: n6639 = 1'b0;
      23'b00000000000001000000000: n6639 = n5897;
      23'b00000000000000100000000: n6639 = 1'b0;
      23'b00000000000000010000000: n6639 = 1'b0;
      23'b00000000000000001000000: n6639 = 1'b0;
      23'b00000000000000000100000: n6639 = 1'b0;
      23'b00000000000000000010000: n6639 = 1'b0;
      23'b00000000000000000001000: n6639 = 1'b0;
      23'b00000000000000000000100: n6639 = 1'b0;
      23'b00000000000000000000010: n6639 = 1'b0;
      23'b00000000000000000000001: n6639 = 1'b0;
      default: n6639 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6642 = n6485;
      23'b01000000000000000000000: n6642 = n6415;
      23'b00100000000000000000000: n6642 = 1'b0;
      23'b00010000000000000000000: n6642 = 1'b0;
      23'b00001000000000000000000: n6642 = 1'b0;
      23'b00000100000000000000000: n6642 = 1'b0;
      23'b00000010000000000000000: n6642 = 1'b0;
      23'b00000001000000000000000: n6642 = 1'b0;
      23'b00000000100000000000000: n6642 = 1'b0;
      23'b00000000010000000000000: n6642 = 1'b0;
      23'b00000000001000000000000: n6642 = 1'b0;
      23'b00000000000100000000000: n6642 = 1'b0;
      23'b00000000000010000000000: n6642 = 1'b0;
      23'b00000000000001000000000: n6642 = 1'b0;
      23'b00000000000000100000000: n6642 = 1'b0;
      23'b00000000000000010000000: n6642 = 1'b0;
      23'b00000000000000001000000: n6642 = 1'b0;
      23'b00000000000000000100000: n6642 = 1'b0;
      23'b00000000000000000010000: n6642 = 1'b0;
      23'b00000000000000000001000: n6642 = 1'b0;
      23'b00000000000000000000100: n6642 = 1'b0;
      23'b00000000000000000000010: n6642 = 1'b0;
      23'b00000000000000000000001: n6642 = 1'b0;
      default: n6642 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6645 = 1'b0;
      23'b01000000000000000000000: n6645 = 1'b0;
      23'b00100000000000000000000: n6645 = 1'b0;
      23'b00010000000000000000000: n6645 = 1'b0;
      23'b00001000000000000000000: n6645 = 1'b0;
      23'b00000100000000000000000: n6645 = 1'b0;
      23'b00000010000000000000000: n6645 = n6159;
      23'b00000001000000000000000: n6645 = 1'b0;
      23'b00000000100000000000000: n6645 = 1'b0;
      23'b00000000010000000000000: n6645 = 1'b0;
      23'b00000000001000000000000: n6645 = 1'b0;
      23'b00000000000100000000000: n6645 = 1'b0;
      23'b00000000000010000000000: n6645 = 1'b0;
      23'b00000000000001000000000: n6645 = 1'b0;
      23'b00000000000000100000000: n6645 = 1'b0;
      23'b00000000000000010000000: n6645 = 1'b0;
      23'b00000000000000001000000: n6645 = 1'b0;
      23'b00000000000000000100000: n6645 = 1'b0;
      23'b00000000000000000010000: n6645 = 1'b0;
      23'b00000000000000000001000: n6645 = 1'b0;
      23'b00000000000000000000100: n6645 = 1'b0;
      23'b00000000000000000000010: n6645 = 1'b0;
      23'b00000000000000000000001: n6645 = 1'b0;
      default: n6645 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6648 = 1'b0;
      23'b01000000000000000000000: n6648 = 1'b0;
      23'b00100000000000000000000: n6648 = 1'b0;
      23'b00010000000000000000000: n6648 = 1'b0;
      23'b00001000000000000000000: n6648 = 1'b0;
      23'b00000100000000000000000: n6648 = n6200;
      23'b00000010000000000000000: n6648 = 1'b0;
      23'b00000001000000000000000: n6648 = 1'b0;
      23'b00000000100000000000000: n6648 = 1'b0;
      23'b00000000010000000000000: n6648 = 1'b0;
      23'b00000000001000000000000: n6648 = 1'b0;
      23'b00000000000100000000000: n6648 = 1'b0;
      23'b00000000000010000000000: n6648 = 1'b0;
      23'b00000000000001000000000: n6648 = 1'b0;
      23'b00000000000000100000000: n6648 = 1'b0;
      23'b00000000000000010000000: n6648 = 1'b0;
      23'b00000000000000001000000: n6648 = 1'b0;
      23'b00000000000000000100000: n6648 = 1'b0;
      23'b00000000000000000010000: n6648 = 1'b0;
      23'b00000000000000000001000: n6648 = 1'b0;
      23'b00000000000000000000100: n6648 = 1'b0;
      23'b00000000000000000000010: n6648 = 1'b0;
      23'b00000000000000000000001: n6648 = 1'b0;
      default: n6648 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6651 = 1'b0;
      23'b01000000000000000000000: n6651 = 1'b0;
      23'b00100000000000000000000: n6651 = 1'b0;
      23'b00010000000000000000000: n6651 = n6287;
      23'b00001000000000000000000: n6651 = 1'b0;
      23'b00000100000000000000000: n6651 = 1'b0;
      23'b00000010000000000000000: n6651 = 1'b0;
      23'b00000001000000000000000: n6651 = 1'b0;
      23'b00000000100000000000000: n6651 = 1'b0;
      23'b00000000010000000000000: n6651 = 1'b0;
      23'b00000000001000000000000: n6651 = 1'b0;
      23'b00000000000100000000000: n6651 = 1'b0;
      23'b00000000000010000000000: n6651 = 1'b0;
      23'b00000000000001000000000: n6651 = 1'b0;
      23'b00000000000000100000000: n6651 = 1'b0;
      23'b00000000000000010000000: n6651 = 1'b0;
      23'b00000000000000001000000: n6651 = 1'b0;
      23'b00000000000000000100000: n6651 = 1'b0;
      23'b00000000000000000010000: n6651 = 1'b0;
      23'b00000000000000000001000: n6651 = 1'b0;
      23'b00000000000000000000100: n6651 = 1'b0;
      23'b00000000000000000000010: n6651 = 1'b0;
      23'b00000000000000000000001: n6651 = 1'b0;
      default: n6651 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6654 = n6488;
      23'b01000000000000000000000: n6654 = n6418;
      23'b00100000000000000000000: n6654 = n6339;
      23'b00010000000000000000000: n6654 = n6290;
      23'b00001000000000000000000: n6654 = 2'b00;
      23'b00000100000000000000000: n6654 = 2'b00;
      23'b00000010000000000000000: n6654 = 2'b00;
      23'b00000001000000000000000: n6654 = n6111;
      23'b00000000100000000000000: n6654 = n6026;
      23'b00000000010000000000000: n6654 = 2'b00;
      23'b00000000001000000000000: n6654 = 2'b00;
      23'b00000000000100000000000: n6654 = 2'b00;
      23'b00000000000010000000000: n6654 = 2'b00;
      23'b00000000000001000000000: n6654 = 2'b00;
      23'b00000000000000100000000: n6654 = 2'b00;
      23'b00000000000000010000000: n6654 = 2'b00;
      23'b00000000000000001000000: n6654 = 2'b00;
      23'b00000000000000000100000: n6654 = 2'b00;
      23'b00000000000000000010000: n6654 = 2'b00;
      23'b00000000000000000001000: n6654 = 2'b00;
      23'b00000000000000000000100: n6654 = 2'b00;
      23'b00000000000000000000010: n6654 = 2'b00;
      23'b00000000000000000000001: n6654 = 2'b00;
      default: n6654 = 2'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6660 = 2'b11;
      23'b01000000000000000000000: n6660 = 2'b11;
      23'b00100000000000000000000: n6660 = 2'b11;
      23'b00010000000000000000000: n6660 = 2'b11;
      23'b00001000000000000000000: n6660 = 2'b11;
      23'b00000100000000000000000: n6660 = 2'b11;
      23'b00000010000000000000000: n6660 = 2'b11;
      23'b00000001000000000000000: n6660 = 2'b11;
      23'b00000000100000000000000: n6660 = 2'b11;
      23'b00000000010000000000000: n6660 = 2'b10;
      23'b00000000001000000000000: n6660 = 2'b01;
      23'b00000000000100000000000: n6660 = 2'b00;
      23'b00000000000010000000000: n6660 = 2'b11;
      23'b00000000000001000000000: n6660 = 2'b11;
      23'b00000000000000100000000: n6660 = 2'b11;
      23'b00000000000000010000000: n6660 = 2'b11;
      23'b00000000000000001000000: n6660 = 2'b11;
      23'b00000000000000000100000: n6660 = 2'b11;
      23'b00000000000000000010000: n6660 = 2'b11;
      23'b00000000000000000001000: n6660 = 2'b11;
      23'b00000000000000000000100: n6660 = 2'b11;
      23'b00000000000000000000010: n6660 = 2'b11;
      23'b00000000000000000000001: n6660 = 2'b11;
      default: n6660 = 2'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6663 = n6491;
      23'b01000000000000000000000: n6663 = n6421;
      23'b00100000000000000000000: n6663 = 1'b0;
      23'b00010000000000000000000: n6663 = 1'b0;
      23'b00001000000000000000000: n6663 = 1'b0;
      23'b00000100000000000000000: n6663 = n6203;
      23'b00000010000000000000000: n6663 = n6162;
      23'b00000001000000000000000: n6663 = n6115;
      23'b00000000100000000000000: n6663 = n6030;
      23'b00000000010000000000000: n6663 = 1'b0;
      23'b00000000001000000000000: n6663 = 1'b0;
      23'b00000000000100000000000: n6663 = 1'b0;
      23'b00000000000010000000000: n6663 = 1'b0;
      23'b00000000000001000000000: n6663 = n5901;
      23'b00000000000000100000000: n6663 = n5842;
      23'b00000000000000010000000: n6663 = 1'b0;
      23'b00000000000000001000000: n6663 = 1'b0;
      23'b00000000000000000100000: n6663 = 1'b0;
      23'b00000000000000000010000: n6663 = 1'b0;
      23'b00000000000000000001000: n6663 = 1'b0;
      23'b00000000000000000000100: n6663 = 1'b0;
      23'b00000000000000000000010: n6663 = 1'b0;
      23'b00000000000000000000001: n6663 = 1'b0;
      default: n6663 = 1'bX;
    endcase
  /*# T80_MCode:1573:25 */
  always @*
    case (n6506)
      23'b10000000000000000000000: n6666 = n6494;
      23'b01000000000000000000000: n6666 = n6424;
      23'b00100000000000000000000: n6666 = n6342;
      23'b00010000000000000000000: n6666 = 1'b0;
      23'b00001000000000000000000: n6666 = 1'b0;
      23'b00000100000000000000000: n6666 = n6206;
      23'b00000010000000000000000: n6666 = n6165;
      23'b00000001000000000000000: n6666 = 1'b0;
      23'b00000000100000000000000: n6666 = 1'b0;
      23'b00000000010000000000000: n6666 = 1'b0;
      23'b00000000001000000000000: n6666 = 1'b0;
      23'b00000000000100000000000: n6666 = 1'b0;
      23'b00000000000010000000000: n6666 = 1'b0;
      23'b00000000000001000000000: n6666 = 1'b0;
      23'b00000000000000100000000: n6666 = n5845;
      23'b00000000000000010000000: n6666 = n5787;
      23'b00000000000000001000000: n6666 = 1'b0;
      23'b00000000000000000100000: n6666 = 1'b0;
      23'b00000000000000000010000: n6666 = 1'b0;
      23'b00000000000000000001000: n6666 = 1'b0;
      23'b00000000000000000000100: n6666 = 1'b0;
      23'b00000000000000000000010: n6666 = 1'b0;
      23'b00000000000000000000001: n6666 = 1'b0;
      default: n6666 = 1'bX;
    endcase
  /*# T80_MCode:256:17 */
  assign n6667 = {n5128, n4040};
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6668 = n5106;
      2'b01: n6668 = n3802;
      default: n6668 = n6522;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6670 = n5108;
      2'b01: n6670 = n3807;
      default: n6670 = n6528;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6672 = 2'b00;
      2'b01: n6672 = n3813;
      default: n6672 = 2'b00;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6675 = 1'b0;
      2'b01: n6675 = n3816;
      default: n6675 = n6531;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6678 = 1'b0;
      2'b01: n6678 = n3819;
      default: n6678 = n6534;
    endcase
  /*# T80_MCode:1573:25 */
  assign n6680 = n6540[1:0]; // extract
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6682 = 2'b00;
      2'b01: n6682 = n3831;
      default: n6682 = n6680;
    endcase
  /*# T80_MCode:265:17 */
  assign n6683 = n3843[0]; // extract
  /*# T80_MCode:1573:25 */
  assign n6684 = n6540[2]; // extract
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6686 = 1'b0;
      2'b01: n6686 = n6683;
      default: n6686 = n6684;
    endcase
  /*# T80_MCode:265:17 */
  assign n6687 = n3843[1]; // extract
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6689 = 1'b0;
      2'b01: n6689 = n6687;
      default: n6689 = n6546;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6693 = n5111;
      2'b01: n6693 = n3852;
      default: n6693 = n6549;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6696 = 1'b0;
      2'b01: n6696 = n3855;
      default: n6696 = n6553;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6698 = n4041;
      2'b01: n6698 = n3859;
      default: n6698 = n6559;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6700 = 1'b0;
      2'b01: n6700 = n3863;
      default: n6700 = n6565;
    endcase
  /*# T80_MCode:1359:25 */
  assign n6703 = n5113[0]; // extract
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6704 = n6703;
      2'b01: n6704 = n3888;
      default: n6704 = n6577;
    endcase
  /*# T80_MCode:1359:25 */
  assign n6705 = n5113[2:1]; // extract
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6706 = n6705;
      2'b01: n6706 = n3913;
      default: n6706 = n6589;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6708 = 1'b0;
      2'b01: n6708 = n3932;
      default: n6708 = n6598;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6712 = n5115;
      2'b01: n6712 = n3938;
      default: n6712 = n6601;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6713 = n5118;
      2'b01: n6713 = n3946;
      default: n6713 = n6605;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6716 = 1'b0;
      2'b01: n6716 = n3951;
      default: n6716 = n6608;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6719 = 1'b0;
      2'b01: n6719 = n3954;
      default: n6719 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6721 = n5120;
      2'b01: n6721 = n3957;
      default: n6721 = n6611;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6724 = 1'b0;
      2'b01: n6724 = n3960;
      default: n6724 = n6614;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6727 = 1'b0;
      2'b01: n6727 = n3963;
      default: n6727 = n6617;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6730 = 1'b0;
      2'b01: n6730 = n3966;
      default: n6730 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6733 = 1'b0;
      2'b01: n6733 = n3970;
      default: n6733 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6736 = 1'b0;
      2'b01: n6736 = n3973;
      default: n6736 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6739 = 1'b0;
      2'b01: n6739 = n3976;
      default: n6739 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6742 = 1'b0;
      2'b01: n6742 = n3979;
      default: n6742 = n6620;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6745 = 1'b0;
      2'b01: n6745 = n3982;
      default: n6745 = n6623;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6748 = 1'b0;
      2'b01: n6748 = n3986;
      default: n6748 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6751 = 3'b000;
      2'b01: n6751 = 3'b000;
      default: n6751 = n6630;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6754 = 1'b0;
      2'b01: n6754 = n3990;
      default: n6754 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6757 = 1'b0;
      2'b01: n6757 = n3994;
      default: n6757 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6760 = 1'b0;
      2'b01: n6760 = n3998;
      default: n6760 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6763 = 1'b0;
      2'b01: n6763 = n4002;
      default: n6763 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6766 = 1'b0;
      2'b01: n6766 = n4005;
      default: n6766 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6769 = 1'b0;
      2'b01: n6769 = n4009;
      default: n6769 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6772 = 1'b0;
      2'b01: n6772 = n4013;
      default: n6772 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6775 = 1'b0;
      2'b01: n6775 = n4017;
      default: n6775 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6778 = 1'b0;
      2'b01: n6778 = 1'b0;
      default: n6778 = n6633;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6781 = 1'b0;
      2'b01: n6781 = 1'b0;
      default: n6781 = n6636;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6784 = 1'b0;
      2'b01: n6784 = 1'b0;
      default: n6784 = n6639;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6787 = 1'b0;
      2'b01: n6787 = 1'b0;
      default: n6787 = n6642;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6790 = 1'b0;
      2'b01: n6790 = 1'b0;
      default: n6790 = n6645;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6793 = 1'b0;
      2'b01: n6793 = 1'b0;
      default: n6793 = n6648;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6796 = 1'b0;
      2'b01: n6796 = 1'b0;
      default: n6796 = n6651;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6799 = 2'b00;
      2'b01: n6799 = n4020;
      default: n6799 = n6654;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6802 = 1'b0;
      2'b01: n6802 = n4024;
      default: n6802 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6805 = 1'b0;
      2'b01: n6805 = n4028;
      default: n6805 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6808 = 2'b11;
      2'b01: n6808 = 2'b11;
      default: n6808 = n6660;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6811 = 1'b0;
      2'b01: n6811 = n4032;
      default: n6811 = 1'b0;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6814 = 1'b0;
      2'b01: n6814 = n4035;
      default: n6814 = n6663;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6816 = n5123;
      2'b01: n6816 = n4038;
      default: n6816 = n6666;
    endcase
  /*# T80_MCode:256:17 */
  always @*
    case (n6667)
      2'b10: n6819 = n5126;
      2'b01: n6819 = 1'b0;
      default: n6819 = 1'b0;
    endcase
  /*# T80_MCode:2003:35 */
  assign n6822 = mcycle == 3'b110;
  /*# T80_MCode:2011:40 */
  assign n6824 = ir == 8'b00110110;
  /*# T80_MCode:2011:60 */
  assign n6826 = ir == 8'b11001011;
  /*# T80_MCode:2011:53 */
  assign n6827 = n6824 | n6826;
  /*# T80_MCode:2003:25 */
  assign n6829 = n6832 ? 3'b111 : n6721;
  /*# T80_MCode:2003:25 */
  assign n6831 = n6822 ? 1'b1 : n6675;
  /*# T80_MCode:2003:25 */
  assign n6832 = n6827 & n6822;
  /*# T80_MCode:2015:35 */
  assign n6834 = mcycle == 3'b111;
  /*# T80_MCode:2019:41 */
  assign n6836 = iset != 2'b01;
  /*# T80_MCode:2015:25 */
  assign n6838 = n6855 ? 3'b010 : n6829;
  /*# T80_MCode:2024:40 */
  assign n6841 = ir == 8'b00110110;
  /*# T80_MCode:2024:61 */
  assign n6843 = iset == 2'b01;
  /*# T80_MCode:2024:53 */
  assign n6844 = n6841 | n6843;
  /*# T80_MCode:2015:25 */
  assign n6846 = n6851 ? 1'b1 : n6831;
  /*# T80_MCode:2024:33 */
  assign n6848 = n6844 ? n6814 : 1'b1;
  /*# T80_MCode:2015:25 */
  assign n6850 = n6834 ? 3'b101 : n6670;
  /*# T80_MCode:2015:25 */
  assign n6851 = n6844 & n6834;
  /*# T80_MCode:2015:25 */
  assign n6852 = {1'b0, n1840};
  /*# T80_MCode:107:7 */
  assign n6853 = {n6708, n6706, n6704};
  /*# T80_MCode:2015:25 */
  assign n6854 = n6834 ? n6852 : n6853;
  /*# T80_MCode:2015:25 */
  assign n6855 = n6836 & n6834;
  /*# T80_MCode:2015:25 */
  assign n6856 = n6834 ? n6848 : n6814;
  /*# T80_MCode:103:7 */
  assign n6858 = {n6689, n6686, n6682};
  /*# T80_MCode:106:7 */
  assign n6859 = {n6700, n6698};
endmodule

module md17_t80_Brtl_0_1_0_1_2_3_4_5_6_7
  (input  reset_n,
   input  clk_n,
   input  cen,
   input  wait_n,
   input  int_n,
   input  nmi_n,
   input  busrq_n,
   output m1_n,
   output iorq,
   output noread,
   output write,
   output rfsh_n,
   output halt_n,
   output busak_n,
   output [15:0] a,
   input  [7:0] dinst,
   input  [7:0] di,
   output [7:0] z80_data_out ,
   output [2:0] mc,
   output [2:0] ts,
   output intcycle_n,
   output inte,
   output stop,
   input  out0,
   output [211:0] \reg ,
   input  dirset,
   input  [211:0] dir);
  wire [7:0] acc;
  wire [7:0] f;
  wire [7:0] ap;
  wire [7:0] fp;
  wire [7:0] i;
  wire [7:0] r;
  wire [15:0] sp;
  wire [15:0] pc;
  wire [7:0] regdih;
  wire [7:0] regdil;
  wire [15:0] regbusa;
  wire [15:0] regbusb;
  wire [15:0] regbusc;
  wire [2:0] regaddra_r;
  wire [2:0] regaddra;
  wire [2:0] regaddrb_r;
  wire [2:0] regaddrb;
  wire [2:0] regaddrc;
  wire regweh;
  wire regwel;
  wire alternate;
  wire [15:0] wz;
  wire [7:0] ir;
  wire [1:0] iset;
  wire [15:0] regbusa_r;
  wire [15:0] id16;
  wire [7:0] save_mux;
  wire [2:0] tstate;
  wire [2:0] mcycle;
  wire inte_ff1;
  wire inte_ff2;
  wire halt_ff;
  reg busreq_s;
  reg busack;
  wire clken;
  wire nmi_s;
  wire [1:0] istatus;
  wire [7:0] di_reg;
  wire t_res;
  wire [1:0] xy_state;
  wire [2:0] pre_xy_f_m;
  wire nextis_xy_fetch;
  wire xy_ind;
  wire no_btr;
  wire btr_r;
  wire auto_wait;
  wire auto_wait_t1;
  wire auto_wait_t2;
  wire incdecz;
  wire [7:0] busb;
  wire [7:0] busa;
  wire [7:0] alu_q;
  wire [7:0] f_out;
  wire [4:0] read_to_reg_r;
  wire arith16_r;
  wire z16_r;
  wire [3:0] alu_op_r;
  wire save_alu_r;
  wire preservec_r;
  wire [2:0] mcycles;
  wire [2:0] mcycles_d;
  wire [2:0] tstates;
  wire intcycle;
  wire nmicycle;
  wire inc_pc;
  wire inc_wz;
  wire [3:0] incdec_16;
  wire [1:0] prefix;
  wire read_to_acc;
  wire read_to_reg;
  wire [3:0] set_busb_to;
  wire [3:0] set_busa_to;
  wire [3:0] alu_op;
  wire save_alu;
  wire preservec;
  wire arith16;
  wire [2:0] set_addr_to;
  wire jump;
  wire jumpe;
  wire jumpxy;
  wire call;
  wire rstp;
  wire ldz;
  wire ldw;
  wire ldsphl;
  wire iorq_i;
  wire [2:0] special_ld;
  wire exchangedh;
  wire exchangerp;
  wire exchangeaf;
  wire exchangers;
  wire i_djnz;
  wire i_cpl;
  wire i_ccf;
  wire i_scf;
  wire i_retn;
  wire i_bt;
  wire i_bc;
  wire i_btr;
  wire i_rld;
  wire i_rrd;
  wire i_rxdd;
  wire i_inrc;
  wire [1:0] setwz;
  wire setdi;
  wire setei;
  wire [1:0] imode;
  wire halt;
  wire xybit_undoc;
  wire [127:0] dor;
  wire [1:0] n143;
  wire [3:0] n144;
  wire [131:0] n145;
  wire [147:0] n146;
  wire [163:0] n147;
  wire [171:0] n148;
  wire [179:0] n149;
  wire [187:0] n150;
  wire [195:0] n151;
  wire [203:0] n152;
  wire [211:0] n153;
  wire n154;
  wire [211:0] n155;
  wire [1:0] n156;
  wire [3:0] n157;
  wire [15:0] n158;
  wire [19:0] n159;
  wire [47:0] n160;
  wire [67:0] n161;
  wire [15:0] n162;
  wire [83:0] n163;
  wire [47:0] n164;
  wire [131:0] n165;
  wire [147:0] n166;
  wire [163:0] n167;
  wire [171:0] n168;
  wire [179:0] n169;
  wire [187:0] n170;
  wire [195:0] n171;
  wire [203:0] n172;
  wire [211:0] n173;
  wire \mcode.noread ;
  wire \mcode.write ;
  wire [5:0] n222;
  wire n225;
  wire n226;
  wire n228;
  wire n229;
  wire n233;
  wire n234;
  wire n235;
  wire n237;
  wire n239;
  wire n241;
  wire n242;
  wire n243;
  wire n245;
  wire n247;
  wire n248;
  wire n249;
  wire n250;
  wire n251;
  wire [7:0] n253;
  wire n254;
  wire [7:0] n255;
  wire n260;
  wire [7:0] n262;
  wire [7:0] n263;
  wire [7:0] n264;
  wire [7:0] n265;
  wire [7:0] n266;
  wire [7:0] n267;
  wire [15:0] n268;
  wire [15:0] n269;
  wire [15:0] n270;
  wire [1:0] n271;
  wire n273;
  wire [1:0] n274;
  wire n276;
  wire n277;
  wire n278;
  wire n279;
  wire n280;
  wire n281;
  wire n283;
  wire n284;
  wire n287;
  wire n289;
  wire n290;
  wire n291;
  wire n292;
  wire n294;
  wire n295;
  wire [6:0] n296;
  wire [6:0] n298;
  wire n299;
  wire n300;
  wire n301;
  wire n302;
  wire n303;
  wire n304;
  wire n305;
  wire n306;
  wire n307;
  wire n308;
  wire [15:0] n310;
  wire [15:0] n311;
  wire n313;
  wire n314;
  wire n316;
  wire n317;
  wire n318;
  wire n319;
  wire [7:0] n321;
  wire [7:0] n323;
  wire n325;
  wire n327;
  wire n328;
  wire [1:0] n331;
  wire n333;
  wire [1:0] n335;
  wire n337;
  wire [1:0] n339;
  wire [1:0] n340;
  wire n341;
  wire [1:0] n343;
  wire [1:0] n346;
  wire n348;
  wire [15:0] n349;
  wire [15:0] n350;
  wire [6:0] n351;
  wire [6:0] n352;
  wire n353;
  wire [7:0] n354;
  wire [1:0] n355;
  wire [1:0] n356;
  wire n357;
  wire n359;
  wire n361;
  wire [1:0] n363;
  wire n364;
  wire n366;
  wire n367;
  wire n368;
  wire n369;
  wire n370;
  wire [7:0] n371;
  wire [7:0] n372;
  wire n373;
  wire n374;
  wire n375;
  wire n377;
  wire n378;
  wire n380;
  wire n381;
  wire [7:0] n382;
  wire [7:0] n383;
  wire n385;
  wire [15:0] n386;
  wire [15:0] n387;
  wire n389;
  wire [15:0] n390;
  wire [15:0] n393;
  wire n395;
  wire n397;
  wire n399;
  wire [15:0] n402;
  wire [15:0] n403;
  wire n405;
  wire [7:0] n406;
  wire [7:0] n409;
  wire [15:0] n410;
  wire [15:0] n411;
  wire n413;
  wire n415;
  wire [7:0] n416;
  wire [7:0] n419;
  wire [15:0] n420;
  wire [15:0] n421;
  wire n423;
  wire [15:0] n425;
  wire [7:0] n426;
  wire n428;
  wire [7:0] n429;
  wire [7:0] n432;
  wire [15:0] n433;
  wire [15:0] n434;
  wire [15:0] n435;
  wire [15:0] n436;
  wire [15:0] n437;
  wire n439;
  wire [5:0] n440;
  wire [7:0] n441;
  wire [7:0] n442;
  wire [7:0] n443;
  wire [7:0] n444;
  wire [7:0] n445;
  wire [7:0] n446;
  reg [7:0] n447;
  wire [7:0] n448;
  wire [7:0] n449;
  wire [7:0] n450;
  wire [7:0] n451;
  wire [7:0] n452;
  wire [7:0] n453;
  reg [7:0] n454;
  reg [15:0] n455;
  wire [15:0] n456;
  wire [15:0] n457;
  wire [15:0] n458;
  wire [15:0] n459;
  wire [15:0] n460;
  wire [15:0] n461;
  wire [15:0] n463;
  wire [15:0] n465;
  wire [15:0] n466;
  wire [15:0] n467;
  wire [15:0] n468;
  wire [15:0] n469;
  wire [15:0] n470;
  wire [15:0] n471;
  wire [15:0] n472;
  wire [15:0] n473;
  wire [15:0] n474;
  wire [15:0] n475;
  wire [15:0] n476;
  wire [15:0] n477;
  wire n479;
  wire [15:0] n480;
  wire [7:0] n481;
  wire n482;
  wire n483;
  wire n485;
  wire n486;
  wire [7:0] n488;
  wire [2:0] n489;
  wire n490;
  wire n491;
  wire [2:0] n492;
  wire [2:0] n493;
  wire n494;
  wire n495;
  wire n496;
  wire n497;
  wire n498;
  wire [1:0] n500;
  wire [2:0] n501;
  wire n502;
  wire [1:0] n503;
  wire [1:0] n504;
  wire [2:0] n505;
  wire n507;
  wire n509;
  wire [1:0] n511;
  wire [2:0] n512;
  wire [1:0] n513;
  wire [2:0] n514;
  wire [15:0] n515;
  wire n516;
  wire [1:0] n517;
  wire [1:0] n518;
  wire [2:0] n519;
  wire [2:0] n520;
  wire [15:0] n521;
  wire [15:0] n522;
  wire n523;
  wire [3:0] n525;
  wire n527;
  wire n529;
  wire n530;
  wire n531;
  wire n532;
  wire n534;
  wire n535;
  wire n536;
  wire n537;
  wire n538;
  wire n539;
  wire [8:0] n541;
  wire [7:0] n542;
  wire [8:0] n544;
  wire [8:0] n545;
  wire n546;
  wire n547;
  wire n548;
  wire [8:0] n550;
  wire [8:0] n552;
  wire [8:0] n553;
  wire n554;
  wire n555;
  wire n556;
  wire n557;
  wire n558;
  wire n559;
  wire n560;
  wire n561;
  wire n562;
  wire n563;
  wire n564;
  wire n565;
  wire n566;
  wire n567;
  wire n568;
  wire n569;
  wire [2:0] n570;
  wire n571;
  wire [2:0] n572;
  wire [2:0] n573;
  wire n574;
  wire n575;
  wire n576;
  wire n577;
  wire n580;
  wire n581;
  wire n583;
  wire n585;
  wire n586;
  wire [7:0] n587;
  wire [15:0] n588;
  wire [15:0] n589;
  wire [15:0] n590;
  wire [15:0] n591;
  wire [15:0] n593;
  wire [15:0] n594;
  wire [15:0] n595;
  wire [15:0] n596;
  wire [15:0] n598;
  wire [15:0] n599;
  wire [2:0] n600;
  localparam [15:0] n601 = 16'b0000000000000000;
  wire [9:0] n602;
  wire [2:0] n603;
  wire [15:0] n604;
  wire [15:0] n605;
  wire [15:0] n606;
  wire [15:0] n607;
  wire n608;
  wire n610;
  wire n612;
  wire n613;
  wire [15:0] n614;
  wire [15:0] n615;
  wire [15:0] n616;
  wire n618;
  wire n620;
  wire n621;
  wire n622;
  wire n623;
  wire n624;
  wire [15:0] n627;
  wire [15:0] n628;
  wire n629;
  wire n631;
  wire n632;
  wire n634;
  wire n636;
  wire n637;
  wire n638;
  wire [2:0] n639;
  wire n641;
  wire n642;
  wire [15:0] n644;
  wire [15:0] n646;
  wire [15:0] n647;
  wire [15:0] n648;
  wire n649;
  wire [15:0] n650;
  wire [7:0] n651;
  wire [1:0] n652;
  wire [7:0] n653;
  wire [7:0] n654;
  wire [7:0] n655;
  wire [7:0] n656;
  wire n657;
  wire n658;
  wire [15:0] n659;
  wire [7:0] n660;
  wire [7:0] n661;
  wire [7:0] n662;
  wire [7:0] n663;
  wire n665;
  wire [15:0] n666;
  wire [15:0] n667;
  wire n668;
  wire [15:0] n669;
  wire [7:0] n670;
  wire [1:0] n671;
  wire n672;
  wire n673;
  wire n674;
  wire [3:0] n676;
  wire n679;
  wire n683;
  wire [7:0] n684;
  wire [7:0] n685;
  wire [7:0] n686;
  wire [7:0] n687;
  wire n688;
  wire [1:0] n689;
  wire n690;
  wire n692;
  wire n695;
  wire n696;
  wire n698;
  wire n701;
  wire n702;
  wire n704;
  wire n707;
  wire n708;
  wire n710;
  wire n713;
  wire n715;
  wire [2:0] n716;
  reg [7:0] n717;
  wire n718;
  reg n719;
  wire n720;
  reg n721;
  wire n722;
  reg n723;
  wire n724;
  reg n725;
  wire n726;
  reg n727;
  wire n728;
  reg n729;
  wire n730;
  reg n731;
  reg [7:0] n732;
  wire n733;
  wire [7:0] n734;
  reg [7:0] n735;
  wire [7:0] n736;
  wire [6:0] n737;
  wire [6:0] n738;
  wire [6:0] n739;
  wire [7:0] n740;
  wire n741;
  wire [7:0] n742;
  wire [7:0] n743;
  wire n744;
  wire n746;
  wire n747;
  wire n748;
  wire n749;
  wire [7:0] n750;
  wire [7:0] n751;
  wire [15:0] n752;
  wire [15:0] n753;
  wire n754;
  wire n755;
  wire n757;
  wire n758;
  wire [6:0] n759;
  wire n760;
  wire n761;
  wire n762;
  wire [7:0] n763;
  wire [7:0] n764;
  wire [7:0] n765;
  wire n766;
  wire n769;
  wire n770;
  wire n772;
  wire n775;
  wire n776;
  wire n777;
  wire n778;
  wire n779;
  wire n780;
  wire n781;
  wire n782;
  wire n783;
  wire n784;
  wire n785;
  wire n786;
  wire n787;
  wire n788;
  wire n789;
  wire n790;
  wire n791;
  wire n792;
  wire [6:0] n793;
  wire [6:0] n794;
  wire [6:0] n795;
  wire n796;
  wire n798;
  wire n799;
  wire n800;
  wire n801;
  wire n802;
  wire [7:0] n803;
  wire [3:0] n804;
  wire [3:0] n805;
  wire [7:0] n806;
  wire [7:0] n807;
  wire [3:0] n808;
  wire [3:0] n809;
  wire [7:0] n810;
  wire [7:0] n811;
  wire [7:0] n812;
  wire n813;
  wire [4:0] n816;
  wire [4:0] n817;
  wire [4:0] n818;
  wire [4:0] n820;
  wire n823;
  wire n824;
  wire n825;
  wire n826;
  wire [2:0] n829;
  wire n830;
  wire n831;
  wire [2:0] n832;
  wire [2:0] n833;
  wire [1:0] n835;
  wire n836;
  wire n838;
  wire n839;
  wire n840;
  wire [7:0] n842;
  wire [7:0] n843;
  wire n844;
  wire n845;
  wire n846;
  wire n847;
  wire n848;
  wire n849;
  wire n851;
  wire n853;
  wire n854;
  wire n856;
  wire n857;
  wire n858;
  wire n859;
  wire n860;
  wire n862;
  wire n863;
  wire n864;
  wire n866;
  wire n868;
  wire n870;
  wire n872;
  wire n874;
  wire [4:0] n875;
  reg [7:0] n876;
  reg [7:0] n877;
  wire [7:0] n878;
  reg [7:0] n879;
  wire [7:0] n880;
  reg [7:0] n881;
  wire [7:0] n882;
  reg [7:0] n883;
  wire [7:0] n884;
  wire [7:0] n885;
  wire [7:0] n886;
  wire [7:0] n887;
  wire [7:0] n888;
  wire [15:0] n889;
  wire [15:0] n890;
  wire [15:0] n891;
  wire [7:0] n892;
  wire [7:0] n893;
  wire [7:0] n894;
  wire [7:0] n895;
  wire [7:0] n896;
  wire n897;
  wire [7:0] n898;
  wire [15:0] n899;
  wire [15:0] n900;
  wire n901;
  wire [15:0] n902;
  wire [7:0] n903;
  wire [1:0] n904;
  wire n905;
  wire n906;
  wire n907;
  wire n908;
  wire [4:0] n909;
  wire n910;
  wire n911;
  wire [3:0] n912;
  wire n913;
  wire n914;
  wire [2:0] n915;
  wire n916;
  wire [15:0] n919;
  wire [7:0] n920;
  wire [7:0] n921;
  wire [7:0] n922;
  wire [7:0] n923;
  wire [7:0] n924;
  wire [7:0] n925;
  wire [7:0] n926;
  wire [15:0] n927;
  wire [15:0] n928;
  wire n929;
  wire [15:0] n930;
  wire [7:0] n931;
  wire [1:0] n932;
  wire [1:0] n933;
  wire [1:0] n934;
  wire n935;
  wire n936;
  wire [4:0] n937;
  wire n938;
  wire n939;
  wire [3:0] n940;
  wire n941;
  wire n942;
  wire [2:0] n943;
  wire n944;
  wire [1:0] n1033;
  wire [2:0] n1034;
  wire n1035;
  wire n1037;
  wire n1038;
  wire [1:0] n1039;
  wire n1041;
  wire n1042;
  wire n1043;
  wire [2:0] n1045;
  wire [2:0] n1046;
  wire [1:0] n1047;
  wire [2:0] n1048;
  wire n1049;
  wire n1051;
  wire n1052;
  wire [1:0] n1053;
  wire n1055;
  wire n1056;
  wire n1057;
  wire [2:0] n1059;
  wire [2:0] n1060;
  wire [1:0] n1061;
  wire [2:0] n1062;
  wire n1063;
  wire [2:0] n1065;
  wire [2:0] n1066;
  wire n1067;
  wire n1069;
  wire n1070;
  wire n1072;
  wire n1073;
  wire n1074;
  wire [2:0] n1076;
  wire [2:0] n1077;
  wire n1078;
  wire n1080;
  wire n1081;
  wire n1082;
  wire n1084;
  wire n1086;
  wire n1088;
  wire n1089;
  wire n1090;
  wire [2:0] n1091;
  wire n1093;
  wire n1094;
  wire n1096;
  wire n1099;
  wire n1100;
  wire [1:0] n1112;
  wire [2:0] n1113;
  wire n1115;
  wire n1117;
  wire n1119;
  wire n1120;
  wire n1121;
  wire n1122;
  wire n1123;
  wire n1125;
  wire n1126;
  wire [2:0] n1127;
  wire n1128;
  wire [2:0] n1130;
  wire n1132;
  wire n1134;
  wire n1136;
  wire n1137;
  wire n1138;
  wire n1139;
  wire n1140;
  wire [1:0] n1141;
  wire n1143;
  wire n1144;
  wire [2:0] n1145;
  wire [2:0] n1147;
  wire n1149;
  wire n1150;
  wire [2:0] n1151;
  wire [2:0] n1153;
  wire n1155;
  wire n1156;
  wire [2:0] n1157;
  wire [2:0] n1159;
  wire n1161;
  wire n1162;
  wire [2:0] n1163;
  wire [15:0] n1165;
  wire n1166;
  wire [15:0] n1167;
  wire [15:0] n1169;
  wire n1173;
  wire n1174;
  wire n1175;
  wire n1176;
  wire n1177;
  wire n1179;
  wire n1180;
  wire n1181;
  wire n1182;
  wire n1183;
  wire n1184;
  wire n1186;
  wire n1188;
  wire n1189;
  wire n1191;
  wire n1192;
  wire n1194;
  wire n1195;
  wire n1197;
  wire n1198;
  wire n1200;
  wire n1201;
  reg n1203;
  reg n1205;
  wire n1207;
  wire n1210;
  wire n1213;
  wire n1215;
  wire n1216;
  wire n1217;
  wire n1219;
  wire n1221;
  wire n1222;
  wire n1224;
  wire n1225;
  wire n1227;
  wire n1228;
  wire n1230;
  wire n1232;
  wire n1233;
  wire n1234;
  wire n1235;
  wire [1:0] n1236;
  wire n1238;
  wire n1240;
  wire n1241;
  wire n1243;
  wire n1244;
  reg n1246;
  reg n1248;
  wire n1249;
  wire n1250;
  wire n1255;
  wire n1256;
  wire [7:0] n1257;
  wire [7:0] n1258;
  wire [7:0] n1259;
  wire [7:0] n1260;
  wire n1262;
  wire n1263;
  wire [7:0] n1264;
  wire [7:0] n1265;
  wire [7:0] n1266;
  wire [7:0] n1267;
  wire n1268;
  wire n1270;
  wire n1272;
  wire n1273;
  wire n1275;
  wire n1277;
  wire n1278;
  wire n1279;
  wire n1280;
  wire [7:0] n1281;
  wire [7:0] n1282;
  wire [7:0] n1283;
  wire [7:0] n1284;
  wire [7:0] \regs.doah ;
  wire [7:0] \regs.doal ;
  wire [7:0] \regs.dobh ;
  wire [7:0] \regs.dobl ;
  wire [7:0] \regs.doch ;
  wire [7:0] \regs.docl ;
  wire [127:0] n1293;
  wire n1298;
  wire n1299;
  wire [7:0] n1300;
  wire [7:0] n1301;
  wire [7:0] n1302;
  wire n1304;
  wire n1306;
  wire n1307;
  wire n1309;
  wire n1310;
  wire n1312;
  wire n1313;
  wire n1315;
  wire n1316;
  wire n1318;
  wire n1319;
  wire n1321;
  wire [7:0] n1322;
  wire n1324;
  wire [7:0] n1325;
  wire n1327;
  wire n1329;
  wire n1331;
  wire [7:0] n1332;
  wire n1334;
  wire [7:0] n1335;
  wire n1337;
  wire n1339;
  wire n1340;
  wire [7:0] n1343;
  wire n1345;
  wire [9:0] n1346;
  reg [7:0] n1349;
  wire n1351;
  wire n1352;
  wire [7:0] n1353;
  wire [7:0] n1354;
  wire [7:0] n1355;
  wire n1357;
  wire n1359;
  wire n1360;
  wire n1362;
  wire n1363;
  wire n1365;
  wire n1366;
  wire n1368;
  wire n1369;
  wire n1371;
  wire n1372;
  wire n1374;
  wire [7:0] n1375;
  wire n1377;
  wire [7:0] n1378;
  wire n1380;
  wire n1382;
  wire [5:0] n1383;
  reg [7:0] n1386;
  wire [7:0] n1387;
  wire [7:0] n1388;
  wire n1396;
  wire n1398;
  wire n1399;
  wire n1401;
  wire n1403;
  wire n1404;
  wire n1406;
  wire n1407;
  wire n1408;
  wire n1411;
  wire n1417;
  wire n1418;
  wire n1419;
  wire n1420;
  reg n1421_oldnmi_n;
  wire n1424;
  wire n1426;
  wire n1427;
  wire n1428;
  wire n1429;
  wire n1431;
  wire n1432;
  wire n1433;
  wire n1435;
  wire n1437;
  wire n1438;
  wire n1439;
  wire n1440;
  wire n1441;
  wire n1442;
  wire n1443;
  wire n1444;
  wire n1445;
  wire n1446;
  wire n1447;
  wire n1448;
  wire n1449;
  wire n1450;
  wire n1451;
  wire n1452;
  wire n1453;
  wire n1454;
  wire n1455;
  wire n1456;
  wire n1457;
  wire n1458;
  wire n1460;
  wire n1462;
  wire n1464;
  wire n1465;
  wire n1466;
  wire n1467;
  wire n1469;
  wire n1471;
  wire n1473;
  wire n1474;
  wire n1475;
  wire n1476;
  wire n1478;
  wire n1480;
  wire n1482;
  wire n1483;
  wire n1484;
  wire n1486;
  wire n1487;
  wire n1489;
  wire n1490;
  wire n1491;
  wire n1493;
  wire n1495;
  wire n1497;
  wire [2:0] n1499;
  wire n1501;
  wire n1505;
  wire [2:0] n1507;
  wire n1508;
  wire n1509;
  wire n1511;
  wire n1512;
  wire n1513;
  wire n1514;
  wire n1516;
  wire n1517;
  wire n1518;
  wire n1519;
  wire n1521;
  wire n1522;
  wire n1523;
  wire n1524;
  wire n1526;
  wire n1528;
  wire n1531;
  wire n1533;
  wire n1534;
  wire n1536;
  wire n1538;
  wire n1542;
  wire [2:0] n1545;
  wire n1547;
  wire [2:0] n1549;
  wire n1550;
  wire n1551;
  wire n1552;
  wire n1553;
  wire n1554;
  wire n1555;
  wire [2:0] n1556;
  wire n1557;
  wire n1558;
  wire n1559;
  wire n1560;
  wire n1561;
  wire n1562;
  wire [2:0] n1564;
  wire n1565;
  wire n1566;
  wire n1567;
  wire [2:0] n1568;
  wire n1569;
  wire n1570;
  wire n1571;
  wire [2:0] n1573;
  wire [2:0] n1574;
  wire n1575;
  wire n1576;
  wire n1579;
  wire n1580;
  wire [2:0] n1581;
  wire n1582;
  wire n1583;
  wire n1584;
  wire n1585;
  wire n1587;
  wire n1588;
  wire n1589;
  wire n1590;
  wire n1591;
  wire [2:0] n1593;
  wire [2:0] n1594;
  wire n1595;
  wire [2:0] n1596;
  wire [2:0] n1597;
  wire n1598;
  wire n1599;
  wire n1600;
  wire n1602;
  wire n1603;
  wire [2:0] n1604;
  wire n1605;
  wire n1606;
  wire n1607;
  wire [2:0] n1608;
  wire [2:0] n1609;
  wire n1610;
  wire n1611;
  wire n1612;
  wire n1614;
  wire n1616;
  wire [2:0] n1617;
  wire n1618;
  wire n1619;
  wire n1620;
  wire [2:0] n1621;
  wire [2:0] n1622;
  wire n1623;
  wire n1624;
  wire n1625;
  wire n1626;
  wire n1627;
  wire [2:0] n1628;
  wire n1629;
  wire n1630;
  wire n1632;
  wire n1634;
  wire n1635;
  wire [2:0] n1636;
  wire [2:0] n1637;
  wire n1638;
  wire n1639;
  wire n1640;
  wire n1641;
  wire n1642;
  wire n1643;
  wire [2:0] n1644;
  wire n1645;
  wire n1646;
  wire n1647;
  wire n1648;
  wire n1649;
  wire n1650;
  wire [2:0] n1651;
  wire [2:0] n1652;
  wire n1653;
  wire n1654;
  wire n1655;
  wire n1656;
  wire n1657;
  wire n1658;
  wire [2:0] n1659;
  wire n1660;
  wire n1661;
  wire n1662;
  wire n1663;
  wire n1664;
  wire n1665;
  wire n1714;
  wire n1715;
  wire n1716;
  wire [15:0] n1718;
  wire [15:0] n1719;
  wire [15:0] n1720;
  reg n1721;
  wire n1722;
  reg n1723;
  reg [15:0] n1724;
  reg [7:0] n1725;
  reg [7:0] n1726;
  reg [7:0] n1727;
  reg [7:0] n1728;
  reg [7:0] n1729;
  reg [7:0] n1730;
  reg [7:0] n1731;
  reg [15:0] n1732;
  reg [15:0] n1733;
  wire [2:0] n1734;
  reg [2:0] n1735;
  wire [2:0] n1736;
  reg [2:0] n1737;
  wire [2:0] n1738;
  reg [2:0] n1739;
  reg n1740;
  reg [15:0] n1741;
  reg [7:0] n1742;
  reg [1:0] n1743;
  wire [15:0] n1744;
  reg [15:0] n1745;
  reg [2:0] n1746;
  reg [2:0] n1747;
  reg n1748;
  reg n1749;
  reg n1750;
  wire n1751;
  wire n1752;
  reg n1753;
  wire n1754;
  wire n1755;
  reg n1756;
  reg n1757;
  reg [1:0] n1758;
  reg [1:0] n1759;
  reg [2:0] n1760;
  reg n1761;
  reg n1762;
  reg n1763;
  reg n1764;
  reg n1765;
  wire n1766;
  reg n1767;
  wire [7:0] n1768;
  reg [7:0] n1769;
  wire [7:0] n1770;
  reg [7:0] n1771;
  reg [4:0] n1772;
  reg n1773;
  reg n1774;
  reg [3:0] n1775;
  reg n1776;
  reg n1777;
  reg [2:0] n1778;
  reg n1779;
  reg n1780;
  reg n1781;
  wire n1782;
  wire n1783;
  reg n1784;
  assign m1_n = n1721; //(module output)
  assign iorq = iorq_i; //(module output)
  assign noread = \mcode.noread ; //(module output)
  assign write = \mcode.write ; //(module output)
  assign rfsh_n = n1723; //(module output)
  assign halt_n = n1417; //(module output)
  assign busak_n = n1419; //(module output)
  assign a = n1724; //(module output)
  assign z80_data_out  = n1725; //(module output)
  assign mc = mcycle; //(module output)
  assign ts = tstate; //(module output)
  assign intcycle_n = n1420; //(module output)
  assign inte = inte_ff1; //(module output)
  assign stop = i_djnz; //(module output)
  assign \reg  = n155; //(module output)
  /*# T80:139:16 */
  assign acc = n1726; // (signal)
  /*# T80:139:21 */
  assign f = n1727; // (signal)
  /*# T80:140:16 */
  assign ap = n1728; // (signal)
  /*# T80:140:20 */
  assign fp = n1729; // (signal)
  /*# T80:141:16 */
  assign i = n1730; // (signal)
  /*# T80:142:16 */
  assign r = n1731; // (signal)
  /*# T80:143:16 */
  assign sp = n1732; // (signal)
  /*# T80:143:20 */
  assign pc = n1733; // (signal)
  /*# T80:145:16 */
  assign regdih = n1283; // (signal)
  /*# T80:146:16 */
  assign regdil = n1284; // (signal)
  /*# T80:147:16 */
  assign regbusa = n1718; // (signal)
  /*# T80:148:16 */
  assign regbusb = n1719; // (signal)
  /*# T80:149:16 */
  assign regbusc = n1720; // (signal)
  /*# T80:150:16 */
  assign regaddra_r = n1735; // (signal)
  /*# T80:151:16 */
  assign regaddra = n1127; // (signal)
  /*# T80:152:16 */
  assign regaddrb_r = n1737; // (signal)
  /*# T80:153:16 */
  assign regaddrb = n1163; // (signal)
  /*# T80:154:16 */
  assign regaddrc = n1739; // (signal)
  /*# T80:155:16 */
  assign regweh = n1249; // (signal)
  /*# T80:156:16 */
  assign regwel = n1250; // (signal)
  /*# T80:157:16 */
  assign alternate = n1740; // (signal)
  /*# T80:160:16 */
  assign wz = n1741; // (signal)
  /*# T80:161:16 */
  assign ir = n1742; // (signal)
  /*# T80:162:16 */
  assign iset = n1743; // (signal)
  /*# T80:163:16 */
  assign regbusa_r = n1745; // (signal)
  /*# T80:165:16 */
  assign id16 = n1167; // (signal)
  /*# T80:166:16 */
  assign save_mux = n253; // (signal)
  /*# T80:168:16 */
  assign tstate = n1746; // (signal)
  /*# T80:169:16 */
  assign mcycle = n1747; // (signal)
  /*# T80:170:16 */
  assign inte_ff1 = n1748; // (signal)
  /*# T80:171:16 */
  assign inte_ff2 = n1749; // (signal)
  /*# T80:172:16 */
  assign halt_ff = n1750; // (signal)
  /*# T80:173:16 */
  always @*
    busreq_s = n1753; // (isignal)
  initial
    busreq_s = 1'b0;
  /*# T80:174:16 */
  always @*
    busack = n1756; // (isignal)
  initial
    busack = 1'b0;
  /*# T80:175:16 */
  assign clken = n226; // (signal)
  /*# T80:176:16 */
  assign nmi_s = n1757; // (signal)
  /*# T80:177:16 */
  assign istatus = n1758; // (signal)
  /*# T80:179:16 */
  assign di_reg = di; // (signal)
  /*# T80:180:16 */
  assign t_res = n229; // (signal)
  /*# T80:181:16 */
  assign xy_state = n1759; // (signal)
  /*# T80:182:16 */
  assign pre_xy_f_m = n1760; // (signal)
  /*# T80:183:16 */
  assign nextis_xy_fetch = n251; // (signal)
  /*# T80:184:16 */
  assign xy_ind = n1761; // (signal)
  /*# T80:185:16 */
  assign no_btr = n1762; // (signal)
  /*# T80:186:16 */
  assign btr_r = n1763; // (signal)
  /*# T80:187:16 */
  assign auto_wait = n1716; // (signal)
  /*# T80:188:16 */
  assign auto_wait_t1 = n1764; // (signal)
  /*# T80:189:16 */
  assign auto_wait_t2 = n1765; // (signal)
  /*# T80:190:16 */
  assign incdecz = n1767; // (signal)
  /*# T80:193:16 */
  assign busb = n1769; // (signal)
  /*# T80:194:16 */
  assign busa = n1771; // (signal)
  /*# T80:199:16 */
  assign read_to_reg_r = n1772; // (signal)
  /*# T80:200:16 */
  assign arith16_r = n1773; // (signal)
  /*# T80:201:16 */
  assign z16_r = n1774; // (signal)
  /*# T80:202:16 */
  assign alu_op_r = n1775; // (signal)
  /*# T80:203:16 */
  assign save_alu_r = n1776; // (signal)
  /*# T80:204:16 */
  assign preservec_r = n1777; // (signal)
  /*# T80:205:16 */
  assign mcycles = n1778; // (signal)
  /*# T80:210:16 */
  assign intcycle = n1779; // (signal)
  /*# T80:211:16 */
  assign nmicycle = n1780; // (signal)
  /*# T80:249:16 */
  assign i_rxdd = n1781; // (signal)
  /*# T80:261:25 */
  assign n143 = {inte_ff2, inte_ff1};
  /*# T80:261:36 */
  assign n144 = {n143, istatus};
  /*# T80:261:46 */
  assign n145 = {n144, dor};
  /*# T80:261:52 */
  assign n146 = {n145, pc};
  /*# T80:261:75 */
  assign n147 = {n146, sp};
  /*# T80:261:98 */
  assign n148 = {n147, r};
  /*# T80:261:120 */
  assign n149 = {n148, i};
  /*# T80:261:124 */
  assign n150 = {n149, fp};
  /*# T80:261:129 */
  assign n151 = {n150, ap};
  /*# T80:261:134 */
  assign n152 = {n151, f};
  /*# T80:261:138 */
  assign n153 = {n152, acc};
  /*# T80:261:159 */
  assign n154 = ~alternate;
  /*# T80:261:144 */
  assign n155 = n154 ? n153 : n173;
  /*# T80:262:40 */
  assign n156 = {inte_ff2, inte_ff1};
  /*# T80:262:51 */
  assign n157 = {n156, istatus};
  /*# T80:262:66 */
  assign n158 = dor[127:112]; // extract
  /*# T80:262:61 */
  assign n159 = {n157, n158};
  /*# T80:262:88 */
  assign n160 = dor[47:0]; // extract
  /*# T80:262:83 */
  assign n161 = {n159, n160};
  /*# T80:262:107 */
  assign n162 = dor[63:48]; // extract
  /*# T80:262:102 */
  assign n163 = {n161, n162};
  /*# T80:262:127 */
  assign n164 = dor[111:64]; // extract
  /*# T80:262:122 */
  assign n165 = {n163, n164};
  /*# T80:262:143 */
  assign n166 = {n165, pc};
  /*# T80:263:70 */
  assign n167 = {n166, sp};
  /*# T80:263:93 */
  assign n168 = {n167, r};
  /*# T80:263:115 */
  assign n169 = {n168, i};
  /*# T80:263:119 */
  assign n170 = {n169, fp};
  /*# T80:263:124 */
  assign n171 = {n170, ap};
  /*# T80:263:129 */
  assign n172 = {n171, f};
  /*# T80:263:133 */
  assign n173 = {n172, acc};
  /*# T80:265:9 */
  md17_t80_mcode_Brtl_0_0_1_2_3_4_5_6_7 mcode (
    .ir(ir),
    .iset(iset),
    .mcycle(mcycle),
    .f(f),
    .nmicycle(nmicycle),
    .intcycle(intcycle),
    .xy_state(xy_state),
    .mcycles(mcycles_d),
    .tstates(tstates),
    .prefix(prefix),
    .inc_pc(inc_pc),
    .inc_wz(inc_wz),
    .incdec_16(incdec_16),
    .read_to_reg(read_to_reg),
    .read_to_acc(read_to_acc),
    .set_busa_to(set_busa_to),
    .set_busb_to(set_busb_to),
    .alu_op(alu_op),
    .save_alu(save_alu),
    .preservec(preservec),
    .arith16(arith16),
    .set_addr_to(set_addr_to),
    .iorq(iorq_i),
    .jump(jump),
    .jumpe(jumpe),
    .jumpxy(jumpxy),
    .call(call),
    .rstp(rstp),
    .ldz(ldz),
    .ldw(ldw),
    .ldsphl(ldsphl),
    .special_ld(special_ld),
    .exchangedh(exchangedh),
    .exchangerp(exchangerp),
    .exchangeaf(exchangeaf),
    .exchangers(exchangers),
    .i_djnz(i_djnz),
    .i_cpl(i_cpl),
    .i_ccf(i_ccf),
    .i_scf(i_scf),
    .i_retn(i_retn),
    .i_bt(i_bt),
    .i_bc(i_bc),
    .i_btr(i_btr),
    .i_rld(i_rld),
    .i_rrd(i_rrd),
    .i_inrc(i_inrc),
    .setwz(setwz),
    .setdi(setdi),
    .setei(setei),
    .imode(imode),
    .halt(halt),
    .noread(\mcode.noread ),
    .write(\mcode.write ),
    .xybit_undoc(xybit_undoc));
  /*# T80:333:9 */
  md17_t80_alu_Brtl_0_0_1_2_3_4_5_6_7 alu (
    .arith16(arith16_r),
    .z16(z16_r),
    .wz(wz),
    .xy_state(xy_state),
    .alu_op(alu_op_r),
    .ir(n222),
    .iset(iset),
    .busa(busa),
    .busb(busb),
    .f_in(f),
    .q(alu_q),
    .f_out(f_out));
  /*# T80:350:38 */
  assign n222 = ir[5:0]; // extract
  /*# T80:358:26 */
  assign n225 = ~busack;
  /*# T80:358:22 */
  assign n226 = cen & n225;
  /*# T80:360:34 */
  assign n228 = tstate == tstates;
  /*# T80:360:22 */
  assign n229 = n228 ? 1'b1 : 1'b0;
  /*# T80:362:46 */
  assign n233 = xy_state != 2'b00;
  /*# T80:362:65 */
  assign n234 = ~xy_ind;
  /*# T80:362:54 */
  assign n235 = n234 & n233;
  /*# T80:363:71 */
  assign n237 = set_addr_to == 3'b010;
  /*# T80:364:65 */
  assign n239 = mcycle == 3'b001;
  /*# T80:364:80 */
  assign n241 = ir == 8'b11001011;
  /*# T80:364:73 */
  assign n242 = n241 & n239;
  /*# T80:363:78 */
  assign n243 = n237 | n242;
  /*# T80:365:65 */
  assign n245 = mcycle == 3'b001;
  /*# T80:365:80 */
  assign n247 = ir == 8'b00110110;
  /*# T80:365:73 */
  assign n248 = n247 & n245;
  /*# T80:364:94 */
  assign n249 = n243 | n248;
  /*# T80:362:71 */
  assign n250 = n249 & n235;
  /*# T80:362:32 */
  assign n251 = n250 ? 1'b1 : 1'b0;
  /*# T80:367:26 */
  assign n253 = exchangerp ? busb : n255;
  /*# T80:368:40 */
  assign n254 = ~save_alu_r;
  /*# T80:367:48 */
  assign n255 = n254 ? di_reg : alu_q;
  /*# T80:375:28 */
  assign n260 = ~reset_n;
  /*# T80:408:43 */
  assign n262 = dir[7:0]; // extract
  /*# T80:409:43 */
  assign n263 = dir[15:8]; // extract
  /*# T80:410:43 */
  assign n264 = dir[23:16]; // extract
  /*# T80:411:43 */
  assign n265 = dir[31:24]; // extract
  /*# T80:412:43 */
  assign n266 = dir[39:32]; // extract
  /*# T80:413:52 */
  assign n267 = dir[47:40]; // extract
  /*# T80:414:52 */
  assign n268 = dir[63:48]; // extract
  /*# T80:415:52 */
  assign n269 = dir[79:64]; // extract
  /*# T80:416:43 */
  assign n270 = dir[79:64]; // extract
  /*# T80:417:47 */
  assign n271 = dir[209:208]; // extract
  /*# T80:426:42 */
  assign n273 = imode != 2'b11;
  /*# T80:419:25 */
  assign n274 = n905 ? imode : istatus;
  /*# T80:432:41 */
  assign n276 = iset == 2'b10;
  /*# T80:432:58 */
  assign n277 = alu_op[2]; // extract
  /*# T80:432:62 */
  assign n278 = ~n277;
  /*# T80:432:48 */
  assign n279 = n278 & n276;
  /*# T80:432:78 */
  assign n280 = alu_op[0]; // extract
  /*# T80:432:68 */
  assign n281 = n280 & n279;
  /*# T80:432:99 */
  assign n283 = mcycle == 3'b011;
  /*# T80:432:88 */
  assign n284 = n283 & n281;
  /*# T80:432:33 */
  assign n287 = n284 ? 1'b1 : 1'b0;
  /*# T80:438:44 */
  assign n289 = mcycle == 3'b001;
  /*# T80:438:62 */
  assign n290 = tstate[2]; // extract
  /*# T80:438:66 */
  assign n291 = ~n290;
  /*# T80:438:52 */
  assign n292 = n291 & n289;
  /*# T80:441:51 */
  assign n294 = tstate == 3'b010;
  /*# T80:441:55 */
  assign n295 = wait_n & n294;
  /*# T80:445:75 */
  assign n296 = r[6:0]; // extract
  /*# T80:445:88 */
  assign n298 = n296 + 7'b0000001;
  /*# T80:448:57 */
  assign n299 = ~jump;
  /*# T80:448:72 */
  assign n300 = ~call;
  /*# T80:448:63 */
  assign n301 = n300 & n299;
  /*# T80:448:91 */
  assign n302 = ~nmicycle;
  /*# T80:448:78 */
  assign n303 = n302 & n301;
  /*# T80:448:110 */
  assign n304 = ~intcycle;
  /*# T80:448:97 */
  assign n305 = n304 & n303;
  /*# T80:448:139 */
  assign n306 = halt_ff | halt;
  /*# T80:448:120 */
  assign n307 = ~n306;
  /*# T80:448:116 */
  assign n308 = n307 & n305;
  /*# T80:449:66 */
  assign n310 = pc + 16'b0000000000000001;
  /*# T80:441:41 */
  assign n311 = n353 ? n310 : pc;
  /*# T80:452:79 */
  assign n313 = istatus == 2'b01;
  /*# T80:452:67 */
  assign n314 = n313 & intcycle;
  /*# T80:454:100 */
  assign n316 = istatus == 2'b10;
  /*# T80:454:88 */
  assign n317 = n316 & intcycle;
  /*# T80:454:69 */
  assign n318 = halt_ff | n317;
  /*# T80:454:108 */
  assign n319 = n318 | nmicycle;
  /*# T80:454:49 */
  assign n321 = n319 ? 8'b00000000 : dinst;
  /*# T80:452:49 */
  assign n323 = n314 ? 8'b11111111 : n321;
  /*# T80:461:59 */
  assign n325 = prefix != 2'b00;
  /*# T80:462:67 */
  assign n327 = prefix == 2'b11;
  /*# T80:463:70 */
  assign n328 = ir[5]; // extract
  /*# T80:463:65 */
  assign n331 = n328 ? 2'b10 : 2'b01;
  /*# T80:469:75 */
  assign n333 = prefix == 2'b10;
  /*# T80:469:65 */
  assign n335 = n333 ? 2'b00 : xy_state;
  /*# T80:469:65 */
  assign n337 = n333 ? 1'b0 : xy_ind;
  /*# T80:462:57 */
  assign n339 = n327 ? 2'b00 : prefix;
  /*# T80:462:57 */
  assign n340 = n327 ? n331 : n335;
  /*# T80:462:57 */
  assign n341 = n327 ? xy_ind : n337;
  /*# T80:461:49 */
  assign n343 = n325 ? n339 : 2'b00;
  /*# T80:461:49 */
  assign n346 = n325 ? n340 : 2'b00;
  /*# T80:461:49 */
  assign n348 = n325 ? n341 : 1'b0;
  /*# T80:441:41 */
  assign n349 = {i, r};
  /*# T80:441:41 */
  assign n350 = n295 ? n349 : n1724;
  /*# T80:142:16 */
  assign n351 = r[6:0]; // extract
  /*# T80:438:33 */
  assign n352 = n665 ? n298 : n351;
  /*# T80:441:41 */
  assign n353 = n308 & n295;
  /*# T80:441:41 */
  assign n354 = n295 ? n323 : ir;
  /*# T80:441:41 */
  assign n355 = n295 ? n343 : iset;
  /*# T80:419:25 */
  assign n356 = n906 ? n346 : xy_state;
  /*# T80:441:41 */
  assign n357 = n295 ? n348 : xy_ind;
  /*# T80:484:51 */
  assign n359 = mcycle == 3'b110;
  /*# T80:486:59 */
  assign n361 = prefix == 2'b01;
  /*# T80:484:41 */
  assign n363 = n364 ? 2'b01 : iset;
  /*# T80:484:41 */
  assign n364 = n361 & n359;
  /*# T80:484:41 */
  assign n366 = n359 ? 1'b1 : xy_ind;
  /*# T80:492:64 */
  assign n367 = i_bt | i_bc;
  /*# T80:492:72 */
  assign n368 = n367 | i_btr;
  /*# T80:492:86 */
  assign n369 = ~no_btr;
  /*# T80:492:82 */
  assign n370 = n368 & n369;
  /*# T80:495:76 */
  assign n371 = wz[7:0]; // extract
  /*# T80:497:86 */
  assign n372 = wz[7:0]; // extract
  /*# T80:501:66 */
  assign n373 = call | rstp;
  /*# T80:504:62 */
  assign n374 = mcycle == mcycles;
  /*# T80:504:72 */
  assign n375 = nmicycle & n374;
  /*# T80:507:62 */
  assign n377 = mcycle == 3'b011;
  /*# T80:507:70 */
  assign n378 = intcycle & n377;
  /*# T80:507:101 */
  assign n380 = istatus == 2'b10;
  /*# T80:507:89 */
  assign n381 = n380 & n378;
  /*# T80:509:76 */
  assign n382 = wz[7:0]; // extract
  /*# T80:511:86 */
  assign n383 = wz[7:0]; // extract
  /*# T80:515:77 */
  assign n385 = xy_state == 2'b00;
  /*# T80:518:73 */
  assign n386 = nextis_xy_fetch ? pc : wz;
  /*# T80:515:65 */
  assign n387 = n385 ? regbusc : n386;
  /*# T80:514:57 */
  assign n389 = set_addr_to == 3'b010;
  /*# T80:535:76 */
  assign n390 = {acc, di_reg};
  /*# T80:535:86 */
  assign n393 = n390 + 16'b0000000000000001;
  /*# T80:524:57 */
  assign n395 = set_addr_to == 3'b100;
  /*# T80:536:57 */
  assign n397 = set_addr_to == 3'b101;
  /*# T80:545:82 */
  assign n399 = setwz == 2'b01;
  /*# T80:546:95 */
  assign n402 = regbusc + 16'b0000000000000001;
  /*# T80:545:73 */
  assign n403 = n399 ? n402 : wz;
  /*# T80:548:82 */
  assign n405 = setwz == 2'b10;
  /*# T80:549:106 */
  assign n406 = regbusc[7:0]; // extract
  /*# T80:549:119 */
  assign n409 = n406 + 8'b00000001;
  /*# T80:548:73 */
  assign n410 = {acc, n409};
  /*# T80:548:73 */
  assign n411 = n405 ? n410 : n403;
  /*# T80:538:57 */
  assign n413 = set_addr_to == 3'b000;
  /*# T80:555:74 */
  assign n415 = setwz == 2'b10;
  /*# T80:556:98 */
  assign n416 = regbusc[7:0]; // extract
  /*# T80:556:111 */
  assign n419 = n416 + 8'b00000001;
  /*# T80:555:65 */
  assign n420 = {acc, n419};
  /*# T80:555:65 */
  assign n421 = n415 ? n420 : wz;
  /*# T80:553:57 */
  assign n423 = set_addr_to == 3'b001;
  /*# T80:561:108 */
  assign n425 = wz + 16'b0000000000000001;
  /*# T80:564:92 */
  assign n426 = wz[7:0]; // extract
  /*# T80:565:82 */
  assign n428 = setwz == 2'b10;
  /*# T80:566:101 */
  assign n429 = wz[7:0]; // extract
  /*# T80:566:114 */
  assign n432 = n429 + 8'b00000001;
  /*# T80:565:73 */
  assign n433 = {acc, n432};
  /*# T80:565:73 */
  assign n434 = n428 ? n433 : wz;
  /*# T80:560:65 */
  assign n435 = {di_reg, n426};
  /*# T80:560:65 */
  assign n436 = inc_wz ? n425 : n435;
  /*# T80:560:65 */
  assign n437 = inc_wz ? wz : n434;
  /*# T80:559:57 */
  assign n439 = set_addr_to == 3'b110;
  /*# T80:513:57 */
  assign n440 = {n439, n423, n413, n397, n395, n389};
  /*# T80:515:65 */
  assign n441 = n387[7:0]; // extract
  /*# T80:143:16 */
  assign n442 = sp[7:0]; // extract
  /*# T80:149:16 */
  assign n443 = regbusc[7:0]; // extract
  /*# T80:149:16 */
  assign n444 = regbusc[7:0]; // extract
  /*# T80:560:65 */
  assign n445 = n436[7:0]; // extract
  /*# T80:143:20 */
  assign n446 = pc[7:0]; // extract
  /*# T80:513:57 */
  always @*
    case (n440)
      6'b100000: n447 = n445;
      6'b010000: n447 = n444;
      6'b001000: n447 = n443;
      6'b000100: n447 = n442;
      6'b000010: n447 = di_reg;
      6'b000001: n447 = n441;
      default: n447 = n446;
    endcase
  /*# T80:515:65 */
  assign n448 = n387[15:8]; // extract
  /*# T80:143:16 */
  assign n449 = sp[15:8]; // extract
  /*# T80:149:16 */
  assign n450 = regbusc[15:8]; // extract
  /*# T80:149:16 */
  assign n451 = regbusc[15:8]; // extract
  /*# T80:560:65 */
  assign n452 = n436[15:8]; // extract
  /*# T80:143:20 */
  assign n453 = pc[15:8]; // extract
  /*# T80:513:57 */
  always @*
    case (n440)
      6'b100000: n454 = n452;
      6'b010000: n454 = n451;
      6'b001000: n454 = n450;
      6'b000100: n454 = n449;
      6'b000010: n454 = acc;
      6'b000001: n454 = n448;
      default: n454 = n453;
    endcase
  /*# T80:513:57 */
  always @*
    case (n440)
      6'b100000: n455 = n437;
      6'b010000: n455 = n421;
      6'b001000: n455 = n411;
      6'b000100: n455 = wz;
      6'b000010: n455 = n393;
      6'b000001: n455 = wz;
      default: n455 = wz;
    endcase
  /*# T80:507:49 */
  assign n456 = {n454, n447};
  /*# T80:507:49 */
  assign n457 = {i, n382};
  /*# T80:507:49 */
  assign n458 = n381 ? n457 : n456;
  /*# T80:507:49 */
  assign n459 = {i, n383};
  /*# T80:507:49 */
  assign n460 = n381 ? n459 : pc;
  /*# T80:507:49 */
  assign n461 = n381 ? wz : n455;
  /*# T80:504:49 */
  assign n463 = n375 ? 16'b0000000001100110 : n458;
  /*# T80:504:49 */
  assign n465 = n375 ? 16'b0000000001100110 : n460;
  /*# T80:504:49 */
  assign n466 = n375 ? wz : n461;
  /*# T80:501:49 */
  assign n467 = n373 ? wz : n463;
  /*# T80:501:49 */
  assign n468 = n373 ? wz : n465;
  /*# T80:501:49 */
  assign n469 = n373 ? wz : n466;
  /*# T80:498:49 */
  assign n470 = jumpxy ? regbusc : n467;
  /*# T80:498:49 */
  assign n471 = jumpxy ? regbusc : n468;
  /*# T80:498:49 */
  assign n472 = jumpxy ? wz : n469;
  /*# T80:493:49 */
  assign n473 = {di_reg, n371};
  /*# T80:493:49 */
  assign n474 = jump ? n473 : n470;
  /*# T80:493:49 */
  assign n475 = {di_reg, n372};
  /*# T80:493:49 */
  assign n476 = jump ? n475 : n471;
  /*# T80:493:49 */
  assign n477 = jump ? wz : n472;
  /*# T80:575:58 */
  assign n479 = setwz == 2'b11;
  /*# T80:575:49 */
  assign n480 = n479 ? id16 : n477;
  /*# T80:584:64 */
  assign n481 = ~acc;
  /*# T80:585:77 */
  assign n482 = acc[5]; // extract
  /*# T80:585:70 */
  assign n483 = ~n482;
  /*# T80:587:77 */
  assign n485 = acc[3]; // extract
  /*# T80:587:70 */
  assign n486 = ~n485;
  /*# T80:491:41 */
  assign n488 = n516 ? n481 : acc;
  /*# T80:582:49 */
  assign n489 = {n483, 1'b1, n486};
  /*# T80:139:21 */
  assign n490 = f[1]; // extract
  /*# T80:582:49 */
  assign n491 = i_cpl ? 1'b1 : n490;
  /*# T80:139:21 */
  assign n492 = f[5:3]; // extract
  /*# T80:582:49 */
  assign n493 = i_cpl ? n489 : n492;
  /*# T80:592:75 */
  assign n494 = f[0]; // extract
  /*# T80:592:70 */
  assign n495 = ~n494;
  /*# T80:593:73 */
  assign n496 = acc[5]; // extract
  /*# T80:594:71 */
  assign n497 = f[0]; // extract
  /*# T80:595:73 */
  assign n498 = acc[3]; // extract
  /*# T80:590:49 */
  assign n500 = {1'b0, n495};
  /*# T80:590:49 */
  assign n501 = {n496, n497, n498};
  /*# T80:139:21 */
  assign n502 = f[0]; // extract
  /*# T80:139:21 */
  assign n503 = {n491, n502};
  /*# T80:590:49 */
  assign n504 = i_ccf ? n500 : n503;
  /*# T80:590:49 */
  assign n505 = i_ccf ? n501 : n493;
  /*# T80:601:73 */
  assign n507 = acc[5]; // extract
  /*# T80:603:73 */
  assign n509 = acc[3]; // extract
  /*# T80:598:49 */
  assign n511 = {1'b0, 1'b1};
  /*# T80:598:49 */
  assign n512 = {n507, 1'b0, n509};
  /*# T80:598:49 */
  assign n513 = i_scf ? n511 : n504;
  /*# T80:598:49 */
  assign n514 = i_scf ? n512 : n505;
  /*# T80:491:41 */
  assign n515 = t_res ? n474 : n1724;
  /*# T80:491:41 */
  assign n516 = i_cpl & t_res;
  /*# T80:139:21 */
  assign n517 = f[1:0]; // extract
  /*# T80:491:41 */
  assign n518 = t_res ? n513 : n517;
  /*# T80:139:21 */
  assign n519 = f[5:3]; // extract
  /*# T80:491:41 */
  assign n520 = t_res ? n514 : n519;
  /*# T80:491:41 */
  assign n521 = t_res ? n476 : pc;
  /*# T80:491:41 */
  assign n522 = t_res ? n480 : wz;
  /*# T80:491:41 */
  assign n523 = t_res ? n370 : btr_r;
  /*# T80:491:41 */
  assign n525 = t_res ? alu_op : 4'b0000;
  /*# T80:491:41 */
  assign n527 = t_res ? save_alu : 1'b0;
  /*# T80:608:52 */
  assign n529 = tstate == 3'b010;
  /*# T80:608:56 */
  assign n530 = i_btr & n529;
  /*# T80:608:78 */
  assign n531 = ir[0]; // extract
  /*# T80:608:72 */
  assign n532 = n531 & n530;
  /*# T80:608:100 */
  assign n534 = tstate == 3'b001;
  /*# T80:608:104 */
  assign n535 = i_btr & n534;
  /*# T80:608:126 */
  assign n536 = ir[0]; // extract
  /*# T80:608:130 */
  assign n537 = ~n536;
  /*# T80:608:120 */
  assign n538 = n537 & n535;
  /*# T80:608:89 */
  assign n539 = n532 | n538;
  /*# T80:609:61 */
  assign n541 = {1'b0, di_reg};
  /*# T80:609:101 */
  assign n542 = id16[7:0]; // extract
  /*# T80:609:78 */
  assign n544 = {1'b0, n542};
  /*# T80:609:71 */
  assign n545 = n541 + n544;
  /*# T80:610:68 */
  assign n546 = di_reg[7]; // extract
  /*# T80:611:65 */
  assign n547 = n545[8]; // extract
  /*# T80:612:65 */
  assign n548 = n545[8]; // extract
  /*# T80:613:61 */
  assign n550 = n545 & 9'b000000111;
  /*# T80:613:86 */
  assign n552 = {1'b0, busa};
  /*# T80:613:78 */
  assign n553 = n550 ^ n552;
  /*# T80:614:70 */
  assign n554 = n553[0]; // extract
  /*# T80:614:81 */
  assign n555 = n553[1]; // extract
  /*# T80:614:74 */
  assign n556 = n554 ^ n555;
  /*# T80:614:92 */
  assign n557 = n553[2]; // extract
  /*# T80:614:85 */
  assign n558 = n556 ^ n557;
  /*# T80:614:103 */
  assign n559 = n553[3]; // extract
  /*# T80:614:96 */
  assign n560 = n558 ^ n559;
  /*# T80:614:114 */
  assign n561 = n553[4]; // extract
  /*# T80:614:107 */
  assign n562 = n560 ^ n561;
  /*# T80:614:125 */
  assign n563 = n553[5]; // extract
  /*# T80:614:118 */
  assign n564 = n562 ^ n563;
  /*# T80:614:136 */
  assign n565 = n553[6]; // extract
  /*# T80:614:129 */
  assign n566 = n564 ^ n565;
  /*# T80:614:147 */
  assign n567 = n553[7]; // extract
  /*# T80:614:140 */
  assign n568 = n566 ^ n567;
  /*# T80:614:62 */
  assign n569 = ~n568;
  /*# T80:608:41 */
  assign n570 = {n569, n546, n547};
  /*# T80:139:21 */
  assign n571 = f[2]; // extract
  /*# T80:139:21 */
  assign n572 = {n571, n518};
  /*# T80:608:41 */
  assign n573 = n539 ? n570 : n572;
  /*# T80:139:21 */
  assign n574 = n520[1]; // extract
  /*# T80:608:41 */
  assign n575 = n539 ? n548 : n574;
  /*# T80:139:21 */
  assign n576 = n520[2]; // extract
  /*# T80:139:21 */
  assign n577 = n520[0]; // extract
  /*# T80:617:51 */
  assign n580 = tstate == 3'b010;
  /*# T80:617:55 */
  assign n581 = wait_n & n580;
  /*# T80:618:57 */
  assign n583 = iset == 2'b01;
  /*# T80:618:75 */
  assign n585 = mcycle == 3'b111;
  /*# T80:618:64 */
  assign n586 = n585 & n583;
  /*# T80:617:41 */
  assign n587 = n608 ? dinst : ir;
  /*# T80:622:83 */
  assign n588 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# T80:622:83 */
  assign n589 = pc + n588;
  /*# T80:623:91 */
  assign n590 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# T80:623:91 */
  assign n591 = pc + n590;
  /*# T80:625:66 */
  assign n593 = pc + 16'b0000000000000001;
  /*# T80:624:49 */
  assign n594 = inc_pc ? n593 : n521;
  /*# T80:621:49 */
  assign n595 = jumpe ? n589 : n594;
  /*# T80:621:49 */
  assign n596 = jumpe ? n591 : n522;
  /*# T80:628:66 */
  assign n598 = pc - 16'b0000000000000010;
  /*# T80:627:49 */
  assign n599 = btr_r ? n598 : n595;
  /*# T80:632:77 */
  assign n600 = ir[5:3]; // extract
  /*# T80:160:16 */
  assign n602 = n601[15:6]; // extract
  /*# T80:160:16 */
  assign n603 = n601[2:0]; // extract
  /*# T80:630:49 */
  assign n604 = {n602, n600, n603};
  /*# T80:630:49 */
  assign n605 = rstp ? n604 : n596;
  /*# T80:617:41 */
  assign n606 = n581 ? n599 : n521;
  /*# T80:617:41 */
  assign n607 = n581 ? n605 : n522;
  /*# T80:617:41 */
  assign n608 = n586 & n581;
  /*# T80:635:51 */
  assign n610 = tstate == 3'b011;
  /*# T80:635:66 */
  assign n612 = mcycle == 3'b110;
  /*# T80:635:55 */
  assign n613 = n612 & n610;
  /*# T80:636:88 */
  assign n614 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# T80:636:88 */
  assign n615 = regbusc + n614;
  /*# T80:635:41 */
  assign n616 = n613 ? n615 : n607;
  /*# T80:639:51 */
  assign n618 = mcycle == 3'b011;
  /*# T80:639:70 */
  assign n620 = tstate == 3'b100;
  /*# T80:639:59 */
  assign n621 = n620 & n618;
  /*# T80:639:85 */
  assign n622 = ~no_btr;
  /*# T80:639:74 */
  assign n623 = n622 & n621;
  /*# T80:640:63 */
  assign n624 = i_bt | i_bc;
  /*# T80:641:83 */
  assign n627 = pc - 16'b0000000000000001;
  /*# T80:639:41 */
  assign n628 = n629 ? n627 : n616;
  /*# T80:639:41 */
  assign n629 = n624 & n623;
  /*# T80:645:52 */
  assign n631 = tstate == 3'b010;
  /*# T80:645:56 */
  assign n632 = wait_n & n631;
  /*# T80:645:85 */
  assign n634 = tstate == 3'b100;
  /*# T80:645:100 */
  assign n636 = mcycle == 3'b001;
  /*# T80:645:89 */
  assign n637 = n636 & n634;
  /*# T80:645:74 */
  assign n638 = n632 | n637;
  /*# T80:646:61 */
  assign n639 = incdec_16[2:0]; // extract
  /*# T80:646:74 */
  assign n641 = n639 == 3'b111;
  /*# T80:647:69 */
  assign n642 = incdec_16[3]; // extract
  /*# T80:648:74 */
  assign n644 = sp - 16'b0000000000000001;
  /*# T80:650:74 */
  assign n646 = sp + 16'b0000000000000001;
  /*# T80:647:57 */
  assign n647 = n642 ? n644 : n646;
  /*# T80:645:41 */
  assign n648 = n649 ? n647 : sp;
  /*# T80:645:41 */
  assign n649 = n641 & n638;
  /*# T80:655:41 */
  assign n650 = ldsphl ? regbusc : n648;
  /*# T80:658:41 */
  assign n651 = exchangeaf ? ap : n488;
  /*# T80:139:21 */
  assign n652 = f[7:6]; // extract
  /*# T80:139:21 */
  assign n653 = {n652, n576, n575, n577, n573};
  /*# T80:658:41 */
  assign n654 = exchangeaf ? fp : n653;
  /*# T80:658:41 */
  assign n655 = exchangeaf ? acc : ap;
  /*# T80:658:41 */
  assign n656 = exchangeaf ? f : fp;
  /*# T80:665:62 */
  assign n657 = ~alternate;
  /*# T80:664:41 */
  assign n658 = exchangers ? n657 : alternate;
  /*# T80:438:33 */
  assign n659 = n292 ? n350 : n515;
  /*# T80:438:33 */
  assign n660 = n292 ? acc : n651;
  /*# T80:438:33 */
  assign n661 = n292 ? f : n654;
  /*# T80:438:33 */
  assign n662 = n292 ? ap : n655;
  /*# T80:438:33 */
  assign n663 = n292 ? fp : n656;
  /*# T80:438:33 */
  assign n665 = n295 & n292;
  /*# T80:438:33 */
  assign n666 = n292 ? sp : n650;
  /*# T80:438:33 */
  assign n667 = n292 ? n311 : n606;
  /*# T80:438:33 */
  assign n668 = n292 ? alternate : n658;
  /*# T80:438:33 */
  assign n669 = n292 ? wz : n628;
  /*# T80:438:33 */
  assign n670 = n292 ? n354 : n587;
  /*# T80:438:33 */
  assign n671 = n292 ? n355 : n363;
  /*# T80:438:33 */
  assign n672 = n295 & n292;
  /*# T80:438:33 */
  assign n673 = n292 ? n357 : n366;
  /*# T80:438:33 */
  assign n674 = n292 ? btr_r : n523;
  /*# T80:438:33 */
  assign n676 = n292 ? 4'b0000 : n525;
  /*# T80:438:33 */
  assign n679 = n292 ? 1'b0 : n527;
  /*# T80:669:43 */
  assign n683 = tstate == 3'b011;
  /*# T80:160:16 */
  assign n684 = n669[7:0]; // extract
  /*# T80:670:41 */
  assign n685 = ldz ? di_reg : n684;
  /*# T80:160:16 */
  assign n686 = n669[15:8]; // extract
  /*# T80:673:41 */
  assign n687 = ldw ? di_reg : n686;
  /*# T80:677:54 */
  assign n688 = special_ld[2]; // extract
  /*# T80:678:64 */
  assign n689 = special_ld[1:0]; // extract
  /*# T80:682:71 */
  assign n690 = i[7]; // extract
  /*# T80:684:62 */
  assign n692 = i == 8'b00000000;
  /*# T80:684:57 */
  assign n695 = n692 ? 1'b1 : 1'b0;
  /*# T80:690:71 */
  assign n696 = i[5]; // extract
  /*# T80:692:71 */
  assign n698 = i[3]; // extract
  /*# T80:679:49 */
  assign n701 = n689 == 2'b00;
  /*# T80:699:71 */
  assign n702 = r[7]; // extract
  /*# T80:701:62 */
  assign n704 = r == 8'b00000000;
  /*# T80:701:57 */
  assign n707 = n704 ? 1'b1 : 1'b0;
  /*# T80:707:71 */
  assign n708 = r[5]; // extract
  /*# T80:709:71 */
  assign n710 = r[3]; // extract
  /*# T80:696:49 */
  assign n713 = n689 == 2'b01;
  /*# T80:712:49 */
  assign n715 = n689 == 2'b10;
  /*# T80:678:49 */
  assign n716 = {n715, n713, n701};
  /*# T80:678:49 */
  always @*
    case (n716)
      3'b100: n717 = n660;
      3'b010: n717 = r;
      3'b001: n717 = i;
      default: n717 = n660;
    endcase
  /*# T80:139:21 */
  assign n718 = n661[1]; // extract
  /*# T80:678:49 */
  always @*
    case (n716)
      3'b100: n719 = n718;
      3'b010: n719 = 1'b0;
      3'b001: n719 = 1'b0;
      default: n719 = n718;
    endcase
  /*# T80:139:21 */
  assign n720 = n661[2]; // extract
  /*# T80:678:49 */
  always @*
    case (n716)
      3'b100: n721 = n720;
      3'b010: n721 = inte_ff2;
      3'b001: n721 = inte_ff2;
      default: n721 = n720;
    endcase
  /*# T80:139:21 */
  assign n722 = n661[3]; // extract
  /*# T80:678:49 */
  always @*
    case (n716)
      3'b100: n723 = n722;
      3'b010: n723 = n710;
      3'b001: n723 = n698;
      default: n723 = n722;
    endcase
  /*# T80:139:21 */
  assign n724 = n661[4]; // extract
  /*# T80:678:49 */
  always @*
    case (n716)
      3'b100: n725 = n724;
      3'b010: n725 = 1'b0;
      3'b001: n725 = 1'b0;
      default: n725 = n724;
    endcase
  /*# T80:139:21 */
  assign n726 = n661[5]; // extract
  /*# T80:678:49 */
  always @*
    case (n716)
      3'b100: n727 = n726;
      3'b010: n727 = n708;
      3'b001: n727 = n696;
      default: n727 = n726;
    endcase
  /*# T80:139:21 */
  assign n728 = n661[6]; // extract
  /*# T80:678:49 */
  always @*
    case (n716)
      3'b100: n729 = n728;
      3'b010: n729 = n707;
      3'b001: n729 = n695;
      default: n729 = n728;
    endcase
  /*# T80:139:21 */
  assign n730 = n661[7]; // extract
  /*# T80:678:49 */
  always @*
    case (n716)
      3'b100: n731 = n730;
      3'b010: n731 = n702;
      3'b001: n731 = n690;
      default: n731 = n730;
    endcase
  /*# T80:678:49 */
  always @*
    case (n716)
      3'b100: n732 = acc;
      3'b010: n732 = i;
      3'b001: n732 = i;
      default: n732 = i;
    endcase
  /*# T80:142:16 */
  assign n733 = r[7]; // extract
  /*# T80:142:16 */
  assign n734 = {n733, n352};
  /*# T80:678:49 */
  always @*
    case (n716)
      3'b100: n735 = n734;
      3'b010: n735 = n734;
      3'b001: n735 = n734;
      default: n735 = acc;
    endcase
  /*# T80:669:33 */
  assign n736 = n744 ? n717 : n660;
  /*# T80:677:41 */
  assign n737 = {n731, n729, n727, n725, n723, n721, n719};
  /*# T80:139:21 */
  assign n738 = n661[7:1]; // extract
  /*# T80:669:33 */
  assign n739 = n746 ? n737 : n738;
  /*# T80:419:25 */
  assign n740 = n897 ? n732 : i;
  /*# T80:142:16 */
  assign n741 = r[7]; // extract
  /*# T80:142:16 */
  assign n742 = {n741, n352};
  /*# T80:677:41 */
  assign n743 = n688 ? n735 : n742;
  /*# T80:669:33 */
  assign n744 = n688 & n683;
  /*# T80:669:33 */
  assign n746 = n688 & n683;
  /*# T80:139:21 */
  assign n747 = n661[0]; // extract
  /*# T80:669:33 */
  assign n748 = n688 & n683;
  /*# T80:142:16 */
  assign n749 = r[7]; // extract
  /*# T80:142:16 */
  assign n750 = {n749, n352};
  /*# T80:669:33 */
  assign n751 = n683 ? n743 : n750;
  /*# T80:669:33 */
  assign n752 = {n687, n685};
  /*# T80:669:33 */
  assign n753 = n683 ? n752 : n669;
  /*# T80:720:44 */
  assign n754 = ~i_djnz;
  /*# T80:720:50 */
  assign n755 = save_alu_r & n754;
  /*# T80:720:84 */
  assign n757 = alu_op_r == 4'b1001;
  /*# T80:720:72 */
  assign n758 = n755 | n757;
  /*# T80:729:71 */
  assign n759 = f_out[7:1]; // extract
  /*# T80:730:64 */
  assign n760 = ~preservec_r;
  /*# T80:731:75 */
  assign n761 = f_out[0]; // extract
  /*# T80:730:49 */
  assign n762 = n760 ? n761 : n747;
  /*# T80:720:33 */
  assign n763 = {n759, n762};
  /*# T80:139:21 */
  assign n764 = {n739, n747};
  /*# T80:720:33 */
  assign n765 = n758 ? n763 : n764;
  /*# T80:735:48 */
  assign n766 = i_inrc & t_res;
  /*# T80:738:60 */
  assign n769 = di_reg[3]; // extract
  /*# T80:739:60 */
  assign n770 = di_reg[5]; // extract
  /*# T80:740:63 */
  assign n772 = di_reg == 8'b00000000;
  /*# T80:740:41 */
  assign n775 = n772 ? 1'b1 : 1'b0;
  /*# T80:745:60 */
  assign n776 = di_reg[7]; // extract
  /*# T80:746:65 */
  assign n777 = di_reg[0]; // extract
  /*# T80:746:79 */
  assign n778 = di_reg[1]; // extract
  /*# T80:746:69 */
  assign n779 = n777 ^ n778;
  /*# T80:746:93 */
  assign n780 = di_reg[2]; // extract
  /*# T80:746:83 */
  assign n781 = n779 ^ n780;
  /*# T80:746:107 */
  assign n782 = di_reg[3]; // extract
  /*# T80:746:97 */
  assign n783 = n781 ^ n782;
  /*# T80:747:55 */
  assign n784 = di_reg[4]; // extract
  /*# T80:746:111 */
  assign n785 = n783 ^ n784;
  /*# T80:747:69 */
  assign n786 = di_reg[5]; // extract
  /*# T80:747:59 */
  assign n787 = n785 ^ n786;
  /*# T80:747:83 */
  assign n788 = di_reg[6]; // extract
  /*# T80:747:73 */
  assign n789 = n787 ^ n788;
  /*# T80:747:97 */
  assign n790 = di_reg[7]; // extract
  /*# T80:747:87 */
  assign n791 = n789 ^ n790;
  /*# T80:746:54 */
  assign n792 = ~n791;
  /*# T80:735:33 */
  assign n793 = {n776, n775, n770, 1'b0, n769, n792, 1'b0};
  /*# T80:139:21 */
  assign n794 = n765[7:1]; // extract
  /*# T80:735:33 */
  assign n795 = n766 ? n793 : n794;
  /*# T80:139:21 */
  assign n796 = n765[0]; // extract
  /*# T80:750:43 */
  assign n798 = tstate == 3'b001;
  /*# T80:750:64 */
  assign n799 = ~auto_wait_t1;
  /*# T80:750:47 */
  assign n800 = n799 & n798;
  /*# T80:752:57 */
  assign n801 = i_rld | i_rrd;
  /*# T80:753:50 */
  assign n802 = ~i_rxdd;
  /*# T80:753:41 */
  assign n803 = n802 ? busb : n1725;
  /*# T80:757:71 */
  assign n804 = busa[3:0]; // extract
  /*# T80:758:71 */
  assign n805 = busb[3:0]; // extract
  /*# T80:756:41 */
  assign n806 = {n805, n804};
  /*# T80:756:41 */
  assign n807 = i_rld ? n806 : n803;
  /*# T80:761:71 */
  assign n808 = busb[7:4]; // extract
  /*# T80:762:71 */
  assign n809 = busa[3:0]; // extract
  /*# T80:760:41 */
  assign n810 = {n809, n808};
  /*# T80:760:41 */
  assign n811 = i_rrd ? n810 : n807;
  /*# T80:750:33 */
  assign n812 = n800 ? n811 : n1725;
  /*# T80:419:25 */
  assign n813 = n916 ? n801 : i_rxdd;
  /*# T80:769:41 */
  assign n816 = {1'b1, 4'b0111};
  /*# T80:199:16 */
  assign n817 = {read_to_reg, set_busa_to};
  /*# T80:769:41 */
  assign n818 = read_to_acc ? n816 : n817;
  /*# T80:766:33 */
  assign n820 = t_res ? n818 : 5'b00000;
  /*# T80:775:43 */
  assign n823 = tstate == 3'b001;
  /*# T80:775:47 */
  assign n824 = i_bt & n823;
  /*# T80:776:59 */
  assign n825 = alu_q[3]; // extract
  /*# T80:777:59 */
  assign n826 = alu_q[1]; // extract
  /*# T80:775:33 */
  assign n829 = {n826, 1'b0, n825};
  /*# T80:139:21 */
  assign n830 = n795[0]; // extract
  /*# T80:775:33 */
  assign n831 = n824 ? 1'b0 : n830;
  /*# T80:139:21 */
  assign n832 = n795[4:2]; // extract
  /*# T80:775:33 */
  assign n833 = n824 ? n829 : n832;
  /*# T80:139:21 */
  assign n835 = n795[6:5]; // extract
  /*# T80:139:21 */
  assign n836 = n795[1]; // extract
  /*# T80:781:43 */
  assign n838 = tstate == 3'b001;
  /*# T80:781:47 */
  assign n839 = i_bc & n838;
  /*# T80:782:72 */
  assign n840 = f_out[4]; // extract
  /*# T80:782:65 */
  assign n842 = {7'b0000000, n840};
  /*# T80:782:52 */
  assign n843 = alu_q - n842;
  /*# T80:783:55 */
  assign n844 = n843[3]; // extract
  /*# T80:784:55 */
  assign n845 = n843[1]; // extract
  /*# T80:139:21 */
  assign n846 = n833[0]; // extract
  /*# T80:781:33 */
  assign n847 = n839 ? n844 : n846;
  /*# T80:139:21 */
  assign n848 = n833[2]; // extract
  /*# T80:781:33 */
  assign n849 = n839 ? n845 : n848;
  /*# T80:139:21 */
  assign n851 = n833[1]; // extract
  /*# T80:786:47 */
  assign n853 = i_bc | i_bt;
  /*# T80:786:33 */
  assign n854 = n853 ? incdecz : n836;
  /*# T80:790:44 */
  assign n856 = tstate == 3'b001;
  /*# T80:790:63 */
  assign n857 = ~save_alu_r;
  /*# T80:790:48 */
  assign n858 = n857 & n856;
  /*# T80:790:86 */
  assign n859 = ~auto_wait_t1;
  /*# T80:790:69 */
  assign n860 = n859 & n858;
  /*# T80:791:72 */
  assign n862 = alu_op_r != 4'b0111;
  /*# T80:791:59 */
  assign n863 = n862 & save_alu_r;
  /*# T80:790:93 */
  assign n864 = n860 | n863;
  /*# T80:793:41 */
  assign n866 = read_to_reg_r == 5'b10111;
  /*# T80:795:41 */
  assign n868 = read_to_reg_r == 5'b10110;
  /*# T80:797:41 */
  assign n870 = read_to_reg_r == 5'b11000;
  /*# T80:799:41 */
  assign n872 = read_to_reg_r == 5'b11001;
  /*# T80:801:41 */
  assign n874 = read_to_reg_r == 5'b11011;
  /*# T80:792:41 */
  assign n875 = {n874, n872, n870, n868, n866};
  /*# T80:792:41 */
  always @*
    case (n875)
      5'b10000: n876 = n812;
      5'b01000: n876 = n812;
      5'b00100: n876 = n812;
      5'b00010: n876 = save_mux;
      5'b00001: n876 = n812;
      default: n876 = n812;
    endcase
  /*# T80:792:41 */
  always @*
    case (n875)
      5'b10000: n877 = n736;
      5'b01000: n877 = n736;
      5'b00100: n877 = n736;
      5'b00010: n877 = n736;
      5'b00001: n877 = save_mux;
      default: n877 = n736;
    endcase
  /*# T80:139:21 */
  assign n878 = {n835, n849, n851, n847, n854, n831, n796};
  /*# T80:792:41 */
  always @*
    case (n875)
      5'b10000: n879 = save_mux;
      5'b01000: n879 = n878;
      5'b00100: n879 = n878;
      5'b00010: n879 = n878;
      5'b00001: n879 = n878;
      default: n879 = n878;
    endcase
  /*# T80:143:16 */
  assign n880 = n666[7:0]; // extract
  /*# T80:792:41 */
  always @*
    case (n875)
      5'b10000: n881 = n880;
      5'b01000: n881 = n880;
      5'b00100: n881 = save_mux;
      5'b00010: n881 = n880;
      5'b00001: n881 = n880;
      default: n881 = n880;
    endcase
  /*# T80:143:16 */
  assign n882 = n666[15:8]; // extract
  /*# T80:792:41 */
  always @*
    case (n875)
      5'b10000: n883 = n882;
      5'b01000: n883 = save_mux;
      5'b00100: n883 = n882;
      5'b00010: n883 = n882;
      5'b00001: n883 = n882;
      default: n883 = n882;
    endcase
  /*# T80:805:41 */
  assign n884 = xybit_undoc ? alu_q : n876;
  /*# T80:790:33 */
  assign n885 = n864 ? n884 : n812;
  /*# T80:790:33 */
  assign n886 = n864 ? n877 : n736;
  /*# T80:139:21 */
  assign n887 = {n835, n849, n851, n847, n854, n831, n796};
  /*# T80:790:33 */
  assign n888 = n864 ? n879 : n887;
  /*# T80:790:33 */
  assign n889 = {n883, n881};
  /*# T80:790:33 */
  assign n890 = n864 ? n889 : n666;
  /*# T80:419:25 */
  assign n891 = clken ? n659 : n1724;
  /*# T80:419:25 */
  assign n892 = clken ? n885 : n1725;
  /*# T80:419:25 */
  assign n893 = clken ? n886 : acc;
  /*# T80:419:25 */
  assign n894 = clken ? n888 : f;
  /*# T80:419:25 */
  assign n895 = clken ? n662 : ap;
  /*# T80:419:25 */
  assign n896 = clken ? n663 : fp;
  /*# T80:419:25 */
  assign n897 = n748 & clken;
  /*# T80:419:25 */
  assign n898 = clken ? n751 : r;
  /*# T80:419:25 */
  assign n899 = clken ? n890 : sp;
  /*# T80:419:25 */
  assign n900 = clken ? n667 : pc;
  /*# T80:419:25 */
  assign n901 = clken ? n668 : alternate;
  /*# T80:419:25 */
  assign n902 = clken ? n753 : wz;
  /*# T80:419:25 */
  assign n903 = clken ? n670 : ir;
  /*# T80:419:25 */
  assign n904 = clken ? n671 : iset;
  /*# T80:419:25 */
  assign n905 = n273 & clken;
  /*# T80:419:25 */
  assign n906 = n672 & clken;
  /*# T80:419:25 */
  assign n907 = clken ? n673 : xy_ind;
  /*# T80:419:25 */
  assign n908 = clken ? n674 : btr_r;
  /*# T80:419:25 */
  assign n909 = clken ? n820 : read_to_reg_r;
  /*# T80:419:25 */
  assign n910 = clken ? arith16 : arith16_r;
  /*# T80:419:25 */
  assign n911 = clken ? n287 : z16_r;
  /*# T80:419:25 */
  assign n912 = clken ? n676 : alu_op_r;
  /*# T80:419:25 */
  assign n913 = clken ? n679 : save_alu_r;
  /*# T80:419:25 */
  assign n914 = clken ? preservec : preservec_r;
  /*# T80:419:25 */
  assign n915 = clken ? mcycles_d : mcycles;
  /*# T80:419:25 */
  assign n916 = n800 & clken;
  /*# T80:407:25 */
  assign n919 = dirset ? n270 : n891;
  /*# T80:407:25 */
  assign n920 = dirset ? n1725 : n892;
  /*# T80:407:25 */
  assign n921 = dirset ? n262 : n893;
  /*# T80:407:25 */
  assign n922 = dirset ? n263 : n894;
  /*# T80:407:25 */
  assign n923 = dirset ? n264 : n895;
  /*# T80:407:25 */
  assign n924 = dirset ? n265 : n896;
  /*# T80:407:25 */
  assign n925 = dirset ? n266 : n740;
  /*# T80:407:25 */
  assign n926 = dirset ? n267 : n898;
  /*# T80:407:25 */
  assign n927 = dirset ? n268 : n899;
  /*# T80:407:25 */
  assign n928 = dirset ? n269 : n900;
  /*# T80:407:25 */
  assign n929 = dirset ? alternate : n901;
  /*# T80:407:25 */
  assign n930 = dirset ? wz : n902;
  /*# T80:407:25 */
  assign n931 = dirset ? ir : n903;
  /*# T80:407:25 */
  assign n932 = dirset ? iset : n904;
  /*# T80:407:25 */
  assign n933 = dirset ? n271 : n274;
  /*# T80:407:25 */
  assign n934 = dirset ? xy_state : n356;
  /*# T80:407:25 */
  assign n935 = dirset ? xy_ind : n907;
  /*# T80:407:25 */
  assign n936 = dirset ? btr_r : n908;
  /*# T80:407:25 */
  assign n937 = dirset ? read_to_reg_r : n909;
  /*# T80:407:25 */
  assign n938 = dirset ? arith16_r : n910;
  /*# T80:407:25 */
  assign n939 = dirset ? z16_r : n911;
  /*# T80:407:25 */
  assign n940 = dirset ? alu_op_r : n912;
  /*# T80:407:25 */
  assign n941 = dirset ? save_alu_r : n913;
  /*# T80:407:25 */
  assign n942 = dirset ? preservec_r : n914;
  /*# T80:407:25 */
  assign n943 = dirset ? mcycles : n915;
  /*# T80:407:25 */
  assign n944 = dirset ? i_rxdd : n813;
  /*# T80:823:70 */
  assign n1033 = set_busa_to[2:1]; // extract
  /*# T80:823:57 */
  assign n1034 = {alternate, n1033};
  /*# T80:824:43 */
  assign n1035 = ~xy_ind;
  /*# T80:824:62 */
  assign n1037 = xy_state != 2'b00;
  /*# T80:824:49 */
  assign n1038 = n1037 & n1035;
  /*# T80:824:85 */
  assign n1039 = set_busa_to[2:1]; // extract
  /*# T80:824:98 */
  assign n1041 = n1039 == 2'b10;
  /*# T80:824:70 */
  assign n1042 = n1041 & n1038;
  /*# T80:825:63 */
  assign n1043 = xy_state[1]; // extract
  /*# T80:825:67 */
  assign n1045 = {n1043, 2'b11};
  /*# T80:824:33 */
  assign n1046 = n1042 ? n1045 : n1034;
  /*# T80:829:70 */
  assign n1047 = set_busb_to[2:1]; // extract
  /*# T80:829:57 */
  assign n1048 = {alternate, n1047};
  /*# T80:830:43 */
  assign n1049 = ~xy_ind;
  /*# T80:830:62 */
  assign n1051 = xy_state != 2'b00;
  /*# T80:830:49 */
  assign n1052 = n1051 & n1049;
  /*# T80:830:85 */
  assign n1053 = set_busb_to[2:1]; // extract
  /*# T80:830:98 */
  assign n1055 = n1053 == 2'b10;
  /*# T80:830:70 */
  assign n1056 = n1055 & n1052;
  /*# T80:831:63 */
  assign n1057 = xy_state[1]; // extract
  /*# T80:831:67 */
  assign n1059 = {n1057, 2'b11};
  /*# T80:830:33 */
  assign n1060 = n1056 ? n1059 : n1048;
  /*# T80:835:68 */
  assign n1061 = set_addr_to[1:0]; // extract
  /*# T80:835:55 */
  assign n1062 = {alternate, n1061};
  /*# T80:837:50 */
  assign n1063 = jumpxy | ldsphl;
  /*# T80:838:63 */
  assign n1065 = {alternate, 2'b10};
  /*# T80:837:33 */
  assign n1066 = n1063 ? n1065 : n1062;
  /*# T80:840:51 */
  assign n1067 = jumpxy | ldsphl;
  /*# T80:840:81 */
  assign n1069 = xy_state != 2'b00;
  /*# T80:840:68 */
  assign n1070 = n1069 & n1067;
  /*# T80:840:101 */
  assign n1072 = mcycle == 3'b110;
  /*# T80:840:90 */
  assign n1073 = n1070 | n1072;
  /*# T80:841:61 */
  assign n1074 = xy_state[1]; // extract
  /*# T80:841:65 */
  assign n1076 = {n1074, 2'b11};
  /*# T80:840:33 */
  assign n1077 = n1073 ? n1076 : n1066;
  /*# T80:844:49 */
  assign n1078 = save_alu_r & i_djnz;
  /*# T80:844:70 */
  assign n1080 = 1'b1 & n1078;
  /*# T80:845:57 */
  assign n1081 = f_out[6]; // extract
  /*# T80:844:33 */
  assign n1082 = n1080 ? n1081 : incdecz;
  /*# T80:847:44 */
  assign n1084 = tstate == 3'b010;
  /*# T80:847:59 */
  assign n1086 = tstate == 3'b011;
  /*# T80:847:74 */
  assign n1088 = mcycle == 3'b001;
  /*# T80:847:63 */
  assign n1089 = n1088 & n1086;
  /*# T80:847:48 */
  assign n1090 = n1084 | n1089;
  /*# T80:847:97 */
  assign n1091 = incdec_16[2:0]; // extract
  /*# T80:847:110 */
  assign n1093 = n1091 == 3'b100;
  /*# T80:847:84 */
  assign n1094 = n1093 & n1090;
  /*# T80:848:49 */
  assign n1096 = id16 == 16'b0000000000000000;
  /*# T80:848:41 */
  assign n1099 = n1096 ? 1'b0 : 1'b1;
  /*# T80:847:33 */
  assign n1100 = n1094 ? n1099 : n1082;
  /*# T80:862:46 */
  assign n1112 = incdec_16[1:0]; // extract
  /*# T80:862:35 */
  assign n1113 = {alternate, n1112};
  /*# T80:862:72 */
  assign n1115 = tstate == 3'b010;
  /*# T80:863:41 */
  assign n1117 = tstate == 3'b011;
  /*# T80:863:56 */
  assign n1119 = mcycle == 3'b001;
  /*# T80:863:45 */
  assign n1120 = n1119 & n1117;
  /*# T80:863:77 */
  assign n1121 = incdec_16[2]; // extract
  /*# T80:863:64 */
  assign n1122 = n1121 & n1120;
  /*# T80:862:76 */
  assign n1123 = n1115 | n1122;
  /*# T80:863:102 */
  assign n1125 = xy_state == 2'b00;
  /*# T80:863:89 */
  assign n1126 = n1125 & n1123;
  /*# T80:862:59 */
  assign n1127 = n1126 ? n1113 : n1145;
  /*# T80:864:33 */
  assign n1128 = xy_state[1]; // extract
  /*# T80:864:37 */
  assign n1130 = {n1128, 2'b11};
  /*# T80:864:57 */
  assign n1132 = tstate == 3'b010;
  /*# T80:865:41 */
  assign n1134 = tstate == 3'b011;
  /*# T80:865:56 */
  assign n1136 = mcycle == 3'b001;
  /*# T80:865:45 */
  assign n1137 = n1136 & n1134;
  /*# T80:865:77 */
  assign n1138 = incdec_16[2]; // extract
  /*# T80:865:64 */
  assign n1139 = n1138 & n1137;
  /*# T80:864:61 */
  assign n1140 = n1132 | n1139;
  /*# T80:865:102 */
  assign n1141 = incdec_16[1:0]; // extract
  /*# T80:865:115 */
  assign n1143 = n1141 == 2'b10;
  /*# T80:865:89 */
  assign n1144 = n1143 & n1140;
  /*# T80:863:109 */
  assign n1145 = n1144 ? n1130 : n1151;
  /*# T80:867:35 */
  assign n1147 = {alternate, 2'b10};
  /*# T80:867:75 */
  assign n1149 = tstate == 3'b011;
  /*# T80:867:64 */
  assign n1150 = n1149 & exchangedh;
  /*# T80:865:122 */
  assign n1151 = n1150 ? n1147 : n1157;
  /*# T80:868:35 */
  assign n1153 = {alternate, 2'b01};
  /*# T80:868:75 */
  assign n1155 = tstate == 3'b100;
  /*# T80:868:64 */
  assign n1156 = n1155 & exchangedh;
  /*# T80:867:79 */
  assign n1157 = n1156 ? n1153 : regaddra_r;
  /*# T80:874:35 */
  assign n1159 = {alternate, 2'b01};
  /*# T80:874:75 */
  assign n1161 = tstate == 3'b011;
  /*# T80:874:64 */
  assign n1162 = n1161 & exchangedh;
  /*# T80:874:42 */
  assign n1163 = n1162 ? n1159 : regaddrb_r;
  /*# T80:878:33 */
  assign n1165 = regbusa - 16'b0000000000000001;
  /*# T80:878:51 */
  assign n1166 = incdec_16[3]; // extract
  /*# T80:878:37 */
  assign n1167 = n1166 ? n1165 : n1169;
  /*# T80:879:41 */
  assign n1169 = regbusa + 16'b0000000000000001;
  /*# T80:886:28 */
  assign n1173 = tstate == 3'b001;
  /*# T80:886:47 */
  assign n1174 = ~save_alu_r;
  /*# T80:886:32 */
  assign n1175 = n1174 & n1173;
  /*# T80:886:70 */
  assign n1176 = ~auto_wait_t1;
  /*# T80:886:53 */
  assign n1177 = n1176 & n1175;
  /*# T80:887:56 */
  assign n1179 = alu_op_r != 4'b0111;
  /*# T80:887:43 */
  assign n1180 = n1179 & save_alu_r;
  /*# T80:886:77 */
  assign n1181 = n1177 | n1180;
  /*# T80:890:60 */
  assign n1182 = read_to_reg_r[0]; // extract
  /*# T80:890:43 */
  assign n1183 = ~n1182;
  /*# T80:891:56 */
  assign n1184 = read_to_reg_r[0]; // extract
  /*# T80:889:25 */
  assign n1186 = read_to_reg_r == 5'b10000;
  /*# T80:889:38 */
  assign n1188 = read_to_reg_r == 5'b10001;
  /*# T80:889:38 */
  assign n1189 = n1186 | n1188;
  /*# T80:889:48 */
  assign n1191 = read_to_reg_r == 5'b10010;
  /*# T80:889:48 */
  assign n1192 = n1189 | n1191;
  /*# T80:889:58 */
  assign n1194 = read_to_reg_r == 5'b10011;
  /*# T80:889:58 */
  assign n1195 = n1192 | n1194;
  /*# T80:889:68 */
  assign n1197 = read_to_reg_r == 5'b10100;
  /*# T80:889:68 */
  assign n1198 = n1195 | n1197;
  /*# T80:889:78 */
  assign n1200 = read_to_reg_r == 5'b10101;
  /*# T80:889:78 */
  assign n1201 = n1198 | n1200;
  /*# T80:888:25 */
  always @*
    case (n1201)
      1'b1: n1203 = n1183;
      default: n1203 = 1'b0;
    endcase
  /*# T80:888:25 */
  always @*
    case (n1201)
      1'b1: n1205 = n1184;
      default: n1205 = 1'b0;
    endcase
  /*# T80:886:17 */
  assign n1207 = n1181 ? n1203 : 1'b0;
  /*# T80:886:17 */
  assign n1210 = n1181 ? n1205 : 1'b0;
  /*# T80:896:49 */
  assign n1213 = tstate == 3'b011;
  /*# T80:896:63 */
  assign n1215 = tstate == 3'b100;
  /*# T80:896:53 */
  assign n1216 = n1213 | n1215;
  /*# T80:896:37 */
  assign n1217 = n1216 & exchangedh;
  /*# T80:896:17 */
  assign n1219 = n1217 ? 1'b1 : n1207;
  /*# T80:896:17 */
  assign n1221 = n1217 ? 1'b1 : n1210;
  /*# T80:901:29 */
  assign n1222 = incdec_16[2]; // extract
  /*# T80:901:52 */
  assign n1224 = tstate == 3'b010;
  /*# T80:901:56 */
  assign n1225 = wait_n & n1224;
  /*# T80:901:84 */
  assign n1227 = mcycle != 3'b001;
  /*# T80:901:73 */
  assign n1228 = n1227 & n1225;
  /*# T80:901:105 */
  assign n1230 = tstate == 3'b011;
  /*# T80:901:120 */
  assign n1232 = mcycle == 3'b001;
  /*# T80:901:109 */
  assign n1233 = n1232 & n1230;
  /*# T80:901:94 */
  assign n1234 = n1228 | n1233;
  /*# T80:901:39 */
  assign n1235 = n1234 & n1222;
  /*# T80:902:39 */
  assign n1236 = incdec_16[1:0]; // extract
  /*# T80:903:25 */
  assign n1238 = n1236 == 2'b00;
  /*# T80:903:35 */
  assign n1240 = n1236 == 2'b01;
  /*# T80:903:35 */
  assign n1241 = n1238 | n1240;
  /*# T80:903:42 */
  assign n1243 = n1236 == 2'b10;
  /*# T80:903:42 */
  assign n1244 = n1241 | n1243;
  /*# T80:902:25 */
  always @*
    case (n1244)
      1'b1: n1246 = 1'b1;
      default: n1246 = n1219;
    endcase
  /*# T80:902:25 */
  always @*
    case (n1244)
      1'b1: n1248 = 1'b1;
      default: n1248 = n1221;
    endcase
  /*# T80:901:17 */
  assign n1249 = n1235 ? n1246 : n1219;
  /*# T80:901:17 */
  assign n1250 = n1235 ? n1248 : n1221;
  /*# T80:917:48 */
  assign n1255 = tstate == 3'b011;
  /*# T80:917:37 */
  assign n1256 = n1255 & exchangedh;
  /*# T80:918:42 */
  assign n1257 = regbusb[15:8]; // extract
  /*# T80:919:42 */
  assign n1258 = regbusb[7:0]; // extract
  /*# T80:917:17 */
  assign n1259 = n1256 ? n1257 : save_mux;
  /*# T80:917:17 */
  assign n1260 = n1256 ? n1258 : save_mux;
  /*# T80:921:48 */
  assign n1262 = tstate == 3'b100;
  /*# T80:921:37 */
  assign n1263 = n1262 & exchangedh;
  /*# T80:922:44 */
  assign n1264 = regbusa_r[15:8]; // extract
  /*# T80:923:44 */
  assign n1265 = regbusa_r[7:0]; // extract
  /*# T80:921:17 */
  assign n1266 = n1263 ? n1264 : n1259;
  /*# T80:921:17 */
  assign n1267 = n1263 ? n1265 : n1260;
  /*# T80:926:29 */
  assign n1268 = incdec_16[2]; // extract
  /*# T80:926:52 */
  assign n1270 = tstate == 3'b010;
  /*# T80:926:67 */
  assign n1272 = mcycle != 3'b001;
  /*# T80:926:56 */
  assign n1273 = n1272 & n1270;
  /*# T80:926:88 */
  assign n1275 = tstate == 3'b011;
  /*# T80:926:103 */
  assign n1277 = mcycle == 3'b001;
  /*# T80:926:92 */
  assign n1278 = n1277 & n1275;
  /*# T80:926:77 */
  assign n1279 = n1273 | n1278;
  /*# T80:926:39 */
  assign n1280 = n1279 & n1268;
  /*# T80:927:56 */
  assign n1281 = id16[15:8]; // extract
  /*# T80:928:56 */
  assign n1282 = id16[7:0]; // extract
  /*# T80:926:17 */
  assign n1283 = n1280 ? n1281 : n1266;
  /*# T80:926:17 */
  assign n1284 = n1280 ? n1282 : n1267;
  /*# T80:932:9 */
  md17_t80_reg_Brtl regs (
    .clk(clk_n),
    .cen(clken),
    .weh(regweh),
    .wel(regwel),
    .addra(regaddra),
    .addrb(regaddrb),
    .addrc(regaddrc),
    .dih(regdih),
    .dil(regdil),
    .dirset(dirset),
    .dir(n1293),
    .doah(\regs.doah ),
    .doal(\regs.doal ),
    .dobh(\regs.dobh ),
    .dobl(\regs.dobl ),
    .doch(\regs.doch ),
    .docl(\regs.docl ),
    .dor(dor));
  /*# T80:951:36 */
  assign n1293 = dir[207:80]; // extract
  /*# T80:963:33 */
  assign n1298 = set_busb_to == 4'b0111;
  /*# T80:966:55 */
  assign n1299 = set_busb_to[0]; // extract
  /*# T80:967:64 */
  assign n1300 = regbusb[7:0]; // extract
  /*# T80:969:64 */
  assign n1301 = regbusb[15:8]; // extract
  /*# T80:966:41 */
  assign n1302 = n1299 ? n1300 : n1301;
  /*# T80:965:33 */
  assign n1304 = set_busb_to == 4'b0000;
  /*# T80:965:45 */
  assign n1306 = set_busb_to == 4'b0001;
  /*# T80:965:45 */
  assign n1307 = n1304 | n1306;
  /*# T80:965:54 */
  assign n1309 = set_busb_to == 4'b0010;
  /*# T80:965:54 */
  assign n1310 = n1307 | n1309;
  /*# T80:965:63 */
  assign n1312 = set_busb_to == 4'b0011;
  /*# T80:965:63 */
  assign n1313 = n1310 | n1312;
  /*# T80:965:72 */
  assign n1315 = set_busb_to == 4'b0100;
  /*# T80:965:72 */
  assign n1316 = n1313 | n1315;
  /*# T80:965:81 */
  assign n1318 = set_busb_to == 4'b0101;
  /*# T80:965:81 */
  assign n1319 = n1316 | n1318;
  /*# T80:971:33 */
  assign n1321 = set_busb_to == 4'b0110;
  /*# T80:974:68 */
  assign n1322 = sp[7:0]; // extract
  /*# T80:973:33 */
  assign n1324 = set_busb_to == 4'b1000;
  /*# T80:976:68 */
  assign n1325 = sp[15:8]; // extract
  /*# T80:975:33 */
  assign n1327 = set_busb_to == 4'b1001;
  /*# T80:977:33 */
  assign n1329 = set_busb_to == 4'b1010;
  /*# T80:979:33 */
  assign n1331 = set_busb_to == 4'b1011;
  /*# T80:982:68 */
  assign n1332 = pc[7:0]; // extract
  /*# T80:981:33 */
  assign n1334 = set_busb_to == 4'b1100;
  /*# T80:984:68 */
  assign n1335 = pc[15:8]; // extract
  /*# T80:983:33 */
  assign n1337 = set_busb_to == 4'b1101;
  /*# T80:986:47 */
  assign n1339 = ir == 8'b01110001;
  /*# T80:986:55 */
  assign n1340 = out0 & n1339;
  /*# T80:986:41 */
  assign n1343 = n1340 ? 8'b11111111 : 8'b00000000;
  /*# T80:985:33 */
  assign n1345 = set_busb_to == 4'b1110;
  /*# T80:962:33 */
  assign n1346 = {n1345, n1337, n1334, n1331, n1329, n1327, n1324, n1321, n1319, n1298};
  /*# T80:962:33 */
  always @*
    case (n1346)
      10'b1000000000: n1349 = n1343;
      10'b0100000000: n1349 = n1335;
      10'b0010000000: n1349 = n1332;
      10'b0001000000: n1349 = f;
      10'b0000100000: n1349 = 8'b00000001;
      10'b0000010000: n1349 = n1325;
      10'b0000001000: n1349 = n1322;
      10'b0000000100: n1349 = di_reg;
      10'b0000000010: n1349 = n1302;
      10'b0000000001: n1349 = acc;
      default: n1349 = 8'bX;
    endcase
  /*# T80:996:33 */
  assign n1351 = set_busa_to == 4'b0111;
  /*# T80:999:55 */
  assign n1352 = set_busa_to[0]; // extract
  /*# T80:1000:64 */
  assign n1353 = regbusa[7:0]; // extract
  /*# T80:1002:64 */
  assign n1354 = regbusa[15:8]; // extract
  /*# T80:999:41 */
  assign n1355 = n1352 ? n1353 : n1354;
  /*# T80:998:33 */
  assign n1357 = set_busa_to == 4'b0000;
  /*# T80:998:45 */
  assign n1359 = set_busa_to == 4'b0001;
  /*# T80:998:45 */
  assign n1360 = n1357 | n1359;
  /*# T80:998:54 */
  assign n1362 = set_busa_to == 4'b0010;
  /*# T80:998:54 */
  assign n1363 = n1360 | n1362;
  /*# T80:998:63 */
  assign n1365 = set_busa_to == 4'b0011;
  /*# T80:998:63 */
  assign n1366 = n1363 | n1365;
  /*# T80:998:72 */
  assign n1368 = set_busa_to == 4'b0100;
  /*# T80:998:72 */
  assign n1369 = n1366 | n1368;
  /*# T80:998:81 */
  assign n1371 = set_busa_to == 4'b0101;
  /*# T80:998:81 */
  assign n1372 = n1369 | n1371;
  /*# T80:1004:33 */
  assign n1374 = set_busa_to == 4'b0110;
  /*# T80:1007:68 */
  assign n1375 = sp[7:0]; // extract
  /*# T80:1006:33 */
  assign n1377 = set_busa_to == 4'b1000;
  /*# T80:1009:68 */
  assign n1378 = sp[15:8]; // extract
  /*# T80:1008:33 */
  assign n1380 = set_busa_to == 4'b1001;
  /*# T80:1010:33 */
  assign n1382 = set_busa_to == 4'b1010;
  /*# T80:995:33 */
  assign n1383 = {n1382, n1380, n1377, n1374, n1372, n1351};
  /*# T80:995:33 */
  always @*
    case (n1383)
      6'b100000: n1386 = 8'b00000000;
      6'b010000: n1386 = n1378;
      6'b001000: n1386 = n1375;
      6'b000100: n1386 = di_reg;
      6'b000010: n1386 = n1355;
      6'b000001: n1386 = acc;
      default: n1386 = 8'bX;
    endcase
  /*# T80:1015:33 */
  assign n1387 = xybit_undoc ? di_reg : n1349;
  /*# T80:1015:33 */
  assign n1388 = xybit_undoc ? di_reg : n1386;
  /*# T80:1030:28 */
  assign n1396 = ~reset_n;
  /*# T80:1033:35 */
  assign n1398 = ~dirset;
  /*# T80:1033:41 */
  assign n1399 = cen & n1398;
  /*# T80:1034:43 */
  assign n1401 = mcycle == 3'b001;
  /*# T80:1034:64 */
  assign n1403 = tstate == 3'b010;
  /*# T80:1034:69 */
  assign n1404 = wait_n & n1403;
  /*# T80:1034:97 */
  assign n1406 = tstate == 3'b011;
  /*# T80:1034:87 */
  assign n1407 = n1404 | n1406;
  /*# T80:1034:51 */
  assign n1408 = n1407 & n1401;
  /*# T80:1034:33 */
  assign n1411 = n1408 ? 1'b0 : 1'b1;
  /*# T80:1046:19 */
  assign n1417 = ~halt_ff;
  /*# T80:1047:32 */
  assign n1418 = busack & reset_n;
  /*# T80:1047:20 */
  assign n1419 = ~n1418;
  /*# T80:1048:23 */
  assign n1420 = ~intcycle;
  /*# T80:1059:26 */
  always @*
    n1421_oldnmi_n = n1784; // (isignal)
  initial
    n1421_oldnmi_n = 1'bX;
  /*# T80:1061:28 */
  assign n1424 = ~reset_n;
  /*# T80:1080:48 */
  assign n1426 = dir[211]; // extract
  /*# T80:1081:48 */
  assign n1427 = dir[210]; // extract
  /*# T80:1083:42 */
  assign n1428 = ~nmi_n;
  /*# T80:1083:48 */
  assign n1429 = n1421_oldnmi_n & n1428;
  /*# T80:1083:33 */
  assign n1431 = n1429 ? 1'b1 : nmi_s;
  /*# T80:1089:53 */
  assign n1432 = ~busrq_n;
  /*# T80:1095:75 */
  assign n1433 = auto_wait | iorq_i;
  /*# T80:1091:41 */
  assign n1435 = t_res ? 1'b0 : n1433;
  /*# T80:1091:41 */
  assign n1437 = t_res ? 1'b0 : auto_wait_t1;
  /*# T80:1097:68 */
  assign n1438 = ir[4]; // extract
  /*# T80:1097:62 */
  assign n1439 = ~n1438;
  /*# T80:1097:80 */
  assign n1440 = f[2]; // extract
  /*# T80:1097:75 */
  assign n1441 = ~n1440;
  /*# T80:1097:72 */
  assign n1442 = n1439 | n1441;
  /*# T80:1097:57 */
  assign n1443 = i_bt & n1442;
  /*# T80:1098:74 */
  assign n1444 = ir[4]; // extract
  /*# T80:1098:68 */
  assign n1445 = ~n1444;
  /*# T80:1098:82 */
  assign n1446 = f[6]; // extract
  /*# T80:1098:78 */
  assign n1447 = n1445 | n1446;
  /*# T80:1098:99 */
  assign n1448 = f[2]; // extract
  /*# T80:1098:94 */
  assign n1449 = ~n1448;
  /*# T80:1098:91 */
  assign n1450 = n1447 | n1449;
  /*# T80:1098:63 */
  assign n1451 = i_bc & n1450;
  /*# T80:1097:91 */
  assign n1452 = n1443 | n1451;
  /*# T80:1099:75 */
  assign n1453 = ir[4]; // extract
  /*# T80:1099:69 */
  assign n1454 = ~n1453;
  /*# T80:1099:83 */
  assign n1455 = f[6]; // extract
  /*# T80:1099:79 */
  assign n1456 = n1454 | n1455;
  /*# T80:1099:64 */
  assign n1457 = i_btr & n1456;
  /*# T80:1098:110 */
  assign n1458 = n1452 | n1457;
  /*# T80:1100:51 */
  assign n1460 = tstate == 3'b010;
  /*# T80:1101:49 */
  assign n1462 = setei ? 1'b1 : inte_ff1;
  /*# T80:1100:41 */
  assign n1464 = n1467 ? 1'b1 : inte_ff2;
  /*# T80:1105:49 */
  assign n1465 = i_retn ? inte_ff2 : n1462;
  /*# T80:1100:41 */
  assign n1466 = n1460 ? n1465 : inte_ff1;
  /*# T80:1100:41 */
  assign n1467 = setei & n1460;
  /*# T80:1109:51 */
  assign n1469 = tstate == 3'b011;
  /*# T80:1109:41 */
  assign n1471 = n1474 ? 1'b0 : n1466;
  /*# T80:1109:41 */
  assign n1473 = n1475 ? 1'b0 : n1464;
  /*# T80:1109:41 */
  assign n1474 = setdi & n1469;
  /*# T80:1109:41 */
  assign n1475 = setdi & n1469;
  /*# T80:1115:59 */
  assign n1476 = intcycle | nmicycle;
  /*# T80:1115:41 */
  assign n1478 = n1476 ? 1'b0 : halt_ff;
  /*# T80:1118:51 */
  assign n1480 = mcycle == 3'b001;
  /*# T80:1118:70 */
  assign n1482 = tstate == 3'b010;
  /*# T80:1118:59 */
  assign n1483 = n1482 & n1480;
  /*# T80:1118:74 */
  assign n1484 = wait_n & n1483;
  /*# T80:1118:41 */
  assign n1486 = n1484 ? 1'b1 : n1721;
  /*# T80:1121:59 */
  assign n1487 = busack & busreq_s;
  /*# T80:1124:59 */
  assign n1489 = tstate == 3'b010;
  /*# T80:1124:74 */
  assign n1490 = ~wait_n;
  /*# T80:1124:63 */
  assign n1491 = n1490 & n1489;
  /*# T80:1125:49 */
  assign n1493 = n1600 ? 1'b1 : n1478;
  /*# T80:1136:79 */
  assign n1495 = ir == 8'b00110110;
  /*# T80:1136:92 */
  assign n1497 = 1'b1 & n1495;
  /*# T80:1136:73 */
  assign n1499 = n1497 ? 3'b010 : mcycle;
  /*# T80:1139:79 */
  assign n1501 = mcycle == 3'b111;
  /*# T80:1139:88 */
  assign n1505 = n1501 | 1'b0;
  /*# T80:1140:121 */
  assign n1507 = pre_xy_f_m + 3'b001;
  /*# T80:1141:79 */
  assign n1508 = mcycle == mcycles;
  /*# T80:1141:90 */
  assign n1509 = n1508 | no_btr;
  /*# T80:1141:117 */
  assign n1511 = mcycle == 3'b010;
  /*# T80:1141:125 */
  assign n1512 = i_djnz & n1511;
  /*# T80:1141:142 */
  assign n1513 = incdecz & n1512;
  /*# T80:1141:106 */
  assign n1514 = n1509 | n1513;
  /*# T80:1146:99 */
  assign n1516 = prefix == 2'b00;
  /*# T80:1146:88 */
  assign n1517 = n1516 & nmi_s;
  /*# T80:1150:103 */
  assign n1518 = ~int_n;
  /*# T80:1150:94 */
  assign n1519 = n1518 & inte_ff1;
  /*# T80:1150:119 */
  assign n1521 = prefix == 2'b00;
  /*# T80:1150:108 */
  assign n1522 = n1521 & n1519;
  /*# T80:1150:136 */
  assign n1523 = ~setei;
  /*# T80:1150:126 */
  assign n1524 = n1523 & n1522;
  /*# T80:1150:73 */
  assign n1526 = n1524 ? 1'b0 : n1471;
  /*# T80:1150:73 */
  assign n1528 = n1524 ? 1'b0 : n1473;
  /*# T80:1150:73 */
  assign n1531 = n1524 ? 1'b1 : 1'b0;
  /*# T80:1146:73 */
  assign n1533 = n1517 ? 1'b0 : n1526;
  /*# T80:1146:73 */
  assign n1534 = n1517 ? n1473 : n1528;
  /*# T80:1141:65 */
  assign n1536 = n1552 ? 1'b0 : n1431;
  /*# T80:1146:73 */
  assign n1538 = n1517 ? 1'b0 : n1531;
  /*# T80:1146:73 */
  assign n1542 = n1517 ? 1'b1 : 1'b0;
  /*# T80:1156:117 */
  assign n1545 = mcycle + 3'b001;
  /*# T80:1141:65 */
  assign n1547 = n1514 ? 1'b0 : n1486;
  /*# T80:1141:65 */
  assign n1549 = n1514 ? 3'b001 : n1545;
  /*# T80:1141:65 */
  assign n1550 = n1514 ? n1533 : n1471;
  /*# T80:1141:65 */
  assign n1551 = n1514 ? n1534 : n1473;
  /*# T80:1141:65 */
  assign n1552 = n1517 & n1514;
  /*# T80:1141:65 */
  assign n1553 = n1514 ? n1538 : intcycle;
  /*# T80:1141:65 */
  assign n1554 = n1514 ? n1542 : nmicycle;
  /*# T80:1139:65 */
  assign n1555 = n1505 ? n1486 : n1547;
  /*# T80:1139:65 */
  assign n1556 = n1505 ? n1507 : n1549;
  /*# T80:1139:65 */
  assign n1557 = n1505 ? n1471 : n1550;
  /*# T80:1139:65 */
  assign n1558 = n1505 ? n1473 : n1551;
  /*# T80:1139:65 */
  assign n1559 = n1505 ? n1431 : n1536;
  /*# T80:1139:65 */
  assign n1560 = n1505 ? intcycle : n1553;
  /*# T80:1139:65 */
  assign n1561 = n1505 ? nmicycle : n1554;
  /*# T80:1133:65 */
  assign n1562 = nextis_xy_fetch ? n1486 : n1555;
  /*# T80:1133:65 */
  assign n1564 = nextis_xy_fetch ? 3'b110 : n1556;
  /*# T80:1133:65 */
  assign n1565 = nextis_xy_fetch ? n1471 : n1557;
  /*# T80:1133:65 */
  assign n1566 = nextis_xy_fetch ? n1473 : n1558;
  /*# T80:1133:65 */
  assign n1567 = nextis_xy_fetch ? n1431 : n1559;
  /*# T80:1133:65 */
  assign n1568 = nextis_xy_fetch ? n1499 : pre_xy_f_m;
  /*# T80:1133:65 */
  assign n1569 = nextis_xy_fetch ? intcycle : n1560;
  /*# T80:1133:65 */
  assign n1570 = nextis_xy_fetch ? nmicycle : n1561;
  /*# T80:1129:57 */
  assign n1571 = busreq_s ? n1486 : n1562;
  /*# T80:1129:57 */
  assign n1573 = busreq_s ? tstate : 3'b001;
  /*# T80:1129:57 */
  assign n1574 = busreq_s ? mcycle : n1564;
  /*# T80:1129:57 */
  assign n1575 = busreq_s ? n1471 : n1565;
  /*# T80:1129:57 */
  assign n1576 = busreq_s ? n1473 : n1566;
  /*# T80:1129:57 */
  assign n1579 = busreq_s ? 1'b1 : 1'b0;
  /*# T80:1129:57 */
  assign n1580 = busreq_s ? n1431 : n1567;
  /*# T80:1129:57 */
  assign n1581 = busreq_s ? pre_xy_f_m : n1568;
  /*# T80:1129:57 */
  assign n1582 = busreq_s ? intcycle : n1569;
  /*# T80:1129:57 */
  assign n1583 = busreq_s ? nmicycle : n1570;
  /*# T80:1160:94 */
  assign n1584 = ~auto_wait_t2;
  /*# T80:1160:77 */
  assign n1585 = n1584 & auto_wait;
  /*# T80:1161:77 */
  assign n1587 = iorq_i & 1'b1;
  /*# T80:1161:111 */
  assign n1588 = ~auto_wait_t1;
  /*# T80:1161:94 */
  assign n1589 = n1588 & n1587;
  /*# T80:1160:101 */
  assign n1590 = n1585 | n1589;
  /*# T80:1160:101 */
  assign n1591 = ~n1590;
  /*# T80:1162:82 */
  assign n1593 = tstate + 3'b001;
  /*# T80:1160:57 */
  assign n1594 = n1591 ? n1593 : tstate;
  /*# T80:1125:49 */
  assign n1595 = t_res ? n1571 : n1486;
  /*# T80:1125:49 */
  assign n1596 = t_res ? n1573 : n1594;
  /*# T80:1125:49 */
  assign n1597 = t_res ? n1574 : mcycle;
  /*# T80:1125:49 */
  assign n1598 = t_res ? n1575 : n1471;
  /*# T80:1125:49 */
  assign n1599 = t_res ? n1576 : n1473;
  /*# T80:1125:49 */
  assign n1600 = halt & t_res;
  /*# T80:1125:49 */
  assign n1602 = t_res ? n1579 : 1'b0;
  /*# T80:1125:49 */
  assign n1603 = t_res ? n1580 : n1431;
  /*# T80:1125:49 */
  assign n1604 = t_res ? n1581 : pre_xy_f_m;
  /*# T80:1125:49 */
  assign n1605 = t_res ? n1582 : intcycle;
  /*# T80:1125:49 */
  assign n1606 = t_res ? n1583 : nmicycle;
  /*# T80:1124:49 */
  assign n1607 = n1491 ? n1486 : n1595;
  /*# T80:1124:49 */
  assign n1608 = n1491 ? tstate : n1596;
  /*# T80:1124:49 */
  assign n1609 = n1491 ? mcycle : n1597;
  /*# T80:1124:49 */
  assign n1610 = n1491 ? n1471 : n1598;
  /*# T80:1124:49 */
  assign n1611 = n1491 ? n1473 : n1599;
  /*# T80:1124:49 */
  assign n1612 = n1491 ? n1478 : n1493;
  /*# T80:1124:49 */
  assign n1614 = n1491 ? 1'b0 : n1602;
  /*# T80:1124:49 */
  assign n1616 = n1491 ? n1431 : n1603;
  /*# T80:1124:49 */
  assign n1617 = n1491 ? pre_xy_f_m : n1604;
  /*# T80:1124:49 */
  assign n1618 = n1491 ? intcycle : n1605;
  /*# T80:1124:49 */
  assign n1619 = n1491 ? nmicycle : n1606;
  /*# T80:1121:41 */
  assign n1620 = n1487 ? n1486 : n1607;
  /*# T80:1121:41 */
  assign n1621 = n1487 ? tstate : n1608;
  /*# T80:1121:41 */
  assign n1622 = n1487 ? mcycle : n1609;
  /*# T80:1121:41 */
  assign n1623 = n1487 ? n1471 : n1610;
  /*# T80:1121:41 */
  assign n1624 = n1487 ? n1473 : n1611;
  /*# T80:1121:41 */
  assign n1625 = n1487 ? n1478 : n1612;
  /*# T80:1121:41 */
  assign n1626 = n1487 ? busack : n1614;
  /*# T80:1121:41 */
  assign n1627 = n1487 ? n1431 : n1616;
  /*# T80:1121:41 */
  assign n1628 = n1487 ? pre_xy_f_m : n1617;
  /*# T80:1121:41 */
  assign n1629 = n1487 ? intcycle : n1618;
  /*# T80:1121:41 */
  assign n1630 = n1487 ? nmicycle : n1619;
  /*# T80:1166:51 */
  assign n1632 = tstate == 3'b000;
  /*# T80:1166:41 */
  assign n1634 = n1632 ? 1'b0 : n1620;
  /*# T80:1088:33 */
  assign n1635 = cen ? n1634 : n1721;
  /*# T80:1088:33 */
  assign n1636 = cen ? n1621 : tstate;
  /*# T80:1088:33 */
  assign n1637 = cen ? n1622 : mcycle;
  /*# T80:1088:33 */
  assign n1638 = cen ? n1623 : inte_ff1;
  /*# T80:1088:33 */
  assign n1639 = cen ? n1624 : inte_ff2;
  /*# T80:1088:33 */
  assign n1640 = cen ? n1625 : halt_ff;
  /*# T80:1088:33 */
  assign n1641 = cen ? n1432 : busreq_s;
  /*# T80:1088:33 */
  assign n1642 = cen ? n1626 : busack;
  /*# T80:1088:33 */
  assign n1643 = cen ? n1627 : n1431;
  /*# T80:1088:33 */
  assign n1644 = cen ? n1628 : pre_xy_f_m;
  /*# T80:1088:33 */
  assign n1645 = cen ? n1458 : no_btr;
  /*# T80:1088:33 */
  assign n1646 = cen ? n1435 : auto_wait_t1;
  /*# T80:1088:33 */
  assign n1647 = cen ? n1437 : auto_wait_t2;
  /*# T80:1088:33 */
  assign n1648 = cen ? n1629 : intcycle;
  /*# T80:1088:33 */
  assign n1649 = cen ? n1630 : nmicycle;
  /*# T80:1079:25 */
  assign n1650 = dirset ? n1721 : n1635;
  /*# T80:1079:25 */
  assign n1651 = dirset ? tstate : n1636;
  /*# T80:1079:25 */
  assign n1652 = dirset ? mcycle : n1637;
  /*# T80:1079:25 */
  assign n1653 = dirset ? n1427 : n1638;
  /*# T80:1079:25 */
  assign n1654 = dirset ? n1426 : n1639;
  /*# T80:1079:25 */
  assign n1655 = dirset ? halt_ff : n1640;
  /*# T80:1079:25 */
  assign n1656 = dirset ? busreq_s : n1641;
  /*# T80:1079:25 */
  assign n1657 = dirset ? busack : n1642;
  /*# T80:1079:25 */
  assign n1658 = dirset ? nmi_s : n1643;
  /*# T80:1079:25 */
  assign n1659 = dirset ? pre_xy_f_m : n1644;
  /*# T80:1079:25 */
  assign n1660 = dirset ? no_btr : n1645;
  /*# T80:1079:25 */
  assign n1661 = dirset ? auto_wait_t1 : n1646;
  /*# T80:1079:25 */
  assign n1662 = dirset ? auto_wait_t2 : n1647;
  /*# T80:1079:25 */
  assign n1663 = dirset ? intcycle : n1648;
  /*# T80:1079:25 */
  assign n1664 = dirset ? nmicycle : n1649;
  /*# T80:1079:25 */
  assign n1665 = dirset ? n1421_oldnmi_n : nmi_n;
  /*# T80:1174:57 */
  assign n1714 = mcycle == 3'b001;
  /*# T80:1174:46 */
  assign n1715 = n1714 & intcycle;
  /*# T80:1174:26 */
  assign n1716 = n1715 ? 1'b1 : 1'b0;
  /*# T80:147:16 */
  assign n1718 = {\regs.doah , \regs.doal };
  /*# T80:148:16 */
  assign n1719 = {\regs.dobh , \regs.dobl };
  /*# T80:149:16 */
  assign n1720 = {\regs.doch , \regs.docl };
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1721 <= 1'b1;
    else
      n1721 <= n1650;
  /*# T80:1032:17 */
  assign n1722 = n1399 ? n1411 : n1723;
  /*# T80:1032:17 */
  always @(posedge clk_n or posedge n1396)
    if (n1396)
      n1723 <= 1'b1;
    else
      n1723 <= n1722;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1724 <= 16'b0000000000000000;
    else
      n1724 <= n919;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1725 <= 8'b00000000;
    else
      n1725 <= n920;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1726 <= 8'b11111111;
    else
      n1726 <= n921;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1727 <= 8'b11111111;
    else
      n1727 <= n922;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1728 <= 8'b11111111;
    else
      n1728 <= n923;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1729 <= 8'b11111111;
    else
      n1729 <= n924;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1730 <= 8'b00000000;
    else
      n1730 <= n925;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1731 <= 8'b00000000;
    else
      n1731 <= n926;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1732 <= 16'b1111111111111111;
    else
      n1732 <= n927;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1733 <= 16'b0000000000000000;
    else
      n1733 <= n928;
  /*# T80:820:17 */
  assign n1734 = clken ? n1046 : regaddra_r;
  /*# T80:820:17 */
  always @(posedge clk_n)
    n1735 <= n1734;
  /*# T80:820:17 */
  assign n1736 = clken ? n1060 : regaddrb_r;
  /*# T80:820:17 */
  always @(posedge clk_n)
    n1737 <= n1736;
  /*# T80:820:17 */
  assign n1738 = clken ? n1077 : regaddrc;
  /*# T80:820:17 */
  always @(posedge clk_n)
    n1739 <= n1738;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1740 <= 1'b0;
    else
      n1740 <= n929;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1741 <= 16'b0000000000000000;
    else
      n1741 <= n930;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1742 <= 8'b00000000;
    else
      n1742 <= n931;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1743 <= 2'b00;
    else
      n1743 <= n932;
  /*# T80:820:17 */
  assign n1744 = clken ? regbusa : regbusa_r;
  /*# T80:820:17 */
  always @(posedge clk_n)
    n1745 <= n1744;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1746 <= 3'b000;
    else
      n1746 <= n1651;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1747 <= 3'b001;
    else
      n1747 <= n1652;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1748 <= 1'b0;
    else
      n1748 <= n1653;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1749 <= 1'b0;
    else
      n1749 <= n1654;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1750 <= 1'b0;
    else
      n1750 <= n1655;
  /*# T80:173:16 */
  assign n1751 = ~n1424;
  /*# T80:1077:17 */
  assign n1752 = n1751 ? n1656 : busreq_s;
  /*# T80:1077:17 */
  always @(posedge clk_n)
    n1753 <= n1752;
  initial
    n1753 = 1'b0;
  /*# T80:174:16 */
  assign n1754 = ~n1424;
  /*# T80:1077:17 */
  assign n1755 = n1754 ? n1657 : busack;
  /*# T80:1077:17 */
  always @(posedge clk_n)
    n1756 <= n1755;
  initial
    n1756 = 1'b0;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1757 <= 1'b0;
    else
      n1757 <= n1658;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1758 <= 2'b00;
    else
      n1758 <= n933;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1759 <= 2'b00;
    else
      n1759 <= n934;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1760 <= 3'b000;
    else
      n1760 <= n1659;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1761 <= 1'b0;
    else
      n1761 <= n935;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1762 <= 1'b0;
    else
      n1762 <= n1660;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1763 <= 1'b0;
    else
      n1763 <= n936;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1764 <= 1'b0;
    else
      n1764 <= n1661;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1765 <= 1'b0;
    else
      n1765 <= n1662;
  /*# T80:820:17 */
  assign n1766 = clken ? n1100 : incdecz;
  /*# T80:820:17 */
  always @(posedge clk_n)
    n1767 <= n1766;
  /*# T80:960:17 */
  assign n1768 = clken ? n1387 : busb;
  /*# T80:960:17 */
  always @(posedge clk_n)
    n1769 <= n1768;
  /*# T80:960:17 */
  assign n1770 = clken ? n1388 : busa;
  /*# T80:960:17 */
  always @(posedge clk_n)
    n1771 <= n1770;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1772 <= 5'b00000;
    else
      n1772 <= n937;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1773 <= 1'b0;
    else
      n1773 <= n938;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1774 <= 1'b0;
    else
      n1774 <= n939;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1775 <= 4'b0000;
    else
      n1775 <= n940;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1776 <= 1'b0;
    else
      n1776 <= n941;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1777 <= 1'b0;
    else
      n1777 <= n942;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1778 <= 3'b000;
    else
      n1778 <= n943;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1779 <= 1'b0;
    else
      n1779 <= n1663;
  /*# T80:1077:17 */
  always @(posedge clk_n or posedge n1424)
    if (n1424)
      n1780 <= 1'b0;
    else
      n1780 <= n1664;
  /*# T80:405:17 */
  always @(posedge clk_n or posedge n260)
    if (n260)
      n1781 <= 1'b0;
    else
      n1781 <= n944;
  /*# T80:1059:26 */
  assign n1782 = ~n1424;
  /*# T80:1077:17 */
  assign n1783 = n1782 ? n1665 : n1421_oldnmi_n;
  /*# T80:1077:17 */
  always @(posedge clk_n)
    n1784 <= n1783;
endmodule

module md17_t80s_core
  (input  RESET_n,
   input  CLK,
   input  CEN,
   input  WAIT_n,
   input  INT_n,
   input  NMI_n,
   input  BUSRQ_n,
   output M1_n,
   output MREQ_n,
   output IORQ_n,
   output RD_n,
   output WR_n,
   output RFSH_n,
   output HALT_n,
   output BUSAK_n,
   input  OUT0,
   output [15:0] A,
   input  [7:0] DI,
   output [7:0] DO);
  wire intcycle_n;
  wire noread;
  wire write;
  wire iorq;
  wire [7:0] di_reg;
  wire [2:0] mcycle;
  wire [2:0] tstate;
  wire \u0.m1_n ;
  wire \u0.rfsh_n ;
  wire \u0.halt_n ;
  wire \u0.busak_n ;
  wire [15:0] \u0.a ;
  wire \u0.inte ;
  wire \u0.stop ;
  localparam n22 = 1'b0;
  localparam [211:0] n23 = 212'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  wire n26;
  wire n29;
  wire n31;
  wire n33;
  wire n34;
  wire n35;
  wire n36;
  wire n37;
  wire n38;
  wire n40;
  wire n42;
  wire n44;
  wire n46;
  wire n48;
  wire n50;
  wire n52;
  wire n53;
  wire n54;
  wire n55;
  wire n56;
  wire n57;
  wire n58;
  wire n59;
  wire n60;
  wire n62;
  wire n64;
  wire n67;
  wire n69;
  wire n71;
  wire n72;
  wire n73;
  wire n74;
  wire n75;
  wire n76;
  wire n77;
  wire n78;
  wire n81;
  wire n82;
  wire n84;
  wire n86;
  wire n89;
  wire n92;
  wire n93;
  wire n99;
  wire n116;
  reg n117;
  wire n118;
  reg n119;
  wire n120;
  reg n121;
  wire n122;
  reg n123;
  wire [7:0] n124;
  reg [7:0] n125;
  wire [7:0] n7626;
  wire [211:0] n7627;
  assign M1_n = \u0.m1_n ; //(module output)
  assign MREQ_n = n117; //(module output)
  assign IORQ_n = n119; //(module output)
  assign RD_n = n121; //(module output)
  assign WR_n = n123; //(module output)
  assign RFSH_n = \u0.rfsh_n ; //(module output)
  assign HALT_n = \u0.halt_n ; //(module output)
  assign BUSAK_n = \u0.busak_n ; //(module output)
  assign A = \u0.a ; //(module output)
  assign DO = n7626; //(module output)
  /*# md17_T80s:108:16 */
  assign di_reg = n125; // (signal)
  /*# md17_T80s:114:9 */
  md17_t80_Brtl_0_1_0_1_2_3_4_5_6_7 u0 (
    .reset_n(RESET_n),
    .clk_n(CLK),
    .cen(CEN),
    .wait_n(WAIT_n),
    .int_n(INT_n),
    .nmi_n(NMI_n),
    .busrq_n(BUSRQ_n),
    .dinst(DI),
    .di(di_reg),
    .out0(OUT0),
    .dirset(1'b0),
    .dir(212'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000),
    .m1_n(\u0.m1_n ),
    .iorq(iorq),
    .noread(noread),
    .write(write),
    .rfsh_n(\u0.rfsh_n ),
    .halt_n(\u0.halt_n ),
    .busak_n(\u0.busak_n ),
    .a(\u0.a ),
    .z80_data_out (n7626),
    .mc(mcycle),
    .ts(tstate),
    .intcycle_n(intcycle_n),
    .inte(),
    .stop(),
    .\reg (n7627));
  /*# md17_T80s:145:28 */
  assign n26 = ~RESET_n;
  /*# md17_T80s:157:43 */
  assign n29 = mcycle == 3'b001;
  /*# md17_T80s:158:51 */
  assign n31 = tstate == 3'b001;
  /*# md17_T80s:158:66 */
  assign n33 = tstate == 3'b010;
  /*# md17_T80s:158:81 */
  assign n34 = ~WAIT_n;
  /*# md17_T80s:158:70 */
  assign n35 = n34 & n33;
  /*# md17_T80s:158:55 */
  assign n36 = n31 | n35;
  /*# md17_T80s:159:57 */
  assign n37 = ~intcycle_n;
  /*# md17_T80s:160:59 */
  assign n38 = ~intcycle_n;
  /*# md17_T80s:158:41 */
  assign n40 = n36 ? n38 : 1'b1;
  /*# md17_T80s:158:41 */
  assign n42 = n36 ? intcycle_n : 1'b1;
  /*# md17_T80s:158:41 */
  assign n44 = n36 ? n37 : 1'b1;
  /*# md17_T80s:163:51 */
  assign n46 = tstate == 3'b011;
  /*# md17_T80s:163:41 */
  assign n48 = n46 ? 1'b0 : n40;
  /*# md17_T80s:167:52 */
  assign n50 = tstate == 3'b001;
  /*# md17_T80s:167:67 */
  assign n52 = tstate == 3'b010;
  /*# md17_T80s:167:82 */
  assign n53 = ~WAIT_n;
  /*# md17_T80s:167:71 */
  assign n54 = n53 & n52;
  /*# md17_T80s:167:56 */
  assign n55 = n50 | n54;
  /*# md17_T80s:167:101 */
  assign n56 = ~noread;
  /*# md17_T80s:167:90 */
  assign n57 = n56 & n55;
  /*# md17_T80s:167:117 */
  assign n58 = ~write;
  /*# md17_T80s:167:107 */
  assign n59 = n58 & n57;
  /*# md17_T80s:169:59 */
  assign n60 = ~iorq;
  /*# md17_T80s:167:41 */
  assign n62 = n59 ? iorq : 1'b1;
  /*# md17_T80s:167:41 */
  assign n64 = n59 ? n60 : 1'b1;
  /*# md17_T80s:167:41 */
  assign n67 = n59 ? 1'b0 : 1'b1;
  /*# md17_T80s:179:60 */
  assign n69 = tstate == 3'b001;
  /*# md17_T80s:179:75 */
  assign n71 = tstate == 3'b010;
  /*# md17_T80s:179:90 */
  assign n72 = ~WAIT_n;
  /*# md17_T80s:179:79 */
  assign n73 = n72 & n71;
  /*# md17_T80s:179:64 */
  assign n74 = n69 | n73;
  /*# md17_T80s:179:98 */
  assign n75 = write & n74;
  /*# md17_T80s:181:67 */
  assign n76 = ~iorq;
  /*# md17_T80s:179:49 */
  assign n77 = n75 ? iorq : n62;
  /*# md17_T80s:179:49 */
  assign n78 = n75 ? n76 : n64;
  /*# md17_T80s:179:49 */
  assign n81 = n75 ? 1'b0 : 1'b1;
  /*# md17_T80s:157:33 */
  assign n82 = n29 ? n48 : n77;
  /*# md17_T80s:157:33 */
  assign n84 = n29 ? n42 : n78;
  /*# md17_T80s:157:33 */
  assign n86 = n29 ? n44 : n67;
  /*# md17_T80s:157:33 */
  assign n89 = n29 ? 1'b1 : n81;
  /*# md17_T80s:186:43 */
  assign n92 = tstate == 3'b010;
  /*# md17_T80s:186:47 */
  assign n93 = WAIT_n & n92;
  /*# md17_T80s:152:25 */
  assign n99 = n93 & CEN;
  /*# md17_T80s:151:17 */
  assign n116 = CEN ? n82 : n117;
  /*# md17_T80s:151:17 */
  always @(posedge CLK or posedge n26)
    if (n26)
      n117 <= 1'b1;
    else
      n117 <= n116;
  /*# md17_T80s:151:17 */
  assign n118 = CEN ? n84 : n119;
  /*# md17_T80s:151:17 */
  always @(posedge CLK or posedge n26)
    if (n26)
      n119 <= 1'b1;
    else
      n119 <= n118;
  /*# md17_T80s:151:17 */
  assign n120 = CEN ? n86 : n121;
  /*# md17_T80s:151:17 */
  always @(posedge CLK or posedge n26)
    if (n26)
      n121 <= 1'b1;
    else
      n121 <= n120;
  /*# md17_T80s:151:17 */
  assign n122 = CEN ? n89 : n123;
  /*# md17_T80s:151:17 */
  always @(posedge CLK or posedge n26)
    if (n26)
      n123 <= 1'b1;
    else
      n123 <= n122;
  /*# md17_T80s:151:17 */
  assign n124 = n99 ? DI : di_reg;
  /*# md17_T80s:151:17 */
  always @(posedge CLK or posedge n26)
    if (n26)
      n125 <= 8'b00000000;
    else
      n125 <= n124;
endmodule

