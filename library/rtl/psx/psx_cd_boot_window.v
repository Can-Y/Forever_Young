// SPDX-License-Identifier: GPL-2.0-only
// Scope rendering compatibility to the initial CD system-area read.
// Project CD host addresses are absolute sectors: 150 is data sector 0.
// The first sector outside the 16-sector system area retires the gate.
// Only the external core reset may arm it. GP1 resets and disc swaps cannot.
module psx_cd_boot_window(
    input wire clk1x, input wire reset,
    input wire has_cd, input wire fast_boot, input wire load_exe, input wire load_state,
    input wire request, input wire acknowledge, input wire word_valid, input wire [31:0] sector,
    output wire active
);
    localparam [1:0] WAIT_CD=0, RECEIVE=1, SYSTEM_AREA=2, RETIRED=3;
    reg [10:0] words;
    reg [1:0] state;
    wire system_sector = (sector >= 32'd150) && (sector < 32'd166);
    always @(posedge clk1x) begin
        if (reset) begin
            state <= WAIT_CD;
            words <= 0;
        end else if (!has_cd || fast_boot || load_exe || load_state ||
                     (request && !system_sector)) begin
            state <= RETIRED;
        end else case (state)
            WAIT_CD: if (request && acknowledge) begin
                // ACK accepts the header. The sector arrives in 294 groups
                // of four halfwords, with arbitrary gaps between groups.
                state <= RECEIVE;
                words <= 0;
            end
            RECEIVE: begin
                if (!acknowledge)
                    state <= (words == 1176) ? SYSTEM_AREA : RETIRED;
                else if (word_valid) begin
                    if (words == 1176) state <= RETIRED;
                    else words <= words + 1'b1;
                end
            end
            SYSTEM_AREA: state <= SYSTEM_AREA;
            default: state <= RETIRED;
        endcase
    end
    assign active = (state == SYSTEM_AREA);
endmodule
