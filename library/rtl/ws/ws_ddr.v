// SPDX-License-Identifier: GPL-2.0-only
`timescale 1ns/1ps
// Single outstanding 64-bit AXI transaction. Never retract an exposed
// request on HALT; drain the response and throw away stale read data.
module ws_ddr (
    input clk, reset, run, output idle, output reg fault, output ws_step,
    input rd, wr, input [24:0] addr, input [15:0] din, input [1:0] be,
    output reg [15:0] dout, output [31:0] araddr, awaddr,
    output arvalid, output reg awvalid, wvalid, output rready, bready,
    input arready, awready, wready, rvalid, bvalid, rlast,
    input [1:0] rresp, bresp, input [63:0] rdata,
    output reg [63:0] wdata, output reg [7:0] wstrb
);
    localparam FREE=0, AR=1, R=2, AW_W=3, B=4;
    reg [2:0] state;
    reg [63:0] valid;
    reg [78:0] cache [0:63];
    reg [31:0] physical;
    reg [1:0] lane;
    wire [78:0] line = cache[addr[8:3]];
    wire hit = !addr[24] && valid[addr[8:3]] && line[78:64]==addr[23:9];
    // Match K1 power-on values before the very first synchronous reset.
    initial begin state=FREE; valid=0; fault=0; end
    assign idle = state == FREE;
    assign ws_step = idle && (!fault || !run);
    assign araddr = physical;
    assign awaddr = physical;
    assign arvalid = state == AR;
    assign rready = state == R;
    assign bready = state == B;
    always @(posedge clk) begin
        if (reset) begin
            state <= FREE; valid <= 0; fault <= 0;
            awvalid <= 0; wvalid <= 0; dout <= 0;
        end else begin
            if (!run) valid <= 0;
            case(state)
              FREE: if (!run) fault <= 0;
              else if (!fault && (rd || wr)) begin
                  physical <= {7'b0000100,addr[24:3],3'b0};
                  lane <= addr[2:1];
                  if ((rd && wr) || (addr[24] && |addr[23:19]) ||
                      (wr && (!addr[24] || !be))) fault <= 1;
                  else if (wr) begin
                      wstrb <= {6'b0,be} << {addr[2:1],1'b0};
                      wdata <= {4{din}};
                      awvalid <= 1; wvalid <= 1; state <= AW_W;
                  end else if (hit) dout <= line[16*addr[2:1]+:16];
                  else state <= AR;
              end
              AR: if (arready) state <= R;
              R: if (rvalid) begin
                  if (rresp != 0 || !rlast) fault <= 1;
                  if (rlast) begin
                      if (run && !fault && !rresp) begin
                          dout <= rdata[lane*16+:16];
                          if (!physical[24]) begin
                              cache[physical[8:3]] <= {physical[23:9],rdata};
                              valid[physical[8:3]] <= 1;
                          end
                      end
                      state <= FREE;
                  end
              end
              AW_W: begin
                  if (awready) awvalid <= 0;
                  if (wready) wvalid <= 0;
                  if ((!awvalid || awready) && (!wvalid || wready)) state <= B;
              end
              B: if (bvalid) begin
                  if (bresp != 0) fault <= 1;
                  state <= FREE;
              end
              default: fault <= 1;
            endcase
        end
    end
endmodule
