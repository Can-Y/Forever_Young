// SPDX-License-Identifier: GPL-2.0-only
`timescale 1ns/1ps
// Core clock is nominally 36.864 MHz. EXTRAM stalls do not stop this divider.
module ws_cadence(input clk,restart,input [1:0] rate,output tick);
    reg [19:0] phase;
    wire [19:0] terminal = rate==1 ? 20'd737279 : rate==2 ? 20'd488447 : 20'd614399;
    assign tick = !restart && phase>=terminal;
    always @(posedge clk)
        if (restart || tick) phase<=0;
        else phase<=phase+1'b1;
endmodule

// Retain K1 geometry for both PS display modes. In normal mode the PS
// centers the whole 256x192 frame. In fullscreen it crops the active box.
module ws_video(
    input clk, restart, frame_tick, input [1:0] rotate, input vertical,pixel_we,
    input [14:0] pixel_addr, input [11:0] rgb,
    output [23:0] axis_data, output reg axis_valid,axis_user,axis_last,
    input axis_ready, output reg fault,dropped,repeated,missed
);
    reg [1:0] front,pending,back;
    reg [1:0] mode [0:2];
    reg available,queued,sending,active;
    reg [14:0] expected;
    reg [7:0] x,y;
    wire [1:0] direction = mode[front];
    wire portrait = direction!=1;
    wire visible = portrait ? (x>=66 && x<190) : (x>=16 && x<240 && y>=24 && y<168);
    wire fetch = sending && (!axis_valid || axis_ready);
    wire complete = pixel_we && pixel_addr==expected && expected==32255;
    wire take = frame_tick && !sending && (!axis_valid || axis_ready);

    // Tables preserve both endpoints without a runtime divider.
    reg [7:0] column [0:123];
    reg [7:0] row [0:191];
    integer i;
    initial begin
        for(i=0;i<124;i=i+1) column[i]=(i*143+61)/123;
        for(i=0;i<192;i=i+1) row[i]=(i*223+95)/191;
    end
    wire [7:0] px = column[(x>=66 && x<190) ? x-8'd66 : 8'd0];
    wire [7:0] py = row[y];
    wire [7:0] sx = !portrait ? x-8'd16 : direction==2 ? py : 8'd223-py;
    wire [7:0] sy = !portrait ? y-8'd24 : direction==2 ? 8'd143-px : px;
    wire [14:0] source = visible ? sy*15'd224+sx : 15'b0;
    wire [35:0] samples;
    genvar bank;
    generate for(bank=0;bank<3;bank=bank+1) begin: banks
        reg [11:0] ram [0:32255];
        reg [11:0] q;
        always @(posedge clk) begin
            if (pixel_we && back==bank && pixel_addr<32256) ram[pixel_addr]<=rgb;
            if (fetch && front==bank) q<=ram[source];
        end
        assign samples[12*bank+:12]=q;
    end endgenerate
    wire [11:0] c = samples[front*12+:12];
    assign axis_data = active ? {{2{c[11:8]}},{2{c[7:4]}},{2{c[3:0]}}} : 24'b0;

    always @(posedge clk) begin
        dropped<=0; repeated<=0; missed<=0;
        if (restart) begin
            front<=0; pending<=1; back<=2;
            available<=0; queued<=0; sending<=0; expected<=0;
            x<=0; y<=0; axis_valid<=0; axis_user<=0; axis_last<=0;
            active<=0; fault<=0;
        end else begin
            if (pixel_we) begin
                if (pixel_addr!=expected) fault<=1;
                else expected<=complete ? 0 : expected+1'b1;
                if (!pixel_addr) mode[back]<=rotate ? rotate : vertical ? 3 : 1;
            end
            // Never evict a stalled front bank. Newest complete frame wins
            // even if completion coincides with a display tick.
            if (complete) begin
                dropped<=queued;
                if (take) begin front<=back; back<=front; queued<=0; end
                else begin pending<=back; back<=pending; queued<=1; end
            end else if (take && queued) begin
                front<=pending; pending<=front; queued<=0;
            end
            if (take && (complete || queued || available)) begin
                sending<=1; available<=1; repeated<=!complete && !queued;
            end
            if (frame_tick && !take) missed<=1;
            if (axis_ready) axis_valid<=0;
            if (fetch) begin
                axis_valid<=1; active<=visible;
                axis_user<=x==0 && y==0;
                axis_last<=x==255;
                x<=x+1'b1;
                if (x==255) begin
                    if (y==191) begin y<=0; sending<=0; end
                    else y<=y+1'b1;
                end
            end
        end
    end
endmodule
