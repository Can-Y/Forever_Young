`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-3.0-only
// TV24 SNES. The active configurations always write whole words and use
// a single registered, write-first read. B may address twice the A width.
module sn24_tdp #(parameter AW=8, DW=8, BW=8, BD=8)(
 input clka,ena,wea, input [AW-1:0] addra,input [DW-1:0] dina,output [DW-1:0] douta,
 input clkb,enb,web, input [BW-1:0] addrb,input [BD-1:0] dinb,output [BD-1:0] doutb);
 generate if (BD==DW) begin: symmetric
   sn24_bank #(AW,DW) mem(clka,ena,wea,addra,dina,douta,clkb,enb,web,addrb,dinb,doutb);
 end else begin: oam
   wire [DW-1:0] lo,hi;
   reg upper;
   always @(posedge clka) if(ena) upper<=addra[0];
   assign douta=upper?hi:lo;
   sn24_bank #(BW,DW) even(clka,ena,wea && !addra[0],addra[AW-1:1],dina,lo,
     clkb,enb,web,addrb,dinb[DW-1:0],doutb[DW-1:0]);
   sn24_bank #(BW,DW) odd(clka,ena,wea && addra[0],addra[AW-1:1],dina,hi,
     clkb,enb,web,addrb,dinb[BD-1:DW],doutb[BD-1:DW]);
 end endgenerate
endmodule

module sn24_bank #(parameter AW=8,DW=8)(
 input clka,ena,wea, input [AW-1:0] addra,input [DW-1:0] dina,output reg [DW-1:0] douta,
 input clkb,enb,web, input [AW-1:0] addrb,input [DW-1:0] dinb,output reg [DW-1:0] doutb);
 (* ram_style="block" *) reg [DW-1:0] mem[0:(1<<AW)-1];
 integer i;
 initial for(i=0;i<(1<<AW);i=i+1) mem[i]=0;
 always @(posedge clka) if(ena) begin
    if(wea) mem[addra]<=dina;
    douta<=wea?dina:mem[addra];
 end
 always @(posedge clkb) if(enb) begin
    if(web) mem[addrb]<=dinb;
    doutb<=web?dinb:mem[addrb];
 end
endmodule

module sn24_sp #(parameter AW=15)(
 input clka,ena,wea,input [AW-1:0] addra,input [7:0] dina,output reg [7:0] douta);
 (* ram_style="block" *) reg [7:0] mem[0:(1<<AW)-1];
 always @(posedge clka) if(ena) begin
    if(wea) mem[addra]<=dina;
    douta<=wea?dina:mem[addra];
 end
endmodule

module cx4_data_rom(input clock,input [9:0] address,output reg [23:0] q);
 (* rom_style="block" *) reg [23:0] data[0:1023];
 initial $readmemh("drom.mem",data);
 always @(posedge clock) q<=data[address];
endmodule

