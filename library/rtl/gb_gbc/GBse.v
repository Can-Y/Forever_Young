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
// Z80 compatible microprocessor core, synchronous top level with clock enable
// Different timing than the original z80
// Inputs needs to be synchronous and outputs may glitch
//
// Version : 0240
//
// Copyright (c) 2001-2002 Daniel Wallner (jesus@opencores.org)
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
//      http://www.opencores.org/cvsweb.shtml/t80/
//
// Limitations :
//
// File history :
//
//      0235 : First release
//
//      0236 : Added T2Write generic
//
//      0237 : Fixed T2Write with wait state
//
//      0238 : Updated for T80 interface change
//
//      0240 : Updated for T80 interface change
//
//      0242 : Updated for T80 interface change
//
// TV24 Game Boy. Derived from GBse via GHDL 6; see STATUS.md for provenance.
module GBse
  (input  RESET_n,
   input  CLK_n,
   input  CLKEN,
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
   output STOP,
   output [15:0] A,
   input  [7:0] DI,
   output [7:0] DO,
   output [2:0] TS,
   input  isGBC,
   input  [63:0] SaveStateBus_Din,
   input  [9:0] SaveStateBus_Adr,
   input  SaveStateBus_wren,
   input  SaveStateBus_rst,
   output [63:0] SaveStateBus_Dout);
  wire intcycle_n;
  wire noread;
  wire write;
  wire iorq;
  wire [7:0] di_reg;
  wire [2:0] mcycle;
  wire [2:0] tstate;
  wire [127:0] reg_wired_or;
  wire [11:0] ss_gbse;
  wire [11:0] ss_gbse_back;
  wire [63:0] ireg_savestate_gbse__bus_dout;
  wire [63:0] n18;
  wire [63:0] n19;
  wire [63:0] n20;
  wire u0_n22;
  wire u0_n23;
  wire u0_n24;
  wire u0_n25;
  wire u0_n26;
  wire u0_n27;
  wire u0_n28;
  wire [15:0] u0_n29;
  wire [7:0] u0_n30;
  wire [2:0] u0_n31;
  wire [2:0] u0_n32;
  wire u0_n33;
  wire u0_n35;
  wire [63:0] u0_n36;
  wire u0__inte;
  wire n69;
  wire n70;
  wire n71;
  wire n72;
  wire n73;
  wire [7:0] n74;
  wire n76;
  wire n78;
  wire n80;
  wire n81;
  wire n82;
  wire n83;
  wire n85;
  wire n87;
  wire n89;
  wire n91;
  wire n93;
  wire n94;
  wire n95;
  wire n97;
  wire n100;
  wire n102;
  wire n104;
  wire n105;
  wire n106;
  wire n107;
  wire n108;
  wire n109;
  wire n110;
  wire n112;
  wire n114;
  wire n117;
  wire n119;
  wire n121;
  wire n122;
  wire n123;
  wire n124;
  wire n125;
  wire n126;
  wire n129;
  wire n131;
  wire n132;
  wire n134;
  wire n136;
  wire n137;
  wire n140;
  wire n142;
  wire n145;
  wire n148;
  wire n149;
  wire [7:0] n150;
  wire n151;
  wire n152;
  wire n153;
  wire n154;
  wire n155;
  wire n156;
  wire n157;
  wire n158;
  wire n159;
  wire [7:0] n160;
  wire [127:0] n167;
  wire [11:0] n168;
  reg n169;
  reg n170;
  reg n171;
  reg n172;
  reg [7:0] n173;
  wire [7:0] n9417;
  assign M1_n = u0_n22; //(module output)
  assign MREQ_n = n169; //(module output)
  assign IORQ_n = n170; //(module output)
  assign RD_n = n171; //(module output)
  assign WR_n = n172; //(module output)
  assign RFSH_n = u0_n26; //(module output)
  assign HALT_n = u0_n27; //(module output)
  assign BUSAK_n = u0_n28; //(module output)
  assign STOP = u0_n35; //(module output)
  assign A = u0_n29; //(module output)
  assign DO = u0_n30; //(module output)
  assign TS = tstate; //(module output)
  assign SaveStateBus_Dout = n20; //(module output)
  assign intcycle_n = u0_n33; // (signal)
  assign noread = u0_n24; // (signal)
  assign write = u0_n25; // (signal)
  assign iorq = u0_n23; // (signal)
  assign di_reg = n173; // (signal)
  assign mcycle = u0_n31; // (signal)
  assign tstate = u0_n32; // (signal)
  assign reg_wired_or = n167; // (signal)
  assign ss_gbse_back = n168; // (signal)
  eReg_SavestateV #(0, 0, 11, 0, 64'h000000000000000F) ireg_savestate_gbse (
    .clk(CLK_n),
    .BUS_Din(SaveStateBus_Din),
    .BUS_Adr(SaveStateBus_Adr),
    .BUS_wren(SaveStateBus_wren),
    .BUS_rst(SaveStateBus_rst),
    .Din(ss_gbse_back),
    .BUS_Dout(ireg_savestate_gbse__bus_dout),
    .Dout(ss_gbse));
  assign n18 = reg_wired_or[127:64]; // extract
  assign n19 = reg_wired_or[63:0]; // extract
  assign n20 = n18 | n19;
  assign u0_n30 = n9417; // (signal)
  tv24_gb_t80 u0 (
    .reset_n(RESET_n),
    .clk_n(CLK_n),
    .cen(CLKEN),
    .wait_n(WAIT_n),
    .int_n(INT_n),
    .nmi_n(NMI_n),
    .busrq_n(BUSRQ_n),
    .dinst(DI),
    .di(di_reg),
    .isgbc(isGBC),
    .savestatebus_din(SaveStateBus_Din),
    .savestatebus_adr(SaveStateBus_Adr),
    .savestatebus_wren(SaveStateBus_wren),
    .savestatebus_rst(SaveStateBus_rst),
    .m1_n(u0_n22),
    .iorq(u0_n23),
    .noread(u0_n24),
    .write(u0_n25),
    .rfsh_n(u0_n26),
    .halt_n(u0_n27),
    .busak_n(u0_n28),
    .a(u0_n29),
    .\do (n9417),
    .mc(u0_n31),
    .ts(u0_n32),
    .intcycle_n(u0_n33),
    .inte(),
    .stop(u0_n35),
    .savestatebus_dout(u0_n36));
  assign n69 = ~RESET_n;
  assign n70 = ss_gbse[0]; // extract
  assign n71 = ss_gbse[1]; // extract
  assign n72 = ss_gbse[2]; // extract
  assign n73 = ss_gbse[3]; // extract
  assign n74 = ss_gbse[11:4]; // extract
  assign n76 = mcycle == 3'b001;
  assign n78 = tstate == 3'b001;
  assign n80 = tstate == 3'b010;
  assign n81 = n78 | n80;
  assign n82 = ~intcycle_n;
  assign n83 = ~intcycle_n;
  assign n85 = n81 ? n83 : 1'b1;
  assign n87 = n81 ? n82 : 1'b1;
  assign n89 = tstate == 3'b011;
  assign n91 = n89 ? 1'b0 : n85;
  assign n93 = mcycle == 3'b011;
  assign n94 = ~intcycle_n;
  assign n95 = n94 & n93;
  assign n97 = tstate == 3'b010;
  assign n100 = n97 ? 1'b0 : 1'b1;
  assign n102 = tstate == 3'b001;
  assign n104 = tstate == 3'b010;
  assign n105 = n102 | n104;
  assign n106 = ~noread;
  assign n107 = ~write;
  assign n108 = n107 & n106;
  assign n109 = n108 & n105;
  assign n110 = ~iorq;
  assign n112 = n109 ? iorq : 1'b1;
  assign n114 = n109 ? n110 : 1'b1;
  assign n117 = n109 ? 1'b0 : 1'b1;
  assign n119 = tstate == 3'b001;
  assign n121 = tstate == 3'b010;
  assign n122 = n119 | n121;
  assign n123 = write & n122;
  assign n124 = ~iorq;
  assign n125 = n123 ? iorq : n112;
  assign n126 = n123 ? n124 : n114;
  assign n129 = n123 ? 1'b0 : 1'b1;
  assign n131 = n95 ? 1'b1 : n125;
  assign n132 = n95 ? n100 : n126;
  assign n134 = n95 ? 1'b1 : n117;
  assign n136 = n95 ? 1'b1 : n129;
  assign n137 = n76 ? n91 : n131;
  assign n140 = n76 ? 1'b1 : n132;
  assign n142 = n76 ? n87 : n134;
  assign n145 = n76 ? 1'b1 : n136;
  assign n148 = tstate == 3'b011;
  assign n149 = WAIT_n & n148;
  assign n150 = n155 ? DI : di_reg;
  assign n151 = CLKEN ? n137 : n169;
  assign n152 = CLKEN ? n140 : n170;
  assign n153 = CLKEN ? n142 : n171;
  assign n154 = CLKEN ? n145 : n172;
  assign n155 = n149 & CLKEN;
  assign n156 = n69 ? n73 : n151;
  assign n157 = n69 ? n72 : n152;
  assign n158 = n69 ? n70 : n153;
  assign n159 = n69 ? n71 : n154;
  assign n160 = n69 ? n74 : n150;
  assign n167 = {ireg_savestate_gbse__bus_dout, u0_n36};
  assign n168 = {di_reg, n169, n170, n172, n171};
  always @(posedge CLK_n)
    n169 <= n156;
  always @(posedge CLK_n)
    n170 <= n157;
  always @(posedge CLK_n)
    n171 <= n158;
  always @(posedge CLK_n)
    n172 <= n159;
  always @(posedge CLK_n)
    n173 <= n160;
endmodule
