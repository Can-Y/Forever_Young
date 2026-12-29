// SPDX-License-Identifier: GPL-2.0-or-later
// MiSTer-devel/TurboGrafx16_MiSTer adaptation. See NOTICE.md.
module pce_top(
 input RESET,COLD_RESET,CLK,output ROM_RD,input ROM_RDY,
 output reg [21:0] ROM_A,input [7:0] ROM_DO,input [11:0] ROM_SZ,
 output reg ROM_CLKEN,output [1:0] JOY_OUT,input [3:0] JOY_IN,
 output signed [15:0] PSG_SL,PSG_SR,
 output [2:0] VIDEO_R,VIDEO_G,VIDEO_B,
 output VIDEO_BW,VIDEO_CE,VIDEO_CE_FS,VIDEO_VS,VIDEO_HS,VIDEO_HBL,VIDEO_VBL);
 reg reset_n,clear;
 reg [14:0] sweep;
 reg [1:0] bank;
 initial begin reset_n=0;sweep=0;clear=0;end
 wire [20:0] a;
 wire [7:0] di,dout,port_data,ram_q,vce_q;
 wire [15:0] vdc_q,vaddr,vin,vout;
 wire [8:0] color;
 wire [23:0] left,right;
 wire ce,rd_n,wr_n,ram_n,vce_n,vdc_n,irq_n,busy_n,pre_rd,vwrite;
 wire dot_f,hsf,hsr,vsf,vsr,vs_n,hs_n,border;
 wire [1:0] grid;
 assign PSG_SL=left[23:8];
 assign PSG_SR=right[23:8];
 assign JOY_OUT=port_data[1:0];
 assign VIDEO_VS=~vs_n;
 assign VIDEO_HS=~hs_n;
 assign di=!ram_n ? ram_q : !a[20] ? ROM_DO : !vce_n ? vce_q :
           !vdc_n ? vdc_q[7:0] : 8'hff;
 HUC6280 cpu(.CLK(CLK),.RST_N(reset_n),.WAIT_N(ROM_RDY),.IRQ1_N(irq_n),.IRQ2_N(1'b1),
   .NMI_N(1'b1),.DI(di),.DO(dout),.A(a),.WR_N(wr_n),.RD_N(rd_n),.RDY(busy_n),
   .CE(ce),.CEK_N(vce_n),.CE7_N(vdc_n),.CER_N(ram_n),.PRE_RD(pre_rd),
   .K({4'hb,JOY_IN}),.O(port_data),.VDCNUM(1'b0),.AUD_LDATA(left),.AUD_RDATA(right));
 huc6260 vce(.CLK(CLK),.RESET_N(reset_n),.A(a[2:0]),.CE_N(vce_n),
   .WR_N(wr_n),.RD_N(rd_n),.DI(dout),.DO(vce_q),.COLNO(color),.CLKEN(VIDEO_CE),
   .CLKEN_F(dot_f),.HSYNC_F(hsf),.HSYNC_R(hsr),.VSYNC_F(vsf),.VSYNC_R(vsr),
   .CLKEN_FS(VIDEO_CE_FS),.RVBL(1'b1),.GRID_EN(2'b0),.BORDER_EN(1'b1),
   .BORDER(border),.GRID(grid),.R(VIDEO_R),.G(VIDEO_G),.B(VIDEO_B),.BW(VIDEO_BW),
   .VS_N(vs_n),.HS_N(hs_n),.HBL(VIDEO_HBL),.VBL(VIDEO_VBL));
 HUC6270 vdc(.CLK(CLK),.RST_N(reset_n),.CLR_MEM(COLD_RESET),.CPU_CE(ce),
   .BYTEWORD(1'b1),.A(a[1:0]),.CS_N(vdc_n),.WR_N(wr_n),.RD_N(rd_n),
   .DI({8'b0,dout}),.DO(vdc_q),.BUSY_N(busy_n),.IRQ_N(irq_n),
   .DCK_CE(VIDEO_CE),.DCK_CE_F(dot_f),.HSYNC_F(hsf),.HSYNC_R(hsr),
   .VSYNC_F(vsf),.VSYNC_R(vsr),.VD(color),.BORDER(border),.GRID(grid),
   .SP64(1'b0),.RAM_A(vaddr),.RAM_DI(vin),.RAM_DO(vout),.RAM_WE(vwrite),
   .BG_EN(1'b1),.SPR_EN(1'b1));
 pce_dpram #(.AW(15),.DW(16),.DISABLED(0)) vram(.clock(CLK),
   .address_a(vaddr[14:0]),.data_a(vout),.enable_a(1'b1),.cs_a(~vaddr[15]),.wren_a(vwrite),.q_a(vin),
   .address_b(sweep),.data_b(16'b0),.enable_b(1'b1),.cs_b(1'b0),.wren_b(clear));
 pce_dpram ram(.clock(CLK),.address_a(a[12:0]),.data_a(dout),.enable_a(1'b1),.cs_a(1'b1),
   .wren_a(ce && !ram_n && !wr_n),.q_a(ram_q),.address_b(sweep[12:0]),.data_b(8'b0),
   .enable_b(1'b1),.cs_b(1'b0),.wren_b(clear));
 always @(posedge CLK)begin
   reset_n<=~RESET;ROM_CLKEN<=ce;
   sweep<=sweep+1'b1;clear<=COLD_RESET;
   if(RESET)bank<=0;
   else if(ce && !a[20] && a[12:2]==11'h7fc && !wr_n)bank<=a[1:0];
 end
 wire [2:0] page={1'b0,bank}+3'd1;
 assign ROM_RD=pre_rd && !a[20];
 always @* case(ROM_SZ)
   12'h020:ROM_A={5'b0,a[16:0]};
   12'h040:ROM_A={4'b0,a[17:0]};
   12'h060:ROM_A={3'b0,a[19],a[17]&~a[19],a[16:0]};
   12'h080:ROM_A={3'b0,a[18:0]};
   12'h0c0:ROM_A={2'b0,a[19],a[18]&~a[19],a[17:0]};
   12'h280:ROM_A={a[19] ? page : 3'b000,a[18:0]};
   default:ROM_A={2'b0,a[19:0]};
 endcase
endmodule
