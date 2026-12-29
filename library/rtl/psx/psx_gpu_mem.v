// SPDX-License-Identifier: GPL-2.0-only
// GPU-only adaptations of PSX_MiSTer memory interfaces (see ../SOURCES.csv).
// Every RAM here is instantiated as write-only A, read-only B. Keep the named
// pins for port auditing. Neither opposite direction is consumed in this GPU.
`default_nettype none
module psx_dpram #(parameter addr_width=8, data_width=64) (
    input wire clock_a, clken_a, wren_a, input wire [addr_width-1:0] address_a,
    input wire [data_width-1:0] data_a, output reg [data_width-1:0] q_a,
    input wire clock_b, clken_b, wren_b, input wire [addr_width-1:0] address_b,
    input wire [data_width-1:0] data_b, output reg [data_width-1:0] q_b
);
    reg [data_width-1:0] mem [0:(1<<addr_width)-1];
    integer i;
    initial for (i=0;i<(1<<addr_width);i=i+1) mem[i]=0;
    always @(posedge clock_a) if (clken_a) begin
        if (wren_a) mem[address_a] <= data_a;
        q_a <= wren_a ? data_a : mem[address_a];
    end
    always @(posedge clock_b) if (clken_b) q_b <= mem[address_b];
endmodule

// 4:1 asymmetric memory. Bank selection is registered on the same edge
// as the RAM read. Preserve low-word-first addressing and clock enables.
module psx_dpram_dif #(parameter addr_width_a=8, data_width_a=64,
    addr_width_b=10, data_width_b=16) (
    input wire clock_a, clken_a, cs_a, wren_a, input wire [addr_width_a-1:0] address_a,
    input wire [data_width_a-1:0] data_a, output wire [data_width_a-1:0] q_a,
    input wire clock_b, clken_b, cs_b, wren_b, input wire [addr_width_b-1:0] address_b,
    input wire [data_width_b-1:0] data_b, output wire [data_width_b-1:0] q_b
);
    wire [data_width_a-1:0] row;
    reg [1:0] bank;
    psx_dpram #(.addr_width(addr_width_a),.data_width(data_width_a)) store (
        .clock_a(clock_a),.clken_a(clken_a & cs_a),.wren_a(wren_a),
        .address_a(address_a),.data_a(data_a),.q_a(q_a),
        .clock_b(clock_b),.clken_b(clken_b & cs_b),.wren_b(1'b0),
        .address_b(address_b[addr_width_b-1:2]),.data_b({data_width_a{1'b0}}),.q_b(row));
    always @(posedge clock_b) if (clken_b && cs_b) bank <= address_b[1:0];
    assign q_b=row[bank*data_width_b +: data_width_b];
endmodule

module psx_rammlab #(parameter width=10, width_byteena=1, widthad=8) (
    input wire inclock, wren, input wire [width-1:0] data,
    input wire [widthad-1:0] wraddress, rdaddress, output wire [width-1:0] q
);
    (* ram_style="distributed" *) reg [width-1:0] mem [0:(1<<widthad)-1];
    integer i;
    initial for (i=0;i<(1<<widthad);i=i+1) mem[i]=0;
    always @(posedge inclock) if (wren) mem[wraddress] <= data;
    assign q=mem[rdaddress];
endmodule

// All configured depths are powers of two. One entry is reserved.
module psx_syncfifo #(parameter size=256, datawidth=32, nearfulldistance=16) (
    input wire clk,reset,wr,rd, input wire [datawidth-1:0] din, output reg [datawidth-1:0] dout,
    output wire full,empty,output reg nearfull
);
    localparam aw = size==64 ? 6 : size==256 ? 8 : 10;
    reg [aw-1:0] wp,rp;
    reg [datawidth-1:0] mem [0:size-1];
    wire [aw-1:0] used=wp-rp;
    assign full=&used;
    assign empty=wp==rp;
    initial begin wp=0; rp=0; end
    always @(posedge clk) begin
        if (reset) begin wp<=0; rp<=0; end
        else begin
            nearfull<=used>=nearfulldistance;
            if (wr && !full) begin mem[wp]<=din; wp<=wp+1'b1; end
            if (rd && !empty) begin dout<=mem[rp]; rp<=rp+1'b1; end
        end
    end
endmodule

module psx_syncfifofallthrough #(parameter size=256, datawidth=64,
    nearfulldistance=250, nearemptydistance=0) (
    input wire clk,reset,wr,rd, input wire [datawidth-1:0] din, output reg [datawidth-1:0] dout,
    output reg full,empty,nearfull,nearempty
);
    localparam aw = size==256 ? 8 : 10;
    reg [aw-1:0] wp,rp,count;
    reg [datawidth-1:0] mem [0:size-1];
    wire push=wr && !(&count);
    wire pop=rd && (count!=0);
    wire [aw-1:0] count_next=count+push-pop;
    wire [aw-1:0] rp_next=rp+pop;
    integer i;
    initial begin
        wp=0; rp=0; count=0; dout=0; full=0; empty=1; nearfull=0; nearempty=0;
        for (i=0;i<size;i=i+1) mem[i]=0;
    end
    always @(posedge clk) begin
        if (reset) begin wp<=0; rp<=0; count<=0; full<=0; empty<=1; end
        else begin
            if (push) begin mem[wp]<=din; wp<=wp+1'b1; end
            rp<=rp_next;
            dout<=mem[rp_next];
            count<=count_next;
            full<=(&count_next) || (&count);
            empty<=count_next==0 || count==0 || (count==1 && rd);
            nearfull<=count>=nearfulldistance;
            nearempty<=count<nearemptydistance;
        end
    end
endmodule
`default_nettype wire
