// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_dma
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  iscolor,
   output dma_active,
   output sdma_active,
   output sdma_request,
   input  cpu_idle,
   output bus_read,
   output bus_write,
   output [1:0] bus_be,
   output [19:0] bus_addr,
   output [15:0] bus_datawrite,
   input  [15:0] bus_dataread,
   output [7:0] sounddmavalue,
   output sounddmach2,
   output sounddmach5,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  sleep_savestate,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [19:0] dma_src;
  wire [15:0] dma_dst;
  wire [15:0] dma_len;
  wire [7:0] dma_ctrl;
  wire dma_src_l_written;
  wire dma_src_m_written;
  wire dma_src_h_written;
  wire dma_dst_l_written;
  wire dma_dst_h_written;
  wire dma_len_l_written;
  wire dma_len_h_written;
  wire dma_ctrl_written;
  wire [19:0] sdma_src;
  wire [19:0] sdma_len;
  wire [7:0] sdma_ctrl;
  wire sdma_ctrl_written;
  wire [119:0] reg_wired_or;
  wire [2:0] state;
  wire dmaon;
  wire [2:0] waitcnt;
  wire [19:0] sdma_src_work;
  wire [19:0] sdma_len_work;
  wire [9:0] sdmaslow;
  wire sdma_requestintern;
  wire [127:0] ss_wired_or;
  wire [59:0] ss_dma;
  wire [59:0] ss_dma_back;
  wire [59:0] ss_sounddma;
  wire [59:0] ss_sounddma_back;
  wire [7:0] gh_ireg_dma_src_l__bus_dout ;
  wire [7:0] gh_ireg_dma_src_l__dout ;
  wire [7:0] n13970;
  wire [7:0] gh_ireg_dma_src_m__bus_dout ;
  wire [7:0] gh_ireg_dma_src_m__dout ;
  wire [7:0] n13973;
  wire [7:0] gh_ireg_dma_src_h__bus_dout ;
  wire [3:0] gh_ireg_dma_src_h__dout ;
  wire [3:0] n13976;
  wire [7:0] gh_ireg_dma_dst_l__bus_dout ;
  wire [7:0] gh_ireg_dma_dst_l__dout ;
  wire [7:0] n13979;
  wire [7:0] gh_ireg_dma_dst_h__bus_dout ;
  wire [7:0] gh_ireg_dma_dst_h__dout ;
  wire [7:0] n13982;
  wire [7:0] gh_ireg_dma_len_l__bus_dout ;
  wire [7:0] gh_ireg_dma_len_l__dout ;
  wire [7:0] n13985;
  wire [7:0] gh_ireg_dma_len_h__bus_dout ;
  wire [7:0] gh_ireg_dma_len_h__dout ;
  wire [7:0] n13988;
  wire [7:0] gh_ireg_dma_ctrl__bus_dout ;
  wire [7:0] gh_ireg_dma_ctrl__dout ;
  wire [7:0] gh_ireg_sdma_src_l__bus_dout ;
  wire [7:0] gh_ireg_sdma_src_l__dout ;
  wire gh_ireg_sdma_src_l__written ;
  wire [7:0] n13993;
  wire [7:0] gh_ireg_sdma_src_m__bus_dout ;
  wire [7:0] gh_ireg_sdma_src_m__dout ;
  wire gh_ireg_sdma_src_m__written ;
  wire [7:0] n13996;
  wire [7:0] gh_ireg_sdma_src_h__bus_dout ;
  wire [3:0] gh_ireg_sdma_src_h__dout ;
  wire gh_ireg_sdma_src_h__written ;
  wire [3:0] n13999;
  wire [7:0] gh_ireg_sdma_len_l__bus_dout ;
  wire [7:0] gh_ireg_sdma_len_l__dout ;
  wire gh_ireg_sdma_len_l__written ;
  wire [7:0] n14002;
  wire [7:0] gh_ireg_sdma_len_m__bus_dout ;
  wire [7:0] gh_ireg_sdma_len_m__dout ;
  wire gh_ireg_sdma_len_m__written ;
  wire [7:0] n14005;
  wire [7:0] gh_ireg_sdma_len_h__bus_dout ;
  wire [3:0] gh_ireg_sdma_len_h__dout ;
  wire gh_ireg_sdma_len_h__written ;
  wire [3:0] n14008;
  wire [7:0] gh_ireg_sdma_ctrl__bus_dout ;
  wire [7:0] gh_ireg_sdma_ctrl__dout ;
  wire [7:0] n14015;
  wire [7:0] n14016;
  wire [7:0] n14017;
  wire [7:0] n14018;
  wire [7:0] n14019;
  wire [7:0] n14020;
  wire [7:0] n14021;
  wire [7:0] n14022;
  wire [7:0] n14023;
  wire [7:0] n14024;
  wire [7:0] n14025;
  wire [7:0] n14026;
  wire [7:0] n14027;
  wire [7:0] n14028;
  wire [7:0] n14029;
  wire [7:0] n14030;
  wire [7:0] n14031;
  wire [7:0] n14032;
  wire [7:0] n14033;
  wire [7:0] n14034;
  wire [7:0] n14035;
  wire [7:0] n14036;
  wire [7:0] n14037;
  wire [7:0] n14038;
  wire [7:0] n14039;
  wire [7:0] n14040;
  wire [7:0] n14041;
  wire [7:0] n14042;
  wire [7:0] n14043;
  wire n14046;
  localparam [1:0] n14048 = 2'b11;
  wire [63:0] n14052;
  wire [63:0] n14053;
  wire [63:0] n14054;
  wire [63:0] gh_iss_dma__bus_dout ;
  wire [63:0] gh_iss_sounddma__bus_dout ;
  wire n14065;
  wire [6:0] n14066;
  wire [6:0] n14067;
  wire [6:0] n14068;
  wire [7:0] n14069;
  wire [7:0] n14070;
  wire [3:0] n14071;
  wire [3:0] n14072;
  wire [3:0] n14073;
  wire [6:0] n14074;
  wire [6:0] n14075;
  wire [6:0] n14076;
  wire [7:0] n14077;
  wire [7:0] n14078;
  wire [6:0] n14079;
  wire [6:0] n14080;
  wire [6:0] n14081;
  wire [7:0] n14082;
  wire [7:0] n14083;
  wire [18:0] n14084;
  wire [18:0] n14085;
  wire [18:0] n14086;
  wire [14:0] n14087;
  wire [14:0] n14088;
  wire [14:0] n14089;
  wire [14:0] n14090;
  wire [14:0] n14091;
  wire [14:0] n14092;
  wire n14093;
  wire n14094;
  wire n14095;
  wire n14096;
  wire n14097;
  wire n14098;
  wire n14099;
  wire n14100;
  wire [30:0] n14101;
  wire n14103;
  wire [3:0] n14104;
  wire n14106;
  wire n14107;
  wire n14109;
  wire n14116;
  wire n14117;
  wire n14119;
  wire n14121;
  wire n14123;
  wire n14124;
  wire n14125;
  wire n14126;
  wire n14127;
  wire [2:0] n14128;
  wire n14129;
  wire n14130;
  wire n14131;
  wire [2:0] n14132;
  wire n14133;
  wire n14134;
  wire n14135;
  wire [1:0] n14136;
  wire [2:0] n14138;
  wire [4:0] n14139;
  wire [7:0] n14140;
  wire n14141;
  wire n14142;
  wire n14143;
  wire n14144;
  wire [30:0] n14145;
  wire n14147;
  wire n14151;
  wire n14152;
  wire n14153;
  wire [6:0] n14154;
  wire [7:0] n14159;
  wire [7:0] n14160;
  wire n14161;
  wire [19:0] n14162;
  wire n14163;
  wire [19:0] n14164;
  wire n14165;
  wire [9:0] n14166;
  wire [15:0] n14167;
  wire [15:0] n14168;
  wire [19:0] n14169;
  wire [7:0] n14170;
  wire [19:0] n14171;
  wire [19:0] n14172;
  wire [7:0] n14173;
  wire n14174;
  wire [9:0] n14176;
  wire [1:0] n14177;
  wire [30:0] n14178;
  wire n14180;
  wire n14183;
  wire n14185;
  wire [30:0] n14186;
  wire n14188;
  wire n14191;
  wire n14193;
  wire [30:0] n14194;
  wire n14196;
  wire n14199;
  wire n14201;
  wire [30:0] n14202;
  wire n14204;
  wire n14207;
  wire n14209;
  wire [3:0] n14210;
  reg n14212;
  wire [9:0] n14215;
  wire n14219;
  wire n14220;
  wire n14223;
  wire n14226;
  wire [2:0] n14227;
  wire n14229;
  wire [31:0] n14230;
  wire n14232;
  wire [31:0] n14233;
  wire [31:0] n14235;
  wire [2:0] n14236;
  wire [2:0] n14238;
  wire [2:0] n14239;
  wire n14241;
  wire [3:0] n14242;
  wire n14244;
  wire n14247;
  wire [19:0] n14248;
  wire n14250;
  wire [3:0] n14251;
  wire n14253;
  wire [19:0] n14255;
  wire n14258;
  wire [19:0] n14259;
  wire [15:0] n14260;
  wire [15:0] n14262;
  wire n14263;
  wire [19:0] n14265;
  wire [15:0] n14267;
  wire [19:0] n14269;
  wire [15:0] n14271;
  wire [19:0] n14272;
  wire [15:0] n14273;
  wire [30:0] n14274;
  wire n14276;
  wire [2:0] n14279;
  wire n14281;
  wire n14284;
  wire [19:0] n14286;
  wire n14287;
  wire [19:0] n14289;
  wire [19:0] n14291;
  wire [19:0] n14292;
  wire n14294;
  wire [7:0] n14295;
  wire n14296;
  wire n14297;
  wire n14298;
  wire [30:0] n14299;
  wire n14301;
  wire n14302;
  wire n14304;
  wire n14305;
  wire n14308;
  wire n14309;
  wire n14310;
  wire [19:0] n14311;
  wire n14312;
  wire [19:0] n14313;
  wire n14315;
  wire [6:0] n14316;
  reg n14320;
  reg n14324;
  reg n14327;
  reg [19:0] n14329;
  reg [15:0] n14331;
  reg [7:0] n14333;
  reg n14336;
  reg n14339;
  wire n14340;
  wire [19:0] n14341;
  reg [19:0] n14343;
  wire n14344;
  wire [15:0] n14345;
  reg [15:0] n14347;
  wire n14348;
  wire [15:0] n14349;
  reg [15:0] n14351;
  reg n14353;
  wire n14354;
  reg n14356;
  reg [2:0] n14362;
  reg n14365;
  reg [2:0] n14367;
  reg [19:0] n14369;
  reg [19:0] n14371;
  reg n14374;
  wire n14375;
  wire n14377;
  wire n14379;
  wire [19:0] n14380;
  wire [15:0] n14381;
  wire [7:0] n14382;
  wire n14384;
  wire n14386;
  wire n14387;
  wire [19:0] n14388;
  wire [19:0] n14389;
  wire n14390;
  wire [15:0] n14391;
  wire [15:0] n14392;
  wire n14393;
  wire [15:0] n14394;
  wire [15:0] n14395;
  wire n14396;
  wire n14397;
  wire n14398;
  wire [2:0] n14399;
  wire n14400;
  wire [2:0] n14401;
  wire [19:0] n14402;
  wire [19:0] n14403;
  wire n14404;
  wire [9:0] n14405;
  wire n14406;
  wire n14410;
  wire n14412;
  wire n14415;
  wire [19:0] n14417;
  wire [15:0] n14418;
  wire [7:0] n14419;
  wire n14421;
  wire n14424;
  wire [19:0] n14426;
  wire [15:0] n14427;
  wire [15:0] n14428;
  wire [6:0] n14429;
  wire [5:0] n14430;
  wire [6:0] n14431;
  wire [6:0] n14432;
  wire n14433;
  wire n14434;
  wire [6:0] n14435;
  wire [6:0] n14436;
  wire [6:0] n14437;
  wire n14438;
  wire n14439;
  wire [2:0] n14442;
  wire n14444;
  wire [2:0] n14445;
  wire [19:0] n14446;
  wire [19:0] n14447;
  wire [9:0] n14449;
  wire n14451;
  wire [7:0] n14464;
  wire [7:0] n14466;
  wire [19:0] n14519;
  wire [19:0] n14520;
  wire [119:0] n14521;
  wire [127:0] n14522;
  wire [59:0] n14523;
  wire [59:0] n14524;
  wire n14525;
  reg n14526;
  wire n14527;
  reg n14528;
  wire n14529;
  reg n14530;
  wire [19:0] n14531;
  reg [19:0] n14532;
  wire [15:0] n14533;
  reg [15:0] n14534;
  wire [7:0] n14535;
  reg [7:0] n14536;
  wire n14537;
  reg n14538;
  wire n14539;
  reg n14540;
  wire [19:0] n14541;
  reg [19:0] n14542;
  wire [15:0] n14543;
  reg [15:0] n14544;
  wire [15:0] n14545;
  reg [15:0] n14546;
  wire [7:0] n14547;
  reg [7:0] n14548;
  wire [7:0] n14549;
  reg [7:0] n14550;
  wire [2:0] n14551;
  reg [2:0] n14552;
  wire n14553;
  reg n14554;
  wire [2:0] n14555;
  reg [2:0] n14556;
  wire [19:0] n14557;
  reg [19:0] n14558;
  wire [19:0] n14559;
  reg [19:0] n14560;
  wire [9:0] n14561;
  reg [9:0] n14562;
  wire n14563;
  reg n14564;
  assign dma_active = dmaon;
  assign sdma_active = n14526;
  assign sdma_request = n14046;
  assign bus_read = n14528;
  assign bus_write = n14530;
  assign bus_be = n14048;
  assign bus_addr = n14532;
  assign bus_datawrite = n14534;
  assign sounddmavalue = n14536;
  assign sounddmach2 = n14538;
  assign sounddmach5 = n14540;
  assign regbus_dout = n14043;
  assign ssbus_dout = n14054;
  assign dma_src = n14542;
  assign dma_dst = n14544;
  assign dma_len = n14546;
  assign dma_ctrl = n14548;
  assign sdma_src = n14519;
  assign sdma_len = n14520;
  assign sdma_ctrl = n14550;
  assign reg_wired_or = n14521;
  assign state = n14552;
  assign dmaon = n14554;
  assign waitcnt = n14556;
  assign sdma_src_work = n14558;
  assign sdma_len_work = n14560;
  assign sdmaslow = n14562;
  assign sdma_requestintern = n14564;
  assign ss_wired_or = n14522;
  assign ss_dma_back = n14523;
  assign ss_sounddma_back = n14524;
  wsu_ereg_126 ireg_dma_src_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n13970),
    .bus_dout(gh_ireg_dma_src_l__bus_dout ),
    .dout(),
    .written(dma_src_l_written));
  assign n13970 = dma_src[7:0];
  wsu_ereg_125 ireg_dma_src_m (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n13973),
    .bus_dout(gh_ireg_dma_src_m__bus_dout ),
    .dout(),
    .written(dma_src_m_written));
  assign n13973 = dma_src[15:8];
  wsu_ereg_124 ireg_dma_src_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n13976),
    .bus_dout(gh_ireg_dma_src_h__bus_dout ),
    .dout(),
    .written(dma_src_h_written));
  assign n13976 = dma_src[19:16];
  wsu_ereg_123 ireg_dma_dst_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n13979),
    .bus_dout(gh_ireg_dma_dst_l__bus_dout ),
    .dout(),
    .written(dma_dst_l_written));
  assign n13979 = dma_dst[7:0];
  wsu_ereg_122 ireg_dma_dst_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n13982),
    .bus_dout(gh_ireg_dma_dst_h__bus_dout ),
    .dout(),
    .written(dma_dst_h_written));
  assign n13982 = dma_dst[15:8];
  wsu_ereg_121 ireg_dma_len_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n13985),
    .bus_dout(gh_ireg_dma_len_l__bus_dout ),
    .dout(),
    .written(dma_len_l_written));
  assign n13985 = dma_len[7:0];
  wsu_ereg_120 ireg_dma_len_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n13988),
    .bus_dout(gh_ireg_dma_len_h__bus_dout ),
    .dout(),
    .written(dma_len_h_written));
  assign n13988 = dma_len[15:8];
  wsu_ereg_119 ireg_dma_ctrl (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(dma_ctrl),
    .bus_dout(gh_ireg_dma_ctrl__bus_dout ),
    .dout(),
    .written(dma_ctrl_written));
  wsu_ereg_118 ireg_sdma_src_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n13993),
    .bus_dout(gh_ireg_sdma_src_l__bus_dout ),
    .dout(gh_ireg_sdma_src_l__dout ),
    .written());
  assign n13993 = sdma_src_work[7:0];
  wsu_ereg_117 ireg_sdma_src_m (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n13996),
    .bus_dout(gh_ireg_sdma_src_m__bus_dout ),
    .dout(gh_ireg_sdma_src_m__dout ),
    .written());
  assign n13996 = sdma_src_work[15:8];
  wsu_ereg_116 ireg_sdma_src_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n13999),
    .bus_dout(gh_ireg_sdma_src_h__bus_dout ),
    .dout(gh_ireg_sdma_src_h__dout ),
    .written());
  assign n13999 = sdma_src_work[19:16];
  wsu_ereg_115 ireg_sdma_len_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n14002),
    .bus_dout(gh_ireg_sdma_len_l__bus_dout ),
    .dout(gh_ireg_sdma_len_l__dout ),
    .written());
  assign n14002 = sdma_len_work[7:0];
  wsu_ereg_114 ireg_sdma_len_m (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n14005),
    .bus_dout(gh_ireg_sdma_len_m__bus_dout ),
    .dout(gh_ireg_sdma_len_m__dout ),
    .written());
  assign n14005 = sdma_len_work[15:8];
  wsu_ereg_113 ireg_sdma_len_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n14008),
    .bus_dout(gh_ireg_sdma_len_h__bus_dout ),
    .dout(gh_ireg_sdma_len_h__dout ),
    .written());
  assign n14008 = sdma_len_work[19:16];
  wsu_ereg_112 ireg_sdma_ctrl (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(sdma_ctrl),
    .bus_dout(gh_ireg_sdma_ctrl__bus_dout ),
    .dout(),
    .written(sdma_ctrl_written));
  assign n14015 = reg_wired_or[119:112];
  assign n14016 = reg_wired_or[111:104];
  assign n14017 = n14015 | n14016;
  assign n14018 = reg_wired_or[103:96];
  assign n14019 = n14017 | n14018;
  assign n14020 = reg_wired_or[95:88];
  assign n14021 = n14019 | n14020;
  assign n14022 = reg_wired_or[87:80];
  assign n14023 = n14021 | n14022;
  assign n14024 = reg_wired_or[79:72];
  assign n14025 = n14023 | n14024;
  assign n14026 = reg_wired_or[71:64];
  assign n14027 = n14025 | n14026;
  assign n14028 = reg_wired_or[63:56];
  assign n14029 = n14027 | n14028;
  assign n14030 = reg_wired_or[55:48];
  assign n14031 = n14029 | n14030;
  assign n14032 = reg_wired_or[47:40];
  assign n14033 = n14031 | n14032;
  assign n14034 = reg_wired_or[39:32];
  assign n14035 = n14033 | n14034;
  assign n14036 = reg_wired_or[31:24];
  assign n14037 = n14035 | n14036;
  assign n14038 = reg_wired_or[23:16];
  assign n14039 = n14037 | n14038;
  assign n14040 = reg_wired_or[15:8];
  assign n14041 = n14039 | n14040;
  assign n14042 = reg_wired_or[7:0];
  assign n14043 = n14041 | n14042;
  assign n14046 = 1'b1 ? sdma_requestintern : 1'b0;
  assign n14052 = ss_wired_or[127:64];
  assign n14053 = ss_wired_or[63:0];
  assign n14054 = n14052 | n14053;
  wsu_ereg_ss_10 iss_dma (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_dma_back),
    .bus_dout(gh_iss_dma__bus_dout ),
    .dout(ss_dma));
  wsu_ereg_ss_9 iss_sounddma (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_sounddma_back),
    .bus_dout(gh_iss_sounddma__bus_dout ),
    .dout(ss_sounddma));
  assign n14065 = ~sleep_savestate;
  assign n14066 = regbus_din[7:1];
  assign n14067 = dma_src[7:1];
  assign n14068 = dma_src_l_written ? n14066 : n14067;
  assign n14069 = dma_src[15:8];
  assign n14070 = dma_src_m_written ? regbus_din : n14069;
  assign n14071 = regbus_din[3:0];
  assign n14072 = dma_src[19:16];
  assign n14073 = dma_src_h_written ? n14071 : n14072;
  assign n14074 = regbus_din[7:1];
  assign n14075 = dma_dst[7:1];
  assign n14076 = dma_dst_l_written ? n14074 : n14075;
  assign n14077 = dma_dst[15:8];
  assign n14078 = dma_dst_h_written ? regbus_din : n14077;
  assign n14079 = regbus_din[7:1];
  assign n14080 = dma_len[7:1];
  assign n14081 = dma_len_l_written ? n14079 : n14080;
  assign n14082 = dma_len[15:8];
  assign n14083 = dma_len_h_written ? regbus_din : n14082;
  assign n14084 = {n14073, n14070, n14068};
  assign n14085 = dma_src[19:1];
  assign n14086 = n14065 ? n14084 : n14085;
  assign n14087 = {n14078, n14076};
  assign n14088 = dma_dst[15:1];
  assign n14089 = n14065 ? n14087 : n14088;
  assign n14090 = {n14083, n14081};
  assign n14091 = dma_len[15:1];
  assign n14092 = n14065 ? n14090 : n14091;
  assign n14093 = ~dmaon;
  assign n14094 = n14093 & dma_ctrl_written;
  assign n14095 = ~sleep_savestate;
  assign n14096 = n14095 & n14094;
  assign n14097 = iscolor & n14096;
  assign n14098 = regbus_din[7];
  assign n14099 = regbus_din[6];
  assign n14100 = regbus_din[7];
  assign n14101 = {15'b0, dma_len};  // uext
  assign n14103 = $unsigned(n14101) > $unsigned(31'b0000000000000000000000000000000);
  assign n14104 = dma_src[19:16];
  assign n14106 = n14104 != 4'b0001;
  assign n14107 = n14106 & n14103;
  assign n14109 = n14107 ? n14098 : 1'b0;
  assign n14116 = n14100 ? n14109 : n14098;
  assign n14117 = n14107 & n14100;
  assign n14119 = n14107 & n14100;
  assign n14121 = n14107 & n14100;
  assign n14123 = dma_ctrl[0];
  assign n14124 = n14097 ? n14099 : n14123;
  assign n14125 = dma_ctrl[7];
  assign n14126 = n14097 ? n14116 : n14125;
  assign n14127 = n14117 & n14097;
  assign n14128 = n14127 ? 3'b001 : state;
  assign n14129 = n14119 & n14097;
  assign n14130 = n14129 ? 1'b1 : dmaon;
  assign n14131 = n14121 & n14097;
  assign n14132 = n14131 ? 3'b000 : waitcnt;
  assign n14133 = ~sleep_savestate;
  assign n14134 = n14133 & sdma_ctrl_written;
  assign n14135 = iscolor & n14134;
  assign n14136 = regbus_din[7:6];
  assign n14138 = {n14136, 1'b0};
  assign n14139 = regbus_din[4:0];
  assign n14140 = {n14138, n14139};
  assign n14141 = sdma_ctrl[7];
  assign n14142 = ~n14141;
  assign n14143 = regbus_din[7];
  assign n14144 = n14143 & n14142;
  assign n14145 = {11'b0, sdma_len};  // uext
  assign n14147 = n14145 == 31'b0000000000000000000000000000000;
  assign n14151 = n14140[7];
  assign n14152 = n14147 & n14144;
  assign n14153 = n14152 ? 1'b0 : n14151;
  assign n14154 = n14140[6:0];
  assign n14159 = {n14153, n14154};
  assign n14160 = n14135 ? n14159 : sdma_ctrl;
  assign n14161 = n14144 & n14135;
  assign n14162 = n14161 ? sdma_src : sdma_src_work;
  assign n14163 = n14144 & n14135;
  assign n14164 = n14163 ? sdma_len : sdma_len_work;
  assign n14165 = n14144 & n14135;
  assign n14166 = n14165 ? 10'b0000000000 : sdmaslow;
  assign n14167 = ss_dma[15:0];
  assign n14168 = ss_dma[31:16];
  assign n14169 = ss_dma[51:32];
  assign n14170 = ss_dma[59:52];
  assign n14171 = ss_sounddma[19:0];
  assign n14172 = ss_sounddma[51:32];
  assign n14173 = ss_sounddma[59:52];
  assign n14174 = sdma_ctrl[7];
  assign n14176 = sdmaslow + 10'b0000000001;
  assign n14177 = sdma_ctrl[1:0];
  assign n14178 = {21'b0, sdmaslow};  // uext
  assign n14180 = $unsigned(n14178) >= $unsigned(31'b0000000000000000000001011111111);
  assign n14183 = n14180 ? 1'b1 : 1'b0;
  assign n14185 = n14177 == 2'b00;
  assign n14186 = {21'b0, sdmaslow};  // uext
  assign n14188 = $unsigned(n14186) >= $unsigned(31'b0000000000000000000000111111111);
  assign n14191 = n14188 ? 1'b1 : 1'b0;
  assign n14193 = n14177 == 2'b01;
  assign n14194 = {21'b0, sdmaslow};  // uext
  assign n14196 = $unsigned(n14194) >= $unsigned(31'b0000000000000000000000011111111);
  assign n14199 = n14196 ? 1'b1 : 1'b0;
  assign n14201 = n14177 == 2'b10;
  assign n14202 = {21'b0, sdmaslow};  // uext
  assign n14204 = $unsigned(n14202) >= $unsigned(31'b0000000000000000000000001111111);
  assign n14207 = n14204 ? 1'b1 : 1'b0;
  assign n14209 = n14177 == 2'b11;
  assign n14210 = {n14209, n14201, n14193, n14185};
  always @*
    case (n14210)
      4'b1000: n14212 = n14207;
      4'b0100: n14212 = n14199;
      4'b0010: n14212 = n14191;
      4'b0001: n14212 = n14183;
      default: n14212 = 1'b0;
    endcase
  assign n14215 = n14212 ? 10'b0000000000 : n14176;
  assign n14219 = n14212 & n14174;
  assign n14220 = n14219 ? 1'b1 : sdma_requestintern;
  assign n14223 = cpu_idle | 1'b0;
  assign n14226 = n14223 & sdma_requestintern;
  assign n14227 = n14226 ? 3'b101 : n14128;
  assign n14229 = state == 3'b000;
  assign n14230 = {29'b0, waitcnt};  // uext
  assign n14232 = $signed(n14230) < $signed(32'b00000000000000000000000000000100);
  assign n14233 = {29'b0, waitcnt};  // uext
  assign n14235 = n14233 + 32'b00000000000000000000000000000001;
  assign n14236 = n14235[2:0];  // trunc
  assign n14238 = n14232 ? n14128 : 3'b010;
  assign n14239 = n14232 ? n14236 : n14132;
  assign n14241 = state == 3'b001;
  assign n14242 = dma_src[19:16];
  assign n14244 = n14242 != 4'b0001;
  assign n14247 = n14244 ? 1'b1 : 1'b0;
  assign n14248 = n14244 ? dma_src : n14532;
  assign n14250 = state == 3'b010;
  assign n14251 = dma_src[19:16];
  assign n14253 = n14251 != 4'b0001;
  assign n14255 = {4'b0000, dma_dst};
  assign n14258 = n14253 ? 1'b1 : 1'b0;
  assign n14259 = n14253 ? n14255 : n14532;
  assign n14260 = n14253 ? bus_dataread : n14534;
  assign n14262 = dma_len - 16'b0000000000000010;
  assign n14263 = dma_ctrl[0];
  assign n14265 = dma_src - 20'b00000000000000000010;
  assign n14267 = dma_dst - 16'b0000000000000010;
  assign n14269 = dma_src + 20'b00000000000000000010;
  assign n14271 = dma_dst + 16'b0000000000000010;
  assign n14272 = n14263 ? n14265 : n14269;
  assign n14273 = n14263 ? n14267 : n14271;
  assign n14274 = {15'b0, dma_len};  // uext
  assign n14276 = n14274 == 31'b0000000000000000000000000000010;
  assign n14279 = n14276 ? 3'b100 : 3'b010;
  assign n14281 = state == 3'b011;
  assign n14284 = state == 3'b100;
  assign n14286 = sdma_len_work - 20'b00000000000000000001;
  assign n14287 = sdma_ctrl[6];
  assign n14289 = sdma_src_work - 20'b00000000000000000001;
  assign n14291 = sdma_src_work + 20'b00000000000000000001;
  assign n14292 = n14287 ? n14289 : n14291;
  assign n14294 = state == 3'b101;
  assign n14295 = bus_dataread[7:0];
  assign n14296 = sdma_ctrl[4];
  assign n14297 = ~n14296;
  assign n14298 = sdma_ctrl[4];
  assign n14299 = {11'b0, sdma_len_work};  // uext
  assign n14301 = n14299 == 31'b0000000000000000000000000000000;
  assign n14302 = sdma_ctrl[3];
  assign n14304 = n14160[7];
  assign n14305 = n14302 ? n14304 : 1'b0;
  assign n14308 = n14160[7];
  assign n14309 = n14301 ? n14305 : n14308;
  assign n14310 = n14302 & n14301;
  assign n14311 = n14310 ? sdma_src : n14162;
  assign n14312 = n14302 & n14301;
  assign n14313 = n14312 ? sdma_len : n14164;
  assign n14315 = state == 3'b110;
  assign n14316 = {n14315, n14294, n14284, n14281, n14250, n14241, n14229};
  always @*
    case (n14316)
      7'b1000000: n14320 = 1'b0;
      7'b0100000: n14320 = 1'b1;
      7'b0010000: n14320 = n14526;
      7'b0001000: n14320 = n14526;
      7'b0000100: n14320 = n14526;
      7'b0000010: n14320 = n14526;
      7'b0000001: n14320 = n14526;
      default: n14320 = 1'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14324 = 1'b0;
      7'b0100000: n14324 = 1'b1;
      7'b0010000: n14324 = 1'b0;
      7'b0001000: n14324 = 1'b0;
      7'b0000100: n14324 = n14247;
      7'b0000010: n14324 = 1'b0;
      7'b0000001: n14324 = 1'b0;
      default: n14324 = 1'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14327 = 1'b0;
      7'b0100000: n14327 = 1'b0;
      7'b0010000: n14327 = 1'b0;
      7'b0001000: n14327 = n14258;
      7'b0000100: n14327 = 1'b0;
      7'b0000010: n14327 = 1'b0;
      7'b0000001: n14327 = 1'b0;
      default: n14327 = 1'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14329 = n14532;
      7'b0100000: n14329 = sdma_src_work;
      7'b0010000: n14329 = n14532;
      7'b0001000: n14329 = n14259;
      7'b0000100: n14329 = n14248;
      7'b0000010: n14329 = n14532;
      7'b0000001: n14329 = n14532;
      default: n14329 = 20'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14331 = n14534;
      7'b0100000: n14331 = n14534;
      7'b0010000: n14331 = n14534;
      7'b0001000: n14331 = n14260;
      7'b0000100: n14331 = n14534;
      7'b0000010: n14331 = n14534;
      7'b0000001: n14331 = n14534;
      default: n14331 = 16'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14333 = n14295;
      7'b0100000: n14333 = n14536;
      7'b0010000: n14333 = n14536;
      7'b0001000: n14333 = n14536;
      7'b0000100: n14333 = n14536;
      7'b0000010: n14333 = n14536;
      7'b0000001: n14333 = n14536;
      default: n14333 = 8'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14336 = n14297;
      7'b0100000: n14336 = 1'b0;
      7'b0010000: n14336 = 1'b0;
      7'b0001000: n14336 = 1'b0;
      7'b0000100: n14336 = 1'b0;
      7'b0000010: n14336 = 1'b0;
      7'b0000001: n14336 = 1'b0;
      default: n14336 = 1'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14339 = n14298;
      7'b0100000: n14339 = 1'b0;
      7'b0010000: n14339 = 1'b0;
      7'b0001000: n14339 = 1'b0;
      7'b0000100: n14339 = 1'b0;
      7'b0000010: n14339 = 1'b0;
      7'b0000001: n14339 = 1'b0;
      default: n14339 = 1'bX;
    endcase
  assign n14340 = dma_src[0];
  assign n14341 = {n14086, n14340};
  always @*
    case (n14316)
      7'b1000000: n14343 = n14341;
      7'b0100000: n14343 = n14341;
      7'b0010000: n14343 = n14341;
      7'b0001000: n14343 = n14272;
      7'b0000100: n14343 = n14341;
      7'b0000010: n14343 = n14341;
      7'b0000001: n14343 = n14341;
      default: n14343 = 20'bX;
    endcase
  assign n14344 = dma_dst[0];
  assign n14345 = {n14089, n14344};
  always @*
    case (n14316)
      7'b1000000: n14347 = n14345;
      7'b0100000: n14347 = n14345;
      7'b0010000: n14347 = n14345;
      7'b0001000: n14347 = n14273;
      7'b0000100: n14347 = n14345;
      7'b0000010: n14347 = n14345;
      7'b0000001: n14347 = n14345;
      default: n14347 = 16'bX;
    endcase
  assign n14348 = dma_len[0];
  assign n14349 = {n14092, n14348};
  always @*
    case (n14316)
      7'b1000000: n14351 = n14349;
      7'b0100000: n14351 = n14349;
      7'b0010000: n14351 = n14349;
      7'b0001000: n14351 = n14262;
      7'b0000100: n14351 = n14349;
      7'b0000010: n14351 = n14349;
      7'b0000001: n14351 = n14349;
      default: n14351 = 16'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14353 = n14126;
      7'b0100000: n14353 = n14126;
      7'b0010000: n14353 = 1'b0;
      7'b0001000: n14353 = n14126;
      7'b0000100: n14353 = n14126;
      7'b0000010: n14353 = n14126;
      7'b0000001: n14353 = n14126;
      default: n14353 = 1'bX;
    endcase
  assign n14354 = n14160[7];
  always @*
    case (n14316)
      7'b1000000: n14356 = n14309;
      7'b0100000: n14356 = n14354;
      7'b0010000: n14356 = n14354;
      7'b0001000: n14356 = n14354;
      7'b0000100: n14356 = n14354;
      7'b0000010: n14356 = n14354;
      7'b0000001: n14356 = n14354;
      default: n14356 = 1'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14362 = 3'b000;
      7'b0100000: n14362 = 3'b110;
      7'b0010000: n14362 = 3'b000;
      7'b0001000: n14362 = n14279;
      7'b0000100: n14362 = 3'b011;
      7'b0000010: n14362 = n14238;
      7'b0000001: n14362 = n14227;
      default: n14362 = 3'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14365 = n14130;
      7'b0100000: n14365 = n14130;
      7'b0010000: n14365 = 1'b0;
      7'b0001000: n14365 = n14130;
      7'b0000100: n14365 = n14130;
      7'b0000010: n14365 = n14130;
      7'b0000001: n14365 = n14130;
      default: n14365 = 1'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14367 = n14132;
      7'b0100000: n14367 = n14132;
      7'b0010000: n14367 = n14132;
      7'b0001000: n14367 = n14132;
      7'b0000100: n14367 = n14132;
      7'b0000010: n14367 = n14239;
      7'b0000001: n14367 = n14132;
      default: n14367 = 3'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14369 = n14311;
      7'b0100000: n14369 = n14292;
      7'b0010000: n14369 = n14162;
      7'b0001000: n14369 = n14162;
      7'b0000100: n14369 = n14162;
      7'b0000010: n14369 = n14162;
      7'b0000001: n14369 = n14162;
      default: n14369 = 20'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14371 = n14313;
      7'b0100000: n14371 = n14286;
      7'b0010000: n14371 = n14164;
      7'b0001000: n14371 = n14164;
      7'b0000100: n14371 = n14164;
      7'b0000010: n14371 = n14164;
      7'b0000001: n14371 = n14164;
      default: n14371 = 20'bX;
    endcase
  always @*
    case (n14316)
      7'b1000000: n14374 = 1'b0;
      7'b0100000: n14374 = n14220;
      7'b0010000: n14374 = n14220;
      7'b0001000: n14374 = n14220;
      7'b0000100: n14374 = n14220;
      7'b0000010: n14374 = n14220;
      7'b0000001: n14374 = n14220;
      default: n14374 = 1'bX;
    endcase
  assign n14375 = ce ? n14320 : n14526;
  assign n14377 = ce ? n14324 : 1'b0;
  assign n14379 = ce ? n14327 : 1'b0;
  assign n14380 = ce ? n14329 : n14532;
  assign n14381 = ce ? n14331 : n14534;
  assign n14382 = ce ? n14333 : n14536;
  assign n14384 = ce ? n14336 : 1'b0;
  assign n14386 = ce ? n14339 : 1'b0;
  assign n14387 = dma_src[0];
  assign n14388 = {n14086, n14387};
  assign n14389 = ce ? n14343 : n14388;
  assign n14390 = dma_dst[0];
  assign n14391 = {n14089, n14390};
  assign n14392 = ce ? n14347 : n14391;
  assign n14393 = dma_len[0];
  assign n14394 = {n14092, n14393};
  assign n14395 = ce ? n14351 : n14394;
  assign n14396 = ce ? n14353 : n14126;
  assign n14397 = n14160[7];
  assign n14398 = ce ? n14356 : n14397;
  assign n14399 = ce ? n14362 : n14128;
  assign n14400 = ce ? n14365 : n14130;
  assign n14401 = ce ? n14367 : n14132;
  assign n14402 = ce ? n14369 : n14162;
  assign n14403 = ce ? n14371 : n14164;
  assign n14404 = n14174 & ce;
  assign n14405 = n14404 ? n14215 : n14166;
  assign n14406 = ce ? n14374 : sdma_requestintern;
  assign n14410 = reset ? 1'b0 : n14375;
  assign n14412 = reset ? 1'b0 : n14377;
  assign n14415 = reset ? 1'b0 : n14379;
  assign n14417 = reset ? n14532 : n14380;
  assign n14418 = reset ? n14534 : n14381;
  assign n14419 = reset ? n14536 : n14382;
  assign n14421 = reset ? 1'b0 : n14384;
  assign n14424 = reset ? 1'b0 : n14386;
  assign n14426 = reset ? n14169 : n14389;
  assign n14427 = reset ? n14168 : n14392;
  assign n14428 = reset ? n14167 : n14395;
  assign n14429 = n14170[6:0];
  assign n14430 = dma_ctrl[6:1];
  assign n14431 = {n14430, n14124};
  assign n14432 = reset ? n14429 : n14431;
  assign n14433 = n14170[7];
  assign n14434 = reset ? n14433 : n14396;
  assign n14435 = n14173[6:0];
  assign n14436 = n14160[6:0];
  assign n14437 = reset ? n14435 : n14436;
  assign n14438 = n14173[7];
  assign n14439 = reset ? n14438 : n14398;
  assign n14442 = reset ? 3'b000 : n14399;
  assign n14444 = reset ? 1'b0 : n14400;
  assign n14445 = reset ? n14132 : n14401;
  assign n14446 = reset ? n14172 : n14402;
  assign n14447 = reset ? n14171 : n14403;
  assign n14449 = reset ? 10'b0000000000 : n14405;
  assign n14451 = reset ? 1'b0 : n14406;
  assign n14464 = {n14434, n14432};
  assign n14466 = {n14439, n14437};
  assign n14519 = {gh_ireg_sdma_src_h__dout , gh_ireg_sdma_src_m__dout , gh_ireg_sdma_src_l__dout };
  assign n14520 = {gh_ireg_sdma_len_h__dout , gh_ireg_sdma_len_m__dout , gh_ireg_sdma_len_l__dout };
  assign n14521 = {gh_ireg_dma_src_l__bus_dout , gh_ireg_dma_src_m__bus_dout , gh_ireg_dma_src_h__bus_dout , gh_ireg_dma_dst_l__bus_dout , gh_ireg_dma_dst_h__bus_dout , gh_ireg_dma_len_l__bus_dout , gh_ireg_dma_len_h__bus_dout , gh_ireg_dma_ctrl__bus_dout , gh_ireg_sdma_src_l__bus_dout , gh_ireg_sdma_src_m__bus_dout , gh_ireg_sdma_src_h__bus_dout , gh_ireg_sdma_len_l__bus_dout , gh_ireg_sdma_len_m__bus_dout , gh_ireg_sdma_len_h__bus_dout , gh_ireg_sdma_ctrl__bus_dout };
  assign n14522 = {gh_iss_dma__bus_dout , gh_iss_sounddma__bus_dout };
  assign n14523 = {dma_ctrl, dma_src, dma_dst, dma_len};
  assign n14524 = {sdma_ctrl, sdma_src_work, 12'b000000000000, sdma_len_work};
  assign n14525 = ws_step ? n14410 : n14526;
  always @(posedge clk)
    n14526 <= n14525;
  initial
    n14526 = 1'b0;
  assign n14527 = ws_step ? n14412 : n14528;
  always @(posedge clk)
    n14528 <= n14527;
  initial
    n14528 = 1'b0;
  assign n14529 = ws_step ? n14415 : n14530;
  always @(posedge clk)
    n14530 <= n14529;
  initial
    n14530 = 1'b0;
  assign n14531 = ws_step ? n14417 : n14532;
  always @(posedge clk)
    n14532 <= n14531;
  initial
    n14532 = 20'b00000000000000000000;
  assign n14533 = ws_step ? n14418 : n14534;
  always @(posedge clk)
    n14534 <= n14533;
  initial
    n14534 = 16'b0000000000000000;
  assign n14535 = ws_step ? n14419 : n14536;
  always @(posedge clk)
    n14536 <= n14535;
  assign n14537 = ws_step ? n14421 : n14538;
  always @(posedge clk)
    n14538 <= n14537;
  initial
    n14538 = 1'b0;
  assign n14539 = ws_step ? n14424 : n14540;
  always @(posedge clk)
    n14540 <= n14539;
  initial
    n14540 = 1'b0;
  assign n14541 = ws_step ? n14426 : dma_src;
  always @(posedge clk)
    n14542 <= n14541;
  initial
    n14542 = 20'b00000000000000000000;
  assign n14543 = ws_step ? n14427 : dma_dst;
  always @(posedge clk)
    n14544 <= n14543;
  initial
    n14544 = 16'b0000000000000000;
  assign n14545 = ws_step ? n14428 : dma_len;
  always @(posedge clk)
    n14546 <= n14545;
  initial
    n14546 = 16'b0000000000000000;
  assign n14547 = ws_step ? n14464 : dma_ctrl;
  always @(posedge clk)
    n14548 <= n14547;
  initial
    n14548 = 8'b00000000;
  assign n14549 = ws_step ? n14466 : sdma_ctrl;
  always @(posedge clk)
    n14550 <= n14549;
  initial
    n14550 = 8'b00000000;
  assign n14551 = ws_step ? n14442 : state;
  always @(posedge clk)
    n14552 <= n14551;
  assign n14553 = ws_step ? n14444 : dmaon;
  always @(posedge clk)
    n14554 <= n14553;
  initial
    n14554 = 1'b0;
  assign n14555 = ws_step ? n14445 : waitcnt;
  always @(posedge clk)
    n14556 <= n14555;
  assign n14557 = ws_step ? n14446 : sdma_src_work;
  always @(posedge clk)
    n14558 <= n14557;
  initial
    n14558 = 20'b00000000000000000000;
  assign n14559 = ws_step ? n14447 : sdma_len_work;
  always @(posedge clk)
    n14560 <= n14559;
  initial
    n14560 = 20'b00000000000000000000;
  assign n14561 = ws_step ? n14449 : sdmaslow;
  always @(posedge clk)
    n14562 <= n14561;
  assign n14563 = ws_step ? n14451 : sdma_requestintern;
  always @(posedge clk)
    n14564 <= n14563;
endmodule
