// Core-side endpoint for the TV11 async mailbox. No writable NVRAM commands.
module cps_mailbox #(
    parameter [31:0] ROM_BASE=32'h06000000,
    parameter [31:0] ROM_BYTES=32'h04000000,
    parameter HAS_QSOUND=0
)(
    input wire clk,reset,cmd_valid, output wire cmd_ready,
    input wire [15:0] cmd_seq, input wire [7:0] cmd_opcode,
    input wire [31:0] cmd_addr,cmd_data, input wire [3:0] cmd_strb,
    output reg rsp_valid, input wire rsp_ready, output reg [15:0] rsp_seq,
    output reg [7:0] rsp_code, output reg [31:0] rsp_data,
    input wire halted,running,cache_fault,video_fault,fatal_fault,
    output reg halt, output reg [23:0] words, output reg [31:0] dips,
    output reg [127:0] pads,
    input wire [31:0] fw_crc,qs_counts,
    output reg nv_we, output reg [6:0] nv_addr, output reg [7:0] nv_data
);
    reg waiting, configured, clean;
    reg [2:0] latched;
    wire [2:0] errors = latched | {fatal_fault,video_fault,cache_fault};
    wire failed = |errors;
    assign cmd_ready = !reset && !rsp_valid && !waiting;
    always @(posedge clk) begin
        if (reset) begin
            nv_we<=0; nv_addr<=0; nv_data<=0;
            latched<=0; rsp_valid<=0; waiting<=0; halt<=1; words<=0;
            configured<=0; clean<=0; pads<=0; dips<=24'hffffff;
            rsp_code<=0; rsp_data<=0; rsp_seq<=0;
        end else begin
            nv_we<=0;
            latched<=errors;
            if (rsp_valid && rsp_ready) rsp_valid<=0;
            if (waiting && halted) begin
                waiting<=0; rsp_valid<=1;
            end
            if (cmd_ready && cmd_valid) begin
                rsp_seq<=cmd_seq; rsp_code<=0; rsp_data<=0; rsp_valid<=1;
                case(cmd_opcode)
                    1: rsp_data<={25'b0,errors,clean,running,configured,halted};
                    2: begin
                        halt<=1; waiting<=1; rsp_valid<=0; pads<=0;
                        clean<=0; configured<=0;
                    end
                    3: if (halted && halt && !failed && cmd_strb==15 &&
                           cmd_addr==ROM_BASE && cmd_data>=72 && cmd_data<=ROM_BYTES &&
                           cmd_data[2:0]==0) begin
                        words<=cmd_data[26:3]; configured<=1; clean<=0;
                    end else begin
                        configured<=0; clean<=0; rsp_code<=1;
                    end
                    4: if (halted && halt && !failed && configured) clean<=1;
                       else rsp_code<=1;
                    5: if (halted && halt && !failed && clean && configured) halt<=0;
                       else rsp_code<=1;
                    9: if (halted && halt && !failed && cmd_strb==15) dips<=cmd_data;
                       else rsp_code<=1;
                    16,17,18,19: if (!failed && cmd_strb==15)
                        pads[cmd_opcode[1:0]*32+:32]<=cmd_data;
                       else rsp_code<=1;
                    32: if (HAS_QSOUND && halted && halt && !failed && cmd_strb==15 &&
                            cmd_addr<128 && cmd_data<256) begin
                        nv_we<=1; nv_addr<=cmd_addr[6:0]; nv_data<=cmd_data[7:0];
                    end else rsp_code<=1;
                    33: if (HAS_QSOUND) rsp_data<=qs_counts; else rsp_code<=2;
                    34: if (HAS_QSOUND) rsp_data<=fw_crc; else rsp_code<=2;
                    default: rsp_code<=2;
                endcase
            end
            if (failed) begin halt<=1; clean<=0; configured<=0; end
        end
    end
endmodule
