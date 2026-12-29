`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module syncfifo_Barch_Lmem_8_32_0
  (input  clk,
   input  reset,
   input  [31:0] din,
   input  wr,
   output full,
   output nearfull,
   output [31:0] dout,
   input  rd,
   output empty);
  wire [2:0] wrcnt;
  wire [2:0] rdcnt;
  wire full_wire;
  wire empty_wire;
  wire [2:0] n122606;
  wire n122607;
  wire n122608;
  wire n122611;
  wire n122612;
  wire n122630;
  wire n122631;
  wire [2:0] n122638;
  wire [2:0] n122640;
  wire n122641;
  wire n122642;
  wire [2:0] n122649;
  wire [31:0] n122650;
  wire [2:0] n122651;
  wire n122653;
  wire [31:0] n122654;
  wire [2:0] n122657;
  wire [2:0] n122659;
  reg n122669;
  reg [31:0] n122670;
  wire n122671;
  wire n122672;
  reg [2:0] n122675;
  reg [2:0] n122676;
  wire [31:0] n122677; // mem_rd
  assign full = full_wire; //(module output)
  assign nearfull = n122669; //(module output)
  assign dout = n122670; //(module output)
  assign empty = empty_wire; //(module output)
  assign wrcnt = n122675;
  assign rdcnt = n122676;
  assign full_wire = n122608; // (signal)
  assign empty_wire = n122612; // (signal)
  assign n122606 = wrcnt + 3'b001;
  assign n122607 = rdcnt == n122606;
  assign n122608 = n122607 ? 1'b1 : 1'b0;
  assign n122611 = rdcnt == wrcnt;
  assign n122612 = n122611 ? 1'b1 : 1'b0;
  assign n122630 = ~full_wire;
  assign n122631 = n122630 & wr;
  assign n122638 = wrcnt + 3'b001;
  assign n122640 = n122631 ? n122638 : wrcnt;
  assign n122641 = ~empty_wire;
  assign n122642 = n122641 & rd;
  assign n122649 = rdcnt + 3'b001;
  assign n122650 = n122642 ? n122677 : n122670;
  assign n122651 = n122642 ? n122649 : rdcnt;
  assign n122653 = reset ? n122669 : 1'b1;
  assign n122654 = reset ? n122670 : n122650;
  assign n122657 = reset ? 3'b000 : n122640;
  assign n122659 = reset ? 3'b000 : n122651;
  always @(posedge clk)
    n122669 <= n122653;
  always @(posedge clk)
    n122670 <= n122654;
  assign n122671 = ~reset;
  assign n122672 = n122671 & n122631;
  always @(posedge clk)
    n122675 <= n122657;
  initial
    n122675 = 3'b000;
  always @(posedge clk)
    n122676 <= n122659;
  initial
    n122676 = 3'b000;
  reg [31:0] memory[7:0] ; // memory
  assign n122677 = memory[rdcnt];
  always @(posedge clk)
    if (n122672)
      memory[wrcnt] <= din;
  initial n122669 = 0;
  initial n122670 = 0;
endmodule

module syncfifo_Barch_Lmem_32_128_0
  (input  clk,
   input  reset,
   input  [127:0] din,
   input  wr,
   output full,
   output nearfull,
   output [127:0] dout,
   input  rd,
   output empty);
  wire [4:0] wrcnt;
  wire [4:0] rdcnt;
  wire full_wire;
  wire empty_wire;
  wire [4:0] n27381;
  wire n27382;
  wire n27383;
  wire n27386;
  wire n27387;
  wire n27405;
  wire n27406;
  wire [4:0] n27413;
  wire [4:0] n27415;
  wire n27416;
  wire n27417;
  wire [4:0] n27424;
  wire [127:0] n27425;
  wire [4:0] n27426;
  wire n27428;
  wire [127:0] n27429;
  wire [4:0] n27432;
  wire [4:0] n27434;
  reg n27444;
  reg [127:0] n27445;
  wire n27446;
  wire n27447;
  reg [4:0] n27450;
  reg [4:0] n27451;
  wire [127:0] n27452; // mem_rd
  assign full = full_wire; //(module output)
  assign nearfull = n27444; //(module output)
  assign dout = n27445; //(module output)
  assign empty = empty_wire; //(module output)
  assign wrcnt = n27450;
  assign rdcnt = n27451;
  assign full_wire = n27383; // (signal)
  assign empty_wire = n27387; // (signal)
  assign n27381 = wrcnt + 5'b00001;
  assign n27382 = rdcnt == n27381;
  assign n27383 = n27382 ? 1'b1 : 1'b0;
  assign n27386 = rdcnt == wrcnt;
  assign n27387 = n27386 ? 1'b1 : 1'b0;
  assign n27405 = ~full_wire;
  assign n27406 = n27405 & wr;
  assign n27413 = wrcnt + 5'b00001;
  assign n27415 = n27406 ? n27413 : wrcnt;
  assign n27416 = ~empty_wire;
  assign n27417 = n27416 & rd;
  assign n27424 = rdcnt + 5'b00001;
  assign n27425 = n27417 ? n27452 : n27445;
  assign n27426 = n27417 ? n27424 : rdcnt;
  assign n27428 = reset ? n27444 : 1'b1;
  assign n27429 = reset ? n27445 : n27425;
  assign n27432 = reset ? 5'b00000 : n27415;
  assign n27434 = reset ? 5'b00000 : n27426;
  always @(posedge clk)
    n27444 <= n27428;
  always @(posedge clk)
    n27445 <= n27429;
  assign n27446 = ~reset;
  assign n27447 = n27446 & n27406;
  always @(posedge clk)
    n27450 <= n27432;
  initial
    n27450 = 5'b00000;
  always @(posedge clk)
    n27451 <= n27434;
  initial
    n27451 = 5'b00000;
  reg [127:0] memory[31:0] ; // memory
  assign n27452 = memory[rdcnt];
  always @(posedge clk)
    if (n27447)
      memory[wrcnt] <= din;
  initial n27444 = 0;
  initial n27445 = 0;
endmodule
