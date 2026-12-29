`timescale 1ns/1ps
// Conservative CPU-ROM side of experimental CX4 arbitration. Only CX4 LoROM,
// ROM_MODE=0 and a high-half cartridge read are accepted. All inputs must be
// synchronous to clk. stop_req must be combined with a glitch-free stop path;
// fault clears only on a drained reset with the source held in reset.
module snes_cx4_lorom_frontend(
 input wire clk,reset,enable,input wire [23:0] cpu_addr,input wire cpu_rom_read,
 input wire cx_busy,input wire [7:0] map_ctrl,input wire cx_rom_mode,input wire [22:0] rom_mask,
 input wire [15:0] cpu_rom_q,input wire [7:0] mapper_data,
 output wire cpu_req,output wire [22:0] cpu_phys,output wire [7:0] cpu_data,
 output wire stop_req,output reg fault
);
 reg override_active;
 wire supported=(map_ctrl==8'h40) && !cx_rom_mode && cpu_addr[15];
 wire reject_now=enable && ((map_ctrl!=8'h40) || cx_rom_mode || (cpu_rom_read && !cpu_addr[15]));
 assign cpu_phys=({1'b0,cpu_addr[22],cpu_addr[21],cpu_addr[20:16],cpu_addr[14:0]} & rom_mask);
 assign cpu_req=enable && cpu_rom_read && (cx_busy || override_active) && supported && !fault;
 assign cpu_data=override_active ? cpu_rom_q[7:0] : mapper_data;
 assign stop_req=fault || reject_now;
 always @(negedge clk)begin
  if(reset)begin override_active<=0;fault<=0;end
  else begin
   if(reject_now)fault<=1;
   if(!enable || !cpu_rom_read)override_active<=0;
   else if(cx_busy && supported && !fault)override_active<=1;
  end
 end
endmodule
