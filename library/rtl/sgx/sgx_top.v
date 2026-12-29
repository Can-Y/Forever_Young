// SPDX-License-Identifier: GPL-2.0-or-later
// AX7020 K03 system wiring, translated from TurboGrafx16_MiSTer.
// The CPU/PSG and the VDC/VCE engines are supplied by the TV24 PCE port.
`default_nettype none
module sgx_top (
    input wire SGX, RESET, COLD_RESET, CLK,
    output wire ROM_RD,
    input wire ROM_RDY,
    output wire [21:0] ROM_A,
    input wire [7:0] ROM_DO,
    input wire [11:0] ROM_SZ,
    output wire ROM_CLKEN,
    output wire [1:0] JOY_OUT,
    input wire [3:0] JOY_IN,
    output wire signed [15:0] PSG_SL, PSG_SR,
    output wire [2:0] VIDEO_R, VIDEO_G, VIDEO_B,
    output wire VIDEO_BW, VIDEO_CE, VIDEO_CE_FS, VIDEO_VS, VIDEO_HS,
    output wire VIDEO_HBL, VIDEO_VBL
);
    wire reset_n, pre_rd, ce, rd_n, wr_n, irq_n, rdy, vdcnum;
    wire vdc_n, vce_n, wram_n, vdc0_n, vdc1_n;
    wire [7:0] din, dout, io_out, vce_do;
    wire [20:0] a;
    wire [23:0] left, right;
    wire [15:0] vdc0_do, vdc1_do;
    wire dot, dot_f, hs_f, hs_r, vs_f, vs_r, hs_n, vs_n, border0, border;
    wire [1:0] grid0, grid;
    wire [8:0] color0, color1, color;
    wire [15:0] addr0, addr1, data0, data1, q0, q1;
    wire we0, we1, irq0_n, irq1_n, busy0_n, busy1_n;

    assign JOY_OUT = io_out[1:0];
    assign PSG_SL = left[23:8];
    assign PSG_SR = right[23:8];
    assign VIDEO_CE = dot;
    assign VIDEO_HS = !hs_n;
    assign VIDEO_VS = !vs_n;

    HUC6280 CPU(
        .CLK(CLK),.RST_N(reset_n),.WAIT_N(ROM_RDY),.IRQ1_N(irq_n),
        .IRQ2_N(1'b1),.NMI_N(1'b1),.RDY(rdy),.DI(din),.DO(dout),.A(a),
        .WR_N(wr_n),.RD_N(rd_n),.CE(ce),.CEK_N(vce_n),.CE7_N(vdc_n),
        .CER_N(wram_n),.PRE_RD(pre_rd),.PRE_WR(),.HSM(),
        .K({4'b1011,JOY_IN}),.O(io_out),.VDCNUM(vdcnum),
        .AUD_LDATA(left),.AUD_RDATA(right));

    sgx_bus bus(
        .clk(CLK),.reset(RESET),.cold_reset(COLD_RESET),.sgx(SGX),.reset_n(reset_n),
        .a(a),.dout(dout),.din(din),.ce(ce),.pre_rd(pre_rd),.wr_n(wr_n),
        .vce_n(vce_n),.vdc_n(vdc_n),.wram_n(wram_n),
        .vdc0_n(vdc0_n),.vdc1_n(vdc1_n),.irq0_n(irq0_n),.irq1_n(irq1_n),
        .busy0_n(busy0_n),.busy1_n(busy1_n),.irq_n(irq_n),.rdy(rdy),.vdcnum(vdcnum),
        .rom_sz(ROM_SZ),.rom_do(ROM_DO),.vce_do(vce_do),
        .vdc0_do(vdc0_do[7:0]),.vdc1_do(vdc1_do[7:0]),
        .rom_a(ROM_A),.rom_rd(ROM_RD),.rom_clken(ROM_CLKEN),
        .dot(dot),.hs_f(hs_f),.border0(border0),.grid0(grid0),
        .color0(color0),.color1(color1),.color(color),.border(border),.grid(grid),
        .addr0(addr0),.addr1(addr1),.data0(data0),.data1(data1),
        .we0(we0),.we1(we1),.q0(q0),.q1(q1));

    huc6260 VCE(
        .CLK(CLK),.RESET_N(reset_n),.A(a[2:0]),.CE_N(vce_n),.WR_N(wr_n),
        .RD_N(rd_n),.DI(dout),.DO(vce_do),.COLNO(color),.CLKEN(dot),.CLKEN_F(dot_f),
        .HSYNC_F(hs_f),.HSYNC_R(hs_r),.VSYNC_F(vs_f),.VSYNC_R(vs_r),
        .CLKEN_FS(VIDEO_CE_FS),.RVBL(1'b1),.GRID_EN(2'b00),.BORDER_EN(1'b1),
        .BORDER(border),.GRID(grid),.R(VIDEO_R),.G(VIDEO_G),.B(VIDEO_B),.BW(VIDEO_BW),
        .VS_N(vs_n),.HS_N(hs_n),.HBL(VIDEO_HBL),.VBL(VIDEO_VBL));

    HUC6270 VDC0(
        .CLK(CLK),.RST_N(reset_n),.CLR_MEM(COLD_RESET),.CPU_CE(ce),.BYTEWORD(1'b1),
        .A(a[1:0]),.CS_N(vdc0_n),.WR_N(wr_n),.RD_N(rd_n),.DI({8'h00,dout}),
        .DO(vdc0_do),.BUSY_N(busy0_n),.IRQ_N(irq0_n),
        .DCK_CE(dot),.DCK_CE_F(dot_f),.HSYNC_F(hs_f),.HSYNC_R(hs_r),
        .VSYNC_F(vs_f),.VSYNC_R(vs_r),.VD(color0),.BORDER(border0),.GRID(grid0),
        .SP64(1'b0),.RAM_A(addr0),.RAM_DI(q0),.RAM_DO(data0),.RAM_WE(we0),
        .BG_EN(1'b1),.SPR_EN(1'b1));
    HUC6270 VDC1(
        .CLK(CLK),.RST_N(reset_n),.CLR_MEM(COLD_RESET),.CPU_CE(ce),.BYTEWORD(1'b1),
        .A(a[1:0]),.CS_N(vdc1_n),.WR_N(wr_n),.RD_N(rd_n),.DI({8'h00,dout}),
        .DO(vdc1_do),.BUSY_N(busy1_n),.IRQ_N(irq1_n),
        .DCK_CE(dot),.DCK_CE_F(dot_f),.HSYNC_F(hs_f),.HSYNC_R(hs_r),
        .VSYNC_F(vs_f),.VSYNC_R(vs_r),.VD(color1),.BORDER(),.GRID(),
        .SP64(1'b0),.RAM_A(addr1),.RAM_DI(q1),.RAM_DO(data1),.RAM_WE(we1),
        .BG_EN(1'b1),.SPR_EN(1'b1));
endmodule
`default_nettype wire
