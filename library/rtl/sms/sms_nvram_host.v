`timescale 1ns/1ps
// Experimental same-clock 32 KiB battery SRAM, equivalent to the upstream
// synchronous write-first core port when running. Host has exclusive access
// only after all core effects have stopped; host responses obey ready/valid.
// Reconfiguration destroys this RAM: save before isolation and restore before
// enabling the new core. rst resets control/dirty only, not memory contents.
module sms_nvram_host(
 input wire clk,rst,quiescent,
 input wire [14:0] core_addr,input wire [7:0] core_wdata,input wire core_we,output wire [7:0] core_rdata,
 input wire save_committed,output reg dirty,
 input wire req_valid,output wire req_ready,input wire req_write,input wire [14:0] req_addr,input wire [7:0] req_data,
 output reg resp_valid,input wire resp_ready,output wire [7:0] resp_data
);
 wire [7:0] bank_q[0:7];
 reg [2:0] active_bank;
 wire [7:0] ram_q=bank_q[active_bank];
 wire accept=req_valid && req_ready;
 wire ram_en=!rst && !resp_valid && (!quiescent || accept);
 wire [14:0] ram_addr=quiescent ? req_addr : core_addr;
 wire [7:0] ram_data=quiescent ? req_data : core_wdata;
 wire ram_we=quiescent ? (accept && req_write) : core_we;
 assign core_rdata=ram_q;
 assign resp_data=ram_q;
 genvar bank;
 generate for(bank=0;bank<8;bank=bank+1) begin: blocks
  // Original write-first bank enable and FF initialization.
  reg [7:0] mem [0:4095];
  reg [7:0] q = 0;
  initial $readmemh("sms_nvram_ff.mem",mem);
  always @(posedge clk)
    if (ram_en && ram_addr[14:12]==bank) begin
      if (ram_we) mem[ram_addr[11:0]] <= ram_data;
      q <= ram_we ? ram_data : mem[ram_addr[11:0]];
    end
  assign bank_q[bank]=q;
 end endgenerate
 assign req_ready=quiescent && !rst && !resp_valid;
 always @(posedge clk) begin
  if(ram_en) active_bank<=ram_addr[14:12];
  if(rst) begin resp_valid<=0;dirty<=0;end
  else begin
   if(resp_valid && resp_ready)resp_valid<=0;
   if(req_valid && req_ready)resp_valid<=1;
   if(core_we && !quiescent && ram_en) dirty<=1;
   else if(save_committed && quiescent && !resp_valid && !req_valid)dirty<=0;
  end
 end
endmodule
