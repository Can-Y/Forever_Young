`timescale 1ns/1ps
// Conservative CX4 LoROM mode-0 request decode. The upstream mapper remains
// responsible for addresses, data and its internal bus arbitration. A CPU
// BSRAM access while CX4 is busy is deliberately rejected until ownership is
// proven; this is not a model of all original CX4/SNES bus behavior.
module snes_cx4_request_decode(
 input wire enabled,input wire [7:0] map_ctrl,input wire cx_rom_mode,cx_busy,
 input wire [23:0] cpu_addr,input wire cpu_romsel_n,cpu_rd_n,cpu_wr_n,
 input wire map_rom_ce_n,map_rom_oe_n,
 input wire bs_ce_n,bs_oe_n,bs_we_n,input wire wram_ce_n,wram_oe_n,wram_we_n,
 output wire cpu_rom_read,map_rom_req,bsram_req,bsram_write,wram_req,wram_write,output wire reject
);
 wire supported=(map_ctrl==8'h40) && !cx_rom_mode;
 wire cpu_bs_region=(cpu_addr[23:19]==5'b01110) && !cpu_addr[15];
 wire cpu_bs_access=cpu_bs_region && (!cpu_rd_n || !cpu_wr_n);
 assign cpu_rom_read=enabled && supported && !cpu_romsel_n && !cpu_rd_n && !cpu_bs_region;
 assign map_rom_req=enabled && supported && !map_rom_ce_n && !map_rom_oe_n;
 assign bsram_req=enabled && supported && !bs_ce_n && (!bs_oe_n || !bs_we_n);
 assign bsram_write=!bs_we_n;
 assign wram_req=enabled && supported && !wram_ce_n && (!wram_oe_n || !wram_we_n);
 assign wram_write=!wram_we_n;
 assign reject=enabled && (!supported || (cpu_bs_access && cx_busy) ||
               (!bs_ce_n && !bs_oe_n && !bs_we_n) ||
               (!wram_ce_n && !wram_oe_n && !wram_we_n) ||
               (!map_rom_ce_n && !bs_ce_n));
endmodule
