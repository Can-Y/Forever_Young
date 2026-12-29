`timescale 1ns/1ps
// Experimental single-clock 16-bit FIX ROM store. Loader writes every word
// exactly once in ascending address order while source_stopped is independently
// asserted. image_verified is external evidence of the image and transform;
// this module does not calculate a hash. The loader and read port must share
// clk; any PS-to-core crossing and ownership protocol must be implemented
// separately. Reinitialization/reset never proves system-wide traffic drained.
module neo_fix_rom_store #(parameter integer ADDR_BITS=16)(
 input wire clk,reset,source_stopped,load_begin,load_write,load_finish,image_verified,
 input wire [ADDR_BITS-1:0] load_addr,read_addr,input wire [15:0] load_data,
 output wire [15:0] read_data,output reg image_ready,loading,fault
);
 localparam [ADDR_BITS:0] WORDS={1'b1,{ADDR_BITS{1'b0}}};
 reg [ADDR_BITS:0] count;
 wire [15:0] rom_q;
 wire valid_write=!reset && loading && !fault && source_stopped && load_write && !load_begin && !load_finish &&
                  count<WORDS && load_addr==count[ADDR_BITS-1:0];
 assign read_data=!reset && image_ready && !fault ? rom_q : 16'b0;
 neogeo_dpram_xilinx #(.ADDRWIDTH(ADDR_BITS),.DATAWIDTH(16)) memory(
  .clock_a(clk),.address_a(load_addr),.data_a(load_data),.wren_a(valid_write),.q_a(),
  .clock_b(clk),.address_b(read_addr),.data_b(16'b0),.wren_b(1'b0),.q_b(rom_q));
 always @(posedge clk) begin
  if(reset)begin count<=0;image_ready<=0;loading<=0;fault<=0;end
  else if(!fault) begin
   if(!loading) begin
    if(load_begin && source_stopped && !load_write && !load_finish)begin count<=0;image_ready<=0;loading<=1;end
    else if(load_begin || load_write || load_finish)begin image_ready<=0;fault<=1;end
   end else if(!source_stopped || load_begin || (load_write && load_finish))begin
    image_ready<=0;loading<=0;fault<=1;
   end else if(load_write)begin
    if(valid_write)count<=count+1'b1;
    else begin image_ready<=0;loading<=0;fault<=1;end
   end else if(load_finish)begin
    loading<=0;
    if(count==WORDS && image_verified)image_ready<=1;
    else begin image_ready<=0;fault<=1;end
   end
  end
 end
endmodule
