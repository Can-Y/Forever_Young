// MARIA line store. CPU port A writes, playback port B only reads.
module cache_ram_dp #(parameter ADDR_WIDTH=7, DATA_WIDTH=5)(
 input wire clk_i,input wire [ADDR_WIDTH-1:0] addr_a_i,addr_b_i,
 input wire wren_a_i,wren_b_i,input wire [DATA_WIDTH-1:0] wdata_a_i,wdata_b_i,
 output reg [DATA_WIDTH-1:0] q_a_o,q_b_o
);
 reg [DATA_WIDTH-1:0] mem[0:(1<<ADDR_WIDTH)-1];
 always @(posedge clk_i)begin
   if(wren_a_i)mem[addr_a_i]<=wdata_a_i;
   q_a_o<=mem[addr_a_i];
   q_b_o<=mem[addr_b_i];
 end
endmodule
