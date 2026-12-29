`timescale 1ns/1ps
// Experimental Xilinx inference candidate for MiSTer NeoGeo's same-width
// dual-port RAM. Port reads are synchronous and same-port writes are write-first.
// Simultaneous mixed-port access to the same address with a write is undefined.
// Initialization accepts a $readmemh file, not Intel .mif; empty means zero.
// This does not replace the 64-to-16 cpram or claim system equivalence.
module neogeo_dpram_xilinx #(
 parameter integer ADDRWIDTH=8, DATAWIDTH=8, NUMWORDS=(1<<ADDRWIDTH),
 parameter MEM_INIT_FILE=""
)(
 input wire clock_a,input wire [ADDRWIDTH-1:0] address_a,
 input wire [DATAWIDTH-1:0] data_a,input wire wren_a,output reg [DATAWIDTH-1:0] q_a,
 input wire clock_b,input wire [ADDRWIDTH-1:0] address_b,
 input wire [DATAWIDTH-1:0] data_b,input wire wren_b,output reg [DATAWIDTH-1:0] q_b
);
 (* ram_style="block" *) reg [DATAWIDTH-1:0] mem [0:NUMWORDS-1];
 integer i;
 initial begin
  for(i=0;i<NUMWORDS;i=i+1) mem[i]={DATAWIDTH{1'b0}};
  if(MEM_INIT_FILE!="") $readmemh(MEM_INIT_FILE,mem);
 end
 always @(posedge clock_a) begin
  if(wren_a) begin mem[address_a]<=data_a;q_a<=data_a;end
  else q_a<=mem[address_a];
 end
 always @(posedge clock_b) begin
  if(wren_b) begin mem[address_b]<=data_b;q_b<=data_b;end
  else q_b<=mem[address_b];
 end
endmodule
