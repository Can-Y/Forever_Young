// ****
// T80(b) core. In an effort to merge and maintain bug fixes ....
//
//
// Ver 300 started tidyup
// MikeJ March 2005
// Latest version from www.fpgaarcade.com (original www.opencores.org)
//
// ****
//
// T80 Registers, technology independent
//
// Version : 0244
//
// Copyright (c) 2002 Daniel Wallner (jesus@opencores.org)
//
// All rights reserved
//
// Redistribution and use in source and synthezised forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// Redistributions of source code must retain the above copyright notice,
// this list of conditions and the following disclaimer.
//
// Redistributions in synthesized form must reproduce the above copyright
// notice, this list of conditions and the following disclaimer in the
// documentation and/or other materials provided with the distribution.
//
// Neither the name of the author nor the names of other contributors may
// be used to endorse or promote products derived from this software without
// specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
// THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
// PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE AUTHOR OR CONTRIBUTORS BE
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
// INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
// CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
// ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
// POSSIBILITY OF SUCH DAMAGE.
//
// Please report bugs to the author, but before you do so, please
// make sure that this is not a derivative work and that
// you have the latest version of this file.
//
// The latest version of this file can be found at:
//      http://www.opencores.org/cvsweb.shtml/t51/
//
// Limitations :
//
// File history :
//
//      0242 : Initial release
//
//      0244 : Changed to single register file
//
// TV24 Game Boy. Derived from T80_Reg via GHDL 6; see STATUS.md for provenance.
module tv24_gb_regfile
  (input  reset_n,
   input  clk,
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
   input  [63:0] savestatebus_din,
   input  [9:0] savestatebus_adr,
   input  savestatebus_wren,
   input  savestatebus_rst,
   output [63:0] savestatebus_dout);
  wire [63:0] regsh;
  wire [63:0] regsl;
  wire [63:0] ss_regs;
  wire [63:0] ss_regs_back;
  wire [63:0] ireg_savestate_cpuregs__bus_dout;
  wire [7:0] n7690;
  wire [7:0] n7691;
  wire [7:0] n7692;
  wire [7:0] n7693;
  wire [7:0] n7694;
  wire [7:0] n7695;
  wire [7:0] n7696;
  wire [7:0] n7697;
  wire n7701;
  wire [7:0] n7702;
  wire [7:0] n7703;
  wire [7:0] n7704;
  wire [7:0] n7705;
  wire [7:0] n7706;
  wire [7:0] n7707;
  wire [7:0] n7708;
  wire [7:0] n7709;
  wire [2:0] n7712;
  wire [63:0] n7715;
  wire [2:0] n7718;
  wire [63:0] n7721;
  wire n7722;
  wire n7723;
  wire [31:0] n7724;
  wire [31:0] n7725;
  wire [31:0] n7726;
  wire [31:0] n7727;
  wire [31:0] n7728;
  wire [31:0] n7729;
  wire [31:0] n7730;
  wire [31:0] n7731;
  wire [31:0] n7732;
  wire [31:0] n7733;
  wire [31:0] n7734;
  wire [31:0] n7735;
  wire [63:0] n7736;
  wire [63:0] n7738;
  wire [2:0] n7743;
  wire [2:0] n7748;
  wire [2:0] n7753;
  wire [2:0] n7758;
  wire [2:0] n7763;
  wire [2:0] n7768;
  wire [63:0] n7771;
  reg [63:0] n7772;
  reg [63:0] n7773;
  wire n7774;
  wire n7775;
  wire n7776;
  wire n7777;
  wire n7778;
  wire n7779;
  wire n7780;
  wire n7781;
  wire n7782;
  wire n7783;
  wire n7784;
  wire n7785;
  wire n7786;
  wire n7787;
  wire n7788;
  wire n7789;
  wire n7790;
  wire n7791;
  wire [7:0] n7792;
  wire [7:0] n7793;
  wire [7:0] n7794;
  wire [7:0] n7795;
  wire [7:0] n7796;
  wire [7:0] n7797;
  wire [7:0] n7798;
  wire [7:0] n7799;
  wire [7:0] n7800;
  wire [7:0] n7801;
  wire [7:0] n7802;
  wire [7:0] n7803;
  wire [7:0] n7804;
  wire [7:0] n7805;
  wire [7:0] n7806;
  wire [7:0] n7807;
  wire [63:0] n7808;
  wire n7809;
  wire n7810;
  wire n7811;
  wire n7812;
  wire n7813;
  wire n7814;
  wire n7815;
  wire n7816;
  wire n7817;
  wire n7818;
  wire n7819;
  wire n7820;
  wire n7821;
  wire n7822;
  wire n7823;
  wire n7824;
  wire n7825;
  wire n7826;
  wire [7:0] n7827;
  wire [7:0] n7828;
  wire [7:0] n7829;
  wire [7:0] n7830;
  wire [7:0] n7831;
  wire [7:0] n7832;
  wire [7:0] n7833;
  wire [7:0] n7834;
  wire [7:0] n7835;
  wire [7:0] n7836;
  wire [7:0] n7837;
  wire [7:0] n7838;
  wire [7:0] n7839;
  wire [7:0] n7840;
  wire [7:0] n7841;
  wire [7:0] n7842;
  wire [63:0] n7843;
  wire [7:0] n7844;
  wire [7:0] n7845;
  wire [7:0] n7846;
  wire [7:0] n7847;
  wire [7:0] n7848;
  wire [7:0] n7849;
  assign doah = n7844; //(module output)
  assign doal = n7845; //(module output)
  assign dobh = n7846; //(module output)
  assign dobl = n7847; //(module output)
  assign doch = n7848; //(module output)
  assign docl = n7849; //(module output)
  assign savestatebus_dout = ireg_savestate_cpuregs__bus_dout; //(module output)
  assign regsh = n7772; // (signal)
  assign regsl = n7773; // (signal)
  assign ss_regs_back = n7771; // (signal)
  eReg_SavestateV #(0, 1, 63, 0, 64'h0000000000000000) ireg_savestate_cpuregs (
    .clk(clk),
    .BUS_Din(savestatebus_din),
    .BUS_Adr(savestatebus_adr),
    .BUS_wren(savestatebus_wren),
    .BUS_rst(savestatebus_rst),
    .Din(ss_regs_back),
    .BUS_Dout(ireg_savestate_cpuregs__bus_dout),
    .Dout(ss_regs));
  assign n7690 = regsh[39:32]; // extract
  assign n7691 = regsh[47:40]; // extract
  assign n7692 = regsh[55:48]; // extract
  assign n7693 = regsh[63:56]; // extract
  assign n7694 = regsl[39:32]; // extract
  assign n7695 = regsl[47:40]; // extract
  assign n7696 = regsl[55:48]; // extract
  assign n7697 = regsl[63:56]; // extract
  assign n7701 = ~reset_n;
  assign n7702 = ss_regs[63:56]; // extract
  assign n7703 = ss_regs[55:48]; // extract
  assign n7704 = ss_regs[47:40]; // extract
  assign n7705 = ss_regs[39:32]; // extract
  assign n7706 = ss_regs[31:24]; // extract
  assign n7707 = ss_regs[23:16]; // extract
  assign n7708 = ss_regs[15:8]; // extract
  assign n7709 = ss_regs[7:0]; // extract
  assign n7712 = 3'b111 - addra;
  assign n7715 = n7722 ? n7808 : regsh;
  assign n7718 = 3'b111 - addra;
  assign n7721 = n7723 ? n7843 : regsl;
  assign n7722 = weh & cen;
  assign n7723 = wel & cen;
  assign n7724 = {n7705, n7704, n7703, n7702};
  assign n7725 = n7715[31:0]; // extract
  assign n7726 = regsh[31:0]; // extract
  assign n7727 = n7701 ? n7726 : n7725;
  assign n7728 = n7715[63:32]; // extract
  assign n7729 = n7701 ? n7724 : n7728;
  assign n7730 = {n7709, n7708, n7707, n7706};
  assign n7731 = n7721[31:0]; // extract
  assign n7732 = regsl[31:0]; // extract
  assign n7733 = n7701 ? n7732 : n7731;
  assign n7734 = n7721[63:32]; // extract
  assign n7735 = n7701 ? n7730 : n7734;
  assign n7736 = {n7729, n7727};
  assign n7738 = {n7735, n7733};
  assign n7743 = 3'b111 - addra;
  assign n7748 = 3'b111 - addra;
  assign n7753 = 3'b111 - addrb;
  assign n7758 = 3'b111 - addrb;
  assign n7763 = 3'b111 - addrc;
  assign n7768 = 3'b111 - addrc;
  assign n7771 = {n7690, n7691, n7692, n7693, n7694, n7695, n7696, n7697};
  always @(posedge clk)
    n7772 <= n7736;
  always @(posedge clk)
    n7773 <= n7738;
  assign n7774 = n7712[2]; // extract
  assign n7775 = ~n7774;
  assign n7776 = n7712[1]; // extract
  assign n7777 = ~n7776;
  assign n7778 = n7775 & n7777;
  assign n7779 = n7775 & n7776;
  assign n7780 = n7774 & n7777;
  assign n7781 = n7774 & n7776;
  assign n7782 = n7712[0]; // extract
  assign n7783 = ~n7782;
  assign n7784 = n7778 & n7783;
  assign n7785 = n7778 & n7782;
  assign n7786 = n7779 & n7783;
  assign n7787 = n7779 & n7782;
  assign n7788 = n7780 & n7783;
  assign n7789 = n7780 & n7782;
  assign n7790 = n7781 & n7783;
  assign n7791 = n7781 & n7782;
  assign n7792 = regsh[7:0]; // extract
  assign n7793 = n7784 ? dih : n7792;
  assign n7794 = regsh[15:8]; // extract
  assign n7795 = n7785 ? dih : n7794;
  assign n7796 = regsh[23:16]; // extract
  assign n7797 = n7786 ? dih : n7796;
  assign n7798 = regsh[31:24]; // extract
  assign n7799 = n7787 ? dih : n7798;
  assign n7800 = regsh[39:32]; // extract
  assign n7801 = n7788 ? dih : n7800;
  assign n7802 = regsh[47:40]; // extract
  assign n7803 = n7789 ? dih : n7802;
  assign n7804 = regsh[55:48]; // extract
  assign n7805 = n7790 ? dih : n7804;
  assign n7806 = regsh[63:56]; // extract
  assign n7807 = n7791 ? dih : n7806;
  assign n7808 = {n7807, n7805, n7803, n7801, n7799, n7797, n7795, n7793};
  assign n7809 = n7718[2]; // extract
  assign n7810 = ~n7809;
  assign n7811 = n7718[1]; // extract
  assign n7812 = ~n7811;
  assign n7813 = n7810 & n7812;
  assign n7814 = n7810 & n7811;
  assign n7815 = n7809 & n7812;
  assign n7816 = n7809 & n7811;
  assign n7817 = n7718[0]; // extract
  assign n7818 = ~n7817;
  assign n7819 = n7813 & n7818;
  assign n7820 = n7813 & n7817;
  assign n7821 = n7814 & n7818;
  assign n7822 = n7814 & n7817;
  assign n7823 = n7815 & n7818;
  assign n7824 = n7815 & n7817;
  assign n7825 = n7816 & n7818;
  assign n7826 = n7816 & n7817;
  assign n7827 = regsl[7:0]; // extract
  assign n7828 = n7819 ? dil : n7827;
  assign n7829 = regsl[15:8]; // extract
  assign n7830 = n7820 ? dil : n7829;
  assign n7831 = regsl[23:16]; // extract
  assign n7832 = n7821 ? dil : n7831;
  assign n7833 = regsl[31:24]; // extract
  assign n7834 = n7822 ? dil : n7833;
  assign n7835 = regsl[39:32]; // extract
  assign n7836 = n7823 ? dil : n7835;
  assign n7837 = regsl[47:40]; // extract
  assign n7838 = n7824 ? dil : n7837;
  assign n7839 = regsl[55:48]; // extract
  assign n7840 = n7825 ? dil : n7839;
  assign n7841 = regsl[63:56]; // extract
  assign n7842 = n7826 ? dil : n7841;
  assign n7843 = {n7842, n7840, n7838, n7836, n7834, n7832, n7830, n7828};
  assign n7844 = regsh[n7743 * 8 +: 8]; //(Bmux)
  assign n7845 = regsl[n7748 * 8 +: 8]; //(Bmux)
  assign n7846 = regsh[n7753 * 8 +: 8]; //(Bmux)
  assign n7847 = regsl[n7758 * 8 +: 8]; //(Bmux)
  assign n7848 = regsh[n7763 * 8 +: 8]; //(Bmux)
  assign n7849 = regsl[n7768 * 8 +: 8]; //(Bmux)
endmodule
