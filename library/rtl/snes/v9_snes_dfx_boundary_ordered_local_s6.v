`timescale 1ns/1ps
// Experimental integration only: NOT a hardware-safe shared DFX RM.
// Static shell must supply phase-related clocks, real core_stopped, isolation,
// and a common reset only after independent control/AXI/video drain. Core
// mode and memory sizes are fixed to the existing LoROM/CX4 candidate.
module v9_snes_dfx_boundary_sticky_v3 #(parameter integer TIMEOUT_CYCLES=100000)(
 input wire ctrl_clk,ctrl_reset,axi_clk,axi_reset,
 input wire control_hold,output wire control_idle,
 input wire cmd_valid,output wire cmd_ready,input wire [7:0] cmd_opcode,input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output wire rsp_valid,input wire rsp_ready,output wire [15:0] rsp_seq,output wire [7:0] rsp_code,output wire [31:0] rsp_data,
 output wire cmd_busy,cmd_timeout,cmd_fault,input wire timeout_clear,
 output wire local_quiesced,memory_fault,video_fault,video_abort_req,input wire video_abort_ack,
 output wire [31:0] araddr,awaddr,output wire [7:0] arlen,awlen,output wire [2:0] arsize,awsize,output wire [1:0] arburst,awburst,
 output wire arvalid,input wire arready,input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
 output wire awvalid,input wire awready,output wire [63:0] wdata,output wire [7:0] wstrb,output wire wlast,wvalid,input wire wready,
 input wire [1:0] bresp,input wire bvalid,output wire bready,
 output wire [23:0] tdata,output wire tvalid,input wire tready,output wire tuser,tlast,
 output wire video_commit_valid,input wire video_commit_ready,
 input wire quiesce_req,hold_game_reset,reset_safe,output wire core_idle,video_idle,game_reset_active,output wire cdc_stop_ack,cdc_stop_fault,cdc_source_retired,cdc_source_fault,
 output wire [31:0] rp_core_id,rp_abi_id,
 input wire gb_clk,gb_reset,nes_gated_clk,fast_clk,fast_reset,core_clk,core_reset,core_stopped,
 input wire [15:0] buttons_p1,buttons_p2,
 output wire signed [15:0] audio_l,audio_r,output wire audio_valid,audio_idle,input wire audio_ready,audio_mute,
 input wire id_request,output wire id_ack,id_heartbeat,output wire [31:0] id_core,id_abi,
 output wire button_fault,clock_enable,rm_fault
);
 localparam [31:0] CORE_ID=32'h534e4553,ABI_ID=32'h47420001;
 assign rp_core_id=CORE_ID;assign rp_abi_id=ABI_ID;
 dfx_identity_rm #(.CORE_ID(CORE_ID),.ABI_ID(ABI_ID),.HB_DIV(8)) identity(.clk(ctrl_clk),.reset(ctrl_reset),.request(id_request),.ack(id_ack),.core_id(id_core),.abi_id(id_abi),.heartbeat(id_heartbeat));
 wire common_reset=ctrl_reset | fast_reset | axi_reset;
 (* ASYNC_REG="TRUE" *)reg [1:0] fast_local_reset,axi_local_reset;
 always @(posedge fast_clk or posedge common_reset)if(common_reset)fast_local_reset<=2'b11;else fast_local_reset<={fast_local_reset[0],1'b0};
 always @(posedge axi_clk or posedge common_reset)if(common_reset)axi_local_reset<=2'b11;else axi_local_reset<={axi_local_reset[0],1'b0};
 (* ASYNC_REG="TRUE" *)reg [1:0] qsync,hsync,safesync,stopsync,modesync,game_rst_sync;
 always @(posedge fast_clk or posedge fast_local_reset[1])if(fast_local_reset[1])begin qsync<=0;hsync<=0;safesync<=0;stopsync<=0;end else begin qsync<={qsync[0],quiesce_req};hsync<={hsync[0],hold_game_reset};safesync<={safesync[0],reset_safe};stopsync<={stopsync[0],core_stopped};end
 wire quiet,cfault,vid_mode,game_rst,game_hold_active,game_guard_fault;
 // Register the PPU mode decode before it crosses into the AXI clock domain.
 // This adds one source clock of latency; pulses shorter than a source cycle
 // are not guaranteed to be observed by the level synchronizer.
 (* KEEP="TRUE" *) reg vid_mode_source;
 always @(posedge fast_clk or posedge fast_local_reset[1])
  if(fast_local_reset[1]) vid_mode_source<=0; else vid_mode_source<=vid_mode;
 always @(posedge axi_clk or posedge axi_local_reset[1])if(axi_local_reset[1])begin modesync<=0;game_rst_sync<=0;end else begin modesync<={modesync[0],vid_mode_source};game_rst_sync<={game_rst_sync[0],game_rst};end
 wire [15:0] p1,p2;wire buttons_idle;wire [1:0] jd1,jd2;wire jstr,jclk1,jclk2;
 snes_buttons_cdc_candidate buttons(.reset_async(common_reset),.s_clk(ctrl_clk),.m_clk(fast_clk),.hold(control_hold),.buttons_p1(buttons_p1),.buttons_p2(buttons_p2),.idle(buttons_idle),.m_buttons_p1(p1),.m_buttons_p2(p2));
 snes_pad_serial_candidate pads(.clk(fast_clk),.reset(fast_reset),.buttons_p1(p1),.buttons_p2(p2),.joy_strobe(jstr),.joy1_clk(jclk1),.joy2_clk(jclk2),.joy1_di(jd1),.joy2_di(jd2));
 assign button_fault=1'b0;
 wire dv,dr,drv,drr;wire [15:0] ds,drs;wire [7:0] dop,drc;wire [31:0] da,dd,drd;wire [3:0] dst;wire mailbox_ready;
 assign cmd_ready=mailbox_ready && !control_hold;
 assign control_idle=control_hold && buttons_idle && !cmd_busy && !rsp_valid;
 dfx_async_mailbox #(.TIMEOUT_CYCLES(TIMEOUT_CYCLES)) mb(.s_clk(ctrl_clk),.s_reset(ctrl_reset),.s_cmd_valid(cmd_valid && !control_hold),.s_cmd_ready(mailbox_ready),.s_cmd_opcode(cmd_opcode),.s_cmd_addr(cmd_addr),.s_cmd_data(cmd_data),.s_cmd_strb(cmd_strb),.s_rsp_valid(rsp_valid),.s_rsp_ready(rsp_ready),.s_rsp_seq(rsp_seq),.s_rsp_code(rsp_code),.s_rsp_data(rsp_data),.s_timeout(cmd_timeout),.s_timeout_clear(timeout_clear),.s_busy(cmd_busy),.s_fault(cmd_fault),.d_clk(fast_clk),.d_reset(fast_reset),.d_cmd_valid(dv),.d_cmd_ready(dr),.d_cmd_seq(ds),.d_cmd_opcode(dop),.d_cmd_addr(da),.d_cmd_data(dd),.d_cmd_strb(dst),.d_rsp_valid(drv),.d_rsp_ready(drr),.d_rsp_seq(drs),.d_rsp_code(drc),.d_rsp_data(drd));
 wire [31:0] sa,sw,ra,rw;wire [7:0] sl,swl,rl,rwl,ws;wire [2:0] ss,sws,rs,rws;wire [1:0] sb,swb,rb,rwb,br,rrsp;wire sav,sar,swv,swr,wv,wr,wl,bv,brdy,rav,rar,rvalid_s,rready_s,rlast_s;wire [63:0] wd,rd;
 wire pd,ph,pv,phi,pil,p224;wire [23:0] rgb;wire run_req,force_req,old_abort,old_ack,source_abort;
 wire [23:0] old_data;wire old_valid,old_sof,old_eol,mode_rejected;
 snes_game_reset_guard_candidate game_guard(.clk(fast_clk),.reset(fast_reset),.hold(hsync[1]),.safe(safesync[1]),.active(game_hold_active),.fault(game_guard_fault));
 assign game_rst=core_reset || game_hold_active;assign game_reset_active=game_rst_sync[1];
 wire sn24_booted,sn24_mask_vde;
 snes_cx4_fabric_candidate #(.EXTERNAL_QUIESCE(1)) core(.core_clk(core_clk),.fast_clk(fast_clk),.core_reset(game_rst),.fast_reset(fast_reset),.core_stopped(stopsync[1]),.external_quiesce(qsync[1]),
 .pal(1'b0),.rom_mask(24'h7fffff),.bsram_mask(24'h03ffff),.joy1_di(jd1),.joy2_di(jd2),.clock_run_req(run_req),.force_clock_req(force_req),.core_quiet(quiet),.core_fault(cfault),.local_ready(),.sn24_booted(sn24_booted),.sn24_mask_vde(sn24_mask_vde),
 .cmd_valid(dv),.cmd_ready(dr),.cmd_seq(ds),.cmd_opcode(dop),.cmd_addr(da),.cmd_data(dd),.cmd_strb(dst),.rsp_valid(drv),.rsp_ready(drr),.rsp_seq(drs),.rsp_code(drc),.rsp_data(drd),.save_host_active(),.save_host_restore(),.save_dirty(),
 .awaddr(sw),.awlen(swl),.awsize(sws),.awburst(swb),.awvalid(swv),.awready(swr),.wdata(wd),.wstrb(ws),.wlast(wl),.wvalid(wv),.wready(wr),.bresp(br),.bvalid(bv),.bready(brdy),
 .araddr(sa),.arlen(sl),.arsize(ss),.arburst(sb),.arvalid(sav),.arready(sar),.rdata(rd),.rresp(rrsp),.rlast(rlast_s),.rvalid(rvalid_s),.rready(rready_s),
 .video_data(old_data),.video_valid(old_valid),.video_sof(old_sof),.video_eol(old_eol),.video_ready(1'b1),.video_abort(old_abort),.video_abort_ack(old_ack),.video_mode_rejected(mode_rejected),
 .joy_strb(jstr),.joy1_clk(jclk1),.joy2_clk(jclk2),.audio_l(audio_l),.audio_r(audio_r),.ppu_dot(pd),.ppu_hde(ph),.ppu_vde(pv),.ppu_high_res(phi),.ppu_interlace(pil),.ppu_v224(p224),.ppu_bgr(rgb));
 assign clock_enable=(run_req || force_req) && (core_reset || sn24_booted);
 wire filtered_stop,marker_ack,marker_fault,retire_ok;
 sn24_stop_cdc stop_cdc(
  .fast_clk(fast_clk),.fast_reset(fast_local_reset[1]),
  .axi_clk(axi_clk),.axi_reset(axi_local_reset[1]),
  .request(quiesce_req),.request_fast(qsync[1]),.quiet(quiet),.core_idle(core_idle),
  .marker_ack(marker_ack),.marker_fault(marker_fault),.retire_ok(retire_ok),
  .retire_fault(cdc_source_fault),.offered(sav || swv || wv),
  .filtered_stop(filtered_stop),.ack_out(cdc_stop_ack),
  .fault_out(cdc_stop_fault),.retired_out(cdc_source_retired));
 // Counts accepted addresses until final responses are delivered to the core.
 snes_source_retire_exp source_retire(.clk(fast_clk),.cold_reset(common_reset),.clear(1'b0),
  .freeze_request(filtered_stop),.clock_healthy(1'b1),
  .ar_valid(sav),.ar_ready(sar),.r_valid(rvalid_s),.r_ready(rready_s),.r_last(rlast_s),
  .aw_valid(swv),.aw_ready(swr),.w_valid(wv),.b_valid(bv),.b_ready(brdy),
  .idle(),.freeze_candidate(retire_ok),.fault(cdc_source_fault),.read_count(),.write_count());
 snes_axi_cdc_ordered_repeat_v2 axi(.stop_request(filtered_stop),.stop_ack(marker_ack),.stop_fault(marker_fault),.reset_async(common_reset),.s_clk(fast_clk),.m_clk(axi_clk),.s_awaddr(sw),.s_awlen(swl),.s_awsize(sws),.s_awburst(swb),.s_awvalid(swv),.s_awready(swr),.s_wdata(wd),.s_wstrb(ws),.s_wlast(wl),.s_wvalid(wv),.s_wready(wr),.s_bresp(br),.s_bvalid(bv),.s_bready(brdy),.s_araddr(sa),.s_arlen(sl),.s_arsize(ss),.s_arburst(sb),.s_arvalid(sav),.s_arready(sar),.s_rdata(rd),.s_rresp(rrsp),.s_rlast(rlast_s),.s_rvalid(rvalid_s),.s_rready(rready_s),
 .m_awaddr(awaddr),.m_awlen(awlen),.m_awsize(awsize),.m_awburst(awburst),.m_awvalid(awvalid),.m_awready(awready),.m_wdata(wdata),.m_wstrb(wstrb),.m_wlast(wlast),.m_wvalid(wvalid),.m_wready(wready),.m_bresp(bresp),.m_bvalid(bvalid),.m_bready(bready),.m_araddr(araddr),.m_arlen(arlen),.m_arsize(arsize),.m_arburst(arburst),.m_arvalid(arvalid),.m_arready(arready),.m_rdata(rdata),.m_rresp(rresp),.m_rlast(rlast),.m_rvalid(rvalid),.m_rready(rready),.s_channels_live(),.m_channels_live());
 wire discard,commit_pending;
 snes_video_cdc_bridge_reset_v2 video(.mask_prev_vde(sn24_mask_vde),.reset_async(common_reset),.s_clk(fast_clk),.m_clk(axi_clk),.advance(1'b1),.dot(pd),.hde(ph),.vde(pv),.ppu_bgr(rgb),.pal(1'b0),.high_res(phi),.interlace(pil),.v224(p224),.force_abort(old_abort),.inhibit(qsync[1]),.m_data(tdata),.m_valid(tvalid),.m_sof(tuser),.m_eol(tlast),.m_ready(tready),.m_commit_valid(video_commit_valid),.m_commit_ready(video_commit_ready),.m_abort_req(video_abort_req),.m_abort_ack(video_abort_ack),.m_discard_reset(discard),.mode_rejected(vid_mode),.source_abort(source_abort),.source_abort_ack(old_ack),.commit_pending(commit_pending));

 assign local_quiesced=core_idle;assign video_idle=core_idle && !tvalid && !video_commit_valid && !video_abort_req;
 snes_sticky_fault_cdc fault_cdc(.src_clk(fast_clk),.dst_clk(axi_clk),.reset_async(common_reset),.src_fault(cfault || game_guard_fault),.dst_fault(memory_fault));
 assign video_fault=modesync[1];assign rm_fault=memory_fault || video_fault;
 assign audio_valid=1'b0;assign audio_idle=1'b1;
endmodule

// AXI and control share FCLK0 here. No combinational decode is sent
// straight into a synchronizer. Use the same paired cold resets as the
// boundary. The separate retirement fault already has a source flop.
module sn24_stop_cdc(
 input wire fast_clk,fast_reset,axi_clk,axi_reset,
 input wire request,request_fast,quiet,marker_ack,marker_fault,
 input wire retire_ok,retire_fault,offered,
 output wire core_idle,filtered_stop,
 output reg ack_out,fault_out,retired_out
);
 (* KEEP="TRUE" *) reg quiet_src,stop_ps;
 (* ASYNC_REG="TRUE" *) reg [1:0] quietsync,ordered_stop_sync;
 reg [3:0] stop_history;
 reg was_stopped;
 always @(posedge axi_clk or posedge axi_reset)
  if(axi_reset) begin quietsync<=0; stop_ps<=0; end
  else begin
   quietsync<={quietsync[0],quiet_src};
   stop_ps<=quietsync[1] && request;
  end
 assign core_idle=quietsync[1];

 // A pulse that has already ended locally must not launch a marker
 // on its return from the PS domain. Still require all five samples.
 wire qualified=ordered_stop_sync[1] && request_fast && quiet_src;
 assign filtered_stop=qualified && (&stop_history);
 always @(posedge fast_clk or posedge fast_reset)
  if(fast_reset) begin
   quiet_src<=0; ordered_stop_sync<=0; stop_history<=0; was_stopped<=0;
   ack_out<=0; retired_out<=0; fault_out<=0;
  end else begin
   quiet_src<=quiet;
   ordered_stop_sync<={ordered_stop_sync[0],stop_ps};
   stop_history<={stop_history[2:0],qualified};
   was_stopped<=filtered_stop;
   // FAILED in any ordered channel persists to cold reset. Do not
   // waive a real withdrawal, clock loss, new work or scoreboard error.
   if(marker_fault || (was_stopped && request_fast && offered)) fault_out<=1;
   ack_out<=filtered_stop && marker_ack && !marker_fault && !fault_out &&
            !retire_fault && !offered;
   retired_out<=filtered_stop && retire_ok && !marker_fault && !fault_out &&
                !retire_fault && !offered;
  end
endmodule
