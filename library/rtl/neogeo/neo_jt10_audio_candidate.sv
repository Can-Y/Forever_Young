`timescale 1ns/1ps
// JT10/YM2610 candidate in the native 48 MHz domain. ce_8m is a clock enable,
// not a clock. ADPCM ready gates chip progress as in the upstream machine;
// the Z80/memory system must prevent incompatible bus activity while stalled.
// Hold rst for at least six ce_8m events; reset is allowed to progress even
// while ADPCM is unavailable. snd_sample is the upstream level, not an AXI
// valid pulse or a complete audio CDC protocol. No HDMI audio transport here.
module neo_jt10_audio_candidate(
 input wire rst,clk,ce_8m,adpcm_ready,input wire [7:0] din,input wire [1:0] addr,input wire cs_n,wr_n,
 output wire [7:0] dout,output wire irq_n,output wire [19:0] adpcma_addr,output wire [4:0] adpcma_bank,
 output wire adpcma_roe_n,input wire [7:0] adpcma_data,output wire [23:0] adpcmb_addr,
 output wire adpcmb_roe_n,input wire [7:0] adpcmb_data,output wire [7:0] psg_A,psg_B,psg_C,
 output wire signed [15:0] fm_snd,output wire [9:0] psg_snd,
 output wire signed [15:0] snd_right,snd_left,output wire snd_sample,input wire [3:0] snd_enable,input wire [5:0] ch_enable
);
 jt10 chip(.rst(rst),.clk(clk),.cen(ce_8m&&(rst||adpcm_ready)),.din(din),.addr(addr),.cs_n(cs_n),.wr_n(wr_n),
  .dout(dout),.irq_n(irq_n),.adpcma_addr(adpcma_addr),.adpcma_bank(adpcma_bank),.adpcma_roe_n(adpcma_roe_n),
  .adpcma_data(adpcma_data),.adpcmb_addr(adpcmb_addr),.adpcmb_roe_n(adpcmb_roe_n),.adpcmb_data(adpcmb_data),
  .psg_A(psg_A),.psg_B(psg_B),.psg_C(psg_C),.fm_snd(fm_snd),.psg_snd(psg_snd),
  .snd_right(snd_right),.snd_left(snd_left),.snd_sample(snd_sample),.snd_enable(snd_enable),.ch_enable(ch_enable));
endmodule
