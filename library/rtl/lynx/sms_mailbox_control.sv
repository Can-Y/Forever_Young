// Same ports as the private SMS TV11 shell. No SRAM in K07. The unused
// NV link carries (begin, cfg) or (write, boot address, boot byte).
module sms_mailbox_control(
 input wire clk,reset,input wire cmd_valid,output wire cmd_ready,
 input wire [15:0] cmd_seq,input wire [7:0] cmd_opcode,
 input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output reg rsp_valid,input wire rsp_ready,output reg [15:0] rsp_seq,
 output reg [7:0] rsp_code,output reg [31:0] rsp_data,
 input wire halted,wram_ready,cache_fault,video_fault,fatal_fault,invalidate_ready,
 output reg halt_req,rom_loaded,capture_enable,invalidate,
 output reg [31:0] rom_base,output reg [23:0] rom_mask,output wire [1:0] cart_mode,
 output reg nv_valid,nv_write,output wire nv_resp_ready,nv_saved,
 output reg [14:0] nv_addr,output reg [7:0] nv_data,
 input wire nv_ready,nv_resp_valid,nv_dirty,input wire [7:0] nv_resp_data
);
    localparam IDLE=0, STOP=1, FLUSH=2, START=3, ACK=4, RESP=5;
    reg [2:0] state;
    reg [7:0] layout;
    reg [9:0] count;
    reg staged, uploading;
    wire fail = fatal_fault || video_fault || cache_fault;
    wire [7:0] cfg = cmd_data[31:24];
    wire [23:0] s0 = 24'h010000 << cfg[1:0];
    wire [23:0] s1 = 24'h010000 << cfg[3:2];
    wire [23:0] span = !cfg[4] ? s0 : ((s0>s1 ? s0 : s1)<<1);
    wire valid_set = cmd_addr==32'h08000000 && cmd_strb==15 &&
        !cfg[7] && cfg[6:5]!=3 && (cfg[4] || cfg[3:2]==0) && cmd_data[23:0]==span-1'b1;
    assign {cart_mode,nv_resp_ready,nv_saved}=0;
    assign cmd_ready = state==IDLE && !reset;
    always @(posedge clk) begin
        nv_valid<=0;
        if(reset) begin
            state<=IDLE; halt_req<=1; rom_loaded<=0; capture_enable<=0; invalidate<=0;
            staged<=0; uploading<=0; count<=0; layout<=0;
            rsp_valid<=0; rsp_seq<=0; rsp_code<=0; rsp_data<=0;
            rom_base<=0; rom_mask<=0; nv_addr<=0; nv_data<=0; nv_write<=0;
        end else begin
            case(state)
                IDLE: if(cmd_valid) begin
                    rsp_seq<=cmd_seq; rsp_code<=0; rsp_data<=0; state<=RESP;
                    case(cmd_opcode)
                        1: rsp_data<={25'b0,fatal_fault,video_fault,cache_fault,1'b0,wram_ready,rom_loaded,halted};
                        2: begin
                            halt_req<=1; capture_enable<=0; staged<=0; uploading<=0;
                            state<=STOP;
                        end
                        3: if(halted && !fail && valid_set) begin
                            rom_base<=cmd_addr; rom_mask<=cmd_data[23:0]; layout<=cfg;
                            staged<=1; uploading<=0; count<=0; rom_loaded<=0;
                        end else begin staged<=0; uploading<=0; rsp_code<=1; end
                        4: if(staged && halted && !fail) begin
                            invalidate<=1; state<=FLUSH; staged<=0;
                        end else rsp_code<=1;
                        7: if(uploading && halted && !fail && count<512 &&
                              cmd_addr=={22'b0,count} && cmd_strb==1 && cmd_data[31:8]==0) begin
                            nv_addr<={5'b0,count}; nv_data<=cmd_data[7:0]; nv_write<=1;
                            nv_valid<=1; count<=count+1'b1; state<=ACK;
                        end else begin uploading<=0; rsp_code<=1; end
                        5: if(uploading && count==512 && nv_ready && halted && !fail) begin
                            rom_loaded<=1; capture_enable<=1; halt_req<=0; uploading<=0;
                        end else rsp_code<=1;
                        8'h7e: rsp_data<=32'h524f4d31;
                        8'h7d: rsp_data<=32'h4c4e5831;
                        default: rsp_code<=2;
                    endcase
                end
                STOP: if(halted) begin rom_loaded<=0; state<=RESP; end
                FLUSH: if(!halted || fail) begin
                    invalidate<=0; rsp_code<=1; state<=RESP;
                end else if(invalidate_ready) begin
                    invalidate<=0; state<=START;
                end
                START: begin
                    nv_valid<=1; nv_write<=0; nv_data<=layout; uploading<=1; state<=ACK;
                end
                ACK: state<=RESP;
                RESP: if(!rsp_valid) begin
                    if(fail && uploading) begin rsp_code<=1; uploading<=0; end
                    rsp_valid<=1;
                end else if(rsp_ready) begin rsp_valid<=0; state<=IDLE; end
                default: begin halt_req<=1; capture_enable<=0; state<=IDLE; end
            endcase
            if(fail) begin halt_req<=1; capture_enable<=0; end
        end
    end
endmodule
