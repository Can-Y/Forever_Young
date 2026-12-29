// AX7020, external 5x clock, active-low reset. See LICENSE.Digilent.
`timescale 1ns/1ps
`default_nettype none
module tv24_tmds(
    input wire clk, input wire [7:0] data, input wire de,
    input wire [1:0] control, output reg [9:0] symbol
);
    function [3:0] pop8;
        input [7:0] d;
        integer k;
        begin
            pop8=0;
            for(k=0;k<8;k=k+1) pop8=pop8+d[k];
        end
    endfunction
    reg [7:0] d1;
    reg [3:0] ones1;
    reg v1,v2;
    reg [1:0] c1,c2;
    wire invert_chain=(ones1>4)||((ones1==4)&&!d1[0]);
    wire [7:0] chain;
    assign chain[0]=d1[0];
    genvar i;
    generate for(i=1;i<8;i=i+1) begin : transition
        assign chain[i]=chain[i-1]^d1[i]^invert_chain;
    end endgenerate
    reg [8:0] q;
    reg signed [4:0] imbalance;
    reg signed [4:0] running=0;
    wire flip=(running==0 || imbalance==0) ? !q[8] : (running[4]==imbalance[4]);
    wire signed [4:0] extra=(flip&&q[8])?5'sd2:(!flip&&!q[8])?-5'sd2:5'sd0;
    always @(posedge clk) begin
        d1<=data; ones1<=pop8(data); v1<=de; c1<=control;
        q<={!invert_chain,chain}; v2<=v1; c2<=c1;
        imbalance<={pop8(chain),1'b0}-5'd8;
        if(!v2) begin
            running<=0;
            case(c2)
                2'b00: symbol<=10'b1101010100;
                2'b01: symbol<=10'b0010101011;
                2'b10: symbol<=10'b0101010100;
                2'b11: symbol<=10'b1010101011;
            endcase
        end else begin
            symbol<={flip,q[8],q[7:0]^{8{flip}}};
            running<=running+(flip ? -imbalance : imbalance)+extra;
        end
    end
endmodule

module tv24_lane(
    input wire px, serial, rst, input wire [9:0] bits,
    output wire p,n
);
    wire a,b,wire_out;
    OSERDESE2 #(.DATA_RATE_OQ("DDR"), .DATA_RATE_TQ("SDR"),
        .DATA_WIDTH(10), .SERDES_MODE("SLAVE"), .TRISTATE_WIDTH(1)) slave (
        .CLK(serial),.CLKDIV(px),.OCE(1'b1),.RST(rst),
        .D1(1'b0),.D2(1'b0),.D3(bits[8]),.D4(bits[9]),
        .D5(1'b0),.D6(1'b0),.D7(1'b0),.D8(1'b0),
        .SHIFTIN1(1'b0),.SHIFTIN2(1'b0),.SHIFTOUT1(a),.SHIFTOUT2(b),
        .T1(1'b0),.T2(1'b0),.T3(1'b0),.T4(1'b0),.TBYTEIN(1'b0),.TCE(1'b0)
    );
    OSERDESE2 #(.DATA_RATE_OQ("DDR"), .DATA_RATE_TQ("SDR"),
        .DATA_WIDTH(10), .SERDES_MODE("MASTER"), .TRISTATE_WIDTH(1)) master (
        .CLK(serial),.CLKDIV(px),.OCE(1'b1),.RST(rst),.OQ(wire_out),
        .D1(bits[0]),.D2(bits[1]),.D3(bits[2]),.D4(bits[3]),
        .D5(bits[4]),.D6(bits[5]),.D7(bits[6]),.D8(bits[7]),
        .SHIFTIN1(a),.SHIFTIN2(b),
        .T1(1'b0),.T2(1'b0),.T3(1'b0),.T4(1'b0),.TBYTEIN(1'b0),.TCE(1'b0)
    );
    OBUFDS #(.IOSTANDARD("TMDS_33")) diff(.I(wire_out),.O(p),.OB(n));
endmodule

module tv24_rgb2dvi(
    output wire TMDS_Clk_p,TMDS_Clk_n,
    output wire [2:0] TMDS_Data_p,TMDS_Data_n,
    output wire oen, input wire aRst_n,
    input wire [23:0] vid_pData, input wire vid_pVDE,vid_pHSync,vid_pVSync,
    input wire PixelClk,SerialClk
);
    (* ASYNC_REG="TRUE", SHREG_EXTRACT="NO" *) reg [1:0] ready=0;
    always @(posedge PixelClk or negedge aRst_n)
        if(!aRst_n) ready<=0;
        else ready<={ready[0],1'b1};
    wire rst=~ready[1];
    assign oen=1'b1;
    tv24_lane clock_lane(PixelClk,SerialClk,rst,10'b1111100000,TMDS_Clk_p,TMDS_Clk_n);
    genvar i;
    generate for(i=0;i<3;i=i+1) begin : channel
        wire [9:0] word;
        wire [1:0] ctl=(i==0)?{vid_pVSync,vid_pHSync}:2'b00;
        tv24_tmds codec(PixelClk,vid_pData[8*i+:8],vid_pVDE,ctl,word);
        tv24_lane lane(PixelClk,SerialClk,rst,word,TMDS_Data_p[i],TMDS_Data_n[i]);
    end endgenerate
endmodule
module rgb2dvi_neo(
    output wire TMDS_Clk_p,TMDS_Clk_n,
    output wire [2:0] TMDS_Data_p,TMDS_Data_n,
    output wire oen, input wire aRst_n,
    input wire [23:0] vid_pData, input wire vid_pVDE,vid_pHSync,vid_pVSync,
    input wire PixelClk,SerialClk
);
    (* keep_hierarchy = "yes" *) tv24_rgb2dvi U0 (
        .TMDS_Clk_p(TMDS_Clk_p),
        .TMDS_Clk_n(TMDS_Clk_n),
        .TMDS_Data_p(TMDS_Data_p),
        .TMDS_Data_n(TMDS_Data_n),
        .oen(oen),
        .aRst_n(aRst_n),
        .vid_pData(vid_pData),
        .vid_pVDE(vid_pVDE),
        .vid_pHSync(vid_pHSync),
        .vid_pVSync(vid_pVSync),
        .PixelClk(PixelClk),
        .SerialClk(SerialClk)
    );
endmodule
`default_nettype wire

