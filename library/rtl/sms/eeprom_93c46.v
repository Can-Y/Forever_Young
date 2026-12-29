// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module eeprom_93c46_Brtl
  (input  clk_sys,
   input  ce_cpu,
   input  reset_n,
   input  cs_in,
   input  clk_in,
   input  di,
   output \do ,
   input  soft_reset,
   output [6:0] nvram_a,
   output [7:0] nvram_di,
   input  [7:0] nvram_do,
   output nvram_we,
   output [63:0] ss_out,
   input  [63:0] ss_in,
   input  ss_set);
  wire [3:0] state;
  wire clk_r;
  wire we_r;
  wire [7:0] opcode;
  wire [15:0] data_buf;
  wire [4:0] cycles;
  wire data_o;
  wire nv_we_r;
  wire [6:0] nv_a_r;
  wire [7:0] nv_di_r;
  wire [1:0] wr_phase;
  wire wr_all;
  wire [5:0] all_cnt;
  wire [5:0] pending_waddr;
  wire [15:0] pending_wdata;
  wire [7:0] read_count;
  wire [15:0] last_read_data;
  wire [15:0] read_word0;
  wire [5:0] read_word0_addr;
  wire [1:0] n13203;
  wire [31:0] n13212;
  wire n13214;
  wire [6:0] n13216;
  wire [7:0] n13217;
  wire [6:0] n13219;
  wire [7:0] n13220;
  wire [6:0] n13221;
  wire [7:0] n13222;
  wire [31:0] n13223;
  wire n13225;
  wire [6:0] n13227;
  wire [7:0] n13228;
  wire n13230;
  wire [5:0] n13232;
  wire [1:0] n13235;
  wire n13237;
  wire [5:0] n13238;
  wire [6:0] n13240;
  wire [7:0] n13241;
  wire [6:0] n13242;
  wire [7:0] n13243;
  wire [1:0] n13245;
  wire n13246;
  wire [5:0] n13247;
  wire n13250;
  wire [6:0] n13251;
  wire [7:0] n13252;
  wire [1:0] n13253;
  wire n13254;
  wire n13255;
  wire n13257;
  wire [6:0] n13259;
  wire [7:0] n13260;
  wire [1:0] n13262;
  wire n13263;
  wire [5:0] n13264;
  wire n13265;
  wire n13266;
  wire n13267;
  wire n13268;
  wire [3:0] n13270;
  wire n13272;
  wire n13274;
  wire n13276;
  wire [6:0] n13278;
  wire n13280;
  wire n13282;
  wire [7:0] n13283;
  wire [15:0] n13284;
  wire n13286;
  wire n13288;
  wire n13289;
  wire [7:0] n13290;
  wire [15:0] n13291;
  wire [15:0] n13292;
  wire [5:0] n13293;
  wire [3:0] n13295;
  wire [7:0] n13296;
  wire [7:0] n13297;
  wire [15:0] n13298;
  wire n13299;
  wire n13300;
  wire [3:0] n13302;
  wire [7:0] n13303;
  wire [7:0] n13304;
  wire [15:0] n13305;
  wire [15:0] n13306;
  wire [5:0] n13307;
  wire [3:0] n13309;
  wire [7:0] n13310;
  wire [7:0] n13311;
  wire [7:0] n13312;
  wire [7:0] n13313;
  wire [6:0] n13314;
  wire [15:0] n13315;
  wire [15:0] n13316;
  wire [5:0] n13317;
  wire [3:0] n13319;
  wire [15:0] n13320;
  wire [15:0] n13321;
  wire [6:0] n13322;
  wire [15:0] n13323;
  wire [15:0] n13324;
  wire [5:0] n13325;
  wire n13326;
  wire n13327;
  wire [3:0] n13329;
  wire [7:0] n13331;
  wire [4:0] n13333;
  wire n13335;
  wire [6:0] n13336;
  wire [7:0] n13337;
  wire [4:0] n13339;
  wire n13341;
  wire [6:0] n13342;
  wire [7:0] n13343;
  wire [1:0] n13344;
  wire [1:0] n13345;
  wire n13347;
  wire [5:0] n13348;
  wire [7:0] n13350;
  wire [6:0] n13352;
  wire n13354;
  wire [5:0] n13357;
  wire [1:0] n13359;
  wire n13361;
  wire [5:0] n13362;
  wire [15:0] n13364;
  wire n13366;
  wire [1:0] n13370;
  wire n13372;
  wire [5:0] n13374;
  wire [15:0] n13375;
  wire n13377;
  wire n13378;
  reg n13383;
  reg [1:0] n13384;
  reg n13385;
  reg [5:0] n13386;
  reg [15:0] n13387;
  wire [2:0] n13390;
  reg [3:0] n13395;
  reg n13396;
  reg [15:0] n13398;
  reg n13402;
  reg [6:0] n13403;
  reg [1:0] n13404;
  reg n13405;
  reg [5:0] n13406;
  reg [5:0] n13407;
  reg [15:0] n13408;
  reg [7:0] n13412;
  wire [3:0] n13414;
  wire n13415;
  wire [7:0] n13416;
  wire [15:0] n13417;
  wire [4:0] n13419;
  wire n13420;
  wire [6:0] n13421;
  wire [1:0] n13422;
  wire n13423;
  wire [5:0] n13424;
  wire [5:0] n13425;
  wire [15:0] n13426;
  wire [7:0] n13430;
  wire n13436;
  wire [14:0] n13437;
  wire [15:0] n13438;
  wire [4:0] n13440;
  wire n13442;
  wire [14:0] n13445;
  wire [15:0] n13446;
  wire n13447;
  wire [5:0] n13448;
  wire n13451;
  wire [5:0] n13453;
  wire [5:0] n13454;
  wire [1:0] n13456;
  wire n13457;
  wire [5:0] n13458;
  wire n13459;
  wire [15:0] n13460;
  wire [3:0] n13463;
  wire n13465;
  wire n13466;
  wire n13467;
  wire n13468;
  wire n13469;
  wire n13470;
  wire n13474;
  wire n13476;
  wire n13478;
  wire n13480;
  wire n13482;
  wire n13483;
  wire [14:0] n13484;
  wire [15:0] n13486;
  wire [4:0] n13488;
  wire n13490;
  wire [5:0] n13491;
  wire [5:0] n13493;
  wire [6:0] n13495;
  wire [3:0] n13497;
  wire [5:0] n13498;
  wire [5:0] n13499;
  wire [4:0] n13501;
  wire [6:0] n13502;
  wire [5:0] n13503;
  wire n13506;
  wire n13508;
  wire [8:0] n13509;
  reg [3:0] n13511;
  reg n13513;
  wire [5:0] n13514;
  wire [5:0] n13515;
  wire [5:0] n13516;
  reg [5:0] n13518;
  wire [1:0] n13519;
  wire [1:0] n13520;
  wire [1:0] n13521;
  reg [1:0] n13523;
  reg [15:0] n13525;
  reg [4:0] n13527;
  reg n13530;
  reg [6:0] n13532;
  reg [1:0] n13534;
  reg n13536;
  reg [5:0] n13538;
  reg [5:0] n13540;
  reg [15:0] n13542;
  reg [7:0] n13550;
  wire [3:0] n13561;
  wire n13562;
  wire [7:0] n13563;
  wire [7:0] n13564;
  wire [15:0] n13565;
  wire [4:0] n13566;
  wire n13567;
  wire [6:0] n13568;
  wire [1:0] n13569;
  wire n13570;
  wire [5:0] n13571;
  wire [5:0] n13572;
  wire [15:0] n13573;
  wire [7:0] n13577;
  wire [3:0] n13583;
  wire n13584;
  wire n13585;
  wire [15:0] n13586;
  wire n13587;
  wire n13588;
  wire [6:0] n13589;
  wire n13590;
  wire n13591;
  wire n13592;
  wire n13593;
  wire n13594;
  wire n13598;
  wire [15:0] n13599;
  wire [15:0] n13600;
  wire [5:0] n13601;
  wire [3:0] n13608;
  wire n13610;
  wire n13611;
  wire [7:0] n13613;
  wire [15:0] n13615;
  wire [4:0] n13617;
  wire n13619;
  wire [6:0] n13620;
  wire [1:0] n13622;
  wire n13624;
  wire [5:0] n13625;
  wire [5:0] n13626;
  wire [15:0] n13627;
  wire [7:0] n13631;
  wire [15:0] n13632;
  wire [15:0] n13633;
  wire [5:0] n13634;
  wire [3:0] n13641;
  wire n13643;
  wire n13645;
  wire [7:0] n13647;
  wire [15:0] n13649;
  wire [4:0] n13651;
  wire n13653;
  wire [6:0] n13654;
  wire [1:0] n13656;
  wire n13658;
  wire [5:0] n13659;
  wire [5:0] n13660;
  wire [15:0] n13661;
  wire [7:0] n13665;
  wire [15:0] n13666;
  wire [15:0] n13667;
  wire [5:0] n13668;
  wire [3:0] n13675;
  wire n13676;
  wire n13677;
  wire [7:0] n13678;
  wire [15:0] n13679;
  wire [4:0] n13680;
  wire n13681;
  wire [6:0] n13682;
  wire [1:0] n13684;
  wire n13685;
  wire [5:0] n13686;
  wire [5:0] n13687;
  wire [15:0] n13688;
  wire [7:0] n13692;
  wire [15:0] n13693;
  wire [15:0] n13694;
  wire [5:0] n13695;
  wire [63:0] n13729;
  reg [3:0] n13730;
  reg n13731;
  reg n13732;
  reg [7:0] n13733;
  reg [15:0] n13734;
  reg [4:0] n13735;
  reg n13736;
  reg n13737;
  reg [6:0] n13738;
  reg [7:0] n13739;
  reg [1:0] n13740;
  reg n13741;
  reg [5:0] n13742;
  reg [5:0] n13743;
  reg [15:0] n13744;
  reg [7:0] n13745;
  reg [15:0] n13746;
  reg [15:0] n13747;
  reg [5:0] n13748;
  assign \do  = data_o; //(module output)
  assign nvram_a = nv_a_r; //(module output)
  assign nvram_di = nv_di_r; //(module output)
  assign nvram_we = nv_we_r; //(module output)
  assign ss_out = n13729; //(module output)
  // upstream/rtl/eeprom_93c46:36
  assign state = n13730;
  // upstream/rtl/eeprom_93c46:37
  assign clk_r = n13731;
  // upstream/rtl/eeprom_93c46:38
  assign we_r = n13732;
  // upstream/rtl/eeprom_93c46:39
  assign opcode = n13733;
  // upstream/rtl/eeprom_93c46:40
  assign data_buf = n13734;
  // upstream/rtl/eeprom_93c46:41
  assign cycles = n13735;
  // upstream/rtl/eeprom_93c46:42
  assign data_o = n13736;
  // upstream/rtl/eeprom_93c46:43
  assign nv_we_r = n13737;
  // upstream/rtl/eeprom_93c46:44
  assign nv_a_r = n13738;
  // upstream/rtl/eeprom_93c46:45
  assign nv_di_r = n13739;
  // upstream/rtl/eeprom_93c46:48
  assign wr_phase = n13740;
  // upstream/rtl/eeprom_93c46:49
  assign wr_all = n13741;
  // upstream/rtl/eeprom_93c46:50
  assign all_cnt = n13742;
  // upstream/rtl/eeprom_93c46:51
  assign pending_waddr = n13743;
  // upstream/rtl/eeprom_93c46:52
  assign pending_wdata = n13744;
  // upstream/rtl/eeprom_93c46:57
  assign read_count = n13745;
  // upstream/rtl/eeprom_93c46:58
  assign last_read_data = n13746;
  // upstream/rtl/eeprom_93c46:60
  assign read_word0 = n13747;
  // upstream/rtl/eeprom_93c46:61
  assign read_word0_addr = n13748;
  // upstream/rtl/eeprom_93c46:73
  assign n13203 = {we_r, data_o};
  // upstream/rtl/eeprom_93c46:86
  assign n13212 = {30'b0, wr_phase};  // uext
  // upstream/rtl/eeprom_93c46:86
  assign n13214 = n13212 == 32'b00000000000000000000000000000001;
  // upstream/rtl/eeprom_93c46:88
  assign n13216 = {all_cnt, 1'b0};
  // upstream/rtl/eeprom_93c46:89
  assign n13217 = pending_wdata[15:8]; // extract
  // upstream/rtl/eeprom_93c46:93
  assign n13219 = {pending_waddr, 1'b0};
  // upstream/rtl/eeprom_93c46:94
  assign n13220 = pending_wdata[15:8]; // extract
  // upstream/rtl/eeprom_93c46:87
  assign n13221 = wr_all ? n13216 : n13219;
  // upstream/rtl/eeprom_93c46:87
  assign n13222 = wr_all ? n13217 : n13220;
  // upstream/rtl/eeprom_93c46:98
  assign n13223 = {30'b0, wr_phase};  // uext
  // upstream/rtl/eeprom_93c46:98
  assign n13225 = n13223 == 32'b00000000000000000000000000000010;
  // upstream/rtl/eeprom_93c46:100
  assign n13227 = {all_cnt, 1'b1};
  // upstream/rtl/eeprom_93c46:101
  assign n13228 = pending_wdata[7:0]; // extract
  // upstream/rtl/eeprom_93c46:103
  assign n13230 = all_cnt == 6'b111111;
  // upstream/rtl/eeprom_93c46:107
  assign n13232 = all_cnt + 6'b000001;
  // upstream/rtl/eeprom_93c46:103
  assign n13235 = n13230 ? 2'b00 : 2'b01;
  // upstream/rtl/eeprom_93c46:98
  assign n13237 = n13254 ? 1'b0 : wr_all;
  // upstream/rtl/eeprom_93c46:103
  assign n13238 = n13230 ? all_cnt : n13232;
  // upstream/rtl/eeprom_93c46:111
  assign n13240 = {pending_waddr, 1'b1};
  // upstream/rtl/eeprom_93c46:112
  assign n13241 = pending_wdata[7:0]; // extract
  // upstream/rtl/eeprom_93c46:99
  assign n13242 = wr_all ? n13227 : n13240;
  // upstream/rtl/eeprom_93c46:99
  assign n13243 = wr_all ? n13228 : n13241;
  // upstream/rtl/eeprom_93c46:99
  assign n13245 = wr_all ? n13235 : 2'b00;
  // upstream/rtl/eeprom_93c46:99
  assign n13246 = n13230 & wr_all;
  // upstream/rtl/eeprom_93c46:98
  assign n13247 = n13255 ? n13238 : all_cnt;
  // upstream/rtl/eeprom_93c46:98
  assign n13250 = n13225 ? 1'b1 : 1'b0;
  // upstream/rtl/eeprom_93c46:98
  assign n13251 = n13225 ? n13242 : nv_a_r;
  // upstream/rtl/eeprom_93c46:98
  assign n13252 = n13225 ? n13243 : nv_di_r;
  // upstream/rtl/eeprom_93c46:98
  assign n13253 = n13225 ? n13245 : wr_phase;
  // upstream/rtl/eeprom_93c46:98
  assign n13254 = n13246 & n13225;
  // upstream/rtl/eeprom_93c46:98
  assign n13255 = wr_all & n13225;
  // upstream/rtl/eeprom_93c46:86
  assign n13257 = n13214 ? 1'b1 : n13250;
  // upstream/rtl/eeprom_93c46:86
  assign n13259 = n13214 ? n13221 : n13251;
  // upstream/rtl/eeprom_93c46:86
  assign n13260 = n13214 ? n13222 : n13252;
  // upstream/rtl/eeprom_93c46:86
  assign n13262 = n13214 ? 2'b10 : n13253;
  // upstream/rtl/eeprom_93c46:86
  assign n13263 = n13214 ? wr_all : n13237;
  // upstream/rtl/eeprom_93c46:86
  assign n13264 = n13214 ? all_cnt : n13247;
  // upstream/rtl/eeprom_93c46:119
  assign n13265 = ss_in[1]; // extract
  // upstream/rtl/eeprom_93c46:120
  assign n13266 = ss_in[0]; // extract
  // upstream/rtl/eeprom_93c46:124
  assign n13267 = ~reset_n;
  // upstream/rtl/eeprom_93c46:150
  assign n13268 = ~cs_in;
  // upstream/rtl/eeprom_93c46:150
  assign n13270 = n13268 ? 4'b0001 : state;
  // upstream/rtl/eeprom_93c46:150
  assign n13272 = n13268 ? 1'b1 : data_o;
  // upstream/rtl/eeprom_93c46:157
  assign n13274 = state == 4'b0100;
  // upstream/rtl/eeprom_93c46:160
  assign n13276 = state == 4'b0101;
  // upstream/rtl/eeprom_93c46:163
  assign n13278 = {pending_waddr, 1'b1};
  // upstream/rtl/eeprom_93c46:165
  assign n13280 = state == 4'b0110;
  // upstream/rtl/eeprom_93c46:168
  assign n13282 = state == 4'b0111;
  // upstream/rtl/eeprom_93c46:171
  assign n13283 = data_buf[15:8]; // extract
  // upstream/rtl/eeprom_93c46:171
  assign n13284 = {n13283, nvram_do};
  // upstream/rtl/eeprom_93c46:172
  assign n13286 = read_count == 8'b00000000;
  // upstream/rtl/eeprom_93c46:172
  assign n13288 = read_count == 8'b00000001;
  // upstream/rtl/eeprom_93c46:172
  assign n13289 = n13286 | n13288;
  // upstream/rtl/eeprom_93c46:174
  assign n13290 = data_buf[15:8]; // extract
  // upstream/rtl/eeprom_93c46:174
  assign n13291 = {n13290, nvram_do};
  // upstream/rtl/eeprom_93c46:168
  assign n13292 = n13299 ? n13291 : read_word0;
  // upstream/rtl/eeprom_93c46:168
  assign n13293 = n13300 ? pending_waddr : read_word0_addr;
  // upstream/rtl/eeprom_93c46:168
  assign n13295 = n13282 ? 4'b1000 : n13270;
  // upstream/rtl/eeprom_93c46:40
  assign n13296 = data_buf[7:0]; // extract
  // upstream/rtl/eeprom_93c46:168
  assign n13297 = n13282 ? nvram_do : n13296;
  // upstream/rtl/eeprom_93c46:168
  assign n13298 = n13282 ? n13284 : last_read_data;
  // upstream/rtl/eeprom_93c46:168
  assign n13299 = n13289 & n13282;
  // upstream/rtl/eeprom_93c46:168
  assign n13300 = n13289 & n13282;
  // upstream/rtl/eeprom_93c46:165
  assign n13302 = n13280 ? 4'b0111 : n13295;
  // upstream/rtl/eeprom_93c46:40
  assign n13303 = data_buf[7:0]; // extract
  // upstream/rtl/eeprom_93c46:165
  assign n13304 = n13280 ? n13303 : n13297;
  // upstream/rtl/eeprom_93c46:165
  assign n13305 = n13280 ? last_read_data : n13298;
  // upstream/rtl/eeprom_93c46:165
  assign n13306 = n13280 ? read_word0 : n13292;
  // upstream/rtl/eeprom_93c46:165
  assign n13307 = n13280 ? read_word0_addr : n13293;
  // upstream/rtl/eeprom_93c46:160
  assign n13309 = n13276 ? 4'b0110 : n13302;
  // upstream/rtl/eeprom_93c46:40
  assign n13310 = data_buf[7:0]; // extract
  // upstream/rtl/eeprom_93c46:160
  assign n13311 = n13276 ? n13310 : n13304;
  // upstream/rtl/eeprom_93c46:40
  assign n13312 = data_buf[15:8]; // extract
  // upstream/rtl/eeprom_93c46:160
  assign n13313 = n13276 ? nvram_do : n13312;
  // upstream/rtl/eeprom_93c46:160
  assign n13314 = n13276 ? n13278 : n13259;
  // upstream/rtl/eeprom_93c46:160
  assign n13315 = n13276 ? last_read_data : n13305;
  // upstream/rtl/eeprom_93c46:160
  assign n13316 = n13276 ? read_word0 : n13306;
  // upstream/rtl/eeprom_93c46:160
  assign n13317 = n13276 ? read_word0_addr : n13307;
  // upstream/rtl/eeprom_93c46:157
  assign n13319 = n13274 ? 4'b0101 : n13309;
  // upstream/rtl/eeprom_93c46:157
  assign n13320 = {n13313, n13311};
  // upstream/rtl/eeprom_93c46:157
  assign n13321 = n13274 ? data_buf : n13320;
  // upstream/rtl/eeprom_93c46:157
  assign n13322 = n13274 ? n13259 : n13314;
  // upstream/rtl/eeprom_93c46:157
  assign n13323 = n13274 ? last_read_data : n13315;
  // upstream/rtl/eeprom_93c46:157
  assign n13324 = n13274 ? read_word0 : n13316;
  // upstream/rtl/eeprom_93c46:157
  assign n13325 = n13274 ? read_word0_addr : n13317;
  // upstream/rtl/eeprom_93c46:180
  assign n13326 = ~clk_r;
  // upstream/rtl/eeprom_93c46:180
  assign n13327 = n13326 & clk_in;
  // upstream/rtl/eeprom_93c46:184
  assign n13329 = di ? 4'b0010 : n13319;
  // upstream/rtl/eeprom_93c46:184
  assign n13331 = di ? 8'b00000000 : opcode;
  // upstream/rtl/eeprom_93c46:184
  assign n13333 = di ? 5'b00000 : cycles;
  // upstream/rtl/eeprom_93c46:183
  assign n13335 = state == 4'b0001;
  // upstream/rtl/eeprom_93c46:191
  assign n13336 = opcode[6:0]; // extract
  // upstream/rtl/eeprom_93c46:191
  assign n13337 = {n13336, di};
  // upstream/rtl/eeprom_93c46:192
  assign n13339 = cycles + 5'b00001;
  // upstream/rtl/eeprom_93c46:193
  assign n13341 = cycles == 5'b00111;
  // upstream/rtl/eeprom_93c46:194
  assign n13342 = opcode[6:0]; // extract
  // upstream/rtl/eeprom_93c46:194
  assign n13343 = {n13342, di};
  // upstream/rtl/eeprom_93c46:195
  assign n13344 = n13343[7:6]; // extract
  // upstream/rtl/eeprom_93c46:196
  assign n13345 = n13343[5:4]; // extract
  // upstream/rtl/eeprom_93c46:200
  assign n13347 = n13344 == 2'b01;
  // upstream/rtl/eeprom_93c46:204
  assign n13348 = n13343[5:0]; // extract
  // upstream/rtl/eeprom_93c46:206
  assign n13350 = read_count + 8'b00000001;
  // upstream/rtl/eeprom_93c46:208
  assign n13352 = {n13348, 1'b0};
  // upstream/rtl/eeprom_93c46:203
  assign n13354 = n13344 == 2'b10;
  // upstream/rtl/eeprom_93c46:214
  assign n13357 = n13343[5:0]; // extract
  // upstream/rtl/eeprom_93c46:213
  assign n13359 = we_r ? 2'b01 : n13262;
  // upstream/rtl/eeprom_93c46:213
  assign n13361 = we_r ? 1'b0 : n13263;
  // upstream/rtl/eeprom_93c46:213
  assign n13362 = we_r ? n13357 : pending_waddr;
  // upstream/rtl/eeprom_93c46:213
  assign n13364 = we_r ? 16'b1111111111111111 : pending_wdata;
  // upstream/rtl/eeprom_93c46:211
  assign n13366 = n13344 == 2'b11;
  // upstream/rtl/eeprom_93c46:225
  assign n13370 = we_r ? 2'b01 : n13262;
  // upstream/rtl/eeprom_93c46:225
  assign n13372 = we_r ? 1'b1 : n13263;
  // upstream/rtl/eeprom_93c46:225
  assign n13374 = we_r ? 6'b000000 : n13264;
  // upstream/rtl/eeprom_93c46:225
  assign n13375 = we_r ? data_buf : pending_wdata;
  // upstream/rtl/eeprom_93c46:223
  assign n13377 = n13345 == 2'b01;
  // upstream/rtl/eeprom_93c46:234
  assign n13378 = n13343[5]; // extract
  // upstream/rtl/eeprom_93c46:222
  always @*
    case (n13377)
      1'b1: n13383 = we_r;
      default: n13383 = n13378;
    endcase
  // upstream/rtl/eeprom_93c46:222
  always @*
    case (n13377)
      1'b1: n13384 = n13370;
      default: n13384 = n13262;
    endcase
  // upstream/rtl/eeprom_93c46:222
  always @*
    case (n13377)
      1'b1: n13385 = n13372;
      default: n13385 = n13263;
    endcase
  // upstream/rtl/eeprom_93c46:222
  always @*
    case (n13377)
      1'b1: n13386 = n13374;
      default: n13386 = n13264;
    endcase
  // upstream/rtl/eeprom_93c46:222
  always @*
    case (n13377)
      1'b1: n13387 = n13375;
      default: n13387 = pending_wdata;
    endcase
  // upstream/rtl/eeprom_93c46:199
  assign n13390 = {n13366, n13354, n13347};
  // upstream/rtl/eeprom_93c46:199
  always @*
    case (n13390)
      3'b100: n13395 = 4'b0000;
      3'b010: n13395 = 4'b0100;
      3'b001: n13395 = 4'b0011;
      default: n13395 = 4'b0000;
    endcase
  // upstream/rtl/eeprom_93c46:199
  always @*
    case (n13390)
      3'b100: n13396 = we_r;
      3'b010: n13396 = we_r;
      3'b001: n13396 = we_r;
      default: n13396 = n13383;
    endcase
  // upstream/rtl/eeprom_93c46:199
  always @*
    case (n13390)
      3'b100: n13398 = n13321;
      3'b010: n13398 = n13321;
      3'b001: n13398 = 16'b0000000000000000;
      default: n13398 = n13321;
    endcase
  // upstream/rtl/eeprom_93c46:199
  always @*
    case (n13390)
      3'b100: n13402 = 1'b1;
      3'b010: n13402 = 1'b0;
      3'b001: n13402 = n13272;
      default: n13402 = 1'b1;
    endcase
  // upstream/rtl/eeprom_93c46:199
  always @*
    case (n13390)
      3'b100: n13403 = n13322;
      3'b010: n13403 = n13352;
      3'b001: n13403 = n13322;
      default: n13403 = n13322;
    endcase
  // upstream/rtl/eeprom_93c46:199
  always @*
    case (n13390)
      3'b100: n13404 = n13359;
      3'b010: n13404 = n13262;
      3'b001: n13404 = n13262;
      default: n13404 = n13384;
    endcase
  // upstream/rtl/eeprom_93c46:199
  always @*
    case (n13390)
      3'b100: n13405 = n13361;
      3'b010: n13405 = n13263;
      3'b001: n13405 = n13263;
      default: n13405 = n13385;
    endcase
  // upstream/rtl/eeprom_93c46:199
  always @*
    case (n13390)
      3'b100: n13406 = n13264;
      3'b010: n13406 = n13264;
      3'b001: n13406 = n13264;
      default: n13406 = n13386;
    endcase
  // upstream/rtl/eeprom_93c46:199
  always @*
    case (n13390)
      3'b100: n13407 = n13362;
      3'b010: n13407 = n13348;
      3'b001: n13407 = pending_waddr;
      default: n13407 = pending_waddr;
    endcase
  // upstream/rtl/eeprom_93c46:199
  always @*
    case (n13390)
      3'b100: n13408 = n13364;
      3'b010: n13408 = pending_wdata;
      3'b001: n13408 = pending_wdata;
      default: n13408 = n13387;
    endcase
  // upstream/rtl/eeprom_93c46:199
  always @*
    case (n13390)
      3'b100: n13412 = read_count;
      3'b010: n13412 = n13350;
      3'b001: n13412 = read_count;
      default: n13412 = read_count;
    endcase
  // upstream/rtl/eeprom_93c46:193
  assign n13414 = n13341 ? n13395 : n13319;
  // upstream/rtl/eeprom_93c46:193
  assign n13415 = n13341 ? n13396 : we_r;
  // upstream/rtl/eeprom_93c46:193
  assign n13416 = n13341 ? n13343 : n13337;
  // upstream/rtl/eeprom_93c46:193
  assign n13417 = n13341 ? n13398 : n13321;
  // upstream/rtl/eeprom_93c46:193
  assign n13419 = n13341 ? 5'b00000 : n13339;
  // upstream/rtl/eeprom_93c46:193
  assign n13420 = n13341 ? n13402 : n13272;
  // upstream/rtl/eeprom_93c46:193
  assign n13421 = n13341 ? n13403 : n13322;
  // upstream/rtl/eeprom_93c46:193
  assign n13422 = n13341 ? n13404 : n13262;
  // upstream/rtl/eeprom_93c46:193
  assign n13423 = n13341 ? n13405 : n13263;
  // upstream/rtl/eeprom_93c46:193
  assign n13424 = n13341 ? n13406 : n13264;
  // upstream/rtl/eeprom_93c46:193
  assign n13425 = n13341 ? n13407 : pending_waddr;
  // upstream/rtl/eeprom_93c46:193
  assign n13426 = n13341 ? n13408 : pending_wdata;
  // upstream/rtl/eeprom_93c46:193
  assign n13430 = n13341 ? n13412 : read_count;
  // upstream/rtl/eeprom_93c46:190
  assign n13436 = state == 4'b0010;
  // upstream/rtl/eeprom_93c46:245
  assign n13437 = data_buf[14:0]; // extract
  // upstream/rtl/eeprom_93c46:245
  assign n13438 = {n13437, di};
  // upstream/rtl/eeprom_93c46:246
  assign n13440 = cycles + 5'b00001;
  // upstream/rtl/eeprom_93c46:247
  assign n13442 = cycles == 5'b01111;
  // upstream/rtl/eeprom_93c46:250
  assign n13445 = data_buf[14:0]; // extract
  // upstream/rtl/eeprom_93c46:250
  assign n13446 = {n13445, di};
  // upstream/rtl/eeprom_93c46:252
  assign n13447 = opcode[6]; // extract
  // upstream/rtl/eeprom_93c46:253
  assign n13448 = opcode[5:0]; // extract
  // upstream/rtl/eeprom_93c46:252
  assign n13451 = n13447 ? 1'b0 : 1'b1;
  // upstream/rtl/eeprom_93c46:252
  assign n13453 = n13447 ? n13264 : 6'b000000;
  // upstream/rtl/eeprom_93c46:247
  assign n13454 = n13469 ? n13448 : pending_waddr;
  // upstream/rtl/eeprom_93c46:247
  assign n13456 = n13466 ? 2'b01 : n13262;
  // upstream/rtl/eeprom_93c46:247
  assign n13457 = n13467 ? n13451 : n13263;
  // upstream/rtl/eeprom_93c46:247
  assign n13458 = n13468 ? n13453 : n13264;
  // upstream/rtl/eeprom_93c46:249
  assign n13459 = n13447 & we_r;
  // upstream/rtl/eeprom_93c46:247
  assign n13460 = n13470 ? n13446 : pending_wdata;
  // upstream/rtl/eeprom_93c46:247
  assign n13463 = n13442 ? 4'b0000 : n13319;
  // upstream/rtl/eeprom_93c46:247
  assign n13465 = n13442 ? 1'b1 : n13272;
  // upstream/rtl/eeprom_93c46:247
  assign n13466 = we_r & n13442;
  // upstream/rtl/eeprom_93c46:247
  assign n13467 = we_r & n13442;
  // upstream/rtl/eeprom_93c46:247
  assign n13468 = we_r & n13442;
  // upstream/rtl/eeprom_93c46:247
  assign n13469 = n13459 & n13442;
  // upstream/rtl/eeprom_93c46:247
  assign n13470 = we_r & n13442;
  // upstream/rtl/eeprom_93c46:244
  assign n13474 = state == 4'b0011;
  // upstream/rtl/eeprom_93c46:266
  assign n13476 = state == 4'b0100;
  // upstream/rtl/eeprom_93c46:268
  assign n13478 = state == 4'b0101;
  // upstream/rtl/eeprom_93c46:269
  assign n13480 = state == 4'b0110;
  // upstream/rtl/eeprom_93c46:270
  assign n13482 = state == 4'b0111;
  // upstream/rtl/eeprom_93c46:273
  assign n13483 = data_buf[15]; // extract
  // upstream/rtl/eeprom_93c46:274
  assign n13484 = data_buf[14:0]; // extract
  // upstream/rtl/eeprom_93c46:274
  assign n13486 = {n13484, 1'b0};
  // upstream/rtl/eeprom_93c46:275
  assign n13488 = cycles + 5'b00001;
  // upstream/rtl/eeprom_93c46:276
  assign n13490 = cycles == 5'b01111;
  // upstream/rtl/eeprom_93c46:277
  assign n13491 = opcode[5:0]; // extract
  // upstream/rtl/eeprom_93c46:277
  assign n13493 = n13491 + 6'b000001;
  // upstream/rtl/eeprom_93c46:281
  assign n13495 = {n13493, 1'b0};
  // upstream/rtl/eeprom_93c46:276
  assign n13497 = n13490 ? 4'b0100 : n13319;
  // upstream/rtl/eeprom_93c46:39
  assign n13498 = opcode[5:0]; // extract
  // upstream/rtl/eeprom_93c46:276
  assign n13499 = n13490 ? n13493 : n13498;
  // upstream/rtl/eeprom_93c46:276
  assign n13501 = n13490 ? 5'b00000 : n13488;
  // upstream/rtl/eeprom_93c46:276
  assign n13502 = n13490 ? n13495 : n13322;
  // upstream/rtl/eeprom_93c46:276
  assign n13503 = n13490 ? n13493 : pending_waddr;
  // upstream/rtl/eeprom_93c46:272
  assign n13506 = state == 4'b1000;
  // upstream/rtl/eeprom_93c46:285
  assign n13508 = state == 4'b0000;
  // upstream/rtl/eeprom_93c46:181
  assign n13509 = {n13508, n13506, n13482, n13480, n13478, n13476, n13474, n13436, n13335};
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13511 = n13319;
      9'b010000000: n13511 = n13497;
      9'b001000000: n13511 = n13319;
      9'b000100000: n13511 = n13319;
      9'b000010000: n13511 = n13319;
      9'b000001000: n13511 = n13319;
      9'b000000100: n13511 = n13463;
      9'b000000010: n13511 = n13414;
      9'b000000001: n13511 = n13329;
      default: n13511 = 4'bX;
    endcase
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13513 = we_r;
      9'b010000000: n13513 = we_r;
      9'b001000000: n13513 = we_r;
      9'b000100000: n13513 = we_r;
      9'b000010000: n13513 = we_r;
      9'b000001000: n13513 = we_r;
      9'b000000100: n13513 = we_r;
      9'b000000010: n13513 = n13415;
      9'b000000001: n13513 = we_r;
      default: n13513 = 1'bX;
    endcase
  // upstream/rtl/eeprom_93c46:184
  assign n13514 = n13331[5:0]; // extract
  // upstream/rtl/eeprom_93c46:193
  assign n13515 = n13416[5:0]; // extract
  // upstream/rtl/eeprom_93c46:39
  assign n13516 = opcode[5:0]; // extract
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13518 = n13516;
      9'b010000000: n13518 = n13499;
      9'b001000000: n13518 = n13516;
      9'b000100000: n13518 = n13516;
      9'b000010000: n13518 = n13516;
      9'b000001000: n13518 = n13516;
      9'b000000100: n13518 = n13516;
      9'b000000010: n13518 = n13515;
      9'b000000001: n13518 = n13514;
      default: n13518 = 6'bX;
    endcase
  // upstream/rtl/eeprom_93c46:184
  assign n13519 = n13331[7:6]; // extract
  // upstream/rtl/eeprom_93c46:193
  assign n13520 = n13416[7:6]; // extract
  // upstream/rtl/eeprom_93c46:39
  assign n13521 = opcode[7:6]; // extract
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13523 = n13521;
      9'b010000000: n13523 = n13521;
      9'b001000000: n13523 = n13521;
      9'b000100000: n13523 = n13521;
      9'b000010000: n13523 = n13521;
      9'b000001000: n13523 = n13521;
      9'b000000100: n13523 = n13521;
      9'b000000010: n13523 = n13520;
      9'b000000001: n13523 = n13519;
      default: n13523 = 2'bX;
    endcase
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13525 = n13321;
      9'b010000000: n13525 = n13486;
      9'b001000000: n13525 = n13321;
      9'b000100000: n13525 = n13321;
      9'b000010000: n13525 = n13321;
      9'b000001000: n13525 = n13321;
      9'b000000100: n13525 = n13438;
      9'b000000010: n13525 = n13417;
      9'b000000001: n13525 = n13321;
      default: n13525 = 16'bX;
    endcase
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13527 = cycles;
      9'b010000000: n13527 = n13501;
      9'b001000000: n13527 = cycles;
      9'b000100000: n13527 = cycles;
      9'b000010000: n13527 = cycles;
      9'b000001000: n13527 = cycles;
      9'b000000100: n13527 = n13440;
      9'b000000010: n13527 = n13419;
      9'b000000001: n13527 = n13333;
      default: n13527 = 5'bX;
    endcase
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13530 = 1'b1;
      9'b010000000: n13530 = n13483;
      9'b001000000: n13530 = n13272;
      9'b000100000: n13530 = n13272;
      9'b000010000: n13530 = n13272;
      9'b000001000: n13530 = n13272;
      9'b000000100: n13530 = n13465;
      9'b000000010: n13530 = n13420;
      9'b000000001: n13530 = n13272;
      default: n13530 = 1'bX;
    endcase
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13532 = n13322;
      9'b010000000: n13532 = n13502;
      9'b001000000: n13532 = n13322;
      9'b000100000: n13532 = n13322;
      9'b000010000: n13532 = n13322;
      9'b000001000: n13532 = n13322;
      9'b000000100: n13532 = n13322;
      9'b000000010: n13532 = n13421;
      9'b000000001: n13532 = n13322;
      default: n13532 = 7'bX;
    endcase
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13534 = n13262;
      9'b010000000: n13534 = n13262;
      9'b001000000: n13534 = n13262;
      9'b000100000: n13534 = n13262;
      9'b000010000: n13534 = n13262;
      9'b000001000: n13534 = n13262;
      9'b000000100: n13534 = n13456;
      9'b000000010: n13534 = n13422;
      9'b000000001: n13534 = n13262;
      default: n13534 = 2'bX;
    endcase
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13536 = n13263;
      9'b010000000: n13536 = n13263;
      9'b001000000: n13536 = n13263;
      9'b000100000: n13536 = n13263;
      9'b000010000: n13536 = n13263;
      9'b000001000: n13536 = n13263;
      9'b000000100: n13536 = n13457;
      9'b000000010: n13536 = n13423;
      9'b000000001: n13536 = n13263;
      default: n13536 = 1'bX;
    endcase
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13538 = n13264;
      9'b010000000: n13538 = n13264;
      9'b001000000: n13538 = n13264;
      9'b000100000: n13538 = n13264;
      9'b000010000: n13538 = n13264;
      9'b000001000: n13538 = n13264;
      9'b000000100: n13538 = n13458;
      9'b000000010: n13538 = n13424;
      9'b000000001: n13538 = n13264;
      default: n13538 = 6'bX;
    endcase
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13540 = pending_waddr;
      9'b010000000: n13540 = n13503;
      9'b001000000: n13540 = pending_waddr;
      9'b000100000: n13540 = pending_waddr;
      9'b000010000: n13540 = pending_waddr;
      9'b000001000: n13540 = pending_waddr;
      9'b000000100: n13540 = n13454;
      9'b000000010: n13540 = n13425;
      9'b000000001: n13540 = pending_waddr;
      default: n13540 = 6'bX;
    endcase
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13542 = pending_wdata;
      9'b010000000: n13542 = pending_wdata;
      9'b001000000: n13542 = pending_wdata;
      9'b000100000: n13542 = pending_wdata;
      9'b000010000: n13542 = pending_wdata;
      9'b000001000: n13542 = pending_wdata;
      9'b000000100: n13542 = n13460;
      9'b000000010: n13542 = n13426;
      9'b000000001: n13542 = pending_wdata;
      default: n13542 = 16'bX;
    endcase
  // upstream/rtl/eeprom_93c46:181
  always @*
    case (n13509)
      9'b100000000: n13550 = read_count;
      9'b010000000: n13550 = read_count;
      9'b001000000: n13550 = read_count;
      9'b000100000: n13550 = read_count;
      9'b000010000: n13550 = read_count;
      9'b000001000: n13550 = read_count;
      9'b000000100: n13550 = read_count;
      9'b000000010: n13550 = n13430;
      9'b000000001: n13550 = read_count;
      default: n13550 = 8'bX;
    endcase
  // upstream/rtl/eeprom_93c46:180
  assign n13561 = n13327 ? n13511 : n13319;
  // upstream/rtl/eeprom_93c46:155
  assign n13562 = n13584 ? n13513 : we_r;
  // upstream/rtl/eeprom_93c46:180
  assign n13563 = {n13523, n13518};
  // upstream/rtl/eeprom_93c46:155
  assign n13564 = n13585 ? n13563 : opcode;
  // upstream/rtl/eeprom_93c46:180
  assign n13565 = n13327 ? n13525 : n13321;
  // upstream/rtl/eeprom_93c46:155
  assign n13566 = n13587 ? n13527 : cycles;
  // upstream/rtl/eeprom_93c46:155
  assign n13567 = n13588 ? n13530 : n13272;
  // upstream/rtl/eeprom_93c46:180
  assign n13568 = n13327 ? n13532 : n13322;
  // upstream/rtl/eeprom_93c46:155
  assign n13569 = n13590 ? n13534 : n13262;
  // upstream/rtl/eeprom_93c46:155
  assign n13570 = n13591 ? n13536 : n13263;
  // upstream/rtl/eeprom_93c46:155
  assign n13571 = n13592 ? n13538 : n13264;
  // upstream/rtl/eeprom_93c46:155
  assign n13572 = n13593 ? n13540 : pending_waddr;
  // upstream/rtl/eeprom_93c46:155
  assign n13573 = n13594 ? n13542 : pending_wdata;
  // upstream/rtl/eeprom_93c46:155
  assign n13577 = n13598 ? n13550 : read_count;
  // upstream/rtl/eeprom_93c46:155
  assign n13583 = cs_in ? n13561 : n13270;
  // upstream/rtl/eeprom_93c46:155
  assign n13584 = n13327 & cs_in;
  // upstream/rtl/eeprom_93c46:155
  assign n13585 = n13327 & cs_in;
  // upstream/rtl/eeprom_93c46:155
  assign n13586 = cs_in ? n13565 : data_buf;
  // upstream/rtl/eeprom_93c46:155
  assign n13587 = n13327 & cs_in;
  // upstream/rtl/eeprom_93c46:155
  assign n13588 = n13327 & cs_in;
  // upstream/rtl/eeprom_93c46:155
  assign n13589 = cs_in ? n13568 : n13259;
  // upstream/rtl/eeprom_93c46:155
  assign n13590 = n13327 & cs_in;
  // upstream/rtl/eeprom_93c46:155
  assign n13591 = n13327 & cs_in;
  // upstream/rtl/eeprom_93c46:155
  assign n13592 = n13327 & cs_in;
  // upstream/rtl/eeprom_93c46:155
  assign n13593 = n13327 & cs_in;
  // upstream/rtl/eeprom_93c46:155
  assign n13594 = n13327 & cs_in;
  // upstream/rtl/eeprom_93c46:155
  assign n13598 = n13327 & cs_in;
  // upstream/rtl/eeprom_93c46:155
  assign n13599 = cs_in ? n13323 : last_read_data;
  // upstream/rtl/eeprom_93c46:155
  assign n13600 = cs_in ? n13324 : read_word0;
  // upstream/rtl/eeprom_93c46:155
  assign n13601 = cs_in ? n13325 : read_word0_addr;
  // upstream/rtl/eeprom_93c46:134
  assign n13608 = soft_reset ? 4'b0001 : n13583;
  // upstream/rtl/eeprom_93c46:134
  assign n13610 = soft_reset ? 1'b0 : clk_in;
  // upstream/rtl/eeprom_93c46:134
  assign n13611 = soft_reset ? we_r : n13562;
  // upstream/rtl/eeprom_93c46:134
  assign n13613 = soft_reset ? 8'b00000000 : n13564;
  // upstream/rtl/eeprom_93c46:134
  assign n13615 = soft_reset ? 16'b0000000000000000 : n13586;
  // upstream/rtl/eeprom_93c46:134
  assign n13617 = soft_reset ? 5'b00000 : n13566;
  // upstream/rtl/eeprom_93c46:134
  assign n13619 = soft_reset ? 1'b1 : n13567;
  // upstream/rtl/eeprom_93c46:134
  assign n13620 = soft_reset ? n13259 : n13589;
  // upstream/rtl/eeprom_93c46:134
  assign n13622 = soft_reset ? 2'b00 : n13569;
  // upstream/rtl/eeprom_93c46:134
  assign n13624 = soft_reset ? 1'b0 : n13570;
  // upstream/rtl/eeprom_93c46:134
  assign n13625 = soft_reset ? n13264 : n13571;
  // upstream/rtl/eeprom_93c46:134
  assign n13626 = soft_reset ? pending_waddr : n13572;
  // upstream/rtl/eeprom_93c46:134
  assign n13627 = soft_reset ? pending_wdata : n13573;
  // upstream/rtl/eeprom_93c46:134
  assign n13631 = soft_reset ? read_count : n13577;
  // upstream/rtl/eeprom_93c46:134
  assign n13632 = soft_reset ? last_read_data : n13599;
  // upstream/rtl/eeprom_93c46:134
  assign n13633 = soft_reset ? read_word0 : n13600;
  // upstream/rtl/eeprom_93c46:134
  assign n13634 = soft_reset ? read_word0_addr : n13601;
  // upstream/rtl/eeprom_93c46:124
  assign n13641 = n13267 ? 4'b0001 : n13608;
  // upstream/rtl/eeprom_93c46:124
  assign n13643 = n13267 ? 1'b0 : n13610;
  // upstream/rtl/eeprom_93c46:124
  assign n13645 = n13267 ? 1'b0 : n13611;
  // upstream/rtl/eeprom_93c46:124
  assign n13647 = n13267 ? 8'b00000000 : n13613;
  // upstream/rtl/eeprom_93c46:124
  assign n13649 = n13267 ? 16'b0000000000000000 : n13615;
  // upstream/rtl/eeprom_93c46:124
  assign n13651 = n13267 ? 5'b00000 : n13617;
  // upstream/rtl/eeprom_93c46:124
  assign n13653 = n13267 ? 1'b1 : n13619;
  // upstream/rtl/eeprom_93c46:124
  assign n13654 = n13267 ? n13259 : n13620;
  // upstream/rtl/eeprom_93c46:124
  assign n13656 = n13267 ? 2'b00 : n13622;
  // upstream/rtl/eeprom_93c46:124
  assign n13658 = n13267 ? 1'b0 : n13624;
  // upstream/rtl/eeprom_93c46:124
  assign n13659 = n13267 ? n13264 : n13625;
  // upstream/rtl/eeprom_93c46:124
  assign n13660 = n13267 ? pending_waddr : n13626;
  // upstream/rtl/eeprom_93c46:124
  assign n13661 = n13267 ? pending_wdata : n13627;
  // upstream/rtl/eeprom_93c46:124
  assign n13665 = n13267 ? read_count : n13631;
  // upstream/rtl/eeprom_93c46:124
  assign n13666 = n13267 ? last_read_data : n13632;
  // upstream/rtl/eeprom_93c46:124
  assign n13667 = n13267 ? read_word0 : n13633;
  // upstream/rtl/eeprom_93c46:124
  assign n13668 = n13267 ? read_word0_addr : n13634;
  // upstream/rtl/eeprom_93c46:118
  assign n13675 = ss_set ? 4'b0001 : n13641;
  // upstream/rtl/eeprom_93c46:118
  assign n13676 = ss_set ? clk_r : n13643;
  // upstream/rtl/eeprom_93c46:118
  assign n13677 = ss_set ? n13265 : n13645;
  // upstream/rtl/eeprom_93c46:118
  assign n13678 = ss_set ? opcode : n13647;
  // upstream/rtl/eeprom_93c46:118
  assign n13679 = ss_set ? data_buf : n13649;
  // upstream/rtl/eeprom_93c46:118
  assign n13680 = ss_set ? cycles : n13651;
  // upstream/rtl/eeprom_93c46:118
  assign n13681 = ss_set ? n13266 : n13653;
  // upstream/rtl/eeprom_93c46:118
  assign n13682 = ss_set ? n13259 : n13654;
  // upstream/rtl/eeprom_93c46:118
  assign n13684 = ss_set ? 2'b00 : n13656;
  // upstream/rtl/eeprom_93c46:118
  assign n13685 = ss_set ? n13263 : n13658;
  // upstream/rtl/eeprom_93c46:118
  assign n13686 = ss_set ? n13264 : n13659;
  // upstream/rtl/eeprom_93c46:118
  assign n13687 = ss_set ? pending_waddr : n13660;
  // upstream/rtl/eeprom_93c46:118
  assign n13688 = ss_set ? pending_wdata : n13661;
  // upstream/rtl/eeprom_93c46:118
  assign n13692 = ss_set ? read_count : n13665;
  // upstream/rtl/eeprom_93c46:118
  assign n13693 = ss_set ? last_read_data : n13666;
  // upstream/rtl/eeprom_93c46:118
  assign n13694 = ss_set ? read_word0 : n13667;
  // upstream/rtl/eeprom_93c46:118
  assign n13695 = ss_set ? read_word0_addr : n13668;
  // upstream/rtl/eeprom_93c46:28
  assign n13729 = {read_count, read_word0, read_word0_addr, last_read_data, 16'b0000000000000000, n13203};
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13730 <= n13675;
  initial
    n13730 = 4'b0001;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13731 <= n13676;
  initial
    n13731 = 1'b0;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13732 <= n13677;
  initial
    n13732 = 1'b0;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13733 <= n13678;
  initial
    n13733 = 8'b00000000;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13734 <= n13679;
  initial
    n13734 = 16'b0000000000000000;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13735 <= n13680;
  initial
    n13735 = 5'b00000;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13736 <= n13681;
  initial
    n13736 = 1'b1;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13737 <= n13257;
  initial
    n13737 = 1'b0;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13738 <= n13682;
  initial
    n13738 = 7'b0000000;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13739 <= n13260;
  initial
    n13739 = 8'b00000000;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13740 <= n13684;
  initial
    n13740 = 2'b00;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13741 <= n13685;
  initial
    n13741 = 1'b0;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13742 <= n13686;
  initial
    n13742 = 6'b000000;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13743 <= n13687;
  initial
    n13743 = 6'b000000;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13744 <= n13688;
  initial
    n13744 = 16'b0000000000000000;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13745 <= n13692;
  initial
    n13745 = 8'b00000000;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13746 <= n13693;
  initial
    n13746 = 16'b0000000000000000;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13747 <= n13694;
  initial
    n13747 = 16'b0000000000000000;
  // upstream/rtl/eeprom_93c46:82
  always @(posedge clk_sys)
    n13748 <= n13695;
  initial
    n13748 = 6'b000000;
endmodule
