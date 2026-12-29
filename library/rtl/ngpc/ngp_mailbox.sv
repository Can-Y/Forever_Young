`ifndef TV80S
`define TV80S
`endif
`ifndef COLMIX
`define COLMIX jtngpc_colmix
`endif
`ifndef NGPC
`define NGPC
`endif
// Core side of TV11 dfx_async_mailbox. One request and response at a time.
module ngp_mailbox(
    input wire clk, reset, cmd_valid, output wire cmd_ready,
    input wire [15:0] cmd_seq, input wire [7:0] cmd_opcode,
    input wire [31:0] cmd_addr,cmd_data, input wire [3:0] cmd_strb,
    output reg rsp_valid, input wire rsp_ready, output reg [15:0] rsp_seq,
    output reg [7:0] rsp_code, output reg [31:0] rsp_data,
    input wire running, idle, fault, video_fault, fatal_fault,
    input wire [63:0] dirty,
    output reg [31:0] cart_bytes,pad,
    output reg launch, hold_reset,saved,
    output wire freeze
);
    localparam [31:0] BASE=32'h08000000;
    reg configured,clean,paused,waiting,stopping;
    reg [2:0] errors;
    wire [2:0] failed=errors|{fatal_fault,video_fault,fault};
    wire ok_size=cmd_data==32'h90000 || cmd_data==32'h110000 ||
                 cmd_data==32'h210000 || cmd_data==32'h410000;
    assign cmd_ready=!reset && !rsp_valid && !waiting;
    // Block the *next* CPU tick when both Flash state machines are quiet.
    assign freeze=paused || (waiting && idle) || |failed;
    always @(posedge clk) begin
        if(reset) begin
            configured<=0; clean<=0; paused<=0; waiting<=0; stopping<=0;
            hold_reset<=1; launch<=0; saved<=0; pad<=0; cart_bytes<=0;
            rsp_valid<=0; rsp_seq<=0; rsp_code<=0; rsp_data<=0; errors<=0;
        end else begin
            launch<=0; saved<=0; errors<=failed;
            if(rsp_ready && rsp_valid) rsp_valid<=0;
            if(waiting && (idle || |failed)) begin
                waiting<=0; rsp_valid<=1;
                if((|failed) || (stopping && |dirty)) rsp_code<=1;
                else if(stopping) begin
                    hold_reset<=1; configured<=0; clean<=0; paused<=0; pad<=0;
                end else paused<=1;
            end
            if(cmd_ready && cmd_valid) begin
                rsp_valid<=1; rsp_code<=0; rsp_seq<=cmd_seq; rsp_data<=0;
                if(cmd_opcode==1)
                    rsp_data<={23'd0,|dirty,paused,failed,clean,running,configured,hold_reset};
                else if(|failed || cmd_strb!=15) rsp_code<=1;
                else case(cmd_opcode)
                    2: if(hold_reset) begin configured<=0; clean<=0; pad<=0; end
                       else if(|dirty) rsp_code<=1;
                       else begin waiting<=1; stopping<=1; rsp_valid<=0; end
                    3: begin
                        clean<=0;
                        if(hold_reset && cmd_addr==BASE && ok_size) begin
                            configured<=1; cart_bytes<=cmd_data-65536;
                        end else begin configured<=0; rsp_code<=1; end
                    end
                    4: if(hold_reset && configured) clean<=1; else rsp_code<=1;
                    5: if(hold_reset && configured && clean) begin
                           hold_reset<=0; launch<=1;
                       end else rsp_code<=1;
                    6: if(running && !paused) begin
                           waiting<=1; stopping<=0; rsp_valid<=0;
                       end else rsp_code<=1;
                    7: if(paused) paused<=0; else rsp_code<=1;
                    8: if(paused && idle) saved<=1; else rsp_code<=1;
                    16: pad<=cmd_data;
                    32: rsp_data<=dirty[31:0];
                    33: rsp_data<=dirty[63:32];
                    default: rsp_code<=2;
                endcase
            end
        end
    end
endmodule
