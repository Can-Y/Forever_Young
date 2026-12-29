// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_ereg_0_4f4459a84a
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n31310;
  wire n31311;
  wire n31312;
  wire n31313;
  wire n31314;
  wire n31315;
  wire n31316;
  wire n31317;
  wire n31318;
  wire n31319;
  wire n31322;
  wire [7:0] n31323;
  wire [7:0] n31324;
  wire n31326;
  wire [7:0] n31329;
  wire n31333;
  wire n31334;
  wire n31335;
  wire n31337;
  wire n31338;
  wire n31339;
  wire n31341;
  wire n31342;
  wire n31343;
  wire n31345;
  wire n31346;
  wire n31347;
  wire n31349;
  wire n31350;
  wire n31351;
  wire n31353;
  wire n31354;
  wire n31355;
  wire n31357;
  wire n31358;
  wire n31359;
  wire n31361;
  wire n31362;
  wire n31363;
  wire [7:0] n31365;
  reg n31366;
  reg [7:0] n31367;
  assign bus_dout = n31365; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n31366; //(module output)
  // registerpackage:67
  assign dout_buffer = n31367;
  // registerpackage:69
  assign adri = 9'b100111111;
  // registerpackage:87
  assign n31310 = bus_adr == adri;
  // registerpackage:87
  assign n31311 = bus_wren & n31310;
  // registerpackage:89
  assign n31312 = bus_din[0];
  // registerpackage:89
  assign n31313 = bus_din[1];
  // registerpackage:89
  assign n31314 = bus_din[2];
  // registerpackage:89
  assign n31315 = bus_din[3];
  // registerpackage:89
  assign n31316 = bus_din[4];
  // registerpackage:89
  assign n31317 = bus_din[5];
  // registerpackage:89
  assign n31318 = bus_din[6];
  // registerpackage:89
  assign n31319 = bus_din[7];
  // registerpackage:87
  assign n31322 = n31311 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n31323 = {n31319, n31318, n31317, n31316, n31315, n31314, n31313, n31312};
  // registerpackage:87
  assign n31324 = n31311 ? n31323 : dout_buffer;
  // registerpackage:81
  assign n31326 = bus_rst ? 1'b0 : n31322;
  // registerpackage:81
  assign n31329 = bus_rst ? 8'b00000000 : n31324;
  // registerpackage:102
  assign n31333 = din[0];
  // registerpackage:102
  assign n31334 = bus_adr == adri;
  // registerpackage:102
  assign n31335 = n31334 ? n31333 : 1'b0;
  // registerpackage:102
  assign n31337 = din[1];
  // registerpackage:102
  assign n31338 = bus_adr == adri;
  // registerpackage:102
  assign n31339 = n31338 ? n31337 : 1'b0;
  // registerpackage:102
  assign n31341 = din[2];
  // registerpackage:102
  assign n31342 = bus_adr == adri;
  // registerpackage:102
  assign n31343 = n31342 ? n31341 : 1'b0;
  // registerpackage:102
  assign n31345 = din[3];
  // registerpackage:102
  assign n31346 = bus_adr == adri;
  // registerpackage:102
  assign n31347 = n31346 ? n31345 : 1'b0;
  // registerpackage:102
  assign n31349 = din[4];
  // registerpackage:102
  assign n31350 = bus_adr == adri;
  // registerpackage:102
  assign n31351 = n31350 ? n31349 : 1'b0;
  // registerpackage:102
  assign n31353 = din[5];
  // registerpackage:102
  assign n31354 = bus_adr == adri;
  // registerpackage:102
  assign n31355 = n31354 ? n31353 : 1'b0;
  // registerpackage:102
  assign n31357 = din[6];
  // registerpackage:102
  assign n31358 = bus_adr == adri;
  // registerpackage:102
  assign n31359 = n31358 ? n31357 : 1'b0;
  // registerpackage:102
  assign n31361 = din[7];
  // registerpackage:102
  assign n31362 = bus_adr == adri;
  // registerpackage:102
  assign n31363 = n31362 ? n31361 : 1'b0;
  // registerpackage:58
  assign n31365 = {n31363, n31359, n31355, n31351, n31347, n31343, n31339, n31335};
  // registerpackage:77
  always @(posedge clk)
    n31366 <= n31326;
  initial
    n31366 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n31367 <= n31329;
  initial
    n31367 = 8'b00000000;
endmodule

module lynx_ereg_0_39382516ab
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n31242;
  wire n31243;
  wire n31244;
  wire n31245;
  wire n31246;
  wire n31247;
  wire n31248;
  wire n31249;
  wire n31250;
  wire n31251;
  wire n31254;
  wire [7:0] n31255;
  wire [7:0] n31256;
  wire n31258;
  wire [7:0] n31261;
  wire n31265;
  wire n31266;
  wire n31267;
  wire n31269;
  wire n31270;
  wire n31271;
  wire n31273;
  wire n31274;
  wire n31275;
  wire n31277;
  wire n31278;
  wire n31279;
  wire n31281;
  wire n31282;
  wire n31283;
  wire n31285;
  wire n31286;
  wire n31287;
  wire n31289;
  wire n31290;
  wire n31291;
  wire n31293;
  wire n31294;
  wire n31295;
  wire [7:0] n31297;
  reg n31298;
  reg [7:0] n31299;
  assign bus_dout = n31297; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n31298; //(module output)
  // registerpackage:67
  assign dout_buffer = n31299;
  // registerpackage:69
  assign adri = 9'b100111110;
  // registerpackage:87
  assign n31242 = bus_adr == adri;
  // registerpackage:87
  assign n31243 = bus_wren & n31242;
  // registerpackage:89
  assign n31244 = bus_din[0];
  // registerpackage:89
  assign n31245 = bus_din[1];
  // registerpackage:89
  assign n31246 = bus_din[2];
  // registerpackage:89
  assign n31247 = bus_din[3];
  // registerpackage:89
  assign n31248 = bus_din[4];
  // registerpackage:89
  assign n31249 = bus_din[5];
  // registerpackage:89
  assign n31250 = bus_din[6];
  // registerpackage:89
  assign n31251 = bus_din[7];
  // registerpackage:87
  assign n31254 = n31243 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n31255 = {n31251, n31250, n31249, n31248, n31247, n31246, n31245, n31244};
  // registerpackage:87
  assign n31256 = n31243 ? n31255 : dout_buffer;
  // registerpackage:81
  assign n31258 = bus_rst ? 1'b0 : n31254;
  // registerpackage:81
  assign n31261 = bus_rst ? 8'b00000000 : n31256;
  // registerpackage:102
  assign n31265 = din[0];
  // registerpackage:102
  assign n31266 = bus_adr == adri;
  // registerpackage:102
  assign n31267 = n31266 ? n31265 : 1'b0;
  // registerpackage:102
  assign n31269 = din[1];
  // registerpackage:102
  assign n31270 = bus_adr == adri;
  // registerpackage:102
  assign n31271 = n31270 ? n31269 : 1'b0;
  // registerpackage:102
  assign n31273 = din[2];
  // registerpackage:102
  assign n31274 = bus_adr == adri;
  // registerpackage:102
  assign n31275 = n31274 ? n31273 : 1'b0;
  // registerpackage:102
  assign n31277 = din[3];
  // registerpackage:102
  assign n31278 = bus_adr == adri;
  // registerpackage:102
  assign n31279 = n31278 ? n31277 : 1'b0;
  // registerpackage:102
  assign n31281 = din[4];
  // registerpackage:102
  assign n31282 = bus_adr == adri;
  // registerpackage:102
  assign n31283 = n31282 ? n31281 : 1'b0;
  // registerpackage:102
  assign n31285 = din[5];
  // registerpackage:102
  assign n31286 = bus_adr == adri;
  // registerpackage:102
  assign n31287 = n31286 ? n31285 : 1'b0;
  // registerpackage:102
  assign n31289 = din[6];
  // registerpackage:102
  assign n31290 = bus_adr == adri;
  // registerpackage:102
  assign n31291 = n31290 ? n31289 : 1'b0;
  // registerpackage:102
  assign n31293 = din[7];
  // registerpackage:102
  assign n31294 = bus_adr == adri;
  // registerpackage:102
  assign n31295 = n31294 ? n31293 : 1'b0;
  // registerpackage:58
  assign n31297 = {n31295, n31291, n31287, n31283, n31279, n31275, n31271, n31267};
  // registerpackage:77
  always @(posedge clk)
    n31298 <= n31258;
  initial
    n31298 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n31299 <= n31261;
  initial
    n31299 = 8'b00000000;
endmodule

module lynx_ereg_0_0bd79ff123
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n31174;
  wire n31175;
  wire n31176;
  wire n31177;
  wire n31178;
  wire n31179;
  wire n31180;
  wire n31181;
  wire n31182;
  wire n31183;
  wire n31186;
  wire [7:0] n31187;
  wire [7:0] n31188;
  wire n31190;
  wire [7:0] n31193;
  wire n31197;
  wire n31198;
  wire n31199;
  wire n31201;
  wire n31202;
  wire n31203;
  wire n31205;
  wire n31206;
  wire n31207;
  wire n31209;
  wire n31210;
  wire n31211;
  wire n31213;
  wire n31214;
  wire n31215;
  wire n31217;
  wire n31218;
  wire n31219;
  wire n31221;
  wire n31222;
  wire n31223;
  wire n31225;
  wire n31226;
  wire n31227;
  wire [7:0] n31229;
  reg n31230;
  reg [7:0] n31231;
  assign bus_dout = n31229; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n31230; //(module output)
  // registerpackage:67
  assign dout_buffer = n31231;
  // registerpackage:69
  assign adri = 9'b100111101;
  // registerpackage:87
  assign n31174 = bus_adr == adri;
  // registerpackage:87
  assign n31175 = bus_wren & n31174;
  // registerpackage:89
  assign n31176 = bus_din[0];
  // registerpackage:89
  assign n31177 = bus_din[1];
  // registerpackage:89
  assign n31178 = bus_din[2];
  // registerpackage:89
  assign n31179 = bus_din[3];
  // registerpackage:89
  assign n31180 = bus_din[4];
  // registerpackage:89
  assign n31181 = bus_din[5];
  // registerpackage:89
  assign n31182 = bus_din[6];
  // registerpackage:89
  assign n31183 = bus_din[7];
  // registerpackage:87
  assign n31186 = n31175 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n31187 = {n31183, n31182, n31181, n31180, n31179, n31178, n31177, n31176};
  // registerpackage:87
  assign n31188 = n31175 ? n31187 : dout_buffer;
  // registerpackage:81
  assign n31190 = bus_rst ? 1'b0 : n31186;
  // registerpackage:81
  assign n31193 = bus_rst ? 8'b00000000 : n31188;
  // registerpackage:102
  assign n31197 = din[0];
  // registerpackage:102
  assign n31198 = bus_adr == adri;
  // registerpackage:102
  assign n31199 = n31198 ? n31197 : 1'b0;
  // registerpackage:102
  assign n31201 = din[1];
  // registerpackage:102
  assign n31202 = bus_adr == adri;
  // registerpackage:102
  assign n31203 = n31202 ? n31201 : 1'b0;
  // registerpackage:102
  assign n31205 = din[2];
  // registerpackage:102
  assign n31206 = bus_adr == adri;
  // registerpackage:102
  assign n31207 = n31206 ? n31205 : 1'b0;
  // registerpackage:102
  assign n31209 = din[3];
  // registerpackage:102
  assign n31210 = bus_adr == adri;
  // registerpackage:102
  assign n31211 = n31210 ? n31209 : 1'b0;
  // registerpackage:102
  assign n31213 = din[4];
  // registerpackage:102
  assign n31214 = bus_adr == adri;
  // registerpackage:102
  assign n31215 = n31214 ? n31213 : 1'b0;
  // registerpackage:102
  assign n31217 = din[5];
  // registerpackage:102
  assign n31218 = bus_adr == adri;
  // registerpackage:102
  assign n31219 = n31218 ? n31217 : 1'b0;
  // registerpackage:102
  assign n31221 = din[6];
  // registerpackage:102
  assign n31222 = bus_adr == adri;
  // registerpackage:102
  assign n31223 = n31222 ? n31221 : 1'b0;
  // registerpackage:102
  assign n31225 = din[7];
  // registerpackage:102
  assign n31226 = bus_adr == adri;
  // registerpackage:102
  assign n31227 = n31226 ? n31225 : 1'b0;
  // registerpackage:58
  assign n31229 = {n31227, n31223, n31219, n31215, n31211, n31207, n31203, n31199};
  // registerpackage:77
  always @(posedge clk)
    n31230 <= n31190;
  initial
    n31230 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n31231 <= n31193;
  initial
    n31231 = 8'b00000000;
endmodule

module lynx_ereg_0_0396d05615
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n31106;
  wire n31107;
  wire n31108;
  wire n31109;
  wire n31110;
  wire n31111;
  wire n31112;
  wire n31113;
  wire n31114;
  wire n31115;
  wire n31118;
  wire [7:0] n31119;
  wire [7:0] n31120;
  wire n31122;
  wire [7:0] n31125;
  wire n31129;
  wire n31130;
  wire n31131;
  wire n31133;
  wire n31134;
  wire n31135;
  wire n31137;
  wire n31138;
  wire n31139;
  wire n31141;
  wire n31142;
  wire n31143;
  wire n31145;
  wire n31146;
  wire n31147;
  wire n31149;
  wire n31150;
  wire n31151;
  wire n31153;
  wire n31154;
  wire n31155;
  wire n31157;
  wire n31158;
  wire n31159;
  wire [7:0] n31161;
  reg n31162;
  reg [7:0] n31163;
  assign bus_dout = n31161; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n31162; //(module output)
  // registerpackage:67
  assign dout_buffer = n31163;
  // registerpackage:69
  assign adri = 9'b100111100;
  // registerpackage:87
  assign n31106 = bus_adr == adri;
  // registerpackage:87
  assign n31107 = bus_wren & n31106;
  // registerpackage:89
  assign n31108 = bus_din[0];
  // registerpackage:89
  assign n31109 = bus_din[1];
  // registerpackage:89
  assign n31110 = bus_din[2];
  // registerpackage:89
  assign n31111 = bus_din[3];
  // registerpackage:89
  assign n31112 = bus_din[4];
  // registerpackage:89
  assign n31113 = bus_din[5];
  // registerpackage:89
  assign n31114 = bus_din[6];
  // registerpackage:89
  assign n31115 = bus_din[7];
  // registerpackage:87
  assign n31118 = n31107 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n31119 = {n31115, n31114, n31113, n31112, n31111, n31110, n31109, n31108};
  // registerpackage:87
  assign n31120 = n31107 ? n31119 : dout_buffer;
  // registerpackage:81
  assign n31122 = bus_rst ? 1'b0 : n31118;
  // registerpackage:81
  assign n31125 = bus_rst ? 8'b00000000 : n31120;
  // registerpackage:102
  assign n31129 = din[0];
  // registerpackage:102
  assign n31130 = bus_adr == adri;
  // registerpackage:102
  assign n31131 = n31130 ? n31129 : 1'b0;
  // registerpackage:102
  assign n31133 = din[1];
  // registerpackage:102
  assign n31134 = bus_adr == adri;
  // registerpackage:102
  assign n31135 = n31134 ? n31133 : 1'b0;
  // registerpackage:102
  assign n31137 = din[2];
  // registerpackage:102
  assign n31138 = bus_adr == adri;
  // registerpackage:102
  assign n31139 = n31138 ? n31137 : 1'b0;
  // registerpackage:102
  assign n31141 = din[3];
  // registerpackage:102
  assign n31142 = bus_adr == adri;
  // registerpackage:102
  assign n31143 = n31142 ? n31141 : 1'b0;
  // registerpackage:102
  assign n31145 = din[4];
  // registerpackage:102
  assign n31146 = bus_adr == adri;
  // registerpackage:102
  assign n31147 = n31146 ? n31145 : 1'b0;
  // registerpackage:102
  assign n31149 = din[5];
  // registerpackage:102
  assign n31150 = bus_adr == adri;
  // registerpackage:102
  assign n31151 = n31150 ? n31149 : 1'b0;
  // registerpackage:102
  assign n31153 = din[6];
  // registerpackage:102
  assign n31154 = bus_adr == adri;
  // registerpackage:102
  assign n31155 = n31154 ? n31153 : 1'b0;
  // registerpackage:102
  assign n31157 = din[7];
  // registerpackage:102
  assign n31158 = bus_adr == adri;
  // registerpackage:102
  assign n31159 = n31158 ? n31157 : 1'b0;
  // registerpackage:58
  assign n31161 = {n31159, n31155, n31151, n31147, n31143, n31139, n31135, n31131};
  // registerpackage:77
  always @(posedge clk)
    n31162 <= n31122;
  initial
    n31162 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n31163 <= n31125;
  initial
    n31163 = 8'b00000000;
endmodule

module lynx_ereg_0_0efa4031ed
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n31038;
  wire n31039;
  wire n31040;
  wire n31041;
  wire n31042;
  wire n31043;
  wire n31044;
  wire n31045;
  wire n31046;
  wire n31047;
  wire n31050;
  wire [7:0] n31051;
  wire [7:0] n31052;
  wire n31054;
  wire [7:0] n31057;
  wire n31061;
  wire n31062;
  wire n31063;
  wire n31065;
  wire n31066;
  wire n31067;
  wire n31069;
  wire n31070;
  wire n31071;
  wire n31073;
  wire n31074;
  wire n31075;
  wire n31077;
  wire n31078;
  wire n31079;
  wire n31081;
  wire n31082;
  wire n31083;
  wire n31085;
  wire n31086;
  wire n31087;
  wire n31089;
  wire n31090;
  wire n31091;
  wire [7:0] n31093;
  reg n31094;
  reg [7:0] n31095;
  assign bus_dout = n31093; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n31094; //(module output)
  // registerpackage:67
  assign dout_buffer = n31095;
  // registerpackage:69
  assign adri = 9'b100111011;
  // registerpackage:87
  assign n31038 = bus_adr == adri;
  // registerpackage:87
  assign n31039 = bus_wren & n31038;
  // registerpackage:89
  assign n31040 = bus_din[0];
  // registerpackage:89
  assign n31041 = bus_din[1];
  // registerpackage:89
  assign n31042 = bus_din[2];
  // registerpackage:89
  assign n31043 = bus_din[3];
  // registerpackage:89
  assign n31044 = bus_din[4];
  // registerpackage:89
  assign n31045 = bus_din[5];
  // registerpackage:89
  assign n31046 = bus_din[6];
  // registerpackage:89
  assign n31047 = bus_din[7];
  // registerpackage:87
  assign n31050 = n31039 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n31051 = {n31047, n31046, n31045, n31044, n31043, n31042, n31041, n31040};
  // registerpackage:87
  assign n31052 = n31039 ? n31051 : dout_buffer;
  // registerpackage:81
  assign n31054 = bus_rst ? 1'b0 : n31050;
  // registerpackage:81
  assign n31057 = bus_rst ? 8'b00000000 : n31052;
  // registerpackage:102
  assign n31061 = din[0];
  // registerpackage:102
  assign n31062 = bus_adr == adri;
  // registerpackage:102
  assign n31063 = n31062 ? n31061 : 1'b0;
  // registerpackage:102
  assign n31065 = din[1];
  // registerpackage:102
  assign n31066 = bus_adr == adri;
  // registerpackage:102
  assign n31067 = n31066 ? n31065 : 1'b0;
  // registerpackage:102
  assign n31069 = din[2];
  // registerpackage:102
  assign n31070 = bus_adr == adri;
  // registerpackage:102
  assign n31071 = n31070 ? n31069 : 1'b0;
  // registerpackage:102
  assign n31073 = din[3];
  // registerpackage:102
  assign n31074 = bus_adr == adri;
  // registerpackage:102
  assign n31075 = n31074 ? n31073 : 1'b0;
  // registerpackage:102
  assign n31077 = din[4];
  // registerpackage:102
  assign n31078 = bus_adr == adri;
  // registerpackage:102
  assign n31079 = n31078 ? n31077 : 1'b0;
  // registerpackage:102
  assign n31081 = din[5];
  // registerpackage:102
  assign n31082 = bus_adr == adri;
  // registerpackage:102
  assign n31083 = n31082 ? n31081 : 1'b0;
  // registerpackage:102
  assign n31085 = din[6];
  // registerpackage:102
  assign n31086 = bus_adr == adri;
  // registerpackage:102
  assign n31087 = n31086 ? n31085 : 1'b0;
  // registerpackage:102
  assign n31089 = din[7];
  // registerpackage:102
  assign n31090 = bus_adr == adri;
  // registerpackage:102
  assign n31091 = n31090 ? n31089 : 1'b0;
  // registerpackage:58
  assign n31093 = {n31091, n31087, n31083, n31079, n31075, n31071, n31067, n31063};
  // registerpackage:77
  always @(posedge clk)
    n31094 <= n31054;
  initial
    n31094 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n31095 <= n31057;
  initial
    n31095 = 8'b00000000;
endmodule

module lynx_ereg_0_c43dd8122a
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n30970;
  wire n30971;
  wire n30972;
  wire n30973;
  wire n30974;
  wire n30975;
  wire n30976;
  wire n30977;
  wire n30978;
  wire n30979;
  wire n30982;
  wire [7:0] n30983;
  wire [7:0] n30984;
  wire n30986;
  wire [7:0] n30989;
  wire n30993;
  wire n30994;
  wire n30995;
  wire n30997;
  wire n30998;
  wire n30999;
  wire n31001;
  wire n31002;
  wire n31003;
  wire n31005;
  wire n31006;
  wire n31007;
  wire n31009;
  wire n31010;
  wire n31011;
  wire n31013;
  wire n31014;
  wire n31015;
  wire n31017;
  wire n31018;
  wire n31019;
  wire n31021;
  wire n31022;
  wire n31023;
  wire [7:0] n31025;
  reg n31026;
  reg [7:0] n31027;
  assign bus_dout = n31025; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n31026; //(module output)
  // registerpackage:67
  assign dout_buffer = n31027;
  // registerpackage:69
  assign adri = 9'b100111010;
  // registerpackage:87
  assign n30970 = bus_adr == adri;
  // registerpackage:87
  assign n30971 = bus_wren & n30970;
  // registerpackage:89
  assign n30972 = bus_din[0];
  // registerpackage:89
  assign n30973 = bus_din[1];
  // registerpackage:89
  assign n30974 = bus_din[2];
  // registerpackage:89
  assign n30975 = bus_din[3];
  // registerpackage:89
  assign n30976 = bus_din[4];
  // registerpackage:89
  assign n30977 = bus_din[5];
  // registerpackage:89
  assign n30978 = bus_din[6];
  // registerpackage:89
  assign n30979 = bus_din[7];
  // registerpackage:87
  assign n30982 = n30971 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n30983 = {n30979, n30978, n30977, n30976, n30975, n30974, n30973, n30972};
  // registerpackage:87
  assign n30984 = n30971 ? n30983 : dout_buffer;
  // registerpackage:81
  assign n30986 = bus_rst ? 1'b0 : n30982;
  // registerpackage:81
  assign n30989 = bus_rst ? 8'b00000000 : n30984;
  // registerpackage:102
  assign n30993 = din[0];
  // registerpackage:102
  assign n30994 = bus_adr == adri;
  // registerpackage:102
  assign n30995 = n30994 ? n30993 : 1'b0;
  // registerpackage:102
  assign n30997 = din[1];
  // registerpackage:102
  assign n30998 = bus_adr == adri;
  // registerpackage:102
  assign n30999 = n30998 ? n30997 : 1'b0;
  // registerpackage:102
  assign n31001 = din[2];
  // registerpackage:102
  assign n31002 = bus_adr == adri;
  // registerpackage:102
  assign n31003 = n31002 ? n31001 : 1'b0;
  // registerpackage:102
  assign n31005 = din[3];
  // registerpackage:102
  assign n31006 = bus_adr == adri;
  // registerpackage:102
  assign n31007 = n31006 ? n31005 : 1'b0;
  // registerpackage:102
  assign n31009 = din[4];
  // registerpackage:102
  assign n31010 = bus_adr == adri;
  // registerpackage:102
  assign n31011 = n31010 ? n31009 : 1'b0;
  // registerpackage:102
  assign n31013 = din[5];
  // registerpackage:102
  assign n31014 = bus_adr == adri;
  // registerpackage:102
  assign n31015 = n31014 ? n31013 : 1'b0;
  // registerpackage:102
  assign n31017 = din[6];
  // registerpackage:102
  assign n31018 = bus_adr == adri;
  // registerpackage:102
  assign n31019 = n31018 ? n31017 : 1'b0;
  // registerpackage:102
  assign n31021 = din[7];
  // registerpackage:102
  assign n31022 = bus_adr == adri;
  // registerpackage:102
  assign n31023 = n31022 ? n31021 : 1'b0;
  // registerpackage:58
  assign n31025 = {n31023, n31019, n31015, n31011, n31007, n31003, n30999, n30995};
  // registerpackage:77
  always @(posedge clk)
    n31026 <= n30986;
  initial
    n31026 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n31027 <= n30989;
  initial
    n31027 = 8'b00000000;
endmodule

module lynx_ereg_0_e70447fa0c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n30902;
  wire n30903;
  wire n30904;
  wire n30905;
  wire n30906;
  wire n30907;
  wire n30908;
  wire n30909;
  wire n30910;
  wire n30911;
  wire n30914;
  wire [7:0] n30915;
  wire [7:0] n30916;
  wire n30918;
  wire [7:0] n30921;
  wire n30925;
  wire n30926;
  wire n30927;
  wire n30929;
  wire n30930;
  wire n30931;
  wire n30933;
  wire n30934;
  wire n30935;
  wire n30937;
  wire n30938;
  wire n30939;
  wire n30941;
  wire n30942;
  wire n30943;
  wire n30945;
  wire n30946;
  wire n30947;
  wire n30949;
  wire n30950;
  wire n30951;
  wire n30953;
  wire n30954;
  wire n30955;
  wire [7:0] n30957;
  reg n30958;
  reg [7:0] n30959;
  assign bus_dout = n30957; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n30958; //(module output)
  // registerpackage:67
  assign dout_buffer = n30959;
  // registerpackage:69
  assign adri = 9'b100111001;
  // registerpackage:87
  assign n30902 = bus_adr == adri;
  // registerpackage:87
  assign n30903 = bus_wren & n30902;
  // registerpackage:89
  assign n30904 = bus_din[0];
  // registerpackage:89
  assign n30905 = bus_din[1];
  // registerpackage:89
  assign n30906 = bus_din[2];
  // registerpackage:89
  assign n30907 = bus_din[3];
  // registerpackage:89
  assign n30908 = bus_din[4];
  // registerpackage:89
  assign n30909 = bus_din[5];
  // registerpackage:89
  assign n30910 = bus_din[6];
  // registerpackage:89
  assign n30911 = bus_din[7];
  // registerpackage:87
  assign n30914 = n30903 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n30915 = {n30911, n30910, n30909, n30908, n30907, n30906, n30905, n30904};
  // registerpackage:87
  assign n30916 = n30903 ? n30915 : dout_buffer;
  // registerpackage:81
  assign n30918 = bus_rst ? 1'b0 : n30914;
  // registerpackage:81
  assign n30921 = bus_rst ? 8'b00000000 : n30916;
  // registerpackage:102
  assign n30925 = din[0];
  // registerpackage:102
  assign n30926 = bus_adr == adri;
  // registerpackage:102
  assign n30927 = n30926 ? n30925 : 1'b0;
  // registerpackage:102
  assign n30929 = din[1];
  // registerpackage:102
  assign n30930 = bus_adr == adri;
  // registerpackage:102
  assign n30931 = n30930 ? n30929 : 1'b0;
  // registerpackage:102
  assign n30933 = din[2];
  // registerpackage:102
  assign n30934 = bus_adr == adri;
  // registerpackage:102
  assign n30935 = n30934 ? n30933 : 1'b0;
  // registerpackage:102
  assign n30937 = din[3];
  // registerpackage:102
  assign n30938 = bus_adr == adri;
  // registerpackage:102
  assign n30939 = n30938 ? n30937 : 1'b0;
  // registerpackage:102
  assign n30941 = din[4];
  // registerpackage:102
  assign n30942 = bus_adr == adri;
  // registerpackage:102
  assign n30943 = n30942 ? n30941 : 1'b0;
  // registerpackage:102
  assign n30945 = din[5];
  // registerpackage:102
  assign n30946 = bus_adr == adri;
  // registerpackage:102
  assign n30947 = n30946 ? n30945 : 1'b0;
  // registerpackage:102
  assign n30949 = din[6];
  // registerpackage:102
  assign n30950 = bus_adr == adri;
  // registerpackage:102
  assign n30951 = n30950 ? n30949 : 1'b0;
  // registerpackage:102
  assign n30953 = din[7];
  // registerpackage:102
  assign n30954 = bus_adr == adri;
  // registerpackage:102
  assign n30955 = n30954 ? n30953 : 1'b0;
  // registerpackage:58
  assign n30957 = {n30955, n30951, n30947, n30943, n30939, n30935, n30931, n30927};
  // registerpackage:77
  always @(posedge clk)
    n30958 <= n30918;
  initial
    n30958 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n30959 <= n30921;
  initial
    n30959 = 8'b00000000;
endmodule

module lynx_ereg_0_7b1d04a2f5
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n30834;
  wire n30835;
  wire n30836;
  wire n30837;
  wire n30838;
  wire n30839;
  wire n30840;
  wire n30841;
  wire n30842;
  wire n30843;
  wire n30846;
  wire [7:0] n30847;
  wire [7:0] n30848;
  wire n30850;
  wire [7:0] n30853;
  wire n30857;
  wire n30858;
  wire n30859;
  wire n30861;
  wire n30862;
  wire n30863;
  wire n30865;
  wire n30866;
  wire n30867;
  wire n30869;
  wire n30870;
  wire n30871;
  wire n30873;
  wire n30874;
  wire n30875;
  wire n30877;
  wire n30878;
  wire n30879;
  wire n30881;
  wire n30882;
  wire n30883;
  wire n30885;
  wire n30886;
  wire n30887;
  wire [7:0] n30889;
  reg n30890;
  reg [7:0] n30891;
  assign bus_dout = n30889; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n30890; //(module output)
  // registerpackage:67
  assign dout_buffer = n30891;
  // registerpackage:69
  assign adri = 9'b100111000;
  // registerpackage:87
  assign n30834 = bus_adr == adri;
  // registerpackage:87
  assign n30835 = bus_wren & n30834;
  // registerpackage:89
  assign n30836 = bus_din[0];
  // registerpackage:89
  assign n30837 = bus_din[1];
  // registerpackage:89
  assign n30838 = bus_din[2];
  // registerpackage:89
  assign n30839 = bus_din[3];
  // registerpackage:89
  assign n30840 = bus_din[4];
  // registerpackage:89
  assign n30841 = bus_din[5];
  // registerpackage:89
  assign n30842 = bus_din[6];
  // registerpackage:89
  assign n30843 = bus_din[7];
  // registerpackage:87
  assign n30846 = n30835 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n30847 = {n30843, n30842, n30841, n30840, n30839, n30838, n30837, n30836};
  // registerpackage:87
  assign n30848 = n30835 ? n30847 : dout_buffer;
  // registerpackage:81
  assign n30850 = bus_rst ? 1'b0 : n30846;
  // registerpackage:81
  assign n30853 = bus_rst ? 8'b00000000 : n30848;
  // registerpackage:102
  assign n30857 = din[0];
  // registerpackage:102
  assign n30858 = bus_adr == adri;
  // registerpackage:102
  assign n30859 = n30858 ? n30857 : 1'b0;
  // registerpackage:102
  assign n30861 = din[1];
  // registerpackage:102
  assign n30862 = bus_adr == adri;
  // registerpackage:102
  assign n30863 = n30862 ? n30861 : 1'b0;
  // registerpackage:102
  assign n30865 = din[2];
  // registerpackage:102
  assign n30866 = bus_adr == adri;
  // registerpackage:102
  assign n30867 = n30866 ? n30865 : 1'b0;
  // registerpackage:102
  assign n30869 = din[3];
  // registerpackage:102
  assign n30870 = bus_adr == adri;
  // registerpackage:102
  assign n30871 = n30870 ? n30869 : 1'b0;
  // registerpackage:102
  assign n30873 = din[4];
  // registerpackage:102
  assign n30874 = bus_adr == adri;
  // registerpackage:102
  assign n30875 = n30874 ? n30873 : 1'b0;
  // registerpackage:102
  assign n30877 = din[5];
  // registerpackage:102
  assign n30878 = bus_adr == adri;
  // registerpackage:102
  assign n30879 = n30878 ? n30877 : 1'b0;
  // registerpackage:102
  assign n30881 = din[6];
  // registerpackage:102
  assign n30882 = bus_adr == adri;
  // registerpackage:102
  assign n30883 = n30882 ? n30881 : 1'b0;
  // registerpackage:102
  assign n30885 = din[7];
  // registerpackage:102
  assign n30886 = bus_adr == adri;
  // registerpackage:102
  assign n30887 = n30886 ? n30885 : 1'b0;
  // registerpackage:58
  assign n30889 = {n30887, n30883, n30879, n30875, n30871, n30867, n30863, n30859};
  // registerpackage:77
  always @(posedge clk)
    n30890 <= n30850;
  initial
    n30890 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n30891 <= n30853;
  initial
    n30891 = 8'b00000000;
endmodule

module lynx_ereg_0_64ebc37c09
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n30468;
  wire n30469;
  wire n30470;
  wire n30471;
  wire n30472;
  wire n30473;
  wire n30474;
  wire n30475;
  wire n30476;
  wire n30477;
  wire n30480;
  wire [7:0] n30481;
  wire [7:0] n30482;
  wire n30484;
  wire [7:0] n30487;
  wire n30491;
  wire n30492;
  wire n30493;
  wire n30495;
  wire n30496;
  wire n30497;
  wire n30499;
  wire n30500;
  wire n30501;
  wire n30503;
  wire n30504;
  wire n30505;
  wire n30507;
  wire n30508;
  wire n30509;
  wire n30511;
  wire n30512;
  wire n30513;
  wire n30515;
  wire n30516;
  wire n30517;
  wire n30519;
  wire n30520;
  wire n30521;
  wire [7:0] n30523;
  reg n30524;
  reg [7:0] n30525;
  assign bus_dout = n30523; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n30524; //(module output)
  // registerpackage:67
  assign dout_buffer = n30525;
  // registerpackage:69
  assign adri = 9'b100110111;
  // registerpackage:87
  assign n30468 = bus_adr == adri;
  // registerpackage:87
  assign n30469 = bus_wren & n30468;
  // registerpackage:89
  assign n30470 = bus_din[0];
  // registerpackage:89
  assign n30471 = bus_din[1];
  // registerpackage:89
  assign n30472 = bus_din[2];
  // registerpackage:89
  assign n30473 = bus_din[3];
  // registerpackage:89
  assign n30474 = bus_din[4];
  // registerpackage:89
  assign n30475 = bus_din[5];
  // registerpackage:89
  assign n30476 = bus_din[6];
  // registerpackage:89
  assign n30477 = bus_din[7];
  // registerpackage:87
  assign n30480 = n30469 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n30481 = {n30477, n30476, n30475, n30474, n30473, n30472, n30471, n30470};
  // registerpackage:87
  assign n30482 = n30469 ? n30481 : dout_buffer;
  // registerpackage:81
  assign n30484 = bus_rst ? 1'b0 : n30480;
  // registerpackage:81
  assign n30487 = bus_rst ? 8'b00000000 : n30482;
  // registerpackage:102
  assign n30491 = din[0];
  // registerpackage:102
  assign n30492 = bus_adr == adri;
  // registerpackage:102
  assign n30493 = n30492 ? n30491 : 1'b0;
  // registerpackage:102
  assign n30495 = din[1];
  // registerpackage:102
  assign n30496 = bus_adr == adri;
  // registerpackage:102
  assign n30497 = n30496 ? n30495 : 1'b0;
  // registerpackage:102
  assign n30499 = din[2];
  // registerpackage:102
  assign n30500 = bus_adr == adri;
  // registerpackage:102
  assign n30501 = n30500 ? n30499 : 1'b0;
  // registerpackage:102
  assign n30503 = din[3];
  // registerpackage:102
  assign n30504 = bus_adr == adri;
  // registerpackage:102
  assign n30505 = n30504 ? n30503 : 1'b0;
  // registerpackage:102
  assign n30507 = din[4];
  // registerpackage:102
  assign n30508 = bus_adr == adri;
  // registerpackage:102
  assign n30509 = n30508 ? n30507 : 1'b0;
  // registerpackage:102
  assign n30511 = din[5];
  // registerpackage:102
  assign n30512 = bus_adr == adri;
  // registerpackage:102
  assign n30513 = n30512 ? n30511 : 1'b0;
  // registerpackage:102
  assign n30515 = din[6];
  // registerpackage:102
  assign n30516 = bus_adr == adri;
  // registerpackage:102
  assign n30517 = n30516 ? n30515 : 1'b0;
  // registerpackage:102
  assign n30519 = din[7];
  // registerpackage:102
  assign n30520 = bus_adr == adri;
  // registerpackage:102
  assign n30521 = n30520 ? n30519 : 1'b0;
  // registerpackage:58
  assign n30523 = {n30521, n30517, n30513, n30509, n30505, n30501, n30497, n30493};
  // registerpackage:77
  always @(posedge clk)
    n30524 <= n30484;
  initial
    n30524 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n30525 <= n30487;
  initial
    n30525 = 8'b00000000;
endmodule

module lynx_ereg_0_28d0dd0c2c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n30400;
  wire n30401;
  wire n30402;
  wire n30403;
  wire n30404;
  wire n30405;
  wire n30406;
  wire n30407;
  wire n30408;
  wire n30409;
  wire n30412;
  wire [7:0] n30413;
  wire [7:0] n30414;
  wire n30416;
  wire [7:0] n30419;
  wire n30423;
  wire n30424;
  wire n30425;
  wire n30427;
  wire n30428;
  wire n30429;
  wire n30431;
  wire n30432;
  wire n30433;
  wire n30435;
  wire n30436;
  wire n30437;
  wire n30439;
  wire n30440;
  wire n30441;
  wire n30443;
  wire n30444;
  wire n30445;
  wire n30447;
  wire n30448;
  wire n30449;
  wire n30451;
  wire n30452;
  wire n30453;
  wire [7:0] n30455;
  reg n30456;
  reg [7:0] n30457;
  assign bus_dout = n30455; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n30456; //(module output)
  // registerpackage:67
  assign dout_buffer = n30457;
  // registerpackage:69
  assign adri = 9'b100110110;
  // registerpackage:87
  assign n30400 = bus_adr == adri;
  // registerpackage:87
  assign n30401 = bus_wren & n30400;
  // registerpackage:89
  assign n30402 = bus_din[0];
  // registerpackage:89
  assign n30403 = bus_din[1];
  // registerpackage:89
  assign n30404 = bus_din[2];
  // registerpackage:89
  assign n30405 = bus_din[3];
  // registerpackage:89
  assign n30406 = bus_din[4];
  // registerpackage:89
  assign n30407 = bus_din[5];
  // registerpackage:89
  assign n30408 = bus_din[6];
  // registerpackage:89
  assign n30409 = bus_din[7];
  // registerpackage:87
  assign n30412 = n30401 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n30413 = {n30409, n30408, n30407, n30406, n30405, n30404, n30403, n30402};
  // registerpackage:87
  assign n30414 = n30401 ? n30413 : dout_buffer;
  // registerpackage:81
  assign n30416 = bus_rst ? 1'b0 : n30412;
  // registerpackage:81
  assign n30419 = bus_rst ? 8'b00000000 : n30414;
  // registerpackage:102
  assign n30423 = din[0];
  // registerpackage:102
  assign n30424 = bus_adr == adri;
  // registerpackage:102
  assign n30425 = n30424 ? n30423 : 1'b0;
  // registerpackage:102
  assign n30427 = din[1];
  // registerpackage:102
  assign n30428 = bus_adr == adri;
  // registerpackage:102
  assign n30429 = n30428 ? n30427 : 1'b0;
  // registerpackage:102
  assign n30431 = din[2];
  // registerpackage:102
  assign n30432 = bus_adr == adri;
  // registerpackage:102
  assign n30433 = n30432 ? n30431 : 1'b0;
  // registerpackage:102
  assign n30435 = din[3];
  // registerpackage:102
  assign n30436 = bus_adr == adri;
  // registerpackage:102
  assign n30437 = n30436 ? n30435 : 1'b0;
  // registerpackage:102
  assign n30439 = din[4];
  // registerpackage:102
  assign n30440 = bus_adr == adri;
  // registerpackage:102
  assign n30441 = n30440 ? n30439 : 1'b0;
  // registerpackage:102
  assign n30443 = din[5];
  // registerpackage:102
  assign n30444 = bus_adr == adri;
  // registerpackage:102
  assign n30445 = n30444 ? n30443 : 1'b0;
  // registerpackage:102
  assign n30447 = din[6];
  // registerpackage:102
  assign n30448 = bus_adr == adri;
  // registerpackage:102
  assign n30449 = n30448 ? n30447 : 1'b0;
  // registerpackage:102
  assign n30451 = din[7];
  // registerpackage:102
  assign n30452 = bus_adr == adri;
  // registerpackage:102
  assign n30453 = n30452 ? n30451 : 1'b0;
  // registerpackage:58
  assign n30455 = {n30453, n30449, n30445, n30441, n30437, n30433, n30429, n30425};
  // registerpackage:77
  always @(posedge clk)
    n30456 <= n30416;
  initial
    n30456 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n30457 <= n30419;
  initial
    n30457 = 8'b00000000;
endmodule

module lynx_ereg_0_48f690739b
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n30332;
  wire n30333;
  wire n30334;
  wire n30335;
  wire n30336;
  wire n30337;
  wire n30338;
  wire n30339;
  wire n30340;
  wire n30341;
  wire n30344;
  wire [7:0] n30345;
  wire [7:0] n30346;
  wire n30348;
  wire [7:0] n30351;
  wire n30355;
  wire n30356;
  wire n30357;
  wire n30359;
  wire n30360;
  wire n30361;
  wire n30363;
  wire n30364;
  wire n30365;
  wire n30367;
  wire n30368;
  wire n30369;
  wire n30371;
  wire n30372;
  wire n30373;
  wire n30375;
  wire n30376;
  wire n30377;
  wire n30379;
  wire n30380;
  wire n30381;
  wire n30383;
  wire n30384;
  wire n30385;
  wire [7:0] n30387;
  reg n30388;
  reg [7:0] n30389;
  assign bus_dout = n30387; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n30388; //(module output)
  // registerpackage:67
  assign dout_buffer = n30389;
  // registerpackage:69
  assign adri = 9'b100110101;
  // registerpackage:87
  assign n30332 = bus_adr == adri;
  // registerpackage:87
  assign n30333 = bus_wren & n30332;
  // registerpackage:89
  assign n30334 = bus_din[0];
  // registerpackage:89
  assign n30335 = bus_din[1];
  // registerpackage:89
  assign n30336 = bus_din[2];
  // registerpackage:89
  assign n30337 = bus_din[3];
  // registerpackage:89
  assign n30338 = bus_din[4];
  // registerpackage:89
  assign n30339 = bus_din[5];
  // registerpackage:89
  assign n30340 = bus_din[6];
  // registerpackage:89
  assign n30341 = bus_din[7];
  // registerpackage:87
  assign n30344 = n30333 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n30345 = {n30341, n30340, n30339, n30338, n30337, n30336, n30335, n30334};
  // registerpackage:87
  assign n30346 = n30333 ? n30345 : dout_buffer;
  // registerpackage:81
  assign n30348 = bus_rst ? 1'b0 : n30344;
  // registerpackage:81
  assign n30351 = bus_rst ? 8'b00000000 : n30346;
  // registerpackage:102
  assign n30355 = din[0];
  // registerpackage:102
  assign n30356 = bus_adr == adri;
  // registerpackage:102
  assign n30357 = n30356 ? n30355 : 1'b0;
  // registerpackage:102
  assign n30359 = din[1];
  // registerpackage:102
  assign n30360 = bus_adr == adri;
  // registerpackage:102
  assign n30361 = n30360 ? n30359 : 1'b0;
  // registerpackage:102
  assign n30363 = din[2];
  // registerpackage:102
  assign n30364 = bus_adr == adri;
  // registerpackage:102
  assign n30365 = n30364 ? n30363 : 1'b0;
  // registerpackage:102
  assign n30367 = din[3];
  // registerpackage:102
  assign n30368 = bus_adr == adri;
  // registerpackage:102
  assign n30369 = n30368 ? n30367 : 1'b0;
  // registerpackage:102
  assign n30371 = din[4];
  // registerpackage:102
  assign n30372 = bus_adr == adri;
  // registerpackage:102
  assign n30373 = n30372 ? n30371 : 1'b0;
  // registerpackage:102
  assign n30375 = din[5];
  // registerpackage:102
  assign n30376 = bus_adr == adri;
  // registerpackage:102
  assign n30377 = n30376 ? n30375 : 1'b0;
  // registerpackage:102
  assign n30379 = din[6];
  // registerpackage:102
  assign n30380 = bus_adr == adri;
  // registerpackage:102
  assign n30381 = n30380 ? n30379 : 1'b0;
  // registerpackage:102
  assign n30383 = din[7];
  // registerpackage:102
  assign n30384 = bus_adr == adri;
  // registerpackage:102
  assign n30385 = n30384 ? n30383 : 1'b0;
  // registerpackage:58
  assign n30387 = {n30385, n30381, n30377, n30373, n30369, n30365, n30361, n30357};
  // registerpackage:77
  always @(posedge clk)
    n30388 <= n30348;
  initial
    n30388 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n30389 <= n30351;
  initial
    n30389 = 8'b00000000;
endmodule

module lynx_ereg_0_0ebea0cf62
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n30264;
  wire n30265;
  wire n30266;
  wire n30267;
  wire n30268;
  wire n30269;
  wire n30270;
  wire n30271;
  wire n30272;
  wire n30273;
  wire n30276;
  wire [7:0] n30277;
  wire [7:0] n30278;
  wire n30280;
  wire [7:0] n30283;
  wire n30287;
  wire n30288;
  wire n30289;
  wire n30291;
  wire n30292;
  wire n30293;
  wire n30295;
  wire n30296;
  wire n30297;
  wire n30299;
  wire n30300;
  wire n30301;
  wire n30303;
  wire n30304;
  wire n30305;
  wire n30307;
  wire n30308;
  wire n30309;
  wire n30311;
  wire n30312;
  wire n30313;
  wire n30315;
  wire n30316;
  wire n30317;
  wire [7:0] n30319;
  reg n30320;
  reg [7:0] n30321;
  assign bus_dout = n30319; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n30320; //(module output)
  // registerpackage:67
  assign dout_buffer = n30321;
  // registerpackage:69
  assign adri = 9'b100110100;
  // registerpackage:87
  assign n30264 = bus_adr == adri;
  // registerpackage:87
  assign n30265 = bus_wren & n30264;
  // registerpackage:89
  assign n30266 = bus_din[0];
  // registerpackage:89
  assign n30267 = bus_din[1];
  // registerpackage:89
  assign n30268 = bus_din[2];
  // registerpackage:89
  assign n30269 = bus_din[3];
  // registerpackage:89
  assign n30270 = bus_din[4];
  // registerpackage:89
  assign n30271 = bus_din[5];
  // registerpackage:89
  assign n30272 = bus_din[6];
  // registerpackage:89
  assign n30273 = bus_din[7];
  // registerpackage:87
  assign n30276 = n30265 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n30277 = {n30273, n30272, n30271, n30270, n30269, n30268, n30267, n30266};
  // registerpackage:87
  assign n30278 = n30265 ? n30277 : dout_buffer;
  // registerpackage:81
  assign n30280 = bus_rst ? 1'b0 : n30276;
  // registerpackage:81
  assign n30283 = bus_rst ? 8'b00000000 : n30278;
  // registerpackage:102
  assign n30287 = din[0];
  // registerpackage:102
  assign n30288 = bus_adr == adri;
  // registerpackage:102
  assign n30289 = n30288 ? n30287 : 1'b0;
  // registerpackage:102
  assign n30291 = din[1];
  // registerpackage:102
  assign n30292 = bus_adr == adri;
  // registerpackage:102
  assign n30293 = n30292 ? n30291 : 1'b0;
  // registerpackage:102
  assign n30295 = din[2];
  // registerpackage:102
  assign n30296 = bus_adr == adri;
  // registerpackage:102
  assign n30297 = n30296 ? n30295 : 1'b0;
  // registerpackage:102
  assign n30299 = din[3];
  // registerpackage:102
  assign n30300 = bus_adr == adri;
  // registerpackage:102
  assign n30301 = n30300 ? n30299 : 1'b0;
  // registerpackage:102
  assign n30303 = din[4];
  // registerpackage:102
  assign n30304 = bus_adr == adri;
  // registerpackage:102
  assign n30305 = n30304 ? n30303 : 1'b0;
  // registerpackage:102
  assign n30307 = din[5];
  // registerpackage:102
  assign n30308 = bus_adr == adri;
  // registerpackage:102
  assign n30309 = n30308 ? n30307 : 1'b0;
  // registerpackage:102
  assign n30311 = din[6];
  // registerpackage:102
  assign n30312 = bus_adr == adri;
  // registerpackage:102
  assign n30313 = n30312 ? n30311 : 1'b0;
  // registerpackage:102
  assign n30315 = din[7];
  // registerpackage:102
  assign n30316 = bus_adr == adri;
  // registerpackage:102
  assign n30317 = n30316 ? n30315 : 1'b0;
  // registerpackage:58
  assign n30319 = {n30317, n30313, n30309, n30305, n30301, n30297, n30293, n30289};
  // registerpackage:77
  always @(posedge clk)
    n30320 <= n30280;
  initial
    n30320 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n30321 <= n30283;
  initial
    n30321 = 8'b00000000;
endmodule

module lynx_ereg_0_4386a86cc9
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n30196;
  wire n30197;
  wire n30198;
  wire n30199;
  wire n30200;
  wire n30201;
  wire n30202;
  wire n30203;
  wire n30204;
  wire n30205;
  wire n30208;
  wire [7:0] n30209;
  wire [7:0] n30210;
  wire n30212;
  wire [7:0] n30215;
  wire n30219;
  wire n30220;
  wire n30221;
  wire n30223;
  wire n30224;
  wire n30225;
  wire n30227;
  wire n30228;
  wire n30229;
  wire n30231;
  wire n30232;
  wire n30233;
  wire n30235;
  wire n30236;
  wire n30237;
  wire n30239;
  wire n30240;
  wire n30241;
  wire n30243;
  wire n30244;
  wire n30245;
  wire n30247;
  wire n30248;
  wire n30249;
  wire [7:0] n30251;
  reg n30252;
  reg [7:0] n30253;
  assign bus_dout = n30251; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n30252; //(module output)
  // registerpackage:67
  assign dout_buffer = n30253;
  // registerpackage:69
  assign adri = 9'b100110011;
  // registerpackage:87
  assign n30196 = bus_adr == adri;
  // registerpackage:87
  assign n30197 = bus_wren & n30196;
  // registerpackage:89
  assign n30198 = bus_din[0];
  // registerpackage:89
  assign n30199 = bus_din[1];
  // registerpackage:89
  assign n30200 = bus_din[2];
  // registerpackage:89
  assign n30201 = bus_din[3];
  // registerpackage:89
  assign n30202 = bus_din[4];
  // registerpackage:89
  assign n30203 = bus_din[5];
  // registerpackage:89
  assign n30204 = bus_din[6];
  // registerpackage:89
  assign n30205 = bus_din[7];
  // registerpackage:87
  assign n30208 = n30197 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n30209 = {n30205, n30204, n30203, n30202, n30201, n30200, n30199, n30198};
  // registerpackage:87
  assign n30210 = n30197 ? n30209 : dout_buffer;
  // registerpackage:81
  assign n30212 = bus_rst ? 1'b0 : n30208;
  // registerpackage:81
  assign n30215 = bus_rst ? 8'b00000000 : n30210;
  // registerpackage:102
  assign n30219 = din[0];
  // registerpackage:102
  assign n30220 = bus_adr == adri;
  // registerpackage:102
  assign n30221 = n30220 ? n30219 : 1'b0;
  // registerpackage:102
  assign n30223 = din[1];
  // registerpackage:102
  assign n30224 = bus_adr == adri;
  // registerpackage:102
  assign n30225 = n30224 ? n30223 : 1'b0;
  // registerpackage:102
  assign n30227 = din[2];
  // registerpackage:102
  assign n30228 = bus_adr == adri;
  // registerpackage:102
  assign n30229 = n30228 ? n30227 : 1'b0;
  // registerpackage:102
  assign n30231 = din[3];
  // registerpackage:102
  assign n30232 = bus_adr == adri;
  // registerpackage:102
  assign n30233 = n30232 ? n30231 : 1'b0;
  // registerpackage:102
  assign n30235 = din[4];
  // registerpackage:102
  assign n30236 = bus_adr == adri;
  // registerpackage:102
  assign n30237 = n30236 ? n30235 : 1'b0;
  // registerpackage:102
  assign n30239 = din[5];
  // registerpackage:102
  assign n30240 = bus_adr == adri;
  // registerpackage:102
  assign n30241 = n30240 ? n30239 : 1'b0;
  // registerpackage:102
  assign n30243 = din[6];
  // registerpackage:102
  assign n30244 = bus_adr == adri;
  // registerpackage:102
  assign n30245 = n30244 ? n30243 : 1'b0;
  // registerpackage:102
  assign n30247 = din[7];
  // registerpackage:102
  assign n30248 = bus_adr == adri;
  // registerpackage:102
  assign n30249 = n30248 ? n30247 : 1'b0;
  // registerpackage:58
  assign n30251 = {n30249, n30245, n30241, n30237, n30233, n30229, n30225, n30221};
  // registerpackage:77
  always @(posedge clk)
    n30252 <= n30212;
  initial
    n30252 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n30253 <= n30215;
  initial
    n30253 = 8'b00000000;
endmodule

module lynx_ereg_0_9f31fde1aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n30128;
  wire n30129;
  wire n30130;
  wire n30131;
  wire n30132;
  wire n30133;
  wire n30134;
  wire n30135;
  wire n30136;
  wire n30137;
  wire n30140;
  wire [7:0] n30141;
  wire [7:0] n30142;
  wire n30144;
  wire [7:0] n30147;
  wire n30151;
  wire n30152;
  wire n30153;
  wire n30155;
  wire n30156;
  wire n30157;
  wire n30159;
  wire n30160;
  wire n30161;
  wire n30163;
  wire n30164;
  wire n30165;
  wire n30167;
  wire n30168;
  wire n30169;
  wire n30171;
  wire n30172;
  wire n30173;
  wire n30175;
  wire n30176;
  wire n30177;
  wire n30179;
  wire n30180;
  wire n30181;
  wire [7:0] n30183;
  reg n30184;
  reg [7:0] n30185;
  assign bus_dout = n30183; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n30184; //(module output)
  // registerpackage:67
  assign dout_buffer = n30185;
  // registerpackage:69
  assign adri = 9'b100110010;
  // registerpackage:87
  assign n30128 = bus_adr == adri;
  // registerpackage:87
  assign n30129 = bus_wren & n30128;
  // registerpackage:89
  assign n30130 = bus_din[0];
  // registerpackage:89
  assign n30131 = bus_din[1];
  // registerpackage:89
  assign n30132 = bus_din[2];
  // registerpackage:89
  assign n30133 = bus_din[3];
  // registerpackage:89
  assign n30134 = bus_din[4];
  // registerpackage:89
  assign n30135 = bus_din[5];
  // registerpackage:89
  assign n30136 = bus_din[6];
  // registerpackage:89
  assign n30137 = bus_din[7];
  // registerpackage:87
  assign n30140 = n30129 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n30141 = {n30137, n30136, n30135, n30134, n30133, n30132, n30131, n30130};
  // registerpackage:87
  assign n30142 = n30129 ? n30141 : dout_buffer;
  // registerpackage:81
  assign n30144 = bus_rst ? 1'b0 : n30140;
  // registerpackage:81
  assign n30147 = bus_rst ? 8'b00000000 : n30142;
  // registerpackage:102
  assign n30151 = din[0];
  // registerpackage:102
  assign n30152 = bus_adr == adri;
  // registerpackage:102
  assign n30153 = n30152 ? n30151 : 1'b0;
  // registerpackage:102
  assign n30155 = din[1];
  // registerpackage:102
  assign n30156 = bus_adr == adri;
  // registerpackage:102
  assign n30157 = n30156 ? n30155 : 1'b0;
  // registerpackage:102
  assign n30159 = din[2];
  // registerpackage:102
  assign n30160 = bus_adr == adri;
  // registerpackage:102
  assign n30161 = n30160 ? n30159 : 1'b0;
  // registerpackage:102
  assign n30163 = din[3];
  // registerpackage:102
  assign n30164 = bus_adr == adri;
  // registerpackage:102
  assign n30165 = n30164 ? n30163 : 1'b0;
  // registerpackage:102
  assign n30167 = din[4];
  // registerpackage:102
  assign n30168 = bus_adr == adri;
  // registerpackage:102
  assign n30169 = n30168 ? n30167 : 1'b0;
  // registerpackage:102
  assign n30171 = din[5];
  // registerpackage:102
  assign n30172 = bus_adr == adri;
  // registerpackage:102
  assign n30173 = n30172 ? n30171 : 1'b0;
  // registerpackage:102
  assign n30175 = din[6];
  // registerpackage:102
  assign n30176 = bus_adr == adri;
  // registerpackage:102
  assign n30177 = n30176 ? n30175 : 1'b0;
  // registerpackage:102
  assign n30179 = din[7];
  // registerpackage:102
  assign n30180 = bus_adr == adri;
  // registerpackage:102
  assign n30181 = n30180 ? n30179 : 1'b0;
  // registerpackage:58
  assign n30183 = {n30181, n30177, n30173, n30169, n30165, n30161, n30157, n30153};
  // registerpackage:77
  always @(posedge clk)
    n30184 <= n30144;
  initial
    n30184 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n30185 <= n30147;
  initial
    n30185 = 8'b00000000;
endmodule

module lynx_ereg_0_de2cd86077
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n30060;
  wire n30061;
  wire n30062;
  wire n30063;
  wire n30064;
  wire n30065;
  wire n30066;
  wire n30067;
  wire n30068;
  wire n30069;
  wire n30072;
  wire [7:0] n30073;
  wire [7:0] n30074;
  wire n30076;
  wire [7:0] n30079;
  wire n30083;
  wire n30084;
  wire n30085;
  wire n30087;
  wire n30088;
  wire n30089;
  wire n30091;
  wire n30092;
  wire n30093;
  wire n30095;
  wire n30096;
  wire n30097;
  wire n30099;
  wire n30100;
  wire n30101;
  wire n30103;
  wire n30104;
  wire n30105;
  wire n30107;
  wire n30108;
  wire n30109;
  wire n30111;
  wire n30112;
  wire n30113;
  wire [7:0] n30115;
  reg n30116;
  reg [7:0] n30117;
  assign bus_dout = n30115; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n30116; //(module output)
  // registerpackage:67
  assign dout_buffer = n30117;
  // registerpackage:69
  assign adri = 9'b100110001;
  // registerpackage:87
  assign n30060 = bus_adr == adri;
  // registerpackage:87
  assign n30061 = bus_wren & n30060;
  // registerpackage:89
  assign n30062 = bus_din[0];
  // registerpackage:89
  assign n30063 = bus_din[1];
  // registerpackage:89
  assign n30064 = bus_din[2];
  // registerpackage:89
  assign n30065 = bus_din[3];
  // registerpackage:89
  assign n30066 = bus_din[4];
  // registerpackage:89
  assign n30067 = bus_din[5];
  // registerpackage:89
  assign n30068 = bus_din[6];
  // registerpackage:89
  assign n30069 = bus_din[7];
  // registerpackage:87
  assign n30072 = n30061 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n30073 = {n30069, n30068, n30067, n30066, n30065, n30064, n30063, n30062};
  // registerpackage:87
  assign n30074 = n30061 ? n30073 : dout_buffer;
  // registerpackage:81
  assign n30076 = bus_rst ? 1'b0 : n30072;
  // registerpackage:81
  assign n30079 = bus_rst ? 8'b00000000 : n30074;
  // registerpackage:102
  assign n30083 = din[0];
  // registerpackage:102
  assign n30084 = bus_adr == adri;
  // registerpackage:102
  assign n30085 = n30084 ? n30083 : 1'b0;
  // registerpackage:102
  assign n30087 = din[1];
  // registerpackage:102
  assign n30088 = bus_adr == adri;
  // registerpackage:102
  assign n30089 = n30088 ? n30087 : 1'b0;
  // registerpackage:102
  assign n30091 = din[2];
  // registerpackage:102
  assign n30092 = bus_adr == adri;
  // registerpackage:102
  assign n30093 = n30092 ? n30091 : 1'b0;
  // registerpackage:102
  assign n30095 = din[3];
  // registerpackage:102
  assign n30096 = bus_adr == adri;
  // registerpackage:102
  assign n30097 = n30096 ? n30095 : 1'b0;
  // registerpackage:102
  assign n30099 = din[4];
  // registerpackage:102
  assign n30100 = bus_adr == adri;
  // registerpackage:102
  assign n30101 = n30100 ? n30099 : 1'b0;
  // registerpackage:102
  assign n30103 = din[5];
  // registerpackage:102
  assign n30104 = bus_adr == adri;
  // registerpackage:102
  assign n30105 = n30104 ? n30103 : 1'b0;
  // registerpackage:102
  assign n30107 = din[6];
  // registerpackage:102
  assign n30108 = bus_adr == adri;
  // registerpackage:102
  assign n30109 = n30108 ? n30107 : 1'b0;
  // registerpackage:102
  assign n30111 = din[7];
  // registerpackage:102
  assign n30112 = bus_adr == adri;
  // registerpackage:102
  assign n30113 = n30112 ? n30111 : 1'b0;
  // registerpackage:58
  assign n30115 = {n30113, n30109, n30105, n30101, n30097, n30093, n30089, n30085};
  // registerpackage:77
  always @(posedge clk)
    n30116 <= n30076;
  initial
    n30116 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n30117 <= n30079;
  initial
    n30117 = 8'b00000000;
endmodule

module lynx_ereg_0_626552c312
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n29992;
  wire n29993;
  wire n29994;
  wire n29995;
  wire n29996;
  wire n29997;
  wire n29998;
  wire n29999;
  wire n30000;
  wire n30001;
  wire n30004;
  wire [7:0] n30005;
  wire [7:0] n30006;
  wire n30008;
  wire [7:0] n30011;
  wire n30015;
  wire n30016;
  wire n30017;
  wire n30019;
  wire n30020;
  wire n30021;
  wire n30023;
  wire n30024;
  wire n30025;
  wire n30027;
  wire n30028;
  wire n30029;
  wire n30031;
  wire n30032;
  wire n30033;
  wire n30035;
  wire n30036;
  wire n30037;
  wire n30039;
  wire n30040;
  wire n30041;
  wire n30043;
  wire n30044;
  wire n30045;
  wire [7:0] n30047;
  reg n30048;
  reg [7:0] n30049;
  assign bus_dout = n30047; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n30048; //(module output)
  // registerpackage:67
  assign dout_buffer = n30049;
  // registerpackage:69
  assign adri = 9'b100110000;
  // registerpackage:87
  assign n29992 = bus_adr == adri;
  // registerpackage:87
  assign n29993 = bus_wren & n29992;
  // registerpackage:89
  assign n29994 = bus_din[0];
  // registerpackage:89
  assign n29995 = bus_din[1];
  // registerpackage:89
  assign n29996 = bus_din[2];
  // registerpackage:89
  assign n29997 = bus_din[3];
  // registerpackage:89
  assign n29998 = bus_din[4];
  // registerpackage:89
  assign n29999 = bus_din[5];
  // registerpackage:89
  assign n30000 = bus_din[6];
  // registerpackage:89
  assign n30001 = bus_din[7];
  // registerpackage:87
  assign n30004 = n29993 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n30005 = {n30001, n30000, n29999, n29998, n29997, n29996, n29995, n29994};
  // registerpackage:87
  assign n30006 = n29993 ? n30005 : dout_buffer;
  // registerpackage:81
  assign n30008 = bus_rst ? 1'b0 : n30004;
  // registerpackage:81
  assign n30011 = bus_rst ? 8'b00000000 : n30006;
  // registerpackage:102
  assign n30015 = din[0];
  // registerpackage:102
  assign n30016 = bus_adr == adri;
  // registerpackage:102
  assign n30017 = n30016 ? n30015 : 1'b0;
  // registerpackage:102
  assign n30019 = din[1];
  // registerpackage:102
  assign n30020 = bus_adr == adri;
  // registerpackage:102
  assign n30021 = n30020 ? n30019 : 1'b0;
  // registerpackage:102
  assign n30023 = din[2];
  // registerpackage:102
  assign n30024 = bus_adr == adri;
  // registerpackage:102
  assign n30025 = n30024 ? n30023 : 1'b0;
  // registerpackage:102
  assign n30027 = din[3];
  // registerpackage:102
  assign n30028 = bus_adr == adri;
  // registerpackage:102
  assign n30029 = n30028 ? n30027 : 1'b0;
  // registerpackage:102
  assign n30031 = din[4];
  // registerpackage:102
  assign n30032 = bus_adr == adri;
  // registerpackage:102
  assign n30033 = n30032 ? n30031 : 1'b0;
  // registerpackage:102
  assign n30035 = din[5];
  // registerpackage:102
  assign n30036 = bus_adr == adri;
  // registerpackage:102
  assign n30037 = n30036 ? n30035 : 1'b0;
  // registerpackage:102
  assign n30039 = din[6];
  // registerpackage:102
  assign n30040 = bus_adr == adri;
  // registerpackage:102
  assign n30041 = n30040 ? n30039 : 1'b0;
  // registerpackage:102
  assign n30043 = din[7];
  // registerpackage:102
  assign n30044 = bus_adr == adri;
  // registerpackage:102
  assign n30045 = n30044 ? n30043 : 1'b0;
  // registerpackage:58
  assign n30047 = {n30045, n30041, n30037, n30033, n30029, n30025, n30021, n30017};
  // registerpackage:77
  always @(posedge clk)
    n30048 <= n30008;
  initial
    n30048 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n30049 <= n30011;
  initial
    n30049 = 8'b00000000;
endmodule

module lynx_ereg_0_b983eaafb7
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n29626;
  wire n29627;
  wire n29628;
  wire n29629;
  wire n29630;
  wire n29631;
  wire n29632;
  wire n29633;
  wire n29634;
  wire n29635;
  wire n29638;
  wire [7:0] n29639;
  wire [7:0] n29640;
  wire n29642;
  wire [7:0] n29645;
  wire n29649;
  wire n29650;
  wire n29651;
  wire n29653;
  wire n29654;
  wire n29655;
  wire n29657;
  wire n29658;
  wire n29659;
  wire n29661;
  wire n29662;
  wire n29663;
  wire n29665;
  wire n29666;
  wire n29667;
  wire n29669;
  wire n29670;
  wire n29671;
  wire n29673;
  wire n29674;
  wire n29675;
  wire n29677;
  wire n29678;
  wire n29679;
  wire [7:0] n29681;
  reg n29682;
  reg [7:0] n29683;
  assign bus_dout = n29681; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n29682; //(module output)
  // registerpackage:67
  assign dout_buffer = n29683;
  // registerpackage:69
  assign adri = 9'b100101111;
  // registerpackage:87
  assign n29626 = bus_adr == adri;
  // registerpackage:87
  assign n29627 = bus_wren & n29626;
  // registerpackage:89
  assign n29628 = bus_din[0];
  // registerpackage:89
  assign n29629 = bus_din[1];
  // registerpackage:89
  assign n29630 = bus_din[2];
  // registerpackage:89
  assign n29631 = bus_din[3];
  // registerpackage:89
  assign n29632 = bus_din[4];
  // registerpackage:89
  assign n29633 = bus_din[5];
  // registerpackage:89
  assign n29634 = bus_din[6];
  // registerpackage:89
  assign n29635 = bus_din[7];
  // registerpackage:87
  assign n29638 = n29627 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n29639 = {n29635, n29634, n29633, n29632, n29631, n29630, n29629, n29628};
  // registerpackage:87
  assign n29640 = n29627 ? n29639 : dout_buffer;
  // registerpackage:81
  assign n29642 = bus_rst ? 1'b0 : n29638;
  // registerpackage:81
  assign n29645 = bus_rst ? 8'b00000000 : n29640;
  // registerpackage:102
  assign n29649 = din[0];
  // registerpackage:102
  assign n29650 = bus_adr == adri;
  // registerpackage:102
  assign n29651 = n29650 ? n29649 : 1'b0;
  // registerpackage:102
  assign n29653 = din[1];
  // registerpackage:102
  assign n29654 = bus_adr == adri;
  // registerpackage:102
  assign n29655 = n29654 ? n29653 : 1'b0;
  // registerpackage:102
  assign n29657 = din[2];
  // registerpackage:102
  assign n29658 = bus_adr == adri;
  // registerpackage:102
  assign n29659 = n29658 ? n29657 : 1'b0;
  // registerpackage:102
  assign n29661 = din[3];
  // registerpackage:102
  assign n29662 = bus_adr == adri;
  // registerpackage:102
  assign n29663 = n29662 ? n29661 : 1'b0;
  // registerpackage:102
  assign n29665 = din[4];
  // registerpackage:102
  assign n29666 = bus_adr == adri;
  // registerpackage:102
  assign n29667 = n29666 ? n29665 : 1'b0;
  // registerpackage:102
  assign n29669 = din[5];
  // registerpackage:102
  assign n29670 = bus_adr == adri;
  // registerpackage:102
  assign n29671 = n29670 ? n29669 : 1'b0;
  // registerpackage:102
  assign n29673 = din[6];
  // registerpackage:102
  assign n29674 = bus_adr == adri;
  // registerpackage:102
  assign n29675 = n29674 ? n29673 : 1'b0;
  // registerpackage:102
  assign n29677 = din[7];
  // registerpackage:102
  assign n29678 = bus_adr == adri;
  // registerpackage:102
  assign n29679 = n29678 ? n29677 : 1'b0;
  // registerpackage:58
  assign n29681 = {n29679, n29675, n29671, n29667, n29663, n29659, n29655, n29651};
  // registerpackage:77
  always @(posedge clk)
    n29682 <= n29642;
  initial
    n29682 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n29683 <= n29645;
  initial
    n29683 = 8'b00000000;
endmodule

module lynx_ereg_0_244daca6ff
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n29558;
  wire n29559;
  wire n29560;
  wire n29561;
  wire n29562;
  wire n29563;
  wire n29564;
  wire n29565;
  wire n29566;
  wire n29567;
  wire n29570;
  wire [7:0] n29571;
  wire [7:0] n29572;
  wire n29574;
  wire [7:0] n29577;
  wire n29581;
  wire n29582;
  wire n29583;
  wire n29585;
  wire n29586;
  wire n29587;
  wire n29589;
  wire n29590;
  wire n29591;
  wire n29593;
  wire n29594;
  wire n29595;
  wire n29597;
  wire n29598;
  wire n29599;
  wire n29601;
  wire n29602;
  wire n29603;
  wire n29605;
  wire n29606;
  wire n29607;
  wire n29609;
  wire n29610;
  wire n29611;
  wire [7:0] n29613;
  reg n29614;
  reg [7:0] n29615;
  assign bus_dout = n29613; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n29614; //(module output)
  // registerpackage:67
  assign dout_buffer = n29615;
  // registerpackage:69
  assign adri = 9'b100101110;
  // registerpackage:87
  assign n29558 = bus_adr == adri;
  // registerpackage:87
  assign n29559 = bus_wren & n29558;
  // registerpackage:89
  assign n29560 = bus_din[0];
  // registerpackage:89
  assign n29561 = bus_din[1];
  // registerpackage:89
  assign n29562 = bus_din[2];
  // registerpackage:89
  assign n29563 = bus_din[3];
  // registerpackage:89
  assign n29564 = bus_din[4];
  // registerpackage:89
  assign n29565 = bus_din[5];
  // registerpackage:89
  assign n29566 = bus_din[6];
  // registerpackage:89
  assign n29567 = bus_din[7];
  // registerpackage:87
  assign n29570 = n29559 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n29571 = {n29567, n29566, n29565, n29564, n29563, n29562, n29561, n29560};
  // registerpackage:87
  assign n29572 = n29559 ? n29571 : dout_buffer;
  // registerpackage:81
  assign n29574 = bus_rst ? 1'b0 : n29570;
  // registerpackage:81
  assign n29577 = bus_rst ? 8'b00000000 : n29572;
  // registerpackage:102
  assign n29581 = din[0];
  // registerpackage:102
  assign n29582 = bus_adr == adri;
  // registerpackage:102
  assign n29583 = n29582 ? n29581 : 1'b0;
  // registerpackage:102
  assign n29585 = din[1];
  // registerpackage:102
  assign n29586 = bus_adr == adri;
  // registerpackage:102
  assign n29587 = n29586 ? n29585 : 1'b0;
  // registerpackage:102
  assign n29589 = din[2];
  // registerpackage:102
  assign n29590 = bus_adr == adri;
  // registerpackage:102
  assign n29591 = n29590 ? n29589 : 1'b0;
  // registerpackage:102
  assign n29593 = din[3];
  // registerpackage:102
  assign n29594 = bus_adr == adri;
  // registerpackage:102
  assign n29595 = n29594 ? n29593 : 1'b0;
  // registerpackage:102
  assign n29597 = din[4];
  // registerpackage:102
  assign n29598 = bus_adr == adri;
  // registerpackage:102
  assign n29599 = n29598 ? n29597 : 1'b0;
  // registerpackage:102
  assign n29601 = din[5];
  // registerpackage:102
  assign n29602 = bus_adr == adri;
  // registerpackage:102
  assign n29603 = n29602 ? n29601 : 1'b0;
  // registerpackage:102
  assign n29605 = din[6];
  // registerpackage:102
  assign n29606 = bus_adr == adri;
  // registerpackage:102
  assign n29607 = n29606 ? n29605 : 1'b0;
  // registerpackage:102
  assign n29609 = din[7];
  // registerpackage:102
  assign n29610 = bus_adr == adri;
  // registerpackage:102
  assign n29611 = n29610 ? n29609 : 1'b0;
  // registerpackage:58
  assign n29613 = {n29611, n29607, n29603, n29599, n29595, n29591, n29587, n29583};
  // registerpackage:77
  always @(posedge clk)
    n29614 <= n29574;
  initial
    n29614 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n29615 <= n29577;
  initial
    n29615 = 8'b00000000;
endmodule

module lynx_ereg_0_77c7656cc3
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n29490;
  wire n29491;
  wire n29492;
  wire n29493;
  wire n29494;
  wire n29495;
  wire n29496;
  wire n29497;
  wire n29498;
  wire n29499;
  wire n29502;
  wire [7:0] n29503;
  wire [7:0] n29504;
  wire n29506;
  wire [7:0] n29509;
  wire n29513;
  wire n29514;
  wire n29515;
  wire n29517;
  wire n29518;
  wire n29519;
  wire n29521;
  wire n29522;
  wire n29523;
  wire n29525;
  wire n29526;
  wire n29527;
  wire n29529;
  wire n29530;
  wire n29531;
  wire n29533;
  wire n29534;
  wire n29535;
  wire n29537;
  wire n29538;
  wire n29539;
  wire n29541;
  wire n29542;
  wire n29543;
  wire [7:0] n29545;
  reg n29546;
  reg [7:0] n29547;
  assign bus_dout = n29545; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n29546; //(module output)
  // registerpackage:67
  assign dout_buffer = n29547;
  // registerpackage:69
  assign adri = 9'b100101101;
  // registerpackage:87
  assign n29490 = bus_adr == adri;
  // registerpackage:87
  assign n29491 = bus_wren & n29490;
  // registerpackage:89
  assign n29492 = bus_din[0];
  // registerpackage:89
  assign n29493 = bus_din[1];
  // registerpackage:89
  assign n29494 = bus_din[2];
  // registerpackage:89
  assign n29495 = bus_din[3];
  // registerpackage:89
  assign n29496 = bus_din[4];
  // registerpackage:89
  assign n29497 = bus_din[5];
  // registerpackage:89
  assign n29498 = bus_din[6];
  // registerpackage:89
  assign n29499 = bus_din[7];
  // registerpackage:87
  assign n29502 = n29491 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n29503 = {n29499, n29498, n29497, n29496, n29495, n29494, n29493, n29492};
  // registerpackage:87
  assign n29504 = n29491 ? n29503 : dout_buffer;
  // registerpackage:81
  assign n29506 = bus_rst ? 1'b0 : n29502;
  // registerpackage:81
  assign n29509 = bus_rst ? 8'b00000000 : n29504;
  // registerpackage:102
  assign n29513 = din[0];
  // registerpackage:102
  assign n29514 = bus_adr == adri;
  // registerpackage:102
  assign n29515 = n29514 ? n29513 : 1'b0;
  // registerpackage:102
  assign n29517 = din[1];
  // registerpackage:102
  assign n29518 = bus_adr == adri;
  // registerpackage:102
  assign n29519 = n29518 ? n29517 : 1'b0;
  // registerpackage:102
  assign n29521 = din[2];
  // registerpackage:102
  assign n29522 = bus_adr == adri;
  // registerpackage:102
  assign n29523 = n29522 ? n29521 : 1'b0;
  // registerpackage:102
  assign n29525 = din[3];
  // registerpackage:102
  assign n29526 = bus_adr == adri;
  // registerpackage:102
  assign n29527 = n29526 ? n29525 : 1'b0;
  // registerpackage:102
  assign n29529 = din[4];
  // registerpackage:102
  assign n29530 = bus_adr == adri;
  // registerpackage:102
  assign n29531 = n29530 ? n29529 : 1'b0;
  // registerpackage:102
  assign n29533 = din[5];
  // registerpackage:102
  assign n29534 = bus_adr == adri;
  // registerpackage:102
  assign n29535 = n29534 ? n29533 : 1'b0;
  // registerpackage:102
  assign n29537 = din[6];
  // registerpackage:102
  assign n29538 = bus_adr == adri;
  // registerpackage:102
  assign n29539 = n29538 ? n29537 : 1'b0;
  // registerpackage:102
  assign n29541 = din[7];
  // registerpackage:102
  assign n29542 = bus_adr == adri;
  // registerpackage:102
  assign n29543 = n29542 ? n29541 : 1'b0;
  // registerpackage:58
  assign n29545 = {n29543, n29539, n29535, n29531, n29527, n29523, n29519, n29515};
  // registerpackage:77
  always @(posedge clk)
    n29546 <= n29506;
  initial
    n29546 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n29547 <= n29509;
  initial
    n29547 = 8'b00000000;
endmodule

module lynx_ereg_0_6829ef6e55
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n29422;
  wire n29423;
  wire n29424;
  wire n29425;
  wire n29426;
  wire n29427;
  wire n29428;
  wire n29429;
  wire n29430;
  wire n29431;
  wire n29434;
  wire [7:0] n29435;
  wire [7:0] n29436;
  wire n29438;
  wire [7:0] n29441;
  wire n29445;
  wire n29446;
  wire n29447;
  wire n29449;
  wire n29450;
  wire n29451;
  wire n29453;
  wire n29454;
  wire n29455;
  wire n29457;
  wire n29458;
  wire n29459;
  wire n29461;
  wire n29462;
  wire n29463;
  wire n29465;
  wire n29466;
  wire n29467;
  wire n29469;
  wire n29470;
  wire n29471;
  wire n29473;
  wire n29474;
  wire n29475;
  wire [7:0] n29477;
  reg n29478;
  reg [7:0] n29479;
  assign bus_dout = n29477; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n29478; //(module output)
  // registerpackage:67
  assign dout_buffer = n29479;
  // registerpackage:69
  assign adri = 9'b100101100;
  // registerpackage:87
  assign n29422 = bus_adr == adri;
  // registerpackage:87
  assign n29423 = bus_wren & n29422;
  // registerpackage:89
  assign n29424 = bus_din[0];
  // registerpackage:89
  assign n29425 = bus_din[1];
  // registerpackage:89
  assign n29426 = bus_din[2];
  // registerpackage:89
  assign n29427 = bus_din[3];
  // registerpackage:89
  assign n29428 = bus_din[4];
  // registerpackage:89
  assign n29429 = bus_din[5];
  // registerpackage:89
  assign n29430 = bus_din[6];
  // registerpackage:89
  assign n29431 = bus_din[7];
  // registerpackage:87
  assign n29434 = n29423 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n29435 = {n29431, n29430, n29429, n29428, n29427, n29426, n29425, n29424};
  // registerpackage:87
  assign n29436 = n29423 ? n29435 : dout_buffer;
  // registerpackage:81
  assign n29438 = bus_rst ? 1'b0 : n29434;
  // registerpackage:81
  assign n29441 = bus_rst ? 8'b00000000 : n29436;
  // registerpackage:102
  assign n29445 = din[0];
  // registerpackage:102
  assign n29446 = bus_adr == adri;
  // registerpackage:102
  assign n29447 = n29446 ? n29445 : 1'b0;
  // registerpackage:102
  assign n29449 = din[1];
  // registerpackage:102
  assign n29450 = bus_adr == adri;
  // registerpackage:102
  assign n29451 = n29450 ? n29449 : 1'b0;
  // registerpackage:102
  assign n29453 = din[2];
  // registerpackage:102
  assign n29454 = bus_adr == adri;
  // registerpackage:102
  assign n29455 = n29454 ? n29453 : 1'b0;
  // registerpackage:102
  assign n29457 = din[3];
  // registerpackage:102
  assign n29458 = bus_adr == adri;
  // registerpackage:102
  assign n29459 = n29458 ? n29457 : 1'b0;
  // registerpackage:102
  assign n29461 = din[4];
  // registerpackage:102
  assign n29462 = bus_adr == adri;
  // registerpackage:102
  assign n29463 = n29462 ? n29461 : 1'b0;
  // registerpackage:102
  assign n29465 = din[5];
  // registerpackage:102
  assign n29466 = bus_adr == adri;
  // registerpackage:102
  assign n29467 = n29466 ? n29465 : 1'b0;
  // registerpackage:102
  assign n29469 = din[6];
  // registerpackage:102
  assign n29470 = bus_adr == adri;
  // registerpackage:102
  assign n29471 = n29470 ? n29469 : 1'b0;
  // registerpackage:102
  assign n29473 = din[7];
  // registerpackage:102
  assign n29474 = bus_adr == adri;
  // registerpackage:102
  assign n29475 = n29474 ? n29473 : 1'b0;
  // registerpackage:58
  assign n29477 = {n29475, n29471, n29467, n29463, n29459, n29455, n29451, n29447};
  // registerpackage:77
  always @(posedge clk)
    n29478 <= n29438;
  initial
    n29478 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n29479 <= n29441;
  initial
    n29479 = 8'b00000000;
endmodule

module lynx_ereg_0_7f86e1d68c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n29354;
  wire n29355;
  wire n29356;
  wire n29357;
  wire n29358;
  wire n29359;
  wire n29360;
  wire n29361;
  wire n29362;
  wire n29363;
  wire n29366;
  wire [7:0] n29367;
  wire [7:0] n29368;
  wire n29370;
  wire [7:0] n29373;
  wire n29377;
  wire n29378;
  wire n29379;
  wire n29381;
  wire n29382;
  wire n29383;
  wire n29385;
  wire n29386;
  wire n29387;
  wire n29389;
  wire n29390;
  wire n29391;
  wire n29393;
  wire n29394;
  wire n29395;
  wire n29397;
  wire n29398;
  wire n29399;
  wire n29401;
  wire n29402;
  wire n29403;
  wire n29405;
  wire n29406;
  wire n29407;
  wire [7:0] n29409;
  reg n29410;
  reg [7:0] n29411;
  assign bus_dout = n29409; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n29410; //(module output)
  // registerpackage:67
  assign dout_buffer = n29411;
  // registerpackage:69
  assign adri = 9'b100101011;
  // registerpackage:87
  assign n29354 = bus_adr == adri;
  // registerpackage:87
  assign n29355 = bus_wren & n29354;
  // registerpackage:89
  assign n29356 = bus_din[0];
  // registerpackage:89
  assign n29357 = bus_din[1];
  // registerpackage:89
  assign n29358 = bus_din[2];
  // registerpackage:89
  assign n29359 = bus_din[3];
  // registerpackage:89
  assign n29360 = bus_din[4];
  // registerpackage:89
  assign n29361 = bus_din[5];
  // registerpackage:89
  assign n29362 = bus_din[6];
  // registerpackage:89
  assign n29363 = bus_din[7];
  // registerpackage:87
  assign n29366 = n29355 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n29367 = {n29363, n29362, n29361, n29360, n29359, n29358, n29357, n29356};
  // registerpackage:87
  assign n29368 = n29355 ? n29367 : dout_buffer;
  // registerpackage:81
  assign n29370 = bus_rst ? 1'b0 : n29366;
  // registerpackage:81
  assign n29373 = bus_rst ? 8'b00000000 : n29368;
  // registerpackage:102
  assign n29377 = din[0];
  // registerpackage:102
  assign n29378 = bus_adr == adri;
  // registerpackage:102
  assign n29379 = n29378 ? n29377 : 1'b0;
  // registerpackage:102
  assign n29381 = din[1];
  // registerpackage:102
  assign n29382 = bus_adr == adri;
  // registerpackage:102
  assign n29383 = n29382 ? n29381 : 1'b0;
  // registerpackage:102
  assign n29385 = din[2];
  // registerpackage:102
  assign n29386 = bus_adr == adri;
  // registerpackage:102
  assign n29387 = n29386 ? n29385 : 1'b0;
  // registerpackage:102
  assign n29389 = din[3];
  // registerpackage:102
  assign n29390 = bus_adr == adri;
  // registerpackage:102
  assign n29391 = n29390 ? n29389 : 1'b0;
  // registerpackage:102
  assign n29393 = din[4];
  // registerpackage:102
  assign n29394 = bus_adr == adri;
  // registerpackage:102
  assign n29395 = n29394 ? n29393 : 1'b0;
  // registerpackage:102
  assign n29397 = din[5];
  // registerpackage:102
  assign n29398 = bus_adr == adri;
  // registerpackage:102
  assign n29399 = n29398 ? n29397 : 1'b0;
  // registerpackage:102
  assign n29401 = din[6];
  // registerpackage:102
  assign n29402 = bus_adr == adri;
  // registerpackage:102
  assign n29403 = n29402 ? n29401 : 1'b0;
  // registerpackage:102
  assign n29405 = din[7];
  // registerpackage:102
  assign n29406 = bus_adr == adri;
  // registerpackage:102
  assign n29407 = n29406 ? n29405 : 1'b0;
  // registerpackage:58
  assign n29409 = {n29407, n29403, n29399, n29395, n29391, n29387, n29383, n29379};
  // registerpackage:77
  always @(posedge clk)
    n29410 <= n29370;
  initial
    n29410 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n29411 <= n29373;
  initial
    n29411 = 8'b00000000;
endmodule

module lynx_ereg_0_afd9678d9c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n29286;
  wire n29287;
  wire n29288;
  wire n29289;
  wire n29290;
  wire n29291;
  wire n29292;
  wire n29293;
  wire n29294;
  wire n29295;
  wire n29298;
  wire [7:0] n29299;
  wire [7:0] n29300;
  wire n29302;
  wire [7:0] n29305;
  wire n29309;
  wire n29310;
  wire n29311;
  wire n29313;
  wire n29314;
  wire n29315;
  wire n29317;
  wire n29318;
  wire n29319;
  wire n29321;
  wire n29322;
  wire n29323;
  wire n29325;
  wire n29326;
  wire n29327;
  wire n29329;
  wire n29330;
  wire n29331;
  wire n29333;
  wire n29334;
  wire n29335;
  wire n29337;
  wire n29338;
  wire n29339;
  wire [7:0] n29341;
  reg n29342;
  reg [7:0] n29343;
  assign bus_dout = n29341; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n29342; //(module output)
  // registerpackage:67
  assign dout_buffer = n29343;
  // registerpackage:69
  assign adri = 9'b100101010;
  // registerpackage:87
  assign n29286 = bus_adr == adri;
  // registerpackage:87
  assign n29287 = bus_wren & n29286;
  // registerpackage:89
  assign n29288 = bus_din[0];
  // registerpackage:89
  assign n29289 = bus_din[1];
  // registerpackage:89
  assign n29290 = bus_din[2];
  // registerpackage:89
  assign n29291 = bus_din[3];
  // registerpackage:89
  assign n29292 = bus_din[4];
  // registerpackage:89
  assign n29293 = bus_din[5];
  // registerpackage:89
  assign n29294 = bus_din[6];
  // registerpackage:89
  assign n29295 = bus_din[7];
  // registerpackage:87
  assign n29298 = n29287 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n29299 = {n29295, n29294, n29293, n29292, n29291, n29290, n29289, n29288};
  // registerpackage:87
  assign n29300 = n29287 ? n29299 : dout_buffer;
  // registerpackage:81
  assign n29302 = bus_rst ? 1'b0 : n29298;
  // registerpackage:81
  assign n29305 = bus_rst ? 8'b00000000 : n29300;
  // registerpackage:102
  assign n29309 = din[0];
  // registerpackage:102
  assign n29310 = bus_adr == adri;
  // registerpackage:102
  assign n29311 = n29310 ? n29309 : 1'b0;
  // registerpackage:102
  assign n29313 = din[1];
  // registerpackage:102
  assign n29314 = bus_adr == adri;
  // registerpackage:102
  assign n29315 = n29314 ? n29313 : 1'b0;
  // registerpackage:102
  assign n29317 = din[2];
  // registerpackage:102
  assign n29318 = bus_adr == adri;
  // registerpackage:102
  assign n29319 = n29318 ? n29317 : 1'b0;
  // registerpackage:102
  assign n29321 = din[3];
  // registerpackage:102
  assign n29322 = bus_adr == adri;
  // registerpackage:102
  assign n29323 = n29322 ? n29321 : 1'b0;
  // registerpackage:102
  assign n29325 = din[4];
  // registerpackage:102
  assign n29326 = bus_adr == adri;
  // registerpackage:102
  assign n29327 = n29326 ? n29325 : 1'b0;
  // registerpackage:102
  assign n29329 = din[5];
  // registerpackage:102
  assign n29330 = bus_adr == adri;
  // registerpackage:102
  assign n29331 = n29330 ? n29329 : 1'b0;
  // registerpackage:102
  assign n29333 = din[6];
  // registerpackage:102
  assign n29334 = bus_adr == adri;
  // registerpackage:102
  assign n29335 = n29334 ? n29333 : 1'b0;
  // registerpackage:102
  assign n29337 = din[7];
  // registerpackage:102
  assign n29338 = bus_adr == adri;
  // registerpackage:102
  assign n29339 = n29338 ? n29337 : 1'b0;
  // registerpackage:58
  assign n29341 = {n29339, n29335, n29331, n29327, n29323, n29319, n29315, n29311};
  // registerpackage:77
  always @(posedge clk)
    n29342 <= n29302;
  initial
    n29342 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n29343 <= n29305;
  initial
    n29343 = 8'b00000000;
endmodule

module lynx_ereg_0_11546a1b3b
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n29218;
  wire n29219;
  wire n29220;
  wire n29221;
  wire n29222;
  wire n29223;
  wire n29224;
  wire n29225;
  wire n29226;
  wire n29227;
  wire n29230;
  wire [7:0] n29231;
  wire [7:0] n29232;
  wire n29234;
  wire [7:0] n29237;
  wire n29241;
  wire n29242;
  wire n29243;
  wire n29245;
  wire n29246;
  wire n29247;
  wire n29249;
  wire n29250;
  wire n29251;
  wire n29253;
  wire n29254;
  wire n29255;
  wire n29257;
  wire n29258;
  wire n29259;
  wire n29261;
  wire n29262;
  wire n29263;
  wire n29265;
  wire n29266;
  wire n29267;
  wire n29269;
  wire n29270;
  wire n29271;
  wire [7:0] n29273;
  reg n29274;
  reg [7:0] n29275;
  assign bus_dout = n29273; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n29274; //(module output)
  // registerpackage:67
  assign dout_buffer = n29275;
  // registerpackage:69
  assign adri = 9'b100101001;
  // registerpackage:87
  assign n29218 = bus_adr == adri;
  // registerpackage:87
  assign n29219 = bus_wren & n29218;
  // registerpackage:89
  assign n29220 = bus_din[0];
  // registerpackage:89
  assign n29221 = bus_din[1];
  // registerpackage:89
  assign n29222 = bus_din[2];
  // registerpackage:89
  assign n29223 = bus_din[3];
  // registerpackage:89
  assign n29224 = bus_din[4];
  // registerpackage:89
  assign n29225 = bus_din[5];
  // registerpackage:89
  assign n29226 = bus_din[6];
  // registerpackage:89
  assign n29227 = bus_din[7];
  // registerpackage:87
  assign n29230 = n29219 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n29231 = {n29227, n29226, n29225, n29224, n29223, n29222, n29221, n29220};
  // registerpackage:87
  assign n29232 = n29219 ? n29231 : dout_buffer;
  // registerpackage:81
  assign n29234 = bus_rst ? 1'b0 : n29230;
  // registerpackage:81
  assign n29237 = bus_rst ? 8'b00000000 : n29232;
  // registerpackage:102
  assign n29241 = din[0];
  // registerpackage:102
  assign n29242 = bus_adr == adri;
  // registerpackage:102
  assign n29243 = n29242 ? n29241 : 1'b0;
  // registerpackage:102
  assign n29245 = din[1];
  // registerpackage:102
  assign n29246 = bus_adr == adri;
  // registerpackage:102
  assign n29247 = n29246 ? n29245 : 1'b0;
  // registerpackage:102
  assign n29249 = din[2];
  // registerpackage:102
  assign n29250 = bus_adr == adri;
  // registerpackage:102
  assign n29251 = n29250 ? n29249 : 1'b0;
  // registerpackage:102
  assign n29253 = din[3];
  // registerpackage:102
  assign n29254 = bus_adr == adri;
  // registerpackage:102
  assign n29255 = n29254 ? n29253 : 1'b0;
  // registerpackage:102
  assign n29257 = din[4];
  // registerpackage:102
  assign n29258 = bus_adr == adri;
  // registerpackage:102
  assign n29259 = n29258 ? n29257 : 1'b0;
  // registerpackage:102
  assign n29261 = din[5];
  // registerpackage:102
  assign n29262 = bus_adr == adri;
  // registerpackage:102
  assign n29263 = n29262 ? n29261 : 1'b0;
  // registerpackage:102
  assign n29265 = din[6];
  // registerpackage:102
  assign n29266 = bus_adr == adri;
  // registerpackage:102
  assign n29267 = n29266 ? n29265 : 1'b0;
  // registerpackage:102
  assign n29269 = din[7];
  // registerpackage:102
  assign n29270 = bus_adr == adri;
  // registerpackage:102
  assign n29271 = n29270 ? n29269 : 1'b0;
  // registerpackage:58
  assign n29273 = {n29271, n29267, n29263, n29259, n29255, n29251, n29247, n29243};
  // registerpackage:77
  always @(posedge clk)
    n29274 <= n29234;
  initial
    n29274 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n29275 <= n29237;
  initial
    n29275 = 8'b00000000;
endmodule

module lynx_ereg_0_d47a7fb268
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n29150;
  wire n29151;
  wire n29152;
  wire n29153;
  wire n29154;
  wire n29155;
  wire n29156;
  wire n29157;
  wire n29158;
  wire n29159;
  wire n29162;
  wire [7:0] n29163;
  wire [7:0] n29164;
  wire n29166;
  wire [7:0] n29169;
  wire n29173;
  wire n29174;
  wire n29175;
  wire n29177;
  wire n29178;
  wire n29179;
  wire n29181;
  wire n29182;
  wire n29183;
  wire n29185;
  wire n29186;
  wire n29187;
  wire n29189;
  wire n29190;
  wire n29191;
  wire n29193;
  wire n29194;
  wire n29195;
  wire n29197;
  wire n29198;
  wire n29199;
  wire n29201;
  wire n29202;
  wire n29203;
  wire [7:0] n29205;
  reg n29206;
  reg [7:0] n29207;
  assign bus_dout = n29205; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n29206; //(module output)
  // registerpackage:67
  assign dout_buffer = n29207;
  // registerpackage:69
  assign adri = 9'b100101000;
  // registerpackage:87
  assign n29150 = bus_adr == adri;
  // registerpackage:87
  assign n29151 = bus_wren & n29150;
  // registerpackage:89
  assign n29152 = bus_din[0];
  // registerpackage:89
  assign n29153 = bus_din[1];
  // registerpackage:89
  assign n29154 = bus_din[2];
  // registerpackage:89
  assign n29155 = bus_din[3];
  // registerpackage:89
  assign n29156 = bus_din[4];
  // registerpackage:89
  assign n29157 = bus_din[5];
  // registerpackage:89
  assign n29158 = bus_din[6];
  // registerpackage:89
  assign n29159 = bus_din[7];
  // registerpackage:87
  assign n29162 = n29151 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n29163 = {n29159, n29158, n29157, n29156, n29155, n29154, n29153, n29152};
  // registerpackage:87
  assign n29164 = n29151 ? n29163 : dout_buffer;
  // registerpackage:81
  assign n29166 = bus_rst ? 1'b0 : n29162;
  // registerpackage:81
  assign n29169 = bus_rst ? 8'b00000000 : n29164;
  // registerpackage:102
  assign n29173 = din[0];
  // registerpackage:102
  assign n29174 = bus_adr == adri;
  // registerpackage:102
  assign n29175 = n29174 ? n29173 : 1'b0;
  // registerpackage:102
  assign n29177 = din[1];
  // registerpackage:102
  assign n29178 = bus_adr == adri;
  // registerpackage:102
  assign n29179 = n29178 ? n29177 : 1'b0;
  // registerpackage:102
  assign n29181 = din[2];
  // registerpackage:102
  assign n29182 = bus_adr == adri;
  // registerpackage:102
  assign n29183 = n29182 ? n29181 : 1'b0;
  // registerpackage:102
  assign n29185 = din[3];
  // registerpackage:102
  assign n29186 = bus_adr == adri;
  // registerpackage:102
  assign n29187 = n29186 ? n29185 : 1'b0;
  // registerpackage:102
  assign n29189 = din[4];
  // registerpackage:102
  assign n29190 = bus_adr == adri;
  // registerpackage:102
  assign n29191 = n29190 ? n29189 : 1'b0;
  // registerpackage:102
  assign n29193 = din[5];
  // registerpackage:102
  assign n29194 = bus_adr == adri;
  // registerpackage:102
  assign n29195 = n29194 ? n29193 : 1'b0;
  // registerpackage:102
  assign n29197 = din[6];
  // registerpackage:102
  assign n29198 = bus_adr == adri;
  // registerpackage:102
  assign n29199 = n29198 ? n29197 : 1'b0;
  // registerpackage:102
  assign n29201 = din[7];
  // registerpackage:102
  assign n29202 = bus_adr == adri;
  // registerpackage:102
  assign n29203 = n29202 ? n29201 : 1'b0;
  // registerpackage:58
  assign n29205 = {n29203, n29199, n29195, n29191, n29187, n29183, n29179, n29175};
  // registerpackage:77
  always @(posedge clk)
    n29206 <= n29166;
  initial
    n29206 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n29207 <= n29169;
  initial
    n29207 = 8'b00000000;
endmodule

module lynx_ereg_0_53edf56fb8
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n28784;
  wire n28785;
  wire n28786;
  wire n28787;
  wire n28788;
  wire n28789;
  wire n28790;
  wire n28791;
  wire n28792;
  wire n28793;
  wire n28796;
  wire [7:0] n28797;
  wire [7:0] n28798;
  wire n28800;
  wire [7:0] n28803;
  wire n28807;
  wire n28808;
  wire n28809;
  wire n28811;
  wire n28812;
  wire n28813;
  wire n28815;
  wire n28816;
  wire n28817;
  wire n28819;
  wire n28820;
  wire n28821;
  wire n28823;
  wire n28824;
  wire n28825;
  wire n28827;
  wire n28828;
  wire n28829;
  wire n28831;
  wire n28832;
  wire n28833;
  wire n28835;
  wire n28836;
  wire n28837;
  wire [7:0] n28839;
  reg n28840;
  reg [7:0] n28841;
  assign bus_dout = n28839; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n28840; //(module output)
  // registerpackage:67
  assign dout_buffer = n28841;
  // registerpackage:69
  assign adri = 9'b100100111;
  // registerpackage:87
  assign n28784 = bus_adr == adri;
  // registerpackage:87
  assign n28785 = bus_wren & n28784;
  // registerpackage:89
  assign n28786 = bus_din[0];
  // registerpackage:89
  assign n28787 = bus_din[1];
  // registerpackage:89
  assign n28788 = bus_din[2];
  // registerpackage:89
  assign n28789 = bus_din[3];
  // registerpackage:89
  assign n28790 = bus_din[4];
  // registerpackage:89
  assign n28791 = bus_din[5];
  // registerpackage:89
  assign n28792 = bus_din[6];
  // registerpackage:89
  assign n28793 = bus_din[7];
  // registerpackage:87
  assign n28796 = n28785 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n28797 = {n28793, n28792, n28791, n28790, n28789, n28788, n28787, n28786};
  // registerpackage:87
  assign n28798 = n28785 ? n28797 : dout_buffer;
  // registerpackage:81
  assign n28800 = bus_rst ? 1'b0 : n28796;
  // registerpackage:81
  assign n28803 = bus_rst ? 8'b00000000 : n28798;
  // registerpackage:102
  assign n28807 = din[0];
  // registerpackage:102
  assign n28808 = bus_adr == adri;
  // registerpackage:102
  assign n28809 = n28808 ? n28807 : 1'b0;
  // registerpackage:102
  assign n28811 = din[1];
  // registerpackage:102
  assign n28812 = bus_adr == adri;
  // registerpackage:102
  assign n28813 = n28812 ? n28811 : 1'b0;
  // registerpackage:102
  assign n28815 = din[2];
  // registerpackage:102
  assign n28816 = bus_adr == adri;
  // registerpackage:102
  assign n28817 = n28816 ? n28815 : 1'b0;
  // registerpackage:102
  assign n28819 = din[3];
  // registerpackage:102
  assign n28820 = bus_adr == adri;
  // registerpackage:102
  assign n28821 = n28820 ? n28819 : 1'b0;
  // registerpackage:102
  assign n28823 = din[4];
  // registerpackage:102
  assign n28824 = bus_adr == adri;
  // registerpackage:102
  assign n28825 = n28824 ? n28823 : 1'b0;
  // registerpackage:102
  assign n28827 = din[5];
  // registerpackage:102
  assign n28828 = bus_adr == adri;
  // registerpackage:102
  assign n28829 = n28828 ? n28827 : 1'b0;
  // registerpackage:102
  assign n28831 = din[6];
  // registerpackage:102
  assign n28832 = bus_adr == adri;
  // registerpackage:102
  assign n28833 = n28832 ? n28831 : 1'b0;
  // registerpackage:102
  assign n28835 = din[7];
  // registerpackage:102
  assign n28836 = bus_adr == adri;
  // registerpackage:102
  assign n28837 = n28836 ? n28835 : 1'b0;
  // registerpackage:58
  assign n28839 = {n28837, n28833, n28829, n28825, n28821, n28817, n28813, n28809};
  // registerpackage:77
  always @(posedge clk)
    n28840 <= n28800;
  initial
    n28840 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n28841 <= n28803;
  initial
    n28841 = 8'b00000000;
endmodule

module lynx_ereg_0_d995fd8b85
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n28716;
  wire n28717;
  wire n28718;
  wire n28719;
  wire n28720;
  wire n28721;
  wire n28722;
  wire n28723;
  wire n28724;
  wire n28725;
  wire n28728;
  wire [7:0] n28729;
  wire [7:0] n28730;
  wire n28732;
  wire [7:0] n28735;
  wire n28739;
  wire n28740;
  wire n28741;
  wire n28743;
  wire n28744;
  wire n28745;
  wire n28747;
  wire n28748;
  wire n28749;
  wire n28751;
  wire n28752;
  wire n28753;
  wire n28755;
  wire n28756;
  wire n28757;
  wire n28759;
  wire n28760;
  wire n28761;
  wire n28763;
  wire n28764;
  wire n28765;
  wire n28767;
  wire n28768;
  wire n28769;
  wire [7:0] n28771;
  reg n28772;
  reg [7:0] n28773;
  assign bus_dout = n28771; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n28772; //(module output)
  // registerpackage:67
  assign dout_buffer = n28773;
  // registerpackage:69
  assign adri = 9'b100100110;
  // registerpackage:87
  assign n28716 = bus_adr == adri;
  // registerpackage:87
  assign n28717 = bus_wren & n28716;
  // registerpackage:89
  assign n28718 = bus_din[0];
  // registerpackage:89
  assign n28719 = bus_din[1];
  // registerpackage:89
  assign n28720 = bus_din[2];
  // registerpackage:89
  assign n28721 = bus_din[3];
  // registerpackage:89
  assign n28722 = bus_din[4];
  // registerpackage:89
  assign n28723 = bus_din[5];
  // registerpackage:89
  assign n28724 = bus_din[6];
  // registerpackage:89
  assign n28725 = bus_din[7];
  // registerpackage:87
  assign n28728 = n28717 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n28729 = {n28725, n28724, n28723, n28722, n28721, n28720, n28719, n28718};
  // registerpackage:87
  assign n28730 = n28717 ? n28729 : dout_buffer;
  // registerpackage:81
  assign n28732 = bus_rst ? 1'b0 : n28728;
  // registerpackage:81
  assign n28735 = bus_rst ? 8'b00000000 : n28730;
  // registerpackage:102
  assign n28739 = din[0];
  // registerpackage:102
  assign n28740 = bus_adr == adri;
  // registerpackage:102
  assign n28741 = n28740 ? n28739 : 1'b0;
  // registerpackage:102
  assign n28743 = din[1];
  // registerpackage:102
  assign n28744 = bus_adr == adri;
  // registerpackage:102
  assign n28745 = n28744 ? n28743 : 1'b0;
  // registerpackage:102
  assign n28747 = din[2];
  // registerpackage:102
  assign n28748 = bus_adr == adri;
  // registerpackage:102
  assign n28749 = n28748 ? n28747 : 1'b0;
  // registerpackage:102
  assign n28751 = din[3];
  // registerpackage:102
  assign n28752 = bus_adr == adri;
  // registerpackage:102
  assign n28753 = n28752 ? n28751 : 1'b0;
  // registerpackage:102
  assign n28755 = din[4];
  // registerpackage:102
  assign n28756 = bus_adr == adri;
  // registerpackage:102
  assign n28757 = n28756 ? n28755 : 1'b0;
  // registerpackage:102
  assign n28759 = din[5];
  // registerpackage:102
  assign n28760 = bus_adr == adri;
  // registerpackage:102
  assign n28761 = n28760 ? n28759 : 1'b0;
  // registerpackage:102
  assign n28763 = din[6];
  // registerpackage:102
  assign n28764 = bus_adr == adri;
  // registerpackage:102
  assign n28765 = n28764 ? n28763 : 1'b0;
  // registerpackage:102
  assign n28767 = din[7];
  // registerpackage:102
  assign n28768 = bus_adr == adri;
  // registerpackage:102
  assign n28769 = n28768 ? n28767 : 1'b0;
  // registerpackage:58
  assign n28771 = {n28769, n28765, n28761, n28757, n28753, n28749, n28745, n28741};
  // registerpackage:77
  always @(posedge clk)
    n28772 <= n28732;
  initial
    n28772 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n28773 <= n28735;
  initial
    n28773 = 8'b00000000;
endmodule

module lynx_ereg_0_cca18d7367
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n28648;
  wire n28649;
  wire n28650;
  wire n28651;
  wire n28652;
  wire n28653;
  wire n28654;
  wire n28655;
  wire n28656;
  wire n28657;
  wire n28660;
  wire [7:0] n28661;
  wire [7:0] n28662;
  wire n28664;
  wire [7:0] n28667;
  wire n28671;
  wire n28672;
  wire n28673;
  wire n28675;
  wire n28676;
  wire n28677;
  wire n28679;
  wire n28680;
  wire n28681;
  wire n28683;
  wire n28684;
  wire n28685;
  wire n28687;
  wire n28688;
  wire n28689;
  wire n28691;
  wire n28692;
  wire n28693;
  wire n28695;
  wire n28696;
  wire n28697;
  wire n28699;
  wire n28700;
  wire n28701;
  wire [7:0] n28703;
  reg n28704;
  reg [7:0] n28705;
  assign bus_dout = n28703; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n28704; //(module output)
  // registerpackage:67
  assign dout_buffer = n28705;
  // registerpackage:69
  assign adri = 9'b100100101;
  // registerpackage:87
  assign n28648 = bus_adr == adri;
  // registerpackage:87
  assign n28649 = bus_wren & n28648;
  // registerpackage:89
  assign n28650 = bus_din[0];
  // registerpackage:89
  assign n28651 = bus_din[1];
  // registerpackage:89
  assign n28652 = bus_din[2];
  // registerpackage:89
  assign n28653 = bus_din[3];
  // registerpackage:89
  assign n28654 = bus_din[4];
  // registerpackage:89
  assign n28655 = bus_din[5];
  // registerpackage:89
  assign n28656 = bus_din[6];
  // registerpackage:89
  assign n28657 = bus_din[7];
  // registerpackage:87
  assign n28660 = n28649 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n28661 = {n28657, n28656, n28655, n28654, n28653, n28652, n28651, n28650};
  // registerpackage:87
  assign n28662 = n28649 ? n28661 : dout_buffer;
  // registerpackage:81
  assign n28664 = bus_rst ? 1'b0 : n28660;
  // registerpackage:81
  assign n28667 = bus_rst ? 8'b00000000 : n28662;
  // registerpackage:102
  assign n28671 = din[0];
  // registerpackage:102
  assign n28672 = bus_adr == adri;
  // registerpackage:102
  assign n28673 = n28672 ? n28671 : 1'b0;
  // registerpackage:102
  assign n28675 = din[1];
  // registerpackage:102
  assign n28676 = bus_adr == adri;
  // registerpackage:102
  assign n28677 = n28676 ? n28675 : 1'b0;
  // registerpackage:102
  assign n28679 = din[2];
  // registerpackage:102
  assign n28680 = bus_adr == adri;
  // registerpackage:102
  assign n28681 = n28680 ? n28679 : 1'b0;
  // registerpackage:102
  assign n28683 = din[3];
  // registerpackage:102
  assign n28684 = bus_adr == adri;
  // registerpackage:102
  assign n28685 = n28684 ? n28683 : 1'b0;
  // registerpackage:102
  assign n28687 = din[4];
  // registerpackage:102
  assign n28688 = bus_adr == adri;
  // registerpackage:102
  assign n28689 = n28688 ? n28687 : 1'b0;
  // registerpackage:102
  assign n28691 = din[5];
  // registerpackage:102
  assign n28692 = bus_adr == adri;
  // registerpackage:102
  assign n28693 = n28692 ? n28691 : 1'b0;
  // registerpackage:102
  assign n28695 = din[6];
  // registerpackage:102
  assign n28696 = bus_adr == adri;
  // registerpackage:102
  assign n28697 = n28696 ? n28695 : 1'b0;
  // registerpackage:102
  assign n28699 = din[7];
  // registerpackage:102
  assign n28700 = bus_adr == adri;
  // registerpackage:102
  assign n28701 = n28700 ? n28699 : 1'b0;
  // registerpackage:58
  assign n28703 = {n28701, n28697, n28693, n28689, n28685, n28681, n28677, n28673};
  // registerpackage:77
  always @(posedge clk)
    n28704 <= n28664;
  initial
    n28704 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n28705 <= n28667;
  initial
    n28705 = 8'b00000000;
endmodule

module lynx_ereg_0_4b5666d20f
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n28580;
  wire n28581;
  wire n28582;
  wire n28583;
  wire n28584;
  wire n28585;
  wire n28586;
  wire n28587;
  wire n28588;
  wire n28589;
  wire n28592;
  wire [7:0] n28593;
  wire [7:0] n28594;
  wire n28596;
  wire [7:0] n28599;
  wire n28603;
  wire n28604;
  wire n28605;
  wire n28607;
  wire n28608;
  wire n28609;
  wire n28611;
  wire n28612;
  wire n28613;
  wire n28615;
  wire n28616;
  wire n28617;
  wire n28619;
  wire n28620;
  wire n28621;
  wire n28623;
  wire n28624;
  wire n28625;
  wire n28627;
  wire n28628;
  wire n28629;
  wire n28631;
  wire n28632;
  wire n28633;
  wire [7:0] n28635;
  reg n28636;
  reg [7:0] n28637;
  assign bus_dout = n28635; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n28636; //(module output)
  // registerpackage:67
  assign dout_buffer = n28637;
  // registerpackage:69
  assign adri = 9'b100100100;
  // registerpackage:87
  assign n28580 = bus_adr == adri;
  // registerpackage:87
  assign n28581 = bus_wren & n28580;
  // registerpackage:89
  assign n28582 = bus_din[0];
  // registerpackage:89
  assign n28583 = bus_din[1];
  // registerpackage:89
  assign n28584 = bus_din[2];
  // registerpackage:89
  assign n28585 = bus_din[3];
  // registerpackage:89
  assign n28586 = bus_din[4];
  // registerpackage:89
  assign n28587 = bus_din[5];
  // registerpackage:89
  assign n28588 = bus_din[6];
  // registerpackage:89
  assign n28589 = bus_din[7];
  // registerpackage:87
  assign n28592 = n28581 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n28593 = {n28589, n28588, n28587, n28586, n28585, n28584, n28583, n28582};
  // registerpackage:87
  assign n28594 = n28581 ? n28593 : dout_buffer;
  // registerpackage:81
  assign n28596 = bus_rst ? 1'b0 : n28592;
  // registerpackage:81
  assign n28599 = bus_rst ? 8'b00000000 : n28594;
  // registerpackage:102
  assign n28603 = din[0];
  // registerpackage:102
  assign n28604 = bus_adr == adri;
  // registerpackage:102
  assign n28605 = n28604 ? n28603 : 1'b0;
  // registerpackage:102
  assign n28607 = din[1];
  // registerpackage:102
  assign n28608 = bus_adr == adri;
  // registerpackage:102
  assign n28609 = n28608 ? n28607 : 1'b0;
  // registerpackage:102
  assign n28611 = din[2];
  // registerpackage:102
  assign n28612 = bus_adr == adri;
  // registerpackage:102
  assign n28613 = n28612 ? n28611 : 1'b0;
  // registerpackage:102
  assign n28615 = din[3];
  // registerpackage:102
  assign n28616 = bus_adr == adri;
  // registerpackage:102
  assign n28617 = n28616 ? n28615 : 1'b0;
  // registerpackage:102
  assign n28619 = din[4];
  // registerpackage:102
  assign n28620 = bus_adr == adri;
  // registerpackage:102
  assign n28621 = n28620 ? n28619 : 1'b0;
  // registerpackage:102
  assign n28623 = din[5];
  // registerpackage:102
  assign n28624 = bus_adr == adri;
  // registerpackage:102
  assign n28625 = n28624 ? n28623 : 1'b0;
  // registerpackage:102
  assign n28627 = din[6];
  // registerpackage:102
  assign n28628 = bus_adr == adri;
  // registerpackage:102
  assign n28629 = n28628 ? n28627 : 1'b0;
  // registerpackage:102
  assign n28631 = din[7];
  // registerpackage:102
  assign n28632 = bus_adr == adri;
  // registerpackage:102
  assign n28633 = n28632 ? n28631 : 1'b0;
  // registerpackage:58
  assign n28635 = {n28633, n28629, n28625, n28621, n28617, n28613, n28609, n28605};
  // registerpackage:77
  always @(posedge clk)
    n28636 <= n28596;
  initial
    n28636 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n28637 <= n28599;
  initial
    n28637 = 8'b00000000;
endmodule

module lynx_ereg_0_a0b5a73946
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n28512;
  wire n28513;
  wire n28514;
  wire n28515;
  wire n28516;
  wire n28517;
  wire n28518;
  wire n28519;
  wire n28520;
  wire n28521;
  wire n28524;
  wire [7:0] n28525;
  wire [7:0] n28526;
  wire n28528;
  wire [7:0] n28531;
  wire n28535;
  wire n28536;
  wire n28537;
  wire n28539;
  wire n28540;
  wire n28541;
  wire n28543;
  wire n28544;
  wire n28545;
  wire n28547;
  wire n28548;
  wire n28549;
  wire n28551;
  wire n28552;
  wire n28553;
  wire n28555;
  wire n28556;
  wire n28557;
  wire n28559;
  wire n28560;
  wire n28561;
  wire n28563;
  wire n28564;
  wire n28565;
  wire [7:0] n28567;
  reg n28568;
  reg [7:0] n28569;
  assign bus_dout = n28567; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n28568; //(module output)
  // registerpackage:67
  assign dout_buffer = n28569;
  // registerpackage:69
  assign adri = 9'b100100011;
  // registerpackage:87
  assign n28512 = bus_adr == adri;
  // registerpackage:87
  assign n28513 = bus_wren & n28512;
  // registerpackage:89
  assign n28514 = bus_din[0];
  // registerpackage:89
  assign n28515 = bus_din[1];
  // registerpackage:89
  assign n28516 = bus_din[2];
  // registerpackage:89
  assign n28517 = bus_din[3];
  // registerpackage:89
  assign n28518 = bus_din[4];
  // registerpackage:89
  assign n28519 = bus_din[5];
  // registerpackage:89
  assign n28520 = bus_din[6];
  // registerpackage:89
  assign n28521 = bus_din[7];
  // registerpackage:87
  assign n28524 = n28513 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n28525 = {n28521, n28520, n28519, n28518, n28517, n28516, n28515, n28514};
  // registerpackage:87
  assign n28526 = n28513 ? n28525 : dout_buffer;
  // registerpackage:81
  assign n28528 = bus_rst ? 1'b0 : n28524;
  // registerpackage:81
  assign n28531 = bus_rst ? 8'b00000000 : n28526;
  // registerpackage:102
  assign n28535 = din[0];
  // registerpackage:102
  assign n28536 = bus_adr == adri;
  // registerpackage:102
  assign n28537 = n28536 ? n28535 : 1'b0;
  // registerpackage:102
  assign n28539 = din[1];
  // registerpackage:102
  assign n28540 = bus_adr == adri;
  // registerpackage:102
  assign n28541 = n28540 ? n28539 : 1'b0;
  // registerpackage:102
  assign n28543 = din[2];
  // registerpackage:102
  assign n28544 = bus_adr == adri;
  // registerpackage:102
  assign n28545 = n28544 ? n28543 : 1'b0;
  // registerpackage:102
  assign n28547 = din[3];
  // registerpackage:102
  assign n28548 = bus_adr == adri;
  // registerpackage:102
  assign n28549 = n28548 ? n28547 : 1'b0;
  // registerpackage:102
  assign n28551 = din[4];
  // registerpackage:102
  assign n28552 = bus_adr == adri;
  // registerpackage:102
  assign n28553 = n28552 ? n28551 : 1'b0;
  // registerpackage:102
  assign n28555 = din[5];
  // registerpackage:102
  assign n28556 = bus_adr == adri;
  // registerpackage:102
  assign n28557 = n28556 ? n28555 : 1'b0;
  // registerpackage:102
  assign n28559 = din[6];
  // registerpackage:102
  assign n28560 = bus_adr == adri;
  // registerpackage:102
  assign n28561 = n28560 ? n28559 : 1'b0;
  // registerpackage:102
  assign n28563 = din[7];
  // registerpackage:102
  assign n28564 = bus_adr == adri;
  // registerpackage:102
  assign n28565 = n28564 ? n28563 : 1'b0;
  // registerpackage:58
  assign n28567 = {n28565, n28561, n28557, n28553, n28549, n28545, n28541, n28537};
  // registerpackage:77
  always @(posedge clk)
    n28568 <= n28528;
  initial
    n28568 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n28569 <= n28531;
  initial
    n28569 = 8'b00000000;
endmodule

module lynx_ereg_0_f0af62ae18
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n28444;
  wire n28445;
  wire n28446;
  wire n28447;
  wire n28448;
  wire n28449;
  wire n28450;
  wire n28451;
  wire n28452;
  wire n28453;
  wire n28456;
  wire [7:0] n28457;
  wire [7:0] n28458;
  wire n28460;
  wire [7:0] n28463;
  wire n28467;
  wire n28468;
  wire n28469;
  wire n28471;
  wire n28472;
  wire n28473;
  wire n28475;
  wire n28476;
  wire n28477;
  wire n28479;
  wire n28480;
  wire n28481;
  wire n28483;
  wire n28484;
  wire n28485;
  wire n28487;
  wire n28488;
  wire n28489;
  wire n28491;
  wire n28492;
  wire n28493;
  wire n28495;
  wire n28496;
  wire n28497;
  wire [7:0] n28499;
  reg n28500;
  reg [7:0] n28501;
  assign bus_dout = n28499; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n28500; //(module output)
  // registerpackage:67
  assign dout_buffer = n28501;
  // registerpackage:69
  assign adri = 9'b100100010;
  // registerpackage:87
  assign n28444 = bus_adr == adri;
  // registerpackage:87
  assign n28445 = bus_wren & n28444;
  // registerpackage:89
  assign n28446 = bus_din[0];
  // registerpackage:89
  assign n28447 = bus_din[1];
  // registerpackage:89
  assign n28448 = bus_din[2];
  // registerpackage:89
  assign n28449 = bus_din[3];
  // registerpackage:89
  assign n28450 = bus_din[4];
  // registerpackage:89
  assign n28451 = bus_din[5];
  // registerpackage:89
  assign n28452 = bus_din[6];
  // registerpackage:89
  assign n28453 = bus_din[7];
  // registerpackage:87
  assign n28456 = n28445 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n28457 = {n28453, n28452, n28451, n28450, n28449, n28448, n28447, n28446};
  // registerpackage:87
  assign n28458 = n28445 ? n28457 : dout_buffer;
  // registerpackage:81
  assign n28460 = bus_rst ? 1'b0 : n28456;
  // registerpackage:81
  assign n28463 = bus_rst ? 8'b00000000 : n28458;
  // registerpackage:102
  assign n28467 = din[0];
  // registerpackage:102
  assign n28468 = bus_adr == adri;
  // registerpackage:102
  assign n28469 = n28468 ? n28467 : 1'b0;
  // registerpackage:102
  assign n28471 = din[1];
  // registerpackage:102
  assign n28472 = bus_adr == adri;
  // registerpackage:102
  assign n28473 = n28472 ? n28471 : 1'b0;
  // registerpackage:102
  assign n28475 = din[2];
  // registerpackage:102
  assign n28476 = bus_adr == adri;
  // registerpackage:102
  assign n28477 = n28476 ? n28475 : 1'b0;
  // registerpackage:102
  assign n28479 = din[3];
  // registerpackage:102
  assign n28480 = bus_adr == adri;
  // registerpackage:102
  assign n28481 = n28480 ? n28479 : 1'b0;
  // registerpackage:102
  assign n28483 = din[4];
  // registerpackage:102
  assign n28484 = bus_adr == adri;
  // registerpackage:102
  assign n28485 = n28484 ? n28483 : 1'b0;
  // registerpackage:102
  assign n28487 = din[5];
  // registerpackage:102
  assign n28488 = bus_adr == adri;
  // registerpackage:102
  assign n28489 = n28488 ? n28487 : 1'b0;
  // registerpackage:102
  assign n28491 = din[6];
  // registerpackage:102
  assign n28492 = bus_adr == adri;
  // registerpackage:102
  assign n28493 = n28492 ? n28491 : 1'b0;
  // registerpackage:102
  assign n28495 = din[7];
  // registerpackage:102
  assign n28496 = bus_adr == adri;
  // registerpackage:102
  assign n28497 = n28496 ? n28495 : 1'b0;
  // registerpackage:58
  assign n28499 = {n28497, n28493, n28489, n28485, n28481, n28477, n28473, n28469};
  // registerpackage:77
  always @(posedge clk)
    n28500 <= n28460;
  initial
    n28500 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n28501 <= n28463;
  initial
    n28501 = 8'b00000000;
endmodule

module lynx_ereg_0_b570689c02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n28376;
  wire n28377;
  wire n28378;
  wire n28379;
  wire n28380;
  wire n28381;
  wire n28382;
  wire n28383;
  wire n28384;
  wire n28385;
  wire n28388;
  wire [7:0] n28389;
  wire [7:0] n28390;
  wire n28392;
  wire [7:0] n28395;
  wire n28399;
  wire n28400;
  wire n28401;
  wire n28403;
  wire n28404;
  wire n28405;
  wire n28407;
  wire n28408;
  wire n28409;
  wire n28411;
  wire n28412;
  wire n28413;
  wire n28415;
  wire n28416;
  wire n28417;
  wire n28419;
  wire n28420;
  wire n28421;
  wire n28423;
  wire n28424;
  wire n28425;
  wire n28427;
  wire n28428;
  wire n28429;
  wire [7:0] n28431;
  reg n28432;
  reg [7:0] n28433;
  assign bus_dout = n28431; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n28432; //(module output)
  // registerpackage:67
  assign dout_buffer = n28433;
  // registerpackage:69
  assign adri = 9'b100100001;
  // registerpackage:87
  assign n28376 = bus_adr == adri;
  // registerpackage:87
  assign n28377 = bus_wren & n28376;
  // registerpackage:89
  assign n28378 = bus_din[0];
  // registerpackage:89
  assign n28379 = bus_din[1];
  // registerpackage:89
  assign n28380 = bus_din[2];
  // registerpackage:89
  assign n28381 = bus_din[3];
  // registerpackage:89
  assign n28382 = bus_din[4];
  // registerpackage:89
  assign n28383 = bus_din[5];
  // registerpackage:89
  assign n28384 = bus_din[6];
  // registerpackage:89
  assign n28385 = bus_din[7];
  // registerpackage:87
  assign n28388 = n28377 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n28389 = {n28385, n28384, n28383, n28382, n28381, n28380, n28379, n28378};
  // registerpackage:87
  assign n28390 = n28377 ? n28389 : dout_buffer;
  // registerpackage:81
  assign n28392 = bus_rst ? 1'b0 : n28388;
  // registerpackage:81
  assign n28395 = bus_rst ? 8'b00000000 : n28390;
  // registerpackage:102
  assign n28399 = din[0];
  // registerpackage:102
  assign n28400 = bus_adr == adri;
  // registerpackage:102
  assign n28401 = n28400 ? n28399 : 1'b0;
  // registerpackage:102
  assign n28403 = din[1];
  // registerpackage:102
  assign n28404 = bus_adr == adri;
  // registerpackage:102
  assign n28405 = n28404 ? n28403 : 1'b0;
  // registerpackage:102
  assign n28407 = din[2];
  // registerpackage:102
  assign n28408 = bus_adr == adri;
  // registerpackage:102
  assign n28409 = n28408 ? n28407 : 1'b0;
  // registerpackage:102
  assign n28411 = din[3];
  // registerpackage:102
  assign n28412 = bus_adr == adri;
  // registerpackage:102
  assign n28413 = n28412 ? n28411 : 1'b0;
  // registerpackage:102
  assign n28415 = din[4];
  // registerpackage:102
  assign n28416 = bus_adr == adri;
  // registerpackage:102
  assign n28417 = n28416 ? n28415 : 1'b0;
  // registerpackage:102
  assign n28419 = din[5];
  // registerpackage:102
  assign n28420 = bus_adr == adri;
  // registerpackage:102
  assign n28421 = n28420 ? n28419 : 1'b0;
  // registerpackage:102
  assign n28423 = din[6];
  // registerpackage:102
  assign n28424 = bus_adr == adri;
  // registerpackage:102
  assign n28425 = n28424 ? n28423 : 1'b0;
  // registerpackage:102
  assign n28427 = din[7];
  // registerpackage:102
  assign n28428 = bus_adr == adri;
  // registerpackage:102
  assign n28429 = n28428 ? n28427 : 1'b0;
  // registerpackage:58
  assign n28431 = {n28429, n28425, n28421, n28417, n28413, n28409, n28405, n28401};
  // registerpackage:77
  always @(posedge clk)
    n28432 <= n28392;
  initial
    n28432 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n28433 <= n28395;
  initial
    n28433 = 8'b00000000;
endmodule

module lynx_ereg_0_9032039517
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n28308;
  wire n28309;
  wire n28310;
  wire n28311;
  wire n28312;
  wire n28313;
  wire n28314;
  wire n28315;
  wire n28316;
  wire n28317;
  wire n28320;
  wire [7:0] n28321;
  wire [7:0] n28322;
  wire n28324;
  wire [7:0] n28327;
  wire n28331;
  wire n28332;
  wire n28333;
  wire n28335;
  wire n28336;
  wire n28337;
  wire n28339;
  wire n28340;
  wire n28341;
  wire n28343;
  wire n28344;
  wire n28345;
  wire n28347;
  wire n28348;
  wire n28349;
  wire n28351;
  wire n28352;
  wire n28353;
  wire n28355;
  wire n28356;
  wire n28357;
  wire n28359;
  wire n28360;
  wire n28361;
  wire [7:0] n28363;
  reg n28364;
  reg [7:0] n28365;
  assign bus_dout = n28363; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n28364; //(module output)
  // registerpackage:67
  assign dout_buffer = n28365;
  // registerpackage:69
  assign adri = 9'b100100000;
  // registerpackage:87
  assign n28308 = bus_adr == adri;
  // registerpackage:87
  assign n28309 = bus_wren & n28308;
  // registerpackage:89
  assign n28310 = bus_din[0];
  // registerpackage:89
  assign n28311 = bus_din[1];
  // registerpackage:89
  assign n28312 = bus_din[2];
  // registerpackage:89
  assign n28313 = bus_din[3];
  // registerpackage:89
  assign n28314 = bus_din[4];
  // registerpackage:89
  assign n28315 = bus_din[5];
  // registerpackage:89
  assign n28316 = bus_din[6];
  // registerpackage:89
  assign n28317 = bus_din[7];
  // registerpackage:87
  assign n28320 = n28309 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n28321 = {n28317, n28316, n28315, n28314, n28313, n28312, n28311, n28310};
  // registerpackage:87
  assign n28322 = n28309 ? n28321 : dout_buffer;
  // registerpackage:81
  assign n28324 = bus_rst ? 1'b0 : n28320;
  // registerpackage:81
  assign n28327 = bus_rst ? 8'b00000000 : n28322;
  // registerpackage:102
  assign n28331 = din[0];
  // registerpackage:102
  assign n28332 = bus_adr == adri;
  // registerpackage:102
  assign n28333 = n28332 ? n28331 : 1'b0;
  // registerpackage:102
  assign n28335 = din[1];
  // registerpackage:102
  assign n28336 = bus_adr == adri;
  // registerpackage:102
  assign n28337 = n28336 ? n28335 : 1'b0;
  // registerpackage:102
  assign n28339 = din[2];
  // registerpackage:102
  assign n28340 = bus_adr == adri;
  // registerpackage:102
  assign n28341 = n28340 ? n28339 : 1'b0;
  // registerpackage:102
  assign n28343 = din[3];
  // registerpackage:102
  assign n28344 = bus_adr == adri;
  // registerpackage:102
  assign n28345 = n28344 ? n28343 : 1'b0;
  // registerpackage:102
  assign n28347 = din[4];
  // registerpackage:102
  assign n28348 = bus_adr == adri;
  // registerpackage:102
  assign n28349 = n28348 ? n28347 : 1'b0;
  // registerpackage:102
  assign n28351 = din[5];
  // registerpackage:102
  assign n28352 = bus_adr == adri;
  // registerpackage:102
  assign n28353 = n28352 ? n28351 : 1'b0;
  // registerpackage:102
  assign n28355 = din[6];
  // registerpackage:102
  assign n28356 = bus_adr == adri;
  // registerpackage:102
  assign n28357 = n28356 ? n28355 : 1'b0;
  // registerpackage:102
  assign n28359 = din[7];
  // registerpackage:102
  assign n28360 = bus_adr == adri;
  // registerpackage:102
  assign n28361 = n28360 ? n28359 : 1'b0;
  // registerpackage:58
  assign n28363 = {n28361, n28357, n28353, n28349, n28345, n28341, n28337, n28333};
  // registerpackage:77
  always @(posedge clk)
    n28364 <= n28324;
  initial
    n28364 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n28365 <= n28327;
  initial
    n28365 = 8'b00000000;
endmodule

module lynx_ereg_0_30fd63e7b9
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n27942;
  wire n27943;
  wire n27944;
  wire n27945;
  wire n27946;
  wire n27947;
  wire n27948;
  wire n27949;
  wire n27950;
  wire n27951;
  wire n27954;
  wire [7:0] n27955;
  wire [7:0] n27956;
  wire n27958;
  wire [7:0] n27961;
  wire n27965;
  wire n27966;
  wire n27967;
  wire n27969;
  wire n27970;
  wire n27971;
  wire n27973;
  wire n27974;
  wire n27975;
  wire n27977;
  wire n27978;
  wire n27979;
  wire n27981;
  wire n27982;
  wire n27983;
  wire n27985;
  wire n27986;
  wire n27987;
  wire n27989;
  wire n27990;
  wire n27991;
  wire n27993;
  wire n27994;
  wire n27995;
  wire [7:0] n27997;
  reg n27998;
  reg [7:0] n27999;
  assign bus_dout = n27997; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n27998; //(module output)
  // registerpackage:67
  assign dout_buffer = n27999;
  // registerpackage:69
  assign adri = 9'b100011111;
  // registerpackage:87
  assign n27942 = bus_adr == adri;
  // registerpackage:87
  assign n27943 = bus_wren & n27942;
  // registerpackage:89
  assign n27944 = bus_din[0];
  // registerpackage:89
  assign n27945 = bus_din[1];
  // registerpackage:89
  assign n27946 = bus_din[2];
  // registerpackage:89
  assign n27947 = bus_din[3];
  // registerpackage:89
  assign n27948 = bus_din[4];
  // registerpackage:89
  assign n27949 = bus_din[5];
  // registerpackage:89
  assign n27950 = bus_din[6];
  // registerpackage:89
  assign n27951 = bus_din[7];
  // registerpackage:87
  assign n27954 = n27943 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n27955 = {n27951, n27950, n27949, n27948, n27947, n27946, n27945, n27944};
  // registerpackage:87
  assign n27956 = n27943 ? n27955 : dout_buffer;
  // registerpackage:81
  assign n27958 = bus_rst ? 1'b0 : n27954;
  // registerpackage:81
  assign n27961 = bus_rst ? 8'b00000000 : n27956;
  // registerpackage:102
  assign n27965 = din[0];
  // registerpackage:102
  assign n27966 = bus_adr == adri;
  // registerpackage:102
  assign n27967 = n27966 ? n27965 : 1'b0;
  // registerpackage:102
  assign n27969 = din[1];
  // registerpackage:102
  assign n27970 = bus_adr == adri;
  // registerpackage:102
  assign n27971 = n27970 ? n27969 : 1'b0;
  // registerpackage:102
  assign n27973 = din[2];
  // registerpackage:102
  assign n27974 = bus_adr == adri;
  // registerpackage:102
  assign n27975 = n27974 ? n27973 : 1'b0;
  // registerpackage:102
  assign n27977 = din[3];
  // registerpackage:102
  assign n27978 = bus_adr == adri;
  // registerpackage:102
  assign n27979 = n27978 ? n27977 : 1'b0;
  // registerpackage:102
  assign n27981 = din[4];
  // registerpackage:102
  assign n27982 = bus_adr == adri;
  // registerpackage:102
  assign n27983 = n27982 ? n27981 : 1'b0;
  // registerpackage:102
  assign n27985 = din[5];
  // registerpackage:102
  assign n27986 = bus_adr == adri;
  // registerpackage:102
  assign n27987 = n27986 ? n27985 : 1'b0;
  // registerpackage:102
  assign n27989 = din[6];
  // registerpackage:102
  assign n27990 = bus_adr == adri;
  // registerpackage:102
  assign n27991 = n27990 ? n27989 : 1'b0;
  // registerpackage:102
  assign n27993 = din[7];
  // registerpackage:102
  assign n27994 = bus_adr == adri;
  // registerpackage:102
  assign n27995 = n27994 ? n27993 : 1'b0;
  // registerpackage:58
  assign n27997 = {n27995, n27991, n27987, n27983, n27979, n27975, n27971, n27967};
  // registerpackage:77
  always @(posedge clk)
    n27998 <= n27958;
  initial
    n27998 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n27999 <= n27961;
  initial
    n27999 = 8'b00000000;
endmodule

module lynx_ereg_0_d92d8fd9ba
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n27874;
  wire n27875;
  wire n27876;
  wire n27877;
  wire n27878;
  wire n27879;
  wire n27880;
  wire n27881;
  wire n27882;
  wire n27883;
  wire n27886;
  wire [7:0] n27887;
  wire [7:0] n27888;
  wire n27890;
  wire [7:0] n27893;
  wire n27897;
  wire n27898;
  wire n27899;
  wire n27901;
  wire n27902;
  wire n27903;
  wire n27905;
  wire n27906;
  wire n27907;
  wire n27909;
  wire n27910;
  wire n27911;
  wire n27913;
  wire n27914;
  wire n27915;
  wire n27917;
  wire n27918;
  wire n27919;
  wire n27921;
  wire n27922;
  wire n27923;
  wire n27925;
  wire n27926;
  wire n27927;
  wire [7:0] n27929;
  reg n27930;
  reg [7:0] n27931;
  assign bus_dout = n27929; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n27930; //(module output)
  // registerpackage:67
  assign dout_buffer = n27931;
  // registerpackage:69
  assign adri = 9'b100011110;
  // registerpackage:87
  assign n27874 = bus_adr == adri;
  // registerpackage:87
  assign n27875 = bus_wren & n27874;
  // registerpackage:89
  assign n27876 = bus_din[0];
  // registerpackage:89
  assign n27877 = bus_din[1];
  // registerpackage:89
  assign n27878 = bus_din[2];
  // registerpackage:89
  assign n27879 = bus_din[3];
  // registerpackage:89
  assign n27880 = bus_din[4];
  // registerpackage:89
  assign n27881 = bus_din[5];
  // registerpackage:89
  assign n27882 = bus_din[6];
  // registerpackage:89
  assign n27883 = bus_din[7];
  // registerpackage:87
  assign n27886 = n27875 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n27887 = {n27883, n27882, n27881, n27880, n27879, n27878, n27877, n27876};
  // registerpackage:87
  assign n27888 = n27875 ? n27887 : dout_buffer;
  // registerpackage:81
  assign n27890 = bus_rst ? 1'b0 : n27886;
  // registerpackage:81
  assign n27893 = bus_rst ? 8'b00000000 : n27888;
  // registerpackage:102
  assign n27897 = din[0];
  // registerpackage:102
  assign n27898 = bus_adr == adri;
  // registerpackage:102
  assign n27899 = n27898 ? n27897 : 1'b0;
  // registerpackage:102
  assign n27901 = din[1];
  // registerpackage:102
  assign n27902 = bus_adr == adri;
  // registerpackage:102
  assign n27903 = n27902 ? n27901 : 1'b0;
  // registerpackage:102
  assign n27905 = din[2];
  // registerpackage:102
  assign n27906 = bus_adr == adri;
  // registerpackage:102
  assign n27907 = n27906 ? n27905 : 1'b0;
  // registerpackage:102
  assign n27909 = din[3];
  // registerpackage:102
  assign n27910 = bus_adr == adri;
  // registerpackage:102
  assign n27911 = n27910 ? n27909 : 1'b0;
  // registerpackage:102
  assign n27913 = din[4];
  // registerpackage:102
  assign n27914 = bus_adr == adri;
  // registerpackage:102
  assign n27915 = n27914 ? n27913 : 1'b0;
  // registerpackage:102
  assign n27917 = din[5];
  // registerpackage:102
  assign n27918 = bus_adr == adri;
  // registerpackage:102
  assign n27919 = n27918 ? n27917 : 1'b0;
  // registerpackage:102
  assign n27921 = din[6];
  // registerpackage:102
  assign n27922 = bus_adr == adri;
  // registerpackage:102
  assign n27923 = n27922 ? n27921 : 1'b0;
  // registerpackage:102
  assign n27925 = din[7];
  // registerpackage:102
  assign n27926 = bus_adr == adri;
  // registerpackage:102
  assign n27927 = n27926 ? n27925 : 1'b0;
  // registerpackage:58
  assign n27929 = {n27927, n27923, n27919, n27915, n27911, n27907, n27903, n27899};
  // registerpackage:77
  always @(posedge clk)
    n27930 <= n27890;
  initial
    n27930 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n27931 <= n27893;
  initial
    n27931 = 8'b00000000;
endmodule

module lynx_ereg_0_5a90baffbc
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n27806;
  wire n27807;
  wire n27808;
  wire n27809;
  wire n27810;
  wire n27811;
  wire n27812;
  wire n27813;
  wire n27814;
  wire n27815;
  wire n27818;
  wire [7:0] n27819;
  wire [7:0] n27820;
  wire n27822;
  wire [7:0] n27825;
  wire n27829;
  wire n27830;
  wire n27831;
  wire n27833;
  wire n27834;
  wire n27835;
  wire n27837;
  wire n27838;
  wire n27839;
  wire n27841;
  wire n27842;
  wire n27843;
  wire n27845;
  wire n27846;
  wire n27847;
  wire n27849;
  wire n27850;
  wire n27851;
  wire n27853;
  wire n27854;
  wire n27855;
  wire n27857;
  wire n27858;
  wire n27859;
  wire [7:0] n27861;
  reg n27862;
  reg [7:0] n27863;
  assign bus_dout = n27861; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n27862; //(module output)
  // registerpackage:67
  assign dout_buffer = n27863;
  // registerpackage:69
  assign adri = 9'b100011101;
  // registerpackage:87
  assign n27806 = bus_adr == adri;
  // registerpackage:87
  assign n27807 = bus_wren & n27806;
  // registerpackage:89
  assign n27808 = bus_din[0];
  // registerpackage:89
  assign n27809 = bus_din[1];
  // registerpackage:89
  assign n27810 = bus_din[2];
  // registerpackage:89
  assign n27811 = bus_din[3];
  // registerpackage:89
  assign n27812 = bus_din[4];
  // registerpackage:89
  assign n27813 = bus_din[5];
  // registerpackage:89
  assign n27814 = bus_din[6];
  // registerpackage:89
  assign n27815 = bus_din[7];
  // registerpackage:87
  assign n27818 = n27807 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n27819 = {n27815, n27814, n27813, n27812, n27811, n27810, n27809, n27808};
  // registerpackage:87
  assign n27820 = n27807 ? n27819 : dout_buffer;
  // registerpackage:81
  assign n27822 = bus_rst ? 1'b0 : n27818;
  // registerpackage:81
  assign n27825 = bus_rst ? 8'b00000000 : n27820;
  // registerpackage:102
  assign n27829 = din[0];
  // registerpackage:102
  assign n27830 = bus_adr == adri;
  // registerpackage:102
  assign n27831 = n27830 ? n27829 : 1'b0;
  // registerpackage:102
  assign n27833 = din[1];
  // registerpackage:102
  assign n27834 = bus_adr == adri;
  // registerpackage:102
  assign n27835 = n27834 ? n27833 : 1'b0;
  // registerpackage:102
  assign n27837 = din[2];
  // registerpackage:102
  assign n27838 = bus_adr == adri;
  // registerpackage:102
  assign n27839 = n27838 ? n27837 : 1'b0;
  // registerpackage:102
  assign n27841 = din[3];
  // registerpackage:102
  assign n27842 = bus_adr == adri;
  // registerpackage:102
  assign n27843 = n27842 ? n27841 : 1'b0;
  // registerpackage:102
  assign n27845 = din[4];
  // registerpackage:102
  assign n27846 = bus_adr == adri;
  // registerpackage:102
  assign n27847 = n27846 ? n27845 : 1'b0;
  // registerpackage:102
  assign n27849 = din[5];
  // registerpackage:102
  assign n27850 = bus_adr == adri;
  // registerpackage:102
  assign n27851 = n27850 ? n27849 : 1'b0;
  // registerpackage:102
  assign n27853 = din[6];
  // registerpackage:102
  assign n27854 = bus_adr == adri;
  // registerpackage:102
  assign n27855 = n27854 ? n27853 : 1'b0;
  // registerpackage:102
  assign n27857 = din[7];
  // registerpackage:102
  assign n27858 = bus_adr == adri;
  // registerpackage:102
  assign n27859 = n27858 ? n27857 : 1'b0;
  // registerpackage:58
  assign n27861 = {n27859, n27855, n27851, n27847, n27843, n27839, n27835, n27831};
  // registerpackage:77
  always @(posedge clk)
    n27862 <= n27822;
  initial
    n27862 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n27863 <= n27825;
  initial
    n27863 = 8'b00000000;
endmodule

module lynx_ereg_0_3134c87256
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n27738;
  wire n27739;
  wire n27740;
  wire n27741;
  wire n27742;
  wire n27743;
  wire n27744;
  wire n27745;
  wire n27746;
  wire n27747;
  wire n27750;
  wire [7:0] n27751;
  wire [7:0] n27752;
  wire n27754;
  wire [7:0] n27757;
  wire n27761;
  wire n27762;
  wire n27763;
  wire n27765;
  wire n27766;
  wire n27767;
  wire n27769;
  wire n27770;
  wire n27771;
  wire n27773;
  wire n27774;
  wire n27775;
  wire n27777;
  wire n27778;
  wire n27779;
  wire n27781;
  wire n27782;
  wire n27783;
  wire n27785;
  wire n27786;
  wire n27787;
  wire n27789;
  wire n27790;
  wire n27791;
  wire [7:0] n27793;
  reg n27794;
  reg [7:0] n27795;
  assign bus_dout = n27793; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n27794; //(module output)
  // registerpackage:67
  assign dout_buffer = n27795;
  // registerpackage:69
  assign adri = 9'b100011100;
  // registerpackage:87
  assign n27738 = bus_adr == adri;
  // registerpackage:87
  assign n27739 = bus_wren & n27738;
  // registerpackage:89
  assign n27740 = bus_din[0];
  // registerpackage:89
  assign n27741 = bus_din[1];
  // registerpackage:89
  assign n27742 = bus_din[2];
  // registerpackage:89
  assign n27743 = bus_din[3];
  // registerpackage:89
  assign n27744 = bus_din[4];
  // registerpackage:89
  assign n27745 = bus_din[5];
  // registerpackage:89
  assign n27746 = bus_din[6];
  // registerpackage:89
  assign n27747 = bus_din[7];
  // registerpackage:87
  assign n27750 = n27739 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n27751 = {n27747, n27746, n27745, n27744, n27743, n27742, n27741, n27740};
  // registerpackage:87
  assign n27752 = n27739 ? n27751 : dout_buffer;
  // registerpackage:81
  assign n27754 = bus_rst ? 1'b0 : n27750;
  // registerpackage:81
  assign n27757 = bus_rst ? 8'b00000000 : n27752;
  // registerpackage:102
  assign n27761 = din[0];
  // registerpackage:102
  assign n27762 = bus_adr == adri;
  // registerpackage:102
  assign n27763 = n27762 ? n27761 : 1'b0;
  // registerpackage:102
  assign n27765 = din[1];
  // registerpackage:102
  assign n27766 = bus_adr == adri;
  // registerpackage:102
  assign n27767 = n27766 ? n27765 : 1'b0;
  // registerpackage:102
  assign n27769 = din[2];
  // registerpackage:102
  assign n27770 = bus_adr == adri;
  // registerpackage:102
  assign n27771 = n27770 ? n27769 : 1'b0;
  // registerpackage:102
  assign n27773 = din[3];
  // registerpackage:102
  assign n27774 = bus_adr == adri;
  // registerpackage:102
  assign n27775 = n27774 ? n27773 : 1'b0;
  // registerpackage:102
  assign n27777 = din[4];
  // registerpackage:102
  assign n27778 = bus_adr == adri;
  // registerpackage:102
  assign n27779 = n27778 ? n27777 : 1'b0;
  // registerpackage:102
  assign n27781 = din[5];
  // registerpackage:102
  assign n27782 = bus_adr == adri;
  // registerpackage:102
  assign n27783 = n27782 ? n27781 : 1'b0;
  // registerpackage:102
  assign n27785 = din[6];
  // registerpackage:102
  assign n27786 = bus_adr == adri;
  // registerpackage:102
  assign n27787 = n27786 ? n27785 : 1'b0;
  // registerpackage:102
  assign n27789 = din[7];
  // registerpackage:102
  assign n27790 = bus_adr == adri;
  // registerpackage:102
  assign n27791 = n27790 ? n27789 : 1'b0;
  // registerpackage:58
  assign n27793 = {n27791, n27787, n27783, n27779, n27775, n27771, n27767, n27763};
  // registerpackage:77
  always @(posedge clk)
    n27794 <= n27754;
  initial
    n27794 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n27795 <= n27757;
  initial
    n27795 = 8'b00000000;
endmodule

module lynx_ereg_0_6b1bbda068
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n27480;
  wire n27481;
  wire n27482;
  wire n27483;
  wire n27484;
  wire n27485;
  wire n27486;
  wire n27487;
  wire n27488;
  wire n27489;
  wire n27492;
  wire [7:0] n27493;
  wire [7:0] n27494;
  wire n27496;
  wire [7:0] n27499;
  wire n27503;
  wire n27504;
  wire n27505;
  wire n27507;
  wire n27508;
  wire n27509;
  wire n27511;
  wire n27512;
  wire n27513;
  wire n27515;
  wire n27516;
  wire n27517;
  wire n27519;
  wire n27520;
  wire n27521;
  wire n27523;
  wire n27524;
  wire n27525;
  wire n27527;
  wire n27528;
  wire n27529;
  wire n27531;
  wire n27532;
  wire n27533;
  wire [7:0] n27535;
  reg n27536;
  reg [7:0] n27537;
  assign bus_dout = n27535; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n27536; //(module output)
  // registerpackage:67
  assign dout_buffer = n27537;
  // registerpackage:69
  assign adri = 9'b100011011;
  // registerpackage:87
  assign n27480 = bus_adr == adri;
  // registerpackage:87
  assign n27481 = bus_wren & n27480;
  // registerpackage:89
  assign n27482 = bus_din[0];
  // registerpackage:89
  assign n27483 = bus_din[1];
  // registerpackage:89
  assign n27484 = bus_din[2];
  // registerpackage:89
  assign n27485 = bus_din[3];
  // registerpackage:89
  assign n27486 = bus_din[4];
  // registerpackage:89
  assign n27487 = bus_din[5];
  // registerpackage:89
  assign n27488 = bus_din[6];
  // registerpackage:89
  assign n27489 = bus_din[7];
  // registerpackage:87
  assign n27492 = n27481 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n27493 = {n27489, n27488, n27487, n27486, n27485, n27484, n27483, n27482};
  // registerpackage:87
  assign n27494 = n27481 ? n27493 : dout_buffer;
  // registerpackage:81
  assign n27496 = bus_rst ? 1'b0 : n27492;
  // registerpackage:81
  assign n27499 = bus_rst ? 8'b00000000 : n27494;
  // registerpackage:102
  assign n27503 = din[0];
  // registerpackage:102
  assign n27504 = bus_adr == adri;
  // registerpackage:102
  assign n27505 = n27504 ? n27503 : 1'b0;
  // registerpackage:102
  assign n27507 = din[1];
  // registerpackage:102
  assign n27508 = bus_adr == adri;
  // registerpackage:102
  assign n27509 = n27508 ? n27507 : 1'b0;
  // registerpackage:102
  assign n27511 = din[2];
  // registerpackage:102
  assign n27512 = bus_adr == adri;
  // registerpackage:102
  assign n27513 = n27512 ? n27511 : 1'b0;
  // registerpackage:102
  assign n27515 = din[3];
  // registerpackage:102
  assign n27516 = bus_adr == adri;
  // registerpackage:102
  assign n27517 = n27516 ? n27515 : 1'b0;
  // registerpackage:102
  assign n27519 = din[4];
  // registerpackage:102
  assign n27520 = bus_adr == adri;
  // registerpackage:102
  assign n27521 = n27520 ? n27519 : 1'b0;
  // registerpackage:102
  assign n27523 = din[5];
  // registerpackage:102
  assign n27524 = bus_adr == adri;
  // registerpackage:102
  assign n27525 = n27524 ? n27523 : 1'b0;
  // registerpackage:102
  assign n27527 = din[6];
  // registerpackage:102
  assign n27528 = bus_adr == adri;
  // registerpackage:102
  assign n27529 = n27528 ? n27527 : 1'b0;
  // registerpackage:102
  assign n27531 = din[7];
  // registerpackage:102
  assign n27532 = bus_adr == adri;
  // registerpackage:102
  assign n27533 = n27532 ? n27531 : 1'b0;
  // registerpackage:58
  assign n27535 = {n27533, n27529, n27525, n27521, n27517, n27513, n27509, n27505};
  // registerpackage:77
  always @(posedge clk)
    n27536 <= n27496;
  initial
    n27536 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n27537 <= n27499;
  initial
    n27537 = 8'b00000000;
endmodule

module lynx_ereg_0_1acafc817a
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n27412;
  wire n27413;
  wire n27414;
  wire n27415;
  wire n27416;
  wire n27417;
  wire n27418;
  wire n27419;
  wire n27420;
  wire n27421;
  wire n27424;
  wire [7:0] n27425;
  wire [7:0] n27426;
  wire n27428;
  wire [7:0] n27431;
  wire n27435;
  wire n27436;
  wire n27437;
  wire n27439;
  wire n27440;
  wire n27441;
  wire n27443;
  wire n27444;
  wire n27445;
  wire n27447;
  wire n27448;
  wire n27449;
  wire n27451;
  wire n27452;
  wire n27453;
  wire n27455;
  wire n27456;
  wire n27457;
  wire n27459;
  wire n27460;
  wire n27461;
  wire n27463;
  wire n27464;
  wire n27465;
  wire [7:0] n27467;
  reg n27468;
  reg [7:0] n27469;
  assign bus_dout = n27467; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n27468; //(module output)
  // registerpackage:67
  assign dout_buffer = n27469;
  // registerpackage:69
  assign adri = 9'b100011010;
  // registerpackage:87
  assign n27412 = bus_adr == adri;
  // registerpackage:87
  assign n27413 = bus_wren & n27412;
  // registerpackage:89
  assign n27414 = bus_din[0];
  // registerpackage:89
  assign n27415 = bus_din[1];
  // registerpackage:89
  assign n27416 = bus_din[2];
  // registerpackage:89
  assign n27417 = bus_din[3];
  // registerpackage:89
  assign n27418 = bus_din[4];
  // registerpackage:89
  assign n27419 = bus_din[5];
  // registerpackage:89
  assign n27420 = bus_din[6];
  // registerpackage:89
  assign n27421 = bus_din[7];
  // registerpackage:87
  assign n27424 = n27413 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n27425 = {n27421, n27420, n27419, n27418, n27417, n27416, n27415, n27414};
  // registerpackage:87
  assign n27426 = n27413 ? n27425 : dout_buffer;
  // registerpackage:81
  assign n27428 = bus_rst ? 1'b0 : n27424;
  // registerpackage:81
  assign n27431 = bus_rst ? 8'b00000000 : n27426;
  // registerpackage:102
  assign n27435 = din[0];
  // registerpackage:102
  assign n27436 = bus_adr == adri;
  // registerpackage:102
  assign n27437 = n27436 ? n27435 : 1'b0;
  // registerpackage:102
  assign n27439 = din[1];
  // registerpackage:102
  assign n27440 = bus_adr == adri;
  // registerpackage:102
  assign n27441 = n27440 ? n27439 : 1'b0;
  // registerpackage:102
  assign n27443 = din[2];
  // registerpackage:102
  assign n27444 = bus_adr == adri;
  // registerpackage:102
  assign n27445 = n27444 ? n27443 : 1'b0;
  // registerpackage:102
  assign n27447 = din[3];
  // registerpackage:102
  assign n27448 = bus_adr == adri;
  // registerpackage:102
  assign n27449 = n27448 ? n27447 : 1'b0;
  // registerpackage:102
  assign n27451 = din[4];
  // registerpackage:102
  assign n27452 = bus_adr == adri;
  // registerpackage:102
  assign n27453 = n27452 ? n27451 : 1'b0;
  // registerpackage:102
  assign n27455 = din[5];
  // registerpackage:102
  assign n27456 = bus_adr == adri;
  // registerpackage:102
  assign n27457 = n27456 ? n27455 : 1'b0;
  // registerpackage:102
  assign n27459 = din[6];
  // registerpackage:102
  assign n27460 = bus_adr == adri;
  // registerpackage:102
  assign n27461 = n27460 ? n27459 : 1'b0;
  // registerpackage:102
  assign n27463 = din[7];
  // registerpackage:102
  assign n27464 = bus_adr == adri;
  // registerpackage:102
  assign n27465 = n27464 ? n27463 : 1'b0;
  // registerpackage:58
  assign n27467 = {n27465, n27461, n27457, n27453, n27449, n27445, n27441, n27437};
  // registerpackage:77
  always @(posedge clk)
    n27468 <= n27428;
  initial
    n27468 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n27469 <= n27431;
  initial
    n27469 = 8'b00000000;
endmodule

module lynx_ereg_0_df81158667
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n27344;
  wire n27345;
  wire n27346;
  wire n27347;
  wire n27348;
  wire n27349;
  wire n27350;
  wire n27351;
  wire n27352;
  wire n27353;
  wire n27356;
  wire [7:0] n27357;
  wire [7:0] n27358;
  wire n27360;
  wire [7:0] n27363;
  wire n27367;
  wire n27368;
  wire n27369;
  wire n27371;
  wire n27372;
  wire n27373;
  wire n27375;
  wire n27376;
  wire n27377;
  wire n27379;
  wire n27380;
  wire n27381;
  wire n27383;
  wire n27384;
  wire n27385;
  wire n27387;
  wire n27388;
  wire n27389;
  wire n27391;
  wire n27392;
  wire n27393;
  wire n27395;
  wire n27396;
  wire n27397;
  wire [7:0] n27399;
  reg n27400;
  reg [7:0] n27401;
  assign bus_dout = n27399; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n27400; //(module output)
  // registerpackage:67
  assign dout_buffer = n27401;
  // registerpackage:69
  assign adri = 9'b100011001;
  // registerpackage:87
  assign n27344 = bus_adr == adri;
  // registerpackage:87
  assign n27345 = bus_wren & n27344;
  // registerpackage:89
  assign n27346 = bus_din[0];
  // registerpackage:89
  assign n27347 = bus_din[1];
  // registerpackage:89
  assign n27348 = bus_din[2];
  // registerpackage:89
  assign n27349 = bus_din[3];
  // registerpackage:89
  assign n27350 = bus_din[4];
  // registerpackage:89
  assign n27351 = bus_din[5];
  // registerpackage:89
  assign n27352 = bus_din[6];
  // registerpackage:89
  assign n27353 = bus_din[7];
  // registerpackage:87
  assign n27356 = n27345 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n27357 = {n27353, n27352, n27351, n27350, n27349, n27348, n27347, n27346};
  // registerpackage:87
  assign n27358 = n27345 ? n27357 : dout_buffer;
  // registerpackage:81
  assign n27360 = bus_rst ? 1'b0 : n27356;
  // registerpackage:81
  assign n27363 = bus_rst ? 8'b00000000 : n27358;
  // registerpackage:102
  assign n27367 = din[0];
  // registerpackage:102
  assign n27368 = bus_adr == adri;
  // registerpackage:102
  assign n27369 = n27368 ? n27367 : 1'b0;
  // registerpackage:102
  assign n27371 = din[1];
  // registerpackage:102
  assign n27372 = bus_adr == adri;
  // registerpackage:102
  assign n27373 = n27372 ? n27371 : 1'b0;
  // registerpackage:102
  assign n27375 = din[2];
  // registerpackage:102
  assign n27376 = bus_adr == adri;
  // registerpackage:102
  assign n27377 = n27376 ? n27375 : 1'b0;
  // registerpackage:102
  assign n27379 = din[3];
  // registerpackage:102
  assign n27380 = bus_adr == adri;
  // registerpackage:102
  assign n27381 = n27380 ? n27379 : 1'b0;
  // registerpackage:102
  assign n27383 = din[4];
  // registerpackage:102
  assign n27384 = bus_adr == adri;
  // registerpackage:102
  assign n27385 = n27384 ? n27383 : 1'b0;
  // registerpackage:102
  assign n27387 = din[5];
  // registerpackage:102
  assign n27388 = bus_adr == adri;
  // registerpackage:102
  assign n27389 = n27388 ? n27387 : 1'b0;
  // registerpackage:102
  assign n27391 = din[6];
  // registerpackage:102
  assign n27392 = bus_adr == adri;
  // registerpackage:102
  assign n27393 = n27392 ? n27391 : 1'b0;
  // registerpackage:102
  assign n27395 = din[7];
  // registerpackage:102
  assign n27396 = bus_adr == adri;
  // registerpackage:102
  assign n27397 = n27396 ? n27395 : 1'b0;
  // registerpackage:58
  assign n27399 = {n27397, n27393, n27389, n27385, n27381, n27377, n27373, n27369};
  // registerpackage:77
  always @(posedge clk)
    n27400 <= n27360;
  initial
    n27400 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n27401 <= n27363;
  initial
    n27401 = 8'b00000000;
endmodule

module lynx_ereg_0_ab2a54bea7
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n27276;
  wire n27277;
  wire n27278;
  wire n27279;
  wire n27280;
  wire n27281;
  wire n27282;
  wire n27283;
  wire n27284;
  wire n27285;
  wire n27288;
  wire [7:0] n27289;
  wire [7:0] n27290;
  wire n27292;
  wire [7:0] n27295;
  wire n27299;
  wire n27300;
  wire n27301;
  wire n27303;
  wire n27304;
  wire n27305;
  wire n27307;
  wire n27308;
  wire n27309;
  wire n27311;
  wire n27312;
  wire n27313;
  wire n27315;
  wire n27316;
  wire n27317;
  wire n27319;
  wire n27320;
  wire n27321;
  wire n27323;
  wire n27324;
  wire n27325;
  wire n27327;
  wire n27328;
  wire n27329;
  wire [7:0] n27331;
  reg n27332;
  reg [7:0] n27333;
  assign bus_dout = n27331; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n27332; //(module output)
  // registerpackage:67
  assign dout_buffer = n27333;
  // registerpackage:69
  assign adri = 9'b100011000;
  // registerpackage:87
  assign n27276 = bus_adr == adri;
  // registerpackage:87
  assign n27277 = bus_wren & n27276;
  // registerpackage:89
  assign n27278 = bus_din[0];
  // registerpackage:89
  assign n27279 = bus_din[1];
  // registerpackage:89
  assign n27280 = bus_din[2];
  // registerpackage:89
  assign n27281 = bus_din[3];
  // registerpackage:89
  assign n27282 = bus_din[4];
  // registerpackage:89
  assign n27283 = bus_din[5];
  // registerpackage:89
  assign n27284 = bus_din[6];
  // registerpackage:89
  assign n27285 = bus_din[7];
  // registerpackage:87
  assign n27288 = n27277 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n27289 = {n27285, n27284, n27283, n27282, n27281, n27280, n27279, n27278};
  // registerpackage:87
  assign n27290 = n27277 ? n27289 : dout_buffer;
  // registerpackage:81
  assign n27292 = bus_rst ? 1'b0 : n27288;
  // registerpackage:81
  assign n27295 = bus_rst ? 8'b00000000 : n27290;
  // registerpackage:102
  assign n27299 = din[0];
  // registerpackage:102
  assign n27300 = bus_adr == adri;
  // registerpackage:102
  assign n27301 = n27300 ? n27299 : 1'b0;
  // registerpackage:102
  assign n27303 = din[1];
  // registerpackage:102
  assign n27304 = bus_adr == adri;
  // registerpackage:102
  assign n27305 = n27304 ? n27303 : 1'b0;
  // registerpackage:102
  assign n27307 = din[2];
  // registerpackage:102
  assign n27308 = bus_adr == adri;
  // registerpackage:102
  assign n27309 = n27308 ? n27307 : 1'b0;
  // registerpackage:102
  assign n27311 = din[3];
  // registerpackage:102
  assign n27312 = bus_adr == adri;
  // registerpackage:102
  assign n27313 = n27312 ? n27311 : 1'b0;
  // registerpackage:102
  assign n27315 = din[4];
  // registerpackage:102
  assign n27316 = bus_adr == adri;
  // registerpackage:102
  assign n27317 = n27316 ? n27315 : 1'b0;
  // registerpackage:102
  assign n27319 = din[5];
  // registerpackage:102
  assign n27320 = bus_adr == adri;
  // registerpackage:102
  assign n27321 = n27320 ? n27319 : 1'b0;
  // registerpackage:102
  assign n27323 = din[6];
  // registerpackage:102
  assign n27324 = bus_adr == adri;
  // registerpackage:102
  assign n27325 = n27324 ? n27323 : 1'b0;
  // registerpackage:102
  assign n27327 = din[7];
  // registerpackage:102
  assign n27328 = bus_adr == adri;
  // registerpackage:102
  assign n27329 = n27328 ? n27327 : 1'b0;
  // registerpackage:58
  assign n27331 = {n27329, n27325, n27321, n27317, n27313, n27309, n27305, n27301};
  // registerpackage:77
  always @(posedge clk)
    n27332 <= n27292;
  initial
    n27332 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n27333 <= n27295;
  initial
    n27333 = 8'b00000000;
endmodule

module lynx_ereg_0_fd054950df
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n27018;
  wire n27019;
  wire n27020;
  wire n27021;
  wire n27022;
  wire n27023;
  wire n27024;
  wire n27025;
  wire n27026;
  wire n27027;
  wire n27030;
  wire [7:0] n27031;
  wire [7:0] n27032;
  wire n27034;
  wire [7:0] n27037;
  wire n27041;
  wire n27042;
  wire n27043;
  wire n27045;
  wire n27046;
  wire n27047;
  wire n27049;
  wire n27050;
  wire n27051;
  wire n27053;
  wire n27054;
  wire n27055;
  wire n27057;
  wire n27058;
  wire n27059;
  wire n27061;
  wire n27062;
  wire n27063;
  wire n27065;
  wire n27066;
  wire n27067;
  wire n27069;
  wire n27070;
  wire n27071;
  wire [7:0] n27073;
  reg n27074;
  reg [7:0] n27075;
  assign bus_dout = n27073; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n27074; //(module output)
  // registerpackage:67
  assign dout_buffer = n27075;
  // registerpackage:69
  assign adri = 9'b100010111;
  // registerpackage:87
  assign n27018 = bus_adr == adri;
  // registerpackage:87
  assign n27019 = bus_wren & n27018;
  // registerpackage:89
  assign n27020 = bus_din[0];
  // registerpackage:89
  assign n27021 = bus_din[1];
  // registerpackage:89
  assign n27022 = bus_din[2];
  // registerpackage:89
  assign n27023 = bus_din[3];
  // registerpackage:89
  assign n27024 = bus_din[4];
  // registerpackage:89
  assign n27025 = bus_din[5];
  // registerpackage:89
  assign n27026 = bus_din[6];
  // registerpackage:89
  assign n27027 = bus_din[7];
  // registerpackage:87
  assign n27030 = n27019 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n27031 = {n27027, n27026, n27025, n27024, n27023, n27022, n27021, n27020};
  // registerpackage:87
  assign n27032 = n27019 ? n27031 : dout_buffer;
  // registerpackage:81
  assign n27034 = bus_rst ? 1'b0 : n27030;
  // registerpackage:81
  assign n27037 = bus_rst ? 8'b00000000 : n27032;
  // registerpackage:102
  assign n27041 = din[0];
  // registerpackage:102
  assign n27042 = bus_adr == adri;
  // registerpackage:102
  assign n27043 = n27042 ? n27041 : 1'b0;
  // registerpackage:102
  assign n27045 = din[1];
  // registerpackage:102
  assign n27046 = bus_adr == adri;
  // registerpackage:102
  assign n27047 = n27046 ? n27045 : 1'b0;
  // registerpackage:102
  assign n27049 = din[2];
  // registerpackage:102
  assign n27050 = bus_adr == adri;
  // registerpackage:102
  assign n27051 = n27050 ? n27049 : 1'b0;
  // registerpackage:102
  assign n27053 = din[3];
  // registerpackage:102
  assign n27054 = bus_adr == adri;
  // registerpackage:102
  assign n27055 = n27054 ? n27053 : 1'b0;
  // registerpackage:102
  assign n27057 = din[4];
  // registerpackage:102
  assign n27058 = bus_adr == adri;
  // registerpackage:102
  assign n27059 = n27058 ? n27057 : 1'b0;
  // registerpackage:102
  assign n27061 = din[5];
  // registerpackage:102
  assign n27062 = bus_adr == adri;
  // registerpackage:102
  assign n27063 = n27062 ? n27061 : 1'b0;
  // registerpackage:102
  assign n27065 = din[6];
  // registerpackage:102
  assign n27066 = bus_adr == adri;
  // registerpackage:102
  assign n27067 = n27066 ? n27065 : 1'b0;
  // registerpackage:102
  assign n27069 = din[7];
  // registerpackage:102
  assign n27070 = bus_adr == adri;
  // registerpackage:102
  assign n27071 = n27070 ? n27069 : 1'b0;
  // registerpackage:58
  assign n27073 = {n27071, n27067, n27063, n27059, n27055, n27051, n27047, n27043};
  // registerpackage:77
  always @(posedge clk)
    n27074 <= n27034;
  initial
    n27074 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n27075 <= n27037;
  initial
    n27075 = 8'b00000000;
endmodule

module lynx_ereg_0_8b67a582ba
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n26950;
  wire n26951;
  wire n26952;
  wire n26953;
  wire n26954;
  wire n26955;
  wire n26956;
  wire n26957;
  wire n26958;
  wire n26959;
  wire n26962;
  wire [7:0] n26963;
  wire [7:0] n26964;
  wire n26966;
  wire [7:0] n26969;
  wire n26973;
  wire n26974;
  wire n26975;
  wire n26977;
  wire n26978;
  wire n26979;
  wire n26981;
  wire n26982;
  wire n26983;
  wire n26985;
  wire n26986;
  wire n26987;
  wire n26989;
  wire n26990;
  wire n26991;
  wire n26993;
  wire n26994;
  wire n26995;
  wire n26997;
  wire n26998;
  wire n26999;
  wire n27001;
  wire n27002;
  wire n27003;
  wire [7:0] n27005;
  reg n27006;
  reg [7:0] n27007;
  assign bus_dout = n27005; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n27006; //(module output)
  // registerpackage:67
  assign dout_buffer = n27007;
  // registerpackage:69
  assign adri = 9'b100010110;
  // registerpackage:87
  assign n26950 = bus_adr == adri;
  // registerpackage:87
  assign n26951 = bus_wren & n26950;
  // registerpackage:89
  assign n26952 = bus_din[0];
  // registerpackage:89
  assign n26953 = bus_din[1];
  // registerpackage:89
  assign n26954 = bus_din[2];
  // registerpackage:89
  assign n26955 = bus_din[3];
  // registerpackage:89
  assign n26956 = bus_din[4];
  // registerpackage:89
  assign n26957 = bus_din[5];
  // registerpackage:89
  assign n26958 = bus_din[6];
  // registerpackage:89
  assign n26959 = bus_din[7];
  // registerpackage:87
  assign n26962 = n26951 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n26963 = {n26959, n26958, n26957, n26956, n26955, n26954, n26953, n26952};
  // registerpackage:87
  assign n26964 = n26951 ? n26963 : dout_buffer;
  // registerpackage:81
  assign n26966 = bus_rst ? 1'b0 : n26962;
  // registerpackage:81
  assign n26969 = bus_rst ? 8'b00000000 : n26964;
  // registerpackage:102
  assign n26973 = din[0];
  // registerpackage:102
  assign n26974 = bus_adr == adri;
  // registerpackage:102
  assign n26975 = n26974 ? n26973 : 1'b0;
  // registerpackage:102
  assign n26977 = din[1];
  // registerpackage:102
  assign n26978 = bus_adr == adri;
  // registerpackage:102
  assign n26979 = n26978 ? n26977 : 1'b0;
  // registerpackage:102
  assign n26981 = din[2];
  // registerpackage:102
  assign n26982 = bus_adr == adri;
  // registerpackage:102
  assign n26983 = n26982 ? n26981 : 1'b0;
  // registerpackage:102
  assign n26985 = din[3];
  // registerpackage:102
  assign n26986 = bus_adr == adri;
  // registerpackage:102
  assign n26987 = n26986 ? n26985 : 1'b0;
  // registerpackage:102
  assign n26989 = din[4];
  // registerpackage:102
  assign n26990 = bus_adr == adri;
  // registerpackage:102
  assign n26991 = n26990 ? n26989 : 1'b0;
  // registerpackage:102
  assign n26993 = din[5];
  // registerpackage:102
  assign n26994 = bus_adr == adri;
  // registerpackage:102
  assign n26995 = n26994 ? n26993 : 1'b0;
  // registerpackage:102
  assign n26997 = din[6];
  // registerpackage:102
  assign n26998 = bus_adr == adri;
  // registerpackage:102
  assign n26999 = n26998 ? n26997 : 1'b0;
  // registerpackage:102
  assign n27001 = din[7];
  // registerpackage:102
  assign n27002 = bus_adr == adri;
  // registerpackage:102
  assign n27003 = n27002 ? n27001 : 1'b0;
  // registerpackage:58
  assign n27005 = {n27003, n26999, n26995, n26991, n26987, n26983, n26979, n26975};
  // registerpackage:77
  always @(posedge clk)
    n27006 <= n26966;
  initial
    n27006 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n27007 <= n26969;
  initial
    n27007 = 8'b00000000;
endmodule

module lynx_ereg_0_749fc36e14
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n26882;
  wire n26883;
  wire n26884;
  wire n26885;
  wire n26886;
  wire n26887;
  wire n26888;
  wire n26889;
  wire n26890;
  wire n26891;
  wire n26894;
  wire [7:0] n26895;
  wire [7:0] n26896;
  wire n26898;
  wire [7:0] n26901;
  wire n26905;
  wire n26906;
  wire n26907;
  wire n26909;
  wire n26910;
  wire n26911;
  wire n26913;
  wire n26914;
  wire n26915;
  wire n26917;
  wire n26918;
  wire n26919;
  wire n26921;
  wire n26922;
  wire n26923;
  wire n26925;
  wire n26926;
  wire n26927;
  wire n26929;
  wire n26930;
  wire n26931;
  wire n26933;
  wire n26934;
  wire n26935;
  wire [7:0] n26937;
  reg n26938;
  reg [7:0] n26939;
  assign bus_dout = n26937; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n26938; //(module output)
  // registerpackage:67
  assign dout_buffer = n26939;
  // registerpackage:69
  assign adri = 9'b100010101;
  // registerpackage:87
  assign n26882 = bus_adr == adri;
  // registerpackage:87
  assign n26883 = bus_wren & n26882;
  // registerpackage:89
  assign n26884 = bus_din[0];
  // registerpackage:89
  assign n26885 = bus_din[1];
  // registerpackage:89
  assign n26886 = bus_din[2];
  // registerpackage:89
  assign n26887 = bus_din[3];
  // registerpackage:89
  assign n26888 = bus_din[4];
  // registerpackage:89
  assign n26889 = bus_din[5];
  // registerpackage:89
  assign n26890 = bus_din[6];
  // registerpackage:89
  assign n26891 = bus_din[7];
  // registerpackage:87
  assign n26894 = n26883 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n26895 = {n26891, n26890, n26889, n26888, n26887, n26886, n26885, n26884};
  // registerpackage:87
  assign n26896 = n26883 ? n26895 : dout_buffer;
  // registerpackage:81
  assign n26898 = bus_rst ? 1'b0 : n26894;
  // registerpackage:81
  assign n26901 = bus_rst ? 8'b00000000 : n26896;
  // registerpackage:102
  assign n26905 = din[0];
  // registerpackage:102
  assign n26906 = bus_adr == adri;
  // registerpackage:102
  assign n26907 = n26906 ? n26905 : 1'b0;
  // registerpackage:102
  assign n26909 = din[1];
  // registerpackage:102
  assign n26910 = bus_adr == adri;
  // registerpackage:102
  assign n26911 = n26910 ? n26909 : 1'b0;
  // registerpackage:102
  assign n26913 = din[2];
  // registerpackage:102
  assign n26914 = bus_adr == adri;
  // registerpackage:102
  assign n26915 = n26914 ? n26913 : 1'b0;
  // registerpackage:102
  assign n26917 = din[3];
  // registerpackage:102
  assign n26918 = bus_adr == adri;
  // registerpackage:102
  assign n26919 = n26918 ? n26917 : 1'b0;
  // registerpackage:102
  assign n26921 = din[4];
  // registerpackage:102
  assign n26922 = bus_adr == adri;
  // registerpackage:102
  assign n26923 = n26922 ? n26921 : 1'b0;
  // registerpackage:102
  assign n26925 = din[5];
  // registerpackage:102
  assign n26926 = bus_adr == adri;
  // registerpackage:102
  assign n26927 = n26926 ? n26925 : 1'b0;
  // registerpackage:102
  assign n26929 = din[6];
  // registerpackage:102
  assign n26930 = bus_adr == adri;
  // registerpackage:102
  assign n26931 = n26930 ? n26929 : 1'b0;
  // registerpackage:102
  assign n26933 = din[7];
  // registerpackage:102
  assign n26934 = bus_adr == adri;
  // registerpackage:102
  assign n26935 = n26934 ? n26933 : 1'b0;
  // registerpackage:58
  assign n26937 = {n26935, n26931, n26927, n26923, n26919, n26915, n26911, n26907};
  // registerpackage:77
  always @(posedge clk)
    n26938 <= n26898;
  initial
    n26938 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n26939 <= n26901;
  initial
    n26939 = 8'b00000000;
endmodule

module lynx_ereg_0_da5eeb1a47
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n26814;
  wire n26815;
  wire n26816;
  wire n26817;
  wire n26818;
  wire n26819;
  wire n26820;
  wire n26821;
  wire n26822;
  wire n26823;
  wire n26826;
  wire [7:0] n26827;
  wire [7:0] n26828;
  wire n26830;
  wire [7:0] n26833;
  wire n26837;
  wire n26838;
  wire n26839;
  wire n26841;
  wire n26842;
  wire n26843;
  wire n26845;
  wire n26846;
  wire n26847;
  wire n26849;
  wire n26850;
  wire n26851;
  wire n26853;
  wire n26854;
  wire n26855;
  wire n26857;
  wire n26858;
  wire n26859;
  wire n26861;
  wire n26862;
  wire n26863;
  wire n26865;
  wire n26866;
  wire n26867;
  wire [7:0] n26869;
  reg n26870;
  reg [7:0] n26871;
  assign bus_dout = n26869; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n26870; //(module output)
  // registerpackage:67
  assign dout_buffer = n26871;
  // registerpackage:69
  assign adri = 9'b100010100;
  // registerpackage:87
  assign n26814 = bus_adr == adri;
  // registerpackage:87
  assign n26815 = bus_wren & n26814;
  // registerpackage:89
  assign n26816 = bus_din[0];
  // registerpackage:89
  assign n26817 = bus_din[1];
  // registerpackage:89
  assign n26818 = bus_din[2];
  // registerpackage:89
  assign n26819 = bus_din[3];
  // registerpackage:89
  assign n26820 = bus_din[4];
  // registerpackage:89
  assign n26821 = bus_din[5];
  // registerpackage:89
  assign n26822 = bus_din[6];
  // registerpackage:89
  assign n26823 = bus_din[7];
  // registerpackage:87
  assign n26826 = n26815 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n26827 = {n26823, n26822, n26821, n26820, n26819, n26818, n26817, n26816};
  // registerpackage:87
  assign n26828 = n26815 ? n26827 : dout_buffer;
  // registerpackage:81
  assign n26830 = bus_rst ? 1'b0 : n26826;
  // registerpackage:81
  assign n26833 = bus_rst ? 8'b00000000 : n26828;
  // registerpackage:102
  assign n26837 = din[0];
  // registerpackage:102
  assign n26838 = bus_adr == adri;
  // registerpackage:102
  assign n26839 = n26838 ? n26837 : 1'b0;
  // registerpackage:102
  assign n26841 = din[1];
  // registerpackage:102
  assign n26842 = bus_adr == adri;
  // registerpackage:102
  assign n26843 = n26842 ? n26841 : 1'b0;
  // registerpackage:102
  assign n26845 = din[2];
  // registerpackage:102
  assign n26846 = bus_adr == adri;
  // registerpackage:102
  assign n26847 = n26846 ? n26845 : 1'b0;
  // registerpackage:102
  assign n26849 = din[3];
  // registerpackage:102
  assign n26850 = bus_adr == adri;
  // registerpackage:102
  assign n26851 = n26850 ? n26849 : 1'b0;
  // registerpackage:102
  assign n26853 = din[4];
  // registerpackage:102
  assign n26854 = bus_adr == adri;
  // registerpackage:102
  assign n26855 = n26854 ? n26853 : 1'b0;
  // registerpackage:102
  assign n26857 = din[5];
  // registerpackage:102
  assign n26858 = bus_adr == adri;
  // registerpackage:102
  assign n26859 = n26858 ? n26857 : 1'b0;
  // registerpackage:102
  assign n26861 = din[6];
  // registerpackage:102
  assign n26862 = bus_adr == adri;
  // registerpackage:102
  assign n26863 = n26862 ? n26861 : 1'b0;
  // registerpackage:102
  assign n26865 = din[7];
  // registerpackage:102
  assign n26866 = bus_adr == adri;
  // registerpackage:102
  assign n26867 = n26866 ? n26865 : 1'b0;
  // registerpackage:58
  assign n26869 = {n26867, n26863, n26859, n26855, n26851, n26847, n26843, n26839};
  // registerpackage:77
  always @(posedge clk)
    n26870 <= n26830;
  initial
    n26870 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n26871 <= n26833;
  initial
    n26871 = 8'b00000000;
endmodule

module lynx_ereg_0_444e02109c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n26556;
  wire n26557;
  wire n26558;
  wire n26559;
  wire n26560;
  wire n26561;
  wire n26562;
  wire n26563;
  wire n26564;
  wire n26565;
  wire n26568;
  wire [7:0] n26569;
  wire [7:0] n26570;
  wire n26572;
  wire [7:0] n26575;
  wire n26579;
  wire n26580;
  wire n26581;
  wire n26583;
  wire n26584;
  wire n26585;
  wire n26587;
  wire n26588;
  wire n26589;
  wire n26591;
  wire n26592;
  wire n26593;
  wire n26595;
  wire n26596;
  wire n26597;
  wire n26599;
  wire n26600;
  wire n26601;
  wire n26603;
  wire n26604;
  wire n26605;
  wire n26607;
  wire n26608;
  wire n26609;
  wire [7:0] n26611;
  reg n26612;
  reg [7:0] n26613;
  assign bus_dout = n26611; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n26612; //(module output)
  // registerpackage:67
  assign dout_buffer = n26613;
  // registerpackage:69
  assign adri = 9'b100010011;
  // registerpackage:87
  assign n26556 = bus_adr == adri;
  // registerpackage:87
  assign n26557 = bus_wren & n26556;
  // registerpackage:89
  assign n26558 = bus_din[0];
  // registerpackage:89
  assign n26559 = bus_din[1];
  // registerpackage:89
  assign n26560 = bus_din[2];
  // registerpackage:89
  assign n26561 = bus_din[3];
  // registerpackage:89
  assign n26562 = bus_din[4];
  // registerpackage:89
  assign n26563 = bus_din[5];
  // registerpackage:89
  assign n26564 = bus_din[6];
  // registerpackage:89
  assign n26565 = bus_din[7];
  // registerpackage:87
  assign n26568 = n26557 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n26569 = {n26565, n26564, n26563, n26562, n26561, n26560, n26559, n26558};
  // registerpackage:87
  assign n26570 = n26557 ? n26569 : dout_buffer;
  // registerpackage:81
  assign n26572 = bus_rst ? 1'b0 : n26568;
  // registerpackage:81
  assign n26575 = bus_rst ? 8'b00000000 : n26570;
  // registerpackage:102
  assign n26579 = din[0];
  // registerpackage:102
  assign n26580 = bus_adr == adri;
  // registerpackage:102
  assign n26581 = n26580 ? n26579 : 1'b0;
  // registerpackage:102
  assign n26583 = din[1];
  // registerpackage:102
  assign n26584 = bus_adr == adri;
  // registerpackage:102
  assign n26585 = n26584 ? n26583 : 1'b0;
  // registerpackage:102
  assign n26587 = din[2];
  // registerpackage:102
  assign n26588 = bus_adr == adri;
  // registerpackage:102
  assign n26589 = n26588 ? n26587 : 1'b0;
  // registerpackage:102
  assign n26591 = din[3];
  // registerpackage:102
  assign n26592 = bus_adr == adri;
  // registerpackage:102
  assign n26593 = n26592 ? n26591 : 1'b0;
  // registerpackage:102
  assign n26595 = din[4];
  // registerpackage:102
  assign n26596 = bus_adr == adri;
  // registerpackage:102
  assign n26597 = n26596 ? n26595 : 1'b0;
  // registerpackage:102
  assign n26599 = din[5];
  // registerpackage:102
  assign n26600 = bus_adr == adri;
  // registerpackage:102
  assign n26601 = n26600 ? n26599 : 1'b0;
  // registerpackage:102
  assign n26603 = din[6];
  // registerpackage:102
  assign n26604 = bus_adr == adri;
  // registerpackage:102
  assign n26605 = n26604 ? n26603 : 1'b0;
  // registerpackage:102
  assign n26607 = din[7];
  // registerpackage:102
  assign n26608 = bus_adr == adri;
  // registerpackage:102
  assign n26609 = n26608 ? n26607 : 1'b0;
  // registerpackage:58
  assign n26611 = {n26609, n26605, n26601, n26597, n26593, n26589, n26585, n26581};
  // registerpackage:77
  always @(posedge clk)
    n26612 <= n26572;
  initial
    n26612 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n26613 <= n26575;
  initial
    n26613 = 8'b00000000;
endmodule

module lynx_ereg_0_314abd4e15
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n26488;
  wire n26489;
  wire n26490;
  wire n26491;
  wire n26492;
  wire n26493;
  wire n26494;
  wire n26495;
  wire n26496;
  wire n26497;
  wire n26500;
  wire [7:0] n26501;
  wire [7:0] n26502;
  wire n26504;
  wire [7:0] n26507;
  wire n26511;
  wire n26512;
  wire n26513;
  wire n26515;
  wire n26516;
  wire n26517;
  wire n26519;
  wire n26520;
  wire n26521;
  wire n26523;
  wire n26524;
  wire n26525;
  wire n26527;
  wire n26528;
  wire n26529;
  wire n26531;
  wire n26532;
  wire n26533;
  wire n26535;
  wire n26536;
  wire n26537;
  wire n26539;
  wire n26540;
  wire n26541;
  wire [7:0] n26543;
  reg n26544;
  reg [7:0] n26545;
  assign bus_dout = n26543; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n26544; //(module output)
  // registerpackage:67
  assign dout_buffer = n26545;
  // registerpackage:69
  assign adri = 9'b100010010;
  // registerpackage:87
  assign n26488 = bus_adr == adri;
  // registerpackage:87
  assign n26489 = bus_wren & n26488;
  // registerpackage:89
  assign n26490 = bus_din[0];
  // registerpackage:89
  assign n26491 = bus_din[1];
  // registerpackage:89
  assign n26492 = bus_din[2];
  // registerpackage:89
  assign n26493 = bus_din[3];
  // registerpackage:89
  assign n26494 = bus_din[4];
  // registerpackage:89
  assign n26495 = bus_din[5];
  // registerpackage:89
  assign n26496 = bus_din[6];
  // registerpackage:89
  assign n26497 = bus_din[7];
  // registerpackage:87
  assign n26500 = n26489 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n26501 = {n26497, n26496, n26495, n26494, n26493, n26492, n26491, n26490};
  // registerpackage:87
  assign n26502 = n26489 ? n26501 : dout_buffer;
  // registerpackage:81
  assign n26504 = bus_rst ? 1'b0 : n26500;
  // registerpackage:81
  assign n26507 = bus_rst ? 8'b00000000 : n26502;
  // registerpackage:102
  assign n26511 = din[0];
  // registerpackage:102
  assign n26512 = bus_adr == adri;
  // registerpackage:102
  assign n26513 = n26512 ? n26511 : 1'b0;
  // registerpackage:102
  assign n26515 = din[1];
  // registerpackage:102
  assign n26516 = bus_adr == adri;
  // registerpackage:102
  assign n26517 = n26516 ? n26515 : 1'b0;
  // registerpackage:102
  assign n26519 = din[2];
  // registerpackage:102
  assign n26520 = bus_adr == adri;
  // registerpackage:102
  assign n26521 = n26520 ? n26519 : 1'b0;
  // registerpackage:102
  assign n26523 = din[3];
  // registerpackage:102
  assign n26524 = bus_adr == adri;
  // registerpackage:102
  assign n26525 = n26524 ? n26523 : 1'b0;
  // registerpackage:102
  assign n26527 = din[4];
  // registerpackage:102
  assign n26528 = bus_adr == adri;
  // registerpackage:102
  assign n26529 = n26528 ? n26527 : 1'b0;
  // registerpackage:102
  assign n26531 = din[5];
  // registerpackage:102
  assign n26532 = bus_adr == adri;
  // registerpackage:102
  assign n26533 = n26532 ? n26531 : 1'b0;
  // registerpackage:102
  assign n26535 = din[6];
  // registerpackage:102
  assign n26536 = bus_adr == adri;
  // registerpackage:102
  assign n26537 = n26536 ? n26535 : 1'b0;
  // registerpackage:102
  assign n26539 = din[7];
  // registerpackage:102
  assign n26540 = bus_adr == adri;
  // registerpackage:102
  assign n26541 = n26540 ? n26539 : 1'b0;
  // registerpackage:58
  assign n26543 = {n26541, n26537, n26533, n26529, n26525, n26521, n26517, n26513};
  // registerpackage:77
  always @(posedge clk)
    n26544 <= n26504;
  initial
    n26544 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n26545 <= n26507;
  initial
    n26545 = 8'b00000000;
endmodule

module lynx_ereg_0_101ef7c5aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n26420;
  wire n26421;
  wire n26422;
  wire n26423;
  wire n26424;
  wire n26425;
  wire n26426;
  wire n26427;
  wire n26428;
  wire n26429;
  wire n26432;
  wire [7:0] n26433;
  wire [7:0] n26434;
  wire n26436;
  wire [7:0] n26439;
  wire n26443;
  wire n26444;
  wire n26445;
  wire n26447;
  wire n26448;
  wire n26449;
  wire n26451;
  wire n26452;
  wire n26453;
  wire n26455;
  wire n26456;
  wire n26457;
  wire n26459;
  wire n26460;
  wire n26461;
  wire n26463;
  wire n26464;
  wire n26465;
  wire n26467;
  wire n26468;
  wire n26469;
  wire n26471;
  wire n26472;
  wire n26473;
  wire [7:0] n26475;
  reg n26476;
  reg [7:0] n26477;
  assign bus_dout = n26475; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n26476; //(module output)
  // registerpackage:67
  assign dout_buffer = n26477;
  // registerpackage:69
  assign adri = 9'b100010001;
  // registerpackage:87
  assign n26420 = bus_adr == adri;
  // registerpackage:87
  assign n26421 = bus_wren & n26420;
  // registerpackage:89
  assign n26422 = bus_din[0];
  // registerpackage:89
  assign n26423 = bus_din[1];
  // registerpackage:89
  assign n26424 = bus_din[2];
  // registerpackage:89
  assign n26425 = bus_din[3];
  // registerpackage:89
  assign n26426 = bus_din[4];
  // registerpackage:89
  assign n26427 = bus_din[5];
  // registerpackage:89
  assign n26428 = bus_din[6];
  // registerpackage:89
  assign n26429 = bus_din[7];
  // registerpackage:87
  assign n26432 = n26421 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n26433 = {n26429, n26428, n26427, n26426, n26425, n26424, n26423, n26422};
  // registerpackage:87
  assign n26434 = n26421 ? n26433 : dout_buffer;
  // registerpackage:81
  assign n26436 = bus_rst ? 1'b0 : n26432;
  // registerpackage:81
  assign n26439 = bus_rst ? 8'b00000000 : n26434;
  // registerpackage:102
  assign n26443 = din[0];
  // registerpackage:102
  assign n26444 = bus_adr == adri;
  // registerpackage:102
  assign n26445 = n26444 ? n26443 : 1'b0;
  // registerpackage:102
  assign n26447 = din[1];
  // registerpackage:102
  assign n26448 = bus_adr == adri;
  // registerpackage:102
  assign n26449 = n26448 ? n26447 : 1'b0;
  // registerpackage:102
  assign n26451 = din[2];
  // registerpackage:102
  assign n26452 = bus_adr == adri;
  // registerpackage:102
  assign n26453 = n26452 ? n26451 : 1'b0;
  // registerpackage:102
  assign n26455 = din[3];
  // registerpackage:102
  assign n26456 = bus_adr == adri;
  // registerpackage:102
  assign n26457 = n26456 ? n26455 : 1'b0;
  // registerpackage:102
  assign n26459 = din[4];
  // registerpackage:102
  assign n26460 = bus_adr == adri;
  // registerpackage:102
  assign n26461 = n26460 ? n26459 : 1'b0;
  // registerpackage:102
  assign n26463 = din[5];
  // registerpackage:102
  assign n26464 = bus_adr == adri;
  // registerpackage:102
  assign n26465 = n26464 ? n26463 : 1'b0;
  // registerpackage:102
  assign n26467 = din[6];
  // registerpackage:102
  assign n26468 = bus_adr == adri;
  // registerpackage:102
  assign n26469 = n26468 ? n26467 : 1'b0;
  // registerpackage:102
  assign n26471 = din[7];
  // registerpackage:102
  assign n26472 = bus_adr == adri;
  // registerpackage:102
  assign n26473 = n26472 ? n26471 : 1'b0;
  // registerpackage:58
  assign n26475 = {n26473, n26469, n26465, n26461, n26457, n26453, n26449, n26445};
  // registerpackage:77
  always @(posedge clk)
    n26476 <= n26436;
  initial
    n26476 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n26477 <= n26439;
  initial
    n26477 = 8'b00000000;
endmodule

module lynx_ereg_0_a9f7b22d5e
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n26352;
  wire n26353;
  wire n26354;
  wire n26355;
  wire n26356;
  wire n26357;
  wire n26358;
  wire n26359;
  wire n26360;
  wire n26361;
  wire n26364;
  wire [7:0] n26365;
  wire [7:0] n26366;
  wire n26368;
  wire [7:0] n26371;
  wire n26375;
  wire n26376;
  wire n26377;
  wire n26379;
  wire n26380;
  wire n26381;
  wire n26383;
  wire n26384;
  wire n26385;
  wire n26387;
  wire n26388;
  wire n26389;
  wire n26391;
  wire n26392;
  wire n26393;
  wire n26395;
  wire n26396;
  wire n26397;
  wire n26399;
  wire n26400;
  wire n26401;
  wire n26403;
  wire n26404;
  wire n26405;
  wire [7:0] n26407;
  reg n26408;
  reg [7:0] n26409;
  assign bus_dout = n26407; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n26408; //(module output)
  // registerpackage:67
  assign dout_buffer = n26409;
  // registerpackage:69
  assign adri = 9'b100010000;
  // registerpackage:87
  assign n26352 = bus_adr == adri;
  // registerpackage:87
  assign n26353 = bus_wren & n26352;
  // registerpackage:89
  assign n26354 = bus_din[0];
  // registerpackage:89
  assign n26355 = bus_din[1];
  // registerpackage:89
  assign n26356 = bus_din[2];
  // registerpackage:89
  assign n26357 = bus_din[3];
  // registerpackage:89
  assign n26358 = bus_din[4];
  // registerpackage:89
  assign n26359 = bus_din[5];
  // registerpackage:89
  assign n26360 = bus_din[6];
  // registerpackage:89
  assign n26361 = bus_din[7];
  // registerpackage:87
  assign n26364 = n26353 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n26365 = {n26361, n26360, n26359, n26358, n26357, n26356, n26355, n26354};
  // registerpackage:87
  assign n26366 = n26353 ? n26365 : dout_buffer;
  // registerpackage:81
  assign n26368 = bus_rst ? 1'b0 : n26364;
  // registerpackage:81
  assign n26371 = bus_rst ? 8'b00000000 : n26366;
  // registerpackage:102
  assign n26375 = din[0];
  // registerpackage:102
  assign n26376 = bus_adr == adri;
  // registerpackage:102
  assign n26377 = n26376 ? n26375 : 1'b0;
  // registerpackage:102
  assign n26379 = din[1];
  // registerpackage:102
  assign n26380 = bus_adr == adri;
  // registerpackage:102
  assign n26381 = n26380 ? n26379 : 1'b0;
  // registerpackage:102
  assign n26383 = din[2];
  // registerpackage:102
  assign n26384 = bus_adr == adri;
  // registerpackage:102
  assign n26385 = n26384 ? n26383 : 1'b0;
  // registerpackage:102
  assign n26387 = din[3];
  // registerpackage:102
  assign n26388 = bus_adr == adri;
  // registerpackage:102
  assign n26389 = n26388 ? n26387 : 1'b0;
  // registerpackage:102
  assign n26391 = din[4];
  // registerpackage:102
  assign n26392 = bus_adr == adri;
  // registerpackage:102
  assign n26393 = n26392 ? n26391 : 1'b0;
  // registerpackage:102
  assign n26395 = din[5];
  // registerpackage:102
  assign n26396 = bus_adr == adri;
  // registerpackage:102
  assign n26397 = n26396 ? n26395 : 1'b0;
  // registerpackage:102
  assign n26399 = din[6];
  // registerpackage:102
  assign n26400 = bus_adr == adri;
  // registerpackage:102
  assign n26401 = n26400 ? n26399 : 1'b0;
  // registerpackage:102
  assign n26403 = din[7];
  // registerpackage:102
  assign n26404 = bus_adr == adri;
  // registerpackage:102
  assign n26405 = n26404 ? n26403 : 1'b0;
  // registerpackage:58
  assign n26407 = {n26405, n26401, n26397, n26393, n26389, n26385, n26381, n26377};
  // registerpackage:77
  always @(posedge clk)
    n26408 <= n26368;
  initial
    n26408 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n26409 <= n26371;
  initial
    n26409 = 8'b00000000;
endmodule

module lynx_ereg_0_ea77e0dec1
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n26094;
  wire n26095;
  wire n26096;
  wire n26097;
  wire n26098;
  wire n26099;
  wire n26100;
  wire n26101;
  wire n26102;
  wire n26103;
  wire n26106;
  wire [7:0] n26107;
  wire [7:0] n26108;
  wire n26110;
  wire [7:0] n26113;
  wire n26117;
  wire n26118;
  wire n26119;
  wire n26121;
  wire n26122;
  wire n26123;
  wire n26125;
  wire n26126;
  wire n26127;
  wire n26129;
  wire n26130;
  wire n26131;
  wire n26133;
  wire n26134;
  wire n26135;
  wire n26137;
  wire n26138;
  wire n26139;
  wire n26141;
  wire n26142;
  wire n26143;
  wire n26145;
  wire n26146;
  wire n26147;
  wire [7:0] n26149;
  reg n26150;
  reg [7:0] n26151;
  assign bus_dout = n26149; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n26150; //(module output)
  // registerpackage:67
  assign dout_buffer = n26151;
  // registerpackage:69
  assign adri = 9'b100001111;
  // registerpackage:87
  assign n26094 = bus_adr == adri;
  // registerpackage:87
  assign n26095 = bus_wren & n26094;
  // registerpackage:89
  assign n26096 = bus_din[0];
  // registerpackage:89
  assign n26097 = bus_din[1];
  // registerpackage:89
  assign n26098 = bus_din[2];
  // registerpackage:89
  assign n26099 = bus_din[3];
  // registerpackage:89
  assign n26100 = bus_din[4];
  // registerpackage:89
  assign n26101 = bus_din[5];
  // registerpackage:89
  assign n26102 = bus_din[6];
  // registerpackage:89
  assign n26103 = bus_din[7];
  // registerpackage:87
  assign n26106 = n26095 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n26107 = {n26103, n26102, n26101, n26100, n26099, n26098, n26097, n26096};
  // registerpackage:87
  assign n26108 = n26095 ? n26107 : dout_buffer;
  // registerpackage:81
  assign n26110 = bus_rst ? 1'b0 : n26106;
  // registerpackage:81
  assign n26113 = bus_rst ? 8'b00000000 : n26108;
  // registerpackage:102
  assign n26117 = din[0];
  // registerpackage:102
  assign n26118 = bus_adr == adri;
  // registerpackage:102
  assign n26119 = n26118 ? n26117 : 1'b0;
  // registerpackage:102
  assign n26121 = din[1];
  // registerpackage:102
  assign n26122 = bus_adr == adri;
  // registerpackage:102
  assign n26123 = n26122 ? n26121 : 1'b0;
  // registerpackage:102
  assign n26125 = din[2];
  // registerpackage:102
  assign n26126 = bus_adr == adri;
  // registerpackage:102
  assign n26127 = n26126 ? n26125 : 1'b0;
  // registerpackage:102
  assign n26129 = din[3];
  // registerpackage:102
  assign n26130 = bus_adr == adri;
  // registerpackage:102
  assign n26131 = n26130 ? n26129 : 1'b0;
  // registerpackage:102
  assign n26133 = din[4];
  // registerpackage:102
  assign n26134 = bus_adr == adri;
  // registerpackage:102
  assign n26135 = n26134 ? n26133 : 1'b0;
  // registerpackage:102
  assign n26137 = din[5];
  // registerpackage:102
  assign n26138 = bus_adr == adri;
  // registerpackage:102
  assign n26139 = n26138 ? n26137 : 1'b0;
  // registerpackage:102
  assign n26141 = din[6];
  // registerpackage:102
  assign n26142 = bus_adr == adri;
  // registerpackage:102
  assign n26143 = n26142 ? n26141 : 1'b0;
  // registerpackage:102
  assign n26145 = din[7];
  // registerpackage:102
  assign n26146 = bus_adr == adri;
  // registerpackage:102
  assign n26147 = n26146 ? n26145 : 1'b0;
  // registerpackage:58
  assign n26149 = {n26147, n26143, n26139, n26135, n26131, n26127, n26123, n26119};
  // registerpackage:77
  always @(posedge clk)
    n26150 <= n26110;
  initial
    n26150 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n26151 <= n26113;
  initial
    n26151 = 8'b00000000;
endmodule

module lynx_ereg_0_4eb48676c6
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n26026;
  wire n26027;
  wire n26028;
  wire n26029;
  wire n26030;
  wire n26031;
  wire n26032;
  wire n26033;
  wire n26034;
  wire n26035;
  wire n26038;
  wire [7:0] n26039;
  wire [7:0] n26040;
  wire n26042;
  wire [7:0] n26045;
  wire n26049;
  wire n26050;
  wire n26051;
  wire n26053;
  wire n26054;
  wire n26055;
  wire n26057;
  wire n26058;
  wire n26059;
  wire n26061;
  wire n26062;
  wire n26063;
  wire n26065;
  wire n26066;
  wire n26067;
  wire n26069;
  wire n26070;
  wire n26071;
  wire n26073;
  wire n26074;
  wire n26075;
  wire n26077;
  wire n26078;
  wire n26079;
  wire [7:0] n26081;
  reg n26082;
  reg [7:0] n26083;
  assign bus_dout = n26081; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n26082; //(module output)
  // registerpackage:67
  assign dout_buffer = n26083;
  // registerpackage:69
  assign adri = 9'b100001110;
  // registerpackage:87
  assign n26026 = bus_adr == adri;
  // registerpackage:87
  assign n26027 = bus_wren & n26026;
  // registerpackage:89
  assign n26028 = bus_din[0];
  // registerpackage:89
  assign n26029 = bus_din[1];
  // registerpackage:89
  assign n26030 = bus_din[2];
  // registerpackage:89
  assign n26031 = bus_din[3];
  // registerpackage:89
  assign n26032 = bus_din[4];
  // registerpackage:89
  assign n26033 = bus_din[5];
  // registerpackage:89
  assign n26034 = bus_din[6];
  // registerpackage:89
  assign n26035 = bus_din[7];
  // registerpackage:87
  assign n26038 = n26027 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n26039 = {n26035, n26034, n26033, n26032, n26031, n26030, n26029, n26028};
  // registerpackage:87
  assign n26040 = n26027 ? n26039 : dout_buffer;
  // registerpackage:81
  assign n26042 = bus_rst ? 1'b0 : n26038;
  // registerpackage:81
  assign n26045 = bus_rst ? 8'b00000000 : n26040;
  // registerpackage:102
  assign n26049 = din[0];
  // registerpackage:102
  assign n26050 = bus_adr == adri;
  // registerpackage:102
  assign n26051 = n26050 ? n26049 : 1'b0;
  // registerpackage:102
  assign n26053 = din[1];
  // registerpackage:102
  assign n26054 = bus_adr == adri;
  // registerpackage:102
  assign n26055 = n26054 ? n26053 : 1'b0;
  // registerpackage:102
  assign n26057 = din[2];
  // registerpackage:102
  assign n26058 = bus_adr == adri;
  // registerpackage:102
  assign n26059 = n26058 ? n26057 : 1'b0;
  // registerpackage:102
  assign n26061 = din[3];
  // registerpackage:102
  assign n26062 = bus_adr == adri;
  // registerpackage:102
  assign n26063 = n26062 ? n26061 : 1'b0;
  // registerpackage:102
  assign n26065 = din[4];
  // registerpackage:102
  assign n26066 = bus_adr == adri;
  // registerpackage:102
  assign n26067 = n26066 ? n26065 : 1'b0;
  // registerpackage:102
  assign n26069 = din[5];
  // registerpackage:102
  assign n26070 = bus_adr == adri;
  // registerpackage:102
  assign n26071 = n26070 ? n26069 : 1'b0;
  // registerpackage:102
  assign n26073 = din[6];
  // registerpackage:102
  assign n26074 = bus_adr == adri;
  // registerpackage:102
  assign n26075 = n26074 ? n26073 : 1'b0;
  // registerpackage:102
  assign n26077 = din[7];
  // registerpackage:102
  assign n26078 = bus_adr == adri;
  // registerpackage:102
  assign n26079 = n26078 ? n26077 : 1'b0;
  // registerpackage:58
  assign n26081 = {n26079, n26075, n26071, n26067, n26063, n26059, n26055, n26051};
  // registerpackage:77
  always @(posedge clk)
    n26082 <= n26042;
  initial
    n26082 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n26083 <= n26045;
  initial
    n26083 = 8'b00000000;
endmodule

module lynx_ereg_0_7a34f2d251
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n25958;
  wire n25959;
  wire n25960;
  wire n25961;
  wire n25962;
  wire n25963;
  wire n25964;
  wire n25965;
  wire n25966;
  wire n25967;
  wire n25970;
  wire [7:0] n25971;
  wire [7:0] n25972;
  wire n25974;
  wire [7:0] n25977;
  wire n25981;
  wire n25982;
  wire n25983;
  wire n25985;
  wire n25986;
  wire n25987;
  wire n25989;
  wire n25990;
  wire n25991;
  wire n25993;
  wire n25994;
  wire n25995;
  wire n25997;
  wire n25998;
  wire n25999;
  wire n26001;
  wire n26002;
  wire n26003;
  wire n26005;
  wire n26006;
  wire n26007;
  wire n26009;
  wire n26010;
  wire n26011;
  wire [7:0] n26013;
  reg n26014;
  reg [7:0] n26015;
  assign bus_dout = n26013; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n26014; //(module output)
  // registerpackage:67
  assign dout_buffer = n26015;
  // registerpackage:69
  assign adri = 9'b100001101;
  // registerpackage:87
  assign n25958 = bus_adr == adri;
  // registerpackage:87
  assign n25959 = bus_wren & n25958;
  // registerpackage:89
  assign n25960 = bus_din[0];
  // registerpackage:89
  assign n25961 = bus_din[1];
  // registerpackage:89
  assign n25962 = bus_din[2];
  // registerpackage:89
  assign n25963 = bus_din[3];
  // registerpackage:89
  assign n25964 = bus_din[4];
  // registerpackage:89
  assign n25965 = bus_din[5];
  // registerpackage:89
  assign n25966 = bus_din[6];
  // registerpackage:89
  assign n25967 = bus_din[7];
  // registerpackage:87
  assign n25970 = n25959 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n25971 = {n25967, n25966, n25965, n25964, n25963, n25962, n25961, n25960};
  // registerpackage:87
  assign n25972 = n25959 ? n25971 : dout_buffer;
  // registerpackage:81
  assign n25974 = bus_rst ? 1'b0 : n25970;
  // registerpackage:81
  assign n25977 = bus_rst ? 8'b00000000 : n25972;
  // registerpackage:102
  assign n25981 = din[0];
  // registerpackage:102
  assign n25982 = bus_adr == adri;
  // registerpackage:102
  assign n25983 = n25982 ? n25981 : 1'b0;
  // registerpackage:102
  assign n25985 = din[1];
  // registerpackage:102
  assign n25986 = bus_adr == adri;
  // registerpackage:102
  assign n25987 = n25986 ? n25985 : 1'b0;
  // registerpackage:102
  assign n25989 = din[2];
  // registerpackage:102
  assign n25990 = bus_adr == adri;
  // registerpackage:102
  assign n25991 = n25990 ? n25989 : 1'b0;
  // registerpackage:102
  assign n25993 = din[3];
  // registerpackage:102
  assign n25994 = bus_adr == adri;
  // registerpackage:102
  assign n25995 = n25994 ? n25993 : 1'b0;
  // registerpackage:102
  assign n25997 = din[4];
  // registerpackage:102
  assign n25998 = bus_adr == adri;
  // registerpackage:102
  assign n25999 = n25998 ? n25997 : 1'b0;
  // registerpackage:102
  assign n26001 = din[5];
  // registerpackage:102
  assign n26002 = bus_adr == adri;
  // registerpackage:102
  assign n26003 = n26002 ? n26001 : 1'b0;
  // registerpackage:102
  assign n26005 = din[6];
  // registerpackage:102
  assign n26006 = bus_adr == adri;
  // registerpackage:102
  assign n26007 = n26006 ? n26005 : 1'b0;
  // registerpackage:102
  assign n26009 = din[7];
  // registerpackage:102
  assign n26010 = bus_adr == adri;
  // registerpackage:102
  assign n26011 = n26010 ? n26009 : 1'b0;
  // registerpackage:58
  assign n26013 = {n26011, n26007, n26003, n25999, n25995, n25991, n25987, n25983};
  // registerpackage:77
  always @(posedge clk)
    n26014 <= n25974;
  initial
    n26014 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n26015 <= n25977;
  initial
    n26015 = 8'b00000000;
endmodule

module lynx_ereg_0_a64e8f2b79
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n25890;
  wire n25891;
  wire n25892;
  wire n25893;
  wire n25894;
  wire n25895;
  wire n25896;
  wire n25897;
  wire n25898;
  wire n25899;
  wire n25902;
  wire [7:0] n25903;
  wire [7:0] n25904;
  wire n25906;
  wire [7:0] n25909;
  wire n25913;
  wire n25914;
  wire n25915;
  wire n25917;
  wire n25918;
  wire n25919;
  wire n25921;
  wire n25922;
  wire n25923;
  wire n25925;
  wire n25926;
  wire n25927;
  wire n25929;
  wire n25930;
  wire n25931;
  wire n25933;
  wire n25934;
  wire n25935;
  wire n25937;
  wire n25938;
  wire n25939;
  wire n25941;
  wire n25942;
  wire n25943;
  wire [7:0] n25945;
  reg n25946;
  reg [7:0] n25947;
  assign bus_dout = n25945; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n25946; //(module output)
  // registerpackage:67
  assign dout_buffer = n25947;
  // registerpackage:69
  assign adri = 9'b100001100;
  // registerpackage:87
  assign n25890 = bus_adr == adri;
  // registerpackage:87
  assign n25891 = bus_wren & n25890;
  // registerpackage:89
  assign n25892 = bus_din[0];
  // registerpackage:89
  assign n25893 = bus_din[1];
  // registerpackage:89
  assign n25894 = bus_din[2];
  // registerpackage:89
  assign n25895 = bus_din[3];
  // registerpackage:89
  assign n25896 = bus_din[4];
  // registerpackage:89
  assign n25897 = bus_din[5];
  // registerpackage:89
  assign n25898 = bus_din[6];
  // registerpackage:89
  assign n25899 = bus_din[7];
  // registerpackage:87
  assign n25902 = n25891 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n25903 = {n25899, n25898, n25897, n25896, n25895, n25894, n25893, n25892};
  // registerpackage:87
  assign n25904 = n25891 ? n25903 : dout_buffer;
  // registerpackage:81
  assign n25906 = bus_rst ? 1'b0 : n25902;
  // registerpackage:81
  assign n25909 = bus_rst ? 8'b00000000 : n25904;
  // registerpackage:102
  assign n25913 = din[0];
  // registerpackage:102
  assign n25914 = bus_adr == adri;
  // registerpackage:102
  assign n25915 = n25914 ? n25913 : 1'b0;
  // registerpackage:102
  assign n25917 = din[1];
  // registerpackage:102
  assign n25918 = bus_adr == adri;
  // registerpackage:102
  assign n25919 = n25918 ? n25917 : 1'b0;
  // registerpackage:102
  assign n25921 = din[2];
  // registerpackage:102
  assign n25922 = bus_adr == adri;
  // registerpackage:102
  assign n25923 = n25922 ? n25921 : 1'b0;
  // registerpackage:102
  assign n25925 = din[3];
  // registerpackage:102
  assign n25926 = bus_adr == adri;
  // registerpackage:102
  assign n25927 = n25926 ? n25925 : 1'b0;
  // registerpackage:102
  assign n25929 = din[4];
  // registerpackage:102
  assign n25930 = bus_adr == adri;
  // registerpackage:102
  assign n25931 = n25930 ? n25929 : 1'b0;
  // registerpackage:102
  assign n25933 = din[5];
  // registerpackage:102
  assign n25934 = bus_adr == adri;
  // registerpackage:102
  assign n25935 = n25934 ? n25933 : 1'b0;
  // registerpackage:102
  assign n25937 = din[6];
  // registerpackage:102
  assign n25938 = bus_adr == adri;
  // registerpackage:102
  assign n25939 = n25938 ? n25937 : 1'b0;
  // registerpackage:102
  assign n25941 = din[7];
  // registerpackage:102
  assign n25942 = bus_adr == adri;
  // registerpackage:102
  assign n25943 = n25942 ? n25941 : 1'b0;
  // registerpackage:58
  assign n25945 = {n25943, n25939, n25935, n25931, n25927, n25923, n25919, n25915};
  // registerpackage:77
  always @(posedge clk)
    n25946 <= n25906;
  initial
    n25946 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n25947 <= n25909;
  initial
    n25947 = 8'b00000000;
endmodule

module lynx_ereg_0_aca9222e72
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n25632;
  wire n25633;
  wire n25634;
  wire n25635;
  wire n25636;
  wire n25637;
  wire n25638;
  wire n25639;
  wire n25640;
  wire n25641;
  wire n25644;
  wire [7:0] n25645;
  wire [7:0] n25646;
  wire n25648;
  wire [7:0] n25651;
  wire n25655;
  wire n25656;
  wire n25657;
  wire n25659;
  wire n25660;
  wire n25661;
  wire n25663;
  wire n25664;
  wire n25665;
  wire n25667;
  wire n25668;
  wire n25669;
  wire n25671;
  wire n25672;
  wire n25673;
  wire n25675;
  wire n25676;
  wire n25677;
  wire n25679;
  wire n25680;
  wire n25681;
  wire n25683;
  wire n25684;
  wire n25685;
  wire [7:0] n25687;
  reg n25688;
  reg [7:0] n25689;
  assign bus_dout = n25687; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n25688; //(module output)
  // registerpackage:67
  assign dout_buffer = n25689;
  // registerpackage:69
  assign adri = 9'b100001011;
  // registerpackage:87
  assign n25632 = bus_adr == adri;
  // registerpackage:87
  assign n25633 = bus_wren & n25632;
  // registerpackage:89
  assign n25634 = bus_din[0];
  // registerpackage:89
  assign n25635 = bus_din[1];
  // registerpackage:89
  assign n25636 = bus_din[2];
  // registerpackage:89
  assign n25637 = bus_din[3];
  // registerpackage:89
  assign n25638 = bus_din[4];
  // registerpackage:89
  assign n25639 = bus_din[5];
  // registerpackage:89
  assign n25640 = bus_din[6];
  // registerpackage:89
  assign n25641 = bus_din[7];
  // registerpackage:87
  assign n25644 = n25633 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n25645 = {n25641, n25640, n25639, n25638, n25637, n25636, n25635, n25634};
  // registerpackage:87
  assign n25646 = n25633 ? n25645 : dout_buffer;
  // registerpackage:81
  assign n25648 = bus_rst ? 1'b0 : n25644;
  // registerpackage:81
  assign n25651 = bus_rst ? 8'b00000000 : n25646;
  // registerpackage:102
  assign n25655 = din[0];
  // registerpackage:102
  assign n25656 = bus_adr == adri;
  // registerpackage:102
  assign n25657 = n25656 ? n25655 : 1'b0;
  // registerpackage:102
  assign n25659 = din[1];
  // registerpackage:102
  assign n25660 = bus_adr == adri;
  // registerpackage:102
  assign n25661 = n25660 ? n25659 : 1'b0;
  // registerpackage:102
  assign n25663 = din[2];
  // registerpackage:102
  assign n25664 = bus_adr == adri;
  // registerpackage:102
  assign n25665 = n25664 ? n25663 : 1'b0;
  // registerpackage:102
  assign n25667 = din[3];
  // registerpackage:102
  assign n25668 = bus_adr == adri;
  // registerpackage:102
  assign n25669 = n25668 ? n25667 : 1'b0;
  // registerpackage:102
  assign n25671 = din[4];
  // registerpackage:102
  assign n25672 = bus_adr == adri;
  // registerpackage:102
  assign n25673 = n25672 ? n25671 : 1'b0;
  // registerpackage:102
  assign n25675 = din[5];
  // registerpackage:102
  assign n25676 = bus_adr == adri;
  // registerpackage:102
  assign n25677 = n25676 ? n25675 : 1'b0;
  // registerpackage:102
  assign n25679 = din[6];
  // registerpackage:102
  assign n25680 = bus_adr == adri;
  // registerpackage:102
  assign n25681 = n25680 ? n25679 : 1'b0;
  // registerpackage:102
  assign n25683 = din[7];
  // registerpackage:102
  assign n25684 = bus_adr == adri;
  // registerpackage:102
  assign n25685 = n25684 ? n25683 : 1'b0;
  // registerpackage:58
  assign n25687 = {n25685, n25681, n25677, n25673, n25669, n25665, n25661, n25657};
  // registerpackage:77
  always @(posedge clk)
    n25688 <= n25648;
  initial
    n25688 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n25689 <= n25651;
  initial
    n25689 = 8'b00000000;
endmodule

module lynx_ereg_0_99fcd40e0d
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n25564;
  wire n25565;
  wire n25566;
  wire n25567;
  wire n25568;
  wire n25569;
  wire n25570;
  wire n25571;
  wire n25572;
  wire n25573;
  wire n25576;
  wire [7:0] n25577;
  wire [7:0] n25578;
  wire n25580;
  wire [7:0] n25583;
  wire n25587;
  wire n25588;
  wire n25589;
  wire n25591;
  wire n25592;
  wire n25593;
  wire n25595;
  wire n25596;
  wire n25597;
  wire n25599;
  wire n25600;
  wire n25601;
  wire n25603;
  wire n25604;
  wire n25605;
  wire n25607;
  wire n25608;
  wire n25609;
  wire n25611;
  wire n25612;
  wire n25613;
  wire n25615;
  wire n25616;
  wire n25617;
  wire [7:0] n25619;
  reg n25620;
  reg [7:0] n25621;
  assign bus_dout = n25619; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n25620; //(module output)
  // registerpackage:67
  assign dout_buffer = n25621;
  // registerpackage:69
  assign adri = 9'b100001010;
  // registerpackage:87
  assign n25564 = bus_adr == adri;
  // registerpackage:87
  assign n25565 = bus_wren & n25564;
  // registerpackage:89
  assign n25566 = bus_din[0];
  // registerpackage:89
  assign n25567 = bus_din[1];
  // registerpackage:89
  assign n25568 = bus_din[2];
  // registerpackage:89
  assign n25569 = bus_din[3];
  // registerpackage:89
  assign n25570 = bus_din[4];
  // registerpackage:89
  assign n25571 = bus_din[5];
  // registerpackage:89
  assign n25572 = bus_din[6];
  // registerpackage:89
  assign n25573 = bus_din[7];
  // registerpackage:87
  assign n25576 = n25565 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n25577 = {n25573, n25572, n25571, n25570, n25569, n25568, n25567, n25566};
  // registerpackage:87
  assign n25578 = n25565 ? n25577 : dout_buffer;
  // registerpackage:81
  assign n25580 = bus_rst ? 1'b0 : n25576;
  // registerpackage:81
  assign n25583 = bus_rst ? 8'b00000000 : n25578;
  // registerpackage:102
  assign n25587 = din[0];
  // registerpackage:102
  assign n25588 = bus_adr == adri;
  // registerpackage:102
  assign n25589 = n25588 ? n25587 : 1'b0;
  // registerpackage:102
  assign n25591 = din[1];
  // registerpackage:102
  assign n25592 = bus_adr == adri;
  // registerpackage:102
  assign n25593 = n25592 ? n25591 : 1'b0;
  // registerpackage:102
  assign n25595 = din[2];
  // registerpackage:102
  assign n25596 = bus_adr == adri;
  // registerpackage:102
  assign n25597 = n25596 ? n25595 : 1'b0;
  // registerpackage:102
  assign n25599 = din[3];
  // registerpackage:102
  assign n25600 = bus_adr == adri;
  // registerpackage:102
  assign n25601 = n25600 ? n25599 : 1'b0;
  // registerpackage:102
  assign n25603 = din[4];
  // registerpackage:102
  assign n25604 = bus_adr == adri;
  // registerpackage:102
  assign n25605 = n25604 ? n25603 : 1'b0;
  // registerpackage:102
  assign n25607 = din[5];
  // registerpackage:102
  assign n25608 = bus_adr == adri;
  // registerpackage:102
  assign n25609 = n25608 ? n25607 : 1'b0;
  // registerpackage:102
  assign n25611 = din[6];
  // registerpackage:102
  assign n25612 = bus_adr == adri;
  // registerpackage:102
  assign n25613 = n25612 ? n25611 : 1'b0;
  // registerpackage:102
  assign n25615 = din[7];
  // registerpackage:102
  assign n25616 = bus_adr == adri;
  // registerpackage:102
  assign n25617 = n25616 ? n25615 : 1'b0;
  // registerpackage:58
  assign n25619 = {n25617, n25613, n25609, n25605, n25601, n25597, n25593, n25589};
  // registerpackage:77
  always @(posedge clk)
    n25620 <= n25580;
  initial
    n25620 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n25621 <= n25583;
  initial
    n25621 = 8'b00000000;
endmodule

module lynx_ereg_0_72abddb71c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n25496;
  wire n25497;
  wire n25498;
  wire n25499;
  wire n25500;
  wire n25501;
  wire n25502;
  wire n25503;
  wire n25504;
  wire n25505;
  wire n25508;
  wire [7:0] n25509;
  wire [7:0] n25510;
  wire n25512;
  wire [7:0] n25515;
  wire n25519;
  wire n25520;
  wire n25521;
  wire n25523;
  wire n25524;
  wire n25525;
  wire n25527;
  wire n25528;
  wire n25529;
  wire n25531;
  wire n25532;
  wire n25533;
  wire n25535;
  wire n25536;
  wire n25537;
  wire n25539;
  wire n25540;
  wire n25541;
  wire n25543;
  wire n25544;
  wire n25545;
  wire n25547;
  wire n25548;
  wire n25549;
  wire [7:0] n25551;
  reg n25552;
  reg [7:0] n25553;
  assign bus_dout = n25551; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n25552; //(module output)
  // registerpackage:67
  assign dout_buffer = n25553;
  // registerpackage:69
  assign adri = 9'b100001001;
  // registerpackage:87
  assign n25496 = bus_adr == adri;
  // registerpackage:87
  assign n25497 = bus_wren & n25496;
  // registerpackage:89
  assign n25498 = bus_din[0];
  // registerpackage:89
  assign n25499 = bus_din[1];
  // registerpackage:89
  assign n25500 = bus_din[2];
  // registerpackage:89
  assign n25501 = bus_din[3];
  // registerpackage:89
  assign n25502 = bus_din[4];
  // registerpackage:89
  assign n25503 = bus_din[5];
  // registerpackage:89
  assign n25504 = bus_din[6];
  // registerpackage:89
  assign n25505 = bus_din[7];
  // registerpackage:87
  assign n25508 = n25497 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n25509 = {n25505, n25504, n25503, n25502, n25501, n25500, n25499, n25498};
  // registerpackage:87
  assign n25510 = n25497 ? n25509 : dout_buffer;
  // registerpackage:81
  assign n25512 = bus_rst ? 1'b0 : n25508;
  // registerpackage:81
  assign n25515 = bus_rst ? 8'b00000000 : n25510;
  // registerpackage:102
  assign n25519 = din[0];
  // registerpackage:102
  assign n25520 = bus_adr == adri;
  // registerpackage:102
  assign n25521 = n25520 ? n25519 : 1'b0;
  // registerpackage:102
  assign n25523 = din[1];
  // registerpackage:102
  assign n25524 = bus_adr == adri;
  // registerpackage:102
  assign n25525 = n25524 ? n25523 : 1'b0;
  // registerpackage:102
  assign n25527 = din[2];
  // registerpackage:102
  assign n25528 = bus_adr == adri;
  // registerpackage:102
  assign n25529 = n25528 ? n25527 : 1'b0;
  // registerpackage:102
  assign n25531 = din[3];
  // registerpackage:102
  assign n25532 = bus_adr == adri;
  // registerpackage:102
  assign n25533 = n25532 ? n25531 : 1'b0;
  // registerpackage:102
  assign n25535 = din[4];
  // registerpackage:102
  assign n25536 = bus_adr == adri;
  // registerpackage:102
  assign n25537 = n25536 ? n25535 : 1'b0;
  // registerpackage:102
  assign n25539 = din[5];
  // registerpackage:102
  assign n25540 = bus_adr == adri;
  // registerpackage:102
  assign n25541 = n25540 ? n25539 : 1'b0;
  // registerpackage:102
  assign n25543 = din[6];
  // registerpackage:102
  assign n25544 = bus_adr == adri;
  // registerpackage:102
  assign n25545 = n25544 ? n25543 : 1'b0;
  // registerpackage:102
  assign n25547 = din[7];
  // registerpackage:102
  assign n25548 = bus_adr == adri;
  // registerpackage:102
  assign n25549 = n25548 ? n25547 : 1'b0;
  // registerpackage:58
  assign n25551 = {n25549, n25545, n25541, n25537, n25533, n25529, n25525, n25521};
  // registerpackage:77
  always @(posedge clk)
    n25552 <= n25512;
  initial
    n25552 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n25553 <= n25515;
  initial
    n25553 = 8'b00000000;
endmodule

module lynx_ereg_0_32e16d165e
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n25238;
  wire n25239;
  wire n25240;
  wire n25241;
  wire n25242;
  wire n25243;
  wire n25244;
  wire n25245;
  wire n25246;
  wire n25247;
  wire n25250;
  wire [7:0] n25251;
  wire [7:0] n25252;
  wire n25254;
  wire [7:0] n25257;
  wire n25261;
  wire n25262;
  wire n25263;
  wire n25265;
  wire n25266;
  wire n25267;
  wire n25269;
  wire n25270;
  wire n25271;
  wire n25273;
  wire n25274;
  wire n25275;
  wire n25277;
  wire n25278;
  wire n25279;
  wire n25281;
  wire n25282;
  wire n25283;
  wire n25285;
  wire n25286;
  wire n25287;
  wire n25289;
  wire n25290;
  wire n25291;
  wire [7:0] n25293;
  reg n25294;
  reg [7:0] n25295;
  assign bus_dout = n25293; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n25294; //(module output)
  // registerpackage:67
  assign dout_buffer = n25295;
  // registerpackage:69
  assign adri = 9'b100000111;
  // registerpackage:87
  assign n25238 = bus_adr == adri;
  // registerpackage:87
  assign n25239 = bus_wren & n25238;
  // registerpackage:89
  assign n25240 = bus_din[0];
  // registerpackage:89
  assign n25241 = bus_din[1];
  // registerpackage:89
  assign n25242 = bus_din[2];
  // registerpackage:89
  assign n25243 = bus_din[3];
  // registerpackage:89
  assign n25244 = bus_din[4];
  // registerpackage:89
  assign n25245 = bus_din[5];
  // registerpackage:89
  assign n25246 = bus_din[6];
  // registerpackage:89
  assign n25247 = bus_din[7];
  // registerpackage:87
  assign n25250 = n25239 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n25251 = {n25247, n25246, n25245, n25244, n25243, n25242, n25241, n25240};
  // registerpackage:87
  assign n25252 = n25239 ? n25251 : dout_buffer;
  // registerpackage:81
  assign n25254 = bus_rst ? 1'b0 : n25250;
  // registerpackage:81
  assign n25257 = bus_rst ? 8'b00000000 : n25252;
  // registerpackage:102
  assign n25261 = din[0];
  // registerpackage:102
  assign n25262 = bus_adr == adri;
  // registerpackage:102
  assign n25263 = n25262 ? n25261 : 1'b0;
  // registerpackage:102
  assign n25265 = din[1];
  // registerpackage:102
  assign n25266 = bus_adr == adri;
  // registerpackage:102
  assign n25267 = n25266 ? n25265 : 1'b0;
  // registerpackage:102
  assign n25269 = din[2];
  // registerpackage:102
  assign n25270 = bus_adr == adri;
  // registerpackage:102
  assign n25271 = n25270 ? n25269 : 1'b0;
  // registerpackage:102
  assign n25273 = din[3];
  // registerpackage:102
  assign n25274 = bus_adr == adri;
  // registerpackage:102
  assign n25275 = n25274 ? n25273 : 1'b0;
  // registerpackage:102
  assign n25277 = din[4];
  // registerpackage:102
  assign n25278 = bus_adr == adri;
  // registerpackage:102
  assign n25279 = n25278 ? n25277 : 1'b0;
  // registerpackage:102
  assign n25281 = din[5];
  // registerpackage:102
  assign n25282 = bus_adr == adri;
  // registerpackage:102
  assign n25283 = n25282 ? n25281 : 1'b0;
  // registerpackage:102
  assign n25285 = din[6];
  // registerpackage:102
  assign n25286 = bus_adr == adri;
  // registerpackage:102
  assign n25287 = n25286 ? n25285 : 1'b0;
  // registerpackage:102
  assign n25289 = din[7];
  // registerpackage:102
  assign n25290 = bus_adr == adri;
  // registerpackage:102
  assign n25291 = n25290 ? n25289 : 1'b0;
  // registerpackage:58
  assign n25293 = {n25291, n25287, n25283, n25279, n25275, n25271, n25267, n25263};
  // registerpackage:77
  always @(posedge clk)
    n25294 <= n25254;
  initial
    n25294 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n25295 <= n25257;
  initial
    n25295 = 8'b00000000;
endmodule

module lynx_ereg_0_3b1b3c5bf2
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n25170;
  wire n25171;
  wire n25172;
  wire n25173;
  wire n25174;
  wire n25175;
  wire n25176;
  wire n25177;
  wire n25178;
  wire n25179;
  wire n25182;
  wire [7:0] n25183;
  wire [7:0] n25184;
  wire n25186;
  wire [7:0] n25189;
  wire n25193;
  wire n25194;
  wire n25195;
  wire n25197;
  wire n25198;
  wire n25199;
  wire n25201;
  wire n25202;
  wire n25203;
  wire n25205;
  wire n25206;
  wire n25207;
  wire n25209;
  wire n25210;
  wire n25211;
  wire n25213;
  wire n25214;
  wire n25215;
  wire n25217;
  wire n25218;
  wire n25219;
  wire n25221;
  wire n25222;
  wire n25223;
  wire [7:0] n25225;
  reg n25226;
  reg [7:0] n25227;
  assign bus_dout = n25225; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n25226; //(module output)
  // registerpackage:67
  assign dout_buffer = n25227;
  // registerpackage:69
  assign adri = 9'b100000110;
  // registerpackage:87
  assign n25170 = bus_adr == adri;
  // registerpackage:87
  assign n25171 = bus_wren & n25170;
  // registerpackage:89
  assign n25172 = bus_din[0];
  // registerpackage:89
  assign n25173 = bus_din[1];
  // registerpackage:89
  assign n25174 = bus_din[2];
  // registerpackage:89
  assign n25175 = bus_din[3];
  // registerpackage:89
  assign n25176 = bus_din[4];
  // registerpackage:89
  assign n25177 = bus_din[5];
  // registerpackage:89
  assign n25178 = bus_din[6];
  // registerpackage:89
  assign n25179 = bus_din[7];
  // registerpackage:87
  assign n25182 = n25171 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n25183 = {n25179, n25178, n25177, n25176, n25175, n25174, n25173, n25172};
  // registerpackage:87
  assign n25184 = n25171 ? n25183 : dout_buffer;
  // registerpackage:81
  assign n25186 = bus_rst ? 1'b0 : n25182;
  // registerpackage:81
  assign n25189 = bus_rst ? 8'b00000000 : n25184;
  // registerpackage:102
  assign n25193 = din[0];
  // registerpackage:102
  assign n25194 = bus_adr == adri;
  // registerpackage:102
  assign n25195 = n25194 ? n25193 : 1'b0;
  // registerpackage:102
  assign n25197 = din[1];
  // registerpackage:102
  assign n25198 = bus_adr == adri;
  // registerpackage:102
  assign n25199 = n25198 ? n25197 : 1'b0;
  // registerpackage:102
  assign n25201 = din[2];
  // registerpackage:102
  assign n25202 = bus_adr == adri;
  // registerpackage:102
  assign n25203 = n25202 ? n25201 : 1'b0;
  // registerpackage:102
  assign n25205 = din[3];
  // registerpackage:102
  assign n25206 = bus_adr == adri;
  // registerpackage:102
  assign n25207 = n25206 ? n25205 : 1'b0;
  // registerpackage:102
  assign n25209 = din[4];
  // registerpackage:102
  assign n25210 = bus_adr == adri;
  // registerpackage:102
  assign n25211 = n25210 ? n25209 : 1'b0;
  // registerpackage:102
  assign n25213 = din[5];
  // registerpackage:102
  assign n25214 = bus_adr == adri;
  // registerpackage:102
  assign n25215 = n25214 ? n25213 : 1'b0;
  // registerpackage:102
  assign n25217 = din[6];
  // registerpackage:102
  assign n25218 = bus_adr == adri;
  // registerpackage:102
  assign n25219 = n25218 ? n25217 : 1'b0;
  // registerpackage:102
  assign n25221 = din[7];
  // registerpackage:102
  assign n25222 = bus_adr == adri;
  // registerpackage:102
  assign n25223 = n25222 ? n25221 : 1'b0;
  // registerpackage:58
  assign n25225 = {n25223, n25219, n25215, n25211, n25207, n25203, n25199, n25195};
  // registerpackage:77
  always @(posedge clk)
    n25226 <= n25186;
  initial
    n25226 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n25227 <= n25189;
  initial
    n25227 = 8'b00000000;
endmodule

module lynx_ereg_0_51bd0e1c9c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n25102;
  wire n25103;
  wire n25104;
  wire n25105;
  wire n25106;
  wire n25107;
  wire n25108;
  wire n25109;
  wire n25110;
  wire n25111;
  wire n25114;
  wire [7:0] n25115;
  wire [7:0] n25116;
  wire n25118;
  wire [7:0] n25121;
  wire n25125;
  wire n25126;
  wire n25127;
  wire n25129;
  wire n25130;
  wire n25131;
  wire n25133;
  wire n25134;
  wire n25135;
  wire n25137;
  wire n25138;
  wire n25139;
  wire n25141;
  wire n25142;
  wire n25143;
  wire n25145;
  wire n25146;
  wire n25147;
  wire n25149;
  wire n25150;
  wire n25151;
  wire n25153;
  wire n25154;
  wire n25155;
  wire [7:0] n25157;
  reg n25158;
  reg [7:0] n25159;
  assign bus_dout = n25157; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n25158; //(module output)
  // registerpackage:67
  assign dout_buffer = n25159;
  // registerpackage:69
  assign adri = 9'b100000101;
  // registerpackage:87
  assign n25102 = bus_adr == adri;
  // registerpackage:87
  assign n25103 = bus_wren & n25102;
  // registerpackage:89
  assign n25104 = bus_din[0];
  // registerpackage:89
  assign n25105 = bus_din[1];
  // registerpackage:89
  assign n25106 = bus_din[2];
  // registerpackage:89
  assign n25107 = bus_din[3];
  // registerpackage:89
  assign n25108 = bus_din[4];
  // registerpackage:89
  assign n25109 = bus_din[5];
  // registerpackage:89
  assign n25110 = bus_din[6];
  // registerpackage:89
  assign n25111 = bus_din[7];
  // registerpackage:87
  assign n25114 = n25103 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n25115 = {n25111, n25110, n25109, n25108, n25107, n25106, n25105, n25104};
  // registerpackage:87
  assign n25116 = n25103 ? n25115 : dout_buffer;
  // registerpackage:81
  assign n25118 = bus_rst ? 1'b0 : n25114;
  // registerpackage:81
  assign n25121 = bus_rst ? 8'b00000000 : n25116;
  // registerpackage:102
  assign n25125 = din[0];
  // registerpackage:102
  assign n25126 = bus_adr == adri;
  // registerpackage:102
  assign n25127 = n25126 ? n25125 : 1'b0;
  // registerpackage:102
  assign n25129 = din[1];
  // registerpackage:102
  assign n25130 = bus_adr == adri;
  // registerpackage:102
  assign n25131 = n25130 ? n25129 : 1'b0;
  // registerpackage:102
  assign n25133 = din[2];
  // registerpackage:102
  assign n25134 = bus_adr == adri;
  // registerpackage:102
  assign n25135 = n25134 ? n25133 : 1'b0;
  // registerpackage:102
  assign n25137 = din[3];
  // registerpackage:102
  assign n25138 = bus_adr == adri;
  // registerpackage:102
  assign n25139 = n25138 ? n25137 : 1'b0;
  // registerpackage:102
  assign n25141 = din[4];
  // registerpackage:102
  assign n25142 = bus_adr == adri;
  // registerpackage:102
  assign n25143 = n25142 ? n25141 : 1'b0;
  // registerpackage:102
  assign n25145 = din[5];
  // registerpackage:102
  assign n25146 = bus_adr == adri;
  // registerpackage:102
  assign n25147 = n25146 ? n25145 : 1'b0;
  // registerpackage:102
  assign n25149 = din[6];
  // registerpackage:102
  assign n25150 = bus_adr == adri;
  // registerpackage:102
  assign n25151 = n25150 ? n25149 : 1'b0;
  // registerpackage:102
  assign n25153 = din[7];
  // registerpackage:102
  assign n25154 = bus_adr == adri;
  // registerpackage:102
  assign n25155 = n25154 ? n25153 : 1'b0;
  // registerpackage:58
  assign n25157 = {n25155, n25151, n25147, n25143, n25139, n25135, n25131, n25127};
  // registerpackage:77
  always @(posedge clk)
    n25158 <= n25118;
  initial
    n25158 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n25159 <= n25121;
  initial
    n25159 = 8'b00000000;
endmodule

module lynx_ereg_0_64d8158e97
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n25034;
  wire n25035;
  wire n25036;
  wire n25037;
  wire n25038;
  wire n25039;
  wire n25040;
  wire n25041;
  wire n25042;
  wire n25043;
  wire n25046;
  wire [7:0] n25047;
  wire [7:0] n25048;
  wire n25050;
  wire [7:0] n25053;
  wire n25057;
  wire n25058;
  wire n25059;
  wire n25061;
  wire n25062;
  wire n25063;
  wire n25065;
  wire n25066;
  wire n25067;
  wire n25069;
  wire n25070;
  wire n25071;
  wire n25073;
  wire n25074;
  wire n25075;
  wire n25077;
  wire n25078;
  wire n25079;
  wire n25081;
  wire n25082;
  wire n25083;
  wire n25085;
  wire n25086;
  wire n25087;
  wire [7:0] n25089;
  reg n25090;
  reg [7:0] n25091;
  assign bus_dout = n25089; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n25090; //(module output)
  // registerpackage:67
  assign dout_buffer = n25091;
  // registerpackage:69
  assign adri = 9'b100000100;
  // registerpackage:87
  assign n25034 = bus_adr == adri;
  // registerpackage:87
  assign n25035 = bus_wren & n25034;
  // registerpackage:89
  assign n25036 = bus_din[0];
  // registerpackage:89
  assign n25037 = bus_din[1];
  // registerpackage:89
  assign n25038 = bus_din[2];
  // registerpackage:89
  assign n25039 = bus_din[3];
  // registerpackage:89
  assign n25040 = bus_din[4];
  // registerpackage:89
  assign n25041 = bus_din[5];
  // registerpackage:89
  assign n25042 = bus_din[6];
  // registerpackage:89
  assign n25043 = bus_din[7];
  // registerpackage:87
  assign n25046 = n25035 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n25047 = {n25043, n25042, n25041, n25040, n25039, n25038, n25037, n25036};
  // registerpackage:87
  assign n25048 = n25035 ? n25047 : dout_buffer;
  // registerpackage:81
  assign n25050 = bus_rst ? 1'b0 : n25046;
  // registerpackage:81
  assign n25053 = bus_rst ? 8'b00000000 : n25048;
  // registerpackage:102
  assign n25057 = din[0];
  // registerpackage:102
  assign n25058 = bus_adr == adri;
  // registerpackage:102
  assign n25059 = n25058 ? n25057 : 1'b0;
  // registerpackage:102
  assign n25061 = din[1];
  // registerpackage:102
  assign n25062 = bus_adr == adri;
  // registerpackage:102
  assign n25063 = n25062 ? n25061 : 1'b0;
  // registerpackage:102
  assign n25065 = din[2];
  // registerpackage:102
  assign n25066 = bus_adr == adri;
  // registerpackage:102
  assign n25067 = n25066 ? n25065 : 1'b0;
  // registerpackage:102
  assign n25069 = din[3];
  // registerpackage:102
  assign n25070 = bus_adr == adri;
  // registerpackage:102
  assign n25071 = n25070 ? n25069 : 1'b0;
  // registerpackage:102
  assign n25073 = din[4];
  // registerpackage:102
  assign n25074 = bus_adr == adri;
  // registerpackage:102
  assign n25075 = n25074 ? n25073 : 1'b0;
  // registerpackage:102
  assign n25077 = din[5];
  // registerpackage:102
  assign n25078 = bus_adr == adri;
  // registerpackage:102
  assign n25079 = n25078 ? n25077 : 1'b0;
  // registerpackage:102
  assign n25081 = din[6];
  // registerpackage:102
  assign n25082 = bus_adr == adri;
  // registerpackage:102
  assign n25083 = n25082 ? n25081 : 1'b0;
  // registerpackage:102
  assign n25085 = din[7];
  // registerpackage:102
  assign n25086 = bus_adr == adri;
  // registerpackage:102
  assign n25087 = n25086 ? n25085 : 1'b0;
  // registerpackage:58
  assign n25089 = {n25087, n25083, n25079, n25075, n25071, n25067, n25063, n25059};
  // registerpackage:77
  always @(posedge clk)
    n25090 <= n25050;
  initial
    n25090 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n25091 <= n25053;
  initial
    n25091 = 8'b00000000;
endmodule

module lynx_ereg_0_4be601c1f4
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n24776;
  wire n24777;
  wire n24778;
  wire n24779;
  wire n24780;
  wire n24781;
  wire n24782;
  wire n24783;
  wire n24784;
  wire n24785;
  wire n24788;
  wire [7:0] n24789;
  wire [7:0] n24790;
  wire n24792;
  wire [7:0] n24795;
  wire n24799;
  wire n24800;
  wire n24801;
  wire n24803;
  wire n24804;
  wire n24805;
  wire n24807;
  wire n24808;
  wire n24809;
  wire n24811;
  wire n24812;
  wire n24813;
  wire n24815;
  wire n24816;
  wire n24817;
  wire n24819;
  wire n24820;
  wire n24821;
  wire n24823;
  wire n24824;
  wire n24825;
  wire n24827;
  wire n24828;
  wire n24829;
  wire [7:0] n24831;
  reg n24832;
  reg [7:0] n24833;
  assign bus_dout = n24831; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n24832; //(module output)
  // registerpackage:67
  assign dout_buffer = n24833;
  // registerpackage:69
  assign adri = 9'b100000011;
  // registerpackage:87
  assign n24776 = bus_adr == adri;
  // registerpackage:87
  assign n24777 = bus_wren & n24776;
  // registerpackage:89
  assign n24778 = bus_din[0];
  // registerpackage:89
  assign n24779 = bus_din[1];
  // registerpackage:89
  assign n24780 = bus_din[2];
  // registerpackage:89
  assign n24781 = bus_din[3];
  // registerpackage:89
  assign n24782 = bus_din[4];
  // registerpackage:89
  assign n24783 = bus_din[5];
  // registerpackage:89
  assign n24784 = bus_din[6];
  // registerpackage:89
  assign n24785 = bus_din[7];
  // registerpackage:87
  assign n24788 = n24777 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n24789 = {n24785, n24784, n24783, n24782, n24781, n24780, n24779, n24778};
  // registerpackage:87
  assign n24790 = n24777 ? n24789 : dout_buffer;
  // registerpackage:81
  assign n24792 = bus_rst ? 1'b0 : n24788;
  // registerpackage:81
  assign n24795 = bus_rst ? 8'b00000000 : n24790;
  // registerpackage:102
  assign n24799 = din[0];
  // registerpackage:102
  assign n24800 = bus_adr == adri;
  // registerpackage:102
  assign n24801 = n24800 ? n24799 : 1'b0;
  // registerpackage:102
  assign n24803 = din[1];
  // registerpackage:102
  assign n24804 = bus_adr == adri;
  // registerpackage:102
  assign n24805 = n24804 ? n24803 : 1'b0;
  // registerpackage:102
  assign n24807 = din[2];
  // registerpackage:102
  assign n24808 = bus_adr == adri;
  // registerpackage:102
  assign n24809 = n24808 ? n24807 : 1'b0;
  // registerpackage:102
  assign n24811 = din[3];
  // registerpackage:102
  assign n24812 = bus_adr == adri;
  // registerpackage:102
  assign n24813 = n24812 ? n24811 : 1'b0;
  // registerpackage:102
  assign n24815 = din[4];
  // registerpackage:102
  assign n24816 = bus_adr == adri;
  // registerpackage:102
  assign n24817 = n24816 ? n24815 : 1'b0;
  // registerpackage:102
  assign n24819 = din[5];
  // registerpackage:102
  assign n24820 = bus_adr == adri;
  // registerpackage:102
  assign n24821 = n24820 ? n24819 : 1'b0;
  // registerpackage:102
  assign n24823 = din[6];
  // registerpackage:102
  assign n24824 = bus_adr == adri;
  // registerpackage:102
  assign n24825 = n24824 ? n24823 : 1'b0;
  // registerpackage:102
  assign n24827 = din[7];
  // registerpackage:102
  assign n24828 = bus_adr == adri;
  // registerpackage:102
  assign n24829 = n24828 ? n24827 : 1'b0;
  // registerpackage:58
  assign n24831 = {n24829, n24825, n24821, n24817, n24813, n24809, n24805, n24801};
  // registerpackage:77
  always @(posedge clk)
    n24832 <= n24792;
  initial
    n24832 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n24833 <= n24795;
  initial
    n24833 = 8'b00000000;
endmodule

module lynx_ereg_0_d28463caf2
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n24708;
  wire n24709;
  wire n24710;
  wire n24711;
  wire n24712;
  wire n24713;
  wire n24714;
  wire n24715;
  wire n24716;
  wire n24717;
  wire n24720;
  wire [7:0] n24721;
  wire [7:0] n24722;
  wire n24724;
  wire [7:0] n24727;
  wire n24731;
  wire n24732;
  wire n24733;
  wire n24735;
  wire n24736;
  wire n24737;
  wire n24739;
  wire n24740;
  wire n24741;
  wire n24743;
  wire n24744;
  wire n24745;
  wire n24747;
  wire n24748;
  wire n24749;
  wire n24751;
  wire n24752;
  wire n24753;
  wire n24755;
  wire n24756;
  wire n24757;
  wire n24759;
  wire n24760;
  wire n24761;
  wire [7:0] n24763;
  reg n24764;
  reg [7:0] n24765;
  assign bus_dout = n24763; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n24764; //(module output)
  // registerpackage:67
  assign dout_buffer = n24765;
  // registerpackage:69
  assign adri = 9'b100000010;
  // registerpackage:87
  assign n24708 = bus_adr == adri;
  // registerpackage:87
  assign n24709 = bus_wren & n24708;
  // registerpackage:89
  assign n24710 = bus_din[0];
  // registerpackage:89
  assign n24711 = bus_din[1];
  // registerpackage:89
  assign n24712 = bus_din[2];
  // registerpackage:89
  assign n24713 = bus_din[3];
  // registerpackage:89
  assign n24714 = bus_din[4];
  // registerpackage:89
  assign n24715 = bus_din[5];
  // registerpackage:89
  assign n24716 = bus_din[6];
  // registerpackage:89
  assign n24717 = bus_din[7];
  // registerpackage:87
  assign n24720 = n24709 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n24721 = {n24717, n24716, n24715, n24714, n24713, n24712, n24711, n24710};
  // registerpackage:87
  assign n24722 = n24709 ? n24721 : dout_buffer;
  // registerpackage:81
  assign n24724 = bus_rst ? 1'b0 : n24720;
  // registerpackage:81
  assign n24727 = bus_rst ? 8'b00000000 : n24722;
  // registerpackage:102
  assign n24731 = din[0];
  // registerpackage:102
  assign n24732 = bus_adr == adri;
  // registerpackage:102
  assign n24733 = n24732 ? n24731 : 1'b0;
  // registerpackage:102
  assign n24735 = din[1];
  // registerpackage:102
  assign n24736 = bus_adr == adri;
  // registerpackage:102
  assign n24737 = n24736 ? n24735 : 1'b0;
  // registerpackage:102
  assign n24739 = din[2];
  // registerpackage:102
  assign n24740 = bus_adr == adri;
  // registerpackage:102
  assign n24741 = n24740 ? n24739 : 1'b0;
  // registerpackage:102
  assign n24743 = din[3];
  // registerpackage:102
  assign n24744 = bus_adr == adri;
  // registerpackage:102
  assign n24745 = n24744 ? n24743 : 1'b0;
  // registerpackage:102
  assign n24747 = din[4];
  // registerpackage:102
  assign n24748 = bus_adr == adri;
  // registerpackage:102
  assign n24749 = n24748 ? n24747 : 1'b0;
  // registerpackage:102
  assign n24751 = din[5];
  // registerpackage:102
  assign n24752 = bus_adr == adri;
  // registerpackage:102
  assign n24753 = n24752 ? n24751 : 1'b0;
  // registerpackage:102
  assign n24755 = din[6];
  // registerpackage:102
  assign n24756 = bus_adr == adri;
  // registerpackage:102
  assign n24757 = n24756 ? n24755 : 1'b0;
  // registerpackage:102
  assign n24759 = din[7];
  // registerpackage:102
  assign n24760 = bus_adr == adri;
  // registerpackage:102
  assign n24761 = n24760 ? n24759 : 1'b0;
  // registerpackage:58
  assign n24763 = {n24761, n24757, n24753, n24749, n24745, n24741, n24737, n24733};
  // registerpackage:77
  always @(posedge clk)
    n24764 <= n24724;
  initial
    n24764 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n24765 <= n24727;
  initial
    n24765 = 8'b00000000;
endmodule

module lynx_ereg_0_441a67e7d5
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n24640;
  wire n24641;
  wire n24642;
  wire n24643;
  wire n24644;
  wire n24645;
  wire n24646;
  wire n24647;
  wire n24648;
  wire n24649;
  wire n24652;
  wire [7:0] n24653;
  wire [7:0] n24654;
  wire n24656;
  wire [7:0] n24659;
  wire n24663;
  wire n24664;
  wire n24665;
  wire n24667;
  wire n24668;
  wire n24669;
  wire n24671;
  wire n24672;
  wire n24673;
  wire n24675;
  wire n24676;
  wire n24677;
  wire n24679;
  wire n24680;
  wire n24681;
  wire n24683;
  wire n24684;
  wire n24685;
  wire n24687;
  wire n24688;
  wire n24689;
  wire n24691;
  wire n24692;
  wire n24693;
  wire [7:0] n24695;
  reg n24696;
  reg [7:0] n24697;
  assign bus_dout = n24695; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n24696; //(module output)
  // registerpackage:67
  assign dout_buffer = n24697;
  // registerpackage:69
  assign adri = 9'b100000001;
  // registerpackage:87
  assign n24640 = bus_adr == adri;
  // registerpackage:87
  assign n24641 = bus_wren & n24640;
  // registerpackage:89
  assign n24642 = bus_din[0];
  // registerpackage:89
  assign n24643 = bus_din[1];
  // registerpackage:89
  assign n24644 = bus_din[2];
  // registerpackage:89
  assign n24645 = bus_din[3];
  // registerpackage:89
  assign n24646 = bus_din[4];
  // registerpackage:89
  assign n24647 = bus_din[5];
  // registerpackage:89
  assign n24648 = bus_din[6];
  // registerpackage:89
  assign n24649 = bus_din[7];
  // registerpackage:87
  assign n24652 = n24641 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n24653 = {n24649, n24648, n24647, n24646, n24645, n24644, n24643, n24642};
  // registerpackage:87
  assign n24654 = n24641 ? n24653 : dout_buffer;
  // registerpackage:81
  assign n24656 = bus_rst ? 1'b0 : n24652;
  // registerpackage:81
  assign n24659 = bus_rst ? 8'b00000000 : n24654;
  // registerpackage:102
  assign n24663 = din[0];
  // registerpackage:102
  assign n24664 = bus_adr == adri;
  // registerpackage:102
  assign n24665 = n24664 ? n24663 : 1'b0;
  // registerpackage:102
  assign n24667 = din[1];
  // registerpackage:102
  assign n24668 = bus_adr == adri;
  // registerpackage:102
  assign n24669 = n24668 ? n24667 : 1'b0;
  // registerpackage:102
  assign n24671 = din[2];
  // registerpackage:102
  assign n24672 = bus_adr == adri;
  // registerpackage:102
  assign n24673 = n24672 ? n24671 : 1'b0;
  // registerpackage:102
  assign n24675 = din[3];
  // registerpackage:102
  assign n24676 = bus_adr == adri;
  // registerpackage:102
  assign n24677 = n24676 ? n24675 : 1'b0;
  // registerpackage:102
  assign n24679 = din[4];
  // registerpackage:102
  assign n24680 = bus_adr == adri;
  // registerpackage:102
  assign n24681 = n24680 ? n24679 : 1'b0;
  // registerpackage:102
  assign n24683 = din[5];
  // registerpackage:102
  assign n24684 = bus_adr == adri;
  // registerpackage:102
  assign n24685 = n24684 ? n24683 : 1'b0;
  // registerpackage:102
  assign n24687 = din[6];
  // registerpackage:102
  assign n24688 = bus_adr == adri;
  // registerpackage:102
  assign n24689 = n24688 ? n24687 : 1'b0;
  // registerpackage:102
  assign n24691 = din[7];
  // registerpackage:102
  assign n24692 = bus_adr == adri;
  // registerpackage:102
  assign n24693 = n24692 ? n24691 : 1'b0;
  // registerpackage:58
  assign n24695 = {n24693, n24689, n24685, n24681, n24677, n24673, n24669, n24665};
  // registerpackage:77
  always @(posedge clk)
    n24696 <= n24656;
  initial
    n24696 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n24697 <= n24659;
  initial
    n24697 = 8'b00000000;
endmodule

module lynx_ereg_0_4a7c35a179
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n24572;
  wire n24573;
  wire n24574;
  wire n24575;
  wire n24576;
  wire n24577;
  wire n24578;
  wire n24579;
  wire n24580;
  wire n24581;
  wire n24584;
  wire [7:0] n24585;
  wire [7:0] n24586;
  wire n24588;
  wire [7:0] n24591;
  wire n24595;
  wire n24596;
  wire n24597;
  wire n24599;
  wire n24600;
  wire n24601;
  wire n24603;
  wire n24604;
  wire n24605;
  wire n24607;
  wire n24608;
  wire n24609;
  wire n24611;
  wire n24612;
  wire n24613;
  wire n24615;
  wire n24616;
  wire n24617;
  wire n24619;
  wire n24620;
  wire n24621;
  wire n24623;
  wire n24624;
  wire n24625;
  wire [7:0] n24627;
  reg n24628;
  reg [7:0] n24629;
  assign bus_dout = n24627; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n24628; //(module output)
  // registerpackage:67
  assign dout_buffer = n24629;
  // registerpackage:69
  assign adri = 9'b100000000;
  // registerpackage:87
  assign n24572 = bus_adr == adri;
  // registerpackage:87
  assign n24573 = bus_wren & n24572;
  // registerpackage:89
  assign n24574 = bus_din[0];
  // registerpackage:89
  assign n24575 = bus_din[1];
  // registerpackage:89
  assign n24576 = bus_din[2];
  // registerpackage:89
  assign n24577 = bus_din[3];
  // registerpackage:89
  assign n24578 = bus_din[4];
  // registerpackage:89
  assign n24579 = bus_din[5];
  // registerpackage:89
  assign n24580 = bus_din[6];
  // registerpackage:89
  assign n24581 = bus_din[7];
  // registerpackage:87
  assign n24584 = n24573 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n24585 = {n24581, n24580, n24579, n24578, n24577, n24576, n24575, n24574};
  // registerpackage:87
  assign n24586 = n24573 ? n24585 : dout_buffer;
  // registerpackage:81
  assign n24588 = bus_rst ? 1'b0 : n24584;
  // registerpackage:81
  assign n24591 = bus_rst ? 8'b00000000 : n24586;
  // registerpackage:102
  assign n24595 = din[0];
  // registerpackage:102
  assign n24596 = bus_adr == adri;
  // registerpackage:102
  assign n24597 = n24596 ? n24595 : 1'b0;
  // registerpackage:102
  assign n24599 = din[1];
  // registerpackage:102
  assign n24600 = bus_adr == adri;
  // registerpackage:102
  assign n24601 = n24600 ? n24599 : 1'b0;
  // registerpackage:102
  assign n24603 = din[2];
  // registerpackage:102
  assign n24604 = bus_adr == adri;
  // registerpackage:102
  assign n24605 = n24604 ? n24603 : 1'b0;
  // registerpackage:102
  assign n24607 = din[3];
  // registerpackage:102
  assign n24608 = bus_adr == adri;
  // registerpackage:102
  assign n24609 = n24608 ? n24607 : 1'b0;
  // registerpackage:102
  assign n24611 = din[4];
  // registerpackage:102
  assign n24612 = bus_adr == adri;
  // registerpackage:102
  assign n24613 = n24612 ? n24611 : 1'b0;
  // registerpackage:102
  assign n24615 = din[5];
  // registerpackage:102
  assign n24616 = bus_adr == adri;
  // registerpackage:102
  assign n24617 = n24616 ? n24615 : 1'b0;
  // registerpackage:102
  assign n24619 = din[6];
  // registerpackage:102
  assign n24620 = bus_adr == adri;
  // registerpackage:102
  assign n24621 = n24620 ? n24619 : 1'b0;
  // registerpackage:102
  assign n24623 = din[7];
  // registerpackage:102
  assign n24624 = bus_adr == adri;
  // registerpackage:102
  assign n24625 = n24624 ? n24623 : 1'b0;
  // registerpackage:58
  assign n24627 = {n24625, n24621, n24617, n24613, n24609, n24605, n24601, n24597};
  // registerpackage:77
  always @(posedge clk)
    n24628 <= n24588;
  initial
    n24628 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n24629 <= n24591;
  initial
    n24629 = 8'b00000000;
endmodule

module lynx_ereg_0_f11dc18a65
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n22838;
  wire n22839;
  wire n22840;
  wire n22841;
  wire n22842;
  wire n22843;
  wire n22844;
  wire n22845;
  wire n22846;
  wire n22847;
  wire n22850;
  wire [7:0] n22851;
  wire [7:0] n22852;
  wire n22854;
  wire [7:0] n22857;
  wire n22861;
  wire n22862;
  wire n22863;
  wire n22865;
  wire n22866;
  wire n22867;
  wire n22869;
  wire n22870;
  wire n22871;
  wire n22873;
  wire n22874;
  wire n22875;
  wire n22877;
  wire n22878;
  wire n22879;
  wire n22881;
  wire n22882;
  wire n22883;
  wire n22885;
  wire n22886;
  wire n22887;
  wire n22889;
  wire n22890;
  wire n22891;
  wire [7:0] n22893;
  reg n22894;
  reg [7:0] n22895;
  assign bus_dout = n22893; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n22894; //(module output)
  // registerpackage:67
  assign dout_buffer = n22895;
  // registerpackage:69
  assign adri = 9'b101000100;
  // registerpackage:87
  assign n22838 = bus_adr == adri;
  // registerpackage:87
  assign n22839 = bus_wren & n22838;
  // registerpackage:89
  assign n22840 = bus_din[0];
  // registerpackage:89
  assign n22841 = bus_din[1];
  // registerpackage:89
  assign n22842 = bus_din[2];
  // registerpackage:89
  assign n22843 = bus_din[3];
  // registerpackage:89
  assign n22844 = bus_din[4];
  // registerpackage:89
  assign n22845 = bus_din[5];
  // registerpackage:89
  assign n22846 = bus_din[6];
  // registerpackage:89
  assign n22847 = bus_din[7];
  // registerpackage:87
  assign n22850 = n22839 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n22851 = {n22847, n22846, n22845, n22844, n22843, n22842, n22841, n22840};
  // registerpackage:87
  assign n22852 = n22839 ? n22851 : dout_buffer;
  // registerpackage:81
  assign n22854 = bus_rst ? 1'b0 : n22850;
  // registerpackage:81
  assign n22857 = bus_rst ? 8'b00000000 : n22852;
  // registerpackage:102
  assign n22861 = din[0];
  // registerpackage:102
  assign n22862 = bus_adr == adri;
  // registerpackage:102
  assign n22863 = n22862 ? n22861 : 1'b0;
  // registerpackage:102
  assign n22865 = din[1];
  // registerpackage:102
  assign n22866 = bus_adr == adri;
  // registerpackage:102
  assign n22867 = n22866 ? n22865 : 1'b0;
  // registerpackage:102
  assign n22869 = din[2];
  // registerpackage:102
  assign n22870 = bus_adr == adri;
  // registerpackage:102
  assign n22871 = n22870 ? n22869 : 1'b0;
  // registerpackage:102
  assign n22873 = din[3];
  // registerpackage:102
  assign n22874 = bus_adr == adri;
  // registerpackage:102
  assign n22875 = n22874 ? n22873 : 1'b0;
  // registerpackage:102
  assign n22877 = din[4];
  // registerpackage:102
  assign n22878 = bus_adr == adri;
  // registerpackage:102
  assign n22879 = n22878 ? n22877 : 1'b0;
  // registerpackage:102
  assign n22881 = din[5];
  // registerpackage:102
  assign n22882 = bus_adr == adri;
  // registerpackage:102
  assign n22883 = n22882 ? n22881 : 1'b0;
  // registerpackage:102
  assign n22885 = din[6];
  // registerpackage:102
  assign n22886 = bus_adr == adri;
  // registerpackage:102
  assign n22887 = n22886 ? n22885 : 1'b0;
  // registerpackage:102
  assign n22889 = din[7];
  // registerpackage:102
  assign n22890 = bus_adr == adri;
  // registerpackage:102
  assign n22891 = n22890 ? n22889 : 1'b0;
  // registerpackage:58
  assign n22893 = {n22891, n22887, n22883, n22879, n22875, n22871, n22867, n22863};
  // registerpackage:77
  always @(posedge clk)
    n22894 <= n22854;
  initial
    n22894 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n22895 <= n22857;
  initial
    n22895 = 8'b00000000;
endmodule

module lynx_ereg_0_a296b9c285
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n22770;
  wire n22771;
  wire n22772;
  wire n22773;
  wire n22774;
  wire n22775;
  wire n22776;
  wire n22777;
  wire n22778;
  wire n22779;
  wire n22782;
  wire [7:0] n22783;
  wire [7:0] n22784;
  wire n22786;
  wire [7:0] n22789;
  wire n22793;
  wire n22794;
  wire n22795;
  wire n22797;
  wire n22798;
  wire n22799;
  wire n22801;
  wire n22802;
  wire n22803;
  wire n22805;
  wire n22806;
  wire n22807;
  wire n22809;
  wire n22810;
  wire n22811;
  wire n22813;
  wire n22814;
  wire n22815;
  wire n22817;
  wire n22818;
  wire n22819;
  wire n22821;
  wire n22822;
  wire n22823;
  wire [7:0] n22825;
  reg n22826;
  reg [7:0] n22827;
  assign bus_dout = n22825; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n22826; //(module output)
  // registerpackage:67
  assign dout_buffer = n22827;
  // registerpackage:69
  assign adri = 9'b101000011;
  // registerpackage:87
  assign n22770 = bus_adr == adri;
  // registerpackage:87
  assign n22771 = bus_wren & n22770;
  // registerpackage:89
  assign n22772 = bus_din[0];
  // registerpackage:89
  assign n22773 = bus_din[1];
  // registerpackage:89
  assign n22774 = bus_din[2];
  // registerpackage:89
  assign n22775 = bus_din[3];
  // registerpackage:89
  assign n22776 = bus_din[4];
  // registerpackage:89
  assign n22777 = bus_din[5];
  // registerpackage:89
  assign n22778 = bus_din[6];
  // registerpackage:89
  assign n22779 = bus_din[7];
  // registerpackage:87
  assign n22782 = n22771 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n22783 = {n22779, n22778, n22777, n22776, n22775, n22774, n22773, n22772};
  // registerpackage:87
  assign n22784 = n22771 ? n22783 : dout_buffer;
  // registerpackage:81
  assign n22786 = bus_rst ? 1'b0 : n22782;
  // registerpackage:81
  assign n22789 = bus_rst ? 8'b00000000 : n22784;
  // registerpackage:102
  assign n22793 = din[0];
  // registerpackage:102
  assign n22794 = bus_adr == adri;
  // registerpackage:102
  assign n22795 = n22794 ? n22793 : 1'b0;
  // registerpackage:102
  assign n22797 = din[1];
  // registerpackage:102
  assign n22798 = bus_adr == adri;
  // registerpackage:102
  assign n22799 = n22798 ? n22797 : 1'b0;
  // registerpackage:102
  assign n22801 = din[2];
  // registerpackage:102
  assign n22802 = bus_adr == adri;
  // registerpackage:102
  assign n22803 = n22802 ? n22801 : 1'b0;
  // registerpackage:102
  assign n22805 = din[3];
  // registerpackage:102
  assign n22806 = bus_adr == adri;
  // registerpackage:102
  assign n22807 = n22806 ? n22805 : 1'b0;
  // registerpackage:102
  assign n22809 = din[4];
  // registerpackage:102
  assign n22810 = bus_adr == adri;
  // registerpackage:102
  assign n22811 = n22810 ? n22809 : 1'b0;
  // registerpackage:102
  assign n22813 = din[5];
  // registerpackage:102
  assign n22814 = bus_adr == adri;
  // registerpackage:102
  assign n22815 = n22814 ? n22813 : 1'b0;
  // registerpackage:102
  assign n22817 = din[6];
  // registerpackage:102
  assign n22818 = bus_adr == adri;
  // registerpackage:102
  assign n22819 = n22818 ? n22817 : 1'b0;
  // registerpackage:102
  assign n22821 = din[7];
  // registerpackage:102
  assign n22822 = bus_adr == adri;
  // registerpackage:102
  assign n22823 = n22822 ? n22821 : 1'b0;
  // registerpackage:58
  assign n22825 = {n22823, n22819, n22815, n22811, n22807, n22803, n22799, n22795};
  // registerpackage:77
  always @(posedge clk)
    n22826 <= n22786;
  initial
    n22826 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n22827 <= n22789;
  initial
    n22827 = 8'b00000000;
endmodule

module lynx_ereg_0_1afc4c7a31
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n22702;
  wire n22703;
  wire n22704;
  wire n22705;
  wire n22706;
  wire n22707;
  wire n22708;
  wire n22709;
  wire n22710;
  wire n22711;
  wire n22714;
  wire [7:0] n22715;
  wire [7:0] n22716;
  wire n22718;
  wire [7:0] n22721;
  wire n22725;
  wire n22726;
  wire n22727;
  wire n22729;
  wire n22730;
  wire n22731;
  wire n22733;
  wire n22734;
  wire n22735;
  wire n22737;
  wire n22738;
  wire n22739;
  wire n22741;
  wire n22742;
  wire n22743;
  wire n22745;
  wire n22746;
  wire n22747;
  wire n22749;
  wire n22750;
  wire n22751;
  wire n22753;
  wire n22754;
  wire n22755;
  wire [7:0] n22757;
  reg n22758;
  reg [7:0] n22759;
  assign bus_dout = n22757; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n22758; //(module output)
  // registerpackage:67
  assign dout_buffer = n22759;
  // registerpackage:69
  assign adri = 9'b101000010;
  // registerpackage:87
  assign n22702 = bus_adr == adri;
  // registerpackage:87
  assign n22703 = bus_wren & n22702;
  // registerpackage:89
  assign n22704 = bus_din[0];
  // registerpackage:89
  assign n22705 = bus_din[1];
  // registerpackage:89
  assign n22706 = bus_din[2];
  // registerpackage:89
  assign n22707 = bus_din[3];
  // registerpackage:89
  assign n22708 = bus_din[4];
  // registerpackage:89
  assign n22709 = bus_din[5];
  // registerpackage:89
  assign n22710 = bus_din[6];
  // registerpackage:89
  assign n22711 = bus_din[7];
  // registerpackage:87
  assign n22714 = n22703 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n22715 = {n22711, n22710, n22709, n22708, n22707, n22706, n22705, n22704};
  // registerpackage:87
  assign n22716 = n22703 ? n22715 : dout_buffer;
  // registerpackage:81
  assign n22718 = bus_rst ? 1'b0 : n22714;
  // registerpackage:81
  assign n22721 = bus_rst ? 8'b00000000 : n22716;
  // registerpackage:102
  assign n22725 = din[0];
  // registerpackage:102
  assign n22726 = bus_adr == adri;
  // registerpackage:102
  assign n22727 = n22726 ? n22725 : 1'b0;
  // registerpackage:102
  assign n22729 = din[1];
  // registerpackage:102
  assign n22730 = bus_adr == adri;
  // registerpackage:102
  assign n22731 = n22730 ? n22729 : 1'b0;
  // registerpackage:102
  assign n22733 = din[2];
  // registerpackage:102
  assign n22734 = bus_adr == adri;
  // registerpackage:102
  assign n22735 = n22734 ? n22733 : 1'b0;
  // registerpackage:102
  assign n22737 = din[3];
  // registerpackage:102
  assign n22738 = bus_adr == adri;
  // registerpackage:102
  assign n22739 = n22738 ? n22737 : 1'b0;
  // registerpackage:102
  assign n22741 = din[4];
  // registerpackage:102
  assign n22742 = bus_adr == adri;
  // registerpackage:102
  assign n22743 = n22742 ? n22741 : 1'b0;
  // registerpackage:102
  assign n22745 = din[5];
  // registerpackage:102
  assign n22746 = bus_adr == adri;
  // registerpackage:102
  assign n22747 = n22746 ? n22745 : 1'b0;
  // registerpackage:102
  assign n22749 = din[6];
  // registerpackage:102
  assign n22750 = bus_adr == adri;
  // registerpackage:102
  assign n22751 = n22750 ? n22749 : 1'b0;
  // registerpackage:102
  assign n22753 = din[7];
  // registerpackage:102
  assign n22754 = bus_adr == adri;
  // registerpackage:102
  assign n22755 = n22754 ? n22753 : 1'b0;
  // registerpackage:58
  assign n22757 = {n22755, n22751, n22747, n22743, n22739, n22735, n22731, n22727};
  // registerpackage:77
  always @(posedge clk)
    n22758 <= n22718;
  initial
    n22758 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n22759 <= n22721;
  initial
    n22759 = 8'b00000000;
endmodule

module lynx_ereg_0_77a8b9c7d4
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n22634;
  wire n22635;
  wire n22636;
  wire n22637;
  wire n22638;
  wire n22639;
  wire n22640;
  wire n22641;
  wire n22642;
  wire n22643;
  wire n22646;
  wire [7:0] n22647;
  wire [7:0] n22648;
  wire n22650;
  wire [7:0] n22653;
  wire n22657;
  wire n22658;
  wire n22659;
  wire n22661;
  wire n22662;
  wire n22663;
  wire n22665;
  wire n22666;
  wire n22667;
  wire n22669;
  wire n22670;
  wire n22671;
  wire n22673;
  wire n22674;
  wire n22675;
  wire n22677;
  wire n22678;
  wire n22679;
  wire n22681;
  wire n22682;
  wire n22683;
  wire n22685;
  wire n22686;
  wire n22687;
  wire [7:0] n22689;
  reg n22690;
  reg [7:0] n22691;
  assign bus_dout = n22689; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n22690; //(module output)
  // registerpackage:67
  assign dout_buffer = n22691;
  // registerpackage:69
  assign adri = 9'b101000001;
  // registerpackage:87
  assign n22634 = bus_adr == adri;
  // registerpackage:87
  assign n22635 = bus_wren & n22634;
  // registerpackage:89
  assign n22636 = bus_din[0];
  // registerpackage:89
  assign n22637 = bus_din[1];
  // registerpackage:89
  assign n22638 = bus_din[2];
  // registerpackage:89
  assign n22639 = bus_din[3];
  // registerpackage:89
  assign n22640 = bus_din[4];
  // registerpackage:89
  assign n22641 = bus_din[5];
  // registerpackage:89
  assign n22642 = bus_din[6];
  // registerpackage:89
  assign n22643 = bus_din[7];
  // registerpackage:87
  assign n22646 = n22635 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n22647 = {n22643, n22642, n22641, n22640, n22639, n22638, n22637, n22636};
  // registerpackage:87
  assign n22648 = n22635 ? n22647 : dout_buffer;
  // registerpackage:81
  assign n22650 = bus_rst ? 1'b0 : n22646;
  // registerpackage:81
  assign n22653 = bus_rst ? 8'b00000000 : n22648;
  // registerpackage:102
  assign n22657 = din[0];
  // registerpackage:102
  assign n22658 = bus_adr == adri;
  // registerpackage:102
  assign n22659 = n22658 ? n22657 : 1'b0;
  // registerpackage:102
  assign n22661 = din[1];
  // registerpackage:102
  assign n22662 = bus_adr == adri;
  // registerpackage:102
  assign n22663 = n22662 ? n22661 : 1'b0;
  // registerpackage:102
  assign n22665 = din[2];
  // registerpackage:102
  assign n22666 = bus_adr == adri;
  // registerpackage:102
  assign n22667 = n22666 ? n22665 : 1'b0;
  // registerpackage:102
  assign n22669 = din[3];
  // registerpackage:102
  assign n22670 = bus_adr == adri;
  // registerpackage:102
  assign n22671 = n22670 ? n22669 : 1'b0;
  // registerpackage:102
  assign n22673 = din[4];
  // registerpackage:102
  assign n22674 = bus_adr == adri;
  // registerpackage:102
  assign n22675 = n22674 ? n22673 : 1'b0;
  // registerpackage:102
  assign n22677 = din[5];
  // registerpackage:102
  assign n22678 = bus_adr == adri;
  // registerpackage:102
  assign n22679 = n22678 ? n22677 : 1'b0;
  // registerpackage:102
  assign n22681 = din[6];
  // registerpackage:102
  assign n22682 = bus_adr == adri;
  // registerpackage:102
  assign n22683 = n22682 ? n22681 : 1'b0;
  // registerpackage:102
  assign n22685 = din[7];
  // registerpackage:102
  assign n22686 = bus_adr == adri;
  // registerpackage:102
  assign n22687 = n22686 ? n22685 : 1'b0;
  // registerpackage:58
  assign n22689 = {n22687, n22683, n22679, n22675, n22671, n22667, n22663, n22659};
  // registerpackage:77
  always @(posedge clk)
    n22690 <= n22650;
  initial
    n22690 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n22691 <= n22653;
  initial
    n22691 = 8'b00000000;
endmodule

module lynx_ereg_0_e442952acd
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n22566;
  wire n22567;
  wire n22568;
  wire n22569;
  wire n22570;
  wire n22571;
  wire n22572;
  wire n22573;
  wire n22574;
  wire n22575;
  wire n22578;
  wire [7:0] n22579;
  wire [7:0] n22580;
  wire n22582;
  wire [7:0] n22585;
  wire n22589;
  wire n22590;
  wire n22591;
  wire n22593;
  wire n22594;
  wire n22595;
  wire n22597;
  wire n22598;
  wire n22599;
  wire n22601;
  wire n22602;
  wire n22603;
  wire n22605;
  wire n22606;
  wire n22607;
  wire n22609;
  wire n22610;
  wire n22611;
  wire n22613;
  wire n22614;
  wire n22615;
  wire n22617;
  wire n22618;
  wire n22619;
  wire [7:0] n22621;
  reg n22622;
  reg [7:0] n22623;
  assign bus_dout = n22621; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n22622; //(module output)
  // registerpackage:67
  assign dout_buffer = n22623;
  // registerpackage:69
  assign adri = 9'b101000000;
  // registerpackage:87
  assign n22566 = bus_adr == adri;
  // registerpackage:87
  assign n22567 = bus_wren & n22566;
  // registerpackage:89
  assign n22568 = bus_din[0];
  // registerpackage:89
  assign n22569 = bus_din[1];
  // registerpackage:89
  assign n22570 = bus_din[2];
  // registerpackage:89
  assign n22571 = bus_din[3];
  // registerpackage:89
  assign n22572 = bus_din[4];
  // registerpackage:89
  assign n22573 = bus_din[5];
  // registerpackage:89
  assign n22574 = bus_din[6];
  // registerpackage:89
  assign n22575 = bus_din[7];
  // registerpackage:87
  assign n22578 = n22567 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n22579 = {n22575, n22574, n22573, n22572, n22571, n22570, n22569, n22568};
  // registerpackage:87
  assign n22580 = n22567 ? n22579 : dout_buffer;
  // registerpackage:81
  assign n22582 = bus_rst ? 1'b0 : n22578;
  // registerpackage:81
  assign n22585 = bus_rst ? 8'b00000000 : n22580;
  // registerpackage:102
  assign n22589 = din[0];
  // registerpackage:102
  assign n22590 = bus_adr == adri;
  // registerpackage:102
  assign n22591 = n22590 ? n22589 : 1'b0;
  // registerpackage:102
  assign n22593 = din[1];
  // registerpackage:102
  assign n22594 = bus_adr == adri;
  // registerpackage:102
  assign n22595 = n22594 ? n22593 : 1'b0;
  // registerpackage:102
  assign n22597 = din[2];
  // registerpackage:102
  assign n22598 = bus_adr == adri;
  // registerpackage:102
  assign n22599 = n22598 ? n22597 : 1'b0;
  // registerpackage:102
  assign n22601 = din[3];
  // registerpackage:102
  assign n22602 = bus_adr == adri;
  // registerpackage:102
  assign n22603 = n22602 ? n22601 : 1'b0;
  // registerpackage:102
  assign n22605 = din[4];
  // registerpackage:102
  assign n22606 = bus_adr == adri;
  // registerpackage:102
  assign n22607 = n22606 ? n22605 : 1'b0;
  // registerpackage:102
  assign n22609 = din[5];
  // registerpackage:102
  assign n22610 = bus_adr == adri;
  // registerpackage:102
  assign n22611 = n22610 ? n22609 : 1'b0;
  // registerpackage:102
  assign n22613 = din[6];
  // registerpackage:102
  assign n22614 = bus_adr == adri;
  // registerpackage:102
  assign n22615 = n22614 ? n22613 : 1'b0;
  // registerpackage:102
  assign n22617 = din[7];
  // registerpackage:102
  assign n22618 = bus_adr == adri;
  // registerpackage:102
  assign n22619 = n22618 ? n22617 : 1'b0;
  // registerpackage:58
  assign n22621 = {n22619, n22615, n22611, n22607, n22603, n22599, n22595, n22591};
  // registerpackage:77
  always @(posedge clk)
    n22622 <= n22582;
  initial
    n22622 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n22623 <= n22585;
  initial
    n22623 = 8'b00000000;
endmodule

module lynx_ereg_0_c7193e5fe7
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n22498;
  wire n22499;
  wire n22500;
  wire n22501;
  wire n22502;
  wire n22503;
  wire n22504;
  wire n22505;
  wire n22506;
  wire n22507;
  wire n22510;
  wire [7:0] n22511;
  wire [7:0] n22512;
  wire n22514;
  wire [7:0] n22517;
  wire n22521;
  wire n22522;
  wire n22523;
  wire n22525;
  wire n22526;
  wire n22527;
  wire n22529;
  wire n22530;
  wire n22531;
  wire n22533;
  wire n22534;
  wire n22535;
  wire n22537;
  wire n22538;
  wire n22539;
  wire n22541;
  wire n22542;
  wire n22543;
  wire n22545;
  wire n22546;
  wire n22547;
  wire n22549;
  wire n22550;
  wire n22551;
  wire [7:0] n22553;
  reg n22554;
  reg [7:0] n22555;
  assign bus_dout = n22553; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n22554; //(module output)
  // registerpackage:67
  assign dout_buffer = n22555;
  // registerpackage:69
  assign adri = 9'b101010000;
  // registerpackage:87
  assign n22498 = bus_adr == adri;
  // registerpackage:87
  assign n22499 = bus_wren & n22498;
  // registerpackage:89
  assign n22500 = bus_din[0];
  // registerpackage:89
  assign n22501 = bus_din[1];
  // registerpackage:89
  assign n22502 = bus_din[2];
  // registerpackage:89
  assign n22503 = bus_din[3];
  // registerpackage:89
  assign n22504 = bus_din[4];
  // registerpackage:89
  assign n22505 = bus_din[5];
  // registerpackage:89
  assign n22506 = bus_din[6];
  // registerpackage:89
  assign n22507 = bus_din[7];
  // registerpackage:87
  assign n22510 = n22499 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n22511 = {n22507, n22506, n22505, n22504, n22503, n22502, n22501, n22500};
  // registerpackage:87
  assign n22512 = n22499 ? n22511 : dout_buffer;
  // registerpackage:81
  assign n22514 = bus_rst ? 1'b0 : n22510;
  // registerpackage:81
  assign n22517 = bus_rst ? 8'b00000000 : n22512;
  // registerpackage:102
  assign n22521 = din[0];
  // registerpackage:102
  assign n22522 = bus_adr == adri;
  // registerpackage:102
  assign n22523 = n22522 ? n22521 : 1'b0;
  // registerpackage:102
  assign n22525 = din[1];
  // registerpackage:102
  assign n22526 = bus_adr == adri;
  // registerpackage:102
  assign n22527 = n22526 ? n22525 : 1'b0;
  // registerpackage:102
  assign n22529 = din[2];
  // registerpackage:102
  assign n22530 = bus_adr == adri;
  // registerpackage:102
  assign n22531 = n22530 ? n22529 : 1'b0;
  // registerpackage:102
  assign n22533 = din[3];
  // registerpackage:102
  assign n22534 = bus_adr == adri;
  // registerpackage:102
  assign n22535 = n22534 ? n22533 : 1'b0;
  // registerpackage:102
  assign n22537 = din[4];
  // registerpackage:102
  assign n22538 = bus_adr == adri;
  // registerpackage:102
  assign n22539 = n22538 ? n22537 : 1'b0;
  // registerpackage:102
  assign n22541 = din[5];
  // registerpackage:102
  assign n22542 = bus_adr == adri;
  // registerpackage:102
  assign n22543 = n22542 ? n22541 : 1'b0;
  // registerpackage:102
  assign n22545 = din[6];
  // registerpackage:102
  assign n22546 = bus_adr == adri;
  // registerpackage:102
  assign n22547 = n22546 ? n22545 : 1'b0;
  // registerpackage:102
  assign n22549 = din[7];
  // registerpackage:102
  assign n22550 = bus_adr == adri;
  // registerpackage:102
  assign n22551 = n22550 ? n22549 : 1'b0;
  // registerpackage:58
  assign n22553 = {n22551, n22547, n22543, n22539, n22535, n22531, n22527, n22523};
  // registerpackage:77
  always @(posedge clk)
    n22554 <= n22514;
  initial
    n22554 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n22555 <= n22517;
  initial
    n22555 = 8'b00000000;
endmodule

module lynx_ereg_0_d4279fd196
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n22254;
  wire n22255;
  wire n22256;
  wire n22257;
  wire n22258;
  wire n22259;
  wire n22260;
  wire n22261;
  wire n22262;
  wire n22263;
  wire n22266;
  wire [7:0] n22267;
  wire [7:0] n22268;
  wire n22270;
  wire [7:0] n22273;
  wire n22277;
  wire n22278;
  wire n22279;
  wire n22281;
  wire n22282;
  wire n22283;
  wire n22285;
  wire n22286;
  wire n22287;
  wire n22289;
  wire n22290;
  wire n22291;
  wire n22293;
  wire n22294;
  wire n22295;
  wire n22297;
  wire n22298;
  wire n22299;
  wire n22301;
  wire n22302;
  wire n22303;
  wire n22305;
  wire n22306;
  wire n22307;
  wire [7:0] n22309;
  reg n22310;
  reg [7:0] n22311;
  assign bus_dout = n22309; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n22310; //(module output)
  // registerpackage:67
  assign dout_buffer = n22311;
  // registerpackage:69
  assign adri = 9'b010010000;
  // registerpackage:87
  assign n22254 = bus_adr == adri;
  // registerpackage:87
  assign n22255 = bus_wren & n22254;
  // registerpackage:89
  assign n22256 = bus_din[0];
  // registerpackage:89
  assign n22257 = bus_din[1];
  // registerpackage:89
  assign n22258 = bus_din[2];
  // registerpackage:89
  assign n22259 = bus_din[3];
  // registerpackage:89
  assign n22260 = bus_din[4];
  // registerpackage:89
  assign n22261 = bus_din[5];
  // registerpackage:89
  assign n22262 = bus_din[6];
  // registerpackage:89
  assign n22263 = bus_din[7];
  // registerpackage:87
  assign n22266 = n22255 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n22267 = {n22263, n22262, n22261, n22260, n22259, n22258, n22257, n22256};
  // registerpackage:87
  assign n22268 = n22255 ? n22267 : dout_buffer;
  // registerpackage:81
  assign n22270 = bus_rst ? 1'b0 : n22266;
  // registerpackage:81
  assign n22273 = bus_rst ? 8'b00000000 : n22268;
  // registerpackage:102
  assign n22277 = din[0];
  // registerpackage:102
  assign n22278 = bus_adr == adri;
  // registerpackage:102
  assign n22279 = n22278 ? n22277 : 1'b0;
  // registerpackage:102
  assign n22281 = din[1];
  // registerpackage:102
  assign n22282 = bus_adr == adri;
  // registerpackage:102
  assign n22283 = n22282 ? n22281 : 1'b0;
  // registerpackage:102
  assign n22285 = din[2];
  // registerpackage:102
  assign n22286 = bus_adr == adri;
  // registerpackage:102
  assign n22287 = n22286 ? n22285 : 1'b0;
  // registerpackage:102
  assign n22289 = din[3];
  // registerpackage:102
  assign n22290 = bus_adr == adri;
  // registerpackage:102
  assign n22291 = n22290 ? n22289 : 1'b0;
  // registerpackage:102
  assign n22293 = din[4];
  // registerpackage:102
  assign n22294 = bus_adr == adri;
  // registerpackage:102
  assign n22295 = n22294 ? n22293 : 1'b0;
  // registerpackage:102
  assign n22297 = din[5];
  // registerpackage:102
  assign n22298 = bus_adr == adri;
  // registerpackage:102
  assign n22299 = n22298 ? n22297 : 1'b0;
  // registerpackage:102
  assign n22301 = din[6];
  // registerpackage:102
  assign n22302 = bus_adr == adri;
  // registerpackage:102
  assign n22303 = n22302 ? n22301 : 1'b0;
  // registerpackage:102
  assign n22305 = din[7];
  // registerpackage:102
  assign n22306 = bus_adr == adri;
  // registerpackage:102
  assign n22307 = n22306 ? n22305 : 1'b0;
  // registerpackage:58
  assign n22309 = {n22307, n22303, n22299, n22295, n22291, n22287, n22283, n22279};
  // registerpackage:77
  always @(posedge clk)
    n22310 <= n22270;
  initial
    n22310 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n22311 <= n22273;
  initial
    n22311 = 8'b00000000;
endmodule

module lynx_ereg_0_8b3173f05e
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n22186;
  wire n22187;
  wire n22188;
  wire n22189;
  wire n22190;
  wire n22191;
  wire n22192;
  wire n22193;
  wire n22194;
  wire n22195;
  wire n22198;
  wire [7:0] n22199;
  wire [7:0] n22200;
  wire n22202;
  wire [7:0] n22205;
  wire n22209;
  wire n22210;
  wire n22211;
  wire n22213;
  wire n22214;
  wire n22215;
  wire n22217;
  wire n22218;
  wire n22219;
  wire n22221;
  wire n22222;
  wire n22223;
  wire n22225;
  wire n22226;
  wire n22227;
  wire n22229;
  wire n22230;
  wire n22231;
  wire n22233;
  wire n22234;
  wire n22235;
  wire n22237;
  wire n22238;
  wire n22239;
  wire [7:0] n22241;
  reg n22242;
  reg [7:0] n22243;
  assign bus_dout = n22241; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n22242; //(module output)
  // registerpackage:67
  assign dout_buffer = n22243;
  // registerpackage:69
  assign adri = 9'b010010001;
  // registerpackage:87
  assign n22186 = bus_adr == adri;
  // registerpackage:87
  assign n22187 = bus_wren & n22186;
  // registerpackage:89
  assign n22188 = bus_din[0];
  // registerpackage:89
  assign n22189 = bus_din[1];
  // registerpackage:89
  assign n22190 = bus_din[2];
  // registerpackage:89
  assign n22191 = bus_din[3];
  // registerpackage:89
  assign n22192 = bus_din[4];
  // registerpackage:89
  assign n22193 = bus_din[5];
  // registerpackage:89
  assign n22194 = bus_din[6];
  // registerpackage:89
  assign n22195 = bus_din[7];
  // registerpackage:87
  assign n22198 = n22187 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n22199 = {n22195, n22194, n22193, n22192, n22191, n22190, n22189, n22188};
  // registerpackage:87
  assign n22200 = n22187 ? n22199 : dout_buffer;
  // registerpackage:81
  assign n22202 = bus_rst ? 1'b0 : n22198;
  // registerpackage:81
  assign n22205 = bus_rst ? 8'b00000000 : n22200;
  // registerpackage:102
  assign n22209 = din[0];
  // registerpackage:102
  assign n22210 = bus_adr == adri;
  // registerpackage:102
  assign n22211 = n22210 ? n22209 : 1'b0;
  // registerpackage:102
  assign n22213 = din[1];
  // registerpackage:102
  assign n22214 = bus_adr == adri;
  // registerpackage:102
  assign n22215 = n22214 ? n22213 : 1'b0;
  // registerpackage:102
  assign n22217 = din[2];
  // registerpackage:102
  assign n22218 = bus_adr == adri;
  // registerpackage:102
  assign n22219 = n22218 ? n22217 : 1'b0;
  // registerpackage:102
  assign n22221 = din[3];
  // registerpackage:102
  assign n22222 = bus_adr == adri;
  // registerpackage:102
  assign n22223 = n22222 ? n22221 : 1'b0;
  // registerpackage:102
  assign n22225 = din[4];
  // registerpackage:102
  assign n22226 = bus_adr == adri;
  // registerpackage:102
  assign n22227 = n22226 ? n22225 : 1'b0;
  // registerpackage:102
  assign n22229 = din[5];
  // registerpackage:102
  assign n22230 = bus_adr == adri;
  // registerpackage:102
  assign n22231 = n22230 ? n22229 : 1'b0;
  // registerpackage:102
  assign n22233 = din[6];
  // registerpackage:102
  assign n22234 = bus_adr == adri;
  // registerpackage:102
  assign n22235 = n22234 ? n22233 : 1'b0;
  // registerpackage:102
  assign n22237 = din[7];
  // registerpackage:102
  assign n22238 = bus_adr == adri;
  // registerpackage:102
  assign n22239 = n22238 ? n22237 : 1'b0;
  // registerpackage:58
  assign n22241 = {n22239, n22235, n22231, n22227, n22223, n22219, n22215, n22211};
  // registerpackage:77
  always @(posedge clk)
    n22242 <= n22202;
  initial
    n22242 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n22243 <= n22205;
  initial
    n22243 = 8'b00000000;
endmodule

module lynx_ereg_0_0b4a73a2b6
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n22118;
  wire n22119;
  wire n22120;
  wire n22121;
  wire n22122;
  wire n22123;
  wire n22124;
  wire n22125;
  wire n22126;
  wire n22127;
  wire n22130;
  wire [7:0] n22131;
  wire [7:0] n22132;
  wire n22134;
  wire [7:0] n22137;
  wire n22141;
  wire n22142;
  wire n22143;
  wire n22145;
  wire n22146;
  wire n22147;
  wire n22149;
  wire n22150;
  wire n22151;
  wire n22153;
  wire n22154;
  wire n22155;
  wire n22157;
  wire n22158;
  wire n22159;
  wire n22161;
  wire n22162;
  wire n22163;
  wire n22165;
  wire n22166;
  wire n22167;
  wire n22169;
  wire n22170;
  wire n22171;
  wire [7:0] n22173;
  reg n22174;
  reg [7:0] n22175;
  assign bus_dout = n22173; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n22174; //(module output)
  // registerpackage:67
  assign dout_buffer = n22175;
  // registerpackage:69
  assign adri = 9'b110010001;
  // registerpackage:87
  assign n22118 = bus_adr == adri;
  // registerpackage:87
  assign n22119 = bus_wren & n22118;
  // registerpackage:89
  assign n22120 = bus_din[0];
  // registerpackage:89
  assign n22121 = bus_din[1];
  // registerpackage:89
  assign n22122 = bus_din[2];
  // registerpackage:89
  assign n22123 = bus_din[3];
  // registerpackage:89
  assign n22124 = bus_din[4];
  // registerpackage:89
  assign n22125 = bus_din[5];
  // registerpackage:89
  assign n22126 = bus_din[6];
  // registerpackage:89
  assign n22127 = bus_din[7];
  // registerpackage:87
  assign n22130 = n22119 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n22131 = {n22127, n22126, n22125, n22124, n22123, n22122, n22121, n22120};
  // registerpackage:87
  assign n22132 = n22119 ? n22131 : dout_buffer;
  // registerpackage:81
  assign n22134 = bus_rst ? 1'b0 : n22130;
  // registerpackage:81
  assign n22137 = bus_rst ? 8'b00000000 : n22132;
  // registerpackage:102
  assign n22141 = din[0];
  // registerpackage:102
  assign n22142 = bus_adr == adri;
  // registerpackage:102
  assign n22143 = n22142 ? n22141 : 1'b0;
  // registerpackage:102
  assign n22145 = din[1];
  // registerpackage:102
  assign n22146 = bus_adr == adri;
  // registerpackage:102
  assign n22147 = n22146 ? n22145 : 1'b0;
  // registerpackage:102
  assign n22149 = din[2];
  // registerpackage:102
  assign n22150 = bus_adr == adri;
  // registerpackage:102
  assign n22151 = n22150 ? n22149 : 1'b0;
  // registerpackage:102
  assign n22153 = din[3];
  // registerpackage:102
  assign n22154 = bus_adr == adri;
  // registerpackage:102
  assign n22155 = n22154 ? n22153 : 1'b0;
  // registerpackage:102
  assign n22157 = din[4];
  // registerpackage:102
  assign n22158 = bus_adr == adri;
  // registerpackage:102
  assign n22159 = n22158 ? n22157 : 1'b0;
  // registerpackage:102
  assign n22161 = din[5];
  // registerpackage:102
  assign n22162 = bus_adr == adri;
  // registerpackage:102
  assign n22163 = n22162 ? n22161 : 1'b0;
  // registerpackage:102
  assign n22165 = din[6];
  // registerpackage:102
  assign n22166 = bus_adr == adri;
  // registerpackage:102
  assign n22167 = n22166 ? n22165 : 1'b0;
  // registerpackage:102
  assign n22169 = din[7];
  // registerpackage:102
  assign n22170 = bus_adr == adri;
  // registerpackage:102
  assign n22171 = n22170 ? n22169 : 1'b0;
  // registerpackage:58
  assign n22173 = {n22171, n22167, n22163, n22159, n22155, n22151, n22147, n22143};
  // registerpackage:77
  always @(posedge clk)
    n22174 <= n22134;
  initial
    n22174 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n22175 <= n22137;
  initial
    n22175 = 8'b00000000;
endmodule

module lynx_ereg_0_3953055869
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n22050;
  wire n22051;
  wire n22052;
  wire n22053;
  wire n22054;
  wire n22055;
  wire n22056;
  wire n22057;
  wire n22058;
  wire n22059;
  wire n22062;
  wire [7:0] n22063;
  wire [7:0] n22064;
  wire n22066;
  wire [7:0] n22069;
  wire n22073;
  wire n22074;
  wire n22075;
  wire n22077;
  wire n22078;
  wire n22079;
  wire n22081;
  wire n22082;
  wire n22083;
  wire n22085;
  wire n22086;
  wire n22087;
  wire n22089;
  wire n22090;
  wire n22091;
  wire n22093;
  wire n22094;
  wire n22095;
  wire n22097;
  wire n22098;
  wire n22099;
  wire n22101;
  wire n22102;
  wire n22103;
  wire [7:0] n22105;
  reg n22106;
  reg [7:0] n22107;
  assign bus_dout = n22105; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n22106; //(module output)
  // registerpackage:67
  assign dout_buffer = n22107;
  // registerpackage:69
  assign adri = 9'b010000010;
  // registerpackage:87
  assign n22050 = bus_adr == adri;
  // registerpackage:87
  assign n22051 = bus_wren & n22050;
  // registerpackage:89
  assign n22052 = bus_din[0];
  // registerpackage:89
  assign n22053 = bus_din[1];
  // registerpackage:89
  assign n22054 = bus_din[2];
  // registerpackage:89
  assign n22055 = bus_din[3];
  // registerpackage:89
  assign n22056 = bus_din[4];
  // registerpackage:89
  assign n22057 = bus_din[5];
  // registerpackage:89
  assign n22058 = bus_din[6];
  // registerpackage:89
  assign n22059 = bus_din[7];
  // registerpackage:87
  assign n22062 = n22051 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n22063 = {n22059, n22058, n22057, n22056, n22055, n22054, n22053, n22052};
  // registerpackage:87
  assign n22064 = n22051 ? n22063 : dout_buffer;
  // registerpackage:81
  assign n22066 = bus_rst ? 1'b0 : n22062;
  // registerpackage:81
  assign n22069 = bus_rst ? 8'b00000000 : n22064;
  // registerpackage:102
  assign n22073 = din[0];
  // registerpackage:102
  assign n22074 = bus_adr == adri;
  // registerpackage:102
  assign n22075 = n22074 ? n22073 : 1'b0;
  // registerpackage:102
  assign n22077 = din[1];
  // registerpackage:102
  assign n22078 = bus_adr == adri;
  // registerpackage:102
  assign n22079 = n22078 ? n22077 : 1'b0;
  // registerpackage:102
  assign n22081 = din[2];
  // registerpackage:102
  assign n22082 = bus_adr == adri;
  // registerpackage:102
  assign n22083 = n22082 ? n22081 : 1'b0;
  // registerpackage:102
  assign n22085 = din[3];
  // registerpackage:102
  assign n22086 = bus_adr == adri;
  // registerpackage:102
  assign n22087 = n22086 ? n22085 : 1'b0;
  // registerpackage:102
  assign n22089 = din[4];
  // registerpackage:102
  assign n22090 = bus_adr == adri;
  // registerpackage:102
  assign n22091 = n22090 ? n22089 : 1'b0;
  // registerpackage:102
  assign n22093 = din[5];
  // registerpackage:102
  assign n22094 = bus_adr == adri;
  // registerpackage:102
  assign n22095 = n22094 ? n22093 : 1'b0;
  // registerpackage:102
  assign n22097 = din[6];
  // registerpackage:102
  assign n22098 = bus_adr == adri;
  // registerpackage:102
  assign n22099 = n22098 ? n22097 : 1'b0;
  // registerpackage:102
  assign n22101 = din[7];
  // registerpackage:102
  assign n22102 = bus_adr == adri;
  // registerpackage:102
  assign n22103 = n22102 ? n22101 : 1'b0;
  // registerpackage:58
  assign n22105 = {n22103, n22099, n22095, n22091, n22087, n22083, n22079, n22075};
  // registerpackage:77
  always @(posedge clk)
    n22106 <= n22066;
  initial
    n22106 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n22107 <= n22069;
  initial
    n22107 = 8'b00000000;
endmodule

module lynx_ereg_0_517dc61984
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21982;
  wire n21983;
  wire n21984;
  wire n21985;
  wire n21986;
  wire n21987;
  wire n21988;
  wire n21989;
  wire n21990;
  wire n21991;
  wire n21994;
  wire [7:0] n21995;
  wire [7:0] n21996;
  wire n21998;
  wire [7:0] n22001;
  wire n22005;
  wire n22006;
  wire n22007;
  wire n22009;
  wire n22010;
  wire n22011;
  wire n22013;
  wire n22014;
  wire n22015;
  wire n22017;
  wire n22018;
  wire n22019;
  wire n22021;
  wire n22022;
  wire n22023;
  wire n22025;
  wire n22026;
  wire n22027;
  wire n22029;
  wire n22030;
  wire n22031;
  wire n22033;
  wire n22034;
  wire n22035;
  wire [7:0] n22037;
  reg n22038;
  reg [7:0] n22039;
  assign bus_dout = n22037; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n22038; //(module output)
  // registerpackage:67
  assign dout_buffer = n22039;
  // registerpackage:69
  assign adri = 9'b010000001;
  // registerpackage:87
  assign n21982 = bus_adr == adri;
  // registerpackage:87
  assign n21983 = bus_wren & n21982;
  // registerpackage:89
  assign n21984 = bus_din[0];
  // registerpackage:89
  assign n21985 = bus_din[1];
  // registerpackage:89
  assign n21986 = bus_din[2];
  // registerpackage:89
  assign n21987 = bus_din[3];
  // registerpackage:89
  assign n21988 = bus_din[4];
  // registerpackage:89
  assign n21989 = bus_din[5];
  // registerpackage:89
  assign n21990 = bus_din[6];
  // registerpackage:89
  assign n21991 = bus_din[7];
  // registerpackage:87
  assign n21994 = n21983 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21995 = {n21991, n21990, n21989, n21988, n21987, n21986, n21985, n21984};
  // registerpackage:87
  assign n21996 = n21983 ? n21995 : dout_buffer;
  // registerpackage:81
  assign n21998 = bus_rst ? 1'b0 : n21994;
  // registerpackage:81
  assign n22001 = bus_rst ? 8'b00000000 : n21996;
  // registerpackage:102
  assign n22005 = din[0];
  // registerpackage:102
  assign n22006 = bus_adr == adri;
  // registerpackage:102
  assign n22007 = n22006 ? n22005 : 1'b0;
  // registerpackage:102
  assign n22009 = din[1];
  // registerpackage:102
  assign n22010 = bus_adr == adri;
  // registerpackage:102
  assign n22011 = n22010 ? n22009 : 1'b0;
  // registerpackage:102
  assign n22013 = din[2];
  // registerpackage:102
  assign n22014 = bus_adr == adri;
  // registerpackage:102
  assign n22015 = n22014 ? n22013 : 1'b0;
  // registerpackage:102
  assign n22017 = din[3];
  // registerpackage:102
  assign n22018 = bus_adr == adri;
  // registerpackage:102
  assign n22019 = n22018 ? n22017 : 1'b0;
  // registerpackage:102
  assign n22021 = din[4];
  // registerpackage:102
  assign n22022 = bus_adr == adri;
  // registerpackage:102
  assign n22023 = n22022 ? n22021 : 1'b0;
  // registerpackage:102
  assign n22025 = din[5];
  // registerpackage:102
  assign n22026 = bus_adr == adri;
  // registerpackage:102
  assign n22027 = n22026 ? n22025 : 1'b0;
  // registerpackage:102
  assign n22029 = din[6];
  // registerpackage:102
  assign n22030 = bus_adr == adri;
  // registerpackage:102
  assign n22031 = n22030 ? n22029 : 1'b0;
  // registerpackage:102
  assign n22033 = din[7];
  // registerpackage:102
  assign n22034 = bus_adr == adri;
  // registerpackage:102
  assign n22035 = n22034 ? n22033 : 1'b0;
  // registerpackage:58
  assign n22037 = {n22035, n22031, n22027, n22023, n22019, n22015, n22011, n22007};
  // registerpackage:77
  always @(posedge clk)
    n22038 <= n21998;
  initial
    n22038 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n22039 <= n22001;
  initial
    n22039 = 8'b00000000;
endmodule

module lynx_ereg_0_26655752db
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21914;
  wire n21915;
  wire n21916;
  wire n21917;
  wire n21918;
  wire n21919;
  wire n21920;
  wire n21921;
  wire n21922;
  wire n21923;
  wire n21926;
  wire [7:0] n21927;
  wire [7:0] n21928;
  wire n21930;
  wire [7:0] n21933;
  wire n21937;
  wire n21938;
  wire n21939;
  wire n21941;
  wire n21942;
  wire n21943;
  wire n21945;
  wire n21946;
  wire n21947;
  wire n21949;
  wire n21950;
  wire n21951;
  wire n21953;
  wire n21954;
  wire n21955;
  wire n21957;
  wire n21958;
  wire n21959;
  wire n21961;
  wire n21962;
  wire n21963;
  wire n21965;
  wire n21966;
  wire n21967;
  wire [7:0] n21969;
  reg n21970;
  reg [7:0] n21971;
  assign bus_dout = n21969; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21970; //(module output)
  // registerpackage:67
  assign dout_buffer = n21971;
  // registerpackage:69
  assign adri = 9'b010000000;
  // registerpackage:87
  assign n21914 = bus_adr == adri;
  // registerpackage:87
  assign n21915 = bus_wren & n21914;
  // registerpackage:89
  assign n21916 = bus_din[0];
  // registerpackage:89
  assign n21917 = bus_din[1];
  // registerpackage:89
  assign n21918 = bus_din[2];
  // registerpackage:89
  assign n21919 = bus_din[3];
  // registerpackage:89
  assign n21920 = bus_din[4];
  // registerpackage:89
  assign n21921 = bus_din[5];
  // registerpackage:89
  assign n21922 = bus_din[6];
  // registerpackage:89
  assign n21923 = bus_din[7];
  // registerpackage:87
  assign n21926 = n21915 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21927 = {n21923, n21922, n21921, n21920, n21919, n21918, n21917, n21916};
  // registerpackage:87
  assign n21928 = n21915 ? n21927 : dout_buffer;
  // registerpackage:81
  assign n21930 = bus_rst ? 1'b0 : n21926;
  // registerpackage:81
  assign n21933 = bus_rst ? 8'b00000000 : n21928;
  // registerpackage:102
  assign n21937 = din[0];
  // registerpackage:102
  assign n21938 = bus_adr == adri;
  // registerpackage:102
  assign n21939 = n21938 ? n21937 : 1'b0;
  // registerpackage:102
  assign n21941 = din[1];
  // registerpackage:102
  assign n21942 = bus_adr == adri;
  // registerpackage:102
  assign n21943 = n21942 ? n21941 : 1'b0;
  // registerpackage:102
  assign n21945 = din[2];
  // registerpackage:102
  assign n21946 = bus_adr == adri;
  // registerpackage:102
  assign n21947 = n21946 ? n21945 : 1'b0;
  // registerpackage:102
  assign n21949 = din[3];
  // registerpackage:102
  assign n21950 = bus_adr == adri;
  // registerpackage:102
  assign n21951 = n21950 ? n21949 : 1'b0;
  // registerpackage:102
  assign n21953 = din[4];
  // registerpackage:102
  assign n21954 = bus_adr == adri;
  // registerpackage:102
  assign n21955 = n21954 ? n21953 : 1'b0;
  // registerpackage:102
  assign n21957 = din[5];
  // registerpackage:102
  assign n21958 = bus_adr == adri;
  // registerpackage:102
  assign n21959 = n21958 ? n21957 : 1'b0;
  // registerpackage:102
  assign n21961 = din[6];
  // registerpackage:102
  assign n21962 = bus_adr == adri;
  // registerpackage:102
  assign n21963 = n21962 ? n21961 : 1'b0;
  // registerpackage:102
  assign n21965 = din[7];
  // registerpackage:102
  assign n21966 = bus_adr == adri;
  // registerpackage:102
  assign n21967 = n21966 ? n21965 : 1'b0;
  // registerpackage:58
  assign n21969 = {n21967, n21963, n21959, n21955, n21951, n21947, n21943, n21939};
  // registerpackage:77
  always @(posedge clk)
    n21970 <= n21930;
  initial
    n21970 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21971 <= n21933;
  initial
    n21971 = 8'b00000000;
endmodule

module lynx_ereg_0_ef4fd19eda
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21846;
  wire n21847;
  wire n21848;
  wire n21849;
  wire n21850;
  wire n21851;
  wire n21852;
  wire n21853;
  wire n21854;
  wire n21855;
  wire n21858;
  wire [7:0] n21859;
  wire [7:0] n21860;
  wire n21862;
  wire [7:0] n21865;
  wire n21869;
  wire n21870;
  wire n21871;
  wire n21873;
  wire n21874;
  wire n21875;
  wire n21877;
  wire n21878;
  wire n21879;
  wire n21881;
  wire n21882;
  wire n21883;
  wire n21885;
  wire n21886;
  wire n21887;
  wire n21889;
  wire n21890;
  wire n21891;
  wire n21893;
  wire n21894;
  wire n21895;
  wire n21897;
  wire n21898;
  wire n21899;
  wire [7:0] n21901;
  reg n21902;
  reg [7:0] n21903;
  assign bus_dout = n21901; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21902; //(module output)
  // registerpackage:67
  assign dout_buffer = n21903;
  // registerpackage:69
  assign adri = 9'b000101111;
  // registerpackage:87
  assign n21846 = bus_adr == adri;
  // registerpackage:87
  assign n21847 = bus_wren & n21846;
  // registerpackage:89
  assign n21848 = bus_din[0];
  // registerpackage:89
  assign n21849 = bus_din[1];
  // registerpackage:89
  assign n21850 = bus_din[2];
  // registerpackage:89
  assign n21851 = bus_din[3];
  // registerpackage:89
  assign n21852 = bus_din[4];
  // registerpackage:89
  assign n21853 = bus_din[5];
  // registerpackage:89
  assign n21854 = bus_din[6];
  // registerpackage:89
  assign n21855 = bus_din[7];
  // registerpackage:87
  assign n21858 = n21847 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21859 = {n21855, n21854, n21853, n21852, n21851, n21850, n21849, n21848};
  // registerpackage:87
  assign n21860 = n21847 ? n21859 : dout_buffer;
  // registerpackage:81
  assign n21862 = bus_rst ? 1'b0 : n21858;
  // registerpackage:81
  assign n21865 = bus_rst ? 8'b00000000 : n21860;
  // registerpackage:102
  assign n21869 = din[0];
  // registerpackage:102
  assign n21870 = bus_adr == adri;
  // registerpackage:102
  assign n21871 = n21870 ? n21869 : 1'b0;
  // registerpackage:102
  assign n21873 = din[1];
  // registerpackage:102
  assign n21874 = bus_adr == adri;
  // registerpackage:102
  assign n21875 = n21874 ? n21873 : 1'b0;
  // registerpackage:102
  assign n21877 = din[2];
  // registerpackage:102
  assign n21878 = bus_adr == adri;
  // registerpackage:102
  assign n21879 = n21878 ? n21877 : 1'b0;
  // registerpackage:102
  assign n21881 = din[3];
  // registerpackage:102
  assign n21882 = bus_adr == adri;
  // registerpackage:102
  assign n21883 = n21882 ? n21881 : 1'b0;
  // registerpackage:102
  assign n21885 = din[4];
  // registerpackage:102
  assign n21886 = bus_adr == adri;
  // registerpackage:102
  assign n21887 = n21886 ? n21885 : 1'b0;
  // registerpackage:102
  assign n21889 = din[5];
  // registerpackage:102
  assign n21890 = bus_adr == adri;
  // registerpackage:102
  assign n21891 = n21890 ? n21889 : 1'b0;
  // registerpackage:102
  assign n21893 = din[6];
  // registerpackage:102
  assign n21894 = bus_adr == adri;
  // registerpackage:102
  assign n21895 = n21894 ? n21893 : 1'b0;
  // registerpackage:102
  assign n21897 = din[7];
  // registerpackage:102
  assign n21898 = bus_adr == adri;
  // registerpackage:102
  assign n21899 = n21898 ? n21897 : 1'b0;
  // registerpackage:58
  assign n21901 = {n21899, n21895, n21891, n21887, n21883, n21879, n21875, n21871};
  // registerpackage:77
  always @(posedge clk)
    n21902 <= n21862;
  initial
    n21902 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21903 <= n21865;
  initial
    n21903 = 8'b00000000;
endmodule

module lynx_ereg_0_5d9329869c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21778;
  wire n21779;
  wire n21780;
  wire n21781;
  wire n21782;
  wire n21783;
  wire n21784;
  wire n21785;
  wire n21786;
  wire n21787;
  wire n21790;
  wire [7:0] n21791;
  wire [7:0] n21792;
  wire n21794;
  wire [7:0] n21797;
  wire n21801;
  wire n21802;
  wire n21803;
  wire n21805;
  wire n21806;
  wire n21807;
  wire n21809;
  wire n21810;
  wire n21811;
  wire n21813;
  wire n21814;
  wire n21815;
  wire n21817;
  wire n21818;
  wire n21819;
  wire n21821;
  wire n21822;
  wire n21823;
  wire n21825;
  wire n21826;
  wire n21827;
  wire n21829;
  wire n21830;
  wire n21831;
  wire [7:0] n21833;
  reg n21834;
  reg [7:0] n21835;
  assign bus_dout = n21833; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21834; //(module output)
  // registerpackage:67
  assign dout_buffer = n21835;
  // registerpackage:69
  assign adri = 9'b000101110;
  // registerpackage:87
  assign n21778 = bus_adr == adri;
  // registerpackage:87
  assign n21779 = bus_wren & n21778;
  // registerpackage:89
  assign n21780 = bus_din[0];
  // registerpackage:89
  assign n21781 = bus_din[1];
  // registerpackage:89
  assign n21782 = bus_din[2];
  // registerpackage:89
  assign n21783 = bus_din[3];
  // registerpackage:89
  assign n21784 = bus_din[4];
  // registerpackage:89
  assign n21785 = bus_din[5];
  // registerpackage:89
  assign n21786 = bus_din[6];
  // registerpackage:89
  assign n21787 = bus_din[7];
  // registerpackage:87
  assign n21790 = n21779 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21791 = {n21787, n21786, n21785, n21784, n21783, n21782, n21781, n21780};
  // registerpackage:87
  assign n21792 = n21779 ? n21791 : dout_buffer;
  // registerpackage:81
  assign n21794 = bus_rst ? 1'b0 : n21790;
  // registerpackage:81
  assign n21797 = bus_rst ? 8'b00000000 : n21792;
  // registerpackage:102
  assign n21801 = din[0];
  // registerpackage:102
  assign n21802 = bus_adr == adri;
  // registerpackage:102
  assign n21803 = n21802 ? n21801 : 1'b0;
  // registerpackage:102
  assign n21805 = din[1];
  // registerpackage:102
  assign n21806 = bus_adr == adri;
  // registerpackage:102
  assign n21807 = n21806 ? n21805 : 1'b0;
  // registerpackage:102
  assign n21809 = din[2];
  // registerpackage:102
  assign n21810 = bus_adr == adri;
  // registerpackage:102
  assign n21811 = n21810 ? n21809 : 1'b0;
  // registerpackage:102
  assign n21813 = din[3];
  // registerpackage:102
  assign n21814 = bus_adr == adri;
  // registerpackage:102
  assign n21815 = n21814 ? n21813 : 1'b0;
  // registerpackage:102
  assign n21817 = din[4];
  // registerpackage:102
  assign n21818 = bus_adr == adri;
  // registerpackage:102
  assign n21819 = n21818 ? n21817 : 1'b0;
  // registerpackage:102
  assign n21821 = din[5];
  // registerpackage:102
  assign n21822 = bus_adr == adri;
  // registerpackage:102
  assign n21823 = n21822 ? n21821 : 1'b0;
  // registerpackage:102
  assign n21825 = din[6];
  // registerpackage:102
  assign n21826 = bus_adr == adri;
  // registerpackage:102
  assign n21827 = n21826 ? n21825 : 1'b0;
  // registerpackage:102
  assign n21829 = din[7];
  // registerpackage:102
  assign n21830 = bus_adr == adri;
  // registerpackage:102
  assign n21831 = n21830 ? n21829 : 1'b0;
  // registerpackage:58
  assign n21833 = {n21831, n21827, n21823, n21819, n21815, n21811, n21807, n21803};
  // registerpackage:77
  always @(posedge clk)
    n21834 <= n21794;
  initial
    n21834 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21835 <= n21797;
  initial
    n21835 = 8'b00000000;
endmodule

module lynx_ereg_0_639728f990
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21710;
  wire n21711;
  wire n21712;
  wire n21713;
  wire n21714;
  wire n21715;
  wire n21716;
  wire n21717;
  wire n21718;
  wire n21719;
  wire n21722;
  wire [7:0] n21723;
  wire [7:0] n21724;
  wire n21726;
  wire [7:0] n21729;
  wire n21733;
  wire n21734;
  wire n21735;
  wire n21737;
  wire n21738;
  wire n21739;
  wire n21741;
  wire n21742;
  wire n21743;
  wire n21745;
  wire n21746;
  wire n21747;
  wire n21749;
  wire n21750;
  wire n21751;
  wire n21753;
  wire n21754;
  wire n21755;
  wire n21757;
  wire n21758;
  wire n21759;
  wire n21761;
  wire n21762;
  wire n21763;
  wire [7:0] n21765;
  reg n21766;
  reg [7:0] n21767;
  assign bus_dout = n21765; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21766; //(module output)
  // registerpackage:67
  assign dout_buffer = n21767;
  // registerpackage:69
  assign adri = 9'b000101101;
  // registerpackage:87
  assign n21710 = bus_adr == adri;
  // registerpackage:87
  assign n21711 = bus_wren & n21710;
  // registerpackage:89
  assign n21712 = bus_din[0];
  // registerpackage:89
  assign n21713 = bus_din[1];
  // registerpackage:89
  assign n21714 = bus_din[2];
  // registerpackage:89
  assign n21715 = bus_din[3];
  // registerpackage:89
  assign n21716 = bus_din[4];
  // registerpackage:89
  assign n21717 = bus_din[5];
  // registerpackage:89
  assign n21718 = bus_din[6];
  // registerpackage:89
  assign n21719 = bus_din[7];
  // registerpackage:87
  assign n21722 = n21711 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21723 = {n21719, n21718, n21717, n21716, n21715, n21714, n21713, n21712};
  // registerpackage:87
  assign n21724 = n21711 ? n21723 : dout_buffer;
  // registerpackage:81
  assign n21726 = bus_rst ? 1'b0 : n21722;
  // registerpackage:81
  assign n21729 = bus_rst ? 8'b00000000 : n21724;
  // registerpackage:102
  assign n21733 = din[0];
  // registerpackage:102
  assign n21734 = bus_adr == adri;
  // registerpackage:102
  assign n21735 = n21734 ? n21733 : 1'b0;
  // registerpackage:102
  assign n21737 = din[1];
  // registerpackage:102
  assign n21738 = bus_adr == adri;
  // registerpackage:102
  assign n21739 = n21738 ? n21737 : 1'b0;
  // registerpackage:102
  assign n21741 = din[2];
  // registerpackage:102
  assign n21742 = bus_adr == adri;
  // registerpackage:102
  assign n21743 = n21742 ? n21741 : 1'b0;
  // registerpackage:102
  assign n21745 = din[3];
  // registerpackage:102
  assign n21746 = bus_adr == adri;
  // registerpackage:102
  assign n21747 = n21746 ? n21745 : 1'b0;
  // registerpackage:102
  assign n21749 = din[4];
  // registerpackage:102
  assign n21750 = bus_adr == adri;
  // registerpackage:102
  assign n21751 = n21750 ? n21749 : 1'b0;
  // registerpackage:102
  assign n21753 = din[5];
  // registerpackage:102
  assign n21754 = bus_adr == adri;
  // registerpackage:102
  assign n21755 = n21754 ? n21753 : 1'b0;
  // registerpackage:102
  assign n21757 = din[6];
  // registerpackage:102
  assign n21758 = bus_adr == adri;
  // registerpackage:102
  assign n21759 = n21758 ? n21757 : 1'b0;
  // registerpackage:102
  assign n21761 = din[7];
  // registerpackage:102
  assign n21762 = bus_adr == adri;
  // registerpackage:102
  assign n21763 = n21762 ? n21761 : 1'b0;
  // registerpackage:58
  assign n21765 = {n21763, n21759, n21755, n21751, n21747, n21743, n21739, n21735};
  // registerpackage:77
  always @(posedge clk)
    n21766 <= n21726;
  initial
    n21766 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21767 <= n21729;
  initial
    n21767 = 8'b00000000;
endmodule

module lynx_ereg_0_93d388cee5
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21642;
  wire n21643;
  wire n21644;
  wire n21645;
  wire n21646;
  wire n21647;
  wire n21648;
  wire n21649;
  wire n21650;
  wire n21651;
  wire n21654;
  wire [7:0] n21655;
  wire [7:0] n21656;
  wire n21658;
  wire [7:0] n21661;
  wire n21665;
  wire n21666;
  wire n21667;
  wire n21669;
  wire n21670;
  wire n21671;
  wire n21673;
  wire n21674;
  wire n21675;
  wire n21677;
  wire n21678;
  wire n21679;
  wire n21681;
  wire n21682;
  wire n21683;
  wire n21685;
  wire n21686;
  wire n21687;
  wire n21689;
  wire n21690;
  wire n21691;
  wire n21693;
  wire n21694;
  wire n21695;
  wire [7:0] n21697;
  reg n21698;
  reg [7:0] n21699;
  assign bus_dout = n21697; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21698; //(module output)
  // registerpackage:67
  assign dout_buffer = n21699;
  // registerpackage:69
  assign adri = 9'b000101100;
  // registerpackage:87
  assign n21642 = bus_adr == adri;
  // registerpackage:87
  assign n21643 = bus_wren & n21642;
  // registerpackage:89
  assign n21644 = bus_din[0];
  // registerpackage:89
  assign n21645 = bus_din[1];
  // registerpackage:89
  assign n21646 = bus_din[2];
  // registerpackage:89
  assign n21647 = bus_din[3];
  // registerpackage:89
  assign n21648 = bus_din[4];
  // registerpackage:89
  assign n21649 = bus_din[5];
  // registerpackage:89
  assign n21650 = bus_din[6];
  // registerpackage:89
  assign n21651 = bus_din[7];
  // registerpackage:87
  assign n21654 = n21643 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21655 = {n21651, n21650, n21649, n21648, n21647, n21646, n21645, n21644};
  // registerpackage:87
  assign n21656 = n21643 ? n21655 : dout_buffer;
  // registerpackage:81
  assign n21658 = bus_rst ? 1'b0 : n21654;
  // registerpackage:81
  assign n21661 = bus_rst ? 8'b00000000 : n21656;
  // registerpackage:102
  assign n21665 = din[0];
  // registerpackage:102
  assign n21666 = bus_adr == adri;
  // registerpackage:102
  assign n21667 = n21666 ? n21665 : 1'b0;
  // registerpackage:102
  assign n21669 = din[1];
  // registerpackage:102
  assign n21670 = bus_adr == adri;
  // registerpackage:102
  assign n21671 = n21670 ? n21669 : 1'b0;
  // registerpackage:102
  assign n21673 = din[2];
  // registerpackage:102
  assign n21674 = bus_adr == adri;
  // registerpackage:102
  assign n21675 = n21674 ? n21673 : 1'b0;
  // registerpackage:102
  assign n21677 = din[3];
  // registerpackage:102
  assign n21678 = bus_adr == adri;
  // registerpackage:102
  assign n21679 = n21678 ? n21677 : 1'b0;
  // registerpackage:102
  assign n21681 = din[4];
  // registerpackage:102
  assign n21682 = bus_adr == adri;
  // registerpackage:102
  assign n21683 = n21682 ? n21681 : 1'b0;
  // registerpackage:102
  assign n21685 = din[5];
  // registerpackage:102
  assign n21686 = bus_adr == adri;
  // registerpackage:102
  assign n21687 = n21686 ? n21685 : 1'b0;
  // registerpackage:102
  assign n21689 = din[6];
  // registerpackage:102
  assign n21690 = bus_adr == adri;
  // registerpackage:102
  assign n21691 = n21690 ? n21689 : 1'b0;
  // registerpackage:102
  assign n21693 = din[7];
  // registerpackage:102
  assign n21694 = bus_adr == adri;
  // registerpackage:102
  assign n21695 = n21694 ? n21693 : 1'b0;
  // registerpackage:58
  assign n21697 = {n21695, n21691, n21687, n21683, n21679, n21675, n21671, n21667};
  // registerpackage:77
  always @(posedge clk)
    n21698 <= n21658;
  initial
    n21698 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21699 <= n21661;
  initial
    n21699 = 8'b00000000;
endmodule

module lynx_ereg_0_27ebdaade7
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21574;
  wire n21575;
  wire n21576;
  wire n21577;
  wire n21578;
  wire n21579;
  wire n21580;
  wire n21581;
  wire n21582;
  wire n21583;
  wire n21586;
  wire [7:0] n21587;
  wire [7:0] n21588;
  wire n21590;
  wire [7:0] n21593;
  wire n21597;
  wire n21598;
  wire n21599;
  wire n21601;
  wire n21602;
  wire n21603;
  wire n21605;
  wire n21606;
  wire n21607;
  wire n21609;
  wire n21610;
  wire n21611;
  wire n21613;
  wire n21614;
  wire n21615;
  wire n21617;
  wire n21618;
  wire n21619;
  wire n21621;
  wire n21622;
  wire n21623;
  wire n21625;
  wire n21626;
  wire n21627;
  wire [7:0] n21629;
  reg n21630;
  reg [7:0] n21631;
  assign bus_dout = n21629; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21630; //(module output)
  // registerpackage:67
  assign dout_buffer = n21631;
  // registerpackage:69
  assign adri = 9'b000101011;
  // registerpackage:87
  assign n21574 = bus_adr == adri;
  // registerpackage:87
  assign n21575 = bus_wren & n21574;
  // registerpackage:89
  assign n21576 = bus_din[0];
  // registerpackage:89
  assign n21577 = bus_din[1];
  // registerpackage:89
  assign n21578 = bus_din[2];
  // registerpackage:89
  assign n21579 = bus_din[3];
  // registerpackage:89
  assign n21580 = bus_din[4];
  // registerpackage:89
  assign n21581 = bus_din[5];
  // registerpackage:89
  assign n21582 = bus_din[6];
  // registerpackage:89
  assign n21583 = bus_din[7];
  // registerpackage:87
  assign n21586 = n21575 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21587 = {n21583, n21582, n21581, n21580, n21579, n21578, n21577, n21576};
  // registerpackage:87
  assign n21588 = n21575 ? n21587 : dout_buffer;
  // registerpackage:81
  assign n21590 = bus_rst ? 1'b0 : n21586;
  // registerpackage:81
  assign n21593 = bus_rst ? 8'b00000000 : n21588;
  // registerpackage:102
  assign n21597 = din[0];
  // registerpackage:102
  assign n21598 = bus_adr == adri;
  // registerpackage:102
  assign n21599 = n21598 ? n21597 : 1'b0;
  // registerpackage:102
  assign n21601 = din[1];
  // registerpackage:102
  assign n21602 = bus_adr == adri;
  // registerpackage:102
  assign n21603 = n21602 ? n21601 : 1'b0;
  // registerpackage:102
  assign n21605 = din[2];
  // registerpackage:102
  assign n21606 = bus_adr == adri;
  // registerpackage:102
  assign n21607 = n21606 ? n21605 : 1'b0;
  // registerpackage:102
  assign n21609 = din[3];
  // registerpackage:102
  assign n21610 = bus_adr == adri;
  // registerpackage:102
  assign n21611 = n21610 ? n21609 : 1'b0;
  // registerpackage:102
  assign n21613 = din[4];
  // registerpackage:102
  assign n21614 = bus_adr == adri;
  // registerpackage:102
  assign n21615 = n21614 ? n21613 : 1'b0;
  // registerpackage:102
  assign n21617 = din[5];
  // registerpackage:102
  assign n21618 = bus_adr == adri;
  // registerpackage:102
  assign n21619 = n21618 ? n21617 : 1'b0;
  // registerpackage:102
  assign n21621 = din[6];
  // registerpackage:102
  assign n21622 = bus_adr == adri;
  // registerpackage:102
  assign n21623 = n21622 ? n21621 : 1'b0;
  // registerpackage:102
  assign n21625 = din[7];
  // registerpackage:102
  assign n21626 = bus_adr == adri;
  // registerpackage:102
  assign n21627 = n21626 ? n21625 : 1'b0;
  // registerpackage:58
  assign n21629 = {n21627, n21623, n21619, n21615, n21611, n21607, n21603, n21599};
  // registerpackage:77
  always @(posedge clk)
    n21630 <= n21590;
  initial
    n21630 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21631 <= n21593;
  initial
    n21631 = 8'b00000000;
endmodule

module lynx_ereg_0_8218e3fb47
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21506;
  wire n21507;
  wire n21508;
  wire n21509;
  wire n21510;
  wire n21511;
  wire n21512;
  wire n21513;
  wire n21514;
  wire n21515;
  wire n21518;
  wire [7:0] n21519;
  wire [7:0] n21520;
  wire n21522;
  wire [7:0] n21525;
  wire n21529;
  wire n21530;
  wire n21531;
  wire n21533;
  wire n21534;
  wire n21535;
  wire n21537;
  wire n21538;
  wire n21539;
  wire n21541;
  wire n21542;
  wire n21543;
  wire n21545;
  wire n21546;
  wire n21547;
  wire n21549;
  wire n21550;
  wire n21551;
  wire n21553;
  wire n21554;
  wire n21555;
  wire n21557;
  wire n21558;
  wire n21559;
  wire [7:0] n21561;
  reg n21562;
  reg [7:0] n21563;
  assign bus_dout = n21561; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21562; //(module output)
  // registerpackage:67
  assign dout_buffer = n21563;
  // registerpackage:69
  assign adri = 9'b000101010;
  // registerpackage:87
  assign n21506 = bus_adr == adri;
  // registerpackage:87
  assign n21507 = bus_wren & n21506;
  // registerpackage:89
  assign n21508 = bus_din[0];
  // registerpackage:89
  assign n21509 = bus_din[1];
  // registerpackage:89
  assign n21510 = bus_din[2];
  // registerpackage:89
  assign n21511 = bus_din[3];
  // registerpackage:89
  assign n21512 = bus_din[4];
  // registerpackage:89
  assign n21513 = bus_din[5];
  // registerpackage:89
  assign n21514 = bus_din[6];
  // registerpackage:89
  assign n21515 = bus_din[7];
  // registerpackage:87
  assign n21518 = n21507 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21519 = {n21515, n21514, n21513, n21512, n21511, n21510, n21509, n21508};
  // registerpackage:87
  assign n21520 = n21507 ? n21519 : dout_buffer;
  // registerpackage:81
  assign n21522 = bus_rst ? 1'b0 : n21518;
  // registerpackage:81
  assign n21525 = bus_rst ? 8'b00000000 : n21520;
  // registerpackage:102
  assign n21529 = din[0];
  // registerpackage:102
  assign n21530 = bus_adr == adri;
  // registerpackage:102
  assign n21531 = n21530 ? n21529 : 1'b0;
  // registerpackage:102
  assign n21533 = din[1];
  // registerpackage:102
  assign n21534 = bus_adr == adri;
  // registerpackage:102
  assign n21535 = n21534 ? n21533 : 1'b0;
  // registerpackage:102
  assign n21537 = din[2];
  // registerpackage:102
  assign n21538 = bus_adr == adri;
  // registerpackage:102
  assign n21539 = n21538 ? n21537 : 1'b0;
  // registerpackage:102
  assign n21541 = din[3];
  // registerpackage:102
  assign n21542 = bus_adr == adri;
  // registerpackage:102
  assign n21543 = n21542 ? n21541 : 1'b0;
  // registerpackage:102
  assign n21545 = din[4];
  // registerpackage:102
  assign n21546 = bus_adr == adri;
  // registerpackage:102
  assign n21547 = n21546 ? n21545 : 1'b0;
  // registerpackage:102
  assign n21549 = din[5];
  // registerpackage:102
  assign n21550 = bus_adr == adri;
  // registerpackage:102
  assign n21551 = n21550 ? n21549 : 1'b0;
  // registerpackage:102
  assign n21553 = din[6];
  // registerpackage:102
  assign n21554 = bus_adr == adri;
  // registerpackage:102
  assign n21555 = n21554 ? n21553 : 1'b0;
  // registerpackage:102
  assign n21557 = din[7];
  // registerpackage:102
  assign n21558 = bus_adr == adri;
  // registerpackage:102
  assign n21559 = n21558 ? n21557 : 1'b0;
  // registerpackage:58
  assign n21561 = {n21559, n21555, n21551, n21547, n21543, n21539, n21535, n21531};
  // registerpackage:77
  always @(posedge clk)
    n21562 <= n21522;
  initial
    n21562 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21563 <= n21525;
  initial
    n21563 = 8'b00000000;
endmodule

module lynx_ereg_0_14f305c0a8
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21438;
  wire n21439;
  wire n21440;
  wire n21441;
  wire n21442;
  wire n21443;
  wire n21444;
  wire n21445;
  wire n21446;
  wire n21447;
  wire n21450;
  wire [7:0] n21451;
  wire [7:0] n21452;
  wire n21454;
  wire [7:0] n21457;
  wire n21461;
  wire n21462;
  wire n21463;
  wire n21465;
  wire n21466;
  wire n21467;
  wire n21469;
  wire n21470;
  wire n21471;
  wire n21473;
  wire n21474;
  wire n21475;
  wire n21477;
  wire n21478;
  wire n21479;
  wire n21481;
  wire n21482;
  wire n21483;
  wire n21485;
  wire n21486;
  wire n21487;
  wire n21489;
  wire n21490;
  wire n21491;
  wire [7:0] n21493;
  reg n21494;
  reg [7:0] n21495;
  assign bus_dout = n21493; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21494; //(module output)
  // registerpackage:67
  assign dout_buffer = n21495;
  // registerpackage:69
  assign adri = 9'b000101001;
  // registerpackage:87
  assign n21438 = bus_adr == adri;
  // registerpackage:87
  assign n21439 = bus_wren & n21438;
  // registerpackage:89
  assign n21440 = bus_din[0];
  // registerpackage:89
  assign n21441 = bus_din[1];
  // registerpackage:89
  assign n21442 = bus_din[2];
  // registerpackage:89
  assign n21443 = bus_din[3];
  // registerpackage:89
  assign n21444 = bus_din[4];
  // registerpackage:89
  assign n21445 = bus_din[5];
  // registerpackage:89
  assign n21446 = bus_din[6];
  // registerpackage:89
  assign n21447 = bus_din[7];
  // registerpackage:87
  assign n21450 = n21439 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21451 = {n21447, n21446, n21445, n21444, n21443, n21442, n21441, n21440};
  // registerpackage:87
  assign n21452 = n21439 ? n21451 : dout_buffer;
  // registerpackage:81
  assign n21454 = bus_rst ? 1'b0 : n21450;
  // registerpackage:81
  assign n21457 = bus_rst ? 8'b00000000 : n21452;
  // registerpackage:102
  assign n21461 = din[0];
  // registerpackage:102
  assign n21462 = bus_adr == adri;
  // registerpackage:102
  assign n21463 = n21462 ? n21461 : 1'b0;
  // registerpackage:102
  assign n21465 = din[1];
  // registerpackage:102
  assign n21466 = bus_adr == adri;
  // registerpackage:102
  assign n21467 = n21466 ? n21465 : 1'b0;
  // registerpackage:102
  assign n21469 = din[2];
  // registerpackage:102
  assign n21470 = bus_adr == adri;
  // registerpackage:102
  assign n21471 = n21470 ? n21469 : 1'b0;
  // registerpackage:102
  assign n21473 = din[3];
  // registerpackage:102
  assign n21474 = bus_adr == adri;
  // registerpackage:102
  assign n21475 = n21474 ? n21473 : 1'b0;
  // registerpackage:102
  assign n21477 = din[4];
  // registerpackage:102
  assign n21478 = bus_adr == adri;
  // registerpackage:102
  assign n21479 = n21478 ? n21477 : 1'b0;
  // registerpackage:102
  assign n21481 = din[5];
  // registerpackage:102
  assign n21482 = bus_adr == adri;
  // registerpackage:102
  assign n21483 = n21482 ? n21481 : 1'b0;
  // registerpackage:102
  assign n21485 = din[6];
  // registerpackage:102
  assign n21486 = bus_adr == adri;
  // registerpackage:102
  assign n21487 = n21486 ? n21485 : 1'b0;
  // registerpackage:102
  assign n21489 = din[7];
  // registerpackage:102
  assign n21490 = bus_adr == adri;
  // registerpackage:102
  assign n21491 = n21490 ? n21489 : 1'b0;
  // registerpackage:58
  assign n21493 = {n21491, n21487, n21483, n21479, n21475, n21471, n21467, n21463};
  // registerpackage:77
  always @(posedge clk)
    n21494 <= n21454;
  initial
    n21494 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21495 <= n21457;
  initial
    n21495 = 8'b00000000;
endmodule

module lynx_ereg_0_3126079701
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21370;
  wire n21371;
  wire n21372;
  wire n21373;
  wire n21374;
  wire n21375;
  wire n21376;
  wire n21377;
  wire n21378;
  wire n21379;
  wire n21382;
  wire [7:0] n21383;
  wire [7:0] n21384;
  wire n21386;
  wire [7:0] n21389;
  wire n21393;
  wire n21394;
  wire n21395;
  wire n21397;
  wire n21398;
  wire n21399;
  wire n21401;
  wire n21402;
  wire n21403;
  wire n21405;
  wire n21406;
  wire n21407;
  wire n21409;
  wire n21410;
  wire n21411;
  wire n21413;
  wire n21414;
  wire n21415;
  wire n21417;
  wire n21418;
  wire n21419;
  wire n21421;
  wire n21422;
  wire n21423;
  wire [7:0] n21425;
  reg n21426;
  reg [7:0] n21427;
  assign bus_dout = n21425; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21426; //(module output)
  // registerpackage:67
  assign dout_buffer = n21427;
  // registerpackage:69
  assign adri = 9'b000101000;
  // registerpackage:87
  assign n21370 = bus_adr == adri;
  // registerpackage:87
  assign n21371 = bus_wren & n21370;
  // registerpackage:89
  assign n21372 = bus_din[0];
  // registerpackage:89
  assign n21373 = bus_din[1];
  // registerpackage:89
  assign n21374 = bus_din[2];
  // registerpackage:89
  assign n21375 = bus_din[3];
  // registerpackage:89
  assign n21376 = bus_din[4];
  // registerpackage:89
  assign n21377 = bus_din[5];
  // registerpackage:89
  assign n21378 = bus_din[6];
  // registerpackage:89
  assign n21379 = bus_din[7];
  // registerpackage:87
  assign n21382 = n21371 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21383 = {n21379, n21378, n21377, n21376, n21375, n21374, n21373, n21372};
  // registerpackage:87
  assign n21384 = n21371 ? n21383 : dout_buffer;
  // registerpackage:81
  assign n21386 = bus_rst ? 1'b0 : n21382;
  // registerpackage:81
  assign n21389 = bus_rst ? 8'b00000000 : n21384;
  // registerpackage:102
  assign n21393 = din[0];
  // registerpackage:102
  assign n21394 = bus_adr == adri;
  // registerpackage:102
  assign n21395 = n21394 ? n21393 : 1'b0;
  // registerpackage:102
  assign n21397 = din[1];
  // registerpackage:102
  assign n21398 = bus_adr == adri;
  // registerpackage:102
  assign n21399 = n21398 ? n21397 : 1'b0;
  // registerpackage:102
  assign n21401 = din[2];
  // registerpackage:102
  assign n21402 = bus_adr == adri;
  // registerpackage:102
  assign n21403 = n21402 ? n21401 : 1'b0;
  // registerpackage:102
  assign n21405 = din[3];
  // registerpackage:102
  assign n21406 = bus_adr == adri;
  // registerpackage:102
  assign n21407 = n21406 ? n21405 : 1'b0;
  // registerpackage:102
  assign n21409 = din[4];
  // registerpackage:102
  assign n21410 = bus_adr == adri;
  // registerpackage:102
  assign n21411 = n21410 ? n21409 : 1'b0;
  // registerpackage:102
  assign n21413 = din[5];
  // registerpackage:102
  assign n21414 = bus_adr == adri;
  // registerpackage:102
  assign n21415 = n21414 ? n21413 : 1'b0;
  // registerpackage:102
  assign n21417 = din[6];
  // registerpackage:102
  assign n21418 = bus_adr == adri;
  // registerpackage:102
  assign n21419 = n21418 ? n21417 : 1'b0;
  // registerpackage:102
  assign n21421 = din[7];
  // registerpackage:102
  assign n21422 = bus_adr == adri;
  // registerpackage:102
  assign n21423 = n21422 ? n21421 : 1'b0;
  // registerpackage:58
  assign n21425 = {n21423, n21419, n21415, n21411, n21407, n21403, n21399, n21395};
  // registerpackage:77
  always @(posedge clk)
    n21426 <= n21386;
  initial
    n21426 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21427 <= n21389;
  initial
    n21427 = 8'b00000000;
endmodule

module lynx_ereg_0_3acf1164b5
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21302;
  wire n21303;
  wire n21304;
  wire n21305;
  wire n21306;
  wire n21307;
  wire n21308;
  wire n21309;
  wire n21310;
  wire n21311;
  wire n21314;
  wire [7:0] n21315;
  wire [7:0] n21316;
  wire n21318;
  wire [7:0] n21321;
  wire n21325;
  wire n21326;
  wire n21327;
  wire n21329;
  wire n21330;
  wire n21331;
  wire n21333;
  wire n21334;
  wire n21335;
  wire n21337;
  wire n21338;
  wire n21339;
  wire n21341;
  wire n21342;
  wire n21343;
  wire n21345;
  wire n21346;
  wire n21347;
  wire n21349;
  wire n21350;
  wire n21351;
  wire n21353;
  wire n21354;
  wire n21355;
  wire [7:0] n21357;
  reg n21358;
  reg [7:0] n21359;
  assign bus_dout = n21357; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21358; //(module output)
  // registerpackage:67
  assign dout_buffer = n21359;
  // registerpackage:69
  assign adri = 9'b000100111;
  // registerpackage:87
  assign n21302 = bus_adr == adri;
  // registerpackage:87
  assign n21303 = bus_wren & n21302;
  // registerpackage:89
  assign n21304 = bus_din[0];
  // registerpackage:89
  assign n21305 = bus_din[1];
  // registerpackage:89
  assign n21306 = bus_din[2];
  // registerpackage:89
  assign n21307 = bus_din[3];
  // registerpackage:89
  assign n21308 = bus_din[4];
  // registerpackage:89
  assign n21309 = bus_din[5];
  // registerpackage:89
  assign n21310 = bus_din[6];
  // registerpackage:89
  assign n21311 = bus_din[7];
  // registerpackage:87
  assign n21314 = n21303 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21315 = {n21311, n21310, n21309, n21308, n21307, n21306, n21305, n21304};
  // registerpackage:87
  assign n21316 = n21303 ? n21315 : dout_buffer;
  // registerpackage:81
  assign n21318 = bus_rst ? 1'b0 : n21314;
  // registerpackage:81
  assign n21321 = bus_rst ? 8'b00000000 : n21316;
  // registerpackage:102
  assign n21325 = din[0];
  // registerpackage:102
  assign n21326 = bus_adr == adri;
  // registerpackage:102
  assign n21327 = n21326 ? n21325 : 1'b0;
  // registerpackage:102
  assign n21329 = din[1];
  // registerpackage:102
  assign n21330 = bus_adr == adri;
  // registerpackage:102
  assign n21331 = n21330 ? n21329 : 1'b0;
  // registerpackage:102
  assign n21333 = din[2];
  // registerpackage:102
  assign n21334 = bus_adr == adri;
  // registerpackage:102
  assign n21335 = n21334 ? n21333 : 1'b0;
  // registerpackage:102
  assign n21337 = din[3];
  // registerpackage:102
  assign n21338 = bus_adr == adri;
  // registerpackage:102
  assign n21339 = n21338 ? n21337 : 1'b0;
  // registerpackage:102
  assign n21341 = din[4];
  // registerpackage:102
  assign n21342 = bus_adr == adri;
  // registerpackage:102
  assign n21343 = n21342 ? n21341 : 1'b0;
  // registerpackage:102
  assign n21345 = din[5];
  // registerpackage:102
  assign n21346 = bus_adr == adri;
  // registerpackage:102
  assign n21347 = n21346 ? n21345 : 1'b0;
  // registerpackage:102
  assign n21349 = din[6];
  // registerpackage:102
  assign n21350 = bus_adr == adri;
  // registerpackage:102
  assign n21351 = n21350 ? n21349 : 1'b0;
  // registerpackage:102
  assign n21353 = din[7];
  // registerpackage:102
  assign n21354 = bus_adr == adri;
  // registerpackage:102
  assign n21355 = n21354 ? n21353 : 1'b0;
  // registerpackage:58
  assign n21357 = {n21355, n21351, n21347, n21343, n21339, n21335, n21331, n21327};
  // registerpackage:77
  always @(posedge clk)
    n21358 <= n21318;
  initial
    n21358 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21359 <= n21321;
  initial
    n21359 = 8'b00000000;
endmodule

module lynx_ereg_0_4cd569076a
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21234;
  wire n21235;
  wire n21236;
  wire n21237;
  wire n21238;
  wire n21239;
  wire n21240;
  wire n21241;
  wire n21242;
  wire n21243;
  wire n21246;
  wire [7:0] n21247;
  wire [7:0] n21248;
  wire n21250;
  wire [7:0] n21253;
  wire n21257;
  wire n21258;
  wire n21259;
  wire n21261;
  wire n21262;
  wire n21263;
  wire n21265;
  wire n21266;
  wire n21267;
  wire n21269;
  wire n21270;
  wire n21271;
  wire n21273;
  wire n21274;
  wire n21275;
  wire n21277;
  wire n21278;
  wire n21279;
  wire n21281;
  wire n21282;
  wire n21283;
  wire n21285;
  wire n21286;
  wire n21287;
  wire [7:0] n21289;
  reg n21290;
  reg [7:0] n21291;
  assign bus_dout = n21289; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21290; //(module output)
  // registerpackage:67
  assign dout_buffer = n21291;
  // registerpackage:69
  assign adri = 9'b000100110;
  // registerpackage:87
  assign n21234 = bus_adr == adri;
  // registerpackage:87
  assign n21235 = bus_wren & n21234;
  // registerpackage:89
  assign n21236 = bus_din[0];
  // registerpackage:89
  assign n21237 = bus_din[1];
  // registerpackage:89
  assign n21238 = bus_din[2];
  // registerpackage:89
  assign n21239 = bus_din[3];
  // registerpackage:89
  assign n21240 = bus_din[4];
  // registerpackage:89
  assign n21241 = bus_din[5];
  // registerpackage:89
  assign n21242 = bus_din[6];
  // registerpackage:89
  assign n21243 = bus_din[7];
  // registerpackage:87
  assign n21246 = n21235 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21247 = {n21243, n21242, n21241, n21240, n21239, n21238, n21237, n21236};
  // registerpackage:87
  assign n21248 = n21235 ? n21247 : dout_buffer;
  // registerpackage:81
  assign n21250 = bus_rst ? 1'b0 : n21246;
  // registerpackage:81
  assign n21253 = bus_rst ? 8'b00000000 : n21248;
  // registerpackage:102
  assign n21257 = din[0];
  // registerpackage:102
  assign n21258 = bus_adr == adri;
  // registerpackage:102
  assign n21259 = n21258 ? n21257 : 1'b0;
  // registerpackage:102
  assign n21261 = din[1];
  // registerpackage:102
  assign n21262 = bus_adr == adri;
  // registerpackage:102
  assign n21263 = n21262 ? n21261 : 1'b0;
  // registerpackage:102
  assign n21265 = din[2];
  // registerpackage:102
  assign n21266 = bus_adr == adri;
  // registerpackage:102
  assign n21267 = n21266 ? n21265 : 1'b0;
  // registerpackage:102
  assign n21269 = din[3];
  // registerpackage:102
  assign n21270 = bus_adr == adri;
  // registerpackage:102
  assign n21271 = n21270 ? n21269 : 1'b0;
  // registerpackage:102
  assign n21273 = din[4];
  // registerpackage:102
  assign n21274 = bus_adr == adri;
  // registerpackage:102
  assign n21275 = n21274 ? n21273 : 1'b0;
  // registerpackage:102
  assign n21277 = din[5];
  // registerpackage:102
  assign n21278 = bus_adr == adri;
  // registerpackage:102
  assign n21279 = n21278 ? n21277 : 1'b0;
  // registerpackage:102
  assign n21281 = din[6];
  // registerpackage:102
  assign n21282 = bus_adr == adri;
  // registerpackage:102
  assign n21283 = n21282 ? n21281 : 1'b0;
  // registerpackage:102
  assign n21285 = din[7];
  // registerpackage:102
  assign n21286 = bus_adr == adri;
  // registerpackage:102
  assign n21287 = n21286 ? n21285 : 1'b0;
  // registerpackage:58
  assign n21289 = {n21287, n21283, n21279, n21275, n21271, n21267, n21263, n21259};
  // registerpackage:77
  always @(posedge clk)
    n21290 <= n21250;
  initial
    n21290 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21291 <= n21253;
  initial
    n21291 = 8'b00000000;
endmodule

module lynx_ereg_0_c8404ba77f
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21166;
  wire n21167;
  wire n21168;
  wire n21169;
  wire n21170;
  wire n21171;
  wire n21172;
  wire n21173;
  wire n21174;
  wire n21175;
  wire n21178;
  wire [7:0] n21179;
  wire [7:0] n21180;
  wire n21182;
  wire [7:0] n21185;
  wire n21189;
  wire n21190;
  wire n21191;
  wire n21193;
  wire n21194;
  wire n21195;
  wire n21197;
  wire n21198;
  wire n21199;
  wire n21201;
  wire n21202;
  wire n21203;
  wire n21205;
  wire n21206;
  wire n21207;
  wire n21209;
  wire n21210;
  wire n21211;
  wire n21213;
  wire n21214;
  wire n21215;
  wire n21217;
  wire n21218;
  wire n21219;
  wire [7:0] n21221;
  reg n21222;
  reg [7:0] n21223;
  assign bus_dout = n21221; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21222; //(module output)
  // registerpackage:67
  assign dout_buffer = n21223;
  // registerpackage:69
  assign adri = 9'b000100101;
  // registerpackage:87
  assign n21166 = bus_adr == adri;
  // registerpackage:87
  assign n21167 = bus_wren & n21166;
  // registerpackage:89
  assign n21168 = bus_din[0];
  // registerpackage:89
  assign n21169 = bus_din[1];
  // registerpackage:89
  assign n21170 = bus_din[2];
  // registerpackage:89
  assign n21171 = bus_din[3];
  // registerpackage:89
  assign n21172 = bus_din[4];
  // registerpackage:89
  assign n21173 = bus_din[5];
  // registerpackage:89
  assign n21174 = bus_din[6];
  // registerpackage:89
  assign n21175 = bus_din[7];
  // registerpackage:87
  assign n21178 = n21167 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21179 = {n21175, n21174, n21173, n21172, n21171, n21170, n21169, n21168};
  // registerpackage:87
  assign n21180 = n21167 ? n21179 : dout_buffer;
  // registerpackage:81
  assign n21182 = bus_rst ? 1'b0 : n21178;
  // registerpackage:81
  assign n21185 = bus_rst ? 8'b00000000 : n21180;
  // registerpackage:102
  assign n21189 = din[0];
  // registerpackage:102
  assign n21190 = bus_adr == adri;
  // registerpackage:102
  assign n21191 = n21190 ? n21189 : 1'b0;
  // registerpackage:102
  assign n21193 = din[1];
  // registerpackage:102
  assign n21194 = bus_adr == adri;
  // registerpackage:102
  assign n21195 = n21194 ? n21193 : 1'b0;
  // registerpackage:102
  assign n21197 = din[2];
  // registerpackage:102
  assign n21198 = bus_adr == adri;
  // registerpackage:102
  assign n21199 = n21198 ? n21197 : 1'b0;
  // registerpackage:102
  assign n21201 = din[3];
  // registerpackage:102
  assign n21202 = bus_adr == adri;
  // registerpackage:102
  assign n21203 = n21202 ? n21201 : 1'b0;
  // registerpackage:102
  assign n21205 = din[4];
  // registerpackage:102
  assign n21206 = bus_adr == adri;
  // registerpackage:102
  assign n21207 = n21206 ? n21205 : 1'b0;
  // registerpackage:102
  assign n21209 = din[5];
  // registerpackage:102
  assign n21210 = bus_adr == adri;
  // registerpackage:102
  assign n21211 = n21210 ? n21209 : 1'b0;
  // registerpackage:102
  assign n21213 = din[6];
  // registerpackage:102
  assign n21214 = bus_adr == adri;
  // registerpackage:102
  assign n21215 = n21214 ? n21213 : 1'b0;
  // registerpackage:102
  assign n21217 = din[7];
  // registerpackage:102
  assign n21218 = bus_adr == adri;
  // registerpackage:102
  assign n21219 = n21218 ? n21217 : 1'b0;
  // registerpackage:58
  assign n21221 = {n21219, n21215, n21211, n21207, n21203, n21199, n21195, n21191};
  // registerpackage:77
  always @(posedge clk)
    n21222 <= n21182;
  initial
    n21222 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21223 <= n21185;
  initial
    n21223 = 8'b00000000;
endmodule

module lynx_ereg_0_b3eb17cd1e
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21098;
  wire n21099;
  wire n21100;
  wire n21101;
  wire n21102;
  wire n21103;
  wire n21104;
  wire n21105;
  wire n21106;
  wire n21107;
  wire n21110;
  wire [7:0] n21111;
  wire [7:0] n21112;
  wire n21114;
  wire [7:0] n21117;
  wire n21121;
  wire n21122;
  wire n21123;
  wire n21125;
  wire n21126;
  wire n21127;
  wire n21129;
  wire n21130;
  wire n21131;
  wire n21133;
  wire n21134;
  wire n21135;
  wire n21137;
  wire n21138;
  wire n21139;
  wire n21141;
  wire n21142;
  wire n21143;
  wire n21145;
  wire n21146;
  wire n21147;
  wire n21149;
  wire n21150;
  wire n21151;
  wire [7:0] n21153;
  reg n21154;
  reg [7:0] n21155;
  assign bus_dout = n21153; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21154; //(module output)
  // registerpackage:67
  assign dout_buffer = n21155;
  // registerpackage:69
  assign adri = 9'b000100100;
  // registerpackage:87
  assign n21098 = bus_adr == adri;
  // registerpackage:87
  assign n21099 = bus_wren & n21098;
  // registerpackage:89
  assign n21100 = bus_din[0];
  // registerpackage:89
  assign n21101 = bus_din[1];
  // registerpackage:89
  assign n21102 = bus_din[2];
  // registerpackage:89
  assign n21103 = bus_din[3];
  // registerpackage:89
  assign n21104 = bus_din[4];
  // registerpackage:89
  assign n21105 = bus_din[5];
  // registerpackage:89
  assign n21106 = bus_din[6];
  // registerpackage:89
  assign n21107 = bus_din[7];
  // registerpackage:87
  assign n21110 = n21099 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21111 = {n21107, n21106, n21105, n21104, n21103, n21102, n21101, n21100};
  // registerpackage:87
  assign n21112 = n21099 ? n21111 : dout_buffer;
  // registerpackage:81
  assign n21114 = bus_rst ? 1'b0 : n21110;
  // registerpackage:81
  assign n21117 = bus_rst ? 8'b00000000 : n21112;
  // registerpackage:102
  assign n21121 = din[0];
  // registerpackage:102
  assign n21122 = bus_adr == adri;
  // registerpackage:102
  assign n21123 = n21122 ? n21121 : 1'b0;
  // registerpackage:102
  assign n21125 = din[1];
  // registerpackage:102
  assign n21126 = bus_adr == adri;
  // registerpackage:102
  assign n21127 = n21126 ? n21125 : 1'b0;
  // registerpackage:102
  assign n21129 = din[2];
  // registerpackage:102
  assign n21130 = bus_adr == adri;
  // registerpackage:102
  assign n21131 = n21130 ? n21129 : 1'b0;
  // registerpackage:102
  assign n21133 = din[3];
  // registerpackage:102
  assign n21134 = bus_adr == adri;
  // registerpackage:102
  assign n21135 = n21134 ? n21133 : 1'b0;
  // registerpackage:102
  assign n21137 = din[4];
  // registerpackage:102
  assign n21138 = bus_adr == adri;
  // registerpackage:102
  assign n21139 = n21138 ? n21137 : 1'b0;
  // registerpackage:102
  assign n21141 = din[5];
  // registerpackage:102
  assign n21142 = bus_adr == adri;
  // registerpackage:102
  assign n21143 = n21142 ? n21141 : 1'b0;
  // registerpackage:102
  assign n21145 = din[6];
  // registerpackage:102
  assign n21146 = bus_adr == adri;
  // registerpackage:102
  assign n21147 = n21146 ? n21145 : 1'b0;
  // registerpackage:102
  assign n21149 = din[7];
  // registerpackage:102
  assign n21150 = bus_adr == adri;
  // registerpackage:102
  assign n21151 = n21150 ? n21149 : 1'b0;
  // registerpackage:58
  assign n21153 = {n21151, n21147, n21143, n21139, n21135, n21131, n21127, n21123};
  // registerpackage:77
  always @(posedge clk)
    n21154 <= n21114;
  initial
    n21154 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21155 <= n21117;
  initial
    n21155 = 8'b00000000;
endmodule

module lynx_ereg_0_4c6702db9b
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n21030;
  wire n21031;
  wire n21032;
  wire n21033;
  wire n21034;
  wire n21035;
  wire n21036;
  wire n21037;
  wire n21038;
  wire n21039;
  wire n21042;
  wire [7:0] n21043;
  wire [7:0] n21044;
  wire n21046;
  wire [7:0] n21049;
  wire n21053;
  wire n21054;
  wire n21055;
  wire n21057;
  wire n21058;
  wire n21059;
  wire n21061;
  wire n21062;
  wire n21063;
  wire n21065;
  wire n21066;
  wire n21067;
  wire n21069;
  wire n21070;
  wire n21071;
  wire n21073;
  wire n21074;
  wire n21075;
  wire n21077;
  wire n21078;
  wire n21079;
  wire n21081;
  wire n21082;
  wire n21083;
  wire [7:0] n21085;
  reg n21086;
  reg [7:0] n21087;
  assign bus_dout = n21085; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21086; //(module output)
  // registerpackage:67
  assign dout_buffer = n21087;
  // registerpackage:69
  assign adri = 9'b000100011;
  // registerpackage:87
  assign n21030 = bus_adr == adri;
  // registerpackage:87
  assign n21031 = bus_wren & n21030;
  // registerpackage:89
  assign n21032 = bus_din[0];
  // registerpackage:89
  assign n21033 = bus_din[1];
  // registerpackage:89
  assign n21034 = bus_din[2];
  // registerpackage:89
  assign n21035 = bus_din[3];
  // registerpackage:89
  assign n21036 = bus_din[4];
  // registerpackage:89
  assign n21037 = bus_din[5];
  // registerpackage:89
  assign n21038 = bus_din[6];
  // registerpackage:89
  assign n21039 = bus_din[7];
  // registerpackage:87
  assign n21042 = n21031 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n21043 = {n21039, n21038, n21037, n21036, n21035, n21034, n21033, n21032};
  // registerpackage:87
  assign n21044 = n21031 ? n21043 : dout_buffer;
  // registerpackage:81
  assign n21046 = bus_rst ? 1'b0 : n21042;
  // registerpackage:81
  assign n21049 = bus_rst ? 8'b00000000 : n21044;
  // registerpackage:102
  assign n21053 = din[0];
  // registerpackage:102
  assign n21054 = bus_adr == adri;
  // registerpackage:102
  assign n21055 = n21054 ? n21053 : 1'b0;
  // registerpackage:102
  assign n21057 = din[1];
  // registerpackage:102
  assign n21058 = bus_adr == adri;
  // registerpackage:102
  assign n21059 = n21058 ? n21057 : 1'b0;
  // registerpackage:102
  assign n21061 = din[2];
  // registerpackage:102
  assign n21062 = bus_adr == adri;
  // registerpackage:102
  assign n21063 = n21062 ? n21061 : 1'b0;
  // registerpackage:102
  assign n21065 = din[3];
  // registerpackage:102
  assign n21066 = bus_adr == adri;
  // registerpackage:102
  assign n21067 = n21066 ? n21065 : 1'b0;
  // registerpackage:102
  assign n21069 = din[4];
  // registerpackage:102
  assign n21070 = bus_adr == adri;
  // registerpackage:102
  assign n21071 = n21070 ? n21069 : 1'b0;
  // registerpackage:102
  assign n21073 = din[5];
  // registerpackage:102
  assign n21074 = bus_adr == adri;
  // registerpackage:102
  assign n21075 = n21074 ? n21073 : 1'b0;
  // registerpackage:102
  assign n21077 = din[6];
  // registerpackage:102
  assign n21078 = bus_adr == adri;
  // registerpackage:102
  assign n21079 = n21078 ? n21077 : 1'b0;
  // registerpackage:102
  assign n21081 = din[7];
  // registerpackage:102
  assign n21082 = bus_adr == adri;
  // registerpackage:102
  assign n21083 = n21082 ? n21081 : 1'b0;
  // registerpackage:58
  assign n21085 = {n21083, n21079, n21075, n21071, n21067, n21063, n21059, n21055};
  // registerpackage:77
  always @(posedge clk)
    n21086 <= n21046;
  initial
    n21086 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21087 <= n21049;
  initial
    n21087 = 8'b00000000;
endmodule

module lynx_ereg_0_72b6b0ae75
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20962;
  wire n20963;
  wire n20964;
  wire n20965;
  wire n20966;
  wire n20967;
  wire n20968;
  wire n20969;
  wire n20970;
  wire n20971;
  wire n20974;
  wire [7:0] n20975;
  wire [7:0] n20976;
  wire n20978;
  wire [7:0] n20981;
  wire n20985;
  wire n20986;
  wire n20987;
  wire n20989;
  wire n20990;
  wire n20991;
  wire n20993;
  wire n20994;
  wire n20995;
  wire n20997;
  wire n20998;
  wire n20999;
  wire n21001;
  wire n21002;
  wire n21003;
  wire n21005;
  wire n21006;
  wire n21007;
  wire n21009;
  wire n21010;
  wire n21011;
  wire n21013;
  wire n21014;
  wire n21015;
  wire [7:0] n21017;
  reg n21018;
  reg [7:0] n21019;
  assign bus_dout = n21017; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n21018; //(module output)
  // registerpackage:67
  assign dout_buffer = n21019;
  // registerpackage:69
  assign adri = 9'b000100010;
  // registerpackage:87
  assign n20962 = bus_adr == adri;
  // registerpackage:87
  assign n20963 = bus_wren & n20962;
  // registerpackage:89
  assign n20964 = bus_din[0];
  // registerpackage:89
  assign n20965 = bus_din[1];
  // registerpackage:89
  assign n20966 = bus_din[2];
  // registerpackage:89
  assign n20967 = bus_din[3];
  // registerpackage:89
  assign n20968 = bus_din[4];
  // registerpackage:89
  assign n20969 = bus_din[5];
  // registerpackage:89
  assign n20970 = bus_din[6];
  // registerpackage:89
  assign n20971 = bus_din[7];
  // registerpackage:87
  assign n20974 = n20963 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20975 = {n20971, n20970, n20969, n20968, n20967, n20966, n20965, n20964};
  // registerpackage:87
  assign n20976 = n20963 ? n20975 : dout_buffer;
  // registerpackage:81
  assign n20978 = bus_rst ? 1'b0 : n20974;
  // registerpackage:81
  assign n20981 = bus_rst ? 8'b00000000 : n20976;
  // registerpackage:102
  assign n20985 = din[0];
  // registerpackage:102
  assign n20986 = bus_adr == adri;
  // registerpackage:102
  assign n20987 = n20986 ? n20985 : 1'b0;
  // registerpackage:102
  assign n20989 = din[1];
  // registerpackage:102
  assign n20990 = bus_adr == adri;
  // registerpackage:102
  assign n20991 = n20990 ? n20989 : 1'b0;
  // registerpackage:102
  assign n20993 = din[2];
  // registerpackage:102
  assign n20994 = bus_adr == adri;
  // registerpackage:102
  assign n20995 = n20994 ? n20993 : 1'b0;
  // registerpackage:102
  assign n20997 = din[3];
  // registerpackage:102
  assign n20998 = bus_adr == adri;
  // registerpackage:102
  assign n20999 = n20998 ? n20997 : 1'b0;
  // registerpackage:102
  assign n21001 = din[4];
  // registerpackage:102
  assign n21002 = bus_adr == adri;
  // registerpackage:102
  assign n21003 = n21002 ? n21001 : 1'b0;
  // registerpackage:102
  assign n21005 = din[5];
  // registerpackage:102
  assign n21006 = bus_adr == adri;
  // registerpackage:102
  assign n21007 = n21006 ? n21005 : 1'b0;
  // registerpackage:102
  assign n21009 = din[6];
  // registerpackage:102
  assign n21010 = bus_adr == adri;
  // registerpackage:102
  assign n21011 = n21010 ? n21009 : 1'b0;
  // registerpackage:102
  assign n21013 = din[7];
  // registerpackage:102
  assign n21014 = bus_adr == adri;
  // registerpackage:102
  assign n21015 = n21014 ? n21013 : 1'b0;
  // registerpackage:58
  assign n21017 = {n21015, n21011, n21007, n21003, n20999, n20995, n20991, n20987};
  // registerpackage:77
  always @(posedge clk)
    n21018 <= n20978;
  initial
    n21018 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n21019 <= n20981;
  initial
    n21019 = 8'b00000000;
endmodule

module lynx_ereg_0_a7e88a48e2
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20894;
  wire n20895;
  wire n20896;
  wire n20897;
  wire n20898;
  wire n20899;
  wire n20900;
  wire n20901;
  wire n20902;
  wire n20903;
  wire n20906;
  wire [7:0] n20907;
  wire [7:0] n20908;
  wire n20910;
  wire [7:0] n20913;
  wire n20917;
  wire n20918;
  wire n20919;
  wire n20921;
  wire n20922;
  wire n20923;
  wire n20925;
  wire n20926;
  wire n20927;
  wire n20929;
  wire n20930;
  wire n20931;
  wire n20933;
  wire n20934;
  wire n20935;
  wire n20937;
  wire n20938;
  wire n20939;
  wire n20941;
  wire n20942;
  wire n20943;
  wire n20945;
  wire n20946;
  wire n20947;
  wire [7:0] n20949;
  reg n20950;
  reg [7:0] n20951;
  assign bus_dout = n20949; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20950; //(module output)
  // registerpackage:67
  assign dout_buffer = n20951;
  // registerpackage:69
  assign adri = 9'b000100001;
  // registerpackage:87
  assign n20894 = bus_adr == adri;
  // registerpackage:87
  assign n20895 = bus_wren & n20894;
  // registerpackage:89
  assign n20896 = bus_din[0];
  // registerpackage:89
  assign n20897 = bus_din[1];
  // registerpackage:89
  assign n20898 = bus_din[2];
  // registerpackage:89
  assign n20899 = bus_din[3];
  // registerpackage:89
  assign n20900 = bus_din[4];
  // registerpackage:89
  assign n20901 = bus_din[5];
  // registerpackage:89
  assign n20902 = bus_din[6];
  // registerpackage:89
  assign n20903 = bus_din[7];
  // registerpackage:87
  assign n20906 = n20895 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20907 = {n20903, n20902, n20901, n20900, n20899, n20898, n20897, n20896};
  // registerpackage:87
  assign n20908 = n20895 ? n20907 : dout_buffer;
  // registerpackage:81
  assign n20910 = bus_rst ? 1'b0 : n20906;
  // registerpackage:81
  assign n20913 = bus_rst ? 8'b00000000 : n20908;
  // registerpackage:102
  assign n20917 = din[0];
  // registerpackage:102
  assign n20918 = bus_adr == adri;
  // registerpackage:102
  assign n20919 = n20918 ? n20917 : 1'b0;
  // registerpackage:102
  assign n20921 = din[1];
  // registerpackage:102
  assign n20922 = bus_adr == adri;
  // registerpackage:102
  assign n20923 = n20922 ? n20921 : 1'b0;
  // registerpackage:102
  assign n20925 = din[2];
  // registerpackage:102
  assign n20926 = bus_adr == adri;
  // registerpackage:102
  assign n20927 = n20926 ? n20925 : 1'b0;
  // registerpackage:102
  assign n20929 = din[3];
  // registerpackage:102
  assign n20930 = bus_adr == adri;
  // registerpackage:102
  assign n20931 = n20930 ? n20929 : 1'b0;
  // registerpackage:102
  assign n20933 = din[4];
  // registerpackage:102
  assign n20934 = bus_adr == adri;
  // registerpackage:102
  assign n20935 = n20934 ? n20933 : 1'b0;
  // registerpackage:102
  assign n20937 = din[5];
  // registerpackage:102
  assign n20938 = bus_adr == adri;
  // registerpackage:102
  assign n20939 = n20938 ? n20937 : 1'b0;
  // registerpackage:102
  assign n20941 = din[6];
  // registerpackage:102
  assign n20942 = bus_adr == adri;
  // registerpackage:102
  assign n20943 = n20942 ? n20941 : 1'b0;
  // registerpackage:102
  assign n20945 = din[7];
  // registerpackage:102
  assign n20946 = bus_adr == adri;
  // registerpackage:102
  assign n20947 = n20946 ? n20945 : 1'b0;
  // registerpackage:58
  assign n20949 = {n20947, n20943, n20939, n20935, n20931, n20927, n20923, n20919};
  // registerpackage:77
  always @(posedge clk)
    n20950 <= n20910;
  initial
    n20950 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20951 <= n20913;
  initial
    n20951 = 8'b00000000;
endmodule

module lynx_ereg_0_3bac958f0d
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20826;
  wire n20827;
  wire n20828;
  wire n20829;
  wire n20830;
  wire n20831;
  wire n20832;
  wire n20833;
  wire n20834;
  wire n20835;
  wire n20838;
  wire [7:0] n20839;
  wire [7:0] n20840;
  wire n20842;
  wire [7:0] n20845;
  wire n20849;
  wire n20850;
  wire n20851;
  wire n20853;
  wire n20854;
  wire n20855;
  wire n20857;
  wire n20858;
  wire n20859;
  wire n20861;
  wire n20862;
  wire n20863;
  wire n20865;
  wire n20866;
  wire n20867;
  wire n20869;
  wire n20870;
  wire n20871;
  wire n20873;
  wire n20874;
  wire n20875;
  wire n20877;
  wire n20878;
  wire n20879;
  wire [7:0] n20881;
  reg n20882;
  reg [7:0] n20883;
  assign bus_dout = n20881; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20882; //(module output)
  // registerpackage:67
  assign dout_buffer = n20883;
  // registerpackage:69
  assign adri = 9'b000100000;
  // registerpackage:87
  assign n20826 = bus_adr == adri;
  // registerpackage:87
  assign n20827 = bus_wren & n20826;
  // registerpackage:89
  assign n20828 = bus_din[0];
  // registerpackage:89
  assign n20829 = bus_din[1];
  // registerpackage:89
  assign n20830 = bus_din[2];
  // registerpackage:89
  assign n20831 = bus_din[3];
  // registerpackage:89
  assign n20832 = bus_din[4];
  // registerpackage:89
  assign n20833 = bus_din[5];
  // registerpackage:89
  assign n20834 = bus_din[6];
  // registerpackage:89
  assign n20835 = bus_din[7];
  // registerpackage:87
  assign n20838 = n20827 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20839 = {n20835, n20834, n20833, n20832, n20831, n20830, n20829, n20828};
  // registerpackage:87
  assign n20840 = n20827 ? n20839 : dout_buffer;
  // registerpackage:81
  assign n20842 = bus_rst ? 1'b0 : n20838;
  // registerpackage:81
  assign n20845 = bus_rst ? 8'b00000000 : n20840;
  // registerpackage:102
  assign n20849 = din[0];
  // registerpackage:102
  assign n20850 = bus_adr == adri;
  // registerpackage:102
  assign n20851 = n20850 ? n20849 : 1'b0;
  // registerpackage:102
  assign n20853 = din[1];
  // registerpackage:102
  assign n20854 = bus_adr == adri;
  // registerpackage:102
  assign n20855 = n20854 ? n20853 : 1'b0;
  // registerpackage:102
  assign n20857 = din[2];
  // registerpackage:102
  assign n20858 = bus_adr == adri;
  // registerpackage:102
  assign n20859 = n20858 ? n20857 : 1'b0;
  // registerpackage:102
  assign n20861 = din[3];
  // registerpackage:102
  assign n20862 = bus_adr == adri;
  // registerpackage:102
  assign n20863 = n20862 ? n20861 : 1'b0;
  // registerpackage:102
  assign n20865 = din[4];
  // registerpackage:102
  assign n20866 = bus_adr == adri;
  // registerpackage:102
  assign n20867 = n20866 ? n20865 : 1'b0;
  // registerpackage:102
  assign n20869 = din[5];
  // registerpackage:102
  assign n20870 = bus_adr == adri;
  // registerpackage:102
  assign n20871 = n20870 ? n20869 : 1'b0;
  // registerpackage:102
  assign n20873 = din[6];
  // registerpackage:102
  assign n20874 = bus_adr == adri;
  // registerpackage:102
  assign n20875 = n20874 ? n20873 : 1'b0;
  // registerpackage:102
  assign n20877 = din[7];
  // registerpackage:102
  assign n20878 = bus_adr == adri;
  // registerpackage:102
  assign n20879 = n20878 ? n20877 : 1'b0;
  // registerpackage:58
  assign n20881 = {n20879, n20875, n20871, n20867, n20863, n20859, n20855, n20851};
  // registerpackage:77
  always @(posedge clk)
    n20882 <= n20842;
  initial
    n20882 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20883 <= n20845;
  initial
    n20883 = 8'b00000000;
endmodule

module lynx_ereg_0_7d7486b556
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20758;
  wire n20759;
  wire n20760;
  wire n20761;
  wire n20762;
  wire n20763;
  wire n20764;
  wire n20765;
  wire n20766;
  wire n20767;
  wire n20770;
  wire [7:0] n20771;
  wire [7:0] n20772;
  wire n20774;
  wire [7:0] n20777;
  wire n20781;
  wire n20782;
  wire n20783;
  wire n20785;
  wire n20786;
  wire n20787;
  wire n20789;
  wire n20790;
  wire n20791;
  wire n20793;
  wire n20794;
  wire n20795;
  wire n20797;
  wire n20798;
  wire n20799;
  wire n20801;
  wire n20802;
  wire n20803;
  wire n20805;
  wire n20806;
  wire n20807;
  wire n20809;
  wire n20810;
  wire n20811;
  wire [7:0] n20813;
  reg n20814;
  reg [7:0] n20815;
  assign bus_dout = n20813; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20814; //(module output)
  // registerpackage:67
  assign dout_buffer = n20815;
  // registerpackage:69
  assign adri = 9'b000011111;
  // registerpackage:87
  assign n20758 = bus_adr == adri;
  // registerpackage:87
  assign n20759 = bus_wren & n20758;
  // registerpackage:89
  assign n20760 = bus_din[0];
  // registerpackage:89
  assign n20761 = bus_din[1];
  // registerpackage:89
  assign n20762 = bus_din[2];
  // registerpackage:89
  assign n20763 = bus_din[3];
  // registerpackage:89
  assign n20764 = bus_din[4];
  // registerpackage:89
  assign n20765 = bus_din[5];
  // registerpackage:89
  assign n20766 = bus_din[6];
  // registerpackage:89
  assign n20767 = bus_din[7];
  // registerpackage:87
  assign n20770 = n20759 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20771 = {n20767, n20766, n20765, n20764, n20763, n20762, n20761, n20760};
  // registerpackage:87
  assign n20772 = n20759 ? n20771 : dout_buffer;
  // registerpackage:81
  assign n20774 = bus_rst ? 1'b0 : n20770;
  // registerpackage:81
  assign n20777 = bus_rst ? 8'b00000000 : n20772;
  // registerpackage:102
  assign n20781 = din[0];
  // registerpackage:102
  assign n20782 = bus_adr == adri;
  // registerpackage:102
  assign n20783 = n20782 ? n20781 : 1'b0;
  // registerpackage:102
  assign n20785 = din[1];
  // registerpackage:102
  assign n20786 = bus_adr == adri;
  // registerpackage:102
  assign n20787 = n20786 ? n20785 : 1'b0;
  // registerpackage:102
  assign n20789 = din[2];
  // registerpackage:102
  assign n20790 = bus_adr == adri;
  // registerpackage:102
  assign n20791 = n20790 ? n20789 : 1'b0;
  // registerpackage:102
  assign n20793 = din[3];
  // registerpackage:102
  assign n20794 = bus_adr == adri;
  // registerpackage:102
  assign n20795 = n20794 ? n20793 : 1'b0;
  // registerpackage:102
  assign n20797 = din[4];
  // registerpackage:102
  assign n20798 = bus_adr == adri;
  // registerpackage:102
  assign n20799 = n20798 ? n20797 : 1'b0;
  // registerpackage:102
  assign n20801 = din[5];
  // registerpackage:102
  assign n20802 = bus_adr == adri;
  // registerpackage:102
  assign n20803 = n20802 ? n20801 : 1'b0;
  // registerpackage:102
  assign n20805 = din[6];
  // registerpackage:102
  assign n20806 = bus_adr == adri;
  // registerpackage:102
  assign n20807 = n20806 ? n20805 : 1'b0;
  // registerpackage:102
  assign n20809 = din[7];
  // registerpackage:102
  assign n20810 = bus_adr == adri;
  // registerpackage:102
  assign n20811 = n20810 ? n20809 : 1'b0;
  // registerpackage:58
  assign n20813 = {n20811, n20807, n20803, n20799, n20795, n20791, n20787, n20783};
  // registerpackage:77
  always @(posedge clk)
    n20814 <= n20774;
  initial
    n20814 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20815 <= n20777;
  initial
    n20815 = 8'b00000000;
endmodule

module lynx_ereg_0_09d24bf26a
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20690;
  wire n20691;
  wire n20692;
  wire n20693;
  wire n20694;
  wire n20695;
  wire n20696;
  wire n20697;
  wire n20698;
  wire n20699;
  wire n20702;
  wire [7:0] n20703;
  wire [7:0] n20704;
  wire n20706;
  wire [7:0] n20709;
  wire n20713;
  wire n20714;
  wire n20715;
  wire n20717;
  wire n20718;
  wire n20719;
  wire n20721;
  wire n20722;
  wire n20723;
  wire n20725;
  wire n20726;
  wire n20727;
  wire n20729;
  wire n20730;
  wire n20731;
  wire n20733;
  wire n20734;
  wire n20735;
  wire n20737;
  wire n20738;
  wire n20739;
  wire n20741;
  wire n20742;
  wire n20743;
  wire [7:0] n20745;
  reg n20746;
  reg [7:0] n20747;
  assign bus_dout = n20745; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20746; //(module output)
  // registerpackage:67
  assign dout_buffer = n20747;
  // registerpackage:69
  assign adri = 9'b000011110;
  // registerpackage:87
  assign n20690 = bus_adr == adri;
  // registerpackage:87
  assign n20691 = bus_wren & n20690;
  // registerpackage:89
  assign n20692 = bus_din[0];
  // registerpackage:89
  assign n20693 = bus_din[1];
  // registerpackage:89
  assign n20694 = bus_din[2];
  // registerpackage:89
  assign n20695 = bus_din[3];
  // registerpackage:89
  assign n20696 = bus_din[4];
  // registerpackage:89
  assign n20697 = bus_din[5];
  // registerpackage:89
  assign n20698 = bus_din[6];
  // registerpackage:89
  assign n20699 = bus_din[7];
  // registerpackage:87
  assign n20702 = n20691 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20703 = {n20699, n20698, n20697, n20696, n20695, n20694, n20693, n20692};
  // registerpackage:87
  assign n20704 = n20691 ? n20703 : dout_buffer;
  // registerpackage:81
  assign n20706 = bus_rst ? 1'b0 : n20702;
  // registerpackage:81
  assign n20709 = bus_rst ? 8'b00000000 : n20704;
  // registerpackage:102
  assign n20713 = din[0];
  // registerpackage:102
  assign n20714 = bus_adr == adri;
  // registerpackage:102
  assign n20715 = n20714 ? n20713 : 1'b0;
  // registerpackage:102
  assign n20717 = din[1];
  // registerpackage:102
  assign n20718 = bus_adr == adri;
  // registerpackage:102
  assign n20719 = n20718 ? n20717 : 1'b0;
  // registerpackage:102
  assign n20721 = din[2];
  // registerpackage:102
  assign n20722 = bus_adr == adri;
  // registerpackage:102
  assign n20723 = n20722 ? n20721 : 1'b0;
  // registerpackage:102
  assign n20725 = din[3];
  // registerpackage:102
  assign n20726 = bus_adr == adri;
  // registerpackage:102
  assign n20727 = n20726 ? n20725 : 1'b0;
  // registerpackage:102
  assign n20729 = din[4];
  // registerpackage:102
  assign n20730 = bus_adr == adri;
  // registerpackage:102
  assign n20731 = n20730 ? n20729 : 1'b0;
  // registerpackage:102
  assign n20733 = din[5];
  // registerpackage:102
  assign n20734 = bus_adr == adri;
  // registerpackage:102
  assign n20735 = n20734 ? n20733 : 1'b0;
  // registerpackage:102
  assign n20737 = din[6];
  // registerpackage:102
  assign n20738 = bus_adr == adri;
  // registerpackage:102
  assign n20739 = n20738 ? n20737 : 1'b0;
  // registerpackage:102
  assign n20741 = din[7];
  // registerpackage:102
  assign n20742 = bus_adr == adri;
  // registerpackage:102
  assign n20743 = n20742 ? n20741 : 1'b0;
  // registerpackage:58
  assign n20745 = {n20743, n20739, n20735, n20731, n20727, n20723, n20719, n20715};
  // registerpackage:77
  always @(posedge clk)
    n20746 <= n20706;
  initial
    n20746 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20747 <= n20709;
  initial
    n20747 = 8'b00000000;
endmodule

module lynx_ereg_0_246d7c842b
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20622;
  wire n20623;
  wire n20624;
  wire n20625;
  wire n20626;
  wire n20627;
  wire n20628;
  wire n20629;
  wire n20630;
  wire n20631;
  wire n20634;
  wire [7:0] n20635;
  wire [7:0] n20636;
  wire n20638;
  wire [7:0] n20641;
  wire n20645;
  wire n20646;
  wire n20647;
  wire n20649;
  wire n20650;
  wire n20651;
  wire n20653;
  wire n20654;
  wire n20655;
  wire n20657;
  wire n20658;
  wire n20659;
  wire n20661;
  wire n20662;
  wire n20663;
  wire n20665;
  wire n20666;
  wire n20667;
  wire n20669;
  wire n20670;
  wire n20671;
  wire n20673;
  wire n20674;
  wire n20675;
  wire [7:0] n20677;
  reg n20678;
  reg [7:0] n20679;
  assign bus_dout = n20677; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20678; //(module output)
  // registerpackage:67
  assign dout_buffer = n20679;
  // registerpackage:69
  assign adri = 9'b000011101;
  // registerpackage:87
  assign n20622 = bus_adr == adri;
  // registerpackage:87
  assign n20623 = bus_wren & n20622;
  // registerpackage:89
  assign n20624 = bus_din[0];
  // registerpackage:89
  assign n20625 = bus_din[1];
  // registerpackage:89
  assign n20626 = bus_din[2];
  // registerpackage:89
  assign n20627 = bus_din[3];
  // registerpackage:89
  assign n20628 = bus_din[4];
  // registerpackage:89
  assign n20629 = bus_din[5];
  // registerpackage:89
  assign n20630 = bus_din[6];
  // registerpackage:89
  assign n20631 = bus_din[7];
  // registerpackage:87
  assign n20634 = n20623 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20635 = {n20631, n20630, n20629, n20628, n20627, n20626, n20625, n20624};
  // registerpackage:87
  assign n20636 = n20623 ? n20635 : dout_buffer;
  // registerpackage:81
  assign n20638 = bus_rst ? 1'b0 : n20634;
  // registerpackage:81
  assign n20641 = bus_rst ? 8'b00000000 : n20636;
  // registerpackage:102
  assign n20645 = din[0];
  // registerpackage:102
  assign n20646 = bus_adr == adri;
  // registerpackage:102
  assign n20647 = n20646 ? n20645 : 1'b0;
  // registerpackage:102
  assign n20649 = din[1];
  // registerpackage:102
  assign n20650 = bus_adr == adri;
  // registerpackage:102
  assign n20651 = n20650 ? n20649 : 1'b0;
  // registerpackage:102
  assign n20653 = din[2];
  // registerpackage:102
  assign n20654 = bus_adr == adri;
  // registerpackage:102
  assign n20655 = n20654 ? n20653 : 1'b0;
  // registerpackage:102
  assign n20657 = din[3];
  // registerpackage:102
  assign n20658 = bus_adr == adri;
  // registerpackage:102
  assign n20659 = n20658 ? n20657 : 1'b0;
  // registerpackage:102
  assign n20661 = din[4];
  // registerpackage:102
  assign n20662 = bus_adr == adri;
  // registerpackage:102
  assign n20663 = n20662 ? n20661 : 1'b0;
  // registerpackage:102
  assign n20665 = din[5];
  // registerpackage:102
  assign n20666 = bus_adr == adri;
  // registerpackage:102
  assign n20667 = n20666 ? n20665 : 1'b0;
  // registerpackage:102
  assign n20669 = din[6];
  // registerpackage:102
  assign n20670 = bus_adr == adri;
  // registerpackage:102
  assign n20671 = n20670 ? n20669 : 1'b0;
  // registerpackage:102
  assign n20673 = din[7];
  // registerpackage:102
  assign n20674 = bus_adr == adri;
  // registerpackage:102
  assign n20675 = n20674 ? n20673 : 1'b0;
  // registerpackage:58
  assign n20677 = {n20675, n20671, n20667, n20663, n20659, n20655, n20651, n20647};
  // registerpackage:77
  always @(posedge clk)
    n20678 <= n20638;
  initial
    n20678 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20679 <= n20641;
  initial
    n20679 = 8'b00000000;
endmodule

module lynx_ereg_0_65f623bfa1
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20554;
  wire n20555;
  wire n20556;
  wire n20557;
  wire n20558;
  wire n20559;
  wire n20560;
  wire n20561;
  wire n20562;
  wire n20563;
  wire n20566;
  wire [7:0] n20567;
  wire [7:0] n20568;
  wire n20570;
  wire [7:0] n20573;
  wire n20577;
  wire n20578;
  wire n20579;
  wire n20581;
  wire n20582;
  wire n20583;
  wire n20585;
  wire n20586;
  wire n20587;
  wire n20589;
  wire n20590;
  wire n20591;
  wire n20593;
  wire n20594;
  wire n20595;
  wire n20597;
  wire n20598;
  wire n20599;
  wire n20601;
  wire n20602;
  wire n20603;
  wire n20605;
  wire n20606;
  wire n20607;
  wire [7:0] n20609;
  reg n20610;
  reg [7:0] n20611;
  assign bus_dout = n20609; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20610; //(module output)
  // registerpackage:67
  assign dout_buffer = n20611;
  // registerpackage:69
  assign adri = 9'b000011100;
  // registerpackage:87
  assign n20554 = bus_adr == adri;
  // registerpackage:87
  assign n20555 = bus_wren & n20554;
  // registerpackage:89
  assign n20556 = bus_din[0];
  // registerpackage:89
  assign n20557 = bus_din[1];
  // registerpackage:89
  assign n20558 = bus_din[2];
  // registerpackage:89
  assign n20559 = bus_din[3];
  // registerpackage:89
  assign n20560 = bus_din[4];
  // registerpackage:89
  assign n20561 = bus_din[5];
  // registerpackage:89
  assign n20562 = bus_din[6];
  // registerpackage:89
  assign n20563 = bus_din[7];
  // registerpackage:87
  assign n20566 = n20555 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20567 = {n20563, n20562, n20561, n20560, n20559, n20558, n20557, n20556};
  // registerpackage:87
  assign n20568 = n20555 ? n20567 : dout_buffer;
  // registerpackage:81
  assign n20570 = bus_rst ? 1'b0 : n20566;
  // registerpackage:81
  assign n20573 = bus_rst ? 8'b00000000 : n20568;
  // registerpackage:102
  assign n20577 = din[0];
  // registerpackage:102
  assign n20578 = bus_adr == adri;
  // registerpackage:102
  assign n20579 = n20578 ? n20577 : 1'b0;
  // registerpackage:102
  assign n20581 = din[1];
  // registerpackage:102
  assign n20582 = bus_adr == adri;
  // registerpackage:102
  assign n20583 = n20582 ? n20581 : 1'b0;
  // registerpackage:102
  assign n20585 = din[2];
  // registerpackage:102
  assign n20586 = bus_adr == adri;
  // registerpackage:102
  assign n20587 = n20586 ? n20585 : 1'b0;
  // registerpackage:102
  assign n20589 = din[3];
  // registerpackage:102
  assign n20590 = bus_adr == adri;
  // registerpackage:102
  assign n20591 = n20590 ? n20589 : 1'b0;
  // registerpackage:102
  assign n20593 = din[4];
  // registerpackage:102
  assign n20594 = bus_adr == adri;
  // registerpackage:102
  assign n20595 = n20594 ? n20593 : 1'b0;
  // registerpackage:102
  assign n20597 = din[5];
  // registerpackage:102
  assign n20598 = bus_adr == adri;
  // registerpackage:102
  assign n20599 = n20598 ? n20597 : 1'b0;
  // registerpackage:102
  assign n20601 = din[6];
  // registerpackage:102
  assign n20602 = bus_adr == adri;
  // registerpackage:102
  assign n20603 = n20602 ? n20601 : 1'b0;
  // registerpackage:102
  assign n20605 = din[7];
  // registerpackage:102
  assign n20606 = bus_adr == adri;
  // registerpackage:102
  assign n20607 = n20606 ? n20605 : 1'b0;
  // registerpackage:58
  assign n20609 = {n20607, n20603, n20599, n20595, n20591, n20587, n20583, n20579};
  // registerpackage:77
  always @(posedge clk)
    n20610 <= n20570;
  initial
    n20610 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20611 <= n20573;
  initial
    n20611 = 8'b00000000;
endmodule

module lynx_ereg_0_b583c0cea6
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20486;
  wire n20487;
  wire n20488;
  wire n20489;
  wire n20490;
  wire n20491;
  wire n20492;
  wire n20493;
  wire n20494;
  wire n20495;
  wire n20498;
  wire [7:0] n20499;
  wire [7:0] n20500;
  wire n20502;
  wire [7:0] n20505;
  wire n20509;
  wire n20510;
  wire n20511;
  wire n20513;
  wire n20514;
  wire n20515;
  wire n20517;
  wire n20518;
  wire n20519;
  wire n20521;
  wire n20522;
  wire n20523;
  wire n20525;
  wire n20526;
  wire n20527;
  wire n20529;
  wire n20530;
  wire n20531;
  wire n20533;
  wire n20534;
  wire n20535;
  wire n20537;
  wire n20538;
  wire n20539;
  wire [7:0] n20541;
  reg n20542;
  reg [7:0] n20543;
  assign bus_dout = n20541; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20542; //(module output)
  // registerpackage:67
  assign dout_buffer = n20543;
  // registerpackage:69
  assign adri = 9'b000011011;
  // registerpackage:87
  assign n20486 = bus_adr == adri;
  // registerpackage:87
  assign n20487 = bus_wren & n20486;
  // registerpackage:89
  assign n20488 = bus_din[0];
  // registerpackage:89
  assign n20489 = bus_din[1];
  // registerpackage:89
  assign n20490 = bus_din[2];
  // registerpackage:89
  assign n20491 = bus_din[3];
  // registerpackage:89
  assign n20492 = bus_din[4];
  // registerpackage:89
  assign n20493 = bus_din[5];
  // registerpackage:89
  assign n20494 = bus_din[6];
  // registerpackage:89
  assign n20495 = bus_din[7];
  // registerpackage:87
  assign n20498 = n20487 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20499 = {n20495, n20494, n20493, n20492, n20491, n20490, n20489, n20488};
  // registerpackage:87
  assign n20500 = n20487 ? n20499 : dout_buffer;
  // registerpackage:81
  assign n20502 = bus_rst ? 1'b0 : n20498;
  // registerpackage:81
  assign n20505 = bus_rst ? 8'b00000000 : n20500;
  // registerpackage:102
  assign n20509 = din[0];
  // registerpackage:102
  assign n20510 = bus_adr == adri;
  // registerpackage:102
  assign n20511 = n20510 ? n20509 : 1'b0;
  // registerpackage:102
  assign n20513 = din[1];
  // registerpackage:102
  assign n20514 = bus_adr == adri;
  // registerpackage:102
  assign n20515 = n20514 ? n20513 : 1'b0;
  // registerpackage:102
  assign n20517 = din[2];
  // registerpackage:102
  assign n20518 = bus_adr == adri;
  // registerpackage:102
  assign n20519 = n20518 ? n20517 : 1'b0;
  // registerpackage:102
  assign n20521 = din[3];
  // registerpackage:102
  assign n20522 = bus_adr == adri;
  // registerpackage:102
  assign n20523 = n20522 ? n20521 : 1'b0;
  // registerpackage:102
  assign n20525 = din[4];
  // registerpackage:102
  assign n20526 = bus_adr == adri;
  // registerpackage:102
  assign n20527 = n20526 ? n20525 : 1'b0;
  // registerpackage:102
  assign n20529 = din[5];
  // registerpackage:102
  assign n20530 = bus_adr == adri;
  // registerpackage:102
  assign n20531 = n20530 ? n20529 : 1'b0;
  // registerpackage:102
  assign n20533 = din[6];
  // registerpackage:102
  assign n20534 = bus_adr == adri;
  // registerpackage:102
  assign n20535 = n20534 ? n20533 : 1'b0;
  // registerpackage:102
  assign n20537 = din[7];
  // registerpackage:102
  assign n20538 = bus_adr == adri;
  // registerpackage:102
  assign n20539 = n20538 ? n20537 : 1'b0;
  // registerpackage:58
  assign n20541 = {n20539, n20535, n20531, n20527, n20523, n20519, n20515, n20511};
  // registerpackage:77
  always @(posedge clk)
    n20542 <= n20502;
  initial
    n20542 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20543 <= n20505;
  initial
    n20543 = 8'b00000000;
endmodule

module lynx_ereg_0_b6c038c2a1
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20418;
  wire n20419;
  wire n20420;
  wire n20421;
  wire n20422;
  wire n20423;
  wire n20424;
  wire n20425;
  wire n20426;
  wire n20427;
  wire n20430;
  wire [7:0] n20431;
  wire [7:0] n20432;
  wire n20434;
  wire [7:0] n20437;
  wire n20441;
  wire n20442;
  wire n20443;
  wire n20445;
  wire n20446;
  wire n20447;
  wire n20449;
  wire n20450;
  wire n20451;
  wire n20453;
  wire n20454;
  wire n20455;
  wire n20457;
  wire n20458;
  wire n20459;
  wire n20461;
  wire n20462;
  wire n20463;
  wire n20465;
  wire n20466;
  wire n20467;
  wire n20469;
  wire n20470;
  wire n20471;
  wire [7:0] n20473;
  reg n20474;
  reg [7:0] n20475;
  assign bus_dout = n20473; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20474; //(module output)
  // registerpackage:67
  assign dout_buffer = n20475;
  // registerpackage:69
  assign adri = 9'b000011010;
  // registerpackage:87
  assign n20418 = bus_adr == adri;
  // registerpackage:87
  assign n20419 = bus_wren & n20418;
  // registerpackage:89
  assign n20420 = bus_din[0];
  // registerpackage:89
  assign n20421 = bus_din[1];
  // registerpackage:89
  assign n20422 = bus_din[2];
  // registerpackage:89
  assign n20423 = bus_din[3];
  // registerpackage:89
  assign n20424 = bus_din[4];
  // registerpackage:89
  assign n20425 = bus_din[5];
  // registerpackage:89
  assign n20426 = bus_din[6];
  // registerpackage:89
  assign n20427 = bus_din[7];
  // registerpackage:87
  assign n20430 = n20419 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20431 = {n20427, n20426, n20425, n20424, n20423, n20422, n20421, n20420};
  // registerpackage:87
  assign n20432 = n20419 ? n20431 : dout_buffer;
  // registerpackage:81
  assign n20434 = bus_rst ? 1'b0 : n20430;
  // registerpackage:81
  assign n20437 = bus_rst ? 8'b00000000 : n20432;
  // registerpackage:102
  assign n20441 = din[0];
  // registerpackage:102
  assign n20442 = bus_adr == adri;
  // registerpackage:102
  assign n20443 = n20442 ? n20441 : 1'b0;
  // registerpackage:102
  assign n20445 = din[1];
  // registerpackage:102
  assign n20446 = bus_adr == adri;
  // registerpackage:102
  assign n20447 = n20446 ? n20445 : 1'b0;
  // registerpackage:102
  assign n20449 = din[2];
  // registerpackage:102
  assign n20450 = bus_adr == adri;
  // registerpackage:102
  assign n20451 = n20450 ? n20449 : 1'b0;
  // registerpackage:102
  assign n20453 = din[3];
  // registerpackage:102
  assign n20454 = bus_adr == adri;
  // registerpackage:102
  assign n20455 = n20454 ? n20453 : 1'b0;
  // registerpackage:102
  assign n20457 = din[4];
  // registerpackage:102
  assign n20458 = bus_adr == adri;
  // registerpackage:102
  assign n20459 = n20458 ? n20457 : 1'b0;
  // registerpackage:102
  assign n20461 = din[5];
  // registerpackage:102
  assign n20462 = bus_adr == adri;
  // registerpackage:102
  assign n20463 = n20462 ? n20461 : 1'b0;
  // registerpackage:102
  assign n20465 = din[6];
  // registerpackage:102
  assign n20466 = bus_adr == adri;
  // registerpackage:102
  assign n20467 = n20466 ? n20465 : 1'b0;
  // registerpackage:102
  assign n20469 = din[7];
  // registerpackage:102
  assign n20470 = bus_adr == adri;
  // registerpackage:102
  assign n20471 = n20470 ? n20469 : 1'b0;
  // registerpackage:58
  assign n20473 = {n20471, n20467, n20463, n20459, n20455, n20451, n20447, n20443};
  // registerpackage:77
  always @(posedge clk)
    n20474 <= n20434;
  initial
    n20474 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20475 <= n20437;
  initial
    n20475 = 8'b00000000;
endmodule

module lynx_ereg_0_1d1e41fede
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20350;
  wire n20351;
  wire n20352;
  wire n20353;
  wire n20354;
  wire n20355;
  wire n20356;
  wire n20357;
  wire n20358;
  wire n20359;
  wire n20362;
  wire [7:0] n20363;
  wire [7:0] n20364;
  wire n20366;
  wire [7:0] n20369;
  wire n20373;
  wire n20374;
  wire n20375;
  wire n20377;
  wire n20378;
  wire n20379;
  wire n20381;
  wire n20382;
  wire n20383;
  wire n20385;
  wire n20386;
  wire n20387;
  wire n20389;
  wire n20390;
  wire n20391;
  wire n20393;
  wire n20394;
  wire n20395;
  wire n20397;
  wire n20398;
  wire n20399;
  wire n20401;
  wire n20402;
  wire n20403;
  wire [7:0] n20405;
  reg n20406;
  reg [7:0] n20407;
  assign bus_dout = n20405; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20406; //(module output)
  // registerpackage:67
  assign dout_buffer = n20407;
  // registerpackage:69
  assign adri = 9'b000011001;
  // registerpackage:87
  assign n20350 = bus_adr == adri;
  // registerpackage:87
  assign n20351 = bus_wren & n20350;
  // registerpackage:89
  assign n20352 = bus_din[0];
  // registerpackage:89
  assign n20353 = bus_din[1];
  // registerpackage:89
  assign n20354 = bus_din[2];
  // registerpackage:89
  assign n20355 = bus_din[3];
  // registerpackage:89
  assign n20356 = bus_din[4];
  // registerpackage:89
  assign n20357 = bus_din[5];
  // registerpackage:89
  assign n20358 = bus_din[6];
  // registerpackage:89
  assign n20359 = bus_din[7];
  // registerpackage:87
  assign n20362 = n20351 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20363 = {n20359, n20358, n20357, n20356, n20355, n20354, n20353, n20352};
  // registerpackage:87
  assign n20364 = n20351 ? n20363 : dout_buffer;
  // registerpackage:81
  assign n20366 = bus_rst ? 1'b0 : n20362;
  // registerpackage:81
  assign n20369 = bus_rst ? 8'b00000000 : n20364;
  // registerpackage:102
  assign n20373 = din[0];
  // registerpackage:102
  assign n20374 = bus_adr == adri;
  // registerpackage:102
  assign n20375 = n20374 ? n20373 : 1'b0;
  // registerpackage:102
  assign n20377 = din[1];
  // registerpackage:102
  assign n20378 = bus_adr == adri;
  // registerpackage:102
  assign n20379 = n20378 ? n20377 : 1'b0;
  // registerpackage:102
  assign n20381 = din[2];
  // registerpackage:102
  assign n20382 = bus_adr == adri;
  // registerpackage:102
  assign n20383 = n20382 ? n20381 : 1'b0;
  // registerpackage:102
  assign n20385 = din[3];
  // registerpackage:102
  assign n20386 = bus_adr == adri;
  // registerpackage:102
  assign n20387 = n20386 ? n20385 : 1'b0;
  // registerpackage:102
  assign n20389 = din[4];
  // registerpackage:102
  assign n20390 = bus_adr == adri;
  // registerpackage:102
  assign n20391 = n20390 ? n20389 : 1'b0;
  // registerpackage:102
  assign n20393 = din[5];
  // registerpackage:102
  assign n20394 = bus_adr == adri;
  // registerpackage:102
  assign n20395 = n20394 ? n20393 : 1'b0;
  // registerpackage:102
  assign n20397 = din[6];
  // registerpackage:102
  assign n20398 = bus_adr == adri;
  // registerpackage:102
  assign n20399 = n20398 ? n20397 : 1'b0;
  // registerpackage:102
  assign n20401 = din[7];
  // registerpackage:102
  assign n20402 = bus_adr == adri;
  // registerpackage:102
  assign n20403 = n20402 ? n20401 : 1'b0;
  // registerpackage:58
  assign n20405 = {n20403, n20399, n20395, n20391, n20387, n20383, n20379, n20375};
  // registerpackage:77
  always @(posedge clk)
    n20406 <= n20366;
  initial
    n20406 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20407 <= n20369;
  initial
    n20407 = 8'b00000000;
endmodule

module lynx_ereg_0_4ab8d43301
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20282;
  wire n20283;
  wire n20284;
  wire n20285;
  wire n20286;
  wire n20287;
  wire n20288;
  wire n20289;
  wire n20290;
  wire n20291;
  wire n20294;
  wire [7:0] n20295;
  wire [7:0] n20296;
  wire n20298;
  wire [7:0] n20301;
  wire n20305;
  wire n20306;
  wire n20307;
  wire n20309;
  wire n20310;
  wire n20311;
  wire n20313;
  wire n20314;
  wire n20315;
  wire n20317;
  wire n20318;
  wire n20319;
  wire n20321;
  wire n20322;
  wire n20323;
  wire n20325;
  wire n20326;
  wire n20327;
  wire n20329;
  wire n20330;
  wire n20331;
  wire n20333;
  wire n20334;
  wire n20335;
  wire [7:0] n20337;
  reg n20338;
  reg [7:0] n20339;
  assign bus_dout = n20337; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20338; //(module output)
  // registerpackage:67
  assign dout_buffer = n20339;
  // registerpackage:69
  assign adri = 9'b000011000;
  // registerpackage:87
  assign n20282 = bus_adr == adri;
  // registerpackage:87
  assign n20283 = bus_wren & n20282;
  // registerpackage:89
  assign n20284 = bus_din[0];
  // registerpackage:89
  assign n20285 = bus_din[1];
  // registerpackage:89
  assign n20286 = bus_din[2];
  // registerpackage:89
  assign n20287 = bus_din[3];
  // registerpackage:89
  assign n20288 = bus_din[4];
  // registerpackage:89
  assign n20289 = bus_din[5];
  // registerpackage:89
  assign n20290 = bus_din[6];
  // registerpackage:89
  assign n20291 = bus_din[7];
  // registerpackage:87
  assign n20294 = n20283 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20295 = {n20291, n20290, n20289, n20288, n20287, n20286, n20285, n20284};
  // registerpackage:87
  assign n20296 = n20283 ? n20295 : dout_buffer;
  // registerpackage:81
  assign n20298 = bus_rst ? 1'b0 : n20294;
  // registerpackage:81
  assign n20301 = bus_rst ? 8'b00000000 : n20296;
  // registerpackage:102
  assign n20305 = din[0];
  // registerpackage:102
  assign n20306 = bus_adr == adri;
  // registerpackage:102
  assign n20307 = n20306 ? n20305 : 1'b0;
  // registerpackage:102
  assign n20309 = din[1];
  // registerpackage:102
  assign n20310 = bus_adr == adri;
  // registerpackage:102
  assign n20311 = n20310 ? n20309 : 1'b0;
  // registerpackage:102
  assign n20313 = din[2];
  // registerpackage:102
  assign n20314 = bus_adr == adri;
  // registerpackage:102
  assign n20315 = n20314 ? n20313 : 1'b0;
  // registerpackage:102
  assign n20317 = din[3];
  // registerpackage:102
  assign n20318 = bus_adr == adri;
  // registerpackage:102
  assign n20319 = n20318 ? n20317 : 1'b0;
  // registerpackage:102
  assign n20321 = din[4];
  // registerpackage:102
  assign n20322 = bus_adr == adri;
  // registerpackage:102
  assign n20323 = n20322 ? n20321 : 1'b0;
  // registerpackage:102
  assign n20325 = din[5];
  // registerpackage:102
  assign n20326 = bus_adr == adri;
  // registerpackage:102
  assign n20327 = n20326 ? n20325 : 1'b0;
  // registerpackage:102
  assign n20329 = din[6];
  // registerpackage:102
  assign n20330 = bus_adr == adri;
  // registerpackage:102
  assign n20331 = n20330 ? n20329 : 1'b0;
  // registerpackage:102
  assign n20333 = din[7];
  // registerpackage:102
  assign n20334 = bus_adr == adri;
  // registerpackage:102
  assign n20335 = n20334 ? n20333 : 1'b0;
  // registerpackage:58
  assign n20337 = {n20335, n20331, n20327, n20323, n20319, n20315, n20311, n20307};
  // registerpackage:77
  always @(posedge clk)
    n20338 <= n20298;
  initial
    n20338 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20339 <= n20301;
  initial
    n20339 = 8'b00000000;
endmodule

module lynx_ereg_0_a02ef59220
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20214;
  wire n20215;
  wire n20216;
  wire n20217;
  wire n20218;
  wire n20219;
  wire n20220;
  wire n20221;
  wire n20222;
  wire n20223;
  wire n20226;
  wire [7:0] n20227;
  wire [7:0] n20228;
  wire n20230;
  wire [7:0] n20233;
  wire n20237;
  wire n20238;
  wire n20239;
  wire n20241;
  wire n20242;
  wire n20243;
  wire n20245;
  wire n20246;
  wire n20247;
  wire n20249;
  wire n20250;
  wire n20251;
  wire n20253;
  wire n20254;
  wire n20255;
  wire n20257;
  wire n20258;
  wire n20259;
  wire n20261;
  wire n20262;
  wire n20263;
  wire n20265;
  wire n20266;
  wire n20267;
  wire [7:0] n20269;
  reg n20270;
  reg [7:0] n20271;
  assign bus_dout = n20269; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20270; //(module output)
  // registerpackage:67
  assign dout_buffer = n20271;
  // registerpackage:69
  assign adri = 9'b000010111;
  // registerpackage:87
  assign n20214 = bus_adr == adri;
  // registerpackage:87
  assign n20215 = bus_wren & n20214;
  // registerpackage:89
  assign n20216 = bus_din[0];
  // registerpackage:89
  assign n20217 = bus_din[1];
  // registerpackage:89
  assign n20218 = bus_din[2];
  // registerpackage:89
  assign n20219 = bus_din[3];
  // registerpackage:89
  assign n20220 = bus_din[4];
  // registerpackage:89
  assign n20221 = bus_din[5];
  // registerpackage:89
  assign n20222 = bus_din[6];
  // registerpackage:89
  assign n20223 = bus_din[7];
  // registerpackage:87
  assign n20226 = n20215 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20227 = {n20223, n20222, n20221, n20220, n20219, n20218, n20217, n20216};
  // registerpackage:87
  assign n20228 = n20215 ? n20227 : dout_buffer;
  // registerpackage:81
  assign n20230 = bus_rst ? 1'b0 : n20226;
  // registerpackage:81
  assign n20233 = bus_rst ? 8'b00000000 : n20228;
  // registerpackage:102
  assign n20237 = din[0];
  // registerpackage:102
  assign n20238 = bus_adr == adri;
  // registerpackage:102
  assign n20239 = n20238 ? n20237 : 1'b0;
  // registerpackage:102
  assign n20241 = din[1];
  // registerpackage:102
  assign n20242 = bus_adr == adri;
  // registerpackage:102
  assign n20243 = n20242 ? n20241 : 1'b0;
  // registerpackage:102
  assign n20245 = din[2];
  // registerpackage:102
  assign n20246 = bus_adr == adri;
  // registerpackage:102
  assign n20247 = n20246 ? n20245 : 1'b0;
  // registerpackage:102
  assign n20249 = din[3];
  // registerpackage:102
  assign n20250 = bus_adr == adri;
  // registerpackage:102
  assign n20251 = n20250 ? n20249 : 1'b0;
  // registerpackage:102
  assign n20253 = din[4];
  // registerpackage:102
  assign n20254 = bus_adr == adri;
  // registerpackage:102
  assign n20255 = n20254 ? n20253 : 1'b0;
  // registerpackage:102
  assign n20257 = din[5];
  // registerpackage:102
  assign n20258 = bus_adr == adri;
  // registerpackage:102
  assign n20259 = n20258 ? n20257 : 1'b0;
  // registerpackage:102
  assign n20261 = din[6];
  // registerpackage:102
  assign n20262 = bus_adr == adri;
  // registerpackage:102
  assign n20263 = n20262 ? n20261 : 1'b0;
  // registerpackage:102
  assign n20265 = din[7];
  // registerpackage:102
  assign n20266 = bus_adr == adri;
  // registerpackage:102
  assign n20267 = n20266 ? n20265 : 1'b0;
  // registerpackage:58
  assign n20269 = {n20267, n20263, n20259, n20255, n20251, n20247, n20243, n20239};
  // registerpackage:77
  always @(posedge clk)
    n20270 <= n20230;
  initial
    n20270 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20271 <= n20233;
  initial
    n20271 = 8'b00000000;
endmodule

module lynx_ereg_0_0ec250c368
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20146;
  wire n20147;
  wire n20148;
  wire n20149;
  wire n20150;
  wire n20151;
  wire n20152;
  wire n20153;
  wire n20154;
  wire n20155;
  wire n20158;
  wire [7:0] n20159;
  wire [7:0] n20160;
  wire n20162;
  wire [7:0] n20165;
  wire n20169;
  wire n20170;
  wire n20171;
  wire n20173;
  wire n20174;
  wire n20175;
  wire n20177;
  wire n20178;
  wire n20179;
  wire n20181;
  wire n20182;
  wire n20183;
  wire n20185;
  wire n20186;
  wire n20187;
  wire n20189;
  wire n20190;
  wire n20191;
  wire n20193;
  wire n20194;
  wire n20195;
  wire n20197;
  wire n20198;
  wire n20199;
  wire [7:0] n20201;
  reg n20202;
  reg [7:0] n20203;
  assign bus_dout = n20201; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20202; //(module output)
  // registerpackage:67
  assign dout_buffer = n20203;
  // registerpackage:69
  assign adri = 9'b000010101;
  // registerpackage:87
  assign n20146 = bus_adr == adri;
  // registerpackage:87
  assign n20147 = bus_wren & n20146;
  // registerpackage:89
  assign n20148 = bus_din[0];
  // registerpackage:89
  assign n20149 = bus_din[1];
  // registerpackage:89
  assign n20150 = bus_din[2];
  // registerpackage:89
  assign n20151 = bus_din[3];
  // registerpackage:89
  assign n20152 = bus_din[4];
  // registerpackage:89
  assign n20153 = bus_din[5];
  // registerpackage:89
  assign n20154 = bus_din[6];
  // registerpackage:89
  assign n20155 = bus_din[7];
  // registerpackage:87
  assign n20158 = n20147 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20159 = {n20155, n20154, n20153, n20152, n20151, n20150, n20149, n20148};
  // registerpackage:87
  assign n20160 = n20147 ? n20159 : dout_buffer;
  // registerpackage:81
  assign n20162 = bus_rst ? 1'b0 : n20158;
  // registerpackage:81
  assign n20165 = bus_rst ? 8'b00000000 : n20160;
  // registerpackage:102
  assign n20169 = din[0];
  // registerpackage:102
  assign n20170 = bus_adr == adri;
  // registerpackage:102
  assign n20171 = n20170 ? n20169 : 1'b0;
  // registerpackage:102
  assign n20173 = din[1];
  // registerpackage:102
  assign n20174 = bus_adr == adri;
  // registerpackage:102
  assign n20175 = n20174 ? n20173 : 1'b0;
  // registerpackage:102
  assign n20177 = din[2];
  // registerpackage:102
  assign n20178 = bus_adr == adri;
  // registerpackage:102
  assign n20179 = n20178 ? n20177 : 1'b0;
  // registerpackage:102
  assign n20181 = din[3];
  // registerpackage:102
  assign n20182 = bus_adr == adri;
  // registerpackage:102
  assign n20183 = n20182 ? n20181 : 1'b0;
  // registerpackage:102
  assign n20185 = din[4];
  // registerpackage:102
  assign n20186 = bus_adr == adri;
  // registerpackage:102
  assign n20187 = n20186 ? n20185 : 1'b0;
  // registerpackage:102
  assign n20189 = din[5];
  // registerpackage:102
  assign n20190 = bus_adr == adri;
  // registerpackage:102
  assign n20191 = n20190 ? n20189 : 1'b0;
  // registerpackage:102
  assign n20193 = din[6];
  // registerpackage:102
  assign n20194 = bus_adr == adri;
  // registerpackage:102
  assign n20195 = n20194 ? n20193 : 1'b0;
  // registerpackage:102
  assign n20197 = din[7];
  // registerpackage:102
  assign n20198 = bus_adr == adri;
  // registerpackage:102
  assign n20199 = n20198 ? n20197 : 1'b0;
  // registerpackage:58
  assign n20201 = {n20199, n20195, n20191, n20187, n20183, n20179, n20175, n20171};
  // registerpackage:77
  always @(posedge clk)
    n20202 <= n20162;
  initial
    n20202 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20203 <= n20165;
  initial
    n20203 = 8'b00000000;
endmodule

module lynx_ereg_0_99417ae271
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20078;
  wire n20079;
  wire n20080;
  wire n20081;
  wire n20082;
  wire n20083;
  wire n20084;
  wire n20085;
  wire n20086;
  wire n20087;
  wire n20090;
  wire [7:0] n20091;
  wire [7:0] n20092;
  wire n20094;
  wire [7:0] n20097;
  wire n20101;
  wire n20102;
  wire n20103;
  wire n20105;
  wire n20106;
  wire n20107;
  wire n20109;
  wire n20110;
  wire n20111;
  wire n20113;
  wire n20114;
  wire n20115;
  wire n20117;
  wire n20118;
  wire n20119;
  wire n20121;
  wire n20122;
  wire n20123;
  wire n20125;
  wire n20126;
  wire n20127;
  wire n20129;
  wire n20130;
  wire n20131;
  wire [7:0] n20133;
  reg n20134;
  reg [7:0] n20135;
  assign bus_dout = n20133; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20134; //(module output)
  // registerpackage:67
  assign dout_buffer = n20135;
  // registerpackage:69
  assign adri = 9'b000010100;
  // registerpackage:87
  assign n20078 = bus_adr == adri;
  // registerpackage:87
  assign n20079 = bus_wren & n20078;
  // registerpackage:89
  assign n20080 = bus_din[0];
  // registerpackage:89
  assign n20081 = bus_din[1];
  // registerpackage:89
  assign n20082 = bus_din[2];
  // registerpackage:89
  assign n20083 = bus_din[3];
  // registerpackage:89
  assign n20084 = bus_din[4];
  // registerpackage:89
  assign n20085 = bus_din[5];
  // registerpackage:89
  assign n20086 = bus_din[6];
  // registerpackage:89
  assign n20087 = bus_din[7];
  // registerpackage:87
  assign n20090 = n20079 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20091 = {n20087, n20086, n20085, n20084, n20083, n20082, n20081, n20080};
  // registerpackage:87
  assign n20092 = n20079 ? n20091 : dout_buffer;
  // registerpackage:81
  assign n20094 = bus_rst ? 1'b0 : n20090;
  // registerpackage:81
  assign n20097 = bus_rst ? 8'b00000000 : n20092;
  // registerpackage:102
  assign n20101 = din[0];
  // registerpackage:102
  assign n20102 = bus_adr == adri;
  // registerpackage:102
  assign n20103 = n20102 ? n20101 : 1'b0;
  // registerpackage:102
  assign n20105 = din[1];
  // registerpackage:102
  assign n20106 = bus_adr == adri;
  // registerpackage:102
  assign n20107 = n20106 ? n20105 : 1'b0;
  // registerpackage:102
  assign n20109 = din[2];
  // registerpackage:102
  assign n20110 = bus_adr == adri;
  // registerpackage:102
  assign n20111 = n20110 ? n20109 : 1'b0;
  // registerpackage:102
  assign n20113 = din[3];
  // registerpackage:102
  assign n20114 = bus_adr == adri;
  // registerpackage:102
  assign n20115 = n20114 ? n20113 : 1'b0;
  // registerpackage:102
  assign n20117 = din[4];
  // registerpackage:102
  assign n20118 = bus_adr == adri;
  // registerpackage:102
  assign n20119 = n20118 ? n20117 : 1'b0;
  // registerpackage:102
  assign n20121 = din[5];
  // registerpackage:102
  assign n20122 = bus_adr == adri;
  // registerpackage:102
  assign n20123 = n20122 ? n20121 : 1'b0;
  // registerpackage:102
  assign n20125 = din[6];
  // registerpackage:102
  assign n20126 = bus_adr == adri;
  // registerpackage:102
  assign n20127 = n20126 ? n20125 : 1'b0;
  // registerpackage:102
  assign n20129 = din[7];
  // registerpackage:102
  assign n20130 = bus_adr == adri;
  // registerpackage:102
  assign n20131 = n20130 ? n20129 : 1'b0;
  // registerpackage:58
  assign n20133 = {n20131, n20127, n20123, n20119, n20115, n20111, n20107, n20103};
  // registerpackage:77
  always @(posedge clk)
    n20134 <= n20094;
  initial
    n20134 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20135 <= n20097;
  initial
    n20135 = 8'b00000000;
endmodule

module lynx_ereg_0_9713f6bb2a
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n20010;
  wire n20011;
  wire n20012;
  wire n20013;
  wire n20014;
  wire n20015;
  wire n20016;
  wire n20017;
  wire n20018;
  wire n20019;
  wire n20022;
  wire [7:0] n20023;
  wire [7:0] n20024;
  wire n20026;
  wire [7:0] n20029;
  wire n20033;
  wire n20034;
  wire n20035;
  wire n20037;
  wire n20038;
  wire n20039;
  wire n20041;
  wire n20042;
  wire n20043;
  wire n20045;
  wire n20046;
  wire n20047;
  wire n20049;
  wire n20050;
  wire n20051;
  wire n20053;
  wire n20054;
  wire n20055;
  wire n20057;
  wire n20058;
  wire n20059;
  wire n20061;
  wire n20062;
  wire n20063;
  wire [7:0] n20065;
  reg n20066;
  reg [7:0] n20067;
  assign bus_dout = n20065; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n20066; //(module output)
  // registerpackage:67
  assign dout_buffer = n20067;
  // registerpackage:69
  assign adri = 9'b000010011;
  // registerpackage:87
  assign n20010 = bus_adr == adri;
  // registerpackage:87
  assign n20011 = bus_wren & n20010;
  // registerpackage:89
  assign n20012 = bus_din[0];
  // registerpackage:89
  assign n20013 = bus_din[1];
  // registerpackage:89
  assign n20014 = bus_din[2];
  // registerpackage:89
  assign n20015 = bus_din[3];
  // registerpackage:89
  assign n20016 = bus_din[4];
  // registerpackage:89
  assign n20017 = bus_din[5];
  // registerpackage:89
  assign n20018 = bus_din[6];
  // registerpackage:89
  assign n20019 = bus_din[7];
  // registerpackage:87
  assign n20022 = n20011 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n20023 = {n20019, n20018, n20017, n20016, n20015, n20014, n20013, n20012};
  // registerpackage:87
  assign n20024 = n20011 ? n20023 : dout_buffer;
  // registerpackage:81
  assign n20026 = bus_rst ? 1'b0 : n20022;
  // registerpackage:81
  assign n20029 = bus_rst ? 8'b00000000 : n20024;
  // registerpackage:102
  assign n20033 = din[0];
  // registerpackage:102
  assign n20034 = bus_adr == adri;
  // registerpackage:102
  assign n20035 = n20034 ? n20033 : 1'b0;
  // registerpackage:102
  assign n20037 = din[1];
  // registerpackage:102
  assign n20038 = bus_adr == adri;
  // registerpackage:102
  assign n20039 = n20038 ? n20037 : 1'b0;
  // registerpackage:102
  assign n20041 = din[2];
  // registerpackage:102
  assign n20042 = bus_adr == adri;
  // registerpackage:102
  assign n20043 = n20042 ? n20041 : 1'b0;
  // registerpackage:102
  assign n20045 = din[3];
  // registerpackage:102
  assign n20046 = bus_adr == adri;
  // registerpackage:102
  assign n20047 = n20046 ? n20045 : 1'b0;
  // registerpackage:102
  assign n20049 = din[4];
  // registerpackage:102
  assign n20050 = bus_adr == adri;
  // registerpackage:102
  assign n20051 = n20050 ? n20049 : 1'b0;
  // registerpackage:102
  assign n20053 = din[5];
  // registerpackage:102
  assign n20054 = bus_adr == adri;
  // registerpackage:102
  assign n20055 = n20054 ? n20053 : 1'b0;
  // registerpackage:102
  assign n20057 = din[6];
  // registerpackage:102
  assign n20058 = bus_adr == adri;
  // registerpackage:102
  assign n20059 = n20058 ? n20057 : 1'b0;
  // registerpackage:102
  assign n20061 = din[7];
  // registerpackage:102
  assign n20062 = bus_adr == adri;
  // registerpackage:102
  assign n20063 = n20062 ? n20061 : 1'b0;
  // registerpackage:58
  assign n20065 = {n20063, n20059, n20055, n20051, n20047, n20043, n20039, n20035};
  // registerpackage:77
  always @(posedge clk)
    n20066 <= n20026;
  initial
    n20066 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n20067 <= n20029;
  initial
    n20067 = 8'b00000000;
endmodule

module lynx_ereg_0_d3e18b09c9
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19942;
  wire n19943;
  wire n19944;
  wire n19945;
  wire n19946;
  wire n19947;
  wire n19948;
  wire n19949;
  wire n19950;
  wire n19951;
  wire n19954;
  wire [7:0] n19955;
  wire [7:0] n19956;
  wire n19958;
  wire [7:0] n19961;
  wire n19965;
  wire n19966;
  wire n19967;
  wire n19969;
  wire n19970;
  wire n19971;
  wire n19973;
  wire n19974;
  wire n19975;
  wire n19977;
  wire n19978;
  wire n19979;
  wire n19981;
  wire n19982;
  wire n19983;
  wire n19985;
  wire n19986;
  wire n19987;
  wire n19989;
  wire n19990;
  wire n19991;
  wire n19993;
  wire n19994;
  wire n19995;
  wire [7:0] n19997;
  reg n19998;
  reg [7:0] n19999;
  assign bus_dout = n19997; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19998; //(module output)
  // registerpackage:67
  assign dout_buffer = n19999;
  // registerpackage:69
  assign adri = 9'b000010110;
  // registerpackage:87
  assign n19942 = bus_adr == adri;
  // registerpackage:87
  assign n19943 = bus_wren & n19942;
  // registerpackage:89
  assign n19944 = bus_din[0];
  // registerpackage:89
  assign n19945 = bus_din[1];
  // registerpackage:89
  assign n19946 = bus_din[2];
  // registerpackage:89
  assign n19947 = bus_din[3];
  // registerpackage:89
  assign n19948 = bus_din[4];
  // registerpackage:89
  assign n19949 = bus_din[5];
  // registerpackage:89
  assign n19950 = bus_din[6];
  // registerpackage:89
  assign n19951 = bus_din[7];
  // registerpackage:87
  assign n19954 = n19943 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19955 = {n19951, n19950, n19949, n19948, n19947, n19946, n19945, n19944};
  // registerpackage:87
  assign n19956 = n19943 ? n19955 : dout_buffer;
  // registerpackage:81
  assign n19958 = bus_rst ? 1'b0 : n19954;
  // registerpackage:81
  assign n19961 = bus_rst ? 8'b00000000 : n19956;
  // registerpackage:102
  assign n19965 = din[0];
  // registerpackage:102
  assign n19966 = bus_adr == adri;
  // registerpackage:102
  assign n19967 = n19966 ? n19965 : 1'b0;
  // registerpackage:102
  assign n19969 = din[1];
  // registerpackage:102
  assign n19970 = bus_adr == adri;
  // registerpackage:102
  assign n19971 = n19970 ? n19969 : 1'b0;
  // registerpackage:102
  assign n19973 = din[2];
  // registerpackage:102
  assign n19974 = bus_adr == adri;
  // registerpackage:102
  assign n19975 = n19974 ? n19973 : 1'b0;
  // registerpackage:102
  assign n19977 = din[3];
  // registerpackage:102
  assign n19978 = bus_adr == adri;
  // registerpackage:102
  assign n19979 = n19978 ? n19977 : 1'b0;
  // registerpackage:102
  assign n19981 = din[4];
  // registerpackage:102
  assign n19982 = bus_adr == adri;
  // registerpackage:102
  assign n19983 = n19982 ? n19981 : 1'b0;
  // registerpackage:102
  assign n19985 = din[5];
  // registerpackage:102
  assign n19986 = bus_adr == adri;
  // registerpackage:102
  assign n19987 = n19986 ? n19985 : 1'b0;
  // registerpackage:102
  assign n19989 = din[6];
  // registerpackage:102
  assign n19990 = bus_adr == adri;
  // registerpackage:102
  assign n19991 = n19990 ? n19989 : 1'b0;
  // registerpackage:102
  assign n19993 = din[7];
  // registerpackage:102
  assign n19994 = bus_adr == adri;
  // registerpackage:102
  assign n19995 = n19994 ? n19993 : 1'b0;
  // registerpackage:58
  assign n19997 = {n19995, n19991, n19987, n19983, n19979, n19975, n19971, n19967};
  // registerpackage:77
  always @(posedge clk)
    n19998 <= n19958;
  initial
    n19998 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19999 <= n19961;
  initial
    n19999 = 8'b00000000;
endmodule

module lynx_ereg_0_784d24d559
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19874;
  wire n19875;
  wire n19876;
  wire n19877;
  wire n19878;
  wire n19879;
  wire n19880;
  wire n19881;
  wire n19882;
  wire n19883;
  wire n19886;
  wire [7:0] n19887;
  wire [7:0] n19888;
  wire n19890;
  wire [7:0] n19893;
  wire n19897;
  wire n19898;
  wire n19899;
  wire n19901;
  wire n19902;
  wire n19903;
  wire n19905;
  wire n19906;
  wire n19907;
  wire n19909;
  wire n19910;
  wire n19911;
  wire n19913;
  wire n19914;
  wire n19915;
  wire n19917;
  wire n19918;
  wire n19919;
  wire n19921;
  wire n19922;
  wire n19923;
  wire n19925;
  wire n19926;
  wire n19927;
  wire [7:0] n19929;
  reg n19930;
  reg [7:0] n19931;
  assign bus_dout = n19929; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19930; //(module output)
  // registerpackage:67
  assign dout_buffer = n19931;
  // registerpackage:69
  assign adri = 9'b000010001;
  // registerpackage:87
  assign n19874 = bus_adr == adri;
  // registerpackage:87
  assign n19875 = bus_wren & n19874;
  // registerpackage:89
  assign n19876 = bus_din[0];
  // registerpackage:89
  assign n19877 = bus_din[1];
  // registerpackage:89
  assign n19878 = bus_din[2];
  // registerpackage:89
  assign n19879 = bus_din[3];
  // registerpackage:89
  assign n19880 = bus_din[4];
  // registerpackage:89
  assign n19881 = bus_din[5];
  // registerpackage:89
  assign n19882 = bus_din[6];
  // registerpackage:89
  assign n19883 = bus_din[7];
  // registerpackage:87
  assign n19886 = n19875 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19887 = {n19883, n19882, n19881, n19880, n19879, n19878, n19877, n19876};
  // registerpackage:87
  assign n19888 = n19875 ? n19887 : dout_buffer;
  // registerpackage:81
  assign n19890 = bus_rst ? 1'b0 : n19886;
  // registerpackage:81
  assign n19893 = bus_rst ? 8'b00000000 : n19888;
  // registerpackage:102
  assign n19897 = din[0];
  // registerpackage:102
  assign n19898 = bus_adr == adri;
  // registerpackage:102
  assign n19899 = n19898 ? n19897 : 1'b0;
  // registerpackage:102
  assign n19901 = din[1];
  // registerpackage:102
  assign n19902 = bus_adr == adri;
  // registerpackage:102
  assign n19903 = n19902 ? n19901 : 1'b0;
  // registerpackage:102
  assign n19905 = din[2];
  // registerpackage:102
  assign n19906 = bus_adr == adri;
  // registerpackage:102
  assign n19907 = n19906 ? n19905 : 1'b0;
  // registerpackage:102
  assign n19909 = din[3];
  // registerpackage:102
  assign n19910 = bus_adr == adri;
  // registerpackage:102
  assign n19911 = n19910 ? n19909 : 1'b0;
  // registerpackage:102
  assign n19913 = din[4];
  // registerpackage:102
  assign n19914 = bus_adr == adri;
  // registerpackage:102
  assign n19915 = n19914 ? n19913 : 1'b0;
  // registerpackage:102
  assign n19917 = din[5];
  // registerpackage:102
  assign n19918 = bus_adr == adri;
  // registerpackage:102
  assign n19919 = n19918 ? n19917 : 1'b0;
  // registerpackage:102
  assign n19921 = din[6];
  // registerpackage:102
  assign n19922 = bus_adr == adri;
  // registerpackage:102
  assign n19923 = n19922 ? n19921 : 1'b0;
  // registerpackage:102
  assign n19925 = din[7];
  // registerpackage:102
  assign n19926 = bus_adr == adri;
  // registerpackage:102
  assign n19927 = n19926 ? n19925 : 1'b0;
  // registerpackage:58
  assign n19929 = {n19927, n19923, n19919, n19915, n19911, n19907, n19903, n19899};
  // registerpackage:77
  always @(posedge clk)
    n19930 <= n19890;
  initial
    n19930 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19931 <= n19893;
  initial
    n19931 = 8'b00000000;
endmodule

module lynx_ereg_0_1c7d12c0d1
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19806;
  wire n19807;
  wire n19808;
  wire n19809;
  wire n19810;
  wire n19811;
  wire n19812;
  wire n19813;
  wire n19814;
  wire n19815;
  wire n19818;
  wire [7:0] n19819;
  wire [7:0] n19820;
  wire n19822;
  wire [7:0] n19825;
  wire n19829;
  wire n19830;
  wire n19831;
  wire n19833;
  wire n19834;
  wire n19835;
  wire n19837;
  wire n19838;
  wire n19839;
  wire n19841;
  wire n19842;
  wire n19843;
  wire n19845;
  wire n19846;
  wire n19847;
  wire n19849;
  wire n19850;
  wire n19851;
  wire n19853;
  wire n19854;
  wire n19855;
  wire n19857;
  wire n19858;
  wire n19859;
  wire [7:0] n19861;
  reg n19862;
  reg [7:0] n19863;
  assign bus_dout = n19861; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19862; //(module output)
  // registerpackage:67
  assign dout_buffer = n19863;
  // registerpackage:69
  assign adri = 9'b000010000;
  // registerpackage:87
  assign n19806 = bus_adr == adri;
  // registerpackage:87
  assign n19807 = bus_wren & n19806;
  // registerpackage:89
  assign n19808 = bus_din[0];
  // registerpackage:89
  assign n19809 = bus_din[1];
  // registerpackage:89
  assign n19810 = bus_din[2];
  // registerpackage:89
  assign n19811 = bus_din[3];
  // registerpackage:89
  assign n19812 = bus_din[4];
  // registerpackage:89
  assign n19813 = bus_din[5];
  // registerpackage:89
  assign n19814 = bus_din[6];
  // registerpackage:89
  assign n19815 = bus_din[7];
  // registerpackage:87
  assign n19818 = n19807 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19819 = {n19815, n19814, n19813, n19812, n19811, n19810, n19809, n19808};
  // registerpackage:87
  assign n19820 = n19807 ? n19819 : dout_buffer;
  // registerpackage:81
  assign n19822 = bus_rst ? 1'b0 : n19818;
  // registerpackage:81
  assign n19825 = bus_rst ? 8'b00000000 : n19820;
  // registerpackage:102
  assign n19829 = din[0];
  // registerpackage:102
  assign n19830 = bus_adr == adri;
  // registerpackage:102
  assign n19831 = n19830 ? n19829 : 1'b0;
  // registerpackage:102
  assign n19833 = din[1];
  // registerpackage:102
  assign n19834 = bus_adr == adri;
  // registerpackage:102
  assign n19835 = n19834 ? n19833 : 1'b0;
  // registerpackage:102
  assign n19837 = din[2];
  // registerpackage:102
  assign n19838 = bus_adr == adri;
  // registerpackage:102
  assign n19839 = n19838 ? n19837 : 1'b0;
  // registerpackage:102
  assign n19841 = din[3];
  // registerpackage:102
  assign n19842 = bus_adr == adri;
  // registerpackage:102
  assign n19843 = n19842 ? n19841 : 1'b0;
  // registerpackage:102
  assign n19845 = din[4];
  // registerpackage:102
  assign n19846 = bus_adr == adri;
  // registerpackage:102
  assign n19847 = n19846 ? n19845 : 1'b0;
  // registerpackage:102
  assign n19849 = din[5];
  // registerpackage:102
  assign n19850 = bus_adr == adri;
  // registerpackage:102
  assign n19851 = n19850 ? n19849 : 1'b0;
  // registerpackage:102
  assign n19853 = din[6];
  // registerpackage:102
  assign n19854 = bus_adr == adri;
  // registerpackage:102
  assign n19855 = n19854 ? n19853 : 1'b0;
  // registerpackage:102
  assign n19857 = din[7];
  // registerpackage:102
  assign n19858 = bus_adr == adri;
  // registerpackage:102
  assign n19859 = n19858 ? n19857 : 1'b0;
  // registerpackage:58
  assign n19861 = {n19859, n19855, n19851, n19847, n19843, n19839, n19835, n19831};
  // registerpackage:77
  always @(posedge clk)
    n19862 <= n19822;
  initial
    n19862 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19863 <= n19825;
  initial
    n19863 = 8'b00000000;
endmodule

module lynx_ereg_0_f4d6f8138a
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19738;
  wire n19739;
  wire n19740;
  wire n19741;
  wire n19742;
  wire n19743;
  wire n19744;
  wire n19745;
  wire n19746;
  wire n19747;
  wire n19750;
  wire [7:0] n19751;
  wire [7:0] n19752;
  wire n19754;
  wire [7:0] n19757;
  wire n19761;
  wire n19762;
  wire n19763;
  wire n19765;
  wire n19766;
  wire n19767;
  wire n19769;
  wire n19770;
  wire n19771;
  wire n19773;
  wire n19774;
  wire n19775;
  wire n19777;
  wire n19778;
  wire n19779;
  wire n19781;
  wire n19782;
  wire n19783;
  wire n19785;
  wire n19786;
  wire n19787;
  wire n19789;
  wire n19790;
  wire n19791;
  wire [7:0] n19793;
  reg n19794;
  reg [7:0] n19795;
  assign bus_dout = n19793; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19794; //(module output)
  // registerpackage:67
  assign dout_buffer = n19795;
  // registerpackage:69
  assign adri = 9'b000001111;
  // registerpackage:87
  assign n19738 = bus_adr == adri;
  // registerpackage:87
  assign n19739 = bus_wren & n19738;
  // registerpackage:89
  assign n19740 = bus_din[0];
  // registerpackage:89
  assign n19741 = bus_din[1];
  // registerpackage:89
  assign n19742 = bus_din[2];
  // registerpackage:89
  assign n19743 = bus_din[3];
  // registerpackage:89
  assign n19744 = bus_din[4];
  // registerpackage:89
  assign n19745 = bus_din[5];
  // registerpackage:89
  assign n19746 = bus_din[6];
  // registerpackage:89
  assign n19747 = bus_din[7];
  // registerpackage:87
  assign n19750 = n19739 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19751 = {n19747, n19746, n19745, n19744, n19743, n19742, n19741, n19740};
  // registerpackage:87
  assign n19752 = n19739 ? n19751 : dout_buffer;
  // registerpackage:81
  assign n19754 = bus_rst ? 1'b0 : n19750;
  // registerpackage:81
  assign n19757 = bus_rst ? 8'b00000000 : n19752;
  // registerpackage:102
  assign n19761 = din[0];
  // registerpackage:102
  assign n19762 = bus_adr == adri;
  // registerpackage:102
  assign n19763 = n19762 ? n19761 : 1'b0;
  // registerpackage:102
  assign n19765 = din[1];
  // registerpackage:102
  assign n19766 = bus_adr == adri;
  // registerpackage:102
  assign n19767 = n19766 ? n19765 : 1'b0;
  // registerpackage:102
  assign n19769 = din[2];
  // registerpackage:102
  assign n19770 = bus_adr == adri;
  // registerpackage:102
  assign n19771 = n19770 ? n19769 : 1'b0;
  // registerpackage:102
  assign n19773 = din[3];
  // registerpackage:102
  assign n19774 = bus_adr == adri;
  // registerpackage:102
  assign n19775 = n19774 ? n19773 : 1'b0;
  // registerpackage:102
  assign n19777 = din[4];
  // registerpackage:102
  assign n19778 = bus_adr == adri;
  // registerpackage:102
  assign n19779 = n19778 ? n19777 : 1'b0;
  // registerpackage:102
  assign n19781 = din[5];
  // registerpackage:102
  assign n19782 = bus_adr == adri;
  // registerpackage:102
  assign n19783 = n19782 ? n19781 : 1'b0;
  // registerpackage:102
  assign n19785 = din[6];
  // registerpackage:102
  assign n19786 = bus_adr == adri;
  // registerpackage:102
  assign n19787 = n19786 ? n19785 : 1'b0;
  // registerpackage:102
  assign n19789 = din[7];
  // registerpackage:102
  assign n19790 = bus_adr == adri;
  // registerpackage:102
  assign n19791 = n19790 ? n19789 : 1'b0;
  // registerpackage:58
  assign n19793 = {n19791, n19787, n19783, n19779, n19775, n19771, n19767, n19763};
  // registerpackage:77
  always @(posedge clk)
    n19794 <= n19754;
  initial
    n19794 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19795 <= n19757;
  initial
    n19795 = 8'b00000000;
endmodule

module lynx_ereg_0_6c5f9610c6
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19670;
  wire n19671;
  wire n19672;
  wire n19673;
  wire n19674;
  wire n19675;
  wire n19676;
  wire n19677;
  wire n19678;
  wire n19679;
  wire n19682;
  wire [7:0] n19683;
  wire [7:0] n19684;
  wire n19686;
  wire [7:0] n19689;
  wire n19693;
  wire n19694;
  wire n19695;
  wire n19697;
  wire n19698;
  wire n19699;
  wire n19701;
  wire n19702;
  wire n19703;
  wire n19705;
  wire n19706;
  wire n19707;
  wire n19709;
  wire n19710;
  wire n19711;
  wire n19713;
  wire n19714;
  wire n19715;
  wire n19717;
  wire n19718;
  wire n19719;
  wire n19721;
  wire n19722;
  wire n19723;
  wire [7:0] n19725;
  reg n19726;
  reg [7:0] n19727;
  assign bus_dout = n19725; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19726; //(module output)
  // registerpackage:67
  assign dout_buffer = n19727;
  // registerpackage:69
  assign adri = 9'b000001110;
  // registerpackage:87
  assign n19670 = bus_adr == adri;
  // registerpackage:87
  assign n19671 = bus_wren & n19670;
  // registerpackage:89
  assign n19672 = bus_din[0];
  // registerpackage:89
  assign n19673 = bus_din[1];
  // registerpackage:89
  assign n19674 = bus_din[2];
  // registerpackage:89
  assign n19675 = bus_din[3];
  // registerpackage:89
  assign n19676 = bus_din[4];
  // registerpackage:89
  assign n19677 = bus_din[5];
  // registerpackage:89
  assign n19678 = bus_din[6];
  // registerpackage:89
  assign n19679 = bus_din[7];
  // registerpackage:87
  assign n19682 = n19671 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19683 = {n19679, n19678, n19677, n19676, n19675, n19674, n19673, n19672};
  // registerpackage:87
  assign n19684 = n19671 ? n19683 : dout_buffer;
  // registerpackage:81
  assign n19686 = bus_rst ? 1'b0 : n19682;
  // registerpackage:81
  assign n19689 = bus_rst ? 8'b00000000 : n19684;
  // registerpackage:102
  assign n19693 = din[0];
  // registerpackage:102
  assign n19694 = bus_adr == adri;
  // registerpackage:102
  assign n19695 = n19694 ? n19693 : 1'b0;
  // registerpackage:102
  assign n19697 = din[1];
  // registerpackage:102
  assign n19698 = bus_adr == adri;
  // registerpackage:102
  assign n19699 = n19698 ? n19697 : 1'b0;
  // registerpackage:102
  assign n19701 = din[2];
  // registerpackage:102
  assign n19702 = bus_adr == adri;
  // registerpackage:102
  assign n19703 = n19702 ? n19701 : 1'b0;
  // registerpackage:102
  assign n19705 = din[3];
  // registerpackage:102
  assign n19706 = bus_adr == adri;
  // registerpackage:102
  assign n19707 = n19706 ? n19705 : 1'b0;
  // registerpackage:102
  assign n19709 = din[4];
  // registerpackage:102
  assign n19710 = bus_adr == adri;
  // registerpackage:102
  assign n19711 = n19710 ? n19709 : 1'b0;
  // registerpackage:102
  assign n19713 = din[5];
  // registerpackage:102
  assign n19714 = bus_adr == adri;
  // registerpackage:102
  assign n19715 = n19714 ? n19713 : 1'b0;
  // registerpackage:102
  assign n19717 = din[6];
  // registerpackage:102
  assign n19718 = bus_adr == adri;
  // registerpackage:102
  assign n19719 = n19718 ? n19717 : 1'b0;
  // registerpackage:102
  assign n19721 = din[7];
  // registerpackage:102
  assign n19722 = bus_adr == adri;
  // registerpackage:102
  assign n19723 = n19722 ? n19721 : 1'b0;
  // registerpackage:58
  assign n19725 = {n19723, n19719, n19715, n19711, n19707, n19703, n19699, n19695};
  // registerpackage:77
  always @(posedge clk)
    n19726 <= n19686;
  initial
    n19726 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19727 <= n19689;
  initial
    n19727 = 8'b00000000;
endmodule

module lynx_ereg_0_a9819abc11
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19602;
  wire n19603;
  wire n19604;
  wire n19605;
  wire n19606;
  wire n19607;
  wire n19608;
  wire n19609;
  wire n19610;
  wire n19611;
  wire n19614;
  wire [7:0] n19615;
  wire [7:0] n19616;
  wire n19618;
  wire [7:0] n19621;
  wire n19625;
  wire n19626;
  wire n19627;
  wire n19629;
  wire n19630;
  wire n19631;
  wire n19633;
  wire n19634;
  wire n19635;
  wire n19637;
  wire n19638;
  wire n19639;
  wire n19641;
  wire n19642;
  wire n19643;
  wire n19645;
  wire n19646;
  wire n19647;
  wire n19649;
  wire n19650;
  wire n19651;
  wire n19653;
  wire n19654;
  wire n19655;
  wire [7:0] n19657;
  reg n19658;
  reg [7:0] n19659;
  assign bus_dout = n19657; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19658; //(module output)
  // registerpackage:67
  assign dout_buffer = n19659;
  // registerpackage:69
  assign adri = 9'b000001101;
  // registerpackage:87
  assign n19602 = bus_adr == adri;
  // registerpackage:87
  assign n19603 = bus_wren & n19602;
  // registerpackage:89
  assign n19604 = bus_din[0];
  // registerpackage:89
  assign n19605 = bus_din[1];
  // registerpackage:89
  assign n19606 = bus_din[2];
  // registerpackage:89
  assign n19607 = bus_din[3];
  // registerpackage:89
  assign n19608 = bus_din[4];
  // registerpackage:89
  assign n19609 = bus_din[5];
  // registerpackage:89
  assign n19610 = bus_din[6];
  // registerpackage:89
  assign n19611 = bus_din[7];
  // registerpackage:87
  assign n19614 = n19603 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19615 = {n19611, n19610, n19609, n19608, n19607, n19606, n19605, n19604};
  // registerpackage:87
  assign n19616 = n19603 ? n19615 : dout_buffer;
  // registerpackage:81
  assign n19618 = bus_rst ? 1'b0 : n19614;
  // registerpackage:81
  assign n19621 = bus_rst ? 8'b00000000 : n19616;
  // registerpackage:102
  assign n19625 = din[0];
  // registerpackage:102
  assign n19626 = bus_adr == adri;
  // registerpackage:102
  assign n19627 = n19626 ? n19625 : 1'b0;
  // registerpackage:102
  assign n19629 = din[1];
  // registerpackage:102
  assign n19630 = bus_adr == adri;
  // registerpackage:102
  assign n19631 = n19630 ? n19629 : 1'b0;
  // registerpackage:102
  assign n19633 = din[2];
  // registerpackage:102
  assign n19634 = bus_adr == adri;
  // registerpackage:102
  assign n19635 = n19634 ? n19633 : 1'b0;
  // registerpackage:102
  assign n19637 = din[3];
  // registerpackage:102
  assign n19638 = bus_adr == adri;
  // registerpackage:102
  assign n19639 = n19638 ? n19637 : 1'b0;
  // registerpackage:102
  assign n19641 = din[4];
  // registerpackage:102
  assign n19642 = bus_adr == adri;
  // registerpackage:102
  assign n19643 = n19642 ? n19641 : 1'b0;
  // registerpackage:102
  assign n19645 = din[5];
  // registerpackage:102
  assign n19646 = bus_adr == adri;
  // registerpackage:102
  assign n19647 = n19646 ? n19645 : 1'b0;
  // registerpackage:102
  assign n19649 = din[6];
  // registerpackage:102
  assign n19650 = bus_adr == adri;
  // registerpackage:102
  assign n19651 = n19650 ? n19649 : 1'b0;
  // registerpackage:102
  assign n19653 = din[7];
  // registerpackage:102
  assign n19654 = bus_adr == adri;
  // registerpackage:102
  assign n19655 = n19654 ? n19653 : 1'b0;
  // registerpackage:58
  assign n19657 = {n19655, n19651, n19647, n19643, n19639, n19635, n19631, n19627};
  // registerpackage:77
  always @(posedge clk)
    n19658 <= n19618;
  initial
    n19658 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19659 <= n19621;
  initial
    n19659 = 8'b00000000;
endmodule

module lynx_ereg_0_6d2406e9f7
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19534;
  wire n19535;
  wire n19536;
  wire n19537;
  wire n19538;
  wire n19539;
  wire n19540;
  wire n19541;
  wire n19542;
  wire n19543;
  wire n19546;
  wire [7:0] n19547;
  wire [7:0] n19548;
  wire n19550;
  wire [7:0] n19553;
  wire n19557;
  wire n19558;
  wire n19559;
  wire n19561;
  wire n19562;
  wire n19563;
  wire n19565;
  wire n19566;
  wire n19567;
  wire n19569;
  wire n19570;
  wire n19571;
  wire n19573;
  wire n19574;
  wire n19575;
  wire n19577;
  wire n19578;
  wire n19579;
  wire n19581;
  wire n19582;
  wire n19583;
  wire n19585;
  wire n19586;
  wire n19587;
  wire [7:0] n19589;
  reg n19590;
  reg [7:0] n19591;
  assign bus_dout = n19589; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19590; //(module output)
  // registerpackage:67
  assign dout_buffer = n19591;
  // registerpackage:69
  assign adri = 9'b000001100;
  // registerpackage:87
  assign n19534 = bus_adr == adri;
  // registerpackage:87
  assign n19535 = bus_wren & n19534;
  // registerpackage:89
  assign n19536 = bus_din[0];
  // registerpackage:89
  assign n19537 = bus_din[1];
  // registerpackage:89
  assign n19538 = bus_din[2];
  // registerpackage:89
  assign n19539 = bus_din[3];
  // registerpackage:89
  assign n19540 = bus_din[4];
  // registerpackage:89
  assign n19541 = bus_din[5];
  // registerpackage:89
  assign n19542 = bus_din[6];
  // registerpackage:89
  assign n19543 = bus_din[7];
  // registerpackage:87
  assign n19546 = n19535 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19547 = {n19543, n19542, n19541, n19540, n19539, n19538, n19537, n19536};
  // registerpackage:87
  assign n19548 = n19535 ? n19547 : dout_buffer;
  // registerpackage:81
  assign n19550 = bus_rst ? 1'b0 : n19546;
  // registerpackage:81
  assign n19553 = bus_rst ? 8'b00000000 : n19548;
  // registerpackage:102
  assign n19557 = din[0];
  // registerpackage:102
  assign n19558 = bus_adr == adri;
  // registerpackage:102
  assign n19559 = n19558 ? n19557 : 1'b0;
  // registerpackage:102
  assign n19561 = din[1];
  // registerpackage:102
  assign n19562 = bus_adr == adri;
  // registerpackage:102
  assign n19563 = n19562 ? n19561 : 1'b0;
  // registerpackage:102
  assign n19565 = din[2];
  // registerpackage:102
  assign n19566 = bus_adr == adri;
  // registerpackage:102
  assign n19567 = n19566 ? n19565 : 1'b0;
  // registerpackage:102
  assign n19569 = din[3];
  // registerpackage:102
  assign n19570 = bus_adr == adri;
  // registerpackage:102
  assign n19571 = n19570 ? n19569 : 1'b0;
  // registerpackage:102
  assign n19573 = din[4];
  // registerpackage:102
  assign n19574 = bus_adr == adri;
  // registerpackage:102
  assign n19575 = n19574 ? n19573 : 1'b0;
  // registerpackage:102
  assign n19577 = din[5];
  // registerpackage:102
  assign n19578 = bus_adr == adri;
  // registerpackage:102
  assign n19579 = n19578 ? n19577 : 1'b0;
  // registerpackage:102
  assign n19581 = din[6];
  // registerpackage:102
  assign n19582 = bus_adr == adri;
  // registerpackage:102
  assign n19583 = n19582 ? n19581 : 1'b0;
  // registerpackage:102
  assign n19585 = din[7];
  // registerpackage:102
  assign n19586 = bus_adr == adri;
  // registerpackage:102
  assign n19587 = n19586 ? n19585 : 1'b0;
  // registerpackage:58
  assign n19589 = {n19587, n19583, n19579, n19575, n19571, n19567, n19563, n19559};
  // registerpackage:77
  always @(posedge clk)
    n19590 <= n19550;
  initial
    n19590 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19591 <= n19553;
  initial
    n19591 = 8'b00000000;
endmodule

module lynx_ereg_0_8e8f12c220
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19466;
  wire n19467;
  wire n19468;
  wire n19469;
  wire n19470;
  wire n19471;
  wire n19472;
  wire n19473;
  wire n19474;
  wire n19475;
  wire n19478;
  wire [7:0] n19479;
  wire [7:0] n19480;
  wire n19482;
  wire [7:0] n19485;
  wire n19489;
  wire n19490;
  wire n19491;
  wire n19493;
  wire n19494;
  wire n19495;
  wire n19497;
  wire n19498;
  wire n19499;
  wire n19501;
  wire n19502;
  wire n19503;
  wire n19505;
  wire n19506;
  wire n19507;
  wire n19509;
  wire n19510;
  wire n19511;
  wire n19513;
  wire n19514;
  wire n19515;
  wire n19517;
  wire n19518;
  wire n19519;
  wire [7:0] n19521;
  reg n19522;
  reg [7:0] n19523;
  assign bus_dout = n19521; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19522; //(module output)
  // registerpackage:67
  assign dout_buffer = n19523;
  // registerpackage:69
  assign adri = 9'b000001011;
  // registerpackage:87
  assign n19466 = bus_adr == adri;
  // registerpackage:87
  assign n19467 = bus_wren & n19466;
  // registerpackage:89
  assign n19468 = bus_din[0];
  // registerpackage:89
  assign n19469 = bus_din[1];
  // registerpackage:89
  assign n19470 = bus_din[2];
  // registerpackage:89
  assign n19471 = bus_din[3];
  // registerpackage:89
  assign n19472 = bus_din[4];
  // registerpackage:89
  assign n19473 = bus_din[5];
  // registerpackage:89
  assign n19474 = bus_din[6];
  // registerpackage:89
  assign n19475 = bus_din[7];
  // registerpackage:87
  assign n19478 = n19467 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19479 = {n19475, n19474, n19473, n19472, n19471, n19470, n19469, n19468};
  // registerpackage:87
  assign n19480 = n19467 ? n19479 : dout_buffer;
  // registerpackage:81
  assign n19482 = bus_rst ? 1'b0 : n19478;
  // registerpackage:81
  assign n19485 = bus_rst ? 8'b00000000 : n19480;
  // registerpackage:102
  assign n19489 = din[0];
  // registerpackage:102
  assign n19490 = bus_adr == adri;
  // registerpackage:102
  assign n19491 = n19490 ? n19489 : 1'b0;
  // registerpackage:102
  assign n19493 = din[1];
  // registerpackage:102
  assign n19494 = bus_adr == adri;
  // registerpackage:102
  assign n19495 = n19494 ? n19493 : 1'b0;
  // registerpackage:102
  assign n19497 = din[2];
  // registerpackage:102
  assign n19498 = bus_adr == adri;
  // registerpackage:102
  assign n19499 = n19498 ? n19497 : 1'b0;
  // registerpackage:102
  assign n19501 = din[3];
  // registerpackage:102
  assign n19502 = bus_adr == adri;
  // registerpackage:102
  assign n19503 = n19502 ? n19501 : 1'b0;
  // registerpackage:102
  assign n19505 = din[4];
  // registerpackage:102
  assign n19506 = bus_adr == adri;
  // registerpackage:102
  assign n19507 = n19506 ? n19505 : 1'b0;
  // registerpackage:102
  assign n19509 = din[5];
  // registerpackage:102
  assign n19510 = bus_adr == adri;
  // registerpackage:102
  assign n19511 = n19510 ? n19509 : 1'b0;
  // registerpackage:102
  assign n19513 = din[6];
  // registerpackage:102
  assign n19514 = bus_adr == adri;
  // registerpackage:102
  assign n19515 = n19514 ? n19513 : 1'b0;
  // registerpackage:102
  assign n19517 = din[7];
  // registerpackage:102
  assign n19518 = bus_adr == adri;
  // registerpackage:102
  assign n19519 = n19518 ? n19517 : 1'b0;
  // registerpackage:58
  assign n19521 = {n19519, n19515, n19511, n19507, n19503, n19499, n19495, n19491};
  // registerpackage:77
  always @(posedge clk)
    n19522 <= n19482;
  initial
    n19522 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19523 <= n19485;
  initial
    n19523 = 8'b00000000;
endmodule

module lynx_ereg_0_fdad69363e
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19398;
  wire n19399;
  wire n19400;
  wire n19401;
  wire n19402;
  wire n19403;
  wire n19404;
  wire n19405;
  wire n19406;
  wire n19407;
  wire n19410;
  wire [7:0] n19411;
  wire [7:0] n19412;
  wire n19414;
  wire [7:0] n19417;
  wire n19421;
  wire n19422;
  wire n19423;
  wire n19425;
  wire n19426;
  wire n19427;
  wire n19429;
  wire n19430;
  wire n19431;
  wire n19433;
  wire n19434;
  wire n19435;
  wire n19437;
  wire n19438;
  wire n19439;
  wire n19441;
  wire n19442;
  wire n19443;
  wire n19445;
  wire n19446;
  wire n19447;
  wire n19449;
  wire n19450;
  wire n19451;
  wire [7:0] n19453;
  reg n19454;
  reg [7:0] n19455;
  assign bus_dout = n19453; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19454; //(module output)
  // registerpackage:67
  assign dout_buffer = n19455;
  // registerpackage:69
  assign adri = 9'b000001010;
  // registerpackage:87
  assign n19398 = bus_adr == adri;
  // registerpackage:87
  assign n19399 = bus_wren & n19398;
  // registerpackage:89
  assign n19400 = bus_din[0];
  // registerpackage:89
  assign n19401 = bus_din[1];
  // registerpackage:89
  assign n19402 = bus_din[2];
  // registerpackage:89
  assign n19403 = bus_din[3];
  // registerpackage:89
  assign n19404 = bus_din[4];
  // registerpackage:89
  assign n19405 = bus_din[5];
  // registerpackage:89
  assign n19406 = bus_din[6];
  // registerpackage:89
  assign n19407 = bus_din[7];
  // registerpackage:87
  assign n19410 = n19399 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19411 = {n19407, n19406, n19405, n19404, n19403, n19402, n19401, n19400};
  // registerpackage:87
  assign n19412 = n19399 ? n19411 : dout_buffer;
  // registerpackage:81
  assign n19414 = bus_rst ? 1'b0 : n19410;
  // registerpackage:81
  assign n19417 = bus_rst ? 8'b00000000 : n19412;
  // registerpackage:102
  assign n19421 = din[0];
  // registerpackage:102
  assign n19422 = bus_adr == adri;
  // registerpackage:102
  assign n19423 = n19422 ? n19421 : 1'b0;
  // registerpackage:102
  assign n19425 = din[1];
  // registerpackage:102
  assign n19426 = bus_adr == adri;
  // registerpackage:102
  assign n19427 = n19426 ? n19425 : 1'b0;
  // registerpackage:102
  assign n19429 = din[2];
  // registerpackage:102
  assign n19430 = bus_adr == adri;
  // registerpackage:102
  assign n19431 = n19430 ? n19429 : 1'b0;
  // registerpackage:102
  assign n19433 = din[3];
  // registerpackage:102
  assign n19434 = bus_adr == adri;
  // registerpackage:102
  assign n19435 = n19434 ? n19433 : 1'b0;
  // registerpackage:102
  assign n19437 = din[4];
  // registerpackage:102
  assign n19438 = bus_adr == adri;
  // registerpackage:102
  assign n19439 = n19438 ? n19437 : 1'b0;
  // registerpackage:102
  assign n19441 = din[5];
  // registerpackage:102
  assign n19442 = bus_adr == adri;
  // registerpackage:102
  assign n19443 = n19442 ? n19441 : 1'b0;
  // registerpackage:102
  assign n19445 = din[6];
  // registerpackage:102
  assign n19446 = bus_adr == adri;
  // registerpackage:102
  assign n19447 = n19446 ? n19445 : 1'b0;
  // registerpackage:102
  assign n19449 = din[7];
  // registerpackage:102
  assign n19450 = bus_adr == adri;
  // registerpackage:102
  assign n19451 = n19450 ? n19449 : 1'b0;
  // registerpackage:58
  assign n19453 = {n19451, n19447, n19443, n19439, n19435, n19431, n19427, n19423};
  // registerpackage:77
  always @(posedge clk)
    n19454 <= n19414;
  initial
    n19454 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19455 <= n19417;
  initial
    n19455 = 8'b00000000;
endmodule

module lynx_ereg_0_ff2dd86ea8
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19330;
  wire n19331;
  wire n19332;
  wire n19333;
  wire n19334;
  wire n19335;
  wire n19336;
  wire n19337;
  wire n19338;
  wire n19339;
  wire n19342;
  wire [7:0] n19343;
  wire [7:0] n19344;
  wire n19346;
  wire [7:0] n19349;
  wire n19353;
  wire n19354;
  wire n19355;
  wire n19357;
  wire n19358;
  wire n19359;
  wire n19361;
  wire n19362;
  wire n19363;
  wire n19365;
  wire n19366;
  wire n19367;
  wire n19369;
  wire n19370;
  wire n19371;
  wire n19373;
  wire n19374;
  wire n19375;
  wire n19377;
  wire n19378;
  wire n19379;
  wire n19381;
  wire n19382;
  wire n19383;
  wire [7:0] n19385;
  reg n19386;
  reg [7:0] n19387;
  assign bus_dout = n19385; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19386; //(module output)
  // registerpackage:67
  assign dout_buffer = n19387;
  // registerpackage:69
  assign adri = 9'b000001001;
  // registerpackage:87
  assign n19330 = bus_adr == adri;
  // registerpackage:87
  assign n19331 = bus_wren & n19330;
  // registerpackage:89
  assign n19332 = bus_din[0];
  // registerpackage:89
  assign n19333 = bus_din[1];
  // registerpackage:89
  assign n19334 = bus_din[2];
  // registerpackage:89
  assign n19335 = bus_din[3];
  // registerpackage:89
  assign n19336 = bus_din[4];
  // registerpackage:89
  assign n19337 = bus_din[5];
  // registerpackage:89
  assign n19338 = bus_din[6];
  // registerpackage:89
  assign n19339 = bus_din[7];
  // registerpackage:87
  assign n19342 = n19331 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19343 = {n19339, n19338, n19337, n19336, n19335, n19334, n19333, n19332};
  // registerpackage:87
  assign n19344 = n19331 ? n19343 : dout_buffer;
  // registerpackage:81
  assign n19346 = bus_rst ? 1'b0 : n19342;
  // registerpackage:81
  assign n19349 = bus_rst ? 8'b00000000 : n19344;
  // registerpackage:102
  assign n19353 = din[0];
  // registerpackage:102
  assign n19354 = bus_adr == adri;
  // registerpackage:102
  assign n19355 = n19354 ? n19353 : 1'b0;
  // registerpackage:102
  assign n19357 = din[1];
  // registerpackage:102
  assign n19358 = bus_adr == adri;
  // registerpackage:102
  assign n19359 = n19358 ? n19357 : 1'b0;
  // registerpackage:102
  assign n19361 = din[2];
  // registerpackage:102
  assign n19362 = bus_adr == adri;
  // registerpackage:102
  assign n19363 = n19362 ? n19361 : 1'b0;
  // registerpackage:102
  assign n19365 = din[3];
  // registerpackage:102
  assign n19366 = bus_adr == adri;
  // registerpackage:102
  assign n19367 = n19366 ? n19365 : 1'b0;
  // registerpackage:102
  assign n19369 = din[4];
  // registerpackage:102
  assign n19370 = bus_adr == adri;
  // registerpackage:102
  assign n19371 = n19370 ? n19369 : 1'b0;
  // registerpackage:102
  assign n19373 = din[5];
  // registerpackage:102
  assign n19374 = bus_adr == adri;
  // registerpackage:102
  assign n19375 = n19374 ? n19373 : 1'b0;
  // registerpackage:102
  assign n19377 = din[6];
  // registerpackage:102
  assign n19378 = bus_adr == adri;
  // registerpackage:102
  assign n19379 = n19378 ? n19377 : 1'b0;
  // registerpackage:102
  assign n19381 = din[7];
  // registerpackage:102
  assign n19382 = bus_adr == adri;
  // registerpackage:102
  assign n19383 = n19382 ? n19381 : 1'b0;
  // registerpackage:58
  assign n19385 = {n19383, n19379, n19375, n19371, n19367, n19363, n19359, n19355};
  // registerpackage:77
  always @(posedge clk)
    n19386 <= n19346;
  initial
    n19386 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19387 <= n19349;
  initial
    n19387 = 8'b00000000;
endmodule

module lynx_ereg_0_9c1e8f4ff1
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19262;
  wire n19263;
  wire n19264;
  wire n19265;
  wire n19266;
  wire n19267;
  wire n19268;
  wire n19269;
  wire n19270;
  wire n19271;
  wire n19274;
  wire [7:0] n19275;
  wire [7:0] n19276;
  wire n19278;
  wire [7:0] n19281;
  wire n19285;
  wire n19286;
  wire n19287;
  wire n19289;
  wire n19290;
  wire n19291;
  wire n19293;
  wire n19294;
  wire n19295;
  wire n19297;
  wire n19298;
  wire n19299;
  wire n19301;
  wire n19302;
  wire n19303;
  wire n19305;
  wire n19306;
  wire n19307;
  wire n19309;
  wire n19310;
  wire n19311;
  wire n19313;
  wire n19314;
  wire n19315;
  wire [7:0] n19317;
  reg n19318;
  reg [7:0] n19319;
  assign bus_dout = n19317; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19318; //(module output)
  // registerpackage:67
  assign dout_buffer = n19319;
  // registerpackage:69
  assign adri = 9'b000001000;
  // registerpackage:87
  assign n19262 = bus_adr == adri;
  // registerpackage:87
  assign n19263 = bus_wren & n19262;
  // registerpackage:89
  assign n19264 = bus_din[0];
  // registerpackage:89
  assign n19265 = bus_din[1];
  // registerpackage:89
  assign n19266 = bus_din[2];
  // registerpackage:89
  assign n19267 = bus_din[3];
  // registerpackage:89
  assign n19268 = bus_din[4];
  // registerpackage:89
  assign n19269 = bus_din[5];
  // registerpackage:89
  assign n19270 = bus_din[6];
  // registerpackage:89
  assign n19271 = bus_din[7];
  // registerpackage:87
  assign n19274 = n19263 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19275 = {n19271, n19270, n19269, n19268, n19267, n19266, n19265, n19264};
  // registerpackage:87
  assign n19276 = n19263 ? n19275 : dout_buffer;
  // registerpackage:81
  assign n19278 = bus_rst ? 1'b0 : n19274;
  // registerpackage:81
  assign n19281 = bus_rst ? 8'b00000000 : n19276;
  // registerpackage:102
  assign n19285 = din[0];
  // registerpackage:102
  assign n19286 = bus_adr == adri;
  // registerpackage:102
  assign n19287 = n19286 ? n19285 : 1'b0;
  // registerpackage:102
  assign n19289 = din[1];
  // registerpackage:102
  assign n19290 = bus_adr == adri;
  // registerpackage:102
  assign n19291 = n19290 ? n19289 : 1'b0;
  // registerpackage:102
  assign n19293 = din[2];
  // registerpackage:102
  assign n19294 = bus_adr == adri;
  // registerpackage:102
  assign n19295 = n19294 ? n19293 : 1'b0;
  // registerpackage:102
  assign n19297 = din[3];
  // registerpackage:102
  assign n19298 = bus_adr == adri;
  // registerpackage:102
  assign n19299 = n19298 ? n19297 : 1'b0;
  // registerpackage:102
  assign n19301 = din[4];
  // registerpackage:102
  assign n19302 = bus_adr == adri;
  // registerpackage:102
  assign n19303 = n19302 ? n19301 : 1'b0;
  // registerpackage:102
  assign n19305 = din[5];
  // registerpackage:102
  assign n19306 = bus_adr == adri;
  // registerpackage:102
  assign n19307 = n19306 ? n19305 : 1'b0;
  // registerpackage:102
  assign n19309 = din[6];
  // registerpackage:102
  assign n19310 = bus_adr == adri;
  // registerpackage:102
  assign n19311 = n19310 ? n19309 : 1'b0;
  // registerpackage:102
  assign n19313 = din[7];
  // registerpackage:102
  assign n19314 = bus_adr == adri;
  // registerpackage:102
  assign n19315 = n19314 ? n19313 : 1'b0;
  // registerpackage:58
  assign n19317 = {n19315, n19311, n19307, n19303, n19299, n19295, n19291, n19287};
  // registerpackage:77
  always @(posedge clk)
    n19318 <= n19278;
  initial
    n19318 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19319 <= n19281;
  initial
    n19319 = 8'b00000000;
endmodule

module lynx_ereg_0_bcfd9ca140
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19194;
  wire n19195;
  wire n19196;
  wire n19197;
  wire n19198;
  wire n19199;
  wire n19200;
  wire n19201;
  wire n19202;
  wire n19203;
  wire n19206;
  wire [7:0] n19207;
  wire [7:0] n19208;
  wire n19210;
  wire [7:0] n19213;
  wire n19217;
  wire n19218;
  wire n19219;
  wire n19221;
  wire n19222;
  wire n19223;
  wire n19225;
  wire n19226;
  wire n19227;
  wire n19229;
  wire n19230;
  wire n19231;
  wire n19233;
  wire n19234;
  wire n19235;
  wire n19237;
  wire n19238;
  wire n19239;
  wire n19241;
  wire n19242;
  wire n19243;
  wire n19245;
  wire n19246;
  wire n19247;
  wire [7:0] n19249;
  reg n19250;
  reg [7:0] n19251;
  assign bus_dout = n19249; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19250; //(module output)
  // registerpackage:67
  assign dout_buffer = n19251;
  // registerpackage:69
  assign adri = 9'b000000111;
  // registerpackage:87
  assign n19194 = bus_adr == adri;
  // registerpackage:87
  assign n19195 = bus_wren & n19194;
  // registerpackage:89
  assign n19196 = bus_din[0];
  // registerpackage:89
  assign n19197 = bus_din[1];
  // registerpackage:89
  assign n19198 = bus_din[2];
  // registerpackage:89
  assign n19199 = bus_din[3];
  // registerpackage:89
  assign n19200 = bus_din[4];
  // registerpackage:89
  assign n19201 = bus_din[5];
  // registerpackage:89
  assign n19202 = bus_din[6];
  // registerpackage:89
  assign n19203 = bus_din[7];
  // registerpackage:87
  assign n19206 = n19195 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19207 = {n19203, n19202, n19201, n19200, n19199, n19198, n19197, n19196};
  // registerpackage:87
  assign n19208 = n19195 ? n19207 : dout_buffer;
  // registerpackage:81
  assign n19210 = bus_rst ? 1'b0 : n19206;
  // registerpackage:81
  assign n19213 = bus_rst ? 8'b00000000 : n19208;
  // registerpackage:102
  assign n19217 = din[0];
  // registerpackage:102
  assign n19218 = bus_adr == adri;
  // registerpackage:102
  assign n19219 = n19218 ? n19217 : 1'b0;
  // registerpackage:102
  assign n19221 = din[1];
  // registerpackage:102
  assign n19222 = bus_adr == adri;
  // registerpackage:102
  assign n19223 = n19222 ? n19221 : 1'b0;
  // registerpackage:102
  assign n19225 = din[2];
  // registerpackage:102
  assign n19226 = bus_adr == adri;
  // registerpackage:102
  assign n19227 = n19226 ? n19225 : 1'b0;
  // registerpackage:102
  assign n19229 = din[3];
  // registerpackage:102
  assign n19230 = bus_adr == adri;
  // registerpackage:102
  assign n19231 = n19230 ? n19229 : 1'b0;
  // registerpackage:102
  assign n19233 = din[4];
  // registerpackage:102
  assign n19234 = bus_adr == adri;
  // registerpackage:102
  assign n19235 = n19234 ? n19233 : 1'b0;
  // registerpackage:102
  assign n19237 = din[5];
  // registerpackage:102
  assign n19238 = bus_adr == adri;
  // registerpackage:102
  assign n19239 = n19238 ? n19237 : 1'b0;
  // registerpackage:102
  assign n19241 = din[6];
  // registerpackage:102
  assign n19242 = bus_adr == adri;
  // registerpackage:102
  assign n19243 = n19242 ? n19241 : 1'b0;
  // registerpackage:102
  assign n19245 = din[7];
  // registerpackage:102
  assign n19246 = bus_adr == adri;
  // registerpackage:102
  assign n19247 = n19246 ? n19245 : 1'b0;
  // registerpackage:58
  assign n19249 = {n19247, n19243, n19239, n19235, n19231, n19227, n19223, n19219};
  // registerpackage:77
  always @(posedge clk)
    n19250 <= n19210;
  initial
    n19250 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19251 <= n19213;
  initial
    n19251 = 8'b00000000;
endmodule

module lynx_ereg_0_a15055343f
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19126;
  wire n19127;
  wire n19128;
  wire n19129;
  wire n19130;
  wire n19131;
  wire n19132;
  wire n19133;
  wire n19134;
  wire n19135;
  wire n19138;
  wire [7:0] n19139;
  wire [7:0] n19140;
  wire n19142;
  wire [7:0] n19145;
  wire n19149;
  wire n19150;
  wire n19151;
  wire n19153;
  wire n19154;
  wire n19155;
  wire n19157;
  wire n19158;
  wire n19159;
  wire n19161;
  wire n19162;
  wire n19163;
  wire n19165;
  wire n19166;
  wire n19167;
  wire n19169;
  wire n19170;
  wire n19171;
  wire n19173;
  wire n19174;
  wire n19175;
  wire n19177;
  wire n19178;
  wire n19179;
  wire [7:0] n19181;
  reg n19182;
  reg [7:0] n19183;
  assign bus_dout = n19181; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19182; //(module output)
  // registerpackage:67
  assign dout_buffer = n19183;
  // registerpackage:69
  assign adri = 9'b000000110;
  // registerpackage:87
  assign n19126 = bus_adr == adri;
  // registerpackage:87
  assign n19127 = bus_wren & n19126;
  // registerpackage:89
  assign n19128 = bus_din[0];
  // registerpackage:89
  assign n19129 = bus_din[1];
  // registerpackage:89
  assign n19130 = bus_din[2];
  // registerpackage:89
  assign n19131 = bus_din[3];
  // registerpackage:89
  assign n19132 = bus_din[4];
  // registerpackage:89
  assign n19133 = bus_din[5];
  // registerpackage:89
  assign n19134 = bus_din[6];
  // registerpackage:89
  assign n19135 = bus_din[7];
  // registerpackage:87
  assign n19138 = n19127 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19139 = {n19135, n19134, n19133, n19132, n19131, n19130, n19129, n19128};
  // registerpackage:87
  assign n19140 = n19127 ? n19139 : dout_buffer;
  // registerpackage:81
  assign n19142 = bus_rst ? 1'b0 : n19138;
  // registerpackage:81
  assign n19145 = bus_rst ? 8'b00000000 : n19140;
  // registerpackage:102
  assign n19149 = din[0];
  // registerpackage:102
  assign n19150 = bus_adr == adri;
  // registerpackage:102
  assign n19151 = n19150 ? n19149 : 1'b0;
  // registerpackage:102
  assign n19153 = din[1];
  // registerpackage:102
  assign n19154 = bus_adr == adri;
  // registerpackage:102
  assign n19155 = n19154 ? n19153 : 1'b0;
  // registerpackage:102
  assign n19157 = din[2];
  // registerpackage:102
  assign n19158 = bus_adr == adri;
  // registerpackage:102
  assign n19159 = n19158 ? n19157 : 1'b0;
  // registerpackage:102
  assign n19161 = din[3];
  // registerpackage:102
  assign n19162 = bus_adr == adri;
  // registerpackage:102
  assign n19163 = n19162 ? n19161 : 1'b0;
  // registerpackage:102
  assign n19165 = din[4];
  // registerpackage:102
  assign n19166 = bus_adr == adri;
  // registerpackage:102
  assign n19167 = n19166 ? n19165 : 1'b0;
  // registerpackage:102
  assign n19169 = din[5];
  // registerpackage:102
  assign n19170 = bus_adr == adri;
  // registerpackage:102
  assign n19171 = n19170 ? n19169 : 1'b0;
  // registerpackage:102
  assign n19173 = din[6];
  // registerpackage:102
  assign n19174 = bus_adr == adri;
  // registerpackage:102
  assign n19175 = n19174 ? n19173 : 1'b0;
  // registerpackage:102
  assign n19177 = din[7];
  // registerpackage:102
  assign n19178 = bus_adr == adri;
  // registerpackage:102
  assign n19179 = n19178 ? n19177 : 1'b0;
  // registerpackage:58
  assign n19181 = {n19179, n19175, n19171, n19167, n19163, n19159, n19155, n19151};
  // registerpackage:77
  always @(posedge clk)
    n19182 <= n19142;
  initial
    n19182 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19183 <= n19145;
  initial
    n19183 = 8'b00000000;
endmodule

module lynx_ereg_0_4f49b8cf6b
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n19058;
  wire n19059;
  wire n19060;
  wire n19061;
  wire n19062;
  wire n19063;
  wire n19064;
  wire n19065;
  wire n19066;
  wire n19067;
  wire n19070;
  wire [7:0] n19071;
  wire [7:0] n19072;
  wire n19074;
  wire [7:0] n19077;
  wire n19081;
  wire n19082;
  wire n19083;
  wire n19085;
  wire n19086;
  wire n19087;
  wire n19089;
  wire n19090;
  wire n19091;
  wire n19093;
  wire n19094;
  wire n19095;
  wire n19097;
  wire n19098;
  wire n19099;
  wire n19101;
  wire n19102;
  wire n19103;
  wire n19105;
  wire n19106;
  wire n19107;
  wire n19109;
  wire n19110;
  wire n19111;
  wire [7:0] n19113;
  reg n19114;
  reg [7:0] n19115;
  assign bus_dout = n19113; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19114; //(module output)
  // registerpackage:67
  assign dout_buffer = n19115;
  // registerpackage:69
  assign adri = 9'b000000101;
  // registerpackage:87
  assign n19058 = bus_adr == adri;
  // registerpackage:87
  assign n19059 = bus_wren & n19058;
  // registerpackage:89
  assign n19060 = bus_din[0];
  // registerpackage:89
  assign n19061 = bus_din[1];
  // registerpackage:89
  assign n19062 = bus_din[2];
  // registerpackage:89
  assign n19063 = bus_din[3];
  // registerpackage:89
  assign n19064 = bus_din[4];
  // registerpackage:89
  assign n19065 = bus_din[5];
  // registerpackage:89
  assign n19066 = bus_din[6];
  // registerpackage:89
  assign n19067 = bus_din[7];
  // registerpackage:87
  assign n19070 = n19059 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19071 = {n19067, n19066, n19065, n19064, n19063, n19062, n19061, n19060};
  // registerpackage:87
  assign n19072 = n19059 ? n19071 : dout_buffer;
  // registerpackage:81
  assign n19074 = bus_rst ? 1'b0 : n19070;
  // registerpackage:81
  assign n19077 = bus_rst ? 8'b00000000 : n19072;
  // registerpackage:102
  assign n19081 = din[0];
  // registerpackage:102
  assign n19082 = bus_adr == adri;
  // registerpackage:102
  assign n19083 = n19082 ? n19081 : 1'b0;
  // registerpackage:102
  assign n19085 = din[1];
  // registerpackage:102
  assign n19086 = bus_adr == adri;
  // registerpackage:102
  assign n19087 = n19086 ? n19085 : 1'b0;
  // registerpackage:102
  assign n19089 = din[2];
  // registerpackage:102
  assign n19090 = bus_adr == adri;
  // registerpackage:102
  assign n19091 = n19090 ? n19089 : 1'b0;
  // registerpackage:102
  assign n19093 = din[3];
  // registerpackage:102
  assign n19094 = bus_adr == adri;
  // registerpackage:102
  assign n19095 = n19094 ? n19093 : 1'b0;
  // registerpackage:102
  assign n19097 = din[4];
  // registerpackage:102
  assign n19098 = bus_adr == adri;
  // registerpackage:102
  assign n19099 = n19098 ? n19097 : 1'b0;
  // registerpackage:102
  assign n19101 = din[5];
  // registerpackage:102
  assign n19102 = bus_adr == adri;
  // registerpackage:102
  assign n19103 = n19102 ? n19101 : 1'b0;
  // registerpackage:102
  assign n19105 = din[6];
  // registerpackage:102
  assign n19106 = bus_adr == adri;
  // registerpackage:102
  assign n19107 = n19106 ? n19105 : 1'b0;
  // registerpackage:102
  assign n19109 = din[7];
  // registerpackage:102
  assign n19110 = bus_adr == adri;
  // registerpackage:102
  assign n19111 = n19110 ? n19109 : 1'b0;
  // registerpackage:58
  assign n19113 = {n19111, n19107, n19103, n19099, n19095, n19091, n19087, n19083};
  // registerpackage:77
  always @(posedge clk)
    n19114 <= n19074;
  initial
    n19114 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19115 <= n19077;
  initial
    n19115 = 8'b00000000;
endmodule

module lynx_ereg_0_b8bf2e33df
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n18990;
  wire n18991;
  wire n18992;
  wire n18993;
  wire n18994;
  wire n18995;
  wire n18996;
  wire n18997;
  wire n18998;
  wire n18999;
  wire n19002;
  wire [7:0] n19003;
  wire [7:0] n19004;
  wire n19006;
  wire [7:0] n19009;
  wire n19013;
  wire n19014;
  wire n19015;
  wire n19017;
  wire n19018;
  wire n19019;
  wire n19021;
  wire n19022;
  wire n19023;
  wire n19025;
  wire n19026;
  wire n19027;
  wire n19029;
  wire n19030;
  wire n19031;
  wire n19033;
  wire n19034;
  wire n19035;
  wire n19037;
  wire n19038;
  wire n19039;
  wire n19041;
  wire n19042;
  wire n19043;
  wire [7:0] n19045;
  reg n19046;
  reg [7:0] n19047;
  assign bus_dout = n19045; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n19046; //(module output)
  // registerpackage:67
  assign dout_buffer = n19047;
  // registerpackage:69
  assign adri = 9'b000000100;
  // registerpackage:87
  assign n18990 = bus_adr == adri;
  // registerpackage:87
  assign n18991 = bus_wren & n18990;
  // registerpackage:89
  assign n18992 = bus_din[0];
  // registerpackage:89
  assign n18993 = bus_din[1];
  // registerpackage:89
  assign n18994 = bus_din[2];
  // registerpackage:89
  assign n18995 = bus_din[3];
  // registerpackage:89
  assign n18996 = bus_din[4];
  // registerpackage:89
  assign n18997 = bus_din[5];
  // registerpackage:89
  assign n18998 = bus_din[6];
  // registerpackage:89
  assign n18999 = bus_din[7];
  // registerpackage:87
  assign n19002 = n18991 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n19003 = {n18999, n18998, n18997, n18996, n18995, n18994, n18993, n18992};
  // registerpackage:87
  assign n19004 = n18991 ? n19003 : dout_buffer;
  // registerpackage:81
  assign n19006 = bus_rst ? 1'b0 : n19002;
  // registerpackage:81
  assign n19009 = bus_rst ? 8'b00000000 : n19004;
  // registerpackage:102
  assign n19013 = din[0];
  // registerpackage:102
  assign n19014 = bus_adr == adri;
  // registerpackage:102
  assign n19015 = n19014 ? n19013 : 1'b0;
  // registerpackage:102
  assign n19017 = din[1];
  // registerpackage:102
  assign n19018 = bus_adr == adri;
  // registerpackage:102
  assign n19019 = n19018 ? n19017 : 1'b0;
  // registerpackage:102
  assign n19021 = din[2];
  // registerpackage:102
  assign n19022 = bus_adr == adri;
  // registerpackage:102
  assign n19023 = n19022 ? n19021 : 1'b0;
  // registerpackage:102
  assign n19025 = din[3];
  // registerpackage:102
  assign n19026 = bus_adr == adri;
  // registerpackage:102
  assign n19027 = n19026 ? n19025 : 1'b0;
  // registerpackage:102
  assign n19029 = din[4];
  // registerpackage:102
  assign n19030 = bus_adr == adri;
  // registerpackage:102
  assign n19031 = n19030 ? n19029 : 1'b0;
  // registerpackage:102
  assign n19033 = din[5];
  // registerpackage:102
  assign n19034 = bus_adr == adri;
  // registerpackage:102
  assign n19035 = n19034 ? n19033 : 1'b0;
  // registerpackage:102
  assign n19037 = din[6];
  // registerpackage:102
  assign n19038 = bus_adr == adri;
  // registerpackage:102
  assign n19039 = n19038 ? n19037 : 1'b0;
  // registerpackage:102
  assign n19041 = din[7];
  // registerpackage:102
  assign n19042 = bus_adr == adri;
  // registerpackage:102
  assign n19043 = n19042 ? n19041 : 1'b0;
  // registerpackage:58
  assign n19045 = {n19043, n19039, n19035, n19031, n19027, n19023, n19019, n19015};
  // registerpackage:77
  always @(posedge clk)
    n19046 <= n19006;
  initial
    n19046 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n19047 <= n19009;
  initial
    n19047 = 8'b00000000;
endmodule

module lynx_ereg_0_5c197aee4c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n18922;
  wire n18923;
  wire n18924;
  wire n18925;
  wire n18926;
  wire n18927;
  wire n18928;
  wire n18929;
  wire n18930;
  wire n18931;
  wire n18934;
  wire [7:0] n18935;
  wire [7:0] n18936;
  wire n18938;
  wire [7:0] n18941;
  wire n18945;
  wire n18946;
  wire n18947;
  wire n18949;
  wire n18950;
  wire n18951;
  wire n18953;
  wire n18954;
  wire n18955;
  wire n18957;
  wire n18958;
  wire n18959;
  wire n18961;
  wire n18962;
  wire n18963;
  wire n18965;
  wire n18966;
  wire n18967;
  wire n18969;
  wire n18970;
  wire n18971;
  wire n18973;
  wire n18974;
  wire n18975;
  wire [7:0] n18977;
  reg n18978;
  reg [7:0] n18979;
  assign bus_dout = n18977; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n18978; //(module output)
  // registerpackage:67
  assign dout_buffer = n18979;
  // registerpackage:69
  assign adri = 9'b000000011;
  // registerpackage:87
  assign n18922 = bus_adr == adri;
  // registerpackage:87
  assign n18923 = bus_wren & n18922;
  // registerpackage:89
  assign n18924 = bus_din[0];
  // registerpackage:89
  assign n18925 = bus_din[1];
  // registerpackage:89
  assign n18926 = bus_din[2];
  // registerpackage:89
  assign n18927 = bus_din[3];
  // registerpackage:89
  assign n18928 = bus_din[4];
  // registerpackage:89
  assign n18929 = bus_din[5];
  // registerpackage:89
  assign n18930 = bus_din[6];
  // registerpackage:89
  assign n18931 = bus_din[7];
  // registerpackage:87
  assign n18934 = n18923 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n18935 = {n18931, n18930, n18929, n18928, n18927, n18926, n18925, n18924};
  // registerpackage:87
  assign n18936 = n18923 ? n18935 : dout_buffer;
  // registerpackage:81
  assign n18938 = bus_rst ? 1'b0 : n18934;
  // registerpackage:81
  assign n18941 = bus_rst ? 8'b00000000 : n18936;
  // registerpackage:102
  assign n18945 = din[0];
  // registerpackage:102
  assign n18946 = bus_adr == adri;
  // registerpackage:102
  assign n18947 = n18946 ? n18945 : 1'b0;
  // registerpackage:102
  assign n18949 = din[1];
  // registerpackage:102
  assign n18950 = bus_adr == adri;
  // registerpackage:102
  assign n18951 = n18950 ? n18949 : 1'b0;
  // registerpackage:102
  assign n18953 = din[2];
  // registerpackage:102
  assign n18954 = bus_adr == adri;
  // registerpackage:102
  assign n18955 = n18954 ? n18953 : 1'b0;
  // registerpackage:102
  assign n18957 = din[3];
  // registerpackage:102
  assign n18958 = bus_adr == adri;
  // registerpackage:102
  assign n18959 = n18958 ? n18957 : 1'b0;
  // registerpackage:102
  assign n18961 = din[4];
  // registerpackage:102
  assign n18962 = bus_adr == adri;
  // registerpackage:102
  assign n18963 = n18962 ? n18961 : 1'b0;
  // registerpackage:102
  assign n18965 = din[5];
  // registerpackage:102
  assign n18966 = bus_adr == adri;
  // registerpackage:102
  assign n18967 = n18966 ? n18965 : 1'b0;
  // registerpackage:102
  assign n18969 = din[6];
  // registerpackage:102
  assign n18970 = bus_adr == adri;
  // registerpackage:102
  assign n18971 = n18970 ? n18969 : 1'b0;
  // registerpackage:102
  assign n18973 = din[7];
  // registerpackage:102
  assign n18974 = bus_adr == adri;
  // registerpackage:102
  assign n18975 = n18974 ? n18973 : 1'b0;
  // registerpackage:58
  assign n18977 = {n18975, n18971, n18967, n18963, n18959, n18955, n18951, n18947};
  // registerpackage:77
  always @(posedge clk)
    n18978 <= n18938;
  initial
    n18978 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n18979 <= n18941;
  initial
    n18979 = 8'b00000000;
endmodule

module lynx_ereg_0_24875a8a0f
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n18854;
  wire n18855;
  wire n18856;
  wire n18857;
  wire n18858;
  wire n18859;
  wire n18860;
  wire n18861;
  wire n18862;
  wire n18863;
  wire n18866;
  wire [7:0] n18867;
  wire [7:0] n18868;
  wire n18870;
  wire [7:0] n18873;
  wire n18877;
  wire n18878;
  wire n18879;
  wire n18881;
  wire n18882;
  wire n18883;
  wire n18885;
  wire n18886;
  wire n18887;
  wire n18889;
  wire n18890;
  wire n18891;
  wire n18893;
  wire n18894;
  wire n18895;
  wire n18897;
  wire n18898;
  wire n18899;
  wire n18901;
  wire n18902;
  wire n18903;
  wire n18905;
  wire n18906;
  wire n18907;
  wire [7:0] n18909;
  reg n18910;
  reg [7:0] n18911;
  assign bus_dout = n18909; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n18910; //(module output)
  // registerpackage:67
  assign dout_buffer = n18911;
  // registerpackage:69
  assign adri = 9'b000000010;
  // registerpackage:87
  assign n18854 = bus_adr == adri;
  // registerpackage:87
  assign n18855 = bus_wren & n18854;
  // registerpackage:89
  assign n18856 = bus_din[0];
  // registerpackage:89
  assign n18857 = bus_din[1];
  // registerpackage:89
  assign n18858 = bus_din[2];
  // registerpackage:89
  assign n18859 = bus_din[3];
  // registerpackage:89
  assign n18860 = bus_din[4];
  // registerpackage:89
  assign n18861 = bus_din[5];
  // registerpackage:89
  assign n18862 = bus_din[6];
  // registerpackage:89
  assign n18863 = bus_din[7];
  // registerpackage:87
  assign n18866 = n18855 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n18867 = {n18863, n18862, n18861, n18860, n18859, n18858, n18857, n18856};
  // registerpackage:87
  assign n18868 = n18855 ? n18867 : dout_buffer;
  // registerpackage:81
  assign n18870 = bus_rst ? 1'b0 : n18866;
  // registerpackage:81
  assign n18873 = bus_rst ? 8'b00000000 : n18868;
  // registerpackage:102
  assign n18877 = din[0];
  // registerpackage:102
  assign n18878 = bus_adr == adri;
  // registerpackage:102
  assign n18879 = n18878 ? n18877 : 1'b0;
  // registerpackage:102
  assign n18881 = din[1];
  // registerpackage:102
  assign n18882 = bus_adr == adri;
  // registerpackage:102
  assign n18883 = n18882 ? n18881 : 1'b0;
  // registerpackage:102
  assign n18885 = din[2];
  // registerpackage:102
  assign n18886 = bus_adr == adri;
  // registerpackage:102
  assign n18887 = n18886 ? n18885 : 1'b0;
  // registerpackage:102
  assign n18889 = din[3];
  // registerpackage:102
  assign n18890 = bus_adr == adri;
  // registerpackage:102
  assign n18891 = n18890 ? n18889 : 1'b0;
  // registerpackage:102
  assign n18893 = din[4];
  // registerpackage:102
  assign n18894 = bus_adr == adri;
  // registerpackage:102
  assign n18895 = n18894 ? n18893 : 1'b0;
  // registerpackage:102
  assign n18897 = din[5];
  // registerpackage:102
  assign n18898 = bus_adr == adri;
  // registerpackage:102
  assign n18899 = n18898 ? n18897 : 1'b0;
  // registerpackage:102
  assign n18901 = din[6];
  // registerpackage:102
  assign n18902 = bus_adr == adri;
  // registerpackage:102
  assign n18903 = n18902 ? n18901 : 1'b0;
  // registerpackage:102
  assign n18905 = din[7];
  // registerpackage:102
  assign n18906 = bus_adr == adri;
  // registerpackage:102
  assign n18907 = n18906 ? n18905 : 1'b0;
  // registerpackage:58
  assign n18909 = {n18907, n18903, n18899, n18895, n18891, n18887, n18883, n18879};
  // registerpackage:77
  always @(posedge clk)
    n18910 <= n18870;
  initial
    n18910 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n18911 <= n18873;
  initial
    n18911 = 8'b00000000;
endmodule

module lynx_ereg_0_70ef86017d
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n18786;
  wire n18787;
  wire n18788;
  wire n18789;
  wire n18790;
  wire n18791;
  wire n18792;
  wire n18793;
  wire n18794;
  wire n18795;
  wire n18798;
  wire [7:0] n18799;
  wire [7:0] n18800;
  wire n18802;
  wire [7:0] n18805;
  wire n18809;
  wire n18810;
  wire n18811;
  wire n18813;
  wire n18814;
  wire n18815;
  wire n18817;
  wire n18818;
  wire n18819;
  wire n18821;
  wire n18822;
  wire n18823;
  wire n18825;
  wire n18826;
  wire n18827;
  wire n18829;
  wire n18830;
  wire n18831;
  wire n18833;
  wire n18834;
  wire n18835;
  wire n18837;
  wire n18838;
  wire n18839;
  wire [7:0] n18841;
  reg n18842;
  reg [7:0] n18843;
  assign bus_dout = n18841; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n18842; //(module output)
  // registerpackage:67
  assign dout_buffer = n18843;
  // registerpackage:69
  assign adri = 9'b000000001;
  // registerpackage:87
  assign n18786 = bus_adr == adri;
  // registerpackage:87
  assign n18787 = bus_wren & n18786;
  // registerpackage:89
  assign n18788 = bus_din[0];
  // registerpackage:89
  assign n18789 = bus_din[1];
  // registerpackage:89
  assign n18790 = bus_din[2];
  // registerpackage:89
  assign n18791 = bus_din[3];
  // registerpackage:89
  assign n18792 = bus_din[4];
  // registerpackage:89
  assign n18793 = bus_din[5];
  // registerpackage:89
  assign n18794 = bus_din[6];
  // registerpackage:89
  assign n18795 = bus_din[7];
  // registerpackage:87
  assign n18798 = n18787 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n18799 = {n18795, n18794, n18793, n18792, n18791, n18790, n18789, n18788};
  // registerpackage:87
  assign n18800 = n18787 ? n18799 : dout_buffer;
  // registerpackage:81
  assign n18802 = bus_rst ? 1'b0 : n18798;
  // registerpackage:81
  assign n18805 = bus_rst ? 8'b00000000 : n18800;
  // registerpackage:102
  assign n18809 = din[0];
  // registerpackage:102
  assign n18810 = bus_adr == adri;
  // registerpackage:102
  assign n18811 = n18810 ? n18809 : 1'b0;
  // registerpackage:102
  assign n18813 = din[1];
  // registerpackage:102
  assign n18814 = bus_adr == adri;
  // registerpackage:102
  assign n18815 = n18814 ? n18813 : 1'b0;
  // registerpackage:102
  assign n18817 = din[2];
  // registerpackage:102
  assign n18818 = bus_adr == adri;
  // registerpackage:102
  assign n18819 = n18818 ? n18817 : 1'b0;
  // registerpackage:102
  assign n18821 = din[3];
  // registerpackage:102
  assign n18822 = bus_adr == adri;
  // registerpackage:102
  assign n18823 = n18822 ? n18821 : 1'b0;
  // registerpackage:102
  assign n18825 = din[4];
  // registerpackage:102
  assign n18826 = bus_adr == adri;
  // registerpackage:102
  assign n18827 = n18826 ? n18825 : 1'b0;
  // registerpackage:102
  assign n18829 = din[5];
  // registerpackage:102
  assign n18830 = bus_adr == adri;
  // registerpackage:102
  assign n18831 = n18830 ? n18829 : 1'b0;
  // registerpackage:102
  assign n18833 = din[6];
  // registerpackage:102
  assign n18834 = bus_adr == adri;
  // registerpackage:102
  assign n18835 = n18834 ? n18833 : 1'b0;
  // registerpackage:102
  assign n18837 = din[7];
  // registerpackage:102
  assign n18838 = bus_adr == adri;
  // registerpackage:102
  assign n18839 = n18838 ? n18837 : 1'b0;
  // registerpackage:58
  assign n18841 = {n18839, n18835, n18831, n18827, n18823, n18819, n18815, n18811};
  // registerpackage:77
  always @(posedge clk)
    n18842 <= n18802;
  initial
    n18842 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n18843 <= n18805;
  initial
    n18843 = 8'b00000000;
endmodule

module lynx_ereg_0_0c5cb2535f
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n18718;
  wire n18719;
  wire n18720;
  wire n18721;
  wire n18722;
  wire n18723;
  wire n18724;
  wire n18725;
  wire n18726;
  wire n18727;
  wire n18730;
  wire [7:0] n18731;
  wire [7:0] n18732;
  wire n18734;
  wire [7:0] n18737;
  wire n18741;
  wire n18742;
  wire n18743;
  wire n18745;
  wire n18746;
  wire n18747;
  wire n18749;
  wire n18750;
  wire n18751;
  wire n18753;
  wire n18754;
  wire n18755;
  wire n18757;
  wire n18758;
  wire n18759;
  wire n18761;
  wire n18762;
  wire n18763;
  wire n18765;
  wire n18766;
  wire n18767;
  wire n18769;
  wire n18770;
  wire n18771;
  wire [7:0] n18773;
  reg n18774;
  reg [7:0] n18775;
  assign bus_dout = n18773; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n18774; //(module output)
  // registerpackage:67
  assign dout_buffer = n18775;
  // registerpackage:69
  assign adri = 9'b000000000;
  // registerpackage:87
  assign n18718 = bus_adr == adri;
  // registerpackage:87
  assign n18719 = bus_wren & n18718;
  // registerpackage:89
  assign n18720 = bus_din[0];
  // registerpackage:89
  assign n18721 = bus_din[1];
  // registerpackage:89
  assign n18722 = bus_din[2];
  // registerpackage:89
  assign n18723 = bus_din[3];
  // registerpackage:89
  assign n18724 = bus_din[4];
  // registerpackage:89
  assign n18725 = bus_din[5];
  // registerpackage:89
  assign n18726 = bus_din[6];
  // registerpackage:89
  assign n18727 = bus_din[7];
  // registerpackage:87
  assign n18730 = n18719 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n18731 = {n18727, n18726, n18725, n18724, n18723, n18722, n18721, n18720};
  // registerpackage:87
  assign n18732 = n18719 ? n18731 : dout_buffer;
  // registerpackage:81
  assign n18734 = bus_rst ? 1'b0 : n18730;
  // registerpackage:81
  assign n18737 = bus_rst ? 8'b00000000 : n18732;
  // registerpackage:102
  assign n18741 = din[0];
  // registerpackage:102
  assign n18742 = bus_adr == adri;
  // registerpackage:102
  assign n18743 = n18742 ? n18741 : 1'b0;
  // registerpackage:102
  assign n18745 = din[1];
  // registerpackage:102
  assign n18746 = bus_adr == adri;
  // registerpackage:102
  assign n18747 = n18746 ? n18745 : 1'b0;
  // registerpackage:102
  assign n18749 = din[2];
  // registerpackage:102
  assign n18750 = bus_adr == adri;
  // registerpackage:102
  assign n18751 = n18750 ? n18749 : 1'b0;
  // registerpackage:102
  assign n18753 = din[3];
  // registerpackage:102
  assign n18754 = bus_adr == adri;
  // registerpackage:102
  assign n18755 = n18754 ? n18753 : 1'b0;
  // registerpackage:102
  assign n18757 = din[4];
  // registerpackage:102
  assign n18758 = bus_adr == adri;
  // registerpackage:102
  assign n18759 = n18758 ? n18757 : 1'b0;
  // registerpackage:102
  assign n18761 = din[5];
  // registerpackage:102
  assign n18762 = bus_adr == adri;
  // registerpackage:102
  assign n18763 = n18762 ? n18761 : 1'b0;
  // registerpackage:102
  assign n18765 = din[6];
  // registerpackage:102
  assign n18766 = bus_adr == adri;
  // registerpackage:102
  assign n18767 = n18766 ? n18765 : 1'b0;
  // registerpackage:102
  assign n18769 = din[7];
  // registerpackage:102
  assign n18770 = bus_adr == adri;
  // registerpackage:102
  assign n18771 = n18770 ? n18769 : 1'b0;
  // registerpackage:58
  assign n18773 = {n18771, n18767, n18763, n18759, n18755, n18751, n18747, n18743};
  // registerpackage:77
  always @(posedge clk)
    n18774 <= n18734;
  initial
    n18774 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n18775 <= n18737;
  initial
    n18775 = 8'b00000000;
endmodule

module lynx_ereg_0_19261d15ee
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n16622;
  wire n16623;
  wire n16624;
  wire n16625;
  wire n16626;
  wire n16627;
  wire n16628;
  wire n16629;
  wire n16630;
  wire n16631;
  wire n16634;
  wire [7:0] n16635;
  wire [7:0] n16636;
  wire n16638;
  wire [7:0] n16641;
  wire n16645;
  wire n16646;
  wire n16647;
  wire n16649;
  wire n16650;
  wire n16651;
  wire n16653;
  wire n16654;
  wire n16655;
  wire n16657;
  wire n16658;
  wire n16659;
  wire n16661;
  wire n16662;
  wire n16663;
  wire n16665;
  wire n16666;
  wire n16667;
  wire n16669;
  wire n16670;
  wire n16671;
  wire n16673;
  wire n16674;
  wire n16675;
  wire [7:0] n16677;
  reg n16678;
  reg [7:0] n16679;
  assign bus_dout = n16677; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n16678; //(module output)
  // registerpackage:67
  assign dout_buffer = n16679;
  // registerpackage:69
  assign adri = 9'b110001101;
  // registerpackage:87
  assign n16622 = bus_adr == adri;
  // registerpackage:87
  assign n16623 = bus_wren & n16622;
  // registerpackage:89
  assign n16624 = bus_din[0];
  // registerpackage:89
  assign n16625 = bus_din[1];
  // registerpackage:89
  assign n16626 = bus_din[2];
  // registerpackage:89
  assign n16627 = bus_din[3];
  // registerpackage:89
  assign n16628 = bus_din[4];
  // registerpackage:89
  assign n16629 = bus_din[5];
  // registerpackage:89
  assign n16630 = bus_din[6];
  // registerpackage:89
  assign n16631 = bus_din[7];
  // registerpackage:87
  assign n16634 = n16623 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n16635 = {n16631, n16630, n16629, n16628, n16627, n16626, n16625, n16624};
  // registerpackage:87
  assign n16636 = n16623 ? n16635 : dout_buffer;
  // registerpackage:81
  assign n16638 = bus_rst ? 1'b0 : n16634;
  // registerpackage:81
  assign n16641 = bus_rst ? 8'b00000000 : n16636;
  // registerpackage:102
  assign n16645 = din[0];
  // registerpackage:102
  assign n16646 = bus_adr == adri;
  // registerpackage:102
  assign n16647 = n16646 ? n16645 : 1'b0;
  // registerpackage:102
  assign n16649 = din[1];
  // registerpackage:102
  assign n16650 = bus_adr == adri;
  // registerpackage:102
  assign n16651 = n16650 ? n16649 : 1'b0;
  // registerpackage:102
  assign n16653 = din[2];
  // registerpackage:102
  assign n16654 = bus_adr == adri;
  // registerpackage:102
  assign n16655 = n16654 ? n16653 : 1'b0;
  // registerpackage:102
  assign n16657 = din[3];
  // registerpackage:102
  assign n16658 = bus_adr == adri;
  // registerpackage:102
  assign n16659 = n16658 ? n16657 : 1'b0;
  // registerpackage:102
  assign n16661 = din[4];
  // registerpackage:102
  assign n16662 = bus_adr == adri;
  // registerpackage:102
  assign n16663 = n16662 ? n16661 : 1'b0;
  // registerpackage:102
  assign n16665 = din[5];
  // registerpackage:102
  assign n16666 = bus_adr == adri;
  // registerpackage:102
  assign n16667 = n16666 ? n16665 : 1'b0;
  // registerpackage:102
  assign n16669 = din[6];
  // registerpackage:102
  assign n16670 = bus_adr == adri;
  // registerpackage:102
  assign n16671 = n16670 ? n16669 : 1'b0;
  // registerpackage:102
  assign n16673 = din[7];
  // registerpackage:102
  assign n16674 = bus_adr == adri;
  // registerpackage:102
  assign n16675 = n16674 ? n16673 : 1'b0;
  // registerpackage:58
  assign n16677 = {n16675, n16671, n16667, n16663, n16659, n16655, n16651, n16647};
  // registerpackage:77
  always @(posedge clk)
    n16678 <= n16638;
  initial
    n16678 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n16679 <= n16641;
  initial
    n16679 = 8'b00000000;
endmodule

module lynx_ereg_0_5541077026
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n16554;
  wire n16555;
  wire n16556;
  wire n16557;
  wire n16558;
  wire n16559;
  wire n16560;
  wire n16561;
  wire n16562;
  wire n16563;
  wire n16566;
  wire [7:0] n16567;
  wire [7:0] n16568;
  wire n16570;
  wire [7:0] n16573;
  wire n16577;
  wire n16578;
  wire n16579;
  wire n16581;
  wire n16582;
  wire n16583;
  wire n16585;
  wire n16586;
  wire n16587;
  wire n16589;
  wire n16590;
  wire n16591;
  wire n16593;
  wire n16594;
  wire n16595;
  wire n16597;
  wire n16598;
  wire n16599;
  wire n16601;
  wire n16602;
  wire n16603;
  wire n16605;
  wire n16606;
  wire n16607;
  wire [7:0] n16609;
  reg n16610;
  reg [7:0] n16611;
  assign bus_dout = n16609; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n16610; //(module output)
  // registerpackage:67
  assign dout_buffer = n16611;
  // registerpackage:69
  assign adri = 9'b110001100;
  // registerpackage:87
  assign n16554 = bus_adr == adri;
  // registerpackage:87
  assign n16555 = bus_wren & n16554;
  // registerpackage:89
  assign n16556 = bus_din[0];
  // registerpackage:89
  assign n16557 = bus_din[1];
  // registerpackage:89
  assign n16558 = bus_din[2];
  // registerpackage:89
  assign n16559 = bus_din[3];
  // registerpackage:89
  assign n16560 = bus_din[4];
  // registerpackage:89
  assign n16561 = bus_din[5];
  // registerpackage:89
  assign n16562 = bus_din[6];
  // registerpackage:89
  assign n16563 = bus_din[7];
  // registerpackage:87
  assign n16566 = n16555 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n16567 = {n16563, n16562, n16561, n16560, n16559, n16558, n16557, n16556};
  // registerpackage:87
  assign n16568 = n16555 ? n16567 : dout_buffer;
  // registerpackage:81
  assign n16570 = bus_rst ? 1'b0 : n16566;
  // registerpackage:81
  assign n16573 = bus_rst ? 8'b00000000 : n16568;
  // registerpackage:102
  assign n16577 = din[0];
  // registerpackage:102
  assign n16578 = bus_adr == adri;
  // registerpackage:102
  assign n16579 = n16578 ? n16577 : 1'b0;
  // registerpackage:102
  assign n16581 = din[1];
  // registerpackage:102
  assign n16582 = bus_adr == adri;
  // registerpackage:102
  assign n16583 = n16582 ? n16581 : 1'b0;
  // registerpackage:102
  assign n16585 = din[2];
  // registerpackage:102
  assign n16586 = bus_adr == adri;
  // registerpackage:102
  assign n16587 = n16586 ? n16585 : 1'b0;
  // registerpackage:102
  assign n16589 = din[3];
  // registerpackage:102
  assign n16590 = bus_adr == adri;
  // registerpackage:102
  assign n16591 = n16590 ? n16589 : 1'b0;
  // registerpackage:102
  assign n16593 = din[4];
  // registerpackage:102
  assign n16594 = bus_adr == adri;
  // registerpackage:102
  assign n16595 = n16594 ? n16593 : 1'b0;
  // registerpackage:102
  assign n16597 = din[5];
  // registerpackage:102
  assign n16598 = bus_adr == adri;
  // registerpackage:102
  assign n16599 = n16598 ? n16597 : 1'b0;
  // registerpackage:102
  assign n16601 = din[6];
  // registerpackage:102
  assign n16602 = bus_adr == adri;
  // registerpackage:102
  assign n16603 = n16602 ? n16601 : 1'b0;
  // registerpackage:102
  assign n16605 = din[7];
  // registerpackage:102
  assign n16606 = bus_adr == adri;
  // registerpackage:102
  assign n16607 = n16606 ? n16605 : 1'b0;
  // registerpackage:58
  assign n16609 = {n16607, n16603, n16599, n16595, n16591, n16587, n16583, n16579};
  // registerpackage:77
  always @(posedge clk)
    n16610 <= n16570;
  initial
    n16610 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n16611 <= n16573;
  initial
    n16611 = 8'b00000000;
endmodule

module lynx_ereg_0_76d00f8e37
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n16276;
  wire n16277;
  wire n16278;
  wire n16279;
  wire n16280;
  wire n16281;
  wire n16282;
  wire n16283;
  wire n16284;
  wire n16285;
  wire n16288;
  wire [7:0] n16289;
  wire [7:0] n16290;
  wire n16292;
  wire [7:0] n16295;
  wire n16299;
  wire n16300;
  wire n16301;
  wire n16303;
  wire n16304;
  wire n16305;
  wire n16307;
  wire n16308;
  wire n16309;
  wire n16311;
  wire n16312;
  wire n16313;
  wire n16315;
  wire n16316;
  wire n16317;
  wire n16319;
  wire n16320;
  wire n16321;
  wire n16323;
  wire n16324;
  wire n16325;
  wire n16327;
  wire n16328;
  wire n16329;
  wire [7:0] n16331;
  reg n16332;
  reg [7:0] n16333;
  assign bus_dout = n16331; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n16332; //(module output)
  // registerpackage:67
  assign dout_buffer = n16333;
  // registerpackage:69
  assign adri = 9'b010110001;
  // registerpackage:87
  assign n16276 = bus_adr == adri;
  // registerpackage:87
  assign n16277 = bus_wren & n16276;
  // registerpackage:89
  assign n16278 = bus_din[0];
  // registerpackage:89
  assign n16279 = bus_din[1];
  // registerpackage:89
  assign n16280 = bus_din[2];
  // registerpackage:89
  assign n16281 = bus_din[3];
  // registerpackage:89
  assign n16282 = bus_din[4];
  // registerpackage:89
  assign n16283 = bus_din[5];
  // registerpackage:89
  assign n16284 = bus_din[6];
  // registerpackage:89
  assign n16285 = bus_din[7];
  // registerpackage:87
  assign n16288 = n16277 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n16289 = {n16285, n16284, n16283, n16282, n16281, n16280, n16279, n16278};
  // registerpackage:87
  assign n16290 = n16277 ? n16289 : dout_buffer;
  // registerpackage:81
  assign n16292 = bus_rst ? 1'b0 : n16288;
  // registerpackage:81
  assign n16295 = bus_rst ? 8'b00000000 : n16290;
  // registerpackage:102
  assign n16299 = din[0];
  // registerpackage:102
  assign n16300 = bus_adr == adri;
  // registerpackage:102
  assign n16301 = n16300 ? n16299 : 1'b0;
  // registerpackage:102
  assign n16303 = din[1];
  // registerpackage:102
  assign n16304 = bus_adr == adri;
  // registerpackage:102
  assign n16305 = n16304 ? n16303 : 1'b0;
  // registerpackage:102
  assign n16307 = din[2];
  // registerpackage:102
  assign n16308 = bus_adr == adri;
  // registerpackage:102
  assign n16309 = n16308 ? n16307 : 1'b0;
  // registerpackage:102
  assign n16311 = din[3];
  // registerpackage:102
  assign n16312 = bus_adr == adri;
  // registerpackage:102
  assign n16313 = n16312 ? n16311 : 1'b0;
  // registerpackage:102
  assign n16315 = din[4];
  // registerpackage:102
  assign n16316 = bus_adr == adri;
  // registerpackage:102
  assign n16317 = n16316 ? n16315 : 1'b0;
  // registerpackage:102
  assign n16319 = din[5];
  // registerpackage:102
  assign n16320 = bus_adr == adri;
  // registerpackage:102
  assign n16321 = n16320 ? n16319 : 1'b0;
  // registerpackage:102
  assign n16323 = din[6];
  // registerpackage:102
  assign n16324 = bus_adr == adri;
  // registerpackage:102
  assign n16325 = n16324 ? n16323 : 1'b0;
  // registerpackage:102
  assign n16327 = din[7];
  // registerpackage:102
  assign n16328 = bus_adr == adri;
  // registerpackage:102
  assign n16329 = n16328 ? n16327 : 1'b0;
  // registerpackage:58
  assign n16331 = {n16329, n16325, n16321, n16317, n16313, n16309, n16305, n16301};
  // registerpackage:77
  always @(posedge clk)
    n16332 <= n16292;
  initial
    n16332 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n16333 <= n16295;
  initial
    n16333 = 8'b00000000;
endmodule

module lynx_ereg_0_0136f08886
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n16208;
  wire n16209;
  wire n16210;
  wire n16211;
  wire n16212;
  wire n16213;
  wire n16214;
  wire n16215;
  wire n16216;
  wire n16217;
  wire n16220;
  wire [7:0] n16221;
  wire [7:0] n16222;
  wire n16224;
  wire [7:0] n16227;
  wire n16231;
  wire n16232;
  wire n16233;
  wire n16235;
  wire n16236;
  wire n16237;
  wire n16239;
  wire n16240;
  wire n16241;
  wire n16243;
  wire n16244;
  wire n16245;
  wire n16247;
  wire n16248;
  wire n16249;
  wire n16251;
  wire n16252;
  wire n16253;
  wire n16255;
  wire n16256;
  wire n16257;
  wire n16259;
  wire n16260;
  wire n16261;
  wire [7:0] n16263;
  reg n16264;
  reg [7:0] n16265;
  assign bus_dout = n16263; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n16264; //(module output)
  // registerpackage:67
  assign dout_buffer = n16265;
  // registerpackage:69
  assign adri = 9'b010110000;
  // registerpackage:87
  assign n16208 = bus_adr == adri;
  // registerpackage:87
  assign n16209 = bus_wren & n16208;
  // registerpackage:89
  assign n16210 = bus_din[0];
  // registerpackage:89
  assign n16211 = bus_din[1];
  // registerpackage:89
  assign n16212 = bus_din[2];
  // registerpackage:89
  assign n16213 = bus_din[3];
  // registerpackage:89
  assign n16214 = bus_din[4];
  // registerpackage:89
  assign n16215 = bus_din[5];
  // registerpackage:89
  assign n16216 = bus_din[6];
  // registerpackage:89
  assign n16217 = bus_din[7];
  // registerpackage:87
  assign n16220 = n16209 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n16221 = {n16217, n16216, n16215, n16214, n16213, n16212, n16211, n16210};
  // registerpackage:87
  assign n16222 = n16209 ? n16221 : dout_buffer;
  // registerpackage:81
  assign n16224 = bus_rst ? 1'b0 : n16220;
  // registerpackage:81
  assign n16227 = bus_rst ? 8'b00000000 : n16222;
  // registerpackage:102
  assign n16231 = din[0];
  // registerpackage:102
  assign n16232 = bus_adr == adri;
  // registerpackage:102
  assign n16233 = n16232 ? n16231 : 1'b0;
  // registerpackage:102
  assign n16235 = din[1];
  // registerpackage:102
  assign n16236 = bus_adr == adri;
  // registerpackage:102
  assign n16237 = n16236 ? n16235 : 1'b0;
  // registerpackage:102
  assign n16239 = din[2];
  // registerpackage:102
  assign n16240 = bus_adr == adri;
  // registerpackage:102
  assign n16241 = n16240 ? n16239 : 1'b0;
  // registerpackage:102
  assign n16243 = din[3];
  // registerpackage:102
  assign n16244 = bus_adr == adri;
  // registerpackage:102
  assign n16245 = n16244 ? n16243 : 1'b0;
  // registerpackage:102
  assign n16247 = din[4];
  // registerpackage:102
  assign n16248 = bus_adr == adri;
  // registerpackage:102
  assign n16249 = n16248 ? n16247 : 1'b0;
  // registerpackage:102
  assign n16251 = din[5];
  // registerpackage:102
  assign n16252 = bus_adr == adri;
  // registerpackage:102
  assign n16253 = n16252 ? n16251 : 1'b0;
  // registerpackage:102
  assign n16255 = din[6];
  // registerpackage:102
  assign n16256 = bus_adr == adri;
  // registerpackage:102
  assign n16257 = n16256 ? n16255 : 1'b0;
  // registerpackage:102
  assign n16259 = din[7];
  // registerpackage:102
  assign n16260 = bus_adr == adri;
  // registerpackage:102
  assign n16261 = n16260 ? n16259 : 1'b0;
  // registerpackage:58
  assign n16263 = {n16261, n16257, n16253, n16249, n16245, n16241, n16237, n16233};
  // registerpackage:77
  always @(posedge clk)
    n16264 <= n16224;
  initial
    n16264 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n16265 <= n16227;
  initial
    n16265 = 8'b00000000;
endmodule

module lynx_ereg_0_d4519e81cf
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n16140;
  wire n16141;
  wire n16142;
  wire n16143;
  wire n16144;
  wire n16145;
  wire n16146;
  wire n16147;
  wire n16148;
  wire n16149;
  wire n16152;
  wire [7:0] n16153;
  wire [7:0] n16154;
  wire n16156;
  wire [7:0] n16159;
  wire n16163;
  wire n16164;
  wire n16165;
  wire n16167;
  wire n16168;
  wire n16169;
  wire n16171;
  wire n16172;
  wire n16173;
  wire n16175;
  wire n16176;
  wire n16177;
  wire n16179;
  wire n16180;
  wire n16181;
  wire n16183;
  wire n16184;
  wire n16185;
  wire n16187;
  wire n16188;
  wire n16189;
  wire n16191;
  wire n16192;
  wire n16193;
  wire [7:0] n16195;
  reg n16196;
  reg [7:0] n16197;
  assign bus_dout = n16195; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n16196; //(module output)
  // registerpackage:67
  assign dout_buffer = n16197;
  // registerpackage:69
  assign adri = 9'b001101111;
  // registerpackage:87
  assign n16140 = bus_adr == adri;
  // registerpackage:87
  assign n16141 = bus_wren & n16140;
  // registerpackage:89
  assign n16142 = bus_din[0];
  // registerpackage:89
  assign n16143 = bus_din[1];
  // registerpackage:89
  assign n16144 = bus_din[2];
  // registerpackage:89
  assign n16145 = bus_din[3];
  // registerpackage:89
  assign n16146 = bus_din[4];
  // registerpackage:89
  assign n16147 = bus_din[5];
  // registerpackage:89
  assign n16148 = bus_din[6];
  // registerpackage:89
  assign n16149 = bus_din[7];
  // registerpackage:87
  assign n16152 = n16141 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n16153 = {n16149, n16148, n16147, n16146, n16145, n16144, n16143, n16142};
  // registerpackage:87
  assign n16154 = n16141 ? n16153 : dout_buffer;
  // registerpackage:81
  assign n16156 = bus_rst ? 1'b0 : n16152;
  // registerpackage:81
  assign n16159 = bus_rst ? 8'b00000000 : n16154;
  // registerpackage:102
  assign n16163 = din[0];
  // registerpackage:102
  assign n16164 = bus_adr == adri;
  // registerpackage:102
  assign n16165 = n16164 ? n16163 : 1'b0;
  // registerpackage:102
  assign n16167 = din[1];
  // registerpackage:102
  assign n16168 = bus_adr == adri;
  // registerpackage:102
  assign n16169 = n16168 ? n16167 : 1'b0;
  // registerpackage:102
  assign n16171 = din[2];
  // registerpackage:102
  assign n16172 = bus_adr == adri;
  // registerpackage:102
  assign n16173 = n16172 ? n16171 : 1'b0;
  // registerpackage:102
  assign n16175 = din[3];
  // registerpackage:102
  assign n16176 = bus_adr == adri;
  // registerpackage:102
  assign n16177 = n16176 ? n16175 : 1'b0;
  // registerpackage:102
  assign n16179 = din[4];
  // registerpackage:102
  assign n16180 = bus_adr == adri;
  // registerpackage:102
  assign n16181 = n16180 ? n16179 : 1'b0;
  // registerpackage:102
  assign n16183 = din[5];
  // registerpackage:102
  assign n16184 = bus_adr == adri;
  // registerpackage:102
  assign n16185 = n16184 ? n16183 : 1'b0;
  // registerpackage:102
  assign n16187 = din[6];
  // registerpackage:102
  assign n16188 = bus_adr == adri;
  // registerpackage:102
  assign n16189 = n16188 ? n16187 : 1'b0;
  // registerpackage:102
  assign n16191 = din[7];
  // registerpackage:102
  assign n16192 = bus_adr == adri;
  // registerpackage:102
  assign n16193 = n16192 ? n16191 : 1'b0;
  // registerpackage:58
  assign n16195 = {n16193, n16189, n16185, n16181, n16177, n16173, n16169, n16165};
  // registerpackage:77
  always @(posedge clk)
    n16196 <= n16156;
  initial
    n16196 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n16197 <= n16159;
  initial
    n16197 = 8'b00000000;
endmodule

module lynx_ereg_0_fea915db54
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n16072;
  wire n16073;
  wire n16074;
  wire n16075;
  wire n16076;
  wire n16077;
  wire n16078;
  wire n16079;
  wire n16080;
  wire n16081;
  wire n16084;
  wire [7:0] n16085;
  wire [7:0] n16086;
  wire n16088;
  wire [7:0] n16091;
  wire n16095;
  wire n16096;
  wire n16097;
  wire n16099;
  wire n16100;
  wire n16101;
  wire n16103;
  wire n16104;
  wire n16105;
  wire n16107;
  wire n16108;
  wire n16109;
  wire n16111;
  wire n16112;
  wire n16113;
  wire n16115;
  wire n16116;
  wire n16117;
  wire n16119;
  wire n16120;
  wire n16121;
  wire n16123;
  wire n16124;
  wire n16125;
  wire [7:0] n16127;
  reg n16128;
  reg [7:0] n16129;
  assign bus_dout = n16127; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n16128; //(module output)
  // registerpackage:67
  assign dout_buffer = n16129;
  // registerpackage:69
  assign adri = 9'b001101110;
  // registerpackage:87
  assign n16072 = bus_adr == adri;
  // registerpackage:87
  assign n16073 = bus_wren & n16072;
  // registerpackage:89
  assign n16074 = bus_din[0];
  // registerpackage:89
  assign n16075 = bus_din[1];
  // registerpackage:89
  assign n16076 = bus_din[2];
  // registerpackage:89
  assign n16077 = bus_din[3];
  // registerpackage:89
  assign n16078 = bus_din[4];
  // registerpackage:89
  assign n16079 = bus_din[5];
  // registerpackage:89
  assign n16080 = bus_din[6];
  // registerpackage:89
  assign n16081 = bus_din[7];
  // registerpackage:87
  assign n16084 = n16073 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n16085 = {n16081, n16080, n16079, n16078, n16077, n16076, n16075, n16074};
  // registerpackage:87
  assign n16086 = n16073 ? n16085 : dout_buffer;
  // registerpackage:81
  assign n16088 = bus_rst ? 1'b0 : n16084;
  // registerpackage:81
  assign n16091 = bus_rst ? 8'b00000000 : n16086;
  // registerpackage:102
  assign n16095 = din[0];
  // registerpackage:102
  assign n16096 = bus_adr == adri;
  // registerpackage:102
  assign n16097 = n16096 ? n16095 : 1'b0;
  // registerpackage:102
  assign n16099 = din[1];
  // registerpackage:102
  assign n16100 = bus_adr == adri;
  // registerpackage:102
  assign n16101 = n16100 ? n16099 : 1'b0;
  // registerpackage:102
  assign n16103 = din[2];
  // registerpackage:102
  assign n16104 = bus_adr == adri;
  // registerpackage:102
  assign n16105 = n16104 ? n16103 : 1'b0;
  // registerpackage:102
  assign n16107 = din[3];
  // registerpackage:102
  assign n16108 = bus_adr == adri;
  // registerpackage:102
  assign n16109 = n16108 ? n16107 : 1'b0;
  // registerpackage:102
  assign n16111 = din[4];
  // registerpackage:102
  assign n16112 = bus_adr == adri;
  // registerpackage:102
  assign n16113 = n16112 ? n16111 : 1'b0;
  // registerpackage:102
  assign n16115 = din[5];
  // registerpackage:102
  assign n16116 = bus_adr == adri;
  // registerpackage:102
  assign n16117 = n16116 ? n16115 : 1'b0;
  // registerpackage:102
  assign n16119 = din[6];
  // registerpackage:102
  assign n16120 = bus_adr == adri;
  // registerpackage:102
  assign n16121 = n16120 ? n16119 : 1'b0;
  // registerpackage:102
  assign n16123 = din[7];
  // registerpackage:102
  assign n16124 = bus_adr == adri;
  // registerpackage:102
  assign n16125 = n16124 ? n16123 : 1'b0;
  // registerpackage:58
  assign n16127 = {n16125, n16121, n16117, n16113, n16109, n16105, n16101, n16097};
  // registerpackage:77
  always @(posedge clk)
    n16128 <= n16088;
  initial
    n16128 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n16129 <= n16091;
  initial
    n16129 = 8'b00000000;
endmodule

module lynx_ereg_0_4af4de8f0e
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n16004;
  wire n16005;
  wire n16006;
  wire n16007;
  wire n16008;
  wire n16009;
  wire n16010;
  wire n16011;
  wire n16012;
  wire n16013;
  wire n16016;
  wire [7:0] n16017;
  wire [7:0] n16018;
  wire n16020;
  wire [7:0] n16023;
  wire n16027;
  wire n16028;
  wire n16029;
  wire n16031;
  wire n16032;
  wire n16033;
  wire n16035;
  wire n16036;
  wire n16037;
  wire n16039;
  wire n16040;
  wire n16041;
  wire n16043;
  wire n16044;
  wire n16045;
  wire n16047;
  wire n16048;
  wire n16049;
  wire n16051;
  wire n16052;
  wire n16053;
  wire n16055;
  wire n16056;
  wire n16057;
  wire [7:0] n16059;
  reg n16060;
  reg [7:0] n16061;
  assign bus_dout = n16059; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n16060; //(module output)
  // registerpackage:67
  assign dout_buffer = n16061;
  // registerpackage:69
  assign adri = 9'b001101101;
  // registerpackage:87
  assign n16004 = bus_adr == adri;
  // registerpackage:87
  assign n16005 = bus_wren & n16004;
  // registerpackage:89
  assign n16006 = bus_din[0];
  // registerpackage:89
  assign n16007 = bus_din[1];
  // registerpackage:89
  assign n16008 = bus_din[2];
  // registerpackage:89
  assign n16009 = bus_din[3];
  // registerpackage:89
  assign n16010 = bus_din[4];
  // registerpackage:89
  assign n16011 = bus_din[5];
  // registerpackage:89
  assign n16012 = bus_din[6];
  // registerpackage:89
  assign n16013 = bus_din[7];
  // registerpackage:87
  assign n16016 = n16005 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n16017 = {n16013, n16012, n16011, n16010, n16009, n16008, n16007, n16006};
  // registerpackage:87
  assign n16018 = n16005 ? n16017 : dout_buffer;
  // registerpackage:81
  assign n16020 = bus_rst ? 1'b0 : n16016;
  // registerpackage:81
  assign n16023 = bus_rst ? 8'b00000000 : n16018;
  // registerpackage:102
  assign n16027 = din[0];
  // registerpackage:102
  assign n16028 = bus_adr == adri;
  // registerpackage:102
  assign n16029 = n16028 ? n16027 : 1'b0;
  // registerpackage:102
  assign n16031 = din[1];
  // registerpackage:102
  assign n16032 = bus_adr == adri;
  // registerpackage:102
  assign n16033 = n16032 ? n16031 : 1'b0;
  // registerpackage:102
  assign n16035 = din[2];
  // registerpackage:102
  assign n16036 = bus_adr == adri;
  // registerpackage:102
  assign n16037 = n16036 ? n16035 : 1'b0;
  // registerpackage:102
  assign n16039 = din[3];
  // registerpackage:102
  assign n16040 = bus_adr == adri;
  // registerpackage:102
  assign n16041 = n16040 ? n16039 : 1'b0;
  // registerpackage:102
  assign n16043 = din[4];
  // registerpackage:102
  assign n16044 = bus_adr == adri;
  // registerpackage:102
  assign n16045 = n16044 ? n16043 : 1'b0;
  // registerpackage:102
  assign n16047 = din[5];
  // registerpackage:102
  assign n16048 = bus_adr == adri;
  // registerpackage:102
  assign n16049 = n16048 ? n16047 : 1'b0;
  // registerpackage:102
  assign n16051 = din[6];
  // registerpackage:102
  assign n16052 = bus_adr == adri;
  // registerpackage:102
  assign n16053 = n16052 ? n16051 : 1'b0;
  // registerpackage:102
  assign n16055 = din[7];
  // registerpackage:102
  assign n16056 = bus_adr == adri;
  // registerpackage:102
  assign n16057 = n16056 ? n16055 : 1'b0;
  // registerpackage:58
  assign n16059 = {n16057, n16053, n16049, n16045, n16041, n16037, n16033, n16029};
  // registerpackage:77
  always @(posedge clk)
    n16060 <= n16020;
  initial
    n16060 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n16061 <= n16023;
  initial
    n16061 = 8'b00000000;
endmodule

module lynx_ereg_0_50745d5aa4
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15936;
  wire n15937;
  wire n15938;
  wire n15939;
  wire n15940;
  wire n15941;
  wire n15942;
  wire n15943;
  wire n15944;
  wire n15945;
  wire n15948;
  wire [7:0] n15949;
  wire [7:0] n15950;
  wire n15952;
  wire [7:0] n15955;
  wire n15959;
  wire n15960;
  wire n15961;
  wire n15963;
  wire n15964;
  wire n15965;
  wire n15967;
  wire n15968;
  wire n15969;
  wire n15971;
  wire n15972;
  wire n15973;
  wire n15975;
  wire n15976;
  wire n15977;
  wire n15979;
  wire n15980;
  wire n15981;
  wire n15983;
  wire n15984;
  wire n15985;
  wire n15987;
  wire n15988;
  wire n15989;
  wire [7:0] n15991;
  reg n15992;
  reg [7:0] n15993;
  assign bus_dout = n15991; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15992; //(module output)
  // registerpackage:67
  assign dout_buffer = n15993;
  // registerpackage:69
  assign adri = 9'b001101100;
  // registerpackage:87
  assign n15936 = bus_adr == adri;
  // registerpackage:87
  assign n15937 = bus_wren & n15936;
  // registerpackage:89
  assign n15938 = bus_din[0];
  // registerpackage:89
  assign n15939 = bus_din[1];
  // registerpackage:89
  assign n15940 = bus_din[2];
  // registerpackage:89
  assign n15941 = bus_din[3];
  // registerpackage:89
  assign n15942 = bus_din[4];
  // registerpackage:89
  assign n15943 = bus_din[5];
  // registerpackage:89
  assign n15944 = bus_din[6];
  // registerpackage:89
  assign n15945 = bus_din[7];
  // registerpackage:87
  assign n15948 = n15937 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15949 = {n15945, n15944, n15943, n15942, n15941, n15940, n15939, n15938};
  // registerpackage:87
  assign n15950 = n15937 ? n15949 : dout_buffer;
  // registerpackage:81
  assign n15952 = bus_rst ? 1'b0 : n15948;
  // registerpackage:81
  assign n15955 = bus_rst ? 8'b00000000 : n15950;
  // registerpackage:102
  assign n15959 = din[0];
  // registerpackage:102
  assign n15960 = bus_adr == adri;
  // registerpackage:102
  assign n15961 = n15960 ? n15959 : 1'b0;
  // registerpackage:102
  assign n15963 = din[1];
  // registerpackage:102
  assign n15964 = bus_adr == adri;
  // registerpackage:102
  assign n15965 = n15964 ? n15963 : 1'b0;
  // registerpackage:102
  assign n15967 = din[2];
  // registerpackage:102
  assign n15968 = bus_adr == adri;
  // registerpackage:102
  assign n15969 = n15968 ? n15967 : 1'b0;
  // registerpackage:102
  assign n15971 = din[3];
  // registerpackage:102
  assign n15972 = bus_adr == adri;
  // registerpackage:102
  assign n15973 = n15972 ? n15971 : 1'b0;
  // registerpackage:102
  assign n15975 = din[4];
  // registerpackage:102
  assign n15976 = bus_adr == adri;
  // registerpackage:102
  assign n15977 = n15976 ? n15975 : 1'b0;
  // registerpackage:102
  assign n15979 = din[5];
  // registerpackage:102
  assign n15980 = bus_adr == adri;
  // registerpackage:102
  assign n15981 = n15980 ? n15979 : 1'b0;
  // registerpackage:102
  assign n15983 = din[6];
  // registerpackage:102
  assign n15984 = bus_adr == adri;
  // registerpackage:102
  assign n15985 = n15984 ? n15983 : 1'b0;
  // registerpackage:102
  assign n15987 = din[7];
  // registerpackage:102
  assign n15988 = bus_adr == adri;
  // registerpackage:102
  assign n15989 = n15988 ? n15987 : 1'b0;
  // registerpackage:58
  assign n15991 = {n15989, n15985, n15981, n15977, n15973, n15969, n15965, n15961};
  // registerpackage:77
  always @(posedge clk)
    n15992 <= n15952;
  initial
    n15992 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15993 <= n15955;
  initial
    n15993 = 8'b00000000;
endmodule

module lynx_ereg_0_6087056d6c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15868;
  wire n15869;
  wire n15870;
  wire n15871;
  wire n15872;
  wire n15873;
  wire n15874;
  wire n15875;
  wire n15876;
  wire n15877;
  wire n15880;
  wire [7:0] n15881;
  wire [7:0] n15882;
  wire n15884;
  wire [7:0] n15887;
  wire n15891;
  wire n15892;
  wire n15893;
  wire n15895;
  wire n15896;
  wire n15897;
  wire n15899;
  wire n15900;
  wire n15901;
  wire n15903;
  wire n15904;
  wire n15905;
  wire n15907;
  wire n15908;
  wire n15909;
  wire n15911;
  wire n15912;
  wire n15913;
  wire n15915;
  wire n15916;
  wire n15917;
  wire n15919;
  wire n15920;
  wire n15921;
  wire [7:0] n15923;
  reg n15924;
  reg [7:0] n15925;
  assign bus_dout = n15923; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15924; //(module output)
  // registerpackage:67
  assign dout_buffer = n15925;
  // registerpackage:69
  assign adri = 9'b001100011;
  // registerpackage:87
  assign n15868 = bus_adr == adri;
  // registerpackage:87
  assign n15869 = bus_wren & n15868;
  // registerpackage:89
  assign n15870 = bus_din[0];
  // registerpackage:89
  assign n15871 = bus_din[1];
  // registerpackage:89
  assign n15872 = bus_din[2];
  // registerpackage:89
  assign n15873 = bus_din[3];
  // registerpackage:89
  assign n15874 = bus_din[4];
  // registerpackage:89
  assign n15875 = bus_din[5];
  // registerpackage:89
  assign n15876 = bus_din[6];
  // registerpackage:89
  assign n15877 = bus_din[7];
  // registerpackage:87
  assign n15880 = n15869 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15881 = {n15877, n15876, n15875, n15874, n15873, n15872, n15871, n15870};
  // registerpackage:87
  assign n15882 = n15869 ? n15881 : dout_buffer;
  // registerpackage:81
  assign n15884 = bus_rst ? 1'b0 : n15880;
  // registerpackage:81
  assign n15887 = bus_rst ? 8'b00000000 : n15882;
  // registerpackage:102
  assign n15891 = din[0];
  // registerpackage:102
  assign n15892 = bus_adr == adri;
  // registerpackage:102
  assign n15893 = n15892 ? n15891 : 1'b0;
  // registerpackage:102
  assign n15895 = din[1];
  // registerpackage:102
  assign n15896 = bus_adr == adri;
  // registerpackage:102
  assign n15897 = n15896 ? n15895 : 1'b0;
  // registerpackage:102
  assign n15899 = din[2];
  // registerpackage:102
  assign n15900 = bus_adr == adri;
  // registerpackage:102
  assign n15901 = n15900 ? n15899 : 1'b0;
  // registerpackage:102
  assign n15903 = din[3];
  // registerpackage:102
  assign n15904 = bus_adr == adri;
  // registerpackage:102
  assign n15905 = n15904 ? n15903 : 1'b0;
  // registerpackage:102
  assign n15907 = din[4];
  // registerpackage:102
  assign n15908 = bus_adr == adri;
  // registerpackage:102
  assign n15909 = n15908 ? n15907 : 1'b0;
  // registerpackage:102
  assign n15911 = din[5];
  // registerpackage:102
  assign n15912 = bus_adr == adri;
  // registerpackage:102
  assign n15913 = n15912 ? n15911 : 1'b0;
  // registerpackage:102
  assign n15915 = din[6];
  // registerpackage:102
  assign n15916 = bus_adr == adri;
  // registerpackage:102
  assign n15917 = n15916 ? n15915 : 1'b0;
  // registerpackage:102
  assign n15919 = din[7];
  // registerpackage:102
  assign n15920 = bus_adr == adri;
  // registerpackage:102
  assign n15921 = n15920 ? n15919 : 1'b0;
  // registerpackage:58
  assign n15923 = {n15921, n15917, n15913, n15909, n15905, n15901, n15897, n15893};
  // registerpackage:77
  always @(posedge clk)
    n15924 <= n15884;
  initial
    n15924 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15925 <= n15887;
  initial
    n15925 = 8'b00000000;
endmodule

module lynx_ereg_0_925b4eb5eb
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15800;
  wire n15801;
  wire n15802;
  wire n15803;
  wire n15804;
  wire n15805;
  wire n15806;
  wire n15807;
  wire n15808;
  wire n15809;
  wire n15812;
  wire [7:0] n15813;
  wire [7:0] n15814;
  wire n15816;
  wire [7:0] n15819;
  wire n15823;
  wire n15824;
  wire n15825;
  wire n15827;
  wire n15828;
  wire n15829;
  wire n15831;
  wire n15832;
  wire n15833;
  wire n15835;
  wire n15836;
  wire n15837;
  wire n15839;
  wire n15840;
  wire n15841;
  wire n15843;
  wire n15844;
  wire n15845;
  wire n15847;
  wire n15848;
  wire n15849;
  wire n15851;
  wire n15852;
  wire n15853;
  wire [7:0] n15855;
  reg n15856;
  reg [7:0] n15857;
  assign bus_dout = n15855; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15856; //(module output)
  // registerpackage:67
  assign dout_buffer = n15857;
  // registerpackage:69
  assign adri = 9'b001100010;
  // registerpackage:87
  assign n15800 = bus_adr == adri;
  // registerpackage:87
  assign n15801 = bus_wren & n15800;
  // registerpackage:89
  assign n15802 = bus_din[0];
  // registerpackage:89
  assign n15803 = bus_din[1];
  // registerpackage:89
  assign n15804 = bus_din[2];
  // registerpackage:89
  assign n15805 = bus_din[3];
  // registerpackage:89
  assign n15806 = bus_din[4];
  // registerpackage:89
  assign n15807 = bus_din[5];
  // registerpackage:89
  assign n15808 = bus_din[6];
  // registerpackage:89
  assign n15809 = bus_din[7];
  // registerpackage:87
  assign n15812 = n15801 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15813 = {n15809, n15808, n15807, n15806, n15805, n15804, n15803, n15802};
  // registerpackage:87
  assign n15814 = n15801 ? n15813 : dout_buffer;
  // registerpackage:81
  assign n15816 = bus_rst ? 1'b0 : n15812;
  // registerpackage:81
  assign n15819 = bus_rst ? 8'b00000000 : n15814;
  // registerpackage:102
  assign n15823 = din[0];
  // registerpackage:102
  assign n15824 = bus_adr == adri;
  // registerpackage:102
  assign n15825 = n15824 ? n15823 : 1'b0;
  // registerpackage:102
  assign n15827 = din[1];
  // registerpackage:102
  assign n15828 = bus_adr == adri;
  // registerpackage:102
  assign n15829 = n15828 ? n15827 : 1'b0;
  // registerpackage:102
  assign n15831 = din[2];
  // registerpackage:102
  assign n15832 = bus_adr == adri;
  // registerpackage:102
  assign n15833 = n15832 ? n15831 : 1'b0;
  // registerpackage:102
  assign n15835 = din[3];
  // registerpackage:102
  assign n15836 = bus_adr == adri;
  // registerpackage:102
  assign n15837 = n15836 ? n15835 : 1'b0;
  // registerpackage:102
  assign n15839 = din[4];
  // registerpackage:102
  assign n15840 = bus_adr == adri;
  // registerpackage:102
  assign n15841 = n15840 ? n15839 : 1'b0;
  // registerpackage:102
  assign n15843 = din[5];
  // registerpackage:102
  assign n15844 = bus_adr == adri;
  // registerpackage:102
  assign n15845 = n15844 ? n15843 : 1'b0;
  // registerpackage:102
  assign n15847 = din[6];
  // registerpackage:102
  assign n15848 = bus_adr == adri;
  // registerpackage:102
  assign n15849 = n15848 ? n15847 : 1'b0;
  // registerpackage:102
  assign n15851 = din[7];
  // registerpackage:102
  assign n15852 = bus_adr == adri;
  // registerpackage:102
  assign n15853 = n15852 ? n15851 : 1'b0;
  // registerpackage:58
  assign n15855 = {n15853, n15849, n15845, n15841, n15837, n15833, n15829, n15825};
  // registerpackage:77
  always @(posedge clk)
    n15856 <= n15816;
  initial
    n15856 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15857 <= n15819;
  initial
    n15857 = 8'b00000000;
endmodule

module lynx_ereg_0_8215e3b55a
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15732;
  wire n15733;
  wire n15734;
  wire n15735;
  wire n15736;
  wire n15737;
  wire n15738;
  wire n15739;
  wire n15740;
  wire n15741;
  wire n15744;
  wire [7:0] n15745;
  wire [7:0] n15746;
  wire n15748;
  wire [7:0] n15751;
  wire n15755;
  wire n15756;
  wire n15757;
  wire n15759;
  wire n15760;
  wire n15761;
  wire n15763;
  wire n15764;
  wire n15765;
  wire n15767;
  wire n15768;
  wire n15769;
  wire n15771;
  wire n15772;
  wire n15773;
  wire n15775;
  wire n15776;
  wire n15777;
  wire n15779;
  wire n15780;
  wire n15781;
  wire n15783;
  wire n15784;
  wire n15785;
  wire [7:0] n15787;
  reg n15788;
  reg [7:0] n15789;
  assign bus_dout = n15787; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15788; //(module output)
  // registerpackage:67
  assign dout_buffer = n15789;
  // registerpackage:69
  assign adri = 9'b001100001;
  // registerpackage:87
  assign n15732 = bus_adr == adri;
  // registerpackage:87
  assign n15733 = bus_wren & n15732;
  // registerpackage:89
  assign n15734 = bus_din[0];
  // registerpackage:89
  assign n15735 = bus_din[1];
  // registerpackage:89
  assign n15736 = bus_din[2];
  // registerpackage:89
  assign n15737 = bus_din[3];
  // registerpackage:89
  assign n15738 = bus_din[4];
  // registerpackage:89
  assign n15739 = bus_din[5];
  // registerpackage:89
  assign n15740 = bus_din[6];
  // registerpackage:89
  assign n15741 = bus_din[7];
  // registerpackage:87
  assign n15744 = n15733 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15745 = {n15741, n15740, n15739, n15738, n15737, n15736, n15735, n15734};
  // registerpackage:87
  assign n15746 = n15733 ? n15745 : dout_buffer;
  // registerpackage:81
  assign n15748 = bus_rst ? 1'b0 : n15744;
  // registerpackage:81
  assign n15751 = bus_rst ? 8'b00000000 : n15746;
  // registerpackage:102
  assign n15755 = din[0];
  // registerpackage:102
  assign n15756 = bus_adr == adri;
  // registerpackage:102
  assign n15757 = n15756 ? n15755 : 1'b0;
  // registerpackage:102
  assign n15759 = din[1];
  // registerpackage:102
  assign n15760 = bus_adr == adri;
  // registerpackage:102
  assign n15761 = n15760 ? n15759 : 1'b0;
  // registerpackage:102
  assign n15763 = din[2];
  // registerpackage:102
  assign n15764 = bus_adr == adri;
  // registerpackage:102
  assign n15765 = n15764 ? n15763 : 1'b0;
  // registerpackage:102
  assign n15767 = din[3];
  // registerpackage:102
  assign n15768 = bus_adr == adri;
  // registerpackage:102
  assign n15769 = n15768 ? n15767 : 1'b0;
  // registerpackage:102
  assign n15771 = din[4];
  // registerpackage:102
  assign n15772 = bus_adr == adri;
  // registerpackage:102
  assign n15773 = n15772 ? n15771 : 1'b0;
  // registerpackage:102
  assign n15775 = din[5];
  // registerpackage:102
  assign n15776 = bus_adr == adri;
  // registerpackage:102
  assign n15777 = n15776 ? n15775 : 1'b0;
  // registerpackage:102
  assign n15779 = din[6];
  // registerpackage:102
  assign n15780 = bus_adr == adri;
  // registerpackage:102
  assign n15781 = n15780 ? n15779 : 1'b0;
  // registerpackage:102
  assign n15783 = din[7];
  // registerpackage:102
  assign n15784 = bus_adr == adri;
  // registerpackage:102
  assign n15785 = n15784 ? n15783 : 1'b0;
  // registerpackage:58
  assign n15787 = {n15785, n15781, n15777, n15773, n15769, n15765, n15761, n15757};
  // registerpackage:77
  always @(posedge clk)
    n15788 <= n15748;
  initial
    n15788 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15789 <= n15751;
  initial
    n15789 = 8'b00000000;
endmodule

module lynx_ereg_0_4adb3fb901
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15664;
  wire n15665;
  wire n15666;
  wire n15667;
  wire n15668;
  wire n15669;
  wire n15670;
  wire n15671;
  wire n15672;
  wire n15673;
  wire n15676;
  wire [7:0] n15677;
  wire [7:0] n15678;
  wire n15680;
  wire [7:0] n15683;
  wire n15687;
  wire n15688;
  wire n15689;
  wire n15691;
  wire n15692;
  wire n15693;
  wire n15695;
  wire n15696;
  wire n15697;
  wire n15699;
  wire n15700;
  wire n15701;
  wire n15703;
  wire n15704;
  wire n15705;
  wire n15707;
  wire n15708;
  wire n15709;
  wire n15711;
  wire n15712;
  wire n15713;
  wire n15715;
  wire n15716;
  wire n15717;
  wire [7:0] n15719;
  reg n15720;
  reg [7:0] n15721;
  assign bus_dout = n15719; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15720; //(module output)
  // registerpackage:67
  assign dout_buffer = n15721;
  // registerpackage:69
  assign adri = 9'b001100000;
  // registerpackage:87
  assign n15664 = bus_adr == adri;
  // registerpackage:87
  assign n15665 = bus_wren & n15664;
  // registerpackage:89
  assign n15666 = bus_din[0];
  // registerpackage:89
  assign n15667 = bus_din[1];
  // registerpackage:89
  assign n15668 = bus_din[2];
  // registerpackage:89
  assign n15669 = bus_din[3];
  // registerpackage:89
  assign n15670 = bus_din[4];
  // registerpackage:89
  assign n15671 = bus_din[5];
  // registerpackage:89
  assign n15672 = bus_din[6];
  // registerpackage:89
  assign n15673 = bus_din[7];
  // registerpackage:87
  assign n15676 = n15665 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15677 = {n15673, n15672, n15671, n15670, n15669, n15668, n15667, n15666};
  // registerpackage:87
  assign n15678 = n15665 ? n15677 : dout_buffer;
  // registerpackage:81
  assign n15680 = bus_rst ? 1'b0 : n15676;
  // registerpackage:81
  assign n15683 = bus_rst ? 8'b00000000 : n15678;
  // registerpackage:102
  assign n15687 = din[0];
  // registerpackage:102
  assign n15688 = bus_adr == adri;
  // registerpackage:102
  assign n15689 = n15688 ? n15687 : 1'b0;
  // registerpackage:102
  assign n15691 = din[1];
  // registerpackage:102
  assign n15692 = bus_adr == adri;
  // registerpackage:102
  assign n15693 = n15692 ? n15691 : 1'b0;
  // registerpackage:102
  assign n15695 = din[2];
  // registerpackage:102
  assign n15696 = bus_adr == adri;
  // registerpackage:102
  assign n15697 = n15696 ? n15695 : 1'b0;
  // registerpackage:102
  assign n15699 = din[3];
  // registerpackage:102
  assign n15700 = bus_adr == adri;
  // registerpackage:102
  assign n15701 = n15700 ? n15699 : 1'b0;
  // registerpackage:102
  assign n15703 = din[4];
  // registerpackage:102
  assign n15704 = bus_adr == adri;
  // registerpackage:102
  assign n15705 = n15704 ? n15703 : 1'b0;
  // registerpackage:102
  assign n15707 = din[5];
  // registerpackage:102
  assign n15708 = bus_adr == adri;
  // registerpackage:102
  assign n15709 = n15708 ? n15707 : 1'b0;
  // registerpackage:102
  assign n15711 = din[6];
  // registerpackage:102
  assign n15712 = bus_adr == adri;
  // registerpackage:102
  assign n15713 = n15712 ? n15711 : 1'b0;
  // registerpackage:102
  assign n15715 = din[7];
  // registerpackage:102
  assign n15716 = bus_adr == adri;
  // registerpackage:102
  assign n15717 = n15716 ? n15715 : 1'b0;
  // registerpackage:58
  assign n15719 = {n15717, n15713, n15709, n15705, n15701, n15697, n15693, n15689};
  // registerpackage:77
  always @(posedge clk)
    n15720 <= n15680;
  initial
    n15720 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15721 <= n15683;
  initial
    n15721 = 8'b00000000;
endmodule

module lynx_ereg_0_da2101713a
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15596;
  wire n15597;
  wire n15598;
  wire n15599;
  wire n15600;
  wire n15601;
  wire n15602;
  wire n15603;
  wire n15604;
  wire n15605;
  wire n15608;
  wire [7:0] n15609;
  wire [7:0] n15610;
  wire n15612;
  wire [7:0] n15615;
  wire n15619;
  wire n15620;
  wire n15621;
  wire n15623;
  wire n15624;
  wire n15625;
  wire n15627;
  wire n15628;
  wire n15629;
  wire n15631;
  wire n15632;
  wire n15633;
  wire n15635;
  wire n15636;
  wire n15637;
  wire n15639;
  wire n15640;
  wire n15641;
  wire n15643;
  wire n15644;
  wire n15645;
  wire n15647;
  wire n15648;
  wire n15649;
  wire [7:0] n15651;
  reg n15652;
  reg [7:0] n15653;
  assign bus_dout = n15651; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15652; //(module output)
  // registerpackage:67
  assign dout_buffer = n15653;
  // registerpackage:69
  assign adri = 9'b001010111;
  // registerpackage:87
  assign n15596 = bus_adr == adri;
  // registerpackage:87
  assign n15597 = bus_wren & n15596;
  // registerpackage:89
  assign n15598 = bus_din[0];
  // registerpackage:89
  assign n15599 = bus_din[1];
  // registerpackage:89
  assign n15600 = bus_din[2];
  // registerpackage:89
  assign n15601 = bus_din[3];
  // registerpackage:89
  assign n15602 = bus_din[4];
  // registerpackage:89
  assign n15603 = bus_din[5];
  // registerpackage:89
  assign n15604 = bus_din[6];
  // registerpackage:89
  assign n15605 = bus_din[7];
  // registerpackage:87
  assign n15608 = n15597 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15609 = {n15605, n15604, n15603, n15602, n15601, n15600, n15599, n15598};
  // registerpackage:87
  assign n15610 = n15597 ? n15609 : dout_buffer;
  // registerpackage:81
  assign n15612 = bus_rst ? 1'b0 : n15608;
  // registerpackage:81
  assign n15615 = bus_rst ? 8'b00000000 : n15610;
  // registerpackage:102
  assign n15619 = din[0];
  // registerpackage:102
  assign n15620 = bus_adr == adri;
  // registerpackage:102
  assign n15621 = n15620 ? n15619 : 1'b0;
  // registerpackage:102
  assign n15623 = din[1];
  // registerpackage:102
  assign n15624 = bus_adr == adri;
  // registerpackage:102
  assign n15625 = n15624 ? n15623 : 1'b0;
  // registerpackage:102
  assign n15627 = din[2];
  // registerpackage:102
  assign n15628 = bus_adr == adri;
  // registerpackage:102
  assign n15629 = n15628 ? n15627 : 1'b0;
  // registerpackage:102
  assign n15631 = din[3];
  // registerpackage:102
  assign n15632 = bus_adr == adri;
  // registerpackage:102
  assign n15633 = n15632 ? n15631 : 1'b0;
  // registerpackage:102
  assign n15635 = din[4];
  // registerpackage:102
  assign n15636 = bus_adr == adri;
  // registerpackage:102
  assign n15637 = n15636 ? n15635 : 1'b0;
  // registerpackage:102
  assign n15639 = din[5];
  // registerpackage:102
  assign n15640 = bus_adr == adri;
  // registerpackage:102
  assign n15641 = n15640 ? n15639 : 1'b0;
  // registerpackage:102
  assign n15643 = din[6];
  // registerpackage:102
  assign n15644 = bus_adr == adri;
  // registerpackage:102
  assign n15645 = n15644 ? n15643 : 1'b0;
  // registerpackage:102
  assign n15647 = din[7];
  // registerpackage:102
  assign n15648 = bus_adr == adri;
  // registerpackage:102
  assign n15649 = n15648 ? n15647 : 1'b0;
  // registerpackage:58
  assign n15651 = {n15649, n15645, n15641, n15637, n15633, n15629, n15625, n15621};
  // registerpackage:77
  always @(posedge clk)
    n15652 <= n15612;
  initial
    n15652 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15653 <= n15615;
  initial
    n15653 = 8'b00000000;
endmodule

module lynx_ereg_0_f38ebb1b4c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15528;
  wire n15529;
  wire n15530;
  wire n15531;
  wire n15532;
  wire n15533;
  wire n15534;
  wire n15535;
  wire n15536;
  wire n15537;
  wire n15540;
  wire [7:0] n15541;
  wire [7:0] n15542;
  wire n15544;
  wire [7:0] n15547;
  wire n15551;
  wire n15552;
  wire n15553;
  wire n15555;
  wire n15556;
  wire n15557;
  wire n15559;
  wire n15560;
  wire n15561;
  wire n15563;
  wire n15564;
  wire n15565;
  wire n15567;
  wire n15568;
  wire n15569;
  wire n15571;
  wire n15572;
  wire n15573;
  wire n15575;
  wire n15576;
  wire n15577;
  wire n15579;
  wire n15580;
  wire n15581;
  wire [7:0] n15583;
  reg n15584;
  reg [7:0] n15585;
  assign bus_dout = n15583; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15584; //(module output)
  // registerpackage:67
  assign dout_buffer = n15585;
  // registerpackage:69
  assign adri = 9'b001010110;
  // registerpackage:87
  assign n15528 = bus_adr == adri;
  // registerpackage:87
  assign n15529 = bus_wren & n15528;
  // registerpackage:89
  assign n15530 = bus_din[0];
  // registerpackage:89
  assign n15531 = bus_din[1];
  // registerpackage:89
  assign n15532 = bus_din[2];
  // registerpackage:89
  assign n15533 = bus_din[3];
  // registerpackage:89
  assign n15534 = bus_din[4];
  // registerpackage:89
  assign n15535 = bus_din[5];
  // registerpackage:89
  assign n15536 = bus_din[6];
  // registerpackage:89
  assign n15537 = bus_din[7];
  // registerpackage:87
  assign n15540 = n15529 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15541 = {n15537, n15536, n15535, n15534, n15533, n15532, n15531, n15530};
  // registerpackage:87
  assign n15542 = n15529 ? n15541 : dout_buffer;
  // registerpackage:81
  assign n15544 = bus_rst ? 1'b0 : n15540;
  // registerpackage:81
  assign n15547 = bus_rst ? 8'b00000000 : n15542;
  // registerpackage:102
  assign n15551 = din[0];
  // registerpackage:102
  assign n15552 = bus_adr == adri;
  // registerpackage:102
  assign n15553 = n15552 ? n15551 : 1'b0;
  // registerpackage:102
  assign n15555 = din[1];
  // registerpackage:102
  assign n15556 = bus_adr == adri;
  // registerpackage:102
  assign n15557 = n15556 ? n15555 : 1'b0;
  // registerpackage:102
  assign n15559 = din[2];
  // registerpackage:102
  assign n15560 = bus_adr == adri;
  // registerpackage:102
  assign n15561 = n15560 ? n15559 : 1'b0;
  // registerpackage:102
  assign n15563 = din[3];
  // registerpackage:102
  assign n15564 = bus_adr == adri;
  // registerpackage:102
  assign n15565 = n15564 ? n15563 : 1'b0;
  // registerpackage:102
  assign n15567 = din[4];
  // registerpackage:102
  assign n15568 = bus_adr == adri;
  // registerpackage:102
  assign n15569 = n15568 ? n15567 : 1'b0;
  // registerpackage:102
  assign n15571 = din[5];
  // registerpackage:102
  assign n15572 = bus_adr == adri;
  // registerpackage:102
  assign n15573 = n15572 ? n15571 : 1'b0;
  // registerpackage:102
  assign n15575 = din[6];
  // registerpackage:102
  assign n15576 = bus_adr == adri;
  // registerpackage:102
  assign n15577 = n15576 ? n15575 : 1'b0;
  // registerpackage:102
  assign n15579 = din[7];
  // registerpackage:102
  assign n15580 = bus_adr == adri;
  // registerpackage:102
  assign n15581 = n15580 ? n15579 : 1'b0;
  // registerpackage:58
  assign n15583 = {n15581, n15577, n15573, n15569, n15565, n15561, n15557, n15553};
  // registerpackage:77
  always @(posedge clk)
    n15584 <= n15544;
  initial
    n15584 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15585 <= n15547;
  initial
    n15585 = 8'b00000000;
endmodule

module lynx_ereg_0_4793361327
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15460;
  wire n15461;
  wire n15462;
  wire n15463;
  wire n15464;
  wire n15465;
  wire n15466;
  wire n15467;
  wire n15468;
  wire n15469;
  wire n15472;
  wire [7:0] n15473;
  wire [7:0] n15474;
  wire n15476;
  wire [7:0] n15479;
  wire n15483;
  wire n15484;
  wire n15485;
  wire n15487;
  wire n15488;
  wire n15489;
  wire n15491;
  wire n15492;
  wire n15493;
  wire n15495;
  wire n15496;
  wire n15497;
  wire n15499;
  wire n15500;
  wire n15501;
  wire n15503;
  wire n15504;
  wire n15505;
  wire n15507;
  wire n15508;
  wire n15509;
  wire n15511;
  wire n15512;
  wire n15513;
  wire [7:0] n15515;
  reg n15516;
  reg [7:0] n15517;
  assign bus_dout = n15515; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15516; //(module output)
  // registerpackage:67
  assign dout_buffer = n15517;
  // registerpackage:69
  assign adri = 9'b001010101;
  // registerpackage:87
  assign n15460 = bus_adr == adri;
  // registerpackage:87
  assign n15461 = bus_wren & n15460;
  // registerpackage:89
  assign n15462 = bus_din[0];
  // registerpackage:89
  assign n15463 = bus_din[1];
  // registerpackage:89
  assign n15464 = bus_din[2];
  // registerpackage:89
  assign n15465 = bus_din[3];
  // registerpackage:89
  assign n15466 = bus_din[4];
  // registerpackage:89
  assign n15467 = bus_din[5];
  // registerpackage:89
  assign n15468 = bus_din[6];
  // registerpackage:89
  assign n15469 = bus_din[7];
  // registerpackage:87
  assign n15472 = n15461 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15473 = {n15469, n15468, n15467, n15466, n15465, n15464, n15463, n15462};
  // registerpackage:87
  assign n15474 = n15461 ? n15473 : dout_buffer;
  // registerpackage:81
  assign n15476 = bus_rst ? 1'b0 : n15472;
  // registerpackage:81
  assign n15479 = bus_rst ? 8'b00000000 : n15474;
  // registerpackage:102
  assign n15483 = din[0];
  // registerpackage:102
  assign n15484 = bus_adr == adri;
  // registerpackage:102
  assign n15485 = n15484 ? n15483 : 1'b0;
  // registerpackage:102
  assign n15487 = din[1];
  // registerpackage:102
  assign n15488 = bus_adr == adri;
  // registerpackage:102
  assign n15489 = n15488 ? n15487 : 1'b0;
  // registerpackage:102
  assign n15491 = din[2];
  // registerpackage:102
  assign n15492 = bus_adr == adri;
  // registerpackage:102
  assign n15493 = n15492 ? n15491 : 1'b0;
  // registerpackage:102
  assign n15495 = din[3];
  // registerpackage:102
  assign n15496 = bus_adr == adri;
  // registerpackage:102
  assign n15497 = n15496 ? n15495 : 1'b0;
  // registerpackage:102
  assign n15499 = din[4];
  // registerpackage:102
  assign n15500 = bus_adr == adri;
  // registerpackage:102
  assign n15501 = n15500 ? n15499 : 1'b0;
  // registerpackage:102
  assign n15503 = din[5];
  // registerpackage:102
  assign n15504 = bus_adr == adri;
  // registerpackage:102
  assign n15505 = n15504 ? n15503 : 1'b0;
  // registerpackage:102
  assign n15507 = din[6];
  // registerpackage:102
  assign n15508 = bus_adr == adri;
  // registerpackage:102
  assign n15509 = n15508 ? n15507 : 1'b0;
  // registerpackage:102
  assign n15511 = din[7];
  // registerpackage:102
  assign n15512 = bus_adr == adri;
  // registerpackage:102
  assign n15513 = n15512 ? n15511 : 1'b0;
  // registerpackage:58
  assign n15515 = {n15513, n15509, n15505, n15501, n15497, n15493, n15489, n15485};
  // registerpackage:77
  always @(posedge clk)
    n15516 <= n15476;
  initial
    n15516 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15517 <= n15479;
  initial
    n15517 = 8'b00000000;
endmodule

module lynx_ereg_0_512e7ca7e6
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15392;
  wire n15393;
  wire n15394;
  wire n15395;
  wire n15396;
  wire n15397;
  wire n15398;
  wire n15399;
  wire n15400;
  wire n15401;
  wire n15404;
  wire [7:0] n15405;
  wire [7:0] n15406;
  wire n15408;
  wire [7:0] n15411;
  wire n15415;
  wire n15416;
  wire n15417;
  wire n15419;
  wire n15420;
  wire n15421;
  wire n15423;
  wire n15424;
  wire n15425;
  wire n15427;
  wire n15428;
  wire n15429;
  wire n15431;
  wire n15432;
  wire n15433;
  wire n15435;
  wire n15436;
  wire n15437;
  wire n15439;
  wire n15440;
  wire n15441;
  wire n15443;
  wire n15444;
  wire n15445;
  wire [7:0] n15447;
  reg n15448;
  reg [7:0] n15449;
  assign bus_dout = n15447; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15448; //(module output)
  // registerpackage:67
  assign dout_buffer = n15449;
  // registerpackage:69
  assign adri = 9'b001010100;
  // registerpackage:87
  assign n15392 = bus_adr == adri;
  // registerpackage:87
  assign n15393 = bus_wren & n15392;
  // registerpackage:89
  assign n15394 = bus_din[0];
  // registerpackage:89
  assign n15395 = bus_din[1];
  // registerpackage:89
  assign n15396 = bus_din[2];
  // registerpackage:89
  assign n15397 = bus_din[3];
  // registerpackage:89
  assign n15398 = bus_din[4];
  // registerpackage:89
  assign n15399 = bus_din[5];
  // registerpackage:89
  assign n15400 = bus_din[6];
  // registerpackage:89
  assign n15401 = bus_din[7];
  // registerpackage:87
  assign n15404 = n15393 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15405 = {n15401, n15400, n15399, n15398, n15397, n15396, n15395, n15394};
  // registerpackage:87
  assign n15406 = n15393 ? n15405 : dout_buffer;
  // registerpackage:81
  assign n15408 = bus_rst ? 1'b0 : n15404;
  // registerpackage:81
  assign n15411 = bus_rst ? 8'b00000000 : n15406;
  // registerpackage:102
  assign n15415 = din[0];
  // registerpackage:102
  assign n15416 = bus_adr == adri;
  // registerpackage:102
  assign n15417 = n15416 ? n15415 : 1'b0;
  // registerpackage:102
  assign n15419 = din[1];
  // registerpackage:102
  assign n15420 = bus_adr == adri;
  // registerpackage:102
  assign n15421 = n15420 ? n15419 : 1'b0;
  // registerpackage:102
  assign n15423 = din[2];
  // registerpackage:102
  assign n15424 = bus_adr == adri;
  // registerpackage:102
  assign n15425 = n15424 ? n15423 : 1'b0;
  // registerpackage:102
  assign n15427 = din[3];
  // registerpackage:102
  assign n15428 = bus_adr == adri;
  // registerpackage:102
  assign n15429 = n15428 ? n15427 : 1'b0;
  // registerpackage:102
  assign n15431 = din[4];
  // registerpackage:102
  assign n15432 = bus_adr == adri;
  // registerpackage:102
  assign n15433 = n15432 ? n15431 : 1'b0;
  // registerpackage:102
  assign n15435 = din[5];
  // registerpackage:102
  assign n15436 = bus_adr == adri;
  // registerpackage:102
  assign n15437 = n15436 ? n15435 : 1'b0;
  // registerpackage:102
  assign n15439 = din[6];
  // registerpackage:102
  assign n15440 = bus_adr == adri;
  // registerpackage:102
  assign n15441 = n15440 ? n15439 : 1'b0;
  // registerpackage:102
  assign n15443 = din[7];
  // registerpackage:102
  assign n15444 = bus_adr == adri;
  // registerpackage:102
  assign n15445 = n15444 ? n15443 : 1'b0;
  // registerpackage:58
  assign n15447 = {n15445, n15441, n15437, n15433, n15429, n15425, n15421, n15417};
  // registerpackage:77
  always @(posedge clk)
    n15448 <= n15408;
  initial
    n15448 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15449 <= n15411;
  initial
    n15449 = 8'b00000000;
endmodule

module lynx_ereg_0_0a83e3374e
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15324;
  wire n15325;
  wire n15326;
  wire n15327;
  wire n15328;
  wire n15329;
  wire n15330;
  wire n15331;
  wire n15332;
  wire n15333;
  wire n15336;
  wire [7:0] n15337;
  wire [7:0] n15338;
  wire n15340;
  wire [7:0] n15343;
  wire n15347;
  wire n15348;
  wire n15349;
  wire n15351;
  wire n15352;
  wire n15353;
  wire n15355;
  wire n15356;
  wire n15357;
  wire n15359;
  wire n15360;
  wire n15361;
  wire n15363;
  wire n15364;
  wire n15365;
  wire n15367;
  wire n15368;
  wire n15369;
  wire n15371;
  wire n15372;
  wire n15373;
  wire n15375;
  wire n15376;
  wire n15377;
  wire [7:0] n15379;
  reg n15380;
  reg [7:0] n15381;
  assign bus_dout = n15379; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15380; //(module output)
  // registerpackage:67
  assign dout_buffer = n15381;
  // registerpackage:69
  assign adri = 9'b001010011;
  // registerpackage:87
  assign n15324 = bus_adr == adri;
  // registerpackage:87
  assign n15325 = bus_wren & n15324;
  // registerpackage:89
  assign n15326 = bus_din[0];
  // registerpackage:89
  assign n15327 = bus_din[1];
  // registerpackage:89
  assign n15328 = bus_din[2];
  // registerpackage:89
  assign n15329 = bus_din[3];
  // registerpackage:89
  assign n15330 = bus_din[4];
  // registerpackage:89
  assign n15331 = bus_din[5];
  // registerpackage:89
  assign n15332 = bus_din[6];
  // registerpackage:89
  assign n15333 = bus_din[7];
  // registerpackage:87
  assign n15336 = n15325 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15337 = {n15333, n15332, n15331, n15330, n15329, n15328, n15327, n15326};
  // registerpackage:87
  assign n15338 = n15325 ? n15337 : dout_buffer;
  // registerpackage:81
  assign n15340 = bus_rst ? 1'b0 : n15336;
  // registerpackage:81
  assign n15343 = bus_rst ? 8'b00000000 : n15338;
  // registerpackage:102
  assign n15347 = din[0];
  // registerpackage:102
  assign n15348 = bus_adr == adri;
  // registerpackage:102
  assign n15349 = n15348 ? n15347 : 1'b0;
  // registerpackage:102
  assign n15351 = din[1];
  // registerpackage:102
  assign n15352 = bus_adr == adri;
  // registerpackage:102
  assign n15353 = n15352 ? n15351 : 1'b0;
  // registerpackage:102
  assign n15355 = din[2];
  // registerpackage:102
  assign n15356 = bus_adr == adri;
  // registerpackage:102
  assign n15357 = n15356 ? n15355 : 1'b0;
  // registerpackage:102
  assign n15359 = din[3];
  // registerpackage:102
  assign n15360 = bus_adr == adri;
  // registerpackage:102
  assign n15361 = n15360 ? n15359 : 1'b0;
  // registerpackage:102
  assign n15363 = din[4];
  // registerpackage:102
  assign n15364 = bus_adr == adri;
  // registerpackage:102
  assign n15365 = n15364 ? n15363 : 1'b0;
  // registerpackage:102
  assign n15367 = din[5];
  // registerpackage:102
  assign n15368 = bus_adr == adri;
  // registerpackage:102
  assign n15369 = n15368 ? n15367 : 1'b0;
  // registerpackage:102
  assign n15371 = din[6];
  // registerpackage:102
  assign n15372 = bus_adr == adri;
  // registerpackage:102
  assign n15373 = n15372 ? n15371 : 1'b0;
  // registerpackage:102
  assign n15375 = din[7];
  // registerpackage:102
  assign n15376 = bus_adr == adri;
  // registerpackage:102
  assign n15377 = n15376 ? n15375 : 1'b0;
  // registerpackage:58
  assign n15379 = {n15377, n15373, n15369, n15365, n15361, n15357, n15353, n15349};
  // registerpackage:77
  always @(posedge clk)
    n15380 <= n15340;
  initial
    n15380 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15381 <= n15343;
  initial
    n15381 = 8'b00000000;
endmodule

module lynx_ereg_0_6f97baeb49
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15256;
  wire n15257;
  wire n15258;
  wire n15259;
  wire n15260;
  wire n15261;
  wire n15262;
  wire n15263;
  wire n15264;
  wire n15265;
  wire n15268;
  wire [7:0] n15269;
  wire [7:0] n15270;
  wire n15272;
  wire [7:0] n15275;
  wire n15279;
  wire n15280;
  wire n15281;
  wire n15283;
  wire n15284;
  wire n15285;
  wire n15287;
  wire n15288;
  wire n15289;
  wire n15291;
  wire n15292;
  wire n15293;
  wire n15295;
  wire n15296;
  wire n15297;
  wire n15299;
  wire n15300;
  wire n15301;
  wire n15303;
  wire n15304;
  wire n15305;
  wire n15307;
  wire n15308;
  wire n15309;
  wire [7:0] n15311;
  reg n15312;
  reg [7:0] n15313;
  assign bus_dout = n15311; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15312; //(module output)
  // registerpackage:67
  assign dout_buffer = n15313;
  // registerpackage:69
  assign adri = 9'b001010010;
  // registerpackage:87
  assign n15256 = bus_adr == adri;
  // registerpackage:87
  assign n15257 = bus_wren & n15256;
  // registerpackage:89
  assign n15258 = bus_din[0];
  // registerpackage:89
  assign n15259 = bus_din[1];
  // registerpackage:89
  assign n15260 = bus_din[2];
  // registerpackage:89
  assign n15261 = bus_din[3];
  // registerpackage:89
  assign n15262 = bus_din[4];
  // registerpackage:89
  assign n15263 = bus_din[5];
  // registerpackage:89
  assign n15264 = bus_din[6];
  // registerpackage:89
  assign n15265 = bus_din[7];
  // registerpackage:87
  assign n15268 = n15257 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15269 = {n15265, n15264, n15263, n15262, n15261, n15260, n15259, n15258};
  // registerpackage:87
  assign n15270 = n15257 ? n15269 : dout_buffer;
  // registerpackage:81
  assign n15272 = bus_rst ? 1'b0 : n15268;
  // registerpackage:81
  assign n15275 = bus_rst ? 8'b00000000 : n15270;
  // registerpackage:102
  assign n15279 = din[0];
  // registerpackage:102
  assign n15280 = bus_adr == adri;
  // registerpackage:102
  assign n15281 = n15280 ? n15279 : 1'b0;
  // registerpackage:102
  assign n15283 = din[1];
  // registerpackage:102
  assign n15284 = bus_adr == adri;
  // registerpackage:102
  assign n15285 = n15284 ? n15283 : 1'b0;
  // registerpackage:102
  assign n15287 = din[2];
  // registerpackage:102
  assign n15288 = bus_adr == adri;
  // registerpackage:102
  assign n15289 = n15288 ? n15287 : 1'b0;
  // registerpackage:102
  assign n15291 = din[3];
  // registerpackage:102
  assign n15292 = bus_adr == adri;
  // registerpackage:102
  assign n15293 = n15292 ? n15291 : 1'b0;
  // registerpackage:102
  assign n15295 = din[4];
  // registerpackage:102
  assign n15296 = bus_adr == adri;
  // registerpackage:102
  assign n15297 = n15296 ? n15295 : 1'b0;
  // registerpackage:102
  assign n15299 = din[5];
  // registerpackage:102
  assign n15300 = bus_adr == adri;
  // registerpackage:102
  assign n15301 = n15300 ? n15299 : 1'b0;
  // registerpackage:102
  assign n15303 = din[6];
  // registerpackage:102
  assign n15304 = bus_adr == adri;
  // registerpackage:102
  assign n15305 = n15304 ? n15303 : 1'b0;
  // registerpackage:102
  assign n15307 = din[7];
  // registerpackage:102
  assign n15308 = bus_adr == adri;
  // registerpackage:102
  assign n15309 = n15308 ? n15307 : 1'b0;
  // registerpackage:58
  assign n15311 = {n15309, n15305, n15301, n15297, n15293, n15289, n15285, n15281};
  // registerpackage:77
  always @(posedge clk)
    n15312 <= n15272;
  initial
    n15312 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15313 <= n15275;
  initial
    n15313 = 8'b00000000;
endmodule

module lynx_ereg_0_6f7c37991e
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n15188;
  wire n15189;
  wire n15190;
  wire n15191;
  wire n15192;
  wire n15193;
  wire n15194;
  wire n15195;
  wire n15196;
  wire n15197;
  wire n15200;
  wire [7:0] n15201;
  wire [7:0] n15202;
  wire n15204;
  wire [7:0] n15207;
  wire n15211;
  wire n15212;
  wire n15213;
  wire n15215;
  wire n15216;
  wire n15217;
  wire n15219;
  wire n15220;
  wire n15221;
  wire n15223;
  wire n15224;
  wire n15225;
  wire n15227;
  wire n15228;
  wire n15229;
  wire n15231;
  wire n15232;
  wire n15233;
  wire n15235;
  wire n15236;
  wire n15237;
  wire n15239;
  wire n15240;
  wire n15241;
  wire [7:0] n15243;
  reg n15244;
  reg [7:0] n15245;
  assign bus_dout = n15243; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n15244; //(module output)
  // registerpackage:67
  assign dout_buffer = n15245;
  // registerpackage:69
  assign adri = 9'b010010010;
  // registerpackage:87
  assign n15188 = bus_adr == adri;
  // registerpackage:87
  assign n15189 = bus_wren & n15188;
  // registerpackage:89
  assign n15190 = bus_din[0];
  // registerpackage:89
  assign n15191 = bus_din[1];
  // registerpackage:89
  assign n15192 = bus_din[2];
  // registerpackage:89
  assign n15193 = bus_din[3];
  // registerpackage:89
  assign n15194 = bus_din[4];
  // registerpackage:89
  assign n15195 = bus_din[5];
  // registerpackage:89
  assign n15196 = bus_din[6];
  // registerpackage:89
  assign n15197 = bus_din[7];
  // registerpackage:87
  assign n15200 = n15189 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n15201 = {n15197, n15196, n15195, n15194, n15193, n15192, n15191, n15190};
  // registerpackage:87
  assign n15202 = n15189 ? n15201 : dout_buffer;
  // registerpackage:81
  assign n15204 = bus_rst ? 1'b0 : n15200;
  // registerpackage:81
  assign n15207 = bus_rst ? 8'b00000000 : n15202;
  // registerpackage:102
  assign n15211 = din[0];
  // registerpackage:102
  assign n15212 = bus_adr == adri;
  // registerpackage:102
  assign n15213 = n15212 ? n15211 : 1'b0;
  // registerpackage:102
  assign n15215 = din[1];
  // registerpackage:102
  assign n15216 = bus_adr == adri;
  // registerpackage:102
  assign n15217 = n15216 ? n15215 : 1'b0;
  // registerpackage:102
  assign n15219 = din[2];
  // registerpackage:102
  assign n15220 = bus_adr == adri;
  // registerpackage:102
  assign n15221 = n15220 ? n15219 : 1'b0;
  // registerpackage:102
  assign n15223 = din[3];
  // registerpackage:102
  assign n15224 = bus_adr == adri;
  // registerpackage:102
  assign n15225 = n15224 ? n15223 : 1'b0;
  // registerpackage:102
  assign n15227 = din[4];
  // registerpackage:102
  assign n15228 = bus_adr == adri;
  // registerpackage:102
  assign n15229 = n15228 ? n15227 : 1'b0;
  // registerpackage:102
  assign n15231 = din[5];
  // registerpackage:102
  assign n15232 = bus_adr == adri;
  // registerpackage:102
  assign n15233 = n15232 ? n15231 : 1'b0;
  // registerpackage:102
  assign n15235 = din[6];
  // registerpackage:102
  assign n15236 = bus_adr == adri;
  // registerpackage:102
  assign n15237 = n15236 ? n15235 : 1'b0;
  // registerpackage:102
  assign n15239 = din[7];
  // registerpackage:102
  assign n15240 = bus_adr == adri;
  // registerpackage:102
  assign n15241 = n15240 ? n15239 : 1'b0;
  // registerpackage:58
  assign n15243 = {n15241, n15237, n15233, n15229, n15225, n15221, n15217, n15213};
  // registerpackage:77
  always @(posedge clk)
    n15244 <= n15204;
  initial
    n15244 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n15245 <= n15207;
  initial
    n15245 = 8'b00000000;
endmodule

module lynx_ereg_15_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n14068;
  wire n14069;
  wire n14070;
  wire n14071;
  wire n14072;
  wire n14073;
  wire n14074;
  wire n14075;
  wire n14076;
  wire n14077;
  wire n14080;
  wire [7:0] n14081;
  wire [7:0] n14082;
  wire n14084;
  wire [7:0] n14087;
  wire n14091;
  wire n14092;
  wire n14093;
  wire n14095;
  wire n14096;
  wire n14097;
  wire n14099;
  wire n14100;
  wire n14101;
  wire n14103;
  wire n14104;
  wire n14105;
  wire n14107;
  wire n14108;
  wire n14109;
  wire n14111;
  wire n14112;
  wire n14113;
  wire n14115;
  wire n14116;
  wire n14117;
  wire n14119;
  wire n14120;
  wire n14121;
  wire [7:0] n14123;
  reg n14124;
  reg [7:0] n14125;
  assign bus_dout = n14123; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n14124; //(module output)
  // registerpackage:67
  assign dout_buffer = n14125;
  // registerpackage:69
  assign adri = 9'b110111111;
  // registerpackage:87
  assign n14068 = bus_adr == adri;
  // registerpackage:87
  assign n14069 = bus_wren & n14068;
  // registerpackage:89
  assign n14070 = bus_din[0];
  // registerpackage:89
  assign n14071 = bus_din[1];
  // registerpackage:89
  assign n14072 = bus_din[2];
  // registerpackage:89
  assign n14073 = bus_din[3];
  // registerpackage:89
  assign n14074 = bus_din[4];
  // registerpackage:89
  assign n14075 = bus_din[5];
  // registerpackage:89
  assign n14076 = bus_din[6];
  // registerpackage:89
  assign n14077 = bus_din[7];
  // registerpackage:87
  assign n14080 = n14069 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n14081 = {n14077, n14076, n14075, n14074, n14073, n14072, n14071, n14070};
  // registerpackage:87
  assign n14082 = n14069 ? n14081 : dout_buffer;
  // registerpackage:81
  assign n14084 = bus_rst ? 1'b0 : n14080;
  // registerpackage:81
  assign n14087 = bus_rst ? 8'b00000000 : n14082;
  // registerpackage:102
  assign n14091 = din[0];
  // registerpackage:102
  assign n14092 = bus_adr == adri;
  // registerpackage:102
  assign n14093 = n14092 ? n14091 : 1'b0;
  // registerpackage:102
  assign n14095 = din[1];
  // registerpackage:102
  assign n14096 = bus_adr == adri;
  // registerpackage:102
  assign n14097 = n14096 ? n14095 : 1'b0;
  // registerpackage:102
  assign n14099 = din[2];
  // registerpackage:102
  assign n14100 = bus_adr == adri;
  // registerpackage:102
  assign n14101 = n14100 ? n14099 : 1'b0;
  // registerpackage:102
  assign n14103 = din[3];
  // registerpackage:102
  assign n14104 = bus_adr == adri;
  // registerpackage:102
  assign n14105 = n14104 ? n14103 : 1'b0;
  // registerpackage:102
  assign n14107 = din[4];
  // registerpackage:102
  assign n14108 = bus_adr == adri;
  // registerpackage:102
  assign n14109 = n14108 ? n14107 : 1'b0;
  // registerpackage:102
  assign n14111 = din[5];
  // registerpackage:102
  assign n14112 = bus_adr == adri;
  // registerpackage:102
  assign n14113 = n14112 ? n14111 : 1'b0;
  // registerpackage:102
  assign n14115 = din[6];
  // registerpackage:102
  assign n14116 = bus_adr == adri;
  // registerpackage:102
  assign n14117 = n14116 ? n14115 : 1'b0;
  // registerpackage:102
  assign n14119 = din[7];
  // registerpackage:102
  assign n14120 = bus_adr == adri;
  // registerpackage:102
  assign n14121 = n14120 ? n14119 : 1'b0;
  // registerpackage:58
  assign n14123 = {n14121, n14117, n14113, n14109, n14105, n14101, n14097, n14093};
  // registerpackage:77
  always @(posedge clk)
    n14124 <= n14084;
  initial
    n14124 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n14125 <= n14087;
  initial
    n14125 = 8'b00000000;
endmodule

module lynx_ereg_15_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n14016;
  wire n14017;
  wire n14018;
  wire n14019;
  wire n14020;
  wire n14021;
  wire n14024;
  wire [3:0] n14025;
  wire [3:0] n14026;
  wire n14028;
  wire [3:0] n14031;
  wire n14035;
  wire n14036;
  wire n14037;
  wire n14039;
  wire n14040;
  wire n14041;
  wire n14043;
  wire n14044;
  wire n14045;
  wire n14047;
  wire n14048;
  wire n14049;
  wire [7:0] n14055;
  reg n14056;
  reg [3:0] n14057;
  assign bus_dout = n14055; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n14056; //(module output)
  // registerpackage:67
  assign dout_buffer = n14057;
  // registerpackage:69
  assign adri = 9'b110101111;
  // registerpackage:87
  assign n14016 = bus_adr == adri;
  // registerpackage:87
  assign n14017 = bus_wren & n14016;
  // registerpackage:89
  assign n14018 = bus_din[0];
  // registerpackage:89
  assign n14019 = bus_din[1];
  // registerpackage:89
  assign n14020 = bus_din[2];
  // registerpackage:89
  assign n14021 = bus_din[3];
  // registerpackage:87
  assign n14024 = n14017 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n14025 = {n14021, n14020, n14019, n14018};
  // registerpackage:87
  assign n14026 = n14017 ? n14025 : dout_buffer;
  // registerpackage:81
  assign n14028 = bus_rst ? 1'b0 : n14024;
  // registerpackage:81
  assign n14031 = bus_rst ? 4'b0000 : n14026;
  // registerpackage:102
  assign n14035 = din[0];
  // registerpackage:102
  assign n14036 = bus_adr == adri;
  // registerpackage:102
  assign n14037 = n14036 ? n14035 : 1'b0;
  // registerpackage:102
  assign n14039 = din[1];
  // registerpackage:102
  assign n14040 = bus_adr == adri;
  // registerpackage:102
  assign n14041 = n14040 ? n14039 : 1'b0;
  // registerpackage:102
  assign n14043 = din[2];
  // registerpackage:102
  assign n14044 = bus_adr == adri;
  // registerpackage:102
  assign n14045 = n14044 ? n14043 : 1'b0;
  // registerpackage:102
  assign n14047 = din[3];
  // registerpackage:102
  assign n14048 = bus_adr == adri;
  // registerpackage:102
  assign n14049 = n14048 ? n14047 : 1'b0;
  // registerpackage:58
  assign n14055 = {1'b0, 1'b0, 1'b0, 1'b0, n14049, n14045, n14041, n14037};
  // registerpackage:77
  always @(posedge clk)
    n14056 <= n14028;
  initial
    n14056 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n14057 <= n14031;
  initial
    n14057 = 4'b0000;
endmodule

module lynx_ereg_14_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n13948;
  wire n13949;
  wire n13950;
  wire n13951;
  wire n13952;
  wire n13953;
  wire n13954;
  wire n13955;
  wire n13956;
  wire n13957;
  wire n13960;
  wire [7:0] n13961;
  wire [7:0] n13962;
  wire n13964;
  wire [7:0] n13967;
  wire n13971;
  wire n13972;
  wire n13973;
  wire n13975;
  wire n13976;
  wire n13977;
  wire n13979;
  wire n13980;
  wire n13981;
  wire n13983;
  wire n13984;
  wire n13985;
  wire n13987;
  wire n13988;
  wire n13989;
  wire n13991;
  wire n13992;
  wire n13993;
  wire n13995;
  wire n13996;
  wire n13997;
  wire n13999;
  wire n14000;
  wire n14001;
  wire [7:0] n14003;
  reg n14004;
  reg [7:0] n14005;
  assign bus_dout = n14003; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n14004; //(module output)
  // registerpackage:67
  assign dout_buffer = n14005;
  // registerpackage:69
  assign adri = 9'b110111110;
  // registerpackage:87
  assign n13948 = bus_adr == adri;
  // registerpackage:87
  assign n13949 = bus_wren & n13948;
  // registerpackage:89
  assign n13950 = bus_din[0];
  // registerpackage:89
  assign n13951 = bus_din[1];
  // registerpackage:89
  assign n13952 = bus_din[2];
  // registerpackage:89
  assign n13953 = bus_din[3];
  // registerpackage:89
  assign n13954 = bus_din[4];
  // registerpackage:89
  assign n13955 = bus_din[5];
  // registerpackage:89
  assign n13956 = bus_din[6];
  // registerpackage:89
  assign n13957 = bus_din[7];
  // registerpackage:87
  assign n13960 = n13949 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13961 = {n13957, n13956, n13955, n13954, n13953, n13952, n13951, n13950};
  // registerpackage:87
  assign n13962 = n13949 ? n13961 : dout_buffer;
  // registerpackage:81
  assign n13964 = bus_rst ? 1'b0 : n13960;
  // registerpackage:81
  assign n13967 = bus_rst ? 8'b00000000 : n13962;
  // registerpackage:102
  assign n13971 = din[0];
  // registerpackage:102
  assign n13972 = bus_adr == adri;
  // registerpackage:102
  assign n13973 = n13972 ? n13971 : 1'b0;
  // registerpackage:102
  assign n13975 = din[1];
  // registerpackage:102
  assign n13976 = bus_adr == adri;
  // registerpackage:102
  assign n13977 = n13976 ? n13975 : 1'b0;
  // registerpackage:102
  assign n13979 = din[2];
  // registerpackage:102
  assign n13980 = bus_adr == adri;
  // registerpackage:102
  assign n13981 = n13980 ? n13979 : 1'b0;
  // registerpackage:102
  assign n13983 = din[3];
  // registerpackage:102
  assign n13984 = bus_adr == adri;
  // registerpackage:102
  assign n13985 = n13984 ? n13983 : 1'b0;
  // registerpackage:102
  assign n13987 = din[4];
  // registerpackage:102
  assign n13988 = bus_adr == adri;
  // registerpackage:102
  assign n13989 = n13988 ? n13987 : 1'b0;
  // registerpackage:102
  assign n13991 = din[5];
  // registerpackage:102
  assign n13992 = bus_adr == adri;
  // registerpackage:102
  assign n13993 = n13992 ? n13991 : 1'b0;
  // registerpackage:102
  assign n13995 = din[6];
  // registerpackage:102
  assign n13996 = bus_adr == adri;
  // registerpackage:102
  assign n13997 = n13996 ? n13995 : 1'b0;
  // registerpackage:102
  assign n13999 = din[7];
  // registerpackage:102
  assign n14000 = bus_adr == adri;
  // registerpackage:102
  assign n14001 = n14000 ? n13999 : 1'b0;
  // registerpackage:58
  assign n14003 = {n14001, n13997, n13993, n13989, n13985, n13981, n13977, n13973};
  // registerpackage:77
  always @(posedge clk)
    n14004 <= n13964;
  initial
    n14004 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n14005 <= n13967;
  initial
    n14005 = 8'b00000000;
endmodule

module lynx_ereg_14_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n13896;
  wire n13897;
  wire n13898;
  wire n13899;
  wire n13900;
  wire n13901;
  wire n13904;
  wire [3:0] n13905;
  wire [3:0] n13906;
  wire n13908;
  wire [3:0] n13911;
  wire n13915;
  wire n13916;
  wire n13917;
  wire n13919;
  wire n13920;
  wire n13921;
  wire n13923;
  wire n13924;
  wire n13925;
  wire n13927;
  wire n13928;
  wire n13929;
  wire [7:0] n13935;
  reg n13936;
  reg [3:0] n13937;
  assign bus_dout = n13935; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13936; //(module output)
  // registerpackage:67
  assign dout_buffer = n13937;
  // registerpackage:69
  assign adri = 9'b110101110;
  // registerpackage:87
  assign n13896 = bus_adr == adri;
  // registerpackage:87
  assign n13897 = bus_wren & n13896;
  // registerpackage:89
  assign n13898 = bus_din[0];
  // registerpackage:89
  assign n13899 = bus_din[1];
  // registerpackage:89
  assign n13900 = bus_din[2];
  // registerpackage:89
  assign n13901 = bus_din[3];
  // registerpackage:87
  assign n13904 = n13897 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13905 = {n13901, n13900, n13899, n13898};
  // registerpackage:87
  assign n13906 = n13897 ? n13905 : dout_buffer;
  // registerpackage:81
  assign n13908 = bus_rst ? 1'b0 : n13904;
  // registerpackage:81
  assign n13911 = bus_rst ? 4'b0000 : n13906;
  // registerpackage:102
  assign n13915 = din[0];
  // registerpackage:102
  assign n13916 = bus_adr == adri;
  // registerpackage:102
  assign n13917 = n13916 ? n13915 : 1'b0;
  // registerpackage:102
  assign n13919 = din[1];
  // registerpackage:102
  assign n13920 = bus_adr == adri;
  // registerpackage:102
  assign n13921 = n13920 ? n13919 : 1'b0;
  // registerpackage:102
  assign n13923 = din[2];
  // registerpackage:102
  assign n13924 = bus_adr == adri;
  // registerpackage:102
  assign n13925 = n13924 ? n13923 : 1'b0;
  // registerpackage:102
  assign n13927 = din[3];
  // registerpackage:102
  assign n13928 = bus_adr == adri;
  // registerpackage:102
  assign n13929 = n13928 ? n13927 : 1'b0;
  // registerpackage:58
  assign n13935 = {1'b0, 1'b0, 1'b0, 1'b0, n13929, n13925, n13921, n13917};
  // registerpackage:77
  always @(posedge clk)
    n13936 <= n13908;
  initial
    n13936 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13937 <= n13911;
  initial
    n13937 = 4'b0000;
endmodule

module lynx_ereg_13_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n13828;
  wire n13829;
  wire n13830;
  wire n13831;
  wire n13832;
  wire n13833;
  wire n13834;
  wire n13835;
  wire n13836;
  wire n13837;
  wire n13840;
  wire [7:0] n13841;
  wire [7:0] n13842;
  wire n13844;
  wire [7:0] n13847;
  wire n13851;
  wire n13852;
  wire n13853;
  wire n13855;
  wire n13856;
  wire n13857;
  wire n13859;
  wire n13860;
  wire n13861;
  wire n13863;
  wire n13864;
  wire n13865;
  wire n13867;
  wire n13868;
  wire n13869;
  wire n13871;
  wire n13872;
  wire n13873;
  wire n13875;
  wire n13876;
  wire n13877;
  wire n13879;
  wire n13880;
  wire n13881;
  wire [7:0] n13883;
  reg n13884;
  reg [7:0] n13885;
  assign bus_dout = n13883; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13884; //(module output)
  // registerpackage:67
  assign dout_buffer = n13885;
  // registerpackage:69
  assign adri = 9'b110111101;
  // registerpackage:87
  assign n13828 = bus_adr == adri;
  // registerpackage:87
  assign n13829 = bus_wren & n13828;
  // registerpackage:89
  assign n13830 = bus_din[0];
  // registerpackage:89
  assign n13831 = bus_din[1];
  // registerpackage:89
  assign n13832 = bus_din[2];
  // registerpackage:89
  assign n13833 = bus_din[3];
  // registerpackage:89
  assign n13834 = bus_din[4];
  // registerpackage:89
  assign n13835 = bus_din[5];
  // registerpackage:89
  assign n13836 = bus_din[6];
  // registerpackage:89
  assign n13837 = bus_din[7];
  // registerpackage:87
  assign n13840 = n13829 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13841 = {n13837, n13836, n13835, n13834, n13833, n13832, n13831, n13830};
  // registerpackage:87
  assign n13842 = n13829 ? n13841 : dout_buffer;
  // registerpackage:81
  assign n13844 = bus_rst ? 1'b0 : n13840;
  // registerpackage:81
  assign n13847 = bus_rst ? 8'b00000000 : n13842;
  // registerpackage:102
  assign n13851 = din[0];
  // registerpackage:102
  assign n13852 = bus_adr == adri;
  // registerpackage:102
  assign n13853 = n13852 ? n13851 : 1'b0;
  // registerpackage:102
  assign n13855 = din[1];
  // registerpackage:102
  assign n13856 = bus_adr == adri;
  // registerpackage:102
  assign n13857 = n13856 ? n13855 : 1'b0;
  // registerpackage:102
  assign n13859 = din[2];
  // registerpackage:102
  assign n13860 = bus_adr == adri;
  // registerpackage:102
  assign n13861 = n13860 ? n13859 : 1'b0;
  // registerpackage:102
  assign n13863 = din[3];
  // registerpackage:102
  assign n13864 = bus_adr == adri;
  // registerpackage:102
  assign n13865 = n13864 ? n13863 : 1'b0;
  // registerpackage:102
  assign n13867 = din[4];
  // registerpackage:102
  assign n13868 = bus_adr == adri;
  // registerpackage:102
  assign n13869 = n13868 ? n13867 : 1'b0;
  // registerpackage:102
  assign n13871 = din[5];
  // registerpackage:102
  assign n13872 = bus_adr == adri;
  // registerpackage:102
  assign n13873 = n13872 ? n13871 : 1'b0;
  // registerpackage:102
  assign n13875 = din[6];
  // registerpackage:102
  assign n13876 = bus_adr == adri;
  // registerpackage:102
  assign n13877 = n13876 ? n13875 : 1'b0;
  // registerpackage:102
  assign n13879 = din[7];
  // registerpackage:102
  assign n13880 = bus_adr == adri;
  // registerpackage:102
  assign n13881 = n13880 ? n13879 : 1'b0;
  // registerpackage:58
  assign n13883 = {n13881, n13877, n13873, n13869, n13865, n13861, n13857, n13853};
  // registerpackage:77
  always @(posedge clk)
    n13884 <= n13844;
  initial
    n13884 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13885 <= n13847;
  initial
    n13885 = 8'b00000000;
endmodule

module lynx_ereg_13_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n13776;
  wire n13777;
  wire n13778;
  wire n13779;
  wire n13780;
  wire n13781;
  wire n13784;
  wire [3:0] n13785;
  wire [3:0] n13786;
  wire n13788;
  wire [3:0] n13791;
  wire n13795;
  wire n13796;
  wire n13797;
  wire n13799;
  wire n13800;
  wire n13801;
  wire n13803;
  wire n13804;
  wire n13805;
  wire n13807;
  wire n13808;
  wire n13809;
  wire [7:0] n13815;
  reg n13816;
  reg [3:0] n13817;
  assign bus_dout = n13815; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13816; //(module output)
  // registerpackage:67
  assign dout_buffer = n13817;
  // registerpackage:69
  assign adri = 9'b110101101;
  // registerpackage:87
  assign n13776 = bus_adr == adri;
  // registerpackage:87
  assign n13777 = bus_wren & n13776;
  // registerpackage:89
  assign n13778 = bus_din[0];
  // registerpackage:89
  assign n13779 = bus_din[1];
  // registerpackage:89
  assign n13780 = bus_din[2];
  // registerpackage:89
  assign n13781 = bus_din[3];
  // registerpackage:87
  assign n13784 = n13777 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13785 = {n13781, n13780, n13779, n13778};
  // registerpackage:87
  assign n13786 = n13777 ? n13785 : dout_buffer;
  // registerpackage:81
  assign n13788 = bus_rst ? 1'b0 : n13784;
  // registerpackage:81
  assign n13791 = bus_rst ? 4'b0000 : n13786;
  // registerpackage:102
  assign n13795 = din[0];
  // registerpackage:102
  assign n13796 = bus_adr == adri;
  // registerpackage:102
  assign n13797 = n13796 ? n13795 : 1'b0;
  // registerpackage:102
  assign n13799 = din[1];
  // registerpackage:102
  assign n13800 = bus_adr == adri;
  // registerpackage:102
  assign n13801 = n13800 ? n13799 : 1'b0;
  // registerpackage:102
  assign n13803 = din[2];
  // registerpackage:102
  assign n13804 = bus_adr == adri;
  // registerpackage:102
  assign n13805 = n13804 ? n13803 : 1'b0;
  // registerpackage:102
  assign n13807 = din[3];
  // registerpackage:102
  assign n13808 = bus_adr == adri;
  // registerpackage:102
  assign n13809 = n13808 ? n13807 : 1'b0;
  // registerpackage:58
  assign n13815 = {1'b0, 1'b0, 1'b0, 1'b0, n13809, n13805, n13801, n13797};
  // registerpackage:77
  always @(posedge clk)
    n13816 <= n13788;
  initial
    n13816 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13817 <= n13791;
  initial
    n13817 = 4'b0000;
endmodule

module lynx_ereg_12_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n13708;
  wire n13709;
  wire n13710;
  wire n13711;
  wire n13712;
  wire n13713;
  wire n13714;
  wire n13715;
  wire n13716;
  wire n13717;
  wire n13720;
  wire [7:0] n13721;
  wire [7:0] n13722;
  wire n13724;
  wire [7:0] n13727;
  wire n13731;
  wire n13732;
  wire n13733;
  wire n13735;
  wire n13736;
  wire n13737;
  wire n13739;
  wire n13740;
  wire n13741;
  wire n13743;
  wire n13744;
  wire n13745;
  wire n13747;
  wire n13748;
  wire n13749;
  wire n13751;
  wire n13752;
  wire n13753;
  wire n13755;
  wire n13756;
  wire n13757;
  wire n13759;
  wire n13760;
  wire n13761;
  wire [7:0] n13763;
  reg n13764;
  reg [7:0] n13765;
  assign bus_dout = n13763; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13764; //(module output)
  // registerpackage:67
  assign dout_buffer = n13765;
  // registerpackage:69
  assign adri = 9'b110111100;
  // registerpackage:87
  assign n13708 = bus_adr == adri;
  // registerpackage:87
  assign n13709 = bus_wren & n13708;
  // registerpackage:89
  assign n13710 = bus_din[0];
  // registerpackage:89
  assign n13711 = bus_din[1];
  // registerpackage:89
  assign n13712 = bus_din[2];
  // registerpackage:89
  assign n13713 = bus_din[3];
  // registerpackage:89
  assign n13714 = bus_din[4];
  // registerpackage:89
  assign n13715 = bus_din[5];
  // registerpackage:89
  assign n13716 = bus_din[6];
  // registerpackage:89
  assign n13717 = bus_din[7];
  // registerpackage:87
  assign n13720 = n13709 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13721 = {n13717, n13716, n13715, n13714, n13713, n13712, n13711, n13710};
  // registerpackage:87
  assign n13722 = n13709 ? n13721 : dout_buffer;
  // registerpackage:81
  assign n13724 = bus_rst ? 1'b0 : n13720;
  // registerpackage:81
  assign n13727 = bus_rst ? 8'b00000000 : n13722;
  // registerpackage:102
  assign n13731 = din[0];
  // registerpackage:102
  assign n13732 = bus_adr == adri;
  // registerpackage:102
  assign n13733 = n13732 ? n13731 : 1'b0;
  // registerpackage:102
  assign n13735 = din[1];
  // registerpackage:102
  assign n13736 = bus_adr == adri;
  // registerpackage:102
  assign n13737 = n13736 ? n13735 : 1'b0;
  // registerpackage:102
  assign n13739 = din[2];
  // registerpackage:102
  assign n13740 = bus_adr == adri;
  // registerpackage:102
  assign n13741 = n13740 ? n13739 : 1'b0;
  // registerpackage:102
  assign n13743 = din[3];
  // registerpackage:102
  assign n13744 = bus_adr == adri;
  // registerpackage:102
  assign n13745 = n13744 ? n13743 : 1'b0;
  // registerpackage:102
  assign n13747 = din[4];
  // registerpackage:102
  assign n13748 = bus_adr == adri;
  // registerpackage:102
  assign n13749 = n13748 ? n13747 : 1'b0;
  // registerpackage:102
  assign n13751 = din[5];
  // registerpackage:102
  assign n13752 = bus_adr == adri;
  // registerpackage:102
  assign n13753 = n13752 ? n13751 : 1'b0;
  // registerpackage:102
  assign n13755 = din[6];
  // registerpackage:102
  assign n13756 = bus_adr == adri;
  // registerpackage:102
  assign n13757 = n13756 ? n13755 : 1'b0;
  // registerpackage:102
  assign n13759 = din[7];
  // registerpackage:102
  assign n13760 = bus_adr == adri;
  // registerpackage:102
  assign n13761 = n13760 ? n13759 : 1'b0;
  // registerpackage:58
  assign n13763 = {n13761, n13757, n13753, n13749, n13745, n13741, n13737, n13733};
  // registerpackage:77
  always @(posedge clk)
    n13764 <= n13724;
  initial
    n13764 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13765 <= n13727;
  initial
    n13765 = 8'b00000000;
endmodule

module lynx_ereg_12_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n13656;
  wire n13657;
  wire n13658;
  wire n13659;
  wire n13660;
  wire n13661;
  wire n13664;
  wire [3:0] n13665;
  wire [3:0] n13666;
  wire n13668;
  wire [3:0] n13671;
  wire n13675;
  wire n13676;
  wire n13677;
  wire n13679;
  wire n13680;
  wire n13681;
  wire n13683;
  wire n13684;
  wire n13685;
  wire n13687;
  wire n13688;
  wire n13689;
  wire [7:0] n13695;
  reg n13696;
  reg [3:0] n13697;
  assign bus_dout = n13695; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13696; //(module output)
  // registerpackage:67
  assign dout_buffer = n13697;
  // registerpackage:69
  assign adri = 9'b110101100;
  // registerpackage:87
  assign n13656 = bus_adr == adri;
  // registerpackage:87
  assign n13657 = bus_wren & n13656;
  // registerpackage:89
  assign n13658 = bus_din[0];
  // registerpackage:89
  assign n13659 = bus_din[1];
  // registerpackage:89
  assign n13660 = bus_din[2];
  // registerpackage:89
  assign n13661 = bus_din[3];
  // registerpackage:87
  assign n13664 = n13657 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13665 = {n13661, n13660, n13659, n13658};
  // registerpackage:87
  assign n13666 = n13657 ? n13665 : dout_buffer;
  // registerpackage:81
  assign n13668 = bus_rst ? 1'b0 : n13664;
  // registerpackage:81
  assign n13671 = bus_rst ? 4'b0000 : n13666;
  // registerpackage:102
  assign n13675 = din[0];
  // registerpackage:102
  assign n13676 = bus_adr == adri;
  // registerpackage:102
  assign n13677 = n13676 ? n13675 : 1'b0;
  // registerpackage:102
  assign n13679 = din[1];
  // registerpackage:102
  assign n13680 = bus_adr == adri;
  // registerpackage:102
  assign n13681 = n13680 ? n13679 : 1'b0;
  // registerpackage:102
  assign n13683 = din[2];
  // registerpackage:102
  assign n13684 = bus_adr == adri;
  // registerpackage:102
  assign n13685 = n13684 ? n13683 : 1'b0;
  // registerpackage:102
  assign n13687 = din[3];
  // registerpackage:102
  assign n13688 = bus_adr == adri;
  // registerpackage:102
  assign n13689 = n13688 ? n13687 : 1'b0;
  // registerpackage:58
  assign n13695 = {1'b0, 1'b0, 1'b0, 1'b0, n13689, n13685, n13681, n13677};
  // registerpackage:77
  always @(posedge clk)
    n13696 <= n13668;
  initial
    n13696 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13697 <= n13671;
  initial
    n13697 = 4'b0000;
endmodule

module lynx_ereg_11_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n13588;
  wire n13589;
  wire n13590;
  wire n13591;
  wire n13592;
  wire n13593;
  wire n13594;
  wire n13595;
  wire n13596;
  wire n13597;
  wire n13600;
  wire [7:0] n13601;
  wire [7:0] n13602;
  wire n13604;
  wire [7:0] n13607;
  wire n13611;
  wire n13612;
  wire n13613;
  wire n13615;
  wire n13616;
  wire n13617;
  wire n13619;
  wire n13620;
  wire n13621;
  wire n13623;
  wire n13624;
  wire n13625;
  wire n13627;
  wire n13628;
  wire n13629;
  wire n13631;
  wire n13632;
  wire n13633;
  wire n13635;
  wire n13636;
  wire n13637;
  wire n13639;
  wire n13640;
  wire n13641;
  wire [7:0] n13643;
  reg n13644;
  reg [7:0] n13645;
  assign bus_dout = n13643; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13644; //(module output)
  // registerpackage:67
  assign dout_buffer = n13645;
  // registerpackage:69
  assign adri = 9'b110111011;
  // registerpackage:87
  assign n13588 = bus_adr == adri;
  // registerpackage:87
  assign n13589 = bus_wren & n13588;
  // registerpackage:89
  assign n13590 = bus_din[0];
  // registerpackage:89
  assign n13591 = bus_din[1];
  // registerpackage:89
  assign n13592 = bus_din[2];
  // registerpackage:89
  assign n13593 = bus_din[3];
  // registerpackage:89
  assign n13594 = bus_din[4];
  // registerpackage:89
  assign n13595 = bus_din[5];
  // registerpackage:89
  assign n13596 = bus_din[6];
  // registerpackage:89
  assign n13597 = bus_din[7];
  // registerpackage:87
  assign n13600 = n13589 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13601 = {n13597, n13596, n13595, n13594, n13593, n13592, n13591, n13590};
  // registerpackage:87
  assign n13602 = n13589 ? n13601 : dout_buffer;
  // registerpackage:81
  assign n13604 = bus_rst ? 1'b0 : n13600;
  // registerpackage:81
  assign n13607 = bus_rst ? 8'b00000000 : n13602;
  // registerpackage:102
  assign n13611 = din[0];
  // registerpackage:102
  assign n13612 = bus_adr == adri;
  // registerpackage:102
  assign n13613 = n13612 ? n13611 : 1'b0;
  // registerpackage:102
  assign n13615 = din[1];
  // registerpackage:102
  assign n13616 = bus_adr == adri;
  // registerpackage:102
  assign n13617 = n13616 ? n13615 : 1'b0;
  // registerpackage:102
  assign n13619 = din[2];
  // registerpackage:102
  assign n13620 = bus_adr == adri;
  // registerpackage:102
  assign n13621 = n13620 ? n13619 : 1'b0;
  // registerpackage:102
  assign n13623 = din[3];
  // registerpackage:102
  assign n13624 = bus_adr == adri;
  // registerpackage:102
  assign n13625 = n13624 ? n13623 : 1'b0;
  // registerpackage:102
  assign n13627 = din[4];
  // registerpackage:102
  assign n13628 = bus_adr == adri;
  // registerpackage:102
  assign n13629 = n13628 ? n13627 : 1'b0;
  // registerpackage:102
  assign n13631 = din[5];
  // registerpackage:102
  assign n13632 = bus_adr == adri;
  // registerpackage:102
  assign n13633 = n13632 ? n13631 : 1'b0;
  // registerpackage:102
  assign n13635 = din[6];
  // registerpackage:102
  assign n13636 = bus_adr == adri;
  // registerpackage:102
  assign n13637 = n13636 ? n13635 : 1'b0;
  // registerpackage:102
  assign n13639 = din[7];
  // registerpackage:102
  assign n13640 = bus_adr == adri;
  // registerpackage:102
  assign n13641 = n13640 ? n13639 : 1'b0;
  // registerpackage:58
  assign n13643 = {n13641, n13637, n13633, n13629, n13625, n13621, n13617, n13613};
  // registerpackage:77
  always @(posedge clk)
    n13644 <= n13604;
  initial
    n13644 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13645 <= n13607;
  initial
    n13645 = 8'b00000000;
endmodule

module lynx_ereg_11_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n13536;
  wire n13537;
  wire n13538;
  wire n13539;
  wire n13540;
  wire n13541;
  wire n13544;
  wire [3:0] n13545;
  wire [3:0] n13546;
  wire n13548;
  wire [3:0] n13551;
  wire n13555;
  wire n13556;
  wire n13557;
  wire n13559;
  wire n13560;
  wire n13561;
  wire n13563;
  wire n13564;
  wire n13565;
  wire n13567;
  wire n13568;
  wire n13569;
  wire [7:0] n13575;
  reg n13576;
  reg [3:0] n13577;
  assign bus_dout = n13575; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13576; //(module output)
  // registerpackage:67
  assign dout_buffer = n13577;
  // registerpackage:69
  assign adri = 9'b110101011;
  // registerpackage:87
  assign n13536 = bus_adr == adri;
  // registerpackage:87
  assign n13537 = bus_wren & n13536;
  // registerpackage:89
  assign n13538 = bus_din[0];
  // registerpackage:89
  assign n13539 = bus_din[1];
  // registerpackage:89
  assign n13540 = bus_din[2];
  // registerpackage:89
  assign n13541 = bus_din[3];
  // registerpackage:87
  assign n13544 = n13537 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13545 = {n13541, n13540, n13539, n13538};
  // registerpackage:87
  assign n13546 = n13537 ? n13545 : dout_buffer;
  // registerpackage:81
  assign n13548 = bus_rst ? 1'b0 : n13544;
  // registerpackage:81
  assign n13551 = bus_rst ? 4'b0000 : n13546;
  // registerpackage:102
  assign n13555 = din[0];
  // registerpackage:102
  assign n13556 = bus_adr == adri;
  // registerpackage:102
  assign n13557 = n13556 ? n13555 : 1'b0;
  // registerpackage:102
  assign n13559 = din[1];
  // registerpackage:102
  assign n13560 = bus_adr == adri;
  // registerpackage:102
  assign n13561 = n13560 ? n13559 : 1'b0;
  // registerpackage:102
  assign n13563 = din[2];
  // registerpackage:102
  assign n13564 = bus_adr == adri;
  // registerpackage:102
  assign n13565 = n13564 ? n13563 : 1'b0;
  // registerpackage:102
  assign n13567 = din[3];
  // registerpackage:102
  assign n13568 = bus_adr == adri;
  // registerpackage:102
  assign n13569 = n13568 ? n13567 : 1'b0;
  // registerpackage:58
  assign n13575 = {1'b0, 1'b0, 1'b0, 1'b0, n13569, n13565, n13561, n13557};
  // registerpackage:77
  always @(posedge clk)
    n13576 <= n13548;
  initial
    n13576 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13577 <= n13551;
  initial
    n13577 = 4'b0000;
endmodule

module lynx_ereg_10_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n13468;
  wire n13469;
  wire n13470;
  wire n13471;
  wire n13472;
  wire n13473;
  wire n13474;
  wire n13475;
  wire n13476;
  wire n13477;
  wire n13480;
  wire [7:0] n13481;
  wire [7:0] n13482;
  wire n13484;
  wire [7:0] n13487;
  wire n13491;
  wire n13492;
  wire n13493;
  wire n13495;
  wire n13496;
  wire n13497;
  wire n13499;
  wire n13500;
  wire n13501;
  wire n13503;
  wire n13504;
  wire n13505;
  wire n13507;
  wire n13508;
  wire n13509;
  wire n13511;
  wire n13512;
  wire n13513;
  wire n13515;
  wire n13516;
  wire n13517;
  wire n13519;
  wire n13520;
  wire n13521;
  wire [7:0] n13523;
  reg n13524;
  reg [7:0] n13525;
  assign bus_dout = n13523; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13524; //(module output)
  // registerpackage:67
  assign dout_buffer = n13525;
  // registerpackage:69
  assign adri = 9'b110111010;
  // registerpackage:87
  assign n13468 = bus_adr == adri;
  // registerpackage:87
  assign n13469 = bus_wren & n13468;
  // registerpackage:89
  assign n13470 = bus_din[0];
  // registerpackage:89
  assign n13471 = bus_din[1];
  // registerpackage:89
  assign n13472 = bus_din[2];
  // registerpackage:89
  assign n13473 = bus_din[3];
  // registerpackage:89
  assign n13474 = bus_din[4];
  // registerpackage:89
  assign n13475 = bus_din[5];
  // registerpackage:89
  assign n13476 = bus_din[6];
  // registerpackage:89
  assign n13477 = bus_din[7];
  // registerpackage:87
  assign n13480 = n13469 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13481 = {n13477, n13476, n13475, n13474, n13473, n13472, n13471, n13470};
  // registerpackage:87
  assign n13482 = n13469 ? n13481 : dout_buffer;
  // registerpackage:81
  assign n13484 = bus_rst ? 1'b0 : n13480;
  // registerpackage:81
  assign n13487 = bus_rst ? 8'b00000000 : n13482;
  // registerpackage:102
  assign n13491 = din[0];
  // registerpackage:102
  assign n13492 = bus_adr == adri;
  // registerpackage:102
  assign n13493 = n13492 ? n13491 : 1'b0;
  // registerpackage:102
  assign n13495 = din[1];
  // registerpackage:102
  assign n13496 = bus_adr == adri;
  // registerpackage:102
  assign n13497 = n13496 ? n13495 : 1'b0;
  // registerpackage:102
  assign n13499 = din[2];
  // registerpackage:102
  assign n13500 = bus_adr == adri;
  // registerpackage:102
  assign n13501 = n13500 ? n13499 : 1'b0;
  // registerpackage:102
  assign n13503 = din[3];
  // registerpackage:102
  assign n13504 = bus_adr == adri;
  // registerpackage:102
  assign n13505 = n13504 ? n13503 : 1'b0;
  // registerpackage:102
  assign n13507 = din[4];
  // registerpackage:102
  assign n13508 = bus_adr == adri;
  // registerpackage:102
  assign n13509 = n13508 ? n13507 : 1'b0;
  // registerpackage:102
  assign n13511 = din[5];
  // registerpackage:102
  assign n13512 = bus_adr == adri;
  // registerpackage:102
  assign n13513 = n13512 ? n13511 : 1'b0;
  // registerpackage:102
  assign n13515 = din[6];
  // registerpackage:102
  assign n13516 = bus_adr == adri;
  // registerpackage:102
  assign n13517 = n13516 ? n13515 : 1'b0;
  // registerpackage:102
  assign n13519 = din[7];
  // registerpackage:102
  assign n13520 = bus_adr == adri;
  // registerpackage:102
  assign n13521 = n13520 ? n13519 : 1'b0;
  // registerpackage:58
  assign n13523 = {n13521, n13517, n13513, n13509, n13505, n13501, n13497, n13493};
  // registerpackage:77
  always @(posedge clk)
    n13524 <= n13484;
  initial
    n13524 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13525 <= n13487;
  initial
    n13525 = 8'b00000000;
endmodule

module lynx_ereg_10_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n13416;
  wire n13417;
  wire n13418;
  wire n13419;
  wire n13420;
  wire n13421;
  wire n13424;
  wire [3:0] n13425;
  wire [3:0] n13426;
  wire n13428;
  wire [3:0] n13431;
  wire n13435;
  wire n13436;
  wire n13437;
  wire n13439;
  wire n13440;
  wire n13441;
  wire n13443;
  wire n13444;
  wire n13445;
  wire n13447;
  wire n13448;
  wire n13449;
  wire [7:0] n13455;
  reg n13456;
  reg [3:0] n13457;
  assign bus_dout = n13455; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13456; //(module output)
  // registerpackage:67
  assign dout_buffer = n13457;
  // registerpackage:69
  assign adri = 9'b110101010;
  // registerpackage:87
  assign n13416 = bus_adr == adri;
  // registerpackage:87
  assign n13417 = bus_wren & n13416;
  // registerpackage:89
  assign n13418 = bus_din[0];
  // registerpackage:89
  assign n13419 = bus_din[1];
  // registerpackage:89
  assign n13420 = bus_din[2];
  // registerpackage:89
  assign n13421 = bus_din[3];
  // registerpackage:87
  assign n13424 = n13417 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13425 = {n13421, n13420, n13419, n13418};
  // registerpackage:87
  assign n13426 = n13417 ? n13425 : dout_buffer;
  // registerpackage:81
  assign n13428 = bus_rst ? 1'b0 : n13424;
  // registerpackage:81
  assign n13431 = bus_rst ? 4'b0000 : n13426;
  // registerpackage:102
  assign n13435 = din[0];
  // registerpackage:102
  assign n13436 = bus_adr == adri;
  // registerpackage:102
  assign n13437 = n13436 ? n13435 : 1'b0;
  // registerpackage:102
  assign n13439 = din[1];
  // registerpackage:102
  assign n13440 = bus_adr == adri;
  // registerpackage:102
  assign n13441 = n13440 ? n13439 : 1'b0;
  // registerpackage:102
  assign n13443 = din[2];
  // registerpackage:102
  assign n13444 = bus_adr == adri;
  // registerpackage:102
  assign n13445 = n13444 ? n13443 : 1'b0;
  // registerpackage:102
  assign n13447 = din[3];
  // registerpackage:102
  assign n13448 = bus_adr == adri;
  // registerpackage:102
  assign n13449 = n13448 ? n13447 : 1'b0;
  // registerpackage:58
  assign n13455 = {1'b0, 1'b0, 1'b0, 1'b0, n13449, n13445, n13441, n13437};
  // registerpackage:77
  always @(posedge clk)
    n13456 <= n13428;
  initial
    n13456 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13457 <= n13431;
  initial
    n13457 = 4'b0000;
endmodule

module lynx_ereg_9_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n13348;
  wire n13349;
  wire n13350;
  wire n13351;
  wire n13352;
  wire n13353;
  wire n13354;
  wire n13355;
  wire n13356;
  wire n13357;
  wire n13360;
  wire [7:0] n13361;
  wire [7:0] n13362;
  wire n13364;
  wire [7:0] n13367;
  wire n13371;
  wire n13372;
  wire n13373;
  wire n13375;
  wire n13376;
  wire n13377;
  wire n13379;
  wire n13380;
  wire n13381;
  wire n13383;
  wire n13384;
  wire n13385;
  wire n13387;
  wire n13388;
  wire n13389;
  wire n13391;
  wire n13392;
  wire n13393;
  wire n13395;
  wire n13396;
  wire n13397;
  wire n13399;
  wire n13400;
  wire n13401;
  wire [7:0] n13403;
  reg n13404;
  reg [7:0] n13405;
  assign bus_dout = n13403; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13404; //(module output)
  // registerpackage:67
  assign dout_buffer = n13405;
  // registerpackage:69
  assign adri = 9'b110111001;
  // registerpackage:87
  assign n13348 = bus_adr == adri;
  // registerpackage:87
  assign n13349 = bus_wren & n13348;
  // registerpackage:89
  assign n13350 = bus_din[0];
  // registerpackage:89
  assign n13351 = bus_din[1];
  // registerpackage:89
  assign n13352 = bus_din[2];
  // registerpackage:89
  assign n13353 = bus_din[3];
  // registerpackage:89
  assign n13354 = bus_din[4];
  // registerpackage:89
  assign n13355 = bus_din[5];
  // registerpackage:89
  assign n13356 = bus_din[6];
  // registerpackage:89
  assign n13357 = bus_din[7];
  // registerpackage:87
  assign n13360 = n13349 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13361 = {n13357, n13356, n13355, n13354, n13353, n13352, n13351, n13350};
  // registerpackage:87
  assign n13362 = n13349 ? n13361 : dout_buffer;
  // registerpackage:81
  assign n13364 = bus_rst ? 1'b0 : n13360;
  // registerpackage:81
  assign n13367 = bus_rst ? 8'b00000000 : n13362;
  // registerpackage:102
  assign n13371 = din[0];
  // registerpackage:102
  assign n13372 = bus_adr == adri;
  // registerpackage:102
  assign n13373 = n13372 ? n13371 : 1'b0;
  // registerpackage:102
  assign n13375 = din[1];
  // registerpackage:102
  assign n13376 = bus_adr == adri;
  // registerpackage:102
  assign n13377 = n13376 ? n13375 : 1'b0;
  // registerpackage:102
  assign n13379 = din[2];
  // registerpackage:102
  assign n13380 = bus_adr == adri;
  // registerpackage:102
  assign n13381 = n13380 ? n13379 : 1'b0;
  // registerpackage:102
  assign n13383 = din[3];
  // registerpackage:102
  assign n13384 = bus_adr == adri;
  // registerpackage:102
  assign n13385 = n13384 ? n13383 : 1'b0;
  // registerpackage:102
  assign n13387 = din[4];
  // registerpackage:102
  assign n13388 = bus_adr == adri;
  // registerpackage:102
  assign n13389 = n13388 ? n13387 : 1'b0;
  // registerpackage:102
  assign n13391 = din[5];
  // registerpackage:102
  assign n13392 = bus_adr == adri;
  // registerpackage:102
  assign n13393 = n13392 ? n13391 : 1'b0;
  // registerpackage:102
  assign n13395 = din[6];
  // registerpackage:102
  assign n13396 = bus_adr == adri;
  // registerpackage:102
  assign n13397 = n13396 ? n13395 : 1'b0;
  // registerpackage:102
  assign n13399 = din[7];
  // registerpackage:102
  assign n13400 = bus_adr == adri;
  // registerpackage:102
  assign n13401 = n13400 ? n13399 : 1'b0;
  // registerpackage:58
  assign n13403 = {n13401, n13397, n13393, n13389, n13385, n13381, n13377, n13373};
  // registerpackage:77
  always @(posedge clk)
    n13404 <= n13364;
  initial
    n13404 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13405 <= n13367;
  initial
    n13405 = 8'b00000000;
endmodule

module lynx_ereg_9_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n13296;
  wire n13297;
  wire n13298;
  wire n13299;
  wire n13300;
  wire n13301;
  wire n13304;
  wire [3:0] n13305;
  wire [3:0] n13306;
  wire n13308;
  wire [3:0] n13311;
  wire n13315;
  wire n13316;
  wire n13317;
  wire n13319;
  wire n13320;
  wire n13321;
  wire n13323;
  wire n13324;
  wire n13325;
  wire n13327;
  wire n13328;
  wire n13329;
  wire [7:0] n13335;
  reg n13336;
  reg [3:0] n13337;
  assign bus_dout = n13335; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13336; //(module output)
  // registerpackage:67
  assign dout_buffer = n13337;
  // registerpackage:69
  assign adri = 9'b110101001;
  // registerpackage:87
  assign n13296 = bus_adr == adri;
  // registerpackage:87
  assign n13297 = bus_wren & n13296;
  // registerpackage:89
  assign n13298 = bus_din[0];
  // registerpackage:89
  assign n13299 = bus_din[1];
  // registerpackage:89
  assign n13300 = bus_din[2];
  // registerpackage:89
  assign n13301 = bus_din[3];
  // registerpackage:87
  assign n13304 = n13297 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13305 = {n13301, n13300, n13299, n13298};
  // registerpackage:87
  assign n13306 = n13297 ? n13305 : dout_buffer;
  // registerpackage:81
  assign n13308 = bus_rst ? 1'b0 : n13304;
  // registerpackage:81
  assign n13311 = bus_rst ? 4'b0000 : n13306;
  // registerpackage:102
  assign n13315 = din[0];
  // registerpackage:102
  assign n13316 = bus_adr == adri;
  // registerpackage:102
  assign n13317 = n13316 ? n13315 : 1'b0;
  // registerpackage:102
  assign n13319 = din[1];
  // registerpackage:102
  assign n13320 = bus_adr == adri;
  // registerpackage:102
  assign n13321 = n13320 ? n13319 : 1'b0;
  // registerpackage:102
  assign n13323 = din[2];
  // registerpackage:102
  assign n13324 = bus_adr == adri;
  // registerpackage:102
  assign n13325 = n13324 ? n13323 : 1'b0;
  // registerpackage:102
  assign n13327 = din[3];
  // registerpackage:102
  assign n13328 = bus_adr == adri;
  // registerpackage:102
  assign n13329 = n13328 ? n13327 : 1'b0;
  // registerpackage:58
  assign n13335 = {1'b0, 1'b0, 1'b0, 1'b0, n13329, n13325, n13321, n13317};
  // registerpackage:77
  always @(posedge clk)
    n13336 <= n13308;
  initial
    n13336 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13337 <= n13311;
  initial
    n13337 = 4'b0000;
endmodule

module lynx_ereg_8_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n13228;
  wire n13229;
  wire n13230;
  wire n13231;
  wire n13232;
  wire n13233;
  wire n13234;
  wire n13235;
  wire n13236;
  wire n13237;
  wire n13240;
  wire [7:0] n13241;
  wire [7:0] n13242;
  wire n13244;
  wire [7:0] n13247;
  wire n13251;
  wire n13252;
  wire n13253;
  wire n13255;
  wire n13256;
  wire n13257;
  wire n13259;
  wire n13260;
  wire n13261;
  wire n13263;
  wire n13264;
  wire n13265;
  wire n13267;
  wire n13268;
  wire n13269;
  wire n13271;
  wire n13272;
  wire n13273;
  wire n13275;
  wire n13276;
  wire n13277;
  wire n13279;
  wire n13280;
  wire n13281;
  wire [7:0] n13283;
  reg n13284;
  reg [7:0] n13285;
  assign bus_dout = n13283; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13284; //(module output)
  // registerpackage:67
  assign dout_buffer = n13285;
  // registerpackage:69
  assign adri = 9'b110111000;
  // registerpackage:87
  assign n13228 = bus_adr == adri;
  // registerpackage:87
  assign n13229 = bus_wren & n13228;
  // registerpackage:89
  assign n13230 = bus_din[0];
  // registerpackage:89
  assign n13231 = bus_din[1];
  // registerpackage:89
  assign n13232 = bus_din[2];
  // registerpackage:89
  assign n13233 = bus_din[3];
  // registerpackage:89
  assign n13234 = bus_din[4];
  // registerpackage:89
  assign n13235 = bus_din[5];
  // registerpackage:89
  assign n13236 = bus_din[6];
  // registerpackage:89
  assign n13237 = bus_din[7];
  // registerpackage:87
  assign n13240 = n13229 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13241 = {n13237, n13236, n13235, n13234, n13233, n13232, n13231, n13230};
  // registerpackage:87
  assign n13242 = n13229 ? n13241 : dout_buffer;
  // registerpackage:81
  assign n13244 = bus_rst ? 1'b0 : n13240;
  // registerpackage:81
  assign n13247 = bus_rst ? 8'b00000000 : n13242;
  // registerpackage:102
  assign n13251 = din[0];
  // registerpackage:102
  assign n13252 = bus_adr == adri;
  // registerpackage:102
  assign n13253 = n13252 ? n13251 : 1'b0;
  // registerpackage:102
  assign n13255 = din[1];
  // registerpackage:102
  assign n13256 = bus_adr == adri;
  // registerpackage:102
  assign n13257 = n13256 ? n13255 : 1'b0;
  // registerpackage:102
  assign n13259 = din[2];
  // registerpackage:102
  assign n13260 = bus_adr == adri;
  // registerpackage:102
  assign n13261 = n13260 ? n13259 : 1'b0;
  // registerpackage:102
  assign n13263 = din[3];
  // registerpackage:102
  assign n13264 = bus_adr == adri;
  // registerpackage:102
  assign n13265 = n13264 ? n13263 : 1'b0;
  // registerpackage:102
  assign n13267 = din[4];
  // registerpackage:102
  assign n13268 = bus_adr == adri;
  // registerpackage:102
  assign n13269 = n13268 ? n13267 : 1'b0;
  // registerpackage:102
  assign n13271 = din[5];
  // registerpackage:102
  assign n13272 = bus_adr == adri;
  // registerpackage:102
  assign n13273 = n13272 ? n13271 : 1'b0;
  // registerpackage:102
  assign n13275 = din[6];
  // registerpackage:102
  assign n13276 = bus_adr == adri;
  // registerpackage:102
  assign n13277 = n13276 ? n13275 : 1'b0;
  // registerpackage:102
  assign n13279 = din[7];
  // registerpackage:102
  assign n13280 = bus_adr == adri;
  // registerpackage:102
  assign n13281 = n13280 ? n13279 : 1'b0;
  // registerpackage:58
  assign n13283 = {n13281, n13277, n13273, n13269, n13265, n13261, n13257, n13253};
  // registerpackage:77
  always @(posedge clk)
    n13284 <= n13244;
  initial
    n13284 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13285 <= n13247;
  initial
    n13285 = 8'b00000000;
endmodule

module lynx_ereg_8_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n13176;
  wire n13177;
  wire n13178;
  wire n13179;
  wire n13180;
  wire n13181;
  wire n13184;
  wire [3:0] n13185;
  wire [3:0] n13186;
  wire n13188;
  wire [3:0] n13191;
  wire n13195;
  wire n13196;
  wire n13197;
  wire n13199;
  wire n13200;
  wire n13201;
  wire n13203;
  wire n13204;
  wire n13205;
  wire n13207;
  wire n13208;
  wire n13209;
  wire [7:0] n13215;
  reg n13216;
  reg [3:0] n13217;
  assign bus_dout = n13215; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13216; //(module output)
  // registerpackage:67
  assign dout_buffer = n13217;
  // registerpackage:69
  assign adri = 9'b110101000;
  // registerpackage:87
  assign n13176 = bus_adr == adri;
  // registerpackage:87
  assign n13177 = bus_wren & n13176;
  // registerpackage:89
  assign n13178 = bus_din[0];
  // registerpackage:89
  assign n13179 = bus_din[1];
  // registerpackage:89
  assign n13180 = bus_din[2];
  // registerpackage:89
  assign n13181 = bus_din[3];
  // registerpackage:87
  assign n13184 = n13177 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13185 = {n13181, n13180, n13179, n13178};
  // registerpackage:87
  assign n13186 = n13177 ? n13185 : dout_buffer;
  // registerpackage:81
  assign n13188 = bus_rst ? 1'b0 : n13184;
  // registerpackage:81
  assign n13191 = bus_rst ? 4'b0000 : n13186;
  // registerpackage:102
  assign n13195 = din[0];
  // registerpackage:102
  assign n13196 = bus_adr == adri;
  // registerpackage:102
  assign n13197 = n13196 ? n13195 : 1'b0;
  // registerpackage:102
  assign n13199 = din[1];
  // registerpackage:102
  assign n13200 = bus_adr == adri;
  // registerpackage:102
  assign n13201 = n13200 ? n13199 : 1'b0;
  // registerpackage:102
  assign n13203 = din[2];
  // registerpackage:102
  assign n13204 = bus_adr == adri;
  // registerpackage:102
  assign n13205 = n13204 ? n13203 : 1'b0;
  // registerpackage:102
  assign n13207 = din[3];
  // registerpackage:102
  assign n13208 = bus_adr == adri;
  // registerpackage:102
  assign n13209 = n13208 ? n13207 : 1'b0;
  // registerpackage:58
  assign n13215 = {1'b0, 1'b0, 1'b0, 1'b0, n13209, n13205, n13201, n13197};
  // registerpackage:77
  always @(posedge clk)
    n13216 <= n13188;
  initial
    n13216 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13217 <= n13191;
  initial
    n13217 = 4'b0000;
endmodule

module lynx_ereg_7_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n13108;
  wire n13109;
  wire n13110;
  wire n13111;
  wire n13112;
  wire n13113;
  wire n13114;
  wire n13115;
  wire n13116;
  wire n13117;
  wire n13120;
  wire [7:0] n13121;
  wire [7:0] n13122;
  wire n13124;
  wire [7:0] n13127;
  wire n13131;
  wire n13132;
  wire n13133;
  wire n13135;
  wire n13136;
  wire n13137;
  wire n13139;
  wire n13140;
  wire n13141;
  wire n13143;
  wire n13144;
  wire n13145;
  wire n13147;
  wire n13148;
  wire n13149;
  wire n13151;
  wire n13152;
  wire n13153;
  wire n13155;
  wire n13156;
  wire n13157;
  wire n13159;
  wire n13160;
  wire n13161;
  wire [7:0] n13163;
  reg n13164;
  reg [7:0] n13165;
  assign bus_dout = n13163; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13164; //(module output)
  // registerpackage:67
  assign dout_buffer = n13165;
  // registerpackage:69
  assign adri = 9'b110110111;
  // registerpackage:87
  assign n13108 = bus_adr == adri;
  // registerpackage:87
  assign n13109 = bus_wren & n13108;
  // registerpackage:89
  assign n13110 = bus_din[0];
  // registerpackage:89
  assign n13111 = bus_din[1];
  // registerpackage:89
  assign n13112 = bus_din[2];
  // registerpackage:89
  assign n13113 = bus_din[3];
  // registerpackage:89
  assign n13114 = bus_din[4];
  // registerpackage:89
  assign n13115 = bus_din[5];
  // registerpackage:89
  assign n13116 = bus_din[6];
  // registerpackage:89
  assign n13117 = bus_din[7];
  // registerpackage:87
  assign n13120 = n13109 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13121 = {n13117, n13116, n13115, n13114, n13113, n13112, n13111, n13110};
  // registerpackage:87
  assign n13122 = n13109 ? n13121 : dout_buffer;
  // registerpackage:81
  assign n13124 = bus_rst ? 1'b0 : n13120;
  // registerpackage:81
  assign n13127 = bus_rst ? 8'b00000000 : n13122;
  // registerpackage:102
  assign n13131 = din[0];
  // registerpackage:102
  assign n13132 = bus_adr == adri;
  // registerpackage:102
  assign n13133 = n13132 ? n13131 : 1'b0;
  // registerpackage:102
  assign n13135 = din[1];
  // registerpackage:102
  assign n13136 = bus_adr == adri;
  // registerpackage:102
  assign n13137 = n13136 ? n13135 : 1'b0;
  // registerpackage:102
  assign n13139 = din[2];
  // registerpackage:102
  assign n13140 = bus_adr == adri;
  // registerpackage:102
  assign n13141 = n13140 ? n13139 : 1'b0;
  // registerpackage:102
  assign n13143 = din[3];
  // registerpackage:102
  assign n13144 = bus_adr == adri;
  // registerpackage:102
  assign n13145 = n13144 ? n13143 : 1'b0;
  // registerpackage:102
  assign n13147 = din[4];
  // registerpackage:102
  assign n13148 = bus_adr == adri;
  // registerpackage:102
  assign n13149 = n13148 ? n13147 : 1'b0;
  // registerpackage:102
  assign n13151 = din[5];
  // registerpackage:102
  assign n13152 = bus_adr == adri;
  // registerpackage:102
  assign n13153 = n13152 ? n13151 : 1'b0;
  // registerpackage:102
  assign n13155 = din[6];
  // registerpackage:102
  assign n13156 = bus_adr == adri;
  // registerpackage:102
  assign n13157 = n13156 ? n13155 : 1'b0;
  // registerpackage:102
  assign n13159 = din[7];
  // registerpackage:102
  assign n13160 = bus_adr == adri;
  // registerpackage:102
  assign n13161 = n13160 ? n13159 : 1'b0;
  // registerpackage:58
  assign n13163 = {n13161, n13157, n13153, n13149, n13145, n13141, n13137, n13133};
  // registerpackage:77
  always @(posedge clk)
    n13164 <= n13124;
  initial
    n13164 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13165 <= n13127;
  initial
    n13165 = 8'b00000000;
endmodule

module lynx_ereg_7_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n13056;
  wire n13057;
  wire n13058;
  wire n13059;
  wire n13060;
  wire n13061;
  wire n13064;
  wire [3:0] n13065;
  wire [3:0] n13066;
  wire n13068;
  wire [3:0] n13071;
  wire n13075;
  wire n13076;
  wire n13077;
  wire n13079;
  wire n13080;
  wire n13081;
  wire n13083;
  wire n13084;
  wire n13085;
  wire n13087;
  wire n13088;
  wire n13089;
  wire [7:0] n13095;
  reg n13096;
  reg [3:0] n13097;
  assign bus_dout = n13095; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13096; //(module output)
  // registerpackage:67
  assign dout_buffer = n13097;
  // registerpackage:69
  assign adri = 9'b110100111;
  // registerpackage:87
  assign n13056 = bus_adr == adri;
  // registerpackage:87
  assign n13057 = bus_wren & n13056;
  // registerpackage:89
  assign n13058 = bus_din[0];
  // registerpackage:89
  assign n13059 = bus_din[1];
  // registerpackage:89
  assign n13060 = bus_din[2];
  // registerpackage:89
  assign n13061 = bus_din[3];
  // registerpackage:87
  assign n13064 = n13057 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13065 = {n13061, n13060, n13059, n13058};
  // registerpackage:87
  assign n13066 = n13057 ? n13065 : dout_buffer;
  // registerpackage:81
  assign n13068 = bus_rst ? 1'b0 : n13064;
  // registerpackage:81
  assign n13071 = bus_rst ? 4'b0000 : n13066;
  // registerpackage:102
  assign n13075 = din[0];
  // registerpackage:102
  assign n13076 = bus_adr == adri;
  // registerpackage:102
  assign n13077 = n13076 ? n13075 : 1'b0;
  // registerpackage:102
  assign n13079 = din[1];
  // registerpackage:102
  assign n13080 = bus_adr == adri;
  // registerpackage:102
  assign n13081 = n13080 ? n13079 : 1'b0;
  // registerpackage:102
  assign n13083 = din[2];
  // registerpackage:102
  assign n13084 = bus_adr == adri;
  // registerpackage:102
  assign n13085 = n13084 ? n13083 : 1'b0;
  // registerpackage:102
  assign n13087 = din[3];
  // registerpackage:102
  assign n13088 = bus_adr == adri;
  // registerpackage:102
  assign n13089 = n13088 ? n13087 : 1'b0;
  // registerpackage:58
  assign n13095 = {1'b0, 1'b0, 1'b0, 1'b0, n13089, n13085, n13081, n13077};
  // registerpackage:77
  always @(posedge clk)
    n13096 <= n13068;
  initial
    n13096 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13097 <= n13071;
  initial
    n13097 = 4'b0000;
endmodule

module lynx_ereg_6_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n12988;
  wire n12989;
  wire n12990;
  wire n12991;
  wire n12992;
  wire n12993;
  wire n12994;
  wire n12995;
  wire n12996;
  wire n12997;
  wire n13000;
  wire [7:0] n13001;
  wire [7:0] n13002;
  wire n13004;
  wire [7:0] n13007;
  wire n13011;
  wire n13012;
  wire n13013;
  wire n13015;
  wire n13016;
  wire n13017;
  wire n13019;
  wire n13020;
  wire n13021;
  wire n13023;
  wire n13024;
  wire n13025;
  wire n13027;
  wire n13028;
  wire n13029;
  wire n13031;
  wire n13032;
  wire n13033;
  wire n13035;
  wire n13036;
  wire n13037;
  wire n13039;
  wire n13040;
  wire n13041;
  wire [7:0] n13043;
  reg n13044;
  reg [7:0] n13045;
  assign bus_dout = n13043; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n13044; //(module output)
  // registerpackage:67
  assign dout_buffer = n13045;
  // registerpackage:69
  assign adri = 9'b110110110;
  // registerpackage:87
  assign n12988 = bus_adr == adri;
  // registerpackage:87
  assign n12989 = bus_wren & n12988;
  // registerpackage:89
  assign n12990 = bus_din[0];
  // registerpackage:89
  assign n12991 = bus_din[1];
  // registerpackage:89
  assign n12992 = bus_din[2];
  // registerpackage:89
  assign n12993 = bus_din[3];
  // registerpackage:89
  assign n12994 = bus_din[4];
  // registerpackage:89
  assign n12995 = bus_din[5];
  // registerpackage:89
  assign n12996 = bus_din[6];
  // registerpackage:89
  assign n12997 = bus_din[7];
  // registerpackage:87
  assign n13000 = n12989 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n13001 = {n12997, n12996, n12995, n12994, n12993, n12992, n12991, n12990};
  // registerpackage:87
  assign n13002 = n12989 ? n13001 : dout_buffer;
  // registerpackage:81
  assign n13004 = bus_rst ? 1'b0 : n13000;
  // registerpackage:81
  assign n13007 = bus_rst ? 8'b00000000 : n13002;
  // registerpackage:102
  assign n13011 = din[0];
  // registerpackage:102
  assign n13012 = bus_adr == adri;
  // registerpackage:102
  assign n13013 = n13012 ? n13011 : 1'b0;
  // registerpackage:102
  assign n13015 = din[1];
  // registerpackage:102
  assign n13016 = bus_adr == adri;
  // registerpackage:102
  assign n13017 = n13016 ? n13015 : 1'b0;
  // registerpackage:102
  assign n13019 = din[2];
  // registerpackage:102
  assign n13020 = bus_adr == adri;
  // registerpackage:102
  assign n13021 = n13020 ? n13019 : 1'b0;
  // registerpackage:102
  assign n13023 = din[3];
  // registerpackage:102
  assign n13024 = bus_adr == adri;
  // registerpackage:102
  assign n13025 = n13024 ? n13023 : 1'b0;
  // registerpackage:102
  assign n13027 = din[4];
  // registerpackage:102
  assign n13028 = bus_adr == adri;
  // registerpackage:102
  assign n13029 = n13028 ? n13027 : 1'b0;
  // registerpackage:102
  assign n13031 = din[5];
  // registerpackage:102
  assign n13032 = bus_adr == adri;
  // registerpackage:102
  assign n13033 = n13032 ? n13031 : 1'b0;
  // registerpackage:102
  assign n13035 = din[6];
  // registerpackage:102
  assign n13036 = bus_adr == adri;
  // registerpackage:102
  assign n13037 = n13036 ? n13035 : 1'b0;
  // registerpackage:102
  assign n13039 = din[7];
  // registerpackage:102
  assign n13040 = bus_adr == adri;
  // registerpackage:102
  assign n13041 = n13040 ? n13039 : 1'b0;
  // registerpackage:58
  assign n13043 = {n13041, n13037, n13033, n13029, n13025, n13021, n13017, n13013};
  // registerpackage:77
  always @(posedge clk)
    n13044 <= n13004;
  initial
    n13044 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n13045 <= n13007;
  initial
    n13045 = 8'b00000000;
endmodule

module lynx_ereg_6_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n12936;
  wire n12937;
  wire n12938;
  wire n12939;
  wire n12940;
  wire n12941;
  wire n12944;
  wire [3:0] n12945;
  wire [3:0] n12946;
  wire n12948;
  wire [3:0] n12951;
  wire n12955;
  wire n12956;
  wire n12957;
  wire n12959;
  wire n12960;
  wire n12961;
  wire n12963;
  wire n12964;
  wire n12965;
  wire n12967;
  wire n12968;
  wire n12969;
  wire [7:0] n12975;
  reg n12976;
  reg [3:0] n12977;
  assign bus_dout = n12975; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12976; //(module output)
  // registerpackage:67
  assign dout_buffer = n12977;
  // registerpackage:69
  assign adri = 9'b110100110;
  // registerpackage:87
  assign n12936 = bus_adr == adri;
  // registerpackage:87
  assign n12937 = bus_wren & n12936;
  // registerpackage:89
  assign n12938 = bus_din[0];
  // registerpackage:89
  assign n12939 = bus_din[1];
  // registerpackage:89
  assign n12940 = bus_din[2];
  // registerpackage:89
  assign n12941 = bus_din[3];
  // registerpackage:87
  assign n12944 = n12937 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12945 = {n12941, n12940, n12939, n12938};
  // registerpackage:87
  assign n12946 = n12937 ? n12945 : dout_buffer;
  // registerpackage:81
  assign n12948 = bus_rst ? 1'b0 : n12944;
  // registerpackage:81
  assign n12951 = bus_rst ? 4'b0000 : n12946;
  // registerpackage:102
  assign n12955 = din[0];
  // registerpackage:102
  assign n12956 = bus_adr == adri;
  // registerpackage:102
  assign n12957 = n12956 ? n12955 : 1'b0;
  // registerpackage:102
  assign n12959 = din[1];
  // registerpackage:102
  assign n12960 = bus_adr == adri;
  // registerpackage:102
  assign n12961 = n12960 ? n12959 : 1'b0;
  // registerpackage:102
  assign n12963 = din[2];
  // registerpackage:102
  assign n12964 = bus_adr == adri;
  // registerpackage:102
  assign n12965 = n12964 ? n12963 : 1'b0;
  // registerpackage:102
  assign n12967 = din[3];
  // registerpackage:102
  assign n12968 = bus_adr == adri;
  // registerpackage:102
  assign n12969 = n12968 ? n12967 : 1'b0;
  // registerpackage:58
  assign n12975 = {1'b0, 1'b0, 1'b0, 1'b0, n12969, n12965, n12961, n12957};
  // registerpackage:77
  always @(posedge clk)
    n12976 <= n12948;
  initial
    n12976 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12977 <= n12951;
  initial
    n12977 = 4'b0000;
endmodule

module lynx_ereg_5_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n12868;
  wire n12869;
  wire n12870;
  wire n12871;
  wire n12872;
  wire n12873;
  wire n12874;
  wire n12875;
  wire n12876;
  wire n12877;
  wire n12880;
  wire [7:0] n12881;
  wire [7:0] n12882;
  wire n12884;
  wire [7:0] n12887;
  wire n12891;
  wire n12892;
  wire n12893;
  wire n12895;
  wire n12896;
  wire n12897;
  wire n12899;
  wire n12900;
  wire n12901;
  wire n12903;
  wire n12904;
  wire n12905;
  wire n12907;
  wire n12908;
  wire n12909;
  wire n12911;
  wire n12912;
  wire n12913;
  wire n12915;
  wire n12916;
  wire n12917;
  wire n12919;
  wire n12920;
  wire n12921;
  wire [7:0] n12923;
  reg n12924;
  reg [7:0] n12925;
  assign bus_dout = n12923; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12924; //(module output)
  // registerpackage:67
  assign dout_buffer = n12925;
  // registerpackage:69
  assign adri = 9'b110110101;
  // registerpackage:87
  assign n12868 = bus_adr == adri;
  // registerpackage:87
  assign n12869 = bus_wren & n12868;
  // registerpackage:89
  assign n12870 = bus_din[0];
  // registerpackage:89
  assign n12871 = bus_din[1];
  // registerpackage:89
  assign n12872 = bus_din[2];
  // registerpackage:89
  assign n12873 = bus_din[3];
  // registerpackage:89
  assign n12874 = bus_din[4];
  // registerpackage:89
  assign n12875 = bus_din[5];
  // registerpackage:89
  assign n12876 = bus_din[6];
  // registerpackage:89
  assign n12877 = bus_din[7];
  // registerpackage:87
  assign n12880 = n12869 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12881 = {n12877, n12876, n12875, n12874, n12873, n12872, n12871, n12870};
  // registerpackage:87
  assign n12882 = n12869 ? n12881 : dout_buffer;
  // registerpackage:81
  assign n12884 = bus_rst ? 1'b0 : n12880;
  // registerpackage:81
  assign n12887 = bus_rst ? 8'b00000000 : n12882;
  // registerpackage:102
  assign n12891 = din[0];
  // registerpackage:102
  assign n12892 = bus_adr == adri;
  // registerpackage:102
  assign n12893 = n12892 ? n12891 : 1'b0;
  // registerpackage:102
  assign n12895 = din[1];
  // registerpackage:102
  assign n12896 = bus_adr == adri;
  // registerpackage:102
  assign n12897 = n12896 ? n12895 : 1'b0;
  // registerpackage:102
  assign n12899 = din[2];
  // registerpackage:102
  assign n12900 = bus_adr == adri;
  // registerpackage:102
  assign n12901 = n12900 ? n12899 : 1'b0;
  // registerpackage:102
  assign n12903 = din[3];
  // registerpackage:102
  assign n12904 = bus_adr == adri;
  // registerpackage:102
  assign n12905 = n12904 ? n12903 : 1'b0;
  // registerpackage:102
  assign n12907 = din[4];
  // registerpackage:102
  assign n12908 = bus_adr == adri;
  // registerpackage:102
  assign n12909 = n12908 ? n12907 : 1'b0;
  // registerpackage:102
  assign n12911 = din[5];
  // registerpackage:102
  assign n12912 = bus_adr == adri;
  // registerpackage:102
  assign n12913 = n12912 ? n12911 : 1'b0;
  // registerpackage:102
  assign n12915 = din[6];
  // registerpackage:102
  assign n12916 = bus_adr == adri;
  // registerpackage:102
  assign n12917 = n12916 ? n12915 : 1'b0;
  // registerpackage:102
  assign n12919 = din[7];
  // registerpackage:102
  assign n12920 = bus_adr == adri;
  // registerpackage:102
  assign n12921 = n12920 ? n12919 : 1'b0;
  // registerpackage:58
  assign n12923 = {n12921, n12917, n12913, n12909, n12905, n12901, n12897, n12893};
  // registerpackage:77
  always @(posedge clk)
    n12924 <= n12884;
  initial
    n12924 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12925 <= n12887;
  initial
    n12925 = 8'b00000000;
endmodule

module lynx_ereg_5_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n12816;
  wire n12817;
  wire n12818;
  wire n12819;
  wire n12820;
  wire n12821;
  wire n12824;
  wire [3:0] n12825;
  wire [3:0] n12826;
  wire n12828;
  wire [3:0] n12831;
  wire n12835;
  wire n12836;
  wire n12837;
  wire n12839;
  wire n12840;
  wire n12841;
  wire n12843;
  wire n12844;
  wire n12845;
  wire n12847;
  wire n12848;
  wire n12849;
  wire [7:0] n12855;
  reg n12856;
  reg [3:0] n12857;
  assign bus_dout = n12855; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12856; //(module output)
  // registerpackage:67
  assign dout_buffer = n12857;
  // registerpackage:69
  assign adri = 9'b110100101;
  // registerpackage:87
  assign n12816 = bus_adr == adri;
  // registerpackage:87
  assign n12817 = bus_wren & n12816;
  // registerpackage:89
  assign n12818 = bus_din[0];
  // registerpackage:89
  assign n12819 = bus_din[1];
  // registerpackage:89
  assign n12820 = bus_din[2];
  // registerpackage:89
  assign n12821 = bus_din[3];
  // registerpackage:87
  assign n12824 = n12817 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12825 = {n12821, n12820, n12819, n12818};
  // registerpackage:87
  assign n12826 = n12817 ? n12825 : dout_buffer;
  // registerpackage:81
  assign n12828 = bus_rst ? 1'b0 : n12824;
  // registerpackage:81
  assign n12831 = bus_rst ? 4'b0000 : n12826;
  // registerpackage:102
  assign n12835 = din[0];
  // registerpackage:102
  assign n12836 = bus_adr == adri;
  // registerpackage:102
  assign n12837 = n12836 ? n12835 : 1'b0;
  // registerpackage:102
  assign n12839 = din[1];
  // registerpackage:102
  assign n12840 = bus_adr == adri;
  // registerpackage:102
  assign n12841 = n12840 ? n12839 : 1'b0;
  // registerpackage:102
  assign n12843 = din[2];
  // registerpackage:102
  assign n12844 = bus_adr == adri;
  // registerpackage:102
  assign n12845 = n12844 ? n12843 : 1'b0;
  // registerpackage:102
  assign n12847 = din[3];
  // registerpackage:102
  assign n12848 = bus_adr == adri;
  // registerpackage:102
  assign n12849 = n12848 ? n12847 : 1'b0;
  // registerpackage:58
  assign n12855 = {1'b0, 1'b0, 1'b0, 1'b0, n12849, n12845, n12841, n12837};
  // registerpackage:77
  always @(posedge clk)
    n12856 <= n12828;
  initial
    n12856 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12857 <= n12831;
  initial
    n12857 = 4'b0000;
endmodule

module lynx_ereg_4_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n12748;
  wire n12749;
  wire n12750;
  wire n12751;
  wire n12752;
  wire n12753;
  wire n12754;
  wire n12755;
  wire n12756;
  wire n12757;
  wire n12760;
  wire [7:0] n12761;
  wire [7:0] n12762;
  wire n12764;
  wire [7:0] n12767;
  wire n12771;
  wire n12772;
  wire n12773;
  wire n12775;
  wire n12776;
  wire n12777;
  wire n12779;
  wire n12780;
  wire n12781;
  wire n12783;
  wire n12784;
  wire n12785;
  wire n12787;
  wire n12788;
  wire n12789;
  wire n12791;
  wire n12792;
  wire n12793;
  wire n12795;
  wire n12796;
  wire n12797;
  wire n12799;
  wire n12800;
  wire n12801;
  wire [7:0] n12803;
  reg n12804;
  reg [7:0] n12805;
  assign bus_dout = n12803; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12804; //(module output)
  // registerpackage:67
  assign dout_buffer = n12805;
  // registerpackage:69
  assign adri = 9'b110110100;
  // registerpackage:87
  assign n12748 = bus_adr == adri;
  // registerpackage:87
  assign n12749 = bus_wren & n12748;
  // registerpackage:89
  assign n12750 = bus_din[0];
  // registerpackage:89
  assign n12751 = bus_din[1];
  // registerpackage:89
  assign n12752 = bus_din[2];
  // registerpackage:89
  assign n12753 = bus_din[3];
  // registerpackage:89
  assign n12754 = bus_din[4];
  // registerpackage:89
  assign n12755 = bus_din[5];
  // registerpackage:89
  assign n12756 = bus_din[6];
  // registerpackage:89
  assign n12757 = bus_din[7];
  // registerpackage:87
  assign n12760 = n12749 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12761 = {n12757, n12756, n12755, n12754, n12753, n12752, n12751, n12750};
  // registerpackage:87
  assign n12762 = n12749 ? n12761 : dout_buffer;
  // registerpackage:81
  assign n12764 = bus_rst ? 1'b0 : n12760;
  // registerpackage:81
  assign n12767 = bus_rst ? 8'b00000000 : n12762;
  // registerpackage:102
  assign n12771 = din[0];
  // registerpackage:102
  assign n12772 = bus_adr == adri;
  // registerpackage:102
  assign n12773 = n12772 ? n12771 : 1'b0;
  // registerpackage:102
  assign n12775 = din[1];
  // registerpackage:102
  assign n12776 = bus_adr == adri;
  // registerpackage:102
  assign n12777 = n12776 ? n12775 : 1'b0;
  // registerpackage:102
  assign n12779 = din[2];
  // registerpackage:102
  assign n12780 = bus_adr == adri;
  // registerpackage:102
  assign n12781 = n12780 ? n12779 : 1'b0;
  // registerpackage:102
  assign n12783 = din[3];
  // registerpackage:102
  assign n12784 = bus_adr == adri;
  // registerpackage:102
  assign n12785 = n12784 ? n12783 : 1'b0;
  // registerpackage:102
  assign n12787 = din[4];
  // registerpackage:102
  assign n12788 = bus_adr == adri;
  // registerpackage:102
  assign n12789 = n12788 ? n12787 : 1'b0;
  // registerpackage:102
  assign n12791 = din[5];
  // registerpackage:102
  assign n12792 = bus_adr == adri;
  // registerpackage:102
  assign n12793 = n12792 ? n12791 : 1'b0;
  // registerpackage:102
  assign n12795 = din[6];
  // registerpackage:102
  assign n12796 = bus_adr == adri;
  // registerpackage:102
  assign n12797 = n12796 ? n12795 : 1'b0;
  // registerpackage:102
  assign n12799 = din[7];
  // registerpackage:102
  assign n12800 = bus_adr == adri;
  // registerpackage:102
  assign n12801 = n12800 ? n12799 : 1'b0;
  // registerpackage:58
  assign n12803 = {n12801, n12797, n12793, n12789, n12785, n12781, n12777, n12773};
  // registerpackage:77
  always @(posedge clk)
    n12804 <= n12764;
  initial
    n12804 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12805 <= n12767;
  initial
    n12805 = 8'b00000000;
endmodule

module lynx_ereg_4_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n12696;
  wire n12697;
  wire n12698;
  wire n12699;
  wire n12700;
  wire n12701;
  wire n12704;
  wire [3:0] n12705;
  wire [3:0] n12706;
  wire n12708;
  wire [3:0] n12711;
  wire n12715;
  wire n12716;
  wire n12717;
  wire n12719;
  wire n12720;
  wire n12721;
  wire n12723;
  wire n12724;
  wire n12725;
  wire n12727;
  wire n12728;
  wire n12729;
  wire [7:0] n12735;
  reg n12736;
  reg [3:0] n12737;
  assign bus_dout = n12735; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12736; //(module output)
  // registerpackage:67
  assign dout_buffer = n12737;
  // registerpackage:69
  assign adri = 9'b110100100;
  // registerpackage:87
  assign n12696 = bus_adr == adri;
  // registerpackage:87
  assign n12697 = bus_wren & n12696;
  // registerpackage:89
  assign n12698 = bus_din[0];
  // registerpackage:89
  assign n12699 = bus_din[1];
  // registerpackage:89
  assign n12700 = bus_din[2];
  // registerpackage:89
  assign n12701 = bus_din[3];
  // registerpackage:87
  assign n12704 = n12697 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12705 = {n12701, n12700, n12699, n12698};
  // registerpackage:87
  assign n12706 = n12697 ? n12705 : dout_buffer;
  // registerpackage:81
  assign n12708 = bus_rst ? 1'b0 : n12704;
  // registerpackage:81
  assign n12711 = bus_rst ? 4'b0000 : n12706;
  // registerpackage:102
  assign n12715 = din[0];
  // registerpackage:102
  assign n12716 = bus_adr == adri;
  // registerpackage:102
  assign n12717 = n12716 ? n12715 : 1'b0;
  // registerpackage:102
  assign n12719 = din[1];
  // registerpackage:102
  assign n12720 = bus_adr == adri;
  // registerpackage:102
  assign n12721 = n12720 ? n12719 : 1'b0;
  // registerpackage:102
  assign n12723 = din[2];
  // registerpackage:102
  assign n12724 = bus_adr == adri;
  // registerpackage:102
  assign n12725 = n12724 ? n12723 : 1'b0;
  // registerpackage:102
  assign n12727 = din[3];
  // registerpackage:102
  assign n12728 = bus_adr == adri;
  // registerpackage:102
  assign n12729 = n12728 ? n12727 : 1'b0;
  // registerpackage:58
  assign n12735 = {1'b0, 1'b0, 1'b0, 1'b0, n12729, n12725, n12721, n12717};
  // registerpackage:77
  always @(posedge clk)
    n12736 <= n12708;
  initial
    n12736 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12737 <= n12711;
  initial
    n12737 = 4'b0000;
endmodule

module lynx_ereg_3_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n12628;
  wire n12629;
  wire n12630;
  wire n12631;
  wire n12632;
  wire n12633;
  wire n12634;
  wire n12635;
  wire n12636;
  wire n12637;
  wire n12640;
  wire [7:0] n12641;
  wire [7:0] n12642;
  wire n12644;
  wire [7:0] n12647;
  wire n12651;
  wire n12652;
  wire n12653;
  wire n12655;
  wire n12656;
  wire n12657;
  wire n12659;
  wire n12660;
  wire n12661;
  wire n12663;
  wire n12664;
  wire n12665;
  wire n12667;
  wire n12668;
  wire n12669;
  wire n12671;
  wire n12672;
  wire n12673;
  wire n12675;
  wire n12676;
  wire n12677;
  wire n12679;
  wire n12680;
  wire n12681;
  wire [7:0] n12683;
  reg n12684;
  reg [7:0] n12685;
  assign bus_dout = n12683; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12684; //(module output)
  // registerpackage:67
  assign dout_buffer = n12685;
  // registerpackage:69
  assign adri = 9'b110110011;
  // registerpackage:87
  assign n12628 = bus_adr == adri;
  // registerpackage:87
  assign n12629 = bus_wren & n12628;
  // registerpackage:89
  assign n12630 = bus_din[0];
  // registerpackage:89
  assign n12631 = bus_din[1];
  // registerpackage:89
  assign n12632 = bus_din[2];
  // registerpackage:89
  assign n12633 = bus_din[3];
  // registerpackage:89
  assign n12634 = bus_din[4];
  // registerpackage:89
  assign n12635 = bus_din[5];
  // registerpackage:89
  assign n12636 = bus_din[6];
  // registerpackage:89
  assign n12637 = bus_din[7];
  // registerpackage:87
  assign n12640 = n12629 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12641 = {n12637, n12636, n12635, n12634, n12633, n12632, n12631, n12630};
  // registerpackage:87
  assign n12642 = n12629 ? n12641 : dout_buffer;
  // registerpackage:81
  assign n12644 = bus_rst ? 1'b0 : n12640;
  // registerpackage:81
  assign n12647 = bus_rst ? 8'b00000000 : n12642;
  // registerpackage:102
  assign n12651 = din[0];
  // registerpackage:102
  assign n12652 = bus_adr == adri;
  // registerpackage:102
  assign n12653 = n12652 ? n12651 : 1'b0;
  // registerpackage:102
  assign n12655 = din[1];
  // registerpackage:102
  assign n12656 = bus_adr == adri;
  // registerpackage:102
  assign n12657 = n12656 ? n12655 : 1'b0;
  // registerpackage:102
  assign n12659 = din[2];
  // registerpackage:102
  assign n12660 = bus_adr == adri;
  // registerpackage:102
  assign n12661 = n12660 ? n12659 : 1'b0;
  // registerpackage:102
  assign n12663 = din[3];
  // registerpackage:102
  assign n12664 = bus_adr == adri;
  // registerpackage:102
  assign n12665 = n12664 ? n12663 : 1'b0;
  // registerpackage:102
  assign n12667 = din[4];
  // registerpackage:102
  assign n12668 = bus_adr == adri;
  // registerpackage:102
  assign n12669 = n12668 ? n12667 : 1'b0;
  // registerpackage:102
  assign n12671 = din[5];
  // registerpackage:102
  assign n12672 = bus_adr == adri;
  // registerpackage:102
  assign n12673 = n12672 ? n12671 : 1'b0;
  // registerpackage:102
  assign n12675 = din[6];
  // registerpackage:102
  assign n12676 = bus_adr == adri;
  // registerpackage:102
  assign n12677 = n12676 ? n12675 : 1'b0;
  // registerpackage:102
  assign n12679 = din[7];
  // registerpackage:102
  assign n12680 = bus_adr == adri;
  // registerpackage:102
  assign n12681 = n12680 ? n12679 : 1'b0;
  // registerpackage:58
  assign n12683 = {n12681, n12677, n12673, n12669, n12665, n12661, n12657, n12653};
  // registerpackage:77
  always @(posedge clk)
    n12684 <= n12644;
  initial
    n12684 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12685 <= n12647;
  initial
    n12685 = 8'b00000000;
endmodule

module lynx_ereg_3_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n12576;
  wire n12577;
  wire n12578;
  wire n12579;
  wire n12580;
  wire n12581;
  wire n12584;
  wire [3:0] n12585;
  wire [3:0] n12586;
  wire n12588;
  wire [3:0] n12591;
  wire n12595;
  wire n12596;
  wire n12597;
  wire n12599;
  wire n12600;
  wire n12601;
  wire n12603;
  wire n12604;
  wire n12605;
  wire n12607;
  wire n12608;
  wire n12609;
  wire [7:0] n12615;
  reg n12616;
  reg [3:0] n12617;
  assign bus_dout = n12615; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12616; //(module output)
  // registerpackage:67
  assign dout_buffer = n12617;
  // registerpackage:69
  assign adri = 9'b110100011;
  // registerpackage:87
  assign n12576 = bus_adr == adri;
  // registerpackage:87
  assign n12577 = bus_wren & n12576;
  // registerpackage:89
  assign n12578 = bus_din[0];
  // registerpackage:89
  assign n12579 = bus_din[1];
  // registerpackage:89
  assign n12580 = bus_din[2];
  // registerpackage:89
  assign n12581 = bus_din[3];
  // registerpackage:87
  assign n12584 = n12577 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12585 = {n12581, n12580, n12579, n12578};
  // registerpackage:87
  assign n12586 = n12577 ? n12585 : dout_buffer;
  // registerpackage:81
  assign n12588 = bus_rst ? 1'b0 : n12584;
  // registerpackage:81
  assign n12591 = bus_rst ? 4'b0000 : n12586;
  // registerpackage:102
  assign n12595 = din[0];
  // registerpackage:102
  assign n12596 = bus_adr == adri;
  // registerpackage:102
  assign n12597 = n12596 ? n12595 : 1'b0;
  // registerpackage:102
  assign n12599 = din[1];
  // registerpackage:102
  assign n12600 = bus_adr == adri;
  // registerpackage:102
  assign n12601 = n12600 ? n12599 : 1'b0;
  // registerpackage:102
  assign n12603 = din[2];
  // registerpackage:102
  assign n12604 = bus_adr == adri;
  // registerpackage:102
  assign n12605 = n12604 ? n12603 : 1'b0;
  // registerpackage:102
  assign n12607 = din[3];
  // registerpackage:102
  assign n12608 = bus_adr == adri;
  // registerpackage:102
  assign n12609 = n12608 ? n12607 : 1'b0;
  // registerpackage:58
  assign n12615 = {1'b0, 1'b0, 1'b0, 1'b0, n12609, n12605, n12601, n12597};
  // registerpackage:77
  always @(posedge clk)
    n12616 <= n12588;
  initial
    n12616 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12617 <= n12591;
  initial
    n12617 = 4'b0000;
endmodule

module lynx_ereg_2_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n12508;
  wire n12509;
  wire n12510;
  wire n12511;
  wire n12512;
  wire n12513;
  wire n12514;
  wire n12515;
  wire n12516;
  wire n12517;
  wire n12520;
  wire [7:0] n12521;
  wire [7:0] n12522;
  wire n12524;
  wire [7:0] n12527;
  wire n12531;
  wire n12532;
  wire n12533;
  wire n12535;
  wire n12536;
  wire n12537;
  wire n12539;
  wire n12540;
  wire n12541;
  wire n12543;
  wire n12544;
  wire n12545;
  wire n12547;
  wire n12548;
  wire n12549;
  wire n12551;
  wire n12552;
  wire n12553;
  wire n12555;
  wire n12556;
  wire n12557;
  wire n12559;
  wire n12560;
  wire n12561;
  wire [7:0] n12563;
  reg n12564;
  reg [7:0] n12565;
  assign bus_dout = n12563; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12564; //(module output)
  // registerpackage:67
  assign dout_buffer = n12565;
  // registerpackage:69
  assign adri = 9'b110110010;
  // registerpackage:87
  assign n12508 = bus_adr == adri;
  // registerpackage:87
  assign n12509 = bus_wren & n12508;
  // registerpackage:89
  assign n12510 = bus_din[0];
  // registerpackage:89
  assign n12511 = bus_din[1];
  // registerpackage:89
  assign n12512 = bus_din[2];
  // registerpackage:89
  assign n12513 = bus_din[3];
  // registerpackage:89
  assign n12514 = bus_din[4];
  // registerpackage:89
  assign n12515 = bus_din[5];
  // registerpackage:89
  assign n12516 = bus_din[6];
  // registerpackage:89
  assign n12517 = bus_din[7];
  // registerpackage:87
  assign n12520 = n12509 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12521 = {n12517, n12516, n12515, n12514, n12513, n12512, n12511, n12510};
  // registerpackage:87
  assign n12522 = n12509 ? n12521 : dout_buffer;
  // registerpackage:81
  assign n12524 = bus_rst ? 1'b0 : n12520;
  // registerpackage:81
  assign n12527 = bus_rst ? 8'b00000000 : n12522;
  // registerpackage:102
  assign n12531 = din[0];
  // registerpackage:102
  assign n12532 = bus_adr == adri;
  // registerpackage:102
  assign n12533 = n12532 ? n12531 : 1'b0;
  // registerpackage:102
  assign n12535 = din[1];
  // registerpackage:102
  assign n12536 = bus_adr == adri;
  // registerpackage:102
  assign n12537 = n12536 ? n12535 : 1'b0;
  // registerpackage:102
  assign n12539 = din[2];
  // registerpackage:102
  assign n12540 = bus_adr == adri;
  // registerpackage:102
  assign n12541 = n12540 ? n12539 : 1'b0;
  // registerpackage:102
  assign n12543 = din[3];
  // registerpackage:102
  assign n12544 = bus_adr == adri;
  // registerpackage:102
  assign n12545 = n12544 ? n12543 : 1'b0;
  // registerpackage:102
  assign n12547 = din[4];
  // registerpackage:102
  assign n12548 = bus_adr == adri;
  // registerpackage:102
  assign n12549 = n12548 ? n12547 : 1'b0;
  // registerpackage:102
  assign n12551 = din[5];
  // registerpackage:102
  assign n12552 = bus_adr == adri;
  // registerpackage:102
  assign n12553 = n12552 ? n12551 : 1'b0;
  // registerpackage:102
  assign n12555 = din[6];
  // registerpackage:102
  assign n12556 = bus_adr == adri;
  // registerpackage:102
  assign n12557 = n12556 ? n12555 : 1'b0;
  // registerpackage:102
  assign n12559 = din[7];
  // registerpackage:102
  assign n12560 = bus_adr == adri;
  // registerpackage:102
  assign n12561 = n12560 ? n12559 : 1'b0;
  // registerpackage:58
  assign n12563 = {n12561, n12557, n12553, n12549, n12545, n12541, n12537, n12533};
  // registerpackage:77
  always @(posedge clk)
    n12564 <= n12524;
  initial
    n12564 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12565 <= n12527;
  initial
    n12565 = 8'b00000000;
endmodule

module lynx_ereg_2_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n12456;
  wire n12457;
  wire n12458;
  wire n12459;
  wire n12460;
  wire n12461;
  wire n12464;
  wire [3:0] n12465;
  wire [3:0] n12466;
  wire n12468;
  wire [3:0] n12471;
  wire n12475;
  wire n12476;
  wire n12477;
  wire n12479;
  wire n12480;
  wire n12481;
  wire n12483;
  wire n12484;
  wire n12485;
  wire n12487;
  wire n12488;
  wire n12489;
  wire [7:0] n12495;
  reg n12496;
  reg [3:0] n12497;
  assign bus_dout = n12495; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12496; //(module output)
  // registerpackage:67
  assign dout_buffer = n12497;
  // registerpackage:69
  assign adri = 9'b110100010;
  // registerpackage:87
  assign n12456 = bus_adr == adri;
  // registerpackage:87
  assign n12457 = bus_wren & n12456;
  // registerpackage:89
  assign n12458 = bus_din[0];
  // registerpackage:89
  assign n12459 = bus_din[1];
  // registerpackage:89
  assign n12460 = bus_din[2];
  // registerpackage:89
  assign n12461 = bus_din[3];
  // registerpackage:87
  assign n12464 = n12457 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12465 = {n12461, n12460, n12459, n12458};
  // registerpackage:87
  assign n12466 = n12457 ? n12465 : dout_buffer;
  // registerpackage:81
  assign n12468 = bus_rst ? 1'b0 : n12464;
  // registerpackage:81
  assign n12471 = bus_rst ? 4'b0000 : n12466;
  // registerpackage:102
  assign n12475 = din[0];
  // registerpackage:102
  assign n12476 = bus_adr == adri;
  // registerpackage:102
  assign n12477 = n12476 ? n12475 : 1'b0;
  // registerpackage:102
  assign n12479 = din[1];
  // registerpackage:102
  assign n12480 = bus_adr == adri;
  // registerpackage:102
  assign n12481 = n12480 ? n12479 : 1'b0;
  // registerpackage:102
  assign n12483 = din[2];
  // registerpackage:102
  assign n12484 = bus_adr == adri;
  // registerpackage:102
  assign n12485 = n12484 ? n12483 : 1'b0;
  // registerpackage:102
  assign n12487 = din[3];
  // registerpackage:102
  assign n12488 = bus_adr == adri;
  // registerpackage:102
  assign n12489 = n12488 ? n12487 : 1'b0;
  // registerpackage:58
  assign n12495 = {1'b0, 1'b0, 1'b0, 1'b0, n12489, n12485, n12481, n12477};
  // registerpackage:77
  always @(posedge clk)
    n12496 <= n12468;
  initial
    n12496 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12497 <= n12471;
  initial
    n12497 = 4'b0000;
endmodule

module lynx_ereg_1_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n12388;
  wire n12389;
  wire n12390;
  wire n12391;
  wire n12392;
  wire n12393;
  wire n12394;
  wire n12395;
  wire n12396;
  wire n12397;
  wire n12400;
  wire [7:0] n12401;
  wire [7:0] n12402;
  wire n12404;
  wire [7:0] n12407;
  wire n12411;
  wire n12412;
  wire n12413;
  wire n12415;
  wire n12416;
  wire n12417;
  wire n12419;
  wire n12420;
  wire n12421;
  wire n12423;
  wire n12424;
  wire n12425;
  wire n12427;
  wire n12428;
  wire n12429;
  wire n12431;
  wire n12432;
  wire n12433;
  wire n12435;
  wire n12436;
  wire n12437;
  wire n12439;
  wire n12440;
  wire n12441;
  wire [7:0] n12443;
  reg n12444;
  reg [7:0] n12445;
  assign bus_dout = n12443; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12444; //(module output)
  // registerpackage:67
  assign dout_buffer = n12445;
  // registerpackage:69
  assign adri = 9'b110110001;
  // registerpackage:87
  assign n12388 = bus_adr == adri;
  // registerpackage:87
  assign n12389 = bus_wren & n12388;
  // registerpackage:89
  assign n12390 = bus_din[0];
  // registerpackage:89
  assign n12391 = bus_din[1];
  // registerpackage:89
  assign n12392 = bus_din[2];
  // registerpackage:89
  assign n12393 = bus_din[3];
  // registerpackage:89
  assign n12394 = bus_din[4];
  // registerpackage:89
  assign n12395 = bus_din[5];
  // registerpackage:89
  assign n12396 = bus_din[6];
  // registerpackage:89
  assign n12397 = bus_din[7];
  // registerpackage:87
  assign n12400 = n12389 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12401 = {n12397, n12396, n12395, n12394, n12393, n12392, n12391, n12390};
  // registerpackage:87
  assign n12402 = n12389 ? n12401 : dout_buffer;
  // registerpackage:81
  assign n12404 = bus_rst ? 1'b0 : n12400;
  // registerpackage:81
  assign n12407 = bus_rst ? 8'b00000000 : n12402;
  // registerpackage:102
  assign n12411 = din[0];
  // registerpackage:102
  assign n12412 = bus_adr == adri;
  // registerpackage:102
  assign n12413 = n12412 ? n12411 : 1'b0;
  // registerpackage:102
  assign n12415 = din[1];
  // registerpackage:102
  assign n12416 = bus_adr == adri;
  // registerpackage:102
  assign n12417 = n12416 ? n12415 : 1'b0;
  // registerpackage:102
  assign n12419 = din[2];
  // registerpackage:102
  assign n12420 = bus_adr == adri;
  // registerpackage:102
  assign n12421 = n12420 ? n12419 : 1'b0;
  // registerpackage:102
  assign n12423 = din[3];
  // registerpackage:102
  assign n12424 = bus_adr == adri;
  // registerpackage:102
  assign n12425 = n12424 ? n12423 : 1'b0;
  // registerpackage:102
  assign n12427 = din[4];
  // registerpackage:102
  assign n12428 = bus_adr == adri;
  // registerpackage:102
  assign n12429 = n12428 ? n12427 : 1'b0;
  // registerpackage:102
  assign n12431 = din[5];
  // registerpackage:102
  assign n12432 = bus_adr == adri;
  // registerpackage:102
  assign n12433 = n12432 ? n12431 : 1'b0;
  // registerpackage:102
  assign n12435 = din[6];
  // registerpackage:102
  assign n12436 = bus_adr == adri;
  // registerpackage:102
  assign n12437 = n12436 ? n12435 : 1'b0;
  // registerpackage:102
  assign n12439 = din[7];
  // registerpackage:102
  assign n12440 = bus_adr == adri;
  // registerpackage:102
  assign n12441 = n12440 ? n12439 : 1'b0;
  // registerpackage:58
  assign n12443 = {n12441, n12437, n12433, n12429, n12425, n12421, n12417, n12413};
  // registerpackage:77
  always @(posedge clk)
    n12444 <= n12404;
  initial
    n12444 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12445 <= n12407;
  initial
    n12445 = 8'b00000000;
endmodule

module lynx_ereg_1_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n12336;
  wire n12337;
  wire n12338;
  wire n12339;
  wire n12340;
  wire n12341;
  wire n12344;
  wire [3:0] n12345;
  wire [3:0] n12346;
  wire n12348;
  wire [3:0] n12351;
  wire n12355;
  wire n12356;
  wire n12357;
  wire n12359;
  wire n12360;
  wire n12361;
  wire n12363;
  wire n12364;
  wire n12365;
  wire n12367;
  wire n12368;
  wire n12369;
  wire [7:0] n12375;
  reg n12376;
  reg [3:0] n12377;
  assign bus_dout = n12375; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12376; //(module output)
  // registerpackage:67
  assign dout_buffer = n12377;
  // registerpackage:69
  assign adri = 9'b110100001;
  // registerpackage:87
  assign n12336 = bus_adr == adri;
  // registerpackage:87
  assign n12337 = bus_wren & n12336;
  // registerpackage:89
  assign n12338 = bus_din[0];
  // registerpackage:89
  assign n12339 = bus_din[1];
  // registerpackage:89
  assign n12340 = bus_din[2];
  // registerpackage:89
  assign n12341 = bus_din[3];
  // registerpackage:87
  assign n12344 = n12337 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12345 = {n12341, n12340, n12339, n12338};
  // registerpackage:87
  assign n12346 = n12337 ? n12345 : dout_buffer;
  // registerpackage:81
  assign n12348 = bus_rst ? 1'b0 : n12344;
  // registerpackage:81
  assign n12351 = bus_rst ? 4'b0000 : n12346;
  // registerpackage:102
  assign n12355 = din[0];
  // registerpackage:102
  assign n12356 = bus_adr == adri;
  // registerpackage:102
  assign n12357 = n12356 ? n12355 : 1'b0;
  // registerpackage:102
  assign n12359 = din[1];
  // registerpackage:102
  assign n12360 = bus_adr == adri;
  // registerpackage:102
  assign n12361 = n12360 ? n12359 : 1'b0;
  // registerpackage:102
  assign n12363 = din[2];
  // registerpackage:102
  assign n12364 = bus_adr == adri;
  // registerpackage:102
  assign n12365 = n12364 ? n12363 : 1'b0;
  // registerpackage:102
  assign n12367 = din[3];
  // registerpackage:102
  assign n12368 = bus_adr == adri;
  // registerpackage:102
  assign n12369 = n12368 ? n12367 : 1'b0;
  // registerpackage:58
  assign n12375 = {1'b0, 1'b0, 1'b0, 1'b0, n12369, n12365, n12361, n12357};
  // registerpackage:77
  always @(posedge clk)
    n12376 <= n12348;
  initial
    n12376 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12377 <= n12351;
  initial
    n12377 = 4'b0000;
endmodule

module lynx_ereg_0_d5dac5be02
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n12268;
  wire n12269;
  wire n12270;
  wire n12271;
  wire n12272;
  wire n12273;
  wire n12274;
  wire n12275;
  wire n12276;
  wire n12277;
  wire n12280;
  wire [7:0] n12281;
  wire [7:0] n12282;
  wire n12284;
  wire [7:0] n12287;
  wire n12291;
  wire n12292;
  wire n12293;
  wire n12295;
  wire n12296;
  wire n12297;
  wire n12299;
  wire n12300;
  wire n12301;
  wire n12303;
  wire n12304;
  wire n12305;
  wire n12307;
  wire n12308;
  wire n12309;
  wire n12311;
  wire n12312;
  wire n12313;
  wire n12315;
  wire n12316;
  wire n12317;
  wire n12319;
  wire n12320;
  wire n12321;
  wire [7:0] n12323;
  reg n12324;
  reg [7:0] n12325;
  assign bus_dout = n12323; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12324; //(module output)
  // registerpackage:67
  assign dout_buffer = n12325;
  // registerpackage:69
  assign adri = 9'b110110000;
  // registerpackage:87
  assign n12268 = bus_adr == adri;
  // registerpackage:87
  assign n12269 = bus_wren & n12268;
  // registerpackage:89
  assign n12270 = bus_din[0];
  // registerpackage:89
  assign n12271 = bus_din[1];
  // registerpackage:89
  assign n12272 = bus_din[2];
  // registerpackage:89
  assign n12273 = bus_din[3];
  // registerpackage:89
  assign n12274 = bus_din[4];
  // registerpackage:89
  assign n12275 = bus_din[5];
  // registerpackage:89
  assign n12276 = bus_din[6];
  // registerpackage:89
  assign n12277 = bus_din[7];
  // registerpackage:87
  assign n12280 = n12269 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12281 = {n12277, n12276, n12275, n12274, n12273, n12272, n12271, n12270};
  // registerpackage:87
  assign n12282 = n12269 ? n12281 : dout_buffer;
  // registerpackage:81
  assign n12284 = bus_rst ? 1'b0 : n12280;
  // registerpackage:81
  assign n12287 = bus_rst ? 8'b00000000 : n12282;
  // registerpackage:102
  assign n12291 = din[0];
  // registerpackage:102
  assign n12292 = bus_adr == adri;
  // registerpackage:102
  assign n12293 = n12292 ? n12291 : 1'b0;
  // registerpackage:102
  assign n12295 = din[1];
  // registerpackage:102
  assign n12296 = bus_adr == adri;
  // registerpackage:102
  assign n12297 = n12296 ? n12295 : 1'b0;
  // registerpackage:102
  assign n12299 = din[2];
  // registerpackage:102
  assign n12300 = bus_adr == adri;
  // registerpackage:102
  assign n12301 = n12300 ? n12299 : 1'b0;
  // registerpackage:102
  assign n12303 = din[3];
  // registerpackage:102
  assign n12304 = bus_adr == adri;
  // registerpackage:102
  assign n12305 = n12304 ? n12303 : 1'b0;
  // registerpackage:102
  assign n12307 = din[4];
  // registerpackage:102
  assign n12308 = bus_adr == adri;
  // registerpackage:102
  assign n12309 = n12308 ? n12307 : 1'b0;
  // registerpackage:102
  assign n12311 = din[5];
  // registerpackage:102
  assign n12312 = bus_adr == adri;
  // registerpackage:102
  assign n12313 = n12312 ? n12311 : 1'b0;
  // registerpackage:102
  assign n12315 = din[6];
  // registerpackage:102
  assign n12316 = bus_adr == adri;
  // registerpackage:102
  assign n12317 = n12316 ? n12315 : 1'b0;
  // registerpackage:102
  assign n12319 = din[7];
  // registerpackage:102
  assign n12320 = bus_adr == adri;
  // registerpackage:102
  assign n12321 = n12320 ? n12319 : 1'b0;
  // registerpackage:58
  assign n12323 = {n12321, n12317, n12313, n12309, n12305, n12301, n12297, n12293};
  // registerpackage:77
  always @(posedge clk)
    n12324 <= n12284;
  initial
    n12324 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12325 <= n12287;
  initial
    n12325 = 8'b00000000;
endmodule

module lynx_ereg_0_b1661500aa
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [3:0] din,
   output [3:0] dout,
   output written);
  wire [3:0] dout_buffer;
  wire [8:0] adri;
  wire n12216;
  wire n12217;
  wire n12218;
  wire n12219;
  wire n12220;
  wire n12221;
  wire n12224;
  wire [3:0] n12225;
  wire [3:0] n12226;
  wire n12228;
  wire [3:0] n12231;
  wire n12235;
  wire n12236;
  wire n12237;
  wire n12239;
  wire n12240;
  wire n12241;
  wire n12243;
  wire n12244;
  wire n12245;
  wire n12247;
  wire n12248;
  wire n12249;
  wire [7:0] n12255;
  reg n12256;
  reg [3:0] n12257;
  assign bus_dout = n12255; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12256; //(module output)
  // registerpackage:67
  assign dout_buffer = n12257;
  // registerpackage:69
  assign adri = 9'b110100000;
  // registerpackage:87
  assign n12216 = bus_adr == adri;
  // registerpackage:87
  assign n12217 = bus_wren & n12216;
  // registerpackage:89
  assign n12218 = bus_din[0];
  // registerpackage:89
  assign n12219 = bus_din[1];
  // registerpackage:89
  assign n12220 = bus_din[2];
  // registerpackage:89
  assign n12221 = bus_din[3];
  // registerpackage:87
  assign n12224 = n12217 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12225 = {n12221, n12220, n12219, n12218};
  // registerpackage:87
  assign n12226 = n12217 ? n12225 : dout_buffer;
  // registerpackage:81
  assign n12228 = bus_rst ? 1'b0 : n12224;
  // registerpackage:81
  assign n12231 = bus_rst ? 4'b0000 : n12226;
  // registerpackage:102
  assign n12235 = din[0];
  // registerpackage:102
  assign n12236 = bus_adr == adri;
  // registerpackage:102
  assign n12237 = n12236 ? n12235 : 1'b0;
  // registerpackage:102
  assign n12239 = din[1];
  // registerpackage:102
  assign n12240 = bus_adr == adri;
  // registerpackage:102
  assign n12241 = n12240 ? n12239 : 1'b0;
  // registerpackage:102
  assign n12243 = din[2];
  // registerpackage:102
  assign n12244 = bus_adr == adri;
  // registerpackage:102
  assign n12245 = n12244 ? n12243 : 1'b0;
  // registerpackage:102
  assign n12247 = din[3];
  // registerpackage:102
  assign n12248 = bus_adr == adri;
  // registerpackage:102
  assign n12249 = n12248 ? n12247 : 1'b0;
  // registerpackage:58
  assign n12255 = {1'b0, 1'b0, 1'b0, 1'b0, n12249, n12245, n12241, n12237};
  // registerpackage:77
  always @(posedge clk)
    n12256 <= n12228;
  initial
    n12256 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12257 <= n12231;
  initial
    n12257 = 4'b0000;
endmodule

module lynx_ereg_0_8177b7ba8b
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n12148;
  wire n12149;
  wire n12150;
  wire n12151;
  wire n12152;
  wire n12153;
  wire n12154;
  wire n12155;
  wire n12156;
  wire n12157;
  wire n12160;
  wire [7:0] n12161;
  wire [7:0] n12162;
  wire n12164;
  wire [7:0] n12167;
  wire n12171;
  wire n12172;
  wire n12173;
  wire n12175;
  wire n12176;
  wire n12177;
  wire n12179;
  wire n12180;
  wire n12181;
  wire n12183;
  wire n12184;
  wire n12185;
  wire n12187;
  wire n12188;
  wire n12189;
  wire n12191;
  wire n12192;
  wire n12193;
  wire n12195;
  wire n12196;
  wire n12197;
  wire n12199;
  wire n12200;
  wire n12201;
  wire [7:0] n12203;
  reg n12204;
  reg [7:0] n12205;
  assign bus_dout = n12203; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12204; //(module output)
  // registerpackage:67
  assign dout_buffer = n12205;
  // registerpackage:69
  assign adri = 9'b110010010;
  // registerpackage:87
  assign n12148 = bus_adr == adri;
  // registerpackage:87
  assign n12149 = bus_wren & n12148;
  // registerpackage:89
  assign n12150 = bus_din[0];
  // registerpackage:89
  assign n12151 = bus_din[1];
  // registerpackage:89
  assign n12152 = bus_din[2];
  // registerpackage:89
  assign n12153 = bus_din[3];
  // registerpackage:89
  assign n12154 = bus_din[4];
  // registerpackage:89
  assign n12155 = bus_din[5];
  // registerpackage:89
  assign n12156 = bus_din[6];
  // registerpackage:89
  assign n12157 = bus_din[7];
  // registerpackage:87
  assign n12160 = n12149 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12161 = {n12157, n12156, n12155, n12154, n12153, n12152, n12151, n12150};
  // registerpackage:87
  assign n12162 = n12149 ? n12161 : dout_buffer;
  // registerpackage:81
  assign n12164 = bus_rst ? 1'b0 : n12160;
  // registerpackage:81
  assign n12167 = bus_rst ? 8'b00000000 : n12162;
  // registerpackage:102
  assign n12171 = din[0];
  // registerpackage:102
  assign n12172 = bus_adr == adri;
  // registerpackage:102
  assign n12173 = n12172 ? n12171 : 1'b0;
  // registerpackage:102
  assign n12175 = din[1];
  // registerpackage:102
  assign n12176 = bus_adr == adri;
  // registerpackage:102
  assign n12177 = n12176 ? n12175 : 1'b0;
  // registerpackage:102
  assign n12179 = din[2];
  // registerpackage:102
  assign n12180 = bus_adr == adri;
  // registerpackage:102
  assign n12181 = n12180 ? n12179 : 1'b0;
  // registerpackage:102
  assign n12183 = din[3];
  // registerpackage:102
  assign n12184 = bus_adr == adri;
  // registerpackage:102
  assign n12185 = n12184 ? n12183 : 1'b0;
  // registerpackage:102
  assign n12187 = din[4];
  // registerpackage:102
  assign n12188 = bus_adr == adri;
  // registerpackage:102
  assign n12189 = n12188 ? n12187 : 1'b0;
  // registerpackage:102
  assign n12191 = din[5];
  // registerpackage:102
  assign n12192 = bus_adr == adri;
  // registerpackage:102
  assign n12193 = n12192 ? n12191 : 1'b0;
  // registerpackage:102
  assign n12195 = din[6];
  // registerpackage:102
  assign n12196 = bus_adr == adri;
  // registerpackage:102
  assign n12197 = n12196 ? n12195 : 1'b0;
  // registerpackage:102
  assign n12199 = din[7];
  // registerpackage:102
  assign n12200 = bus_adr == adri;
  // registerpackage:102
  assign n12201 = n12200 ? n12199 : 1'b0;
  // registerpackage:58
  assign n12203 = {n12201, n12197, n12193, n12189, n12185, n12181, n12177, n12173};
  // registerpackage:77
  always @(posedge clk)
    n12204 <= n12164;
  initial
    n12204 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12205 <= n12167;
  initial
    n12205 = 8'b00000000;
endmodule

module lynx_ereg_0_cd9dfd831a
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n12080;
  wire n12081;
  wire n12082;
  wire n12083;
  wire n12084;
  wire n12085;
  wire n12086;
  wire n12087;
  wire n12088;
  wire n12089;
  wire n12092;
  wire [7:0] n12093;
  wire [7:0] n12094;
  wire n12096;
  wire [7:0] n12099;
  wire n12103;
  wire n12104;
  wire n12105;
  wire n12107;
  wire n12108;
  wire n12109;
  wire n12111;
  wire n12112;
  wire n12113;
  wire n12115;
  wire n12116;
  wire n12117;
  wire n12119;
  wire n12120;
  wire n12121;
  wire n12123;
  wire n12124;
  wire n12125;
  wire n12127;
  wire n12128;
  wire n12129;
  wire n12131;
  wire n12132;
  wire n12133;
  wire [7:0] n12135;
  reg n12136;
  reg [7:0] n12137;
  assign bus_dout = n12135; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12136; //(module output)
  // registerpackage:67
  assign dout_buffer = n12137;
  // registerpackage:69
  assign adri = 9'b110010100;
  // registerpackage:87
  assign n12080 = bus_adr == adri;
  // registerpackage:87
  assign n12081 = bus_wren & n12080;
  // registerpackage:89
  assign n12082 = bus_din[0];
  // registerpackage:89
  assign n12083 = bus_din[1];
  // registerpackage:89
  assign n12084 = bus_din[2];
  // registerpackage:89
  assign n12085 = bus_din[3];
  // registerpackage:89
  assign n12086 = bus_din[4];
  // registerpackage:89
  assign n12087 = bus_din[5];
  // registerpackage:89
  assign n12088 = bus_din[6];
  // registerpackage:89
  assign n12089 = bus_din[7];
  // registerpackage:87
  assign n12092 = n12081 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12093 = {n12089, n12088, n12087, n12086, n12085, n12084, n12083, n12082};
  // registerpackage:87
  assign n12094 = n12081 ? n12093 : dout_buffer;
  // registerpackage:81
  assign n12096 = bus_rst ? 1'b0 : n12092;
  // registerpackage:81
  assign n12099 = bus_rst ? 8'b00000000 : n12094;
  // registerpackage:102
  assign n12103 = din[0];
  // registerpackage:102
  assign n12104 = bus_adr == adri;
  // registerpackage:102
  assign n12105 = n12104 ? n12103 : 1'b0;
  // registerpackage:102
  assign n12107 = din[1];
  // registerpackage:102
  assign n12108 = bus_adr == adri;
  // registerpackage:102
  assign n12109 = n12108 ? n12107 : 1'b0;
  // registerpackage:102
  assign n12111 = din[2];
  // registerpackage:102
  assign n12112 = bus_adr == adri;
  // registerpackage:102
  assign n12113 = n12112 ? n12111 : 1'b0;
  // registerpackage:102
  assign n12115 = din[3];
  // registerpackage:102
  assign n12116 = bus_adr == adri;
  // registerpackage:102
  assign n12117 = n12116 ? n12115 : 1'b0;
  // registerpackage:102
  assign n12119 = din[4];
  // registerpackage:102
  assign n12120 = bus_adr == adri;
  // registerpackage:102
  assign n12121 = n12120 ? n12119 : 1'b0;
  // registerpackage:102
  assign n12123 = din[5];
  // registerpackage:102
  assign n12124 = bus_adr == adri;
  // registerpackage:102
  assign n12125 = n12124 ? n12123 : 1'b0;
  // registerpackage:102
  assign n12127 = din[6];
  // registerpackage:102
  assign n12128 = bus_adr == adri;
  // registerpackage:102
  assign n12129 = n12128 ? n12127 : 1'b0;
  // registerpackage:102
  assign n12131 = din[7];
  // registerpackage:102
  assign n12132 = bus_adr == adri;
  // registerpackage:102
  assign n12133 = n12132 ? n12131 : 1'b0;
  // registerpackage:58
  assign n12135 = {n12133, n12129, n12125, n12121, n12117, n12113, n12109, n12105};
  // registerpackage:77
  always @(posedge clk)
    n12136 <= n12096;
  initial
    n12136 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12137 <= n12099;
  initial
    n12137 = 8'b00000000;
endmodule

module lynx_ereg_0_3c4b4d7e9d
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n12012;
  wire n12013;
  wire n12014;
  wire n12015;
  wire n12016;
  wire n12017;
  wire n12018;
  wire n12019;
  wire n12020;
  wire n12021;
  wire n12024;
  wire [7:0] n12025;
  wire [7:0] n12026;
  wire n12028;
  wire [7:0] n12031;
  wire n12035;
  wire n12036;
  wire n12037;
  wire n12039;
  wire n12040;
  wire n12041;
  wire n12043;
  wire n12044;
  wire n12045;
  wire n12047;
  wire n12048;
  wire n12049;
  wire n12051;
  wire n12052;
  wire n12053;
  wire n12055;
  wire n12056;
  wire n12057;
  wire n12059;
  wire n12060;
  wire n12061;
  wire n12063;
  wire n12064;
  wire n12065;
  wire [7:0] n12067;
  reg n12068;
  reg [7:0] n12069;
  assign bus_dout = n12067; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12068; //(module output)
  // registerpackage:67
  assign dout_buffer = n12069;
  // registerpackage:69
  assign adri = 9'b110010101;
  // registerpackage:87
  assign n12012 = bus_adr == adri;
  // registerpackage:87
  assign n12013 = bus_wren & n12012;
  // registerpackage:89
  assign n12014 = bus_din[0];
  // registerpackage:89
  assign n12015 = bus_din[1];
  // registerpackage:89
  assign n12016 = bus_din[2];
  // registerpackage:89
  assign n12017 = bus_din[3];
  // registerpackage:89
  assign n12018 = bus_din[4];
  // registerpackage:89
  assign n12019 = bus_din[5];
  // registerpackage:89
  assign n12020 = bus_din[6];
  // registerpackage:89
  assign n12021 = bus_din[7];
  // registerpackage:87
  assign n12024 = n12013 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n12025 = {n12021, n12020, n12019, n12018, n12017, n12016, n12015, n12014};
  // registerpackage:87
  assign n12026 = n12013 ? n12025 : dout_buffer;
  // registerpackage:81
  assign n12028 = bus_rst ? 1'b0 : n12024;
  // registerpackage:81
  assign n12031 = bus_rst ? 8'b00000000 : n12026;
  // registerpackage:102
  assign n12035 = din[0];
  // registerpackage:102
  assign n12036 = bus_adr == adri;
  // registerpackage:102
  assign n12037 = n12036 ? n12035 : 1'b0;
  // registerpackage:102
  assign n12039 = din[1];
  // registerpackage:102
  assign n12040 = bus_adr == adri;
  // registerpackage:102
  assign n12041 = n12040 ? n12039 : 1'b0;
  // registerpackage:102
  assign n12043 = din[2];
  // registerpackage:102
  assign n12044 = bus_adr == adri;
  // registerpackage:102
  assign n12045 = n12044 ? n12043 : 1'b0;
  // registerpackage:102
  assign n12047 = din[3];
  // registerpackage:102
  assign n12048 = bus_adr == adri;
  // registerpackage:102
  assign n12049 = n12048 ? n12047 : 1'b0;
  // registerpackage:102
  assign n12051 = din[4];
  // registerpackage:102
  assign n12052 = bus_adr == adri;
  // registerpackage:102
  assign n12053 = n12052 ? n12051 : 1'b0;
  // registerpackage:102
  assign n12055 = din[5];
  // registerpackage:102
  assign n12056 = bus_adr == adri;
  // registerpackage:102
  assign n12057 = n12056 ? n12055 : 1'b0;
  // registerpackage:102
  assign n12059 = din[6];
  // registerpackage:102
  assign n12060 = bus_adr == adri;
  // registerpackage:102
  assign n12061 = n12060 ? n12059 : 1'b0;
  // registerpackage:102
  assign n12063 = din[7];
  // registerpackage:102
  assign n12064 = bus_adr == adri;
  // registerpackage:102
  assign n12065 = n12064 ? n12063 : 1'b0;
  // registerpackage:58
  assign n12067 = {n12065, n12061, n12057, n12053, n12049, n12045, n12041, n12037};
  // registerpackage:77
  always @(posedge clk)
    n12068 <= n12028;
  initial
    n12068 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12069 <= n12031;
  initial
    n12069 = 8'b00000000;
endmodule

module lynx_ereg_0_a2d5c604cb
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n11944;
  wire n11945;
  wire n11946;
  wire n11947;
  wire n11948;
  wire n11949;
  wire n11950;
  wire n11951;
  wire n11952;
  wire n11953;
  wire n11956;
  wire [7:0] n11957;
  wire [7:0] n11958;
  wire n11960;
  wire [7:0] n11963;
  wire n11967;
  wire n11968;
  wire n11969;
  wire n11971;
  wire n11972;
  wire n11973;
  wire n11975;
  wire n11976;
  wire n11977;
  wire n11979;
  wire n11980;
  wire n11981;
  wire n11983;
  wire n11984;
  wire n11985;
  wire n11987;
  wire n11988;
  wire n11989;
  wire n11991;
  wire n11992;
  wire n11993;
  wire n11995;
  wire n11996;
  wire n11997;
  wire [7:0] n11999;
  reg n12000;
  reg [7:0] n12001;
  assign bus_dout = n11999; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n12000; //(module output)
  // registerpackage:67
  assign dout_buffer = n12001;
  // registerpackage:69
  assign adri = 9'b100001000;
  // registerpackage:87
  assign n11944 = bus_adr == adri;
  // registerpackage:87
  assign n11945 = bus_wren & n11944;
  // registerpackage:89
  assign n11946 = bus_din[0];
  // registerpackage:89
  assign n11947 = bus_din[1];
  // registerpackage:89
  assign n11948 = bus_din[2];
  // registerpackage:89
  assign n11949 = bus_din[3];
  // registerpackage:89
  assign n11950 = bus_din[4];
  // registerpackage:89
  assign n11951 = bus_din[5];
  // registerpackage:89
  assign n11952 = bus_din[6];
  // registerpackage:89
  assign n11953 = bus_din[7];
  // registerpackage:87
  assign n11956 = n11945 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n11957 = {n11953, n11952, n11951, n11950, n11949, n11948, n11947, n11946};
  // registerpackage:87
  assign n11958 = n11945 ? n11957 : dout_buffer;
  // registerpackage:81
  assign n11960 = bus_rst ? 1'b0 : n11956;
  // registerpackage:81
  assign n11963 = bus_rst ? 8'b00000000 : n11958;
  // registerpackage:102
  assign n11967 = din[0];
  // registerpackage:102
  assign n11968 = bus_adr == adri;
  // registerpackage:102
  assign n11969 = n11968 ? n11967 : 1'b0;
  // registerpackage:102
  assign n11971 = din[1];
  // registerpackage:102
  assign n11972 = bus_adr == adri;
  // registerpackage:102
  assign n11973 = n11972 ? n11971 : 1'b0;
  // registerpackage:102
  assign n11975 = din[2];
  // registerpackage:102
  assign n11976 = bus_adr == adri;
  // registerpackage:102
  assign n11977 = n11976 ? n11975 : 1'b0;
  // registerpackage:102
  assign n11979 = din[3];
  // registerpackage:102
  assign n11980 = bus_adr == adri;
  // registerpackage:102
  assign n11981 = n11980 ? n11979 : 1'b0;
  // registerpackage:102
  assign n11983 = din[4];
  // registerpackage:102
  assign n11984 = bus_adr == adri;
  // registerpackage:102
  assign n11985 = n11984 ? n11983 : 1'b0;
  // registerpackage:102
  assign n11987 = din[5];
  // registerpackage:102
  assign n11988 = bus_adr == adri;
  // registerpackage:102
  assign n11989 = n11988 ? n11987 : 1'b0;
  // registerpackage:102
  assign n11991 = din[6];
  // registerpackage:102
  assign n11992 = bus_adr == adri;
  // registerpackage:102
  assign n11993 = n11992 ? n11991 : 1'b0;
  // registerpackage:102
  assign n11995 = din[7];
  // registerpackage:102
  assign n11996 = bus_adr == adri;
  // registerpackage:102
  assign n11997 = n11996 ? n11995 : 1'b0;
  // registerpackage:58
  assign n11999 = {n11997, n11993, n11989, n11985, n11981, n11977, n11973, n11969};
  // registerpackage:77
  always @(posedge clk)
    n12000 <= n11960;
  initial
    n12000 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n12001 <= n11963;
  initial
    n12001 = 8'b00000000;
endmodule

module lynx_ereg_0_0292df7a7c
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n9849;
  wire n9850;
  wire n9851;
  wire n9852;
  wire n9853;
  wire n9854;
  wire n9855;
  wire n9856;
  wire n9857;
  wire n9858;
  wire n9861;
  wire [7:0] n9862;
  wire [7:0] n9863;
  wire n9865;
  wire [7:0] n9868;
  wire n9872;
  wire n9873;
  wire n9874;
  wire n9876;
  wire n9877;
  wire n9878;
  wire n9880;
  wire n9881;
  wire n9882;
  wire n9884;
  wire n9885;
  wire n9886;
  wire n9888;
  wire n9889;
  wire n9890;
  wire n9892;
  wire n9893;
  wire n9894;
  wire n9896;
  wire n9897;
  wire n9898;
  wire n9900;
  wire n9901;
  wire n9902;
  wire [7:0] n9904;
  reg n9905;
  reg [7:0] n9906;
  assign bus_dout = n9904; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n9905; //(module output)
  // registerpackage:67
  assign dout_buffer = n9906;
  // registerpackage:69
  assign adri = 9'b110000001;
  // registerpackage:87
  assign n9849 = bus_adr == adri;
  // registerpackage:87
  assign n9850 = bus_wren & n9849;
  // registerpackage:89
  assign n9851 = bus_din[0];
  // registerpackage:89
  assign n9852 = bus_din[1];
  // registerpackage:89
  assign n9853 = bus_din[2];
  // registerpackage:89
  assign n9854 = bus_din[3];
  // registerpackage:89
  assign n9855 = bus_din[4];
  // registerpackage:89
  assign n9856 = bus_din[5];
  // registerpackage:89
  assign n9857 = bus_din[6];
  // registerpackage:89
  assign n9858 = bus_din[7];
  // registerpackage:87
  assign n9861 = n9850 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n9862 = {n9858, n9857, n9856, n9855, n9854, n9853, n9852, n9851};
  // registerpackage:87
  assign n9863 = n9850 ? n9862 : dout_buffer;
  // registerpackage:81
  assign n9865 = bus_rst ? 1'b0 : n9861;
  // registerpackage:81
  assign n9868 = bus_rst ? 8'b00000000 : n9863;
  // registerpackage:102
  assign n9872 = din[0];
  // registerpackage:102
  assign n9873 = bus_adr == adri;
  // registerpackage:102
  assign n9874 = n9873 ? n9872 : 1'b0;
  // registerpackage:102
  assign n9876 = din[1];
  // registerpackage:102
  assign n9877 = bus_adr == adri;
  // registerpackage:102
  assign n9878 = n9877 ? n9876 : 1'b0;
  // registerpackage:102
  assign n9880 = din[2];
  // registerpackage:102
  assign n9881 = bus_adr == adri;
  // registerpackage:102
  assign n9882 = n9881 ? n9880 : 1'b0;
  // registerpackage:102
  assign n9884 = din[3];
  // registerpackage:102
  assign n9885 = bus_adr == adri;
  // registerpackage:102
  assign n9886 = n9885 ? n9884 : 1'b0;
  // registerpackage:102
  assign n9888 = din[4];
  // registerpackage:102
  assign n9889 = bus_adr == adri;
  // registerpackage:102
  assign n9890 = n9889 ? n9888 : 1'b0;
  // registerpackage:102
  assign n9892 = din[5];
  // registerpackage:102
  assign n9893 = bus_adr == adri;
  // registerpackage:102
  assign n9894 = n9893 ? n9892 : 1'b0;
  // registerpackage:102
  assign n9896 = din[6];
  // registerpackage:102
  assign n9897 = bus_adr == adri;
  // registerpackage:102
  assign n9898 = n9897 ? n9896 : 1'b0;
  // registerpackage:102
  assign n9900 = din[7];
  // registerpackage:102
  assign n9901 = bus_adr == adri;
  // registerpackage:102
  assign n9902 = n9901 ? n9900 : 1'b0;
  // registerpackage:58
  assign n9904 = {n9902, n9898, n9894, n9890, n9886, n9882, n9878, n9874};
  // registerpackage:77
  always @(posedge clk)
    n9905 <= n9865;
  initial
    n9905 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n9906 <= n9868;
  initial
    n9906 = 8'b00000000;
endmodule

module lynx_ereg_0_e99c6f2f87
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n9781;
  wire n9782;
  wire n9783;
  wire n9784;
  wire n9785;
  wire n9786;
  wire n9787;
  wire n9788;
  wire n9789;
  wire n9790;
  wire n9793;
  wire [7:0] n9794;
  wire [7:0] n9795;
  wire n9797;
  wire [7:0] n9800;
  wire n9804;
  wire n9805;
  wire n9806;
  wire n9808;
  wire n9809;
  wire n9810;
  wire n9812;
  wire n9813;
  wire n9814;
  wire n9816;
  wire n9817;
  wire n9818;
  wire n9820;
  wire n9821;
  wire n9822;
  wire n9824;
  wire n9825;
  wire n9826;
  wire n9828;
  wire n9829;
  wire n9830;
  wire n9832;
  wire n9833;
  wire n9834;
  wire [7:0] n9836;
  reg n9837;
  reg [7:0] n9838;
  assign bus_dout = n9836; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n9837; //(module output)
  // registerpackage:67
  assign dout_buffer = n9838;
  // registerpackage:69
  assign adri = 9'b110000000;
  // registerpackage:87
  assign n9781 = bus_adr == adri;
  // registerpackage:87
  assign n9782 = bus_wren & n9781;
  // registerpackage:89
  assign n9783 = bus_din[0];
  // registerpackage:89
  assign n9784 = bus_din[1];
  // registerpackage:89
  assign n9785 = bus_din[2];
  // registerpackage:89
  assign n9786 = bus_din[3];
  // registerpackage:89
  assign n9787 = bus_din[4];
  // registerpackage:89
  assign n9788 = bus_din[5];
  // registerpackage:89
  assign n9789 = bus_din[6];
  // registerpackage:89
  assign n9790 = bus_din[7];
  // registerpackage:87
  assign n9793 = n9782 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n9794 = {n9790, n9789, n9788, n9787, n9786, n9785, n9784, n9783};
  // registerpackage:87
  assign n9795 = n9782 ? n9794 : dout_buffer;
  // registerpackage:81
  assign n9797 = bus_rst ? 1'b0 : n9793;
  // registerpackage:81
  assign n9800 = bus_rst ? 8'b00000000 : n9795;
  // registerpackage:102
  assign n9804 = din[0];
  // registerpackage:102
  assign n9805 = bus_adr == adri;
  // registerpackage:102
  assign n9806 = n9805 ? n9804 : 1'b0;
  // registerpackage:102
  assign n9808 = din[1];
  // registerpackage:102
  assign n9809 = bus_adr == adri;
  // registerpackage:102
  assign n9810 = n9809 ? n9808 : 1'b0;
  // registerpackage:102
  assign n9812 = din[2];
  // registerpackage:102
  assign n9813 = bus_adr == adri;
  // registerpackage:102
  assign n9814 = n9813 ? n9812 : 1'b0;
  // registerpackage:102
  assign n9816 = din[3];
  // registerpackage:102
  assign n9817 = bus_adr == adri;
  // registerpackage:102
  assign n9818 = n9817 ? n9816 : 1'b0;
  // registerpackage:102
  assign n9820 = din[4];
  // registerpackage:102
  assign n9821 = bus_adr == adri;
  // registerpackage:102
  assign n9822 = n9821 ? n9820 : 1'b0;
  // registerpackage:102
  assign n9824 = din[5];
  // registerpackage:102
  assign n9825 = bus_adr == adri;
  // registerpackage:102
  assign n9826 = n9825 ? n9824 : 1'b0;
  // registerpackage:102
  assign n9828 = din[6];
  // registerpackage:102
  assign n9829 = bus_adr == adri;
  // registerpackage:102
  assign n9830 = n9829 ? n9828 : 1'b0;
  // registerpackage:102
  assign n9832 = din[7];
  // registerpackage:102
  assign n9833 = bus_adr == adri;
  // registerpackage:102
  assign n9834 = n9833 ? n9832 : 1'b0;
  // registerpackage:58
  assign n9836 = {n9834, n9830, n9826, n9822, n9818, n9814, n9810, n9806};
  // registerpackage:77
  always @(posedge clk)
    n9837 <= n9797;
  initial
    n9837 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n9838 <= n9800;
  initial
    n9838 = 8'b00000000;
endmodule

module lynx_ereg_0_2df145e946
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n9599;
  wire n9600;
  wire n9601;
  wire n9602;
  wire n9603;
  wire n9604;
  wire n9605;
  wire n9606;
  wire n9607;
  wire n9608;
  wire n9611;
  wire [7:0] n9612;
  wire [7:0] n9613;
  wire n9615;
  wire [7:0] n9618;
  wire n9622;
  wire n9623;
  wire n9624;
  wire n9626;
  wire n9627;
  wire n9628;
  wire n9630;
  wire n9631;
  wire n9632;
  wire n9634;
  wire n9635;
  wire n9636;
  wire n9638;
  wire n9639;
  wire n9640;
  wire n9642;
  wire n9643;
  wire n9644;
  wire n9646;
  wire n9647;
  wire n9648;
  wire n9650;
  wire n9651;
  wire n9652;
  wire [7:0] n9654;
  reg n9655;
  reg [7:0] n9656;
  assign bus_dout = n9654; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n9655; //(module output)
  // registerpackage:67
  assign dout_buffer = n9656;
  // registerpackage:69
  assign adri = 9'b110000110;
  // registerpackage:87
  assign n9599 = bus_adr == adri;
  // registerpackage:87
  assign n9600 = bus_wren & n9599;
  // registerpackage:89
  assign n9601 = bus_din[0];
  // registerpackage:89
  assign n9602 = bus_din[1];
  // registerpackage:89
  assign n9603 = bus_din[2];
  // registerpackage:89
  assign n9604 = bus_din[3];
  // registerpackage:89
  assign n9605 = bus_din[4];
  // registerpackage:89
  assign n9606 = bus_din[5];
  // registerpackage:89
  assign n9607 = bus_din[6];
  // registerpackage:89
  assign n9608 = bus_din[7];
  // registerpackage:87
  assign n9611 = n9600 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n9612 = {n9608, n9607, n9606, n9605, n9604, n9603, n9602, n9601};
  // registerpackage:87
  assign n9613 = n9600 ? n9612 : dout_buffer;
  // registerpackage:81
  assign n9615 = bus_rst ? 1'b0 : n9611;
  // registerpackage:81
  assign n9618 = bus_rst ? 8'b10000000 : n9613;
  // registerpackage:102
  assign n9622 = din[0];
  // registerpackage:102
  assign n9623 = bus_adr == adri;
  // registerpackage:102
  assign n9624 = n9623 ? n9622 : 1'b0;
  // registerpackage:102
  assign n9626 = din[1];
  // registerpackage:102
  assign n9627 = bus_adr == adri;
  // registerpackage:102
  assign n9628 = n9627 ? n9626 : 1'b0;
  // registerpackage:102
  assign n9630 = din[2];
  // registerpackage:102
  assign n9631 = bus_adr == adri;
  // registerpackage:102
  assign n9632 = n9631 ? n9630 : 1'b0;
  // registerpackage:102
  assign n9634 = din[3];
  // registerpackage:102
  assign n9635 = bus_adr == adri;
  // registerpackage:102
  assign n9636 = n9635 ? n9634 : 1'b0;
  // registerpackage:102
  assign n9638 = din[4];
  // registerpackage:102
  assign n9639 = bus_adr == adri;
  // registerpackage:102
  assign n9640 = n9639 ? n9638 : 1'b0;
  // registerpackage:102
  assign n9642 = din[5];
  // registerpackage:102
  assign n9643 = bus_adr == adri;
  // registerpackage:102
  assign n9644 = n9643 ? n9642 : 1'b0;
  // registerpackage:102
  assign n9646 = din[6];
  // registerpackage:102
  assign n9647 = bus_adr == adri;
  // registerpackage:102
  assign n9648 = n9647 ? n9646 : 1'b0;
  // registerpackage:102
  assign n9650 = din[7];
  // registerpackage:102
  assign n9651 = bus_adr == adri;
  // registerpackage:102
  assign n9652 = n9651 ? n9650 : 1'b0;
  // registerpackage:58
  assign n9654 = {n9652, n9648, n9644, n9640, n9636, n9632, n9628, n9624};
  // registerpackage:77
  always @(posedge clk)
    n9655 <= n9615;
  initial
    n9655 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n9656 <= n9618;
  initial
    n9656 = 8'b10000000;
endmodule

module lynx_ereg_0_de8e8cc83f
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n9531;
  wire n9532;
  wire n9533;
  wire n9534;
  wire n9535;
  wire n9536;
  wire n9537;
  wire n9538;
  wire n9539;
  wire n9540;
  wire n9543;
  wire [7:0] n9544;
  wire [7:0] n9545;
  wire n9547;
  wire [7:0] n9550;
  wire n9554;
  wire n9555;
  wire n9556;
  wire n9558;
  wire n9559;
  wire n9560;
  wire n9562;
  wire n9563;
  wire n9564;
  wire n9566;
  wire n9567;
  wire n9568;
  wire n9570;
  wire n9571;
  wire n9572;
  wire n9574;
  wire n9575;
  wire n9576;
  wire n9578;
  wire n9579;
  wire n9580;
  wire n9582;
  wire n9583;
  wire n9584;
  wire [7:0] n9586;
  reg n9587;
  reg [7:0] n9588;
  assign bus_dout = n9586; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n9587; //(module output)
  // registerpackage:67
  assign dout_buffer = n9588;
  // registerpackage:69
  assign adri = 9'b010001001;
  // registerpackage:87
  assign n9531 = bus_adr == adri;
  // registerpackage:87
  assign n9532 = bus_wren & n9531;
  // registerpackage:89
  assign n9533 = bus_din[0];
  // registerpackage:89
  assign n9534 = bus_din[1];
  // registerpackage:89
  assign n9535 = bus_din[2];
  // registerpackage:89
  assign n9536 = bus_din[3];
  // registerpackage:89
  assign n9537 = bus_din[4];
  // registerpackage:89
  assign n9538 = bus_din[5];
  // registerpackage:89
  assign n9539 = bus_din[6];
  // registerpackage:89
  assign n9540 = bus_din[7];
  // registerpackage:87
  assign n9543 = n9532 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n9544 = {n9540, n9539, n9538, n9537, n9536, n9535, n9534, n9533};
  // registerpackage:87
  assign n9545 = n9532 ? n9544 : dout_buffer;
  // registerpackage:81
  assign n9547 = bus_rst ? 1'b0 : n9543;
  // registerpackage:81
  assign n9550 = bus_rst ? 8'b00000000 : n9545;
  // registerpackage:102
  assign n9554 = din[0];
  // registerpackage:102
  assign n9555 = bus_adr == adri;
  // registerpackage:102
  assign n9556 = n9555 ? n9554 : 1'b0;
  // registerpackage:102
  assign n9558 = din[1];
  // registerpackage:102
  assign n9559 = bus_adr == adri;
  // registerpackage:102
  assign n9560 = n9559 ? n9558 : 1'b0;
  // registerpackage:102
  assign n9562 = din[2];
  // registerpackage:102
  assign n9563 = bus_adr == adri;
  // registerpackage:102
  assign n9564 = n9563 ? n9562 : 1'b0;
  // registerpackage:102
  assign n9566 = din[3];
  // registerpackage:102
  assign n9567 = bus_adr == adri;
  // registerpackage:102
  assign n9568 = n9567 ? n9566 : 1'b0;
  // registerpackage:102
  assign n9570 = din[4];
  // registerpackage:102
  assign n9571 = bus_adr == adri;
  // registerpackage:102
  assign n9572 = n9571 ? n9570 : 1'b0;
  // registerpackage:102
  assign n9574 = din[5];
  // registerpackage:102
  assign n9575 = bus_adr == adri;
  // registerpackage:102
  assign n9576 = n9575 ? n9574 : 1'b0;
  // registerpackage:102
  assign n9578 = din[6];
  // registerpackage:102
  assign n9579 = bus_adr == adri;
  // registerpackage:102
  assign n9580 = n9579 ? n9578 : 1'b0;
  // registerpackage:102
  assign n9582 = din[7];
  // registerpackage:102
  assign n9583 = bus_adr == adri;
  // registerpackage:102
  assign n9584 = n9583 ? n9582 : 1'b0;
  // registerpackage:58
  assign n9586 = {n9584, n9580, n9576, n9572, n9568, n9564, n9560, n9556};
  // registerpackage:77
  always @(posedge clk)
    n9587 <= n9547;
  initial
    n9587 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n9588 <= n9550;
  initial
    n9588 = 8'b00000000;
endmodule

module lynx_ereg_0_af55ae719f
  (input  clk,
   input  [7:0] bus_din,
   input  [8:0] bus_adr,
   input  bus_wren,
   input  bus_rst,
   output [7:0] bus_dout,
   input  [7:0] din,
   output [7:0] dout,
   output written);
  wire [7:0] dout_buffer;
  wire [8:0] adri;
  wire n9463;
  wire n9464;
  wire n9465;
  wire n9466;
  wire n9467;
  wire n9468;
  wire n9469;
  wire n9470;
  wire n9471;
  wire n9472;
  wire n9475;
  wire [7:0] n9476;
  wire [7:0] n9477;
  wire n9479;
  wire [7:0] n9482;
  wire n9486;
  wire n9487;
  wire n9488;
  wire n9490;
  wire n9491;
  wire n9492;
  wire n9494;
  wire n9495;
  wire n9496;
  wire n9498;
  wire n9499;
  wire n9500;
  wire n9502;
  wire n9503;
  wire n9504;
  wire n9506;
  wire n9507;
  wire n9508;
  wire n9510;
  wire n9511;
  wire n9512;
  wire n9514;
  wire n9515;
  wire n9516;
  wire [7:0] n9518;
  reg n9519;
  reg [7:0] n9520;
  assign bus_dout = n9518; //(module output)
  assign dout = dout_buffer; //(module output)
  assign written = n9519; //(module output)
  // registerpackage:67
  assign dout_buffer = n9520;
  // registerpackage:69
  assign adri = 9'b010001000;
  // registerpackage:87
  assign n9463 = bus_adr == adri;
  // registerpackage:87
  assign n9464 = bus_wren & n9463;
  // registerpackage:89
  assign n9465 = bus_din[0];
  // registerpackage:89
  assign n9466 = bus_din[1];
  // registerpackage:89
  assign n9467 = bus_din[2];
  // registerpackage:89
  assign n9468 = bus_din[3];
  // registerpackage:89
  assign n9469 = bus_din[4];
  // registerpackage:89
  assign n9470 = bus_din[5];
  // registerpackage:89
  assign n9471 = bus_din[6];
  // registerpackage:89
  assign n9472 = bus_din[7];
  // registerpackage:87
  assign n9475 = n9464 ? 1'b1 : 1'b0;
  // registerpackage:87
  assign n9476 = {n9472, n9471, n9470, n9469, n9468, n9467, n9466, n9465};
  // registerpackage:87
  assign n9477 = n9464 ? n9476 : dout_buffer;
  // registerpackage:81
  assign n9479 = bus_rst ? 1'b0 : n9475;
  // registerpackage:81
  assign n9482 = bus_rst ? 8'b00000001 : n9477;
  // registerpackage:102
  assign n9486 = din[0];
  // registerpackage:102
  assign n9487 = bus_adr == adri;
  // registerpackage:102
  assign n9488 = n9487 ? n9486 : 1'b0;
  // registerpackage:102
  assign n9490 = din[1];
  // registerpackage:102
  assign n9491 = bus_adr == adri;
  // registerpackage:102
  assign n9492 = n9491 ? n9490 : 1'b0;
  // registerpackage:102
  assign n9494 = din[2];
  // registerpackage:102
  assign n9495 = bus_adr == adri;
  // registerpackage:102
  assign n9496 = n9495 ? n9494 : 1'b0;
  // registerpackage:102
  assign n9498 = din[3];
  // registerpackage:102
  assign n9499 = bus_adr == adri;
  // registerpackage:102
  assign n9500 = n9499 ? n9498 : 1'b0;
  // registerpackage:102
  assign n9502 = din[4];
  // registerpackage:102
  assign n9503 = bus_adr == adri;
  // registerpackage:102
  assign n9504 = n9503 ? n9502 : 1'b0;
  // registerpackage:102
  assign n9506 = din[5];
  // registerpackage:102
  assign n9507 = bus_adr == adri;
  // registerpackage:102
  assign n9508 = n9507 ? n9506 : 1'b0;
  // registerpackage:102
  assign n9510 = din[6];
  // registerpackage:102
  assign n9511 = bus_adr == adri;
  // registerpackage:102
  assign n9512 = n9511 ? n9510 : 1'b0;
  // registerpackage:102
  assign n9514 = din[7];
  // registerpackage:102
  assign n9515 = bus_adr == adri;
  // registerpackage:102
  assign n9516 = n9515 ? n9514 : 1'b0;
  // registerpackage:58
  assign n9518 = {n9516, n9512, n9508, n9504, n9500, n9496, n9492, n9488};
  // registerpackage:77
  always @(posedge clk)
    n9519 <= n9479;
  initial
    n9519 = 1'b0;
  // registerpackage:77
  always @(posedge clk)
    n9520 <= n9482;
  initial
    n9520 = 8'b00000001;
endmodule
