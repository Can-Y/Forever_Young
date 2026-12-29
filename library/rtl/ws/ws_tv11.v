// SPDX-License-Identifier: GPL-2.0-only
`timescale 1ns/1ps
// Synchronous side of the TV24/K1 command mailbox, at the WS core clock.
module ws_tv11(
    input clk,reset,fatal_fault,cmd_valid,output cmd_ready,
    input [15:0] cmd_seq,input [7:0] cmd_opcode,
    input [31:0] cmd_addr,cmd_data,input [3:0] cmd_strb,
    output reg rsp_valid,input rsp_ready,output reg [15:0] rsp_seq,
    output reg [7:0] rsp_code,output reg [31:0] rsp_data,
    input [15:0] buttons,output abort_req,input abort_ack,geometry_fault,
    output [23:0] axis_data,output axis_valid,axis_user,axis_last,input axis_ready,
    output [15:0] audio_l,audio_r,
    output [31:0] araddr,awaddr,output arvalid,awvalid,wvalid,rready,bready,
    input arready,awready,wready,rvalid,bvalid,rlast,
    input [1:0] rresp,bresp,input [63:0] rdata,
    output [63:0] wdata,output [7:0] wstrb
);
    localparam EMPTY=0, STAGED=1, CLEAN=2, LOADING=3, ARMED=4;
    reg [2:0] state;
    reg run,waiting,check_boot,final_word,cfg,valid,model,video_error;
    reg [23:0] mask;
    reg [7:0] rom,ram_type;
    reg [12:0] offset,next_addr;
    reg [15:0] word;
    reg [1:0] rotate,rate;
    reg [31:0] drops,repeats,misses;
    wire held,ready,fault,vertical,pixel,frame_tick,malformed,drop,repeat_frame,miss;
    wire [14:0] pix_addr;
    wire [11:0] rgb;
    wire [15:0] left,right;
    wire [3:0] pad={buttons[6],buttons[5],buttons[7],buttons[4]};
    wire [3:0] keys_x=buttons[2]?4'b0:pad;
    wire [3:0] keys_y=buttons[2]?pad:buttons[12:9];
    wire stopped=held && abort_ack && !run;
    wire plain=!(|cmd_strb) && !(|cmd_addr) && !(|cmd_data);
    wire session_ok=stopped && !fatal_fault;
    assign abort_req=!run;
    assign cmd_ready=!(reset || rsp_valid || waiting || check_boot);
    assign audio_l=run ? left : 16'b0;
    assign audio_r=run ? right : 16'b0;

    wire advance;
    ws_top machine(clk,reset,run,held,ready,fault,cfg,model,mask,rom,ram_type,
        valid,offset,word,keys_x,keys_y,buttons[3],buttons[0],buttons[1],
        advance,vertical,pixel,pix_addr,rgb,left,right,
        araddr,awaddr,arvalid,awvalid,wvalid,rready,bready,
        arready,awready,wready,rvalid,bvalid,rlast,rresp,bresp,rdata,wdata,wstrb);
    ws_cadence timing(clk,reset || !run,rate,frame_tick);
    ws_video video(clk,reset || !run,frame_tick,rotate,vertical,pixel,pix_addr,rgb,
        axis_data,axis_valid,axis_user,axis_last,axis_ready,malformed,drop,repeat_frame,miss);

    always @(posedge clk) begin
        cfg<=0; valid<=0;
        if (reset) begin
            run<=0; waiting<=0; check_boot<=0; final_word<=0;
            rsp_valid<=0; rsp_seq<=0; rsp_code<=0; rsp_data<=0;
            state<=EMPTY; video_error<=0;
            model<=0; mask<=0; rom<=0; ram_type<=0;
            offset<=0; word<=0; next_addr<=0; rotate<=0; rate<=0;
            drops<=0; repeats<=0; misses<=0;
        end else begin
            if (drop) drops<=drops+1'b1;
            if (repeat_frame) repeats<=repeats+1'b1;
            if (miss) misses<=misses+1'b1;
            if (rsp_ready) rsp_valid<=0;
            if (waiting && stopped) begin
                waiting<=0; rsp_valid<=1;
            end else if (check_boot) begin
                // Validate the accepted word after the registered write.
                if (!valid && !cfg) begin
                    check_boot<=0; rsp_valid<=1;
                    if (fault || !session_ok || (final_word && !ready)) begin
                        rsp_code<=1; state<=EMPTY;
                    end else if (final_word) state<=ARMED;
                end
            end else if (cmd_valid && cmd_ready) begin
                rsp_valid<=1; rsp_seq<=cmd_seq; rsp_code<=0; rsp_data<=0;
                case(cmd_opcode)
                  8'h01: rsp_data<={24'b0,state==ARMED,fatal_fault,
                          video_error || geometry_fault || malformed,fault,2'b01,run,stopped};
                  8'h02: begin run<=0; state<=EMPTY; waiting<=1; rsp_valid<=0; end
                  8'h7e: rsp_data<=32'h524f4d31;
                  8'h7d: rsp_data<=32'h57535432;
                  8'h32: rsp_data<=drops;
                  8'h33: rsp_data<=repeats;
                  8'h34: rsp_data<=misses;
                  8'h03: begin
                      if (stopped) state<=EMPTY;
                      if (session_ok && cmd_addr==32'h08000000 && cmd_strb==15 &&
                          cmd_data[31:24]==0 && cmd_data>=65535 &&
                          !(cmd_data & (cmd_data+1'b1))) begin
                          mask<=cmd_data[23:0]; state<=STAGED;
                      end else rsp_code<=1;
                  end
                  8'h04: if (session_ok && state==STAGED && plain) state<=CLEAN;
                          else rsp_code<=1;
                  8'h30: if (session_ok && state==CLEAN && cmd_strb==15 &&
                          cmd_addr==0 && cmd_data[31:21]==0 && cmd_data[20:19]!=3 &&
                          cmd_data[15:8]<=5) begin
                      rom<=cmd_data[7:0]; ram_type<=cmd_data[15:8]; model<=cmd_data[16];
                      rotate<=cmd_data[18:17]; rate<=cmd_data[20:19];
                      next_addr<=0; cfg<=1; state<=LOADING;
                      final_word<=0; check_boot<=1; rsp_valid<=0;
                  end else rsp_code<=1;
                  8'h31: if (session_ok && state==LOADING && cmd_strb==3 &&
                          cmd_addr=={19'b0,next_addr} && !cmd_data[31:16]) begin
                      offset<=cmd_addr[12:0]; word<=cmd_data[15:0];
                      valid<=1; check_boot<=1; rsp_valid<=0;
                      if (next_addr==8190 || (!model && next_addr==4094)) final_word<=1;
                      else next_addr<=next_addr+13'd2;
                  end else begin
                      rsp_code<=1;
                      if (stopped) state<=EMPTY;
                  end
                  8'h05: if (plain && state==ARMED && session_ok && ready &&
                          !video_error && !geometry_fault) begin
                      run<=1; drops<=0; repeats<=0; misses<=0;
                  end else rsp_code<=1;
                  default: rsp_code<=2;
                endcase
            end
            if (malformed || geometry_fault) video_error<=1;
            if (fatal_fault || malformed || geometry_fault || (run && fault)) begin
                run<=0; state<=EMPTY;
            end
        end
    end
endmodule
