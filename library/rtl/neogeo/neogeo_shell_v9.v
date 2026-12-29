module neogeo_shell_v9 #(parameter integer PAD_TIMEOUT_CYCLES=50000000)(
 input wire clk,input wire resetn,input wire [31:0] buttons32,input wire [7:0] button_control,
 input wire [31:0] s_axi_awaddr,input wire s_axi_awvalid,output wire s_axi_awready,
 input wire [31:0] s_axi_wdata,input wire [3:0] s_axi_wstrb,input wire s_axi_wvalid,output wire s_axi_wready,
 // Plain status outputs for the external JTAG status block (no AXI here).
 output wire st_halted,st_rom_loaded,st_capture,st_ddr_fault,st_video_fault,st_halt_req,
 output wire [15:0] st_progress,st_pad,st_rom_reads,st_cpu_addr,
 output wire [31:0] st_commits,st_rom_base,
 output wire [1:0] s_axi_bresp,output wire s_axi_bvalid,input wire s_axi_bready,
 input wire [31:0] s_axi_araddr,input wire s_axi_arvalid,output wire s_axi_arready,
 output wire [31:0] s_axi_rdata,output wire [1:0] s_axi_rresp,output wire s_axi_rvalid,input wire s_axi_rready,
 output wire [31:0] m_axi_araddr,output wire [7:0] m_axi_arlen,
 output wire [2:0] m_axi_arsize,output wire [1:0] m_axi_arburst,
 output wire m_axi_arvalid,input wire m_axi_arready,
 input wire [63:0] m_axi_rdata,input wire [1:0] m_axi_rresp,input wire m_axi_rlast,
 input wire m_axi_rvalid,output wire m_axi_rready,
 output wire [23:0] m_axis_tdata,output wire m_axis_tvalid,output wire m_axis_tlast,
 output wire m_axis_tuser,input wire m_axis_tready,
 output wire [15:0] audio_l,audio_r
);
neo_machine_pl machine(.clk(clk),.resetn(resetn),.buttons32(buttons32),.button_control(button_control),.s_axi_awaddr(s_axi_awaddr),.s_axi_awvalid(s_axi_awvalid),.s_axi_awready(s_axi_awready),.s_axi_wdata(s_axi_wdata),.s_axi_wstrb(s_axi_wstrb),.s_axi_wvalid(s_axi_wvalid),.s_axi_wready(s_axi_wready),.st_halted(st_halted),.st_rom_loaded(st_rom_loaded),.st_capture(st_capture),.st_ddr_fault(st_ddr_fault),.st_video_fault(st_video_fault),.st_halt_req(st_halt_req),.st_progress(st_progress),.st_pad(st_pad),.st_rom_reads(st_rom_reads),.st_cpu_addr(st_cpu_addr),.st_commits(st_commits),.st_rom_base(st_rom_base),.s_axi_bresp(s_axi_bresp),.s_axi_bvalid(s_axi_bvalid),.s_axi_bready(s_axi_bready),.s_axi_araddr(s_axi_araddr),.s_axi_arvalid(s_axi_arvalid),.s_axi_arready(s_axi_arready),.s_axi_rdata(s_axi_rdata),.s_axi_rresp(s_axi_rresp),.s_axi_rvalid(s_axi_rvalid),.s_axi_rready(s_axi_rready),.m_axi_araddr(m_axi_araddr),.m_axi_arlen(m_axi_arlen),.m_axi_arsize(m_axi_arsize),.m_axi_arburst(m_axi_arburst),.m_axi_arvalid(m_axi_arvalid),.m_axi_arready(m_axi_arready),.m_axi_rdata(m_axi_rdata),.m_axi_rresp(m_axi_rresp),.m_axi_rlast(m_axi_rlast),.m_axi_rvalid(m_axi_rvalid),.m_axi_rready(m_axi_rready),.m_axis_tdata(m_axis_tdata),.m_axis_tvalid(m_axis_tvalid),.m_axis_tlast(m_axis_tlast),.m_axis_tuser(m_axis_tuser),.m_axis_tready(m_axis_tready),.audio_l(audio_l),.audio_r(audio_r));
endmodule
