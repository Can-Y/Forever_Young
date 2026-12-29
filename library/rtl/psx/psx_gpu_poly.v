// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_gpu_poly (
    input wire clk2x,
    input wire clk2xindex,
    input wire ce,
    input wire reset,
    input wire reproduciblegputiming,
    input wire [1:0] texturefilter,
    input wire [1:0] texturefilterstrength,
    input wire texturefilter2doff,
    output reg error,
    input wire drawpixelsmask,
    input wire interlaceddrawing,
    input wire activelinelsb,
    input wire signed [10:0] drawingoffsetx,
    input wire signed [10:0] drawingoffsety,
    input wire [9:0] drawingarealeft,
    input wire [9:0] drawingarearight,
    input wire [8:0] drawingareatop,
    input wire [8:0] drawingareabottom,
    output reg [11:0] drawmoderec,
    output reg drawmodenew,
    input wire drawmode_dithering,
    output reg div1_start,
    input wire div1_done,
    output reg signed [44:0] div1_dividend,
    output reg signed [24:0] div1_divisor,
    input wire signed [44:0] div1_quotient,
    input wire signed [24:0] div1_remainder,
    output reg div2_start,
    input wire div2_done,
    output reg signed [44:0] div2_dividend,
    output reg signed [24:0] div2_divisor,
    input wire signed [44:0] div2_quotient,
    input wire signed [24:0] div2_remainder,
    output reg div3_start,
    input wire div3_done,
    output reg signed [44:0] div3_dividend,
    output reg signed [24:0] div3_divisor,
    input wire signed [44:0] div3_quotient,
    input wire signed [24:0] div3_remainder,
    output reg div4_start,
    input wire div4_done,
    output reg signed [44:0] div4_dividend,
    output reg signed [24:0] div4_divisor,
    input wire signed [44:0] div4_quotient,
    input wire signed [24:0] div4_remainder,
    output reg div5_start,
    input wire div5_done,
    output reg signed [44:0] div5_dividend,
    output reg signed [24:0] div5_divisor,
    input wire signed [44:0] div5_quotient,
    input wire signed [24:0] div5_remainder,
    output reg div6_start,
    input wire div6_done,
    output reg signed [44:0] div6_dividend,
    output reg signed [24:0] div6_divisor,
    input wire signed [44:0] div6_quotient,
    input wire signed [24:0] div6_remainder,
    input wire fifoout_idle,
    input wire pipeline_busy,
    input wire pipeline_stall,
    output reg pipeline_new,
    output reg pipeline_texture,
    output reg pipeline_transparent,
    output reg pipeline_rawtexture,
    output reg pipeline_dithering,
    output reg [9:0] pipeline_x,
    output reg [8:0] pipeline_y,
    output reg [7:0] pipeline_cr,
    output reg [7:0] pipeline_cg,
    output reg [7:0] pipeline_cb,
    output reg [7:0] pipeline_u,
    output reg [7:0] pipeline_v,
    output reg pipeline_filter,
    output reg [7:0] pipeline_u11,
    output reg [7:0] pipeline_v11,
    output reg [7:0] pipeline_uacc,
    output reg [7:0] pipeline_vacc,
    input wire proc_idle,
    input wire fifo_valid,
    input wire [31:0] fifo_data,
    output wire requestfifo,
    output reg dreqhold,
    output reg done,
    output reg cmddone,
    output wire requestvramenable,
    output wire [9:0] requestvramxpos,
    output wire [8:0] requestvramypos,
    output wire [10:0] requestvramsize,
    input wire requestvramidle,
    input wire requestvramdone,
    output reg textpalnew,
    output reg [9:0] textpalx,
    output reg [8:0] textpaly,
    output wire vramlineena,
    output wire [9:0] vramlineaddr
);
    localparam [4:0] S_IDLE = 5'd0;
    localparam [4:0] S_REQUESTCOLOR = 5'd1;
    localparam [4:0] S_REQUESTPOS = 5'd2;
    localparam [4:0] S_REQUESTTEXTURE = 5'd3;
    localparam [4:0] S_ISSUE = 5'd4;
    localparam [4:0] S_SORTVERTICES = 5'd5;
    localparam [4:0] S_CALCBOUNDARY1 = 5'd6;
    localparam [4:0] S_CALCBOUNDARY2 = 5'd7;
    localparam [4:0] S_CALCCOLOR1 = 5'd8;
    localparam [4:0] S_CALCCOLOR2 = 5'd9;
    localparam [4:0] S_CALCCOLOR3 = 5'd10;
    localparam [4:0] S_CALCCOLOR4 = 5'd11;
    localparam [4:0] S_CALCTEXTURE1 = 5'd12;
    localparam [4:0] S_CALCTEXTURE2 = 5'd13;
    localparam [4:0] S_CALCTEXTURE3 = 5'd14;
    localparam [4:0] S_CALCTEXTURE4 = 5'd15;
    localparam [4:0] S_PREPAREHALF = 5'd16;
    localparam [4:0] S_PREPAREDECMODE = 5'd17;
    localparam [4:0] S_PREPARELINE = 5'd18;
    localparam [4:0] S_REQUESTFIRST = 5'd19;
    localparam [4:0] S_REQUESTLINE = 5'd20;
    localparam [4:0] S_READWAIT = 5'd21;
    localparam [4:0] S_PROCPIXELS = 5'd22;
    localparam [4:0] S_WAITIMING = 5'd23;
    reg [4:0] g_state;
    reg [2:0] g_mulstep;
    reg [31:0] g_drawtiming;
    reg [31:0] g_targettiming;
    reg [12:0] g_tt_xmax;
    reg signed [13:0] g_tt_yspan;
    reg g_tt_sh4;
    reg g_tt_pending;
    reg g_rec_shading;
    reg g_rec_quad;
    reg g_rec_texture;
    reg g_rec_transparency;
    reg g_rec_rawtexture;
    reg g_rec_dithering;
    reg signed [11:0] g_rec_vertices_x [0:3];
    reg signed [11:0] g_rec_vertices_y [0:3];
    reg [7:0] g_rec_vertices_r [0:3];
    reg [7:0] g_rec_vertices_g [0:3];
    reg [7:0] g_rec_vertices_b [0:3];
    reg [7:0] g_rec_vertices_u [0:3];
    reg [7:0] g_rec_vertices_v [0:3];
    reg [1:0] g_rec_index;
    reg [9:0] g_rec_textpalx;
    reg [8:0] g_rec_textpaly;
    reg g_quadfirst;
    reg g_nextquad;
    reg signed [11:0] g_vt_x [0:2];
    reg signed [11:0] g_vt_y [0:2];
    reg [7:0] g_vt_r [0:2];
    reg [7:0] g_vt_g [0:2];
    reg [7:0] g_vt_b [0:2];
    reg [7:0] g_vt_u [0:2];
    reg [7:0] g_vt_v [0:2];
    reg [1:0] g_corevertex;
    reg g_vo;
    reg g_vp;
    reg signed [24:0] g_denom;
    reg g_rightfacing;
    reg signed [44:0] g_basecoord;
    reg signed [44:0] g_basestep;
    reg signed [44:0] g_boundcoordus;
    reg signed [44:0] g_boundcoordls;
    reg g_firsthalf;
    reg g_secondhalf;
    reg signed [12:0] g_diffx10;
    reg signed [12:0] g_diffx21;
    reg signed [12:0] g_diffy10;
    reg signed [12:0] g_diffy21;
    reg signed [8:0] g_diffr10;
    reg signed [8:0] g_diffr21;
    reg signed [8:0] g_diffg10;
    reg signed [8:0] g_diffg21;
    reg signed [8:0] g_diffb10;
    reg signed [8:0] g_diffb21;
    reg signed [8:0] g_diffu10;
    reg signed [8:0] g_diffu21;
    reg signed [8:0] g_diffv10;
    reg signed [8:0] g_diffv21;
    reg [31:0] g_dxr;
    reg [31:0] g_dyr;
    reg [31:0] g_dxg;
    reg [31:0] g_dyg;
    reg [31:0] g_dxb;
    reg [31:0] g_dyb;
    reg [31:0] g_dxu;
    reg [31:0] g_dyu;
    reg [31:0] g_dxv;
    reg [31:0] g_dyv;
    reg [31:0] g_base_r;
    reg [31:0] g_base_g;
    reg [31:0] g_base_b;
    reg [31:0] g_base_u;
    reg [31:0] g_base_v;
    wire signed [8:0] g_muldiv1in1;
    wire signed [12:0] g_muldiv1in2;
    wire signed [21:0] g_muldivresult1;
    reg signed [21:0] g_muldivresult1clk;
    wire signed [8:0] g_muldiv2in1;
    wire signed [12:0] g_muldiv2in2;
    wire signed [21:0] g_muldivresult2;
    reg signed [21:0] g_muldivresult2clk;
    wire [31:0] g_mulin1;
    wire [31:0] g_mulin2;
    wire [31:0] g_mulresult32;
    reg [31:0] g_mulresult32clk;
    reg [31:0] g_work_r;
    reg [31:0] g_work_g;
    reg [31:0] g_work_b;
    reg [31:0] g_work_u;
    reg [31:0] g_work_v;
    reg signed [12:0] g_vo_diff;
    reg signed [12:0] g_vp_diff;
    reg signed [44:0] g_vo_diff_base;
    reg signed [44:0] g_vp_diff_base;
    reg signed [11:0] g_ycoord;
    reg signed [11:0] g_ybound;
    reg signed [44:0] g_xstart;
    reg signed [44:0] g_xstepstart;
    reg signed [44:0] g_xend;
    reg signed [44:0] g_xstepend;
    reg g_decmode;
    reg signed [11:0] g_xpos;
    reg signed [10:0] g_ypos;
    reg signed [11:0] g_xstop;
    reg [10:0] g_xsize;
    reg g_firstpixel;
    reg [2:0] g_filterstrength;
    reg g_filter_on;
    reg [7:0] g_filter_maxu;
    reg [7:0] g_filter_maxv;
    reg [19:0] g_timeout;
    reg signed [11:0] tmp1_xrec12;
    reg signed [11:0] tmp1_yrec12;
    reg tmp1_cull;
    reg signed [31:0] tmp1_xmax;
    reg signed [44:0] tmp1_dx1;
    reg signed [44:0] tmp1_dx2;
    reg signed [44:0] tmp1_dx3;
    reg signed [12:0] tmp1_dy1;
    reg signed [12:0] tmp1_dy2;
    reg signed [12:0] tmp1_dy3;
    reg signed [44:0] tmp1_calc1;
    reg signed [44:0] tmp1_calc2;
    reg signed [44:0] tmp1_calc3;
    reg signed [44:0] tmp1_calc4;
    reg tmp1_stop;
    reg tmp1_skip;
    reg [10:0] tmp1_ufilter;
    reg [10:0] tmp1_vfilter;
    function signed [10:0] s11;
        input signed [63:0] v;
        begin s11 = v[10:0]; end
    endfunction
    function signed [11:0] s12;
        input signed [63:0] v;
        begin s12 = v[11:0]; end
    endfunction
    function signed [12:0] s13;
        input signed [63:0] v;
        begin s13 = v[12:0]; end
    endfunction
    function signed [24:0] s25;
        input signed [63:0] v;
        begin s25 = v[24:0]; end
    endfunction
    function signed [31:0] s32;
        input signed [63:0] v;
        begin s32 = v[31:0]; end
    endfunction
    function signed [32:0] s33;
        input signed [63:0] v;
        begin s33 = v[32:0]; end
    endfunction
    function signed [44:0] s45;
        input signed [63:0] v;
        begin s45 = v[44:0]; end
    endfunction
    function [0:0] u1;
        input [63:0] v;
        begin u1 = v[0:0]; end
    endfunction
    function [10:0] u11;
        input [63:0] v;
        begin u11 = v[10:0]; end
    endfunction
    function [31:0] u32;
        input [63:0] v;
        begin u32 = v[31:0]; end
    endfunction
    function [31:0] abs_coord;
        input signed [31:0] delta;
        begin abs_coord = delta < 0 ? -delta : delta; end
    endfunction
    initial begin
        drawmodenew = 1'b0;
        pipeline_new = 1'b0;
        pipeline_texture = 1'b0;
        pipeline_transparent = 1'b0;
        pipeline_rawtexture = 1'b0;
        pipeline_dithering = 1'b0;
        pipeline_x = 0;
        pipeline_y = 0;
        pipeline_cr = 0;
        pipeline_cg = 0;
        pipeline_cb = 0;
        pipeline_u = 0;
        pipeline_v = 0;
        pipeline_filter = 1'b0;
        pipeline_u11 = 0;
        pipeline_v11 = 0;
        pipeline_uacc = 0;
        pipeline_vacc = 0;
        dreqhold = 1'b0;
        done = 1'b0;
        cmddone = 1'b0;
        textpalnew = 1'b0;
        textpalx = 0;
        textpaly = 0;
        g_state = S_IDLE;
        g_tt_xmax = 0;
        g_tt_yspan = 0;
        g_tt_sh4 = 1'b0;
        g_tt_pending = 1'b0;
        g_rec_shading = 1'b0;
        g_rec_quad = 1'b0;
        g_rec_texture = 1'b0;
        g_rec_transparency = 1'b0;
        g_rec_rawtexture = 1'b0;
        g_rec_dithering = 1'b0;
        g_rec_vertices_x[0] = 0;
        g_rec_vertices_x[1] = 0;
        g_rec_vertices_x[2] = 0;
        g_rec_vertices_x[3] = 0;
        g_rec_vertices_y[0] = 0;
        g_rec_vertices_y[1] = 0;
        g_rec_vertices_y[2] = 0;
        g_rec_vertices_y[3] = 0;
        g_rec_vertices_r[0] = 0;
        g_rec_vertices_r[1] = 0;
        g_rec_vertices_r[2] = 0;
        g_rec_vertices_r[3] = 0;
        g_rec_vertices_g[0] = 0;
        g_rec_vertices_g[1] = 0;
        g_rec_vertices_g[2] = 0;
        g_rec_vertices_g[3] = 0;
        g_rec_vertices_b[0] = 0;
        g_rec_vertices_b[1] = 0;
        g_rec_vertices_b[2] = 0;
        g_rec_vertices_b[3] = 0;
        g_rec_vertices_u[0] = 0;
        g_rec_vertices_u[1] = 0;
        g_rec_vertices_u[2] = 0;
        g_rec_vertices_u[3] = 0;
        g_rec_vertices_v[0] = 0;
        g_rec_vertices_v[1] = 0;
        g_rec_vertices_v[2] = 0;
        g_rec_vertices_v[3] = 0;
        g_rec_textpalx = 0;
        g_rec_textpaly = 0;
        g_quadfirst = 1'b0;
        g_nextquad = 1'b0;
        g_basecoord = 0;
        g_basestep = 0;
        g_boundcoordus = 0;
        g_boundcoordls = 0;
        g_firsthalf = 1'b0;
        g_secondhalf = 1'b0;
        g_dxr = 0;
        g_dyr = 0;
        g_dxg = 0;
        g_dyg = 0;
        g_dxb = 0;
        g_dyb = 0;
        g_dxu = 0;
        g_dyu = 0;
        g_dxv = 0;
        g_dyv = 0;
        g_base_r = 0;
        g_base_g = 0;
        g_base_b = 0;
        g_base_u = 0;
        g_base_v = 0;
        g_muldivresult1clk = 0;
        g_muldivresult2clk = 0;
        g_mulresult32clk = 0;
        g_work_r = 0;
        g_work_g = 0;
        g_work_b = 0;
        g_work_u = 0;
        g_work_v = 0;
        g_vo_diff_base = 0;
        g_vp_diff_base = 0;
        g_xstart = 0;
        g_xstepstart = 0;
        g_xend = 0;
        g_xstepend = 0;
        g_xpos = 0;
        g_ypos = 0;
        g_xstop = 0;
        g_xsize = 0;
        g_timeout = 0;
    end
    assign requestfifo = ((((g_state == S_REQUESTCOLOR) | (g_state == S_REQUESTPOS)) | (g_state == S_REQUESTTEXTURE)) ? 1'b1 : 1'b0);
    assign requestvramenable = ((((g_state == S_REQUESTLINE) & (requestvramidle == 1'b1)) & (pipeline_stall == 1'b0)) ? 1'b1 : 1'b0);
    assign requestvramxpos = ((((g_state == S_REQUESTLINE) & (requestvramidle == 1'b1)) & (pipeline_stall == 1'b0)) ? $unsigned($signed(g_xpos[9:0])) : 0);
    assign requestvramypos = ((((g_state == S_REQUESTLINE) & (requestvramidle == 1'b1)) & (pipeline_stall == 1'b0)) ? $unsigned($signed(g_ypos[8:0])) : 0);
    assign requestvramsize = ((((g_state == S_REQUESTLINE) & (requestvramidle == 1'b1)) & (pipeline_stall == 1'b0)) ? g_xsize : 0);
    assign vramlineena = ((g_state == S_PROCPIXELS) ? 1'b1 : 1'b0);
    assign vramlineaddr = ((g_state == S_PROCPIXELS) ? $unsigned($signed(g_xpos[9:0])) : 0);

    psx_mul9s imul9s1 (
        .mul1(g_muldiv1in1),
        .mul2(g_muldiv1in2),
        .result(g_muldivresult1)
    );

    psx_mul9s imul9s2 (
        .mul1(g_muldiv2in1),
        .mul2(g_muldiv2in2),
        .result(g_muldivresult2)
    );
    assign g_muldiv1in1 = (((g_state == S_CALCTEXTURE2) & (g_mulstep == 0)) ? g_diffu10 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 1)) ? g_diffu21 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 2)) ? g_diffv10 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 3)) ? g_diffv21 : ((g_mulstep == 0) ? g_diffr10 : ((g_mulstep == 1) ? g_diffr21 : ((g_mulstep == 2) ? g_diffg10 : ((g_mulstep == 3) ? g_diffg21 : ((g_mulstep == 4) ? g_diffb10 : g_diffb21)))))))));
    assign g_muldiv1in2 = (((g_state == S_CALCTEXTURE2) & (g_mulstep == 0)) ? g_diffy21 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 1)) ? g_diffx10 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 2)) ? g_diffy21 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 3)) ? g_diffx10 : ((g_mulstep == 0) ? g_diffy21 : ((g_mulstep == 1) ? g_diffx10 : ((g_mulstep == 2) ? g_diffy21 : ((g_mulstep == 3) ? g_diffx10 : ((g_mulstep == 4) ? g_diffy21 : g_diffx10)))))))));
    assign g_muldiv2in1 = (((g_state == S_CALCTEXTURE2) & (g_mulstep == 0)) ? g_diffu21 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 1)) ? g_diffu10 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 2)) ? g_diffv21 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 3)) ? g_diffv10 : ((g_mulstep == 0) ? g_diffr21 : ((g_mulstep == 1) ? g_diffr10 : ((g_mulstep == 2) ? g_diffg21 : ((g_mulstep == 3) ? g_diffg10 : ((g_mulstep == 4) ? g_diffb21 : g_diffb10)))))))));
    assign g_muldiv2in2 = (((g_state == S_CALCTEXTURE2) & (g_mulstep == 0)) ? g_diffy10 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 1)) ? g_diffx21 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 2)) ? g_diffy10 : (((g_state == S_CALCTEXTURE2) & (g_mulstep == 3)) ? g_diffx21 : ((g_mulstep == 0) ? g_diffy10 : ((g_mulstep == 1) ? g_diffx21 : ((g_mulstep == 2) ? g_diffy10 : ((g_mulstep == 3) ? g_diffx21 : ((g_mulstep == 4) ? g_diffy10 : g_diffx21)))))))));

    psx_mul32u imul32u (
        .mul1(g_mulin1),
        .mul2(g_mulin2),
        .result(g_mulresult32)
    );
    assign g_mulin1 = (((g_state == S_CALCTEXTURE4) & (g_mulstep == 0)) ? g_dxu : (((g_state == S_CALCTEXTURE4) & (g_mulstep == 1)) ? g_dxv : (((g_state == S_CALCTEXTURE4) & (g_mulstep == 2)) ? g_dyu : (((g_state == S_CALCTEXTURE4) & (g_mulstep == 3)) ? g_dyv : ((g_mulstep == 0) ? g_dxr : ((g_mulstep == 1) ? g_dxg : ((g_mulstep == 2) ? g_dxb : ((g_mulstep == 3) ? g_dyr : ((g_mulstep == 4) ? g_dyg : g_dyb)))))))));
    assign g_mulin2 = (((g_state == S_CALCTEXTURE4) & (g_mulstep == 0)) ? $unsigned(s32(-(g_vt_x[g_corevertex]))) : (((g_state == S_CALCTEXTURE4) & (g_mulstep == 1)) ? $unsigned(s32(-(g_vt_x[g_corevertex]))) : (((g_state == S_CALCTEXTURE4) & (g_mulstep == 2)) ? $unsigned(s32(-(g_vt_y[g_corevertex]))) : (((g_state == S_CALCTEXTURE4) & (g_mulstep == 3)) ? $unsigned(s32(-(g_vt_y[g_corevertex]))) : ((g_mulstep == 0) ? $unsigned(s32(-(g_vt_x[g_corevertex]))) : ((g_mulstep == 1) ? $unsigned(s32(-(g_vt_x[g_corevertex]))) : ((g_mulstep == 2) ? $unsigned(s32(-(g_vt_x[g_corevertex]))) : ((g_mulstep == 3) ? $unsigned(s32(-(g_vt_y[g_corevertex]))) : ((g_mulstep == 4) ? $unsigned(s32(-(g_vt_y[g_corevertex]))) : $unsigned(s32(-(g_vt_y[g_corevertex]))))))))))));

    always @(posedge clk2x) begin
        g_filterstrength <= ($signed(u32($unsigned(texturefilterstrength))) + 1);
        if ((g_state == S_READWAIT)) begin
            if ((requestvramdone == 1'b1)) begin
                g_state <= S_PROCPIXELS;
            end
        end
        if ((reset == 1'b1)) begin
            g_state <= S_IDLE;
            dreqhold <= 1'b0;
            g_tt_pending <= 1'b0;
        end else if ((ce == 1'b1)) begin
            done <= 1'b0;
            cmddone <= 1'b0;
            if ((((g_state == S_IDLE) | ((g_rec_quad == 1'b0) & (g_state == S_PROCPIXELS))) | (((g_rec_quad == 1'b1) & (g_state == S_ISSUE)) & (g_nextquad == 1'b1)))) begin
                dreqhold <= 1'b0;
            end
            drawmodenew <= 1'b0;
            textpalnew <= 1'b0;
            textpalx <= 0;
            textpaly <= 0;
            pipeline_new <= 1'b0;
            pipeline_texture <= 1'b0;
            pipeline_transparent <= 1'b0;
            pipeline_rawtexture <= 1'b0;
            pipeline_dithering <= 1'b0;
            pipeline_x <= 0;
            pipeline_y <= 0;
            pipeline_cr <= 0;
            pipeline_cg <= 0;
            pipeline_cb <= 0;
            pipeline_u <= 0;
            pipeline_v <= 0;
            pipeline_filter <= 1'b0;
            pipeline_u11 <= 0;
            pipeline_v11 <= 0;
            pipeline_uacc <= 0;
            pipeline_vacc <= 0;
            div1_start <= 1'b0;
            div2_start <= 1'b0;
            div3_start <= 1'b0;
            div4_start <= 1'b0;
            div5_start <= 1'b0;
            div6_start <= 1'b0;
            if (((g_state != S_CALCCOLOR2) & (g_state != S_CALCTEXTURE2))) begin
                div1_dividend <= 0;
                div2_dividend <= 0;
                div3_dividend <= 0;
                div4_dividend <= 0;
                div5_dividend <= 0;
                div6_dividend <= 0;
            end
            div1_divisor <= 0;
            div2_divisor <= 0;
            div3_divisor <= 0;
            div4_divisor <= 0;
            div5_divisor <= 0;
            div6_divisor <= 0;
            if ((g_state != S_IDLE)) begin
                g_drawtiming <= (g_drawtiming + 1);
            end
            error <= 1'b0;
            if ((g_state == S_IDLE)) begin
                g_timeout <= 0;
            end else if ((g_timeout < 1048575)) begin
                g_timeout <= (g_timeout + 1);
            end else begin
                error <= 1'b1;
                g_state <= S_IDLE;
                done <= 1'b1;
            end
            if ((g_tt_pending == 1'b1)) begin
                g_tt_pending <= 1'b0;
                if ((g_tt_sh4 == 1'b1)) begin
                    g_targettiming <= (g_targettiming + ((g_tt_yspan * g_tt_xmax) * 4));
                end else begin
                    g_targettiming <= (g_targettiming + ((g_tt_yspan * g_tt_xmax) * 2));
                end
            end
            case (g_state)
                S_IDLE: begin
                    g_drawtiming <= 0;
                    g_targettiming <= u32(500);
                    g_tt_pending <= 1'b0;
                    g_firstpixel <= 1'b1;
                    g_filter_maxu <= 8'h00;
                    g_filter_maxv <= 8'h00;
                    if ((((proc_idle == 1'b1) & (fifo_valid == 1'b1)) & (fifo_data[31:29] == 3'b001))) begin
                        g_state <= S_REQUESTPOS;
                        dreqhold <= 1'b1;
                        g_rec_index <= 0;
                        g_rec_shading <= fifo_data[28];
                        g_rec_quad <= fifo_data[27];
                        g_quadfirst <= fifo_data[27];
                        g_rec_texture <= fifo_data[26];
                        g_rec_transparency <= fifo_data[25];
                        g_rec_rawtexture <= fifo_data[24];
                        g_rec_dithering <= (fifo_data[28] | (fifo_data[26] & ~(fifo_data[24])));
                        g_rec_vertices_r[0] <= $unsigned(fifo_data[7:0]);
                        g_rec_vertices_g[0] <= $unsigned(fifo_data[15:8]);
                        g_rec_vertices_b[0] <= $unsigned(fifo_data[23:16]);
                        g_rec_vertices_r[1] <= $unsigned(fifo_data[7:0]);
                        g_rec_vertices_g[1] <= $unsigned(fifo_data[15:8]);
                        g_rec_vertices_b[1] <= $unsigned(fifo_data[23:16]);
                        g_rec_vertices_r[2] <= $unsigned(fifo_data[7:0]);
                        g_rec_vertices_g[2] <= $unsigned(fifo_data[15:8]);
                        g_rec_vertices_b[2] <= $unsigned(fifo_data[23:16]);
                        g_rec_vertices_r[3] <= $unsigned(fifo_data[7:0]);
                        g_rec_vertices_g[3] <= $unsigned(fifo_data[15:8]);
                        g_rec_vertices_b[3] <= $unsigned(fifo_data[23:16]);
                    end
                end
                S_REQUESTCOLOR: begin
                    g_drawtiming <= 0;
                    if ((fifo_valid == 1'b1)) begin
                        g_state <= S_REQUESTPOS;
                        g_rec_vertices_r[g_rec_index] <= $unsigned(fifo_data[7:0]);
                        g_rec_vertices_g[g_rec_index] <= $unsigned(fifo_data[15:8]);
                        g_rec_vertices_b[g_rec_index] <= $unsigned(fifo_data[23:16]);
                    end
                end
                S_REQUESTPOS: begin
                    g_drawtiming <= 0;
                    if ((fifo_valid == 1'b1)) begin
                        if ((drawingoffsetx < 0)) begin
                            tmp1_xrec12 = (s12(drawingoffsetx) + $signed({1'b0, fifo_data[10:0]}));
                            g_rec_vertices_x[g_rec_index] <= $signed(u32($signed(tmp1_xrec12[10:0])));
                        end else begin
                            g_rec_vertices_x[g_rec_index] <= $signed(u32((s12($signed(fifo_data[10:0])) + s12(drawingoffsetx))));
                        end
                        if ((drawingoffsety < 0)) begin
                            tmp1_yrec12 = (s12(drawingoffsety) + $signed({1'b0, fifo_data[26:16]}));
                            g_rec_vertices_y[g_rec_index] <= $signed(u32($signed(tmp1_yrec12[10:0])));
                        end else begin
                            g_rec_vertices_y[g_rec_index] <= $signed(u32((s12($signed(fifo_data[26:16])) + s12(drawingoffsety))));
                        end
                        if ((g_rec_texture == 1'b1)) begin
                            g_state <= S_REQUESTTEXTURE;
                        end else if ((((g_rec_quad == 1'b1) & (g_rec_index == 3)) | ((g_rec_quad == 1'b0) & (g_rec_index == 2)))) begin
                            g_state <= S_ISSUE;
                            cmddone <= 1'b1;
                        end else begin
                            g_rec_index <= (g_rec_index + 1);
                            if ((g_rec_shading == 1'b1)) begin
                                g_state <= S_REQUESTCOLOR;
                            end else begin
                                g_state <= S_REQUESTPOS;
                            end
                        end
                    end
                end
                S_REQUESTTEXTURE: begin
                    g_drawtiming <= 0;
                    if ((fifo_valid == 1'b1)) begin
                        g_rec_vertices_u[g_rec_index] <= $unsigned(fifo_data[7:0]);
                        g_rec_vertices_v[g_rec_index] <= $unsigned(fifo_data[15:8]);
                        if ((g_rec_index == 0)) begin
                            g_rec_textpalx <= {$unsigned(fifo_data[21:16]), 4'b0000};
                            g_rec_textpaly <= $unsigned(fifo_data[30:22]);
                        end
                        if ((g_rec_index == 1)) begin
                            drawmoderec <= $unsigned(fifo_data[27:16]);
                            drawmodenew <= 1'b1;
                        end
                        if ((g_rec_index == 2)) begin
                            textpalx <= g_rec_textpalx;
                            textpaly <= g_rec_textpaly;
                            textpalnew <= 1'b1;
                        end
                        if ((((g_rec_quad == 1'b1) & (g_rec_index == 3)) | ((g_rec_quad == 1'b0) & (g_rec_index == 2)))) begin
                            g_state <= S_ISSUE;
                            cmddone <= 1'b1;
                        end else begin
                            g_rec_index <= (g_rec_index + 1);
                            if ((g_rec_shading == 1'b1)) begin
                                g_state <= S_REQUESTCOLOR;
                            end else begin
                                g_state <= S_REQUESTPOS;
                            end
                        end
                    end
                end
                S_ISSUE: begin
                    g_state <= S_SORTVERTICES;
                    g_nextquad <= 1'b0;
                    if (((g_rec_quad == 1'b0) | (g_quadfirst == 1'b1))) begin
                        g_vt_x[0] <= g_rec_vertices_x[0];
                        g_vt_y[0] <= g_rec_vertices_y[0];
                        g_vt_r[0] <= g_rec_vertices_r[0];
                        g_vt_g[0] <= g_rec_vertices_g[0];
                        g_vt_b[0] <= g_rec_vertices_b[0];
                        g_vt_u[0] <= g_rec_vertices_u[0];
                        g_vt_v[0] <= g_rec_vertices_v[0];
                        g_vt_x[1] <= g_rec_vertices_x[1];
                        g_vt_y[1] <= g_rec_vertices_y[1];
                        g_vt_r[1] <= g_rec_vertices_r[1];
                        g_vt_g[1] <= g_rec_vertices_g[1];
                        g_vt_b[1] <= g_rec_vertices_b[1];
                        g_vt_u[1] <= g_rec_vertices_u[1];
                        g_vt_v[1] <= g_rec_vertices_v[1];
                        g_vt_x[2] <= g_rec_vertices_x[2];
                        g_vt_y[2] <= g_rec_vertices_y[2];
                        g_vt_r[2] <= g_rec_vertices_r[2];
                        g_vt_g[2] <= g_rec_vertices_g[2];
                        g_vt_b[2] <= g_rec_vertices_b[2];
                        g_vt_u[2] <= g_rec_vertices_u[2];
                        g_vt_v[2] <= g_rec_vertices_v[2];
                        g_quadfirst <= 1'b0;
                        if ((g_rec_quad == 1'b1)) begin
                            g_nextquad <= 1'b1;
                        end
                    end else begin
                        g_vt_x[0] <= g_rec_vertices_x[2];
                        g_vt_y[0] <= g_rec_vertices_y[2];
                        g_vt_r[0] <= g_rec_vertices_r[2];
                        g_vt_g[0] <= g_rec_vertices_g[2];
                        g_vt_b[0] <= g_rec_vertices_b[2];
                        g_vt_u[0] <= g_rec_vertices_u[2];
                        g_vt_v[0] <= g_rec_vertices_v[2];
                        g_vt_x[1] <= g_rec_vertices_x[1];
                        g_vt_y[1] <= g_rec_vertices_y[1];
                        g_vt_r[1] <= g_rec_vertices_r[1];
                        g_vt_g[1] <= g_rec_vertices_g[1];
                        g_vt_b[1] <= g_rec_vertices_b[1];
                        g_vt_u[1] <= g_rec_vertices_u[1];
                        g_vt_v[1] <= g_rec_vertices_v[1];
                        g_vt_x[2] <= g_rec_vertices_x[3];
                        g_vt_y[2] <= g_rec_vertices_y[3];
                        g_vt_r[2] <= g_rec_vertices_r[3];
                        g_vt_g[2] <= g_rec_vertices_g[3];
                        g_vt_b[2] <= g_rec_vertices_b[3];
                        g_vt_u[2] <= g_rec_vertices_u[3];
                        g_vt_v[2] <= g_rec_vertices_v[3];
                    end
                    if (((drawingarealeft > drawingarearight) | (drawingareatop > drawingareabottom))) begin
                        if ((reproduciblegputiming == 1'b1)) begin
                            g_state <= S_WAITIMING;
                        end else begin
                            g_state <= S_IDLE;
                            done <= 1'b1;
                        end
                    end
                end
                S_SORTVERTICES: begin
                    g_state <= S_CALCBOUNDARY1;
                    g_firsthalf <= 1'b1;
                    if (((g_vt_y[0] <= g_vt_y[2]) & (g_vt_y[2] <= g_vt_y[1]))) begin
                        g_vt_x[0] <= g_vt_x[0];
                        g_vt_y[0] <= g_vt_y[0];
                        g_vt_r[0] <= g_vt_r[0];
                        g_vt_g[0] <= g_vt_g[0];
                        g_vt_b[0] <= g_vt_b[0];
                        g_vt_u[0] <= g_vt_u[0];
                        g_vt_v[0] <= g_vt_v[0];
                        g_vt_x[1] <= g_vt_x[2];
                        g_vt_y[1] <= g_vt_y[2];
                        g_vt_r[1] <= g_vt_r[2];
                        g_vt_g[1] <= g_vt_g[2];
                        g_vt_b[1] <= g_vt_b[2];
                        g_vt_u[1] <= g_vt_u[2];
                        g_vt_v[1] <= g_vt_v[2];
                        g_vt_x[2] <= g_vt_x[1];
                        g_vt_y[2] <= g_vt_y[1];
                        g_vt_r[2] <= g_vt_r[1];
                        g_vt_g[2] <= g_vt_g[1];
                        g_vt_b[2] <= g_vt_b[1];
                        g_vt_u[2] <= g_vt_u[1];
                        g_vt_v[2] <= g_vt_v[1];
                    end else if (((g_vt_y[1] <= g_vt_y[0]) & (g_vt_y[0] <= g_vt_y[2]))) begin
                        g_vt_x[0] <= g_vt_x[1];
                        g_vt_y[0] <= g_vt_y[1];
                        g_vt_r[0] <= g_vt_r[1];
                        g_vt_g[0] <= g_vt_g[1];
                        g_vt_b[0] <= g_vt_b[1];
                        g_vt_u[0] <= g_vt_u[1];
                        g_vt_v[0] <= g_vt_v[1];
                        g_vt_x[1] <= g_vt_x[0];
                        g_vt_y[1] <= g_vt_y[0];
                        g_vt_r[1] <= g_vt_r[0];
                        g_vt_g[1] <= g_vt_g[0];
                        g_vt_b[1] <= g_vt_b[0];
                        g_vt_u[1] <= g_vt_u[0];
                        g_vt_v[1] <= g_vt_v[0];
                        g_vt_x[2] <= g_vt_x[2];
                        g_vt_y[2] <= g_vt_y[2];
                        g_vt_r[2] <= g_vt_r[2];
                        g_vt_g[2] <= g_vt_g[2];
                        g_vt_b[2] <= g_vt_b[2];
                        g_vt_u[2] <= g_vt_u[2];
                        g_vt_v[2] <= g_vt_v[2];
                    end else if (((g_vt_y[1] <= g_vt_y[2]) & (g_vt_y[2] <= g_vt_y[0]))) begin
                        g_vt_x[0] <= g_vt_x[1];
                        g_vt_y[0] <= g_vt_y[1];
                        g_vt_r[0] <= g_vt_r[1];
                        g_vt_g[0] <= g_vt_g[1];
                        g_vt_b[0] <= g_vt_b[1];
                        g_vt_u[0] <= g_vt_u[1];
                        g_vt_v[0] <= g_vt_v[1];
                        g_vt_x[1] <= g_vt_x[2];
                        g_vt_y[1] <= g_vt_y[2];
                        g_vt_r[1] <= g_vt_r[2];
                        g_vt_g[1] <= g_vt_g[2];
                        g_vt_b[1] <= g_vt_b[2];
                        g_vt_u[1] <= g_vt_u[2];
                        g_vt_v[1] <= g_vt_v[2];
                        g_vt_x[2] <= g_vt_x[0];
                        g_vt_y[2] <= g_vt_y[0];
                        g_vt_r[2] <= g_vt_r[0];
                        g_vt_g[2] <= g_vt_g[0];
                        g_vt_b[2] <= g_vt_b[0];
                        g_vt_u[2] <= g_vt_u[0];
                        g_vt_v[2] <= g_vt_v[0];
                    end else if (((g_vt_y[2] <= g_vt_y[0]) & (g_vt_y[0] <= g_vt_y[1]))) begin
                        g_vt_x[0] <= g_vt_x[2];
                        g_vt_y[0] <= g_vt_y[2];
                        g_vt_r[0] <= g_vt_r[2];
                        g_vt_g[0] <= g_vt_g[2];
                        g_vt_b[0] <= g_vt_b[2];
                        g_vt_u[0] <= g_vt_u[2];
                        g_vt_v[0] <= g_vt_v[2];
                        g_vt_x[1] <= g_vt_x[0];
                        g_vt_y[1] <= g_vt_y[0];
                        g_vt_r[1] <= g_vt_r[0];
                        g_vt_g[1] <= g_vt_g[0];
                        g_vt_b[1] <= g_vt_b[0];
                        g_vt_u[1] <= g_vt_u[0];
                        g_vt_v[1] <= g_vt_v[0];
                        g_vt_x[2] <= g_vt_x[1];
                        g_vt_y[2] <= g_vt_y[1];
                        g_vt_r[2] <= g_vt_r[1];
                        g_vt_g[2] <= g_vt_g[1];
                        g_vt_b[2] <= g_vt_b[1];
                        g_vt_u[2] <= g_vt_u[1];
                        g_vt_v[2] <= g_vt_v[1];
                    end else if (((g_vt_y[2] <= g_vt_y[1]) & (g_vt_y[1] <= g_vt_y[0]))) begin
                        g_vt_x[0] <= g_vt_x[2];
                        g_vt_y[0] <= g_vt_y[2];
                        g_vt_r[0] <= g_vt_r[2];
                        g_vt_g[0] <= g_vt_g[2];
                        g_vt_b[0] <= g_vt_b[2];
                        g_vt_u[0] <= g_vt_u[2];
                        g_vt_v[0] <= g_vt_v[2];
                        g_vt_x[1] <= g_vt_x[1];
                        g_vt_y[1] <= g_vt_y[1];
                        g_vt_r[1] <= g_vt_r[1];
                        g_vt_g[1] <= g_vt_g[1];
                        g_vt_b[1] <= g_vt_b[1];
                        g_vt_u[1] <= g_vt_u[1];
                        g_vt_v[1] <= g_vt_v[1];
                        g_vt_x[2] <= g_vt_x[0];
                        g_vt_y[2] <= g_vt_y[0];
                        g_vt_r[2] <= g_vt_r[0];
                        g_vt_g[2] <= g_vt_g[0];
                        g_vt_b[2] <= g_vt_b[0];
                        g_vt_u[2] <= g_vt_u[0];
                        g_vt_v[2] <= g_vt_v[0];
                    end
                    if (((g_vt_u[0] >= g_vt_u[1]) & (g_vt_u[0] >= g_vt_u[2]))) begin
                        g_filter_maxu <= g_vt_u[0];
                    end else if (((g_vt_u[1] >= g_vt_u[0]) & (g_vt_u[1] >= g_vt_u[2]))) begin
                        g_filter_maxu <= g_vt_u[1];
                    end else begin
                        g_filter_maxu <= g_vt_u[2];
                    end
                    if (((g_vt_v[0] >= g_vt_v[1]) & (g_vt_v[0] >= g_vt_v[2]))) begin
                        g_filter_maxv <= g_vt_v[0];
                    end else if (((g_vt_v[1] >= g_vt_v[0]) & (g_vt_v[1] >= g_vt_v[2]))) begin
                        g_filter_maxv <= g_vt_v[1];
                    end else begin
                        g_filter_maxv <= g_vt_v[2];
                    end
                end
                S_CALCBOUNDARY1: begin
                    g_state <= S_CALCBOUNDARY2;
                    tmp1_xmax = abs_coord((g_vt_x[0] - g_vt_x[1]));
                    if ((abs_coord((g_vt_x[0] - g_vt_x[2])) > tmp1_xmax)) begin
                        tmp1_xmax = abs_coord((g_vt_x[0] - g_vt_x[2]));
                    end
                    if ((abs_coord((g_vt_x[1] - g_vt_x[2])) > tmp1_xmax)) begin
                        tmp1_xmax = abs_coord((g_vt_x[1] - g_vt_x[2]));
                    end
                    g_tt_xmax <= tmp1_xmax;
                    g_tt_yspan <= ((g_vt_y[2] + 1) - g_vt_y[0]);
                    g_tt_sh4 <= (g_rec_transparency | g_rec_texture);
                    g_tt_pending <= 1'b1;
                    g_corevertex <= 0;
                    g_vo <= 0;
                    g_vp <= 0;
                    if ((g_vt_x[1] <= g_vt_x[0])) begin
                        g_corevertex <= 1;
                        g_vo <= 1;
                        if ((g_vt_x[2] <= g_vt_x[1])) begin
                            g_corevertex <= 2;
                            g_vp <= 1;
                        end
                    end else if ((g_vt_x[2] < g_vt_x[0])) begin
                        g_corevertex <= 2;
                        g_vo <= 1;
                        g_vp <= 1;
                    end
                    g_denom <= (((g_vt_x[1] - g_vt_x[0]) * (g_vt_y[2] - g_vt_y[1])) - ((g_vt_x[2] - g_vt_x[1]) * (g_vt_y[1] - g_vt_y[0])));
                    g_basecoord <= (({s13(g_vt_x[0]), 32'h00000000} + 36'h100000000) - 2048);
                    tmp1_dy1 = (s13(g_vt_y[2]) - s13(g_vt_y[0]));
                    tmp1_dx1 = {(s13(g_vt_x[2]) - s13(g_vt_x[0])), 32'h00000000};
                    if ((tmp1_dx1 < 0)) begin
                        tmp1_dx1 = (tmp1_dx1 - (tmp1_dy1 - 1));
                    end else if ((tmp1_dx1 > 0)) begin
                        tmp1_dx1 = (tmp1_dx1 + (tmp1_dy1 - 1));
                    end
                    div1_start <= 1'b1;
                    div1_dividend <= tmp1_dx1;
                    div1_divisor <= {12'h000, tmp1_dy1};
                    tmp1_dy2 = (s13(g_vt_y[1]) - s13(g_vt_y[0]));
                    tmp1_dx2 = {(s13(g_vt_x[1]) - s13(g_vt_x[0])), 32'h00000000};
                    if ((tmp1_dx2 < 0)) begin
                        tmp1_dx2 = (tmp1_dx2 - (tmp1_dy2 - 1));
                    end else if ((tmp1_dx2 > 0)) begin
                        tmp1_dx2 = (tmp1_dx2 + (tmp1_dy2 - 1));
                    end
                    div2_start <= 1'b1;
                    div2_dividend <= tmp1_dx2;
                    div2_divisor <= {12'h000, tmp1_dy2};
                    tmp1_dy3 = (s13(g_vt_y[2]) - s13(g_vt_y[1]));
                    tmp1_dx3 = {(s13(g_vt_x[2]) - s13(g_vt_x[1])), 32'h00000000};
                    if ((tmp1_dx3 < 0)) begin
                        tmp1_dx3 = (tmp1_dx3 - (tmp1_dy3 - 1));
                    end else if ((tmp1_dx3 > 0)) begin
                        tmp1_dx3 = (tmp1_dx3 + (tmp1_dy3 - 1));
                    end
                    div3_start <= 1'b1;
                    div3_dividend <= tmp1_dx3;
                    div3_divisor <= {12'h000, tmp1_dy3};
                    tmp1_cull = 1'b0;
                    if ((g_vt_y[0] == g_vt_y[2])) begin
                        tmp1_cull = 1'b1;
                    end
                    if ((abs_coord((g_vt_x[2] - g_vt_x[0])) >= 1024)) begin
                        tmp1_cull = 1'b1;
                    end
                    if ((abs_coord((g_vt_x[2] - g_vt_x[1])) >= 1024)) begin
                        tmp1_cull = 1'b1;
                    end
                    if ((abs_coord((g_vt_x[1] - g_vt_x[0])) >= 1024)) begin
                        tmp1_cull = 1'b1;
                    end
                    if ((abs_coord((g_vt_y[2] - g_vt_y[0])) >= 512)) begin
                        tmp1_cull = 1'b1;
                    end
                    if ((tmp1_cull == 1'b1)) begin
                        div1_start <= 1'b0;
                        div2_start <= 1'b0;
                        div3_start <= 1'b0;
                        if ((g_nextquad == 1'b1)) begin
                            g_state <= S_ISSUE;
                        end else begin
                            if ((reproduciblegputiming == 1'b1)) begin
                                g_state <= S_WAITIMING;
                            end else begin
                                g_state <= S_IDLE;
                                done <= 1'b1;
                            end
                        end
                    end
                end
                S_CALCBOUNDARY2: begin
                    g_basestep <= div1_quotient;
                    g_rightfacing <= 0;
                    if ((g_vt_y[1] == g_vt_y[0])) begin
                        g_boundcoordus <= 0;
                        if ((g_vt_x[1] > g_vt_x[0])) begin
                            g_rightfacing <= 1;
                        end
                    end else begin
                        if ((div2_quotient > div1_quotient)) begin
                            g_rightfacing <= 1;
                        end
                        g_boundcoordus <= div2_quotient;
                    end
                    if ((g_vt_y[2] == g_vt_y[1])) begin
                        g_boundcoordls <= 0;
                    end else begin
                        g_boundcoordls <= div3_quotient;
                    end
                    g_vo_diff <= (g_vt_y[g_vo] - g_vt_y[0]);
                    g_vp_diff <= (g_vt_y[(1 + g_vp)] - g_vt_y[0]);
                    g_vo_diff_base <= s45((g_vo_diff * g_basestep));
                    g_vp_diff_base <= s45((g_vp_diff * g_basestep));
                    g_base_r <= {{12'h000, g_vt_r[g_corevertex]}, 12'h800};
                    g_base_g <= {{12'h000, g_vt_g[g_corevertex]}, 12'h800};
                    g_base_b <= {{12'h000, g_vt_b[g_corevertex]}, 12'h800};
                    g_base_u <= {{12'h000, g_vt_u[g_corevertex]}, 12'h800};
                    g_base_v <= {{12'h000, g_vt_v[g_corevertex]}, 12'h800};
                    g_diffx10 <= s13((g_vt_x[1] - g_vt_x[0]));
                    g_diffx21 <= s13((g_vt_x[2] - g_vt_x[1]));
                    g_diffy10 <= s13((g_vt_y[1] - g_vt_y[0]));
                    g_diffy21 <= s13((g_vt_y[2] - g_vt_y[1]));
                    if ((div1_done == 1'b1)) begin
                        if ((g_denom == 0)) begin
                            if ((g_nextquad == 1'b1)) begin
                                g_state <= S_ISSUE;
                            end else begin
                                if ((reproduciblegputiming == 1'b1)) begin
                                    g_state <= S_WAITIMING;
                                end else begin
                                    g_state <= S_IDLE;
                                    done <= 1'b1;
                                end
                            end
                        end else if ((g_rec_shading == 1'b1)) begin
                            g_state <= S_CALCCOLOR1;
                        end else if ((g_rec_texture == 1'b1)) begin
                            g_state <= S_CALCTEXTURE1;
                        end else begin
                            g_state <= S_PREPAREHALF;
                        end
                    end
                end
                S_CALCCOLOR1: begin
                    g_mulstep <= 0;
                    g_state <= S_CALCCOLOR2;
                    g_diffr10 <= ({1'b0, $signed(g_vt_r[1])} - {1'b0, $signed(g_vt_r[0])});
                    g_diffr21 <= ({1'b0, $signed(g_vt_r[2])} - {1'b0, $signed(g_vt_r[1])});
                    g_diffg10 <= ({1'b0, $signed(g_vt_g[1])} - {1'b0, $signed(g_vt_g[0])});
                    g_diffg21 <= ({1'b0, $signed(g_vt_g[2])} - {1'b0, $signed(g_vt_g[1])});
                    g_diffb10 <= ({1'b0, $signed(g_vt_b[1])} - {1'b0, $signed(g_vt_b[0])});
                    g_diffb21 <= ({1'b0, $signed(g_vt_b[2])} - {1'b0, $signed(g_vt_b[1])});
                end
                S_CALCCOLOR2: begin
                    g_mulstep <= (g_mulstep + 1);
                    div1_divisor <= s25(g_denom);
                    div2_divisor <= s25(g_denom);
                    div3_divisor <= s25(g_denom);
                    div4_divisor <= s25(g_denom);
                    div5_divisor <= s25(g_denom);
                    div6_divisor <= s25(g_denom);
                    case (g_mulstep)
                        0: begin
                            g_muldivresult1clk <= g_muldivresult1;
                            g_muldivresult2clk <= g_muldivresult2;
                        end
                        1: begin
                            g_muldivresult1clk <= g_muldivresult1;
                            g_muldivresult2clk <= g_muldivresult2;
                            div1_dividend <= {s33((g_muldivresult1clk - g_muldivresult2clk)), 12'h000};
                        end
                        2: begin
                            g_muldivresult1clk <= g_muldivresult1;
                            g_muldivresult2clk <= g_muldivresult2;
                            div2_dividend <= {s33((g_muldivresult1clk - g_muldivresult2clk)), 12'h000};
                        end
                        3: begin
                            g_muldivresult1clk <= g_muldivresult1;
                            g_muldivresult2clk <= g_muldivresult2;
                            div3_dividend <= {s33((g_muldivresult1clk - g_muldivresult2clk)), 12'h000};
                        end
                        4: begin
                            g_muldivresult1clk <= g_muldivresult1;
                            g_muldivresult2clk <= g_muldivresult2;
                            div4_dividend <= {s33((g_muldivresult1clk - g_muldivresult2clk)), 12'h000};
                        end
                        5: begin
                            g_muldivresult1clk <= g_muldivresult1;
                            g_muldivresult2clk <= g_muldivresult2;
                            div5_dividend <= {s33((g_muldivresult1clk - g_muldivresult2clk)), 12'h000};
                        end
                        6: begin
                            div6_dividend <= {s33((g_muldivresult1clk - g_muldivresult2clk)), 12'h000};
                            g_state <= S_CALCCOLOR3;
                            div1_start <= 1'b1;
                            div2_start <= 1'b1;
                            div3_start <= 1'b1;
                            div4_start <= 1'b1;
                            div5_start <= 1'b1;
                            div6_start <= 1'b1;
                        end
                        default: begin
                        end
                    endcase
                end
                S_CALCCOLOR3: begin
                    g_dxr <= $unsigned($signed(div1_quotient[31:0]));
                    g_dyr <= $unsigned($signed(div2_quotient[31:0]));
                    g_dxg <= $unsigned($signed(div3_quotient[31:0]));
                    g_dyg <= $unsigned($signed(div4_quotient[31:0]));
                    g_dxb <= $unsigned($signed(div5_quotient[31:0]));
                    g_dyb <= $unsigned($signed(div6_quotient[31:0]));
                    g_mulstep <= 0;
                    if ((div1_done == 1'b1)) begin
                        g_state <= S_CALCCOLOR4;
                    end
                end
                S_CALCCOLOR4: begin
                    g_mulstep <= (g_mulstep + 1);
                    case (g_mulstep)
                        0: begin
                            g_mulresult32clk <= g_mulresult32;
                        end
                        1: begin
                            g_mulresult32clk <= g_mulresult32;
                            g_base_r <= (g_base_r + g_mulresult32clk);
                        end
                        2: begin
                            g_mulresult32clk <= g_mulresult32;
                            g_base_g <= (g_base_g + g_mulresult32clk);
                        end
                        3: begin
                            g_mulresult32clk <= g_mulresult32;
                            g_base_b <= (g_base_b + g_mulresult32clk);
                        end
                        4: begin
                            g_mulresult32clk <= g_mulresult32;
                            g_base_r <= (g_base_r + g_mulresult32clk);
                        end
                        5: begin
                            g_mulresult32clk <= g_mulresult32;
                            g_base_g <= (g_base_g + g_mulresult32clk);
                        end
                        6: begin
                            g_base_b <= (g_base_b + g_mulresult32clk);
                            if ((g_rec_texture == 1'b1)) begin
                                g_state <= S_CALCTEXTURE1;
                            end else begin
                                g_state <= S_PREPAREHALF;
                            end
                        end
                        default: begin
                        end
                    endcase
                end
                S_CALCTEXTURE1: begin
                    g_mulstep <= 0;
                    g_state <= S_CALCTEXTURE2;
                    g_diffu10 <= ({1'b0, $signed(g_vt_u[1])} - {1'b0, $signed(g_vt_u[0])});
                    g_diffu21 <= ({1'b0, $signed(g_vt_u[2])} - {1'b0, $signed(g_vt_u[1])});
                    g_diffv10 <= ({1'b0, $signed(g_vt_v[1])} - {1'b0, $signed(g_vt_v[0])});
                    g_diffv21 <= ({1'b0, $signed(g_vt_v[2])} - {1'b0, $signed(g_vt_v[1])});
                end
                S_CALCTEXTURE2: begin
                    g_mulstep <= (g_mulstep + 1);
                    div1_divisor <= s25(g_denom);
                    div2_divisor <= s25(g_denom);
                    div3_divisor <= s25(g_denom);
                    div4_divisor <= s25(g_denom);
                    case (g_mulstep)
                        0: begin
                            g_muldivresult1clk <= g_muldivresult1;
                            g_muldivresult2clk <= g_muldivresult2;
                        end
                        1: begin
                            g_muldivresult1clk <= g_muldivresult1;
                            g_muldivresult2clk <= g_muldivresult2;
                            div1_dividend <= {s33((g_muldivresult1clk - g_muldivresult2clk)), 12'h000};
                        end
                        2: begin
                            g_muldivresult1clk <= g_muldivresult1;
                            g_muldivresult2clk <= g_muldivresult2;
                            div2_dividend <= {s33((g_muldivresult1clk - g_muldivresult2clk)), 12'h000};
                        end
                        3: begin
                            g_muldivresult1clk <= g_muldivresult1;
                            g_muldivresult2clk <= g_muldivresult2;
                            div3_dividend <= {s33((g_muldivresult1clk - g_muldivresult2clk)), 12'h000};
                        end
                        4: begin
                            div4_dividend <= {s33((g_muldivresult1clk - g_muldivresult2clk)), 12'h000};
                            g_state <= S_CALCTEXTURE3;
                            div1_start <= 1'b1;
                            div2_start <= 1'b1;
                            div3_start <= 1'b1;
                            div4_start <= 1'b1;
                        end
                        default: begin
                        end
                    endcase
                end
                S_CALCTEXTURE3: begin
                    g_dxu <= $unsigned($signed(div1_quotient[31:0]));
                    g_dyu <= $unsigned($signed(div2_quotient[31:0]));
                    g_dxv <= $unsigned($signed(div3_quotient[31:0]));
                    g_dyv <= $unsigned($signed(div4_quotient[31:0]));
                    g_mulstep <= 0;
                    if ((div1_done == 1'b1)) begin
                        g_state <= S_CALCTEXTURE4;
                    end
                end
                S_CALCTEXTURE4: begin
                    g_mulstep <= (g_mulstep + 1);
                    case (g_mulstep)
                        0: begin
                            g_mulresult32clk <= g_mulresult32;
                        end
                        1: begin
                            g_mulresult32clk <= g_mulresult32;
                            g_base_u <= (g_base_u + g_mulresult32clk);
                        end
                        2: begin
                            g_mulresult32clk <= g_mulresult32;
                            g_base_v <= (g_base_v + g_mulresult32clk);
                        end
                        3: begin
                            g_mulresult32clk <= g_mulresult32;
                            g_base_u <= (g_base_u + g_mulresult32clk);
                        end
                        4: begin
                            g_base_v <= (g_base_v + g_mulresult32clk);
                            g_state <= S_PREPAREHALF;
                        end
                        default: begin
                        end
                    endcase
                end
                S_PREPAREHALF: begin
                    g_state <= S_PREPARELINE;
                    if ((g_firsthalf == 1'b1)) begin
                        g_firsthalf <= 1'b0;
                        g_secondhalf <= 1'b1;
                        g_ycoord <= g_vt_y[g_vo];
                        g_ybound <= g_vt_y[(1 - g_vo)];
                        tmp1_calc1 = (({s13(g_vt_x[g_vo]), 32'h00000000} + 36'h100000000) - 2048);
                        tmp1_calc2 = (g_basecoord + g_vo_diff_base);
                        if ((g_rightfacing == 0)) begin
                            g_xstart <= tmp1_calc1;
                            g_xstepstart <= g_boundcoordus;
                            g_xend <= tmp1_calc2;
                            g_xstepend <= g_basestep;
                        end else begin
                            g_xstart <= tmp1_calc2;
                            g_xstepstart <= g_basestep;
                            g_xend <= tmp1_calc1;
                            g_xstepend <= g_boundcoordus;
                        end
                        g_decmode <= g_vo;
                        if ((g_vo == 1)) begin
                            g_state <= S_PREPAREDECMODE;
                        end
                    end else begin
                        g_secondhalf <= 1'b0;
                        g_ycoord <= g_vt_y[(1 + g_vp)];
                        g_ybound <= g_vt_y[(2 - g_vp)];
                        tmp1_calc3 = (({s13(g_vt_x[(1 + g_vp)]), 32'h00000000} + 36'h100000000) - 2048);
                        tmp1_calc4 = (g_basecoord + g_vp_diff_base);
                        if ((g_rightfacing == 0)) begin
                            g_xstart <= tmp1_calc3;
                            g_xstepstart <= g_boundcoordls;
                            g_xend <= tmp1_calc4;
                            g_xstepend <= g_basestep;
                        end else begin
                            g_xstart <= tmp1_calc4;
                            g_xstepstart <= g_basestep;
                            g_xend <= tmp1_calc3;
                            g_xstepend <= g_boundcoordls;
                        end
                        g_decmode <= g_vp;
                        if ((g_vp == 1)) begin
                            g_state <= S_PREPAREDECMODE;
                        end
                    end
                    g_filter_on <= 1'b0;
                    if ((texturefilter == 2'b01)) begin
                        g_filter_on <= 1'b1;
                    end else if ((((texturefilter == 2'b10) & (g_rec_dithering == 1'b1)) & (drawmode_dithering == 1'b1))) begin
                        g_filter_on <= 1'b1;
                    end else if (((((texturefilter == 2'b11) & (g_rec_dithering == 1'b1)) & (drawmode_dithering == 1'b1)) & (g_rec_shading == 1'b1))) begin
                        g_filter_on <= 1'b1;
                    end
                    if ((((texturefilter2doff == 1'b1) & (g_dyu == 0)) & (g_dxv == 0))) begin
                        if (((g_dxu == 4096) | (g_dyv == 4096))) begin
                            g_filter_on <= 1'b0;
                        end
                    end
                end
                S_PREPAREDECMODE: begin
                    g_state <= S_PREPARELINE;
                    g_ycoord <= (g_ycoord - 1);
                    g_xstart <= (g_xstart - g_xstepstart);
                    g_xend <= (g_xend - g_xstepend);
                end
                S_PREPARELINE: begin
                    if (($signed(g_xstart[43:32]) < 0)) begin
                        g_xpos <= 0;
                    end else begin
                        g_xpos <= $signed(g_xstart[43:32]);
                    end
                    g_ypos <= s11(g_ycoord);
                    g_xstop <= $signed(g_xend[43:32]);
                    if ((($signed(g_xstart[43:32]) < 0) & ($signed(g_xend[43:32]) > 1023))) begin
                        g_xsize <= u11(1024);
                    end else if ((($signed(g_xstart[43:32]) >= 0) & ($signed(g_xend[43:32]) > 1023))) begin
                        g_xsize <= (u11(1024) - $unsigned($signed(g_xstart[41:32])));
                    end else begin
                        g_xsize <= ({1'b0, ($unsigned($signed(g_xend[41:32])) - $unsigned($signed(g_xstart[41:32])))} + 1);
                    end
                    if (((g_rec_transparency == 1'b1) | (drawpixelsmask == 1'b1))) begin
                        if ((g_firstpixel == 1'b1)) begin
                            g_state <= S_REQUESTFIRST;
                        end else begin
                            g_state <= S_REQUESTLINE;
                        end
                    end else begin
                        g_state <= S_PROCPIXELS;
                    end
                    if ((g_rec_shading == 1'b1)) begin
                        if (($signed(g_xstart[43:32]) < 0)) begin
                            g_work_r <= (g_base_r + u32((g_dyr * g_ycoord)));
                            g_work_g <= (g_base_g + u32((g_dyg * g_ycoord)));
                            g_work_b <= (g_base_b + u32((g_dyb * g_ycoord)));
                        end else begin
                            g_work_r <= ((g_base_r + u32((g_dxr * $signed(u32($signed(g_xstart[43:32])))))) + u32((g_dyr * g_ycoord)));
                            g_work_g <= ((g_base_g + u32((g_dxg * $signed(u32($signed(g_xstart[43:32])))))) + u32((g_dyg * g_ycoord)));
                            g_work_b <= ((g_base_b + u32((g_dxb * $signed(u32($signed(g_xstart[43:32])))))) + u32((g_dyb * g_ycoord)));
                        end
                    end else begin
                        g_work_r <= g_base_r;
                        g_work_g <= g_base_g;
                        g_work_b <= g_base_b;
                    end
                    if ((g_rec_texture == 1'b1)) begin
                        if (($signed(g_xstart[43:32]) < 0)) begin
                            g_work_u <= (g_base_u + u32((g_dyu * g_ycoord)));
                            g_work_v <= (g_base_v + u32((g_dyv * g_ycoord)));
                        end else begin
                            g_work_u <= ((g_base_u + u32((g_dxu * $signed(u32($signed(g_xstart[43:32])))))) + u32((g_dyu * g_ycoord)));
                            g_work_v <= ((g_base_v + u32((g_dxv * $signed(u32($signed(g_xstart[43:32])))))) + u32((g_dyv * g_ycoord)));
                        end
                    end else begin
                        g_work_u <= g_base_u;
                        g_work_v <= g_base_v;
                    end
                    tmp1_stop = 1'b0;
                    tmp1_skip = 1'b0;
                    if (($signed(g_xstart[43:32]) == $signed(g_xend[43:32]))) begin
                        tmp1_skip = 1'b1;
                    end
                    if (($signed(g_xstart[43:32]) > $signed({2'b00,drawingarearight}))) begin
                        tmp1_skip = 1'b1;
                    end
                    if (($signed(g_xend[43:32]) <= 0)) begin
                        tmp1_skip = 1'b1;
                    end
                    if (((interlaceddrawing == 1'b1) & (activelinelsb == u1(s12(g_ycoord))))) begin
                        tmp1_skip = 1'b1;
                    end
                    if ((g_decmode == 1)) begin
                        if ((s11(g_ycoord) < $signed(u32(drawingareatop)))) begin
                            tmp1_stop = 1'b1;
                        end
                        if ((s11(g_ycoord) > $signed(u32(drawingareabottom)))) begin
                            tmp1_skip = 1'b1;
                        end
                    end else begin
                        if ((s11(g_ycoord) > $signed(u32(drawingareabottom)))) begin
                            tmp1_stop = 1'b1;
                        end
                        if ((s11(g_ycoord) < $signed(u32(drawingareatop)))) begin
                            tmp1_skip = 1'b1;
                        end
                    end
                    if ((tmp1_skip == 1'b1)) begin
                        g_state <= S_PREPARELINE;
                        if ((g_decmode == 1)) begin
                            g_ycoord <= (g_ycoord - 1);
                            g_xstart <= (g_xstart - g_xstepstart);
                            g_xend <= (g_xend - g_xstepend);
                        end else begin
                            g_ycoord <= (g_ycoord + 1);
                            g_xstart <= (g_xstart + g_xstepstart);
                            g_xend <= (g_xend + g_xstepend);
                        end
                    end
                    if ((g_decmode == 1)) begin
                        if ((g_ycoord < g_ybound)) begin
                            tmp1_stop = 1'b1;
                        end
                    end else begin
                        if ((g_ycoord >= g_ybound)) begin
                            tmp1_stop = 1'b1;
                        end
                    end
                    if ((tmp1_stop == 1'b1)) begin
                        if ((g_secondhalf == 1'b1)) begin
                            g_state <= S_PREPAREHALF;
                        end else begin
                            if ((g_nextquad == 1'b1)) begin
                                g_state <= S_ISSUE;
                            end else begin
                                if ((reproduciblegputiming == 1'b1)) begin
                                    g_state <= S_WAITIMING;
                                end else begin
                                    g_state <= S_IDLE;
                                    done <= 1'b1;
                                end
                            end
                        end
                    end
                end
                S_REQUESTFIRST: begin
                    if (((pipeline_busy == 1'b0) & (fifoout_idle == 1'b1))) begin
                        g_state <= S_REQUESTLINE;
                    end
                end
                S_REQUESTLINE: begin
                    if (((pipeline_stall == 1'b0) & (requestvramidle == 1'b1))) begin
                        g_state <= S_READWAIT;
                    end
                end
                S_READWAIT: begin
                end
                S_PROCPIXELS: begin
                    if (((pipeline_stall == 1'b0) & ((g_firstpixel == 1'b0) | (pipeline_busy == 1'b0)))) begin
                        g_firstpixel <= 1'b0;
                        g_xpos <= (g_xpos + 1);
                        if ((g_rec_shading == 1'b1)) begin
                            g_work_r <= (g_work_r + g_dxr);
                            g_work_g <= (g_work_g + g_dxg);
                            g_work_b <= (g_work_b + g_dxb);
                        end
                        if ((g_rec_texture == 1'b1)) begin
                            g_work_u <= (g_work_u + g_dxu);
                            g_work_v <= (g_work_v + g_dxv);
                        end
                        if (((g_xpos + 1) >= g_xstop)) begin
                            if ((g_decmode == 1)) begin
                                g_ycoord <= (g_ycoord - 1);
                                g_xstart <= (g_xstart - g_xstepstart);
                                g_xend <= (g_xend - g_xstepend);
                                g_state <= S_PREPARELINE;
                            end else begin
                                g_ycoord <= (g_ycoord + 1);
                                g_xstart <= (g_xstart + g_xstepstart);
                                g_xend <= (g_xend + g_xstepend);
                                g_state <= S_PREPARELINE;
                            end
                        end
                        if (((g_xpos >= $signed(u32(drawingarealeft))) & (g_xpos <= $signed(u32(drawingarearight))))) begin
                            pipeline_new <= 1'b1;
                            pipeline_texture <= g_rec_texture;
                            pipeline_transparent <= g_rec_transparency;
                            pipeline_rawtexture <= g_rec_rawtexture;
                            pipeline_dithering <= g_rec_dithering;
                            pipeline_x <= $unsigned($signed(g_xpos[9:0]));
                            pipeline_y <= $unsigned($signed(g_ypos[8:0]));
                            pipeline_cr <= g_work_r[19:12];
                            pipeline_cg <= g_work_g[19:12];
                            pipeline_cb <= g_work_b[19:12];
                            pipeline_u <= g_work_u[19:12];
                            pipeline_v <= g_work_v[19:12];
                            pipeline_u11 <= g_work_u[19:12];
                            pipeline_v11 <= g_work_v[19:12];
                            pipeline_uacc <= g_work_u[11:4];
                            pipeline_vacc <= g_work_v[11:4];
                            if ((g_filter_on == 1'b1)) begin
                                pipeline_filter <= 1'b1;
                                tmp1_ufilter = (u11(g_work_u[19:10]) + g_filterstrength);
                                tmp1_vfilter = (u11(g_work_v[19:10]) + g_filterstrength);
                                if ((tmp1_ufilter[10:2] <= {1'b0, g_filter_maxu})) begin
                                    pipeline_u11 <= tmp1_ufilter[9:2];
                                end
                                if ((tmp1_vfilter[10:2] <= {1'b0, g_filter_maxv})) begin
                                    pipeline_v11 <= tmp1_vfilter[9:2];
                                end
                            end
                        end
                    end
                end
                S_WAITIMING: begin
                    if ((((clk2xindex == 1'b0) & (g_tt_pending == 1'b0)) & ((g_drawtiming + 4) >= g_targettiming))) begin
                        g_state <= S_IDLE;
                        done <= 1'b1;
                    end
                end
            endcase
        end
    end

endmodule
`default_nettype wire
