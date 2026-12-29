// AX7020 adaptation of KU5P nes_to_axis: raw NES video to DDR capture.
// The downstream stream and capture_enable use core_clk; cross other domains
// with explicit clock conversion/synchronization in the integration layer.
// Experimental integration only: not connected to board design or qualified
// for hardware. Requires full-core timing/clock-gate/AXI verification.
module v9_nes_to_vdma_ddr_experiment #(
 parameter PRG_FILE="", CHR_FILE="", parameter CHR_RAM=0, MIRROR_VERTICAL=0, RUNTIME_CART=0
)(
 output wire [15:0] v9left,v9right,

 input wire core_clk, core_reset, capture_enable,
 input wire [31:0] prg_base,chr_base,input wire cache_invalidate,
 output wire [31:0] ddr_araddr,output wire [7:0] ddr_arlen,output wire [2:0] ddr_arsize,
 output wire [1:0] ddr_arburst,output wire ddr_arvalid,input wire ddr_arready,
 input wire [63:0] ddr_rdata,input wire [1:0] ddr_rresp,input wire ddr_rlast,ddr_rvalid,
 output wire ddr_rready,ddr_fault,output wire cache_wait,
 input wire [15:0] buttons,
 input wire host_clk,host_en,host_wr,input wire [15:0] host_addr,input wire [7:0] host_din,output wire [7:0] host_dout,
 input wire host_pause,host_reset,host_chr_ram,host_mirror,host_clear_dirty,output wire core_paused,output reg core_reset_active=1'b1,output reg sram_dirty,
 input wire [2:0] host_prg_page,input wire [3:0] host_chr_page,input wire [7:0] host_mapper,host_sizes,host_features,
 output wire [9:0] joy_probe,
 output wire [23:0] m_data, output wire m_valid, input wire m_ready, output wire m_user,m_last,capture_fault
);
 wire [24:0] ca; wire cr,cw; wire [7:0] cd,cq,bram_cq,cache_cq;
 wire [21:0] pa; wire pr,pw; wire [7:0] pd,pq,bram_pq,cache_pq;
 wire [5:0] color; wire [8:0] cycle,scanline; wire ce;
 wire [2:0] joy_out; wire [1:0] joy_clk; wire joy_data,joy2_data;
 (* ASYNC_REG="TRUE" *) reg [15:0] btn_meta,btn_sync;
 always @(posedge core_clk) begin
  if(core_reset) begin btn_meta<=0;btn_sync<=0;end
  else begin btn_meta<=buttons;btn_sync<=btn_meta;end
 end
 wire gated_clk,cart_reset;
 BUFGCE #(.CE_TYPE("SYNC"),.SIM_DEVICE("7SERIES")) core_clock_gate(.I(core_clk),.CE(core_reset | cart_reset | !cache_wait),.O(gated_clk));
 nes_joypad joy(.clk(gated_clk),.reset(core_reset),.strobe(joy_out[0]),.joy_clock(joy_clk[0]),.buttons(btn_sync[7:0]),.serial(joy_data));
 nes_joypad joy2(.clk(gated_clk),.reset(core_reset),.strobe(joy_out[0]),.joy_clock(joy_clk[1]),.buttons(btn_sync[15:8]),.serial(joy2_data));
 (* ASYNC_REG="TRUE" *) reg [1:0] pause_sync,reset_sync,chr_sync,mirror_sync,clear_sync;
 (* ASYNC_REG="TRUE" *) reg [7:0] mapper_meta,mapper_sync,sizes_meta,sizes_sync;
 (* ASYNC_REG="TRUE" *) reg [1:0] features_meta,features_sync;
 always @(posedge core_clk) begin
  if(core_reset) begin pause_sync<=0;reset_sync<=0;chr_sync<={2{CHR_RAM!=0}};mirror_sync<={2{MIRROR_VERTICAL!=0}};clear_sync<=0;mapper_meta<=0;mapper_sync<=0;sizes_meta<=1;sizes_sync<=1;features_meta<=0;features_sync<=0;end
  else begin pause_sync<={pause_sync[0],host_pause};reset_sync<={reset_sync[0],host_reset};
   mapper_meta<=host_mapper;mapper_sync<=mapper_meta;sizes_meta<=host_sizes;sizes_sync<=sizes_meta;features_meta<=host_features[1:0];features_sync<=features_meta;
   chr_sync<={chr_sync[0],host_chr_ram};mirror_sync<={mirror_sync[0],host_mirror};clear_sync<={clear_sync[0],host_clear_dirty};end
 end
 assign cart_reset = core_reset | (RUNTIME_CART && reset_sync[1]);
 joypad_probe joy_debug(.clk(gated_clk),.reset(cart_reset),.strobe(joy_out[0]),.read_clock(joy_clk[0]),.serial(joy_data),.trace(joy_probe));
 wire cart_pause = RUNTIME_CART && pause_sync[1];
 // Register the reset acknowledgement in its source clock domain before CDC.
 always @(posedge core_clk) core_reset_active <= cart_reset;
 always @(posedge core_clk) begin
  if(core_reset) sram_dirty<=0;
  else if(RUNTIME_CART && clear_sync[1] && (core_paused || cart_reset)) sram_dirty<=0;
  else if(cw && ca[24:13]==(25'h3c0000>>13)) sram_dirty<=1;
 end
 nrom_ddr_memory_experiment #(.PRG_FILE(PRG_FILE),.CHR_FILE(CHR_FILE),.CHR_RAM(CHR_RAM),.RUNTIME_CONFIG(RUNTIME_CART)) mem(
 .clk(gated_clk),.cpu_addr(ca),.cpu_rd(cr),.cpu_wr(cw),.cpu_din(cd),.cpu_dout(bram_cq),.ppu_addr(pa),.ppu_rd(pr),.ppu_wr(pw),.ppu_din(pd),.ppu_dout(bram_pq),.runtime_chr_ram(chr_sync[1]),.host_clk(host_clk),.host_en(host_en),.host_wr(host_wr),.host_addr(host_addr),.host_din(host_din),.host_dout(host_dout),.host_prg_page(RUNTIME_CART?host_prg_page:3'b0),.host_chr_page(RUNTIME_CART?host_chr_page:4'b0));
 wire cpu_rom=(ca<25'h380000);
 wire chr_rom=(pa>=22'h200000 && pa<22'h3a0000 && !chr_sync[1]);
 reg cpu_ddr_sel,ppu_ddr_sel;reg [7:0] cache_cq_q,cache_pq_q;
 always @(posedge gated_clk) begin
  if(core_reset)begin cpu_ddr_sel<=0;ppu_ddr_sel<=0;end
  else begin
   if(cr)begin cpu_ddr_sel<=cpu_rom;if(cpu_rom)cache_cq_q<=cache_cq;end
   if(pr)begin ppu_ddr_sel<=chr_rom;if(chr_rom)cache_pq_q<=cache_pq;end
  end
 end
 assign cq=cpu_ddr_sel?cache_cq_q:bram_cq;
 assign pq=ppu_ddr_sel?cache_pq_q:bram_pq;
 cart_ddr_cache cache(.clk(core_clk),.reset(core_reset),.invalidate(cart_reset | cache_invalidate),.prg_base(prg_base),.chr_base(chr_base),
  .cpu_req((cr===1'b1) && (cpu_rom===1'b1) && !cart_reset),.cpu_addr(ca),.cpu_data(cache_cq),
  .ppu_req((pr===1'b1) && (chr_rom===1'b1) && !cart_reset),.ppu_addr(pa-22'h200000),.ppu_data(cache_pq),.stall(cache_wait),.fault(ddr_fault),
  .m_araddr(ddr_araddr),.m_arlen(ddr_arlen),.m_arsize(ddr_arsize),.m_arburst(ddr_arburst),.m_arvalid(ddr_arvalid),.m_arready(ddr_arready),
  .m_rdata(ddr_rdata),.m_rresp(ddr_rresp),.m_rlast(ddr_rlast),.m_rvalid(ddr_rvalid),.m_rready(ddr_rready));
 wire [63:0] flags = 64'h1c000000 | (RUNTIME_CART ? {56'b0,mapper_sync} : 64'b0) | ((RUNTIME_CART && sizes_sync[6]) ? 64'h400000 : 0) | ((RUNTIME_CART && features_sync[1]) ? 64'h800000 : 0) | ((RUNTIME_CART ? chr_sync[1] : CHR_RAM) ? 64'h8000 : 0) | ((RUNTIME_CART ? mirror_sync[1] : MIRROR_VERTICAL) ? 64'h4000 : 0);
 wire [20:0] pmask=RUNTIME_CART ? ((21'h4000 << sizes_sync[2:0])-1'b1) : 21'h7fff;
 wire [19:0] cmask=RUNTIME_CART ? ((20'h2000 << sizes_sync[5:3])-1'b1) : 20'h1fff;
 wire [15:0] apu_word;
assign v9left={~apu_word[15],apu_word[14:0]};
assign v9right=v9left;
NES core(.sample(apu_word),.clk(gated_clk),.reset_nes(cart_reset),.cold_reset(cart_reset),.ppu_rst_behavior(1'b0),.pausecore(cart_pause),.corepaused(core_paused),.debug_dots(1'b0),.sys_type((RUNTIME_CART && features_sync[0]) ? 2'b10 : ((RUNTIME_CART && sizes_sync[7]) ? 2'b01 : 2'b00)),.vs_dip_switches(8'b0),.mapper_flags(flags),.gg(1'b0),.gg_code(129'b0),.gg_reset(1'b0),
 .audio_channels(5'b11111),.int_audio(1'b1),.ext_audio(1'b0),.ex_sprites(1'b0),.mask(2'b0),.dejitter_timing(1'b1),.color(color),.cycle(cycle),.scanline(scanline),.pixel_ce(ce),
 .joypad_out(joy_out),.joypad_clock(joy_clk),.joypad1_data({4'b0,joy_data}),.joypad2_data({4'b0,joy2_data}),.fds_busy(1'b0),.fds_eject(1'b0),.fds_auto_eject(1'b0),.max_diskside(2'b0),.fds_fast(1'b0),
 .cpumem_addr(ca),.cpumem_read(cr),.cpumem_write(cw),.cpumem_dout(cd),.cpumem_din(cq),.ppumem_addr(pa),.ppumem_read(pr),.ppumem_write(pw),.ppumem_dout(pd),.ppumem_din(pq),.prg_mask({11'b0,pmask[20:11]}),.chr_mask({11'b0,cmask[19:11]}),.bram_din(8'b0),
 .increaseSSHeaderCount(1'b0),.save_state(1'b0),.load_state(1'b0),.savestate_number(2'b0),.Savestate_SDRAMReadData(8'b0),.SaveStateExt_Dout(64'b0),.SAVE_out_Dout(64'b0),.SAVE_out_done(1'b0));
 nes_capture_frontend video(.clk(core_clk),.reset(core_reset),.capture_enable(capture_enable),
 .pixel_ce(ce && !cache_wait),.cycle(cycle),.scanline(scanline),.color(color),
 .m_data(m_data),.m_valid(m_valid),.m_ready(m_ready),.m_user(m_user),.m_last(m_last),.fault(capture_fault));
endmodule
