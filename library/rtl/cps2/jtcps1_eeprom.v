`ifndef CPS2
`define CPS2 
`endif
`ifndef JTFRAME_MCLK
`define JTFRAME_MCLK 96000000
`endif
`ifndef JTFRAME_MEMGEN
`define JTFRAME_MEMGEN 
`endif
`ifndef JTFRAME_CLK48
`define JTFRAME_CLK48 
`endif
`ifndef JTFRAME_SDRAM96
`define JTFRAME_SDRAM96 
`endif
`ifndef JTFRAME_PXLCLK
`define JTFRAME_PXLCLK 8
`endif
`ifndef JTFRAME_COLORW
`define JTFRAME_COLORW 8
`endif
`ifndef JTFRAME_BUTTONS
`define JTFRAME_BUTTONS 6
`endif
`ifndef CPS_VRAM
`define CPS_VRAM 
`endif
`ifndef JTFRAME_VZ80
`define JTFRAME_VZ80 
`endif
`ifndef CPS1_NOOBJ
`define CPS1_NOOBJ 
`endif
`ifndef CPS_SCANWAIT
`define CPS_SCANWAIT 
`endif
`ifndef CPS15_TV11
`define CPS15_TV11 
`endif

/* SPDX-FileCopyrightText: 2026 Jose Tejada Gomez
 * SPDX-License-Identifier: GPL-3.0-or-later
 * Date: 26-11-2026 */

// EEPROM used by Pang! 3 and by CPS1.5/CPS2 games
// Its contents are the NVRAM dumped/loaded through ioctl
module jtcps1_eeprom(
    input            rst,
    input            clk,
    // chip interface
    input            sclk,
    input            sdi,
    output           sdo,
    input            scs,
    // NVRAM dump/load
    input      [7:0] ioctl_addr,
    input      [7:0] ioctl_dout,
    output     [7:0] ioctl_din,
    input            ioctl_wr,
    input            ioctl_ram
);

`ifdef CPS15
localparam AW=7, DW=8;
`else
localparam AW=6, DW=16;
`endif

wire dump_we;

assign dump_we = ioctl_wr & ioctl_ram;

jt9346_16b8b #(.DW(DW),.AW(AW)) u_eeprom(
    .rst        ( rst       ),
    .clk        ( clk       ),
    // chip interface
    .sclk       ( sclk      ),
    .sdi        ( sdi       ),
    .sdo        ( sdo       ),
    .scs        ( scs       ),
    // Dump access
    .dump_clk   ( clk       ),
    .dump_addr  ( ioctl_addr[(DW==16?AW+1:AW):0] ),
    .dump_we    ( dump_we   ),
    .dump_din   ( ioctl_dout),
    .dump_dout  ( ioctl_din ),
    .dump_flag  (           ),
    .dump_clr   ( ioctl_ram )
);

endmodule

