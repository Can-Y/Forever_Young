`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_sound_dma_Barch_362a08ed7ffdab0a1e872b4c1d34d8c648b0c229
  (input  clk100,
   input  reset,
   input  loading_savestate,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  settings_new,
   input  enable_right,
   input  enable_left,
   input  timer_select,
   input  reset_fifo,
   input  volume_high,
   input  timer0_tick,
   input  timer1_tick,
   output dma_req,
   output [15:0] sound_out_left,
   output [15:0] sound_out_right,
   output sound_on,
   output new_sample_out,
   output [31:0] debug_fifocount);
  wire [101:0] esc_n38916_o ;
  wire [31:0] n38917;
  wire [31:0] n38918;
  wire [27:0] n38919;
  wire n38920;
  wire n38921;
  wire n38922;
  wire [1:0] n38923;
  wire [3:0] n38924;
  wire n38925;
  wire [101:0] esc_n38927_o ;
  wire [31:0] n38928;
  wire [31:0] n38929;
  wire [27:0] n38930;
  wire n38931;
  wire n38932;
  wire n38933;
  wire [1:0] n38934;
  wire [3:0] n38935;
  wire n38936;
  wire [31:0] fifo_register;
  wire fifo_register_written;
  wire [3:0] fifo_write_enables;
  wire any_on;
  wire new_sample_request;
  wire fifo_valid;
  wire [2:0] fifo_cnt;
  wire fifo_reset;
  wire [31:0] fifo_din;
  wire fifo_wr;
  wire fifo_full;
  wire [31:0] fifo_dout;
  wire fifo_rd;
  wire fifo_empty;
  wire [1:0] afterfifo_cnt;
  wire [31:0] afterfifo_data;
  wire [7:0] sound_raw;
  wire [15:0] sound_out;
  wire [4:0] savestate_dmasound;
  wire [4:0] savestate_dmasound_back;
  wire loading_fifo;
  wire [31:0] esc_ififo_register_dout ;
  wire [3:0] esc_ififo_register_bena ;
  wire [101:0] n38961;
  localparam [31:0] n38963 = 32'b00000000000000000000000000000000;
  wire n38966;
  wire [31:0] n38967;
  wire [15:0] n38968;
  wire [15:0] n38970;
  wire esc_isyncfifo_nearfull ;
  wire esc_isavestate_dmasound_written ;
  wire [3:0] esc_isavestate_dmasound_bena ;
  wire [101:0] n38975;
  wire [1:0] n38983;
  wire [31:0] n38985;
  wire [2:0] n38986;
  wire [30:0] n38987;
  wire [31:0] n38988;
  wire n38989;
  wire [31:0] n38990;
  wire [31:0] n38992;
  wire [2:0] n38993;
  wire [2:0] n38994;
  wire [31:0] n38996;
  wire n38999;
  wire n39001;
  wire n39002;
  wire n39003;
  wire n39004;
  wire [7:0] n39005;
  wire n39007;
  wire [7:0] n39008;
  wire n39010;
  wire [7:0] n39011;
  wire n39013;
  wire [7:0] n39014;
  wire n39016;
  wire [3:0] n39017;
  reg [7:0] n39018;
  wire [7:0] n39019;
  wire [15:0] n39020;
  wire [15:0] n39022;
  wire [15:0] n39023;
  wire [15:0] n39025;
  wire [15:0] n39026;
  wire [31:0] n39027;
  wire [3:0] n39028;
  wire n39029;
  wire n39030;
  wire n39031;
  wire [2:0] n39033;
  wire n39036;
  wire [1:0] n39038;
  wire n39039;
  wire n39040;
  wire n39041;
  wire n39042;
  wire n39043;
  wire n39045;
  wire n39046;
  wire n39047;
  wire n39048;
  wire [31:0] n39049;
  wire n39051;
  wire n39052;
  wire [31:0] n39053;
  wire [31:0] n39055;
  wire [2:0] n39056;
  wire [2:0] n39057;
  wire n39060;
  wire n39061;
  wire [7:0] n39062;
  wire [7:0] n39063;
  wire [7:0] n39064;
  wire n39065;
  wire [7:0] n39066;
  wire [7:0] n39067;
  wire [7:0] n39068;
  wire n39069;
  wire [7:0] n39070;
  wire [7:0] n39071;
  wire [7:0] n39072;
  wire n39073;
  wire [7:0] n39074;
  wire [7:0] n39075;
  wire [7:0] n39076;
  wire [31:0] n39077;
  wire n39079;
  wire n39082;
  wire [31:0] n39083;
  wire n39085;
  wire [31:0] n39086;
  wire [31:0] n39088;
  wire [1:0] n39089;
  wire n39090;
  wire [31:0] n39091;
  wire n39093;
  wire [31:0] n39094;
  wire [31:0] n39096;
  wire [2:0] n39097;
  wire [2:0] n39098;
  wire n39101;
  wire n39102;
  wire n39104;
  wire [1:0] n39106;
  wire [2:0] n39107;
  wire n39109;
  wire [1:0] n39110;
  wire n39112;
  wire n39114;
  wire [2:0] n39115;
  wire n39117;
  wire [1:0] n39118;
  wire n39120;
  wire n39121;
  wire [2:0] n39122;
  wire [31:0] n39123;
  wire [31:0] n39124;
  wire n39126;
  wire n39128;
  wire [1:0] n39129;
  wire n39131;
  wire [3:0] n39132;
  wire n39133;
  wire n39134;
  wire [2:0] n39135;
  wire n39137;
  wire [31:0] n39138;
  wire n39139;
  wire n39141;
  wire [1:0] n39142;
  wire [31:0] n39143;
  wire [7:0] n39144;
  wire [15:0] n39145;
  wire n39146;
  wire n39148;
  wire [3:0] n39150;
  wire n39151;
  wire n39152;
  wire [2:0] n39154;
  wire n39156;
  wire [31:0] n39158;
  wire n39160;
  wire n39163;
  wire [1:0] n39165;
  wire [31:0] n39167;
  wire [7:0] n39169;
  wire [15:0] n39171;
  wire n39173;
  wire [4:0] n39189;
  reg n39190;
  reg [3:0] n39191;
  reg n39192;
  reg n39193;
  reg [2:0] n39194;
  reg n39195;
  reg [31:0] n39196;
  reg n39197;
  reg n39198;
  reg [1:0] n39199;
  reg [31:0] n39200;
  reg [7:0] n39201;
  reg [15:0] n39202;
  reg n39203;
  assign dma_req = n39190; //(module output)
  assign sound_out_left = n38968; //(module output)
  assign sound_out_right = n38970; //(module output)
  assign sound_on = any_on; //(module output)
  assign new_sample_out = new_sample_request; //(module output)
  assign debug_fifocount = n38967; //(module output)
  assign tx_savestate_bus = n38975; // (inout - port)
  assign esc_n38916_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n38961; // (inout - port)
  assign esc_n38927_o  = rx_gb_bus; // (inout - read)
  assign fifo_register = esc_ififo_register_dout;
  assign fifo_write_enables = n39191;
  assign any_on = n38966; // (signal)
  assign new_sample_request = n39192;
  assign fifo_valid = n39193;
  assign fifo_cnt = n39194;
  assign fifo_reset = n39195;
  assign fifo_din = n39196;
  assign fifo_wr = n39197;
  assign fifo_rd = n39198;
  assign afterfifo_cnt = n39199;
  assign afterfifo_data = n39200;
  assign sound_raw = n39201;
  assign sound_out = n39202;
  assign savestate_dmasound_back = n39189; // (signal)
  assign loading_fifo = n39203;
  eprocreg_gba_Barch_0_0c5157890f70736ea2c020f5a0764bdd34073d97 ififo_register (
    .clk(clk100),
    .din(32'b00000000000000000000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38961),
    .dout(esc_ififo_register_dout ),
    .written(fifo_register_written),
    .bena());
  assign n38966 = enable_left | enable_right;
  assign n38967 = {29'b0, fifo_cnt};  // uext
  assign n38968 = enable_left ? sound_out : 16'b0000000000000000;
  assign n38970 = enable_right ? sound_out : 16'b0000000000000000;
  syncfifo_Barch_Lmem_8_32_0 isyncfifo (
    .clk(clk100),
    .reset(fifo_reset),
    .din(fifo_din),
    .wr(fifo_wr),
    .rd(fifo_rd),
    .full(fifo_full),
    .nearfull(),
    .dout(fifo_dout),
    .empty(fifo_empty));
  eprocreg_gba_Barch_0_d97e152b9da7b037b2856e84c862434e6a661093 isavestate_dmasound (
    .clk(clk100),
    .din(savestate_dmasound_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n38975),
    .dout(savestate_dmasound),
    .written(),
    .bena());
  assign n38983 = savestate_dmasound[4:3]; // extract
  assign n38985 = {29'b0, fifo_cnt};  // uext
  assign n38986 = savestate_dmasound[2:0]; // extract
  assign n38987 = {28'b0, n38986};  // uext
  assign n38988 = {1'b0, n38987};  // uext
  assign n38989 = $signed(n38985) < $signed(n38988);
  assign n38990 = {29'b0, fifo_cnt};  // uext
  assign n38992 = n38990 + 32'b00000000000000000000000000000001;
  assign n38993 = n38992[2:0];  // trunc
  assign n38994 = n38989 ? n38993 : fifo_cnt;
  assign n38996 = n38989 ? 32'b00000000000000000000000000000000 : fifo_din;
  assign n38999 = n38989 ? 1'b1 : 1'b0;
  assign n39001 = n38989 ? loading_fifo : 1'b0;
  assign n39002 = ~fifo_rd;
  assign n39003 = ~fifo_valid;
  assign n39004 = n39003 & n39002;
  assign n39005 = afterfifo_data[7:0]; // extract
  assign n39007 = afterfifo_cnt == 2'b00;
  assign n39008 = afterfifo_data[15:8]; // extract
  assign n39010 = afterfifo_cnt == 2'b01;
  assign n39011 = afterfifo_data[23:16]; // extract
  assign n39013 = afterfifo_cnt == 2'b10;
  assign n39014 = afterfifo_data[31:24]; // extract
  assign n39016 = afterfifo_cnt == 2'b11;
  assign n39017 = {n39016, n39013, n39010, n39007};
  always @*
    case (n39017)
      4'b1000: n39018 = n39014;
      4'b0100: n39018 = n39011;
      4'b0010: n39018 = n39008;
      4'b0001: n39018 = n39005;
      default: n39018 = sound_raw;
    endcase
  assign n39019 = n39004 ? n39018 : sound_raw;
  assign n39020 = {{8{sound_raw[7]}}, sound_raw}; // sext
  assign n39022 = $signed(n39020) * $signed(16'b0000000000000100); // smul
  assign n39023 = {{8{sound_raw[7]}}, sound_raw}; // sext
  assign n39025 = $signed(n39023) * $signed(16'b0000000000000010); // smul
  assign n39026 = volume_high ? n39022 : n39025;
  assign n39027 = fifo_valid ? fifo_dout : afterfifo_data;
  assign n39028 = esc_n38927_o [100:97]; // extract
  assign n39029 = reset_fifo & settings_new;
  assign n39030 = ~loading_savestate;
  assign n39031 = n39030 & n39029;
  assign n39033 = n39031 ? 3'b000 : fifo_cnt;
  assign n39036 = n39031 ? 1'b1 : 1'b0;
  assign n39038 = n39031 ? 2'b00 : afterfifo_cnt;
  assign n39039 = ~timer_select;
  assign n39040 = n39039 & timer0_tick;
  assign n39041 = timer_select & timer1_tick;
  assign n39042 = n39040 | n39041;
  assign n39043 = n39042 & any_on;
  assign n39045 = n39043 ? 1'b1 : new_sample_request;
  assign n39046 = ~loading_savestate;
  assign n39047 = n39046 & fifo_register_written;
  assign n39048 = ~fifo_full;
  assign n39049 = {29'b0, fifo_cnt};  // uext
  assign n39051 = $signed(n39049) < $signed(32'b00000000000000000000000000000111);
  assign n39052 = n39051 & n39048;
  assign n39053 = {29'b0, fifo_cnt};  // uext
  assign n39055 = n39053 + 32'b00000000000000000000000000000001;
  assign n39056 = n39055[2:0];  // trunc
  assign n39057 = n39052 ? n39056 : n39033;
  assign n39060 = n39052 ? 1'b1 : 1'b0;
  assign n39061 = fifo_write_enables[0]; // extract
  assign n39062 = fifo_register[7:0]; // extract
  assign n39063 = fifo_din[7:0]; // extract
  assign n39064 = n39061 ? n39062 : n39063;
  assign n39065 = fifo_write_enables[1]; // extract
  assign n39066 = fifo_register[15:8]; // extract
  assign n39067 = fifo_din[15:8]; // extract
  assign n39068 = n39065 ? n39066 : n39067;
  assign n39069 = fifo_write_enables[2]; // extract
  assign n39070 = fifo_register[23:16]; // extract
  assign n39071 = fifo_din[23:16]; // extract
  assign n39072 = n39069 ? n39070 : n39071;
  assign n39073 = fifo_write_enables[3]; // extract
  assign n39074 = fifo_register[31:24]; // extract
  assign n39075 = fifo_din[31:24]; // extract
  assign n39076 = n39073 ? n39074 : n39075;
  assign n39077 = {29'b0, fifo_cnt};  // uext
  assign n39079 = $signed(n39077) <= $signed(32'b00000000000000000000000000000011);
  assign n39082 = n39079 ? 1'b1 : 1'b0;
  assign n39083 = {30'b0, afterfifo_cnt};  // uext
  assign n39085 = $signed(n39083) < $signed(32'b00000000000000000000000000000011);
  assign n39086 = {30'b0, afterfifo_cnt};  // uext
  assign n39088 = n39086 + 32'b00000000000000000000000000000001;
  assign n39089 = n39088[1:0];  // trunc
  assign n39090 = ~fifo_empty;
  assign n39091 = {29'b0, fifo_cnt};  // uext
  assign n39093 = $signed(n39091) > $signed(32'b00000000000000000000000000000000);
  assign n39094 = {29'b0, fifo_cnt};  // uext
  assign n39096 = n39094 - 32'b00000000000000000000000000000001;
  assign n39097 = n39096[2:0];  // trunc
  assign n39098 = n39102 ? n39097 : n39033;
  assign n39101 = n39093 ? 1'b1 : 1'b0;
  assign n39102 = n39093 & n39090;
  assign n39104 = n39090 ? n39101 : 1'b0;
  assign n39106 = n39090 ? 2'b00 : n39038;
  assign n39107 = n39085 ? n39033 : n39098;
  assign n39109 = n39085 ? 1'b0 : n39104;
  assign n39110 = n39085 ? n39089 : n39106;
  assign n39112 = new_sample_request ? n39082 : 1'b0;
  assign n39114 = new_sample_request ? 1'b0 : n39045;
  assign n39115 = new_sample_request ? n39107 : n39033;
  assign n39117 = new_sample_request ? n39109 : 1'b0;
  assign n39118 = new_sample_request ? n39110 : n39038;
  assign n39120 = n39047 ? 1'b0 : n39112;
  assign n39121 = n39047 ? n39045 : n39114;
  assign n39122 = n39047 ? n39057 : n39115;
  assign n39123 = {n39076, n39072, n39068, n39064};
  assign n39124 = n39047 ? n39123 : fifo_din;
  assign n39126 = n39047 ? n39060 : 1'b0;
  assign n39128 = n39047 ? 1'b0 : n39117;
  assign n39129 = n39047 ? n39038 : n39118;
  assign n39131 = loading_fifo ? 1'b0 : n39120;
  assign n39132 = loading_fifo ? fifo_write_enables : n39028;
  assign n39133 = loading_fifo ? new_sample_request : n39121;
  assign n39134 = loading_fifo ? fifo_valid : fifo_rd;
  assign n39135 = loading_fifo ? n38994 : n39122;
  assign n39137 = loading_fifo ? 1'b0 : n39036;
  assign n39138 = loading_fifo ? n38996 : n39124;
  assign n39139 = loading_fifo ? n38999 : n39126;
  assign n39141 = loading_fifo ? 1'b0 : n39128;
  assign n39142 = loading_fifo ? afterfifo_cnt : n39129;
  assign n39143 = loading_fifo ? afterfifo_data : n39027;
  assign n39144 = loading_fifo ? sound_raw : n39019;
  assign n39145 = loading_fifo ? sound_out : n39026;
  assign n39146 = loading_fifo ? n39001 : loading_fifo;
  assign n39148 = reset ? 1'b0 : n39131;
  assign n39150 = reset ? fifo_write_enables : n39132;
  assign n39151 = reset ? new_sample_request : n39133;
  assign n39152 = reset ? fifo_valid : n39134;
  assign n39154 = reset ? 3'b000 : n39135;
  assign n39156 = reset ? 1'b1 : n39137;
  assign n39158 = reset ? fifo_din : n39138;
  assign n39160 = reset ? 1'b0 : n39139;
  assign n39163 = reset ? 1'b0 : n39141;
  assign n39165 = reset ? n38983 : n39142;
  assign n39167 = reset ? 32'b00000000000000000000000000000000 : n39143;
  assign n39169 = reset ? 8'b00000000 : n39144;
  assign n39171 = reset ? 16'b0000000000000000 : n39145;
  assign n39173 = reset ? 1'b1 : n39146;
  assign n39189 = {afterfifo_cnt, fifo_cnt};
  always @(posedge clk100)
    n39190 <= n39148;
  initial
    n39190 = 1'b0;
  always @(posedge clk100)
    n39191 <= n39150;
  initial
    n39191 = 4'b0000;
  always @(posedge clk100)
    n39192 <= n39151;
  initial
    n39192 = 1'b0;
  always @(posedge clk100)
    n39193 <= n39152;
  initial
    n39193 = 1'b0;
  always @(posedge clk100)
    n39194 <= n39154;
  initial
    n39194 = 3'b000;
  always @(posedge clk100)
    n39195 <= n39156;
  initial
    n39195 = 1'b0;
  always @(posedge clk100)
    n39196 <= n39158;
  initial
    n39196 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n39197 <= n39160;
  initial
    n39197 = 1'b0;
  always @(posedge clk100)
    n39198 <= n39163;
  initial
    n39198 = 1'b0;
  always @(posedge clk100)
    n39199 <= n39165;
  initial
    n39199 = 2'b00;
  always @(posedge clk100)
    n39200 <= n39167;
  initial
    n39200 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n39201 <= n39169;
  initial
    n39201 = 8'b00000000;
  always @(posedge clk100)
    n39202 <= n39171;
  initial
    n39202 = 16'b0000000000000000;
  always @(posedge clk100)
    n39203 <= n39173;
  initial
    n39203 = 1'b0;
endmodule

module gba_sound_dma_Barch_d6854d04d565c92b9c54b909804c22419a7fbb35
  (input  clk100,
   input  reset,
   input  loading_savestate,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  settings_new,
   input  enable_right,
   input  enable_left,
   input  timer_select,
   input  reset_fifo,
   input  volume_high,
   input  timer0_tick,
   input  timer1_tick,
   output dma_req,
   output [15:0] sound_out_left,
   output [15:0] sound_out_right,
   output sound_on,
   output new_sample_out,
   output [31:0] debug_fifocount);
  wire [101:0] esc_n38628_o ;
  wire [31:0] n38629;
  wire [31:0] n38630;
  wire [27:0] n38631;
  wire n38632;
  wire n38633;
  wire n38634;
  wire [1:0] n38635;
  wire [3:0] n38636;
  wire n38637;
  wire [101:0] esc_n38639_o ;
  wire [31:0] n38640;
  wire [31:0] n38641;
  wire [27:0] n38642;
  wire n38643;
  wire n38644;
  wire n38645;
  wire [1:0] n38646;
  wire [3:0] n38647;
  wire n38648;
  wire [31:0] fifo_register;
  wire fifo_register_written;
  wire [3:0] fifo_write_enables;
  wire any_on;
  wire new_sample_request;
  wire fifo_valid;
  wire [2:0] fifo_cnt;
  wire fifo_reset;
  wire [31:0] fifo_din;
  wire fifo_wr;
  wire fifo_full;
  wire [31:0] fifo_dout;
  wire fifo_rd;
  wire fifo_empty;
  wire [1:0] afterfifo_cnt;
  wire [31:0] afterfifo_data;
  wire [7:0] sound_raw;
  wire [15:0] sound_out;
  wire [4:0] savestate_dmasound;
  wire [4:0] savestate_dmasound_back;
  wire loading_fifo;
  wire [31:0] esc_ififo_register_dout ;
  wire [3:0] esc_ififo_register_bena ;
  wire [101:0] n38673;
  localparam [31:0] n38675 = 32'b00000000000000000000000000000000;
  wire n38678;
  wire [31:0] n38679;
  wire [15:0] n38680;
  wire [15:0] n38682;
  wire esc_isyncfifo_nearfull ;
  wire esc_isavestate_dmasound_written ;
  wire [3:0] esc_isavestate_dmasound_bena ;
  wire [101:0] n38687;
  wire [1:0] n38695;
  wire [31:0] n38697;
  wire [2:0] n38698;
  wire [30:0] n38699;
  wire [31:0] n38700;
  wire n38701;
  wire [31:0] n38702;
  wire [31:0] n38704;
  wire [2:0] n38705;
  wire [2:0] n38706;
  wire [31:0] n38708;
  wire n38711;
  wire n38713;
  wire n38714;
  wire n38715;
  wire n38716;
  wire [7:0] n38717;
  wire n38719;
  wire [7:0] n38720;
  wire n38722;
  wire [7:0] n38723;
  wire n38725;
  wire [7:0] n38726;
  wire n38728;
  wire [3:0] n38729;
  reg [7:0] n38730;
  wire [7:0] n38731;
  wire [15:0] n38732;
  wire [15:0] n38734;
  wire [15:0] n38735;
  wire [15:0] n38737;
  wire [15:0] n38738;
  wire [31:0] n38739;
  wire [3:0] n38740;
  wire n38741;
  wire n38742;
  wire n38743;
  wire [2:0] n38745;
  wire n38748;
  wire [1:0] n38750;
  wire n38751;
  wire n38752;
  wire n38753;
  wire n38754;
  wire n38755;
  wire n38757;
  wire n38758;
  wire n38759;
  wire n38760;
  wire [31:0] n38761;
  wire n38763;
  wire n38764;
  wire [31:0] n38765;
  wire [31:0] n38767;
  wire [2:0] n38768;
  wire [2:0] n38769;
  wire n38772;
  wire n38773;
  wire [7:0] n38774;
  wire [7:0] n38775;
  wire [7:0] n38776;
  wire n38777;
  wire [7:0] n38778;
  wire [7:0] n38779;
  wire [7:0] n38780;
  wire n38781;
  wire [7:0] n38782;
  wire [7:0] n38783;
  wire [7:0] n38784;
  wire n38785;
  wire [7:0] n38786;
  wire [7:0] n38787;
  wire [7:0] n38788;
  wire [31:0] n38789;
  wire n38791;
  wire n38794;
  wire [31:0] n38795;
  wire n38797;
  wire [31:0] n38798;
  wire [31:0] n38800;
  wire [1:0] n38801;
  wire n38802;
  wire [31:0] n38803;
  wire n38805;
  wire [31:0] n38806;
  wire [31:0] n38808;
  wire [2:0] n38809;
  wire [2:0] n38810;
  wire n38813;
  wire n38814;
  wire n38816;
  wire [1:0] n38818;
  wire [2:0] n38819;
  wire n38821;
  wire [1:0] n38822;
  wire n38824;
  wire n38826;
  wire [2:0] n38827;
  wire n38829;
  wire [1:0] n38830;
  wire n38832;
  wire n38833;
  wire [2:0] n38834;
  wire [31:0] n38835;
  wire [31:0] n38836;
  wire n38838;
  wire n38840;
  wire [1:0] n38841;
  wire n38843;
  wire [3:0] n38844;
  wire n38845;
  wire n38846;
  wire [2:0] n38847;
  wire n38849;
  wire [31:0] n38850;
  wire n38851;
  wire n38853;
  wire [1:0] n38854;
  wire [31:0] n38855;
  wire [7:0] n38856;
  wire [15:0] n38857;
  wire n38858;
  wire n38860;
  wire [3:0] n38862;
  wire n38863;
  wire n38864;
  wire [2:0] n38866;
  wire n38868;
  wire [31:0] n38870;
  wire n38872;
  wire n38875;
  wire [1:0] n38877;
  wire [31:0] n38879;
  wire [7:0] n38881;
  wire [15:0] n38883;
  wire n38885;
  wire [4:0] n38901;
  reg n38902;
  reg [3:0] n38903;
  reg n38904;
  reg n38905;
  reg [2:0] n38906;
  reg n38907;
  reg [31:0] n38908;
  reg n38909;
  reg n38910;
  reg [1:0] n38911;
  reg [31:0] n38912;
  reg [7:0] n38913;
  reg [15:0] n38914;
  reg n38915;
  assign dma_req = n38902; //(module output)
  assign sound_out_left = n38680; //(module output)
  assign sound_out_right = n38682; //(module output)
  assign sound_on = any_on; //(module output)
  assign new_sample_out = new_sample_request; //(module output)
  assign debug_fifocount = n38679; //(module output)
  assign tx_savestate_bus = n38687; // (inout - port)
  assign esc_n38628_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n38673; // (inout - port)
  assign esc_n38639_o  = rx_gb_bus; // (inout - read)
  assign fifo_register = esc_ififo_register_dout;
  assign fifo_write_enables = n38903;
  assign any_on = n38678; // (signal)
  assign new_sample_request = n38904;
  assign fifo_valid = n38905;
  assign fifo_cnt = n38906;
  assign fifo_reset = n38907;
  assign fifo_din = n38908;
  assign fifo_wr = n38909;
  assign fifo_rd = n38910;
  assign afterfifo_cnt = n38911;
  assign afterfifo_data = n38912;
  assign sound_raw = n38913;
  assign sound_out = n38914;
  assign savestate_dmasound_back = n38901; // (signal)
  assign loading_fifo = n38915;
  eprocreg_gba_Barch_0_83c00d59e9e5b8f6d6d12a7eb37a403a19b244ae ififo_register (
    .clk(clk100),
    .din(32'b00000000000000000000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n38673),
    .dout(esc_ififo_register_dout ),
    .written(fifo_register_written),
    .bena());
  assign n38678 = enable_left | enable_right;
  assign n38679 = {29'b0, fifo_cnt};  // uext
  assign n38680 = enable_left ? sound_out : 16'b0000000000000000;
  assign n38682 = enable_right ? sound_out : 16'b0000000000000000;
  syncfifo_Barch_Lmem_8_32_0 isyncfifo (
    .clk(clk100),
    .reset(fifo_reset),
    .din(fifo_din),
    .wr(fifo_wr),
    .rd(fifo_rd),
    .full(fifo_full),
    .nearfull(),
    .dout(fifo_dout),
    .empty(fifo_empty));
  eprocreg_gba_Barch_0_9f05dbb8f5618a4ae4149b1a674e47fc2b61c9be isavestate_dmasound (
    .clk(clk100),
    .din(savestate_dmasound_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n38687),
    .dout(savestate_dmasound),
    .written(),
    .bena());
  assign n38695 = savestate_dmasound[4:3]; // extract
  assign n38697 = {29'b0, fifo_cnt};  // uext
  assign n38698 = savestate_dmasound[2:0]; // extract
  assign n38699 = {28'b0, n38698};  // uext
  assign n38700 = {1'b0, n38699};  // uext
  assign n38701 = $signed(n38697) < $signed(n38700);
  assign n38702 = {29'b0, fifo_cnt};  // uext
  assign n38704 = n38702 + 32'b00000000000000000000000000000001;
  assign n38705 = n38704[2:0];  // trunc
  assign n38706 = n38701 ? n38705 : fifo_cnt;
  assign n38708 = n38701 ? 32'b00000000000000000000000000000000 : fifo_din;
  assign n38711 = n38701 ? 1'b1 : 1'b0;
  assign n38713 = n38701 ? loading_fifo : 1'b0;
  assign n38714 = ~fifo_rd;
  assign n38715 = ~fifo_valid;
  assign n38716 = n38715 & n38714;
  assign n38717 = afterfifo_data[7:0]; // extract
  assign n38719 = afterfifo_cnt == 2'b00;
  assign n38720 = afterfifo_data[15:8]; // extract
  assign n38722 = afterfifo_cnt == 2'b01;
  assign n38723 = afterfifo_data[23:16]; // extract
  assign n38725 = afterfifo_cnt == 2'b10;
  assign n38726 = afterfifo_data[31:24]; // extract
  assign n38728 = afterfifo_cnt == 2'b11;
  assign n38729 = {n38728, n38725, n38722, n38719};
  always @*
    case (n38729)
      4'b1000: n38730 = n38726;
      4'b0100: n38730 = n38723;
      4'b0010: n38730 = n38720;
      4'b0001: n38730 = n38717;
      default: n38730 = sound_raw;
    endcase
  assign n38731 = n38716 ? n38730 : sound_raw;
  assign n38732 = {{8{sound_raw[7]}}, sound_raw}; // sext
  assign n38734 = $signed(n38732) * $signed(16'b0000000000000100); // smul
  assign n38735 = {{8{sound_raw[7]}}, sound_raw}; // sext
  assign n38737 = $signed(n38735) * $signed(16'b0000000000000010); // smul
  assign n38738 = volume_high ? n38734 : n38737;
  assign n38739 = fifo_valid ? fifo_dout : afterfifo_data;
  assign n38740 = esc_n38639_o [100:97]; // extract
  assign n38741 = reset_fifo & settings_new;
  assign n38742 = ~loading_savestate;
  assign n38743 = n38742 & n38741;
  assign n38745 = n38743 ? 3'b000 : fifo_cnt;
  assign n38748 = n38743 ? 1'b1 : 1'b0;
  assign n38750 = n38743 ? 2'b00 : afterfifo_cnt;
  assign n38751 = ~timer_select;
  assign n38752 = n38751 & timer0_tick;
  assign n38753 = timer_select & timer1_tick;
  assign n38754 = n38752 | n38753;
  assign n38755 = n38754 & any_on;
  assign n38757 = n38755 ? 1'b1 : new_sample_request;
  assign n38758 = ~loading_savestate;
  assign n38759 = n38758 & fifo_register_written;
  assign n38760 = ~fifo_full;
  assign n38761 = {29'b0, fifo_cnt};  // uext
  assign n38763 = $signed(n38761) < $signed(32'b00000000000000000000000000000111);
  assign n38764 = n38763 & n38760;
  assign n38765 = {29'b0, fifo_cnt};  // uext
  assign n38767 = n38765 + 32'b00000000000000000000000000000001;
  assign n38768 = n38767[2:0];  // trunc
  assign n38769 = n38764 ? n38768 : n38745;
  assign n38772 = n38764 ? 1'b1 : 1'b0;
  assign n38773 = fifo_write_enables[0]; // extract
  assign n38774 = fifo_register[7:0]; // extract
  assign n38775 = fifo_din[7:0]; // extract
  assign n38776 = n38773 ? n38774 : n38775;
  assign n38777 = fifo_write_enables[1]; // extract
  assign n38778 = fifo_register[15:8]; // extract
  assign n38779 = fifo_din[15:8]; // extract
  assign n38780 = n38777 ? n38778 : n38779;
  assign n38781 = fifo_write_enables[2]; // extract
  assign n38782 = fifo_register[23:16]; // extract
  assign n38783 = fifo_din[23:16]; // extract
  assign n38784 = n38781 ? n38782 : n38783;
  assign n38785 = fifo_write_enables[3]; // extract
  assign n38786 = fifo_register[31:24]; // extract
  assign n38787 = fifo_din[31:24]; // extract
  assign n38788 = n38785 ? n38786 : n38787;
  assign n38789 = {29'b0, fifo_cnt};  // uext
  assign n38791 = $signed(n38789) <= $signed(32'b00000000000000000000000000000011);
  assign n38794 = n38791 ? 1'b1 : 1'b0;
  assign n38795 = {30'b0, afterfifo_cnt};  // uext
  assign n38797 = $signed(n38795) < $signed(32'b00000000000000000000000000000011);
  assign n38798 = {30'b0, afterfifo_cnt};  // uext
  assign n38800 = n38798 + 32'b00000000000000000000000000000001;
  assign n38801 = n38800[1:0];  // trunc
  assign n38802 = ~fifo_empty;
  assign n38803 = {29'b0, fifo_cnt};  // uext
  assign n38805 = $signed(n38803) > $signed(32'b00000000000000000000000000000000);
  assign n38806 = {29'b0, fifo_cnt};  // uext
  assign n38808 = n38806 - 32'b00000000000000000000000000000001;
  assign n38809 = n38808[2:0];  // trunc
  assign n38810 = n38814 ? n38809 : n38745;
  assign n38813 = n38805 ? 1'b1 : 1'b0;
  assign n38814 = n38805 & n38802;
  assign n38816 = n38802 ? n38813 : 1'b0;
  assign n38818 = n38802 ? 2'b00 : n38750;
  assign n38819 = n38797 ? n38745 : n38810;
  assign n38821 = n38797 ? 1'b0 : n38816;
  assign n38822 = n38797 ? n38801 : n38818;
  assign n38824 = new_sample_request ? n38794 : 1'b0;
  assign n38826 = new_sample_request ? 1'b0 : n38757;
  assign n38827 = new_sample_request ? n38819 : n38745;
  assign n38829 = new_sample_request ? n38821 : 1'b0;
  assign n38830 = new_sample_request ? n38822 : n38750;
  assign n38832 = n38759 ? 1'b0 : n38824;
  assign n38833 = n38759 ? n38757 : n38826;
  assign n38834 = n38759 ? n38769 : n38827;
  assign n38835 = {n38788, n38784, n38780, n38776};
  assign n38836 = n38759 ? n38835 : fifo_din;
  assign n38838 = n38759 ? n38772 : 1'b0;
  assign n38840 = n38759 ? 1'b0 : n38829;
  assign n38841 = n38759 ? n38750 : n38830;
  assign n38843 = loading_fifo ? 1'b0 : n38832;
  assign n38844 = loading_fifo ? fifo_write_enables : n38740;
  assign n38845 = loading_fifo ? new_sample_request : n38833;
  assign n38846 = loading_fifo ? fifo_valid : fifo_rd;
  assign n38847 = loading_fifo ? n38706 : n38834;
  assign n38849 = loading_fifo ? 1'b0 : n38748;
  assign n38850 = loading_fifo ? n38708 : n38836;
  assign n38851 = loading_fifo ? n38711 : n38838;
  assign n38853 = loading_fifo ? 1'b0 : n38840;
  assign n38854 = loading_fifo ? afterfifo_cnt : n38841;
  assign n38855 = loading_fifo ? afterfifo_data : n38739;
  assign n38856 = loading_fifo ? sound_raw : n38731;
  assign n38857 = loading_fifo ? sound_out : n38738;
  assign n38858 = loading_fifo ? n38713 : loading_fifo;
  assign n38860 = reset ? 1'b0 : n38843;
  assign n38862 = reset ? fifo_write_enables : n38844;
  assign n38863 = reset ? new_sample_request : n38845;
  assign n38864 = reset ? fifo_valid : n38846;
  assign n38866 = reset ? 3'b000 : n38847;
  assign n38868 = reset ? 1'b1 : n38849;
  assign n38870 = reset ? fifo_din : n38850;
  assign n38872 = reset ? 1'b0 : n38851;
  assign n38875 = reset ? 1'b0 : n38853;
  assign n38877 = reset ? n38695 : n38854;
  assign n38879 = reset ? 32'b00000000000000000000000000000000 : n38855;
  assign n38881 = reset ? 8'b00000000 : n38856;
  assign n38883 = reset ? 16'b0000000000000000 : n38857;
  assign n38885 = reset ? 1'b1 : n38858;
  assign n38901 = {afterfifo_cnt, fifo_cnt};
  always @(posedge clk100)
    n38902 <= n38860;
  initial
    n38902 = 1'b0;
  always @(posedge clk100)
    n38903 <= n38862;
  initial
    n38903 = 4'b0000;
  always @(posedge clk100)
    n38904 <= n38863;
  initial
    n38904 = 1'b0;
  always @(posedge clk100)
    n38905 <= n38864;
  initial
    n38905 = 1'b0;
  always @(posedge clk100)
    n38906 <= n38866;
  initial
    n38906 = 3'b000;
  always @(posedge clk100)
    n38907 <= n38868;
  initial
    n38907 = 1'b0;
  always @(posedge clk100)
    n38908 <= n38870;
  initial
    n38908 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n38909 <= n38872;
  initial
    n38909 = 1'b0;
  always @(posedge clk100)
    n38910 <= n38875;
  initial
    n38910 = 1'b0;
  always @(posedge clk100)
    n38911 <= n38877;
  initial
    n38911 = 2'b00;
  always @(posedge clk100)
    n38912 <= n38879;
  initial
    n38912 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n38913 <= n38881;
  initial
    n38913 = 8'b00000000;
  always @(posedge clk100)
    n38914 <= n38883;
  initial
    n38914 = 16'b0000000000000000;
  always @(posedge clk100)
    n38915 <= n38885;
  initial
    n38915 = 1'b0;
endmodule
