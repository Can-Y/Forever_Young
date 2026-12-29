// SPDX-License-Identifier: GPL-2.0-only
// Observer only. No dependency from the metadata path back to AXIS,
// capture/retirement, frame_ack, fault handling or abort.
// This variant requires a direct connection to the PSX capture gate.
// The PS must read the completed frame before arming a new capture.
`default_nettype none
module psx_capture_size (
    input wire core_clk, core_reset, halt,
    input wire [31:0] video_size,
    input wire commit_push,
    input wire video_clk, video_reset, video_abort,
    input wire data_valid, data_sof, data_ready,
    input wire commit_valid, commit_ready,
    output reg [31:0] captured_size
);
    reg [31:0] staged;
    reg wait_marker, delivered;
    (* ASYNC_REG="TRUE" *) reg [1:0] done_pipe;
    reg seen;
    // A COMMIT token has SOF=0, VALID(data)=0. IDLE, WAIT_SOF and
    // FRAME_HOLD accept discarded commits with data_ready=1. For a
    // selected frame the retire gate first drains W and B. Only then
    // can WAIT_COMMIT accept the token with data_ready=0.
    wire selected = commit_valid && commit_ready &&
                    !data_valid && !data_sof && !data_ready;
    always @(posedge video_clk or posedge video_reset) begin
        if (video_reset) begin
            wait_marker <= 1'b0;
            delivered <= 1'b0;
        end else if (video_abort) begin
            wait_marker <= 1'b0;
        end else if (selected) begin
            wait_marker <= 1'b1;
        end else if (wait_marker && data_ready) begin
            // END_MARKER blocks input until the downstream SOF handshake.
            // The first unblocked cycle indicates FRAME_HOLD.
            wait_marker <= 1'b0;
            delivered <= !delivered;
        end
    end
    // Until the marker is accepted the common, ordered depth-16 FIFO
    // cannot carry the 307200 DATA beats needed for another COMMIT.
    // The return synchronizer needs only three core edges. No bus crosses.
    always @(posedge core_clk or posedge core_reset) begin
        if (core_reset) begin
            done_pipe <= 2'b00;
            seen <= 1'b0;
            staged <= 32'd0;
            captured_size <= 32'd0;
        end else begin
            done_pipe <= {done_pipe[0], delivered};
            seen <= done_pipe[1];
            if (halt) begin
                staged <= 32'd0;
                captured_size <= 32'd0;
            end else begin
                if (commit_push) staged <= video_size;
                if (done_pipe[1] != seen) captured_size <= staged;
            end
        end
    end
endmodule
`default_nettype wire
