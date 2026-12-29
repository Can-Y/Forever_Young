`timescale 1ns/1ps
// Same-clock experimental I/O boundary, not a complete SMS RM or ABI.
// Producer must stop new reads and assert sources_idle only after both read
// bridges/cache responses and core side effects are drained. Quiesce prevents
// new pixels, but pending video and AXI responses are allowed to complete.
module sms_dfx_io_boundary(
 input wire clk,rst,quiesce,sources_idle,
 input wire capture_enable,pixel_ce,input wire [8:0] x,y,input wire [11:0] color,
 output wire hold,video_idle,idle,
 output wire tvalid,tuser,tlast,output wire [23:0] tdata,input wire tready,
 input wire a_arvalid,output wire a_arready,input wire [31:0] a_araddr,
 output wire a_rvalid,input wire a_rready,output wire [63:0] a_rdata,output wire [1:0] a_rresp,output wire a_rlast,
 input wire b_arvalid,output wire b_arready,input wire [31:0] b_araddr,
 output wire b_rvalid,input wire b_rready,output wire [63:0] b_rdata,output wire [1:0] b_rresp,output wire b_rlast,
 output wire m_arvalid,input wire m_arready,output wire [31:0] m_araddr,
 output wire [7:0] m_arlen,output wire [2:0] m_arsize,output wire [1:0] m_arburst,
 input wire m_rvalid,output wire m_rready,input wire [63:0] m_rdata,input wire [1:0] m_rresp,input wire m_rlast
);
 wire read_busy;
 assign m_arlen=0;assign m_arsize=3;assign m_arburst=2'b01;
 assign video_idle=!tvalid;
 assign idle=!rst && quiesce && sources_idle && !read_busy && video_idle;
 sms_video_axis video(.clk(clk),.rst(rst),.enable(capture_enable && !quiesce),.pixel_ce(pixel_ce),
  .x(x),.y(y),.color(color),.hold(hold),.tvalid(tvalid),.tdata(tdata),.tuser(tuser),.tlast(tlast),.tready(tready));
 sms_read_arbiter reads(.clk(clk),.rst(rst),.a_arvalid(a_arvalid),.a_arready(a_arready),.a_araddr(a_araddr),
  .a_rvalid(a_rvalid),.a_rready(a_rready),.a_rdata(a_rdata),.a_rresp(a_rresp),.a_rlast(a_rlast),
  .b_arvalid(b_arvalid),.b_arready(b_arready),.b_araddr(b_araddr),.b_rvalid(b_rvalid),.b_rready(b_rready),
  .b_rdata(b_rdata),.b_rresp(b_rresp),.b_rlast(b_rlast),.m_arvalid(m_arvalid),.m_arready(m_arready),.m_araddr(m_araddr),
  .m_rvalid(m_rvalid),.m_rready(m_rready),.m_rdata(m_rdata),.m_rresp(m_rresp),.m_rlast(m_rlast),.busy(read_busy));
endmodule
