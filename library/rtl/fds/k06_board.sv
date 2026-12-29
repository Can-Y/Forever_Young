// SPDX-License-Identifier: GPL-3.0-or-later
// Sample a held control/status bus using a complete XPM handshake in each direction.
module k06_bridge(input wire src,dst,input wire [31:0] value,output reg [31:0] result=0);
    reg [31:0] latched=0;
    reg send=0;
    wire ack, valid;
    wire [31:0] received;
    always @(posedge src) begin
        if (ack) send<=0;
        // A pre-reset sample can contain X in RTL simulation. A subsequent
        // defined word must replace it. Both comparisons are equal for bits.
`ifdef SYNTHESIS
        else if (!send && value!=latched) begin latched<=value;send<=1;end
`else
        else if (!send && value!==latched) begin latched<=value;send<=1;end
`endif
    end
    xpm_cdc_handshake #(.WIDTH(32),.DEST_EXT_HSK(0),.DEST_SYNC_FF(3),.SRC_SYNC_FF(3),
        .INIT_SYNC_FF(1)) cross_word(.src_clk(src),.dest_clk(dst),.src_in(latched),
        .src_send(send),.src_rcv(ack),.dest_req(valid),.dest_out(received),.dest_ack(1'b0));
    always @(posedge dst) if(valid) result<=received;
endmodule

module k06_board(
    input wire ctrl_clk,ctrl_reset,core_clk,core_reset,
    input wire [31:0] cart_ctl,output wire [31:0] cart_status,
    input wire [8:0] joystick_state,
    output wire [15:0] v9left,v9right,
    output wire [23:0] m_axis_tdata,
    output wire m_axis_tvalid,m_axis_tlast,m_axis_tuser,input wire m_axis_tready,
    output wire [31:0] araddr,awaddr,
    output wire arvalid,rready,awvalid,wvalid,bready,wlast,
    output wire [63:0] wdata,output wire [7:0] wstrb,
    input wire arready,rvalid,rlast,awready,wready,bvalid,
    input wire [1:0] rresp,bresp,input wire [63:0] rdata
);
    wire [31:0] ctl,status,ra,wa,wd;
    wire [3:0] strb;
    wire [15:0] sample;
    wire [5:0] color;
    wire [8:0] cycle,scanline;
    wire pixel_ce,fault;
    wire cap=ctl[28] && status[1];
    k06_bridge cmd(ctrl_clk,core_clk,ctrl_reset ? 32'd0 : cart_ctl,ctl);
    k06_bridge rsp(core_clk,ctrl_clk,{status[31:8],fault,cap,status[5:0]},cart_status);
    wire [7:0] pad;
    xpm_cdc_array_single #(.WIDTH(8),.DEST_SYNC_FF(3),.SRC_INPUT_REG(1),.INIT_SYNC_FF(1)) buttons(
        .src_clk(ctrl_clk),.src_in(joystick_state[7:0]),.dest_clk(core_clk),.dest_out(pad));
    // HP1 is clocked directly at the NES rate. All accesses are aligned,
    // full-width single AXI3 beats. The lane stays fixed to the response.
    assign araddr={ra[31:3],3'b0};
    assign awaddr={wa[31:3],3'b0};
    assign wstrb=wa[2] ? {strb,4'd0} : {4'd0,strb};
    assign wdata={wd,wd};
    fds_ddr_top fds(.clk(core_clk),.reset(core_reset),
        .ctl({ctl[31:16],pad|ctl[15:8],ctl[7:0]}),.status,
        .color,.cycle,.scanline,.pixel_ce,.sample,
        .m_axi_araddr(ra),.m_axi_arvalid(arvalid),.m_axi_arready(arready),
        .m_axi_rdata(ra[2]?rdata[63:32]:rdata[31:0]),.m_axi_rresp(rresp),
        .m_axi_rvalid(rvalid),.m_axi_rlast(rlast),.m_axi_rready(rready),
        .m_axi_awaddr(wa),.m_axi_awvalid(awvalid),.m_axi_awready(awready),
        .m_axi_wdata(wd),.m_axi_wstrb(strb),.m_axi_wlast(wlast),
        .m_axi_wvalid(wvalid),.m_axi_wready(wready),.m_axi_bvalid(bvalid),
        .m_axi_bready(bready),.m_axi_bresp(bresp));
    // Centre the DC contribution of the inverted APU and FDS combiner.
    assign v9left=status[1] && !status[3] ? sample-16'h4000 : 16'd0;
    assign v9right=v9left;
    wire [23:0] rgb;
    wire valid,ready,user_bit,last;
    nes_capture_frontend video(.clk(core_clk),.reset(core_reset),.capture_enable(cap),
        .pixel_ce,.cycle,.scanline,.color,.m_data(rgb),.m_valid(valid),.m_ready(ready),
        .m_user(user_bit),.m_last(last),.fault);
    axis_video_fifo #(.DEPTH(64)) fifo(.clk(core_clk),.reset(core_reset || !cap),
        .s_data(rgb),.s_valid(valid),.s_ready(ready),.s_user(user_bit),.s_last(last),
        .m_data(m_axis_tdata),.m_valid(m_axis_tvalid),.m_ready(m_axis_tready),
        .m_user(m_axis_tuser),.m_last(m_axis_tlast));
endmodule
