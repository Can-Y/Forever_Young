// SPDX-License-Identifier: GPL-2.0-only
// First-word fall-through queues in R5c use depth-1 entries and registered flags.
// In a collision, the read must sample the previous RAM word.
`timescale 1ns/1ps
`default_nettype none
module psx_field_fifo #(
    parameter AW=9, WIDTH=32, NEAR_FULL=16, NEAR_EMPTY=0
)(
    input wire clk,reset, input wire [WIDTH-1:0] din,
    input wire wr, output reg full,nearfull,output reg [WIDTH-1:0] dout,
    input wire rd,output reg empty,nearempty
);
    localparam DEPTH=1<<AW;
    (* ram_style="block" *) reg [WIDTH-1:0] mem [0:DEPTH-1];
    reg [AW-1:0] rp,wp,count;
    wire push=wr && !(&count);
    wire pop=rd && (|count);
    wire [AW-1:0] next_rp=rp+pop;
    wire [AW-1:0] next_count=count+push-pop;
    integer i;
    initial begin
        for(i=0;i<DEPTH;i=i+1) mem[i]=0;
        rp=0;wp=0;count=0;full=0;nearfull=0;empty=1;nearempty=0;dout=0;
    end
    always @(posedge clk) begin
        if(!reset && push) mem[wp]<=din;
        if(!reset) dout<=mem[next_rp];
    end
    always @(posedge clk) begin
        if(reset) begin
            rp<=0;wp<=0;count<=0;full<=0;empty<=1;
        end else begin
            wp<=wp+push;rp<=next_rp;count<=next_count;
            nearfull<=count>=NEAR_FULL;
            nearempty<=count<NEAR_EMPTY;
            empty<=!(|next_count)||!(|count)||(count==1&&rd);
            full<=(&next_count)||(&count);
        end
    end
endmodule
`default_nettype wire
