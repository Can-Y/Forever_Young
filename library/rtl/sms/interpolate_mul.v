// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module interpolate_mul_Brtl
  (input  [8:0] i0,
   input  [11:0] i1,
   output [13:0] o);
  wire [21:0] w_mul;
  wire [9:0] n25145;
  wire [21:0] n25146;
  wire [21:0] n25147;
  wire [21:0] n25148;
  wire [13:0] n25149;
  assign o = n25149; //(module output)
  // upstream/rtl/VM2413/sinetable:50
  assign w_mul = n25148; // (signal)
  // upstream/rtl/VM2413/sinetable:53
  assign n25145 = {1'b0, i0};
  // upstream/rtl/VM2413/sinetable:53
  assign n25146 = {{12{n25145[9]}}, n25145}; // sext
  // upstream/rtl/VM2413/sinetable:53
  assign n25147 = {{10{i1[11]}}, i1}; // sext
  // upstream/rtl/VM2413/sinetable:53
  assign n25148 = $signed(n25146) * $signed(n25147); // smul
  // upstream/rtl/VM2413/sinetable:54
  assign n25149 = w_mul[20:7]; // extract
endmodule
