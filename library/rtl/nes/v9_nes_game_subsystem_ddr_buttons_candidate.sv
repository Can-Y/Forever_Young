// Early system integration wrapper. Host register bus and game video are
// separate clock domains; an AXI-Stream clock converter is required downstream.
// Experimental read-only DDR cartridge path. Not the shipping subsystem.
module v9_nes_game_subsystem_ddr_experiment(
 output wire [15:0] v9left,v9right,

 input wire ctrl_clk,ctrl_reset,
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF M_AXIS:M_AXI, ASSOCIATED_RESET core_reset" *) input wire core_clk,
 input wire core_reset,
 input wire [31:0] cart_ctl,output wire [31:0] cart_status,
 input wire [8:0] joystick_state,input wire [7:0] player2,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) output wire [23:0] m_axis_tdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output wire m_axis_tvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input wire m_axis_tready,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TUSER" *) output wire m_axis_tuser,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TLAST" *) output wire m_axis_tlast,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARADDR", X_INTERFACE_PARAMETER="XIL_INTERFACENAME M_AXI, PROTOCOL AXI4, DATA_WIDTH 64, ADDR_WIDTH 32, READ_WRITE_MODE READ_ONLY, MAX_BURST_LENGTH 4" *) output wire [31:0] m_axi_araddr,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARLEN" *) output wire [7:0] m_axi_arlen,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARSIZE" *) output wire [2:0] m_axi_arsize,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARBURST" *) output wire [1:0] m_axi_arburst,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARVALID" *) output wire m_axi_arvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI ARREADY" *) input wire m_axi_arready,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RDATA" *) input wire [63:0] m_axi_rdata,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RRESP" *) input wire [1:0] m_axi_rresp,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RLAST" *) input wire m_axi_rlast,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RVALID" *) input wire m_axi_rvalid,
 (* X_INTERFACE_INFO="xilinx.com:interface:aximm:1.0 M_AXI RREADY" *) output wire m_axi_rready,
 output wire capture_fault
);
 wire host_en,host_wr,host_pause,host_reset,chr_ram,mirror,clear,cap_enable,menu_visible;
 wire [15:0] host_addr;wire [7:0] host_data,cart_read,mapper,sizes,features;
 wire [2:0] prg_page;wire [3:0] chr_page;
 wire paused,reset_active,dirty;wire [9:0] probe;wire ddr_fault,cache_wait;
 wire [31:0] prg_base,chr_base;
 (* ASYNC_REG="TRUE" *) reg [31:0] prg_meta,prg_sync,chr_meta,chr_base_sync;
 always @(posedge core_clk) begin
  if(core_reset)begin prg_meta<=0;prg_sync<=0;chr_meta<=0;chr_base_sync<=0;end
  else begin prg_meta<=prg_base;prg_sync<=prg_meta;chr_meta<=chr_base;chr_base_sync<=chr_meta;end
 end
 wire [31:0] status_int;
 wire [23:0] raw_data;wire raw_valid,raw_ready,raw_user,raw_last;
 (* ASYNC_REG="TRUE" *) reg [1:0] cap_sync;
 (* ASYNC_REG="TRUE" *) reg [1:0] fault_sync,ddr_fault_sync;
 // Read-only experiment diagnostics. Event bits remain set until cart reset;
 // live handshake bits help distinguish an unaccepted AR from a missing R.
 reg seen_ar,seen_r,seen_capture_fault;
 reg [4:0] diag_live_core;
 reg [15:0] buttons_ctrl;
 always @(posedge ctrl_clk) if(ctrl_reset) buttons_ctrl<=0; else buttons_ctrl<=menu_visible ? 16'b0 : {player2,joystick_state[7:0]};
 (* ASYNC_REG="TRUE" *) reg [7:0] diag_meta,diag_sync;
 always @(posedge core_clk) begin
  if(core_reset || reset_active) begin seen_ar<=0;seen_r<=0;seen_capture_fault<=0;diag_live_core<=0;end
  else begin
   diag_live_core<={m_axi_rvalid,m_axi_rready,m_axi_arready,m_axi_arvalid,cache_wait};
   if(m_axi_arvalid && m_axi_arready) seen_ar<=1;
   if(m_axi_rvalid && m_axi_rready) seen_r<=1;
   if(capture_fault) seen_capture_fault<=1;
  end
 end
 always @(posedge ctrl_clk) begin
  if(ctrl_reset) begin diag_meta<=0;diag_sync<=0;end
  else begin
   diag_meta<={seen_capture_fault,seen_r,seen_ar,diag_live_core};
   diag_sync<=diag_meta;
  end
 end
 always @(posedge core_clk) if(core_reset) cap_sync<=0;else cap_sync<={cap_sync[0],cap_enable};
 always @(posedge ctrl_clk) if(ctrl_reset)begin fault_sync<=0;ddr_fault_sync<=0;end
  else begin fault_sync<={fault_sync[0],capture_fault};ddr_fault_sync<={ddr_fault_sync[0],ddr_fault};end
 assign cart_status=status_int | {diag_sync,24'b0} | ((fault_sync[1] | ddr_fault_sync[1]) ? 32'h00200000 : 32'b0);
 nes_cart_control_ddr_experiment control(.clk(ctrl_clk),.reset(ctrl_reset),.ctl(cart_ctl),
  .core_paused(paused),.core_reset_active(reset_active),.core_dirty(dirty),
  .cart_read(cart_read),.buttons(joystick_state[7:0]),.ok_level(joystick_state[8]),.status(status_int),
  .host_en(host_en),.host_wr(host_wr),.host_addr(host_addr),.host_data(host_data),
  .host_pause(host_pause),.host_reset(host_reset),.host_chr_ram(chr_ram),.host_mirror(mirror),
  .host_clear_dirty(clear),.host_prg_page(prg_page),.host_chr_page(chr_page),.host_mapper(mapper),
  .host_sizes(sizes),.host_features(features),.host_prg_base(prg_base),.host_chr_base(chr_base),.capture_enable(cap_enable),.menu_visible(menu_visible));
 v9_nes_to_vdma_ddr_experiment #(.RUNTIME_CART(1)) game(.v9left(v9left),.v9right(v9right),.core_clk(core_clk),.core_reset(core_reset),.capture_enable(cap_sync[1]),
  .prg_base(prg_sync),.chr_base(chr_base_sync),.cache_invalidate(1'b0),
  .ddr_araddr(m_axi_araddr),.ddr_arlen(m_axi_arlen),.ddr_arsize(m_axi_arsize),.ddr_arburst(m_axi_arburst),.ddr_arvalid(m_axi_arvalid),.ddr_arready(m_axi_arready),
  .ddr_rdata(m_axi_rdata),.ddr_rresp(m_axi_rresp),.ddr_rlast(m_axi_rlast),.ddr_rvalid(m_axi_rvalid),.ddr_rready(m_axi_rready),.ddr_fault(ddr_fault),.cache_wait(cache_wait),
  .buttons(buttons_ctrl),.host_clk(ctrl_clk),.host_en(host_en),.host_wr(host_wr),
  .host_addr(host_addr),.host_din(host_data),.host_dout(cart_read),.host_pause(host_pause),.host_reset(host_reset),
  .host_chr_ram(chr_ram),.host_mirror(mirror),.host_clear_dirty(clear),.core_paused(paused),.core_reset_active(reset_active),
  .sram_dirty(dirty),.host_prg_page(prg_page),.host_chr_page(chr_page),.host_mapper(mapper),.host_sizes(sizes),.host_features(features),.joy_probe(probe),
  .m_data(raw_data),.m_valid(raw_valid),.m_ready(raw_ready),.m_user(raw_user),.m_last(raw_last),.capture_fault(capture_fault));
 axis_video_fifo #(.DEPTH(64)) capture_fifo(.clk(core_clk),.reset(core_reset || !cap_sync[1]),
  .s_data(raw_data),.s_user(raw_user),.s_last(raw_last),.s_valid(raw_valid),.s_ready(raw_ready),
  .m_data(m_axis_tdata),.m_user(m_axis_tuser),.m_last(m_axis_tlast),.m_valid(m_axis_tvalid),.m_ready(m_axis_tready));
endmodule
