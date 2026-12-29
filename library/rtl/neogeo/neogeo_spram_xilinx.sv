`timescale 1ns/1ps
// Experimental same-clock single-port RAM, zero power-up, write-first.
// NUMWORDS must match the upstream geometry and addresses must remain in range.
module neogeo_spram_xilinx #(
 parameter integer ADDRWIDTH=8,DATAWIDTH=8,NUMWORDS=(1<<ADDRWIDTH)
)(
 input wire clock,input wire [ADDRWIDTH-1:0] address,input wire [DATAWIDTH-1:0] data,
 input wire wren,output reg [DATAWIDTH-1:0] q
);
 (* ram_style="block" *) reg [DATAWIDTH-1:0] storage [0:NUMWORDS-1];
 integer i;
 initial begin for(i=0;i<NUMWORDS;i=i+1)storage[i]={DATAWIDTH{1'b0}};end
 always @(posedge clock)begin
  if(wren)begin storage[address]<=data;q<=data;end
  else q<=storage[address];
 end
endmodule
