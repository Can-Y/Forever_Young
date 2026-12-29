// 7800 cartridge mode. MARIA owns the clocks, including SALLY's reset cycles.
module a7800_machine(
 input wire clk,reset,input wire [15:0] buttons,input wire [7:0] cart,
 output wire [15:0] addr,output wire [7:0] cpu_data,output wire write_cart,
 output wire pix,hblank,vblank,output wire [7:0] color,output wire [15:0] audio
);
 reg ce=0;
 always @(posedge clk) ce<=!ce; // 14.318 MHz master
 wire p1,p2,tc,ready,halt_n,nmi_n,tia_ready;
 wire sel0,sel1,sel_riot,sel_tia,sel_maria;
 wire [15:0] cpu_addr,dma_addr;
 wire cpu_drive,dma_drive,cpu_rw,rw_oe,data_oe;
 wire rd=!rw_oe || cpu_rw;
 reg [15:0] last_addr;
 reg [7:0] last_data;
 reg [11:0] clearing;
 reg released;
 wire rst=reset || !released;
 always @(posedge clk) begin
   if(reset) begin clearing<=0; released<=0; end
   else if(!clearing[11]) clearing<=clearing+1'b1;
   else if(p1) released<=1;
   last_addr<=addr;
 end
 assign addr=cpu_drive ? (dma_drive ? (cpu_addr & dma_addr) : cpu_addr)
                       : dma_drive ? dma_addr : last_addr;
 assign write_cart=!rst && !rd && p2;
 reg [7:0] ram0[0:2047], ram1[0:2047];
 reg [7:0] q0,q1;
 wire [10:0] ra=rst ? clearing[10:0] : addr[10:0];
 always @(posedge clk) begin
   if(rst || (write_cart && sel0)) ram0[ra]<=rst ? 8'd0 : cpu_data;
   if(rst || (write_cart && sel1)) ram1[ra]<=rst ? 8'd0 : cpu_data;
   q0<=ram0[ra]; q1<=ram1[ra];
 end
 wire [7:0] riot_q,tia_q,tia_oe,maria_q,maria_oe;
 wire [7:0] din=sel0 ? q0 : sel1 ? q1 : sel_riot ? riot_q :
   sel_tia ? (tia_q & tia_oe) | (last_data & ~tia_oe) :
   sel_maria ? (maria_q & maria_oe) | (last_data & ~maria_oe) :
   addr>=16'h4000 ? cart : last_data;
 wire [7:0] bus=data_oe ? cpu_data : din;
 always @(posedge clk) last_data<=rst ? 8'hff : bus;
 sally cpu(.clk_sys(clk),.phi1_en(p1),.phi2_en(p2),.res_n(!rst),.rdy(ready && tia_ready),
   .irq_n(1'b1),.nmi_n(nmi_n),.so_n(1'b1),.halt_n(halt_n),.addr_oe(cpu_drive),.rw_oe(rw_oe),
   .addr_out(cpu_addr),.rw_n(cpu_rw),.data_in(rd ? din : cpu_data),.data_out(cpu_data),.data_oe(data_oe));
 maria gpu(.clk_sys(clk),.ce(ce),.reset(rst),.maria_en(1'b1),.PAL(1'b0),
   .hide_border(1'b1),.bypass_bios(1'b1),.AB_in(addr),.AB_out(dma_addr),.drive_AB(dma_drive),
   .RW(rd),.d_in(bus),.DB_out(maria_q),.DB_out_oe(maria_oe),
   .mclk0(pix),.tia_clk_x2(tc),.pclk0(p2),.pclk1(p1),.pclk2(p2),
   .cs_ram0(sel0),.cs_ram1(sel1),.cs_riot(sel_riot),.cs_tia(sel_tia),.cs_maria(sel_maria),
   .ready(ready),.halt_n(halt_n),.NMI_n(nmi_n),.YC(color),.hblank(hblank),.vblank(vblank));
 M6532 riot(.clk(clk),.ce(p2),.res_n(!rst),.ram_init(rst),.addr(addr[6:0]),
   .RW_n(rd),.d_in(cpu_data),.d_out(riot_q),.RS_n(addr[9]),.CS1(sel_riot),.CS2_n(1'b0),
   .PA_in({~buttons[7:4],4'hf}),.PB_in({6'b001111,~buttons[2],~buttons[3]}));
 wire [3:0] a0,a1;
 TIA tia(.clk(clk),.ce(tc),.rst(rst),.is_7800(1'b1),.phi2(p2),.phi1_in(p1),
   .RW_n(rd),.rdy(tia_ready),.addr({1'b0,addr[4:0]}),.d_in(cpu_data),.d_out(tia_q),.d_out_oe(tia_oe),
   .i({2'b0,buttons[0],buttons[1]}),.i4(!(|buttons[1:0])),.i5(1'b1),.aud0(a0),.aud1(a1),
   .cs0_n(!sel_tia),.cs2_n(1'b0),.decomb(1'b0),.stabilize(1'b1));
 wire [4:0] level={1'b0,a0}+{1'b0,a1};
 reg signed [29:0] dc;
 wire signed [29:0] delta=$signed({1'b0,level,24'd0})-dc;
 always @(posedge clk) if(rst) dc<=0; else if(tc) dc<=dc+(delta >>> 15);
 assign audio=rst ? 16'd0 : delta[29:14];
endmodule
