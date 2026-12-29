// SPDX-License-Identifier: GPL-3.0-or-later
// FDS-only binding for ku5p_nes/rtl/nes_xilinx.sv. Compile instead of nrom_cart.sv.
// Mapper and sound come from prepare_rtl.py, see NES_MiSTer_route/COPYING.

module cart_top (
    input wire clk, ce, cpu_ce, paused, reset, vs_mode,
    input wire [63:0] flags,
    input wire [15:0] prg_ain,
    output wire [24:0] prg_aout,
    input wire prg_read, prg_write,
    input wire [7:0] prg_din, prg_from_ram,
    output wire [7:0] prg_dout,
    output wire prg_allow, prg_bus_write, prg_conflict, has_savestate,
                prg_conflict_d0, has_flashsaves,
    input wire [9:0] prg_mask, chr_mask,
    input wire chr_ex, chr_read, chr_write,
    input wire [7:0] chr_din,
    input wire [13:0] chr_ain_orig, chr_ain_ex,
    output wire [21:0] chr_aout,
    output wire [7:0] chr_dout,
    output wire has_chr_dout, chr_allow, vram_a10, vram_ce,
    output wire [17:0] mapper_addr,
    input wire [7:0] mapper_data_in,
    output wire [7:0] mapper_data_out,
    output wire mapper_prg_write, mapper_ovr, irq,
    input wire [15:0] audio_in,
    output wire [15:0] audio,
    output wire [1:0] diskside,
    input wire fds_busy, fds_eject, fds_auto_eject, fds_fast,
    input wire [1:0] max_diskside,
    input wire [63:0] SaveStateBus_Din,
    input wire [9:0] SaveStateBus_Adr,
    input wire SaveStateBus_wren, SaveStateBus_rst, SaveStateBus_load,
    output wire [63:0] SaveStateBus_Dout,
    input wire Savestate_MAPRAMactive, Savestate_MAPRAMRdEn, Savestate_MAPRAMWrEn,
    input wire [12:0] Savestate_MAPRAMAddr,
    input wire [7:0] Savestate_MAPRAMWriteData,
    output wire [7:0] Savestate_MAPRAMReadData
);
    wire enabled = !reset && flags[7:0] == 8'd20;
    wire [13:0] chr_ain = chr_ex ? chr_ain_ex : chr_ain_orig;
    wire [21:0] pa, ca;
    wire [15:0] controls, mixed;
    wire [7:0] sound_data;
    wire allow;
    wire [1:0] side;

    MapperFDS drive (
        .clk(clk), .ce(ce), .enable(enabled), .flags(flags[31:0]),
        .prg_ain(prg_ain), .prg_aout_b(pa), .prg_read(prg_read), .prg_write(prg_write),
        .prg_din(prg_din), .prg_dout_b(prg_dout), .prg_allow_b(allow),
        .chr_ain(chr_ain), .chr_aout_b(ca), .chr_read(chr_read), .chr_allow_b(chr_allow),
        .vram_a10_b(vram_a10), .vram_ce_b(vram_ce), .irq_b(irq),
        .audio_in(mixed), .audio_b(audio), .flags_out_b(controls),
        .prg_dbus(prg_from_ram), .audio_dout(sound_data), .diskside_b(side),
        .max_diskside(max_diskside), .fds_busy(fds_busy), .fds_eject_btn(fds_eject),
        .fds_auto_eject_en(fds_auto_eject), .fds_fast(fds_fast),
        .SaveStateBus_Din, .SaveStateBus_Adr, .SaveStateBus_wren, .SaveStateBus_rst,
        .SaveStateBus_load, .SaveStateBus_Dout
    );
    // $4023.1 enables sound register access. Do not stop the oscillator
    // or clear the wave table merely because software closes the I/O gate.
    reg sound_io;
    always @(posedge clk) begin
        if (!enabled) sound_io <= 0;
        else if (ce && prg_write && prg_ain == 16'h4023) sound_io <= prg_din[1];
    end
    wire audio_read = (prg_ain >= 16'h4040 && prg_ain < 16'h4080) ||
                      (prg_ain >= 16'h4090 && prg_ain < 16'h4098);
    fds_mixed sound (
        .clk(clk), .ce(ce), .enable(enabled), .wren(prg_write && sound_io),
        .addr_in(prg_ain), .data_in(prg_din), .data_out(sound_data),
        .audio_in(audio_in), .audio_out(mixed),
        .Savestate_MAPRAMactive, .Savestate_MAPRAMAddr(Savestate_MAPRAMAddr[7:0]),
        .Savestate_MAPRAMRdEn, .Savestate_MAPRAMWrEn, .Savestate_MAPRAMWriteData,
        .Savestate_MAPRAMReadData
    );

    wire cpu_ram = prg_ain < 16'h2000;
    assign prg_allow = enabled && (cpu_ram || allow);
    assign prg_aout = cpu_ram ? {14'h700,prg_ain[10:0]} : {3'b000,pa};
    assign chr_aout = vram_ce ? {11'h740,vram_a10,chr_ain[9:0]} : ca;
    assign diskside = enabled ? side : 2'd0;
    assign prg_bus_write = enabled && controls[1] && (!audio_read || sound_io);
    assign {mapper_addr,mapper_data_out,mapper_prg_write,mapper_ovr} = 0;
    assign {chr_dout,has_chr_dout,has_savestate,prg_conflict,prg_conflict_d0,has_flashsaves} = 0;
endmodule
