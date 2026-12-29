// SPDX-License-Identifier: GPL-3.0-or-later
// All inputs synchronous to clk. Stream: 8192 BIOS bytes followed by raw sides.
module fds_core #(
    parameter FAST = 1'b0
) (
    input wire clk, reset,
    input wire [2:0] sides,
    input wire load_valid,
    input wire [7:0] load_data,
    output wire load_ready,
    output reg running,
    input wire next_side, pause,
    output wire paused,
    output wire [1:0] side,
    output reg dirty,
    input wire saved, snapshot_rd,
    input wire [17:0] snapshot_offset, // zero based, header excluded
    output reg snapshot_valid,
    output wire [7:0] snapshot_data,
    input wire [7:0] buttons,
    output wire [5:0] color,
    output wire [8:0] cycle, scanline,
    output wire pixel_ce,
    output wire [15:0] sample
);
    reg [18:0] count, length;
    reg [1:0] last_side;
    wire held = reset || !running;
    assign load_ready = !reset && !running && length != 0;
    wire accept = load_valid && load_ready;
    always @(posedge clk) begin
        if (reset) begin
            running <= 0;
            count <= 0;
            last_side <= sides[1:0] - 2'd1;
            case (sides)
                1: length <= 65500;
                2: length <= 131000;
                4: length <= 262000;
                default: length <= 0;
            endcase
        end else if (accept) begin
            count <= count + 1'b1;
            if (count == length + 19'd8191) running <= 1;
        end
    end

    wire [24:0] a;
    wire [21:0] p;
    wire rd, wr, pr, pw;
    wire [7:0] d, pd;
    // Keep address bit 15 outside the RAM primitives (7-series cascade DRC).
    (* ram_style="block" *) reg [7:0] bios [0:8191];
    (* ram_style="block" *) reg [7:0] wram [0:32767];
    (* ram_style="block" *) reg [7:0] chr [0:8191];
    reg [7:0] ram [0:2047], vram [0:2047];
    reg [7:0] bios_q, wram_q, ram_q, chr_q, vram_q;
    wire [7:0] disk_banks[0:7];
    reg [2:0] bank_q;
    wire [7:0] disk_q = disk_banks[bank_q];
    reg [2:0] sel;
    reg ciram;
    wire disk_hit = a[24:18] == 7'h0f && a[17:0] >= 16 && a[17:0] < length + 19'd16;
    wire disk_load = accept && count >= 8192;
    wire disk_write = !held && !paused && wr && disk_hit;
    wire snap = !held && pause && paused && snapshot_rd && snapshot_offset < length;
    // MapperFDS includes the 16-byte container prefix in every romoffset.
    wire [17:0] disk_addr = disk_load ? count[17:0] - 18'd8192 + 18'd16 :
                             snap ? snapshot_offset + 18'd16 : a[17:0];
    wire disk_read = snap || (!held && !paused && rd && disk_hit);
    for (genvar bank=0;bank<8;bank=bank+1) begin: media
        wire selected = disk_addr[17:15] == bank;
        fds_disk_bank storage(.clk, .index(disk_addr[14:0]),
            .wr(selected && (disk_load || disk_write)), .rd(selected && disk_read),
            .din(disk_load ? load_data : d), .dout(disk_banks[bank]));
    end
    always @(posedge clk) begin
        if (disk_read) bank_q <= disk_addr[17:15];
        snapshot_valid <= snap;
        if (reset) dirty <= 0;
        else if (disk_write) dirty <= 1;
        else if (pause && paused && saved) dirty <= 0;
    end
    assign snapshot_data = disk_q;

    // Cold load clears all volatile memories in parallel with the stream.
    wire init = accept && count < 32768;
    always @(posedge clk) begin
        if (accept && count < 8192) bios[count[12:0]] <= load_data;
        if (init || (!held && wr && a[24:15] == 10'h041))
            wram[init ? count[14:0] : a[14:0]] <= init ? 8'h00 : d;
        if ((init && count < 2048) || (!held && wr && a[24:11] == 14'h700))
            ram[init ? count[10:0] : a[10:0]] <= init ? 8'h00 : d;
        if (!held && rd) begin
            bios_q <= bios[a[12:0]];
            ram_q <= ram[a[10:0]];
            wram_q <= wram[a[14:0]];
            if (a < 8192) sel <= 0;
            else if (a[24:15] == 10'h041) sel <= 1; // $208000-$20ffff
            else if (a[24:11] == 14'h700) sel <= 2;
            else if (disk_hit) sel <= 3;
            else sel <= 4;
        end
        if ((init && count < 8192) || (!held && pw && p[21:13] == 9'h100))
            chr[init ? count[12:0] : p[12:0]] <= init ? 8'h00 : pd;
        if ((init && count < 2048) || (!held && pw && p[21:11] == 11'h740))
            vram[init ? count[10:0] : p[10:0]] <= init ? 8'h00 : pd;
        if (!held && pr) begin
            ciram <= p[21:11] == 11'h740;
            chr_q <= chr[p[12:0]];
            vram_q <= vram[p[10:0]];
        end
    end
    wire [7:0] q = sel == 0 ? bios_q : sel == 1 ? wram_q :
                   sel == 2 ? ram_q : sel == 3 ? disk_q : 8'hff;
    wire [2:0] strobe;
    wire [1:0] joy_clk;
    wire serial;
    nes_joypad pad(.clk(clk), .reset(held), .strobe(strobe[0]),
                   .joy_clock(joy_clk[0]), .buttons(buttons), .serial(serial));
    NES nes (
        .clk(clk), .reset_nes(held), .cold_reset(held), .ppu_rst_behavior(1'b0),
        .pausecore(pause), .corepaused(paused), .debug_dots(1'b0),
        .sys_type(2'b00), .vs_dip_switches(8'd0), .mapper_flags(64'h1c008014),
        .gg(1'b0), .gg_code(129'd0), .gg_reset(1'b0),
        .audio_channels(5'h1f), .int_audio(1'b1), .ext_audio(1'b1), .sample,
        .ex_sprites(1'b0), .mask(2'b0), .dejitter_timing(1'b1),
        .color, .cycle, .scanline, .pixel_ce,
        .joypad_out(strobe), .joypad_clock(joy_clk), .joypad1_data({4'd0,serial}),
        .joypad2_data(5'd0), .fds_busy(held || paused), .fds_eject(next_side && running && !paused),
        .fds_auto_eject(1'b0), .max_diskside(last_side), .diskside(side), .fds_fast(FAST),
        .cpumem_addr(a), .cpumem_read(rd), .cpumem_write(wr), .cpumem_dout(d), .cpumem_din(q),
        .ppumem_addr(p), .ppumem_read(pr), .ppumem_write(pw), .ppumem_dout(pd),
        .ppumem_din(ciram ? vram_q : chr_q), .prg_mask(21'h3ff), .chr_mask(20'h3ff),
        .bram_din(8'd0), .increaseSSHeaderCount(1'b0), .save_state(1'b0), .load_state(1'b0),
        .savestate_number(2'b0), .Savestate_SDRAMReadData(8'd0), .SaveStateExt_Dout(64'd0),
        .SAVE_out_Dout(64'd0), .SAVE_out_done(1'b0)
    );
endmodule

(* keep_hierarchy="yes" *)
module fds_disk_bank(input wire clk,wr,rd,input wire [14:0] index,
                     input wire [7:0] din,output reg [7:0] dout);
    (* ram_style="block", cascade_height=1 *) reg [7:0] bytes[0:32767];
    always @(posedge clk) begin
        if(wr) bytes[index] <= din;
        if(rd) dout <= bytes[index];
    end
endmodule
