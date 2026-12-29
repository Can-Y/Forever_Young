`timescale 1ns/1ps
// Experimental integration candidate. NOT the shared DFX ABI, not board-safe.
// core_clk must come from static BUFGCE; fast_clk is its phase-related 2x
// scheduler clock. Static logic must prove clock-stop acknowledgment, AXI and
// video capture drain, isolation, host lease ownership, and safe reset. A
// force_clock_req is NOT an acknowledgment. Run/clear/reset sequencing and
// every exposed bus path require STA/CDC verification in the actual shell.
module snes_cx4_fabric_candidate #(parameter EXTERNAL_QUIESCE=0)(
 input wire core_clk,fast_clk,core_reset,fast_reset,core_stopped,
 input wire external_quiesce,
 input wire pal,input wire [23:0] rom_mask,bsram_mask,input wire [1:0] joy1_di,joy2_di,
 output wire clock_run_req,force_clock_req,output wire core_quiet,core_fault,local_ready,
 input wire cmd_valid,output wire cmd_ready,input wire [15:0] cmd_seq,input wire [7:0] cmd_opcode,input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output wire rsp_valid,input wire rsp_ready,output wire [15:0] rsp_seq,output wire [7:0] rsp_code,output wire [31:0] rsp_data,
 output wire save_host_active,save_host_restore,save_dirty,
 output wire [31:0] awaddr,output wire [7:0] awlen,output wire [2:0] awsize,output wire [1:0] awburst,output wire awvalid,input wire awready,
 output wire [63:0] wdata,output wire [7:0] wstrb,output wire wlast,wvalid,input wire wready,input wire [1:0] bresp,input wire bvalid,output wire bready,
 output wire [31:0] araddr,output wire [7:0] arlen,output wire [2:0] arsize,output wire [1:0] arburst,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
 output wire [23:0] video_data,output wire video_valid,video_sof,video_eol,input wire video_ready,
 output wire video_abort,input wire video_abort_ack,output wire video_mode_rejected,
 output wire joy_strb,joy1_clk,joy2_clk,output wire [15:0] audio_l,audio_r,
 output wire ppu_dot,ppu_hde,ppu_vde,ppu_high_res,ppu_interlace,ppu_v224,output wire [23:0] ppu_bgr,
 output wire sn24_booted,sn24_mask_vde
);
 wire booted,bs_init,bs_fault,bs_restore_failed,bs_cmd,bs_freeze,bs_restore,bs_recover,bs_finish_ready;
 wire bs_save,bs_load,bs_finish,bs_ok,bs_coh,bs_dirty,bs_host;
 snes_save_boot_guard boot(.clk(fast_clk),.reset(fast_reset),.bs_initialized(bs_init),.core_booted(booted));
 wire core_reset_actual=core_reset || !booted;
 // The external reset synchronizer needs clock edges. Before the first
 // restore the internal reset stays asserted, but the mailbox requires a
 // real clock-stop acknowledgement. Only clock the RAM clear after restore.
 assign force_clock_req=core_reset || (booted && !local_ready);
 wire [23:0] ca,rgb;wire [7:0] co,wd,bd;wire rd_n,wr_n,ram_n,rom_n,sysf,sysr;
 wire [22:0] cpu_phys,map_addr;wire cpu_req,map_req,map_idle,map_mode,map_ce,map_oe,map_word;
 wire [16:0] wa;wire wreq,wwrite,wce,woe,wwe;
 wire [19:0] ba;wire breq,bwrite,bce,boe,bwe;
 wire decode_reject,front_stop,front_fault;
 wire [15:0] cpu_q,map_q;wire [7:0] wq,bq;
 wire dot,hde,vde,hi,il,v224,plain_lorom;
 wire plain_hirom;
 wire plain_mode=plain_lorom || plain_hirom;
 assign ppu_dot=dot;assign ppu_hde=hde;assign ppu_vde=vde;assign ppu_high_res=hi;assign ppu_interlace=il;assign ppu_v224=v224;assign ppu_bgr=rgb;
 wire [7:0] local_rom,local_wr;wire [63:0] refill;wire local_stall,local_miss,cache_inv;
 snes_core_cx4_candidate #(.ALLOW_PLAIN(EXTERNAL_QUIESCE)) core(.core_clk(core_clk),.fast_clk(fast_clk),.core_reset(core_reset_actual),.fast_reset(fast_reset),.pal(pal),.bs_initialized(bs_init),.plain_hirom(plain_hirom),.plain_lorom(plain_lorom),
  .rom_mask(rom_mask),.bsram_mask(bsram_mask),.cpu_rom_q(plain_mode ? {8'b0,local_rom} : cpu_q),.map_rom_q(map_q),.wram_q(plain_mode ? local_wr : wq),.bsram_q(bq),.joy1_di(joy1_di),.joy2_di(joy2_di),
  .cpu_addr(ca),.cpu_data_out(co),.cpu_rd_n(rd_n),.cpu_wr_n(wr_n),.ram_sel_n(ram_n),.rom_sel_n(rom_n),.sysclk_f_ce(sysf),.sysclk_r_ce(sysr),
  .cpu_phys(cpu_phys),.map_addr(map_addr),.cpu_req(cpu_req),.map_req(map_req),.wram_addr(wa),.wram_data(wd),.wram_req(wreq),.wram_write(wwrite),.wram_ce_n(wce),.wram_oe_n(woe),.wram_we_n(wwe),
  .bsram_addr(ba),.bsram_data(bd),.bsram_req(breq),.bsram_write(bwrite),.bsram_ce_n(bce),.bsram_oe_n(boe),.bsram_we_n(bwe),
  .map_ce_n(map_ce),.map_oe_n(map_oe),.map_word(map_word),.map_idle(map_idle),.map_rom_mode(map_mode),.reject(decode_reject),.frontend_stop(front_stop),.frontend_fault(front_fault),.local_ready(local_ready),
  .joy_strb(joy_strb),.joy1_clk(joy1_clk),.joy2_clk(joy2_clk),.ppu_bgr(rgb),.dot(dot),.hde(hde),.vde(vde),.high_res(hi),.interlace(il),.v224(v224),.audio_l(audio_l),.audio_r(audio_r));
 wire sched_gate,sched_busy,sched_fault,rv,rr,wv,wr,rspr,rspw,errr,errw;
 wire [23:0] rom_addr;wire [16:0] wr_addr;wire [7:0] wr_data;wire wr_write;wire [15:0] rom_q;wire [7:0] wr_q;
 snes_plain_memory local_mem(
  .clk(fast_clk),.reset(fast_reset),.enable(plain_mode),.invalidate(cache_inv),
  .req(cpu_req),.addr(cpu_phys),.wr_req(wreq),.wr_write(wwrite),.wa(wa),.wd(wd),
  .fill(plain_mode && rspr && !errr),.fill_addr(rom_addr[22:0]),.fill_data(refill),
  .stall(local_stall),.miss(local_miss),.rom_byte(local_rom),.wr_byte(local_wr));
 snes_three_request_scheduler sched(.clk(fast_clk),.reset(fast_reset),.cpu_req(plain_mode ? local_miss : cpu_req),.cpu_addr(cpu_phys),.map_req(map_req),.map_addr(map_addr),.wram_req(wreq && !plain_mode),.wram_write_in(wwrite),.wram_addr_in(wa),.wram_data(wd),
  .core_enable(sched_gate),.fault(sched_fault),.busy(sched_busy),.rom_valid(rv),.rom_ready(rr),.rom_addr(rom_addr),.wram_valid(wv),.wram_ready(wr),.wram_write(wr_write),.wram_addr(wr_addr),.wram_wdata(wr_data),
  .rom_rsp_valid(rspr),.rom_rdata(rom_q),.rom_error(errr),.wram_rsp_valid(rspw),.wram_rdata(wr_q),.wram_error(errw),.cpu_q(cpu_q),.map_q(map_q),.wram_q(wq));
 wire bs_gate,bs_pending,bs_cap_fault,bs_cart_valid,bs_cart_ready,bs_cart_rsp,bs_cart_rsp_ready,bs_cart_error,bs_cart_write;
 wire [19:0] bs_cart_addr;wire [7:0] bs_cart_wdata,bs_cart_rdata;
 snes_bsram_request_capture cap(.clk(fast_clk),.reset(fast_reset),.initialized(bs_init),.req(breq),.write_in(bwrite),.address(ba),.wdata(bd),.core_enable(bs_gate),.fault(bs_cap_fault),.busy(bs_pending),
  .cart_valid(bs_cart_valid),.cart_ready(bs_cart_ready),.cart_write(bs_cart_write),.cart_addr(bs_cart_addr),.cart_wdata(bs_cart_wdata),.cart_rsp_valid(bs_cart_rsp),.cart_rsp_ready(bs_cart_rsp_ready),.cart_rdata(bs_cart_rdata),.cart_error(bs_cart_error),.read_q(bq));
 wire mem_idle,bs_mv,bs_mready,bs_mwrite,bs_mrsp,bs_mrspready,bs_merror;wire [17:0] bs_maddr;wire [7:0] bs_mdata,bs_mrdata;
 snes_bsram_ddr_control bs(.clk(fast_clk),.reset(fast_reset),.cart_valid(bs_cart_valid),.cart_write(bs_cart_write),.cart_addr(bs_cart_addr),.cart_wdata(bs_cart_wdata),
  .cart_ready(bs_cart_ready),.cart_rsp_valid(bs_cart_rsp),.cart_rsp_ready(bs_cart_rsp_ready),.cart_rdata(bs_cart_rdata),.cart_error(bs_cart_error),
  .mem_valid(bs_mv),.mem_ready(bs_mready),.mem_write(bs_mwrite),.mem_addr(bs_maddr),.mem_wdata(bs_mdata),.mem_rsp_valid(bs_mrsp),.mem_rsp_ready(bs_mrspready),.mem_rdata(bs_mrdata),.mem_error(bs_merror),
  .save_start(bs_save),.restore_start(bs_load),.recover_start(1'b0),.command_ready(bs_cmd),.freeze_req(bs_freeze),.core_quiesced(core_stopped && mem_idle),.memory_quiet(mem_idle),
  .host_active(bs_host),.host_restore(bs_restore),.host_recover(bs_recover),.host_base(),.finish_valid(bs_finish),.finish_ok(bs_ok),.coherent_done(bs_coh),.finish_ready(bs_finish_ready),
  .initialized(bs_init),.dirty(bs_dirty),.fault(bs_fault),.restore_failed(bs_restore_failed),.config_valid());
 assign save_host_active=bs_host;assign save_host_restore=bs_restore;assign save_dirty=bs_dirty;
 wire [31:0] bank_base,shared_base,rom_base,wram_base;wire [16:0] bank_addr,shared_addr;
 wire [7:0] shared_data,shared_rdata;wire shared_v,shared_ready,shared_write,shared_rsp,shared_rsp_ready,shared_error,arb_idle;
 snes_bsram_bridge_bank bank(.bsram_addr(bs_maddr),.bridge_base(bank_base),.bridge_addr(bank_addr));
 snes_shared_byte_arbiter byte_arb(.clk(fast_clk),.reset(fast_reset),.a_valid(wv),.a_ready(wr),.a_write(wr_write),.a_base(wram_base),.a_addr(wr_addr),.a_data(wr_data),
  .a_rsp_valid(rspw),.a_rsp_ready(1'b1),.a_rdata(wr_q),.a_error(errw),.b_valid(bs_mv),.b_ready(bs_mready),.b_write(bs_mwrite),.b_base(bank_base),.b_addr(bank_addr),.b_data(bs_mdata),
  .b_rsp_valid(bs_mrsp),.b_rsp_ready(bs_mrspready),.b_rdata(bs_mrdata),.b_error(bs_merror),.out_valid(shared_v),.out_ready(shared_ready),.out_write(shared_write),.out_base(shared_base),.out_addr(shared_addr),.out_data(shared_data),
  .out_rsp_valid(shared_rsp),.out_rsp_ready(shared_rsp_ready),.out_rdata(shared_rdata),.out_error(shared_error),.idle(arb_idle));
 wire bridge_idle,ctl_fault,rm_req,mailbox_pause,rm_stop,rm_fault,video_drop;
 assign sn24_booted=booted;
 assign sn24_mask_vde=!booted || mailbox_pause;
 assign rm_req=mailbox_pause | (EXTERNAL_QUIESCE ? external_quiesce : 1'b0);
 assign mem_idle=!local_miss && arb_idle && bridge_idle && !sched_busy && !bs_pending && !bs_cart_valid;
 assign core_fault=front_fault || sched_fault || bs_cap_fault || bs_fault || decode_reject || rm_fault || ctl_fault;
 assign clock_run_req=!local_stall && booted && sched_gate && bs_gate && !front_stop && !rm_stop && !decode_reject;
 snes_ddr_bridge bridge(.clk(fast_clk),.reset(fast_reset),.rom_base(rom_base),.wram_base(shared_base),.rom_line(refill),.cache_invalidate(cache_inv),
  .rom_valid(rv),.rom_ready(rr),.rom_write(1'b0),.rom_word(1'b0),.rom_addr(rom_addr),.rom_wdata(16'b0),.rom_rsp_valid(rspr),.rom_rsp_ready(1'b1),.rom_rdata(rom_q),.rom_error(errr),
  .wram_valid(shared_v),.wram_ready(shared_ready),.wram_write(shared_write),.wram_addr(shared_addr),.wram_wdata(shared_data),.wram_rsp_valid(shared_rsp),.wram_rsp_ready(shared_rsp_ready),.wram_rdata(shared_rdata),.wram_error(shared_error),.idle(bridge_idle),
  .awaddr(awaddr),.awlen(awlen),.awsize(awsize),.awburst(awburst),.awvalid(awvalid),.awready(awready),.wdata(wdata),.wstrb(wstrb),.wlast(wlast),.wvalid(wvalid),.wready(wready),.bresp(bresp),.bvalid(bvalid),.bready(bready),
  .araddr(araddr),.arlen(arlen),.arsize(arsize),.arburst(arburst),.arvalid(arvalid),.arready(arready),.rdata(rdata),.rresp(rresp),.rlast(rlast),.rvalid(rvalid),.rready(rready));
 snes_rm_boundary boundary(.mask_prev_vde(sn24_mask_vde),.clk(fast_clk),.reset(fast_reset),.quiesce_req(rm_req),.core_stopped(core_stopped),.memory_idle(mem_idle && !bs_host && !bs_freeze),.core_stop_req(rm_stop),.quiesce_ack(core_quiet),.fault(rm_fault),
  .dot(dot),.hde(hde),.vde(vde),.ppu_bgr(rgb),.pal(pal),.high_res(hi),.interlace(il),.v224(v224),.m_data(video_data),.m_valid(video_valid),.m_sof(video_sof),.m_eol(video_eol),.m_ready(video_ready),.abort_req(video_abort),.abort_ack(video_abort_ack),.dropping(video_drop),.mode_rejected(video_mode_rejected));
 snes_mailbox_save_control #(.REQUIRE_META(EXTERNAL_QUIESCE)) ctl(.clk(fast_clk),.reset(fast_reset),.cmd_valid(cmd_valid),.cmd_ready(cmd_ready),.cmd_seq(cmd_seq),.cmd_opcode(cmd_opcode),.cmd_addr(cmd_addr),.cmd_data(cmd_data),.cmd_strb(cmd_strb),
  .rsp_valid(rsp_valid),.rsp_ready(rsp_ready),.rsp_seq(rsp_seq),.rsp_code(rsp_code),.rsp_data(rsp_data),.pause_req(mailbox_pause),.core_stopped(core_stopped && rm_stop),.memory_idle(mem_idle),.core_fault(front_fault || sched_fault || bs_cap_fault || decode_reject),
  .rom_base(rom_base),.wram_base(wram_base),.cache_invalidate(cache_inv),.fault(ctl_fault),.plain_hirom(plain_hirom),.plain_lorom(plain_lorom),.save_start(bs_save),.restore_start(bs_load),.finish_valid(bs_finish),.finish_ok(bs_ok),.coherent_done(bs_coh),
  .bs_command_ready(bs_cmd),.bs_freeze(bs_freeze),.bs_host_active(bs_host),.bs_host_restore(bs_restore),.bs_finish_ready(bs_finish_ready),.bs_initialized(bs_init),.bs_dirty(bs_dirty),.bs_fault(bs_fault),.bs_restore_failed(bs_restore_failed));
endmodule

// Plain LoROM and HiROM. The fast edge halfway between two core edges
// performs the lookup. A miss vetoes the next clock enable directly.
// The existing scheduler holds the core until the line is refilled.
module snes_plain_memory(
 input wire clk,reset,enable,invalidate,
 input wire req,input wire [22:0] addr,
 input wire wr_req,wr_write,input wire [16:0] wa,input wire [7:0] wd,
 input wire fill,input wire [22:0] fill_addr,input wire [63:0] fill_data,
 output wire stall,miss,output wire [7:0] rom_byte,output reg [7:0] wr_byte
);
 (* ram_style="block" *) reg [7:0] work [0:131071];
 (* ram_style="block" *) reg [63:0] lines [0:16383];
 (* ram_style="block" *) reg [6:0] tags [0:16383];
 reg [17:0] sweep;
 reg [14:0] flush;
 reg [63:0] data;
 reg [6:0] tag;
 reg [22:0] lookup;
 reg active;
 wire clearing=!sweep[17];
 wire flushing=!flush[14];
 always @(posedge clk) begin
   if(reset) sweep<=0;
   else if(clearing) sweep<=sweep+1'b1;
   if(reset || invalidate) flush<=0;
   else if(flushing) flush<=flush+1'b1;
   active<=!reset && enable && req && !flushing && !clearing;
   if(enable && req) lookup<=addr;
 end
 always @(posedge clk) begin
   if(clearing || (enable && wr_req && wr_write))
     work[clearing ? sweep[16:0] : wa]<=clearing ? 8'b0 : wd;
   if(enable && wr_req && !wr_write) wr_byte<=work[wa];
   if(flushing || fill)
     tags[flushing ? flush[13:0] : fill_addr[16:3]]<=flushing ? 7'b0 : {1'b1,fill_addr[22:17]};
   if(fill) lines[fill_addr[16:3]]<=fill_data;
   if(enable && req) begin
     data<=lines[addr[16:3]];
     tag<=tags[addr[16:3]];
   end
 end
 assign rom_byte=data[lookup[2:0]*8+:8];
 assign miss=active && tag!={1'b1,lookup[22:17]};
 assign stall=enable && (clearing || flushing || miss);
endmodule
