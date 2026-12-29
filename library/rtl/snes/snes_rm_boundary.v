`timescale 1ns/1ps
// Experimental single-clock boundary; not the MiSTer/DFX shell ABI.
// PPU, video consumer, memory status and stop handshake must be synchronous.
// The core must remain clocked while video drains; external glitchless clock
// control acknowledges core_stopped. memory_idle covers all AXI responses,
// cache writebacks, save transfers and request-capture state, not just VALID.
module snes_rm_boundary(
 input wire clk,reset,mask_prev_vde,quiesce_req,core_stopped,memory_idle,
 output wire core_stop_req,quiesce_ack,output reg fault,
 input wire dot,hde,vde,input wire [23:0] ppu_bgr,
 input wire pal,high_res,interlace,v224,
 output wire [23:0] m_data,output wire m_valid,m_sof,m_eol,input wire m_ready,
 output wire abort_req,input wire abort_ack,output wire dropping,mode_rejected
);
 reg [1:0] state;localparam RUN=0,DRAIN=1,STOP=2;
 wire pixel_valid,pixel_sof,pixel_eol,sampler_abort;wire [23:0] pixel_rgb;
 wire start_quiesce=(state==RUN && quiesce_req);
 assign core_stop_req=(state==STOP);
 assign quiesce_ack=quiesce_req && state==STOP && core_stopped && memory_idle && !m_valid && !abort_req && !fault;
 snes_ppu_sampler sampler(.mask_prev_vde(mask_prev_vde),.clk(clk),.reset(reset),.dot(dot),.hde(hde),.vde(vde),.ppu_bgr(ppu_bgr),.pal(pal),.high_res(high_res),.interlace(interlace),.v224(v224),.pixel_valid(pixel_valid),.pixel_rgb(pixel_rgb),.pixel_sof(pixel_sof),.pixel_eol(pixel_eol),.frame_abort(sampler_abort),.mode_rejected(mode_rejected));
 snes_video_axis stream(.clk(clk),.reset(reset),.pixel_valid(pixel_valid && state==RUN && !quiesce_req),.pixel_rgb(pixel_rgb),.pixel_sof(pixel_sof),.pixel_eol(pixel_eol),.frame_abort(sampler_abort || start_quiesce),.m_data(m_data),.m_valid(m_valid),.m_sof(m_sof),.m_eol(m_eol),.m_ready(m_ready),.abort_req(abort_req),.abort_ack(abort_ack),.dropping(dropping));
 always @(posedge clk)begin
  if(reset)begin state<=RUN;fault<=0;end
  else case(state)
   RUN:if(quiesce_req)state<=DRAIN;
   DRAIN:if(!quiesce_req)state<=RUN;else if(!m_valid && !abort_req && !abort_ack)state<=STOP;
   STOP:if(!quiesce_req)state<=RUN;
   default:begin state<=STOP;fault<=1;end
  endcase
 end
endmodule
