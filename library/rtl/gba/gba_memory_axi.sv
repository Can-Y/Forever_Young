`timescale 1ns/1ps
// Experimental same-clock integration of GBA ROM/data ports and a single
// AXI4 master. Include ax7z020_sms/port/rtl/sms_read_arbiter.sv at build time.
// Quiesce cannot stop the legacy one-cycle producers by itself: the caller
// must stop both producers before relying on idle. Do not reset in-flight AXI.
module gba_memory_axi(
 input wire clk,reset,quiesce,
 input wire rom_request,input wire [24:0] rom_word_addr,input wire [31:0] rom_base,rom_window,
 output wire rom_done,output wire [31:0] rom_first,rom_second,
 input wire data_request,data_rnw,input wire [25:0] data_word_addr,input wire [31:0] data_din,data_base,data_window,
 output wire data_done,output wire [31:0] data_dout,output wire idle,fault,
 output wire [31:0] araddr,output wire [7:0] arlen,output wire [2:0] arsize,output wire [1:0] arburst,
 output wire arvalid,input wire arready,input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
 output wire [31:0] awaddr,output wire [7:0] awlen,output wire [2:0] awsize,output wire [1:0] awburst,
 output wire awvalid,input wire awready,output wire [63:0] wdata,output wire [7:0] wstrb,output wire wlast,wvalid,input wire wready,
 input wire [1:0] bresp,input wire bvalid,output wire bready
);
 wire ri,di,rf,df,arb_busy;
 wire [31:0] ra,da;wire rav,rar,dav,dar,rrv,rrr,drv,drr,rrlast,drlast;
 wire [63:0] rrd,drd;wire [1:0] rrc,drc;
 assign fault=rf|df;assign idle=ri && di && !arb_busy && !fault;
 assign arlen=0;assign arsize=3;assign arburst=1;
 gba_rom_axi rom(.clk(clk),.reset(reset),.quiesce(quiesce|df),.request(rom_request),.word_addr(rom_word_addr),
  .rom_base(rom_base),.window_bytes(rom_window),.read_done(rom_done),.read_data(rom_first),.second_data(rom_second),.idle(ri),.fault(rf),
  .araddr(ra),.arlen(),.arsize(),.arburst(),.arvalid(rav),.arready(rar),.rdata(rrd),.rresp(rrc),.rlast(rrlast),.rvalid(rrv),.rready(rrr));
 gba_data_axi data(.clk(clk),.reset(reset),.quiesce(quiesce|rf),.request(data_request),.rnw(data_rnw),.word_addr(data_word_addr),
  .data_in(data_din),.base(data_base),.window_bytes(data_window),.done(data_done),.data_out(data_dout),.idle(di),.fault(df),
  .araddr(da),.arlen(),.arsize(),.arburst(),.arvalid(dav),.arready(dar),.rdata(drd),.rresp(drc),.rlast(drlast),.rvalid(drv),.rready(drr),
  .awaddr(awaddr),.awlen(awlen),.awsize(awsize),.awburst(awburst),.awvalid(awvalid),.awready(awready),
  .wdata(wdata),.wstrb(wstrb),.wlast(wlast),.wvalid(wvalid),.wready(wready),.bresp(bresp),.bvalid(bvalid),.bready(bready));
 sms_read_arbiter arb(.clk(clk),.rst(reset),
  .a_arvalid(rav),.a_arready(rar),.a_araddr(ra),.a_rvalid(rrv),.a_rready(rrr),.a_rdata(rrd),.a_rresp(rrc),.a_rlast(rrlast),
  .b_arvalid(dav),.b_arready(dar),.b_araddr(da),.b_rvalid(drv),.b_rready(drr),.b_rdata(drd),.b_rresp(drc),.b_rlast(drlast),
  .m_arvalid(arvalid),.m_arready(arready),.m_araddr(araddr),.m_rvalid(rvalid),.m_rready(rready),.m_rdata(rdata),.m_rresp(rresp),.m_rlast(rlast),.busy(arb_busy));
endmodule
