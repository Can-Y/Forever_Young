// SPDX-License-Identifier: GPL-2.0-only
`timescale 1ns/1ps
// K1 WS and WSC are the same machine with separate boot stores.
module ws_top (
    input clk, reset, run, output held_drained, ready, fault,
    input cfg, color, input [23:0] rom_mask, input [7:0] rom_type, ram_type,
    input bios_valid, input [12:0] bios_addr, input [15:0] bios_data,
    input [3:0] keys_x, keys_y, input start, btn_a, btn_b,
    output advance, vertical, pixel_we, output [14:0] pixel_addr,
    output [11:0] pixel_rgb, output [15:0] audio_l, audio_r,
    output [31:0] araddr, awaddr, output arvalid, awvalid, wvalid, rready, bready,
    input arready, awready, wready, rvalid, bvalid, rlast,
    input [1:0] rresp, bresp, input [63:0] rdata,
    output [63:0] wdata, output [7:0] wstrb
);
    reg [2:0] stopped;
    reg cfg_fault, loaded, loading, model, active;
    reg [12:0] expected;
    reg [23:0] mask;
    reg [7:0] rom, ram;
    wire idle, bus_fault, step, pixel_strobe, rd, wr;
    wire [24:0] addr;
    wire [15:0] din, dout;
    wire [1:0] be;
    wire core_reset = reset || !active || cfg_fault || !run;
    wire accept_word = bios_valid && loading && held_drained && !cfg && bios_addr==expected;
    assign held_drained = !run && idle && stopped==4 && !reset;
    assign fault = bus_fault || cfg_fault;
    assign ready = loaded && !fault;
    assign advance = step && !core_reset;
    assign pixel_we = pixel_strobe && advance;

    always @(posedge clk) begin
        if (reset) begin
            stopped<=0; loaded<=0; loading<=0; active<=0; cfg_fault<=0;
            model<=0; mask<=0; rom<=0; ram<=0; expected<=0;
        end else if (!run) begin
            active<=0;
            if (bus_fault) cfg_fault<=1;
            if (!idle) stopped<=0;
            else if (stopped<4) stopped<=stopped+1'b1;
            if (cfg) begin
                loaded<=0; loading<=0; cfg_fault<=1;
                if (held_drained && !bios_valid && rom_mask>=65535 &&
                    !(rom_mask & (rom_mask+24'd1)) && ram_type<=5) begin
                    mask<=rom_mask; model<=color; rom<=rom_type; ram<=ram_type;
                    loading<=1; expected<=0; cfg_fault<=0;
                end
            end else if (bios_valid) begin
                if (!accept_word) begin
                    cfg_fault<=1; loading<=0; loaded<=0;
                end else if (expected==8190 || (!model && expected==4094)) begin
                    loaded<=1; loading<=0;
                end else expected<=expected+13'd2;
            end
        end else begin
            stopped<=0;
            if (!active) begin
                if (stopped==4 && ready && idle) active<=1;
                else cfg_fault<=1;
            end
            if (cfg || bios_valid || bus_fault) cfg_fault<=1;
        end
    end

    ws_ddr bridge(clk,reset,active && run && !cfg_fault,idle,bus_fault,step,
        rd,wr,addr,din,be,dout,araddr,awaddr,arvalid,awvalid,wvalid,rready,bready,
        arready,awready,wready,rvalid,bvalid,rlast,rresp,bresp,rdata,wdata,wstrb);

    wsu_swantop core(
        .ws_step(step),.clk(clk),.clk_ram(clk),.reset_in(core_reset),.pause_in(1'b0),
        .extram_read(rd),.extram_write(wr),.extram_be(be),.extram_addr(addr),
        .extram_datawrite(din),.extram_dataread(dout),
        .eeprom_addr(10'b0),.eeprom_din(16'b0),.eeprom_req(1'b0),.eeprom_rnw(1'b1),
        .maskaddr(mask),.romtype(rom),.ramtype(ram),.hasrtc(1'b0),
        .bios_wraddr(bios_addr),.bios_wrdata(bios_data),
        .bios_wr(accept_word && !model),.bios_wrcolor(accept_word && model),
        .vertical(vertical),.pixel_out_addr(pixel_addr),.pixel_out_data(pixel_rgb),
        .pixel_out_we(pixel_strobe),.audio_l(audio_l),.audio_r(audio_r),
        .iscolor(model),.fastforward(1'b0),.turbo(1'b0),
        .keyx1(keys_x[0]),.keyx2(keys_x[1]),.keyx3(keys_x[2]),.keyx4(keys_x[3]),
        .keyy1(keys_y[0]),.keyy2(keys_y[1]),.keyy3(keys_y[2]),.keyy4(keys_y[3]),
        .keystart(start),.keya(btn_a),.keyb(btn_b),
        .link_enabled(1'b0),.serial_rx(1'b0),.rtc_timestampnew(1'b0),
        .rtc_timestampin(32'b0),.rtc_timestampsaved(32'b0),.rtc_savedtimein(42'b0),
        .rtc_saveloaded(1'b0),.increasessheadercount(1'b0),.save_state(1'b0),
        .load_state(1'b0),.savestate_number(2'b0),.save_out_dout(64'b0),
        .save_out_done(1'b0),.rewind_on(1'b0),.rewind_active(1'b0));
endmodule
