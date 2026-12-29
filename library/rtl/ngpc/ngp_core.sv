`ifndef TV80S
`define TV80S
`endif
`ifndef COLMIX
`define COLMIX jtngpc_colmix
`endif
`ifndef NGPC
`define NGPC
`endif
// SPDX-License-Identifier: GPL-3.0-or-later
// Build with COLMIX=jtngp_colmix, or NGPC and COLMIX=jtngpc_colmix.
module ngp_core #(parameter POWER_BITS=7)(
    input wire clk, reset, start,
    input wire [31:0] cart_bytes, bios_bytes,
    input wire cpu_cen, phi1_cen, rtc_cen, cen6, cen3, pxl_cen, pxl2_cen,
    output wire running, fault, color_mode,
    output wire valid, firmware,
    output wire [21:0] offset,
    output wire [63:0] wdata,
    output wire [7:0] wstrb,
    input wire done, error,
    input wire [63:0] rdata,
    output wire [63:0] dirty,
    input wire saved,
    output wire idle,
    input wire power_n, cab_1p,
    input wire [6:0] joystick1,
    output wire poweron, halted,
    output wire hs, vs, lhbl, lvbl,
    output wire [3:0] red, green, blue,
    output wire signed [15:0] snd_l, snd_r
);
`ifdef NGPC
    localparam COLOR=1'b1;
`else
    localparam COLOR=1'b0;
`endif
    wire [20:1] cpu_addr;
    wire [15:0] cpu_dout, gfx_dout, shd_dout;
    wire [1:0] we, shd_we;
    wire gfx_cs, hirq, virq, pwr_button;
    wire snd_nmi, snd_irq, snd_rstn, snd_en, snd_ack, main_int5;
    wire [7:0] main_latch, snd_latch, snd_dacl, snd_dacr;
    wire [6:0] ioctl_addr=0;
    wire [7:0] ioctl_dout=0;
    wire [7:0] ioctl_din;
    wire ioctl_wr=0;
    ngp_main system_bus(.color(COLOR), .*);
    jtngp_pwr #(.CNTW(POWER_BITS)) power(.rst(!running), .clk(clk), .vs(vs),
        .button(power_n), .pwr_press(pwr_button));
    jtngp_video video(.rst(!running), .clk(clk), .clk24(clk), .cen6(cen6),
        .pxl_cen(pxl_cen), .pxl2_cen(pxl2_cen), .status(32'd0),
        .cpu_addr(cpu_addr[13:1]), .cpu_dout(cpu_dout), .cpu_din(gfx_dout),
        .we(we), .gfx_cs(gfx_cs), .hirq(hirq), .virq(virq), .mode(),
        .HS(hs), .VS(vs), .LHBL(lhbl), .LVBL(lvbl),
        .red(red), .green(green), .blue(blue), .gfx_en(4'hf),
        .ioctl_addr(9'd0), .ioctl_din(), .ioctl_dump(1'b0),
        .debug_bus(8'd0), .st_dout());
    jtngp_snd sound(.rstn(snd_rstn), .clk(clk), .cen3(cen3),
        .snd_en(snd_en), .snd_dacl(snd_dacl), .snd_dacr(snd_dacr),
        .main_addr(cpu_addr[11:1]), .main_dout(cpu_dout), .main_din(shd_dout),
        .main_we(shd_we), .main_int5(main_int5), .snd_latch(snd_latch),
        .main_latch(main_latch), .irq_ack(snd_ack), .nmi(snd_nmi), .irq(snd_irq),
        .sample(), .snd_l(snd_l), .snd_r(snd_r), .debug_bus(8'd0), .st_dout());
endmodule
