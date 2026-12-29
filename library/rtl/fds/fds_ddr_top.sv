// SPDX-License-Identifier: GPL-3.0-or-later
// Single clock. Attach a dual-channel AXI GPIO in this clock domain and a
// 32-bit AXI4 master to the PS HP interconnect (clock/width conversion there).
module fds_ddr_top #(
    parameter FAST=1'b0,
    parameter [31:0] BASE=32'h0a000000
)(
    input wire clk, reset,
    input wire [31:0] ctl,
    output wire [31:0] status,
    output wire [5:0] color,
    output wire [8:0] cycle, scanline,
    output wire pixel_ce,
    output wire [15:0] sample,
    output wire [31:0] m_axi_araddr, m_axi_awaddr, m_axi_wdata,
    output wire [7:0] m_axi_arlen, m_axi_awlen,
    output wire [2:0] m_axi_arsize, m_axi_awsize, m_axi_arprot, m_axi_awprot,
    output wire [1:0] m_axi_arburst, m_axi_awburst,
    output wire [3:0] m_axi_wstrb, m_axi_arcache, m_axi_awcache,
    output wire m_axi_arvalid, m_axi_rready, m_axi_awvalid, m_axi_wvalid,
                m_axi_wlast, m_axi_bready, m_axi_arlock, m_axi_awlock,
    input wire m_axi_arready, m_axi_rvalid, m_axi_rlast, m_axi_awready,
               m_axi_wready, m_axi_bvalid,
    input wire [1:0] m_axi_rresp, m_axi_bresp,
    input wire [31:0] m_axi_rdata
);
    // One aligned four-byte beat at a time, no speculative reads or padding.
    typedef enum logic [3:0] {IDLE, COLD, AR, READ_DATA, DRAIN, FEED, WAIT_PAUSE,
        FETCH, PACK, SEND, RESPONSE, COMMIT, RESUME, STOP} state_t;
    state_t state;
    reg ack, fault, captured, mounted, pause, aw_done, w_done;
    reg [2:0] sides;
    reg [4:0] delay_count;
    reg [18:0] length, pos;
    reg [31:0] word_data;
    wire [1:0] side;
    wire [7:0] snapshot_data;
    wire load_ready, paused, dirty, running, snapshot_valid;
    wire busy = state != IDLE;
    wire core_reset = reset || !mounted || state == COLD;
    assign status = {ack,15'h4644,3'b0,sides,side,2'b0,captured,fault,paused && mounted,dirty,running && mounted,busy};

    fds_core #(.FAST(FAST)) core (
        .clk, .reset(core_reset), .sides, .load_valid(state == FEED),
        .load_data(word_data[7:0]), .load_ready, .running, .pause, .paused,
        .saved(state == COMMIT), .dirty, .snapshot_rd(state == FETCH),
        .snapshot_offset(pos[17:0]), .snapshot_valid, .snapshot_data,
        .next_side(ctl[16]), .buttons(ctl[15:8]), .side,
        .color, .cycle, .scanline, .pixel_ce, .sample
    );

    assign m_axi_araddr = BASE + {13'b0,pos[18:2],2'b0};
    assign m_axi_awaddr = BASE + 32'd8192 + {13'b0,pos[18:2],2'b0};
    assign m_axi_arvalid = state == AR;
    assign m_axi_rready = state == READ_DATA || state == DRAIN;
    assign m_axi_awvalid = state == SEND && !aw_done;
    assign m_axi_wvalid = state == SEND && !w_done;
    assign m_axi_wdata = word_data;
    assign m_axi_bready = state == RESPONSE;
    assign {m_axi_arlen,m_axi_awlen} = 0;
    assign {m_axi_arsize,m_axi_awsize} = {3'd2,3'd2};
    assign {m_axi_arburst,m_axi_awburst} = {2'b01,2'b01};
    assign {m_axi_awprot,m_axi_arprot,m_axi_arcache,m_axi_awcache,m_axi_arlock,m_axi_awlock} = 0;
    assign m_axi_wstrb = 4'hf;
    assign m_axi_wlast = 1'b1;

    // Only reset with the interconnect drained. No software abort of a live AXI beat.
    always @(posedge clk) begin
        if (reset) begin
            state<=IDLE;
            ack<=0; fault<=0; captured<=0; mounted<=0; pause<=0;
            aw_done<=0; w_done<=0; sides<=0; length<=0; pos<=0;
            delay_count<=0; word_data<=0;
        end else case(state)
            IDLE: if (ctl[31] != ack) begin
                ack<=ctl[31];
                fault<=0;
                case(ctl[2:0])
                    1: if (!mounted && (ctl[6:4]==1 || ctl[6:4]==2 || ctl[6:4]==4)) begin
                        sides<=ctl[6:4];
                        length<=ctl[6:4]==1 ? 19'd65500 : ctl[6:4]==2 ? 19'd131000 : 19'd262000;
                        mounted<=1; pause<=0; captured<=0;
                        pos<=0; delay_count<=23; state<=COLD;
                    end else fault<=1;
                    2: if (running && dirty) begin
                        pause<=1; captured<=0; pos<=0; state<=WAIT_PAUSE;
                    end else fault<=1;
                    3: if (captured && pause && paused) state<=COMMIT;
                       else fault<=1;
                    4: if (pause && paused) begin
                        captured<=0; pause<=0; state<=RESUME;
                    end else fault<=1;
                    5: if (running && !dirty) begin
                        pause<=1; state<=STOP;
                    end else fault<=1;
                    default: fault<=1;
                endcase
            end
            COLD: if (delay_count==0) state<=AR;
                  else delay_count<=delay_count-1'b1;
            AR: if (m_axi_arready) state<=READ_DATA;
            READ_DATA: if (m_axi_rvalid) begin
                if (m_axi_rresp!=0 || !m_axi_rlast) begin
                    fault<=1; mounted<=0;
                    state<=m_axi_rlast ? IDLE : DRAIN;
                end else begin
                    word_data<=m_axi_rdata;
                    state<=FEED;
                end
            end
            DRAIN: if (m_axi_rvalid && m_axi_rlast) state<=IDLE;
            FEED: if (load_ready) begin
                word_data<=word_data>>8;
                pos<=pos+1'b1;
                if (pos==length+19'd8191) state<=IDLE;
                else if (&pos[1:0]) state<=AR;
            end
            WAIT_PAUSE: if (paused) state<=FETCH;
            FETCH: state<=PACK;
            PACK: if (snapshot_valid) begin
                word_data<={snapshot_data,word_data[31:8]};
                if (&pos[1:0]) begin
                    aw_done<=0; w_done<=0; state<=SEND;
                end else begin
                    pos<=pos+1'b1; state<=FETCH;
                end
            end else begin
                fault<=1; state<=IDLE;
            end
            SEND: begin
                if (m_axi_awready) aw_done<=1;
                if (m_axi_wready) w_done<=1;
                if ((aw_done || m_axi_awready) && (w_done || m_axi_wready))
                    state<=RESPONSE;
            end
            RESPONSE: if (m_axi_bvalid) begin
                if (m_axi_bresp!=0) begin
                    fault<=1; state<=IDLE; // retain dirty + pause for retry
                end else if (pos==length-1'b1) begin
                    captured<=1; state<=IDLE;
                end else begin
                    pos<=pos+1'b1; state<=FETCH;
                end
            end
            COMMIT: begin
                captured<=0; pause<=0; state<=RESUME;
            end
            RESUME: if (!paused) state<=IDLE;
            STOP: if (paused) begin
                // A last write may have arrived while waiting for vblank.
                pause<=0;
                if (dirty) begin fault<=1; state<=RESUME; end
                else begin mounted<=0; captured<=0; sides<=0; state<=IDLE; end
            end
            default: begin fault<=1; state<=IDLE; end
        endcase
    end
endmodule
