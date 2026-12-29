// AX7020 mixed-language boundary, 64 MHz. ROM1 and the AXI master shell
// remain outside this module. All inputs must already be in this domain.
module lynx_core (
    input wire clk, reset, host_hold, configured, invalidate,
    input wire [31:0] rom_base,
    input wire [23:0] rom_mask,
    input wire cfg_begin,
    input wire [7:0] cfg,
    input wire bios_wr,
    input wire [8:0] bios_wraddr,
    input wire [7:0] bios_wrdata,
    output wire loaded, run, idle, fault,
    output wire [31:0] araddr,
    output wire arvalid,
    input wire arready,
    input wire [63:0] rdata,
    input wire [1:0] rresp,
    input wire rlast, rvalid,
    output wire rready,
    input wire [31:0] buttons,
    input wire present, axis_ready,
    output wire [23:0] axis_data,
    output wire axis_valid, axis_user, axis_last,
    output wire [15:0] audio_l, audio_r,
    output reg sample_ce
);
    wire [1:0] rotation;
    wire [15:0] boot_addr;
    wire [3:0] mapctl;
    wire [7:0] boot_data, cart_data;
    wire boot_hit, sysctl_wr, sysctl0, iodat1;
    wire cart_valid, cart_bank, cart_ready, cart_done;
    wire key_a, key_b, option1, option2, key_pause;
    wire joy_up, joy_down, joy_left, joy_right;
    wire [8:0] keys = {key_pause,option2,option1,key_b,key_a,joy_up,joy_down,joy_left,joy_right};
    wire [13:0] pixel_addr;
    wire [11:0] pixel_data;
    wire pixel_we;
    wire [15:0] pcm_l, pcm_r;

    lynx_media media(.cpu_addr(boot_addr), .*);
    lynx_input pad(.*);
    // Internal probes are consumed by the mixed-language bench only.
    wire trace_req, trace_read, trace_done, trace_sleep, trace_gpu_we;
    wire [15:0] trace_addr, trace_gpu_addr;
    wire [7:0] trace_data, trace_gpu_data;
    lynx_machine machine(
        .clk(clk), .run(run), .keys(keys), .boot_addr(boot_addr), .mapctl(mapctl),
        .boot_data(boot_data), .boot_hit(boot_hit), .sysctl_wr(sysctl_wr),
        .sysctl0(sysctl0), .iodat1(iodat1), .cart_valid(cart_valid),
        .cart_bank(cart_bank), .cart_ready(cart_ready), .cart_done(cart_done),
        .cart_data(cart_data), .audio_l(pcm_l), .audio_r(pcm_r),
        .pixel_addr(pixel_addr), .pixel_data(pixel_data), .pixel_we(pixel_we),
        .trace_req(trace_req), .trace_read(trace_read), .trace_done(trace_done),
        .trace_sleep(trace_sleep), .trace_addr(trace_addr), .trace_data(trace_data),
        .trace_gpu_we(trace_gpu_we), .trace_gpu_addr(trace_gpu_addr), .trace_gpu_data(trace_gpu_data));
    lynx_video video(.reset(!run), .data(axis_data), .valid(axis_valid),
        .ready(axis_ready), .sof(axis_user), .eol(axis_last), .*);

    // Signed 16-bit live PCM. Sample at 64 MHz * 3 / 4000 = 48 kHz.
    reg [11:0] phase;
    assign audio_l = run ? pcm_l : 16'd0;
    assign audio_r = run ? pcm_r : 16'd0;
    always @(posedge clk) begin
        sample_ce <= 0;
        if (!run) phase <= 0;
        else if (phase >= 3997) begin
            phase <= phase - 12'd3997;
            sample_ce <= 1;
        end else phase <= phase + 12'd3;
    end
endmodule
