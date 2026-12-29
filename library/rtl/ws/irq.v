// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_irq
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  iscolor,
   output irqrequest,
   output [9:0] irqvector,
   input  irq_linecomp,
   input  irq_vblanktmr,
   input  irq_vblank,
   input  irq_hblanktmr,
   input  irq_serialsend,
   input  irq_serialreceive,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   output [7:0] export_irq,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] int_base;
  wire [7:0] int_base_back;
  wire [7:0] int_enable;
  wire [7:0] int_status;
  wire int_enable_written;
  wire int_ack_written;
  wire [31:0] reg_wired_or;
  wire [7:0] ss_irq;
  wire [7:0] ss_irq_back;
  wire [7:0] gh_ireg_int_base__bus_dout ;
  wire gh_ireg_int_base__written ;
  wire [7:0] gh_ireg_int_enable__bus_dout ;
  wire [7:0] gh_ireg_int_status__bus_dout ;
  wire [7:0] gh_ireg_int_status__dout ;
  wire gh_ireg_int_status__written ;
  wire [7:0] gh_ireg_int_ack__bus_dout ;
  wire [7:0] gh_ireg_int_ack__dout ;
  localparam [7:0] n14578 = 8'b00000000;
  wire [7:0] n14581;
  wire [7:0] n14582;
  wire [7:0] n14584;
  wire [7:0] n14588;
  wire [7:0] n14589;
  wire [7:0] n14590;
  wire [7:0] n14591;
  wire [7:0] n14592;
  wire [7:0] n14593;
  wire [7:0] n14594;
  wire [7:0] n14599;
  wire n14601;
  wire n14602;
  wire n14607;
  wire n14608;
  wire n14610;
  wire n14611;
  wire n14612;
  wire n14613;
  wire n14615;
  wire n14616;
  wire n14617;
  wire n14618;
  wire n14620;
  wire n14621;
  wire n14622;
  wire n14623;
  wire n14625;
  wire n14626;
  wire n14627;
  wire n14628;
  wire n14630;
  wire n14631;
  wire n14632;
  wire n14633;
  wire n14635;
  wire n14636;
  wire n14637;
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
  wire n14653;
  wire n14654;
  wire n14656;
  wire n14657;
  wire n14659;
  wire n14660;
  wire n14662;
  wire [7:0] n14663;
  wire [1:0] n14664;
  wire [7:0] n14665;
  wire [7:0] n14666;
  wire n14667;
  wire n14669;
  wire n14670;
  wire n14671;
  wire n14673;
  wire n14674;
  wire n14675;
  wire n14677;
  wire n14678;
  wire n14679;
  wire n14681;
  wire n14682;
  wire n14683;
  wire n14685;
  wire n14686;
  wire n14687;
  wire n14689;
  wire n14690;
  wire n14691;
  wire n14693;
  wire n14694;
  wire [1:0] n14695;
  wire [4:0] n14696;
  wire [1:0] n14697;
  wire [1:0] n14698;
  wire [4:0] n14699;
  wire [4:0] n14700;
  wire n14702;
  wire n14703;
  wire n14704;
  wire n14705;
  wire [30:0] n14706;
  wire [31:0] n14707;
  wire [31:0] n14709;
  wire [31:0] n14711;
  wire [30:0] n14712;
  wire [9:0] n14713;
  wire [9:0] n14714;
  wire n14715;
  wire n14716;
  wire n14717;
  wire [30:0] n14718;
  wire [31:0] n14719;
  wire [31:0] n14721;
  wire [31:0] n14723;
  wire [30:0] n14724;
  wire [9:0] n14725;
  wire [9:0] n14726;
  wire n14727;
  wire n14728;
  wire n14729;
  wire [30:0] n14730;
  wire [31:0] n14731;
  wire [31:0] n14733;
  wire [31:0] n14735;
  wire [30:0] n14736;
  wire [9:0] n14737;
  wire [9:0] n14738;
  wire n14739;
  wire n14740;
  wire n14741;
  wire [30:0] n14742;
  wire [31:0] n14743;
  wire [31:0] n14745;
  wire [31:0] n14747;
  wire [30:0] n14748;
  wire [9:0] n14749;
  wire [9:0] n14750;
  wire n14751;
  wire n14752;
  wire n14753;
  wire [30:0] n14754;
  wire [31:0] n14755;
  wire [31:0] n14757;
  wire [31:0] n14759;
  wire [30:0] n14760;
  wire [9:0] n14761;
  wire [9:0] n14762;
  wire n14763;
  wire n14764;
  wire n14765;
  wire [30:0] n14766;
  wire [31:0] n14767;
  wire [31:0] n14769;
  wire [31:0] n14771;
  wire [30:0] n14772;
  wire [9:0] n14773;
  wire [9:0] n14774;
  wire n14775;
  wire n14776;
  wire n14777;
  wire [30:0] n14778;
  wire [31:0] n14779;
  wire [31:0] n14781;
  wire [31:0] n14783;
  wire [30:0] n14784;
  wire [9:0] n14785;
  wire [9:0] n14786;
  wire n14787;
  wire n14788;
  wire n14789;
  wire [30:0] n14790;
  wire [31:0] n14791;
  wire [31:0] n14793;
  wire [31:0] n14795;
  wire [30:0] n14796;
  wire [9:0] n14797;
  wire [9:0] n14798;
  wire [9:0] n14799;
  wire [7:0] n14800;
  wire [7:0] n14801;
  wire [9:0] n14802;
  wire [7:0] n14803;
  wire [31:0] n14811;
  wire [9:0] n14812;
  reg [9:0] n14813;
  wire [7:0] n14814;
  reg [7:0] n14815;
  assign irqrequest = n14602;
  assign irqvector = n14813;
  assign regbus_dout = n14594;
  assign export_irq = int_status;
  assign int_base_back = n14582;
  assign int_status = n14815;
  assign reg_wired_or = n14811;
  assign ss_irq_back = int_status;
  wsu_ereg_111 ireg_int_base (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(int_base_back),
    .bus_dout(gh_ireg_int_base__bus_dout ),
    .dout(int_base),
    .written());
  wsu_ereg_110 ireg_int_enable (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(int_enable),
    .bus_dout(gh_ireg_int_enable__bus_dout ),
    .dout(int_enable),
    .written(int_enable_written));
  wsu_ereg_109 ireg_int_status (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(int_status),
    .bus_dout(gh_ireg_int_status__bus_dout ),
    .dout(),
    .written());
  wsu_ereg_108 ireg_int_ack (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(8'b00000000),
    .bus_dout(gh_ireg_int_ack__bus_dout ),
    .dout(),
    .written(int_ack_written));
  assign n14581 = int_base & 8'b11111110;
  assign n14582 = iscolor ? n14581 : n14584;
  assign n14584 = int_base & 8'b11111000;
  assign n14588 = reg_wired_or[31:24];
  assign n14589 = reg_wired_or[23:16];
  assign n14590 = n14588 | n14589;
  assign n14591 = reg_wired_or[15:8];
  assign n14592 = n14590 | n14591;
  assign n14593 = reg_wired_or[7:0];
  assign n14594 = n14592 | n14593;
  wsu_ereg_ss_8 iss_irq (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_irq_back),
    .bus_dout(ssbus_dout),
    .dout(ss_irq));
  assign n14599 = int_status & int_enable;
  assign n14601 = n14599 != 8'b00000000;
  assign n14602 = n14601 ? 1'b1 : 1'b0;
  assign n14607 = int_enable[0];
  assign n14608 = n14607 & irq_serialsend;
  assign n14610 = int_status[0];
  assign n14611 = n14608 ? 1'b1 : n14610;
  assign n14612 = int_enable[3];
  assign n14613 = n14612 & irq_serialreceive;
  assign n14615 = int_status[3];
  assign n14616 = n14613 ? 1'b1 : n14615;
  assign n14617 = int_enable[4];
  assign n14618 = n14617 & irq_linecomp;
  assign n14620 = int_status[4];
  assign n14621 = n14618 ? 1'b1 : n14620;
  assign n14622 = int_enable[5];
  assign n14623 = n14622 & irq_vblanktmr;
  assign n14625 = int_status[5];
  assign n14626 = n14623 ? 1'b1 : n14625;
  assign n14627 = int_enable[6];
  assign n14628 = n14627 & irq_vblank;
  assign n14630 = int_status[6];
  assign n14631 = n14628 ? 1'b1 : n14630;
  assign n14632 = int_enable[7];
  assign n14633 = n14632 & irq_hblanktmr;
  assign n14635 = int_status[7];
  assign n14636 = n14633 ? 1'b1 : n14635;
  assign n14637 = regbus_din[0];
  assign n14639 = n14637 ? 1'b0 : n14611;
  assign n14640 = regbus_din[1];
  assign n14642 = int_status[1];
  assign n14643 = n14640 ? 1'b0 : n14642;
  assign n14644 = regbus_din[2];
  assign n14646 = int_status[2];
  assign n14647 = n14644 ? 1'b0 : n14646;
  assign n14648 = regbus_din[3];
  assign n14650 = n14648 ? 1'b0 : n14616;
  assign n14651 = regbus_din[4];
  assign n14653 = n14651 ? 1'b0 : n14621;
  assign n14654 = regbus_din[5];
  assign n14656 = n14654 ? 1'b0 : n14626;
  assign n14657 = regbus_din[6];
  assign n14659 = n14657 ? 1'b0 : n14631;
  assign n14660 = regbus_din[7];
  assign n14662 = n14660 ? 1'b0 : n14636;
  assign n14663 = {n14662, n14659, n14656, n14653, n14650, n14647, n14643, n14639};
  assign n14664 = int_status[2:1];
  assign n14665 = {n14636, n14631, n14626, n14621, n14616, n14664, n14611};
  assign n14666 = int_enable_written ? n14663 : n14665;
  assign n14667 = regbus_din[0];
  assign n14669 = n14666[0];
  assign n14670 = n14667 ? 1'b0 : n14669;
  assign n14671 = regbus_din[1];
  assign n14673 = n14666[1];
  assign n14674 = n14671 ? 1'b0 : n14673;
  assign n14675 = regbus_din[3];
  assign n14677 = n14666[3];
  assign n14678 = n14675 ? 1'b0 : n14677;
  assign n14679 = regbus_din[4];
  assign n14681 = n14666[4];
  assign n14682 = n14679 ? 1'b0 : n14681;
  assign n14683 = regbus_din[5];
  assign n14685 = n14666[5];
  assign n14686 = n14683 ? 1'b0 : n14685;
  assign n14687 = regbus_din[6];
  assign n14689 = n14666[6];
  assign n14690 = n14687 ? 1'b0 : n14689;
  assign n14691 = regbus_din[7];
  assign n14693 = n14666[7];
  assign n14694 = n14691 ? 1'b0 : n14693;
  assign n14695 = {n14674, n14670};
  assign n14696 = {n14694, n14690, n14686, n14682, n14678};
  assign n14697 = n14666[1:0];
  assign n14698 = int_ack_written ? n14695 : n14697;
  assign n14699 = n14666[7:3];
  assign n14700 = int_ack_written ? n14696 : n14699;
  assign n14702 = n14666[2];
  assign n14703 = int_status[0];
  assign n14704 = int_enable[0];
  assign n14705 = n14704 & n14703;
  assign n14706 = {23'b0, int_base_back};  // uext
  assign n14707 = {1'b0, n14706};  // uext
  assign n14709 = n14707 + 32'b00000000000000000000000000000000;
  assign n14711 = $signed(n14709) * $signed(32'b00000000000000000000000000000100); // smul
  assign n14712 = n14711[30:0];  // trunc
  assign n14713 = n14712[9:0];  // trunc
  assign n14714 = n14705 ? n14713 : n14813;
  assign n14715 = int_status[1];
  assign n14716 = int_enable[1];
  assign n14717 = n14716 & n14715;
  assign n14718 = {23'b0, int_base_back};  // uext
  assign n14719 = {1'b0, n14718};  // uext
  assign n14721 = n14719 + 32'b00000000000000000000000000000001;
  assign n14723 = $signed(n14721) * $signed(32'b00000000000000000000000000000100); // smul
  assign n14724 = n14723[30:0];  // trunc
  assign n14725 = n14724[9:0];  // trunc
  assign n14726 = n14717 ? n14725 : n14714;
  assign n14727 = int_status[2];
  assign n14728 = int_enable[2];
  assign n14729 = n14728 & n14727;
  assign n14730 = {23'b0, int_base_back};  // uext
  assign n14731 = {1'b0, n14730};  // uext
  assign n14733 = n14731 + 32'b00000000000000000000000000000010;
  assign n14735 = $signed(n14733) * $signed(32'b00000000000000000000000000000100); // smul
  assign n14736 = n14735[30:0];  // trunc
  assign n14737 = n14736[9:0];  // trunc
  assign n14738 = n14729 ? n14737 : n14726;
  assign n14739 = int_status[3];
  assign n14740 = int_enable[3];
  assign n14741 = n14740 & n14739;
  assign n14742 = {23'b0, int_base_back};  // uext
  assign n14743 = {1'b0, n14742};  // uext
  assign n14745 = n14743 + 32'b00000000000000000000000000000011;
  assign n14747 = $signed(n14745) * $signed(32'b00000000000000000000000000000100); // smul
  assign n14748 = n14747[30:0];  // trunc
  assign n14749 = n14748[9:0];  // trunc
  assign n14750 = n14741 ? n14749 : n14738;
  assign n14751 = int_status[4];
  assign n14752 = int_enable[4];
  assign n14753 = n14752 & n14751;
  assign n14754 = {23'b0, int_base_back};  // uext
  assign n14755 = {1'b0, n14754};  // uext
  assign n14757 = n14755 + 32'b00000000000000000000000000000100;
  assign n14759 = $signed(n14757) * $signed(32'b00000000000000000000000000000100); // smul
  assign n14760 = n14759[30:0];  // trunc
  assign n14761 = n14760[9:0];  // trunc
  assign n14762 = n14753 ? n14761 : n14750;
  assign n14763 = int_status[5];
  assign n14764 = int_enable[5];
  assign n14765 = n14764 & n14763;
  assign n14766 = {23'b0, int_base_back};  // uext
  assign n14767 = {1'b0, n14766};  // uext
  assign n14769 = n14767 + 32'b00000000000000000000000000000101;
  assign n14771 = $signed(n14769) * $signed(32'b00000000000000000000000000000100); // smul
  assign n14772 = n14771[30:0];  // trunc
  assign n14773 = n14772[9:0];  // trunc
  assign n14774 = n14765 ? n14773 : n14762;
  assign n14775 = int_status[6];
  assign n14776 = int_enable[6];
  assign n14777 = n14776 & n14775;
  assign n14778 = {23'b0, int_base_back};  // uext
  assign n14779 = {1'b0, n14778};  // uext
  assign n14781 = n14779 + 32'b00000000000000000000000000000110;
  assign n14783 = $signed(n14781) * $signed(32'b00000000000000000000000000000100); // smul
  assign n14784 = n14783[30:0];  // trunc
  assign n14785 = n14784[9:0];  // trunc
  assign n14786 = n14777 ? n14785 : n14774;
  assign n14787 = int_status[7];
  assign n14788 = int_enable[7];
  assign n14789 = n14788 & n14787;
  assign n14790 = {23'b0, int_base_back};  // uext
  assign n14791 = {1'b0, n14790};  // uext
  assign n14793 = n14791 + 32'b00000000000000000000000000000111;
  assign n14795 = $signed(n14793) * $signed(32'b00000000000000000000000000000100); // smul
  assign n14796 = n14795[30:0];  // trunc
  assign n14797 = n14796[9:0];  // trunc
  assign n14798 = n14789 ? n14797 : n14786;
  assign n14799 = ce ? n14798 : n14813;
  assign n14800 = {n14700, n14702, n14698};
  assign n14801 = ce ? n14800 : int_status;
  assign n14802 = reset ? n14813 : n14799;
  assign n14803 = reset ? ss_irq : n14801;
  assign n14811 = {gh_ireg_int_base__bus_dout , gh_ireg_int_enable__bus_dout , gh_ireg_int_status__bus_dout , gh_ireg_int_ack__bus_dout };
  assign n14812 = ws_step ? n14802 : n14813;
  always @(posedge clk)
    n14813 <= n14812;
  initial
    n14813 = 10'b0000000000;
  assign n14814 = ws_step ? n14803 : int_status;
  always @(posedge clk)
    n14815 <= n14814;
endmodule
