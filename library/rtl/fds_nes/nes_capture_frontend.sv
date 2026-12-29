`timescale 1ns/1ps
// Existing MiSTer NES pixel interface to AXI4-Stream Video. capture_enable
// is synchronous to clk; synchronize the PS control before this interface.
module nes_capture_frontend #(parameter integer WIDTH=256, HEIGHT=240)(
 input wire clk,reset,capture_enable,pixel_ce,
 input wire [8:0] cycle,scanline,input wire [5:0] color,
 output wire [23:0] m_data,output wire m_valid,input wire m_ready,
 output wire m_user,m_last,fault
);
 wire [23:0] rgb;
 nes_palette palette(.color(color),.rgb(rgb));
 nes_axis_capture #(.WIDTH(WIDTH),.HEIGHT(HEIGHT),.END_MARKER(1)) capture(
  .clk(clk),.reset(reset || !capture_enable),.capture_enable(capture_enable),
  .pixel_valid(pixel_ce && cycle<WIDTH && scanline<HEIGHT),
  .pixel_x(cycle),.pixel_y(scanline),.pixel_rgb(rgb),
  .m_data(m_data),.m_valid(m_valid),.m_ready(m_ready),
  .m_user(m_user),.m_last(m_last),.fault(fault));
endmodule
