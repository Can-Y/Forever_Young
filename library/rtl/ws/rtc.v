// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_rtc
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  hasrtc,
   input  rtc_timestampnew,
   input  [31:0] rtc_timestampin,
   input  [31:0] rtc_timestampsaved,
   input  [41:0] rtc_savedtimein,
   input  rtc_saveloaded,
   output [31:0] rtc_timestampout,
   output [41:0] rtc_savedtimeout,
   input  sleep_savestate,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rden,
   input  regbus_rst,
   output [7:0] regbus_dout);
  wire [7:0] rtc_command;
  wire [7:0] rtc_read;
  wire rtc_command_written;
  wire [15:0] reg_wired_or;
  wire [2:0] index;
  wire regbus_wren_1;
  wire regbus_rden_1;
  wire rtc_timestampnew_1;
  wire rtc_change;
  wire rtc_saveloaded_1;
  wire [31:0] rtc_timestamp;
  wire [31:0] diffseconds;
  wire [25:0] secondcount;
  wire [7:0] tm_year;
  wire [4:0] tm_mon;
  wire [5:0] tm_mday;
  wire [2:0] tm_wday;
  wire [5:0] tm_hour;
  wire [6:0] tm_min;
  wire [6:0] tm_sec;
  wire [7:0] buf_tm_year;
  wire [4:0] buf_tm_mon;
  wire [5:0] buf_tm_mday;
  wire [2:0] buf_tm_wday;
  wire [5:0] buf_tm_hour;
  wire [6:0] buf_tm_min;
  wire [6:0] buf_tm_sec;
  wire [7:0] gh_ireg_rtc_command__bus_dout ;
  wire [7:0] gh_ireg_rtc_command__dout ;
  localparam [7:0] n17497 = 8'b10000000;
  wire [7:0] gh_ireg_rtc_write__bus_dout ;
  wire [7:0] gh_ireg_rtc_write__dout ;
  wire gh_ireg_rtc_write__written ;
  wire [7:0] n17503;
  wire [7:0] n17504;
  wire [7:0] n17505;
  wire n17510;
  wire [31:0] n17518;
  wire [31:0] n17520;
  wire [25:0] n17521;
  wire n17522;
  wire n17523;
  wire n17524;
  wire [31:0] n17525;
  wire [31:0] n17526;
  wire [7:0] n17527;
  wire [4:0] n17528;
  wire [5:0] n17529;
  wire [2:0] n17530;
  wire [5:0] n17531;
  wire [6:0] n17532;
  wire [6:0] n17533;
  wire [3:0] n17534;
  wire [30:0] n17535;
  wire n17537;
  wire n17541;
  wire [3:0] n17542;
  wire [3:0] n17543;
  wire [3:0] n17544;
  wire [30:0] n17545;
  wire n17547;
  wire [3:0] n17549;
  wire [3:0] n17551;
  wire n17553;
  wire [7:0] n17554;
  wire [3:0] n17555;
  wire [7:0] n17556;
  wire [7:0] n17557;
  wire [30:0] n17558;
  wire n17560;
  wire [3:0] n17561;
  wire [3:0] n17563;
  wire n17565;
  wire [3:0] n17566;
  wire [3:0] n17567;
  wire [3:0] n17568;
  wire [4:0] n17570;
  wire [3:0] n17571;
  wire [30:0] n17572;
  wire n17574;
  wire n17578;
  wire [4:0] n17579;
  wire [4:0] n17580;
  wire [30:0] n17581;
  wire n17583;
  wire [3:0] n17584;
  wire [3:0] n17586;
  wire n17588;
  wire [3:0] n17589;
  wire [3:0] n17590;
  wire [5:0] n17592;
  wire n17594;
  wire [30:0] n17595;
  wire n17597;
  wire [3:0] n17598;
  wire [3:0] n17600;
  wire n17602;
  wire [3:0] n17603;
  wire [3:0] n17604;
  wire [5:0] n17606;
  wire n17608;
  wire [30:0] n17609;
  wire n17611;
  wire [3:0] n17612;
  wire [3:0] n17614;
  wire n17616;
  wire [3:0] n17617;
  wire [3:0] n17618;
  wire [5:0] n17620;
  wire n17622;
  wire [30:0] n17623;
  wire n17625;
  wire [3:0] n17626;
  wire [3:0] n17628;
  wire n17630;
  wire [3:0] n17631;
  wire [3:0] n17632;
  wire [5:0] n17634;
  wire n17636;
  wire [30:0] n17637;
  wire n17639;
  wire [3:0] n17640;
  wire [3:0] n17642;
  wire n17644;
  wire [3:0] n17645;
  wire [3:0] n17646;
  wire [5:0] n17648;
  wire n17650;
  wire [30:0] n17651;
  wire n17653;
  wire [3:0] n17654;
  wire [3:0] n17656;
  wire n17658;
  wire [3:0] n17659;
  wire [3:0] n17660;
  wire [5:0] n17662;
  wire n17664;
  wire [30:0] n17665;
  wire n17667;
  wire [3:0] n17668;
  wire [3:0] n17670;
  wire n17672;
  wire [3:0] n17673;
  wire [3:0] n17674;
  wire [5:0] n17676;
  wire n17678;
  wire [30:0] n17679;
  wire n17681;
  wire [3:0] n17682;
  wire [3:0] n17684;
  wire n17686;
  wire [3:0] n17687;
  wire [3:0] n17688;
  wire [5:0] n17690;
  wire n17692;
  wire [30:0] n17693;
  wire n17695;
  wire [3:0] n17696;
  wire [3:0] n17698;
  wire n17700;
  wire [3:0] n17701;
  wire [3:0] n17702;
  wire [5:0] n17704;
  wire n17706;
  wire [30:0] n17707;
  wire n17709;
  wire [3:0] n17710;
  wire [3:0] n17712;
  wire n17714;
  wire [3:0] n17715;
  wire [3:0] n17716;
  wire [5:0] n17718;
  wire n17720;
  wire [30:0] n17721;
  wire n17723;
  wire [3:0] n17724;
  wire [3:0] n17726;
  wire n17728;
  wire [3:0] n17729;
  wire [3:0] n17730;
  wire [5:0] n17732;
  wire n17734;
  wire [30:0] n17735;
  wire n17737;
  wire [3:0] n17738;
  wire [3:0] n17740;
  wire n17742;
  wire [3:0] n17743;
  wire [3:0] n17744;
  wire [5:0] n17746;
  wire n17748;
  wire [11:0] n17749;
  reg n17750;
  wire [3:0] n17751;
  reg [3:0] n17752;
  wire n17753;
  reg [5:0] n17754;
  wire [3:0] n17755;
  wire [30:0] n17756;
  wire n17758;
  wire [1:0] n17760;
  wire [1:0] n17762;
  wire n17764;
  wire [5:0] n17765;
  wire [5:0] n17766;
  wire [30:0] n17767;
  wire n17769;
  wire n17771;
  wire [2:0] n17773;
  wire [30:0] n17774;
  wire n17776;
  wire [2:0] n17778;
  wire [3:0] n17779;
  wire [3:0] n17781;
  wire n17783;
  wire [3:0] n17784;
  wire [3:0] n17785;
  wire [1:0] n17786;
  wire [2:0] n17787;
  wire [5:0] n17789;
  wire [3:0] n17790;
  wire [30:0] n17791;
  wire n17793;
  wire [1:0] n17795;
  wire [1:0] n17797;
  wire n17799;
  wire [5:0] n17800;
  wire [5:0] n17801;
  wire [2:0] n17802;
  wire [30:0] n17803;
  wire n17805;
  wire [3:0] n17807;
  wire [3:0] n17809;
  wire n17811;
  wire [3:0] n17812;
  wire [3:0] n17813;
  wire [1:0] n17814;
  wire [2:0] n17815;
  wire [2:0] n17816;
  wire [3:0] n17817;
  wire [30:0] n17818;
  wire n17820;
  wire [2:0] n17822;
  wire [2:0] n17824;
  wire n17826;
  wire [6:0] n17827;
  wire [3:0] n17828;
  wire [6:0] n17829;
  wire [6:0] n17830;
  wire [2:0] n17831;
  wire [30:0] n17832;
  wire n17834;
  wire [3:0] n17836;
  wire [3:0] n17838;
  wire n17840;
  wire [3:0] n17841;
  wire [3:0] n17842;
  wire [2:0] n17843;
  wire [2:0] n17844;
  wire [2:0] n17845;
  wire [3:0] n17846;
  wire [30:0] n17847;
  wire n17849;
  wire [2:0] n17851;
  wire [2:0] n17853;
  wire n17855;
  wire [6:0] n17856;
  wire [3:0] n17857;
  wire [6:0] n17858;
  wire [6:0] n17859;
  wire [31:0] n17860;
  wire n17862;
  wire [31:0] n17864;
  wire [3:0] n17865;
  wire [3:0] n17867;
  wire n17869;
  wire n17870;
  wire n17871;
  wire [31:0] n17873;
  wire [3:0] n17874;
  wire [3:0] n17876;
  wire n17878;
  wire [31:0] n17879;
  wire [3:0] n17880;
  wire [3:0] n17881;
  wire n17883;
  wire [31:0] n17884;
  wire [31:0] n17885;
  wire [25:0] n17887;
  wire [3:0] n17888;
  wire [2:0] n17889;
  wire n17891;
  wire [31:0] n17893;
  wire [31:0] n17894;
  wire [25:0] n17895;
  wire [7:0] n17896;
  wire [7:0] n17897;
  wire [4:0] n17898;
  wire [4:0] n17899;
  wire [5:0] n17900;
  wire [5:0] n17901;
  wire [2:0] n17902;
  wire [5:0] n17903;
  wire [5:0] n17904;
  wire [6:0] n17905;
  wire [6:0] n17906;
  wire [6:0] n17907;
  wire [6:0] n17908;
  wire n17909;
  wire [31:0] n17910;
  wire n17911;
  wire n17913;
  wire n17931;
  wire n17933;
  wire n17934;
  wire n17936;
  wire n17937;
  wire n17939;
  wire n17940;
  wire n17943;
  wire n17945;
  wire n17947;
  wire n17949;
  wire n17951;
  wire n17953;
  wire n17955;
  wire n17957;
  wire n17959;
  wire [7:0] n17961;
  wire n17962;
  wire [2:0] n17963;
  wire n17964;
  wire [25:0] n17965;
  wire n17966;
  wire [7:0] n17967;
  wire n17968;
  wire [4:0] n17969;
  wire n17970;
  wire [5:0] n17971;
  wire n17972;
  wire [2:0] n17973;
  wire n17974;
  wire [5:0] n17975;
  wire n17976;
  wire [6:0] n17977;
  wire n17978;
  wire [6:0] n17979;
  wire [30:0] n17980;
  wire [31:0] n17981;
  wire n17983;
  wire n17985;
  wire n17986;
  wire n17987;
  wire n17988;
  wire n17989;
  wire n17990;
  wire n17992;
  wire [4:0] n17993;
  wire n17995;
  wire [5:0] n17996;
  wire n17998;
  wire [2:0] n17999;
  wire n18001;
  wire [5:0] n18002;
  wire n18004;
  wire [6:0] n18005;
  wire n18007;
  wire [6:0] n18008;
  wire n18010;
  wire [6:0] n18011;
  reg [7:0] n18012;
  reg [4:0] n18013;
  reg [5:0] n18014;
  reg [2:0] n18015;
  reg [5:0] n18016;
  reg [6:0] n18017;
  reg [6:0] n18018;
  wire [31:0] n18019;
  wire n18021;
  wire [31:0] n18022;
  wire [31:0] n18024;
  wire [2:0] n18025;
  wire [7:0] n18027;
  wire [7:0] n18029;
  wire n18030;
  wire [2:0] n18031;
  wire n18040;
  wire n18041;
  wire n18042;
  wire n18043;
  wire n18044;
  wire n18045;
  wire [31:0] n18046;
  wire n18048;
  wire [31:0] n18049;
  wire [31:0] n18051;
  wire [2:0] n18052;
  wire [7:0] n18054;
  wire [7:0] n18056;
  wire n18057;
  wire [2:0] n18058;
  wire [7:0] n18059;
  wire [2:0] n18060;
  wire n18061;
  wire [7:0] n18062;
  wire n18063;
  wire [4:0] n18064;
  wire n18065;
  wire [5:0] n18066;
  wire n18067;
  wire [2:0] n18068;
  wire n18069;
  wire [5:0] n18070;
  wire n18071;
  wire [6:0] n18072;
  wire n18073;
  wire [6:0] n18074;
  wire n18076;
  wire n18078;
  wire n18080;
  wire n18082;
  wire n18084;
  wire n18086;
  wire n18088;
  wire n18090;
  wire [6:0] n18091;
  wire [2:0] n18092;
  wire [2:0] n18093;
  wire [2:0] n18094;
  wire [2:0] n18095;
  wire [2:0] n18096;
  wire [2:0] n18097;
  reg [2:0] n18099;
  wire [1:0] n18100;
  wire [1:0] n18101;
  wire [1:0] n18102;
  wire [1:0] n18103;
  wire [1:0] n18104;
  wire [1:0] n18105;
  reg [1:0] n18107;
  wire n18108;
  wire n18109;
  wire n18110;
  wire n18111;
  wire n18112;
  reg n18114;
  wire n18115;
  wire n18116;
  wire n18117;
  reg n18119;
  wire n18120;
  reg n18122;
  wire [7:0] n18123;
  wire [7:0] n18125;
  wire [7:0] n18128;
  wire [7:0] n18130;
  wire [2:0] n18132;
  wire n18133;
  wire n18134;
  wire [25:0] n18135;
  wire [7:0] n18136;
  wire [4:0] n18137;
  wire [5:0] n18138;
  wire [2:0] n18139;
  wire [5:0] n18140;
  wire [6:0] n18141;
  wire [6:0] n18142;
  wire n18161;
  wire n18163;
  wire n18165;
  wire n18167;
  wire n18169;
  wire n18171;
  wire n18173;
  wire [15:0] n18226;
  wire [41:0] n18227;
  wire [7:0] n18228;
  reg [7:0] n18229;
  wire [7:0] n18230;
  reg [7:0] n18231;
  wire [2:0] n18232;
  reg [2:0] n18233;
  wire n18234;
  reg n18235;
  wire n18236;
  reg n18237;
  wire n18238;
  reg n18239;
  wire n18240;
  reg n18241;
  wire n18242;
  reg n18243;
  wire [31:0] n18244;
  reg [31:0] n18245;
  wire [31:0] n18246;
  reg [31:0] n18247;
  wire [25:0] n18248;
  reg [25:0] n18249;
  wire [7:0] n18250;
  reg [7:0] n18251;
  wire [4:0] n18252;
  reg [4:0] n18253;
  wire [5:0] n18254;
  reg [5:0] n18255;
  wire [2:0] n18256;
  reg [2:0] n18257;
  wire [5:0] n18258;
  reg [5:0] n18259;
  wire [6:0] n18260;
  reg [6:0] n18261;
  wire [6:0] n18262;
  reg [6:0] n18263;
  wire [7:0] n18264;
  reg [7:0] n18265;
  wire [4:0] n18266;
  reg [4:0] n18267;
  wire [5:0] n18268;
  reg [5:0] n18269;
  wire [2:0] n18270;
  reg [2:0] n18271;
  wire [5:0] n18272;
  reg [5:0] n18273;
  wire [6:0] n18274;
  reg [6:0] n18275;
  wire [6:0] n18276;
  reg [6:0] n18277;
  assign rtc_timestampout = rtc_timestamp;
  assign rtc_savedtimeout = n18227;
  assign regbus_dout = n17505;
  assign rtc_command = n18229;
  assign rtc_read = n18231;
  assign reg_wired_or = n18226;
  assign index = n18233;
  assign regbus_wren_1 = n18235;
  assign regbus_rden_1 = n18237;
  assign rtc_timestampnew_1 = n18239;
  assign rtc_change = n18241;
  assign rtc_saveloaded_1 = n18243;
  assign rtc_timestamp = n18245;
  assign diffseconds = n18247;
  assign secondcount = n18249;
  assign tm_year = n18251;
  assign tm_mon = n18253;
  assign tm_mday = n18255;
  assign tm_wday = n18257;
  assign tm_hour = n18259;
  assign tm_min = n18261;
  assign tm_sec = n18263;
  assign buf_tm_year = n18265;
  assign buf_tm_mon = n18267;
  assign buf_tm_mday = n18269;
  assign buf_tm_wday = n18271;
  assign buf_tm_hour = n18273;
  assign buf_tm_min = n18275;
  assign buf_tm_sec = n18277;
  wsu_ereg_33 ireg_rtc_command (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(8'b10000000),
    .bus_dout(gh_ireg_rtc_command__bus_dout ),
    .dout(),
    .written(rtc_command_written));
  wsu_ereg_32 ireg_rtc_write (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(rtc_read),
    .bus_dout(gh_ireg_rtc_write__bus_dout ),
    .dout(),
    .written());
  assign n17503 = reg_wired_or[15:8];
  assign n17504 = reg_wired_or[7:0];
  assign n17505 = n17503 | n17504;
  assign n17510 = ~rtc_change;
  assign n17518 = {6'b0, secondcount};  // uext
  assign n17520 = n17518 + 32'b00000000000000000000000000000001;
  assign n17521 = n17520[25:0];  // trunc
  assign n17522 = ~rtc_saveloaded_1;
  assign n17523 = rtc_saveloaded & n17522;
  assign n17524 = $unsigned(rtc_timestamp) > $unsigned(rtc_timestampsaved);
  assign n17525 = rtc_timestamp - rtc_timestampsaved;
  assign n17526 = n17524 ? n17525 : diffseconds;
  assign n17527 = rtc_savedtimein[41:34];
  assign n17528 = rtc_savedtimein[33:29];
  assign n17529 = rtc_savedtimein[28:23];
  assign n17530 = rtc_savedtimein[22:20];
  assign n17531 = rtc_savedtimein[19:14];
  assign n17532 = rtc_savedtimein[13:7];
  assign n17533 = rtc_savedtimein[6:0];
  assign n17534 = tm_year[7:4];
  assign n17535 = {27'b0, n17534};  // uext
  assign n17537 = $unsigned(n17535) > $unsigned(31'b0000000000000000000000000001001);
  assign n17541 = n17537 ? 1'b1 : 1'b0;
  assign n17542 = tm_year[7:4];
  assign n17543 = n17537 ? 4'b0000 : n17542;
  assign n17544 = tm_year[3:0];
  assign n17545 = {27'b0, n17544};  // uext
  assign n17547 = $unsigned(n17545) > $unsigned(31'b0000000000000000000000000001001);
  assign n17549 = tm_year[7:4];
  assign n17551 = n17549 + 4'b0001;
  assign n17553 = n17547 ? 1'b1 : n17541;
  assign n17554 = {n17551, 4'b0000};
  assign n17555 = tm_year[3:0];
  assign n17556 = {n17543, n17555};
  assign n17557 = n17547 ? n17554 : n17556;
  assign n17558 = {26'b0, tm_mon};  // uext
  assign n17560 = $unsigned(n17558) > $unsigned(31'b0000000000000000000000000010010);
  assign n17561 = tm_year[3:0];
  assign n17563 = n17561 + 4'b0001;
  assign n17565 = n17560 ? 1'b1 : n17553;
  assign n17566 = n17557[3:0];
  assign n17567 = n17560 ? n17563 : n17566;
  assign n17568 = n17557[7:4];
  assign n17570 = n17560 ? 5'b00001 : tm_mon;
  assign n17571 = tm_mon[3:0];
  assign n17572 = {27'b0, n17571};  // uext
  assign n17574 = $unsigned(n17572) > $unsigned(31'b0000000000000000000000000001001);
  assign n17578 = n17574 ? 1'b1 : n17565;
  assign n17579 = {1'b1, 4'b0000};
  assign n17580 = n17574 ? n17579 : n17570;
  assign n17581 = {25'b0, tm_mday};  // uext
  assign n17583 = $unsigned(n17581) > $unsigned(31'b0000000000000000000000000110001);
  assign n17584 = tm_mon[3:0];
  assign n17586 = n17584 + 4'b0001;
  assign n17588 = n17583 ? 1'b1 : n17578;
  assign n17589 = n17580[3:0];
  assign n17590 = n17583 ? n17586 : n17589;
  assign n17592 = n17583 ? 6'b000001 : tm_mday;
  assign n17594 = tm_mon == 5'b00001;
  assign n17595 = {25'b0, tm_mday};  // uext
  assign n17597 = $unsigned(n17595) > $unsigned(31'b0000000000000000000000000101000);
  assign n17598 = tm_mon[3:0];
  assign n17600 = n17598 + 4'b0001;
  assign n17602 = n17597 ? 1'b1 : n17578;
  assign n17603 = n17580[3:0];
  assign n17604 = n17597 ? n17600 : n17603;
  assign n17606 = n17597 ? 6'b000001 : tm_mday;
  assign n17608 = tm_mon == 5'b00010;
  assign n17609 = {25'b0, tm_mday};  // uext
  assign n17611 = $unsigned(n17609) > $unsigned(31'b0000000000000000000000000110001);
  assign n17612 = tm_mon[3:0];
  assign n17614 = n17612 + 4'b0001;
  assign n17616 = n17611 ? 1'b1 : n17578;
  assign n17617 = n17580[3:0];
  assign n17618 = n17611 ? n17614 : n17617;
  assign n17620 = n17611 ? 6'b000001 : tm_mday;
  assign n17622 = tm_mon == 5'b00011;
  assign n17623 = {25'b0, tm_mday};  // uext
  assign n17625 = $unsigned(n17623) > $unsigned(31'b0000000000000000000000000110000);
  assign n17626 = tm_mon[3:0];
  assign n17628 = n17626 + 4'b0001;
  assign n17630 = n17625 ? 1'b1 : n17578;
  assign n17631 = n17580[3:0];
  assign n17632 = n17625 ? n17628 : n17631;
  assign n17634 = n17625 ? 6'b000001 : tm_mday;
  assign n17636 = tm_mon == 5'b00100;
  assign n17637 = {25'b0, tm_mday};  // uext
  assign n17639 = $unsigned(n17637) > $unsigned(31'b0000000000000000000000000110001);
  assign n17640 = tm_mon[3:0];
  assign n17642 = n17640 + 4'b0001;
  assign n17644 = n17639 ? 1'b1 : n17578;
  assign n17645 = n17580[3:0];
  assign n17646 = n17639 ? n17642 : n17645;
  assign n17648 = n17639 ? 6'b000001 : tm_mday;
  assign n17650 = tm_mon == 5'b00101;
  assign n17651 = {25'b0, tm_mday};  // uext
  assign n17653 = $unsigned(n17651) > $unsigned(31'b0000000000000000000000000110000);
  assign n17654 = tm_mon[3:0];
  assign n17656 = n17654 + 4'b0001;
  assign n17658 = n17653 ? 1'b1 : n17578;
  assign n17659 = n17580[3:0];
  assign n17660 = n17653 ? n17656 : n17659;
  assign n17662 = n17653 ? 6'b000001 : tm_mday;
  assign n17664 = tm_mon == 5'b00110;
  assign n17665 = {25'b0, tm_mday};  // uext
  assign n17667 = $unsigned(n17665) > $unsigned(31'b0000000000000000000000000110001);
  assign n17668 = tm_mon[3:0];
  assign n17670 = n17668 + 4'b0001;
  assign n17672 = n17667 ? 1'b1 : n17578;
  assign n17673 = n17580[3:0];
  assign n17674 = n17667 ? n17670 : n17673;
  assign n17676 = n17667 ? 6'b000001 : tm_mday;
  assign n17678 = tm_mon == 5'b00111;
  assign n17679 = {25'b0, tm_mday};  // uext
  assign n17681 = $unsigned(n17679) > $unsigned(31'b0000000000000000000000000110001);
  assign n17682 = tm_mon[3:0];
  assign n17684 = n17682 + 4'b0001;
  assign n17686 = n17681 ? 1'b1 : n17578;
  assign n17687 = n17580[3:0];
  assign n17688 = n17681 ? n17684 : n17687;
  assign n17690 = n17681 ? 6'b000001 : tm_mday;
  assign n17692 = tm_mon == 5'b01000;
  assign n17693 = {25'b0, tm_mday};  // uext
  assign n17695 = $unsigned(n17693) > $unsigned(31'b0000000000000000000000000110000);
  assign n17696 = tm_mon[3:0];
  assign n17698 = n17696 + 4'b0001;
  assign n17700 = n17695 ? 1'b1 : n17578;
  assign n17701 = n17580[3:0];
  assign n17702 = n17695 ? n17698 : n17701;
  assign n17704 = n17695 ? 6'b000001 : tm_mday;
  assign n17706 = tm_mon == 5'b01001;
  assign n17707 = {25'b0, tm_mday};  // uext
  assign n17709 = $unsigned(n17707) > $unsigned(31'b0000000000000000000000000110001);
  assign n17710 = tm_mon[3:0];
  assign n17712 = n17710 + 4'b0001;
  assign n17714 = n17709 ? 1'b1 : n17578;
  assign n17715 = n17580[3:0];
  assign n17716 = n17709 ? n17712 : n17715;
  assign n17718 = n17709 ? 6'b000001 : tm_mday;
  assign n17720 = tm_mon == 5'b10000;
  assign n17721 = {25'b0, tm_mday};  // uext
  assign n17723 = $unsigned(n17721) > $unsigned(31'b0000000000000000000000000110000);
  assign n17724 = tm_mon[3:0];
  assign n17726 = n17724 + 4'b0001;
  assign n17728 = n17723 ? 1'b1 : n17578;
  assign n17729 = n17580[3:0];
  assign n17730 = n17723 ? n17726 : n17729;
  assign n17732 = n17723 ? 6'b000001 : tm_mday;
  assign n17734 = tm_mon == 5'b10001;
  assign n17735 = {25'b0, tm_mday};  // uext
  assign n17737 = $unsigned(n17735) > $unsigned(31'b0000000000000000000000000110001);
  assign n17738 = tm_mon[3:0];
  assign n17740 = n17738 + 4'b0001;
  assign n17742 = n17737 ? 1'b1 : n17578;
  assign n17743 = n17580[3:0];
  assign n17744 = n17737 ? n17740 : n17743;
  assign n17746 = n17737 ? 6'b000001 : tm_mday;
  assign n17748 = tm_mon == 5'b10010;
  assign n17749 = {n17748, n17734, n17720, n17706, n17692, n17678, n17664, n17650, n17636, n17622, n17608, n17594};
  always @*
    case (n17749)
      12'b100000000000: n17750 = n17742;
      12'b010000000000: n17750 = n17728;
      12'b001000000000: n17750 = n17714;
      12'b000100000000: n17750 = n17700;
      12'b000010000000: n17750 = n17686;
      12'b000001000000: n17750 = n17672;
      12'b000000100000: n17750 = n17658;
      12'b000000010000: n17750 = n17644;
      12'b000000001000: n17750 = n17630;
      12'b000000000100: n17750 = n17616;
      12'b000000000010: n17750 = n17602;
      12'b000000000001: n17750 = n17588;
      default: n17750 = n17578;
    endcase
  assign n17751 = n17580[3:0];
  always @*
    case (n17749)
      12'b100000000000: n17752 = n17744;
      12'b010000000000: n17752 = n17730;
      12'b001000000000: n17752 = n17716;
      12'b000100000000: n17752 = n17702;
      12'b000010000000: n17752 = n17688;
      12'b000001000000: n17752 = n17674;
      12'b000000100000: n17752 = n17660;
      12'b000000010000: n17752 = n17646;
      12'b000000001000: n17752 = n17632;
      12'b000000000100: n17752 = n17618;
      12'b000000000010: n17752 = n17604;
      12'b000000000001: n17752 = n17590;
      default: n17752 = n17751;
    endcase
  assign n17753 = n17580[4];
  always @*
    case (n17749)
      12'b100000000000: n17754 = n17746;
      12'b010000000000: n17754 = n17732;
      12'b001000000000: n17754 = n17718;
      12'b000100000000: n17754 = n17704;
      12'b000010000000: n17754 = n17690;
      12'b000001000000: n17754 = n17676;
      12'b000000100000: n17754 = n17662;
      12'b000000010000: n17754 = n17648;
      12'b000000001000: n17754 = n17634;
      12'b000000000100: n17754 = n17620;
      12'b000000000010: n17754 = n17606;
      12'b000000000001: n17754 = n17592;
      default: n17754 = tm_mday;
    endcase
  assign n17755 = tm_mday[3:0];
  assign n17756 = {27'b0, n17755};  // uext
  assign n17758 = $unsigned(n17756) > $unsigned(31'b0000000000000000000000000001001);
  assign n17760 = tm_mday[5:4];
  assign n17762 = n17760 + 2'b01;
  assign n17764 = n17758 ? 1'b1 : n17750;
  assign n17765 = {n17762, 4'b0000};
  assign n17766 = n17758 ? n17765 : n17754;
  assign n17767 = {28'b0, tm_wday};  // uext
  assign n17769 = $unsigned(n17767) > $unsigned(31'b0000000000000000000000000000110);
  assign n17771 = n17769 ? 1'b1 : n17764;
  assign n17773 = n17769 ? 3'b000 : tm_wday;
  assign n17774 = {25'b0, tm_hour};  // uext
  assign n17776 = $unsigned(n17774) > $unsigned(31'b0000000000000000000000000100011);
  assign n17778 = tm_wday + 3'b001;
  assign n17779 = tm_mday[3:0];
  assign n17781 = n17779 + 4'b0001;
  assign n17783 = n17776 ? 1'b1 : n17771;
  assign n17784 = n17766[3:0];
  assign n17785 = n17776 ? n17781 : n17784;
  assign n17786 = n17766[5:4];
  assign n17787 = n17776 ? n17778 : n17773;
  assign n17789 = n17776 ? 6'b000000 : tm_hour;
  assign n17790 = tm_hour[3:0];
  assign n17791 = {27'b0, n17790};  // uext
  assign n17793 = $unsigned(n17791) > $unsigned(31'b0000000000000000000000000001001);
  assign n17795 = tm_hour[5:4];
  assign n17797 = n17795 + 2'b01;
  assign n17799 = n17793 ? 1'b1 : n17783;
  assign n17800 = {n17797, 4'b0000};
  assign n17801 = n17793 ? n17800 : n17789;
  assign n17802 = tm_min[6:4];
  assign n17803 = {28'b0, n17802};  // uext
  assign n17805 = $unsigned(n17803) > $unsigned(31'b0000000000000000000000000000101);
  assign n17807 = tm_hour[3:0];
  assign n17809 = n17807 + 4'b0001;
  assign n17811 = n17805 ? 1'b1 : n17799;
  assign n17812 = n17801[3:0];
  assign n17813 = n17805 ? n17809 : n17812;
  assign n17814 = n17801[5:4];
  assign n17815 = tm_min[6:4];
  assign n17816 = n17805 ? 3'b000 : n17815;
  assign n17817 = tm_min[3:0];
  assign n17818 = {27'b0, n17817};  // uext
  assign n17820 = $unsigned(n17818) > $unsigned(31'b0000000000000000000000000001001);
  assign n17822 = tm_min[6:4];
  assign n17824 = n17822 + 3'b001;
  assign n17826 = n17820 ? 1'b1 : n17811;
  assign n17827 = {n17824, 4'b0000};
  assign n17828 = tm_min[3:0];
  assign n17829 = {n17816, n17828};
  assign n17830 = n17820 ? n17827 : n17829;
  assign n17831 = tm_sec[6:4];
  assign n17832 = {28'b0, n17831};  // uext
  assign n17834 = $unsigned(n17832) > $unsigned(31'b0000000000000000000000000000101);
  assign n17836 = tm_min[3:0];
  assign n17838 = n17836 + 4'b0001;
  assign n17840 = n17834 ? 1'b1 : n17826;
  assign n17841 = n17830[3:0];
  assign n17842 = n17834 ? n17838 : n17841;
  assign n17843 = n17830[6:4];
  assign n17844 = tm_sec[6:4];
  assign n17845 = n17834 ? 3'b000 : n17844;
  assign n17846 = tm_sec[3:0];
  assign n17847 = {27'b0, n17846};  // uext
  assign n17849 = $unsigned(n17847) > $unsigned(31'b0000000000000000000000000001001);
  assign n17851 = tm_sec[6:4];
  assign n17853 = n17851 + 3'b001;
  assign n17855 = n17849 ? 1'b1 : n17840;
  assign n17856 = {n17853, 4'b0000};
  assign n17857 = tm_sec[3:0];
  assign n17858 = {n17845, n17857};
  assign n17859 = n17849 ? n17856 : n17858;
  assign n17860 = {6'b0, secondcount};  // uext
  assign n17862 = $signed(n17860) >= $signed(32'b00000010001100100111111111111111);
  assign n17864 = rtc_timestamp + 32'b00000000000000000000000000000001;
  assign n17865 = tm_sec[3:0];
  assign n17867 = n17865 + 4'b0001;
  assign n17869 = $unsigned(diffseconds) > $unsigned(32'b00000000000000000000000000000000);
  assign n17870 = ~rtc_change;
  assign n17871 = n17870 & n17869;
  assign n17873 = diffseconds - 32'b00000000000000000000000000000001;
  assign n17874 = tm_sec[3:0];
  assign n17876 = n17874 + 4'b0001;
  assign n17878 = n17871 ? 1'b1 : n17855;
  assign n17879 = n17871 ? n17873 : diffseconds;
  assign n17880 = n17859[3:0];
  assign n17881 = n17871 ? n17876 : n17880;
  assign n17883 = n17862 ? 1'b1 : n17878;
  assign n17884 = n17862 ? n17864 : rtc_timestamp;
  assign n17885 = n17862 ? diffseconds : n17879;
  assign n17887 = n17862 ? 26'b00000000000000000000000000 : n17521;
  assign n17888 = n17862 ? n17867 : n17881;
  assign n17889 = n17859[6:4];
  assign n17891 = n17523 ? 1'b0 : n17883;
  assign n17893 = n17523 ? rtc_timestamp : n17884;
  assign n17894 = n17523 ? n17526 : n17885;
  assign n17895 = n17523 ? n17521 : n17887;
  assign n17896 = {n17568, n17567};
  assign n17897 = n17523 ? n17527 : n17896;
  assign n17898 = {n17753, n17752};
  assign n17899 = n17523 ? n17528 : n17898;
  assign n17900 = {n17786, n17785};
  assign n17901 = n17523 ? n17529 : n17900;
  assign n17902 = n17523 ? n17530 : n17787;
  assign n17903 = {n17814, n17813};
  assign n17904 = n17523 ? n17531 : n17903;
  assign n17905 = {n17843, n17842};
  assign n17906 = n17523 ? n17532 : n17905;
  assign n17907 = {n17889, n17888};
  assign n17908 = n17523 ? n17533 : n17907;
  assign n17909 = rtc_timestampnew != rtc_timestampnew_1;
  assign n17910 = n17909 ? rtc_timestampin : n17893;
  assign n17911 = ~sleep_savestate;
  assign n17913 = regbus_din == 8'b00010000;
  assign n17931 = regbus_din == 8'b00010010;
  assign n17933 = regbus_din == 8'b00010100;
  assign n17934 = n17931 | n17933;
  assign n17936 = regbus_din == 8'b00010101;
  assign n17937 = n17934 | n17936;
  assign n17939 = regbus_din == 8'b00011000;
  assign n17940 = n17937 | n17939;
  assign n17943 = n17940 & n17911;
  assign n17945 = n17913 & n17911;
  assign n17947 = n17913 & n17911;
  assign n17949 = n17913 & n17911;
  assign n17951 = n17913 & n17911;
  assign n17953 = n17913 & n17911;
  assign n17955 = n17913 & n17911;
  assign n17957 = n17913 & n17911;
  assign n17959 = n17913 & n17911;
  assign n17961 = rtc_command_written ? regbus_din : rtc_command;
  assign n17962 = n17943 & rtc_command_written;
  assign n17963 = n17962 ? 3'b000 : index;
  assign n17964 = n17945 & rtc_command_written;
  assign n17965 = n17964 ? 26'b00000000000000000000000000 : n17895;
  assign n17966 = n17947 & rtc_command_written;
  assign n17967 = n17966 ? 8'b00000000 : n17897;
  assign n17968 = n17949 & rtc_command_written;
  assign n17969 = n17968 ? 5'b00001 : n17899;
  assign n17970 = n17951 & rtc_command_written;
  assign n17971 = n17970 ? 6'b000001 : n17901;
  assign n17972 = n17953 & rtc_command_written;
  assign n17973 = n17972 ? 3'b000 : n17902;
  assign n17974 = n17955 & rtc_command_written;
  assign n17975 = n17974 ? 6'b000000 : n17904;
  assign n17976 = n17957 & rtc_command_written;
  assign n17977 = n17976 ? 7'b0000000 : n17906;
  assign n17978 = n17959 & rtc_command_written;
  assign n17979 = n17978 ? 7'b0000001 : n17908;
  assign n17980 = {23'b0, regbus_adr};  // uext
  assign n17981 = {1'b0, n17980};  // uext
  assign n17983 = n17981 == 32'b00000000000000000000000011001011;
  assign n17985 = rtc_command == 8'b00010100;
  assign n17986 = ~sleep_savestate;
  assign n17987 = n17986 & n17985;
  assign n17988 = ~regbus_wren_1;
  assign n17989 = n17988 & n17987;
  assign n17990 = regbus_wren & n17989;
  assign n17992 = index == 3'b000;
  assign n17993 = regbus_din[4:0];
  assign n17995 = index == 3'b001;
  assign n17996 = regbus_din[5:0];
  assign n17998 = index == 3'b010;
  assign n17999 = regbus_din[2:0];
  assign n18001 = index == 3'b011;
  assign n18002 = regbus_din[5:0];
  assign n18004 = index == 3'b100;
  assign n18005 = regbus_din[6:0];
  assign n18007 = index == 3'b101;
  assign n18008 = regbus_din[6:0];
  assign n18010 = index == 3'b110;
  assign n18011 = {n18010, n18007, n18004, n18001, n17998, n17995, n17992};
  always @*
    case (n18011)
      7'b1000000: n18012 = n17967;
      7'b0100000: n18012 = n17967;
      7'b0010000: n18012 = n17967;
      7'b0001000: n18012 = n17967;
      7'b0000100: n18012 = n17967;
      7'b0000010: n18012 = n17967;
      7'b0000001: n18012 = regbus_din;
      default: n18012 = n17967;
    endcase
  always @*
    case (n18011)
      7'b1000000: n18013 = n17969;
      7'b0100000: n18013 = n17969;
      7'b0010000: n18013 = n17969;
      7'b0001000: n18013 = n17969;
      7'b0000100: n18013 = n17969;
      7'b0000010: n18013 = n17993;
      7'b0000001: n18013 = n17969;
      default: n18013 = n17969;
    endcase
  always @*
    case (n18011)
      7'b1000000: n18014 = n17971;
      7'b0100000: n18014 = n17971;
      7'b0010000: n18014 = n17971;
      7'b0001000: n18014 = n17971;
      7'b0000100: n18014 = n17996;
      7'b0000010: n18014 = n17971;
      7'b0000001: n18014 = n17971;
      default: n18014 = n17971;
    endcase
  always @*
    case (n18011)
      7'b1000000: n18015 = n17973;
      7'b0100000: n18015 = n17973;
      7'b0010000: n18015 = n17973;
      7'b0001000: n18015 = n17999;
      7'b0000100: n18015 = n17973;
      7'b0000010: n18015 = n17973;
      7'b0000001: n18015 = n17973;
      default: n18015 = n17973;
    endcase
  always @*
    case (n18011)
      7'b1000000: n18016 = n17975;
      7'b0100000: n18016 = n17975;
      7'b0010000: n18016 = n18002;
      7'b0001000: n18016 = n17975;
      7'b0000100: n18016 = n17975;
      7'b0000010: n18016 = n17975;
      7'b0000001: n18016 = n17975;
      default: n18016 = n17975;
    endcase
  always @*
    case (n18011)
      7'b1000000: n18017 = n17977;
      7'b0100000: n18017 = n18005;
      7'b0010000: n18017 = n17977;
      7'b0001000: n18017 = n17977;
      7'b0000100: n18017 = n17977;
      7'b0000010: n18017 = n17977;
      7'b0000001: n18017 = n17977;
      default: n18017 = n17977;
    endcase
  always @*
    case (n18011)
      7'b1000000: n18018 = n18008;
      7'b0100000: n18018 = n17979;
      7'b0010000: n18018 = n17979;
      7'b0001000: n18018 = n17979;
      7'b0000100: n18018 = n17979;
      7'b0000010: n18018 = n17979;
      7'b0000001: n18018 = n17979;
      default: n18018 = n17979;
    endcase
  assign n18019 = {29'b0, index};  // uext
  assign n18021 = $signed(n18019) < $signed(32'b00000000000000000000000000000110);
  assign n18022 = {29'b0, index};  // uext
  assign n18024 = n18022 + 32'b00000000000000000000000000000001;
  assign n18025 = n18024[2:0];  // trunc
  assign n18027 = n18021 ? n17961 : 8'b00000000;
  assign n18029 = n17990 ? n18027 : n17961;
  assign n18030 = n18021 & n17990;
  assign n18031 = n18030 ? n18025 : n17963;
  assign n18040 = rtc_command == 8'b00010101;
  assign n18041 = ~sleep_savestate;
  assign n18042 = n18041 & n18040;
  assign n18043 = regbus_rden_1 & n18042;
  assign n18044 = ~regbus_rden;
  assign n18045 = n18044 & n18043;
  assign n18046 = {29'b0, index};  // uext
  assign n18048 = $signed(n18046) < $signed(32'b00000000000000000000000000000110);
  assign n18049 = {29'b0, index};  // uext
  assign n18051 = n18049 + 32'b00000000000000000000000000000001;
  assign n18052 = n18051[2:0];  // trunc
  assign n18054 = n18048 ? n18029 : 8'b00000000;
  assign n18056 = n18045 ? n18054 : n18029;
  assign n18057 = n18048 & n18045;
  assign n18058 = n18057 ? n18052 : n18031;
  assign n18059 = n17983 ? n18056 : n17961;
  assign n18060 = n17983 ? n18058 : n17963;
  assign n18061 = n17990 & n17983;
  assign n18062 = n18061 ? n18012 : n17967;
  assign n18063 = n17990 & n17983;
  assign n18064 = n18063 ? n18013 : n17969;
  assign n18065 = n17990 & n17983;
  assign n18066 = n18065 ? n18014 : n17971;
  assign n18067 = n17990 & n17983;
  assign n18068 = n18067 ? n18015 : n17973;
  assign n18069 = n17990 & n17983;
  assign n18070 = n18069 ? n18016 : n17975;
  assign n18071 = n17990 & n17983;
  assign n18072 = n18071 ? n18017 : n17977;
  assign n18073 = n17990 & n17983;
  assign n18074 = n18073 ? n18018 : n17979;
  assign n18076 = rtc_command == 8'b00010101;
  assign n18078 = index == 3'b000;
  assign n18080 = index == 3'b001;
  assign n18082 = index == 3'b010;
  assign n18084 = index == 3'b011;
  assign n18086 = index == 3'b100;
  assign n18088 = index == 3'b101;
  assign n18090 = index == 3'b110;
  assign n18091 = {n18090, n18088, n18086, n18084, n18082, n18080, n18078};
  assign n18092 = buf_tm_year[2:0];
  assign n18093 = buf_tm_mon[2:0];
  assign n18094 = buf_tm_mday[2:0];
  assign n18095 = buf_tm_hour[2:0];
  assign n18096 = buf_tm_min[2:0];
  assign n18097 = buf_tm_sec[2:0];
  always @*
    case (n18091)
      7'b1000000: n18099 = n18097;
      7'b0100000: n18099 = n18096;
      7'b0010000: n18099 = n18095;
      7'b0001000: n18099 = buf_tm_wday;
      7'b0000100: n18099 = n18094;
      7'b0000010: n18099 = n18093;
      7'b0000001: n18099 = n18092;
      default: n18099 = 3'b000;
    endcase
  assign n18100 = buf_tm_year[4:3];
  assign n18101 = buf_tm_mon[4:3];
  assign n18102 = buf_tm_mday[4:3];
  assign n18103 = buf_tm_hour[4:3];
  assign n18104 = buf_tm_min[4:3];
  assign n18105 = buf_tm_sec[4:3];
  always @*
    case (n18091)
      7'b1000000: n18107 = n18105;
      7'b0100000: n18107 = n18104;
      7'b0010000: n18107 = n18103;
      7'b0001000: n18107 = 2'b00;
      7'b0000100: n18107 = n18102;
      7'b0000010: n18107 = n18101;
      7'b0000001: n18107 = n18100;
      default: n18107 = 2'b00;
    endcase
  assign n18108 = buf_tm_year[5];
  assign n18109 = buf_tm_mday[5];
  assign n18110 = buf_tm_hour[5];
  assign n18111 = buf_tm_min[5];
  assign n18112 = buf_tm_sec[5];
  always @*
    case (n18091)
      7'b1000000: n18114 = n18112;
      7'b0100000: n18114 = n18111;
      7'b0010000: n18114 = n18110;
      7'b0001000: n18114 = 1'b0;
      7'b0000100: n18114 = n18109;
      7'b0000010: n18114 = 1'b0;
      7'b0000001: n18114 = n18108;
      default: n18114 = 1'b0;
    endcase
  assign n18115 = buf_tm_year[6];
  assign n18116 = buf_tm_min[6];
  assign n18117 = buf_tm_sec[6];
  always @*
    case (n18091)
      7'b1000000: n18119 = n18117;
      7'b0100000: n18119 = n18116;
      7'b0010000: n18119 = 1'b0;
      7'b0001000: n18119 = 1'b0;
      7'b0000100: n18119 = 1'b0;
      7'b0000010: n18119 = 1'b0;
      7'b0000001: n18119 = n18115;
      default: n18119 = 1'b0;
    endcase
  assign n18120 = buf_tm_year[7];
  always @*
    case (n18091)
      7'b1000000: n18122 = 1'b0;
      7'b0100000: n18122 = 1'b0;
      7'b0010000: n18122 = 1'b0;
      7'b0001000: n18122 = 1'b0;
      7'b0000100: n18122 = 1'b0;
      7'b0000010: n18122 = 1'b0;
      7'b0000001: n18122 = n18120;
      default: n18122 = 1'b0;
    endcase
  assign n18123 = {n18122, n18119, n18114, n18107, n18099};
  assign n18125 = n18076 ? n18123 : 8'b00000000;
  assign n18128 = reset ? 8'b00000000 : n18059;
  assign n18130 = reset ? 8'b00000000 : n18125;
  assign n18132 = reset ? 3'b000 : n18060;
  assign n18133 = reset ? regbus_wren_1 : regbus_wren;
  assign n18134 = reset ? regbus_rden_1 : regbus_rden;
  assign n18135 = reset ? n17895 : n17965;
  assign n18136 = reset ? n17897 : n18062;
  assign n18137 = reset ? n17899 : n18064;
  assign n18138 = reset ? n17901 : n18066;
  assign n18139 = reset ? n17902 : n18068;
  assign n18140 = reset ? n17904 : n18070;
  assign n18141 = reset ? n17906 : n18072;
  assign n18142 = reset ? n17908 : n18074;
  assign n18161 = n17510 & ws_step;
  assign n18163 = n17510 & ws_step;
  assign n18165 = n17510 & ws_step;
  assign n18167 = n17510 & ws_step;
  assign n18169 = n17510 & ws_step;
  assign n18171 = n17510 & ws_step;
  assign n18173 = n17510 & ws_step;
  assign n18226 = {gh_ireg_rtc_command__bus_dout , gh_ireg_rtc_write__bus_dout };
  assign n18227 = {buf_tm_year, buf_tm_mon, buf_tm_mday, buf_tm_wday, buf_tm_hour, buf_tm_min, buf_tm_sec};
  assign n18228 = ws_step ? n18128 : rtc_command;
  always @(posedge clk)
    n18229 <= n18228;
  assign n18230 = ws_step ? n18130 : rtc_read;
  always @(posedge clk)
    n18231 <= n18230;
  assign n18232 = ws_step ? n18132 : index;
  always @(posedge clk)
    n18233 <= n18232;
  assign n18234 = ws_step ? n18133 : regbus_wren_1;
  always @(posedge clk)
    n18235 <= n18234;
  initial
    n18235 = 1'b0;
  assign n18236 = ws_step ? n18134 : regbus_rden_1;
  always @(posedge clk)
    n18237 <= n18236;
  initial
    n18237 = 1'b0;
  assign n18238 = ws_step ? rtc_timestampnew : rtc_timestampnew_1;
  always @(posedge clk)
    n18239 <= n18238;
  initial
    n18239 = 1'b0;
  assign n18240 = ws_step ? n17891 : rtc_change;
  always @(posedge clk)
    n18241 <= n18240;
  initial
    n18241 = 1'b0;
  assign n18242 = ws_step ? rtc_saveloaded : rtc_saveloaded_1;
  always @(posedge clk)
    n18243 <= n18242;
  initial
    n18243 = 1'b0;
  assign n18244 = ws_step ? n17910 : rtc_timestamp;
  always @(posedge clk)
    n18245 <= n18244;
  assign n18246 = ws_step ? n17894 : diffseconds;
  always @(posedge clk)
    n18247 <= n18246;
  initial
    n18247 = 32'b00000000000000000000000000000000;
  assign n18248 = ws_step ? n18135 : secondcount;
  always @(posedge clk)
    n18249 <= n18248;
  initial
    n18249 = 26'b00000000000000000000000000;
  assign n18250 = ws_step ? n18136 : tm_year;
  always @(posedge clk)
    n18251 <= n18250;
  initial
    n18251 = 8'b00000000;
  assign n18252 = ws_step ? n18137 : tm_mon;
  always @(posedge clk)
    n18253 <= n18252;
  initial
    n18253 = 5'b00001;
  assign n18254 = ws_step ? n18138 : tm_mday;
  always @(posedge clk)
    n18255 <= n18254;
  initial
    n18255 = 6'b000001;
  assign n18256 = ws_step ? n18139 : tm_wday;
  always @(posedge clk)
    n18257 <= n18256;
  initial
    n18257 = 3'b000;
  assign n18258 = ws_step ? n18140 : tm_hour;
  always @(posedge clk)
    n18259 <= n18258;
  initial
    n18259 = 6'b000000;
  assign n18260 = ws_step ? n18141 : tm_min;
  always @(posedge clk)
    n18261 <= n18260;
  initial
    n18261 = 7'b0000000;
  assign n18262 = ws_step ? n18142 : tm_sec;
  always @(posedge clk)
    n18263 <= n18262;
  initial
    n18263 = 7'b0000001;
  assign n18264 = n18161 ? tm_year : buf_tm_year;
  always @(posedge clk)
    n18265 <= n18264;
  assign n18266 = n18163 ? tm_mon : buf_tm_mon;
  always @(posedge clk)
    n18267 <= n18266;
  assign n18268 = n18165 ? tm_mday : buf_tm_mday;
  always @(posedge clk)
    n18269 <= n18268;
  assign n18270 = n18167 ? tm_wday : buf_tm_wday;
  always @(posedge clk)
    n18271 <= n18270;
  assign n18272 = n18169 ? tm_hour : buf_tm_hour;
  always @(posedge clk)
    n18273 <= n18272;
  assign n18274 = n18171 ? tm_min : buf_tm_min;
  always @(posedge clk)
    n18275 <= n18274;
  assign n18276 = n18173 ? tm_sec : buf_tm_sec;
  always @(posedge clk)
    n18277 <= n18276;
endmodule
