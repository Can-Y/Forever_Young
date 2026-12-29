// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_sound_module_3_0b8e6a2054
  (input  clk,
   input  ce,
   input  reset,
   input  turbo,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  countup_in,
   output tick,
   output [7:0] soundout,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_vol;
  wire [7:0] reg_shftfb;
  wire [7:0] reg_outval;
  wire [7:0] reg_l8shft;
  wire [7:0] reg_tback;
  wire [7:0] reg_ctl;
  wire [7:0] reg_count;
  wire [7:0] reg_misc;
  wire reg_shftfb_written;
  wire reg_outval_written;
  wire reg_l8shft_written;
  wire reg_ctl_written;
  wire reg_count_written;
  wire reg_misc_written;
  wire [7:0] reg_outval_readback;
  wire [7:0] reg_l8shft_readback;
  wire [7:0] reg_ctl_readback;
  wire [7:0] reg_count_readback;
  wire [7:0] reg_misc_readback;
  wire [63:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire [7:0] counter;
  wire [9:0] prescalecounter;
  wire [9:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire nextsample;
  wire [7:0] soundval;
  wire [11:0] shiftreg;
  wire [11:0] switches;
  wire [53:0] ss_sound;
  wire [53:0] ss_sound_back;
  wire [63:0] \iss_sound.bus_dout ;
  wire [7:0] \ireg_vol.bus_dout ;
  wire [7:0] \ireg_vol.dout ;
  wire \ireg_vol.written ;
  wire [7:0] \ireg_shftfb.bus_dout ;
  wire [7:0] \ireg_shftfb.dout ;
  wire [7:0] \ireg_outval.bus_dout ;
  wire [7:0] \ireg_outval.dout ;
  wire [7:0] \ireg_l8shft.bus_dout ;
  wire [7:0] \ireg_l8shft.dout ;
  wire [7:0] \ireg_tback.bus_dout ;
  wire [7:0] \ireg_tback.dout ;
  wire \ireg_tback.written ;
  wire [7:0] \ireg_ctl.bus_dout ;
  wire [7:0] \ireg_ctl.dout ;
  wire [7:0] \ireg_count.bus_dout ;
  wire [7:0] \ireg_count.dout ;
  wire [7:0] \ireg_misc.bus_dout ;
  wire [7:0] \ireg_misc.dout ;
  wire [7:0] n24059;
  wire [7:0] n24060;
  wire [7:0] n24061;
  wire [7:0] n24062;
  wire [7:0] n24063;
  wire [7:0] n24064;
  wire [7:0] n24065;
  wire [7:0] n24066;
  wire [7:0] n24067;
  wire [7:0] n24068;
  wire [7:0] n24069;
  wire [7:0] n24070;
  wire [7:0] n24071;
  wire [7:0] n24072;
  wire [7:0] n24073;
  wire [7:0] n24075;
  wire n24076;
  wire [1:0] n24078;
  wire [5:0] n24079;
  wire [7:0] n24080;
  wire [3:0] n24081;
  wire n24082;
  wire [4:0] n24083;
  wire [5:0] n24085;
  wire [6:0] n24086;
  wire [7:0] n24087;
  wire n24088;
  wire [2:0] n24094;
  wire [30:0] n24095;
  wire n24097;
  wire n24099;
  wire n24101;
  wire n24103;
  wire n24105;
  wire n24107;
  wire n24109;
  wire [6:0] n24110;
  reg [9:0] n24118;
  wire [7:0] n24119;
  wire [11:0] n24120;
  wire [11:0] n24121;
  wire [9:0] n24122;
  wire [7:0] n24123;
  wire n24124;
  wire n24125;
  wire n24126;
  wire n24127;
  wire [1:0] n24129;
  wire n24130;
  wire n24132;
  wire n24133;
  wire n24135;
  wire [2:0] n24136;
  wire n24138;
  wire n24141;
  wire [9:0] n24143;
  wire [9:0] n24145;
  wire n24147;
  wire [9:0] n24148;
  wire n24150;
  wire n24151;
  wire n24153;
  wire n24155;
  wire n24156;
  wire n24157;
  wire [2:0] n24158;
  wire n24160;
  wire n24161;
  wire n24163;
  wire [7:0] n24165;
  wire n24167;
  wire [7:0] n24169;
  wire n24171;
  wire [7:0] n24172;
  wire n24173;
  wire n24176;
  wire n24179;
  wire [7:0] n24180;
  wire n24181;
  wire n24183;
  wire n24185;
  wire n24186;
  wire n24187;
  wire n24189;
  wire n24192;
  wire n24195;
  wire n24196;
  wire n24198;
  wire n24200;
  wire n24202;
  wire n24203;
  wire n24204;
  wire n24205;
  wire n24206;
  wire n24207;
  wire n24208;
  wire n24209;
  wire n24210;
  wire n24211;
  wire n24212;
  wire n24213;
  wire n24214;
  wire n24215;
  wire n24216;
  wire n24217;
  wire n24218;
  wire n24219;
  wire n24220;
  wire n24221;
  wire n24222;
  wire n24223;
  wire n24224;
  wire n24225;
  wire n24226;
  wire n24227;
  wire n24228;
  wire n24229;
  wire n24230;
  wire n24231;
  wire n24232;
  wire n24233;
  wire n24234;
  wire n24235;
  wire n24236;
  wire n24237;
  wire n24238;
  wire n24239;
  wire n24240;
  wire n24241;
  wire n24242;
  wire n24243;
  wire n24244;
  wire n24245;
  wire n24246;
  wire [10:0] n24247;
  wire [11:0] n24248;
  wire n24249;
  wire [31:0] n24250;
  wire [31:0] n24251;
  wire [31:0] n24252;
  wire n24254;
  wire [7:0] n24255;
  wire [7:0] n24257;
  wire [31:0] n24258;
  wire [31:0] n24259;
  wire [31:0] n24260;
  wire n24262;
  wire [7:0] n24263;
  wire [7:0] n24265;
  wire [7:0] n24266;
  wire [7:0] n24267;
  wire [7:0] n24268;
  wire [7:0] n24269;
  wire [7:0] n24270;
  wire [11:0] n24271;
  wire n24273;
  wire n24274;
  wire [5:0] n24275;
  wire [1:0] n24276;
  wire [5:0] n24277;
  wire [5:0] n24278;
  wire [1:0] n24279;
  wire [1:0] n24280;
  wire [7:0] n24281;
  wire [7:0] n24282;
  wire [7:0] n24283;
  wire [3:0] n24284;
  wire n24285;
  wire n24286;
  wire n24287;
  wire n24289;
  wire n24290;
  wire n24291;
  wire n24292;
  wire [9:0] n24294;
  wire n24295;
  wire n24296;
  wire n24297;
  wire n24298;
  wire n24299;
  wire [7:0] n24300;
  wire [3:0] n24301;
  wire [3:0] n24302;
  wire n24303;
  wire [7:0] n24304;
  wire [9:0] n24305;
  wire n24306;
  wire n24307;
  wire [1:0] n24308;
  wire n24309;
  wire [7:0] n24310;
  wire [11:0] n24311;
  wire [11:0] n24312;
  wire n24314;
  wire n24316;
  wire n24318;
  wire n24321;
  wire [7:0] n24322;
  wire [9:0] n24323;
  wire n24324;
  wire n24325;
  wire [1:0] n24326;
  wire n24327;
  wire [7:0] n24328;
  wire [11:0] n24329;
  wire [5:0] n24330;
  wire [5:0] n24331;
  wire n24332;
  wire n24333;
  wire n24334;
  wire n24335;
  wire n24336;
  wire [1:0] n24337;
  wire [1:0] n24338;
  wire [1:0] n24339;
  wire [1:0] n24340;
  wire [1:0] n24341;
  wire [11:0] n24354;
  wire [63:0] n24359;
  wire [53:0] n24360;
  reg n24361;
  reg [7:0] n24362;
  reg [9:0] n24363;
  reg [9:0] n24364;
  reg n24365;
  reg n24366;
  reg [1:0] n24367;
  reg n24368;
  reg [7:0] n24369;
  reg [11:0] n24370;
  reg [11:0] n24371;
  assign regbus_dout = n24073; //(module output)
  assign tick = borrow_out; //(module output)
  assign soundout = soundval; //(module output)
  assign ssbus_dout = \iss_sound.bus_dout ; //(module output)
  // sound_module:51
  assign reg_vol = \ireg_vol.dout ;
  // sound_module:52
  assign reg_shftfb = \ireg_shftfb.dout ;
  // sound_module:53
  assign reg_outval = \ireg_outval.dout ;
  // sound_module:54
  assign reg_l8shft = \ireg_l8shft.dout ;
  // sound_module:55
  assign reg_tback = \ireg_tback.dout ;
  // sound_module:56
  assign reg_ctl = \ireg_ctl.dout ;
  // sound_module:57
  assign reg_count = \ireg_count.dout ;
  // sound_module:58
  assign reg_misc = \ireg_misc.dout ;
  // sound_module:67
  assign reg_outval_readback = soundval;
  // sound_module:68
  assign reg_l8shft_readback = n24075;
  // sound_module:69
  assign reg_ctl_readback = n24080;
  // sound_module:70
  assign reg_count_readback = counter;
  // sound_module:71
  assign reg_misc_readback = n24087;
  // sound_module:74
  assign reg_wired_or = n24359;
  // sound_module:76
  assign timer_on = n24361;
  // sound_module:77
  assign timer_reload = n24088;
  // sound_module:80
  assign counter = n24362;
  // sound_module:81
  assign prescalecounter = n24363;
  // sound_module:82
  assign prescaleborder = n24364;
  // sound_module:83
  assign timer_done = n24365;
  // sound_module:84
  assign borrow_out = n24366;
  // sound_module:85
  assign turbocnt = n24367;
  // sound_module:87
  assign nextsample = n24368;
  // sound_module:88
  assign soundval = n24369;
  // sound_module:89
  assign shiftreg = n24370;
  // sound_module:90
  assign switches = n24371;
  // sound_module:94
  assign ss_sound_back = n24360;
  // sound_module:98
  lynx_ereg_ss_3_669538d2b1 iss_sound (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_sound_back),
    .bus_dout(\iss_sound.bus_dout ),
    .dout(ss_sound));
  // sound_module:100
  lynx_ereg_0_7b1d04a2f5 ireg_vol (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_vol),
    .bus_dout(\ireg_vol.bus_dout ),
    .dout(\ireg_vol.dout ),
    .written());
  // sound_module:101
  lynx_ereg_0_e70447fa0c ireg_shftfb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_shftfb),
    .bus_dout(\ireg_shftfb.bus_dout ),
    .dout(\ireg_shftfb.dout ),
    .written(reg_shftfb_written));
  // sound_module:102
  lynx_ereg_0_c43dd8122a ireg_outval (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_outval_readback),
    .bus_dout(\ireg_outval.bus_dout ),
    .dout(\ireg_outval.dout ),
    .written(reg_outval_written));
  // sound_module:103
  lynx_ereg_0_0efa4031ed ireg_l8shft (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_l8shft_readback),
    .bus_dout(\ireg_l8shft.bus_dout ),
    .dout(\ireg_l8shft.dout ),
    .written(reg_l8shft_written));
  // sound_module:104
  lynx_ereg_0_0396d05615 ireg_tback (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_tback),
    .bus_dout(\ireg_tback.bus_dout ),
    .dout(\ireg_tback.dout ),
    .written());
  // sound_module:105
  lynx_ereg_0_0bd79ff123 ireg_ctl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctl_readback),
    .bus_dout(\ireg_ctl.bus_dout ),
    .dout(\ireg_ctl.dout ),
    .written(reg_ctl_written));
  // sound_module:106
  lynx_ereg_0_39382516ab ireg_count (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_count_readback),
    .bus_dout(\ireg_count.bus_dout ),
    .dout(\ireg_count.dout ),
    .written(reg_count_written));
  // sound_module:107
  lynx_ereg_0_4f4459a84a ireg_misc (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_misc_readback),
    .bus_dout(\ireg_misc.bus_dout ),
    .dout(\ireg_misc.dout ),
    .written(reg_misc_written));
  // sound_module:112
  assign n24059 = reg_wired_or[63:56];
  // sound_module:114
  assign n24060 = reg_wired_or[55:48];
  // sound_module:114
  assign n24061 = n24059 | n24060;
  // sound_module:114
  assign n24062 = reg_wired_or[47:40];
  // sound_module:114
  assign n24063 = n24061 | n24062;
  // sound_module:114
  assign n24064 = reg_wired_or[39:32];
  // sound_module:114
  assign n24065 = n24063 | n24064;
  // sound_module:114
  assign n24066 = reg_wired_or[31:24];
  // sound_module:114
  assign n24067 = n24065 | n24066;
  // sound_module:114
  assign n24068 = reg_wired_or[23:16];
  // sound_module:114
  assign n24069 = n24067 | n24068;
  // sound_module:114
  assign n24070 = reg_wired_or[15:8];
  // sound_module:114
  assign n24071 = n24069 | n24070;
  // sound_module:114
  assign n24072 = reg_wired_or[7:0];
  // sound_module:114
  assign n24073 = n24071 | n24072;
  // sound_module:120
  assign n24075 = shiftreg[7:0];
  // sound_module:121
  assign n24076 = reg_ctl[7];
  // sound_module:121
  assign n24078 = {n24076, 1'b0};
  // sound_module:121
  assign n24079 = reg_ctl[5:0];
  // sound_module:121
  assign n24080 = {n24078, n24079};
  // sound_module:123
  assign n24081 = shiftreg[11:8];
  // sound_module:123
  assign n24082 = reg_misc[2];
  // sound_module:123
  assign n24083 = {n24081, n24082};
  // sound_module:123
  assign n24085 = {n24083, 1'b0};
  // sound_module:123
  assign n24086 = {n24085, countup_in};
  // sound_module:123
  assign n24087 = {n24086, borrow_out};
  // sound_module:129
  assign n24088 = reg_ctl[4];
  // sound_module:147
  assign n24094 = reg_ctl[2:0];
  // sound_module:147
  assign n24095 = {28'b0, n24094};  // uext
  // sound_module:148
  assign n24097 = n24095 == 31'b0000000000000000000000000000000;
  // sound_module:149
  assign n24099 = n24095 == 31'b0000000000000000000000000000001;
  // sound_module:150
  assign n24101 = n24095 == 31'b0000000000000000000000000000010;
  // sound_module:151
  assign n24103 = n24095 == 31'b0000000000000000000000000000011;
  // sound_module:152
  assign n24105 = n24095 == 31'b0000000000000000000000000000100;
  // sound_module:153
  assign n24107 = n24095 == 31'b0000000000000000000000000000101;
  // sound_module:154
  assign n24109 = n24095 == 31'b0000000000000000000000000000110;
  // sound_module:147
  assign n24110 = {n24109, n24107, n24105, n24103, n24101, n24099, n24097};
  // sound_module:147
  always @*
    case (n24110)
      7'b1000000: n24118 = 10'b1111111111;
      7'b0100000: n24118 = 10'b0111111111;
      7'b0010000: n24118 = 10'b0011111111;
      7'b0001000: n24118 = 10'b0001111111;
      7'b0000100: n24118 = 10'b0000111111;
      7'b0000010: n24118 = 10'b0000011111;
      7'b0000001: n24118 = 10'b0000001111;
      default: n24118 = prescaleborder;
    endcase
  // sound_module:160
  assign n24119 = ss_sound[7:0];
  // sound_module:161
  assign n24120 = ss_sound[19:8];
  // sound_module:162
  assign n24121 = ss_sound[31:20];
  // sound_module:163
  assign n24122 = ss_sound[41:32];
  // sound_module:164
  assign n24123 = ss_sound[49:42];
  // sound_module:165
  assign n24124 = ss_sound[50];
  // sound_module:166
  assign n24125 = ss_sound[51];
  // sound_module:167
  assign n24126 = ss_sound[52];
  // sound_module:168
  assign n24127 = ss_sound[53];
  // sound_module:174
  assign n24129 = turbocnt + 2'b01;
  // sound_module:177
  assign n24130 = ~turbo;
  // sound_module:177
  assign n24132 = turbocnt == 2'b00;
  // sound_module:177
  assign n24133 = n24130 | n24132;
  // sound_module:178
  assign n24135 = $unsigned(prescalecounter) >= $unsigned(prescaleborder);
  // sound_module:180
  assign n24136 = reg_ctl[2:0];
  // sound_module:180
  assign n24138 = n24136 != 3'b111;
  // sound_module:180
  assign n24141 = n24138 ? 1'b1 : 1'b0;
  // sound_module:184
  assign n24143 = prescalecounter + 10'b0000000001;
  // sound_module:178
  assign n24145 = n24135 ? 10'b0000000000 : n24143;
  // sound_module:178
  assign n24147 = n24135 ? n24141 : 1'b0;
  // sound_module:176
  assign n24148 = n24151 ? n24145 : prescalecounter;
  // sound_module:177
  assign n24150 = n24133 ? n24147 : 1'b0;
  // sound_module:176
  assign n24151 = n24133 & timer_on;
  // sound_module:176
  assign n24153 = timer_on ? n24150 : 1'b0;
  // sound_module:192
  assign n24155 = ~timer_done;
  // sound_module:192
  assign n24156 = timer_reload | n24155;
  // sound_module:192
  assign n24157 = n24156 & timer_on;
  // sound_module:194
  assign n24158 = reg_ctl[2:0];
  // sound_module:194
  assign n24160 = n24158 == 3'b111;
  // sound_module:194
  assign n24161 = countup_in & n24160;
  // sound_module:194
  assign n24163 = n24161 ? 1'b1 : n24153;
  // sound_module:199
  assign n24165 = counter - 8'b00000001;
  // sound_module:200
  assign n24167 = counter == 8'b00000000;
  // sound_module:204
  assign n24169 = timer_reload ? reg_tback : 8'b00000000;
  // sound_module:204
  assign n24171 = timer_reload ? timer_done : 1'b1;
  // sound_module:200
  assign n24172 = n24167 ? n24169 : n24165;
  // sound_module:192
  assign n24173 = n24187 ? n24171 : timer_done;
  // sound_module:200
  assign n24176 = n24167 ? 1'b1 : 1'b0;
  // sound_module:200
  assign n24179 = n24167 ? 1'b1 : 1'b0;
  // sound_module:192
  assign n24180 = n24186 ? n24172 : counter;
  // sound_module:198
  assign n24181 = n24167 & n24163;
  // sound_module:198
  assign n24183 = n24163 ? n24176 : 1'b0;
  // sound_module:198
  assign n24185 = n24163 ? n24179 : 1'b0;
  // sound_module:192
  assign n24186 = n24163 & n24157;
  // sound_module:192
  assign n24187 = n24181 & n24157;
  // sound_module:192
  assign n24189 = n24157 ? n24183 : 1'b0;
  // sound_module:192
  assign n24192 = n24157 ? n24185 : 1'b0;
  // sound_module:235
  assign n24195 = switches[0];
  // sound_module:236
  assign n24196 = shiftreg[0];
  // sound_module:236
  assign n24198 = 1'b0 ^ n24196;
  // sound_module:235
  assign n24200 = n24195 ? n24198 : 1'b0;
  // sound_module:235
  assign n24202 = switches[1];
  // sound_module:236
  assign n24203 = shiftreg[1];
  // sound_module:236
  assign n24204 = n24200 ^ n24203;
  // sound_module:235
  assign n24205 = n24202 ? n24204 : n24200;
  // sound_module:235
  assign n24206 = switches[2];
  // sound_module:236
  assign n24207 = shiftreg[2];
  // sound_module:236
  assign n24208 = n24205 ^ n24207;
  // sound_module:235
  assign n24209 = n24206 ? n24208 : n24205;
  // sound_module:235
  assign n24210 = switches[3];
  // sound_module:236
  assign n24211 = shiftreg[3];
  // sound_module:236
  assign n24212 = n24209 ^ n24211;
  // sound_module:235
  assign n24213 = n24210 ? n24212 : n24209;
  // sound_module:235
  assign n24214 = switches[4];
  // sound_module:236
  assign n24215 = shiftreg[4];
  // sound_module:236
  assign n24216 = n24213 ^ n24215;
  // sound_module:235
  assign n24217 = n24214 ? n24216 : n24213;
  // sound_module:235
  assign n24218 = switches[5];
  // sound_module:236
  assign n24219 = shiftreg[5];
  // sound_module:236
  assign n24220 = n24217 ^ n24219;
  // sound_module:235
  assign n24221 = n24218 ? n24220 : n24217;
  // sound_module:235
  assign n24222 = switches[6];
  // sound_module:236
  assign n24223 = shiftreg[6];
  // sound_module:236
  assign n24224 = n24221 ^ n24223;
  // sound_module:235
  assign n24225 = n24222 ? n24224 : n24221;
  // sound_module:235
  assign n24226 = switches[7];
  // sound_module:236
  assign n24227 = shiftreg[7];
  // sound_module:236
  assign n24228 = n24225 ^ n24227;
  // sound_module:235
  assign n24229 = n24226 ? n24228 : n24225;
  // sound_module:235
  assign n24230 = switches[8];
  // sound_module:236
  assign n24231 = shiftreg[8];
  // sound_module:236
  assign n24232 = n24229 ^ n24231;
  // sound_module:235
  assign n24233 = n24230 ? n24232 : n24229;
  // sound_module:235
  assign n24234 = switches[9];
  // sound_module:236
  assign n24235 = shiftreg[9];
  // sound_module:236
  assign n24236 = n24233 ^ n24235;
  // sound_module:235
  assign n24237 = n24234 ? n24236 : n24233;
  // sound_module:235
  assign n24238 = switches[10];
  // sound_module:236
  assign n24239 = shiftreg[10];
  // sound_module:236
  assign n24240 = n24237 ^ n24239;
  // sound_module:235
  assign n24241 = n24238 ? n24240 : n24237;
  // sound_module:235
  assign n24242 = switches[11];
  // sound_module:236
  assign n24243 = shiftreg[11];
  // sound_module:236
  assign n24244 = n24241 ^ n24243;
  // sound_module:235
  assign n24245 = n24242 ? n24244 : n24241;
  // sound_module:239
  assign n24246 = ~n24245;
  // sound_module:241
  assign n24247 = shiftreg[10:0];
  // sound_module:241
  assign n24248 = {n24247, n24246};
  // sound_module:242
  assign n24249 = reg_ctl[5];
  // sound_module:244
  assign n24250 = {{24{soundval[7]}}, soundval}; // sext
  // sound_module:244
  assign n24251 = {{24{reg_vol[7]}}, reg_vol}; // sext
  // sound_module:244
  assign n24252 = n24250 + n24251;
  // sound_module:244
  assign n24254 = $signed(n24252) > $signed(32'b00000000000000000000000001111111);
  // sound_module:247
  assign n24255 = soundval + reg_vol;
  // sound_module:244
  assign n24257 = n24254 ? 8'b01111111 : n24255;
  // sound_module:250
  assign n24258 = {{24{soundval[7]}}, soundval}; // sext
  // sound_module:250
  assign n24259 = {{24{reg_vol[7]}}, reg_vol}; // sext
  // sound_module:250
  assign n24260 = n24258 - n24259;
  // sound_module:250
  assign n24262 = $signed(n24260) < $signed(32'b11111111111111111111111110000000);
  // sound_module:253
  assign n24263 = soundval - reg_vol;
  // sound_module:250
  assign n24265 = n24262 ? 8'b10000001 : n24263;
  // sound_module:243
  assign n24266 = n24246 ? n24257 : n24265;
  // sound_module:260
  assign n24267 = -reg_vol;
  // sound_module:257
  assign n24268 = n24246 ? reg_vol : n24267;
  // sound_module:242
  assign n24269 = n24249 ? n24266 : n24268;
  // sound_module:218
  assign n24270 = nextsample ? n24269 : soundval;
  // sound_module:218
  assign n24271 = nextsample ? n24248 : shiftreg;
  // sound_module:268
  assign n24273 = reg_shftfb[7];
  // sound_module:269
  assign n24274 = reg_shftfb[6];
  // sound_module:270
  assign n24275 = reg_shftfb[5:0];
  // sound_module:267
  assign n24276 = {n24273, n24274};
  // sound_module:90
  assign n24277 = switches[5:0];
  // sound_module:170
  assign n24278 = n24314 ? n24275 : n24277;
  // sound_module:90
  assign n24279 = switches[11:10];
  // sound_module:170
  assign n24280 = n24318 ? n24276 : n24279;
  // sound_module:273
  assign n24281 = reg_outval_written ? reg_outval : n24270;
  // sound_module:89
  assign n24282 = n24271[7:0];
  // sound_module:277
  assign n24283 = reg_l8shft_written ? reg_l8shft : n24282;
  // sound_module:89
  assign n24284 = n24271[11:8];
  // sound_module:282
  assign n24285 = reg_ctl[7];
  // sound_module:283
  assign n24286 = reg_ctl[3];
  // sound_module:284
  assign n24287 = reg_ctl[6];
  // sound_module:281
  assign n24289 = n24297 ? 1'b0 : n24173;
  // sound_module:288
  assign n24290 = reg_ctl[6];
  // sound_module:288
  assign n24291 = reg_ctl[3];
  // sound_module:288
  assign n24292 = n24290 | n24291;
  // sound_module:281
  assign n24294 = n24296 ? 10'b0000000000 : n24148;
  // sound_module:170
  assign n24295 = n24303 ? n24286 : timer_on;
  // sound_module:281
  assign n24296 = n24292 & reg_ctl_written;
  // sound_module:281
  assign n24297 = n24287 & reg_ctl_written;
  // sound_module:90
  assign n24298 = switches[7];
  // sound_module:170
  assign n24299 = n24316 ? n24285 : n24298;
  // sound_module:293
  assign n24300 = reg_count_written ? reg_count : n24180;
  // sound_module:298
  assign n24301 = reg_misc[7:4];
  // sound_module:297
  assign n24302 = reg_misc_written ? n24301 : n24284;
  // sound_module:170
  assign n24303 = reg_ctl_written & ce;
  // sound_module:170
  assign n24304 = ce ? n24300 : counter;
  // sound_module:170
  assign n24305 = ce ? n24294 : prescalecounter;
  // sound_module:170
  assign n24306 = ce ? n24289 : timer_done;
  // sound_module:170
  assign n24307 = ce ? n24189 : borrow_out;
  // sound_module:170
  assign n24308 = ce ? n24129 : turbocnt;
  // sound_module:170
  assign n24309 = ce ? n24192 : nextsample;
  // sound_module:170
  assign n24310 = ce ? n24281 : soundval;
  // sound_module:170
  assign n24311 = {n24302, n24283};
  // sound_module:170
  assign n24312 = ce ? n24311 : shiftreg;
  // sound_module:170
  assign n24314 = reg_shftfb_written & ce;
  // sound_module:170
  assign n24316 = reg_ctl_written & ce;
  // sound_module:170
  assign n24318 = reg_shftfb_written & ce;
  // sound_module:158
  assign n24321 = reset ? n24124 : n24295;
  // sound_module:158
  assign n24322 = reset ? n24123 : n24304;
  // sound_module:158
  assign n24323 = reset ? n24122 : n24305;
  // sound_module:158
  assign n24324 = reset ? n24125 : n24306;
  // sound_module:158
  assign n24325 = reset ? n24126 : n24307;
  // sound_module:158
  assign n24326 = reset ? turbocnt : n24308;
  // sound_module:158
  assign n24327 = reset ? n24127 : n24309;
  // sound_module:158
  assign n24328 = reset ? n24119 : n24310;
  // sound_module:158
  assign n24329 = reset ? n24120 : n24312;
  // sound_module:162
  assign n24330 = n24121[5:0];
  // sound_module:158
  assign n24331 = reset ? n24330 : n24278;
  // sound_module:162
  assign n24332 = n24121[6];
  // sound_module:90
  assign n24333 = switches[6];
  // sound_module:158
  assign n24334 = reset ? n24332 : n24333;
  // sound_module:162
  assign n24335 = n24121[7];
  // sound_module:158
  assign n24336 = reset ? n24335 : n24299;
  // sound_module:162
  assign n24337 = n24121[9:8];
  // sound_module:90
  assign n24338 = switches[9:8];
  // sound_module:158
  assign n24339 = reset ? n24337 : n24338;
  // sound_module:162
  assign n24340 = n24121[11:10];
  // sound_module:158
  assign n24341 = reset ? n24340 : n24280;
  // sound_module:145
  assign n24354 = {n24341, n24339, n24336, n24334, n24331};
  // sound_module:74
  assign n24359 = {\ireg_vol.bus_dout , \ireg_shftfb.bus_dout , \ireg_outval.bus_dout , \ireg_l8shft.bus_dout , \ireg_tback.bus_dout , \ireg_ctl.bus_dout , \ireg_count.bus_dout , \ireg_misc.bus_dout };
  // sound_module:94
  assign n24360 = {nextsample, borrow_out, timer_done, timer_on, counter, prescalecounter, switches, shiftreg, soundval};
  // sound_module:145
  always @(posedge clk)
    n24361 <= n24321;
  // sound_module:145
  always @(posedge clk)
    n24362 <= n24322;
  initial
    n24362 = 8'b00000000;
  // sound_module:145
  always @(posedge clk)
    n24363 <= n24323;
  initial
    n24363 = 10'b0000000000;
  // sound_module:145
  always @(posedge clk)
    n24364 <= n24118;
  initial
    n24364 = 10'b0000001111;
  // sound_module:145
  always @(posedge clk)
    n24365 <= n24324;
  initial
    n24365 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n24366 <= n24325;
  initial
    n24366 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n24367 <= n24326;
  initial
    n24367 = 2'b00;
  // sound_module:145
  always @(posedge clk)
    n24368 <= n24327;
  initial
    n24368 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n24369 <= n24328;
  initial
    n24369 = 8'b00000000;
  // sound_module:145
  always @(posedge clk)
    n24370 <= n24329;
  initial
    n24370 = 12'b000000000000;
  // sound_module:145
  always @(posedge clk)
    n24371 <= n24354;
  initial
    n24371 = 12'b000000000000;
endmodule

module lynx_sound_module_2_83661a8b80
  (input  clk,
   input  ce,
   input  reset,
   input  turbo,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  countup_in,
   output tick,
   output [7:0] soundout,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_vol;
  wire [7:0] reg_shftfb;
  wire [7:0] reg_outval;
  wire [7:0] reg_l8shft;
  wire [7:0] reg_tback;
  wire [7:0] reg_ctl;
  wire [7:0] reg_count;
  wire [7:0] reg_misc;
  wire reg_shftfb_written;
  wire reg_outval_written;
  wire reg_l8shft_written;
  wire reg_ctl_written;
  wire reg_count_written;
  wire reg_misc_written;
  wire [7:0] reg_outval_readback;
  wire [7:0] reg_l8shft_readback;
  wire [7:0] reg_ctl_readback;
  wire [7:0] reg_count_readback;
  wire [7:0] reg_misc_readback;
  wire [63:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire [7:0] counter;
  wire [9:0] prescalecounter;
  wire [9:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire nextsample;
  wire [7:0] soundval;
  wire [11:0] shiftreg;
  wire [11:0] switches;
  wire [53:0] ss_sound;
  wire [53:0] ss_sound_back;
  wire [63:0] \iss_sound.bus_dout ;
  wire [7:0] \ireg_vol.bus_dout ;
  wire [7:0] \ireg_vol.dout ;
  wire \ireg_vol.written ;
  wire [7:0] \ireg_shftfb.bus_dout ;
  wire [7:0] \ireg_shftfb.dout ;
  wire [7:0] \ireg_outval.bus_dout ;
  wire [7:0] \ireg_outval.dout ;
  wire [7:0] \ireg_l8shft.bus_dout ;
  wire [7:0] \ireg_l8shft.dout ;
  wire [7:0] \ireg_tback.bus_dout ;
  wire [7:0] \ireg_tback.dout ;
  wire \ireg_tback.written ;
  wire [7:0] \ireg_ctl.bus_dout ;
  wire [7:0] \ireg_ctl.dout ;
  wire [7:0] \ireg_count.bus_dout ;
  wire [7:0] \ireg_count.dout ;
  wire [7:0] \ireg_misc.bus_dout ;
  wire [7:0] \ireg_misc.dout ;
  wire [7:0] n23690;
  wire [7:0] n23691;
  wire [7:0] n23692;
  wire [7:0] n23693;
  wire [7:0] n23694;
  wire [7:0] n23695;
  wire [7:0] n23696;
  wire [7:0] n23697;
  wire [7:0] n23698;
  wire [7:0] n23699;
  wire [7:0] n23700;
  wire [7:0] n23701;
  wire [7:0] n23702;
  wire [7:0] n23703;
  wire [7:0] n23704;
  wire [7:0] n23706;
  wire n23707;
  wire [1:0] n23709;
  wire [5:0] n23710;
  wire [7:0] n23711;
  wire [3:0] n23712;
  wire n23713;
  wire [4:0] n23714;
  wire [5:0] n23716;
  wire [6:0] n23717;
  wire [7:0] n23718;
  wire n23719;
  wire [2:0] n23725;
  wire [30:0] n23726;
  wire n23728;
  wire n23730;
  wire n23732;
  wire n23734;
  wire n23736;
  wire n23738;
  wire n23740;
  wire [6:0] n23741;
  reg [9:0] n23749;
  wire [7:0] n23750;
  wire [11:0] n23751;
  wire [11:0] n23752;
  wire [9:0] n23753;
  wire [7:0] n23754;
  wire n23755;
  wire n23756;
  wire n23757;
  wire n23758;
  wire [1:0] n23760;
  wire n23761;
  wire n23763;
  wire n23764;
  wire n23766;
  wire [2:0] n23767;
  wire n23769;
  wire n23772;
  wire [9:0] n23774;
  wire [9:0] n23776;
  wire n23778;
  wire [9:0] n23779;
  wire n23781;
  wire n23782;
  wire n23784;
  wire n23786;
  wire n23787;
  wire n23788;
  wire [2:0] n23789;
  wire n23791;
  wire n23792;
  wire n23794;
  wire [7:0] n23796;
  wire n23798;
  wire [7:0] n23800;
  wire n23802;
  wire [7:0] n23803;
  wire n23804;
  wire n23807;
  wire n23810;
  wire [7:0] n23811;
  wire n23812;
  wire n23814;
  wire n23816;
  wire n23817;
  wire n23818;
  wire n23820;
  wire n23823;
  wire n23826;
  wire n23827;
  wire n23829;
  wire n23831;
  wire n23833;
  wire n23834;
  wire n23835;
  wire n23836;
  wire n23837;
  wire n23838;
  wire n23839;
  wire n23840;
  wire n23841;
  wire n23842;
  wire n23843;
  wire n23844;
  wire n23845;
  wire n23846;
  wire n23847;
  wire n23848;
  wire n23849;
  wire n23850;
  wire n23851;
  wire n23852;
  wire n23853;
  wire n23854;
  wire n23855;
  wire n23856;
  wire n23857;
  wire n23858;
  wire n23859;
  wire n23860;
  wire n23861;
  wire n23862;
  wire n23863;
  wire n23864;
  wire n23865;
  wire n23866;
  wire n23867;
  wire n23868;
  wire n23869;
  wire n23870;
  wire n23871;
  wire n23872;
  wire n23873;
  wire n23874;
  wire n23875;
  wire n23876;
  wire n23877;
  wire [10:0] n23878;
  wire [11:0] n23879;
  wire n23880;
  wire [31:0] n23881;
  wire [31:0] n23882;
  wire [31:0] n23883;
  wire n23885;
  wire [7:0] n23886;
  wire [7:0] n23888;
  wire [31:0] n23889;
  wire [31:0] n23890;
  wire [31:0] n23891;
  wire n23893;
  wire [7:0] n23894;
  wire [7:0] n23896;
  wire [7:0] n23897;
  wire [7:0] n23898;
  wire [7:0] n23899;
  wire [7:0] n23900;
  wire [7:0] n23901;
  wire [11:0] n23902;
  wire n23904;
  wire n23905;
  wire [5:0] n23906;
  wire [1:0] n23907;
  wire [5:0] n23908;
  wire [5:0] n23909;
  wire [1:0] n23910;
  wire [1:0] n23911;
  wire [7:0] n23912;
  wire [7:0] n23913;
  wire [7:0] n23914;
  wire [3:0] n23915;
  wire n23916;
  wire n23917;
  wire n23918;
  wire n23920;
  wire n23921;
  wire n23922;
  wire n23923;
  wire [9:0] n23925;
  wire n23926;
  wire n23927;
  wire n23928;
  wire n23929;
  wire n23930;
  wire [7:0] n23931;
  wire [3:0] n23932;
  wire [3:0] n23933;
  wire n23934;
  wire [7:0] n23935;
  wire [9:0] n23936;
  wire n23937;
  wire n23938;
  wire [1:0] n23939;
  wire n23940;
  wire [7:0] n23941;
  wire [11:0] n23942;
  wire [11:0] n23943;
  wire n23945;
  wire n23947;
  wire n23949;
  wire n23952;
  wire [7:0] n23953;
  wire [9:0] n23954;
  wire n23955;
  wire n23956;
  wire [1:0] n23957;
  wire n23958;
  wire [7:0] n23959;
  wire [11:0] n23960;
  wire [5:0] n23961;
  wire [5:0] n23962;
  wire n23963;
  wire n23964;
  wire n23965;
  wire n23966;
  wire n23967;
  wire [1:0] n23968;
  wire [1:0] n23969;
  wire [1:0] n23970;
  wire [1:0] n23971;
  wire [1:0] n23972;
  wire [11:0] n23985;
  wire [63:0] n23990;
  wire [53:0] n23991;
  reg n23992;
  reg [7:0] n23993;
  reg [9:0] n23994;
  reg [9:0] n23995;
  reg n23996;
  reg n23997;
  reg [1:0] n23998;
  reg n23999;
  reg [7:0] n24000;
  reg [11:0] n24001;
  reg [11:0] n24002;
  assign regbus_dout = n23704; //(module output)
  assign tick = borrow_out; //(module output)
  assign soundout = soundval; //(module output)
  assign ssbus_dout = \iss_sound.bus_dout ; //(module output)
  // sound_module:51
  assign reg_vol = \ireg_vol.dout ;
  // sound_module:52
  assign reg_shftfb = \ireg_shftfb.dout ;
  // sound_module:53
  assign reg_outval = \ireg_outval.dout ;
  // sound_module:54
  assign reg_l8shft = \ireg_l8shft.dout ;
  // sound_module:55
  assign reg_tback = \ireg_tback.dout ;
  // sound_module:56
  assign reg_ctl = \ireg_ctl.dout ;
  // sound_module:57
  assign reg_count = \ireg_count.dout ;
  // sound_module:58
  assign reg_misc = \ireg_misc.dout ;
  // sound_module:67
  assign reg_outval_readback = soundval;
  // sound_module:68
  assign reg_l8shft_readback = n23706;
  // sound_module:69
  assign reg_ctl_readback = n23711;
  // sound_module:70
  assign reg_count_readback = counter;
  // sound_module:71
  assign reg_misc_readback = n23718;
  // sound_module:74
  assign reg_wired_or = n23990;
  // sound_module:76
  assign timer_on = n23992;
  // sound_module:77
  assign timer_reload = n23719;
  // sound_module:80
  assign counter = n23993;
  // sound_module:81
  assign prescalecounter = n23994;
  // sound_module:82
  assign prescaleborder = n23995;
  // sound_module:83
  assign timer_done = n23996;
  // sound_module:84
  assign borrow_out = n23997;
  // sound_module:85
  assign turbocnt = n23998;
  // sound_module:87
  assign nextsample = n23999;
  // sound_module:88
  assign soundval = n24000;
  // sound_module:89
  assign shiftreg = n24001;
  // sound_module:90
  assign switches = n24002;
  // sound_module:94
  assign ss_sound_back = n23991;
  // sound_module:98
  lynx_ereg_ss_2_669538d2b1 iss_sound (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_sound_back),
    .bus_dout(\iss_sound.bus_dout ),
    .dout(ss_sound));
  // sound_module:100
  lynx_ereg_0_626552c312 ireg_vol (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_vol),
    .bus_dout(\ireg_vol.bus_dout ),
    .dout(\ireg_vol.dout ),
    .written());
  // sound_module:101
  lynx_ereg_0_de2cd86077 ireg_shftfb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_shftfb),
    .bus_dout(\ireg_shftfb.bus_dout ),
    .dout(\ireg_shftfb.dout ),
    .written(reg_shftfb_written));
  // sound_module:102
  lynx_ereg_0_9f31fde1aa ireg_outval (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_outval_readback),
    .bus_dout(\ireg_outval.bus_dout ),
    .dout(\ireg_outval.dout ),
    .written(reg_outval_written));
  // sound_module:103
  lynx_ereg_0_4386a86cc9 ireg_l8shft (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_l8shft_readback),
    .bus_dout(\ireg_l8shft.bus_dout ),
    .dout(\ireg_l8shft.dout ),
    .written(reg_l8shft_written));
  // sound_module:104
  lynx_ereg_0_0ebea0cf62 ireg_tback (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_tback),
    .bus_dout(\ireg_tback.bus_dout ),
    .dout(\ireg_tback.dout ),
    .written());
  // sound_module:105
  lynx_ereg_0_48f690739b ireg_ctl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctl_readback),
    .bus_dout(\ireg_ctl.bus_dout ),
    .dout(\ireg_ctl.dout ),
    .written(reg_ctl_written));
  // sound_module:106
  lynx_ereg_0_28d0dd0c2c ireg_count (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_count_readback),
    .bus_dout(\ireg_count.bus_dout ),
    .dout(\ireg_count.dout ),
    .written(reg_count_written));
  // sound_module:107
  lynx_ereg_0_64ebc37c09 ireg_misc (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_misc_readback),
    .bus_dout(\ireg_misc.bus_dout ),
    .dout(\ireg_misc.dout ),
    .written(reg_misc_written));
  // sound_module:112
  assign n23690 = reg_wired_or[63:56];
  // sound_module:114
  assign n23691 = reg_wired_or[55:48];
  // sound_module:114
  assign n23692 = n23690 | n23691;
  // sound_module:114
  assign n23693 = reg_wired_or[47:40];
  // sound_module:114
  assign n23694 = n23692 | n23693;
  // sound_module:114
  assign n23695 = reg_wired_or[39:32];
  // sound_module:114
  assign n23696 = n23694 | n23695;
  // sound_module:114
  assign n23697 = reg_wired_or[31:24];
  // sound_module:114
  assign n23698 = n23696 | n23697;
  // sound_module:114
  assign n23699 = reg_wired_or[23:16];
  // sound_module:114
  assign n23700 = n23698 | n23699;
  // sound_module:114
  assign n23701 = reg_wired_or[15:8];
  // sound_module:114
  assign n23702 = n23700 | n23701;
  // sound_module:114
  assign n23703 = reg_wired_or[7:0];
  // sound_module:114
  assign n23704 = n23702 | n23703;
  // sound_module:120
  assign n23706 = shiftreg[7:0];
  // sound_module:121
  assign n23707 = reg_ctl[7];
  // sound_module:121
  assign n23709 = {n23707, 1'b0};
  // sound_module:121
  assign n23710 = reg_ctl[5:0];
  // sound_module:121
  assign n23711 = {n23709, n23710};
  // sound_module:123
  assign n23712 = shiftreg[11:8];
  // sound_module:123
  assign n23713 = reg_misc[2];
  // sound_module:123
  assign n23714 = {n23712, n23713};
  // sound_module:123
  assign n23716 = {n23714, 1'b0};
  // sound_module:123
  assign n23717 = {n23716, countup_in};
  // sound_module:123
  assign n23718 = {n23717, borrow_out};
  // sound_module:129
  assign n23719 = reg_ctl[4];
  // sound_module:147
  assign n23725 = reg_ctl[2:0];
  // sound_module:147
  assign n23726 = {28'b0, n23725};  // uext
  // sound_module:148
  assign n23728 = n23726 == 31'b0000000000000000000000000000000;
  // sound_module:149
  assign n23730 = n23726 == 31'b0000000000000000000000000000001;
  // sound_module:150
  assign n23732 = n23726 == 31'b0000000000000000000000000000010;
  // sound_module:151
  assign n23734 = n23726 == 31'b0000000000000000000000000000011;
  // sound_module:152
  assign n23736 = n23726 == 31'b0000000000000000000000000000100;
  // sound_module:153
  assign n23738 = n23726 == 31'b0000000000000000000000000000101;
  // sound_module:154
  assign n23740 = n23726 == 31'b0000000000000000000000000000110;
  // sound_module:147
  assign n23741 = {n23740, n23738, n23736, n23734, n23732, n23730, n23728};
  // sound_module:147
  always @*
    case (n23741)
      7'b1000000: n23749 = 10'b1111111111;
      7'b0100000: n23749 = 10'b0111111111;
      7'b0010000: n23749 = 10'b0011111111;
      7'b0001000: n23749 = 10'b0001111111;
      7'b0000100: n23749 = 10'b0000111111;
      7'b0000010: n23749 = 10'b0000011111;
      7'b0000001: n23749 = 10'b0000001111;
      default: n23749 = prescaleborder;
    endcase
  // sound_module:160
  assign n23750 = ss_sound[7:0];
  // sound_module:161
  assign n23751 = ss_sound[19:8];
  // sound_module:162
  assign n23752 = ss_sound[31:20];
  // sound_module:163
  assign n23753 = ss_sound[41:32];
  // sound_module:164
  assign n23754 = ss_sound[49:42];
  // sound_module:165
  assign n23755 = ss_sound[50];
  // sound_module:166
  assign n23756 = ss_sound[51];
  // sound_module:167
  assign n23757 = ss_sound[52];
  // sound_module:168
  assign n23758 = ss_sound[53];
  // sound_module:174
  assign n23760 = turbocnt + 2'b01;
  // sound_module:177
  assign n23761 = ~turbo;
  // sound_module:177
  assign n23763 = turbocnt == 2'b00;
  // sound_module:177
  assign n23764 = n23761 | n23763;
  // sound_module:178
  assign n23766 = $unsigned(prescalecounter) >= $unsigned(prescaleborder);
  // sound_module:180
  assign n23767 = reg_ctl[2:0];
  // sound_module:180
  assign n23769 = n23767 != 3'b111;
  // sound_module:180
  assign n23772 = n23769 ? 1'b1 : 1'b0;
  // sound_module:184
  assign n23774 = prescalecounter + 10'b0000000001;
  // sound_module:178
  assign n23776 = n23766 ? 10'b0000000000 : n23774;
  // sound_module:178
  assign n23778 = n23766 ? n23772 : 1'b0;
  // sound_module:176
  assign n23779 = n23782 ? n23776 : prescalecounter;
  // sound_module:177
  assign n23781 = n23764 ? n23778 : 1'b0;
  // sound_module:176
  assign n23782 = n23764 & timer_on;
  // sound_module:176
  assign n23784 = timer_on ? n23781 : 1'b0;
  // sound_module:192
  assign n23786 = ~timer_done;
  // sound_module:192
  assign n23787 = timer_reload | n23786;
  // sound_module:192
  assign n23788 = n23787 & timer_on;
  // sound_module:194
  assign n23789 = reg_ctl[2:0];
  // sound_module:194
  assign n23791 = n23789 == 3'b111;
  // sound_module:194
  assign n23792 = countup_in & n23791;
  // sound_module:194
  assign n23794 = n23792 ? 1'b1 : n23784;
  // sound_module:199
  assign n23796 = counter - 8'b00000001;
  // sound_module:200
  assign n23798 = counter == 8'b00000000;
  // sound_module:204
  assign n23800 = timer_reload ? reg_tback : 8'b00000000;
  // sound_module:204
  assign n23802 = timer_reload ? timer_done : 1'b1;
  // sound_module:200
  assign n23803 = n23798 ? n23800 : n23796;
  // sound_module:192
  assign n23804 = n23818 ? n23802 : timer_done;
  // sound_module:200
  assign n23807 = n23798 ? 1'b1 : 1'b0;
  // sound_module:200
  assign n23810 = n23798 ? 1'b1 : 1'b0;
  // sound_module:192
  assign n23811 = n23817 ? n23803 : counter;
  // sound_module:198
  assign n23812 = n23798 & n23794;
  // sound_module:198
  assign n23814 = n23794 ? n23807 : 1'b0;
  // sound_module:198
  assign n23816 = n23794 ? n23810 : 1'b0;
  // sound_module:192
  assign n23817 = n23794 & n23788;
  // sound_module:192
  assign n23818 = n23812 & n23788;
  // sound_module:192
  assign n23820 = n23788 ? n23814 : 1'b0;
  // sound_module:192
  assign n23823 = n23788 ? n23816 : 1'b0;
  // sound_module:235
  assign n23826 = switches[0];
  // sound_module:236
  assign n23827 = shiftreg[0];
  // sound_module:236
  assign n23829 = 1'b0 ^ n23827;
  // sound_module:235
  assign n23831 = n23826 ? n23829 : 1'b0;
  // sound_module:235
  assign n23833 = switches[1];
  // sound_module:236
  assign n23834 = shiftreg[1];
  // sound_module:236
  assign n23835 = n23831 ^ n23834;
  // sound_module:235
  assign n23836 = n23833 ? n23835 : n23831;
  // sound_module:235
  assign n23837 = switches[2];
  // sound_module:236
  assign n23838 = shiftreg[2];
  // sound_module:236
  assign n23839 = n23836 ^ n23838;
  // sound_module:235
  assign n23840 = n23837 ? n23839 : n23836;
  // sound_module:235
  assign n23841 = switches[3];
  // sound_module:236
  assign n23842 = shiftreg[3];
  // sound_module:236
  assign n23843 = n23840 ^ n23842;
  // sound_module:235
  assign n23844 = n23841 ? n23843 : n23840;
  // sound_module:235
  assign n23845 = switches[4];
  // sound_module:236
  assign n23846 = shiftreg[4];
  // sound_module:236
  assign n23847 = n23844 ^ n23846;
  // sound_module:235
  assign n23848 = n23845 ? n23847 : n23844;
  // sound_module:235
  assign n23849 = switches[5];
  // sound_module:236
  assign n23850 = shiftreg[5];
  // sound_module:236
  assign n23851 = n23848 ^ n23850;
  // sound_module:235
  assign n23852 = n23849 ? n23851 : n23848;
  // sound_module:235
  assign n23853 = switches[6];
  // sound_module:236
  assign n23854 = shiftreg[6];
  // sound_module:236
  assign n23855 = n23852 ^ n23854;
  // sound_module:235
  assign n23856 = n23853 ? n23855 : n23852;
  // sound_module:235
  assign n23857 = switches[7];
  // sound_module:236
  assign n23858 = shiftreg[7];
  // sound_module:236
  assign n23859 = n23856 ^ n23858;
  // sound_module:235
  assign n23860 = n23857 ? n23859 : n23856;
  // sound_module:235
  assign n23861 = switches[8];
  // sound_module:236
  assign n23862 = shiftreg[8];
  // sound_module:236
  assign n23863 = n23860 ^ n23862;
  // sound_module:235
  assign n23864 = n23861 ? n23863 : n23860;
  // sound_module:235
  assign n23865 = switches[9];
  // sound_module:236
  assign n23866 = shiftreg[9];
  // sound_module:236
  assign n23867 = n23864 ^ n23866;
  // sound_module:235
  assign n23868 = n23865 ? n23867 : n23864;
  // sound_module:235
  assign n23869 = switches[10];
  // sound_module:236
  assign n23870 = shiftreg[10];
  // sound_module:236
  assign n23871 = n23868 ^ n23870;
  // sound_module:235
  assign n23872 = n23869 ? n23871 : n23868;
  // sound_module:235
  assign n23873 = switches[11];
  // sound_module:236
  assign n23874 = shiftreg[11];
  // sound_module:236
  assign n23875 = n23872 ^ n23874;
  // sound_module:235
  assign n23876 = n23873 ? n23875 : n23872;
  // sound_module:239
  assign n23877 = ~n23876;
  // sound_module:241
  assign n23878 = shiftreg[10:0];
  // sound_module:241
  assign n23879 = {n23878, n23877};
  // sound_module:242
  assign n23880 = reg_ctl[5];
  // sound_module:244
  assign n23881 = {{24{soundval[7]}}, soundval}; // sext
  // sound_module:244
  assign n23882 = {{24{reg_vol[7]}}, reg_vol}; // sext
  // sound_module:244
  assign n23883 = n23881 + n23882;
  // sound_module:244
  assign n23885 = $signed(n23883) > $signed(32'b00000000000000000000000001111111);
  // sound_module:247
  assign n23886 = soundval + reg_vol;
  // sound_module:244
  assign n23888 = n23885 ? 8'b01111111 : n23886;
  // sound_module:250
  assign n23889 = {{24{soundval[7]}}, soundval}; // sext
  // sound_module:250
  assign n23890 = {{24{reg_vol[7]}}, reg_vol}; // sext
  // sound_module:250
  assign n23891 = n23889 - n23890;
  // sound_module:250
  assign n23893 = $signed(n23891) < $signed(32'b11111111111111111111111110000000);
  // sound_module:253
  assign n23894 = soundval - reg_vol;
  // sound_module:250
  assign n23896 = n23893 ? 8'b10000001 : n23894;
  // sound_module:243
  assign n23897 = n23877 ? n23888 : n23896;
  // sound_module:260
  assign n23898 = -reg_vol;
  // sound_module:257
  assign n23899 = n23877 ? reg_vol : n23898;
  // sound_module:242
  assign n23900 = n23880 ? n23897 : n23899;
  // sound_module:218
  assign n23901 = nextsample ? n23900 : soundval;
  // sound_module:218
  assign n23902 = nextsample ? n23879 : shiftreg;
  // sound_module:268
  assign n23904 = reg_shftfb[7];
  // sound_module:269
  assign n23905 = reg_shftfb[6];
  // sound_module:270
  assign n23906 = reg_shftfb[5:0];
  // sound_module:267
  assign n23907 = {n23904, n23905};
  // sound_module:90
  assign n23908 = switches[5:0];
  // sound_module:170
  assign n23909 = n23945 ? n23906 : n23908;
  // sound_module:90
  assign n23910 = switches[11:10];
  // sound_module:170
  assign n23911 = n23949 ? n23907 : n23910;
  // sound_module:273
  assign n23912 = reg_outval_written ? reg_outval : n23901;
  // sound_module:89
  assign n23913 = n23902[7:0];
  // sound_module:277
  assign n23914 = reg_l8shft_written ? reg_l8shft : n23913;
  // sound_module:89
  assign n23915 = n23902[11:8];
  // sound_module:282
  assign n23916 = reg_ctl[7];
  // sound_module:283
  assign n23917 = reg_ctl[3];
  // sound_module:284
  assign n23918 = reg_ctl[6];
  // sound_module:281
  assign n23920 = n23928 ? 1'b0 : n23804;
  // sound_module:288
  assign n23921 = reg_ctl[6];
  // sound_module:288
  assign n23922 = reg_ctl[3];
  // sound_module:288
  assign n23923 = n23921 | n23922;
  // sound_module:281
  assign n23925 = n23927 ? 10'b0000000000 : n23779;
  // sound_module:170
  assign n23926 = n23934 ? n23917 : timer_on;
  // sound_module:281
  assign n23927 = n23923 & reg_ctl_written;
  // sound_module:281
  assign n23928 = n23918 & reg_ctl_written;
  // sound_module:90
  assign n23929 = switches[7];
  // sound_module:170
  assign n23930 = n23947 ? n23916 : n23929;
  // sound_module:293
  assign n23931 = reg_count_written ? reg_count : n23811;
  // sound_module:298
  assign n23932 = reg_misc[7:4];
  // sound_module:297
  assign n23933 = reg_misc_written ? n23932 : n23915;
  // sound_module:170
  assign n23934 = reg_ctl_written & ce;
  // sound_module:170
  assign n23935 = ce ? n23931 : counter;
  // sound_module:170
  assign n23936 = ce ? n23925 : prescalecounter;
  // sound_module:170
  assign n23937 = ce ? n23920 : timer_done;
  // sound_module:170
  assign n23938 = ce ? n23820 : borrow_out;
  // sound_module:170
  assign n23939 = ce ? n23760 : turbocnt;
  // sound_module:170
  assign n23940 = ce ? n23823 : nextsample;
  // sound_module:170
  assign n23941 = ce ? n23912 : soundval;
  // sound_module:170
  assign n23942 = {n23933, n23914};
  // sound_module:170
  assign n23943 = ce ? n23942 : shiftreg;
  // sound_module:170
  assign n23945 = reg_shftfb_written & ce;
  // sound_module:170
  assign n23947 = reg_ctl_written & ce;
  // sound_module:170
  assign n23949 = reg_shftfb_written & ce;
  // sound_module:158
  assign n23952 = reset ? n23755 : n23926;
  // sound_module:158
  assign n23953 = reset ? n23754 : n23935;
  // sound_module:158
  assign n23954 = reset ? n23753 : n23936;
  // sound_module:158
  assign n23955 = reset ? n23756 : n23937;
  // sound_module:158
  assign n23956 = reset ? n23757 : n23938;
  // sound_module:158
  assign n23957 = reset ? turbocnt : n23939;
  // sound_module:158
  assign n23958 = reset ? n23758 : n23940;
  // sound_module:158
  assign n23959 = reset ? n23750 : n23941;
  // sound_module:158
  assign n23960 = reset ? n23751 : n23943;
  // sound_module:162
  assign n23961 = n23752[5:0];
  // sound_module:158
  assign n23962 = reset ? n23961 : n23909;
  // sound_module:162
  assign n23963 = n23752[6];
  // sound_module:90
  assign n23964 = switches[6];
  // sound_module:158
  assign n23965 = reset ? n23963 : n23964;
  // sound_module:162
  assign n23966 = n23752[7];
  // sound_module:158
  assign n23967 = reset ? n23966 : n23930;
  // sound_module:162
  assign n23968 = n23752[9:8];
  // sound_module:90
  assign n23969 = switches[9:8];
  // sound_module:158
  assign n23970 = reset ? n23968 : n23969;
  // sound_module:162
  assign n23971 = n23752[11:10];
  // sound_module:158
  assign n23972 = reset ? n23971 : n23911;
  // sound_module:145
  assign n23985 = {n23972, n23970, n23967, n23965, n23962};
  // sound_module:74
  assign n23990 = {\ireg_vol.bus_dout , \ireg_shftfb.bus_dout , \ireg_outval.bus_dout , \ireg_l8shft.bus_dout , \ireg_tback.bus_dout , \ireg_ctl.bus_dout , \ireg_count.bus_dout , \ireg_misc.bus_dout };
  // sound_module:94
  assign n23991 = {nextsample, borrow_out, timer_done, timer_on, counter, prescalecounter, switches, shiftreg, soundval};
  // sound_module:145
  always @(posedge clk)
    n23992 <= n23952;
  // sound_module:145
  always @(posedge clk)
    n23993 <= n23953;
  initial
    n23993 = 8'b00000000;
  // sound_module:145
  always @(posedge clk)
    n23994 <= n23954;
  initial
    n23994 = 10'b0000000000;
  // sound_module:145
  always @(posedge clk)
    n23995 <= n23749;
  initial
    n23995 = 10'b0000001111;
  // sound_module:145
  always @(posedge clk)
    n23996 <= n23955;
  initial
    n23996 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n23997 <= n23956;
  initial
    n23997 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n23998 <= n23957;
  initial
    n23998 = 2'b00;
  // sound_module:145
  always @(posedge clk)
    n23999 <= n23958;
  initial
    n23999 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n24000 <= n23959;
  initial
    n24000 = 8'b00000000;
  // sound_module:145
  always @(posedge clk)
    n24001 <= n23960;
  initial
    n24001 = 12'b000000000000;
  // sound_module:145
  always @(posedge clk)
    n24002 <= n23985;
  initial
    n24002 = 12'b000000000000;
endmodule

module lynx_sound_module_1_7372202333
  (input  clk,
   input  ce,
   input  reset,
   input  turbo,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  countup_in,
   output tick,
   output [7:0] soundout,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_vol;
  wire [7:0] reg_shftfb;
  wire [7:0] reg_outval;
  wire [7:0] reg_l8shft;
  wire [7:0] reg_tback;
  wire [7:0] reg_ctl;
  wire [7:0] reg_count;
  wire [7:0] reg_misc;
  wire reg_shftfb_written;
  wire reg_outval_written;
  wire reg_l8shft_written;
  wire reg_ctl_written;
  wire reg_count_written;
  wire reg_misc_written;
  wire [7:0] reg_outval_readback;
  wire [7:0] reg_l8shft_readback;
  wire [7:0] reg_ctl_readback;
  wire [7:0] reg_count_readback;
  wire [7:0] reg_misc_readback;
  wire [63:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire [7:0] counter;
  wire [9:0] prescalecounter;
  wire [9:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire nextsample;
  wire [7:0] soundval;
  wire [11:0] shiftreg;
  wire [11:0] switches;
  wire [53:0] ss_sound;
  wire [53:0] ss_sound_back;
  wire [63:0] \iss_sound.bus_dout ;
  wire [7:0] \ireg_vol.bus_dout ;
  wire [7:0] \ireg_vol.dout ;
  wire \ireg_vol.written ;
  wire [7:0] \ireg_shftfb.bus_dout ;
  wire [7:0] \ireg_shftfb.dout ;
  wire [7:0] \ireg_outval.bus_dout ;
  wire [7:0] \ireg_outval.dout ;
  wire [7:0] \ireg_l8shft.bus_dout ;
  wire [7:0] \ireg_l8shft.dout ;
  wire [7:0] \ireg_tback.bus_dout ;
  wire [7:0] \ireg_tback.dout ;
  wire \ireg_tback.written ;
  wire [7:0] \ireg_ctl.bus_dout ;
  wire [7:0] \ireg_ctl.dout ;
  wire [7:0] \ireg_count.bus_dout ;
  wire [7:0] \ireg_count.dout ;
  wire [7:0] \ireg_misc.bus_dout ;
  wire [7:0] \ireg_misc.dout ;
  wire [7:0] n23321;
  wire [7:0] n23322;
  wire [7:0] n23323;
  wire [7:0] n23324;
  wire [7:0] n23325;
  wire [7:0] n23326;
  wire [7:0] n23327;
  wire [7:0] n23328;
  wire [7:0] n23329;
  wire [7:0] n23330;
  wire [7:0] n23331;
  wire [7:0] n23332;
  wire [7:0] n23333;
  wire [7:0] n23334;
  wire [7:0] n23335;
  wire [7:0] n23337;
  wire n23338;
  wire [1:0] n23340;
  wire [5:0] n23341;
  wire [7:0] n23342;
  wire [3:0] n23343;
  wire n23344;
  wire [4:0] n23345;
  wire [5:0] n23347;
  wire [6:0] n23348;
  wire [7:0] n23349;
  wire n23350;
  wire [2:0] n23356;
  wire [30:0] n23357;
  wire n23359;
  wire n23361;
  wire n23363;
  wire n23365;
  wire n23367;
  wire n23369;
  wire n23371;
  wire [6:0] n23372;
  reg [9:0] n23380;
  wire [7:0] n23381;
  wire [11:0] n23382;
  wire [11:0] n23383;
  wire [9:0] n23384;
  wire [7:0] n23385;
  wire n23386;
  wire n23387;
  wire n23388;
  wire n23389;
  wire [1:0] n23391;
  wire n23392;
  wire n23394;
  wire n23395;
  wire n23397;
  wire [2:0] n23398;
  wire n23400;
  wire n23403;
  wire [9:0] n23405;
  wire [9:0] n23407;
  wire n23409;
  wire [9:0] n23410;
  wire n23412;
  wire n23413;
  wire n23415;
  wire n23417;
  wire n23418;
  wire n23419;
  wire [2:0] n23420;
  wire n23422;
  wire n23423;
  wire n23425;
  wire [7:0] n23427;
  wire n23429;
  wire [7:0] n23431;
  wire n23433;
  wire [7:0] n23434;
  wire n23435;
  wire n23438;
  wire n23441;
  wire [7:0] n23442;
  wire n23443;
  wire n23445;
  wire n23447;
  wire n23448;
  wire n23449;
  wire n23451;
  wire n23454;
  wire n23457;
  wire n23458;
  wire n23460;
  wire n23462;
  wire n23464;
  wire n23465;
  wire n23466;
  wire n23467;
  wire n23468;
  wire n23469;
  wire n23470;
  wire n23471;
  wire n23472;
  wire n23473;
  wire n23474;
  wire n23475;
  wire n23476;
  wire n23477;
  wire n23478;
  wire n23479;
  wire n23480;
  wire n23481;
  wire n23482;
  wire n23483;
  wire n23484;
  wire n23485;
  wire n23486;
  wire n23487;
  wire n23488;
  wire n23489;
  wire n23490;
  wire n23491;
  wire n23492;
  wire n23493;
  wire n23494;
  wire n23495;
  wire n23496;
  wire n23497;
  wire n23498;
  wire n23499;
  wire n23500;
  wire n23501;
  wire n23502;
  wire n23503;
  wire n23504;
  wire n23505;
  wire n23506;
  wire n23507;
  wire n23508;
  wire [10:0] n23509;
  wire [11:0] n23510;
  wire n23511;
  wire [31:0] n23512;
  wire [31:0] n23513;
  wire [31:0] n23514;
  wire n23516;
  wire [7:0] n23517;
  wire [7:0] n23519;
  wire [31:0] n23520;
  wire [31:0] n23521;
  wire [31:0] n23522;
  wire n23524;
  wire [7:0] n23525;
  wire [7:0] n23527;
  wire [7:0] n23528;
  wire [7:0] n23529;
  wire [7:0] n23530;
  wire [7:0] n23531;
  wire [7:0] n23532;
  wire [11:0] n23533;
  wire n23535;
  wire n23536;
  wire [5:0] n23537;
  wire [1:0] n23538;
  wire [5:0] n23539;
  wire [5:0] n23540;
  wire [1:0] n23541;
  wire [1:0] n23542;
  wire [7:0] n23543;
  wire [7:0] n23544;
  wire [7:0] n23545;
  wire [3:0] n23546;
  wire n23547;
  wire n23548;
  wire n23549;
  wire n23551;
  wire n23552;
  wire n23553;
  wire n23554;
  wire [9:0] n23556;
  wire n23557;
  wire n23558;
  wire n23559;
  wire n23560;
  wire n23561;
  wire [7:0] n23562;
  wire [3:0] n23563;
  wire [3:0] n23564;
  wire n23565;
  wire [7:0] n23566;
  wire [9:0] n23567;
  wire n23568;
  wire n23569;
  wire [1:0] n23570;
  wire n23571;
  wire [7:0] n23572;
  wire [11:0] n23573;
  wire [11:0] n23574;
  wire n23576;
  wire n23578;
  wire n23580;
  wire n23583;
  wire [7:0] n23584;
  wire [9:0] n23585;
  wire n23586;
  wire n23587;
  wire [1:0] n23588;
  wire n23589;
  wire [7:0] n23590;
  wire [11:0] n23591;
  wire [5:0] n23592;
  wire [5:0] n23593;
  wire n23594;
  wire n23595;
  wire n23596;
  wire n23597;
  wire n23598;
  wire [1:0] n23599;
  wire [1:0] n23600;
  wire [1:0] n23601;
  wire [1:0] n23602;
  wire [1:0] n23603;
  wire [11:0] n23616;
  wire [63:0] n23621;
  wire [53:0] n23622;
  reg n23623;
  reg [7:0] n23624;
  reg [9:0] n23625;
  reg [9:0] n23626;
  reg n23627;
  reg n23628;
  reg [1:0] n23629;
  reg n23630;
  reg [7:0] n23631;
  reg [11:0] n23632;
  reg [11:0] n23633;
  assign regbus_dout = n23335; //(module output)
  assign tick = borrow_out; //(module output)
  assign soundout = soundval; //(module output)
  assign ssbus_dout = \iss_sound.bus_dout ; //(module output)
  // sound_module:51
  assign reg_vol = \ireg_vol.dout ;
  // sound_module:52
  assign reg_shftfb = \ireg_shftfb.dout ;
  // sound_module:53
  assign reg_outval = \ireg_outval.dout ;
  // sound_module:54
  assign reg_l8shft = \ireg_l8shft.dout ;
  // sound_module:55
  assign reg_tback = \ireg_tback.dout ;
  // sound_module:56
  assign reg_ctl = \ireg_ctl.dout ;
  // sound_module:57
  assign reg_count = \ireg_count.dout ;
  // sound_module:58
  assign reg_misc = \ireg_misc.dout ;
  // sound_module:67
  assign reg_outval_readback = soundval;
  // sound_module:68
  assign reg_l8shft_readback = n23337;
  // sound_module:69
  assign reg_ctl_readback = n23342;
  // sound_module:70
  assign reg_count_readback = counter;
  // sound_module:71
  assign reg_misc_readback = n23349;
  // sound_module:74
  assign reg_wired_or = n23621;
  // sound_module:76
  assign timer_on = n23623;
  // sound_module:77
  assign timer_reload = n23350;
  // sound_module:80
  assign counter = n23624;
  // sound_module:81
  assign prescalecounter = n23625;
  // sound_module:82
  assign prescaleborder = n23626;
  // sound_module:83
  assign timer_done = n23627;
  // sound_module:84
  assign borrow_out = n23628;
  // sound_module:85
  assign turbocnt = n23629;
  // sound_module:87
  assign nextsample = n23630;
  // sound_module:88
  assign soundval = n23631;
  // sound_module:89
  assign shiftreg = n23632;
  // sound_module:90
  assign switches = n23633;
  // sound_module:94
  assign ss_sound_back = n23622;
  // sound_module:98
  lynx_ereg_ss_1_669538d2b1 iss_sound (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_sound_back),
    .bus_dout(\iss_sound.bus_dout ),
    .dout(ss_sound));
  // sound_module:100
  lynx_ereg_0_d47a7fb268 ireg_vol (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_vol),
    .bus_dout(\ireg_vol.bus_dout ),
    .dout(\ireg_vol.dout ),
    .written());
  // sound_module:101
  lynx_ereg_0_11546a1b3b ireg_shftfb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_shftfb),
    .bus_dout(\ireg_shftfb.bus_dout ),
    .dout(\ireg_shftfb.dout ),
    .written(reg_shftfb_written));
  // sound_module:102
  lynx_ereg_0_afd9678d9c ireg_outval (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_outval_readback),
    .bus_dout(\ireg_outval.bus_dout ),
    .dout(\ireg_outval.dout ),
    .written(reg_outval_written));
  // sound_module:103
  lynx_ereg_0_7f86e1d68c ireg_l8shft (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_l8shft_readback),
    .bus_dout(\ireg_l8shft.bus_dout ),
    .dout(\ireg_l8shft.dout ),
    .written(reg_l8shft_written));
  // sound_module:104
  lynx_ereg_0_6829ef6e55 ireg_tback (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_tback),
    .bus_dout(\ireg_tback.bus_dout ),
    .dout(\ireg_tback.dout ),
    .written());
  // sound_module:105
  lynx_ereg_0_77c7656cc3 ireg_ctl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctl_readback),
    .bus_dout(\ireg_ctl.bus_dout ),
    .dout(\ireg_ctl.dout ),
    .written(reg_ctl_written));
  // sound_module:106
  lynx_ereg_0_244daca6ff ireg_count (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_count_readback),
    .bus_dout(\ireg_count.bus_dout ),
    .dout(\ireg_count.dout ),
    .written(reg_count_written));
  // sound_module:107
  lynx_ereg_0_b983eaafb7 ireg_misc (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_misc_readback),
    .bus_dout(\ireg_misc.bus_dout ),
    .dout(\ireg_misc.dout ),
    .written(reg_misc_written));
  // sound_module:112
  assign n23321 = reg_wired_or[63:56];
  // sound_module:114
  assign n23322 = reg_wired_or[55:48];
  // sound_module:114
  assign n23323 = n23321 | n23322;
  // sound_module:114
  assign n23324 = reg_wired_or[47:40];
  // sound_module:114
  assign n23325 = n23323 | n23324;
  // sound_module:114
  assign n23326 = reg_wired_or[39:32];
  // sound_module:114
  assign n23327 = n23325 | n23326;
  // sound_module:114
  assign n23328 = reg_wired_or[31:24];
  // sound_module:114
  assign n23329 = n23327 | n23328;
  // sound_module:114
  assign n23330 = reg_wired_or[23:16];
  // sound_module:114
  assign n23331 = n23329 | n23330;
  // sound_module:114
  assign n23332 = reg_wired_or[15:8];
  // sound_module:114
  assign n23333 = n23331 | n23332;
  // sound_module:114
  assign n23334 = reg_wired_or[7:0];
  // sound_module:114
  assign n23335 = n23333 | n23334;
  // sound_module:120
  assign n23337 = shiftreg[7:0];
  // sound_module:121
  assign n23338 = reg_ctl[7];
  // sound_module:121
  assign n23340 = {n23338, 1'b0};
  // sound_module:121
  assign n23341 = reg_ctl[5:0];
  // sound_module:121
  assign n23342 = {n23340, n23341};
  // sound_module:123
  assign n23343 = shiftreg[11:8];
  // sound_module:123
  assign n23344 = reg_misc[2];
  // sound_module:123
  assign n23345 = {n23343, n23344};
  // sound_module:123
  assign n23347 = {n23345, 1'b0};
  // sound_module:123
  assign n23348 = {n23347, countup_in};
  // sound_module:123
  assign n23349 = {n23348, borrow_out};
  // sound_module:129
  assign n23350 = reg_ctl[4];
  // sound_module:147
  assign n23356 = reg_ctl[2:0];
  // sound_module:147
  assign n23357 = {28'b0, n23356};  // uext
  // sound_module:148
  assign n23359 = n23357 == 31'b0000000000000000000000000000000;
  // sound_module:149
  assign n23361 = n23357 == 31'b0000000000000000000000000000001;
  // sound_module:150
  assign n23363 = n23357 == 31'b0000000000000000000000000000010;
  // sound_module:151
  assign n23365 = n23357 == 31'b0000000000000000000000000000011;
  // sound_module:152
  assign n23367 = n23357 == 31'b0000000000000000000000000000100;
  // sound_module:153
  assign n23369 = n23357 == 31'b0000000000000000000000000000101;
  // sound_module:154
  assign n23371 = n23357 == 31'b0000000000000000000000000000110;
  // sound_module:147
  assign n23372 = {n23371, n23369, n23367, n23365, n23363, n23361, n23359};
  // sound_module:147
  always @*
    case (n23372)
      7'b1000000: n23380 = 10'b1111111111;
      7'b0100000: n23380 = 10'b0111111111;
      7'b0010000: n23380 = 10'b0011111111;
      7'b0001000: n23380 = 10'b0001111111;
      7'b0000100: n23380 = 10'b0000111111;
      7'b0000010: n23380 = 10'b0000011111;
      7'b0000001: n23380 = 10'b0000001111;
      default: n23380 = prescaleborder;
    endcase
  // sound_module:160
  assign n23381 = ss_sound[7:0];
  // sound_module:161
  assign n23382 = ss_sound[19:8];
  // sound_module:162
  assign n23383 = ss_sound[31:20];
  // sound_module:163
  assign n23384 = ss_sound[41:32];
  // sound_module:164
  assign n23385 = ss_sound[49:42];
  // sound_module:165
  assign n23386 = ss_sound[50];
  // sound_module:166
  assign n23387 = ss_sound[51];
  // sound_module:167
  assign n23388 = ss_sound[52];
  // sound_module:168
  assign n23389 = ss_sound[53];
  // sound_module:174
  assign n23391 = turbocnt + 2'b01;
  // sound_module:177
  assign n23392 = ~turbo;
  // sound_module:177
  assign n23394 = turbocnt == 2'b00;
  // sound_module:177
  assign n23395 = n23392 | n23394;
  // sound_module:178
  assign n23397 = $unsigned(prescalecounter) >= $unsigned(prescaleborder);
  // sound_module:180
  assign n23398 = reg_ctl[2:0];
  // sound_module:180
  assign n23400 = n23398 != 3'b111;
  // sound_module:180
  assign n23403 = n23400 ? 1'b1 : 1'b0;
  // sound_module:184
  assign n23405 = prescalecounter + 10'b0000000001;
  // sound_module:178
  assign n23407 = n23397 ? 10'b0000000000 : n23405;
  // sound_module:178
  assign n23409 = n23397 ? n23403 : 1'b0;
  // sound_module:176
  assign n23410 = n23413 ? n23407 : prescalecounter;
  // sound_module:177
  assign n23412 = n23395 ? n23409 : 1'b0;
  // sound_module:176
  assign n23413 = n23395 & timer_on;
  // sound_module:176
  assign n23415 = timer_on ? n23412 : 1'b0;
  // sound_module:192
  assign n23417 = ~timer_done;
  // sound_module:192
  assign n23418 = timer_reload | n23417;
  // sound_module:192
  assign n23419 = n23418 & timer_on;
  // sound_module:194
  assign n23420 = reg_ctl[2:0];
  // sound_module:194
  assign n23422 = n23420 == 3'b111;
  // sound_module:194
  assign n23423 = countup_in & n23422;
  // sound_module:194
  assign n23425 = n23423 ? 1'b1 : n23415;
  // sound_module:199
  assign n23427 = counter - 8'b00000001;
  // sound_module:200
  assign n23429 = counter == 8'b00000000;
  // sound_module:204
  assign n23431 = timer_reload ? reg_tback : 8'b00000000;
  // sound_module:204
  assign n23433 = timer_reload ? timer_done : 1'b1;
  // sound_module:200
  assign n23434 = n23429 ? n23431 : n23427;
  // sound_module:192
  assign n23435 = n23449 ? n23433 : timer_done;
  // sound_module:200
  assign n23438 = n23429 ? 1'b1 : 1'b0;
  // sound_module:200
  assign n23441 = n23429 ? 1'b1 : 1'b0;
  // sound_module:192
  assign n23442 = n23448 ? n23434 : counter;
  // sound_module:198
  assign n23443 = n23429 & n23425;
  // sound_module:198
  assign n23445 = n23425 ? n23438 : 1'b0;
  // sound_module:198
  assign n23447 = n23425 ? n23441 : 1'b0;
  // sound_module:192
  assign n23448 = n23425 & n23419;
  // sound_module:192
  assign n23449 = n23443 & n23419;
  // sound_module:192
  assign n23451 = n23419 ? n23445 : 1'b0;
  // sound_module:192
  assign n23454 = n23419 ? n23447 : 1'b0;
  // sound_module:235
  assign n23457 = switches[0];
  // sound_module:236
  assign n23458 = shiftreg[0];
  // sound_module:236
  assign n23460 = 1'b0 ^ n23458;
  // sound_module:235
  assign n23462 = n23457 ? n23460 : 1'b0;
  // sound_module:235
  assign n23464 = switches[1];
  // sound_module:236
  assign n23465 = shiftreg[1];
  // sound_module:236
  assign n23466 = n23462 ^ n23465;
  // sound_module:235
  assign n23467 = n23464 ? n23466 : n23462;
  // sound_module:235
  assign n23468 = switches[2];
  // sound_module:236
  assign n23469 = shiftreg[2];
  // sound_module:236
  assign n23470 = n23467 ^ n23469;
  // sound_module:235
  assign n23471 = n23468 ? n23470 : n23467;
  // sound_module:235
  assign n23472 = switches[3];
  // sound_module:236
  assign n23473 = shiftreg[3];
  // sound_module:236
  assign n23474 = n23471 ^ n23473;
  // sound_module:235
  assign n23475 = n23472 ? n23474 : n23471;
  // sound_module:235
  assign n23476 = switches[4];
  // sound_module:236
  assign n23477 = shiftreg[4];
  // sound_module:236
  assign n23478 = n23475 ^ n23477;
  // sound_module:235
  assign n23479 = n23476 ? n23478 : n23475;
  // sound_module:235
  assign n23480 = switches[5];
  // sound_module:236
  assign n23481 = shiftreg[5];
  // sound_module:236
  assign n23482 = n23479 ^ n23481;
  // sound_module:235
  assign n23483 = n23480 ? n23482 : n23479;
  // sound_module:235
  assign n23484 = switches[6];
  // sound_module:236
  assign n23485 = shiftreg[6];
  // sound_module:236
  assign n23486 = n23483 ^ n23485;
  // sound_module:235
  assign n23487 = n23484 ? n23486 : n23483;
  // sound_module:235
  assign n23488 = switches[7];
  // sound_module:236
  assign n23489 = shiftreg[7];
  // sound_module:236
  assign n23490 = n23487 ^ n23489;
  // sound_module:235
  assign n23491 = n23488 ? n23490 : n23487;
  // sound_module:235
  assign n23492 = switches[8];
  // sound_module:236
  assign n23493 = shiftreg[8];
  // sound_module:236
  assign n23494 = n23491 ^ n23493;
  // sound_module:235
  assign n23495 = n23492 ? n23494 : n23491;
  // sound_module:235
  assign n23496 = switches[9];
  // sound_module:236
  assign n23497 = shiftreg[9];
  // sound_module:236
  assign n23498 = n23495 ^ n23497;
  // sound_module:235
  assign n23499 = n23496 ? n23498 : n23495;
  // sound_module:235
  assign n23500 = switches[10];
  // sound_module:236
  assign n23501 = shiftreg[10];
  // sound_module:236
  assign n23502 = n23499 ^ n23501;
  // sound_module:235
  assign n23503 = n23500 ? n23502 : n23499;
  // sound_module:235
  assign n23504 = switches[11];
  // sound_module:236
  assign n23505 = shiftreg[11];
  // sound_module:236
  assign n23506 = n23503 ^ n23505;
  // sound_module:235
  assign n23507 = n23504 ? n23506 : n23503;
  // sound_module:239
  assign n23508 = ~n23507;
  // sound_module:241
  assign n23509 = shiftreg[10:0];
  // sound_module:241
  assign n23510 = {n23509, n23508};
  // sound_module:242
  assign n23511 = reg_ctl[5];
  // sound_module:244
  assign n23512 = {{24{soundval[7]}}, soundval}; // sext
  // sound_module:244
  assign n23513 = {{24{reg_vol[7]}}, reg_vol}; // sext
  // sound_module:244
  assign n23514 = n23512 + n23513;
  // sound_module:244
  assign n23516 = $signed(n23514) > $signed(32'b00000000000000000000000001111111);
  // sound_module:247
  assign n23517 = soundval + reg_vol;
  // sound_module:244
  assign n23519 = n23516 ? 8'b01111111 : n23517;
  // sound_module:250
  assign n23520 = {{24{soundval[7]}}, soundval}; // sext
  // sound_module:250
  assign n23521 = {{24{reg_vol[7]}}, reg_vol}; // sext
  // sound_module:250
  assign n23522 = n23520 - n23521;
  // sound_module:250
  assign n23524 = $signed(n23522) < $signed(32'b11111111111111111111111110000000);
  // sound_module:253
  assign n23525 = soundval - reg_vol;
  // sound_module:250
  assign n23527 = n23524 ? 8'b10000001 : n23525;
  // sound_module:243
  assign n23528 = n23508 ? n23519 : n23527;
  // sound_module:260
  assign n23529 = -reg_vol;
  // sound_module:257
  assign n23530 = n23508 ? reg_vol : n23529;
  // sound_module:242
  assign n23531 = n23511 ? n23528 : n23530;
  // sound_module:218
  assign n23532 = nextsample ? n23531 : soundval;
  // sound_module:218
  assign n23533 = nextsample ? n23510 : shiftreg;
  // sound_module:268
  assign n23535 = reg_shftfb[7];
  // sound_module:269
  assign n23536 = reg_shftfb[6];
  // sound_module:270
  assign n23537 = reg_shftfb[5:0];
  // sound_module:267
  assign n23538 = {n23535, n23536};
  // sound_module:90
  assign n23539 = switches[5:0];
  // sound_module:170
  assign n23540 = n23576 ? n23537 : n23539;
  // sound_module:90
  assign n23541 = switches[11:10];
  // sound_module:170
  assign n23542 = n23580 ? n23538 : n23541;
  // sound_module:273
  assign n23543 = reg_outval_written ? reg_outval : n23532;
  // sound_module:89
  assign n23544 = n23533[7:0];
  // sound_module:277
  assign n23545 = reg_l8shft_written ? reg_l8shft : n23544;
  // sound_module:89
  assign n23546 = n23533[11:8];
  // sound_module:282
  assign n23547 = reg_ctl[7];
  // sound_module:283
  assign n23548 = reg_ctl[3];
  // sound_module:284
  assign n23549 = reg_ctl[6];
  // sound_module:281
  assign n23551 = n23559 ? 1'b0 : n23435;
  // sound_module:288
  assign n23552 = reg_ctl[6];
  // sound_module:288
  assign n23553 = reg_ctl[3];
  // sound_module:288
  assign n23554 = n23552 | n23553;
  // sound_module:281
  assign n23556 = n23558 ? 10'b0000000000 : n23410;
  // sound_module:170
  assign n23557 = n23565 ? n23548 : timer_on;
  // sound_module:281
  assign n23558 = n23554 & reg_ctl_written;
  // sound_module:281
  assign n23559 = n23549 & reg_ctl_written;
  // sound_module:90
  assign n23560 = switches[7];
  // sound_module:170
  assign n23561 = n23578 ? n23547 : n23560;
  // sound_module:293
  assign n23562 = reg_count_written ? reg_count : n23442;
  // sound_module:298
  assign n23563 = reg_misc[7:4];
  // sound_module:297
  assign n23564 = reg_misc_written ? n23563 : n23546;
  // sound_module:170
  assign n23565 = reg_ctl_written & ce;
  // sound_module:170
  assign n23566 = ce ? n23562 : counter;
  // sound_module:170
  assign n23567 = ce ? n23556 : prescalecounter;
  // sound_module:170
  assign n23568 = ce ? n23551 : timer_done;
  // sound_module:170
  assign n23569 = ce ? n23451 : borrow_out;
  // sound_module:170
  assign n23570 = ce ? n23391 : turbocnt;
  // sound_module:170
  assign n23571 = ce ? n23454 : nextsample;
  // sound_module:170
  assign n23572 = ce ? n23543 : soundval;
  // sound_module:170
  assign n23573 = {n23564, n23545};
  // sound_module:170
  assign n23574 = ce ? n23573 : shiftreg;
  // sound_module:170
  assign n23576 = reg_shftfb_written & ce;
  // sound_module:170
  assign n23578 = reg_ctl_written & ce;
  // sound_module:170
  assign n23580 = reg_shftfb_written & ce;
  // sound_module:158
  assign n23583 = reset ? n23386 : n23557;
  // sound_module:158
  assign n23584 = reset ? n23385 : n23566;
  // sound_module:158
  assign n23585 = reset ? n23384 : n23567;
  // sound_module:158
  assign n23586 = reset ? n23387 : n23568;
  // sound_module:158
  assign n23587 = reset ? n23388 : n23569;
  // sound_module:158
  assign n23588 = reset ? turbocnt : n23570;
  // sound_module:158
  assign n23589 = reset ? n23389 : n23571;
  // sound_module:158
  assign n23590 = reset ? n23381 : n23572;
  // sound_module:158
  assign n23591 = reset ? n23382 : n23574;
  // sound_module:162
  assign n23592 = n23383[5:0];
  // sound_module:158
  assign n23593 = reset ? n23592 : n23540;
  // sound_module:162
  assign n23594 = n23383[6];
  // sound_module:90
  assign n23595 = switches[6];
  // sound_module:158
  assign n23596 = reset ? n23594 : n23595;
  // sound_module:162
  assign n23597 = n23383[7];
  // sound_module:158
  assign n23598 = reset ? n23597 : n23561;
  // sound_module:162
  assign n23599 = n23383[9:8];
  // sound_module:90
  assign n23600 = switches[9:8];
  // sound_module:158
  assign n23601 = reset ? n23599 : n23600;
  // sound_module:162
  assign n23602 = n23383[11:10];
  // sound_module:158
  assign n23603 = reset ? n23602 : n23542;
  // sound_module:145
  assign n23616 = {n23603, n23601, n23598, n23596, n23593};
  // sound_module:74
  assign n23621 = {\ireg_vol.bus_dout , \ireg_shftfb.bus_dout , \ireg_outval.bus_dout , \ireg_l8shft.bus_dout , \ireg_tback.bus_dout , \ireg_ctl.bus_dout , \ireg_count.bus_dout , \ireg_misc.bus_dout };
  // sound_module:94
  assign n23622 = {nextsample, borrow_out, timer_done, timer_on, counter, prescalecounter, switches, shiftreg, soundval};
  // sound_module:145
  always @(posedge clk)
    n23623 <= n23583;
  // sound_module:145
  always @(posedge clk)
    n23624 <= n23584;
  initial
    n23624 = 8'b00000000;
  // sound_module:145
  always @(posedge clk)
    n23625 <= n23585;
  initial
    n23625 = 10'b0000000000;
  // sound_module:145
  always @(posedge clk)
    n23626 <= n23380;
  initial
    n23626 = 10'b0000001111;
  // sound_module:145
  always @(posedge clk)
    n23627 <= n23586;
  initial
    n23627 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n23628 <= n23587;
  initial
    n23628 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n23629 <= n23588;
  initial
    n23629 = 2'b00;
  // sound_module:145
  always @(posedge clk)
    n23630 <= n23589;
  initial
    n23630 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n23631 <= n23590;
  initial
    n23631 = 8'b00000000;
  // sound_module:145
  always @(posedge clk)
    n23632 <= n23591;
  initial
    n23632 = 12'b000000000000;
  // sound_module:145
  always @(posedge clk)
    n23633 <= n23616;
  initial
    n23633 = 12'b000000000000;
endmodule

module lynx_sound_module_0_7effc293ac
  (input  clk,
   input  ce,
   input  reset,
   input  turbo,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  countup_in,
   output tick,
   output [7:0] soundout,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_vol;
  wire [7:0] reg_shftfb;
  wire [7:0] reg_outval;
  wire [7:0] reg_l8shft;
  wire [7:0] reg_tback;
  wire [7:0] reg_ctl;
  wire [7:0] reg_count;
  wire [7:0] reg_misc;
  wire reg_shftfb_written;
  wire reg_outval_written;
  wire reg_l8shft_written;
  wire reg_ctl_written;
  wire reg_count_written;
  wire reg_misc_written;
  wire [7:0] reg_outval_readback;
  wire [7:0] reg_l8shft_readback;
  wire [7:0] reg_ctl_readback;
  wire [7:0] reg_count_readback;
  wire [7:0] reg_misc_readback;
  wire [63:0] reg_wired_or;
  wire timer_on;
  wire timer_reload;
  wire [7:0] counter;
  wire [9:0] prescalecounter;
  wire [9:0] prescaleborder;
  wire timer_done;
  wire borrow_out;
  wire [1:0] turbocnt;
  wire nextsample;
  wire [7:0] soundval;
  wire [11:0] shiftreg;
  wire [11:0] switches;
  wire [53:0] ss_sound;
  wire [53:0] ss_sound_back;
  wire [63:0] \iss_sound.bus_dout ;
  wire [7:0] \ireg_vol.bus_dout ;
  wire [7:0] \ireg_vol.dout ;
  wire \ireg_vol.written ;
  wire [7:0] \ireg_shftfb.bus_dout ;
  wire [7:0] \ireg_shftfb.dout ;
  wire [7:0] \ireg_outval.bus_dout ;
  wire [7:0] \ireg_outval.dout ;
  wire [7:0] \ireg_l8shft.bus_dout ;
  wire [7:0] \ireg_l8shft.dout ;
  wire [7:0] \ireg_tback.bus_dout ;
  wire [7:0] \ireg_tback.dout ;
  wire \ireg_tback.written ;
  wire [7:0] \ireg_ctl.bus_dout ;
  wire [7:0] \ireg_ctl.dout ;
  wire [7:0] \ireg_count.bus_dout ;
  wire [7:0] \ireg_count.dout ;
  wire [7:0] \ireg_misc.bus_dout ;
  wire [7:0] \ireg_misc.dout ;
  wire [7:0] n22952;
  wire [7:0] n22953;
  wire [7:0] n22954;
  wire [7:0] n22955;
  wire [7:0] n22956;
  wire [7:0] n22957;
  wire [7:0] n22958;
  wire [7:0] n22959;
  wire [7:0] n22960;
  wire [7:0] n22961;
  wire [7:0] n22962;
  wire [7:0] n22963;
  wire [7:0] n22964;
  wire [7:0] n22965;
  wire [7:0] n22966;
  wire [7:0] n22968;
  wire n22969;
  wire [1:0] n22971;
  wire [5:0] n22972;
  wire [7:0] n22973;
  wire [3:0] n22974;
  wire n22975;
  wire [4:0] n22976;
  wire [5:0] n22978;
  wire [6:0] n22979;
  wire [7:0] n22980;
  wire n22981;
  wire [2:0] n22987;
  wire [30:0] n22988;
  wire n22990;
  wire n22992;
  wire n22994;
  wire n22996;
  wire n22998;
  wire n23000;
  wire n23002;
  wire [6:0] n23003;
  reg [9:0] n23011;
  wire [7:0] n23012;
  wire [11:0] n23013;
  wire [11:0] n23014;
  wire [9:0] n23015;
  wire [7:0] n23016;
  wire n23017;
  wire n23018;
  wire n23019;
  wire n23020;
  wire [1:0] n23022;
  wire n23023;
  wire n23025;
  wire n23026;
  wire n23028;
  wire [2:0] n23029;
  wire n23031;
  wire n23034;
  wire [9:0] n23036;
  wire [9:0] n23038;
  wire n23040;
  wire [9:0] n23041;
  wire n23043;
  wire n23044;
  wire n23046;
  wire n23048;
  wire n23049;
  wire n23050;
  wire [2:0] n23051;
  wire n23053;
  wire n23054;
  wire n23056;
  wire [7:0] n23058;
  wire n23060;
  wire [7:0] n23062;
  wire n23064;
  wire [7:0] n23065;
  wire n23066;
  wire n23069;
  wire n23072;
  wire [7:0] n23073;
  wire n23074;
  wire n23076;
  wire n23078;
  wire n23079;
  wire n23080;
  wire n23082;
  wire n23085;
  wire n23088;
  wire n23089;
  wire n23091;
  wire n23093;
  wire n23095;
  wire n23096;
  wire n23097;
  wire n23098;
  wire n23099;
  wire n23100;
  wire n23101;
  wire n23102;
  wire n23103;
  wire n23104;
  wire n23105;
  wire n23106;
  wire n23107;
  wire n23108;
  wire n23109;
  wire n23110;
  wire n23111;
  wire n23112;
  wire n23113;
  wire n23114;
  wire n23115;
  wire n23116;
  wire n23117;
  wire n23118;
  wire n23119;
  wire n23120;
  wire n23121;
  wire n23122;
  wire n23123;
  wire n23124;
  wire n23125;
  wire n23126;
  wire n23127;
  wire n23128;
  wire n23129;
  wire n23130;
  wire n23131;
  wire n23132;
  wire n23133;
  wire n23134;
  wire n23135;
  wire n23136;
  wire n23137;
  wire n23138;
  wire n23139;
  wire [10:0] n23140;
  wire [11:0] n23141;
  wire n23142;
  wire [31:0] n23143;
  wire [31:0] n23144;
  wire [31:0] n23145;
  wire n23147;
  wire [7:0] n23148;
  wire [7:0] n23150;
  wire [31:0] n23151;
  wire [31:0] n23152;
  wire [31:0] n23153;
  wire n23155;
  wire [7:0] n23156;
  wire [7:0] n23158;
  wire [7:0] n23159;
  wire [7:0] n23160;
  wire [7:0] n23161;
  wire [7:0] n23162;
  wire [7:0] n23163;
  wire [11:0] n23164;
  wire n23166;
  wire n23167;
  wire [5:0] n23168;
  wire [1:0] n23169;
  wire [5:0] n23170;
  wire [5:0] n23171;
  wire [1:0] n23172;
  wire [1:0] n23173;
  wire [7:0] n23174;
  wire [7:0] n23175;
  wire [7:0] n23176;
  wire [3:0] n23177;
  wire n23178;
  wire n23179;
  wire n23180;
  wire n23182;
  wire n23183;
  wire n23184;
  wire n23185;
  wire [9:0] n23187;
  wire n23188;
  wire n23189;
  wire n23190;
  wire n23191;
  wire n23192;
  wire [7:0] n23193;
  wire [3:0] n23194;
  wire [3:0] n23195;
  wire n23196;
  wire [7:0] n23197;
  wire [9:0] n23198;
  wire n23199;
  wire n23200;
  wire [1:0] n23201;
  wire n23202;
  wire [7:0] n23203;
  wire [11:0] n23204;
  wire [11:0] n23205;
  wire n23207;
  wire n23209;
  wire n23211;
  wire n23214;
  wire [7:0] n23215;
  wire [9:0] n23216;
  wire n23217;
  wire n23218;
  wire [1:0] n23219;
  wire n23220;
  wire [7:0] n23221;
  wire [11:0] n23222;
  wire [5:0] n23223;
  wire [5:0] n23224;
  wire n23225;
  wire n23226;
  wire n23227;
  wire n23228;
  wire n23229;
  wire [1:0] n23230;
  wire [1:0] n23231;
  wire [1:0] n23232;
  wire [1:0] n23233;
  wire [1:0] n23234;
  wire [11:0] n23247;
  wire [63:0] n23252;
  wire [53:0] n23253;
  reg n23254;
  reg [7:0] n23255;
  reg [9:0] n23256;
  reg [9:0] n23257;
  reg n23258;
  reg n23259;
  reg [1:0] n23260;
  reg n23261;
  reg [7:0] n23262;
  reg [11:0] n23263;
  reg [11:0] n23264;
  assign regbus_dout = n22966; //(module output)
  assign tick = borrow_out; //(module output)
  assign soundout = soundval; //(module output)
  assign ssbus_dout = \iss_sound.bus_dout ; //(module output)
  // sound_module:51
  assign reg_vol = \ireg_vol.dout ;
  // sound_module:52
  assign reg_shftfb = \ireg_shftfb.dout ;
  // sound_module:53
  assign reg_outval = \ireg_outval.dout ;
  // sound_module:54
  assign reg_l8shft = \ireg_l8shft.dout ;
  // sound_module:55
  assign reg_tback = \ireg_tback.dout ;
  // sound_module:56
  assign reg_ctl = \ireg_ctl.dout ;
  // sound_module:57
  assign reg_count = \ireg_count.dout ;
  // sound_module:58
  assign reg_misc = \ireg_misc.dout ;
  // sound_module:67
  assign reg_outval_readback = soundval;
  // sound_module:68
  assign reg_l8shft_readback = n22968;
  // sound_module:69
  assign reg_ctl_readback = n22973;
  // sound_module:70
  assign reg_count_readback = counter;
  // sound_module:71
  assign reg_misc_readback = n22980;
  // sound_module:74
  assign reg_wired_or = n23252;
  // sound_module:76
  assign timer_on = n23254;
  // sound_module:77
  assign timer_reload = n22981;
  // sound_module:80
  assign counter = n23255;
  // sound_module:81
  assign prescalecounter = n23256;
  // sound_module:82
  assign prescaleborder = n23257;
  // sound_module:83
  assign timer_done = n23258;
  // sound_module:84
  assign borrow_out = n23259;
  // sound_module:85
  assign turbocnt = n23260;
  // sound_module:87
  assign nextsample = n23261;
  // sound_module:88
  assign soundval = n23262;
  // sound_module:89
  assign shiftreg = n23263;
  // sound_module:90
  assign switches = n23264;
  // sound_module:94
  assign ss_sound_back = n23253;
  // sound_module:98
  lynx_ereg_ss_0_669538d2b1 iss_sound (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_sound_back),
    .bus_dout(\iss_sound.bus_dout ),
    .dout(ss_sound));
  // sound_module:100
  lynx_ereg_0_9032039517 ireg_vol (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_vol),
    .bus_dout(\ireg_vol.bus_dout ),
    .dout(\ireg_vol.dout ),
    .written());
  // sound_module:101
  lynx_ereg_0_b570689c02 ireg_shftfb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_shftfb),
    .bus_dout(\ireg_shftfb.bus_dout ),
    .dout(\ireg_shftfb.dout ),
    .written(reg_shftfb_written));
  // sound_module:102
  lynx_ereg_0_f0af62ae18 ireg_outval (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_outval_readback),
    .bus_dout(\ireg_outval.bus_dout ),
    .dout(\ireg_outval.dout ),
    .written(reg_outval_written));
  // sound_module:103
  lynx_ereg_0_a0b5a73946 ireg_l8shft (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_l8shft_readback),
    .bus_dout(\ireg_l8shft.bus_dout ),
    .dout(\ireg_l8shft.dout ),
    .written(reg_l8shft_written));
  // sound_module:104
  lynx_ereg_0_4b5666d20f ireg_tback (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_tback),
    .bus_dout(\ireg_tback.bus_dout ),
    .dout(\ireg_tback.dout ),
    .written());
  // sound_module:105
  lynx_ereg_0_cca18d7367 ireg_ctl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_ctl_readback),
    .bus_dout(\ireg_ctl.bus_dout ),
    .dout(\ireg_ctl.dout ),
    .written(reg_ctl_written));
  // sound_module:106
  lynx_ereg_0_d995fd8b85 ireg_count (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_count_readback),
    .bus_dout(\ireg_count.bus_dout ),
    .dout(\ireg_count.dout ),
    .written(reg_count_written));
  // sound_module:107
  lynx_ereg_0_53edf56fb8 ireg_misc (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_misc_readback),
    .bus_dout(\ireg_misc.bus_dout ),
    .dout(\ireg_misc.dout ),
    .written(reg_misc_written));
  // sound_module:112
  assign n22952 = reg_wired_or[63:56];
  // sound_module:114
  assign n22953 = reg_wired_or[55:48];
  // sound_module:114
  assign n22954 = n22952 | n22953;
  // sound_module:114
  assign n22955 = reg_wired_or[47:40];
  // sound_module:114
  assign n22956 = n22954 | n22955;
  // sound_module:114
  assign n22957 = reg_wired_or[39:32];
  // sound_module:114
  assign n22958 = n22956 | n22957;
  // sound_module:114
  assign n22959 = reg_wired_or[31:24];
  // sound_module:114
  assign n22960 = n22958 | n22959;
  // sound_module:114
  assign n22961 = reg_wired_or[23:16];
  // sound_module:114
  assign n22962 = n22960 | n22961;
  // sound_module:114
  assign n22963 = reg_wired_or[15:8];
  // sound_module:114
  assign n22964 = n22962 | n22963;
  // sound_module:114
  assign n22965 = reg_wired_or[7:0];
  // sound_module:114
  assign n22966 = n22964 | n22965;
  // sound_module:120
  assign n22968 = shiftreg[7:0];
  // sound_module:121
  assign n22969 = reg_ctl[7];
  // sound_module:121
  assign n22971 = {n22969, 1'b0};
  // sound_module:121
  assign n22972 = reg_ctl[5:0];
  // sound_module:121
  assign n22973 = {n22971, n22972};
  // sound_module:123
  assign n22974 = shiftreg[11:8];
  // sound_module:123
  assign n22975 = reg_misc[2];
  // sound_module:123
  assign n22976 = {n22974, n22975};
  // sound_module:123
  assign n22978 = {n22976, 1'b0};
  // sound_module:123
  assign n22979 = {n22978, countup_in};
  // sound_module:123
  assign n22980 = {n22979, borrow_out};
  // sound_module:129
  assign n22981 = reg_ctl[4];
  // sound_module:147
  assign n22987 = reg_ctl[2:0];
  // sound_module:147
  assign n22988 = {28'b0, n22987};  // uext
  // sound_module:148
  assign n22990 = n22988 == 31'b0000000000000000000000000000000;
  // sound_module:149
  assign n22992 = n22988 == 31'b0000000000000000000000000000001;
  // sound_module:150
  assign n22994 = n22988 == 31'b0000000000000000000000000000010;
  // sound_module:151
  assign n22996 = n22988 == 31'b0000000000000000000000000000011;
  // sound_module:152
  assign n22998 = n22988 == 31'b0000000000000000000000000000100;
  // sound_module:153
  assign n23000 = n22988 == 31'b0000000000000000000000000000101;
  // sound_module:154
  assign n23002 = n22988 == 31'b0000000000000000000000000000110;
  // sound_module:147
  assign n23003 = {n23002, n23000, n22998, n22996, n22994, n22992, n22990};
  // sound_module:147
  always @*
    case (n23003)
      7'b1000000: n23011 = 10'b1111111111;
      7'b0100000: n23011 = 10'b0111111111;
      7'b0010000: n23011 = 10'b0011111111;
      7'b0001000: n23011 = 10'b0001111111;
      7'b0000100: n23011 = 10'b0000111111;
      7'b0000010: n23011 = 10'b0000011111;
      7'b0000001: n23011 = 10'b0000001111;
      default: n23011 = prescaleborder;
    endcase
  // sound_module:160
  assign n23012 = ss_sound[7:0];
  // sound_module:161
  assign n23013 = ss_sound[19:8];
  // sound_module:162
  assign n23014 = ss_sound[31:20];
  // sound_module:163
  assign n23015 = ss_sound[41:32];
  // sound_module:164
  assign n23016 = ss_sound[49:42];
  // sound_module:165
  assign n23017 = ss_sound[50];
  // sound_module:166
  assign n23018 = ss_sound[51];
  // sound_module:167
  assign n23019 = ss_sound[52];
  // sound_module:168
  assign n23020 = ss_sound[53];
  // sound_module:174
  assign n23022 = turbocnt + 2'b01;
  // sound_module:177
  assign n23023 = ~turbo;
  // sound_module:177
  assign n23025 = turbocnt == 2'b00;
  // sound_module:177
  assign n23026 = n23023 | n23025;
  // sound_module:178
  assign n23028 = $unsigned(prescalecounter) >= $unsigned(prescaleborder);
  // sound_module:180
  assign n23029 = reg_ctl[2:0];
  // sound_module:180
  assign n23031 = n23029 != 3'b111;
  // sound_module:180
  assign n23034 = n23031 ? 1'b1 : 1'b0;
  // sound_module:184
  assign n23036 = prescalecounter + 10'b0000000001;
  // sound_module:178
  assign n23038 = n23028 ? 10'b0000000000 : n23036;
  // sound_module:178
  assign n23040 = n23028 ? n23034 : 1'b0;
  // sound_module:176
  assign n23041 = n23044 ? n23038 : prescalecounter;
  // sound_module:177
  assign n23043 = n23026 ? n23040 : 1'b0;
  // sound_module:176
  assign n23044 = n23026 & timer_on;
  // sound_module:176
  assign n23046 = timer_on ? n23043 : 1'b0;
  // sound_module:192
  assign n23048 = ~timer_done;
  // sound_module:192
  assign n23049 = timer_reload | n23048;
  // sound_module:192
  assign n23050 = n23049 & timer_on;
  // sound_module:194
  assign n23051 = reg_ctl[2:0];
  // sound_module:194
  assign n23053 = n23051 == 3'b111;
  // sound_module:194
  assign n23054 = countup_in & n23053;
  // sound_module:194
  assign n23056 = n23054 ? 1'b1 : n23046;
  // sound_module:199
  assign n23058 = counter - 8'b00000001;
  // sound_module:200
  assign n23060 = counter == 8'b00000000;
  // sound_module:204
  assign n23062 = timer_reload ? reg_tback : 8'b00000000;
  // sound_module:204
  assign n23064 = timer_reload ? timer_done : 1'b1;
  // sound_module:200
  assign n23065 = n23060 ? n23062 : n23058;
  // sound_module:192
  assign n23066 = n23080 ? n23064 : timer_done;
  // sound_module:200
  assign n23069 = n23060 ? 1'b1 : 1'b0;
  // sound_module:200
  assign n23072 = n23060 ? 1'b1 : 1'b0;
  // sound_module:192
  assign n23073 = n23079 ? n23065 : counter;
  // sound_module:198
  assign n23074 = n23060 & n23056;
  // sound_module:198
  assign n23076 = n23056 ? n23069 : 1'b0;
  // sound_module:198
  assign n23078 = n23056 ? n23072 : 1'b0;
  // sound_module:192
  assign n23079 = n23056 & n23050;
  // sound_module:192
  assign n23080 = n23074 & n23050;
  // sound_module:192
  assign n23082 = n23050 ? n23076 : 1'b0;
  // sound_module:192
  assign n23085 = n23050 ? n23078 : 1'b0;
  // sound_module:235
  assign n23088 = switches[0];
  // sound_module:236
  assign n23089 = shiftreg[0];
  // sound_module:236
  assign n23091 = 1'b0 ^ n23089;
  // sound_module:235
  assign n23093 = n23088 ? n23091 : 1'b0;
  // sound_module:235
  assign n23095 = switches[1];
  // sound_module:236
  assign n23096 = shiftreg[1];
  // sound_module:236
  assign n23097 = n23093 ^ n23096;
  // sound_module:235
  assign n23098 = n23095 ? n23097 : n23093;
  // sound_module:235
  assign n23099 = switches[2];
  // sound_module:236
  assign n23100 = shiftreg[2];
  // sound_module:236
  assign n23101 = n23098 ^ n23100;
  // sound_module:235
  assign n23102 = n23099 ? n23101 : n23098;
  // sound_module:235
  assign n23103 = switches[3];
  // sound_module:236
  assign n23104 = shiftreg[3];
  // sound_module:236
  assign n23105 = n23102 ^ n23104;
  // sound_module:235
  assign n23106 = n23103 ? n23105 : n23102;
  // sound_module:235
  assign n23107 = switches[4];
  // sound_module:236
  assign n23108 = shiftreg[4];
  // sound_module:236
  assign n23109 = n23106 ^ n23108;
  // sound_module:235
  assign n23110 = n23107 ? n23109 : n23106;
  // sound_module:235
  assign n23111 = switches[5];
  // sound_module:236
  assign n23112 = shiftreg[5];
  // sound_module:236
  assign n23113 = n23110 ^ n23112;
  // sound_module:235
  assign n23114 = n23111 ? n23113 : n23110;
  // sound_module:235
  assign n23115 = switches[6];
  // sound_module:236
  assign n23116 = shiftreg[6];
  // sound_module:236
  assign n23117 = n23114 ^ n23116;
  // sound_module:235
  assign n23118 = n23115 ? n23117 : n23114;
  // sound_module:235
  assign n23119 = switches[7];
  // sound_module:236
  assign n23120 = shiftreg[7];
  // sound_module:236
  assign n23121 = n23118 ^ n23120;
  // sound_module:235
  assign n23122 = n23119 ? n23121 : n23118;
  // sound_module:235
  assign n23123 = switches[8];
  // sound_module:236
  assign n23124 = shiftreg[8];
  // sound_module:236
  assign n23125 = n23122 ^ n23124;
  // sound_module:235
  assign n23126 = n23123 ? n23125 : n23122;
  // sound_module:235
  assign n23127 = switches[9];
  // sound_module:236
  assign n23128 = shiftreg[9];
  // sound_module:236
  assign n23129 = n23126 ^ n23128;
  // sound_module:235
  assign n23130 = n23127 ? n23129 : n23126;
  // sound_module:235
  assign n23131 = switches[10];
  // sound_module:236
  assign n23132 = shiftreg[10];
  // sound_module:236
  assign n23133 = n23130 ^ n23132;
  // sound_module:235
  assign n23134 = n23131 ? n23133 : n23130;
  // sound_module:235
  assign n23135 = switches[11];
  // sound_module:236
  assign n23136 = shiftreg[11];
  // sound_module:236
  assign n23137 = n23134 ^ n23136;
  // sound_module:235
  assign n23138 = n23135 ? n23137 : n23134;
  // sound_module:239
  assign n23139 = ~n23138;
  // sound_module:241
  assign n23140 = shiftreg[10:0];
  // sound_module:241
  assign n23141 = {n23140, n23139};
  // sound_module:242
  assign n23142 = reg_ctl[5];
  // sound_module:244
  assign n23143 = {{24{soundval[7]}}, soundval}; // sext
  // sound_module:244
  assign n23144 = {{24{reg_vol[7]}}, reg_vol}; // sext
  // sound_module:244
  assign n23145 = n23143 + n23144;
  // sound_module:244
  assign n23147 = $signed(n23145) > $signed(32'b00000000000000000000000001111111);
  // sound_module:247
  assign n23148 = soundval + reg_vol;
  // sound_module:244
  assign n23150 = n23147 ? 8'b01111111 : n23148;
  // sound_module:250
  assign n23151 = {{24{soundval[7]}}, soundval}; // sext
  // sound_module:250
  assign n23152 = {{24{reg_vol[7]}}, reg_vol}; // sext
  // sound_module:250
  assign n23153 = n23151 - n23152;
  // sound_module:250
  assign n23155 = $signed(n23153) < $signed(32'b11111111111111111111111110000000);
  // sound_module:253
  assign n23156 = soundval - reg_vol;
  // sound_module:250
  assign n23158 = n23155 ? 8'b10000001 : n23156;
  // sound_module:243
  assign n23159 = n23139 ? n23150 : n23158;
  // sound_module:260
  assign n23160 = -reg_vol;
  // sound_module:257
  assign n23161 = n23139 ? reg_vol : n23160;
  // sound_module:242
  assign n23162 = n23142 ? n23159 : n23161;
  // sound_module:218
  assign n23163 = nextsample ? n23162 : soundval;
  // sound_module:218
  assign n23164 = nextsample ? n23141 : shiftreg;
  // sound_module:268
  assign n23166 = reg_shftfb[7];
  // sound_module:269
  assign n23167 = reg_shftfb[6];
  // sound_module:270
  assign n23168 = reg_shftfb[5:0];
  // sound_module:267
  assign n23169 = {n23166, n23167};
  // sound_module:90
  assign n23170 = switches[5:0];
  // sound_module:170
  assign n23171 = n23207 ? n23168 : n23170;
  // sound_module:90
  assign n23172 = switches[11:10];
  // sound_module:170
  assign n23173 = n23211 ? n23169 : n23172;
  // sound_module:273
  assign n23174 = reg_outval_written ? reg_outval : n23163;
  // sound_module:89
  assign n23175 = n23164[7:0];
  // sound_module:277
  assign n23176 = reg_l8shft_written ? reg_l8shft : n23175;
  // sound_module:89
  assign n23177 = n23164[11:8];
  // sound_module:282
  assign n23178 = reg_ctl[7];
  // sound_module:283
  assign n23179 = reg_ctl[3];
  // sound_module:284
  assign n23180 = reg_ctl[6];
  // sound_module:281
  assign n23182 = n23190 ? 1'b0 : n23066;
  // sound_module:288
  assign n23183 = reg_ctl[6];
  // sound_module:288
  assign n23184 = reg_ctl[3];
  // sound_module:288
  assign n23185 = n23183 | n23184;
  // sound_module:281
  assign n23187 = n23189 ? 10'b0000000000 : n23041;
  // sound_module:170
  assign n23188 = n23196 ? n23179 : timer_on;
  // sound_module:281
  assign n23189 = n23185 & reg_ctl_written;
  // sound_module:281
  assign n23190 = n23180 & reg_ctl_written;
  // sound_module:90
  assign n23191 = switches[7];
  // sound_module:170
  assign n23192 = n23209 ? n23178 : n23191;
  // sound_module:293
  assign n23193 = reg_count_written ? reg_count : n23073;
  // sound_module:298
  assign n23194 = reg_misc[7:4];
  // sound_module:297
  assign n23195 = reg_misc_written ? n23194 : n23177;
  // sound_module:170
  assign n23196 = reg_ctl_written & ce;
  // sound_module:170
  assign n23197 = ce ? n23193 : counter;
  // sound_module:170
  assign n23198 = ce ? n23187 : prescalecounter;
  // sound_module:170
  assign n23199 = ce ? n23182 : timer_done;
  // sound_module:170
  assign n23200 = ce ? n23082 : borrow_out;
  // sound_module:170
  assign n23201 = ce ? n23022 : turbocnt;
  // sound_module:170
  assign n23202 = ce ? n23085 : nextsample;
  // sound_module:170
  assign n23203 = ce ? n23174 : soundval;
  // sound_module:170
  assign n23204 = {n23195, n23176};
  // sound_module:170
  assign n23205 = ce ? n23204 : shiftreg;
  // sound_module:170
  assign n23207 = reg_shftfb_written & ce;
  // sound_module:170
  assign n23209 = reg_ctl_written & ce;
  // sound_module:170
  assign n23211 = reg_shftfb_written & ce;
  // sound_module:158
  assign n23214 = reset ? n23017 : n23188;
  // sound_module:158
  assign n23215 = reset ? n23016 : n23197;
  // sound_module:158
  assign n23216 = reset ? n23015 : n23198;
  // sound_module:158
  assign n23217 = reset ? n23018 : n23199;
  // sound_module:158
  assign n23218 = reset ? n23019 : n23200;
  // sound_module:158
  assign n23219 = reset ? turbocnt : n23201;
  // sound_module:158
  assign n23220 = reset ? n23020 : n23202;
  // sound_module:158
  assign n23221 = reset ? n23012 : n23203;
  // sound_module:158
  assign n23222 = reset ? n23013 : n23205;
  // sound_module:162
  assign n23223 = n23014[5:0];
  // sound_module:158
  assign n23224 = reset ? n23223 : n23171;
  // sound_module:162
  assign n23225 = n23014[6];
  // sound_module:90
  assign n23226 = switches[6];
  // sound_module:158
  assign n23227 = reset ? n23225 : n23226;
  // sound_module:162
  assign n23228 = n23014[7];
  // sound_module:158
  assign n23229 = reset ? n23228 : n23192;
  // sound_module:162
  assign n23230 = n23014[9:8];
  // sound_module:90
  assign n23231 = switches[9:8];
  // sound_module:158
  assign n23232 = reset ? n23230 : n23231;
  // sound_module:162
  assign n23233 = n23014[11:10];
  // sound_module:158
  assign n23234 = reset ? n23233 : n23173;
  // sound_module:145
  assign n23247 = {n23234, n23232, n23229, n23227, n23224};
  // sound_module:74
  assign n23252 = {\ireg_vol.bus_dout , \ireg_shftfb.bus_dout , \ireg_outval.bus_dout , \ireg_l8shft.bus_dout , \ireg_tback.bus_dout , \ireg_ctl.bus_dout , \ireg_count.bus_dout , \ireg_misc.bus_dout };
  // sound_module:94
  assign n23253 = {nextsample, borrow_out, timer_done, timer_on, counter, prescalecounter, switches, shiftreg, soundval};
  // sound_module:145
  always @(posedge clk)
    n23254 <= n23214;
  // sound_module:145
  always @(posedge clk)
    n23255 <= n23215;
  initial
    n23255 = 8'b00000000;
  // sound_module:145
  always @(posedge clk)
    n23256 <= n23216;
  initial
    n23256 = 10'b0000000000;
  // sound_module:145
  always @(posedge clk)
    n23257 <= n23011;
  initial
    n23257 = 10'b0000001111;
  // sound_module:145
  always @(posedge clk)
    n23258 <= n23217;
  initial
    n23258 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n23259 <= n23218;
  initial
    n23259 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n23260 <= n23219;
  initial
    n23260 = 2'b00;
  // sound_module:145
  always @(posedge clk)
    n23261 <= n23220;
  initial
    n23261 = 1'b0;
  // sound_module:145
  always @(posedge clk)
    n23262 <= n23221;
  initial
    n23262 = 8'b00000000;
  // sound_module:145
  always @(posedge clk)
    n23263 <= n23222;
  initial
    n23263 = 12'b000000000000;
  // sound_module:145
  always @(posedge clk)
    n23264 <= n23247;
  initial
    n23264 = 12'b000000000000;
endmodule
