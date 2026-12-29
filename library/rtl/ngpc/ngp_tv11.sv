`ifndef TV80S
`define TV80S
`endif
`ifndef COLMIX
`define COLMIX jtngpc_colmix
`endif
`ifndef NGPC
`define NGPC
`endif
// Synchronous TV11 core-domain boundary, after dfx_async_mailbox and
// before frame-token/FIFO. The memory port needs a read/write HP path.
module ngp_tv11(
    input wire clk,reset,fatal_fault,
    input wire cmd_valid, output wire cmd_ready,
    input wire [15:0] cmd_seq,input wire [7:0] cmd_opcode,
    input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
    output wire rsp_valid,input wire rsp_ready,output wire [15:0] rsp_seq,
    output wire [7:0] rsp_code,output wire [31:0] rsp_data,
    output wire [31:0] araddr,awaddr,
    output wire arvalid,awvalid,wvalid,
    input wire arready,awready,wready,
    output wire [63:0] m_wdata,
    output wire [7:0] m_wstrb,
    input wire [63:0] m_rdata,
    input wire [1:0] rresp,bresp,
    input wire rlast,rvalid,bvalid,
    output wire rready,bready,
    output wire [7:0] arlen,awlen,
    output wire [2:0] arsize,awsize,
    output wire [1:0] arburst,awburst,
    output wire wlast,
    output wire [23:0] video_data,
    output wire video_valid,video_sof,video_eol,
    input wire video_ready,
    output wire [15:0] audio_l,audio_r,
    output wire running,fault,video_fault
);
    wire [31:0] cart_bytes,pad;
    wire hold_reset,launch,saved,freeze,idle;
    wire [63:0] dirty,wdata,rdata;
    wire [7:0] wstrb;
    wire valid,firmware,error,done;
    wire [21:0] offset;
    wire [3:0] red,green,blue;
    wire lhbl,lvbl;
    wire signed [15:0] snd_l,snd_r;
    wire core_reset=reset || hold_reset;
    ngp_mailbox control(.*);
    ngp_axi memory(.base(32'h08000000),.span(32'h00410000),.*);
    assign arlen=0;
    assign awlen=0;
    assign arsize=3;
    assign awsize=3;
    assign arburst=1;
    assign awburst=1;
    assign wlast=1;
    // 50 MHz input, one-cycle enables. Numerator/denominator in Hz.
    reg [1:0] div;
    reg [25:0] video_acc,sound_acc,rtc_acc;
    reg pixel_phase,sound_phase;
    wire pxl2=video_acc>=50000000-4056311;
    wire cen6=sound_acc>=50000000-6144000;
    wire rtc=rtc_acc>=50000000-1024;
    wire pxl=pxl2 && !pixel_phase;
    always @(posedge clk) begin
        if(core_reset) begin
            div<=0; video_acc<=0; sound_acc<=0; rtc_acc<=0;
            pixel_phase<=0; sound_phase<=0;
        end else begin
            div<=div+1'b1;
            video_acc<=video_acc+4056311-(pxl2 ? 50000000 : 0);
            sound_acc<=sound_acc+6144000-(cen6 ? 50000000 : 0);
            rtc_acc<=rtc_acc+1024-(rtc ? 50000000 : 0);
            if(pxl2) pixel_phase<=!pixel_phase;
            if(cen6) sound_phase<=!sound_phase;
        end
    end
    reg [5:0] intro;
    reg last_v;
    always @(posedge clk) begin
        last_v<=lvbl;
        if(!running) intro<=0;
        else if(lvbl && !last_v && intro<60) intro<=intro+1'b1;
    end
    ngp_core core(.clk(clk),.reset(core_reset),.start(launch),
        .cart_bytes(cart_bytes),.bios_bytes(32'd65536),
        .cpu_cen(!freeze && !div[0]),.phi1_cen(!freeze && div==0),
        .rtc_cen(rtc && !freeze),.cen6(cen6),.cen3(cen6 && !sound_phase && !freeze),
        .pxl_cen(pxl),.pxl2_cen(pxl2),.running(running),.fault(fault),.color_mode(),
        .valid(valid),.firmware(firmware),.offset(offset),.wdata(wdata),.wstrb(wstrb),
        .done(done),.error(error),.rdata(rdata),.dirty(dirty),.saved(saved),.idle(idle),
        .power_n(!pad[2]),.cab_1p(!pad[3]),.joystick1(~{pad[3],(pad[1] || intro<60),pad[0],pad[4],pad[5],pad[6],pad[7]}),
        .poweron(),.halted(),.hs(),.vs(),.lhbl(lhbl),.lvbl(lvbl),
        .red(red),.green(green),.blue(blue),.snd_l(snd_l),.snd_r(snd_r));
    ngp_axis scaler(.clk(clk),.reset(!running),.ce(pxl),.ha(lhbl),.va(lvbl),
        .rgb({red,green,blue}),.video_data(video_data),.video_valid(video_valid),
        .video_sof(video_sof),.video_eol(video_eol),.video_ready(video_ready),
        .video_fault(video_fault));
    assign audio_l=running && !freeze ? snd_l : 16'd0;
    assign audio_r=running && !freeze ? snd_r : 16'd0;
endmodule
