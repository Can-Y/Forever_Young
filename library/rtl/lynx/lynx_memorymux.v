// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_memorymux
  (input  clk,
   input  ce,
   input  reset,
   input  bus_request,
   input  bus_rnw,
   input  [15:0] bus_addr,
   input  [7:0] bus_datawrite,
   output [7:0] bus_dataread,
   output bus_done,
   output ramaccess,
   input  cheatoverwrite,
   input  [7:0] cheatdata,
   output [7:0] regbus_din,
   output [8:0] regbus_adr,
   output regbus_wren,
   input  [7:0] regbus_dout,
   input  cpu_idle,
   input  dma_active,
   input  [15:0] dma_ram_address,
   input  [15:0] gpu_ram_address,
   input  [7:0] gpuram_datawrite,
   input  gpuram_wren,
   output [7:0] dmagpuram_dataread,
   output cart_strobe0,
   output cart_strobe1,
   input  cart_wait,
   output serdat_read,
   input  [7:0] rom_data,
   output [3:0] mapctl,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [2:0] state;
  wire mappedsuzy;
  wire mappedmikey;
  wire mappedrom;
  wire mappedvector;
  wire [7:0] mappedreg;
  wire [8:0] rom_address;
  wire rom_lastbank;
  wire [15:0] ram_address;
  wire [7:0] ram_datawrite;
  wire ram_we;
  wire ram_we_muxed;
  wire [7:0] ram_dataread;
  wire [7:0] ram_lastbank;
  wire wait_cnt;
  wire [3:0] ss_memory;
  wire [3:0] ss_memory_back;
  wire [63:0] \iss_memory.bus_dout ;
  wire n1090;
  wire [15:0] n1091;
  wire n1093;
  wire n1094;
  wire [15:0] n1095;
  wire n1097;
  wire n1098;
  wire n1099;
  wire n1100;
  wire n1101;
  wire [7:0] n1102;


  wire [3:0] n1123;
  wire n1124;
  wire [4:0] n1126;
  wire n1127;
  wire [5:0] n1128;
  wire n1129;
  wire [6:0] n1130;
  wire n1131;
  wire [7:0] n1132;
  wire [8:0] n1133;
  wire n1135;
  wire n1136;
  wire n1138;
  wire n1139;
  wire n1140;
  wire n1143;
  wire n1144;
  wire n1146;
  wire n1147;
  wire n1148;
  wire n1151;
  wire n1152;
  wire n1154;
  wire n1155;
  wire n1156;
  wire [3:0] n1158;
  wire n1162;
  wire n1163;
  wire n1164;
  wire n1165;
  wire n1166;
  wire n1167;
  wire n1168;
  wire n1169;
  wire [31:0] n1170;
  wire n1172;
  wire [31:0] n1173;
  wire [31:0] n1175;
  wire n1176;
  wire n1177;
  wire n1179;
  wire n1180;
  wire n1181;
  wire n1182;
  wire n1183;
  wire n1184;
  wire n1185;
  wire n1186;
  wire n1187;
  wire [2:0] n1190;
  wire n1191;
  wire n1192;
  wire n1193;
  wire n1194;
  wire n1196;
  wire n1197;
  wire n1199;
  wire n1200;
  wire n1202;
  wire n1203;
  wire n1205;
  wire n1206;
  wire n1207;
  wire [8:0] n1208;
  wire n1210;
  wire n1212;
  wire n1213;
  wire [2:0] n1216;
  wire [8:0] n1217;
  wire [7:0] n1218;
  wire [8:0] n1219;
  wire n1222;
  wire [2:0] n1224;
  wire n1226;
  wire n1227;
  wire n1229;
  wire n1231;
  wire n1232;
  wire n1233;
  wire n1234;
  wire n1235;
  wire n1236;
  wire n1239;
  wire n1240;
  wire [2:0] n1243;
  wire n1244;
  wire n1246;
  wire [7:0] n1247;
  wire n1248;
  wire n1251;
  wire [7:0] n1252;
  wire n1254;
  wire [2:0] n1257;
  wire n1260;
  wire [7:0] n1261;
  wire n1263;
  wire n1264;
  wire [2:0] n1265;
  wire n1266;
  wire n1268;
  wire [7:0] n1269;
  wire n1270;
  wire n1271;
  wire [7:0] n1272;
  wire [8:0] n1273;
  wire n1275;
  wire [2:0] n1276;
  wire n1277;
  wire n1279;
  wire [7:0] n1280;
  wire n1282;
  wire n1283;
  wire [7:0] n1284;
  wire [8:0] n1285;
  wire n1287;
  wire [2:0] n1288;
  wire n1289;
  wire n1290;
  wire n1291;
  wire n1292;
  wire n1293;
  wire n1295;
  wire [7:0] n1296;
  wire n1298;
  wire n1300;
  wire [7:0] n1301;
  wire [8:0] n1302;
  wire n1304;
  wire [2:0] n1305;
  wire n1306;
  wire n1307;
  wire n1308;
  wire n1309;
  wire n1310;
  wire n1312;
  wire [7:0] n1313;
  wire n1314;
  wire n1316;
  wire [31:0] n1317;
  wire n1319;
  wire n1322;
  wire [2:0] n1324;
  wire n1326;
  wire [31:0] n1327;
  wire n1329;
  wire n1332;
  wire [2:0] n1334;
  wire n1336;
  wire [31:0] n1337;
  wire n1339;
  wire n1342;
  wire [2:0] n1344;
  wire n1346;
  wire [7:0] n1347;
  wire [31:0] n1348;
  wire n1350;
  wire n1353;
  wire n1355;
  wire [2:0] n1357;
  wire n1359;
  wire [31:0] n1360;
  wire n1362;
  wire n1363;
  wire n1364;
  wire n1367;
  wire [2:0] n1369;
  wire n1371;
  wire [31:0] n1372;
  wire n1374;
  wire n1377;
  wire [2:0] n1379;
  wire n1381;
  wire [6:0] n1382;
  reg [7:0] n1384;
  reg n1387;
  reg n1390;
  reg [7:0] n1392;
  reg [8:0] n1394;
  reg n1397;
  reg [2:0] n1400;
  reg n1402;
  reg n1404;
  reg n1406;
  reg n1408;
  reg n1410;
  reg n1413;
  reg [7:0] n1416;
  reg n1418;
  wire [7:0] n1419;
  wire n1420;
  wire n1421;
  wire [7:0] n1422;
  wire [8:0] n1423;
  wire n1424;
  wire [2:0] n1425;
  wire n1426;
  wire n1427;
  wire n1428;
  wire n1429;
  wire n1430;
  wire n1431;
  wire [7:0] n1432;
  wire n1433;
  wire [7:0] n1434;
  wire n1436;
  wire n1438;
  wire [7:0] n1439;
  wire [8:0] n1440;
  wire n1442;
  wire [2:0] n1444;
  wire n1445;
  wire n1446;
  wire n1447;
  wire n1448;
  wire n1450;
  wire n1452;
  wire [7:0] n1454;
  wire n1456;
  reg [7:0] n1473;
  reg n1474;
  reg n1475;
  reg [7:0] n1476;
  reg [8:0] n1477;
  reg n1478;
  reg [2:0] n1479;
  reg n1480;
  reg n1481;
  reg n1482;
  reg n1483;
  reg n1484;
  reg n1485;

  reg [7:0] n1487;
  reg [7:0] n1488;
  reg n1491;

  assign bus_dataread = n1473; //(module output)
  assign bus_done = n1474; //(module output)
  assign ramaccess = n1475; //(module output)
  assign regbus_din = n1476; //(module output)
  assign regbus_adr = n1477; //(module output)
  assign regbus_wren = n1478; //(module output)
  assign dmagpuram_dataread = ram_dataread; //(module output)
  assign cart_strobe0 = n1140; //(module output)
  assign cart_strobe1 = n1148; //(module output)
  assign serdat_read = n1156; //(module output)
  assign mapctl = n1123; //(module output)
  assign ssbus_dout = \iss_memory.bus_dout ; //(module output)
  // memorymux:69
  assign state = n1479;
  // memorymux:71
  assign mappedsuzy = n1480;
  // memorymux:72
  assign mappedmikey = n1481;
  // memorymux:73
  assign mappedrom = n1482;
  // memorymux:74
  assign mappedvector = n1483;
  // memorymux:75
  assign mappedreg = n1132;
  // memorymux:77
  assign rom_address = n1133;
  // memorymux:78
  assign rom_lastbank = n1484;
  // memorymux:81
  assign ram_address = n1091;
  // memorymux:82
  assign ram_datawrite = n1102;
  // memorymux:83
  assign ram_we = n1485;
  // memorymux:84
  assign ram_we_muxed = n1098;
  // memorymux:85
  assign ram_dataread = n1487;
  // memorymux:86
  assign ram_lastbank = n1488;
  // memorymux:91
  assign wait_cnt = n1491;
  // memorymux:95
  assign ss_memory_back = n1158;
  // memorymux:99
  lynx_ereg_ss_0_7e930f9876 iss_memory (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_memory_back),
    .bus_dout(\iss_memory.bus_dout ),
    .dout(ss_memory));
  // memorymux:101
  assign n1090 = dma_active & cpu_idle;
  // memorymux:101
  assign n1091 = n1090 ? dma_ram_address : n1095;
  // memorymux:102
  assign n1093 = ~dma_active;
  // memorymux:102
  assign n1094 = n1093 & cpu_idle;
  // memorymux:101
  assign n1095 = n1094 ? gpu_ram_address : bus_addr;
  // memorymux:105
  assign n1097 = dma_active & cpu_idle;
  // memorymux:105
  assign n1098 = n1097 ? 1'b0 : n1101;
  // memorymux:106
  assign n1099 = ~dma_active;
  // memorymux:106
  assign n1100 = n1099 & cpu_idle;
  // memorymux:105
  assign n1101 = n1100 ? gpuram_wren : ram_we;
  // memorymux:109
  assign n1102 = cpu_idle ? gpuram_datawrite : bus_datawrite;
  // memorymux:126
  assign n1123 = mappedreg[3:0];
  // memorymux:127
  assign n1124 = ~mappedvector;
  // memorymux:127
  assign n1126 = {4'b0000, n1124};
  // memorymux:127
  assign n1127 = ~mappedrom;
  // memorymux:127
  assign n1128 = {n1126, n1127};
  // memorymux:127
  assign n1129 = ~mappedmikey;
  // memorymux:127
  assign n1130 = {n1128, n1129};
  // memorymux:127
  assign n1131 = ~mappedsuzy;
  // memorymux:127
  assign n1132 = {n1130, n1131};
  // memorymux:129
  assign n1133 = bus_addr[8:0];
  // memorymux:133
  assign n1135 = bus_rnw & bus_request;
  // memorymux:133
  assign n1136 = mappedsuzy & n1135;
  // memorymux:133
  assign n1138 = bus_addr == 16'b1111110010110010;
  // memorymux:133
  assign n1139 = n1138 & n1136;
  // memorymux:133
  assign n1140 = n1139 ? 1'b1 : 1'b0;
  // memorymux:134
  assign n1143 = bus_rnw & bus_request;
  // memorymux:134
  assign n1144 = mappedsuzy & n1143;
  // memorymux:134
  assign n1146 = bus_addr == 16'b1111110010110011;
  // memorymux:134
  assign n1147 = n1146 & n1144;
  // memorymux:134
  assign n1148 = n1147 ? 1'b1 : 1'b0;
  // memorymux:136
  assign n1151 = bus_rnw & bus_request;
  // memorymux:136
  assign n1152 = mappedmikey & n1151;
  // memorymux:136
  assign n1154 = bus_addr == 16'b1111110110001101;
  // memorymux:136
  assign n1155 = n1154 & n1152;
  // memorymux:136
  assign n1156 = n1155 ? 1'b1 : 1'b0;
  // memorymux:138
  assign n1158 = mappedreg[3:0];
  // memorymux:147
  assign n1162 = ss_memory[0];
  // memorymux:147
  assign n1163 = ~n1162;
  // memorymux:148
  assign n1164 = ss_memory[1];
  // memorymux:148
  assign n1165 = ~n1164;
  // memorymux:149
  assign n1166 = ss_memory[2];
  // memorymux:149
  assign n1167 = ~n1166;
  // memorymux:150
  assign n1168 = ss_memory[3];
  // memorymux:150
  assign n1169 = ~n1168;
  // memorymux:166
  assign n1170 = {31'b0, wait_cnt};  // uext
  // memorymux:166
  assign n1172 = $signed(n1170) > $signed(32'b00000000000000000000000000000000);
  // memorymux:167
  assign n1173 = {31'b0, wait_cnt};  // uext
  // memorymux:167
  assign n1175 = n1173 - 32'b00000000000000000000000000000001;
  // memorymux:167
  assign n1176 = n1175[0];  // trunc
  // memorymux:166
  assign n1177 = n1172 ? n1176 : wait_cnt;
  // memorymux:176
  assign n1179 = bus_addr == 16'b1111111111111001;
  // memorymux:180
  assign n1180 = bus_datawrite[0];
  // memorymux:180
  assign n1181 = ~n1180;
  // memorymux:181
  assign n1182 = bus_datawrite[1];
  // memorymux:181
  assign n1183 = ~n1182;
  // memorymux:182
  assign n1184 = bus_datawrite[2];
  // memorymux:182
  assign n1185 = ~n1184;
  // memorymux:183
  assign n1186 = bus_datawrite[3];
  // memorymux:183
  assign n1187 = ~n1186;
  // memorymux:177
  assign n1190 = bus_rnw ? 3'b001 : 3'b110;
  // memorymux:177
  assign n1191 = bus_rnw ? mappedsuzy : n1181;
  // memorymux:177
  assign n1192 = bus_rnw ? mappedmikey : n1183;
  // memorymux:177
  assign n1193 = bus_rnw ? mappedrom : n1185;
  // memorymux:177
  assign n1194 = bus_rnw ? mappedvector : n1187;
  // memorymux:187
  assign n1196 = $unsigned(bus_addr) >= $unsigned(16'b1111110000000000);
  // memorymux:187
  assign n1197 = n1196 & mappedsuzy;
  // memorymux:187
  assign n1199 = $unsigned(bus_addr) < $unsigned(16'b1111110011111111);
  // memorymux:187
  assign n1200 = n1199 & n1197;
  // memorymux:187
  assign n1202 = $unsigned(bus_addr) >= $unsigned(16'b1111110100000000);
  // memorymux:187
  assign n1203 = n1202 & mappedmikey;
  // memorymux:187
  assign n1205 = $unsigned(bus_addr) < $unsigned(16'b1111110111111111);
  // memorymux:187
  assign n1206 = n1205 & n1203;
  // memorymux:187
  assign n1207 = n1200 | n1206;
  // memorymux:189
  assign n1208 = bus_addr[8:0];
  // memorymux:190
  assign n1210 = bus_addr == 16'b1111110010110010;
  // memorymux:190
  assign n1212 = bus_addr == 16'b1111110010110011;
  // memorymux:190
  assign n1213 = n1210 | n1212;
  // memorymux:190
  assign n1216 = n1213 ? 3'b101 : 3'b010;
  // memorymux:198
  assign n1217 = bus_addr[8:0];
  // memorymux:188
  assign n1218 = bus_rnw ? n1476 : bus_datawrite;
  // memorymux:188
  assign n1219 = bus_rnw ? n1208 : n1217;
  // memorymux:188
  assign n1222 = bus_rnw ? 1'b0 : 1'b1;
  // memorymux:188
  assign n1224 = bus_rnw ? n1216 : 3'b110;
  // memorymux:202
  assign n1226 = $unsigned(bus_addr) >= $unsigned(16'b1111111111111010);
  // memorymux:202
  assign n1227 = mappedvector & n1226;
  // memorymux:202
  assign n1229 = $unsigned(bus_addr) >= $unsigned(16'b1111111000000000);
  // memorymux:202
  assign n1231 = $unsigned(bus_addr) < $unsigned(16'b1111111111111001);
  // memorymux:202
  assign n1232 = n1231 & n1229;
  // memorymux:202
  assign n1233 = mappedrom & n1232;
  // memorymux:202
  assign n1234 = n1227 | n1233;
  // memorymux:204
  assign n1235 = rom_address[8];
  // memorymux:204
  assign n1236 = rom_lastbank == n1235;
  // memorymux:204
  assign n1239 = n1236 ? 1'b0 : 1'b1;
  // memorymux:207
  assign n1240 = rom_address[8];
  // memorymux:203
  assign n1243 = bus_rnw ? 3'b011 : 3'b110;
  // memorymux:202
  assign n1244 = n1266 ? n1240 : rom_lastbank;
  // memorymux:203
  assign n1246 = bus_rnw ? n1239 : 1'b1;
  // memorymux:215
  assign n1247 = bus_addr[15:8];
  // memorymux:215
  assign n1248 = ram_lastbank == n1247;
  // memorymux:215
  assign n1251 = n1248 ? 1'b0 : 1'b1;
  // memorymux:218
  assign n1252 = bus_addr[15:8];
  // memorymux:214
  assign n1254 = bus_rnw ? 1'b1 : n1475;
  // memorymux:214
  assign n1257 = bus_rnw ? 3'b100 : 3'b110;
  // memorymux:214
  assign n1260 = bus_rnw ? 1'b0 : 1'b1;
  // memorymux:214
  assign n1261 = bus_rnw ? n1252 : ram_lastbank;
  // memorymux:214
  assign n1263 = bus_rnw ? n1251 : 1'b1;
  // memorymux:202
  assign n1264 = n1234 ? n1475 : n1254;
  // memorymux:202
  assign n1265 = n1234 ? n1243 : n1257;
  // memorymux:202
  assign n1266 = bus_rnw & n1234;
  // memorymux:202
  assign n1268 = n1234 ? 1'b0 : n1260;
  // memorymux:202
  assign n1269 = n1234 ? ram_lastbank : n1261;
  // memorymux:202
  assign n1270 = n1234 ? n1246 : n1263;
  // memorymux:187
  assign n1271 = n1207 ? n1475 : n1264;
  // memorymux:187
  assign n1272 = n1207 ? n1218 : n1476;
  // memorymux:187
  assign n1273 = n1207 ? n1219 : n1477;
  // memorymux:187
  assign n1275 = n1207 ? n1222 : 1'b0;
  // memorymux:187
  assign n1276 = n1207 ? n1224 : n1265;
  // memorymux:187
  assign n1277 = n1207 ? rom_lastbank : n1244;
  // memorymux:187
  assign n1279 = n1207 ? 1'b0 : n1268;
  // memorymux:187
  assign n1280 = n1207 ? ram_lastbank : n1269;
  // memorymux:187
  assign n1282 = n1207 ? 1'b1 : n1270;
  // memorymux:176
  assign n1283 = n1179 ? n1475 : n1271;
  // memorymux:176
  assign n1284 = n1179 ? n1476 : n1272;
  // memorymux:176
  assign n1285 = n1179 ? n1477 : n1273;
  // memorymux:176
  assign n1287 = n1179 ? 1'b0 : n1275;
  // memorymux:176
  assign n1288 = n1179 ? n1190 : n1276;
  // memorymux:173
  assign n1289 = n1306 ? n1191 : mappedsuzy;
  // memorymux:173
  assign n1290 = n1307 ? n1192 : mappedmikey;
  // memorymux:173
  assign n1291 = n1308 ? n1193 : mappedrom;
  // memorymux:173
  assign n1292 = n1309 ? n1194 : mappedvector;
  // memorymux:176
  assign n1293 = n1179 ? rom_lastbank : n1277;
  // memorymux:176
  assign n1295 = n1179 ? 1'b0 : n1279;
  // memorymux:176
  assign n1296 = n1179 ? ram_lastbank : n1280;
  // memorymux:176
  assign n1298 = n1179 ? 1'b1 : n1282;
  // memorymux:173
  assign n1300 = bus_request ? n1283 : n1475;
  // memorymux:173
  assign n1301 = bus_request ? n1284 : n1476;
  // memorymux:173
  assign n1302 = bus_request ? n1285 : n1477;
  // memorymux:173
  assign n1304 = bus_request ? n1287 : 1'b0;
  // memorymux:173
  assign n1305 = bus_request ? n1288 : state;
  // memorymux:173
  assign n1306 = n1179 & bus_request;
  // memorymux:173
  assign n1307 = n1179 & bus_request;
  // memorymux:173
  assign n1308 = n1179 & bus_request;
  // memorymux:173
  assign n1309 = n1179 & bus_request;
  // memorymux:173
  assign n1310 = bus_request ? n1293 : rom_lastbank;
  // memorymux:173
  assign n1312 = bus_request ? n1295 : 1'b0;
  // memorymux:173
  assign n1313 = bus_request ? n1296 : ram_lastbank;
  // memorymux:173
  assign n1314 = bus_request ? n1298 : n1177;
  // memorymux:172
  assign n1316 = state == 3'b000;
  // memorymux:231
  assign n1317 = {31'b0, wait_cnt};  // uext
  // memorymux:231
  assign n1319 = n1317 == 32'b00000000000000000000000000000000;
  // memorymux:231
  assign n1322 = n1319 ? 1'b1 : 1'b0;
  // memorymux:231
  assign n1324 = n1319 ? 3'b000 : state;
  // memorymux:229
  assign n1326 = state == 3'b001;
  // memorymux:238
  assign n1327 = {31'b0, wait_cnt};  // uext
  // memorymux:238
  assign n1329 = n1327 == 32'b00000000000000000000000000000000;
  // memorymux:238
  assign n1332 = n1329 ? 1'b1 : 1'b0;
  // memorymux:238
  assign n1334 = n1329 ? 3'b000 : state;
  // memorymux:236
  assign n1336 = state == 3'b010;
  // memorymux:245
  assign n1337 = {31'b0, wait_cnt};  // uext
  // memorymux:245
  assign n1339 = n1337 == 32'b00000000000000000000000000000000;
  // memorymux:245
  assign n1342 = n1339 ? 1'b1 : 1'b0;
  // memorymux:245
  assign n1344 = n1339 ? 3'b000 : state;
  // memorymux:243
  assign n1346 = state == 3'b011;
  // memorymux:251
  assign n1347 = cheatoverwrite ? cheatdata : ram_dataread;
  // memorymux:256
  assign n1348 = {31'b0, wait_cnt};  // uext
  // memorymux:256
  assign n1350 = n1348 == 32'b00000000000000000000000000000000;
  // memorymux:256
  assign n1353 = n1350 ? 1'b1 : 1'b0;
  // memorymux:256
  assign n1355 = n1350 ? 1'b0 : n1475;
  // memorymux:256
  assign n1357 = n1350 ? 3'b000 : state;
  // memorymux:250
  assign n1359 = state == 3'b100;
  // memorymux:264
  assign n1360 = {31'b0, wait_cnt};  // uext
  // memorymux:264
  assign n1362 = n1360 == 32'b00000000000000000000000000000000;
  // memorymux:264
  assign n1363 = ~cart_wait;
  // memorymux:264
  assign n1364 = n1363 & n1362;
  // memorymux:264
  assign n1367 = n1364 ? 1'b1 : 1'b0;
  // memorymux:264
  assign n1369 = n1364 ? 3'b000 : state;
  // memorymux:262
  assign n1371 = state == 3'b101;
  // memorymux:270
  assign n1372 = {31'b0, wait_cnt};  // uext
  // memorymux:270
  assign n1374 = n1372 == 32'b00000000000000000000000000000000;
  // memorymux:270
  assign n1377 = n1374 ? 1'b1 : 1'b0;
  // memorymux:270
  assign n1379 = n1374 ? 3'b000 : state;
  // memorymux:269
  assign n1381 = state == 3'b110;
  // memorymux:170
  assign n1382 = {n1381, n1371, n1359, n1346, n1336, n1326, n1316};
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1384 = n1473;
      7'b0100000: n1384 = regbus_dout;
      7'b0010000: n1384 = n1347;
      7'b0001000: n1384 = rom_data;
      7'b0000100: n1384 = regbus_dout;
      7'b0000010: n1384 = mappedreg;
      7'b0000001: n1384 = n1473;
      default: n1384 = 8'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1387 = n1377;
      7'b0100000: n1387 = n1367;
      7'b0010000: n1387 = n1353;
      7'b0001000: n1387 = n1342;
      7'b0000100: n1387 = n1332;
      7'b0000010: n1387 = n1322;
      7'b0000001: n1387 = 1'b0;
      default: n1387 = 1'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1390 = n1475;
      7'b0100000: n1390 = n1475;
      7'b0010000: n1390 = n1355;
      7'b0001000: n1390 = n1475;
      7'b0000100: n1390 = n1475;
      7'b0000010: n1390 = n1475;
      7'b0000001: n1390 = n1300;
      default: n1390 = 1'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1392 = n1476;
      7'b0100000: n1392 = n1476;
      7'b0010000: n1392 = n1476;
      7'b0001000: n1392 = n1476;
      7'b0000100: n1392 = n1476;
      7'b0000010: n1392 = n1476;
      7'b0000001: n1392 = n1301;
      default: n1392 = 8'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1394 = n1477;
      7'b0100000: n1394 = n1477;
      7'b0010000: n1394 = n1477;
      7'b0001000: n1394 = n1477;
      7'b0000100: n1394 = n1477;
      7'b0000010: n1394 = n1477;
      7'b0000001: n1394 = n1302;
      default: n1394 = 9'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1397 = 1'b0;
      7'b0100000: n1397 = 1'b0;
      7'b0010000: n1397 = 1'b0;
      7'b0001000: n1397 = 1'b0;
      7'b0000100: n1397 = 1'b0;
      7'b0000010: n1397 = 1'b0;
      7'b0000001: n1397 = n1304;
      default: n1397 = 1'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1400 = n1379;
      7'b0100000: n1400 = n1369;
      7'b0010000: n1400 = n1357;
      7'b0001000: n1400 = n1344;
      7'b0000100: n1400 = n1334;
      7'b0000010: n1400 = n1324;
      7'b0000001: n1400 = n1305;
      default: n1400 = 3'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1402 = mappedsuzy;
      7'b0100000: n1402 = mappedsuzy;
      7'b0010000: n1402 = mappedsuzy;
      7'b0001000: n1402 = mappedsuzy;
      7'b0000100: n1402 = mappedsuzy;
      7'b0000010: n1402 = mappedsuzy;
      7'b0000001: n1402 = n1289;
      default: n1402 = 1'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1404 = mappedmikey;
      7'b0100000: n1404 = mappedmikey;
      7'b0010000: n1404 = mappedmikey;
      7'b0001000: n1404 = mappedmikey;
      7'b0000100: n1404 = mappedmikey;
      7'b0000010: n1404 = mappedmikey;
      7'b0000001: n1404 = n1290;
      default: n1404 = 1'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1406 = mappedrom;
      7'b0100000: n1406 = mappedrom;
      7'b0010000: n1406 = mappedrom;
      7'b0001000: n1406 = mappedrom;
      7'b0000100: n1406 = mappedrom;
      7'b0000010: n1406 = mappedrom;
      7'b0000001: n1406 = n1291;
      default: n1406 = 1'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1408 = mappedvector;
      7'b0100000: n1408 = mappedvector;
      7'b0010000: n1408 = mappedvector;
      7'b0001000: n1408 = mappedvector;
      7'b0000100: n1408 = mappedvector;
      7'b0000010: n1408 = mappedvector;
      7'b0000001: n1408 = n1292;
      default: n1408 = 1'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1410 = rom_lastbank;
      7'b0100000: n1410 = rom_lastbank;
      7'b0010000: n1410 = rom_lastbank;
      7'b0001000: n1410 = rom_lastbank;
      7'b0000100: n1410 = rom_lastbank;
      7'b0000010: n1410 = rom_lastbank;
      7'b0000001: n1410 = n1310;
      default: n1410 = 1'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1413 = 1'b0;
      7'b0100000: n1413 = 1'b0;
      7'b0010000: n1413 = 1'b0;
      7'b0001000: n1413 = 1'b0;
      7'b0000100: n1413 = 1'b0;
      7'b0000010: n1413 = 1'b0;
      7'b0000001: n1413 = n1312;
      default: n1413 = 1'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1416 = ram_lastbank;
      7'b0100000: n1416 = ram_lastbank;
      7'b0010000: n1416 = ram_lastbank;
      7'b0001000: n1416 = ram_lastbank;
      7'b0000100: n1416 = ram_lastbank;
      7'b0000010: n1416 = ram_lastbank;
      7'b0000001: n1416 = n1313;
      default: n1416 = 8'bX;
    endcase
  // memorymux:170
  always @*
    case (n1382)
      7'b1000000: n1418 = n1177;
      7'b0100000: n1418 = n1177;
      7'b0010000: n1418 = n1177;
      7'b0001000: n1418 = n1177;
      7'b0000100: n1418 = n1177;
      7'b0000010: n1418 = n1177;
      7'b0000001: n1418 = n1314;
      default: n1418 = 1'bX;
    endcase
  // memorymux:160
  assign n1419 = ce ? n1384 : n1473;
  // memorymux:160
  assign n1420 = ce ? n1387 : n1474;
  // memorymux:160
  assign n1421 = ce ? n1390 : n1475;
  // memorymux:160
  assign n1422 = ce ? n1392 : n1476;
  // memorymux:160
  assign n1423 = ce ? n1394 : n1477;
  // memorymux:160
  assign n1424 = ce ? n1397 : n1478;
  // memorymux:160
  assign n1425 = ce ? n1400 : state;
  // memorymux:160
  assign n1426 = ce ? n1402 : mappedsuzy;
  // memorymux:160
  assign n1427 = ce ? n1404 : mappedmikey;
  // memorymux:160
  assign n1428 = ce ? n1406 : mappedrom;
  // memorymux:160
  assign n1429 = ce ? n1408 : mappedvector;
  // memorymux:160
  assign n1430 = ce ? n1410 : rom_lastbank;
  // memorymux:160
  assign n1431 = ce ? n1413 : ram_we;
  // memorymux:160
  assign n1432 = ce ? n1416 : ram_lastbank;
  // memorymux:160
  assign n1433 = ce ? n1418 : wait_cnt;
  // memorymux:144
  assign n1434 = reset ? n1473 : n1419;
  // memorymux:144
  assign n1436 = reset ? 1'b0 : n1420;
  // memorymux:144
  assign n1438 = reset ? 1'b0 : n1421;
  // memorymux:144
  assign n1439 = reset ? n1476 : n1422;
  // memorymux:144
  assign n1440 = reset ? n1477 : n1423;
  // memorymux:144
  assign n1442 = reset ? 1'b0 : n1424;
  // memorymux:144
  assign n1444 = reset ? 3'b000 : n1425;
  // memorymux:144
  assign n1445 = reset ? n1163 : n1426;
  // memorymux:144
  assign n1446 = reset ? n1165 : n1427;
  // memorymux:144
  assign n1447 = reset ? n1167 : n1428;
  // memorymux:144
  assign n1448 = reset ? n1169 : n1429;
  // memorymux:144
  assign n1450 = reset ? 1'b0 : n1430;
  // memorymux:144
  assign n1452 = reset ? 1'b0 : n1431;
  // memorymux:144
  assign n1454 = reset ? 8'b00000000 : n1432;
  // memorymux:144
  assign n1456 = reset ? 1'b0 : n1433;
  // memorymux:142
  always @(posedge clk)
    n1473 <= n1434;
  initial
    n1473 = 8'b00000000;
  // memorymux:142
  always @(posedge clk)
    n1474 <= n1436;
  initial
    n1474 = 1'b0;
  // memorymux:142
  always @(posedge clk)
    n1475 <= n1438;
  initial
    n1475 = 1'b0;
  // memorymux:142
  always @(posedge clk)
    n1476 <= n1439;
  initial
    n1476 = 8'b00000000;
  // memorymux:142
  always @(posedge clk)
    n1477 <= n1440;
  initial
    n1477 = 9'b000000000;
  // memorymux:142
  always @(posedge clk)
    n1478 <= n1442;
  initial
    n1478 = 1'b0;
  // memorymux:142
  always @(posedge clk)
    n1479 <= n1444;
  initial
    n1479 = 3'b000;
  // memorymux:142
  always @(posedge clk)
    n1480 <= n1445;
  // memorymux:142
  always @(posedge clk)
    n1481 <= n1446;
  // memorymux:142
  always @(posedge clk)
    n1482 <= n1447;
  // memorymux:142
  always @(posedge clk)
    n1483 <= n1448;
  // memorymux:142
  always @(posedge clk)
    n1484 <= n1450;
  initial
    n1484 = 1'b0;
  // memorymux:142
  always @(posedge clk)
    n1485 <= n1452;
  // memorymux:142
  always @(posedge clk)
    n1488 <= n1454;
  initial
    n1488 = 8'b00000000;
  // memorymux:142
  always @(posedge clk)
    n1491 <= n1456;
  initial
    n1491 = 1'b0;
  // Single clock, CE held, write first. No asynchronous RAM read.
  reg [7:0] ram [0:65535];
  integer init_addr;
  initial begin
    for (init_addr=0; init_addr<65536; init_addr=init_addr+1)
      ram[init_addr] = 8'd0;
  end
  always @(posedge clk) begin
    if (ce) begin
      if (ram_we_muxed) begin
        ram[ram_address] <= ram_datawrite;
        n1487 <= ram_datawrite;
      end else begin
        n1487 <= ram[ram_address];
      end
    end
  end
  // memorymux:118
endmodule
