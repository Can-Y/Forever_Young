// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module voicerom_Brtl_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e
  (input  clk,
   input  [5:0] addr,
   output \data[am] ,
   output \data[pm] ,
   output \data[eg] ,
   output \data[kr] ,
   output [3:0] \data[ml] ,
   output [1:0] \data[kl] ,
   output [5:0] \data[tl] ,
   output \data[wf] ,
   output [2:0] \data[fb] ,
   output [3:0] \data[ar] ,
   output [3:0] \data[dr] ,
   output [3:0] \data[sl] ,
   output [3:0] \data[rr] );
  wire n25090;
  wire n25091;
  wire n25092;
  wire n25093;
  wire [3:0] n25094;
  wire [1:0] n25095;
  wire [5:0] n25096;
  wire n25097;
  wire [2:0] n25098;
  wire [3:0] n25099;
  wire [3:0] n25100;
  wire [3:0] n25101;
  wire [3:0] n25102;
  wire n25116;
  wire n25117;
  wire n25118;
  wire n25119;
  wire [3:0] n25120;
  wire [1:0] n25121;
  wire [5:0] n25122;
  wire n25123;
  wire [2:0] n25124;
  wire [3:0] n25125;
  wire [3:0] n25126;
  wire [3:0] n25127;
  wire [3:0] n25128;
  wire [35:0] n25129;
  reg [35:0] n25132;
  wire [35:0] n25135; // mem_rd
  assign \data[am]  = n25090; //(module output)
  assign \data[pm]  = n25091; //(module output)
  assign \data[eg]  = n25092; //(module output)
  assign \data[kr]  = n25093; //(module output)
  assign \data[ml]  = n25094; //(module output)
  assign \data[kl]  = n25095; //(module output)
  assign \data[tl]  = n25096; //(module output)
  assign \data[wf]  = n25097; //(module output)
  assign \data[fb]  = n25098; //(module output)
  assign \data[ar]  = n25099; //(module output)
  assign \data[dr]  = n25100; //(module output)
  assign \data[sl]  = n25101; //(module output)
  assign \data[rr]  = n25102; //(module output)
  // port/rtl/VM2413/voicerom:38
  assign n25090 = n25132[0]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25091 = n25132[1]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25092 = n25132[2]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25093 = n25132[3]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25094 = n25132[7:4]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25095 = n25132[9:8]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25096 = n25132[15:10]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25097 = n25132[16]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25098 = n25132[19:17]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25099 = n25132[23:20]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25100 = n25132[27:24]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25101 = n25132[31:28]; // extract
  // port/rtl/VM2413/voicerom:38
  assign n25102 = n25132[35:32]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n25116 = n25135[35]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n25117 = n25135[34]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n25118 = n25135[33]; // extract
  // upstream/rtl/VM2413/vm2413:186
  assign n25119 = n25135[32]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n25120 = n25135[31:28]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n25121 = n25135[27:26]; // extract
  // upstream/rtl/VM2413/vm2413:187
  assign n25122 = n25135[25:20]; // extract
  // upstream/rtl/VM2413/vm2413:188
  assign n25123 = n25135[19]; // extract
  // upstream/rtl/VM2413/vm2413:188
  assign n25124 = n25135[18:16]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n25125 = n25135[15:12]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n25126 = n25135[11:8]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n25127 = n25135[7:4]; // extract
  // upstream/rtl/VM2413/vm2413:189
  assign n25128 = n25135[3:0]; // extract
  // upstream/rtl/VM2413/vm2413:185
  assign n25129 = {n25128, n25127, n25126, n25125, n25124, n25123, n25122, n25121, n25120, n25119, n25118, n25117, n25116};
  // port/rtl/VM2413/voicerom:187
  always @(posedge clk)
    n25132 <= n25129;
  // port/rtl/VM2413/voicerom:189
  reg [35:0] n25133[37:0] ; // memory
  initial begin
    n25133[37] = 36'b000000010000000000001010101001010101;
    n25133[36] = 36'b000001010000000000001111100001011001;
    n25133[35] = 36'b000000010000000000001101100001001000;
    n25133[34] = 36'b000000010000000000001100100010100111;
    n25133[33] = 36'b000000010000000000001111100001101101;
    n25133[32] = 36'b000000010001100011111101111101101010;
    n25133[31] = 36'b010000010000000000001110010000010011;
    n25133[30] = 36'b011000011000100100111111000101000000;
    n25133[29] = 36'b000000010000000000001001010100000010;
    n25133[28] = 36'b000000010101010100111100100100000011;
    n25133[27] = 36'b010100000000000000001111010101000010;
    n25133[26] = 36'b011000010000110001011100001000100000;
    n25133[25] = 36'b110000010000000000001111100000010010;
    n25133[24] = 36'b000101110010010001111111100000100010;
    n25133[23] = 36'b000000010000000010001110010000000100;
    n25133[22] = 36'b000100111000001100011111101000010000;
    n25133[21] = 36'b011000010000000010001111011100000111;
    n25133[20] = 36'b010000010000101110001000010101110001;
    n25133[19] = 36'b011000010000000000000110010100010111;
    n25133[18] = 36'b011000010001101101100110010000010000;
    n25133[17] = 36'b001000010000000010000111001000000111;
    n25133[16] = 36'b001000110010110101001010001000000000;
    n25133[15] = 36'b011000010000000000001000000100000111;
    n25133[14] = 36'b001000010001110101111000001000010000;
    n25133[13] = 36'b001000100000000000000111000100011000;
    n25133[12] = 36'b001100010001011001011110000000000000;
    n25133[11] = 36'b001000010000000000000111011000101000;
    n25133[10] = 36'b001100100001111001101110000000000000;
    n25133[9] = 36'b011000010000000000000110010000100111;
    n25133[8] = 36'b001100010000111001111010100001110000;
    n25133[7] = 36'b000000010000000000001100010000100011;
    n25133[6] = 36'b000100111001100100001111001000010001;
    n25133[5] = 36'b010000010000000000001111011100010011;
    n25133[4] = 36'b000100110001101011011101100000100011;
    n25133[3] = 36'b011000010000000010000111100000010111;
    n25133[2] = 36'b011100010001111001111101000000000000;
    n25133[1] = 36'b000000000000000000000000000000000000;
    n25133[0] = 36'b000000000000000000000000000000000000;
    end
  assign n25135 = n25133[addr];
  // port/rtl/VM2413/voicerom:189
endmodule
