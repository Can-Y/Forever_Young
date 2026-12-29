// SPDX-License-Identifier: GPL-2.0-or-later
// TV24 translation of the TurboGrafx16_MiSTer / AX7020 K03 HuCard bus.
// See NOTICE.md for the source revision and porting notes.
`default_nettype none
module sgx_bank #(parameter WIDTH=16) (
    input wire clk,
    input wire [14:0] addr,
    input wire [WIDTH-1:0] data,
    input wire we,
    input wire clear,
    input wire [14:0] clear_addr,
    output wire [WIDTH-1:0] q
);
    // One common write port: cold reset owns the bank. No asynchronous
    // reset on BRAM data or address inputs. CPU/VDC writes are write-first.
    (* ram_style="block" *) reg [WIDTH-1:0] mem [0:32767];
    wire [14:0] wr_addr = clear ? clear_addr : addr;
    wire [WIDTH-1:0] wr_data = clear ? {WIDTH{1'b0}} : data;
    // Keep the RAM read unconditional for block RAM inference. Forward a
    // normal write outside the RAM with the same one-cycle latency.
    reg [WIDTH-1:0] ram_q, forwarded;
    reg forward;
    always @(posedge clk) begin
        if (clear || we) mem[wr_addr] <= wr_data;
        ram_q <= mem[addr];
        forward <= we && !clear;
        forwarded <= data;
    end
    assign q = forward ? forwarded : ram_q;
endmodule

module sgx_bus (
    input wire clk, reset, cold_reset, sgx,
    output reg reset_n,
    input wire [20:0] a,
    input wire [7:0] dout,
    output wire [7:0] din,
    input wire ce, pre_rd, wr_n, vce_n, vdc_n, wram_n,
    output wire vdc0_n, vdc1_n,
    input wire irq0_n, irq1_n, busy0_n, busy1_n,
    output wire irq_n, rdy, vdcnum,
    input wire [11:0] rom_sz,
    input wire [7:0] rom_do, vce_do, vdc0_do, vdc1_do,
    output wire [21:0] rom_a,
    output wire rom_rd,
    output reg rom_clken,
    input wire dot, hs_f, border0,
    input wire [1:0] grid0,
    input wire [8:0] color0, color1,
    output wire [8:0] color,
    output wire border,
    output wire [1:0] grid,
    input wire [15:0] addr0, addr1, data0, data1,
    input wire we0, we1,
    output wire [15:0] q0, q1
);
    reg [1:0] bank;
    reg [14:0] clear_addr;
    reg clear, border_d;
    reg [1:0] grid_d;
    wire vpc_n = vdc_n || !sgx || a[4:3] != 2'b01;
    wire [7:0] vpc_do, wram_do;
    wire [8:0] mixed;
    wire target;
    wire [15:0] vram0, vram1;
    wire [14:0] ram_addr = {sgx ? a[14:13] : 2'b00, a[12:0]};
    wire [2:0] page = a[19] ? {1'b0,bank} + 3'd1 : 3'd0;

    initial begin
        clear_addr = 15'd0;
        clear = 1'b0;
        reset_n = 1'b0;
    end
    always @(posedge clk) begin
        reset_n <= !reset;
        rom_clken <= ce;
        clear_addr <= clear_addr + 15'd1;
        clear <= cold_reset;
        if (reset) bank <= 2'd0;
        else if (ce && !wr_n && rom_sz == 12'h280 && a[20:2] == 19'h007fc)
            bank <= a[1:0];
        if (dot) begin
            border_d <= border0;
            grid_d <= grid0;
        end
    end

    assign rom_rd = pre_rd && !a[20];
    assign rom_a = rom_sz == 12'h020 ? {5'b0,a[16:0]} :
                   rom_sz == 12'h040 ? {4'b0,a[17:0]} :
                   rom_sz == 12'h060 ? {3'b0,a[19],a[17] & ~a[19],a[16:0]} :
                   rom_sz == 12'h080 ? {3'b0,a[18:0]} :
                   rom_sz == 12'h0c0 ? {2'b0,a[19],a[18] & ~a[19],a[17:0]} :
                   rom_sz == 12'h280 ? {page,a[18:0]} : {2'b0,a[19:0]};

    assign vdc0_n = vdc_n || (sgx && a[4:3] != 2'b00);
    assign vdc1_n = vdc_n || !sgx || a[4:3] != 2'b10;
    assign irq_n = irq0_n && (!sgx || irq1_n);
    assign rdy = busy0_n && (!sgx || busy1_n);
    assign din = !wram_n ? wram_do : !a[20] ? rom_do : !vce_n ? vce_do :
                 !vdc0_n ? vdc0_do : !vdc1_n ? vdc1_do : !vpc_n ? vpc_do : 8'hff;

    huc6202 VPC(.CLK(clk),.CLKEN(dot),.RESET_N(reset_n),.A(a[2:0]),
        .WR_N(wr_n || vpc_n || !ce),.DI(dout),.DO(vpc_do),.HS_F(hs_f),
        .VDC0_IN(color0),.VDC1_IN(color1),.VDC_OUT(mixed),.SGX(sgx),.VDCNUM(target));
    assign vdcnum = target && sgx;
    assign color = sgx ? mixed : color0;
    assign grid = sgx ? grid_d : grid0;
    assign border = sgx ? border_d : border0;

    sgx_bank #(.WIDTH(8)) RAM(.clk(clk),.addr(ram_addr),.data(dout),
        .we(ce && !wram_n && !wr_n),.clear(clear),.clear_addr(clear_addr),.q(wram_do));
    // K03 masks reads on both banks, but masks writes on VDC1 only.
    sgx_bank VRAM0(.clk(clk),.addr(addr0[14:0]),.data(data0),.we(we0),
        .clear(clear),.clear_addr(clear_addr),.q(vram0));
    sgx_bank VRAM1(.clk(clk),.addr(addr1[14:0]),.data(data1),.we(we1 && !addr1[15]),
        .clear(clear),.clear_addr(clear_addr),.q(vram1));
    assign q0 = addr0[15] ? 16'd0 : vram0;
    assign q1 = addr1[15] ? 16'd0 : vram1;
endmodule
`default_nettype wire
