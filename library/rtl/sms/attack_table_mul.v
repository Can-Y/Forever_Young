// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module attack_table_mul_Brtl
  (input  [7:0] i0,
   input  [7:0] i1,
   output [13:0] o);
  wire [16:0] w_mul;
  wire [8:0] n25138;
  wire [16:0] n25139;
  wire [16:0] n25140;
  wire [16:0] n25141;
  wire [13:0] n25142;
  assign o = n25142; //(module output)
  // upstream/rtl/VM2413/attacktable:51
  assign w_mul = n25141; // (signal)
  // upstream/rtl/VM2413/attacktable:54
  assign n25138 = {1'b0, i0};
  // upstream/rtl/VM2413/attacktable:54
  assign n25139 = {{8{n25138[8]}}, n25138}; // sext
  // upstream/rtl/VM2413/attacktable:54
  assign n25140 = {{9{i1[7]}}, i1}; // sext
  // upstream/rtl/VM2413/attacktable:54
  assign n25141 = $signed(n25139) * $signed(n25140); // smul
  // upstream/rtl/VM2413/attacktable:55
  assign n25142 = w_mul[15:2]; // extract
endmodule
