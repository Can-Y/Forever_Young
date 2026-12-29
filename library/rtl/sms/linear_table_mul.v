// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module linear_table_mul_Brtl
  (input  [5:0] i0,
   input  [9:0] i1,
   output [9:0] o);
  wire [16:0] w_mul;
  wire [6:0] n25152;
  wire [16:0] n25153;
  wire [16:0] n25154;
  wire [16:0] n25155;
  wire [9:0] n25156;
  assign o = n25156; //(module output)
  // upstream/rtl/VM2413/lineartable:50
  assign w_mul = n25155; // (signal)
  // upstream/rtl/VM2413/lineartable:53
  assign n25152 = {1'b0, i0};
  // upstream/rtl/VM2413/lineartable:53
  assign n25153 = {{10{n25152[6]}}, n25152}; // sext
  // upstream/rtl/VM2413/lineartable:53
  assign n25154 = {{7{i1[9]}}, i1}; // sext
  // upstream/rtl/VM2413/lineartable:53
  assign n25155 = $signed(n25153) * $signed(n25154); // smul
  // upstream/rtl/VM2413/lineartable:54
  assign n25156 = w_mul[15:6]; // extract
endmodule
