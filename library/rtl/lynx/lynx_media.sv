// Single clock domain. HALT is a machine reset, not a pause.
// ROM1 configured -> cfg_begin -> 512 ordered bytes -> release HALT.
module lynx_media (
    input wire clk, reset, host_hold, configured, invalidate,
    input wire [31:0] rom_base,
    input wire [23:0] rom_mask,
    input wire cfg_begin,
    input wire [7:0] cfg,
    input wire bios_wr,
    input wire [8:0] bios_wraddr,
    input wire [7:0] bios_wrdata,
    output wire loaded, run, idle, fault,
    output wire [1:0] rotation,

    input wire [15:0] cpu_addr,
    input wire [3:0] mapctl,
    output reg boot_hit,
    output reg [7:0] boot_data,

    // A pulse for each SYSCTL1 write, with new D0 and the IODAT D1 latch.
    input wire sysctl_wr, sysctl0, iodat1,
    input wire cart_valid, cart_bank,
    output wire cart_ready,
    output reg cart_done,
    output reg [7:0] cart_data,

    // One aligned, single-beat 64-bit AXI read at a time.
    output wire [31:0] araddr,
    output wire arvalid,
    input wire arready,
    input wire [63:0] rdata,
    input wire [1:0] rresp,
    input wire rlast, rvalid,
    output wire rready
);
    reg [6:0] layout;
    reg [9:0] written;
    reg loading, load_error, read_error;
    wire [23:0] size0 = 24'h010000 << cfg[1:0];
    wire [23:0] size1 = 24'h010000 << cfg[3:2];
    // Round up to a power of two for ROM1. The extra bytes are inaccessible.
    wire [23:0] span = !cfg[4] ? size0 : ((size0 > size1 ? size0 : size1) << 1);
    wire valid_layout = !cfg[7] && cfg[6:5] != 3 && (cfg[4] || cfg[3:2] == 0)
                        && rom_base == 32'h08000000 && rom_mask == span - 1'b1;
    assign rotation = layout[6:5];
    assign fault = load_error || read_error;
    assign loaded = configured && !invalidate && !fault && written == 512;
    assign run = loaded && !host_hold && !reset;
    wire accept_cfg = host_hold && idle && configured && !invalidate &&
                      cfg_begin && !bios_wr && valid_layout;
    wire accept_byte = host_hold && idle && loading && configured && !invalidate &&
                       !cfg_begin && bios_wr && written == {1'b0,bios_wraddr};
    always @(posedge clk) begin
        if (reset || !configured || invalidate) begin
            written <= 0;
            loading <= 0;
            load_error <= 0;
            layout <= 0;
        end else if (accept_cfg) begin
            written <= 0;
            loading <= 1;
            load_error <= 0;
            layout <= cfg[6:0];
        end else if (accept_byte) begin
            written <= written + 1'b1;
            if (&bios_wraddr) loading <= 0;
        end else if (cfg_begin || bios_wr || (loading && !host_hold)) begin
            load_error <= 1;
            loading <= 0;
            written <= 0;
        end
    end

    // FFF9 is MAPCTL itself. The vector area has a separate mapping bit.
    reg [7:0] bios [0:511];
    always @(posedge clk) begin
        if (!reset && accept_byte) bios[bios_wraddr] <= bios_wrdata;
        boot_data <= bios[cpu_addr[8:0]];
        boot_hit <= run && ((cpu_addr >= 16'hfe00 && cpu_addr < 16'hfff9 && !mapctl[2])
                         || (cpu_addr >= 16'hfffa && !mapctl[3]));
    end

    reg [7:0] page;
    reg [10:0] count;
    reg strobe;
    wire [1:0] code = cart_bank ? layout[3:2] : layout[1:0];
    wire [10:0] low_mask = (11'd256 << code) - 1'b1;
    wire [19:0] bank_start = cart_bank ? (20'h10000 << layout[1:0]) : 0;
    wire [19:0] offset = bank_start + ({4'b0,page,8'b0} << code)
                         + {9'b0,(count & low_mask)};
    wire absent = cart_bank && !layout[4];
    assign cart_ready = run && idle && !sysctl_wr;
    wire take = cart_valid && cart_ready;
    always @(posedge clk) begin
        if (!run) begin
            page <= 0;
            count <= 0;
            strobe <= 0;
        end else if (sysctl_wr && idle) begin
            strobe <= sysctl0;
            if (sysctl0) count <= 0;
            if (sysctl0 && !strobe) page <= {page[6:0],iodat1};
        end else if (take && !absent && !strobe) count <= count + 1'b1;
    end

    localparam IDLE = 2'd0, ADDR = 2'd1, DATA = 2'd2;
    reg [1:0] state;
    reg [31:0] address;
    reg discard;
    assign idle = state == IDLE;
    assign arvalid = state == ADDR;
    assign araddr = {address[31:3],3'b0};
    assign rready = state == DATA;
    always @(posedge clk) begin
        cart_done <= 0;
        if (reset) begin
            state <= IDLE;
            discard <= 0;
            read_error <= 0;
            address <= 0;
            cart_data <= 0;
        end else begin
            if (accept_cfg) read_error <= 0;
            if (!run) discard <= 1;
            case (state)
                IDLE: if (take) begin
                    if (absent) begin
                        cart_data <= 0;
                        cart_done <= 1;
                    end else begin
                        address <= rom_base + {12'b0,offset};
                        discard <= 0;
                        state <= ADDR;
                    end
                end
                ADDR: if (arready) state <= DATA;
                DATA: if (rvalid) begin
                    if (rresp != 0 || !rlast) read_error <= 1;
                    if (rlast) begin
                        state <= IDLE;
                        if (run && !discard && rresp == 0) begin
                            cart_done <= 1;
                            cart_data <= rdata[address[2:0]*8 +: 8];
                        end
                    end
                end
                default: state <= IDLE;
            endcase
        end
    end
endmodule
