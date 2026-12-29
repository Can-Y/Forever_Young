// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module lineartable_Brtl
  (input  clk,
   input  reset,
   input  [13:0] addr,
   output \data[sign] ,
   output [8:0] \data[value] );
  wire n24919;
  wire [8:0] n24920;
  wire ff_sign;
  wire [5:0] ff_weight;
  wire [8:0] ff_data0;
  wire [8:0] ff_data1;
  wire [6:0] w_addr1;
  wire [9:0] w_sub;
  wire [9:0] w_mul;
  wire [9:0] w_inter;
  wire [6:0] n24921;
  wire [6:0] n24923;
  wire [6:0] n24924;
  wire n24926;
  wire [6:0] n24927;
  wire [6:0] n24932;
  wire n24950;
  wire [5:0] n24951;
  wire [9:0] n24956;
  wire [9:0] n24958;
  wire [9:0] n24959;
  wire [9:0] u_linear_table_mul_n24960;
  wire [9:0] n24964;
  wire [9:0] n24965;
  wire [8:0] n24969;
  wire [9:0] n24970;
  reg [9:0] n24974;
  reg n24975;
  reg [5:0] n24976;
  reg [8:0] n24982; // mem_rd
  reg [8:0] n24984; // mem_rd
  assign \data[sign]  = n24919; //(module output)
  assign \data[value]  = n24920; //(module output)
  // upstream/rtl/VM2413/lineartable:63
  assign n24919 = n24974[0]; // extract
  // upstream/rtl/VM2413/lineartable:63
  assign n24920 = n24974[9:1]; // extract
  // upstream/rtl/VM2413/lineartable:118
  assign ff_sign = n24975; // (signal)
  // upstream/rtl/VM2413/lineartable:119
  assign ff_weight = n24976; // (signal)
  // upstream/rtl/VM2413/lineartable:120
  assign ff_data0 = n24984; // (signal)
  // upstream/rtl/VM2413/lineartable:121
  assign ff_data1 = n24982; // (signal)
  // upstream/rtl/VM2413/lineartable:123
  assign w_addr1 = n24927; // (signal)
  // upstream/rtl/VM2413/lineartable:125
  assign w_sub = n24959; // (signal)
  // upstream/rtl/VM2413/lineartable:126
  assign w_mul = u_linear_table_mul_n24960; // (signal)
  // upstream/rtl/VM2413/lineartable:127
  assign w_inter = n24965; // (signal)
  // upstream/rtl/VM2413/lineartable:129
  assign n24921 = addr[12:6]; // extract
  // upstream/rtl/VM2413/lineartable:129
  assign n24923 = n24921 + 7'b0000001;
  // upstream/rtl/VM2413/lineartable:129
  assign n24924 = addr[12:6]; // extract
  // upstream/rtl/VM2413/lineartable:129
  assign n24926 = n24924 != 7'b1111111;
  // upstream/rtl/VM2413/lineartable:129
  assign n24927 = n24926 ? n24923 : 7'b1111111;
  // upstream/rtl/VM2413/lineartable:136
  assign n24932 = addr[12:6]; // extract
  // upstream/rtl/VM2413/lineartable:144
  assign n24950 = addr[13]; // extract
  // upstream/rtl/VM2413/lineartable:145
  assign n24951 = addr[5:0]; // extract
  // upstream/rtl/VM2413/lineartable:151
  assign n24956 = {1'b0, ff_data1};
  // upstream/rtl/VM2413/lineartable:151
  assign n24958 = {1'b0, ff_data0};
  // upstream/rtl/VM2413/lineartable:151
  assign n24959 = n24956 - n24958;
  // upstream/rtl/VM2413/lineartable:153
  linear_table_mul_Brtl u_linear_table_mul (
    .i0(ff_weight),
    .i1(w_sub),
    .o(u_linear_table_mul_n24960));
  // upstream/rtl/VM2413/lineartable:160
  assign n24964 = {1'b0, ff_data0};
  // upstream/rtl/VM2413/lineartable:160
  assign n24965 = n24964 + w_mul;
  // upstream/rtl/VM2413/lineartable:167
  assign n24969 = w_inter[8:0]; // extract
  // upstream/rtl/VM2413/lineartable:165
  assign n24970 = {n24969, ff_sign};
  // upstream/rtl/VM2413/lineartable:164
  always @(posedge clk)
    n24974 <= n24970;
  // upstream/rtl/VM2413/lineartable:143
  always @(posedge clk)
    n24975 <= n24950;
  // upstream/rtl/VM2413/lineartable:143
  always @(posedge clk)
    n24976 <= n24951;
  // upstream/rtl/VM2413/lineartable:136
  reg [8:0] n24979[127:0] ; // memory
  initial begin
    n24979[127] = 9'b000000000;
    n24979[126] = 9'b000000010;
    n24979[125] = 9'b000000010;
    n24979[124] = 9'b000000010;
    n24979[123] = 9'b000000010;
    n24979[122] = 9'b000000010;
    n24979[121] = 9'b000000010;
    n24979[120] = 9'b000000010;
    n24979[119] = 9'b000000011;
    n24979[118] = 9'b000000011;
    n24979[117] = 9'b000000011;
    n24979[116] = 9'b000000011;
    n24979[115] = 9'b000000011;
    n24979[114] = 9'b000000011;
    n24979[113] = 9'b000000011;
    n24979[112] = 9'b000000100;
    n24979[111] = 9'b000000100;
    n24979[110] = 9'b000000100;
    n24979[109] = 9'b000000100;
    n24979[108] = 9'b000000100;
    n24979[107] = 9'b000000101;
    n24979[106] = 9'b000000101;
    n24979[105] = 9'b000000101;
    n24979[104] = 9'b000000101;
    n24979[103] = 9'b000000101;
    n24979[102] = 9'b000000110;
    n24979[101] = 9'b000000110;
    n24979[100] = 9'b000000110;
    n24979[99] = 9'b000000111;
    n24979[98] = 9'b000000111;
    n24979[97] = 9'b000000111;
    n24979[96] = 9'b000001000;
    n24979[95] = 9'b000001000;
    n24979[94] = 9'b000001000;
    n24979[93] = 9'b000001001;
    n24979[92] = 9'b000001001;
    n24979[91] = 9'b000001010;
    n24979[90] = 9'b000001010;
    n24979[89] = 9'b000001010;
    n24979[88] = 9'b000001011;
    n24979[87] = 9'b000001011;
    n24979[86] = 9'b000001100;
    n24979[85] = 9'b000001101;
    n24979[84] = 9'b000001101;
    n24979[83] = 9'b000001110;
    n24979[82] = 9'b000001110;
    n24979[81] = 9'b000001111;
    n24979[80] = 9'b000010000;
    n24979[79] = 9'b000010000;
    n24979[78] = 9'b000010001;
    n24979[77] = 9'b000010010;
    n24979[76] = 9'b000010011;
    n24979[75] = 9'b000010100;
    n24979[74] = 9'b000010100;
    n24979[73] = 9'b000010101;
    n24979[72] = 9'b000010110;
    n24979[71] = 9'b000010111;
    n24979[70] = 9'b000011000;
    n24979[69] = 9'b000011001;
    n24979[68] = 9'b000011011;
    n24979[67] = 9'b000011100;
    n24979[66] = 9'b000011101;
    n24979[65] = 9'b000011110;
    n24979[64] = 9'b000100000;
    n24979[63] = 9'b000100001;
    n24979[62] = 9'b000100011;
    n24979[61] = 9'b000100100;
    n24979[60] = 9'b000100110;
    n24979[59] = 9'b000101000;
    n24979[58] = 9'b000101001;
    n24979[57] = 9'b000101011;
    n24979[56] = 9'b000101101;
    n24979[55] = 9'b000101111;
    n24979[54] = 9'b000110001;
    n24979[53] = 9'b000110011;
    n24979[52] = 9'b000110110;
    n24979[51] = 9'b000111000;
    n24979[50] = 9'b000111011;
    n24979[49] = 9'b000111101;
    n24979[48] = 9'b001000000;
    n24979[47] = 9'b001000011;
    n24979[46] = 9'b001000110;
    n24979[45] = 9'b001001001;
    n24979[44] = 9'b001001100;
    n24979[43] = 9'b001001111;
    n24979[42] = 9'b001010011;
    n24979[41] = 9'b001010111;
    n24979[40] = 9'b001011010;
    n24979[39] = 9'b001011110;
    n24979[38] = 9'b001100011;
    n24979[37] = 9'b001100111;
    n24979[36] = 9'b001101011;
    n24979[35] = 9'b001110000;
    n24979[34] = 9'b001110101;
    n24979[33] = 9'b001111010;
    n24979[32] = 9'b010000000;
    n24979[31] = 9'b010000110;
    n24979[30] = 9'b010001011;
    n24979[29] = 9'b010010010;
    n24979[28] = 9'b010011000;
    n24979[27] = 9'b010011111;
    n24979[26] = 9'b010100110;
    n24979[25] = 9'b010101101;
    n24979[24] = 9'b010110101;
    n24979[23] = 9'b010111101;
    n24979[22] = 9'b011000101;
    n24979[21] = 9'b011001110;
    n24979[20] = 9'b011010111;
    n24979[19] = 9'b011100000;
    n24979[18] = 9'b011101010;
    n24979[17] = 9'b011110101;
    n24979[16] = 9'b100000000;
    n24979[15] = 9'b100001011;
    n24979[14] = 9'b100010111;
    n24979[13] = 9'b100100011;
    n24979[12] = 9'b100110000;
    n24979[11] = 9'b100111101;
    n24979[10] = 9'b101001011;
    n24979[9] = 9'b101011010;
    n24979[8] = 9'b101101001;
    n24979[7] = 9'b101111001;
    n24979[6] = 9'b110001010;
    n24979[5] = 9'b110011011;
    n24979[4] = 9'b110101101;
    n24979[3] = 9'b111000000;
    n24979[2] = 9'b111010100;
    n24979[1] = 9'b111101001;
    n24979[0] = 9'b111111111;
    end
  always @(posedge clk)
    if (1'b1)
      n24982 <= n24979[w_addr1];
  always @(posedge clk)
    if (1'b1)
      n24984 <= n24979[n24932];
  // upstream/rtl/VM2413/lineartable:137
  // upstream/rtl/VM2413/lineartable:137
endmodule
