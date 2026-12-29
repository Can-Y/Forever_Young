// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module temporalmixer_Brtl
  (input  clk,
   input  reset,
   input  clkena,
   input  [4:0] slot,
   input  [1:0] stage,
   input  rhythm,
   output [4:0] maddr,
   input  \mdata[sign] ,
   input  [8:0] \mdata[value] ,
   output [13:0] mixout,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [9:0] n12960;
  wire mute;
  wire [13:0] mix;
  wire [31:0] ss_local_data;
  wire n12968;
  wire n12970;
  wire n12971;
  wire n12973;
  wire n12975;
  wire n12977;
  wire n12979;
  wire n12981;
  wire n12983;
  wire n12985;
  wire n12987;
  wire n12989;
  wire n12991;
  wire n12993;
  wire n12995;
  wire n12997;
  wire n12999;
  wire n13001;
  wire n13003;
  wire n13005;
  wire n13007;
  wire [17:0] n13008;
  reg [4:0] n13018;
  reg n13038;
  wire n13040;
  wire n13042;
  wire n13044;
  wire n13046;
  wire n13048;
  wire n13050;
  wire n13052;
  wire n13054;
  wire n13056;
  wire n13058;
  wire n13060;
  wire n13062;
  wire n13064;
  wire n13066;
  wire n13068;
  wire n13070;
  wire n13072;
  wire n13074;
  wire [17:0] n13075;
  reg [4:0] n13092;
  reg n13112;
  wire [4:0] n13113;
  wire n13114;
  wire n13116;
  wire n13118;
  wire n13119;
  wire n13120;
  wire n13121;
  wire [8:0] n13122;
  wire [13:0] n13123;
  wire [13:0] n13124;
  wire [8:0] n13125;
  wire [13:0] n13126;
  wire [13:0] n13127;
  wire [13:0] n13128;
  wire [13:0] n13129;
  wire [13:0] n13130;
  wire [13:0] n13132;
  wire n13133;
  wire [13:0] n13134;
  wire [13:0] n13136;
  wire [13:0] n13138;
  wire n13139;
  wire n13141;
  wire n13143;
  wire n13144;
  wire n13145;
  wire n13146;
  localparam n13164 = 1'b1;
  wire [4:0] n13165;
  reg [4:0] n13166;
  wire [13:0] n13167;
  reg [13:0] n13168;
  wire n13169;
  reg n13170;
  wire [13:0] n13171;
  reg [13:0] n13172;
  reg [31:0] n13173;
  assign maddr = n13166; //(module output)
  assign mixout = n13168; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = n13164; //(module output)
  // upstream/rtl/VM2413/temporalmixer:38
  assign n12960 = {\mdata[value] , \mdata[sign] };
  // upstream/rtl/VM2413/temporalmixer:67
  assign mute = n13170; // (signal)
  // upstream/rtl/VM2413/temporalmixer:68
  assign mix = n13172; // (signal)
  // upstream/rtl/VM2413/temporalmixer:70
  assign ss_local_data = n13173;
  initial
    n13173 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/temporalmixer:92
  assign n12968 = ~ss_hold;
  // upstream/rtl/VM2413/temporalmixer:95
  assign n12970 = stage == 2'b00;
  // upstream/rtl/VM2413/temporalmixer:97
  assign n12971 = ~rhythm;
  // upstream/rtl/VM2413/temporalmixer:100
  assign n12973 = slot == 5'b00000;
  // upstream/rtl/VM2413/temporalmixer:101
  assign n12975 = slot == 5'b00001;
  // upstream/rtl/VM2413/temporalmixer:102
  assign n12977 = slot == 5'b00010;
  // upstream/rtl/VM2413/temporalmixer:103
  assign n12979 = slot == 5'b00011;
  // upstream/rtl/VM2413/temporalmixer:104
  assign n12981 = slot == 5'b00100;
  // upstream/rtl/VM2413/temporalmixer:105
  assign n12983 = slot == 5'b00101;
  // upstream/rtl/VM2413/temporalmixer:106
  assign n12985 = slot == 5'b00110;
  // upstream/rtl/VM2413/temporalmixer:107
  assign n12987 = slot == 5'b00111;
  // upstream/rtl/VM2413/temporalmixer:108
  assign n12989 = slot == 5'b01000;
  // upstream/rtl/VM2413/temporalmixer:109
  assign n12991 = slot == 5'b01001;
  // upstream/rtl/VM2413/temporalmixer:110
  assign n12993 = slot == 5'b01010;
  // upstream/rtl/VM2413/temporalmixer:111
  assign n12995 = slot == 5'b01011;
  // upstream/rtl/VM2413/temporalmixer:112
  assign n12997 = slot == 5'b01100;
  // upstream/rtl/VM2413/temporalmixer:113
  assign n12999 = slot == 5'b01101;
  // upstream/rtl/VM2413/temporalmixer:114
  assign n13001 = slot == 5'b01110;
  // upstream/rtl/VM2413/temporalmixer:115
  assign n13003 = slot == 5'b01111;
  // upstream/rtl/VM2413/temporalmixer:116
  assign n13005 = slot == 5'b10000;
  // upstream/rtl/VM2413/temporalmixer:117
  assign n13007 = slot == 5'b10001;
  // upstream/rtl/VM2413/temporalmixer:99
  assign n13008 = {n13007, n13005, n13003, n13001, n12999, n12997, n12995, n12993, n12991, n12989, n12987, n12985, n12983, n12981, n12979, n12977, n12975, n12973};
  // upstream/rtl/VM2413/temporalmixer:99
  always @*
    case (n13008)
      18'b100000000000000000: n13018 = n13166;
      18'b010000000000000000: n13018 = n13166;
      18'b001000000000000000: n13018 = n13166;
      18'b000100000000000000: n13018 = 5'b10001;
      18'b000010000000000000: n13018 = 5'b01111;
      18'b000001000000000000: n13018 = 5'b01101;
      18'b000000100000000000: n13018 = n13166;
      18'b000000010000000000: n13018 = n13166;
      18'b000000001000000000: n13018 = n13166;
      18'b000000000100000000: n13018 = 5'b01011;
      18'b000000000010000000: n13018 = 5'b01001;
      18'b000000000001000000: n13018 = 5'b00111;
      18'b000000000000100000: n13018 = n13166;
      18'b000000000000010000: n13018 = n13166;
      18'b000000000000001000: n13018 = n13166;
      18'b000000000000000100: n13018 = 5'b00101;
      18'b000000000000000010: n13018 = 5'b00011;
      18'b000000000000000001: n13018 = 5'b00001;
      default: n13018 = n13166;
    endcase
  // upstream/rtl/VM2413/temporalmixer:99
  always @*
    case (n13008)
      18'b100000000000000000: n13038 = 1'b1;
      18'b010000000000000000: n13038 = 1'b1;
      18'b001000000000000000: n13038 = 1'b1;
      18'b000100000000000000: n13038 = 1'b0;
      18'b000010000000000000: n13038 = 1'b0;
      18'b000001000000000000: n13038 = 1'b0;
      18'b000000100000000000: n13038 = 1'b1;
      18'b000000010000000000: n13038 = 1'b1;
      18'b000000001000000000: n13038 = 1'b1;
      18'b000000000100000000: n13038 = 1'b0;
      18'b000000000010000000: n13038 = 1'b0;
      18'b000000000001000000: n13038 = 1'b0;
      18'b000000000000100000: n13038 = 1'b1;
      18'b000000000000010000: n13038 = 1'b1;
      18'b000000000000001000: n13038 = 1'b1;
      18'b000000000000000100: n13038 = 1'b0;
      18'b000000000000000010: n13038 = 1'b0;
      18'b000000000000000001: n13038 = 1'b0;
      default: n13038 = 1'b1;
    endcase
  // upstream/rtl/VM2413/temporalmixer:124
  assign n13040 = slot == 5'b00000;
  // upstream/rtl/VM2413/temporalmixer:125
  assign n13042 = slot == 5'b00001;
  // upstream/rtl/VM2413/temporalmixer:126
  assign n13044 = slot == 5'b00010;
  // upstream/rtl/VM2413/temporalmixer:127
  assign n13046 = slot == 5'b00011;
  // upstream/rtl/VM2413/temporalmixer:128
  assign n13048 = slot == 5'b00100;
  // upstream/rtl/VM2413/temporalmixer:129
  assign n13050 = slot == 5'b00101;
  // upstream/rtl/VM2413/temporalmixer:130
  assign n13052 = slot == 5'b00110;
  // upstream/rtl/VM2413/temporalmixer:131
  assign n13054 = slot == 5'b00111;
  // upstream/rtl/VM2413/temporalmixer:132
  assign n13056 = slot == 5'b01000;
  // upstream/rtl/VM2413/temporalmixer:133
  assign n13058 = slot == 5'b01001;
  // upstream/rtl/VM2413/temporalmixer:134
  assign n13060 = slot == 5'b01010;
  // upstream/rtl/VM2413/temporalmixer:135
  assign n13062 = slot == 5'b01011;
  // upstream/rtl/VM2413/temporalmixer:136
  assign n13064 = slot == 5'b01100;
  // upstream/rtl/VM2413/temporalmixer:137
  assign n13066 = slot == 5'b01101;
  // upstream/rtl/VM2413/temporalmixer:138
  assign n13068 = slot == 5'b01110;
  // upstream/rtl/VM2413/temporalmixer:139
  assign n13070 = slot == 5'b01111;
  // upstream/rtl/VM2413/temporalmixer:140
  assign n13072 = slot == 5'b10000;
  // upstream/rtl/VM2413/temporalmixer:141
  assign n13074 = slot == 5'b10001;
  // upstream/rtl/VM2413/temporalmixer:123
  assign n13075 = {n13074, n13072, n13070, n13068, n13066, n13064, n13062, n13060, n13058, n13056, n13054, n13052, n13050, n13048, n13046, n13044, n13042, n13040};
  // upstream/rtl/VM2413/temporalmixer:123
  always @*
    case (n13075)
      18'b100000000000000000: n13092 = n13166;
      18'b010000000000000000: n13092 = 5'b01101;
      18'b001000000000000000: n13092 = 5'b10000;
      18'b000100000000000000: n13092 = 5'b01110;
      18'b000010000000000000: n13092 = 5'b10001;
      18'b000001000000000000: n13092 = 5'b01111;
      18'b000000100000000000: n13092 = 5'b01101;
      18'b000000010000000000: n13092 = 5'b10000;
      18'b000000001000000000: n13092 = 5'b01110;
      18'b000000000100000000: n13092 = 5'b01011;
      18'b000000000010000000: n13092 = 5'b01001;
      18'b000000000001000000: n13092 = 5'b00111;
      18'b000000000000100000: n13092 = n13166;
      18'b000000000000010000: n13092 = 5'b10001;
      18'b000000000000001000: n13092 = 5'b01111;
      18'b000000000000000100: n13092 = 5'b00101;
      18'b000000000000000010: n13092 = 5'b00011;
      18'b000000000000000001: n13092 = 5'b00001;
      default: n13092 = n13166;
    endcase
  // upstream/rtl/VM2413/temporalmixer:123
  always @*
    case (n13075)
      18'b100000000000000000: n13112 = 1'b1;
      18'b010000000000000000: n13112 = 1'b0;
      18'b001000000000000000: n13112 = 1'b0;
      18'b000100000000000000: n13112 = 1'b0;
      18'b000010000000000000: n13112 = 1'b0;
      18'b000001000000000000: n13112 = 1'b0;
      18'b000000100000000000: n13112 = 1'b0;
      18'b000000010000000000: n13112 = 1'b0;
      18'b000000001000000000: n13112 = 1'b0;
      18'b000000000100000000: n13112 = 1'b0;
      18'b000000000010000000: n13112 = 1'b0;
      18'b000000000001000000: n13112 = 1'b0;
      18'b000000000000100000: n13112 = 1'b1;
      18'b000000000000010000: n13112 = 1'b0;
      18'b000000000000001000: n13112 = 1'b0;
      18'b000000000000000100: n13112 = 1'b0;
      18'b000000000000000010: n13112 = 1'b0;
      18'b000000000000000001: n13112 = 1'b0;
      default: n13112 = 1'b1;
    endcase
  // upstream/rtl/VM2413/temporalmixer:97
  assign n13113 = n12971 ? n13018 : n13092;
  // upstream/rtl/VM2413/temporalmixer:97
  assign n13114 = n12971 ? n13038 : n13112;
  // upstream/rtl/VM2413/temporalmixer:148
  assign n13116 = stage == 2'b10;
  // upstream/rtl/VM2413/temporalmixer:149
  assign n13118 = slot == 5'b10001;
  // upstream/rtl/VM2413/temporalmixer:153
  assign n13119 = ~mute;
  // upstream/rtl/VM2413/temporalmixer:154
  assign n13120 = n12960[0]; // extract
  // upstream/rtl/VM2413/temporalmixer:154
  assign n13121 = ~n13120;
  // upstream/rtl/VM2413/temporalmixer:155
  assign n13122 = n12960[9:1]; // extract
  // upstream/rtl/VM2413/temporalmixer:155
  assign n13123 = {5'b0, n13122};  // uext
  // upstream/rtl/VM2413/temporalmixer:155
  assign n13124 = mix + n13123;
  // upstream/rtl/VM2413/temporalmixer:157
  assign n13125 = n12960[9:1]; // extract
  // upstream/rtl/VM2413/temporalmixer:157
  assign n13126 = {5'b0, n13125};  // uext
  // upstream/rtl/VM2413/temporalmixer:157
  assign n13127 = mix - n13126;
  // upstream/rtl/VM2413/temporalmixer:154
  assign n13128 = n13121 ? n13124 : n13127;
  // upstream/rtl/VM2413/temporalmixer:153
  assign n13129 = n13119 ? n13128 : mix;
  // upstream/rtl/VM2413/temporalmixer:148
  assign n13130 = n13133 ? mix : n13168;
  // upstream/rtl/VM2413/temporalmixer:149
  assign n13132 = n13118 ? 14'b00000000000000 : n13129;
  // upstream/rtl/VM2413/temporalmixer:148
  assign n13133 = n13118 & n13116;
  // upstream/rtl/VM2413/temporalmixer:148
  assign n13134 = n13116 ? n13132 : mix;
  // upstream/rtl/VM2413/temporalmixer:95
  assign n13136 = n12970 ? n13168 : n13130;
  // upstream/rtl/VM2413/temporalmixer:95
  assign n13138 = n12970 ? mix : n13134;
  // upstream/rtl/VM2413/temporalmixer:93
  assign n13139 = n12970 & clkena;
  // upstream/rtl/VM2413/temporalmixer:93
  assign n13141 = n12970 & clkena;
  // upstream/rtl/VM2413/temporalmixer:92
  assign n13143 = n13139 & n12968;
  // upstream/rtl/VM2413/temporalmixer:92
  assign n13144 = clkena & n12968;
  // upstream/rtl/VM2413/temporalmixer:92
  assign n13145 = n13141 & n12968;
  // upstream/rtl/VM2413/temporalmixer:92
  assign n13146 = clkena & n12968;
  // upstream/rtl/VM2413/temporalmixer:88
  assign n13165 = n13143 ? n13113 : n13166;
  // upstream/rtl/VM2413/temporalmixer:88
  always @(posedge clk or posedge reset)
    if (reset)
      n13166 <= 5'b00000;
    else
      n13166 <= n13165;
  // upstream/rtl/VM2413/temporalmixer:88
  assign n13167 = n13144 ? n13136 : n13168;
  // upstream/rtl/VM2413/temporalmixer:88
  always @(posedge clk or posedge reset)
    if (reset)
      n13168 <= 14'b00000000000000;
    else
      n13168 <= n13167;
  // upstream/rtl/VM2413/temporalmixer:88
  assign n13169 = n13145 ? n13114 : mute;
  // upstream/rtl/VM2413/temporalmixer:88
  always @(posedge clk or posedge reset)
    if (reset)
      n13170 <= 1'b1;
    else
      n13170 <= n13169;
  // upstream/rtl/VM2413/temporalmixer:88
  assign n13171 = n13146 ? n13138 : mix;
  // upstream/rtl/VM2413/temporalmixer:88
  always @(posedge clk or posedge reset)
    if (reset)
      n13172 <= 14'b00000000000000;
    else
      n13172 <= n13171;
  // upstream/rtl/VM2413/temporalmixer:88
  always @(posedge clk or posedge reset)
    if (reset)
      n13173 <= 32'b00000000000000000000000000000000;
    else
      n13173 <= 32'b00000000000000000000000000000000;
endmodule
