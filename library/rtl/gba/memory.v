`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_iwram_byte_Brtl_3_8
  (input  clk,
   input  [7:0] addr_r,
   input  [7:0] addr_w,
   input  [2:0] data_in,
   input  we,
   output [2:0] data_out);
  (* ram_style="block" *) reg [2:0] mem [0:255];
  reg [2:0] q;
  integer i;
  initial for(i=0;i<256;i=i+1) mem[i]=0;
  always @(posedge clk) begin
    if(we) mem[addr_w]<=data_in;
    q<=mem[addr_r];
  end
  assign data_out=q;
endmodule


module gba_iwram_byte_Brtl_16_8
  (input  clk,
   input  [7:0] addr_r,
   input  [7:0] addr_w,
   input  [15:0] data_in,
   input  we,
   output [15:0] data_out);
  (* ram_style="block" *) reg [15:0] mem [0:255];
  reg [15:0] q;
  integer i;
  initial for(i=0;i<256;i=i+1) mem[i]=0;
  always @(posedge clk) begin
    if(we) mem[addr_w]<=data_in;
    q<=mem[addr_r];
  end
  assign data_out=q;
endmodule


module gba_dualread_ram_Brtl_8
  (input  clk,
   input  [7:0] addr_a,
   input  [7:0] addr_b,
   input  [7:0] data_in,
   input  we,
   output [7:0] data_out_a,
   output [7:0] data_out_b);
  (* ram_style="block" *) reg [7:0] mem [0:255];
  reg [7:0] a,b;
  integer i;
  initial for(i=0;i<256;i=i+1) mem[i]=0;
  always @(posedge clk) begin
    if(we) mem[addr_a]<=data_in;
    a<=mem[addr_a];
    b<=mem[addr_b];
  end
  assign data_out_a=a;
  assign data_out_b=b;
endmodule


module syncramdualbyteenable_Bxilinx_Lmem_8_13_4_2215d90c8d9b57557cdd6c736ba44d5fd5b41869
  (input  clk,
   input  [12:0] addr_a,
   input  [7:0] datain_a0,
   input  [7:0] datain_a1,
   input  [7:0] datain_a2,
   input  [7:0] datain_a3,
   output [31:0] dataout_a,
   input  we_a,
   input  [3:0] be_a,
   input  [12:0] addr_b,
   input  [7:0] datain_b0,
   input  [7:0] datain_b1,
   input  [7:0] datain_b2,
   input  [7:0] datain_b3,
   output [31:0] dataout_b,
   input  we_b,
   input  [3:0] be_b);
  wire [31:0] a={datain_a3,datain_a2,datain_a1,datain_a0};
  wire [31:0] b={datain_b3,datain_b2,datain_b1,datain_b0};
  genvar lane;
  generate for(lane=0;lane<4;lane=lane+1) begin : bytes
    (* ram_style="block" *) reg [7:0] mem [0:8191];
    reg [7:0] qa,qb;
    integer i;
    initial for(i=0;i<8192;i=i+1) mem[i]=0;
    always @(posedge clk) begin
      if(we_a && be_a[lane]) begin
        mem[addr_a]<=a[8*lane+:8];
        qa<=a[8*lane+:8];
      end else qa<=mem[addr_a];
    end
    always @(posedge clk) begin
      if(we_b && be_b[lane]) begin
        mem[addr_b]<=b[8*lane+:8];
        qb<=b[8*lane+:8];
      end else qb<=mem[addr_b];
    end
    assign dataout_a[8*lane+:8]=qa;
    assign dataout_b[8*lane+:8]=qb;
  end endgenerate
endmodule


module syncramdualbyteenable_Bxilinx_Lmem_8_14_4_2215d90c8d9b57557cdd6c736ba44d5fd5b41869
  (input  clk,
   input  [13:0] addr_a,
   input  [7:0] datain_a0,
   input  [7:0] datain_a1,
   input  [7:0] datain_a2,
   input  [7:0] datain_a3,
   output [31:0] dataout_a,
   input  we_a,
   input  [3:0] be_a,
   input  [13:0] addr_b,
   input  [7:0] datain_b0,
   input  [7:0] datain_b1,
   input  [7:0] datain_b2,
   input  [7:0] datain_b3,
   output [31:0] dataout_b,
   input  we_b,
   input  [3:0] be_b);
  wire [31:0] a={datain_a3,datain_a2,datain_a1,datain_a0};
  wire [31:0] b={datain_b3,datain_b2,datain_b1,datain_b0};
  genvar lane;
  generate for(lane=0;lane<4;lane=lane+1) begin : bytes
    (* ram_style="block" *) reg [7:0] mem [0:16383];
    reg [7:0] qa,qb;
    integer i;
    initial for(i=0;i<16384;i=i+1) mem[i]=0;
    always @(posedge clk) begin
      if(we_a && be_a[lane]) begin
        mem[addr_a]<=a[8*lane+:8];
        qa<=a[8*lane+:8];
      end else qa<=mem[addr_a];
    end
    always @(posedge clk) begin
      if(we_b && be_b[lane]) begin
        mem[addr_b]<=b[8*lane+:8];
        qb<=b[8*lane+:8];
      end else qb<=mem[addr_b];
    end
    assign dataout_a[8*lane+:8]=qa;
    assign dataout_b[8*lane+:8]=qb;
  end endgenerate
endmodule


module gba_iwram_byte_Brtl_15_10
  (input  clk,
   input  [9:0] addr_r,
   input  [9:0] addr_w,
   input  [14:0] data_in,
   input  we,
   output [14:0] data_out);
  (* ram_style="block" *) reg [14:0] mem [0:1023];
  reg [14:0] q;
  integer i;
  initial for(i=0;i<1024;i=i+1) mem[i]=0;
  always @(posedge clk) begin
    if(we) mem[addr_w]<=data_in;
    q<=mem[addr_r];
  end
  assign data_out=q;
endmodule


module gba_iwram_byte_Brtl_64_10
  (input  clk,
   input  [9:0] addr_r,
   input  [9:0] addr_w,
   input  [63:0] data_in,
   input  we,
   output [63:0] data_out);
  (* ram_style="block" *) reg [63:0] mem [0:1023];
  reg [63:0] q;
  integer i;
  initial for(i=0;i<1024;i=i+1) mem[i]=0;
  always @(posedge clk) begin
    if(we) mem[addr_w]<=data_in;
    q<=mem[addr_r];
  end
  assign data_out=q;
endmodule


module gba_iwram_byte_Brtl_8_13
  (input  clk,
   input  [12:0] addr_r,
   input  [12:0] addr_w,
   input  [7:0] data_in,
   input  we,
   output [7:0] data_out);
  (* ram_style="block" *) reg [7:0] mem [0:8191];
  reg [7:0] q;
  integer i;
  initial for(i=0;i<8192;i=i+1) mem[i]=0;
  always @(posedge clk) begin
    if(we) mem[addr_w]<=data_in;
    q<=mem[addr_r];
  end
  assign data_out=q;
endmodule

