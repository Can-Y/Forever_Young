// SPDX-License-Identifier: GPL-2.0-only
// PSX_MiSTer (63e2dd67), AX7020 GPU migration. See ../SOURCES.csv and ../LICENSE.
`default_nettype none
module psx_gpu_rect
  (input wire clk2x,
   input wire clk2xindex,
   input wire ce,
   input wire reset,
   input wire reproduciblegputiming,
   output wire error,
   input wire drawpixelsmask,
   input wire interlaceddrawing,
   input wire activelinelsb,
   input wire [10:0] drawingoffsetx,
   input wire [10:0] drawingoffsety,
   input wire [9:0] drawingarealeft,
   input wire [9:0] drawingarearight,
   input wire [8:0] drawingareatop,
   input wire [8:0] drawingareabottom,
   input wire fifoout_idle,
   input wire pipeline_busy,
   input wire pipeline_stall,
   output wire pipeline_new,
   output wire pipeline_texture,
   output wire pipeline_transparent,
   output wire pipeline_rawtexture,
   output wire [9:0] pipeline_x,
   output wire [8:0] pipeline_y,
   output wire [7:0] pipeline_cr,
   output wire [7:0] pipeline_cg,
   output wire [7:0] pipeline_cb,
   output wire [7:0] pipeline_u,
   output wire [7:0] pipeline_v,
   input wire proc_idle,
   input wire fifo_valid,
   input wire [31:0] fifo_data,
   output wire requestfifo,
   output wire done,
   output wire cmddone,
   output wire requestvramenable,
   output wire [9:0] requestvramxpos,
   output wire [8:0] requestvramypos,
   output wire [10:0] requestvramsize,
   input wire requestvramidle,
   input wire requestvramdone,
   output wire textpalnew,
   output wire [9:0] textpalx,
   output wire [8:0] textpaly,
   output wire vramlineena,
   output wire [9:0] vramlineaddr);
  reg [3:0] state;
  wire [31:0] drawtiming;
  wire [31:0] targettiming;
  reg rec_texture;
  reg [1:0] rec_size;
  reg rec_transparency;
  reg rec_rawtexture;
  reg [23:0] rec_color;
  reg [11:0] rec_posx;
  reg [9:0] rec_sizex;
  reg [8:0] rec_sizey;
  reg [7:0] rec_u;
  reg [11:0] xpos;
  reg [11:0] ypos;
  reg [9:0] xcnt;
  reg [8:0] ycnt;
  reg [7:0] uwork;
  reg [7:0] vwork;
  wire firstpixel;
  reg [19:0] timeout;
  wire n60;
  wire n62;
  wire n63;
  wire n65;
  wire n66;
  wire n67;
  wire n71;
  wire n72;
  wire n73;
  wire n74;
  wire n75;
  wire [9:0] n77;
  wire n79;
  wire n80;
  wire n81;
  wire n82;
  wire [9:0] n83;
  wire [8:0] n85;
  wire n87;
  wire n88;
  wire n89;
  wire n90;
  wire [8:0] n91;
  wire [10:0] n94;
  wire n96;
  wire n97;
  wire n98;
  wire n99;
  wire [10:0] n100;
  wire n104;
  wire n105;
  wire [9:0] n107;
  wire n109;
  wire [9:0] n110;
  wire n124;
  wire [3:0] n126;
  wire n127;
  wire n129;
  wire [31:0] n131;
  wire [31:0] n132;
  wire n134;
  wire [31:0] n135;
  wire n137;
  wire [31:0] n138;
  wire [31:0] n140;
  wire [19:0] n141;
  wire n144;
  wire n147;
  wire [3:0] n149;
  wire [19:0] n150;
  wire n152;
  wire n155;
  wire [3:0] n157;
  wire [19:0] n159;
  wire n160;
  wire [2:0] n161;
  wire n163;
  wire n164;
  wire n165;
  wire [1:0] n166;
  wire n167;
  wire n168;
  wire [23:0] n169;
  wire [3:0] n171;
  wire n172;
  wire [1:0] n173;
  wire n174;
  wire n175;
  wire [23:0] n176;
  wire n178;
  wire n180;
  wire n182;
  wire n184;
  wire [2:0] n185;
  reg [9:0] n189;
  reg [8:0] n193;
  wire [11:0] n194;
  wire [10:0] n195;
  wire [11:0] n197;
  wire [11:0] n198;
  wire [11:0] n199;
  wire [10:0] n200;
  wire [11:0] n202;
  wire [11:0] n203;
  wire [10:0] n204;
  wire [11:0] n205;
  wire [10:0] n206;
  wire [11:0] n207;
  wire n209;
  wire n212;
  wire [3:0] n215;
  wire n217;
  wire [3:0] n219;
  wire n221;
  wire [3:0] n222;
  wire [11:0] n223;
  wire [11:0] n224;
  wire n228;
  wire [7:0] n229;
  wire [7:0] n230;
  wire [7:0] n231;
  wire [5:0] n232;
  wire [9:0] n234;
  wire [8:0] n235;
  wire n237;
  wire n240;
  wire [3:0] n243;
  wire n245;
  wire n248;
  wire [9:0] n250;
  wire [8:0] n252;
  wire [3:0] n253;
  wire [7:0] n254;
  wire [7:0] n255;
  wire [7:0] n256;
  wire n258;
  wire [9:0] n259;
  wire [8:0] n260;
  wire n263;
  wire [3:0] n265;
  wire [9:0] n266;
  wire [8:0] n267;
  wire n269;
  wire n270;
  wire [18:0] n271;
  wire [18:0] n272;
  wire [18:0] n273;
  wire [22:0] n274;
  wire [22:0] n277;
  wire [30:0] n278;
  wire [31:0] n279;
  wire [31:0] n281;
  wire [30:0] n282;
  wire [31:0] n283;
  wire [18:0] n284;
  wire [18:0] n285;
  wire [18:0] n286;
  wire [22:0] n287;
  wire [22:0] n290;
  wire [30:0] n291;
  wire [31:0] n292;
  wire [31:0] n294;
  wire [30:0] n295;
  wire [31:0] n296;
  wire [31:0] n297;
  wire [30:0] n298;
  wire [11:0] n300;
  wire [30:0] n301;
  wire [11:0] n303;
  wire n304;
  wire [30:0] n305;
  wire [11:0] n307;
  wire [11:0] n308;
  wire [11:0] n309;
  wire [11:0] n310;
  wire [11:0] n312;
  wire [11:0] n314;
  wire [11:0] n315;
  wire [7:0] n316;
  wire [7:0] n317;
  wire [7:0] n318;
  wire [7:0] n319;
  wire [9:0] n320;
  wire [30:0] n321;
  wire [11:0] n323;
  wire [31:0] n324;
  wire [30:0] n325;
  wire [31:0] n326;
  wire n327;
  wire [30:0] n328;
  wire [11:0] n330;
  wire [11:0] n331;
  wire [11:0] n332;
  wire [11:0] n333;
  wire [11:0] n335;
  wire [11:0] n337;
  wire n338;
  wire n339;
  wire n340;
  wire [11:0] n342;
  wire [11:0] n344;
  wire [11:0] n345;
  wire [11:0] n346;
  wire [11:0] n347;
  wire [7:0] n348;
  wire [7:0] n349;
  wire [8:0] n350;
  wire n352;
  wire n354;
  wire n355;
  wire [30:0] n356;
  wire [11:0] n358;
  wire n359;
  wire n360;
  wire [30:0] n361;
  wire [11:0] n363;
  wire n364;
  wire n365;
  wire n367;
  wire [3:0] n370;
  wire n371;
  wire [3:0] n374;
  wire n375;
  wire [3:0] n376;
  wire n378;
  wire n379;
  wire n380;
  wire [3:0] n382;
  wire n384;
  wire n385;
  wire n386;
  wire [3:0] n388;
  wire n390;
  wire n392;
  wire n393;
  wire n394;
  wire n395;
  wire n396;
  wire n397;
  wire [9:0] n399;
  wire [11:0] n401;
  wire [7:0] n403;
  wire [9:0] n405;
  wire n406;
  wire [11:0] n408;
  wire [30:0] n409;
  wire [11:0] n411;
  wire n412;
  wire n413;
  wire [1:0] n416;
  wire [8:0] n419;
  wire [8:0] n420;
  wire [11:0] n422;
  wire [11:0] n423;
  wire [7:0] n425;
  wire [7:0] n426;
  wire [8:0] n428;
  wire [8:0] n429;
  wire n430;
  wire [11:0] n432;
  wire [11:0] n433;
  wire [30:0] n434;
  wire [11:0] n436;
  wire n437;
  wire n438;
  wire n440;
  wire [3:0] n443;
  wire n444;
  wire [3:0] n446;
  wire n447;
  wire [3:0] n448;
  wire [11:0] n449;
  wire [9:0] n451;
  wire [7:0] n452;
  wire n453;
  wire [3:0] n454;
  wire [11:0] n455;
  wire [11:0] n456;
  wire [9:0] n457;
  wire [8:0] n458;
  wire [7:0] n459;
  wire [7:0] n460;
  wire [30:0] n462;
  wire [11:0] n464;
  wire n465;
  wire [30:0] n466;
  wire [11:0] n468;
  wire n469;
  wire n470;
  wire [30:0] n471;
  wire [11:0] n473;
  wire n474;
  wire n475;
  wire [30:0] n476;
  wire [11:0] n478;
  wire n479;
  wire n480;
  wire [9:0] n481;
  wire [8:0] n482;
  wire [7:0] n483;
  wire [7:0] n484;
  wire [7:0] n485;
  wire n488;
  wire n490;
  wire n492;
  wire n494;
  wire [9:0] n496;
  wire [8:0] n498;
  wire [7:0] n500;
  wire [7:0] n502;
  wire [7:0] n504;
  wire [7:0] n506;
  wire [7:0] n508;
  wire n510;
  wire n512;
  wire n514;
  wire n516;
  wire [9:0] n518;
  wire [8:0] n520;
  wire [7:0] n522;
  wire [7:0] n524;
  wire [7:0] n526;
  wire [7:0] n528;
  wire [7:0] n530;
  wire n531;
  wire n532;
  wire [11:0] n533;
  wire n534;
  wire [9:0] n535;
  wire n536;
  wire [7:0] n537;
  wire n538;
  wire n540;
  wire n542;
  wire n543;
  wire n544;
  wire n546;
  wire [3:0] n549;
  wire n550;
  wire [3:0] n551;
  wire n553;
  wire n554;
  wire [31:0] n556;
  wire n557;
  wire n558;
  wire n560;
  wire [3:0] n562;
  wire n564;
  wire [9:0] n565;
  reg n568;
  reg n572;
  reg n576;
  reg n580;
  reg [9:0] n584;
  reg [8:0] n588;
  reg [7:0] n592;
  reg [7:0] n596;
  reg [7:0] n600;
  reg [7:0] n604;
  reg [7:0] n608;
  reg n611;
  reg n614;
  reg n618;
  reg [9:0] n622;
  reg [8:0] n626;
  reg [3:0] n629;
  reg [31:0] n632;
  reg [31:0] n634;
  reg n636;
  reg [1:0] n638;
  reg n640;
  reg n642;
  reg [23:0] n644;
  reg [11:0] n646;
  reg [9:0] n648;
  reg [8:0] n650;
  reg [7:0] n652;
  reg [11:0] n654;
  reg [11:0] n656;
  reg [9:0] n659;
  reg [8:0] n662;
  reg [7:0] n664;
  reg [7:0] n666;
  reg n669;
  wire n686;
  wire n687;
  wire n688;
  wire n689;
  wire n690;
  wire [9:0] n691;
  wire [8:0] n692;
  wire [7:0] n693;
  wire [7:0] n694;
  wire [7:0] n695;
  wire [7:0] n696;
  wire [7:0] n697;
  wire n698;
  wire n699;
  wire n700;
  wire [9:0] n701;
  wire [8:0] n702;
  wire [3:0] n703;
  wire [31:0] n704;
  wire [31:0] n705;
  wire n706;
  wire [1:0] n707;
  wire n708;
  wire n709;
  wire [23:0] n710;
  wire [11:0] n711;
  wire [9:0] n712;
  wire [8:0] n713;
  wire [7:0] n714;
  wire [11:0] n715;
  wire [11:0] n716;
  wire [9:0] n717;
  wire [8:0] n718;
  wire [7:0] n719;
  wire [7:0] n720;
  wire n721;
  wire [19:0] n722;
  wire n731;
  wire n732;
  wire n733;
  wire n734;
  wire n735;
  wire [9:0] n736;
  wire [8:0] n737;
  wire [7:0] n738;
  wire [7:0] n739;
  wire [7:0] n740;
  wire [7:0] n741;
  wire [7:0] n742;
  wire n743;
  wire n744;
  wire n745;
  wire [9:0] n746;
  wire [8:0] n747;
  wire [3:0] n749;
  wire [31:0] n750;
  wire [31:0] n751;
  wire n752;
  wire [1:0] n753;
  wire n754;
  wire n755;
  wire [23:0] n756;
  wire [11:0] n757;
  wire [9:0] n758;
  wire [8:0] n759;
  wire [7:0] n760;
  wire [11:0] n761;
  wire [11:0] n762;
  wire [9:0] n763;
  wire [8:0] n764;
  wire [7:0] n765;
  wire [7:0] n766;
  wire n767;
  wire [19:0] n768;
  reg n823;
  reg n824;
  reg n825;
  reg n826;
  reg n827;
  reg [9:0] n828;
  reg [8:0] n829;
  reg [7:0] n830;
  reg [7:0] n831;
  reg [7:0] n832;
  reg [7:0] n833;
  reg [7:0] n834;
  reg n835;
  reg n836;
  reg n837;
  reg [9:0] n838;
  reg [8:0] n839;
  reg [3:0] n840;
  reg [31:0] n841;
  reg [31:0] n842;
  reg n843;
  reg [1:0] n844;
  reg n845;
  reg n846;
  reg [23:0] n847;
  reg [11:0] n848;
  reg [9:0] n849;
  reg [8:0] n850;
  reg [7:0] n851;
  reg [11:0] n852;
  reg [11:0] n853;
  reg [9:0] n854;
  reg [8:0] n855;
  reg [7:0] n856;
  reg [7:0] n857;
  reg n858;
  reg [19:0] n859;
  assign error = n823; //(module output)
  assign pipeline_new = n824; //(module output)
  assign pipeline_texture = n825; //(module output)
  assign pipeline_transparent = n826; //(module output)
  assign pipeline_rawtexture = n827; //(module output)
  assign pipeline_x = n828; //(module output)
  assign pipeline_y = n829; //(module output)
  assign pipeline_cr = n830; //(module output)
  assign pipeline_cg = n831; //(module output)
  assign pipeline_cb = n832; //(module output)
  assign pipeline_u = n833; //(module output)
  assign pipeline_v = n834; //(module output)
  assign requestfifo = n67; //(module output)
  assign done = n835; //(module output)
  assign cmddone = n836; //(module output)
  assign requestvramenable = n75; //(module output)
  assign requestvramxpos = n83; //(module output)
  assign requestvramypos = n91; //(module output)
  assign requestvramsize = n100; //(module output)
  assign textpalnew = n837; //(module output)
  assign textpalx = n838; //(module output)
  assign textpaly = n839; //(module output)
  assign vramlineena = n105; //(module output)
  assign vramlineaddr = n110; //(module output)
  always @*
    state = n840; // (isignal)
  initial
    state = 4'b0000;
  assign drawtiming = n841; // (signal)
  assign targettiming = n842; // (signal)
  always @*
    rec_texture = n843; // (isignal)
  initial
    rec_texture = 1'b0;
  always @*
    rec_size = n844; // (isignal)
  initial
    rec_size = 2'b00;
  always @*
    rec_transparency = n845; // (isignal)
  initial
    rec_transparency = 1'b0;
  always @*
    rec_rawtexture = n846; // (isignal)
  initial
    rec_rawtexture = 1'b0;
  always @*
    rec_color = n847; // (isignal)
  initial
    rec_color = 24'b000000000000000000000000;
  always @*
    rec_posx = n848; // (isignal)
  initial
    rec_posx = 12'b000000000000;
  always @*
    rec_sizex = n849; // (isignal)
  initial
    rec_sizex = 10'b0000000000;
  always @*
    rec_sizey = n850; // (isignal)
  initial
    rec_sizey = 9'b000000000;
  always @*
    rec_u = n851; // (isignal)
  initial
    rec_u = 8'b00000000;
  always @*
    xpos = n852; // (isignal)
  initial
    xpos = 12'b000000000000;
  always @*
    ypos = n853; // (isignal)
  initial
    ypos = 12'b000000000000;
  always @*
    xcnt = n854; // (isignal)
  initial
    xcnt = 10'b0000000000;
  always @*
    ycnt = n855; // (isignal)
  initial
    ycnt = 9'b000000000;
  always @*
    uwork = n856; // (isignal)
  initial
    uwork = 8'b00000000;
  always @*
    vwork = n857; // (isignal)
  initial
    vwork = 8'b00000000;
  assign firstpixel = n858; // (signal)
  always @*
    timeout = n859; // (isignal)
  initial
    timeout = 20'b00000000000000000000;
  assign n60 = state == 4'b0001;
  assign n62 = state == 4'b0010;
  assign n63 = n60 | n62;
  assign n65 = state == 4'b0011;
  assign n66 = n63 | n65;
  assign n67 = n66 ? 1'b1 : 1'b0;
  assign n71 = state == 4'b0110;
  assign n72 = requestvramidle & n71;
  assign n73 = ~pipeline_stall;
  assign n74 = n73 & n72;
  assign n75 = n74 ? 1'b1 : 1'b0;
  assign n77 = xpos[9:0]; // extract
  assign n79 = state == 4'b0110;
  assign n80 = requestvramidle & n79;
  assign n81 = ~pipeline_stall;
  assign n82 = n81 & n80;
  assign n83 = n82 ? n77 : 10'b0000000000;
  assign n85 = ypos[8:0]; // extract
  assign n87 = state == 4'b0110;
  assign n88 = requestvramidle & n87;
  assign n89 = ~pipeline_stall;
  assign n90 = n89 & n88;
  assign n91 = n90 ? n85 : 9'b000000000;
  assign n94 = {1'b0, rec_sizex};
  assign n96 = state == 4'b0110;
  assign n97 = requestvramidle & n96;
  assign n98 = ~pipeline_stall;
  assign n99 = n98 & n97;
  assign n100 = n99 ? n94 : 11'b00000000000;
  assign n104 = state == 4'b1000;
  assign n105 = n104 ? 1'b1 : 1'b0;
  assign n107 = xpos[9:0]; // extract
  assign n109 = state == 4'b1000;
  assign n110 = n109 ? n107 : 10'b0000000000;
  assign n124 = state == 4'b0111;
  assign n126 = n127 ? 4'b1000 : state;
  assign n127 = requestvramdone & n124;
  assign n129 = state != 4'b0000;
  assign n131 = drawtiming + 32'b00000000000000000000000000000001;
  assign n132 = n129 ? n131 : drawtiming;
  assign n134 = state == 4'b0000;
  assign n135 = {12'b0, timeout};  // uext
  assign n137 = $signed(n135) < $signed(32'b00000000000011111111111111111111);
  assign n138 = {12'b0, timeout};  // uext
  assign n140 = n138 + 32'b00000000000000000000000000000001;
  assign n141 = n140[19:0];  // trunc
  assign n144 = n137 ? 1'b0 : 1'b1;
  assign n147 = n137 ? 1'b0 : 1'b1;
  assign n149 = n137 ? n126 : 4'b0000;
  assign n150 = n137 ? n141 : timeout;
  assign n152 = n134 ? 1'b0 : n144;
  assign n155 = n134 ? 1'b0 : n147;
  assign n157 = n134 ? n126 : n149;
  assign n159 = n134 ? 20'b00000000000000000000 : n150;
  assign n160 = fifo_valid & proc_idle;
  assign n161 = fifo_data[31:29]; // extract
  assign n163 = n161 == 3'b011;
  assign n164 = n163 & n160;
  assign n165 = fifo_data[26]; // extract
  assign n166 = fifo_data[28:27]; // extract
  assign n167 = fifo_data[25]; // extract
  assign n168 = fifo_data[24]; // extract
  assign n169 = fifo_data[23:0]; // extract
  assign n171 = n164 ? 4'b0001 : n157;
  assign n172 = n164 ? n165 : rec_texture;
  assign n173 = n164 ? n166 : rec_size;
  assign n174 = n164 ? n167 : rec_transparency;
  assign n175 = n164 ? n168 : rec_rawtexture;
  assign n176 = n164 ? n169 : rec_color;
  assign n178 = state == 4'b0000;
  assign n180 = rec_size == 2'b01;
  assign n182 = rec_size == 2'b10;
  assign n184 = rec_size == 2'b11;
  assign n185 = {n184, n182, n180};
  always @*
    case (n185)
      3'b100: n189 = 10'b0000010000;
      3'b010: n189 = 10'b0000001000;
      3'b001: n189 = 10'b0000000001;
      default: n189 = rec_sizex;
    endcase
  always @*
    case (n185)
      3'b100: n193 = 9'b000010000;
      3'b010: n193 = 9'b000001000;
      3'b001: n193 = 9'b000000001;
      default: n193 = rec_sizey;
    endcase
  assign n194 = {{1{drawingoffsetx[10]}}, drawingoffsetx}; // sext
  assign n195 = fifo_data[10:0]; // extract
  assign n197 = {1'b0, n195};
  assign n198 = n194 + n197;
  assign n199 = {{1{drawingoffsety[10]}}, drawingoffsety}; // sext
  assign n200 = fifo_data[26:16]; // extract
  assign n202 = {1'b0, n200};
  assign n203 = n199 + n202;
  assign n204 = n198[10:0]; // extract
  assign n205 = {{1{n204[10]}}, n204}; // sext
  assign n206 = n203[10:0]; // extract
  assign n207 = {{1{n206[10]}}, n206}; // sext
  assign n209 = rec_size == 2'b00;
  assign n212 = n209 ? 1'b0 : 1'b1;
  assign n215 = n209 ? 4'b0011 : 4'b0100;
  assign n217 = rec_texture ? 1'b0 : n212;
  assign n219 = rec_texture ? 4'b0010 : n215;
  assign n221 = fifo_valid ? n217 : 1'b0;
  assign n222 = fifo_valid ? n219 : n157;
  assign n223 = fifo_valid ? n205 : rec_posx;
  assign n224 = fifo_valid ? n207 : ypos;
  assign n228 = state == 4'b0001;
  assign n229 = fifo_data[7:0]; // extract
  assign n230 = fifo_data[15:8]; // extract
  assign n231 = fifo_data[7:0]; // extract
  assign n232 = fifo_data[21:16]; // extract
  assign n234 = {n232, 4'b0000};
  assign n235 = fifo_data[30:22]; // extract
  assign n237 = rec_size == 2'b00;
  assign n240 = n237 ? 1'b0 : 1'b1;
  assign n243 = n237 ? 4'b0011 : 4'b0100;
  assign n245 = fifo_valid ? n240 : 1'b0;
  assign n248 = fifo_valid ? 1'b1 : 1'b0;
  assign n250 = fifo_valid ? n234 : 10'b0000000000;
  assign n252 = fifo_valid ? n235 : 9'b000000000;
  assign n253 = fifo_valid ? n243 : n157;
  assign n254 = fifo_valid ? n231 : rec_u;
  assign n255 = fifo_valid ? n229 : uwork;
  assign n256 = fifo_valid ? n230 : vwork;
  assign n258 = state == 4'b0010;
  assign n259 = fifo_data[9:0]; // extract
  assign n260 = fifo_data[24:16]; // extract
  assign n263 = fifo_valid ? 1'b1 : 1'b0;
  assign n265 = fifo_valid ? 4'b0100 : n157;
  assign n266 = fifo_valid ? n259 : rec_sizex;
  assign n267 = fifo_valid ? n260 : rec_sizey;
  assign n269 = state == 4'b0011;
  assign n270 = rec_transparency | rec_texture;
  assign n271 = {9'b0, rec_sizex};  // uext
  assign n272 = {10'b0, rec_sizey};  // uext
  assign n273 = n271 * n272; // umul
  assign n274 = {4'b0, n273};  // uext
  assign n277 = n274 * 23'b00000000000000000000100; // umul
  assign n278 = {8'b0, n277};  // uext
  assign n279 = {1'b0, n278};  // uext
  assign n281 = 32'b00000000000000000000000000110010 + n279;
  assign n282 = n281[30:0];  // trunc
  assign n283 = {1'b0, n282};  // uext
  assign n284 = {9'b0, rec_sizex};  // uext
  assign n285 = {10'b0, rec_sizey};  // uext
  assign n286 = n284 * n285; // umul
  assign n287 = {4'b0, n286};  // uext
  assign n290 = n287 * 23'b00000000000000000000010; // umul
  assign n291 = {8'b0, n290};  // uext
  assign n292 = {1'b0, n291};  // uext
  assign n294 = 32'b00000000000000000000000000110010 + n292;
  assign n295 = n294[30:0];  // trunc
  assign n296 = {1'b0, n295};  // uext
  assign n297 = n270 ? n283 : n296;
  assign n298 = {21'b0, rec_sizex};  // uext
  assign n300 = n298[11:0];  // trunc
  assign n301 = {21'b0, drawingarealeft};  // uext
  assign n303 = n301[11:0];  // trunc
  assign n304 = $signed(rec_posx) < $signed(n303);
  assign n305 = {21'b0, drawingarealeft};  // uext
  assign n307 = n305[11:0];  // trunc
  assign n308 = n307 - rec_posx;
  assign n309 = n300 - n308;
  assign n310 = n304 ? n309 : n300;
  assign n312 = n304 ? n308 : 12'b000000000000;
  assign n314 = rec_posx + n312;
  assign n315 = rec_posx + n312;
  assign n316 = n312[7:0]; // extract
  assign n317 = uwork + n316;
  assign n318 = n312[7:0]; // extract
  assign n319 = rec_u + n318;
  assign n320 = n310[9:0]; // extract
  assign n321 = {22'b0, rec_sizey};  // uext
  assign n323 = n321[11:0];  // trunc
  assign n324 = {{20{ypos[11]}}, ypos}; // sext
  assign n325 = {22'b0, drawingareatop};  // uext
  assign n326 = {1'b0, n325};  // uext
  assign n327 = $signed(n324) < $signed(n326);
  assign n328 = {22'b0, drawingareatop};  // uext
  assign n330 = n328[11:0];  // trunc
  assign n331 = n330 - ypos;
  assign n332 = n323 - n331;
  assign n333 = n327 ? n332 : n323;
  assign n335 = n327 ? n331 : 12'b000000000000;
  assign n337 = ypos + n335;
  assign n338 = n337[0]; // extract
  assign n339 = activelinelsb == n338;
  assign n340 = n339 & interlaceddrawing;
  assign n342 = n335 + 12'b000000000001;
  assign n344 = n333 - 12'b000000000001;
  assign n345 = n340 ? n344 : n333;
  assign n346 = n340 ? n342 : n335;
  assign n347 = ypos + n346;
  assign n348 = n346[7:0]; // extract
  assign n349 = vwork + n348;
  assign n350 = n345[8:0]; // extract
  assign n352 = $signed(n310) < $signed(12'b000000000001);
  assign n354 = $signed(n345) < $signed(12'b000000000001);
  assign n355 = n352 | n354;
  assign n356 = {21'b0, drawingarearight};  // uext
  assign n358 = n356[11:0];  // trunc
  assign n359 = $signed(rec_posx) > $signed(n358);
  assign n360 = n355 | n359;
  assign n361 = {22'b0, drawingareabottom};  // uext
  assign n363 = n361[11:0];  // trunc
  assign n364 = $signed(ypos) > $signed(n363);
  assign n365 = n360 | n364;
  assign n367 = reproduciblegputiming ? n155 : 1'b1;
  assign n370 = reproduciblegputiming ? 4'b1001 : 4'b0000;
  assign n371 = rec_transparency | drawpixelsmask;
  assign n374 = n371 ? 4'b0101 : 4'b1000;
  assign n375 = n365 ? n367 : n155;
  assign n376 = n365 ? n370 : n374;
  assign n378 = state == 4'b0100;
  assign n379 = ~pipeline_busy;
  assign n380 = fifoout_idle & n379;
  assign n382 = n380 ? 4'b0110 : n157;
  assign n384 = state == 4'b0101;
  assign n385 = ~pipeline_stall;
  assign n386 = requestvramidle & n385;
  assign n388 = n386 ? 4'b0111 : n157;
  assign n390 = state == 4'b0110;
  assign n392 = state == 4'b0111;
  assign n393 = ~pipeline_stall;
  assign n394 = ~firstpixel;
  assign n395 = ~pipeline_busy;
  assign n396 = n394 | n395;
  assign n397 = n396 & n393;
  assign n399 = xcnt + 10'b0000000001;
  assign n401 = xpos + 12'b000000000001;
  assign n403 = uwork + 8'b00000001;
  assign n405 = xcnt + 10'b0000000001;
  assign n406 = $unsigned(n405) >= $unsigned(rec_sizex);
  assign n408 = xpos + 12'b000000000001;
  assign n409 = {21'b0, drawingarearight};  // uext
  assign n411 = n409[11:0];  // trunc
  assign n412 = $signed(n408) > $signed(n411);
  assign n413 = n406 | n412;
  assign n416 = interlaceddrawing ? 2'b10 : 2'b01;
  assign n419 = {7'b0, n416};  // uext
  assign n420 = ycnt + n419;
  assign n422 = {10'b0, n416};  // uext
  assign n423 = ypos + n422;
  assign n425 = {6'b0, n416};  // uext
  assign n426 = vwork + n425;
  assign n428 = {7'b0, n416};  // uext
  assign n429 = ycnt + n428;
  assign n430 = $unsigned(n429) >= $unsigned(rec_sizey);
  assign n432 = {10'b0, n416};  // uext
  assign n433 = ypos + n432;
  assign n434 = {22'b0, drawingareabottom};  // uext
  assign n436 = n434[11:0];  // trunc
  assign n437 = $signed(n433) > $signed(n436);
  assign n438 = n430 | n437;
  assign n440 = reproduciblegputiming ? n155 : 1'b1;
  assign n443 = reproduciblegputiming ? 4'b1001 : 4'b0000;
  assign n444 = rec_transparency | drawpixelsmask;
  assign n446 = n444 ? 4'b0110 : n157;
  assign n447 = n531 ? n440 : n155;
  assign n448 = n438 ? n443 : n446;
  assign n449 = n438 ? n401 : rec_posx;
  assign n451 = n438 ? n399 : 10'b0000000000;
  assign n452 = n438 ? n403 : rec_u;
  assign n453 = n438 & n413;
  assign n454 = n532 ? n448 : n157;
  assign n455 = n413 ? n449 : n401;
  assign n456 = n534 ? n423 : ypos;
  assign n457 = n413 ? n451 : n399;
  assign n458 = n536 ? n420 : ycnt;
  assign n459 = n413 ? n452 : n403;
  assign n460 = n538 ? n426 : vwork;
  assign n462 = {21'b0, drawingarealeft};  // uext
  assign n464 = n462[11:0];  // trunc
  assign n465 = $signed(xpos) >= $signed(n464);
  assign n466 = {21'b0, drawingarearight};  // uext
  assign n468 = n466[11:0];  // trunc
  assign n469 = $signed(xpos) <= $signed(n468);
  assign n470 = n469 & n465;
  assign n471 = {22'b0, drawingareatop};  // uext
  assign n473 = n471[11:0];  // trunc
  assign n474 = $signed(ypos) >= $signed(n473);
  assign n475 = n474 & n470;
  assign n476 = {22'b0, drawingareabottom};  // uext
  assign n478 = n476[11:0];  // trunc
  assign n479 = $signed(ypos) <= $signed(n478);
  assign n480 = n479 & n475;
  assign n481 = xpos[9:0]; // extract
  assign n482 = ypos[8:0]; // extract
  assign n483 = rec_color[7:0]; // extract
  assign n484 = rec_color[15:8]; // extract
  assign n485 = rec_color[23:16]; // extract
  assign n488 = n480 ? 1'b1 : 1'b0;
  assign n490 = n480 ? rec_texture : 1'b0;
  assign n492 = n480 ? rec_transparency : 1'b0;
  assign n494 = n480 ? rec_rawtexture : 1'b0;
  assign n496 = n480 ? n481 : 10'b0000000000;
  assign n498 = n480 ? n482 : 9'b000000000;
  assign n500 = n480 ? n483 : 8'b00000000;
  assign n502 = n480 ? n484 : 8'b00000000;
  assign n504 = n480 ? n485 : 8'b00000000;
  assign n506 = n480 ? uwork : 8'b00000000;
  assign n508 = n480 ? vwork : 8'b00000000;
  assign n510 = n397 ? n488 : 1'b0;
  assign n512 = n397 ? n490 : 1'b0;
  assign n514 = n397 ? n492 : 1'b0;
  assign n516 = n397 ? n494 : 1'b0;
  assign n518 = n397 ? n496 : 10'b0000000000;
  assign n520 = n397 ? n498 : 9'b000000000;
  assign n522 = n397 ? n500 : 8'b00000000;
  assign n524 = n397 ? n502 : 8'b00000000;
  assign n526 = n397 ? n504 : 8'b00000000;
  assign n528 = n397 ? n506 : 8'b00000000;
  assign n530 = n397 ? n508 : 8'b00000000;
  assign n531 = n453 & n397;
  assign n532 = n413 & n397;
  assign n533 = n397 ? n455 : xpos;
  assign n534 = n413 & n397;
  assign n535 = n397 ? n457 : xcnt;
  assign n536 = n413 & n397;
  assign n537 = n397 ? n459 : uwork;
  assign n538 = n413 & n397;
  assign n540 = n397 ? 1'b0 : firstpixel;
  assign n542 = $unsigned(drawingarealeft) > $unsigned(drawingarearight);
  assign n543 = $unsigned(drawingareatop) > $unsigned(drawingareabottom);
  assign n544 = n542 | n543;
  assign n546 = reproduciblegputiming ? n447 : 1'b1;
  assign n549 = reproduciblegputiming ? 4'b1001 : 4'b0000;
  assign n550 = n544 ? n546 : n447;
  assign n551 = n544 ? n549 : n454;
  assign n553 = state == 4'b1000;
  assign n554 = ~clk2xindex;
  assign n556 = drawtiming + 32'b00000000000000000000000000000100;
  assign n557 = $unsigned(n556) >= $unsigned(targettiming);
  assign n558 = n557 & n554;
  assign n560 = n558 ? 1'b1 : n155;
  assign n562 = n558 ? 4'b0000 : n157;
  assign n564 = state == 4'b1001;
  assign n565 = {n564, n553, n392, n390, n384, n378, n269, n258, n228, n178};
  always @*
    case (n565)
      10'b1000000000: n568 = 1'b0;
      10'b0100000000: n568 = n510;
      10'b0010000000: n568 = 1'b0;
      10'b0001000000: n568 = 1'b0;
      10'b0000100000: n568 = 1'b0;
      10'b0000010000: n568 = 1'b0;
      10'b0000001000: n568 = 1'b0;
      10'b0000000100: n568 = 1'b0;
      10'b0000000010: n568 = 1'b0;
      10'b0000000001: n568 = 1'b0;
      default: n568 = 1'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n572 = 1'b0;
      10'b0100000000: n572 = n512;
      10'b0010000000: n572 = 1'b0;
      10'b0001000000: n572 = 1'b0;
      10'b0000100000: n572 = 1'b0;
      10'b0000010000: n572 = 1'b0;
      10'b0000001000: n572 = 1'b0;
      10'b0000000100: n572 = 1'b0;
      10'b0000000010: n572 = 1'b0;
      10'b0000000001: n572 = 1'b0;
      default: n572 = 1'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n576 = 1'b0;
      10'b0100000000: n576 = n514;
      10'b0010000000: n576 = 1'b0;
      10'b0001000000: n576 = 1'b0;
      10'b0000100000: n576 = 1'b0;
      10'b0000010000: n576 = 1'b0;
      10'b0000001000: n576 = 1'b0;
      10'b0000000100: n576 = 1'b0;
      10'b0000000010: n576 = 1'b0;
      10'b0000000001: n576 = 1'b0;
      default: n576 = 1'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n580 = 1'b0;
      10'b0100000000: n580 = n516;
      10'b0010000000: n580 = 1'b0;
      10'b0001000000: n580 = 1'b0;
      10'b0000100000: n580 = 1'b0;
      10'b0000010000: n580 = 1'b0;
      10'b0000001000: n580 = 1'b0;
      10'b0000000100: n580 = 1'b0;
      10'b0000000010: n580 = 1'b0;
      10'b0000000001: n580 = 1'b0;
      default: n580 = 1'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n584 = 10'b0000000000;
      10'b0100000000: n584 = n518;
      10'b0010000000: n584 = 10'b0000000000;
      10'b0001000000: n584 = 10'b0000000000;
      10'b0000100000: n584 = 10'b0000000000;
      10'b0000010000: n584 = 10'b0000000000;
      10'b0000001000: n584 = 10'b0000000000;
      10'b0000000100: n584 = 10'b0000000000;
      10'b0000000010: n584 = 10'b0000000000;
      10'b0000000001: n584 = 10'b0000000000;
      default: n584 = 10'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n588 = 9'b000000000;
      10'b0100000000: n588 = n520;
      10'b0010000000: n588 = 9'b000000000;
      10'b0001000000: n588 = 9'b000000000;
      10'b0000100000: n588 = 9'b000000000;
      10'b0000010000: n588 = 9'b000000000;
      10'b0000001000: n588 = 9'b000000000;
      10'b0000000100: n588 = 9'b000000000;
      10'b0000000010: n588 = 9'b000000000;
      10'b0000000001: n588 = 9'b000000000;
      default: n588 = 9'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n592 = 8'b00000000;
      10'b0100000000: n592 = n522;
      10'b0010000000: n592 = 8'b00000000;
      10'b0001000000: n592 = 8'b00000000;
      10'b0000100000: n592 = 8'b00000000;
      10'b0000010000: n592 = 8'b00000000;
      10'b0000001000: n592 = 8'b00000000;
      10'b0000000100: n592 = 8'b00000000;
      10'b0000000010: n592 = 8'b00000000;
      10'b0000000001: n592 = 8'b00000000;
      default: n592 = 8'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n596 = 8'b00000000;
      10'b0100000000: n596 = n524;
      10'b0010000000: n596 = 8'b00000000;
      10'b0001000000: n596 = 8'b00000000;
      10'b0000100000: n596 = 8'b00000000;
      10'b0000010000: n596 = 8'b00000000;
      10'b0000001000: n596 = 8'b00000000;
      10'b0000000100: n596 = 8'b00000000;
      10'b0000000010: n596 = 8'b00000000;
      10'b0000000001: n596 = 8'b00000000;
      default: n596 = 8'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n600 = 8'b00000000;
      10'b0100000000: n600 = n526;
      10'b0010000000: n600 = 8'b00000000;
      10'b0001000000: n600 = 8'b00000000;
      10'b0000100000: n600 = 8'b00000000;
      10'b0000010000: n600 = 8'b00000000;
      10'b0000001000: n600 = 8'b00000000;
      10'b0000000100: n600 = 8'b00000000;
      10'b0000000010: n600 = 8'b00000000;
      10'b0000000001: n600 = 8'b00000000;
      default: n600 = 8'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n604 = 8'b00000000;
      10'b0100000000: n604 = n528;
      10'b0010000000: n604 = 8'b00000000;
      10'b0001000000: n604 = 8'b00000000;
      10'b0000100000: n604 = 8'b00000000;
      10'b0000010000: n604 = 8'b00000000;
      10'b0000001000: n604 = 8'b00000000;
      10'b0000000100: n604 = 8'b00000000;
      10'b0000000010: n604 = 8'b00000000;
      10'b0000000001: n604 = 8'b00000000;
      default: n604 = 8'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n608 = 8'b00000000;
      10'b0100000000: n608 = n530;
      10'b0010000000: n608 = 8'b00000000;
      10'b0001000000: n608 = 8'b00000000;
      10'b0000100000: n608 = 8'b00000000;
      10'b0000010000: n608 = 8'b00000000;
      10'b0000001000: n608 = 8'b00000000;
      10'b0000000100: n608 = 8'b00000000;
      10'b0000000010: n608 = 8'b00000000;
      10'b0000000001: n608 = 8'b00000000;
      default: n608 = 8'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n611 = n560;
      10'b0100000000: n611 = n550;
      10'b0010000000: n611 = n155;
      10'b0001000000: n611 = n155;
      10'b0000100000: n611 = n155;
      10'b0000010000: n611 = n375;
      10'b0000001000: n611 = n155;
      10'b0000000100: n611 = n155;
      10'b0000000010: n611 = n155;
      10'b0000000001: n611 = n155;
      default: n611 = 1'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n614 = 1'b0;
      10'b0100000000: n614 = 1'b0;
      10'b0010000000: n614 = 1'b0;
      10'b0001000000: n614 = 1'b0;
      10'b0000100000: n614 = 1'b0;
      10'b0000010000: n614 = 1'b0;
      10'b0000001000: n614 = n263;
      10'b0000000100: n614 = n245;
      10'b0000000010: n614 = n221;
      10'b0000000001: n614 = 1'b0;
      default: n614 = 1'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n618 = 1'b0;
      10'b0100000000: n618 = 1'b0;
      10'b0010000000: n618 = 1'b0;
      10'b0001000000: n618 = 1'b0;
      10'b0000100000: n618 = 1'b0;
      10'b0000010000: n618 = 1'b0;
      10'b0000001000: n618 = 1'b0;
      10'b0000000100: n618 = n248;
      10'b0000000010: n618 = 1'b0;
      10'b0000000001: n618 = 1'b0;
      default: n618 = 1'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n622 = 10'b0000000000;
      10'b0100000000: n622 = 10'b0000000000;
      10'b0010000000: n622 = 10'b0000000000;
      10'b0001000000: n622 = 10'b0000000000;
      10'b0000100000: n622 = 10'b0000000000;
      10'b0000010000: n622 = 10'b0000000000;
      10'b0000001000: n622 = 10'b0000000000;
      10'b0000000100: n622 = n250;
      10'b0000000010: n622 = 10'b0000000000;
      10'b0000000001: n622 = 10'b0000000000;
      default: n622 = 10'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n626 = 9'b000000000;
      10'b0100000000: n626 = 9'b000000000;
      10'b0010000000: n626 = 9'b000000000;
      10'b0001000000: n626 = 9'b000000000;
      10'b0000100000: n626 = 9'b000000000;
      10'b0000010000: n626 = 9'b000000000;
      10'b0000001000: n626 = 9'b000000000;
      10'b0000000100: n626 = n252;
      10'b0000000010: n626 = 9'b000000000;
      10'b0000000001: n626 = 9'b000000000;
      default: n626 = 9'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n629 = n562;
      10'b0100000000: n629 = n551;
      10'b0010000000: n629 = n157;
      10'b0001000000: n629 = n388;
      10'b0000100000: n629 = n382;
      10'b0000010000: n629 = n376;
      10'b0000001000: n629 = n265;
      10'b0000000100: n629 = n253;
      10'b0000000010: n629 = n222;
      10'b0000000001: n629 = n171;
      default: n629 = 4'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n632 = n132;
      10'b0100000000: n632 = n132;
      10'b0010000000: n632 = n132;
      10'b0001000000: n632 = n132;
      10'b0000100000: n632 = n132;
      10'b0000010000: n632 = n132;
      10'b0000001000: n632 = n132;
      10'b0000000100: n632 = n132;
      10'b0000000010: n632 = n132;
      10'b0000000001: n632 = 32'b00000000000000000000000000000000;
      default: n632 = 32'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n634 = targettiming;
      10'b0100000000: n634 = targettiming;
      10'b0010000000: n634 = targettiming;
      10'b0001000000: n634 = targettiming;
      10'b0000100000: n634 = targettiming;
      10'b0000010000: n634 = n297;
      10'b0000001000: n634 = targettiming;
      10'b0000000100: n634 = targettiming;
      10'b0000000010: n634 = targettiming;
      10'b0000000001: n634 = targettiming;
      default: n634 = 32'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n636 = rec_texture;
      10'b0100000000: n636 = rec_texture;
      10'b0010000000: n636 = rec_texture;
      10'b0001000000: n636 = rec_texture;
      10'b0000100000: n636 = rec_texture;
      10'b0000010000: n636 = rec_texture;
      10'b0000001000: n636 = rec_texture;
      10'b0000000100: n636 = rec_texture;
      10'b0000000010: n636 = rec_texture;
      10'b0000000001: n636 = n172;
      default: n636 = 1'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n638 = rec_size;
      10'b0100000000: n638 = rec_size;
      10'b0010000000: n638 = rec_size;
      10'b0001000000: n638 = rec_size;
      10'b0000100000: n638 = rec_size;
      10'b0000010000: n638 = rec_size;
      10'b0000001000: n638 = rec_size;
      10'b0000000100: n638 = rec_size;
      10'b0000000010: n638 = rec_size;
      10'b0000000001: n638 = n173;
      default: n638 = 2'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n640 = rec_transparency;
      10'b0100000000: n640 = rec_transparency;
      10'b0010000000: n640 = rec_transparency;
      10'b0001000000: n640 = rec_transparency;
      10'b0000100000: n640 = rec_transparency;
      10'b0000010000: n640 = rec_transparency;
      10'b0000001000: n640 = rec_transparency;
      10'b0000000100: n640 = rec_transparency;
      10'b0000000010: n640 = rec_transparency;
      10'b0000000001: n640 = n174;
      default: n640 = 1'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n642 = rec_rawtexture;
      10'b0100000000: n642 = rec_rawtexture;
      10'b0010000000: n642 = rec_rawtexture;
      10'b0001000000: n642 = rec_rawtexture;
      10'b0000100000: n642 = rec_rawtexture;
      10'b0000010000: n642 = rec_rawtexture;
      10'b0000001000: n642 = rec_rawtexture;
      10'b0000000100: n642 = rec_rawtexture;
      10'b0000000010: n642 = rec_rawtexture;
      10'b0000000001: n642 = n175;
      default: n642 = 1'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n644 = rec_color;
      10'b0100000000: n644 = rec_color;
      10'b0010000000: n644 = rec_color;
      10'b0001000000: n644 = rec_color;
      10'b0000100000: n644 = rec_color;
      10'b0000010000: n644 = rec_color;
      10'b0000001000: n644 = rec_color;
      10'b0000000100: n644 = rec_color;
      10'b0000000010: n644 = rec_color;
      10'b0000000001: n644 = n176;
      default: n644 = 24'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n646 = rec_posx;
      10'b0100000000: n646 = rec_posx;
      10'b0010000000: n646 = rec_posx;
      10'b0001000000: n646 = rec_posx;
      10'b0000100000: n646 = rec_posx;
      10'b0000010000: n646 = n314;
      10'b0000001000: n646 = rec_posx;
      10'b0000000100: n646 = rec_posx;
      10'b0000000010: n646 = n223;
      10'b0000000001: n646 = rec_posx;
      default: n646 = 12'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n648 = rec_sizex;
      10'b0100000000: n648 = rec_sizex;
      10'b0010000000: n648 = rec_sizex;
      10'b0001000000: n648 = rec_sizex;
      10'b0000100000: n648 = rec_sizex;
      10'b0000010000: n648 = n320;
      10'b0000001000: n648 = n266;
      10'b0000000100: n648 = rec_sizex;
      10'b0000000010: n648 = n189;
      10'b0000000001: n648 = rec_sizex;
      default: n648 = 10'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n650 = rec_sizey;
      10'b0100000000: n650 = rec_sizey;
      10'b0010000000: n650 = rec_sizey;
      10'b0001000000: n650 = rec_sizey;
      10'b0000100000: n650 = rec_sizey;
      10'b0000010000: n650 = n350;
      10'b0000001000: n650 = n267;
      10'b0000000100: n650 = rec_sizey;
      10'b0000000010: n650 = n193;
      10'b0000000001: n650 = rec_sizey;
      default: n650 = 9'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n652 = rec_u;
      10'b0100000000: n652 = rec_u;
      10'b0010000000: n652 = rec_u;
      10'b0001000000: n652 = rec_u;
      10'b0000100000: n652 = rec_u;
      10'b0000010000: n652 = n319;
      10'b0000001000: n652 = rec_u;
      10'b0000000100: n652 = n254;
      10'b0000000010: n652 = rec_u;
      10'b0000000001: n652 = rec_u;
      default: n652 = 8'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n654 = xpos;
      10'b0100000000: n654 = n533;
      10'b0010000000: n654 = xpos;
      10'b0001000000: n654 = xpos;
      10'b0000100000: n654 = xpos;
      10'b0000010000: n654 = n315;
      10'b0000001000: n654 = xpos;
      10'b0000000100: n654 = xpos;
      10'b0000000010: n654 = xpos;
      10'b0000000001: n654 = xpos;
      default: n654 = 12'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n656 = ypos;
      10'b0100000000: n656 = n456;
      10'b0010000000: n656 = ypos;
      10'b0001000000: n656 = ypos;
      10'b0000100000: n656 = ypos;
      10'b0000010000: n656 = n347;
      10'b0000001000: n656 = ypos;
      10'b0000000100: n656 = ypos;
      10'b0000000010: n656 = n224;
      10'b0000000001: n656 = ypos;
      default: n656 = 12'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n659 = xcnt;
      10'b0100000000: n659 = n535;
      10'b0010000000: n659 = xcnt;
      10'b0001000000: n659 = xcnt;
      10'b0000100000: n659 = xcnt;
      10'b0000010000: n659 = xcnt;
      10'b0000001000: n659 = xcnt;
      10'b0000000100: n659 = xcnt;
      10'b0000000010: n659 = 10'b0000000000;
      10'b0000000001: n659 = xcnt;
      default: n659 = 10'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n662 = ycnt;
      10'b0100000000: n662 = n458;
      10'b0010000000: n662 = ycnt;
      10'b0001000000: n662 = ycnt;
      10'b0000100000: n662 = ycnt;
      10'b0000010000: n662 = ycnt;
      10'b0000001000: n662 = ycnt;
      10'b0000000100: n662 = ycnt;
      10'b0000000010: n662 = 9'b000000000;
      10'b0000000001: n662 = ycnt;
      default: n662 = 9'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n664 = uwork;
      10'b0100000000: n664 = n537;
      10'b0010000000: n664 = uwork;
      10'b0001000000: n664 = uwork;
      10'b0000100000: n664 = uwork;
      10'b0000010000: n664 = n317;
      10'b0000001000: n664 = uwork;
      10'b0000000100: n664 = n255;
      10'b0000000010: n664 = uwork;
      10'b0000000001: n664 = uwork;
      default: n664 = 8'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n666 = vwork;
      10'b0100000000: n666 = n460;
      10'b0010000000: n666 = vwork;
      10'b0001000000: n666 = vwork;
      10'b0000100000: n666 = vwork;
      10'b0000010000: n666 = n349;
      10'b0000001000: n666 = vwork;
      10'b0000000100: n666 = n256;
      10'b0000000010: n666 = vwork;
      10'b0000000001: n666 = vwork;
      default: n666 = 8'bX;
    endcase
  always @*
    case (n565)
      10'b1000000000: n669 = firstpixel;
      10'b0100000000: n669 = n540;
      10'b0010000000: n669 = firstpixel;
      10'b0001000000: n669 = firstpixel;
      10'b0000100000: n669 = firstpixel;
      10'b0000010000: n669 = firstpixel;
      10'b0000001000: n669 = firstpixel;
      10'b0000000100: n669 = firstpixel;
      10'b0000000010: n669 = firstpixel;
      10'b0000000001: n669 = 1'b1;
      default: n669 = 1'bX;
    endcase
  assign n686 = ce ? n152 : n823;
  assign n687 = ce ? n568 : n824;
  assign n688 = ce ? n572 : n825;
  assign n689 = ce ? n576 : n826;
  assign n690 = ce ? n580 : n827;
  assign n691 = ce ? n584 : n828;
  assign n692 = ce ? n588 : n829;
  assign n693 = ce ? n592 : n830;
  assign n694 = ce ? n596 : n831;
  assign n695 = ce ? n600 : n832;
  assign n696 = ce ? n604 : n833;
  assign n697 = ce ? n608 : n834;
  assign n698 = ce ? n611 : n835;
  assign n699 = ce ? n614 : n836;
  assign n700 = ce ? n618 : n837;
  assign n701 = ce ? n622 : n838;
  assign n702 = ce ? n626 : n839;
  assign n703 = ce ? n629 : n126;
  assign n704 = ce ? n632 : drawtiming;
  assign n705 = ce ? n634 : targettiming;
  assign n706 = ce ? n636 : rec_texture;
  assign n707 = ce ? n638 : rec_size;
  assign n708 = ce ? n640 : rec_transparency;
  assign n709 = ce ? n642 : rec_rawtexture;
  assign n710 = ce ? n644 : rec_color;
  assign n711 = ce ? n646 : rec_posx;
  assign n712 = ce ? n648 : rec_sizex;
  assign n713 = ce ? n650 : rec_sizey;
  assign n714 = ce ? n652 : rec_u;
  assign n715 = ce ? n654 : xpos;
  assign n716 = ce ? n656 : ypos;
  assign n717 = ce ? n659 : xcnt;
  assign n718 = ce ? n662 : ycnt;
  assign n719 = ce ? n664 : uwork;
  assign n720 = ce ? n666 : vwork;
  assign n721 = ce ? n669 : firstpixel;
  assign n722 = ce ? n159 : timeout;
  assign n731 = reset ? n823 : n686;
  assign n732 = reset ? n824 : n687;
  assign n733 = reset ? n825 : n688;
  assign n734 = reset ? n826 : n689;
  assign n735 = reset ? n827 : n690;
  assign n736 = reset ? n828 : n691;
  assign n737 = reset ? n829 : n692;
  assign n738 = reset ? n830 : n693;
  assign n739 = reset ? n831 : n694;
  assign n740 = reset ? n832 : n695;
  assign n741 = reset ? n833 : n696;
  assign n742 = reset ? n834 : n697;
  assign n743 = reset ? n835 : n698;
  assign n744 = reset ? n836 : n699;
  assign n745 = reset ? n837 : n700;
  assign n746 = reset ? n838 : n701;
  assign n747 = reset ? n839 : n702;
  assign n749 = reset ? 4'b0000 : n703;
  assign n750 = reset ? drawtiming : n704;
  assign n751 = reset ? targettiming : n705;
  assign n752 = reset ? rec_texture : n706;
  assign n753 = reset ? rec_size : n707;
  assign n754 = reset ? rec_transparency : n708;
  assign n755 = reset ? rec_rawtexture : n709;
  assign n756 = reset ? rec_color : n710;
  assign n757 = reset ? rec_posx : n711;
  assign n758 = reset ? rec_sizex : n712;
  assign n759 = reset ? rec_sizey : n713;
  assign n760 = reset ? rec_u : n714;
  assign n761 = reset ? xpos : n715;
  assign n762 = reset ? ypos : n716;
  assign n763 = reset ? xcnt : n717;
  assign n764 = reset ? ycnt : n718;
  assign n765 = reset ? uwork : n719;
  assign n766 = reset ? vwork : n720;
  assign n767 = reset ? firstpixel : n721;
  assign n768 = reset ? timeout : n722;
  always @(posedge clk2x)
    n823 <= n731;
  always @(posedge clk2x)
    n824 <= n732;
  initial
    n824 = 1'b0;
  always @(posedge clk2x)
    n825 <= n733;
  initial
    n825 = 1'b0;
  always @(posedge clk2x)
    n826 <= n734;
  initial
    n826 = 1'b0;
  always @(posedge clk2x)
    n827 <= n735;
  initial
    n827 = 1'b0;
  always @(posedge clk2x)
    n828 <= n736;
  initial
    n828 = 10'b0000000000;
  always @(posedge clk2x)
    n829 <= n737;
  initial
    n829 = 9'b000000000;
  always @(posedge clk2x)
    n830 <= n738;
  initial
    n830 = 8'b00000000;
  always @(posedge clk2x)
    n831 <= n739;
  initial
    n831 = 8'b00000000;
  always @(posedge clk2x)
    n832 <= n740;
  initial
    n832 = 8'b00000000;
  always @(posedge clk2x)
    n833 <= n741;
  initial
    n833 = 8'b00000000;
  always @(posedge clk2x)
    n834 <= n742;
  initial
    n834 = 8'b00000000;
  always @(posedge clk2x)
    n835 <= n743;
  initial
    n835 = 1'b0;
  always @(posedge clk2x)
    n836 <= n744;
  initial
    n836 = 1'b0;
  always @(posedge clk2x)
    n837 <= n745;
  initial
    n837 = 1'b0;
  always @(posedge clk2x)
    n838 <= n746;
  initial
    n838 = 10'b0000000000;
  always @(posedge clk2x)
    n839 <= n747;
  initial
    n839 = 9'b000000000;
  always @(posedge clk2x)
    n840 <= n749;
  initial
    n840 = 4'b0000;
  always @(posedge clk2x)
    n841 <= n750;
  always @(posedge clk2x)
    n842 <= n751;
  always @(posedge clk2x)
    n843 <= n752;
  initial
    n843 = 1'b0;
  always @(posedge clk2x)
    n844 <= n753;
  initial
    n844 = 2'b00;
  always @(posedge clk2x)
    n845 <= n754;
  initial
    n845 = 1'b0;
  always @(posedge clk2x)
    n846 <= n755;
  initial
    n846 = 1'b0;
  always @(posedge clk2x)
    n847 <= n756;
  initial
    n847 = 24'b000000000000000000000000;
  always @(posedge clk2x)
    n848 <= n757;
  initial
    n848 = 12'b000000000000;
  always @(posedge clk2x)
    n849 <= n758;
  initial
    n849 = 10'b0000000000;
  always @(posedge clk2x)
    n850 <= n759;
  initial
    n850 = 9'b000000000;
  always @(posedge clk2x)
    n851 <= n760;
  initial
    n851 = 8'b00000000;
  always @(posedge clk2x)
    n852 <= n761;
  initial
    n852 = 12'b000000000000;
  always @(posedge clk2x)
    n853 <= n762;
  initial
    n853 = 12'b000000000000;
  always @(posedge clk2x)
    n854 <= n763;
  initial
    n854 = 10'b0000000000;
  always @(posedge clk2x)
    n855 <= n764;
  initial
    n855 = 9'b000000000;
  always @(posedge clk2x)
    n856 <= n765;
  initial
    n856 = 8'b00000000;
  always @(posedge clk2x)
    n857 <= n766;
  initial
    n857 = 8'b00000000;
  always @(posedge clk2x)
    n858 <= n767;
  always @(posedge clk2x)
    n859 <= n768;
  initial
    n859 = 20'b00000000000000000000;
endmodule
`default_nettype wire
