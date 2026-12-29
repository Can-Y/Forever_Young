// Experimental single-clock GB subsystem. Not a finalized DFX ABI.
// The static controller must keep reset asserted while programming boot ROM
// and cart header, hold quiesce until all interfaces drain, then reset before
// restarting. AXI/stream/controls are synchronous to clk; CDC is external.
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
 wire active=rd && !a15 && !ram_sel;
 wire [25:0] sig={wr,a15,ncs,addr,(wr ? din : 8'd0)};
 wire start=!reset && !quiesce_req && !error_sticky && active && (!seen || sig!=last_sig);
 wire [31:0] request_addr=rom_base+rom_addr;
 wire [7:0] rom_data=result_valid ? result : (cart_hold ? 8'hff : last_result);
 wire [7:0] mapped_data;
`ifdef AX7020_GB_CART_RAM
 wire [7:0] ram_data;
 wire plain_ram;
 gb_cart_ram cram(.clk(clk),.reset(reset),.cpu_ce(ce),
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
 v9_gb_core_shell core(.v9left(v9left),.v9right(v9right),.clk(clk),.reset(reset),.hold(hold),.cart_data(cart_data),.joystick(joystick),
 .init_wr(boot_wr),.init_addr(download_addr),.init_data(download_data),.ce_out(ce),.observed_read(rd),
 .observed_addr(addr),.observed_write(wr),.observed_a15(a15),.observed_ncs(ncs),.observed_din(din),
 .video_ce(),.video_pixel(pixel),.video_vsync(vs),.video_on(on),.video_data(color),.video_data_gb(gray));
 // The cartridge loader requires ce even while the game core is held in reset.
 gb_cart_engine cart(.clk(clk),.reset(reset),.ce((reset && cart_download) || ce),.download(cart_download),.download_write(cart_wr),
 .download_addr(download_addr),.download_data(download_data),.cpu_addr({a15,addr}),.cpu_rd(rd),.cpu_wr(wr),.cpu_ncs(ncs),.cpu_din(din),
 .memory_data(memory_data),.cpu_dout(mapped_data),.rom_addr(rom_addr),.ram_addr(ram_addr),.ram_select(ram_sel),.ram_wr(ram_wr),
 .ready(cart_ready),.wait_download(cart_wait),.download_commit(cart_commit),.has_save(has_save),.ram_size(ram_size),
 .req_start(start),.req_addr(request_addr),.hold(cart_hold),.result_valid(result_valid),.result_error(result_error),
 .result_data(result),.result_take(result_valid && (ce || quiesce_req)),.quiescent(cart_idle),
 .awaddr(awaddr),.awlen(awlen),.awsize(awsize),.awburst(awburst),.awvalid(awvalid),.awready(awready),
 .wdata(wdata),.wstrb(wstrb),.wlast(wlast),.wvalid(wvalid),.wready(wready),.bresp(bresp),.bvalid(bvalid),.bready(bready),
 .araddr(araddr),.arlen(arlen),.arsize(arsize),.arburst(arburst),.arvalid(arvalid),.arready(arready),
 .rdata(rdata),.rresp(rresp),.rlast(rlast),.rvalid(rvalid),.rready(rready));
 gb_video_axis video(.clk(clk),.reset(reset),.pixel_valid(ce && pixel),.pixel(color),.dmg_mode(1'b1),.dmg_pixel(gray),.frame_start(vs && !old_vs),
 .hold(video_hold),.m_data(m_data),.m_valid(m_valid),.m_ready(m_ready),.m_user(m_user),.m_last(m_last));
endmodule
