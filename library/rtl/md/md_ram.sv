// Second port clears a byte per clock during cartridge load. Both ports
// share MCLK. Suppress console writes while the loader owns the array.
module md_ram #(parameter AW=14, parameter [7:0] FILL=0)(
 input wire clock, input wire [AW-1:0] address_a,address_b,
 input wire [7:0] data_a, input wire wren_a,wren_b,
 output reg [7:0] q_a,q_b);
 reg [7:0] ram [0:(1<<AW)-1];
 always @(posedge clock) begin
   if(wren_a && !wren_b) begin
     ram[address_a] <= data_a;
     q_a <= data_a;
   end else q_a <= ram[address_a];
 end
 always @(posedge clock) begin
   if(wren_b) ram[address_b] <= FILL;
   q_b <= ram[address_b];
 end
endmodule
