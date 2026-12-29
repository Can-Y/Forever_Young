// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_ereg_1
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n43872;
  wire n43873;
  wire n43874;
  wire n43875;
  wire n43876;
  wire n43877;
  wire n43878;
  wire n43879;
  wire n43880;
  wire n43881;
  wire [7:0] n43882;
  wire [7:0] n43883;
  wire [7:0] n43885;
  wire n43891;
  wire n43892;
  wire n43893;
  wire n43895;
  wire n43896;
  wire n43897;
  wire n43899;
  wire n43900;
  wire n43901;
  wire n43903;
  wire n43904;
  wire n43905;
  wire n43907;
  wire n43908;
  wire n43909;
  wire n43911;
  wire n43912;
  wire n43913;
  wire n43915;
  wire n43916;
  wire n43917;
  wire n43919;
  wire n43920;
  wire n43921;
  wire n43923;
  wire n43924;
  wire n43925;
  wire [7:0] n43927;
  wire [7:0] n43928;
  reg [7:0] n43929;
  assign bus_dout = n43927;
  assign dout = dout_buffer;
  assign written = n43893;
  assign dout_buffer = n43929;
  assign adri = 8'b10010101;
  assign n43872 = bus_adr == adri;
  assign n43873 = bus_wren & n43872;
  assign n43874 = bus_din[0];
  assign n43875 = bus_din[1];
  assign n43876 = bus_din[2];
  assign n43877 = bus_din[3];
  assign n43878 = bus_din[4];
  assign n43879 = bus_din[5];
  assign n43880 = bus_din[6];
  assign n43881 = bus_din[7];
  assign n43882 = {n43881, n43880, n43879, n43878, n43877, n43876, n43875, n43874};
  assign n43883 = n43873 ? n43882 : dout_buffer;
  assign n43885 = bus_rst ? 8'b00000000 : n43883;
  assign n43891 = bus_adr == adri;
  assign n43892 = bus_wren & n43891;
  assign n43893 = n43892 ? 1'b1 : 1'b0;
  assign n43895 = din[0];
  assign n43896 = bus_adr == adri;
  assign n43897 = n43896 ? n43895 : 1'b0;
  assign n43899 = din[1];
  assign n43900 = bus_adr == adri;
  assign n43901 = n43900 ? n43899 : 1'b0;
  assign n43903 = din[2];
  assign n43904 = bus_adr == adri;
  assign n43905 = n43904 ? n43903 : 1'b0;
  assign n43907 = din[3];
  assign n43908 = bus_adr == adri;
  assign n43909 = n43908 ? n43907 : 1'b0;
  assign n43911 = din[4];
  assign n43912 = bus_adr == adri;
  assign n43913 = n43912 ? n43911 : 1'b0;
  assign n43915 = din[5];
  assign n43916 = bus_adr == adri;
  assign n43917 = n43916 ? n43915 : 1'b0;
  assign n43919 = din[6];
  assign n43920 = bus_adr == adri;
  assign n43921 = n43920 ? n43919 : 1'b0;
  assign n43923 = din[7];
  assign n43924 = bus_adr == adri;
  assign n43925 = n43924 ? n43923 : 1'b0;
  assign n43927 = {n43925, n43921, n43917, n43913, n43909, n43905, n43901, n43897};
  assign n43928 = ws_step ? n43885 : dout_buffer;
  always @(posedge clk)
    n43929 <= n43928;
  initial
    n43929 = 8'b00000000;
endmodule

module wsu_ereg_2
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [6:0] din,
   output [6:0] dout,
   output written);
  wire [6:0] dout_buffer;
  wire [7:0] adri;
  wire n43808;
  wire n43809;
  wire n43810;
  wire n43811;
  wire n43812;
  wire n43813;
  wire n43814;
  wire n43815;
  wire n43816;
  wire [6:0] n43817;
  wire [6:0] n43818;
  wire [6:0] n43820;
  wire n43826;
  wire n43827;
  wire n43828;
  wire n43830;
  wire n43831;
  wire n43832;
  wire n43834;
  wire n43835;
  wire n43836;
  wire n43838;
  wire n43839;
  wire n43840;
  wire n43842;
  wire n43843;
  wire n43844;
  wire n43846;
  wire n43847;
  wire n43848;
  wire n43850;
  wire n43851;
  wire n43852;
  wire n43854;
  wire n43855;
  wire n43856;
  wire [7:0] n43859;
  wire [6:0] n43860;
  reg [6:0] n43861;
  assign bus_dout = n43859;
  assign dout = dout_buffer;
  assign written = n43828;
  assign dout_buffer = n43861;
  assign adri = 8'b01101011;
  assign n43808 = bus_adr == adri;
  assign n43809 = bus_wren & n43808;
  assign n43810 = bus_din[0];
  assign n43811 = bus_din[1];
  assign n43812 = bus_din[2];
  assign n43813 = bus_din[3];
  assign n43814 = bus_din[4];
  assign n43815 = bus_din[5];
  assign n43816 = bus_din[6];
  assign n43817 = {n43816, n43815, n43814, n43813, n43812, n43811, n43810};
  assign n43818 = n43809 ? n43817 : dout_buffer;
  assign n43820 = bus_rst ? 7'b0000000 : n43818;
  assign n43826 = bus_adr == adri;
  assign n43827 = bus_wren & n43826;
  assign n43828 = n43827 ? 1'b1 : 1'b0;
  assign n43830 = din[0];
  assign n43831 = bus_adr == adri;
  assign n43832 = n43831 ? n43830 : 1'b0;
  assign n43834 = din[1];
  assign n43835 = bus_adr == adri;
  assign n43836 = n43835 ? n43834 : 1'b0;
  assign n43838 = din[2];
  assign n43839 = bus_adr == adri;
  assign n43840 = n43839 ? n43838 : 1'b0;
  assign n43842 = din[3];
  assign n43843 = bus_adr == adri;
  assign n43844 = n43843 ? n43842 : 1'b0;
  assign n43846 = din[4];
  assign n43847 = bus_adr == adri;
  assign n43848 = n43847 ? n43846 : 1'b0;
  assign n43850 = din[5];
  assign n43851 = bus_adr == adri;
  assign n43852 = n43851 ? n43850 : 1'b0;
  assign n43854 = din[6];
  assign n43855 = bus_adr == adri;
  assign n43856 = n43855 ? n43854 : 1'b0;
  assign n43859 = {1'b0, n43856, n43852, n43848, n43844, n43840, n43836, n43832};
  assign n43860 = ws_step ? n43820 : dout_buffer;
  always @(posedge clk)
    n43861 <= n43860;
  initial
    n43861 = 7'b0000000;
endmodule

module wsu_ereg_3
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n43740;
  wire n43741;
  wire n43742;
  wire n43743;
  wire n43744;
  wire n43745;
  wire n43746;
  wire n43747;
  wire n43748;
  wire n43749;
  wire [7:0] n43750;
  wire [7:0] n43751;
  wire [7:0] n43753;
  wire n43759;
  wire n43760;
  wire n43761;
  wire n43763;
  wire n43764;
  wire n43765;
  wire n43767;
  wire n43768;
  wire n43769;
  wire n43771;
  wire n43772;
  wire n43773;
  wire n43775;
  wire n43776;
  wire n43777;
  wire n43779;
  wire n43780;
  wire n43781;
  wire n43783;
  wire n43784;
  wire n43785;
  wire n43787;
  wire n43788;
  wire n43789;
  wire n43791;
  wire n43792;
  wire n43793;
  wire [7:0] n43795;
  wire [7:0] n43796;
  reg [7:0] n43797;
  assign bus_dout = n43795;
  assign dout = dout_buffer;
  assign written = n43761;
  assign dout_buffer = n43797;
  assign adri = 8'b01101010;
  assign n43740 = bus_adr == adri;
  assign n43741 = bus_wren & n43740;
  assign n43742 = bus_din[0];
  assign n43743 = bus_din[1];
  assign n43744 = bus_din[2];
  assign n43745 = bus_din[3];
  assign n43746 = bus_din[4];
  assign n43747 = bus_din[5];
  assign n43748 = bus_din[6];
  assign n43749 = bus_din[7];
  assign n43750 = {n43749, n43748, n43747, n43746, n43745, n43744, n43743, n43742};
  assign n43751 = n43741 ? n43750 : dout_buffer;
  assign n43753 = bus_rst ? 8'b00000000 : n43751;
  assign n43759 = bus_adr == adri;
  assign n43760 = bus_wren & n43759;
  assign n43761 = n43760 ? 1'b1 : 1'b0;
  assign n43763 = din[0];
  assign n43764 = bus_adr == adri;
  assign n43765 = n43764 ? n43763 : 1'b0;
  assign n43767 = din[1];
  assign n43768 = bus_adr == adri;
  assign n43769 = n43768 ? n43767 : 1'b0;
  assign n43771 = din[2];
  assign n43772 = bus_adr == adri;
  assign n43773 = n43772 ? n43771 : 1'b0;
  assign n43775 = din[3];
  assign n43776 = bus_adr == adri;
  assign n43777 = n43776 ? n43775 : 1'b0;
  assign n43779 = din[4];
  assign n43780 = bus_adr == adri;
  assign n43781 = n43780 ? n43779 : 1'b0;
  assign n43783 = din[5];
  assign n43784 = bus_adr == adri;
  assign n43785 = n43784 ? n43783 : 1'b0;
  assign n43787 = din[6];
  assign n43788 = bus_adr == adri;
  assign n43789 = n43788 ? n43787 : 1'b0;
  assign n43791 = din[7];
  assign n43792 = bus_adr == adri;
  assign n43793 = n43792 ? n43791 : 1'b0;
  assign n43795 = {n43793, n43789, n43785, n43781, n43777, n43773, n43769, n43765};
  assign n43796 = ws_step ? n43753 : dout_buffer;
  always @(posedge clk)
    n43797 <= n43796;
  initial
    n43797 = 8'b00000000;
endmodule

module wsu_ereg_ss_1
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [19:0] din,
   output [19:0] dout);
  wire [19:0] dout_buffer;
  wire [6:0] adri;
  wire n43573;
  wire n43574;
  wire n43575;
  wire n43576;
  wire n43577;
  wire n43578;
  wire n43579;
  wire n43580;
  wire n43581;
  wire n43582;
  wire n43583;
  wire n43584;
  wire n43585;
  wire n43586;
  wire n43587;
  wire n43588;
  wire n43589;
  wire n43590;
  wire n43591;
  wire n43592;
  wire n43593;
  wire n43594;
  wire [19:0] n43595;
  wire [19:0] n43596;
  wire [19:0] n43598;
  wire n43603;
  wire n43604;
  wire n43605;
  wire n43607;
  wire n43608;
  wire n43609;
  wire n43611;
  wire n43612;
  wire n43613;
  wire n43615;
  wire n43616;
  wire n43617;
  wire n43619;
  wire n43620;
  wire n43621;
  wire n43623;
  wire n43624;
  wire n43625;
  wire n43627;
  wire n43628;
  wire n43629;
  wire n43631;
  wire n43632;
  wire n43633;
  wire n43635;
  wire n43636;
  wire n43637;
  wire n43639;
  wire n43640;
  wire n43641;
  wire n43643;
  wire n43644;
  wire n43645;
  wire n43647;
  wire n43648;
  wire n43649;
  wire n43651;
  wire n43652;
  wire n43653;
  wire n43655;
  wire n43656;
  wire n43657;
  wire n43659;
  wire n43660;
  wire n43661;
  wire n43663;
  wire n43664;
  wire n43665;
  wire n43667;
  wire n43668;
  wire n43669;
  wire n43671;
  wire n43672;
  wire n43673;
  wire n43675;
  wire n43676;
  wire n43677;
  wire n43679;
  wire n43680;
  wire n43681;
  wire [63:0] n43727;
  wire [19:0] n43728;
  reg [19:0] n43729;
  assign bus_dout = n43727;
  assign dout = dout_buffer;
  assign dout_buffer = n43729;
  assign adri = 7'b0010000;
  assign n43573 = bus_adr == adri;
  assign n43574 = bus_wren & n43573;
  assign n43575 = bus_din[0];
  assign n43576 = bus_din[1];
  assign n43577 = bus_din[2];
  assign n43578 = bus_din[3];
  assign n43579 = bus_din[4];
  assign n43580 = bus_din[5];
  assign n43581 = bus_din[6];
  assign n43582 = bus_din[7];
  assign n43583 = bus_din[8];
  assign n43584 = bus_din[9];
  assign n43585 = bus_din[10];
  assign n43586 = bus_din[11];
  assign n43587 = bus_din[12];
  assign n43588 = bus_din[13];
  assign n43589 = bus_din[14];
  assign n43590 = bus_din[15];
  assign n43591 = bus_din[16];
  assign n43592 = bus_din[17];
  assign n43593 = bus_din[18];
  assign n43594 = bus_din[19];
  assign n43595 = {n43594, n43593, n43592, n43591, n43590, n43589, n43588, n43587, n43586, n43585, n43584, n43583, n43582, n43581, n43580, n43579, n43578, n43577, n43576, n43575};
  assign n43596 = n43574 ? n43595 : dout_buffer;
  assign n43598 = bus_rst ? 20'b00000000000000000000 : n43596;
  assign n43603 = din[0];
  assign n43604 = bus_adr == adri;
  assign n43605 = n43604 ? n43603 : 1'b0;
  assign n43607 = din[1];
  assign n43608 = bus_adr == adri;
  assign n43609 = n43608 ? n43607 : 1'b0;
  assign n43611 = din[2];
  assign n43612 = bus_adr == adri;
  assign n43613 = n43612 ? n43611 : 1'b0;
  assign n43615 = din[3];
  assign n43616 = bus_adr == adri;
  assign n43617 = n43616 ? n43615 : 1'b0;
  assign n43619 = din[4];
  assign n43620 = bus_adr == adri;
  assign n43621 = n43620 ? n43619 : 1'b0;
  assign n43623 = din[5];
  assign n43624 = bus_adr == adri;
  assign n43625 = n43624 ? n43623 : 1'b0;
  assign n43627 = din[6];
  assign n43628 = bus_adr == adri;
  assign n43629 = n43628 ? n43627 : 1'b0;
  assign n43631 = din[7];
  assign n43632 = bus_adr == adri;
  assign n43633 = n43632 ? n43631 : 1'b0;
  assign n43635 = din[8];
  assign n43636 = bus_adr == adri;
  assign n43637 = n43636 ? n43635 : 1'b0;
  assign n43639 = din[9];
  assign n43640 = bus_adr == adri;
  assign n43641 = n43640 ? n43639 : 1'b0;
  assign n43643 = din[10];
  assign n43644 = bus_adr == adri;
  assign n43645 = n43644 ? n43643 : 1'b0;
  assign n43647 = din[11];
  assign n43648 = bus_adr == adri;
  assign n43649 = n43648 ? n43647 : 1'b0;
  assign n43651 = din[12];
  assign n43652 = bus_adr == adri;
  assign n43653 = n43652 ? n43651 : 1'b0;
  assign n43655 = din[13];
  assign n43656 = bus_adr == adri;
  assign n43657 = n43656 ? n43655 : 1'b0;
  assign n43659 = din[14];
  assign n43660 = bus_adr == adri;
  assign n43661 = n43660 ? n43659 : 1'b0;
  assign n43663 = din[15];
  assign n43664 = bus_adr == adri;
  assign n43665 = n43664 ? n43663 : 1'b0;
  assign n43667 = din[16];
  assign n43668 = bus_adr == adri;
  assign n43669 = n43668 ? n43667 : 1'b0;
  assign n43671 = din[17];
  assign n43672 = bus_adr == adri;
  assign n43673 = n43672 ? n43671 : 1'b0;
  assign n43675 = din[18];
  assign n43676 = bus_adr == adri;
  assign n43677 = n43676 ? n43675 : 1'b0;
  assign n43679 = din[19];
  assign n43680 = bus_adr == adri;
  assign n43681 = n43680 ? n43679 : 1'b0;
  assign n43727 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n43681, n43677, n43673, n43669, n43665, n43661, n43657, n43653, n43649, n43645, n43641, n43637, n43633, n43629, n43625, n43621, n43617, n43613, n43609, n43605};
  assign n43728 = ws_step ? n43598 : dout_buffer;
  always @(posedge clk)
    n43729 <= n43728;
  initial
    n43729 = 20'b00000000000000000000;
endmodule

module wsu_ereg_4
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [6:0] din,
   output [6:0] dout,
   output written);
  wire [6:0] dout_buffer;
  wire [7:0] adri;
  wire n43511;
  wire n43512;
  wire n43513;
  wire n43514;
  wire n43515;
  wire n43516;
  wire n43517;
  wire n43518;
  wire n43519;
  wire [6:0] n43520;
  wire [6:0] n43521;
  wire [6:0] n43523;
  wire n43529;
  wire n43530;
  wire n43531;
  wire n43533;
  wire n43534;
  wire n43535;
  wire n43537;
  wire n43538;
  wire n43539;
  wire n43541;
  wire n43542;
  wire n43543;
  wire n43545;
  wire n43546;
  wire n43547;
  wire n43549;
  wire n43550;
  wire n43551;
  wire n43553;
  wire n43554;
  wire n43555;
  wire n43557;
  wire n43558;
  wire n43559;
  wire [7:0] n43562;
  wire [6:0] n43563;
  reg [6:0] n43564;
  assign bus_dout = n43562;
  assign dout = dout_buffer;
  assign written = n43531;
  assign dout_buffer = n43564;
  assign adri = 8'b10010011;
  assign n43511 = bus_adr == adri;
  assign n43512 = bus_wren & n43511;
  assign n43513 = bus_din[0];
  assign n43514 = bus_din[1];
  assign n43515 = bus_din[2];
  assign n43516 = bus_din[3];
  assign n43517 = bus_din[4];
  assign n43518 = bus_din[5];
  assign n43519 = bus_din[6];
  assign n43520 = {n43519, n43518, n43517, n43516, n43515, n43514, n43513};
  assign n43521 = n43512 ? n43520 : dout_buffer;
  assign n43523 = bus_rst ? 7'b0000000 : n43521;
  assign n43529 = bus_adr == adri;
  assign n43530 = bus_wren & n43529;
  assign n43531 = n43530 ? 1'b1 : 1'b0;
  assign n43533 = din[0];
  assign n43534 = bus_adr == adri;
  assign n43535 = n43534 ? n43533 : 1'b0;
  assign n43537 = din[1];
  assign n43538 = bus_adr == adri;
  assign n43539 = n43538 ? n43537 : 1'b0;
  assign n43541 = din[2];
  assign n43542 = bus_adr == adri;
  assign n43543 = n43542 ? n43541 : 1'b0;
  assign n43545 = din[3];
  assign n43546 = bus_adr == adri;
  assign n43547 = n43546 ? n43545 : 1'b0;
  assign n43549 = din[4];
  assign n43550 = bus_adr == adri;
  assign n43551 = n43550 ? n43549 : 1'b0;
  assign n43553 = din[5];
  assign n43554 = bus_adr == adri;
  assign n43555 = n43554 ? n43553 : 1'b0;
  assign n43557 = din[6];
  assign n43558 = bus_adr == adri;
  assign n43559 = n43558 ? n43557 : 1'b0;
  assign n43562 = {1'b0, n43559, n43555, n43551, n43547, n43543, n43539, n43535};
  assign n43563 = ws_step ? n43523 : dout_buffer;
  always @(posedge clk)
    n43564 <= n43563;
  initial
    n43564 = 7'b0000000;
endmodule

module wsu_ereg_5
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n43443;
  wire n43444;
  wire n43445;
  wire n43446;
  wire n43447;
  wire n43448;
  wire n43449;
  wire n43450;
  wire n43451;
  wire n43452;
  wire [7:0] n43453;
  wire [7:0] n43454;
  wire [7:0] n43456;
  wire n43462;
  wire n43463;
  wire n43464;
  wire n43466;
  wire n43467;
  wire n43468;
  wire n43470;
  wire n43471;
  wire n43472;
  wire n43474;
  wire n43475;
  wire n43476;
  wire n43478;
  wire n43479;
  wire n43480;
  wire n43482;
  wire n43483;
  wire n43484;
  wire n43486;
  wire n43487;
  wire n43488;
  wire n43490;
  wire n43491;
  wire n43492;
  wire n43494;
  wire n43495;
  wire n43496;
  wire [7:0] n43498;
  wire [7:0] n43499;
  reg [7:0] n43500;
  assign bus_dout = n43498;
  assign dout = dout_buffer;
  assign written = n43464;
  assign dout_buffer = n43500;
  assign adri = 8'b10010010;
  assign n43443 = bus_adr == adri;
  assign n43444 = bus_wren & n43443;
  assign n43445 = bus_din[0];
  assign n43446 = bus_din[1];
  assign n43447 = bus_din[2];
  assign n43448 = bus_din[3];
  assign n43449 = bus_din[4];
  assign n43450 = bus_din[5];
  assign n43451 = bus_din[6];
  assign n43452 = bus_din[7];
  assign n43453 = {n43452, n43451, n43450, n43449, n43448, n43447, n43446, n43445};
  assign n43454 = n43444 ? n43453 : dout_buffer;
  assign n43456 = bus_rst ? 8'b00000000 : n43454;
  assign n43462 = bus_adr == adri;
  assign n43463 = bus_wren & n43462;
  assign n43464 = n43463 ? 1'b1 : 1'b0;
  assign n43466 = din[0];
  assign n43467 = bus_adr == adri;
  assign n43468 = n43467 ? n43466 : 1'b0;
  assign n43470 = din[1];
  assign n43471 = bus_adr == adri;
  assign n43472 = n43471 ? n43470 : 1'b0;
  assign n43474 = din[2];
  assign n43475 = bus_adr == adri;
  assign n43476 = n43475 ? n43474 : 1'b0;
  assign n43478 = din[3];
  assign n43479 = bus_adr == adri;
  assign n43480 = n43479 ? n43478 : 1'b0;
  assign n43482 = din[4];
  assign n43483 = bus_adr == adri;
  assign n43484 = n43483 ? n43482 : 1'b0;
  assign n43486 = din[5];
  assign n43487 = bus_adr == adri;
  assign n43488 = n43487 ? n43486 : 1'b0;
  assign n43490 = din[6];
  assign n43491 = bus_adr == adri;
  assign n43492 = n43491 ? n43490 : 1'b0;
  assign n43494 = din[7];
  assign n43495 = bus_adr == adri;
  assign n43496 = n43495 ? n43494 : 1'b0;
  assign n43498 = {n43496, n43492, n43488, n43484, n43480, n43476, n43472, n43468};
  assign n43499 = ws_step ? n43456 : dout_buffer;
  always @(posedge clk)
    n43500 <= n43499;
  initial
    n43500 = 8'b00000000;
endmodule

module wsu_ereg_6
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [4:0] din,
   output [4:0] dout,
   output written);
  wire [4:0] dout_buffer;
  wire [7:0] adri;
  wire n43387;
  wire n43388;
  wire n43389;
  wire n43390;
  wire n43391;
  wire n43392;
  wire n43393;
  wire [4:0] n43394;
  wire [4:0] n43395;
  wire [4:0] n43397;
  wire n43403;
  wire n43404;
  wire n43405;
  wire n43407;
  wire n43408;
  wire n43409;
  wire n43411;
  wire n43412;
  wire n43413;
  wire n43415;
  wire n43416;
  wire n43417;
  wire n43419;
  wire n43420;
  wire n43421;
  wire n43423;
  wire n43424;
  wire n43425;
  wire [7:0] n43430;
  wire [4:0] n43431;
  reg [4:0] n43432;
  assign bus_dout = n43430;
  assign dout = dout_buffer;
  assign written = n43405;
  assign dout_buffer = n43432;
  assign adri = 8'b10001110;
  assign n43387 = bus_adr == adri;
  assign n43388 = bus_wren & n43387;
  assign n43389 = bus_din[0];
  assign n43390 = bus_din[1];
  assign n43391 = bus_din[2];
  assign n43392 = bus_din[3];
  assign n43393 = bus_din[4];
  assign n43394 = {n43393, n43392, n43391, n43390, n43389};
  assign n43395 = n43388 ? n43394 : dout_buffer;
  assign n43397 = bus_rst ? 5'b00000 : n43395;
  assign n43403 = bus_adr == adri;
  assign n43404 = bus_wren & n43403;
  assign n43405 = n43404 ? 1'b1 : 1'b0;
  assign n43407 = din[0];
  assign n43408 = bus_adr == adri;
  assign n43409 = n43408 ? n43407 : 1'b0;
  assign n43411 = din[1];
  assign n43412 = bus_adr == adri;
  assign n43413 = n43412 ? n43411 : 1'b0;
  assign n43415 = din[2];
  assign n43416 = bus_adr == adri;
  assign n43417 = n43416 ? n43415 : 1'b0;
  assign n43419 = din[3];
  assign n43420 = bus_adr == adri;
  assign n43421 = n43420 ? n43419 : 1'b0;
  assign n43423 = din[4];
  assign n43424 = bus_adr == adri;
  assign n43425 = n43424 ? n43423 : 1'b0;
  assign n43430 = {1'b0, 1'b0, 1'b0, n43425, n43421, n43417, n43413, n43409};
  assign n43431 = ws_step ? n43397 : dout_buffer;
  always @(posedge clk)
    n43432 <= n43431;
  initial
    n43432 = 5'b00000;
endmodule

module wsu_ereg_7
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n43319;
  wire n43320;
  wire n43321;
  wire n43322;
  wire n43323;
  wire n43324;
  wire n43325;
  wire n43326;
  wire n43327;
  wire n43328;
  wire [7:0] n43329;
  wire [7:0] n43330;
  wire [7:0] n43332;
  wire n43338;
  wire n43339;
  wire n43340;
  wire n43342;
  wire n43343;
  wire n43344;
  wire n43346;
  wire n43347;
  wire n43348;
  wire n43350;
  wire n43351;
  wire n43352;
  wire n43354;
  wire n43355;
  wire n43356;
  wire n43358;
  wire n43359;
  wire n43360;
  wire n43362;
  wire n43363;
  wire n43364;
  wire n43366;
  wire n43367;
  wire n43368;
  wire n43370;
  wire n43371;
  wire n43372;
  wire [7:0] n43374;
  wire [7:0] n43375;
  reg [7:0] n43376;
  assign bus_dout = n43374;
  assign dout = dout_buffer;
  assign written = n43340;
  assign dout_buffer = n43376;
  assign adri = 8'b10001011;
  assign n43319 = bus_adr == adri;
  assign n43320 = bus_wren & n43319;
  assign n43321 = bus_din[0];
  assign n43322 = bus_din[1];
  assign n43323 = bus_din[2];
  assign n43324 = bus_din[3];
  assign n43325 = bus_din[4];
  assign n43326 = bus_din[5];
  assign n43327 = bus_din[6];
  assign n43328 = bus_din[7];
  assign n43329 = {n43328, n43327, n43326, n43325, n43324, n43323, n43322, n43321};
  assign n43330 = n43320 ? n43329 : dout_buffer;
  assign n43332 = bus_rst ? 8'b00000000 : n43330;
  assign n43338 = bus_adr == adri;
  assign n43339 = bus_wren & n43338;
  assign n43340 = n43339 ? 1'b1 : 1'b0;
  assign n43342 = din[0];
  assign n43343 = bus_adr == adri;
  assign n43344 = n43343 ? n43342 : 1'b0;
  assign n43346 = din[1];
  assign n43347 = bus_adr == adri;
  assign n43348 = n43347 ? n43346 : 1'b0;
  assign n43350 = din[2];
  assign n43351 = bus_adr == adri;
  assign n43352 = n43351 ? n43350 : 1'b0;
  assign n43354 = din[3];
  assign n43355 = bus_adr == adri;
  assign n43356 = n43355 ? n43354 : 1'b0;
  assign n43358 = din[4];
  assign n43359 = bus_adr == adri;
  assign n43360 = n43359 ? n43358 : 1'b0;
  assign n43362 = din[5];
  assign n43363 = bus_adr == adri;
  assign n43364 = n43363 ? n43362 : 1'b0;
  assign n43366 = din[6];
  assign n43367 = bus_adr == adri;
  assign n43368 = n43367 ? n43366 : 1'b0;
  assign n43370 = din[7];
  assign n43371 = bus_adr == adri;
  assign n43372 = n43371 ? n43370 : 1'b0;
  assign n43374 = {n43372, n43368, n43364, n43360, n43356, n43352, n43348, n43344};
  assign n43375 = ws_step ? n43332 : dout_buffer;
  always @(posedge clk)
    n43376 <= n43375;
  initial
    n43376 = 8'b00000000;
endmodule

module wsu_ereg_8
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [2:0] din,
   output [2:0] dout,
   output written);
  wire [2:0] dout_buffer;
  wire [7:0] adri;
  wire n43271;
  wire n43272;
  wire n43273;
  wire n43274;
  wire n43275;
  wire [2:0] n43276;
  wire [2:0] n43277;
  wire [2:0] n43279;
  wire n43285;
  wire n43286;
  wire n43287;
  wire n43289;
  wire n43290;
  wire n43291;
  wire n43293;
  wire n43294;
  wire n43295;
  wire n43297;
  wire n43298;
  wire n43299;
  wire [7:0] n43306;
  wire [2:0] n43307;
  reg [2:0] n43308;
  assign bus_dout = n43306;
  assign dout = dout_buffer;
  assign written = n43287;
  assign dout_buffer = n43308;
  assign adri = 8'b10000111;
  assign n43271 = bus_adr == adri;
  assign n43272 = bus_wren & n43271;
  assign n43273 = bus_din[0];
  assign n43274 = bus_din[1];
  assign n43275 = bus_din[2];
  assign n43276 = {n43275, n43274, n43273};
  assign n43277 = n43272 ? n43276 : dout_buffer;
  assign n43279 = bus_rst ? 3'b000 : n43277;
  assign n43285 = bus_adr == adri;
  assign n43286 = bus_wren & n43285;
  assign n43287 = n43286 ? 1'b1 : 1'b0;
  assign n43289 = din[0];
  assign n43290 = bus_adr == adri;
  assign n43291 = n43290 ? n43289 : 1'b0;
  assign n43293 = din[1];
  assign n43294 = bus_adr == adri;
  assign n43295 = n43294 ? n43293 : 1'b0;
  assign n43297 = din[2];
  assign n43298 = bus_adr == adri;
  assign n43299 = n43298 ? n43297 : 1'b0;
  assign n43306 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n43299, n43295, n43291};
  assign n43307 = ws_step ? n43279 : dout_buffer;
  always @(posedge clk)
    n43308 <= n43307;
  initial
    n43308 = 3'b000;
endmodule

module wsu_ereg_9
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n43203;
  wire n43204;
  wire n43205;
  wire n43206;
  wire n43207;
  wire n43208;
  wire n43209;
  wire n43210;
  wire n43211;
  wire n43212;
  wire [7:0] n43213;
  wire [7:0] n43214;
  wire [7:0] n43216;
  wire n43222;
  wire n43223;
  wire n43224;
  wire n43226;
  wire n43227;
  wire n43228;
  wire n43230;
  wire n43231;
  wire n43232;
  wire n43234;
  wire n43235;
  wire n43236;
  wire n43238;
  wire n43239;
  wire n43240;
  wire n43242;
  wire n43243;
  wire n43244;
  wire n43246;
  wire n43247;
  wire n43248;
  wire n43250;
  wire n43251;
  wire n43252;
  wire n43254;
  wire n43255;
  wire n43256;
  wire [7:0] n43258;
  wire [7:0] n43259;
  reg [7:0] n43260;
  assign bus_dout = n43258;
  assign dout = dout_buffer;
  assign written = n43224;
  assign dout_buffer = n43260;
  assign adri = 8'b10000110;
  assign n43203 = bus_adr == adri;
  assign n43204 = bus_wren & n43203;
  assign n43205 = bus_din[0];
  assign n43206 = bus_din[1];
  assign n43207 = bus_din[2];
  assign n43208 = bus_din[3];
  assign n43209 = bus_din[4];
  assign n43210 = bus_din[5];
  assign n43211 = bus_din[6];
  assign n43212 = bus_din[7];
  assign n43213 = {n43212, n43211, n43210, n43209, n43208, n43207, n43206, n43205};
  assign n43214 = n43204 ? n43213 : dout_buffer;
  assign n43216 = bus_rst ? 8'b00000000 : n43214;
  assign n43222 = bus_adr == adri;
  assign n43223 = bus_wren & n43222;
  assign n43224 = n43223 ? 1'b1 : 1'b0;
  assign n43226 = din[0];
  assign n43227 = bus_adr == adri;
  assign n43228 = n43227 ? n43226 : 1'b0;
  assign n43230 = din[1];
  assign n43231 = bus_adr == adri;
  assign n43232 = n43231 ? n43230 : 1'b0;
  assign n43234 = din[2];
  assign n43235 = bus_adr == adri;
  assign n43236 = n43235 ? n43234 : 1'b0;
  assign n43238 = din[3];
  assign n43239 = bus_adr == adri;
  assign n43240 = n43239 ? n43238 : 1'b0;
  assign n43242 = din[4];
  assign n43243 = bus_adr == adri;
  assign n43244 = n43243 ? n43242 : 1'b0;
  assign n43246 = din[5];
  assign n43247 = bus_adr == adri;
  assign n43248 = n43247 ? n43246 : 1'b0;
  assign n43250 = din[6];
  assign n43251 = bus_adr == adri;
  assign n43252 = n43251 ? n43250 : 1'b0;
  assign n43254 = din[7];
  assign n43255 = bus_adr == adri;
  assign n43256 = n43255 ? n43254 : 1'b0;
  assign n43258 = {n43256, n43252, n43248, n43244, n43240, n43236, n43232, n43228};
  assign n43259 = ws_step ? n43216 : dout_buffer;
  always @(posedge clk)
    n43260 <= n43259;
  initial
    n43260 = 8'b00000000;
endmodule

module wsu_ereg_ss_2
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [10:0] din,
   output [10:0] dout);
  wire [10:0] dout_buffer;
  wire [6:0] adri;
  wire n43072;
  wire n43073;
  wire n43074;
  wire n43075;
  wire n43076;
  wire n43077;
  wire n43078;
  wire n43079;
  wire n43080;
  wire n43081;
  wire n43082;
  wire n43083;
  wire n43084;
  wire [10:0] n43085;
  wire [10:0] n43086;
  wire [10:0] n43088;
  wire n43093;
  wire n43094;
  wire n43095;
  wire n43097;
  wire n43098;
  wire n43099;
  wire n43101;
  wire n43102;
  wire n43103;
  wire n43105;
  wire n43106;
  wire n43107;
  wire n43109;
  wire n43110;
  wire n43111;
  wire n43113;
  wire n43114;
  wire n43115;
  wire n43117;
  wire n43118;
  wire n43119;
  wire n43121;
  wire n43122;
  wire n43123;
  wire n43125;
  wire n43126;
  wire n43127;
  wire n43129;
  wire n43130;
  wire n43131;
  wire n43133;
  wire n43134;
  wire n43135;
  wire [63:0] n43190;
  wire [10:0] n43191;
  reg [10:0] n43192;
  assign bus_dout = n43190;
  assign dout = dout_buffer;
  assign dout_buffer = n43192;
  assign adri = 7'b0001111;
  assign n43072 = bus_adr == adri;
  assign n43073 = bus_wren & n43072;
  assign n43074 = bus_din[0];
  assign n43075 = bus_din[1];
  assign n43076 = bus_din[2];
  assign n43077 = bus_din[3];
  assign n43078 = bus_din[4];
  assign n43079 = bus_din[5];
  assign n43080 = bus_din[6];
  assign n43081 = bus_din[7];
  assign n43082 = bus_din[8];
  assign n43083 = bus_din[9];
  assign n43084 = bus_din[10];
  assign n43085 = {n43084, n43083, n43082, n43081, n43080, n43079, n43078, n43077, n43076, n43075, n43074};
  assign n43086 = n43073 ? n43085 : dout_buffer;
  assign n43088 = bus_rst ? 11'b00000000000 : n43086;
  assign n43093 = din[0];
  assign n43094 = bus_adr == adri;
  assign n43095 = n43094 ? n43093 : 1'b0;
  assign n43097 = din[1];
  assign n43098 = bus_adr == adri;
  assign n43099 = n43098 ? n43097 : 1'b0;
  assign n43101 = din[2];
  assign n43102 = bus_adr == adri;
  assign n43103 = n43102 ? n43101 : 1'b0;
  assign n43105 = din[3];
  assign n43106 = bus_adr == adri;
  assign n43107 = n43106 ? n43105 : 1'b0;
  assign n43109 = din[4];
  assign n43110 = bus_adr == adri;
  assign n43111 = n43110 ? n43109 : 1'b0;
  assign n43113 = din[5];
  assign n43114 = bus_adr == adri;
  assign n43115 = n43114 ? n43113 : 1'b0;
  assign n43117 = din[6];
  assign n43118 = bus_adr == adri;
  assign n43119 = n43118 ? n43117 : 1'b0;
  assign n43121 = din[7];
  assign n43122 = bus_adr == adri;
  assign n43123 = n43122 ? n43121 : 1'b0;
  assign n43125 = din[8];
  assign n43126 = bus_adr == adri;
  assign n43127 = n43126 ? n43125 : 1'b0;
  assign n43129 = din[9];
  assign n43130 = bus_adr == adri;
  assign n43131 = n43130 ? n43129 : 1'b0;
  assign n43133 = din[10];
  assign n43134 = bus_adr == adri;
  assign n43135 = n43134 ? n43133 : 1'b0;
  assign n43190 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n43135, n43131, n43127, n43123, n43119, n43115, n43111, n43107, n43103, n43099, n43095};
  assign n43191 = ws_step ? n43088 : dout_buffer;
  always @(posedge clk)
    n43192 <= n43191;
  initial
    n43192 = 11'b00000000000;
endmodule

module wsu_ereg_10
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [4:0] din,
   output [4:0] dout,
   output written);
  wire [4:0] dout_buffer;
  wire [7:0] adri;
  wire n43018;
  wire n43019;
  wire n43020;
  wire n43021;
  wire n43022;
  wire n43023;
  wire n43024;
  wire [4:0] n43025;
  wire [4:0] n43026;
  wire [4:0] n43028;
  wire n43034;
  wire n43035;
  wire n43036;
  wire n43038;
  wire n43039;
  wire n43040;
  wire n43042;
  wire n43043;
  wire n43044;
  wire n43046;
  wire n43047;
  wire n43048;
  wire n43050;
  wire n43051;
  wire n43052;
  wire n43054;
  wire n43055;
  wire n43056;
  wire [7:0] n43061;
  wire [4:0] n43062;
  reg [4:0] n43063;
  assign bus_dout = n43061;
  assign dout = dout_buffer;
  assign written = n43036;
  assign dout_buffer = n43063;
  assign adri = 8'b10001101;
  assign n43018 = bus_adr == adri;
  assign n43019 = bus_wren & n43018;
  assign n43020 = bus_din[0];
  assign n43021 = bus_din[1];
  assign n43022 = bus_din[2];
  assign n43023 = bus_din[3];
  assign n43024 = bus_din[4];
  assign n43025 = {n43024, n43023, n43022, n43021, n43020};
  assign n43026 = n43019 ? n43025 : dout_buffer;
  assign n43028 = bus_rst ? 5'b00000 : n43026;
  assign n43034 = bus_adr == adri;
  assign n43035 = bus_wren & n43034;
  assign n43036 = n43035 ? 1'b1 : 1'b0;
  assign n43038 = din[0];
  assign n43039 = bus_adr == adri;
  assign n43040 = n43039 ? n43038 : 1'b0;
  assign n43042 = din[1];
  assign n43043 = bus_adr == adri;
  assign n43044 = n43043 ? n43042 : 1'b0;
  assign n43046 = din[2];
  assign n43047 = bus_adr == adri;
  assign n43048 = n43047 ? n43046 : 1'b0;
  assign n43050 = din[3];
  assign n43051 = bus_adr == adri;
  assign n43052 = n43051 ? n43050 : 1'b0;
  assign n43054 = din[4];
  assign n43055 = bus_adr == adri;
  assign n43056 = n43055 ? n43054 : 1'b0;
  assign n43061 = {1'b0, 1'b0, 1'b0, n43056, n43052, n43048, n43044, n43040};
  assign n43062 = ws_step ? n43028 : dout_buffer;
  always @(posedge clk)
    n43063 <= n43062;
  initial
    n43063 = 5'b00000;
endmodule

module wsu_ereg_11
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n42950;
  wire n42951;
  wire n42952;
  wire n42953;
  wire n42954;
  wire n42955;
  wire n42956;
  wire n42957;
  wire n42958;
  wire n42959;
  wire [7:0] n42960;
  wire [7:0] n42961;
  wire [7:0] n42963;
  wire n42969;
  wire n42970;
  wire n42971;
  wire n42973;
  wire n42974;
  wire n42975;
  wire n42977;
  wire n42978;
  wire n42979;
  wire n42981;
  wire n42982;
  wire n42983;
  wire n42985;
  wire n42986;
  wire n42987;
  wire n42989;
  wire n42990;
  wire n42991;
  wire n42993;
  wire n42994;
  wire n42995;
  wire n42997;
  wire n42998;
  wire n42999;
  wire n43001;
  wire n43002;
  wire n43003;
  wire [7:0] n43005;
  wire [7:0] n43006;
  reg [7:0] n43007;
  assign bus_dout = n43005;
  assign dout = dout_buffer;
  assign written = n42971;
  assign dout_buffer = n43007;
  assign adri = 8'b10001100;
  assign n42950 = bus_adr == adri;
  assign n42951 = bus_wren & n42950;
  assign n42952 = bus_din[0];
  assign n42953 = bus_din[1];
  assign n42954 = bus_din[2];
  assign n42955 = bus_din[3];
  assign n42956 = bus_din[4];
  assign n42957 = bus_din[5];
  assign n42958 = bus_din[6];
  assign n42959 = bus_din[7];
  assign n42960 = {n42959, n42958, n42957, n42956, n42955, n42954, n42953, n42952};
  assign n42961 = n42951 ? n42960 : dout_buffer;
  assign n42963 = bus_rst ? 8'b00000000 : n42961;
  assign n42969 = bus_adr == adri;
  assign n42970 = bus_wren & n42969;
  assign n42971 = n42970 ? 1'b1 : 1'b0;
  assign n42973 = din[0];
  assign n42974 = bus_adr == adri;
  assign n42975 = n42974 ? n42973 : 1'b0;
  assign n42977 = din[1];
  assign n42978 = bus_adr == adri;
  assign n42979 = n42978 ? n42977 : 1'b0;
  assign n42981 = din[2];
  assign n42982 = bus_adr == adri;
  assign n42983 = n42982 ? n42981 : 1'b0;
  assign n42985 = din[3];
  assign n42986 = bus_adr == adri;
  assign n42987 = n42986 ? n42985 : 1'b0;
  assign n42989 = din[4];
  assign n42990 = bus_adr == adri;
  assign n42991 = n42990 ? n42989 : 1'b0;
  assign n42993 = din[5];
  assign n42994 = bus_adr == adri;
  assign n42995 = n42994 ? n42993 : 1'b0;
  assign n42997 = din[6];
  assign n42998 = bus_adr == adri;
  assign n42999 = n42998 ? n42997 : 1'b0;
  assign n43001 = din[7];
  assign n43002 = bus_adr == adri;
  assign n43003 = n43002 ? n43001 : 1'b0;
  assign n43005 = {n43003, n42999, n42995, n42991, n42987, n42983, n42979, n42975};
  assign n43006 = ws_step ? n42963 : dout_buffer;
  always @(posedge clk)
    n43007 <= n43006;
  initial
    n43007 = 8'b00000000;
endmodule

module wsu_ereg_12
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n42882;
  wire n42883;
  wire n42884;
  wire n42885;
  wire n42886;
  wire n42887;
  wire n42888;
  wire n42889;
  wire n42890;
  wire n42891;
  wire [7:0] n42892;
  wire [7:0] n42893;
  wire [7:0] n42895;
  wire n42901;
  wire n42902;
  wire n42903;
  wire n42905;
  wire n42906;
  wire n42907;
  wire n42909;
  wire n42910;
  wire n42911;
  wire n42913;
  wire n42914;
  wire n42915;
  wire n42917;
  wire n42918;
  wire n42919;
  wire n42921;
  wire n42922;
  wire n42923;
  wire n42925;
  wire n42926;
  wire n42927;
  wire n42929;
  wire n42930;
  wire n42931;
  wire n42933;
  wire n42934;
  wire n42935;
  wire [7:0] n42937;
  wire [7:0] n42938;
  reg [7:0] n42939;
  assign bus_dout = n42937;
  assign dout = dout_buffer;
  assign written = n42903;
  assign dout_buffer = n42939;
  assign adri = 8'b10001010;
  assign n42882 = bus_adr == adri;
  assign n42883 = bus_wren & n42882;
  assign n42884 = bus_din[0];
  assign n42885 = bus_din[1];
  assign n42886 = bus_din[2];
  assign n42887 = bus_din[3];
  assign n42888 = bus_din[4];
  assign n42889 = bus_din[5];
  assign n42890 = bus_din[6];
  assign n42891 = bus_din[7];
  assign n42892 = {n42891, n42890, n42889, n42888, n42887, n42886, n42885, n42884};
  assign n42893 = n42883 ? n42892 : dout_buffer;
  assign n42895 = bus_rst ? 8'b00000000 : n42893;
  assign n42901 = bus_adr == adri;
  assign n42902 = bus_wren & n42901;
  assign n42903 = n42902 ? 1'b1 : 1'b0;
  assign n42905 = din[0];
  assign n42906 = bus_adr == adri;
  assign n42907 = n42906 ? n42905 : 1'b0;
  assign n42909 = din[1];
  assign n42910 = bus_adr == adri;
  assign n42911 = n42910 ? n42909 : 1'b0;
  assign n42913 = din[2];
  assign n42914 = bus_adr == adri;
  assign n42915 = n42914 ? n42913 : 1'b0;
  assign n42917 = din[3];
  assign n42918 = bus_adr == adri;
  assign n42919 = n42918 ? n42917 : 1'b0;
  assign n42921 = din[4];
  assign n42922 = bus_adr == adri;
  assign n42923 = n42922 ? n42921 : 1'b0;
  assign n42925 = din[5];
  assign n42926 = bus_adr == adri;
  assign n42927 = n42926 ? n42925 : 1'b0;
  assign n42929 = din[6];
  assign n42930 = bus_adr == adri;
  assign n42931 = n42930 ? n42929 : 1'b0;
  assign n42933 = din[7];
  assign n42934 = bus_adr == adri;
  assign n42935 = n42934 ? n42933 : 1'b0;
  assign n42937 = {n42935, n42931, n42927, n42923, n42919, n42915, n42911, n42907};
  assign n42938 = ws_step ? n42895 : dout_buffer;
  always @(posedge clk)
    n42939 <= n42938;
  initial
    n42939 = 8'b00000000;
endmodule

module wsu_ereg_13
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [2:0] din,
   output [2:0] dout,
   output written);
  wire [2:0] dout_buffer;
  wire [7:0] adri;
  wire n42834;
  wire n42835;
  wire n42836;
  wire n42837;
  wire n42838;
  wire [2:0] n42839;
  wire [2:0] n42840;
  wire [2:0] n42842;
  wire n42848;
  wire n42849;
  wire n42850;
  wire n42852;
  wire n42853;
  wire n42854;
  wire n42856;
  wire n42857;
  wire n42858;
  wire n42860;
  wire n42861;
  wire n42862;
  wire [7:0] n42869;
  wire [2:0] n42870;
  reg [2:0] n42871;
  assign bus_dout = n42869;
  assign dout = dout_buffer;
  assign written = n42850;
  assign dout_buffer = n42871;
  assign adri = 8'b10000101;
  assign n42834 = bus_adr == adri;
  assign n42835 = bus_wren & n42834;
  assign n42836 = bus_din[0];
  assign n42837 = bus_din[1];
  assign n42838 = bus_din[2];
  assign n42839 = {n42838, n42837, n42836};
  assign n42840 = n42835 ? n42839 : dout_buffer;
  assign n42842 = bus_rst ? 3'b000 : n42840;
  assign n42848 = bus_adr == adri;
  assign n42849 = bus_wren & n42848;
  assign n42850 = n42849 ? 1'b1 : 1'b0;
  assign n42852 = din[0];
  assign n42853 = bus_adr == adri;
  assign n42854 = n42853 ? n42852 : 1'b0;
  assign n42856 = din[1];
  assign n42857 = bus_adr == adri;
  assign n42858 = n42857 ? n42856 : 1'b0;
  assign n42860 = din[2];
  assign n42861 = bus_adr == adri;
  assign n42862 = n42861 ? n42860 : 1'b0;
  assign n42869 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n42862, n42858, n42854};
  assign n42870 = ws_step ? n42842 : dout_buffer;
  always @(posedge clk)
    n42871 <= n42870;
  initial
    n42871 = 3'b000;
endmodule

module wsu_ereg_14
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n42766;
  wire n42767;
  wire n42768;
  wire n42769;
  wire n42770;
  wire n42771;
  wire n42772;
  wire n42773;
  wire n42774;
  wire n42775;
  wire [7:0] n42776;
  wire [7:0] n42777;
  wire [7:0] n42779;
  wire n42785;
  wire n42786;
  wire n42787;
  wire n42789;
  wire n42790;
  wire n42791;
  wire n42793;
  wire n42794;
  wire n42795;
  wire n42797;
  wire n42798;
  wire n42799;
  wire n42801;
  wire n42802;
  wire n42803;
  wire n42805;
  wire n42806;
  wire n42807;
  wire n42809;
  wire n42810;
  wire n42811;
  wire n42813;
  wire n42814;
  wire n42815;
  wire n42817;
  wire n42818;
  wire n42819;
  wire [7:0] n42821;
  wire [7:0] n42822;
  reg [7:0] n42823;
  assign bus_dout = n42821;
  assign dout = dout_buffer;
  assign written = n42787;
  assign dout_buffer = n42823;
  assign adri = 8'b10000100;
  assign n42766 = bus_adr == adri;
  assign n42767 = bus_wren & n42766;
  assign n42768 = bus_din[0];
  assign n42769 = bus_din[1];
  assign n42770 = bus_din[2];
  assign n42771 = bus_din[3];
  assign n42772 = bus_din[4];
  assign n42773 = bus_din[5];
  assign n42774 = bus_din[6];
  assign n42775 = bus_din[7];
  assign n42776 = {n42775, n42774, n42773, n42772, n42771, n42770, n42769, n42768};
  assign n42777 = n42767 ? n42776 : dout_buffer;
  assign n42779 = bus_rst ? 8'b00000000 : n42777;
  assign n42785 = bus_adr == adri;
  assign n42786 = bus_wren & n42785;
  assign n42787 = n42786 ? 1'b1 : 1'b0;
  assign n42789 = din[0];
  assign n42790 = bus_adr == adri;
  assign n42791 = n42790 ? n42789 : 1'b0;
  assign n42793 = din[1];
  assign n42794 = bus_adr == adri;
  assign n42795 = n42794 ? n42793 : 1'b0;
  assign n42797 = din[2];
  assign n42798 = bus_adr == adri;
  assign n42799 = n42798 ? n42797 : 1'b0;
  assign n42801 = din[3];
  assign n42802 = bus_adr == adri;
  assign n42803 = n42802 ? n42801 : 1'b0;
  assign n42805 = din[4];
  assign n42806 = bus_adr == adri;
  assign n42807 = n42806 ? n42805 : 1'b0;
  assign n42809 = din[5];
  assign n42810 = bus_adr == adri;
  assign n42811 = n42810 ? n42809 : 1'b0;
  assign n42813 = din[6];
  assign n42814 = bus_adr == adri;
  assign n42815 = n42814 ? n42813 : 1'b0;
  assign n42817 = din[7];
  assign n42818 = bus_adr == adri;
  assign n42819 = n42818 ? n42817 : 1'b0;
  assign n42821 = {n42819, n42815, n42811, n42807, n42803, n42799, n42795, n42791};
  assign n42822 = ws_step ? n42779 : dout_buffer;
  always @(posedge clk)
    n42823 <= n42822;
  initial
    n42823 = 8'b00000000;
endmodule

module wsu_ereg_15
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [7:0] adri;
  wire n42714;
  wire n42715;
  wire n42716;
  wire n42717;
  wire n42718;
  wire n42719;
  wire [3:0] n42720;
  wire [3:0] n42721;
  wire [3:0] n42723;
  wire n42729;
  wire n42730;
  wire n42731;
  wire n42733;
  wire n42734;
  wire n42735;
  wire n42737;
  wire n42738;
  wire n42739;
  wire n42741;
  wire n42742;
  wire n42743;
  wire n42745;
  wire n42746;
  wire n42747;
  wire [7:0] n42753;
  wire [3:0] n42754;
  reg [3:0] n42755;
  assign bus_dout = n42753;
  assign dout = dout_buffer;
  assign written = n42731;
  assign dout_buffer = n42755;
  assign adri = 8'b10010100;
  assign n42714 = bus_adr == adri;
  assign n42715 = bus_wren & n42714;
  assign n42716 = bus_din[0];
  assign n42717 = bus_din[1];
  assign n42718 = bus_din[2];
  assign n42719 = bus_din[3];
  assign n42720 = {n42719, n42718, n42717, n42716};
  assign n42721 = n42715 ? n42720 : dout_buffer;
  assign n42723 = bus_rst ? 4'b0000 : n42721;
  assign n42729 = bus_adr == adri;
  assign n42730 = bus_wren & n42729;
  assign n42731 = n42730 ? 1'b1 : 1'b0;
  assign n42733 = din[0];
  assign n42734 = bus_adr == adri;
  assign n42735 = n42734 ? n42733 : 1'b0;
  assign n42737 = din[1];
  assign n42738 = bus_adr == adri;
  assign n42739 = n42738 ? n42737 : 1'b0;
  assign n42741 = din[2];
  assign n42742 = bus_adr == adri;
  assign n42743 = n42742 ? n42741 : 1'b0;
  assign n42745 = din[3];
  assign n42746 = bus_adr == adri;
  assign n42747 = n42746 ? n42745 : 1'b0;
  assign n42753 = {1'b0, 1'b0, 1'b0, 1'b0, n42747, n42743, n42739, n42735};
  assign n42754 = ws_step ? n42723 : dout_buffer;
  always @(posedge clk)
    n42755 <= n42754;
  initial
    n42755 = 4'b0000;
endmodule

module wsu_ereg_16
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n42646;
  wire n42647;
  wire n42648;
  wire n42649;
  wire n42650;
  wire n42651;
  wire n42652;
  wire n42653;
  wire n42654;
  wire n42655;
  wire [7:0] n42656;
  wire [7:0] n42657;
  wire [7:0] n42659;
  wire n42665;
  wire n42666;
  wire n42667;
  wire n42669;
  wire n42670;
  wire n42671;
  wire n42673;
  wire n42674;
  wire n42675;
  wire n42677;
  wire n42678;
  wire n42679;
  wire n42681;
  wire n42682;
  wire n42683;
  wire n42685;
  wire n42686;
  wire n42687;
  wire n42689;
  wire n42690;
  wire n42691;
  wire n42693;
  wire n42694;
  wire n42695;
  wire n42697;
  wire n42698;
  wire n42699;
  wire [7:0] n42701;
  wire [7:0] n42702;
  reg [7:0] n42703;
  assign bus_dout = n42701;
  assign dout = dout_buffer;
  assign written = n42667;
  assign dout_buffer = n42703;
  assign adri = 8'b10001001;
  assign n42646 = bus_adr == adri;
  assign n42647 = bus_wren & n42646;
  assign n42648 = bus_din[0];
  assign n42649 = bus_din[1];
  assign n42650 = bus_din[2];
  assign n42651 = bus_din[3];
  assign n42652 = bus_din[4];
  assign n42653 = bus_din[5];
  assign n42654 = bus_din[6];
  assign n42655 = bus_din[7];
  assign n42656 = {n42655, n42654, n42653, n42652, n42651, n42650, n42649, n42648};
  assign n42657 = n42647 ? n42656 : dout_buffer;
  assign n42659 = bus_rst ? 8'b00000000 : n42657;
  assign n42665 = bus_adr == adri;
  assign n42666 = bus_wren & n42665;
  assign n42667 = n42666 ? 1'b1 : 1'b0;
  assign n42669 = din[0];
  assign n42670 = bus_adr == adri;
  assign n42671 = n42670 ? n42669 : 1'b0;
  assign n42673 = din[1];
  assign n42674 = bus_adr == adri;
  assign n42675 = n42674 ? n42673 : 1'b0;
  assign n42677 = din[2];
  assign n42678 = bus_adr == adri;
  assign n42679 = n42678 ? n42677 : 1'b0;
  assign n42681 = din[3];
  assign n42682 = bus_adr == adri;
  assign n42683 = n42682 ? n42681 : 1'b0;
  assign n42685 = din[4];
  assign n42686 = bus_adr == adri;
  assign n42687 = n42686 ? n42685 : 1'b0;
  assign n42689 = din[5];
  assign n42690 = bus_adr == adri;
  assign n42691 = n42690 ? n42689 : 1'b0;
  assign n42693 = din[6];
  assign n42694 = bus_adr == adri;
  assign n42695 = n42694 ? n42693 : 1'b0;
  assign n42697 = din[7];
  assign n42698 = bus_adr == adri;
  assign n42699 = n42698 ? n42697 : 1'b0;
  assign n42701 = {n42699, n42695, n42691, n42687, n42683, n42679, n42675, n42671};
  assign n42702 = ws_step ? n42659 : dout_buffer;
  always @(posedge clk)
    n42703 <= n42702;
  initial
    n42703 = 8'b00000000;
endmodule

module wsu_ereg_17
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [2:0] din,
   output [2:0] dout,
   output written);
  wire [2:0] dout_buffer;
  wire [7:0] adri;
  wire n42598;
  wire n42599;
  wire n42600;
  wire n42601;
  wire n42602;
  wire [2:0] n42603;
  wire [2:0] n42604;
  wire [2:0] n42606;
  wire n42612;
  wire n42613;
  wire n42614;
  wire n42616;
  wire n42617;
  wire n42618;
  wire n42620;
  wire n42621;
  wire n42622;
  wire n42624;
  wire n42625;
  wire n42626;
  wire [7:0] n42633;
  wire [2:0] n42634;
  reg [2:0] n42635;
  assign bus_dout = n42633;
  assign dout = dout_buffer;
  assign written = n42614;
  assign dout_buffer = n42635;
  assign adri = 8'b10000011;
  assign n42598 = bus_adr == adri;
  assign n42599 = bus_wren & n42598;
  assign n42600 = bus_din[0];
  assign n42601 = bus_din[1];
  assign n42602 = bus_din[2];
  assign n42603 = {n42602, n42601, n42600};
  assign n42604 = n42599 ? n42603 : dout_buffer;
  assign n42606 = bus_rst ? 3'b000 : n42604;
  assign n42612 = bus_adr == adri;
  assign n42613 = bus_wren & n42612;
  assign n42614 = n42613 ? 1'b1 : 1'b0;
  assign n42616 = din[0];
  assign n42617 = bus_adr == adri;
  assign n42618 = n42617 ? n42616 : 1'b0;
  assign n42620 = din[1];
  assign n42621 = bus_adr == adri;
  assign n42622 = n42621 ? n42620 : 1'b0;
  assign n42624 = din[2];
  assign n42625 = bus_adr == adri;
  assign n42626 = n42625 ? n42624 : 1'b0;
  assign n42633 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n42626, n42622, n42618};
  assign n42634 = ws_step ? n42606 : dout_buffer;
  always @(posedge clk)
    n42635 <= n42634;
  initial
    n42635 = 3'b000;
endmodule

module wsu_ereg_18
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n42530;
  wire n42531;
  wire n42532;
  wire n42533;
  wire n42534;
  wire n42535;
  wire n42536;
  wire n42537;
  wire n42538;
  wire n42539;
  wire [7:0] n42540;
  wire [7:0] n42541;
  wire [7:0] n42543;
  wire n42549;
  wire n42550;
  wire n42551;
  wire n42553;
  wire n42554;
  wire n42555;
  wire n42557;
  wire n42558;
  wire n42559;
  wire n42561;
  wire n42562;
  wire n42563;
  wire n42565;
  wire n42566;
  wire n42567;
  wire n42569;
  wire n42570;
  wire n42571;
  wire n42573;
  wire n42574;
  wire n42575;
  wire n42577;
  wire n42578;
  wire n42579;
  wire n42581;
  wire n42582;
  wire n42583;
  wire [7:0] n42585;
  wire [7:0] n42586;
  reg [7:0] n42587;
  assign bus_dout = n42585;
  assign dout = dout_buffer;
  assign written = n42551;
  assign dout_buffer = n42587;
  assign adri = 8'b10000010;
  assign n42530 = bus_adr == adri;
  assign n42531 = bus_wren & n42530;
  assign n42532 = bus_din[0];
  assign n42533 = bus_din[1];
  assign n42534 = bus_din[2];
  assign n42535 = bus_din[3];
  assign n42536 = bus_din[4];
  assign n42537 = bus_din[5];
  assign n42538 = bus_din[6];
  assign n42539 = bus_din[7];
  assign n42540 = {n42539, n42538, n42537, n42536, n42535, n42534, n42533, n42532};
  assign n42541 = n42531 ? n42540 : dout_buffer;
  assign n42543 = bus_rst ? 8'b00000000 : n42541;
  assign n42549 = bus_adr == adri;
  assign n42550 = bus_wren & n42549;
  assign n42551 = n42550 ? 1'b1 : 1'b0;
  assign n42553 = din[0];
  assign n42554 = bus_adr == adri;
  assign n42555 = n42554 ? n42553 : 1'b0;
  assign n42557 = din[1];
  assign n42558 = bus_adr == adri;
  assign n42559 = n42558 ? n42557 : 1'b0;
  assign n42561 = din[2];
  assign n42562 = bus_adr == adri;
  assign n42563 = n42562 ? n42561 : 1'b0;
  assign n42565 = din[3];
  assign n42566 = bus_adr == adri;
  assign n42567 = n42566 ? n42565 : 1'b0;
  assign n42569 = din[4];
  assign n42570 = bus_adr == adri;
  assign n42571 = n42570 ? n42569 : 1'b0;
  assign n42573 = din[5];
  assign n42574 = bus_adr == adri;
  assign n42575 = n42574 ? n42573 : 1'b0;
  assign n42577 = din[6];
  assign n42578 = bus_adr == adri;
  assign n42579 = n42578 ? n42577 : 1'b0;
  assign n42581 = din[7];
  assign n42582 = bus_adr == adri;
  assign n42583 = n42582 ? n42581 : 1'b0;
  assign n42585 = {n42583, n42579, n42575, n42571, n42567, n42563, n42559, n42555};
  assign n42586 = ws_step ? n42543 : dout_buffer;
  always @(posedge clk)
    n42587 <= n42586;
  initial
    n42587 = 8'b00000000;
endmodule

module wsu_ereg_19
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n42462;
  wire n42463;
  wire n42464;
  wire n42465;
  wire n42466;
  wire n42467;
  wire n42468;
  wire n42469;
  wire n42470;
  wire n42471;
  wire [7:0] n42472;
  wire [7:0] n42473;
  wire [7:0] n42475;
  wire n42481;
  wire n42482;
  wire n42483;
  wire n42485;
  wire n42486;
  wire n42487;
  wire n42489;
  wire n42490;
  wire n42491;
  wire n42493;
  wire n42494;
  wire n42495;
  wire n42497;
  wire n42498;
  wire n42499;
  wire n42501;
  wire n42502;
  wire n42503;
  wire n42505;
  wire n42506;
  wire n42507;
  wire n42509;
  wire n42510;
  wire n42511;
  wire n42513;
  wire n42514;
  wire n42515;
  wire [7:0] n42517;
  wire [7:0] n42518;
  reg [7:0] n42519;
  assign bus_dout = n42517;
  assign dout = dout_buffer;
  assign written = n42483;
  assign dout_buffer = n42519;
  assign adri = 8'b10001000;
  assign n42462 = bus_adr == adri;
  assign n42463 = bus_wren & n42462;
  assign n42464 = bus_din[0];
  assign n42465 = bus_din[1];
  assign n42466 = bus_din[2];
  assign n42467 = bus_din[3];
  assign n42468 = bus_din[4];
  assign n42469 = bus_din[5];
  assign n42470 = bus_din[6];
  assign n42471 = bus_din[7];
  assign n42472 = {n42471, n42470, n42469, n42468, n42467, n42466, n42465, n42464};
  assign n42473 = n42463 ? n42472 : dout_buffer;
  assign n42475 = bus_rst ? 8'b00000000 : n42473;
  assign n42481 = bus_adr == adri;
  assign n42482 = bus_wren & n42481;
  assign n42483 = n42482 ? 1'b1 : 1'b0;
  assign n42485 = din[0];
  assign n42486 = bus_adr == adri;
  assign n42487 = n42486 ? n42485 : 1'b0;
  assign n42489 = din[1];
  assign n42490 = bus_adr == adri;
  assign n42491 = n42490 ? n42489 : 1'b0;
  assign n42493 = din[2];
  assign n42494 = bus_adr == adri;
  assign n42495 = n42494 ? n42493 : 1'b0;
  assign n42497 = din[3];
  assign n42498 = bus_adr == adri;
  assign n42499 = n42498 ? n42497 : 1'b0;
  assign n42501 = din[4];
  assign n42502 = bus_adr == adri;
  assign n42503 = n42502 ? n42501 : 1'b0;
  assign n42505 = din[5];
  assign n42506 = bus_adr == adri;
  assign n42507 = n42506 ? n42505 : 1'b0;
  assign n42509 = din[6];
  assign n42510 = bus_adr == adri;
  assign n42511 = n42510 ? n42509 : 1'b0;
  assign n42513 = din[7];
  assign n42514 = bus_adr == adri;
  assign n42515 = n42514 ? n42513 : 1'b0;
  assign n42517 = {n42515, n42511, n42507, n42503, n42499, n42495, n42491, n42487};
  assign n42518 = ws_step ? n42475 : dout_buffer;
  always @(posedge clk)
    n42519 <= n42518;
  initial
    n42519 = 8'b00000000;
endmodule

module wsu_ereg_20
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [2:0] din,
   output [2:0] dout,
   output written);
  wire [2:0] dout_buffer;
  wire [7:0] adri;
  wire n42414;
  wire n42415;
  wire n42416;
  wire n42417;
  wire n42418;
  wire [2:0] n42419;
  wire [2:0] n42420;
  wire [2:0] n42422;
  wire n42428;
  wire n42429;
  wire n42430;
  wire n42432;
  wire n42433;
  wire n42434;
  wire n42436;
  wire n42437;
  wire n42438;
  wire n42440;
  wire n42441;
  wire n42442;
  wire [7:0] n42449;
  wire [2:0] n42450;
  reg [2:0] n42451;
  assign bus_dout = n42449;
  assign dout = dout_buffer;
  assign written = n42430;
  assign dout_buffer = n42451;
  assign adri = 8'b10000001;
  assign n42414 = bus_adr == adri;
  assign n42415 = bus_wren & n42414;
  assign n42416 = bus_din[0];
  assign n42417 = bus_din[1];
  assign n42418 = bus_din[2];
  assign n42419 = {n42418, n42417, n42416};
  assign n42420 = n42415 ? n42419 : dout_buffer;
  assign n42422 = bus_rst ? 3'b000 : n42420;
  assign n42428 = bus_adr == adri;
  assign n42429 = bus_wren & n42428;
  assign n42430 = n42429 ? 1'b1 : 1'b0;
  assign n42432 = din[0];
  assign n42433 = bus_adr == adri;
  assign n42434 = n42433 ? n42432 : 1'b0;
  assign n42436 = din[1];
  assign n42437 = bus_adr == adri;
  assign n42438 = n42437 ? n42436 : 1'b0;
  assign n42440 = din[2];
  assign n42441 = bus_adr == adri;
  assign n42442 = n42441 ? n42440 : 1'b0;
  assign n42449 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n42442, n42438, n42434};
  assign n42450 = ws_step ? n42422 : dout_buffer;
  always @(posedge clk)
    n42451 <= n42450;
  initial
    n42451 = 3'b000;
endmodule

module wsu_ereg_21
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n42346;
  wire n42347;
  wire n42348;
  wire n42349;
  wire n42350;
  wire n42351;
  wire n42352;
  wire n42353;
  wire n42354;
  wire n42355;
  wire [7:0] n42356;
  wire [7:0] n42357;
  wire [7:0] n42359;
  wire n42365;
  wire n42366;
  wire n42367;
  wire n42369;
  wire n42370;
  wire n42371;
  wire n42373;
  wire n42374;
  wire n42375;
  wire n42377;
  wire n42378;
  wire n42379;
  wire n42381;
  wire n42382;
  wire n42383;
  wire n42385;
  wire n42386;
  wire n42387;
  wire n42389;
  wire n42390;
  wire n42391;
  wire n42393;
  wire n42394;
  wire n42395;
  wire n42397;
  wire n42398;
  wire n42399;
  wire [7:0] n42401;
  wire [7:0] n42402;
  reg [7:0] n42403;
  assign bus_dout = n42401;
  assign dout = dout_buffer;
  assign written = n42367;
  assign dout_buffer = n42403;
  assign adri = 8'b10000000;
  assign n42346 = bus_adr == adri;
  assign n42347 = bus_wren & n42346;
  assign n42348 = bus_din[0];
  assign n42349 = bus_din[1];
  assign n42350 = bus_din[2];
  assign n42351 = bus_din[3];
  assign n42352 = bus_din[4];
  assign n42353 = bus_din[5];
  assign n42354 = bus_din[6];
  assign n42355 = bus_din[7];
  assign n42356 = {n42355, n42354, n42353, n42352, n42351, n42350, n42349, n42348};
  assign n42357 = n42347 ? n42356 : dout_buffer;
  assign n42359 = bus_rst ? 8'b00000000 : n42357;
  assign n42365 = bus_adr == adri;
  assign n42366 = bus_wren & n42365;
  assign n42367 = n42366 ? 1'b1 : 1'b0;
  assign n42369 = din[0];
  assign n42370 = bus_adr == adri;
  assign n42371 = n42370 ? n42369 : 1'b0;
  assign n42373 = din[1];
  assign n42374 = bus_adr == adri;
  assign n42375 = n42374 ? n42373 : 1'b0;
  assign n42377 = din[2];
  assign n42378 = bus_adr == adri;
  assign n42379 = n42378 ? n42377 : 1'b0;
  assign n42381 = din[3];
  assign n42382 = bus_adr == adri;
  assign n42383 = n42382 ? n42381 : 1'b0;
  assign n42385 = din[4];
  assign n42386 = bus_adr == adri;
  assign n42387 = n42386 ? n42385 : 1'b0;
  assign n42389 = din[5];
  assign n42390 = bus_adr == adri;
  assign n42391 = n42390 ? n42389 : 1'b0;
  assign n42393 = din[6];
  assign n42394 = bus_adr == adri;
  assign n42395 = n42394 ? n42393 : 1'b0;
  assign n42397 = din[7];
  assign n42398 = bus_adr == adri;
  assign n42399 = n42398 ? n42397 : 1'b0;
  assign n42401 = {n42399, n42395, n42391, n42387, n42383, n42379, n42375, n42371};
  assign n42402 = ws_step ? n42359 : dout_buffer;
  always @(posedge clk)
    n42403 <= n42402;
  initial
    n42403 = 8'b00000000;
endmodule

module wsu_ereg_ss_3
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [16:0] din,
   output [16:0] dout);
  wire [16:0] dout_buffer;
  wire [6:0] adri;
  wire n42191;
  wire n42192;
  wire n42193;
  wire n42194;
  wire n42195;
  wire n42196;
  wire n42197;
  wire n42198;
  wire n42199;
  wire n42200;
  wire n42201;
  wire n42202;
  wire n42203;
  wire n42204;
  wire n42205;
  wire n42206;
  wire n42207;
  wire n42208;
  wire n42209;
  wire [16:0] n42210;
  wire [16:0] n42211;
  wire [16:0] n42213;
  wire n42218;
  wire n42219;
  wire n42220;
  wire n42222;
  wire n42223;
  wire n42224;
  wire n42226;
  wire n42227;
  wire n42228;
  wire n42230;
  wire n42231;
  wire n42232;
  wire n42234;
  wire n42235;
  wire n42236;
  wire n42238;
  wire n42239;
  wire n42240;
  wire n42242;
  wire n42243;
  wire n42244;
  wire n42246;
  wire n42247;
  wire n42248;
  wire n42250;
  wire n42251;
  wire n42252;
  wire n42254;
  wire n42255;
  wire n42256;
  wire n42258;
  wire n42259;
  wire n42260;
  wire n42262;
  wire n42263;
  wire n42264;
  wire n42266;
  wire n42267;
  wire n42268;
  wire n42270;
  wire n42271;
  wire n42272;
  wire n42274;
  wire n42275;
  wire n42276;
  wire n42278;
  wire n42279;
  wire n42280;
  wire n42282;
  wire n42283;
  wire n42284;
  wire [63:0] n42333;
  wire [16:0] n42334;
  reg [16:0] n42335;
  assign bus_dout = n42333;
  assign dout = dout_buffer;
  assign dout_buffer = n42335;
  assign adri = 7'b0010101;
  assign n42191 = bus_adr == adri;
  assign n42192 = bus_wren & n42191;
  assign n42193 = bus_din[0];
  assign n42194 = bus_din[1];
  assign n42195 = bus_din[2];
  assign n42196 = bus_din[3];
  assign n42197 = bus_din[4];
  assign n42198 = bus_din[5];
  assign n42199 = bus_din[6];
  assign n42200 = bus_din[7];
  assign n42201 = bus_din[8];
  assign n42202 = bus_din[9];
  assign n42203 = bus_din[10];
  assign n42204 = bus_din[11];
  assign n42205 = bus_din[12];
  assign n42206 = bus_din[13];
  assign n42207 = bus_din[14];
  assign n42208 = bus_din[15];
  assign n42209 = bus_din[16];
  assign n42210 = {n42209, n42208, n42207, n42206, n42205, n42204, n42203, n42202, n42201, n42200, n42199, n42198, n42197, n42196, n42195, n42194, n42193};
  assign n42211 = n42192 ? n42210 : dout_buffer;
  assign n42213 = bus_rst ? 17'b00000000000000000 : n42211;
  assign n42218 = din[0];
  assign n42219 = bus_adr == adri;
  assign n42220 = n42219 ? n42218 : 1'b0;
  assign n42222 = din[1];
  assign n42223 = bus_adr == adri;
  assign n42224 = n42223 ? n42222 : 1'b0;
  assign n42226 = din[2];
  assign n42227 = bus_adr == adri;
  assign n42228 = n42227 ? n42226 : 1'b0;
  assign n42230 = din[3];
  assign n42231 = bus_adr == adri;
  assign n42232 = n42231 ? n42230 : 1'b0;
  assign n42234 = din[4];
  assign n42235 = bus_adr == adri;
  assign n42236 = n42235 ? n42234 : 1'b0;
  assign n42238 = din[5];
  assign n42239 = bus_adr == adri;
  assign n42240 = n42239 ? n42238 : 1'b0;
  assign n42242 = din[6];
  assign n42243 = bus_adr == adri;
  assign n42244 = n42243 ? n42242 : 1'b0;
  assign n42246 = din[7];
  assign n42247 = bus_adr == adri;
  assign n42248 = n42247 ? n42246 : 1'b0;
  assign n42250 = din[8];
  assign n42251 = bus_adr == adri;
  assign n42252 = n42251 ? n42250 : 1'b0;
  assign n42254 = din[9];
  assign n42255 = bus_adr == adri;
  assign n42256 = n42255 ? n42254 : 1'b0;
  assign n42258 = din[10];
  assign n42259 = bus_adr == adri;
  assign n42260 = n42259 ? n42258 : 1'b0;
  assign n42262 = din[11];
  assign n42263 = bus_adr == adri;
  assign n42264 = n42263 ? n42262 : 1'b0;
  assign n42266 = din[12];
  assign n42267 = bus_adr == adri;
  assign n42268 = n42267 ? n42266 : 1'b0;
  assign n42270 = din[13];
  assign n42271 = bus_adr == adri;
  assign n42272 = n42271 ? n42270 : 1'b0;
  assign n42274 = din[14];
  assign n42275 = bus_adr == adri;
  assign n42276 = n42275 ? n42274 : 1'b0;
  assign n42278 = din[15];
  assign n42279 = bus_adr == adri;
  assign n42280 = n42279 ? n42278 : 1'b0;
  assign n42282 = din[16];
  assign n42283 = bus_adr == adri;
  assign n42284 = n42283 ? n42282 : 1'b0;
  assign n42333 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n42284, n42280, n42276, n42272, n42268, n42264, n42260, n42256, n42252, n42248, n42244, n42240, n42236, n42232, n42228, n42224, n42220};
  assign n42334 = ws_step ? n42213 : dout_buffer;
  always @(posedge clk)
    n42335 <= n42334;
  initial
    n42335 = 17'b00000000000000000;
endmodule

module wsu_ereg_22
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n42125;
  wire n42126;
  wire n42127;
  wire n42128;
  wire n42129;
  wire n42130;
  wire n42131;
  wire n42132;
  wire n42133;
  wire n42134;
  wire [7:0] n42135;
  wire [7:0] n42136;
  wire [7:0] n42138;
  wire n42144;
  wire n42145;
  wire n42146;
  wire n42148;
  wire n42149;
  wire n42150;
  wire n42152;
  wire n42153;
  wire n42154;
  wire n42156;
  wire n42157;
  wire n42158;
  wire n42160;
  wire n42161;
  wire n42162;
  wire n42164;
  wire n42165;
  wire n42166;
  wire n42168;
  wire n42169;
  wire n42170;
  wire n42172;
  wire n42173;
  wire n42174;
  wire n42176;
  wire n42177;
  wire n42178;
  wire [7:0] n42180;
  wire [7:0] n42181;
  reg [7:0] n42182;
  assign bus_dout = n42180;
  assign dout = dout_buffer;
  assign written = n42146;
  assign dout_buffer = n42182;
  assign adri = 8'b11001000;
  assign n42125 = bus_adr == adri;
  assign n42126 = bus_wren & n42125;
  assign n42127 = bus_din[0];
  assign n42128 = bus_din[1];
  assign n42129 = bus_din[2];
  assign n42130 = bus_din[3];
  assign n42131 = bus_din[4];
  assign n42132 = bus_din[5];
  assign n42133 = bus_din[6];
  assign n42134 = bus_din[7];
  assign n42135 = {n42134, n42133, n42132, n42131, n42130, n42129, n42128, n42127};
  assign n42136 = n42126 ? n42135 : dout_buffer;
  assign n42138 = bus_rst ? 8'b00000000 : n42136;
  assign n42144 = bus_adr == adri;
  assign n42145 = bus_wren & n42144;
  assign n42146 = n42145 ? 1'b1 : 1'b0;
  assign n42148 = din[0];
  assign n42149 = bus_adr == adri;
  assign n42150 = n42149 ? n42148 : 1'b0;
  assign n42152 = din[1];
  assign n42153 = bus_adr == adri;
  assign n42154 = n42153 ? n42152 : 1'b0;
  assign n42156 = din[2];
  assign n42157 = bus_adr == adri;
  assign n42158 = n42157 ? n42156 : 1'b0;
  assign n42160 = din[3];
  assign n42161 = bus_adr == adri;
  assign n42162 = n42161 ? n42160 : 1'b0;
  assign n42164 = din[4];
  assign n42165 = bus_adr == adri;
  assign n42166 = n42165 ? n42164 : 1'b0;
  assign n42168 = din[5];
  assign n42169 = bus_adr == adri;
  assign n42170 = n42169 ? n42168 : 1'b0;
  assign n42172 = din[6];
  assign n42173 = bus_adr == adri;
  assign n42174 = n42173 ? n42172 : 1'b0;
  assign n42176 = din[7];
  assign n42177 = bus_adr == adri;
  assign n42178 = n42177 ? n42176 : 1'b0;
  assign n42180 = {n42178, n42174, n42170, n42166, n42162, n42158, n42154, n42150};
  assign n42181 = ws_step ? n42138 : dout_buffer;
  always @(posedge clk)
    n42182 <= n42181;
  initial
    n42182 = 8'b00000000;
endmodule

module wsu_ereg_23
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n42057;
  wire n42058;
  wire n42059;
  wire n42060;
  wire n42061;
  wire n42062;
  wire n42063;
  wire n42064;
  wire n42065;
  wire n42066;
  wire [7:0] n42067;
  wire [7:0] n42068;
  wire [7:0] n42070;
  wire n42076;
  wire n42077;
  wire n42078;
  wire n42080;
  wire n42081;
  wire n42082;
  wire n42084;
  wire n42085;
  wire n42086;
  wire n42088;
  wire n42089;
  wire n42090;
  wire n42092;
  wire n42093;
  wire n42094;
  wire n42096;
  wire n42097;
  wire n42098;
  wire n42100;
  wire n42101;
  wire n42102;
  wire n42104;
  wire n42105;
  wire n42106;
  wire n42108;
  wire n42109;
  wire n42110;
  wire [7:0] n42112;
  wire [7:0] n42113;
  reg [7:0] n42114;
  assign bus_dout = n42112;
  assign dout = dout_buffer;
  assign written = n42078;
  assign dout_buffer = n42114;
  assign adri = 8'b11000111;
  assign n42057 = bus_adr == adri;
  assign n42058 = bus_wren & n42057;
  assign n42059 = bus_din[0];
  assign n42060 = bus_din[1];
  assign n42061 = bus_din[2];
  assign n42062 = bus_din[3];
  assign n42063 = bus_din[4];
  assign n42064 = bus_din[5];
  assign n42065 = bus_din[6];
  assign n42066 = bus_din[7];
  assign n42067 = {n42066, n42065, n42064, n42063, n42062, n42061, n42060, n42059};
  assign n42068 = n42058 ? n42067 : dout_buffer;
  assign n42070 = bus_rst ? 8'b00000000 : n42068;
  assign n42076 = bus_adr == adri;
  assign n42077 = bus_wren & n42076;
  assign n42078 = n42077 ? 1'b1 : 1'b0;
  assign n42080 = din[0];
  assign n42081 = bus_adr == adri;
  assign n42082 = n42081 ? n42080 : 1'b0;
  assign n42084 = din[1];
  assign n42085 = bus_adr == adri;
  assign n42086 = n42085 ? n42084 : 1'b0;
  assign n42088 = din[2];
  assign n42089 = bus_adr == adri;
  assign n42090 = n42089 ? n42088 : 1'b0;
  assign n42092 = din[3];
  assign n42093 = bus_adr == adri;
  assign n42094 = n42093 ? n42092 : 1'b0;
  assign n42096 = din[4];
  assign n42097 = bus_adr == adri;
  assign n42098 = n42097 ? n42096 : 1'b0;
  assign n42100 = din[5];
  assign n42101 = bus_adr == adri;
  assign n42102 = n42101 ? n42100 : 1'b0;
  assign n42104 = din[6];
  assign n42105 = bus_adr == adri;
  assign n42106 = n42105 ? n42104 : 1'b0;
  assign n42108 = din[7];
  assign n42109 = bus_adr == adri;
  assign n42110 = n42109 ? n42108 : 1'b0;
  assign n42112 = {n42110, n42106, n42102, n42098, n42094, n42090, n42086, n42082};
  assign n42113 = ws_step ? n42070 : dout_buffer;
  always @(posedge clk)
    n42114 <= n42113;
  initial
    n42114 = 8'b00000000;
endmodule

module wsu_ereg_24
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n41989;
  wire n41990;
  wire n41991;
  wire n41992;
  wire n41993;
  wire n41994;
  wire n41995;
  wire n41996;
  wire n41997;
  wire n41998;
  wire [7:0] n41999;
  wire [7:0] n42000;
  wire [7:0] n42002;
  wire n42008;
  wire n42009;
  wire n42010;
  wire n42012;
  wire n42013;
  wire n42014;
  wire n42016;
  wire n42017;
  wire n42018;
  wire n42020;
  wire n42021;
  wire n42022;
  wire n42024;
  wire n42025;
  wire n42026;
  wire n42028;
  wire n42029;
  wire n42030;
  wire n42032;
  wire n42033;
  wire n42034;
  wire n42036;
  wire n42037;
  wire n42038;
  wire n42040;
  wire n42041;
  wire n42042;
  wire [7:0] n42044;
  wire [7:0] n42045;
  reg [7:0] n42046;
  assign bus_dout = n42044;
  assign dout = dout_buffer;
  assign written = n42010;
  assign dout_buffer = n42046;
  assign adri = 8'b11000110;
  assign n41989 = bus_adr == adri;
  assign n41990 = bus_wren & n41989;
  assign n41991 = bus_din[0];
  assign n41992 = bus_din[1];
  assign n41993 = bus_din[2];
  assign n41994 = bus_din[3];
  assign n41995 = bus_din[4];
  assign n41996 = bus_din[5];
  assign n41997 = bus_din[6];
  assign n41998 = bus_din[7];
  assign n41999 = {n41998, n41997, n41996, n41995, n41994, n41993, n41992, n41991};
  assign n42000 = n41990 ? n41999 : dout_buffer;
  assign n42002 = bus_rst ? 8'b00000000 : n42000;
  assign n42008 = bus_adr == adri;
  assign n42009 = bus_wren & n42008;
  assign n42010 = n42009 ? 1'b1 : 1'b0;
  assign n42012 = din[0];
  assign n42013 = bus_adr == adri;
  assign n42014 = n42013 ? n42012 : 1'b0;
  assign n42016 = din[1];
  assign n42017 = bus_adr == adri;
  assign n42018 = n42017 ? n42016 : 1'b0;
  assign n42020 = din[2];
  assign n42021 = bus_adr == adri;
  assign n42022 = n42021 ? n42020 : 1'b0;
  assign n42024 = din[3];
  assign n42025 = bus_adr == adri;
  assign n42026 = n42025 ? n42024 : 1'b0;
  assign n42028 = din[4];
  assign n42029 = bus_adr == adri;
  assign n42030 = n42029 ? n42028 : 1'b0;
  assign n42032 = din[5];
  assign n42033 = bus_adr == adri;
  assign n42034 = n42033 ? n42032 : 1'b0;
  assign n42036 = din[6];
  assign n42037 = bus_adr == adri;
  assign n42038 = n42037 ? n42036 : 1'b0;
  assign n42040 = din[7];
  assign n42041 = bus_adr == adri;
  assign n42042 = n42041 ? n42040 : 1'b0;
  assign n42044 = {n42042, n42038, n42034, n42030, n42026, n42022, n42018, n42014};
  assign n42045 = ws_step ? n42002 : dout_buffer;
  always @(posedge clk)
    n42046 <= n42045;
  initial
    n42046 = 8'b00000000;
endmodule

module wsu_ereg_25
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n41921;
  wire n41922;
  wire n41923;
  wire n41924;
  wire n41925;
  wire n41926;
  wire n41927;
  wire n41928;
  wire n41929;
  wire n41930;
  wire [7:0] n41931;
  wire [7:0] n41932;
  wire [7:0] n41934;
  wire n41940;
  wire n41941;
  wire n41942;
  wire n41944;
  wire n41945;
  wire n41946;
  wire n41948;
  wire n41949;
  wire n41950;
  wire n41952;
  wire n41953;
  wire n41954;
  wire n41956;
  wire n41957;
  wire n41958;
  wire n41960;
  wire n41961;
  wire n41962;
  wire n41964;
  wire n41965;
  wire n41966;
  wire n41968;
  wire n41969;
  wire n41970;
  wire n41972;
  wire n41973;
  wire n41974;
  wire [7:0] n41976;
  wire [7:0] n41977;
  reg [7:0] n41978;
  assign bus_dout = n41976;
  assign dout = dout_buffer;
  assign written = n41942;
  assign dout_buffer = n41978;
  assign adri = 8'b11000101;
  assign n41921 = bus_adr == adri;
  assign n41922 = bus_wren & n41921;
  assign n41923 = bus_din[0];
  assign n41924 = bus_din[1];
  assign n41925 = bus_din[2];
  assign n41926 = bus_din[3];
  assign n41927 = bus_din[4];
  assign n41928 = bus_din[5];
  assign n41929 = bus_din[6];
  assign n41930 = bus_din[7];
  assign n41931 = {n41930, n41929, n41928, n41927, n41926, n41925, n41924, n41923};
  assign n41932 = n41922 ? n41931 : dout_buffer;
  assign n41934 = bus_rst ? 8'b00000000 : n41932;
  assign n41940 = bus_adr == adri;
  assign n41941 = bus_wren & n41940;
  assign n41942 = n41941 ? 1'b1 : 1'b0;
  assign n41944 = din[0];
  assign n41945 = bus_adr == adri;
  assign n41946 = n41945 ? n41944 : 1'b0;
  assign n41948 = din[1];
  assign n41949 = bus_adr == adri;
  assign n41950 = n41949 ? n41948 : 1'b0;
  assign n41952 = din[2];
  assign n41953 = bus_adr == adri;
  assign n41954 = n41953 ? n41952 : 1'b0;
  assign n41956 = din[3];
  assign n41957 = bus_adr == adri;
  assign n41958 = n41957 ? n41956 : 1'b0;
  assign n41960 = din[4];
  assign n41961 = bus_adr == adri;
  assign n41962 = n41961 ? n41960 : 1'b0;
  assign n41964 = din[5];
  assign n41965 = bus_adr == adri;
  assign n41966 = n41965 ? n41964 : 1'b0;
  assign n41968 = din[6];
  assign n41969 = bus_adr == adri;
  assign n41970 = n41969 ? n41968 : 1'b0;
  assign n41972 = din[7];
  assign n41973 = bus_adr == adri;
  assign n41974 = n41973 ? n41972 : 1'b0;
  assign n41976 = {n41974, n41970, n41966, n41962, n41958, n41954, n41950, n41946};
  assign n41977 = ws_step ? n41934 : dout_buffer;
  always @(posedge clk)
    n41978 <= n41977;
  initial
    n41978 = 8'b00000000;
endmodule

module wsu_ereg_26
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n41853;
  wire n41854;
  wire n41855;
  wire n41856;
  wire n41857;
  wire n41858;
  wire n41859;
  wire n41860;
  wire n41861;
  wire n41862;
  wire [7:0] n41863;
  wire [7:0] n41864;
  wire [7:0] n41866;
  wire n41872;
  wire n41873;
  wire n41874;
  wire n41876;
  wire n41877;
  wire n41878;
  wire n41880;
  wire n41881;
  wire n41882;
  wire n41884;
  wire n41885;
  wire n41886;
  wire n41888;
  wire n41889;
  wire n41890;
  wire n41892;
  wire n41893;
  wire n41894;
  wire n41896;
  wire n41897;
  wire n41898;
  wire n41900;
  wire n41901;
  wire n41902;
  wire n41904;
  wire n41905;
  wire n41906;
  wire [7:0] n41908;
  wire [7:0] n41909;
  reg [7:0] n41910;
  assign bus_dout = n41908;
  assign dout = dout_buffer;
  assign written = n41874;
  assign dout_buffer = n41910;
  assign adri = 8'b11000100;
  assign n41853 = bus_adr == adri;
  assign n41854 = bus_wren & n41853;
  assign n41855 = bus_din[0];
  assign n41856 = bus_din[1];
  assign n41857 = bus_din[2];
  assign n41858 = bus_din[3];
  assign n41859 = bus_din[4];
  assign n41860 = bus_din[5];
  assign n41861 = bus_din[6];
  assign n41862 = bus_din[7];
  assign n41863 = {n41862, n41861, n41860, n41859, n41858, n41857, n41856, n41855};
  assign n41864 = n41854 ? n41863 : dout_buffer;
  assign n41866 = bus_rst ? 8'b00000000 : n41864;
  assign n41872 = bus_adr == adri;
  assign n41873 = bus_wren & n41872;
  assign n41874 = n41873 ? 1'b1 : 1'b0;
  assign n41876 = din[0];
  assign n41877 = bus_adr == adri;
  assign n41878 = n41877 ? n41876 : 1'b0;
  assign n41880 = din[1];
  assign n41881 = bus_adr == adri;
  assign n41882 = n41881 ? n41880 : 1'b0;
  assign n41884 = din[2];
  assign n41885 = bus_adr == adri;
  assign n41886 = n41885 ? n41884 : 1'b0;
  assign n41888 = din[3];
  assign n41889 = bus_adr == adri;
  assign n41890 = n41889 ? n41888 : 1'b0;
  assign n41892 = din[4];
  assign n41893 = bus_adr == adri;
  assign n41894 = n41893 ? n41892 : 1'b0;
  assign n41896 = din[5];
  assign n41897 = bus_adr == adri;
  assign n41898 = n41897 ? n41896 : 1'b0;
  assign n41900 = din[6];
  assign n41901 = bus_adr == adri;
  assign n41902 = n41901 ? n41900 : 1'b0;
  assign n41904 = din[7];
  assign n41905 = bus_adr == adri;
  assign n41906 = n41905 ? n41904 : 1'b0;
  assign n41908 = {n41906, n41902, n41898, n41894, n41890, n41886, n41882, n41878};
  assign n41909 = ws_step ? n41866 : dout_buffer;
  always @(posedge clk)
    n41910 <= n41909;
  initial
    n41910 = 8'b00000000;
endmodule

module wsu_ereg_ss_4
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [16:0] din,
   output [16:0] dout);
  wire [16:0] dout_buffer;
  wire [6:0] adri;
  wire n41698;
  wire n41699;
  wire n41700;
  wire n41701;
  wire n41702;
  wire n41703;
  wire n41704;
  wire n41705;
  wire n41706;
  wire n41707;
  wire n41708;
  wire n41709;
  wire n41710;
  wire n41711;
  wire n41712;
  wire n41713;
  wire n41714;
  wire n41715;
  wire n41716;
  wire [16:0] n41717;
  wire [16:0] n41718;
  wire [16:0] n41720;
  wire n41725;
  wire n41726;
  wire n41727;
  wire n41729;
  wire n41730;
  wire n41731;
  wire n41733;
  wire n41734;
  wire n41735;
  wire n41737;
  wire n41738;
  wire n41739;
  wire n41741;
  wire n41742;
  wire n41743;
  wire n41745;
  wire n41746;
  wire n41747;
  wire n41749;
  wire n41750;
  wire n41751;
  wire n41753;
  wire n41754;
  wire n41755;
  wire n41757;
  wire n41758;
  wire n41759;
  wire n41761;
  wire n41762;
  wire n41763;
  wire n41765;
  wire n41766;
  wire n41767;
  wire n41769;
  wire n41770;
  wire n41771;
  wire n41773;
  wire n41774;
  wire n41775;
  wire n41777;
  wire n41778;
  wire n41779;
  wire n41781;
  wire n41782;
  wire n41783;
  wire n41785;
  wire n41786;
  wire n41787;
  wire n41789;
  wire n41790;
  wire n41791;
  wire [63:0] n41840;
  wire [16:0] n41841;
  reg [16:0] n41842;
  assign bus_dout = n41840;
  assign dout = dout_buffer;
  assign dout_buffer = n41842;
  assign adri = 7'b0010011;
  assign n41698 = bus_adr == adri;
  assign n41699 = bus_wren & n41698;
  assign n41700 = bus_din[0];
  assign n41701 = bus_din[1];
  assign n41702 = bus_din[2];
  assign n41703 = bus_din[3];
  assign n41704 = bus_din[4];
  assign n41705 = bus_din[5];
  assign n41706 = bus_din[6];
  assign n41707 = bus_din[7];
  assign n41708 = bus_din[8];
  assign n41709 = bus_din[9];
  assign n41710 = bus_din[10];
  assign n41711 = bus_din[11];
  assign n41712 = bus_din[12];
  assign n41713 = bus_din[13];
  assign n41714 = bus_din[14];
  assign n41715 = bus_din[15];
  assign n41716 = bus_din[16];
  assign n41717 = {n41716, n41715, n41714, n41713, n41712, n41711, n41710, n41709, n41708, n41707, n41706, n41705, n41704, n41703, n41702, n41701, n41700};
  assign n41718 = n41699 ? n41717 : dout_buffer;
  assign n41720 = bus_rst ? 17'b00000000000000000 : n41718;
  assign n41725 = din[0];
  assign n41726 = bus_adr == adri;
  assign n41727 = n41726 ? n41725 : 1'b0;
  assign n41729 = din[1];
  assign n41730 = bus_adr == adri;
  assign n41731 = n41730 ? n41729 : 1'b0;
  assign n41733 = din[2];
  assign n41734 = bus_adr == adri;
  assign n41735 = n41734 ? n41733 : 1'b0;
  assign n41737 = din[3];
  assign n41738 = bus_adr == adri;
  assign n41739 = n41738 ? n41737 : 1'b0;
  assign n41741 = din[4];
  assign n41742 = bus_adr == adri;
  assign n41743 = n41742 ? n41741 : 1'b0;
  assign n41745 = din[5];
  assign n41746 = bus_adr == adri;
  assign n41747 = n41746 ? n41745 : 1'b0;
  assign n41749 = din[6];
  assign n41750 = bus_adr == adri;
  assign n41751 = n41750 ? n41749 : 1'b0;
  assign n41753 = din[7];
  assign n41754 = bus_adr == adri;
  assign n41755 = n41754 ? n41753 : 1'b0;
  assign n41757 = din[8];
  assign n41758 = bus_adr == adri;
  assign n41759 = n41758 ? n41757 : 1'b0;
  assign n41761 = din[9];
  assign n41762 = bus_adr == adri;
  assign n41763 = n41762 ? n41761 : 1'b0;
  assign n41765 = din[10];
  assign n41766 = bus_adr == adri;
  assign n41767 = n41766 ? n41765 : 1'b0;
  assign n41769 = din[11];
  assign n41770 = bus_adr == adri;
  assign n41771 = n41770 ? n41769 : 1'b0;
  assign n41773 = din[12];
  assign n41774 = bus_adr == adri;
  assign n41775 = n41774 ? n41773 : 1'b0;
  assign n41777 = din[13];
  assign n41778 = bus_adr == adri;
  assign n41779 = n41778 ? n41777 : 1'b0;
  assign n41781 = din[14];
  assign n41782 = bus_adr == adri;
  assign n41783 = n41782 ? n41781 : 1'b0;
  assign n41785 = din[15];
  assign n41786 = bus_adr == adri;
  assign n41787 = n41786 ? n41785 : 1'b0;
  assign n41789 = din[16];
  assign n41790 = bus_adr == adri;
  assign n41791 = n41790 ? n41789 : 1'b0;
  assign n41840 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n41791, n41787, n41783, n41779, n41775, n41771, n41767, n41763, n41759, n41755, n41751, n41747, n41743, n41739, n41735, n41731, n41727};
  assign n41841 = ws_step ? n41720 : dout_buffer;
  always @(posedge clk)
    n41842 <= n41841;
  initial
    n41842 = 17'b00000000000000000;
endmodule

module wsu_ereg_27
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n41578;
  wire n41579;
  wire n41580;
  wire n41581;
  wire n41582;
  wire n41583;
  wire n41584;
  wire n41585;
  wire n41586;
  wire n41587;
  wire [7:0] n41588;
  wire [7:0] n41589;
  wire [7:0] n41591;
  wire n41597;
  wire n41598;
  wire n41599;
  wire n41601;
  wire n41602;
  wire n41603;
  wire n41605;
  wire n41606;
  wire n41607;
  wire n41609;
  wire n41610;
  wire n41611;
  wire n41613;
  wire n41614;
  wire n41615;
  wire n41617;
  wire n41618;
  wire n41619;
  wire n41621;
  wire n41622;
  wire n41623;
  wire n41625;
  wire n41626;
  wire n41627;
  wire n41629;
  wire n41630;
  wire n41631;
  wire [7:0] n41633;
  wire [7:0] n41634;
  reg [7:0] n41635;
  assign bus_dout = n41633;
  assign dout = dout_buffer;
  assign written = n41599;
  assign dout_buffer = n41635;
  assign adri = 8'b10111110;
  assign n41578 = bus_adr == adri;
  assign n41579 = bus_wren & n41578;
  assign n41580 = bus_din[0];
  assign n41581 = bus_din[1];
  assign n41582 = bus_din[2];
  assign n41583 = bus_din[3];
  assign n41584 = bus_din[4];
  assign n41585 = bus_din[5];
  assign n41586 = bus_din[6];
  assign n41587 = bus_din[7];
  assign n41588 = {n41587, n41586, n41585, n41584, n41583, n41582, n41581, n41580};
  assign n41589 = n41579 ? n41588 : dout_buffer;
  assign n41591 = bus_rst ? 8'b00000000 : n41589;
  assign n41597 = bus_adr == adri;
  assign n41598 = bus_wren & n41597;
  assign n41599 = n41598 ? 1'b1 : 1'b0;
  assign n41601 = din[0];
  assign n41602 = bus_adr == adri;
  assign n41603 = n41602 ? n41601 : 1'b0;
  assign n41605 = din[1];
  assign n41606 = bus_adr == adri;
  assign n41607 = n41606 ? n41605 : 1'b0;
  assign n41609 = din[2];
  assign n41610 = bus_adr == adri;
  assign n41611 = n41610 ? n41609 : 1'b0;
  assign n41613 = din[3];
  assign n41614 = bus_adr == adri;
  assign n41615 = n41614 ? n41613 : 1'b0;
  assign n41617 = din[4];
  assign n41618 = bus_adr == adri;
  assign n41619 = n41618 ? n41617 : 1'b0;
  assign n41621 = din[5];
  assign n41622 = bus_adr == adri;
  assign n41623 = n41622 ? n41621 : 1'b0;
  assign n41625 = din[6];
  assign n41626 = bus_adr == adri;
  assign n41627 = n41626 ? n41625 : 1'b0;
  assign n41629 = din[7];
  assign n41630 = bus_adr == adri;
  assign n41631 = n41630 ? n41629 : 1'b0;
  assign n41633 = {n41631, n41627, n41623, n41619, n41615, n41611, n41607, n41603};
  assign n41634 = ws_step ? n41591 : dout_buffer;
  always @(posedge clk)
    n41635 <= n41634;
  initial
    n41635 = 8'b00000000;
endmodule

module wsu_ereg_28
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n41510;
  wire n41511;
  wire n41512;
  wire n41513;
  wire n41514;
  wire n41515;
  wire n41516;
  wire n41517;
  wire n41518;
  wire n41519;
  wire [7:0] n41520;
  wire [7:0] n41521;
  wire [7:0] n41523;
  wire n41529;
  wire n41530;
  wire n41531;
  wire n41533;
  wire n41534;
  wire n41535;
  wire n41537;
  wire n41538;
  wire n41539;
  wire n41541;
  wire n41542;
  wire n41543;
  wire n41545;
  wire n41546;
  wire n41547;
  wire n41549;
  wire n41550;
  wire n41551;
  wire n41553;
  wire n41554;
  wire n41555;
  wire n41557;
  wire n41558;
  wire n41559;
  wire n41561;
  wire n41562;
  wire n41563;
  wire [7:0] n41565;
  wire [7:0] n41566;
  reg [7:0] n41567;
  assign bus_dout = n41565;
  assign dout = dout_buffer;
  assign written = n41531;
  assign dout_buffer = n41567;
  assign adri = 8'b10111101;
  assign n41510 = bus_adr == adri;
  assign n41511 = bus_wren & n41510;
  assign n41512 = bus_din[0];
  assign n41513 = bus_din[1];
  assign n41514 = bus_din[2];
  assign n41515 = bus_din[3];
  assign n41516 = bus_din[4];
  assign n41517 = bus_din[5];
  assign n41518 = bus_din[6];
  assign n41519 = bus_din[7];
  assign n41520 = {n41519, n41518, n41517, n41516, n41515, n41514, n41513, n41512};
  assign n41521 = n41511 ? n41520 : dout_buffer;
  assign n41523 = bus_rst ? 8'b00000000 : n41521;
  assign n41529 = bus_adr == adri;
  assign n41530 = bus_wren & n41529;
  assign n41531 = n41530 ? 1'b1 : 1'b0;
  assign n41533 = din[0];
  assign n41534 = bus_adr == adri;
  assign n41535 = n41534 ? n41533 : 1'b0;
  assign n41537 = din[1];
  assign n41538 = bus_adr == adri;
  assign n41539 = n41538 ? n41537 : 1'b0;
  assign n41541 = din[2];
  assign n41542 = bus_adr == adri;
  assign n41543 = n41542 ? n41541 : 1'b0;
  assign n41545 = din[3];
  assign n41546 = bus_adr == adri;
  assign n41547 = n41546 ? n41545 : 1'b0;
  assign n41549 = din[4];
  assign n41550 = bus_adr == adri;
  assign n41551 = n41550 ? n41549 : 1'b0;
  assign n41553 = din[5];
  assign n41554 = bus_adr == adri;
  assign n41555 = n41554 ? n41553 : 1'b0;
  assign n41557 = din[6];
  assign n41558 = bus_adr == adri;
  assign n41559 = n41558 ? n41557 : 1'b0;
  assign n41561 = din[7];
  assign n41562 = bus_adr == adri;
  assign n41563 = n41562 ? n41561 : 1'b0;
  assign n41565 = {n41563, n41559, n41555, n41551, n41547, n41543, n41539, n41535};
  assign n41566 = ws_step ? n41523 : dout_buffer;
  always @(posedge clk)
    n41567 <= n41566;
  initial
    n41567 = 8'b00000000;
endmodule

module wsu_ereg_29
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n41442;
  wire n41443;
  wire n41444;
  wire n41445;
  wire n41446;
  wire n41447;
  wire n41448;
  wire n41449;
  wire n41450;
  wire n41451;
  wire [7:0] n41452;
  wire [7:0] n41453;
  wire [7:0] n41455;
  wire n41461;
  wire n41462;
  wire n41463;
  wire n41465;
  wire n41466;
  wire n41467;
  wire n41469;
  wire n41470;
  wire n41471;
  wire n41473;
  wire n41474;
  wire n41475;
  wire n41477;
  wire n41478;
  wire n41479;
  wire n41481;
  wire n41482;
  wire n41483;
  wire n41485;
  wire n41486;
  wire n41487;
  wire n41489;
  wire n41490;
  wire n41491;
  wire n41493;
  wire n41494;
  wire n41495;
  wire [7:0] n41497;
  wire [7:0] n41498;
  reg [7:0] n41499;
  assign bus_dout = n41497;
  assign dout = dout_buffer;
  assign written = n41463;
  assign dout_buffer = n41499;
  assign adri = 8'b10111100;
  assign n41442 = bus_adr == adri;
  assign n41443 = bus_wren & n41442;
  assign n41444 = bus_din[0];
  assign n41445 = bus_din[1];
  assign n41446 = bus_din[2];
  assign n41447 = bus_din[3];
  assign n41448 = bus_din[4];
  assign n41449 = bus_din[5];
  assign n41450 = bus_din[6];
  assign n41451 = bus_din[7];
  assign n41452 = {n41451, n41450, n41449, n41448, n41447, n41446, n41445, n41444};
  assign n41453 = n41443 ? n41452 : dout_buffer;
  assign n41455 = bus_rst ? 8'b00000000 : n41453;
  assign n41461 = bus_adr == adri;
  assign n41462 = bus_wren & n41461;
  assign n41463 = n41462 ? 1'b1 : 1'b0;
  assign n41465 = din[0];
  assign n41466 = bus_adr == adri;
  assign n41467 = n41466 ? n41465 : 1'b0;
  assign n41469 = din[1];
  assign n41470 = bus_adr == adri;
  assign n41471 = n41470 ? n41469 : 1'b0;
  assign n41473 = din[2];
  assign n41474 = bus_adr == adri;
  assign n41475 = n41474 ? n41473 : 1'b0;
  assign n41477 = din[3];
  assign n41478 = bus_adr == adri;
  assign n41479 = n41478 ? n41477 : 1'b0;
  assign n41481 = din[4];
  assign n41482 = bus_adr == adri;
  assign n41483 = n41482 ? n41481 : 1'b0;
  assign n41485 = din[5];
  assign n41486 = bus_adr == adri;
  assign n41487 = n41486 ? n41485 : 1'b0;
  assign n41489 = din[6];
  assign n41490 = bus_adr == adri;
  assign n41491 = n41490 ? n41489 : 1'b0;
  assign n41493 = din[7];
  assign n41494 = bus_adr == adri;
  assign n41495 = n41494 ? n41493 : 1'b0;
  assign n41497 = {n41495, n41491, n41487, n41483, n41479, n41475, n41471, n41467};
  assign n41498 = ws_step ? n41455 : dout_buffer;
  always @(posedge clk)
    n41499 <= n41498;
  initial
    n41499 = 8'b00000000;
endmodule

module wsu_ereg_30
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n41374;
  wire n41375;
  wire n41376;
  wire n41377;
  wire n41378;
  wire n41379;
  wire n41380;
  wire n41381;
  wire n41382;
  wire n41383;
  wire [7:0] n41384;
  wire [7:0] n41385;
  wire [7:0] n41387;
  wire n41393;
  wire n41394;
  wire n41395;
  wire n41397;
  wire n41398;
  wire n41399;
  wire n41401;
  wire n41402;
  wire n41403;
  wire n41405;
  wire n41406;
  wire n41407;
  wire n41409;
  wire n41410;
  wire n41411;
  wire n41413;
  wire n41414;
  wire n41415;
  wire n41417;
  wire n41418;
  wire n41419;
  wire n41421;
  wire n41422;
  wire n41423;
  wire n41425;
  wire n41426;
  wire n41427;
  wire [7:0] n41429;
  wire [7:0] n41430;
  reg [7:0] n41431;
  assign bus_dout = n41429;
  assign dout = dout_buffer;
  assign written = n41395;
  assign dout_buffer = n41431;
  assign adri = 8'b10111011;
  assign n41374 = bus_adr == adri;
  assign n41375 = bus_wren & n41374;
  assign n41376 = bus_din[0];
  assign n41377 = bus_din[1];
  assign n41378 = bus_din[2];
  assign n41379 = bus_din[3];
  assign n41380 = bus_din[4];
  assign n41381 = bus_din[5];
  assign n41382 = bus_din[6];
  assign n41383 = bus_din[7];
  assign n41384 = {n41383, n41382, n41381, n41380, n41379, n41378, n41377, n41376};
  assign n41385 = n41375 ? n41384 : dout_buffer;
  assign n41387 = bus_rst ? 8'b00000000 : n41385;
  assign n41393 = bus_adr == adri;
  assign n41394 = bus_wren & n41393;
  assign n41395 = n41394 ? 1'b1 : 1'b0;
  assign n41397 = din[0];
  assign n41398 = bus_adr == adri;
  assign n41399 = n41398 ? n41397 : 1'b0;
  assign n41401 = din[1];
  assign n41402 = bus_adr == adri;
  assign n41403 = n41402 ? n41401 : 1'b0;
  assign n41405 = din[2];
  assign n41406 = bus_adr == adri;
  assign n41407 = n41406 ? n41405 : 1'b0;
  assign n41409 = din[3];
  assign n41410 = bus_adr == adri;
  assign n41411 = n41410 ? n41409 : 1'b0;
  assign n41413 = din[4];
  assign n41414 = bus_adr == adri;
  assign n41415 = n41414 ? n41413 : 1'b0;
  assign n41417 = din[5];
  assign n41418 = bus_adr == adri;
  assign n41419 = n41418 ? n41417 : 1'b0;
  assign n41421 = din[6];
  assign n41422 = bus_adr == adri;
  assign n41423 = n41422 ? n41421 : 1'b0;
  assign n41425 = din[7];
  assign n41426 = bus_adr == adri;
  assign n41427 = n41426 ? n41425 : 1'b0;
  assign n41429 = {n41427, n41423, n41419, n41415, n41411, n41407, n41403, n41399};
  assign n41430 = ws_step ? n41387 : dout_buffer;
  always @(posedge clk)
    n41431 <= n41430;
  initial
    n41431 = 8'b00000000;
endmodule

module wsu_ereg_31
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n41306;
  wire n41307;
  wire n41308;
  wire n41309;
  wire n41310;
  wire n41311;
  wire n41312;
  wire n41313;
  wire n41314;
  wire n41315;
  wire [7:0] n41316;
  wire [7:0] n41317;
  wire [7:0] n41319;
  wire n41325;
  wire n41326;
  wire n41327;
  wire n41329;
  wire n41330;
  wire n41331;
  wire n41333;
  wire n41334;
  wire n41335;
  wire n41337;
  wire n41338;
  wire n41339;
  wire n41341;
  wire n41342;
  wire n41343;
  wire n41345;
  wire n41346;
  wire n41347;
  wire n41349;
  wire n41350;
  wire n41351;
  wire n41353;
  wire n41354;
  wire n41355;
  wire n41357;
  wire n41358;
  wire n41359;
  wire [7:0] n41361;
  wire [7:0] n41362;
  reg [7:0] n41363;
  assign bus_dout = n41361;
  assign dout = dout_buffer;
  assign written = n41327;
  assign dout_buffer = n41363;
  assign adri = 8'b10111010;
  assign n41306 = bus_adr == adri;
  assign n41307 = bus_wren & n41306;
  assign n41308 = bus_din[0];
  assign n41309 = bus_din[1];
  assign n41310 = bus_din[2];
  assign n41311 = bus_din[3];
  assign n41312 = bus_din[4];
  assign n41313 = bus_din[5];
  assign n41314 = bus_din[6];
  assign n41315 = bus_din[7];
  assign n41316 = {n41315, n41314, n41313, n41312, n41311, n41310, n41309, n41308};
  assign n41317 = n41307 ? n41316 : dout_buffer;
  assign n41319 = bus_rst ? 8'b00000000 : n41317;
  assign n41325 = bus_adr == adri;
  assign n41326 = bus_wren & n41325;
  assign n41327 = n41326 ? 1'b1 : 1'b0;
  assign n41329 = din[0];
  assign n41330 = bus_adr == adri;
  assign n41331 = n41330 ? n41329 : 1'b0;
  assign n41333 = din[1];
  assign n41334 = bus_adr == adri;
  assign n41335 = n41334 ? n41333 : 1'b0;
  assign n41337 = din[2];
  assign n41338 = bus_adr == adri;
  assign n41339 = n41338 ? n41337 : 1'b0;
  assign n41341 = din[3];
  assign n41342 = bus_adr == adri;
  assign n41343 = n41342 ? n41341 : 1'b0;
  assign n41345 = din[4];
  assign n41346 = bus_adr == adri;
  assign n41347 = n41346 ? n41345 : 1'b0;
  assign n41349 = din[5];
  assign n41350 = bus_adr == adri;
  assign n41351 = n41350 ? n41349 : 1'b0;
  assign n41353 = din[6];
  assign n41354 = bus_adr == adri;
  assign n41355 = n41354 ? n41353 : 1'b0;
  assign n41357 = din[7];
  assign n41358 = bus_adr == adri;
  assign n41359 = n41358 ? n41357 : 1'b0;
  assign n41361 = {n41359, n41355, n41351, n41347, n41343, n41339, n41335, n41331};
  assign n41362 = ws_step ? n41319 : dout_buffer;
  always @(posedge clk)
    n41363 <= n41362;
  initial
    n41363 = 8'b00000000;
endmodule

module wsu_ereg_32
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n41238;
  wire n41239;
  wire n41240;
  wire n41241;
  wire n41242;
  wire n41243;
  wire n41244;
  wire n41245;
  wire n41246;
  wire n41247;
  wire [7:0] n41248;
  wire [7:0] n41249;
  wire [7:0] n41251;
  wire n41257;
  wire n41258;
  wire n41259;
  wire n41261;
  wire n41262;
  wire n41263;
  wire n41265;
  wire n41266;
  wire n41267;
  wire n41269;
  wire n41270;
  wire n41271;
  wire n41273;
  wire n41274;
  wire n41275;
  wire n41277;
  wire n41278;
  wire n41279;
  wire n41281;
  wire n41282;
  wire n41283;
  wire n41285;
  wire n41286;
  wire n41287;
  wire n41289;
  wire n41290;
  wire n41291;
  wire [7:0] n41293;
  wire [7:0] n41294;
  reg [7:0] n41295;
  assign bus_dout = n41293;
  assign dout = dout_buffer;
  assign written = n41259;
  assign dout_buffer = n41295;
  assign adri = 8'b11001011;
  assign n41238 = bus_adr == adri;
  assign n41239 = bus_wren & n41238;
  assign n41240 = bus_din[0];
  assign n41241 = bus_din[1];
  assign n41242 = bus_din[2];
  assign n41243 = bus_din[3];
  assign n41244 = bus_din[4];
  assign n41245 = bus_din[5];
  assign n41246 = bus_din[6];
  assign n41247 = bus_din[7];
  assign n41248 = {n41247, n41246, n41245, n41244, n41243, n41242, n41241, n41240};
  assign n41249 = n41239 ? n41248 : dout_buffer;
  assign n41251 = bus_rst ? 8'b00000000 : n41249;
  assign n41257 = bus_adr == adri;
  assign n41258 = bus_wren & n41257;
  assign n41259 = n41258 ? 1'b1 : 1'b0;
  assign n41261 = din[0];
  assign n41262 = bus_adr == adri;
  assign n41263 = n41262 ? n41261 : 1'b0;
  assign n41265 = din[1];
  assign n41266 = bus_adr == adri;
  assign n41267 = n41266 ? n41265 : 1'b0;
  assign n41269 = din[2];
  assign n41270 = bus_adr == adri;
  assign n41271 = n41270 ? n41269 : 1'b0;
  assign n41273 = din[3];
  assign n41274 = bus_adr == adri;
  assign n41275 = n41274 ? n41273 : 1'b0;
  assign n41277 = din[4];
  assign n41278 = bus_adr == adri;
  assign n41279 = n41278 ? n41277 : 1'b0;
  assign n41281 = din[5];
  assign n41282 = bus_adr == adri;
  assign n41283 = n41282 ? n41281 : 1'b0;
  assign n41285 = din[6];
  assign n41286 = bus_adr == adri;
  assign n41287 = n41286 ? n41285 : 1'b0;
  assign n41289 = din[7];
  assign n41290 = bus_adr == adri;
  assign n41291 = n41290 ? n41289 : 1'b0;
  assign n41293 = {n41291, n41287, n41283, n41279, n41275, n41271, n41267, n41263};
  assign n41294 = ws_step ? n41251 : dout_buffer;
  always @(posedge clk)
    n41295 <= n41294;
  initial
    n41295 = 8'b00000000;
endmodule

module wsu_ereg_33
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n41170;
  wire n41171;
  wire n41172;
  wire n41173;
  wire n41174;
  wire n41175;
  wire n41176;
  wire n41177;
  wire n41178;
  wire n41179;
  wire [7:0] n41180;
  wire [7:0] n41181;
  wire [7:0] n41183;
  wire n41189;
  wire n41190;
  wire n41191;
  wire n41193;
  wire n41194;
  wire n41195;
  wire n41197;
  wire n41198;
  wire n41199;
  wire n41201;
  wire n41202;
  wire n41203;
  wire n41205;
  wire n41206;
  wire n41207;
  wire n41209;
  wire n41210;
  wire n41211;
  wire n41213;
  wire n41214;
  wire n41215;
  wire n41217;
  wire n41218;
  wire n41219;
  wire n41221;
  wire n41222;
  wire n41223;
  wire [7:0] n41225;
  wire [7:0] n41226;
  reg [7:0] n41227;
  assign bus_dout = n41225;
  assign dout = dout_buffer;
  assign written = n41191;
  assign dout_buffer = n41227;
  assign adri = 8'b11001010;
  assign n41170 = bus_adr == adri;
  assign n41171 = bus_wren & n41170;
  assign n41172 = bus_din[0];
  assign n41173 = bus_din[1];
  assign n41174 = bus_din[2];
  assign n41175 = bus_din[3];
  assign n41176 = bus_din[4];
  assign n41177 = bus_din[5];
  assign n41178 = bus_din[6];
  assign n41179 = bus_din[7];
  assign n41180 = {n41179, n41178, n41177, n41176, n41175, n41174, n41173, n41172};
  assign n41181 = n41171 ? n41180 : dout_buffer;
  assign n41183 = bus_rst ? 8'b00000000 : n41181;
  assign n41189 = bus_adr == adri;
  assign n41190 = bus_wren & n41189;
  assign n41191 = n41190 ? 1'b1 : 1'b0;
  assign n41193 = din[0];
  assign n41194 = bus_adr == adri;
  assign n41195 = n41194 ? n41193 : 1'b0;
  assign n41197 = din[1];
  assign n41198 = bus_adr == adri;
  assign n41199 = n41198 ? n41197 : 1'b0;
  assign n41201 = din[2];
  assign n41202 = bus_adr == adri;
  assign n41203 = n41202 ? n41201 : 1'b0;
  assign n41205 = din[3];
  assign n41206 = bus_adr == adri;
  assign n41207 = n41206 ? n41205 : 1'b0;
  assign n41209 = din[4];
  assign n41210 = bus_adr == adri;
  assign n41211 = n41210 ? n41209 : 1'b0;
  assign n41213 = din[5];
  assign n41214 = bus_adr == adri;
  assign n41215 = n41214 ? n41213 : 1'b0;
  assign n41217 = din[6];
  assign n41218 = bus_adr == adri;
  assign n41219 = n41218 ? n41217 : 1'b0;
  assign n41221 = din[7];
  assign n41222 = bus_adr == adri;
  assign n41223 = n41222 ? n41221 : 1'b0;
  assign n41225 = {n41223, n41219, n41215, n41211, n41207, n41203, n41199, n41195};
  assign n41226 = ws_step ? n41183 : dout_buffer;
  always @(posedge clk)
    n41227 <= n41226;
  initial
    n41227 = 8'b00000000;
endmodule

module wsu_ereg_34
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n40258;
  wire n40259;
  wire n40260;
  wire n40261;
  wire n40262;
  wire n40263;
  wire n40264;
  wire n40265;
  wire n40266;
  wire n40267;
  wire [7:0] n40268;
  wire [7:0] n40269;
  wire [7:0] n40271;
  wire n40277;
  wire n40278;
  wire n40279;
  wire n40281;
  wire n40282;
  wire n40283;
  wire n40285;
  wire n40286;
  wire n40287;
  wire n40289;
  wire n40290;
  wire n40291;
  wire n40293;
  wire n40294;
  wire n40295;
  wire n40297;
  wire n40298;
  wire n40299;
  wire n40301;
  wire n40302;
  wire n40303;
  wire n40305;
  wire n40306;
  wire n40307;
  wire n40309;
  wire n40310;
  wire n40311;
  wire [7:0] n40313;
  wire [7:0] n40314;
  reg [7:0] n40315;
  assign bus_dout = n40313;
  assign dout = dout_buffer;
  assign written = n40279;
  assign dout_buffer = n40315;
  assign adri = 8'b10010001;
  assign n40258 = bus_adr == adri;
  assign n40259 = bus_wren & n40258;
  assign n40260 = bus_din[0];
  assign n40261 = bus_din[1];
  assign n40262 = bus_din[2];
  assign n40263 = bus_din[3];
  assign n40264 = bus_din[4];
  assign n40265 = bus_din[5];
  assign n40266 = bus_din[6];
  assign n40267 = bus_din[7];
  assign n40268 = {n40267, n40266, n40265, n40264, n40263, n40262, n40261, n40260};
  assign n40269 = n40259 ? n40268 : dout_buffer;
  assign n40271 = bus_rst ? 8'b00000000 : n40269;
  assign n40277 = bus_adr == adri;
  assign n40278 = bus_wren & n40277;
  assign n40279 = n40278 ? 1'b1 : 1'b0;
  assign n40281 = din[0];
  assign n40282 = bus_adr == adri;
  assign n40283 = n40282 ? n40281 : 1'b0;
  assign n40285 = din[1];
  assign n40286 = bus_adr == adri;
  assign n40287 = n40286 ? n40285 : 1'b0;
  assign n40289 = din[2];
  assign n40290 = bus_adr == adri;
  assign n40291 = n40290 ? n40289 : 1'b0;
  assign n40293 = din[3];
  assign n40294 = bus_adr == adri;
  assign n40295 = n40294 ? n40293 : 1'b0;
  assign n40297 = din[4];
  assign n40298 = bus_adr == adri;
  assign n40299 = n40298 ? n40297 : 1'b0;
  assign n40301 = din[5];
  assign n40302 = bus_adr == adri;
  assign n40303 = n40302 ? n40301 : 1'b0;
  assign n40305 = din[6];
  assign n40306 = bus_adr == adri;
  assign n40307 = n40306 ? n40305 : 1'b0;
  assign n40309 = din[7];
  assign n40310 = bus_adr == adri;
  assign n40311 = n40310 ? n40309 : 1'b0;
  assign n40313 = {n40311, n40307, n40303, n40299, n40295, n40291, n40287, n40283};
  assign n40314 = ws_step ? n40271 : dout_buffer;
  always @(posedge clk)
    n40315 <= n40314;
  initial
    n40315 = 8'b00000000;
endmodule

module wsu_ereg_35
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n40190;
  wire n40191;
  wire n40192;
  wire n40193;
  wire n40194;
  wire n40195;
  wire n40196;
  wire n40197;
  wire n40198;
  wire n40199;
  wire [7:0] n40200;
  wire [7:0] n40201;
  wire [7:0] n40203;
  wire n40209;
  wire n40210;
  wire n40211;
  wire n40213;
  wire n40214;
  wire n40215;
  wire n40217;
  wire n40218;
  wire n40219;
  wire n40221;
  wire n40222;
  wire n40223;
  wire n40225;
  wire n40226;
  wire n40227;
  wire n40229;
  wire n40230;
  wire n40231;
  wire n40233;
  wire n40234;
  wire n40235;
  wire n40237;
  wire n40238;
  wire n40239;
  wire n40241;
  wire n40242;
  wire n40243;
  wire [7:0] n40245;
  wire [7:0] n40246;
  reg [7:0] n40247;
  assign bus_dout = n40245;
  assign dout = dout_buffer;
  assign written = n40211;
  assign dout_buffer = n40247;
  assign adri = 8'b10010000;
  assign n40190 = bus_adr == adri;
  assign n40191 = bus_wren & n40190;
  assign n40192 = bus_din[0];
  assign n40193 = bus_din[1];
  assign n40194 = bus_din[2];
  assign n40195 = bus_din[3];
  assign n40196 = bus_din[4];
  assign n40197 = bus_din[5];
  assign n40198 = bus_din[6];
  assign n40199 = bus_din[7];
  assign n40200 = {n40199, n40198, n40197, n40196, n40195, n40194, n40193, n40192};
  assign n40201 = n40191 ? n40200 : dout_buffer;
  assign n40203 = bus_rst ? 8'b00000000 : n40201;
  assign n40209 = bus_adr == adri;
  assign n40210 = bus_wren & n40209;
  assign n40211 = n40210 ? 1'b1 : 1'b0;
  assign n40213 = din[0];
  assign n40214 = bus_adr == adri;
  assign n40215 = n40214 ? n40213 : 1'b0;
  assign n40217 = din[1];
  assign n40218 = bus_adr == adri;
  assign n40219 = n40218 ? n40217 : 1'b0;
  assign n40221 = din[2];
  assign n40222 = bus_adr == adri;
  assign n40223 = n40222 ? n40221 : 1'b0;
  assign n40225 = din[3];
  assign n40226 = bus_adr == adri;
  assign n40227 = n40226 ? n40225 : 1'b0;
  assign n40229 = din[4];
  assign n40230 = bus_adr == adri;
  assign n40231 = n40230 ? n40229 : 1'b0;
  assign n40233 = din[5];
  assign n40234 = bus_adr == adri;
  assign n40235 = n40234 ? n40233 : 1'b0;
  assign n40237 = din[6];
  assign n40238 = bus_adr == adri;
  assign n40239 = n40238 ? n40237 : 1'b0;
  assign n40241 = din[7];
  assign n40242 = bus_adr == adri;
  assign n40243 = n40242 ? n40241 : 1'b0;
  assign n40245 = {n40243, n40239, n40235, n40231, n40227, n40223, n40219, n40215};
  assign n40246 = ws_step ? n40203 : dout_buffer;
  always @(posedge clk)
    n40247 <= n40246;
  initial
    n40247 = 8'b00000000;
endmodule

module wsu_ereg_36
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n40122;
  wire n40123;
  wire n40124;
  wire n40125;
  wire n40126;
  wire n40127;
  wire n40128;
  wire n40129;
  wire n40130;
  wire n40131;
  wire [7:0] n40132;
  wire [7:0] n40133;
  wire [7:0] n40135;
  wire n40141;
  wire n40142;
  wire n40143;
  wire n40145;
  wire n40146;
  wire n40147;
  wire n40149;
  wire n40150;
  wire n40151;
  wire n40153;
  wire n40154;
  wire n40155;
  wire n40157;
  wire n40158;
  wire n40159;
  wire n40161;
  wire n40162;
  wire n40163;
  wire n40165;
  wire n40166;
  wire n40167;
  wire n40169;
  wire n40170;
  wire n40171;
  wire n40173;
  wire n40174;
  wire n40175;
  wire [7:0] n40177;
  wire [7:0] n40178;
  reg [7:0] n40179;
  assign bus_dout = n40177;
  assign dout = dout_buffer;
  assign written = n40143;
  assign dout_buffer = n40179;
  assign adri = 8'b10001111;
  assign n40122 = bus_adr == adri;
  assign n40123 = bus_wren & n40122;
  assign n40124 = bus_din[0];
  assign n40125 = bus_din[1];
  assign n40126 = bus_din[2];
  assign n40127 = bus_din[3];
  assign n40128 = bus_din[4];
  assign n40129 = bus_din[5];
  assign n40130 = bus_din[6];
  assign n40131 = bus_din[7];
  assign n40132 = {n40131, n40130, n40129, n40128, n40127, n40126, n40125, n40124};
  assign n40133 = n40123 ? n40132 : dout_buffer;
  assign n40135 = bus_rst ? 8'b00000000 : n40133;
  assign n40141 = bus_adr == adri;
  assign n40142 = bus_wren & n40141;
  assign n40143 = n40142 ? 1'b1 : 1'b0;
  assign n40145 = din[0];
  assign n40146 = bus_adr == adri;
  assign n40147 = n40146 ? n40145 : 1'b0;
  assign n40149 = din[1];
  assign n40150 = bus_adr == adri;
  assign n40151 = n40150 ? n40149 : 1'b0;
  assign n40153 = din[2];
  assign n40154 = bus_adr == adri;
  assign n40155 = n40154 ? n40153 : 1'b0;
  assign n40157 = din[3];
  assign n40158 = bus_adr == adri;
  assign n40159 = n40158 ? n40157 : 1'b0;
  assign n40161 = din[4];
  assign n40162 = bus_adr == adri;
  assign n40163 = n40162 ? n40161 : 1'b0;
  assign n40165 = din[5];
  assign n40166 = bus_adr == adri;
  assign n40167 = n40166 ? n40165 : 1'b0;
  assign n40169 = din[6];
  assign n40170 = bus_adr == adri;
  assign n40171 = n40170 ? n40169 : 1'b0;
  assign n40173 = din[7];
  assign n40174 = bus_adr == adri;
  assign n40175 = n40174 ? n40173 : 1'b0;
  assign n40177 = {n40175, n40171, n40167, n40163, n40159, n40155, n40151, n40147};
  assign n40178 = ws_step ? n40135 : dout_buffer;
  always @(posedge clk)
    n40179 <= n40178;
  initial
    n40179 = 8'b00000000;
endmodule

module wsu_ereg_ss_5
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  din,
   output dout);
  wire dout_buffer;
  wire [6:0] adri;
  wire n29975;
  wire n29976;
  wire n29977;
  wire n29978;
  wire n29980;
  wire n29985;
  wire n29986;
  wire [63:0] n30051;
  wire n30052;
  reg n30053;
  assign bus_dout = n30051;
  assign dout = dout_buffer;
  assign dout_buffer = n30053;
  assign adri = 7'b0010111;
  assign n29975 = bus_adr == adri;
  assign n29976 = bus_wren & n29975;
  assign n29977 = bus_din[0];
  assign n29978 = n29976 ? n29977 : dout_buffer;
  assign n29980 = bus_rst ? 1'b0 : n29978;
  assign n29985 = bus_adr == adri;
  assign n29986 = n29985 ? din : 1'b0;
  assign n30051 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n29986};
  assign n30052 = ws_step ? n29980 : dout_buffer;
  always @(posedge clk)
    n30053 <= n30052;
  initial
    n30053 = 1'b0;
endmodule

module wsu_ereg_ss_6
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [35:0] din,
   output [35:0] dout);
  wire [35:0] dout_buffer;
  wire [6:0] adri;
  wire n29746;
  wire n29747;
  wire n29748;
  wire n29749;
  wire n29750;
  wire n29751;
  wire n29752;
  wire n29753;
  wire n29754;
  wire n29755;
  wire n29756;
  wire n29757;
  wire n29758;
  wire n29759;
  wire n29760;
  wire n29761;
  wire n29762;
  wire n29763;
  wire n29764;
  wire n29765;
  wire n29766;
  wire n29767;
  wire n29768;
  wire n29769;
  wire n29770;
  wire n29771;
  wire n29772;
  wire n29773;
  wire n29774;
  wire n29775;
  wire n29776;
  wire n29777;
  wire n29778;
  wire n29779;
  wire n29780;
  wire n29781;
  wire n29782;
  wire n29783;
  wire [35:0] n29784;
  wire [35:0] n29785;
  wire [35:0] n29787;
  wire n29792;
  wire n29793;
  wire n29794;
  wire n29796;
  wire n29797;
  wire n29798;
  wire n29800;
  wire n29801;
  wire n29802;
  wire n29804;
  wire n29805;
  wire n29806;
  wire n29808;
  wire n29809;
  wire n29810;
  wire n29812;
  wire n29813;
  wire n29814;
  wire n29816;
  wire n29817;
  wire n29818;
  wire n29820;
  wire n29821;
  wire n29822;
  wire n29824;
  wire n29825;
  wire n29826;
  wire n29828;
  wire n29829;
  wire n29830;
  wire n29832;
  wire n29833;
  wire n29834;
  wire n29836;
  wire n29837;
  wire n29838;
  wire n29840;
  wire n29841;
  wire n29842;
  wire n29844;
  wire n29845;
  wire n29846;
  wire n29848;
  wire n29849;
  wire n29850;
  wire n29852;
  wire n29853;
  wire n29854;
  wire n29856;
  wire n29857;
  wire n29858;
  wire n29860;
  wire n29861;
  wire n29862;
  wire n29864;
  wire n29865;
  wire n29866;
  wire n29868;
  wire n29869;
  wire n29870;
  wire n29872;
  wire n29873;
  wire n29874;
  wire n29876;
  wire n29877;
  wire n29878;
  wire n29880;
  wire n29881;
  wire n29882;
  wire n29884;
  wire n29885;
  wire n29886;
  wire n29888;
  wire n29889;
  wire n29890;
  wire n29892;
  wire n29893;
  wire n29894;
  wire n29896;
  wire n29897;
  wire n29898;
  wire n29900;
  wire n29901;
  wire n29902;
  wire n29904;
  wire n29905;
  wire n29906;
  wire n29908;
  wire n29909;
  wire n29910;
  wire n29912;
  wire n29913;
  wire n29914;
  wire n29916;
  wire n29917;
  wire n29918;
  wire n29920;
  wire n29921;
  wire n29922;
  wire n29924;
  wire n29925;
  wire n29926;
  wire n29928;
  wire n29929;
  wire n29930;
  wire n29932;
  wire n29933;
  wire n29934;
  wire [63:0] n29964;
  wire [35:0] n29965;
  reg [35:0] n29966;
  assign bus_dout = n29964;
  assign dout = dout_buffer;
  assign dout_buffer = n29966;
  assign adri = 7'b0011011;
  assign n29746 = bus_adr == adri;
  assign n29747 = bus_wren & n29746;
  assign n29748 = bus_din[0];
  assign n29749 = bus_din[1];
  assign n29750 = bus_din[2];
  assign n29751 = bus_din[3];
  assign n29752 = bus_din[4];
  assign n29753 = bus_din[5];
  assign n29754 = bus_din[6];
  assign n29755 = bus_din[7];
  assign n29756 = bus_din[8];
  assign n29757 = bus_din[9];
  assign n29758 = bus_din[10];
  assign n29759 = bus_din[11];
  assign n29760 = bus_din[12];
  assign n29761 = bus_din[13];
  assign n29762 = bus_din[14];
  assign n29763 = bus_din[15];
  assign n29764 = bus_din[16];
  assign n29765 = bus_din[17];
  assign n29766 = bus_din[18];
  assign n29767 = bus_din[19];
  assign n29768 = bus_din[20];
  assign n29769 = bus_din[21];
  assign n29770 = bus_din[22];
  assign n29771 = bus_din[23];
  assign n29772 = bus_din[24];
  assign n29773 = bus_din[25];
  assign n29774 = bus_din[26];
  assign n29775 = bus_din[27];
  assign n29776 = bus_din[28];
  assign n29777 = bus_din[29];
  assign n29778 = bus_din[30];
  assign n29779 = bus_din[31];
  assign n29780 = bus_din[32];
  assign n29781 = bus_din[33];
  assign n29782 = bus_din[34];
  assign n29783 = bus_din[35];
  assign n29784 = {n29783, n29782, n29781, n29780, n29779, n29778, n29777, n29776, n29775, n29774, n29773, n29772, n29771, n29770, n29769, n29768, n29767, n29766, n29765, n29764, n29763, n29762, n29761, n29760, n29759, n29758, n29757, n29756, n29755, n29754, n29753, n29752, n29751, n29750, n29749, n29748};
  assign n29785 = n29747 ? n29784 : dout_buffer;
  assign n29787 = bus_rst ? 36'b000000000000000000000000000000000000 : n29785;
  assign n29792 = din[0];
  assign n29793 = bus_adr == adri;
  assign n29794 = n29793 ? n29792 : 1'b0;
  assign n29796 = din[1];
  assign n29797 = bus_adr == adri;
  assign n29798 = n29797 ? n29796 : 1'b0;
  assign n29800 = din[2];
  assign n29801 = bus_adr == adri;
  assign n29802 = n29801 ? n29800 : 1'b0;
  assign n29804 = din[3];
  assign n29805 = bus_adr == adri;
  assign n29806 = n29805 ? n29804 : 1'b0;
  assign n29808 = din[4];
  assign n29809 = bus_adr == adri;
  assign n29810 = n29809 ? n29808 : 1'b0;
  assign n29812 = din[5];
  assign n29813 = bus_adr == adri;
  assign n29814 = n29813 ? n29812 : 1'b0;
  assign n29816 = din[6];
  assign n29817 = bus_adr == adri;
  assign n29818 = n29817 ? n29816 : 1'b0;
  assign n29820 = din[7];
  assign n29821 = bus_adr == adri;
  assign n29822 = n29821 ? n29820 : 1'b0;
  assign n29824 = din[8];
  assign n29825 = bus_adr == adri;
  assign n29826 = n29825 ? n29824 : 1'b0;
  assign n29828 = din[9];
  assign n29829 = bus_adr == adri;
  assign n29830 = n29829 ? n29828 : 1'b0;
  assign n29832 = din[10];
  assign n29833 = bus_adr == adri;
  assign n29834 = n29833 ? n29832 : 1'b0;
  assign n29836 = din[11];
  assign n29837 = bus_adr == adri;
  assign n29838 = n29837 ? n29836 : 1'b0;
  assign n29840 = din[12];
  assign n29841 = bus_adr == adri;
  assign n29842 = n29841 ? n29840 : 1'b0;
  assign n29844 = din[13];
  assign n29845 = bus_adr == adri;
  assign n29846 = n29845 ? n29844 : 1'b0;
  assign n29848 = din[14];
  assign n29849 = bus_adr == adri;
  assign n29850 = n29849 ? n29848 : 1'b0;
  assign n29852 = din[15];
  assign n29853 = bus_adr == adri;
  assign n29854 = n29853 ? n29852 : 1'b0;
  assign n29856 = din[16];
  assign n29857 = bus_adr == adri;
  assign n29858 = n29857 ? n29856 : 1'b0;
  assign n29860 = din[17];
  assign n29861 = bus_adr == adri;
  assign n29862 = n29861 ? n29860 : 1'b0;
  assign n29864 = din[18];
  assign n29865 = bus_adr == adri;
  assign n29866 = n29865 ? n29864 : 1'b0;
  assign n29868 = din[19];
  assign n29869 = bus_adr == adri;
  assign n29870 = n29869 ? n29868 : 1'b0;
  assign n29872 = din[20];
  assign n29873 = bus_adr == adri;
  assign n29874 = n29873 ? n29872 : 1'b0;
  assign n29876 = din[21];
  assign n29877 = bus_adr == adri;
  assign n29878 = n29877 ? n29876 : 1'b0;
  assign n29880 = din[22];
  assign n29881 = bus_adr == adri;
  assign n29882 = n29881 ? n29880 : 1'b0;
  assign n29884 = din[23];
  assign n29885 = bus_adr == adri;
  assign n29886 = n29885 ? n29884 : 1'b0;
  assign n29888 = din[24];
  assign n29889 = bus_adr == adri;
  assign n29890 = n29889 ? n29888 : 1'b0;
  assign n29892 = din[25];
  assign n29893 = bus_adr == adri;
  assign n29894 = n29893 ? n29892 : 1'b0;
  assign n29896 = din[26];
  assign n29897 = bus_adr == adri;
  assign n29898 = n29897 ? n29896 : 1'b0;
  assign n29900 = din[27];
  assign n29901 = bus_adr == adri;
  assign n29902 = n29901 ? n29900 : 1'b0;
  assign n29904 = din[28];
  assign n29905 = bus_adr == adri;
  assign n29906 = n29905 ? n29904 : 1'b0;
  assign n29908 = din[29];
  assign n29909 = bus_adr == adri;
  assign n29910 = n29909 ? n29908 : 1'b0;
  assign n29912 = din[30];
  assign n29913 = bus_adr == adri;
  assign n29914 = n29913 ? n29912 : 1'b0;
  assign n29916 = din[31];
  assign n29917 = bus_adr == adri;
  assign n29918 = n29917 ? n29916 : 1'b0;
  assign n29920 = din[32];
  assign n29921 = bus_adr == adri;
  assign n29922 = n29921 ? n29920 : 1'b0;
  assign n29924 = din[33];
  assign n29925 = bus_adr == adri;
  assign n29926 = n29925 ? n29924 : 1'b0;
  assign n29928 = din[34];
  assign n29929 = bus_adr == adri;
  assign n29930 = n29929 ? n29928 : 1'b0;
  assign n29932 = din[35];
  assign n29933 = bus_adr == adri;
  assign n29934 = n29933 ? n29932 : 1'b0;
  assign n29964 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n29934, n29930, n29926, n29922, n29918, n29914, n29910, n29906, n29902, n29898, n29894, n29890, n29886, n29882, n29878, n29874, n29870, n29866, n29862, n29858, n29854, n29850, n29846, n29842, n29838, n29834, n29830, n29826, n29822, n29818, n29814, n29810, n29806, n29802, n29798, n29794};
  assign n29965 = ws_step ? n29787 : dout_buffer;
  always @(posedge clk)
    n29966 <= n29965;
  initial
    n29966 = 36'b000000000000000000000000000000000000;
endmodule

module wsu_ereg_ss_7
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [15:0] din,
   output [15:0] dout);
  wire [15:0] dout_buffer;
  wire [6:0] adri;
  wire n29597;
  wire n29598;
  wire n29599;
  wire n29600;
  wire n29601;
  wire n29602;
  wire n29603;
  wire n29604;
  wire n29605;
  wire n29606;
  wire n29607;
  wire n29608;
  wire n29609;
  wire n29610;
  wire n29611;
  wire n29612;
  wire n29613;
  wire n29614;
  wire [15:0] n29615;
  wire [15:0] n29616;
  wire [15:0] n29618;
  wire n29623;
  wire n29624;
  wire n29625;
  wire n29627;
  wire n29628;
  wire n29629;
  wire n29631;
  wire n29632;
  wire n29633;
  wire n29635;
  wire n29636;
  wire n29637;
  wire n29639;
  wire n29640;
  wire n29641;
  wire n29643;
  wire n29644;
  wire n29645;
  wire n29647;
  wire n29648;
  wire n29649;
  wire n29651;
  wire n29652;
  wire n29653;
  wire n29655;
  wire n29656;
  wire n29657;
  wire n29659;
  wire n29660;
  wire n29661;
  wire n29663;
  wire n29664;
  wire n29665;
  wire n29667;
  wire n29668;
  wire n29669;
  wire n29671;
  wire n29672;
  wire n29673;
  wire n29675;
  wire n29676;
  wire n29677;
  wire n29679;
  wire n29680;
  wire n29681;
  wire n29683;
  wire n29684;
  wire n29685;
  wire [63:0] n29735;
  wire [15:0] n29736;
  reg [15:0] n29737;
  assign bus_dout = n29735;
  assign dout = dout_buffer;
  assign dout_buffer = n29737;
  assign adri = 7'b0000111;
  assign n29597 = bus_adr == adri;
  assign n29598 = bus_wren & n29597;
  assign n29599 = bus_din[0];
  assign n29600 = bus_din[1];
  assign n29601 = bus_din[2];
  assign n29602 = bus_din[3];
  assign n29603 = bus_din[4];
  assign n29604 = bus_din[5];
  assign n29605 = bus_din[6];
  assign n29606 = bus_din[7];
  assign n29607 = bus_din[8];
  assign n29608 = bus_din[9];
  assign n29609 = bus_din[10];
  assign n29610 = bus_din[11];
  assign n29611 = bus_din[12];
  assign n29612 = bus_din[13];
  assign n29613 = bus_din[14];
  assign n29614 = bus_din[15];
  assign n29615 = {n29614, n29613, n29612, n29611, n29610, n29609, n29608, n29607, n29606, n29605, n29604, n29603, n29602, n29601, n29600, n29599};
  assign n29616 = n29598 ? n29615 : dout_buffer;
  assign n29618 = bus_rst ? 16'b1001111011111111 : n29616;
  assign n29623 = din[0];
  assign n29624 = bus_adr == adri;
  assign n29625 = n29624 ? n29623 : 1'b0;
  assign n29627 = din[1];
  assign n29628 = bus_adr == adri;
  assign n29629 = n29628 ? n29627 : 1'b0;
  assign n29631 = din[2];
  assign n29632 = bus_adr == adri;
  assign n29633 = n29632 ? n29631 : 1'b0;
  assign n29635 = din[3];
  assign n29636 = bus_adr == adri;
  assign n29637 = n29636 ? n29635 : 1'b0;
  assign n29639 = din[4];
  assign n29640 = bus_adr == adri;
  assign n29641 = n29640 ? n29639 : 1'b0;
  assign n29643 = din[5];
  assign n29644 = bus_adr == adri;
  assign n29645 = n29644 ? n29643 : 1'b0;
  assign n29647 = din[6];
  assign n29648 = bus_adr == adri;
  assign n29649 = n29648 ? n29647 : 1'b0;
  assign n29651 = din[7];
  assign n29652 = bus_adr == adri;
  assign n29653 = n29652 ? n29651 : 1'b0;
  assign n29655 = din[8];
  assign n29656 = bus_adr == adri;
  assign n29657 = n29656 ? n29655 : 1'b0;
  assign n29659 = din[9];
  assign n29660 = bus_adr == adri;
  assign n29661 = n29660 ? n29659 : 1'b0;
  assign n29663 = din[10];
  assign n29664 = bus_adr == adri;
  assign n29665 = n29664 ? n29663 : 1'b0;
  assign n29667 = din[11];
  assign n29668 = bus_adr == adri;
  assign n29669 = n29668 ? n29667 : 1'b0;
  assign n29671 = din[12];
  assign n29672 = bus_adr == adri;
  assign n29673 = n29672 ? n29671 : 1'b0;
  assign n29675 = din[13];
  assign n29676 = bus_adr == adri;
  assign n29677 = n29676 ? n29675 : 1'b0;
  assign n29679 = din[14];
  assign n29680 = bus_adr == adri;
  assign n29681 = n29680 ? n29679 : 1'b0;
  assign n29683 = din[15];
  assign n29684 = bus_adr == adri;
  assign n29685 = n29684 ? n29683 : 1'b0;
  assign n29735 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n29685, n29681, n29677, n29673, n29669, n29665, n29661, n29657, n29653, n29649, n29645, n29641, n29637, n29633, n29629, n29625};
  assign n29736 = ws_step ? n29618 : dout_buffer;
  always @(posedge clk)
    n29737 <= n29736;
  initial
    n29737 = 16'b1001111011111111;
endmodule

module wsu_ereg_37
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n29531;
  wire n29532;
  wire n29533;
  wire n29534;
  wire n29535;
  wire n29536;
  wire n29537;
  wire n29538;
  wire n29539;
  wire n29540;
  wire [7:0] n29541;
  wire [7:0] n29542;
  wire [7:0] n29544;
  wire n29550;
  wire n29551;
  wire n29552;
  wire n29554;
  wire n29555;
  wire n29556;
  wire n29558;
  wire n29559;
  wire n29560;
  wire n29562;
  wire n29563;
  wire n29564;
  wire n29566;
  wire n29567;
  wire n29568;
  wire n29570;
  wire n29571;
  wire n29572;
  wire n29574;
  wire n29575;
  wire n29576;
  wire n29578;
  wire n29579;
  wire n29580;
  wire n29582;
  wire n29583;
  wire n29584;
  wire [7:0] n29586;
  wire [7:0] n29587;
  reg [7:0] n29588;
  assign bus_dout = n29586;
  assign dout = dout_buffer;
  assign written = n29552;
  assign dout_buffer = n29588;
  assign adri = 8'b10101011;
  assign n29531 = bus_adr == adri;
  assign n29532 = bus_wren & n29531;
  assign n29533 = bus_din[0];
  assign n29534 = bus_din[1];
  assign n29535 = bus_din[2];
  assign n29536 = bus_din[3];
  assign n29537 = bus_din[4];
  assign n29538 = bus_din[5];
  assign n29539 = bus_din[6];
  assign n29540 = bus_din[7];
  assign n29541 = {n29540, n29539, n29538, n29537, n29536, n29535, n29534, n29533};
  assign n29542 = n29532 ? n29541 : dout_buffer;
  assign n29544 = bus_rst ? 8'b00000000 : n29542;
  assign n29550 = bus_adr == adri;
  assign n29551 = bus_wren & n29550;
  assign n29552 = n29551 ? 1'b1 : 1'b0;
  assign n29554 = din[0];
  assign n29555 = bus_adr == adri;
  assign n29556 = n29555 ? n29554 : 1'b0;
  assign n29558 = din[1];
  assign n29559 = bus_adr == adri;
  assign n29560 = n29559 ? n29558 : 1'b0;
  assign n29562 = din[2];
  assign n29563 = bus_adr == adri;
  assign n29564 = n29563 ? n29562 : 1'b0;
  assign n29566 = din[3];
  assign n29567 = bus_adr == adri;
  assign n29568 = n29567 ? n29566 : 1'b0;
  assign n29570 = din[4];
  assign n29571 = bus_adr == adri;
  assign n29572 = n29571 ? n29570 : 1'b0;
  assign n29574 = din[5];
  assign n29575 = bus_adr == adri;
  assign n29576 = n29575 ? n29574 : 1'b0;
  assign n29578 = din[6];
  assign n29579 = bus_adr == adri;
  assign n29580 = n29579 ? n29578 : 1'b0;
  assign n29582 = din[7];
  assign n29583 = bus_adr == adri;
  assign n29584 = n29583 ? n29582 : 1'b0;
  assign n29586 = {n29584, n29580, n29576, n29572, n29568, n29564, n29560, n29556};
  assign n29587 = ws_step ? n29544 : dout_buffer;
  always @(posedge clk)
    n29588 <= n29587;
  initial
    n29588 = 8'b00000000;
endmodule

module wsu_ereg_38
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n29463;
  wire n29464;
  wire n29465;
  wire n29466;
  wire n29467;
  wire n29468;
  wire n29469;
  wire n29470;
  wire n29471;
  wire n29472;
  wire [7:0] n29473;
  wire [7:0] n29474;
  wire [7:0] n29476;
  wire n29482;
  wire n29483;
  wire n29484;
  wire n29486;
  wire n29487;
  wire n29488;
  wire n29490;
  wire n29491;
  wire n29492;
  wire n29494;
  wire n29495;
  wire n29496;
  wire n29498;
  wire n29499;
  wire n29500;
  wire n29502;
  wire n29503;
  wire n29504;
  wire n29506;
  wire n29507;
  wire n29508;
  wire n29510;
  wire n29511;
  wire n29512;
  wire n29514;
  wire n29515;
  wire n29516;
  wire [7:0] n29518;
  wire [7:0] n29519;
  reg [7:0] n29520;
  assign bus_dout = n29518;
  assign dout = dout_buffer;
  assign written = n29484;
  assign dout_buffer = n29520;
  assign adri = 8'b10101010;
  assign n29463 = bus_adr == adri;
  assign n29464 = bus_wren & n29463;
  assign n29465 = bus_din[0];
  assign n29466 = bus_din[1];
  assign n29467 = bus_din[2];
  assign n29468 = bus_din[3];
  assign n29469 = bus_din[4];
  assign n29470 = bus_din[5];
  assign n29471 = bus_din[6];
  assign n29472 = bus_din[7];
  assign n29473 = {n29472, n29471, n29470, n29469, n29468, n29467, n29466, n29465};
  assign n29474 = n29464 ? n29473 : dout_buffer;
  assign n29476 = bus_rst ? 8'b00000000 : n29474;
  assign n29482 = bus_adr == adri;
  assign n29483 = bus_wren & n29482;
  assign n29484 = n29483 ? 1'b1 : 1'b0;
  assign n29486 = din[0];
  assign n29487 = bus_adr == adri;
  assign n29488 = n29487 ? n29486 : 1'b0;
  assign n29490 = din[1];
  assign n29491 = bus_adr == adri;
  assign n29492 = n29491 ? n29490 : 1'b0;
  assign n29494 = din[2];
  assign n29495 = bus_adr == adri;
  assign n29496 = n29495 ? n29494 : 1'b0;
  assign n29498 = din[3];
  assign n29499 = bus_adr == adri;
  assign n29500 = n29499 ? n29498 : 1'b0;
  assign n29502 = din[4];
  assign n29503 = bus_adr == adri;
  assign n29504 = n29503 ? n29502 : 1'b0;
  assign n29506 = din[5];
  assign n29507 = bus_adr == adri;
  assign n29508 = n29507 ? n29506 : 1'b0;
  assign n29510 = din[6];
  assign n29511 = bus_adr == adri;
  assign n29512 = n29511 ? n29510 : 1'b0;
  assign n29514 = din[7];
  assign n29515 = bus_adr == adri;
  assign n29516 = n29515 ? n29514 : 1'b0;
  assign n29518 = {n29516, n29512, n29508, n29504, n29500, n29496, n29492, n29488};
  assign n29519 = ws_step ? n29476 : dout_buffer;
  always @(posedge clk)
    n29520 <= n29519;
  initial
    n29520 = 8'b00000000;
endmodule

module wsu_ereg_39
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n29395;
  wire n29396;
  wire n29397;
  wire n29398;
  wire n29399;
  wire n29400;
  wire n29401;
  wire n29402;
  wire n29403;
  wire n29404;
  wire [7:0] n29405;
  wire [7:0] n29406;
  wire [7:0] n29408;
  wire n29414;
  wire n29415;
  wire n29416;
  wire n29418;
  wire n29419;
  wire n29420;
  wire n29422;
  wire n29423;
  wire n29424;
  wire n29426;
  wire n29427;
  wire n29428;
  wire n29430;
  wire n29431;
  wire n29432;
  wire n29434;
  wire n29435;
  wire n29436;
  wire n29438;
  wire n29439;
  wire n29440;
  wire n29442;
  wire n29443;
  wire n29444;
  wire n29446;
  wire n29447;
  wire n29448;
  wire [7:0] n29450;
  wire [7:0] n29451;
  reg [7:0] n29452;
  assign bus_dout = n29450;
  assign dout = dout_buffer;
  assign written = n29416;
  assign dout_buffer = n29452;
  assign adri = 8'b10101001;
  assign n29395 = bus_adr == adri;
  assign n29396 = bus_wren & n29395;
  assign n29397 = bus_din[0];
  assign n29398 = bus_din[1];
  assign n29399 = bus_din[2];
  assign n29400 = bus_din[3];
  assign n29401 = bus_din[4];
  assign n29402 = bus_din[5];
  assign n29403 = bus_din[6];
  assign n29404 = bus_din[7];
  assign n29405 = {n29404, n29403, n29402, n29401, n29400, n29399, n29398, n29397};
  assign n29406 = n29396 ? n29405 : dout_buffer;
  assign n29408 = bus_rst ? 8'b00000000 : n29406;
  assign n29414 = bus_adr == adri;
  assign n29415 = bus_wren & n29414;
  assign n29416 = n29415 ? 1'b1 : 1'b0;
  assign n29418 = din[0];
  assign n29419 = bus_adr == adri;
  assign n29420 = n29419 ? n29418 : 1'b0;
  assign n29422 = din[1];
  assign n29423 = bus_adr == adri;
  assign n29424 = n29423 ? n29422 : 1'b0;
  assign n29426 = din[2];
  assign n29427 = bus_adr == adri;
  assign n29428 = n29427 ? n29426 : 1'b0;
  assign n29430 = din[3];
  assign n29431 = bus_adr == adri;
  assign n29432 = n29431 ? n29430 : 1'b0;
  assign n29434 = din[4];
  assign n29435 = bus_adr == adri;
  assign n29436 = n29435 ? n29434 : 1'b0;
  assign n29438 = din[5];
  assign n29439 = bus_adr == adri;
  assign n29440 = n29439 ? n29438 : 1'b0;
  assign n29442 = din[6];
  assign n29443 = bus_adr == adri;
  assign n29444 = n29443 ? n29442 : 1'b0;
  assign n29446 = din[7];
  assign n29447 = bus_adr == adri;
  assign n29448 = n29447 ? n29446 : 1'b0;
  assign n29450 = {n29448, n29444, n29440, n29436, n29432, n29428, n29424, n29420};
  assign n29451 = ws_step ? n29408 : dout_buffer;
  always @(posedge clk)
    n29452 <= n29451;
  initial
    n29452 = 8'b00000000;
endmodule

module wsu_ereg_40
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n29327;
  wire n29328;
  wire n29329;
  wire n29330;
  wire n29331;
  wire n29332;
  wire n29333;
  wire n29334;
  wire n29335;
  wire n29336;
  wire [7:0] n29337;
  wire [7:0] n29338;
  wire [7:0] n29340;
  wire n29346;
  wire n29347;
  wire n29348;
  wire n29350;
  wire n29351;
  wire n29352;
  wire n29354;
  wire n29355;
  wire n29356;
  wire n29358;
  wire n29359;
  wire n29360;
  wire n29362;
  wire n29363;
  wire n29364;
  wire n29366;
  wire n29367;
  wire n29368;
  wire n29370;
  wire n29371;
  wire n29372;
  wire n29374;
  wire n29375;
  wire n29376;
  wire n29378;
  wire n29379;
  wire n29380;
  wire [7:0] n29382;
  wire [7:0] n29383;
  reg [7:0] n29384;
  assign bus_dout = n29382;
  assign dout = dout_buffer;
  assign written = n29348;
  assign dout_buffer = n29384;
  assign adri = 8'b10101000;
  assign n29327 = bus_adr == adri;
  assign n29328 = bus_wren & n29327;
  assign n29329 = bus_din[0];
  assign n29330 = bus_din[1];
  assign n29331 = bus_din[2];
  assign n29332 = bus_din[3];
  assign n29333 = bus_din[4];
  assign n29334 = bus_din[5];
  assign n29335 = bus_din[6];
  assign n29336 = bus_din[7];
  assign n29337 = {n29336, n29335, n29334, n29333, n29332, n29331, n29330, n29329};
  assign n29338 = n29328 ? n29337 : dout_buffer;
  assign n29340 = bus_rst ? 8'b00000000 : n29338;
  assign n29346 = bus_adr == adri;
  assign n29347 = bus_wren & n29346;
  assign n29348 = n29347 ? 1'b1 : 1'b0;
  assign n29350 = din[0];
  assign n29351 = bus_adr == adri;
  assign n29352 = n29351 ? n29350 : 1'b0;
  assign n29354 = din[1];
  assign n29355 = bus_adr == adri;
  assign n29356 = n29355 ? n29354 : 1'b0;
  assign n29358 = din[2];
  assign n29359 = bus_adr == adri;
  assign n29360 = n29359 ? n29358 : 1'b0;
  assign n29362 = din[3];
  assign n29363 = bus_adr == adri;
  assign n29364 = n29363 ? n29362 : 1'b0;
  assign n29366 = din[4];
  assign n29367 = bus_adr == adri;
  assign n29368 = n29367 ? n29366 : 1'b0;
  assign n29370 = din[5];
  assign n29371 = bus_adr == adri;
  assign n29372 = n29371 ? n29370 : 1'b0;
  assign n29374 = din[6];
  assign n29375 = bus_adr == adri;
  assign n29376 = n29375 ? n29374 : 1'b0;
  assign n29378 = din[7];
  assign n29379 = bus_adr == adri;
  assign n29380 = n29379 ? n29378 : 1'b0;
  assign n29382 = {n29380, n29376, n29372, n29368, n29364, n29360, n29356, n29352};
  assign n29383 = ws_step ? n29340 : dout_buffer;
  always @(posedge clk)
    n29384 <= n29383;
  initial
    n29384 = 8'b00000000;
endmodule

module wsu_ereg_41
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n29259;
  wire n29260;
  wire n29261;
  wire n29262;
  wire n29263;
  wire n29264;
  wire n29265;
  wire n29266;
  wire n29267;
  wire n29268;
  wire [7:0] n29269;
  wire [7:0] n29270;
  wire [7:0] n29272;
  wire n29278;
  wire n29279;
  wire n29280;
  wire n29282;
  wire n29283;
  wire n29284;
  wire n29286;
  wire n29287;
  wire n29288;
  wire n29290;
  wire n29291;
  wire n29292;
  wire n29294;
  wire n29295;
  wire n29296;
  wire n29298;
  wire n29299;
  wire n29300;
  wire n29302;
  wire n29303;
  wire n29304;
  wire n29306;
  wire n29307;
  wire n29308;
  wire n29310;
  wire n29311;
  wire n29312;
  wire [7:0] n29314;
  wire [7:0] n29315;
  reg [7:0] n29316;
  assign bus_dout = n29314;
  assign dout = dout_buffer;
  assign written = n29280;
  assign dout_buffer = n29316;
  assign adri = 8'b10100111;
  assign n29259 = bus_adr == adri;
  assign n29260 = bus_wren & n29259;
  assign n29261 = bus_din[0];
  assign n29262 = bus_din[1];
  assign n29263 = bus_din[2];
  assign n29264 = bus_din[3];
  assign n29265 = bus_din[4];
  assign n29266 = bus_din[5];
  assign n29267 = bus_din[6];
  assign n29268 = bus_din[7];
  assign n29269 = {n29268, n29267, n29266, n29265, n29264, n29263, n29262, n29261};
  assign n29270 = n29260 ? n29269 : dout_buffer;
  assign n29272 = bus_rst ? 8'b00000000 : n29270;
  assign n29278 = bus_adr == adri;
  assign n29279 = bus_wren & n29278;
  assign n29280 = n29279 ? 1'b1 : 1'b0;
  assign n29282 = din[0];
  assign n29283 = bus_adr == adri;
  assign n29284 = n29283 ? n29282 : 1'b0;
  assign n29286 = din[1];
  assign n29287 = bus_adr == adri;
  assign n29288 = n29287 ? n29286 : 1'b0;
  assign n29290 = din[2];
  assign n29291 = bus_adr == adri;
  assign n29292 = n29291 ? n29290 : 1'b0;
  assign n29294 = din[3];
  assign n29295 = bus_adr == adri;
  assign n29296 = n29295 ? n29294 : 1'b0;
  assign n29298 = din[4];
  assign n29299 = bus_adr == adri;
  assign n29300 = n29299 ? n29298 : 1'b0;
  assign n29302 = din[5];
  assign n29303 = bus_adr == adri;
  assign n29304 = n29303 ? n29302 : 1'b0;
  assign n29306 = din[6];
  assign n29307 = bus_adr == adri;
  assign n29308 = n29307 ? n29306 : 1'b0;
  assign n29310 = din[7];
  assign n29311 = bus_adr == adri;
  assign n29312 = n29311 ? n29310 : 1'b0;
  assign n29314 = {n29312, n29308, n29304, n29300, n29296, n29292, n29288, n29284};
  assign n29315 = ws_step ? n29272 : dout_buffer;
  always @(posedge clk)
    n29316 <= n29315;
  initial
    n29316 = 8'b00000000;
endmodule

module wsu_ereg_42
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n29191;
  wire n29192;
  wire n29193;
  wire n29194;
  wire n29195;
  wire n29196;
  wire n29197;
  wire n29198;
  wire n29199;
  wire n29200;
  wire [7:0] n29201;
  wire [7:0] n29202;
  wire [7:0] n29204;
  wire n29210;
  wire n29211;
  wire n29212;
  wire n29214;
  wire n29215;
  wire n29216;
  wire n29218;
  wire n29219;
  wire n29220;
  wire n29222;
  wire n29223;
  wire n29224;
  wire n29226;
  wire n29227;
  wire n29228;
  wire n29230;
  wire n29231;
  wire n29232;
  wire n29234;
  wire n29235;
  wire n29236;
  wire n29238;
  wire n29239;
  wire n29240;
  wire n29242;
  wire n29243;
  wire n29244;
  wire [7:0] n29246;
  wire [7:0] n29247;
  reg [7:0] n29248;
  assign bus_dout = n29246;
  assign dout = dout_buffer;
  assign written = n29212;
  assign dout_buffer = n29248;
  assign adri = 8'b10100110;
  assign n29191 = bus_adr == adri;
  assign n29192 = bus_wren & n29191;
  assign n29193 = bus_din[0];
  assign n29194 = bus_din[1];
  assign n29195 = bus_din[2];
  assign n29196 = bus_din[3];
  assign n29197 = bus_din[4];
  assign n29198 = bus_din[5];
  assign n29199 = bus_din[6];
  assign n29200 = bus_din[7];
  assign n29201 = {n29200, n29199, n29198, n29197, n29196, n29195, n29194, n29193};
  assign n29202 = n29192 ? n29201 : dout_buffer;
  assign n29204 = bus_rst ? 8'b00000000 : n29202;
  assign n29210 = bus_adr == adri;
  assign n29211 = bus_wren & n29210;
  assign n29212 = n29211 ? 1'b1 : 1'b0;
  assign n29214 = din[0];
  assign n29215 = bus_adr == adri;
  assign n29216 = n29215 ? n29214 : 1'b0;
  assign n29218 = din[1];
  assign n29219 = bus_adr == adri;
  assign n29220 = n29219 ? n29218 : 1'b0;
  assign n29222 = din[2];
  assign n29223 = bus_adr == adri;
  assign n29224 = n29223 ? n29222 : 1'b0;
  assign n29226 = din[3];
  assign n29227 = bus_adr == adri;
  assign n29228 = n29227 ? n29226 : 1'b0;
  assign n29230 = din[4];
  assign n29231 = bus_adr == adri;
  assign n29232 = n29231 ? n29230 : 1'b0;
  assign n29234 = din[5];
  assign n29235 = bus_adr == adri;
  assign n29236 = n29235 ? n29234 : 1'b0;
  assign n29238 = din[6];
  assign n29239 = bus_adr == adri;
  assign n29240 = n29239 ? n29238 : 1'b0;
  assign n29242 = din[7];
  assign n29243 = bus_adr == adri;
  assign n29244 = n29243 ? n29242 : 1'b0;
  assign n29246 = {n29244, n29240, n29236, n29232, n29228, n29224, n29220, n29216};
  assign n29247 = ws_step ? n29204 : dout_buffer;
  always @(posedge clk)
    n29248 <= n29247;
  initial
    n29248 = 8'b00000000;
endmodule

module wsu_ereg_43
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n29123;
  wire n29124;
  wire n29125;
  wire n29126;
  wire n29127;
  wire n29128;
  wire n29129;
  wire n29130;
  wire n29131;
  wire n29132;
  wire [7:0] n29133;
  wire [7:0] n29134;
  wire [7:0] n29136;
  wire n29142;
  wire n29143;
  wire n29144;
  wire n29146;
  wire n29147;
  wire n29148;
  wire n29150;
  wire n29151;
  wire n29152;
  wire n29154;
  wire n29155;
  wire n29156;
  wire n29158;
  wire n29159;
  wire n29160;
  wire n29162;
  wire n29163;
  wire n29164;
  wire n29166;
  wire n29167;
  wire n29168;
  wire n29170;
  wire n29171;
  wire n29172;
  wire n29174;
  wire n29175;
  wire n29176;
  wire [7:0] n29178;
  wire [7:0] n29179;
  reg [7:0] n29180;
  assign bus_dout = n29178;
  assign dout = dout_buffer;
  assign written = n29144;
  assign dout_buffer = n29180;
  assign adri = 8'b10100101;
  assign n29123 = bus_adr == adri;
  assign n29124 = bus_wren & n29123;
  assign n29125 = bus_din[0];
  assign n29126 = bus_din[1];
  assign n29127 = bus_din[2];
  assign n29128 = bus_din[3];
  assign n29129 = bus_din[4];
  assign n29130 = bus_din[5];
  assign n29131 = bus_din[6];
  assign n29132 = bus_din[7];
  assign n29133 = {n29132, n29131, n29130, n29129, n29128, n29127, n29126, n29125};
  assign n29134 = n29124 ? n29133 : dout_buffer;
  assign n29136 = bus_rst ? 8'b00000000 : n29134;
  assign n29142 = bus_adr == adri;
  assign n29143 = bus_wren & n29142;
  assign n29144 = n29143 ? 1'b1 : 1'b0;
  assign n29146 = din[0];
  assign n29147 = bus_adr == adri;
  assign n29148 = n29147 ? n29146 : 1'b0;
  assign n29150 = din[1];
  assign n29151 = bus_adr == adri;
  assign n29152 = n29151 ? n29150 : 1'b0;
  assign n29154 = din[2];
  assign n29155 = bus_adr == adri;
  assign n29156 = n29155 ? n29154 : 1'b0;
  assign n29158 = din[3];
  assign n29159 = bus_adr == adri;
  assign n29160 = n29159 ? n29158 : 1'b0;
  assign n29162 = din[4];
  assign n29163 = bus_adr == adri;
  assign n29164 = n29163 ? n29162 : 1'b0;
  assign n29166 = din[5];
  assign n29167 = bus_adr == adri;
  assign n29168 = n29167 ? n29166 : 1'b0;
  assign n29170 = din[6];
  assign n29171 = bus_adr == adri;
  assign n29172 = n29171 ? n29170 : 1'b0;
  assign n29174 = din[7];
  assign n29175 = bus_adr == adri;
  assign n29176 = n29175 ? n29174 : 1'b0;
  assign n29178 = {n29176, n29172, n29168, n29164, n29160, n29156, n29152, n29148};
  assign n29179 = ws_step ? n29136 : dout_buffer;
  always @(posedge clk)
    n29180 <= n29179;
  initial
    n29180 = 8'b00000000;
endmodule

module wsu_ereg_44
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n29055;
  wire n29056;
  wire n29057;
  wire n29058;
  wire n29059;
  wire n29060;
  wire n29061;
  wire n29062;
  wire n29063;
  wire n29064;
  wire [7:0] n29065;
  wire [7:0] n29066;
  wire [7:0] n29068;
  wire n29074;
  wire n29075;
  wire n29076;
  wire n29078;
  wire n29079;
  wire n29080;
  wire n29082;
  wire n29083;
  wire n29084;
  wire n29086;
  wire n29087;
  wire n29088;
  wire n29090;
  wire n29091;
  wire n29092;
  wire n29094;
  wire n29095;
  wire n29096;
  wire n29098;
  wire n29099;
  wire n29100;
  wire n29102;
  wire n29103;
  wire n29104;
  wire n29106;
  wire n29107;
  wire n29108;
  wire [7:0] n29110;
  wire [7:0] n29111;
  reg [7:0] n29112;
  assign bus_dout = n29110;
  assign dout = dout_buffer;
  assign written = n29076;
  assign dout_buffer = n29112;
  assign adri = 8'b10100100;
  assign n29055 = bus_adr == adri;
  assign n29056 = bus_wren & n29055;
  assign n29057 = bus_din[0];
  assign n29058 = bus_din[1];
  assign n29059 = bus_din[2];
  assign n29060 = bus_din[3];
  assign n29061 = bus_din[4];
  assign n29062 = bus_din[5];
  assign n29063 = bus_din[6];
  assign n29064 = bus_din[7];
  assign n29065 = {n29064, n29063, n29062, n29061, n29060, n29059, n29058, n29057};
  assign n29066 = n29056 ? n29065 : dout_buffer;
  assign n29068 = bus_rst ? 8'b00000000 : n29066;
  assign n29074 = bus_adr == adri;
  assign n29075 = bus_wren & n29074;
  assign n29076 = n29075 ? 1'b1 : 1'b0;
  assign n29078 = din[0];
  assign n29079 = bus_adr == adri;
  assign n29080 = n29079 ? n29078 : 1'b0;
  assign n29082 = din[1];
  assign n29083 = bus_adr == adri;
  assign n29084 = n29083 ? n29082 : 1'b0;
  assign n29086 = din[2];
  assign n29087 = bus_adr == adri;
  assign n29088 = n29087 ? n29086 : 1'b0;
  assign n29090 = din[3];
  assign n29091 = bus_adr == adri;
  assign n29092 = n29091 ? n29090 : 1'b0;
  assign n29094 = din[4];
  assign n29095 = bus_adr == adri;
  assign n29096 = n29095 ? n29094 : 1'b0;
  assign n29098 = din[5];
  assign n29099 = bus_adr == adri;
  assign n29100 = n29099 ? n29098 : 1'b0;
  assign n29102 = din[6];
  assign n29103 = bus_adr == adri;
  assign n29104 = n29103 ? n29102 : 1'b0;
  assign n29106 = din[7];
  assign n29107 = bus_adr == adri;
  assign n29108 = n29107 ? n29106 : 1'b0;
  assign n29110 = {n29108, n29104, n29100, n29096, n29092, n29088, n29084, n29080};
  assign n29111 = ws_step ? n29068 : dout_buffer;
  always @(posedge clk)
    n29112 <= n29111;
  initial
    n29112 = 8'b00000000;
endmodule

module wsu_ereg_45
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [7:0] adri;
  wire n29003;
  wire n29004;
  wire n29005;
  wire n29006;
  wire n29007;
  wire n29008;
  wire [3:0] n29009;
  wire [3:0] n29010;
  wire [3:0] n29012;
  wire n29018;
  wire n29019;
  wire n29020;
  wire n29022;
  wire n29023;
  wire n29024;
  wire n29026;
  wire n29027;
  wire n29028;
  wire n29030;
  wire n29031;
  wire n29032;
  wire n29034;
  wire n29035;
  wire n29036;
  wire [7:0] n29042;
  wire [3:0] n29043;
  reg [3:0] n29044;
  assign bus_dout = n29042;
  assign dout = dout_buffer;
  assign written = n29020;
  assign dout_buffer = n29044;
  assign adri = 8'b10100010;
  assign n29003 = bus_adr == adri;
  assign n29004 = bus_wren & n29003;
  assign n29005 = bus_din[0];
  assign n29006 = bus_din[1];
  assign n29007 = bus_din[2];
  assign n29008 = bus_din[3];
  assign n29009 = {n29008, n29007, n29006, n29005};
  assign n29010 = n29004 ? n29009 : dout_buffer;
  assign n29012 = bus_rst ? 4'b0000 : n29010;
  assign n29018 = bus_adr == adri;
  assign n29019 = bus_wren & n29018;
  assign n29020 = n29019 ? 1'b1 : 1'b0;
  assign n29022 = din[0];
  assign n29023 = bus_adr == adri;
  assign n29024 = n29023 ? n29022 : 1'b0;
  assign n29026 = din[1];
  assign n29027 = bus_adr == adri;
  assign n29028 = n29027 ? n29026 : 1'b0;
  assign n29030 = din[2];
  assign n29031 = bus_adr == adri;
  assign n29032 = n29031 ? n29030 : 1'b0;
  assign n29034 = din[3];
  assign n29035 = bus_adr == adri;
  assign n29036 = n29035 ? n29034 : 1'b0;
  assign n29042 = {1'b0, 1'b0, 1'b0, 1'b0, n29036, n29032, n29028, n29024};
  assign n29043 = ws_step ? n29012 : dout_buffer;
  always @(posedge clk)
    n29044 <= n29043;
  initial
    n29044 = 4'b0000;
endmodule

module wsu_ereg_46
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28935;
  wire n28936;
  wire n28937;
  wire n28938;
  wire n28939;
  wire n28940;
  wire n28941;
  wire n28942;
  wire n28943;
  wire n28944;
  wire [7:0] n28945;
  wire [7:0] n28946;
  wire [7:0] n28948;
  wire n28954;
  wire n28955;
  wire n28956;
  wire n28958;
  wire n28959;
  wire n28960;
  wire n28962;
  wire n28963;
  wire n28964;
  wire n28966;
  wire n28967;
  wire n28968;
  wire n28970;
  wire n28971;
  wire n28972;
  wire n28974;
  wire n28975;
  wire n28976;
  wire n28978;
  wire n28979;
  wire n28980;
  wire n28982;
  wire n28983;
  wire n28984;
  wire n28986;
  wire n28987;
  wire n28988;
  wire [7:0] n28990;
  wire [7:0] n28991;
  reg [7:0] n28992;
  assign bus_dout = n28990;
  assign dout = dout_buffer;
  assign written = n28956;
  assign dout_buffer = n28992;
  assign adri = 8'b00111111;
  assign n28935 = bus_adr == adri;
  assign n28936 = bus_wren & n28935;
  assign n28937 = bus_din[0];
  assign n28938 = bus_din[1];
  assign n28939 = bus_din[2];
  assign n28940 = bus_din[3];
  assign n28941 = bus_din[4];
  assign n28942 = bus_din[5];
  assign n28943 = bus_din[6];
  assign n28944 = bus_din[7];
  assign n28945 = {n28944, n28943, n28942, n28941, n28940, n28939, n28938, n28937};
  assign n28946 = n28936 ? n28945 : dout_buffer;
  assign n28948 = bus_rst ? 8'b00000000 : n28946;
  assign n28954 = bus_adr == adri;
  assign n28955 = bus_wren & n28954;
  assign n28956 = n28955 ? 1'b1 : 1'b0;
  assign n28958 = din[0];
  assign n28959 = bus_adr == adri;
  assign n28960 = n28959 ? n28958 : 1'b0;
  assign n28962 = din[1];
  assign n28963 = bus_adr == adri;
  assign n28964 = n28963 ? n28962 : 1'b0;
  assign n28966 = din[2];
  assign n28967 = bus_adr == adri;
  assign n28968 = n28967 ? n28966 : 1'b0;
  assign n28970 = din[3];
  assign n28971 = bus_adr == adri;
  assign n28972 = n28971 ? n28970 : 1'b0;
  assign n28974 = din[4];
  assign n28975 = bus_adr == adri;
  assign n28976 = n28975 ? n28974 : 1'b0;
  assign n28978 = din[5];
  assign n28979 = bus_adr == adri;
  assign n28980 = n28979 ? n28978 : 1'b0;
  assign n28982 = din[6];
  assign n28983 = bus_adr == adri;
  assign n28984 = n28983 ? n28982 : 1'b0;
  assign n28986 = din[7];
  assign n28987 = bus_adr == adri;
  assign n28988 = n28987 ? n28986 : 1'b0;
  assign n28990 = {n28988, n28984, n28980, n28976, n28972, n28968, n28964, n28960};
  assign n28991 = ws_step ? n28948 : dout_buffer;
  always @(posedge clk)
    n28992 <= n28991;
  initial
    n28992 = 8'b00000000;
endmodule

module wsu_ereg_47
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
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
  wire [7:0] n28877;
  wire [7:0] n28878;
  wire [7:0] n28880;
  wire n28886;
  wire n28887;
  wire n28888;
  wire n28890;
  wire n28891;
  wire n28892;
  wire n28894;
  wire n28895;
  wire n28896;
  wire n28898;
  wire n28899;
  wire n28900;
  wire n28902;
  wire n28903;
  wire n28904;
  wire n28906;
  wire n28907;
  wire n28908;
  wire n28910;
  wire n28911;
  wire n28912;
  wire n28914;
  wire n28915;
  wire n28916;
  wire n28918;
  wire n28919;
  wire n28920;
  wire [7:0] n28922;
  wire [7:0] n28923;
  reg [7:0] n28924;
  assign bus_dout = n28922;
  assign dout = dout_buffer;
  assign written = n28888;
  assign dout_buffer = n28924;
  assign adri = 8'b00111110;
  assign n28867 = bus_adr == adri;
  assign n28868 = bus_wren & n28867;
  assign n28869 = bus_din[0];
  assign n28870 = bus_din[1];
  assign n28871 = bus_din[2];
  assign n28872 = bus_din[3];
  assign n28873 = bus_din[4];
  assign n28874 = bus_din[5];
  assign n28875 = bus_din[6];
  assign n28876 = bus_din[7];
  assign n28877 = {n28876, n28875, n28874, n28873, n28872, n28871, n28870, n28869};
  assign n28878 = n28868 ? n28877 : dout_buffer;
  assign n28880 = bus_rst ? 8'b00000000 : n28878;
  assign n28886 = bus_adr == adri;
  assign n28887 = bus_wren & n28886;
  assign n28888 = n28887 ? 1'b1 : 1'b0;
  assign n28890 = din[0];
  assign n28891 = bus_adr == adri;
  assign n28892 = n28891 ? n28890 : 1'b0;
  assign n28894 = din[1];
  assign n28895 = bus_adr == adri;
  assign n28896 = n28895 ? n28894 : 1'b0;
  assign n28898 = din[2];
  assign n28899 = bus_adr == adri;
  assign n28900 = n28899 ? n28898 : 1'b0;
  assign n28902 = din[3];
  assign n28903 = bus_adr == adri;
  assign n28904 = n28903 ? n28902 : 1'b0;
  assign n28906 = din[4];
  assign n28907 = bus_adr == adri;
  assign n28908 = n28907 ? n28906 : 1'b0;
  assign n28910 = din[5];
  assign n28911 = bus_adr == adri;
  assign n28912 = n28911 ? n28910 : 1'b0;
  assign n28914 = din[6];
  assign n28915 = bus_adr == adri;
  assign n28916 = n28915 ? n28914 : 1'b0;
  assign n28918 = din[7];
  assign n28919 = bus_adr == adri;
  assign n28920 = n28919 ? n28918 : 1'b0;
  assign n28922 = {n28920, n28916, n28912, n28908, n28904, n28900, n28896, n28892};
  assign n28923 = ws_step ? n28880 : dout_buffer;
  always @(posedge clk)
    n28924 <= n28923;
  initial
    n28924 = 8'b00000000;
endmodule

module wsu_ereg_48
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28799;
  wire n28800;
  wire n28801;
  wire n28802;
  wire n28803;
  wire n28804;
  wire n28805;
  wire n28806;
  wire n28807;
  wire n28808;
  wire [7:0] n28809;
  wire [7:0] n28810;
  wire [7:0] n28812;
  wire n28818;
  wire n28819;
  wire n28820;
  wire n28822;
  wire n28823;
  wire n28824;
  wire n28826;
  wire n28827;
  wire n28828;
  wire n28830;
  wire n28831;
  wire n28832;
  wire n28834;
  wire n28835;
  wire n28836;
  wire n28838;
  wire n28839;
  wire n28840;
  wire n28842;
  wire n28843;
  wire n28844;
  wire n28846;
  wire n28847;
  wire n28848;
  wire n28850;
  wire n28851;
  wire n28852;
  wire [7:0] n28854;
  wire [7:0] n28855;
  reg [7:0] n28856;
  assign bus_dout = n28854;
  assign dout = dout_buffer;
  assign written = n28820;
  assign dout_buffer = n28856;
  assign adri = 8'b00111101;
  assign n28799 = bus_adr == adri;
  assign n28800 = bus_wren & n28799;
  assign n28801 = bus_din[0];
  assign n28802 = bus_din[1];
  assign n28803 = bus_din[2];
  assign n28804 = bus_din[3];
  assign n28805 = bus_din[4];
  assign n28806 = bus_din[5];
  assign n28807 = bus_din[6];
  assign n28808 = bus_din[7];
  assign n28809 = {n28808, n28807, n28806, n28805, n28804, n28803, n28802, n28801};
  assign n28810 = n28800 ? n28809 : dout_buffer;
  assign n28812 = bus_rst ? 8'b00000000 : n28810;
  assign n28818 = bus_adr == adri;
  assign n28819 = bus_wren & n28818;
  assign n28820 = n28819 ? 1'b1 : 1'b0;
  assign n28822 = din[0];
  assign n28823 = bus_adr == adri;
  assign n28824 = n28823 ? n28822 : 1'b0;
  assign n28826 = din[1];
  assign n28827 = bus_adr == adri;
  assign n28828 = n28827 ? n28826 : 1'b0;
  assign n28830 = din[2];
  assign n28831 = bus_adr == adri;
  assign n28832 = n28831 ? n28830 : 1'b0;
  assign n28834 = din[3];
  assign n28835 = bus_adr == adri;
  assign n28836 = n28835 ? n28834 : 1'b0;
  assign n28838 = din[4];
  assign n28839 = bus_adr == adri;
  assign n28840 = n28839 ? n28838 : 1'b0;
  assign n28842 = din[5];
  assign n28843 = bus_adr == adri;
  assign n28844 = n28843 ? n28842 : 1'b0;
  assign n28846 = din[6];
  assign n28847 = bus_adr == adri;
  assign n28848 = n28847 ? n28846 : 1'b0;
  assign n28850 = din[7];
  assign n28851 = bus_adr == adri;
  assign n28852 = n28851 ? n28850 : 1'b0;
  assign n28854 = {n28852, n28848, n28844, n28840, n28836, n28832, n28828, n28824};
  assign n28855 = ws_step ? n28812 : dout_buffer;
  always @(posedge clk)
    n28856 <= n28855;
  initial
    n28856 = 8'b00000000;
endmodule

module wsu_ereg_49
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28731;
  wire n28732;
  wire n28733;
  wire n28734;
  wire n28735;
  wire n28736;
  wire n28737;
  wire n28738;
  wire n28739;
  wire n28740;
  wire [7:0] n28741;
  wire [7:0] n28742;
  wire [7:0] n28744;
  wire n28750;
  wire n28751;
  wire n28752;
  wire n28754;
  wire n28755;
  wire n28756;
  wire n28758;
  wire n28759;
  wire n28760;
  wire n28762;
  wire n28763;
  wire n28764;
  wire n28766;
  wire n28767;
  wire n28768;
  wire n28770;
  wire n28771;
  wire n28772;
  wire n28774;
  wire n28775;
  wire n28776;
  wire n28778;
  wire n28779;
  wire n28780;
  wire n28782;
  wire n28783;
  wire n28784;
  wire [7:0] n28786;
  wire [7:0] n28787;
  reg [7:0] n28788;
  assign bus_dout = n28786;
  assign dout = dout_buffer;
  assign written = n28752;
  assign dout_buffer = n28788;
  assign adri = 8'b00111100;
  assign n28731 = bus_adr == adri;
  assign n28732 = bus_wren & n28731;
  assign n28733 = bus_din[0];
  assign n28734 = bus_din[1];
  assign n28735 = bus_din[2];
  assign n28736 = bus_din[3];
  assign n28737 = bus_din[4];
  assign n28738 = bus_din[5];
  assign n28739 = bus_din[6];
  assign n28740 = bus_din[7];
  assign n28741 = {n28740, n28739, n28738, n28737, n28736, n28735, n28734, n28733};
  assign n28742 = n28732 ? n28741 : dout_buffer;
  assign n28744 = bus_rst ? 8'b00000000 : n28742;
  assign n28750 = bus_adr == adri;
  assign n28751 = bus_wren & n28750;
  assign n28752 = n28751 ? 1'b1 : 1'b0;
  assign n28754 = din[0];
  assign n28755 = bus_adr == adri;
  assign n28756 = n28755 ? n28754 : 1'b0;
  assign n28758 = din[1];
  assign n28759 = bus_adr == adri;
  assign n28760 = n28759 ? n28758 : 1'b0;
  assign n28762 = din[2];
  assign n28763 = bus_adr == adri;
  assign n28764 = n28763 ? n28762 : 1'b0;
  assign n28766 = din[3];
  assign n28767 = bus_adr == adri;
  assign n28768 = n28767 ? n28766 : 1'b0;
  assign n28770 = din[4];
  assign n28771 = bus_adr == adri;
  assign n28772 = n28771 ? n28770 : 1'b0;
  assign n28774 = din[5];
  assign n28775 = bus_adr == adri;
  assign n28776 = n28775 ? n28774 : 1'b0;
  assign n28778 = din[6];
  assign n28779 = bus_adr == adri;
  assign n28780 = n28779 ? n28778 : 1'b0;
  assign n28782 = din[7];
  assign n28783 = bus_adr == adri;
  assign n28784 = n28783 ? n28782 : 1'b0;
  assign n28786 = {n28784, n28780, n28776, n28772, n28768, n28764, n28760, n28756};
  assign n28787 = ws_step ? n28744 : dout_buffer;
  always @(posedge clk)
    n28788 <= n28787;
  initial
    n28788 = 8'b00000000;
endmodule

module wsu_ereg_50
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28663;
  wire n28664;
  wire n28665;
  wire n28666;
  wire n28667;
  wire n28668;
  wire n28669;
  wire n28670;
  wire n28671;
  wire n28672;
  wire [7:0] n28673;
  wire [7:0] n28674;
  wire [7:0] n28676;
  wire n28682;
  wire n28683;
  wire n28684;
  wire n28686;
  wire n28687;
  wire n28688;
  wire n28690;
  wire n28691;
  wire n28692;
  wire n28694;
  wire n28695;
  wire n28696;
  wire n28698;
  wire n28699;
  wire n28700;
  wire n28702;
  wire n28703;
  wire n28704;
  wire n28706;
  wire n28707;
  wire n28708;
  wire n28710;
  wire n28711;
  wire n28712;
  wire n28714;
  wire n28715;
  wire n28716;
  wire [7:0] n28718;
  wire [7:0] n28719;
  reg [7:0] n28720;
  assign bus_dout = n28718;
  assign dout = dout_buffer;
  assign written = n28684;
  assign dout_buffer = n28720;
  assign adri = 8'b00111011;
  assign n28663 = bus_adr == adri;
  assign n28664 = bus_wren & n28663;
  assign n28665 = bus_din[0];
  assign n28666 = bus_din[1];
  assign n28667 = bus_din[2];
  assign n28668 = bus_din[3];
  assign n28669 = bus_din[4];
  assign n28670 = bus_din[5];
  assign n28671 = bus_din[6];
  assign n28672 = bus_din[7];
  assign n28673 = {n28672, n28671, n28670, n28669, n28668, n28667, n28666, n28665};
  assign n28674 = n28664 ? n28673 : dout_buffer;
  assign n28676 = bus_rst ? 8'b00000000 : n28674;
  assign n28682 = bus_adr == adri;
  assign n28683 = bus_wren & n28682;
  assign n28684 = n28683 ? 1'b1 : 1'b0;
  assign n28686 = din[0];
  assign n28687 = bus_adr == adri;
  assign n28688 = n28687 ? n28686 : 1'b0;
  assign n28690 = din[1];
  assign n28691 = bus_adr == adri;
  assign n28692 = n28691 ? n28690 : 1'b0;
  assign n28694 = din[2];
  assign n28695 = bus_adr == adri;
  assign n28696 = n28695 ? n28694 : 1'b0;
  assign n28698 = din[3];
  assign n28699 = bus_adr == adri;
  assign n28700 = n28699 ? n28698 : 1'b0;
  assign n28702 = din[4];
  assign n28703 = bus_adr == adri;
  assign n28704 = n28703 ? n28702 : 1'b0;
  assign n28706 = din[5];
  assign n28707 = bus_adr == adri;
  assign n28708 = n28707 ? n28706 : 1'b0;
  assign n28710 = din[6];
  assign n28711 = bus_adr == adri;
  assign n28712 = n28711 ? n28710 : 1'b0;
  assign n28714 = din[7];
  assign n28715 = bus_adr == adri;
  assign n28716 = n28715 ? n28714 : 1'b0;
  assign n28718 = {n28716, n28712, n28708, n28704, n28700, n28696, n28692, n28688};
  assign n28719 = ws_step ? n28676 : dout_buffer;
  always @(posedge clk)
    n28720 <= n28719;
  initial
    n28720 = 8'b00000000;
endmodule

module wsu_ereg_51
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28595;
  wire n28596;
  wire n28597;
  wire n28598;
  wire n28599;
  wire n28600;
  wire n28601;
  wire n28602;
  wire n28603;
  wire n28604;
  wire [7:0] n28605;
  wire [7:0] n28606;
  wire [7:0] n28608;
  wire n28614;
  wire n28615;
  wire n28616;
  wire n28618;
  wire n28619;
  wire n28620;
  wire n28622;
  wire n28623;
  wire n28624;
  wire n28626;
  wire n28627;
  wire n28628;
  wire n28630;
  wire n28631;
  wire n28632;
  wire n28634;
  wire n28635;
  wire n28636;
  wire n28638;
  wire n28639;
  wire n28640;
  wire n28642;
  wire n28643;
  wire n28644;
  wire n28646;
  wire n28647;
  wire n28648;
  wire [7:0] n28650;
  wire [7:0] n28651;
  reg [7:0] n28652;
  assign bus_dout = n28650;
  assign dout = dout_buffer;
  assign written = n28616;
  assign dout_buffer = n28652;
  assign adri = 8'b00111010;
  assign n28595 = bus_adr == adri;
  assign n28596 = bus_wren & n28595;
  assign n28597 = bus_din[0];
  assign n28598 = bus_din[1];
  assign n28599 = bus_din[2];
  assign n28600 = bus_din[3];
  assign n28601 = bus_din[4];
  assign n28602 = bus_din[5];
  assign n28603 = bus_din[6];
  assign n28604 = bus_din[7];
  assign n28605 = {n28604, n28603, n28602, n28601, n28600, n28599, n28598, n28597};
  assign n28606 = n28596 ? n28605 : dout_buffer;
  assign n28608 = bus_rst ? 8'b00000000 : n28606;
  assign n28614 = bus_adr == adri;
  assign n28615 = bus_wren & n28614;
  assign n28616 = n28615 ? 1'b1 : 1'b0;
  assign n28618 = din[0];
  assign n28619 = bus_adr == adri;
  assign n28620 = n28619 ? n28618 : 1'b0;
  assign n28622 = din[1];
  assign n28623 = bus_adr == adri;
  assign n28624 = n28623 ? n28622 : 1'b0;
  assign n28626 = din[2];
  assign n28627 = bus_adr == adri;
  assign n28628 = n28627 ? n28626 : 1'b0;
  assign n28630 = din[3];
  assign n28631 = bus_adr == adri;
  assign n28632 = n28631 ? n28630 : 1'b0;
  assign n28634 = din[4];
  assign n28635 = bus_adr == adri;
  assign n28636 = n28635 ? n28634 : 1'b0;
  assign n28638 = din[5];
  assign n28639 = bus_adr == adri;
  assign n28640 = n28639 ? n28638 : 1'b0;
  assign n28642 = din[6];
  assign n28643 = bus_adr == adri;
  assign n28644 = n28643 ? n28642 : 1'b0;
  assign n28646 = din[7];
  assign n28647 = bus_adr == adri;
  assign n28648 = n28647 ? n28646 : 1'b0;
  assign n28650 = {n28648, n28644, n28640, n28636, n28632, n28628, n28624, n28620};
  assign n28651 = ws_step ? n28608 : dout_buffer;
  always @(posedge clk)
    n28652 <= n28651;
  initial
    n28652 = 8'b00000000;
endmodule

module wsu_ereg_52
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28527;
  wire n28528;
  wire n28529;
  wire n28530;
  wire n28531;
  wire n28532;
  wire n28533;
  wire n28534;
  wire n28535;
  wire n28536;
  wire [7:0] n28537;
  wire [7:0] n28538;
  wire [7:0] n28540;
  wire n28546;
  wire n28547;
  wire n28548;
  wire n28550;
  wire n28551;
  wire n28552;
  wire n28554;
  wire n28555;
  wire n28556;
  wire n28558;
  wire n28559;
  wire n28560;
  wire n28562;
  wire n28563;
  wire n28564;
  wire n28566;
  wire n28567;
  wire n28568;
  wire n28570;
  wire n28571;
  wire n28572;
  wire n28574;
  wire n28575;
  wire n28576;
  wire n28578;
  wire n28579;
  wire n28580;
  wire [7:0] n28582;
  wire [7:0] n28583;
  reg [7:0] n28584;
  assign bus_dout = n28582;
  assign dout = dout_buffer;
  assign written = n28548;
  assign dout_buffer = n28584;
  assign adri = 8'b00111001;
  assign n28527 = bus_adr == adri;
  assign n28528 = bus_wren & n28527;
  assign n28529 = bus_din[0];
  assign n28530 = bus_din[1];
  assign n28531 = bus_din[2];
  assign n28532 = bus_din[3];
  assign n28533 = bus_din[4];
  assign n28534 = bus_din[5];
  assign n28535 = bus_din[6];
  assign n28536 = bus_din[7];
  assign n28537 = {n28536, n28535, n28534, n28533, n28532, n28531, n28530, n28529};
  assign n28538 = n28528 ? n28537 : dout_buffer;
  assign n28540 = bus_rst ? 8'b00000000 : n28538;
  assign n28546 = bus_adr == adri;
  assign n28547 = bus_wren & n28546;
  assign n28548 = n28547 ? 1'b1 : 1'b0;
  assign n28550 = din[0];
  assign n28551 = bus_adr == adri;
  assign n28552 = n28551 ? n28550 : 1'b0;
  assign n28554 = din[1];
  assign n28555 = bus_adr == adri;
  assign n28556 = n28555 ? n28554 : 1'b0;
  assign n28558 = din[2];
  assign n28559 = bus_adr == adri;
  assign n28560 = n28559 ? n28558 : 1'b0;
  assign n28562 = din[3];
  assign n28563 = bus_adr == adri;
  assign n28564 = n28563 ? n28562 : 1'b0;
  assign n28566 = din[4];
  assign n28567 = bus_adr == adri;
  assign n28568 = n28567 ? n28566 : 1'b0;
  assign n28570 = din[5];
  assign n28571 = bus_adr == adri;
  assign n28572 = n28571 ? n28570 : 1'b0;
  assign n28574 = din[6];
  assign n28575 = bus_adr == adri;
  assign n28576 = n28575 ? n28574 : 1'b0;
  assign n28578 = din[7];
  assign n28579 = bus_adr == adri;
  assign n28580 = n28579 ? n28578 : 1'b0;
  assign n28582 = {n28580, n28576, n28572, n28568, n28564, n28560, n28556, n28552};
  assign n28583 = ws_step ? n28540 : dout_buffer;
  always @(posedge clk)
    n28584 <= n28583;
  initial
    n28584 = 8'b00000000;
endmodule

module wsu_ereg_53
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28459;
  wire n28460;
  wire n28461;
  wire n28462;
  wire n28463;
  wire n28464;
  wire n28465;
  wire n28466;
  wire n28467;
  wire n28468;
  wire [7:0] n28469;
  wire [7:0] n28470;
  wire [7:0] n28472;
  wire n28478;
  wire n28479;
  wire n28480;
  wire n28482;
  wire n28483;
  wire n28484;
  wire n28486;
  wire n28487;
  wire n28488;
  wire n28490;
  wire n28491;
  wire n28492;
  wire n28494;
  wire n28495;
  wire n28496;
  wire n28498;
  wire n28499;
  wire n28500;
  wire n28502;
  wire n28503;
  wire n28504;
  wire n28506;
  wire n28507;
  wire n28508;
  wire n28510;
  wire n28511;
  wire n28512;
  wire [7:0] n28514;
  wire [7:0] n28515;
  reg [7:0] n28516;
  assign bus_dout = n28514;
  assign dout = dout_buffer;
  assign written = n28480;
  assign dout_buffer = n28516;
  assign adri = 8'b00111000;
  assign n28459 = bus_adr == adri;
  assign n28460 = bus_wren & n28459;
  assign n28461 = bus_din[0];
  assign n28462 = bus_din[1];
  assign n28463 = bus_din[2];
  assign n28464 = bus_din[3];
  assign n28465 = bus_din[4];
  assign n28466 = bus_din[5];
  assign n28467 = bus_din[6];
  assign n28468 = bus_din[7];
  assign n28469 = {n28468, n28467, n28466, n28465, n28464, n28463, n28462, n28461};
  assign n28470 = n28460 ? n28469 : dout_buffer;
  assign n28472 = bus_rst ? 8'b00000000 : n28470;
  assign n28478 = bus_adr == adri;
  assign n28479 = bus_wren & n28478;
  assign n28480 = n28479 ? 1'b1 : 1'b0;
  assign n28482 = din[0];
  assign n28483 = bus_adr == adri;
  assign n28484 = n28483 ? n28482 : 1'b0;
  assign n28486 = din[1];
  assign n28487 = bus_adr == adri;
  assign n28488 = n28487 ? n28486 : 1'b0;
  assign n28490 = din[2];
  assign n28491 = bus_adr == adri;
  assign n28492 = n28491 ? n28490 : 1'b0;
  assign n28494 = din[3];
  assign n28495 = bus_adr == adri;
  assign n28496 = n28495 ? n28494 : 1'b0;
  assign n28498 = din[4];
  assign n28499 = bus_adr == adri;
  assign n28500 = n28499 ? n28498 : 1'b0;
  assign n28502 = din[5];
  assign n28503 = bus_adr == adri;
  assign n28504 = n28503 ? n28502 : 1'b0;
  assign n28506 = din[6];
  assign n28507 = bus_adr == adri;
  assign n28508 = n28507 ? n28506 : 1'b0;
  assign n28510 = din[7];
  assign n28511 = bus_adr == adri;
  assign n28512 = n28511 ? n28510 : 1'b0;
  assign n28514 = {n28512, n28508, n28504, n28500, n28496, n28492, n28488, n28484};
  assign n28515 = ws_step ? n28472 : dout_buffer;
  always @(posedge clk)
    n28516 <= n28515;
  initial
    n28516 = 8'b00000000;
endmodule

module wsu_ereg_54
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28391;
  wire n28392;
  wire n28393;
  wire n28394;
  wire n28395;
  wire n28396;
  wire n28397;
  wire n28398;
  wire n28399;
  wire n28400;
  wire [7:0] n28401;
  wire [7:0] n28402;
  wire [7:0] n28404;
  wire n28410;
  wire n28411;
  wire n28412;
  wire n28414;
  wire n28415;
  wire n28416;
  wire n28418;
  wire n28419;
  wire n28420;
  wire n28422;
  wire n28423;
  wire n28424;
  wire n28426;
  wire n28427;
  wire n28428;
  wire n28430;
  wire n28431;
  wire n28432;
  wire n28434;
  wire n28435;
  wire n28436;
  wire n28438;
  wire n28439;
  wire n28440;
  wire n28442;
  wire n28443;
  wire n28444;
  wire [7:0] n28446;
  wire [7:0] n28447;
  reg [7:0] n28448;
  assign bus_dout = n28446;
  assign dout = dout_buffer;
  assign written = n28412;
  assign dout_buffer = n28448;
  assign adri = 8'b00110111;
  assign n28391 = bus_adr == adri;
  assign n28392 = bus_wren & n28391;
  assign n28393 = bus_din[0];
  assign n28394 = bus_din[1];
  assign n28395 = bus_din[2];
  assign n28396 = bus_din[3];
  assign n28397 = bus_din[4];
  assign n28398 = bus_din[5];
  assign n28399 = bus_din[6];
  assign n28400 = bus_din[7];
  assign n28401 = {n28400, n28399, n28398, n28397, n28396, n28395, n28394, n28393};
  assign n28402 = n28392 ? n28401 : dout_buffer;
  assign n28404 = bus_rst ? 8'b00000000 : n28402;
  assign n28410 = bus_adr == adri;
  assign n28411 = bus_wren & n28410;
  assign n28412 = n28411 ? 1'b1 : 1'b0;
  assign n28414 = din[0];
  assign n28415 = bus_adr == adri;
  assign n28416 = n28415 ? n28414 : 1'b0;
  assign n28418 = din[1];
  assign n28419 = bus_adr == adri;
  assign n28420 = n28419 ? n28418 : 1'b0;
  assign n28422 = din[2];
  assign n28423 = bus_adr == adri;
  assign n28424 = n28423 ? n28422 : 1'b0;
  assign n28426 = din[3];
  assign n28427 = bus_adr == adri;
  assign n28428 = n28427 ? n28426 : 1'b0;
  assign n28430 = din[4];
  assign n28431 = bus_adr == adri;
  assign n28432 = n28431 ? n28430 : 1'b0;
  assign n28434 = din[5];
  assign n28435 = bus_adr == adri;
  assign n28436 = n28435 ? n28434 : 1'b0;
  assign n28438 = din[6];
  assign n28439 = bus_adr == adri;
  assign n28440 = n28439 ? n28438 : 1'b0;
  assign n28442 = din[7];
  assign n28443 = bus_adr == adri;
  assign n28444 = n28443 ? n28442 : 1'b0;
  assign n28446 = {n28444, n28440, n28436, n28432, n28428, n28424, n28420, n28416};
  assign n28447 = ws_step ? n28404 : dout_buffer;
  always @(posedge clk)
    n28448 <= n28447;
  initial
    n28448 = 8'b00000000;
endmodule

module wsu_ereg_55
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28323;
  wire n28324;
  wire n28325;
  wire n28326;
  wire n28327;
  wire n28328;
  wire n28329;
  wire n28330;
  wire n28331;
  wire n28332;
  wire [7:0] n28333;
  wire [7:0] n28334;
  wire [7:0] n28336;
  wire n28342;
  wire n28343;
  wire n28344;
  wire n28346;
  wire n28347;
  wire n28348;
  wire n28350;
  wire n28351;
  wire n28352;
  wire n28354;
  wire n28355;
  wire n28356;
  wire n28358;
  wire n28359;
  wire n28360;
  wire n28362;
  wire n28363;
  wire n28364;
  wire n28366;
  wire n28367;
  wire n28368;
  wire n28370;
  wire n28371;
  wire n28372;
  wire n28374;
  wire n28375;
  wire n28376;
  wire [7:0] n28378;
  wire [7:0] n28379;
  reg [7:0] n28380;
  assign bus_dout = n28378;
  assign dout = dout_buffer;
  assign written = n28344;
  assign dout_buffer = n28380;
  assign adri = 8'b00110110;
  assign n28323 = bus_adr == adri;
  assign n28324 = bus_wren & n28323;
  assign n28325 = bus_din[0];
  assign n28326 = bus_din[1];
  assign n28327 = bus_din[2];
  assign n28328 = bus_din[3];
  assign n28329 = bus_din[4];
  assign n28330 = bus_din[5];
  assign n28331 = bus_din[6];
  assign n28332 = bus_din[7];
  assign n28333 = {n28332, n28331, n28330, n28329, n28328, n28327, n28326, n28325};
  assign n28334 = n28324 ? n28333 : dout_buffer;
  assign n28336 = bus_rst ? 8'b00000000 : n28334;
  assign n28342 = bus_adr == adri;
  assign n28343 = bus_wren & n28342;
  assign n28344 = n28343 ? 1'b1 : 1'b0;
  assign n28346 = din[0];
  assign n28347 = bus_adr == adri;
  assign n28348 = n28347 ? n28346 : 1'b0;
  assign n28350 = din[1];
  assign n28351 = bus_adr == adri;
  assign n28352 = n28351 ? n28350 : 1'b0;
  assign n28354 = din[2];
  assign n28355 = bus_adr == adri;
  assign n28356 = n28355 ? n28354 : 1'b0;
  assign n28358 = din[3];
  assign n28359 = bus_adr == adri;
  assign n28360 = n28359 ? n28358 : 1'b0;
  assign n28362 = din[4];
  assign n28363 = bus_adr == adri;
  assign n28364 = n28363 ? n28362 : 1'b0;
  assign n28366 = din[5];
  assign n28367 = bus_adr == adri;
  assign n28368 = n28367 ? n28366 : 1'b0;
  assign n28370 = din[6];
  assign n28371 = bus_adr == adri;
  assign n28372 = n28371 ? n28370 : 1'b0;
  assign n28374 = din[7];
  assign n28375 = bus_adr == adri;
  assign n28376 = n28375 ? n28374 : 1'b0;
  assign n28378 = {n28376, n28372, n28368, n28364, n28360, n28356, n28352, n28348};
  assign n28379 = ws_step ? n28336 : dout_buffer;
  always @(posedge clk)
    n28380 <= n28379;
  initial
    n28380 = 8'b00000000;
endmodule

module wsu_ereg_56
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28255;
  wire n28256;
  wire n28257;
  wire n28258;
  wire n28259;
  wire n28260;
  wire n28261;
  wire n28262;
  wire n28263;
  wire n28264;
  wire [7:0] n28265;
  wire [7:0] n28266;
  wire [7:0] n28268;
  wire n28274;
  wire n28275;
  wire n28276;
  wire n28278;
  wire n28279;
  wire n28280;
  wire n28282;
  wire n28283;
  wire n28284;
  wire n28286;
  wire n28287;
  wire n28288;
  wire n28290;
  wire n28291;
  wire n28292;
  wire n28294;
  wire n28295;
  wire n28296;
  wire n28298;
  wire n28299;
  wire n28300;
  wire n28302;
  wire n28303;
  wire n28304;
  wire n28306;
  wire n28307;
  wire n28308;
  wire [7:0] n28310;
  wire [7:0] n28311;
  reg [7:0] n28312;
  assign bus_dout = n28310;
  assign dout = dout_buffer;
  assign written = n28276;
  assign dout_buffer = n28312;
  assign adri = 8'b00110101;
  assign n28255 = bus_adr == adri;
  assign n28256 = bus_wren & n28255;
  assign n28257 = bus_din[0];
  assign n28258 = bus_din[1];
  assign n28259 = bus_din[2];
  assign n28260 = bus_din[3];
  assign n28261 = bus_din[4];
  assign n28262 = bus_din[5];
  assign n28263 = bus_din[6];
  assign n28264 = bus_din[7];
  assign n28265 = {n28264, n28263, n28262, n28261, n28260, n28259, n28258, n28257};
  assign n28266 = n28256 ? n28265 : dout_buffer;
  assign n28268 = bus_rst ? 8'b00000000 : n28266;
  assign n28274 = bus_adr == adri;
  assign n28275 = bus_wren & n28274;
  assign n28276 = n28275 ? 1'b1 : 1'b0;
  assign n28278 = din[0];
  assign n28279 = bus_adr == adri;
  assign n28280 = n28279 ? n28278 : 1'b0;
  assign n28282 = din[1];
  assign n28283 = bus_adr == adri;
  assign n28284 = n28283 ? n28282 : 1'b0;
  assign n28286 = din[2];
  assign n28287 = bus_adr == adri;
  assign n28288 = n28287 ? n28286 : 1'b0;
  assign n28290 = din[3];
  assign n28291 = bus_adr == adri;
  assign n28292 = n28291 ? n28290 : 1'b0;
  assign n28294 = din[4];
  assign n28295 = bus_adr == adri;
  assign n28296 = n28295 ? n28294 : 1'b0;
  assign n28298 = din[5];
  assign n28299 = bus_adr == adri;
  assign n28300 = n28299 ? n28298 : 1'b0;
  assign n28302 = din[6];
  assign n28303 = bus_adr == adri;
  assign n28304 = n28303 ? n28302 : 1'b0;
  assign n28306 = din[7];
  assign n28307 = bus_adr == adri;
  assign n28308 = n28307 ? n28306 : 1'b0;
  assign n28310 = {n28308, n28304, n28300, n28296, n28292, n28288, n28284, n28280};
  assign n28311 = ws_step ? n28268 : dout_buffer;
  always @(posedge clk)
    n28312 <= n28311;
  initial
    n28312 = 8'b00000000;
endmodule

module wsu_ereg_57
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28187;
  wire n28188;
  wire n28189;
  wire n28190;
  wire n28191;
  wire n28192;
  wire n28193;
  wire n28194;
  wire n28195;
  wire n28196;
  wire [7:0] n28197;
  wire [7:0] n28198;
  wire [7:0] n28200;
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
  wire [7:0] n28242;
  wire [7:0] n28243;
  reg [7:0] n28244;
  assign bus_dout = n28242;
  assign dout = dout_buffer;
  assign written = n28208;
  assign dout_buffer = n28244;
  assign adri = 8'b00110100;
  assign n28187 = bus_adr == adri;
  assign n28188 = bus_wren & n28187;
  assign n28189 = bus_din[0];
  assign n28190 = bus_din[1];
  assign n28191 = bus_din[2];
  assign n28192 = bus_din[3];
  assign n28193 = bus_din[4];
  assign n28194 = bus_din[5];
  assign n28195 = bus_din[6];
  assign n28196 = bus_din[7];
  assign n28197 = {n28196, n28195, n28194, n28193, n28192, n28191, n28190, n28189};
  assign n28198 = n28188 ? n28197 : dout_buffer;
  assign n28200 = bus_rst ? 8'b00000000 : n28198;
  assign n28206 = bus_adr == adri;
  assign n28207 = bus_wren & n28206;
  assign n28208 = n28207 ? 1'b1 : 1'b0;
  assign n28210 = din[0];
  assign n28211 = bus_adr == adri;
  assign n28212 = n28211 ? n28210 : 1'b0;
  assign n28214 = din[1];
  assign n28215 = bus_adr == adri;
  assign n28216 = n28215 ? n28214 : 1'b0;
  assign n28218 = din[2];
  assign n28219 = bus_adr == adri;
  assign n28220 = n28219 ? n28218 : 1'b0;
  assign n28222 = din[3];
  assign n28223 = bus_adr == adri;
  assign n28224 = n28223 ? n28222 : 1'b0;
  assign n28226 = din[4];
  assign n28227 = bus_adr == adri;
  assign n28228 = n28227 ? n28226 : 1'b0;
  assign n28230 = din[5];
  assign n28231 = bus_adr == adri;
  assign n28232 = n28231 ? n28230 : 1'b0;
  assign n28234 = din[6];
  assign n28235 = bus_adr == adri;
  assign n28236 = n28235 ? n28234 : 1'b0;
  assign n28238 = din[7];
  assign n28239 = bus_adr == adri;
  assign n28240 = n28239 ? n28238 : 1'b0;
  assign n28242 = {n28240, n28236, n28232, n28228, n28224, n28220, n28216, n28212};
  assign n28243 = ws_step ? n28200 : dout_buffer;
  always @(posedge clk)
    n28244 <= n28243;
  initial
    n28244 = 8'b00000000;
endmodule

module wsu_ereg_58
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n28119;
  wire n28120;
  wire n28121;
  wire n28122;
  wire n28123;
  wire n28124;
  wire n28125;
  wire n28126;
  wire n28127;
  wire n28128;
  wire [7:0] n28129;
  wire [7:0] n28130;
  wire [7:0] n28132;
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
  wire [7:0] n28174;
  wire [7:0] n28175;
  reg [7:0] n28176;
  assign bus_dout = n28174;
  assign dout = dout_buffer;
  assign written = n28140;
  assign dout_buffer = n28176;
  assign adri = 8'b00110011;
  assign n28119 = bus_adr == adri;
  assign n28120 = bus_wren & n28119;
  assign n28121 = bus_din[0];
  assign n28122 = bus_din[1];
  assign n28123 = bus_din[2];
  assign n28124 = bus_din[3];
  assign n28125 = bus_din[4];
  assign n28126 = bus_din[5];
  assign n28127 = bus_din[6];
  assign n28128 = bus_din[7];
  assign n28129 = {n28128, n28127, n28126, n28125, n28124, n28123, n28122, n28121};
  assign n28130 = n28120 ? n28129 : dout_buffer;
  assign n28132 = bus_rst ? 8'b00000000 : n28130;
  assign n28138 = bus_adr == adri;
  assign n28139 = bus_wren & n28138;
  assign n28140 = n28139 ? 1'b1 : 1'b0;
  assign n28142 = din[0];
  assign n28143 = bus_adr == adri;
  assign n28144 = n28143 ? n28142 : 1'b0;
  assign n28146 = din[1];
  assign n28147 = bus_adr == adri;
  assign n28148 = n28147 ? n28146 : 1'b0;
  assign n28150 = din[2];
  assign n28151 = bus_adr == adri;
  assign n28152 = n28151 ? n28150 : 1'b0;
  assign n28154 = din[3];
  assign n28155 = bus_adr == adri;
  assign n28156 = n28155 ? n28154 : 1'b0;
  assign n28158 = din[4];
  assign n28159 = bus_adr == adri;
  assign n28160 = n28159 ? n28158 : 1'b0;
  assign n28162 = din[5];
  assign n28163 = bus_adr == adri;
  assign n28164 = n28163 ? n28162 : 1'b0;
  assign n28166 = din[6];
  assign n28167 = bus_adr == adri;
  assign n28168 = n28167 ? n28166 : 1'b0;
  assign n28170 = din[7];
  assign n28171 = bus_adr == adri;
  assign n28172 = n28171 ? n28170 : 1'b0;
  assign n28174 = {n28172, n28168, n28164, n28160, n28156, n28152, n28148, n28144};
  assign n28175 = ws_step ? n28132 : dout_buffer;
  always @(posedge clk)
    n28176 <= n28175;
  initial
    n28176 = 8'b00000000;
endmodule

module wsu_ereg_59
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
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
  wire [7:0] n28061;
  wire [7:0] n28062;
  wire [7:0] n28064;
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
  wire [7:0] n28106;
  wire [7:0] n28107;
  reg [7:0] n28108;
  assign bus_dout = n28106;
  assign dout = dout_buffer;
  assign written = n28072;
  assign dout_buffer = n28108;
  assign adri = 8'b00110010;
  assign n28051 = bus_adr == adri;
  assign n28052 = bus_wren & n28051;
  assign n28053 = bus_din[0];
  assign n28054 = bus_din[1];
  assign n28055 = bus_din[2];
  assign n28056 = bus_din[3];
  assign n28057 = bus_din[4];
  assign n28058 = bus_din[5];
  assign n28059 = bus_din[6];
  assign n28060 = bus_din[7];
  assign n28061 = {n28060, n28059, n28058, n28057, n28056, n28055, n28054, n28053};
  assign n28062 = n28052 ? n28061 : dout_buffer;
  assign n28064 = bus_rst ? 8'b00000000 : n28062;
  assign n28070 = bus_adr == adri;
  assign n28071 = bus_wren & n28070;
  assign n28072 = n28071 ? 1'b1 : 1'b0;
  assign n28074 = din[0];
  assign n28075 = bus_adr == adri;
  assign n28076 = n28075 ? n28074 : 1'b0;
  assign n28078 = din[1];
  assign n28079 = bus_adr == adri;
  assign n28080 = n28079 ? n28078 : 1'b0;
  assign n28082 = din[2];
  assign n28083 = bus_adr == adri;
  assign n28084 = n28083 ? n28082 : 1'b0;
  assign n28086 = din[3];
  assign n28087 = bus_adr == adri;
  assign n28088 = n28087 ? n28086 : 1'b0;
  assign n28090 = din[4];
  assign n28091 = bus_adr == adri;
  assign n28092 = n28091 ? n28090 : 1'b0;
  assign n28094 = din[5];
  assign n28095 = bus_adr == adri;
  assign n28096 = n28095 ? n28094 : 1'b0;
  assign n28098 = din[6];
  assign n28099 = bus_adr == adri;
  assign n28100 = n28099 ? n28098 : 1'b0;
  assign n28102 = din[7];
  assign n28103 = bus_adr == adri;
  assign n28104 = n28103 ? n28102 : 1'b0;
  assign n28106 = {n28104, n28100, n28096, n28092, n28088, n28084, n28080, n28076};
  assign n28107 = ws_step ? n28064 : dout_buffer;
  always @(posedge clk)
    n28108 <= n28107;
  initial
    n28108 = 8'b00000000;
endmodule

module wsu_ereg_60
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27983;
  wire n27984;
  wire n27985;
  wire n27986;
  wire n27987;
  wire n27988;
  wire n27989;
  wire n27990;
  wire n27991;
  wire n27992;
  wire [7:0] n27993;
  wire [7:0] n27994;
  wire [7:0] n27996;
  wire n28002;
  wire n28003;
  wire n28004;
  wire n28006;
  wire n28007;
  wire n28008;
  wire n28010;
  wire n28011;
  wire n28012;
  wire n28014;
  wire n28015;
  wire n28016;
  wire n28018;
  wire n28019;
  wire n28020;
  wire n28022;
  wire n28023;
  wire n28024;
  wire n28026;
  wire n28027;
  wire n28028;
  wire n28030;
  wire n28031;
  wire n28032;
  wire n28034;
  wire n28035;
  wire n28036;
  wire [7:0] n28038;
  wire [7:0] n28039;
  reg [7:0] n28040;
  assign bus_dout = n28038;
  assign dout = dout_buffer;
  assign written = n28004;
  assign dout_buffer = n28040;
  assign adri = 8'b00110001;
  assign n27983 = bus_adr == adri;
  assign n27984 = bus_wren & n27983;
  assign n27985 = bus_din[0];
  assign n27986 = bus_din[1];
  assign n27987 = bus_din[2];
  assign n27988 = bus_din[3];
  assign n27989 = bus_din[4];
  assign n27990 = bus_din[5];
  assign n27991 = bus_din[6];
  assign n27992 = bus_din[7];
  assign n27993 = {n27992, n27991, n27990, n27989, n27988, n27987, n27986, n27985};
  assign n27994 = n27984 ? n27993 : dout_buffer;
  assign n27996 = bus_rst ? 8'b00000000 : n27994;
  assign n28002 = bus_adr == adri;
  assign n28003 = bus_wren & n28002;
  assign n28004 = n28003 ? 1'b1 : 1'b0;
  assign n28006 = din[0];
  assign n28007 = bus_adr == adri;
  assign n28008 = n28007 ? n28006 : 1'b0;
  assign n28010 = din[1];
  assign n28011 = bus_adr == adri;
  assign n28012 = n28011 ? n28010 : 1'b0;
  assign n28014 = din[2];
  assign n28015 = bus_adr == adri;
  assign n28016 = n28015 ? n28014 : 1'b0;
  assign n28018 = din[3];
  assign n28019 = bus_adr == adri;
  assign n28020 = n28019 ? n28018 : 1'b0;
  assign n28022 = din[4];
  assign n28023 = bus_adr == adri;
  assign n28024 = n28023 ? n28022 : 1'b0;
  assign n28026 = din[5];
  assign n28027 = bus_adr == adri;
  assign n28028 = n28027 ? n28026 : 1'b0;
  assign n28030 = din[6];
  assign n28031 = bus_adr == adri;
  assign n28032 = n28031 ? n28030 : 1'b0;
  assign n28034 = din[7];
  assign n28035 = bus_adr == adri;
  assign n28036 = n28035 ? n28034 : 1'b0;
  assign n28038 = {n28036, n28032, n28028, n28024, n28020, n28016, n28012, n28008};
  assign n28039 = ws_step ? n27996 : dout_buffer;
  always @(posedge clk)
    n28040 <= n28039;
  initial
    n28040 = 8'b00000000;
endmodule

module wsu_ereg_61
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27915;
  wire n27916;
  wire n27917;
  wire n27918;
  wire n27919;
  wire n27920;
  wire n27921;
  wire n27922;
  wire n27923;
  wire n27924;
  wire [7:0] n27925;
  wire [7:0] n27926;
  wire [7:0] n27928;
  wire n27934;
  wire n27935;
  wire n27936;
  wire n27938;
  wire n27939;
  wire n27940;
  wire n27942;
  wire n27943;
  wire n27944;
  wire n27946;
  wire n27947;
  wire n27948;
  wire n27950;
  wire n27951;
  wire n27952;
  wire n27954;
  wire n27955;
  wire n27956;
  wire n27958;
  wire n27959;
  wire n27960;
  wire n27962;
  wire n27963;
  wire n27964;
  wire n27966;
  wire n27967;
  wire n27968;
  wire [7:0] n27970;
  wire [7:0] n27971;
  reg [7:0] n27972;
  assign bus_dout = n27970;
  assign dout = dout_buffer;
  assign written = n27936;
  assign dout_buffer = n27972;
  assign adri = 8'b00110000;
  assign n27915 = bus_adr == adri;
  assign n27916 = bus_wren & n27915;
  assign n27917 = bus_din[0];
  assign n27918 = bus_din[1];
  assign n27919 = bus_din[2];
  assign n27920 = bus_din[3];
  assign n27921 = bus_din[4];
  assign n27922 = bus_din[5];
  assign n27923 = bus_din[6];
  assign n27924 = bus_din[7];
  assign n27925 = {n27924, n27923, n27922, n27921, n27920, n27919, n27918, n27917};
  assign n27926 = n27916 ? n27925 : dout_buffer;
  assign n27928 = bus_rst ? 8'b00000000 : n27926;
  assign n27934 = bus_adr == adri;
  assign n27935 = bus_wren & n27934;
  assign n27936 = n27935 ? 1'b1 : 1'b0;
  assign n27938 = din[0];
  assign n27939 = bus_adr == adri;
  assign n27940 = n27939 ? n27938 : 1'b0;
  assign n27942 = din[1];
  assign n27943 = bus_adr == adri;
  assign n27944 = n27943 ? n27942 : 1'b0;
  assign n27946 = din[2];
  assign n27947 = bus_adr == adri;
  assign n27948 = n27947 ? n27946 : 1'b0;
  assign n27950 = din[3];
  assign n27951 = bus_adr == adri;
  assign n27952 = n27951 ? n27950 : 1'b0;
  assign n27954 = din[4];
  assign n27955 = bus_adr == adri;
  assign n27956 = n27955 ? n27954 : 1'b0;
  assign n27958 = din[5];
  assign n27959 = bus_adr == adri;
  assign n27960 = n27959 ? n27958 : 1'b0;
  assign n27962 = din[6];
  assign n27963 = bus_adr == adri;
  assign n27964 = n27963 ? n27962 : 1'b0;
  assign n27966 = din[7];
  assign n27967 = bus_adr == adri;
  assign n27968 = n27967 ? n27966 : 1'b0;
  assign n27970 = {n27968, n27964, n27960, n27956, n27952, n27948, n27944, n27940};
  assign n27971 = ws_step ? n27928 : dout_buffer;
  always @(posedge clk)
    n27972 <= n27971;
  initial
    n27972 = 8'b00000000;
endmodule

module wsu_ereg_62
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27847;
  wire n27848;
  wire n27849;
  wire n27850;
  wire n27851;
  wire n27852;
  wire n27853;
  wire n27854;
  wire n27855;
  wire n27856;
  wire [7:0] n27857;
  wire [7:0] n27858;
  wire [7:0] n27860;
  wire n27866;
  wire n27867;
  wire n27868;
  wire n27870;
  wire n27871;
  wire n27872;
  wire n27874;
  wire n27875;
  wire n27876;
  wire n27878;
  wire n27879;
  wire n27880;
  wire n27882;
  wire n27883;
  wire n27884;
  wire n27886;
  wire n27887;
  wire n27888;
  wire n27890;
  wire n27891;
  wire n27892;
  wire n27894;
  wire n27895;
  wire n27896;
  wire n27898;
  wire n27899;
  wire n27900;
  wire [7:0] n27902;
  wire [7:0] n27903;
  reg [7:0] n27904;
  assign bus_dout = n27902;
  assign dout = dout_buffer;
  assign written = n27868;
  assign dout_buffer = n27904;
  assign adri = 8'b00101111;
  assign n27847 = bus_adr == adri;
  assign n27848 = bus_wren & n27847;
  assign n27849 = bus_din[0];
  assign n27850 = bus_din[1];
  assign n27851 = bus_din[2];
  assign n27852 = bus_din[3];
  assign n27853 = bus_din[4];
  assign n27854 = bus_din[5];
  assign n27855 = bus_din[6];
  assign n27856 = bus_din[7];
  assign n27857 = {n27856, n27855, n27854, n27853, n27852, n27851, n27850, n27849};
  assign n27858 = n27848 ? n27857 : dout_buffer;
  assign n27860 = bus_rst ? 8'b00000000 : n27858;
  assign n27866 = bus_adr == adri;
  assign n27867 = bus_wren & n27866;
  assign n27868 = n27867 ? 1'b1 : 1'b0;
  assign n27870 = din[0];
  assign n27871 = bus_adr == adri;
  assign n27872 = n27871 ? n27870 : 1'b0;
  assign n27874 = din[1];
  assign n27875 = bus_adr == adri;
  assign n27876 = n27875 ? n27874 : 1'b0;
  assign n27878 = din[2];
  assign n27879 = bus_adr == adri;
  assign n27880 = n27879 ? n27878 : 1'b0;
  assign n27882 = din[3];
  assign n27883 = bus_adr == adri;
  assign n27884 = n27883 ? n27882 : 1'b0;
  assign n27886 = din[4];
  assign n27887 = bus_adr == adri;
  assign n27888 = n27887 ? n27886 : 1'b0;
  assign n27890 = din[5];
  assign n27891 = bus_adr == adri;
  assign n27892 = n27891 ? n27890 : 1'b0;
  assign n27894 = din[6];
  assign n27895 = bus_adr == adri;
  assign n27896 = n27895 ? n27894 : 1'b0;
  assign n27898 = din[7];
  assign n27899 = bus_adr == adri;
  assign n27900 = n27899 ? n27898 : 1'b0;
  assign n27902 = {n27900, n27896, n27892, n27888, n27884, n27880, n27876, n27872};
  assign n27903 = ws_step ? n27860 : dout_buffer;
  always @(posedge clk)
    n27904 <= n27903;
  initial
    n27904 = 8'b00000000;
endmodule

module wsu_ereg_63
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27779;
  wire n27780;
  wire n27781;
  wire n27782;
  wire n27783;
  wire n27784;
  wire n27785;
  wire n27786;
  wire n27787;
  wire n27788;
  wire [7:0] n27789;
  wire [7:0] n27790;
  wire [7:0] n27792;
  wire n27798;
  wire n27799;
  wire n27800;
  wire n27802;
  wire n27803;
  wire n27804;
  wire n27806;
  wire n27807;
  wire n27808;
  wire n27810;
  wire n27811;
  wire n27812;
  wire n27814;
  wire n27815;
  wire n27816;
  wire n27818;
  wire n27819;
  wire n27820;
  wire n27822;
  wire n27823;
  wire n27824;
  wire n27826;
  wire n27827;
  wire n27828;
  wire n27830;
  wire n27831;
  wire n27832;
  wire [7:0] n27834;
  wire [7:0] n27835;
  reg [7:0] n27836;
  assign bus_dout = n27834;
  assign dout = dout_buffer;
  assign written = n27800;
  assign dout_buffer = n27836;
  assign adri = 8'b00101110;
  assign n27779 = bus_adr == adri;
  assign n27780 = bus_wren & n27779;
  assign n27781 = bus_din[0];
  assign n27782 = bus_din[1];
  assign n27783 = bus_din[2];
  assign n27784 = bus_din[3];
  assign n27785 = bus_din[4];
  assign n27786 = bus_din[5];
  assign n27787 = bus_din[6];
  assign n27788 = bus_din[7];
  assign n27789 = {n27788, n27787, n27786, n27785, n27784, n27783, n27782, n27781};
  assign n27790 = n27780 ? n27789 : dout_buffer;
  assign n27792 = bus_rst ? 8'b00000000 : n27790;
  assign n27798 = bus_adr == adri;
  assign n27799 = bus_wren & n27798;
  assign n27800 = n27799 ? 1'b1 : 1'b0;
  assign n27802 = din[0];
  assign n27803 = bus_adr == adri;
  assign n27804 = n27803 ? n27802 : 1'b0;
  assign n27806 = din[1];
  assign n27807 = bus_adr == adri;
  assign n27808 = n27807 ? n27806 : 1'b0;
  assign n27810 = din[2];
  assign n27811 = bus_adr == adri;
  assign n27812 = n27811 ? n27810 : 1'b0;
  assign n27814 = din[3];
  assign n27815 = bus_adr == adri;
  assign n27816 = n27815 ? n27814 : 1'b0;
  assign n27818 = din[4];
  assign n27819 = bus_adr == adri;
  assign n27820 = n27819 ? n27818 : 1'b0;
  assign n27822 = din[5];
  assign n27823 = bus_adr == adri;
  assign n27824 = n27823 ? n27822 : 1'b0;
  assign n27826 = din[6];
  assign n27827 = bus_adr == adri;
  assign n27828 = n27827 ? n27826 : 1'b0;
  assign n27830 = din[7];
  assign n27831 = bus_adr == adri;
  assign n27832 = n27831 ? n27830 : 1'b0;
  assign n27834 = {n27832, n27828, n27824, n27820, n27816, n27812, n27808, n27804};
  assign n27835 = ws_step ? n27792 : dout_buffer;
  always @(posedge clk)
    n27836 <= n27835;
  initial
    n27836 = 8'b00000000;
endmodule

module wsu_ereg_64
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27711;
  wire n27712;
  wire n27713;
  wire n27714;
  wire n27715;
  wire n27716;
  wire n27717;
  wire n27718;
  wire n27719;
  wire n27720;
  wire [7:0] n27721;
  wire [7:0] n27722;
  wire [7:0] n27724;
  wire n27730;
  wire n27731;
  wire n27732;
  wire n27734;
  wire n27735;
  wire n27736;
  wire n27738;
  wire n27739;
  wire n27740;
  wire n27742;
  wire n27743;
  wire n27744;
  wire n27746;
  wire n27747;
  wire n27748;
  wire n27750;
  wire n27751;
  wire n27752;
  wire n27754;
  wire n27755;
  wire n27756;
  wire n27758;
  wire n27759;
  wire n27760;
  wire n27762;
  wire n27763;
  wire n27764;
  wire [7:0] n27766;
  wire [7:0] n27767;
  reg [7:0] n27768;
  assign bus_dout = n27766;
  assign dout = dout_buffer;
  assign written = n27732;
  assign dout_buffer = n27768;
  assign adri = 8'b00101101;
  assign n27711 = bus_adr == adri;
  assign n27712 = bus_wren & n27711;
  assign n27713 = bus_din[0];
  assign n27714 = bus_din[1];
  assign n27715 = bus_din[2];
  assign n27716 = bus_din[3];
  assign n27717 = bus_din[4];
  assign n27718 = bus_din[5];
  assign n27719 = bus_din[6];
  assign n27720 = bus_din[7];
  assign n27721 = {n27720, n27719, n27718, n27717, n27716, n27715, n27714, n27713};
  assign n27722 = n27712 ? n27721 : dout_buffer;
  assign n27724 = bus_rst ? 8'b00000000 : n27722;
  assign n27730 = bus_adr == adri;
  assign n27731 = bus_wren & n27730;
  assign n27732 = n27731 ? 1'b1 : 1'b0;
  assign n27734 = din[0];
  assign n27735 = bus_adr == adri;
  assign n27736 = n27735 ? n27734 : 1'b0;
  assign n27738 = din[1];
  assign n27739 = bus_adr == adri;
  assign n27740 = n27739 ? n27738 : 1'b0;
  assign n27742 = din[2];
  assign n27743 = bus_adr == adri;
  assign n27744 = n27743 ? n27742 : 1'b0;
  assign n27746 = din[3];
  assign n27747 = bus_adr == adri;
  assign n27748 = n27747 ? n27746 : 1'b0;
  assign n27750 = din[4];
  assign n27751 = bus_adr == adri;
  assign n27752 = n27751 ? n27750 : 1'b0;
  assign n27754 = din[5];
  assign n27755 = bus_adr == adri;
  assign n27756 = n27755 ? n27754 : 1'b0;
  assign n27758 = din[6];
  assign n27759 = bus_adr == adri;
  assign n27760 = n27759 ? n27758 : 1'b0;
  assign n27762 = din[7];
  assign n27763 = bus_adr == adri;
  assign n27764 = n27763 ? n27762 : 1'b0;
  assign n27766 = {n27764, n27760, n27756, n27752, n27748, n27744, n27740, n27736};
  assign n27767 = ws_step ? n27724 : dout_buffer;
  always @(posedge clk)
    n27768 <= n27767;
  initial
    n27768 = 8'b00000000;
endmodule

module wsu_ereg_65
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27643;
  wire n27644;
  wire n27645;
  wire n27646;
  wire n27647;
  wire n27648;
  wire n27649;
  wire n27650;
  wire n27651;
  wire n27652;
  wire [7:0] n27653;
  wire [7:0] n27654;
  wire [7:0] n27656;
  wire n27662;
  wire n27663;
  wire n27664;
  wire n27666;
  wire n27667;
  wire n27668;
  wire n27670;
  wire n27671;
  wire n27672;
  wire n27674;
  wire n27675;
  wire n27676;
  wire n27678;
  wire n27679;
  wire n27680;
  wire n27682;
  wire n27683;
  wire n27684;
  wire n27686;
  wire n27687;
  wire n27688;
  wire n27690;
  wire n27691;
  wire n27692;
  wire n27694;
  wire n27695;
  wire n27696;
  wire [7:0] n27698;
  wire [7:0] n27699;
  reg [7:0] n27700;
  assign bus_dout = n27698;
  assign dout = dout_buffer;
  assign written = n27664;
  assign dout_buffer = n27700;
  assign adri = 8'b00101100;
  assign n27643 = bus_adr == adri;
  assign n27644 = bus_wren & n27643;
  assign n27645 = bus_din[0];
  assign n27646 = bus_din[1];
  assign n27647 = bus_din[2];
  assign n27648 = bus_din[3];
  assign n27649 = bus_din[4];
  assign n27650 = bus_din[5];
  assign n27651 = bus_din[6];
  assign n27652 = bus_din[7];
  assign n27653 = {n27652, n27651, n27650, n27649, n27648, n27647, n27646, n27645};
  assign n27654 = n27644 ? n27653 : dout_buffer;
  assign n27656 = bus_rst ? 8'b00000000 : n27654;
  assign n27662 = bus_adr == adri;
  assign n27663 = bus_wren & n27662;
  assign n27664 = n27663 ? 1'b1 : 1'b0;
  assign n27666 = din[0];
  assign n27667 = bus_adr == adri;
  assign n27668 = n27667 ? n27666 : 1'b0;
  assign n27670 = din[1];
  assign n27671 = bus_adr == adri;
  assign n27672 = n27671 ? n27670 : 1'b0;
  assign n27674 = din[2];
  assign n27675 = bus_adr == adri;
  assign n27676 = n27675 ? n27674 : 1'b0;
  assign n27678 = din[3];
  assign n27679 = bus_adr == adri;
  assign n27680 = n27679 ? n27678 : 1'b0;
  assign n27682 = din[4];
  assign n27683 = bus_adr == adri;
  assign n27684 = n27683 ? n27682 : 1'b0;
  assign n27686 = din[5];
  assign n27687 = bus_adr == adri;
  assign n27688 = n27687 ? n27686 : 1'b0;
  assign n27690 = din[6];
  assign n27691 = bus_adr == adri;
  assign n27692 = n27691 ? n27690 : 1'b0;
  assign n27694 = din[7];
  assign n27695 = bus_adr == adri;
  assign n27696 = n27695 ? n27694 : 1'b0;
  assign n27698 = {n27696, n27692, n27688, n27684, n27680, n27676, n27672, n27668};
  assign n27699 = ws_step ? n27656 : dout_buffer;
  always @(posedge clk)
    n27700 <= n27699;
  initial
    n27700 = 8'b00000000;
endmodule

module wsu_ereg_66
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27575;
  wire n27576;
  wire n27577;
  wire n27578;
  wire n27579;
  wire n27580;
  wire n27581;
  wire n27582;
  wire n27583;
  wire n27584;
  wire [7:0] n27585;
  wire [7:0] n27586;
  wire [7:0] n27588;
  wire n27594;
  wire n27595;
  wire n27596;
  wire n27598;
  wire n27599;
  wire n27600;
  wire n27602;
  wire n27603;
  wire n27604;
  wire n27606;
  wire n27607;
  wire n27608;
  wire n27610;
  wire n27611;
  wire n27612;
  wire n27614;
  wire n27615;
  wire n27616;
  wire n27618;
  wire n27619;
  wire n27620;
  wire n27622;
  wire n27623;
  wire n27624;
  wire n27626;
  wire n27627;
  wire n27628;
  wire [7:0] n27630;
  wire [7:0] n27631;
  reg [7:0] n27632;
  assign bus_dout = n27630;
  assign dout = dout_buffer;
  assign written = n27596;
  assign dout_buffer = n27632;
  assign adri = 8'b00101011;
  assign n27575 = bus_adr == adri;
  assign n27576 = bus_wren & n27575;
  assign n27577 = bus_din[0];
  assign n27578 = bus_din[1];
  assign n27579 = bus_din[2];
  assign n27580 = bus_din[3];
  assign n27581 = bus_din[4];
  assign n27582 = bus_din[5];
  assign n27583 = bus_din[6];
  assign n27584 = bus_din[7];
  assign n27585 = {n27584, n27583, n27582, n27581, n27580, n27579, n27578, n27577};
  assign n27586 = n27576 ? n27585 : dout_buffer;
  assign n27588 = bus_rst ? 8'b00000000 : n27586;
  assign n27594 = bus_adr == adri;
  assign n27595 = bus_wren & n27594;
  assign n27596 = n27595 ? 1'b1 : 1'b0;
  assign n27598 = din[0];
  assign n27599 = bus_adr == adri;
  assign n27600 = n27599 ? n27598 : 1'b0;
  assign n27602 = din[1];
  assign n27603 = bus_adr == adri;
  assign n27604 = n27603 ? n27602 : 1'b0;
  assign n27606 = din[2];
  assign n27607 = bus_adr == adri;
  assign n27608 = n27607 ? n27606 : 1'b0;
  assign n27610 = din[3];
  assign n27611 = bus_adr == adri;
  assign n27612 = n27611 ? n27610 : 1'b0;
  assign n27614 = din[4];
  assign n27615 = bus_adr == adri;
  assign n27616 = n27615 ? n27614 : 1'b0;
  assign n27618 = din[5];
  assign n27619 = bus_adr == adri;
  assign n27620 = n27619 ? n27618 : 1'b0;
  assign n27622 = din[6];
  assign n27623 = bus_adr == adri;
  assign n27624 = n27623 ? n27622 : 1'b0;
  assign n27626 = din[7];
  assign n27627 = bus_adr == adri;
  assign n27628 = n27627 ? n27626 : 1'b0;
  assign n27630 = {n27628, n27624, n27620, n27616, n27612, n27608, n27604, n27600};
  assign n27631 = ws_step ? n27588 : dout_buffer;
  always @(posedge clk)
    n27632 <= n27631;
  initial
    n27632 = 8'b00000000;
endmodule

module wsu_ereg_67
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27507;
  wire n27508;
  wire n27509;
  wire n27510;
  wire n27511;
  wire n27512;
  wire n27513;
  wire n27514;
  wire n27515;
  wire n27516;
  wire [7:0] n27517;
  wire [7:0] n27518;
  wire [7:0] n27520;
  wire n27526;
  wire n27527;
  wire n27528;
  wire n27530;
  wire n27531;
  wire n27532;
  wire n27534;
  wire n27535;
  wire n27536;
  wire n27538;
  wire n27539;
  wire n27540;
  wire n27542;
  wire n27543;
  wire n27544;
  wire n27546;
  wire n27547;
  wire n27548;
  wire n27550;
  wire n27551;
  wire n27552;
  wire n27554;
  wire n27555;
  wire n27556;
  wire n27558;
  wire n27559;
  wire n27560;
  wire [7:0] n27562;
  wire [7:0] n27563;
  reg [7:0] n27564;
  assign bus_dout = n27562;
  assign dout = dout_buffer;
  assign written = n27528;
  assign dout_buffer = n27564;
  assign adri = 8'b00101010;
  assign n27507 = bus_adr == adri;
  assign n27508 = bus_wren & n27507;
  assign n27509 = bus_din[0];
  assign n27510 = bus_din[1];
  assign n27511 = bus_din[2];
  assign n27512 = bus_din[3];
  assign n27513 = bus_din[4];
  assign n27514 = bus_din[5];
  assign n27515 = bus_din[6];
  assign n27516 = bus_din[7];
  assign n27517 = {n27516, n27515, n27514, n27513, n27512, n27511, n27510, n27509};
  assign n27518 = n27508 ? n27517 : dout_buffer;
  assign n27520 = bus_rst ? 8'b00000000 : n27518;
  assign n27526 = bus_adr == adri;
  assign n27527 = bus_wren & n27526;
  assign n27528 = n27527 ? 1'b1 : 1'b0;
  assign n27530 = din[0];
  assign n27531 = bus_adr == adri;
  assign n27532 = n27531 ? n27530 : 1'b0;
  assign n27534 = din[1];
  assign n27535 = bus_adr == adri;
  assign n27536 = n27535 ? n27534 : 1'b0;
  assign n27538 = din[2];
  assign n27539 = bus_adr == adri;
  assign n27540 = n27539 ? n27538 : 1'b0;
  assign n27542 = din[3];
  assign n27543 = bus_adr == adri;
  assign n27544 = n27543 ? n27542 : 1'b0;
  assign n27546 = din[4];
  assign n27547 = bus_adr == adri;
  assign n27548 = n27547 ? n27546 : 1'b0;
  assign n27550 = din[5];
  assign n27551 = bus_adr == adri;
  assign n27552 = n27551 ? n27550 : 1'b0;
  assign n27554 = din[6];
  assign n27555 = bus_adr == adri;
  assign n27556 = n27555 ? n27554 : 1'b0;
  assign n27558 = din[7];
  assign n27559 = bus_adr == adri;
  assign n27560 = n27559 ? n27558 : 1'b0;
  assign n27562 = {n27560, n27556, n27552, n27548, n27544, n27540, n27536, n27532};
  assign n27563 = ws_step ? n27520 : dout_buffer;
  always @(posedge clk)
    n27564 <= n27563;
  initial
    n27564 = 8'b00000000;
endmodule

module wsu_ereg_68
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27439;
  wire n27440;
  wire n27441;
  wire n27442;
  wire n27443;
  wire n27444;
  wire n27445;
  wire n27446;
  wire n27447;
  wire n27448;
  wire [7:0] n27449;
  wire [7:0] n27450;
  wire [7:0] n27452;
  wire n27458;
  wire n27459;
  wire n27460;
  wire n27462;
  wire n27463;
  wire n27464;
  wire n27466;
  wire n27467;
  wire n27468;
  wire n27470;
  wire n27471;
  wire n27472;
  wire n27474;
  wire n27475;
  wire n27476;
  wire n27478;
  wire n27479;
  wire n27480;
  wire n27482;
  wire n27483;
  wire n27484;
  wire n27486;
  wire n27487;
  wire n27488;
  wire n27490;
  wire n27491;
  wire n27492;
  wire [7:0] n27494;
  wire [7:0] n27495;
  reg [7:0] n27496;
  assign bus_dout = n27494;
  assign dout = dout_buffer;
  assign written = n27460;
  assign dout_buffer = n27496;
  assign adri = 8'b00101001;
  assign n27439 = bus_adr == adri;
  assign n27440 = bus_wren & n27439;
  assign n27441 = bus_din[0];
  assign n27442 = bus_din[1];
  assign n27443 = bus_din[2];
  assign n27444 = bus_din[3];
  assign n27445 = bus_din[4];
  assign n27446 = bus_din[5];
  assign n27447 = bus_din[6];
  assign n27448 = bus_din[7];
  assign n27449 = {n27448, n27447, n27446, n27445, n27444, n27443, n27442, n27441};
  assign n27450 = n27440 ? n27449 : dout_buffer;
  assign n27452 = bus_rst ? 8'b00000000 : n27450;
  assign n27458 = bus_adr == adri;
  assign n27459 = bus_wren & n27458;
  assign n27460 = n27459 ? 1'b1 : 1'b0;
  assign n27462 = din[0];
  assign n27463 = bus_adr == adri;
  assign n27464 = n27463 ? n27462 : 1'b0;
  assign n27466 = din[1];
  assign n27467 = bus_adr == adri;
  assign n27468 = n27467 ? n27466 : 1'b0;
  assign n27470 = din[2];
  assign n27471 = bus_adr == adri;
  assign n27472 = n27471 ? n27470 : 1'b0;
  assign n27474 = din[3];
  assign n27475 = bus_adr == adri;
  assign n27476 = n27475 ? n27474 : 1'b0;
  assign n27478 = din[4];
  assign n27479 = bus_adr == adri;
  assign n27480 = n27479 ? n27478 : 1'b0;
  assign n27482 = din[5];
  assign n27483 = bus_adr == adri;
  assign n27484 = n27483 ? n27482 : 1'b0;
  assign n27486 = din[6];
  assign n27487 = bus_adr == adri;
  assign n27488 = n27487 ? n27486 : 1'b0;
  assign n27490 = din[7];
  assign n27491 = bus_adr == adri;
  assign n27492 = n27491 ? n27490 : 1'b0;
  assign n27494 = {n27492, n27488, n27484, n27480, n27476, n27472, n27468, n27464};
  assign n27495 = ws_step ? n27452 : dout_buffer;
  always @(posedge clk)
    n27496 <= n27495;
  initial
    n27496 = 8'b00000000;
endmodule

module wsu_ereg_69
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27371;
  wire n27372;
  wire n27373;
  wire n27374;
  wire n27375;
  wire n27376;
  wire n27377;
  wire n27378;
  wire n27379;
  wire n27380;
  wire [7:0] n27381;
  wire [7:0] n27382;
  wire [7:0] n27384;
  wire n27390;
  wire n27391;
  wire n27392;
  wire n27394;
  wire n27395;
  wire n27396;
  wire n27398;
  wire n27399;
  wire n27400;
  wire n27402;
  wire n27403;
  wire n27404;
  wire n27406;
  wire n27407;
  wire n27408;
  wire n27410;
  wire n27411;
  wire n27412;
  wire n27414;
  wire n27415;
  wire n27416;
  wire n27418;
  wire n27419;
  wire n27420;
  wire n27422;
  wire n27423;
  wire n27424;
  wire [7:0] n27426;
  wire [7:0] n27427;
  reg [7:0] n27428;
  assign bus_dout = n27426;
  assign dout = dout_buffer;
  assign written = n27392;
  assign dout_buffer = n27428;
  assign adri = 8'b00101000;
  assign n27371 = bus_adr == adri;
  assign n27372 = bus_wren & n27371;
  assign n27373 = bus_din[0];
  assign n27374 = bus_din[1];
  assign n27375 = bus_din[2];
  assign n27376 = bus_din[3];
  assign n27377 = bus_din[4];
  assign n27378 = bus_din[5];
  assign n27379 = bus_din[6];
  assign n27380 = bus_din[7];
  assign n27381 = {n27380, n27379, n27378, n27377, n27376, n27375, n27374, n27373};
  assign n27382 = n27372 ? n27381 : dout_buffer;
  assign n27384 = bus_rst ? 8'b00000000 : n27382;
  assign n27390 = bus_adr == adri;
  assign n27391 = bus_wren & n27390;
  assign n27392 = n27391 ? 1'b1 : 1'b0;
  assign n27394 = din[0];
  assign n27395 = bus_adr == adri;
  assign n27396 = n27395 ? n27394 : 1'b0;
  assign n27398 = din[1];
  assign n27399 = bus_adr == adri;
  assign n27400 = n27399 ? n27398 : 1'b0;
  assign n27402 = din[2];
  assign n27403 = bus_adr == adri;
  assign n27404 = n27403 ? n27402 : 1'b0;
  assign n27406 = din[3];
  assign n27407 = bus_adr == adri;
  assign n27408 = n27407 ? n27406 : 1'b0;
  assign n27410 = din[4];
  assign n27411 = bus_adr == adri;
  assign n27412 = n27411 ? n27410 : 1'b0;
  assign n27414 = din[5];
  assign n27415 = bus_adr == adri;
  assign n27416 = n27415 ? n27414 : 1'b0;
  assign n27418 = din[6];
  assign n27419 = bus_adr == adri;
  assign n27420 = n27419 ? n27418 : 1'b0;
  assign n27422 = din[7];
  assign n27423 = bus_adr == adri;
  assign n27424 = n27423 ? n27422 : 1'b0;
  assign n27426 = {n27424, n27420, n27416, n27412, n27408, n27404, n27400, n27396};
  assign n27427 = ws_step ? n27384 : dout_buffer;
  always @(posedge clk)
    n27428 <= n27427;
  initial
    n27428 = 8'b00000000;
endmodule

module wsu_ereg_70
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27303;
  wire n27304;
  wire n27305;
  wire n27306;
  wire n27307;
  wire n27308;
  wire n27309;
  wire n27310;
  wire n27311;
  wire n27312;
  wire [7:0] n27313;
  wire [7:0] n27314;
  wire [7:0] n27316;
  wire n27322;
  wire n27323;
  wire n27324;
  wire n27326;
  wire n27327;
  wire n27328;
  wire n27330;
  wire n27331;
  wire n27332;
  wire n27334;
  wire n27335;
  wire n27336;
  wire n27338;
  wire n27339;
  wire n27340;
  wire n27342;
  wire n27343;
  wire n27344;
  wire n27346;
  wire n27347;
  wire n27348;
  wire n27350;
  wire n27351;
  wire n27352;
  wire n27354;
  wire n27355;
  wire n27356;
  wire [7:0] n27358;
  wire [7:0] n27359;
  reg [7:0] n27360;
  assign bus_dout = n27358;
  assign dout = dout_buffer;
  assign written = n27324;
  assign dout_buffer = n27360;
  assign adri = 8'b00100111;
  assign n27303 = bus_adr == adri;
  assign n27304 = bus_wren & n27303;
  assign n27305 = bus_din[0];
  assign n27306 = bus_din[1];
  assign n27307 = bus_din[2];
  assign n27308 = bus_din[3];
  assign n27309 = bus_din[4];
  assign n27310 = bus_din[5];
  assign n27311 = bus_din[6];
  assign n27312 = bus_din[7];
  assign n27313 = {n27312, n27311, n27310, n27309, n27308, n27307, n27306, n27305};
  assign n27314 = n27304 ? n27313 : dout_buffer;
  assign n27316 = bus_rst ? 8'b00000000 : n27314;
  assign n27322 = bus_adr == adri;
  assign n27323 = bus_wren & n27322;
  assign n27324 = n27323 ? 1'b1 : 1'b0;
  assign n27326 = din[0];
  assign n27327 = bus_adr == adri;
  assign n27328 = n27327 ? n27326 : 1'b0;
  assign n27330 = din[1];
  assign n27331 = bus_adr == adri;
  assign n27332 = n27331 ? n27330 : 1'b0;
  assign n27334 = din[2];
  assign n27335 = bus_adr == adri;
  assign n27336 = n27335 ? n27334 : 1'b0;
  assign n27338 = din[3];
  assign n27339 = bus_adr == adri;
  assign n27340 = n27339 ? n27338 : 1'b0;
  assign n27342 = din[4];
  assign n27343 = bus_adr == adri;
  assign n27344 = n27343 ? n27342 : 1'b0;
  assign n27346 = din[5];
  assign n27347 = bus_adr == adri;
  assign n27348 = n27347 ? n27346 : 1'b0;
  assign n27350 = din[6];
  assign n27351 = bus_adr == adri;
  assign n27352 = n27351 ? n27350 : 1'b0;
  assign n27354 = din[7];
  assign n27355 = bus_adr == adri;
  assign n27356 = n27355 ? n27354 : 1'b0;
  assign n27358 = {n27356, n27352, n27348, n27344, n27340, n27336, n27332, n27328};
  assign n27359 = ws_step ? n27316 : dout_buffer;
  always @(posedge clk)
    n27360 <= n27359;
  initial
    n27360 = 8'b00000000;
endmodule

module wsu_ereg_71
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27235;
  wire n27236;
  wire n27237;
  wire n27238;
  wire n27239;
  wire n27240;
  wire n27241;
  wire n27242;
  wire n27243;
  wire n27244;
  wire [7:0] n27245;
  wire [7:0] n27246;
  wire [7:0] n27248;
  wire n27254;
  wire n27255;
  wire n27256;
  wire n27258;
  wire n27259;
  wire n27260;
  wire n27262;
  wire n27263;
  wire n27264;
  wire n27266;
  wire n27267;
  wire n27268;
  wire n27270;
  wire n27271;
  wire n27272;
  wire n27274;
  wire n27275;
  wire n27276;
  wire n27278;
  wire n27279;
  wire n27280;
  wire n27282;
  wire n27283;
  wire n27284;
  wire n27286;
  wire n27287;
  wire n27288;
  wire [7:0] n27290;
  wire [7:0] n27291;
  reg [7:0] n27292;
  assign bus_dout = n27290;
  assign dout = dout_buffer;
  assign written = n27256;
  assign dout_buffer = n27292;
  assign adri = 8'b00100110;
  assign n27235 = bus_adr == adri;
  assign n27236 = bus_wren & n27235;
  assign n27237 = bus_din[0];
  assign n27238 = bus_din[1];
  assign n27239 = bus_din[2];
  assign n27240 = bus_din[3];
  assign n27241 = bus_din[4];
  assign n27242 = bus_din[5];
  assign n27243 = bus_din[6];
  assign n27244 = bus_din[7];
  assign n27245 = {n27244, n27243, n27242, n27241, n27240, n27239, n27238, n27237};
  assign n27246 = n27236 ? n27245 : dout_buffer;
  assign n27248 = bus_rst ? 8'b00000000 : n27246;
  assign n27254 = bus_adr == adri;
  assign n27255 = bus_wren & n27254;
  assign n27256 = n27255 ? 1'b1 : 1'b0;
  assign n27258 = din[0];
  assign n27259 = bus_adr == adri;
  assign n27260 = n27259 ? n27258 : 1'b0;
  assign n27262 = din[1];
  assign n27263 = bus_adr == adri;
  assign n27264 = n27263 ? n27262 : 1'b0;
  assign n27266 = din[2];
  assign n27267 = bus_adr == adri;
  assign n27268 = n27267 ? n27266 : 1'b0;
  assign n27270 = din[3];
  assign n27271 = bus_adr == adri;
  assign n27272 = n27271 ? n27270 : 1'b0;
  assign n27274 = din[4];
  assign n27275 = bus_adr == adri;
  assign n27276 = n27275 ? n27274 : 1'b0;
  assign n27278 = din[5];
  assign n27279 = bus_adr == adri;
  assign n27280 = n27279 ? n27278 : 1'b0;
  assign n27282 = din[6];
  assign n27283 = bus_adr == adri;
  assign n27284 = n27283 ? n27282 : 1'b0;
  assign n27286 = din[7];
  assign n27287 = bus_adr == adri;
  assign n27288 = n27287 ? n27286 : 1'b0;
  assign n27290 = {n27288, n27284, n27280, n27276, n27272, n27268, n27264, n27260};
  assign n27291 = ws_step ? n27248 : dout_buffer;
  always @(posedge clk)
    n27292 <= n27291;
  initial
    n27292 = 8'b00000000;
endmodule

module wsu_ereg_72
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27167;
  wire n27168;
  wire n27169;
  wire n27170;
  wire n27171;
  wire n27172;
  wire n27173;
  wire n27174;
  wire n27175;
  wire n27176;
  wire [7:0] n27177;
  wire [7:0] n27178;
  wire [7:0] n27180;
  wire n27186;
  wire n27187;
  wire n27188;
  wire n27190;
  wire n27191;
  wire n27192;
  wire n27194;
  wire n27195;
  wire n27196;
  wire n27198;
  wire n27199;
  wire n27200;
  wire n27202;
  wire n27203;
  wire n27204;
  wire n27206;
  wire n27207;
  wire n27208;
  wire n27210;
  wire n27211;
  wire n27212;
  wire n27214;
  wire n27215;
  wire n27216;
  wire n27218;
  wire n27219;
  wire n27220;
  wire [7:0] n27222;
  wire [7:0] n27223;
  reg [7:0] n27224;
  assign bus_dout = n27222;
  assign dout = dout_buffer;
  assign written = n27188;
  assign dout_buffer = n27224;
  assign adri = 8'b00100101;
  assign n27167 = bus_adr == adri;
  assign n27168 = bus_wren & n27167;
  assign n27169 = bus_din[0];
  assign n27170 = bus_din[1];
  assign n27171 = bus_din[2];
  assign n27172 = bus_din[3];
  assign n27173 = bus_din[4];
  assign n27174 = bus_din[5];
  assign n27175 = bus_din[6];
  assign n27176 = bus_din[7];
  assign n27177 = {n27176, n27175, n27174, n27173, n27172, n27171, n27170, n27169};
  assign n27178 = n27168 ? n27177 : dout_buffer;
  assign n27180 = bus_rst ? 8'b00000000 : n27178;
  assign n27186 = bus_adr == adri;
  assign n27187 = bus_wren & n27186;
  assign n27188 = n27187 ? 1'b1 : 1'b0;
  assign n27190 = din[0];
  assign n27191 = bus_adr == adri;
  assign n27192 = n27191 ? n27190 : 1'b0;
  assign n27194 = din[1];
  assign n27195 = bus_adr == adri;
  assign n27196 = n27195 ? n27194 : 1'b0;
  assign n27198 = din[2];
  assign n27199 = bus_adr == adri;
  assign n27200 = n27199 ? n27198 : 1'b0;
  assign n27202 = din[3];
  assign n27203 = bus_adr == adri;
  assign n27204 = n27203 ? n27202 : 1'b0;
  assign n27206 = din[4];
  assign n27207 = bus_adr == adri;
  assign n27208 = n27207 ? n27206 : 1'b0;
  assign n27210 = din[5];
  assign n27211 = bus_adr == adri;
  assign n27212 = n27211 ? n27210 : 1'b0;
  assign n27214 = din[6];
  assign n27215 = bus_adr == adri;
  assign n27216 = n27215 ? n27214 : 1'b0;
  assign n27218 = din[7];
  assign n27219 = bus_adr == adri;
  assign n27220 = n27219 ? n27218 : 1'b0;
  assign n27222 = {n27220, n27216, n27212, n27208, n27204, n27200, n27196, n27192};
  assign n27223 = ws_step ? n27180 : dout_buffer;
  always @(posedge clk)
    n27224 <= n27223;
  initial
    n27224 = 8'b00000000;
endmodule

module wsu_ereg_73
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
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
  wire [7:0] n27109;
  wire [7:0] n27110;
  wire [7:0] n27112;
  wire n27118;
  wire n27119;
  wire n27120;
  wire n27122;
  wire n27123;
  wire n27124;
  wire n27126;
  wire n27127;
  wire n27128;
  wire n27130;
  wire n27131;
  wire n27132;
  wire n27134;
  wire n27135;
  wire n27136;
  wire n27138;
  wire n27139;
  wire n27140;
  wire n27142;
  wire n27143;
  wire n27144;
  wire n27146;
  wire n27147;
  wire n27148;
  wire n27150;
  wire n27151;
  wire n27152;
  wire [7:0] n27154;
  wire [7:0] n27155;
  reg [7:0] n27156;
  assign bus_dout = n27154;
  assign dout = dout_buffer;
  assign written = n27120;
  assign dout_buffer = n27156;
  assign adri = 8'b00100100;
  assign n27099 = bus_adr == adri;
  assign n27100 = bus_wren & n27099;
  assign n27101 = bus_din[0];
  assign n27102 = bus_din[1];
  assign n27103 = bus_din[2];
  assign n27104 = bus_din[3];
  assign n27105 = bus_din[4];
  assign n27106 = bus_din[5];
  assign n27107 = bus_din[6];
  assign n27108 = bus_din[7];
  assign n27109 = {n27108, n27107, n27106, n27105, n27104, n27103, n27102, n27101};
  assign n27110 = n27100 ? n27109 : dout_buffer;
  assign n27112 = bus_rst ? 8'b00000000 : n27110;
  assign n27118 = bus_adr == adri;
  assign n27119 = bus_wren & n27118;
  assign n27120 = n27119 ? 1'b1 : 1'b0;
  assign n27122 = din[0];
  assign n27123 = bus_adr == adri;
  assign n27124 = n27123 ? n27122 : 1'b0;
  assign n27126 = din[1];
  assign n27127 = bus_adr == adri;
  assign n27128 = n27127 ? n27126 : 1'b0;
  assign n27130 = din[2];
  assign n27131 = bus_adr == adri;
  assign n27132 = n27131 ? n27130 : 1'b0;
  assign n27134 = din[3];
  assign n27135 = bus_adr == adri;
  assign n27136 = n27135 ? n27134 : 1'b0;
  assign n27138 = din[4];
  assign n27139 = bus_adr == adri;
  assign n27140 = n27139 ? n27138 : 1'b0;
  assign n27142 = din[5];
  assign n27143 = bus_adr == adri;
  assign n27144 = n27143 ? n27142 : 1'b0;
  assign n27146 = din[6];
  assign n27147 = bus_adr == adri;
  assign n27148 = n27147 ? n27146 : 1'b0;
  assign n27150 = din[7];
  assign n27151 = bus_adr == adri;
  assign n27152 = n27151 ? n27150 : 1'b0;
  assign n27154 = {n27152, n27148, n27144, n27140, n27136, n27132, n27128, n27124};
  assign n27155 = ws_step ? n27112 : dout_buffer;
  always @(posedge clk)
    n27156 <= n27155;
  initial
    n27156 = 8'b00000000;
endmodule

module wsu_ereg_74
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n27031;
  wire n27032;
  wire n27033;
  wire n27034;
  wire n27035;
  wire n27036;
  wire n27037;
  wire n27038;
  wire n27039;
  wire n27040;
  wire [7:0] n27041;
  wire [7:0] n27042;
  wire [7:0] n27044;
  wire n27050;
  wire n27051;
  wire n27052;
  wire n27054;
  wire n27055;
  wire n27056;
  wire n27058;
  wire n27059;
  wire n27060;
  wire n27062;
  wire n27063;
  wire n27064;
  wire n27066;
  wire n27067;
  wire n27068;
  wire n27070;
  wire n27071;
  wire n27072;
  wire n27074;
  wire n27075;
  wire n27076;
  wire n27078;
  wire n27079;
  wire n27080;
  wire n27082;
  wire n27083;
  wire n27084;
  wire [7:0] n27086;
  wire [7:0] n27087;
  reg [7:0] n27088;
  assign bus_dout = n27086;
  assign dout = dout_buffer;
  assign written = n27052;
  assign dout_buffer = n27088;
  assign adri = 8'b00100011;
  assign n27031 = bus_adr == adri;
  assign n27032 = bus_wren & n27031;
  assign n27033 = bus_din[0];
  assign n27034 = bus_din[1];
  assign n27035 = bus_din[2];
  assign n27036 = bus_din[3];
  assign n27037 = bus_din[4];
  assign n27038 = bus_din[5];
  assign n27039 = bus_din[6];
  assign n27040 = bus_din[7];
  assign n27041 = {n27040, n27039, n27038, n27037, n27036, n27035, n27034, n27033};
  assign n27042 = n27032 ? n27041 : dout_buffer;
  assign n27044 = bus_rst ? 8'b00000000 : n27042;
  assign n27050 = bus_adr == adri;
  assign n27051 = bus_wren & n27050;
  assign n27052 = n27051 ? 1'b1 : 1'b0;
  assign n27054 = din[0];
  assign n27055 = bus_adr == adri;
  assign n27056 = n27055 ? n27054 : 1'b0;
  assign n27058 = din[1];
  assign n27059 = bus_adr == adri;
  assign n27060 = n27059 ? n27058 : 1'b0;
  assign n27062 = din[2];
  assign n27063 = bus_adr == adri;
  assign n27064 = n27063 ? n27062 : 1'b0;
  assign n27066 = din[3];
  assign n27067 = bus_adr == adri;
  assign n27068 = n27067 ? n27066 : 1'b0;
  assign n27070 = din[4];
  assign n27071 = bus_adr == adri;
  assign n27072 = n27071 ? n27070 : 1'b0;
  assign n27074 = din[5];
  assign n27075 = bus_adr == adri;
  assign n27076 = n27075 ? n27074 : 1'b0;
  assign n27078 = din[6];
  assign n27079 = bus_adr == adri;
  assign n27080 = n27079 ? n27078 : 1'b0;
  assign n27082 = din[7];
  assign n27083 = bus_adr == adri;
  assign n27084 = n27083 ? n27082 : 1'b0;
  assign n27086 = {n27084, n27080, n27076, n27072, n27068, n27064, n27060, n27056};
  assign n27087 = ws_step ? n27044 : dout_buffer;
  always @(posedge clk)
    n27088 <= n27087;
  initial
    n27088 = 8'b00000000;
endmodule

module wsu_ereg_75
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26963;
  wire n26964;
  wire n26965;
  wire n26966;
  wire n26967;
  wire n26968;
  wire n26969;
  wire n26970;
  wire n26971;
  wire n26972;
  wire [7:0] n26973;
  wire [7:0] n26974;
  wire [7:0] n26976;
  wire n26982;
  wire n26983;
  wire n26984;
  wire n26986;
  wire n26987;
  wire n26988;
  wire n26990;
  wire n26991;
  wire n26992;
  wire n26994;
  wire n26995;
  wire n26996;
  wire n26998;
  wire n26999;
  wire n27000;
  wire n27002;
  wire n27003;
  wire n27004;
  wire n27006;
  wire n27007;
  wire n27008;
  wire n27010;
  wire n27011;
  wire n27012;
  wire n27014;
  wire n27015;
  wire n27016;
  wire [7:0] n27018;
  wire [7:0] n27019;
  reg [7:0] n27020;
  assign bus_dout = n27018;
  assign dout = dout_buffer;
  assign written = n26984;
  assign dout_buffer = n27020;
  assign adri = 8'b00100010;
  assign n26963 = bus_adr == adri;
  assign n26964 = bus_wren & n26963;
  assign n26965 = bus_din[0];
  assign n26966 = bus_din[1];
  assign n26967 = bus_din[2];
  assign n26968 = bus_din[3];
  assign n26969 = bus_din[4];
  assign n26970 = bus_din[5];
  assign n26971 = bus_din[6];
  assign n26972 = bus_din[7];
  assign n26973 = {n26972, n26971, n26970, n26969, n26968, n26967, n26966, n26965};
  assign n26974 = n26964 ? n26973 : dout_buffer;
  assign n26976 = bus_rst ? 8'b00000000 : n26974;
  assign n26982 = bus_adr == adri;
  assign n26983 = bus_wren & n26982;
  assign n26984 = n26983 ? 1'b1 : 1'b0;
  assign n26986 = din[0];
  assign n26987 = bus_adr == adri;
  assign n26988 = n26987 ? n26986 : 1'b0;
  assign n26990 = din[1];
  assign n26991 = bus_adr == adri;
  assign n26992 = n26991 ? n26990 : 1'b0;
  assign n26994 = din[2];
  assign n26995 = bus_adr == adri;
  assign n26996 = n26995 ? n26994 : 1'b0;
  assign n26998 = din[3];
  assign n26999 = bus_adr == adri;
  assign n27000 = n26999 ? n26998 : 1'b0;
  assign n27002 = din[4];
  assign n27003 = bus_adr == adri;
  assign n27004 = n27003 ? n27002 : 1'b0;
  assign n27006 = din[5];
  assign n27007 = bus_adr == adri;
  assign n27008 = n27007 ? n27006 : 1'b0;
  assign n27010 = din[6];
  assign n27011 = bus_adr == adri;
  assign n27012 = n27011 ? n27010 : 1'b0;
  assign n27014 = din[7];
  assign n27015 = bus_adr == adri;
  assign n27016 = n27015 ? n27014 : 1'b0;
  assign n27018 = {n27016, n27012, n27008, n27004, n27000, n26996, n26992, n26988};
  assign n27019 = ws_step ? n26976 : dout_buffer;
  always @(posedge clk)
    n27020 <= n27019;
  initial
    n27020 = 8'b00000000;
endmodule

module wsu_ereg_76
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26895;
  wire n26896;
  wire n26897;
  wire n26898;
  wire n26899;
  wire n26900;
  wire n26901;
  wire n26902;
  wire n26903;
  wire n26904;
  wire [7:0] n26905;
  wire [7:0] n26906;
  wire [7:0] n26908;
  wire n26914;
  wire n26915;
  wire n26916;
  wire n26918;
  wire n26919;
  wire n26920;
  wire n26922;
  wire n26923;
  wire n26924;
  wire n26926;
  wire n26927;
  wire n26928;
  wire n26930;
  wire n26931;
  wire n26932;
  wire n26934;
  wire n26935;
  wire n26936;
  wire n26938;
  wire n26939;
  wire n26940;
  wire n26942;
  wire n26943;
  wire n26944;
  wire n26946;
  wire n26947;
  wire n26948;
  wire [7:0] n26950;
  wire [7:0] n26951;
  reg [7:0] n26952;
  assign bus_dout = n26950;
  assign dout = dout_buffer;
  assign written = n26916;
  assign dout_buffer = n26952;
  assign adri = 8'b00100001;
  assign n26895 = bus_adr == adri;
  assign n26896 = bus_wren & n26895;
  assign n26897 = bus_din[0];
  assign n26898 = bus_din[1];
  assign n26899 = bus_din[2];
  assign n26900 = bus_din[3];
  assign n26901 = bus_din[4];
  assign n26902 = bus_din[5];
  assign n26903 = bus_din[6];
  assign n26904 = bus_din[7];
  assign n26905 = {n26904, n26903, n26902, n26901, n26900, n26899, n26898, n26897};
  assign n26906 = n26896 ? n26905 : dout_buffer;
  assign n26908 = bus_rst ? 8'b00000000 : n26906;
  assign n26914 = bus_adr == adri;
  assign n26915 = bus_wren & n26914;
  assign n26916 = n26915 ? 1'b1 : 1'b0;
  assign n26918 = din[0];
  assign n26919 = bus_adr == adri;
  assign n26920 = n26919 ? n26918 : 1'b0;
  assign n26922 = din[1];
  assign n26923 = bus_adr == adri;
  assign n26924 = n26923 ? n26922 : 1'b0;
  assign n26926 = din[2];
  assign n26927 = bus_adr == adri;
  assign n26928 = n26927 ? n26926 : 1'b0;
  assign n26930 = din[3];
  assign n26931 = bus_adr == adri;
  assign n26932 = n26931 ? n26930 : 1'b0;
  assign n26934 = din[4];
  assign n26935 = bus_adr == adri;
  assign n26936 = n26935 ? n26934 : 1'b0;
  assign n26938 = din[5];
  assign n26939 = bus_adr == adri;
  assign n26940 = n26939 ? n26938 : 1'b0;
  assign n26942 = din[6];
  assign n26943 = bus_adr == adri;
  assign n26944 = n26943 ? n26942 : 1'b0;
  assign n26946 = din[7];
  assign n26947 = bus_adr == adri;
  assign n26948 = n26947 ? n26946 : 1'b0;
  assign n26950 = {n26948, n26944, n26940, n26936, n26932, n26928, n26924, n26920};
  assign n26951 = ws_step ? n26908 : dout_buffer;
  always @(posedge clk)
    n26952 <= n26951;
  initial
    n26952 = 8'b00000000;
endmodule

module wsu_ereg_77
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26827;
  wire n26828;
  wire n26829;
  wire n26830;
  wire n26831;
  wire n26832;
  wire n26833;
  wire n26834;
  wire n26835;
  wire n26836;
  wire [7:0] n26837;
  wire [7:0] n26838;
  wire [7:0] n26840;
  wire n26846;
  wire n26847;
  wire n26848;
  wire n26850;
  wire n26851;
  wire n26852;
  wire n26854;
  wire n26855;
  wire n26856;
  wire n26858;
  wire n26859;
  wire n26860;
  wire n26862;
  wire n26863;
  wire n26864;
  wire n26866;
  wire n26867;
  wire n26868;
  wire n26870;
  wire n26871;
  wire n26872;
  wire n26874;
  wire n26875;
  wire n26876;
  wire n26878;
  wire n26879;
  wire n26880;
  wire [7:0] n26882;
  wire [7:0] n26883;
  reg [7:0] n26884;
  assign bus_dout = n26882;
  assign dout = dout_buffer;
  assign written = n26848;
  assign dout_buffer = n26884;
  assign adri = 8'b00100000;
  assign n26827 = bus_adr == adri;
  assign n26828 = bus_wren & n26827;
  assign n26829 = bus_din[0];
  assign n26830 = bus_din[1];
  assign n26831 = bus_din[2];
  assign n26832 = bus_din[3];
  assign n26833 = bus_din[4];
  assign n26834 = bus_din[5];
  assign n26835 = bus_din[6];
  assign n26836 = bus_din[7];
  assign n26837 = {n26836, n26835, n26834, n26833, n26832, n26831, n26830, n26829};
  assign n26838 = n26828 ? n26837 : dout_buffer;
  assign n26840 = bus_rst ? 8'b00000000 : n26838;
  assign n26846 = bus_adr == adri;
  assign n26847 = bus_wren & n26846;
  assign n26848 = n26847 ? 1'b1 : 1'b0;
  assign n26850 = din[0];
  assign n26851 = bus_adr == adri;
  assign n26852 = n26851 ? n26850 : 1'b0;
  assign n26854 = din[1];
  assign n26855 = bus_adr == adri;
  assign n26856 = n26855 ? n26854 : 1'b0;
  assign n26858 = din[2];
  assign n26859 = bus_adr == adri;
  assign n26860 = n26859 ? n26858 : 1'b0;
  assign n26862 = din[3];
  assign n26863 = bus_adr == adri;
  assign n26864 = n26863 ? n26862 : 1'b0;
  assign n26866 = din[4];
  assign n26867 = bus_adr == adri;
  assign n26868 = n26867 ? n26866 : 1'b0;
  assign n26870 = din[5];
  assign n26871 = bus_adr == adri;
  assign n26872 = n26871 ? n26870 : 1'b0;
  assign n26874 = din[6];
  assign n26875 = bus_adr == adri;
  assign n26876 = n26875 ? n26874 : 1'b0;
  assign n26878 = din[7];
  assign n26879 = bus_adr == adri;
  assign n26880 = n26879 ? n26878 : 1'b0;
  assign n26882 = {n26880, n26876, n26872, n26868, n26864, n26860, n26856, n26852};
  assign n26883 = ws_step ? n26840 : dout_buffer;
  always @(posedge clk)
    n26884 <= n26883;
  initial
    n26884 = 8'b00000000;
endmodule

module wsu_ereg_78
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26759;
  wire n26760;
  wire n26761;
  wire n26762;
  wire n26763;
  wire n26764;
  wire n26765;
  wire n26766;
  wire n26767;
  wire n26768;
  wire [7:0] n26769;
  wire [7:0] n26770;
  wire [7:0] n26772;
  wire n26778;
  wire n26779;
  wire n26780;
  wire n26782;
  wire n26783;
  wire n26784;
  wire n26786;
  wire n26787;
  wire n26788;
  wire n26790;
  wire n26791;
  wire n26792;
  wire n26794;
  wire n26795;
  wire n26796;
  wire n26798;
  wire n26799;
  wire n26800;
  wire n26802;
  wire n26803;
  wire n26804;
  wire n26806;
  wire n26807;
  wire n26808;
  wire n26810;
  wire n26811;
  wire n26812;
  wire [7:0] n26814;
  wire [7:0] n26815;
  reg [7:0] n26816;
  assign bus_dout = n26814;
  assign dout = dout_buffer;
  assign written = n26780;
  assign dout_buffer = n26816;
  assign adri = 8'b00011111;
  assign n26759 = bus_adr == adri;
  assign n26760 = bus_wren & n26759;
  assign n26761 = bus_din[0];
  assign n26762 = bus_din[1];
  assign n26763 = bus_din[2];
  assign n26764 = bus_din[3];
  assign n26765 = bus_din[4];
  assign n26766 = bus_din[5];
  assign n26767 = bus_din[6];
  assign n26768 = bus_din[7];
  assign n26769 = {n26768, n26767, n26766, n26765, n26764, n26763, n26762, n26761};
  assign n26770 = n26760 ? n26769 : dout_buffer;
  assign n26772 = bus_rst ? 8'b00000000 : n26770;
  assign n26778 = bus_adr == adri;
  assign n26779 = bus_wren & n26778;
  assign n26780 = n26779 ? 1'b1 : 1'b0;
  assign n26782 = din[0];
  assign n26783 = bus_adr == adri;
  assign n26784 = n26783 ? n26782 : 1'b0;
  assign n26786 = din[1];
  assign n26787 = bus_adr == adri;
  assign n26788 = n26787 ? n26786 : 1'b0;
  assign n26790 = din[2];
  assign n26791 = bus_adr == adri;
  assign n26792 = n26791 ? n26790 : 1'b0;
  assign n26794 = din[3];
  assign n26795 = bus_adr == adri;
  assign n26796 = n26795 ? n26794 : 1'b0;
  assign n26798 = din[4];
  assign n26799 = bus_adr == adri;
  assign n26800 = n26799 ? n26798 : 1'b0;
  assign n26802 = din[5];
  assign n26803 = bus_adr == adri;
  assign n26804 = n26803 ? n26802 : 1'b0;
  assign n26806 = din[6];
  assign n26807 = bus_adr == adri;
  assign n26808 = n26807 ? n26806 : 1'b0;
  assign n26810 = din[7];
  assign n26811 = bus_adr == adri;
  assign n26812 = n26811 ? n26810 : 1'b0;
  assign n26814 = {n26812, n26808, n26804, n26800, n26796, n26792, n26788, n26784};
  assign n26815 = ws_step ? n26772 : dout_buffer;
  always @(posedge clk)
    n26816 <= n26815;
  initial
    n26816 = 8'b00000000;
endmodule

module wsu_ereg_79
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26691;
  wire n26692;
  wire n26693;
  wire n26694;
  wire n26695;
  wire n26696;
  wire n26697;
  wire n26698;
  wire n26699;
  wire n26700;
  wire [7:0] n26701;
  wire [7:0] n26702;
  wire [7:0] n26704;
  wire n26710;
  wire n26711;
  wire n26712;
  wire n26714;
  wire n26715;
  wire n26716;
  wire n26718;
  wire n26719;
  wire n26720;
  wire n26722;
  wire n26723;
  wire n26724;
  wire n26726;
  wire n26727;
  wire n26728;
  wire n26730;
  wire n26731;
  wire n26732;
  wire n26734;
  wire n26735;
  wire n26736;
  wire n26738;
  wire n26739;
  wire n26740;
  wire n26742;
  wire n26743;
  wire n26744;
  wire [7:0] n26746;
  wire [7:0] n26747;
  reg [7:0] n26748;
  assign bus_dout = n26746;
  assign dout = dout_buffer;
  assign written = n26712;
  assign dout_buffer = n26748;
  assign adri = 8'b00011110;
  assign n26691 = bus_adr == adri;
  assign n26692 = bus_wren & n26691;
  assign n26693 = bus_din[0];
  assign n26694 = bus_din[1];
  assign n26695 = bus_din[2];
  assign n26696 = bus_din[3];
  assign n26697 = bus_din[4];
  assign n26698 = bus_din[5];
  assign n26699 = bus_din[6];
  assign n26700 = bus_din[7];
  assign n26701 = {n26700, n26699, n26698, n26697, n26696, n26695, n26694, n26693};
  assign n26702 = n26692 ? n26701 : dout_buffer;
  assign n26704 = bus_rst ? 8'b00000000 : n26702;
  assign n26710 = bus_adr == adri;
  assign n26711 = bus_wren & n26710;
  assign n26712 = n26711 ? 1'b1 : 1'b0;
  assign n26714 = din[0];
  assign n26715 = bus_adr == adri;
  assign n26716 = n26715 ? n26714 : 1'b0;
  assign n26718 = din[1];
  assign n26719 = bus_adr == adri;
  assign n26720 = n26719 ? n26718 : 1'b0;
  assign n26722 = din[2];
  assign n26723 = bus_adr == adri;
  assign n26724 = n26723 ? n26722 : 1'b0;
  assign n26726 = din[3];
  assign n26727 = bus_adr == adri;
  assign n26728 = n26727 ? n26726 : 1'b0;
  assign n26730 = din[4];
  assign n26731 = bus_adr == adri;
  assign n26732 = n26731 ? n26730 : 1'b0;
  assign n26734 = din[5];
  assign n26735 = bus_adr == adri;
  assign n26736 = n26735 ? n26734 : 1'b0;
  assign n26738 = din[6];
  assign n26739 = bus_adr == adri;
  assign n26740 = n26739 ? n26738 : 1'b0;
  assign n26742 = din[7];
  assign n26743 = bus_adr == adri;
  assign n26744 = n26743 ? n26742 : 1'b0;
  assign n26746 = {n26744, n26740, n26736, n26732, n26728, n26724, n26720, n26716};
  assign n26747 = ws_step ? n26704 : dout_buffer;
  always @(posedge clk)
    n26748 <= n26747;
  initial
    n26748 = 8'b00000000;
endmodule

module wsu_ereg_80
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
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
  wire [7:0] n26633;
  wire [7:0] n26634;
  wire [7:0] n26636;
  wire n26642;
  wire n26643;
  wire n26644;
  wire n26646;
  wire n26647;
  wire n26648;
  wire n26650;
  wire n26651;
  wire n26652;
  wire n26654;
  wire n26655;
  wire n26656;
  wire n26658;
  wire n26659;
  wire n26660;
  wire n26662;
  wire n26663;
  wire n26664;
  wire n26666;
  wire n26667;
  wire n26668;
  wire n26670;
  wire n26671;
  wire n26672;
  wire n26674;
  wire n26675;
  wire n26676;
  wire [7:0] n26678;
  wire [7:0] n26679;
  reg [7:0] n26680;
  assign bus_dout = n26678;
  assign dout = dout_buffer;
  assign written = n26644;
  assign dout_buffer = n26680;
  assign adri = 8'b00011101;
  assign n26623 = bus_adr == adri;
  assign n26624 = bus_wren & n26623;
  assign n26625 = bus_din[0];
  assign n26626 = bus_din[1];
  assign n26627 = bus_din[2];
  assign n26628 = bus_din[3];
  assign n26629 = bus_din[4];
  assign n26630 = bus_din[5];
  assign n26631 = bus_din[6];
  assign n26632 = bus_din[7];
  assign n26633 = {n26632, n26631, n26630, n26629, n26628, n26627, n26626, n26625};
  assign n26634 = n26624 ? n26633 : dout_buffer;
  assign n26636 = bus_rst ? 8'b00000000 : n26634;
  assign n26642 = bus_adr == adri;
  assign n26643 = bus_wren & n26642;
  assign n26644 = n26643 ? 1'b1 : 1'b0;
  assign n26646 = din[0];
  assign n26647 = bus_adr == adri;
  assign n26648 = n26647 ? n26646 : 1'b0;
  assign n26650 = din[1];
  assign n26651 = bus_adr == adri;
  assign n26652 = n26651 ? n26650 : 1'b0;
  assign n26654 = din[2];
  assign n26655 = bus_adr == adri;
  assign n26656 = n26655 ? n26654 : 1'b0;
  assign n26658 = din[3];
  assign n26659 = bus_adr == adri;
  assign n26660 = n26659 ? n26658 : 1'b0;
  assign n26662 = din[4];
  assign n26663 = bus_adr == adri;
  assign n26664 = n26663 ? n26662 : 1'b0;
  assign n26666 = din[5];
  assign n26667 = bus_adr == adri;
  assign n26668 = n26667 ? n26666 : 1'b0;
  assign n26670 = din[6];
  assign n26671 = bus_adr == adri;
  assign n26672 = n26671 ? n26670 : 1'b0;
  assign n26674 = din[7];
  assign n26675 = bus_adr == adri;
  assign n26676 = n26675 ? n26674 : 1'b0;
  assign n26678 = {n26676, n26672, n26668, n26664, n26660, n26656, n26652, n26648};
  assign n26679 = ws_step ? n26636 : dout_buffer;
  always @(posedge clk)
    n26680 <= n26679;
  initial
    n26680 = 8'b00000000;
endmodule

module wsu_ereg_81
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26555;
  wire n26556;
  wire n26557;
  wire n26558;
  wire n26559;
  wire n26560;
  wire n26561;
  wire n26562;
  wire n26563;
  wire n26564;
  wire [7:0] n26565;
  wire [7:0] n26566;
  wire [7:0] n26568;
  wire n26574;
  wire n26575;
  wire n26576;
  wire n26578;
  wire n26579;
  wire n26580;
  wire n26582;
  wire n26583;
  wire n26584;
  wire n26586;
  wire n26587;
  wire n26588;
  wire n26590;
  wire n26591;
  wire n26592;
  wire n26594;
  wire n26595;
  wire n26596;
  wire n26598;
  wire n26599;
  wire n26600;
  wire n26602;
  wire n26603;
  wire n26604;
  wire n26606;
  wire n26607;
  wire n26608;
  wire [7:0] n26610;
  wire [7:0] n26611;
  reg [7:0] n26612;
  assign bus_dout = n26610;
  assign dout = dout_buffer;
  assign written = n26576;
  assign dout_buffer = n26612;
  assign adri = 8'b00011100;
  assign n26555 = bus_adr == adri;
  assign n26556 = bus_wren & n26555;
  assign n26557 = bus_din[0];
  assign n26558 = bus_din[1];
  assign n26559 = bus_din[2];
  assign n26560 = bus_din[3];
  assign n26561 = bus_din[4];
  assign n26562 = bus_din[5];
  assign n26563 = bus_din[6];
  assign n26564 = bus_din[7];
  assign n26565 = {n26564, n26563, n26562, n26561, n26560, n26559, n26558, n26557};
  assign n26566 = n26556 ? n26565 : dout_buffer;
  assign n26568 = bus_rst ? 8'b00000000 : n26566;
  assign n26574 = bus_adr == adri;
  assign n26575 = bus_wren & n26574;
  assign n26576 = n26575 ? 1'b1 : 1'b0;
  assign n26578 = din[0];
  assign n26579 = bus_adr == adri;
  assign n26580 = n26579 ? n26578 : 1'b0;
  assign n26582 = din[1];
  assign n26583 = bus_adr == adri;
  assign n26584 = n26583 ? n26582 : 1'b0;
  assign n26586 = din[2];
  assign n26587 = bus_adr == adri;
  assign n26588 = n26587 ? n26586 : 1'b0;
  assign n26590 = din[3];
  assign n26591 = bus_adr == adri;
  assign n26592 = n26591 ? n26590 : 1'b0;
  assign n26594 = din[4];
  assign n26595 = bus_adr == adri;
  assign n26596 = n26595 ? n26594 : 1'b0;
  assign n26598 = din[5];
  assign n26599 = bus_adr == adri;
  assign n26600 = n26599 ? n26598 : 1'b0;
  assign n26602 = din[6];
  assign n26603 = bus_adr == adri;
  assign n26604 = n26603 ? n26602 : 1'b0;
  assign n26606 = din[7];
  assign n26607 = bus_adr == adri;
  assign n26608 = n26607 ? n26606 : 1'b0;
  assign n26610 = {n26608, n26604, n26600, n26596, n26592, n26588, n26584, n26580};
  assign n26611 = ws_step ? n26568 : dout_buffer;
  always @(posedge clk)
    n26612 <= n26611;
  initial
    n26612 = 8'b00000000;
endmodule

module wsu_ereg_82
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26487;
  wire n26488;
  wire n26489;
  wire n26490;
  wire n26491;
  wire n26492;
  wire n26493;
  wire n26494;
  wire n26495;
  wire n26496;
  wire [7:0] n26497;
  wire [7:0] n26498;
  wire [7:0] n26500;
  wire n26506;
  wire n26507;
  wire n26508;
  wire n26510;
  wire n26511;
  wire n26512;
  wire n26514;
  wire n26515;
  wire n26516;
  wire n26518;
  wire n26519;
  wire n26520;
  wire n26522;
  wire n26523;
  wire n26524;
  wire n26526;
  wire n26527;
  wire n26528;
  wire n26530;
  wire n26531;
  wire n26532;
  wire n26534;
  wire n26535;
  wire n26536;
  wire n26538;
  wire n26539;
  wire n26540;
  wire [7:0] n26542;
  wire [7:0] n26543;
  reg [7:0] n26544;
  assign bus_dout = n26542;
  assign dout = dout_buffer;
  assign written = n26508;
  assign dout_buffer = n26544;
  assign adri = 8'b01100000;
  assign n26487 = bus_adr == adri;
  assign n26488 = bus_wren & n26487;
  assign n26489 = bus_din[0];
  assign n26490 = bus_din[1];
  assign n26491 = bus_din[2];
  assign n26492 = bus_din[3];
  assign n26493 = bus_din[4];
  assign n26494 = bus_din[5];
  assign n26495 = bus_din[6];
  assign n26496 = bus_din[7];
  assign n26497 = {n26496, n26495, n26494, n26493, n26492, n26491, n26490, n26489};
  assign n26498 = n26488 ? n26497 : dout_buffer;
  assign n26500 = bus_rst ? 8'b00000000 : n26498;
  assign n26506 = bus_adr == adri;
  assign n26507 = bus_wren & n26506;
  assign n26508 = n26507 ? 1'b1 : 1'b0;
  assign n26510 = din[0];
  assign n26511 = bus_adr == adri;
  assign n26512 = n26511 ? n26510 : 1'b0;
  assign n26514 = din[1];
  assign n26515 = bus_adr == adri;
  assign n26516 = n26515 ? n26514 : 1'b0;
  assign n26518 = din[2];
  assign n26519 = bus_adr == adri;
  assign n26520 = n26519 ? n26518 : 1'b0;
  assign n26522 = din[3];
  assign n26523 = bus_adr == adri;
  assign n26524 = n26523 ? n26522 : 1'b0;
  assign n26526 = din[4];
  assign n26527 = bus_adr == adri;
  assign n26528 = n26527 ? n26526 : 1'b0;
  assign n26530 = din[5];
  assign n26531 = bus_adr == adri;
  assign n26532 = n26531 ? n26530 : 1'b0;
  assign n26534 = din[6];
  assign n26535 = bus_adr == adri;
  assign n26536 = n26535 ? n26534 : 1'b0;
  assign n26538 = din[7];
  assign n26539 = bus_adr == adri;
  assign n26540 = n26539 ? n26538 : 1'b0;
  assign n26542 = {n26540, n26536, n26532, n26528, n26524, n26520, n26516, n26512};
  assign n26543 = ws_step ? n26500 : dout_buffer;
  always @(posedge clk)
    n26544 <= n26543;
  initial
    n26544 = 8'b00000000;
endmodule

module wsu_ereg_83
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26419;
  wire n26420;
  wire n26421;
  wire n26422;
  wire n26423;
  wire n26424;
  wire n26425;
  wire n26426;
  wire n26427;
  wire n26428;
  wire [7:0] n26429;
  wire [7:0] n26430;
  wire [7:0] n26432;
  wire n26438;
  wire n26439;
  wire n26440;
  wire n26442;
  wire n26443;
  wire n26444;
  wire n26446;
  wire n26447;
  wire n26448;
  wire n26450;
  wire n26451;
  wire n26452;
  wire n26454;
  wire n26455;
  wire n26456;
  wire n26458;
  wire n26459;
  wire n26460;
  wire n26462;
  wire n26463;
  wire n26464;
  wire n26466;
  wire n26467;
  wire n26468;
  wire n26470;
  wire n26471;
  wire n26472;
  wire [7:0] n26474;
  wire [7:0] n26475;
  reg [7:0] n26476;
  assign bus_dout = n26474;
  assign dout = dout_buffer;
  assign written = n26440;
  assign dout_buffer = n26476;
  assign adri = 8'b00010111;
  assign n26419 = bus_adr == adri;
  assign n26420 = bus_wren & n26419;
  assign n26421 = bus_din[0];
  assign n26422 = bus_din[1];
  assign n26423 = bus_din[2];
  assign n26424 = bus_din[3];
  assign n26425 = bus_din[4];
  assign n26426 = bus_din[5];
  assign n26427 = bus_din[6];
  assign n26428 = bus_din[7];
  assign n26429 = {n26428, n26427, n26426, n26425, n26424, n26423, n26422, n26421};
  assign n26430 = n26420 ? n26429 : dout_buffer;
  assign n26432 = bus_rst ? 8'b10011011 : n26430;
  assign n26438 = bus_adr == adri;
  assign n26439 = bus_wren & n26438;
  assign n26440 = n26439 ? 1'b1 : 1'b0;
  assign n26442 = din[0];
  assign n26443 = bus_adr == adri;
  assign n26444 = n26443 ? n26442 : 1'b0;
  assign n26446 = din[1];
  assign n26447 = bus_adr == adri;
  assign n26448 = n26447 ? n26446 : 1'b0;
  assign n26450 = din[2];
  assign n26451 = bus_adr == adri;
  assign n26452 = n26451 ? n26450 : 1'b0;
  assign n26454 = din[3];
  assign n26455 = bus_adr == adri;
  assign n26456 = n26455 ? n26454 : 1'b0;
  assign n26458 = din[4];
  assign n26459 = bus_adr == adri;
  assign n26460 = n26459 ? n26458 : 1'b0;
  assign n26462 = din[5];
  assign n26463 = bus_adr == adri;
  assign n26464 = n26463 ? n26462 : 1'b0;
  assign n26466 = din[6];
  assign n26467 = bus_adr == adri;
  assign n26468 = n26467 ? n26466 : 1'b0;
  assign n26470 = din[7];
  assign n26471 = bus_adr == adri;
  assign n26472 = n26471 ? n26470 : 1'b0;
  assign n26474 = {n26472, n26468, n26464, n26460, n26456, n26452, n26448, n26444};
  assign n26475 = ws_step ? n26432 : dout_buffer;
  always @(posedge clk)
    n26476 <= n26475;
  initial
    n26476 = 8'b10011011;
endmodule

module wsu_ereg_84
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26351;
  wire n26352;
  wire n26353;
  wire n26354;
  wire n26355;
  wire n26356;
  wire n26357;
  wire n26358;
  wire n26359;
  wire n26360;
  wire [7:0] n26361;
  wire [7:0] n26362;
  wire [7:0] n26364;
  wire n26370;
  wire n26371;
  wire n26372;
  wire n26374;
  wire n26375;
  wire n26376;
  wire n26378;
  wire n26379;
  wire n26380;
  wire n26382;
  wire n26383;
  wire n26384;
  wire n26386;
  wire n26387;
  wire n26388;
  wire n26390;
  wire n26391;
  wire n26392;
  wire n26394;
  wire n26395;
  wire n26396;
  wire n26398;
  wire n26399;
  wire n26400;
  wire n26402;
  wire n26403;
  wire n26404;
  wire [7:0] n26406;
  wire [7:0] n26407;
  reg [7:0] n26408;
  assign bus_dout = n26406;
  assign dout = dout_buffer;
  assign written = n26372;
  assign dout_buffer = n26408;
  assign adri = 8'b00010110;
  assign n26351 = bus_adr == adri;
  assign n26352 = bus_wren & n26351;
  assign n26353 = bus_din[0];
  assign n26354 = bus_din[1];
  assign n26355 = bus_din[2];
  assign n26356 = bus_din[3];
  assign n26357 = bus_din[4];
  assign n26358 = bus_din[5];
  assign n26359 = bus_din[6];
  assign n26360 = bus_din[7];
  assign n26361 = {n26360, n26359, n26358, n26357, n26356, n26355, n26354, n26353};
  assign n26362 = n26352 ? n26361 : dout_buffer;
  assign n26364 = bus_rst ? 8'b10011110 : n26362;
  assign n26370 = bus_adr == adri;
  assign n26371 = bus_wren & n26370;
  assign n26372 = n26371 ? 1'b1 : 1'b0;
  assign n26374 = din[0];
  assign n26375 = bus_adr == adri;
  assign n26376 = n26375 ? n26374 : 1'b0;
  assign n26378 = din[1];
  assign n26379 = bus_adr == adri;
  assign n26380 = n26379 ? n26378 : 1'b0;
  assign n26382 = din[2];
  assign n26383 = bus_adr == adri;
  assign n26384 = n26383 ? n26382 : 1'b0;
  assign n26386 = din[3];
  assign n26387 = bus_adr == adri;
  assign n26388 = n26387 ? n26386 : 1'b0;
  assign n26390 = din[4];
  assign n26391 = bus_adr == adri;
  assign n26392 = n26391 ? n26390 : 1'b0;
  assign n26394 = din[5];
  assign n26395 = bus_adr == adri;
  assign n26396 = n26395 ? n26394 : 1'b0;
  assign n26398 = din[6];
  assign n26399 = bus_adr == adri;
  assign n26400 = n26399 ? n26398 : 1'b0;
  assign n26402 = din[7];
  assign n26403 = bus_adr == adri;
  assign n26404 = n26403 ? n26402 : 1'b0;
  assign n26406 = {n26404, n26400, n26396, n26392, n26388, n26384, n26380, n26376};
  assign n26407 = ws_step ? n26364 : dout_buffer;
  always @(posedge clk)
    n26408 <= n26407;
  initial
    n26408 = 8'b10011110;
endmodule

module wsu_ereg_85
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26283;
  wire n26284;
  wire n26285;
  wire n26286;
  wire n26287;
  wire n26288;
  wire n26289;
  wire n26290;
  wire n26291;
  wire n26292;
  wire [7:0] n26293;
  wire [7:0] n26294;
  wire [7:0] n26296;
  wire n26302;
  wire n26303;
  wire n26304;
  wire n26306;
  wire n26307;
  wire n26308;
  wire n26310;
  wire n26311;
  wire n26312;
  wire n26314;
  wire n26315;
  wire n26316;
  wire n26318;
  wire n26319;
  wire n26320;
  wire n26322;
  wire n26323;
  wire n26324;
  wire n26326;
  wire n26327;
  wire n26328;
  wire n26330;
  wire n26331;
  wire n26332;
  wire n26334;
  wire n26335;
  wire n26336;
  wire [7:0] n26338;
  wire [7:0] n26339;
  reg [7:0] n26340;
  assign bus_dout = n26338;
  assign dout = dout_buffer;
  assign written = n26304;
  assign dout_buffer = n26340;
  assign adri = 8'b00010101;
  assign n26283 = bus_adr == adri;
  assign n26284 = bus_wren & n26283;
  assign n26285 = bus_din[0];
  assign n26286 = bus_din[1];
  assign n26287 = bus_din[2];
  assign n26288 = bus_din[3];
  assign n26289 = bus_din[4];
  assign n26290 = bus_din[5];
  assign n26291 = bus_din[6];
  assign n26292 = bus_din[7];
  assign n26293 = {n26292, n26291, n26290, n26289, n26288, n26287, n26286, n26285};
  assign n26294 = n26284 ? n26293 : dout_buffer;
  assign n26296 = bus_rst ? 8'b00000000 : n26294;
  assign n26302 = bus_adr == adri;
  assign n26303 = bus_wren & n26302;
  assign n26304 = n26303 ? 1'b1 : 1'b0;
  assign n26306 = din[0];
  assign n26307 = bus_adr == adri;
  assign n26308 = n26307 ? n26306 : 1'b0;
  assign n26310 = din[1];
  assign n26311 = bus_adr == adri;
  assign n26312 = n26311 ? n26310 : 1'b0;
  assign n26314 = din[2];
  assign n26315 = bus_adr == adri;
  assign n26316 = n26315 ? n26314 : 1'b0;
  assign n26318 = din[3];
  assign n26319 = bus_adr == adri;
  assign n26320 = n26319 ? n26318 : 1'b0;
  assign n26322 = din[4];
  assign n26323 = bus_adr == adri;
  assign n26324 = n26323 ? n26322 : 1'b0;
  assign n26326 = din[5];
  assign n26327 = bus_adr == adri;
  assign n26328 = n26327 ? n26326 : 1'b0;
  assign n26330 = din[6];
  assign n26331 = bus_adr == adri;
  assign n26332 = n26331 ? n26330 : 1'b0;
  assign n26334 = din[7];
  assign n26335 = bus_adr == adri;
  assign n26336 = n26335 ? n26334 : 1'b0;
  assign n26338 = {n26336, n26332, n26328, n26324, n26320, n26316, n26312, n26308};
  assign n26339 = ws_step ? n26296 : dout_buffer;
  always @(posedge clk)
    n26340 <= n26339;
  initial
    n26340 = 8'b00000000;
endmodule

module wsu_ereg_86
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26215;
  wire n26216;
  wire n26217;
  wire n26218;
  wire n26219;
  wire n26220;
  wire n26221;
  wire n26222;
  wire n26223;
  wire n26224;
  wire [7:0] n26225;
  wire [7:0] n26226;
  wire [7:0] n26228;
  wire n26234;
  wire n26235;
  wire n26236;
  wire n26238;
  wire n26239;
  wire n26240;
  wire n26242;
  wire n26243;
  wire n26244;
  wire n26246;
  wire n26247;
  wire n26248;
  wire n26250;
  wire n26251;
  wire n26252;
  wire n26254;
  wire n26255;
  wire n26256;
  wire n26258;
  wire n26259;
  wire n26260;
  wire n26262;
  wire n26263;
  wire n26264;
  wire n26266;
  wire n26267;
  wire n26268;
  wire [7:0] n26270;
  wire [7:0] n26271;
  reg [7:0] n26272;
  assign bus_dout = n26270;
  assign dout = dout_buffer;
  assign written = n26236;
  assign dout_buffer = n26272;
  assign adri = 8'b00010100;
  assign n26215 = bus_adr == adri;
  assign n26216 = bus_wren & n26215;
  assign n26217 = bus_din[0];
  assign n26218 = bus_din[1];
  assign n26219 = bus_din[2];
  assign n26220 = bus_din[3];
  assign n26221 = bus_din[4];
  assign n26222 = bus_din[5];
  assign n26223 = bus_din[6];
  assign n26224 = bus_din[7];
  assign n26225 = {n26224, n26223, n26222, n26221, n26220, n26219, n26218, n26217};
  assign n26226 = n26216 ? n26225 : dout_buffer;
  assign n26228 = bus_rst ? 8'b00000000 : n26226;
  assign n26234 = bus_adr == adri;
  assign n26235 = bus_wren & n26234;
  assign n26236 = n26235 ? 1'b1 : 1'b0;
  assign n26238 = din[0];
  assign n26239 = bus_adr == adri;
  assign n26240 = n26239 ? n26238 : 1'b0;
  assign n26242 = din[1];
  assign n26243 = bus_adr == adri;
  assign n26244 = n26243 ? n26242 : 1'b0;
  assign n26246 = din[2];
  assign n26247 = bus_adr == adri;
  assign n26248 = n26247 ? n26246 : 1'b0;
  assign n26250 = din[3];
  assign n26251 = bus_adr == adri;
  assign n26252 = n26251 ? n26250 : 1'b0;
  assign n26254 = din[4];
  assign n26255 = bus_adr == adri;
  assign n26256 = n26255 ? n26254 : 1'b0;
  assign n26258 = din[5];
  assign n26259 = bus_adr == adri;
  assign n26260 = n26259 ? n26258 : 1'b0;
  assign n26262 = din[6];
  assign n26263 = bus_adr == adri;
  assign n26264 = n26263 ? n26262 : 1'b0;
  assign n26266 = din[7];
  assign n26267 = bus_adr == adri;
  assign n26268 = n26267 ? n26266 : 1'b0;
  assign n26270 = {n26268, n26264, n26260, n26256, n26252, n26248, n26244, n26240};
  assign n26271 = ws_step ? n26228 : dout_buffer;
  always @(posedge clk)
    n26272 <= n26271;
  initial
    n26272 = 8'b00000000;
endmodule

module wsu_ereg_87
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26147;
  wire n26148;
  wire n26149;
  wire n26150;
  wire n26151;
  wire n26152;
  wire n26153;
  wire n26154;
  wire n26155;
  wire n26156;
  wire [7:0] n26157;
  wire [7:0] n26158;
  wire [7:0] n26160;
  wire n26166;
  wire n26167;
  wire n26168;
  wire n26170;
  wire n26171;
  wire n26172;
  wire n26174;
  wire n26175;
  wire n26176;
  wire n26178;
  wire n26179;
  wire n26180;
  wire n26182;
  wire n26183;
  wire n26184;
  wire n26186;
  wire n26187;
  wire n26188;
  wire n26190;
  wire n26191;
  wire n26192;
  wire n26194;
  wire n26195;
  wire n26196;
  wire n26198;
  wire n26199;
  wire n26200;
  wire [7:0] n26202;
  wire [7:0] n26203;
  reg [7:0] n26204;
  assign bus_dout = n26202;
  assign dout = dout_buffer;
  assign written = n26168;
  assign dout_buffer = n26204;
  assign adri = 8'b00010011;
  assign n26147 = bus_adr == adri;
  assign n26148 = bus_wren & n26147;
  assign n26149 = bus_din[0];
  assign n26150 = bus_din[1];
  assign n26151 = bus_din[2];
  assign n26152 = bus_din[3];
  assign n26153 = bus_din[4];
  assign n26154 = bus_din[5];
  assign n26155 = bus_din[6];
  assign n26156 = bus_din[7];
  assign n26157 = {n26156, n26155, n26154, n26153, n26152, n26151, n26150, n26149};
  assign n26158 = n26148 ? n26157 : dout_buffer;
  assign n26160 = bus_rst ? 8'b00000000 : n26158;
  assign n26166 = bus_adr == adri;
  assign n26167 = bus_wren & n26166;
  assign n26168 = n26167 ? 1'b1 : 1'b0;
  assign n26170 = din[0];
  assign n26171 = bus_adr == adri;
  assign n26172 = n26171 ? n26170 : 1'b0;
  assign n26174 = din[1];
  assign n26175 = bus_adr == adri;
  assign n26176 = n26175 ? n26174 : 1'b0;
  assign n26178 = din[2];
  assign n26179 = bus_adr == adri;
  assign n26180 = n26179 ? n26178 : 1'b0;
  assign n26182 = din[3];
  assign n26183 = bus_adr == adri;
  assign n26184 = n26183 ? n26182 : 1'b0;
  assign n26186 = din[4];
  assign n26187 = bus_adr == adri;
  assign n26188 = n26187 ? n26186 : 1'b0;
  assign n26190 = din[5];
  assign n26191 = bus_adr == adri;
  assign n26192 = n26191 ? n26190 : 1'b0;
  assign n26194 = din[6];
  assign n26195 = bus_adr == adri;
  assign n26196 = n26195 ? n26194 : 1'b0;
  assign n26198 = din[7];
  assign n26199 = bus_adr == adri;
  assign n26200 = n26199 ? n26198 : 1'b0;
  assign n26202 = {n26200, n26196, n26192, n26188, n26184, n26180, n26176, n26172};
  assign n26203 = ws_step ? n26160 : dout_buffer;
  always @(posedge clk)
    n26204 <= n26203;
  initial
    n26204 = 8'b00000000;
endmodule

module wsu_ereg_88
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26079;
  wire n26080;
  wire n26081;
  wire n26082;
  wire n26083;
  wire n26084;
  wire n26085;
  wire n26086;
  wire n26087;
  wire n26088;
  wire [7:0] n26089;
  wire [7:0] n26090;
  wire [7:0] n26092;
  wire n26098;
  wire n26099;
  wire n26100;
  wire n26102;
  wire n26103;
  wire n26104;
  wire n26106;
  wire n26107;
  wire n26108;
  wire n26110;
  wire n26111;
  wire n26112;
  wire n26114;
  wire n26115;
  wire n26116;
  wire n26118;
  wire n26119;
  wire n26120;
  wire n26122;
  wire n26123;
  wire n26124;
  wire n26126;
  wire n26127;
  wire n26128;
  wire n26130;
  wire n26131;
  wire n26132;
  wire [7:0] n26134;
  wire [7:0] n26135;
  reg [7:0] n26136;
  assign bus_dout = n26134;
  assign dout = dout_buffer;
  assign written = n26100;
  assign dout_buffer = n26136;
  assign adri = 8'b00010010;
  assign n26079 = bus_adr == adri;
  assign n26080 = bus_wren & n26079;
  assign n26081 = bus_din[0];
  assign n26082 = bus_din[1];
  assign n26083 = bus_din[2];
  assign n26084 = bus_din[3];
  assign n26085 = bus_din[4];
  assign n26086 = bus_din[5];
  assign n26087 = bus_din[6];
  assign n26088 = bus_din[7];
  assign n26089 = {n26088, n26087, n26086, n26085, n26084, n26083, n26082, n26081};
  assign n26090 = n26080 ? n26089 : dout_buffer;
  assign n26092 = bus_rst ? 8'b00000000 : n26090;
  assign n26098 = bus_adr == adri;
  assign n26099 = bus_wren & n26098;
  assign n26100 = n26099 ? 1'b1 : 1'b0;
  assign n26102 = din[0];
  assign n26103 = bus_adr == adri;
  assign n26104 = n26103 ? n26102 : 1'b0;
  assign n26106 = din[1];
  assign n26107 = bus_adr == adri;
  assign n26108 = n26107 ? n26106 : 1'b0;
  assign n26110 = din[2];
  assign n26111 = bus_adr == adri;
  assign n26112 = n26111 ? n26110 : 1'b0;
  assign n26114 = din[3];
  assign n26115 = bus_adr == adri;
  assign n26116 = n26115 ? n26114 : 1'b0;
  assign n26118 = din[4];
  assign n26119 = bus_adr == adri;
  assign n26120 = n26119 ? n26118 : 1'b0;
  assign n26122 = din[5];
  assign n26123 = bus_adr == adri;
  assign n26124 = n26123 ? n26122 : 1'b0;
  assign n26126 = din[6];
  assign n26127 = bus_adr == adri;
  assign n26128 = n26127 ? n26126 : 1'b0;
  assign n26130 = din[7];
  assign n26131 = bus_adr == adri;
  assign n26132 = n26131 ? n26130 : 1'b0;
  assign n26134 = {n26132, n26128, n26124, n26120, n26116, n26112, n26108, n26104};
  assign n26135 = ws_step ? n26092 : dout_buffer;
  always @(posedge clk)
    n26136 <= n26135;
  initial
    n26136 = 8'b00000000;
endmodule

module wsu_ereg_89
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n26011;
  wire n26012;
  wire n26013;
  wire n26014;
  wire n26015;
  wire n26016;
  wire n26017;
  wire n26018;
  wire n26019;
  wire n26020;
  wire [7:0] n26021;
  wire [7:0] n26022;
  wire [7:0] n26024;
  wire n26030;
  wire n26031;
  wire n26032;
  wire n26034;
  wire n26035;
  wire n26036;
  wire n26038;
  wire n26039;
  wire n26040;
  wire n26042;
  wire n26043;
  wire n26044;
  wire n26046;
  wire n26047;
  wire n26048;
  wire n26050;
  wire n26051;
  wire n26052;
  wire n26054;
  wire n26055;
  wire n26056;
  wire n26058;
  wire n26059;
  wire n26060;
  wire n26062;
  wire n26063;
  wire n26064;
  wire [7:0] n26066;
  wire [7:0] n26067;
  reg [7:0] n26068;
  assign bus_dout = n26066;
  assign dout = dout_buffer;
  assign written = n26032;
  assign dout_buffer = n26068;
  assign adri = 8'b00010001;
  assign n26011 = bus_adr == adri;
  assign n26012 = bus_wren & n26011;
  assign n26013 = bus_din[0];
  assign n26014 = bus_din[1];
  assign n26015 = bus_din[2];
  assign n26016 = bus_din[3];
  assign n26017 = bus_din[4];
  assign n26018 = bus_din[5];
  assign n26019 = bus_din[6];
  assign n26020 = bus_din[7];
  assign n26021 = {n26020, n26019, n26018, n26017, n26016, n26015, n26014, n26013};
  assign n26022 = n26012 ? n26021 : dout_buffer;
  assign n26024 = bus_rst ? 8'b00000000 : n26022;
  assign n26030 = bus_adr == adri;
  assign n26031 = bus_wren & n26030;
  assign n26032 = n26031 ? 1'b1 : 1'b0;
  assign n26034 = din[0];
  assign n26035 = bus_adr == adri;
  assign n26036 = n26035 ? n26034 : 1'b0;
  assign n26038 = din[1];
  assign n26039 = bus_adr == adri;
  assign n26040 = n26039 ? n26038 : 1'b0;
  assign n26042 = din[2];
  assign n26043 = bus_adr == adri;
  assign n26044 = n26043 ? n26042 : 1'b0;
  assign n26046 = din[3];
  assign n26047 = bus_adr == adri;
  assign n26048 = n26047 ? n26046 : 1'b0;
  assign n26050 = din[4];
  assign n26051 = bus_adr == adri;
  assign n26052 = n26051 ? n26050 : 1'b0;
  assign n26054 = din[5];
  assign n26055 = bus_adr == adri;
  assign n26056 = n26055 ? n26054 : 1'b0;
  assign n26058 = din[6];
  assign n26059 = bus_adr == adri;
  assign n26060 = n26059 ? n26058 : 1'b0;
  assign n26062 = din[7];
  assign n26063 = bus_adr == adri;
  assign n26064 = n26063 ? n26062 : 1'b0;
  assign n26066 = {n26064, n26060, n26056, n26052, n26048, n26044, n26040, n26036};
  assign n26067 = ws_step ? n26024 : dout_buffer;
  always @(posedge clk)
    n26068 <= n26067;
  initial
    n26068 = 8'b00000000;
endmodule

module wsu_ereg_90
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25943;
  wire n25944;
  wire n25945;
  wire n25946;
  wire n25947;
  wire n25948;
  wire n25949;
  wire n25950;
  wire n25951;
  wire n25952;
  wire [7:0] n25953;
  wire [7:0] n25954;
  wire [7:0] n25956;
  wire n25962;
  wire n25963;
  wire n25964;
  wire n25966;
  wire n25967;
  wire n25968;
  wire n25970;
  wire n25971;
  wire n25972;
  wire n25974;
  wire n25975;
  wire n25976;
  wire n25978;
  wire n25979;
  wire n25980;
  wire n25982;
  wire n25983;
  wire n25984;
  wire n25986;
  wire n25987;
  wire n25988;
  wire n25990;
  wire n25991;
  wire n25992;
  wire n25994;
  wire n25995;
  wire n25996;
  wire [7:0] n25998;
  wire [7:0] n25999;
  reg [7:0] n26000;
  assign bus_dout = n25998;
  assign dout = dout_buffer;
  assign written = n25964;
  assign dout_buffer = n26000;
  assign adri = 8'b00010000;
  assign n25943 = bus_adr == adri;
  assign n25944 = bus_wren & n25943;
  assign n25945 = bus_din[0];
  assign n25946 = bus_din[1];
  assign n25947 = bus_din[2];
  assign n25948 = bus_din[3];
  assign n25949 = bus_din[4];
  assign n25950 = bus_din[5];
  assign n25951 = bus_din[6];
  assign n25952 = bus_din[7];
  assign n25953 = {n25952, n25951, n25950, n25949, n25948, n25947, n25946, n25945};
  assign n25954 = n25944 ? n25953 : dout_buffer;
  assign n25956 = bus_rst ? 8'b00000000 : n25954;
  assign n25962 = bus_adr == adri;
  assign n25963 = bus_wren & n25962;
  assign n25964 = n25963 ? 1'b1 : 1'b0;
  assign n25966 = din[0];
  assign n25967 = bus_adr == adri;
  assign n25968 = n25967 ? n25966 : 1'b0;
  assign n25970 = din[1];
  assign n25971 = bus_adr == adri;
  assign n25972 = n25971 ? n25970 : 1'b0;
  assign n25974 = din[2];
  assign n25975 = bus_adr == adri;
  assign n25976 = n25975 ? n25974 : 1'b0;
  assign n25978 = din[3];
  assign n25979 = bus_adr == adri;
  assign n25980 = n25979 ? n25978 : 1'b0;
  assign n25982 = din[4];
  assign n25983 = bus_adr == adri;
  assign n25984 = n25983 ? n25982 : 1'b0;
  assign n25986 = din[5];
  assign n25987 = bus_adr == adri;
  assign n25988 = n25987 ? n25986 : 1'b0;
  assign n25990 = din[6];
  assign n25991 = bus_adr == adri;
  assign n25992 = n25991 ? n25990 : 1'b0;
  assign n25994 = din[7];
  assign n25995 = bus_adr == adri;
  assign n25996 = n25995 ? n25994 : 1'b0;
  assign n25998 = {n25996, n25992, n25988, n25984, n25980, n25976, n25972, n25968};
  assign n25999 = ws_step ? n25956 : dout_buffer;
  always @(posedge clk)
    n26000 <= n25999;
  initial
    n26000 = 8'b00000000;
endmodule

module wsu_ereg_91
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25875;
  wire n25876;
  wire n25877;
  wire n25878;
  wire n25879;
  wire n25880;
  wire n25881;
  wire n25882;
  wire n25883;
  wire n25884;
  wire [7:0] n25885;
  wire [7:0] n25886;
  wire [7:0] n25888;
  wire n25894;
  wire n25895;
  wire n25896;
  wire n25898;
  wire n25899;
  wire n25900;
  wire n25902;
  wire n25903;
  wire n25904;
  wire n25906;
  wire n25907;
  wire n25908;
  wire n25910;
  wire n25911;
  wire n25912;
  wire n25914;
  wire n25915;
  wire n25916;
  wire n25918;
  wire n25919;
  wire n25920;
  wire n25922;
  wire n25923;
  wire n25924;
  wire n25926;
  wire n25927;
  wire n25928;
  wire [7:0] n25930;
  wire [7:0] n25931;
  reg [7:0] n25932;
  assign bus_dout = n25930;
  assign dout = dout_buffer;
  assign written = n25896;
  assign dout_buffer = n25932;
  assign adri = 8'b00001111;
  assign n25875 = bus_adr == adri;
  assign n25876 = bus_wren & n25875;
  assign n25877 = bus_din[0];
  assign n25878 = bus_din[1];
  assign n25879 = bus_din[2];
  assign n25880 = bus_din[3];
  assign n25881 = bus_din[4];
  assign n25882 = bus_din[5];
  assign n25883 = bus_din[6];
  assign n25884 = bus_din[7];
  assign n25885 = {n25884, n25883, n25882, n25881, n25880, n25879, n25878, n25877};
  assign n25886 = n25876 ? n25885 : dout_buffer;
  assign n25888 = bus_rst ? 8'b00000000 : n25886;
  assign n25894 = bus_adr == adri;
  assign n25895 = bus_wren & n25894;
  assign n25896 = n25895 ? 1'b1 : 1'b0;
  assign n25898 = din[0];
  assign n25899 = bus_adr == adri;
  assign n25900 = n25899 ? n25898 : 1'b0;
  assign n25902 = din[1];
  assign n25903 = bus_adr == adri;
  assign n25904 = n25903 ? n25902 : 1'b0;
  assign n25906 = din[2];
  assign n25907 = bus_adr == adri;
  assign n25908 = n25907 ? n25906 : 1'b0;
  assign n25910 = din[3];
  assign n25911 = bus_adr == adri;
  assign n25912 = n25911 ? n25910 : 1'b0;
  assign n25914 = din[4];
  assign n25915 = bus_adr == adri;
  assign n25916 = n25915 ? n25914 : 1'b0;
  assign n25918 = din[5];
  assign n25919 = bus_adr == adri;
  assign n25920 = n25919 ? n25918 : 1'b0;
  assign n25922 = din[6];
  assign n25923 = bus_adr == adri;
  assign n25924 = n25923 ? n25922 : 1'b0;
  assign n25926 = din[7];
  assign n25927 = bus_adr == adri;
  assign n25928 = n25927 ? n25926 : 1'b0;
  assign n25930 = {n25928, n25924, n25920, n25916, n25912, n25908, n25904, n25900};
  assign n25931 = ws_step ? n25888 : dout_buffer;
  always @(posedge clk)
    n25932 <= n25931;
  initial
    n25932 = 8'b00000000;
endmodule

module wsu_ereg_92
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25807;
  wire n25808;
  wire n25809;
  wire n25810;
  wire n25811;
  wire n25812;
  wire n25813;
  wire n25814;
  wire n25815;
  wire n25816;
  wire [7:0] n25817;
  wire [7:0] n25818;
  wire [7:0] n25820;
  wire n25826;
  wire n25827;
  wire n25828;
  wire n25830;
  wire n25831;
  wire n25832;
  wire n25834;
  wire n25835;
  wire n25836;
  wire n25838;
  wire n25839;
  wire n25840;
  wire n25842;
  wire n25843;
  wire n25844;
  wire n25846;
  wire n25847;
  wire n25848;
  wire n25850;
  wire n25851;
  wire n25852;
  wire n25854;
  wire n25855;
  wire n25856;
  wire n25858;
  wire n25859;
  wire n25860;
  wire [7:0] n25862;
  wire [7:0] n25863;
  reg [7:0] n25864;
  assign bus_dout = n25862;
  assign dout = dout_buffer;
  assign written = n25828;
  assign dout_buffer = n25864;
  assign adri = 8'b00001110;
  assign n25807 = bus_adr == adri;
  assign n25808 = bus_wren & n25807;
  assign n25809 = bus_din[0];
  assign n25810 = bus_din[1];
  assign n25811 = bus_din[2];
  assign n25812 = bus_din[3];
  assign n25813 = bus_din[4];
  assign n25814 = bus_din[5];
  assign n25815 = bus_din[6];
  assign n25816 = bus_din[7];
  assign n25817 = {n25816, n25815, n25814, n25813, n25812, n25811, n25810, n25809};
  assign n25818 = n25808 ? n25817 : dout_buffer;
  assign n25820 = bus_rst ? 8'b00000000 : n25818;
  assign n25826 = bus_adr == adri;
  assign n25827 = bus_wren & n25826;
  assign n25828 = n25827 ? 1'b1 : 1'b0;
  assign n25830 = din[0];
  assign n25831 = bus_adr == adri;
  assign n25832 = n25831 ? n25830 : 1'b0;
  assign n25834 = din[1];
  assign n25835 = bus_adr == adri;
  assign n25836 = n25835 ? n25834 : 1'b0;
  assign n25838 = din[2];
  assign n25839 = bus_adr == adri;
  assign n25840 = n25839 ? n25838 : 1'b0;
  assign n25842 = din[3];
  assign n25843 = bus_adr == adri;
  assign n25844 = n25843 ? n25842 : 1'b0;
  assign n25846 = din[4];
  assign n25847 = bus_adr == adri;
  assign n25848 = n25847 ? n25846 : 1'b0;
  assign n25850 = din[5];
  assign n25851 = bus_adr == adri;
  assign n25852 = n25851 ? n25850 : 1'b0;
  assign n25854 = din[6];
  assign n25855 = bus_adr == adri;
  assign n25856 = n25855 ? n25854 : 1'b0;
  assign n25858 = din[7];
  assign n25859 = bus_adr == adri;
  assign n25860 = n25859 ? n25858 : 1'b0;
  assign n25862 = {n25860, n25856, n25852, n25848, n25844, n25840, n25836, n25832};
  assign n25863 = ws_step ? n25820 : dout_buffer;
  always @(posedge clk)
    n25864 <= n25863;
  initial
    n25864 = 8'b00000000;
endmodule

module wsu_ereg_93
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25739;
  wire n25740;
  wire n25741;
  wire n25742;
  wire n25743;
  wire n25744;
  wire n25745;
  wire n25746;
  wire n25747;
  wire n25748;
  wire [7:0] n25749;
  wire [7:0] n25750;
  wire [7:0] n25752;
  wire n25758;
  wire n25759;
  wire n25760;
  wire n25762;
  wire n25763;
  wire n25764;
  wire n25766;
  wire n25767;
  wire n25768;
  wire n25770;
  wire n25771;
  wire n25772;
  wire n25774;
  wire n25775;
  wire n25776;
  wire n25778;
  wire n25779;
  wire n25780;
  wire n25782;
  wire n25783;
  wire n25784;
  wire n25786;
  wire n25787;
  wire n25788;
  wire n25790;
  wire n25791;
  wire n25792;
  wire [7:0] n25794;
  wire [7:0] n25795;
  reg [7:0] n25796;
  assign bus_dout = n25794;
  assign dout = dout_buffer;
  assign written = n25760;
  assign dout_buffer = n25796;
  assign adri = 8'b00001101;
  assign n25739 = bus_adr == adri;
  assign n25740 = bus_wren & n25739;
  assign n25741 = bus_din[0];
  assign n25742 = bus_din[1];
  assign n25743 = bus_din[2];
  assign n25744 = bus_din[3];
  assign n25745 = bus_din[4];
  assign n25746 = bus_din[5];
  assign n25747 = bus_din[6];
  assign n25748 = bus_din[7];
  assign n25749 = {n25748, n25747, n25746, n25745, n25744, n25743, n25742, n25741};
  assign n25750 = n25740 ? n25749 : dout_buffer;
  assign n25752 = bus_rst ? 8'b00000000 : n25750;
  assign n25758 = bus_adr == adri;
  assign n25759 = bus_wren & n25758;
  assign n25760 = n25759 ? 1'b1 : 1'b0;
  assign n25762 = din[0];
  assign n25763 = bus_adr == adri;
  assign n25764 = n25763 ? n25762 : 1'b0;
  assign n25766 = din[1];
  assign n25767 = bus_adr == adri;
  assign n25768 = n25767 ? n25766 : 1'b0;
  assign n25770 = din[2];
  assign n25771 = bus_adr == adri;
  assign n25772 = n25771 ? n25770 : 1'b0;
  assign n25774 = din[3];
  assign n25775 = bus_adr == adri;
  assign n25776 = n25775 ? n25774 : 1'b0;
  assign n25778 = din[4];
  assign n25779 = bus_adr == adri;
  assign n25780 = n25779 ? n25778 : 1'b0;
  assign n25782 = din[5];
  assign n25783 = bus_adr == adri;
  assign n25784 = n25783 ? n25782 : 1'b0;
  assign n25786 = din[6];
  assign n25787 = bus_adr == adri;
  assign n25788 = n25787 ? n25786 : 1'b0;
  assign n25790 = din[7];
  assign n25791 = bus_adr == adri;
  assign n25792 = n25791 ? n25790 : 1'b0;
  assign n25794 = {n25792, n25788, n25784, n25780, n25776, n25772, n25768, n25764};
  assign n25795 = ws_step ? n25752 : dout_buffer;
  always @(posedge clk)
    n25796 <= n25795;
  initial
    n25796 = 8'b00000000;
endmodule

module wsu_ereg_94
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25671;
  wire n25672;
  wire n25673;
  wire n25674;
  wire n25675;
  wire n25676;
  wire n25677;
  wire n25678;
  wire n25679;
  wire n25680;
  wire [7:0] n25681;
  wire [7:0] n25682;
  wire [7:0] n25684;
  wire n25690;
  wire n25691;
  wire n25692;
  wire n25694;
  wire n25695;
  wire n25696;
  wire n25698;
  wire n25699;
  wire n25700;
  wire n25702;
  wire n25703;
  wire n25704;
  wire n25706;
  wire n25707;
  wire n25708;
  wire n25710;
  wire n25711;
  wire n25712;
  wire n25714;
  wire n25715;
  wire n25716;
  wire n25718;
  wire n25719;
  wire n25720;
  wire n25722;
  wire n25723;
  wire n25724;
  wire [7:0] n25726;
  wire [7:0] n25727;
  reg [7:0] n25728;
  assign bus_dout = n25726;
  assign dout = dout_buffer;
  assign written = n25692;
  assign dout_buffer = n25728;
  assign adri = 8'b00001100;
  assign n25671 = bus_adr == adri;
  assign n25672 = bus_wren & n25671;
  assign n25673 = bus_din[0];
  assign n25674 = bus_din[1];
  assign n25675 = bus_din[2];
  assign n25676 = bus_din[3];
  assign n25677 = bus_din[4];
  assign n25678 = bus_din[5];
  assign n25679 = bus_din[6];
  assign n25680 = bus_din[7];
  assign n25681 = {n25680, n25679, n25678, n25677, n25676, n25675, n25674, n25673};
  assign n25682 = n25672 ? n25681 : dout_buffer;
  assign n25684 = bus_rst ? 8'b00000000 : n25682;
  assign n25690 = bus_adr == adri;
  assign n25691 = bus_wren & n25690;
  assign n25692 = n25691 ? 1'b1 : 1'b0;
  assign n25694 = din[0];
  assign n25695 = bus_adr == adri;
  assign n25696 = n25695 ? n25694 : 1'b0;
  assign n25698 = din[1];
  assign n25699 = bus_adr == adri;
  assign n25700 = n25699 ? n25698 : 1'b0;
  assign n25702 = din[2];
  assign n25703 = bus_adr == adri;
  assign n25704 = n25703 ? n25702 : 1'b0;
  assign n25706 = din[3];
  assign n25707 = bus_adr == adri;
  assign n25708 = n25707 ? n25706 : 1'b0;
  assign n25710 = din[4];
  assign n25711 = bus_adr == adri;
  assign n25712 = n25711 ? n25710 : 1'b0;
  assign n25714 = din[5];
  assign n25715 = bus_adr == adri;
  assign n25716 = n25715 ? n25714 : 1'b0;
  assign n25718 = din[6];
  assign n25719 = bus_adr == adri;
  assign n25720 = n25719 ? n25718 : 1'b0;
  assign n25722 = din[7];
  assign n25723 = bus_adr == adri;
  assign n25724 = n25723 ? n25722 : 1'b0;
  assign n25726 = {n25724, n25720, n25716, n25712, n25708, n25704, n25700, n25696};
  assign n25727 = ws_step ? n25684 : dout_buffer;
  always @(posedge clk)
    n25728 <= n25727;
  initial
    n25728 = 8'b00000000;
endmodule

module wsu_ereg_95
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25603;
  wire n25604;
  wire n25605;
  wire n25606;
  wire n25607;
  wire n25608;
  wire n25609;
  wire n25610;
  wire n25611;
  wire n25612;
  wire [7:0] n25613;
  wire [7:0] n25614;
  wire [7:0] n25616;
  wire n25622;
  wire n25623;
  wire n25624;
  wire n25626;
  wire n25627;
  wire n25628;
  wire n25630;
  wire n25631;
  wire n25632;
  wire n25634;
  wire n25635;
  wire n25636;
  wire n25638;
  wire n25639;
  wire n25640;
  wire n25642;
  wire n25643;
  wire n25644;
  wire n25646;
  wire n25647;
  wire n25648;
  wire n25650;
  wire n25651;
  wire n25652;
  wire n25654;
  wire n25655;
  wire n25656;
  wire [7:0] n25658;
  wire [7:0] n25659;
  reg [7:0] n25660;
  assign bus_dout = n25658;
  assign dout = dout_buffer;
  assign written = n25624;
  assign dout_buffer = n25660;
  assign adri = 8'b00001011;
  assign n25603 = bus_adr == adri;
  assign n25604 = bus_wren & n25603;
  assign n25605 = bus_din[0];
  assign n25606 = bus_din[1];
  assign n25607 = bus_din[2];
  assign n25608 = bus_din[3];
  assign n25609 = bus_din[4];
  assign n25610 = bus_din[5];
  assign n25611 = bus_din[6];
  assign n25612 = bus_din[7];
  assign n25613 = {n25612, n25611, n25610, n25609, n25608, n25607, n25606, n25605};
  assign n25614 = n25604 ? n25613 : dout_buffer;
  assign n25616 = bus_rst ? 8'b00000000 : n25614;
  assign n25622 = bus_adr == adri;
  assign n25623 = bus_wren & n25622;
  assign n25624 = n25623 ? 1'b1 : 1'b0;
  assign n25626 = din[0];
  assign n25627 = bus_adr == adri;
  assign n25628 = n25627 ? n25626 : 1'b0;
  assign n25630 = din[1];
  assign n25631 = bus_adr == adri;
  assign n25632 = n25631 ? n25630 : 1'b0;
  assign n25634 = din[2];
  assign n25635 = bus_adr == adri;
  assign n25636 = n25635 ? n25634 : 1'b0;
  assign n25638 = din[3];
  assign n25639 = bus_adr == adri;
  assign n25640 = n25639 ? n25638 : 1'b0;
  assign n25642 = din[4];
  assign n25643 = bus_adr == adri;
  assign n25644 = n25643 ? n25642 : 1'b0;
  assign n25646 = din[5];
  assign n25647 = bus_adr == adri;
  assign n25648 = n25647 ? n25646 : 1'b0;
  assign n25650 = din[6];
  assign n25651 = bus_adr == adri;
  assign n25652 = n25651 ? n25650 : 1'b0;
  assign n25654 = din[7];
  assign n25655 = bus_adr == adri;
  assign n25656 = n25655 ? n25654 : 1'b0;
  assign n25658 = {n25656, n25652, n25648, n25644, n25640, n25636, n25632, n25628};
  assign n25659 = ws_step ? n25616 : dout_buffer;
  always @(posedge clk)
    n25660 <= n25659;
  initial
    n25660 = 8'b00000000;
endmodule

module wsu_ereg_96
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25535;
  wire n25536;
  wire n25537;
  wire n25538;
  wire n25539;
  wire n25540;
  wire n25541;
  wire n25542;
  wire n25543;
  wire n25544;
  wire [7:0] n25545;
  wire [7:0] n25546;
  wire [7:0] n25548;
  wire n25554;
  wire n25555;
  wire n25556;
  wire n25558;
  wire n25559;
  wire n25560;
  wire n25562;
  wire n25563;
  wire n25564;
  wire n25566;
  wire n25567;
  wire n25568;
  wire n25570;
  wire n25571;
  wire n25572;
  wire n25574;
  wire n25575;
  wire n25576;
  wire n25578;
  wire n25579;
  wire n25580;
  wire n25582;
  wire n25583;
  wire n25584;
  wire n25586;
  wire n25587;
  wire n25588;
  wire [7:0] n25590;
  wire [7:0] n25591;
  reg [7:0] n25592;
  assign bus_dout = n25590;
  assign dout = dout_buffer;
  assign written = n25556;
  assign dout_buffer = n25592;
  assign adri = 8'b00001010;
  assign n25535 = bus_adr == adri;
  assign n25536 = bus_wren & n25535;
  assign n25537 = bus_din[0];
  assign n25538 = bus_din[1];
  assign n25539 = bus_din[2];
  assign n25540 = bus_din[3];
  assign n25541 = bus_din[4];
  assign n25542 = bus_din[5];
  assign n25543 = bus_din[6];
  assign n25544 = bus_din[7];
  assign n25545 = {n25544, n25543, n25542, n25541, n25540, n25539, n25538, n25537};
  assign n25546 = n25536 ? n25545 : dout_buffer;
  assign n25548 = bus_rst ? 8'b00000000 : n25546;
  assign n25554 = bus_adr == adri;
  assign n25555 = bus_wren & n25554;
  assign n25556 = n25555 ? 1'b1 : 1'b0;
  assign n25558 = din[0];
  assign n25559 = bus_adr == adri;
  assign n25560 = n25559 ? n25558 : 1'b0;
  assign n25562 = din[1];
  assign n25563 = bus_adr == adri;
  assign n25564 = n25563 ? n25562 : 1'b0;
  assign n25566 = din[2];
  assign n25567 = bus_adr == adri;
  assign n25568 = n25567 ? n25566 : 1'b0;
  assign n25570 = din[3];
  assign n25571 = bus_adr == adri;
  assign n25572 = n25571 ? n25570 : 1'b0;
  assign n25574 = din[4];
  assign n25575 = bus_adr == adri;
  assign n25576 = n25575 ? n25574 : 1'b0;
  assign n25578 = din[5];
  assign n25579 = bus_adr == adri;
  assign n25580 = n25579 ? n25578 : 1'b0;
  assign n25582 = din[6];
  assign n25583 = bus_adr == adri;
  assign n25584 = n25583 ? n25582 : 1'b0;
  assign n25586 = din[7];
  assign n25587 = bus_adr == adri;
  assign n25588 = n25587 ? n25586 : 1'b0;
  assign n25590 = {n25588, n25584, n25580, n25576, n25572, n25568, n25564, n25560};
  assign n25591 = ws_step ? n25548 : dout_buffer;
  always @(posedge clk)
    n25592 <= n25591;
  initial
    n25592 = 8'b00000000;
endmodule

module wsu_ereg_97
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25467;
  wire n25468;
  wire n25469;
  wire n25470;
  wire n25471;
  wire n25472;
  wire n25473;
  wire n25474;
  wire n25475;
  wire n25476;
  wire [7:0] n25477;
  wire [7:0] n25478;
  wire [7:0] n25480;
  wire n25486;
  wire n25487;
  wire n25488;
  wire n25490;
  wire n25491;
  wire n25492;
  wire n25494;
  wire n25495;
  wire n25496;
  wire n25498;
  wire n25499;
  wire n25500;
  wire n25502;
  wire n25503;
  wire n25504;
  wire n25506;
  wire n25507;
  wire n25508;
  wire n25510;
  wire n25511;
  wire n25512;
  wire n25514;
  wire n25515;
  wire n25516;
  wire n25518;
  wire n25519;
  wire n25520;
  wire [7:0] n25522;
  wire [7:0] n25523;
  reg [7:0] n25524;
  assign bus_dout = n25522;
  assign dout = dout_buffer;
  assign written = n25488;
  assign dout_buffer = n25524;
  assign adri = 8'b00001001;
  assign n25467 = bus_adr == adri;
  assign n25468 = bus_wren & n25467;
  assign n25469 = bus_din[0];
  assign n25470 = bus_din[1];
  assign n25471 = bus_din[2];
  assign n25472 = bus_din[3];
  assign n25473 = bus_din[4];
  assign n25474 = bus_din[5];
  assign n25475 = bus_din[6];
  assign n25476 = bus_din[7];
  assign n25477 = {n25476, n25475, n25474, n25473, n25472, n25471, n25470, n25469};
  assign n25478 = n25468 ? n25477 : dout_buffer;
  assign n25480 = bus_rst ? 8'b00000000 : n25478;
  assign n25486 = bus_adr == adri;
  assign n25487 = bus_wren & n25486;
  assign n25488 = n25487 ? 1'b1 : 1'b0;
  assign n25490 = din[0];
  assign n25491 = bus_adr == adri;
  assign n25492 = n25491 ? n25490 : 1'b0;
  assign n25494 = din[1];
  assign n25495 = bus_adr == adri;
  assign n25496 = n25495 ? n25494 : 1'b0;
  assign n25498 = din[2];
  assign n25499 = bus_adr == adri;
  assign n25500 = n25499 ? n25498 : 1'b0;
  assign n25502 = din[3];
  assign n25503 = bus_adr == adri;
  assign n25504 = n25503 ? n25502 : 1'b0;
  assign n25506 = din[4];
  assign n25507 = bus_adr == adri;
  assign n25508 = n25507 ? n25506 : 1'b0;
  assign n25510 = din[5];
  assign n25511 = bus_adr == adri;
  assign n25512 = n25511 ? n25510 : 1'b0;
  assign n25514 = din[6];
  assign n25515 = bus_adr == adri;
  assign n25516 = n25515 ? n25514 : 1'b0;
  assign n25518 = din[7];
  assign n25519 = bus_adr == adri;
  assign n25520 = n25519 ? n25518 : 1'b0;
  assign n25522 = {n25520, n25516, n25512, n25508, n25504, n25500, n25496, n25492};
  assign n25523 = ws_step ? n25480 : dout_buffer;
  always @(posedge clk)
    n25524 <= n25523;
  initial
    n25524 = 8'b00000000;
endmodule

module wsu_ereg_98
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25399;
  wire n25400;
  wire n25401;
  wire n25402;
  wire n25403;
  wire n25404;
  wire n25405;
  wire n25406;
  wire n25407;
  wire n25408;
  wire [7:0] n25409;
  wire [7:0] n25410;
  wire [7:0] n25412;
  wire n25418;
  wire n25419;
  wire n25420;
  wire n25422;
  wire n25423;
  wire n25424;
  wire n25426;
  wire n25427;
  wire n25428;
  wire n25430;
  wire n25431;
  wire n25432;
  wire n25434;
  wire n25435;
  wire n25436;
  wire n25438;
  wire n25439;
  wire n25440;
  wire n25442;
  wire n25443;
  wire n25444;
  wire n25446;
  wire n25447;
  wire n25448;
  wire n25450;
  wire n25451;
  wire n25452;
  wire [7:0] n25454;
  wire [7:0] n25455;
  reg [7:0] n25456;
  assign bus_dout = n25454;
  assign dout = dout_buffer;
  assign written = n25420;
  assign dout_buffer = n25456;
  assign adri = 8'b00001000;
  assign n25399 = bus_adr == adri;
  assign n25400 = bus_wren & n25399;
  assign n25401 = bus_din[0];
  assign n25402 = bus_din[1];
  assign n25403 = bus_din[2];
  assign n25404 = bus_din[3];
  assign n25405 = bus_din[4];
  assign n25406 = bus_din[5];
  assign n25407 = bus_din[6];
  assign n25408 = bus_din[7];
  assign n25409 = {n25408, n25407, n25406, n25405, n25404, n25403, n25402, n25401};
  assign n25410 = n25400 ? n25409 : dout_buffer;
  assign n25412 = bus_rst ? 8'b00000000 : n25410;
  assign n25418 = bus_adr == adri;
  assign n25419 = bus_wren & n25418;
  assign n25420 = n25419 ? 1'b1 : 1'b0;
  assign n25422 = din[0];
  assign n25423 = bus_adr == adri;
  assign n25424 = n25423 ? n25422 : 1'b0;
  assign n25426 = din[1];
  assign n25427 = bus_adr == adri;
  assign n25428 = n25427 ? n25426 : 1'b0;
  assign n25430 = din[2];
  assign n25431 = bus_adr == adri;
  assign n25432 = n25431 ? n25430 : 1'b0;
  assign n25434 = din[3];
  assign n25435 = bus_adr == adri;
  assign n25436 = n25435 ? n25434 : 1'b0;
  assign n25438 = din[4];
  assign n25439 = bus_adr == adri;
  assign n25440 = n25439 ? n25438 : 1'b0;
  assign n25442 = din[5];
  assign n25443 = bus_adr == adri;
  assign n25444 = n25443 ? n25442 : 1'b0;
  assign n25446 = din[6];
  assign n25447 = bus_adr == adri;
  assign n25448 = n25447 ? n25446 : 1'b0;
  assign n25450 = din[7];
  assign n25451 = bus_adr == adri;
  assign n25452 = n25451 ? n25450 : 1'b0;
  assign n25454 = {n25452, n25448, n25444, n25440, n25436, n25432, n25428, n25424};
  assign n25455 = ws_step ? n25412 : dout_buffer;
  always @(posedge clk)
    n25456 <= n25455;
  initial
    n25456 = 8'b00000000;
endmodule

module wsu_ereg_99
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25331;
  wire n25332;
  wire n25333;
  wire n25334;
  wire n25335;
  wire n25336;
  wire n25337;
  wire n25338;
  wire n25339;
  wire n25340;
  wire [7:0] n25341;
  wire [7:0] n25342;
  wire [7:0] n25344;
  wire n25350;
  wire n25351;
  wire n25352;
  wire n25354;
  wire n25355;
  wire n25356;
  wire n25358;
  wire n25359;
  wire n25360;
  wire n25362;
  wire n25363;
  wire n25364;
  wire n25366;
  wire n25367;
  wire n25368;
  wire n25370;
  wire n25371;
  wire n25372;
  wire n25374;
  wire n25375;
  wire n25376;
  wire n25378;
  wire n25379;
  wire n25380;
  wire n25382;
  wire n25383;
  wire n25384;
  wire [7:0] n25386;
  wire [7:0] n25387;
  reg [7:0] n25388;
  assign bus_dout = n25386;
  assign dout = dout_buffer;
  assign written = n25352;
  assign dout_buffer = n25388;
  assign adri = 8'b00000111;
  assign n25331 = bus_adr == adri;
  assign n25332 = bus_wren & n25331;
  assign n25333 = bus_din[0];
  assign n25334 = bus_din[1];
  assign n25335 = bus_din[2];
  assign n25336 = bus_din[3];
  assign n25337 = bus_din[4];
  assign n25338 = bus_din[5];
  assign n25339 = bus_din[6];
  assign n25340 = bus_din[7];
  assign n25341 = {n25340, n25339, n25338, n25337, n25336, n25335, n25334, n25333};
  assign n25342 = n25332 ? n25341 : dout_buffer;
  assign n25344 = bus_rst ? 8'b00000000 : n25342;
  assign n25350 = bus_adr == adri;
  assign n25351 = bus_wren & n25350;
  assign n25352 = n25351 ? 1'b1 : 1'b0;
  assign n25354 = din[0];
  assign n25355 = bus_adr == adri;
  assign n25356 = n25355 ? n25354 : 1'b0;
  assign n25358 = din[1];
  assign n25359 = bus_adr == adri;
  assign n25360 = n25359 ? n25358 : 1'b0;
  assign n25362 = din[2];
  assign n25363 = bus_adr == adri;
  assign n25364 = n25363 ? n25362 : 1'b0;
  assign n25366 = din[3];
  assign n25367 = bus_adr == adri;
  assign n25368 = n25367 ? n25366 : 1'b0;
  assign n25370 = din[4];
  assign n25371 = bus_adr == adri;
  assign n25372 = n25371 ? n25370 : 1'b0;
  assign n25374 = din[5];
  assign n25375 = bus_adr == adri;
  assign n25376 = n25375 ? n25374 : 1'b0;
  assign n25378 = din[6];
  assign n25379 = bus_adr == adri;
  assign n25380 = n25379 ? n25378 : 1'b0;
  assign n25382 = din[7];
  assign n25383 = bus_adr == adri;
  assign n25384 = n25383 ? n25382 : 1'b0;
  assign n25386 = {n25384, n25380, n25376, n25372, n25368, n25364, n25360, n25356};
  assign n25387 = ws_step ? n25344 : dout_buffer;
  always @(posedge clk)
    n25388 <= n25387;
  initial
    n25388 = 8'b00000000;
endmodule

module wsu_ereg_100
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25263;
  wire n25264;
  wire n25265;
  wire n25266;
  wire n25267;
  wire n25268;
  wire n25269;
  wire n25270;
  wire n25271;
  wire n25272;
  wire [7:0] n25273;
  wire [7:0] n25274;
  wire [7:0] n25276;
  wire n25282;
  wire n25283;
  wire n25284;
  wire n25286;
  wire n25287;
  wire n25288;
  wire n25290;
  wire n25291;
  wire n25292;
  wire n25294;
  wire n25295;
  wire n25296;
  wire n25298;
  wire n25299;
  wire n25300;
  wire n25302;
  wire n25303;
  wire n25304;
  wire n25306;
  wire n25307;
  wire n25308;
  wire n25310;
  wire n25311;
  wire n25312;
  wire n25314;
  wire n25315;
  wire n25316;
  wire [7:0] n25318;
  wire [7:0] n25319;
  reg [7:0] n25320;
  assign bus_dout = n25318;
  assign dout = dout_buffer;
  assign written = n25284;
  assign dout_buffer = n25320;
  assign adri = 8'b00000110;
  assign n25263 = bus_adr == adri;
  assign n25264 = bus_wren & n25263;
  assign n25265 = bus_din[0];
  assign n25266 = bus_din[1];
  assign n25267 = bus_din[2];
  assign n25268 = bus_din[3];
  assign n25269 = bus_din[4];
  assign n25270 = bus_din[5];
  assign n25271 = bus_din[6];
  assign n25272 = bus_din[7];
  assign n25273 = {n25272, n25271, n25270, n25269, n25268, n25267, n25266, n25265};
  assign n25274 = n25264 ? n25273 : dout_buffer;
  assign n25276 = bus_rst ? 8'b00000000 : n25274;
  assign n25282 = bus_adr == adri;
  assign n25283 = bus_wren & n25282;
  assign n25284 = n25283 ? 1'b1 : 1'b0;
  assign n25286 = din[0];
  assign n25287 = bus_adr == adri;
  assign n25288 = n25287 ? n25286 : 1'b0;
  assign n25290 = din[1];
  assign n25291 = bus_adr == adri;
  assign n25292 = n25291 ? n25290 : 1'b0;
  assign n25294 = din[2];
  assign n25295 = bus_adr == adri;
  assign n25296 = n25295 ? n25294 : 1'b0;
  assign n25298 = din[3];
  assign n25299 = bus_adr == adri;
  assign n25300 = n25299 ? n25298 : 1'b0;
  assign n25302 = din[4];
  assign n25303 = bus_adr == adri;
  assign n25304 = n25303 ? n25302 : 1'b0;
  assign n25306 = din[5];
  assign n25307 = bus_adr == adri;
  assign n25308 = n25307 ? n25306 : 1'b0;
  assign n25310 = din[6];
  assign n25311 = bus_adr == adri;
  assign n25312 = n25311 ? n25310 : 1'b0;
  assign n25314 = din[7];
  assign n25315 = bus_adr == adri;
  assign n25316 = n25315 ? n25314 : 1'b0;
  assign n25318 = {n25316, n25312, n25308, n25304, n25300, n25296, n25292, n25288};
  assign n25319 = ws_step ? n25276 : dout_buffer;
  always @(posedge clk)
    n25320 <= n25319;
  initial
    n25320 = 8'b00000000;
endmodule

module wsu_ereg_101
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25195;
  wire n25196;
  wire n25197;
  wire n25198;
  wire n25199;
  wire n25200;
  wire n25201;
  wire n25202;
  wire n25203;
  wire n25204;
  wire [7:0] n25205;
  wire [7:0] n25206;
  wire [7:0] n25208;
  wire n25214;
  wire n25215;
  wire n25216;
  wire n25218;
  wire n25219;
  wire n25220;
  wire n25222;
  wire n25223;
  wire n25224;
  wire n25226;
  wire n25227;
  wire n25228;
  wire n25230;
  wire n25231;
  wire n25232;
  wire n25234;
  wire n25235;
  wire n25236;
  wire n25238;
  wire n25239;
  wire n25240;
  wire n25242;
  wire n25243;
  wire n25244;
  wire n25246;
  wire n25247;
  wire n25248;
  wire [7:0] n25250;
  wire [7:0] n25251;
  reg [7:0] n25252;
  assign bus_dout = n25250;
  assign dout = dout_buffer;
  assign written = n25216;
  assign dout_buffer = n25252;
  assign adri = 8'b00000101;
  assign n25195 = bus_adr == adri;
  assign n25196 = bus_wren & n25195;
  assign n25197 = bus_din[0];
  assign n25198 = bus_din[1];
  assign n25199 = bus_din[2];
  assign n25200 = bus_din[3];
  assign n25201 = bus_din[4];
  assign n25202 = bus_din[5];
  assign n25203 = bus_din[6];
  assign n25204 = bus_din[7];
  assign n25205 = {n25204, n25203, n25202, n25201, n25200, n25199, n25198, n25197};
  assign n25206 = n25196 ? n25205 : dout_buffer;
  assign n25208 = bus_rst ? 8'b00000000 : n25206;
  assign n25214 = bus_adr == adri;
  assign n25215 = bus_wren & n25214;
  assign n25216 = n25215 ? 1'b1 : 1'b0;
  assign n25218 = din[0];
  assign n25219 = bus_adr == adri;
  assign n25220 = n25219 ? n25218 : 1'b0;
  assign n25222 = din[1];
  assign n25223 = bus_adr == adri;
  assign n25224 = n25223 ? n25222 : 1'b0;
  assign n25226 = din[2];
  assign n25227 = bus_adr == adri;
  assign n25228 = n25227 ? n25226 : 1'b0;
  assign n25230 = din[3];
  assign n25231 = bus_adr == adri;
  assign n25232 = n25231 ? n25230 : 1'b0;
  assign n25234 = din[4];
  assign n25235 = bus_adr == adri;
  assign n25236 = n25235 ? n25234 : 1'b0;
  assign n25238 = din[5];
  assign n25239 = bus_adr == adri;
  assign n25240 = n25239 ? n25238 : 1'b0;
  assign n25242 = din[6];
  assign n25243 = bus_adr == adri;
  assign n25244 = n25243 ? n25242 : 1'b0;
  assign n25246 = din[7];
  assign n25247 = bus_adr == adri;
  assign n25248 = n25247 ? n25246 : 1'b0;
  assign n25250 = {n25248, n25244, n25240, n25236, n25232, n25228, n25224, n25220};
  assign n25251 = ws_step ? n25208 : dout_buffer;
  always @(posedge clk)
    n25252 <= n25251;
  initial
    n25252 = 8'b00000000;
endmodule

module wsu_ereg_102
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25127;
  wire n25128;
  wire n25129;
  wire n25130;
  wire n25131;
  wire n25132;
  wire n25133;
  wire n25134;
  wire n25135;
  wire n25136;
  wire [7:0] n25137;
  wire [7:0] n25138;
  wire [7:0] n25140;
  wire n25146;
  wire n25147;
  wire n25148;
  wire n25150;
  wire n25151;
  wire n25152;
  wire n25154;
  wire n25155;
  wire n25156;
  wire n25158;
  wire n25159;
  wire n25160;
  wire n25162;
  wire n25163;
  wire n25164;
  wire n25166;
  wire n25167;
  wire n25168;
  wire n25170;
  wire n25171;
  wire n25172;
  wire n25174;
  wire n25175;
  wire n25176;
  wire n25178;
  wire n25179;
  wire n25180;
  wire [7:0] n25182;
  wire [7:0] n25183;
  reg [7:0] n25184;
  assign bus_dout = n25182;
  assign dout = dout_buffer;
  assign written = n25148;
  assign dout_buffer = n25184;
  assign adri = 8'b00000100;
  assign n25127 = bus_adr == adri;
  assign n25128 = bus_wren & n25127;
  assign n25129 = bus_din[0];
  assign n25130 = bus_din[1];
  assign n25131 = bus_din[2];
  assign n25132 = bus_din[3];
  assign n25133 = bus_din[4];
  assign n25134 = bus_din[5];
  assign n25135 = bus_din[6];
  assign n25136 = bus_din[7];
  assign n25137 = {n25136, n25135, n25134, n25133, n25132, n25131, n25130, n25129};
  assign n25138 = n25128 ? n25137 : dout_buffer;
  assign n25140 = bus_rst ? 8'b00000000 : n25138;
  assign n25146 = bus_adr == adri;
  assign n25147 = bus_wren & n25146;
  assign n25148 = n25147 ? 1'b1 : 1'b0;
  assign n25150 = din[0];
  assign n25151 = bus_adr == adri;
  assign n25152 = n25151 ? n25150 : 1'b0;
  assign n25154 = din[1];
  assign n25155 = bus_adr == adri;
  assign n25156 = n25155 ? n25154 : 1'b0;
  assign n25158 = din[2];
  assign n25159 = bus_adr == adri;
  assign n25160 = n25159 ? n25158 : 1'b0;
  assign n25162 = din[3];
  assign n25163 = bus_adr == adri;
  assign n25164 = n25163 ? n25162 : 1'b0;
  assign n25166 = din[4];
  assign n25167 = bus_adr == adri;
  assign n25168 = n25167 ? n25166 : 1'b0;
  assign n25170 = din[5];
  assign n25171 = bus_adr == adri;
  assign n25172 = n25171 ? n25170 : 1'b0;
  assign n25174 = din[6];
  assign n25175 = bus_adr == adri;
  assign n25176 = n25175 ? n25174 : 1'b0;
  assign n25178 = din[7];
  assign n25179 = bus_adr == adri;
  assign n25180 = n25179 ? n25178 : 1'b0;
  assign n25182 = {n25180, n25176, n25172, n25168, n25164, n25160, n25156, n25152};
  assign n25183 = ws_step ? n25140 : dout_buffer;
  always @(posedge clk)
    n25184 <= n25183;
  initial
    n25184 = 8'b00000000;
endmodule

module wsu_ereg_103
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n25059;
  wire n25060;
  wire n25061;
  wire n25062;
  wire n25063;
  wire n25064;
  wire n25065;
  wire n25066;
  wire n25067;
  wire n25068;
  wire [7:0] n25069;
  wire [7:0] n25070;
  wire [7:0] n25072;
  wire n25078;
  wire n25079;
  wire n25080;
  wire n25082;
  wire n25083;
  wire n25084;
  wire n25086;
  wire n25087;
  wire n25088;
  wire n25090;
  wire n25091;
  wire n25092;
  wire n25094;
  wire n25095;
  wire n25096;
  wire n25098;
  wire n25099;
  wire n25100;
  wire n25102;
  wire n25103;
  wire n25104;
  wire n25106;
  wire n25107;
  wire n25108;
  wire n25110;
  wire n25111;
  wire n25112;
  wire [7:0] n25114;
  wire [7:0] n25115;
  reg [7:0] n25116;
  assign bus_dout = n25114;
  assign dout = dout_buffer;
  assign written = n25080;
  assign dout_buffer = n25116;
  assign adri = 8'b00000011;
  assign n25059 = bus_adr == adri;
  assign n25060 = bus_wren & n25059;
  assign n25061 = bus_din[0];
  assign n25062 = bus_din[1];
  assign n25063 = bus_din[2];
  assign n25064 = bus_din[3];
  assign n25065 = bus_din[4];
  assign n25066 = bus_din[5];
  assign n25067 = bus_din[6];
  assign n25068 = bus_din[7];
  assign n25069 = {n25068, n25067, n25066, n25065, n25064, n25063, n25062, n25061};
  assign n25070 = n25060 ? n25069 : dout_buffer;
  assign n25072 = bus_rst ? 8'b00000000 : n25070;
  assign n25078 = bus_adr == adri;
  assign n25079 = bus_wren & n25078;
  assign n25080 = n25079 ? 1'b1 : 1'b0;
  assign n25082 = din[0];
  assign n25083 = bus_adr == adri;
  assign n25084 = n25083 ? n25082 : 1'b0;
  assign n25086 = din[1];
  assign n25087 = bus_adr == adri;
  assign n25088 = n25087 ? n25086 : 1'b0;
  assign n25090 = din[2];
  assign n25091 = bus_adr == adri;
  assign n25092 = n25091 ? n25090 : 1'b0;
  assign n25094 = din[3];
  assign n25095 = bus_adr == adri;
  assign n25096 = n25095 ? n25094 : 1'b0;
  assign n25098 = din[4];
  assign n25099 = bus_adr == adri;
  assign n25100 = n25099 ? n25098 : 1'b0;
  assign n25102 = din[5];
  assign n25103 = bus_adr == adri;
  assign n25104 = n25103 ? n25102 : 1'b0;
  assign n25106 = din[6];
  assign n25107 = bus_adr == adri;
  assign n25108 = n25107 ? n25106 : 1'b0;
  assign n25110 = din[7];
  assign n25111 = bus_adr == adri;
  assign n25112 = n25111 ? n25110 : 1'b0;
  assign n25114 = {n25112, n25108, n25104, n25100, n25096, n25092, n25088, n25084};
  assign n25115 = ws_step ? n25072 : dout_buffer;
  always @(posedge clk)
    n25116 <= n25115;
  initial
    n25116 = 8'b00000000;
endmodule

module wsu_ereg_104
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n24991;
  wire n24992;
  wire n24993;
  wire n24994;
  wire n24995;
  wire n24996;
  wire n24997;
  wire n24998;
  wire n24999;
  wire n25000;
  wire [7:0] n25001;
  wire [7:0] n25002;
  wire [7:0] n25004;
  wire n25010;
  wire n25011;
  wire n25012;
  wire n25014;
  wire n25015;
  wire n25016;
  wire n25018;
  wire n25019;
  wire n25020;
  wire n25022;
  wire n25023;
  wire n25024;
  wire n25026;
  wire n25027;
  wire n25028;
  wire n25030;
  wire n25031;
  wire n25032;
  wire n25034;
  wire n25035;
  wire n25036;
  wire n25038;
  wire n25039;
  wire n25040;
  wire n25042;
  wire n25043;
  wire n25044;
  wire [7:0] n25046;
  wire [7:0] n25047;
  reg [7:0] n25048;
  assign bus_dout = n25046;
  assign dout = dout_buffer;
  assign written = n25012;
  assign dout_buffer = n25048;
  assign adri = 8'b00000010;
  assign n24991 = bus_adr == adri;
  assign n24992 = bus_wren & n24991;
  assign n24993 = bus_din[0];
  assign n24994 = bus_din[1];
  assign n24995 = bus_din[2];
  assign n24996 = bus_din[3];
  assign n24997 = bus_din[4];
  assign n24998 = bus_din[5];
  assign n24999 = bus_din[6];
  assign n25000 = bus_din[7];
  assign n25001 = {n25000, n24999, n24998, n24997, n24996, n24995, n24994, n24993};
  assign n25002 = n24992 ? n25001 : dout_buffer;
  assign n25004 = bus_rst ? 8'b00000000 : n25002;
  assign n25010 = bus_adr == adri;
  assign n25011 = bus_wren & n25010;
  assign n25012 = n25011 ? 1'b1 : 1'b0;
  assign n25014 = din[0];
  assign n25015 = bus_adr == adri;
  assign n25016 = n25015 ? n25014 : 1'b0;
  assign n25018 = din[1];
  assign n25019 = bus_adr == adri;
  assign n25020 = n25019 ? n25018 : 1'b0;
  assign n25022 = din[2];
  assign n25023 = bus_adr == adri;
  assign n25024 = n25023 ? n25022 : 1'b0;
  assign n25026 = din[3];
  assign n25027 = bus_adr == adri;
  assign n25028 = n25027 ? n25026 : 1'b0;
  assign n25030 = din[4];
  assign n25031 = bus_adr == adri;
  assign n25032 = n25031 ? n25030 : 1'b0;
  assign n25034 = din[5];
  assign n25035 = bus_adr == adri;
  assign n25036 = n25035 ? n25034 : 1'b0;
  assign n25038 = din[6];
  assign n25039 = bus_adr == adri;
  assign n25040 = n25039 ? n25038 : 1'b0;
  assign n25042 = din[7];
  assign n25043 = bus_adr == adri;
  assign n25044 = n25043 ? n25042 : 1'b0;
  assign n25046 = {n25044, n25040, n25036, n25032, n25028, n25024, n25020, n25016};
  assign n25047 = ws_step ? n25004 : dout_buffer;
  always @(posedge clk)
    n25048 <= n25047;
  initial
    n25048 = 8'b00000000;
endmodule

module wsu_ereg_105
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n24923;
  wire n24924;
  wire n24925;
  wire n24926;
  wire n24927;
  wire n24928;
  wire n24929;
  wire n24930;
  wire n24931;
  wire n24932;
  wire [7:0] n24933;
  wire [7:0] n24934;
  wire [7:0] n24936;
  wire n24942;
  wire n24943;
  wire n24944;
  wire n24946;
  wire n24947;
  wire n24948;
  wire n24950;
  wire n24951;
  wire n24952;
  wire n24954;
  wire n24955;
  wire n24956;
  wire n24958;
  wire n24959;
  wire n24960;
  wire n24962;
  wire n24963;
  wire n24964;
  wire n24966;
  wire n24967;
  wire n24968;
  wire n24970;
  wire n24971;
  wire n24972;
  wire n24974;
  wire n24975;
  wire n24976;
  wire [7:0] n24978;
  wire [7:0] n24979;
  reg [7:0] n24980;
  assign bus_dout = n24978;
  assign dout = dout_buffer;
  assign written = n24944;
  assign dout_buffer = n24980;
  assign adri = 8'b00000001;
  assign n24923 = bus_adr == adri;
  assign n24924 = bus_wren & n24923;
  assign n24925 = bus_din[0];
  assign n24926 = bus_din[1];
  assign n24927 = bus_din[2];
  assign n24928 = bus_din[3];
  assign n24929 = bus_din[4];
  assign n24930 = bus_din[5];
  assign n24931 = bus_din[6];
  assign n24932 = bus_din[7];
  assign n24933 = {n24932, n24931, n24930, n24929, n24928, n24927, n24926, n24925};
  assign n24934 = n24924 ? n24933 : dout_buffer;
  assign n24936 = bus_rst ? 8'b00000000 : n24934;
  assign n24942 = bus_adr == adri;
  assign n24943 = bus_wren & n24942;
  assign n24944 = n24943 ? 1'b1 : 1'b0;
  assign n24946 = din[0];
  assign n24947 = bus_adr == adri;
  assign n24948 = n24947 ? n24946 : 1'b0;
  assign n24950 = din[1];
  assign n24951 = bus_adr == adri;
  assign n24952 = n24951 ? n24950 : 1'b0;
  assign n24954 = din[2];
  assign n24955 = bus_adr == adri;
  assign n24956 = n24955 ? n24954 : 1'b0;
  assign n24958 = din[3];
  assign n24959 = bus_adr == adri;
  assign n24960 = n24959 ? n24958 : 1'b0;
  assign n24962 = din[4];
  assign n24963 = bus_adr == adri;
  assign n24964 = n24963 ? n24962 : 1'b0;
  assign n24966 = din[5];
  assign n24967 = bus_adr == adri;
  assign n24968 = n24967 ? n24966 : 1'b0;
  assign n24970 = din[6];
  assign n24971 = bus_adr == adri;
  assign n24972 = n24971 ? n24970 : 1'b0;
  assign n24974 = din[7];
  assign n24975 = bus_adr == adri;
  assign n24976 = n24975 ? n24974 : 1'b0;
  assign n24978 = {n24976, n24972, n24968, n24964, n24960, n24956, n24952, n24948};
  assign n24979 = ws_step ? n24936 : dout_buffer;
  always @(posedge clk)
    n24980 <= n24979;
  initial
    n24980 = 8'b00000000;
endmodule

module wsu_ereg_106
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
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
  wire [7:0] n24865;
  wire [7:0] n24866;
  wire [7:0] n24868;
  wire n24874;
  wire n24875;
  wire n24876;
  wire n24878;
  wire n24879;
  wire n24880;
  wire n24882;
  wire n24883;
  wire n24884;
  wire n24886;
  wire n24887;
  wire n24888;
  wire n24890;
  wire n24891;
  wire n24892;
  wire n24894;
  wire n24895;
  wire n24896;
  wire n24898;
  wire n24899;
  wire n24900;
  wire n24902;
  wire n24903;
  wire n24904;
  wire n24906;
  wire n24907;
  wire n24908;
  wire [7:0] n24910;
  wire [7:0] n24911;
  reg [7:0] n24912;
  assign bus_dout = n24910;
  assign dout = dout_buffer;
  assign written = n24876;
  assign dout_buffer = n24912;
  assign adri = 8'b00000000;
  assign n24855 = bus_adr == adri;
  assign n24856 = bus_wren & n24855;
  assign n24857 = bus_din[0];
  assign n24858 = bus_din[1];
  assign n24859 = bus_din[2];
  assign n24860 = bus_din[3];
  assign n24861 = bus_din[4];
  assign n24862 = bus_din[5];
  assign n24863 = bus_din[6];
  assign n24864 = bus_din[7];
  assign n24865 = {n24864, n24863, n24862, n24861, n24860, n24859, n24858, n24857};
  assign n24866 = n24856 ? n24865 : dout_buffer;
  assign n24868 = bus_rst ? 8'b00000000 : n24866;
  assign n24874 = bus_adr == adri;
  assign n24875 = bus_wren & n24874;
  assign n24876 = n24875 ? 1'b1 : 1'b0;
  assign n24878 = din[0];
  assign n24879 = bus_adr == adri;
  assign n24880 = n24879 ? n24878 : 1'b0;
  assign n24882 = din[1];
  assign n24883 = bus_adr == adri;
  assign n24884 = n24883 ? n24882 : 1'b0;
  assign n24886 = din[2];
  assign n24887 = bus_adr == adri;
  assign n24888 = n24887 ? n24886 : 1'b0;
  assign n24890 = din[3];
  assign n24891 = bus_adr == adri;
  assign n24892 = n24891 ? n24890 : 1'b0;
  assign n24894 = din[4];
  assign n24895 = bus_adr == adri;
  assign n24896 = n24895 ? n24894 : 1'b0;
  assign n24898 = din[5];
  assign n24899 = bus_adr == adri;
  assign n24900 = n24899 ? n24898 : 1'b0;
  assign n24902 = din[6];
  assign n24903 = bus_adr == adri;
  assign n24904 = n24903 ? n24902 : 1'b0;
  assign n24906 = din[7];
  assign n24907 = bus_adr == adri;
  assign n24908 = n24907 ? n24906 : 1'b0;
  assign n24910 = {n24908, n24904, n24900, n24896, n24892, n24888, n24884, n24880};
  assign n24911 = ws_step ? n24868 : dout_buffer;
  always @(posedge clk)
    n24912 <= n24911;
  initial
    n24912 = 8'b00000000;
endmodule

module wsu_ereg_107
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n24787;
  wire n24788;
  wire n24789;
  wire n24790;
  wire n24791;
  wire n24792;
  wire n24793;
  wire n24794;
  wire n24795;
  wire n24796;
  wire [7:0] n24797;
  wire [7:0] n24798;
  wire [7:0] n24800;
  wire n24806;
  wire n24807;
  wire n24808;
  wire n24810;
  wire n24811;
  wire n24812;
  wire n24814;
  wire n24815;
  wire n24816;
  wire n24818;
  wire n24819;
  wire n24820;
  wire n24822;
  wire n24823;
  wire n24824;
  wire n24826;
  wire n24827;
  wire n24828;
  wire n24830;
  wire n24831;
  wire n24832;
  wire n24834;
  wire n24835;
  wire n24836;
  wire n24838;
  wire n24839;
  wire n24840;
  wire [7:0] n24842;
  wire [7:0] n24843;
  reg [7:0] n24844;
  assign bus_dout = n24842;
  assign dout = dout_buffer;
  assign written = n24808;
  assign dout_buffer = n24844;
  assign adri = 8'b10110101;
  assign n24787 = bus_adr == adri;
  assign n24788 = bus_wren & n24787;
  assign n24789 = bus_din[0];
  assign n24790 = bus_din[1];
  assign n24791 = bus_din[2];
  assign n24792 = bus_din[3];
  assign n24793 = bus_din[4];
  assign n24794 = bus_din[5];
  assign n24795 = bus_din[6];
  assign n24796 = bus_din[7];
  assign n24797 = {n24796, n24795, n24794, n24793, n24792, n24791, n24790, n24789};
  assign n24798 = n24788 ? n24797 : dout_buffer;
  assign n24800 = bus_rst ? 8'b00000000 : n24798;
  assign n24806 = bus_adr == adri;
  assign n24807 = bus_wren & n24806;
  assign n24808 = n24807 ? 1'b1 : 1'b0;
  assign n24810 = din[0];
  assign n24811 = bus_adr == adri;
  assign n24812 = n24811 ? n24810 : 1'b0;
  assign n24814 = din[1];
  assign n24815 = bus_adr == adri;
  assign n24816 = n24815 ? n24814 : 1'b0;
  assign n24818 = din[2];
  assign n24819 = bus_adr == adri;
  assign n24820 = n24819 ? n24818 : 1'b0;
  assign n24822 = din[3];
  assign n24823 = bus_adr == adri;
  assign n24824 = n24823 ? n24822 : 1'b0;
  assign n24826 = din[4];
  assign n24827 = bus_adr == adri;
  assign n24828 = n24827 ? n24826 : 1'b0;
  assign n24830 = din[5];
  assign n24831 = bus_adr == adri;
  assign n24832 = n24831 ? n24830 : 1'b0;
  assign n24834 = din[6];
  assign n24835 = bus_adr == adri;
  assign n24836 = n24835 ? n24834 : 1'b0;
  assign n24838 = din[7];
  assign n24839 = bus_adr == adri;
  assign n24840 = n24839 ? n24838 : 1'b0;
  assign n24842 = {n24840, n24836, n24832, n24828, n24824, n24820, n24816, n24812};
  assign n24843 = ws_step ? n24800 : dout_buffer;
  always @(posedge clk)
    n24844 <= n24843;
  initial
    n24844 = 8'b00000000;
endmodule

module wsu_ereg_ss_8
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout);
  wire [7:0] dout_buffer;
  wire [6:0] adri;
  wire n24668;
  wire n24669;
  wire n24670;
  wire n24671;
  wire n24672;
  wire n24673;
  wire n24674;
  wire n24675;
  wire n24676;
  wire n24677;
  wire [7:0] n24678;
  wire [7:0] n24679;
  wire [7:0] n24681;
  wire n24686;
  wire n24687;
  wire n24688;
  wire n24690;
  wire n24691;
  wire n24692;
  wire n24694;
  wire n24695;
  wire n24696;
  wire n24698;
  wire n24699;
  wire n24700;
  wire n24702;
  wire n24703;
  wire n24704;
  wire n24706;
  wire n24707;
  wire n24708;
  wire n24710;
  wire n24711;
  wire n24712;
  wire n24714;
  wire n24715;
  wire n24716;
  wire [63:0] n24774;
  wire [7:0] n24775;
  reg [7:0] n24776;
  assign bus_dout = n24774;
  assign dout = dout_buffer;
  assign dout_buffer = n24776;
  assign adri = 7'b0000101;
  assign n24668 = bus_adr == adri;
  assign n24669 = bus_wren & n24668;
  assign n24670 = bus_din[0];
  assign n24671 = bus_din[1];
  assign n24672 = bus_din[2];
  assign n24673 = bus_din[3];
  assign n24674 = bus_din[4];
  assign n24675 = bus_din[5];
  assign n24676 = bus_din[6];
  assign n24677 = bus_din[7];
  assign n24678 = {n24677, n24676, n24675, n24674, n24673, n24672, n24671, n24670};
  assign n24679 = n24669 ? n24678 : dout_buffer;
  assign n24681 = bus_rst ? 8'b00000000 : n24679;
  assign n24686 = din[0];
  assign n24687 = bus_adr == adri;
  assign n24688 = n24687 ? n24686 : 1'b0;
  assign n24690 = din[1];
  assign n24691 = bus_adr == adri;
  assign n24692 = n24691 ? n24690 : 1'b0;
  assign n24694 = din[2];
  assign n24695 = bus_adr == adri;
  assign n24696 = n24695 ? n24694 : 1'b0;
  assign n24698 = din[3];
  assign n24699 = bus_adr == adri;
  assign n24700 = n24699 ? n24698 : 1'b0;
  assign n24702 = din[4];
  assign n24703 = bus_adr == adri;
  assign n24704 = n24703 ? n24702 : 1'b0;
  assign n24706 = din[5];
  assign n24707 = bus_adr == adri;
  assign n24708 = n24707 ? n24706 : 1'b0;
  assign n24710 = din[6];
  assign n24711 = bus_adr == adri;
  assign n24712 = n24711 ? n24710 : 1'b0;
  assign n24714 = din[7];
  assign n24715 = bus_adr == adri;
  assign n24716 = n24715 ? n24714 : 1'b0;
  assign n24774 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n24716, n24712, n24708, n24704, n24700, n24696, n24692, n24688};
  assign n24775 = ws_step ? n24681 : dout_buffer;
  always @(posedge clk)
    n24776 <= n24775;
  initial
    n24776 = 8'b00000000;
endmodule

module wsu_ereg_108
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n24602;
  wire n24603;
  wire n24604;
  wire n24605;
  wire n24606;
  wire n24607;
  wire n24608;
  wire n24609;
  wire n24610;
  wire n24611;
  wire [7:0] n24612;
  wire [7:0] n24613;
  wire [7:0] n24615;
  wire n24621;
  wire n24622;
  wire n24623;
  wire n24625;
  wire n24626;
  wire n24627;
  wire n24629;
  wire n24630;
  wire n24631;
  wire n24633;
  wire n24634;
  wire n24635;
  wire n24637;
  wire n24638;
  wire n24639;
  wire n24641;
  wire n24642;
  wire n24643;
  wire n24645;
  wire n24646;
  wire n24647;
  wire n24649;
  wire n24650;
  wire n24651;
  wire n24653;
  wire n24654;
  wire n24655;
  wire [7:0] n24657;
  wire [7:0] n24658;
  reg [7:0] n24659;
  assign bus_dout = n24657;
  assign dout = dout_buffer;
  assign written = n24623;
  assign dout_buffer = n24659;
  assign adri = 8'b10110110;
  assign n24602 = bus_adr == adri;
  assign n24603 = bus_wren & n24602;
  assign n24604 = bus_din[0];
  assign n24605 = bus_din[1];
  assign n24606 = bus_din[2];
  assign n24607 = bus_din[3];
  assign n24608 = bus_din[4];
  assign n24609 = bus_din[5];
  assign n24610 = bus_din[6];
  assign n24611 = bus_din[7];
  assign n24612 = {n24611, n24610, n24609, n24608, n24607, n24606, n24605, n24604};
  assign n24613 = n24603 ? n24612 : dout_buffer;
  assign n24615 = bus_rst ? 8'b00000000 : n24613;
  assign n24621 = bus_adr == adri;
  assign n24622 = bus_wren & n24621;
  assign n24623 = n24622 ? 1'b1 : 1'b0;
  assign n24625 = din[0];
  assign n24626 = bus_adr == adri;
  assign n24627 = n24626 ? n24625 : 1'b0;
  assign n24629 = din[1];
  assign n24630 = bus_adr == adri;
  assign n24631 = n24630 ? n24629 : 1'b0;
  assign n24633 = din[2];
  assign n24634 = bus_adr == adri;
  assign n24635 = n24634 ? n24633 : 1'b0;
  assign n24637 = din[3];
  assign n24638 = bus_adr == adri;
  assign n24639 = n24638 ? n24637 : 1'b0;
  assign n24641 = din[4];
  assign n24642 = bus_adr == adri;
  assign n24643 = n24642 ? n24641 : 1'b0;
  assign n24645 = din[5];
  assign n24646 = bus_adr == adri;
  assign n24647 = n24646 ? n24645 : 1'b0;
  assign n24649 = din[6];
  assign n24650 = bus_adr == adri;
  assign n24651 = n24650 ? n24649 : 1'b0;
  assign n24653 = din[7];
  assign n24654 = bus_adr == adri;
  assign n24655 = n24654 ? n24653 : 1'b0;
  assign n24657 = {n24655, n24651, n24647, n24643, n24639, n24635, n24631, n24627};
  assign n24658 = ws_step ? n24615 : dout_buffer;
  always @(posedge clk)
    n24659 <= n24658;
  initial
    n24659 = 8'b00000000;
endmodule

module wsu_ereg_109
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n24534;
  wire n24535;
  wire n24536;
  wire n24537;
  wire n24538;
  wire n24539;
  wire n24540;
  wire n24541;
  wire n24542;
  wire n24543;
  wire [7:0] n24544;
  wire [7:0] n24545;
  wire [7:0] n24547;
  wire n24553;
  wire n24554;
  wire n24555;
  wire n24557;
  wire n24558;
  wire n24559;
  wire n24561;
  wire n24562;
  wire n24563;
  wire n24565;
  wire n24566;
  wire n24567;
  wire n24569;
  wire n24570;
  wire n24571;
  wire n24573;
  wire n24574;
  wire n24575;
  wire n24577;
  wire n24578;
  wire n24579;
  wire n24581;
  wire n24582;
  wire n24583;
  wire n24585;
  wire n24586;
  wire n24587;
  wire [7:0] n24589;
  wire [7:0] n24590;
  reg [7:0] n24591;
  assign bus_dout = n24589;
  assign dout = dout_buffer;
  assign written = n24555;
  assign dout_buffer = n24591;
  assign adri = 8'b10110100;
  assign n24534 = bus_adr == adri;
  assign n24535 = bus_wren & n24534;
  assign n24536 = bus_din[0];
  assign n24537 = bus_din[1];
  assign n24538 = bus_din[2];
  assign n24539 = bus_din[3];
  assign n24540 = bus_din[4];
  assign n24541 = bus_din[5];
  assign n24542 = bus_din[6];
  assign n24543 = bus_din[7];
  assign n24544 = {n24543, n24542, n24541, n24540, n24539, n24538, n24537, n24536};
  assign n24545 = n24535 ? n24544 : dout_buffer;
  assign n24547 = bus_rst ? 8'b00000000 : n24545;
  assign n24553 = bus_adr == adri;
  assign n24554 = bus_wren & n24553;
  assign n24555 = n24554 ? 1'b1 : 1'b0;
  assign n24557 = din[0];
  assign n24558 = bus_adr == adri;
  assign n24559 = n24558 ? n24557 : 1'b0;
  assign n24561 = din[1];
  assign n24562 = bus_adr == adri;
  assign n24563 = n24562 ? n24561 : 1'b0;
  assign n24565 = din[2];
  assign n24566 = bus_adr == adri;
  assign n24567 = n24566 ? n24565 : 1'b0;
  assign n24569 = din[3];
  assign n24570 = bus_adr == adri;
  assign n24571 = n24570 ? n24569 : 1'b0;
  assign n24573 = din[4];
  assign n24574 = bus_adr == adri;
  assign n24575 = n24574 ? n24573 : 1'b0;
  assign n24577 = din[5];
  assign n24578 = bus_adr == adri;
  assign n24579 = n24578 ? n24577 : 1'b0;
  assign n24581 = din[6];
  assign n24582 = bus_adr == adri;
  assign n24583 = n24582 ? n24581 : 1'b0;
  assign n24585 = din[7];
  assign n24586 = bus_adr == adri;
  assign n24587 = n24586 ? n24585 : 1'b0;
  assign n24589 = {n24587, n24583, n24579, n24575, n24571, n24567, n24563, n24559};
  assign n24590 = ws_step ? n24547 : dout_buffer;
  always @(posedge clk)
    n24591 <= n24590;
  initial
    n24591 = 8'b00000000;
endmodule

module wsu_ereg_110
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n24466;
  wire n24467;
  wire n24468;
  wire n24469;
  wire n24470;
  wire n24471;
  wire n24472;
  wire n24473;
  wire n24474;
  wire n24475;
  wire [7:0] n24476;
  wire [7:0] n24477;
  wire [7:0] n24479;
  wire n24485;
  wire n24486;
  wire n24487;
  wire n24489;
  wire n24490;
  wire n24491;
  wire n24493;
  wire n24494;
  wire n24495;
  wire n24497;
  wire n24498;
  wire n24499;
  wire n24501;
  wire n24502;
  wire n24503;
  wire n24505;
  wire n24506;
  wire n24507;
  wire n24509;
  wire n24510;
  wire n24511;
  wire n24513;
  wire n24514;
  wire n24515;
  wire n24517;
  wire n24518;
  wire n24519;
  wire [7:0] n24521;
  wire [7:0] n24522;
  reg [7:0] n24523;
  assign bus_dout = n24521;
  assign dout = dout_buffer;
  assign written = n24487;
  assign dout_buffer = n24523;
  assign adri = 8'b10110010;
  assign n24466 = bus_adr == adri;
  assign n24467 = bus_wren & n24466;
  assign n24468 = bus_din[0];
  assign n24469 = bus_din[1];
  assign n24470 = bus_din[2];
  assign n24471 = bus_din[3];
  assign n24472 = bus_din[4];
  assign n24473 = bus_din[5];
  assign n24474 = bus_din[6];
  assign n24475 = bus_din[7];
  assign n24476 = {n24475, n24474, n24473, n24472, n24471, n24470, n24469, n24468};
  assign n24477 = n24467 ? n24476 : dout_buffer;
  assign n24479 = bus_rst ? 8'b00000000 : n24477;
  assign n24485 = bus_adr == adri;
  assign n24486 = bus_wren & n24485;
  assign n24487 = n24486 ? 1'b1 : 1'b0;
  assign n24489 = din[0];
  assign n24490 = bus_adr == adri;
  assign n24491 = n24490 ? n24489 : 1'b0;
  assign n24493 = din[1];
  assign n24494 = bus_adr == adri;
  assign n24495 = n24494 ? n24493 : 1'b0;
  assign n24497 = din[2];
  assign n24498 = bus_adr == adri;
  assign n24499 = n24498 ? n24497 : 1'b0;
  assign n24501 = din[3];
  assign n24502 = bus_adr == adri;
  assign n24503 = n24502 ? n24501 : 1'b0;
  assign n24505 = din[4];
  assign n24506 = bus_adr == adri;
  assign n24507 = n24506 ? n24505 : 1'b0;
  assign n24509 = din[5];
  assign n24510 = bus_adr == adri;
  assign n24511 = n24510 ? n24509 : 1'b0;
  assign n24513 = din[6];
  assign n24514 = bus_adr == adri;
  assign n24515 = n24514 ? n24513 : 1'b0;
  assign n24517 = din[7];
  assign n24518 = bus_adr == adri;
  assign n24519 = n24518 ? n24517 : 1'b0;
  assign n24521 = {n24519, n24515, n24511, n24507, n24503, n24499, n24495, n24491};
  assign n24522 = ws_step ? n24479 : dout_buffer;
  always @(posedge clk)
    n24523 <= n24522;
  initial
    n24523 = 8'b00000000;
endmodule

module wsu_ereg_111
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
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
  wire [7:0] n24408;
  wire [7:0] n24409;
  wire [7:0] n24411;
  wire n24417;
  wire n24418;
  wire n24419;
  wire n24421;
  wire n24422;
  wire n24423;
  wire n24425;
  wire n24426;
  wire n24427;
  wire n24429;
  wire n24430;
  wire n24431;
  wire n24433;
  wire n24434;
  wire n24435;
  wire n24437;
  wire n24438;
  wire n24439;
  wire n24441;
  wire n24442;
  wire n24443;
  wire n24445;
  wire n24446;
  wire n24447;
  wire n24449;
  wire n24450;
  wire n24451;
  wire [7:0] n24453;
  wire [7:0] n24454;
  reg [7:0] n24455;
  assign bus_dout = n24453;
  assign dout = dout_buffer;
  assign written = n24419;
  assign dout_buffer = n24455;
  assign adri = 8'b10110000;
  assign n24398 = bus_adr == adri;
  assign n24399 = bus_wren & n24398;
  assign n24400 = bus_din[0];
  assign n24401 = bus_din[1];
  assign n24402 = bus_din[2];
  assign n24403 = bus_din[3];
  assign n24404 = bus_din[4];
  assign n24405 = bus_din[5];
  assign n24406 = bus_din[6];
  assign n24407 = bus_din[7];
  assign n24408 = {n24407, n24406, n24405, n24404, n24403, n24402, n24401, n24400};
  assign n24409 = n24399 ? n24408 : dout_buffer;
  assign n24411 = bus_rst ? 8'b00000000 : n24409;
  assign n24417 = bus_adr == adri;
  assign n24418 = bus_wren & n24417;
  assign n24419 = n24418 ? 1'b1 : 1'b0;
  assign n24421 = din[0];
  assign n24422 = bus_adr == adri;
  assign n24423 = n24422 ? n24421 : 1'b0;
  assign n24425 = din[1];
  assign n24426 = bus_adr == adri;
  assign n24427 = n24426 ? n24425 : 1'b0;
  assign n24429 = din[2];
  assign n24430 = bus_adr == adri;
  assign n24431 = n24430 ? n24429 : 1'b0;
  assign n24433 = din[3];
  assign n24434 = bus_adr == adri;
  assign n24435 = n24434 ? n24433 : 1'b0;
  assign n24437 = din[4];
  assign n24438 = bus_adr == adri;
  assign n24439 = n24438 ? n24437 : 1'b0;
  assign n24441 = din[5];
  assign n24442 = bus_adr == adri;
  assign n24443 = n24442 ? n24441 : 1'b0;
  assign n24445 = din[6];
  assign n24446 = bus_adr == adri;
  assign n24447 = n24446 ? n24445 : 1'b0;
  assign n24449 = din[7];
  assign n24450 = bus_adr == adri;
  assign n24451 = n24450 ? n24449 : 1'b0;
  assign n24453 = {n24451, n24447, n24443, n24439, n24435, n24431, n24427, n24423};
  assign n24454 = ws_step ? n24411 : dout_buffer;
  always @(posedge clk)
    n24455 <= n24454;
  initial
    n24455 = 8'b00000000;
endmodule

module wsu_ereg_ss_9
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [59:0] din,
   output [59:0] dout);
  wire [59:0] dout_buffer;
  wire [6:0] adri;
  wire n24071;
  wire n24072;
  wire n24073;
  wire n24074;
  wire n24075;
  wire n24076;
  wire n24077;
  wire n24078;
  wire n24079;
  wire n24080;
  wire n24081;
  wire n24082;
  wire n24083;
  wire n24084;
  wire n24085;
  wire n24086;
  wire n24087;
  wire n24088;
  wire n24089;
  wire n24090;
  wire n24091;
  wire n24092;
  wire n24093;
  wire n24094;
  wire n24095;
  wire n24096;
  wire n24097;
  wire n24098;
  wire n24099;
  wire n24100;
  wire n24101;
  wire n24102;
  wire n24103;
  wire n24104;
  wire n24105;
  wire n24106;
  wire n24107;
  wire n24108;
  wire n24109;
  wire n24110;
  wire n24111;
  wire n24112;
  wire n24113;
  wire n24114;
  wire n24115;
  wire n24116;
  wire n24117;
  wire n24118;
  wire n24119;
  wire n24120;
  wire n24121;
  wire n24122;
  wire n24123;
  wire n24124;
  wire n24125;
  wire n24126;
  wire n24127;
  wire n24128;
  wire n24129;
  wire n24130;
  wire n24131;
  wire n24132;
  wire [59:0] n24133;
  wire [59:0] n24134;
  wire [59:0] n24136;
  wire n24141;
  wire n24142;
  wire n24143;
  wire n24145;
  wire n24146;
  wire n24147;
  wire n24149;
  wire n24150;
  wire n24151;
  wire n24153;
  wire n24154;
  wire n24155;
  wire n24157;
  wire n24158;
  wire n24159;
  wire n24161;
  wire n24162;
  wire n24163;
  wire n24165;
  wire n24166;
  wire n24167;
  wire n24169;
  wire n24170;
  wire n24171;
  wire n24173;
  wire n24174;
  wire n24175;
  wire n24177;
  wire n24178;
  wire n24179;
  wire n24181;
  wire n24182;
  wire n24183;
  wire n24185;
  wire n24186;
  wire n24187;
  wire n24189;
  wire n24190;
  wire n24191;
  wire n24193;
  wire n24194;
  wire n24195;
  wire n24197;
  wire n24198;
  wire n24199;
  wire n24201;
  wire n24202;
  wire n24203;
  wire n24205;
  wire n24206;
  wire n24207;
  wire n24209;
  wire n24210;
  wire n24211;
  wire n24213;
  wire n24214;
  wire n24215;
  wire n24217;
  wire n24218;
  wire n24219;
  wire n24221;
  wire n24222;
  wire n24223;
  wire n24225;
  wire n24226;
  wire n24227;
  wire n24229;
  wire n24230;
  wire n24231;
  wire n24233;
  wire n24234;
  wire n24235;
  wire n24237;
  wire n24238;
  wire n24239;
  wire n24241;
  wire n24242;
  wire n24243;
  wire n24245;
  wire n24246;
  wire n24247;
  wire n24249;
  wire n24250;
  wire n24251;
  wire n24253;
  wire n24254;
  wire n24255;
  wire n24257;
  wire n24258;
  wire n24259;
  wire n24261;
  wire n24262;
  wire n24263;
  wire n24265;
  wire n24266;
  wire n24267;
  wire n24269;
  wire n24270;
  wire n24271;
  wire n24273;
  wire n24274;
  wire n24275;
  wire n24277;
  wire n24278;
  wire n24279;
  wire n24281;
  wire n24282;
  wire n24283;
  wire n24285;
  wire n24286;
  wire n24287;
  wire n24289;
  wire n24290;
  wire n24291;
  wire n24293;
  wire n24294;
  wire n24295;
  wire n24297;
  wire n24298;
  wire n24299;
  wire n24301;
  wire n24302;
  wire n24303;
  wire n24305;
  wire n24306;
  wire n24307;
  wire n24309;
  wire n24310;
  wire n24311;
  wire n24313;
  wire n24314;
  wire n24315;
  wire n24317;
  wire n24318;
  wire n24319;
  wire n24321;
  wire n24322;
  wire n24323;
  wire n24325;
  wire n24326;
  wire n24327;
  wire n24329;
  wire n24330;
  wire n24331;
  wire n24333;
  wire n24334;
  wire n24335;
  wire n24337;
  wire n24338;
  wire n24339;
  wire n24341;
  wire n24342;
  wire n24343;
  wire n24345;
  wire n24346;
  wire n24347;
  wire n24349;
  wire n24350;
  wire n24351;
  wire n24353;
  wire n24354;
  wire n24355;
  wire n24357;
  wire n24358;
  wire n24359;
  wire n24361;
  wire n24362;
  wire n24363;
  wire n24365;
  wire n24366;
  wire n24367;
  wire n24369;
  wire n24370;
  wire n24371;
  wire n24373;
  wire n24374;
  wire n24375;
  wire n24377;
  wire n24378;
  wire n24379;
  wire [63:0] n24385;
  wire [59:0] n24386;
  reg [59:0] n24387;
  assign bus_dout = n24385;
  assign dout = dout_buffer;
  assign dout_buffer = n24387;
  assign adri = 7'b0010001;
  assign n24071 = bus_adr == adri;
  assign n24072 = bus_wren & n24071;
  assign n24073 = bus_din[0];
  assign n24074 = bus_din[1];
  assign n24075 = bus_din[2];
  assign n24076 = bus_din[3];
  assign n24077 = bus_din[4];
  assign n24078 = bus_din[5];
  assign n24079 = bus_din[6];
  assign n24080 = bus_din[7];
  assign n24081 = bus_din[8];
  assign n24082 = bus_din[9];
  assign n24083 = bus_din[10];
  assign n24084 = bus_din[11];
  assign n24085 = bus_din[12];
  assign n24086 = bus_din[13];
  assign n24087 = bus_din[14];
  assign n24088 = bus_din[15];
  assign n24089 = bus_din[16];
  assign n24090 = bus_din[17];
  assign n24091 = bus_din[18];
  assign n24092 = bus_din[19];
  assign n24093 = bus_din[20];
  assign n24094 = bus_din[21];
  assign n24095 = bus_din[22];
  assign n24096 = bus_din[23];
  assign n24097 = bus_din[24];
  assign n24098 = bus_din[25];
  assign n24099 = bus_din[26];
  assign n24100 = bus_din[27];
  assign n24101 = bus_din[28];
  assign n24102 = bus_din[29];
  assign n24103 = bus_din[30];
  assign n24104 = bus_din[31];
  assign n24105 = bus_din[32];
  assign n24106 = bus_din[33];
  assign n24107 = bus_din[34];
  assign n24108 = bus_din[35];
  assign n24109 = bus_din[36];
  assign n24110 = bus_din[37];
  assign n24111 = bus_din[38];
  assign n24112 = bus_din[39];
  assign n24113 = bus_din[40];
  assign n24114 = bus_din[41];
  assign n24115 = bus_din[42];
  assign n24116 = bus_din[43];
  assign n24117 = bus_din[44];
  assign n24118 = bus_din[45];
  assign n24119 = bus_din[46];
  assign n24120 = bus_din[47];
  assign n24121 = bus_din[48];
  assign n24122 = bus_din[49];
  assign n24123 = bus_din[50];
  assign n24124 = bus_din[51];
  assign n24125 = bus_din[52];
  assign n24126 = bus_din[53];
  assign n24127 = bus_din[54];
  assign n24128 = bus_din[55];
  assign n24129 = bus_din[56];
  assign n24130 = bus_din[57];
  assign n24131 = bus_din[58];
  assign n24132 = bus_din[59];
  assign n24133 = {n24132, n24131, n24130, n24129, n24128, n24127, n24126, n24125, n24124, n24123, n24122, n24121, n24120, n24119, n24118, n24117, n24116, n24115, n24114, n24113, n24112, n24111, n24110, n24109, n24108, n24107, n24106, n24105, n24104, n24103, n24102, n24101, n24100, n24099, n24098, n24097, n24096, n24095, n24094, n24093, n24092, n24091, n24090, n24089, n24088, n24087, n24086, n24085, n24084, n24083, n24082, n24081, n24080, n24079, n24078, n24077, n24076, n24075, n24074, n24073};
  assign n24134 = n24072 ? n24133 : dout_buffer;
  assign n24136 = bus_rst ? 60'b000000000000000000000000000000000000000000000000000000000000 : n24134;
  assign n24141 = din[0];
  assign n24142 = bus_adr == adri;
  assign n24143 = n24142 ? n24141 : 1'b0;
  assign n24145 = din[1];
  assign n24146 = bus_adr == adri;
  assign n24147 = n24146 ? n24145 : 1'b0;
  assign n24149 = din[2];
  assign n24150 = bus_adr == adri;
  assign n24151 = n24150 ? n24149 : 1'b0;
  assign n24153 = din[3];
  assign n24154 = bus_adr == adri;
  assign n24155 = n24154 ? n24153 : 1'b0;
  assign n24157 = din[4];
  assign n24158 = bus_adr == adri;
  assign n24159 = n24158 ? n24157 : 1'b0;
  assign n24161 = din[5];
  assign n24162 = bus_adr == adri;
  assign n24163 = n24162 ? n24161 : 1'b0;
  assign n24165 = din[6];
  assign n24166 = bus_adr == adri;
  assign n24167 = n24166 ? n24165 : 1'b0;
  assign n24169 = din[7];
  assign n24170 = bus_adr == adri;
  assign n24171 = n24170 ? n24169 : 1'b0;
  assign n24173 = din[8];
  assign n24174 = bus_adr == adri;
  assign n24175 = n24174 ? n24173 : 1'b0;
  assign n24177 = din[9];
  assign n24178 = bus_adr == adri;
  assign n24179 = n24178 ? n24177 : 1'b0;
  assign n24181 = din[10];
  assign n24182 = bus_adr == adri;
  assign n24183 = n24182 ? n24181 : 1'b0;
  assign n24185 = din[11];
  assign n24186 = bus_adr == adri;
  assign n24187 = n24186 ? n24185 : 1'b0;
  assign n24189 = din[12];
  assign n24190 = bus_adr == adri;
  assign n24191 = n24190 ? n24189 : 1'b0;
  assign n24193 = din[13];
  assign n24194 = bus_adr == adri;
  assign n24195 = n24194 ? n24193 : 1'b0;
  assign n24197 = din[14];
  assign n24198 = bus_adr == adri;
  assign n24199 = n24198 ? n24197 : 1'b0;
  assign n24201 = din[15];
  assign n24202 = bus_adr == adri;
  assign n24203 = n24202 ? n24201 : 1'b0;
  assign n24205 = din[16];
  assign n24206 = bus_adr == adri;
  assign n24207 = n24206 ? n24205 : 1'b0;
  assign n24209 = din[17];
  assign n24210 = bus_adr == adri;
  assign n24211 = n24210 ? n24209 : 1'b0;
  assign n24213 = din[18];
  assign n24214 = bus_adr == adri;
  assign n24215 = n24214 ? n24213 : 1'b0;
  assign n24217 = din[19];
  assign n24218 = bus_adr == adri;
  assign n24219 = n24218 ? n24217 : 1'b0;
  assign n24221 = din[20];
  assign n24222 = bus_adr == adri;
  assign n24223 = n24222 ? n24221 : 1'b0;
  assign n24225 = din[21];
  assign n24226 = bus_adr == adri;
  assign n24227 = n24226 ? n24225 : 1'b0;
  assign n24229 = din[22];
  assign n24230 = bus_adr == adri;
  assign n24231 = n24230 ? n24229 : 1'b0;
  assign n24233 = din[23];
  assign n24234 = bus_adr == adri;
  assign n24235 = n24234 ? n24233 : 1'b0;
  assign n24237 = din[24];
  assign n24238 = bus_adr == adri;
  assign n24239 = n24238 ? n24237 : 1'b0;
  assign n24241 = din[25];
  assign n24242 = bus_adr == adri;
  assign n24243 = n24242 ? n24241 : 1'b0;
  assign n24245 = din[26];
  assign n24246 = bus_adr == adri;
  assign n24247 = n24246 ? n24245 : 1'b0;
  assign n24249 = din[27];
  assign n24250 = bus_adr == adri;
  assign n24251 = n24250 ? n24249 : 1'b0;
  assign n24253 = din[28];
  assign n24254 = bus_adr == adri;
  assign n24255 = n24254 ? n24253 : 1'b0;
  assign n24257 = din[29];
  assign n24258 = bus_adr == adri;
  assign n24259 = n24258 ? n24257 : 1'b0;
  assign n24261 = din[30];
  assign n24262 = bus_adr == adri;
  assign n24263 = n24262 ? n24261 : 1'b0;
  assign n24265 = din[31];
  assign n24266 = bus_adr == adri;
  assign n24267 = n24266 ? n24265 : 1'b0;
  assign n24269 = din[32];
  assign n24270 = bus_adr == adri;
  assign n24271 = n24270 ? n24269 : 1'b0;
  assign n24273 = din[33];
  assign n24274 = bus_adr == adri;
  assign n24275 = n24274 ? n24273 : 1'b0;
  assign n24277 = din[34];
  assign n24278 = bus_adr == adri;
  assign n24279 = n24278 ? n24277 : 1'b0;
  assign n24281 = din[35];
  assign n24282 = bus_adr == adri;
  assign n24283 = n24282 ? n24281 : 1'b0;
  assign n24285 = din[36];
  assign n24286 = bus_adr == adri;
  assign n24287 = n24286 ? n24285 : 1'b0;
  assign n24289 = din[37];
  assign n24290 = bus_adr == adri;
  assign n24291 = n24290 ? n24289 : 1'b0;
  assign n24293 = din[38];
  assign n24294 = bus_adr == adri;
  assign n24295 = n24294 ? n24293 : 1'b0;
  assign n24297 = din[39];
  assign n24298 = bus_adr == adri;
  assign n24299 = n24298 ? n24297 : 1'b0;
  assign n24301 = din[40];
  assign n24302 = bus_adr == adri;
  assign n24303 = n24302 ? n24301 : 1'b0;
  assign n24305 = din[41];
  assign n24306 = bus_adr == adri;
  assign n24307 = n24306 ? n24305 : 1'b0;
  assign n24309 = din[42];
  assign n24310 = bus_adr == adri;
  assign n24311 = n24310 ? n24309 : 1'b0;
  assign n24313 = din[43];
  assign n24314 = bus_adr == adri;
  assign n24315 = n24314 ? n24313 : 1'b0;
  assign n24317 = din[44];
  assign n24318 = bus_adr == adri;
  assign n24319 = n24318 ? n24317 : 1'b0;
  assign n24321 = din[45];
  assign n24322 = bus_adr == adri;
  assign n24323 = n24322 ? n24321 : 1'b0;
  assign n24325 = din[46];
  assign n24326 = bus_adr == adri;
  assign n24327 = n24326 ? n24325 : 1'b0;
  assign n24329 = din[47];
  assign n24330 = bus_adr == adri;
  assign n24331 = n24330 ? n24329 : 1'b0;
  assign n24333 = din[48];
  assign n24334 = bus_adr == adri;
  assign n24335 = n24334 ? n24333 : 1'b0;
  assign n24337 = din[49];
  assign n24338 = bus_adr == adri;
  assign n24339 = n24338 ? n24337 : 1'b0;
  assign n24341 = din[50];
  assign n24342 = bus_adr == adri;
  assign n24343 = n24342 ? n24341 : 1'b0;
  assign n24345 = din[51];
  assign n24346 = bus_adr == adri;
  assign n24347 = n24346 ? n24345 : 1'b0;
  assign n24349 = din[52];
  assign n24350 = bus_adr == adri;
  assign n24351 = n24350 ? n24349 : 1'b0;
  assign n24353 = din[53];
  assign n24354 = bus_adr == adri;
  assign n24355 = n24354 ? n24353 : 1'b0;
  assign n24357 = din[54];
  assign n24358 = bus_adr == adri;
  assign n24359 = n24358 ? n24357 : 1'b0;
  assign n24361 = din[55];
  assign n24362 = bus_adr == adri;
  assign n24363 = n24362 ? n24361 : 1'b0;
  assign n24365 = din[56];
  assign n24366 = bus_adr == adri;
  assign n24367 = n24366 ? n24365 : 1'b0;
  assign n24369 = din[57];
  assign n24370 = bus_adr == adri;
  assign n24371 = n24370 ? n24369 : 1'b0;
  assign n24373 = din[58];
  assign n24374 = bus_adr == adri;
  assign n24375 = n24374 ? n24373 : 1'b0;
  assign n24377 = din[59];
  assign n24378 = bus_adr == adri;
  assign n24379 = n24378 ? n24377 : 1'b0;
  assign n24385 = {1'b0, 1'b0, 1'b0, 1'b0, n24379, n24375, n24371, n24367, n24363, n24359, n24355, n24351, n24347, n24343, n24339, n24335, n24331, n24327, n24323, n24319, n24315, n24311, n24307, n24303, n24299, n24295, n24291, n24287, n24283, n24279, n24275, n24271, n24267, n24263, n24259, n24255, n24251, n24247, n24243, n24239, n24235, n24231, n24227, n24223, n24219, n24215, n24211, n24207, n24203, n24199, n24195, n24191, n24187, n24183, n24179, n24175, n24171, n24167, n24163, n24159, n24155, n24151, n24147, n24143};
  assign n24386 = ws_step ? n24136 : dout_buffer;
  always @(posedge clk)
    n24387 <= n24386;
  initial
    n24387 = 60'b000000000000000000000000000000000000000000000000000000000000;
endmodule

module wsu_ereg_ss_10
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [59:0] din,
   output [59:0] dout);
  wire [59:0] dout_buffer;
  wire [6:0] adri;
  wire n23746;
  wire n23747;
  wire n23748;
  wire n23749;
  wire n23750;
  wire n23751;
  wire n23752;
  wire n23753;
  wire n23754;
  wire n23755;
  wire n23756;
  wire n23757;
  wire n23758;
  wire n23759;
  wire n23760;
  wire n23761;
  wire n23762;
  wire n23763;
  wire n23764;
  wire n23765;
  wire n23766;
  wire n23767;
  wire n23768;
  wire n23769;
  wire n23770;
  wire n23771;
  wire n23772;
  wire n23773;
  wire n23774;
  wire n23775;
  wire n23776;
  wire n23777;
  wire n23778;
  wire n23779;
  wire n23780;
  wire n23781;
  wire n23782;
  wire n23783;
  wire n23784;
  wire n23785;
  wire n23786;
  wire n23787;
  wire n23788;
  wire n23789;
  wire n23790;
  wire n23791;
  wire n23792;
  wire n23793;
  wire n23794;
  wire n23795;
  wire n23796;
  wire n23797;
  wire n23798;
  wire n23799;
  wire n23800;
  wire n23801;
  wire n23802;
  wire n23803;
  wire n23804;
  wire n23805;
  wire n23806;
  wire n23807;
  wire [59:0] n23808;
  wire [59:0] n23809;
  wire [59:0] n23811;
  wire n23816;
  wire n23817;
  wire n23818;
  wire n23820;
  wire n23821;
  wire n23822;
  wire n23824;
  wire n23825;
  wire n23826;
  wire n23828;
  wire n23829;
  wire n23830;
  wire n23832;
  wire n23833;
  wire n23834;
  wire n23836;
  wire n23837;
  wire n23838;
  wire n23840;
  wire n23841;
  wire n23842;
  wire n23844;
  wire n23845;
  wire n23846;
  wire n23848;
  wire n23849;
  wire n23850;
  wire n23852;
  wire n23853;
  wire n23854;
  wire n23856;
  wire n23857;
  wire n23858;
  wire n23860;
  wire n23861;
  wire n23862;
  wire n23864;
  wire n23865;
  wire n23866;
  wire n23868;
  wire n23869;
  wire n23870;
  wire n23872;
  wire n23873;
  wire n23874;
  wire n23876;
  wire n23877;
  wire n23878;
  wire n23880;
  wire n23881;
  wire n23882;
  wire n23884;
  wire n23885;
  wire n23886;
  wire n23888;
  wire n23889;
  wire n23890;
  wire n23892;
  wire n23893;
  wire n23894;
  wire n23896;
  wire n23897;
  wire n23898;
  wire n23900;
  wire n23901;
  wire n23902;
  wire n23904;
  wire n23905;
  wire n23906;
  wire n23908;
  wire n23909;
  wire n23910;
  wire n23912;
  wire n23913;
  wire n23914;
  wire n23916;
  wire n23917;
  wire n23918;
  wire n23920;
  wire n23921;
  wire n23922;
  wire n23924;
  wire n23925;
  wire n23926;
  wire n23928;
  wire n23929;
  wire n23930;
  wire n23932;
  wire n23933;
  wire n23934;
  wire n23936;
  wire n23937;
  wire n23938;
  wire n23940;
  wire n23941;
  wire n23942;
  wire n23944;
  wire n23945;
  wire n23946;
  wire n23948;
  wire n23949;
  wire n23950;
  wire n23952;
  wire n23953;
  wire n23954;
  wire n23956;
  wire n23957;
  wire n23958;
  wire n23960;
  wire n23961;
  wire n23962;
  wire n23964;
  wire n23965;
  wire n23966;
  wire n23968;
  wire n23969;
  wire n23970;
  wire n23972;
  wire n23973;
  wire n23974;
  wire n23976;
  wire n23977;
  wire n23978;
  wire n23980;
  wire n23981;
  wire n23982;
  wire n23984;
  wire n23985;
  wire n23986;
  wire n23988;
  wire n23989;
  wire n23990;
  wire n23992;
  wire n23993;
  wire n23994;
  wire n23996;
  wire n23997;
  wire n23998;
  wire n24000;
  wire n24001;
  wire n24002;
  wire n24004;
  wire n24005;
  wire n24006;
  wire n24008;
  wire n24009;
  wire n24010;
  wire n24012;
  wire n24013;
  wire n24014;
  wire n24016;
  wire n24017;
  wire n24018;
  wire n24020;
  wire n24021;
  wire n24022;
  wire n24024;
  wire n24025;
  wire n24026;
  wire n24028;
  wire n24029;
  wire n24030;
  wire n24032;
  wire n24033;
  wire n24034;
  wire n24036;
  wire n24037;
  wire n24038;
  wire n24040;
  wire n24041;
  wire n24042;
  wire n24044;
  wire n24045;
  wire n24046;
  wire n24048;
  wire n24049;
  wire n24050;
  wire n24052;
  wire n24053;
  wire n24054;
  wire [63:0] n24060;
  wire [59:0] n24061;
  reg [59:0] n24062;
  assign bus_dout = n24060;
  assign dout = dout_buffer;
  assign dout_buffer = n24062;
  assign adri = 7'b0001011;
  assign n23746 = bus_adr == adri;
  assign n23747 = bus_wren & n23746;
  assign n23748 = bus_din[0];
  assign n23749 = bus_din[1];
  assign n23750 = bus_din[2];
  assign n23751 = bus_din[3];
  assign n23752 = bus_din[4];
  assign n23753 = bus_din[5];
  assign n23754 = bus_din[6];
  assign n23755 = bus_din[7];
  assign n23756 = bus_din[8];
  assign n23757 = bus_din[9];
  assign n23758 = bus_din[10];
  assign n23759 = bus_din[11];
  assign n23760 = bus_din[12];
  assign n23761 = bus_din[13];
  assign n23762 = bus_din[14];
  assign n23763 = bus_din[15];
  assign n23764 = bus_din[16];
  assign n23765 = bus_din[17];
  assign n23766 = bus_din[18];
  assign n23767 = bus_din[19];
  assign n23768 = bus_din[20];
  assign n23769 = bus_din[21];
  assign n23770 = bus_din[22];
  assign n23771 = bus_din[23];
  assign n23772 = bus_din[24];
  assign n23773 = bus_din[25];
  assign n23774 = bus_din[26];
  assign n23775 = bus_din[27];
  assign n23776 = bus_din[28];
  assign n23777 = bus_din[29];
  assign n23778 = bus_din[30];
  assign n23779 = bus_din[31];
  assign n23780 = bus_din[32];
  assign n23781 = bus_din[33];
  assign n23782 = bus_din[34];
  assign n23783 = bus_din[35];
  assign n23784 = bus_din[36];
  assign n23785 = bus_din[37];
  assign n23786 = bus_din[38];
  assign n23787 = bus_din[39];
  assign n23788 = bus_din[40];
  assign n23789 = bus_din[41];
  assign n23790 = bus_din[42];
  assign n23791 = bus_din[43];
  assign n23792 = bus_din[44];
  assign n23793 = bus_din[45];
  assign n23794 = bus_din[46];
  assign n23795 = bus_din[47];
  assign n23796 = bus_din[48];
  assign n23797 = bus_din[49];
  assign n23798 = bus_din[50];
  assign n23799 = bus_din[51];
  assign n23800 = bus_din[52];
  assign n23801 = bus_din[53];
  assign n23802 = bus_din[54];
  assign n23803 = bus_din[55];
  assign n23804 = bus_din[56];
  assign n23805 = bus_din[57];
  assign n23806 = bus_din[58];
  assign n23807 = bus_din[59];
  assign n23808 = {n23807, n23806, n23805, n23804, n23803, n23802, n23801, n23800, n23799, n23798, n23797, n23796, n23795, n23794, n23793, n23792, n23791, n23790, n23789, n23788, n23787, n23786, n23785, n23784, n23783, n23782, n23781, n23780, n23779, n23778, n23777, n23776, n23775, n23774, n23773, n23772, n23771, n23770, n23769, n23768, n23767, n23766, n23765, n23764, n23763, n23762, n23761, n23760, n23759, n23758, n23757, n23756, n23755, n23754, n23753, n23752, n23751, n23750, n23749, n23748};
  assign n23809 = n23747 ? n23808 : dout_buffer;
  assign n23811 = bus_rst ? 60'b000000000000000000000000000000000000000000000000000000000000 : n23809;
  assign n23816 = din[0];
  assign n23817 = bus_adr == adri;
  assign n23818 = n23817 ? n23816 : 1'b0;
  assign n23820 = din[1];
  assign n23821 = bus_adr == adri;
  assign n23822 = n23821 ? n23820 : 1'b0;
  assign n23824 = din[2];
  assign n23825 = bus_adr == adri;
  assign n23826 = n23825 ? n23824 : 1'b0;
  assign n23828 = din[3];
  assign n23829 = bus_adr == adri;
  assign n23830 = n23829 ? n23828 : 1'b0;
  assign n23832 = din[4];
  assign n23833 = bus_adr == adri;
  assign n23834 = n23833 ? n23832 : 1'b0;
  assign n23836 = din[5];
  assign n23837 = bus_adr == adri;
  assign n23838 = n23837 ? n23836 : 1'b0;
  assign n23840 = din[6];
  assign n23841 = bus_adr == adri;
  assign n23842 = n23841 ? n23840 : 1'b0;
  assign n23844 = din[7];
  assign n23845 = bus_adr == adri;
  assign n23846 = n23845 ? n23844 : 1'b0;
  assign n23848 = din[8];
  assign n23849 = bus_adr == adri;
  assign n23850 = n23849 ? n23848 : 1'b0;
  assign n23852 = din[9];
  assign n23853 = bus_adr == adri;
  assign n23854 = n23853 ? n23852 : 1'b0;
  assign n23856 = din[10];
  assign n23857 = bus_adr == adri;
  assign n23858 = n23857 ? n23856 : 1'b0;
  assign n23860 = din[11];
  assign n23861 = bus_adr == adri;
  assign n23862 = n23861 ? n23860 : 1'b0;
  assign n23864 = din[12];
  assign n23865 = bus_adr == adri;
  assign n23866 = n23865 ? n23864 : 1'b0;
  assign n23868 = din[13];
  assign n23869 = bus_adr == adri;
  assign n23870 = n23869 ? n23868 : 1'b0;
  assign n23872 = din[14];
  assign n23873 = bus_adr == adri;
  assign n23874 = n23873 ? n23872 : 1'b0;
  assign n23876 = din[15];
  assign n23877 = bus_adr == adri;
  assign n23878 = n23877 ? n23876 : 1'b0;
  assign n23880 = din[16];
  assign n23881 = bus_adr == adri;
  assign n23882 = n23881 ? n23880 : 1'b0;
  assign n23884 = din[17];
  assign n23885 = bus_adr == adri;
  assign n23886 = n23885 ? n23884 : 1'b0;
  assign n23888 = din[18];
  assign n23889 = bus_adr == adri;
  assign n23890 = n23889 ? n23888 : 1'b0;
  assign n23892 = din[19];
  assign n23893 = bus_adr == adri;
  assign n23894 = n23893 ? n23892 : 1'b0;
  assign n23896 = din[20];
  assign n23897 = bus_adr == adri;
  assign n23898 = n23897 ? n23896 : 1'b0;
  assign n23900 = din[21];
  assign n23901 = bus_adr == adri;
  assign n23902 = n23901 ? n23900 : 1'b0;
  assign n23904 = din[22];
  assign n23905 = bus_adr == adri;
  assign n23906 = n23905 ? n23904 : 1'b0;
  assign n23908 = din[23];
  assign n23909 = bus_adr == adri;
  assign n23910 = n23909 ? n23908 : 1'b0;
  assign n23912 = din[24];
  assign n23913 = bus_adr == adri;
  assign n23914 = n23913 ? n23912 : 1'b0;
  assign n23916 = din[25];
  assign n23917 = bus_adr == adri;
  assign n23918 = n23917 ? n23916 : 1'b0;
  assign n23920 = din[26];
  assign n23921 = bus_adr == adri;
  assign n23922 = n23921 ? n23920 : 1'b0;
  assign n23924 = din[27];
  assign n23925 = bus_adr == adri;
  assign n23926 = n23925 ? n23924 : 1'b0;
  assign n23928 = din[28];
  assign n23929 = bus_adr == adri;
  assign n23930 = n23929 ? n23928 : 1'b0;
  assign n23932 = din[29];
  assign n23933 = bus_adr == adri;
  assign n23934 = n23933 ? n23932 : 1'b0;
  assign n23936 = din[30];
  assign n23937 = bus_adr == adri;
  assign n23938 = n23937 ? n23936 : 1'b0;
  assign n23940 = din[31];
  assign n23941 = bus_adr == adri;
  assign n23942 = n23941 ? n23940 : 1'b0;
  assign n23944 = din[32];
  assign n23945 = bus_adr == adri;
  assign n23946 = n23945 ? n23944 : 1'b0;
  assign n23948 = din[33];
  assign n23949 = bus_adr == adri;
  assign n23950 = n23949 ? n23948 : 1'b0;
  assign n23952 = din[34];
  assign n23953 = bus_adr == adri;
  assign n23954 = n23953 ? n23952 : 1'b0;
  assign n23956 = din[35];
  assign n23957 = bus_adr == adri;
  assign n23958 = n23957 ? n23956 : 1'b0;
  assign n23960 = din[36];
  assign n23961 = bus_adr == adri;
  assign n23962 = n23961 ? n23960 : 1'b0;
  assign n23964 = din[37];
  assign n23965 = bus_adr == adri;
  assign n23966 = n23965 ? n23964 : 1'b0;
  assign n23968 = din[38];
  assign n23969 = bus_adr == adri;
  assign n23970 = n23969 ? n23968 : 1'b0;
  assign n23972 = din[39];
  assign n23973 = bus_adr == adri;
  assign n23974 = n23973 ? n23972 : 1'b0;
  assign n23976 = din[40];
  assign n23977 = bus_adr == adri;
  assign n23978 = n23977 ? n23976 : 1'b0;
  assign n23980 = din[41];
  assign n23981 = bus_adr == adri;
  assign n23982 = n23981 ? n23980 : 1'b0;
  assign n23984 = din[42];
  assign n23985 = bus_adr == adri;
  assign n23986 = n23985 ? n23984 : 1'b0;
  assign n23988 = din[43];
  assign n23989 = bus_adr == adri;
  assign n23990 = n23989 ? n23988 : 1'b0;
  assign n23992 = din[44];
  assign n23993 = bus_adr == adri;
  assign n23994 = n23993 ? n23992 : 1'b0;
  assign n23996 = din[45];
  assign n23997 = bus_adr == adri;
  assign n23998 = n23997 ? n23996 : 1'b0;
  assign n24000 = din[46];
  assign n24001 = bus_adr == adri;
  assign n24002 = n24001 ? n24000 : 1'b0;
  assign n24004 = din[47];
  assign n24005 = bus_adr == adri;
  assign n24006 = n24005 ? n24004 : 1'b0;
  assign n24008 = din[48];
  assign n24009 = bus_adr == adri;
  assign n24010 = n24009 ? n24008 : 1'b0;
  assign n24012 = din[49];
  assign n24013 = bus_adr == adri;
  assign n24014 = n24013 ? n24012 : 1'b0;
  assign n24016 = din[50];
  assign n24017 = bus_adr == adri;
  assign n24018 = n24017 ? n24016 : 1'b0;
  assign n24020 = din[51];
  assign n24021 = bus_adr == adri;
  assign n24022 = n24021 ? n24020 : 1'b0;
  assign n24024 = din[52];
  assign n24025 = bus_adr == adri;
  assign n24026 = n24025 ? n24024 : 1'b0;
  assign n24028 = din[53];
  assign n24029 = bus_adr == adri;
  assign n24030 = n24029 ? n24028 : 1'b0;
  assign n24032 = din[54];
  assign n24033 = bus_adr == adri;
  assign n24034 = n24033 ? n24032 : 1'b0;
  assign n24036 = din[55];
  assign n24037 = bus_adr == adri;
  assign n24038 = n24037 ? n24036 : 1'b0;
  assign n24040 = din[56];
  assign n24041 = bus_adr == adri;
  assign n24042 = n24041 ? n24040 : 1'b0;
  assign n24044 = din[57];
  assign n24045 = bus_adr == adri;
  assign n24046 = n24045 ? n24044 : 1'b0;
  assign n24048 = din[58];
  assign n24049 = bus_adr == adri;
  assign n24050 = n24049 ? n24048 : 1'b0;
  assign n24052 = din[59];
  assign n24053 = bus_adr == adri;
  assign n24054 = n24053 ? n24052 : 1'b0;
  assign n24060 = {1'b0, 1'b0, 1'b0, 1'b0, n24054, n24050, n24046, n24042, n24038, n24034, n24030, n24026, n24022, n24018, n24014, n24010, n24006, n24002, n23998, n23994, n23990, n23986, n23982, n23978, n23974, n23970, n23966, n23962, n23958, n23954, n23950, n23946, n23942, n23938, n23934, n23930, n23926, n23922, n23918, n23914, n23910, n23906, n23902, n23898, n23894, n23890, n23886, n23882, n23878, n23874, n23870, n23866, n23862, n23858, n23854, n23850, n23846, n23842, n23838, n23834, n23830, n23826, n23822, n23818};
  assign n24061 = ws_step ? n23811 : dout_buffer;
  always @(posedge clk)
    n24062 <= n24061;
  initial
    n24062 = 60'b000000000000000000000000000000000000000000000000000000000000;
endmodule

module wsu_ereg_112
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n23680;
  wire n23681;
  wire n23682;
  wire n23683;
  wire n23684;
  wire n23685;
  wire n23686;
  wire n23687;
  wire n23688;
  wire n23689;
  wire [7:0] n23690;
  wire [7:0] n23691;
  wire [7:0] n23693;
  wire n23699;
  wire n23700;
  wire n23701;
  wire n23703;
  wire n23704;
  wire n23705;
  wire n23707;
  wire n23708;
  wire n23709;
  wire n23711;
  wire n23712;
  wire n23713;
  wire n23715;
  wire n23716;
  wire n23717;
  wire n23719;
  wire n23720;
  wire n23721;
  wire n23723;
  wire n23724;
  wire n23725;
  wire n23727;
  wire n23728;
  wire n23729;
  wire n23731;
  wire n23732;
  wire n23733;
  wire [7:0] n23735;
  wire [7:0] n23736;
  reg [7:0] n23737;
  assign bus_dout = n23735;
  assign dout = dout_buffer;
  assign written = n23701;
  assign dout_buffer = n23737;
  assign adri = 8'b01010010;
  assign n23680 = bus_adr == adri;
  assign n23681 = bus_wren & n23680;
  assign n23682 = bus_din[0];
  assign n23683 = bus_din[1];
  assign n23684 = bus_din[2];
  assign n23685 = bus_din[3];
  assign n23686 = bus_din[4];
  assign n23687 = bus_din[5];
  assign n23688 = bus_din[6];
  assign n23689 = bus_din[7];
  assign n23690 = {n23689, n23688, n23687, n23686, n23685, n23684, n23683, n23682};
  assign n23691 = n23681 ? n23690 : dout_buffer;
  assign n23693 = bus_rst ? 8'b00000000 : n23691;
  assign n23699 = bus_adr == adri;
  assign n23700 = bus_wren & n23699;
  assign n23701 = n23700 ? 1'b1 : 1'b0;
  assign n23703 = din[0];
  assign n23704 = bus_adr == adri;
  assign n23705 = n23704 ? n23703 : 1'b0;
  assign n23707 = din[1];
  assign n23708 = bus_adr == adri;
  assign n23709 = n23708 ? n23707 : 1'b0;
  assign n23711 = din[2];
  assign n23712 = bus_adr == adri;
  assign n23713 = n23712 ? n23711 : 1'b0;
  assign n23715 = din[3];
  assign n23716 = bus_adr == adri;
  assign n23717 = n23716 ? n23715 : 1'b0;
  assign n23719 = din[4];
  assign n23720 = bus_adr == adri;
  assign n23721 = n23720 ? n23719 : 1'b0;
  assign n23723 = din[5];
  assign n23724 = bus_adr == adri;
  assign n23725 = n23724 ? n23723 : 1'b0;
  assign n23727 = din[6];
  assign n23728 = bus_adr == adri;
  assign n23729 = n23728 ? n23727 : 1'b0;
  assign n23731 = din[7];
  assign n23732 = bus_adr == adri;
  assign n23733 = n23732 ? n23731 : 1'b0;
  assign n23735 = {n23733, n23729, n23725, n23721, n23717, n23713, n23709, n23705};
  assign n23736 = ws_step ? n23693 : dout_buffer;
  always @(posedge clk)
    n23737 <= n23736;
  initial
    n23737 = 8'b00000000;
endmodule

module wsu_ereg_113
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [7:0] adri;
  wire n23628;
  wire n23629;
  wire n23630;
  wire n23631;
  wire n23632;
  wire n23633;
  wire [3:0] n23634;
  wire [3:0] n23635;
  wire [3:0] n23637;
  wire n23643;
  wire n23644;
  wire n23645;
  wire n23647;
  wire n23648;
  wire n23649;
  wire n23651;
  wire n23652;
  wire n23653;
  wire n23655;
  wire n23656;
  wire n23657;
  wire n23659;
  wire n23660;
  wire n23661;
  wire [7:0] n23667;
  wire [3:0] n23668;
  reg [3:0] n23669;
  assign bus_dout = n23667;
  assign dout = dout_buffer;
  assign written = n23645;
  assign dout_buffer = n23669;
  assign adri = 8'b01010000;
  assign n23628 = bus_adr == adri;
  assign n23629 = bus_wren & n23628;
  assign n23630 = bus_din[0];
  assign n23631 = bus_din[1];
  assign n23632 = bus_din[2];
  assign n23633 = bus_din[3];
  assign n23634 = {n23633, n23632, n23631, n23630};
  assign n23635 = n23629 ? n23634 : dout_buffer;
  assign n23637 = bus_rst ? 4'b0000 : n23635;
  assign n23643 = bus_adr == adri;
  assign n23644 = bus_wren & n23643;
  assign n23645 = n23644 ? 1'b1 : 1'b0;
  assign n23647 = din[0];
  assign n23648 = bus_adr == adri;
  assign n23649 = n23648 ? n23647 : 1'b0;
  assign n23651 = din[1];
  assign n23652 = bus_adr == adri;
  assign n23653 = n23652 ? n23651 : 1'b0;
  assign n23655 = din[2];
  assign n23656 = bus_adr == adri;
  assign n23657 = n23656 ? n23655 : 1'b0;
  assign n23659 = din[3];
  assign n23660 = bus_adr == adri;
  assign n23661 = n23660 ? n23659 : 1'b0;
  assign n23667 = {1'b0, 1'b0, 1'b0, 1'b0, n23661, n23657, n23653, n23649};
  assign n23668 = ws_step ? n23637 : dout_buffer;
  always @(posedge clk)
    n23669 <= n23668;
  initial
    n23669 = 4'b0000;
endmodule

module wsu_ereg_114
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n23560;
  wire n23561;
  wire n23562;
  wire n23563;
  wire n23564;
  wire n23565;
  wire n23566;
  wire n23567;
  wire n23568;
  wire n23569;
  wire [7:0] n23570;
  wire [7:0] n23571;
  wire [7:0] n23573;
  wire n23579;
  wire n23580;
  wire n23581;
  wire n23583;
  wire n23584;
  wire n23585;
  wire n23587;
  wire n23588;
  wire n23589;
  wire n23591;
  wire n23592;
  wire n23593;
  wire n23595;
  wire n23596;
  wire n23597;
  wire n23599;
  wire n23600;
  wire n23601;
  wire n23603;
  wire n23604;
  wire n23605;
  wire n23607;
  wire n23608;
  wire n23609;
  wire n23611;
  wire n23612;
  wire n23613;
  wire [7:0] n23615;
  wire [7:0] n23616;
  reg [7:0] n23617;
  assign bus_dout = n23615;
  assign dout = dout_buffer;
  assign written = n23581;
  assign dout_buffer = n23617;
  assign adri = 8'b01001111;
  assign n23560 = bus_adr == adri;
  assign n23561 = bus_wren & n23560;
  assign n23562 = bus_din[0];
  assign n23563 = bus_din[1];
  assign n23564 = bus_din[2];
  assign n23565 = bus_din[3];
  assign n23566 = bus_din[4];
  assign n23567 = bus_din[5];
  assign n23568 = bus_din[6];
  assign n23569 = bus_din[7];
  assign n23570 = {n23569, n23568, n23567, n23566, n23565, n23564, n23563, n23562};
  assign n23571 = n23561 ? n23570 : dout_buffer;
  assign n23573 = bus_rst ? 8'b00000000 : n23571;
  assign n23579 = bus_adr == adri;
  assign n23580 = bus_wren & n23579;
  assign n23581 = n23580 ? 1'b1 : 1'b0;
  assign n23583 = din[0];
  assign n23584 = bus_adr == adri;
  assign n23585 = n23584 ? n23583 : 1'b0;
  assign n23587 = din[1];
  assign n23588 = bus_adr == adri;
  assign n23589 = n23588 ? n23587 : 1'b0;
  assign n23591 = din[2];
  assign n23592 = bus_adr == adri;
  assign n23593 = n23592 ? n23591 : 1'b0;
  assign n23595 = din[3];
  assign n23596 = bus_adr == adri;
  assign n23597 = n23596 ? n23595 : 1'b0;
  assign n23599 = din[4];
  assign n23600 = bus_adr == adri;
  assign n23601 = n23600 ? n23599 : 1'b0;
  assign n23603 = din[5];
  assign n23604 = bus_adr == adri;
  assign n23605 = n23604 ? n23603 : 1'b0;
  assign n23607 = din[6];
  assign n23608 = bus_adr == adri;
  assign n23609 = n23608 ? n23607 : 1'b0;
  assign n23611 = din[7];
  assign n23612 = bus_adr == adri;
  assign n23613 = n23612 ? n23611 : 1'b0;
  assign n23615 = {n23613, n23609, n23605, n23601, n23597, n23593, n23589, n23585};
  assign n23616 = ws_step ? n23573 : dout_buffer;
  always @(posedge clk)
    n23617 <= n23616;
  initial
    n23617 = 8'b00000000;
endmodule

module wsu_ereg_115
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n23492;
  wire n23493;
  wire n23494;
  wire n23495;
  wire n23496;
  wire n23497;
  wire n23498;
  wire n23499;
  wire n23500;
  wire n23501;
  wire [7:0] n23502;
  wire [7:0] n23503;
  wire [7:0] n23505;
  wire n23511;
  wire n23512;
  wire n23513;
  wire n23515;
  wire n23516;
  wire n23517;
  wire n23519;
  wire n23520;
  wire n23521;
  wire n23523;
  wire n23524;
  wire n23525;
  wire n23527;
  wire n23528;
  wire n23529;
  wire n23531;
  wire n23532;
  wire n23533;
  wire n23535;
  wire n23536;
  wire n23537;
  wire n23539;
  wire n23540;
  wire n23541;
  wire n23543;
  wire n23544;
  wire n23545;
  wire [7:0] n23547;
  wire [7:0] n23548;
  reg [7:0] n23549;
  assign bus_dout = n23547;
  assign dout = dout_buffer;
  assign written = n23513;
  assign dout_buffer = n23549;
  assign adri = 8'b01001110;
  assign n23492 = bus_adr == adri;
  assign n23493 = bus_wren & n23492;
  assign n23494 = bus_din[0];
  assign n23495 = bus_din[1];
  assign n23496 = bus_din[2];
  assign n23497 = bus_din[3];
  assign n23498 = bus_din[4];
  assign n23499 = bus_din[5];
  assign n23500 = bus_din[6];
  assign n23501 = bus_din[7];
  assign n23502 = {n23501, n23500, n23499, n23498, n23497, n23496, n23495, n23494};
  assign n23503 = n23493 ? n23502 : dout_buffer;
  assign n23505 = bus_rst ? 8'b00000000 : n23503;
  assign n23511 = bus_adr == adri;
  assign n23512 = bus_wren & n23511;
  assign n23513 = n23512 ? 1'b1 : 1'b0;
  assign n23515 = din[0];
  assign n23516 = bus_adr == adri;
  assign n23517 = n23516 ? n23515 : 1'b0;
  assign n23519 = din[1];
  assign n23520 = bus_adr == adri;
  assign n23521 = n23520 ? n23519 : 1'b0;
  assign n23523 = din[2];
  assign n23524 = bus_adr == adri;
  assign n23525 = n23524 ? n23523 : 1'b0;
  assign n23527 = din[3];
  assign n23528 = bus_adr == adri;
  assign n23529 = n23528 ? n23527 : 1'b0;
  assign n23531 = din[4];
  assign n23532 = bus_adr == adri;
  assign n23533 = n23532 ? n23531 : 1'b0;
  assign n23535 = din[5];
  assign n23536 = bus_adr == adri;
  assign n23537 = n23536 ? n23535 : 1'b0;
  assign n23539 = din[6];
  assign n23540 = bus_adr == adri;
  assign n23541 = n23540 ? n23539 : 1'b0;
  assign n23543 = din[7];
  assign n23544 = bus_adr == adri;
  assign n23545 = n23544 ? n23543 : 1'b0;
  assign n23547 = {n23545, n23541, n23537, n23533, n23529, n23525, n23521, n23517};
  assign n23548 = ws_step ? n23505 : dout_buffer;
  always @(posedge clk)
    n23549 <= n23548;
  initial
    n23549 = 8'b00000000;
endmodule

module wsu_ereg_116
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [7:0] adri;
  wire n23440;
  wire n23441;
  wire n23442;
  wire n23443;
  wire n23444;
  wire n23445;
  wire [3:0] n23446;
  wire [3:0] n23447;
  wire [3:0] n23449;
  wire n23455;
  wire n23456;
  wire n23457;
  wire n23459;
  wire n23460;
  wire n23461;
  wire n23463;
  wire n23464;
  wire n23465;
  wire n23467;
  wire n23468;
  wire n23469;
  wire n23471;
  wire n23472;
  wire n23473;
  wire [7:0] n23479;
  wire [3:0] n23480;
  reg [3:0] n23481;
  assign bus_dout = n23479;
  assign dout = dout_buffer;
  assign written = n23457;
  assign dout_buffer = n23481;
  assign adri = 8'b01001100;
  assign n23440 = bus_adr == adri;
  assign n23441 = bus_wren & n23440;
  assign n23442 = bus_din[0];
  assign n23443 = bus_din[1];
  assign n23444 = bus_din[2];
  assign n23445 = bus_din[3];
  assign n23446 = {n23445, n23444, n23443, n23442};
  assign n23447 = n23441 ? n23446 : dout_buffer;
  assign n23449 = bus_rst ? 4'b0000 : n23447;
  assign n23455 = bus_adr == adri;
  assign n23456 = bus_wren & n23455;
  assign n23457 = n23456 ? 1'b1 : 1'b0;
  assign n23459 = din[0];
  assign n23460 = bus_adr == adri;
  assign n23461 = n23460 ? n23459 : 1'b0;
  assign n23463 = din[1];
  assign n23464 = bus_adr == adri;
  assign n23465 = n23464 ? n23463 : 1'b0;
  assign n23467 = din[2];
  assign n23468 = bus_adr == adri;
  assign n23469 = n23468 ? n23467 : 1'b0;
  assign n23471 = din[3];
  assign n23472 = bus_adr == adri;
  assign n23473 = n23472 ? n23471 : 1'b0;
  assign n23479 = {1'b0, 1'b0, 1'b0, 1'b0, n23473, n23469, n23465, n23461};
  assign n23480 = ws_step ? n23449 : dout_buffer;
  always @(posedge clk)
    n23481 <= n23480;
  initial
    n23481 = 4'b0000;
endmodule

module wsu_ereg_117
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n23372;
  wire n23373;
  wire n23374;
  wire n23375;
  wire n23376;
  wire n23377;
  wire n23378;
  wire n23379;
  wire n23380;
  wire n23381;
  wire [7:0] n23382;
  wire [7:0] n23383;
  wire [7:0] n23385;
  wire n23391;
  wire n23392;
  wire n23393;
  wire n23395;
  wire n23396;
  wire n23397;
  wire n23399;
  wire n23400;
  wire n23401;
  wire n23403;
  wire n23404;
  wire n23405;
  wire n23407;
  wire n23408;
  wire n23409;
  wire n23411;
  wire n23412;
  wire n23413;
  wire n23415;
  wire n23416;
  wire n23417;
  wire n23419;
  wire n23420;
  wire n23421;
  wire n23423;
  wire n23424;
  wire n23425;
  wire [7:0] n23427;
  wire [7:0] n23428;
  reg [7:0] n23429;
  assign bus_dout = n23427;
  assign dout = dout_buffer;
  assign written = n23393;
  assign dout_buffer = n23429;
  assign adri = 8'b01001011;
  assign n23372 = bus_adr == adri;
  assign n23373 = bus_wren & n23372;
  assign n23374 = bus_din[0];
  assign n23375 = bus_din[1];
  assign n23376 = bus_din[2];
  assign n23377 = bus_din[3];
  assign n23378 = bus_din[4];
  assign n23379 = bus_din[5];
  assign n23380 = bus_din[6];
  assign n23381 = bus_din[7];
  assign n23382 = {n23381, n23380, n23379, n23378, n23377, n23376, n23375, n23374};
  assign n23383 = n23373 ? n23382 : dout_buffer;
  assign n23385 = bus_rst ? 8'b00000000 : n23383;
  assign n23391 = bus_adr == adri;
  assign n23392 = bus_wren & n23391;
  assign n23393 = n23392 ? 1'b1 : 1'b0;
  assign n23395 = din[0];
  assign n23396 = bus_adr == adri;
  assign n23397 = n23396 ? n23395 : 1'b0;
  assign n23399 = din[1];
  assign n23400 = bus_adr == adri;
  assign n23401 = n23400 ? n23399 : 1'b0;
  assign n23403 = din[2];
  assign n23404 = bus_adr == adri;
  assign n23405 = n23404 ? n23403 : 1'b0;
  assign n23407 = din[3];
  assign n23408 = bus_adr == adri;
  assign n23409 = n23408 ? n23407 : 1'b0;
  assign n23411 = din[4];
  assign n23412 = bus_adr == adri;
  assign n23413 = n23412 ? n23411 : 1'b0;
  assign n23415 = din[5];
  assign n23416 = bus_adr == adri;
  assign n23417 = n23416 ? n23415 : 1'b0;
  assign n23419 = din[6];
  assign n23420 = bus_adr == adri;
  assign n23421 = n23420 ? n23419 : 1'b0;
  assign n23423 = din[7];
  assign n23424 = bus_adr == adri;
  assign n23425 = n23424 ? n23423 : 1'b0;
  assign n23427 = {n23425, n23421, n23417, n23413, n23409, n23405, n23401, n23397};
  assign n23428 = ws_step ? n23385 : dout_buffer;
  always @(posedge clk)
    n23429 <= n23428;
  initial
    n23429 = 8'b00000000;
endmodule

module wsu_ereg_118
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n23304;
  wire n23305;
  wire n23306;
  wire n23307;
  wire n23308;
  wire n23309;
  wire n23310;
  wire n23311;
  wire n23312;
  wire n23313;
  wire [7:0] n23314;
  wire [7:0] n23315;
  wire [7:0] n23317;
  wire n23323;
  wire n23324;
  wire n23325;
  wire n23327;
  wire n23328;
  wire n23329;
  wire n23331;
  wire n23332;
  wire n23333;
  wire n23335;
  wire n23336;
  wire n23337;
  wire n23339;
  wire n23340;
  wire n23341;
  wire n23343;
  wire n23344;
  wire n23345;
  wire n23347;
  wire n23348;
  wire n23349;
  wire n23351;
  wire n23352;
  wire n23353;
  wire n23355;
  wire n23356;
  wire n23357;
  wire [7:0] n23359;
  wire [7:0] n23360;
  reg [7:0] n23361;
  assign bus_dout = n23359;
  assign dout = dout_buffer;
  assign written = n23325;
  assign dout_buffer = n23361;
  assign adri = 8'b01001010;
  assign n23304 = bus_adr == adri;
  assign n23305 = bus_wren & n23304;
  assign n23306 = bus_din[0];
  assign n23307 = bus_din[1];
  assign n23308 = bus_din[2];
  assign n23309 = bus_din[3];
  assign n23310 = bus_din[4];
  assign n23311 = bus_din[5];
  assign n23312 = bus_din[6];
  assign n23313 = bus_din[7];
  assign n23314 = {n23313, n23312, n23311, n23310, n23309, n23308, n23307, n23306};
  assign n23315 = n23305 ? n23314 : dout_buffer;
  assign n23317 = bus_rst ? 8'b00000000 : n23315;
  assign n23323 = bus_adr == adri;
  assign n23324 = bus_wren & n23323;
  assign n23325 = n23324 ? 1'b1 : 1'b0;
  assign n23327 = din[0];
  assign n23328 = bus_adr == adri;
  assign n23329 = n23328 ? n23327 : 1'b0;
  assign n23331 = din[1];
  assign n23332 = bus_adr == adri;
  assign n23333 = n23332 ? n23331 : 1'b0;
  assign n23335 = din[2];
  assign n23336 = bus_adr == adri;
  assign n23337 = n23336 ? n23335 : 1'b0;
  assign n23339 = din[3];
  assign n23340 = bus_adr == adri;
  assign n23341 = n23340 ? n23339 : 1'b0;
  assign n23343 = din[4];
  assign n23344 = bus_adr == adri;
  assign n23345 = n23344 ? n23343 : 1'b0;
  assign n23347 = din[5];
  assign n23348 = bus_adr == adri;
  assign n23349 = n23348 ? n23347 : 1'b0;
  assign n23351 = din[6];
  assign n23352 = bus_adr == adri;
  assign n23353 = n23352 ? n23351 : 1'b0;
  assign n23355 = din[7];
  assign n23356 = bus_adr == adri;
  assign n23357 = n23356 ? n23355 : 1'b0;
  assign n23359 = {n23357, n23353, n23349, n23345, n23341, n23337, n23333, n23329};
  assign n23360 = ws_step ? n23317 : dout_buffer;
  always @(posedge clk)
    n23361 <= n23360;
  initial
    n23361 = 8'b00000000;
endmodule

module wsu_ereg_119
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n23236;
  wire n23237;
  wire n23238;
  wire n23239;
  wire n23240;
  wire n23241;
  wire n23242;
  wire n23243;
  wire n23244;
  wire n23245;
  wire [7:0] n23246;
  wire [7:0] n23247;
  wire [7:0] n23249;
  wire n23255;
  wire n23256;
  wire n23257;
  wire n23259;
  wire n23260;
  wire n23261;
  wire n23263;
  wire n23264;
  wire n23265;
  wire n23267;
  wire n23268;
  wire n23269;
  wire n23271;
  wire n23272;
  wire n23273;
  wire n23275;
  wire n23276;
  wire n23277;
  wire n23279;
  wire n23280;
  wire n23281;
  wire n23283;
  wire n23284;
  wire n23285;
  wire n23287;
  wire n23288;
  wire n23289;
  wire [7:0] n23291;
  wire [7:0] n23292;
  reg [7:0] n23293;
  assign bus_dout = n23291;
  assign dout = dout_buffer;
  assign written = n23257;
  assign dout_buffer = n23293;
  assign adri = 8'b01001000;
  assign n23236 = bus_adr == adri;
  assign n23237 = bus_wren & n23236;
  assign n23238 = bus_din[0];
  assign n23239 = bus_din[1];
  assign n23240 = bus_din[2];
  assign n23241 = bus_din[3];
  assign n23242 = bus_din[4];
  assign n23243 = bus_din[5];
  assign n23244 = bus_din[6];
  assign n23245 = bus_din[7];
  assign n23246 = {n23245, n23244, n23243, n23242, n23241, n23240, n23239, n23238};
  assign n23247 = n23237 ? n23246 : dout_buffer;
  assign n23249 = bus_rst ? 8'b00000000 : n23247;
  assign n23255 = bus_adr == adri;
  assign n23256 = bus_wren & n23255;
  assign n23257 = n23256 ? 1'b1 : 1'b0;
  assign n23259 = din[0];
  assign n23260 = bus_adr == adri;
  assign n23261 = n23260 ? n23259 : 1'b0;
  assign n23263 = din[1];
  assign n23264 = bus_adr == adri;
  assign n23265 = n23264 ? n23263 : 1'b0;
  assign n23267 = din[2];
  assign n23268 = bus_adr == adri;
  assign n23269 = n23268 ? n23267 : 1'b0;
  assign n23271 = din[3];
  assign n23272 = bus_adr == adri;
  assign n23273 = n23272 ? n23271 : 1'b0;
  assign n23275 = din[4];
  assign n23276 = bus_adr == adri;
  assign n23277 = n23276 ? n23275 : 1'b0;
  assign n23279 = din[5];
  assign n23280 = bus_adr == adri;
  assign n23281 = n23280 ? n23279 : 1'b0;
  assign n23283 = din[6];
  assign n23284 = bus_adr == adri;
  assign n23285 = n23284 ? n23283 : 1'b0;
  assign n23287 = din[7];
  assign n23288 = bus_adr == adri;
  assign n23289 = n23288 ? n23287 : 1'b0;
  assign n23291 = {n23289, n23285, n23281, n23277, n23273, n23269, n23265, n23261};
  assign n23292 = ws_step ? n23249 : dout_buffer;
  always @(posedge clk)
    n23293 <= n23292;
  initial
    n23293 = 8'b00000000;
endmodule

module wsu_ereg_120
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n23168;
  wire n23169;
  wire n23170;
  wire n23171;
  wire n23172;
  wire n23173;
  wire n23174;
  wire n23175;
  wire n23176;
  wire n23177;
  wire [7:0] n23178;
  wire [7:0] n23179;
  wire [7:0] n23181;
  wire n23187;
  wire n23188;
  wire n23189;
  wire n23191;
  wire n23192;
  wire n23193;
  wire n23195;
  wire n23196;
  wire n23197;
  wire n23199;
  wire n23200;
  wire n23201;
  wire n23203;
  wire n23204;
  wire n23205;
  wire n23207;
  wire n23208;
  wire n23209;
  wire n23211;
  wire n23212;
  wire n23213;
  wire n23215;
  wire n23216;
  wire n23217;
  wire n23219;
  wire n23220;
  wire n23221;
  wire [7:0] n23223;
  wire [7:0] n23224;
  reg [7:0] n23225;
  assign bus_dout = n23223;
  assign dout = dout_buffer;
  assign written = n23189;
  assign dout_buffer = n23225;
  assign adri = 8'b01000111;
  assign n23168 = bus_adr == adri;
  assign n23169 = bus_wren & n23168;
  assign n23170 = bus_din[0];
  assign n23171 = bus_din[1];
  assign n23172 = bus_din[2];
  assign n23173 = bus_din[3];
  assign n23174 = bus_din[4];
  assign n23175 = bus_din[5];
  assign n23176 = bus_din[6];
  assign n23177 = bus_din[7];
  assign n23178 = {n23177, n23176, n23175, n23174, n23173, n23172, n23171, n23170};
  assign n23179 = n23169 ? n23178 : dout_buffer;
  assign n23181 = bus_rst ? 8'b00000000 : n23179;
  assign n23187 = bus_adr == adri;
  assign n23188 = bus_wren & n23187;
  assign n23189 = n23188 ? 1'b1 : 1'b0;
  assign n23191 = din[0];
  assign n23192 = bus_adr == adri;
  assign n23193 = n23192 ? n23191 : 1'b0;
  assign n23195 = din[1];
  assign n23196 = bus_adr == adri;
  assign n23197 = n23196 ? n23195 : 1'b0;
  assign n23199 = din[2];
  assign n23200 = bus_adr == adri;
  assign n23201 = n23200 ? n23199 : 1'b0;
  assign n23203 = din[3];
  assign n23204 = bus_adr == adri;
  assign n23205 = n23204 ? n23203 : 1'b0;
  assign n23207 = din[4];
  assign n23208 = bus_adr == adri;
  assign n23209 = n23208 ? n23207 : 1'b0;
  assign n23211 = din[5];
  assign n23212 = bus_adr == adri;
  assign n23213 = n23212 ? n23211 : 1'b0;
  assign n23215 = din[6];
  assign n23216 = bus_adr == adri;
  assign n23217 = n23216 ? n23215 : 1'b0;
  assign n23219 = din[7];
  assign n23220 = bus_adr == adri;
  assign n23221 = n23220 ? n23219 : 1'b0;
  assign n23223 = {n23221, n23217, n23213, n23209, n23205, n23201, n23197, n23193};
  assign n23224 = ws_step ? n23181 : dout_buffer;
  always @(posedge clk)
    n23225 <= n23224;
  initial
    n23225 = 8'b00000000;
endmodule

module wsu_ereg_121
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n23100;
  wire n23101;
  wire n23102;
  wire n23103;
  wire n23104;
  wire n23105;
  wire n23106;
  wire n23107;
  wire n23108;
  wire n23109;
  wire [7:0] n23110;
  wire [7:0] n23111;
  wire [7:0] n23113;
  wire n23119;
  wire n23120;
  wire n23121;
  wire n23123;
  wire n23124;
  wire n23125;
  wire n23127;
  wire n23128;
  wire n23129;
  wire n23131;
  wire n23132;
  wire n23133;
  wire n23135;
  wire n23136;
  wire n23137;
  wire n23139;
  wire n23140;
  wire n23141;
  wire n23143;
  wire n23144;
  wire n23145;
  wire n23147;
  wire n23148;
  wire n23149;
  wire n23151;
  wire n23152;
  wire n23153;
  wire [7:0] n23155;
  wire [7:0] n23156;
  reg [7:0] n23157;
  assign bus_dout = n23155;
  assign dout = dout_buffer;
  assign written = n23121;
  assign dout_buffer = n23157;
  assign adri = 8'b01000110;
  assign n23100 = bus_adr == adri;
  assign n23101 = bus_wren & n23100;
  assign n23102 = bus_din[0];
  assign n23103 = bus_din[1];
  assign n23104 = bus_din[2];
  assign n23105 = bus_din[3];
  assign n23106 = bus_din[4];
  assign n23107 = bus_din[5];
  assign n23108 = bus_din[6];
  assign n23109 = bus_din[7];
  assign n23110 = {n23109, n23108, n23107, n23106, n23105, n23104, n23103, n23102};
  assign n23111 = n23101 ? n23110 : dout_buffer;
  assign n23113 = bus_rst ? 8'b00000000 : n23111;
  assign n23119 = bus_adr == adri;
  assign n23120 = bus_wren & n23119;
  assign n23121 = n23120 ? 1'b1 : 1'b0;
  assign n23123 = din[0];
  assign n23124 = bus_adr == adri;
  assign n23125 = n23124 ? n23123 : 1'b0;
  assign n23127 = din[1];
  assign n23128 = bus_adr == adri;
  assign n23129 = n23128 ? n23127 : 1'b0;
  assign n23131 = din[2];
  assign n23132 = bus_adr == adri;
  assign n23133 = n23132 ? n23131 : 1'b0;
  assign n23135 = din[3];
  assign n23136 = bus_adr == adri;
  assign n23137 = n23136 ? n23135 : 1'b0;
  assign n23139 = din[4];
  assign n23140 = bus_adr == adri;
  assign n23141 = n23140 ? n23139 : 1'b0;
  assign n23143 = din[5];
  assign n23144 = bus_adr == adri;
  assign n23145 = n23144 ? n23143 : 1'b0;
  assign n23147 = din[6];
  assign n23148 = bus_adr == adri;
  assign n23149 = n23148 ? n23147 : 1'b0;
  assign n23151 = din[7];
  assign n23152 = bus_adr == adri;
  assign n23153 = n23152 ? n23151 : 1'b0;
  assign n23155 = {n23153, n23149, n23145, n23141, n23137, n23133, n23129, n23125};
  assign n23156 = ws_step ? n23113 : dout_buffer;
  always @(posedge clk)
    n23157 <= n23156;
  initial
    n23157 = 8'b00000000;
endmodule

module wsu_ereg_122
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n23032;
  wire n23033;
  wire n23034;
  wire n23035;
  wire n23036;
  wire n23037;
  wire n23038;
  wire n23039;
  wire n23040;
  wire n23041;
  wire [7:0] n23042;
  wire [7:0] n23043;
  wire [7:0] n23045;
  wire n23051;
  wire n23052;
  wire n23053;
  wire n23055;
  wire n23056;
  wire n23057;
  wire n23059;
  wire n23060;
  wire n23061;
  wire n23063;
  wire n23064;
  wire n23065;
  wire n23067;
  wire n23068;
  wire n23069;
  wire n23071;
  wire n23072;
  wire n23073;
  wire n23075;
  wire n23076;
  wire n23077;
  wire n23079;
  wire n23080;
  wire n23081;
  wire n23083;
  wire n23084;
  wire n23085;
  wire [7:0] n23087;
  wire [7:0] n23088;
  reg [7:0] n23089;
  assign bus_dout = n23087;
  assign dout = dout_buffer;
  assign written = n23053;
  assign dout_buffer = n23089;
  assign adri = 8'b01000101;
  assign n23032 = bus_adr == adri;
  assign n23033 = bus_wren & n23032;
  assign n23034 = bus_din[0];
  assign n23035 = bus_din[1];
  assign n23036 = bus_din[2];
  assign n23037 = bus_din[3];
  assign n23038 = bus_din[4];
  assign n23039 = bus_din[5];
  assign n23040 = bus_din[6];
  assign n23041 = bus_din[7];
  assign n23042 = {n23041, n23040, n23039, n23038, n23037, n23036, n23035, n23034};
  assign n23043 = n23033 ? n23042 : dout_buffer;
  assign n23045 = bus_rst ? 8'b00000000 : n23043;
  assign n23051 = bus_adr == adri;
  assign n23052 = bus_wren & n23051;
  assign n23053 = n23052 ? 1'b1 : 1'b0;
  assign n23055 = din[0];
  assign n23056 = bus_adr == adri;
  assign n23057 = n23056 ? n23055 : 1'b0;
  assign n23059 = din[1];
  assign n23060 = bus_adr == adri;
  assign n23061 = n23060 ? n23059 : 1'b0;
  assign n23063 = din[2];
  assign n23064 = bus_adr == adri;
  assign n23065 = n23064 ? n23063 : 1'b0;
  assign n23067 = din[3];
  assign n23068 = bus_adr == adri;
  assign n23069 = n23068 ? n23067 : 1'b0;
  assign n23071 = din[4];
  assign n23072 = bus_adr == adri;
  assign n23073 = n23072 ? n23071 : 1'b0;
  assign n23075 = din[5];
  assign n23076 = bus_adr == adri;
  assign n23077 = n23076 ? n23075 : 1'b0;
  assign n23079 = din[6];
  assign n23080 = bus_adr == adri;
  assign n23081 = n23080 ? n23079 : 1'b0;
  assign n23083 = din[7];
  assign n23084 = bus_adr == adri;
  assign n23085 = n23084 ? n23083 : 1'b0;
  assign n23087 = {n23085, n23081, n23077, n23073, n23069, n23065, n23061, n23057};
  assign n23088 = ws_step ? n23045 : dout_buffer;
  always @(posedge clk)
    n23089 <= n23088;
  initial
    n23089 = 8'b00000000;
endmodule

module wsu_ereg_123
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n22964;
  wire n22965;
  wire n22966;
  wire n22967;
  wire n22968;
  wire n22969;
  wire n22970;
  wire n22971;
  wire n22972;
  wire n22973;
  wire [7:0] n22974;
  wire [7:0] n22975;
  wire [7:0] n22977;
  wire n22983;
  wire n22984;
  wire n22985;
  wire n22987;
  wire n22988;
  wire n22989;
  wire n22991;
  wire n22992;
  wire n22993;
  wire n22995;
  wire n22996;
  wire n22997;
  wire n22999;
  wire n23000;
  wire n23001;
  wire n23003;
  wire n23004;
  wire n23005;
  wire n23007;
  wire n23008;
  wire n23009;
  wire n23011;
  wire n23012;
  wire n23013;
  wire n23015;
  wire n23016;
  wire n23017;
  wire [7:0] n23019;
  wire [7:0] n23020;
  reg [7:0] n23021;
  assign bus_dout = n23019;
  assign dout = dout_buffer;
  assign written = n22985;
  assign dout_buffer = n23021;
  assign adri = 8'b01000100;
  assign n22964 = bus_adr == adri;
  assign n22965 = bus_wren & n22964;
  assign n22966 = bus_din[0];
  assign n22967 = bus_din[1];
  assign n22968 = bus_din[2];
  assign n22969 = bus_din[3];
  assign n22970 = bus_din[4];
  assign n22971 = bus_din[5];
  assign n22972 = bus_din[6];
  assign n22973 = bus_din[7];
  assign n22974 = {n22973, n22972, n22971, n22970, n22969, n22968, n22967, n22966};
  assign n22975 = n22965 ? n22974 : dout_buffer;
  assign n22977 = bus_rst ? 8'b00000000 : n22975;
  assign n22983 = bus_adr == adri;
  assign n22984 = bus_wren & n22983;
  assign n22985 = n22984 ? 1'b1 : 1'b0;
  assign n22987 = din[0];
  assign n22988 = bus_adr == adri;
  assign n22989 = n22988 ? n22987 : 1'b0;
  assign n22991 = din[1];
  assign n22992 = bus_adr == adri;
  assign n22993 = n22992 ? n22991 : 1'b0;
  assign n22995 = din[2];
  assign n22996 = bus_adr == adri;
  assign n22997 = n22996 ? n22995 : 1'b0;
  assign n22999 = din[3];
  assign n23000 = bus_adr == adri;
  assign n23001 = n23000 ? n22999 : 1'b0;
  assign n23003 = din[4];
  assign n23004 = bus_adr == adri;
  assign n23005 = n23004 ? n23003 : 1'b0;
  assign n23007 = din[5];
  assign n23008 = bus_adr == adri;
  assign n23009 = n23008 ? n23007 : 1'b0;
  assign n23011 = din[6];
  assign n23012 = bus_adr == adri;
  assign n23013 = n23012 ? n23011 : 1'b0;
  assign n23015 = din[7];
  assign n23016 = bus_adr == adri;
  assign n23017 = n23016 ? n23015 : 1'b0;
  assign n23019 = {n23017, n23013, n23009, n23005, n23001, n22997, n22993, n22989};
  assign n23020 = ws_step ? n22977 : dout_buffer;
  always @(posedge clk)
    n23021 <= n23020;
  initial
    n23021 = 8'b00000000;
endmodule

module wsu_ereg_124
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [7:0] adri;
  wire n22912;
  wire n22913;
  wire n22914;
  wire n22915;
  wire n22916;
  wire n22917;
  wire [3:0] n22918;
  wire [3:0] n22919;
  wire [3:0] n22921;
  wire n22927;
  wire n22928;
  wire n22929;
  wire n22931;
  wire n22932;
  wire n22933;
  wire n22935;
  wire n22936;
  wire n22937;
  wire n22939;
  wire n22940;
  wire n22941;
  wire n22943;
  wire n22944;
  wire n22945;
  wire [7:0] n22951;
  wire [3:0] n22952;
  reg [3:0] n22953;
  assign bus_dout = n22951;
  assign dout = dout_buffer;
  assign written = n22929;
  assign dout_buffer = n22953;
  assign adri = 8'b01000010;
  assign n22912 = bus_adr == adri;
  assign n22913 = bus_wren & n22912;
  assign n22914 = bus_din[0];
  assign n22915 = bus_din[1];
  assign n22916 = bus_din[2];
  assign n22917 = bus_din[3];
  assign n22918 = {n22917, n22916, n22915, n22914};
  assign n22919 = n22913 ? n22918 : dout_buffer;
  assign n22921 = bus_rst ? 4'b0000 : n22919;
  assign n22927 = bus_adr == adri;
  assign n22928 = bus_wren & n22927;
  assign n22929 = n22928 ? 1'b1 : 1'b0;
  assign n22931 = din[0];
  assign n22932 = bus_adr == adri;
  assign n22933 = n22932 ? n22931 : 1'b0;
  assign n22935 = din[1];
  assign n22936 = bus_adr == adri;
  assign n22937 = n22936 ? n22935 : 1'b0;
  assign n22939 = din[2];
  assign n22940 = bus_adr == adri;
  assign n22941 = n22940 ? n22939 : 1'b0;
  assign n22943 = din[3];
  assign n22944 = bus_adr == adri;
  assign n22945 = n22944 ? n22943 : 1'b0;
  assign n22951 = {1'b0, 1'b0, 1'b0, 1'b0, n22945, n22941, n22937, n22933};
  assign n22952 = ws_step ? n22921 : dout_buffer;
  always @(posedge clk)
    n22953 <= n22952;
  initial
    n22953 = 4'b0000;
endmodule

module wsu_ereg_125
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n22844;
  wire n22845;
  wire n22846;
  wire n22847;
  wire n22848;
  wire n22849;
  wire n22850;
  wire n22851;
  wire n22852;
  wire n22853;
  wire [7:0] n22854;
  wire [7:0] n22855;
  wire [7:0] n22857;
  wire n22863;
  wire n22864;
  wire n22865;
  wire n22867;
  wire n22868;
  wire n22869;
  wire n22871;
  wire n22872;
  wire n22873;
  wire n22875;
  wire n22876;
  wire n22877;
  wire n22879;
  wire n22880;
  wire n22881;
  wire n22883;
  wire n22884;
  wire n22885;
  wire n22887;
  wire n22888;
  wire n22889;
  wire n22891;
  wire n22892;
  wire n22893;
  wire n22895;
  wire n22896;
  wire n22897;
  wire [7:0] n22899;
  wire [7:0] n22900;
  reg [7:0] n22901;
  assign bus_dout = n22899;
  assign dout = dout_buffer;
  assign written = n22865;
  assign dout_buffer = n22901;
  assign adri = 8'b01000001;
  assign n22844 = bus_adr == adri;
  assign n22845 = bus_wren & n22844;
  assign n22846 = bus_din[0];
  assign n22847 = bus_din[1];
  assign n22848 = bus_din[2];
  assign n22849 = bus_din[3];
  assign n22850 = bus_din[4];
  assign n22851 = bus_din[5];
  assign n22852 = bus_din[6];
  assign n22853 = bus_din[7];
  assign n22854 = {n22853, n22852, n22851, n22850, n22849, n22848, n22847, n22846};
  assign n22855 = n22845 ? n22854 : dout_buffer;
  assign n22857 = bus_rst ? 8'b00000000 : n22855;
  assign n22863 = bus_adr == adri;
  assign n22864 = bus_wren & n22863;
  assign n22865 = n22864 ? 1'b1 : 1'b0;
  assign n22867 = din[0];
  assign n22868 = bus_adr == adri;
  assign n22869 = n22868 ? n22867 : 1'b0;
  assign n22871 = din[1];
  assign n22872 = bus_adr == adri;
  assign n22873 = n22872 ? n22871 : 1'b0;
  assign n22875 = din[2];
  assign n22876 = bus_adr == adri;
  assign n22877 = n22876 ? n22875 : 1'b0;
  assign n22879 = din[3];
  assign n22880 = bus_adr == adri;
  assign n22881 = n22880 ? n22879 : 1'b0;
  assign n22883 = din[4];
  assign n22884 = bus_adr == adri;
  assign n22885 = n22884 ? n22883 : 1'b0;
  assign n22887 = din[5];
  assign n22888 = bus_adr == adri;
  assign n22889 = n22888 ? n22887 : 1'b0;
  assign n22891 = din[6];
  assign n22892 = bus_adr == adri;
  assign n22893 = n22892 ? n22891 : 1'b0;
  assign n22895 = din[7];
  assign n22896 = bus_adr == adri;
  assign n22897 = n22896 ? n22895 : 1'b0;
  assign n22899 = {n22897, n22893, n22889, n22885, n22881, n22877, n22873, n22869};
  assign n22900 = ws_step ? n22857 : dout_buffer;
  always @(posedge clk)
    n22901 <= n22900;
  initial
    n22901 = 8'b00000000;
endmodule

module wsu_ereg_126
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n22776;
  wire n22777;
  wire n22778;
  wire n22779;
  wire n22780;
  wire n22781;
  wire n22782;
  wire n22783;
  wire n22784;
  wire n22785;
  wire [7:0] n22786;
  wire [7:0] n22787;
  wire [7:0] n22789;
  wire n22795;
  wire n22796;
  wire n22797;
  wire n22799;
  wire n22800;
  wire n22801;
  wire n22803;
  wire n22804;
  wire n22805;
  wire n22807;
  wire n22808;
  wire n22809;
  wire n22811;
  wire n22812;
  wire n22813;
  wire n22815;
  wire n22816;
  wire n22817;
  wire n22819;
  wire n22820;
  wire n22821;
  wire n22823;
  wire n22824;
  wire n22825;
  wire n22827;
  wire n22828;
  wire n22829;
  wire [7:0] n22831;
  wire [7:0] n22832;
  reg [7:0] n22833;
  assign bus_dout = n22831;
  assign dout = dout_buffer;
  assign written = n22797;
  assign dout_buffer = n22833;
  assign adri = 8'b01000000;
  assign n22776 = bus_adr == adri;
  assign n22777 = bus_wren & n22776;
  assign n22778 = bus_din[0];
  assign n22779 = bus_din[1];
  assign n22780 = bus_din[2];
  assign n22781 = bus_din[3];
  assign n22782 = bus_din[4];
  assign n22783 = bus_din[5];
  assign n22784 = bus_din[6];
  assign n22785 = bus_din[7];
  assign n22786 = {n22785, n22784, n22783, n22782, n22781, n22780, n22779, n22778};
  assign n22787 = n22777 ? n22786 : dout_buffer;
  assign n22789 = bus_rst ? 8'b00000000 : n22787;
  assign n22795 = bus_adr == adri;
  assign n22796 = bus_wren & n22795;
  assign n22797 = n22796 ? 1'b1 : 1'b0;
  assign n22799 = din[0];
  assign n22800 = bus_adr == adri;
  assign n22801 = n22800 ? n22799 : 1'b0;
  assign n22803 = din[1];
  assign n22804 = bus_adr == adri;
  assign n22805 = n22804 ? n22803 : 1'b0;
  assign n22807 = din[2];
  assign n22808 = bus_adr == adri;
  assign n22809 = n22808 ? n22807 : 1'b0;
  assign n22811 = din[3];
  assign n22812 = bus_adr == adri;
  assign n22813 = n22812 ? n22811 : 1'b0;
  assign n22815 = din[4];
  assign n22816 = bus_adr == adri;
  assign n22817 = n22816 ? n22815 : 1'b0;
  assign n22819 = din[5];
  assign n22820 = bus_adr == adri;
  assign n22821 = n22820 ? n22819 : 1'b0;
  assign n22823 = din[6];
  assign n22824 = bus_adr == adri;
  assign n22825 = n22824 ? n22823 : 1'b0;
  assign n22827 = din[7];
  assign n22828 = bus_adr == adri;
  assign n22829 = n22828 ? n22827 : 1'b0;
  assign n22831 = {n22829, n22825, n22821, n22817, n22813, n22809, n22805, n22801};
  assign n22832 = ws_step ? n22789 : dout_buffer;
  always @(posedge clk)
    n22833 <= n22832;
  initial
    n22833 = 8'b00000000;
endmodule

module wsu_ereg_ss_11
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [31:0] din,
   output [31:0] dout);
  wire [31:0] dout_buffer;
  wire [6:0] adri;
  wire n22183;
  wire n22184;
  wire n22185;
  wire n22186;
  wire n22187;
  wire n22188;
  wire n22189;
  wire n22190;
  wire n22191;
  wire n22192;
  wire n22193;
  wire n22194;
  wire n22195;
  wire n22196;
  wire n22197;
  wire n22198;
  wire n22199;
  wire n22200;
  wire n22201;
  wire n22202;
  wire n22203;
  wire n22204;
  wire n22205;
  wire n22206;
  wire n22207;
  wire n22208;
  wire n22209;
  wire n22210;
  wire n22211;
  wire n22212;
  wire n22213;
  wire n22214;
  wire n22215;
  wire n22216;
  wire [31:0] n22217;
  wire [31:0] n22218;
  wire [31:0] n22220;
  wire n22225;
  wire n22226;
  wire n22227;
  wire n22229;
  wire n22230;
  wire n22231;
  wire n22233;
  wire n22234;
  wire n22235;
  wire n22237;
  wire n22238;
  wire n22239;
  wire n22241;
  wire n22242;
  wire n22243;
  wire n22245;
  wire n22246;
  wire n22247;
  wire n22249;
  wire n22250;
  wire n22251;
  wire n22253;
  wire n22254;
  wire n22255;
  wire n22257;
  wire n22258;
  wire n22259;
  wire n22261;
  wire n22262;
  wire n22263;
  wire n22265;
  wire n22266;
  wire n22267;
  wire n22269;
  wire n22270;
  wire n22271;
  wire n22273;
  wire n22274;
  wire n22275;
  wire n22277;
  wire n22278;
  wire n22279;
  wire n22281;
  wire n22282;
  wire n22283;
  wire n22285;
  wire n22286;
  wire n22287;
  wire n22289;
  wire n22290;
  wire n22291;
  wire n22293;
  wire n22294;
  wire n22295;
  wire n22297;
  wire n22298;
  wire n22299;
  wire n22301;
  wire n22302;
  wire n22303;
  wire n22305;
  wire n22306;
  wire n22307;
  wire n22309;
  wire n22310;
  wire n22311;
  wire n22313;
  wire n22314;
  wire n22315;
  wire n22317;
  wire n22318;
  wire n22319;
  wire n22321;
  wire n22322;
  wire n22323;
  wire n22325;
  wire n22326;
  wire n22327;
  wire n22329;
  wire n22330;
  wire n22331;
  wire n22333;
  wire n22334;
  wire n22335;
  wire n22337;
  wire n22338;
  wire n22339;
  wire n22341;
  wire n22342;
  wire n22343;
  wire n22345;
  wire n22346;
  wire n22347;
  wire n22349;
  wire n22350;
  wire n22351;
  wire [63:0] n22385;
  wire [31:0] n22386;
  reg [31:0] n22387;
  assign bus_dout = n22385;
  assign dout = dout_buffer;
  assign dout_buffer = n22387;
  assign adri = 7'b0000011;
  assign n22183 = bus_adr == adri;
  assign n22184 = bus_wren & n22183;
  assign n22185 = bus_din[0];
  assign n22186 = bus_din[1];
  assign n22187 = bus_din[2];
  assign n22188 = bus_din[3];
  assign n22189 = bus_din[4];
  assign n22190 = bus_din[5];
  assign n22191 = bus_din[6];
  assign n22192 = bus_din[7];
  assign n22193 = bus_din[8];
  assign n22194 = bus_din[9];
  assign n22195 = bus_din[10];
  assign n22196 = bus_din[11];
  assign n22197 = bus_din[12];
  assign n22198 = bus_din[13];
  assign n22199 = bus_din[14];
  assign n22200 = bus_din[15];
  assign n22201 = bus_din[16];
  assign n22202 = bus_din[17];
  assign n22203 = bus_din[18];
  assign n22204 = bus_din[19];
  assign n22205 = bus_din[20];
  assign n22206 = bus_din[21];
  assign n22207 = bus_din[22];
  assign n22208 = bus_din[23];
  assign n22209 = bus_din[24];
  assign n22210 = bus_din[25];
  assign n22211 = bus_din[26];
  assign n22212 = bus_din[27];
  assign n22213 = bus_din[28];
  assign n22214 = bus_din[29];
  assign n22215 = bus_din[30];
  assign n22216 = bus_din[31];
  assign n22217 = {n22216, n22215, n22214, n22213, n22212, n22211, n22210, n22209, n22208, n22207, n22206, n22205, n22204, n22203, n22202, n22201, n22200, n22199, n22198, n22197, n22196, n22195, n22194, n22193, n22192, n22191, n22190, n22189, n22188, n22187, n22186, n22185};
  assign n22218 = n22184 ? n22217 : dout_buffer;
  assign n22220 = bus_rst ? 32'b11110000000000100000000000000000 : n22218;
  assign n22225 = din[0];
  assign n22226 = bus_adr == adri;
  assign n22227 = n22226 ? n22225 : 1'b0;
  assign n22229 = din[1];
  assign n22230 = bus_adr == adri;
  assign n22231 = n22230 ? n22229 : 1'b0;
  assign n22233 = din[2];
  assign n22234 = bus_adr == adri;
  assign n22235 = n22234 ? n22233 : 1'b0;
  assign n22237 = din[3];
  assign n22238 = bus_adr == adri;
  assign n22239 = n22238 ? n22237 : 1'b0;
  assign n22241 = din[4];
  assign n22242 = bus_adr == adri;
  assign n22243 = n22242 ? n22241 : 1'b0;
  assign n22245 = din[5];
  assign n22246 = bus_adr == adri;
  assign n22247 = n22246 ? n22245 : 1'b0;
  assign n22249 = din[6];
  assign n22250 = bus_adr == adri;
  assign n22251 = n22250 ? n22249 : 1'b0;
  assign n22253 = din[7];
  assign n22254 = bus_adr == adri;
  assign n22255 = n22254 ? n22253 : 1'b0;
  assign n22257 = din[8];
  assign n22258 = bus_adr == adri;
  assign n22259 = n22258 ? n22257 : 1'b0;
  assign n22261 = din[9];
  assign n22262 = bus_adr == adri;
  assign n22263 = n22262 ? n22261 : 1'b0;
  assign n22265 = din[10];
  assign n22266 = bus_adr == adri;
  assign n22267 = n22266 ? n22265 : 1'b0;
  assign n22269 = din[11];
  assign n22270 = bus_adr == adri;
  assign n22271 = n22270 ? n22269 : 1'b0;
  assign n22273 = din[12];
  assign n22274 = bus_adr == adri;
  assign n22275 = n22274 ? n22273 : 1'b0;
  assign n22277 = din[13];
  assign n22278 = bus_adr == adri;
  assign n22279 = n22278 ? n22277 : 1'b0;
  assign n22281 = din[14];
  assign n22282 = bus_adr == adri;
  assign n22283 = n22282 ? n22281 : 1'b0;
  assign n22285 = din[15];
  assign n22286 = bus_adr == adri;
  assign n22287 = n22286 ? n22285 : 1'b0;
  assign n22289 = din[16];
  assign n22290 = bus_adr == adri;
  assign n22291 = n22290 ? n22289 : 1'b0;
  assign n22293 = din[17];
  assign n22294 = bus_adr == adri;
  assign n22295 = n22294 ? n22293 : 1'b0;
  assign n22297 = din[18];
  assign n22298 = bus_adr == adri;
  assign n22299 = n22298 ? n22297 : 1'b0;
  assign n22301 = din[19];
  assign n22302 = bus_adr == adri;
  assign n22303 = n22302 ? n22301 : 1'b0;
  assign n22305 = din[20];
  assign n22306 = bus_adr == adri;
  assign n22307 = n22306 ? n22305 : 1'b0;
  assign n22309 = din[21];
  assign n22310 = bus_adr == adri;
  assign n22311 = n22310 ? n22309 : 1'b0;
  assign n22313 = din[22];
  assign n22314 = bus_adr == adri;
  assign n22315 = n22314 ? n22313 : 1'b0;
  assign n22317 = din[23];
  assign n22318 = bus_adr == adri;
  assign n22319 = n22318 ? n22317 : 1'b0;
  assign n22321 = din[24];
  assign n22322 = bus_adr == adri;
  assign n22323 = n22322 ? n22321 : 1'b0;
  assign n22325 = din[25];
  assign n22326 = bus_adr == adri;
  assign n22327 = n22326 ? n22325 : 1'b0;
  assign n22329 = din[26];
  assign n22330 = bus_adr == adri;
  assign n22331 = n22330 ? n22329 : 1'b0;
  assign n22333 = din[27];
  assign n22334 = bus_adr == adri;
  assign n22335 = n22334 ? n22333 : 1'b0;
  assign n22337 = din[28];
  assign n22338 = bus_adr == adri;
  assign n22339 = n22338 ? n22337 : 1'b0;
  assign n22341 = din[29];
  assign n22342 = bus_adr == adri;
  assign n22343 = n22342 ? n22341 : 1'b0;
  assign n22345 = din[30];
  assign n22346 = bus_adr == adri;
  assign n22347 = n22346 ? n22345 : 1'b0;
  assign n22349 = din[31];
  assign n22350 = bus_adr == adri;
  assign n22351 = n22350 ? n22349 : 1'b0;
  assign n22385 = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, n22351, n22347, n22343, n22339, n22335, n22331, n22327, n22323, n22319, n22315, n22311, n22307, n22303, n22299, n22295, n22291, n22287, n22283, n22279, n22275, n22271, n22267, n22263, n22259, n22255, n22251, n22247, n22243, n22239, n22235, n22231, n22227};
  assign n22386 = ws_step ? n22220 : dout_buffer;
  always @(posedge clk)
    n22387 <= n22386;
  initial
    n22387 = 32'b11110000000000100000000000000000;
endmodule

module wsu_ereg_ss_12
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [63:0] din,
   output [63:0] dout);
  wire [63:0] dout_buffer;
  wire [6:0] adri;
  wire n21842;
  wire n21843;
  wire n21844;
  wire n21845;
  wire n21846;
  wire n21847;
  wire n21848;
  wire n21849;
  wire n21850;
  wire n21851;
  wire n21852;
  wire n21853;
  wire n21854;
  wire n21855;
  wire n21856;
  wire n21857;
  wire n21858;
  wire n21859;
  wire n21860;
  wire n21861;
  wire n21862;
  wire n21863;
  wire n21864;
  wire n21865;
  wire n21866;
  wire n21867;
  wire n21868;
  wire n21869;
  wire n21870;
  wire n21871;
  wire n21872;
  wire n21873;
  wire n21874;
  wire n21875;
  wire n21876;
  wire n21877;
  wire n21878;
  wire n21879;
  wire n21880;
  wire n21881;
  wire n21882;
  wire n21883;
  wire n21884;
  wire n21885;
  wire n21886;
  wire n21887;
  wire n21888;
  wire n21889;
  wire n21890;
  wire n21891;
  wire n21892;
  wire n21893;
  wire n21894;
  wire n21895;
  wire n21896;
  wire n21897;
  wire n21898;
  wire n21899;
  wire n21900;
  wire n21901;
  wire n21902;
  wire n21903;
  wire n21904;
  wire n21905;
  wire n21906;
  wire n21907;
  wire [63:0] n21908;
  wire [63:0] n21909;
  wire [63:0] n21911;
  wire n21916;
  wire n21917;
  wire n21918;
  wire n21920;
  wire n21921;
  wire n21922;
  wire n21924;
  wire n21925;
  wire n21926;
  wire n21928;
  wire n21929;
  wire n21930;
  wire n21932;
  wire n21933;
  wire n21934;
  wire n21936;
  wire n21937;
  wire n21938;
  wire n21940;
  wire n21941;
  wire n21942;
  wire n21944;
  wire n21945;
  wire n21946;
  wire n21948;
  wire n21949;
  wire n21950;
  wire n21952;
  wire n21953;
  wire n21954;
  wire n21956;
  wire n21957;
  wire n21958;
  wire n21960;
  wire n21961;
  wire n21962;
  wire n21964;
  wire n21965;
  wire n21966;
  wire n21968;
  wire n21969;
  wire n21970;
  wire n21972;
  wire n21973;
  wire n21974;
  wire n21976;
  wire n21977;
  wire n21978;
  wire n21980;
  wire n21981;
  wire n21982;
  wire n21984;
  wire n21985;
  wire n21986;
  wire n21988;
  wire n21989;
  wire n21990;
  wire n21992;
  wire n21993;
  wire n21994;
  wire n21996;
  wire n21997;
  wire n21998;
  wire n22000;
  wire n22001;
  wire n22002;
  wire n22004;
  wire n22005;
  wire n22006;
  wire n22008;
  wire n22009;
  wire n22010;
  wire n22012;
  wire n22013;
  wire n22014;
  wire n22016;
  wire n22017;
  wire n22018;
  wire n22020;
  wire n22021;
  wire n22022;
  wire n22024;
  wire n22025;
  wire n22026;
  wire n22028;
  wire n22029;
  wire n22030;
  wire n22032;
  wire n22033;
  wire n22034;
  wire n22036;
  wire n22037;
  wire n22038;
  wire n22040;
  wire n22041;
  wire n22042;
  wire n22044;
  wire n22045;
  wire n22046;
  wire n22048;
  wire n22049;
  wire n22050;
  wire n22052;
  wire n22053;
  wire n22054;
  wire n22056;
  wire n22057;
  wire n22058;
  wire n22060;
  wire n22061;
  wire n22062;
  wire n22064;
  wire n22065;
  wire n22066;
  wire n22068;
  wire n22069;
  wire n22070;
  wire n22072;
  wire n22073;
  wire n22074;
  wire n22076;
  wire n22077;
  wire n22078;
  wire n22080;
  wire n22081;
  wire n22082;
  wire n22084;
  wire n22085;
  wire n22086;
  wire n22088;
  wire n22089;
  wire n22090;
  wire n22092;
  wire n22093;
  wire n22094;
  wire n22096;
  wire n22097;
  wire n22098;
  wire n22100;
  wire n22101;
  wire n22102;
  wire n22104;
  wire n22105;
  wire n22106;
  wire n22108;
  wire n22109;
  wire n22110;
  wire n22112;
  wire n22113;
  wire n22114;
  wire n22116;
  wire n22117;
  wire n22118;
  wire n22120;
  wire n22121;
  wire n22122;
  wire n22124;
  wire n22125;
  wire n22126;
  wire n22128;
  wire n22129;
  wire n22130;
  wire n22132;
  wire n22133;
  wire n22134;
  wire n22136;
  wire n22137;
  wire n22138;
  wire n22140;
  wire n22141;
  wire n22142;
  wire n22144;
  wire n22145;
  wire n22146;
  wire n22148;
  wire n22149;
  wire n22150;
  wire n22152;
  wire n22153;
  wire n22154;
  wire n22156;
  wire n22157;
  wire n22158;
  wire n22160;
  wire n22161;
  wire n22162;
  wire n22164;
  wire n22165;
  wire n22166;
  wire n22168;
  wire n22169;
  wire n22170;
  wire [63:0] n22172;
  wire [63:0] n22173;
  reg [63:0] n22174;
  assign bus_dout = n22172;
  assign dout = dout_buffer;
  assign dout_buffer = n22174;
  assign adri = 7'b0000010;
  assign n21842 = bus_adr == adri;
  assign n21843 = bus_wren & n21842;
  assign n21844 = bus_din[0];
  assign n21845 = bus_din[1];
  assign n21846 = bus_din[2];
  assign n21847 = bus_din[3];
  assign n21848 = bus_din[4];
  assign n21849 = bus_din[5];
  assign n21850 = bus_din[6];
  assign n21851 = bus_din[7];
  assign n21852 = bus_din[8];
  assign n21853 = bus_din[9];
  assign n21854 = bus_din[10];
  assign n21855 = bus_din[11];
  assign n21856 = bus_din[12];
  assign n21857 = bus_din[13];
  assign n21858 = bus_din[14];
  assign n21859 = bus_din[15];
  assign n21860 = bus_din[16];
  assign n21861 = bus_din[17];
  assign n21862 = bus_din[18];
  assign n21863 = bus_din[19];
  assign n21864 = bus_din[20];
  assign n21865 = bus_din[21];
  assign n21866 = bus_din[22];
  assign n21867 = bus_din[23];
  assign n21868 = bus_din[24];
  assign n21869 = bus_din[25];
  assign n21870 = bus_din[26];
  assign n21871 = bus_din[27];
  assign n21872 = bus_din[28];
  assign n21873 = bus_din[29];
  assign n21874 = bus_din[30];
  assign n21875 = bus_din[31];
  assign n21876 = bus_din[32];
  assign n21877 = bus_din[33];
  assign n21878 = bus_din[34];
  assign n21879 = bus_din[35];
  assign n21880 = bus_din[36];
  assign n21881 = bus_din[37];
  assign n21882 = bus_din[38];
  assign n21883 = bus_din[39];
  assign n21884 = bus_din[40];
  assign n21885 = bus_din[41];
  assign n21886 = bus_din[42];
  assign n21887 = bus_din[43];
  assign n21888 = bus_din[44];
  assign n21889 = bus_din[45];
  assign n21890 = bus_din[46];
  assign n21891 = bus_din[47];
  assign n21892 = bus_din[48];
  assign n21893 = bus_din[49];
  assign n21894 = bus_din[50];
  assign n21895 = bus_din[51];
  assign n21896 = bus_din[52];
  assign n21897 = bus_din[53];
  assign n21898 = bus_din[54];
  assign n21899 = bus_din[55];
  assign n21900 = bus_din[56];
  assign n21901 = bus_din[57];
  assign n21902 = bus_din[58];
  assign n21903 = bus_din[59];
  assign n21904 = bus_din[60];
  assign n21905 = bus_din[61];
  assign n21906 = bus_din[62];
  assign n21907 = bus_din[63];
  assign n21908 = {n21907, n21906, n21905, n21904, n21903, n21902, n21901, n21900, n21899, n21898, n21897, n21896, n21895, n21894, n21893, n21892, n21891, n21890, n21889, n21888, n21887, n21886, n21885, n21884, n21883, n21882, n21881, n21880, n21879, n21878, n21877, n21876, n21875, n21874, n21873, n21872, n21871, n21870, n21869, n21868, n21867, n21866, n21865, n21864, n21863, n21862, n21861, n21860, n21859, n21858, n21857, n21856, n21855, n21854, n21853, n21852, n21851, n21850, n21849, n21848, n21847, n21846, n21845, n21844};
  assign n21909 = n21843 ? n21908 : dout_buffer;
  assign n21911 = bus_rst ? 64'b0000000000000000111111111111111100000000000000000000000000000000 : n21909;
  assign n21916 = din[0];
  assign n21917 = bus_adr == adri;
  assign n21918 = n21917 ? n21916 : 1'b0;
  assign n21920 = din[1];
  assign n21921 = bus_adr == adri;
  assign n21922 = n21921 ? n21920 : 1'b0;
  assign n21924 = din[2];
  assign n21925 = bus_adr == adri;
  assign n21926 = n21925 ? n21924 : 1'b0;
  assign n21928 = din[3];
  assign n21929 = bus_adr == adri;
  assign n21930 = n21929 ? n21928 : 1'b0;
  assign n21932 = din[4];
  assign n21933 = bus_adr == adri;
  assign n21934 = n21933 ? n21932 : 1'b0;
  assign n21936 = din[5];
  assign n21937 = bus_adr == adri;
  assign n21938 = n21937 ? n21936 : 1'b0;
  assign n21940 = din[6];
  assign n21941 = bus_adr == adri;
  assign n21942 = n21941 ? n21940 : 1'b0;
  assign n21944 = din[7];
  assign n21945 = bus_adr == adri;
  assign n21946 = n21945 ? n21944 : 1'b0;
  assign n21948 = din[8];
  assign n21949 = bus_adr == adri;
  assign n21950 = n21949 ? n21948 : 1'b0;
  assign n21952 = din[9];
  assign n21953 = bus_adr == adri;
  assign n21954 = n21953 ? n21952 : 1'b0;
  assign n21956 = din[10];
  assign n21957 = bus_adr == adri;
  assign n21958 = n21957 ? n21956 : 1'b0;
  assign n21960 = din[11];
  assign n21961 = bus_adr == adri;
  assign n21962 = n21961 ? n21960 : 1'b0;
  assign n21964 = din[12];
  assign n21965 = bus_adr == adri;
  assign n21966 = n21965 ? n21964 : 1'b0;
  assign n21968 = din[13];
  assign n21969 = bus_adr == adri;
  assign n21970 = n21969 ? n21968 : 1'b0;
  assign n21972 = din[14];
  assign n21973 = bus_adr == adri;
  assign n21974 = n21973 ? n21972 : 1'b0;
  assign n21976 = din[15];
  assign n21977 = bus_adr == adri;
  assign n21978 = n21977 ? n21976 : 1'b0;
  assign n21980 = din[16];
  assign n21981 = bus_adr == adri;
  assign n21982 = n21981 ? n21980 : 1'b0;
  assign n21984 = din[17];
  assign n21985 = bus_adr == adri;
  assign n21986 = n21985 ? n21984 : 1'b0;
  assign n21988 = din[18];
  assign n21989 = bus_adr == adri;
  assign n21990 = n21989 ? n21988 : 1'b0;
  assign n21992 = din[19];
  assign n21993 = bus_adr == adri;
  assign n21994 = n21993 ? n21992 : 1'b0;
  assign n21996 = din[20];
  assign n21997 = bus_adr == adri;
  assign n21998 = n21997 ? n21996 : 1'b0;
  assign n22000 = din[21];
  assign n22001 = bus_adr == adri;
  assign n22002 = n22001 ? n22000 : 1'b0;
  assign n22004 = din[22];
  assign n22005 = bus_adr == adri;
  assign n22006 = n22005 ? n22004 : 1'b0;
  assign n22008 = din[23];
  assign n22009 = bus_adr == adri;
  assign n22010 = n22009 ? n22008 : 1'b0;
  assign n22012 = din[24];
  assign n22013 = bus_adr == adri;
  assign n22014 = n22013 ? n22012 : 1'b0;
  assign n22016 = din[25];
  assign n22017 = bus_adr == adri;
  assign n22018 = n22017 ? n22016 : 1'b0;
  assign n22020 = din[26];
  assign n22021 = bus_adr == adri;
  assign n22022 = n22021 ? n22020 : 1'b0;
  assign n22024 = din[27];
  assign n22025 = bus_adr == adri;
  assign n22026 = n22025 ? n22024 : 1'b0;
  assign n22028 = din[28];
  assign n22029 = bus_adr == adri;
  assign n22030 = n22029 ? n22028 : 1'b0;
  assign n22032 = din[29];
  assign n22033 = bus_adr == adri;
  assign n22034 = n22033 ? n22032 : 1'b0;
  assign n22036 = din[30];
  assign n22037 = bus_adr == adri;
  assign n22038 = n22037 ? n22036 : 1'b0;
  assign n22040 = din[31];
  assign n22041 = bus_adr == adri;
  assign n22042 = n22041 ? n22040 : 1'b0;
  assign n22044 = din[32];
  assign n22045 = bus_adr == adri;
  assign n22046 = n22045 ? n22044 : 1'b0;
  assign n22048 = din[33];
  assign n22049 = bus_adr == adri;
  assign n22050 = n22049 ? n22048 : 1'b0;
  assign n22052 = din[34];
  assign n22053 = bus_adr == adri;
  assign n22054 = n22053 ? n22052 : 1'b0;
  assign n22056 = din[35];
  assign n22057 = bus_adr == adri;
  assign n22058 = n22057 ? n22056 : 1'b0;
  assign n22060 = din[36];
  assign n22061 = bus_adr == adri;
  assign n22062 = n22061 ? n22060 : 1'b0;
  assign n22064 = din[37];
  assign n22065 = bus_adr == adri;
  assign n22066 = n22065 ? n22064 : 1'b0;
  assign n22068 = din[38];
  assign n22069 = bus_adr == adri;
  assign n22070 = n22069 ? n22068 : 1'b0;
  assign n22072 = din[39];
  assign n22073 = bus_adr == adri;
  assign n22074 = n22073 ? n22072 : 1'b0;
  assign n22076 = din[40];
  assign n22077 = bus_adr == adri;
  assign n22078 = n22077 ? n22076 : 1'b0;
  assign n22080 = din[41];
  assign n22081 = bus_adr == adri;
  assign n22082 = n22081 ? n22080 : 1'b0;
  assign n22084 = din[42];
  assign n22085 = bus_adr == adri;
  assign n22086 = n22085 ? n22084 : 1'b0;
  assign n22088 = din[43];
  assign n22089 = bus_adr == adri;
  assign n22090 = n22089 ? n22088 : 1'b0;
  assign n22092 = din[44];
  assign n22093 = bus_adr == adri;
  assign n22094 = n22093 ? n22092 : 1'b0;
  assign n22096 = din[45];
  assign n22097 = bus_adr == adri;
  assign n22098 = n22097 ? n22096 : 1'b0;
  assign n22100 = din[46];
  assign n22101 = bus_adr == adri;
  assign n22102 = n22101 ? n22100 : 1'b0;
  assign n22104 = din[47];
  assign n22105 = bus_adr == adri;
  assign n22106 = n22105 ? n22104 : 1'b0;
  assign n22108 = din[48];
  assign n22109 = bus_adr == adri;
  assign n22110 = n22109 ? n22108 : 1'b0;
  assign n22112 = din[49];
  assign n22113 = bus_adr == adri;
  assign n22114 = n22113 ? n22112 : 1'b0;
  assign n22116 = din[50];
  assign n22117 = bus_adr == adri;
  assign n22118 = n22117 ? n22116 : 1'b0;
  assign n22120 = din[51];
  assign n22121 = bus_adr == adri;
  assign n22122 = n22121 ? n22120 : 1'b0;
  assign n22124 = din[52];
  assign n22125 = bus_adr == adri;
  assign n22126 = n22125 ? n22124 : 1'b0;
  assign n22128 = din[53];
  assign n22129 = bus_adr == adri;
  assign n22130 = n22129 ? n22128 : 1'b0;
  assign n22132 = din[54];
  assign n22133 = bus_adr == adri;
  assign n22134 = n22133 ? n22132 : 1'b0;
  assign n22136 = din[55];
  assign n22137 = bus_adr == adri;
  assign n22138 = n22137 ? n22136 : 1'b0;
  assign n22140 = din[56];
  assign n22141 = bus_adr == adri;
  assign n22142 = n22141 ? n22140 : 1'b0;
  assign n22144 = din[57];
  assign n22145 = bus_adr == adri;
  assign n22146 = n22145 ? n22144 : 1'b0;
  assign n22148 = din[58];
  assign n22149 = bus_adr == adri;
  assign n22150 = n22149 ? n22148 : 1'b0;
  assign n22152 = din[59];
  assign n22153 = bus_adr == adri;
  assign n22154 = n22153 ? n22152 : 1'b0;
  assign n22156 = din[60];
  assign n22157 = bus_adr == adri;
  assign n22158 = n22157 ? n22156 : 1'b0;
  assign n22160 = din[61];
  assign n22161 = bus_adr == adri;
  assign n22162 = n22161 ? n22160 : 1'b0;
  assign n22164 = din[62];
  assign n22165 = bus_adr == adri;
  assign n22166 = n22165 ? n22164 : 1'b0;
  assign n22168 = din[63];
  assign n22169 = bus_adr == adri;
  assign n22170 = n22169 ? n22168 : 1'b0;
  assign n22172 = {n22170, n22166, n22162, n22158, n22154, n22150, n22146, n22142, n22138, n22134, n22130, n22126, n22122, n22118, n22114, n22110, n22106, n22102, n22098, n22094, n22090, n22086, n22082, n22078, n22074, n22070, n22066, n22062, n22058, n22054, n22050, n22046, n22042, n22038, n22034, n22030, n22026, n22022, n22018, n22014, n22010, n22006, n22002, n21998, n21994, n21990, n21986, n21982, n21978, n21974, n21970, n21966, n21962, n21958, n21954, n21950, n21946, n21942, n21938, n21934, n21930, n21926, n21922, n21918};
  assign n22173 = ws_step ? n21911 : dout_buffer;
  always @(posedge clk)
    n22174 <= n22173;
  initial
    n22174 = 64'b0000000000000000111111111111111100000000000000000000000000000000;
endmodule

module wsu_ereg_ss_13
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [63:0] din,
   output [63:0] dout);
  wire [63:0] dout_buffer;
  wire [6:0] adri;
  wire n21501;
  wire n21502;
  wire n21503;
  wire n21504;
  wire n21505;
  wire n21506;
  wire n21507;
  wire n21508;
  wire n21509;
  wire n21510;
  wire n21511;
  wire n21512;
  wire n21513;
  wire n21514;
  wire n21515;
  wire n21516;
  wire n21517;
  wire n21518;
  wire n21519;
  wire n21520;
  wire n21521;
  wire n21522;
  wire n21523;
  wire n21524;
  wire n21525;
  wire n21526;
  wire n21527;
  wire n21528;
  wire n21529;
  wire n21530;
  wire n21531;
  wire n21532;
  wire n21533;
  wire n21534;
  wire n21535;
  wire n21536;
  wire n21537;
  wire n21538;
  wire n21539;
  wire n21540;
  wire n21541;
  wire n21542;
  wire n21543;
  wire n21544;
  wire n21545;
  wire n21546;
  wire n21547;
  wire n21548;
  wire n21549;
  wire n21550;
  wire n21551;
  wire n21552;
  wire n21553;
  wire n21554;
  wire n21555;
  wire n21556;
  wire n21557;
  wire n21558;
  wire n21559;
  wire n21560;
  wire n21561;
  wire n21562;
  wire n21563;
  wire n21564;
  wire n21565;
  wire n21566;
  wire [63:0] n21567;
  wire [63:0] n21568;
  wire [63:0] n21570;
  wire n21575;
  wire n21576;
  wire n21577;
  wire n21579;
  wire n21580;
  wire n21581;
  wire n21583;
  wire n21584;
  wire n21585;
  wire n21587;
  wire n21588;
  wire n21589;
  wire n21591;
  wire n21592;
  wire n21593;
  wire n21595;
  wire n21596;
  wire n21597;
  wire n21599;
  wire n21600;
  wire n21601;
  wire n21603;
  wire n21604;
  wire n21605;
  wire n21607;
  wire n21608;
  wire n21609;
  wire n21611;
  wire n21612;
  wire n21613;
  wire n21615;
  wire n21616;
  wire n21617;
  wire n21619;
  wire n21620;
  wire n21621;
  wire n21623;
  wire n21624;
  wire n21625;
  wire n21627;
  wire n21628;
  wire n21629;
  wire n21631;
  wire n21632;
  wire n21633;
  wire n21635;
  wire n21636;
  wire n21637;
  wire n21639;
  wire n21640;
  wire n21641;
  wire n21643;
  wire n21644;
  wire n21645;
  wire n21647;
  wire n21648;
  wire n21649;
  wire n21651;
  wire n21652;
  wire n21653;
  wire n21655;
  wire n21656;
  wire n21657;
  wire n21659;
  wire n21660;
  wire n21661;
  wire n21663;
  wire n21664;
  wire n21665;
  wire n21667;
  wire n21668;
  wire n21669;
  wire n21671;
  wire n21672;
  wire n21673;
  wire n21675;
  wire n21676;
  wire n21677;
  wire n21679;
  wire n21680;
  wire n21681;
  wire n21683;
  wire n21684;
  wire n21685;
  wire n21687;
  wire n21688;
  wire n21689;
  wire n21691;
  wire n21692;
  wire n21693;
  wire n21695;
  wire n21696;
  wire n21697;
  wire n21699;
  wire n21700;
  wire n21701;
  wire n21703;
  wire n21704;
  wire n21705;
  wire n21707;
  wire n21708;
  wire n21709;
  wire n21711;
  wire n21712;
  wire n21713;
  wire n21715;
  wire n21716;
  wire n21717;
  wire n21719;
  wire n21720;
  wire n21721;
  wire n21723;
  wire n21724;
  wire n21725;
  wire n21727;
  wire n21728;
  wire n21729;
  wire n21731;
  wire n21732;
  wire n21733;
  wire n21735;
  wire n21736;
  wire n21737;
  wire n21739;
  wire n21740;
  wire n21741;
  wire n21743;
  wire n21744;
  wire n21745;
  wire n21747;
  wire n21748;
  wire n21749;
  wire n21751;
  wire n21752;
  wire n21753;
  wire n21755;
  wire n21756;
  wire n21757;
  wire n21759;
  wire n21760;
  wire n21761;
  wire n21763;
  wire n21764;
  wire n21765;
  wire n21767;
  wire n21768;
  wire n21769;
  wire n21771;
  wire n21772;
  wire n21773;
  wire n21775;
  wire n21776;
  wire n21777;
  wire n21779;
  wire n21780;
  wire n21781;
  wire n21783;
  wire n21784;
  wire n21785;
  wire n21787;
  wire n21788;
  wire n21789;
  wire n21791;
  wire n21792;
  wire n21793;
  wire n21795;
  wire n21796;
  wire n21797;
  wire n21799;
  wire n21800;
  wire n21801;
  wire n21803;
  wire n21804;
  wire n21805;
  wire n21807;
  wire n21808;
  wire n21809;
  wire n21811;
  wire n21812;
  wire n21813;
  wire n21815;
  wire n21816;
  wire n21817;
  wire n21819;
  wire n21820;
  wire n21821;
  wire n21823;
  wire n21824;
  wire n21825;
  wire n21827;
  wire n21828;
  wire n21829;
  wire [63:0] n21831;
  wire [63:0] n21832;
  reg [63:0] n21833;
  assign bus_dout = n21831;
  assign dout = dout_buffer;
  assign dout_buffer = n21833;
  assign adri = 7'b0000001;
  assign n21501 = bus_adr == adri;
  assign n21502 = bus_wren & n21501;
  assign n21503 = bus_din[0];
  assign n21504 = bus_din[1];
  assign n21505 = bus_din[2];
  assign n21506 = bus_din[3];
  assign n21507 = bus_din[4];
  assign n21508 = bus_din[5];
  assign n21509 = bus_din[6];
  assign n21510 = bus_din[7];
  assign n21511 = bus_din[8];
  assign n21512 = bus_din[9];
  assign n21513 = bus_din[10];
  assign n21514 = bus_din[11];
  assign n21515 = bus_din[12];
  assign n21516 = bus_din[13];
  assign n21517 = bus_din[14];
  assign n21518 = bus_din[15];
  assign n21519 = bus_din[16];
  assign n21520 = bus_din[17];
  assign n21521 = bus_din[18];
  assign n21522 = bus_din[19];
  assign n21523 = bus_din[20];
  assign n21524 = bus_din[21];
  assign n21525 = bus_din[22];
  assign n21526 = bus_din[23];
  assign n21527 = bus_din[24];
  assign n21528 = bus_din[25];
  assign n21529 = bus_din[26];
  assign n21530 = bus_din[27];
  assign n21531 = bus_din[28];
  assign n21532 = bus_din[29];
  assign n21533 = bus_din[30];
  assign n21534 = bus_din[31];
  assign n21535 = bus_din[32];
  assign n21536 = bus_din[33];
  assign n21537 = bus_din[34];
  assign n21538 = bus_din[35];
  assign n21539 = bus_din[36];
  assign n21540 = bus_din[37];
  assign n21541 = bus_din[38];
  assign n21542 = bus_din[39];
  assign n21543 = bus_din[40];
  assign n21544 = bus_din[41];
  assign n21545 = bus_din[42];
  assign n21546 = bus_din[43];
  assign n21547 = bus_din[44];
  assign n21548 = bus_din[45];
  assign n21549 = bus_din[46];
  assign n21550 = bus_din[47];
  assign n21551 = bus_din[48];
  assign n21552 = bus_din[49];
  assign n21553 = bus_din[50];
  assign n21554 = bus_din[51];
  assign n21555 = bus_din[52];
  assign n21556 = bus_din[53];
  assign n21557 = bus_din[54];
  assign n21558 = bus_din[55];
  assign n21559 = bus_din[56];
  assign n21560 = bus_din[57];
  assign n21561 = bus_din[58];
  assign n21562 = bus_din[59];
  assign n21563 = bus_din[60];
  assign n21564 = bus_din[61];
  assign n21565 = bus_din[62];
  assign n21566 = bus_din[63];
  assign n21567 = {n21566, n21565, n21564, n21563, n21562, n21561, n21560, n21559, n21558, n21557, n21556, n21555, n21554, n21553, n21552, n21551, n21550, n21549, n21548, n21547, n21546, n21545, n21544, n21543, n21542, n21541, n21540, n21539, n21538, n21537, n21536, n21535, n21534, n21533, n21532, n21531, n21530, n21529, n21528, n21527, n21526, n21525, n21524, n21523, n21522, n21521, n21520, n21519, n21518, n21517, n21516, n21515, n21514, n21513, n21512, n21511, n21510, n21509, n21508, n21507, n21506, n21505, n21504, n21503};
  assign n21568 = n21502 ? n21567 : dout_buffer;
  assign n21570 = bus_rst ? 64'b0000000000000000000000000000000000100000000000000000000000000000 : n21568;
  assign n21575 = din[0];
  assign n21576 = bus_adr == adri;
  assign n21577 = n21576 ? n21575 : 1'b0;
  assign n21579 = din[1];
  assign n21580 = bus_adr == adri;
  assign n21581 = n21580 ? n21579 : 1'b0;
  assign n21583 = din[2];
  assign n21584 = bus_adr == adri;
  assign n21585 = n21584 ? n21583 : 1'b0;
  assign n21587 = din[3];
  assign n21588 = bus_adr == adri;
  assign n21589 = n21588 ? n21587 : 1'b0;
  assign n21591 = din[4];
  assign n21592 = bus_adr == adri;
  assign n21593 = n21592 ? n21591 : 1'b0;
  assign n21595 = din[5];
  assign n21596 = bus_adr == adri;
  assign n21597 = n21596 ? n21595 : 1'b0;
  assign n21599 = din[6];
  assign n21600 = bus_adr == adri;
  assign n21601 = n21600 ? n21599 : 1'b0;
  assign n21603 = din[7];
  assign n21604 = bus_adr == adri;
  assign n21605 = n21604 ? n21603 : 1'b0;
  assign n21607 = din[8];
  assign n21608 = bus_adr == adri;
  assign n21609 = n21608 ? n21607 : 1'b0;
  assign n21611 = din[9];
  assign n21612 = bus_adr == adri;
  assign n21613 = n21612 ? n21611 : 1'b0;
  assign n21615 = din[10];
  assign n21616 = bus_adr == adri;
  assign n21617 = n21616 ? n21615 : 1'b0;
  assign n21619 = din[11];
  assign n21620 = bus_adr == adri;
  assign n21621 = n21620 ? n21619 : 1'b0;
  assign n21623 = din[12];
  assign n21624 = bus_adr == adri;
  assign n21625 = n21624 ? n21623 : 1'b0;
  assign n21627 = din[13];
  assign n21628 = bus_adr == adri;
  assign n21629 = n21628 ? n21627 : 1'b0;
  assign n21631 = din[14];
  assign n21632 = bus_adr == adri;
  assign n21633 = n21632 ? n21631 : 1'b0;
  assign n21635 = din[15];
  assign n21636 = bus_adr == adri;
  assign n21637 = n21636 ? n21635 : 1'b0;
  assign n21639 = din[16];
  assign n21640 = bus_adr == adri;
  assign n21641 = n21640 ? n21639 : 1'b0;
  assign n21643 = din[17];
  assign n21644 = bus_adr == adri;
  assign n21645 = n21644 ? n21643 : 1'b0;
  assign n21647 = din[18];
  assign n21648 = bus_adr == adri;
  assign n21649 = n21648 ? n21647 : 1'b0;
  assign n21651 = din[19];
  assign n21652 = bus_adr == adri;
  assign n21653 = n21652 ? n21651 : 1'b0;
  assign n21655 = din[20];
  assign n21656 = bus_adr == adri;
  assign n21657 = n21656 ? n21655 : 1'b0;
  assign n21659 = din[21];
  assign n21660 = bus_adr == adri;
  assign n21661 = n21660 ? n21659 : 1'b0;
  assign n21663 = din[22];
  assign n21664 = bus_adr == adri;
  assign n21665 = n21664 ? n21663 : 1'b0;
  assign n21667 = din[23];
  assign n21668 = bus_adr == adri;
  assign n21669 = n21668 ? n21667 : 1'b0;
  assign n21671 = din[24];
  assign n21672 = bus_adr == adri;
  assign n21673 = n21672 ? n21671 : 1'b0;
  assign n21675 = din[25];
  assign n21676 = bus_adr == adri;
  assign n21677 = n21676 ? n21675 : 1'b0;
  assign n21679 = din[26];
  assign n21680 = bus_adr == adri;
  assign n21681 = n21680 ? n21679 : 1'b0;
  assign n21683 = din[27];
  assign n21684 = bus_adr == adri;
  assign n21685 = n21684 ? n21683 : 1'b0;
  assign n21687 = din[28];
  assign n21688 = bus_adr == adri;
  assign n21689 = n21688 ? n21687 : 1'b0;
  assign n21691 = din[29];
  assign n21692 = bus_adr == adri;
  assign n21693 = n21692 ? n21691 : 1'b0;
  assign n21695 = din[30];
  assign n21696 = bus_adr == adri;
  assign n21697 = n21696 ? n21695 : 1'b0;
  assign n21699 = din[31];
  assign n21700 = bus_adr == adri;
  assign n21701 = n21700 ? n21699 : 1'b0;
  assign n21703 = din[32];
  assign n21704 = bus_adr == adri;
  assign n21705 = n21704 ? n21703 : 1'b0;
  assign n21707 = din[33];
  assign n21708 = bus_adr == adri;
  assign n21709 = n21708 ? n21707 : 1'b0;
  assign n21711 = din[34];
  assign n21712 = bus_adr == adri;
  assign n21713 = n21712 ? n21711 : 1'b0;
  assign n21715 = din[35];
  assign n21716 = bus_adr == adri;
  assign n21717 = n21716 ? n21715 : 1'b0;
  assign n21719 = din[36];
  assign n21720 = bus_adr == adri;
  assign n21721 = n21720 ? n21719 : 1'b0;
  assign n21723 = din[37];
  assign n21724 = bus_adr == adri;
  assign n21725 = n21724 ? n21723 : 1'b0;
  assign n21727 = din[38];
  assign n21728 = bus_adr == adri;
  assign n21729 = n21728 ? n21727 : 1'b0;
  assign n21731 = din[39];
  assign n21732 = bus_adr == adri;
  assign n21733 = n21732 ? n21731 : 1'b0;
  assign n21735 = din[40];
  assign n21736 = bus_adr == adri;
  assign n21737 = n21736 ? n21735 : 1'b0;
  assign n21739 = din[41];
  assign n21740 = bus_adr == adri;
  assign n21741 = n21740 ? n21739 : 1'b0;
  assign n21743 = din[42];
  assign n21744 = bus_adr == adri;
  assign n21745 = n21744 ? n21743 : 1'b0;
  assign n21747 = din[43];
  assign n21748 = bus_adr == adri;
  assign n21749 = n21748 ? n21747 : 1'b0;
  assign n21751 = din[44];
  assign n21752 = bus_adr == adri;
  assign n21753 = n21752 ? n21751 : 1'b0;
  assign n21755 = din[45];
  assign n21756 = bus_adr == adri;
  assign n21757 = n21756 ? n21755 : 1'b0;
  assign n21759 = din[46];
  assign n21760 = bus_adr == adri;
  assign n21761 = n21760 ? n21759 : 1'b0;
  assign n21763 = din[47];
  assign n21764 = bus_adr == adri;
  assign n21765 = n21764 ? n21763 : 1'b0;
  assign n21767 = din[48];
  assign n21768 = bus_adr == adri;
  assign n21769 = n21768 ? n21767 : 1'b0;
  assign n21771 = din[49];
  assign n21772 = bus_adr == adri;
  assign n21773 = n21772 ? n21771 : 1'b0;
  assign n21775 = din[50];
  assign n21776 = bus_adr == adri;
  assign n21777 = n21776 ? n21775 : 1'b0;
  assign n21779 = din[51];
  assign n21780 = bus_adr == adri;
  assign n21781 = n21780 ? n21779 : 1'b0;
  assign n21783 = din[52];
  assign n21784 = bus_adr == adri;
  assign n21785 = n21784 ? n21783 : 1'b0;
  assign n21787 = din[53];
  assign n21788 = bus_adr == adri;
  assign n21789 = n21788 ? n21787 : 1'b0;
  assign n21791 = din[54];
  assign n21792 = bus_adr == adri;
  assign n21793 = n21792 ? n21791 : 1'b0;
  assign n21795 = din[55];
  assign n21796 = bus_adr == adri;
  assign n21797 = n21796 ? n21795 : 1'b0;
  assign n21799 = din[56];
  assign n21800 = bus_adr == adri;
  assign n21801 = n21800 ? n21799 : 1'b0;
  assign n21803 = din[57];
  assign n21804 = bus_adr == adri;
  assign n21805 = n21804 ? n21803 : 1'b0;
  assign n21807 = din[58];
  assign n21808 = bus_adr == adri;
  assign n21809 = n21808 ? n21807 : 1'b0;
  assign n21811 = din[59];
  assign n21812 = bus_adr == adri;
  assign n21813 = n21812 ? n21811 : 1'b0;
  assign n21815 = din[60];
  assign n21816 = bus_adr == adri;
  assign n21817 = n21816 ? n21815 : 1'b0;
  assign n21819 = din[61];
  assign n21820 = bus_adr == adri;
  assign n21821 = n21820 ? n21819 : 1'b0;
  assign n21823 = din[62];
  assign n21824 = bus_adr == adri;
  assign n21825 = n21824 ? n21823 : 1'b0;
  assign n21827 = din[63];
  assign n21828 = bus_adr == adri;
  assign n21829 = n21828 ? n21827 : 1'b0;
  assign n21831 = {n21829, n21825, n21821, n21817, n21813, n21809, n21805, n21801, n21797, n21793, n21789, n21785, n21781, n21777, n21773, n21769, n21765, n21761, n21757, n21753, n21749, n21745, n21741, n21737, n21733, n21729, n21725, n21721, n21717, n21713, n21709, n21705, n21701, n21697, n21693, n21689, n21685, n21681, n21677, n21673, n21669, n21665, n21661, n21657, n21653, n21649, n21645, n21641, n21637, n21633, n21629, n21625, n21621, n21617, n21613, n21609, n21605, n21601, n21597, n21593, n21589, n21585, n21581, n21577};
  assign n21832 = ws_step ? n21570 : dout_buffer;
  always @(posedge clk)
    n21833 <= n21832;
  initial
    n21833 = 64'b0000000000000000000000000000000000100000000000000000000000000000;
endmodule

module wsu_ereg_ss_14
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [63:0] din,
   output [63:0] dout);
  wire [63:0] dout_buffer;
  wire [6:0] adri;
  wire n21160;
  wire n21161;
  wire n21162;
  wire n21163;
  wire n21164;
  wire n21165;
  wire n21166;
  wire n21167;
  wire n21168;
  wire n21169;
  wire n21170;
  wire n21171;
  wire n21172;
  wire n21173;
  wire n21174;
  wire n21175;
  wire n21176;
  wire n21177;
  wire n21178;
  wire n21179;
  wire n21180;
  wire n21181;
  wire n21182;
  wire n21183;
  wire n21184;
  wire n21185;
  wire n21186;
  wire n21187;
  wire n21188;
  wire n21189;
  wire n21190;
  wire n21191;
  wire n21192;
  wire n21193;
  wire n21194;
  wire n21195;
  wire n21196;
  wire n21197;
  wire n21198;
  wire n21199;
  wire n21200;
  wire n21201;
  wire n21202;
  wire n21203;
  wire n21204;
  wire n21205;
  wire n21206;
  wire n21207;
  wire n21208;
  wire n21209;
  wire n21210;
  wire n21211;
  wire n21212;
  wire n21213;
  wire n21214;
  wire n21215;
  wire n21216;
  wire n21217;
  wire n21218;
  wire n21219;
  wire n21220;
  wire n21221;
  wire n21222;
  wire n21223;
  wire n21224;
  wire n21225;
  wire [63:0] n21226;
  wire [63:0] n21227;
  wire [63:0] n21229;
  wire n21234;
  wire n21235;
  wire n21236;
  wire n21238;
  wire n21239;
  wire n21240;
  wire n21242;
  wire n21243;
  wire n21244;
  wire n21246;
  wire n21247;
  wire n21248;
  wire n21250;
  wire n21251;
  wire n21252;
  wire n21254;
  wire n21255;
  wire n21256;
  wire n21258;
  wire n21259;
  wire n21260;
  wire n21262;
  wire n21263;
  wire n21264;
  wire n21266;
  wire n21267;
  wire n21268;
  wire n21270;
  wire n21271;
  wire n21272;
  wire n21274;
  wire n21275;
  wire n21276;
  wire n21278;
  wire n21279;
  wire n21280;
  wire n21282;
  wire n21283;
  wire n21284;
  wire n21286;
  wire n21287;
  wire n21288;
  wire n21290;
  wire n21291;
  wire n21292;
  wire n21294;
  wire n21295;
  wire n21296;
  wire n21298;
  wire n21299;
  wire n21300;
  wire n21302;
  wire n21303;
  wire n21304;
  wire n21306;
  wire n21307;
  wire n21308;
  wire n21310;
  wire n21311;
  wire n21312;
  wire n21314;
  wire n21315;
  wire n21316;
  wire n21318;
  wire n21319;
  wire n21320;
  wire n21322;
  wire n21323;
  wire n21324;
  wire n21326;
  wire n21327;
  wire n21328;
  wire n21330;
  wire n21331;
  wire n21332;
  wire n21334;
  wire n21335;
  wire n21336;
  wire n21338;
  wire n21339;
  wire n21340;
  wire n21342;
  wire n21343;
  wire n21344;
  wire n21346;
  wire n21347;
  wire n21348;
  wire n21350;
  wire n21351;
  wire n21352;
  wire n21354;
  wire n21355;
  wire n21356;
  wire n21358;
  wire n21359;
  wire n21360;
  wire n21362;
  wire n21363;
  wire n21364;
  wire n21366;
  wire n21367;
  wire n21368;
  wire n21370;
  wire n21371;
  wire n21372;
  wire n21374;
  wire n21375;
  wire n21376;
  wire n21378;
  wire n21379;
  wire n21380;
  wire n21382;
  wire n21383;
  wire n21384;
  wire n21386;
  wire n21387;
  wire n21388;
  wire n21390;
  wire n21391;
  wire n21392;
  wire n21394;
  wire n21395;
  wire n21396;
  wire n21398;
  wire n21399;
  wire n21400;
  wire n21402;
  wire n21403;
  wire n21404;
  wire n21406;
  wire n21407;
  wire n21408;
  wire n21410;
  wire n21411;
  wire n21412;
  wire n21414;
  wire n21415;
  wire n21416;
  wire n21418;
  wire n21419;
  wire n21420;
  wire n21422;
  wire n21423;
  wire n21424;
  wire n21426;
  wire n21427;
  wire n21428;
  wire n21430;
  wire n21431;
  wire n21432;
  wire n21434;
  wire n21435;
  wire n21436;
  wire n21438;
  wire n21439;
  wire n21440;
  wire n21442;
  wire n21443;
  wire n21444;
  wire n21446;
  wire n21447;
  wire n21448;
  wire n21450;
  wire n21451;
  wire n21452;
  wire n21454;
  wire n21455;
  wire n21456;
  wire n21458;
  wire n21459;
  wire n21460;
  wire n21462;
  wire n21463;
  wire n21464;
  wire n21466;
  wire n21467;
  wire n21468;
  wire n21470;
  wire n21471;
  wire n21472;
  wire n21474;
  wire n21475;
  wire n21476;
  wire n21478;
  wire n21479;
  wire n21480;
  wire n21482;
  wire n21483;
  wire n21484;
  wire n21486;
  wire n21487;
  wire n21488;
  wire [63:0] n21490;
  wire [63:0] n21491;
  reg [63:0] n21492;
  assign bus_dout = n21490;
  assign dout = dout_buffer;
  assign dout_buffer = n21492;
  assign adri = 7'b0000000;
  assign n21160 = bus_adr == adri;
  assign n21161 = bus_wren & n21160;
  assign n21162 = bus_din[0];
  assign n21163 = bus_din[1];
  assign n21164 = bus_din[2];
  assign n21165 = bus_din[3];
  assign n21166 = bus_din[4];
  assign n21167 = bus_din[5];
  assign n21168 = bus_din[6];
  assign n21169 = bus_din[7];
  assign n21170 = bus_din[8];
  assign n21171 = bus_din[9];
  assign n21172 = bus_din[10];
  assign n21173 = bus_din[11];
  assign n21174 = bus_din[12];
  assign n21175 = bus_din[13];
  assign n21176 = bus_din[14];
  assign n21177 = bus_din[15];
  assign n21178 = bus_din[16];
  assign n21179 = bus_din[17];
  assign n21180 = bus_din[18];
  assign n21181 = bus_din[19];
  assign n21182 = bus_din[20];
  assign n21183 = bus_din[21];
  assign n21184 = bus_din[22];
  assign n21185 = bus_din[23];
  assign n21186 = bus_din[24];
  assign n21187 = bus_din[25];
  assign n21188 = bus_din[26];
  assign n21189 = bus_din[27];
  assign n21190 = bus_din[28];
  assign n21191 = bus_din[29];
  assign n21192 = bus_din[30];
  assign n21193 = bus_din[31];
  assign n21194 = bus_din[32];
  assign n21195 = bus_din[33];
  assign n21196 = bus_din[34];
  assign n21197 = bus_din[35];
  assign n21198 = bus_din[36];
  assign n21199 = bus_din[37];
  assign n21200 = bus_din[38];
  assign n21201 = bus_din[39];
  assign n21202 = bus_din[40];
  assign n21203 = bus_din[41];
  assign n21204 = bus_din[42];
  assign n21205 = bus_din[43];
  assign n21206 = bus_din[44];
  assign n21207 = bus_din[45];
  assign n21208 = bus_din[46];
  assign n21209 = bus_din[47];
  assign n21210 = bus_din[48];
  assign n21211 = bus_din[49];
  assign n21212 = bus_din[50];
  assign n21213 = bus_din[51];
  assign n21214 = bus_din[52];
  assign n21215 = bus_din[53];
  assign n21216 = bus_din[54];
  assign n21217 = bus_din[55];
  assign n21218 = bus_din[56];
  assign n21219 = bus_din[57];
  assign n21220 = bus_din[58];
  assign n21221 = bus_din[59];
  assign n21222 = bus_din[60];
  assign n21223 = bus_din[61];
  assign n21224 = bus_din[62];
  assign n21225 = bus_din[63];
  assign n21226 = {n21225, n21224, n21223, n21222, n21221, n21220, n21219, n21218, n21217, n21216, n21215, n21214, n21213, n21212, n21211, n21210, n21209, n21208, n21207, n21206, n21205, n21204, n21203, n21202, n21201, n21200, n21199, n21198, n21197, n21196, n21195, n21194, n21193, n21192, n21191, n21190, n21189, n21188, n21187, n21186, n21185, n21184, n21183, n21182, n21181, n21180, n21179, n21178, n21177, n21176, n21175, n21174, n21173, n21172, n21171, n21170, n21169, n21168, n21167, n21166, n21165, n21164, n21163, n21162};
  assign n21227 = n21161 ? n21226 : dout_buffer;
  assign n21229 = bus_rst ? 64'b0000000000000000000000000000000000000000000000000000000000000000 : n21227;
  assign n21234 = din[0];
  assign n21235 = bus_adr == adri;
  assign n21236 = n21235 ? n21234 : 1'b0;
  assign n21238 = din[1];
  assign n21239 = bus_adr == adri;
  assign n21240 = n21239 ? n21238 : 1'b0;
  assign n21242 = din[2];
  assign n21243 = bus_adr == adri;
  assign n21244 = n21243 ? n21242 : 1'b0;
  assign n21246 = din[3];
  assign n21247 = bus_adr == adri;
  assign n21248 = n21247 ? n21246 : 1'b0;
  assign n21250 = din[4];
  assign n21251 = bus_adr == adri;
  assign n21252 = n21251 ? n21250 : 1'b0;
  assign n21254 = din[5];
  assign n21255 = bus_adr == adri;
  assign n21256 = n21255 ? n21254 : 1'b0;
  assign n21258 = din[6];
  assign n21259 = bus_adr == adri;
  assign n21260 = n21259 ? n21258 : 1'b0;
  assign n21262 = din[7];
  assign n21263 = bus_adr == adri;
  assign n21264 = n21263 ? n21262 : 1'b0;
  assign n21266 = din[8];
  assign n21267 = bus_adr == adri;
  assign n21268 = n21267 ? n21266 : 1'b0;
  assign n21270 = din[9];
  assign n21271 = bus_adr == adri;
  assign n21272 = n21271 ? n21270 : 1'b0;
  assign n21274 = din[10];
  assign n21275 = bus_adr == adri;
  assign n21276 = n21275 ? n21274 : 1'b0;
  assign n21278 = din[11];
  assign n21279 = bus_adr == adri;
  assign n21280 = n21279 ? n21278 : 1'b0;
  assign n21282 = din[12];
  assign n21283 = bus_adr == adri;
  assign n21284 = n21283 ? n21282 : 1'b0;
  assign n21286 = din[13];
  assign n21287 = bus_adr == adri;
  assign n21288 = n21287 ? n21286 : 1'b0;
  assign n21290 = din[14];
  assign n21291 = bus_adr == adri;
  assign n21292 = n21291 ? n21290 : 1'b0;
  assign n21294 = din[15];
  assign n21295 = bus_adr == adri;
  assign n21296 = n21295 ? n21294 : 1'b0;
  assign n21298 = din[16];
  assign n21299 = bus_adr == adri;
  assign n21300 = n21299 ? n21298 : 1'b0;
  assign n21302 = din[17];
  assign n21303 = bus_adr == adri;
  assign n21304 = n21303 ? n21302 : 1'b0;
  assign n21306 = din[18];
  assign n21307 = bus_adr == adri;
  assign n21308 = n21307 ? n21306 : 1'b0;
  assign n21310 = din[19];
  assign n21311 = bus_adr == adri;
  assign n21312 = n21311 ? n21310 : 1'b0;
  assign n21314 = din[20];
  assign n21315 = bus_adr == adri;
  assign n21316 = n21315 ? n21314 : 1'b0;
  assign n21318 = din[21];
  assign n21319 = bus_adr == adri;
  assign n21320 = n21319 ? n21318 : 1'b0;
  assign n21322 = din[22];
  assign n21323 = bus_adr == adri;
  assign n21324 = n21323 ? n21322 : 1'b0;
  assign n21326 = din[23];
  assign n21327 = bus_adr == adri;
  assign n21328 = n21327 ? n21326 : 1'b0;
  assign n21330 = din[24];
  assign n21331 = bus_adr == adri;
  assign n21332 = n21331 ? n21330 : 1'b0;
  assign n21334 = din[25];
  assign n21335 = bus_adr == adri;
  assign n21336 = n21335 ? n21334 : 1'b0;
  assign n21338 = din[26];
  assign n21339 = bus_adr == adri;
  assign n21340 = n21339 ? n21338 : 1'b0;
  assign n21342 = din[27];
  assign n21343 = bus_adr == adri;
  assign n21344 = n21343 ? n21342 : 1'b0;
  assign n21346 = din[28];
  assign n21347 = bus_adr == adri;
  assign n21348 = n21347 ? n21346 : 1'b0;
  assign n21350 = din[29];
  assign n21351 = bus_adr == adri;
  assign n21352 = n21351 ? n21350 : 1'b0;
  assign n21354 = din[30];
  assign n21355 = bus_adr == adri;
  assign n21356 = n21355 ? n21354 : 1'b0;
  assign n21358 = din[31];
  assign n21359 = bus_adr == adri;
  assign n21360 = n21359 ? n21358 : 1'b0;
  assign n21362 = din[32];
  assign n21363 = bus_adr == adri;
  assign n21364 = n21363 ? n21362 : 1'b0;
  assign n21366 = din[33];
  assign n21367 = bus_adr == adri;
  assign n21368 = n21367 ? n21366 : 1'b0;
  assign n21370 = din[34];
  assign n21371 = bus_adr == adri;
  assign n21372 = n21371 ? n21370 : 1'b0;
  assign n21374 = din[35];
  assign n21375 = bus_adr == adri;
  assign n21376 = n21375 ? n21374 : 1'b0;
  assign n21378 = din[36];
  assign n21379 = bus_adr == adri;
  assign n21380 = n21379 ? n21378 : 1'b0;
  assign n21382 = din[37];
  assign n21383 = bus_adr == adri;
  assign n21384 = n21383 ? n21382 : 1'b0;
  assign n21386 = din[38];
  assign n21387 = bus_adr == adri;
  assign n21388 = n21387 ? n21386 : 1'b0;
  assign n21390 = din[39];
  assign n21391 = bus_adr == adri;
  assign n21392 = n21391 ? n21390 : 1'b0;
  assign n21394 = din[40];
  assign n21395 = bus_adr == adri;
  assign n21396 = n21395 ? n21394 : 1'b0;
  assign n21398 = din[41];
  assign n21399 = bus_adr == adri;
  assign n21400 = n21399 ? n21398 : 1'b0;
  assign n21402 = din[42];
  assign n21403 = bus_adr == adri;
  assign n21404 = n21403 ? n21402 : 1'b0;
  assign n21406 = din[43];
  assign n21407 = bus_adr == adri;
  assign n21408 = n21407 ? n21406 : 1'b0;
  assign n21410 = din[44];
  assign n21411 = bus_adr == adri;
  assign n21412 = n21411 ? n21410 : 1'b0;
  assign n21414 = din[45];
  assign n21415 = bus_adr == adri;
  assign n21416 = n21415 ? n21414 : 1'b0;
  assign n21418 = din[46];
  assign n21419 = bus_adr == adri;
  assign n21420 = n21419 ? n21418 : 1'b0;
  assign n21422 = din[47];
  assign n21423 = bus_adr == adri;
  assign n21424 = n21423 ? n21422 : 1'b0;
  assign n21426 = din[48];
  assign n21427 = bus_adr == adri;
  assign n21428 = n21427 ? n21426 : 1'b0;
  assign n21430 = din[49];
  assign n21431 = bus_adr == adri;
  assign n21432 = n21431 ? n21430 : 1'b0;
  assign n21434 = din[50];
  assign n21435 = bus_adr == adri;
  assign n21436 = n21435 ? n21434 : 1'b0;
  assign n21438 = din[51];
  assign n21439 = bus_adr == adri;
  assign n21440 = n21439 ? n21438 : 1'b0;
  assign n21442 = din[52];
  assign n21443 = bus_adr == adri;
  assign n21444 = n21443 ? n21442 : 1'b0;
  assign n21446 = din[53];
  assign n21447 = bus_adr == adri;
  assign n21448 = n21447 ? n21446 : 1'b0;
  assign n21450 = din[54];
  assign n21451 = bus_adr == adri;
  assign n21452 = n21451 ? n21450 : 1'b0;
  assign n21454 = din[55];
  assign n21455 = bus_adr == adri;
  assign n21456 = n21455 ? n21454 : 1'b0;
  assign n21458 = din[56];
  assign n21459 = bus_adr == adri;
  assign n21460 = n21459 ? n21458 : 1'b0;
  assign n21462 = din[57];
  assign n21463 = bus_adr == adri;
  assign n21464 = n21463 ? n21462 : 1'b0;
  assign n21466 = din[58];
  assign n21467 = bus_adr == adri;
  assign n21468 = n21467 ? n21466 : 1'b0;
  assign n21470 = din[59];
  assign n21471 = bus_adr == adri;
  assign n21472 = n21471 ? n21470 : 1'b0;
  assign n21474 = din[60];
  assign n21475 = bus_adr == adri;
  assign n21476 = n21475 ? n21474 : 1'b0;
  assign n21478 = din[61];
  assign n21479 = bus_adr == adri;
  assign n21480 = n21479 ? n21478 : 1'b0;
  assign n21482 = din[62];
  assign n21483 = bus_adr == adri;
  assign n21484 = n21483 ? n21482 : 1'b0;
  assign n21486 = din[63];
  assign n21487 = bus_adr == adri;
  assign n21488 = n21487 ? n21486 : 1'b0;
  assign n21490 = {n21488, n21484, n21480, n21476, n21472, n21468, n21464, n21460, n21456, n21452, n21448, n21444, n21440, n21436, n21432, n21428, n21424, n21420, n21416, n21412, n21408, n21404, n21400, n21396, n21392, n21388, n21384, n21380, n21376, n21372, n21368, n21364, n21360, n21356, n21352, n21348, n21344, n21340, n21336, n21332, n21328, n21324, n21320, n21316, n21312, n21308, n21304, n21300, n21296, n21292, n21288, n21284, n21280, n21276, n21272, n21268, n21264, n21260, n21256, n21252, n21248, n21244, n21240, n21236};
  assign n21491 = ws_step ? n21229 : dout_buffer;
  always @(posedge clk)
    n21492 <= n21491;
  initial
    n21492 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
endmodule

module wsu_ereg_127
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n20217;
  wire n20218;
  wire n20219;
  wire n20220;
  wire n20221;
  wire n20222;
  wire n20223;
  wire n20224;
  wire n20225;
  wire n20226;
  wire [7:0] n20227;
  wire [7:0] n20228;
  wire [7:0] n20230;
  wire n20236;
  wire n20237;
  wire n20238;
  wire n20240;
  wire n20241;
  wire n20242;
  wire n20244;
  wire n20245;
  wire n20246;
  wire n20248;
  wire n20249;
  wire n20250;
  wire n20252;
  wire n20253;
  wire n20254;
  wire n20256;
  wire n20257;
  wire n20258;
  wire n20260;
  wire n20261;
  wire n20262;
  wire n20264;
  wire n20265;
  wire n20266;
  wire n20268;
  wire n20269;
  wire n20270;
  wire [7:0] n20272;
  wire [7:0] n20273;
  reg [7:0] n20274;
  assign bus_dout = n20272;
  assign dout = dout_buffer;
  assign written = n20238;
  assign dout_buffer = n20274;
  assign adri = 8'b10100000;
  assign n20217 = bus_adr == adri;
  assign n20218 = bus_wren & n20217;
  assign n20219 = bus_din[0];
  assign n20220 = bus_din[1];
  assign n20221 = bus_din[2];
  assign n20222 = bus_din[3];
  assign n20223 = bus_din[4];
  assign n20224 = bus_din[5];
  assign n20225 = bus_din[6];
  assign n20226 = bus_din[7];
  assign n20227 = {n20226, n20225, n20224, n20223, n20222, n20221, n20220, n20219};
  assign n20228 = n20218 ? n20227 : dout_buffer;
  assign n20230 = bus_rst ? 8'b00000000 : n20228;
  assign n20236 = bus_adr == adri;
  assign n20237 = bus_wren & n20236;
  assign n20238 = n20237 ? 1'b1 : 1'b0;
  assign n20240 = din[0];
  assign n20241 = bus_adr == adri;
  assign n20242 = n20241 ? n20240 : 1'b0;
  assign n20244 = din[1];
  assign n20245 = bus_adr == adri;
  assign n20246 = n20245 ? n20244 : 1'b0;
  assign n20248 = din[2];
  assign n20249 = bus_adr == adri;
  assign n20250 = n20249 ? n20248 : 1'b0;
  assign n20252 = din[3];
  assign n20253 = bus_adr == adri;
  assign n20254 = n20253 ? n20252 : 1'b0;
  assign n20256 = din[4];
  assign n20257 = bus_adr == adri;
  assign n20258 = n20257 ? n20256 : 1'b0;
  assign n20260 = din[5];
  assign n20261 = bus_adr == adri;
  assign n20262 = n20261 ? n20260 : 1'b0;
  assign n20264 = din[6];
  assign n20265 = bus_adr == adri;
  assign n20266 = n20265 ? n20264 : 1'b0;
  assign n20268 = din[7];
  assign n20269 = bus_adr == adri;
  assign n20270 = n20269 ? n20268 : 1'b0;
  assign n20272 = {n20270, n20266, n20262, n20258, n20254, n20250, n20246, n20242};
  assign n20273 = ws_step ? n20230 : dout_buffer;
  always @(posedge clk)
    n20274 <= n20273;
  initial
    n20274 = 8'b00000000;
endmodule

module wsu_ereg_128
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n20149;
  wire n20150;
  wire n20151;
  wire n20152;
  wire n20153;
  wire n20154;
  wire n20155;
  wire n20156;
  wire n20157;
  wire n20158;
  wire [7:0] n20159;
  wire [7:0] n20160;
  wire [7:0] n20162;
  wire n20168;
  wire n20169;
  wire n20170;
  wire n20172;
  wire n20173;
  wire n20174;
  wire n20176;
  wire n20177;
  wire n20178;
  wire n20180;
  wire n20181;
  wire n20182;
  wire n20184;
  wire n20185;
  wire n20186;
  wire n20188;
  wire n20189;
  wire n20190;
  wire n20192;
  wire n20193;
  wire n20194;
  wire n20196;
  wire n20197;
  wire n20198;
  wire n20200;
  wire n20201;
  wire n20202;
  wire [7:0] n20204;
  wire [7:0] n20205;
  reg [7:0] n20206;
  assign bus_dout = n20204;
  assign dout = dout_buffer;
  assign written = n20170;
  assign dout_buffer = n20206;
  assign adri = 8'b11000011;
  assign n20149 = bus_adr == adri;
  assign n20150 = bus_wren & n20149;
  assign n20151 = bus_din[0];
  assign n20152 = bus_din[1];
  assign n20153 = bus_din[2];
  assign n20154 = bus_din[3];
  assign n20155 = bus_din[4];
  assign n20156 = bus_din[5];
  assign n20157 = bus_din[6];
  assign n20158 = bus_din[7];
  assign n20159 = {n20158, n20157, n20156, n20155, n20154, n20153, n20152, n20151};
  assign n20160 = n20150 ? n20159 : dout_buffer;
  assign n20162 = bus_rst ? 8'b11111111 : n20160;
  assign n20168 = bus_adr == adri;
  assign n20169 = bus_wren & n20168;
  assign n20170 = n20169 ? 1'b1 : 1'b0;
  assign n20172 = din[0];
  assign n20173 = bus_adr == adri;
  assign n20174 = n20173 ? n20172 : 1'b0;
  assign n20176 = din[1];
  assign n20177 = bus_adr == adri;
  assign n20178 = n20177 ? n20176 : 1'b0;
  assign n20180 = din[2];
  assign n20181 = bus_adr == adri;
  assign n20182 = n20181 ? n20180 : 1'b0;
  assign n20184 = din[3];
  assign n20185 = bus_adr == adri;
  assign n20186 = n20185 ? n20184 : 1'b0;
  assign n20188 = din[4];
  assign n20189 = bus_adr == adri;
  assign n20190 = n20189 ? n20188 : 1'b0;
  assign n20192 = din[5];
  assign n20193 = bus_adr == adri;
  assign n20194 = n20193 ? n20192 : 1'b0;
  assign n20196 = din[6];
  assign n20197 = bus_adr == adri;
  assign n20198 = n20197 ? n20196 : 1'b0;
  assign n20200 = din[7];
  assign n20201 = bus_adr == adri;
  assign n20202 = n20201 ? n20200 : 1'b0;
  assign n20204 = {n20202, n20198, n20194, n20190, n20186, n20182, n20178, n20174};
  assign n20205 = ws_step ? n20162 : dout_buffer;
  always @(posedge clk)
    n20206 <= n20205;
  initial
    n20206 = 8'b11111111;
endmodule

module wsu_ereg_129
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n20081;
  wire n20082;
  wire n20083;
  wire n20084;
  wire n20085;
  wire n20086;
  wire n20087;
  wire n20088;
  wire n20089;
  wire n20090;
  wire [7:0] n20091;
  wire [7:0] n20092;
  wire [7:0] n20094;
  wire n20100;
  wire n20101;
  wire n20102;
  wire n20104;
  wire n20105;
  wire n20106;
  wire n20108;
  wire n20109;
  wire n20110;
  wire n20112;
  wire n20113;
  wire n20114;
  wire n20116;
  wire n20117;
  wire n20118;
  wire n20120;
  wire n20121;
  wire n20122;
  wire n20124;
  wire n20125;
  wire n20126;
  wire n20128;
  wire n20129;
  wire n20130;
  wire n20132;
  wire n20133;
  wire n20134;
  wire [7:0] n20136;
  wire [7:0] n20137;
  reg [7:0] n20138;
  assign bus_dout = n20136;
  assign dout = dout_buffer;
  assign written = n20102;
  assign dout_buffer = n20138;
  assign adri = 8'b11000010;
  assign n20081 = bus_adr == adri;
  assign n20082 = bus_wren & n20081;
  assign n20083 = bus_din[0];
  assign n20084 = bus_din[1];
  assign n20085 = bus_din[2];
  assign n20086 = bus_din[3];
  assign n20087 = bus_din[4];
  assign n20088 = bus_din[5];
  assign n20089 = bus_din[6];
  assign n20090 = bus_din[7];
  assign n20091 = {n20090, n20089, n20088, n20087, n20086, n20085, n20084, n20083};
  assign n20092 = n20082 ? n20091 : dout_buffer;
  assign n20094 = bus_rst ? 8'b11111111 : n20092;
  assign n20100 = bus_adr == adri;
  assign n20101 = bus_wren & n20100;
  assign n20102 = n20101 ? 1'b1 : 1'b0;
  assign n20104 = din[0];
  assign n20105 = bus_adr == adri;
  assign n20106 = n20105 ? n20104 : 1'b0;
  assign n20108 = din[1];
  assign n20109 = bus_adr == adri;
  assign n20110 = n20109 ? n20108 : 1'b0;
  assign n20112 = din[2];
  assign n20113 = bus_adr == adri;
  assign n20114 = n20113 ? n20112 : 1'b0;
  assign n20116 = din[3];
  assign n20117 = bus_adr == adri;
  assign n20118 = n20117 ? n20116 : 1'b0;
  assign n20120 = din[4];
  assign n20121 = bus_adr == adri;
  assign n20122 = n20121 ? n20120 : 1'b0;
  assign n20124 = din[5];
  assign n20125 = bus_adr == adri;
  assign n20126 = n20125 ? n20124 : 1'b0;
  assign n20128 = din[6];
  assign n20129 = bus_adr == adri;
  assign n20130 = n20129 ? n20128 : 1'b0;
  assign n20132 = din[7];
  assign n20133 = bus_adr == adri;
  assign n20134 = n20133 ? n20132 : 1'b0;
  assign n20136 = {n20134, n20130, n20126, n20122, n20118, n20114, n20110, n20106};
  assign n20137 = ws_step ? n20094 : dout_buffer;
  always @(posedge clk)
    n20138 <= n20137;
  initial
    n20138 = 8'b11111111;
endmodule

module wsu_ereg_130
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n20013;
  wire n20014;
  wire n20015;
  wire n20016;
  wire n20017;
  wire n20018;
  wire n20019;
  wire n20020;
  wire n20021;
  wire n20022;
  wire [7:0] n20023;
  wire [7:0] n20024;
  wire [7:0] n20026;
  wire n20032;
  wire n20033;
  wire n20034;
  wire n20036;
  wire n20037;
  wire n20038;
  wire n20040;
  wire n20041;
  wire n20042;
  wire n20044;
  wire n20045;
  wire n20046;
  wire n20048;
  wire n20049;
  wire n20050;
  wire n20052;
  wire n20053;
  wire n20054;
  wire n20056;
  wire n20057;
  wire n20058;
  wire n20060;
  wire n20061;
  wire n20062;
  wire n20064;
  wire n20065;
  wire n20066;
  wire [7:0] n20068;
  wire [7:0] n20069;
  reg [7:0] n20070;
  assign bus_dout = n20068;
  assign dout = dout_buffer;
  assign written = n20034;
  assign dout_buffer = n20070;
  assign adri = 8'b11000001;
  assign n20013 = bus_adr == adri;
  assign n20014 = bus_wren & n20013;
  assign n20015 = bus_din[0];
  assign n20016 = bus_din[1];
  assign n20017 = bus_din[2];
  assign n20018 = bus_din[3];
  assign n20019 = bus_din[4];
  assign n20020 = bus_din[5];
  assign n20021 = bus_din[6];
  assign n20022 = bus_din[7];
  assign n20023 = {n20022, n20021, n20020, n20019, n20018, n20017, n20016, n20015};
  assign n20024 = n20014 ? n20023 : dout_buffer;
  assign n20026 = bus_rst ? 8'b11111111 : n20024;
  assign n20032 = bus_adr == adri;
  assign n20033 = bus_wren & n20032;
  assign n20034 = n20033 ? 1'b1 : 1'b0;
  assign n20036 = din[0];
  assign n20037 = bus_adr == adri;
  assign n20038 = n20037 ? n20036 : 1'b0;
  assign n20040 = din[1];
  assign n20041 = bus_adr == adri;
  assign n20042 = n20041 ? n20040 : 1'b0;
  assign n20044 = din[2];
  assign n20045 = bus_adr == adri;
  assign n20046 = n20045 ? n20044 : 1'b0;
  assign n20048 = din[3];
  assign n20049 = bus_adr == adri;
  assign n20050 = n20049 ? n20048 : 1'b0;
  assign n20052 = din[4];
  assign n20053 = bus_adr == adri;
  assign n20054 = n20053 ? n20052 : 1'b0;
  assign n20056 = din[5];
  assign n20057 = bus_adr == adri;
  assign n20058 = n20057 ? n20056 : 1'b0;
  assign n20060 = din[6];
  assign n20061 = bus_adr == adri;
  assign n20062 = n20061 ? n20060 : 1'b0;
  assign n20064 = din[7];
  assign n20065 = bus_adr == adri;
  assign n20066 = n20065 ? n20064 : 1'b0;
  assign n20068 = {n20066, n20062, n20058, n20054, n20050, n20046, n20042, n20038};
  assign n20069 = ws_step ? n20026 : dout_buffer;
  always @(posedge clk)
    n20070 <= n20069;
  initial
    n20070 = 8'b11111111;
endmodule

module wsu_ereg_131
  (input  ws_step,
   input  clk,
   input  [7:0] bus_din,
   input  [7:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [7:0] adri;
  wire n19945;
  wire n19946;
  wire n19947;
  wire n19948;
  wire n19949;
  wire n19950;
  wire n19951;
  wire n19952;
  wire n19953;
  wire n19954;
  wire [7:0] n19955;
  wire [7:0] n19956;
  wire [7:0] n19958;
  wire n19964;
  wire n19965;
  wire n19966;
  wire n19968;
  wire n19969;
  wire n19970;
  wire n19972;
  wire n19973;
  wire n19974;
  wire n19976;
  wire n19977;
  wire n19978;
  wire n19980;
  wire n19981;
  wire n19982;
  wire n19984;
  wire n19985;
  wire n19986;
  wire n19988;
  wire n19989;
  wire n19990;
  wire n19992;
  wire n19993;
  wire n19994;
  wire n19996;
  wire n19997;
  wire n19998;
  wire [7:0] n20000;
  wire [7:0] n20001;
  reg [7:0] n20002;
  assign bus_dout = n20000;
  assign dout = dout_buffer;
  assign written = n19966;
  assign dout_buffer = n20002;
  assign adri = 8'b11000000;
  assign n19945 = bus_adr == adri;
  assign n19946 = bus_wren & n19945;
  assign n19947 = bus_din[0];
  assign n19948 = bus_din[1];
  assign n19949 = bus_din[2];
  assign n19950 = bus_din[3];
  assign n19951 = bus_din[4];
  assign n19952 = bus_din[5];
  assign n19953 = bus_din[6];
  assign n19954 = bus_din[7];
  assign n19955 = {n19954, n19953, n19952, n19951, n19950, n19949, n19948, n19947};
  assign n19956 = n19946 ? n19955 : dout_buffer;
  assign n19958 = bus_rst ? 8'b11111111 : n19956;
  assign n19964 = bus_adr == adri;
  assign n19965 = bus_wren & n19964;
  assign n19966 = n19965 ? 1'b1 : 1'b0;
  assign n19968 = din[0];
  assign n19969 = bus_adr == adri;
  assign n19970 = n19969 ? n19968 : 1'b0;
  assign n19972 = din[1];
  assign n19973 = bus_adr == adri;
  assign n19974 = n19973 ? n19972 : 1'b0;
  assign n19976 = din[2];
  assign n19977 = bus_adr == adri;
  assign n19978 = n19977 ? n19976 : 1'b0;
  assign n19980 = din[3];
  assign n19981 = bus_adr == adri;
  assign n19982 = n19981 ? n19980 : 1'b0;
  assign n19984 = din[4];
  assign n19985 = bus_adr == adri;
  assign n19986 = n19985 ? n19984 : 1'b0;
  assign n19988 = din[5];
  assign n19989 = bus_adr == adri;
  assign n19990 = n19989 ? n19988 : 1'b0;
  assign n19992 = din[6];
  assign n19993 = bus_adr == adri;
  assign n19994 = n19993 ? n19992 : 1'b0;
  assign n19996 = din[7];
  assign n19997 = bus_adr == adri;
  assign n19998 = n19997 ? n19996 : 1'b0;
  assign n20000 = {n19998, n19994, n19990, n19986, n19982, n19978, n19974, n19970};
  assign n20001 = ws_step ? n19958 : dout_buffer;
  always @(posedge clk)
    n20002 <= n20001;
  initial
    n20002 = 8'b11111111;
endmodule

module wsu_ereg_ss_15
  (input  ws_step,
   input  clk,
   input  [63:0] bus_din,
   input  [6:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [63:0] bus_dout,
   input  [63:0] din,
   output [63:0] dout);
  wire [63:0] dout_buffer;
  wire [6:0] adri;
  wire n19602;
  wire n19603;
  wire n19604;
  wire n19605;
  wire n19606;
  wire n19607;
  wire n19608;
  wire n19609;
  wire n19610;
  wire n19611;
  wire n19612;
  wire n19613;
  wire n19614;
  wire n19615;
  wire n19616;
  wire n19617;
  wire n19618;
  wire n19619;
  wire n19620;
  wire n19621;
  wire n19622;
  wire n19623;
  wire n19624;
  wire n19625;
  wire n19626;
  wire n19627;
  wire n19628;
  wire n19629;
  wire n19630;
  wire n19631;
  wire n19632;
  wire n19633;
  wire n19634;
  wire n19635;
  wire n19636;
  wire n19637;
  wire n19638;
  wire n19639;
  wire n19640;
  wire n19641;
  wire n19642;
  wire n19643;
  wire n19644;
  wire n19645;
  wire n19646;
  wire n19647;
  wire n19648;
  wire n19649;
  wire n19650;
  wire n19651;
  wire n19652;
  wire n19653;
  wire n19654;
  wire n19655;
  wire n19656;
  wire n19657;
  wire n19658;
  wire n19659;
  wire n19660;
  wire n19661;
  wire n19662;
  wire n19663;
  wire n19664;
  wire n19665;
  wire n19666;
  wire n19667;
  wire [63:0] n19668;
  wire [63:0] n19669;
  wire [63:0] n19671;
  wire n19676;
  wire n19677;
  wire n19678;
  wire n19680;
  wire n19681;
  wire n19682;
  wire n19684;
  wire n19685;
  wire n19686;
  wire n19688;
  wire n19689;
  wire n19690;
  wire n19692;
  wire n19693;
  wire n19694;
  wire n19696;
  wire n19697;
  wire n19698;
  wire n19700;
  wire n19701;
  wire n19702;
  wire n19704;
  wire n19705;
  wire n19706;
  wire n19708;
  wire n19709;
  wire n19710;
  wire n19712;
  wire n19713;
  wire n19714;
  wire n19716;
  wire n19717;
  wire n19718;
  wire n19720;
  wire n19721;
  wire n19722;
  wire n19724;
  wire n19725;
  wire n19726;
  wire n19728;
  wire n19729;
  wire n19730;
  wire n19732;
  wire n19733;
  wire n19734;
  wire n19736;
  wire n19737;
  wire n19738;
  wire n19740;
  wire n19741;
  wire n19742;
  wire n19744;
  wire n19745;
  wire n19746;
  wire n19748;
  wire n19749;
  wire n19750;
  wire n19752;
  wire n19753;
  wire n19754;
  wire n19756;
  wire n19757;
  wire n19758;
  wire n19760;
  wire n19761;
  wire n19762;
  wire n19764;
  wire n19765;
  wire n19766;
  wire n19768;
  wire n19769;
  wire n19770;
  wire n19772;
  wire n19773;
  wire n19774;
  wire n19776;
  wire n19777;
  wire n19778;
  wire n19780;
  wire n19781;
  wire n19782;
  wire n19784;
  wire n19785;
  wire n19786;
  wire n19788;
  wire n19789;
  wire n19790;
  wire n19792;
  wire n19793;
  wire n19794;
  wire n19796;
  wire n19797;
  wire n19798;
  wire n19800;
  wire n19801;
  wire n19802;
  wire n19804;
  wire n19805;
  wire n19806;
  wire n19808;
  wire n19809;
  wire n19810;
  wire n19812;
  wire n19813;
  wire n19814;
  wire n19816;
  wire n19817;
  wire n19818;
  wire n19820;
  wire n19821;
  wire n19822;
  wire n19824;
  wire n19825;
  wire n19826;
  wire n19828;
  wire n19829;
  wire n19830;
  wire n19832;
  wire n19833;
  wire n19834;
  wire n19836;
  wire n19837;
  wire n19838;
  wire n19840;
  wire n19841;
  wire n19842;
  wire n19844;
  wire n19845;
  wire n19846;
  wire n19848;
  wire n19849;
  wire n19850;
  wire n19852;
  wire n19853;
  wire n19854;
  wire n19856;
  wire n19857;
  wire n19858;
  wire n19860;
  wire n19861;
  wire n19862;
  wire n19864;
  wire n19865;
  wire n19866;
  wire n19868;
  wire n19869;
  wire n19870;
  wire n19872;
  wire n19873;
  wire n19874;
  wire n19876;
  wire n19877;
  wire n19878;
  wire n19880;
  wire n19881;
  wire n19882;
  wire n19884;
  wire n19885;
  wire n19886;
  wire n19888;
  wire n19889;
  wire n19890;
  wire n19892;
  wire n19893;
  wire n19894;
  wire n19896;
  wire n19897;
  wire n19898;
  wire n19900;
  wire n19901;
  wire n19902;
  wire n19904;
  wire n19905;
  wire n19906;
  wire n19908;
  wire n19909;
  wire n19910;
  wire n19912;
  wire n19913;
  wire n19914;
  wire n19916;
  wire n19917;
  wire n19918;
  wire n19920;
  wire n19921;
  wire n19922;
  wire n19924;
  wire n19925;
  wire n19926;
  wire n19928;
  wire n19929;
  wire n19930;
  wire [63:0] n19932;
  wire [63:0] n19933;
  reg [63:0] n19934;
  assign bus_dout = n19932;
  assign dout = dout_buffer;
  assign dout_buffer = n19934;
  assign adri = 7'b0000110;
  assign n19602 = bus_adr == adri;
  assign n19603 = bus_wren & n19602;
  assign n19604 = bus_din[0];
  assign n19605 = bus_din[1];
  assign n19606 = bus_din[2];
  assign n19607 = bus_din[3];
  assign n19608 = bus_din[4];
  assign n19609 = bus_din[5];
  assign n19610 = bus_din[6];
  assign n19611 = bus_din[7];
  assign n19612 = bus_din[8];
  assign n19613 = bus_din[9];
  assign n19614 = bus_din[10];
  assign n19615 = bus_din[11];
  assign n19616 = bus_din[12];
  assign n19617 = bus_din[13];
  assign n19618 = bus_din[14];
  assign n19619 = bus_din[15];
  assign n19620 = bus_din[16];
  assign n19621 = bus_din[17];
  assign n19622 = bus_din[18];
  assign n19623 = bus_din[19];
  assign n19624 = bus_din[20];
  assign n19625 = bus_din[21];
  assign n19626 = bus_din[22];
  assign n19627 = bus_din[23];
  assign n19628 = bus_din[24];
  assign n19629 = bus_din[25];
  assign n19630 = bus_din[26];
  assign n19631 = bus_din[27];
  assign n19632 = bus_din[28];
  assign n19633 = bus_din[29];
  assign n19634 = bus_din[30];
  assign n19635 = bus_din[31];
  assign n19636 = bus_din[32];
  assign n19637 = bus_din[33];
  assign n19638 = bus_din[34];
  assign n19639 = bus_din[35];
  assign n19640 = bus_din[36];
  assign n19641 = bus_din[37];
  assign n19642 = bus_din[38];
  assign n19643 = bus_din[39];
  assign n19644 = bus_din[40];
  assign n19645 = bus_din[41];
  assign n19646 = bus_din[42];
  assign n19647 = bus_din[43];
  assign n19648 = bus_din[44];
  assign n19649 = bus_din[45];
  assign n19650 = bus_din[46];
  assign n19651 = bus_din[47];
  assign n19652 = bus_din[48];
  assign n19653 = bus_din[49];
  assign n19654 = bus_din[50];
  assign n19655 = bus_din[51];
  assign n19656 = bus_din[52];
  assign n19657 = bus_din[53];
  assign n19658 = bus_din[54];
  assign n19659 = bus_din[55];
  assign n19660 = bus_din[56];
  assign n19661 = bus_din[57];
  assign n19662 = bus_din[58];
  assign n19663 = bus_din[59];
  assign n19664 = bus_din[60];
  assign n19665 = bus_din[61];
  assign n19666 = bus_din[62];
  assign n19667 = bus_din[63];
  assign n19668 = {n19667, n19666, n19665, n19664, n19663, n19662, n19661, n19660, n19659, n19658, n19657, n19656, n19655, n19654, n19653, n19652, n19651, n19650, n19649, n19648, n19647, n19646, n19645, n19644, n19643, n19642, n19641, n19640, n19639, n19638, n19637, n19636, n19635, n19634, n19633, n19632, n19631, n19630, n19629, n19628, n19627, n19626, n19625, n19624, n19623, n19622, n19621, n19620, n19619, n19618, n19617, n19616, n19615, n19614, n19613, n19612, n19611, n19610, n19609, n19608, n19607, n19606, n19605, n19604};
  assign n19669 = n19603 ? n19668 : dout_buffer;
  assign n19671 = bus_rst ? 64'b0000000000000000000000000000000000000000000000000000000000000000 : n19669;
  assign n19676 = din[0];
  assign n19677 = bus_adr == adri;
  assign n19678 = n19677 ? n19676 : 1'b0;
  assign n19680 = din[1];
  assign n19681 = bus_adr == adri;
  assign n19682 = n19681 ? n19680 : 1'b0;
  assign n19684 = din[2];
  assign n19685 = bus_adr == adri;
  assign n19686 = n19685 ? n19684 : 1'b0;
  assign n19688 = din[3];
  assign n19689 = bus_adr == adri;
  assign n19690 = n19689 ? n19688 : 1'b0;
  assign n19692 = din[4];
  assign n19693 = bus_adr == adri;
  assign n19694 = n19693 ? n19692 : 1'b0;
  assign n19696 = din[5];
  assign n19697 = bus_adr == adri;
  assign n19698 = n19697 ? n19696 : 1'b0;
  assign n19700 = din[6];
  assign n19701 = bus_adr == adri;
  assign n19702 = n19701 ? n19700 : 1'b0;
  assign n19704 = din[7];
  assign n19705 = bus_adr == adri;
  assign n19706 = n19705 ? n19704 : 1'b0;
  assign n19708 = din[8];
  assign n19709 = bus_adr == adri;
  assign n19710 = n19709 ? n19708 : 1'b0;
  assign n19712 = din[9];
  assign n19713 = bus_adr == adri;
  assign n19714 = n19713 ? n19712 : 1'b0;
  assign n19716 = din[10];
  assign n19717 = bus_adr == adri;
  assign n19718 = n19717 ? n19716 : 1'b0;
  assign n19720 = din[11];
  assign n19721 = bus_adr == adri;
  assign n19722 = n19721 ? n19720 : 1'b0;
  assign n19724 = din[12];
  assign n19725 = bus_adr == adri;
  assign n19726 = n19725 ? n19724 : 1'b0;
  assign n19728 = din[13];
  assign n19729 = bus_adr == adri;
  assign n19730 = n19729 ? n19728 : 1'b0;
  assign n19732 = din[14];
  assign n19733 = bus_adr == adri;
  assign n19734 = n19733 ? n19732 : 1'b0;
  assign n19736 = din[15];
  assign n19737 = bus_adr == adri;
  assign n19738 = n19737 ? n19736 : 1'b0;
  assign n19740 = din[16];
  assign n19741 = bus_adr == adri;
  assign n19742 = n19741 ? n19740 : 1'b0;
  assign n19744 = din[17];
  assign n19745 = bus_adr == adri;
  assign n19746 = n19745 ? n19744 : 1'b0;
  assign n19748 = din[18];
  assign n19749 = bus_adr == adri;
  assign n19750 = n19749 ? n19748 : 1'b0;
  assign n19752 = din[19];
  assign n19753 = bus_adr == adri;
  assign n19754 = n19753 ? n19752 : 1'b0;
  assign n19756 = din[20];
  assign n19757 = bus_adr == adri;
  assign n19758 = n19757 ? n19756 : 1'b0;
  assign n19760 = din[21];
  assign n19761 = bus_adr == adri;
  assign n19762 = n19761 ? n19760 : 1'b0;
  assign n19764 = din[22];
  assign n19765 = bus_adr == adri;
  assign n19766 = n19765 ? n19764 : 1'b0;
  assign n19768 = din[23];
  assign n19769 = bus_adr == adri;
  assign n19770 = n19769 ? n19768 : 1'b0;
  assign n19772 = din[24];
  assign n19773 = bus_adr == adri;
  assign n19774 = n19773 ? n19772 : 1'b0;
  assign n19776 = din[25];
  assign n19777 = bus_adr == adri;
  assign n19778 = n19777 ? n19776 : 1'b0;
  assign n19780 = din[26];
  assign n19781 = bus_adr == adri;
  assign n19782 = n19781 ? n19780 : 1'b0;
  assign n19784 = din[27];
  assign n19785 = bus_adr == adri;
  assign n19786 = n19785 ? n19784 : 1'b0;
  assign n19788 = din[28];
  assign n19789 = bus_adr == adri;
  assign n19790 = n19789 ? n19788 : 1'b0;
  assign n19792 = din[29];
  assign n19793 = bus_adr == adri;
  assign n19794 = n19793 ? n19792 : 1'b0;
  assign n19796 = din[30];
  assign n19797 = bus_adr == adri;
  assign n19798 = n19797 ? n19796 : 1'b0;
  assign n19800 = din[31];
  assign n19801 = bus_adr == adri;
  assign n19802 = n19801 ? n19800 : 1'b0;
  assign n19804 = din[32];
  assign n19805 = bus_adr == adri;
  assign n19806 = n19805 ? n19804 : 1'b0;
  assign n19808 = din[33];
  assign n19809 = bus_adr == adri;
  assign n19810 = n19809 ? n19808 : 1'b0;
  assign n19812 = din[34];
  assign n19813 = bus_adr == adri;
  assign n19814 = n19813 ? n19812 : 1'b0;
  assign n19816 = din[35];
  assign n19817 = bus_adr == adri;
  assign n19818 = n19817 ? n19816 : 1'b0;
  assign n19820 = din[36];
  assign n19821 = bus_adr == adri;
  assign n19822 = n19821 ? n19820 : 1'b0;
  assign n19824 = din[37];
  assign n19825 = bus_adr == adri;
  assign n19826 = n19825 ? n19824 : 1'b0;
  assign n19828 = din[38];
  assign n19829 = bus_adr == adri;
  assign n19830 = n19829 ? n19828 : 1'b0;
  assign n19832 = din[39];
  assign n19833 = bus_adr == adri;
  assign n19834 = n19833 ? n19832 : 1'b0;
  assign n19836 = din[40];
  assign n19837 = bus_adr == adri;
  assign n19838 = n19837 ? n19836 : 1'b0;
  assign n19840 = din[41];
  assign n19841 = bus_adr == adri;
  assign n19842 = n19841 ? n19840 : 1'b0;
  assign n19844 = din[42];
  assign n19845 = bus_adr == adri;
  assign n19846 = n19845 ? n19844 : 1'b0;
  assign n19848 = din[43];
  assign n19849 = bus_adr == adri;
  assign n19850 = n19849 ? n19848 : 1'b0;
  assign n19852 = din[44];
  assign n19853 = bus_adr == adri;
  assign n19854 = n19853 ? n19852 : 1'b0;
  assign n19856 = din[45];
  assign n19857 = bus_adr == adri;
  assign n19858 = n19857 ? n19856 : 1'b0;
  assign n19860 = din[46];
  assign n19861 = bus_adr == adri;
  assign n19862 = n19861 ? n19860 : 1'b0;
  assign n19864 = din[47];
  assign n19865 = bus_adr == adri;
  assign n19866 = n19865 ? n19864 : 1'b0;
  assign n19868 = din[48];
  assign n19869 = bus_adr == adri;
  assign n19870 = n19869 ? n19868 : 1'b0;
  assign n19872 = din[49];
  assign n19873 = bus_adr == adri;
  assign n19874 = n19873 ? n19872 : 1'b0;
  assign n19876 = din[50];
  assign n19877 = bus_adr == adri;
  assign n19878 = n19877 ? n19876 : 1'b0;
  assign n19880 = din[51];
  assign n19881 = bus_adr == adri;
  assign n19882 = n19881 ? n19880 : 1'b0;
  assign n19884 = din[52];
  assign n19885 = bus_adr == adri;
  assign n19886 = n19885 ? n19884 : 1'b0;
  assign n19888 = din[53];
  assign n19889 = bus_adr == adri;
  assign n19890 = n19889 ? n19888 : 1'b0;
  assign n19892 = din[54];
  assign n19893 = bus_adr == adri;
  assign n19894 = n19893 ? n19892 : 1'b0;
  assign n19896 = din[55];
  assign n19897 = bus_adr == adri;
  assign n19898 = n19897 ? n19896 : 1'b0;
  assign n19900 = din[56];
  assign n19901 = bus_adr == adri;
  assign n19902 = n19901 ? n19900 : 1'b0;
  assign n19904 = din[57];
  assign n19905 = bus_adr == adri;
  assign n19906 = n19905 ? n19904 : 1'b0;
  assign n19908 = din[58];
  assign n19909 = bus_adr == adri;
  assign n19910 = n19909 ? n19908 : 1'b0;
  assign n19912 = din[59];
  assign n19913 = bus_adr == adri;
  assign n19914 = n19913 ? n19912 : 1'b0;
  assign n19916 = din[60];
  assign n19917 = bus_adr == adri;
  assign n19918 = n19917 ? n19916 : 1'b0;
  assign n19920 = din[61];
  assign n19921 = bus_adr == adri;
  assign n19922 = n19921 ? n19920 : 1'b0;
  assign n19924 = din[62];
  assign n19925 = bus_adr == adri;
  assign n19926 = n19925 ? n19924 : 1'b0;
  assign n19928 = din[63];
  assign n19929 = bus_adr == adri;
  assign n19930 = n19929 ? n19928 : 1'b0;
  assign n19932 = {n19930, n19926, n19922, n19918, n19914, n19910, n19906, n19902, n19898, n19894, n19890, n19886, n19882, n19878, n19874, n19870, n19866, n19862, n19858, n19854, n19850, n19846, n19842, n19838, n19834, n19830, n19826, n19822, n19818, n19814, n19810, n19806, n19802, n19798, n19794, n19790, n19786, n19782, n19778, n19774, n19770, n19766, n19762, n19758, n19754, n19750, n19746, n19742, n19738, n19734, n19730, n19726, n19722, n19718, n19714, n19710, n19706, n19702, n19698, n19694, n19690, n19686, n19682, n19678};
  assign n19933 = ws_step ? n19671 : dout_buffer;
  always @(posedge clk)
    n19934 <= n19933;
  initial
    n19934 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
endmodule
