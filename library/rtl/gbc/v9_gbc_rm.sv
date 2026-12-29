// GBC variant of the GB subsystem. Keep the GB BD interface.
module v9_gb_rm_candidate(
 output wire [15:0] v9left,v9right,

 input wire clk,reset,quiesce_req,input wire [7:0] joystick,
 input wire boot_wr,cart_download,cart_wr,input wire [24:0] download_addr,input wire [15:0] download_data,
 input wire [31:0] rom_base,ram_base,
 output wire cart_ready,cart_wait,cart_commit,has_save,output wire [7:0] ram_size,
 output wire idle,output reg error_sticky,
 output wire [23:0] m_data,output wire m_valid,input wire m_ready,output wire m_user,m_last,
 output wire [31:0] awaddr,output wire [7:0] awlen,output wire [2:0] awsize,output wire [1:0] awburst,output wire awvalid,input wire awready,
 output wire [63:0] wdata,output wire [7:0] wstrb,output wire wlast,wvalid,input wire wready,input wire [1:0] bresp,input wire bvalid,output wire bready,
 output wire [31:0] araddr,output wire [7:0] arlen,output wire [2:0] arsize,output wire [1:0] arburst,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready
);
 wire [14:0] addr,color; wire [1:0] gray; wire a15,rd,wr,ncs,ce,pixel,vs,on;
 wire [7:0] din,cart_data,result; wire [22:0] rom_addr; wire [16:0] ram_addr;
 wire ram_sel,ram_wr,cart_hold,video_hold,result_valid,result_error,cart_idle;
 wire hold=quiesce_req || cart_hold || video_hold || error_sticky;
 reg old_vs,seen; reg [25:0] last_sig; reg [7:0] last_result;
 wire ce_n, ce_2x, speed;
 wire cpu_ce = speed ? ce_2x : ce;
 wire active=rd && !a15 && !ram_sel;
 wire [25:0] sig={wr,a15,ncs,addr,(wr ? din : 8'd0)};
 wire start=!reset && !quiesce_req && !error_sticky && active && (!seen || sig!=last_sig);
 wire [31:0] request_addr=rom_base+rom_addr;
 wire [7:0] rom_data=result_valid ? result : (cart_hold ? 8'hff : last_result);
 wire [7:0] mapped_data;
`ifdef AX7020_GB_CART_RAM
 wire [7:0] ram_data;
 wire plain_ram;
 gb_cart_ram cram(.clk(clk),.reset(reset),.cpu_ce(cpu_ce),
   .download(cart_download),.download_write(cart_wr),.download_addr(download_addr),
   .download_data(download_data),.ram_size(ram_size),.ram_addr(ram_addr),
   .ram_wr(ram_wr),.cpu_data(din),.ram_data(ram_data),.plain_ram(plain_ram));
 wire [7:0] memory_data=ram_sel ? ram_data : rom_data;
 assign cart_data=(ram_sel && plain_ram) ? ram_data : mapped_data;
`else
 wire [7:0] memory_data=ram_sel ? 8'hff : rom_data;
 assign cart_data=mapped_data;
`endif
 assign idle=quiesce_req && cart_idle && !m_valid;
 always @(posedge clk) begin
  if(reset) begin old_vs<=0;seen<=0;last_result<=0;error_sticky<=0;end
  else begin
   old_vs<=vs;
   if(!active) seen<=0;else if(start) begin seen<=1;last_sig<=sig;end
   if(result_valid) begin last_result<=result;if(result_error) error_sticky<=1;end
  end
 end
 // CGB boot is initialized by gb_cgb_boot.mem. Ignore legacy DMG uploads.
 wire [1:0] joy_p54;
 gb_phase_stall pg(.clk(clk),.reset(reset),.hold(hold),.ce(ce),.ce_n(ce_n),.ce_2x(ce_2x),.phase());
 gb game(
   .reset(reset),.clk_sys(clk),.ce(ce),.ce_n(ce_n),.ce_2x(ce_2x),
   .joystick(joystick),.isGBC(1'b1),.real_cgb_boot(1'b0),.isSGB(1'b0),.extra_spr_en(1'b0),
   .ext_bus_addr(addr),.ext_bus_a15(a15),.cart_rd(rd),.cart_wr(wr),
   .cart_do(cart_data),.cart_di(din),.cart_oe(1'b1),.nCS(ncs),.PHI( ),.sdram_rd( ),
   .cgb_boot_download(1'b0),.dmg_boot_download(1'b0),.sgb_boot_download(1'b0),
   .ioctl_wr(1'b0),.ioctl_addr(25'd0),.ioctl_dout(16'd0),.boot_gba_en(1'b0),.fast_boot_en(1'b1),
   .audio_l(v9left),.audio_r(v9right),.audio_no_pops(1'b0),.megaduck(1'b0),
   .lcd_clkena(pixel),.lcd_data(color),.lcd_data_gb(gray),.lcd_mode( ),
   .lcd_on(on),.lcd_vsync(vs),.joy_p54(joy_p54),.joy_din((~{joystick[2],joystick[3],joystick[1],joystick[0]} | {4{joy_p54[0]}}) & (~{joystick[7],joystick[6],joystick[5],joystick[4]} | {4{joy_p54[1]}})),.speed(speed),.DMA_on( ),
   .gg_reset(1'b0),.gg_en(1'b0),.gg_code(129'd0),.gg_available(),
   .sc_int_clock2(),.serial_clk_in(1'b1),.serial_clk_out(),.serial_data_in(1'b1),.serial_data_out(),
   .increaseSSHeaderCount(1'b0),.cart_ram_size(8'd0),.save_state(1'b0),.load_state(1'b0),.savestate_number(2'd0),
   .sleep_savestate(),.savestate_ovr(),.SaveStateExt_Din(),.SaveStateExt_Adr(),.SaveStateExt_wren(),
   .SaveStateExt_rst(),.SaveStateExt_Dout(64'd0),.SaveStateExt_load(),.Savestate_CRAMAddr(),
   .Savestate_CRAMRdEn(),.Savestate_CRAMRWrEn(),.Savestate_CRAMWriteData(),.Savestate_CRAMReadData(16'd0),
   .SAVE_out_Din(),.SAVE_out_Dout(64'd0),.SAVE_out_Adr(),.SAVE_out_rnw(),.SAVE_out_ena(),.SAVE_out_be(),
   .SAVE_out_done(1'b0),.savestate_sdram_busy(1'b0),.rewind_on(1'b0),.rewind_active(1'b0));
 // The cartridge loader requires ce even while the game core is held in reset.
 gb_cart_engine cart(.clk(clk),.reset(reset),.ce((reset && cart_download) || cpu_ce),.download(cart_download),.download_write(cart_wr),
 .download_addr(download_addr),.download_data(download_data),.cpu_addr({a15,addr}),.cpu_rd(rd),.cpu_wr(wr),.cpu_ncs(ncs),.cpu_din(din),
 .memory_data(memory_data),.cpu_dout(mapped_data),.rom_addr(rom_addr),.ram_addr(ram_addr),.ram_select(ram_sel),.ram_wr(ram_wr),
 .ready(cart_ready),.wait_download(cart_wait),.download_commit(cart_commit),.has_save(has_save),.ram_size(ram_size),
 .req_start(start),.req_addr(request_addr),.hold(cart_hold),.result_valid(result_valid),.result_error(result_error),
 .result_data(result),.result_take(result_valid && (ce_2x || quiesce_req)),.quiescent(cart_idle),
 .awaddr(awaddr),.awlen(awlen),.awsize(awsize),.awburst(awburst),.awvalid(awvalid),.awready(awready),
 .wdata(wdata),.wstrb(wstrb),.wlast(wlast),.wvalid(wvalid),.wready(wready),.bresp(bresp),.bvalid(bvalid),.bready(bready),
 .araddr(araddr),.arlen(arlen),.arsize(arsize),.arburst(arburst),.arvalid(arvalid),.arready(arready),
 .rdata(rdata),.rresp(rresp),.rlast(rlast),.rvalid(rvalid),.rready(rready));
 gb_video_axis video(.clk(clk),.reset(reset),.pixel_valid(ce && pixel),.pixel(color),.dmg_mode(1'b0),.dmg_pixel(gray),.frame_start(vs && !old_vs),
 .hold(video_hold),.m_data(m_data),.m_valid(m_valid),.m_ready(m_ready),.m_user(m_user),.m_last(m_last));
endmodule
