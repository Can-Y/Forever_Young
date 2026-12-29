`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_serial_Barch
  (input  clk100,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   output irp_serial);
  wire [101:0] esc_n1191_o ;
  wire [31:0] n1192;
  wire [31:0] n1193;
  wire [27:0] n1194;
  wire n1195;
  wire n1196;
  wire n1197;
  wire [1:0] n1198;
  wire [3:0] n1199;
  wire n1200;
  wire [31:0] reg_siodata32;
  wire [15:0] reg_siomulti0;
  wire [15:0] reg_siomulti1;
  wire [15:0] reg_siomulti2;
  wire [15:0] reg_siomulti3;
  wire [15:0] reg_siocnt;
  wire [15:0] reg_siomlt_send;
  wire [15:0] reg_siodata8;
  wire [15:0] reg_rcnt;
  wire [15:0] reg_ir;
  wire [15:0] reg_joycnt;
  wire [31:0] reg_joy_recv;
  wire [31:0] reg_joy_trans;
  wire [15:0] reg_joystat;
  wire [15:0] siocnt_readback;
  wire siocnt_written;
  wire sio_start;
  wire [11:0] cycles;
  wire [4:0] bitcount;
  wire [31:0] esc_isiodata32_dout ;
  wire esc_isiodata32_written ;
  wire [3:0] esc_isiodata32_bena ;
  wire [101:0] n1221;
  wire [15:0] esc_isiomulti0_dout ;
  wire esc_isiomulti0_written ;
  wire [3:0] esc_isiomulti0_bena ;
  wire [101:0] n1224;
  wire [15:0] esc_isiomulti1_dout ;
  wire esc_isiomulti1_written ;
  wire [3:0] esc_isiomulti1_bena ;
  wire [101:0] n1227;
  wire [15:0] esc_isiomulti2_dout ;
  wire esc_isiomulti2_written ;
  wire [3:0] esc_isiomulti2_bena ;
  wire [101:0] n1230;
  wire [15:0] esc_isiomulti3_dout ;
  wire esc_isiomulti3_written ;
  wire [3:0] esc_isiomulti3_bena ;
  wire [101:0] n1233;
  wire [15:0] esc_isiocnt_dout ;
  wire [3:0] esc_isiocnt_bena ;
  wire [101:0] n1236;
  wire [15:0] esc_isiomlt_send_dout ;
  wire esc_isiomlt_send_written ;
  wire [3:0] esc_isiomlt_send_bena ;
  wire [101:0] n1240;
  wire [15:0] esc_isiodata8_dout ;
  wire esc_isiodata8_written ;
  wire [3:0] esc_isiodata8_bena ;
  wire [101:0] n1243;
  wire [15:0] esc_ircnt_dout ;
  wire esc_ircnt_written ;
  wire [3:0] esc_ircnt_bena ;
  wire [101:0] n1246;
  wire [15:0] esc_iir_dout ;
  wire esc_iir_written ;
  wire [3:0] esc_iir_bena ;
  wire [101:0] n1249;
  wire [15:0] esc_ijoycnt_dout ;
  wire esc_ijoycnt_written ;
  wire [3:0] esc_ijoycnt_bena ;
  wire [101:0] n1252;
  wire [31:0] esc_ijoy_recv_dout ;
  wire esc_ijoy_recv_written ;
  wire [3:0] esc_ijoy_recv_bena ;
  wire [101:0] n1255;
  wire [31:0] esc_ijoy_trans_dout ;
  wire esc_ijoy_trans_written ;
  wire [3:0] esc_ijoy_trans_bena ;
  wire [101:0] n1258;
  wire [15:0] esc_ijoystat_dout ;
  wire esc_ijoystat_written ;
  wire [3:0] esc_ijoystat_bena ;
  wire [101:0] n1261;
  wire [7:0] n1264;
  wire [8:0] n1265;
  wire [6:0] n1266;
  wire [15:0] n1267;
  wire [11:0] n1271;
  wire [11:0] n1272;
  wire n1273;
  wire n1274;
  wire n1276;
  wire n1277;
  wire n1278;
  wire n1280;
  wire n1281;
  wire n1282;
  wire n1283;
  wire [11:0] n1285;
  wire [11:0] n1287;
  wire [11:0] n1288;
  wire n1289;
  wire n1290;
  wire [31:0] n1291;
  wire n1293;
  wire n1294;
  wire n1295;
  wire [31:0] n1296;
  wire n1298;
  wire n1299;
  wire n1300;
  wire n1301;
  wire n1304;
  wire [31:0] n1305;
  wire [31:0] n1307;
  wire [4:0] n1308;
  wire n1310;
  wire n1312;
  wire [4:0] n1313;
  wire n1315;
  wire n1316;
  wire [11:0] n1317;
  wire [4:0] n1318;
  wire n1320;
  wire n1321;
  wire [11:0] n1322;
  wire [4:0] n1323;
  wire n1325;
  wire n1327;
  wire [11:0] n1328;
  wire [4:0] n1329;
  wire n1330;
  wire n1332;
  wire [11:0] n1334;
  wire [4:0] n1336;
  wire n1337;
  wire n1338;
  wire n1339;
  wire [101:0] n1345;
  wire [101:0] n1346;
  wire [101:0] n1347;
  wire [101:0] n1348;
  wire [101:0] n1349;
  wire [101:0] n1350;
  wire [101:0] n1351;
  wire [101:0] n1352;
  wire [101:0] n1353;
  wire [101:0] n1354;
  wire [101:0] n1355;
  wire [101:0] n1356;
  wire [101:0] n1357;
  reg n1358;
  reg n1359;
  reg [11:0] n1360;
  reg [4:0] n1361;
  assign irp_serial = n1358; //(module output)
  assign tx_gb_bus = n1357; // (inout - port)
  assign esc_n1191_o  = rx_gb_bus; // (inout - read)
  assign reg_siodata32 = esc_isiodata32_dout;
  assign reg_siomulti0 = esc_isiomulti0_dout;
  assign reg_siomulti1 = esc_isiomulti1_dout;
  assign reg_siomulti2 = esc_isiomulti2_dout;
  assign reg_siomulti3 = esc_isiomulti3_dout;
  assign reg_siocnt = esc_isiocnt_dout;
  assign reg_siomlt_send = esc_isiomlt_send_dout;
  assign reg_siodata8 = esc_isiodata8_dout;
  assign reg_rcnt = esc_ircnt_dout;
  assign reg_ir = esc_iir_dout;
  assign reg_joycnt = esc_ijoycnt_dout;
  assign reg_joy_recv = esc_ijoy_recv_dout;
  assign reg_joy_trans = esc_ijoy_trans_dout;
  assign reg_joystat = esc_ijoystat_dout;
  assign siocnt_readback = n1267;
  assign sio_start = n1359;
  assign cycles = n1360;
  assign bitcount = n1361;
  eprocreg_gba_Barch_0_20db8476b23bfc40412f191040dadcbccb96cd6a isiodata32 (
    .clk(clk100),
    .din(reg_siodata32),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1221),
    .dout(esc_isiodata32_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_42b78921e1920d53c0f7419420b0708ed3957a81 isiomulti0 (
    .clk(clk100),
    .din(reg_siomulti0),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1224),
    .dout(esc_isiomulti0_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_39d3d5fc98787c70369731a64da3505e5d5983ad isiomulti1 (
    .clk(clk100),
    .din(reg_siomulti1),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1227),
    .dout(esc_isiomulti1_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_d4b58acca015f872ccb8071587585e72c38d59c2 isiomulti2 (
    .clk(clk100),
    .din(reg_siomulti2),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1230),
    .dout(esc_isiomulti2_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_642d62dda197388c0424529268516b84bfce74f9 isiomulti3 (
    .clk(clk100),
    .din(reg_siomulti3),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1233),
    .dout(esc_isiomulti3_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_5babbeb90a36eb6bc9d401833b4a3de905375854 isiocnt (
    .clk(clk100),
    .din(siocnt_readback),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1236),
    .dout(esc_isiocnt_dout ),
    .written(siocnt_written),
    .bena());
  eprocreg_gba_Barch_0_a6ad2c4508f26d165e0f787036e5b17531e045f3 isiomlt_send (
    .clk(clk100),
    .din(reg_siomlt_send),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1240),
    .dout(esc_isiomlt_send_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_a6ad2c4508f26d165e0f787036e5b17531e045f3 isiodata8 (
    .clk(clk100),
    .din(reg_siodata8),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1243),
    .dout(esc_isiodata8_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_8cd6dd117342fe08ff753aecd6ccfa74d3a656ba ircnt (
    .clk(clk100),
    .din(reg_rcnt),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1246),
    .dout(esc_ircnt_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_166a82154eacd2fbe2908b4913bb2d15f6611d9b iir (
    .clk(clk100),
    .din(reg_ir),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1249),
    .dout(esc_iir_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_b94bf58ab034f41341989ae8121f0e47ffc0df53 ijoycnt (
    .clk(clk100),
    .din(reg_joycnt),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1252),
    .dout(esc_ijoycnt_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_94aab54ec80692e05d345d9b221ed0a541f3d7f7 ijoy_recv (
    .clk(clk100),
    .din(reg_joy_recv),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1255),
    .dout(esc_ijoy_recv_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_d93709490c0f442ee5d37d563e042d63d03d735d ijoy_trans (
    .clk(clk100),
    .din(reg_joy_trans),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1258),
    .dout(esc_ijoy_trans_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_81ce8366f11e97f2eb94c8272edf466d6fe2c582 ijoystat (
    .clk(clk100),
    .din(reg_joystat),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n1261),
    .dout(esc_ijoystat_dout ),
    .written(),
    .bena());
  assign n1264 = reg_siocnt[15:8]; // extract
  assign n1265 = {n1264, sio_start};
  assign n1266 = reg_siocnt[6:0]; // extract
  assign n1267 = {n1265, n1266};
  assign n1271 = {4'b0, new_cycles};  // uext
  assign n1272 = cycles + n1271;
  assign n1273 = reg_siocnt[1]; // extract
  assign n1274 = ~n1273;
  assign n1276 = $unsigned(cycles) >= $unsigned(12'b000001000000);
  assign n1277 = n1276 & n1274;
  assign n1278 = reg_siocnt[1]; // extract
  assign n1280 = $unsigned(cycles) >= $unsigned(12'b000000001000);
  assign n1281 = n1280 & n1278;
  assign n1282 = n1277 | n1281;
  assign n1283 = reg_siocnt[1]; // extract
  assign n1285 = cycles - 12'b000000001000;
  assign n1287 = cycles - 12'b000001000000;
  assign n1288 = n1283 ? n1285 : n1287;
  assign n1289 = reg_siocnt[12]; // extract
  assign n1290 = ~n1289;
  assign n1291 = {27'b0, bitcount};  // uext
  assign n1293 = n1291 == 32'b00000000000000000000000000000111;
  assign n1294 = n1293 & n1290;
  assign n1295 = reg_siocnt[12]; // extract
  assign n1296 = {27'b0, bitcount};  // uext
  assign n1298 = n1296 == 32'b00000000000000000000000000011111;
  assign n1299 = n1298 & n1295;
  assign n1300 = n1294 | n1299;
  assign n1301 = reg_siocnt[14]; // extract
  assign n1304 = n1301 ? 1'b1 : 1'b0;
  assign n1305 = {27'b0, bitcount};  // uext
  assign n1307 = n1305 + 32'b00000000000000000000000000000001;
  assign n1308 = n1307[4:0];  // trunc
  assign n1310 = n1300 ? n1304 : 1'b0;
  assign n1312 = n1316 ? 1'b0 : sio_start;
  assign n1313 = n1300 ? bitcount : n1308;
  assign n1315 = n1282 ? n1310 : 1'b0;
  assign n1316 = n1300 & n1282;
  assign n1317 = n1282 ? n1288 : cycles;
  assign n1318 = n1282 ? n1313 : bitcount;
  assign n1320 = new_cycles_valid ? 1'b0 : n1315;
  assign n1321 = new_cycles_valid ? sio_start : n1312;
  assign n1322 = new_cycles_valid ? n1272 : n1317;
  assign n1323 = new_cycles_valid ? bitcount : n1318;
  assign n1325 = sio_start ? n1320 : 1'b0;
  assign n1327 = sio_start ? n1321 : sio_start;
  assign n1328 = sio_start ? n1322 : cycles;
  assign n1329 = sio_start ? n1323 : bitcount;
  assign n1330 = reg_siocnt[7]; // extract
  assign n1332 = n1337 ? 1'b1 : n1327;
  assign n1334 = n1338 ? 12'b000000000000 : n1328;
  assign n1336 = n1339 ? 5'b00000 : n1329;
  assign n1337 = n1330 & siocnt_written;
  assign n1338 = n1330 & siocnt_written;
  assign n1339 = n1330 & siocnt_written;
  assign n1345 = n1221 | n1224;
  assign n1346 = n1345 | n1227;
  assign n1347 = n1346 | n1230;
  assign n1348 = n1347 | n1233;
  assign n1349 = n1348 | n1236;
  assign n1350 = n1349 | n1240;
  assign n1351 = n1350 | n1243;
  assign n1352 = n1351 | n1246;
  assign n1353 = n1352 | n1249;
  assign n1354 = n1353 | n1252;
  assign n1355 = n1354 | n1255;
  assign n1356 = n1355 | n1258;
  assign n1357 = n1356 | n1261;
  always @(posedge clk100)
    n1358 <= n1325;
  initial
    n1358 = 1'b0;
  always @(posedge clk100)
    n1359 <= n1332;
  initial
    n1359 = 1'b0;
  always @(posedge clk100)
    n1360 <= n1334;
  initial
    n1360 = 12'b000000000000;
  always @(posedge clk100)
    n1361 <= n1336;
  initial
    n1361 = 5'b00000;
endmodule
