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
// Shared monochrome/color CPU subsystem. One completion per accepted 64-bit beat.
module ngp_main(
    input wire clk, reset, start, color,
    input wire [31:0] cart_bytes, bios_bytes,
    input wire cpu_cen, phi1_cen, rtc_cen,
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
    input wire lvbl, hirq, virq, pwr_button, cab_1p,
    input wire [6:0] joystick1,
    output wire poweron, halted,
    output wire [20:1] cpu_addr,
    output wire [15:0] cpu_dout,
    output wire [1:0] we, shd_we,
    output wire gfx_cs,
    input wire [15:0] gfx_dout, shd_dout,
    output wire snd_nmi, snd_irq, snd_rstn, snd_en,
    input wire snd_ack, main_int5,
    input wire [7:0] main_latch,
    output wire [7:0] snd_latch, snd_dacl, snd_dacr,
    input wire [6:0] ioctl_addr,
    input wire [7:0] ioctl_dout,
    input wire ioctl_wr,
    output wire [7:0] ioctl_din
);
    wire [15:0] rom_data, data0, data1;
    wire [3:0] dev_type;
    wire [1:0] cpu_cs, ready, nvram_we, ram1_we;
    wire [15:0] boot_addr;
    wire [21:0] cart_addr;
    wire [7:0] cart_strb;
    wire boot_ok, boot_err, cart_err, cart_req, cart_idle;
    // Release asynchronous reset pins from one registered source only.
    reg released=0;
    always @(posedge clk) released <= !reset && boot_ok && !fault;
    assign running = released;
    assign fault = boot_err || cart_err;
    assign idle = running && cart_idle && we==0;
    assign valid = firmware || cart_req;
    assign offset = firmware ? {6'd0,boot_addr} : cart_addr;
    assign wstrb = firmware ? 0 : cart_strb;

    ngp_boot boot(.clk(clk), .reset(reset), .start(start), .color(color),
        .cart_bytes(cart_bytes), .bios_bytes(bios_bytes), .dev_type(dev_type),
        .color_mode(color_mode), .running(boot_ok), .fault(boot_err),
        .req(firmware), .offset(boot_addr), .done(done), .error(error),
        .rdata(rdata), .rom_addr(cpu_addr[15:1]), .rom_data(rom_data));

    ngp_cart cart(.clk(clk), .reset(!boot_ok), .dev_type(dev_type),
        .cpu_addr(cpu_addr), .cpu_cs(cpu_cs), .cpu_we(we), .cpu_dout(cpu_dout),
        .data0(data0), .data1(data1), .ready(ready), .valid(cart_req),
        .offset(cart_addr), .wdata(wdata), .wstrb(cart_strb),
        .done(done), .error(error), .rdata(rdata), .fault(cart_err),
        .dirty(dirty), .saved(saved), .idle(cart_idle));

// At the first firmware standby, initialise the same five setting bytes as
// the verified battery fixture. Keep PC, vectors and cartridge untouched.
reg [2:0] setup_step;
wire setup_we = running && halted && !poweron && setup_step<7;
reg [11:0] setup_byte;
reg [7:0] setup_value;
always @* begin
    setup_value = 0;
    case(setup_step)
        0: begin setup_byte='hc14; setup_value=color_mode ? 8'hdc : 0; end
        1: setup_byte='hc15;
        2: begin setup_byte='he95; setup_value=8'h50; end
        3: begin setup_byte='he96; setup_value=8'h4e; end
        4: setup_byte='hf83;
        5: begin setup_byte='hf91; setup_value=color_mode ? 8'h10 : 0; end
        default: begin setup_byte='hf95; setup_value=color_mode ? 8'h10 : 0; end
    endcase
end
always @(posedge clk) begin
    if(!running) setup_step<=0;
    else if(setup_we) setup_step<=setup_step+1'b1;
end
wire [10:0] ram1_addr=setup_we ? setup_byte[11:1] : cpu_addr[11:1];
wire [1:0] ram1_mask=setup_we ? (setup_byte[0] ? 2'b10 : 2'b01) : (ram1_we & {2{running}});
wire [15:0] ram1_input=setup_we ? {2{setup_value}} : cpu_dout;

    reg [15:0] nvram [0:4095], ram1 [0:2047];
    reg [15:0] nvram_dout, ram1_dout;
    always @(posedge clk) begin
        nvram_dout <= nvram[cpu_addr[12:1]];
        ram1_dout <= ram1[ram1_addr];
        for (integer i=0;i<2;i=i+1) begin
            if (running && nvram_we[i]) nvram[cpu_addr[12:1]][8*i+:8] <= cpu_dout[8*i+:8];
            if (ram1_mask[i]) ram1[ram1_addr][8*i+:8] <= ram1_input[8*i+:8];
        end
    end
    jtngp_main main(.rst(!running), .clk(clk), .clk_rom(clk),
        .cpu_cen(cpu_cen), .phi1_cen(phi1_cen), .rtc_cen(rtc_cen),
        .lvbl(lvbl), .hirq(hirq), .virq(virq), .cab_1p(cab_1p),
        .pwr_button(pwr_button), .poweron(poweron), .joystick1(joystick1),
        .halted(halted), .cpu_addr(cpu_addr), .cpu_dout(cpu_dout), .we(we),
        .gfx_dout(gfx_dout), .gfx_cs(gfx_cs), .shd_we(shd_we), .shd_dout(shd_dout),
        .flash0_cs(cpu_cs[0]), .flash0_rdy(ready[0]), .flash0_dout(data0),
        .flash1_cs(cpu_cs[1]), .flash1_rdy(ready[1]), .flash1_dout(data1),
        .snd_nmi(snd_nmi), .snd_irq(snd_irq), .snd_rstn(snd_rstn), .snd_en(snd_en),
        .snd_ack(snd_ack), .main_int5(main_int5), .snd_latch(snd_latch),
        .main_latch(main_latch), .snd_dacl(snd_dacl), .snd_dacr(snd_dacr),
        .rom_data(rom_data), .nvram_we(nvram_we), .ram1_we(ram1_we),
        .nvram_dout(nvram_dout), .ram1_dout(ram1_dout), .ioctl_addr(ioctl_addr),
        .ioctl_wr(ioctl_wr), .ioctl_dout(ioctl_dout), .ioctl_din(ioctl_din),
        .debug_bus(8'd0), .st_dout());
endmodule
