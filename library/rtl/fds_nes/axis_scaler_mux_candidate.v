`timescale 1ns/1ps
// Isolated full-bit candidate. `full_select` comes from bit 12 of the
// synchronized software GPIO ABI, not from the DFX control bits.
module axis_scaler_mux(
 input wire clk,resetn,input wire [31:0] cart_ctl,input wire full_select,
 input wire [23:0] s_tdata,input wire s_tuser,s_tlast,s_tvalid,output wire s_tready,
 output wire [23:0] m_tdata,output wire m_tuser,m_tlast,m_tvalid,input wire m_tready,
 output wire fault,video_resetn
);
 nes_scaler_modes_candidate scaler(.clk(clk),.resetn(resetn),.game_enable(cart_ctl[30]),.full_select(full_select),
  .s_tdata(s_tdata),.s_tuser(s_tuser),.s_tlast(s_tlast),.s_tvalid(s_tvalid),.s_tready(s_tready),
  .m_tdata(m_tdata),.m_tuser(m_tuser),.m_tlast(m_tlast),.m_tvalid(m_tvalid),.m_tready(m_tready),
  .fault(fault),.video_resetn(video_resetn));
endmodule
