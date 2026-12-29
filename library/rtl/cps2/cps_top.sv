`ifndef CPS2
`define CPS2 
`endif
`ifndef JTFRAME_MCLK
`define JTFRAME_MCLK 96000000
`endif
`ifndef JTFRAME_MEMGEN
`define JTFRAME_MEMGEN 
`endif
`ifndef JTFRAME_CLK48
`define JTFRAME_CLK48 
`endif
`ifndef JTFRAME_SDRAM96
`define JTFRAME_SDRAM96 
`endif
`ifndef JTFRAME_PXLCLK
`define JTFRAME_PXLCLK 8
`endif
`ifndef JTFRAME_COLORW
`define JTFRAME_COLORW 8
`endif
`ifndef JTFRAME_BUTTONS
`define JTFRAME_BUTTONS 6
`endif
`ifndef CPS_VRAM
`define CPS_VRAM 
`endif
`ifndef JTFRAME_VZ80
`define JTFRAME_VZ80 
`endif
`ifndef CPS1_NOOBJ
`define CPS1_NOOBJ 
`endif
`ifndef CPS_SCANWAIT
`define CPS_SCANWAIT 
`endif
`ifndef CPS15_TV11
`define CPS15_TV11 
`endif

// AX7020 core-side boundary, built once for each variant. See README for
// reset sequencing, physical window ownership and video drain requirements.
module cps_top(
`ifdef CPS15_TV11
    input wire nv_we, input wire [6:0] nv_addr, input wire [7:0] nv_data,
    output wire [31:0] fw_crc, qs_counts,
`endif
    input wire clk96, clk48, reset, enable,
    input wire [31:0] rom_base, rom_size, dips, pad1, pad2, pad3, pad4,
    input wire pause, test_mode, service,
    output wire [31:0] araddr, output wire [7:0] arlen,
    output wire [2:0] arsize, output wire [1:0] arburst,
    output wire arvalid, input wire arready, input wire [63:0] rdata,
    input wire rvalid, rlast, input wire [1:0] rresp, output wire rready,
    output wire [23:0] video_data, output wire video_valid, video_sof, video_last,
    input wire video_ready,
    output wire signed [15:0] left, right, output wire sample,
    output wire running, read_idle, output wire [2:0] fault
);
`ifdef CPS1
    localparam QSOUND=0;
`else
    localparam QSOUND=1;
`endif
`ifdef CPS2
    localparam OBJECTS=1;
`else
    localparam OBJECTS=0;
`endif
    wire [9:0] joy[0:3];
    wire [3:0] start_n, coin_n;
    cps_pad p1(pad1,joy[0],start_n[0],coin_n[0]);
    cps_pad p2(pad2,joy[1],start_n[1],coin_n[1]);
    cps_pad p3(pad3,joy[2],start_n[2],coin_n[2]);
    cps_pad p4(pad4,joy[3],start_n[3],coin_n[3]);

    wire head, wr, prom, boot_req, loaded;
    wire [12:0] idx;
    wire [25:0] boot_addr, sound, samples, gfx, gfx_end;
    wire [7:0] hit;
    wire [31:0] data[0:7];
    wire [255:0] packed_data;
    for (genvar n=0;n<8;n=n+1) assign data[n]=packed_data[n*32+:32];
    cps_boot #(.QSOUND(QSOUND),.CPS2_GFX(OBJECTS)) boot(
        clk96,reset,enable,rom_size,hit[0],data[0][7:0],boot_req,boot_addr,
        head,wr,prom,idx,sound,samples,gfx,gfx_end,loaded,fault[0]);

`ifdef CPS15_TV11
    cps15_monitor monitor(clk96,reset || !enable,running,prom,sample,
        data[0][7:0],left,right,fw_crc,qs_counts);
`endif
    wire [20:1] ra;
    wire [15:0] wd, rd, od;
    wire [1:0] dsn;
    wire rcs, we, rok, ocs, ook, clearing;
    wire [12:0] oa;
    cps_ram #(.OBJECTS(OBJECTS)) memory(clk96,reset || !loaded,
        rcs,we,ra,dsn,wd,rd,rok,ocs,oa,od,ook,clearing);
    // The upstream video RAM starts its own 32768-cycle clear on clk48.
    reg [16:0] warm;
    always @(posedge clk96)
        if (reset || !loaded) warm<=0;
        else if (!warm[16]) warm<=warm+1'b1;
    assign running = loaded && !clearing && warm[16] && !fault[1];
    wire game_reset = !running;
    wire ce, ce2, cen8, fm, fm2, oki;
    wire raw_ce,raw_ce2,render_wait;
    cps_clocks clocks(clk96,clk48,game_reset,raw_ce,raw_ce2,cen8,fm,fm2,oki);
`ifndef CPS_SCANWAIT
    assign render_wait=1'b0;
`endif
    assign ce=raw_ce && !render_wait;
    assign ce2=raw_ce2 && !render_wait;
    wire [23:0] rgb;
    wire ha,va;
    cps_axis video(clk96,reset || !enable,ce && running,ha,va,rgb,
        video_data,video_valid,video_sof,video_last,video_ready,fault[2]);

    wire [21:1] ma;
    wire [18:0] za;
    wire [22:0] sa;
    wire [22:2] scroll, star0, star1;
    wire [24:0] obj_byte;
    wire mcs,zcs,scs,obj_cs,scr_cs,st0,st1;
    wire [25:0] off[0:7];
    assign off[0]=boot_addr;
    assign off[1]=26'd64+{ma,1'b0};
    assign off[2]=26'd64+sound+za;
    assign off[3]=26'd64+samples+sa;
    assign off[4]=26'd64+gfx+obj_byte;
    assign off[5]=26'd64+gfx+(OBJECTS ? 26'h800000 : 26'd0)+{scroll,2'b0};
    assign off[6]=26'd64+gfx+{star0,2'b0};
    assign off[7]=26'd64+gfx+{star1,2'b0};
    // Return open bus for unpopulated sockets. Never alias another region.
    wire [7:0] select_port = {{7{running}},1'b1} &
        {st1,st0,scr_cs,obj_cs,scs,zcs,mcs,boot_req};
    wire [7:0] present = {off[7]<gfx_end+64,off[6]<gfx_end+64,
        off[5]<gfx_end+64,off[4]<gfx_end+64,off[3]<gfx+64,
        off[2]<samples+64,off[1]<sound+64,1'b1};
    wire [7:0] ok = hit | (select_port & ~present);
    wire [207:0] offsets;
    wire [31:0] bus[0:7];
    for (genvar k=0;k<8;k=k+1) begin : lanes
        assign offsets[k*26+:26]=off[k];
        assign bus[k]=present[k] ? data[k] : 32'hffffffff;
    end
    assign arlen=0;
    assign arsize=3;
    assign arburst=1;
    wire [31:0] a;
    wire [63:0] d;
    wire av,ay,rv,ry,rl;
    wire [1:0] resp;
    cps_reader reader(clk96,reset,enable,rom_base,rom_size,select_port & present,
        offsets,hit,packed_data,a,av,ay,d,resp,rl,rv,ry,fault[1],read_idle);
`ifdef CPS_SCANWAIT
    cps_cache cache(clk96,reset,enable,a,av,ay,d,resp,rl,rv,ry,
        araddr,arvalid,arready,rdata,rresp,rlast,rvalid,rready);
`else
    assign {araddr,arvalid,rready}={a,av,ry};
    assign {ay,d,resp,rl,rv}={arready,rdata,rresp,rlast,rvalid};
`endif

`ifdef CPS2
    wire [23:2] obj0, obj1;
    wire obj0_cs, obj1_cs;
    assign obj_byte={obj0[23],obj1_cs,obj0[22:2],2'b0};
    assign obj_cs=obj0_cs || obj1_cs;
`else
    wire [22:2] obj;
    assign obj_byte={2'd0,obj,2'd0};
    assign obj_cs=1;
    assign oa=0;
    assign ocs=0;
`endif
    reg [10:0] sample_div;
    always @(posedge clk96) sample_div<=game_reset || sample ? 0 : sample_div+1'b1;
    assign sample=sample_div==1999;
`ifdef CPS1
    wire signed [15:0] fm_l,fm_r;
    wire signed [13:0] pcm;
    function automatic signed [15:0] mix(input signed [15:0] f, input signed [13:0] p);
        reg signed [17:0] sum;
        begin
            sum=(f >>> 1)+p+(p >>> 1);
            mix=sum>32767 ? 16'h7fff : sum< -32768 ? 16'h8000 : sum[15:0];
        end
    endfunction
    assign left=mix(fm_l,pcm);
    assign right=mix(fm_r,pcm);
    assign sa[22:18]=0;
`else
    assign star0=0;
    assign star1=0;
    assign st0=0;
    assign st1=0;
`endif
`ifdef CPS1
    jtcps1_game
`elsif CPS15
    jtcps15_game
`else
    jtcps2_game
`endif
    game(
`ifdef CPS_SCANWAIT
        .render_wait(render_wait),
`endif
        .clk(clk96),.clk96(clk96),.clk48(clk48),.clk24(1'b0),
        .rst(game_reset),.rst96(!loaded),.rst48(game_reset),.rst24(game_reset),
        .pxl_cen(ce),.pxl2_cen(ce2),.red(rgb[23:16]),.green(rgb[15:8]),
        .blue(rgb[7:0]),.LHBL(ha),.LVBL(va),.HS(),.VS(),
        .joystick1(joy[0]),.joystick2(joy[1]),.joystick3(joy[2]),.joystick4(joy[3]),
        .cab_1p(start_n),.coin(coin_n),.dial_x(2'b0),.dial_y(2'b0),
        .joyana_l1(16'd0),.joyana_l2(16'd0),.joyana_l3(16'd0),.joyana_l4(16'd0),
        .joyana_r1(16'd0),.joyana_r2(16'd0),.joyana_r3(16'd0),.joyana_r4(16'd0),
        .snd_en(6'h3f),.snd_vol(8'hff),.dip_fxlevel(2'd2),.status(32'd0),
        .dipsw(dips),.dip_pause(!pause),.dip_test(!test_mode),.service(!service),
        .dip_flip(),.tilt(1'b1),.gfx_en(4'hf),.debug_bus(8'd0),.debug_view(),
`ifdef CPS15_TV11
        .header(enable && head),.ioctl_wr(wr || nv_we),
        .ioctl_addr(!enable ? {20'd0,nv_addr} : {14'd0,idx}),
        .ioctl_dout(nv_we ? nv_data : data[0][7:0]),.ioctl_ram(nv_we),.ioctl_din(),
`else
        .header(head),.ioctl_wr(wr),.ioctl_addr({14'd0,idx}),
        .ioctl_dout(data[0][7:0]),.ioctl_ram(1'b0),.ioctl_din(),
`endif
        .ram_addr(ra),.ram_din(wd),.ram_dsn(dsn),.ram_cs(rcs),
        .ram_we(we),.ram_data(rd),.ram_ok(rok),
        .vram_addr(),.vram_cs(),.vram_ok(1'b0),.vram_data(16'd0),
        .main_addr(ma),.main_cs(mcs),.main_data(bus[1][15:0]),.main_ok(ok[1]),
        .snd_addr(za),.snd_cs(zcs),.snd_data(bus[2][7:0]),.snd_ok(ok[2]),
        .scr_addr(scroll),.scr_cs(scr_cs),.scr_data(bus[5]),.scr_ok(ok[5]),
`ifdef CPS1
        .cen_fm(fm),.cen_fm2(fm2),.cen_oki(oki),.fm_l(fm_l),.fm_r(fm_r),
        .pcm(pcm),.pcm_rcen(),.pcm_addr(sa[17:0]),.pcm_cs(scs),
        .pcm_data(bus[3][7:0]),.pcm_ok(ok[3]),
        .star0_addr(star0),.star0_cs(st0),.star0_data(bus[6]),.star0_ok(ok[6]),
        .star1_addr(star1),.star1_cs(st1),.star1_data(bus[7]),.star1_ok(ok[7]),
`else
        .cen8(cen8),.prom_we(prom),.prog_addr(idx),.prog_data(data[0][7:0]),
        .qsnd_l(left),.qsnd_r(right),.qsnd_addr(sa),.qsnd_cs(scs),
        .qsnd_data(bus[3][7:0]),.qsnd_ok(ok[3]),
`endif
`ifdef CPS2
        .oram_addr(oa),.oram_cs(ocs),.oram_data(od),.oram_ok(ook),
        .obj0_addr(obj0),.obj0_cs(obj0_cs),.obj0_data(bus[4]),.obj0_ok(ok[4]),
        .obj1_addr(obj1),.obj1_cs(obj1_cs),.obj1_data(bus[4]),.obj1_ok(ok[4])
`else
        .obj_addr(obj),.obj_data(bus[4]),.obj_ok(ok[4])
`endif
    );
endmodule

