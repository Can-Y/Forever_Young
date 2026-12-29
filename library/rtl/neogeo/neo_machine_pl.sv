// All interfaces are synchronous to native clk. Use AXI clock conversion
// outside this module. Global reset requires the memory fabric to be quiescent.
module neo_machine_pl(
 input wire clk,resetn,input wire [31:0] buttons32,input wire [7:0] button_control,
 input wire [31:0] s_axi_awaddr,input wire s_axi_awvalid,output wire s_axi_awready,
 input wire [31:0] s_axi_wdata,input wire [3:0] s_axi_wstrb,input wire s_axi_wvalid,output wire s_axi_wready,
 output wire [1:0] s_axi_bresp,output wire s_axi_bvalid,input wire s_axi_bready,
 input wire [31:0] s_axi_araddr,input wire s_axi_arvalid,output wire s_axi_arready,
 output wire [31:0] s_axi_rdata,output wire [1:0] s_axi_rresp,output wire s_axi_rvalid,input wire s_axi_rready,
 output wire [31:0] m_axi_araddr,output wire [7:0] m_axi_arlen,output wire [2:0] m_axi_arsize,
 output wire [1:0] m_axi_arburst,output wire m_axi_arvalid,input wire m_axi_arready,
 input wire [63:0] m_axi_rdata,input wire [1:0] m_axi_rresp,input wire m_axi_rlast,m_axi_rvalid,output wire m_axi_rready,
 output wire [23:0] m_axis_tdata,output wire m_axis_tvalid,m_axis_tuser,m_axis_tlast,input wire m_axis_tready,
 output wire [15:0] audio_l,audio_r,output wire audio_level,output wire fault,idle,published,
 output wire st_halted,st_rom_loaded,st_capture,st_ddr_fault,st_video_fault,st_halt_req,
 output wire [15:0] st_progress,st_pad,st_cpu_addr,output reg [15:0] st_rom_reads,
 output wire [31:0] st_commits,st_rom_base
);
 wire [31:0] bios,p,m,va,vb;wire [18:0] mm;wire [24:0] am;wire [23:0] bm;
 wire start,b,w,f;wire [16:0] index;wire [15:0] payload;
 reg [31:0] frames;reg [8:0] line_count;
 assign m_axi_arlen=0;assign m_axi_arsize=3;assign m_axi_arburst=1;
 assign st_halted=!start && idle;
 assign st_halt_req=!start;
 assign st_capture=start && !fault;
 assign st_rom_loaded=published;
 assign st_commits=frames;
 assign st_progress=audio_l;
 assign st_rom_base=p;
 always @(posedge clk)begin
  if(!resetn)st_rom_reads<=0;
  else if(m_axi_rvalid && m_axi_rready && m_axi_rlast)st_rom_reads<=st_rom_reads+1'b1;
 end
 always @(posedge clk)begin
  if(!resetn)begin frames<=0;line_count<=0;end
  else if(m_axis_tvalid && m_axis_tready && m_axis_tlast)begin
   if(line_count==479)begin frames<=frames+1'b1;line_count<=0;end
   else line_count<=line_count+1'b1;
  end
 end
 wire [31:0] c_base;
 wire [607:0] diagnostics;wire stop;
 neo_machine_ctrl ctrl(.stop(stop),.diagnostics(diagnostics),.clk(clk),.reset(!resetn),
  .pcm({audio_r,audio_l}),.sample_level(audio_level),
  .awaddr(s_axi_awaddr),.awvalid(s_axi_awvalid),.awready(s_axi_awready),
  .wdata(s_axi_wdata),.wstrb(s_axi_wstrb),.wvalid(s_axi_wvalid),.wready(s_axi_wready),
  .bresp(s_axi_bresp),.bvalid(s_axi_bvalid),.bready(s_axi_bready),
  .araddr(s_axi_araddr),.arvalid(s_axi_arvalid),.arready(s_axi_arready),
  .rdata(s_axi_rdata),.rresp(s_axi_rresp),.rvalid(s_axi_rvalid),.rready(s_axi_rready),
  .published(published),.fault(fault),.idle(idle),.frames(frames),.bios_base(bios),.p_base(p),.m_base(m),
  .va_base(va),.vb_base(vb),.c_base(c_base),.m_mask(mm),.va_mask(am),.vb_mask(bm),.start(start),
  .load_begin(b),.load_write(w),.load_finish(f),.load_index(index),.load_data(payload));
 neo_machine_ddr machine(.stop(stop),.diagnostics(diagnostics),.clk(clk),.reset(!resetn),.images_valid(start),.buttons32(buttons32),.button_control(button_control),.c_base(c_base),
  .bios_base(bios),.p_base(p),.m_base(m),.va_base(va),.vb_base(vb),.m_mask(mm),.va_mask(am),.vb_mask(bm),
  .load_begin(b),.load_write(w),.load_finish(f),.load_verified(f),.load_index(index),.load_data(payload),
  .published(published),.fault(fault),.idle(idle),.axis_data(m_axis_tdata),.axis_valid(m_axis_tvalid),
  .pad_status(st_pad),.cpu_status(st_cpu_addr),.memory_fault(st_ddr_fault),.video_fault(st_video_fault),
  .axis_sof(m_axis_tuser),.axis_last(m_axis_tlast),.axis_ready(m_axis_tready),
  .left(audio_l),.right(audio_r),.sample_level(audio_level),
  .araddr(m_axi_araddr),.arvalid(m_axi_arvalid),.arready(m_axi_arready),
  .rdata(m_axi_rdata),.rvalid(m_axi_rvalid),.rlast(m_axi_rlast),.rresp(m_axi_rresp),.rready(m_axi_rready));
endmodule
