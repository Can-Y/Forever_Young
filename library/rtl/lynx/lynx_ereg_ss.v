// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_ereg_ss_3_669538d2b1
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [53:0] din,
   output [53:0] dout);
  wire [53:0] dout_buffer;
  wire [6:0] adri;
  wire n30534;
  wire n30535;
  wire n30536;
  wire n30537;
  wire n30538;
  wire n30539;
  wire n30540;
  wire n30541;
  wire n30542;
  wire n30543;
  wire n30544;
  wire n30545;
  wire n30546;
  wire n30547;
  wire n30548;
  wire n30549;
  wire n30550;
  wire n30551;
  wire n30552;
  wire n30553;
  wire n30554;
  wire n30555;
  wire n30556;
  wire n30557;
  wire n30558;
  wire n30559;
  wire n30560;
  wire n30561;
  wire n30562;
  wire n30563;
  wire n30564;
  wire n30565;
  wire n30566;
  wire n30567;
  wire n30568;
  wire n30569;
  wire n30570;
  wire n30571;
  wire n30572;
  wire n30573;
  wire n30574;
  wire n30575;
  wire n30576;
  wire n30577;
  wire n30578;
  wire n30579;
  wire n30580;
  wire n30581;
  wire n30582;
  wire n30583;
  wire n30584;
  wire n30585;
  wire n30586;
  wire n30587;
  wire n30588;
  wire n30589;
  wire [53:0] n30590;
  wire [53:0] n30591;
  wire [53:0] n30593;
  wire n30596;
  wire n30597;
  wire n30598;
  wire n30600;
  wire n30601;
  wire n30602;
  wire n30604;
  wire n30605;
  wire n30606;
  wire n30608;
  wire n30609;
  wire n30610;
  wire n30612;
  wire n30613;
  wire n30614;
  wire n30616;
  wire n30617;
  wire n30618;
  wire n30620;
  wire n30621;
  wire n30622;
  wire n30624;
  wire n30625;
  wire n30626;
  wire n30628;
  wire n30629;
  wire n30630;
  wire n30632;
  wire n30633;
  wire n30634;
  wire n30636;
  wire n30637;
  wire n30638;
  wire n30640;
  wire n30641;
  wire n30642;
  wire n30644;
  wire n30645;
  wire n30646;
  wire n30648;
  wire n30649;
  wire n30650;
  wire n30652;
  wire n30653;
  wire n30654;
  wire n30656;
  wire n30657;
  wire n30658;
  wire n30660;
  wire n30661;
  wire n30662;
  wire n30664;
  wire n30665;
  wire n30666;
  wire n30668;
  wire n30669;
  wire n30670;
  wire n30672;
  wire n30673;
  wire n30674;
  wire n30676;
  wire n30677;
  wire n30678;
  wire n30680;
  wire n30681;
  wire n30682;
  wire n30684;
  wire n30685;
  wire n30686;
  wire n30688;
  wire n30689;
  wire n30690;
  wire n30692;
  wire n30693;
  wire n30694;
  wire n30696;
  wire n30697;
  wire n30698;
  wire n30700;
  wire n30701;
  wire n30702;
  wire n30704;
  wire n30705;
  wire n30706;
  wire n30708;
  wire n30709;
  wire n30710;
  wire n30712;
  wire n30713;
  wire n30714;
  wire n30716;
  wire n30717;
  wire n30718;
  wire n30720;
  wire n30721;
  wire n30722;
  wire n30724;
  wire n30725;
  wire n30726;
  wire n30728;
  wire n30729;
  wire n30730;
  wire n30732;
  wire n30733;
  wire n30734;
  wire n30736;
  wire n30737;
  wire n30738;
  wire n30740;
  wire n30741;
  wire n30742;
  wire n30744;
  wire n30745;
  wire n30746;
  wire n30748;
  wire n30749;
  wire n30750;
  wire n30752;
  wire n30753;
  wire n30754;
  wire n30756;
  wire n30757;
  wire n30758;
  wire n30760;
  wire n30761;
  wire n30762;
  wire n30764;
  wire n30765;
  wire n30766;
  wire n30768;
  wire n30769;
  wire n30770;
  wire n30772;
  wire n30773;
  wire n30774;
  wire n30776;
  wire n30777;
  wire n30778;
  wire n30780;
  wire n30781;
  wire n30782;
  wire n30784;
  wire n30785;
  wire n30786;
  wire n30788;
  wire n30789;
  wire n30790;
  wire n30792;
  wire n30793;
  wire n30794;
  wire n30796;
  wire n30797;
  wire n30798;
  wire n30800;
  wire n30801;
  wire n30802;
  wire n30804;
  wire n30805;
  wire n30806;
  wire n30808;
  wire n30809;
  wire n30810;
  wire [63:0] n30822;
  reg [53:0] n30823;
  assign bus_dout = n30822; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n30823;
  // bus_savestates:58
  assign adri = 7'b0010011;
  // bus_savestates:74
  assign n30534 = bus_adr == adri;
  // bus_savestates:74
  assign n30535 = bus_wren & n30534;
  // bus_savestates:76
  assign n30536 = bus_din[0];
  // bus_savestates:76
  assign n30537 = bus_din[1];
  // bus_savestates:76
  assign n30538 = bus_din[2];
  // bus_savestates:76
  assign n30539 = bus_din[3];
  // bus_savestates:76
  assign n30540 = bus_din[4];
  // bus_savestates:76
  assign n30541 = bus_din[5];
  // bus_savestates:76
  assign n30542 = bus_din[6];
  // bus_savestates:76
  assign n30543 = bus_din[7];
  // bus_savestates:76
  assign n30544 = bus_din[8];
  // bus_savestates:76
  assign n30545 = bus_din[9];
  // bus_savestates:76
  assign n30546 = bus_din[10];
  // bus_savestates:76
  assign n30547 = bus_din[11];
  // bus_savestates:76
  assign n30548 = bus_din[12];
  // bus_savestates:76
  assign n30549 = bus_din[13];
  // bus_savestates:76
  assign n30550 = bus_din[14];
  // bus_savestates:76
  assign n30551 = bus_din[15];
  // bus_savestates:76
  assign n30552 = bus_din[16];
  // bus_savestates:76
  assign n30553 = bus_din[17];
  // bus_savestates:76
  assign n30554 = bus_din[18];
  // bus_savestates:76
  assign n30555 = bus_din[19];
  // bus_savestates:76
  assign n30556 = bus_din[20];
  // bus_savestates:76
  assign n30557 = bus_din[21];
  // bus_savestates:76
  assign n30558 = bus_din[22];
  // bus_savestates:76
  assign n30559 = bus_din[23];
  // bus_savestates:76
  assign n30560 = bus_din[24];
  // bus_savestates:76
  assign n30561 = bus_din[25];
  // bus_savestates:76
  assign n30562 = bus_din[26];
  // bus_savestates:76
  assign n30563 = bus_din[27];
  // bus_savestates:76
  assign n30564 = bus_din[28];
  // bus_savestates:76
  assign n30565 = bus_din[29];
  // bus_savestates:76
  assign n30566 = bus_din[30];
  // bus_savestates:76
  assign n30567 = bus_din[31];
  // bus_savestates:76
  assign n30568 = bus_din[32];
  // bus_savestates:76
  assign n30569 = bus_din[33];
  // bus_savestates:76
  assign n30570 = bus_din[34];
  // bus_savestates:76
  assign n30571 = bus_din[35];
  // bus_savestates:76
  assign n30572 = bus_din[36];
  // bus_savestates:76
  assign n30573 = bus_din[37];
  // bus_savestates:76
  assign n30574 = bus_din[38];
  // bus_savestates:76
  assign n30575 = bus_din[39];
  // bus_savestates:76
  assign n30576 = bus_din[40];
  // bus_savestates:76
  assign n30577 = bus_din[41];
  // bus_savestates:76
  assign n30578 = bus_din[42];
  // bus_savestates:76
  assign n30579 = bus_din[43];
  // bus_savestates:76
  assign n30580 = bus_din[44];
  // bus_savestates:76
  assign n30581 = bus_din[45];
  // bus_savestates:76
  assign n30582 = bus_din[46];
  // bus_savestates:76
  assign n30583 = bus_din[47];
  // bus_savestates:76
  assign n30584 = bus_din[48];
  // bus_savestates:76
  assign n30585 = bus_din[49];
  // bus_savestates:76
  assign n30586 = bus_din[50];
  // bus_savestates:76
  assign n30587 = bus_din[51];
  // bus_savestates:76
  assign n30588 = bus_din[52];
  // bus_savestates:76
  assign n30589 = bus_din[53];
  // bus_savestates:74
  assign n30590 = {n30589, n30588, n30587, n30586, n30585, n30584, n30583, n30582, n30581, n30580, n30579, n30578, n30577, n30576, n30575, n30574, n30573, n30572, n30571, n30570, n30569, n30568, n30567, n30566, n30565, n30564, n30563, n30562, n30561, n30560, n30559, n30558, n30557, n30556, n30555, n30554, n30553, n30552, n30551, n30550, n30549, n30548, n30547, n30546, n30545, n30544, n30543, n30542, n30541, n30540, n30539, n30538, n30537, n30536};
  // bus_savestates:74
  assign n30591 = n30535 ? n30590 : dout_buffer;
  // bus_savestates:68
  assign n30593 = bus_rst ? 54'b000000000000000000000000000000000000000000000000000000 : n30591;
  // bus_savestates:88
  assign n30596 = din[0];
  // bus_savestates:88
  assign n30597 = bus_adr == adri;
  // bus_savestates:88
  assign n30598 = n30597 ? n30596 : 1'b0;
  // bus_savestates:88
  assign n30600 = din[1];
  // bus_savestates:88
  assign n30601 = bus_adr == adri;
  // bus_savestates:88
  assign n30602 = n30601 ? n30600 : 1'b0;
  // bus_savestates:88
  assign n30604 = din[2];
  // bus_savestates:88
  assign n30605 = bus_adr == adri;
  // bus_savestates:88
  assign n30606 = n30605 ? n30604 : 1'b0;
  // bus_savestates:88
  assign n30608 = din[3];
  // bus_savestates:88
  assign n30609 = bus_adr == adri;
  // bus_savestates:88
  assign n30610 = n30609 ? n30608 : 1'b0;
  // bus_savestates:88
  assign n30612 = din[4];
  // bus_savestates:88
  assign n30613 = bus_adr == adri;
  // bus_savestates:88
  assign n30614 = n30613 ? n30612 : 1'b0;
  // bus_savestates:88
  assign n30616 = din[5];
  // bus_savestates:88
  assign n30617 = bus_adr == adri;
  // bus_savestates:88
  assign n30618 = n30617 ? n30616 : 1'b0;
  // bus_savestates:88
  assign n30620 = din[6];
  // bus_savestates:88
  assign n30621 = bus_adr == adri;
  // bus_savestates:88
  assign n30622 = n30621 ? n30620 : 1'b0;
  // bus_savestates:88
  assign n30624 = din[7];
  // bus_savestates:88
  assign n30625 = bus_adr == adri;
  // bus_savestates:88
  assign n30626 = n30625 ? n30624 : 1'b0;
  // bus_savestates:88
  assign n30628 = din[8];
  // bus_savestates:88
  assign n30629 = bus_adr == adri;
  // bus_savestates:88
  assign n30630 = n30629 ? n30628 : 1'b0;
  // bus_savestates:88
  assign n30632 = din[9];
  // bus_savestates:88
  assign n30633 = bus_adr == adri;
  // bus_savestates:88
  assign n30634 = n30633 ? n30632 : 1'b0;
  // bus_savestates:88
  assign n30636 = din[10];
  // bus_savestates:88
  assign n30637 = bus_adr == adri;
  // bus_savestates:88
  assign n30638 = n30637 ? n30636 : 1'b0;
  // bus_savestates:88
  assign n30640 = din[11];
  // bus_savestates:88
  assign n30641 = bus_adr == adri;
  // bus_savestates:88
  assign n30642 = n30641 ? n30640 : 1'b0;
  // bus_savestates:88
  assign n30644 = din[12];
  // bus_savestates:88
  assign n30645 = bus_adr == adri;
  // bus_savestates:88
  assign n30646 = n30645 ? n30644 : 1'b0;
  // bus_savestates:88
  assign n30648 = din[13];
  // bus_savestates:88
  assign n30649 = bus_adr == adri;
  // bus_savestates:88
  assign n30650 = n30649 ? n30648 : 1'b0;
  // bus_savestates:88
  assign n30652 = din[14];
  // bus_savestates:88
  assign n30653 = bus_adr == adri;
  // bus_savestates:88
  assign n30654 = n30653 ? n30652 : 1'b0;
  // bus_savestates:88
  assign n30656 = din[15];
  // bus_savestates:88
  assign n30657 = bus_adr == adri;
  // bus_savestates:88
  assign n30658 = n30657 ? n30656 : 1'b0;
  // bus_savestates:88
  assign n30660 = din[16];
  // bus_savestates:88
  assign n30661 = bus_adr == adri;
  // bus_savestates:88
  assign n30662 = n30661 ? n30660 : 1'b0;
  // bus_savestates:88
  assign n30664 = din[17];
  // bus_savestates:88
  assign n30665 = bus_adr == adri;
  // bus_savestates:88
  assign n30666 = n30665 ? n30664 : 1'b0;
  // bus_savestates:88
  assign n30668 = din[18];
  // bus_savestates:88
  assign n30669 = bus_adr == adri;
  // bus_savestates:88
  assign n30670 = n30669 ? n30668 : 1'b0;
  // bus_savestates:88
  assign n30672 = din[19];
  // bus_savestates:88
  assign n30673 = bus_adr == adri;
  // bus_savestates:88
  assign n30674 = n30673 ? n30672 : 1'b0;
  // bus_savestates:88
  assign n30676 = din[20];
  // bus_savestates:88
  assign n30677 = bus_adr == adri;
  // bus_savestates:88
  assign n30678 = n30677 ? n30676 : 1'b0;
  // bus_savestates:88
  assign n30680 = din[21];
  // bus_savestates:88
  assign n30681 = bus_adr == adri;
  // bus_savestates:88
  assign n30682 = n30681 ? n30680 : 1'b0;
  // bus_savestates:88
  assign n30684 = din[22];
  // bus_savestates:88
  assign n30685 = bus_adr == adri;
  // bus_savestates:88
  assign n30686 = n30685 ? n30684 : 1'b0;
  // bus_savestates:88
  assign n30688 = din[23];
  // bus_savestates:88
  assign n30689 = bus_adr == adri;
  // bus_savestates:88
  assign n30690 = n30689 ? n30688 : 1'b0;
  // bus_savestates:88
  assign n30692 = din[24];
  // bus_savestates:88
  assign n30693 = bus_adr == adri;
  // bus_savestates:88
  assign n30694 = n30693 ? n30692 : 1'b0;
  // bus_savestates:88
  assign n30696 = din[25];
  // bus_savestates:88
  assign n30697 = bus_adr == adri;
  // bus_savestates:88
  assign n30698 = n30697 ? n30696 : 1'b0;
  // bus_savestates:88
  assign n30700 = din[26];
  // bus_savestates:88
  assign n30701 = bus_adr == adri;
  // bus_savestates:88
  assign n30702 = n30701 ? n30700 : 1'b0;
  // bus_savestates:88
  assign n30704 = din[27];
  // bus_savestates:88
  assign n30705 = bus_adr == adri;
  // bus_savestates:88
  assign n30706 = n30705 ? n30704 : 1'b0;
  // bus_savestates:88
  assign n30708 = din[28];
  // bus_savestates:88
  assign n30709 = bus_adr == adri;
  // bus_savestates:88
  assign n30710 = n30709 ? n30708 : 1'b0;
  // bus_savestates:88
  assign n30712 = din[29];
  // bus_savestates:88
  assign n30713 = bus_adr == adri;
  // bus_savestates:88
  assign n30714 = n30713 ? n30712 : 1'b0;
  // bus_savestates:88
  assign n30716 = din[30];
  // bus_savestates:88
  assign n30717 = bus_adr == adri;
  // bus_savestates:88
  assign n30718 = n30717 ? n30716 : 1'b0;
  // bus_savestates:88
  assign n30720 = din[31];
  // bus_savestates:88
  assign n30721 = bus_adr == adri;
  // bus_savestates:88
  assign n30722 = n30721 ? n30720 : 1'b0;
  // bus_savestates:88
  assign n30724 = din[32];
  // bus_savestates:88
  assign n30725 = bus_adr == adri;
  // bus_savestates:88
  assign n30726 = n30725 ? n30724 : 1'b0;
  // bus_savestates:88
  assign n30728 = din[33];
  // bus_savestates:88
  assign n30729 = bus_adr == adri;
  // bus_savestates:88
  assign n30730 = n30729 ? n30728 : 1'b0;
  // bus_savestates:88
  assign n30732 = din[34];
  // bus_savestates:88
  assign n30733 = bus_adr == adri;
  // bus_savestates:88
  assign n30734 = n30733 ? n30732 : 1'b0;
  // bus_savestates:88
  assign n30736 = din[35];
  // bus_savestates:88
  assign n30737 = bus_adr == adri;
  // bus_savestates:88
  assign n30738 = n30737 ? n30736 : 1'b0;
  // bus_savestates:88
  assign n30740 = din[36];
  // bus_savestates:88
  assign n30741 = bus_adr == adri;
  // bus_savestates:88
  assign n30742 = n30741 ? n30740 : 1'b0;
  // bus_savestates:88
  assign n30744 = din[37];
  // bus_savestates:88
  assign n30745 = bus_adr == adri;
  // bus_savestates:88
  assign n30746 = n30745 ? n30744 : 1'b0;
  // bus_savestates:88
  assign n30748 = din[38];
  // bus_savestates:88
  assign n30749 = bus_adr == adri;
  // bus_savestates:88
  assign n30750 = n30749 ? n30748 : 1'b0;
  // bus_savestates:88
  assign n30752 = din[39];
  // bus_savestates:88
  assign n30753 = bus_adr == adri;
  // bus_savestates:88
  assign n30754 = n30753 ? n30752 : 1'b0;
  // bus_savestates:88
  assign n30756 = din[40];
  // bus_savestates:88
  assign n30757 = bus_adr == adri;
  // bus_savestates:88
  assign n30758 = n30757 ? n30756 : 1'b0;
  // bus_savestates:88
  assign n30760 = din[41];
  // bus_savestates:88
  assign n30761 = bus_adr == adri;
  // bus_savestates:88
  assign n30762 = n30761 ? n30760 : 1'b0;
  // bus_savestates:88
  assign n30764 = din[42];
  // bus_savestates:88
  assign n30765 = bus_adr == adri;
  // bus_savestates:88
  assign n30766 = n30765 ? n30764 : 1'b0;
  // bus_savestates:88
  assign n30768 = din[43];
  // bus_savestates:88
  assign n30769 = bus_adr == adri;
  // bus_savestates:88
  assign n30770 = n30769 ? n30768 : 1'b0;
  // bus_savestates:88
  assign n30772 = din[44];
  // bus_savestates:88
  assign n30773 = bus_adr == adri;
  // bus_savestates:88
  assign n30774 = n30773 ? n30772 : 1'b0;
  // bus_savestates:88
  assign n30776 = din[45];
  // bus_savestates:88
  assign n30777 = bus_adr == adri;
  // bus_savestates:88
  assign n30778 = n30777 ? n30776 : 1'b0;
  // bus_savestates:88
  assign n30780 = din[46];
  // bus_savestates:88
  assign n30781 = bus_adr == adri;
  // bus_savestates:88
  assign n30782 = n30781 ? n30780 : 1'b0;
  // bus_savestates:88
  assign n30784 = din[47];
  // bus_savestates:88
  assign n30785 = bus_adr == adri;
  // bus_savestates:88
  assign n30786 = n30785 ? n30784 : 1'b0;
  // bus_savestates:88
  assign n30788 = din[48];
  // bus_savestates:88
  assign n30789 = bus_adr == adri;
  // bus_savestates:88
  assign n30790 = n30789 ? n30788 : 1'b0;
  // bus_savestates:88
  assign n30792 = din[49];
  // bus_savestates:88
  assign n30793 = bus_adr == adri;
  // bus_savestates:88
  assign n30794 = n30793 ? n30792 : 1'b0;
  // bus_savestates:88
  assign n30796 = din[50];
  // bus_savestates:88
  assign n30797 = bus_adr == adri;
  // bus_savestates:88
  assign n30798 = n30797 ? n30796 : 1'b0;
  // bus_savestates:88
  assign n30800 = din[51];
  // bus_savestates:88
  assign n30801 = bus_adr == adri;
  // bus_savestates:88
  assign n30802 = n30801 ? n30800 : 1'b0;
  // bus_savestates:88
  assign n30804 = din[52];
  // bus_savestates:88
  assign n30805 = bus_adr == adri;
  // bus_savestates:88
  assign n30806 = n30805 ? n30804 : 1'b0;
  // bus_savestates:88
  assign n30808 = din[53];
  // bus_savestates:88
  assign n30809 = bus_adr == adri;
  // bus_savestates:88
  assign n30810 = n30809 ? n30808 : 1'b0;
  // bus_savestates:48
  assign n30822 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n30810, n30806, n30802, n30798, n30794, n30790, n30786, n30782, n30778, n30774, n30770, n30766, n30762, n30758, n30754, n30750, n30746, n30742, n30738, n30734, n30730, n30726, n30722, n30718, n30714, n30710, n30706, n30702, n30698, n30694, n30690, n30686, n30682, n30678, n30674, n30670, n30666, n30662, n30658, n30654, n30650, n30646, n30642, n30638, n30634, n30630, n30626, n30622, n30618, n30614, n30610, n30606, n30602, n30598};
  // bus_savestates:66
  always @(posedge clk)
    n30823 <= n30593;
  initial
    n30823 = 54'b000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_2_669538d2b1
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [53:0] din,
   output [53:0] dout);
  wire [53:0] dout_buffer;
  wire [6:0] adri;
  wire n29692;
  wire n29693;
  wire n29694;
  wire n29695;
  wire n29696;
  wire n29697;
  wire n29698;
  wire n29699;
  wire n29700;
  wire n29701;
  wire n29702;
  wire n29703;
  wire n29704;
  wire n29705;
  wire n29706;
  wire n29707;
  wire n29708;
  wire n29709;
  wire n29710;
  wire n29711;
  wire n29712;
  wire n29713;
  wire n29714;
  wire n29715;
  wire n29716;
  wire n29717;
  wire n29718;
  wire n29719;
  wire n29720;
  wire n29721;
  wire n29722;
  wire n29723;
  wire n29724;
  wire n29725;
  wire n29726;
  wire n29727;
  wire n29728;
  wire n29729;
  wire n29730;
  wire n29731;
  wire n29732;
  wire n29733;
  wire n29734;
  wire n29735;
  wire n29736;
  wire n29737;
  wire n29738;
  wire n29739;
  wire n29740;
  wire n29741;
  wire n29742;
  wire n29743;
  wire n29744;
  wire n29745;
  wire n29746;
  wire n29747;
  wire [53:0] n29748;
  wire [53:0] n29749;
  wire [53:0] n29751;
  wire n29754;
  wire n29755;
  wire n29756;
  wire n29758;
  wire n29759;
  wire n29760;
  wire n29762;
  wire n29763;
  wire n29764;
  wire n29766;
  wire n29767;
  wire n29768;
  wire n29770;
  wire n29771;
  wire n29772;
  wire n29774;
  wire n29775;
  wire n29776;
  wire n29778;
  wire n29779;
  wire n29780;
  wire n29782;
  wire n29783;
  wire n29784;
  wire n29786;
  wire n29787;
  wire n29788;
  wire n29790;
  wire n29791;
  wire n29792;
  wire n29794;
  wire n29795;
  wire n29796;
  wire n29798;
  wire n29799;
  wire n29800;
  wire n29802;
  wire n29803;
  wire n29804;
  wire n29806;
  wire n29807;
  wire n29808;
  wire n29810;
  wire n29811;
  wire n29812;
  wire n29814;
  wire n29815;
  wire n29816;
  wire n29818;
  wire n29819;
  wire n29820;
  wire n29822;
  wire n29823;
  wire n29824;
  wire n29826;
  wire n29827;
  wire n29828;
  wire n29830;
  wire n29831;
  wire n29832;
  wire n29834;
  wire n29835;
  wire n29836;
  wire n29838;
  wire n29839;
  wire n29840;
  wire n29842;
  wire n29843;
  wire n29844;
  wire n29846;
  wire n29847;
  wire n29848;
  wire n29850;
  wire n29851;
  wire n29852;
  wire n29854;
  wire n29855;
  wire n29856;
  wire n29858;
  wire n29859;
  wire n29860;
  wire n29862;
  wire n29863;
  wire n29864;
  wire n29866;
  wire n29867;
  wire n29868;
  wire n29870;
  wire n29871;
  wire n29872;
  wire n29874;
  wire n29875;
  wire n29876;
  wire n29878;
  wire n29879;
  wire n29880;
  wire n29882;
  wire n29883;
  wire n29884;
  wire n29886;
  wire n29887;
  wire n29888;
  wire n29890;
  wire n29891;
  wire n29892;
  wire n29894;
  wire n29895;
  wire n29896;
  wire n29898;
  wire n29899;
  wire n29900;
  wire n29902;
  wire n29903;
  wire n29904;
  wire n29906;
  wire n29907;
  wire n29908;
  wire n29910;
  wire n29911;
  wire n29912;
  wire n29914;
  wire n29915;
  wire n29916;
  wire n29918;
  wire n29919;
  wire n29920;
  wire n29922;
  wire n29923;
  wire n29924;
  wire n29926;
  wire n29927;
  wire n29928;
  wire n29930;
  wire n29931;
  wire n29932;
  wire n29934;
  wire n29935;
  wire n29936;
  wire n29938;
  wire n29939;
  wire n29940;
  wire n29942;
  wire n29943;
  wire n29944;
  wire n29946;
  wire n29947;
  wire n29948;
  wire n29950;
  wire n29951;
  wire n29952;
  wire n29954;
  wire n29955;
  wire n29956;
  wire n29958;
  wire n29959;
  wire n29960;
  wire n29962;
  wire n29963;
  wire n29964;
  wire n29966;
  wire n29967;
  wire n29968;
  wire [63:0] n29980;
  reg [53:0] n29981;
  assign bus_dout = n29980; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n29981;
  // bus_savestates:58
  assign adri = 7'b0010010;
  // bus_savestates:74
  assign n29692 = bus_adr == adri;
  // bus_savestates:74
  assign n29693 = bus_wren & n29692;
  // bus_savestates:76
  assign n29694 = bus_din[0];
  // bus_savestates:76
  assign n29695 = bus_din[1];
  // bus_savestates:76
  assign n29696 = bus_din[2];
  // bus_savestates:76
  assign n29697 = bus_din[3];
  // bus_savestates:76
  assign n29698 = bus_din[4];
  // bus_savestates:76
  assign n29699 = bus_din[5];
  // bus_savestates:76
  assign n29700 = bus_din[6];
  // bus_savestates:76
  assign n29701 = bus_din[7];
  // bus_savestates:76
  assign n29702 = bus_din[8];
  // bus_savestates:76
  assign n29703 = bus_din[9];
  // bus_savestates:76
  assign n29704 = bus_din[10];
  // bus_savestates:76
  assign n29705 = bus_din[11];
  // bus_savestates:76
  assign n29706 = bus_din[12];
  // bus_savestates:76
  assign n29707 = bus_din[13];
  // bus_savestates:76
  assign n29708 = bus_din[14];
  // bus_savestates:76
  assign n29709 = bus_din[15];
  // bus_savestates:76
  assign n29710 = bus_din[16];
  // bus_savestates:76
  assign n29711 = bus_din[17];
  // bus_savestates:76
  assign n29712 = bus_din[18];
  // bus_savestates:76
  assign n29713 = bus_din[19];
  // bus_savestates:76
  assign n29714 = bus_din[20];
  // bus_savestates:76
  assign n29715 = bus_din[21];
  // bus_savestates:76
  assign n29716 = bus_din[22];
  // bus_savestates:76
  assign n29717 = bus_din[23];
  // bus_savestates:76
  assign n29718 = bus_din[24];
  // bus_savestates:76
  assign n29719 = bus_din[25];
  // bus_savestates:76
  assign n29720 = bus_din[26];
  // bus_savestates:76
  assign n29721 = bus_din[27];
  // bus_savestates:76
  assign n29722 = bus_din[28];
  // bus_savestates:76
  assign n29723 = bus_din[29];
  // bus_savestates:76
  assign n29724 = bus_din[30];
  // bus_savestates:76
  assign n29725 = bus_din[31];
  // bus_savestates:76
  assign n29726 = bus_din[32];
  // bus_savestates:76
  assign n29727 = bus_din[33];
  // bus_savestates:76
  assign n29728 = bus_din[34];
  // bus_savestates:76
  assign n29729 = bus_din[35];
  // bus_savestates:76
  assign n29730 = bus_din[36];
  // bus_savestates:76
  assign n29731 = bus_din[37];
  // bus_savestates:76
  assign n29732 = bus_din[38];
  // bus_savestates:76
  assign n29733 = bus_din[39];
  // bus_savestates:76
  assign n29734 = bus_din[40];
  // bus_savestates:76
  assign n29735 = bus_din[41];
  // bus_savestates:76
  assign n29736 = bus_din[42];
  // bus_savestates:76
  assign n29737 = bus_din[43];
  // bus_savestates:76
  assign n29738 = bus_din[44];
  // bus_savestates:76
  assign n29739 = bus_din[45];
  // bus_savestates:76
  assign n29740 = bus_din[46];
  // bus_savestates:76
  assign n29741 = bus_din[47];
  // bus_savestates:76
  assign n29742 = bus_din[48];
  // bus_savestates:76
  assign n29743 = bus_din[49];
  // bus_savestates:76
  assign n29744 = bus_din[50];
  // bus_savestates:76
  assign n29745 = bus_din[51];
  // bus_savestates:76
  assign n29746 = bus_din[52];
  // bus_savestates:76
  assign n29747 = bus_din[53];
  // bus_savestates:74
  assign n29748 = {n29747, n29746, n29745, n29744, n29743, n29742, n29741, n29740, n29739, n29738, n29737, n29736, n29735, n29734, n29733, n29732, n29731, n29730, n29729, n29728, n29727, n29726, n29725, n29724, n29723, n29722, n29721, n29720, n29719, n29718, n29717, n29716, n29715, n29714, n29713, n29712, n29711, n29710, n29709, n29708, n29707, n29706, n29705, n29704, n29703, n29702, n29701, n29700, n29699, n29698, n29697, n29696, n29695, n29694};
  // bus_savestates:74
  assign n29749 = n29693 ? n29748 : dout_buffer;
  // bus_savestates:68
  assign n29751 = bus_rst ? 54'b000000000000000000000000000000000000000000000000000000 : n29749;
  // bus_savestates:88
  assign n29754 = din[0];
  // bus_savestates:88
  assign n29755 = bus_adr == adri;
  // bus_savestates:88
  assign n29756 = n29755 ? n29754 : 1'b0;
  // bus_savestates:88
  assign n29758 = din[1];
  // bus_savestates:88
  assign n29759 = bus_adr == adri;
  // bus_savestates:88
  assign n29760 = n29759 ? n29758 : 1'b0;
  // bus_savestates:88
  assign n29762 = din[2];
  // bus_savestates:88
  assign n29763 = bus_adr == adri;
  // bus_savestates:88
  assign n29764 = n29763 ? n29762 : 1'b0;
  // bus_savestates:88
  assign n29766 = din[3];
  // bus_savestates:88
  assign n29767 = bus_adr == adri;
  // bus_savestates:88
  assign n29768 = n29767 ? n29766 : 1'b0;
  // bus_savestates:88
  assign n29770 = din[4];
  // bus_savestates:88
  assign n29771 = bus_adr == adri;
  // bus_savestates:88
  assign n29772 = n29771 ? n29770 : 1'b0;
  // bus_savestates:88
  assign n29774 = din[5];
  // bus_savestates:88
  assign n29775 = bus_adr == adri;
  // bus_savestates:88
  assign n29776 = n29775 ? n29774 : 1'b0;
  // bus_savestates:88
  assign n29778 = din[6];
  // bus_savestates:88
  assign n29779 = bus_adr == adri;
  // bus_savestates:88
  assign n29780 = n29779 ? n29778 : 1'b0;
  // bus_savestates:88
  assign n29782 = din[7];
  // bus_savestates:88
  assign n29783 = bus_adr == adri;
  // bus_savestates:88
  assign n29784 = n29783 ? n29782 : 1'b0;
  // bus_savestates:88
  assign n29786 = din[8];
  // bus_savestates:88
  assign n29787 = bus_adr == adri;
  // bus_savestates:88
  assign n29788 = n29787 ? n29786 : 1'b0;
  // bus_savestates:88
  assign n29790 = din[9];
  // bus_savestates:88
  assign n29791 = bus_adr == adri;
  // bus_savestates:88
  assign n29792 = n29791 ? n29790 : 1'b0;
  // bus_savestates:88
  assign n29794 = din[10];
  // bus_savestates:88
  assign n29795 = bus_adr == adri;
  // bus_savestates:88
  assign n29796 = n29795 ? n29794 : 1'b0;
  // bus_savestates:88
  assign n29798 = din[11];
  // bus_savestates:88
  assign n29799 = bus_adr == adri;
  // bus_savestates:88
  assign n29800 = n29799 ? n29798 : 1'b0;
  // bus_savestates:88
  assign n29802 = din[12];
  // bus_savestates:88
  assign n29803 = bus_adr == adri;
  // bus_savestates:88
  assign n29804 = n29803 ? n29802 : 1'b0;
  // bus_savestates:88
  assign n29806 = din[13];
  // bus_savestates:88
  assign n29807 = bus_adr == adri;
  // bus_savestates:88
  assign n29808 = n29807 ? n29806 : 1'b0;
  // bus_savestates:88
  assign n29810 = din[14];
  // bus_savestates:88
  assign n29811 = bus_adr == adri;
  // bus_savestates:88
  assign n29812 = n29811 ? n29810 : 1'b0;
  // bus_savestates:88
  assign n29814 = din[15];
  // bus_savestates:88
  assign n29815 = bus_adr == adri;
  // bus_savestates:88
  assign n29816 = n29815 ? n29814 : 1'b0;
  // bus_savestates:88
  assign n29818 = din[16];
  // bus_savestates:88
  assign n29819 = bus_adr == adri;
  // bus_savestates:88
  assign n29820 = n29819 ? n29818 : 1'b0;
  // bus_savestates:88
  assign n29822 = din[17];
  // bus_savestates:88
  assign n29823 = bus_adr == adri;
  // bus_savestates:88
  assign n29824 = n29823 ? n29822 : 1'b0;
  // bus_savestates:88
  assign n29826 = din[18];
  // bus_savestates:88
  assign n29827 = bus_adr == adri;
  // bus_savestates:88
  assign n29828 = n29827 ? n29826 : 1'b0;
  // bus_savestates:88
  assign n29830 = din[19];
  // bus_savestates:88
  assign n29831 = bus_adr == adri;
  // bus_savestates:88
  assign n29832 = n29831 ? n29830 : 1'b0;
  // bus_savestates:88
  assign n29834 = din[20];
  // bus_savestates:88
  assign n29835 = bus_adr == adri;
  // bus_savestates:88
  assign n29836 = n29835 ? n29834 : 1'b0;
  // bus_savestates:88
  assign n29838 = din[21];
  // bus_savestates:88
  assign n29839 = bus_adr == adri;
  // bus_savestates:88
  assign n29840 = n29839 ? n29838 : 1'b0;
  // bus_savestates:88
  assign n29842 = din[22];
  // bus_savestates:88
  assign n29843 = bus_adr == adri;
  // bus_savestates:88
  assign n29844 = n29843 ? n29842 : 1'b0;
  // bus_savestates:88
  assign n29846 = din[23];
  // bus_savestates:88
  assign n29847 = bus_adr == adri;
  // bus_savestates:88
  assign n29848 = n29847 ? n29846 : 1'b0;
  // bus_savestates:88
  assign n29850 = din[24];
  // bus_savestates:88
  assign n29851 = bus_adr == adri;
  // bus_savestates:88
  assign n29852 = n29851 ? n29850 : 1'b0;
  // bus_savestates:88
  assign n29854 = din[25];
  // bus_savestates:88
  assign n29855 = bus_adr == adri;
  // bus_savestates:88
  assign n29856 = n29855 ? n29854 : 1'b0;
  // bus_savestates:88
  assign n29858 = din[26];
  // bus_savestates:88
  assign n29859 = bus_adr == adri;
  // bus_savestates:88
  assign n29860 = n29859 ? n29858 : 1'b0;
  // bus_savestates:88
  assign n29862 = din[27];
  // bus_savestates:88
  assign n29863 = bus_adr == adri;
  // bus_savestates:88
  assign n29864 = n29863 ? n29862 : 1'b0;
  // bus_savestates:88
  assign n29866 = din[28];
  // bus_savestates:88
  assign n29867 = bus_adr == adri;
  // bus_savestates:88
  assign n29868 = n29867 ? n29866 : 1'b0;
  // bus_savestates:88
  assign n29870 = din[29];
  // bus_savestates:88
  assign n29871 = bus_adr == adri;
  // bus_savestates:88
  assign n29872 = n29871 ? n29870 : 1'b0;
  // bus_savestates:88
  assign n29874 = din[30];
  // bus_savestates:88
  assign n29875 = bus_adr == adri;
  // bus_savestates:88
  assign n29876 = n29875 ? n29874 : 1'b0;
  // bus_savestates:88
  assign n29878 = din[31];
  // bus_savestates:88
  assign n29879 = bus_adr == adri;
  // bus_savestates:88
  assign n29880 = n29879 ? n29878 : 1'b0;
  // bus_savestates:88
  assign n29882 = din[32];
  // bus_savestates:88
  assign n29883 = bus_adr == adri;
  // bus_savestates:88
  assign n29884 = n29883 ? n29882 : 1'b0;
  // bus_savestates:88
  assign n29886 = din[33];
  // bus_savestates:88
  assign n29887 = bus_adr == adri;
  // bus_savestates:88
  assign n29888 = n29887 ? n29886 : 1'b0;
  // bus_savestates:88
  assign n29890 = din[34];
  // bus_savestates:88
  assign n29891 = bus_adr == adri;
  // bus_savestates:88
  assign n29892 = n29891 ? n29890 : 1'b0;
  // bus_savestates:88
  assign n29894 = din[35];
  // bus_savestates:88
  assign n29895 = bus_adr == adri;
  // bus_savestates:88
  assign n29896 = n29895 ? n29894 : 1'b0;
  // bus_savestates:88
  assign n29898 = din[36];
  // bus_savestates:88
  assign n29899 = bus_adr == adri;
  // bus_savestates:88
  assign n29900 = n29899 ? n29898 : 1'b0;
  // bus_savestates:88
  assign n29902 = din[37];
  // bus_savestates:88
  assign n29903 = bus_adr == adri;
  // bus_savestates:88
  assign n29904 = n29903 ? n29902 : 1'b0;
  // bus_savestates:88
  assign n29906 = din[38];
  // bus_savestates:88
  assign n29907 = bus_adr == adri;
  // bus_savestates:88
  assign n29908 = n29907 ? n29906 : 1'b0;
  // bus_savestates:88
  assign n29910 = din[39];
  // bus_savestates:88
  assign n29911 = bus_adr == adri;
  // bus_savestates:88
  assign n29912 = n29911 ? n29910 : 1'b0;
  // bus_savestates:88
  assign n29914 = din[40];
  // bus_savestates:88
  assign n29915 = bus_adr == adri;
  // bus_savestates:88
  assign n29916 = n29915 ? n29914 : 1'b0;
  // bus_savestates:88
  assign n29918 = din[41];
  // bus_savestates:88
  assign n29919 = bus_adr == adri;
  // bus_savestates:88
  assign n29920 = n29919 ? n29918 : 1'b0;
  // bus_savestates:88
  assign n29922 = din[42];
  // bus_savestates:88
  assign n29923 = bus_adr == adri;
  // bus_savestates:88
  assign n29924 = n29923 ? n29922 : 1'b0;
  // bus_savestates:88
  assign n29926 = din[43];
  // bus_savestates:88
  assign n29927 = bus_adr == adri;
  // bus_savestates:88
  assign n29928 = n29927 ? n29926 : 1'b0;
  // bus_savestates:88
  assign n29930 = din[44];
  // bus_savestates:88
  assign n29931 = bus_adr == adri;
  // bus_savestates:88
  assign n29932 = n29931 ? n29930 : 1'b0;
  // bus_savestates:88
  assign n29934 = din[45];
  // bus_savestates:88
  assign n29935 = bus_adr == adri;
  // bus_savestates:88
  assign n29936 = n29935 ? n29934 : 1'b0;
  // bus_savestates:88
  assign n29938 = din[46];
  // bus_savestates:88
  assign n29939 = bus_adr == adri;
  // bus_savestates:88
  assign n29940 = n29939 ? n29938 : 1'b0;
  // bus_savestates:88
  assign n29942 = din[47];
  // bus_savestates:88
  assign n29943 = bus_adr == adri;
  // bus_savestates:88
  assign n29944 = n29943 ? n29942 : 1'b0;
  // bus_savestates:88
  assign n29946 = din[48];
  // bus_savestates:88
  assign n29947 = bus_adr == adri;
  // bus_savestates:88
  assign n29948 = n29947 ? n29946 : 1'b0;
  // bus_savestates:88
  assign n29950 = din[49];
  // bus_savestates:88
  assign n29951 = bus_adr == adri;
  // bus_savestates:88
  assign n29952 = n29951 ? n29950 : 1'b0;
  // bus_savestates:88
  assign n29954 = din[50];
  // bus_savestates:88
  assign n29955 = bus_adr == adri;
  // bus_savestates:88
  assign n29956 = n29955 ? n29954 : 1'b0;
  // bus_savestates:88
  assign n29958 = din[51];
  // bus_savestates:88
  assign n29959 = bus_adr == adri;
  // bus_savestates:88
  assign n29960 = n29959 ? n29958 : 1'b0;
  // bus_savestates:88
  assign n29962 = din[52];
  // bus_savestates:88
  assign n29963 = bus_adr == adri;
  // bus_savestates:88
  assign n29964 = n29963 ? n29962 : 1'b0;
  // bus_savestates:88
  assign n29966 = din[53];
  // bus_savestates:88
  assign n29967 = bus_adr == adri;
  // bus_savestates:88
  assign n29968 = n29967 ? n29966 : 1'b0;
  // bus_savestates:48
  assign n29980 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n29968, n29964, n29960, n29956, n29952, n29948, n29944, n29940, n29936, n29932, n29928, n29924, n29920, n29916, n29912, n29908, n29904, n29900, n29896, n29892, n29888, n29884, n29880, n29876, n29872, n29868, n29864, n29860, n29856, n29852, n29848, n29844, n29840, n29836, n29832, n29828, n29824, n29820, n29816, n29812, n29808, n29804, n29800, n29796, n29792, n29788, n29784, n29780, n29776, n29772, n29768, n29764, n29760, n29756};
  // bus_savestates:66
  always @(posedge clk)
    n29981 <= n29751;
  initial
    n29981 = 54'b000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_1_669538d2b1
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [53:0] din,
   output [53:0] dout);
  wire [53:0] dout_buffer;
  wire [6:0] adri;
  wire n28850;
  wire n28851;
  wire n28852;
  wire n28853;
  wire n28854;
  wire n28855;
  wire n28856;
  wire n28857;
  wire n28858;
  wire n28859;
  wire n28860;
  wire n28861;
  wire n28862;
  wire n28863;
  wire n28864;
  wire n28865;
  wire n28866;
  wire n28867;
  wire n28868;
  wire n28869;
  wire n28870;
  wire n28871;
  wire n28872;
  wire n28873;
  wire n28874;
  wire n28875;
  wire n28876;
  wire n28877;
  wire n28878;
  wire n28879;
  wire n28880;
  wire n28881;
  wire n28882;
  wire n28883;
  wire n28884;
  wire n28885;
  wire n28886;
  wire n28887;
  wire n28888;
  wire n28889;
  wire n28890;
  wire n28891;
  wire n28892;
  wire n28893;
  wire n28894;
  wire n28895;
  wire n28896;
  wire n28897;
  wire n28898;
  wire n28899;
  wire n28900;
  wire n28901;
  wire n28902;
  wire n28903;
  wire n28904;
  wire n28905;
  wire [53:0] n28906;
  wire [53:0] n28907;
  wire [53:0] n28909;
  wire n28912;
  wire n28913;
  wire n28914;
  wire n28916;
  wire n28917;
  wire n28918;
  wire n28920;
  wire n28921;
  wire n28922;
  wire n28924;
  wire n28925;
  wire n28926;
  wire n28928;
  wire n28929;
  wire n28930;
  wire n28932;
  wire n28933;
  wire n28934;
  wire n28936;
  wire n28937;
  wire n28938;
  wire n28940;
  wire n28941;
  wire n28942;
  wire n28944;
  wire n28945;
  wire n28946;
  wire n28948;
  wire n28949;
  wire n28950;
  wire n28952;
  wire n28953;
  wire n28954;
  wire n28956;
  wire n28957;
  wire n28958;
  wire n28960;
  wire n28961;
  wire n28962;
  wire n28964;
  wire n28965;
  wire n28966;
  wire n28968;
  wire n28969;
  wire n28970;
  wire n28972;
  wire n28973;
  wire n28974;
  wire n28976;
  wire n28977;
  wire n28978;
  wire n28980;
  wire n28981;
  wire n28982;
  wire n28984;
  wire n28985;
  wire n28986;
  wire n28988;
  wire n28989;
  wire n28990;
  wire n28992;
  wire n28993;
  wire n28994;
  wire n28996;
  wire n28997;
  wire n28998;
  wire n29000;
  wire n29001;
  wire n29002;
  wire n29004;
  wire n29005;
  wire n29006;
  wire n29008;
  wire n29009;
  wire n29010;
  wire n29012;
  wire n29013;
  wire n29014;
  wire n29016;
  wire n29017;
  wire n29018;
  wire n29020;
  wire n29021;
  wire n29022;
  wire n29024;
  wire n29025;
  wire n29026;
  wire n29028;
  wire n29029;
  wire n29030;
  wire n29032;
  wire n29033;
  wire n29034;
  wire n29036;
  wire n29037;
  wire n29038;
  wire n29040;
  wire n29041;
  wire n29042;
  wire n29044;
  wire n29045;
  wire n29046;
  wire n29048;
  wire n29049;
  wire n29050;
  wire n29052;
  wire n29053;
  wire n29054;
  wire n29056;
  wire n29057;
  wire n29058;
  wire n29060;
  wire n29061;
  wire n29062;
  wire n29064;
  wire n29065;
  wire n29066;
  wire n29068;
  wire n29069;
  wire n29070;
  wire n29072;
  wire n29073;
  wire n29074;
  wire n29076;
  wire n29077;
  wire n29078;
  wire n29080;
  wire n29081;
  wire n29082;
  wire n29084;
  wire n29085;
  wire n29086;
  wire n29088;
  wire n29089;
  wire n29090;
  wire n29092;
  wire n29093;
  wire n29094;
  wire n29096;
  wire n29097;
  wire n29098;
  wire n29100;
  wire n29101;
  wire n29102;
  wire n29104;
  wire n29105;
  wire n29106;
  wire n29108;
  wire n29109;
  wire n29110;
  wire n29112;
  wire n29113;
  wire n29114;
  wire n29116;
  wire n29117;
  wire n29118;
  wire n29120;
  wire n29121;
  wire n29122;
  wire n29124;
  wire n29125;
  wire n29126;
  wire [63:0] n29138;
  reg [53:0] n29139;
  assign bus_dout = n29138; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n29139;
  // bus_savestates:58
  assign adri = 7'b0010001;
  // bus_savestates:74
  assign n28850 = bus_adr == adri;
  // bus_savestates:74
  assign n28851 = bus_wren & n28850;
  // bus_savestates:76
  assign n28852 = bus_din[0];
  // bus_savestates:76
  assign n28853 = bus_din[1];
  // bus_savestates:76
  assign n28854 = bus_din[2];
  // bus_savestates:76
  assign n28855 = bus_din[3];
  // bus_savestates:76
  assign n28856 = bus_din[4];
  // bus_savestates:76
  assign n28857 = bus_din[5];
  // bus_savestates:76
  assign n28858 = bus_din[6];
  // bus_savestates:76
  assign n28859 = bus_din[7];
  // bus_savestates:76
  assign n28860 = bus_din[8];
  // bus_savestates:76
  assign n28861 = bus_din[9];
  // bus_savestates:76
  assign n28862 = bus_din[10];
  // bus_savestates:76
  assign n28863 = bus_din[11];
  // bus_savestates:76
  assign n28864 = bus_din[12];
  // bus_savestates:76
  assign n28865 = bus_din[13];
  // bus_savestates:76
  assign n28866 = bus_din[14];
  // bus_savestates:76
  assign n28867 = bus_din[15];
  // bus_savestates:76
  assign n28868 = bus_din[16];
  // bus_savestates:76
  assign n28869 = bus_din[17];
  // bus_savestates:76
  assign n28870 = bus_din[18];
  // bus_savestates:76
  assign n28871 = bus_din[19];
  // bus_savestates:76
  assign n28872 = bus_din[20];
  // bus_savestates:76
  assign n28873 = bus_din[21];
  // bus_savestates:76
  assign n28874 = bus_din[22];
  // bus_savestates:76
  assign n28875 = bus_din[23];
  // bus_savestates:76
  assign n28876 = bus_din[24];
  // bus_savestates:76
  assign n28877 = bus_din[25];
  // bus_savestates:76
  assign n28878 = bus_din[26];
  // bus_savestates:76
  assign n28879 = bus_din[27];
  // bus_savestates:76
  assign n28880 = bus_din[28];
  // bus_savestates:76
  assign n28881 = bus_din[29];
  // bus_savestates:76
  assign n28882 = bus_din[30];
  // bus_savestates:76
  assign n28883 = bus_din[31];
  // bus_savestates:76
  assign n28884 = bus_din[32];
  // bus_savestates:76
  assign n28885 = bus_din[33];
  // bus_savestates:76
  assign n28886 = bus_din[34];
  // bus_savestates:76
  assign n28887 = bus_din[35];
  // bus_savestates:76
  assign n28888 = bus_din[36];
  // bus_savestates:76
  assign n28889 = bus_din[37];
  // bus_savestates:76
  assign n28890 = bus_din[38];
  // bus_savestates:76
  assign n28891 = bus_din[39];
  // bus_savestates:76
  assign n28892 = bus_din[40];
  // bus_savestates:76
  assign n28893 = bus_din[41];
  // bus_savestates:76
  assign n28894 = bus_din[42];
  // bus_savestates:76
  assign n28895 = bus_din[43];
  // bus_savestates:76
  assign n28896 = bus_din[44];
  // bus_savestates:76
  assign n28897 = bus_din[45];
  // bus_savestates:76
  assign n28898 = bus_din[46];
  // bus_savestates:76
  assign n28899 = bus_din[47];
  // bus_savestates:76
  assign n28900 = bus_din[48];
  // bus_savestates:76
  assign n28901 = bus_din[49];
  // bus_savestates:76
  assign n28902 = bus_din[50];
  // bus_savestates:76
  assign n28903 = bus_din[51];
  // bus_savestates:76
  assign n28904 = bus_din[52];
  // bus_savestates:76
  assign n28905 = bus_din[53];
  // bus_savestates:74
  assign n28906 = {n28905, n28904, n28903, n28902, n28901, n28900, n28899, n28898, n28897, n28896, n28895, n28894, n28893, n28892, n28891, n28890, n28889, n28888, n28887, n28886, n28885, n28884, n28883, n28882, n28881, n28880, n28879, n28878, n28877, n28876, n28875, n28874, n28873, n28872, n28871, n28870, n28869, n28868, n28867, n28866, n28865, n28864, n28863, n28862, n28861, n28860, n28859, n28858, n28857, n28856, n28855, n28854, n28853, n28852};
  // bus_savestates:74
  assign n28907 = n28851 ? n28906 : dout_buffer;
  // bus_savestates:68
  assign n28909 = bus_rst ? 54'b000000000000000000000000000000000000000000000000000000 : n28907;
  // bus_savestates:88
  assign n28912 = din[0];
  // bus_savestates:88
  assign n28913 = bus_adr == adri;
  // bus_savestates:88
  assign n28914 = n28913 ? n28912 : 1'b0;
  // bus_savestates:88
  assign n28916 = din[1];
  // bus_savestates:88
  assign n28917 = bus_adr == adri;
  // bus_savestates:88
  assign n28918 = n28917 ? n28916 : 1'b0;
  // bus_savestates:88
  assign n28920 = din[2];
  // bus_savestates:88
  assign n28921 = bus_adr == adri;
  // bus_savestates:88
  assign n28922 = n28921 ? n28920 : 1'b0;
  // bus_savestates:88
  assign n28924 = din[3];
  // bus_savestates:88
  assign n28925 = bus_adr == adri;
  // bus_savestates:88
  assign n28926 = n28925 ? n28924 : 1'b0;
  // bus_savestates:88
  assign n28928 = din[4];
  // bus_savestates:88
  assign n28929 = bus_adr == adri;
  // bus_savestates:88
  assign n28930 = n28929 ? n28928 : 1'b0;
  // bus_savestates:88
  assign n28932 = din[5];
  // bus_savestates:88
  assign n28933 = bus_adr == adri;
  // bus_savestates:88
  assign n28934 = n28933 ? n28932 : 1'b0;
  // bus_savestates:88
  assign n28936 = din[6];
  // bus_savestates:88
  assign n28937 = bus_adr == adri;
  // bus_savestates:88
  assign n28938 = n28937 ? n28936 : 1'b0;
  // bus_savestates:88
  assign n28940 = din[7];
  // bus_savestates:88
  assign n28941 = bus_adr == adri;
  // bus_savestates:88
  assign n28942 = n28941 ? n28940 : 1'b0;
  // bus_savestates:88
  assign n28944 = din[8];
  // bus_savestates:88
  assign n28945 = bus_adr == adri;
  // bus_savestates:88
  assign n28946 = n28945 ? n28944 : 1'b0;
  // bus_savestates:88
  assign n28948 = din[9];
  // bus_savestates:88
  assign n28949 = bus_adr == adri;
  // bus_savestates:88
  assign n28950 = n28949 ? n28948 : 1'b0;
  // bus_savestates:88
  assign n28952 = din[10];
  // bus_savestates:88
  assign n28953 = bus_adr == adri;
  // bus_savestates:88
  assign n28954 = n28953 ? n28952 : 1'b0;
  // bus_savestates:88
  assign n28956 = din[11];
  // bus_savestates:88
  assign n28957 = bus_adr == adri;
  // bus_savestates:88
  assign n28958 = n28957 ? n28956 : 1'b0;
  // bus_savestates:88
  assign n28960 = din[12];
  // bus_savestates:88
  assign n28961 = bus_adr == adri;
  // bus_savestates:88
  assign n28962 = n28961 ? n28960 : 1'b0;
  // bus_savestates:88
  assign n28964 = din[13];
  // bus_savestates:88
  assign n28965 = bus_adr == adri;
  // bus_savestates:88
  assign n28966 = n28965 ? n28964 : 1'b0;
  // bus_savestates:88
  assign n28968 = din[14];
  // bus_savestates:88
  assign n28969 = bus_adr == adri;
  // bus_savestates:88
  assign n28970 = n28969 ? n28968 : 1'b0;
  // bus_savestates:88
  assign n28972 = din[15];
  // bus_savestates:88
  assign n28973 = bus_adr == adri;
  // bus_savestates:88
  assign n28974 = n28973 ? n28972 : 1'b0;
  // bus_savestates:88
  assign n28976 = din[16];
  // bus_savestates:88
  assign n28977 = bus_adr == adri;
  // bus_savestates:88
  assign n28978 = n28977 ? n28976 : 1'b0;
  // bus_savestates:88
  assign n28980 = din[17];
  // bus_savestates:88
  assign n28981 = bus_adr == adri;
  // bus_savestates:88
  assign n28982 = n28981 ? n28980 : 1'b0;
  // bus_savestates:88
  assign n28984 = din[18];
  // bus_savestates:88
  assign n28985 = bus_adr == adri;
  // bus_savestates:88
  assign n28986 = n28985 ? n28984 : 1'b0;
  // bus_savestates:88
  assign n28988 = din[19];
  // bus_savestates:88
  assign n28989 = bus_adr == adri;
  // bus_savestates:88
  assign n28990 = n28989 ? n28988 : 1'b0;
  // bus_savestates:88
  assign n28992 = din[20];
  // bus_savestates:88
  assign n28993 = bus_adr == adri;
  // bus_savestates:88
  assign n28994 = n28993 ? n28992 : 1'b0;
  // bus_savestates:88
  assign n28996 = din[21];
  // bus_savestates:88
  assign n28997 = bus_adr == adri;
  // bus_savestates:88
  assign n28998 = n28997 ? n28996 : 1'b0;
  // bus_savestates:88
  assign n29000 = din[22];
  // bus_savestates:88
  assign n29001 = bus_adr == adri;
  // bus_savestates:88
  assign n29002 = n29001 ? n29000 : 1'b0;
  // bus_savestates:88
  assign n29004 = din[23];
  // bus_savestates:88
  assign n29005 = bus_adr == adri;
  // bus_savestates:88
  assign n29006 = n29005 ? n29004 : 1'b0;
  // bus_savestates:88
  assign n29008 = din[24];
  // bus_savestates:88
  assign n29009 = bus_adr == adri;
  // bus_savestates:88
  assign n29010 = n29009 ? n29008 : 1'b0;
  // bus_savestates:88
  assign n29012 = din[25];
  // bus_savestates:88
  assign n29013 = bus_adr == adri;
  // bus_savestates:88
  assign n29014 = n29013 ? n29012 : 1'b0;
  // bus_savestates:88
  assign n29016 = din[26];
  // bus_savestates:88
  assign n29017 = bus_adr == adri;
  // bus_savestates:88
  assign n29018 = n29017 ? n29016 : 1'b0;
  // bus_savestates:88
  assign n29020 = din[27];
  // bus_savestates:88
  assign n29021 = bus_adr == adri;
  // bus_savestates:88
  assign n29022 = n29021 ? n29020 : 1'b0;
  // bus_savestates:88
  assign n29024 = din[28];
  // bus_savestates:88
  assign n29025 = bus_adr == adri;
  // bus_savestates:88
  assign n29026 = n29025 ? n29024 : 1'b0;
  // bus_savestates:88
  assign n29028 = din[29];
  // bus_savestates:88
  assign n29029 = bus_adr == adri;
  // bus_savestates:88
  assign n29030 = n29029 ? n29028 : 1'b0;
  // bus_savestates:88
  assign n29032 = din[30];
  // bus_savestates:88
  assign n29033 = bus_adr == adri;
  // bus_savestates:88
  assign n29034 = n29033 ? n29032 : 1'b0;
  // bus_savestates:88
  assign n29036 = din[31];
  // bus_savestates:88
  assign n29037 = bus_adr == adri;
  // bus_savestates:88
  assign n29038 = n29037 ? n29036 : 1'b0;
  // bus_savestates:88
  assign n29040 = din[32];
  // bus_savestates:88
  assign n29041 = bus_adr == adri;
  // bus_savestates:88
  assign n29042 = n29041 ? n29040 : 1'b0;
  // bus_savestates:88
  assign n29044 = din[33];
  // bus_savestates:88
  assign n29045 = bus_adr == adri;
  // bus_savestates:88
  assign n29046 = n29045 ? n29044 : 1'b0;
  // bus_savestates:88
  assign n29048 = din[34];
  // bus_savestates:88
  assign n29049 = bus_adr == adri;
  // bus_savestates:88
  assign n29050 = n29049 ? n29048 : 1'b0;
  // bus_savestates:88
  assign n29052 = din[35];
  // bus_savestates:88
  assign n29053 = bus_adr == adri;
  // bus_savestates:88
  assign n29054 = n29053 ? n29052 : 1'b0;
  // bus_savestates:88
  assign n29056 = din[36];
  // bus_savestates:88
  assign n29057 = bus_adr == adri;
  // bus_savestates:88
  assign n29058 = n29057 ? n29056 : 1'b0;
  // bus_savestates:88
  assign n29060 = din[37];
  // bus_savestates:88
  assign n29061 = bus_adr == adri;
  // bus_savestates:88
  assign n29062 = n29061 ? n29060 : 1'b0;
  // bus_savestates:88
  assign n29064 = din[38];
  // bus_savestates:88
  assign n29065 = bus_adr == adri;
  // bus_savestates:88
  assign n29066 = n29065 ? n29064 : 1'b0;
  // bus_savestates:88
  assign n29068 = din[39];
  // bus_savestates:88
  assign n29069 = bus_adr == adri;
  // bus_savestates:88
  assign n29070 = n29069 ? n29068 : 1'b0;
  // bus_savestates:88
  assign n29072 = din[40];
  // bus_savestates:88
  assign n29073 = bus_adr == adri;
  // bus_savestates:88
  assign n29074 = n29073 ? n29072 : 1'b0;
  // bus_savestates:88
  assign n29076 = din[41];
  // bus_savestates:88
  assign n29077 = bus_adr == adri;
  // bus_savestates:88
  assign n29078 = n29077 ? n29076 : 1'b0;
  // bus_savestates:88
  assign n29080 = din[42];
  // bus_savestates:88
  assign n29081 = bus_adr == adri;
  // bus_savestates:88
  assign n29082 = n29081 ? n29080 : 1'b0;
  // bus_savestates:88
  assign n29084 = din[43];
  // bus_savestates:88
  assign n29085 = bus_adr == adri;
  // bus_savestates:88
  assign n29086 = n29085 ? n29084 : 1'b0;
  // bus_savestates:88
  assign n29088 = din[44];
  // bus_savestates:88
  assign n29089 = bus_adr == adri;
  // bus_savestates:88
  assign n29090 = n29089 ? n29088 : 1'b0;
  // bus_savestates:88
  assign n29092 = din[45];
  // bus_savestates:88
  assign n29093 = bus_adr == adri;
  // bus_savestates:88
  assign n29094 = n29093 ? n29092 : 1'b0;
  // bus_savestates:88
  assign n29096 = din[46];
  // bus_savestates:88
  assign n29097 = bus_adr == adri;
  // bus_savestates:88
  assign n29098 = n29097 ? n29096 : 1'b0;
  // bus_savestates:88
  assign n29100 = din[47];
  // bus_savestates:88
  assign n29101 = bus_adr == adri;
  // bus_savestates:88
  assign n29102 = n29101 ? n29100 : 1'b0;
  // bus_savestates:88
  assign n29104 = din[48];
  // bus_savestates:88
  assign n29105 = bus_adr == adri;
  // bus_savestates:88
  assign n29106 = n29105 ? n29104 : 1'b0;
  // bus_savestates:88
  assign n29108 = din[49];
  // bus_savestates:88
  assign n29109 = bus_adr == adri;
  // bus_savestates:88
  assign n29110 = n29109 ? n29108 : 1'b0;
  // bus_savestates:88
  assign n29112 = din[50];
  // bus_savestates:88
  assign n29113 = bus_adr == adri;
  // bus_savestates:88
  assign n29114 = n29113 ? n29112 : 1'b0;
  // bus_savestates:88
  assign n29116 = din[51];
  // bus_savestates:88
  assign n29117 = bus_adr == adri;
  // bus_savestates:88
  assign n29118 = n29117 ? n29116 : 1'b0;
  // bus_savestates:88
  assign n29120 = din[52];
  // bus_savestates:88
  assign n29121 = bus_adr == adri;
  // bus_savestates:88
  assign n29122 = n29121 ? n29120 : 1'b0;
  // bus_savestates:88
  assign n29124 = din[53];
  // bus_savestates:88
  assign n29125 = bus_adr == adri;
  // bus_savestates:88
  assign n29126 = n29125 ? n29124 : 1'b0;
  // bus_savestates:48
  assign n29138 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n29126, n29122, n29118, n29114, n29110, n29106, n29102, n29098, n29094, n29090, n29086, n29082, n29078, n29074, n29070, n29066, n29062, n29058, n29054, n29050, n29046, n29042, n29038, n29034, n29030, n29026, n29022, n29018, n29014, n29010, n29006, n29002, n28998, n28994, n28990, n28986, n28982, n28978, n28974, n28970, n28966, n28962, n28958, n28954, n28950, n28946, n28942, n28938, n28934, n28930, n28926, n28922, n28918, n28914};
  // bus_savestates:66
  always @(posedge clk)
    n29139 <= n28909;
  initial
    n29139 = 54'b000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_0_669538d2b1
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [53:0] din,
   output [53:0] dout);
  wire [53:0] dout_buffer;
  wire [6:0] adri;
  wire n28008;
  wire n28009;
  wire n28010;
  wire n28011;
  wire n28012;
  wire n28013;
  wire n28014;
  wire n28015;
  wire n28016;
  wire n28017;
  wire n28018;
  wire n28019;
  wire n28020;
  wire n28021;
  wire n28022;
  wire n28023;
  wire n28024;
  wire n28025;
  wire n28026;
  wire n28027;
  wire n28028;
  wire n28029;
  wire n28030;
  wire n28031;
  wire n28032;
  wire n28033;
  wire n28034;
  wire n28035;
  wire n28036;
  wire n28037;
  wire n28038;
  wire n28039;
  wire n28040;
  wire n28041;
  wire n28042;
  wire n28043;
  wire n28044;
  wire n28045;
  wire n28046;
  wire n28047;
  wire n28048;
  wire n28049;
  wire n28050;
  wire n28051;
  wire n28052;
  wire n28053;
  wire n28054;
  wire n28055;
  wire n28056;
  wire n28057;
  wire n28058;
  wire n28059;
  wire n28060;
  wire n28061;
  wire n28062;
  wire n28063;
  wire [53:0] n28064;
  wire [53:0] n28065;
  wire [53:0] n28067;
  wire n28070;
  wire n28071;
  wire n28072;
  wire n28074;
  wire n28075;
  wire n28076;
  wire n28078;
  wire n28079;
  wire n28080;
  wire n28082;
  wire n28083;
  wire n28084;
  wire n28086;
  wire n28087;
  wire n28088;
  wire n28090;
  wire n28091;
  wire n28092;
  wire n28094;
  wire n28095;
  wire n28096;
  wire n28098;
  wire n28099;
  wire n28100;
  wire n28102;
  wire n28103;
  wire n28104;
  wire n28106;
  wire n28107;
  wire n28108;
  wire n28110;
  wire n28111;
  wire n28112;
  wire n28114;
  wire n28115;
  wire n28116;
  wire n28118;
  wire n28119;
  wire n28120;
  wire n28122;
  wire n28123;
  wire n28124;
  wire n28126;
  wire n28127;
  wire n28128;
  wire n28130;
  wire n28131;
  wire n28132;
  wire n28134;
  wire n28135;
  wire n28136;
  wire n28138;
  wire n28139;
  wire n28140;
  wire n28142;
  wire n28143;
  wire n28144;
  wire n28146;
  wire n28147;
  wire n28148;
  wire n28150;
  wire n28151;
  wire n28152;
  wire n28154;
  wire n28155;
  wire n28156;
  wire n28158;
  wire n28159;
  wire n28160;
  wire n28162;
  wire n28163;
  wire n28164;
  wire n28166;
  wire n28167;
  wire n28168;
  wire n28170;
  wire n28171;
  wire n28172;
  wire n28174;
  wire n28175;
  wire n28176;
  wire n28178;
  wire n28179;
  wire n28180;
  wire n28182;
  wire n28183;
  wire n28184;
  wire n28186;
  wire n28187;
  wire n28188;
  wire n28190;
  wire n28191;
  wire n28192;
  wire n28194;
  wire n28195;
  wire n28196;
  wire n28198;
  wire n28199;
  wire n28200;
  wire n28202;
  wire n28203;
  wire n28204;
  wire n28206;
  wire n28207;
  wire n28208;
  wire n28210;
  wire n28211;
  wire n28212;
  wire n28214;
  wire n28215;
  wire n28216;
  wire n28218;
  wire n28219;
  wire n28220;
  wire n28222;
  wire n28223;
  wire n28224;
  wire n28226;
  wire n28227;
  wire n28228;
  wire n28230;
  wire n28231;
  wire n28232;
  wire n28234;
  wire n28235;
  wire n28236;
  wire n28238;
  wire n28239;
  wire n28240;
  wire n28242;
  wire n28243;
  wire n28244;
  wire n28246;
  wire n28247;
  wire n28248;
  wire n28250;
  wire n28251;
  wire n28252;
  wire n28254;
  wire n28255;
  wire n28256;
  wire n28258;
  wire n28259;
  wire n28260;
  wire n28262;
  wire n28263;
  wire n28264;
  wire n28266;
  wire n28267;
  wire n28268;
  wire n28270;
  wire n28271;
  wire n28272;
  wire n28274;
  wire n28275;
  wire n28276;
  wire n28278;
  wire n28279;
  wire n28280;
  wire n28282;
  wire n28283;
  wire n28284;
  wire [63:0] n28296;
  reg [53:0] n28297;
  assign bus_dout = n28296; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n28297;
  // bus_savestates:58
  assign adri = 7'b0010000;
  // bus_savestates:74
  assign n28008 = bus_adr == adri;
  // bus_savestates:74
  assign n28009 = bus_wren & n28008;
  // bus_savestates:76
  assign n28010 = bus_din[0];
  // bus_savestates:76
  assign n28011 = bus_din[1];
  // bus_savestates:76
  assign n28012 = bus_din[2];
  // bus_savestates:76
  assign n28013 = bus_din[3];
  // bus_savestates:76
  assign n28014 = bus_din[4];
  // bus_savestates:76
  assign n28015 = bus_din[5];
  // bus_savestates:76
  assign n28016 = bus_din[6];
  // bus_savestates:76
  assign n28017 = bus_din[7];
  // bus_savestates:76
  assign n28018 = bus_din[8];
  // bus_savestates:76
  assign n28019 = bus_din[9];
  // bus_savestates:76
  assign n28020 = bus_din[10];
  // bus_savestates:76
  assign n28021 = bus_din[11];
  // bus_savestates:76
  assign n28022 = bus_din[12];
  // bus_savestates:76
  assign n28023 = bus_din[13];
  // bus_savestates:76
  assign n28024 = bus_din[14];
  // bus_savestates:76
  assign n28025 = bus_din[15];
  // bus_savestates:76
  assign n28026 = bus_din[16];
  // bus_savestates:76
  assign n28027 = bus_din[17];
  // bus_savestates:76
  assign n28028 = bus_din[18];
  // bus_savestates:76
  assign n28029 = bus_din[19];
  // bus_savestates:76
  assign n28030 = bus_din[20];
  // bus_savestates:76
  assign n28031 = bus_din[21];
  // bus_savestates:76
  assign n28032 = bus_din[22];
  // bus_savestates:76
  assign n28033 = bus_din[23];
  // bus_savestates:76
  assign n28034 = bus_din[24];
  // bus_savestates:76
  assign n28035 = bus_din[25];
  // bus_savestates:76
  assign n28036 = bus_din[26];
  // bus_savestates:76
  assign n28037 = bus_din[27];
  // bus_savestates:76
  assign n28038 = bus_din[28];
  // bus_savestates:76
  assign n28039 = bus_din[29];
  // bus_savestates:76
  assign n28040 = bus_din[30];
  // bus_savestates:76
  assign n28041 = bus_din[31];
  // bus_savestates:76
  assign n28042 = bus_din[32];
  // bus_savestates:76
  assign n28043 = bus_din[33];
  // bus_savestates:76
  assign n28044 = bus_din[34];
  // bus_savestates:76
  assign n28045 = bus_din[35];
  // bus_savestates:76
  assign n28046 = bus_din[36];
  // bus_savestates:76
  assign n28047 = bus_din[37];
  // bus_savestates:76
  assign n28048 = bus_din[38];
  // bus_savestates:76
  assign n28049 = bus_din[39];
  // bus_savestates:76
  assign n28050 = bus_din[40];
  // bus_savestates:76
  assign n28051 = bus_din[41];
  // bus_savestates:76
  assign n28052 = bus_din[42];
  // bus_savestates:76
  assign n28053 = bus_din[43];
  // bus_savestates:76
  assign n28054 = bus_din[44];
  // bus_savestates:76
  assign n28055 = bus_din[45];
  // bus_savestates:76
  assign n28056 = bus_din[46];
  // bus_savestates:76
  assign n28057 = bus_din[47];
  // bus_savestates:76
  assign n28058 = bus_din[48];
  // bus_savestates:76
  assign n28059 = bus_din[49];
  // bus_savestates:76
  assign n28060 = bus_din[50];
  // bus_savestates:76
  assign n28061 = bus_din[51];
  // bus_savestates:76
  assign n28062 = bus_din[52];
  // bus_savestates:76
  assign n28063 = bus_din[53];
  // bus_savestates:74
  assign n28064 = {n28063, n28062, n28061, n28060, n28059, n28058, n28057, n28056, n28055, n28054, n28053, n28052, n28051, n28050, n28049, n28048, n28047, n28046, n28045, n28044, n28043, n28042, n28041, n28040, n28039, n28038, n28037, n28036, n28035, n28034, n28033, n28032, n28031, n28030, n28029, n28028, n28027, n28026, n28025, n28024, n28023, n28022, n28021, n28020, n28019, n28018, n28017, n28016, n28015, n28014, n28013, n28012, n28011, n28010};
  // bus_savestates:74
  assign n28065 = n28009 ? n28064 : dout_buffer;
  // bus_savestates:68
  assign n28067 = bus_rst ? 54'b000000000000000000000000000000000000000000000000000000 : n28065;
  // bus_savestates:88
  assign n28070 = din[0];
  // bus_savestates:88
  assign n28071 = bus_adr == adri;
  // bus_savestates:88
  assign n28072 = n28071 ? n28070 : 1'b0;
  // bus_savestates:88
  assign n28074 = din[1];
  // bus_savestates:88
  assign n28075 = bus_adr == adri;
  // bus_savestates:88
  assign n28076 = n28075 ? n28074 : 1'b0;
  // bus_savestates:88
  assign n28078 = din[2];
  // bus_savestates:88
  assign n28079 = bus_adr == adri;
  // bus_savestates:88
  assign n28080 = n28079 ? n28078 : 1'b0;
  // bus_savestates:88
  assign n28082 = din[3];
  // bus_savestates:88
  assign n28083 = bus_adr == adri;
  // bus_savestates:88
  assign n28084 = n28083 ? n28082 : 1'b0;
  // bus_savestates:88
  assign n28086 = din[4];
  // bus_savestates:88
  assign n28087 = bus_adr == adri;
  // bus_savestates:88
  assign n28088 = n28087 ? n28086 : 1'b0;
  // bus_savestates:88
  assign n28090 = din[5];
  // bus_savestates:88
  assign n28091 = bus_adr == adri;
  // bus_savestates:88
  assign n28092 = n28091 ? n28090 : 1'b0;
  // bus_savestates:88
  assign n28094 = din[6];
  // bus_savestates:88
  assign n28095 = bus_adr == adri;
  // bus_savestates:88
  assign n28096 = n28095 ? n28094 : 1'b0;
  // bus_savestates:88
  assign n28098 = din[7];
  // bus_savestates:88
  assign n28099 = bus_adr == adri;
  // bus_savestates:88
  assign n28100 = n28099 ? n28098 : 1'b0;
  // bus_savestates:88
  assign n28102 = din[8];
  // bus_savestates:88
  assign n28103 = bus_adr == adri;
  // bus_savestates:88
  assign n28104 = n28103 ? n28102 : 1'b0;
  // bus_savestates:88
  assign n28106 = din[9];
  // bus_savestates:88
  assign n28107 = bus_adr == adri;
  // bus_savestates:88
  assign n28108 = n28107 ? n28106 : 1'b0;
  // bus_savestates:88
  assign n28110 = din[10];
  // bus_savestates:88
  assign n28111 = bus_adr == adri;
  // bus_savestates:88
  assign n28112 = n28111 ? n28110 : 1'b0;
  // bus_savestates:88
  assign n28114 = din[11];
  // bus_savestates:88
  assign n28115 = bus_adr == adri;
  // bus_savestates:88
  assign n28116 = n28115 ? n28114 : 1'b0;
  // bus_savestates:88
  assign n28118 = din[12];
  // bus_savestates:88
  assign n28119 = bus_adr == adri;
  // bus_savestates:88
  assign n28120 = n28119 ? n28118 : 1'b0;
  // bus_savestates:88
  assign n28122 = din[13];
  // bus_savestates:88
  assign n28123 = bus_adr == adri;
  // bus_savestates:88
  assign n28124 = n28123 ? n28122 : 1'b0;
  // bus_savestates:88
  assign n28126 = din[14];
  // bus_savestates:88
  assign n28127 = bus_adr == adri;
  // bus_savestates:88
  assign n28128 = n28127 ? n28126 : 1'b0;
  // bus_savestates:88
  assign n28130 = din[15];
  // bus_savestates:88
  assign n28131 = bus_adr == adri;
  // bus_savestates:88
  assign n28132 = n28131 ? n28130 : 1'b0;
  // bus_savestates:88
  assign n28134 = din[16];
  // bus_savestates:88
  assign n28135 = bus_adr == adri;
  // bus_savestates:88
  assign n28136 = n28135 ? n28134 : 1'b0;
  // bus_savestates:88
  assign n28138 = din[17];
  // bus_savestates:88
  assign n28139 = bus_adr == adri;
  // bus_savestates:88
  assign n28140 = n28139 ? n28138 : 1'b0;
  // bus_savestates:88
  assign n28142 = din[18];
  // bus_savestates:88
  assign n28143 = bus_adr == adri;
  // bus_savestates:88
  assign n28144 = n28143 ? n28142 : 1'b0;
  // bus_savestates:88
  assign n28146 = din[19];
  // bus_savestates:88
  assign n28147 = bus_adr == adri;
  // bus_savestates:88
  assign n28148 = n28147 ? n28146 : 1'b0;
  // bus_savestates:88
  assign n28150 = din[20];
  // bus_savestates:88
  assign n28151 = bus_adr == adri;
  // bus_savestates:88
  assign n28152 = n28151 ? n28150 : 1'b0;
  // bus_savestates:88
  assign n28154 = din[21];
  // bus_savestates:88
  assign n28155 = bus_adr == adri;
  // bus_savestates:88
  assign n28156 = n28155 ? n28154 : 1'b0;
  // bus_savestates:88
  assign n28158 = din[22];
  // bus_savestates:88
  assign n28159 = bus_adr == adri;
  // bus_savestates:88
  assign n28160 = n28159 ? n28158 : 1'b0;
  // bus_savestates:88
  assign n28162 = din[23];
  // bus_savestates:88
  assign n28163 = bus_adr == adri;
  // bus_savestates:88
  assign n28164 = n28163 ? n28162 : 1'b0;
  // bus_savestates:88
  assign n28166 = din[24];
  // bus_savestates:88
  assign n28167 = bus_adr == adri;
  // bus_savestates:88
  assign n28168 = n28167 ? n28166 : 1'b0;
  // bus_savestates:88
  assign n28170 = din[25];
  // bus_savestates:88
  assign n28171 = bus_adr == adri;
  // bus_savestates:88
  assign n28172 = n28171 ? n28170 : 1'b0;
  // bus_savestates:88
  assign n28174 = din[26];
  // bus_savestates:88
  assign n28175 = bus_adr == adri;
  // bus_savestates:88
  assign n28176 = n28175 ? n28174 : 1'b0;
  // bus_savestates:88
  assign n28178 = din[27];
  // bus_savestates:88
  assign n28179 = bus_adr == adri;
  // bus_savestates:88
  assign n28180 = n28179 ? n28178 : 1'b0;
  // bus_savestates:88
  assign n28182 = din[28];
  // bus_savestates:88
  assign n28183 = bus_adr == adri;
  // bus_savestates:88
  assign n28184 = n28183 ? n28182 : 1'b0;
  // bus_savestates:88
  assign n28186 = din[29];
  // bus_savestates:88
  assign n28187 = bus_adr == adri;
  // bus_savestates:88
  assign n28188 = n28187 ? n28186 : 1'b0;
  // bus_savestates:88
  assign n28190 = din[30];
  // bus_savestates:88
  assign n28191 = bus_adr == adri;
  // bus_savestates:88
  assign n28192 = n28191 ? n28190 : 1'b0;
  // bus_savestates:88
  assign n28194 = din[31];
  // bus_savestates:88
  assign n28195 = bus_adr == adri;
  // bus_savestates:88
  assign n28196 = n28195 ? n28194 : 1'b0;
  // bus_savestates:88
  assign n28198 = din[32];
  // bus_savestates:88
  assign n28199 = bus_adr == adri;
  // bus_savestates:88
  assign n28200 = n28199 ? n28198 : 1'b0;
  // bus_savestates:88
  assign n28202 = din[33];
  // bus_savestates:88
  assign n28203 = bus_adr == adri;
  // bus_savestates:88
  assign n28204 = n28203 ? n28202 : 1'b0;
  // bus_savestates:88
  assign n28206 = din[34];
  // bus_savestates:88
  assign n28207 = bus_adr == adri;
  // bus_savestates:88
  assign n28208 = n28207 ? n28206 : 1'b0;
  // bus_savestates:88
  assign n28210 = din[35];
  // bus_savestates:88
  assign n28211 = bus_adr == adri;
  // bus_savestates:88
  assign n28212 = n28211 ? n28210 : 1'b0;
  // bus_savestates:88
  assign n28214 = din[36];
  // bus_savestates:88
  assign n28215 = bus_adr == adri;
  // bus_savestates:88
  assign n28216 = n28215 ? n28214 : 1'b0;
  // bus_savestates:88
  assign n28218 = din[37];
  // bus_savestates:88
  assign n28219 = bus_adr == adri;
  // bus_savestates:88
  assign n28220 = n28219 ? n28218 : 1'b0;
  // bus_savestates:88
  assign n28222 = din[38];
  // bus_savestates:88
  assign n28223 = bus_adr == adri;
  // bus_savestates:88
  assign n28224 = n28223 ? n28222 : 1'b0;
  // bus_savestates:88
  assign n28226 = din[39];
  // bus_savestates:88
  assign n28227 = bus_adr == adri;
  // bus_savestates:88
  assign n28228 = n28227 ? n28226 : 1'b0;
  // bus_savestates:88
  assign n28230 = din[40];
  // bus_savestates:88
  assign n28231 = bus_adr == adri;
  // bus_savestates:88
  assign n28232 = n28231 ? n28230 : 1'b0;
  // bus_savestates:88
  assign n28234 = din[41];
  // bus_savestates:88
  assign n28235 = bus_adr == adri;
  // bus_savestates:88
  assign n28236 = n28235 ? n28234 : 1'b0;
  // bus_savestates:88
  assign n28238 = din[42];
  // bus_savestates:88
  assign n28239 = bus_adr == adri;
  // bus_savestates:88
  assign n28240 = n28239 ? n28238 : 1'b0;
  // bus_savestates:88
  assign n28242 = din[43];
  // bus_savestates:88
  assign n28243 = bus_adr == adri;
  // bus_savestates:88
  assign n28244 = n28243 ? n28242 : 1'b0;
  // bus_savestates:88
  assign n28246 = din[44];
  // bus_savestates:88
  assign n28247 = bus_adr == adri;
  // bus_savestates:88
  assign n28248 = n28247 ? n28246 : 1'b0;
  // bus_savestates:88
  assign n28250 = din[45];
  // bus_savestates:88
  assign n28251 = bus_adr == adri;
  // bus_savestates:88
  assign n28252 = n28251 ? n28250 : 1'b0;
  // bus_savestates:88
  assign n28254 = din[46];
  // bus_savestates:88
  assign n28255 = bus_adr == adri;
  // bus_savestates:88
  assign n28256 = n28255 ? n28254 : 1'b0;
  // bus_savestates:88
  assign n28258 = din[47];
  // bus_savestates:88
  assign n28259 = bus_adr == adri;
  // bus_savestates:88
  assign n28260 = n28259 ? n28258 : 1'b0;
  // bus_savestates:88
  assign n28262 = din[48];
  // bus_savestates:88
  assign n28263 = bus_adr == adri;
  // bus_savestates:88
  assign n28264 = n28263 ? n28262 : 1'b0;
  // bus_savestates:88
  assign n28266 = din[49];
  // bus_savestates:88
  assign n28267 = bus_adr == adri;
  // bus_savestates:88
  assign n28268 = n28267 ? n28266 : 1'b0;
  // bus_savestates:88
  assign n28270 = din[50];
  // bus_savestates:88
  assign n28271 = bus_adr == adri;
  // bus_savestates:88
  assign n28272 = n28271 ? n28270 : 1'b0;
  // bus_savestates:88
  assign n28274 = din[51];
  // bus_savestates:88
  assign n28275 = bus_adr == adri;
  // bus_savestates:88
  assign n28276 = n28275 ? n28274 : 1'b0;
  // bus_savestates:88
  assign n28278 = din[52];
  // bus_savestates:88
  assign n28279 = bus_adr == adri;
  // bus_savestates:88
  assign n28280 = n28279 ? n28278 : 1'b0;
  // bus_savestates:88
  assign n28282 = din[53];
  // bus_savestates:88
  assign n28283 = bus_adr == adri;
  // bus_savestates:88
  assign n28284 = n28283 ? n28282 : 1'b0;
  // bus_savestates:48
  assign n28296 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n28284, n28280, n28276, n28272, n28268, n28264, n28260, n28256, n28252, n28248, n28244, n28240, n28236, n28232, n28228, n28224, n28220, n28216, n28212, n28208, n28204, n28200, n28196, n28192, n28188, n28184, n28180, n28176, n28172, n28168, n28164, n28160, n28156, n28152, n28148, n28144, n28140, n28136, n28132, n28128, n28124, n28120, n28116, n28112, n28108, n28104, n28100, n28096, n28092, n28088, n28084, n28080, n28076, n28072};
  // bus_savestates:66
  always @(posedge clk)
    n28297 <= n28067;
  initial
    n28297 = 54'b000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_7_f02025db7b
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [26:0] din,
   output [26:0] dout);
  wire [26:0] dout_buffer;
  wire [6:0] adri;
  wire n27546;
  wire n27547;
  wire n27548;
  wire n27549;
  wire n27550;
  wire n27551;
  wire n27552;
  wire n27553;
  wire n27554;
  wire n27555;
  wire n27556;
  wire n27557;
  wire n27558;
  wire n27559;
  wire n27560;
  wire n27561;
  wire n27562;
  wire n27563;
  wire n27564;
  wire n27565;
  wire n27566;
  wire n27567;
  wire n27568;
  wire n27569;
  wire n27570;
  wire n27571;
  wire n27572;
  wire n27573;
  wire n27574;
  wire [26:0] n27575;
  wire [26:0] n27576;
  wire [26:0] n27578;
  wire n27581;
  wire n27582;
  wire n27583;
  wire n27585;
  wire n27586;
  wire n27587;
  wire n27589;
  wire n27590;
  wire n27591;
  wire n27593;
  wire n27594;
  wire n27595;
  wire n27597;
  wire n27598;
  wire n27599;
  wire n27601;
  wire n27602;
  wire n27603;
  wire n27605;
  wire n27606;
  wire n27607;
  wire n27609;
  wire n27610;
  wire n27611;
  wire n27613;
  wire n27614;
  wire n27615;
  wire n27617;
  wire n27618;
  wire n27619;
  wire n27621;
  wire n27622;
  wire n27623;
  wire n27625;
  wire n27626;
  wire n27627;
  wire n27629;
  wire n27630;
  wire n27631;
  wire n27633;
  wire n27634;
  wire n27635;
  wire n27637;
  wire n27638;
  wire n27639;
  wire n27641;
  wire n27642;
  wire n27643;
  wire n27645;
  wire n27646;
  wire n27647;
  wire n27649;
  wire n27650;
  wire n27651;
  wire n27653;
  wire n27654;
  wire n27655;
  wire n27657;
  wire n27658;
  wire n27659;
  wire n27661;
  wire n27662;
  wire n27663;
  wire n27665;
  wire n27666;
  wire n27667;
  wire n27669;
  wire n27670;
  wire n27671;
  wire n27673;
  wire n27674;
  wire n27675;
  wire n27677;
  wire n27678;
  wire n27679;
  wire n27681;
  wire n27682;
  wire n27683;
  wire n27685;
  wire n27686;
  wire n27687;
  wire [63:0] n27726;
  reg [26:0] n27727;
  assign bus_dout = n27726; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n27727;
  // bus_savestates:58
  assign adri = 7'b0001111;
  // bus_savestates:74
  assign n27546 = bus_adr == adri;
  // bus_savestates:74
  assign n27547 = bus_wren & n27546;
  // bus_savestates:76
  assign n27548 = bus_din[0];
  // bus_savestates:76
  assign n27549 = bus_din[1];
  // bus_savestates:76
  assign n27550 = bus_din[2];
  // bus_savestates:76
  assign n27551 = bus_din[3];
  // bus_savestates:76
  assign n27552 = bus_din[4];
  // bus_savestates:76
  assign n27553 = bus_din[5];
  // bus_savestates:76
  assign n27554 = bus_din[6];
  // bus_savestates:76
  assign n27555 = bus_din[7];
  // bus_savestates:76
  assign n27556 = bus_din[8];
  // bus_savestates:76
  assign n27557 = bus_din[9];
  // bus_savestates:76
  assign n27558 = bus_din[10];
  // bus_savestates:76
  assign n27559 = bus_din[11];
  // bus_savestates:76
  assign n27560 = bus_din[12];
  // bus_savestates:76
  assign n27561 = bus_din[13];
  // bus_savestates:76
  assign n27562 = bus_din[14];
  // bus_savestates:76
  assign n27563 = bus_din[15];
  // bus_savestates:76
  assign n27564 = bus_din[16];
  // bus_savestates:76
  assign n27565 = bus_din[17];
  // bus_savestates:76
  assign n27566 = bus_din[18];
  // bus_savestates:76
  assign n27567 = bus_din[19];
  // bus_savestates:76
  assign n27568 = bus_din[20];
  // bus_savestates:76
  assign n27569 = bus_din[21];
  // bus_savestates:76
  assign n27570 = bus_din[22];
  // bus_savestates:76
  assign n27571 = bus_din[23];
  // bus_savestates:76
  assign n27572 = bus_din[24];
  // bus_savestates:76
  assign n27573 = bus_din[25];
  // bus_savestates:76
  assign n27574 = bus_din[26];
  // bus_savestates:74
  assign n27575 = {n27574, n27573, n27572, n27571, n27570, n27569, n27568, n27567, n27566, n27565, n27564, n27563, n27562, n27561, n27560, n27559, n27558, n27557, n27556, n27555, n27554, n27553, n27552, n27551, n27550, n27549, n27548};
  // bus_savestates:74
  assign n27576 = n27547 ? n27575 : dout_buffer;
  // bus_savestates:68
  assign n27578 = bus_rst ? 27'b000000000000000000000000000 : n27576;
  // bus_savestates:88
  assign n27581 = din[0];
  // bus_savestates:88
  assign n27582 = bus_adr == adri;
  // bus_savestates:88
  assign n27583 = n27582 ? n27581 : 1'b0;
  // bus_savestates:88
  assign n27585 = din[1];
  // bus_savestates:88
  assign n27586 = bus_adr == adri;
  // bus_savestates:88
  assign n27587 = n27586 ? n27585 : 1'b0;
  // bus_savestates:88
  assign n27589 = din[2];
  // bus_savestates:88
  assign n27590 = bus_adr == adri;
  // bus_savestates:88
  assign n27591 = n27590 ? n27589 : 1'b0;
  // bus_savestates:88
  assign n27593 = din[3];
  // bus_savestates:88
  assign n27594 = bus_adr == adri;
  // bus_savestates:88
  assign n27595 = n27594 ? n27593 : 1'b0;
  // bus_savestates:88
  assign n27597 = din[4];
  // bus_savestates:88
  assign n27598 = bus_adr == adri;
  // bus_savestates:88
  assign n27599 = n27598 ? n27597 : 1'b0;
  // bus_savestates:88
  assign n27601 = din[5];
  // bus_savestates:88
  assign n27602 = bus_adr == adri;
  // bus_savestates:88
  assign n27603 = n27602 ? n27601 : 1'b0;
  // bus_savestates:88
  assign n27605 = din[6];
  // bus_savestates:88
  assign n27606 = bus_adr == adri;
  // bus_savestates:88
  assign n27607 = n27606 ? n27605 : 1'b0;
  // bus_savestates:88
  assign n27609 = din[7];
  // bus_savestates:88
  assign n27610 = bus_adr == adri;
  // bus_savestates:88
  assign n27611 = n27610 ? n27609 : 1'b0;
  // bus_savestates:88
  assign n27613 = din[8];
  // bus_savestates:88
  assign n27614 = bus_adr == adri;
  // bus_savestates:88
  assign n27615 = n27614 ? n27613 : 1'b0;
  // bus_savestates:88
  assign n27617 = din[9];
  // bus_savestates:88
  assign n27618 = bus_adr == adri;
  // bus_savestates:88
  assign n27619 = n27618 ? n27617 : 1'b0;
  // bus_savestates:88
  assign n27621 = din[10];
  // bus_savestates:88
  assign n27622 = bus_adr == adri;
  // bus_savestates:88
  assign n27623 = n27622 ? n27621 : 1'b0;
  // bus_savestates:88
  assign n27625 = din[11];
  // bus_savestates:88
  assign n27626 = bus_adr == adri;
  // bus_savestates:88
  assign n27627 = n27626 ? n27625 : 1'b0;
  // bus_savestates:88
  assign n27629 = din[12];
  // bus_savestates:88
  assign n27630 = bus_adr == adri;
  // bus_savestates:88
  assign n27631 = n27630 ? n27629 : 1'b0;
  // bus_savestates:88
  assign n27633 = din[13];
  // bus_savestates:88
  assign n27634 = bus_adr == adri;
  // bus_savestates:88
  assign n27635 = n27634 ? n27633 : 1'b0;
  // bus_savestates:88
  assign n27637 = din[14];
  // bus_savestates:88
  assign n27638 = bus_adr == adri;
  // bus_savestates:88
  assign n27639 = n27638 ? n27637 : 1'b0;
  // bus_savestates:88
  assign n27641 = din[15];
  // bus_savestates:88
  assign n27642 = bus_adr == adri;
  // bus_savestates:88
  assign n27643 = n27642 ? n27641 : 1'b0;
  // bus_savestates:88
  assign n27645 = din[16];
  // bus_savestates:88
  assign n27646 = bus_adr == adri;
  // bus_savestates:88
  assign n27647 = n27646 ? n27645 : 1'b0;
  // bus_savestates:88
  assign n27649 = din[17];
  // bus_savestates:88
  assign n27650 = bus_adr == adri;
  // bus_savestates:88
  assign n27651 = n27650 ? n27649 : 1'b0;
  // bus_savestates:88
  assign n27653 = din[18];
  // bus_savestates:88
  assign n27654 = bus_adr == adri;
  // bus_savestates:88
  assign n27655 = n27654 ? n27653 : 1'b0;
  // bus_savestates:88
  assign n27657 = din[19];
  // bus_savestates:88
  assign n27658 = bus_adr == adri;
  // bus_savestates:88
  assign n27659 = n27658 ? n27657 : 1'b0;
  // bus_savestates:88
  assign n27661 = din[20];
  // bus_savestates:88
  assign n27662 = bus_adr == adri;
  // bus_savestates:88
  assign n27663 = n27662 ? n27661 : 1'b0;
  // bus_savestates:88
  assign n27665 = din[21];
  // bus_savestates:88
  assign n27666 = bus_adr == adri;
  // bus_savestates:88
  assign n27667 = n27666 ? n27665 : 1'b0;
  // bus_savestates:88
  assign n27669 = din[22];
  // bus_savestates:88
  assign n27670 = bus_adr == adri;
  // bus_savestates:88
  assign n27671 = n27670 ? n27669 : 1'b0;
  // bus_savestates:88
  assign n27673 = din[23];
  // bus_savestates:88
  assign n27674 = bus_adr == adri;
  // bus_savestates:88
  assign n27675 = n27674 ? n27673 : 1'b0;
  // bus_savestates:88
  assign n27677 = din[24];
  // bus_savestates:88
  assign n27678 = bus_adr == adri;
  // bus_savestates:88
  assign n27679 = n27678 ? n27677 : 1'b0;
  // bus_savestates:88
  assign n27681 = din[25];
  // bus_savestates:88
  assign n27682 = bus_adr == adri;
  // bus_savestates:88
  assign n27683 = n27682 ? n27681 : 1'b0;
  // bus_savestates:88
  assign n27685 = din[26];
  // bus_savestates:88
  assign n27686 = bus_adr == adri;
  // bus_savestates:88
  assign n27687 = n27686 ? n27685 : 1'b0;
  // bus_savestates:48
  assign n27726 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n27687, n27683, n27679, n27675, n27671, n27667, n27663, n27659, n27655, n27651, n27647, n27643, n27639, n27635, n27631, n27627, n27623, n27619, n27615, n27611, n27607, n27603, n27599, n27595, n27591, n27587, n27583};
  // bus_savestates:66
  always @(posedge clk)
    n27727 <= n27578;
  initial
    n27727 = 27'b000000000000000000000000000;
endmodule

module lynx_ereg_ss_6_f02025db7b
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [26:0] din,
   output [26:0] dout);
  wire [26:0] dout_buffer;
  wire [6:0] adri;
  wire n27084;
  wire n27085;
  wire n27086;
  wire n27087;
  wire n27088;
  wire n27089;
  wire n27090;
  wire n27091;
  wire n27092;
  wire n27093;
  wire n27094;
  wire n27095;
  wire n27096;
  wire n27097;
  wire n27098;
  wire n27099;
  wire n27100;
  wire n27101;
  wire n27102;
  wire n27103;
  wire n27104;
  wire n27105;
  wire n27106;
  wire n27107;
  wire n27108;
  wire n27109;
  wire n27110;
  wire n27111;
  wire n27112;
  wire [26:0] n27113;
  wire [26:0] n27114;
  wire [26:0] n27116;
  wire n27119;
  wire n27120;
  wire n27121;
  wire n27123;
  wire n27124;
  wire n27125;
  wire n27127;
  wire n27128;
  wire n27129;
  wire n27131;
  wire n27132;
  wire n27133;
  wire n27135;
  wire n27136;
  wire n27137;
  wire n27139;
  wire n27140;
  wire n27141;
  wire n27143;
  wire n27144;
  wire n27145;
  wire n27147;
  wire n27148;
  wire n27149;
  wire n27151;
  wire n27152;
  wire n27153;
  wire n27155;
  wire n27156;
  wire n27157;
  wire n27159;
  wire n27160;
  wire n27161;
  wire n27163;
  wire n27164;
  wire n27165;
  wire n27167;
  wire n27168;
  wire n27169;
  wire n27171;
  wire n27172;
  wire n27173;
  wire n27175;
  wire n27176;
  wire n27177;
  wire n27179;
  wire n27180;
  wire n27181;
  wire n27183;
  wire n27184;
  wire n27185;
  wire n27187;
  wire n27188;
  wire n27189;
  wire n27191;
  wire n27192;
  wire n27193;
  wire n27195;
  wire n27196;
  wire n27197;
  wire n27199;
  wire n27200;
  wire n27201;
  wire n27203;
  wire n27204;
  wire n27205;
  wire n27207;
  wire n27208;
  wire n27209;
  wire n27211;
  wire n27212;
  wire n27213;
  wire n27215;
  wire n27216;
  wire n27217;
  wire n27219;
  wire n27220;
  wire n27221;
  wire n27223;
  wire n27224;
  wire n27225;
  wire [63:0] n27264;
  reg [26:0] n27265;
  assign bus_dout = n27264; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n27265;
  // bus_savestates:58
  assign adri = 7'b0001110;
  // bus_savestates:74
  assign n27084 = bus_adr == adri;
  // bus_savestates:74
  assign n27085 = bus_wren & n27084;
  // bus_savestates:76
  assign n27086 = bus_din[0];
  // bus_savestates:76
  assign n27087 = bus_din[1];
  // bus_savestates:76
  assign n27088 = bus_din[2];
  // bus_savestates:76
  assign n27089 = bus_din[3];
  // bus_savestates:76
  assign n27090 = bus_din[4];
  // bus_savestates:76
  assign n27091 = bus_din[5];
  // bus_savestates:76
  assign n27092 = bus_din[6];
  // bus_savestates:76
  assign n27093 = bus_din[7];
  // bus_savestates:76
  assign n27094 = bus_din[8];
  // bus_savestates:76
  assign n27095 = bus_din[9];
  // bus_savestates:76
  assign n27096 = bus_din[10];
  // bus_savestates:76
  assign n27097 = bus_din[11];
  // bus_savestates:76
  assign n27098 = bus_din[12];
  // bus_savestates:76
  assign n27099 = bus_din[13];
  // bus_savestates:76
  assign n27100 = bus_din[14];
  // bus_savestates:76
  assign n27101 = bus_din[15];
  // bus_savestates:76
  assign n27102 = bus_din[16];
  // bus_savestates:76
  assign n27103 = bus_din[17];
  // bus_savestates:76
  assign n27104 = bus_din[18];
  // bus_savestates:76
  assign n27105 = bus_din[19];
  // bus_savestates:76
  assign n27106 = bus_din[20];
  // bus_savestates:76
  assign n27107 = bus_din[21];
  // bus_savestates:76
  assign n27108 = bus_din[22];
  // bus_savestates:76
  assign n27109 = bus_din[23];
  // bus_savestates:76
  assign n27110 = bus_din[24];
  // bus_savestates:76
  assign n27111 = bus_din[25];
  // bus_savestates:76
  assign n27112 = bus_din[26];
  // bus_savestates:74
  assign n27113 = {n27112, n27111, n27110, n27109, n27108, n27107, n27106, n27105, n27104, n27103, n27102, n27101, n27100, n27099, n27098, n27097, n27096, n27095, n27094, n27093, n27092, n27091, n27090, n27089, n27088, n27087, n27086};
  // bus_savestates:74
  assign n27114 = n27085 ? n27113 : dout_buffer;
  // bus_savestates:68
  assign n27116 = bus_rst ? 27'b000000000000000000000000000 : n27114;
  // bus_savestates:88
  assign n27119 = din[0];
  // bus_savestates:88
  assign n27120 = bus_adr == adri;
  // bus_savestates:88
  assign n27121 = n27120 ? n27119 : 1'b0;
  // bus_savestates:88
  assign n27123 = din[1];
  // bus_savestates:88
  assign n27124 = bus_adr == adri;
  // bus_savestates:88
  assign n27125 = n27124 ? n27123 : 1'b0;
  // bus_savestates:88
  assign n27127 = din[2];
  // bus_savestates:88
  assign n27128 = bus_adr == adri;
  // bus_savestates:88
  assign n27129 = n27128 ? n27127 : 1'b0;
  // bus_savestates:88
  assign n27131 = din[3];
  // bus_savestates:88
  assign n27132 = bus_adr == adri;
  // bus_savestates:88
  assign n27133 = n27132 ? n27131 : 1'b0;
  // bus_savestates:88
  assign n27135 = din[4];
  // bus_savestates:88
  assign n27136 = bus_adr == adri;
  // bus_savestates:88
  assign n27137 = n27136 ? n27135 : 1'b0;
  // bus_savestates:88
  assign n27139 = din[5];
  // bus_savestates:88
  assign n27140 = bus_adr == adri;
  // bus_savestates:88
  assign n27141 = n27140 ? n27139 : 1'b0;
  // bus_savestates:88
  assign n27143 = din[6];
  // bus_savestates:88
  assign n27144 = bus_adr == adri;
  // bus_savestates:88
  assign n27145 = n27144 ? n27143 : 1'b0;
  // bus_savestates:88
  assign n27147 = din[7];
  // bus_savestates:88
  assign n27148 = bus_adr == adri;
  // bus_savestates:88
  assign n27149 = n27148 ? n27147 : 1'b0;
  // bus_savestates:88
  assign n27151 = din[8];
  // bus_savestates:88
  assign n27152 = bus_adr == adri;
  // bus_savestates:88
  assign n27153 = n27152 ? n27151 : 1'b0;
  // bus_savestates:88
  assign n27155 = din[9];
  // bus_savestates:88
  assign n27156 = bus_adr == adri;
  // bus_savestates:88
  assign n27157 = n27156 ? n27155 : 1'b0;
  // bus_savestates:88
  assign n27159 = din[10];
  // bus_savestates:88
  assign n27160 = bus_adr == adri;
  // bus_savestates:88
  assign n27161 = n27160 ? n27159 : 1'b0;
  // bus_savestates:88
  assign n27163 = din[11];
  // bus_savestates:88
  assign n27164 = bus_adr == adri;
  // bus_savestates:88
  assign n27165 = n27164 ? n27163 : 1'b0;
  // bus_savestates:88
  assign n27167 = din[12];
  // bus_savestates:88
  assign n27168 = bus_adr == adri;
  // bus_savestates:88
  assign n27169 = n27168 ? n27167 : 1'b0;
  // bus_savestates:88
  assign n27171 = din[13];
  // bus_savestates:88
  assign n27172 = bus_adr == adri;
  // bus_savestates:88
  assign n27173 = n27172 ? n27171 : 1'b0;
  // bus_savestates:88
  assign n27175 = din[14];
  // bus_savestates:88
  assign n27176 = bus_adr == adri;
  // bus_savestates:88
  assign n27177 = n27176 ? n27175 : 1'b0;
  // bus_savestates:88
  assign n27179 = din[15];
  // bus_savestates:88
  assign n27180 = bus_adr == adri;
  // bus_savestates:88
  assign n27181 = n27180 ? n27179 : 1'b0;
  // bus_savestates:88
  assign n27183 = din[16];
  // bus_savestates:88
  assign n27184 = bus_adr == adri;
  // bus_savestates:88
  assign n27185 = n27184 ? n27183 : 1'b0;
  // bus_savestates:88
  assign n27187 = din[17];
  // bus_savestates:88
  assign n27188 = bus_adr == adri;
  // bus_savestates:88
  assign n27189 = n27188 ? n27187 : 1'b0;
  // bus_savestates:88
  assign n27191 = din[18];
  // bus_savestates:88
  assign n27192 = bus_adr == adri;
  // bus_savestates:88
  assign n27193 = n27192 ? n27191 : 1'b0;
  // bus_savestates:88
  assign n27195 = din[19];
  // bus_savestates:88
  assign n27196 = bus_adr == adri;
  // bus_savestates:88
  assign n27197 = n27196 ? n27195 : 1'b0;
  // bus_savestates:88
  assign n27199 = din[20];
  // bus_savestates:88
  assign n27200 = bus_adr == adri;
  // bus_savestates:88
  assign n27201 = n27200 ? n27199 : 1'b0;
  // bus_savestates:88
  assign n27203 = din[21];
  // bus_savestates:88
  assign n27204 = bus_adr == adri;
  // bus_savestates:88
  assign n27205 = n27204 ? n27203 : 1'b0;
  // bus_savestates:88
  assign n27207 = din[22];
  // bus_savestates:88
  assign n27208 = bus_adr == adri;
  // bus_savestates:88
  assign n27209 = n27208 ? n27207 : 1'b0;
  // bus_savestates:88
  assign n27211 = din[23];
  // bus_savestates:88
  assign n27212 = bus_adr == adri;
  // bus_savestates:88
  assign n27213 = n27212 ? n27211 : 1'b0;
  // bus_savestates:88
  assign n27215 = din[24];
  // bus_savestates:88
  assign n27216 = bus_adr == adri;
  // bus_savestates:88
  assign n27217 = n27216 ? n27215 : 1'b0;
  // bus_savestates:88
  assign n27219 = din[25];
  // bus_savestates:88
  assign n27220 = bus_adr == adri;
  // bus_savestates:88
  assign n27221 = n27220 ? n27219 : 1'b0;
  // bus_savestates:88
  assign n27223 = din[26];
  // bus_savestates:88
  assign n27224 = bus_adr == adri;
  // bus_savestates:88
  assign n27225 = n27224 ? n27223 : 1'b0;
  // bus_savestates:48
  assign n27264 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n27225, n27221, n27217, n27213, n27209, n27205, n27201, n27197, n27193, n27189, n27185, n27181, n27177, n27173, n27169, n27165, n27161, n27157, n27153, n27149, n27145, n27141, n27137, n27133, n27129, n27125, n27121};
  // bus_savestates:66
  always @(posedge clk)
    n27265 <= n27116;
  initial
    n27265 = 27'b000000000000000000000000000;
endmodule

module lynx_ereg_ss_5_f02025db7b
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [26:0] din,
   output [26:0] dout);
  wire [26:0] dout_buffer;
  wire [6:0] adri;
  wire n26622;
  wire n26623;
  wire n26624;
  wire n26625;
  wire n26626;
  wire n26627;
  wire n26628;
  wire n26629;
  wire n26630;
  wire n26631;
  wire n26632;
  wire n26633;
  wire n26634;
  wire n26635;
  wire n26636;
  wire n26637;
  wire n26638;
  wire n26639;
  wire n26640;
  wire n26641;
  wire n26642;
  wire n26643;
  wire n26644;
  wire n26645;
  wire n26646;
  wire n26647;
  wire n26648;
  wire n26649;
  wire n26650;
  wire [26:0] n26651;
  wire [26:0] n26652;
  wire [26:0] n26654;
  wire n26657;
  wire n26658;
  wire n26659;
  wire n26661;
  wire n26662;
  wire n26663;
  wire n26665;
  wire n26666;
  wire n26667;
  wire n26669;
  wire n26670;
  wire n26671;
  wire n26673;
  wire n26674;
  wire n26675;
  wire n26677;
  wire n26678;
  wire n26679;
  wire n26681;
  wire n26682;
  wire n26683;
  wire n26685;
  wire n26686;
  wire n26687;
  wire n26689;
  wire n26690;
  wire n26691;
  wire n26693;
  wire n26694;
  wire n26695;
  wire n26697;
  wire n26698;
  wire n26699;
  wire n26701;
  wire n26702;
  wire n26703;
  wire n26705;
  wire n26706;
  wire n26707;
  wire n26709;
  wire n26710;
  wire n26711;
  wire n26713;
  wire n26714;
  wire n26715;
  wire n26717;
  wire n26718;
  wire n26719;
  wire n26721;
  wire n26722;
  wire n26723;
  wire n26725;
  wire n26726;
  wire n26727;
  wire n26729;
  wire n26730;
  wire n26731;
  wire n26733;
  wire n26734;
  wire n26735;
  wire n26737;
  wire n26738;
  wire n26739;
  wire n26741;
  wire n26742;
  wire n26743;
  wire n26745;
  wire n26746;
  wire n26747;
  wire n26749;
  wire n26750;
  wire n26751;
  wire n26753;
  wire n26754;
  wire n26755;
  wire n26757;
  wire n26758;
  wire n26759;
  wire n26761;
  wire n26762;
  wire n26763;
  wire [63:0] n26802;
  reg [26:0] n26803;
  assign bus_dout = n26802; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n26803;
  // bus_savestates:58
  assign adri = 7'b0001101;
  // bus_savestates:74
  assign n26622 = bus_adr == adri;
  // bus_savestates:74
  assign n26623 = bus_wren & n26622;
  // bus_savestates:76
  assign n26624 = bus_din[0];
  // bus_savestates:76
  assign n26625 = bus_din[1];
  // bus_savestates:76
  assign n26626 = bus_din[2];
  // bus_savestates:76
  assign n26627 = bus_din[3];
  // bus_savestates:76
  assign n26628 = bus_din[4];
  // bus_savestates:76
  assign n26629 = bus_din[5];
  // bus_savestates:76
  assign n26630 = bus_din[6];
  // bus_savestates:76
  assign n26631 = bus_din[7];
  // bus_savestates:76
  assign n26632 = bus_din[8];
  // bus_savestates:76
  assign n26633 = bus_din[9];
  // bus_savestates:76
  assign n26634 = bus_din[10];
  // bus_savestates:76
  assign n26635 = bus_din[11];
  // bus_savestates:76
  assign n26636 = bus_din[12];
  // bus_savestates:76
  assign n26637 = bus_din[13];
  // bus_savestates:76
  assign n26638 = bus_din[14];
  // bus_savestates:76
  assign n26639 = bus_din[15];
  // bus_savestates:76
  assign n26640 = bus_din[16];
  // bus_savestates:76
  assign n26641 = bus_din[17];
  // bus_savestates:76
  assign n26642 = bus_din[18];
  // bus_savestates:76
  assign n26643 = bus_din[19];
  // bus_savestates:76
  assign n26644 = bus_din[20];
  // bus_savestates:76
  assign n26645 = bus_din[21];
  // bus_savestates:76
  assign n26646 = bus_din[22];
  // bus_savestates:76
  assign n26647 = bus_din[23];
  // bus_savestates:76
  assign n26648 = bus_din[24];
  // bus_savestates:76
  assign n26649 = bus_din[25];
  // bus_savestates:76
  assign n26650 = bus_din[26];
  // bus_savestates:74
  assign n26651 = {n26650, n26649, n26648, n26647, n26646, n26645, n26644, n26643, n26642, n26641, n26640, n26639, n26638, n26637, n26636, n26635, n26634, n26633, n26632, n26631, n26630, n26629, n26628, n26627, n26626, n26625, n26624};
  // bus_savestates:74
  assign n26652 = n26623 ? n26651 : dout_buffer;
  // bus_savestates:68
  assign n26654 = bus_rst ? 27'b000000000000000000000000000 : n26652;
  // bus_savestates:88
  assign n26657 = din[0];
  // bus_savestates:88
  assign n26658 = bus_adr == adri;
  // bus_savestates:88
  assign n26659 = n26658 ? n26657 : 1'b0;
  // bus_savestates:88
  assign n26661 = din[1];
  // bus_savestates:88
  assign n26662 = bus_adr == adri;
  // bus_savestates:88
  assign n26663 = n26662 ? n26661 : 1'b0;
  // bus_savestates:88
  assign n26665 = din[2];
  // bus_savestates:88
  assign n26666 = bus_adr == adri;
  // bus_savestates:88
  assign n26667 = n26666 ? n26665 : 1'b0;
  // bus_savestates:88
  assign n26669 = din[3];
  // bus_savestates:88
  assign n26670 = bus_adr == adri;
  // bus_savestates:88
  assign n26671 = n26670 ? n26669 : 1'b0;
  // bus_savestates:88
  assign n26673 = din[4];
  // bus_savestates:88
  assign n26674 = bus_adr == adri;
  // bus_savestates:88
  assign n26675 = n26674 ? n26673 : 1'b0;
  // bus_savestates:88
  assign n26677 = din[5];
  // bus_savestates:88
  assign n26678 = bus_adr == adri;
  // bus_savestates:88
  assign n26679 = n26678 ? n26677 : 1'b0;
  // bus_savestates:88
  assign n26681 = din[6];
  // bus_savestates:88
  assign n26682 = bus_adr == adri;
  // bus_savestates:88
  assign n26683 = n26682 ? n26681 : 1'b0;
  // bus_savestates:88
  assign n26685 = din[7];
  // bus_savestates:88
  assign n26686 = bus_adr == adri;
  // bus_savestates:88
  assign n26687 = n26686 ? n26685 : 1'b0;
  // bus_savestates:88
  assign n26689 = din[8];
  // bus_savestates:88
  assign n26690 = bus_adr == adri;
  // bus_savestates:88
  assign n26691 = n26690 ? n26689 : 1'b0;
  // bus_savestates:88
  assign n26693 = din[9];
  // bus_savestates:88
  assign n26694 = bus_adr == adri;
  // bus_savestates:88
  assign n26695 = n26694 ? n26693 : 1'b0;
  // bus_savestates:88
  assign n26697 = din[10];
  // bus_savestates:88
  assign n26698 = bus_adr == adri;
  // bus_savestates:88
  assign n26699 = n26698 ? n26697 : 1'b0;
  // bus_savestates:88
  assign n26701 = din[11];
  // bus_savestates:88
  assign n26702 = bus_adr == adri;
  // bus_savestates:88
  assign n26703 = n26702 ? n26701 : 1'b0;
  // bus_savestates:88
  assign n26705 = din[12];
  // bus_savestates:88
  assign n26706 = bus_adr == adri;
  // bus_savestates:88
  assign n26707 = n26706 ? n26705 : 1'b0;
  // bus_savestates:88
  assign n26709 = din[13];
  // bus_savestates:88
  assign n26710 = bus_adr == adri;
  // bus_savestates:88
  assign n26711 = n26710 ? n26709 : 1'b0;
  // bus_savestates:88
  assign n26713 = din[14];
  // bus_savestates:88
  assign n26714 = bus_adr == adri;
  // bus_savestates:88
  assign n26715 = n26714 ? n26713 : 1'b0;
  // bus_savestates:88
  assign n26717 = din[15];
  // bus_savestates:88
  assign n26718 = bus_adr == adri;
  // bus_savestates:88
  assign n26719 = n26718 ? n26717 : 1'b0;
  // bus_savestates:88
  assign n26721 = din[16];
  // bus_savestates:88
  assign n26722 = bus_adr == adri;
  // bus_savestates:88
  assign n26723 = n26722 ? n26721 : 1'b0;
  // bus_savestates:88
  assign n26725 = din[17];
  // bus_savestates:88
  assign n26726 = bus_adr == adri;
  // bus_savestates:88
  assign n26727 = n26726 ? n26725 : 1'b0;
  // bus_savestates:88
  assign n26729 = din[18];
  // bus_savestates:88
  assign n26730 = bus_adr == adri;
  // bus_savestates:88
  assign n26731 = n26730 ? n26729 : 1'b0;
  // bus_savestates:88
  assign n26733 = din[19];
  // bus_savestates:88
  assign n26734 = bus_adr == adri;
  // bus_savestates:88
  assign n26735 = n26734 ? n26733 : 1'b0;
  // bus_savestates:88
  assign n26737 = din[20];
  // bus_savestates:88
  assign n26738 = bus_adr == adri;
  // bus_savestates:88
  assign n26739 = n26738 ? n26737 : 1'b0;
  // bus_savestates:88
  assign n26741 = din[21];
  // bus_savestates:88
  assign n26742 = bus_adr == adri;
  // bus_savestates:88
  assign n26743 = n26742 ? n26741 : 1'b0;
  // bus_savestates:88
  assign n26745 = din[22];
  // bus_savestates:88
  assign n26746 = bus_adr == adri;
  // bus_savestates:88
  assign n26747 = n26746 ? n26745 : 1'b0;
  // bus_savestates:88
  assign n26749 = din[23];
  // bus_savestates:88
  assign n26750 = bus_adr == adri;
  // bus_savestates:88
  assign n26751 = n26750 ? n26749 : 1'b0;
  // bus_savestates:88
  assign n26753 = din[24];
  // bus_savestates:88
  assign n26754 = bus_adr == adri;
  // bus_savestates:88
  assign n26755 = n26754 ? n26753 : 1'b0;
  // bus_savestates:88
  assign n26757 = din[25];
  // bus_savestates:88
  assign n26758 = bus_adr == adri;
  // bus_savestates:88
  assign n26759 = n26758 ? n26757 : 1'b0;
  // bus_savestates:88
  assign n26761 = din[26];
  // bus_savestates:88
  assign n26762 = bus_adr == adri;
  // bus_savestates:88
  assign n26763 = n26762 ? n26761 : 1'b0;
  // bus_savestates:48
  assign n26802 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n26763, n26759, n26755, n26751, n26747, n26743, n26739, n26735, n26731, n26727, n26723, n26719, n26715, n26711, n26707, n26703, n26699, n26695, n26691, n26687, n26683, n26679, n26675, n26671, n26667, n26663, n26659};
  // bus_savestates:66
  always @(posedge clk)
    n26803 <= n26654;
  initial
    n26803 = 27'b000000000000000000000000000;
endmodule

module lynx_ereg_ss_4_f02025db7b
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [26:0] din,
   output [26:0] dout);
  wire [26:0] dout_buffer;
  wire [6:0] adri;
  wire n26160;
  wire n26161;
  wire n26162;
  wire n26163;
  wire n26164;
  wire n26165;
  wire n26166;
  wire n26167;
  wire n26168;
  wire n26169;
  wire n26170;
  wire n26171;
  wire n26172;
  wire n26173;
  wire n26174;
  wire n26175;
  wire n26176;
  wire n26177;
  wire n26178;
  wire n26179;
  wire n26180;
  wire n26181;
  wire n26182;
  wire n26183;
  wire n26184;
  wire n26185;
  wire n26186;
  wire n26187;
  wire n26188;
  wire [26:0] n26189;
  wire [26:0] n26190;
  wire [26:0] n26192;
  wire n26195;
  wire n26196;
  wire n26197;
  wire n26199;
  wire n26200;
  wire n26201;
  wire n26203;
  wire n26204;
  wire n26205;
  wire n26207;
  wire n26208;
  wire n26209;
  wire n26211;
  wire n26212;
  wire n26213;
  wire n26215;
  wire n26216;
  wire n26217;
  wire n26219;
  wire n26220;
  wire n26221;
  wire n26223;
  wire n26224;
  wire n26225;
  wire n26227;
  wire n26228;
  wire n26229;
  wire n26231;
  wire n26232;
  wire n26233;
  wire n26235;
  wire n26236;
  wire n26237;
  wire n26239;
  wire n26240;
  wire n26241;
  wire n26243;
  wire n26244;
  wire n26245;
  wire n26247;
  wire n26248;
  wire n26249;
  wire n26251;
  wire n26252;
  wire n26253;
  wire n26255;
  wire n26256;
  wire n26257;
  wire n26259;
  wire n26260;
  wire n26261;
  wire n26263;
  wire n26264;
  wire n26265;
  wire n26267;
  wire n26268;
  wire n26269;
  wire n26271;
  wire n26272;
  wire n26273;
  wire n26275;
  wire n26276;
  wire n26277;
  wire n26279;
  wire n26280;
  wire n26281;
  wire n26283;
  wire n26284;
  wire n26285;
  wire n26287;
  wire n26288;
  wire n26289;
  wire n26291;
  wire n26292;
  wire n26293;
  wire n26295;
  wire n26296;
  wire n26297;
  wire n26299;
  wire n26300;
  wire n26301;
  wire [63:0] n26340;
  reg [26:0] n26341;
  assign bus_dout = n26340; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n26341;
  // bus_savestates:58
  assign adri = 7'b0001100;
  // bus_savestates:74
  assign n26160 = bus_adr == adri;
  // bus_savestates:74
  assign n26161 = bus_wren & n26160;
  // bus_savestates:76
  assign n26162 = bus_din[0];
  // bus_savestates:76
  assign n26163 = bus_din[1];
  // bus_savestates:76
  assign n26164 = bus_din[2];
  // bus_savestates:76
  assign n26165 = bus_din[3];
  // bus_savestates:76
  assign n26166 = bus_din[4];
  // bus_savestates:76
  assign n26167 = bus_din[5];
  // bus_savestates:76
  assign n26168 = bus_din[6];
  // bus_savestates:76
  assign n26169 = bus_din[7];
  // bus_savestates:76
  assign n26170 = bus_din[8];
  // bus_savestates:76
  assign n26171 = bus_din[9];
  // bus_savestates:76
  assign n26172 = bus_din[10];
  // bus_savestates:76
  assign n26173 = bus_din[11];
  // bus_savestates:76
  assign n26174 = bus_din[12];
  // bus_savestates:76
  assign n26175 = bus_din[13];
  // bus_savestates:76
  assign n26176 = bus_din[14];
  // bus_savestates:76
  assign n26177 = bus_din[15];
  // bus_savestates:76
  assign n26178 = bus_din[16];
  // bus_savestates:76
  assign n26179 = bus_din[17];
  // bus_savestates:76
  assign n26180 = bus_din[18];
  // bus_savestates:76
  assign n26181 = bus_din[19];
  // bus_savestates:76
  assign n26182 = bus_din[20];
  // bus_savestates:76
  assign n26183 = bus_din[21];
  // bus_savestates:76
  assign n26184 = bus_din[22];
  // bus_savestates:76
  assign n26185 = bus_din[23];
  // bus_savestates:76
  assign n26186 = bus_din[24];
  // bus_savestates:76
  assign n26187 = bus_din[25];
  // bus_savestates:76
  assign n26188 = bus_din[26];
  // bus_savestates:74
  assign n26189 = {n26188, n26187, n26186, n26185, n26184, n26183, n26182, n26181, n26180, n26179, n26178, n26177, n26176, n26175, n26174, n26173, n26172, n26171, n26170, n26169, n26168, n26167, n26166, n26165, n26164, n26163, n26162};
  // bus_savestates:74
  assign n26190 = n26161 ? n26189 : dout_buffer;
  // bus_savestates:68
  assign n26192 = bus_rst ? 27'b000000000000000000000000000 : n26190;
  // bus_savestates:88
  assign n26195 = din[0];
  // bus_savestates:88
  assign n26196 = bus_adr == adri;
  // bus_savestates:88
  assign n26197 = n26196 ? n26195 : 1'b0;
  // bus_savestates:88
  assign n26199 = din[1];
  // bus_savestates:88
  assign n26200 = bus_adr == adri;
  // bus_savestates:88
  assign n26201 = n26200 ? n26199 : 1'b0;
  // bus_savestates:88
  assign n26203 = din[2];
  // bus_savestates:88
  assign n26204 = bus_adr == adri;
  // bus_savestates:88
  assign n26205 = n26204 ? n26203 : 1'b0;
  // bus_savestates:88
  assign n26207 = din[3];
  // bus_savestates:88
  assign n26208 = bus_adr == adri;
  // bus_savestates:88
  assign n26209 = n26208 ? n26207 : 1'b0;
  // bus_savestates:88
  assign n26211 = din[4];
  // bus_savestates:88
  assign n26212 = bus_adr == adri;
  // bus_savestates:88
  assign n26213 = n26212 ? n26211 : 1'b0;
  // bus_savestates:88
  assign n26215 = din[5];
  // bus_savestates:88
  assign n26216 = bus_adr == adri;
  // bus_savestates:88
  assign n26217 = n26216 ? n26215 : 1'b0;
  // bus_savestates:88
  assign n26219 = din[6];
  // bus_savestates:88
  assign n26220 = bus_adr == adri;
  // bus_savestates:88
  assign n26221 = n26220 ? n26219 : 1'b0;
  // bus_savestates:88
  assign n26223 = din[7];
  // bus_savestates:88
  assign n26224 = bus_adr == adri;
  // bus_savestates:88
  assign n26225 = n26224 ? n26223 : 1'b0;
  // bus_savestates:88
  assign n26227 = din[8];
  // bus_savestates:88
  assign n26228 = bus_adr == adri;
  // bus_savestates:88
  assign n26229 = n26228 ? n26227 : 1'b0;
  // bus_savestates:88
  assign n26231 = din[9];
  // bus_savestates:88
  assign n26232 = bus_adr == adri;
  // bus_savestates:88
  assign n26233 = n26232 ? n26231 : 1'b0;
  // bus_savestates:88
  assign n26235 = din[10];
  // bus_savestates:88
  assign n26236 = bus_adr == adri;
  // bus_savestates:88
  assign n26237 = n26236 ? n26235 : 1'b0;
  // bus_savestates:88
  assign n26239 = din[11];
  // bus_savestates:88
  assign n26240 = bus_adr == adri;
  // bus_savestates:88
  assign n26241 = n26240 ? n26239 : 1'b0;
  // bus_savestates:88
  assign n26243 = din[12];
  // bus_savestates:88
  assign n26244 = bus_adr == adri;
  // bus_savestates:88
  assign n26245 = n26244 ? n26243 : 1'b0;
  // bus_savestates:88
  assign n26247 = din[13];
  // bus_savestates:88
  assign n26248 = bus_adr == adri;
  // bus_savestates:88
  assign n26249 = n26248 ? n26247 : 1'b0;
  // bus_savestates:88
  assign n26251 = din[14];
  // bus_savestates:88
  assign n26252 = bus_adr == adri;
  // bus_savestates:88
  assign n26253 = n26252 ? n26251 : 1'b0;
  // bus_savestates:88
  assign n26255 = din[15];
  // bus_savestates:88
  assign n26256 = bus_adr == adri;
  // bus_savestates:88
  assign n26257 = n26256 ? n26255 : 1'b0;
  // bus_savestates:88
  assign n26259 = din[16];
  // bus_savestates:88
  assign n26260 = bus_adr == adri;
  // bus_savestates:88
  assign n26261 = n26260 ? n26259 : 1'b0;
  // bus_savestates:88
  assign n26263 = din[17];
  // bus_savestates:88
  assign n26264 = bus_adr == adri;
  // bus_savestates:88
  assign n26265 = n26264 ? n26263 : 1'b0;
  // bus_savestates:88
  assign n26267 = din[18];
  // bus_savestates:88
  assign n26268 = bus_adr == adri;
  // bus_savestates:88
  assign n26269 = n26268 ? n26267 : 1'b0;
  // bus_savestates:88
  assign n26271 = din[19];
  // bus_savestates:88
  assign n26272 = bus_adr == adri;
  // bus_savestates:88
  assign n26273 = n26272 ? n26271 : 1'b0;
  // bus_savestates:88
  assign n26275 = din[20];
  // bus_savestates:88
  assign n26276 = bus_adr == adri;
  // bus_savestates:88
  assign n26277 = n26276 ? n26275 : 1'b0;
  // bus_savestates:88
  assign n26279 = din[21];
  // bus_savestates:88
  assign n26280 = bus_adr == adri;
  // bus_savestates:88
  assign n26281 = n26280 ? n26279 : 1'b0;
  // bus_savestates:88
  assign n26283 = din[22];
  // bus_savestates:88
  assign n26284 = bus_adr == adri;
  // bus_savestates:88
  assign n26285 = n26284 ? n26283 : 1'b0;
  // bus_savestates:88
  assign n26287 = din[23];
  // bus_savestates:88
  assign n26288 = bus_adr == adri;
  // bus_savestates:88
  assign n26289 = n26288 ? n26287 : 1'b0;
  // bus_savestates:88
  assign n26291 = din[24];
  // bus_savestates:88
  assign n26292 = bus_adr == adri;
  // bus_savestates:88
  assign n26293 = n26292 ? n26291 : 1'b0;
  // bus_savestates:88
  assign n26295 = din[25];
  // bus_savestates:88
  assign n26296 = bus_adr == adri;
  // bus_savestates:88
  assign n26297 = n26296 ? n26295 : 1'b0;
  // bus_savestates:88
  assign n26299 = din[26];
  // bus_savestates:88
  assign n26300 = bus_adr == adri;
  // bus_savestates:88
  assign n26301 = n26300 ? n26299 : 1'b0;
  // bus_savestates:48
  assign n26340 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n26301, n26297, n26293, n26289, n26285, n26281, n26277, n26273, n26269, n26265, n26261, n26257, n26253, n26249, n26245, n26241, n26237, n26233, n26229, n26225, n26221, n26217, n26213, n26209, n26205, n26201, n26197};
  // bus_savestates:66
  always @(posedge clk)
    n26341 <= n26192;
  initial
    n26341 = 27'b000000000000000000000000000;
endmodule

module lynx_ereg_ss_3_f02025db7b
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [26:0] din,
   output [26:0] dout);
  wire [26:0] dout_buffer;
  wire [6:0] adri;
  wire n25698;
  wire n25699;
  wire n25700;
  wire n25701;
  wire n25702;
  wire n25703;
  wire n25704;
  wire n25705;
  wire n25706;
  wire n25707;
  wire n25708;
  wire n25709;
  wire n25710;
  wire n25711;
  wire n25712;
  wire n25713;
  wire n25714;
  wire n25715;
  wire n25716;
  wire n25717;
  wire n25718;
  wire n25719;
  wire n25720;
  wire n25721;
  wire n25722;
  wire n25723;
  wire n25724;
  wire n25725;
  wire n25726;
  wire [26:0] n25727;
  wire [26:0] n25728;
  wire [26:0] n25730;
  wire n25733;
  wire n25734;
  wire n25735;
  wire n25737;
  wire n25738;
  wire n25739;
  wire n25741;
  wire n25742;
  wire n25743;
  wire n25745;
  wire n25746;
  wire n25747;
  wire n25749;
  wire n25750;
  wire n25751;
  wire n25753;
  wire n25754;
  wire n25755;
  wire n25757;
  wire n25758;
  wire n25759;
  wire n25761;
  wire n25762;
  wire n25763;
  wire n25765;
  wire n25766;
  wire n25767;
  wire n25769;
  wire n25770;
  wire n25771;
  wire n25773;
  wire n25774;
  wire n25775;
  wire n25777;
  wire n25778;
  wire n25779;
  wire n25781;
  wire n25782;
  wire n25783;
  wire n25785;
  wire n25786;
  wire n25787;
  wire n25789;
  wire n25790;
  wire n25791;
  wire n25793;
  wire n25794;
  wire n25795;
  wire n25797;
  wire n25798;
  wire n25799;
  wire n25801;
  wire n25802;
  wire n25803;
  wire n25805;
  wire n25806;
  wire n25807;
  wire n25809;
  wire n25810;
  wire n25811;
  wire n25813;
  wire n25814;
  wire n25815;
  wire n25817;
  wire n25818;
  wire n25819;
  wire n25821;
  wire n25822;
  wire n25823;
  wire n25825;
  wire n25826;
  wire n25827;
  wire n25829;
  wire n25830;
  wire n25831;
  wire n25833;
  wire n25834;
  wire n25835;
  wire n25837;
  wire n25838;
  wire n25839;
  wire [63:0] n25878;
  reg [26:0] n25879;
  assign bus_dout = n25878; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n25879;
  // bus_savestates:58
  assign adri = 7'b0001011;
  // bus_savestates:74
  assign n25698 = bus_adr == adri;
  // bus_savestates:74
  assign n25699 = bus_wren & n25698;
  // bus_savestates:76
  assign n25700 = bus_din[0];
  // bus_savestates:76
  assign n25701 = bus_din[1];
  // bus_savestates:76
  assign n25702 = bus_din[2];
  // bus_savestates:76
  assign n25703 = bus_din[3];
  // bus_savestates:76
  assign n25704 = bus_din[4];
  // bus_savestates:76
  assign n25705 = bus_din[5];
  // bus_savestates:76
  assign n25706 = bus_din[6];
  // bus_savestates:76
  assign n25707 = bus_din[7];
  // bus_savestates:76
  assign n25708 = bus_din[8];
  // bus_savestates:76
  assign n25709 = bus_din[9];
  // bus_savestates:76
  assign n25710 = bus_din[10];
  // bus_savestates:76
  assign n25711 = bus_din[11];
  // bus_savestates:76
  assign n25712 = bus_din[12];
  // bus_savestates:76
  assign n25713 = bus_din[13];
  // bus_savestates:76
  assign n25714 = bus_din[14];
  // bus_savestates:76
  assign n25715 = bus_din[15];
  // bus_savestates:76
  assign n25716 = bus_din[16];
  // bus_savestates:76
  assign n25717 = bus_din[17];
  // bus_savestates:76
  assign n25718 = bus_din[18];
  // bus_savestates:76
  assign n25719 = bus_din[19];
  // bus_savestates:76
  assign n25720 = bus_din[20];
  // bus_savestates:76
  assign n25721 = bus_din[21];
  // bus_savestates:76
  assign n25722 = bus_din[22];
  // bus_savestates:76
  assign n25723 = bus_din[23];
  // bus_savestates:76
  assign n25724 = bus_din[24];
  // bus_savestates:76
  assign n25725 = bus_din[25];
  // bus_savestates:76
  assign n25726 = bus_din[26];
  // bus_savestates:74
  assign n25727 = {n25726, n25725, n25724, n25723, n25722, n25721, n25720, n25719, n25718, n25717, n25716, n25715, n25714, n25713, n25712, n25711, n25710, n25709, n25708, n25707, n25706, n25705, n25704, n25703, n25702, n25701, n25700};
  // bus_savestates:74
  assign n25728 = n25699 ? n25727 : dout_buffer;
  // bus_savestates:68
  assign n25730 = bus_rst ? 27'b000000000000000000000000000 : n25728;
  // bus_savestates:88
  assign n25733 = din[0];
  // bus_savestates:88
  assign n25734 = bus_adr == adri;
  // bus_savestates:88
  assign n25735 = n25734 ? n25733 : 1'b0;
  // bus_savestates:88
  assign n25737 = din[1];
  // bus_savestates:88
  assign n25738 = bus_adr == adri;
  // bus_savestates:88
  assign n25739 = n25738 ? n25737 : 1'b0;
  // bus_savestates:88
  assign n25741 = din[2];
  // bus_savestates:88
  assign n25742 = bus_adr == adri;
  // bus_savestates:88
  assign n25743 = n25742 ? n25741 : 1'b0;
  // bus_savestates:88
  assign n25745 = din[3];
  // bus_savestates:88
  assign n25746 = bus_adr == adri;
  // bus_savestates:88
  assign n25747 = n25746 ? n25745 : 1'b0;
  // bus_savestates:88
  assign n25749 = din[4];
  // bus_savestates:88
  assign n25750 = bus_adr == adri;
  // bus_savestates:88
  assign n25751 = n25750 ? n25749 : 1'b0;
  // bus_savestates:88
  assign n25753 = din[5];
  // bus_savestates:88
  assign n25754 = bus_adr == adri;
  // bus_savestates:88
  assign n25755 = n25754 ? n25753 : 1'b0;
  // bus_savestates:88
  assign n25757 = din[6];
  // bus_savestates:88
  assign n25758 = bus_adr == adri;
  // bus_savestates:88
  assign n25759 = n25758 ? n25757 : 1'b0;
  // bus_savestates:88
  assign n25761 = din[7];
  // bus_savestates:88
  assign n25762 = bus_adr == adri;
  // bus_savestates:88
  assign n25763 = n25762 ? n25761 : 1'b0;
  // bus_savestates:88
  assign n25765 = din[8];
  // bus_savestates:88
  assign n25766 = bus_adr == adri;
  // bus_savestates:88
  assign n25767 = n25766 ? n25765 : 1'b0;
  // bus_savestates:88
  assign n25769 = din[9];
  // bus_savestates:88
  assign n25770 = bus_adr == adri;
  // bus_savestates:88
  assign n25771 = n25770 ? n25769 : 1'b0;
  // bus_savestates:88
  assign n25773 = din[10];
  // bus_savestates:88
  assign n25774 = bus_adr == adri;
  // bus_savestates:88
  assign n25775 = n25774 ? n25773 : 1'b0;
  // bus_savestates:88
  assign n25777 = din[11];
  // bus_savestates:88
  assign n25778 = bus_adr == adri;
  // bus_savestates:88
  assign n25779 = n25778 ? n25777 : 1'b0;
  // bus_savestates:88
  assign n25781 = din[12];
  // bus_savestates:88
  assign n25782 = bus_adr == adri;
  // bus_savestates:88
  assign n25783 = n25782 ? n25781 : 1'b0;
  // bus_savestates:88
  assign n25785 = din[13];
  // bus_savestates:88
  assign n25786 = bus_adr == adri;
  // bus_savestates:88
  assign n25787 = n25786 ? n25785 : 1'b0;
  // bus_savestates:88
  assign n25789 = din[14];
  // bus_savestates:88
  assign n25790 = bus_adr == adri;
  // bus_savestates:88
  assign n25791 = n25790 ? n25789 : 1'b0;
  // bus_savestates:88
  assign n25793 = din[15];
  // bus_savestates:88
  assign n25794 = bus_adr == adri;
  // bus_savestates:88
  assign n25795 = n25794 ? n25793 : 1'b0;
  // bus_savestates:88
  assign n25797 = din[16];
  // bus_savestates:88
  assign n25798 = bus_adr == adri;
  // bus_savestates:88
  assign n25799 = n25798 ? n25797 : 1'b0;
  // bus_savestates:88
  assign n25801 = din[17];
  // bus_savestates:88
  assign n25802 = bus_adr == adri;
  // bus_savestates:88
  assign n25803 = n25802 ? n25801 : 1'b0;
  // bus_savestates:88
  assign n25805 = din[18];
  // bus_savestates:88
  assign n25806 = bus_adr == adri;
  // bus_savestates:88
  assign n25807 = n25806 ? n25805 : 1'b0;
  // bus_savestates:88
  assign n25809 = din[19];
  // bus_savestates:88
  assign n25810 = bus_adr == adri;
  // bus_savestates:88
  assign n25811 = n25810 ? n25809 : 1'b0;
  // bus_savestates:88
  assign n25813 = din[20];
  // bus_savestates:88
  assign n25814 = bus_adr == adri;
  // bus_savestates:88
  assign n25815 = n25814 ? n25813 : 1'b0;
  // bus_savestates:88
  assign n25817 = din[21];
  // bus_savestates:88
  assign n25818 = bus_adr == adri;
  // bus_savestates:88
  assign n25819 = n25818 ? n25817 : 1'b0;
  // bus_savestates:88
  assign n25821 = din[22];
  // bus_savestates:88
  assign n25822 = bus_adr == adri;
  // bus_savestates:88
  assign n25823 = n25822 ? n25821 : 1'b0;
  // bus_savestates:88
  assign n25825 = din[23];
  // bus_savestates:88
  assign n25826 = bus_adr == adri;
  // bus_savestates:88
  assign n25827 = n25826 ? n25825 : 1'b0;
  // bus_savestates:88
  assign n25829 = din[24];
  // bus_savestates:88
  assign n25830 = bus_adr == adri;
  // bus_savestates:88
  assign n25831 = n25830 ? n25829 : 1'b0;
  // bus_savestates:88
  assign n25833 = din[25];
  // bus_savestates:88
  assign n25834 = bus_adr == adri;
  // bus_savestates:88
  assign n25835 = n25834 ? n25833 : 1'b0;
  // bus_savestates:88
  assign n25837 = din[26];
  // bus_savestates:88
  assign n25838 = bus_adr == adri;
  // bus_savestates:88
  assign n25839 = n25838 ? n25837 : 1'b0;
  // bus_savestates:48
  assign n25878 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n25839, n25835, n25831, n25827, n25823, n25819, n25815, n25811, n25807, n25803, n25799, n25795, n25791, n25787, n25783, n25779, n25775, n25771, n25767, n25763, n25759, n25755, n25751, n25747, n25743, n25739, n25735};
  // bus_savestates:66
  always @(posedge clk)
    n25879 <= n25730;
  initial
    n25879 = 27'b000000000000000000000000000;
endmodule

module lynx_ereg_ss_2_f02025db7b
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [26:0] din,
   output [26:0] dout);
  wire [26:0] dout_buffer;
  wire [6:0] adri;
  wire n25304;
  wire n25305;
  wire n25306;
  wire n25307;
  wire n25308;
  wire n25309;
  wire n25310;
  wire n25311;
  wire n25312;
  wire n25313;
  wire n25314;
  wire n25315;
  wire n25316;
  wire n25317;
  wire n25318;
  wire n25319;
  wire n25320;
  wire n25321;
  wire n25322;
  wire n25323;
  wire n25324;
  wire n25325;
  wire n25326;
  wire n25327;
  wire n25328;
  wire n25329;
  wire n25330;
  wire n25331;
  wire n25332;
  wire [26:0] n25333;
  wire [26:0] n25334;
  wire [26:0] n25336;
  wire n25339;
  wire n25340;
  wire n25341;
  wire n25343;
  wire n25344;
  wire n25345;
  wire n25347;
  wire n25348;
  wire n25349;
  wire n25351;
  wire n25352;
  wire n25353;
  wire n25355;
  wire n25356;
  wire n25357;
  wire n25359;
  wire n25360;
  wire n25361;
  wire n25363;
  wire n25364;
  wire n25365;
  wire n25367;
  wire n25368;
  wire n25369;
  wire n25371;
  wire n25372;
  wire n25373;
  wire n25375;
  wire n25376;
  wire n25377;
  wire n25379;
  wire n25380;
  wire n25381;
  wire n25383;
  wire n25384;
  wire n25385;
  wire n25387;
  wire n25388;
  wire n25389;
  wire n25391;
  wire n25392;
  wire n25393;
  wire n25395;
  wire n25396;
  wire n25397;
  wire n25399;
  wire n25400;
  wire n25401;
  wire n25403;
  wire n25404;
  wire n25405;
  wire n25407;
  wire n25408;
  wire n25409;
  wire n25411;
  wire n25412;
  wire n25413;
  wire n25415;
  wire n25416;
  wire n25417;
  wire n25419;
  wire n25420;
  wire n25421;
  wire n25423;
  wire n25424;
  wire n25425;
  wire n25427;
  wire n25428;
  wire n25429;
  wire n25431;
  wire n25432;
  wire n25433;
  wire n25435;
  wire n25436;
  wire n25437;
  wire n25439;
  wire n25440;
  wire n25441;
  wire n25443;
  wire n25444;
  wire n25445;
  wire [63:0] n25484;
  reg [26:0] n25485;
  assign bus_dout = n25484; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n25485;
  // bus_savestates:58
  assign adri = 7'b0001010;
  // bus_savestates:74
  assign n25304 = bus_adr == adri;
  // bus_savestates:74
  assign n25305 = bus_wren & n25304;
  // bus_savestates:76
  assign n25306 = bus_din[0];
  // bus_savestates:76
  assign n25307 = bus_din[1];
  // bus_savestates:76
  assign n25308 = bus_din[2];
  // bus_savestates:76
  assign n25309 = bus_din[3];
  // bus_savestates:76
  assign n25310 = bus_din[4];
  // bus_savestates:76
  assign n25311 = bus_din[5];
  // bus_savestates:76
  assign n25312 = bus_din[6];
  // bus_savestates:76
  assign n25313 = bus_din[7];
  // bus_savestates:76
  assign n25314 = bus_din[8];
  // bus_savestates:76
  assign n25315 = bus_din[9];
  // bus_savestates:76
  assign n25316 = bus_din[10];
  // bus_savestates:76
  assign n25317 = bus_din[11];
  // bus_savestates:76
  assign n25318 = bus_din[12];
  // bus_savestates:76
  assign n25319 = bus_din[13];
  // bus_savestates:76
  assign n25320 = bus_din[14];
  // bus_savestates:76
  assign n25321 = bus_din[15];
  // bus_savestates:76
  assign n25322 = bus_din[16];
  // bus_savestates:76
  assign n25323 = bus_din[17];
  // bus_savestates:76
  assign n25324 = bus_din[18];
  // bus_savestates:76
  assign n25325 = bus_din[19];
  // bus_savestates:76
  assign n25326 = bus_din[20];
  // bus_savestates:76
  assign n25327 = bus_din[21];
  // bus_savestates:76
  assign n25328 = bus_din[22];
  // bus_savestates:76
  assign n25329 = bus_din[23];
  // bus_savestates:76
  assign n25330 = bus_din[24];
  // bus_savestates:76
  assign n25331 = bus_din[25];
  // bus_savestates:76
  assign n25332 = bus_din[26];
  // bus_savestates:74
  assign n25333 = {n25332, n25331, n25330, n25329, n25328, n25327, n25326, n25325, n25324, n25323, n25322, n25321, n25320, n25319, n25318, n25317, n25316, n25315, n25314, n25313, n25312, n25311, n25310, n25309, n25308, n25307, n25306};
  // bus_savestates:74
  assign n25334 = n25305 ? n25333 : dout_buffer;
  // bus_savestates:68
  assign n25336 = bus_rst ? 27'b000000000000000000000000000 : n25334;
  // bus_savestates:88
  assign n25339 = din[0];
  // bus_savestates:88
  assign n25340 = bus_adr == adri;
  // bus_savestates:88
  assign n25341 = n25340 ? n25339 : 1'b0;
  // bus_savestates:88
  assign n25343 = din[1];
  // bus_savestates:88
  assign n25344 = bus_adr == adri;
  // bus_savestates:88
  assign n25345 = n25344 ? n25343 : 1'b0;
  // bus_savestates:88
  assign n25347 = din[2];
  // bus_savestates:88
  assign n25348 = bus_adr == adri;
  // bus_savestates:88
  assign n25349 = n25348 ? n25347 : 1'b0;
  // bus_savestates:88
  assign n25351 = din[3];
  // bus_savestates:88
  assign n25352 = bus_adr == adri;
  // bus_savestates:88
  assign n25353 = n25352 ? n25351 : 1'b0;
  // bus_savestates:88
  assign n25355 = din[4];
  // bus_savestates:88
  assign n25356 = bus_adr == adri;
  // bus_savestates:88
  assign n25357 = n25356 ? n25355 : 1'b0;
  // bus_savestates:88
  assign n25359 = din[5];
  // bus_savestates:88
  assign n25360 = bus_adr == adri;
  // bus_savestates:88
  assign n25361 = n25360 ? n25359 : 1'b0;
  // bus_savestates:88
  assign n25363 = din[6];
  // bus_savestates:88
  assign n25364 = bus_adr == adri;
  // bus_savestates:88
  assign n25365 = n25364 ? n25363 : 1'b0;
  // bus_savestates:88
  assign n25367 = din[7];
  // bus_savestates:88
  assign n25368 = bus_adr == adri;
  // bus_savestates:88
  assign n25369 = n25368 ? n25367 : 1'b0;
  // bus_savestates:88
  assign n25371 = din[8];
  // bus_savestates:88
  assign n25372 = bus_adr == adri;
  // bus_savestates:88
  assign n25373 = n25372 ? n25371 : 1'b0;
  // bus_savestates:88
  assign n25375 = din[9];
  // bus_savestates:88
  assign n25376 = bus_adr == adri;
  // bus_savestates:88
  assign n25377 = n25376 ? n25375 : 1'b0;
  // bus_savestates:88
  assign n25379 = din[10];
  // bus_savestates:88
  assign n25380 = bus_adr == adri;
  // bus_savestates:88
  assign n25381 = n25380 ? n25379 : 1'b0;
  // bus_savestates:88
  assign n25383 = din[11];
  // bus_savestates:88
  assign n25384 = bus_adr == adri;
  // bus_savestates:88
  assign n25385 = n25384 ? n25383 : 1'b0;
  // bus_savestates:88
  assign n25387 = din[12];
  // bus_savestates:88
  assign n25388 = bus_adr == adri;
  // bus_savestates:88
  assign n25389 = n25388 ? n25387 : 1'b0;
  // bus_savestates:88
  assign n25391 = din[13];
  // bus_savestates:88
  assign n25392 = bus_adr == adri;
  // bus_savestates:88
  assign n25393 = n25392 ? n25391 : 1'b0;
  // bus_savestates:88
  assign n25395 = din[14];
  // bus_savestates:88
  assign n25396 = bus_adr == adri;
  // bus_savestates:88
  assign n25397 = n25396 ? n25395 : 1'b0;
  // bus_savestates:88
  assign n25399 = din[15];
  // bus_savestates:88
  assign n25400 = bus_adr == adri;
  // bus_savestates:88
  assign n25401 = n25400 ? n25399 : 1'b0;
  // bus_savestates:88
  assign n25403 = din[16];
  // bus_savestates:88
  assign n25404 = bus_adr == adri;
  // bus_savestates:88
  assign n25405 = n25404 ? n25403 : 1'b0;
  // bus_savestates:88
  assign n25407 = din[17];
  // bus_savestates:88
  assign n25408 = bus_adr == adri;
  // bus_savestates:88
  assign n25409 = n25408 ? n25407 : 1'b0;
  // bus_savestates:88
  assign n25411 = din[18];
  // bus_savestates:88
  assign n25412 = bus_adr == adri;
  // bus_savestates:88
  assign n25413 = n25412 ? n25411 : 1'b0;
  // bus_savestates:88
  assign n25415 = din[19];
  // bus_savestates:88
  assign n25416 = bus_adr == adri;
  // bus_savestates:88
  assign n25417 = n25416 ? n25415 : 1'b0;
  // bus_savestates:88
  assign n25419 = din[20];
  // bus_savestates:88
  assign n25420 = bus_adr == adri;
  // bus_savestates:88
  assign n25421 = n25420 ? n25419 : 1'b0;
  // bus_savestates:88
  assign n25423 = din[21];
  // bus_savestates:88
  assign n25424 = bus_adr == adri;
  // bus_savestates:88
  assign n25425 = n25424 ? n25423 : 1'b0;
  // bus_savestates:88
  assign n25427 = din[22];
  // bus_savestates:88
  assign n25428 = bus_adr == adri;
  // bus_savestates:88
  assign n25429 = n25428 ? n25427 : 1'b0;
  // bus_savestates:88
  assign n25431 = din[23];
  // bus_savestates:88
  assign n25432 = bus_adr == adri;
  // bus_savestates:88
  assign n25433 = n25432 ? n25431 : 1'b0;
  // bus_savestates:88
  assign n25435 = din[24];
  // bus_savestates:88
  assign n25436 = bus_adr == adri;
  // bus_savestates:88
  assign n25437 = n25436 ? n25435 : 1'b0;
  // bus_savestates:88
  assign n25439 = din[25];
  // bus_savestates:88
  assign n25440 = bus_adr == adri;
  // bus_savestates:88
  assign n25441 = n25440 ? n25439 : 1'b0;
  // bus_savestates:88
  assign n25443 = din[26];
  // bus_savestates:88
  assign n25444 = bus_adr == adri;
  // bus_savestates:88
  assign n25445 = n25444 ? n25443 : 1'b0;
  // bus_savestates:48
  assign n25484 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n25445, n25441, n25437, n25433, n25429, n25425, n25421, n25417, n25413, n25409, n25405, n25401, n25397, n25393, n25389, n25385, n25381, n25377, n25373, n25369, n25365, n25361, n25357, n25353, n25349, n25345, n25341};
  // bus_savestates:66
  always @(posedge clk)
    n25485 <= n25336;
  initial
    n25485 = 27'b000000000000000000000000000;
endmodule

module lynx_ereg_ss_1_f02025db7b
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [26:0] din,
   output [26:0] dout);
  wire [26:0] dout_buffer;
  wire [6:0] adri;
  wire n24842;
  wire n24843;
  wire n24844;
  wire n24845;
  wire n24846;
  wire n24847;
  wire n24848;
  wire n24849;
  wire n24850;
  wire n24851;
  wire n24852;
  wire n24853;
  wire n24854;
  wire n24855;
  wire n24856;
  wire n24857;
  wire n24858;
  wire n24859;
  wire n24860;
  wire n24861;
  wire n24862;
  wire n24863;
  wire n24864;
  wire n24865;
  wire n24866;
  wire n24867;
  wire n24868;
  wire n24869;
  wire n24870;
  wire [26:0] n24871;
  wire [26:0] n24872;
  wire [26:0] n24874;
  wire n24877;
  wire n24878;
  wire n24879;
  wire n24881;
  wire n24882;
  wire n24883;
  wire n24885;
  wire n24886;
  wire n24887;
  wire n24889;
  wire n24890;
  wire n24891;
  wire n24893;
  wire n24894;
  wire n24895;
  wire n24897;
  wire n24898;
  wire n24899;
  wire n24901;
  wire n24902;
  wire n24903;
  wire n24905;
  wire n24906;
  wire n24907;
  wire n24909;
  wire n24910;
  wire n24911;
  wire n24913;
  wire n24914;
  wire n24915;
  wire n24917;
  wire n24918;
  wire n24919;
  wire n24921;
  wire n24922;
  wire n24923;
  wire n24925;
  wire n24926;
  wire n24927;
  wire n24929;
  wire n24930;
  wire n24931;
  wire n24933;
  wire n24934;
  wire n24935;
  wire n24937;
  wire n24938;
  wire n24939;
  wire n24941;
  wire n24942;
  wire n24943;
  wire n24945;
  wire n24946;
  wire n24947;
  wire n24949;
  wire n24950;
  wire n24951;
  wire n24953;
  wire n24954;
  wire n24955;
  wire n24957;
  wire n24958;
  wire n24959;
  wire n24961;
  wire n24962;
  wire n24963;
  wire n24965;
  wire n24966;
  wire n24967;
  wire n24969;
  wire n24970;
  wire n24971;
  wire n24973;
  wire n24974;
  wire n24975;
  wire n24977;
  wire n24978;
  wire n24979;
  wire n24981;
  wire n24982;
  wire n24983;
  wire [63:0] n25022;
  reg [26:0] n25023;
  assign bus_dout = n25022; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n25023;
  // bus_savestates:58
  assign adri = 7'b0001001;
  // bus_savestates:74
  assign n24842 = bus_adr == adri;
  // bus_savestates:74
  assign n24843 = bus_wren & n24842;
  // bus_savestates:76
  assign n24844 = bus_din[0];
  // bus_savestates:76
  assign n24845 = bus_din[1];
  // bus_savestates:76
  assign n24846 = bus_din[2];
  // bus_savestates:76
  assign n24847 = bus_din[3];
  // bus_savestates:76
  assign n24848 = bus_din[4];
  // bus_savestates:76
  assign n24849 = bus_din[5];
  // bus_savestates:76
  assign n24850 = bus_din[6];
  // bus_savestates:76
  assign n24851 = bus_din[7];
  // bus_savestates:76
  assign n24852 = bus_din[8];
  // bus_savestates:76
  assign n24853 = bus_din[9];
  // bus_savestates:76
  assign n24854 = bus_din[10];
  // bus_savestates:76
  assign n24855 = bus_din[11];
  // bus_savestates:76
  assign n24856 = bus_din[12];
  // bus_savestates:76
  assign n24857 = bus_din[13];
  // bus_savestates:76
  assign n24858 = bus_din[14];
  // bus_savestates:76
  assign n24859 = bus_din[15];
  // bus_savestates:76
  assign n24860 = bus_din[16];
  // bus_savestates:76
  assign n24861 = bus_din[17];
  // bus_savestates:76
  assign n24862 = bus_din[18];
  // bus_savestates:76
  assign n24863 = bus_din[19];
  // bus_savestates:76
  assign n24864 = bus_din[20];
  // bus_savestates:76
  assign n24865 = bus_din[21];
  // bus_savestates:76
  assign n24866 = bus_din[22];
  // bus_savestates:76
  assign n24867 = bus_din[23];
  // bus_savestates:76
  assign n24868 = bus_din[24];
  // bus_savestates:76
  assign n24869 = bus_din[25];
  // bus_savestates:76
  assign n24870 = bus_din[26];
  // bus_savestates:74
  assign n24871 = {n24870, n24869, n24868, n24867, n24866, n24865, n24864, n24863, n24862, n24861, n24860, n24859, n24858, n24857, n24856, n24855, n24854, n24853, n24852, n24851, n24850, n24849, n24848, n24847, n24846, n24845, n24844};
  // bus_savestates:74
  assign n24872 = n24843 ? n24871 : dout_buffer;
  // bus_savestates:68
  assign n24874 = bus_rst ? 27'b000000000000000000000000000 : n24872;
  // bus_savestates:88
  assign n24877 = din[0];
  // bus_savestates:88
  assign n24878 = bus_adr == adri;
  // bus_savestates:88
  assign n24879 = n24878 ? n24877 : 1'b0;
  // bus_savestates:88
  assign n24881 = din[1];
  // bus_savestates:88
  assign n24882 = bus_adr == adri;
  // bus_savestates:88
  assign n24883 = n24882 ? n24881 : 1'b0;
  // bus_savestates:88
  assign n24885 = din[2];
  // bus_savestates:88
  assign n24886 = bus_adr == adri;
  // bus_savestates:88
  assign n24887 = n24886 ? n24885 : 1'b0;
  // bus_savestates:88
  assign n24889 = din[3];
  // bus_savestates:88
  assign n24890 = bus_adr == adri;
  // bus_savestates:88
  assign n24891 = n24890 ? n24889 : 1'b0;
  // bus_savestates:88
  assign n24893 = din[4];
  // bus_savestates:88
  assign n24894 = bus_adr == adri;
  // bus_savestates:88
  assign n24895 = n24894 ? n24893 : 1'b0;
  // bus_savestates:88
  assign n24897 = din[5];
  // bus_savestates:88
  assign n24898 = bus_adr == adri;
  // bus_savestates:88
  assign n24899 = n24898 ? n24897 : 1'b0;
  // bus_savestates:88
  assign n24901 = din[6];
  // bus_savestates:88
  assign n24902 = bus_adr == adri;
  // bus_savestates:88
  assign n24903 = n24902 ? n24901 : 1'b0;
  // bus_savestates:88
  assign n24905 = din[7];
  // bus_savestates:88
  assign n24906 = bus_adr == adri;
  // bus_savestates:88
  assign n24907 = n24906 ? n24905 : 1'b0;
  // bus_savestates:88
  assign n24909 = din[8];
  // bus_savestates:88
  assign n24910 = bus_adr == adri;
  // bus_savestates:88
  assign n24911 = n24910 ? n24909 : 1'b0;
  // bus_savestates:88
  assign n24913 = din[9];
  // bus_savestates:88
  assign n24914 = bus_adr == adri;
  // bus_savestates:88
  assign n24915 = n24914 ? n24913 : 1'b0;
  // bus_savestates:88
  assign n24917 = din[10];
  // bus_savestates:88
  assign n24918 = bus_adr == adri;
  // bus_savestates:88
  assign n24919 = n24918 ? n24917 : 1'b0;
  // bus_savestates:88
  assign n24921 = din[11];
  // bus_savestates:88
  assign n24922 = bus_adr == adri;
  // bus_savestates:88
  assign n24923 = n24922 ? n24921 : 1'b0;
  // bus_savestates:88
  assign n24925 = din[12];
  // bus_savestates:88
  assign n24926 = bus_adr == adri;
  // bus_savestates:88
  assign n24927 = n24926 ? n24925 : 1'b0;
  // bus_savestates:88
  assign n24929 = din[13];
  // bus_savestates:88
  assign n24930 = bus_adr == adri;
  // bus_savestates:88
  assign n24931 = n24930 ? n24929 : 1'b0;
  // bus_savestates:88
  assign n24933 = din[14];
  // bus_savestates:88
  assign n24934 = bus_adr == adri;
  // bus_savestates:88
  assign n24935 = n24934 ? n24933 : 1'b0;
  // bus_savestates:88
  assign n24937 = din[15];
  // bus_savestates:88
  assign n24938 = bus_adr == adri;
  // bus_savestates:88
  assign n24939 = n24938 ? n24937 : 1'b0;
  // bus_savestates:88
  assign n24941 = din[16];
  // bus_savestates:88
  assign n24942 = bus_adr == adri;
  // bus_savestates:88
  assign n24943 = n24942 ? n24941 : 1'b0;
  // bus_savestates:88
  assign n24945 = din[17];
  // bus_savestates:88
  assign n24946 = bus_adr == adri;
  // bus_savestates:88
  assign n24947 = n24946 ? n24945 : 1'b0;
  // bus_savestates:88
  assign n24949 = din[18];
  // bus_savestates:88
  assign n24950 = bus_adr == adri;
  // bus_savestates:88
  assign n24951 = n24950 ? n24949 : 1'b0;
  // bus_savestates:88
  assign n24953 = din[19];
  // bus_savestates:88
  assign n24954 = bus_adr == adri;
  // bus_savestates:88
  assign n24955 = n24954 ? n24953 : 1'b0;
  // bus_savestates:88
  assign n24957 = din[20];
  // bus_savestates:88
  assign n24958 = bus_adr == adri;
  // bus_savestates:88
  assign n24959 = n24958 ? n24957 : 1'b0;
  // bus_savestates:88
  assign n24961 = din[21];
  // bus_savestates:88
  assign n24962 = bus_adr == adri;
  // bus_savestates:88
  assign n24963 = n24962 ? n24961 : 1'b0;
  // bus_savestates:88
  assign n24965 = din[22];
  // bus_savestates:88
  assign n24966 = bus_adr == adri;
  // bus_savestates:88
  assign n24967 = n24966 ? n24965 : 1'b0;
  // bus_savestates:88
  assign n24969 = din[23];
  // bus_savestates:88
  assign n24970 = bus_adr == adri;
  // bus_savestates:88
  assign n24971 = n24970 ? n24969 : 1'b0;
  // bus_savestates:88
  assign n24973 = din[24];
  // bus_savestates:88
  assign n24974 = bus_adr == adri;
  // bus_savestates:88
  assign n24975 = n24974 ? n24973 : 1'b0;
  // bus_savestates:88
  assign n24977 = din[25];
  // bus_savestates:88
  assign n24978 = bus_adr == adri;
  // bus_savestates:88
  assign n24979 = n24978 ? n24977 : 1'b0;
  // bus_savestates:88
  assign n24981 = din[26];
  // bus_savestates:88
  assign n24982 = bus_adr == adri;
  // bus_savestates:88
  assign n24983 = n24982 ? n24981 : 1'b0;
  // bus_savestates:48
  assign n25022 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n24983, n24979, n24975, n24971, n24967, n24963, n24959, n24955, n24951, n24947, n24943, n24939, n24935, n24931, n24927, n24923, n24919, n24915, n24911, n24907, n24903, n24899, n24895, n24891, n24887, n24883, n24879};
  // bus_savestates:66
  always @(posedge clk)
    n25023 <= n24874;
  initial
    n25023 = 27'b000000000000000000000000000;
endmodule

module lynx_ereg_ss_0_f02025db7b
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [26:0] din,
   output [26:0] dout);
  wire [26:0] dout_buffer;
  wire [6:0] adri;
  wire n24380;
  wire n24381;
  wire n24382;
  wire n24383;
  wire n24384;
  wire n24385;
  wire n24386;
  wire n24387;
  wire n24388;
  wire n24389;
  wire n24390;
  wire n24391;
  wire n24392;
  wire n24393;
  wire n24394;
  wire n24395;
  wire n24396;
  wire n24397;
  wire n24398;
  wire n24399;
  wire n24400;
  wire n24401;
  wire n24402;
  wire n24403;
  wire n24404;
  wire n24405;
  wire n24406;
  wire n24407;
  wire n24408;
  wire [26:0] n24409;
  wire [26:0] n24410;
  wire [26:0] n24412;
  wire n24415;
  wire n24416;
  wire n24417;
  wire n24419;
  wire n24420;
  wire n24421;
  wire n24423;
  wire n24424;
  wire n24425;
  wire n24427;
  wire n24428;
  wire n24429;
  wire n24431;
  wire n24432;
  wire n24433;
  wire n24435;
  wire n24436;
  wire n24437;
  wire n24439;
  wire n24440;
  wire n24441;
  wire n24443;
  wire n24444;
  wire n24445;
  wire n24447;
  wire n24448;
  wire n24449;
  wire n24451;
  wire n24452;
  wire n24453;
  wire n24455;
  wire n24456;
  wire n24457;
  wire n24459;
  wire n24460;
  wire n24461;
  wire n24463;
  wire n24464;
  wire n24465;
  wire n24467;
  wire n24468;
  wire n24469;
  wire n24471;
  wire n24472;
  wire n24473;
  wire n24475;
  wire n24476;
  wire n24477;
  wire n24479;
  wire n24480;
  wire n24481;
  wire n24483;
  wire n24484;
  wire n24485;
  wire n24487;
  wire n24488;
  wire n24489;
  wire n24491;
  wire n24492;
  wire n24493;
  wire n24495;
  wire n24496;
  wire n24497;
  wire n24499;
  wire n24500;
  wire n24501;
  wire n24503;
  wire n24504;
  wire n24505;
  wire n24507;
  wire n24508;
  wire n24509;
  wire n24511;
  wire n24512;
  wire n24513;
  wire n24515;
  wire n24516;
  wire n24517;
  wire n24519;
  wire n24520;
  wire n24521;
  wire [63:0] n24560;
  reg [26:0] n24561;
  assign bus_dout = n24560; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n24561;
  // bus_savestates:58
  assign adri = 7'b0001000;
  // bus_savestates:74
  assign n24380 = bus_adr == adri;
  // bus_savestates:74
  assign n24381 = bus_wren & n24380;
  // bus_savestates:76
  assign n24382 = bus_din[0];
  // bus_savestates:76
  assign n24383 = bus_din[1];
  // bus_savestates:76
  assign n24384 = bus_din[2];
  // bus_savestates:76
  assign n24385 = bus_din[3];
  // bus_savestates:76
  assign n24386 = bus_din[4];
  // bus_savestates:76
  assign n24387 = bus_din[5];
  // bus_savestates:76
  assign n24388 = bus_din[6];
  // bus_savestates:76
  assign n24389 = bus_din[7];
  // bus_savestates:76
  assign n24390 = bus_din[8];
  // bus_savestates:76
  assign n24391 = bus_din[9];
  // bus_savestates:76
  assign n24392 = bus_din[10];
  // bus_savestates:76
  assign n24393 = bus_din[11];
  // bus_savestates:76
  assign n24394 = bus_din[12];
  // bus_savestates:76
  assign n24395 = bus_din[13];
  // bus_savestates:76
  assign n24396 = bus_din[14];
  // bus_savestates:76
  assign n24397 = bus_din[15];
  // bus_savestates:76
  assign n24398 = bus_din[16];
  // bus_savestates:76
  assign n24399 = bus_din[17];
  // bus_savestates:76
  assign n24400 = bus_din[18];
  // bus_savestates:76
  assign n24401 = bus_din[19];
  // bus_savestates:76
  assign n24402 = bus_din[20];
  // bus_savestates:76
  assign n24403 = bus_din[21];
  // bus_savestates:76
  assign n24404 = bus_din[22];
  // bus_savestates:76
  assign n24405 = bus_din[23];
  // bus_savestates:76
  assign n24406 = bus_din[24];
  // bus_savestates:76
  assign n24407 = bus_din[25];
  // bus_savestates:76
  assign n24408 = bus_din[26];
  // bus_savestates:74
  assign n24409 = {n24408, n24407, n24406, n24405, n24404, n24403, n24402, n24401, n24400, n24399, n24398, n24397, n24396, n24395, n24394, n24393, n24392, n24391, n24390, n24389, n24388, n24387, n24386, n24385, n24384, n24383, n24382};
  // bus_savestates:74
  assign n24410 = n24381 ? n24409 : dout_buffer;
  // bus_savestates:68
  assign n24412 = bus_rst ? 27'b000000000000000000000000000 : n24410;
  // bus_savestates:88
  assign n24415 = din[0];
  // bus_savestates:88
  assign n24416 = bus_adr == adri;
  // bus_savestates:88
  assign n24417 = n24416 ? n24415 : 1'b0;
  // bus_savestates:88
  assign n24419 = din[1];
  // bus_savestates:88
  assign n24420 = bus_adr == adri;
  // bus_savestates:88
  assign n24421 = n24420 ? n24419 : 1'b0;
  // bus_savestates:88
  assign n24423 = din[2];
  // bus_savestates:88
  assign n24424 = bus_adr == adri;
  // bus_savestates:88
  assign n24425 = n24424 ? n24423 : 1'b0;
  // bus_savestates:88
  assign n24427 = din[3];
  // bus_savestates:88
  assign n24428 = bus_adr == adri;
  // bus_savestates:88
  assign n24429 = n24428 ? n24427 : 1'b0;
  // bus_savestates:88
  assign n24431 = din[4];
  // bus_savestates:88
  assign n24432 = bus_adr == adri;
  // bus_savestates:88
  assign n24433 = n24432 ? n24431 : 1'b0;
  // bus_savestates:88
  assign n24435 = din[5];
  // bus_savestates:88
  assign n24436 = bus_adr == adri;
  // bus_savestates:88
  assign n24437 = n24436 ? n24435 : 1'b0;
  // bus_savestates:88
  assign n24439 = din[6];
  // bus_savestates:88
  assign n24440 = bus_adr == adri;
  // bus_savestates:88
  assign n24441 = n24440 ? n24439 : 1'b0;
  // bus_savestates:88
  assign n24443 = din[7];
  // bus_savestates:88
  assign n24444 = bus_adr == adri;
  // bus_savestates:88
  assign n24445 = n24444 ? n24443 : 1'b0;
  // bus_savestates:88
  assign n24447 = din[8];
  // bus_savestates:88
  assign n24448 = bus_adr == adri;
  // bus_savestates:88
  assign n24449 = n24448 ? n24447 : 1'b0;
  // bus_savestates:88
  assign n24451 = din[9];
  // bus_savestates:88
  assign n24452 = bus_adr == adri;
  // bus_savestates:88
  assign n24453 = n24452 ? n24451 : 1'b0;
  // bus_savestates:88
  assign n24455 = din[10];
  // bus_savestates:88
  assign n24456 = bus_adr == adri;
  // bus_savestates:88
  assign n24457 = n24456 ? n24455 : 1'b0;
  // bus_savestates:88
  assign n24459 = din[11];
  // bus_savestates:88
  assign n24460 = bus_adr == adri;
  // bus_savestates:88
  assign n24461 = n24460 ? n24459 : 1'b0;
  // bus_savestates:88
  assign n24463 = din[12];
  // bus_savestates:88
  assign n24464 = bus_adr == adri;
  // bus_savestates:88
  assign n24465 = n24464 ? n24463 : 1'b0;
  // bus_savestates:88
  assign n24467 = din[13];
  // bus_savestates:88
  assign n24468 = bus_adr == adri;
  // bus_savestates:88
  assign n24469 = n24468 ? n24467 : 1'b0;
  // bus_savestates:88
  assign n24471 = din[14];
  // bus_savestates:88
  assign n24472 = bus_adr == adri;
  // bus_savestates:88
  assign n24473 = n24472 ? n24471 : 1'b0;
  // bus_savestates:88
  assign n24475 = din[15];
  // bus_savestates:88
  assign n24476 = bus_adr == adri;
  // bus_savestates:88
  assign n24477 = n24476 ? n24475 : 1'b0;
  // bus_savestates:88
  assign n24479 = din[16];
  // bus_savestates:88
  assign n24480 = bus_adr == adri;
  // bus_savestates:88
  assign n24481 = n24480 ? n24479 : 1'b0;
  // bus_savestates:88
  assign n24483 = din[17];
  // bus_savestates:88
  assign n24484 = bus_adr == adri;
  // bus_savestates:88
  assign n24485 = n24484 ? n24483 : 1'b0;
  // bus_savestates:88
  assign n24487 = din[18];
  // bus_savestates:88
  assign n24488 = bus_adr == adri;
  // bus_savestates:88
  assign n24489 = n24488 ? n24487 : 1'b0;
  // bus_savestates:88
  assign n24491 = din[19];
  // bus_savestates:88
  assign n24492 = bus_adr == adri;
  // bus_savestates:88
  assign n24493 = n24492 ? n24491 : 1'b0;
  // bus_savestates:88
  assign n24495 = din[20];
  // bus_savestates:88
  assign n24496 = bus_adr == adri;
  // bus_savestates:88
  assign n24497 = n24496 ? n24495 : 1'b0;
  // bus_savestates:88
  assign n24499 = din[21];
  // bus_savestates:88
  assign n24500 = bus_adr == adri;
  // bus_savestates:88
  assign n24501 = n24500 ? n24499 : 1'b0;
  // bus_savestates:88
  assign n24503 = din[22];
  // bus_savestates:88
  assign n24504 = bus_adr == adri;
  // bus_savestates:88
  assign n24505 = n24504 ? n24503 : 1'b0;
  // bus_savestates:88
  assign n24507 = din[23];
  // bus_savestates:88
  assign n24508 = bus_adr == adri;
  // bus_savestates:88
  assign n24509 = n24508 ? n24507 : 1'b0;
  // bus_savestates:88
  assign n24511 = din[24];
  // bus_savestates:88
  assign n24512 = bus_adr == adri;
  // bus_savestates:88
  assign n24513 = n24512 ? n24511 : 1'b0;
  // bus_savestates:88
  assign n24515 = din[25];
  // bus_savestates:88
  assign n24516 = bus_adr == adri;
  // bus_savestates:88
  assign n24517 = n24516 ? n24515 : 1'b0;
  // bus_savestates:88
  assign n24519 = din[26];
  // bus_savestates:88
  assign n24520 = bus_adr == adri;
  // bus_savestates:88
  assign n24521 = n24520 ? n24519 : 1'b0;
  // bus_savestates:48
  assign n24560 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n24521, n24517, n24513, n24509, n24505, n24501, n24497, n24493, n24489, n24485, n24481, n24477, n24473, n24469, n24465, n24461, n24457, n24453, n24449, n24445, n24441, n24437, n24433, n24429, n24425, n24421, n24417};
  // bus_savestates:66
  always @(posedge clk)
    n24561 <= n24412;
  initial
    n24561 = 27'b000000000000000000000000000;
endmodule

module lynx_ereg_ss_5_b08dbf911e
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [63:0] din,
   output [63:0] dout);
  wire [63:0] dout_buffer;
  wire [6:0] adri;
  wire n18378;
  wire n18379;
  wire n18380;
  wire n18381;
  wire n18382;
  wire n18383;
  wire n18384;
  wire n18385;
  wire n18386;
  wire n18387;
  wire n18388;
  wire n18389;
  wire n18390;
  wire n18391;
  wire n18392;
  wire n18393;
  wire n18394;
  wire n18395;
  wire n18396;
  wire n18397;
  wire n18398;
  wire n18399;
  wire n18400;
  wire n18401;
  wire n18402;
  wire n18403;
  wire n18404;
  wire n18405;
  wire n18406;
  wire n18407;
  wire n18408;
  wire n18409;
  wire n18410;
  wire n18411;
  wire n18412;
  wire n18413;
  wire n18414;
  wire n18415;
  wire n18416;
  wire n18417;
  wire n18418;
  wire n18419;
  wire n18420;
  wire n18421;
  wire n18422;
  wire n18423;
  wire n18424;
  wire n18425;
  wire n18426;
  wire n18427;
  wire n18428;
  wire n18429;
  wire n18430;
  wire n18431;
  wire n18432;
  wire n18433;
  wire n18434;
  wire n18435;
  wire n18436;
  wire n18437;
  wire n18438;
  wire n18439;
  wire n18440;
  wire n18441;
  wire n18442;
  wire n18443;
  wire [63:0] n18444;
  wire [63:0] n18445;
  wire [63:0] n18447;
  wire n18450;
  wire n18451;
  wire n18452;
  wire n18454;
  wire n18455;
  wire n18456;
  wire n18458;
  wire n18459;
  wire n18460;
  wire n18462;
  wire n18463;
  wire n18464;
  wire n18466;
  wire n18467;
  wire n18468;
  wire n18470;
  wire n18471;
  wire n18472;
  wire n18474;
  wire n18475;
  wire n18476;
  wire n18478;
  wire n18479;
  wire n18480;
  wire n18482;
  wire n18483;
  wire n18484;
  wire n18486;
  wire n18487;
  wire n18488;
  wire n18490;
  wire n18491;
  wire n18492;
  wire n18494;
  wire n18495;
  wire n18496;
  wire n18498;
  wire n18499;
  wire n18500;
  wire n18502;
  wire n18503;
  wire n18504;
  wire n18506;
  wire n18507;
  wire n18508;
  wire n18510;
  wire n18511;
  wire n18512;
  wire n18514;
  wire n18515;
  wire n18516;
  wire n18518;
  wire n18519;
  wire n18520;
  wire n18522;
  wire n18523;
  wire n18524;
  wire n18526;
  wire n18527;
  wire n18528;
  wire n18530;
  wire n18531;
  wire n18532;
  wire n18534;
  wire n18535;
  wire n18536;
  wire n18538;
  wire n18539;
  wire n18540;
  wire n18542;
  wire n18543;
  wire n18544;
  wire n18546;
  wire n18547;
  wire n18548;
  wire n18550;
  wire n18551;
  wire n18552;
  wire n18554;
  wire n18555;
  wire n18556;
  wire n18558;
  wire n18559;
  wire n18560;
  wire n18562;
  wire n18563;
  wire n18564;
  wire n18566;
  wire n18567;
  wire n18568;
  wire n18570;
  wire n18571;
  wire n18572;
  wire n18574;
  wire n18575;
  wire n18576;
  wire n18578;
  wire n18579;
  wire n18580;
  wire n18582;
  wire n18583;
  wire n18584;
  wire n18586;
  wire n18587;
  wire n18588;
  wire n18590;
  wire n18591;
  wire n18592;
  wire n18594;
  wire n18595;
  wire n18596;
  wire n18598;
  wire n18599;
  wire n18600;
  wire n18602;
  wire n18603;
  wire n18604;
  wire n18606;
  wire n18607;
  wire n18608;
  wire n18610;
  wire n18611;
  wire n18612;
  wire n18614;
  wire n18615;
  wire n18616;
  wire n18618;
  wire n18619;
  wire n18620;
  wire n18622;
  wire n18623;
  wire n18624;
  wire n18626;
  wire n18627;
  wire n18628;
  wire n18630;
  wire n18631;
  wire n18632;
  wire n18634;
  wire n18635;
  wire n18636;
  wire n18638;
  wire n18639;
  wire n18640;
  wire n18642;
  wire n18643;
  wire n18644;
  wire n18646;
  wire n18647;
  wire n18648;
  wire n18650;
  wire n18651;
  wire n18652;
  wire n18654;
  wire n18655;
  wire n18656;
  wire n18658;
  wire n18659;
  wire n18660;
  wire n18662;
  wire n18663;
  wire n18664;
  wire n18666;
  wire n18667;
  wire n18668;
  wire n18670;
  wire n18671;
  wire n18672;
  wire n18674;
  wire n18675;
  wire n18676;
  wire n18678;
  wire n18679;
  wire n18680;
  wire n18682;
  wire n18683;
  wire n18684;
  wire n18686;
  wire n18687;
  wire n18688;
  wire n18690;
  wire n18691;
  wire n18692;
  wire n18694;
  wire n18695;
  wire n18696;
  wire n18698;
  wire n18699;
  wire n18700;
  wire n18702;
  wire n18703;
  wire n18704;
  wire [63:0] n18706;
  reg [63:0] n18707;
  assign bus_dout = n18706; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n18707;
  // bus_savestates:58
  assign adri = 7'b0011001;
  // bus_savestates:74
  assign n18378 = bus_adr == adri;
  // bus_savestates:74
  assign n18379 = bus_wren & n18378;
  // bus_savestates:76
  assign n18380 = bus_din[0];
  // bus_savestates:76
  assign n18381 = bus_din[1];
  // bus_savestates:76
  assign n18382 = bus_din[2];
  // bus_savestates:76
  assign n18383 = bus_din[3];
  // bus_savestates:76
  assign n18384 = bus_din[4];
  // bus_savestates:76
  assign n18385 = bus_din[5];
  // bus_savestates:76
  assign n18386 = bus_din[6];
  // bus_savestates:76
  assign n18387 = bus_din[7];
  // bus_savestates:76
  assign n18388 = bus_din[8];
  // bus_savestates:76
  assign n18389 = bus_din[9];
  // bus_savestates:76
  assign n18390 = bus_din[10];
  // bus_savestates:76
  assign n18391 = bus_din[11];
  // bus_savestates:76
  assign n18392 = bus_din[12];
  // bus_savestates:76
  assign n18393 = bus_din[13];
  // bus_savestates:76
  assign n18394 = bus_din[14];
  // bus_savestates:76
  assign n18395 = bus_din[15];
  // bus_savestates:76
  assign n18396 = bus_din[16];
  // bus_savestates:76
  assign n18397 = bus_din[17];
  // bus_savestates:76
  assign n18398 = bus_din[18];
  // bus_savestates:76
  assign n18399 = bus_din[19];
  // bus_savestates:76
  assign n18400 = bus_din[20];
  // bus_savestates:76
  assign n18401 = bus_din[21];
  // bus_savestates:76
  assign n18402 = bus_din[22];
  // bus_savestates:76
  assign n18403 = bus_din[23];
  // bus_savestates:76
  assign n18404 = bus_din[24];
  // bus_savestates:76
  assign n18405 = bus_din[25];
  // bus_savestates:76
  assign n18406 = bus_din[26];
  // bus_savestates:76
  assign n18407 = bus_din[27];
  // bus_savestates:76
  assign n18408 = bus_din[28];
  // bus_savestates:76
  assign n18409 = bus_din[29];
  // bus_savestates:76
  assign n18410 = bus_din[30];
  // bus_savestates:76
  assign n18411 = bus_din[31];
  // bus_savestates:76
  assign n18412 = bus_din[32];
  // bus_savestates:76
  assign n18413 = bus_din[33];
  // bus_savestates:76
  assign n18414 = bus_din[34];
  // bus_savestates:76
  assign n18415 = bus_din[35];
  // bus_savestates:76
  assign n18416 = bus_din[36];
  // bus_savestates:76
  assign n18417 = bus_din[37];
  // bus_savestates:76
  assign n18418 = bus_din[38];
  // bus_savestates:76
  assign n18419 = bus_din[39];
  // bus_savestates:76
  assign n18420 = bus_din[40];
  // bus_savestates:76
  assign n18421 = bus_din[41];
  // bus_savestates:76
  assign n18422 = bus_din[42];
  // bus_savestates:76
  assign n18423 = bus_din[43];
  // bus_savestates:76
  assign n18424 = bus_din[44];
  // bus_savestates:76
  assign n18425 = bus_din[45];
  // bus_savestates:76
  assign n18426 = bus_din[46];
  // bus_savestates:76
  assign n18427 = bus_din[47];
  // bus_savestates:76
  assign n18428 = bus_din[48];
  // bus_savestates:76
  assign n18429 = bus_din[49];
  // bus_savestates:76
  assign n18430 = bus_din[50];
  // bus_savestates:76
  assign n18431 = bus_din[51];
  // bus_savestates:76
  assign n18432 = bus_din[52];
  // bus_savestates:76
  assign n18433 = bus_din[53];
  // bus_savestates:76
  assign n18434 = bus_din[54];
  // bus_savestates:76
  assign n18435 = bus_din[55];
  // bus_savestates:76
  assign n18436 = bus_din[56];
  // bus_savestates:76
  assign n18437 = bus_din[57];
  // bus_savestates:76
  assign n18438 = bus_din[58];
  // bus_savestates:76
  assign n18439 = bus_din[59];
  // bus_savestates:76
  assign n18440 = bus_din[60];
  // bus_savestates:76
  assign n18441 = bus_din[61];
  // bus_savestates:76
  assign n18442 = bus_din[62];
  // bus_savestates:76
  assign n18443 = bus_din[63];
  // bus_savestates:74
  assign n18444 = {n18443, n18442, n18441, n18440, n18439, n18438, n18437, n18436, n18435, n18434, n18433, n18432, n18431, n18430, n18429, n18428, n18427, n18426, n18425, n18424, n18423, n18422, n18421, n18420, n18419, n18418, n18417, n18416, n18415, n18414, n18413, n18412, n18411, n18410, n18409, n18408, n18407, n18406, n18405, n18404, n18403, n18402, n18401, n18400, n18399, n18398, n18397, n18396, n18395, n18394, n18393, n18392, n18391, n18390, n18389, n18388, n18387, n18386, n18385, n18384, n18383, n18382, n18381, n18380};
  // bus_savestates:74
  assign n18445 = n18379 ? n18444 : dout_buffer;
  // bus_savestates:68
  assign n18447 = bus_rst ? 64'b0000000000000000000000000000000000000000000000000000000000000000 : n18445;
  // bus_savestates:88
  assign n18450 = din[0];
  // bus_savestates:88
  assign n18451 = bus_adr == adri;
  // bus_savestates:88
  assign n18452 = n18451 ? n18450 : 1'b0;
  // bus_savestates:88
  assign n18454 = din[1];
  // bus_savestates:88
  assign n18455 = bus_adr == adri;
  // bus_savestates:88
  assign n18456 = n18455 ? n18454 : 1'b0;
  // bus_savestates:88
  assign n18458 = din[2];
  // bus_savestates:88
  assign n18459 = bus_adr == adri;
  // bus_savestates:88
  assign n18460 = n18459 ? n18458 : 1'b0;
  // bus_savestates:88
  assign n18462 = din[3];
  // bus_savestates:88
  assign n18463 = bus_adr == adri;
  // bus_savestates:88
  assign n18464 = n18463 ? n18462 : 1'b0;
  // bus_savestates:88
  assign n18466 = din[4];
  // bus_savestates:88
  assign n18467 = bus_adr == adri;
  // bus_savestates:88
  assign n18468 = n18467 ? n18466 : 1'b0;
  // bus_savestates:88
  assign n18470 = din[5];
  // bus_savestates:88
  assign n18471 = bus_adr == adri;
  // bus_savestates:88
  assign n18472 = n18471 ? n18470 : 1'b0;
  // bus_savestates:88
  assign n18474 = din[6];
  // bus_savestates:88
  assign n18475 = bus_adr == adri;
  // bus_savestates:88
  assign n18476 = n18475 ? n18474 : 1'b0;
  // bus_savestates:88
  assign n18478 = din[7];
  // bus_savestates:88
  assign n18479 = bus_adr == adri;
  // bus_savestates:88
  assign n18480 = n18479 ? n18478 : 1'b0;
  // bus_savestates:88
  assign n18482 = din[8];
  // bus_savestates:88
  assign n18483 = bus_adr == adri;
  // bus_savestates:88
  assign n18484 = n18483 ? n18482 : 1'b0;
  // bus_savestates:88
  assign n18486 = din[9];
  // bus_savestates:88
  assign n18487 = bus_adr == adri;
  // bus_savestates:88
  assign n18488 = n18487 ? n18486 : 1'b0;
  // bus_savestates:88
  assign n18490 = din[10];
  // bus_savestates:88
  assign n18491 = bus_adr == adri;
  // bus_savestates:88
  assign n18492 = n18491 ? n18490 : 1'b0;
  // bus_savestates:88
  assign n18494 = din[11];
  // bus_savestates:88
  assign n18495 = bus_adr == adri;
  // bus_savestates:88
  assign n18496 = n18495 ? n18494 : 1'b0;
  // bus_savestates:88
  assign n18498 = din[12];
  // bus_savestates:88
  assign n18499 = bus_adr == adri;
  // bus_savestates:88
  assign n18500 = n18499 ? n18498 : 1'b0;
  // bus_savestates:88
  assign n18502 = din[13];
  // bus_savestates:88
  assign n18503 = bus_adr == adri;
  // bus_savestates:88
  assign n18504 = n18503 ? n18502 : 1'b0;
  // bus_savestates:88
  assign n18506 = din[14];
  // bus_savestates:88
  assign n18507 = bus_adr == adri;
  // bus_savestates:88
  assign n18508 = n18507 ? n18506 : 1'b0;
  // bus_savestates:88
  assign n18510 = din[15];
  // bus_savestates:88
  assign n18511 = bus_adr == adri;
  // bus_savestates:88
  assign n18512 = n18511 ? n18510 : 1'b0;
  // bus_savestates:88
  assign n18514 = din[16];
  // bus_savestates:88
  assign n18515 = bus_adr == adri;
  // bus_savestates:88
  assign n18516 = n18515 ? n18514 : 1'b0;
  // bus_savestates:88
  assign n18518 = din[17];
  // bus_savestates:88
  assign n18519 = bus_adr == adri;
  // bus_savestates:88
  assign n18520 = n18519 ? n18518 : 1'b0;
  // bus_savestates:88
  assign n18522 = din[18];
  // bus_savestates:88
  assign n18523 = bus_adr == adri;
  // bus_savestates:88
  assign n18524 = n18523 ? n18522 : 1'b0;
  // bus_savestates:88
  assign n18526 = din[19];
  // bus_savestates:88
  assign n18527 = bus_adr == adri;
  // bus_savestates:88
  assign n18528 = n18527 ? n18526 : 1'b0;
  // bus_savestates:88
  assign n18530 = din[20];
  // bus_savestates:88
  assign n18531 = bus_adr == adri;
  // bus_savestates:88
  assign n18532 = n18531 ? n18530 : 1'b0;
  // bus_savestates:88
  assign n18534 = din[21];
  // bus_savestates:88
  assign n18535 = bus_adr == adri;
  // bus_savestates:88
  assign n18536 = n18535 ? n18534 : 1'b0;
  // bus_savestates:88
  assign n18538 = din[22];
  // bus_savestates:88
  assign n18539 = bus_adr == adri;
  // bus_savestates:88
  assign n18540 = n18539 ? n18538 : 1'b0;
  // bus_savestates:88
  assign n18542 = din[23];
  // bus_savestates:88
  assign n18543 = bus_adr == adri;
  // bus_savestates:88
  assign n18544 = n18543 ? n18542 : 1'b0;
  // bus_savestates:88
  assign n18546 = din[24];
  // bus_savestates:88
  assign n18547 = bus_adr == adri;
  // bus_savestates:88
  assign n18548 = n18547 ? n18546 : 1'b0;
  // bus_savestates:88
  assign n18550 = din[25];
  // bus_savestates:88
  assign n18551 = bus_adr == adri;
  // bus_savestates:88
  assign n18552 = n18551 ? n18550 : 1'b0;
  // bus_savestates:88
  assign n18554 = din[26];
  // bus_savestates:88
  assign n18555 = bus_adr == adri;
  // bus_savestates:88
  assign n18556 = n18555 ? n18554 : 1'b0;
  // bus_savestates:88
  assign n18558 = din[27];
  // bus_savestates:88
  assign n18559 = bus_adr == adri;
  // bus_savestates:88
  assign n18560 = n18559 ? n18558 : 1'b0;
  // bus_savestates:88
  assign n18562 = din[28];
  // bus_savestates:88
  assign n18563 = bus_adr == adri;
  // bus_savestates:88
  assign n18564 = n18563 ? n18562 : 1'b0;
  // bus_savestates:88
  assign n18566 = din[29];
  // bus_savestates:88
  assign n18567 = bus_adr == adri;
  // bus_savestates:88
  assign n18568 = n18567 ? n18566 : 1'b0;
  // bus_savestates:88
  assign n18570 = din[30];
  // bus_savestates:88
  assign n18571 = bus_adr == adri;
  // bus_savestates:88
  assign n18572 = n18571 ? n18570 : 1'b0;
  // bus_savestates:88
  assign n18574 = din[31];
  // bus_savestates:88
  assign n18575 = bus_adr == adri;
  // bus_savestates:88
  assign n18576 = n18575 ? n18574 : 1'b0;
  // bus_savestates:88
  assign n18578 = din[32];
  // bus_savestates:88
  assign n18579 = bus_adr == adri;
  // bus_savestates:88
  assign n18580 = n18579 ? n18578 : 1'b0;
  // bus_savestates:88
  assign n18582 = din[33];
  // bus_savestates:88
  assign n18583 = bus_adr == adri;
  // bus_savestates:88
  assign n18584 = n18583 ? n18582 : 1'b0;
  // bus_savestates:88
  assign n18586 = din[34];
  // bus_savestates:88
  assign n18587 = bus_adr == adri;
  // bus_savestates:88
  assign n18588 = n18587 ? n18586 : 1'b0;
  // bus_savestates:88
  assign n18590 = din[35];
  // bus_savestates:88
  assign n18591 = bus_adr == adri;
  // bus_savestates:88
  assign n18592 = n18591 ? n18590 : 1'b0;
  // bus_savestates:88
  assign n18594 = din[36];
  // bus_savestates:88
  assign n18595 = bus_adr == adri;
  // bus_savestates:88
  assign n18596 = n18595 ? n18594 : 1'b0;
  // bus_savestates:88
  assign n18598 = din[37];
  // bus_savestates:88
  assign n18599 = bus_adr == adri;
  // bus_savestates:88
  assign n18600 = n18599 ? n18598 : 1'b0;
  // bus_savestates:88
  assign n18602 = din[38];
  // bus_savestates:88
  assign n18603 = bus_adr == adri;
  // bus_savestates:88
  assign n18604 = n18603 ? n18602 : 1'b0;
  // bus_savestates:88
  assign n18606 = din[39];
  // bus_savestates:88
  assign n18607 = bus_adr == adri;
  // bus_savestates:88
  assign n18608 = n18607 ? n18606 : 1'b0;
  // bus_savestates:88
  assign n18610 = din[40];
  // bus_savestates:88
  assign n18611 = bus_adr == adri;
  // bus_savestates:88
  assign n18612 = n18611 ? n18610 : 1'b0;
  // bus_savestates:88
  assign n18614 = din[41];
  // bus_savestates:88
  assign n18615 = bus_adr == adri;
  // bus_savestates:88
  assign n18616 = n18615 ? n18614 : 1'b0;
  // bus_savestates:88
  assign n18618 = din[42];
  // bus_savestates:88
  assign n18619 = bus_adr == adri;
  // bus_savestates:88
  assign n18620 = n18619 ? n18618 : 1'b0;
  // bus_savestates:88
  assign n18622 = din[43];
  // bus_savestates:88
  assign n18623 = bus_adr == adri;
  // bus_savestates:88
  assign n18624 = n18623 ? n18622 : 1'b0;
  // bus_savestates:88
  assign n18626 = din[44];
  // bus_savestates:88
  assign n18627 = bus_adr == adri;
  // bus_savestates:88
  assign n18628 = n18627 ? n18626 : 1'b0;
  // bus_savestates:88
  assign n18630 = din[45];
  // bus_savestates:88
  assign n18631 = bus_adr == adri;
  // bus_savestates:88
  assign n18632 = n18631 ? n18630 : 1'b0;
  // bus_savestates:88
  assign n18634 = din[46];
  // bus_savestates:88
  assign n18635 = bus_adr == adri;
  // bus_savestates:88
  assign n18636 = n18635 ? n18634 : 1'b0;
  // bus_savestates:88
  assign n18638 = din[47];
  // bus_savestates:88
  assign n18639 = bus_adr == adri;
  // bus_savestates:88
  assign n18640 = n18639 ? n18638 : 1'b0;
  // bus_savestates:88
  assign n18642 = din[48];
  // bus_savestates:88
  assign n18643 = bus_adr == adri;
  // bus_savestates:88
  assign n18644 = n18643 ? n18642 : 1'b0;
  // bus_savestates:88
  assign n18646 = din[49];
  // bus_savestates:88
  assign n18647 = bus_adr == adri;
  // bus_savestates:88
  assign n18648 = n18647 ? n18646 : 1'b0;
  // bus_savestates:88
  assign n18650 = din[50];
  // bus_savestates:88
  assign n18651 = bus_adr == adri;
  // bus_savestates:88
  assign n18652 = n18651 ? n18650 : 1'b0;
  // bus_savestates:88
  assign n18654 = din[51];
  // bus_savestates:88
  assign n18655 = bus_adr == adri;
  // bus_savestates:88
  assign n18656 = n18655 ? n18654 : 1'b0;
  // bus_savestates:88
  assign n18658 = din[52];
  // bus_savestates:88
  assign n18659 = bus_adr == adri;
  // bus_savestates:88
  assign n18660 = n18659 ? n18658 : 1'b0;
  // bus_savestates:88
  assign n18662 = din[53];
  // bus_savestates:88
  assign n18663 = bus_adr == adri;
  // bus_savestates:88
  assign n18664 = n18663 ? n18662 : 1'b0;
  // bus_savestates:88
  assign n18666 = din[54];
  // bus_savestates:88
  assign n18667 = bus_adr == adri;
  // bus_savestates:88
  assign n18668 = n18667 ? n18666 : 1'b0;
  // bus_savestates:88
  assign n18670 = din[55];
  // bus_savestates:88
  assign n18671 = bus_adr == adri;
  // bus_savestates:88
  assign n18672 = n18671 ? n18670 : 1'b0;
  // bus_savestates:88
  assign n18674 = din[56];
  // bus_savestates:88
  assign n18675 = bus_adr == adri;
  // bus_savestates:88
  assign n18676 = n18675 ? n18674 : 1'b0;
  // bus_savestates:88
  assign n18678 = din[57];
  // bus_savestates:88
  assign n18679 = bus_adr == adri;
  // bus_savestates:88
  assign n18680 = n18679 ? n18678 : 1'b0;
  // bus_savestates:88
  assign n18682 = din[58];
  // bus_savestates:88
  assign n18683 = bus_adr == adri;
  // bus_savestates:88
  assign n18684 = n18683 ? n18682 : 1'b0;
  // bus_savestates:88
  assign n18686 = din[59];
  // bus_savestates:88
  assign n18687 = bus_adr == adri;
  // bus_savestates:88
  assign n18688 = n18687 ? n18686 : 1'b0;
  // bus_savestates:88
  assign n18690 = din[60];
  // bus_savestates:88
  assign n18691 = bus_adr == adri;
  // bus_savestates:88
  assign n18692 = n18691 ? n18690 : 1'b0;
  // bus_savestates:88
  assign n18694 = din[61];
  // bus_savestates:88
  assign n18695 = bus_adr == adri;
  // bus_savestates:88
  assign n18696 = n18695 ? n18694 : 1'b0;
  // bus_savestates:88
  assign n18698 = din[62];
  // bus_savestates:88
  assign n18699 = bus_adr == adri;
  // bus_savestates:88
  assign n18700 = n18699 ? n18698 : 1'b0;
  // bus_savestates:88
  assign n18702 = din[63];
  // bus_savestates:88
  assign n18703 = bus_adr == adri;
  // bus_savestates:88
  assign n18704 = n18703 ? n18702 : 1'b0;
  // bus_savestates:48
  assign n18706 = {n18704, n18700, n18696, n18692, n18688, n18684, n18680, n18676, n18672, n18668, n18664, n18660, n18656, n18652, n18648, n18644, n18640, n18636, n18632, n18628, n18624, n18620, n18616, n18612, n18608, n18604, n18600, n18596, n18592, n18588, n18584, n18580, n18576, n18572, n18568, n18564, n18560, n18556, n18552, n18548, n18544, n18540, n18536, n18532, n18528, n18524, n18520, n18516, n18512, n18508, n18504, n18500, n18496, n18492, n18488, n18484, n18480, n18476, n18472, n18468, n18464, n18460, n18456, n18452};
  // bus_savestates:66
  always @(posedge clk)
    n18707 <= n18447;
  initial
    n18707 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_4_b08dbf911e
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [63:0] din,
   output [63:0] dout);
  wire [63:0] dout_buffer;
  wire [6:0] adri;
  wire n18040;
  wire n18041;
  wire n18042;
  wire n18043;
  wire n18044;
  wire n18045;
  wire n18046;
  wire n18047;
  wire n18048;
  wire n18049;
  wire n18050;
  wire n18051;
  wire n18052;
  wire n18053;
  wire n18054;
  wire n18055;
  wire n18056;
  wire n18057;
  wire n18058;
  wire n18059;
  wire n18060;
  wire n18061;
  wire n18062;
  wire n18063;
  wire n18064;
  wire n18065;
  wire n18066;
  wire n18067;
  wire n18068;
  wire n18069;
  wire n18070;
  wire n18071;
  wire n18072;
  wire n18073;
  wire n18074;
  wire n18075;
  wire n18076;
  wire n18077;
  wire n18078;
  wire n18079;
  wire n18080;
  wire n18081;
  wire n18082;
  wire n18083;
  wire n18084;
  wire n18085;
  wire n18086;
  wire n18087;
  wire n18088;
  wire n18089;
  wire n18090;
  wire n18091;
  wire n18092;
  wire n18093;
  wire n18094;
  wire n18095;
  wire n18096;
  wire n18097;
  wire n18098;
  wire n18099;
  wire n18100;
  wire n18101;
  wire n18102;
  wire n18103;
  wire n18104;
  wire n18105;
  wire [63:0] n18106;
  wire [63:0] n18107;
  wire [63:0] n18109;
  wire n18112;
  wire n18113;
  wire n18114;
  wire n18116;
  wire n18117;
  wire n18118;
  wire n18120;
  wire n18121;
  wire n18122;
  wire n18124;
  wire n18125;
  wire n18126;
  wire n18128;
  wire n18129;
  wire n18130;
  wire n18132;
  wire n18133;
  wire n18134;
  wire n18136;
  wire n18137;
  wire n18138;
  wire n18140;
  wire n18141;
  wire n18142;
  wire n18144;
  wire n18145;
  wire n18146;
  wire n18148;
  wire n18149;
  wire n18150;
  wire n18152;
  wire n18153;
  wire n18154;
  wire n18156;
  wire n18157;
  wire n18158;
  wire n18160;
  wire n18161;
  wire n18162;
  wire n18164;
  wire n18165;
  wire n18166;
  wire n18168;
  wire n18169;
  wire n18170;
  wire n18172;
  wire n18173;
  wire n18174;
  wire n18176;
  wire n18177;
  wire n18178;
  wire n18180;
  wire n18181;
  wire n18182;
  wire n18184;
  wire n18185;
  wire n18186;
  wire n18188;
  wire n18189;
  wire n18190;
  wire n18192;
  wire n18193;
  wire n18194;
  wire n18196;
  wire n18197;
  wire n18198;
  wire n18200;
  wire n18201;
  wire n18202;
  wire n18204;
  wire n18205;
  wire n18206;
  wire n18208;
  wire n18209;
  wire n18210;
  wire n18212;
  wire n18213;
  wire n18214;
  wire n18216;
  wire n18217;
  wire n18218;
  wire n18220;
  wire n18221;
  wire n18222;
  wire n18224;
  wire n18225;
  wire n18226;
  wire n18228;
  wire n18229;
  wire n18230;
  wire n18232;
  wire n18233;
  wire n18234;
  wire n18236;
  wire n18237;
  wire n18238;
  wire n18240;
  wire n18241;
  wire n18242;
  wire n18244;
  wire n18245;
  wire n18246;
  wire n18248;
  wire n18249;
  wire n18250;
  wire n18252;
  wire n18253;
  wire n18254;
  wire n18256;
  wire n18257;
  wire n18258;
  wire n18260;
  wire n18261;
  wire n18262;
  wire n18264;
  wire n18265;
  wire n18266;
  wire n18268;
  wire n18269;
  wire n18270;
  wire n18272;
  wire n18273;
  wire n18274;
  wire n18276;
  wire n18277;
  wire n18278;
  wire n18280;
  wire n18281;
  wire n18282;
  wire n18284;
  wire n18285;
  wire n18286;
  wire n18288;
  wire n18289;
  wire n18290;
  wire n18292;
  wire n18293;
  wire n18294;
  wire n18296;
  wire n18297;
  wire n18298;
  wire n18300;
  wire n18301;
  wire n18302;
  wire n18304;
  wire n18305;
  wire n18306;
  wire n18308;
  wire n18309;
  wire n18310;
  wire n18312;
  wire n18313;
  wire n18314;
  wire n18316;
  wire n18317;
  wire n18318;
  wire n18320;
  wire n18321;
  wire n18322;
  wire n18324;
  wire n18325;
  wire n18326;
  wire n18328;
  wire n18329;
  wire n18330;
  wire n18332;
  wire n18333;
  wire n18334;
  wire n18336;
  wire n18337;
  wire n18338;
  wire n18340;
  wire n18341;
  wire n18342;
  wire n18344;
  wire n18345;
  wire n18346;
  wire n18348;
  wire n18349;
  wire n18350;
  wire n18352;
  wire n18353;
  wire n18354;
  wire n18356;
  wire n18357;
  wire n18358;
  wire n18360;
  wire n18361;
  wire n18362;
  wire n18364;
  wire n18365;
  wire n18366;
  wire [63:0] n18368;
  reg [63:0] n18369;
  assign bus_dout = n18368; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n18369;
  // bus_savestates:58
  assign adri = 7'b0011000;
  // bus_savestates:74
  assign n18040 = bus_adr == adri;
  // bus_savestates:74
  assign n18041 = bus_wren & n18040;
  // bus_savestates:76
  assign n18042 = bus_din[0];
  // bus_savestates:76
  assign n18043 = bus_din[1];
  // bus_savestates:76
  assign n18044 = bus_din[2];
  // bus_savestates:76
  assign n18045 = bus_din[3];
  // bus_savestates:76
  assign n18046 = bus_din[4];
  // bus_savestates:76
  assign n18047 = bus_din[5];
  // bus_savestates:76
  assign n18048 = bus_din[6];
  // bus_savestates:76
  assign n18049 = bus_din[7];
  // bus_savestates:76
  assign n18050 = bus_din[8];
  // bus_savestates:76
  assign n18051 = bus_din[9];
  // bus_savestates:76
  assign n18052 = bus_din[10];
  // bus_savestates:76
  assign n18053 = bus_din[11];
  // bus_savestates:76
  assign n18054 = bus_din[12];
  // bus_savestates:76
  assign n18055 = bus_din[13];
  // bus_savestates:76
  assign n18056 = bus_din[14];
  // bus_savestates:76
  assign n18057 = bus_din[15];
  // bus_savestates:76
  assign n18058 = bus_din[16];
  // bus_savestates:76
  assign n18059 = bus_din[17];
  // bus_savestates:76
  assign n18060 = bus_din[18];
  // bus_savestates:76
  assign n18061 = bus_din[19];
  // bus_savestates:76
  assign n18062 = bus_din[20];
  // bus_savestates:76
  assign n18063 = bus_din[21];
  // bus_savestates:76
  assign n18064 = bus_din[22];
  // bus_savestates:76
  assign n18065 = bus_din[23];
  // bus_savestates:76
  assign n18066 = bus_din[24];
  // bus_savestates:76
  assign n18067 = bus_din[25];
  // bus_savestates:76
  assign n18068 = bus_din[26];
  // bus_savestates:76
  assign n18069 = bus_din[27];
  // bus_savestates:76
  assign n18070 = bus_din[28];
  // bus_savestates:76
  assign n18071 = bus_din[29];
  // bus_savestates:76
  assign n18072 = bus_din[30];
  // bus_savestates:76
  assign n18073 = bus_din[31];
  // bus_savestates:76
  assign n18074 = bus_din[32];
  // bus_savestates:76
  assign n18075 = bus_din[33];
  // bus_savestates:76
  assign n18076 = bus_din[34];
  // bus_savestates:76
  assign n18077 = bus_din[35];
  // bus_savestates:76
  assign n18078 = bus_din[36];
  // bus_savestates:76
  assign n18079 = bus_din[37];
  // bus_savestates:76
  assign n18080 = bus_din[38];
  // bus_savestates:76
  assign n18081 = bus_din[39];
  // bus_savestates:76
  assign n18082 = bus_din[40];
  // bus_savestates:76
  assign n18083 = bus_din[41];
  // bus_savestates:76
  assign n18084 = bus_din[42];
  // bus_savestates:76
  assign n18085 = bus_din[43];
  // bus_savestates:76
  assign n18086 = bus_din[44];
  // bus_savestates:76
  assign n18087 = bus_din[45];
  // bus_savestates:76
  assign n18088 = bus_din[46];
  // bus_savestates:76
  assign n18089 = bus_din[47];
  // bus_savestates:76
  assign n18090 = bus_din[48];
  // bus_savestates:76
  assign n18091 = bus_din[49];
  // bus_savestates:76
  assign n18092 = bus_din[50];
  // bus_savestates:76
  assign n18093 = bus_din[51];
  // bus_savestates:76
  assign n18094 = bus_din[52];
  // bus_savestates:76
  assign n18095 = bus_din[53];
  // bus_savestates:76
  assign n18096 = bus_din[54];
  // bus_savestates:76
  assign n18097 = bus_din[55];
  // bus_savestates:76
  assign n18098 = bus_din[56];
  // bus_savestates:76
  assign n18099 = bus_din[57];
  // bus_savestates:76
  assign n18100 = bus_din[58];
  // bus_savestates:76
  assign n18101 = bus_din[59];
  // bus_savestates:76
  assign n18102 = bus_din[60];
  // bus_savestates:76
  assign n18103 = bus_din[61];
  // bus_savestates:76
  assign n18104 = bus_din[62];
  // bus_savestates:76
  assign n18105 = bus_din[63];
  // bus_savestates:74
  assign n18106 = {n18105, n18104, n18103, n18102, n18101, n18100, n18099, n18098, n18097, n18096, n18095, n18094, n18093, n18092, n18091, n18090, n18089, n18088, n18087, n18086, n18085, n18084, n18083, n18082, n18081, n18080, n18079, n18078, n18077, n18076, n18075, n18074, n18073, n18072, n18071, n18070, n18069, n18068, n18067, n18066, n18065, n18064, n18063, n18062, n18061, n18060, n18059, n18058, n18057, n18056, n18055, n18054, n18053, n18052, n18051, n18050, n18049, n18048, n18047, n18046, n18045, n18044, n18043, n18042};
  // bus_savestates:74
  assign n18107 = n18041 ? n18106 : dout_buffer;
  // bus_savestates:68
  assign n18109 = bus_rst ? 64'b0000000000000000000000000000000000000000000000000000000000000000 : n18107;
  // bus_savestates:88
  assign n18112 = din[0];
  // bus_savestates:88
  assign n18113 = bus_adr == adri;
  // bus_savestates:88
  assign n18114 = n18113 ? n18112 : 1'b0;
  // bus_savestates:88
  assign n18116 = din[1];
  // bus_savestates:88
  assign n18117 = bus_adr == adri;
  // bus_savestates:88
  assign n18118 = n18117 ? n18116 : 1'b0;
  // bus_savestates:88
  assign n18120 = din[2];
  // bus_savestates:88
  assign n18121 = bus_adr == adri;
  // bus_savestates:88
  assign n18122 = n18121 ? n18120 : 1'b0;
  // bus_savestates:88
  assign n18124 = din[3];
  // bus_savestates:88
  assign n18125 = bus_adr == adri;
  // bus_savestates:88
  assign n18126 = n18125 ? n18124 : 1'b0;
  // bus_savestates:88
  assign n18128 = din[4];
  // bus_savestates:88
  assign n18129 = bus_adr == adri;
  // bus_savestates:88
  assign n18130 = n18129 ? n18128 : 1'b0;
  // bus_savestates:88
  assign n18132 = din[5];
  // bus_savestates:88
  assign n18133 = bus_adr == adri;
  // bus_savestates:88
  assign n18134 = n18133 ? n18132 : 1'b0;
  // bus_savestates:88
  assign n18136 = din[6];
  // bus_savestates:88
  assign n18137 = bus_adr == adri;
  // bus_savestates:88
  assign n18138 = n18137 ? n18136 : 1'b0;
  // bus_savestates:88
  assign n18140 = din[7];
  // bus_savestates:88
  assign n18141 = bus_adr == adri;
  // bus_savestates:88
  assign n18142 = n18141 ? n18140 : 1'b0;
  // bus_savestates:88
  assign n18144 = din[8];
  // bus_savestates:88
  assign n18145 = bus_adr == adri;
  // bus_savestates:88
  assign n18146 = n18145 ? n18144 : 1'b0;
  // bus_savestates:88
  assign n18148 = din[9];
  // bus_savestates:88
  assign n18149 = bus_adr == adri;
  // bus_savestates:88
  assign n18150 = n18149 ? n18148 : 1'b0;
  // bus_savestates:88
  assign n18152 = din[10];
  // bus_savestates:88
  assign n18153 = bus_adr == adri;
  // bus_savestates:88
  assign n18154 = n18153 ? n18152 : 1'b0;
  // bus_savestates:88
  assign n18156 = din[11];
  // bus_savestates:88
  assign n18157 = bus_adr == adri;
  // bus_savestates:88
  assign n18158 = n18157 ? n18156 : 1'b0;
  // bus_savestates:88
  assign n18160 = din[12];
  // bus_savestates:88
  assign n18161 = bus_adr == adri;
  // bus_savestates:88
  assign n18162 = n18161 ? n18160 : 1'b0;
  // bus_savestates:88
  assign n18164 = din[13];
  // bus_savestates:88
  assign n18165 = bus_adr == adri;
  // bus_savestates:88
  assign n18166 = n18165 ? n18164 : 1'b0;
  // bus_savestates:88
  assign n18168 = din[14];
  // bus_savestates:88
  assign n18169 = bus_adr == adri;
  // bus_savestates:88
  assign n18170 = n18169 ? n18168 : 1'b0;
  // bus_savestates:88
  assign n18172 = din[15];
  // bus_savestates:88
  assign n18173 = bus_adr == adri;
  // bus_savestates:88
  assign n18174 = n18173 ? n18172 : 1'b0;
  // bus_savestates:88
  assign n18176 = din[16];
  // bus_savestates:88
  assign n18177 = bus_adr == adri;
  // bus_savestates:88
  assign n18178 = n18177 ? n18176 : 1'b0;
  // bus_savestates:88
  assign n18180 = din[17];
  // bus_savestates:88
  assign n18181 = bus_adr == adri;
  // bus_savestates:88
  assign n18182 = n18181 ? n18180 : 1'b0;
  // bus_savestates:88
  assign n18184 = din[18];
  // bus_savestates:88
  assign n18185 = bus_adr == adri;
  // bus_savestates:88
  assign n18186 = n18185 ? n18184 : 1'b0;
  // bus_savestates:88
  assign n18188 = din[19];
  // bus_savestates:88
  assign n18189 = bus_adr == adri;
  // bus_savestates:88
  assign n18190 = n18189 ? n18188 : 1'b0;
  // bus_savestates:88
  assign n18192 = din[20];
  // bus_savestates:88
  assign n18193 = bus_adr == adri;
  // bus_savestates:88
  assign n18194 = n18193 ? n18192 : 1'b0;
  // bus_savestates:88
  assign n18196 = din[21];
  // bus_savestates:88
  assign n18197 = bus_adr == adri;
  // bus_savestates:88
  assign n18198 = n18197 ? n18196 : 1'b0;
  // bus_savestates:88
  assign n18200 = din[22];
  // bus_savestates:88
  assign n18201 = bus_adr == adri;
  // bus_savestates:88
  assign n18202 = n18201 ? n18200 : 1'b0;
  // bus_savestates:88
  assign n18204 = din[23];
  // bus_savestates:88
  assign n18205 = bus_adr == adri;
  // bus_savestates:88
  assign n18206 = n18205 ? n18204 : 1'b0;
  // bus_savestates:88
  assign n18208 = din[24];
  // bus_savestates:88
  assign n18209 = bus_adr == adri;
  // bus_savestates:88
  assign n18210 = n18209 ? n18208 : 1'b0;
  // bus_savestates:88
  assign n18212 = din[25];
  // bus_savestates:88
  assign n18213 = bus_adr == adri;
  // bus_savestates:88
  assign n18214 = n18213 ? n18212 : 1'b0;
  // bus_savestates:88
  assign n18216 = din[26];
  // bus_savestates:88
  assign n18217 = bus_adr == adri;
  // bus_savestates:88
  assign n18218 = n18217 ? n18216 : 1'b0;
  // bus_savestates:88
  assign n18220 = din[27];
  // bus_savestates:88
  assign n18221 = bus_adr == adri;
  // bus_savestates:88
  assign n18222 = n18221 ? n18220 : 1'b0;
  // bus_savestates:88
  assign n18224 = din[28];
  // bus_savestates:88
  assign n18225 = bus_adr == adri;
  // bus_savestates:88
  assign n18226 = n18225 ? n18224 : 1'b0;
  // bus_savestates:88
  assign n18228 = din[29];
  // bus_savestates:88
  assign n18229 = bus_adr == adri;
  // bus_savestates:88
  assign n18230 = n18229 ? n18228 : 1'b0;
  // bus_savestates:88
  assign n18232 = din[30];
  // bus_savestates:88
  assign n18233 = bus_adr == adri;
  // bus_savestates:88
  assign n18234 = n18233 ? n18232 : 1'b0;
  // bus_savestates:88
  assign n18236 = din[31];
  // bus_savestates:88
  assign n18237 = bus_adr == adri;
  // bus_savestates:88
  assign n18238 = n18237 ? n18236 : 1'b0;
  // bus_savestates:88
  assign n18240 = din[32];
  // bus_savestates:88
  assign n18241 = bus_adr == adri;
  // bus_savestates:88
  assign n18242 = n18241 ? n18240 : 1'b0;
  // bus_savestates:88
  assign n18244 = din[33];
  // bus_savestates:88
  assign n18245 = bus_adr == adri;
  // bus_savestates:88
  assign n18246 = n18245 ? n18244 : 1'b0;
  // bus_savestates:88
  assign n18248 = din[34];
  // bus_savestates:88
  assign n18249 = bus_adr == adri;
  // bus_savestates:88
  assign n18250 = n18249 ? n18248 : 1'b0;
  // bus_savestates:88
  assign n18252 = din[35];
  // bus_savestates:88
  assign n18253 = bus_adr == adri;
  // bus_savestates:88
  assign n18254 = n18253 ? n18252 : 1'b0;
  // bus_savestates:88
  assign n18256 = din[36];
  // bus_savestates:88
  assign n18257 = bus_adr == adri;
  // bus_savestates:88
  assign n18258 = n18257 ? n18256 : 1'b0;
  // bus_savestates:88
  assign n18260 = din[37];
  // bus_savestates:88
  assign n18261 = bus_adr == adri;
  // bus_savestates:88
  assign n18262 = n18261 ? n18260 : 1'b0;
  // bus_savestates:88
  assign n18264 = din[38];
  // bus_savestates:88
  assign n18265 = bus_adr == adri;
  // bus_savestates:88
  assign n18266 = n18265 ? n18264 : 1'b0;
  // bus_savestates:88
  assign n18268 = din[39];
  // bus_savestates:88
  assign n18269 = bus_adr == adri;
  // bus_savestates:88
  assign n18270 = n18269 ? n18268 : 1'b0;
  // bus_savestates:88
  assign n18272 = din[40];
  // bus_savestates:88
  assign n18273 = bus_adr == adri;
  // bus_savestates:88
  assign n18274 = n18273 ? n18272 : 1'b0;
  // bus_savestates:88
  assign n18276 = din[41];
  // bus_savestates:88
  assign n18277 = bus_adr == adri;
  // bus_savestates:88
  assign n18278 = n18277 ? n18276 : 1'b0;
  // bus_savestates:88
  assign n18280 = din[42];
  // bus_savestates:88
  assign n18281 = bus_adr == adri;
  // bus_savestates:88
  assign n18282 = n18281 ? n18280 : 1'b0;
  // bus_savestates:88
  assign n18284 = din[43];
  // bus_savestates:88
  assign n18285 = bus_adr == adri;
  // bus_savestates:88
  assign n18286 = n18285 ? n18284 : 1'b0;
  // bus_savestates:88
  assign n18288 = din[44];
  // bus_savestates:88
  assign n18289 = bus_adr == adri;
  // bus_savestates:88
  assign n18290 = n18289 ? n18288 : 1'b0;
  // bus_savestates:88
  assign n18292 = din[45];
  // bus_savestates:88
  assign n18293 = bus_adr == adri;
  // bus_savestates:88
  assign n18294 = n18293 ? n18292 : 1'b0;
  // bus_savestates:88
  assign n18296 = din[46];
  // bus_savestates:88
  assign n18297 = bus_adr == adri;
  // bus_savestates:88
  assign n18298 = n18297 ? n18296 : 1'b0;
  // bus_savestates:88
  assign n18300 = din[47];
  // bus_savestates:88
  assign n18301 = bus_adr == adri;
  // bus_savestates:88
  assign n18302 = n18301 ? n18300 : 1'b0;
  // bus_savestates:88
  assign n18304 = din[48];
  // bus_savestates:88
  assign n18305 = bus_adr == adri;
  // bus_savestates:88
  assign n18306 = n18305 ? n18304 : 1'b0;
  // bus_savestates:88
  assign n18308 = din[49];
  // bus_savestates:88
  assign n18309 = bus_adr == adri;
  // bus_savestates:88
  assign n18310 = n18309 ? n18308 : 1'b0;
  // bus_savestates:88
  assign n18312 = din[50];
  // bus_savestates:88
  assign n18313 = bus_adr == adri;
  // bus_savestates:88
  assign n18314 = n18313 ? n18312 : 1'b0;
  // bus_savestates:88
  assign n18316 = din[51];
  // bus_savestates:88
  assign n18317 = bus_adr == adri;
  // bus_savestates:88
  assign n18318 = n18317 ? n18316 : 1'b0;
  // bus_savestates:88
  assign n18320 = din[52];
  // bus_savestates:88
  assign n18321 = bus_adr == adri;
  // bus_savestates:88
  assign n18322 = n18321 ? n18320 : 1'b0;
  // bus_savestates:88
  assign n18324 = din[53];
  // bus_savestates:88
  assign n18325 = bus_adr == adri;
  // bus_savestates:88
  assign n18326 = n18325 ? n18324 : 1'b0;
  // bus_savestates:88
  assign n18328 = din[54];
  // bus_savestates:88
  assign n18329 = bus_adr == adri;
  // bus_savestates:88
  assign n18330 = n18329 ? n18328 : 1'b0;
  // bus_savestates:88
  assign n18332 = din[55];
  // bus_savestates:88
  assign n18333 = bus_adr == adri;
  // bus_savestates:88
  assign n18334 = n18333 ? n18332 : 1'b0;
  // bus_savestates:88
  assign n18336 = din[56];
  // bus_savestates:88
  assign n18337 = bus_adr == adri;
  // bus_savestates:88
  assign n18338 = n18337 ? n18336 : 1'b0;
  // bus_savestates:88
  assign n18340 = din[57];
  // bus_savestates:88
  assign n18341 = bus_adr == adri;
  // bus_savestates:88
  assign n18342 = n18341 ? n18340 : 1'b0;
  // bus_savestates:88
  assign n18344 = din[58];
  // bus_savestates:88
  assign n18345 = bus_adr == adri;
  // bus_savestates:88
  assign n18346 = n18345 ? n18344 : 1'b0;
  // bus_savestates:88
  assign n18348 = din[59];
  // bus_savestates:88
  assign n18349 = bus_adr == adri;
  // bus_savestates:88
  assign n18350 = n18349 ? n18348 : 1'b0;
  // bus_savestates:88
  assign n18352 = din[60];
  // bus_savestates:88
  assign n18353 = bus_adr == adri;
  // bus_savestates:88
  assign n18354 = n18353 ? n18352 : 1'b0;
  // bus_savestates:88
  assign n18356 = din[61];
  // bus_savestates:88
  assign n18357 = bus_adr == adri;
  // bus_savestates:88
  assign n18358 = n18357 ? n18356 : 1'b0;
  // bus_savestates:88
  assign n18360 = din[62];
  // bus_savestates:88
  assign n18361 = bus_adr == adri;
  // bus_savestates:88
  assign n18362 = n18361 ? n18360 : 1'b0;
  // bus_savestates:88
  assign n18364 = din[63];
  // bus_savestates:88
  assign n18365 = bus_adr == adri;
  // bus_savestates:88
  assign n18366 = n18365 ? n18364 : 1'b0;
  // bus_savestates:48
  assign n18368 = {n18366, n18362, n18358, n18354, n18350, n18346, n18342, n18338, n18334, n18330, n18326, n18322, n18318, n18314, n18310, n18306, n18302, n18298, n18294, n18290, n18286, n18282, n18278, n18274, n18270, n18266, n18262, n18258, n18254, n18250, n18246, n18242, n18238, n18234, n18230, n18226, n18222, n18218, n18214, n18210, n18206, n18202, n18198, n18194, n18190, n18186, n18182, n18178, n18174, n18170, n18166, n18162, n18158, n18154, n18150, n18146, n18142, n18138, n18134, n18130, n18126, n18122, n18118, n18114};
  // bus_savestates:66
  always @(posedge clk)
    n18369 <= n18109;
  initial
    n18369 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_3_b08dbf911e
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [63:0] din,
   output [63:0] dout);
  wire [63:0] dout_buffer;
  wire [6:0] adri;
  wire n17702;
  wire n17703;
  wire n17704;
  wire n17705;
  wire n17706;
  wire n17707;
  wire n17708;
  wire n17709;
  wire n17710;
  wire n17711;
  wire n17712;
  wire n17713;
  wire n17714;
  wire n17715;
  wire n17716;
  wire n17717;
  wire n17718;
  wire n17719;
  wire n17720;
  wire n17721;
  wire n17722;
  wire n17723;
  wire n17724;
  wire n17725;
  wire n17726;
  wire n17727;
  wire n17728;
  wire n17729;
  wire n17730;
  wire n17731;
  wire n17732;
  wire n17733;
  wire n17734;
  wire n17735;
  wire n17736;
  wire n17737;
  wire n17738;
  wire n17739;
  wire n17740;
  wire n17741;
  wire n17742;
  wire n17743;
  wire n17744;
  wire n17745;
  wire n17746;
  wire n17747;
  wire n17748;
  wire n17749;
  wire n17750;
  wire n17751;
  wire n17752;
  wire n17753;
  wire n17754;
  wire n17755;
  wire n17756;
  wire n17757;
  wire n17758;
  wire n17759;
  wire n17760;
  wire n17761;
  wire n17762;
  wire n17763;
  wire n17764;
  wire n17765;
  wire n17766;
  wire n17767;
  wire [63:0] n17768;
  wire [63:0] n17769;
  wire [63:0] n17771;
  wire n17774;
  wire n17775;
  wire n17776;
  wire n17778;
  wire n17779;
  wire n17780;
  wire n17782;
  wire n17783;
  wire n17784;
  wire n17786;
  wire n17787;
  wire n17788;
  wire n17790;
  wire n17791;
  wire n17792;
  wire n17794;
  wire n17795;
  wire n17796;
  wire n17798;
  wire n17799;
  wire n17800;
  wire n17802;
  wire n17803;
  wire n17804;
  wire n17806;
  wire n17807;
  wire n17808;
  wire n17810;
  wire n17811;
  wire n17812;
  wire n17814;
  wire n17815;
  wire n17816;
  wire n17818;
  wire n17819;
  wire n17820;
  wire n17822;
  wire n17823;
  wire n17824;
  wire n17826;
  wire n17827;
  wire n17828;
  wire n17830;
  wire n17831;
  wire n17832;
  wire n17834;
  wire n17835;
  wire n17836;
  wire n17838;
  wire n17839;
  wire n17840;
  wire n17842;
  wire n17843;
  wire n17844;
  wire n17846;
  wire n17847;
  wire n17848;
  wire n17850;
  wire n17851;
  wire n17852;
  wire n17854;
  wire n17855;
  wire n17856;
  wire n17858;
  wire n17859;
  wire n17860;
  wire n17862;
  wire n17863;
  wire n17864;
  wire n17866;
  wire n17867;
  wire n17868;
  wire n17870;
  wire n17871;
  wire n17872;
  wire n17874;
  wire n17875;
  wire n17876;
  wire n17878;
  wire n17879;
  wire n17880;
  wire n17882;
  wire n17883;
  wire n17884;
  wire n17886;
  wire n17887;
  wire n17888;
  wire n17890;
  wire n17891;
  wire n17892;
  wire n17894;
  wire n17895;
  wire n17896;
  wire n17898;
  wire n17899;
  wire n17900;
  wire n17902;
  wire n17903;
  wire n17904;
  wire n17906;
  wire n17907;
  wire n17908;
  wire n17910;
  wire n17911;
  wire n17912;
  wire n17914;
  wire n17915;
  wire n17916;
  wire n17918;
  wire n17919;
  wire n17920;
  wire n17922;
  wire n17923;
  wire n17924;
  wire n17926;
  wire n17927;
  wire n17928;
  wire n17930;
  wire n17931;
  wire n17932;
  wire n17934;
  wire n17935;
  wire n17936;
  wire n17938;
  wire n17939;
  wire n17940;
  wire n17942;
  wire n17943;
  wire n17944;
  wire n17946;
  wire n17947;
  wire n17948;
  wire n17950;
  wire n17951;
  wire n17952;
  wire n17954;
  wire n17955;
  wire n17956;
  wire n17958;
  wire n17959;
  wire n17960;
  wire n17962;
  wire n17963;
  wire n17964;
  wire n17966;
  wire n17967;
  wire n17968;
  wire n17970;
  wire n17971;
  wire n17972;
  wire n17974;
  wire n17975;
  wire n17976;
  wire n17978;
  wire n17979;
  wire n17980;
  wire n17982;
  wire n17983;
  wire n17984;
  wire n17986;
  wire n17987;
  wire n17988;
  wire n17990;
  wire n17991;
  wire n17992;
  wire n17994;
  wire n17995;
  wire n17996;
  wire n17998;
  wire n17999;
  wire n18000;
  wire n18002;
  wire n18003;
  wire n18004;
  wire n18006;
  wire n18007;
  wire n18008;
  wire n18010;
  wire n18011;
  wire n18012;
  wire n18014;
  wire n18015;
  wire n18016;
  wire n18018;
  wire n18019;
  wire n18020;
  wire n18022;
  wire n18023;
  wire n18024;
  wire n18026;
  wire n18027;
  wire n18028;
  wire [63:0] n18030;
  reg [63:0] n18031;
  assign bus_dout = n18030; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n18031;
  // bus_savestates:58
  assign adri = 7'b0010111;
  // bus_savestates:74
  assign n17702 = bus_adr == adri;
  // bus_savestates:74
  assign n17703 = bus_wren & n17702;
  // bus_savestates:76
  assign n17704 = bus_din[0];
  // bus_savestates:76
  assign n17705 = bus_din[1];
  // bus_savestates:76
  assign n17706 = bus_din[2];
  // bus_savestates:76
  assign n17707 = bus_din[3];
  // bus_savestates:76
  assign n17708 = bus_din[4];
  // bus_savestates:76
  assign n17709 = bus_din[5];
  // bus_savestates:76
  assign n17710 = bus_din[6];
  // bus_savestates:76
  assign n17711 = bus_din[7];
  // bus_savestates:76
  assign n17712 = bus_din[8];
  // bus_savestates:76
  assign n17713 = bus_din[9];
  // bus_savestates:76
  assign n17714 = bus_din[10];
  // bus_savestates:76
  assign n17715 = bus_din[11];
  // bus_savestates:76
  assign n17716 = bus_din[12];
  // bus_savestates:76
  assign n17717 = bus_din[13];
  // bus_savestates:76
  assign n17718 = bus_din[14];
  // bus_savestates:76
  assign n17719 = bus_din[15];
  // bus_savestates:76
  assign n17720 = bus_din[16];
  // bus_savestates:76
  assign n17721 = bus_din[17];
  // bus_savestates:76
  assign n17722 = bus_din[18];
  // bus_savestates:76
  assign n17723 = bus_din[19];
  // bus_savestates:76
  assign n17724 = bus_din[20];
  // bus_savestates:76
  assign n17725 = bus_din[21];
  // bus_savestates:76
  assign n17726 = bus_din[22];
  // bus_savestates:76
  assign n17727 = bus_din[23];
  // bus_savestates:76
  assign n17728 = bus_din[24];
  // bus_savestates:76
  assign n17729 = bus_din[25];
  // bus_savestates:76
  assign n17730 = bus_din[26];
  // bus_savestates:76
  assign n17731 = bus_din[27];
  // bus_savestates:76
  assign n17732 = bus_din[28];
  // bus_savestates:76
  assign n17733 = bus_din[29];
  // bus_savestates:76
  assign n17734 = bus_din[30];
  // bus_savestates:76
  assign n17735 = bus_din[31];
  // bus_savestates:76
  assign n17736 = bus_din[32];
  // bus_savestates:76
  assign n17737 = bus_din[33];
  // bus_savestates:76
  assign n17738 = bus_din[34];
  // bus_savestates:76
  assign n17739 = bus_din[35];
  // bus_savestates:76
  assign n17740 = bus_din[36];
  // bus_savestates:76
  assign n17741 = bus_din[37];
  // bus_savestates:76
  assign n17742 = bus_din[38];
  // bus_savestates:76
  assign n17743 = bus_din[39];
  // bus_savestates:76
  assign n17744 = bus_din[40];
  // bus_savestates:76
  assign n17745 = bus_din[41];
  // bus_savestates:76
  assign n17746 = bus_din[42];
  // bus_savestates:76
  assign n17747 = bus_din[43];
  // bus_savestates:76
  assign n17748 = bus_din[44];
  // bus_savestates:76
  assign n17749 = bus_din[45];
  // bus_savestates:76
  assign n17750 = bus_din[46];
  // bus_savestates:76
  assign n17751 = bus_din[47];
  // bus_savestates:76
  assign n17752 = bus_din[48];
  // bus_savestates:76
  assign n17753 = bus_din[49];
  // bus_savestates:76
  assign n17754 = bus_din[50];
  // bus_savestates:76
  assign n17755 = bus_din[51];
  // bus_savestates:76
  assign n17756 = bus_din[52];
  // bus_savestates:76
  assign n17757 = bus_din[53];
  // bus_savestates:76
  assign n17758 = bus_din[54];
  // bus_savestates:76
  assign n17759 = bus_din[55];
  // bus_savestates:76
  assign n17760 = bus_din[56];
  // bus_savestates:76
  assign n17761 = bus_din[57];
  // bus_savestates:76
  assign n17762 = bus_din[58];
  // bus_savestates:76
  assign n17763 = bus_din[59];
  // bus_savestates:76
  assign n17764 = bus_din[60];
  // bus_savestates:76
  assign n17765 = bus_din[61];
  // bus_savestates:76
  assign n17766 = bus_din[62];
  // bus_savestates:76
  assign n17767 = bus_din[63];
  // bus_savestates:74
  assign n17768 = {n17767, n17766, n17765, n17764, n17763, n17762, n17761, n17760, n17759, n17758, n17757, n17756, n17755, n17754, n17753, n17752, n17751, n17750, n17749, n17748, n17747, n17746, n17745, n17744, n17743, n17742, n17741, n17740, n17739, n17738, n17737, n17736, n17735, n17734, n17733, n17732, n17731, n17730, n17729, n17728, n17727, n17726, n17725, n17724, n17723, n17722, n17721, n17720, n17719, n17718, n17717, n17716, n17715, n17714, n17713, n17712, n17711, n17710, n17709, n17708, n17707, n17706, n17705, n17704};
  // bus_savestates:74
  assign n17769 = n17703 ? n17768 : dout_buffer;
  // bus_savestates:68
  assign n17771 = bus_rst ? 64'b0000000000000000000000000000000000000000000000000000000000000000 : n17769;
  // bus_savestates:88
  assign n17774 = din[0];
  // bus_savestates:88
  assign n17775 = bus_adr == adri;
  // bus_savestates:88
  assign n17776 = n17775 ? n17774 : 1'b0;
  // bus_savestates:88
  assign n17778 = din[1];
  // bus_savestates:88
  assign n17779 = bus_adr == adri;
  // bus_savestates:88
  assign n17780 = n17779 ? n17778 : 1'b0;
  // bus_savestates:88
  assign n17782 = din[2];
  // bus_savestates:88
  assign n17783 = bus_adr == adri;
  // bus_savestates:88
  assign n17784 = n17783 ? n17782 : 1'b0;
  // bus_savestates:88
  assign n17786 = din[3];
  // bus_savestates:88
  assign n17787 = bus_adr == adri;
  // bus_savestates:88
  assign n17788 = n17787 ? n17786 : 1'b0;
  // bus_savestates:88
  assign n17790 = din[4];
  // bus_savestates:88
  assign n17791 = bus_adr == adri;
  // bus_savestates:88
  assign n17792 = n17791 ? n17790 : 1'b0;
  // bus_savestates:88
  assign n17794 = din[5];
  // bus_savestates:88
  assign n17795 = bus_adr == adri;
  // bus_savestates:88
  assign n17796 = n17795 ? n17794 : 1'b0;
  // bus_savestates:88
  assign n17798 = din[6];
  // bus_savestates:88
  assign n17799 = bus_adr == adri;
  // bus_savestates:88
  assign n17800 = n17799 ? n17798 : 1'b0;
  // bus_savestates:88
  assign n17802 = din[7];
  // bus_savestates:88
  assign n17803 = bus_adr == adri;
  // bus_savestates:88
  assign n17804 = n17803 ? n17802 : 1'b0;
  // bus_savestates:88
  assign n17806 = din[8];
  // bus_savestates:88
  assign n17807 = bus_adr == adri;
  // bus_savestates:88
  assign n17808 = n17807 ? n17806 : 1'b0;
  // bus_savestates:88
  assign n17810 = din[9];
  // bus_savestates:88
  assign n17811 = bus_adr == adri;
  // bus_savestates:88
  assign n17812 = n17811 ? n17810 : 1'b0;
  // bus_savestates:88
  assign n17814 = din[10];
  // bus_savestates:88
  assign n17815 = bus_adr == adri;
  // bus_savestates:88
  assign n17816 = n17815 ? n17814 : 1'b0;
  // bus_savestates:88
  assign n17818 = din[11];
  // bus_savestates:88
  assign n17819 = bus_adr == adri;
  // bus_savestates:88
  assign n17820 = n17819 ? n17818 : 1'b0;
  // bus_savestates:88
  assign n17822 = din[12];
  // bus_savestates:88
  assign n17823 = bus_adr == adri;
  // bus_savestates:88
  assign n17824 = n17823 ? n17822 : 1'b0;
  // bus_savestates:88
  assign n17826 = din[13];
  // bus_savestates:88
  assign n17827 = bus_adr == adri;
  // bus_savestates:88
  assign n17828 = n17827 ? n17826 : 1'b0;
  // bus_savestates:88
  assign n17830 = din[14];
  // bus_savestates:88
  assign n17831 = bus_adr == adri;
  // bus_savestates:88
  assign n17832 = n17831 ? n17830 : 1'b0;
  // bus_savestates:88
  assign n17834 = din[15];
  // bus_savestates:88
  assign n17835 = bus_adr == adri;
  // bus_savestates:88
  assign n17836 = n17835 ? n17834 : 1'b0;
  // bus_savestates:88
  assign n17838 = din[16];
  // bus_savestates:88
  assign n17839 = bus_adr == adri;
  // bus_savestates:88
  assign n17840 = n17839 ? n17838 : 1'b0;
  // bus_savestates:88
  assign n17842 = din[17];
  // bus_savestates:88
  assign n17843 = bus_adr == adri;
  // bus_savestates:88
  assign n17844 = n17843 ? n17842 : 1'b0;
  // bus_savestates:88
  assign n17846 = din[18];
  // bus_savestates:88
  assign n17847 = bus_adr == adri;
  // bus_savestates:88
  assign n17848 = n17847 ? n17846 : 1'b0;
  // bus_savestates:88
  assign n17850 = din[19];
  // bus_savestates:88
  assign n17851 = bus_adr == adri;
  // bus_savestates:88
  assign n17852 = n17851 ? n17850 : 1'b0;
  // bus_savestates:88
  assign n17854 = din[20];
  // bus_savestates:88
  assign n17855 = bus_adr == adri;
  // bus_savestates:88
  assign n17856 = n17855 ? n17854 : 1'b0;
  // bus_savestates:88
  assign n17858 = din[21];
  // bus_savestates:88
  assign n17859 = bus_adr == adri;
  // bus_savestates:88
  assign n17860 = n17859 ? n17858 : 1'b0;
  // bus_savestates:88
  assign n17862 = din[22];
  // bus_savestates:88
  assign n17863 = bus_adr == adri;
  // bus_savestates:88
  assign n17864 = n17863 ? n17862 : 1'b0;
  // bus_savestates:88
  assign n17866 = din[23];
  // bus_savestates:88
  assign n17867 = bus_adr == adri;
  // bus_savestates:88
  assign n17868 = n17867 ? n17866 : 1'b0;
  // bus_savestates:88
  assign n17870 = din[24];
  // bus_savestates:88
  assign n17871 = bus_adr == adri;
  // bus_savestates:88
  assign n17872 = n17871 ? n17870 : 1'b0;
  // bus_savestates:88
  assign n17874 = din[25];
  // bus_savestates:88
  assign n17875 = bus_adr == adri;
  // bus_savestates:88
  assign n17876 = n17875 ? n17874 : 1'b0;
  // bus_savestates:88
  assign n17878 = din[26];
  // bus_savestates:88
  assign n17879 = bus_adr == adri;
  // bus_savestates:88
  assign n17880 = n17879 ? n17878 : 1'b0;
  // bus_savestates:88
  assign n17882 = din[27];
  // bus_savestates:88
  assign n17883 = bus_adr == adri;
  // bus_savestates:88
  assign n17884 = n17883 ? n17882 : 1'b0;
  // bus_savestates:88
  assign n17886 = din[28];
  // bus_savestates:88
  assign n17887 = bus_adr == adri;
  // bus_savestates:88
  assign n17888 = n17887 ? n17886 : 1'b0;
  // bus_savestates:88
  assign n17890 = din[29];
  // bus_savestates:88
  assign n17891 = bus_adr == adri;
  // bus_savestates:88
  assign n17892 = n17891 ? n17890 : 1'b0;
  // bus_savestates:88
  assign n17894 = din[30];
  // bus_savestates:88
  assign n17895 = bus_adr == adri;
  // bus_savestates:88
  assign n17896 = n17895 ? n17894 : 1'b0;
  // bus_savestates:88
  assign n17898 = din[31];
  // bus_savestates:88
  assign n17899 = bus_adr == adri;
  // bus_savestates:88
  assign n17900 = n17899 ? n17898 : 1'b0;
  // bus_savestates:88
  assign n17902 = din[32];
  // bus_savestates:88
  assign n17903 = bus_adr == adri;
  // bus_savestates:88
  assign n17904 = n17903 ? n17902 : 1'b0;
  // bus_savestates:88
  assign n17906 = din[33];
  // bus_savestates:88
  assign n17907 = bus_adr == adri;
  // bus_savestates:88
  assign n17908 = n17907 ? n17906 : 1'b0;
  // bus_savestates:88
  assign n17910 = din[34];
  // bus_savestates:88
  assign n17911 = bus_adr == adri;
  // bus_savestates:88
  assign n17912 = n17911 ? n17910 : 1'b0;
  // bus_savestates:88
  assign n17914 = din[35];
  // bus_savestates:88
  assign n17915 = bus_adr == adri;
  // bus_savestates:88
  assign n17916 = n17915 ? n17914 : 1'b0;
  // bus_savestates:88
  assign n17918 = din[36];
  // bus_savestates:88
  assign n17919 = bus_adr == adri;
  // bus_savestates:88
  assign n17920 = n17919 ? n17918 : 1'b0;
  // bus_savestates:88
  assign n17922 = din[37];
  // bus_savestates:88
  assign n17923 = bus_adr == adri;
  // bus_savestates:88
  assign n17924 = n17923 ? n17922 : 1'b0;
  // bus_savestates:88
  assign n17926 = din[38];
  // bus_savestates:88
  assign n17927 = bus_adr == adri;
  // bus_savestates:88
  assign n17928 = n17927 ? n17926 : 1'b0;
  // bus_savestates:88
  assign n17930 = din[39];
  // bus_savestates:88
  assign n17931 = bus_adr == adri;
  // bus_savestates:88
  assign n17932 = n17931 ? n17930 : 1'b0;
  // bus_savestates:88
  assign n17934 = din[40];
  // bus_savestates:88
  assign n17935 = bus_adr == adri;
  // bus_savestates:88
  assign n17936 = n17935 ? n17934 : 1'b0;
  // bus_savestates:88
  assign n17938 = din[41];
  // bus_savestates:88
  assign n17939 = bus_adr == adri;
  // bus_savestates:88
  assign n17940 = n17939 ? n17938 : 1'b0;
  // bus_savestates:88
  assign n17942 = din[42];
  // bus_savestates:88
  assign n17943 = bus_adr == adri;
  // bus_savestates:88
  assign n17944 = n17943 ? n17942 : 1'b0;
  // bus_savestates:88
  assign n17946 = din[43];
  // bus_savestates:88
  assign n17947 = bus_adr == adri;
  // bus_savestates:88
  assign n17948 = n17947 ? n17946 : 1'b0;
  // bus_savestates:88
  assign n17950 = din[44];
  // bus_savestates:88
  assign n17951 = bus_adr == adri;
  // bus_savestates:88
  assign n17952 = n17951 ? n17950 : 1'b0;
  // bus_savestates:88
  assign n17954 = din[45];
  // bus_savestates:88
  assign n17955 = bus_adr == adri;
  // bus_savestates:88
  assign n17956 = n17955 ? n17954 : 1'b0;
  // bus_savestates:88
  assign n17958 = din[46];
  // bus_savestates:88
  assign n17959 = bus_adr == adri;
  // bus_savestates:88
  assign n17960 = n17959 ? n17958 : 1'b0;
  // bus_savestates:88
  assign n17962 = din[47];
  // bus_savestates:88
  assign n17963 = bus_adr == adri;
  // bus_savestates:88
  assign n17964 = n17963 ? n17962 : 1'b0;
  // bus_savestates:88
  assign n17966 = din[48];
  // bus_savestates:88
  assign n17967 = bus_adr == adri;
  // bus_savestates:88
  assign n17968 = n17967 ? n17966 : 1'b0;
  // bus_savestates:88
  assign n17970 = din[49];
  // bus_savestates:88
  assign n17971 = bus_adr == adri;
  // bus_savestates:88
  assign n17972 = n17971 ? n17970 : 1'b0;
  // bus_savestates:88
  assign n17974 = din[50];
  // bus_savestates:88
  assign n17975 = bus_adr == adri;
  // bus_savestates:88
  assign n17976 = n17975 ? n17974 : 1'b0;
  // bus_savestates:88
  assign n17978 = din[51];
  // bus_savestates:88
  assign n17979 = bus_adr == adri;
  // bus_savestates:88
  assign n17980 = n17979 ? n17978 : 1'b0;
  // bus_savestates:88
  assign n17982 = din[52];
  // bus_savestates:88
  assign n17983 = bus_adr == adri;
  // bus_savestates:88
  assign n17984 = n17983 ? n17982 : 1'b0;
  // bus_savestates:88
  assign n17986 = din[53];
  // bus_savestates:88
  assign n17987 = bus_adr == adri;
  // bus_savestates:88
  assign n17988 = n17987 ? n17986 : 1'b0;
  // bus_savestates:88
  assign n17990 = din[54];
  // bus_savestates:88
  assign n17991 = bus_adr == adri;
  // bus_savestates:88
  assign n17992 = n17991 ? n17990 : 1'b0;
  // bus_savestates:88
  assign n17994 = din[55];
  // bus_savestates:88
  assign n17995 = bus_adr == adri;
  // bus_savestates:88
  assign n17996 = n17995 ? n17994 : 1'b0;
  // bus_savestates:88
  assign n17998 = din[56];
  // bus_savestates:88
  assign n17999 = bus_adr == adri;
  // bus_savestates:88
  assign n18000 = n17999 ? n17998 : 1'b0;
  // bus_savestates:88
  assign n18002 = din[57];
  // bus_savestates:88
  assign n18003 = bus_adr == adri;
  // bus_savestates:88
  assign n18004 = n18003 ? n18002 : 1'b0;
  // bus_savestates:88
  assign n18006 = din[58];
  // bus_savestates:88
  assign n18007 = bus_adr == adri;
  // bus_savestates:88
  assign n18008 = n18007 ? n18006 : 1'b0;
  // bus_savestates:88
  assign n18010 = din[59];
  // bus_savestates:88
  assign n18011 = bus_adr == adri;
  // bus_savestates:88
  assign n18012 = n18011 ? n18010 : 1'b0;
  // bus_savestates:88
  assign n18014 = din[60];
  // bus_savestates:88
  assign n18015 = bus_adr == adri;
  // bus_savestates:88
  assign n18016 = n18015 ? n18014 : 1'b0;
  // bus_savestates:88
  assign n18018 = din[61];
  // bus_savestates:88
  assign n18019 = bus_adr == adri;
  // bus_savestates:88
  assign n18020 = n18019 ? n18018 : 1'b0;
  // bus_savestates:88
  assign n18022 = din[62];
  // bus_savestates:88
  assign n18023 = bus_adr == adri;
  // bus_savestates:88
  assign n18024 = n18023 ? n18022 : 1'b0;
  // bus_savestates:88
  assign n18026 = din[63];
  // bus_savestates:88
  assign n18027 = bus_adr == adri;
  // bus_savestates:88
  assign n18028 = n18027 ? n18026 : 1'b0;
  // bus_savestates:48
  assign n18030 = {n18028, n18024, n18020, n18016, n18012, n18008, n18004, n18000, n17996, n17992, n17988, n17984, n17980, n17976, n17972, n17968, n17964, n17960, n17956, n17952, n17948, n17944, n17940, n17936, n17932, n17928, n17924, n17920, n17916, n17912, n17908, n17904, n17900, n17896, n17892, n17888, n17884, n17880, n17876, n17872, n17868, n17864, n17860, n17856, n17852, n17848, n17844, n17840, n17836, n17832, n17828, n17824, n17820, n17816, n17812, n17808, n17804, n17800, n17796, n17792, n17788, n17784, n17780, n17776};
  // bus_savestates:66
  always @(posedge clk)
    n18031 <= n17771;
  initial
    n18031 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_2_b08dbf911e
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [63:0] din,
   output [63:0] dout);
  wire [63:0] dout_buffer;
  wire [6:0] adri;
  wire n17364;
  wire n17365;
  wire n17366;
  wire n17367;
  wire n17368;
  wire n17369;
  wire n17370;
  wire n17371;
  wire n17372;
  wire n17373;
  wire n17374;
  wire n17375;
  wire n17376;
  wire n17377;
  wire n17378;
  wire n17379;
  wire n17380;
  wire n17381;
  wire n17382;
  wire n17383;
  wire n17384;
  wire n17385;
  wire n17386;
  wire n17387;
  wire n17388;
  wire n17389;
  wire n17390;
  wire n17391;
  wire n17392;
  wire n17393;
  wire n17394;
  wire n17395;
  wire n17396;
  wire n17397;
  wire n17398;
  wire n17399;
  wire n17400;
  wire n17401;
  wire n17402;
  wire n17403;
  wire n17404;
  wire n17405;
  wire n17406;
  wire n17407;
  wire n17408;
  wire n17409;
  wire n17410;
  wire n17411;
  wire n17412;
  wire n17413;
  wire n17414;
  wire n17415;
  wire n17416;
  wire n17417;
  wire n17418;
  wire n17419;
  wire n17420;
  wire n17421;
  wire n17422;
  wire n17423;
  wire n17424;
  wire n17425;
  wire n17426;
  wire n17427;
  wire n17428;
  wire n17429;
  wire [63:0] n17430;
  wire [63:0] n17431;
  wire [63:0] n17433;
  wire n17436;
  wire n17437;
  wire n17438;
  wire n17440;
  wire n17441;
  wire n17442;
  wire n17444;
  wire n17445;
  wire n17446;
  wire n17448;
  wire n17449;
  wire n17450;
  wire n17452;
  wire n17453;
  wire n17454;
  wire n17456;
  wire n17457;
  wire n17458;
  wire n17460;
  wire n17461;
  wire n17462;
  wire n17464;
  wire n17465;
  wire n17466;
  wire n17468;
  wire n17469;
  wire n17470;
  wire n17472;
  wire n17473;
  wire n17474;
  wire n17476;
  wire n17477;
  wire n17478;
  wire n17480;
  wire n17481;
  wire n17482;
  wire n17484;
  wire n17485;
  wire n17486;
  wire n17488;
  wire n17489;
  wire n17490;
  wire n17492;
  wire n17493;
  wire n17494;
  wire n17496;
  wire n17497;
  wire n17498;
  wire n17500;
  wire n17501;
  wire n17502;
  wire n17504;
  wire n17505;
  wire n17506;
  wire n17508;
  wire n17509;
  wire n17510;
  wire n17512;
  wire n17513;
  wire n17514;
  wire n17516;
  wire n17517;
  wire n17518;
  wire n17520;
  wire n17521;
  wire n17522;
  wire n17524;
  wire n17525;
  wire n17526;
  wire n17528;
  wire n17529;
  wire n17530;
  wire n17532;
  wire n17533;
  wire n17534;
  wire n17536;
  wire n17537;
  wire n17538;
  wire n17540;
  wire n17541;
  wire n17542;
  wire n17544;
  wire n17545;
  wire n17546;
  wire n17548;
  wire n17549;
  wire n17550;
  wire n17552;
  wire n17553;
  wire n17554;
  wire n17556;
  wire n17557;
  wire n17558;
  wire n17560;
  wire n17561;
  wire n17562;
  wire n17564;
  wire n17565;
  wire n17566;
  wire n17568;
  wire n17569;
  wire n17570;
  wire n17572;
  wire n17573;
  wire n17574;
  wire n17576;
  wire n17577;
  wire n17578;
  wire n17580;
  wire n17581;
  wire n17582;
  wire n17584;
  wire n17585;
  wire n17586;
  wire n17588;
  wire n17589;
  wire n17590;
  wire n17592;
  wire n17593;
  wire n17594;
  wire n17596;
  wire n17597;
  wire n17598;
  wire n17600;
  wire n17601;
  wire n17602;
  wire n17604;
  wire n17605;
  wire n17606;
  wire n17608;
  wire n17609;
  wire n17610;
  wire n17612;
  wire n17613;
  wire n17614;
  wire n17616;
  wire n17617;
  wire n17618;
  wire n17620;
  wire n17621;
  wire n17622;
  wire n17624;
  wire n17625;
  wire n17626;
  wire n17628;
  wire n17629;
  wire n17630;
  wire n17632;
  wire n17633;
  wire n17634;
  wire n17636;
  wire n17637;
  wire n17638;
  wire n17640;
  wire n17641;
  wire n17642;
  wire n17644;
  wire n17645;
  wire n17646;
  wire n17648;
  wire n17649;
  wire n17650;
  wire n17652;
  wire n17653;
  wire n17654;
  wire n17656;
  wire n17657;
  wire n17658;
  wire n17660;
  wire n17661;
  wire n17662;
  wire n17664;
  wire n17665;
  wire n17666;
  wire n17668;
  wire n17669;
  wire n17670;
  wire n17672;
  wire n17673;
  wire n17674;
  wire n17676;
  wire n17677;
  wire n17678;
  wire n17680;
  wire n17681;
  wire n17682;
  wire n17684;
  wire n17685;
  wire n17686;
  wire n17688;
  wire n17689;
  wire n17690;
  wire [63:0] n17692;
  reg [63:0] n17693;
  assign bus_dout = n17692; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n17693;
  // bus_savestates:58
  assign adri = 7'b0010110;
  // bus_savestates:74
  assign n17364 = bus_adr == adri;
  // bus_savestates:74
  assign n17365 = bus_wren & n17364;
  // bus_savestates:76
  assign n17366 = bus_din[0];
  // bus_savestates:76
  assign n17367 = bus_din[1];
  // bus_savestates:76
  assign n17368 = bus_din[2];
  // bus_savestates:76
  assign n17369 = bus_din[3];
  // bus_savestates:76
  assign n17370 = bus_din[4];
  // bus_savestates:76
  assign n17371 = bus_din[5];
  // bus_savestates:76
  assign n17372 = bus_din[6];
  // bus_savestates:76
  assign n17373 = bus_din[7];
  // bus_savestates:76
  assign n17374 = bus_din[8];
  // bus_savestates:76
  assign n17375 = bus_din[9];
  // bus_savestates:76
  assign n17376 = bus_din[10];
  // bus_savestates:76
  assign n17377 = bus_din[11];
  // bus_savestates:76
  assign n17378 = bus_din[12];
  // bus_savestates:76
  assign n17379 = bus_din[13];
  // bus_savestates:76
  assign n17380 = bus_din[14];
  // bus_savestates:76
  assign n17381 = bus_din[15];
  // bus_savestates:76
  assign n17382 = bus_din[16];
  // bus_savestates:76
  assign n17383 = bus_din[17];
  // bus_savestates:76
  assign n17384 = bus_din[18];
  // bus_savestates:76
  assign n17385 = bus_din[19];
  // bus_savestates:76
  assign n17386 = bus_din[20];
  // bus_savestates:76
  assign n17387 = bus_din[21];
  // bus_savestates:76
  assign n17388 = bus_din[22];
  // bus_savestates:76
  assign n17389 = bus_din[23];
  // bus_savestates:76
  assign n17390 = bus_din[24];
  // bus_savestates:76
  assign n17391 = bus_din[25];
  // bus_savestates:76
  assign n17392 = bus_din[26];
  // bus_savestates:76
  assign n17393 = bus_din[27];
  // bus_savestates:76
  assign n17394 = bus_din[28];
  // bus_savestates:76
  assign n17395 = bus_din[29];
  // bus_savestates:76
  assign n17396 = bus_din[30];
  // bus_savestates:76
  assign n17397 = bus_din[31];
  // bus_savestates:76
  assign n17398 = bus_din[32];
  // bus_savestates:76
  assign n17399 = bus_din[33];
  // bus_savestates:76
  assign n17400 = bus_din[34];
  // bus_savestates:76
  assign n17401 = bus_din[35];
  // bus_savestates:76
  assign n17402 = bus_din[36];
  // bus_savestates:76
  assign n17403 = bus_din[37];
  // bus_savestates:76
  assign n17404 = bus_din[38];
  // bus_savestates:76
  assign n17405 = bus_din[39];
  // bus_savestates:76
  assign n17406 = bus_din[40];
  // bus_savestates:76
  assign n17407 = bus_din[41];
  // bus_savestates:76
  assign n17408 = bus_din[42];
  // bus_savestates:76
  assign n17409 = bus_din[43];
  // bus_savestates:76
  assign n17410 = bus_din[44];
  // bus_savestates:76
  assign n17411 = bus_din[45];
  // bus_savestates:76
  assign n17412 = bus_din[46];
  // bus_savestates:76
  assign n17413 = bus_din[47];
  // bus_savestates:76
  assign n17414 = bus_din[48];
  // bus_savestates:76
  assign n17415 = bus_din[49];
  // bus_savestates:76
  assign n17416 = bus_din[50];
  // bus_savestates:76
  assign n17417 = bus_din[51];
  // bus_savestates:76
  assign n17418 = bus_din[52];
  // bus_savestates:76
  assign n17419 = bus_din[53];
  // bus_savestates:76
  assign n17420 = bus_din[54];
  // bus_savestates:76
  assign n17421 = bus_din[55];
  // bus_savestates:76
  assign n17422 = bus_din[56];
  // bus_savestates:76
  assign n17423 = bus_din[57];
  // bus_savestates:76
  assign n17424 = bus_din[58];
  // bus_savestates:76
  assign n17425 = bus_din[59];
  // bus_savestates:76
  assign n17426 = bus_din[60];
  // bus_savestates:76
  assign n17427 = bus_din[61];
  // bus_savestates:76
  assign n17428 = bus_din[62];
  // bus_savestates:76
  assign n17429 = bus_din[63];
  // bus_savestates:74
  assign n17430 = {n17429, n17428, n17427, n17426, n17425, n17424, n17423, n17422, n17421, n17420, n17419, n17418, n17417, n17416, n17415, n17414, n17413, n17412, n17411, n17410, n17409, n17408, n17407, n17406, n17405, n17404, n17403, n17402, n17401, n17400, n17399, n17398, n17397, n17396, n17395, n17394, n17393, n17392, n17391, n17390, n17389, n17388, n17387, n17386, n17385, n17384, n17383, n17382, n17381, n17380, n17379, n17378, n17377, n17376, n17375, n17374, n17373, n17372, n17371, n17370, n17369, n17368, n17367, n17366};
  // bus_savestates:74
  assign n17431 = n17365 ? n17430 : dout_buffer;
  // bus_savestates:68
  assign n17433 = bus_rst ? 64'b0000000000000000000000000000000000000000000000000000000000000000 : n17431;
  // bus_savestates:88
  assign n17436 = din[0];
  // bus_savestates:88
  assign n17437 = bus_adr == adri;
  // bus_savestates:88
  assign n17438 = n17437 ? n17436 : 1'b0;
  // bus_savestates:88
  assign n17440 = din[1];
  // bus_savestates:88
  assign n17441 = bus_adr == adri;
  // bus_savestates:88
  assign n17442 = n17441 ? n17440 : 1'b0;
  // bus_savestates:88
  assign n17444 = din[2];
  // bus_savestates:88
  assign n17445 = bus_adr == adri;
  // bus_savestates:88
  assign n17446 = n17445 ? n17444 : 1'b0;
  // bus_savestates:88
  assign n17448 = din[3];
  // bus_savestates:88
  assign n17449 = bus_adr == adri;
  // bus_savestates:88
  assign n17450 = n17449 ? n17448 : 1'b0;
  // bus_savestates:88
  assign n17452 = din[4];
  // bus_savestates:88
  assign n17453 = bus_adr == adri;
  // bus_savestates:88
  assign n17454 = n17453 ? n17452 : 1'b0;
  // bus_savestates:88
  assign n17456 = din[5];
  // bus_savestates:88
  assign n17457 = bus_adr == adri;
  // bus_savestates:88
  assign n17458 = n17457 ? n17456 : 1'b0;
  // bus_savestates:88
  assign n17460 = din[6];
  // bus_savestates:88
  assign n17461 = bus_adr == adri;
  // bus_savestates:88
  assign n17462 = n17461 ? n17460 : 1'b0;
  // bus_savestates:88
  assign n17464 = din[7];
  // bus_savestates:88
  assign n17465 = bus_adr == adri;
  // bus_savestates:88
  assign n17466 = n17465 ? n17464 : 1'b0;
  // bus_savestates:88
  assign n17468 = din[8];
  // bus_savestates:88
  assign n17469 = bus_adr == adri;
  // bus_savestates:88
  assign n17470 = n17469 ? n17468 : 1'b0;
  // bus_savestates:88
  assign n17472 = din[9];
  // bus_savestates:88
  assign n17473 = bus_adr == adri;
  // bus_savestates:88
  assign n17474 = n17473 ? n17472 : 1'b0;
  // bus_savestates:88
  assign n17476 = din[10];
  // bus_savestates:88
  assign n17477 = bus_adr == adri;
  // bus_savestates:88
  assign n17478 = n17477 ? n17476 : 1'b0;
  // bus_savestates:88
  assign n17480 = din[11];
  // bus_savestates:88
  assign n17481 = bus_adr == adri;
  // bus_savestates:88
  assign n17482 = n17481 ? n17480 : 1'b0;
  // bus_savestates:88
  assign n17484 = din[12];
  // bus_savestates:88
  assign n17485 = bus_adr == adri;
  // bus_savestates:88
  assign n17486 = n17485 ? n17484 : 1'b0;
  // bus_savestates:88
  assign n17488 = din[13];
  // bus_savestates:88
  assign n17489 = bus_adr == adri;
  // bus_savestates:88
  assign n17490 = n17489 ? n17488 : 1'b0;
  // bus_savestates:88
  assign n17492 = din[14];
  // bus_savestates:88
  assign n17493 = bus_adr == adri;
  // bus_savestates:88
  assign n17494 = n17493 ? n17492 : 1'b0;
  // bus_savestates:88
  assign n17496 = din[15];
  // bus_savestates:88
  assign n17497 = bus_adr == adri;
  // bus_savestates:88
  assign n17498 = n17497 ? n17496 : 1'b0;
  // bus_savestates:88
  assign n17500 = din[16];
  // bus_savestates:88
  assign n17501 = bus_adr == adri;
  // bus_savestates:88
  assign n17502 = n17501 ? n17500 : 1'b0;
  // bus_savestates:88
  assign n17504 = din[17];
  // bus_savestates:88
  assign n17505 = bus_adr == adri;
  // bus_savestates:88
  assign n17506 = n17505 ? n17504 : 1'b0;
  // bus_savestates:88
  assign n17508 = din[18];
  // bus_savestates:88
  assign n17509 = bus_adr == adri;
  // bus_savestates:88
  assign n17510 = n17509 ? n17508 : 1'b0;
  // bus_savestates:88
  assign n17512 = din[19];
  // bus_savestates:88
  assign n17513 = bus_adr == adri;
  // bus_savestates:88
  assign n17514 = n17513 ? n17512 : 1'b0;
  // bus_savestates:88
  assign n17516 = din[20];
  // bus_savestates:88
  assign n17517 = bus_adr == adri;
  // bus_savestates:88
  assign n17518 = n17517 ? n17516 : 1'b0;
  // bus_savestates:88
  assign n17520 = din[21];
  // bus_savestates:88
  assign n17521 = bus_adr == adri;
  // bus_savestates:88
  assign n17522 = n17521 ? n17520 : 1'b0;
  // bus_savestates:88
  assign n17524 = din[22];
  // bus_savestates:88
  assign n17525 = bus_adr == adri;
  // bus_savestates:88
  assign n17526 = n17525 ? n17524 : 1'b0;
  // bus_savestates:88
  assign n17528 = din[23];
  // bus_savestates:88
  assign n17529 = bus_adr == adri;
  // bus_savestates:88
  assign n17530 = n17529 ? n17528 : 1'b0;
  // bus_savestates:88
  assign n17532 = din[24];
  // bus_savestates:88
  assign n17533 = bus_adr == adri;
  // bus_savestates:88
  assign n17534 = n17533 ? n17532 : 1'b0;
  // bus_savestates:88
  assign n17536 = din[25];
  // bus_savestates:88
  assign n17537 = bus_adr == adri;
  // bus_savestates:88
  assign n17538 = n17537 ? n17536 : 1'b0;
  // bus_savestates:88
  assign n17540 = din[26];
  // bus_savestates:88
  assign n17541 = bus_adr == adri;
  // bus_savestates:88
  assign n17542 = n17541 ? n17540 : 1'b0;
  // bus_savestates:88
  assign n17544 = din[27];
  // bus_savestates:88
  assign n17545 = bus_adr == adri;
  // bus_savestates:88
  assign n17546 = n17545 ? n17544 : 1'b0;
  // bus_savestates:88
  assign n17548 = din[28];
  // bus_savestates:88
  assign n17549 = bus_adr == adri;
  // bus_savestates:88
  assign n17550 = n17549 ? n17548 : 1'b0;
  // bus_savestates:88
  assign n17552 = din[29];
  // bus_savestates:88
  assign n17553 = bus_adr == adri;
  // bus_savestates:88
  assign n17554 = n17553 ? n17552 : 1'b0;
  // bus_savestates:88
  assign n17556 = din[30];
  // bus_savestates:88
  assign n17557 = bus_adr == adri;
  // bus_savestates:88
  assign n17558 = n17557 ? n17556 : 1'b0;
  // bus_savestates:88
  assign n17560 = din[31];
  // bus_savestates:88
  assign n17561 = bus_adr == adri;
  // bus_savestates:88
  assign n17562 = n17561 ? n17560 : 1'b0;
  // bus_savestates:88
  assign n17564 = din[32];
  // bus_savestates:88
  assign n17565 = bus_adr == adri;
  // bus_savestates:88
  assign n17566 = n17565 ? n17564 : 1'b0;
  // bus_savestates:88
  assign n17568 = din[33];
  // bus_savestates:88
  assign n17569 = bus_adr == adri;
  // bus_savestates:88
  assign n17570 = n17569 ? n17568 : 1'b0;
  // bus_savestates:88
  assign n17572 = din[34];
  // bus_savestates:88
  assign n17573 = bus_adr == adri;
  // bus_savestates:88
  assign n17574 = n17573 ? n17572 : 1'b0;
  // bus_savestates:88
  assign n17576 = din[35];
  // bus_savestates:88
  assign n17577 = bus_adr == adri;
  // bus_savestates:88
  assign n17578 = n17577 ? n17576 : 1'b0;
  // bus_savestates:88
  assign n17580 = din[36];
  // bus_savestates:88
  assign n17581 = bus_adr == adri;
  // bus_savestates:88
  assign n17582 = n17581 ? n17580 : 1'b0;
  // bus_savestates:88
  assign n17584 = din[37];
  // bus_savestates:88
  assign n17585 = bus_adr == adri;
  // bus_savestates:88
  assign n17586 = n17585 ? n17584 : 1'b0;
  // bus_savestates:88
  assign n17588 = din[38];
  // bus_savestates:88
  assign n17589 = bus_adr == adri;
  // bus_savestates:88
  assign n17590 = n17589 ? n17588 : 1'b0;
  // bus_savestates:88
  assign n17592 = din[39];
  // bus_savestates:88
  assign n17593 = bus_adr == adri;
  // bus_savestates:88
  assign n17594 = n17593 ? n17592 : 1'b0;
  // bus_savestates:88
  assign n17596 = din[40];
  // bus_savestates:88
  assign n17597 = bus_adr == adri;
  // bus_savestates:88
  assign n17598 = n17597 ? n17596 : 1'b0;
  // bus_savestates:88
  assign n17600 = din[41];
  // bus_savestates:88
  assign n17601 = bus_adr == adri;
  // bus_savestates:88
  assign n17602 = n17601 ? n17600 : 1'b0;
  // bus_savestates:88
  assign n17604 = din[42];
  // bus_savestates:88
  assign n17605 = bus_adr == adri;
  // bus_savestates:88
  assign n17606 = n17605 ? n17604 : 1'b0;
  // bus_savestates:88
  assign n17608 = din[43];
  // bus_savestates:88
  assign n17609 = bus_adr == adri;
  // bus_savestates:88
  assign n17610 = n17609 ? n17608 : 1'b0;
  // bus_savestates:88
  assign n17612 = din[44];
  // bus_savestates:88
  assign n17613 = bus_adr == adri;
  // bus_savestates:88
  assign n17614 = n17613 ? n17612 : 1'b0;
  // bus_savestates:88
  assign n17616 = din[45];
  // bus_savestates:88
  assign n17617 = bus_adr == adri;
  // bus_savestates:88
  assign n17618 = n17617 ? n17616 : 1'b0;
  // bus_savestates:88
  assign n17620 = din[46];
  // bus_savestates:88
  assign n17621 = bus_adr == adri;
  // bus_savestates:88
  assign n17622 = n17621 ? n17620 : 1'b0;
  // bus_savestates:88
  assign n17624 = din[47];
  // bus_savestates:88
  assign n17625 = bus_adr == adri;
  // bus_savestates:88
  assign n17626 = n17625 ? n17624 : 1'b0;
  // bus_savestates:88
  assign n17628 = din[48];
  // bus_savestates:88
  assign n17629 = bus_adr == adri;
  // bus_savestates:88
  assign n17630 = n17629 ? n17628 : 1'b0;
  // bus_savestates:88
  assign n17632 = din[49];
  // bus_savestates:88
  assign n17633 = bus_adr == adri;
  // bus_savestates:88
  assign n17634 = n17633 ? n17632 : 1'b0;
  // bus_savestates:88
  assign n17636 = din[50];
  // bus_savestates:88
  assign n17637 = bus_adr == adri;
  // bus_savestates:88
  assign n17638 = n17637 ? n17636 : 1'b0;
  // bus_savestates:88
  assign n17640 = din[51];
  // bus_savestates:88
  assign n17641 = bus_adr == adri;
  // bus_savestates:88
  assign n17642 = n17641 ? n17640 : 1'b0;
  // bus_savestates:88
  assign n17644 = din[52];
  // bus_savestates:88
  assign n17645 = bus_adr == adri;
  // bus_savestates:88
  assign n17646 = n17645 ? n17644 : 1'b0;
  // bus_savestates:88
  assign n17648 = din[53];
  // bus_savestates:88
  assign n17649 = bus_adr == adri;
  // bus_savestates:88
  assign n17650 = n17649 ? n17648 : 1'b0;
  // bus_savestates:88
  assign n17652 = din[54];
  // bus_savestates:88
  assign n17653 = bus_adr == adri;
  // bus_savestates:88
  assign n17654 = n17653 ? n17652 : 1'b0;
  // bus_savestates:88
  assign n17656 = din[55];
  // bus_savestates:88
  assign n17657 = bus_adr == adri;
  // bus_savestates:88
  assign n17658 = n17657 ? n17656 : 1'b0;
  // bus_savestates:88
  assign n17660 = din[56];
  // bus_savestates:88
  assign n17661 = bus_adr == adri;
  // bus_savestates:88
  assign n17662 = n17661 ? n17660 : 1'b0;
  // bus_savestates:88
  assign n17664 = din[57];
  // bus_savestates:88
  assign n17665 = bus_adr == adri;
  // bus_savestates:88
  assign n17666 = n17665 ? n17664 : 1'b0;
  // bus_savestates:88
  assign n17668 = din[58];
  // bus_savestates:88
  assign n17669 = bus_adr == adri;
  // bus_savestates:88
  assign n17670 = n17669 ? n17668 : 1'b0;
  // bus_savestates:88
  assign n17672 = din[59];
  // bus_savestates:88
  assign n17673 = bus_adr == adri;
  // bus_savestates:88
  assign n17674 = n17673 ? n17672 : 1'b0;
  // bus_savestates:88
  assign n17676 = din[60];
  // bus_savestates:88
  assign n17677 = bus_adr == adri;
  // bus_savestates:88
  assign n17678 = n17677 ? n17676 : 1'b0;
  // bus_savestates:88
  assign n17680 = din[61];
  // bus_savestates:88
  assign n17681 = bus_adr == adri;
  // bus_savestates:88
  assign n17682 = n17681 ? n17680 : 1'b0;
  // bus_savestates:88
  assign n17684 = din[62];
  // bus_savestates:88
  assign n17685 = bus_adr == adri;
  // bus_savestates:88
  assign n17686 = n17685 ? n17684 : 1'b0;
  // bus_savestates:88
  assign n17688 = din[63];
  // bus_savestates:88
  assign n17689 = bus_adr == adri;
  // bus_savestates:88
  assign n17690 = n17689 ? n17688 : 1'b0;
  // bus_savestates:48
  assign n17692 = {n17690, n17686, n17682, n17678, n17674, n17670, n17666, n17662, n17658, n17654, n17650, n17646, n17642, n17638, n17634, n17630, n17626, n17622, n17618, n17614, n17610, n17606, n17602, n17598, n17594, n17590, n17586, n17582, n17578, n17574, n17570, n17566, n17562, n17558, n17554, n17550, n17546, n17542, n17538, n17534, n17530, n17526, n17522, n17518, n17514, n17510, n17506, n17502, n17498, n17494, n17490, n17486, n17482, n17478, n17474, n17470, n17466, n17462, n17458, n17454, n17450, n17446, n17442, n17438};
  // bus_savestates:66
  always @(posedge clk)
    n17693 <= n17433;
  initial
    n17693 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_1_b08dbf911e
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [63:0] din,
   output [63:0] dout);
  wire [63:0] dout_buffer;
  wire [6:0] adri;
  wire n17026;
  wire n17027;
  wire n17028;
  wire n17029;
  wire n17030;
  wire n17031;
  wire n17032;
  wire n17033;
  wire n17034;
  wire n17035;
  wire n17036;
  wire n17037;
  wire n17038;
  wire n17039;
  wire n17040;
  wire n17041;
  wire n17042;
  wire n17043;
  wire n17044;
  wire n17045;
  wire n17046;
  wire n17047;
  wire n17048;
  wire n17049;
  wire n17050;
  wire n17051;
  wire n17052;
  wire n17053;
  wire n17054;
  wire n17055;
  wire n17056;
  wire n17057;
  wire n17058;
  wire n17059;
  wire n17060;
  wire n17061;
  wire n17062;
  wire n17063;
  wire n17064;
  wire n17065;
  wire n17066;
  wire n17067;
  wire n17068;
  wire n17069;
  wire n17070;
  wire n17071;
  wire n17072;
  wire n17073;
  wire n17074;
  wire n17075;
  wire n17076;
  wire n17077;
  wire n17078;
  wire n17079;
  wire n17080;
  wire n17081;
  wire n17082;
  wire n17083;
  wire n17084;
  wire n17085;
  wire n17086;
  wire n17087;
  wire n17088;
  wire n17089;
  wire n17090;
  wire n17091;
  wire [63:0] n17092;
  wire [63:0] n17093;
  wire [63:0] n17095;
  wire n17098;
  wire n17099;
  wire n17100;
  wire n17102;
  wire n17103;
  wire n17104;
  wire n17106;
  wire n17107;
  wire n17108;
  wire n17110;
  wire n17111;
  wire n17112;
  wire n17114;
  wire n17115;
  wire n17116;
  wire n17118;
  wire n17119;
  wire n17120;
  wire n17122;
  wire n17123;
  wire n17124;
  wire n17126;
  wire n17127;
  wire n17128;
  wire n17130;
  wire n17131;
  wire n17132;
  wire n17134;
  wire n17135;
  wire n17136;
  wire n17138;
  wire n17139;
  wire n17140;
  wire n17142;
  wire n17143;
  wire n17144;
  wire n17146;
  wire n17147;
  wire n17148;
  wire n17150;
  wire n17151;
  wire n17152;
  wire n17154;
  wire n17155;
  wire n17156;
  wire n17158;
  wire n17159;
  wire n17160;
  wire n17162;
  wire n17163;
  wire n17164;
  wire n17166;
  wire n17167;
  wire n17168;
  wire n17170;
  wire n17171;
  wire n17172;
  wire n17174;
  wire n17175;
  wire n17176;
  wire n17178;
  wire n17179;
  wire n17180;
  wire n17182;
  wire n17183;
  wire n17184;
  wire n17186;
  wire n17187;
  wire n17188;
  wire n17190;
  wire n17191;
  wire n17192;
  wire n17194;
  wire n17195;
  wire n17196;
  wire n17198;
  wire n17199;
  wire n17200;
  wire n17202;
  wire n17203;
  wire n17204;
  wire n17206;
  wire n17207;
  wire n17208;
  wire n17210;
  wire n17211;
  wire n17212;
  wire n17214;
  wire n17215;
  wire n17216;
  wire n17218;
  wire n17219;
  wire n17220;
  wire n17222;
  wire n17223;
  wire n17224;
  wire n17226;
  wire n17227;
  wire n17228;
  wire n17230;
  wire n17231;
  wire n17232;
  wire n17234;
  wire n17235;
  wire n17236;
  wire n17238;
  wire n17239;
  wire n17240;
  wire n17242;
  wire n17243;
  wire n17244;
  wire n17246;
  wire n17247;
  wire n17248;
  wire n17250;
  wire n17251;
  wire n17252;
  wire n17254;
  wire n17255;
  wire n17256;
  wire n17258;
  wire n17259;
  wire n17260;
  wire n17262;
  wire n17263;
  wire n17264;
  wire n17266;
  wire n17267;
  wire n17268;
  wire n17270;
  wire n17271;
  wire n17272;
  wire n17274;
  wire n17275;
  wire n17276;
  wire n17278;
  wire n17279;
  wire n17280;
  wire n17282;
  wire n17283;
  wire n17284;
  wire n17286;
  wire n17287;
  wire n17288;
  wire n17290;
  wire n17291;
  wire n17292;
  wire n17294;
  wire n17295;
  wire n17296;
  wire n17298;
  wire n17299;
  wire n17300;
  wire n17302;
  wire n17303;
  wire n17304;
  wire n17306;
  wire n17307;
  wire n17308;
  wire n17310;
  wire n17311;
  wire n17312;
  wire n17314;
  wire n17315;
  wire n17316;
  wire n17318;
  wire n17319;
  wire n17320;
  wire n17322;
  wire n17323;
  wire n17324;
  wire n17326;
  wire n17327;
  wire n17328;
  wire n17330;
  wire n17331;
  wire n17332;
  wire n17334;
  wire n17335;
  wire n17336;
  wire n17338;
  wire n17339;
  wire n17340;
  wire n17342;
  wire n17343;
  wire n17344;
  wire n17346;
  wire n17347;
  wire n17348;
  wire n17350;
  wire n17351;
  wire n17352;
  wire [63:0] n17354;
  reg [63:0] n17355;
  assign bus_dout = n17354; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n17355;
  // bus_savestates:58
  assign adri = 7'b0010101;
  // bus_savestates:74
  assign n17026 = bus_adr == adri;
  // bus_savestates:74
  assign n17027 = bus_wren & n17026;
  // bus_savestates:76
  assign n17028 = bus_din[0];
  // bus_savestates:76
  assign n17029 = bus_din[1];
  // bus_savestates:76
  assign n17030 = bus_din[2];
  // bus_savestates:76
  assign n17031 = bus_din[3];
  // bus_savestates:76
  assign n17032 = bus_din[4];
  // bus_savestates:76
  assign n17033 = bus_din[5];
  // bus_savestates:76
  assign n17034 = bus_din[6];
  // bus_savestates:76
  assign n17035 = bus_din[7];
  // bus_savestates:76
  assign n17036 = bus_din[8];
  // bus_savestates:76
  assign n17037 = bus_din[9];
  // bus_savestates:76
  assign n17038 = bus_din[10];
  // bus_savestates:76
  assign n17039 = bus_din[11];
  // bus_savestates:76
  assign n17040 = bus_din[12];
  // bus_savestates:76
  assign n17041 = bus_din[13];
  // bus_savestates:76
  assign n17042 = bus_din[14];
  // bus_savestates:76
  assign n17043 = bus_din[15];
  // bus_savestates:76
  assign n17044 = bus_din[16];
  // bus_savestates:76
  assign n17045 = bus_din[17];
  // bus_savestates:76
  assign n17046 = bus_din[18];
  // bus_savestates:76
  assign n17047 = bus_din[19];
  // bus_savestates:76
  assign n17048 = bus_din[20];
  // bus_savestates:76
  assign n17049 = bus_din[21];
  // bus_savestates:76
  assign n17050 = bus_din[22];
  // bus_savestates:76
  assign n17051 = bus_din[23];
  // bus_savestates:76
  assign n17052 = bus_din[24];
  // bus_savestates:76
  assign n17053 = bus_din[25];
  // bus_savestates:76
  assign n17054 = bus_din[26];
  // bus_savestates:76
  assign n17055 = bus_din[27];
  // bus_savestates:76
  assign n17056 = bus_din[28];
  // bus_savestates:76
  assign n17057 = bus_din[29];
  // bus_savestates:76
  assign n17058 = bus_din[30];
  // bus_savestates:76
  assign n17059 = bus_din[31];
  // bus_savestates:76
  assign n17060 = bus_din[32];
  // bus_savestates:76
  assign n17061 = bus_din[33];
  // bus_savestates:76
  assign n17062 = bus_din[34];
  // bus_savestates:76
  assign n17063 = bus_din[35];
  // bus_savestates:76
  assign n17064 = bus_din[36];
  // bus_savestates:76
  assign n17065 = bus_din[37];
  // bus_savestates:76
  assign n17066 = bus_din[38];
  // bus_savestates:76
  assign n17067 = bus_din[39];
  // bus_savestates:76
  assign n17068 = bus_din[40];
  // bus_savestates:76
  assign n17069 = bus_din[41];
  // bus_savestates:76
  assign n17070 = bus_din[42];
  // bus_savestates:76
  assign n17071 = bus_din[43];
  // bus_savestates:76
  assign n17072 = bus_din[44];
  // bus_savestates:76
  assign n17073 = bus_din[45];
  // bus_savestates:76
  assign n17074 = bus_din[46];
  // bus_savestates:76
  assign n17075 = bus_din[47];
  // bus_savestates:76
  assign n17076 = bus_din[48];
  // bus_savestates:76
  assign n17077 = bus_din[49];
  // bus_savestates:76
  assign n17078 = bus_din[50];
  // bus_savestates:76
  assign n17079 = bus_din[51];
  // bus_savestates:76
  assign n17080 = bus_din[52];
  // bus_savestates:76
  assign n17081 = bus_din[53];
  // bus_savestates:76
  assign n17082 = bus_din[54];
  // bus_savestates:76
  assign n17083 = bus_din[55];
  // bus_savestates:76
  assign n17084 = bus_din[56];
  // bus_savestates:76
  assign n17085 = bus_din[57];
  // bus_savestates:76
  assign n17086 = bus_din[58];
  // bus_savestates:76
  assign n17087 = bus_din[59];
  // bus_savestates:76
  assign n17088 = bus_din[60];
  // bus_savestates:76
  assign n17089 = bus_din[61];
  // bus_savestates:76
  assign n17090 = bus_din[62];
  // bus_savestates:76
  assign n17091 = bus_din[63];
  // bus_savestates:74
  assign n17092 = {n17091, n17090, n17089, n17088, n17087, n17086, n17085, n17084, n17083, n17082, n17081, n17080, n17079, n17078, n17077, n17076, n17075, n17074, n17073, n17072, n17071, n17070, n17069, n17068, n17067, n17066, n17065, n17064, n17063, n17062, n17061, n17060, n17059, n17058, n17057, n17056, n17055, n17054, n17053, n17052, n17051, n17050, n17049, n17048, n17047, n17046, n17045, n17044, n17043, n17042, n17041, n17040, n17039, n17038, n17037, n17036, n17035, n17034, n17033, n17032, n17031, n17030, n17029, n17028};
  // bus_savestates:74
  assign n17093 = n17027 ? n17092 : dout_buffer;
  // bus_savestates:68
  assign n17095 = bus_rst ? 64'b0000000000000000000000000000000000000000000000000000000000000000 : n17093;
  // bus_savestates:88
  assign n17098 = din[0];
  // bus_savestates:88
  assign n17099 = bus_adr == adri;
  // bus_savestates:88
  assign n17100 = n17099 ? n17098 : 1'b0;
  // bus_savestates:88
  assign n17102 = din[1];
  // bus_savestates:88
  assign n17103 = bus_adr == adri;
  // bus_savestates:88
  assign n17104 = n17103 ? n17102 : 1'b0;
  // bus_savestates:88
  assign n17106 = din[2];
  // bus_savestates:88
  assign n17107 = bus_adr == adri;
  // bus_savestates:88
  assign n17108 = n17107 ? n17106 : 1'b0;
  // bus_savestates:88
  assign n17110 = din[3];
  // bus_savestates:88
  assign n17111 = bus_adr == adri;
  // bus_savestates:88
  assign n17112 = n17111 ? n17110 : 1'b0;
  // bus_savestates:88
  assign n17114 = din[4];
  // bus_savestates:88
  assign n17115 = bus_adr == adri;
  // bus_savestates:88
  assign n17116 = n17115 ? n17114 : 1'b0;
  // bus_savestates:88
  assign n17118 = din[5];
  // bus_savestates:88
  assign n17119 = bus_adr == adri;
  // bus_savestates:88
  assign n17120 = n17119 ? n17118 : 1'b0;
  // bus_savestates:88
  assign n17122 = din[6];
  // bus_savestates:88
  assign n17123 = bus_adr == adri;
  // bus_savestates:88
  assign n17124 = n17123 ? n17122 : 1'b0;
  // bus_savestates:88
  assign n17126 = din[7];
  // bus_savestates:88
  assign n17127 = bus_adr == adri;
  // bus_savestates:88
  assign n17128 = n17127 ? n17126 : 1'b0;
  // bus_savestates:88
  assign n17130 = din[8];
  // bus_savestates:88
  assign n17131 = bus_adr == adri;
  // bus_savestates:88
  assign n17132 = n17131 ? n17130 : 1'b0;
  // bus_savestates:88
  assign n17134 = din[9];
  // bus_savestates:88
  assign n17135 = bus_adr == adri;
  // bus_savestates:88
  assign n17136 = n17135 ? n17134 : 1'b0;
  // bus_savestates:88
  assign n17138 = din[10];
  // bus_savestates:88
  assign n17139 = bus_adr == adri;
  // bus_savestates:88
  assign n17140 = n17139 ? n17138 : 1'b0;
  // bus_savestates:88
  assign n17142 = din[11];
  // bus_savestates:88
  assign n17143 = bus_adr == adri;
  // bus_savestates:88
  assign n17144 = n17143 ? n17142 : 1'b0;
  // bus_savestates:88
  assign n17146 = din[12];
  // bus_savestates:88
  assign n17147 = bus_adr == adri;
  // bus_savestates:88
  assign n17148 = n17147 ? n17146 : 1'b0;
  // bus_savestates:88
  assign n17150 = din[13];
  // bus_savestates:88
  assign n17151 = bus_adr == adri;
  // bus_savestates:88
  assign n17152 = n17151 ? n17150 : 1'b0;
  // bus_savestates:88
  assign n17154 = din[14];
  // bus_savestates:88
  assign n17155 = bus_adr == adri;
  // bus_savestates:88
  assign n17156 = n17155 ? n17154 : 1'b0;
  // bus_savestates:88
  assign n17158 = din[15];
  // bus_savestates:88
  assign n17159 = bus_adr == adri;
  // bus_savestates:88
  assign n17160 = n17159 ? n17158 : 1'b0;
  // bus_savestates:88
  assign n17162 = din[16];
  // bus_savestates:88
  assign n17163 = bus_adr == adri;
  // bus_savestates:88
  assign n17164 = n17163 ? n17162 : 1'b0;
  // bus_savestates:88
  assign n17166 = din[17];
  // bus_savestates:88
  assign n17167 = bus_adr == adri;
  // bus_savestates:88
  assign n17168 = n17167 ? n17166 : 1'b0;
  // bus_savestates:88
  assign n17170 = din[18];
  // bus_savestates:88
  assign n17171 = bus_adr == adri;
  // bus_savestates:88
  assign n17172 = n17171 ? n17170 : 1'b0;
  // bus_savestates:88
  assign n17174 = din[19];
  // bus_savestates:88
  assign n17175 = bus_adr == adri;
  // bus_savestates:88
  assign n17176 = n17175 ? n17174 : 1'b0;
  // bus_savestates:88
  assign n17178 = din[20];
  // bus_savestates:88
  assign n17179 = bus_adr == adri;
  // bus_savestates:88
  assign n17180 = n17179 ? n17178 : 1'b0;
  // bus_savestates:88
  assign n17182 = din[21];
  // bus_savestates:88
  assign n17183 = bus_adr == adri;
  // bus_savestates:88
  assign n17184 = n17183 ? n17182 : 1'b0;
  // bus_savestates:88
  assign n17186 = din[22];
  // bus_savestates:88
  assign n17187 = bus_adr == adri;
  // bus_savestates:88
  assign n17188 = n17187 ? n17186 : 1'b0;
  // bus_savestates:88
  assign n17190 = din[23];
  // bus_savestates:88
  assign n17191 = bus_adr == adri;
  // bus_savestates:88
  assign n17192 = n17191 ? n17190 : 1'b0;
  // bus_savestates:88
  assign n17194 = din[24];
  // bus_savestates:88
  assign n17195 = bus_adr == adri;
  // bus_savestates:88
  assign n17196 = n17195 ? n17194 : 1'b0;
  // bus_savestates:88
  assign n17198 = din[25];
  // bus_savestates:88
  assign n17199 = bus_adr == adri;
  // bus_savestates:88
  assign n17200 = n17199 ? n17198 : 1'b0;
  // bus_savestates:88
  assign n17202 = din[26];
  // bus_savestates:88
  assign n17203 = bus_adr == adri;
  // bus_savestates:88
  assign n17204 = n17203 ? n17202 : 1'b0;
  // bus_savestates:88
  assign n17206 = din[27];
  // bus_savestates:88
  assign n17207 = bus_adr == adri;
  // bus_savestates:88
  assign n17208 = n17207 ? n17206 : 1'b0;
  // bus_savestates:88
  assign n17210 = din[28];
  // bus_savestates:88
  assign n17211 = bus_adr == adri;
  // bus_savestates:88
  assign n17212 = n17211 ? n17210 : 1'b0;
  // bus_savestates:88
  assign n17214 = din[29];
  // bus_savestates:88
  assign n17215 = bus_adr == adri;
  // bus_savestates:88
  assign n17216 = n17215 ? n17214 : 1'b0;
  // bus_savestates:88
  assign n17218 = din[30];
  // bus_savestates:88
  assign n17219 = bus_adr == adri;
  // bus_savestates:88
  assign n17220 = n17219 ? n17218 : 1'b0;
  // bus_savestates:88
  assign n17222 = din[31];
  // bus_savestates:88
  assign n17223 = bus_adr == adri;
  // bus_savestates:88
  assign n17224 = n17223 ? n17222 : 1'b0;
  // bus_savestates:88
  assign n17226 = din[32];
  // bus_savestates:88
  assign n17227 = bus_adr == adri;
  // bus_savestates:88
  assign n17228 = n17227 ? n17226 : 1'b0;
  // bus_savestates:88
  assign n17230 = din[33];
  // bus_savestates:88
  assign n17231 = bus_adr == adri;
  // bus_savestates:88
  assign n17232 = n17231 ? n17230 : 1'b0;
  // bus_savestates:88
  assign n17234 = din[34];
  // bus_savestates:88
  assign n17235 = bus_adr == adri;
  // bus_savestates:88
  assign n17236 = n17235 ? n17234 : 1'b0;
  // bus_savestates:88
  assign n17238 = din[35];
  // bus_savestates:88
  assign n17239 = bus_adr == adri;
  // bus_savestates:88
  assign n17240 = n17239 ? n17238 : 1'b0;
  // bus_savestates:88
  assign n17242 = din[36];
  // bus_savestates:88
  assign n17243 = bus_adr == adri;
  // bus_savestates:88
  assign n17244 = n17243 ? n17242 : 1'b0;
  // bus_savestates:88
  assign n17246 = din[37];
  // bus_savestates:88
  assign n17247 = bus_adr == adri;
  // bus_savestates:88
  assign n17248 = n17247 ? n17246 : 1'b0;
  // bus_savestates:88
  assign n17250 = din[38];
  // bus_savestates:88
  assign n17251 = bus_adr == adri;
  // bus_savestates:88
  assign n17252 = n17251 ? n17250 : 1'b0;
  // bus_savestates:88
  assign n17254 = din[39];
  // bus_savestates:88
  assign n17255 = bus_adr == adri;
  // bus_savestates:88
  assign n17256 = n17255 ? n17254 : 1'b0;
  // bus_savestates:88
  assign n17258 = din[40];
  // bus_savestates:88
  assign n17259 = bus_adr == adri;
  // bus_savestates:88
  assign n17260 = n17259 ? n17258 : 1'b0;
  // bus_savestates:88
  assign n17262 = din[41];
  // bus_savestates:88
  assign n17263 = bus_adr == adri;
  // bus_savestates:88
  assign n17264 = n17263 ? n17262 : 1'b0;
  // bus_savestates:88
  assign n17266 = din[42];
  // bus_savestates:88
  assign n17267 = bus_adr == adri;
  // bus_savestates:88
  assign n17268 = n17267 ? n17266 : 1'b0;
  // bus_savestates:88
  assign n17270 = din[43];
  // bus_savestates:88
  assign n17271 = bus_adr == adri;
  // bus_savestates:88
  assign n17272 = n17271 ? n17270 : 1'b0;
  // bus_savestates:88
  assign n17274 = din[44];
  // bus_savestates:88
  assign n17275 = bus_adr == adri;
  // bus_savestates:88
  assign n17276 = n17275 ? n17274 : 1'b0;
  // bus_savestates:88
  assign n17278 = din[45];
  // bus_savestates:88
  assign n17279 = bus_adr == adri;
  // bus_savestates:88
  assign n17280 = n17279 ? n17278 : 1'b0;
  // bus_savestates:88
  assign n17282 = din[46];
  // bus_savestates:88
  assign n17283 = bus_adr == adri;
  // bus_savestates:88
  assign n17284 = n17283 ? n17282 : 1'b0;
  // bus_savestates:88
  assign n17286 = din[47];
  // bus_savestates:88
  assign n17287 = bus_adr == adri;
  // bus_savestates:88
  assign n17288 = n17287 ? n17286 : 1'b0;
  // bus_savestates:88
  assign n17290 = din[48];
  // bus_savestates:88
  assign n17291 = bus_adr == adri;
  // bus_savestates:88
  assign n17292 = n17291 ? n17290 : 1'b0;
  // bus_savestates:88
  assign n17294 = din[49];
  // bus_savestates:88
  assign n17295 = bus_adr == adri;
  // bus_savestates:88
  assign n17296 = n17295 ? n17294 : 1'b0;
  // bus_savestates:88
  assign n17298 = din[50];
  // bus_savestates:88
  assign n17299 = bus_adr == adri;
  // bus_savestates:88
  assign n17300 = n17299 ? n17298 : 1'b0;
  // bus_savestates:88
  assign n17302 = din[51];
  // bus_savestates:88
  assign n17303 = bus_adr == adri;
  // bus_savestates:88
  assign n17304 = n17303 ? n17302 : 1'b0;
  // bus_savestates:88
  assign n17306 = din[52];
  // bus_savestates:88
  assign n17307 = bus_adr == adri;
  // bus_savestates:88
  assign n17308 = n17307 ? n17306 : 1'b0;
  // bus_savestates:88
  assign n17310 = din[53];
  // bus_savestates:88
  assign n17311 = bus_adr == adri;
  // bus_savestates:88
  assign n17312 = n17311 ? n17310 : 1'b0;
  // bus_savestates:88
  assign n17314 = din[54];
  // bus_savestates:88
  assign n17315 = bus_adr == adri;
  // bus_savestates:88
  assign n17316 = n17315 ? n17314 : 1'b0;
  // bus_savestates:88
  assign n17318 = din[55];
  // bus_savestates:88
  assign n17319 = bus_adr == adri;
  // bus_savestates:88
  assign n17320 = n17319 ? n17318 : 1'b0;
  // bus_savestates:88
  assign n17322 = din[56];
  // bus_savestates:88
  assign n17323 = bus_adr == adri;
  // bus_savestates:88
  assign n17324 = n17323 ? n17322 : 1'b0;
  // bus_savestates:88
  assign n17326 = din[57];
  // bus_savestates:88
  assign n17327 = bus_adr == adri;
  // bus_savestates:88
  assign n17328 = n17327 ? n17326 : 1'b0;
  // bus_savestates:88
  assign n17330 = din[58];
  // bus_savestates:88
  assign n17331 = bus_adr == adri;
  // bus_savestates:88
  assign n17332 = n17331 ? n17330 : 1'b0;
  // bus_savestates:88
  assign n17334 = din[59];
  // bus_savestates:88
  assign n17335 = bus_adr == adri;
  // bus_savestates:88
  assign n17336 = n17335 ? n17334 : 1'b0;
  // bus_savestates:88
  assign n17338 = din[60];
  // bus_savestates:88
  assign n17339 = bus_adr == adri;
  // bus_savestates:88
  assign n17340 = n17339 ? n17338 : 1'b0;
  // bus_savestates:88
  assign n17342 = din[61];
  // bus_savestates:88
  assign n17343 = bus_adr == adri;
  // bus_savestates:88
  assign n17344 = n17343 ? n17342 : 1'b0;
  // bus_savestates:88
  assign n17346 = din[62];
  // bus_savestates:88
  assign n17347 = bus_adr == adri;
  // bus_savestates:88
  assign n17348 = n17347 ? n17346 : 1'b0;
  // bus_savestates:88
  assign n17350 = din[63];
  // bus_savestates:88
  assign n17351 = bus_adr == adri;
  // bus_savestates:88
  assign n17352 = n17351 ? n17350 : 1'b0;
  // bus_savestates:48
  assign n17354 = {n17352, n17348, n17344, n17340, n17336, n17332, n17328, n17324, n17320, n17316, n17312, n17308, n17304, n17300, n17296, n17292, n17288, n17284, n17280, n17276, n17272, n17268, n17264, n17260, n17256, n17252, n17248, n17244, n17240, n17236, n17232, n17228, n17224, n17220, n17216, n17212, n17208, n17204, n17200, n17196, n17192, n17188, n17184, n17180, n17176, n17172, n17168, n17164, n17160, n17156, n17152, n17148, n17144, n17140, n17136, n17132, n17128, n17124, n17120, n17116, n17112, n17108, n17104, n17100};
  // bus_savestates:66
  always @(posedge clk)
    n17355 <= n17095;
  initial
    n17355 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_0_b08dbf911e
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [63:0] din,
   output [63:0] dout);
  wire [63:0] dout_buffer;
  wire [6:0] adri;
  wire n16688;
  wire n16689;
  wire n16690;
  wire n16691;
  wire n16692;
  wire n16693;
  wire n16694;
  wire n16695;
  wire n16696;
  wire n16697;
  wire n16698;
  wire n16699;
  wire n16700;
  wire n16701;
  wire n16702;
  wire n16703;
  wire n16704;
  wire n16705;
  wire n16706;
  wire n16707;
  wire n16708;
  wire n16709;
  wire n16710;
  wire n16711;
  wire n16712;
  wire n16713;
  wire n16714;
  wire n16715;
  wire n16716;
  wire n16717;
  wire n16718;
  wire n16719;
  wire n16720;
  wire n16721;
  wire n16722;
  wire n16723;
  wire n16724;
  wire n16725;
  wire n16726;
  wire n16727;
  wire n16728;
  wire n16729;
  wire n16730;
  wire n16731;
  wire n16732;
  wire n16733;
  wire n16734;
  wire n16735;
  wire n16736;
  wire n16737;
  wire n16738;
  wire n16739;
  wire n16740;
  wire n16741;
  wire n16742;
  wire n16743;
  wire n16744;
  wire n16745;
  wire n16746;
  wire n16747;
  wire n16748;
  wire n16749;
  wire n16750;
  wire n16751;
  wire n16752;
  wire n16753;
  wire [63:0] n16754;
  wire [63:0] n16755;
  wire [63:0] n16757;
  wire n16760;
  wire n16761;
  wire n16762;
  wire n16764;
  wire n16765;
  wire n16766;
  wire n16768;
  wire n16769;
  wire n16770;
  wire n16772;
  wire n16773;
  wire n16774;
  wire n16776;
  wire n16777;
  wire n16778;
  wire n16780;
  wire n16781;
  wire n16782;
  wire n16784;
  wire n16785;
  wire n16786;
  wire n16788;
  wire n16789;
  wire n16790;
  wire n16792;
  wire n16793;
  wire n16794;
  wire n16796;
  wire n16797;
  wire n16798;
  wire n16800;
  wire n16801;
  wire n16802;
  wire n16804;
  wire n16805;
  wire n16806;
  wire n16808;
  wire n16809;
  wire n16810;
  wire n16812;
  wire n16813;
  wire n16814;
  wire n16816;
  wire n16817;
  wire n16818;
  wire n16820;
  wire n16821;
  wire n16822;
  wire n16824;
  wire n16825;
  wire n16826;
  wire n16828;
  wire n16829;
  wire n16830;
  wire n16832;
  wire n16833;
  wire n16834;
  wire n16836;
  wire n16837;
  wire n16838;
  wire n16840;
  wire n16841;
  wire n16842;
  wire n16844;
  wire n16845;
  wire n16846;
  wire n16848;
  wire n16849;
  wire n16850;
  wire n16852;
  wire n16853;
  wire n16854;
  wire n16856;
  wire n16857;
  wire n16858;
  wire n16860;
  wire n16861;
  wire n16862;
  wire n16864;
  wire n16865;
  wire n16866;
  wire n16868;
  wire n16869;
  wire n16870;
  wire n16872;
  wire n16873;
  wire n16874;
  wire n16876;
  wire n16877;
  wire n16878;
  wire n16880;
  wire n16881;
  wire n16882;
  wire n16884;
  wire n16885;
  wire n16886;
  wire n16888;
  wire n16889;
  wire n16890;
  wire n16892;
  wire n16893;
  wire n16894;
  wire n16896;
  wire n16897;
  wire n16898;
  wire n16900;
  wire n16901;
  wire n16902;
  wire n16904;
  wire n16905;
  wire n16906;
  wire n16908;
  wire n16909;
  wire n16910;
  wire n16912;
  wire n16913;
  wire n16914;
  wire n16916;
  wire n16917;
  wire n16918;
  wire n16920;
  wire n16921;
  wire n16922;
  wire n16924;
  wire n16925;
  wire n16926;
  wire n16928;
  wire n16929;
  wire n16930;
  wire n16932;
  wire n16933;
  wire n16934;
  wire n16936;
  wire n16937;
  wire n16938;
  wire n16940;
  wire n16941;
  wire n16942;
  wire n16944;
  wire n16945;
  wire n16946;
  wire n16948;
  wire n16949;
  wire n16950;
  wire n16952;
  wire n16953;
  wire n16954;
  wire n16956;
  wire n16957;
  wire n16958;
  wire n16960;
  wire n16961;
  wire n16962;
  wire n16964;
  wire n16965;
  wire n16966;
  wire n16968;
  wire n16969;
  wire n16970;
  wire n16972;
  wire n16973;
  wire n16974;
  wire n16976;
  wire n16977;
  wire n16978;
  wire n16980;
  wire n16981;
  wire n16982;
  wire n16984;
  wire n16985;
  wire n16986;
  wire n16988;
  wire n16989;
  wire n16990;
  wire n16992;
  wire n16993;
  wire n16994;
  wire n16996;
  wire n16997;
  wire n16998;
  wire n17000;
  wire n17001;
  wire n17002;
  wire n17004;
  wire n17005;
  wire n17006;
  wire n17008;
  wire n17009;
  wire n17010;
  wire n17012;
  wire n17013;
  wire n17014;
  wire [63:0] n17016;
  reg [63:0] n17017;
  assign bus_dout = n17016; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n17017;
  // bus_savestates:58
  assign adri = 7'b0010100;
  // bus_savestates:74
  assign n16688 = bus_adr == adri;
  // bus_savestates:74
  assign n16689 = bus_wren & n16688;
  // bus_savestates:76
  assign n16690 = bus_din[0];
  // bus_savestates:76
  assign n16691 = bus_din[1];
  // bus_savestates:76
  assign n16692 = bus_din[2];
  // bus_savestates:76
  assign n16693 = bus_din[3];
  // bus_savestates:76
  assign n16694 = bus_din[4];
  // bus_savestates:76
  assign n16695 = bus_din[5];
  // bus_savestates:76
  assign n16696 = bus_din[6];
  // bus_savestates:76
  assign n16697 = bus_din[7];
  // bus_savestates:76
  assign n16698 = bus_din[8];
  // bus_savestates:76
  assign n16699 = bus_din[9];
  // bus_savestates:76
  assign n16700 = bus_din[10];
  // bus_savestates:76
  assign n16701 = bus_din[11];
  // bus_savestates:76
  assign n16702 = bus_din[12];
  // bus_savestates:76
  assign n16703 = bus_din[13];
  // bus_savestates:76
  assign n16704 = bus_din[14];
  // bus_savestates:76
  assign n16705 = bus_din[15];
  // bus_savestates:76
  assign n16706 = bus_din[16];
  // bus_savestates:76
  assign n16707 = bus_din[17];
  // bus_savestates:76
  assign n16708 = bus_din[18];
  // bus_savestates:76
  assign n16709 = bus_din[19];
  // bus_savestates:76
  assign n16710 = bus_din[20];
  // bus_savestates:76
  assign n16711 = bus_din[21];
  // bus_savestates:76
  assign n16712 = bus_din[22];
  // bus_savestates:76
  assign n16713 = bus_din[23];
  // bus_savestates:76
  assign n16714 = bus_din[24];
  // bus_savestates:76
  assign n16715 = bus_din[25];
  // bus_savestates:76
  assign n16716 = bus_din[26];
  // bus_savestates:76
  assign n16717 = bus_din[27];
  // bus_savestates:76
  assign n16718 = bus_din[28];
  // bus_savestates:76
  assign n16719 = bus_din[29];
  // bus_savestates:76
  assign n16720 = bus_din[30];
  // bus_savestates:76
  assign n16721 = bus_din[31];
  // bus_savestates:76
  assign n16722 = bus_din[32];
  // bus_savestates:76
  assign n16723 = bus_din[33];
  // bus_savestates:76
  assign n16724 = bus_din[34];
  // bus_savestates:76
  assign n16725 = bus_din[35];
  // bus_savestates:76
  assign n16726 = bus_din[36];
  // bus_savestates:76
  assign n16727 = bus_din[37];
  // bus_savestates:76
  assign n16728 = bus_din[38];
  // bus_savestates:76
  assign n16729 = bus_din[39];
  // bus_savestates:76
  assign n16730 = bus_din[40];
  // bus_savestates:76
  assign n16731 = bus_din[41];
  // bus_savestates:76
  assign n16732 = bus_din[42];
  // bus_savestates:76
  assign n16733 = bus_din[43];
  // bus_savestates:76
  assign n16734 = bus_din[44];
  // bus_savestates:76
  assign n16735 = bus_din[45];
  // bus_savestates:76
  assign n16736 = bus_din[46];
  // bus_savestates:76
  assign n16737 = bus_din[47];
  // bus_savestates:76
  assign n16738 = bus_din[48];
  // bus_savestates:76
  assign n16739 = bus_din[49];
  // bus_savestates:76
  assign n16740 = bus_din[50];
  // bus_savestates:76
  assign n16741 = bus_din[51];
  // bus_savestates:76
  assign n16742 = bus_din[52];
  // bus_savestates:76
  assign n16743 = bus_din[53];
  // bus_savestates:76
  assign n16744 = bus_din[54];
  // bus_savestates:76
  assign n16745 = bus_din[55];
  // bus_savestates:76
  assign n16746 = bus_din[56];
  // bus_savestates:76
  assign n16747 = bus_din[57];
  // bus_savestates:76
  assign n16748 = bus_din[58];
  // bus_savestates:76
  assign n16749 = bus_din[59];
  // bus_savestates:76
  assign n16750 = bus_din[60];
  // bus_savestates:76
  assign n16751 = bus_din[61];
  // bus_savestates:76
  assign n16752 = bus_din[62];
  // bus_savestates:76
  assign n16753 = bus_din[63];
  // bus_savestates:74
  assign n16754 = {n16753, n16752, n16751, n16750, n16749, n16748, n16747, n16746, n16745, n16744, n16743, n16742, n16741, n16740, n16739, n16738, n16737, n16736, n16735, n16734, n16733, n16732, n16731, n16730, n16729, n16728, n16727, n16726, n16725, n16724, n16723, n16722, n16721, n16720, n16719, n16718, n16717, n16716, n16715, n16714, n16713, n16712, n16711, n16710, n16709, n16708, n16707, n16706, n16705, n16704, n16703, n16702, n16701, n16700, n16699, n16698, n16697, n16696, n16695, n16694, n16693, n16692, n16691, n16690};
  // bus_savestates:74
  assign n16755 = n16689 ? n16754 : dout_buffer;
  // bus_savestates:68
  assign n16757 = bus_rst ? 64'b0000000000000000000000000000000000000000000000000000000000000000 : n16755;
  // bus_savestates:88
  assign n16760 = din[0];
  // bus_savestates:88
  assign n16761 = bus_adr == adri;
  // bus_savestates:88
  assign n16762 = n16761 ? n16760 : 1'b0;
  // bus_savestates:88
  assign n16764 = din[1];
  // bus_savestates:88
  assign n16765 = bus_adr == adri;
  // bus_savestates:88
  assign n16766 = n16765 ? n16764 : 1'b0;
  // bus_savestates:88
  assign n16768 = din[2];
  // bus_savestates:88
  assign n16769 = bus_adr == adri;
  // bus_savestates:88
  assign n16770 = n16769 ? n16768 : 1'b0;
  // bus_savestates:88
  assign n16772 = din[3];
  // bus_savestates:88
  assign n16773 = bus_adr == adri;
  // bus_savestates:88
  assign n16774 = n16773 ? n16772 : 1'b0;
  // bus_savestates:88
  assign n16776 = din[4];
  // bus_savestates:88
  assign n16777 = bus_adr == adri;
  // bus_savestates:88
  assign n16778 = n16777 ? n16776 : 1'b0;
  // bus_savestates:88
  assign n16780 = din[5];
  // bus_savestates:88
  assign n16781 = bus_adr == adri;
  // bus_savestates:88
  assign n16782 = n16781 ? n16780 : 1'b0;
  // bus_savestates:88
  assign n16784 = din[6];
  // bus_savestates:88
  assign n16785 = bus_adr == adri;
  // bus_savestates:88
  assign n16786 = n16785 ? n16784 : 1'b0;
  // bus_savestates:88
  assign n16788 = din[7];
  // bus_savestates:88
  assign n16789 = bus_adr == adri;
  // bus_savestates:88
  assign n16790 = n16789 ? n16788 : 1'b0;
  // bus_savestates:88
  assign n16792 = din[8];
  // bus_savestates:88
  assign n16793 = bus_adr == adri;
  // bus_savestates:88
  assign n16794 = n16793 ? n16792 : 1'b0;
  // bus_savestates:88
  assign n16796 = din[9];
  // bus_savestates:88
  assign n16797 = bus_adr == adri;
  // bus_savestates:88
  assign n16798 = n16797 ? n16796 : 1'b0;
  // bus_savestates:88
  assign n16800 = din[10];
  // bus_savestates:88
  assign n16801 = bus_adr == adri;
  // bus_savestates:88
  assign n16802 = n16801 ? n16800 : 1'b0;
  // bus_savestates:88
  assign n16804 = din[11];
  // bus_savestates:88
  assign n16805 = bus_adr == adri;
  // bus_savestates:88
  assign n16806 = n16805 ? n16804 : 1'b0;
  // bus_savestates:88
  assign n16808 = din[12];
  // bus_savestates:88
  assign n16809 = bus_adr == adri;
  // bus_savestates:88
  assign n16810 = n16809 ? n16808 : 1'b0;
  // bus_savestates:88
  assign n16812 = din[13];
  // bus_savestates:88
  assign n16813 = bus_adr == adri;
  // bus_savestates:88
  assign n16814 = n16813 ? n16812 : 1'b0;
  // bus_savestates:88
  assign n16816 = din[14];
  // bus_savestates:88
  assign n16817 = bus_adr == adri;
  // bus_savestates:88
  assign n16818 = n16817 ? n16816 : 1'b0;
  // bus_savestates:88
  assign n16820 = din[15];
  // bus_savestates:88
  assign n16821 = bus_adr == adri;
  // bus_savestates:88
  assign n16822 = n16821 ? n16820 : 1'b0;
  // bus_savestates:88
  assign n16824 = din[16];
  // bus_savestates:88
  assign n16825 = bus_adr == adri;
  // bus_savestates:88
  assign n16826 = n16825 ? n16824 : 1'b0;
  // bus_savestates:88
  assign n16828 = din[17];
  // bus_savestates:88
  assign n16829 = bus_adr == adri;
  // bus_savestates:88
  assign n16830 = n16829 ? n16828 : 1'b0;
  // bus_savestates:88
  assign n16832 = din[18];
  // bus_savestates:88
  assign n16833 = bus_adr == adri;
  // bus_savestates:88
  assign n16834 = n16833 ? n16832 : 1'b0;
  // bus_savestates:88
  assign n16836 = din[19];
  // bus_savestates:88
  assign n16837 = bus_adr == adri;
  // bus_savestates:88
  assign n16838 = n16837 ? n16836 : 1'b0;
  // bus_savestates:88
  assign n16840 = din[20];
  // bus_savestates:88
  assign n16841 = bus_adr == adri;
  // bus_savestates:88
  assign n16842 = n16841 ? n16840 : 1'b0;
  // bus_savestates:88
  assign n16844 = din[21];
  // bus_savestates:88
  assign n16845 = bus_adr == adri;
  // bus_savestates:88
  assign n16846 = n16845 ? n16844 : 1'b0;
  // bus_savestates:88
  assign n16848 = din[22];
  // bus_savestates:88
  assign n16849 = bus_adr == adri;
  // bus_savestates:88
  assign n16850 = n16849 ? n16848 : 1'b0;
  // bus_savestates:88
  assign n16852 = din[23];
  // bus_savestates:88
  assign n16853 = bus_adr == adri;
  // bus_savestates:88
  assign n16854 = n16853 ? n16852 : 1'b0;
  // bus_savestates:88
  assign n16856 = din[24];
  // bus_savestates:88
  assign n16857 = bus_adr == adri;
  // bus_savestates:88
  assign n16858 = n16857 ? n16856 : 1'b0;
  // bus_savestates:88
  assign n16860 = din[25];
  // bus_savestates:88
  assign n16861 = bus_adr == adri;
  // bus_savestates:88
  assign n16862 = n16861 ? n16860 : 1'b0;
  // bus_savestates:88
  assign n16864 = din[26];
  // bus_savestates:88
  assign n16865 = bus_adr == adri;
  // bus_savestates:88
  assign n16866 = n16865 ? n16864 : 1'b0;
  // bus_savestates:88
  assign n16868 = din[27];
  // bus_savestates:88
  assign n16869 = bus_adr == adri;
  // bus_savestates:88
  assign n16870 = n16869 ? n16868 : 1'b0;
  // bus_savestates:88
  assign n16872 = din[28];
  // bus_savestates:88
  assign n16873 = bus_adr == adri;
  // bus_savestates:88
  assign n16874 = n16873 ? n16872 : 1'b0;
  // bus_savestates:88
  assign n16876 = din[29];
  // bus_savestates:88
  assign n16877 = bus_adr == adri;
  // bus_savestates:88
  assign n16878 = n16877 ? n16876 : 1'b0;
  // bus_savestates:88
  assign n16880 = din[30];
  // bus_savestates:88
  assign n16881 = bus_adr == adri;
  // bus_savestates:88
  assign n16882 = n16881 ? n16880 : 1'b0;
  // bus_savestates:88
  assign n16884 = din[31];
  // bus_savestates:88
  assign n16885 = bus_adr == adri;
  // bus_savestates:88
  assign n16886 = n16885 ? n16884 : 1'b0;
  // bus_savestates:88
  assign n16888 = din[32];
  // bus_savestates:88
  assign n16889 = bus_adr == adri;
  // bus_savestates:88
  assign n16890 = n16889 ? n16888 : 1'b0;
  // bus_savestates:88
  assign n16892 = din[33];
  // bus_savestates:88
  assign n16893 = bus_adr == adri;
  // bus_savestates:88
  assign n16894 = n16893 ? n16892 : 1'b0;
  // bus_savestates:88
  assign n16896 = din[34];
  // bus_savestates:88
  assign n16897 = bus_adr == adri;
  // bus_savestates:88
  assign n16898 = n16897 ? n16896 : 1'b0;
  // bus_savestates:88
  assign n16900 = din[35];
  // bus_savestates:88
  assign n16901 = bus_adr == adri;
  // bus_savestates:88
  assign n16902 = n16901 ? n16900 : 1'b0;
  // bus_savestates:88
  assign n16904 = din[36];
  // bus_savestates:88
  assign n16905 = bus_adr == adri;
  // bus_savestates:88
  assign n16906 = n16905 ? n16904 : 1'b0;
  // bus_savestates:88
  assign n16908 = din[37];
  // bus_savestates:88
  assign n16909 = bus_adr == adri;
  // bus_savestates:88
  assign n16910 = n16909 ? n16908 : 1'b0;
  // bus_savestates:88
  assign n16912 = din[38];
  // bus_savestates:88
  assign n16913 = bus_adr == adri;
  // bus_savestates:88
  assign n16914 = n16913 ? n16912 : 1'b0;
  // bus_savestates:88
  assign n16916 = din[39];
  // bus_savestates:88
  assign n16917 = bus_adr == adri;
  // bus_savestates:88
  assign n16918 = n16917 ? n16916 : 1'b0;
  // bus_savestates:88
  assign n16920 = din[40];
  // bus_savestates:88
  assign n16921 = bus_adr == adri;
  // bus_savestates:88
  assign n16922 = n16921 ? n16920 : 1'b0;
  // bus_savestates:88
  assign n16924 = din[41];
  // bus_savestates:88
  assign n16925 = bus_adr == adri;
  // bus_savestates:88
  assign n16926 = n16925 ? n16924 : 1'b0;
  // bus_savestates:88
  assign n16928 = din[42];
  // bus_savestates:88
  assign n16929 = bus_adr == adri;
  // bus_savestates:88
  assign n16930 = n16929 ? n16928 : 1'b0;
  // bus_savestates:88
  assign n16932 = din[43];
  // bus_savestates:88
  assign n16933 = bus_adr == adri;
  // bus_savestates:88
  assign n16934 = n16933 ? n16932 : 1'b0;
  // bus_savestates:88
  assign n16936 = din[44];
  // bus_savestates:88
  assign n16937 = bus_adr == adri;
  // bus_savestates:88
  assign n16938 = n16937 ? n16936 : 1'b0;
  // bus_savestates:88
  assign n16940 = din[45];
  // bus_savestates:88
  assign n16941 = bus_adr == adri;
  // bus_savestates:88
  assign n16942 = n16941 ? n16940 : 1'b0;
  // bus_savestates:88
  assign n16944 = din[46];
  // bus_savestates:88
  assign n16945 = bus_adr == adri;
  // bus_savestates:88
  assign n16946 = n16945 ? n16944 : 1'b0;
  // bus_savestates:88
  assign n16948 = din[47];
  // bus_savestates:88
  assign n16949 = bus_adr == adri;
  // bus_savestates:88
  assign n16950 = n16949 ? n16948 : 1'b0;
  // bus_savestates:88
  assign n16952 = din[48];
  // bus_savestates:88
  assign n16953 = bus_adr == adri;
  // bus_savestates:88
  assign n16954 = n16953 ? n16952 : 1'b0;
  // bus_savestates:88
  assign n16956 = din[49];
  // bus_savestates:88
  assign n16957 = bus_adr == adri;
  // bus_savestates:88
  assign n16958 = n16957 ? n16956 : 1'b0;
  // bus_savestates:88
  assign n16960 = din[50];
  // bus_savestates:88
  assign n16961 = bus_adr == adri;
  // bus_savestates:88
  assign n16962 = n16961 ? n16960 : 1'b0;
  // bus_savestates:88
  assign n16964 = din[51];
  // bus_savestates:88
  assign n16965 = bus_adr == adri;
  // bus_savestates:88
  assign n16966 = n16965 ? n16964 : 1'b0;
  // bus_savestates:88
  assign n16968 = din[52];
  // bus_savestates:88
  assign n16969 = bus_adr == adri;
  // bus_savestates:88
  assign n16970 = n16969 ? n16968 : 1'b0;
  // bus_savestates:88
  assign n16972 = din[53];
  // bus_savestates:88
  assign n16973 = bus_adr == adri;
  // bus_savestates:88
  assign n16974 = n16973 ? n16972 : 1'b0;
  // bus_savestates:88
  assign n16976 = din[54];
  // bus_savestates:88
  assign n16977 = bus_adr == adri;
  // bus_savestates:88
  assign n16978 = n16977 ? n16976 : 1'b0;
  // bus_savestates:88
  assign n16980 = din[55];
  // bus_savestates:88
  assign n16981 = bus_adr == adri;
  // bus_savestates:88
  assign n16982 = n16981 ? n16980 : 1'b0;
  // bus_savestates:88
  assign n16984 = din[56];
  // bus_savestates:88
  assign n16985 = bus_adr == adri;
  // bus_savestates:88
  assign n16986 = n16985 ? n16984 : 1'b0;
  // bus_savestates:88
  assign n16988 = din[57];
  // bus_savestates:88
  assign n16989 = bus_adr == adri;
  // bus_savestates:88
  assign n16990 = n16989 ? n16988 : 1'b0;
  // bus_savestates:88
  assign n16992 = din[58];
  // bus_savestates:88
  assign n16993 = bus_adr == adri;
  // bus_savestates:88
  assign n16994 = n16993 ? n16992 : 1'b0;
  // bus_savestates:88
  assign n16996 = din[59];
  // bus_savestates:88
  assign n16997 = bus_adr == adri;
  // bus_savestates:88
  assign n16998 = n16997 ? n16996 : 1'b0;
  // bus_savestates:88
  assign n17000 = din[60];
  // bus_savestates:88
  assign n17001 = bus_adr == adri;
  // bus_savestates:88
  assign n17002 = n17001 ? n17000 : 1'b0;
  // bus_savestates:88
  assign n17004 = din[61];
  // bus_savestates:88
  assign n17005 = bus_adr == adri;
  // bus_savestates:88
  assign n17006 = n17005 ? n17004 : 1'b0;
  // bus_savestates:88
  assign n17008 = din[62];
  // bus_savestates:88
  assign n17009 = bus_adr == adri;
  // bus_savestates:88
  assign n17010 = n17009 ? n17008 : 1'b0;
  // bus_savestates:88
  assign n17012 = din[63];
  // bus_savestates:88
  assign n17013 = bus_adr == adri;
  // bus_savestates:88
  assign n17014 = n17013 ? n17012 : 1'b0;
  // bus_savestates:48
  assign n17016 = {n17014, n17010, n17006, n17002, n16998, n16994, n16990, n16986, n16982, n16978, n16974, n16970, n16966, n16962, n16958, n16954, n16950, n16946, n16942, n16938, n16934, n16930, n16926, n16922, n16918, n16914, n16910, n16906, n16902, n16898, n16894, n16890, n16886, n16882, n16878, n16874, n16870, n16866, n16862, n16858, n16854, n16850, n16846, n16842, n16838, n16834, n16830, n16826, n16822, n16818, n16814, n16810, n16806, n16802, n16798, n16794, n16790, n16786, n16782, n16778, n16774, n16770, n16766, n16762};
  // bus_savestates:66
  always @(posedge clk)
    n17017 <= n16757;
  initial
    n17017 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_0_8c3c5c28b8
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [31:0] din,
   output [31:0] dout);
  wire [31:0] dout_buffer;
  wire [6:0] adri;
  wire n16342;
  wire n16343;
  wire n16344;
  wire n16345;
  wire n16346;
  wire n16347;
  wire n16348;
  wire n16349;
  wire n16350;
  wire n16351;
  wire n16352;
  wire n16353;
  wire n16354;
  wire n16355;
  wire n16356;
  wire n16357;
  wire n16358;
  wire n16359;
  wire n16360;
  wire n16361;
  wire n16362;
  wire n16363;
  wire n16364;
  wire n16365;
  wire n16366;
  wire n16367;
  wire n16368;
  wire n16369;
  wire n16370;
  wire n16371;
  wire n16372;
  wire n16373;
  wire n16374;
  wire n16375;
  wire [31:0] n16376;
  wire [31:0] n16377;
  wire [31:0] n16379;
  wire n16382;
  wire n16383;
  wire n16384;
  wire n16386;
  wire n16387;
  wire n16388;
  wire n16390;
  wire n16391;
  wire n16392;
  wire n16394;
  wire n16395;
  wire n16396;
  wire n16398;
  wire n16399;
  wire n16400;
  wire n16402;
  wire n16403;
  wire n16404;
  wire n16406;
  wire n16407;
  wire n16408;
  wire n16410;
  wire n16411;
  wire n16412;
  wire n16414;
  wire n16415;
  wire n16416;
  wire n16418;
  wire n16419;
  wire n16420;
  wire n16422;
  wire n16423;
  wire n16424;
  wire n16426;
  wire n16427;
  wire n16428;
  wire n16430;
  wire n16431;
  wire n16432;
  wire n16434;
  wire n16435;
  wire n16436;
  wire n16438;
  wire n16439;
  wire n16440;
  wire n16442;
  wire n16443;
  wire n16444;
  wire n16446;
  wire n16447;
  wire n16448;
  wire n16450;
  wire n16451;
  wire n16452;
  wire n16454;
  wire n16455;
  wire n16456;
  wire n16458;
  wire n16459;
  wire n16460;
  wire n16462;
  wire n16463;
  wire n16464;
  wire n16466;
  wire n16467;
  wire n16468;
  wire n16470;
  wire n16471;
  wire n16472;
  wire n16474;
  wire n16475;
  wire n16476;
  wire n16478;
  wire n16479;
  wire n16480;
  wire n16482;
  wire n16483;
  wire n16484;
  wire n16486;
  wire n16487;
  wire n16488;
  wire n16490;
  wire n16491;
  wire n16492;
  wire n16494;
  wire n16495;
  wire n16496;
  wire n16498;
  wire n16499;
  wire n16500;
  wire n16502;
  wire n16503;
  wire n16504;
  wire n16506;
  wire n16507;
  wire n16508;
  wire [63:0] n16542;
  reg [31:0] n16543;
  assign bus_dout = n16542; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n16543;
  // bus_savestates:58
  assign adri = 7'b0000101;
  // bus_savestates:74
  assign n16342 = bus_adr == adri;
  // bus_savestates:74
  assign n16343 = bus_wren & n16342;
  // bus_savestates:76
  assign n16344 = bus_din[0];
  // bus_savestates:76
  assign n16345 = bus_din[1];
  // bus_savestates:76
  assign n16346 = bus_din[2];
  // bus_savestates:76
  assign n16347 = bus_din[3];
  // bus_savestates:76
  assign n16348 = bus_din[4];
  // bus_savestates:76
  assign n16349 = bus_din[5];
  // bus_savestates:76
  assign n16350 = bus_din[6];
  // bus_savestates:76
  assign n16351 = bus_din[7];
  // bus_savestates:76
  assign n16352 = bus_din[8];
  // bus_savestates:76
  assign n16353 = bus_din[9];
  // bus_savestates:76
  assign n16354 = bus_din[10];
  // bus_savestates:76
  assign n16355 = bus_din[11];
  // bus_savestates:76
  assign n16356 = bus_din[12];
  // bus_savestates:76
  assign n16357 = bus_din[13];
  // bus_savestates:76
  assign n16358 = bus_din[14];
  // bus_savestates:76
  assign n16359 = bus_din[15];
  // bus_savestates:76
  assign n16360 = bus_din[16];
  // bus_savestates:76
  assign n16361 = bus_din[17];
  // bus_savestates:76
  assign n16362 = bus_din[18];
  // bus_savestates:76
  assign n16363 = bus_din[19];
  // bus_savestates:76
  assign n16364 = bus_din[20];
  // bus_savestates:76
  assign n16365 = bus_din[21];
  // bus_savestates:76
  assign n16366 = bus_din[22];
  // bus_savestates:76
  assign n16367 = bus_din[23];
  // bus_savestates:76
  assign n16368 = bus_din[24];
  // bus_savestates:76
  assign n16369 = bus_din[25];
  // bus_savestates:76
  assign n16370 = bus_din[26];
  // bus_savestates:76
  assign n16371 = bus_din[27];
  // bus_savestates:76
  assign n16372 = bus_din[28];
  // bus_savestates:76
  assign n16373 = bus_din[29];
  // bus_savestates:76
  assign n16374 = bus_din[30];
  // bus_savestates:76
  assign n16375 = bus_din[31];
  // bus_savestates:74
  assign n16376 = {n16375, n16374, n16373, n16372, n16371, n16370, n16369, n16368, n16367, n16366, n16365, n16364, n16363, n16362, n16361, n16360, n16359, n16358, n16357, n16356, n16355, n16354, n16353, n16352, n16351, n16350, n16349, n16348, n16347, n16346, n16345, n16344};
  // bus_savestates:74
  assign n16377 = n16343 ? n16376 : dout_buffer;
  // bus_savestates:68
  assign n16379 = bus_rst ? 32'b00000101000000001111111111111111 : n16377;
  // bus_savestates:88
  assign n16382 = din[0];
  // bus_savestates:88
  assign n16383 = bus_adr == adri;
  // bus_savestates:88
  assign n16384 = n16383 ? n16382 : 1'b0;
  // bus_savestates:88
  assign n16386 = din[1];
  // bus_savestates:88
  assign n16387 = bus_adr == adri;
  // bus_savestates:88
  assign n16388 = n16387 ? n16386 : 1'b0;
  // bus_savestates:88
  assign n16390 = din[2];
  // bus_savestates:88
  assign n16391 = bus_adr == adri;
  // bus_savestates:88
  assign n16392 = n16391 ? n16390 : 1'b0;
  // bus_savestates:88
  assign n16394 = din[3];
  // bus_savestates:88
  assign n16395 = bus_adr == adri;
  // bus_savestates:88
  assign n16396 = n16395 ? n16394 : 1'b0;
  // bus_savestates:88
  assign n16398 = din[4];
  // bus_savestates:88
  assign n16399 = bus_adr == adri;
  // bus_savestates:88
  assign n16400 = n16399 ? n16398 : 1'b0;
  // bus_savestates:88
  assign n16402 = din[5];
  // bus_savestates:88
  assign n16403 = bus_adr == adri;
  // bus_savestates:88
  assign n16404 = n16403 ? n16402 : 1'b0;
  // bus_savestates:88
  assign n16406 = din[6];
  // bus_savestates:88
  assign n16407 = bus_adr == adri;
  // bus_savestates:88
  assign n16408 = n16407 ? n16406 : 1'b0;
  // bus_savestates:88
  assign n16410 = din[7];
  // bus_savestates:88
  assign n16411 = bus_adr == adri;
  // bus_savestates:88
  assign n16412 = n16411 ? n16410 : 1'b0;
  // bus_savestates:88
  assign n16414 = din[8];
  // bus_savestates:88
  assign n16415 = bus_adr == adri;
  // bus_savestates:88
  assign n16416 = n16415 ? n16414 : 1'b0;
  // bus_savestates:88
  assign n16418 = din[9];
  // bus_savestates:88
  assign n16419 = bus_adr == adri;
  // bus_savestates:88
  assign n16420 = n16419 ? n16418 : 1'b0;
  // bus_savestates:88
  assign n16422 = din[10];
  // bus_savestates:88
  assign n16423 = bus_adr == adri;
  // bus_savestates:88
  assign n16424 = n16423 ? n16422 : 1'b0;
  // bus_savestates:88
  assign n16426 = din[11];
  // bus_savestates:88
  assign n16427 = bus_adr == adri;
  // bus_savestates:88
  assign n16428 = n16427 ? n16426 : 1'b0;
  // bus_savestates:88
  assign n16430 = din[12];
  // bus_savestates:88
  assign n16431 = bus_adr == adri;
  // bus_savestates:88
  assign n16432 = n16431 ? n16430 : 1'b0;
  // bus_savestates:88
  assign n16434 = din[13];
  // bus_savestates:88
  assign n16435 = bus_adr == adri;
  // bus_savestates:88
  assign n16436 = n16435 ? n16434 : 1'b0;
  // bus_savestates:88
  assign n16438 = din[14];
  // bus_savestates:88
  assign n16439 = bus_adr == adri;
  // bus_savestates:88
  assign n16440 = n16439 ? n16438 : 1'b0;
  // bus_savestates:88
  assign n16442 = din[15];
  // bus_savestates:88
  assign n16443 = bus_adr == adri;
  // bus_savestates:88
  assign n16444 = n16443 ? n16442 : 1'b0;
  // bus_savestates:88
  assign n16446 = din[16];
  // bus_savestates:88
  assign n16447 = bus_adr == adri;
  // bus_savestates:88
  assign n16448 = n16447 ? n16446 : 1'b0;
  // bus_savestates:88
  assign n16450 = din[17];
  // bus_savestates:88
  assign n16451 = bus_adr == adri;
  // bus_savestates:88
  assign n16452 = n16451 ? n16450 : 1'b0;
  // bus_savestates:88
  assign n16454 = din[18];
  // bus_savestates:88
  assign n16455 = bus_adr == adri;
  // bus_savestates:88
  assign n16456 = n16455 ? n16454 : 1'b0;
  // bus_savestates:88
  assign n16458 = din[19];
  // bus_savestates:88
  assign n16459 = bus_adr == adri;
  // bus_savestates:88
  assign n16460 = n16459 ? n16458 : 1'b0;
  // bus_savestates:88
  assign n16462 = din[20];
  // bus_savestates:88
  assign n16463 = bus_adr == adri;
  // bus_savestates:88
  assign n16464 = n16463 ? n16462 : 1'b0;
  // bus_savestates:88
  assign n16466 = din[21];
  // bus_savestates:88
  assign n16467 = bus_adr == adri;
  // bus_savestates:88
  assign n16468 = n16467 ? n16466 : 1'b0;
  // bus_savestates:88
  assign n16470 = din[22];
  // bus_savestates:88
  assign n16471 = bus_adr == adri;
  // bus_savestates:88
  assign n16472 = n16471 ? n16470 : 1'b0;
  // bus_savestates:88
  assign n16474 = din[23];
  // bus_savestates:88
  assign n16475 = bus_adr == adri;
  // bus_savestates:88
  assign n16476 = n16475 ? n16474 : 1'b0;
  // bus_savestates:88
  assign n16478 = din[24];
  // bus_savestates:88
  assign n16479 = bus_adr == adri;
  // bus_savestates:88
  assign n16480 = n16479 ? n16478 : 1'b0;
  // bus_savestates:88
  assign n16482 = din[25];
  // bus_savestates:88
  assign n16483 = bus_adr == adri;
  // bus_savestates:88
  assign n16484 = n16483 ? n16482 : 1'b0;
  // bus_savestates:88
  assign n16486 = din[26];
  // bus_savestates:88
  assign n16487 = bus_adr == adri;
  // bus_savestates:88
  assign n16488 = n16487 ? n16486 : 1'b0;
  // bus_savestates:88
  assign n16490 = din[27];
  // bus_savestates:88
  assign n16491 = bus_adr == adri;
  // bus_savestates:88
  assign n16492 = n16491 ? n16490 : 1'b0;
  // bus_savestates:88
  assign n16494 = din[28];
  // bus_savestates:88
  assign n16495 = bus_adr == adri;
  // bus_savestates:88
  assign n16496 = n16495 ? n16494 : 1'b0;
  // bus_savestates:88
  assign n16498 = din[29];
  // bus_savestates:88
  assign n16499 = bus_adr == adri;
  // bus_savestates:88
  assign n16500 = n16499 ? n16498 : 1'b0;
  // bus_savestates:88
  assign n16502 = din[30];
  // bus_savestates:88
  assign n16503 = bus_adr == adri;
  // bus_savestates:88
  assign n16504 = n16503 ? n16502 : 1'b0;
  // bus_savestates:88
  assign n16506 = din[31];
  // bus_savestates:88
  assign n16507 = bus_adr == adri;
  // bus_savestates:88
  assign n16508 = n16507 ? n16506 : 1'b0;
  // bus_savestates:48
  assign n16542 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n16508, n16504, n16500, n16496, n16492, n16488, n16484, n16480, n16476, n16472, n16468, n16464, n16460, n16456, n16452, n16448, n16444, n16440, n16436, n16432, n16428, n16424, n16420, n16416, n16412, n16408, n16404, n16400, n16396, n16392, n16388, n16384};
  // bus_savestates:66
  always @(posedge clk)
    n16543 <= n16379;
  initial
    n16543 = 32'b00000101000000001111111111111111;
endmodule

module lynx_ereg_ss_0_8fc946b514
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [55:0] din,
   output [55:0] dout);
  wire [55:0] dout_buffer;
  wire [6:0] adri;
  wire n14880;
  wire n14881;
  wire n14882;
  wire n14883;
  wire n14884;
  wire n14885;
  wire n14886;
  wire n14887;
  wire n14888;
  wire n14889;
  wire n14890;
  wire n14891;
  wire n14892;
  wire n14893;
  wire n14894;
  wire n14895;
  wire n14896;
  wire n14897;
  wire n14898;
  wire n14899;
  wire n14900;
  wire n14901;
  wire n14902;
  wire n14903;
  wire n14904;
  wire n14905;
  wire n14906;
  wire n14907;
  wire n14908;
  wire n14909;
  wire n14910;
  wire n14911;
  wire n14912;
  wire n14913;
  wire n14914;
  wire n14915;
  wire n14916;
  wire n14917;
  wire n14918;
  wire n14919;
  wire n14920;
  wire n14921;
  wire n14922;
  wire n14923;
  wire n14924;
  wire n14925;
  wire n14926;
  wire n14927;
  wire n14928;
  wire n14929;
  wire n14930;
  wire n14931;
  wire n14932;
  wire n14933;
  wire n14934;
  wire n14935;
  wire n14936;
  wire n14937;
  wire [55:0] n14938;
  wire [55:0] n14939;
  wire [55:0] n14941;
  wire n14944;
  wire n14945;
  wire n14946;
  wire n14948;
  wire n14949;
  wire n14950;
  wire n14952;
  wire n14953;
  wire n14954;
  wire n14956;
  wire n14957;
  wire n14958;
  wire n14960;
  wire n14961;
  wire n14962;
  wire n14964;
  wire n14965;
  wire n14966;
  wire n14968;
  wire n14969;
  wire n14970;
  wire n14972;
  wire n14973;
  wire n14974;
  wire n14976;
  wire n14977;
  wire n14978;
  wire n14980;
  wire n14981;
  wire n14982;
  wire n14984;
  wire n14985;
  wire n14986;
  wire n14988;
  wire n14989;
  wire n14990;
  wire n14992;
  wire n14993;
  wire n14994;
  wire n14996;
  wire n14997;
  wire n14998;
  wire n15000;
  wire n15001;
  wire n15002;
  wire n15004;
  wire n15005;
  wire n15006;
  wire n15008;
  wire n15009;
  wire n15010;
  wire n15012;
  wire n15013;
  wire n15014;
  wire n15016;
  wire n15017;
  wire n15018;
  wire n15020;
  wire n15021;
  wire n15022;
  wire n15024;
  wire n15025;
  wire n15026;
  wire n15028;
  wire n15029;
  wire n15030;
  wire n15032;
  wire n15033;
  wire n15034;
  wire n15036;
  wire n15037;
  wire n15038;
  wire n15040;
  wire n15041;
  wire n15042;
  wire n15044;
  wire n15045;
  wire n15046;
  wire n15048;
  wire n15049;
  wire n15050;
  wire n15052;
  wire n15053;
  wire n15054;
  wire n15056;
  wire n15057;
  wire n15058;
  wire n15060;
  wire n15061;
  wire n15062;
  wire n15064;
  wire n15065;
  wire n15066;
  wire n15068;
  wire n15069;
  wire n15070;
  wire n15072;
  wire n15073;
  wire n15074;
  wire n15076;
  wire n15077;
  wire n15078;
  wire n15080;
  wire n15081;
  wire n15082;
  wire n15084;
  wire n15085;
  wire n15086;
  wire n15088;
  wire n15089;
  wire n15090;
  wire n15092;
  wire n15093;
  wire n15094;
  wire n15096;
  wire n15097;
  wire n15098;
  wire n15100;
  wire n15101;
  wire n15102;
  wire n15104;
  wire n15105;
  wire n15106;
  wire n15108;
  wire n15109;
  wire n15110;
  wire n15112;
  wire n15113;
  wire n15114;
  wire n15116;
  wire n15117;
  wire n15118;
  wire n15120;
  wire n15121;
  wire n15122;
  wire n15124;
  wire n15125;
  wire n15126;
  wire n15128;
  wire n15129;
  wire n15130;
  wire n15132;
  wire n15133;
  wire n15134;
  wire n15136;
  wire n15137;
  wire n15138;
  wire n15140;
  wire n15141;
  wire n15142;
  wire n15144;
  wire n15145;
  wire n15146;
  wire n15148;
  wire n15149;
  wire n15150;
  wire n15152;
  wire n15153;
  wire n15154;
  wire n15156;
  wire n15157;
  wire n15158;
  wire n15160;
  wire n15161;
  wire n15162;
  wire n15164;
  wire n15165;
  wire n15166;
  wire [63:0] n15176;
  reg [55:0] n15177;
  assign bus_dout = n15176; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n15177;
  // bus_savestates:58
  assign adri = 7'b0000100;
  // bus_savestates:74
  assign n14880 = bus_adr == adri;
  // bus_savestates:74
  assign n14881 = bus_wren & n14880;
  // bus_savestates:76
  assign n14882 = bus_din[0];
  // bus_savestates:76
  assign n14883 = bus_din[1];
  // bus_savestates:76
  assign n14884 = bus_din[2];
  // bus_savestates:76
  assign n14885 = bus_din[3];
  // bus_savestates:76
  assign n14886 = bus_din[4];
  // bus_savestates:76
  assign n14887 = bus_din[5];
  // bus_savestates:76
  assign n14888 = bus_din[6];
  // bus_savestates:76
  assign n14889 = bus_din[7];
  // bus_savestates:76
  assign n14890 = bus_din[8];
  // bus_savestates:76
  assign n14891 = bus_din[9];
  // bus_savestates:76
  assign n14892 = bus_din[10];
  // bus_savestates:76
  assign n14893 = bus_din[11];
  // bus_savestates:76
  assign n14894 = bus_din[12];
  // bus_savestates:76
  assign n14895 = bus_din[13];
  // bus_savestates:76
  assign n14896 = bus_din[14];
  // bus_savestates:76
  assign n14897 = bus_din[15];
  // bus_savestates:76
  assign n14898 = bus_din[16];
  // bus_savestates:76
  assign n14899 = bus_din[17];
  // bus_savestates:76
  assign n14900 = bus_din[18];
  // bus_savestates:76
  assign n14901 = bus_din[19];
  // bus_savestates:76
  assign n14902 = bus_din[20];
  // bus_savestates:76
  assign n14903 = bus_din[21];
  // bus_savestates:76
  assign n14904 = bus_din[22];
  // bus_savestates:76
  assign n14905 = bus_din[23];
  // bus_savestates:76
  assign n14906 = bus_din[24];
  // bus_savestates:76
  assign n14907 = bus_din[25];
  // bus_savestates:76
  assign n14908 = bus_din[26];
  // bus_savestates:76
  assign n14909 = bus_din[27];
  // bus_savestates:76
  assign n14910 = bus_din[28];
  // bus_savestates:76
  assign n14911 = bus_din[29];
  // bus_savestates:76
  assign n14912 = bus_din[30];
  // bus_savestates:76
  assign n14913 = bus_din[31];
  // bus_savestates:76
  assign n14914 = bus_din[32];
  // bus_savestates:76
  assign n14915 = bus_din[33];
  // bus_savestates:76
  assign n14916 = bus_din[34];
  // bus_savestates:76
  assign n14917 = bus_din[35];
  // bus_savestates:76
  assign n14918 = bus_din[36];
  // bus_savestates:76
  assign n14919 = bus_din[37];
  // bus_savestates:76
  assign n14920 = bus_din[38];
  // bus_savestates:76
  assign n14921 = bus_din[39];
  // bus_savestates:76
  assign n14922 = bus_din[40];
  // bus_savestates:76
  assign n14923 = bus_din[41];
  // bus_savestates:76
  assign n14924 = bus_din[42];
  // bus_savestates:76
  assign n14925 = bus_din[43];
  // bus_savestates:76
  assign n14926 = bus_din[44];
  // bus_savestates:76
  assign n14927 = bus_din[45];
  // bus_savestates:76
  assign n14928 = bus_din[46];
  // bus_savestates:76
  assign n14929 = bus_din[47];
  // bus_savestates:76
  assign n14930 = bus_din[48];
  // bus_savestates:76
  assign n14931 = bus_din[49];
  // bus_savestates:76
  assign n14932 = bus_din[50];
  // bus_savestates:76
  assign n14933 = bus_din[51];
  // bus_savestates:76
  assign n14934 = bus_din[52];
  // bus_savestates:76
  assign n14935 = bus_din[53];
  // bus_savestates:76
  assign n14936 = bus_din[54];
  // bus_savestates:76
  assign n14937 = bus_din[55];
  // bus_savestates:74
  assign n14938 = {n14937, n14936, n14935, n14934, n14933, n14932, n14931, n14930, n14929, n14928, n14927, n14926, n14925, n14924, n14923, n14922, n14921, n14920, n14919, n14918, n14917, n14916, n14915, n14914, n14913, n14912, n14911, n14910, n14909, n14908, n14907, n14906, n14905, n14904, n14903, n14902, n14901, n14900, n14899, n14898, n14897, n14896, n14895, n14894, n14893, n14892, n14891, n14890, n14889, n14888, n14887, n14886, n14885, n14884, n14883, n14882};
  // bus_savestates:74
  assign n14939 = n14881 ? n14938 : dout_buffer;
  // bus_savestates:68
  assign n14941 = bus_rst ? 56'b00000000000000000000000000000000000000000000000000000000 : n14939;
  // bus_savestates:88
  assign n14944 = din[0];
  // bus_savestates:88
  assign n14945 = bus_adr == adri;
  // bus_savestates:88
  assign n14946 = n14945 ? n14944 : 1'b0;
  // bus_savestates:88
  assign n14948 = din[1];
  // bus_savestates:88
  assign n14949 = bus_adr == adri;
  // bus_savestates:88
  assign n14950 = n14949 ? n14948 : 1'b0;
  // bus_savestates:88
  assign n14952 = din[2];
  // bus_savestates:88
  assign n14953 = bus_adr == adri;
  // bus_savestates:88
  assign n14954 = n14953 ? n14952 : 1'b0;
  // bus_savestates:88
  assign n14956 = din[3];
  // bus_savestates:88
  assign n14957 = bus_adr == adri;
  // bus_savestates:88
  assign n14958 = n14957 ? n14956 : 1'b0;
  // bus_savestates:88
  assign n14960 = din[4];
  // bus_savestates:88
  assign n14961 = bus_adr == adri;
  // bus_savestates:88
  assign n14962 = n14961 ? n14960 : 1'b0;
  // bus_savestates:88
  assign n14964 = din[5];
  // bus_savestates:88
  assign n14965 = bus_adr == adri;
  // bus_savestates:88
  assign n14966 = n14965 ? n14964 : 1'b0;
  // bus_savestates:88
  assign n14968 = din[6];
  // bus_savestates:88
  assign n14969 = bus_adr == adri;
  // bus_savestates:88
  assign n14970 = n14969 ? n14968 : 1'b0;
  // bus_savestates:88
  assign n14972 = din[7];
  // bus_savestates:88
  assign n14973 = bus_adr == adri;
  // bus_savestates:88
  assign n14974 = n14973 ? n14972 : 1'b0;
  // bus_savestates:88
  assign n14976 = din[8];
  // bus_savestates:88
  assign n14977 = bus_adr == adri;
  // bus_savestates:88
  assign n14978 = n14977 ? n14976 : 1'b0;
  // bus_savestates:88
  assign n14980 = din[9];
  // bus_savestates:88
  assign n14981 = bus_adr == adri;
  // bus_savestates:88
  assign n14982 = n14981 ? n14980 : 1'b0;
  // bus_savestates:88
  assign n14984 = din[10];
  // bus_savestates:88
  assign n14985 = bus_adr == adri;
  // bus_savestates:88
  assign n14986 = n14985 ? n14984 : 1'b0;
  // bus_savestates:88
  assign n14988 = din[11];
  // bus_savestates:88
  assign n14989 = bus_adr == adri;
  // bus_savestates:88
  assign n14990 = n14989 ? n14988 : 1'b0;
  // bus_savestates:88
  assign n14992 = din[12];
  // bus_savestates:88
  assign n14993 = bus_adr == adri;
  // bus_savestates:88
  assign n14994 = n14993 ? n14992 : 1'b0;
  // bus_savestates:88
  assign n14996 = din[13];
  // bus_savestates:88
  assign n14997 = bus_adr == adri;
  // bus_savestates:88
  assign n14998 = n14997 ? n14996 : 1'b0;
  // bus_savestates:88
  assign n15000 = din[14];
  // bus_savestates:88
  assign n15001 = bus_adr == adri;
  // bus_savestates:88
  assign n15002 = n15001 ? n15000 : 1'b0;
  // bus_savestates:88
  assign n15004 = din[15];
  // bus_savestates:88
  assign n15005 = bus_adr == adri;
  // bus_savestates:88
  assign n15006 = n15005 ? n15004 : 1'b0;
  // bus_savestates:88
  assign n15008 = din[16];
  // bus_savestates:88
  assign n15009 = bus_adr == adri;
  // bus_savestates:88
  assign n15010 = n15009 ? n15008 : 1'b0;
  // bus_savestates:88
  assign n15012 = din[17];
  // bus_savestates:88
  assign n15013 = bus_adr == adri;
  // bus_savestates:88
  assign n15014 = n15013 ? n15012 : 1'b0;
  // bus_savestates:88
  assign n15016 = din[18];
  // bus_savestates:88
  assign n15017 = bus_adr == adri;
  // bus_savestates:88
  assign n15018 = n15017 ? n15016 : 1'b0;
  // bus_savestates:88
  assign n15020 = din[19];
  // bus_savestates:88
  assign n15021 = bus_adr == adri;
  // bus_savestates:88
  assign n15022 = n15021 ? n15020 : 1'b0;
  // bus_savestates:88
  assign n15024 = din[20];
  // bus_savestates:88
  assign n15025 = bus_adr == adri;
  // bus_savestates:88
  assign n15026 = n15025 ? n15024 : 1'b0;
  // bus_savestates:88
  assign n15028 = din[21];
  // bus_savestates:88
  assign n15029 = bus_adr == adri;
  // bus_savestates:88
  assign n15030 = n15029 ? n15028 : 1'b0;
  // bus_savestates:88
  assign n15032 = din[22];
  // bus_savestates:88
  assign n15033 = bus_adr == adri;
  // bus_savestates:88
  assign n15034 = n15033 ? n15032 : 1'b0;
  // bus_savestates:88
  assign n15036 = din[23];
  // bus_savestates:88
  assign n15037 = bus_adr == adri;
  // bus_savestates:88
  assign n15038 = n15037 ? n15036 : 1'b0;
  // bus_savestates:88
  assign n15040 = din[24];
  // bus_savestates:88
  assign n15041 = bus_adr == adri;
  // bus_savestates:88
  assign n15042 = n15041 ? n15040 : 1'b0;
  // bus_savestates:88
  assign n15044 = din[25];
  // bus_savestates:88
  assign n15045 = bus_adr == adri;
  // bus_savestates:88
  assign n15046 = n15045 ? n15044 : 1'b0;
  // bus_savestates:88
  assign n15048 = din[26];
  // bus_savestates:88
  assign n15049 = bus_adr == adri;
  // bus_savestates:88
  assign n15050 = n15049 ? n15048 : 1'b0;
  // bus_savestates:88
  assign n15052 = din[27];
  // bus_savestates:88
  assign n15053 = bus_adr == adri;
  // bus_savestates:88
  assign n15054 = n15053 ? n15052 : 1'b0;
  // bus_savestates:88
  assign n15056 = din[28];
  // bus_savestates:88
  assign n15057 = bus_adr == adri;
  // bus_savestates:88
  assign n15058 = n15057 ? n15056 : 1'b0;
  // bus_savestates:88
  assign n15060 = din[29];
  // bus_savestates:88
  assign n15061 = bus_adr == adri;
  // bus_savestates:88
  assign n15062 = n15061 ? n15060 : 1'b0;
  // bus_savestates:88
  assign n15064 = din[30];
  // bus_savestates:88
  assign n15065 = bus_adr == adri;
  // bus_savestates:88
  assign n15066 = n15065 ? n15064 : 1'b0;
  // bus_savestates:88
  assign n15068 = din[31];
  // bus_savestates:88
  assign n15069 = bus_adr == adri;
  // bus_savestates:88
  assign n15070 = n15069 ? n15068 : 1'b0;
  // bus_savestates:88
  assign n15072 = din[32];
  // bus_savestates:88
  assign n15073 = bus_adr == adri;
  // bus_savestates:88
  assign n15074 = n15073 ? n15072 : 1'b0;
  // bus_savestates:88
  assign n15076 = din[33];
  // bus_savestates:88
  assign n15077 = bus_adr == adri;
  // bus_savestates:88
  assign n15078 = n15077 ? n15076 : 1'b0;
  // bus_savestates:88
  assign n15080 = din[34];
  // bus_savestates:88
  assign n15081 = bus_adr == adri;
  // bus_savestates:88
  assign n15082 = n15081 ? n15080 : 1'b0;
  // bus_savestates:88
  assign n15084 = din[35];
  // bus_savestates:88
  assign n15085 = bus_adr == adri;
  // bus_savestates:88
  assign n15086 = n15085 ? n15084 : 1'b0;
  // bus_savestates:88
  assign n15088 = din[36];
  // bus_savestates:88
  assign n15089 = bus_adr == adri;
  // bus_savestates:88
  assign n15090 = n15089 ? n15088 : 1'b0;
  // bus_savestates:88
  assign n15092 = din[37];
  // bus_savestates:88
  assign n15093 = bus_adr == adri;
  // bus_savestates:88
  assign n15094 = n15093 ? n15092 : 1'b0;
  // bus_savestates:88
  assign n15096 = din[38];
  // bus_savestates:88
  assign n15097 = bus_adr == adri;
  // bus_savestates:88
  assign n15098 = n15097 ? n15096 : 1'b0;
  // bus_savestates:88
  assign n15100 = din[39];
  // bus_savestates:88
  assign n15101 = bus_adr == adri;
  // bus_savestates:88
  assign n15102 = n15101 ? n15100 : 1'b0;
  // bus_savestates:88
  assign n15104 = din[40];
  // bus_savestates:88
  assign n15105 = bus_adr == adri;
  // bus_savestates:88
  assign n15106 = n15105 ? n15104 : 1'b0;
  // bus_savestates:88
  assign n15108 = din[41];
  // bus_savestates:88
  assign n15109 = bus_adr == adri;
  // bus_savestates:88
  assign n15110 = n15109 ? n15108 : 1'b0;
  // bus_savestates:88
  assign n15112 = din[42];
  // bus_savestates:88
  assign n15113 = bus_adr == adri;
  // bus_savestates:88
  assign n15114 = n15113 ? n15112 : 1'b0;
  // bus_savestates:88
  assign n15116 = din[43];
  // bus_savestates:88
  assign n15117 = bus_adr == adri;
  // bus_savestates:88
  assign n15118 = n15117 ? n15116 : 1'b0;
  // bus_savestates:88
  assign n15120 = din[44];
  // bus_savestates:88
  assign n15121 = bus_adr == adri;
  // bus_savestates:88
  assign n15122 = n15121 ? n15120 : 1'b0;
  // bus_savestates:88
  assign n15124 = din[45];
  // bus_savestates:88
  assign n15125 = bus_adr == adri;
  // bus_savestates:88
  assign n15126 = n15125 ? n15124 : 1'b0;
  // bus_savestates:88
  assign n15128 = din[46];
  // bus_savestates:88
  assign n15129 = bus_adr == adri;
  // bus_savestates:88
  assign n15130 = n15129 ? n15128 : 1'b0;
  // bus_savestates:88
  assign n15132 = din[47];
  // bus_savestates:88
  assign n15133 = bus_adr == adri;
  // bus_savestates:88
  assign n15134 = n15133 ? n15132 : 1'b0;
  // bus_savestates:88
  assign n15136 = din[48];
  // bus_savestates:88
  assign n15137 = bus_adr == adri;
  // bus_savestates:88
  assign n15138 = n15137 ? n15136 : 1'b0;
  // bus_savestates:88
  assign n15140 = din[49];
  // bus_savestates:88
  assign n15141 = bus_adr == adri;
  // bus_savestates:88
  assign n15142 = n15141 ? n15140 : 1'b0;
  // bus_savestates:88
  assign n15144 = din[50];
  // bus_savestates:88
  assign n15145 = bus_adr == adri;
  // bus_savestates:88
  assign n15146 = n15145 ? n15144 : 1'b0;
  // bus_savestates:88
  assign n15148 = din[51];
  // bus_savestates:88
  assign n15149 = bus_adr == adri;
  // bus_savestates:88
  assign n15150 = n15149 ? n15148 : 1'b0;
  // bus_savestates:88
  assign n15152 = din[52];
  // bus_savestates:88
  assign n15153 = bus_adr == adri;
  // bus_savestates:88
  assign n15154 = n15153 ? n15152 : 1'b0;
  // bus_savestates:88
  assign n15156 = din[53];
  // bus_savestates:88
  assign n15157 = bus_adr == adri;
  // bus_savestates:88
  assign n15158 = n15157 ? n15156 : 1'b0;
  // bus_savestates:88
  assign n15160 = din[54];
  // bus_savestates:88
  assign n15161 = bus_adr == adri;
  // bus_savestates:88
  assign n15162 = n15161 ? n15160 : 1'b0;
  // bus_savestates:88
  assign n15164 = din[55];
  // bus_savestates:88
  assign n15165 = bus_adr == adri;
  // bus_savestates:88
  assign n15166 = n15165 ? n15164 : 1'b0;
  // bus_savestates:48
  assign n15176 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n15166, n15162, n15158, n15154, n15150, n15146, n15142, n15138, n15134, n15130, n15126, n15122, n15118, n15114, n15110, n15106, n15102, n15098, n15094, n15090, n15086, n15082, n15078, n15074, n15070, n15066, n15062, n15058, n15054, n15050, n15046, n15042, n15038, n15034, n15030, n15026, n15022, n15018, n15014, n15010, n15006, n15002, n14998, n14994, n14990, n14986, n14982, n14978, n14974, n14970, n14966, n14962, n14958, n14954, n14950, n14946};
  // bus_savestates:66
  always @(posedge clk)
    n15177 <= n14941;
  initial
    n15177 = 56'b00000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_0_a82cacfc2c
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [63:0] din,
   output [63:0] dout);
  wire [63:0] dout_buffer;
  wire [6:0] adri;
  wire n14542;
  wire n14543;
  wire n14544;
  wire n14545;
  wire n14546;
  wire n14547;
  wire n14548;
  wire n14549;
  wire n14550;
  wire n14551;
  wire n14552;
  wire n14553;
  wire n14554;
  wire n14555;
  wire n14556;
  wire n14557;
  wire n14558;
  wire n14559;
  wire n14560;
  wire n14561;
  wire n14562;
  wire n14563;
  wire n14564;
  wire n14565;
  wire n14566;
  wire n14567;
  wire n14568;
  wire n14569;
  wire n14570;
  wire n14571;
  wire n14572;
  wire n14573;
  wire n14574;
  wire n14575;
  wire n14576;
  wire n14577;
  wire n14578;
  wire n14579;
  wire n14580;
  wire n14581;
  wire n14582;
  wire n14583;
  wire n14584;
  wire n14585;
  wire n14586;
  wire n14587;
  wire n14588;
  wire n14589;
  wire n14590;
  wire n14591;
  wire n14592;
  wire n14593;
  wire n14594;
  wire n14595;
  wire n14596;
  wire n14597;
  wire n14598;
  wire n14599;
  wire n14600;
  wire n14601;
  wire n14602;
  wire n14603;
  wire n14604;
  wire n14605;
  wire n14606;
  wire n14607;
  wire [63:0] n14608;
  wire [63:0] n14609;
  wire [63:0] n14611;
  wire n14614;
  wire n14615;
  wire n14616;
  wire n14618;
  wire n14619;
  wire n14620;
  wire n14622;
  wire n14623;
  wire n14624;
  wire n14626;
  wire n14627;
  wire n14628;
  wire n14630;
  wire n14631;
  wire n14632;
  wire n14634;
  wire n14635;
  wire n14636;
  wire n14638;
  wire n14639;
  wire n14640;
  wire n14642;
  wire n14643;
  wire n14644;
  wire n14646;
  wire n14647;
  wire n14648;
  wire n14650;
  wire n14651;
  wire n14652;
  wire n14654;
  wire n14655;
  wire n14656;
  wire n14658;
  wire n14659;
  wire n14660;
  wire n14662;
  wire n14663;
  wire n14664;
  wire n14666;
  wire n14667;
  wire n14668;
  wire n14670;
  wire n14671;
  wire n14672;
  wire n14674;
  wire n14675;
  wire n14676;
  wire n14678;
  wire n14679;
  wire n14680;
  wire n14682;
  wire n14683;
  wire n14684;
  wire n14686;
  wire n14687;
  wire n14688;
  wire n14690;
  wire n14691;
  wire n14692;
  wire n14694;
  wire n14695;
  wire n14696;
  wire n14698;
  wire n14699;
  wire n14700;
  wire n14702;
  wire n14703;
  wire n14704;
  wire n14706;
  wire n14707;
  wire n14708;
  wire n14710;
  wire n14711;
  wire n14712;
  wire n14714;
  wire n14715;
  wire n14716;
  wire n14718;
  wire n14719;
  wire n14720;
  wire n14722;
  wire n14723;
  wire n14724;
  wire n14726;
  wire n14727;
  wire n14728;
  wire n14730;
  wire n14731;
  wire n14732;
  wire n14734;
  wire n14735;
  wire n14736;
  wire n14738;
  wire n14739;
  wire n14740;
  wire n14742;
  wire n14743;
  wire n14744;
  wire n14746;
  wire n14747;
  wire n14748;
  wire n14750;
  wire n14751;
  wire n14752;
  wire n14754;
  wire n14755;
  wire n14756;
  wire n14758;
  wire n14759;
  wire n14760;
  wire n14762;
  wire n14763;
  wire n14764;
  wire n14766;
  wire n14767;
  wire n14768;
  wire n14770;
  wire n14771;
  wire n14772;
  wire n14774;
  wire n14775;
  wire n14776;
  wire n14778;
  wire n14779;
  wire n14780;
  wire n14782;
  wire n14783;
  wire n14784;
  wire n14786;
  wire n14787;
  wire n14788;
  wire n14790;
  wire n14791;
  wire n14792;
  wire n14794;
  wire n14795;
  wire n14796;
  wire n14798;
  wire n14799;
  wire n14800;
  wire n14802;
  wire n14803;
  wire n14804;
  wire n14806;
  wire n14807;
  wire n14808;
  wire n14810;
  wire n14811;
  wire n14812;
  wire n14814;
  wire n14815;
  wire n14816;
  wire n14818;
  wire n14819;
  wire n14820;
  wire n14822;
  wire n14823;
  wire n14824;
  wire n14826;
  wire n14827;
  wire n14828;
  wire n14830;
  wire n14831;
  wire n14832;
  wire n14834;
  wire n14835;
  wire n14836;
  wire n14838;
  wire n14839;
  wire n14840;
  wire n14842;
  wire n14843;
  wire n14844;
  wire n14846;
  wire n14847;
  wire n14848;
  wire n14850;
  wire n14851;
  wire n14852;
  wire n14854;
  wire n14855;
  wire n14856;
  wire n14858;
  wire n14859;
  wire n14860;
  wire n14862;
  wire n14863;
  wire n14864;
  wire n14866;
  wire n14867;
  wire n14868;
  wire [63:0] n14870;
  reg [63:0] n14871;
  assign bus_dout = n14870; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n14871;
  // bus_savestates:58
  assign adri = 7'b0000011;
  // bus_savestates:74
  assign n14542 = bus_adr == adri;
  // bus_savestates:74
  assign n14543 = bus_wren & n14542;
  // bus_savestates:76
  assign n14544 = bus_din[0];
  // bus_savestates:76
  assign n14545 = bus_din[1];
  // bus_savestates:76
  assign n14546 = bus_din[2];
  // bus_savestates:76
  assign n14547 = bus_din[3];
  // bus_savestates:76
  assign n14548 = bus_din[4];
  // bus_savestates:76
  assign n14549 = bus_din[5];
  // bus_savestates:76
  assign n14550 = bus_din[6];
  // bus_savestates:76
  assign n14551 = bus_din[7];
  // bus_savestates:76
  assign n14552 = bus_din[8];
  // bus_savestates:76
  assign n14553 = bus_din[9];
  // bus_savestates:76
  assign n14554 = bus_din[10];
  // bus_savestates:76
  assign n14555 = bus_din[11];
  // bus_savestates:76
  assign n14556 = bus_din[12];
  // bus_savestates:76
  assign n14557 = bus_din[13];
  // bus_savestates:76
  assign n14558 = bus_din[14];
  // bus_savestates:76
  assign n14559 = bus_din[15];
  // bus_savestates:76
  assign n14560 = bus_din[16];
  // bus_savestates:76
  assign n14561 = bus_din[17];
  // bus_savestates:76
  assign n14562 = bus_din[18];
  // bus_savestates:76
  assign n14563 = bus_din[19];
  // bus_savestates:76
  assign n14564 = bus_din[20];
  // bus_savestates:76
  assign n14565 = bus_din[21];
  // bus_savestates:76
  assign n14566 = bus_din[22];
  // bus_savestates:76
  assign n14567 = bus_din[23];
  // bus_savestates:76
  assign n14568 = bus_din[24];
  // bus_savestates:76
  assign n14569 = bus_din[25];
  // bus_savestates:76
  assign n14570 = bus_din[26];
  // bus_savestates:76
  assign n14571 = bus_din[27];
  // bus_savestates:76
  assign n14572 = bus_din[28];
  // bus_savestates:76
  assign n14573 = bus_din[29];
  // bus_savestates:76
  assign n14574 = bus_din[30];
  // bus_savestates:76
  assign n14575 = bus_din[31];
  // bus_savestates:76
  assign n14576 = bus_din[32];
  // bus_savestates:76
  assign n14577 = bus_din[33];
  // bus_savestates:76
  assign n14578 = bus_din[34];
  // bus_savestates:76
  assign n14579 = bus_din[35];
  // bus_savestates:76
  assign n14580 = bus_din[36];
  // bus_savestates:76
  assign n14581 = bus_din[37];
  // bus_savestates:76
  assign n14582 = bus_din[38];
  // bus_savestates:76
  assign n14583 = bus_din[39];
  // bus_savestates:76
  assign n14584 = bus_din[40];
  // bus_savestates:76
  assign n14585 = bus_din[41];
  // bus_savestates:76
  assign n14586 = bus_din[42];
  // bus_savestates:76
  assign n14587 = bus_din[43];
  // bus_savestates:76
  assign n14588 = bus_din[44];
  // bus_savestates:76
  assign n14589 = bus_din[45];
  // bus_savestates:76
  assign n14590 = bus_din[46];
  // bus_savestates:76
  assign n14591 = bus_din[47];
  // bus_savestates:76
  assign n14592 = bus_din[48];
  // bus_savestates:76
  assign n14593 = bus_din[49];
  // bus_savestates:76
  assign n14594 = bus_din[50];
  // bus_savestates:76
  assign n14595 = bus_din[51];
  // bus_savestates:76
  assign n14596 = bus_din[52];
  // bus_savestates:76
  assign n14597 = bus_din[53];
  // bus_savestates:76
  assign n14598 = bus_din[54];
  // bus_savestates:76
  assign n14599 = bus_din[55];
  // bus_savestates:76
  assign n14600 = bus_din[56];
  // bus_savestates:76
  assign n14601 = bus_din[57];
  // bus_savestates:76
  assign n14602 = bus_din[58];
  // bus_savestates:76
  assign n14603 = bus_din[59];
  // bus_savestates:76
  assign n14604 = bus_din[60];
  // bus_savestates:76
  assign n14605 = bus_din[61];
  // bus_savestates:76
  assign n14606 = bus_din[62];
  // bus_savestates:76
  assign n14607 = bus_din[63];
  // bus_savestates:74
  assign n14608 = {n14607, n14606, n14605, n14604, n14603, n14602, n14601, n14600, n14599, n14598, n14597, n14596, n14595, n14594, n14593, n14592, n14591, n14590, n14589, n14588, n14587, n14586, n14585, n14584, n14583, n14582, n14581, n14580, n14579, n14578, n14577, n14576, n14575, n14574, n14573, n14572, n14571, n14570, n14569, n14568, n14567, n14566, n14565, n14564, n14563, n14562, n14561, n14560, n14559, n14558, n14557, n14556, n14555, n14554, n14553, n14552, n14551, n14550, n14549, n14548, n14547, n14546, n14545, n14544};
  // bus_savestates:74
  assign n14609 = n14543 ? n14608 : dout_buffer;
  // bus_savestates:68
  assign n14611 = bus_rst ? 64'b0000000000000000000000000000000000000000000000000000000000000000 : n14609;
  // bus_savestates:88
  assign n14614 = din[0];
  // bus_savestates:88
  assign n14615 = bus_adr == adri;
  // bus_savestates:88
  assign n14616 = n14615 ? n14614 : 1'b0;
  // bus_savestates:88
  assign n14618 = din[1];
  // bus_savestates:88
  assign n14619 = bus_adr == adri;
  // bus_savestates:88
  assign n14620 = n14619 ? n14618 : 1'b0;
  // bus_savestates:88
  assign n14622 = din[2];
  // bus_savestates:88
  assign n14623 = bus_adr == adri;
  // bus_savestates:88
  assign n14624 = n14623 ? n14622 : 1'b0;
  // bus_savestates:88
  assign n14626 = din[3];
  // bus_savestates:88
  assign n14627 = bus_adr == adri;
  // bus_savestates:88
  assign n14628 = n14627 ? n14626 : 1'b0;
  // bus_savestates:88
  assign n14630 = din[4];
  // bus_savestates:88
  assign n14631 = bus_adr == adri;
  // bus_savestates:88
  assign n14632 = n14631 ? n14630 : 1'b0;
  // bus_savestates:88
  assign n14634 = din[5];
  // bus_savestates:88
  assign n14635 = bus_adr == adri;
  // bus_savestates:88
  assign n14636 = n14635 ? n14634 : 1'b0;
  // bus_savestates:88
  assign n14638 = din[6];
  // bus_savestates:88
  assign n14639 = bus_adr == adri;
  // bus_savestates:88
  assign n14640 = n14639 ? n14638 : 1'b0;
  // bus_savestates:88
  assign n14642 = din[7];
  // bus_savestates:88
  assign n14643 = bus_adr == adri;
  // bus_savestates:88
  assign n14644 = n14643 ? n14642 : 1'b0;
  // bus_savestates:88
  assign n14646 = din[8];
  // bus_savestates:88
  assign n14647 = bus_adr == adri;
  // bus_savestates:88
  assign n14648 = n14647 ? n14646 : 1'b0;
  // bus_savestates:88
  assign n14650 = din[9];
  // bus_savestates:88
  assign n14651 = bus_adr == adri;
  // bus_savestates:88
  assign n14652 = n14651 ? n14650 : 1'b0;
  // bus_savestates:88
  assign n14654 = din[10];
  // bus_savestates:88
  assign n14655 = bus_adr == adri;
  // bus_savestates:88
  assign n14656 = n14655 ? n14654 : 1'b0;
  // bus_savestates:88
  assign n14658 = din[11];
  // bus_savestates:88
  assign n14659 = bus_adr == adri;
  // bus_savestates:88
  assign n14660 = n14659 ? n14658 : 1'b0;
  // bus_savestates:88
  assign n14662 = din[12];
  // bus_savestates:88
  assign n14663 = bus_adr == adri;
  // bus_savestates:88
  assign n14664 = n14663 ? n14662 : 1'b0;
  // bus_savestates:88
  assign n14666 = din[13];
  // bus_savestates:88
  assign n14667 = bus_adr == adri;
  // bus_savestates:88
  assign n14668 = n14667 ? n14666 : 1'b0;
  // bus_savestates:88
  assign n14670 = din[14];
  // bus_savestates:88
  assign n14671 = bus_adr == adri;
  // bus_savestates:88
  assign n14672 = n14671 ? n14670 : 1'b0;
  // bus_savestates:88
  assign n14674 = din[15];
  // bus_savestates:88
  assign n14675 = bus_adr == adri;
  // bus_savestates:88
  assign n14676 = n14675 ? n14674 : 1'b0;
  // bus_savestates:88
  assign n14678 = din[16];
  // bus_savestates:88
  assign n14679 = bus_adr == adri;
  // bus_savestates:88
  assign n14680 = n14679 ? n14678 : 1'b0;
  // bus_savestates:88
  assign n14682 = din[17];
  // bus_savestates:88
  assign n14683 = bus_adr == adri;
  // bus_savestates:88
  assign n14684 = n14683 ? n14682 : 1'b0;
  // bus_savestates:88
  assign n14686 = din[18];
  // bus_savestates:88
  assign n14687 = bus_adr == adri;
  // bus_savestates:88
  assign n14688 = n14687 ? n14686 : 1'b0;
  // bus_savestates:88
  assign n14690 = din[19];
  // bus_savestates:88
  assign n14691 = bus_adr == adri;
  // bus_savestates:88
  assign n14692 = n14691 ? n14690 : 1'b0;
  // bus_savestates:88
  assign n14694 = din[20];
  // bus_savestates:88
  assign n14695 = bus_adr == adri;
  // bus_savestates:88
  assign n14696 = n14695 ? n14694 : 1'b0;
  // bus_savestates:88
  assign n14698 = din[21];
  // bus_savestates:88
  assign n14699 = bus_adr == adri;
  // bus_savestates:88
  assign n14700 = n14699 ? n14698 : 1'b0;
  // bus_savestates:88
  assign n14702 = din[22];
  // bus_savestates:88
  assign n14703 = bus_adr == adri;
  // bus_savestates:88
  assign n14704 = n14703 ? n14702 : 1'b0;
  // bus_savestates:88
  assign n14706 = din[23];
  // bus_savestates:88
  assign n14707 = bus_adr == adri;
  // bus_savestates:88
  assign n14708 = n14707 ? n14706 : 1'b0;
  // bus_savestates:88
  assign n14710 = din[24];
  // bus_savestates:88
  assign n14711 = bus_adr == adri;
  // bus_savestates:88
  assign n14712 = n14711 ? n14710 : 1'b0;
  // bus_savestates:88
  assign n14714 = din[25];
  // bus_savestates:88
  assign n14715 = bus_adr == adri;
  // bus_savestates:88
  assign n14716 = n14715 ? n14714 : 1'b0;
  // bus_savestates:88
  assign n14718 = din[26];
  // bus_savestates:88
  assign n14719 = bus_adr == adri;
  // bus_savestates:88
  assign n14720 = n14719 ? n14718 : 1'b0;
  // bus_savestates:88
  assign n14722 = din[27];
  // bus_savestates:88
  assign n14723 = bus_adr == adri;
  // bus_savestates:88
  assign n14724 = n14723 ? n14722 : 1'b0;
  // bus_savestates:88
  assign n14726 = din[28];
  // bus_savestates:88
  assign n14727 = bus_adr == adri;
  // bus_savestates:88
  assign n14728 = n14727 ? n14726 : 1'b0;
  // bus_savestates:88
  assign n14730 = din[29];
  // bus_savestates:88
  assign n14731 = bus_adr == adri;
  // bus_savestates:88
  assign n14732 = n14731 ? n14730 : 1'b0;
  // bus_savestates:88
  assign n14734 = din[30];
  // bus_savestates:88
  assign n14735 = bus_adr == adri;
  // bus_savestates:88
  assign n14736 = n14735 ? n14734 : 1'b0;
  // bus_savestates:88
  assign n14738 = din[31];
  // bus_savestates:88
  assign n14739 = bus_adr == adri;
  // bus_savestates:88
  assign n14740 = n14739 ? n14738 : 1'b0;
  // bus_savestates:88
  assign n14742 = din[32];
  // bus_savestates:88
  assign n14743 = bus_adr == adri;
  // bus_savestates:88
  assign n14744 = n14743 ? n14742 : 1'b0;
  // bus_savestates:88
  assign n14746 = din[33];
  // bus_savestates:88
  assign n14747 = bus_adr == adri;
  // bus_savestates:88
  assign n14748 = n14747 ? n14746 : 1'b0;
  // bus_savestates:88
  assign n14750 = din[34];
  // bus_savestates:88
  assign n14751 = bus_adr == adri;
  // bus_savestates:88
  assign n14752 = n14751 ? n14750 : 1'b0;
  // bus_savestates:88
  assign n14754 = din[35];
  // bus_savestates:88
  assign n14755 = bus_adr == adri;
  // bus_savestates:88
  assign n14756 = n14755 ? n14754 : 1'b0;
  // bus_savestates:88
  assign n14758 = din[36];
  // bus_savestates:88
  assign n14759 = bus_adr == adri;
  // bus_savestates:88
  assign n14760 = n14759 ? n14758 : 1'b0;
  // bus_savestates:88
  assign n14762 = din[37];
  // bus_savestates:88
  assign n14763 = bus_adr == adri;
  // bus_savestates:88
  assign n14764 = n14763 ? n14762 : 1'b0;
  // bus_savestates:88
  assign n14766 = din[38];
  // bus_savestates:88
  assign n14767 = bus_adr == adri;
  // bus_savestates:88
  assign n14768 = n14767 ? n14766 : 1'b0;
  // bus_savestates:88
  assign n14770 = din[39];
  // bus_savestates:88
  assign n14771 = bus_adr == adri;
  // bus_savestates:88
  assign n14772 = n14771 ? n14770 : 1'b0;
  // bus_savestates:88
  assign n14774 = din[40];
  // bus_savestates:88
  assign n14775 = bus_adr == adri;
  // bus_savestates:88
  assign n14776 = n14775 ? n14774 : 1'b0;
  // bus_savestates:88
  assign n14778 = din[41];
  // bus_savestates:88
  assign n14779 = bus_adr == adri;
  // bus_savestates:88
  assign n14780 = n14779 ? n14778 : 1'b0;
  // bus_savestates:88
  assign n14782 = din[42];
  // bus_savestates:88
  assign n14783 = bus_adr == adri;
  // bus_savestates:88
  assign n14784 = n14783 ? n14782 : 1'b0;
  // bus_savestates:88
  assign n14786 = din[43];
  // bus_savestates:88
  assign n14787 = bus_adr == adri;
  // bus_savestates:88
  assign n14788 = n14787 ? n14786 : 1'b0;
  // bus_savestates:88
  assign n14790 = din[44];
  // bus_savestates:88
  assign n14791 = bus_adr == adri;
  // bus_savestates:88
  assign n14792 = n14791 ? n14790 : 1'b0;
  // bus_savestates:88
  assign n14794 = din[45];
  // bus_savestates:88
  assign n14795 = bus_adr == adri;
  // bus_savestates:88
  assign n14796 = n14795 ? n14794 : 1'b0;
  // bus_savestates:88
  assign n14798 = din[46];
  // bus_savestates:88
  assign n14799 = bus_adr == adri;
  // bus_savestates:88
  assign n14800 = n14799 ? n14798 : 1'b0;
  // bus_savestates:88
  assign n14802 = din[47];
  // bus_savestates:88
  assign n14803 = bus_adr == adri;
  // bus_savestates:88
  assign n14804 = n14803 ? n14802 : 1'b0;
  // bus_savestates:88
  assign n14806 = din[48];
  // bus_savestates:88
  assign n14807 = bus_adr == adri;
  // bus_savestates:88
  assign n14808 = n14807 ? n14806 : 1'b0;
  // bus_savestates:88
  assign n14810 = din[49];
  // bus_savestates:88
  assign n14811 = bus_adr == adri;
  // bus_savestates:88
  assign n14812 = n14811 ? n14810 : 1'b0;
  // bus_savestates:88
  assign n14814 = din[50];
  // bus_savestates:88
  assign n14815 = bus_adr == adri;
  // bus_savestates:88
  assign n14816 = n14815 ? n14814 : 1'b0;
  // bus_savestates:88
  assign n14818 = din[51];
  // bus_savestates:88
  assign n14819 = bus_adr == adri;
  // bus_savestates:88
  assign n14820 = n14819 ? n14818 : 1'b0;
  // bus_savestates:88
  assign n14822 = din[52];
  // bus_savestates:88
  assign n14823 = bus_adr == adri;
  // bus_savestates:88
  assign n14824 = n14823 ? n14822 : 1'b0;
  // bus_savestates:88
  assign n14826 = din[53];
  // bus_savestates:88
  assign n14827 = bus_adr == adri;
  // bus_savestates:88
  assign n14828 = n14827 ? n14826 : 1'b0;
  // bus_savestates:88
  assign n14830 = din[54];
  // bus_savestates:88
  assign n14831 = bus_adr == adri;
  // bus_savestates:88
  assign n14832 = n14831 ? n14830 : 1'b0;
  // bus_savestates:88
  assign n14834 = din[55];
  // bus_savestates:88
  assign n14835 = bus_adr == adri;
  // bus_savestates:88
  assign n14836 = n14835 ? n14834 : 1'b0;
  // bus_savestates:88
  assign n14838 = din[56];
  // bus_savestates:88
  assign n14839 = bus_adr == adri;
  // bus_savestates:88
  assign n14840 = n14839 ? n14838 : 1'b0;
  // bus_savestates:88
  assign n14842 = din[57];
  // bus_savestates:88
  assign n14843 = bus_adr == adri;
  // bus_savestates:88
  assign n14844 = n14843 ? n14842 : 1'b0;
  // bus_savestates:88
  assign n14846 = din[58];
  // bus_savestates:88
  assign n14847 = bus_adr == adri;
  // bus_savestates:88
  assign n14848 = n14847 ? n14846 : 1'b0;
  // bus_savestates:88
  assign n14850 = din[59];
  // bus_savestates:88
  assign n14851 = bus_adr == adri;
  // bus_savestates:88
  assign n14852 = n14851 ? n14850 : 1'b0;
  // bus_savestates:88
  assign n14854 = din[60];
  // bus_savestates:88
  assign n14855 = bus_adr == adri;
  // bus_savestates:88
  assign n14856 = n14855 ? n14854 : 1'b0;
  // bus_savestates:88
  assign n14858 = din[61];
  // bus_savestates:88
  assign n14859 = bus_adr == adri;
  // bus_savestates:88
  assign n14860 = n14859 ? n14858 : 1'b0;
  // bus_savestates:88
  assign n14862 = din[62];
  // bus_savestates:88
  assign n14863 = bus_adr == adri;
  // bus_savestates:88
  assign n14864 = n14863 ? n14862 : 1'b0;
  // bus_savestates:88
  assign n14866 = din[63];
  // bus_savestates:88
  assign n14867 = bus_adr == adri;
  // bus_savestates:88
  assign n14868 = n14867 ? n14866 : 1'b0;
  // bus_savestates:48
  assign n14870 = {n14868, n14864, n14860, n14856, n14852, n14848, n14844, n14840, n14836, n14832, n14828, n14824, n14820, n14816, n14812, n14808, n14804, n14800, n14796, n14792, n14788, n14784, n14780, n14776, n14772, n14768, n14764, n14760, n14756, n14752, n14748, n14744, n14740, n14736, n14732, n14728, n14724, n14720, n14716, n14712, n14708, n14704, n14700, n14696, n14692, n14688, n14684, n14680, n14676, n14672, n14668, n14664, n14660, n14656, n14652, n14648, n14644, n14640, n14636, n14632, n14628, n14624, n14620, n14616};
  // bus_savestates:66
  always @(posedge clk)
    n14871 <= n14611;
  initial
    n14871 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
endmodule

module lynx_ereg_ss_0_712fafa524
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [56:0] din,
   output [56:0] dout);
  wire [56:0] dout_buffer;
  wire [6:0] adri;
  wire n14232;
  wire n14233;
  wire n14234;
  wire n14235;
  wire n14236;
  wire n14237;
  wire n14238;
  wire n14239;
  wire n14240;
  wire n14241;
  wire n14242;
  wire n14243;
  wire n14244;
  wire n14245;
  wire n14246;
  wire n14247;
  wire n14248;
  wire n14249;
  wire n14250;
  wire n14251;
  wire n14252;
  wire n14253;
  wire n14254;
  wire n14255;
  wire n14256;
  wire n14257;
  wire n14258;
  wire n14259;
  wire n14260;
  wire n14261;
  wire n14262;
  wire n14263;
  wire n14264;
  wire n14265;
  wire n14266;
  wire n14267;
  wire n14268;
  wire n14269;
  wire n14270;
  wire n14271;
  wire n14272;
  wire n14273;
  wire n14274;
  wire n14275;
  wire n14276;
  wire n14277;
  wire n14278;
  wire n14279;
  wire n14280;
  wire n14281;
  wire n14282;
  wire n14283;
  wire n14284;
  wire n14285;
  wire n14286;
  wire n14287;
  wire n14288;
  wire n14289;
  wire n14290;
  wire [56:0] n14291;
  wire [56:0] n14292;
  wire [56:0] n14294;
  wire n14297;
  wire n14298;
  wire n14299;
  wire n14301;
  wire n14302;
  wire n14303;
  wire n14305;
  wire n14306;
  wire n14307;
  wire n14309;
  wire n14310;
  wire n14311;
  wire n14313;
  wire n14314;
  wire n14315;
  wire n14317;
  wire n14318;
  wire n14319;
  wire n14321;
  wire n14322;
  wire n14323;
  wire n14325;
  wire n14326;
  wire n14327;
  wire n14329;
  wire n14330;
  wire n14331;
  wire n14333;
  wire n14334;
  wire n14335;
  wire n14337;
  wire n14338;
  wire n14339;
  wire n14341;
  wire n14342;
  wire n14343;
  wire n14345;
  wire n14346;
  wire n14347;
  wire n14349;
  wire n14350;
  wire n14351;
  wire n14353;
  wire n14354;
  wire n14355;
  wire n14357;
  wire n14358;
  wire n14359;
  wire n14361;
  wire n14362;
  wire n14363;
  wire n14365;
  wire n14366;
  wire n14367;
  wire n14369;
  wire n14370;
  wire n14371;
  wire n14373;
  wire n14374;
  wire n14375;
  wire n14377;
  wire n14378;
  wire n14379;
  wire n14381;
  wire n14382;
  wire n14383;
  wire n14385;
  wire n14386;
  wire n14387;
  wire n14389;
  wire n14390;
  wire n14391;
  wire n14393;
  wire n14394;
  wire n14395;
  wire n14397;
  wire n14398;
  wire n14399;
  wire n14401;
  wire n14402;
  wire n14403;
  wire n14405;
  wire n14406;
  wire n14407;
  wire n14409;
  wire n14410;
  wire n14411;
  wire n14413;
  wire n14414;
  wire n14415;
  wire n14417;
  wire n14418;
  wire n14419;
  wire n14421;
  wire n14422;
  wire n14423;
  wire n14425;
  wire n14426;
  wire n14427;
  wire n14429;
  wire n14430;
  wire n14431;
  wire n14433;
  wire n14434;
  wire n14435;
  wire n14437;
  wire n14438;
  wire n14439;
  wire n14441;
  wire n14442;
  wire n14443;
  wire n14445;
  wire n14446;
  wire n14447;
  wire n14449;
  wire n14450;
  wire n14451;
  wire n14453;
  wire n14454;
  wire n14455;
  wire n14457;
  wire n14458;
  wire n14459;
  wire n14461;
  wire n14462;
  wire n14463;
  wire n14465;
  wire n14466;
  wire n14467;
  wire n14469;
  wire n14470;
  wire n14471;
  wire n14473;
  wire n14474;
  wire n14475;
  wire n14477;
  wire n14478;
  wire n14479;
  wire n14481;
  wire n14482;
  wire n14483;
  wire n14485;
  wire n14486;
  wire n14487;
  wire n14489;
  wire n14490;
  wire n14491;
  wire n14493;
  wire n14494;
  wire n14495;
  wire n14497;
  wire n14498;
  wire n14499;
  wire n14501;
  wire n14502;
  wire n14503;
  wire n14505;
  wire n14506;
  wire n14507;
  wire n14509;
  wire n14510;
  wire n14511;
  wire n14513;
  wire n14514;
  wire n14515;
  wire n14517;
  wire n14518;
  wire n14519;
  wire n14521;
  wire n14522;
  wire n14523;
  wire [63:0] n14532;
  reg [56:0] n14533;
  assign bus_dout = n14532; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n14533;
  // bus_savestates:58
  assign adri = 7'b0000000;
  // bus_savestates:74
  assign n14232 = bus_adr == adri;
  // bus_savestates:74
  assign n14233 = bus_wren & n14232;
  // bus_savestates:76
  assign n14234 = bus_din[0];
  // bus_savestates:76
  assign n14235 = bus_din[1];
  // bus_savestates:76
  assign n14236 = bus_din[2];
  // bus_savestates:76
  assign n14237 = bus_din[3];
  // bus_savestates:76
  assign n14238 = bus_din[4];
  // bus_savestates:76
  assign n14239 = bus_din[5];
  // bus_savestates:76
  assign n14240 = bus_din[6];
  // bus_savestates:76
  assign n14241 = bus_din[7];
  // bus_savestates:76
  assign n14242 = bus_din[8];
  // bus_savestates:76
  assign n14243 = bus_din[9];
  // bus_savestates:76
  assign n14244 = bus_din[10];
  // bus_savestates:76
  assign n14245 = bus_din[11];
  // bus_savestates:76
  assign n14246 = bus_din[12];
  // bus_savestates:76
  assign n14247 = bus_din[13];
  // bus_savestates:76
  assign n14248 = bus_din[14];
  // bus_savestates:76
  assign n14249 = bus_din[15];
  // bus_savestates:76
  assign n14250 = bus_din[16];
  // bus_savestates:76
  assign n14251 = bus_din[17];
  // bus_savestates:76
  assign n14252 = bus_din[18];
  // bus_savestates:76
  assign n14253 = bus_din[19];
  // bus_savestates:76
  assign n14254 = bus_din[20];
  // bus_savestates:76
  assign n14255 = bus_din[21];
  // bus_savestates:76
  assign n14256 = bus_din[22];
  // bus_savestates:76
  assign n14257 = bus_din[23];
  // bus_savestates:76
  assign n14258 = bus_din[24];
  // bus_savestates:76
  assign n14259 = bus_din[25];
  // bus_savestates:76
  assign n14260 = bus_din[26];
  // bus_savestates:76
  assign n14261 = bus_din[27];
  // bus_savestates:76
  assign n14262 = bus_din[28];
  // bus_savestates:76
  assign n14263 = bus_din[29];
  // bus_savestates:76
  assign n14264 = bus_din[30];
  // bus_savestates:76
  assign n14265 = bus_din[31];
  // bus_savestates:76
  assign n14266 = bus_din[32];
  // bus_savestates:76
  assign n14267 = bus_din[33];
  // bus_savestates:76
  assign n14268 = bus_din[34];
  // bus_savestates:76
  assign n14269 = bus_din[35];
  // bus_savestates:76
  assign n14270 = bus_din[36];
  // bus_savestates:76
  assign n14271 = bus_din[37];
  // bus_savestates:76
  assign n14272 = bus_din[38];
  // bus_savestates:76
  assign n14273 = bus_din[39];
  // bus_savestates:76
  assign n14274 = bus_din[40];
  // bus_savestates:76
  assign n14275 = bus_din[41];
  // bus_savestates:76
  assign n14276 = bus_din[42];
  // bus_savestates:76
  assign n14277 = bus_din[43];
  // bus_savestates:76
  assign n14278 = bus_din[44];
  // bus_savestates:76
  assign n14279 = bus_din[45];
  // bus_savestates:76
  assign n14280 = bus_din[46];
  // bus_savestates:76
  assign n14281 = bus_din[47];
  // bus_savestates:76
  assign n14282 = bus_din[48];
  // bus_savestates:76
  assign n14283 = bus_din[49];
  // bus_savestates:76
  assign n14284 = bus_din[50];
  // bus_savestates:76
  assign n14285 = bus_din[51];
  // bus_savestates:76
  assign n14286 = bus_din[52];
  // bus_savestates:76
  assign n14287 = bus_din[53];
  // bus_savestates:76
  assign n14288 = bus_din[54];
  // bus_savestates:76
  assign n14289 = bus_din[55];
  // bus_savestates:76
  assign n14290 = bus_din[56];
  // bus_savestates:74
  assign n14291 = {n14290, n14289, n14288, n14287, n14286, n14285, n14284, n14283, n14282, n14281, n14280, n14279, n14278, n14277, n14276, n14275, n14274, n14273, n14272, n14271, n14270, n14269, n14268, n14267, n14266, n14265, n14264, n14263, n14262, n14261, n14260, n14259, n14258, n14257, n14256, n14255, n14254, n14253, n14252, n14251, n14250, n14249, n14248, n14247, n14246, n14245, n14244, n14243, n14242, n14241, n14240, n14239, n14238, n14237, n14236, n14235, n14234};
  // bus_savestates:74
  assign n14292 = n14233 ? n14291 : dout_buffer;
  // bus_savestates:68
  assign n14294 = bus_rst ? 57'b000000110111111110000000000000000000000001111111110000000 : n14292;
  // bus_savestates:88
  assign n14297 = din[0];
  // bus_savestates:88
  assign n14298 = bus_adr == adri;
  // bus_savestates:88
  assign n14299 = n14298 ? n14297 : 1'b0;
  // bus_savestates:88
  assign n14301 = din[1];
  // bus_savestates:88
  assign n14302 = bus_adr == adri;
  // bus_savestates:88
  assign n14303 = n14302 ? n14301 : 1'b0;
  // bus_savestates:88
  assign n14305 = din[2];
  // bus_savestates:88
  assign n14306 = bus_adr == adri;
  // bus_savestates:88
  assign n14307 = n14306 ? n14305 : 1'b0;
  // bus_savestates:88
  assign n14309 = din[3];
  // bus_savestates:88
  assign n14310 = bus_adr == adri;
  // bus_savestates:88
  assign n14311 = n14310 ? n14309 : 1'b0;
  // bus_savestates:88
  assign n14313 = din[4];
  // bus_savestates:88
  assign n14314 = bus_adr == adri;
  // bus_savestates:88
  assign n14315 = n14314 ? n14313 : 1'b0;
  // bus_savestates:88
  assign n14317 = din[5];
  // bus_savestates:88
  assign n14318 = bus_adr == adri;
  // bus_savestates:88
  assign n14319 = n14318 ? n14317 : 1'b0;
  // bus_savestates:88
  assign n14321 = din[6];
  // bus_savestates:88
  assign n14322 = bus_adr == adri;
  // bus_savestates:88
  assign n14323 = n14322 ? n14321 : 1'b0;
  // bus_savestates:88
  assign n14325 = din[7];
  // bus_savestates:88
  assign n14326 = bus_adr == adri;
  // bus_savestates:88
  assign n14327 = n14326 ? n14325 : 1'b0;
  // bus_savestates:88
  assign n14329 = din[8];
  // bus_savestates:88
  assign n14330 = bus_adr == adri;
  // bus_savestates:88
  assign n14331 = n14330 ? n14329 : 1'b0;
  // bus_savestates:88
  assign n14333 = din[9];
  // bus_savestates:88
  assign n14334 = bus_adr == adri;
  // bus_savestates:88
  assign n14335 = n14334 ? n14333 : 1'b0;
  // bus_savestates:88
  assign n14337 = din[10];
  // bus_savestates:88
  assign n14338 = bus_adr == adri;
  // bus_savestates:88
  assign n14339 = n14338 ? n14337 : 1'b0;
  // bus_savestates:88
  assign n14341 = din[11];
  // bus_savestates:88
  assign n14342 = bus_adr == adri;
  // bus_savestates:88
  assign n14343 = n14342 ? n14341 : 1'b0;
  // bus_savestates:88
  assign n14345 = din[12];
  // bus_savestates:88
  assign n14346 = bus_adr == adri;
  // bus_savestates:88
  assign n14347 = n14346 ? n14345 : 1'b0;
  // bus_savestates:88
  assign n14349 = din[13];
  // bus_savestates:88
  assign n14350 = bus_adr == adri;
  // bus_savestates:88
  assign n14351 = n14350 ? n14349 : 1'b0;
  // bus_savestates:88
  assign n14353 = din[14];
  // bus_savestates:88
  assign n14354 = bus_adr == adri;
  // bus_savestates:88
  assign n14355 = n14354 ? n14353 : 1'b0;
  // bus_savestates:88
  assign n14357 = din[15];
  // bus_savestates:88
  assign n14358 = bus_adr == adri;
  // bus_savestates:88
  assign n14359 = n14358 ? n14357 : 1'b0;
  // bus_savestates:88
  assign n14361 = din[16];
  // bus_savestates:88
  assign n14362 = bus_adr == adri;
  // bus_savestates:88
  assign n14363 = n14362 ? n14361 : 1'b0;
  // bus_savestates:88
  assign n14365 = din[17];
  // bus_savestates:88
  assign n14366 = bus_adr == adri;
  // bus_savestates:88
  assign n14367 = n14366 ? n14365 : 1'b0;
  // bus_savestates:88
  assign n14369 = din[18];
  // bus_savestates:88
  assign n14370 = bus_adr == adri;
  // bus_savestates:88
  assign n14371 = n14370 ? n14369 : 1'b0;
  // bus_savestates:88
  assign n14373 = din[19];
  // bus_savestates:88
  assign n14374 = bus_adr == adri;
  // bus_savestates:88
  assign n14375 = n14374 ? n14373 : 1'b0;
  // bus_savestates:88
  assign n14377 = din[20];
  // bus_savestates:88
  assign n14378 = bus_adr == adri;
  // bus_savestates:88
  assign n14379 = n14378 ? n14377 : 1'b0;
  // bus_savestates:88
  assign n14381 = din[21];
  // bus_savestates:88
  assign n14382 = bus_adr == adri;
  // bus_savestates:88
  assign n14383 = n14382 ? n14381 : 1'b0;
  // bus_savestates:88
  assign n14385 = din[22];
  // bus_savestates:88
  assign n14386 = bus_adr == adri;
  // bus_savestates:88
  assign n14387 = n14386 ? n14385 : 1'b0;
  // bus_savestates:88
  assign n14389 = din[23];
  // bus_savestates:88
  assign n14390 = bus_adr == adri;
  // bus_savestates:88
  assign n14391 = n14390 ? n14389 : 1'b0;
  // bus_savestates:88
  assign n14393 = din[24];
  // bus_savestates:88
  assign n14394 = bus_adr == adri;
  // bus_savestates:88
  assign n14395 = n14394 ? n14393 : 1'b0;
  // bus_savestates:88
  assign n14397 = din[25];
  // bus_savestates:88
  assign n14398 = bus_adr == adri;
  // bus_savestates:88
  assign n14399 = n14398 ? n14397 : 1'b0;
  // bus_savestates:88
  assign n14401 = din[26];
  // bus_savestates:88
  assign n14402 = bus_adr == adri;
  // bus_savestates:88
  assign n14403 = n14402 ? n14401 : 1'b0;
  // bus_savestates:88
  assign n14405 = din[27];
  // bus_savestates:88
  assign n14406 = bus_adr == adri;
  // bus_savestates:88
  assign n14407 = n14406 ? n14405 : 1'b0;
  // bus_savestates:88
  assign n14409 = din[28];
  // bus_savestates:88
  assign n14410 = bus_adr == adri;
  // bus_savestates:88
  assign n14411 = n14410 ? n14409 : 1'b0;
  // bus_savestates:88
  assign n14413 = din[29];
  // bus_savestates:88
  assign n14414 = bus_adr == adri;
  // bus_savestates:88
  assign n14415 = n14414 ? n14413 : 1'b0;
  // bus_savestates:88
  assign n14417 = din[30];
  // bus_savestates:88
  assign n14418 = bus_adr == adri;
  // bus_savestates:88
  assign n14419 = n14418 ? n14417 : 1'b0;
  // bus_savestates:88
  assign n14421 = din[31];
  // bus_savestates:88
  assign n14422 = bus_adr == adri;
  // bus_savestates:88
  assign n14423 = n14422 ? n14421 : 1'b0;
  // bus_savestates:88
  assign n14425 = din[32];
  // bus_savestates:88
  assign n14426 = bus_adr == adri;
  // bus_savestates:88
  assign n14427 = n14426 ? n14425 : 1'b0;
  // bus_savestates:88
  assign n14429 = din[33];
  // bus_savestates:88
  assign n14430 = bus_adr == adri;
  // bus_savestates:88
  assign n14431 = n14430 ? n14429 : 1'b0;
  // bus_savestates:88
  assign n14433 = din[34];
  // bus_savestates:88
  assign n14434 = bus_adr == adri;
  // bus_savestates:88
  assign n14435 = n14434 ? n14433 : 1'b0;
  // bus_savestates:88
  assign n14437 = din[35];
  // bus_savestates:88
  assign n14438 = bus_adr == adri;
  // bus_savestates:88
  assign n14439 = n14438 ? n14437 : 1'b0;
  // bus_savestates:88
  assign n14441 = din[36];
  // bus_savestates:88
  assign n14442 = bus_adr == adri;
  // bus_savestates:88
  assign n14443 = n14442 ? n14441 : 1'b0;
  // bus_savestates:88
  assign n14445 = din[37];
  // bus_savestates:88
  assign n14446 = bus_adr == adri;
  // bus_savestates:88
  assign n14447 = n14446 ? n14445 : 1'b0;
  // bus_savestates:88
  assign n14449 = din[38];
  // bus_savestates:88
  assign n14450 = bus_adr == adri;
  // bus_savestates:88
  assign n14451 = n14450 ? n14449 : 1'b0;
  // bus_savestates:88
  assign n14453 = din[39];
  // bus_savestates:88
  assign n14454 = bus_adr == adri;
  // bus_savestates:88
  assign n14455 = n14454 ? n14453 : 1'b0;
  // bus_savestates:88
  assign n14457 = din[40];
  // bus_savestates:88
  assign n14458 = bus_adr == adri;
  // bus_savestates:88
  assign n14459 = n14458 ? n14457 : 1'b0;
  // bus_savestates:88
  assign n14461 = din[41];
  // bus_savestates:88
  assign n14462 = bus_adr == adri;
  // bus_savestates:88
  assign n14463 = n14462 ? n14461 : 1'b0;
  // bus_savestates:88
  assign n14465 = din[42];
  // bus_savestates:88
  assign n14466 = bus_adr == adri;
  // bus_savestates:88
  assign n14467 = n14466 ? n14465 : 1'b0;
  // bus_savestates:88
  assign n14469 = din[43];
  // bus_savestates:88
  assign n14470 = bus_adr == adri;
  // bus_savestates:88
  assign n14471 = n14470 ? n14469 : 1'b0;
  // bus_savestates:88
  assign n14473 = din[44];
  // bus_savestates:88
  assign n14474 = bus_adr == adri;
  // bus_savestates:88
  assign n14475 = n14474 ? n14473 : 1'b0;
  // bus_savestates:88
  assign n14477 = din[45];
  // bus_savestates:88
  assign n14478 = bus_adr == adri;
  // bus_savestates:88
  assign n14479 = n14478 ? n14477 : 1'b0;
  // bus_savestates:88
  assign n14481 = din[46];
  // bus_savestates:88
  assign n14482 = bus_adr == adri;
  // bus_savestates:88
  assign n14483 = n14482 ? n14481 : 1'b0;
  // bus_savestates:88
  assign n14485 = din[47];
  // bus_savestates:88
  assign n14486 = bus_adr == adri;
  // bus_savestates:88
  assign n14487 = n14486 ? n14485 : 1'b0;
  // bus_savestates:88
  assign n14489 = din[48];
  // bus_savestates:88
  assign n14490 = bus_adr == adri;
  // bus_savestates:88
  assign n14491 = n14490 ? n14489 : 1'b0;
  // bus_savestates:88
  assign n14493 = din[49];
  // bus_savestates:88
  assign n14494 = bus_adr == adri;
  // bus_savestates:88
  assign n14495 = n14494 ? n14493 : 1'b0;
  // bus_savestates:88
  assign n14497 = din[50];
  // bus_savestates:88
  assign n14498 = bus_adr == adri;
  // bus_savestates:88
  assign n14499 = n14498 ? n14497 : 1'b0;
  // bus_savestates:88
  assign n14501 = din[51];
  // bus_savestates:88
  assign n14502 = bus_adr == adri;
  // bus_savestates:88
  assign n14503 = n14502 ? n14501 : 1'b0;
  // bus_savestates:88
  assign n14505 = din[52];
  // bus_savestates:88
  assign n14506 = bus_adr == adri;
  // bus_savestates:88
  assign n14507 = n14506 ? n14505 : 1'b0;
  // bus_savestates:88
  assign n14509 = din[53];
  // bus_savestates:88
  assign n14510 = bus_adr == adri;
  // bus_savestates:88
  assign n14511 = n14510 ? n14509 : 1'b0;
  // bus_savestates:88
  assign n14513 = din[54];
  // bus_savestates:88
  assign n14514 = bus_adr == adri;
  // bus_savestates:88
  assign n14515 = n14514 ? n14513 : 1'b0;
  // bus_savestates:88
  assign n14517 = din[55];
  // bus_savestates:88
  assign n14518 = bus_adr == adri;
  // bus_savestates:88
  assign n14519 = n14518 ? n14517 : 1'b0;
  // bus_savestates:88
  assign n14521 = din[56];
  // bus_savestates:88
  assign n14522 = bus_adr == adri;
  // bus_savestates:88
  assign n14523 = n14522 ? n14521 : 1'b0;
  // bus_savestates:48
  assign n14532 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n14523, n14519, n14515, n14511, n14507, n14503, n14499, n14495, n14491, n14487, n14483, n14479, n14475, n14471, n14467, n14463, n14459, n14455, n14451, n14447, n14443, n14439, n14435, n14431, n14427, n14423, n14419, n14415, n14411, n14407, n14403, n14399, n14395, n14391, n14387, n14383, n14379, n14375, n14371, n14367, n14363, n14359, n14355, n14351, n14347, n14343, n14339, n14335, n14331, n14327, n14323, n14319, n14315, n14311, n14307, n14303, n14299};
  // bus_savestates:66
  always @(posedge clk)
    n14533 <= n14294;
  initial
    n14533 = 57'b000000110111111110000000000000000000000001111111110000000;
endmodule

module lynx_ereg_ss_0_7e930f9876
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout);
  wire [3:0] dout_buffer;
  wire [6:0] adri;
  wire n14134;
  wire n14135;
  wire n14136;
  wire n14137;
  wire n14138;
  wire n14139;
  wire [3:0] n14140;
  wire [3:0] n14141;
  wire [3:0] n14143;
  wire n14146;
  wire n14147;
  wire n14148;
  wire n14150;
  wire n14151;
  wire n14152;
  wire n14154;
  wire n14155;
  wire n14156;
  wire n14158;
  wire n14159;
  wire n14160;
  wire [63:0] n14222;
  reg [3:0] n14223;
  assign bus_dout = n14222; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n14223;
  // bus_savestates:58
  assign adri = 7'b0000001;
  // bus_savestates:74
  assign n14134 = bus_adr == adri;
  // bus_savestates:74
  assign n14135 = bus_wren & n14134;
  // bus_savestates:76
  assign n14136 = bus_din[0];
  // bus_savestates:76
  assign n14137 = bus_din[1];
  // bus_savestates:76
  assign n14138 = bus_din[2];
  // bus_savestates:76
  assign n14139 = bus_din[3];
  // bus_savestates:74
  assign n14140 = {n14139, n14138, n14137, n14136};
  // bus_savestates:74
  assign n14141 = n14135 ? n14140 : dout_buffer;
  // bus_savestates:68
  assign n14143 = bus_rst ? 4'b0000 : n14141;
  // bus_savestates:88
  assign n14146 = din[0];
  // bus_savestates:88
  assign n14147 = bus_adr == adri;
  // bus_savestates:88
  assign n14148 = n14147 ? n14146 : 1'b0;
  // bus_savestates:88
  assign n14150 = din[1];
  // bus_savestates:88
  assign n14151 = bus_adr == adri;
  // bus_savestates:88
  assign n14152 = n14151 ? n14150 : 1'b0;
  // bus_savestates:88
  assign n14154 = din[2];
  // bus_savestates:88
  assign n14155 = bus_adr == adri;
  // bus_savestates:88
  assign n14156 = n14155 ? n14154 : 1'b0;
  // bus_savestates:88
  assign n14158 = din[3];
  // bus_savestates:88
  assign n14159 = bus_adr == adri;
  // bus_savestates:88
  assign n14160 = n14159 ? n14158 : 1'b0;
  // bus_savestates:48
  assign n14222 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n14160, n14156, n14152, n14148};
  // bus_savestates:66
  always @(posedge clk)
    n14223 <= n14143;
  initial
    n14223 = 4'b0000;
endmodule

module lynx_ereg_ss_0_38089662ca
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [31:0] din,
   output [31:0] dout);
  wire [31:0] dout_buffer;
  wire [6:0] adri;
  wire n11732;
  wire n11733;
  wire n11734;
  wire n11735;
  wire n11736;
  wire n11737;
  wire n11738;
  wire n11739;
  wire n11740;
  wire n11741;
  wire n11742;
  wire n11743;
  wire n11744;
  wire n11745;
  wire n11746;
  wire n11747;
  wire n11748;
  wire n11749;
  wire n11750;
  wire n11751;
  wire n11752;
  wire n11753;
  wire n11754;
  wire n11755;
  wire n11756;
  wire n11757;
  wire n11758;
  wire n11759;
  wire n11760;
  wire n11761;
  wire n11762;
  wire n11763;
  wire n11764;
  wire n11765;
  wire [31:0] n11766;
  wire [31:0] n11767;
  wire [31:0] n11769;
  wire n11772;
  wire n11773;
  wire n11774;
  wire n11776;
  wire n11777;
  wire n11778;
  wire n11780;
  wire n11781;
  wire n11782;
  wire n11784;
  wire n11785;
  wire n11786;
  wire n11788;
  wire n11789;
  wire n11790;
  wire n11792;
  wire n11793;
  wire n11794;
  wire n11796;
  wire n11797;
  wire n11798;
  wire n11800;
  wire n11801;
  wire n11802;
  wire n11804;
  wire n11805;
  wire n11806;
  wire n11808;
  wire n11809;
  wire n11810;
  wire n11812;
  wire n11813;
  wire n11814;
  wire n11816;
  wire n11817;
  wire n11818;
  wire n11820;
  wire n11821;
  wire n11822;
  wire n11824;
  wire n11825;
  wire n11826;
  wire n11828;
  wire n11829;
  wire n11830;
  wire n11832;
  wire n11833;
  wire n11834;
  wire n11836;
  wire n11837;
  wire n11838;
  wire n11840;
  wire n11841;
  wire n11842;
  wire n11844;
  wire n11845;
  wire n11846;
  wire n11848;
  wire n11849;
  wire n11850;
  wire n11852;
  wire n11853;
  wire n11854;
  wire n11856;
  wire n11857;
  wire n11858;
  wire n11860;
  wire n11861;
  wire n11862;
  wire n11864;
  wire n11865;
  wire n11866;
  wire n11868;
  wire n11869;
  wire n11870;
  wire n11872;
  wire n11873;
  wire n11874;
  wire n11876;
  wire n11877;
  wire n11878;
  wire n11880;
  wire n11881;
  wire n11882;
  wire n11884;
  wire n11885;
  wire n11886;
  wire n11888;
  wire n11889;
  wire n11890;
  wire n11892;
  wire n11893;
  wire n11894;
  wire n11896;
  wire n11897;
  wire n11898;
  wire [63:0] n11932;
  reg [31:0] n11933;
  assign bus_dout = n11932; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n11933;
  // bus_savestates:58
  assign adri = 7'b0000110;
  // bus_savestates:74
  assign n11732 = bus_adr == adri;
  // bus_savestates:74
  assign n11733 = bus_wren & n11732;
  // bus_savestates:76
  assign n11734 = bus_din[0];
  // bus_savestates:76
  assign n11735 = bus_din[1];
  // bus_savestates:76
  assign n11736 = bus_din[2];
  // bus_savestates:76
  assign n11737 = bus_din[3];
  // bus_savestates:76
  assign n11738 = bus_din[4];
  // bus_savestates:76
  assign n11739 = bus_din[5];
  // bus_savestates:76
  assign n11740 = bus_din[6];
  // bus_savestates:76
  assign n11741 = bus_din[7];
  // bus_savestates:76
  assign n11742 = bus_din[8];
  // bus_savestates:76
  assign n11743 = bus_din[9];
  // bus_savestates:76
  assign n11744 = bus_din[10];
  // bus_savestates:76
  assign n11745 = bus_din[11];
  // bus_savestates:76
  assign n11746 = bus_din[12];
  // bus_savestates:76
  assign n11747 = bus_din[13];
  // bus_savestates:76
  assign n11748 = bus_din[14];
  // bus_savestates:76
  assign n11749 = bus_din[15];
  // bus_savestates:76
  assign n11750 = bus_din[16];
  // bus_savestates:76
  assign n11751 = bus_din[17];
  // bus_savestates:76
  assign n11752 = bus_din[18];
  // bus_savestates:76
  assign n11753 = bus_din[19];
  // bus_savestates:76
  assign n11754 = bus_din[20];
  // bus_savestates:76
  assign n11755 = bus_din[21];
  // bus_savestates:76
  assign n11756 = bus_din[22];
  // bus_savestates:76
  assign n11757 = bus_din[23];
  // bus_savestates:76
  assign n11758 = bus_din[24];
  // bus_savestates:76
  assign n11759 = bus_din[25];
  // bus_savestates:76
  assign n11760 = bus_din[26];
  // bus_savestates:76
  assign n11761 = bus_din[27];
  // bus_savestates:76
  assign n11762 = bus_din[28];
  // bus_savestates:76
  assign n11763 = bus_din[29];
  // bus_savestates:76
  assign n11764 = bus_din[30];
  // bus_savestates:76
  assign n11765 = bus_din[31];
  // bus_savestates:74
  assign n11766 = {n11765, n11764, n11763, n11762, n11761, n11760, n11759, n11758, n11757, n11756, n11755, n11754, n11753, n11752, n11751, n11750, n11749, n11748, n11747, n11746, n11745, n11744, n11743, n11742, n11741, n11740, n11739, n11738, n11737, n11736, n11735, n11734};
  // bus_savestates:74
  assign n11767 = n11733 ? n11766 : dout_buffer;
  // bus_savestates:68
  assign n11769 = bus_rst ? 32'b00000000000000001000000000000000 : n11767;
  // bus_savestates:88
  assign n11772 = din[0];
  // bus_savestates:88
  assign n11773 = bus_adr == adri;
  // bus_savestates:88
  assign n11774 = n11773 ? n11772 : 1'b0;
  // bus_savestates:88
  assign n11776 = din[1];
  // bus_savestates:88
  assign n11777 = bus_adr == adri;
  // bus_savestates:88
  assign n11778 = n11777 ? n11776 : 1'b0;
  // bus_savestates:88
  assign n11780 = din[2];
  // bus_savestates:88
  assign n11781 = bus_adr == adri;
  // bus_savestates:88
  assign n11782 = n11781 ? n11780 : 1'b0;
  // bus_savestates:88
  assign n11784 = din[3];
  // bus_savestates:88
  assign n11785 = bus_adr == adri;
  // bus_savestates:88
  assign n11786 = n11785 ? n11784 : 1'b0;
  // bus_savestates:88
  assign n11788 = din[4];
  // bus_savestates:88
  assign n11789 = bus_adr == adri;
  // bus_savestates:88
  assign n11790 = n11789 ? n11788 : 1'b0;
  // bus_savestates:88
  assign n11792 = din[5];
  // bus_savestates:88
  assign n11793 = bus_adr == adri;
  // bus_savestates:88
  assign n11794 = n11793 ? n11792 : 1'b0;
  // bus_savestates:88
  assign n11796 = din[6];
  // bus_savestates:88
  assign n11797 = bus_adr == adri;
  // bus_savestates:88
  assign n11798 = n11797 ? n11796 : 1'b0;
  // bus_savestates:88
  assign n11800 = din[7];
  // bus_savestates:88
  assign n11801 = bus_adr == adri;
  // bus_savestates:88
  assign n11802 = n11801 ? n11800 : 1'b0;
  // bus_savestates:88
  assign n11804 = din[8];
  // bus_savestates:88
  assign n11805 = bus_adr == adri;
  // bus_savestates:88
  assign n11806 = n11805 ? n11804 : 1'b0;
  // bus_savestates:88
  assign n11808 = din[9];
  // bus_savestates:88
  assign n11809 = bus_adr == adri;
  // bus_savestates:88
  assign n11810 = n11809 ? n11808 : 1'b0;
  // bus_savestates:88
  assign n11812 = din[10];
  // bus_savestates:88
  assign n11813 = bus_adr == adri;
  // bus_savestates:88
  assign n11814 = n11813 ? n11812 : 1'b0;
  // bus_savestates:88
  assign n11816 = din[11];
  // bus_savestates:88
  assign n11817 = bus_adr == adri;
  // bus_savestates:88
  assign n11818 = n11817 ? n11816 : 1'b0;
  // bus_savestates:88
  assign n11820 = din[12];
  // bus_savestates:88
  assign n11821 = bus_adr == adri;
  // bus_savestates:88
  assign n11822 = n11821 ? n11820 : 1'b0;
  // bus_savestates:88
  assign n11824 = din[13];
  // bus_savestates:88
  assign n11825 = bus_adr == adri;
  // bus_savestates:88
  assign n11826 = n11825 ? n11824 : 1'b0;
  // bus_savestates:88
  assign n11828 = din[14];
  // bus_savestates:88
  assign n11829 = bus_adr == adri;
  // bus_savestates:88
  assign n11830 = n11829 ? n11828 : 1'b0;
  // bus_savestates:88
  assign n11832 = din[15];
  // bus_savestates:88
  assign n11833 = bus_adr == adri;
  // bus_savestates:88
  assign n11834 = n11833 ? n11832 : 1'b0;
  // bus_savestates:88
  assign n11836 = din[16];
  // bus_savestates:88
  assign n11837 = bus_adr == adri;
  // bus_savestates:88
  assign n11838 = n11837 ? n11836 : 1'b0;
  // bus_savestates:88
  assign n11840 = din[17];
  // bus_savestates:88
  assign n11841 = bus_adr == adri;
  // bus_savestates:88
  assign n11842 = n11841 ? n11840 : 1'b0;
  // bus_savestates:88
  assign n11844 = din[18];
  // bus_savestates:88
  assign n11845 = bus_adr == adri;
  // bus_savestates:88
  assign n11846 = n11845 ? n11844 : 1'b0;
  // bus_savestates:88
  assign n11848 = din[19];
  // bus_savestates:88
  assign n11849 = bus_adr == adri;
  // bus_savestates:88
  assign n11850 = n11849 ? n11848 : 1'b0;
  // bus_savestates:88
  assign n11852 = din[20];
  // bus_savestates:88
  assign n11853 = bus_adr == adri;
  // bus_savestates:88
  assign n11854 = n11853 ? n11852 : 1'b0;
  // bus_savestates:88
  assign n11856 = din[21];
  // bus_savestates:88
  assign n11857 = bus_adr == adri;
  // bus_savestates:88
  assign n11858 = n11857 ? n11856 : 1'b0;
  // bus_savestates:88
  assign n11860 = din[22];
  // bus_savestates:88
  assign n11861 = bus_adr == adri;
  // bus_savestates:88
  assign n11862 = n11861 ? n11860 : 1'b0;
  // bus_savestates:88
  assign n11864 = din[23];
  // bus_savestates:88
  assign n11865 = bus_adr == adri;
  // bus_savestates:88
  assign n11866 = n11865 ? n11864 : 1'b0;
  // bus_savestates:88
  assign n11868 = din[24];
  // bus_savestates:88
  assign n11869 = bus_adr == adri;
  // bus_savestates:88
  assign n11870 = n11869 ? n11868 : 1'b0;
  // bus_savestates:88
  assign n11872 = din[25];
  // bus_savestates:88
  assign n11873 = bus_adr == adri;
  // bus_savestates:88
  assign n11874 = n11873 ? n11872 : 1'b0;
  // bus_savestates:88
  assign n11876 = din[26];
  // bus_savestates:88
  assign n11877 = bus_adr == adri;
  // bus_savestates:88
  assign n11878 = n11877 ? n11876 : 1'b0;
  // bus_savestates:88
  assign n11880 = din[27];
  // bus_savestates:88
  assign n11881 = bus_adr == adri;
  // bus_savestates:88
  assign n11882 = n11881 ? n11880 : 1'b0;
  // bus_savestates:88
  assign n11884 = din[28];
  // bus_savestates:88
  assign n11885 = bus_adr == adri;
  // bus_savestates:88
  assign n11886 = n11885 ? n11884 : 1'b0;
  // bus_savestates:88
  assign n11888 = din[29];
  // bus_savestates:88
  assign n11889 = bus_adr == adri;
  // bus_savestates:88
  assign n11890 = n11889 ? n11888 : 1'b0;
  // bus_savestates:88
  assign n11892 = din[30];
  // bus_savestates:88
  assign n11893 = bus_adr == adri;
  // bus_savestates:88
  assign n11894 = n11893 ? n11892 : 1'b0;
  // bus_savestates:88
  assign n11896 = din[31];
  // bus_savestates:88
  assign n11897 = bus_adr == adri;
  // bus_savestates:88
  assign n11898 = n11897 ? n11896 : 1'b0;
  // bus_savestates:48
  assign n11932 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n11898, n11894, n11890, n11886, n11882, n11878, n11874, n11870, n11866, n11862, n11858, n11854, n11850, n11846, n11842, n11838, n11834, n11830, n11826, n11822, n11818, n11814, n11810, n11806, n11802, n11798, n11794, n11790, n11786, n11782, n11778, n11774};
  // bus_savestates:66
  always @(posedge clk)
    n11933 <= n11769;
  initial
    n11933 = 32'b00000000000000001000000000000000;
endmodule

module lynx_ereg_ss_0_ddf1195bd4
  (input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout);
  wire [7:0] dout_buffer;
  wire [6:0] adri;
  wire n9665;
  wire n9666;
  wire n9667;
  wire n9668;
  wire n9669;
  wire n9670;
  wire n9671;
  wire n9672;
  wire n9673;
  wire n9674;
  wire [7:0] n9675;
  wire [7:0] n9676;
  wire [7:0] n9678;
  wire n9681;
  wire n9682;
  wire n9683;
  wire n9685;
  wire n9686;
  wire n9687;
  wire n9689;
  wire n9690;
  wire n9691;
  wire n9693;
  wire n9694;
  wire n9695;
  wire n9697;
  wire n9698;
  wire n9699;
  wire n9701;
  wire n9702;
  wire n9703;
  wire n9705;
  wire n9706;
  wire n9707;
  wire n9709;
  wire n9710;
  wire n9711;
  wire [63:0] n9769;
  reg [7:0] n9770;
  assign bus_dout = n9769; //(module output)
  assign dout = dout_buffer; //(module output)
  // bus_savestates:56
  assign dout_buffer = n9770;
  // bus_savestates:58
  assign adri = 7'b0000111;
  // bus_savestates:74
  assign n9665 = bus_adr == adri;
  // bus_savestates:74
  assign n9666 = bus_wren & n9665;
  // bus_savestates:76
  assign n9667 = bus_din[0];
  // bus_savestates:76
  assign n9668 = bus_din[1];
  // bus_savestates:76
  assign n9669 = bus_din[2];
  // bus_savestates:76
  assign n9670 = bus_din[3];
  // bus_savestates:76
  assign n9671 = bus_din[4];
  // bus_savestates:76
  assign n9672 = bus_din[5];
  // bus_savestates:76
  assign n9673 = bus_din[6];
  // bus_savestates:76
  assign n9674 = bus_din[7];
  // bus_savestates:74
  assign n9675 = {n9674, n9673, n9672, n9671, n9670, n9669, n9668, n9667};
  // bus_savestates:74
  assign n9676 = n9666 ? n9675 : dout_buffer;
  // bus_savestates:68
  assign n9678 = bus_rst ? 8'b00000000 : n9676;
  // bus_savestates:88
  assign n9681 = din[0];
  // bus_savestates:88
  assign n9682 = bus_adr == adri;
  // bus_savestates:88
  assign n9683 = n9682 ? n9681 : 1'b0;
  // bus_savestates:88
  assign n9685 = din[1];
  // bus_savestates:88
  assign n9686 = bus_adr == adri;
  // bus_savestates:88
  assign n9687 = n9686 ? n9685 : 1'b0;
  // bus_savestates:88
  assign n9689 = din[2];
  // bus_savestates:88
  assign n9690 = bus_adr == adri;
  // bus_savestates:88
  assign n9691 = n9690 ? n9689 : 1'b0;
  // bus_savestates:88
  assign n9693 = din[3];
  // bus_savestates:88
  assign n9694 = bus_adr == adri;
  // bus_savestates:88
  assign n9695 = n9694 ? n9693 : 1'b0;
  // bus_savestates:88
  assign n9697 = din[4];
  // bus_savestates:88
  assign n9698 = bus_adr == adri;
  // bus_savestates:88
  assign n9699 = n9698 ? n9697 : 1'b0;
  // bus_savestates:88
  assign n9701 = din[5];
  // bus_savestates:88
  assign n9702 = bus_adr == adri;
  // bus_savestates:88
  assign n9703 = n9702 ? n9701 : 1'b0;
  // bus_savestates:88
  assign n9705 = din[6];
  // bus_savestates:88
  assign n9706 = bus_adr == adri;
  // bus_savestates:88
  assign n9707 = n9706 ? n9705 : 1'b0;
  // bus_savestates:88
  assign n9709 = din[7];
  // bus_savestates:88
  assign n9710 = bus_adr == adri;
  // bus_savestates:88
  assign n9711 = n9710 ? n9709 : 1'b0;
  // bus_savestates:48
  assign n9769 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n9711, n9707, n9703, n9699, n9695, n9691, n9687, n9683};
  // bus_savestates:66
  always @(posedge clk)
    n9770 <= n9678;
  initial
    n9770 = 8'b00000000;
endmodule
