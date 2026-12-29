`timescale 1ns/1ps
// All inputs are in the VDMA stream / write port clock domain. The TV11
// writer consumes SOF to close a one-shot frame. With flush-on-fsync the
// next SOF must not arrive while the final line is still being packed.
module psx_vdma_retire #(
    parameter integer WORDS = 640*480*3/8
)(
    input wire clk, reset, start, cancel,
    input wire write_beat, writes_idle,
    input wire commit_valid, output wire commit_ready,
    output wire gate_valid, input wire gate_ready
);
    localparam CW = $clog2(WORDS+1);
    reg [CW-1:0] remaining;
    reg active, released;
    // Pass dropped-frame commits when the capture gate is idle. The
    // real COMMIT stays at the head of the ordered FIFO until all data
    // has crossed W and the independent AW/W/B monitor reports idle.
    wire allow = !active || released;
    assign gate_valid = commit_valid && allow;
    assign commit_ready = gate_ready && allow;
    always @(posedge clk) begin
        if (reset || cancel) begin
            remaining <= 0;
            active <= 0;
            released <= 0;
        end else if (start) begin
            remaining <= WORDS;
            active <= 1;
            released <= 0;
        end else if (active) begin
            if (write_beat && remaining != 0) remaining <= remaining-1'b1;
            if (remaining == 0 && writes_idle) released <= 1;
            if (gate_valid && gate_ready) begin
                active <= 0;
                released <= 0;
            end
        end
    end
endmodule
