// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module attacktable_Brtl
  (input  clk,
   input  clkena,
   input  [21:0] addr,
   output [12:0] data,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [7:0] ff_w;
  wire [6:0] ff_d1;
  wire [6:0] ff_d2;
  wire [6:0] w_addr1;
  wire [6:0] w_addr2;
  wire [7:0] w_sub;
  wire [13:0] w_mul;
  wire [13:0] w_inter;
  wire [31:0] ss_local_data;
  wire [6:0] n23149;
  wire [6:0] n23151;
  wire n23153;
  wire [6:0] n23154;
  wire [6:0] n23156;
  wire n23165;
  wire n23166;
  wire [31:0] n23167;
  wire n23169;
  wire n23171;
  wire [1:0] n23172;
  wire [7:0] n23173;
  reg [7:0] n23175;
  wire [4:0] n23176;
  wire [4:0] n23177;
  reg [4:0] n23179;
  wire [1:0] n23180;
  reg [1:0] n23182;
  reg [6:0] n23184;
  wire [21:0] n23185;
  wire [21:0] n23187;
  wire [31:0] n23188;
  wire [7:0] n23189;
  wire [6:0] n23190;
  wire [6:0] n23191;
  wire n23193;
  wire [12:0] n23194;
  wire n23196;
  wire [1:0] n23197;
  reg [12:0] n23198;
  reg [7:0] n23199;
  reg [6:0] n23200;
  reg [6:0] n23201;
  wire [12:0] n23206;
  wire [7:0] n23207;
  wire [6:0] n23208;
  wire [6:0] n23209;
  wire n23214;
  wire n23215;
  wire n23216;
  wire n23217;
  wire [21:0] n23223;
  localparam [31:0] n23224 = 32'b00000000000000000000000000000000;
  wire [9:0] n23225;
  wire [31:0] n23226;
  wire n23227;
  wire [6:0] n23239;
  wire [6:0] n23240;
  wire [7:0] n23241;
  wire [7:0] n23242;
  wire [12:0] n23243;
  wire [12:0] n23244;
  wire n23245;
  wire n23246;
  wire n23247;
  wire n23248;
  wire [7:0] n23262;
  wire [7:0] n23264;
  wire [7:0] n23265;
  wire [13:0] u_attack_table_mul_n23266;
  wire [7:0] n23270;
  wire [13:0] n23272;
  wire [13:0] n23273;
  localparam n23274 = 1'b1;
  reg [12:0] n23275;
  reg [7:0] n23276;
  reg [6:0] n23277;
  reg [6:0] n23278;
  reg [31:0] n23279;
  wire [6:0] n23282; // mem_rd
  wire [6:0] n23283; // mem_rd
  assign data = n23275; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = n23274; //(module output)
  // upstream/rtl/VM2413/attacktable:113
  assign ff_w = n23276; // (signal)
  // upstream/rtl/VM2413/attacktable:114
  assign ff_d1 = n23277; // (signal)
  // upstream/rtl/VM2413/attacktable:115
  assign ff_d2 = n23278; // (signal)
  // upstream/rtl/VM2413/attacktable:117
  assign w_addr1 = n23149; // (signal)
  // upstream/rtl/VM2413/attacktable:118
  assign w_addr2 = n23154; // (signal)
  // upstream/rtl/VM2413/attacktable:119
  assign w_sub = n23265; // (signal)
  // upstream/rtl/VM2413/attacktable:120
  assign w_mul = u_attack_table_mul_n23266; // (signal)
  // upstream/rtl/VM2413/attacktable:121
  assign w_inter = n23273; // (signal)
  // upstream/rtl/VM2413/attacktable:122
  assign ss_local_data = n23279;
  // upstream/rtl/VM2413/attacktable:126
  assign n23149 = addr[21:15]; // extract
  // upstream/rtl/VM2413/attacktable:127
  assign n23151 = addr[21:15]; // extract
  // upstream/rtl/VM2413/attacktable:127
  assign n23153 = n23151 == 7'b1111111;
  // upstream/rtl/VM2413/attacktable:127
  assign n23154 = n23153 ? 7'b1111111 : n23156;
  // upstream/rtl/VM2413/attacktable:128
  assign n23156 = w_addr1 + 7'b0000001;
  // upstream/rtl/VM2413/attacktable:146
  assign n23165 = ss_read | ss_write;
  // upstream/rtl/VM2413/attacktable:146
  assign n23166 = n23165 & ss_hold;
  // upstream/rtl/VM2413/attacktable:153
  assign n23167 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/attacktable:154
  assign n23169 = n23167 == 32'b00000000000000000000000001011011;
  // upstream/rtl/VM2413/attacktable:158
  assign n23171 = n23167 == 32'b00000000000000000000000001011100;
  // upstream/rtl/VM2413/attacktable:153
  assign n23172 = {n23171, n23169};
  // upstream/rtl/VM2413/attacktable:70
  assign n23173 = n23275[7:0]; // extract
  // upstream/rtl/VM2413/attacktable:153
  always @*
    case (n23172)
      2'b10: n23175 = n23173;
      2'b01: n23175 = ff_w;
      default: n23175 = 8'b00000000;
    endcase
  // upstream/rtl/VM2413/attacktable:114
  assign n23176 = ff_d1[4:0]; // extract
  // upstream/rtl/VM2413/attacktable:70
  assign n23177 = n23275[12:8]; // extract
  // upstream/rtl/VM2413/attacktable:153
  always @*
    case (n23172)
      2'b10: n23179 = n23177;
      2'b01: n23179 = n23176;
      default: n23179 = 5'b00000;
    endcase
  // upstream/rtl/VM2413/attacktable:114
  assign n23180 = ff_d1[6:5]; // extract
  // upstream/rtl/VM2413/attacktable:153
  always @*
    case (n23172)
      2'b10: n23182 = 2'b00;
      2'b01: n23182 = n23180;
      default: n23182 = 2'b00;
    endcase
  // upstream/rtl/VM2413/attacktable:153
  always @*
    case (n23172)
      2'b10: n23184 = 7'b0000000;
      2'b01: n23184 = ff_d2;
      default: n23184 = 7'b0000000;
    endcase
  // upstream/rtl/VM2413/attacktable:152
  assign n23185 = {n23184, n23182, n23179, n23175};
  // upstream/rtl/VM2413/attacktable:152
  assign n23187 = ss_read ? n23185 : 22'b0000000000000000000000;
  // upstream/rtl/VM2413/attacktable:163
  assign n23188 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/attacktable:165
  assign n23189 = ss_wdata[7:0]; // extract
  // upstream/rtl/VM2413/attacktable:167
  assign n23190 = ss_wdata[14:8]; // extract
  // upstream/rtl/VM2413/attacktable:169
  assign n23191 = ss_wdata[21:15]; // extract
  // upstream/rtl/VM2413/attacktable:164
  assign n23193 = n23188 == 32'b00000000000000000000000001011011;
  // upstream/rtl/VM2413/attacktable:172
  assign n23194 = ss_wdata[12:0]; // extract
  // upstream/rtl/VM2413/attacktable:171
  assign n23196 = n23188 == 32'b00000000000000000000000001011100;
  // upstream/rtl/VM2413/attacktable:163
  assign n23197 = {n23196, n23193};
  // upstream/rtl/VM2413/attacktable:163
  always @*
    case (n23197)
      2'b10: n23198 = n23194;
      2'b01: n23198 = n23275;
      default: n23198 = n23275;
    endcase
  // upstream/rtl/VM2413/attacktable:163
  always @*
    case (n23197)
      2'b10: n23199 = ff_w;
      2'b01: n23199 = n23189;
      default: n23199 = ff_w;
    endcase
  // upstream/rtl/VM2413/attacktable:163
  always @*
    case (n23197)
      2'b10: n23200 = ff_d1;
      2'b01: n23200 = n23190;
      default: n23200 = ff_d1;
    endcase
  // upstream/rtl/VM2413/attacktable:163
  always @*
    case (n23197)
      2'b10: n23201 = ff_d2;
      2'b01: n23201 = n23191;
      default: n23201 = ff_d2;
    endcase
  // upstream/rtl/VM2413/attacktable:146
  assign n23206 = n23214 ? n23198 : n23275;
  // upstream/rtl/VM2413/attacktable:146
  assign n23207 = n23215 ? n23199 : ff_w;
  // upstream/rtl/VM2413/attacktable:146
  assign n23208 = n23216 ? n23200 : ff_d1;
  // upstream/rtl/VM2413/attacktable:146
  assign n23209 = n23217 ? n23201 : ff_d2;
  // upstream/rtl/VM2413/attacktable:146
  assign n23214 = ss_write & n23166;
  // upstream/rtl/VM2413/attacktable:146
  assign n23215 = ss_write & n23166;
  // upstream/rtl/VM2413/attacktable:146
  assign n23216 = ss_write & n23166;
  // upstream/rtl/VM2413/attacktable:146
  assign n23217 = ss_write & n23166;
  // upstream/rtl/VM2413/attacktable:146
  assign n23223 = n23166 ? n23187 : 22'b0000000000000000000000;
  // upstream/rtl/VM2413/attacktable:141
  assign n23225 = n23224[31:22]; // extract
  // upstream/rtl/VM2413/attacktable:141
  assign n23226 = {n23225, n23223};
  // upstream/rtl/VM2413/attacktable:179
  assign n23227 = ~ss_hold;
  // upstream/rtl/VM2413/attacktable:179
  assign n23239 = n23247 ? n23283 : n23208;
  // upstream/rtl/VM2413/attacktable:179
  assign n23240 = n23248 ? n23282 : n23209;
  // upstream/rtl/VM2413/attacktable:188
  assign n23241 = addr[14:7]; // extract
  // upstream/rtl/VM2413/attacktable:179
  assign n23242 = n23246 ? n23241 : n23207;
  // upstream/rtl/VM2413/attacktable:193
  assign n23243 = w_inter[12:0]; // extract
  // upstream/rtl/VM2413/attacktable:179
  assign n23244 = n23245 ? n23243 : n23206;
  // upstream/rtl/VM2413/attacktable:179
  assign n23245 = clkena & n23227;
  // upstream/rtl/VM2413/attacktable:179
  assign n23246 = clkena & n23227;
  // upstream/rtl/VM2413/attacktable:179
  assign n23247 = clkena & n23227;
  // upstream/rtl/VM2413/attacktable:179
  assign n23248 = clkena & n23227;
  // upstream/rtl/VM2413/attacktable:206
  assign n23262 = {1'b0, ff_d2};
  // upstream/rtl/VM2413/attacktable:206
  assign n23264 = {1'b0, ff_d1};
  // upstream/rtl/VM2413/attacktable:206
  assign n23265 = n23262 - n23264;
  // upstream/rtl/VM2413/attacktable:208
  attack_table_mul_Brtl u_attack_table_mul (
    .i0(ff_w),
    .i1(w_sub),
    .o(u_attack_table_mul_n23266));
  // upstream/rtl/VM2413/attacktable:215
  assign n23270 = {1'b0, ff_d1};
  // upstream/rtl/VM2413/attacktable:215
  assign n23272 = {n23270, 6'b000000};
  // upstream/rtl/VM2413/attacktable:215
  assign n23273 = n23272 + w_mul;
  // upstream/rtl/VM2413/attacktable:143
  always @(posedge clk)
    n23275 <= n23244;
  // upstream/rtl/VM2413/attacktable:143
  always @(posedge clk)
    n23276 <= n23242;
  // upstream/rtl/VM2413/attacktable:143
  always @(posedge clk)
    n23277 <= n23239;
  // upstream/rtl/VM2413/attacktable:143
  always @(posedge clk)
    n23278 <= n23240;
  // upstream/rtl/VM2413/attacktable:143
  always @(posedge clk)
    n23279 <= n23226;
  initial
    n23279 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/attacktable:182
  reg [6:0] n23280[127:0] ; // memory
  initial begin
    n23280[127] = 7'b1111111;
    n23280[126] = 7'b1110101;
    n23280[125] = 7'b1101100;
    n23280[124] = 7'b1100010;
    n23280[123] = 7'b1011010;
    n23280[122] = 7'b1010100;
    n23280[121] = 7'b1010000;
    n23280[120] = 7'b1001011;
    n23280[119] = 7'b1001000;
    n23280[118] = 7'b1000101;
    n23280[117] = 7'b1000010;
    n23280[116] = 7'b1000000;
    n23280[115] = 7'b0111101;
    n23280[114] = 7'b0111011;
    n23280[113] = 7'b0111001;
    n23280[112] = 7'b0111000;
    n23280[111] = 7'b0110110;
    n23280[110] = 7'b0110100;
    n23280[109] = 7'b0110011;
    n23280[108] = 7'b0110001;
    n23280[107] = 7'b0110000;
    n23280[106] = 7'b0101111;
    n23280[105] = 7'b0101101;
    n23280[104] = 7'b0101100;
    n23280[103] = 7'b0101011;
    n23280[102] = 7'b0101010;
    n23280[101] = 7'b0101001;
    n23280[100] = 7'b0101000;
    n23280[99] = 7'b0100111;
    n23280[98] = 7'b0100110;
    n23280[97] = 7'b0100101;
    n23280[96] = 7'b0100100;
    n23280[95] = 7'b0100100;
    n23280[94] = 7'b0100011;
    n23280[93] = 7'b0100010;
    n23280[92] = 7'b0100001;
    n23280[91] = 7'b0100001;
    n23280[90] = 7'b0100000;
    n23280[89] = 7'b0011111;
    n23280[88] = 7'b0011110;
    n23280[87] = 7'b0011110;
    n23280[86] = 7'b0011101;
    n23280[85] = 7'b0011101;
    n23280[84] = 7'b0011100;
    n23280[83] = 7'b0011011;
    n23280[82] = 7'b0011011;
    n23280[81] = 7'b0011010;
    n23280[80] = 7'b0011010;
    n23280[79] = 7'b0011001;
    n23280[78] = 7'b0011000;
    n23280[77] = 7'b0011000;
    n23280[76] = 7'b0010111;
    n23280[75] = 7'b0010111;
    n23280[74] = 7'b0010110;
    n23280[73] = 7'b0010110;
    n23280[72] = 7'b0010101;
    n23280[71] = 7'b0010101;
    n23280[70] = 7'b0010101;
    n23280[69] = 7'b0010100;
    n23280[68] = 7'b0010100;
    n23280[67] = 7'b0010011;
    n23280[66] = 7'b0010011;
    n23280[65] = 7'b0010010;
    n23280[64] = 7'b0010010;
    n23280[63] = 7'b0010001;
    n23280[62] = 7'b0010001;
    n23280[61] = 7'b0010001;
    n23280[60] = 7'b0010000;
    n23280[59] = 7'b0010000;
    n23280[58] = 7'b0001111;
    n23280[57] = 7'b0001111;
    n23280[56] = 7'b0001111;
    n23280[55] = 7'b0001110;
    n23280[54] = 7'b0001110;
    n23280[53] = 7'b0001110;
    n23280[52] = 7'b0001101;
    n23280[51] = 7'b0001101;
    n23280[50] = 7'b0001101;
    n23280[49] = 7'b0001100;
    n23280[48] = 7'b0001100;
    n23280[47] = 7'b0001100;
    n23280[46] = 7'b0001011;
    n23280[45] = 7'b0001011;
    n23280[44] = 7'b0001011;
    n23280[43] = 7'b0001010;
    n23280[42] = 7'b0001010;
    n23280[41] = 7'b0001010;
    n23280[40] = 7'b0001001;
    n23280[39] = 7'b0001001;
    n23280[38] = 7'b0001001;
    n23280[37] = 7'b0001001;
    n23280[36] = 7'b0001000;
    n23280[35] = 7'b0001000;
    n23280[34] = 7'b0001000;
    n23280[33] = 7'b0000111;
    n23280[32] = 7'b0000111;
    n23280[31] = 7'b0000111;
    n23280[30] = 7'b0000111;
    n23280[29] = 7'b0000110;
    n23280[28] = 7'b0000110;
    n23280[27] = 7'b0000110;
    n23280[26] = 7'b0000110;
    n23280[25] = 7'b0000101;
    n23280[24] = 7'b0000101;
    n23280[23] = 7'b0000101;
    n23280[22] = 7'b0000100;
    n23280[21] = 7'b0000100;
    n23280[20] = 7'b0000100;
    n23280[19] = 7'b0000100;
    n23280[18] = 7'b0000100;
    n23280[17] = 7'b0000011;
    n23280[16] = 7'b0000011;
    n23280[15] = 7'b0000011;
    n23280[14] = 7'b0000011;
    n23280[13] = 7'b0000010;
    n23280[12] = 7'b0000010;
    n23280[11] = 7'b0000010;
    n23280[10] = 7'b0000010;
    n23280[9] = 7'b0000001;
    n23280[8] = 7'b0000001;
    n23280[7] = 7'b0000001;
    n23280[6] = 7'b0000001;
    n23280[5] = 7'b0000001;
    n23280[4] = 7'b0000000;
    n23280[3] = 7'b0000000;
    n23280[2] = 7'b0000000;
    n23280[1] = 7'b0000000;
    n23280[0] = 7'b0000000;
    end
  assign n23282 = n23280[w_addr2];
  assign n23283 = n23280[w_addr1];
  // upstream/rtl/VM2413/attacktable:183
  // upstream/rtl/VM2413/attacktable:182
endmodule
