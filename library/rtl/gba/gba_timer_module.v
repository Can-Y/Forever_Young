`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_timer_module_Barch_3_9b8fbb93391cf7b47c2608a39771a6bb61e9cdc5
  (input  clk100,
   input  gb_on,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   input  countup_in,
   output tick,
   output irp_timer,
   output [31:0] debugout);
  wire [101:0] esc_n49972_o ;
  wire [31:0] n49973;
  wire [31:0] n49974;
  wire [27:0] n49975;
  wire n49976;
  wire n49977;
  wire n49978;
  wire [1:0] n49979;
  wire [3:0] n49980;
  wire n49981;
  wire [101:0] esc_n49983_o ;
  wire [31:0] n49984;
  wire [31:0] n49985;
  wire [27:0] n49986;
  wire n49987;
  wire n49988;
  wire n49989;
  wire [1:0] n49990;
  wire [3:0] n49991;
  wire n49992;
  wire [15:0] l_counter_reload;
  wire [1:0] h_prescaler;
  wire h_count_up;
  wire h_timer_irq_enable;
  wire h_timer_start_stop;
  wire h_timer_start_stop_written;
  wire [15:0] counter_readback;
  wire [16:0] counter;
  wire [10:0] prescalecounter;
  wire [10:0] prescaleborder;
  wire timer_on;
  wire timer_on_next;
  wire [29:0] savestate_timer;
  wire [29:0] savestate_timer_back;
  wire esc_isavestate_timer_written ;
  wire [3:0] esc_isavestate_timer_bena ;
  wire [101:0] n50009;
  wire [15:0] esc_il_counter_reload_dout ;
  wire esc_il_counter_reload_written ;
  wire [3:0] esc_il_counter_reload_bena ;
  wire [101:0] n50012;
  wire [1:0] esc_ih_prescaler_dout ;
  wire esc_ih_prescaler_written ;
  wire [3:0] esc_ih_prescaler_bena ;
  wire [101:0] n50015;
  wire esc_ih_count_up_dout ;
  wire esc_ih_count_up_written ;
  wire [3:0] esc_ih_count_up_bena ;
  wire [101:0] n50018;
  wire esc_ih_timer_irq_enable_dout ;
  wire esc_ih_timer_irq_enable_written ;
  wire [3:0] esc_ih_timer_irq_enable_bena ;
  wire [101:0] n50021;
  wire esc_ih_timer_start_stop_dout ;
  wire [3:0] esc_ih_timer_start_stop_bena ;
  wire [101:0] n50024;
  wire [8:0] n50029;
  wire [9:0] n50030;
  wire [12:0] n50032;
  wire [13:0] n50033;
  wire [15:0] n50034;
  wire [31:0] n50035;
  wire n50039;
  wire n50040;
  wire [16:0] n50041;
  wire [10:0] n50042;
  wire n50043;
  wire n50044;
  wire n50046;
  wire n50047;
  wire n50048;
  wire [16:0] n50050;
  wire [16:0] n50051;
  wire [10:0] n50053;
  wire n50054;
  wire n50055;
  wire n50056;
  wire [30:0] n50057;
  wire n50059;
  wire n50061;
  wire n50063;
  wire n50065;
  wire [3:0] n50066;
  reg [10:0] n50071;
  wire n50073;
  wire n50074;
  wire n50076;
  wire n50078;
  wire n50080;
  wire [16:0] n50081;
  wire [16:0] n50082;
  wire [16:0] n50084;
  wire [10:0] n50085;
  wire [10:0] n50086;
  wire [10:0] n50088;
  wire [16:0] n50089;
  wire [10:0] n50090;
  wire n50091;
  wire [10:0] n50092;
  wire n50093;
  wire n50094;
  wire n50095;
  wire n50096;
  wire n50097;
  wire n50098;
  wire n50100;
  wire n50101;
  wire [16:0] n50103;
  wire n50105;
  wire n50107;
  wire n50108;
  wire n50110;
  wire [16:0] n50111;
  wire [16:0] n50112;
  wire [10:0] n50113;
  wire [10:0] n50114;
  wire [16:0] n50115;
  wire [10:0] n50116;
  wire n50118;
  wire [10:0] n50120;
  wire [16:0] n50122;
  wire n50123;
  wire [16:0] n50125;
  wire [16:0] n50126;
  wire [16:0] n50127;
  wire n50129;
  wire n50132;
  wire n50135;
  wire n50137;
  wire [16:0] n50138;
  wire n50140;
  wire n50142;
  wire [16:0] n50143;
  wire [10:0] n50144;
  wire n50146;
  wire n50148;
  wire [16:0] n50149;
  wire [10:0] n50150;
  wire n50152;
  wire n50154;
  wire [16:0] n50155;
  wire [10:0] n50156;
  wire n50158;
  wire n50160;
  wire [16:0] n50161;
  wire [10:0] n50162;
  wire n50164;
  wire n50166;
  wire [16:0] n50167;
  wire [10:0] n50168;
  wire [10:0] n50169;
  wire n50170;
  wire n50171;
  wire n50173;
  wire n50176;
  wire [16:0] n50178;
  wire [10:0] n50179;
  wire [10:0] n50180;
  wire n50181;
  wire n50182;
  wire [15:0] n50183;
  wire [29:0] n50193;
  wire [101:0] n50194;
  wire [101:0] n50195;
  wire [101:0] n50196;
  wire [101:0] n50197;
  reg n50198;
  reg n50199;
  reg [15:0] n50200;
  reg [16:0] n50201;
  reg [10:0] n50202;
  reg [10:0] n50203;
  reg n50204;
  reg n50205;
  assign tick = n50198; //(module output)
  assign irp_timer = n50199; //(module output)
  assign debugout = n50035; //(module output)
  assign tx_savestate_bus = n50009; // (inout - port)
  assign esc_n49972_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n50197; // (inout - port)
  assign esc_n49983_o  = rx_gb_bus; // (inout - read)
  assign l_counter_reload = esc_il_counter_reload_dout;
  assign h_prescaler = esc_ih_prescaler_dout;
  assign h_count_up = esc_ih_count_up_dout;
  assign h_timer_irq_enable = esc_ih_timer_irq_enable_dout;
  assign h_timer_start_stop = esc_ih_timer_start_stop_dout;
  assign counter_readback = n50200;
  assign counter = n50201;
  assign prescalecounter = n50202;
  assign prescaleborder = n50203;
  assign timer_on = n50204;
  assign timer_on_next = n50205;
  assign savestate_timer_back = n50193; // (signal)
  eprocreg_gba_Barch_3_315f739a8c4fd04c9750dfff6e6a1f4977751fe0 isavestate_timer (
    .clk(clk100),
    .din(savestate_timer_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n50009),
    .dout(savestate_timer),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_26bbfeea5b5274f2b71bd8ae828efff8c20986c6 il_counter_reload (
    .clk(clk100),
    .din(counter_readback),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n50012),
    .dout(esc_il_counter_reload_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_75ddabdcefa3f71e479dabcb897cb0c4c48d37c3 ih_prescaler (
    .clk(clk100),
    .din(h_prescaler),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n50015),
    .dout(esc_ih_prescaler_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_df3efa9bf13d573069398fdf131725f2007e215d ih_count_up (
    .clk(clk100),
    .din(h_count_up),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n50018),
    .dout(esc_ih_count_up_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_45ad751b314af88cac61c6d5ce62a9fd7f375933 ih_timer_irq_enable (
    .clk(clk100),
    .din(h_timer_irq_enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n50021),
    .dout(esc_ih_timer_irq_enable_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_a1008977c4794f7ff37381369f333e9d6722c6b2 ih_timer_start_stop (
    .clk(clk100),
    .din(h_timer_start_stop),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n50024),
    .dout(esc_ih_timer_start_stop_dout ),
    .written(h_timer_start_stop_written),
    .bena());
  assign n50029 = {8'b00000000, h_timer_start_stop};
  assign n50030 = {n50029, h_timer_irq_enable};
  assign n50032 = {n50030, 3'b000};
  assign n50033 = {n50032, h_count_up};
  assign n50034 = {n50033, h_prescaler};
  assign n50035 = {n50034, counter_readback};
  assign n50039 = savestate_timer[0]; // extract
  assign n50040 = savestate_timer[1]; // extract
  assign n50041 = savestate_timer[18:2]; // extract
  assign n50042 = savestate_timer[29:19]; // extract
  assign n50043 = ~loading_savestate;
  assign n50044 = n50043 & h_timer_start_stop_written;
  assign n50046 = h_timer_start_stop == 1'b1;
  assign n50047 = ~timer_on;
  assign n50048 = n50047 & n50046;
  assign n50050 = {1'b0, l_counter_reload};
  assign n50051 = n50054 ? n50050 : counter;
  assign n50053 = n50055 ? 11'b00000000000 : prescalecounter;
  assign n50054 = n50048 & n50044;
  assign n50055 = n50048 & n50044;
  assign n50056 = n50171 ? h_timer_start_stop : timer_on_next;
  assign n50057 = {29'b0, h_prescaler};  // uext
  assign n50059 = n50057 == 31'b0000000000000000000000000000000;
  assign n50061 = n50057 == 31'b0000000000000000000000000000001;
  assign n50063 = n50057 == 31'b0000000000000000000000000000010;
  assign n50065 = n50057 == 31'b0000000000000000000000000000011;
  assign n50066 = {n50065, n50063, n50061, n50059};
  always @*
    case (n50066)
      4'b1000: n50071 = 11'b10000000000;
      4'b0100: n50071 = 11'b00100000000;
      4'b0010: n50071 = 11'b00001000000;
      4'b0001: n50071 = 11'b00000000001;
      default: n50071 = prescaleborder;
    endcase
  assign n50073 = $unsigned(new_cycles) >= $unsigned(8'b00000010);
  assign n50074 = n50073 & timer_on_next;
  assign n50076 = h_count_up == 1'b0;
  assign n50078 = n50076 | 1'b0;
  assign n50080 = h_prescaler == 2'b00;
  assign n50081 = {9'b0, new_cycles};  // uext
  assign n50082 = counter + n50081;
  assign n50084 = n50082 - 17'b00000000000000010;
  assign n50085 = {3'b0, new_cycles};  // uext
  assign n50086 = prescalecounter + n50085;
  assign n50088 = n50086 - 11'b00000000010;
  assign n50089 = n50095 ? n50084 : n50051;
  assign n50090 = n50080 ? n50053 : n50088;
  assign n50091 = n50080 & n50078;
  assign n50092 = n50096 ? n50090 : n50053;
  assign n50093 = n50091 & n50074;
  assign n50094 = n50078 & n50074;
  assign n50095 = n50093 & new_cycles_valid;
  assign n50096 = n50094 & new_cycles_valid;
  assign n50097 = n50170 ? timer_on_next : timer_on;
  assign n50098 = timer_on_next & timer_on;
  assign n50100 = h_count_up == 1'b1;
  assign n50101 = countup_in & n50100;
  assign n50103 = counter + 17'b00000000000000001;
  assign n50105 = h_count_up == 1'b0;
  assign n50107 = n50105 | 1'b0;
  assign n50108 = new_cycles_valid & n50107;
  assign n50110 = h_prescaler == 2'b00;
  assign n50111 = {9'b0, new_cycles};  // uext
  assign n50112 = counter + n50111;
  assign n50113 = {3'b0, new_cycles};  // uext
  assign n50114 = prescalecounter + n50113;
  assign n50115 = n50110 ? n50112 : n50089;
  assign n50116 = n50110 ? n50092 : n50114;
  assign n50118 = $unsigned(prescalecounter) >= $unsigned(prescaleborder);
  assign n50120 = prescalecounter - prescaleborder;
  assign n50122 = counter + 17'b00000000000000001;
  assign n50123 = counter[16]; // extract
  assign n50125 = counter - 17'b10000000000000000;
  assign n50126 = {1'b0, l_counter_reload};  // uext
  assign n50127 = n50125 + n50126;
  assign n50129 = h_timer_irq_enable == 1'b1;
  assign n50132 = n50129 ? 1'b1 : 1'b0;
  assign n50135 = n50123 ? 1'b1 : 1'b0;
  assign n50137 = n50123 ? n50132 : 1'b0;
  assign n50138 = n50123 ? n50127 : n50089;
  assign n50140 = n50118 ? 1'b0 : n50135;
  assign n50142 = n50118 ? 1'b0 : n50137;
  assign n50143 = n50118 ? n50122 : n50138;
  assign n50144 = n50118 ? n50120 : n50092;
  assign n50146 = n50108 ? 1'b0 : n50140;
  assign n50148 = n50108 ? 1'b0 : n50142;
  assign n50149 = n50108 ? n50115 : n50143;
  assign n50150 = n50108 ? n50116 : n50144;
  assign n50152 = n50101 ? 1'b0 : n50146;
  assign n50154 = n50101 ? 1'b0 : n50148;
  assign n50155 = n50101 ? n50103 : n50149;
  assign n50156 = n50101 ? n50092 : n50150;
  assign n50158 = n50098 ? n50152 : 1'b0;
  assign n50160 = n50098 ? n50154 : 1'b0;
  assign n50161 = n50098 ? n50155 : n50089;
  assign n50162 = n50098 ? n50156 : n50092;
  assign n50164 = gb_on ? n50158 : 1'b0;
  assign n50166 = gb_on ? n50160 : 1'b0;
  assign n50167 = gb_on ? n50161 : counter;
  assign n50168 = gb_on ? n50162 : prescalecounter;
  assign n50169 = gb_on ? n50071 : prescaleborder;
  assign n50170 = new_cycles_valid & gb_on;
  assign n50171 = n50044 & gb_on;
  assign n50173 = reset ? 1'b0 : n50164;
  assign n50176 = reset ? 1'b0 : n50166;
  assign n50178 = reset ? n50041 : n50167;
  assign n50179 = reset ? n50042 : n50168;
  assign n50180 = reset ? prescaleborder : n50169;
  assign n50181 = reset ? n50039 : n50097;
  assign n50182 = reset ? n50040 : n50056;
  assign n50183 = counter[15:0]; // extract
  assign n50193 = {prescalecounter, counter, timer_on_next, timer_on};
  assign n50194 = n50012 | n50015;
  assign n50195 = n50194 | n50018;
  assign n50196 = n50195 | n50021;
  assign n50197 = n50196 | n50024;
  always @(posedge clk100)
    n50198 <= n50173;
  initial
    n50198 = 1'b0;
  always @(posedge clk100)
    n50199 <= n50176;
  initial
    n50199 = 1'b0;
  always @(posedge clk100)
    n50200 <= n50183;
  initial
    n50200 = 16'b0000000000000000;
  always @(posedge clk100)
    n50201 <= n50178;
  initial
    n50201 = 17'b00000000000000000;
  always @(posedge clk100)
    n50202 <= n50179;
  initial
    n50202 = 11'b00000000000;
  always @(posedge clk100)
    n50203 <= n50180;
  initial
    n50203 = 11'b00000000001;
  always @(posedge clk100)
    n50204 <= n50181;
  initial
    n50204 = 1'b0;
  always @(posedge clk100)
    n50205 <= n50182;
  initial
    n50205 = 1'b0;
endmodule

module gba_timer_module_Barch_2_bc0be92c88213800b1a95cc51a2ee690a99fb8b3
  (input  clk100,
   input  gb_on,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   input  countup_in,
   output tick,
   output irp_timer,
   output [31:0] debugout);
  wire [101:0] esc_n49738_o ;
  wire [31:0] n49739;
  wire [31:0] n49740;
  wire [27:0] n49741;
  wire n49742;
  wire n49743;
  wire n49744;
  wire [1:0] n49745;
  wire [3:0] n49746;
  wire n49747;
  wire [101:0] esc_n49749_o ;
  wire [31:0] n49750;
  wire [31:0] n49751;
  wire [27:0] n49752;
  wire n49753;
  wire n49754;
  wire n49755;
  wire [1:0] n49756;
  wire [3:0] n49757;
  wire n49758;
  wire [15:0] l_counter_reload;
  wire [1:0] h_prescaler;
  wire h_count_up;
  wire h_timer_irq_enable;
  wire h_timer_start_stop;
  wire h_timer_start_stop_written;
  wire [15:0] counter_readback;
  wire [16:0] counter;
  wire [10:0] prescalecounter;
  wire [10:0] prescaleborder;
  wire timer_on;
  wire timer_on_next;
  wire [29:0] savestate_timer;
  wire [29:0] savestate_timer_back;
  wire esc_isavestate_timer_written ;
  wire [3:0] esc_isavestate_timer_bena ;
  wire [101:0] n49775;
  wire [15:0] esc_il_counter_reload_dout ;
  wire esc_il_counter_reload_written ;
  wire [3:0] esc_il_counter_reload_bena ;
  wire [101:0] n49778;
  wire [1:0] esc_ih_prescaler_dout ;
  wire esc_ih_prescaler_written ;
  wire [3:0] esc_ih_prescaler_bena ;
  wire [101:0] n49781;
  wire esc_ih_count_up_dout ;
  wire esc_ih_count_up_written ;
  wire [3:0] esc_ih_count_up_bena ;
  wire [101:0] n49784;
  wire esc_ih_timer_irq_enable_dout ;
  wire esc_ih_timer_irq_enable_written ;
  wire [3:0] esc_ih_timer_irq_enable_bena ;
  wire [101:0] n49787;
  wire esc_ih_timer_start_stop_dout ;
  wire [3:0] esc_ih_timer_start_stop_bena ;
  wire [101:0] n49790;
  wire [8:0] n49795;
  wire [9:0] n49796;
  wire [12:0] n49798;
  wire [13:0] n49799;
  wire [15:0] n49800;
  wire [31:0] n49801;
  wire n49805;
  wire n49806;
  wire [16:0] n49807;
  wire [10:0] n49808;
  wire n49809;
  wire n49810;
  wire n49812;
  wire n49813;
  wire n49814;
  wire [16:0] n49816;
  wire [16:0] n49817;
  wire [10:0] n49819;
  wire n49820;
  wire n49821;
  wire n49822;
  wire [30:0] n49823;
  wire n49825;
  wire n49827;
  wire n49829;
  wire n49831;
  wire [3:0] n49832;
  reg [10:0] n49837;
  wire n49839;
  wire n49840;
  wire n49842;
  wire n49844;
  wire n49846;
  wire [16:0] n49847;
  wire [16:0] n49848;
  wire [16:0] n49850;
  wire [10:0] n49851;
  wire [10:0] n49852;
  wire [10:0] n49854;
  wire [16:0] n49855;
  wire [10:0] n49856;
  wire n49857;
  wire [10:0] n49858;
  wire n49859;
  wire n49860;
  wire n49861;
  wire n49862;
  wire n49863;
  wire n49864;
  wire n49866;
  wire n49867;
  wire [16:0] n49869;
  wire n49871;
  wire n49873;
  wire n49874;
  wire n49876;
  wire [16:0] n49877;
  wire [16:0] n49878;
  wire [10:0] n49879;
  wire [10:0] n49880;
  wire [16:0] n49881;
  wire [10:0] n49882;
  wire n49884;
  wire [10:0] n49886;
  wire [16:0] n49888;
  wire n49889;
  wire [16:0] n49891;
  wire [16:0] n49892;
  wire [16:0] n49893;
  wire n49895;
  wire n49898;
  wire n49901;
  wire n49903;
  wire [16:0] n49904;
  wire n49906;
  wire n49908;
  wire [16:0] n49909;
  wire [10:0] n49910;
  wire n49912;
  wire n49914;
  wire [16:0] n49915;
  wire [10:0] n49916;
  wire n49918;
  wire n49920;
  wire [16:0] n49921;
  wire [10:0] n49922;
  wire n49924;
  wire n49926;
  wire [16:0] n49927;
  wire [10:0] n49928;
  wire n49930;
  wire n49932;
  wire [16:0] n49933;
  wire [10:0] n49934;
  wire [10:0] n49935;
  wire n49936;
  wire n49937;
  wire n49939;
  wire n49942;
  wire [16:0] n49944;
  wire [10:0] n49945;
  wire [10:0] n49946;
  wire n49947;
  wire n49948;
  wire [15:0] n49949;
  wire [29:0] n49959;
  wire [101:0] n49960;
  wire [101:0] n49961;
  wire [101:0] n49962;
  wire [101:0] n49963;
  reg n49964;
  reg n49965;
  reg [15:0] n49966;
  reg [16:0] n49967;
  reg [10:0] n49968;
  reg [10:0] n49969;
  reg n49970;
  reg n49971;
  assign tick = n49964; //(module output)
  assign irp_timer = n49965; //(module output)
  assign debugout = n49801; //(module output)
  assign tx_savestate_bus = n49775; // (inout - port)
  assign esc_n49738_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n49963; // (inout - port)
  assign esc_n49749_o  = rx_gb_bus; // (inout - read)
  assign l_counter_reload = esc_il_counter_reload_dout;
  assign h_prescaler = esc_ih_prescaler_dout;
  assign h_count_up = esc_ih_count_up_dout;
  assign h_timer_irq_enable = esc_ih_timer_irq_enable_dout;
  assign h_timer_start_stop = esc_ih_timer_start_stop_dout;
  assign counter_readback = n49966;
  assign counter = n49967;
  assign prescalecounter = n49968;
  assign prescaleborder = n49969;
  assign timer_on = n49970;
  assign timer_on_next = n49971;
  assign savestate_timer_back = n49959; // (signal)
  eprocreg_gba_Barch_2_315f739a8c4fd04c9750dfff6e6a1f4977751fe0 isavestate_timer (
    .clk(clk100),
    .din(savestate_timer_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n49775),
    .dout(savestate_timer),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_4a99cbf664e46d6d3c0bfbd7bebf17b677544bf4 il_counter_reload (
    .clk(clk100),
    .din(counter_readback),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49778),
    .dout(esc_il_counter_reload_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_1816d97eab820d394a912c58813969f5ec04ec96 ih_prescaler (
    .clk(clk100),
    .din(h_prescaler),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49781),
    .dout(esc_ih_prescaler_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_51ac89d173b069f2fc66f35f89a3785d47343d85 ih_count_up (
    .clk(clk100),
    .din(h_count_up),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49784),
    .dout(esc_ih_count_up_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_a04b6a91382168fb99bea0b85e4b39a4055fef24 ih_timer_irq_enable (
    .clk(clk100),
    .din(h_timer_irq_enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49787),
    .dout(esc_ih_timer_irq_enable_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_cf03c8b750e80e0d9659b995399870455c8cf36d ih_timer_start_stop (
    .clk(clk100),
    .din(h_timer_start_stop),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49790),
    .dout(esc_ih_timer_start_stop_dout ),
    .written(h_timer_start_stop_written),
    .bena());
  assign n49795 = {8'b00000000, h_timer_start_stop};
  assign n49796 = {n49795, h_timer_irq_enable};
  assign n49798 = {n49796, 3'b000};
  assign n49799 = {n49798, h_count_up};
  assign n49800 = {n49799, h_prescaler};
  assign n49801 = {n49800, counter_readback};
  assign n49805 = savestate_timer[0]; // extract
  assign n49806 = savestate_timer[1]; // extract
  assign n49807 = savestate_timer[18:2]; // extract
  assign n49808 = savestate_timer[29:19]; // extract
  assign n49809 = ~loading_savestate;
  assign n49810 = n49809 & h_timer_start_stop_written;
  assign n49812 = h_timer_start_stop == 1'b1;
  assign n49813 = ~timer_on;
  assign n49814 = n49813 & n49812;
  assign n49816 = {1'b0, l_counter_reload};
  assign n49817 = n49820 ? n49816 : counter;
  assign n49819 = n49821 ? 11'b00000000000 : prescalecounter;
  assign n49820 = n49814 & n49810;
  assign n49821 = n49814 & n49810;
  assign n49822 = n49937 ? h_timer_start_stop : timer_on_next;
  assign n49823 = {29'b0, h_prescaler};  // uext
  assign n49825 = n49823 == 31'b0000000000000000000000000000000;
  assign n49827 = n49823 == 31'b0000000000000000000000000000001;
  assign n49829 = n49823 == 31'b0000000000000000000000000000010;
  assign n49831 = n49823 == 31'b0000000000000000000000000000011;
  assign n49832 = {n49831, n49829, n49827, n49825};
  always @*
    case (n49832)
      4'b1000: n49837 = 11'b10000000000;
      4'b0100: n49837 = 11'b00100000000;
      4'b0010: n49837 = 11'b00001000000;
      4'b0001: n49837 = 11'b00000000001;
      default: n49837 = prescaleborder;
    endcase
  assign n49839 = $unsigned(new_cycles) >= $unsigned(8'b00000010);
  assign n49840 = n49839 & timer_on_next;
  assign n49842 = h_count_up == 1'b0;
  assign n49844 = n49842 | 1'b0;
  assign n49846 = h_prescaler == 2'b00;
  assign n49847 = {9'b0, new_cycles};  // uext
  assign n49848 = counter + n49847;
  assign n49850 = n49848 - 17'b00000000000000010;
  assign n49851 = {3'b0, new_cycles};  // uext
  assign n49852 = prescalecounter + n49851;
  assign n49854 = n49852 - 11'b00000000010;
  assign n49855 = n49861 ? n49850 : n49817;
  assign n49856 = n49846 ? n49819 : n49854;
  assign n49857 = n49846 & n49844;
  assign n49858 = n49862 ? n49856 : n49819;
  assign n49859 = n49857 & n49840;
  assign n49860 = n49844 & n49840;
  assign n49861 = n49859 & new_cycles_valid;
  assign n49862 = n49860 & new_cycles_valid;
  assign n49863 = n49936 ? timer_on_next : timer_on;
  assign n49864 = timer_on_next & timer_on;
  assign n49866 = h_count_up == 1'b1;
  assign n49867 = countup_in & n49866;
  assign n49869 = counter + 17'b00000000000000001;
  assign n49871 = h_count_up == 1'b0;
  assign n49873 = n49871 | 1'b0;
  assign n49874 = new_cycles_valid & n49873;
  assign n49876 = h_prescaler == 2'b00;
  assign n49877 = {9'b0, new_cycles};  // uext
  assign n49878 = counter + n49877;
  assign n49879 = {3'b0, new_cycles};  // uext
  assign n49880 = prescalecounter + n49879;
  assign n49881 = n49876 ? n49878 : n49855;
  assign n49882 = n49876 ? n49858 : n49880;
  assign n49884 = $unsigned(prescalecounter) >= $unsigned(prescaleborder);
  assign n49886 = prescalecounter - prescaleborder;
  assign n49888 = counter + 17'b00000000000000001;
  assign n49889 = counter[16]; // extract
  assign n49891 = counter - 17'b10000000000000000;
  assign n49892 = {1'b0, l_counter_reload};  // uext
  assign n49893 = n49891 + n49892;
  assign n49895 = h_timer_irq_enable == 1'b1;
  assign n49898 = n49895 ? 1'b1 : 1'b0;
  assign n49901 = n49889 ? 1'b1 : 1'b0;
  assign n49903 = n49889 ? n49898 : 1'b0;
  assign n49904 = n49889 ? n49893 : n49855;
  assign n49906 = n49884 ? 1'b0 : n49901;
  assign n49908 = n49884 ? 1'b0 : n49903;
  assign n49909 = n49884 ? n49888 : n49904;
  assign n49910 = n49884 ? n49886 : n49858;
  assign n49912 = n49874 ? 1'b0 : n49906;
  assign n49914 = n49874 ? 1'b0 : n49908;
  assign n49915 = n49874 ? n49881 : n49909;
  assign n49916 = n49874 ? n49882 : n49910;
  assign n49918 = n49867 ? 1'b0 : n49912;
  assign n49920 = n49867 ? 1'b0 : n49914;
  assign n49921 = n49867 ? n49869 : n49915;
  assign n49922 = n49867 ? n49858 : n49916;
  assign n49924 = n49864 ? n49918 : 1'b0;
  assign n49926 = n49864 ? n49920 : 1'b0;
  assign n49927 = n49864 ? n49921 : n49855;
  assign n49928 = n49864 ? n49922 : n49858;
  assign n49930 = gb_on ? n49924 : 1'b0;
  assign n49932 = gb_on ? n49926 : 1'b0;
  assign n49933 = gb_on ? n49927 : counter;
  assign n49934 = gb_on ? n49928 : prescalecounter;
  assign n49935 = gb_on ? n49837 : prescaleborder;
  assign n49936 = new_cycles_valid & gb_on;
  assign n49937 = n49810 & gb_on;
  assign n49939 = reset ? 1'b0 : n49930;
  assign n49942 = reset ? 1'b0 : n49932;
  assign n49944 = reset ? n49807 : n49933;
  assign n49945 = reset ? n49808 : n49934;
  assign n49946 = reset ? prescaleborder : n49935;
  assign n49947 = reset ? n49805 : n49863;
  assign n49948 = reset ? n49806 : n49822;
  assign n49949 = counter[15:0]; // extract
  assign n49959 = {prescalecounter, counter, timer_on_next, timer_on};
  assign n49960 = n49778 | n49781;
  assign n49961 = n49960 | n49784;
  assign n49962 = n49961 | n49787;
  assign n49963 = n49962 | n49790;
  always @(posedge clk100)
    n49964 <= n49939;
  initial
    n49964 = 1'b0;
  always @(posedge clk100)
    n49965 <= n49942;
  initial
    n49965 = 1'b0;
  always @(posedge clk100)
    n49966 <= n49949;
  initial
    n49966 = 16'b0000000000000000;
  always @(posedge clk100)
    n49967 <= n49944;
  initial
    n49967 = 17'b00000000000000000;
  always @(posedge clk100)
    n49968 <= n49945;
  initial
    n49968 = 11'b00000000000;
  always @(posedge clk100)
    n49969 <= n49946;
  initial
    n49969 = 11'b00000000001;
  always @(posedge clk100)
    n49970 <= n49947;
  initial
    n49970 = 1'b0;
  always @(posedge clk100)
    n49971 <= n49948;
  initial
    n49971 = 1'b0;
endmodule

module gba_timer_module_Barch_1_130eaae4791456fefc8c27be76d3b1b97c3df27f
  (input  clk100,
   input  gb_on,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   input  countup_in,
   output tick,
   output irp_timer,
   output [31:0] debugout);
  wire [101:0] esc_n49504_o ;
  wire [31:0] n49505;
  wire [31:0] n49506;
  wire [27:0] n49507;
  wire n49508;
  wire n49509;
  wire n49510;
  wire [1:0] n49511;
  wire [3:0] n49512;
  wire n49513;
  wire [101:0] esc_n49515_o ;
  wire [31:0] n49516;
  wire [31:0] n49517;
  wire [27:0] n49518;
  wire n49519;
  wire n49520;
  wire n49521;
  wire [1:0] n49522;
  wire [3:0] n49523;
  wire n49524;
  wire [15:0] l_counter_reload;
  wire [1:0] h_prescaler;
  wire h_count_up;
  wire h_timer_irq_enable;
  wire h_timer_start_stop;
  wire h_timer_start_stop_written;
  wire [15:0] counter_readback;
  wire [16:0] counter;
  wire [10:0] prescalecounter;
  wire [10:0] prescaleborder;
  wire timer_on;
  wire timer_on_next;
  wire [29:0] savestate_timer;
  wire [29:0] savestate_timer_back;
  wire esc_isavestate_timer_written ;
  wire [3:0] esc_isavestate_timer_bena ;
  wire [101:0] n49541;
  wire [15:0] esc_il_counter_reload_dout ;
  wire esc_il_counter_reload_written ;
  wire [3:0] esc_il_counter_reload_bena ;
  wire [101:0] n49544;
  wire [1:0] esc_ih_prescaler_dout ;
  wire esc_ih_prescaler_written ;
  wire [3:0] esc_ih_prescaler_bena ;
  wire [101:0] n49547;
  wire esc_ih_count_up_dout ;
  wire esc_ih_count_up_written ;
  wire [3:0] esc_ih_count_up_bena ;
  wire [101:0] n49550;
  wire esc_ih_timer_irq_enable_dout ;
  wire esc_ih_timer_irq_enable_written ;
  wire [3:0] esc_ih_timer_irq_enable_bena ;
  wire [101:0] n49553;
  wire esc_ih_timer_start_stop_dout ;
  wire [3:0] esc_ih_timer_start_stop_bena ;
  wire [101:0] n49556;
  wire [8:0] n49561;
  wire [9:0] n49562;
  wire [12:0] n49564;
  wire [13:0] n49565;
  wire [15:0] n49566;
  wire [31:0] n49567;
  wire n49571;
  wire n49572;
  wire [16:0] n49573;
  wire [10:0] n49574;
  wire n49575;
  wire n49576;
  wire n49578;
  wire n49579;
  wire n49580;
  wire [16:0] n49582;
  wire [16:0] n49583;
  wire [10:0] n49585;
  wire n49586;
  wire n49587;
  wire n49588;
  wire [30:0] n49589;
  wire n49591;
  wire n49593;
  wire n49595;
  wire n49597;
  wire [3:0] n49598;
  reg [10:0] n49603;
  wire n49605;
  wire n49606;
  wire n49608;
  wire n49610;
  wire n49612;
  wire [16:0] n49613;
  wire [16:0] n49614;
  wire [16:0] n49616;
  wire [10:0] n49617;
  wire [10:0] n49618;
  wire [10:0] n49620;
  wire [16:0] n49621;
  wire [10:0] n49622;
  wire n49623;
  wire [10:0] n49624;
  wire n49625;
  wire n49626;
  wire n49627;
  wire n49628;
  wire n49629;
  wire n49630;
  wire n49632;
  wire n49633;
  wire [16:0] n49635;
  wire n49637;
  wire n49639;
  wire n49640;
  wire n49642;
  wire [16:0] n49643;
  wire [16:0] n49644;
  wire [10:0] n49645;
  wire [10:0] n49646;
  wire [16:0] n49647;
  wire [10:0] n49648;
  wire n49650;
  wire [10:0] n49652;
  wire [16:0] n49654;
  wire n49655;
  wire [16:0] n49657;
  wire [16:0] n49658;
  wire [16:0] n49659;
  wire n49661;
  wire n49664;
  wire n49667;
  wire n49669;
  wire [16:0] n49670;
  wire n49672;
  wire n49674;
  wire [16:0] n49675;
  wire [10:0] n49676;
  wire n49678;
  wire n49680;
  wire [16:0] n49681;
  wire [10:0] n49682;
  wire n49684;
  wire n49686;
  wire [16:0] n49687;
  wire [10:0] n49688;
  wire n49690;
  wire n49692;
  wire [16:0] n49693;
  wire [10:0] n49694;
  wire n49696;
  wire n49698;
  wire [16:0] n49699;
  wire [10:0] n49700;
  wire [10:0] n49701;
  wire n49702;
  wire n49703;
  wire n49705;
  wire n49708;
  wire [16:0] n49710;
  wire [10:0] n49711;
  wire [10:0] n49712;
  wire n49713;
  wire n49714;
  wire [15:0] n49715;
  wire [29:0] n49725;
  wire [101:0] n49726;
  wire [101:0] n49727;
  wire [101:0] n49728;
  wire [101:0] n49729;
  reg n49730;
  reg n49731;
  reg [15:0] n49732;
  reg [16:0] n49733;
  reg [10:0] n49734;
  reg [10:0] n49735;
  reg n49736;
  reg n49737;
  assign tick = n49730; //(module output)
  assign irp_timer = n49731; //(module output)
  assign debugout = n49567; //(module output)
  assign tx_savestate_bus = n49541; // (inout - port)
  assign esc_n49504_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n49729; // (inout - port)
  assign esc_n49515_o  = rx_gb_bus; // (inout - read)
  assign l_counter_reload = esc_il_counter_reload_dout;
  assign h_prescaler = esc_ih_prescaler_dout;
  assign h_count_up = esc_ih_count_up_dout;
  assign h_timer_irq_enable = esc_ih_timer_irq_enable_dout;
  assign h_timer_start_stop = esc_ih_timer_start_stop_dout;
  assign counter_readback = n49732;
  assign counter = n49733;
  assign prescalecounter = n49734;
  assign prescaleborder = n49735;
  assign timer_on = n49736;
  assign timer_on_next = n49737;
  assign savestate_timer_back = n49725; // (signal)
  eprocreg_gba_Barch_1_315f739a8c4fd04c9750dfff6e6a1f4977751fe0 isavestate_timer (
    .clk(clk100),
    .din(savestate_timer_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n49541),
    .dout(savestate_timer),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_42e393c11c752fde2f9b78b1cecf2f2afbcf419d il_counter_reload (
    .clk(clk100),
    .din(counter_readback),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49544),
    .dout(esc_il_counter_reload_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_5d14a03c96b3c745cbd04ed52804a5a017154b70 ih_prescaler (
    .clk(clk100),
    .din(h_prescaler),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49547),
    .dout(esc_ih_prescaler_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_e198fd870f06d93298dda69c19c5e989fb261615 ih_count_up (
    .clk(clk100),
    .din(h_count_up),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49550),
    .dout(esc_ih_count_up_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_2bed36d965156c7a58a510f9f429b403cf23830b ih_timer_irq_enable (
    .clk(clk100),
    .din(h_timer_irq_enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49553),
    .dout(esc_ih_timer_irq_enable_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_f3adc5d77508ee894eabf7b26e3bfae9b3cea937 ih_timer_start_stop (
    .clk(clk100),
    .din(h_timer_start_stop),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49556),
    .dout(esc_ih_timer_start_stop_dout ),
    .written(h_timer_start_stop_written),
    .bena());
  assign n49561 = {8'b00000000, h_timer_start_stop};
  assign n49562 = {n49561, h_timer_irq_enable};
  assign n49564 = {n49562, 3'b000};
  assign n49565 = {n49564, h_count_up};
  assign n49566 = {n49565, h_prescaler};
  assign n49567 = {n49566, counter_readback};
  assign n49571 = savestate_timer[0]; // extract
  assign n49572 = savestate_timer[1]; // extract
  assign n49573 = savestate_timer[18:2]; // extract
  assign n49574 = savestate_timer[29:19]; // extract
  assign n49575 = ~loading_savestate;
  assign n49576 = n49575 & h_timer_start_stop_written;
  assign n49578 = h_timer_start_stop == 1'b1;
  assign n49579 = ~timer_on;
  assign n49580 = n49579 & n49578;
  assign n49582 = {1'b0, l_counter_reload};
  assign n49583 = n49586 ? n49582 : counter;
  assign n49585 = n49587 ? 11'b00000000000 : prescalecounter;
  assign n49586 = n49580 & n49576;
  assign n49587 = n49580 & n49576;
  assign n49588 = n49703 ? h_timer_start_stop : timer_on_next;
  assign n49589 = {29'b0, h_prescaler};  // uext
  assign n49591 = n49589 == 31'b0000000000000000000000000000000;
  assign n49593 = n49589 == 31'b0000000000000000000000000000001;
  assign n49595 = n49589 == 31'b0000000000000000000000000000010;
  assign n49597 = n49589 == 31'b0000000000000000000000000000011;
  assign n49598 = {n49597, n49595, n49593, n49591};
  always @*
    case (n49598)
      4'b1000: n49603 = 11'b10000000000;
      4'b0100: n49603 = 11'b00100000000;
      4'b0010: n49603 = 11'b00001000000;
      4'b0001: n49603 = 11'b00000000001;
      default: n49603 = prescaleborder;
    endcase
  assign n49605 = $unsigned(new_cycles) >= $unsigned(8'b00000010);
  assign n49606 = n49605 & timer_on_next;
  assign n49608 = h_count_up == 1'b0;
  assign n49610 = n49608 | 1'b0;
  assign n49612 = h_prescaler == 2'b00;
  assign n49613 = {9'b0, new_cycles};  // uext
  assign n49614 = counter + n49613;
  assign n49616 = n49614 - 17'b00000000000000010;
  assign n49617 = {3'b0, new_cycles};  // uext
  assign n49618 = prescalecounter + n49617;
  assign n49620 = n49618 - 11'b00000000010;
  assign n49621 = n49627 ? n49616 : n49583;
  assign n49622 = n49612 ? n49585 : n49620;
  assign n49623 = n49612 & n49610;
  assign n49624 = n49628 ? n49622 : n49585;
  assign n49625 = n49623 & n49606;
  assign n49626 = n49610 & n49606;
  assign n49627 = n49625 & new_cycles_valid;
  assign n49628 = n49626 & new_cycles_valid;
  assign n49629 = n49702 ? timer_on_next : timer_on;
  assign n49630 = timer_on_next & timer_on;
  assign n49632 = h_count_up == 1'b1;
  assign n49633 = countup_in & n49632;
  assign n49635 = counter + 17'b00000000000000001;
  assign n49637 = h_count_up == 1'b0;
  assign n49639 = n49637 | 1'b0;
  assign n49640 = new_cycles_valid & n49639;
  assign n49642 = h_prescaler == 2'b00;
  assign n49643 = {9'b0, new_cycles};  // uext
  assign n49644 = counter + n49643;
  assign n49645 = {3'b0, new_cycles};  // uext
  assign n49646 = prescalecounter + n49645;
  assign n49647 = n49642 ? n49644 : n49621;
  assign n49648 = n49642 ? n49624 : n49646;
  assign n49650 = $unsigned(prescalecounter) >= $unsigned(prescaleborder);
  assign n49652 = prescalecounter - prescaleborder;
  assign n49654 = counter + 17'b00000000000000001;
  assign n49655 = counter[16]; // extract
  assign n49657 = counter - 17'b10000000000000000;
  assign n49658 = {1'b0, l_counter_reload};  // uext
  assign n49659 = n49657 + n49658;
  assign n49661 = h_timer_irq_enable == 1'b1;
  assign n49664 = n49661 ? 1'b1 : 1'b0;
  assign n49667 = n49655 ? 1'b1 : 1'b0;
  assign n49669 = n49655 ? n49664 : 1'b0;
  assign n49670 = n49655 ? n49659 : n49621;
  assign n49672 = n49650 ? 1'b0 : n49667;
  assign n49674 = n49650 ? 1'b0 : n49669;
  assign n49675 = n49650 ? n49654 : n49670;
  assign n49676 = n49650 ? n49652 : n49624;
  assign n49678 = n49640 ? 1'b0 : n49672;
  assign n49680 = n49640 ? 1'b0 : n49674;
  assign n49681 = n49640 ? n49647 : n49675;
  assign n49682 = n49640 ? n49648 : n49676;
  assign n49684 = n49633 ? 1'b0 : n49678;
  assign n49686 = n49633 ? 1'b0 : n49680;
  assign n49687 = n49633 ? n49635 : n49681;
  assign n49688 = n49633 ? n49624 : n49682;
  assign n49690 = n49630 ? n49684 : 1'b0;
  assign n49692 = n49630 ? n49686 : 1'b0;
  assign n49693 = n49630 ? n49687 : n49621;
  assign n49694 = n49630 ? n49688 : n49624;
  assign n49696 = gb_on ? n49690 : 1'b0;
  assign n49698 = gb_on ? n49692 : 1'b0;
  assign n49699 = gb_on ? n49693 : counter;
  assign n49700 = gb_on ? n49694 : prescalecounter;
  assign n49701 = gb_on ? n49603 : prescaleborder;
  assign n49702 = new_cycles_valid & gb_on;
  assign n49703 = n49576 & gb_on;
  assign n49705 = reset ? 1'b0 : n49696;
  assign n49708 = reset ? 1'b0 : n49698;
  assign n49710 = reset ? n49573 : n49699;
  assign n49711 = reset ? n49574 : n49700;
  assign n49712 = reset ? prescaleborder : n49701;
  assign n49713 = reset ? n49571 : n49629;
  assign n49714 = reset ? n49572 : n49588;
  assign n49715 = counter[15:0]; // extract
  assign n49725 = {prescalecounter, counter, timer_on_next, timer_on};
  assign n49726 = n49544 | n49547;
  assign n49727 = n49726 | n49550;
  assign n49728 = n49727 | n49553;
  assign n49729 = n49728 | n49556;
  always @(posedge clk100)
    n49730 <= n49705;
  initial
    n49730 = 1'b0;
  always @(posedge clk100)
    n49731 <= n49708;
  initial
    n49731 = 1'b0;
  always @(posedge clk100)
    n49732 <= n49715;
  initial
    n49732 = 16'b0000000000000000;
  always @(posedge clk100)
    n49733 <= n49710;
  initial
    n49733 = 17'b00000000000000000;
  always @(posedge clk100)
    n49734 <= n49711;
  initial
    n49734 = 11'b00000000000;
  always @(posedge clk100)
    n49735 <= n49712;
  initial
    n49735 = 11'b00000000001;
  always @(posedge clk100)
    n49736 <= n49713;
  initial
    n49736 = 1'b0;
  always @(posedge clk100)
    n49737 <= n49714;
  initial
    n49737 = 1'b0;
endmodule

module gba_timer_module_Barch_0_a173deadc89fdd711d161ceba0444879cb14263c
  (input  clk100,
   input  gb_on,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   input  countup_in,
   output tick,
   output irp_timer,
   output [31:0] debugout);
  wire [101:0] esc_n49275_o ;
  wire [31:0] n49276;
  wire [31:0] n49277;
  wire [27:0] n49278;
  wire n49279;
  wire n49280;
  wire n49281;
  wire [1:0] n49282;
  wire [3:0] n49283;
  wire n49284;
  wire [101:0] esc_n49286_o ;
  wire [31:0] n49287;
  wire [31:0] n49288;
  wire [27:0] n49289;
  wire n49290;
  wire n49291;
  wire n49292;
  wire [1:0] n49293;
  wire [3:0] n49294;
  wire n49295;
  wire [15:0] l_counter_reload;
  wire [1:0] h_prescaler;
  wire h_count_up;
  wire h_timer_irq_enable;
  wire h_timer_start_stop;
  wire h_timer_start_stop_written;
  wire [15:0] counter_readback;
  wire [16:0] counter;
  wire [10:0] prescalecounter;
  wire [10:0] prescaleborder;
  wire timer_on;
  wire timer_on_next;
  wire [29:0] savestate_timer;
  wire [29:0] savestate_timer_back;
  wire esc_isavestate_timer_written ;
  wire [3:0] esc_isavestate_timer_bena ;
  wire [101:0] n49312;
  wire [15:0] esc_il_counter_reload_dout ;
  wire esc_il_counter_reload_written ;
  wire [3:0] esc_il_counter_reload_bena ;
  wire [101:0] n49315;
  wire [1:0] esc_ih_prescaler_dout ;
  wire esc_ih_prescaler_written ;
  wire [3:0] esc_ih_prescaler_bena ;
  wire [101:0] n49318;
  wire esc_ih_count_up_dout ;
  wire esc_ih_count_up_written ;
  wire [3:0] esc_ih_count_up_bena ;
  wire [101:0] n49321;
  wire esc_ih_timer_irq_enable_dout ;
  wire esc_ih_timer_irq_enable_written ;
  wire [3:0] esc_ih_timer_irq_enable_bena ;
  wire [101:0] n49324;
  wire esc_ih_timer_start_stop_dout ;
  wire [3:0] esc_ih_timer_start_stop_bena ;
  wire [101:0] n49327;
  wire [8:0] n49332;
  wire [9:0] n49333;
  wire [12:0] n49335;
  wire [13:0] n49336;
  wire [15:0] n49337;
  wire [31:0] n49338;
  wire n49342;
  wire n49343;
  wire [16:0] n49344;
  wire [10:0] n49345;
  wire n49346;
  wire n49347;
  wire n49349;
  wire n49350;
  wire n49351;
  wire [16:0] n49353;
  wire [16:0] n49354;
  wire [10:0] n49356;
  wire n49357;
  wire n49358;
  wire n49359;
  wire [30:0] n49360;
  wire n49362;
  wire n49364;
  wire n49366;
  wire n49368;
  wire [3:0] n49369;
  reg [10:0] n49374;
  wire n49376;
  wire n49377;
  wire n49381;
  wire [16:0] n49382;
  wire [16:0] n49383;
  wire [16:0] n49385;
  wire [10:0] n49386;
  wire [10:0] n49387;
  wire [10:0] n49389;
  wire [16:0] n49390;
  wire [10:0] n49391;
  wire n49392;
  wire [10:0] n49393;
  wire n49394;
  wire n49395;
  wire n49396;
  wire n49397;
  wire n49399;
  wire n49400;
  wire [16:0] n49402;
  wire n49406;
  wire n49408;
  wire [16:0] n49409;
  wire [16:0] n49410;
  wire [10:0] n49411;
  wire [10:0] n49412;
  wire [16:0] n49413;
  wire [10:0] n49414;
  wire n49416;
  wire [10:0] n49418;
  wire [16:0] n49420;
  wire n49421;
  wire [16:0] n49423;
  wire [16:0] n49424;
  wire [16:0] n49425;
  wire n49427;
  wire n49430;
  wire n49433;
  wire n49435;
  wire [16:0] n49436;
  wire n49438;
  wire n49440;
  wire [16:0] n49441;
  wire [10:0] n49442;
  wire n49444;
  wire n49446;
  wire [16:0] n49447;
  wire [10:0] n49448;
  wire n49450;
  wire n49452;
  wire [16:0] n49453;
  wire [10:0] n49454;
  wire n49456;
  wire n49458;
  wire [16:0] n49459;
  wire [10:0] n49460;
  wire n49462;
  wire n49464;
  wire [16:0] n49465;
  wire [10:0] n49466;
  wire [10:0] n49467;
  wire n49468;
  wire n49469;
  wire n49471;
  wire n49474;
  wire [16:0] n49476;
  wire [10:0] n49477;
  wire [10:0] n49478;
  wire n49479;
  wire n49480;
  wire [15:0] n49481;
  wire [29:0] n49491;
  wire [101:0] n49492;
  wire [101:0] n49493;
  wire [101:0] n49494;
  wire [101:0] n49495;
  reg n49496;
  reg n49497;
  reg [15:0] n49498;
  reg [16:0] n49499;
  reg [10:0] n49500;
  reg [10:0] n49501;
  reg n49502;
  reg n49503;
  assign tick = n49496; //(module output)
  assign irp_timer = n49497; //(module output)
  assign debugout = n49338; //(module output)
  assign tx_savestate_bus = n49312; // (inout - port)
  assign esc_n49275_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n49495; // (inout - port)
  assign esc_n49286_o  = rx_gb_bus; // (inout - read)
  assign l_counter_reload = esc_il_counter_reload_dout;
  assign h_prescaler = esc_ih_prescaler_dout;
  assign h_count_up = esc_ih_count_up_dout;
  assign h_timer_irq_enable = esc_ih_timer_irq_enable_dout;
  assign h_timer_start_stop = esc_ih_timer_start_stop_dout;
  assign counter_readback = n49498;
  assign counter = n49499;
  assign prescalecounter = n49500;
  assign prescaleborder = n49501;
  assign timer_on = n49502;
  assign timer_on_next = n49503;
  assign savestate_timer_back = n49491; // (signal)
  eprocreg_gba_Barch_0_315f739a8c4fd04c9750dfff6e6a1f4977751fe0 isavestate_timer (
    .clk(clk100),
    .din(savestate_timer_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n49312),
    .dout(savestate_timer),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_0164490d576813fd99a97383db40563254df9e33 il_counter_reload (
    .clk(clk100),
    .din(counter_readback),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49315),
    .dout(esc_il_counter_reload_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_1d0ea2c353c50443fa3bfbf28ae0c9331952e8f9 ih_prescaler (
    .clk(clk100),
    .din(h_prescaler),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49318),
    .dout(esc_ih_prescaler_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_c14fb1793ec6f574dab9763c64fd9333be72d2e2 ih_count_up (
    .clk(clk100),
    .din(h_count_up),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49321),
    .dout(esc_ih_count_up_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_4abdaba19b6f2373fe383f5aca231c0740253379 ih_timer_irq_enable (
    .clk(clk100),
    .din(h_timer_irq_enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49324),
    .dout(esc_ih_timer_irq_enable_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_0dc7287a1f59f555ac7663613a9466dbffcd439d ih_timer_start_stop (
    .clk(clk100),
    .din(h_timer_start_stop),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n49327),
    .dout(esc_ih_timer_start_stop_dout ),
    .written(h_timer_start_stop_written),
    .bena());
  assign n49332 = {8'b00000000, h_timer_start_stop};
  assign n49333 = {n49332, h_timer_irq_enable};
  assign n49335 = {n49333, 3'b000};
  assign n49336 = {n49335, h_count_up};
  assign n49337 = {n49336, h_prescaler};
  assign n49338 = {n49337, counter_readback};
  assign n49342 = savestate_timer[0]; // extract
  assign n49343 = savestate_timer[1]; // extract
  assign n49344 = savestate_timer[18:2]; // extract
  assign n49345 = savestate_timer[29:19]; // extract
  assign n49346 = ~loading_savestate;
  assign n49347 = n49346 & h_timer_start_stop_written;
  assign n49349 = h_timer_start_stop == 1'b1;
  assign n49350 = ~timer_on;
  assign n49351 = n49350 & n49349;
  assign n49353 = {1'b0, l_counter_reload};
  assign n49354 = n49357 ? n49353 : counter;
  assign n49356 = n49358 ? 11'b00000000000 : prescalecounter;
  assign n49357 = n49351 & n49347;
  assign n49358 = n49351 & n49347;
  assign n49359 = n49469 ? h_timer_start_stop : timer_on_next;
  assign n49360 = {29'b0, h_prescaler};  // uext
  assign n49362 = n49360 == 31'b0000000000000000000000000000000;
  assign n49364 = n49360 == 31'b0000000000000000000000000000001;
  assign n49366 = n49360 == 31'b0000000000000000000000000000010;
  assign n49368 = n49360 == 31'b0000000000000000000000000000011;
  assign n49369 = {n49368, n49366, n49364, n49362};
  always @*
    case (n49369)
      4'b1000: n49374 = 11'b10000000000;
      4'b0100: n49374 = 11'b00100000000;
      4'b0010: n49374 = 11'b00001000000;
      4'b0001: n49374 = 11'b00000000001;
      default: n49374 = prescaleborder;
    endcase
  assign n49376 = $unsigned(new_cycles) >= $unsigned(8'b00000010);
  assign n49377 = n49376 & timer_on_next;
  assign n49381 = h_prescaler == 2'b00;
  assign n49382 = {9'b0, new_cycles};  // uext
  assign n49383 = counter + n49382;
  assign n49385 = n49383 - 17'b00000000000000010;
  assign n49386 = {3'b0, new_cycles};  // uext
  assign n49387 = prescalecounter + n49386;
  assign n49389 = n49387 - 11'b00000000010;
  assign n49390 = n49394 ? n49385 : n49354;
  assign n49391 = n49381 ? n49356 : n49389;
  assign n49392 = n49381 & n49377;
  assign n49393 = n49395 ? n49391 : n49356;
  assign n49394 = n49392 & new_cycles_valid;
  assign n49395 = n49377 & new_cycles_valid;
  assign n49396 = n49468 ? timer_on_next : timer_on;
  assign n49397 = timer_on_next & timer_on;
  assign n49399 = h_count_up == 1'b1;
  assign n49400 = countup_in & n49399;
  assign n49402 = counter + 17'b00000000000000001;
  assign n49406 = new_cycles_valid & 1'b1;
  assign n49408 = h_prescaler == 2'b00;
  assign n49409 = {9'b0, new_cycles};  // uext
  assign n49410 = counter + n49409;
  assign n49411 = {3'b0, new_cycles};  // uext
  assign n49412 = prescalecounter + n49411;
  assign n49413 = n49408 ? n49410 : n49390;
  assign n49414 = n49408 ? n49393 : n49412;
  assign n49416 = $unsigned(prescalecounter) >= $unsigned(prescaleborder);
  assign n49418 = prescalecounter - prescaleborder;
  assign n49420 = counter + 17'b00000000000000001;
  assign n49421 = counter[16]; // extract
  assign n49423 = counter - 17'b10000000000000000;
  assign n49424 = {1'b0, l_counter_reload};  // uext
  assign n49425 = n49423 + n49424;
  assign n49427 = h_timer_irq_enable == 1'b1;
  assign n49430 = n49427 ? 1'b1 : 1'b0;
  assign n49433 = n49421 ? 1'b1 : 1'b0;
  assign n49435 = n49421 ? n49430 : 1'b0;
  assign n49436 = n49421 ? n49425 : n49390;
  assign n49438 = n49416 ? 1'b0 : n49433;
  assign n49440 = n49416 ? 1'b0 : n49435;
  assign n49441 = n49416 ? n49420 : n49436;
  assign n49442 = n49416 ? n49418 : n49393;
  assign n49444 = n49406 ? 1'b0 : n49438;
  assign n49446 = n49406 ? 1'b0 : n49440;
  assign n49447 = n49406 ? n49413 : n49441;
  assign n49448 = n49406 ? n49414 : n49442;
  assign n49450 = n49400 ? 1'b0 : n49444;
  assign n49452 = n49400 ? 1'b0 : n49446;
  assign n49453 = n49400 ? n49402 : n49447;
  assign n49454 = n49400 ? n49393 : n49448;
  assign n49456 = n49397 ? n49450 : 1'b0;
  assign n49458 = n49397 ? n49452 : 1'b0;
  assign n49459 = n49397 ? n49453 : n49390;
  assign n49460 = n49397 ? n49454 : n49393;
  assign n49462 = gb_on ? n49456 : 1'b0;
  assign n49464 = gb_on ? n49458 : 1'b0;
  assign n49465 = gb_on ? n49459 : counter;
  assign n49466 = gb_on ? n49460 : prescalecounter;
  assign n49467 = gb_on ? n49374 : prescaleborder;
  assign n49468 = new_cycles_valid & gb_on;
  assign n49469 = n49347 & gb_on;
  assign n49471 = reset ? 1'b0 : n49462;
  assign n49474 = reset ? 1'b0 : n49464;
  assign n49476 = reset ? n49344 : n49465;
  assign n49477 = reset ? n49345 : n49466;
  assign n49478 = reset ? prescaleborder : n49467;
  assign n49479 = reset ? n49342 : n49396;
  assign n49480 = reset ? n49343 : n49359;
  assign n49481 = counter[15:0]; // extract
  assign n49491 = {prescalecounter, counter, timer_on_next, timer_on};
  assign n49492 = n49315 | n49318;
  assign n49493 = n49492 | n49321;
  assign n49494 = n49493 | n49324;
  assign n49495 = n49494 | n49327;
  always @(posedge clk100)
    n49496 <= n49471;
  initial
    n49496 = 1'b0;
  always @(posedge clk100)
    n49497 <= n49474;
  initial
    n49497 = 1'b0;
  always @(posedge clk100)
    n49498 <= n49481;
  initial
    n49498 = 16'b0000000000000000;
  always @(posedge clk100)
    n49499 <= n49476;
  initial
    n49499 = 17'b00000000000000000;
  always @(posedge clk100)
    n49500 <= n49477;
  initial
    n49500 = 11'b00000000000;
  always @(posedge clk100)
    n49501 <= n49478;
  initial
    n49501 = 11'b00000000001;
  always @(posedge clk100)
    n49502 <= n49479;
  initial
    n49502 = 1'b0;
  always @(posedge clk100)
    n49503 <= n49480;
  initial
    n49503 = 1'b0;
endmodule
