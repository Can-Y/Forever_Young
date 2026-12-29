`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module cache_Barch_1024_24_32_0
  (input  clk,
   input  gb_on,
   input  read_enable,
   input  [23:0] read_addr,
   output [31:0] read_data,
   output read_done,
   output [63:0] read_full,
   output mem_read_ena,
   input  mem_read_done,
   output [24:0] mem_read_addr,
   input  [31:0] mem_read_data,
   input  [31:0] mem_read_data2);
  wire [2:0] state;
  wire up_low_select;
  wire [9:0] memory_addr_a;
  wire [9:0] memory_addr_b;
  wire [63:0] memory_datain;
  wire [63:0] memory_dataout;
  wire memory_we;
  wire [9:0] addrsave_addr_a;
  wire [9:0] addrsave_addr_b;
  wire [14:0] addrsave_datain;
  wire [14:0] addrsave_dataout;
  wire addrsave_we;
  wire [13:0] upperbits;
  wire [9:0] clear_counter;
  wire read_done_buffer;
  wire [9:0] n28598;
  wire [9:0] n28600;
  wire n28604;
  wire [14:0] n28606;
  wire n28607;
  wire n28608;
  wire n28609;
  wire [31:0] n28611;
  wire n28612;
  wire [31:0] n28613;
  wire [31:0] n28614;
  wire n28618;
  wire [31:0] n28619;
  wire n28621;
  wire [31:0] n28622;
  wire [31:0] n28624;
  wire [9:0] n28625;
  wire [2:0] n28627;
  wire [9:0] n28628;
  wire n28630;
  wire [24:0] n28632;
  wire [24:0] n28633;
  wire [9:0] n28634;
  wire [9:0] n28636;
  wire [13:0] n28638;
  wire [14:0] n28640;
  wire [13:0] n28641;
  wire n28642;
  wire [24:0] n28643;
  wire [2:0] n28645;
  wire n28646;
  wire [9:0] n28647;
  wire [9:0] n28648;
  wire [14:0] n28649;
  wire [13:0] n28650;
  wire n28652;
  wire [14:0] n28654;
  wire n28655;
  wire n28658;
  wire [2:0] n28661;
  wire n28663;
  wire n28664;
  wire [31:0] n28665;
  wire [31:0] n28666;
  wire [31:0] n28667;
  wire [31:0] n28668;
  wire [2:0] n28670;
  wire [63:0] n28671;
  wire [63:0] n28672;
  wire n28674;
  wire [31:0] n28675;
  wire [31:0] n28676;
  wire [31:0] n28677;
  wire [31:0] n28678;
  wire n28680;
  wire [4:0] n28681;
  reg n28684;
  reg [24:0] n28686;
  reg [2:0] n28689;
  reg n28691;
  reg [9:0] n28693;
  wire [31:0] n28694;
  wire [31:0] n28695;
  reg [31:0] n28697;
  wire [31:0] n28698;
  wire [31:0] n28699;
  reg [31:0] n28701;
  reg n28705;
  reg [9:0] n28707;
  reg [14:0] n28710;
  reg n28715;
  reg [13:0] n28717;
  reg [9:0] n28719;
  wire n28721;
  wire [24:0] n28723;
  wire [2:0] n28725;
  wire n28726;
  wire [9:0] n28727;
  wire [63:0] n28728;
  wire [63:0] n28729;
  wire n28731;
  wire [9:0] n28733;
  wire [14:0] n28734;
  wire n28736;
  wire [13:0] n28738;
  wire [9:0] n28740;
  reg n28754;
  reg [24:0] n28755;
  reg [2:0] n28756;
  reg n28757;
  reg [9:0] n28758;
  reg [63:0] n28759;
  reg n28760;
  reg [9:0] n28761;
  reg [14:0] n28762;
  reg n28763;
  reg [13:0] n28764;
  reg [9:0] n28765;
  assign read_data = n28613; //(module output)
  assign read_done = read_done_buffer; //(module output)
  assign read_full = memory_dataout; //(module output)
  assign mem_read_ena = n28754; //(module output)
  assign mem_read_addr = n28755; //(module output)
  assign state = n28756;
  assign up_low_select = n28757;
  assign memory_addr_a = n28598; // (signal)
  assign memory_addr_b = n28758; // (signal)
  assign memory_datain = n28759; // (signal)
  assign memory_we = n28760;
  assign addrsave_addr_a = n28600; // (signal)
  assign addrsave_addr_b = n28761; // (signal)
  assign addrsave_datain = n28762; // (signal)
  assign addrsave_we = n28763;
  assign upperbits = n28764; // (signal)
  assign clear_counter = n28765; // (signal)
  assign read_done_buffer = n28609;
  gba_iwram_byte_Brtl_64_10 irammemory (
    .clk(clk),
    .addr_r(memory_addr_a),
    .addr_w(memory_addr_b),
    .data_in(memory_datain),
    .we(memory_we),
    .data_out(memory_dataout));
  gba_iwram_byte_Brtl_15_10 iramaddrsave (
    .clk(clk),
    .addr_r(addrsave_addr_a),
    .addr_w(addrsave_addr_b),
    .data_in(addrsave_datain),
    .we(addrsave_we),
    .data_out(addrsave_dataout));
  assign n28598 = read_addr[10:1]; // extract
  assign n28600 = read_addr[10:1]; // extract
  assign n28604 = state == 3'b010;
  assign n28606 = {1'b0, upperbits};
  assign n28607 = addrsave_dataout == n28606;
  assign n28608 = n28607 & n28604;
  assign n28609 = n28608 ? 1'b1 : 1'b0;
  assign n28611 = memory_dataout[31:0]; // extract
  assign n28612 = ~up_low_select;
  assign n28613 = n28612 ? n28611 : n28614;
  assign n28614 = memory_dataout[63:32]; // extract
  assign n28618 = ~gb_on;
  assign n28619 = {22'b0, clear_counter};  // uext
  assign n28621 = $signed(n28619) < $signed(32'b00000000000000000000001111111111);
  assign n28622 = {22'b0, clear_counter};  // uext
  assign n28624 = n28622 + 32'b00000000000000000000000000000001;
  assign n28625 = n28624[9:0];  // trunc
  assign n28627 = n28621 ? state : 3'b000;
  assign n28628 = n28621 ? n28625 : clear_counter;
  assign n28630 = state == 3'b001;
  assign n28632 = {1'b0, read_addr};  // uext
  assign n28633 = 25'b0000000000000000000000000 + n28632;
  assign n28634 = read_addr[10:1]; // extract
  assign n28636 = read_addr[10:1]; // extract
  assign n28638 = read_addr[23:10]; // extract
  assign n28640 = {1'b0, n28638};
  assign n28641 = read_addr[23:10]; // extract
  assign n28642 = read_addr[0]; // extract
  assign n28643 = read_enable ? n28633 : n28755;
  assign n28645 = read_enable ? 3'b010 : state;
  assign n28646 = read_enable ? n28642 : up_low_select;
  assign n28647 = read_enable ? n28634 : memory_addr_b;
  assign n28648 = read_enable ? n28636 : addrsave_addr_b;
  assign n28649 = read_enable ? n28640 : addrsave_datain;
  assign n28650 = read_enable ? n28641 : upperbits;
  assign n28652 = state == 3'b000;
  assign n28654 = {1'b0, upperbits};
  assign n28655 = addrsave_dataout == n28654;
  assign n28658 = n28655 ? 1'b0 : 1'b1;
  assign n28661 = n28655 ? 3'b000 : 3'b011;
  assign n28663 = state == 3'b010;
  assign n28664 = ~up_low_select;
  assign n28665 = memory_datain[31:0]; // extract
  assign n28666 = n28664 ? mem_read_data : n28665;
  assign n28667 = memory_datain[63:32]; // extract
  assign n28668 = n28664 ? n28667 : mem_read_data;
  assign n28670 = mem_read_done ? 3'b100 : state;
  assign n28671 = {n28668, n28666};
  assign n28672 = mem_read_done ? n28671 : memory_datain;
  assign n28674 = state == 3'b011;
  assign n28675 = memory_datain[31:0]; // extract
  assign n28676 = up_low_select ? mem_read_data2 : n28675;
  assign n28677 = memory_datain[63:32]; // extract
  assign n28678 = up_low_select ? n28677 : mem_read_data2;
  assign n28680 = state == 3'b100;
  assign n28681 = {n28680, n28674, n28663, n28652, n28630};
  always @*
    case (n28681)
      5'b10000: n28684 = 1'b0;
      5'b01000: n28684 = 1'b0;
      5'b00100: n28684 = n28658;
      5'b00010: n28684 = 1'b0;
      5'b00001: n28684 = 1'b0;
      default: n28684 = 1'bX;
    endcase
  always @*
    case (n28681)
      5'b10000: n28686 = n28755;
      5'b01000: n28686 = n28755;
      5'b00100: n28686 = n28755;
      5'b00010: n28686 = n28643;
      5'b00001: n28686 = n28755;
      default: n28686 = 25'bX;
    endcase
  always @*
    case (n28681)
      5'b10000: n28689 = 3'b000;
      5'b01000: n28689 = n28670;
      5'b00100: n28689 = n28661;
      5'b00010: n28689 = n28645;
      5'b00001: n28689 = n28627;
      default: n28689 = 3'bX;
    endcase
  always @*
    case (n28681)
      5'b10000: n28691 = up_low_select;
      5'b01000: n28691 = up_low_select;
      5'b00100: n28691 = up_low_select;
      5'b00010: n28691 = n28646;
      5'b00001: n28691 = up_low_select;
      default: n28691 = 1'bX;
    endcase
  always @*
    case (n28681)
      5'b10000: n28693 = memory_addr_b;
      5'b01000: n28693 = memory_addr_b;
      5'b00100: n28693 = memory_addr_b;
      5'b00010: n28693 = n28647;
      5'b00001: n28693 = memory_addr_b;
      default: n28693 = 10'bX;
    endcase
  assign n28694 = n28672[31:0]; // extract
  assign n28695 = memory_datain[31:0]; // extract
  always @*
    case (n28681)
      5'b10000: n28697 = n28676;
      5'b01000: n28697 = n28694;
      5'b00100: n28697 = n28695;
      5'b00010: n28697 = n28695;
      5'b00001: n28697 = n28695;
      default: n28697 = 32'bX;
    endcase
  assign n28698 = n28672[63:32]; // extract
  assign n28699 = memory_datain[63:32]; // extract
  always @*
    case (n28681)
      5'b10000: n28701 = n28678;
      5'b01000: n28701 = n28698;
      5'b00100: n28701 = n28699;
      5'b00010: n28701 = n28699;
      5'b00001: n28701 = n28699;
      default: n28701 = 32'bX;
    endcase
  always @*
    case (n28681)
      5'b10000: n28705 = 1'b1;
      5'b01000: n28705 = 1'b0;
      5'b00100: n28705 = 1'b0;
      5'b00010: n28705 = 1'b0;
      5'b00001: n28705 = 1'b0;
      default: n28705 = 1'bX;
    endcase
  always @*
    case (n28681)
      5'b10000: n28707 = addrsave_addr_b;
      5'b01000: n28707 = addrsave_addr_b;
      5'b00100: n28707 = addrsave_addr_b;
      5'b00010: n28707 = n28648;
      5'b00001: n28707 = clear_counter;
      default: n28707 = 10'bX;
    endcase
  always @*
    case (n28681)
      5'b10000: n28710 = addrsave_datain;
      5'b01000: n28710 = addrsave_datain;
      5'b00100: n28710 = addrsave_datain;
      5'b00010: n28710 = n28649;
      5'b00001: n28710 = 15'b111111111111111;
      default: n28710 = 15'bX;
    endcase
  always @*
    case (n28681)
      5'b10000: n28715 = 1'b1;
      5'b01000: n28715 = 1'b0;
      5'b00100: n28715 = 1'b0;
      5'b00010: n28715 = 1'b0;
      5'b00001: n28715 = 1'b1;
      default: n28715 = 1'bX;
    endcase
  always @*
    case (n28681)
      5'b10000: n28717 = upperbits;
      5'b01000: n28717 = upperbits;
      5'b00100: n28717 = upperbits;
      5'b00010: n28717 = n28650;
      5'b00001: n28717 = upperbits;
      default: n28717 = 14'bX;
    endcase
  always @*
    case (n28681)
      5'b10000: n28719 = clear_counter;
      5'b01000: n28719 = clear_counter;
      5'b00100: n28719 = clear_counter;
      5'b00010: n28719 = clear_counter;
      5'b00001: n28719 = n28628;
      default: n28719 = 10'bX;
    endcase
  assign n28721 = n28618 ? 1'b0 : n28684;
  assign n28723 = n28618 ? n28755 : n28686;
  assign n28725 = n28618 ? 3'b001 : n28689;
  assign n28726 = n28618 ? up_low_select : n28691;
  assign n28727 = n28618 ? memory_addr_b : n28693;
  assign n28728 = {n28701, n28697};
  assign n28729 = n28618 ? memory_datain : n28728;
  assign n28731 = n28618 ? 1'b0 : n28705;
  assign n28733 = n28618 ? addrsave_addr_b : n28707;
  assign n28734 = n28618 ? addrsave_datain : n28710;
  assign n28736 = n28618 ? 1'b0 : n28715;
  assign n28738 = n28618 ? upperbits : n28717;
  assign n28740 = n28618 ? 10'b0000000000 : n28719;
  always @(posedge clk)
    n28754 <= n28721;
  initial
    n28754 = 1'b0;
  always @(posedge clk)
    n28755 <= n28723;
  initial
    n28755 = 25'b0000000000000000000000000;
  always @(posedge clk)
    n28756 <= n28725;
  initial
    n28756 = 3'b000;
  always @(posedge clk)
    n28757 <= n28726;
  initial
    n28757 = 1'b0;
  always @(posedge clk)
    n28758 <= n28727;
  always @(posedge clk)
    n28759 <= n28729;
  always @(posedge clk)
    n28760 <= n28731;
  initial
    n28760 = 1'b1;
  always @(posedge clk)
    n28761 <= n28733;
  always @(posedge clk)
    n28762 <= n28734;
  always @(posedge clk)
    n28763 <= n28736;
  initial
    n28763 = 1'b1;
  always @(posedge clk)
    n28764 <= n28738;
  always @(posedge clk)
    n28765 <= n28740;
  initial n28758 = 0;
  initial n28759 = 0;
  initial n28761 = 0;
  initial n28762 = 0;
  initial n28764 = 0;
  initial n28765 = 0;
endmodule
