// Experimental DDR build: only writable RAM is kept on chip. ROM reads are
// supplied by the external cache. Host port remains available while held.
module nrom_ddr_memory_experiment #(
 parameter CHR_RAM=0, RUNTIME_CONFIG=0, parameter PRG_FILE="", parameter CHR_FILE=""
)(
 input wire clk, input wire [24:0] cpu_addr, input wire cpu_rd,cpu_wr,
 input wire [7:0] cpu_din, output reg [7:0] cpu_dout,
 input wire [21:0] ppu_addr, input wire ppu_rd,ppu_wr,
 input wire [7:0] ppu_din, output reg [7:0] ppu_dout,
 input wire runtime_chr_ram, input wire host_clk,host_en,host_wr, input wire [15:0] host_addr,
 input wire [7:0] host_din, output reg [7:0] host_dout,
 input wire [2:0] host_prg_page, input wire [3:0] host_chr_page
);
 (* ram_style="block" *) reg [7:0] chr[0:8191];
 (* ram_style="block" *) reg [7:0] cart_sram[0:8191];
 reg [7:0] cpu_ram[0:2047],vram[0:2047];
 reg [7:0] cpu_prg_q,cpu_sram_q,cpu_ram_q,ppu_chr_q,ppu_vram_q;
 reg [7:0] host_prg_q,host_chr_q,host_sram_q;
 reg [1:0] cpu_sel,ppu_sel,host_sel;
 initial begin if(CHR_FILE!="") $readmemh(CHR_FILE,chr);end
 always @(posedge clk) begin
  if(cpu_rd && cpu_addr[24:18]==0) cpu_prg_q<=8'hff;
  if(cpu_wr && cpu_addr[24:13]==(25'h3c0000>>13)) cart_sram[cpu_addr[12:0]]<=cpu_din;
  if(cpu_rd && cpu_addr[24:13]==(25'h3c0000>>13)) cpu_sram_q<=cart_sram[cpu_addr[12:0]];
  if(cpu_wr && cpu_addr[24:11]==(25'h380000>>11)) cpu_ram[cpu_addr[10:0]]<=cpu_din;
  if(cpu_rd && cpu_addr[24:11]==(25'h380000>>11)) cpu_ram_q<=cpu_ram[cpu_addr[10:0]];
  if(cpu_rd) begin
   if(cpu_addr[24:18]==0) cpu_sel<=0;
   else if(cpu_addr[24:13]==(25'h3c0000>>13)) cpu_sel<=1;
   else if(cpu_addr[24:11]==(25'h380000>>11)) cpu_sel<=2;
   else cpu_sel<=3;
  end
  if(ppu_wr && (RUNTIME_CONFIG ? runtime_chr_ram : CHR_RAM) && ppu_addr[21:13]==(22'h200000>>13)) chr[ppu_addr[12:0]]<=ppu_din;
  if(ppu_rd && ppu_addr[21:13]==(22'h200000>>13)) ppu_chr_q<=chr[ppu_addr[12:0]];
  if(ppu_wr && ppu_addr[21:11]==(22'h3a0000>>11)) vram[ppu_addr[10:0]]<=ppu_din;
  if(ppu_rd && ppu_addr[21:11]==(22'h3a0000>>11)) ppu_vram_q<=vram[ppu_addr[10:0]];
  if(ppu_rd) begin if(ppu_addr[21:17]==(22'h200000>>17)) ppu_sel<=0;
    else if(ppu_addr[21:11]==(22'h3a0000>>11)) ppu_sel<=1;else ppu_sel<=2;end
 end
 always @(posedge host_clk) begin
  if(host_en && !host_addr[15] && !host_wr)host_prg_q<=8'hff;
  if(host_en && host_addr[15:13]==3'b100 && host_chr_page==0) begin if(host_wr) chr[host_addr[12:0]]<=host_din;else host_chr_q<=chr[host_addr[12:0]];end
  if(host_en && host_addr[15:13]==3'b101) begin if(host_wr) cart_sram[host_addr[12:0]]<=host_din;else host_sram_q<=cart_sram[host_addr[12:0]];end
  if(host_en && !host_wr) begin if(!host_addr[15])host_sel<=0;else if(host_addr[15:13]==3'b100)host_sel<=1;else if(host_addr[15:13]==3'b101)host_sel<=2;else host_sel<=3;end
 end
 always @* begin
  case(cpu_sel) 0:cpu_dout=cpu_prg_q;1:cpu_dout=cpu_sram_q;2:cpu_dout=cpu_ram_q;default:cpu_dout=8'hff;endcase
  case(ppu_sel) 0:ppu_dout=ppu_chr_q;1:ppu_dout=ppu_vram_q;default:ppu_dout=8'hff;endcase
  case(host_sel) 0:host_dout=host_prg_q;1:host_dout=host_chr_q;2:host_dout=host_sram_q;default:host_dout=8'hff;endcase
 end
endmodule
