`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_sound_ch1_Barch_b68074a1cfd13b9b6b4ebf6482455b9383727b10
  (input  clk100,
   input  reset,
   input  gb_on,
   input  ch_on_ss,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  new_cycles_valid,
   output [15:0] sound_out,
   output sound_on);
  wire [101:0] esc_n36960_o ;
  wire [31:0] n36961;
  wire [31:0] n36962;
  wire [27:0] n36963;
  wire n36964;
  wire n36965;
  wire n36966;
  wire [1:0] n36967;
  wire [3:0] n36968;
  wire n36969;
  wire [5:0] channel_sound_length;
  wire [1:0] channel_wave_pattern_duty;
  wire [2:0] channel_envelope_step_time;
  wire channel_envelope_direction;
  wire [3:0] channel_initial_volume_of_envelope;
  wire [10:0] channel_frequency;
  wire channel_length_flag;
  wire channel_initial;
  reg [15:0] channel_highzero;
  wire channel_sound_length_written;
  wire channel_initial_volume_of_envelope_written;
  wire channel_initial_written;
  wire [3:0] channel_frequency_written_be;
  wire [2:0] wavetable_ptr;
  wire [7:0] wavetable;
  wire wave_on;
  wire [6:0] length_left;
  wire [5:0] envelope_cnt;
  wire [5:0] envelope_add;
  wire [3:0] volume;
  wire [11:0] freq_divider;
  wire length_on;
  wire ch_on;
  wire [11:0] freq_cnt;
  wire [7:0] soundcycles_freq;
  wire [17:0] soundcycles_envelope;
  wire [16:0] soundcycles_length;
  wire [5:0] esc_ireg_channel_sound_length_dout ;
  wire [3:0] esc_ireg_channel_sound_length_bena ;
  wire [101:0] n37002;
  localparam [5:0] n37004 = 6'b000000;
  wire [1:0] esc_ireg_channel_wave_pattern_duty_dout ;
  wire esc_ireg_channel_wave_pattern_duty_written ;
  wire [3:0] esc_ireg_channel_wave_pattern_duty_bena ;
  wire [101:0] n37007;
  wire [2:0] esc_ireg_channel_envelope_step_time_dout ;
  wire esc_ireg_channel_envelope_step_time_written ;
  wire [3:0] esc_ireg_channel_envelope_step_time_bena ;
  wire [101:0] n37011;
  wire esc_ireg_channel_envelope_direction_dout ;
  wire esc_ireg_channel_envelope_direction_written ;
  wire [3:0] esc_ireg_channel_envelope_direction_bena ;
  wire [101:0] n37014;
  wire [3:0] esc_ireg_channel_initial_volume_of_envelope_dout ;
  wire [3:0] esc_ireg_channel_initial_volume_of_envelope_bena ;
  wire [101:0] n37017;
  wire [10:0] esc_ireg_channel_frequency_dout ;
  wire esc_ireg_channel_frequency_written ;
  wire [101:0] n37021;
  localparam [10:0] n37023 = 11'b00000000000;
  wire esc_ireg_channel_length_flag_dout ;
  wire esc_ireg_channel_length_flag_written ;
  wire [3:0] esc_ireg_channel_length_flag_bena ;
  wire [101:0] n37026;
  wire esc_ireg_channel_initial_dout ;
  wire [3:0] esc_ireg_channel_initial_bena ;
  wire [101:0] n37029;
  localparam n37031 = 1'b0;
  wire [15:0] esc_ireg_channel_highzero_dout ;
  wire esc_ireg_channel_highzero_written ;
  wire [3:0] esc_ireg_channel_highzero_bena ;
  wire [101:0] n37034;
  wire n37039;
  wire [6:0] n37043;
  wire [6:0] n37044;
  wire [6:0] n37045;
  wire [5:0] n37048;
  wire [5:0] n37050;
  wire [3:0] n37051;
  wire n37052;
  wire [7:0] n37053;
  wire [7:0] n37054;
  wire [7:0] n37055;
  wire n37056;
  wire [2:0] n37057;
  wire [3:0] n37059;
  wire [3:0] n37060;
  wire [3:0] n37061;
  wire n37063;
  wire n37064;
  wire [2:0] n37066;
  wire [5:0] n37070;
  wire [5:0] n37072;
  wire n37073;
  wire [11:0] n37074;
  wire n37075;
  wire n37077;
  wire n37078;
  wire n37079;
  wire n37080;
  wire [7:0] n37082;
  wire [17:0] n37086;
  wire [16:0] n37088;
  wire [7:0] n37089;
  wire [17:0] n37091;
  wire [16:0] n37092;
  wire n37093;
  wire n37095;
  wire n37096;
  wire [7:0] n37098;
  wire n37100;
  wire [2:0] n37102;
  wire [11:0] n37104;
  wire [2:0] n37105;
  wire [11:0] n37106;
  wire n37107;
  wire [11:0] n37108;
  wire [7:0] n37109;
  wire n37113;
  wire n37115;
  wire n37116;
  wire [17:0] n37118;
  wire n37120;
  wire [5:0] n37122;
  wire [5:0] n37123;
  wire n37124;
  wire [17:0] n37125;
  wire n37127;
  wire [5:0] n37128;
  wire n37129;
  wire n37131;
  wire [5:0] n37133;
  wire [5:0] n37134;
  wire [5:0] n37136;
  wire n37137;
  wire n37139;
  wire [5:0] n37140;
  wire n37141;
  wire [30:0] n37142;
  wire [31:0] n37143;
  wire [30:0] n37144;
  wire [31:0] n37145;
  wire [31:0] n37146;
  wire [3:0] n37147;
  wire [3:0] n37149;
  wire [5:0] n37150;
  wire [5:0] n37151;
  wire n37153;
  wire [30:0] n37154;
  wire [31:0] n37155;
  wire [30:0] n37156;
  wire [31:0] n37157;
  wire [31:0] n37158;
  wire [3:0] n37159;
  wire [3:0] n37161;
  wire [3:0] n37162;
  wire n37163;
  wire n37164;
  wire [3:0] n37165;
  wire n37166;
  wire n37168;
  wire n37169;
  wire [16:0] n37171;
  wire n37173;
  wire n37174;
  wire [6:0] n37176;
  wire n37178;
  wire n37180;
  wire [6:0] n37181;
  wire n37182;
  wire n37183;
  wire n37184;
  wire [16:0] n37185;
  wire [30:0] n37186;
  wire n37188;
  wire n37190;
  wire n37192;
  wire n37194;
  wire [3:0] n37195;
  reg [7:0] n37200;
  wire [2:0] n37203;
  wire [31:0] n37206;
  wire [31:0] n37208;
  wire [15:0] n37209;
  wire [31:0] n37210;
  wire [31:0] n37212;
  wire [31:0] n37213;
  wire [15:0] n37214;
  wire [15:0] n37215;
  wire [15:0] n37217;
  wire n37218;
  wire [7:0] n37219;
  wire n37220;
  wire n37221;
  wire [5:0] n37222;
  wire n37223;
  wire n37224;
  wire n37225;
  wire n37226;
  wire [7:0] n37228;
  wire [17:0] n37230;
  wire [16:0] n37231;
  wire [15:0] n37233;
  wire n37234;
  wire [2:0] n37235;
  wire [7:0] n37236;
  wire n37237;
  wire [6:0] n37239;
  wire [5:0] n37240;
  wire [5:0] n37241;
  wire [3:0] n37242;
  wire [11:0] n37243;
  wire [11:0] n37244;
  wire n37245;
  wire n37246;
  wire [11:0] n37247;
  wire [7:0] n37249;
  wire [17:0] n37251;
  wire [16:0] n37252;
  wire [15:0] n37254;
  wire n37256;
  wire [2:0] n37258;
  wire [7:0] n37260;
  wire n37262;
  wire [6:0] n37266;
  wire [5:0] n37268;
  wire [5:0] n37270;
  wire [3:0] n37272;
  wire [11:0] n37274;
  wire n37276;
  wire n37278;
  wire [11:0] n37280;
  wire [7:0] n37283;
  wire [17:0] n37287;
  wire [16:0] n37289;
  wire [101:0] n37310;
  wire [101:0] n37311;
  wire [101:0] n37312;
  wire [101:0] n37313;
  wire [101:0] n37314;
  wire [101:0] n37315;
  wire [101:0] n37316;
  wire [101:0] n37317;
  reg [15:0] n37318;
  reg n37319;
  reg [2:0] n37320;
  reg [7:0] n37321;
  reg n37322;
  reg [6:0] n37323;
  reg [5:0] n37324;
  reg [5:0] n37325;
  reg [3:0] n37326;
  reg [11:0] n37327;
  reg n37328;
  reg n37329;
  reg [11:0] n37330;
  reg [7:0] n37331;
  reg [17:0] n37332;
  reg [16:0] n37333;
  wire n37334;
  assign sound_out = n37318; //(module output)
  assign sound_on = n37319; //(module output)
  assign tx_gb_bus = n37317; // (inout - port)
  assign esc_n36960_o  = rx_gb_bus; // (inout - read)
  assign channel_sound_length = esc_ireg_channel_sound_length_dout;
  assign channel_wave_pattern_duty = esc_ireg_channel_wave_pattern_duty_dout;
  assign channel_envelope_step_time = esc_ireg_channel_envelope_step_time_dout;
  assign channel_envelope_direction = esc_ireg_channel_envelope_direction_dout;
  assign channel_initial_volume_of_envelope = esc_ireg_channel_initial_volume_of_envelope_dout;
  assign channel_frequency = esc_ireg_channel_frequency_dout;
  assign channel_length_flag = esc_ireg_channel_length_flag_dout;
  assign channel_initial = esc_ireg_channel_initial_dout;
  initial
    channel_highzero = 16'b0000000000000000;
  assign wavetable_ptr = n37320;
  assign wavetable = n37321;
  assign wave_on = n37322;
  assign length_left = n37323;
  assign envelope_cnt = n37324;
  assign envelope_add = n37325;
  assign volume = n37326;
  assign freq_divider = n37327;
  assign length_on = n37328;
  assign ch_on = n37329;
  assign freq_cnt = n37330;
  assign soundcycles_freq = n37331;
  assign soundcycles_envelope = n37332;
  assign soundcycles_length = n37333;
  eprocreg_gba_Barch_0_15812a92460bff95a8b78a1b41a0afcdd6738c3e ireg_channel_sound_length (
    .clk(clk100),
    .din(6'b000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37002),
    .dout(esc_ireg_channel_sound_length_dout ),
    .written(channel_sound_length_written),
    .bena());
  eprocreg_gba_Barch_0_0da63845f126bd1d08fa747f578c110dd94a2f61 ireg_channel_wave_pattern_duty (
    .clk(clk100),
    .din(channel_wave_pattern_duty),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37007),
    .dout(esc_ireg_channel_wave_pattern_duty_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_688f63d930f81035413ed1ec9574608845055a0d ireg_channel_envelope_step_time (
    .clk(clk100),
    .din(channel_envelope_step_time),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37011),
    .dout(esc_ireg_channel_envelope_step_time_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_3400718f5dd3fea8c024fc93466d45bd13fe86a7 ireg_channel_envelope_direction (
    .clk(clk100),
    .din(channel_envelope_direction),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37014),
    .dout(esc_ireg_channel_envelope_direction_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_fd280dae59eb4e540ef73c01b4f94d700dacaa64 ireg_channel_initial_volume_of_envelope (
    .clk(clk100),
    .din(channel_initial_volume_of_envelope),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37017),
    .dout(esc_ireg_channel_initial_volume_of_envelope_dout ),
    .written(channel_initial_volume_of_envelope_written),
    .bena());
  eprocreg_gba_Barch_0_c93bd36a346a186970f3d9a79c2cc1195541d122 ireg_channel_frequency (
    .clk(clk100),
    .din(11'b00000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37021),
    .dout(esc_ireg_channel_frequency_dout ),
    .written(),
    .bena(channel_frequency_written_be));
  eprocreg_gba_Barch_0_d28ce44c9c8b566df6a0715e5b4668aaccff4026 ireg_channel_length_flag (
    .clk(clk100),
    .din(channel_length_flag),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37026),
    .dout(esc_ireg_channel_length_flag_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_32efa4e230b4273cf667fa99f334710536b5dfdc ireg_channel_initial (
    .clk(clk100),
    .din(1'b0),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37029),
    .dout(esc_ireg_channel_initial_dout ),
    .written(channel_initial_written),
    .bena());
  eprocreg_gba_Barch_0_e2eb2ca739ba90fc11248f71fa5d3f2c59980e1a ireg_channel_highzero (
    .clk(clk100),
    .din(channel_highzero),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37034),
    .dout(),
    .written(),
    .bena());
  assign n37039 = ~gb_on;
  assign n37043 = {1'b0, channel_sound_length};  // uext
  assign n37044 = 7'b1000000 - n37043;
  assign n37045 = channel_sound_length_written ? n37044 : length_left;
  assign n37048 = channel_initial_volume_of_envelope_written ? 6'b000000 : envelope_cnt;
  assign n37050 = channel_initial_volume_of_envelope_written ? 6'b000000 : envelope_add;
  assign n37051 = channel_initial_volume_of_envelope_written ? channel_initial_volume_of_envelope : volume;
  assign n37052 = channel_frequency_written_be[0]; // extract
  assign n37053 = channel_frequency[7:0]; // extract
  assign n37054 = freq_divider[7:0]; // extract
  assign n37055 = n37052 ? n37053 : n37054;
  assign n37056 = channel_frequency_written_be[1]; // extract
  assign n37057 = channel_frequency[10:8]; // extract
  assign n37059 = {1'b0, n37057};
  assign n37060 = freq_divider[11:8]; // extract
  assign n37061 = n37056 ? n37059 : n37060;
  assign n37063 = channel_initial == 1'b1;
  assign n37064 = ~loading_savestate;
  assign n37066 = n37075 ? 3'b000 : wavetable_ptr;
  assign n37070 = n37077 ? 6'b000000 : n37048;
  assign n37072 = n37078 ? 6'b000000 : n37050;
  assign n37073 = n37079 ? n37064 : ch_on;
  assign n37074 = n37080 ? freq_divider : freq_cnt;
  assign n37075 = n37063 & channel_initial_written;
  assign n37077 = n37063 & channel_initial_written;
  assign n37078 = n37063 & channel_initial_written;
  assign n37079 = n37063 & channel_initial_written;
  assign n37080 = n37063 & channel_initial_written;
  assign n37082 = soundcycles_freq + 8'b00000001;
  assign n37086 = soundcycles_envelope + 18'b000000000000000001;
  assign n37088 = soundcycles_length + 17'b00000000000000001;
  assign n37089 = new_cycles_valid ? n37082 : soundcycles_freq;
  assign n37091 = new_cycles_valid ? n37086 : soundcycles_envelope;
  assign n37092 = new_cycles_valid ? n37088 : soundcycles_length;
  assign n37093 = ~new_cycles_valid;
  assign n37095 = $unsigned(soundcycles_freq) >= $unsigned(8'b00000100);
  assign n37096 = n37095 & n37093;
  assign n37098 = soundcycles_freq - 8'b00000100;
  assign n37100 = freq_cnt == 12'b011111111111;
  assign n37102 = wavetable_ptr + 3'b001;
  assign n37104 = freq_cnt + 12'b000000000001;
  assign n37105 = n37218 ? n37102 : n37066;
  assign n37106 = n37100 ? freq_divider : n37104;
  assign n37107 = n37100 & n37096;
  assign n37108 = n37226 ? n37106 : n37074;
  assign n37109 = n37096 ? n37098 : n37089;
  assign n37113 = ~new_cycles_valid;
  assign n37115 = $unsigned(soundcycles_envelope) >= $unsigned(18'b010000000000000000);
  assign n37116 = n37115 & n37113;
  assign n37118 = soundcycles_envelope - 18'b010000000000000000;
  assign n37120 = channel_envelope_step_time != 3'b000;
  assign n37122 = envelope_cnt + 6'b000001;
  assign n37123 = n37124 ? n37122 : n37070;
  assign n37124 = n37120 & n37116;
  assign n37125 = n37116 ? n37118 : n37091;
  assign n37127 = channel_envelope_step_time != 3'b000;
  assign n37128 = {3'b0, channel_envelope_step_time};  // uext
  assign n37129 = $unsigned(envelope_cnt) >= $unsigned(n37128);
  assign n37131 = $unsigned(envelope_add) < $unsigned(6'b001111);
  assign n37133 = envelope_add + 6'b000001;
  assign n37134 = n37223 ? n37133 : n37072;
  assign n37136 = n37163 ? 6'b000000 : n37123;
  assign n37137 = n37131 & n37129;
  assign n37139 = channel_envelope_direction == 1'b0;
  assign n37140 = {2'b0, channel_initial_volume_of_envelope};  // uext
  assign n37141 = $unsigned(n37140) >= $unsigned(envelope_add);
  assign n37142 = {27'b0, channel_initial_volume_of_envelope};  // uext
  assign n37143 = {1'b0, n37142};  // uext
  assign n37144 = {25'b0, envelope_add};  // uext
  assign n37145 = {1'b0, n37144};  // uext
  assign n37146 = n37143 - n37145;
  assign n37147 = n37146[3:0];  // trunc
  assign n37149 = n37141 ? n37147 : 4'b0000;
  assign n37150 = {2'b0, channel_initial_volume_of_envelope};  // uext
  assign n37151 = n37150 + envelope_add;
  assign n37153 = $unsigned(n37151) <= $unsigned(6'b001111);
  assign n37154 = {27'b0, channel_initial_volume_of_envelope};  // uext
  assign n37155 = {1'b0, n37154};  // uext
  assign n37156 = {25'b0, envelope_add};  // uext
  assign n37157 = {1'b0, n37156};  // uext
  assign n37158 = n37155 + n37157;
  assign n37159 = n37158[3:0];  // trunc
  assign n37161 = n37153 ? n37159 : 4'b1111;
  assign n37162 = n37139 ? n37149 : n37161;
  assign n37163 = n37129 & n37127;
  assign n37164 = n37137 & n37127;
  assign n37165 = n37224 ? n37162 : n37051;
  assign n37166 = ~new_cycles_valid;
  assign n37168 = $unsigned(soundcycles_length) >= $unsigned(17'b00100000000000000);
  assign n37169 = n37168 & n37166;
  assign n37171 = soundcycles_length - 17'b00100000000000000;
  assign n37173 = $unsigned(length_left) > $unsigned(7'b0000000);
  assign n37174 = length_on & n37173;
  assign n37176 = length_left - 7'b0000001;
  assign n37178 = length_left == 7'b0000001;
  assign n37180 = n37225 ? 1'b0 : n37073;
  assign n37181 = n37221 ? n37176 : n37045;
  assign n37182 = n37178 & n37174;
  assign n37183 = n37174 & n37169;
  assign n37184 = n37182 & n37169;
  assign n37185 = n37169 ? n37171 : n37092;
  assign n37186 = {29'b0, channel_wave_pattern_duty};  // uext
  assign n37188 = n37186 == 31'b0000000000000000000000000000000;
  assign n37190 = n37186 == 31'b0000000000000000000000000000001;
  assign n37192 = n37186 == 31'b0000000000000000000000000000010;
  assign n37194 = n37186 == 31'b0000000000000000000000000000011;
  assign n37195 = {n37194, n37192, n37190, n37188};
  always @*
    case (n37195)
      4'b1000: n37200 = 8'b01111110;
      4'b0100: n37200 = 8'b10000111;
      4'b0010: n37200 = 8'b10000001;
      4'b0001: n37200 = 8'b00000001;
      default: n37200 = wavetable;
    endcase
  assign n37203 = 3'b111 - wavetable_ptr;
  assign n37206 = {28'b0, volume};  // uext
  assign n37208 = $signed(32'b00000000000000000000000000000001) * $signed(n37206); // smul
  assign n37209 = n37208[15:0];  // trunc
  assign n37210 = {28'b0, volume};  // uext
  assign n37212 = $signed(32'b00000000000000000000000000000001) * $signed(n37210); // smul
  assign n37213 = -n37212;
  assign n37214 = n37213[15:0];  // trunc
  assign n37215 = wave_on ? n37209 : n37214;
  assign n37217 = ch_on ? n37215 : 16'b0000000000000000;
  assign n37218 = n37107 & ch_on;
  assign n37219 = ch_on ? n37200 : wavetable;
  assign n37220 = ch_on ? n37334 : wave_on;
  assign n37221 = n37183 & ch_on;
  assign n37222 = ch_on ? n37136 : n37070;
  assign n37223 = n37164 & ch_on;
  assign n37224 = n37127 & ch_on;
  assign n37225 = n37184 & ch_on;
  assign n37226 = n37096 & ch_on;
  assign n37228 = ch_on ? n37109 : soundcycles_freq;
  assign n37230 = ch_on ? n37125 : soundcycles_envelope;
  assign n37231 = ch_on ? n37185 : soundcycles_length;
  assign n37233 = reset ? 16'b0000000000000000 : n37217;
  assign n37234 = reset ? n37319 : ch_on;
  assign n37235 = reset ? wavetable_ptr : n37105;
  assign n37236 = reset ? wavetable : n37219;
  assign n37237 = reset ? wave_on : n37220;
  assign n37239 = reset ? length_left : n37181;
  assign n37240 = reset ? envelope_cnt : n37222;
  assign n37241 = reset ? envelope_add : n37134;
  assign n37242 = reset ? volume : n37165;
  assign n37243 = {n37061, n37055};
  assign n37244 = reset ? freq_divider : n37243;
  assign n37245 = reset ? length_on : channel_length_flag;
  assign n37246 = reset ? ch_on_ss : n37180;
  assign n37247 = reset ? freq_cnt : n37108;
  assign n37249 = reset ? soundcycles_freq : n37228;
  assign n37251 = reset ? soundcycles_envelope : n37230;
  assign n37252 = reset ? soundcycles_length : n37231;
  assign n37254 = n37039 ? 16'b0000000000000000 : n37233;
  assign n37256 = n37039 ? 1'b0 : n37234;
  assign n37258 = n37039 ? 3'b000 : n37235;
  assign n37260 = n37039 ? 8'b00000000 : n37236;
  assign n37262 = n37039 ? 1'b0 : n37237;
  assign n37266 = n37039 ? 7'b0000000 : n37239;
  assign n37268 = n37039 ? 6'b000000 : n37240;
  assign n37270 = n37039 ? 6'b000000 : n37241;
  assign n37272 = n37039 ? 4'b0000 : n37242;
  assign n37274 = n37039 ? 12'b000000000000 : n37244;
  assign n37276 = n37039 ? 1'b0 : n37245;
  assign n37278 = n37039 ? 1'b0 : n37246;
  assign n37280 = n37039 ? 12'b000000000000 : n37247;
  assign n37283 = n37039 ? 8'b00000000 : n37249;
  assign n37287 = n37039 ? 18'b000000000000000000 : n37251;
  assign n37289 = n37039 ? 17'b00000000000000000 : n37252;
  assign n37310 = n37002 | n37007;
  assign n37311 = n37310 | n37011;
  assign n37312 = n37311 | n37014;
  assign n37313 = n37312 | n37017;
  assign n37314 = n37313 | n37021;
  assign n37315 = n37314 | n37026;
  assign n37316 = n37315 | n37029;
  assign n37317 = n37316 | n37034;
  always @(posedge clk100)
    n37318 <= n37254;
  initial
    n37318 = 16'b0000000000000000;
  always @(posedge clk100)
    n37319 <= n37256;
  initial
    n37319 = 1'b0;
  always @(posedge clk100)
    n37320 <= n37258;
  initial
    n37320 = 3'b000;
  always @(posedge clk100)
    n37321 <= n37260;
  initial
    n37321 = 8'b00000000;
  always @(posedge clk100)
    n37322 <= n37262;
  initial
    n37322 = 1'b0;
  always @(posedge clk100)
    n37323 <= n37266;
  initial
    n37323 = 7'b0000000;
  always @(posedge clk100)
    n37324 <= n37268;
  initial
    n37324 = 6'b000000;
  always @(posedge clk100)
    n37325 <= n37270;
  initial
    n37325 = 6'b000000;
  always @(posedge clk100)
    n37326 <= n37272;
  initial
    n37326 = 4'b0000;
  always @(posedge clk100)
    n37327 <= n37274;
  initial
    n37327 = 12'b000000000000;
  always @(posedge clk100)
    n37328 <= n37276;
  initial
    n37328 = 1'b0;
  always @(posedge clk100)
    n37329 <= n37278;
  initial
    n37329 = 1'b0;
  always @(posedge clk100)
    n37330 <= n37280;
  initial
    n37330 = 12'b000000000000;
  always @(posedge clk100)
    n37331 <= n37283;
  initial
    n37331 = 8'b00000000;
  always @(posedge clk100)
    n37332 <= n37287;
  initial
    n37332 = 18'b000000000000000000;
  always @(posedge clk100)
    n37333 <= n37289;
  initial
    n37333 = 17'b00000000000000000;
  assign n37334 = wavetable[n37203 * 1 +: 1]; //(Bmux)
endmodule

module gba_sound_ch1_Barch_bf3c5d5d9e4bd1e97553ae21463a29e90ab8338d
  (input  clk100,
   input  reset,
   input  gb_on,
   input  ch_on_ss,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  new_cycles_valid,
   output [15:0] sound_out,
   output sound_on);
  wire [101:0] esc_n36527_o ;
  wire [31:0] n36528;
  wire [31:0] n36529;
  wire [27:0] n36530;
  wire n36531;
  wire n36532;
  wire n36533;
  wire [1:0] n36534;
  wire [3:0] n36535;
  wire n36536;
  wire [2:0] channel_number_of_sweep_shift;
  wire channel_sweep_frequency_direction;
  wire [2:0] channel_sweep_time;
  wire [5:0] channel_sound_length;
  wire [1:0] channel_wave_pattern_duty;
  wire [2:0] channel_envelope_step_time;
  wire channel_envelope_direction;
  wire [3:0] channel_initial_volume_of_envelope;
  wire [10:0] channel_frequency;
  wire channel_length_flag;
  wire channel_initial;
  reg [15:0] channel_highzero;
  wire channel_sound_length_written;
  wire channel_wave_pattern_duty_written;
  wire channel_initial_volume_of_envelope_written;
  wire channel_initial_written;
  wire [3:0] channel_frequency_written_be;
  wire [2:0] wavetable_ptr;
  wire [7:0] wavetable;
  wire wave_on;
  wire [7:0] sweepcnt;
  wire [6:0] length_left;
  wire [5:0] envelope_cnt;
  wire [5:0] envelope_add;
  wire [3:0] volume;
  wire [11:0] freq_divider;
  wire length_on;
  wire ch_on;
  wire [11:0] freq_cnt;
  wire [11:0] sweep_next;
  wire [7:0] soundcycles_freq;
  wire [16:0] soundcycles_sweep;
  wire [17:0] soundcycles_envelope;
  wire [16:0] soundcycles_length;
  wire [2:0] esc_gsweep_ireg_channel_number_of_sweep_shift_dout ;
  wire esc_gsweep_ireg_channel_number_of_sweep_shift_written ;
  wire [3:0] esc_gsweep_ireg_channel_number_of_sweep_shift_bena ;
  wire [101:0] n36569;
  wire esc_gsweep_ireg_channel_sweep_frequency_direction_dout ;
  wire esc_gsweep_ireg_channel_sweep_frequency_direction_written ;
  wire [3:0] esc_gsweep_ireg_channel_sweep_frequency_direction_bena ;
  wire [101:0] n36572;
  wire [2:0] esc_gsweep_ireg_channel_sweep_time_dout ;
  wire esc_gsweep_ireg_channel_sweep_time_written ;
  wire [3:0] esc_gsweep_ireg_channel_sweep_time_bena ;
  wire [101:0] n36575;
  wire [5:0] esc_ireg_channel_sound_length_dout ;
  wire [3:0] esc_ireg_channel_sound_length_bena ;
  wire [101:0] n36578;
  localparam [5:0] n36580 = 6'b000000;
  wire [1:0] esc_ireg_channel_wave_pattern_duty_dout ;
  wire [3:0] esc_ireg_channel_wave_pattern_duty_bena ;
  wire [101:0] n36583;
  wire [2:0] esc_ireg_channel_envelope_step_time_dout ;
  wire esc_ireg_channel_envelope_step_time_written ;
  wire [3:0] esc_ireg_channel_envelope_step_time_bena ;
  wire [101:0] n36587;
  wire esc_ireg_channel_envelope_direction_dout ;
  wire esc_ireg_channel_envelope_direction_written ;
  wire [3:0] esc_ireg_channel_envelope_direction_bena ;
  wire [101:0] n36590;
  wire [3:0] esc_ireg_channel_initial_volume_of_envelope_dout ;
  wire [3:0] esc_ireg_channel_initial_volume_of_envelope_bena ;
  wire [101:0] n36593;
  wire [10:0] esc_ireg_channel_frequency_dout ;
  wire esc_ireg_channel_frequency_written ;
  wire [101:0] n36597;
  localparam [10:0] n36599 = 11'b00000000000;
  wire esc_ireg_channel_length_flag_dout ;
  wire esc_ireg_channel_length_flag_written ;
  wire [3:0] esc_ireg_channel_length_flag_bena ;
  wire [101:0] n36602;
  wire esc_ireg_channel_initial_dout ;
  wire [3:0] esc_ireg_channel_initial_bena ;
  wire [101:0] n36605;
  localparam n36607 = 1'b0;
  wire [15:0] esc_ireg_channel_highzero_dout ;
  wire esc_ireg_channel_highzero_written ;
  wire [3:0] esc_ireg_channel_highzero_bena ;
  wire [101:0] n36610;
  wire n36615;
  wire [7:0] n36617;
  wire [6:0] n36619;
  wire [6:0] n36620;
  wire [6:0] n36621;
  wire [5:0] n36624;
  wire [5:0] n36626;
  wire [3:0] n36627;
  wire n36628;
  wire [7:0] n36629;
  wire [7:0] n36630;
  wire [7:0] n36631;
  wire n36632;
  wire [2:0] n36633;
  wire [3:0] n36635;
  wire [3:0] n36636;
  wire [3:0] n36637;
  wire n36639;
  wire n36640;
  wire [2:0] n36642;
  wire [7:0] n36644;
  wire [5:0] n36646;
  wire [5:0] n36648;
  wire n36649;
  wire [11:0] n36650;
  wire n36651;
  wire n36652;
  wire n36653;
  wire n36654;
  wire n36655;
  wire n36656;
  wire [7:0] n36658;
  wire [16:0] n36660;
  wire [17:0] n36662;
  wire [16:0] n36664;
  wire [7:0] n36665;
  wire [16:0] n36666;
  wire [17:0] n36667;
  wire [16:0] n36668;
  wire n36669;
  wire n36671;
  wire n36672;
  wire [7:0] n36674;
  wire n36676;
  wire [2:0] n36678;
  wire [11:0] n36680;
  wire [2:0] n36681;
  wire [11:0] n36682;
  wire n36683;
  wire [11:0] n36684;
  wire [7:0] n36685;
  wire [30:0] n36686;
  wire [31:0] n36687;
  wire [11:0] n36688;
  wire n36689;
  wire n36691;
  wire n36692;
  wire [16:0] n36694;
  wire n36696;
  wire [7:0] n36698;
  wire [7:0] n36699;
  wire n36700;
  wire [16:0] n36701;
  wire n36703;
  wire [7:0] n36704;
  wire n36705;
  wire n36707;
  wire [11:0] n36708;
  wire [11:0] n36709;
  wire n36711;
  wire n36713;
  wire [11:0] n36714;
  wire n36715;
  wire n36717;
  wire [11:0] n36718;
  wire n36719;
  wire [7:0] n36721;
  wire [11:0] n36722;
  wire [11:0] n36723;
  wire n36724;
  wire n36725;
  wire [11:0] n36726;
  wire [11:0] n36727;
  wire n36728;
  wire n36729;
  wire n36731;
  wire n36732;
  wire [17:0] n36734;
  wire n36736;
  wire [5:0] n36738;
  wire [5:0] n36739;
  wire n36740;
  wire [17:0] n36741;
  wire n36743;
  wire [5:0] n36744;
  wire n36745;
  wire n36747;
  wire [5:0] n36749;
  wire [5:0] n36750;
  wire [5:0] n36752;
  wire n36753;
  wire n36755;
  wire [5:0] n36756;
  wire n36757;
  wire [30:0] n36758;
  wire [31:0] n36759;
  wire [30:0] n36760;
  wire [31:0] n36761;
  wire [31:0] n36762;
  wire [3:0] n36763;
  wire [3:0] n36765;
  wire [5:0] n36766;
  wire [5:0] n36767;
  wire n36769;
  wire [30:0] n36770;
  wire [31:0] n36771;
  wire [30:0] n36772;
  wire [31:0] n36773;
  wire [31:0] n36774;
  wire [3:0] n36775;
  wire [3:0] n36777;
  wire [3:0] n36778;
  wire n36779;
  wire n36780;
  wire [3:0] n36781;
  wire n36782;
  wire n36784;
  wire n36785;
  wire [16:0] n36787;
  wire n36789;
  wire n36790;
  wire [6:0] n36792;
  wire n36794;
  wire n36796;
  wire [6:0] n36797;
  wire n36798;
  wire n36799;
  wire n36800;
  wire [16:0] n36801;
  wire [30:0] n36802;
  wire n36804;
  wire n36806;
  wire n36808;
  wire n36810;
  wire [3:0] n36811;
  reg [7:0] n36816;
  wire [2:0] n36819;
  wire [31:0] n36822;
  wire [31:0] n36824;
  wire [15:0] n36825;
  wire [31:0] n36826;
  wire [31:0] n36828;
  wire [31:0] n36829;
  wire [15:0] n36830;
  wire [15:0] n36831;
  wire [15:0] n36833;
  wire n36834;
  wire [7:0] n36835;
  wire n36836;
  wire [7:0] n36837;
  wire n36838;
  wire [5:0] n36839;
  wire n36840;
  wire n36841;
  wire [11:0] n36842;
  wire [11:0] n36843;
  wire n36844;
  wire n36845;
  wire [11:0] n36846;
  wire [7:0] n36847;
  wire [16:0] n36848;
  wire [17:0] n36849;
  wire [16:0] n36850;
  wire [15:0] n36852;
  wire n36853;
  wire [2:0] n36854;
  wire [7:0] n36855;
  wire n36856;
  wire [7:0] n36857;
  wire [6:0] n36858;
  wire [5:0] n36859;
  wire [5:0] n36860;
  wire [3:0] n36861;
  wire [11:0] n36862;
  wire n36863;
  wire n36864;
  wire [11:0] n36865;
  wire [11:0] n36866;
  wire [7:0] n36867;
  wire [16:0] n36868;
  wire [17:0] n36869;
  wire [16:0] n36870;
  wire [15:0] n36872;
  wire n36874;
  wire [2:0] n36876;
  wire [7:0] n36878;
  wire n36880;
  wire [7:0] n36882;
  wire [6:0] n36884;
  wire [5:0] n36886;
  wire [5:0] n36888;
  wire [3:0] n36890;
  wire [11:0] n36892;
  wire n36894;
  wire n36896;
  wire [11:0] n36898;
  wire [11:0] n36899;
  wire [7:0] n36901;
  wire [16:0] n36903;
  wire [17:0] n36905;
  wire [16:0] n36907;
  wire [101:0] n36928;
  wire [101:0] n36929;
  wire [101:0] n36930;
  wire [101:0] n36931;
  wire [101:0] n36932;
  wire [101:0] n36933;
  wire [101:0] n36934;
  wire [101:0] n36935;
  wire [101:0] n36936;
  wire [101:0] n36937;
  wire [101:0] n36938;
  reg [15:0] n36939;
  reg n36940;
  reg [2:0] n36941;
  reg [7:0] n36942;
  reg n36943;
  reg [7:0] n36944;
  reg [6:0] n36945;
  reg [5:0] n36946;
  reg [5:0] n36947;
  reg [3:0] n36948;
  reg [11:0] n36949;
  reg n36950;
  reg n36951;
  reg [11:0] n36952;
  reg [11:0] n36953;
  reg [7:0] n36954;
  reg [16:0] n36955;
  reg [17:0] n36956;
  reg [16:0] n36957;
  wire n36958;
  assign sound_out = n36939; //(module output)
  assign sound_on = n36940; //(module output)
  assign tx_gb_bus = n36938; // (inout - port)
  assign esc_n36527_o  = rx_gb_bus; // (inout - read)
  assign channel_number_of_sweep_shift = esc_gsweep_ireg_channel_number_of_sweep_shift_dout;
  assign channel_sweep_frequency_direction = esc_gsweep_ireg_channel_sweep_frequency_direction_dout;
  assign channel_sweep_time = esc_gsweep_ireg_channel_sweep_time_dout;
  assign channel_sound_length = esc_ireg_channel_sound_length_dout;
  assign channel_wave_pattern_duty = esc_ireg_channel_wave_pattern_duty_dout;
  assign channel_envelope_step_time = esc_ireg_channel_envelope_step_time_dout;
  assign channel_envelope_direction = esc_ireg_channel_envelope_direction_dout;
  assign channel_initial_volume_of_envelope = esc_ireg_channel_initial_volume_of_envelope_dout;
  assign channel_frequency = esc_ireg_channel_frequency_dout;
  assign channel_length_flag = esc_ireg_channel_length_flag_dout;
  assign channel_initial = esc_ireg_channel_initial_dout;
  initial
    channel_highzero = 16'b0000000000000000;
  assign wavetable_ptr = n36941;
  assign wavetable = n36942;
  assign wave_on = n36943;
  assign sweepcnt = n36944;
  assign length_left = n36945;
  assign envelope_cnt = n36946;
  assign envelope_add = n36947;
  assign volume = n36948;
  assign freq_divider = n36949;
  assign length_on = n36950;
  assign ch_on = n36951;
  assign freq_cnt = n36952;
  assign sweep_next = n36953; // (signal)
  assign soundcycles_freq = n36954;
  assign soundcycles_sweep = n36955;
  assign soundcycles_envelope = n36956;
  assign soundcycles_length = n36957;
  eprocreg_gba_Barch_0_a07fdaabd6e9540cef3b82e388cbb41f289ac063 gsweep_ireg_channel_number_of_sweep_shift (
    .clk(clk100),
    .din(channel_number_of_sweep_shift),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36569),
    .dout(esc_gsweep_ireg_channel_number_of_sweep_shift_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_9937286226f09e251b3788e6a67760af6deaf0ec gsweep_ireg_channel_sweep_frequency_direction (
    .clk(clk100),
    .din(channel_sweep_frequency_direction),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36572),
    .dout(esc_gsweep_ireg_channel_sweep_frequency_direction_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_3369a22503457e917b2ae5fc78d39e3fafcd3953 gsweep_ireg_channel_sweep_time (
    .clk(clk100),
    .din(channel_sweep_time),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36575),
    .dout(esc_gsweep_ireg_channel_sweep_time_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_392068a0c44975793c5f1271e1cfb47937191c57 ireg_channel_sound_length (
    .clk(clk100),
    .din(6'b000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36578),
    .dout(esc_ireg_channel_sound_length_dout ),
    .written(channel_sound_length_written),
    .bena());
  eprocreg_gba_Barch_0_68498d32092da6d1f38593d1f829af6cabf7bddb ireg_channel_wave_pattern_duty (
    .clk(clk100),
    .din(channel_wave_pattern_duty),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36583),
    .dout(esc_ireg_channel_wave_pattern_duty_dout ),
    .written(channel_wave_pattern_duty_written),
    .bena());
  eprocreg_gba_Barch_0_1df4518f8bd0a5a2bb822c303968b76f297c316f ireg_channel_envelope_step_time (
    .clk(clk100),
    .din(channel_envelope_step_time),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36587),
    .dout(esc_ireg_channel_envelope_step_time_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_4d8ed94594c7c87673fa56b38adf0335683097ec ireg_channel_envelope_direction (
    .clk(clk100),
    .din(channel_envelope_direction),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36590),
    .dout(esc_ireg_channel_envelope_direction_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_30adcc63d05636ead6ff9c8bc3297eaa1c53146d ireg_channel_initial_volume_of_envelope (
    .clk(clk100),
    .din(channel_initial_volume_of_envelope),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36593),
    .dout(esc_ireg_channel_initial_volume_of_envelope_dout ),
    .written(channel_initial_volume_of_envelope_written),
    .bena());
  eprocreg_gba_Barch_0_c0dc59d7877ef8e157f6fc296da2fd13c53f7e99 ireg_channel_frequency (
    .clk(clk100),
    .din(11'b00000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36597),
    .dout(esc_ireg_channel_frequency_dout ),
    .written(),
    .bena(channel_frequency_written_be));
  eprocreg_gba_Barch_0_19796bc3bd3bf4d4f92c4e23eb61345dd699faa7 ireg_channel_length_flag (
    .clk(clk100),
    .din(channel_length_flag),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36602),
    .dout(esc_ireg_channel_length_flag_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_0c6ddf2ac0c31fd1bfdd33cdb4d14312aca634c0 ireg_channel_initial (
    .clk(clk100),
    .din(1'b0),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36605),
    .dout(esc_ireg_channel_initial_dout ),
    .written(channel_initial_written),
    .bena());
  eprocreg_gba_Barch_0_164784ac062bfd05888b4a5fd487f3067299186f ireg_channel_highzero (
    .clk(clk100),
    .din(channel_highzero),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n36610),
    .dout(),
    .written(),
    .bena());
  assign n36615 = ~gb_on;
  assign n36617 = channel_wave_pattern_duty_written ? 8'b00000000 : sweepcnt;
  assign n36619 = {1'b0, channel_sound_length};  // uext
  assign n36620 = 7'b1000000 - n36619;
  assign n36621 = channel_sound_length_written ? n36620 : length_left;
  assign n36624 = channel_initial_volume_of_envelope_written ? 6'b000000 : envelope_cnt;
  assign n36626 = channel_initial_volume_of_envelope_written ? 6'b000000 : envelope_add;
  assign n36627 = channel_initial_volume_of_envelope_written ? channel_initial_volume_of_envelope : volume;
  assign n36628 = channel_frequency_written_be[0]; // extract
  assign n36629 = channel_frequency[7:0]; // extract
  assign n36630 = freq_divider[7:0]; // extract
  assign n36631 = n36628 ? n36629 : n36630;
  assign n36632 = channel_frequency_written_be[1]; // extract
  assign n36633 = channel_frequency[10:8]; // extract
  assign n36635 = {1'b0, n36633};
  assign n36636 = freq_divider[11:8]; // extract
  assign n36637 = n36632 ? n36635 : n36636;
  assign n36639 = channel_initial == 1'b1;
  assign n36640 = ~loading_savestate;
  assign n36642 = n36651 ? 3'b000 : wavetable_ptr;
  assign n36644 = n36652 ? 8'b00000000 : n36617;
  assign n36646 = n36653 ? 6'b000000 : n36624;
  assign n36648 = n36654 ? 6'b000000 : n36626;
  assign n36649 = n36655 ? n36640 : ch_on;
  assign n36650 = n36656 ? freq_divider : freq_cnt;
  assign n36651 = n36639 & channel_initial_written;
  assign n36652 = n36639 & channel_initial_written;
  assign n36653 = n36639 & channel_initial_written;
  assign n36654 = n36639 & channel_initial_written;
  assign n36655 = n36639 & channel_initial_written;
  assign n36656 = n36639 & channel_initial_written;
  assign n36658 = soundcycles_freq + 8'b00000001;
  assign n36660 = soundcycles_sweep + 17'b00000000000000001;
  assign n36662 = soundcycles_envelope + 18'b000000000000000001;
  assign n36664 = soundcycles_length + 17'b00000000000000001;
  assign n36665 = new_cycles_valid ? n36658 : soundcycles_freq;
  assign n36666 = new_cycles_valid ? n36660 : soundcycles_sweep;
  assign n36667 = new_cycles_valid ? n36662 : soundcycles_envelope;
  assign n36668 = new_cycles_valid ? n36664 : soundcycles_length;
  assign n36669 = ~new_cycles_valid;
  assign n36671 = $unsigned(soundcycles_freq) >= $unsigned(8'b00000100);
  assign n36672 = n36671 & n36669;
  assign n36674 = soundcycles_freq - 8'b00000100;
  assign n36676 = freq_cnt == 12'b011111111111;
  assign n36678 = wavetable_ptr + 3'b001;
  assign n36680 = freq_cnt + 12'b000000000001;
  assign n36681 = n36834 ? n36678 : n36642;
  assign n36682 = n36676 ? freq_divider : n36680;
  assign n36683 = n36676 & n36672;
  assign n36684 = n36845 ? n36682 : n36650;
  assign n36685 = n36672 ? n36674 : n36665;
  assign n36686 = {28'b0, channel_number_of_sweep_shift};  // uext
  assign n36687 = {1'b0, n36686};  // uext
  assign n36688 = freq_divider >> n36687;
  assign n36689 = ~new_cycles_valid;
  assign n36691 = $unsigned(soundcycles_sweep) >= $unsigned(17'b01000000000000000);
  assign n36692 = n36691 & n36689;
  assign n36694 = soundcycles_sweep - 17'b01000000000000000;
  assign n36696 = channel_sweep_time != 3'b000;
  assign n36698 = sweepcnt + 8'b00000001;
  assign n36699 = n36700 ? n36698 : n36644;
  assign n36700 = n36696 & n36692;
  assign n36701 = n36692 ? n36694 : n36666;
  assign n36703 = channel_sweep_time != 3'b000;
  assign n36704 = {5'b0, channel_sweep_time};  // uext
  assign n36705 = $unsigned(sweepcnt) >= $unsigned(n36704);
  assign n36707 = channel_sweep_frequency_direction == 1'b0;
  assign n36708 = freq_divider + sweep_next;
  assign n36709 = freq_divider + sweep_next;
  assign n36711 = $unsigned(n36709) >= $unsigned(12'b100000000000);
  assign n36713 = n36711 ? 1'b0 : n36649;
  assign n36714 = freq_divider - sweep_next;
  assign n36715 = $unsigned(sweep_next) > $unsigned(freq_divider);
  assign n36717 = n36715 ? 1'b0 : n36649;
  assign n36718 = n36707 ? n36708 : n36714;
  assign n36719 = n36707 ? n36713 : n36717;
  assign n36721 = n36725 ? 8'b00000000 : n36699;
  assign n36722 = {n36637, n36631};
  assign n36723 = n36705 ? n36718 : n36722;
  assign n36724 = n36728 ? n36719 : n36649;
  assign n36725 = n36705 & n36703;
  assign n36726 = {n36637, n36631};
  assign n36727 = n36703 ? n36723 : n36726;
  assign n36728 = n36705 & n36703;
  assign n36729 = ~new_cycles_valid;
  assign n36731 = $unsigned(soundcycles_envelope) >= $unsigned(18'b010000000000000000);
  assign n36732 = n36731 & n36729;
  assign n36734 = soundcycles_envelope - 18'b010000000000000000;
  assign n36736 = channel_envelope_step_time != 3'b000;
  assign n36738 = envelope_cnt + 6'b000001;
  assign n36739 = n36740 ? n36738 : n36646;
  assign n36740 = n36736 & n36732;
  assign n36741 = n36732 ? n36734 : n36667;
  assign n36743 = channel_envelope_step_time != 3'b000;
  assign n36744 = {3'b0, channel_envelope_step_time};  // uext
  assign n36745 = $unsigned(envelope_cnt) >= $unsigned(n36744);
  assign n36747 = $unsigned(envelope_add) < $unsigned(6'b001111);
  assign n36749 = envelope_add + 6'b000001;
  assign n36750 = n36840 ? n36749 : n36648;
  assign n36752 = n36779 ? 6'b000000 : n36739;
  assign n36753 = n36747 & n36745;
  assign n36755 = channel_envelope_direction == 1'b0;
  assign n36756 = {2'b0, channel_initial_volume_of_envelope};  // uext
  assign n36757 = $unsigned(n36756) >= $unsigned(envelope_add);
  assign n36758 = {27'b0, channel_initial_volume_of_envelope};  // uext
  assign n36759 = {1'b0, n36758};  // uext
  assign n36760 = {25'b0, envelope_add};  // uext
  assign n36761 = {1'b0, n36760};  // uext
  assign n36762 = n36759 - n36761;
  assign n36763 = n36762[3:0];  // trunc
  assign n36765 = n36757 ? n36763 : 4'b0000;
  assign n36766 = {2'b0, channel_initial_volume_of_envelope};  // uext
  assign n36767 = n36766 + envelope_add;
  assign n36769 = $unsigned(n36767) <= $unsigned(6'b001111);
  assign n36770 = {27'b0, channel_initial_volume_of_envelope};  // uext
  assign n36771 = {1'b0, n36770};  // uext
  assign n36772 = {25'b0, envelope_add};  // uext
  assign n36773 = {1'b0, n36772};  // uext
  assign n36774 = n36771 + n36773;
  assign n36775 = n36774[3:0];  // trunc
  assign n36777 = n36769 ? n36775 : 4'b1111;
  assign n36778 = n36755 ? n36765 : n36777;
  assign n36779 = n36745 & n36743;
  assign n36780 = n36753 & n36743;
  assign n36781 = n36841 ? n36778 : n36627;
  assign n36782 = ~new_cycles_valid;
  assign n36784 = $unsigned(soundcycles_length) >= $unsigned(17'b00100000000000000);
  assign n36785 = n36784 & n36782;
  assign n36787 = soundcycles_length - 17'b00100000000000000;
  assign n36789 = $unsigned(length_left) > $unsigned(7'b0000000);
  assign n36790 = length_on & n36789;
  assign n36792 = length_left - 7'b0000001;
  assign n36794 = length_left == 7'b0000001;
  assign n36796 = n36800 ? 1'b0 : n36724;
  assign n36797 = n36838 ? n36792 : n36621;
  assign n36798 = n36794 & n36790;
  assign n36799 = n36790 & n36785;
  assign n36800 = n36798 & n36785;
  assign n36801 = n36785 ? n36787 : n36668;
  assign n36802 = {29'b0, channel_wave_pattern_duty};  // uext
  assign n36804 = n36802 == 31'b0000000000000000000000000000000;
  assign n36806 = n36802 == 31'b0000000000000000000000000000001;
  assign n36808 = n36802 == 31'b0000000000000000000000000000010;
  assign n36810 = n36802 == 31'b0000000000000000000000000000011;
  assign n36811 = {n36810, n36808, n36806, n36804};
  always @*
    case (n36811)
      4'b1000: n36816 = 8'b01111110;
      4'b0100: n36816 = 8'b10000111;
      4'b0010: n36816 = 8'b10000001;
      4'b0001: n36816 = 8'b00000001;
      default: n36816 = wavetable;
    endcase
  assign n36819 = 3'b111 - wavetable_ptr;
  assign n36822 = {28'b0, volume};  // uext
  assign n36824 = $signed(32'b00000000000000000000000000000001) * $signed(n36822); // smul
  assign n36825 = n36824[15:0];  // trunc
  assign n36826 = {28'b0, volume};  // uext
  assign n36828 = $signed(32'b00000000000000000000000000000001) * $signed(n36826); // smul
  assign n36829 = -n36828;
  assign n36830 = n36829[15:0];  // trunc
  assign n36831 = wave_on ? n36825 : n36830;
  assign n36833 = ch_on ? n36831 : 16'b0000000000000000;
  assign n36834 = n36683 & ch_on;
  assign n36835 = ch_on ? n36816 : wavetable;
  assign n36836 = ch_on ? n36958 : wave_on;
  assign n36837 = ch_on ? n36721 : n36644;
  assign n36838 = n36799 & ch_on;
  assign n36839 = ch_on ? n36752 : n36646;
  assign n36840 = n36780 & ch_on;
  assign n36841 = n36743 & ch_on;
  assign n36842 = {n36637, n36631};
  assign n36843 = ch_on ? n36727 : n36842;
  assign n36844 = ch_on ? n36796 : n36649;
  assign n36845 = n36672 & ch_on;
  assign n36846 = ch_on ? n36688 : sweep_next;
  assign n36847 = ch_on ? n36685 : soundcycles_freq;
  assign n36848 = ch_on ? n36701 : soundcycles_sweep;
  assign n36849 = ch_on ? n36741 : soundcycles_envelope;
  assign n36850 = ch_on ? n36801 : soundcycles_length;
  assign n36852 = reset ? 16'b0000000000000000 : n36833;
  assign n36853 = reset ? n36940 : ch_on;
  assign n36854 = reset ? wavetable_ptr : n36681;
  assign n36855 = reset ? wavetable : n36835;
  assign n36856 = reset ? wave_on : n36836;
  assign n36857 = reset ? sweepcnt : n36837;
  assign n36858 = reset ? length_left : n36797;
  assign n36859 = reset ? envelope_cnt : n36839;
  assign n36860 = reset ? envelope_add : n36750;
  assign n36861 = reset ? volume : n36781;
  assign n36862 = reset ? freq_divider : n36843;
  assign n36863 = reset ? length_on : channel_length_flag;
  assign n36864 = reset ? ch_on_ss : n36844;
  assign n36865 = reset ? freq_cnt : n36684;
  assign n36866 = reset ? sweep_next : n36846;
  assign n36867 = reset ? soundcycles_freq : n36847;
  assign n36868 = reset ? soundcycles_sweep : n36848;
  assign n36869 = reset ? soundcycles_envelope : n36849;
  assign n36870 = reset ? soundcycles_length : n36850;
  assign n36872 = n36615 ? 16'b0000000000000000 : n36852;
  assign n36874 = n36615 ? 1'b0 : n36853;
  assign n36876 = n36615 ? 3'b000 : n36854;
  assign n36878 = n36615 ? 8'b00000000 : n36855;
  assign n36880 = n36615 ? 1'b0 : n36856;
  assign n36882 = n36615 ? 8'b00000000 : n36857;
  assign n36884 = n36615 ? 7'b0000000 : n36858;
  assign n36886 = n36615 ? 6'b000000 : n36859;
  assign n36888 = n36615 ? 6'b000000 : n36860;
  assign n36890 = n36615 ? 4'b0000 : n36861;
  assign n36892 = n36615 ? 12'b000000000000 : n36862;
  assign n36894 = n36615 ? 1'b0 : n36863;
  assign n36896 = n36615 ? 1'b0 : n36864;
  assign n36898 = n36615 ? 12'b000000000000 : n36865;
  assign n36899 = n36615 ? sweep_next : n36866;
  assign n36901 = n36615 ? 8'b00000000 : n36867;
  assign n36903 = n36615 ? 17'b00000000000000000 : n36868;
  assign n36905 = n36615 ? 18'b000000000000000000 : n36869;
  assign n36907 = n36615 ? 17'b00000000000000000 : n36870;
  assign n36928 = n36569 | n36572;
  assign n36929 = n36928 | n36575;
  assign n36930 = n36929 | n36578;
  assign n36931 = n36930 | n36583;
  assign n36932 = n36931 | n36587;
  assign n36933 = n36932 | n36590;
  assign n36934 = n36933 | n36593;
  assign n36935 = n36934 | n36597;
  assign n36936 = n36935 | n36602;
  assign n36937 = n36936 | n36605;
  assign n36938 = n36937 | n36610;
  always @(posedge clk100)
    n36939 <= n36872;
  initial
    n36939 = 16'b0000000000000000;
  always @(posedge clk100)
    n36940 <= n36874;
  initial
    n36940 = 1'b0;
  always @(posedge clk100)
    n36941 <= n36876;
  initial
    n36941 = 3'b000;
  always @(posedge clk100)
    n36942 <= n36878;
  initial
    n36942 = 8'b00000000;
  always @(posedge clk100)
    n36943 <= n36880;
  initial
    n36943 = 1'b0;
  always @(posedge clk100)
    n36944 <= n36882;
  initial
    n36944 = 8'b00000000;
  always @(posedge clk100)
    n36945 <= n36884;
  initial
    n36945 = 7'b0000000;
  always @(posedge clk100)
    n36946 <= n36886;
  initial
    n36946 = 6'b000000;
  always @(posedge clk100)
    n36947 <= n36888;
  initial
    n36947 = 6'b000000;
  always @(posedge clk100)
    n36948 <= n36890;
  initial
    n36948 = 4'b0000;
  always @(posedge clk100)
    n36949 <= n36892;
  initial
    n36949 = 12'b000000000000;
  always @(posedge clk100)
    n36950 <= n36894;
  initial
    n36950 = 1'b0;
  always @(posedge clk100)
    n36951 <= n36896;
  initial
    n36951 = 1'b0;
  always @(posedge clk100)
    n36952 <= n36898;
  initial
    n36952 = 12'b000000000000;
  always @(posedge clk100)
    n36953 <= n36899;
  always @(posedge clk100)
    n36954 <= n36901;
  initial
    n36954 = 8'b00000000;
  always @(posedge clk100)
    n36955 <= n36903;
  initial
    n36955 = 17'b00000000000000000;
  always @(posedge clk100)
    n36956 <= n36905;
  initial
    n36956 = 18'b000000000000000000;
  always @(posedge clk100)
    n36957 <= n36907;
  initial
    n36957 = 17'b00000000000000000;
  assign n36958 = wavetable[n36819 * 1 +: 1]; //(Bmux)
  initial n36953 = 0;
endmodule
