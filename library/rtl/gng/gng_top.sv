// GNG at 48 MHz. No derived fabric clocks.
module gng_top(
    input wire clk, reset, enable,
    input wire [31:0] rom_base, pad1, pad2, dips,
    input wire service_pressed,
    output wire [31:0] araddr, output wire arvalid, input wire arready,
    input wire [63:0] rdata, input wire [1:0] rresp,
    input wire rvalid, rlast, output wire rready,
    output wire running, read_idle, output wire [2:0] fault,
    output wire [23:0] video_data, output wire video_valid, video_sof, video_eol,
    input wire video_ready, output wire video_fault,
    output wire signed [15:0] audio_l, audio_r
);
    wire [31:0] rom_size=32'h60000;
    wire [7:0] arlen;
    wire [2:0] arsize;
    wire [1:0] arburst;
    wire [16:0] main_addr;
    wire [14:0] snd_addr, scr_addr;
    wire [15:0] obj_addr, char_data, obj_data;
    wire [12:0] char_addr;
    wire [7:0] main_data, snd_data;
    wire [31:0] scr_data;
    wire [3:0] coin, cab_1p, red, green, blue;
    wire [5:0] joystick1, joystick2;
    wire service, LVBL, LHBL, main_cs, snd_cs;
    wire main_ok, snd_ok, char_ok, scr_ok, obj_ok;
    wire signed [15:0] fm0, fm1;
    wire [9:0] psg0, psg1;
    gng_bridge mem(.*);

    reg [4:0] phase;
    reg [8:0] pal;
    always @(posedge clk) begin
        if (reset) phase<=0;
        else phase<=phase+1'b1;
        if (reset || !enable) pal<=0;
        else if (!pal[8]) pal<=pal+1'b1;
    end
    wire cen6=&phase[2:0];
    wire rst=!running;
    jtgng_game game(
        .clk(clk), .rst(rst), .clk24(1'b0), .clk96(1'b0), .rst24(rst), .rst96(rst),
        .cen6(cen6), .cen3(&phase[3:0]), .cen1p5(&phase),
        .pxl_cen(cen6), .pxl2_cen(&phase[1:0]),
        .prog_addr(pal[7:0]), .prog_we(enable && !pal[8]),
        .main_cs(main_cs), .main_addr(main_addr), .main_ok(main_ok), .main_data(main_data),
        .snd_cs(snd_cs), .snd_addr(snd_addr), .snd_ok(snd_ok), .snd_data(snd_data),
        .obj_addr(obj_addr), .obj_ok(obj_ok), .obj_data(obj_data),
        .char_addr(char_addr), .char_ok(char_ok), .char_data(char_data),
        .scr_addr(scr_addr), .scr_ok(scr_ok), .scr_data(scr_data),
        .coin(coin), .cab_1p(cab_1p), .service(service),
        .joystick1(joystick1), .joystick2(joystick2), .joystick3(6'h3f), .joystick4(6'h3f),
        .joyana_l1(16'd0),.joyana_l2(16'd0),.joyana_l3(16'd0),.joyana_l4(16'd0),
        .joyana_r1(16'd0),.joyana_r2(16'd0),.joyana_r3(16'd0),.joyana_r4(16'd0),
        .dial_x(2'd0),.dial_y(2'd0),.snd_en(6'h3f),.snd_vol(8'hff),
        .dip_fxlevel(2'd0),.dipsw(dips),.status(32'd0),.dip_test(1'b1),
        .dip_pause(1'b1),.tilt(1'b1),.debug_bus(8'd0),.gfx_en(4'hf),
        .red(red),.green(green),.blue(blue),.LHBL(LHBL),.LVBL(LVBL),
        .fm0(fm0),.fm1(fm1),.psg0(psg0),.psg1(psg1)
    );

    gng_video scaler(.clk(clk),.reset(rst),.ce(cen6),.ha(LHBL),.va(LVBL),
        .rgb({red,green,blue}),.data(video_data),.valid(video_valid),
        .sof(video_sof),.eol(video_eol),.ready(video_ready),.fault(video_fault));
    gng_audio mixer(.clk(clk),.reset(rst),.fm0(fm0),.fm1(fm1),.psg0(psg0),.psg1(psg1),
        .pcm(audio_l));
    assign audio_r=audio_l;
endmodule
