`timescale 1ns/1ps
// Experiment: two ROM clients plus WRAM, one bridge transaction at a time.
// Same clock assumptions and drained-reset requirement as the two-client
// scheduler. CPU/mapper addresses must already be translated by the caller.
module snes_three_request_scheduler(
 input wire clk,reset,
 input wire cpu_req,input wire [22:0] cpu_addr,
 input wire map_req,input wire [22:0] map_addr,
 input wire wram_req,wram_write_in,input wire [16:0] wram_addr_in,input wire [7:0] wram_data,
 output reg core_enable,output reg fault,output wire busy,
 output wire rom_valid,input wire rom_ready,output reg [23:0] rom_addr,
 output wire wram_valid,input wire wram_ready,output reg wram_write,output reg [16:0] wram_addr,output reg [7:0] wram_wdata,
 input wire rom_rsp_valid,input wire [15:0] rom_rdata,input wire rom_error,
 input wire wram_rsp_valid,input wire [7:0] wram_rdata,input wire wram_error,
 output reg [15:0] cpu_q,map_q,output reg [7:0] wram_q
);
 localparam CPU=0,MAP=1,WRAM=2;
 reg pending,accepted,seen_cpu,seen_map,seen_wram;reg [1:0] owner;
 assign busy=pending || !core_enable;
 assign rom_valid=pending && owner!=WRAM && !accepted && !fault;
 assign wram_valid=pending && owner==WRAM && !accepted && !fault;
 always @(posedge clk)begin
  if(reset || !pending)accepted<=0;
  else if((rom_valid&&rom_ready)||(wram_valid&&wram_ready))accepted<=1;
 end
 always @(negedge clk)begin
  if(reset)begin
   pending<=0;seen_cpu<=0;seen_map<=0;seen_wram<=0;owner<=0;core_enable<=1;fault<=0;
   rom_addr<=0;wram_addr<=0;wram_write<=0;wram_wdata<=0;cpu_q<=0;map_q<=0;wram_q<=0;
  end else begin
   if(!cpu_req)seen_cpu<=0;
   if(!map_req)seen_map<=0;
   if(!wram_req)seen_wram<=0;
   if(!fault)begin
    if(pending && ((owner!=WRAM && rom_rsp_valid)||(owner==WRAM && wram_rsp_valid)))begin
     pending<=0;core_enable<=0;
     if((owner!=WRAM && rom_error)||(owner==WRAM && wram_error))fault<=1;
     else if(owner==CPU)cpu_q<=rom_rdata;
     else if(owner==MAP)map_q<=rom_rdata;
     else if(!wram_write)wram_q<=wram_rdata;
    end else if(!pending)begin
     if(cpu_req && !seen_cpu)begin pending<=1;owner<=CPU;seen_cpu<=1;core_enable<=0;rom_addr<={1'b0,cpu_addr};end
     else if(map_req && !seen_map)begin pending<=1;owner<=MAP;seen_map<=1;core_enable<=0;rom_addr<={1'b0,map_addr};end
     else if(wram_req && !seen_wram)begin pending<=1;owner<=WRAM;seen_wram<=1;core_enable<=0;
      wram_addr<=wram_addr_in;wram_wdata<=wram_data;wram_write<=wram_write_in;end
     else core_enable<=1;
    end
   end
  end
 end
endmodule
