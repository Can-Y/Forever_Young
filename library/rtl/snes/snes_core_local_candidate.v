`timescale 1ns/1ps
// Real upstream SNES entity + synthesizable local VRAM/ARAM candidate.
// NOT an RM or complete console: cartridge mapper, DDR, video framing, DFX
// mailbox, and clock/reset supervision are external. Hold core_clk running
// during reset and until local_ready; reset only after static drain. No game
// state / SPC snapshot or cheat download support is provided.
module snes_core_local_candidate(
 input wire core_clk,reset,pal,
 input wire [7:0] cpu_data,wram_data,input wire irq_n,
 input wire [1:0] joy1_di,joy2_di,
 output wire [23:0] cpu_addr,output wire [7:0] cpu_out,
 output wire cpu_rd_n,cpu_wr_n,ram_sel_n,rom_sel_n,
 output wire sysclk_f_ce,sysclk_r_ce,
 output wire [16:0] wram_addr,output wire [7:0] wram_out,
 output wire wram_ce_n,wram_oe_n,wram_we_n,
 output wire joy_strb,joy1_clk,joy2_clk,
 output wire [23:0] ppu_bgr,output wire dot,hde,vde,high_res,interlace,v224,
 output wire [15:0] audio_l,audio_r,
 output wire local_ready
);
 wire [15:0] vra,vrb,ara;wire [7:0] vda,vdb,vqa,vqb,ard,arq;
 wire vwa_n,vwb_n,vrd_n,ace_n,awe_n;
 snes_local_mem_candidate local_mem(.core_clk(core_clk),.reset(reset),
  .vram_a_addr(vra),.vram_b_addr(vrb),.vram_a_data(vda),.vram_b_data(vdb),
  .vram_a_we_n(vwa_n),.vram_b_we_n(vwb_n),.vram_rd_n(vrd_n),.vram_a_q(vqa),.vram_b_q(vqb),
  .aram_addr(ara),.aram_data(ard),.aram_ce_n(ace_n),.aram_we_n(awe_n),.aram_q(arq),.ready(local_ready));
 SNES system(.MCLK(core_clk),.DSPCLK(core_clk),.RST_N(!reset && local_ready),.ENABLE(1'b1),.PAL(pal),.BLEND(1'b0),
  .CA(cpu_addr),.CPURD_N(cpu_rd_n),.CPUWR_N(cpu_wr_n),.PA(),.PARD_N(),.PAWR_N(),.DI(cpu_data),.DO(cpu_out),.RAMSEL_N(ram_sel_n),.ROMSEL_N(rom_sel_n),
  .SYSCLKF_CE(sysclk_f_ce),.SYSCLKR_CE(sysclk_r_ce),.REFRESH(),.IRQ_N(irq_n),.WSRAM_ADDR(wram_addr),.WSRAM_D(wram_out),.WSRAM_Q(wram_data),.WSRAM_CE_N(wram_ce_n),.WSRAM_OE_N(wram_oe_n),.WSRAM_WE_N(wram_we_n),
  .VRAM_ADDRA(vra),.VRAM_ADDRB(vrb),.VRAM_DAI(vqa),.VRAM_DBI(vqb),.VRAM_DAO(vda),.VRAM_DBO(vdb),.VRAM_WRA_N(vwa_n),.VRAM_WRB_N(vwb_n),.VRAM_RD_N(vrd_n),
  .ARAM_ADDR(ara),.ARAM_D(ard),.ARAM_Q(arq),.ARAM_CE_N(ace_n),.ARAM_OE_N(),.ARAM_WE_N(awe_n),
  .HIGH_RES(high_res),.FIELD_OUT(),.INTERLACE(interlace),.V224_MODE(v224),.DOTCLK(dot),.RGB_OUT(ppu_bgr),.HDE(hde),.VDE(vde),.HSYNC(),.VSYNC(),.HVCNT_ATZERO(),
  .JOY1_DI(joy1_di),.JOY2_DI(joy2_di),.JOY_STRB(joy_strb),.JOY1_CLK(joy1_clk),.JOY2_CLK(joy2_clk),.JOY1_P6(),.JOY2_P6(),.JOY2_P6_in(1'b1),.SNI_JOY(),
  .LRCK(),.BCK(),.SDAT(),.GG_EN(1'b1),.GG_CODE(129'b0),.GG_RESET(1'b0),.GG_AVAILABLE(),.SPC_MODE(1'b0),
  .IO_ADDR(17'b0),.IO_DAT(16'b0),.IO_WR(1'b0),.SS_ADDR(9'b0),.SS_BUSY(1'b0),.SS_REGS_SEL(1'b0),.SS_SMP_SEL(1'b0),.SS_WR(1'b0),.SS_DI(8'b0),.SS_SPC_DO(),.SS_PPU_DO(),
  .TURBO(1'b0),.DSP_FREQ(1'b0),.DBG_BG_EN(5'b11111),.DBG_CPU_EN(1'b1),.AUDIO_L(audio_l),.AUDIO_R(audio_r));
endmodule
