`timescale 1ns/1ps
// Static AXI4 write-channel monitor, sampled in the AXI clock domain.
// The producer must stop new transactions before idle can be used for DFX.
// AW and W may arrive independently; each B consumes one accepted AW and
// one accepted WLAST. A partial data burst is also considered outstanding.
// This monitors handshakes, not AXI protocol correctness or write data.
module dfx_write_drain(
    input wire clk, reset,
    input wire awvalid, awready, wvalid, wready, wlast, bvalid, bready,
    output wire idle, output reg fault
);
    reg [7:0] addresses, bursts;
    reg partial;
    wire aw=awvalid && awready;
    wire w=wvalid && wready;
    wire end_w=w && wlast;
    wire b=bvalid && bready;
    wire bad_b=b && ((addresses==0 && !aw) || (bursts==0 && !end_w));
    wire overflow=(aw && addresses==8'hff && !b) ||
                  (end_w && bursts==8'hff && !b);
    assign idle=!fault && addresses==0 && bursts==0 && !partial &&
                !awvalid && !wvalid && !bvalid;
    always @(posedge clk) begin
        if(reset) begin addresses<=0;bursts<=0;partial<=0;fault<=0; end
        else begin
            if(bad_b || overflow) fault<=1;
            else begin
                case ({aw,b})
                    2'b10: addresses<=addresses+1'b1;
                    2'b01: addresses<=addresses-1'b1;
                    default: addresses<=addresses;
                endcase
                case ({end_w,b})
                    2'b10: bursts<=bursts+1'b1;
                    2'b01: bursts<=bursts-1'b1;
                    default: bursts<=bursts;
                endcase
            end
            if(w) partial<=!wlast;
        end
    end
endmodule
