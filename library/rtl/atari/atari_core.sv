module atari_core(
 input wire clk,reset,host_hold,rom_loaded,capture_enable,invalidate,
 input wire [31:0] rom_base,input wire [23:0] rom_mask,input wire [1:0] cart_mode,input wire [15:0] buttons,
 output wire wram_ready,cache_idle,cache_fault,invalidate_ready,
 output wire [31:0] araddr,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
 output wire [23:0] axis_data,output wire axis_valid,axis_user,axis_last,input wire axis_ready,
 input wire nv_quiescent,nv_req_valid,nv_req_write,nv_resp_ready,nv_save_committed,
 input wire [14:0] nv_req_addr,input wire [7:0] nv_req_data,
 output wire nv_req_ready,nv_resp_valid,nv_dirty,output wire [7:0] nv_resp_data,
 output wire [15:0] audio_l,audio_r
);
 wire run,phi2,pixel_ce,hgap,vsync,vblank;
 wire [6:0] color;
 wire [12:0] addr;
 wire [7:0] cart_data;
 assign wram_ready=!reset;
 assign invalidate_ready=cache_idle;
 assign {nv_req_ready,nv_resp_valid,nv_dirty,nv_resp_data}=11'b0;
 wire [15:0] a52,a78,pcm26,pcm52,pcm78;
 wire [7:0] w78,c52,c78,os;
 wire we78,p52,p78,h52,h78,v52,v78;
 wire vcs=cart_mode==0, xl=cart_mode==1, pro=cart_mode==2;
 reg [14:0] warm;
 always @(posedge clk) if(!run) warm<=0;
   else if(!warm[14]) warm<=warm+1'b1;
 wire active52=run && xl && warm[14];
 assign audio_l=!run ? 16'd0 : vcs ? pcm26 : pro ? pcm78 : active52 ? pcm52 : 16'd0;
 assign audio_r=audio_l;
 wire [23:0] d26,dwide;
 wire valid26,sof26,eol26,validw,sofw,eolw;
 assign {axis_data,axis_valid,axis_user,axis_last}=vcs ?
   {d26,valid26,sof26,eol26} : {dwide,validw,sofw,eolw};
 atari_cart cart(.mode(cart_mode),.a52(a52),.a78(a78),.w78(w78),.we78(we78),
   .clk(clk),.reset(reset),.enable(rom_loaded && !host_hold && !invalidate),
   .base(rom_base),.mask(rom_mask),.idle(cache_idle),.loaded(run),.fault(cache_fault),
   .araddr(araddr),.arvalid(arvalid),.arready(arready),.rdata(rdata),.rresp(rresp),
   .rlast(rlast),.rvalid(rvalid),.rready(rready),.addr(addr),.phi2(phi2),.data(cart_data));
 a2600_machine machine(.clk(clk),.reset(!run || !vcs),.buttons(buttons),.addr(addr),
   .phi2(phi2),.cart(cart_data),.pixel_ce(pixel_ce),.hgap(hgap),.vsync(vsync),
   .vblank(vblank),.color(color),.audio(pcm26));
 a2600_video video(.clk(clk),.reset(!run || !vcs || !capture_enable),.pixel_ce(pixel_ce),
   .hgap(hgap),.vsync(vsync),.vblank(vblank),.color(color),.data(d26),
   .valid(valid26),.sof(sof26),.eol(eol26),.ready(axis_ready));
 a7800_machine pro_system(.clk(clk),.reset(!run || !pro),.buttons(buttons),.cart(cart_data),
   .addr(a78),.cpu_data(w78),.write_cart(we78),.pix(p78),.hblank(h78),.vblank(v78),
   .color(c78),.audio(pcm78));
 os5200 firmware(.clk(clk),.addr(a52[10:0]),.data(os));
 a5200_machine super_system(.clk(clk),.reset_n(active52),.buttons(buttons),.addr(a52),
   .cart(cart_data),.os(os),.pix(p52),.hblank(h52),.vblank(v52),.color(c52),
   .audio_l(pcm52),.audio_r());
 atari_video wide(.clk(clk),.reset(!run || vcs || !capture_enable || (xl && !active52)),
   .xl(xl),.pix(xl ? p52:p78),.hblank(xl ? h52:h78),.vblank(xl ? v52:v78),
   .color(xl ? c52:c78),.data(dwide),.valid(validw),.sof(sofw),.eol(eolw),.ready(axis_ready));
endmodule
