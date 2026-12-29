`ifndef TV80S
`define TV80S
`endif
`ifndef COLMIX
`define COLMIX jtngpc_colmix
`endif
`ifndef NGPC
`define NGPC
`endif
// AX7020 synthesis binding. All JTNGP instances use the same clock, one
// synchronous read cycle, local write-through and opposite-port old data.
module jtframe_dual_ram #(
    parameter DW=8,AW=10,SIMFILE="",SIMHEXFILE="",SIMFILE_BYTE=0,SIMFILE_DW=8,
    SYNFILE="",ASCII_BIN=0,DUMPFILE="",LATCH0_IN=0,LATCH0_OUT=0,LATCH1_IN=0,LATCH1_OUT=0
)(
    input wire clk0,clk1,
    input wire [DW-1:0] data0,data1,
    input wire [AW-1:0] addr0,addr1,
    input wire we0,we1,
    output wire [DW-1:0] q0,q1
);
    initial if(LATCH0_IN || LATCH0_OUT || LATCH1_IN || LATCH1_OUT || SYNFILE!="")
        $fatal(1,"Unexpected NGP RAM latency or initializer");
    sms_dpram #(.widthad_a(AW),.width_a(DW),.mixed_port_rdwr("OLD_DATA")) ram(
        .clock_a(clk0),.clock_b(clk1),.address_a(addr0),.address_b(addr1),
        .data_a(data0),.data_b(data1),.wren_a(we0),.wren_b(we1),.q_a(q0),.q_b(q1));
endmodule
