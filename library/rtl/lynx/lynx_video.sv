// One clock. present is a one-cycle request from the fixed-rate sink.
// Only complete, monotonically addressed 160x102 RGB444 frames are published.
module lynx_video (
    input wire clk, reset,
    input wire pixel_we,
    input wire [13:0] pixel_addr,
    input wire [11:0] pixel_data,
    input wire [1:0] rotation,
    input wire present,
    output wire [23:0] data,
    output reg valid, sof, eol,
    input wire ready
);
    reg [1:0] wr, display, pending;
    reg have_display, have_pending, sending;
    reg [13:0] expected;
    wire complete = pixel_we && pixel_addr == 16319 && expected == 16319;
    wire launch = present && !sending && (!valid || ready) &&
                  (have_pending || have_display || complete);
    // Three distinct slots 0,1,2. The third can be recycled even while
    // the reader stalls, superseding an older unpresented complete frame.
    wire [1:0] third = 2'd3 ^ wr ^ display;
    always @(posedge clk) begin
        if (reset) begin
            wr <= 0;
            display <= 1;
            pending <= 2;
            have_display <= 0;
            have_pending <= 0;
            expected <= 0;
        end else begin
            if (pixel_we) begin
                if (pixel_addr == 0) expected <= 1;
                else if (pixel_addr != expected || complete) expected <= 0;
                else expected <= expected + 1'b1;
            end
            if (launch) begin
                have_display <= 1;
                have_pending <= 0;
                if (complete) begin
                    display <= wr;
                    wr <= display;
                end else if (have_pending) display <= pending;
            end else if (complete) begin
                pending <= wr;
                have_pending <= 1;
                wr <= third;
            end
        end
    end

    // Nearest neighbour via a fractional accumulator, no per-pixel division.
    reg [1:0] orient;
    reg [7:0] x,y,u,v,frac_x,frac_y;
    wire portrait = orient != 0;
    wire inside_x = !portrait || (x >= 67 && x < 189);
    wire inside_y = portrait || (y >= 14 && y < 177);
    wire [8:0] width_px = portrait ? 122 : 256;
    wire [8:0] height_px = portrait ? 192 : 163;
    wire [8:0] next_x = {1'b0,frac_x} + (portrait ? 9'd102 : 9'd160);
    wire [8:0] next_y = {1'b0,frac_y} + (portrait ? 9'd160 : 9'd102);
    wire [7:0] sx = !portrait ? u : (orient == 1 ? 8'd159-v : v);
    wire [7:0] sy = !portrait ? v : (orient == 1 ? u : 8'd101-u);
    wire [13:0] index = inside_x && inside_y ? sy * 14'd160 + sx : 0;
    wire fetch = sending && (!valid || ready);

    reg [11:0] frame [0:49151];
    reg [11:0] rgb;
    reg blank;
    always @(posedge clk) begin
        if (!reset && pixel_we && pixel_addr < 16320)
            frame[{wr,pixel_addr}] <= pixel_data;
        if (fetch) rgb <= frame[{display,index}];
    end
    assign data = blank ? 24'd0 : {{2{rgb[11:8]}},{2{rgb[7:4]}},{2{rgb[3:0]}}};

    always @(posedge clk) begin
        if (reset) begin
            sending <= 0;
            valid <= 0;
            sof <= 0;
            eol <= 0;
            blank <= 1;
        end else begin
            if (valid && ready) valid <= 0;
            if (launch) begin
                sending <= 1;
                orient <= rotation;
                x <= 0; y <= 0;
                u <= 0; v <= 0;
                frac_x <= 0; frac_y <= 0;
            end
            if (fetch) begin
                valid <= 1;
                sof <= x == 0 && y == 0;
                eol <= x == 255;
                blank <= !inside_x || !inside_y;
                x <= x + 1'b1;
                if (x == 255) begin
                    u <= 0;
                    frac_x <= 0;
                    y <= y + 1'b1;
                    if (y == 191) sending <= 0;
                    if (inside_y) begin
                        if (next_y >= height_px) begin
                            frac_y <= next_y - height_px;
                            v <= v + 1'b1;
                        end else frac_y <= next_y[7:0];
                    end
                end else if (inside_x) begin
                    if (next_x >= width_px) begin
                        frac_x <= next_x - width_px;
                        u <= u + 1'b1;
                    end else frac_x <= next_x[7:0];
                end
            end
        end
    end
endmodule
