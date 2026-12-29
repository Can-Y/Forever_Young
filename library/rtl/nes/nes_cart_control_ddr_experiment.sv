`timescale 1ns/1ps
// AXI GPIO-facing protocol adapted from KU5P's proven cart interface.
// All ctl and outputs are synchronous to clk. Synchronize multibit button
// input separately if its producer is in another clock domain.
// Isolated DDR control experiment; not part of the currently programmed board.
module nes_cart_control_ddr_experiment(
 input wire clk,reset,input wire [31:0] ctl,
 input wire core_paused,core_reset_active,core_dirty,
 input wire [7:0] cart_read,buttons,input wire ok_level,
 output wire [31:0] status,
 output wire host_en,host_wr,output wire [15:0] host_addr,output wire [7:0] host_data,
 output wire host_pause,host_reset,output reg host_chr_ram,host_mirror,host_clear_dirty,
 output reg [2:0] host_prg_page,output reg [3:0] host_chr_page,
 output reg [7:0] host_mapper,host_sizes,host_features,output reg [31:0] host_prg_base,host_chr_base,output wire capture_enable,menu_visible
);
 (* ASYNC_REG="TRUE" *) reg [1:0] paused_sync,held_sync,dirty_sync;
 reg bases_ready;
 wire available=paused_sync[1] || held_sync[1];
 assign host_addr=ctl[15:0];assign host_data=ctl[23:16];
 assign host_pause=ctl[26];assign host_reset=ctl[27] || !bases_ready;
 assign capture_enable=ctl[28];assign menu_visible=ctl[31];
 assign host_en=ctl[24] && ctl[15:14]!=2'b11 && available;
 assign host_wr=ctl[25];
 assign status={11'b0,ok_level,buttons,dirty_sync[1],held_sync[1],paused_sync[1],1'b0,cart_read};
 always @(posedge clk) begin
  if(reset) begin
   paused_sync<=0;held_sync<=0;dirty_sync<=0;
   host_chr_ram<=0;host_mirror<=0;host_clear_dirty<=0;
   host_prg_page<=0;host_chr_page<=0;host_mapper<=0;host_sizes<=1;host_features<=0;host_prg_base<=0;host_chr_base<=0;bases_ready<=0;
  end else begin
   paused_sync<={paused_sync[0],core_paused};held_sync<={held_sync[0],core_reset_active};dirty_sync<={dirty_sync[0],core_dirty};
   if(ctl[24] && ctl[25] && available) case(ctl[15:0])
    16'hfffe:begin host_chr_ram<=ctl[16];host_mirror<=ctl[17];host_clear_dirty<=ctl[18];end
    16'hfffd:begin host_prg_page<=ctl[18:16];host_chr_page<=ctl[22:19];end
    16'hfffc:host_mapper<=ctl[23:16];
    16'hfffb:host_sizes<=ctl[23:16];
    16'hfffa:host_features<=ctl[23:16];
    16'hfff0:if(held_sync[1])host_prg_base[7:0]<=ctl[23:16];
    16'hfff1:if(held_sync[1])host_prg_base[15:8]<=ctl[23:16];
    16'hfff2:if(held_sync[1])host_prg_base[23:16]<=ctl[23:16];
    16'hfff3:if(held_sync[1])host_prg_base[31:24]<=ctl[23:16];
    16'hfff4:if(held_sync[1])host_chr_base[7:0]<=ctl[23:16];
    16'hfff5:if(held_sync[1])host_chr_base[15:8]<=ctl[23:16];
    16'hfff6:if(held_sync[1])host_chr_base[23:16]<=ctl[23:16];
    16'hfff7:if(held_sync[1])begin host_chr_base[31:24]<=ctl[23:16];bases_ready<=1;end
   endcase
  end
 end
endmodule
