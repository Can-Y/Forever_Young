// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module sinetable_Brtl
  (input  clk,
   input  clkena,
   input  wf,
   input  [17:0] addr,
   output [13:0] data,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [10:0] ff_data0;
  wire [10:0] ff_data1;
  wire [13:0] w_wf;
  wire [6:0] w_xor;
  wire [6:0] w_addr0;
  wire [6:0] w_addr1;
  wire [6:0] w_xaddr;
  wire ff_sign;
  wire ff_wf;
  wire [8:0] ff_weight;
  wire [11:0] w_sub;
  wire [13:0] w_mul;
  wire [13:0] w_inter;
  wire [13:0] ff_data;
  wire [31:0] ss_local_data;
  wire n24035;
  wire n24036;
  wire n24037;
  wire n24038;
  wire n24039;
  wire n24040;
  wire n24041;
  wire [6:0] n24042;
  wire [6:0] n24043;
  wire [6:0] n24044;
  wire [6:0] n24046;
  wire [6:0] n24047;
  wire n24049;
  wire [6:0] n24050;
  wire [6:0] n24051;
  wire [6:0] n24053;
  wire [6:0] n24054;
  wire n24065;
  wire n24066;
  wire [31:0] n24067;
  wire n24069;
  wire n24071;
  wire [1:0] n24072;
  wire [8:0] n24073;
  reg [8:0] n24075;
  wire [1:0] n24076;
  wire [1:0] n24077;
  reg [1:0] n24079;
  wire [10:0] n24080;
  reg [10:0] n24082;
  wire n24083;
  reg n24085;
  reg n24087;
  wire [23:0] n24088;
  wire [23:0] n24090;
  wire [31:0] n24091;
  wire [10:0] n24092;
  wire [10:0] n24093;
  wire n24094;
  wire n24095;
  wire n24097;
  wire [8:0] n24098;
  wire [13:0] n24099;
  wire n24101;
  wire [1:0] n24102;
  reg [10:0] n24103;
  reg [10:0] n24104;
  reg n24105;
  reg n24106;
  reg [8:0] n24107;
  reg [13:0] n24108;
  wire [10:0] n24115;
  wire [10:0] n24116;
  wire n24117;
  wire n24118;
  wire [8:0] n24119;
  wire [13:0] n24120;
  wire n24127;
  wire n24128;
  wire n24129;
  wire n24130;
  wire n24131;
  wire n24132;
  wire [23:0] n24140;
  localparam [31:0] n24141 = 32'b00000000000000000000000000000000;
  wire [7:0] n24142;
  wire [31:0] n24143;
  wire n24144;
  wire [10:0] n24156;
  wire [10:0] n24157;
  wire n24158;
  wire n24159;
  wire n24160;
  wire [8:0] n24161;
  wire n24162;
  wire n24163;
  wire [8:0] n24164;
  wire [12:0] n24165;
  wire [13:0] n24166;
  wire [13:0] n24167;
  wire [13:0] n24168;
  wire n24169;
  wire n24170;
  wire n24171;
  wire n24172;
  wire n24173;
  wire n24174;
  wire [11:0] n24192;
  wire [11:0] n24194;
  wire [11:0] n24195;
  wire [13:0] u_interpolate_mul_n24196;
  wire [12:0] n24200;
  wire [13:0] n24201;
  wire [13:0] n24202;
  wire [13:0] n24203;
  localparam n24204 = 1'b1;
  reg [10:0] n24205;
  reg [10:0] n24206;
  reg n24207;
  reg n24208;
  reg [8:0] n24209;
  reg [13:0] n24210;
  reg [31:0] n24211;
  wire [10:0] n24214; // mem_rd
  wire [10:0] n24215; // mem_rd
  assign data = ff_data; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = n24204; //(module output)
  // upstream/rtl/VM2413/sinetable:129
  assign ff_data0 = n24205; // (signal)
  // upstream/rtl/VM2413/sinetable:130
  assign ff_data1 = n24206; // (signal)
  // upstream/rtl/VM2413/sinetable:131
  assign w_wf = n24203; // (signal)
  // upstream/rtl/VM2413/sinetable:132
  assign w_xor = n24042; // (signal)
  // upstream/rtl/VM2413/sinetable:133
  assign w_addr0 = w_xaddr; // (signal)
  // upstream/rtl/VM2413/sinetable:134
  assign w_addr1 = n24050; // (signal)
  // upstream/rtl/VM2413/sinetable:135
  assign w_xaddr = n24044; // (signal)
  // upstream/rtl/VM2413/sinetable:136
  assign ff_sign = n24207; // (signal)
  // upstream/rtl/VM2413/sinetable:137
  assign ff_wf = n24208; // (signal)
  // upstream/rtl/VM2413/sinetable:138
  assign ff_weight = n24209; // (signal)
  // upstream/rtl/VM2413/sinetable:139
  assign w_sub = n24195; // (signal)
  // upstream/rtl/VM2413/sinetable:140
  assign w_mul = u_interpolate_mul_n24196; // (signal)
  // upstream/rtl/VM2413/sinetable:141
  assign w_inter = n24202; // (signal)
  // upstream/rtl/VM2413/sinetable:142
  assign ff_data = n24210; // (signal)
  // upstream/rtl/VM2413/sinetable:143
  assign ss_local_data = n24211;
  // upstream/rtl/VM2413/sinetable:147
  assign n24035 = addr[16]; // extract
  // upstream/rtl/VM2413/sinetable:147
  assign n24036 = addr[16]; // extract
  // upstream/rtl/VM2413/sinetable:147
  assign n24037 = addr[16]; // extract
  // upstream/rtl/VM2413/sinetable:147
  assign n24038 = addr[16]; // extract
  // upstream/rtl/VM2413/sinetable:147
  assign n24039 = addr[16]; // extract
  // upstream/rtl/VM2413/sinetable:147
  assign n24040 = addr[16]; // extract
  // upstream/rtl/VM2413/sinetable:147
  assign n24041 = addr[16]; // extract
  // upstream/rtl/VM2413/sinetable:147
  assign n24042 = {n24035, n24036, n24037, n24038, n24039, n24040, n24041};
  // upstream/rtl/VM2413/sinetable:148
  assign n24043 = addr[15:9]; // extract
  // upstream/rtl/VM2413/sinetable:148
  assign n24044 = n24043 ^ w_xor;
  // upstream/rtl/VM2413/sinetable:150
  assign n24046 = 7'b1111111 ^ w_xor;
  // upstream/rtl/VM2413/sinetable:150
  assign n24047 = addr[15:9]; // extract
  // upstream/rtl/VM2413/sinetable:150
  assign n24049 = n24047 == 7'b1111111;
  // upstream/rtl/VM2413/sinetable:150
  assign n24050 = n24049 ? n24046 : n24054;
  // upstream/rtl/VM2413/sinetable:151
  assign n24051 = addr[15:9]; // extract
  // upstream/rtl/VM2413/sinetable:151
  assign n24053 = n24051 + 7'b0000001;
  // upstream/rtl/VM2413/sinetable:151
  assign n24054 = n24053 ^ w_xor;
  // upstream/rtl/VM2413/sinetable:172
  assign n24065 = ss_read | ss_write;
  // upstream/rtl/VM2413/sinetable:172
  assign n24066 = n24065 & ss_hold;
  // upstream/rtl/VM2413/sinetable:181
  assign n24067 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/sinetable:182
  assign n24069 = n24067 == 32'b00000000000000000000000001100010;
  // upstream/rtl/VM2413/sinetable:187
  assign n24071 = n24067 == 32'b00000000000000000000000001100011;
  // upstream/rtl/VM2413/sinetable:181
  assign n24072 = {n24071, n24069};
  // upstream/rtl/VM2413/sinetable:129
  assign n24073 = ff_data0[8:0]; // extract
  // upstream/rtl/VM2413/sinetable:181
  always @*
    case (n24072)
      2'b10: n24075 = ff_weight;
      2'b01: n24075 = n24073;
      default: n24075 = 9'b000000000;
    endcase
  // upstream/rtl/VM2413/sinetable:129
  assign n24076 = ff_data0[10:9]; // extract
  // upstream/rtl/VM2413/sinetable:142
  assign n24077 = ff_data[1:0]; // extract
  // upstream/rtl/VM2413/sinetable:181
  always @*
    case (n24072)
      2'b10: n24079 = n24077;
      2'b01: n24079 = n24076;
      default: n24079 = 2'b00;
    endcase
  // upstream/rtl/VM2413/sinetable:142
  assign n24080 = ff_data[12:2]; // extract
  // upstream/rtl/VM2413/sinetable:181
  always @*
    case (n24072)
      2'b10: n24082 = n24080;
      2'b01: n24082 = ff_data1;
      default: n24082 = 11'b00000000000;
    endcase
  // upstream/rtl/VM2413/sinetable:142
  assign n24083 = ff_data[13]; // extract
  // upstream/rtl/VM2413/sinetable:181
  always @*
    case (n24072)
      2'b10: n24085 = n24083;
      2'b01: n24085 = ff_sign;
      default: n24085 = 1'b0;
    endcase
  // upstream/rtl/VM2413/sinetable:181
  always @*
    case (n24072)
      2'b10: n24087 = 1'b0;
      2'b01: n24087 = ff_wf;
      default: n24087 = 1'b0;
    endcase
  // upstream/rtl/VM2413/sinetable:180
  assign n24088 = {n24087, n24085, n24082, n24079, n24075};
  // upstream/rtl/VM2413/sinetable:180
  assign n24090 = ss_read ? n24088 : 24'b000000000000000000000000;
  // upstream/rtl/VM2413/sinetable:193
  assign n24091 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/sinetable:195
  assign n24092 = ss_wdata[10:0]; // extract
  // upstream/rtl/VM2413/sinetable:197
  assign n24093 = ss_wdata[21:11]; // extract
  // upstream/rtl/VM2413/sinetable:199
  assign n24094 = ss_wdata[22]; // extract
  // upstream/rtl/VM2413/sinetable:201
  assign n24095 = ss_wdata[23]; // extract
  // upstream/rtl/VM2413/sinetable:194
  assign n24097 = n24091 == 32'b00000000000000000000000001100010;
  // upstream/rtl/VM2413/sinetable:204
  assign n24098 = ss_wdata[8:0]; // extract
  // upstream/rtl/VM2413/sinetable:206
  assign n24099 = ss_wdata[22:9]; // extract
  // upstream/rtl/VM2413/sinetable:203
  assign n24101 = n24091 == 32'b00000000000000000000000001100011;
  // upstream/rtl/VM2413/sinetable:193
  assign n24102 = {n24101, n24097};
  // upstream/rtl/VM2413/sinetable:193
  always @*
    case (n24102)
      2'b10: n24103 = ff_data0;
      2'b01: n24103 = n24092;
      default: n24103 = ff_data0;
    endcase
  // upstream/rtl/VM2413/sinetable:193
  always @*
    case (n24102)
      2'b10: n24104 = ff_data1;
      2'b01: n24104 = n24093;
      default: n24104 = ff_data1;
    endcase
  // upstream/rtl/VM2413/sinetable:193
  always @*
    case (n24102)
      2'b10: n24105 = ff_sign;
      2'b01: n24105 = n24094;
      default: n24105 = ff_sign;
    endcase
  // upstream/rtl/VM2413/sinetable:193
  always @*
    case (n24102)
      2'b10: n24106 = ff_wf;
      2'b01: n24106 = n24095;
      default: n24106 = ff_wf;
    endcase
  // upstream/rtl/VM2413/sinetable:193
  always @*
    case (n24102)
      2'b10: n24107 = n24098;
      2'b01: n24107 = ff_weight;
      default: n24107 = ff_weight;
    endcase
  // upstream/rtl/VM2413/sinetable:193
  always @*
    case (n24102)
      2'b10: n24108 = n24099;
      2'b01: n24108 = ff_data;
      default: n24108 = ff_data;
    endcase
  // upstream/rtl/VM2413/sinetable:172
  assign n24115 = n24127 ? n24103 : ff_data0;
  // upstream/rtl/VM2413/sinetable:172
  assign n24116 = n24128 ? n24104 : ff_data1;
  // upstream/rtl/VM2413/sinetable:172
  assign n24117 = n24129 ? n24105 : ff_sign;
  // upstream/rtl/VM2413/sinetable:172
  assign n24118 = n24130 ? n24106 : ff_wf;
  // upstream/rtl/VM2413/sinetable:172
  assign n24119 = n24131 ? n24107 : ff_weight;
  // upstream/rtl/VM2413/sinetable:172
  assign n24120 = n24132 ? n24108 : ff_data;
  // upstream/rtl/VM2413/sinetable:172
  assign n24127 = ss_write & n24066;
  // upstream/rtl/VM2413/sinetable:172
  assign n24128 = ss_write & n24066;
  // upstream/rtl/VM2413/sinetable:172
  assign n24129 = ss_write & n24066;
  // upstream/rtl/VM2413/sinetable:172
  assign n24130 = ss_write & n24066;
  // upstream/rtl/VM2413/sinetable:172
  assign n24131 = ss_write & n24066;
  // upstream/rtl/VM2413/sinetable:172
  assign n24132 = ss_write & n24066;
  // upstream/rtl/VM2413/sinetable:172
  assign n24140 = n24066 ? n24090 : 24'b000000000000000000000000;
  // upstream/rtl/VM2413/sinetable:167
  assign n24142 = n24141[31:24]; // extract
  // upstream/rtl/VM2413/sinetable:167
  assign n24143 = {n24142, n24140};
  // upstream/rtl/VM2413/sinetable:213
  assign n24144 = ~ss_hold;
  // upstream/rtl/VM2413/sinetable:213
  assign n24156 = n24169 ? n24215 : n24115;
  // upstream/rtl/VM2413/sinetable:213
  assign n24157 = n24170 ? n24214 : n24116;
  // upstream/rtl/VM2413/sinetable:222
  assign n24158 = addr[17]; // extract
  // upstream/rtl/VM2413/sinetable:223
  assign n24159 = addr[17]; // extract
  // upstream/rtl/VM2413/sinetable:223
  assign n24160 = wf & n24159;
  // upstream/rtl/VM2413/sinetable:224
  assign n24161 = addr[8:0]; // extract
  // upstream/rtl/VM2413/sinetable:213
  assign n24162 = n24171 ? n24158 : n24117;
  // upstream/rtl/VM2413/sinetable:213
  assign n24163 = n24172 ? n24160 : n24118;
  // upstream/rtl/VM2413/sinetable:213
  assign n24164 = n24173 ? n24161 : n24119;
  // upstream/rtl/VM2413/sinetable:230
  assign n24165 = w_inter[12:0]; // extract
  // upstream/rtl/VM2413/sinetable:230
  assign n24166 = {ff_sign, n24165};
  // upstream/rtl/VM2413/sinetable:230
  assign n24167 = n24166 | w_wf;
  // upstream/rtl/VM2413/sinetable:213
  assign n24168 = n24174 ? n24167 : n24120;
  // upstream/rtl/VM2413/sinetable:213
  assign n24169 = clkena & n24144;
  // upstream/rtl/VM2413/sinetable:213
  assign n24170 = clkena & n24144;
  // upstream/rtl/VM2413/sinetable:213
  assign n24171 = clkena & n24144;
  // upstream/rtl/VM2413/sinetable:213
  assign n24172 = clkena & n24144;
  // upstream/rtl/VM2413/sinetable:213
  assign n24173 = clkena & n24144;
  // upstream/rtl/VM2413/sinetable:213
  assign n24174 = clkena & n24144;
  // upstream/rtl/VM2413/sinetable:244
  assign n24192 = {1'b0, ff_data1};
  // upstream/rtl/VM2413/sinetable:244
  assign n24194 = {1'b0, ff_data0};
  // upstream/rtl/VM2413/sinetable:244
  assign n24195 = n24192 - n24194;
  // upstream/rtl/VM2413/sinetable:246
  interpolate_mul_Brtl u_interpolate_mul (
    .i0(ff_weight),
    .i1(w_sub),
    .o(u_interpolate_mul_n24196));
  // upstream/rtl/VM2413/sinetable:254
  assign n24200 = {ff_data0, 2'b00};
  // upstream/rtl/VM2413/sinetable:254
  assign n24201 = {1'b0, n24200};  // uext
  // upstream/rtl/VM2413/sinetable:254
  assign n24202 = n24201 + w_mul;
  // upstream/rtl/VM2413/sinetable:255
  assign n24203 = {ff_wf, ff_wf, ff_wf, ff_wf, ff_wf, ff_wf, ff_wf, ff_wf, ff_wf, ff_wf, ff_wf, ff_wf, ff_wf, ff_wf};
  // upstream/rtl/VM2413/sinetable:169
  always @(posedge clk)
    n24205 <= n24156;
  // upstream/rtl/VM2413/sinetable:169
  always @(posedge clk)
    n24206 <= n24157;
  // upstream/rtl/VM2413/sinetable:169
  always @(posedge clk)
    n24207 <= n24162;
  // upstream/rtl/VM2413/sinetable:169
  always @(posedge clk)
    n24208 <= n24163;
  // upstream/rtl/VM2413/sinetable:169
  always @(posedge clk)
    n24209 <= n24164;
  // upstream/rtl/VM2413/sinetable:169
  always @(posedge clk)
    n24210 <= n24168;
  // upstream/rtl/VM2413/sinetable:169
  always @(posedge clk)
    n24211 <= n24143;
  initial
    n24211 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/sinetable:216
  reg [10:0] n24212[127:0] ; // memory
  initial begin
    n24212[127] = 11'b00000000000;
    n24212[126] = 11'b00000000000;
    n24212[125] = 11'b00000000000;
    n24212[124] = 11'b00000000000;
    n24212[123] = 11'b00000000000;
    n24212[122] = 11'b00000000000;
    n24212[121] = 11'b00000000001;
    n24212[120] = 11'b00000000001;
    n24212[119] = 11'b00000000010;
    n24212[118] = 11'b00000000010;
    n24212[117] = 11'b00000000011;
    n24212[116] = 11'b00000000011;
    n24212[115] = 11'b00000000100;
    n24212[114] = 11'b00000000101;
    n24212[113] = 11'b00000000110;
    n24212[112] = 11'b00000000111;
    n24212[111] = 11'b00000001000;
    n24212[110] = 11'b00000001001;
    n24212[109] = 11'b00000001010;
    n24212[108] = 11'b00000001011;
    n24212[107] = 11'b00000001100;
    n24212[106] = 11'b00000001101;
    n24212[105] = 11'b00000001110;
    n24212[104] = 11'b00000010000;
    n24212[103] = 11'b00000010001;
    n24212[102] = 11'b00000010011;
    n24212[101] = 11'b00000010100;
    n24212[100] = 11'b00000010110;
    n24212[99] = 11'b00000010111;
    n24212[98] = 11'b00000011001;
    n24212[97] = 11'b00000011011;
    n24212[96] = 11'b00000011101;
    n24212[95] = 11'b00000011110;
    n24212[94] = 11'b00000100000;
    n24212[93] = 11'b00000100010;
    n24212[92] = 11'b00000100101;
    n24212[91] = 11'b00000100111;
    n24212[90] = 11'b00000101001;
    n24212[89] = 11'b00000101011;
    n24212[88] = 11'b00000101110;
    n24212[87] = 11'b00000110000;
    n24212[86] = 11'b00000110011;
    n24212[85] = 11'b00000110101;
    n24212[84] = 11'b00000111000;
    n24212[83] = 11'b00000111011;
    n24212[82] = 11'b00000111101;
    n24212[81] = 11'b00001000000;
    n24212[80] = 11'b00001000011;
    n24212[79] = 11'b00001000110;
    n24212[78] = 11'b00001001001;
    n24212[77] = 11'b00001001101;
    n24212[76] = 11'b00001010000;
    n24212[75] = 11'b00001010011;
    n24212[74] = 11'b00001010111;
    n24212[73] = 11'b00001011010;
    n24212[72] = 11'b00001011110;
    n24212[71] = 11'b00001100010;
    n24212[70] = 11'b00001100110;
    n24212[69] = 11'b00001101010;
    n24212[68] = 11'b00001101110;
    n24212[67] = 11'b00001110010;
    n24212[66] = 11'b00001110110;
    n24212[65] = 11'b00001111010;
    n24212[64] = 11'b00001111111;
    n24212[63] = 11'b00010000011;
    n24212[62] = 11'b00010001000;
    n24212[61] = 11'b00010001101;
    n24212[60] = 11'b00010010010;
    n24212[59] = 11'b00010010111;
    n24212[58] = 11'b00010011100;
    n24212[57] = 11'b00010100001;
    n24212[56] = 11'b00010100111;
    n24212[55] = 11'b00010101100;
    n24212[54] = 11'b00010110010;
    n24212[53] = 11'b00010111000;
    n24212[52] = 11'b00010111110;
    n24212[51] = 11'b00011000100;
    n24212[50] = 11'b00011001010;
    n24212[49] = 11'b00011010001;
    n24212[48] = 11'b00011010111;
    n24212[47] = 11'b00011011110;
    n24212[46] = 11'b00011100101;
    n24212[45] = 11'b00011101100;
    n24212[44] = 11'b00011110100;
    n24212[43] = 11'b00011111011;
    n24212[42] = 11'b00100000011;
    n24212[41] = 11'b00100001011;
    n24212[40] = 11'b00100010100;
    n24212[39] = 11'b00100011100;
    n24212[38] = 11'b00100100101;
    n24212[37] = 11'b00100101110;
    n24212[36] = 11'b00100111000;
    n24212[35] = 11'b00101000001;
    n24212[34] = 11'b00101001011;
    n24212[33] = 11'b00101010110;
    n24212[32] = 11'b00101100000;
    n24212[31] = 11'b00101101011;
    n24212[30] = 11'b00101110111;
    n24212[29] = 11'b00110000011;
    n24212[28] = 11'b00110001111;
    n24212[27] = 11'b00110011100;
    n24212[26] = 11'b00110101001;
    n24212[25] = 11'b00110110111;
    n24212[24] = 11'b00111000110;
    n24212[23] = 11'b00111010101;
    n24212[22] = 11'b00111100101;
    n24212[21] = 11'b00111110110;
    n24212[20] = 11'b01000000111;
    n24212[19] = 11'b01000011010;
    n24212[18] = 11'b01000101101;
    n24212[17] = 11'b01001000010;
    n24212[16] = 11'b01001011000;
    n24212[15] = 11'b01001101111;
    n24212[14] = 11'b01010001000;
    n24212[13] = 11'b01010100011;
    n24212[12] = 11'b01011000000;
    n24212[11] = 11'b01011100000;
    n24212[10] = 11'b01100000011;
    n24212[9] = 11'b01100101001;
    n24212[8] = 11'b01101010101;
    n24212[7] = 11'b01110000101;
    n24212[6] = 11'b01110111110;
    n24212[5] = 11'b10000000001;
    n24212[4] = 11'b10001010011;
    n24212[3] = 11'b10010111100;
    n24212[2] = 11'b10101010001;
    n24212[1] = 11'b11001010000;
    n24212[0] = 11'b11111111111;
    end
  assign n24214 = n24212[w_addr1];
  assign n24215 = n24212[w_addr0];
  // upstream/rtl/VM2413/sinetable:217
  // upstream/rtl/VM2413/sinetable:216
endmodule
