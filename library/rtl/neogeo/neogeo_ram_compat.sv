`timescale 1ns/1ps
// Experimental interface-name compatibility with upstream rtl/mem/dpram.v.
// Compile this file INSTEAD OF the upstream Intel implementation, never both.
// dpram MEM_INIT_FILE is $readmemh format, not Intel MIF; validate each image.
// Cross-port collision and cpram width-conversion equivalence are not signed off.
module dpram #(parameter ADDRWIDTH=8,DATAWIDTH=8,NUMWORDS=(1<<ADDRWIDTH),MEM_INIT_FILE="")(
 input wire clock_a,input wire [ADDRWIDTH-1:0] address_a,input wire [DATAWIDTH-1:0] data_a,input wire wren_a,output wire [DATAWIDTH-1:0] q_a,
 input wire clock_b,input wire [ADDRWIDTH-1:0] address_b,input wire [DATAWIDTH-1:0] data_b,input wire wren_b,output wire [DATAWIDTH-1:0] q_b
);
 neogeo_dpram_xilinx #(.ADDRWIDTH(ADDRWIDTH),.DATAWIDTH(DATAWIDTH),.NUMWORDS(NUMWORDS),.MEM_INIT_FILE(MEM_INIT_FILE)) memory(
  .clock_a(clock_a),.address_a(address_a),.data_a(data_a),.wren_a(wren_a),.q_a(q_a),
  .clock_b(clock_b),.address_b(address_b),.data_b(data_b),.wren_b(wren_b),.q_b(q_b));
endmodule

module spram #(parameter ADDRWIDTH=8,DATAWIDTH=8,NUMWORDS=(1<<ADDRWIDTH))(
 input wire clock,input wire [ADDRWIDTH-1:0] address,input wire [DATAWIDTH-1:0] data,input wire wren,output wire [DATAWIDTH-1:0] q
);
 neogeo_spram_xilinx #(.ADDRWIDTH(ADDRWIDTH),.DATAWIDTH(DATAWIDTH),.NUMWORDS(NUMWORDS)) memory(
  .clock(clock),.address(address),.data(data),.wren(wren),.q(q));
endmodule

module cpram(input wire clock,reset,wr,input wire [63:0] data,input wire rd,output wire [15:0] q);
 neogeo_cpram_xilinx memory(.clock(clock),.reset(reset),.wr(wr),.data(data),.rd(rd),.q(q));
endmodule
