// TV11/SMS14 platform boundary. HALT ends the cartridge session. Reset
// local memories on every restart, independently of the external AXI port.
module md_core(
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
 wire selected=rom_loaded && !host_hold && !cache_fault;
 reg [16:0] clear_count;
 always @(posedge clk)
   if(reset || !selected) clear_count<=0;
   else if(!clear_count[16]) clear_count<=clear_count+1'b1;
 wire run=selected && clear_count[16];
 // The mailbox expects ready before issuing RUN. The console remains
 // internally in LOADING for 65536 clocks after RUN.
 assign wram_ready=!reset;
 wire [14:0] host_addr;
 wire [7:0] host_data;
 wire [15:0] host_read;
 wire host_we,cart_changed,cleared;
 assign invalidate_ready=cache_idle && cleared;
 assign nv_resp_data=host_read[7:0];
 md_nv_host nvram(clk,reset,invalidate,nv_quiescent,nv_req_valid,nv_req_write,
   nv_resp_ready,nv_save_committed,nv_req_addr,nv_req_data,cart_changed,
   nv_req_ready,nv_resp_valid,nv_dirty,cleared,host_addr,host_data,host_we);

 wire [24:1] addr;
 wire [15:0] data;
 wire req,ack,we,ce,hblank,vblank;
 wire [1:0] resolution;
 wire [3:0] r,g,b;
 wire [23:0] words={1'b0,rom_mask[23:1]}+1'b1;
 wire [11:0] joy2={4'b0,
                  buttons[11],buttons[10],buttons[9],buttons[8],
                  buttons[12],buttons[13],buttons[14],buttons[15]};
 wire [11:0] joy={4'b0,
                  buttons[3],buttons[2],buttons[1],buttons[0],
                  buttons[4],buttons[5],buttons[6],buttons[7]};
 md_cart cart(.clk(clk),.reset(reset),.run(run),.invalidate(invalidate),
   .base(rom_base),.mask(rom_mask),.addr(addr),.req(req),.we(we),.ack(ack),.data(data),
   .idle(cache_idle),.fault(cache_fault),.araddr(araddr),.arvalid(arvalid),.arready(arready),
   .rdata(rdata),.rresp(rresp),.rlast(rlast),.rvalid(rvalid),.rready(rready));
 md_system machine(
   .MCLK(clk),.RESET_N(run),.LOADING(!run),.EXPORT(cart_mode!=1),.PAL(cart_mode==2),
   .FAST_FIFO(1'b0),.SRAM_QUIRK(1'b0),.SRAM00_QUIRK(1'b0),.EEPROM_QUIRK(1'b0),
   .NORAM_QUIRK(1'b0),.PIER_QUIRK(1'b0),.SVP_QUIRK(1'b0),.FMBUSY_QUIRK(1'b0),
   .SCHAN_QUIRK(1'b0),.TURBO(2'b0),.GG_RESET(1'b0),.GG_EN(1'b0),.GG_CODE(129'b0),
   .BRAM_A(host_addr),.BRAM_DI({8'b0,host_data}),.BRAM_WE(host_we),
   .BRAM_DO(host_read),.BRAM_CHANGE(cart_changed),
   .ROMSZ(words),.ROM_ADDR(addr),.ROM_REQ(req),.ROM_ACK(ack),.ROM_WE(we),.ROM_DATA(data),
   .ROM_DATA2(16'b0),.ROM_ACK2(1'b0),
   .J3BUT(1'b1),.JOY_1(joy),.JOY_2(joy2),.JOY_3(12'b0),.JOY_4(12'b0),.JOY_5(12'b0),
   .MULTITAP(3'b0),.MOUSE(25'b0),.MOUSE_OPT(3'b0),.GUN_OPT(1'b0),.GUN_TYPE(1'b0),
   .GUN_SENSOR(1'b0),.GUN_A(1'b0),.GUN_B(1'b0),.GUN_C(1'b0),.GUN_START(1'b0),
   .SERJOYSTICK_IN(8'hff),.SER_OPT(2'b0),.LPF_MODE(2'b0),.ENABLE_FM(1'b1),
   .ENABLE_PSG(1'b1),.EN_HIFI_PCM(1'b0),.LADDER(1'b1),.DAC_LDATA(audio_l),.DAC_RDATA(audio_r),
   .BORDER(1'b0),.CRAM_DOTS(1'b0),.OBJ_LIMIT_HIGH(1'b0),.PAUSE_EN(1'b0),
   .BGA_EN(1'b1),.BGB_EN(1'b1),.SPR_EN(1'b1),.CE_PIX(ce),.HBL(hblank),.VBL(vblank),
   .RED(r),.GREEN(g),.BLUE(b),.RESOLUTION(resolution));
 md_video video(.clk(clk),.reset(!run || !capture_enable),.ce(ce),
   .hblank(hblank),.vblank(vblank),.h40(resolution[0]),.rgb({r,g,b}),
   .data(axis_data),.valid(axis_valid),.sof(axis_user),.eol(axis_last),.ready(axis_ready));
endmodule
