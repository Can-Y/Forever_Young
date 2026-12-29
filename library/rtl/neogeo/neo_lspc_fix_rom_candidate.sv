`timescale 1ns/1ps
// Offline integration candidate. Both loader and video operate in the native
// LSPC clock domain. The real PS bridge must synchronize data/commands and
// independently prove that the entire source is stopped before loading.
// ROM contents and their transform must be validated by the caller. This is
// not yet connected to the CPU bus, PS bridge, DDR video path, or board.
module neo_lspc_fix_rom_candidate #(parameter integer ROM_ADDR_BITS=16,parameter SPRITES=0)(
 input wire ext_fix,output wire [17:0] sx,input wire [15:0] sx_data,
 output wire c_load,
 input wire c_enable,input wire [63:0] c_data,output wire c_fetch,output wire [22:0] c_row,
 input wire clk,clk24p,clk24n,power_resetn,reset_req,cpu_stopped,
 input wire [23:1] cpu_addr,input wire [15:0] cpu_data_in,output wire [15:0] cpu_data_out,output wire cpu_data_oe,
 input wire n_as,n_lds,cpu_rw,lspoe,lspwe,palette_we,palette_bank,
 output wire [15:0] palette_read,
 input wire [7:0] lo_data,input wire [3:0] sprite_a,sprite_b,
 input wire rom_reset,rom_source_stopped,rom_begin,rom_write,rom_finish,rom_verified,
 input wire [ROM_ADDR_BITS-1:0] rom_write_addr,input wire [15:0] rom_write_data,
 output wire rom_ready,rom_loading,rom_fault,
 output wire [15:0] fix_word_addr,output wire fix_fetch,output wire [15:0] lo_addr,
 output wire pixel_en,output wire [23:0] rgb,output wire hsync,vsync,hblank,vblank,stop_req,fault,ipl0_n,ipl1_n
);
 wire [15:0] fix_word;
 neo_fix_rom_store #(.ADDR_BITS(ROM_ADDR_BITS)) fixrom(.clk(clk),.reset(rom_reset),.source_stopped(rom_source_stopped),
  .load_begin(rom_begin),.load_write(rom_write),.load_finish(rom_finish),.image_verified(rom_verified),
  .load_addr(rom_write_addr),.load_data(rom_write_data),.read_addr(fix_word_addr[ROM_ADDR_BITS-1:0]),
  .read_data(fix_word),.image_ready(rom_ready),.loading(rom_loading),.fault(rom_fault));
 neo_lspc_fix_fabric #(.SPRITES(SPRITES)) fabric(.sx(sx),.clk(clk),.clk24p(clk24p),.clk24n(clk24n),.power_resetn(power_resetn),
  .c_load(c_load),
  .c_enable(c_enable),.c_fetch(c_fetch),.c_row(c_row),.c_data(c_data),
  .reset_req(reset_req),.cpu_stopped(cpu_stopped),.cpu_addr(cpu_addr),.cpu_data_in(cpu_data_in),
  .cpu_data_out(cpu_data_out),.cpu_data_oe(cpu_data_oe),.n_as(n_as),.n_lds(n_lds),.cpu_rw(cpu_rw),.palette_read(palette_read),
  .lspoe(lspoe),.lspwe(lspwe),.palette_we(palette_we),.palette_bank(palette_bank),.lo_data(lo_data),
  .fix_word(ext_fix===1'b1 ? sx_data : fix_word),.sprite_a(sprite_a),.sprite_b(sprite_b),.fix_word_addr(fix_word_addr),.fix_fetch(fix_fetch),
  .lo_addr(lo_addr),.pixel_en(pixel_en),.rgb(rgb),.hsync(hsync),.vsync(vsync),.hblank(hblank),.vblank(vblank),
  .ipl0_n(ipl0_n),.ipl1_n(ipl1_n),.stop_req(stop_req),.fault(fault));
endmodule
