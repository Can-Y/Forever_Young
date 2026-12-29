// TV11/SMS14 platform boundary. HALT ends the cartridge session. Reset
// local memories on every restart, independently of the external AXI port.
module sgx_core(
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
 // SET_ROM 0 is native SGX for TV11 linear-v1. 1 selects PCE.
 wire selected=!cart_mode[1] && rom_loaded && !host_hold && !cache_fault;
 reg [15:0] clear_count;
 always @(posedge clk)
   if(reset || !selected) clear_count<=0;
   else if(!clear_count[15]) clear_count<=clear_count+1'b1;
 wire run=selected && clear_count[15];
 assign wram_ready=!reset;
 assign invalidate_ready=cache_idle;
 assign {nv_req_ready,nv_resp_valid,nv_dirty,nv_resp_data}=11'b0;

 wire [21:0] address;
 wire [7:0] rom_data;
 wire rd,ce,ready,hblank,vblank;
 wire [2:0] red,green,blue;
 wire [1:0] sel;
 wire [3:0] joy=sel[0] ? ~{buttons[6],buttons[5],buttons[7],buttons[4]} :
                          ~{buttons[3],buttons[2],buttons[1],buttons[0]};
 // Linear ROM1 conveys a power-of-two window. The converter expands
 // split chips to 1 MiB and reserves a 4 MiB window for the 2.5 MiB mapper.
 wire [11:0] size_code=rom_mask==24'h3fffff ? 12'h280 : 12'h100;
 pce_cart cart(.clk(clk),.reset(reset),.run(run),.invalidate(invalidate),
   .base(rom_base),.mask(rom_mask),.addr(address),.rd(rd),.ce(ce),.ready(ready),.data(rom_data),
   .idle(cache_idle),.fault(cache_fault),.araddr(araddr),.arvalid(arvalid),.arready(arready),
   .rdata(rdata),.rresp(rresp),.rlast(rlast),.rvalid(rvalid),.rready(rready));
 sgx_top machine(.SGX(!cart_mode[0]),.CLK(clk),.RESET(!run),.COLD_RESET(!run),
   .ROM_RD(rd),.ROM_RDY(ready),.ROM_A(address),.ROM_DO(rom_data),.ROM_SZ(size_code),.ROM_CLKEN(ce),
   .JOY_OUT(sel),.JOY_IN(joy),.PSG_SL(audio_l),.PSG_SR(audio_r),
   .VIDEO_R(red),.VIDEO_G(green),.VIDEO_B(blue),.VIDEO_HBL(hblank),.VIDEO_VBL(vblank));
 pce_video video(.clk(clk),.reset(!run || !capture_enable),.hblank(hblank),.vblank(vblank),
   .rgb({red,green,blue}),.data(axis_data),.valid(axis_valid),.sof(axis_user),.eol(axis_last),.ready(axis_ready));
endmodule
