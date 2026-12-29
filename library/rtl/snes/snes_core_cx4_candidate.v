`timescale 1ns/1ps
// Real SNES + local RAM + CX4 and captured request decode candidate. This is
// NOT a complete DFX RM. Downstream schedulers, DDR, mailbox, video CDC,
// save lease and static clock/isolation are external and mandatory. All bus
// sampling on fast_clk must meet the related core_clk timing; never infer CDC
// safety from this wrapper. Only CX4 LoROM map_ctrl 0x40 / ROM_MODE=0 is
// accepted by the existing defensive frontend. Reset only after AXI drain.
module snes_core_cx4_candidate #(parameter ALLOW_PLAIN=0)(
 input wire core_clk,fast_clk,core_reset,fast_reset,pal,bs_initialized,
 input wire plain_lorom, input wire plain_hirom,
 input wire [23:0] rom_mask,bsram_mask,
 input wire [15:0] cpu_rom_q,map_rom_q,input wire [7:0] wram_q,bsram_q,
 input wire [1:0] joy1_di,joy2_di,
 output wire [23:0] cpu_addr,output wire [7:0] cpu_data_out,
 output wire cpu_rd_n,cpu_wr_n,ram_sel_n,rom_sel_n,sysclk_f_ce,sysclk_r_ce,
 output wire [22:0] cpu_phys,map_addr,output wire cpu_req,map_req,
 output wire [16:0] wram_addr,output wire [7:0] wram_data,
 output wire wram_req,wram_write,wram_ce_n,wram_oe_n,wram_we_n,
 output wire [19:0] bsram_addr,output wire [7:0] bsram_data,
 output wire bsram_req,bsram_write,
 output wire bsram_ce_n,bsram_oe_n,bsram_we_n,
 output wire map_ce_n,map_oe_n,map_word,map_idle,map_rom_mode,
 output wire reject,frontend_stop,frontend_fault,local_ready,
 output wire joy_strb,joy1_clk,joy2_clk,
 output wire [23:0] ppu_bgr,output wire dot,hde,vde,high_res,interlace,v224,
 output wire [15:0] audio_l,audio_r
);
 wire [7:0] mapper_data,cpu_data,cx_cpu_data;
 wire cpu_rom_read,irq_n,cx_cpu_req,cx_map_req,cx_bs_req,cx_bs_write,cx_wr_req,cx_wr_write,cx_reject,cx_stop,cx_fault;
 wire [22:0] cx_cpu_phys;wire plain_mode=ALLOW_PLAIN && (plain_lorom || plain_hirom);
 snes_core_local_candidate core(.core_clk(core_clk),.reset(core_reset),.pal(pal),
  .cpu_data(cpu_data),.wram_data(wram_q),.irq_n(plain_mode ? 1'b1 : irq_n),.joy1_di(joy1_di),.joy2_di(joy2_di),
  .cpu_addr(cpu_addr),.cpu_out(cpu_data_out),.cpu_rd_n(cpu_rd_n),.cpu_wr_n(cpu_wr_n),.ram_sel_n(ram_sel_n),.rom_sel_n(rom_sel_n),
  .sysclk_f_ce(sysclk_f_ce),.sysclk_r_ce(sysclk_r_ce),.wram_addr(wram_addr),.wram_out(wram_data),.wram_ce_n(wram_ce_n),.wram_oe_n(wram_oe_n),.wram_we_n(wram_we_n),
  .joy_strb(joy_strb),.joy1_clk(joy1_clk),.joy2_clk(joy2_clk),.ppu_bgr(ppu_bgr),.dot(dot),.hde(hde),.vde(vde),.high_res(high_res),.interlace(interlace),.v224(v224),.audio_l(audio_l),.audio_r(audio_r),.local_ready(local_ready));
 CX4Map mapper(.ROM_MODE_STATUS(map_rom_mode),.MCLK(core_clk),.RST_N(!core_reset && local_ready),.ENABLE(1'b1),
  .CA(cpu_addr),.DI(cpu_data_out),.DO(mapper_data),.CPURD_N(cpu_rd_n),.CPUWR_N(cpu_wr_n),.PA(8'hff),.PARD_N(1'b1),.PAWR_N(1'b1),.ROMSEL_N(rom_sel_n),.RAMSEL_N(ram_sel_n),
  .SYSCLKF_CE(sysclk_f_ce),.SYSCLKR_CE(sysclk_r_ce),.REFRESH(1'b0),.IRQ_N(irq_n),
  .ROM_ADDR(map_addr),.ROM_Q(map_rom_q),.ROM_CE_N(map_ce_n),.ROM_OE_N(map_oe_n),.ROM_WORD(map_word),
  .BSRAM_ADDR(bsram_addr),.BSRAM_D(bsram_data),.BSRAM_Q(bsram_q),.BSRAM_CE_N(bsram_ce_n),.BSRAM_OE_N(bsram_oe_n),.BSRAM_WE_N(bsram_we_n),
  .MAP_ACTIVE(),.MAP_CTRL(plain_mode ? 8'h00 : 8'h40),.ROM_MASK(rom_mask),.BSRAM_MASK(bsram_mask),
  .SS_BUSY(1'b0),.SS_WR(1'b0),.SS_DO(),.SS_CACHE_A(10'b0),.SS_CACHE_SEL(1'b0),.SS_CACHE_DI(8'b0),.SS_CACHE_DO(),.SS_IDLE(map_idle));
 snes_cx4_request_decode decode(.enabled(!plain_mode && !fast_reset && bs_initialized && local_ready),.map_ctrl(8'h40),.cx_rom_mode(map_rom_mode),.cx_busy(!map_idle),
  .cpu_addr(cpu_addr),.cpu_romsel_n(rom_sel_n),.cpu_rd_n(cpu_rd_n),.cpu_wr_n(cpu_wr_n),.map_rom_ce_n(map_ce_n),.map_rom_oe_n(map_oe_n),
  .bs_ce_n(bsram_ce_n),.bs_oe_n(bsram_oe_n),.bs_we_n(bsram_we_n),.wram_ce_n(wram_ce_n),.wram_oe_n(wram_oe_n),.wram_we_n(wram_we_n),
  .cpu_rom_read(cpu_rom_read),.map_rom_req(cx_map_req),.bsram_req(cx_bs_req),.bsram_write(cx_bs_write),.wram_req(cx_wr_req),.wram_write(cx_wr_write),.reject(cx_reject));
 snes_cx4_lorom_frontend frontend(.clk(fast_clk),.reset(fast_reset),.enable(!plain_mode && local_ready && !core_reset),.cpu_addr(cpu_addr),.cpu_rom_read(cpu_rom_read),
  .cx_busy(!map_idle),.map_ctrl(8'h40),.cx_rom_mode(map_rom_mode),.rom_mask(rom_mask[22:0]),.cpu_rom_q(cpu_rom_q),.mapper_data(mapper_data),
  .cpu_req(cx_cpu_req),.cpu_phys(cx_cpu_phys),.cpu_data(cx_cpu_data),.stop_req(cx_stop),.fault(cx_fault));
 // DSP_LHRomMap: LoROM packs 32 KiB per bank. HiROM keeps A15,
 // mirroring 64 KiB banks every 4 MiB. The CPU supplies ROMSEL.
 wire [22:0] plain_addr=plain_hirom ? {1'b0,cpu_addr[21:0]} :
                                      {~cpu_addr[23],cpu_addr[22:16],cpu_addr[14:0]};
 // No expansion chip or SRAM is exposed for this narrowly accepted profile.
 assign cpu_req=plain_mode ? (!fast_reset && bs_initialized && local_ready && !rom_sel_n && !cpu_rd_n) : cx_cpu_req;
 assign cpu_phys=plain_mode ? (plain_addr & rom_mask[22:0]) : cx_cpu_phys;
 assign cpu_data=plain_mode ? cpu_rom_q[7:0] : cx_cpu_data;
 assign map_req=plain_mode ? 1'b0 : cx_map_req;
 assign bsram_req=plain_mode ? 1'b0 : cx_bs_req;assign bsram_write=plain_mode ? 1'b0 : cx_bs_write;
 assign wram_req=plain_mode ? (!fast_reset && bs_initialized && local_ready && !wram_ce_n && (!wram_oe_n || !wram_we_n)) : cx_wr_req;
 assign wram_write=plain_mode ? !wram_we_n : cx_wr_write;
 assign reject=plain_mode ? (!fast_reset && local_ready && !wram_ce_n && !wram_oe_n && !wram_we_n) : cx_reject;
 assign frontend_stop=plain_mode ? 1'b0 : cx_stop;assign frontend_fault=plain_mode ? 1'b0 : cx_fault;
endmodule
