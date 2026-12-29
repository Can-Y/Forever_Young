// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module registermemory_Brtl
  (input  clk,
   input  reset,
   input  [3:0] addr,
   input  wr,
   input  [23:0] idata,
   output [23:0] odata,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  (* ramstyle="logic" *) wire [215:0] regs_array;
  wire [31:0] ss_local_data;
  wire ss_mem_active;
  wire [3:0] ss_mem_index;
  wire ss_mem_ready;
  wire [23:0] ss_mem_vector;
  wire [3:0] n22060_init_state;
  wire [31:0] n22064;
  wire n22066;
  wire n22069;
  wire n22071;
  wire [31:0] n22072;
  wire n22074;
  wire [3:0] n22076;
  wire [31:0] n22080;
  wire [31:0] n22082;
  wire [3:0] n22083;
  wire [3:0] n22086;
  wire [215:0] n22089;
  wire [215:0] n22090;
  wire n22092;
  wire [3:0] n22094;
  wire [7:0] n22096;
  wire [9:0] n22098;
  wire [13:0] n22099;
  wire [23:0] n22100;
  wire [215:0] n22102;
  wire [215:0] n22103;
  wire n22104;
  wire [3:0] n22106;
  wire [3:0] n22111;
  wire [23:0] n22114;
  wire [31:0] n22127;
  wire n22129;
  wire n22130;
  wire [31:0] n22131;
  wire n22133;
  wire n22134;
  wire n22135;
  wire [31:0] n22137;
  wire [31:0] n22139;
  wire [3:0] n22140;
  wire [31:0] n22141;
  wire n22143;
  wire [31:0] n22144;
  wire n22146;
  wire n22147;
  wire [3:0] n22148;
  wire [7:0] n22150;
  wire [17:0] n22152;
  wire [13:0] n22153;
  wire [31:0] n22154;
  wire [31:0] n22155;
  wire n22157;
  wire [23:0] n22158;
  reg [23:0] n22159;
  wire n22160;
  wire [215:0] n22161;
  reg [215:0] n22162;
  reg n22163;
  wire [3:0] n22164;
  reg [3:0] n22165;
  wire n22166;
  wire n22167;
  wire n22168;
  wire n22169;
  wire n22170;
  wire n22171;
  wire n22172;
  wire n22173;
  wire n22174;
  wire n22175;
  wire n22176;
  wire n22177;
  wire n22178;
  wire n22179;
  wire n22180;
  wire n22181;
  wire n22182;
  wire n22183;
  wire n22184;
  wire n22185;
  wire n22186;
  wire n22187;
  wire n22188;
  wire n22189;
  wire n22190;
  wire [23:0] n22191;
  wire [23:0] n22192;
  wire [23:0] n22193;
  wire [23:0] n22194;
  wire [23:0] n22195;
  wire [23:0] n22196;
  wire [23:0] n22197;
  wire [23:0] n22198;
  wire [23:0] n22199;
  wire [23:0] n22200;
  wire [23:0] n22201;
  wire [23:0] n22202;
  wire [23:0] n22203;
  wire [23:0] n22204;
  wire [23:0] n22205;
  wire [23:0] n22206;
  wire [23:0] n22207;
  wire [23:0] n22208;
  wire [215:0] n22209;
  wire n22210;
  wire n22211;
  wire n22212;
  wire n22213;
  wire n22214;
  wire n22215;
  wire n22216;
  wire n22217;
  wire n22218;
  wire n22219;
  wire n22220;
  wire n22221;
  wire n22222;
  wire n22223;
  wire n22224;
  wire n22225;
  wire n22226;
  wire n22227;
  wire n22228;
  wire n22229;
  wire n22230;
  wire n22231;
  wire n22232;
  wire n22233;
  wire n22234;
  wire [23:0] n22235;
  wire [23:0] n22236;
  wire [23:0] n22237;
  wire [23:0] n22238;
  wire [23:0] n22239;
  wire [23:0] n22240;
  wire [23:0] n22241;
  wire [23:0] n22242;
  wire [23:0] n22243;
  wire [23:0] n22244;
  wire [23:0] n22245;
  wire [23:0] n22246;
  wire [23:0] n22247;
  wire [23:0] n22248;
  wire [23:0] n22249;
  wire [23:0] n22250;
  wire [23:0] n22251;
  wire [23:0] n22252;
  wire [215:0] n22253;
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
  wire n22264;
  wire n22265;
  wire n22266;
  wire n22267;
  wire n22268;
  wire n22269;
  wire n22270;
  wire n22271;
  wire n22272;
  wire n22273;
  wire n22274;
  wire n22275;
  wire n22276;
  wire n22277;
  wire n22278;
  wire [23:0] n22279;
  wire [23:0] n22280;
  wire [23:0] n22281;
  wire [23:0] n22282;
  wire [23:0] n22283;
  wire [23:0] n22284;
  wire [23:0] n22285;
  wire [23:0] n22286;
  wire [23:0] n22287;
  wire [23:0] n22288;
  wire [23:0] n22289;
  wire [23:0] n22290;
  wire [23:0] n22291;
  wire [23:0] n22292;
  wire [23:0] n22293;
  wire [23:0] n22294;
  wire [23:0] n22295;
  wire [23:0] n22296;
  wire [215:0] n22297;
  wire [383:0] n22299;
  wire [23:0] n22300;
  wire [383:0] n22302;
  wire [23:0] n22303;
  assign odata = n22159; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = ss_mem_ready; //(module output)
  // upstream/rtl/VM2413/registermemory:64
  assign regs_array = n22162; // (signal)
  // upstream/rtl/VM2413/registermemory:68
  assign ss_local_data = n22155;
  // upstream/rtl/VM2413/registermemory:69
  assign ss_mem_active = n22135; // (signal)
  // upstream/rtl/VM2413/registermemory:70
  assign ss_mem_index = n22148; // (signal)
  // upstream/rtl/VM2413/registermemory:71
  assign ss_mem_ready = n22163;
  initial
    n22163 = 1'b0;
  // upstream/rtl/VM2413/registermemory:72
  assign ss_mem_vector = n22159; // (signal)
  // upstream/rtl/VM2413/registermemory:76
  assign n22060_init_state = n22165;
  initial
    n22165 = 4'b0000;
  // upstream/rtl/VM2413/registermemory:82
  assign n22064 = {28'b0, n22060_init_state};  // uext
  // upstream/rtl/VM2413/registermemory:82
  assign n22066 = n22064 == 32'b00000000000000000000000000001001;
  // upstream/rtl/VM2413/registermemory:82
  assign n22069 = n22066 ? 1'b1 : 1'b0;
  // upstream/rtl/VM2413/registermemory:83
  assign n22071 = ~ss_hold;
  // upstream/rtl/VM2413/registermemory:84
  assign n22072 = {28'b0, n22060_init_state};  // uext
  // upstream/rtl/VM2413/registermemory:84
  assign n22074 = n22072 != 32'b00000000000000000000000000001001;
  // upstream/rtl/VM2413/registermemory:86
  assign n22076 = 4'b1000 - n22060_init_state;
  // upstream/rtl/VM2413/registermemory:87
  assign n22080 = {28'b0, n22060_init_state};  // uext
  // upstream/rtl/VM2413/registermemory:87
  assign n22082 = n22080 + 32'b00000000000000000000000000000001;
  // upstream/rtl/VM2413/registermemory:87
  assign n22083 = n22082[3:0];  // trunc
  // upstream/rtl/VM2413/registermemory:90
  assign n22086 = 4'b1000 - addr;
  // upstream/rtl/VM2413/registermemory:88
  assign n22089 = wr ? n22253 : regs_array;
  // upstream/rtl/VM2413/registermemory:84
  assign n22090 = n22074 ? n22209 : n22089;
  // upstream/rtl/VM2413/registermemory:94
  assign n22092 = ss_mem_active & ss_write;
  // upstream/rtl/VM2413/registermemory:95
  assign n22094 = 4'b1000 - ss_mem_index;
  // upstream/rtl/VM2413/registermemory:95
  assign n22096 = ss_wdata[21:14]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22098 = {n22096, 2'b00};
  // upstream/rtl/VM2413/registermemory:95
  assign n22099 = ss_wdata[13:0]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22100 = {n22098, n22099};
  // upstream/rtl/VM2413/registermemory:94
  assign n22102 = n22092 ? n22297 : regs_array;
  // upstream/rtl/VM2413/registermemory:83
  assign n22103 = n22071 ? n22090 : n22102;
  // upstream/rtl/VM2413/registermemory:83
  assign n22104 = n22074 & n22071;
  // upstream/rtl/VM2413/registermemory:97
  assign n22106 = 4'b1000 - ss_mem_index;
  // upstream/rtl/VM2413/registermemory:97
  assign n22111 = 4'b1000 - addr;
  // upstream/rtl/VM2413/registermemory:97
  assign n22114 = ss_mem_active ? n22300 : n22303;
  // upstream/rtl/VM2413/registermemory:100
  assign n22127 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/registermemory:100
  assign n22129 = $signed(n22127) >= $signed(32'b00000000000000000000000000000000);
  // upstream/rtl/VM2413/registermemory:100
  assign n22130 = n22129 & ss_hold;
  // upstream/rtl/VM2413/registermemory:100
  assign n22131 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/registermemory:100
  assign n22133 = $signed(n22131) <= $signed(32'b00000000000000000000000000001000);
  // upstream/rtl/VM2413/registermemory:100
  assign n22134 = n22133 & n22130;
  // upstream/rtl/VM2413/registermemory:100
  assign n22135 = n22134 ? 1'b1 : 1'b0;
  // upstream/rtl/VM2413/registermemory:101
  assign n22137 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/registermemory:101
  assign n22139 = n22137 - 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/registermemory:101
  assign n22140 = n22139[3:0];  // trunc
  // upstream/rtl/VM2413/registermemory:101
  assign n22141 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/registermemory:101
  assign n22143 = $signed(n22141) >= $signed(32'b00000000000000000000000000000000);
  // upstream/rtl/VM2413/registermemory:101
  assign n22144 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/registermemory:101
  assign n22146 = $signed(n22144) <= $signed(32'b00000000000000000000000000001000);
  // upstream/rtl/VM2413/registermemory:101
  assign n22147 = n22146 & n22143;
  // upstream/rtl/VM2413/registermemory:101
  assign n22148 = n22147 ? n22140 : 4'b0000;
  // upstream/rtl/VM2413/registermemory:103
  assign n22150 = ss_mem_vector[23:16]; // extract
  // upstream/rtl/VM2413/registermemory:103
  assign n22152 = {10'b0000000000, n22150};
  // upstream/rtl/VM2413/registermemory:103
  assign n22153 = ss_mem_vector[13:0]; // extract
  // upstream/rtl/VM2413/registermemory:103
  assign n22154 = {n22152, n22153};
  // upstream/rtl/VM2413/registermemory:103
  assign n22155 = ss_mem_active ? n22154 : 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/registermemory:48
  assign n22157 = ~reset;
  // upstream/rtl/VM2413/registermemory:81
  assign n22158 = n22157 ? n22114 : n22159;
  // upstream/rtl/VM2413/registermemory:81
  always @(posedge clk)
    n22159 <= n22158;
  // upstream/rtl/VM2413/registermemory:64
  assign n22160 = ~reset;
  // upstream/rtl/VM2413/registermemory:81
  assign n22161 = n22160 ? n22103 : regs_array;
  // upstream/rtl/VM2413/registermemory:81
  always @(posedge clk)
    n22162 <= n22161;
  // upstream/rtl/VM2413/registermemory:81
  always @(posedge clk or posedge reset)
    if (reset)
      n22163 <= 1'b0;
    else
      n22163 <= n22069;
  // upstream/rtl/VM2413/registermemory:81
  assign n22164 = n22104 ? n22083 : n22060_init_state;
  // upstream/rtl/VM2413/registermemory:81
  always @(posedge clk or posedge reset)
    if (reset)
      n22165 <= 4'b0000;
    else
      n22165 <= n22164;
  // upstream/rtl/VM2413/registermemory:86
  assign n22166 = n22076[3]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22167 = ~n22166;
  // upstream/rtl/VM2413/registermemory:86
  assign n22168 = n22076[2]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22169 = ~n22168;
  // upstream/rtl/VM2413/registermemory:86
  assign n22170 = n22167 & n22169;
  // upstream/rtl/VM2413/registermemory:86
  assign n22171 = n22167 & n22168;
  // upstream/rtl/VM2413/registermemory:86
  assign n22172 = n22166 & n22169;
  // upstream/rtl/VM2413/registermemory:86
  assign n22173 = n22076[1]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22174 = ~n22173;
  // upstream/rtl/VM2413/registermemory:86
  assign n22175 = n22170 & n22174;
  // upstream/rtl/VM2413/registermemory:86
  assign n22176 = n22170 & n22173;
  // upstream/rtl/VM2413/registermemory:86
  assign n22177 = n22171 & n22174;
  // upstream/rtl/VM2413/registermemory:86
  assign n22178 = n22171 & n22173;
  // upstream/rtl/VM2413/registermemory:86
  assign n22179 = n22172 & n22174;
  // upstream/rtl/VM2413/registermemory:86
  assign n22180 = n22076[0]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22181 = ~n22180;
  // upstream/rtl/VM2413/registermemory:86
  assign n22182 = n22175 & n22181;
  // upstream/rtl/VM2413/registermemory:86
  assign n22183 = n22175 & n22180;
  // upstream/rtl/VM2413/registermemory:86
  assign n22184 = n22176 & n22181;
  // upstream/rtl/VM2413/registermemory:86
  assign n22185 = n22176 & n22180;
  // upstream/rtl/VM2413/registermemory:86
  assign n22186 = n22177 & n22181;
  // upstream/rtl/VM2413/registermemory:86
  assign n22187 = n22177 & n22180;
  // upstream/rtl/VM2413/registermemory:86
  assign n22188 = n22178 & n22181;
  // upstream/rtl/VM2413/registermemory:86
  assign n22189 = n22178 & n22180;
  // upstream/rtl/VM2413/registermemory:86
  assign n22190 = n22179 & n22181;
  // upstream/rtl/VM2413/registermemory:86
  assign n22191 = regs_array[23:0]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22192 = n22182 ? 24'b000000000000000000000000 : n22191;
  // upstream/rtl/VM2413/registermemory:86
  assign n22193 = regs_array[47:24]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22194 = n22183 ? 24'b000000000000000000000000 : n22193;
  // upstream/rtl/VM2413/registermemory:86
  assign n22195 = regs_array[71:48]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22196 = n22184 ? 24'b000000000000000000000000 : n22195;
  // upstream/rtl/VM2413/registermemory:86
  assign n22197 = regs_array[95:72]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22198 = n22185 ? 24'b000000000000000000000000 : n22197;
  // upstream/rtl/VM2413/registermemory:86
  assign n22199 = regs_array[119:96]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22200 = n22186 ? 24'b000000000000000000000000 : n22199;
  // upstream/rtl/VM2413/registermemory:86
  assign n22201 = regs_array[143:120]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22202 = n22187 ? 24'b000000000000000000000000 : n22201;
  // upstream/rtl/VM2413/registermemory:86
  assign n22203 = regs_array[167:144]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22204 = n22188 ? 24'b000000000000000000000000 : n22203;
  // upstream/rtl/VM2413/registermemory:86
  assign n22205 = regs_array[191:168]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22206 = n22189 ? 24'b000000000000000000000000 : n22205;
  // upstream/rtl/VM2413/registermemory:86
  assign n22207 = regs_array[215:192]; // extract
  // upstream/rtl/VM2413/registermemory:86
  assign n22208 = n22190 ? 24'b000000000000000000000000 : n22207;
  // upstream/rtl/VM2413/registermemory:86
  assign n22209 = {n22208, n22206, n22204, n22202, n22200, n22198, n22196, n22194, n22192};
  // upstream/rtl/VM2413/registermemory:90
  assign n22210 = n22086[3]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22211 = ~n22210;
  // upstream/rtl/VM2413/registermemory:90
  assign n22212 = n22086[2]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22213 = ~n22212;
  // upstream/rtl/VM2413/registermemory:90
  assign n22214 = n22211 & n22213;
  // upstream/rtl/VM2413/registermemory:90
  assign n22215 = n22211 & n22212;
  // upstream/rtl/VM2413/registermemory:90
  assign n22216 = n22210 & n22213;
  // upstream/rtl/VM2413/registermemory:90
  assign n22217 = n22086[1]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22218 = ~n22217;
  // upstream/rtl/VM2413/registermemory:90
  assign n22219 = n22214 & n22218;
  // upstream/rtl/VM2413/registermemory:90
  assign n22220 = n22214 & n22217;
  // upstream/rtl/VM2413/registermemory:90
  assign n22221 = n22215 & n22218;
  // upstream/rtl/VM2413/registermemory:90
  assign n22222 = n22215 & n22217;
  // upstream/rtl/VM2413/registermemory:90
  assign n22223 = n22216 & n22218;
  // upstream/rtl/VM2413/registermemory:90
  assign n22224 = n22086[0]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22225 = ~n22224;
  // upstream/rtl/VM2413/registermemory:90
  assign n22226 = n22219 & n22225;
  // upstream/rtl/VM2413/registermemory:90
  assign n22227 = n22219 & n22224;
  // upstream/rtl/VM2413/registermemory:90
  assign n22228 = n22220 & n22225;
  // upstream/rtl/VM2413/registermemory:90
  assign n22229 = n22220 & n22224;
  // upstream/rtl/VM2413/registermemory:90
  assign n22230 = n22221 & n22225;
  // upstream/rtl/VM2413/registermemory:90
  assign n22231 = n22221 & n22224;
  // upstream/rtl/VM2413/registermemory:90
  assign n22232 = n22222 & n22225;
  // upstream/rtl/VM2413/registermemory:90
  assign n22233 = n22222 & n22224;
  // upstream/rtl/VM2413/registermemory:90
  assign n22234 = n22223 & n22225;
  // upstream/rtl/VM2413/registermemory:90
  assign n22235 = regs_array[23:0]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22236 = n22226 ? idata : n22235;
  // upstream/rtl/VM2413/registermemory:90
  assign n22237 = regs_array[47:24]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22238 = n22227 ? idata : n22237;
  // upstream/rtl/VM2413/registermemory:90
  assign n22239 = regs_array[71:48]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22240 = n22228 ? idata : n22239;
  // upstream/rtl/VM2413/registermemory:90
  assign n22241 = regs_array[95:72]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22242 = n22229 ? idata : n22241;
  // upstream/rtl/VM2413/registermemory:90
  assign n22243 = regs_array[119:96]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22244 = n22230 ? idata : n22243;
  // upstream/rtl/VM2413/registermemory:90
  assign n22245 = regs_array[143:120]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22246 = n22231 ? idata : n22245;
  // upstream/rtl/VM2413/registermemory:90
  assign n22247 = regs_array[167:144]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22248 = n22232 ? idata : n22247;
  // upstream/rtl/VM2413/registermemory:90
  assign n22249 = regs_array[191:168]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22250 = n22233 ? idata : n22249;
  // upstream/rtl/VM2413/registermemory:90
  assign n22251 = regs_array[215:192]; // extract
  // upstream/rtl/VM2413/registermemory:90
  assign n22252 = n22234 ? idata : n22251;
  // upstream/rtl/VM2413/registermemory:90
  assign n22253 = {n22252, n22250, n22248, n22246, n22244, n22242, n22240, n22238, n22236};
  // upstream/rtl/VM2413/registermemory:95
  assign n22254 = n22094[3]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22255 = ~n22254;
  // upstream/rtl/VM2413/registermemory:95
  assign n22256 = n22094[2]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22257 = ~n22256;
  // upstream/rtl/VM2413/registermemory:95
  assign n22258 = n22255 & n22257;
  // upstream/rtl/VM2413/registermemory:95
  assign n22259 = n22255 & n22256;
  // upstream/rtl/VM2413/registermemory:95
  assign n22260 = n22254 & n22257;
  // upstream/rtl/VM2413/registermemory:95
  assign n22261 = n22094[1]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22262 = ~n22261;
  // upstream/rtl/VM2413/registermemory:95
  assign n22263 = n22258 & n22262;
  // upstream/rtl/VM2413/registermemory:95
  assign n22264 = n22258 & n22261;
  // upstream/rtl/VM2413/registermemory:95
  assign n22265 = n22259 & n22262;
  // upstream/rtl/VM2413/registermemory:95
  assign n22266 = n22259 & n22261;
  // upstream/rtl/VM2413/registermemory:95
  assign n22267 = n22260 & n22262;
  // upstream/rtl/VM2413/registermemory:95
  assign n22268 = n22094[0]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22269 = ~n22268;
  // upstream/rtl/VM2413/registermemory:95
  assign n22270 = n22263 & n22269;
  // upstream/rtl/VM2413/registermemory:95
  assign n22271 = n22263 & n22268;
  // upstream/rtl/VM2413/registermemory:95
  assign n22272 = n22264 & n22269;
  // upstream/rtl/VM2413/registermemory:95
  assign n22273 = n22264 & n22268;
  // upstream/rtl/VM2413/registermemory:95
  assign n22274 = n22265 & n22269;
  // upstream/rtl/VM2413/registermemory:95
  assign n22275 = n22265 & n22268;
  // upstream/rtl/VM2413/registermemory:95
  assign n22276 = n22266 & n22269;
  // upstream/rtl/VM2413/registermemory:95
  assign n22277 = n22266 & n22268;
  // upstream/rtl/VM2413/registermemory:95
  assign n22278 = n22267 & n22269;
  // upstream/rtl/VM2413/registermemory:95
  assign n22279 = regs_array[23:0]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22280 = n22270 ? n22100 : n22279;
  // upstream/rtl/VM2413/registermemory:95
  assign n22281 = regs_array[47:24]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22282 = n22271 ? n22100 : n22281;
  // upstream/rtl/VM2413/registermemory:95
  assign n22283 = regs_array[71:48]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22284 = n22272 ? n22100 : n22283;
  // upstream/rtl/VM2413/registermemory:95
  assign n22285 = regs_array[95:72]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22286 = n22273 ? n22100 : n22285;
  // upstream/rtl/VM2413/registermemory:95
  assign n22287 = regs_array[119:96]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22288 = n22274 ? n22100 : n22287;
  // upstream/rtl/VM2413/registermemory:95
  assign n22289 = regs_array[143:120]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22290 = n22275 ? n22100 : n22289;
  // upstream/rtl/VM2413/registermemory:95
  assign n22291 = regs_array[167:144]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22292 = n22276 ? n22100 : n22291;
  // upstream/rtl/VM2413/registermemory:95
  assign n22293 = regs_array[191:168]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22294 = n22277 ? n22100 : n22293;
  // upstream/rtl/VM2413/registermemory:95
  assign n22295 = regs_array[215:192]; // extract
  // upstream/rtl/VM2413/registermemory:95
  assign n22296 = n22278 ? n22100 : n22295;
  // upstream/rtl/VM2413/registermemory:95
  assign n22297 = {n22296, n22294, n22292, n22290, n22288, n22286, n22284, n22282, n22280};
  // upstream/rtl/VM2413/registermemory:97
  assign n22299 = {168'bX, regs_array};
  // upstream/rtl/VM2413/registermemory:97
  assign n22300 = n22299[n22106 * 24 +: 24]; //(Bmux)
  // upstream/rtl/VM2413/registermemory:97
  assign n22302 = {168'bX, regs_array};
  // upstream/rtl/VM2413/registermemory:97
  assign n22303 = n22302[n22111 * 24 +: 24]; //(Bmux)
endmodule
