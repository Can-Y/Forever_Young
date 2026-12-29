`timescale 1ns/1ps
// Experimental synthesizable single-port VRAM/ARAM replacement.  This is not
// a proof of Intel/Xilinx mixed-port equivalence or an SS/SPC implementation.
// core_clk must continue while reset is held and until ready becomes true;
// hold the SNES and mapper in reset for the full clear. Never assert reset
// during a live core or DDR transaction without the static shell draining it.
// A core clock pause freezes both memory ports. Every post-reset cold boot
// clears VRAM and ARAM to zero; this differs from upstream's selectable fill.
module snes_local_mem_candidate(
 input wire core_clk,reset,
 input wire [15:0] vram_a_addr,vram_b_addr,
 input wire [7:0] vram_a_data,vram_b_data,
 input wire vram_a_we_n,vram_b_we_n,vram_rd_n,
 output wire [7:0] vram_a_q,vram_b_q,
 input wire [15:0] aram_addr,input wire [7:0] aram_data,
 input wire aram_ce_n,aram_we_n,output wire [7:0] aram_q,
 output reg ready
);
 reg [15:0] clear_addr=0;
 wire [7:0] a_q,b_q,aram_read;
 reg rd_n_delayed=1;
 always @(posedge core_clk) begin
  if(reset)begin ready<=0;clear_addr<=0;rd_n_delayed<=1;end
  else begin
   rd_n_delayed<=vram_rd_n;
   if(!ready)begin
    if(clear_addr==16'hffff)ready<=1;
    else clear_addr<=clear_addr+1'b1;
   end
  end
 end
 // Each memory has one synchronous port; clear and core access are mutually
 // exclusive.  A same-port read/write uses write-first, as in the XPM wrapper.
 wire [14:0] a_addr_mux=ready ? vram_a_addr[14:0] : clear_addr[14:0];
 wire [14:0] b_addr_mux=ready ? vram_b_addr[14:0] : clear_addr[14:0];
 wire [15:0] r_addr_mux=ready ? aram_addr : clear_addr;
 wire [7:0] a_data_mux=ready ? vram_a_data : 8'h00;
 wire [7:0] b_data_mux=ready ? vram_b_data : 8'h00;
 wire [7:0] r_data_mux=ready ? aram_data : 8'h00;
 wire a_en=!reset && (ready || !clear_addr[15]);
 wire b_en=a_en;
 wire r_en=!reset;
 wire a_write=ready ? !vram_a_we_n : 1'b1;
 wire b_write=ready ? !vram_b_we_n : 1'b1;
 wire r_write=ready ? (!aram_ce_n && !aram_we_n) : 1'b1;
 sn24_sp #(15) vram_a (
    .clka(core_clk),
    .ena(a_en),
    .wea(a_write),
    .addra(a_addr_mux),
    .dina(a_data_mux),
    .douta(a_q));
 sn24_sp #(15) vram_b (
    .clka(core_clk),
    .ena(b_en),
    .wea(b_write),
    .addra(b_addr_mux),
    .dina(b_data_mux),
    .douta(b_q));
 sn24_sp #(16) aram (
    .clka(core_clk),
    .ena(r_en),
    .wea(r_write),
    .addra(r_addr_mux),
    .dina(r_data_mux),
    .douta(aram_read));
 assign vram_a_q=ready && !vram_rd_n && !rd_n_delayed ? a_q : 8'hff;
 assign vram_b_q=ready && !vram_rd_n && !rd_n_delayed ? b_q : 8'hff;
 assign aram_q=aram_read;
endmodule
