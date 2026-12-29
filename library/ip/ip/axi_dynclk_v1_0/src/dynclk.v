// Register layout compatible with AX7020's 32-bit AXI-Lite display driver.
// The existing mmcme2_drp.v performs the hardware-specific DRP transaction.
`timescale 1ns/1ps
`default_nettype none
(* keep_hierarchy = "yes" *) module tv24_axi_dynclk #(parameter C_S00_AXI_DATA_WIDTH=32, C_S00_AXI_ADDR_WIDTH=5, ADD_BUFMR=0)(
    input wire REF_CLK_I,output wire PXL_CLK_O,PXL_CLK_5X_O,LOCKED_O,
    input wire s00_axi_aclk,s00_axi_aresetn,
    input wire [4:0] s00_axi_awaddr,input wire [2:0] s00_axi_awprot,
    input wire s00_axi_awvalid,output wire s00_axi_awready,
    input wire [31:0] s00_axi_wdata,input wire [3:0] s00_axi_wstrb,
    input wire s00_axi_wvalid,output wire s00_axi_wready,
    output wire [1:0] s00_axi_bresp,output reg s00_axi_bvalid,input wire s00_axi_bready,
    input wire [4:0] s00_axi_araddr,input wire [2:0] s00_axi_arprot,
    input wire s00_axi_arvalid,output wire s00_axi_arready,
    output reg [31:0] s00_axi_rdata,output wire [1:0] s00_axi_rresp,
    output reg s00_axi_rvalid,input wire s00_axi_rready
);
    localparam RESET=3'd0,WAIT_LOCK=3'd1,WAIT_EN=3'd2,WAIT_RDY=3'd3,ENABLED=3'd4;
    reg [2:0] state;
    wire srdy,locked,mmcm_clk,fb;
    reg sen;
    reg [31:0] cfg [0:7];
    reg [2:0] index;
    reg [31:0] data;
    reg [3:0] strobe;
    reg have_addr,have_data;
    assign s00_axi_awready=s00_axi_aresetn && !have_addr && !s00_axi_bvalid;
    assign s00_axi_wready=s00_axi_aresetn && !have_data && !s00_axi_bvalid;
    assign s00_axi_arready=s00_axi_aresetn && !s00_axi_rvalid;
    assign s00_axi_bresp=2'b00;
    assign s00_axi_rresp=2'b00;
    integer i;
    always @(posedge s00_axi_aclk) begin
        if(!s00_axi_aresetn) begin
            for(i=0;i<8;i=i+1) cfg[i]<=0;
            have_addr<=0;have_data<=0;
            s00_axi_bvalid<=0;s00_axi_rvalid<=0;s00_axi_rdata<=0;
            sen<=0;state<=RESET;
        end else begin
            if(s00_axi_awready&&s00_axi_awvalid) begin
                index<=s00_axi_awaddr[4:2];have_addr<=1;
            end
            if(s00_axi_wready&&s00_axi_wvalid) begin
                data<=s00_axi_wdata;strobe<=s00_axi_wstrb;have_data<=1;
            end
            if(have_addr&&have_data) begin
                if(index!=1) for(i=0;i<4;i=i+1)
                    if(strobe[i]) cfg[index][8*i+:8]<=data[8*i+:8];
                s00_axi_bvalid<=1;have_addr<=0;have_data<=0;
            end else if(s00_axi_bready) s00_axi_bvalid<=0;
            if(s00_axi_arready&&s00_axi_arvalid) begin
                s00_axi_rdata<=s00_axi_araddr[4:2]==1 ? {31'b0,state==ENABLED}
                                                       : cfg[s00_axi_araddr[4:2]];
                s00_axi_rvalid<=1;
            end else if(s00_axi_rready) s00_axi_rvalid<=0;
            sen<=state==WAIT_EN && cfg[0][0];
            case(state)
                RESET:state<=WAIT_LOCK;
                WAIT_LOCK:if(locked)state<=WAIT_EN;
                WAIT_EN:if(cfg[0][0])state<=WAIT_RDY;
                WAIT_RDY:if(srdy)state<=ENABLED;
                ENABLED:if(!cfg[0][0])state<=WAIT_EN;
                default:state<=RESET;
            endcase
        end
    end
    mmcme2_drp #(.DIV_F(2)) Inst_mmcme2_drp (
        .SEN(sen),.SCLK(s00_axi_aclk),.RST(!s00_axi_aresetn),.SRDY(srdy),
        .S1_CLKOUT0({cfg[4][3:0],cfg[2]}),.S1_CLKFBOUT({cfg[4][19:16],cfg[3]}),
        .S1_DIVCLK(cfg[5][13:0]),.S1_LOCK({cfg[7][7:0],cfg[6]}),
        .S1_DIGITAL_FILT(cfg[7][25:16]),.REF_CLK(REF_CLK_I),
        .PXL_CLK(mmcm_clk),.CLKFBOUT_O(fb),.CLKFBOUT_I(fb),.LOCKED_O(locked)
    );
    BUFIO BUFIO_inst(.I(mmcm_clk),.O(PXL_CLK_5X_O));
    BUFR #(.BUFR_DIVIDE("5"),.SIM_DEVICE("7SERIES")) BUFR_inst(
        .I(mmcm_clk),.CE(1'b1),.CLR(~locked),.O(PXL_CLK_O));
    assign LOCKED_O=locked;
endmodule

`default_nettype wire
